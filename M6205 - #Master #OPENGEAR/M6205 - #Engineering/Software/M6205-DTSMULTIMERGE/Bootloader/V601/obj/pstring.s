	.module pstring.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSMULTIMERGE\ATMEL\Bootloader\V601\common\pstring.c
	.dbfunc e isprint _isprint fc
;            arg -> R16
	.even
_isprint::
	.dbline -1
	.dbline 55
; // Filename: pstring.c
; // Project: OGP-SDK-AVR openGear AVR Software Development Kit for the Bootloader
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
; // $Revision: 1.1 $ $Date: 2009/05/08 16:00:41 $                            
; //                                                                          
; // Description:
; //      Functions for printable strings.
; 
; 
; #include "common/types.h"
; 
; // define the printable range 0x20 - 0x7E
; #define FIRST_PRINTABLE  0x20
; #define LAST_PRINTABLE   0x7E
; 
; /**
;  *  returns true if the argument is a printable character.
;  */
; boolean isprint(char arg)
; {
	.dbline 56
;    if (arg < FIRST_PRINTABLE) return FALSE;
	cpi R16,32
	brsh L2
X0:
	.dbline 56
	clr R16
	xjmp L1
L2:
	.dbline 57
;    if (arg > LAST_PRINTABLE)  return FALSE;
	ldi R24,126
	cp R24,R16
	brsh L4
X1:
	.dbline 57
	clr R16
	xjmp L1
L4:
	.dbline 58
;    return TRUE;
	ldi R16,1
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbsym r arg 16 c
	.dbend
	.dbfunc e cpstrncpy _cpstrncpy fpc
;            sch -> R20
;             ix -> R12
;         maxlen -> y+8
;            src -> R14,R15
;           dest -> R10,R11
	.even
_cpstrncpy::
	xcall push_xgset30FC
	movw R14,R18
	movw R10,R16
	.dbline -1
	.dbline 67
; }
; 
; /**
;  *  Copies up to maxlen printable characters from src (flash) to dest (RAM).
;  *  Size of dest must be at least maxlen + 1 to ensure that dest can always be
;  *  null-terminated.  Returns dest.
;  */
; char* cpstrncpy(char* dest, const char* src, uint8 maxlen)
; {
	.dbline 70
;    uint8 ix;
; 
;    for (ix = 0; ix < maxlen; ix++)
	clr R12
	xjmp L10
L7:
	.dbline 71
;    {
	.dbline 72
;       char sch = src[ix];
	mov R30,R12
	clr R31
	add R30,R14
	adc R31,R15
	elpm R20,Z
	.dbline 73
;       if (isprint(sch))
	mov R16,R20
	xcall _isprint
	tst R16
	breq L9
X2:
	.dbline 74
;          dest[ix] = sch;
	mov R30,R12
	clr R31
	add R30,R10
	adc R31,R11
	std z+0,R20
	.dbline 76
;       else
;          break;
L12:
	.dbline 77
;    }
L8:
	.dbline 70
	inc R12
L10:
	.dbline 70
	ldd R0,y+8
	cp R12,R0
	brlo L7
X3:
L9:
	.dbline 78
;    dest[ix] = 0;
	mov R30,R12
	clr R31
	add R30,R10
	adc R31,R11
	clr R2
	std z+0,R2
	.dbline 79
;    return dest;
	movw R16,R10
	.dbline -2
L6:
	.dbline 0 ; func end
	xjmp pop_xgset30FC
	.dbsym r sch 20 c
	.dbsym r ix 12 c
	.dbsym l maxlen 8 c
	.dbsym r src 14 pkc
	.dbsym r dest 10 pc
	.dbend
; }
