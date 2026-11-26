	.module cmdfuncs.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\cmdfuncs.c
	.dbfunc e doS2P _doS2P fV
;            val -> R10
;           argv -> R20,R21
;           argc -> R22,R23
	.even
_doS2P::
	xcall push_xgsetF00C
	movw R20,R18
	movw R22,R16
	.dbline -1
	.dbline 71
; // Filename: cmdfuncs.c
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
; //      Miscellaneous command functions for the ZTC-8399.
; 
; 
; #include <ioCAN128v.h>
; #include <macros.h>
; 
; // system includes
; #include <stdlib.h>
; #include <stdio.h>
; #include <string.h>
; 
; // includes from ZeusAVR common
; #include "common/adclib.h"
; #include "common/checkarg.h"
; #include "common/process.h"
; #include "common/types.h"
; 
; #include "framework/parman.h"
; 
; // includes from this project
; #include "cmdfuncs.h"
; #include "display.h"
; #include "s2p.h"
; #include "temptest.h"
; #include "testparams.h"
; #include "ztcoids.h"
; 
; /** output a value on the shift register */
; void doS2P(int argc, char* argv[])
; {
	.dbline 72
;    if (argc < 2)
	cpi R22,2
	ldi R30,0
	cpc R23,R30
	brge L2
X0:
	.dbline 73
;    {
	.dbline 74
;       cprintf("usage:  s2p value\n");
	ldi R16,<L4
	ldi R17,>L4
	xcall _cprintf
	.dbline 75
;    }
	xjmp L3
L2:
	.dbline 77
;    else
;    {
	.dbline 78
;       unsigned char val = atoi(argv[1]);
	movw R30,R20
	ldd R16,z+2
	ldd R17,z+3
	xcall _atoi
	mov R10,R16
	.dbline 79
;       s2pWriteBit(val);
	xcall _s2pWriteBit
	.dbline 80
;       cprintf("set shift register bit %d\n", val);
	mov R18,R10
	clr R19
	ldi R16,<L5
	ldi R17,>L5
	xcall _cprintf
	.dbline 81
;    }
L3:
	.dbline -2
L1:
	.dbline 0 ; func end
	xjmp pop_xgsetF00C
	.dbsym r val 10 c
	.dbsym r argv 20 ppc
	.dbsym r argc 22 I
	.dbend
	.dbfunc e showText _showText fV
;           argv -> R20,R21
;           argc -> R22,R23
	.even
_showText::
	xcall push_xgsetF000
	movw R20,R18
	movw R22,R16
	.dbline -1
	.dbline 86
; }
; 
; /** show some text on the character LED display */
; void showText(int argc, char* argv[])
; {
	.dbline 87
;    if (argc < 2)
	cpi R22,2
	ldi R30,0
	cpc R23,R30
	brge L7
X1:
	.dbline 88
;    {
	.dbline 89
;       cprintf("usage:  text string\n");
	ldi R16,<L9
	ldi R17,>L9
	xcall _cprintf
	.dbline 90
;    }
	xjmp L8
L7:
	.dbline 92
;    else
;    {
	.dbline 93
;       writeDisplay(argv[1]);
	movw R30,R20
	ldd R16,z+2
	ldd R17,z+3
	xcall _writeDisplay
	.dbline 94
;       cprintf("wrote to display [%s]\n", argv[1]);
	movw R30,R20
	ldd R18,z+2
	ldd R19,z+3
	ldi R16,<L10
	ldi R17,>L10
	xcall _cprintf
	.dbline 95
;    }
L8:
	.dbline -2
L6:
	.dbline 0 ; func end
	xjmp pop_xgsetF000
	.dbsym r argv 20 ppc
	.dbsym r argc 22 I
	.dbend
	.dbfunc e showTemp _showTemp fV
;           argv -> R12,R13
;           argc -> R10,R11
	.even
_showTemp::
	xcall push_xgset003C
	movw R12,R18
	movw R10,R16
	.dbline -1
	.dbline 100
; }
; 
; /** display the temperature readings */
; void showTemp(int argc, char* argv[])
; {
	.dbline 101
;    flagUnusedArguments(argc, argv);
	movw R18,R12
	movw R16,R10
	xcall _flagUnusedArguments
	.dbline 102
;    printTemperatureReport();
	xcall _printTemperatureReport
	.dbline -2
L11:
	.dbline 0 ; func end
	xjmp pop_xgset003C
	.dbsym r argv 12 ppc
	.dbsym r argc 10 I
	.dbend
	.dbfunc e setLed _setLed fV
;            val -> R10
;            dir -> R12
;            led -> R20
;           argv -> R22,R23
;           argc -> R20,R21
	.even
_setLed::
	xcall push_xgsetF03C
	movw R22,R18
	movw R20,R16
	.dbline -1
	.dbline 107
; }
; 
; /** turn LEDs on or off */
; void setLed(int argc, char* argv[])
; {
	.dbline 108
;    if (argc < 4)
	cpi R20,4
	ldi R30,0
	cpc R21,R30
	brge L13
X2:
	.dbline 109
;    {
	.dbline 110
;       cprintf("usage:  led led dir val\n");
	ldi R16,<L15
	ldi R17,>L15
	xcall _cprintf
	.dbline 111
;    }
	xjmp L14
L13:
	.dbline 113
;    else
;    {
	.dbline 114
;       unsigned char led = atoi(argv[1]);
	movw R30,R22
	ldd R16,z+2
	ldd R17,z+3
	xcall _atoi
	mov R20,R16
	.dbline 115
;       unsigned char dir = atoi(argv[2]);
	movw R30,R22
	ldd R16,z+4
	ldd R17,z+5
	xcall _atoi
	mov R12,R16
	.dbline 116
;       unsigned char val = atoi(argv[3]);
	movw R30,R22
	ldd R16,z+6
	ldd R17,z+7
	xcall _atoi
	movw R10,R16
	.dbline 118
;       
;       if (led < 0)
	cpi R20,0
	brsh L16
X3:
	.dbline 119
;       {
	.dbline 120
;          if (dir)
	tst R12
	breq L18
X4:
	.dbline 121
;             DDRC |= BIT(led);
	ldi R16,1
	mov R17,R20
	xcall lsl8
	in R2,0x7
	or R2,R16
	out 0x7,R2
	xjmp L19
L18:
	.dbline 123
;          else 
;             DDRC &= ~BIT(led);
	ldi R16,1
	mov R17,R20
	xcall lsl8
	mov R2,R16
	com R2
	in R3,0x7
	and R3,R2
	out 0x7,R3
L19:
	.dbline 124
;          if (val)
	tst R10
	breq L20
X5:
	.dbline 125
;             PORTC |= BIT(led);
	ldi R16,1
	mov R17,R20
	xcall lsl8
	in R2,0x8
	or R2,R16
	out 0x8,R2
	xjmp L17
L20:
	.dbline 127
;          else 
;             PORTC &= ~BIT(led);
	ldi R16,1
	mov R17,R20
	xcall lsl8
	mov R2,R16
	com R2
	in R3,0x8
	and R3,R2
	out 0x8,R3
	.dbline 128
;       }
	xjmp L17
L16:
	.dbline 129
;       else if (led < 8)
	cpi R20,8
	brsh L22
X6:
	.dbline 130
;       {
	.dbline 131
;          if (dir)
	tst R12
	breq L24
X7:
	.dbline 132
;             DDRE |= BIT(led);
	ldi R16,1
	mov R17,R20
	xcall lsl8
	in R2,0xd
	or R2,R16
	out 0xd,R2
	xjmp L25
L24:
	.dbline 134
;          else 
;             DDRE &= ~BIT(led);
	ldi R16,1
	mov R17,R20
	xcall lsl8
	mov R2,R16
	com R2
	in R3,0xd
	and R3,R2
	out 0xd,R3
L25:
	.dbline 135
;          if (val)
	tst R10
	breq L26
X8:
	.dbline 136
;             PORTE |= BIT(led);
	ldi R16,1
	mov R17,R20
	xcall lsl8
	in R2,0xe
	or R2,R16
	out 0xe,R2
	xjmp L27
L26:
	.dbline 138
;          else 
;             PORTE &= ~BIT(led);
	ldi R16,1
	mov R17,R20
	xcall lsl8
	mov R2,R16
	com R2
	in R3,0xe
	and R3,R2
	out 0xe,R3
L27:
	.dbline 139
;       }
L22:
L17:
	.dbline 140
;    }
L14:
	.dbline -2
L12:
	.dbline 0 ; func end
	xjmp pop_xgsetF03C
	.dbsym r val 10 c
	.dbsym r dir 12 c
	.dbsym r led 20 c
	.dbsym r argv 22 ppc
	.dbsym r argc 20 I
	.dbend
	.dbfunc e getSetDelay _getSetDelay fV
;           argv -> R12,R13
;           argc -> R10,R11
	.even
_getSetDelay::
	xcall push_xgset003C
	movw R12,R18
	movw R10,R16
	.dbline -1
	.dbline 145
; }
; 
; /** set the Data Safe SET delay */
; void getSetDelay(int argc, char* argv[])
; {
	.dbline 146
;    flagUnusedArguments(argc, argv);
	movw R18,R12
	movw R16,R10
	xcall _flagUnusedArguments
	.dbline 147
;    cprintf("Data Safe delay is %d.\n", getDataSafeSetDelay());
	xcall _getDataSafeSetDelay
	movw R18,R16
	ldi R16,<L29
	ldi R17,>L29
	xcall _cprintf
	.dbline -2
L28:
	.dbline 0 ; func end
	xjmp pop_xgset003C
	.dbsym r argv 12 ppc
	.dbsym r argc 10 I
	.dbend
	.dbfunc e setDelay _setDelay fV
;        delay_i -> R10,R11
;           argv -> R20,R21
;           argc -> R22,R23
	.even
_setDelay::
	xcall push_xgsetF00C
	movw R20,R18
	movw R22,R16
	.dbline -1
	.dbline 152
; }
; 
; /** set the Data Safe SET delay */
; void setDelay(int argc, char* argv[])
; {
	.dbline 153
;    if (argc < 1)
	cpi R22,1
	ldi R30,0
	cpc R23,R30
	brge L31
X9:
	.dbline 154
;    {
	.dbline 155
;       cprintf("usage:  sdly val\n");
	ldi R16,<L33
	ldi R17,>L33
	xcall _cprintf
	.dbline 156
;    }
	xjmp L32
L31:
	.dbline 158
;    else
;    {
	.dbline 159
;       int delay_i = atoi(argv[1]);
	movw R30,R20
	ldd R16,z+2
	ldd R17,z+3
	xcall _atoi
	movw R10,R16
	.dbline 161
;       
;       if (-1 <= delay_i && 2000 >= delay_i)
	ldi R24,-1
	ldi R25,-1
	cp R16,R24
	cpc R17,R25
	brlt L34
X10:
	ldi R24,2000
	ldi R25,7
	cp R24,R16
	cpc R25,R17
	brlt L34
X11:
	.dbline 162
;       {
	.dbline 163
;          setDataSafeSetDelay(delay_i);
	xcall _setDataSafeSetDelay
	.dbline 164
;          reportParamValue(OID_DATASAFE_SET_DELAY);
	ldi R16,65286
	ldi R17,255
	xcall _reportParamValue
	.dbline 165
;          cprintf("Data Safe delay is set to %d.\n", delay_i);
	movw R18,R10
	ldi R16,<L36
	ldi R17,>L36
	xcall _cprintf
	.dbline 166
;       }
	xjmp L35
L34:
	.dbline 168
;       else
;          cprintf("Data Safe delay %d is out-of-range.\n", delay_i);
	movw R18,R10
	ldi R16,<L37
	ldi R17,>L37
	xcall _cprintf
L35:
	.dbline 169
;    }
L32:
	.dbline -2
L30:
	.dbline 0 ; func end
	xjmp pop_xgsetF00C
	.dbsym r delay_i 10 I
	.dbsym r argv 20 ppc
	.dbsym r argc 22 I
	.dbend
	.area lit(rom, con, rel)
L37:
	.byte 'D,'a,'t,'a,32,'S,'a,'f,'e,32,'d,'e,'l,'a,'y,32
	.byte 37,'d,32,'i,'s,32,'o,'u,'t,45,'o,'f,45,'r,'a,'n
	.byte 'g,'e,46,10,0
L36:
	.byte 'D,'a,'t,'a,32,'S,'a,'f,'e,32,'d,'e,'l,'a,'y,32
	.byte 'i,'s,32,'s,'e,'t,32,'t,'o,32,37,'d,46,10,0
L33:
	.byte 'u,'s,'a,'g,'e,58,32,32,'s,'d,'l,'y,32,'v,'a,'l
	.byte 10,0
L29:
	.byte 'D,'a,'t,'a,32,'S,'a,'f,'e,32,'d,'e,'l,'a,'y,32
	.byte 'i,'s,32,37,'d,46,10,0
L15:
	.byte 'u,'s,'a,'g,'e,58,32,32,'l,'e,'d,32,'l,'e,'d,32
	.byte 'd,'i,'r,32,'v,'a,'l,10,0
L10:
	.byte 'w,'r,'o,'t,'e,32,'t,'o,32,'d,'i,'s,'p,'l,'a,'y
	.byte 32,91,37,'s,93,10,0
L9:
	.byte 'u,'s,'a,'g,'e,58,32,32,'t,'e,'x,'t,32,'s,'t,'r
	.byte 'i,'n,'g,10,0
L5:
	.byte 's,'e,'t,32,'s,'h,'i,'f,'t,32,'r,'e,'g,'i,'s,'t
	.byte 'e,'r,32,'b,'i,'t,32,37,'d,10,0
L4:
	.byte 'u,'s,'a,'g,'e,58,32,32,'s,50,'p,32,'v,'a,'l,'u
	.byte 'e,10,0
; }
; 
