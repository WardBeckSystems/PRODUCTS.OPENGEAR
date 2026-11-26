	.module vsync.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\vsync.c
	.area vector(rom, abs)
	.org 4
	jmp _vsync1_isr
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\vsync.c
	.area vector(rom, abs)
	.org 8
	jmp _vsync2_isr
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\vsync.c
	.area lit(rom, con, rel)
_greenLed::
	.byte 1,4
	.dbsym e greenLed _greenLed A[2:2]kc
_redLed::
	.byte 2,8
	.dbsym e redLed _redLed A[2:2]kc
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\vsync.c
_refName::
	.blkw 1
	.area idata
	.word L2
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\vsync.c
	.blkw 1
	.area idata
	.word L3
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\vsync.c
	.blkw 1
	.area idata
	.word L4
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\vsync.c
	.dbsym e refName _refName A[6:3]pkc
_vtick:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\vsync.c
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\vsync.c
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\vsync.c
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\vsync.c
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\vsync.c
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\vsync.c
	.dbstruct 0 3 .5
	.dbfield 0 time c
	.dbfield 1 type c
	.dbfield 2 count c
	.dbend
	.dbsym s vtick _vtick A[6:2]S[.5]
_scount1:
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\vsync.c
	.dbsym s scount1 _scount1 i
_scount2:
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\vsync.c
	.dbsym s scount2 _scount2 i
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\vsync.c
	.dbfunc s updateVtick _updateVtick fV
;          delta -> R22
;           tick -> R20,R21
;          index -> R18
;            now -> R16
	.even
_updateVtick:
	xcall push_xgsetF000
	.dbline -1
	.dbline 121
