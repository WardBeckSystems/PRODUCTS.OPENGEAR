/*******************************************************************************
 * FILENAME:
 *    apptask.h
 *
 * PROJECT:
 *    M6205
 *
 * FILE DESCRIPTION:
 *    This is the main application task for the M6205 card.
 *    It can be run either directly (as a single main loop),
 *    or as a task managed by the gearos (openGear task manager).
 *
 *    To run it directly, just call runAppTask().
 *
 *    To run it within gearos, add:
 *       a) the task appTask() with initializer initAppTask(), and
 *       b) a timer to schedule the task (~20 ms timing interval), or
 *       c) an interrupt to schedule the task (signal using signalAppTask())
 *
 * REVISION HISTORY:
 *    Glenn Greig (27 August 2010)
 *       Created.
 ******************************************************************************/

#ifndef __APPTASK_H
#define __APPTASK_H

#include "common/types.h"
#include "boardtype.h"

// how often to run the task loop (milliseconds)
#ifndef NLC_LOG
#define APPTASK_INTERVAL   40
#else
#define APPTASK_INTERVAL   111 //Ali-Add 
#endif

/** Initializes the task to run with gearos */
void initAppTask(uint8 taskid);
/** Signals the task to execute one loop, when running under gearos */
void signalAppTask(void);
/** Debug tool: set 0 to pause, 2 to run, 1 to execute a single loop */
void setRunControl(uint8 value);

/** Runs the application without gearos. This function never returns. */
void runAppTask(void);

/** Single iteration of the main task loop (used for gearos) */
void appTask(void);

/** updates the dialnorm setting for FPGA */
void updateDialnorm(void);

uint8 isDtsInitialized(void);

#endif
