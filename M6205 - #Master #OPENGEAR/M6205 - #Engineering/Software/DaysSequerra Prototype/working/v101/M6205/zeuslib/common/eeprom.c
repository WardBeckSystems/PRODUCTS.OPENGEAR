// Filename: eeprom.c
// Project: OGP-SDK-AVR openGear AVR Software Development Kit for the ZTC-8399
//                                                                          
// Copyright (c) 2009 Ross Video Limited. www.rossvideo.com                 
//                                                                          
// This file is distributed under the terms of the License Agreement made   
// between Ross Video Limited and you, as licensee, (the "License"). Use of 
// this file by you constitutes your agreement to be bound by the License.  
// If you do not intend to be bound by the License, then you must immediately
// cease to use this file and delete all copies of it from your system and/or
// equipment. In the event of any conflict or inconsistency between the      
// License and the statements made herein, the provisions of the License shall
// govern.                                                                  
//                                                                          
// This file is owned and controlled by and the property of Ross Video Ltd. 
// and may be reproduced by you solely for design, simulation, implementation
// and creation of design files limited to openGear devices or technologies. 
// Any unauthorized use, including use with non-openGear devices or          
// technologies is expressly prohibited and immediately terminates your     
// license. You are prohibited from reverse engineering this file and from  
// modifying it in any way without the express prior written consent of     
// Ross Video Ltd, which may be withheld for any reason. Any reproduction by
// you of this file must acknowledge in writing that it is the property of  
// Ross Video Ltd and used under license.                                   
//                                                                          
// This file is provided without any express or implied warranties, including,
// but not limited to, the implied warranties of merchantability and fitness
// for a particular purpose. It is not intended for use in life support     
// appliances, devices, or systems. Use in such applications is expressly   
// prohibited.                                                              
//                                                                          
// Ross Video Inc. makes no guarantee or representations regarding the use  
// of, or the results of the use of, the software and documentation in terms 
// of correctness, accuracy, reliability, currency, or otherwise; and you   
// rely on the software, documentation and results solely at your own risk. 
//                                                                          
// "openGear" is a trade-mark of Ross Video Limited.  All rights reserved. 
//                                                                          
// $Revision: 1.1 $ $Date: 2009/05/08 16:00:47 $                            
//                                                                          
// Description:
//      Functions to read and write EEPROM on Atmel AVR.


#include <ioCAN128v.h>
#include <macros.h>
#include "common/eeprom.h"

// source for async write operation
static char* asyncSource = NULL;

// destination for async write operation
static unsigned int asyncDest = 0;

// number of async bytes left to write
static unsigned int asyncCount = 0;

// interrupt handler for EEPROM ready
#define EEPROM_READY  27  
#pragma interrupt_handler eeprom_isr:EEPROM_READY

/*
 * Interrupt handler for EEPROM_READY interrupt.
 * If async write is in progress, transfer next byte.
 */
void eeprom_isr(void)
{
   char saveSREG;
   char data;

   // if there is something to write, do it
   if (asyncCount > 0)
   {
      // set up the address and read the byte
      EEAR = asyncDest;
      EECR |= BIT(EERE);

      // write the new value only if it has changed
      data = *asyncSource;
      if (data != EEDR)
      {
         EEDR = data;

         // make sure the following operation is not interrupted
         saveSREG = SREG;
         CLI();

         // set the master write enable bit
         // then set the write enable bit within 4 clock cycles
         EECR |= BIT(EEMWE);
         EECR |= BIT(EEWE);

         // restore the status register
         SREG = saveSREG;
      }
      
      // adjust the count for next time
      asyncCount--;
      asyncSource++;
      asyncDest++;
   }
   
   // otherwise, disable the interrupt   
   else
   {
      EECR &= ~BIT(EERIE);
   }
}

/*
 * determine how many bytes we can read or write
 */
static unsigned int _eepromLimit(unsigned int address, unsigned int length)
{
   if (address >= EEPROM_SIZE)
      length = 0;
   else if (address + length > EEPROM_SIZE)
      length = EEPROM_SIZE - address;
   return length;
}
                    
/*
 *  return TRUE if eeprom is available for asynchronous write
 */
boolean isEepromReady(void)
{
   return (asyncCount == 0);
}

/*
 *  Start an asynchronous write to the specified address in Eeprom
 */
boolean startEepromWrite(unsigned int address, unsigned char *data, 
                         unsigned int length)
{
   length = _eepromLimit(address, length);
   // invalid pointer
   if (data == NULL)
      return FALSE;
   // nothing to write
   if (length == 0)
      return FALSE;
   // a write is already in progress
   if (asyncCount > 0)
      return FALSE;

   // cache the information and enable the eeprom-ready interrupt
   asyncSource = data;
   asyncDest = address;
   asyncCount = length;
   EECR |= BIT(EERIE);
   return TRUE;
}   

/*
 * read one byte from the EEPROM at the specified address
 */
unsigned char eepromReadByte(unsigned int address)
{
   // wait for the previous write to finish
   while (EECR & BIT(EEWE))
      ;
      
   // set up the address register
   EEAR = address;
   
   // set the read enable bit
   EECR |= BIT(EERE);
   
   // return the data
   return EEDR;
}

/*
 * write one byte to the EEPROM at the specified address
 */
void _eepromWriteByte(unsigned int address, unsigned char data)
{
   // wait for the previous write to finish
   while (EECR & BIT(EEWE))
      ;
      
   // set up the address and data registers
   EEAR = address;
   EEDR = data;

   // set the master write enable bit
   EECR |= BIT(EEMWE);
   
   // set the write enable bit (within 4 clock cycles)
   EECR |= BIT(EEWE);
}

/*
 * write one byte to the EEPROM at the specified address.
 * Retry until it succeeds.
 */
void eepromWriteByte(unsigned int address, unsigned char data)
{
   while (data != eepromReadByte(address))
      _eepromWriteByte(address, data);
}

/*
 *  Read the data from the specified address in Eeprom
 */
unsigned int eepromRead(unsigned int address, unsigned char *data, 
                        unsigned int length)
{
   unsigned int ix;  // loop variable
   length = _eepromLimit(address, length);
   for (ix = 0; ix < length; ix++)
      data[ix] = eepromReadByte(address + ix);
   return length;
}

/*
 *  Write the data to the specified address in Eeprom
 */
unsigned int eepromWrite(unsigned int address, unsigned char *data, 
                         unsigned int length)
{
   unsigned int ix;  // loop variable
   length = _eepromLimit(address, length);
   for (ix = 0; ix < length; ix++)
      eepromWriteByte(address + ix, data[ix]);
   return length;
}

/* compare data in eeprom to the supplied array (like memcmp) */
int eepromCompare(unsigned int address, unsigned char *data, 
                  unsigned int length)
{
   unsigned int ix;  // loop variable
   for (ix = 0; ix < length; ix++, address++)
   {
      int val = eepromReadByte(address);
      if (val != data[ix])
         return val - data[ix];      
   }
   return 0;
}