; // Filename: vsync.c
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
; //      Functions to track vertical interrupt on INT0 and INT1.
; 
; 
; #include <ioCAN128v.h>
; #include <macros.h>
; #include <stdio.h>
; 
; #include "common/types.h"
; #include "common/checkarg.h"
; #include "common/clock.h"
; #include "vsync.h"
; 
; #pragma interrupt_handler vsync1_isr:iv_INT0
; #pragma interrupt_handler vsync2_isr:iv_INT1
; 
; #define NTSC_MIN     15
; #define NTSC_MAX     18
; 
; #define PAL_MIN      19
; #define PAL_MAX      21
; 
; #define SYNC_TIMEOUT 30
; 
; #define MIN_COUNT     5
; #define MAX_COUNT   255
; 
; #define REF_PORT    PORTC
; #define REF_DIR     DDRC
; 
; // assert LOW to turn on
; #define LED_ON(val)  (REF_PORT &= ~(val))
; #define LED_OFF(val) (REF_PORT |=  (val))
; 
; // green LEDs on PC0 and PC2
; const unsigned char greenLed[] =
; {
;    BIT(PC0),
;    BIT(PC2)
; };
; 
; // red LEDs on PC1 and PC2
; const unsigned char redLed[] =
; {
;    BIT(PC1),
;    BIT(PC3)
; };
; 
; const char* refName[] =
; {
;    "none",
;    "NTSC",
;    "PAL"
; };
; 
; // this keeps track of sync info for one channel
; typedef struct
; {
;    unsigned char time;   // time of last vertical sync
;    unsigned char type;   // reference type (NTSC/PAL)
;    unsigned char count;  // number of intervals
; } TickInfo;
; 
; // this keeps track of sync info for both channel
; static TickInfo vtick[2] =
; {
;    { 0, 0, 0 },
;    { 0, 0, 0 }
; };
; 
; static unsigned int scount1 = 0, scount2 = 0;
; 
; /**
;  *  Update the vertical sync info for the cpecific index.
;  *  This just looks at the elapsed time since the last sync.
;  *  If it agrees with the delta for the current signal type,
;  *  it increments the sync counter.  Otherwise, it clears
;  *  the signal type.
;  */
; static void updateVtick(unsigned char now, unsigned char index)
; {
	.dbline 123
;    // pointer to the sync info
;    TickInfo *tick = &vtick[index];
	ldi R24,3
	mul R24,R18
	movw R20,R0
	ldi R24,<_vtick
	ldi R25,>_vtick
	add R20,R24
	adc R21,R25
	.dbline 126
;    
;    // milliseconds sinc last sync
;    unsigned char delta = now - tick->time;
	movw R30,R20
	ldd R2,z+0
	mov R22,R16
	sub R22,R2
	.dbline 129
;    
;    // save the current time for next pass
;    tick->time = now;
	std z+0,R16
	.dbline 132
;    
;    // check for NTSC
;    if (delta <= NTSC_MAX && delta >= NTSC_MIN)
	ldi R24,18
	cp R24,R22
	brlo L7
X0:
	cpi R22,15
	brlo L7
X1:
	.dbline 133
;    {
	.dbline 134
;       if (tick->type != REF_TYPE_NTSC)
	ldd R24,z+1
	cpi R24,1
	breq L9
X2:
	.dbline 135
;       {
	.dbline 136
;          tick->count = 0;
	clr R2
	std z+2,R2
	.dbline 137
;       }
L9:
	.dbline 138
;       tick->type = REF_TYPE_NTSC;
	ldi R24,1
	movw R30,R20
	std z+1,R24
	.dbline 139
;       if (tick->count < MAX_COUNT)
	ldd R24,z+2
	cpi R24,255
	brlo X8
	xjmp L8
X8:
X3:
	.dbline 140
;          tick->count++;
	movw R24,R30
	adiw R24,2
	movw R30,R24
	ldd R24,z+0
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 141
;    }
	xjmp L8
L7:
	.dbline 144
; 
;    // check for PAL
;    else if (delta <= PAL_MAX && delta >= PAL_MIN)
	ldi R24,21
	cp R24,R22
	brlo L13
X4:
	cpi R22,19
	brlo L13
X5:
	.dbline 145
;    {
	.dbline 146
;       if (tick->type != REF_TYPE_PAL)
	movw R30,R20
	ldd R24,z+1
	cpi R24,2
	breq L15
X6:
	.dbline 147
;       {
	.dbline 148
;          tick->count = 0;
	clr R2
	std z+2,R2
	.dbline 149
;       }
L15:
	.dbline 150
;       tick->type = REF_TYPE_PAL;
	ldi R24,2
	movw R30,R20
	std z+1,R24
	.dbline 151
;       if (tick->count < MAX_COUNT)
	ldd R24,z+2
	cpi R24,255
	brsh L14
X7:
	.dbline 152
;          tick->count++;
	movw R24,R30
	adiw R24,2
	movw R30,R24
	ldd R24,z+0
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 153
;    }
	xjmp L14
L13:
	.dbline 157
;    
;    // otherwise we have no sync
;    else
;    {
	.dbline 158
;       tick->type = 0;
	clr R2
	movw R30,R20
	std z+1,R2
	.dbline 159
;    }
L14:
L8:
	.dbline -2
L6:
	.dbline 0 ; func end
	xjmp pop_xgsetF000
	.dbsym r delta 22 c
	.dbsym r tick 20 pS[.5]
	.dbsym r index 18 c
	.dbsym r now 16 c
	.dbend
	.dbfunc e vsync1_isr _vsync1_isr fV
;            now -> R10
	.even
_vsync1_isr::
	st -y,R0
	st -y,R1
	st -y,R2
	st -y,R3
	st -y,R4
	st -y,R5
	st -y,R6
	st -y,R7
	st -y,R8
	st -y,R9
	st -y,R10
	st -y,R16
	st -y,R17
	st -y,R18
	st -y,R19
	st -y,R24
	st -y,R25
	st -y,R26
	st -y,R27
	st -y,R30
	st -y,R31
	in R0,0x3f
	st -y,R0
	st -y,R10
	.dbline -1
	.dbline 166
; }
; 
; /**
;  *  Vsync 1 interrupt service routine.
;  */
; void vsync1_isr(void)
; {
	.dbline 168
;    // get the time from the clock
;    unsigned char now = getTickCount();
	xcall _getTickCount
	mov R10,R16
	.dbline 169
;    scount1++;
	lds R24,_scount1
	lds R25,_scount1+1
	adiw R24,1
	sts _scount1+1,R25
	sts _scount1,R24
	.dbline 170
;    updateVtick(now, 0);
	clr R18
	xcall _updateVtick
	.dbline -2
L19:
	.dbline 0 ; func end
	ld R10,y+
	ld R0,y+
	out 0x3f,R0
	ld R31,y+
	ld R30,y+
	ld R27,y+
	ld R26,y+
	ld R25,y+
	ld R24,y+
	ld R19,y+
	ld R18,y+
	ld R17,y+
	ld R16,y+
	ld R10,y+
	ld R9,y+
	ld R8,y+
	ld R7,y+
	ld R6,y+
	ld R5,y+
	ld R4,y+
	ld R3,y+
	ld R2,y+
	ld R1,y+
	ld R0,y+
	reti
	.dbsym r now 10 c
	.dbend
	.dbfunc e vsync2_isr _vsync2_isr fV
;            now -> R10
	.even
_vsync2_isr::
	st -y,R0
	st -y,R1
	st -y,R2
	st -y,R3
	st -y,R4
	st -y,R5
	st -y,R6
	st -y,R7
	st -y,R8
	st -y,R9
	st -y,R10
	st -y,R16
	st -y,R17
	st -y,R18
	st -y,R19
	st -y,R24
	st -y,R25
	st -y,R26
	st -y,R27
	st -y,R30
	st -y,R31
	in R0,0x3f
	st -y,R0
	st -y,R10
	.dbline -1
	.dbline 177
; }
; 
; /**
;  *  Vsync 2 interrupt service routine.
;  */
; void vsync2_isr(void)
; {
	.dbline 179
;    // get the time from the clock
;    unsigned char now = getTickCount();
	xcall _getTickCount
	mov R10,R16
	.dbline 180
;    scount2++;
	lds R24,_scount2
	lds R25,_scount2+1
	adiw R24,1
	sts _scount2+1,R25
	sts _scount2,R24
	.dbline 181
;    updateVtick(now, 1);
	ldi R18,1
	xcall _updateVtick
	.dbline -2
L20:
	.dbline 0 ; func end
	ld R10,y+
	ld R0,y+
	out 0x3f,R0
	ld R31,y+
	ld R30,y+
	ld R27,y+
	ld R26,y+
	ld R25,y+
	ld R24,y+
	ld R19,y+
	ld R18,y+
	ld R17,y+
	ld R16,y+
	ld R10,y+
	ld R9,y+
	ld R8,y+
	ld R7,y+
	ld R6,y+
	ld R5,y+
	ld R4,y+
	ld R3,y+
	ld R2,y+
	ld R1,y+
	ld R0,y+
	reti
	.dbsym r now 10 c
	.dbend
	.dbfunc e syncInit _syncInit fV
;             id -> R10
	.even
_syncInit::
	st -y,R10
	mov R10,R16
	.dbline -1
	.dbline 188
; }
; 
; /**
;  *  initialize the sync detector (ignore id)
;  */
; void syncInit(uint8 id)
; {
	.dbline 189
;    flagUnusedArgument(id);
	mov R16,R10
	clr R17
	xcall _flagUnusedArgument
	.dbline 192
;    
;    // turn off all external interrupts
;    EIMSK = 0;
	clr R2
	out 0x1d,R2
	.dbline 193
;    EICRA = 0;
	sts 105,R2
	.dbline 196
;    
;    // set up INT0 to interrupt on the rising edge
;    EICRA |= BIT(ISC01) | BIT(ISC00);
	lds R24,105
	ori R24,3
	sts 105,R24
	.dbline 199
;    
;    // set up INT1 to interrupt on the rising edge
;    EICRA |= BIT(ISC11) | BIT(ISC10);
	lds R24,105
	ori R24,12
	sts 105,R24
	.dbline 202
;    
;    // enable the interrupts
;    EIMSK |= BIT(INT0) | BIT(INT1);
	in R24,0x1d
	ori R24,3
	out 0x1d,R24
	.dbline 205
;    
;    // output high on port D to turn off
;    LED_OFF(greenLed[0] | redLed[0]);
	ldi R30,<_redLed
	ldi R31,>_redLed
	elpm R2,Z
	ldi R30,<_greenLed
	ldi R31,>_greenLed
	elpm R3,Z
	or R3,R2
	in R2,0x8
	or R2,R3
	out 0x8,R2
	.dbline 206
;    LED_OFF(greenLed[1] | redLed[1]);
	ldi R30,<_redLed+1
	ldi R31,>_redLed+1
	elpm R2,Z
	ldi R30,<_greenLed+1
	ldi R31,>_greenLed+1
	elpm R3,Z
	or R3,R2
	in R2,0x8
	or R2,R3
	out 0x8,R2
	.dbline 207
;    REF_DIR  |= greenLed[0] | redLed[0];
	ldi R30,<_redLed
	ldi R31,>_redLed
	elpm R2,Z
	ldi R30,<_greenLed
	ldi R31,>_greenLed
	elpm R3,Z
	or R3,R2
	in R2,0x7
	or R2,R3
	out 0x7,R2
	.dbline 208
;    REF_DIR  |= greenLed[1] | redLed[1];
	ldi R30,<_redLed+1
	ldi R31,>_redLed+1
	elpm R2,Z
	ldi R30,<_greenLed+1
	ldi R31,>_greenLed+1
	elpm R3,Z
	or R3,R2
	in R2,0x7
	or R2,R3
	out 0x7,R2
	.dbline -2
L21:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r id 10 c
	.dbend
	.dbfunc s syncTestChannel _syncTestChannel fV
;          delta -> R12
;            now -> R12
;       tickType -> R20
;           tick -> R22,R23
;          index -> R10
	.even
_syncTestChannel:
	xcall push_xgsetF03C
	mov R10,R16
	.dbline -1
	.dbline 215
; }
; 
; /**
;  *  check the sync for the specified channel
;  */
; static void syncTestChannel(unsigned char index)
; {
	.dbline 217
;    // pointer to the sync info
;    TickInfo *tick = &vtick[index];
	ldi R24,3
	mul R24,R10
	movw R22,R0
	ldi R24,<_vtick
	ldi R25,>_vtick
	add R22,R24
	adc R23,R25
	.dbline 220
;    
;    // get the current time
;    unsigned char now = getTickCount();
	xcall _getTickCount
	mov R12,R16
	.dbline 223
;    
;    // milliseconds sinc last sync
;    unsigned char delta = now - tick->time;
	movw R30,R22
	ldd R2,z+0
	sub R12,R2
	.dbline 226
;    
;    // temporary variable for tick type
;    unsigned char tickType = tick->type;
	ldd R20,z+1
	.dbline 229
; 
;    // time out if it is too long since last sync
;    if (delta > SYNC_TIMEOUT)
	ldi R24,30
	cp R24,R12
	brsh L27
X9:
	.dbline 230
;    {
	.dbline 231
;       tick->type = 0;
	clr R2
	std z+1,R2
	.dbline 232
;       tickType = 0;
	clr R20
	.dbline 233
;    }
L27:
	.dbline 236
;       
;    // do not consider locked until we reach minimum count
;    if (tick->count < MIN_COUNT)
	movw R30,R22
	ldd R24,z+2
	cpi R24,5
	brsh L29
X10:
	.dbline 237
;       tickType = REF_TYPE_NONE;
	clr R20
L29:
	.dbline 240
;       
;    // use GREEN for NTSC
;    if (tickType == REF_TYPE_NTSC)
	cpi R20,1
	brne L31
X11:
	.dbline 241
;    {
	.dbline 242
;       LED_ON(greenLed[index]);
	ldi R24,<_greenLed
	ldi R25,>_greenLed
	mov R30,R10
	clr R31
	add R30,R24
	adc R31,R25
	elpm R2,Z
	com R2
	in R3,0x8
	and R3,R2
	out 0x8,R3
	.dbline 243
;       LED_OFF(redLed[index]);
	ldi R24,<_redLed
	ldi R25,>_redLed
	mov R30,R10
	clr R31
	add R30,R24
	adc R31,R25
	elpm R2,Z
	in R3,0x8
	or R3,R2
	out 0x8,R3
	.dbline 244
;    }
	xjmp L32
L31:
	.dbline 247
;    
;    // use YELLOW for PAL
;    else if (tickType == REF_TYPE_PAL)
	cpi R20,2
	brne L33
X12:
	.dbline 248
;    {
	.dbline 249
;       LED_ON(greenLed[index]);
	ldi R24,<_greenLed
	ldi R25,>_greenLed
	mov R30,R10
	clr R31
	add R30,R24
	adc R31,R25
	elpm R2,Z
	com R2
	in R3,0x8
	and R3,R2
	out 0x8,R3
	.dbline 250
;       LED_ON(redLed[index]);
	ldi R24,<_redLed
	ldi R25,>_redLed
	mov R30,R10
	clr R31
	add R30,R24
	adc R31,R25
	elpm R2,Z
	com R2
	in R3,0x8
	and R3,R2
	out 0x8,R3
	.dbline 251
;    }
	xjmp L34
L33:
	.dbline 255
;    
;    // use OFF for no reference
;    else
;    {
	.dbline 256
;       LED_OFF(greenLed[index]);
	ldi R24,<_greenLed
	ldi R25,>_greenLed
	mov R30,R10
	clr R31
	add R30,R24
	adc R31,R25
	elpm R2,Z
	in R3,0x8
	or R3,R2
	out 0x8,R3
	.dbline 257
;       LED_OFF(redLed[index]);
	ldi R24,<_redLed
	ldi R25,>_redLed
	mov R30,R10
	clr R31
	add R30,R24
	adc R31,R25
	elpm R2,Z
	in R3,0x8
	or R3,R2
	out 0x8,R3
	.dbline 258
;    }
L34:
L32:
	.dbline -2
L26:
	.dbline 0 ; func end
	xjmp pop_xgsetF03C
	.dbsym r delta 12 c
	.dbsym r now 12 c
	.dbsym r tickType 20 c
	.dbsym r tick 22 pS[.5]
	.dbsym r index 10 c
	.dbend
	.dbfunc e syncTest _syncTest fV
	.even
_syncTest::
	.dbline -1
	.dbline 265
; } 
; 
; /**
;  *  check the sync for both references
;  */
; void syncTest(void)
; {
	.dbline 266
;    syncTestChannel(0);
	clr R16
	xcall _syncTestChannel
	.dbline 267
;    syncTestChannel(1);
	ldi R16,1
	xcall _syncTestChannel
	.dbline -2
L35:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc s getRefName _getRefName fpkc
;        refType -> R10
;          index -> R16
	.even
_getRefName:
	st -y,R10
	.dbline -1
	.dbline 274
; }
; 
; /**
;  *  Print the sync status to the debug console.
;  */
; static const char* getRefName(unsigned char index)
; {
	.dbline 275
;    unsigned char refType = vtick[index].type;
	ldi R24,3
	mul R24,R16
	movw R30,R0
	ldi R24,<_vtick+1
	ldi R25,>_vtick+1
	add R30,R24
	adc R31,R25
	ldd R10,z+0
	.dbline 276
;    if (refType > REF_TYPE_PAL)
	ldi R24,2
	cp R24,R10
	brsh L38
X13:
	.dbline 277
;       refType = REF_TYPE_NONE;
	clr R10
L38:
	.dbline 278
;    return refName[refType];
	ldi R24,<_refName
	ldi R25,>_refName
	mov R30,R10
	clr R31
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	ldd R16,z+0
	ldd R17,z+1
	.dbline -2
L36:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r refType 10 c
	.dbsym r index 16 c
	.dbend
	.dbfunc e getRef1Type _getRef1Type fI
	.even
_getRef1Type::
	.dbline -1
	.dbline 285
; }
; 
; /**
;  * return the reference type for reference 1.
;  */
; int getRef1Type(void)
; {
	.dbline 286
;    return vtick[0].type;
	lds R16,_vtick+1
	clr R17
	.dbline -2
L40:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getRef2Type _getRef2Type fI
	.even
_getRef2Type::
	.dbline -1
	.dbline 291
; }
; 
; /** return the reference type for reference 2. */
; int getRef2Type(void)
; {
	.dbline 292
;    return vtick[1].type;
	lds R16,_vtick+3+1
	clr R17
	.dbline -2
L42:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e printSyncReport _printSyncReport fV
	.even
_printSyncReport::
	sbiw R28,2
	.dbline -1
	.dbline 299
; }
; 
; /**
;  *  Print the sync status to the debug console.
;  */
; void printSyncReport(void)
; {
	.dbline 300
;    cprintf("Ref1: %S  Ref2: %S\n", getRefName(0), getRefName(1));
	clr R16
	xcall _getRefName
	movw R2,R16
	ldi R16,1
	push R2
	push R3
	xcall _getRefName
	pop R3
	pop R2
	std y+1,R17
	std y+0,R16
	movw R18,R2
	ldi R16,<L46
	ldi R17,>L46
	xcall _cprintf
	.dbline -2
L45:
	.dbline 0 ; func end
	adiw R28,2
	ret
	.dbend
	.area lit(rom, con, rel)
L46:
	.byte 'R,'e,'f,49,58,32,37,'S,32,32,'R,'e,'f,50,58,32
	.byte 37,'S,10,0
L4:
	.byte 'P,'A,'L,0
L3:
	.byte 'N,'T,'S,'C,0
L2:
	.byte 'n,'o,'n,'e,0
; }
