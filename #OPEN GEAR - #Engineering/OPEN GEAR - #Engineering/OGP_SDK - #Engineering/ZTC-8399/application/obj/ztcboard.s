	.module ztcboard.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztcboard.c
	.dbfunc e getLoadCurrent _getLoadCurrent fI
;            val -> R10,R11
	.even
_getLoadCurrent::
	st -y,R10
	st -y,R11
	.dbline -1
	.dbline 56
; // Filename: ztcboard.c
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
; //      ZTC-8399 implementation of board-related functions.
; 
; 
; #include "ztcboard.h"
; #include "common/adclib.h"
; 
; #define ADC_LOGIC  2
; #define ADC_LOAD   3
; #define ADC_RAIL   4
; 
; /**
;  *  get the load current in milliamps
;  */
; int getLoadCurrent(void)
; {
	.dbline 58
;    // convert at 3.225 mA/bit = 13 / 4 (approximately)
;    unsigned int val = getAdcValue(ADC_LOAD);
	ldi R16,3
	xcall _getAdcValue
	movw R10,R16
	.dbline 59
;    return (val * 13 + 2) / 4;
	ldi R16,13
	ldi R17,0
	movw R18,R10
	xcall empy16s
	subi R16,254  ; offset = 2
	sbci R17,255
	lsr R17
	ror R16
	lsr R17
	ror R16
	.dbline -2
L1:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r val 10 i
	.dbend
	.dbfunc e getLogicCurrent _getLogicCurrent fI
;            val -> R10,R11
	.even
_getLogicCurrent::
	st -y,R10
	st -y,R11
	.dbline -1
	.dbline 66
; }
; 
; /**
;  *  get the logic current in milliamps
;  */
; int getLogicCurrent(void)
; {
	.dbline 68
;    // convert at 0.485 mA/bit = 31/64
;    unsigned int val = getAdcValue(ADC_LOGIC);
	ldi R16,2
	xcall _getAdcValue
	movw R10,R16
	.dbline 69
;    return (val * 31 + 32) / 64;
	ldi R16,31
	ldi R17,0
	movw R18,R10
	xcall empy16s
	subi R16,224  ; offset = 32
	sbci R17,255
	ldi R18,6
	ldi R19,0
	xcall lsr16
	.dbline -2
L2:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r val 10 i
	.dbend
	.dbfunc e getPowerConsumption _getPowerConsumption fI
	.even
_getPowerConsumption::
	.dbline -1
	.dbline 76
; }
; 
; /**
;  *  get the load current in milliwatts
;  */
; int getPowerConsumption(void)
; {
	.dbline 78
;    // assume 12 volt supply
;    return 12 * (getLoadCurrent() + getLogicCurrent());
	xcall _getLoadCurrent
	push R16
	push R17
	xcall _getLogicCurrent
	pop R19
	pop R18
	add R18,R16
	adc R19,R17
	ldi R16,12
	ldi R17,0
	xcall empy16s
	.dbline -2
L3:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getSupplyVoltage _getSupplyVoltage fI
	.even
_getSupplyVoltage::
	.dbline -1
	.dbline 86
; }
; 
; /**
;  *  Return the supply voltage for the board (mV)
;  *  (prototype in common/board.h)
;  */
; int getSupplyVoltage(void)
; {
	.dbline 90
;    // for ZTC-83909, convert at 12.89 mV per bit
;    // unsigned int val = 13 * getAdcValue(ADC_RAIL);
;    // return val - (val >> 7);
;    return 12000;
	ldi R16,12000
	ldi R17,46
	.dbline -2
L4:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getCardCurrent _getCardCurrent fI
	.even
_getCardCurrent::
	.dbline -1
	.dbline 98
; }
; 
; /**
;  *  Return the total current used by the card (mA)
;  *  (prototype in common/board.h)
;  */
; int getCardCurrent(void)
; {
	.dbline 99
;    return getLoadCurrent() + getLogicCurrent();
	xcall _getLoadCurrent
	push R16
	push R17
	xcall _getLogicCurrent
	pop R3
	pop R2
	movw R4,R16
	movw R16,R2
	add R16,R4
	adc R17,R5
	.dbline -2
L5:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getRearModuleId _getRearModuleId fI
	.even
_getRearModuleId::
	st -y,R10
	st -y,R11
	.dbline -1
	.dbline 106
; }
; 
; /**
;  *  Return the unique rear module id sensed by the card
;  */
; int getRearModuleId(void)
; {
	.dbline 107
;    if (getBoardIssue () >= 4)
	xcall _getBoardIssue
	cpi R16,4
	ldi R30,0
	cpc R17,R30
	brlt L7
X0:
	.dbline 108
;    {
	.dbline 109
;       return (getOptionCardType() << 8) | (getRearModuleType() & 0xFF);
	xcall _getOptionCardType
	movw R10,R16
	xcall _getRearModuleType
	movw R24,R16
	andi R25,0
	movw R16,R10
	mov R17,R16
	clr R16
	or R16,R24
	or R17,R25
	xjmp L6
L7:
	.dbline 112
;    }
;    else
;    {
	.dbline 113
;       return getRearModuleType();   
	xcall _getRearModuleType
	movw R10,R16
	.dbline -2
L6:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbend
;    }
; }
; 
