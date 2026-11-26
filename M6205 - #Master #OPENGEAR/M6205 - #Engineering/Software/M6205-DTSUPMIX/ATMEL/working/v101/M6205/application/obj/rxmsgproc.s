	.module rxmsgproc.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\rxmsgproc.c
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\rxmsgproc.c
_dispatchTable:
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\rxmsgproc.c
	.dbstruct 0 3 sRxMsgHandler
	.dbfield 0 msg c
	.dbfield 1 handler pfV
	.dbend
	.dbsym s dispatchTable _dispatchTable pkS[sRxMsgHandler]
_numHandlers:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\rxmsgproc.c
	.dbsym s numHandlers _numHandlers c
_msgCount:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\rxmsgproc.c
	.dbsym s msgCount _msgCount c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\rxmsgproc.c
	.dbfunc e debugMsgHandler _debugMsgHandler fV
;           data -> R4,R5
;            len -> R3,R4
;            msg -> R2
;           dest -> R1
;         source -> R0
	.even
_debugMsgHandler::
	.dbline -1
	.dbline 63
; // Filename: rxmsgproc.c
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
; //      Old version of rx message handler.
; 
; #include "common/rxmsgproc.h"
; #include "common/command.h"
; #include "common/ogp.h"
; 
; //#define COMMAND_OK
; // structure for holding the handlers
; static const RxMsgHandler *dispatchTable = NULL;
; 
; // number of handlers in table
; static char numHandlers = 0;
; 
; // number of handlers in table
; static uint8 msgCount = 0;
; 
; /**
;  *  handle incoming debug messages
;  */
; void debugMsgHandler(uint8 source, uint8 dest, uint8 msg, uint16 len, 
;                      unsigned char *data)
; {
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbsym l data 8 pc
	.dbsym l len 6 i
	.dbsym l msg 4 c
	.dbsym l dest 2 c
	.dbsym l source 0 c
	.dbend
	.dbfunc e cmdMsgHandler _cmdMsgHandler fV
;           data -> y+7
;            len -> y+5
;            msg -> y+3
;           dest -> R20
;         source -> R10
	.even
_cmdMsgHandler::
	st -y,R10
	st -y,R20
	mov R20,R18
	mov R10,R16
	sbiw R28,1
	.dbline -1
	.dbline 71
; }
; 
; /**
;  *  handle incoming command-line messages
;  */
; void cmdMsgHandler(uint8 source, uint8 dest, uint8 msg, uint16 len,
;                    unsigned char *data)
; {
	.dbline 72
;    dest &= OGP_ADDRESS_MASK;
	andi R20,63
	.dbline 73
;    ogpSendErrorMessage(source, msg | OGP_RESPONSE, OGP_OK);
	clr R2
	std y+0,R2
	ldd R18,y+3
	ori R18,128
	mov R16,R10
	xcall _ogpSendErrorMessage
	.dbline 75
;    // make sure line is null-terminated
;    data[len] = 0; 
	ldd R30,y+5
	ldd R31,y+6
	ldd R0,y+7
	ldd R1,y+8
	add R30,R0
	adc R31,R1
	clr R2
	std z+0,R2
	.dbline -2
L2:
	.dbline 0 ; func end
	adiw R28,1
	ld R20,y+
	ld R10,y+
	ret
	.dbsym l data 7 pc
	.dbsym l len 5 i
	.dbsym l msg 3 c
	.dbsym r dest 20 c
	.dbsym r source 10 c
	.dbend
	.dbfunc e initRxMsgProc _initRxMsgProc fV
;      tableSize -> R18
;          table -> R16,R17
	.even
_initRxMsgProc::
	.dbline -1
	.dbline 85
; #ifdef COMMAND_OK
;    processLine(data);
; #endif   
; }
; 
; /**
;  * initialize the message dispatcher
;  */
; void initRxMsgProc(const RxMsgHandler *table, uint8 tableSize)
; {
	.dbline 86
;    if (table != NULL)
	cpi R16,0
	cpc R16,R17
	breq L4
X0:
	.dbline 87
;    {
	.dbline 88
;       dispatchTable = table;
	sts _dispatchTable+1,R17
	sts _dispatchTable,R16
	.dbline 89
;       numHandlers = tableSize;
	sts _numHandlers,R18
	.dbline 90
;    }
	xjmp L5
L4:
	.dbline 92
;    else
;    {
	.dbline 93
;       numHandlers = 0;
	clr R2
	sts _numHandlers,R2
	.dbline 94
;    }
L5:
	.dbline -2
L3:
	.dbline 0 ; func end
	ret
	.dbsym r tableSize 18 c
	.dbsym r table 16 pkS[sRxMsgHandler]
	.dbend
	.dbfunc e getRxMessageCount _getRxMessageCount fc
	.even
_getRxMessageCount::
	.dbline -1
	.dbline 101
; }
; 
; /**
;  *  return the number of messages received
;  */
; uint8 getRxMessageCount(void)
; {
	.dbline 102
;    return msgCount;
	lds R16,_msgCount
	.dbline -2
L6:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e rxMsgProc _rxMsgProc fV
;             ix -> R14
;           data -> y+18
;            len -> y+16
;            msg -> R20
;           dest -> R12
;         source -> R10
	.even
_rxMsgProc::
	xcall push_xgset30FC
	mov R12,R18
	mov R10,R16
	sbiw R28,6
	ldd R20,y+14
	.dbline -1
	.dbline 108
; }
; 
; /** deal with OGP messages */
; void rxMsgProc(unsigned char source, unsigned char dest, unsigned char msg,
;                unsigned int len, unsigned char *data)
; {
	.dbline 110
;    uint8 ix;  // loop counter
;    msgCount++;
	lds R24,_msgCount
	subi R24,255    ; addi 1
	sts _msgCount,R24
	.dbline 112
;    
;    for (ix = 0; ix < numHandlers; ix++)
	clr R14
	xjmp L11
L8:
	.dbline 113
;    {
	.dbline 114
;       if (msg == dispatchTable[ix].msg)
	ldi R24,3
	mul R24,R14
	movw R30,R0
	lds R2,_dispatchTable
	lds R3,_dispatchTable+1
	add R30,R2
	adc R31,R3
	elpm R2,Z
	cp R20,R2
	brne L12
X1:
	.dbline 115
;       break;
	xjmp L10
L12:
	.dbline 116
;    }
L9:
	.dbline 112
	inc R14
L11:
	.dbline 112
	lds R2,_numHandlers
	cp R14,R2
	brlo L8
X2:
L10:
	.dbline 119
; 
;    // send to the handler if there is one
;    if (ix < numHandlers)
	lds R2,_numHandlers
	cp R14,R2
	brsh L14
X3:
	.dbline 120
;       dispatchTable[ix].handler(source, dest, msg, len, data);
	ldd R0,y+18
	ldd R1,y+19
	std y+5,R1
	std y+4,R0
	ldd R0,y+16
	ldd R1,y+17
	std y+3,R1
	std y+2,R0
	std y+0,R20
	mov R18,R12
	mov R16,R10
	ldi R24,3
	mul R24,R14
	movw R30,R0
	lds R2,_dispatchTable
	lds R3,_dispatchTable+1
	add R30,R2
	adc R31,R3
	adiw R30,1
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	xcall xicallx
	xjmp L15
L14:
	.dbline 123
; 
;    // otherwise acknowledge the message but note it is unsupported
;    else if (isOgpLocalAddr(dest) && ((msg & OGP_RESPONSE) == 0))
	mov R16,R12
	xcall _isOgpLocalAddr
	tst R16
	breq L16
X4:
	sbrc R20,7
	rjmp L16
X5:
	.dbline 124
;    {
	.dbline 125
;       ogpSendErrorMessage(source, msg | OGP_RESPONSE, OGP_UNSUPPORTED); 
	ldi R24,1
	std y+0,R24
	mov R18,R20
	ori R18,128
	mov R16,R10
	xcall _ogpSendErrorMessage
	.dbline 126
;    }
L16:
L15:
	.dbline -2
L7:
	.dbline 0 ; func end
	adiw R28,6
	xjmp pop_xgset30FC
	.dbsym r ix 14 c
	.dbsym l data 18 pc
	.dbsym l len 16 i
	.dbsym r msg 20 c
	.dbsym r dest 12 c
	.dbsym r source 10 c
	.dbend
; }
; 
