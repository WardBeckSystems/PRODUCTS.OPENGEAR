	.module ztcOgpMsgHandler.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztcOgpMsgHandler.c
	.dbfunc e rxParamReport _rxParamReport fV
;           size -> R10
;            oid -> R12,R13
;      doorState -> R20,R21
;           data -> R22,R23
;            len -> y+10
;            msg -> y+8
;           dest -> R20
;         source -> R10
	.even
_rxParamReport::
	xcall push_xgsetF03C
	mov R20,R18
	mov R10,R16
	ldd R22,y+12
	ldd R23,y+13
	.dbline -1
	.dbline 61
; // Filename: ztcOgpMsgHandler.c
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
; //      Handles OGP__PARAM_REPORT
; 
; 
; #include <stdio.h>
; #include <string.h>
; 
; #include "common/binio.h"
; #include "common/checkarg.h"
; #include "common/ogpdef.h"
; #include "params/oids.h"
; #include "framework/cansetup.h"
; #include "testparams.h"
; 
; 
; /**
;  *  handle the OGP_REPORT_PARAM message
;  */
; void rxParamReport(uint8 source, uint8 dest, uint8 msg,
;                    unsigned int len, unsigned char *data)
; {
	.dbline 62
;    flagUnusedArgument(source);
	mov R16,R10
	clr R17
	xcall _flagUnusedArgument
	.dbline 63
;    flagUnusedArgument(msg);
	ldd R16,y+8
	clr R17
	xcall _flagUnusedArgument
	.dbline 65
;    
;    if (dest == OGP_ADDR_BCAST && len >= 5)
	cpi R20,63
	breq X7
	xjmp L2
X7:
X0:
	ldd R24,y+10
	ldd R25,y+11
	cpi R24,5
	ldi R30,0
	cpc R25,R30
	brsh X8
	xjmp L2
X8:
X1:
	.dbline 66
;    {
	.dbline 67
;       uint16 oid = readUint(&data[1]);
	movw R16,R22
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _readUint
	movw R12,R16
	.dbline 68
;       uint8 size = data[3];
	movw R30,R22
	ldd R10,z+3
	.dbline 69
; 	  uint16 doorState = 0;  
	clr R20
	clr R21
	.dbline 71
;       
;       if (oid == OID_FAN_DOOR_STATE)
	cpi R16,9
	ldi R26,7
	cpc R17,R26
	brne L4
X2:
	.dbline 72
;       {	     
	.dbline 73
; 	     if (size == sizeof(uint8))
	mov R24,R10
	cpi R24,1
	brne L6
X3:
	.dbline 74
; 		 {
	.dbline 75
; 		    doorState = data[4];
	ldd R20,z+4
	clr R21
	.dbline 76
; 		 }
	xjmp L7
L6:
	.dbline 77
; 		 else if (size == sizeof(uint16))
	mov R24,R10
	cpi R24,2
	brne L8
X4:
	.dbline 78
; 		 {
	.dbline 79
; 		    doorState = readUint(&data[4]);		 
	movw R16,R22
	subi R16,252  ; offset = 4
	sbci R17,255
	xcall _readUint
	movw R20,R16
	.dbline 80
; 		 }
L8:
L7:
	.dbline 81
; 		 if (doorState != 0)
	cpi R20,0
	cpc R20,R21
	breq L10
X5:
	.dbline 82
; 		 {
	.dbline 83
;    			setFanDoorState (doorState);
	movw R16,R20
	xcall _setFanDoorState
	.dbline 84
; 			if (doorState == 2)
	cpi R20,2
	ldi R30,0
	cpc R21,R30
	brne L12
X6:
	.dbline 85
; 			{
	.dbline 86
; 		       cprintf ("Rx Door state: Open\n");
	ldi R16,<L14
	ldi R17,>L14
	xcall _cprintf
	.dbline 87
; 			}
	xjmp L13
L12:
	.dbline 89
; 			else
; 			{ 
	.dbline 90
; 		       cprintf ("Rx Door state: Closed\n");
	ldi R16,<L15
	ldi R17,>L15
	xcall _cprintf
	.dbline 91
; 			}
L13:
	.dbline 92
; 		 }
L10:
	.dbline 93
;       }
L4:
	.dbline 94
;    }  
L2:
	.dbline -2
L1:
	.dbline 0 ; func end
	xjmp pop_xgsetF03C
	.dbsym r size 10 c
	.dbsym r oid 12 i
	.dbsym r doorState 20 i
	.dbsym r data 22 pc
	.dbsym l len 10 i
	.dbsym l msg 8 c
	.dbsym r dest 20 c
	.dbsym r source 10 c
	.dbend
	.area lit(rom, con, rel)
_mon_lengths:
	.byte 31,28
	.byte 31,30
	.byte 31,30
	.byte 31,31
	.byte 30,31
	.byte 30,31
	.byte 31,29
	.byte 31,30
	.byte 31,30
	.byte 31,31
	.byte 30,31
	.byte 30,31
	.dbsym s mon_lengths _mon_lengths A[24:2:12]kc
_year_lengths:
	.word 365
	.word 366
	.dbsym s year_lengths _year_lengths A[4:2]ki
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztcOgpMsgHandler.c
	.dbfunc s printLongSecs _printLongSecs fV
;            sec -> y+22
;            min -> y+21
;           hour -> y+20
;            day -> R14
;            rem -> y+16
;            mon -> R12
;              y -> R10,R11
;           days -> y+12
;          yleap -> R14,R15
;      millisecs -> y+37
;       longsecs -> y+33
	.even
_printLongSecs:
	xcall push_arg4
	xcall push_xgsetF0FC
	sbiw R28,23
	.dbline -1
	.dbline 125
; }
; 
; #define SECSPERMIN	60L
; #define MINSPERHOUR	60L
; #define HOURSPERDAY	24L
; #define SECSPERHOUR	(SECSPERMIN * MINSPERHOUR)
; #define SECSPERDAY	(SECSPERHOUR * HOURSPERDAY)
; #define DAYSPERWEEK	7
; #define MONSPERYEAR	12
; 
; #define YEAR_BASE	1900
; #define EPOCH_YEAR      1970
; #define EPOCH_WDAY      4
; #define EPOCH_YEARS_SINCE_LEAP 2
; #define EPOCH_YEARS_SINCE_CENTURY 70
; #define EPOCH_YEARS_SINCE_LEAP_CENTURY 370
; 
; #define isleap(y) ((((y) % 4) == 0 && ((y) % 100) != 0) || ((y) % 400) == 0)
; 
; static const uint8 mon_lengths[2][MONSPERYEAR] = {
;   {31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31},
;   {31, 29, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31}
; } ;
; 
; static const uint16 year_lengths[2] = {
;   365,
;   366
; };
; 
; static void printLongSecs (uint32 longsecs, uint16 millisecs)
; {
	.dbline 130
;    uint32 days, rem;
;    uint16 y, yleap;
;    uint8 mon, day, hour, min, sec;
;    
;    days = longsecs / SECSPERDAY;
	ldi R20,128
	ldi R21,81
	ldi R22,1
	ldi R23,0
	ldd R16,y+33
	ldd R17,y+34
	ldd R18,y+35
	ldd R19,y+36
	st -y,R23
	st -y,R22
	st -y,R21
	st -y,R20
	xcall div32u
	std y+12,R16
	std y+13,R17
	std y+14,R18
	std y+15,R19
	.dbline 131
;    rem  = longsecs % SECSPERDAY;
	ldi R20,128
	ldi R21,81
	ldi R22,1
	ldi R23,0
	ldd R16,y+33
	ldd R17,y+34
	ldd R18,y+35
	ldd R19,y+36
	st -y,R23
	st -y,R22
	st -y,R21
	st -y,R20
	xcall mod32u
	std y+16,R16
	std y+17,R17
	std y+18,R18
	std y+19,R19
	.dbline 133
;    
;    hour = (uint8)(rem / SECSPERHOUR);
	ldi R20,16
	ldi R21,14
	ldi R22,0
	ldi R23,0
	ldd R16,y+16
	ldd R17,y+17
	ldd R18,y+18
	ldd R19,y+19
	st -y,R23
	st -y,R22
	st -y,R21
	st -y,R20
	xcall div32u
	std y+20,R16
	.dbline 134
;    rem  %= SECSPERHOUR;
	ldi R20,16
	ldi R21,14
	ldi R22,0
	ldi R23,0
	ldd R16,y+16
	ldd R17,y+17
	ldd R18,y+18
	ldd R19,y+19
	st -y,R23
	st -y,R22
	st -y,R21
	st -y,R20
	xcall mod32u
	std y+16,R16
	std y+17,R17
	std y+18,R18
	std y+19,R19
	.dbline 135
;    min = (uint8)(rem / SECSPERMIN);
	ldi R20,60
	ldi R21,0
	ldi R22,0
	ldi R23,0
	ldd R16,y+16
	ldd R17,y+17
	ldd R18,y+18
	ldd R19,y+19
	st -y,R23
	st -y,R22
	st -y,R21
	st -y,R20
	xcall div32u
	std y+21,R16
	.dbline 136
;    sec = (uint8)(rem % SECSPERMIN);
	ldi R20,60
	ldi R21,0
	ldi R22,0
	ldi R23,0
	ldd R16,y+16
	ldd R17,y+17
	ldd R18,y+18
	ldd R19,y+19
	st -y,R23
	st -y,R22
	st -y,R21
	st -y,R20
	xcall mod32u
	std y+22,R16
	.dbline 138
;    
;    y = EPOCH_YEAR;
	ldi R24,1970
	ldi R25,7
	movw R10,R24
	.dbline 139
;    {
	.dbline 140
;       for (;;)
L17:
	.dbline 141
; 	  {
	.dbline 142
; 	     yleap = isleap(y);
	movw R24,R10
	andi R24,3
	andi R25,0
	cpi R24,0
	cpc R24,R25
	brne L24
X9:
	ldi R18,100
	ldi R19,0
	movw R16,R10
	xcall mod16u
	cpi R16,0
	cpc R16,R17
	brne L23
X10:
L24:
	ldi R18,400
	ldi R19,1
	movw R16,R10
	xcall mod16u
	cpi R16,0
	cpc R16,R17
	brne L21
X11:
L23:
	ldi R24,1
	ldi R25,0
	movw R12,R24
	xjmp L22
L21:
	clr R12
	clr R13
L22:
	movw R14,R12
	.dbline 143
; 	     if (days < year_lengths[yleap])
	ldi R24,<_year_lengths
	ldi R25,>_year_lengths
	movw R30,R14
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	elpm R2,Z+
	elpm R3,Z
	clr R4
	clr R5
	ldd R6,y+12
	ldd R7,y+13
	ldd R8,y+14
	ldd R9,y+15
	cp R6,R2
	cpc R7,R3
	cpc R8,R4
	cpc R9,R5
	brsh L25
X12:
	.dbline 144
; 	       break;
	xjmp L19
L25:
	.dbline 145
; 	     y++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 146
; 	     days -= year_lengths[yleap];
	ldi R24,<_year_lengths
	ldi R25,>_year_lengths
	movw R30,R14
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	elpm R2,Z+
	elpm R3,Z
	clr R4
	clr R5
	ldd R6,y+12
	ldd R7,y+13
	ldd R8,y+14
	ldd R9,y+15
	sub R6,R2
	sbc R7,R3
	sbc R8,R4
	sbc R9,R5
	std y+12,R6
	std y+13,R7
	std y+14,R8
	std y+15,R9
	.dbline 147
; 	  }
	.dbline 140
	.dbline 140
	xjmp L17
L19:
	.dbline 148
;    }
	.dbline 150
;    
;    for (mon = 0; days >= mon_lengths[yleap][mon]; ++mon)
	clr R12
	xjmp L30
L27:
	.dbline 151
;      days -= mon_lengths[yleap][mon];
	ldi R16,12
	ldi R17,0
	movw R18,R14
	xcall empy16s
	movw R2,R16
	ldi R24,<_mon_lengths
	ldi R25,>_mon_lengths
	add R2,R24
	adc R3,R25
	mov R30,R12
	clr R31
	add R30,R2
	adc R31,R3
	elpm R2,Z
	clr R3
	clr R4
	clr R5
	ldd R6,y+12
	ldd R7,y+13
	ldd R8,y+14
	ldd R9,y+15
	sub R6,R2
	sbc R7,R3
	sbc R8,R4
	sbc R9,R5
	std y+12,R6
	std y+13,R7
	std y+14,R8
	std y+15,R9
L28:
	.dbline 150
	inc R12
L30:
	.dbline 150
	ldi R16,12
	ldi R17,0
	movw R18,R14
	xcall empy16s
	movw R2,R16
	ldi R24,<_mon_lengths
	ldi R25,>_mon_lengths
	add R2,R24
	adc R3,R25
	mov R30,R12
	clr R31
	add R30,R2
	adc R31,R3
	elpm R2,Z
	clr R3
	clr R4
	clr R5
	ldd R6,y+12
	ldd R7,y+13
	ldd R8,y+14
	ldd R9,y+15
	cp R6,R2
	cpc R7,R3
	cpc R8,R4
	cpc R9,R5
	brlo X14
	xjmp L27
X14:
X13:
	.dbline 152
;    mon ++;	 	 
	inc R12
	.dbline 153
;    day = days + 1;
	ldi R20,1
	ldi R21,0
	ldi R22,0
	ldi R23,0
	movw R2,R6
	movw R4,R8
	add R2,R20
	adc R3,R21
	adc R4,R22
	adc R5,R23
	mov R14,R2
	.dbline 154
;    cprintf ("OGP Time: %04u-%02u-%02u %02u:%02u:%02u.%03u\n", 
	ldd R0,y+37
	ldd R1,y+38
	std y+11,R1
	std y+10,R0
	ldd R2,y+22
	clr R3
	std y+9,R3
	std y+8,R2
	ldd R2,y+21
	clr R3
	std y+7,R3
	std y+6,R2
	ldd R2,y+20
	clr R3
	std y+5,R3
	std y+4,R2
	mov R2,R14
	clr R3
	std y+3,R3
	std y+2,R2
	mov R2,R12
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R10
	ldi R16,<L31
	ldi R17,>L31
	xcall _cprintf
	.dbline -2
L16:
	.dbline 0 ; func end
	adiw R28,23
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym l sec 22 c
	.dbsym l min 21 c
	.dbsym l hour 20 c
	.dbsym r day 14 c
	.dbsym l rem 16 l
	.dbsym r mon 12 c
	.dbsym r y 10 i
	.dbsym l days 12 l
	.dbsym r yleap 14 i
	.dbsym l millisecs 37 i
	.dbsym l longsecs 33 l
	.dbend
	.dbfunc e rxOgpTime _rxOgpTime fV
;      millisecs -> R10,R11
;       longsecs -> y+2
;           data -> R20,R21
;            len -> y+14
;            msg -> y+12
;           dest -> R22
;         source -> R10
	.even
_rxOgpTime::
	xcall push_xgsetF00C
	mov R22,R18
	mov R10,R16
	sbiw R28,6
	ldd R20,y+16
	ldd R21,y+17
	.dbline -1
	.dbline 160
;             y, mon, day, hour, min, sec, millisecs);   
; }
; 
; void rxOgpTime (uint8 source, uint8 dest, uint8 msg, uint16 len,
;                 unsigned char *data)
; {
	.dbline 161
;    flagUnusedArgument(source);
	mov R16,R10
	clr R17
	xcall _flagUnusedArgument
	.dbline 162
;    flagUnusedArgument(msg);
	ldd R16,y+12
	clr R17
	xcall _flagUnusedArgument
	.dbline 164
;    
;    if (dest == OGP_ADDR_BCAST && len == 8)
	cpi R22,63
	brne L33
X15:
	ldd R24,y+14
	ldd R25,y+15
	cpi R24,8
	ldi R30,0
	cpc R25,R30
	brne L33
X16:
	.dbline 165
;    {
	.dbline 168
;       uint32 longsecs;
; 	  uint16 millisecs;
; 	  longsecs = readUlong(&data[0]);
	movw R16,R20
	xcall _readUlong
	std y+2,R16
	std y+3,R17
	std y+4,R18
	std y+5,R19
	.dbline 169
; 	  millisecs = readUint (&data[4]);
	movw R16,R20
	subi R16,252  ; offset = 4
	sbci R17,255
	xcall _readUint
	movw R10,R16
	.dbline 170
; 	  printLongSecs(longsecs, millisecs); 
	std y+1,R11
	std y+0,R10
	ldd R16,y+2
	ldd R17,y+3
	ldd R18,y+4
	ldd R19,y+5
	xcall _printLongSecs
	.dbline 171
;    }
L33:
	.dbline -2
L32:
	.dbline 0 ; func end
	adiw R28,6
	xjmp pop_xgsetF00C
	.dbsym r millisecs 10 i
	.dbsym l longsecs 2 l
	.dbsym r data 20 pc
	.dbsym l len 14 i
	.dbsym l msg 12 c
	.dbsym r dest 22 c
	.dbsym r source 10 c
	.dbend
	.area lit(rom, con, rel)
L31:
	.byte 'O,'G,'P,32,'T,'i,'m,'e,58,32,37,48,52,'u,45,37
	.byte 48,50,'u,45,37,48,50,'u,32,37,48,50,'u,58,37,48
	.byte 50,'u,58,37,48,50,'u,46,37,48,51,'u,10,0
L15:
	.byte 'R,'x,32,'D,'o,'o,'r,32,'s,'t,'a,'t,'e,58,32,'C
	.byte 'l,'o,'s,'e,'d,10,0
L14:
	.byte 'R,'x,32,'D,'o,'o,'r,32,'s,'t,'a,'t,'e,58,32,'O
	.byte 'p,'e,'n,10,0
; }
; 
