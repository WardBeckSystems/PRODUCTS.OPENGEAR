	.module timers.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\timers.c
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\timers.c
_numTimers:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\timers.c
	.dbsym s numTimers _numTimers c
_taskTimers:
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\timers.c
	.dbstruct 0 7 sTaskTimer
	.dbfield 0 task pfV
	.dbfield 2 taskid c
	.dbfield 3 ticks i
	.dbfield 5 countdown i
	.dbend
	.dbsym s taskTimers _taskTimers pS[sTaskTimer]
_oneShots:
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\timers.c
	.dbstruct 0 6 sOneShot
	.dbfield 0 countdown i
	.dbfield 2 action pfV
	.dbfield 4 next pS[sOneShot]
	.dbend
	.dbsym s oneShots _oneShots pS[sOneShot]
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\timers.c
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
; static OneShot    *oneShots = NULL;    // linked list of oneshot timers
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
;          osSignal(timer->taskid);
	ldd R16,z+2
	xcall _osSignal
	.dbline 95
;          timer->countdown = timer->ticks;
	movw R30,R20
	ldd R2,z+3
	ldd R3,z+4
	std z+6,R3
	std z+5,R2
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
	.dbfunc e resetTaskTimer _resetTaskTimer fV
;          timer -> R20,R21
;             ix -> R10
;         taskid -> R16
	.even
