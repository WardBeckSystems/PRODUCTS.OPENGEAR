	.module bmiotest.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\bmiotest.c
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\bmiotest.c
_lastUpdate:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\bmiotest.c
	.dbsym s lastUpdate _lastUpdate c
_lastTick:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\bmiotest.c
	.dbsym s lastTick _lastTick c
	.area lit(rom, con, rel)
_bnc10::
	.byte 1,2
	.byte 3,4
	.byte 5,6
	.byte 7,8
	.byte 9,10
	.dbsym e bnc10 _bnc10 A[10:10]kc
_bncAud::
	.byte 2,4
	.byte 6,8
	.byte 10,9
	.byte 11,12
	.byte 13,14
	.byte 15,16
	.byte 17,18
	.dbsym e bncAud _bncAud A[14:14]kc
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\bmiotest.c
L3:
	.blkb 1
	.area idata
	.byte 85
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\bmiotest.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\bmiotest.c
	.dbfunc e bmioTestAll _bmioTestAll fV
	.dbsym s pattern L3 c
;            now -> R10
;           leds -> y+0
;             ix -> R20
	.even
_bmioTestAll::
	st -y,R10
	st -y,R20
	sbiw R28,4
	.dbline -1
	.dbline 81
; // Filename: bmiotest.c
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
; //      Functions to test rear module IO on demand from the function menu.
; 
; 
; #include <stdio.h>
; 
; #include "common/types.h"
; #include "common/clock.h"
; 
; #include "bmiotest.h"
; #include "display.h"
; #include "s2p.h"
; 
; // interval for cycling through LEDs
; #define CYCLE_INTERVAL 200
; 
; // this is the last time we printed something
; static uint8 lastUpdate = 0;
; 
; // this is the last time we changed channels
; static uint8 lastTick = 0;
; 
; // this is the sequence for 10-BNC test
; // these are counting order - subtract 1 for I/O pin
; const uint8 bnc10[] =
; {
;    1, 2, 3, 4, 5, 6, 7, 8, 9, 10
; };
; 
; // this is the sequence for 6-BNC plus 4*2 audio test
; // these are counting order - subtract 1 for I/O pin
; const uint8 bncAud[] =
; {
;    2, 4, 6, 8, 10, 9, 11, 12, 13, 14, 15, 16, 17, 18
; };
; 
; /**
;  *  turn on all I/O LEDs.
;  */
; void bmioTestAll(void)
; {
	.dbline 85
;    static uint8 pattern = 0x55;  // pattern of leds to activate
;    uint8 leds[4];                // a buffer to store the pattern
;    uint8 ix;                     // loop variable
;    uint8 now = getSecond();      // current time in seconds
	xcall _getSecond
	mov R10,R16
	.dbline 87
;    
;    pattern = ~pattern;
	lds R2,L3
	com R2
	sts L3,R2
	.dbline 88
;    for (ix = 0; ix < 4; ix++)
	clr R20
	xjmp L7
L4:
	.dbline 89
;       leds[ix] = pattern;
	movw R24,R28
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,L3
	std z+0,R2
L5:
	.dbline 88
	inc R20
L7:
	.dbline 88
	cpi R20,4
	brlo L4
X0:
	.dbline 90
;    s2pWrite(leds);
	movw R16,R28
	xcall _s2pWrite
	.dbline 92
;    
;    if (now != lastUpdate)
	lds R2,_lastUpdate
	cp R10,R2
	breq L8
X1:
	.dbline 93
;    {
	.dbline 94
;       cwriteDisplay("I/O ALL ");
	ldi R16,<L10
	ldi R17,>L10
	xcall _cwriteDisplay
	.dbline 95
;       lastUpdate = now;
	sts _lastUpdate,R10
	.dbline 96
;    }
L8:
	.dbline -2
L2:
	.dbline 0 ; func end
	adiw R28,4
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r now 10 c
	.dbsym l leds 0 A[4:4]c
	.dbsym r ix 20 c
	.dbend
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\bmiotest.c
L12:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\bmiotest.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\bmiotest.c
	.dbfunc s cycleLeds _cycleLeds fV
	.dbsym s selected L12 c
;            now -> R14
;           tick -> R10
;         maxBnc -> y+8
;           bncs -> R12,R13
;        display -> R20,R21
	.even
_cycleLeds:
	xcall push_xgset30FC
	movw R12,R18
	movw R20,R16
	.dbline -1
	.dbline 105
; }
; 
; /**
;  *  Cycle through a sequence of LEDs.
;  */
; static void cycleLeds(const char* display,
;                       const uint8 *bncs,
;                       uint8 maxBnc)
; {
	.dbline 108
;    static uint8 selected = 0;    // which led to activate
; 
;    uint8 tick = getTickCount();  // time in milliseconds
	xcall _getTickCount
	mov R10,R16
	.dbline 109
;    uint8 now = getSecond();      // current time in seconds
	xcall _getSecond
	mov R14,R16
	.dbline 111
;    
;    if (now != lastUpdate)
	lds R2,_lastUpdate
	cp R16,R2
	breq L13
X2:
	.dbline 112
;    {
	.dbline 113
;       cwriteDisplay(display);
	movw R16,R20
	xcall _cwriteDisplay
	.dbline 114
;       lastUpdate = now;
	sts _lastUpdate,R14
	.dbline 115
;    }
L13:
	.dbline 117
;    
;    if (tick - lastTick >= CYCLE_INTERVAL)
	lds R2,_lastTick
	mov R24,R10
	sub R24,R2
	cpi R24,200
	brlo L15
X3:
	.dbline 118
;    {
	.dbline 119
;       selected %= maxBnc;
	lds R16,L12
	ldd R17,y+8
	xcall mod8u
	sts L12,R16
	.dbline 120
;       s2pWriteBit(bncs[selected] - 1);
	mov R30,R16
	clr R31
	add R30,R12
	adc R31,R13
	elpm R16,Z
	subi R16,1
	xcall _s2pWriteBit
	.dbline 122
; 
;       lastTick = tick;
	sts _lastTick,R10
	.dbline 123
;       selected++;
	lds R24,L12
	subi R24,255    ; addi 1
	sts L12,R24
	.dbline 124
;    }
L15:
	.dbline -2
L11:
	.dbline 0 ; func end
	xjmp pop_xgset30FC
	.dbsym r now 14 c
	.dbsym r tick 10 c
	.dbsym l maxBnc 8 c
	.dbsym r bncs 12 pkc
	.dbsym r display 20 pkc
	.dbend
	.dbfunc e bmioCycleBncs _bmioCycleBncs fV
	.even
_bmioCycleBncs::
	sbiw R28,1
	.dbline -1
	.dbline 131
; }
; 
; /**
;  *  Cycle through the 10-BNC LED outputs.
;  */
; void bmioCycleBncs(void)
; {
	.dbline 132
;    cycleLeds("I/O 10-B", bnc10, sizeof(bnc10)/sizeof(uint8));
	ldi R24,10
	std y+0,R24
	ldi R18,<_bnc10
	ldi R19,>_bnc10
	ldi R16,<L18
	ldi R17,>L18
	xcall _cycleLeds
	.dbline -2
L17:
	.dbline 0 ; func end
	adiw R28,1
	ret
	.dbend
	.dbfunc e bmioCycleBncAndAudio _bmioCycleBncAndAudio fV
	.even
_bmioCycleBncAndAudio::
	sbiw R28,1
	.dbline -1
	.dbline 139
; }
; 
; /**
;  *  Cycle through the 6-BNC + 4-Audio LED outputs.
;  */
; void bmioCycleBncAndAudio(void)
; {
	.dbline 140
;    cycleLeds("I/O 6+4 ", bncAud, sizeof(bncAud)/sizeof(uint8));
	ldi R24,14
	std y+0,R24
	ldi R18,<_bncAud
	ldi R19,>_bncAud
	ldi R16,<L20
	ldi R17,>L20
	xcall _cycleLeds
	.dbline -2
L19:
	.dbline 0 ; func end
	adiw R28,1
	ret
	.dbend
	.dbfunc e bmioAllOff _bmioAllOff fV
	.even
_bmioAllOff::
	.dbline -1
	.dbline 147
; }
; 
; /**
;  *  Turn all of the BMIO LEDs off.
;  */
; void bmioAllOff(void)
; {
	.dbline 148
;    s2pClear();
	xcall _s2pClear
	.dbline -2
L21:
	.dbline 0 ; func end
	ret
	.dbend
	.area lit(rom, con, rel)
L20:
	.byte 'I,47,'O,32,54,43,52,32,0
L18:
	.byte 'I,47,'O,32,49,48,45,'B,0
L10:
	.byte 'I,47,'O,32,'A,'L,'L,32,0
; }
; 
; 
