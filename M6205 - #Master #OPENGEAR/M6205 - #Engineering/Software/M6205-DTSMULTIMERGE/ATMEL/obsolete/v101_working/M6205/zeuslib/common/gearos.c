// Filename: gearos.c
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
//      Simple non-pre-emptive task scheduler for Zeus AVR products.


#include <ioCAN128v.h>
#include <macros.h>

#include "common/clock.h"
#include "common/gearos.h"

/*** VARIABLE DECLARATIONS    ***/
static uint8       taskmax = 0;        // number of tasks in application
static OsTask      *tasks = NULL;      // where is list of tasks
static TaskHandler idletask = NULL;    // extra task to run during idle task

/*****************************************************************************
 * NAME:
 *    osIdleTask
 *
 * SYNOPSYS:
 *    void osIdleTask(void)
 *
 * DESCRIPTION:
 *    Generic idle task which is run if there is nothing else to run.
 *    It can also run an application-specific idle task which is
 *    installed using setIdleTask(). 
 *
 * PARAMETERS:
 *    none
 *
 * OUTPUTS:
 *    none
 *
 * REVISION HISTORY:
 *    Scot Browne (10 Jan 2005)
 *        Created.
 *    Glenn Greig (30 Jun 2005)
 *        Integrated with other framework code.
 ****************************************************************************/
static void osIdleTask(void)
{
   // if there is an application-specific idle function, call it
   if (idletask != NULL)
       idletask();

   // kick the watchdog
   WDR();
}

/*****************************************************************************
 * NAME:
 *    osGetTask
 *
 * SYNOPSYS:
 *    void osGetTask (void)
 *
 * DESCRIPTION:
 *    This function will return next task that needs to run.
 *    If no task is ready, it will return the idle task.
 *
 * PARAMETERS:
 *    none
 *
 * OUTPUTS:
 *    returns the task to run.
 *
 * REVISION HISTORY:
 *    Scot Browne (10 Jan 2005)
 *        Created.
 *    Glenn Greig (30 Jun 2005)
 *        Integrated with other framework code.
 ****************************************************************************/
static TaskHandler osGetTask(void)
{
   uint8 ix;  // loop variable
   
   for (ix = 0; ix < taskmax; ix++)
   {
      // if the task is signalled, clear the event and run the task
      if (tasks[ix].event.signal)
      {
         tasks[ix].event.signal = FALSE;
         return tasks[ix].run;
      }
   }
   
   // if nobody is ready, just run the idle task
   return osIdleTask;
}

/*****************************************************************************
 * NAME:
 *    osInit
 *
 * SYNOPSYS:
 *    void osInit (void)
 *
 * DESCRIPTION:
 *    This function sets up the os and calls all task initializers.
 *
 * PARAMETERS:
 *    tasklist - the array of tasks to run
 *    numtasks - the number of tasks in tasklist
 *
 * OUTPUTS:
 *    none
 *
 * REVISION HISTORY:
 *    Scot Browne (10 Jan 2005)
 *        Created.
 ****************************************************************************/
void osInit(OsTask *tasklist, uint8 numtasks)
{
   uint8 ix;  // loop variable
   
   // save the task list
   tasks   = tasklist;
   taskmax = numtasks;

   // initialize all tasks
   for (ix = 0; ix < taskmax; ix++)
   {
      InitHandler init = tasks[ix].init;
      if (init != NULL)
         init(ix);
   }
}

/*****************************************************************************
 * NAME:
 *    osSetIdleTask
 *
 * SYNOPSYS:
 *    void osSetIdleTask(TaskHandler settask);
 *
 * DESCRIPTION:
 *    This function sets up idle task to run any function requesteed
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * EXTERNAL VARIABLES MODIFIED:
 *
 * REVISION HISTORY:
 *    Scot Browne (10 Jan 2005)
 *        Created.
 ****************************************************************************/
void  osSetIdleTask(TaskHandler settask)
{
   idletask = settask;
}

/*****************************************************************************
 * NAME:
 *    osSignal
 *
 * SYNOPSYS:
 *    void osSignal (uint8 task)
 *
 * DESCRIPTION:
 *    This function notifies OS that task should run.
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * EXTERNAL VARIABLES MODIFIED:
 *
 * REVISION HISTORY:
 *    Scot Browne (25 Feb 2005)
 *        Created.
 ****************************************************************************/
void osSignal(uint8 task)
{
   if (task < taskmax)
   {
      uint8 cSREG = SREG;                // save status register
      CLI();                             // no interruptions during updates
      tasks[task].event.signal = TRUE;   // task set ready to run
      SREG = cSREG;                      // restore status register
   }
}

/*****************************************************************************
 * NAME:
 *    osGetTaskID
 *
 * SYNOPSYS:
 *    uint8 osGetTaskID(TaskHandler task)
 *
 * DESCRIPTION:
 *    This function finds the task id for the specified task function.
 *
 * PARAMETERS:
 *
 * OUTPUTS:
 *    Returns the task ID, or NO_TASKID if not found.
 *
 * REVISION HISTORY:
 *    Scot Browne (25 Feb 2005)
 *        Created.
 ****************************************************************************/
uint8 osGetTaskID(TaskHandler task)
{
   uint8 ix;  // loop variable
   const int *taskptr = (const int *)task;
   
   for (ix = 0; ix < taskmax; ix++ )
   {
      // return the task id if the task and function match
      if (*taskptr == *(const int *)tasks[ix].run)
         return ix;
   }

   // not found
   return NO_TASKID;
}

/*****************************************************************************
 * NAME:
 *    osRun
 *
 * SYNOPSYS:
 *    void osRun(void)
 *
 * DESCRIPTION:
 *    This is an infinite loop to run the OS.
 *    Once called, it never returns.
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * EXTERNAL VARIABLES MODIFIED:
 *
 * REVISION HISTORY:
 *    Glenn Greig (03 July 2005)
 *        Created.
 ****************************************************************************/
void osRun(void)
{
   for (;;)
   {
      TaskHandler task = osGetTask();
      task();
      updateClock(); 
   }
}