// Filename: ds18b20.c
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
// $Revision: 1.1 $ $Date: 2009/05/08 16:00:59 $                            
//                                                                          
// Description:
//      This file contains the necessary functions to control all aspects one wire
//      thermometer ds18b20 asic


/*** HEADER FILES TO INCLUDE  ***/
#include <ioCAN128v.h>
#include <macros.h>

#include "common/types.h"
#include "common/spintmr.h"

#include "platform/ds18b20.h"

// communicate with the fan on port C
#define DS18B20_PORT	PORTC
#define DS18B20_READ	PINC
#define DS18B20_DIR	DDRC
#define DS18B20_WIRE	BIT(PINC5)

#define DS18B20_TIMEOUT	1			// flags that timeout has occured

#define DS18B20_8USEC	1			// 8 microsec wait time
#define DS18B20_48USEC	6			// 48 microsec
#define DS18B20_64USEC	8			// 64 microsec
#define DS18B20_120USEC	15			// 120 microsec
#define DS18B20_360USEC	45			// 360 microsec
#define DS18B20_480USEC 60			// 480 microsec

// specific control bytes from DS18B20 datasheet
#define DS18B20_SKIPROM     	0xCC
#define DS18B20_READPAD    	0xBE
#define DS18B20_WRITEPAD   	0x4E
#define DS18B20_RECALL      	0xB8
#define DS18B20_WRITELEN    	3
#define DS18B20_READLEN		8

#define DS18B20_CVT_TEMP    	0x44

unsigned char ds18b20flag;

/**
 *  initialize communications with the PSU
 *
 *  parameters:  
 *
 *  return value:  TRUE if PSU responded, FALSE otherwise
 */
char ds18b20Open( void )
{
   unsigned char pulse;  // what did the device respond?
      
   // start with the line in read state, high
   DS18B20_DIR  &= ~DS18B20_WIRE;
   DS18B20_PORT |=  DS18B20_WIRE;
   _NOP();
   
   // take control of the line and drive it low
   DS18B20_DIR  |=  DS18B20_WIRE;
   DS18B20_PORT &= ~DS18B20_WIRE;

   ds18b20flag = 0;					// reset flag before starting timer
   startSpinTimer(&ds18b20flag, DS18B20_TIMEOUT, DS18B20_480USEC);
   
   while( !ds18b20flag );				// spin until timeout occurs

   // now release the line, wait a bit, then read the presence pulse
   DS18B20_DIR  &= ~DS18B20_WIRE;
   DS18B20_PORT |=  DS18B20_WIRE;

   ds18b20flag = 0;					// reset flag before starting timer
   startSpinTimer(&ds18b20flag, DS18B20_TIMEOUT, DS18B20_64USEC);

   while( !ds18b20flag );				// spin until timeout occurs

   pulse =  DS18B20_READ & DS18B20_WIRE;
   
   // delay a bit more for the device to finish the pulse
   ds18b20flag = 0;					// reset flag before starting timer
   startSpinTimer(&ds18b20flag, DS18B20_TIMEOUT, DS18B20_360USEC);

   while( !ds18b20flag );				// spin until timeout occurs

   // return true if the device sent back a low signal
   if (pulse == 0)
   {
      DS18B20_DIR  |= DS18B20_WIRE;
      return TRUE;
   }
   else
   {
      return FALSE;
   }   
} 
   
/**
 *  terminate communications with the PSU
 */
void ds18b20Close( void )
{
   // leave the line as an input, pulled high internally
   DS18B20_DIR  &= ~DS18B20_WIRE;
   DS18B20_PORT |=  DS18B20_WIRE;
}
   
/**
 *  send one byte to the PSU
 *  comms must be started first with ds18b20Open()
 *
 *  assume we start with port configured as output, high  
 */
