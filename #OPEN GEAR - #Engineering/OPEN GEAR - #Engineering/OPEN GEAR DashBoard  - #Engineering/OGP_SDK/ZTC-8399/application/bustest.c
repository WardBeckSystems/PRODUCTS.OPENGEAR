// Filename: bustest.c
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
//      Task to stress-test the CAN bus.


#include "common/types.h"
#include "common/binio.h"
#include "common/candrv.h"
#include "common/ogp.h"
#include "framework/parman.h"

#include "bustest.h"
#include "ztcoids.h"

#define BUSTEST_MSG  0x14
#define BUSTEST_LEN  12

static int msgPerTick = 0;
static uint32 sequence = 0;
static uint16 discards = 0;

/**
 *  set the bus rate in messages per tick.
 */
void setBusRate(int messagesPerTick)
{
   msgPerTick = messagesPerTick;
}

/**
 *  get the bus rate in messages per tick.
 */
int getBusRate(void)
{
   return msgPerTick;
}

/**
 *  run this task to flood the CAN bus with messages.
 */
void busTest(void)
{
   uint8 ix;
   
   for (ix = 0; ix < msgPerTick; ix++)
   {
      uchar buffer[BUSTEST_LEN];
      writeUint(msgPerTick, buffer);
      writeUlong(sequence, &buffer[2]);
      writeUint(discards, &buffer[6]);
      writeUint(msgPerTick, &buffer[10]);
      
      if (canSend(OGP_ADDR_TRAP, BUSTEST_MSG, BUSTEST_LEN, buffer) != CANERR_OK)
      {
         discards++;
      }
      sequence++;
   }
}

