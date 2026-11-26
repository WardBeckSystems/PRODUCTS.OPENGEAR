	.module strutil.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\zeuslib\common\strutil.c
	.dbfunc e strparse _strparse fI
;      numTokens -> R20,R21
;              p -> R22,R23
;      maxTokens -> y+8
;         tokens -> R10,R11
;         source -> R12,R13
	.even
_strparse::
	xcall push_xgsetF03C
	movw R10,R18
	movw R12,R16
	.dbline -1
	.dbline 81
; // Filename: strutil.c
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
; //      Defines a set of string utilities.
; //      Useful for command interface, etc.
; 
; 
; #include <ctype.h>
; 
; #include "common/strutil.h"
; 
; #define CH_QUOTE  '\"'
; #define CH_RETURN '\n'
; 
; /** remove white space from the start and end of a string */
; /*Ali-Rem Start char* strtrim(char* source)
; {
;   char* src = source;
;   char* dest = source;
; 
;   // find the first non-space character
;   while (isspace(*src))
;     src++;
; 
;   // and shift the string to the left
;   while (*src)
;     *dest++ = *src++;
; 
;   *dest = 0;
; 
;   // zero out trailing spaces
;   while (--dest >= source && isspace(*dest))
;     *dest = 0;
; 
;   return source;
; } //Ali-Rem End */
; 
; /**
;  * parse a string into an array of tokens
;  * returns the number of tokens found
;  */
; int strparse(char* source, char** tokens, int maxTokens)
; {
	.dbline 82
;   char* p = source;
	movw R22,R12
	.dbline 83
;   int numTokens = 0;
	clr R20
	clr R21
	.dbline 85
; 
;   if (!source || !tokens)
	cpi R22,0
	cpc R22,R23
	breq L4
X0:
	tst R10
	breq X16
	xjmp L6
X16:
	tst R11
	breq X17
	xjmp L6
X17:
X1:
L4:
	.dbline 86
;     return 0;
	clr R16
	clr R17
	xjmp L1
L8:
	.dbline 92
; 
;   while (*p != 0 && *p != CH_RETURN && numTokens < maxTokens)
;   {
;     // skip leading white space
;     while (*p != 0 && isspace(*p))
;       p++;
	subi R22,255  ; offset = 1
	sbci R23,255
L9:
	.dbline 91
	movw R30,R22
	ldd R2,z+0
	clr R3
	tst R2
	breq L11
X2:
	mov R16,R2
	clr R17
	xcall _isspace
	cpi R16,0
	cpc R16,R17
	brne L8
X3:
L11:
	.dbline 95
; 
;     // keep a quoted passage together
;     if (*p == CH_QUOTE)
	movw R30,R22
	ldd R24,z+0
	cpi R24,34
	brne L12
X4:
	.dbline 96
;     {
	.dbline 97
;       p++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 100
; 
;       // start of token
;       if (*p)
	movw R30,R22
	ldd R2,z+0
	tst R2
	breq L17
X5:
	.dbline 101
;       {
	.dbline 102
;         tokens[numTokens] = p;
	movw R30,R20
	lsl R30
	rol R31
	add R30,R10
	adc R31,R11
	std z+1,R23
	std z+0,R22
	.dbline 103
;         numTokens++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 104
;       }
	xjmp L17
L16:
	.dbline 108
; 
;       // find end of token
;       while (*p != 0 && *p != CH_QUOTE && *p != CH_RETURN)
;         p++;
	subi R22,255  ; offset = 1
	sbci R23,255
L17:
	.dbline 107
	movw R30,R22
	ldd R12,z+0
	clr R13
	tst R12
	breq L20
X6:
	mov R24,R12
	cpi R24,34
	breq L20
X7:
	cpi R24,10
	brne L16
X8:
L20:
	.dbline 109
;     }
	xjmp L13
L12:
	.dbline 113
; 
;     // unquoted tokens are separated on white space
;     else
;     {
	.dbline 115
;       // start of token
;       if (*p)
	movw R30,R22
	ldd R2,z+0
	tst R2
	breq L24
X9:
	.dbline 116
;       {
	.dbline 117
;         tokens[numTokens] = p;
	movw R30,R20
	lsl R30
	rol R31
	add R30,R10
	adc R31,R11
	std z+1,R23
	std z+0,R22
	.dbline 118
;         numTokens++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 119
;       }
	xjmp L24
L23:
	.dbline 123
; 
;       // find end of token
;       while (*p != 0 && !isspace(*p))
;         p++;
	subi R22,255  ; offset = 1
	sbci R23,255
L24:
	.dbline 122
	movw R30,R22
	ldd R12,z+0
	clr R13
	tst R12
	breq L26
X10:
	mov R16,R12
	clr R17
	xcall _isspace
	movw R12,R16
	cpi R16,0
	cpc R16,R17
	breq L23
X11:
L26:
	.dbline 124
;     }
L13:
	.dbline 127
; 
;     // zero-terminate the token
;     if (*p)
	movw R30,R22
	ldd R2,z+0
	tst R2
	breq L27
X12:
	.dbline 128
;     {
	.dbline 129
;       *p = 0;
	clr R2
	std z+0,R2
	.dbline 130
;       p++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 131
;     }
L27:
	.dbline 132
;   }
L6:
	.dbline 88
	movw R30,R22
	ldd R12,z+0
	clr R13
	tst R12
	breq L30
X13:
	mov R24,R12
	cpi R24,10
	breq L30
X14:
	ldd R0,y+8
	ldd R1,y+9
	cp R20,R0
	cpc R21,R1
	brge X18
	xjmp L9
X18:
X15:
L30:
	.dbline 133
;   return numTokens;
	movw R16,R20
	.dbline -2
L1:
	.dbline 0 ; func end
	xjmp pop_xgsetF03C
	.dbsym r numTokens 20 I
	.dbsym r p 22 pc
	.dbsym l maxTokens 8 I
	.dbsym r tokens 10 ppc
	.dbsym r source 12 pc
	.dbend
; }
; 
; /** reverse the logic on strcmp to make a match true */
; /*Ali-Rem start int strequal(char* str1, char* str2)
; {
;   return !strcmp(str1, str2);
; } //Ali-Rem End */
; 