void ds18b20SendByte( char data )
{
   // all 1-wire comms are 8-bit
   char bitcount = 8;
   
   // send bits LSB first
   while (bitcount--)
   {
      // pull the line low to initiate the write
      // timing is critical so disable interrupts
      DS18B20_PORT &= ~DS18B20_WIRE;
      ds18b20flag = 0;					// reset flag before starting timer
      startSpinTimer(&ds18b20flag, DS18B20_TIMEOUT, DS18B20_8USEC);
      
      while( !ds18b20flag );				// spin until timeout occurs
             
      // write the LSB to the port
      if (data & 0x01)
         DS18B20_PORT |= DS18B20_WIRE;
      else
         DS18B20_PORT &= ~DS18B20_WIRE;
    
      // hold the value long enough for the device to read it         
      ds18b20flag = 0;					// reset flag before starting timer
      startSpinTimer(&ds18b20flag, DS18B20_TIMEOUT, DS18B20_64USEC);

      while( !ds18b20flag );				// spin until timeout occurs

      // pull the line high to finish the slot
      DS18B20_PORT |= DS18B20_WIRE;
      ds18b20flag = 0;					// reset flag before starting timer
      startSpinTimer(&ds18b20flag, DS18B20_TIMEOUT, DS18B20_8USEC);

      while( !ds18b20flag );				// spin until timeout occurs
      
      // shift the data right to get the next bit
      data >>= 1;
   }
}

/**
 *  read one byte from the PSU
 *  comms must be started first with ds18b20Open()
 *
 *  assume we start with port configured as output, high  
 */
unsigned char ds18b20ReadByte( void )
{
   // where to receive the byte
   unsigned char data = 0;

   // all 1-wire comms are 8-bit
   char bitcount = 8;
   
   // read bits LSB first
   while (bitcount--)
   {
      // shift the data byte right
      data >>= 1;
      
      // pull the line low to initiate the read
      // timing is critical so disable interrupts
      DS18B20_PORT &= ~DS18B20_WIRE;
      ds18b20flag = 0;					// reset flag before starting timer
      startSpinTimer(&ds18b20flag, DS18B20_TIMEOUT, DS18B20_8USEC);
      
      while( !ds18b20flag );				// spin until timeout occurs
      
      // release the line, wait, and read the bit
      DS18B20_DIR  &= ~DS18B20_WIRE;
      DS18B20_PORT |=  DS18B20_WIRE;
         
      // read the pin and set the high bit accordingly
      if (DS18B20_READ & DS18B20_WIRE)
         data |= 0x80;
      else
         data &= 0x7f;

      ds18b20flag = 0;					// reset flag before starting timer
      startSpinTimer(&ds18b20flag, DS18B20_TIMEOUT, DS18B20_64USEC);
      
      while( !ds18b20flag );				// spin until timeout occurs
         
      // then return to output high
      DS18B20_DIR |= DS18B20_WIRE;
   }
   
   return data;
}

/**
 *  send a one-byte command to the DS2438
 */
void ds18b20Command(char command)
{
   ds18b20Open();
   ds18b20SendByte( DS18B20_SKIPROM);  // skip ROM command
   ds18b20SendByte( command);      // send the command
   ds18b20Close();
}
   
/**
 *  init the DS2438 for current measurement, A/D on VAD
 */
void ds18b20Init( void )
{
   ds18b20Open();
   ds18b20SendByte( DS18B20_SKIPROM);     // skip ROM command
   ds18b20SendByte( DS18B20_WRITEPAD);   // write to scratchpad
   ds18b20SendByte( 0x5e );
   ds18b20SendByte( 0x5a );
   ds18b20SendByte( 0x00 );
   ds18b20Close();
}
   
/**
 *  write up to 8 bytes to the scratchpad
 */
void ds18b20WritePage( char *data, char len)
{
   char ix;                        // loop variable
   if (len <= DS18B20_WRITELEN)
   {
      ds18b20Open();
      ds18b20SendByte( DS18B20_SKIPROM);    // skip ROM command
      ds18b20SendByte( DS18B20_WRITEPAD);  // write to scratchpad
      for (ix = 0; ix < len; ix++)
      {
         ds18b20SendByte( data[ix]);        // data to be stored
      }
      ds18b20Close();
   }
}
   
/**
 *  Read the specified page of data
 */
void ds18b20ReadPage( char* data, char len)
{
   char ix;
   
   // do not read more bytes than there are in a page
   if (len > DS18B20_READLEN)
      len = DS18B20_READLEN;

   // then read back from the scratchpad      
   ds18b20Open();
   ds18b20SendByte( DS18B20_SKIPROM);     // skip ROM command
   ds18b20SendByte( DS18B20_READPAD);    // read from scratchpad
   for (ix = 0; ix < len; ix++)
   {
      data[ix] = ds18b20ReadByte();    // read the data
   }
   ds18b20Close();
}
   
/**
 *  tell the DS2438 to start a temperature measurement
 */
void ds18b20ConvertTemp( void )
{
   ds18b20Command( DS18B20_CVT_TEMP);    // start temperature conversion
}
