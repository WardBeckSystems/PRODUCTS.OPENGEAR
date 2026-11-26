// Filename: stattest.c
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
//      Status test functions.


#include <stdio.h>
#include <string.h>

#include "common/types.h"
#include "common/binio.h"
#include "common/ogp.h"

#include "adctest.h"
#include "display.h"
#include "stattest.h"
#include "temptest.h"
#include "vsync.h"
#include "ztcboard.h"

#define TICKS_PER_ERR  50

static boolean reporting  = FALSE;
static boolean monitoring = FALSE;

static uint8 ticksToSend = 0;

/** toggle status reporting on or off */
void setReport(int argc, char* argv[])
{
   if (argc > 1)
      reporting = (cstrcmp("on", argv[1]) == 0);
   cprintf("Status reporting is %S\n", (reporting ? "ON" : "OFF")); 
}

/**
 *  enable status monitoring via CAN bus.
 */
void runStatusTest(void)
{
   monitoring = TRUE;
   cwriteDisplay("CAN TEST");
}

/**
 *  enable status monitoring via CAN bus.
 */
void stopStatusTest(void)
{
   monitoring = FALSE;
}

/**
 *  send current reading to FINC.
 */
#define OID_CURRENT 0x0205
void reportCurrentConsumption(void)
{
   uint16 current = getLoadCurrent() + getLogicCurrent();
   char data[8];
   data[0] = 0;
   writeUint(OID_CURRENT, &data[1]);
   data[3] = 2;
   writeUint(current, &data[4]);
   ogpSendMessage(OGP_ADDR_TRAP, OGP_REPORT_PARAM, 6, data); 
}

/**
 *  print a status report to debug output
 */
void sendStatusReport(void)
{
   if (reporting || monitoring)
   {
      printAdcReport();
      printTemperatureReport();
      printSyncReport();
      reportCurrentConsumption();
   }
}

/**
 *  send an error message to the FINC.
 */
#define OID_CARDSTATUS 0x0201
void sendErrorReport(uint8 errcode)
{
   char data[8];
   data[0] = 0;
   writeUint(OID_CARDSTATUS, &data[1]);
   data[3] = 2;
   data[4] = errcode;
   data[5] = 0;
   ogpSendMessage(OGP_ADDR_TRAP, OGP_REPORT_PARAM, 6, data); 
}

/**
 *  report error via OGP.
 */
void runErrorTest(void)
{
   if (ticksToSend > 0)
      ticksToSend--;
      
   else
   {
      cwriteDisplay("ERR TEST");
      ticksToSend = 50;
      sendErrorReport(0x21);
   }
}

/**
 *  stop reporting error via OGP.
 */
void stopErrorTest(void)
{
   sendErrorReport(0);
   ticksToSend = 0;
}

