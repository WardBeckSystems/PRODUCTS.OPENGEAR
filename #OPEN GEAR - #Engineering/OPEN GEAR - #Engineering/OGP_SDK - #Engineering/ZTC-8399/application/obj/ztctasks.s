	.module ztctasks.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztctasks.c
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztctasks.c
_osTaskList::
	.blkw 1
	.area idata
	.word PL_setCanTaskID
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztctasks.c
	.blkw 1
	.area idata
	.word PL_canReceive
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztctasks.c
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztctasks.c
	.blkw 1
	.area idata
	.word PL_syncInit
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztctasks.c
	.blkw 1
	.area idata
	.word PL_syncTest
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztctasks.c
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztctasks.c
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztctasks.c
	.blkw 1
	.area idata
	.word PL_doTestFunction
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztctasks.c
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztctasks.c
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztctasks.c
	.blkw 1
	.area idata
	.word PL_sendStatusReport
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztctasks.c
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztctasks.c
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztctasks.c
	.blkw 1
	.area idata
	.word PL_reportStatus
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztctasks.c
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztctasks.c
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztctasks.c
	.blkw 1
	.area idata
	.word PL_eeSaveTask
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztctasks.c
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztctasks.c
	.dbstruct 0 1 .1
	.dbfield 0 signal F[0:1]
	.dbfield 0 reserved F[1:7]
	.dbend
	.dbstruct 0 5 .2
	.dbfield 0 init pfV
	.dbfield 2 run pfV
	.dbfield 4 event S[.1]
	.dbend
	.dbsym e osTaskList _osTaskList A[30:6]S[.2]
_osTimers::
	.blkw 1
	.area idata
	.word PL_syncTest
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztctasks.c
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztctasks.c
	.blkb 2
	.area idata
	.word 10
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztctasks.c
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztctasks.c
	.blkw 1
	.area idata
	.word PL_sendStatusReport
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztctasks.c
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztctasks.c
	.blkb 2
	.area idata
	.word 1000
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztctasks.c
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztctasks.c
	.blkw 1
	.area idata
	.word PL_doTestFunction
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztctasks.c
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztctasks.c
	.blkb 2
	.area idata
	.word 50
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztctasks.c
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztctasks.c
	.blkw 1
	.area idata
	.word PL_eeSaveTask
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztctasks.c
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztctasks.c
	.blkb 2
	.area idata
	.word 100
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztctasks.c
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztctasks.c
	.blkw 1
	.area idata
	.word PL_reportStatus
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztctasks.c
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztctasks.c
	.blkb 2
	.area idata
	.word 1000
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztctasks.c
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztctasks.c
	.dbstruct 0 7 sTaskTimer
	.dbfield 0 task pfV
	.dbfield 2 taskid c
	.dbfield 3 ticks i
	.dbfield 5 countdown i
	.dbend
	.dbsym e osTimers _osTimers A[35:5]S[sTaskTimer]
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztctasks.c
	.dbfunc e initZtcTasks _initZtcTasks fV
	.even
_initZtcTasks::
	.dbline -1
	.dbline 87
; // Filename: ztctasks.c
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
; // $Revision: 1.1 $ $Date: 2009/05/08 16:00:43 $                            
; //                                                                          
; // Description:
; //      Defines the gearos tasks for the MFC-8310.
; 
; 
; #include "ztctasks.h"
;  
; #include "common/gearos.h"
; #include "common/candrv.h"
; #include "common/headroom.h"
; #include "common/timers.h"
; 
; #include "framework/parman.h"
; #include "framework/statmon.h"
; 
; #include "stattest.h"
; #include "testfunc.h"
; #include "vsync.h"
; 
; // this is the list of tasks, in order of priority
; OsTask osTaskList[] =
; {
;    { setCanTaskID,  canReceive,         0 },
;    { syncInit,      syncTest,           0 },
;    { NULL,          doTestFunction,     0 },
;    { NULL,          sendStatusReport,   0 },
;    { NULL,          reportStatus,       0 },
;    { NULL,          eeSaveTask,         0 },
; };
; #define NUM_TASKS (sizeof(osTaskList) / sizeof(OsTask))
; 
; // this is the list of timers
; TaskTimer osTimers[] =
; {
;    { syncTest,         0,   10,                 0 },
;    { sendStatusReport, 0,   1000,               0 },
;    { doTestFunction,   0,   TEST_INTERVAL,      0 },  
;    { eeSaveTask,       0,   EE_TICK_INTERVAL,   0 },
;    { reportStatus,     0,   MONITOR_INTERVAL,   0 },
; };
; #define NUM_TIMERS (sizeof(osTimers) / sizeof(TaskTimer))
; 
; /**
;  *  initialize gearos
;  *  set up the task list, the idle task and the timers
;  */
; void initZtcTasks(void)
; {
	.dbline 88
;    osInit(osTaskList, NUM_TASKS);
	ldi R18,6
	ldi R16,<_osTaskList
	ldi R17,>_osTaskList
	xcall _osInit
	.dbline 89
;    osSetIdleTask(headroomCounter);
	ldi R16,<PL_headroomCounter
	ldi R17,>PL_headroomCounter
	xcall _osSetIdleTask
	.dbline 90
;    initTaskTimers(osTimers, NUM_TIMERS);
	ldi R18,5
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
PL_headroomCounter:	.word `_headroomCounter
PL_eeSaveTask:	.word `_eeSaveTask
PL_reportStatus:	.word `_reportStatus
PL_sendStatusReport:	.word `_sendStatusReport
PL_doTestFunction:	.word `_doTestFunction
PL_syncTest:	.word `_syncTest
PL_syncInit:	.word `_syncInit
PL_canReceive:	.word `_canReceive
PL_setCanTaskID:	.word `_setCanTaskID
