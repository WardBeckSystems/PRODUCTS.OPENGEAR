// Filename: cmdfuncs.c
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
// $Revision: 1.1 $ $Date: 2009/05/08 16:00:42 $                            
//                                                                          
// Description:
//      Miscellaneous command functions for the ZTC-8399.


#include <ioCAN128v.h>
#include <macros.h>

// system includes
#include <stdlib.h>
#include <stdio.h>
#include <string.h>

// includes from ZeusAVR common
#include "common/adclib.h"
#include "common/checkarg.h"
#include "common/process.h"
#include "common/types.h"

#include "framework/parman.h"

// includes from this project
#include "cmdfuncs.h"
#include "display.h"
#include "s2p.h"
#include "temptest.h"
#include "testparams.h"
#include "ztcoids.h"

/** output a value on the shift register */
void doS2P(int argc, char* argv[])
{
   if (argc < 2)
   {
      cprintf("usage:  s2p value\n");
   }
   else
   {
      unsigned char val = atoi(argv[1]);
      s2pWriteBit(val);
      cprintf("set shift register bit %d\n", val);
   }
}

/** show some text on the character LED display */
void showText(int argc, char* argv[])
{
   if (argc < 2)
   {
      cprintf("usage:  text string\n");
   }
   else
   {
      writeDisplay(argv[1]);
      cprintf("wrote to display [%s]\n", argv[1]);
   }
}

/** display the temperature readings */
void showTemp(int argc, char* argv[])
{
   flagUnusedArguments(argc, argv);
   printTemperatureReport();
}

/** turn LEDs on or off */
void setLed(int argc, char* argv[])
{
   if (argc < 4)
   {
      cprintf("usage:  led led dir val\n");
   }
   else
   {
      unsigned char led = atoi(argv[1]);
      unsigned char dir = atoi(argv[2]);
      unsigned char val = atoi(argv[3]);
      
      if (led < 0)
      {
         if (dir)
            DDRC |= BIT(led);
         else 
            DDRC &= ~BIT(led);
         if (val)
            PORTC |= BIT(led);
         else 
            PORTC &= ~BIT(led);
      }
      else if (led < 8)
      {
         if (dir)
            DDRE |= BIT(led);
         else 
            DDRE &= ~BIT(led);
         if (val)
            PORTE |= BIT(led);
         else 
            PORTE &= ~BIT(led);
      }
   }
}

/** set the Data Safe SET delay */
void getSetDelay(int argc, char* argv[])
{
   flagUnusedArguments(argc, argv);
   cprintf("Data Safe delay is %d.\n", getDataSafeSetDelay());
}

/** set the Data Safe SET delay */
void setDelay(int argc, char* argv[])
{
   if (argc < 1)
   {
      cprintf("usage:  sdly val\n");
   }
   else
   {
      int delay_i = atoi(argv[1]);
      
      if (-1 <= delay_i && 2000 >= delay_i)
      {
         setDataSafeSetDelay(delay_i);
         reportParamValue(OID_DATASAFE_SET_DELAY);
         cprintf("Data Safe delay is set to %d.\n", delay_i);
      }
      else
         cprintf("Data Safe delay %d is out-of-range.\n", delay_i);
   }
}

