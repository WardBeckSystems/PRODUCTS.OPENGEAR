	.module errlog.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\errlog.c
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\errlog.c
_verbosity:
	.blkb 1
	.area idata
	.byte 2
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\errlog.c
	.dbsym s verbosity _verbosity c
_vlabel:
	.blkw 1
	.area idata
	.word L1
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\errlog.c
	.blkw 1
	.area idata
	.word L2
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\errlog.c
	.blkw 1
	.area idata
	.word L3
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\errlog.c
	.blkw 1
	.area idata
	.word L4
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\errlog.c
	.dbsym s vlabel _vlabel A[8:4]pkc
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\errlog.c
	.dbfunc e setLogVerbosity _setLogVerbosity fV
;          level -> R16,R17
	.even
_setLogVerbosity::
	.dbline -1
	.dbline 67
; // Filename: errlog.c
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
; //      Basic error logging function with verbosity control.
; 
; 
; #include <stdio.h>
; #include <stdarg.h>
; #include <stdlib.h>
; 
; #include "common/errlog.h"
; 
; extern int _cprint(void (*_put)(char), const char *fmt, va_list va);
; 
; // verbosity setting
; static uint8 verbosity = LOG_DEFAULT;
; 
; static const char* vlabel[] =
; {
;    "Debug",
;    "Info",
;    "Warning",
;    "Error"
; };
; #define MAX_SEVERITY ((sizeof(vlabel) / sizeof(const char*)) - 1)
; 
; /** set the log verbosity */
; void setLogVerbosity(int level)
; {
	.dbline 68
;    if (level >= 0 && level <= MAX_SEVERITY)
	cpi R16,0
	ldi R30,0
	cpc R17,R30
	brlt L6
X0:
	ldi R24,3
	ldi R25,0
	cp R24,R16
	cpc R25,R17
	brlo L6
X1:
	.dbline 69
;       verbosity = level;
	sts _verbosity,R16
L6:
	.dbline -2
L5:
	.dbline 0 ; func end
	ret
	.dbsym r level 16 I
	.dbend
	.dbfunc e getLogVerbosity _getLogVerbosity fI
	.even
_getLogVerbosity::
	.dbline -1
	.dbline 74
; }
; 
; /** return the current value of the verbosity */
; int getLogVerbosity(void)
; {
	.dbline 75
;    return verbosity;
	lds R16,_verbosity
	clr R17
	.dbline -2
L8:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e errlog _errlog fV
;            val -> R10,R11
;             va -> R10,R11
;            fmt -> y+6
;       severity -> y+4
	.even
_errlog::
	xcall push_arg4
	st -y,R10
	st -y,R11
	sbiw R28,2
	.dbline -1
	.dbline 80
; }
; 
; /** write a log message with the specified severity level */
; void errlog(uint8 severity, const char *fmt, ...)
; {
	.dbline 81
;    if (severity > MAX_SEVERITY)
	ldi R24,3
	ldd R2,y+4
	cp R24,R2
	brsh L10
X2:
	.dbline 82
;       severity = MAX_SEVERITY;
	std y+4,R24
L10:
	.dbline 85
; 
;    // write the message only if its severity exceeds the verbosity setting
;    if (severity >= verbosity)
	lds R2,_verbosity
	ldd R3,y+4
	cp R3,R2
	brlo L12
X3:
	.dbline 86
;    {
	.dbline 90
;       va_list va;
;       int val;
; 
;       cprintf("%S: ", vlabel[severity]);
	ldi R24,<_vlabel
	ldi R25,>_vlabel
	mov R30,R3
	clr R31
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	ldd R18,z+0
	ldd R19,z+1
	ldi R16,<L14
	ldi R17,>L14
	xcall _cprintf
	.dbline 92
; 
;       va_start(va, fmt);
	movw R24,R28
	adiw R24,6
	ldi R30,-2
	ldi R31,-1
	andi R30,3
	andi R31,0
	movw R10,R30
	add R10,R24
	adc R11,R25
	.dbline 93
;       val = _cprint((void (*)(char))putchar, fmt, va);
	std y+1,R11
	std y+0,R10
	ldd R18,y+6
	ldd R19,y+7
	ldi R16,<PL_putchar$device_specific$
	ldi R17,>PL_putchar$device_specific$
	xcall __cprint
	movw R10,R16
	.dbline 94
;       va_end(va);
	.dbline 95
;    }
L12:
	.dbline -2
L9:
	.dbline 0 ; func end
	adiw R28,2
	ld R11,y+
	ld R10,y+
	adiw R28,4
	ret
	.dbsym r val 10 I
	.dbsym r va 10 pc
	.dbsym l fmt 6 pkc
	.dbsym l severity 4 c
	.dbend
	.area lit(rom, con, rel)
L14:
	.byte 37,'S,58,32,0
L4:
	.byte 'E,'r,'r,'o,'r,0
L3:
	.byte 'W,'a,'r,'n,'i,'n,'g,0
L2:
	.byte 'I,'n,'f,'o,0
L1:
	.byte 'D,'e,'b,'u,'g,0
; }
; 
	.area  func_lit
PL_putchar$device_specific$:	.word `_putchar$device_specific$
