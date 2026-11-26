// Filename: menufun.c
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
//      Defines command interface functions which are common to all products.


#include <stdlib.h>
#include <stdio.h>
#include <string.h>

#include "common/candrv.h"
#include "common/checkarg.h"
#include "common/clock.h"
#include "common/adclib.h"
#include "common/errlog.h"
#include "common/hexio.h"
#include "common/product.h"
#include "common/types.h"

#include "params/oids.h"
#include "framework/parman.h"

/** display the current time */
void showTime(void)
{
  char buffer[32];
  
  unsigned long time = getClock() % 86400UL;
  unsigned int hours = time / 3600;
  unsigned int minutes = (time % 3600) / 60;
  unsigned int seconds = time % 60;

  cprintf("The current time is %02u:%02u:%02u\n",
            hours, minutes, seconds);
}

/** set the current time */
void setTime(int argc, char* argv[])
{
  if (argc > 1)
  {
    char* endptr = NULL;
    unsigned long time = strtoul(argv[1], &endptr, 0) % 240000L;

    if (*endptr)
      cprintf("invalid time:  %s\n", argv[1]);

    else
    {
      unsigned long hours   = time / 10000;
      unsigned long minutes = (time % 10000) / 100;
      unsigned long seconds = time % 100;
      time = seconds + 60 * (minutes + 60 * hours);
      setClock(time);
    }
  }
  showTime();
}

/** set or report the log verbosity */
void setVerbosity(int argc, char* argv[])
{
   if (argc > 1)
   {
      setLogVerbosity(atoi(argv[1]));
   }
   reportParamValue(OID_VERBOSITY);
   cprintf("log verbosity is %d\n", getLogVerbosity());
}

/** display the current reading from the ADC */
void showADC(int argc, char* argv[])
{
   int ix;
   flagUnusedArguments(argc, argv);

   cprintf("ADC samples:\n");
   for (ix = 0; ix < 8; ix++)
      cprintf("   Channel %d: %d\n", ix, getAdcValue(ix));
}

/**
 *  \fn     void showInfo(int argc, char *argv[])
 *  \brief  Displays the product info
 *  \param
 *  \return void
 */
void showInfo(int argc, char *argv[])
{
   char buffer[32];
   flagUnusedArguments(argc, argv);

   cprintf("Supplier Name: %s\n", getSupplierName(buffer));
   cprintf("Hardware Type: %s\n", getHardwareType(buffer));
   cprintf("Serial Number: %s\n", getSerialNumber(buffer));
   cprintf("Product Type:  %s\n", getProductType(buffer));
   cprintf("Product Name:  %s\n", getProductName(buffer));
   cprintf("Description:   %s\n", getCardDescriptor(buffer));
   cprintf("MIB Base OID:  %s\n", getMibBaseOid(buffer));
}

/**
 *  \fn     void showVersion(int argc, char *argv[])
 *  \brief  Display the product name, software version and date stamp
 *  \param
 *  \return void
 */
void showVersion(int argc, char* argv[])
{
   char name[32];
   char rev[32];
   flagUnusedArguments(argc, argv);

   cprintf("%s v%s", getProductName(name), getSoftwareRevString(rev));
   cprintf(" - built %S, %S\n", __DATE__, __TIME__);
}

/**
 *  \fn     void displayMem(int argc, char *argv[])
 *  \brief  Displays memory content to debug output
 *  \param
 *  \return void
 */
void displayMem(int argc, char *argv[])
{
   if (argc < 1)
   {
      cprintf("usage:  %s addr\n", argv[0]);
   }
   else
   {
      uint8 ix, jx;
      uint16 memAddr = parseHex(argv[1]);
		memAddr = memAddr / 16 * 16 ;

      for (ix = 0; ix < 8; ix++)
      {
         uint8 *data = (uint8 *) memAddr + 16 * ix;
         uint8 jx;
         cprintf("%04x ", data);
   
         for (jx = 0; jx < 16; jx++)
         {
            if (jx % 8 == 0)
               cprintf(" ");
            cprintf(" %02x", data[jx]);
         }
         cprintf("\n");
      }
   }
}

/**
 *  \fn     void pokeMem(int argc, char *argv[])
 *  \brief  modify one or more values in memory
 *  \param
 *  \return void
 */
void pokeMem(int argc, char *argv[])
{
   if (argc < 3)
   {
      cprintf("usage:  %s addr value(s)\n", argv[0]);
   }
   else
   {
      uint8 *address = (uint8 *) parseHex(argv[1]);
      uint8 ix;

      for (ix = 2; ix < argc; ix++)
      {
         uint8 value = parseHex(argv[ix]);
         *address    = value;
         // read back byte
         cprintf("%04x   %02x\n", address, *address);
         address++;
      }
	}
}

/**
 * display the CAN error counts.
 */
void showCanErr(int argc, char* argv[])
{
   char buffer[96];
   canErrorReport(buffer);
   if (argc > 1 && *argv[1] == '0')
      canClearErrors();
   cprintf("%s\n", buffer);
}


