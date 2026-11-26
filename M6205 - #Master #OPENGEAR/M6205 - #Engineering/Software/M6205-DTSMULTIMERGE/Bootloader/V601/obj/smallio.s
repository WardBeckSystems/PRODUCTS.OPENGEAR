	.module smallio.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSMULTIMERGE\ATMEL\Bootloader\V601\common\smallio.c
	.dbfunc e cputs _cputs fV
;            str -> R20,R21
	.even
_cputs::
	st -y,R20
	st -y,R21
	movw R20,R16
	.dbline -1
	.dbline 55
; // Filename: smallio.c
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
; //      Small I/O functions for debug messages from boot loader.
; 
; 
; #include "common/smallio.h"
; #include "common/putchar.h"
; 
; #ifndef BOOT_AVR
; const char *hexBytes = "0123456789ABCDEF";
; #endif
; 
; /** write a const string to the serial port */
; //void cputs(const char* str)
; void cputs(__flash char* str)
; {
	xjmp L3
L2:
	.dbline 57
;    while (*str)
;       putchar(*str++);
	movw R2,R20
	subi R20,255  ; offset = 1
	sbci R21,255
	movw R30,R2
	elpm R16,Z
	xcall _putchar
L3:
	.dbline 56
	movw R30,R20
	elpm R2,Z
	tst R2
	brne L2
X0:
	.dbline -2
L1:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r str 20 pc
	.dbend
; }
; 
; #ifndef BOOT_AVR
; /** write a string to the serial port */
; void puts(char* str)
; {
;    while (*str)
;       putchar(*str++);
; }
; 
; /** prints a byte in hex */
; void printHexByte(char val)
; {
;    putchar(hexBytes[(val>>4) & 0xf]);
;    putchar(hexBytes[val & 0xf]);
; }
; 
; /** prints an int in hex */
; void printHex(int val)
; {
;    printHexByte(val >> 8);
;    printHexByte(val);
; }
; 
; /** prints a long in hex */
; void printLong(long val)
; {
;    printHex(val >> 16);
;    printHex(val);
; }
; 
; /** display a named byte value */
; void printNamedByte(const char* label, char val)
; {
;    cputs(label);
;    printHexByte(val);
;    putchar('\n');
; }
; 
; /** display a named int */
; void printNamedInt(const char* label, int val)
; {
;    cputs(label);
;    printHex(val);
;    putchar('\n');
; }
; 
; /** display a named int */
; void printNamedLong(const char* label, long val)
; {
;    cputs(label);
;    printLong(val);
;    putchar('\n');
; }
; #endif
