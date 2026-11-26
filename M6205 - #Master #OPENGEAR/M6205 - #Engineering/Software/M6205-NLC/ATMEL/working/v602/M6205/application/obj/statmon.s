	.module statmon.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\zeuslib\framework\statmon.c
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\zeuslib\framework\statmon.c
_params:
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\zeuslib\framework\statmon.c
	.dbstruct 0 4 .1
	.dbfield 0 oid i
	.dbfield 2 interval i
	.dbend
	.dbsym s params _params pkS[.1]
_numPars:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\zeuslib\framework\statmon.c
	.dbsym s numPars _numPars c
_broadcastParams:
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\zeuslib\framework\statmon.c
	.dbsym s broadcastParams _broadcastParams pkS[.1]
_numBroadcastPars:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\zeuslib\framework\statmon.c
	.dbsym s numBroadcastPars _numBroadcastPars c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\zeuslib\framework\statmon.c
	.dbfunc e initStatusMonitor _initStatusMonitor fV
;          npars -> R18
;          mpars -> R16,R17
	.even
_initStatusMonitor::
	.dbline -1
	.dbline 59
; // Filename: statmon.c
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
; // $Revision: 1.1 $ $Date: 2009/05/08 16:00:53 $                            
; //                                                                          
; // Description:
; //      Status monitoring thread.
; 
;  
; #include "common/types.h"
; #include "framework/parman.h"
; #include "framework/statmon.h"
; #include "framework/logman.h" //Ali-Add
; 
; static const MonitoredParam *params = NULL;
; static uint8 numPars = 0;
; static const MonitoredParam *broadcastParams = NULL;
; static uint8 numBroadcastPars = 0;
;  
; /**
;  *  initialize the list of parameters to be monitored
;  */
; void initStatusMonitor(const MonitoredParam *mpars, uint8 npars)
; {
	.dbline 60
;    numPars = 0;
	clr R2
	sts _numPars,R2
	.dbline 61
;    params = mpars;
	sts _params+1,R17
	sts _params,R16
	.dbline 62
;    if (params != NULL)
	cpi R16,0
	cpc R16,R17
	breq L3
X0:
	.dbline 63
;       numPars = npars;
	sts _numPars,R18
L3:
	.dbline -2
L2:
	.dbline 0 ; func end
	ret
	.dbsym r npars 18 c
	.dbsym r mpars 16 pkS[.1]
	.dbend
	.dbfunc e initStatusBroadcast _initStatusBroadcast fV
;          npars -> R18
;          mpars -> R16,R17
	.even
_initStatusBroadcast::
	.dbline -1
	.dbline 68
; }
; 
; /** initialize the list of parameters to be broadcasted */
; void initStatusBroadcast(const MonitoredParam *mpars, uint8 npars)
; {
	.dbline 69
;    numBroadcastPars = 0;
	clr R2
	sts _numBroadcastPars,R2
	.dbline 70
;    broadcastParams = mpars;
	sts _broadcastParams+1,R17
	sts _broadcastParams,R16
	.dbline 71
;    if (broadcastParams != NULL)
	cpi R16,0
	cpc R16,R17
	breq L6
X1:
	.dbline 72
;       numBroadcastPars = npars;
	sts _numBroadcastPars,R18
L6:
	.dbline -2
L5:
	.dbline 0 ; func end
	ret
	.dbsym r npars 18 c
	.dbsym r mpars 16 pkS[.1]
	.dbend
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\zeuslib\framework\statmon.c
L9:
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\zeuslib\framework\statmon.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\zeuslib\framework\statmon.c
	.dbfunc e reportStatus _reportStatus fV
	.dbsym s tick L9 i
;       interval -> R12,R13
;             ix -> R10
	.even
_reportStatus::
	xcall push_xgset003C
	.dbline -1
	.dbline 79
; }
; 
; /**
;  *  task to report status periodically from the installed list
;  */
; void reportStatus(void)
; {
	.dbline 83
;    static uint16 tick = 0;
;    uint8 ix;
;    
;    tick++;
	lds R24,L9
	lds R25,L9+1
	adiw R24,1
	sts L9+1,R25
	sts L9,R24
	.dbline 87
; 
;    //signalLogTask(); //Ali-Add   
; 
;    for (ix = 0; ix < numPars; ix++)
	clr R10
	xjmp L13
L10:
	.dbline 88
;    {
	.dbline 89
;       uint16 interval = params[ix].interval;
	lds R2,_params
	lds R3,_params+1
	mov R30,R10
	clr R31
	lsl R30
	rol R31
	lsl R30
	rol R31
	add R30,R2
	adc R31,R3
	adiw R30,2
	elpm R12,Z+
	elpm R13,Z
	.dbline 90
;       if (interval > 0 && tick % interval == 0)
	tst R12
	brne X2
	tst R13
	breq L14
X2:
	lds R16,L9
	lds R17,L9+1
	movw R18,R12
	xcall mod16u
	cpi R16,0
	cpc R16,R17
	brne L14
X3:
	.dbline 91
;          reportParamValue(params[ix].oid);
	lds R2,_params
	lds R3,_params+1
	mov R30,R10
	clr R31
	lsl R30
	rol R31
	lsl R30
	rol R31
	add R30,R2
	adc R31,R3
	elpm R16,Z+
	elpm R17,Z
	xcall _reportParamValue
L14:
	.dbline 92
;    }
L11:
	.dbline 87
	inc R10
L13:
	.dbline 87
	lds R2,_numPars
	cp R10,R2
	brsh X5
	xjmp L10
X5:
X4:
	.dbline -2
L8:
	.dbline 0 ; func end
	xjmp pop_xgset003C
	.dbsym r interval 12 i
	.dbsym r ix 10 c
	.dbend
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\zeuslib\framework\statmon.c
L17:
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\zeuslib\framework\statmon.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\zeuslib\framework\statmon.c
	.dbfunc e reportStatusToBroadcast _reportStatusToBroadcast fV
	.dbsym s broadcastTick L17 i
;       interval -> R12,R13
;             ix -> R10
	.even
_reportStatusToBroadcast::
	xcall push_xgset003C
	.dbline -1
	.dbline 97
; }
; 
; /** task to report status to OGP_ADDR_BCAST periodically from the installed list */
; void reportStatusToBroadcast(void)
; {
	.dbline 101
;    static uint16 broadcastTick = 0;
;    uint8 ix;
;    
;    broadcastTick++;
	lds R24,L17
	lds R25,L17+1
	adiw R24,1
	sts L17+1,R25
	sts L17,R24
	.dbline 103
;       
;    for (ix = 0; ix < numBroadcastPars; ix++)
	clr R10
	xjmp L21
L18:
	.dbline 104
;    {  
	.dbline 105
;       uint16 interval = broadcastParams[ix].interval;
	lds R2,_broadcastParams
	lds R3,_broadcastParams+1
	mov R30,R10
	clr R31
	lsl R30
	rol R31
	lsl R30
	rol R31
	add R30,R2
	adc R31,R3
	adiw R30,2
	elpm R12,Z+
	elpm R13,Z
	.dbline 106
;       if (interval > 0 && broadcastTick % interval == 0)
	tst R12
	brne X6
	tst R13
	breq L22
X6:
	lds R16,L17
	lds R17,L17+1
	movw R18,R12
	xcall mod16u
	cpi R16,0
	cpc R16,R17
	brne L22
X7:
	.dbline 107
;          reportParamValueToBroadcast(broadcastParams[ix].oid);
	lds R2,_broadcastParams
	lds R3,_broadcastParams+1
	mov R30,R10
	clr R31
	lsl R30
	rol R31
	lsl R30
	rol R31
	add R30,R2
	adc R31,R3
	elpm R16,Z+
	elpm R17,Z
	xcall _reportParamValueToBroadcast
L22:
	.dbline 108
;    }
L19:
	.dbline 103
	inc R10
L21:
	.dbline 103
	lds R2,_numBroadcastPars
	cp R10,R2
	brsh X9
	xjmp L18
X9:
X8:
	.dbline -2
L16:
	.dbline 0 ; func end
	xjmp pop_xgset003C
	.dbsym r interval 12 i
	.dbsym r ix 10 c
	.dbend
; }
; 
