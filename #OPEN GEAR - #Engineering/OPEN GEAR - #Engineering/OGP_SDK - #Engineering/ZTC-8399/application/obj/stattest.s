	.module stattest.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\stattest.c
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\stattest.c
_reporting:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\stattest.c
	.dbsym s reporting _reporting c
_monitoring:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\stattest.c
	.dbsym s monitoring _monitoring c
_ticksToSend:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\stattest.c
	.dbsym s ticksToSend _ticksToSend c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\stattest.c
	.dbfunc e setReport _setReport fV
;           argv -> R20,R21
;           argc -> R10,R11
	.even
_setReport::
	xcall push_xgset300C
	movw R20,R18
	movw R10,R16
	.dbline -1
	.dbline 68
; // Filename: stattest.c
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
; // $Revision: 1.1 $ $Date: 2009/05/08 16:00:42 $                            
; //                                                                          
; // Description:
; //      Status test functions.
; 
; 
; #include <stdio.h>
; #include <string.h>
; 
; #include "common/types.h"
; #include "common/binio.h"
; #include "common/ogp.h"
; 
; #include "adctest.h"
; #include "display.h"
; #include "stattest.h"
; #include "temptest.h"
; #include "vsync.h"
; #include "ztcboard.h"
; 
; #define TICKS_PER_ERR  50
; 
; static boolean reporting  = FALSE;
; static boolean monitoring = FALSE;
; 
; static uint8 ticksToSend = 0;
; 
; /** toggle status reporting on or off */
; void setReport(int argc, char* argv[])
; {
	.dbline 69
;    if (argc > 1)
	ldi R24,1
	ldi R25,0
	cp R24,R10
	cpc R25,R11
	brge L2
X0:
	.dbline 70
;       reporting = (cstrcmp("on", argv[1]) == 0);
	movw R30,R20
	ldd R18,z+2
	ldd R19,z+3
	ldi R16,<L4
	ldi R17,>L4
	xcall _cstrcmp
	cpi R16,0
	cpc R16,R17
	brne L5
X1:
	ldi R20,1
	ldi R21,0
	xjmp L6
L5:
	clr R20
	clr R21
L6:
	sts _reporting,R20
L2:
	.dbline 71
;    cprintf("Status reporting is %S\n", (reporting ? "ON" : "OFF")); 
	lds R2,_reporting
	tst R2
	breq L10
X2:
	ldi R20,<L8
	ldi R21,>L8
	xjmp L11
L10:
	ldi R20,<L9
	ldi R21,>L9
L11:
	movw R18,R20
	ldi R16,<L7
	ldi R17,>L7
	xcall _cprintf
	.dbline -2
L1:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r argv 20 ppc
	.dbsym r argc 10 I
	.dbend
	.dbfunc e runStatusTest _runStatusTest fV
	.even
_runStatusTest::
	.dbline -1
	.dbline 78
; }
; 
; /**
;  *  enable status monitoring via CAN bus.
;  */
; void runStatusTest(void)
; {
	.dbline 79
;    monitoring = TRUE;
	ldi R24,1
	sts _monitoring,R24
	.dbline 80
;    cwriteDisplay("CAN TEST");
	ldi R16,<L13
	ldi R17,>L13
	xcall _cwriteDisplay
	.dbline -2
L12:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e stopStatusTest _stopStatusTest fV
	.even
_stopStatusTest::
	.dbline -1
	.dbline 87
; }
; 
; /**
;  *  enable status monitoring via CAN bus.
;  */
; void stopStatusTest(void)
; {
	.dbline 88
;    monitoring = FALSE;
	clr R2
	sts _monitoring,R2
	.dbline -2
L14:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e reportCurrentConsumption _reportCurrentConsumption fV
;        current -> R10,R11
;           data -> y+4
	.even
_reportCurrentConsumption::
	st -y,R10
	st -y,R11
	sbiw R28,12
	.dbline -1
	.dbline 96
; }
; 
; /**
;  *  send current reading to FINC.
;  */
; #define OID_CURRENT 0x0205
; void reportCurrentConsumption(void)
; {
	.dbline 97
;    uint16 current = getLoadCurrent() + getLogicCurrent();
	xcall _getLoadCurrent
	push R16
	push R17
	xcall _getLogicCurrent
	pop R11
	pop R10
	add R10,R16
	adc R11,R17
	.dbline 99
;    char data[8];
;    data[0] = 0;
	clr R2
	std y+4,R2
	.dbline 100
;    writeUint(OID_CURRENT, &data[1]);
	movw R18,R28
	subi R18,251  ; offset = 5
	sbci R19,255
	ldi R16,517
	ldi R17,2
	xcall _writeUint
	.dbline 101
;    data[3] = 2;
	ldi R24,2
	std y+7,R24
	.dbline 102
;    writeUint(current, &data[4]);
	movw R18,R28
	subi R18,248  ; offset = 8
	sbci R19,255
	movw R16,R10
	xcall _writeUint
	.dbline 103
;    ogpSendMessage(OGP_ADDR_TRAP, OGP_REPORT_PARAM, 6, data); 
	movw R24,R28
	adiw R24,4
	std y+3,R25
	std y+2,R24
	ldi R24,6
	ldi R25,0
	std y+1,R25
	std y+0,R24
	ldi R18,16
	ldi R16,2
	xcall _ogpSendMessage
	.dbline -2
L15:
	.dbline 0 ; func end
	adiw R28,12
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r current 10 i
	.dbsym l data 4 A[8:8]c
	.dbend
	.dbfunc e sendStatusReport _sendStatusReport fV
	.even
_sendStatusReport::
	.dbline -1
	.dbline 110
; }
; 
; /**
;  *  print a status report to debug output
;  */
; void sendStatusReport(void)
; {
	.dbline 111
;    if (reporting || monitoring)
	lds R2,_reporting
	tst R2
	brne L22
X3:
	lds R2,_monitoring
	tst R2
	breq L20
X4:
L22:
	.dbline 112
;    {
	.dbline 113
;       printAdcReport();
	xcall _printAdcReport
	.dbline 114
;       printTemperatureReport();
	xcall _printTemperatureReport
	.dbline 115
;       printSyncReport();
	xcall _printSyncReport
	.dbline 116
;       reportCurrentConsumption();
	xcall _reportCurrentConsumption
	.dbline 117
;    }
L20:
	.dbline -2
L19:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e sendErrorReport _sendErrorReport fV
;           data -> y+4
;        errcode -> R10
	.even
_sendErrorReport::
	st -y,R10
	mov R10,R16
	sbiw R28,12
	.dbline -1
	.dbline 125
; }
; 
; /**
;  *  send an error message to the FINC.
;  */
; #define OID_CARDSTATUS 0x0201
; void sendErrorReport(uint8 errcode)
; {
	.dbline 127
;    char data[8];
;    data[0] = 0;
	clr R2
	std y+4,R2
	.dbline 128
;    writeUint(OID_CARDSTATUS, &data[1]);
	movw R18,R28
	subi R18,251  ; offset = 5
	sbci R19,255
	ldi R16,513
	ldi R17,2
	xcall _writeUint
	.dbline 129
;    data[3] = 2;
	ldi R24,2
	std y+7,R24
	.dbline 130
;    data[4] = errcode;
	std y+8,R10
	.dbline 131
;    data[5] = 0;
	clr R2
	std y+9,R2
	.dbline 132
;    ogpSendMessage(OGP_ADDR_TRAP, OGP_REPORT_PARAM, 6, data); 
	movw R24,R28
	adiw R24,4
	std y+3,R25
	std y+2,R24
	ldi R24,6
	ldi R25,0
	std y+1,R25
	std y+0,R24
	ldi R18,16
	ldi R16,2
	xcall _ogpSendMessage
	.dbline -2
L23:
	.dbline 0 ; func end
	adiw R28,12
	ld R10,y+
	ret
	.dbsym l data 4 A[8:8]c
	.dbsym r errcode 10 c
	.dbend
	.dbfunc e runErrorTest _runErrorTest fV
	.even
_runErrorTest::
	.dbline -1
	.dbline 139
; }
; 
; /**
;  *  report error via OGP.
;  */
; void runErrorTest(void)
; {
	.dbline 140
;    if (ticksToSend > 0)
	ldi R24,0
	lds R2,_ticksToSend
	cp R24,R2
	brsh L29
X5:
	.dbline 141
;       ticksToSend--;
	mov R24,R2
	subi R24,1
	sts _ticksToSend,R24
	xjmp L30
L29:
	.dbline 144
;       
;    else
;    {
	.dbline 145
;       cwriteDisplay("ERR TEST");
	ldi R16,<L31
	ldi R17,>L31
	xcall _cwriteDisplay
	.dbline 146
;       ticksToSend = 50;
	ldi R24,50
	sts _ticksToSend,R24
	.dbline 147
;       sendErrorReport(0x21);
	ldi R16,33
	xcall _sendErrorReport
	.dbline 148
;    }
L30:
	.dbline -2
L28:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e stopErrorTest _stopErrorTest fV
	.even
_stopErrorTest::
	.dbline -1
	.dbline 155
; }
; 
; /**
;  *  stop reporting error via OGP.
;  */
; void stopErrorTest(void)
; {
	.dbline 156
;    sendErrorReport(0);
	clr R16
	xcall _sendErrorReport
	.dbline 157
;    ticksToSend = 0;
	clr R2
	sts _ticksToSend,R2
	.dbline -2
L32:
	.dbline 0 ; func end
	ret
	.dbend
	.area lit(rom, con, rel)
L31:
	.byte 'E,'R,'R,32,'T,'E,'S,'T,0
L13:
	.byte 'C,'A,'N,32,'T,'E,'S,'T,0
L9:
	.byte 'O,'F,'F,0
L8:
	.byte 'O,'N,0
L7:
	.byte 'S,'t,'a,'t,'u,'s,32,'r,'e,'p,'o,'r,'t,'i,'n,'g
	.byte 32,'i,'s,32,37,'S,10,0
L4:
	.byte 'o,'n,0
; }
; 
