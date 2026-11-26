	.module stackchk.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\stackchk.c
	.dbfunc e initStackCheck _initStackCheck fV
;              p -> y+0
	.even
_initStackCheck::
	sbiw R28,2
	.dbline -1
	.dbline 58
; // Filename: stackchk.c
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
; //      Stack check functions for AVR.
; 
;  
; #include <stdio.h>
; #include "common/stackchk.h"
;  
; #define RAM_FILL    0x5A              // what to fill it with
; #define RAM_SIZE    ((char*) 0x1100)  // ram size including memory mapped IO
; extern char _bss_end;
; 
; /**
;  *  Initialize RAM so we can find the largest stack use.
;  *  This just fills everything between _bss_end and current stack pointer
;  *  with the RAM_FILL character.
;  */
; void initStackCheck(void)
; {
	.dbline 60
;    char *p;
;    for (p = &_bss_end + 1; p < (char*) &p; p++)
	ldi R24,<__bss_end+1
	ldi R25,>__bss_end+1
	std y+1,R25
	std y+0,R24
	xjmp L5
L2:
	.dbline 61
;       *p = RAM_FILL;
	ldi R24,90
	ldd R30,y+0
	ldd R31,y+1
	std z+0,R24
L3:
	.dbline 60
	ldd R24,y+0
	ldd R25,y+1
	adiw R24,1
	std y+1,R25
	std y+0,R24
L5:
	.dbline 60
	movw R24,R28
	ldd R2,y+0
	ldd R3,y+1
	cp R2,R24
	cpc R3,R25
	brlo L2
X0:
	.dbline -2
L1:
	.dbline 0 ; func end
	adiw R28,2
	ret
	.dbsym l p 0 pc
	.dbend
	.dbfunc e runStackCheck _runStackCheck fV
;              p -> R20,R21
	.even
_runStackCheck::
	st -y,R20
	st -y,R21
	sbiw R28,4
	.dbline -1
	.dbline 70
; }
; 
; /**
;  *  Scan RAM to determine the maximum stack use so far.
;  *  This just finds the first character which is not RAM_FILL.
;  *  It then reports the max stack size used, and the available margin.
;  */
; void runStackCheck(void)
; {
	.dbline 72
;    char *p;
;    for (p = &_bss_end + 1; p < RAM_SIZE; p++)
	ldi R20,<__bss_end+1
	ldi R21,>__bss_end+1
	xjmp L11
L8:
	.dbline 73
;    {
	.dbline 74
;       if (*p != RAM_FILL)
	movw R30,R20
	ldd R24,z+0
	cpi R24,90
	breq L13
X1:
	.dbline 75
;          break;
	xjmp L10
L13:
	.dbline 76
;    }
L9:
	.dbline 72
	subi R20,255  ; offset = 1
	sbci R21,255
L11:
	.dbline 72
	cpi R20,0
	ldi R30,17
	cpc R21,R30
	brlo L8
X2:
L10:
	.dbline 77
;    cprintf("stack at %04x, used %d, margin %d\n", 
	ldi R24,<__bss_end
	ldi R25,>__bss_end
	movw R2,R20
	sub R2,R24
	sbc R3,R25
	movw R24,R2
	sbiw R24,1
	std y+3,R25
	std y+2,R24
	ldi R24,4352
	ldi R25,17
	sub R24,R20
	sbc R25,R21
	std y+1,R25
	std y+0,R24
	movw R18,R20
	ldi R16,<L15
	ldi R17,>L15
	xcall _cprintf
	.dbline -2
L7:
	.dbline 0 ; func end
	adiw R28,4
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r p 20 pc
	.dbend
	.dbfunc e getStackMargin _getStackMargin fI
;              p -> R16,R17
	.even
_getStackMargin::
	.dbline -1
	.dbline 86
;            p, RAM_SIZE - p, p - &_bss_end - 1);
; }
; 
; /**
;  *  Determine the number of bytes of free RAM between stack and bss.
;  *  This works the same as runStackCheck, but returns the value.
;  */
; int getStackMargin(void)
; {
	.dbline 88
;    char *p;
;    for (p = &_bss_end + 1; p < RAM_SIZE; p++)
	ldi R16,<__bss_end+1
	ldi R17,>__bss_end+1
	xjmp L20
L17:
	.dbline 89
;    {
	.dbline 90
;       if (*p != RAM_FILL)
	movw R30,R16
	ldd R24,z+0
	cpi R24,90
	breq L22
X3:
	.dbline 91
;          break;
	xjmp L19
L22:
	.dbline 92
;    }
L18:
	.dbline 88
	subi R16,255  ; offset = 1
	sbci R17,255
L20:
	.dbline 88
	cpi R16,0
	ldi R30,17
	cpc R17,R30
	brlo L17
X4:
L19:
	.dbline 93
;    return (p - &_bss_end - 1);
	ldi R24,<__bss_end
	ldi R25,>__bss_end
	sub R16,R24
	sbc R17,R25
	subi R16,1
	sbci R17,0
	.dbline -2
L16:
	.dbline 0 ; func end
	ret
	.dbsym r p 16 pc
	.dbend
	.area lit(rom, con, rel)
L15:
	.byte 's,'t,'a,'c,'k,32,'a,'t,32,37,48,52,'x,44,32,'u
	.byte 's,'e,'d,32,37,'d,44,32,'m,'a,'r,'g,'i,'n,32,37
	.byte 'd,10,0
; }
; 
; 
