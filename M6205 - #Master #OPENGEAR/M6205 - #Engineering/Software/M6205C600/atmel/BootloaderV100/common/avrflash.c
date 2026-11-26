// Filename: avrflash.c
// Project: OGP-SDK-AVR openGear AVR Software Development Kit for the Bootloader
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
// $Revision: 1.1 $ $Date: 2009/05/08 16:00:40 $                            
//                                                                          
// Description:
//      Functions to read and write flash on the AVR.
//      Low level support is provided by flashdrv.s.


#include <ioCAN128v.h>
#include <macros.h>
#include <string.h>

#include "common/types.h"
#include "common/avrflash.h"
#include "common/flashdrv.h"

/**
 * read the specified 256-byte page from flash into the buffer
 */
unsigned char* flashReadPage(unsigned int page, unsigned char* buffer)
{
   unsigned char saveRAMPZ = RAMPZ;
   const unsigned char *data = (const unsigned char *) (page << 8);
   unsigned int ix;  // loop counter
   
   if (buffer)
   {
      RAMPZ = (page >> 8) & 0x01;
      for (ix = 0; ix < FLASH_PAGE; ix++)
      {
         buffer[ix] = data[ix];
      }
      RAMPZ = saveRAMPZ;
   }
   return buffer;
}

/** erase the flash page containing the specified address */
void flashErasePage(unsigned int page)
{
   flashProgram(page << 8, (page & 0xff00) | BIT(PGERS) | BIT(SPMEN));              
}
 
/** store the flash page containing the specified address */
void flashStorePage(unsigned int page)
{
   flashProgram(page << 8, (page & 0xff00) | BIT(PGWRT) | BIT(SPMEN));              
}
 
/** enable flash reads from the application area */
void flashEnableRWW(void)
{
   flashProgram(0x00, BIT(RWWSRE)|BIT(SPMEN));
}

/**
 *  write len bytes from data to dest
 */
void flashWritePage(unsigned int page, unsigned char* data, int len)
{
   int ix;  // loop counter
   unsigned int dest = page << 8;
   unsigned char buff[FLASH_PAGE];
   unsigned char *src = data;
   unsigned char saveRAMPZ;
   
   // make sure we have real data
   if (!data)
      return;

   // if writing less than a full page, read the current page first
   if (len < FLASH_PAGE)
   {
      flashReadPage(page, buff);
      memcpy(buff, data,  len);
      src = buff;
   }

   saveRAMPZ = RAMPZ;
   RAMPZ = (page >> 8) & 0x01;

   // copy all the data into the temp buffer
   for (ix = 0; ix < FLASH_PAGE; ix += 2)
   {
      flashFillBuffer(dest + ix, *(unsigned int*) (src + ix));
   }
   RAMPZ = saveRAMPZ;

   // erase the page and write the new one
   flashErasePage(page);
   flashStorePage(page);
   
   // enable the RWW section
   flashEnableRWW(); 
}
