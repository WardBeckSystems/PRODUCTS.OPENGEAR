// Filename: ztctasks.c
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
// $Revision: 1.1 $ $Date: 2009/05/08 16:00:43 $                            
//                                                                          
// Description:
//      Defines the gearos tasks for the MFC-8310.


#include "ztctasks.h"
 
#include "common/gearos.h"
#include "common/candrv.h"
#include "common/headroom.h"
#include "common/timers.h"

#include "framework/parman.h"
#include "framework/statmon.h"

#include "stattest.h"
#include "testfunc.h"
#include "vsync.h"

// this is the list of tasks, in order of priority
OsTask osTaskList[] =
{
   { setCanTaskID,  canReceive,         0 },
   { syncInit,      syncTest,           0 },
   { NULL,          doTestFunction,     0 },
   { NULL,          sendStatusReport,   0 },
   { NULL,          reportStatus,       0 },
   { NULL,          eeSaveTask,         0 },
};
#define NUM_TASKS (sizeof(osTaskList) / sizeof(OsTask))

// this is the list of timers
TaskTimer osTimers[] =
{
   { syncTest,         0,   10,                 0 },
   { sendStatusReport, 0,   1000,               0 },
   { doTestFunction,   0,   TEST_INTERVAL,      0 },  
   { eeSaveTask,       0,   EE_TICK_INTERVAL,   0 },
   { reportStatus,     0,   MONITOR_INTERVAL,   0 },
};
#define NUM_TIMERS (sizeof(osTimers) / sizeof(TaskTimer))

/**
 *  initialize gearos
 *  set up the task list, the idle task and the timers
 */
void initZtcTasks(void)
{
   osInit(osTaskList, NUM_TASKS);
   osSetIdleTask(headroomCounter);
   initTaskTimers(osTimers, NUM_TIMERS);
}

