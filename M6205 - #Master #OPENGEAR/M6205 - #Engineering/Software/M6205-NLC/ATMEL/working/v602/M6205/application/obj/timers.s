	.module timers.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\zeuslib\common\timers.c
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\zeuslib\common\timers.c
_numTimers:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\zeuslib\common\timers.c
	.dbsym s numTimers _numTimers c
_taskTimers:
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\zeuslib\common\timers.c
	.dbstruct 0 7 sTaskTimer
	.dbfield 0 task pfV
	.dbfield 2 taskid c
	.dbfield 3 ticks i
	.dbfield 5 countdown i
	.dbend
	.dbsym s taskTimers _taskTimers pS[sTaskTimer]
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\zeuslib\common\timers.c
	.dbfunc s updateTaskTimers _updateTaskTimers fV
;          timer -> R20,R21
;             ix -> R10
	.even
_updateTaskTimers:
	xcall push_xgset300C
	.dbline -1
	.dbline 81
; // Filename: timers.c
; // Project: OGP-SDK-AVR openGear AVR Software Development Kit for the ZTC-8399
; //                                                                          
; // Copyright (c) 2009 Ross Video Limited. www.rossvideo.com                 
; //                                                                          
; // This file is distributed under the terms of the License Agreement made   
; // between Ross Video Limited and you, as licensee, (the "License"). Use of 
; // this file by you constitutes your agreement to be bound by the License.  
; // If you do not intend to be bound by the License, then you must immediately
; // cease to use this file and delete all copies of it from your system and/or
; // equipment. In the event of any conflict or inconsistency between the      
; // License and the statements made herein, the provisions of the License shall
; // govern.                                                                  
; //                                                                          
; // This file is owned and controlled by and the property of Ross Video Ltd. 
; // and may be reproduced by you solely for design, simulation, implementation
; // and creation of design files limited to openGear devices or technologies. 
; // Any unauthorized use, including use with non-openGear devices or          
; // technologies is expressly prohibited and immediately terminates your     
; // license. You are prohibited from reverse engineering this file and from  
; // modifying it in any way without the express prior written consent of     
; // Ross Video Ltd, which may be withheld for any reason. Any reproduction by
; // you of this file must acknowledge in writing that it is the property of  
; // Ross Video Ltd and used under license.                                   
; //                                                                          
; // This file is provided without any express or implied warranties, including,
; // but not limited to, the implied warranties of merchantability and fitness
; // for a particular purpose. It is not intended for use in life support     
; // appliances, devices, or systems. Use in such applications is expressly   
; // prohibited.                                                              
; //                                                                          
; // Ross Video Inc. makes no guarantee or representations regarding the use  
; // of, or the results of the use of, the software and documentation in terms 
; // of correctness, accuracy, reliability, currency, or otherwise; and you   
; // rely on the software, documentation and results solely at your own risk. 
; //                                                                          
; // "openGear" is a trade-mark of Ross Video Limited.  All rights reserved. 
; //                                                                          
; // $Revision: 1.1 $ $Date: 2009/05/08 16:00:48 $                            
; //                                                                          
; // Description:
; //      Timer services for Zeus AVR Framework.
; 
; 
; #include "common/types.h"
; 
; #include "common/clock.h"
; #include "common/gearos.h"
; #include "common/timers.h"
; 
; /*** VARIABLE DECLARATIONS    ***/
; static uint8      numTimers = 0;       // number of task timers
; static TaskTimer  *taskTimers = NULL;  // array of task timers for os
; //Ali-Rem static OneShot    *oneShots = NULL;    // linked list of oneshot timers
; 
; /*****************************************************************************
;  * NAME:
;  *    updateTaskTimers
;  *
;  * SYNOPSYS:
;  *    void updateTaskTimers(void)
;  *
;  * DESCRIPTION:
;  *    Updates the task timers when a clock tick occurs.
;  *    Decrements the countdown timer for each task timer, and signals
;  *    the task for any timer which has expired.
;  *
;  * PARAMETERS:
;  *    none
;  *
;  * OUTPUTS:
;  *    none
;  *
;  * REVISION HISTORY:
;  *    Scot Browne (10 Jan 2005)
;  *        Created.
;  *    Glenn Greig (30 Jun 2005)
;  *        Integrated with other framework code.
;  ****************************************************************************/
; static void updateTaskTimers(void)
; {
	.dbline 85
;    uint8 ix;     // loop variable for timers
; 
;    // decrement task timers and notify task if timer has expired
;    for (ix = 0; ix < numTimers; ix++)
	clr R10
	xjmp L8
L5:
	.dbline 86
;    {
	.dbline 87
;       TaskTimer *timer = &taskTimers[ix];
	ldi R24,7
	mul R24,R10
	movw R20,R0
	lds R2,_taskTimers
	lds R3,_taskTimers+1
	add R20,R2
	adc R21,R3
	.dbline 89
; 
;       timer->countdown--;
	movw R24,R20
	adiw R24,5
	movw R30,R24
	ldd R24,z+0
	ldd R25,z+1
	sbiw R24,1
	std z+1,R25
	std z+0,R24
	.dbline 92
; 
;       // if timer has expired, notify the OS and reset the timer
;       if (timer->countdown == 0)
	movw R30,R20
	ldd R2,z+5
	ldd R3,z+6
	tst R2
	brne L9
	tst R3
	brne L9
X0:
	.dbline 93
;       {
	.dbline 94
;          timer->countdown = timer->ticks;
	ldd R2,z+3
	ldd R3,z+4
	std z+6,R3
	std z+5,R2
	.dbline 95
;          osSignal(timer->taskid);
	ldd R16,z+2
	xcall _osSignal
	.dbline 96
;       }
L9:
	.dbline 97
;    }
L6:
	.dbline 85
	inc R10
L8:
	.dbline 85
	lds R2,_numTimers
	cp R10,R2
	brsh X2
	xjmp L5
X2:
X1:
	.dbline -2
L4:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r timer 20 pS[sTaskTimer]
	.dbsym r ix 10 c
	.dbend
	.dbfunc e updateTimers _updateTimers fV
	.even
_updateTimers::
	.dbline -1
	.dbline 213
; }
; 
; /*****************************************************************************
;  * NAME:
;  *    resetTaskTimer
;  *
;  * SYNOPSYS:
;  *    void resetTaskTimer(uint8 taskid)
;  *
;  * DESCRIPTION:
;  *   resets task timer to its default tick value. Allows it to continue running as usual.
;  *
;  * PARAMETERS:
;  *    none
;  *
;  * OUTPUTS:
;  *    none
;  *
;  * REVISION HISTORY:
;  *    Scot Browne (4 Aug 2005)
;  *        Created.
;  ****************************************************************************/
; /*Ali-Rem Start void resetTaskTimer(uint8 taskid )
; {
;    uint8 ix;     // loop variable for timers
; 
;    // find the task timers and reset its counter
;    for (ix = 0; ix < numTimers; ix++)
;    {
;       TaskTimer *timer = &taskTimers[ix];
; 
;       if (timer->taskid == taskid)              // found the task
;       {
;          timer->countdown = timer->ticks;       // resetting to default timeout
;          break;
;       }
;    }
; }//Ali-Rem End */
; 
; /*****************************************************************************
;  * NAME:
;  *    updateOneShots
;  *
;  * SYNOPSYS:
;  *    void updateOneShots(void)
;  *
;  * DESCRIPTION:
;  *    Updates all one-shot timers when a clock tick occurs.
;  *    This decrements the counter for each timer.
;  *    If a timer has expired, its action is performed and it is removed from the
;  *    list of active oneshot timers.
;  *
;  * PARAMETERS:
;  *    none
;  *
;  * OUTPUTS:
;  *    none
;  *
;  * REVISION HISTORY:
;  *    Scot Browne (10 Jan 2005)
;  *        Created.
;  *    Glenn Greig (30 Jun 2005)
;  *        Integrated with other framework code.
;  ****************************************************************************/
; /*Ali-Rem Start static void updateOneShots(void)
; {
;    OneShot *timer    = oneShots;   // current timer in one-shot list
;    OneShot **nextptr = &oneShots;  // pointer to timer (to remove from list)
; 
;    // search one-shot timers for expired timers
;    while (timer != NULL)
;    {
;       timer->countdown--;
; 
;       // if timer has expired, write flag and remove it from the list
;       if (timer->countdown == 0)
;       {
;          if (timer->action != NULL)
;             timer->action();
;          *nextptr = timer->next;
;       }
; 
;       // otherwise just step through
;       else
;       {
;          nextptr = &timer->next;
;       }
; 
;       timer = timer->next;
;    }
; } //Ali-Rem End */
; 
; /*****************************************************************************
;  * NAME:
;  *    updateTimers
;  *
;  * SYNOPSYS:
;  *    void updateTimers(void)
;  *
;  * DESCRIPTION:
;  *    Updates both repeating and one-shot timers when a clock tick occurs.
;  *
;  * PARAMETERS:
;  *    none
;  *
;  * OUTPUTS:
;  *    none
;  *
;  * REVISION HISTORY:
;  *    Scot Browne (10 Jan 2005)
;  *        Created.
;  *    Glenn Greig (30 Jun 2005)
;  *        Integrated with other framework code.
;  ****************************************************************************/
; void updateTimers(void)
; {
	.dbline 214
;    updateTaskTimers();
	xcall _updateTaskTimers
	.dbline -2
L11:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e initTaskTimers _initTaskTimers fV
;          timer -> R20,R21
;             ix -> R10
;     timerCount -> R12
;         timers -> R10,R11
	.even
_initTaskTimers::
	xcall push_xgset303C
	mov R12,R18
	movw R10,R16
	.dbline -1
	.dbline 244
;    //Ali-Rem updateOneShots();
; }
; 
; /*****************************************************************************
;  * NAME:
;  *    initTaskTimers
;  *
;  * SYNOPSYS:
;  *    void initTaskTimers(TaskTimer *timers, uint8 timerCount)
;  *
;  * DESCRIPTION:
;  *    This initializes the task timers used by the GearOs.
;  *    It stores a pointer to array of task timers, initializes each one
;  *    with its task ID, and sets the countdown timer to its initial value.
;  *
;  * PARAMETERS:
;  *    timers - an array of task timers
;  *    timerCount - number of timers in the array
;  *
;  * OUTPUTS:
;  *    none
;  *
;  * REVISION HISTORY:
;  *    Scot Browne (10 Jan 2005)
;  *        Created.
;  *    Glenn Greig (30 Jun 2005)
;  *        Integrated with other framework code.
;  ****************************************************************************/
; void initTaskTimers(TaskTimer *timers, uint8 timerCount)
; {
	.dbline 247
;    uint8 ix;  // loop variable
; 
;    taskTimers = timers;
	sts _taskTimers+1,R11
	sts _taskTimers,R10
	.dbline 248
;    numTimers  = timerCount;
	sts _numTimers,R12
	.dbline 249
;    if (timers == NULL)
	tst R10
	brne L13
	tst R11
	brne L13
X3:
	.dbline 250
;       numTimers = 0;
	clr R2
	sts _numTimers,R2
L13:
	.dbline 253
; 
;    // initialize all task timers
;    for (ix = 0; ix < numTimers; ix++)
	clr R10
	xjmp L18
L15:
	.dbline 254
;    {
	.dbline 255
;       TaskTimer *timer = &taskTimers[ix];
	ldi R24,7
	mul R24,R10
	movw R20,R0
	lds R2,_taskTimers
	lds R3,_taskTimers+1
	add R20,R2
	adc R21,R3
	.dbline 256
;       timer->taskid = osGetTaskID(timer->task);
	movw R30,R20
	ldd R16,z+0
	ldd R17,z+1
	xcall _osGetTaskID
	movw R30,R20
	std z+2,R16
	.dbline 257
;       timer->countdown = timer->ticks;
	ldd R2,z+3
	ldd R3,z+4
	std z+6,R3
	std z+5,R2
	.dbline 258
;    }
L16:
	.dbline 253
	inc R10
L18:
	.dbline 253
	lds R2,_numTimers
	cp R10,R2
	brlo L15
X4:
	.dbline 261
; 
;    // install update function to be called every millisecond
;    setTickHandler(updateTimers);
	ldi R16,<PL_updateTimers
	ldi R17,>PL_updateTimers
	xcall _setTickHandler
	.dbline -2
L12:
	.dbline 0 ; func end
	xjmp pop_xgset303C
	.dbsym r timer 20 pS[sTaskTimer]
	.dbsym r ix 10 c
	.dbsym r timerCount 12 c
	.dbsym r timers 10 pS[sTaskTimer]
	.dbend
; }
; 
; /*****************************************************************************
;  * NAME:
;  *    startOneShot
;  *
;  * SYNOPSYS:
;  *    void startOneShot(OneShot *timer, ActionFunc action, uint16 wait)
;  *
;  * DESCRIPTION:
;  *    Starts a one-shot timer to schedule an action to be performed later.
;  *    The action will be performed during the clock update and MUST be tiny.
;  *    Permitted action functions are:
;  *       1. signal a task to run
;  *       2. set a flag
;  *       3. turn a LED on or off
;  *
;  * PARAMETERS:
;  *    timer  - structure holding info about this oneshot timer.
;  *    action - function to be performed when the timer expires.
;  *    wait   - timer duration in milliseconds.
;  *
;  * OUTPUTS:
;  *    none
;  *
;  * REVISION HISTORY:
;  *    Scot Browne (30 May 2005)
;  *        Created.
;  *    Glenn Greig (30 Jun 2005)
;  *        Integrated with other framework code.
;  *    Glenn Greig (17 Aug 2005)
;  *        Changed parameters - now uses an action function.
;  ****************************************************************************/
; /*Ali-Rem Start void startOneShot(OneShot *timer, ActionFunc action, uint16 wait)
; {
;    // start the timer only if an action is provided
;    if (action != NULL)
;    {
;       OneShot **ptr = &oneShots;
; 
;       while (*ptr != NULL )        // look for end of chain
;       {
;          if (*ptr != timer )    // make sure request isn't already in list
;          {
;             ptr = &((*ptr)->next);
;          }
;          else
;          {
;             // re-initialize an existing timeout request
;             timer->action = action;
;             timer->countdown = wait;
;             return;
;          }
;       }
; 
;       // new timer - initialize it and add to the end of the list
;       timer->action = action;
;       timer->countdown = wait;
;       timer->next = NULL;
;       *ptr = timer;
;    }
; }//Ali-Rem End */
; 
; /*****************************************************************************
;  * NAME:
;  *    spinDelay
;  *
;  * SYNOPSYS:
;  *    void spinDelay(uint16 micros)
;  *
;  * DESCRIPTION:
;  *    Brute force blocking delay spins CPU cycles for the given timeout.
;  *    The delay is accurate to about 10% for the AVR at 8MHz.
;  *
;  * PARAMETERS:
;  *    micros - approx delay in microseconds.
;  *
;  * OUTPUTS:
;  *    none
;  *
;  * REVISION HISTORY:
;  *    Glenn Greig (28 May 2007)
;  *        Created.
;  ****************************************************************************/
; /*Ali-Rem Start void spinDelay(uint16 micros)
; {
;    // AVR at 8MHz gives about 1.25 loops per microsecond
;    micros += micros / 4;
;    while (micros--)
;    {
;       // do nothing
;    }
; }//Ali-Rem End */
	.area  func_lit
PL_updateTimers:	.word `_updateTimers
