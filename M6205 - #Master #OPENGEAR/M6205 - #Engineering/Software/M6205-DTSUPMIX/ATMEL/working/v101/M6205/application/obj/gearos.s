	.module gearos.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\gearos.c
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\gearos.c
_taskmax:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\gearos.c
	.dbsym s taskmax _taskmax c
_tasks:
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\gearos.c
	.dbstruct 0 1 .2
	.dbfield 0 signal F[0:1]
	.dbfield 0 reserved F[1:7]
	.dbend
	.dbstruct 0 5 .3
	.dbfield 0 init pfV
	.dbfield 2 run pfV
	.dbfield 4 event S[.2]
	.dbend
	.dbsym s tasks _tasks pS[.3]
_idletask:
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\gearos.c
	.dbsym s idletask _idletask pfV
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\gearos.c
	.dbfunc s osIdleTask _osIdleTask fV
	.even
_osIdleTask:
	.dbline -1
	.dbline 81
; // Filename: gearos.c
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
; // $Revision: 1.1 $ $Date: 2009/05/08 16:00:47 $                            
; //                                                                          
; // Description:
; //      Simple non-pre-emptive task scheduler for Zeus AVR products.
; 
; 
; #include <ioCAN128v.h>
; #include <macros.h>
; 
; #include "common/clock.h"
; #include "common/gearos.h"
; 
; /*** VARIABLE DECLARATIONS    ***/
; static uint8       taskmax = 0;        // number of tasks in application
; static OsTask      *tasks = NULL;      // where is list of tasks
; static TaskHandler idletask = NULL;    // extra task to run during idle task
; 
; /*****************************************************************************
;  * NAME:
;  *    osIdleTask
;  *
;  * SYNOPSYS:
;  *    void osIdleTask(void)
;  *
;  * DESCRIPTION:
;  *    Generic idle task which is run if there is nothing else to run.
;  *    It can also run an application-specific idle task which is
;  *    installed using setIdleTask(). 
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
; static void osIdleTask(void)
; {
	.dbline 83
;    // if there is an application-specific idle function, call it
;    if (idletask != NULL)
	lds R2,_idletask
	lds R3,_idletask+1
	tst R2
	brne X0
	tst R3
	breq L5
X0:
	.dbline 84
;        idletask();
	movw R30,R2
	xcall xicallx
L5:
	.dbline 87
; 
;    // kick the watchdog
;    WDR();
	wdr
	.dbline -2
L4:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc s osGetTask _osGetTask fpfV
;             ix -> R16
	.even
_osGetTask:
	.dbline -1
	.dbline 114
; }
; 
; /*****************************************************************************
;  * NAME:
;  *    osGetTask
;  *
;  * SYNOPSYS:
;  *    void osGetTask (void)
;  *
;  * DESCRIPTION:
;  *    This function will return next task that needs to run.
;  *    If no task is ready, it will return the idle task.
;  *
;  * PARAMETERS:
;  *    none
;  *
;  * OUTPUTS:
;  *    returns the task to run.
;  *
;  * REVISION HISTORY:
;  *    Scot Browne (10 Jan 2005)
;  *        Created.
;  *    Glenn Greig (30 Jun 2005)
;  *        Integrated with other framework code.
;  ****************************************************************************/
; static TaskHandler osGetTask(void)
; {
	.dbline 117
;    uint8 ix;  // loop variable
;    
;    for (ix = 0; ix < taskmax; ix++)
	clr R16
	xjmp L11
L8:
	.dbline 118
;    {
	.dbline 120
;       // if the task is signalled, clear the event and run the task
;       if (tasks[ix].event.signal)
	ldi R24,5
	mul R24,R16
	movw R30,R0
	lds R2,_tasks
	lds R3,_tasks+1
	add R30,R2
	adc R31,R3
	ldd R24,z+4
	andi R24,1
	breq L12
X1:
	.dbline 121
;       {
	.dbline 122
;          tasks[ix].event.signal = FALSE;
	ldi R24,5
	mul R24,R16
	movw R24,R0
	add R24,R2
	adc R25,R3
	adiw R24,4
	movw R30,R24
	ldd R24,z+0
	andi R24,254
	std z+0,R24
	.dbline 123
;          return tasks[ix].run;
	ldi R24,5
	mul R24,R16
	movw R30,R0
	lds R2,_tasks
	lds R3,_tasks+1
	add R30,R2
	adc R31,R3
	ldd R16,z+2
	ldd R17,z+3
	xjmp L7
L12:
	.dbline 125
;       }
;    }
L9:
	.dbline 117
	inc R16
L11:
	.dbline 117
	lds R2,_taskmax
	cp R16,R2
	brlo L8
X2:
	.dbline 128
;    
;    // if nobody is ready, just run the idle task
;    return osIdleTask;
	ldi R16,<PL_osIdleTask
	ldi R17,>PL_osIdleTask
	.dbline -2
L7:
	.dbline 0 ; func end
	ret
	.dbsym r ix 16 c
	.dbend
	.dbfunc e osInit _osInit fV
;           init -> R12,R13
;             ix -> R10
;       numtasks -> R10
;       tasklist -> R12,R13
	.even
_osInit::
	xcall push_xgset003C
	mov R10,R18
	movw R12,R16
	.dbline -1
	.dbline 153
; }
; 
; /*****************************************************************************
;  * NAME:
;  *    osInit
;  *
;  * SYNOPSYS:
;  *    void osInit (void)
;  *
;  * DESCRIPTION:
;  *    This function sets up the os and calls all task initializers.
;  *
;  * PARAMETERS:
;  *    tasklist - the array of tasks to run
;  *    numtasks - the number of tasks in tasklist
;  *
;  * OUTPUTS:
;  *    none
;  *
;  * REVISION HISTORY:
;  *    Scot Browne (10 Jan 2005)
;  *        Created.
;  ****************************************************************************/
; void osInit(OsTask *tasklist, uint8 numtasks)
; {
	.dbline 157
;    uint8 ix;  // loop variable
;    
;    // save the task list
;    tasks   = tasklist;
	sts _tasks+1,R13
	sts _tasks,R12
	.dbline 158
;    taskmax = numtasks;
	sts _taskmax,R10
	.dbline 161
; 
;    // initialize all tasks
;    for (ix = 0; ix < taskmax; ix++)
	clr R10
	xjmp L18
L15:
	.dbline 162
;    {
	.dbline 163
;       InitHandler init = tasks[ix].init;
	ldi R24,5
	mul R24,R10
	movw R30,R0
	lds R2,_tasks
	lds R3,_tasks+1
	add R30,R2
	adc R31,R3
	ldd R12,z+0
	ldd R13,z+1
	.dbline 164
;       if (init != NULL)
	tst R12
	brne X3
	tst R13
	breq L19
X3:
	.dbline 165
;          init(ix);
	mov R16,R10
	movw R30,R12
	xcall xicallx
L19:
	.dbline 166
;    }
L16:
	.dbline 161
	inc R10
L18:
	.dbline 161
	lds R2,_taskmax
	cp R10,R2
	brlo L15
X4:
	.dbline -2
L14:
	.dbline 0 ; func end
	xjmp pop_xgset003C
	.dbsym r init 12 pfV
	.dbsym r ix 10 c
	.dbsym r numtasks 10 c
	.dbsym r tasklist 12 pS[.3]
	.dbend
	.dbfunc e osSetIdleTask _osSetIdleTask fV
;        settask -> R16,R17
	.even
_osSetIdleTask::
	.dbline -1
	.dbline 190
; }
; 
; /*****************************************************************************
;  * NAME:
;  *    osSetIdleTask
;  *
;  * SYNOPSYS:
;  *    void osSetIdleTask(TaskHandler settask);
;  *
;  * DESCRIPTION:
;  *    This function sets up idle task to run any function requesteed
;  *
;  * PARAMETERS:
;  *
;  * OUTPUTS: void
;  *
;  * EXTERNAL VARIABLES MODIFIED:
;  *
;  * REVISION HISTORY:
;  *    Scot Browne (10 Jan 2005)
;  *        Created.
;  ****************************************************************************/
; void  osSetIdleTask(TaskHandler settask)
; {
	.dbline 191
;    idletask = settask;
	sts _idletask+1,R17
	sts _idletask,R16
	.dbline -2
L21:
	.dbline 0 ; func end
	ret
	.dbsym r settask 16 pfV
	.dbend
	.dbfunc e osSignal _osSignal fV
;          cSREG -> R10
;           task -> R16
	.even
_osSignal::
	st -y,R10
	.dbline -1
	.dbline 215
; }
; 
; /*****************************************************************************
;  * NAME:
;  *    osSignal
;  *
;  * SYNOPSYS:
;  *    void osSignal (uint8 task)
;  *
;  * DESCRIPTION:
;  *    This function notifies OS that task should run.
;  *
;  * PARAMETERS:
;  *
;  * OUTPUTS: void
;  *
;  * EXTERNAL VARIABLES MODIFIED:
;  *
;  * REVISION HISTORY:
;  *    Scot Browne (25 Feb 2005)
;  *        Created.
;  ****************************************************************************/
; void osSignal(uint8 task)
; {
	.dbline 216
;    if (task < taskmax)
	lds R2,_taskmax
	cp R16,R2
	brsh L23
X5:
	.dbline 217
;    {
	.dbline 218
;       uint8 cSREG = SREG;                // save status register
	in R10,0x3f
	.dbline 219
;       CLI();                             // no interruptions during updates
	cli
	.dbline 220
;       tasks[task].event.signal = TRUE;   // task set ready to run
	ldi R24,5
	mul R24,R16
	movw R24,R0
	lds R2,_tasks
	lds R3,_tasks+1
	add R24,R2
	adc R25,R3
	adiw R24,4
	movw R30,R24
	ldd R24,z+0
	ori R24,1
	std z+0,R24
	.dbline 221
;       SREG = cSREG;                      // restore status register
	out 0x3f,R10
	.dbline 222
;    }
L23:
	.dbline -2
L22:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r cSREG 10 c
	.dbsym r task 16 c
	.dbend
	.dbfunc e osGetTaskID _osGetTaskID fc
;        taskptr -> R12,R13
;             ix -> R10
;           task -> R16,R17
	.even
_osGetTaskID::
	xcall push_xgset003C
	.dbline -1
	.dbline 245
; }
; 
; /*****************************************************************************
;  * NAME:
;  *    osGetTaskID
;  *
;  * SYNOPSYS:
;  *    uint8 osGetTaskID(TaskHandler task)
;  *
;  * DESCRIPTION:
;  *    This function finds the task id for the specified task function.
;  *
;  * PARAMETERS:
;  *
;  * OUTPUTS:
;  *    Returns the task ID, or NO_TASKID if not found.
;  *
;  * REVISION HISTORY:
;  *    Scot Browne (25 Feb 2005)
;  *        Created.
;  ****************************************************************************/
; uint8 osGetTaskID(TaskHandler task)
; {
	.dbline 247
;    uint8 ix;  // loop variable
;    const int *taskptr = (const int *)task;
	movw R12,R16
	.dbline 249
;    
;    for (ix = 0; ix < taskmax; ix++ )
	clr R10
	xjmp L29
L26:
	.dbline 250
;    {
	.dbline 252
;       // return the task id if the task and function match
;       if (*taskptr == *(const int *)tasks[ix].run)
	ldi R24,5
	mul R24,R10
	movw R30,R0
	lds R2,_tasks
	lds R3,_tasks+1
	add R30,R2
	adc R31,R3
	ldd R26,z+2
	ldd R27,z+3
	movw R30,R26
	elpm R2,Z+
	elpm R3,Z
	movw R30,R12
	elpm R4,Z+
	elpm R5,Z
	cp R4,R2
	cpc R5,R3
	brne L30
X6:
	.dbline 253
;          return ix;
	mov R16,R10
	xjmp L25
L30:
	.dbline 254
;    }
L27:
	.dbline 249
	inc R10
L29:
	.dbline 249
	lds R2,_taskmax
	cp R10,R2
	brlo L26
X7:
	.dbline 257
; 
;    // not found
;    return NO_TASKID;
	ldi R16,255
	.dbline -2
L25:
	.dbline 0 ; func end
	xjmp pop_xgset003C
	.dbsym r taskptr 12 pkI
	.dbsym r ix 10 c
	.dbsym r task 16 pfV
	.dbend
	.dbfunc e osRun _osRun fV
;           task -> R10,R11
	.even
_osRun::
	st -y,R10
	st -y,R11
	.dbline -1
	.dbline 282
; }
; 
; /*****************************************************************************
;  * NAME:
;  *    osRun
;  *
;  * SYNOPSYS:
;  *    void osRun(void)
;  *
;  * DESCRIPTION:
;  *    This is an infinite loop to run the OS.
;  *    Once called, it never returns.
;  *
;  * PARAMETERS:
;  *
;  * OUTPUTS: void
;  *
;  * EXTERNAL VARIABLES MODIFIED:
;  *
;  * REVISION HISTORY:
;  *    Glenn Greig (03 July 2005)
;  *        Created.
;  ****************************************************************************/
; void osRun(void)
; {
	.dbline 283
;    for (;;)
L33:
	.dbline 284
;    {
	.dbline 285
;       TaskHandler task = osGetTask();
	xcall _osGetTask
	movw R10,R16
	.dbline 286
;       task();
	movw R30,R10
	xcall xicallx
	.dbline 287
;       updateClock(); 
	xcall _updateClock
	.dbline 288
;    }
	.dbline 283
	.dbline 283
	xjmp L33
X8:
	.dbline -2
L32:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r task 10 pfV
	.dbend
; }
	.area  func_lit
PL_osIdleTask:	.word `_osIdleTask
