	.module ztcstatus.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztcstatus.c
	.area lit(rom, con, rel)
_ztcmon:
	.word 517
	.word 1
	.word 514
	.word 2
	.word 515
	.word 5
	.word 769
	.word 5
	.word 770
	.word 5
	.word 771
	.word 5
	.word 772
	.word 5
	.word 773
	.word 5
	.word 774
	.word 5
	.word 775
	.word 5
	.word 776
	.word 5
	.word 777
	.word 5
	.word 516
	.word 30
	.word 521
	.word 30
	.word 1366
	.word 2
	.dbstruct 0 4 .1
	.dbfield 0 oid i
	.dbfield 2 interval i
	.dbend
	.dbsym s ztcmon _ztcmon A[60:15]kS[.1]
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztcstatus.c
	.dbfunc e initZtcMonitor _initZtcMonitor fV
	.even
_initZtcMonitor::
	.dbline -1
	.dbline 76
; // Filename: ztcstatus.c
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
; //      Configures of status monitoring thread.
; 
;  
; #include "ztcstatus.h"
; #include "ztcalarm.h"
; #include "framework/statmon.h"
; #include "ztcoids.h"
; 
; /** parameters to be monitored regularly */
; static const MonitoredParam ztcmon[] =
; {
;    {  OID_CURRENT,       1 },   // report current every 1 second
;    {  OID_HWALARM,       2 },   // report HW alarm status every 5 seconds
;    {  OID_SIGALARM,      5 },   // report signal status every 5 seconds
;    {  OID_POWER_WATTS,   5 },
;    {  OID_LOAD_CURRENT,  5 },
;    {  OID_LOGIC_CURRENT, 5 },
;    {  OID_TEMP_1,        5 },
;    {  OID_TEMP_2,        5 },
;    {  OID_TEMP_3,        5 },
;    {  OID_TEMP_4,        5 },
;    {  OID_REF1_STATUS,   5 },
;    {  OID_REF2_STATUS,   5 },
;    {  OID_VOLTAGE,      30 },   // report voltage every 30 seconds
;    {  OID_HEADROOM,     30 },   // report CPU headroom every 30 seconds
;    {  OID_PSB_TEST,      2 },     
; };
; 
; #define NUM_TO_MON  (sizeof(ztcmon) / sizeof(MonitoredParam))
; 
; /**
;  *  Initialize the status monitoring thread for the ZTC-8399
;  */
; void initZtcMonitor(void)
; {
	.dbline 77
;    initStatusMonitor(ztcmon, NUM_TO_MON);
	ldi R18,15
	ldi R16,<_ztcmon
	ldi R17,>_ztcmon
	xcall _initStatusMonitor
	.dbline -2
L2:
	.dbline 0 ; func end
	ret
	.dbend
; }
; 