_resetTaskTimer::
	xcall push_xgset300C
	.dbline -1
	.dbline 121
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
; void resetTaskTimer(uint8 taskid )
; {
	.dbline 125
;    uint8 ix;     // loop variable for timers
; 
;    // find the task timers and reset its counter
;    for (ix = 0; ix < numTimers; ix++)
	clr R10
	xjmp L15
L12:
	.dbline 126
;    {
	.dbline 127
;       TaskTimer *timer = &taskTimers[ix];
	ldi R24,7
	mul R24,R10
	movw R20,R0
	lds R2,_taskTimers
	lds R3,_taskTimers+1
	add R20,R2
	adc R21,R3
	.dbline 129
; 
;       if (timer->taskid == taskid)              // found the task
	movw R30,R20
	ldd R2,z+2
	cp R2,R16
	brne L16
X3:
	.dbline 130
;       {
	.dbline 131
;          timer->countdown = timer->ticks;       // resetting to default timeout
	ldd R2,z+3
	ldd R3,z+4
	std z+6,R3
	std z+5,R2
	.dbline 132
;          break;
	xjmp L14
L16:
	.dbline 134
;       }
;    }
L13:
	.dbline 125
	inc R10
L15:
	.dbline 125
	lds R2,_numTimers
	cp R10,R2
	brlo L12
X4:
L14:
	.dbline -2
L11:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r timer 20 pS[sTaskTimer]
	.dbsym r ix 10 c
	.dbsym r taskid 16 c
	.dbend
	.dbfunc s updateOneShots _updateOneShots fV
;        nextptr -> R22,R23
;          timer -> R20,R21
	.even
_updateOneShots:
	xcall push_xgsetF000
	.dbline -1
	.dbline 163
; }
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
; static void updateOneShots(void)
; {
	.dbline 164
;    OneShot *timer    = oneShots;   // current timer in one-shot list
	lds R20,_oneShots
	lds R21,_oneShots+1
	.dbline 165
;    OneShot **nextptr = &oneShots;  // pointer to timer (to remove from list)
	ldi R22,<_oneShots
	ldi R23,>_oneShots
	xjmp L20
L19:
	.dbline 169
; 
;    // search one-shot timers for expired timers
;    while (timer != NULL)
;    {
	.dbline 170
;       timer->countdown--;
	movw R30,R20
	ldd R24,z+0
	ldd R25,z+1
	sbiw R24,1
	std z+1,R25
	std z+0,R24
	.dbline 173
; 
;       // if timer has expired, write flag and remove it from the list
;       if (timer->countdown == 0)
	ldd R2,z+0
	ldd R3,z+1
	tst R2
	brne L22
	tst R3
	brne L22
X5:
	.dbline 174
;       {
	.dbline 175
;          if (timer->action != NULL)
	ldd R2,z+2
	ldd R3,z+3
	tst R2
	brne X6
	tst R3
	breq L24
X6:
	.dbline 176
;             timer->action();
	ldd R26,z+2
	ldd R27,z+3
	movw R30,R26
	xcall xicallx
L24:
	.dbline 177
;          *nextptr = timer->next;
	movw R30,R20
	ldd R2,z+4
	ldd R3,z+5
	movw R30,R22
	std z+1,R3
	std z+0,R2
	.dbline 178
;       }
	xjmp L23
L22:
	.dbline 182
; 
;       // otherwise just step through
;       else
;       {
	.dbline 183
;          nextptr = &timer->next;
	movw R22,R20
	subi R22,252  ; offset = 4
	sbci R23,255
	.dbline 184
;       }
L23:
	.dbline 186
; 
;       timer = timer->next;
	movw R30,R20
	ldd R20,z+4
	ldd R21,z+5
	.dbline 187
;    }
L20:
	.dbline 168
	cpi R20,0
	cpc R20,R21
	breq X8
	xjmp L19
X8:
X7:
	.dbline -2
L18:
	.dbline 0 ; func end
	xjmp pop_xgsetF000
	.dbsym r nextptr 22 ppS[sOneShot]
	.dbsym r timer 20 pS[sOneShot]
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
	.dbline 215
;    updateOneShots();
	xcall _updateOneShots
	.dbline -2
L26:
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
	brne L28
	tst R11
	brne L28
X9:
	.dbline 250
;       numTimers = 0;
	clr R2
	sts _numTimers,R2
L28:
	.dbline 253
; 
;    // initialize all task timers
;    for (ix = 0; ix < numTimers; ix++)
	clr R10
	xjmp L33
L30:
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
L31:
	.dbline 253
	inc R10
L33:
	.dbline 253
	lds R2,_numTimers
	cp R10,R2
	brlo L30
X10:
	.dbline 261
; 
;    // install update function to be called every millisecond
;    setTickHandler(updateTimers);
	ldi R16,<PL_updateTimers
	ldi R17,>PL_updateTimers
	xcall _setTickHandler
	.dbline -2
L27:
	.dbline 0 ; func end
	xjmp pop_xgset303C
	.dbsym r timer 20 pS[sTaskTimer]
	.dbsym r ix 10 c
	.dbsym r timerCount 12 c
	.dbsym r timers 10 pS[sTaskTimer]
	.dbend
	.dbfunc e startOneShot _startOneShot fV
;            ptr -> R20,R21
;           wait -> R10,R11
;         action -> R18,R19
;          timer -> R16,R17
	.even
_startOneShot::
	xcall push_xgset300C
	ldd R10,y+4
	ldd R11,y+5
	.dbline -1
	.dbline 296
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
; void startOneShot(OneShot *timer, ActionFunc action, uint16 wait)
; {
	.dbline 298
;    // start the timer only if an action is provided
;    if (action != NULL)
	cpi R18,0
	cpc R18,R19
	brne X14
	xjmp L35
X14:
X11:
	.dbline 299
;    {
	.dbline 300
;       OneShot **ptr = &oneShots;
	ldi R20,<_oneShots
	ldi R21,>_oneShots
	xjmp L38
L37:
	.dbline 303
; 
;       while (*ptr != NULL )        // look for end of chain
;       {
	.dbline 304
;          if (*ptr != timer )    // make sure request isn't already in list
	movw R30,R20
	ldd R2,z+0
	ldd R3,z+1
	cp R2,R16
	cpc R3,R17
	breq L40
X12:
	.dbline 305
;          {
	.dbline 306
;             ptr = &((*ptr)->next);
	ldd R20,z+0
	ldd R21,z+1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 307
;          }
	xjmp L41
L40:
	.dbline 309
;          else
;          {
	.dbline 311
;             // re-initialize an existing timeout request
;             timer->action = action;
	movw R30,R16
	std z+3,R19
	std z+2,R18
	.dbline 312
;             timer->countdown = wait;
	std z+1,R11
	std z+0,R10
	.dbline 313
;             return;
	xjmp L34
L41:
	.dbline 315
;          }
;       }
L38:
	.dbline 302
	movw R30,R20
	ldd R2,z+0
	ldd R3,z+1
	tst R2
	brne L37
	tst R3
	brne L37
X13:
	.dbline 318
; 
;       // new timer - initialize it and add to the end of the list
;       timer->action = action;
	movw R30,R16
	std z+3,R19
	std z+2,R18
	.dbline 319
;       timer->countdown = wait;
	std z+1,R11
	std z+0,R10
	.dbline 320
;       timer->next = NULL;
	clr R2
	clr R3
	std z+5,R3
	std z+4,R2
	.dbline 321
;       *ptr = timer;
	movw R30,R20
	std z+1,R17
	std z+0,R16
	.dbline 322
;    }
L35:
	.dbline -2
L34:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r ptr 20 ppS[sOneShot]
	.dbsym r wait 10 i
	.dbsym r action 18 pfV
	.dbsym r timer 16 pS[sOneShot]
	.dbend
	.dbfunc e spinDelay _spinDelay fV
;         micros -> R16,R17
	.even
_spinDelay::
	.dbline -1
	.dbline 347
; }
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
; void spinDelay(uint16 micros)
; {
	.dbline 349
;    // AVR at 8MHz gives about 1.25 loops per microsecond
;    micros += micros / 4;
	movw R2,R16
	lsr R3
	ror R2
	lsr R3
	ror R2
	add R16,R2
	adc R17,R3
L43:
	.dbline 351
;    while (micros--)
;    {
	.dbline 353
;       // do nothing
;    }
L44:
	.dbline 350
	movw R2,R16
	subi R16,1
	sbci R17,0
	tst R2
	brne L43
	tst R3
	brne L43
X15:
	.dbline -2
L42:
	.dbline 0 ; func end
	ret
	.dbsym r micros 16 i
	.dbend
; }
	.area  func_lit
PL_updateTimers:	.word `_updateTimers
