	.module menufun.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\zeuslib\common\menufun.c
	.dbfunc e showTime _showTime fV
;         buffer -> y+8
;        seconds -> R14,R15
;        minutes -> R12,R13
;          hours -> R10,R11
;           time -> y+4
	.even
_showTime::
	xcall push_xgset00FC
	sbiw R28,40
	.dbline -1
	.dbline 63
; // Filename: menufun.c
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
; //      Defines command interface functions which are common to all products.
; 
; 
; #include <stdlib.h>
; #include <stdio.h>
; #include <string.h>
; 
; #include "common/candrv.h"
; #include "common/checkarg.h"
; #include "common/clock.h"
; #include "common/adclib.h"
; #include "common/errlog.h"
; #include "common/hexio.h"
; #include "common/product.h"
; #include "common/types.h"
; 
; #include "params/oids.h"
; #include "framework/parman.h"
; 
; /** display the current time */
; void showTime(void)
; {
	.dbline 66
;   char buffer[32];
;   
;   unsigned long time = getClock() % 86400UL;
	xcall _getClock
	ldi R24,128
	ldi R25,81
	ldi R26,1
	ldi R27,0
	st -y,R27
	st -y,R26
	st -y,R25
	st -y,R24
	xcall mod32u
	std y+4,R16
	std y+5,R17
	std y+6,R18
	std y+7,R19
	.dbline 67
;   unsigned int hours = time / 3600;
	ldi R24,16
	ldi R25,14
	ldi R26,0
	ldi R27,0
	ldd R16,y+4
	ldd R17,y+5
	ldd R18,y+6
	ldd R19,y+7
	st -y,R27
	st -y,R26
	st -y,R25
	st -y,R24
	xcall div32u
	movw R10,R16
	.dbline 68
;   unsigned int minutes = (time % 3600) / 60;
	ldi R24,16
	ldi R25,14
	ldi R26,0
	ldi R27,0
	ldd R16,y+4
	ldd R17,y+5
	ldd R18,y+6
	ldd R19,y+7
	st -y,R27
	st -y,R26
	st -y,R25
	st -y,R24
	xcall mod32u
	ldi R24,60
	ldi R25,0
	ldi R26,0
	ldi R27,0
	st -y,R27
	st -y,R26
	st -y,R25
	st -y,R24
	xcall div32u
	movw R12,R16
	.dbline 69
;   unsigned int seconds = time % 60;
	ldi R24,60
	ldi R25,0
	ldi R26,0
	ldi R27,0
	ldd R16,y+4
	ldd R17,y+5
	ldd R18,y+6
	ldd R19,y+7
	st -y,R27
	st -y,R26
	st -y,R25
	st -y,R24
	xcall mod32u
	movw R14,R16
	.dbline 71
; 
;   cprintf("The current time is %02u:%02u:%02u\n",
	std y+3,R15
	std y+2,R14
	std y+1,R13
	std y+0,R12
	movw R18,R10
	ldi R16,<L3
	ldi R17,>L3
	xcall _cprintf
	.dbline -2
L2:
	.dbline 0 ; func end
	adiw R28,40
	xjmp pop_xgset00FC
	.dbsym l buffer 8 A[32:32]c
	.dbsym r seconds 14 i
	.dbsym r minutes 12 i
	.dbsym r hours 10 i
	.dbsym l time 4 l
	.dbend
	.dbfunc e setTime _setTime fV
;        seconds -> y+16
;        minutes -> y+12
;          hours -> y+8
;         endptr -> y+6
;           time -> y+2
;           argv -> R10,R11
;           argc -> R12,R13
	.even
_setTime::
	xcall push_xgsetF03C
	movw R10,R18
	movw R12,R16
	sbiw R28,20
	.dbline -1
	.dbline 77
;             hours, minutes, seconds);
; }
; 
; /** set the current time */
; void setTime(int argc, char* argv[])
; {
	.dbline 78
;   if (argc > 1)
	ldi R24,1
	ldi R25,0
	cp R24,R12
	cpc R25,R13
	brlt X2
	xjmp L5
X2:
X0:
	.dbline 79
;   {
	.dbline 80
;     char* endptr = NULL;
	clr R2
	clr R3
	std y+7,R3
	std y+6,R2
	.dbline 81
;     unsigned long time = strtoul(argv[1], &endptr, 0) % 240000L;
	std y+1,R3
	std y+0,R2
	movw R18,R28
	subi R18,250  ; offset = 6
	sbci R19,255
	movw R30,R10
	ldd R16,z+2
	ldd R17,z+3
	xcall _strtoul
	ldi R20,128
	ldi R21,169
	ldi R22,3
	ldi R23,0
	st -y,R23
	st -y,R22
	st -y,R21
	st -y,R20
	xcall mod32u
	std y+2,R16
	std y+3,R17
	std y+4,R18
	std y+5,R19
	.dbline 83
; 
;     if (*endptr)
	ldd R30,y+6
	ldd R31,y+7
	ldd R2,z+0
	tst R2
	breq L7
X1:
	.dbline 84
;       cprintf("invalid time:  %s\n", argv[1]);
	movw R30,R10
	ldd R18,z+2
	ldd R19,z+3
	ldi R16,<L9
	ldi R17,>L9
	xcall _cprintf
	xjmp L8
L7:
	.dbline 87
; 
;     else
;     {
	.dbline 88
;       unsigned long hours   = time / 10000;
	ldi R20,16
	ldi R21,39
	ldi R22,0
	ldi R23,0
	ldd R16,y+2
	ldd R17,y+3
	ldd R18,y+4
	ldd R19,y+5
	st -y,R23
	st -y,R22
	st -y,R21
	st -y,R20
	xcall div32u
	std y+8,R16
	std y+9,R17
	std y+10,R18
	std y+11,R19
	.dbline 89
;       unsigned long minutes = (time % 10000) / 100;
	ldi R20,16
	ldi R21,39
	ldi R22,0
	ldi R23,0
	ldd R16,y+2
	ldd R17,y+3
	ldd R18,y+4
	ldd R19,y+5
	st -y,R23
	st -y,R22
	st -y,R21
	st -y,R20
	xcall mod32u
	ldi R20,100
	ldi R21,0
	ldi R22,0
	ldi R23,0
	st -y,R23
	st -y,R22
	st -y,R21
	st -y,R20
	xcall div32u
	std y+12,R16
	std y+13,R17
	std y+14,R18
	std y+15,R19
	.dbline 90
;       unsigned long seconds = time % 100;
	ldi R20,100
	ldi R21,0
	ldi R22,0
	ldi R23,0
	ldd R16,y+2
	ldd R17,y+3
	ldd R18,y+4
	ldd R19,y+5
	st -y,R23
	st -y,R22
	st -y,R21
	st -y,R20
	xcall mod32u
	std y+16,R16
	std y+17,R17
	std y+18,R18
	std y+19,R19
	.dbline 91
;       time = seconds + 60 * (minutes + 60 * hours);
	ldd R2,y+8
	ldd R3,y+9
	ldd R4,y+10
	ldd R5,y+11
	ldi R20,60
	ldi R21,0
	ldi R22,0
	ldi R23,0
	st -y,R5
	st -y,R4
	st -y,R3
	st -y,R2
	movw R16,R20
	movw R18,R22
	xcall empy32u
	ldd R2,y+12
	ldd R3,y+13
	ldd R4,y+14
	ldd R5,y+15
	add R2,R16
	adc R3,R17
	adc R4,R18
	adc R5,R19
	ldi R20,60
	ldi R21,0
	ldi R22,0
	ldi R23,0
	st -y,R5
	st -y,R4
	st -y,R3
	st -y,R2
	movw R16,R20
	movw R18,R22
	xcall empy32u
	ldd R2,y+16
	ldd R3,y+17
	ldd R4,y+18
	ldd R5,y+19
	add R2,R16
	adc R3,R17
	adc R4,R18
	adc R5,R19
	std y+2,R2
	std y+3,R3
	std y+4,R4
	std y+5,R5
	.dbline 92
;       setClock(time);
	ldd R16,y+2
	ldd R17,y+3
	ldd R18,y+4
	ldd R19,y+5
	xcall _setClock
	.dbline 93
;     }
L8:
	.dbline 94
;   }
L5:
	.dbline 95
;   showTime();
	xcall _showTime
	.dbline -2
L4:
	.dbline 0 ; func end
	adiw R28,20
	xjmp pop_xgsetF03C
	.dbsym l seconds 16 l
	.dbsym l minutes 12 l
	.dbsym l hours 8 l
	.dbsym l endptr 6 pc
	.dbsym l time 2 l
	.dbsym r argv 10 ppc
	.dbsym r argc 12 I
	.dbend
	.dbfunc e setVerbosity _setVerbosity fV
;           argv -> R20,R21
;           argc -> R10,R11
	.even
_setVerbosity::
	xcall push_xgset300C
	movw R20,R18
	movw R10,R16
	.dbline -1
	.dbline 100
; }
; 
; /** set or report the log verbosity */
; void setVerbosity(int argc, char* argv[])
; {
	.dbline 101
;    if (argc > 1)
	ldi R24,1
	ldi R25,0
	cp R24,R10
	cpc R25,R11
	brge L11
X3:
	.dbline 102
;    {
	.dbline 103
;       setLogVerbosity(atoi(argv[1]));
	movw R30,R20
	ldd R16,z+2
	ldd R17,z+3
	xcall _atoi
	xcall _setLogVerbosity
	.dbline 104
;    }
L11:
	.dbline 105
;    reportParamValue(OID_VERBOSITY);
	ldi R16,1538
	ldi R17,6
	xcall _reportParamValue
	.dbline 106
;    cprintf("log verbosity is %d\n", getLogVerbosity());
	xcall _getLogVerbosity
	movw R18,R16
	ldi R16,<L13
	ldi R17,>L13
	xcall _cprintf
	.dbline -2
L10:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r argv 20 ppc
	.dbsym r argc 10 I
	.dbend
	.dbfunc e showADC _showADC fV
;             ix -> R20,R21
;           argv -> R12,R13
;           argc -> R10,R11
	.even
_showADC::
	xcall push_xgset303C
	movw R12,R18
	movw R10,R16
	sbiw R28,2
	.dbline -1
	.dbline 111
; }
; 
; /** display the current reading from the ADC */
; void showADC(int argc, char* argv[])
; {
	.dbline 113
;    int ix;
;    flagUnusedArguments(argc, argv);
	movw R18,R12
	movw R16,R10
	xcall _flagUnusedArguments
	.dbline 115
; 
;    cprintf("ADC samples:\n");
	ldi R16,<L15
	ldi R17,>L15
	xcall _cprintf
	.dbline 116
;    for (ix = 0; ix < 8; ix++)
	clr R20
	clr R21
L16:
	.dbline 117
;       cprintf("   Channel %d: %d\n", ix, getAdcValue(ix));
	mov R16,R20
	xcall _getAdcValue
	std y+1,R17
	std y+0,R16
	movw R18,R20
	ldi R16,<L20
	ldi R17,>L20
	xcall _cprintf
L17:
	.dbline 116
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 116
	cpi R20,8
	ldi R30,0
	cpc R21,R30
	brlt L16
X4:
	.dbline -2
L14:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgset303C
	.dbsym r ix 20 I
	.dbsym r argv 12 ppc
	.dbsym r argc 10 I
	.dbend
	.dbfunc e showInfo _showInfo fV
;         buffer -> y+0
;           argv -> R12,R13
;           argc -> R10,R11
	.even
_showInfo::
	xcall push_xgset003C
	movw R12,R18
	movw R10,R16
	sbiw R28,32
	.dbline -1
	.dbline 127
; }
; 
; /**
;  *  \fn     void showInfo(int argc, char *argv[])
;  *  \brief  Displays the product info
;  *  \param
;  *  \return void
;  */
; void showInfo(int argc, char *argv[])
; {
	.dbline 129
;    char buffer[32];
;    flagUnusedArguments(argc, argv);
	movw R18,R12
	movw R16,R10
	xcall _flagUnusedArguments
	.dbline 131
; 
;    cprintf("Supplier Name: %s\n", getSupplierName(buffer));
	movw R16,R28
	xcall _getSupplierName
	movw R18,R16
	ldi R16,<L22
	ldi R17,>L22
	xcall _cprintf
	.dbline 132
;    cprintf("Hardware Type: %s\n", getHardwareType(buffer));
	movw R16,R28
	xcall _getHardwareType
	movw R18,R16
	ldi R16,<L23
	ldi R17,>L23
	xcall _cprintf
	.dbline 133
;    cprintf("Serial Number: %s\n", getSerialNumber(buffer));
	movw R16,R28
	xcall _getSerialNumber
	movw R10,R16
	movw R18,R10
	ldi R16,<L24
	ldi R17,>L24
	xcall _cprintf
	.dbline 134
;    cprintf("Product Type:  %s\n", getProductType(buffer));
	movw R16,R28
	xcall _getProductType
	movw R10,R16
	movw R18,R10
	ldi R16,<L25
	ldi R17,>L25
	xcall _cprintf
	.dbline 135
;    cprintf("Product Name:  %s\n", getProductName(buffer));
	movw R16,R28
	xcall _getProductName
	movw R10,R16
	movw R18,R10
	ldi R16,<L26
	ldi R17,>L26
	xcall _cprintf
	.dbline 136
;    cprintf("Description:   %s\n", getCardDescriptor(buffer));
	movw R16,R28
	xcall _getCardDescriptor
	movw R10,R16
	movw R18,R10
	ldi R16,<L27
	ldi R17,>L27
	xcall _cprintf
	.dbline 137
;    cprintf("MIB Base OID:  %s\n", getMibBaseOid(buffer));
	movw R16,R28
	xcall _getMibBaseOid
	movw R10,R16
	movw R18,R10
	ldi R16,<L28
	ldi R17,>L28
	xcall _cprintf
	.dbline -2
L21:
	.dbline 0 ; func end
	adiw R28,32
	xjmp pop_xgset003C
	.dbsym l buffer 0 A[32:32]c
	.dbsym r argv 12 ppc
	.dbsym r argc 10 I
	.dbend
	.dbfunc e showVersion _showVersion fV
;            rev -> y+34
;           name -> y+2
;           argv -> R12,R13
;           argc -> R10,R11
	.even
_showVersion::
	xcall push_xgset003C
	movw R12,R18
	movw R10,R16
	sbiw R28,63
	sbiw R28,3  ; offset = 66
	.dbline -1
	.dbline 147
; }
; 
; /**
;  *  \fn     void showVersion(int argc, char *argv[])
;  *  \brief  Display the product name, software version and date stamp
;  *  \param
;  *  \return void
;  */
; void showVersion(int argc, char* argv[])
; {
	.dbline 150
;    char name[32];
;    char rev[32];
;    flagUnusedArguments(argc, argv);
	movw R18,R12
	movw R16,R10
	xcall _flagUnusedArguments
	.dbline 152
; 
;    cprintf("%s v%s", getProductName(name), getSoftwareRevString(rev));
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _getProductName
	movw R2,R16
	movw R16,R28
	subi R16,222  ; offset = 34
	sbci R17,255
	push R2
	push R3
	xcall _getSoftwareRevString
	pop R3
	pop R2
	std y+1,R17
	std y+0,R16
	movw R18,R2
	ldi R16,<L30
	ldi R17,>L30
	xcall _cprintf
	.dbline 153
;    cprintf(" - built %S, %S\n", __DATE__, __TIME__);
	ldi R24,<L33
	ldi R25,>L33
	std y+1,R25
	std y+0,R24
	ldi R18,<L32
	ldi R19,>L32
	ldi R16,<L31
	ldi R17,>L31
	xcall _cprintf
	.dbline -2
L29:
	.dbline 0 ; func end
	adiw R28,63
	adiw R28,3  ; offset = 66
	xjmp pop_xgset003C
	.dbsym l rev 34 A[32:32]c
	.dbsym l name 2 A[32:32]c
	.dbsym r argv 12 ppc
	.dbsym r argc 10 I
	.dbend
	.dbfunc e displayMem _displayMem fV
;           data -> R12,R13
;             jx -> R22
;             jx -> <dead>
;        memAddr -> R10,R11
;             ix -> R20
;           argv -> R20,R21
;           argc -> R22,R23
	.even
_displayMem::
	xcall push_xgsetF03C
	movw R20,R18
	movw R22,R16
	.dbline -1
	.dbline 163
; }
; 
; /**
;  *  \fn     void displayMem(int argc, char *argv[])
;  *  \brief  Displays memory content to debug output
;  *  \param
;  *  \return void
;  */
; void displayMem(int argc, char *argv[])
; {
	.dbline 164
;    if (argc < 1)
	cpi R22,1
	ldi R30,0
	cpc R23,R30
	brge L35
X5:
	.dbline 165
;    {
	.dbline 166
;       cprintf("usage:  %s addr\n", argv[0]);
	movw R30,R20
	ldd R18,z+0
	ldd R19,z+1
	ldi R16,<L37
	ldi R17,>L37
	xcall _cprintf
	.dbline 167
;    }
	xjmp L36
L35:
	.dbline 169
;    else
;    {
	.dbline 171
;       uint8 ix, jx;
;       uint16 memAddr = parseHex(argv[1]);
	movw R30,R20
	ldd R16,z+2
	ldd R17,z+3
	xcall _parseHex
	movw R10,R16
	.dbline 172
; 		memAddr = memAddr / 16 * 16 ;
	movw R18,R10
	lsr R19
	ror R18
	lsr R19
	ror R18
	lsr R19
	ror R18
	lsr R19
	ror R18
	ldi R16,16
	ldi R17,0
	xcall empy16s
	movw R10,R16
	.dbline 174
; 
;       for (ix = 0; ix < 8; ix++)
	clr R20
	xjmp L41
L38:
	.dbline 175
;       {
	.dbline 176
;          uint8 *data = (uint8 *) memAddr + 16 * ix;
	ldi R24,16
	mul R24,R20
	movw R12,R0
	add R12,R10
	adc R13,R11
	.dbline 178
;          uint8 jx;
;          cprintf("%04x ", data);
	movw R18,R12
	ldi R16,<L42
	ldi R17,>L42
	xcall _cprintf
	.dbline 180
;    
;          for (jx = 0; jx < 16; jx++)
	clr R22
	xjmp L46
L43:
	.dbline 181
;          {
	.dbline 182
;             if (jx % 8 == 0)
	ldi R17,8
	mov R16,R22
	xcall mod8u
	tst R16
	brne L47
X6:
	.dbline 183
;                cprintf(" ");
	ldi R16,<L49
	ldi R17,>L49
	xcall _cprintf
L47:
	.dbline 184
;             cprintf(" %02x", data[jx]);
	mov R30,R22
	clr R31
	add R30,R12
	adc R31,R13
	ldd R18,z+0
	clr R19
	ldi R16,<L50
	ldi R17,>L50
	xcall _cprintf
	.dbline 185
;          }
L44:
	.dbline 180
	inc R22
L46:
	.dbline 180
	cpi R22,16
	brlo L43
X7:
	.dbline 186
;          cprintf("\n");
	ldi R16,<L51
	ldi R17,>L51
	xcall _cprintf
	.dbline 187
;       }
L39:
	.dbline 174
	inc R20
L41:
	.dbline 174
	cpi R20,8
	brlo L38
X8:
	.dbline 188
;    }
L36:
	.dbline -2
L34:
	.dbline 0 ; func end
	xjmp pop_xgsetF03C
	.dbsym r data 12 pc
	.dbsym r jx 22 c
	.dbsym l jx 1 c
	.dbsym r memAddr 10 i
	.dbsym r ix 20 c
	.dbsym r argv 20 ppc
	.dbsym r argc 22 I
	.dbend
	.dbfunc e pokeMem _pokeMem fV
;          value -> R14
;             ix -> R22
;        address -> R20,R21
;           argv -> R10,R11
;           argc -> R12,R13
	.even
_pokeMem::
	xcall push_xgsetF0FC
	movw R10,R18
	movw R12,R16
	sbiw R28,2
	.dbline -1
	.dbline 198
; }
; 
; /**
;  *  \fn     void pokeMem(int argc, char *argv[])
;  *  \brief  modify one or more values in memory
;  *  \param
;  *  \return void
;  */
; void pokeMem(int argc, char *argv[])
; {
	.dbline 199
;    if (argc < 3)
	movw R24,R12
	cpi R24,3
	ldi R30,0
	cpc R25,R30
	brge L53
X9:
	.dbline 200
;    {
	.dbline 201
;       cprintf("usage:  %s addr value(s)\n", argv[0]);
	movw R30,R10
	ldd R18,z+0
	ldd R19,z+1
	ldi R16,<L55
	ldi R17,>L55
	xcall _cprintf
	.dbline 202
;    }
	xjmp L54
L53:
	.dbline 204
;    else
;    {
	.dbline 205
;       uint8 *address = (uint8 *) parseHex(argv[1]);
	movw R30,R10
	ldd R16,z+2
	ldd R17,z+3
	xcall _parseHex
	movw R20,R16
	.dbline 208
;       uint8 ix;
; 
;       for (ix = 2; ix < argc; ix++)
	ldi R22,2
	xjmp L59
L56:
	.dbline 209
;       {
	.dbline 210
;          uint8 value = parseHex(argv[ix]);
	mov R30,R22
	clr R31
	lsl R30
	rol R31
	add R30,R10
	adc R31,R11
	ldd R16,z+0
	ldd R17,z+1
	xcall _parseHex
	mov R14,R16
	.dbline 211
;          *address    = value;
	movw R30,R20
	std z+0,R14
	.dbline 213
;          // read back byte
;          cprintf("%04x   %02x\n", address, *address);
	ldd R2,z+0
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R30
	ldi R16,<L60
	ldi R17,>L60
	xcall _cprintf
	.dbline 214
;          address++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 215
;       }
L57:
	.dbline 208
	inc R22
L59:
	.dbline 208
	mov R2,R22
	clr R3
	cp R2,R12
	cpc R3,R13
	brlt L56
X10:
	.dbline 216
; 	}
L54:
	.dbline -2
L52:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF0FC
	.dbsym r value 14 c
	.dbsym r ix 22 c
	.dbsym r address 20 pc
	.dbsym r argv 10 ppc
	.dbsym r argc 12 I
	.dbend
	.dbfunc e showCanErr _showCanErr fV
;         buffer -> y+0
;           argv -> R20,R21
;           argc -> R10,R11
	.even
_showCanErr::
	xcall push_xgset300C
	movw R20,R18
	movw R10,R16
	sbiw R28,63
	sbiw R28,33  ; offset = 96
	.dbline -1
	.dbline 223
; }
; 
; /**
;  * display the CAN error counts.
;  */
; void showCanErr(int argc, char* argv[])
; {
	.dbline 225
;    char buffer[96];
;    canErrorReport(buffer);
	movw R16,R28
	xcall _canErrorReport
	.dbline 226
;    if (argc > 1 && *argv[1] == '0')
	ldi R24,1
	ldi R25,0
	cp R24,R10
	cpc R25,R11
	brge L62
X11:
	movw R30,R20
	ldd R26,z+2
	ldd R27,z+3
	ld R24,x
	cpi R24,48
	brne L62
X12:
	.dbline 227
;       canClearErrors();
	xcall _canClearErrors
L62:
	.dbline 228
;    cprintf("%s\n", buffer);
	movw R18,R28
	ldi R16,<L64
	ldi R17,>L64
	xcall _cprintf
	.dbline -2
L61:
	.dbline 0 ; func end
	adiw R28,63
	adiw R28,33  ; offset = 96
	xjmp pop_xgset300C
	.dbsym l buffer 0 A[96:96]c
	.dbsym r argv 20 ppc
	.dbsym r argc 10 I
	.dbend
	.area lit(rom, con, rel)
L64:
	.byte 37,'s,10,0
L60:
	.byte 37,48,52,'x,32,32,32,37,48,50,'x,10,0
L55:
	.byte 'u,'s,'a,'g,'e,58,32,32,37,'s,32,'a,'d,'d,'r,32
	.byte 'v,'a,'l,'u,'e,40,'s,41,10,0
L51:
	.byte 10,0
L50:
	.byte 32,37,48,50,'x,0
L49:
	.byte 32,0
L42:
	.byte 37,48,52,'x,32,0
L37:
	.byte 'u,'s,'a,'g,'e,58,32,32,37,'s,32,'a,'d,'d,'r,10
	.byte 0
L33:
	.byte 49,49,58,51,53,58,53,48,0
L32:
	.byte 'A,'p,'r,32,50,50,32,50,48,49,52,0
L31:
	.byte 32,45,32,'b,'u,'i,'l,'t,32,37,'S,44,32,37,'S,10
	.byte 0
L30:
	.byte 37,'s,32,'v,37,'s,0
L28:
	.byte 'M,'I,'B,32,'B,'a,'s,'e,32,'O,'I,'D,58,32,32,37
	.byte 's,10,0
L27:
	.byte 'D,'e,'s,'c,'r,'i,'p,'t,'i,'o,'n,58,32,32,32,37
	.byte 's,10,0
L26:
	.byte 'P,'r,'o,'d,'u,'c,'t,32,'N,'a,'m,'e,58,32,32,37
	.byte 's,10,0
L25:
	.byte 'P,'r,'o,'d,'u,'c,'t,32,'T,'y,'p,'e,58,32,32,37
	.byte 's,10,0
L24:
	.byte 'S,'e,'r,'i,'a,'l,32,'N,'u,'m,'b,'e,'r,58,32,37
	.byte 's,10,0
L23:
	.byte 'H,'a,'r,'d,'w,'a,'r,'e,32,'T,'y,'p,'e,58,32,37
	.byte 's,10,0
L22:
	.byte 'S,'u,'p,'p,'l,'i,'e,'r,32,'N,'a,'m,'e,58,32,37
	.byte 's,10,0
L20:
	.byte 32,32,32,'C,'h,'a,'n,'n,'e,'l,32,37,'d,58,32,37
	.byte 'd,10,0
L15:
	.byte 'A,'D,'C,32,'s,'a,'m,'p,'l,'e,'s,58,10,0
L13:
	.byte 'l,'o,'g,32,'v,'e,'r,'b,'o,'s,'i,'t,'y,32,'i,'s
	.byte 32,37,'d,10,0
L9:
	.byte 'i,'n,'v,'a,'l,'i,'d,32,'t,'i,'m,'e,58,32,32,37
	.byte 's,10,0
L3:
	.byte 'T,'h,'e,32,'c,'u,'r,'r,'e,'n,'t,32,'t,'i,'m,'e
	.byte 32,'i,'s,32,37,48,50,'u,58,37,48,50,'u,58,37,48
	.byte 50,'u,10,0
; }
; 
; 
