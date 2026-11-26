/*******************************************************************************
 * FILENAME:
 *    tasklist.c
 *
 * PROJECT:
 *    M6205 3G
 *
 * FILE DESCRIPTION:
 *    Defines the gearos tasks for the M6205 software.
 *
 * REVISION HISTORY:
 *    Glenn Greig (24 August 2010)
 *      Created based on the OGP-SDK-AVR openGear AVR Software Development Kit,
 *      as licensed by Ross Video Limited.
 ******************************************************************************/

#include "tasklist.h"
#include "apptask.h"
#include "logtask.h"
#include "boardtype.h"
 
#include "common/gearos.h"
#include "common/candrv.h"
#include "common/headroom.h"
#include "common/timers.h"

#include "framework/parman.h"
#include "framework/statmon.h"
#include "framework/logman.h"

// this is the list of tasks, in order of priority
OsTask osTaskList[] =
{
//#ifdef NLC_LOG
   //{ initLogTask,  LogTask,   	 	    0 },
//#endif   
   { setCanTaskID, canReceive,          0 },
   { initAppTask,  appTask,             0 },
   { NULL,         reportStatus,        0 },
// for now, we will manage EE storage manually   
//Ali-Rem   { NULL,          eeSaveTask,         0 }, 
};
#define NUM_TASKS (sizeof(osTaskList) / sizeof(OsTask))

// this is the list of timers
TaskTimer osTimers[] =
{
//#ifdef NLC_LOG
   //{ LogTask,   	   0,	            1000,   0 },
//#endif   
   { reportStatus,     0,   MONITOR_INTERVAL,   0 },
   { appTask,          0,   APPTASK_INTERVAL,   0 },
// for now, we will manage EE storage manually   
//Ali-Rem   { eeSaveTask,       0,   EE_TICK_INTERVAL,   0 },
};
#define NUM_TIMERS (sizeof(osTimers) / sizeof(TaskTimer))

/**
 *  initialize gearos
 *  set up the task list, the idle task and the timers
 */
void initTaskList(void)
{
   osInit(osTaskList, NUM_TASKS);
   //Ali-Rem osSetIdleTask(headroomCounter);
   initTaskTimers(osTimers, NUM_TIMERS);
}

