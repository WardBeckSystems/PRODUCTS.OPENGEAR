	.module strutil.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\strutil.c
	.dbfunc e strtrim _strtrim fpc
;            src -> R22,R23
;           dest -> R20,R21
;         source -> R10,R11
	.even
_strtrim::
	xcall push_xgsetF03C
	movw R10,R16
	.dbline -1
	.dbline 55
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
; char* strtrim(char* source)
; {
	.dbline 56
;   char* src = source;
	movw R22,R10
	.dbline 57
;   char* dest = source;
	movw R20,R10
	xjmp L3
L2:
	.dbline 61
; 
;   // find the first non-space character
;   while (isspace(*src))
;     src++;
	subi R22,255  ; offset = 1
	sbci R23,255
L3:
	.dbline 60
	movw R30,R22
	ldd R16,z+0
	clr R17
	xcall _isspace
	cpi R16,0
	cpc R16,R17
	brne L2
X0:
	xjmp L6
L5:
	.dbline 65
; 
;   // and shift the string to the left
;   while (*src)
;     *dest++ = *src++;
	movw R30,R22
	movw R26,R20
	ld R0,Z+
	movw R22,R30
	st X+,R0
	movw R20,R26
L6:
	.dbline 64
	movw R30,R22
	ldd R2,z+0
	tst R2
	brne L5
X1:
	.dbline 67
; 
;   *dest = 0;
	clr R2
	movw R30,R20
	std z+0,R2
	xjmp L9
L8:
	.dbline 71
; 
;   // zero out trailing spaces
;   while (--dest >= source && isspace(*dest))
;     *dest = 0;
	clr R2
	movw R30,R20
	std z+0,R2
L9:
	.dbline 70
	movw R24,R20
	sbiw R24,1
	movw R20,R24
	cp R20,R10
	cpc R21,R11
	brlo L11
X2:
	movw R30,R24
	ldd R16,z+0
	clr R17
	xcall _isspace
	movw R12,R16
	cpi R16,0
	cpc R16,R17
	brne L8
X3:
L11:
	.dbline 73
; 
;   return source;
	movw R16,R10
	.dbline -2
L1:
	.dbline 0 ; func end
	xjmp pop_xgsetF03C
	.dbsym r src 22 pc
	.dbsym r dest 20 pc
	.dbsym r source 10 pc
	.dbend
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
; }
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
	breq L15
X4:
	tst R10
	breq X20
	xjmp L17
X20:
	tst R11
	breq X21
	xjmp L17
X21:
X5:
L15:
	.dbline 86
;     return 0;
	clr R16
	clr R17
	xjmp L12
L19:
	.dbline 92
; 
;   while (*p != 0 && *p != CH_RETURN && numTokens < maxTokens)
;   {
;     // skip leading white space
;     while (*p != 0 && isspace(*p))
;       p++;
	subi R22,255  ; offset = 1
	sbci R23,255
L20:
	.dbline 91
	movw R30,R22
	ldd R2,z+0
	clr R3
	tst R2
	breq L22
X6:
	mov R16,R2
	clr R17
	xcall _isspace
	cpi R16,0
	cpc R16,R17
	brne L19
X7:
L22:
	.dbline 95
; 
;     // keep a quoted passage together
;     if (*p == CH_QUOTE)
	movw R30,R22
	ldd R24,z+0
	cpi R24,34
	brne L23
X8:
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
	breq L28
X9:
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
	xjmp L28
L27:
	.dbline 108
; 
;       // find end of token
;       while (*p != 0 && *p != CH_QUOTE && *p != CH_RETURN)
;         p++;
	subi R22,255  ; offset = 1
	sbci R23,255
L28:
	.dbline 107
	movw R30,R22
	ldd R12,z+0
	clr R13
	tst R12
	breq L31
X10:
	mov R24,R12
	cpi R24,34
	breq L31
X11:
	cpi R24,10
	brne L27
X12:
L31:
	.dbline 109
;     }
	xjmp L24
L23:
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
	breq L35
X13:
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
	xjmp L35
L34:
	.dbline 123
; 
;       // find end of token
;       while (*p != 0 && !isspace(*p))
;         p++;
	subi R22,255  ; offset = 1
	sbci R23,255
L35:
	.dbline 122
	movw R30,R22
	ldd R12,z+0
	clr R13
	tst R12
	breq L37
X14:
	mov R16,R12
	clr R17
	xcall _isspace
	movw R12,R16
	cpi R16,0
	cpc R16,R17
	breq L34
X15:
L37:
	.dbline 124
;     }
L24:
	.dbline 127
; 
;     // zero-terminate the token
;     if (*p)
	movw R30,R22
	ldd R2,z+0
	tst R2
	breq L38
X16:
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
L38:
	.dbline 132
;   }
L17:
	.dbline 88
	movw R30,R22
	ldd R12,z+0
	clr R13
	tst R12
	breq L41
X17:
	mov R24,R12
	cpi R24,10
	breq L41
X18:
	ldd R0,y+8
	ldd R1,y+9
	cp R20,R0
	cpc R21,R1
	brge X22
	xjmp L20
X22:
X19:
L41:
	.dbline 133
;   return numTokens;
	movw R16,R20
	.dbline -2
L12:
	.dbline 0 ; func end
	xjmp pop_xgsetF03C
	.dbsym r numTokens 20 I
	.dbsym r p 22 pc
	.dbsym l maxTokens 8 I
	.dbsym r tokens 10 ppc
	.dbsym r source 12 pc
	.dbend
	.dbfunc e strequal _strequal fI
;           str2 -> R12,R13
;           str1 -> R10,R11
	.even
_strequal::
	xcall push_xgset303C
	movw R12,R18
	movw R10,R16
	.dbline -1
	.dbline 138
; }
; 
; /** reverse the logic on strcmp to make a match true */
; int strequal(char* str1, char* str2)
; {
	.dbline 139
;   return !strcmp(str1, str2);
	movw R18,R12
	movw R16,R10
	xcall _strcmp
	cpi R16,0
	cpc R16,R17
	brne L43
X23:
	ldi R20,1
	ldi R21,0
	xjmp L44
L43:
	clr R20
	clr R21
L44:
	movw R16,R20
	.dbline -2
L42:
	.dbline 0 ; func end
	xjmp pop_xgset303C
	.dbsym r str2 12 pc
	.dbsym r str1 10 pc
	.dbend
; }
; 
