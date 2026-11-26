// Filename: timers.h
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
// $Revision: 1.1 $ $Date: 2009/05/08 16:00:48 $                            
//                                                                          
// Description:
//      Timer services for Zeus AVR framework.


#ifndef __TIMERS_H_
#define __TIMERS_H_

/*** HEADER FILES TO INCLUDE  ***/
#include "common/types.h"
#include "common/gearos.h"

/*** CONSTANT DEFINITIONS           ***/

#define TIMER_IDLE     0
#define TIMER_RUNNING  1
#define TIMER_EXPIRED  2

/*** TYPES DEFINITIONS              ***/
typedef struct sTaskTimer
{
    TaskHandler    task;          // task associated with this timer
    uint8          taskid;        // task id for the above task
    uint16         ticks;         // number of ticks requested to wait
    uint16         countdown;     // number of ticks remaining until timeout
} TaskTimer;

typedef struct sOneShot
{
    uint16          countdown;    // how long before timeout occurs (millis)
    ActionFunc      action;       // action to perform on timeout
    struct sOneShot *next;        // link list of timer services
} OneShot;

/** initialize the table of task timers */
void initTaskTimers(TaskTimer *timers, uint8 numTimers);

/** reset the timer for the given task to its nominal value */
void resetTaskTimer(uint8 taskid);

/** start or restart a one-shot timer */
void startOneShot(OneShot *timer, ActionFunc action, uint16 millis);

/** blocking delay for the given timeout (microseconds) */
void spinDelay(uint16 micros);

#endif

