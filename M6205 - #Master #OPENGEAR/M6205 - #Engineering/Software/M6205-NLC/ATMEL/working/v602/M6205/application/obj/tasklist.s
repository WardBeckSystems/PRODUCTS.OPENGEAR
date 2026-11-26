	.module tasklist.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\application\tasklist.c
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\application\tasklist.c
_osTaskList::
	.blkw 1
	.area idata
	.word PL_initLogTask
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\application\tasklist.c
	.blkw 1
	.area idata
	.word PL_LogTask
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\application\tasklist.c
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\application\tasklist.c
	.blkw 1
	.area idata
	.word PL_setCanTaskID
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\application\tasklist.c
	.blkw 1
	.area idata
	.word PL_canReceive
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\application\tasklist.c
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\application\tasklist.c
	.blkw 1
	.area idata
	.word PL_initAppTask
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\application\tasklist.c
	.blkw 1
	.area idata
	.word PL_appTask
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\application\tasklist.c
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\application\tasklist.c
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\application\tasklist.c
	.blkw 1
	.area idata
	.word PL_reportStatus
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\application\tasklist.c
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\application\tasklist.c
	.dbstruct 0 1 .1
	.dbfield 0 signal F[0:1]
	.dbfield 0 reserved F[1:7]
	.dbend
	.dbstruct 0 5 .2
	.dbfield 0 init pfV
	.dbfield 2 run pfV
	.dbfield 4 event S[.1]
	.dbend
	.dbsym e osTaskList _osTaskList A[20:4]S[.2]
_osTimers::
	.blkw 1
	.area idata
	.word PL_LogTask
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\application\tasklist.c
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\application\tasklist.c
	.blkb 2
	.area idata
	.word 1000
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\application\tasklist.c
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\application\tasklist.c
	.blkw 1
	.area idata
	.word PL_reportStatus
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\application\tasklist.c
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\application\tasklist.c
	.blkb 2
	.area idata
	.word 1000
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\application\tasklist.c
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\application\tasklist.c
	.blkw 1
	.area idata
	.word PL_appTask
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\application\tasklist.c
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\application\tasklist.c
	.blkb 2
	.area idata
	.word 111
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\application\tasklist.c
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\application\tasklist.c
	.dbstruct 0 7 sTaskTimer
	.dbfield 0 task pfV
	.dbfield 2 taskid c
	.dbfield 3 ticks i
	.dbfield 5 countdown i
	.dbend
	.dbsym e osTimers _osTimers A[21:3]S[sTaskTimer]
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\application\tasklist.c
	.dbfunc e initTaskList _initTaskList fV
	.even
_initTaskList::
	.dbline -1
	.dbline 63
; /*******************************************************************************
;  * FILENAME:
;  *    tasklist.c
;  *
;  * PROJECT:
;  *    M6205 3G
;  *
;  * FILE DESCRIPTION:
;  *    Defines the gearos tasks for the M6205 software.
;  *
;  * REVISION HISTORY:
;  *    Glenn Greig (24 August 2010)
;  *      Created based on the OGP-SDK-AVR openGear AVR Software Development Kit,
;  *      as licensed by Ross Video Limited.
;  ******************************************************************************/
; 
; #include "tasklist.h"
; #include "apptask.h"
; #include "logtask.h"
; #include "boardtype.h"
;  
; #include "common/gearos.h"
; #include "common/candrv.h"
; #include "common/headroom.h"
; #include "common/timers.h"
; 
; #include "framework/parman.h"
; #include "framework/statmon.h"
; #include "framework/logman.h"
; 
; // this is the list of tasks, in order of priority
; OsTask osTaskList[] =
; {
; #ifdef NLC_LOG
;    { initLogTask,  LogTask,   	 	    0 },
; #endif   
;    { setCanTaskID, canReceive,          0 },
;    { initAppTask,  appTask,             0 },
;    { NULL,         reportStatus,        0 },
; // for now, we will manage EE storage manually   
; //Ali-Rem   { NULL,          eeSaveTask,         0 }, 
; };
; #define NUM_TASKS (sizeof(osTaskList) / sizeof(OsTask))
; 
; // this is the list of timers
; TaskTimer osTimers[] =
; {
; #ifdef NLC_LOG
;    { LogTask,   	   0,	            1000,   0 },
; #endif   
;    { reportStatus,     0,   MONITOR_INTERVAL,   0 },
;    { appTask,          0,   APPTASK_INTERVAL,   0 },
; // for now, we will manage EE storage manually   
; //Ali-Rem   { eeSaveTask,       0,   EE_TICK_INTERVAL,   0 },
; };
; #define NUM_TIMERS (sizeof(osTimers) / sizeof(TaskTimer))
; 
; /**
;  *  initialize gearos
;  *  set up the task list, the idle task and the timers
;  */
; void initTaskList(void)
; {
	.dbline 64
;    osInit(osTaskList, NUM_TASKS);
	ldi R18,4
	ldi R16,<_osTaskList
	ldi R17,>_osTaskList
	xcall _osInit
	.dbline 66
;    //Ali-Rem osSetIdleTask(headroomCounter);
;    initTaskTimers(osTimers, NUM_TIMERS);
	ldi R18,3
	ldi R16,<_osTimers
	ldi R17,>_osTimers
	xcall _initTaskTimers
	.dbline -2
L4:
	.dbline 0 ; func end
	ret
	.dbend
; }
; 
	.area  func_lit
PL_reportStatus:	.word `_reportStatus
PL_appTask:	.word `_appTask
PL_initAppTask:	.word `_initAppTask
PL_canReceive:	.word `_canReceive
PL_setCanTaskID:	.word `_setCanTaskID
PL_LogTask:	.word `_LogTask
PL_initLogTask:	.word `_initLogTask
