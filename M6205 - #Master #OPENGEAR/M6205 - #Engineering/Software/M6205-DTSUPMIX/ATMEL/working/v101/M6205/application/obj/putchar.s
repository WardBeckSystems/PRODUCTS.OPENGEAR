	.module putchar.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\putchar.c
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\putchar.c
_count:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\putchar.c
	.dbsym s count _count c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\putchar.c
	.dbfunc s ogpPutc _ogpPutc fV
;           data -> R20
	.even
_ogpPutc:
	st -y,R20
	mov R20,R16
	sbiw R28,4
	.dbline -1
	.dbline 65
; // Filename: putchar.c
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
; //      Implements putchar for the Zeus AVR.
; //      This simply redirects output to both the serial port and OGP.
; 
; 
; #include <stdio.h>
; 
; #include "common/ogp.h"
; 
; // carriage return / line feed for output
; #define CR_CHAR  0x0d
; #define LF_CHAR  0x0a
; 
; #define MBUFSIZE 79
; static char count = 0;
; static unsigned char msgbuf[MBUFSIZE + 1];
; 
; /**
;  *  Routes debug output via OGP.
;  *  Basically, this just buffers up characters from putchar
;  *  and sends an OGP message when the buffer is full or when
;  *  a CR or LF is received.
;  */
; static void ogpPutc(char data)
; {
	.dbline 67
;    // translate LF to CR
;    if (data == LF_CHAR)
	cpi R20,10
	brne L2
X0:
	.dbline 68
;       data = CR_CHAR;
	ldi R20,13
L2:
	.dbline 70
;     
;    if (count == 0)
	lds R2,_count
	tst R2
	brne L4
X1:
	.dbline 71
;    {
	.dbline 72
;       if (data == '>' || data == CR_CHAR)
	cpi R20,62
	breq L8
X2:
	cpi R20,13
	brne L6
X3:
L8:
	.dbline 73
;          return;
	xjmp L1
L6:
	.dbline 74
;    } 
L4:
	.dbline 76
; 
;    msgbuf[count++] = data;
	lds R2,_count
	clr R3
	mov R24,R2
	subi R24,255    ; addi 1
	sts _count,R24
	ldi R24,<_msgbuf
	ldi R25,>_msgbuf
	mov R30,R2
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 78
;    
;    if (data == CR_CHAR || count >= MBUFSIZE)
	cpi R20,13
	breq L11
X4:
	lds R24,_count
	cpi R24,79
	brlo L9
X5:
L11:
	.dbline 79
;    {
	.dbline 80
;       msgbuf[count++] = 0;
	lds R2,_count
	clr R3
	mov R24,R2
	subi R24,255    ; addi 1
	sts _count,R24
	ldi R24,<_msgbuf
	ldi R25,>_msgbuf
	mov R30,R2
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 81
;       ogpSendMessage(OGP_ADDR_PRINT, OGP_PRINT, count, msgbuf);
	std y+3,R25
	std y+2,R24
	lds R2,_count
	clr R3
	std y+1,R3
	std y+0,R2
	clr R18
	ldi R16,1
	xcall _ogpSendMessage
	.dbline 82
;       count = 0;
	clr R2
	sts _count,R2
	.dbline 83
;    }
L9:
	.dbline -2
L1:
	.dbline 0 ; func end
	adiw R28,4
	ld R20,y+
	ret
	.dbsym r data 20 c
	.dbend
	.dbfunc e putchar _putchar$device_specific$ fI
;           data -> R10
	.even
_putchar$device_specific$::
	st -y,R10
	mov R10,R16
	.dbline -1
	.dbline 90
; }
; 
; /**
;  *  write the specified character via OGP and the serial port.
;  */
; int putchar(char data)
; {
	.dbline 91
;    ogpPutc(data);
	mov R16,R10
	xcall _ogpPutc
	.dbline 92
;    return (data & 0xff);
	mov R16,R10
	clr R17
	andi R17,0
	.dbline -2
L12:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r data 10 c
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\putchar.c
_msgbuf:
	.blkb 80
	.dbsym s msgbuf _msgbuf A[80:80]c
; }
