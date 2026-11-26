	.module hexio.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\hexio.c
	.dbfunc s parseNibble _parseNibble fc
;         result -> R20
;            val -> R16
	.even
_parseNibble:
	st -y,R20
	.dbline -1
	.dbline 49
; // Filename: hexio.c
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
; //      Hex conversion functions.
; 
; 
; #include "common/hexio.h"
; 
; /** read a half-byte from a string */
; static unsigned char parseNibble(unsigned char val)
; {
	.dbline 50
;    unsigned char result = 0 - '0';
	ldi R20,208
	.dbline 51
;    if (val >= 'a')
	cpi R16,97
	brlo L2
X0:
	.dbline 52
;       result = 10 - 'a';
	ldi R20,169
	xjmp L3
L2:
	.dbline 53
;    else if (val >= 'A')
	cpi R16,65
	brlo L4
X1:
	.dbline 54
;       result = 10 - 'A';
	ldi R20,201
L4:
L3:
	.dbline 55
;    result += val;
	add R20,R16
	.dbline 56
;    if (result > 0x0f)
	ldi R24,15
	cp R24,R20
	brsh L6
X2:
	.dbline 57
;       result = 0xff;
	ldi R20,255
L6:
	.dbline 58
;    return result;
	mov R16,R20
	.dbline -2
L1:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r result 20 c
	.dbsym r val 16 c
	.dbend
	.dbfunc e parseByte _parseByte fc
;         nibble -> R10
;            val -> R20
;         source -> R22,R23
	.even
_parseByte::
	xcall push_xgsetF00C
	movw R22,R16
	.dbline -1
	.dbline 67
; }
; 
; /**
;  * read a hex byte from a string
;  * stops when it reads an illegal character
;  * returns the LSB of the value read if more than 2 characters
;  */
; unsigned char parseByte(char* source)
; {
	.dbline 68
;    unsigned char val = 0;
	clr R20
	xjmp L10
L9:
	.dbline 70
;    while (*source)
;    {
	.dbline 71
;       unsigned char nibble = parseNibble(*source);
	movw R30,R22
	ldd R16,z+0
	xcall _parseNibble
	mov R10,R16
	.dbline 72
;       if (nibble > 0x0f)
	ldi R24,15
	cp R24,R16
	brsh L12
X3:
	.dbline 73
;          break;
	xjmp L11
L12:
	.dbline 74
;       val = (val << 4) + nibble;
	mov R24,R20
	andi R24,#0x0F
	swap R24
	mov R20,R24
	add R20,R10
	.dbline 75
;       source ++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 76
;    }
L10:
	.dbline 69
	movw R30,R22
	ldd R2,z+0
	tst R2
	brne L9
X4:
L11:
	.dbline 77
;    return val;
	mov R16,R20
	.dbline -2
L8:
	.dbline 0 ; func end
	xjmp pop_xgsetF00C
	.dbsym r nibble 10 c
	.dbsym r val 20 c
	.dbsym r source 22 pc
	.dbend
	.dbfunc e parseHex _parseHex fl
;         nibble -> R12
;            val -> y+0
;         source -> R10,R11
	.even
_parseHex::
	xcall push_xgsetF03C
	movw R10,R16
	sbiw R28,4
	.dbline -1
	.dbline 86
; }
; 
; /**
;  * read a long hex value from a string
;  * stops when it reads an illegal character
;  * returns the lesat significant 4 bytes of the value if more than 8 characters
;  */
; unsigned long parseHex(char* source)
; {
	.dbline 87
;    unsigned long val = 0;
	ldi R20,0
	ldi R21,0
	ldi R22,0
	ldi R23,0
	std y+0,R20
	std y+1,R21
	std y+2,R22
	std y+3,R23
	xjmp L16
L15:
	.dbline 89
;    while (*source)
;    {
	.dbline 90
;       unsigned char nibble = parseNibble(*source);
	movw R30,R10
	ldd R16,z+0
	xcall _parseNibble
	mov R12,R16
	.dbline 91
;       if (nibble > 0x0f)
	ldi R24,15
	cp R24,R16
	brsh L18
X5:
	.dbline 92
;          break;
	xjmp L17
L18:
	.dbline 93
;       val = (val << 4) + nibble;
	ldi R24,4
	ldi R25,0
	ldd R16,y+0
	ldd R17,y+1
	ldd R18,y+2
	ldd R19,y+3
	st -y,R24
	xcall lsl32
	movw R2,R16
	movw R4,R18
	mov R6,R12
	clr R7
	clr R8
	clr R9
	add R2,R6
	adc R3,R7
	adc R4,R8
	adc R5,R9
	std y+0,R2
	std y+1,R3
	std y+2,R4
	std y+3,R5
	.dbline 94
;       source ++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 95
;    }
L16:
	.dbline 88
	movw R30,R10
	ldd R2,z+0
	tst R2
	brne L15
X6:
L17:
	.dbline 96
;    return val;
	ldd R16,y+0
	ldd R17,y+1
	ldd R18,y+2
	ldd R19,y+3
	.dbline -2
L14:
	.dbline 0 ; func end
	adiw R28,4
	xjmp pop_xgsetF03C
	.dbsym r nibble 12 c
	.dbsym l val 0 l
	.dbsym r source 10 pc
	.dbend
; }
