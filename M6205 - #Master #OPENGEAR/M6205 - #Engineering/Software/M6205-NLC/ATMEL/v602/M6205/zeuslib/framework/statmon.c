// Filename: statmon.c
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
// $Revision: 1.1 $ $Date: 2009/05/08 16:00:53 $                            
//                                                                          
// Description:
//      Status monitoring thread.

 
#include "common/types.h"
#include "framework/parman.h"
#include "framework/statmon.h"
#include "framework/logman.h" //Ali-Add

static const MonitoredParam *params = NULL;
static uint8 numPars = 0;
static const MonitoredParam *broadcastParams = NULL;
static uint8 numBroadcastPars = 0;
 
/**
 *  initialize the list of parameters to be monitored
 */
void initStatusMonitor(const MonitoredParam *mpars, uint8 npars)
{
   numPars = 0;
   params = mpars;
   if (params != NULL)
      numPars = npars;
}

/** initialize the list of parameters to be broadcasted */
void initStatusBroadcast(const MonitoredParam *mpars, uint8 npars)
{
   numBroadcastPars = 0;
   broadcastParams = mpars;
   if (broadcastParams != NULL)
      numBroadcastPars = npars;
}

/**
 *  task to report status periodically from the installed list
 */
void reportStatus(void)
{
   static uint16 tick = 0;
   uint8 ix;
   
   tick++;

   //signalLogTask(); //Ali-Add   

   for (ix = 0; ix < numPars; ix++)
   {
      uint16 interval = params[ix].interval;
      if (interval > 0 && tick % interval == 0)
         reportParamValue(params[ix].oid);
   }
}

/** task to report status to OGP_ADDR_BCAST periodically from the installed list */
void reportStatusToBroadcast(void)
{
   static uint16 broadcastTick = 0;
   uint8 ix;
   
   broadcastTick++;
      
   for (ix = 0; ix < numBroadcastPars; ix++)
   {  
      uint16 interval = broadcastParams[ix].interval;
      if (interval > 0 && broadcastTick % interval == 0)
         reportParamValueToBroadcast(broadcastParams[ix].oid);
   }
}

