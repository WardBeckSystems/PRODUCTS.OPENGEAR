// Filename: serflash.c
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
//      Functions to access serial flash for FPGA storage.


#include <ioCAN128v.h>
#include <macros.h>

#include "common/types.h"
#include "platform/serflash.h"
#include "platform/spi_lib.h"
   
#define serflash_wren        (0x06)
#define serflash_wrdi        (0x04) 
#define serflash_rdsr        (0x05)  
#define serflash_wrsr        (0x01) 
#define serflash_read        (0x03) 
#define serflash_fast_read   (0x0b)
#define serflash_pp          (0x02) 
#define serflash_se          (0xd8) 
#define serflash_be          (0xc7) 
#define serflash_dp          (0xb9) 
#define serflash_res         (0xab)  
#define serflash_WIP         (0x01)

// spi selection for FPGA bank 0 (main) and 1 (daughter)
static const uint8 selector[] = { spisfm, spixsfm };

#define clearSPIF()    {if(SPDR);}

/**
 *  reselect the spi without changing the chip-select
 */
static void sfSelect(void)
{
   spi_Select(spimax);
}

/**
 *  deselect the spi
 */
static void sfDeselect(void)
{
   spi_Deselect();
}

/**
 *  select the specified bank for communication via SPI
 */
static void sfOpen(uint8 bank)
{
   spi_Select(selector[bank & 0x01]);
   
   // clear the data transmit done flag.
   while(SPSR & BIT(SPIF))
      clearSPIF();
}
   
/**
 *  close the SPI connection to the serial flash
 */
static void sfClose(void)
{
   sfDeselect();
}

/**
 *  write one byte to the serial flash
 *  you must have already opened the flash 
 */
static void sf_write(unsigned char data)
{
   SPDR = data;
   // Wait for transmission complete                       
   while(!(SPSR & BIT(SPIF)))
      ; 
}

/**
 *  Read an array of bytes from flash into the buffer provided
 */
void sfmReadBytes(uint8 bank, unsigned long address,
                  unsigned char *data, unsigned int len)
{
   unsigned int ix;
   sfOpen(bank);

   // set up to read
   sf_write(serflash_read);                       
   sf_write(address>> 16 );
   sf_write(address>> 8);
   sf_write(address);
   
   // just do a dummy write to read each byte
   for (ix = 0; ix < len; ix++)
   {
      sf_write(0x00);
      data[ix] = SPDR; 
   }
   sfClose();
}
 
/**
 *  Erase the selected bank of serial flash
 */
void sfmEraseAll (uint8 bank)
{
   sfOpen(bank);

   // do a write enable of the device first.
   sf_write(serflash_wren);                       
       
   sfDeselect();
   clearSPIF();
   sfSelect();
        
   sf_write(serflash_be);                       

   clearSPIF();
   sfClose();
}
 
/**
 *  Return TRUE if serial flash is busy writing
 */
char sfmIsWriteInProgress (uint8 bank)
{
   char wip = FALSE;
   
   sfOpen(bank);

   sf_write(serflash_rdsr);                       
   sf_write(0x00); // dummy write                       
         
   if (SPDR & serflash_WIP)
      wip = TRUE;
   else
      wip = FALSE;
                      
   sfClose();
   
   return wip;
}
 
/**
 *  wait until the current flash write operation is complete
 */
static void sfmWaitWriteComplete (void)
{
   sf_write(serflash_rdsr);                       
   sf_write(0x00); // dummy write                       
         
   while (SPDR & serflash_WIP )
   {
      sf_write(0x00); // dummy write                       
   }   
}
 
/**
 *  open the selected flash for writing at the specified address
 */
static void sfmWriteOpen (unsigned long address )
{
   sfSelect();

   // do a write enable of the device first.
   sf_write(serflash_wren);                       
   
   sfDeselect();
   clearSPIF();
   sfSelect();
        
   sf_write(serflash_pp);                       
   sf_write(address >> 16);
   sf_write(address >> 8);
   sf_write(address);
   clearSPIF();
}
   
/**
 *  Write an array of bytes to flash at the specified address
 *  NOTE:  the data must all fit on a single flash page!
 */
void sfmWriteBytes(uint8 bank, unsigned long address, 
                   unsigned char *data, unsigned int len)
{
   unsigned int ix;
   sfOpen(bank);
   sfmWaitWriteComplete();
   sfClose();
   
   sfmWriteOpen(address);
   
   for (ix = 0; ix < len; ix++)
   {
      sf_write(data[ix]); 
      clearSPIF();
   }
   sfClose();
}

/**
 *  Initialize the flash for fast read.
 *  This is used to program FPGA directly from flash.
 */
void sfmOpenReadFast (uint8 bank, unsigned long address)
{
   sfOpen(bank);

   sf_write(serflash_fast_read);                       
   sf_write(address>> 16); 
   sf_write(address>> 8); 
   sf_write(address); 

   sf_write(0x00); // dummy write for read command.
   clearSPIF();
}
