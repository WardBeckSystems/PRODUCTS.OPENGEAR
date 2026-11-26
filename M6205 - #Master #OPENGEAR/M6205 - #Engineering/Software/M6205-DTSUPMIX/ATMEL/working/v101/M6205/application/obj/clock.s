	.module clock.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\clock.c
	.area vector(rom, abs)
	.org 64
	jmp _timer_isr
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\clock.c
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\clock.c
_bootTime:
	.blkb 4
	.area idata
	.word 0,0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\clock.c
	.dbsym s bootTime _bootTime l
_secSinceBoot:
	.blkb 4
	.area idata
	.word 0,0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\clock.c
	.dbsym s secSinceBoot _secSinceBoot l
_subsec:
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\clock.c
	.dbsym s subsec _subsec i
_tickCount:
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\clock.c
	.dbsym s tickCount _tickCount i
_sectick:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\clock.c
	.dbsym s sectick _sectick c
_tickFunc:
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\clock.c
	.dbsym s tickFunc _tickFunc pfV
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\clock.c
	.dbfunc e clockInit _clockInit fV
	.even
_clockInit::
	.dbline -1
	.dbline 71
; // Filename: clock.c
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
; //      API for a simple system clock on the AVR.
; 
; 
; #define USE_TIMER0
; 
; #include <ioCAN128v.h>
; #include <macros.h>
; 
; #include "common/types.h"
; #include "common/clock.h"
; 
; #pragma interrupt_handler timer_isr:iv_TIMER0_COMP
; 
; #define TICS_PER_SEC 1000   // one millisecond timer interval
; #define TIMER_COUNT TCNT0   // for accurate system time
; #define TIMER_TICK  8       // 8 microseconds per count
; 
; // stores the time in seconds
; static unsigned long bootTime = 0;      // boot time in UT seconds
; static unsigned long secSinceBoot = 0;  // time since boot in seconds
; static unsigned int subsec = 0;         // millisecond counter
; static unsigned int tickCount = 0;      // wrapping millisecond tick counter
; static unsigned char sectick = 0;       // wrapping second tick counter
; static ActionFunc tickFunc = NULL;      // function to call every clock tick
; 
; /**
;  *  initialize the clock and set up the timer
;  */
; void clockInit(void)
; {
	.dbline 73
;    // configure the timer mode
;    TCCR0A  = BIT(WGM01);
	ldi R24,8
	out 0x24,R24
	.dbline 75
;    // set the counter rate to CLK/64 = 125 kHz
;    TCCR0A |= BIT(CS01) | BIT(CS00);
	in R24,0x24
	ori R24,3
	out 0x24,R24
	.dbline 77
;    // interrupt when count == 125 (every 1 millisecond)
;    OCR0   = 124;
	ldi R24,124
	out 0x27,R24
	.dbline 79
;    // clear the counter
;    TCNT0  = 0;
	clr R2
	out 0x26,R2
	.dbline 81
;    // enable the overflow interrupt
;    TIMSK0 = BIT(OCIE0A);
	ldi R24,2
	sts 110,R24
	.dbline -2
L2:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e timer_isr _timer_isr fV
	.even
_timer_isr::
	st -y,R24
	st -y,R25
	in R24,0x3f
	st -y,R24
	.dbline -1
	.dbline 88
; }
; 
; /**
;  *  Basic Timer interrupt service routine.
;  */
; void timer_isr(void)
; {
	.dbline 89
;    tickCount++;
	lds R24,_tickCount
	lds R25,_tickCount+1
	adiw R24,1
	sts _tickCount+1,R25
	sts _tickCount,R24
	.dbline 90
;    subsec++;
	lds R24,_subsec
	lds R25,_subsec+1
	adiw R24,1
	sts _subsec+1,R25
	sts _subsec,R24
	.dbline -2
L3:
	.dbline 0 ; func end
	ld R24,y+
	out 0x3f,R24
	ld R25,y+
	ld R24,y+
	reti
	.dbend
	.dbfunc s getSubsec _getSubsec fi
;       saveSREG -> R18
;      subSec_ui -> R16,R17
	.even
_getSubsec:
	.dbline -1
	.dbline 97
; }
; 
; /**
;  *  get the subsec in millisecond
;  */
; static unsigned int getSubsec(void)
; {
	.dbline 99
;    unsigned int subSec_ui;
;    char saveSREG = SREG;
	in R18,0x3f
	.dbline 100
;    CLI();
	cli
	.dbline 101
;    subSec_ui = subsec;
	lds R16,_subsec
	lds R17,_subsec+1
	.dbline 102
;    SREG = saveSREG;
	out 0x3f,R18
	.dbline 103
;    return subSec_ui;
	.dbline -2
L4:
	.dbline 0 ; func end
	ret
	.dbsym r saveSREG 18 c
	.dbsym r subSec_ui 16 i
	.dbend
	.dbfunc s resetSubsec _resetSubsec fV
;       saveSREG -> R16
	.even
_resetSubsec:
	.dbline -1
	.dbline 110
; }
; 
; /**
;  *  reset the subsec
;  */
; static void resetSubsec(void)
; {
	.dbline 111
;    char saveSREG = SREG;
	in R16,0x3f
	.dbline 112
;    CLI();
	cli
	.dbline 113
;    subsec = 0;
	clr R2
	clr R3
	sts _subsec+1,R3
	sts _subsec,R2
	.dbline 114
;    SREG = saveSREG;
	out 0x3f,R16
	.dbline -2
L5:
	.dbline 0 ; func end
	ret
	.dbsym r saveSREG 16 c
	.dbend
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\clock.c
L7:
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\clock.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\clock.c
	.dbfunc e updateClock _updateClock fV
	.dbsym s prevTick L7 i
;      subSec_ui -> R20,R21
;          ticks -> R10,R11
	.even
_updateClock::
	xcall push_xgset300C
	.dbline -1
	.dbline 121
; }
; 
; /**
;  *  Update the clock parameters.
;  */
; void updateClock(void)
; {
	.dbline 123
;    static uint16 prevTick = 0;
;    uint16 ticks = getTickCount();
	xcall _getTickCount
	movw R10,R16
	.dbline 124
;    uint16 subSec_ui = getSubsec();
	xcall _getSubsec
	movw R20,R16
	xjmp L9
L8:
	.dbline 127
; 
;    while (ticks != prevTick)
;    {
	.dbline 129
;       //prevTick++;
;       prevTick = ticks;
	sts L7+1,R11
	sts L7,R10
	.dbline 132
; 
;       // every second, increment the main counter and wake up main
;       if (subSec_ui >= TICS_PER_SEC)
	cpi R20,232
	ldi R30,3
	cpc R21,R30
	brlo L11
X0:
	.dbline 133
;       {
	.dbline 134
;          secSinceBoot++;
	ldi R24,1
	ldi R25,0
	ldi R26,0
	ldi R27,0
	lds R4,_secSinceBoot+2
	lds R5,_secSinceBoot+2+1
	lds R2,_secSinceBoot
	lds R3,_secSinceBoot+1
	add R2,R24
	adc R3,R25
	adc R4,R26
	adc R5,R27
	sts _secSinceBoot+1,R3
	sts _secSinceBoot,R2
	sts _secSinceBoot+2+1,R5
	sts _secSinceBoot+2,R4
	.dbline 135
;          sectick++;
	lds R24,_sectick
	subi R24,255    ; addi 1
	sts _sectick,R24
	.dbline 136
;          resetSubsec();
	xcall _resetSubsec
	.dbline 137
;       }
L11:
	.dbline 139
; 
;       if (tickFunc != NULL)
	lds R2,_tickFunc
	lds R3,_tickFunc+1
	tst R2
	brne X1
	tst R3
	breq L13
X1:
	.dbline 140
;          tickFunc();
	movw R30,R2
	xcall xicallx
L13:
	.dbline 141
;    }
L9:
	.dbline 126
	lds R2,L7
	lds R3,L7+1
	cp R10,R2
	cpc R11,R3
	brne L8
X2:
	.dbline -2
L6:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r subSec_ui 20 i
	.dbsym r ticks 10 i
	.dbend
	.dbfunc e setClock _setClock fV
;           time -> y+0
	.even
_setClock::
	xcall push_arg4
	.dbline -1
	.dbline 149
; }
; 
; /**
;  *  Set the clock to the nearest second.
;  *  We just set the boot time, which is used as the offset in getClock().
;  */
; void setClock(unsigned long time)
; {
	.dbline 150
;    bootTime = time - getUpTime();
	xcall _getUpTime
	ldd R2,y+0
	ldd R3,y+1
	ldd R4,y+2
	ldd R5,y+3
	sub R2,R16
	sbc R3,R17
	sbc R4,R18
	sbc R5,R19
	sts _bootTime+1,R3
	sts _bootTime,R2
	sts _bootTime+2+1,R5
	sts _bootTime+2,R4
	.dbline -2
L15:
	.dbline 0 ; func end
	adiw R28,4
	ret
	.dbsym l time 0 l
	.dbend
	.dbfunc e getSecond _getSecond fc
	.even
_getSecond::
	.dbline -1
	.dbline 158
; }
; 
; /**
;  *  read the tick count in seconds.
;  *  this wraps every 256 seconds but is useful for detecting timeouts.
;  */
; unsigned char getSecond(void)
; {
	.dbline 159
;    return sectick;
	lds R16,_sectick
	.dbline -2
L16:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getClock _getClock fl
	.even
_getClock::
	.dbline -1
	.dbline 166
; }
; 
; /**
;  *  read the clock time to the nearest second
;  */
; unsigned long getClock(void)
; {
	.dbline 167
;    return bootTime + getUpTime();
	xcall _getUpTime
	movw R2,R16
	movw R4,R18
	lds R18,_bootTime+2
	lds R19,_bootTime+2+1
	lds R16,_bootTime
	lds R17,_bootTime+1
	add R16,R2
	adc R17,R3
	adc R18,R4
	adc R19,R5
	.dbline -2
L17:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getUpTime _getUpTime fl
	.even
_getUpTime::
	st -y,R10
	st -y,R11
	.dbline -1
	.dbline 174
; }
; 
; /**
;  *  read the time since bootup to the nearest second
;  */
; unsigned long getUpTime(void)
; {
	.dbline 175
;    return secSinceBoot;
	lds R18,_secSinceBoot+2
	lds R19,_secSinceBoot+2+1
	lds R16,_secSinceBoot
	lds R17,_secSinceBoot+1
	.dbline -2
L18:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbend
	.dbfunc e getTickCount _getTickCount fi
;       saveSREG -> R18
;          count -> R16,R17
	.even
_getTickCount::
	.dbline -1
	.dbline 182
; }
; 
; /**
;  *  get the processor time in milliseconds
;  */
; unsigned int getTickCount(void)
; {
	.dbline 184
;    unsigned int count;
;    char saveSREG = SREG;
	in R18,0x3f
	.dbline 185
;    CLI();
	cli
	.dbline 186
;    count = tickCount;
	lds R16,_tickCount
	lds R17,_tickCount+1
	.dbline 187
;    SREG = saveSREG;
	out 0x3f,R18
	.dbline 188
;    return count;
	.dbline -2
L19:
	.dbline 0 ; func end
	ret
	.dbsym r saveSREG 18 c
	.dbsym r count 16 i
	.dbend
	.dbfunc e setTickHandler _setTickHandler fV
;        handler -> R16,R17
	.even
_setTickHandler::
	.dbline -1
	.dbline 195
; }
; 
; /**
;  * Install a function to be called every clock tick.
;  */
; void setTickHandler(ActionFunc handler)
; {
	.dbline 196
;    tickFunc = handler;
	sts _tickFunc+1,R17
	sts _tickFunc,R16
	.dbline -2
L20:
	.dbline 0 ; func end
	ret
	.dbsym r handler 16 pfV
	.dbend
	.dbstruct 0 8 .1
	.dbfield 0 seconds l
	.dbfield 4 micros L
	.dbend
	.dbfunc e getSystemTime _getSystemTime fpS[.1]
;       saveSREG -> R10
;           frac -> R12,R13
;           subs -> R14,R15
;           time -> y+0
;           info -> y+14
	.even
_getSystemTime::
	st -y,r17
	st -y,r16
	xcall push_xgsetF0FC
	sbiw R28,4
	.dbline -1
	.dbline 203
; }
; 
; /**
;  * retrieve the full clock reading into the structure provided
;  */
; clock_t *getSystemTime(clock_t* info)
; {
	.dbline 209
;    unsigned long time; // seconds
;    unsigned int  subs; // milliseconds
;    unsigned int  frac; // timer counts
; 
;    // critical section to retrieve clock info
;    if (info)
	ldd R0,y+14
	ldd R1,y+15
	tst R0
	brne X3
	tst R1
	brne X4
	xjmp L22
X4:
X3:
	.dbline 210
;    {
	.dbline 212
;       // critical section to retrieve clock info
;       char saveSREG = SREG;
	in R10,0x3f
	.dbline 213
;       updateClock();
	xcall _updateClock
	.dbline 214
;       CLI();
	cli
	.dbline 215
;       frac = TIMER_COUNT;
	in R12,0x26
	clr R13
	.dbline 216
;       time = secSinceBoot;
	lds R4,_secSinceBoot+2
	lds R5,_secSinceBoot+2+1
	lds R2,_secSinceBoot
	lds R3,_secSinceBoot+1
	std y+0,R2
	std y+1,R3
	std y+2,R4
	std y+3,R5
	.dbline 217
;       subs = subsec;
	lds R14,_subsec
	lds R15,_subsec+1
	.dbline 218
;       SREG = saveSREG;
	out 0x3f,R10
	.dbline 221
; 
;       // save the info into the structure
;       info->seconds = time + bootTime;
	lds R4,_bootTime+2
	lds R5,_bootTime+2+1
	lds R2,_bootTime
	lds R3,_bootTime+1
	ldd R6,y+0
	ldd R7,y+1
	ldd R8,y+2
	ldd R9,y+3
	add R6,R2
	adc R7,R3
	adc R8,R4
	adc R9,R5
	ldd R30,y+14
	ldd R31,y+15
	std z+0,R6
	std z+1,R7
	std z+2,R8
	std z+3,R9
	.dbline 222
;       info->micros  = subs * 1000L + frac * TIMER_TICK;
	movw R2,R14
	clr R4
	clr R5
	ldi R20,232
	ldi R21,3
	ldi R22,0
	ldi R23,0
	st -y,R5
	st -y,R4
	st -y,R3
	st -y,R2
	movw R16,R20
	movw R18,R22
	xcall empy32s
	movw R2,R16
	movw R4,R18
	movw R6,R12
	lsl R6
	rol R7
	lsl R6
	rol R7
	lsl R6
	rol R7
	clr R8
	clr R9
	add R2,R6
	adc R3,R7
	adc R4,R8
	adc R5,R9
	ldd R30,y+14
	ldd R31,y+15
	std z+4,R2
	std z+5,R3
	std z+6,R4
	std z+7,R5
	.dbline 223
;    }
L22:
	.dbline 224
;    return info;
	ldd R16,y+14
	ldd R17,y+15
	.dbline -2
L21:
	.dbline 0 ; func end
	adiw R28,4
	xcall pop_xgsetF0FC
	adiw R28,2
	ret
	.dbsym r saveSREG 10 c
	.dbsym r frac 12 i
	.dbsym r subs 14 i
	.dbsym l time 0 l
	.dbsym l info 14 pS[.1]
	.dbend
	.dbfunc e getElapsedTime _getElapsedTime fpS[.1]
;            now -> y+0
;          start -> R12,R13
;          timer -> R10,R11
	.even
_getElapsedTime::
	xcall push_xgsetF03C
	movw R12,R18
	movw R10,R16
	sbiw R28,8
	.dbline -1
	.dbline 233
; }
; 
; /**
;  * find the time elapsed since start
;  * start and timer may point to the same structure
;  * returns pointer to timer
;  */
; clock_t *getElapsedTime(clock_t* timer, clock_t* start)
; {
	.dbline 236
;    clock_t now;
; 
;    if (timer != NULL && start != NULL)
	tst R10
	brne X5
	tst R11
	brne X9
	xjmp L25
X9:
X5:
	tst R12
	brne X6
	tst R13
	brne X10
	xjmp L25
X10:
X6:
	.dbline 237
;    {
	.dbline 238
;       getSystemTime(&now);
	movw R16,R28
	xcall _getSystemTime
	.dbline 239
;       timer->seconds = now.seconds - start->seconds;
	movw R30,R12
	ldd R2,z+0
	ldd R3,z+1
	ldd R4,z+2
	ldd R5,z+3
	ldd R6,y+0
	ldd R7,y+1
	ldd R8,y+2
	ldd R9,y+3
	sub R6,R2
	sbc R7,R3
	sbc R8,R4
	sbc R9,R5
	movw R30,R10
	std z+0,R6
	std z+1,R7
	std z+2,R8
	std z+3,R9
	.dbline 240
;       timer->micros  = now.micros  - start->micros;
	movw R30,R12
	adiw R30,4
	ldd R2,z+0
	ldd R3,z+1
	ldd R4,z+2
	ldd R5,z+3
	ldd R6,y+4
	ldd R7,y+5
	ldd R8,y+6
	ldd R9,y+7
	sub R6,R2
	sbc R7,R3
	sbc R8,R4
	sbc R9,R5
	movw R30,R10
	std z+4,R6
	std z+5,R7
	std z+6,R8
	std z+7,R9
	.dbline 241
;       if (timer->micros < 0)
	ldi R20,0
	ldi R21,0
	ldi R22,0
	ldi R23,0
	ldd R2,z+4
	ldd R3,z+5
	ldd R4,z+6
	ldd R5,z+7
	cp R2,R20
	cpc R3,R21
	cpc R4,R22
	cpc R5,R23
	brlt X11
	xjmp L26
X11:
X7:
	.dbline 242
;       {
	.dbline 243
;          timer->micros += 1000000;
	movw R24,R30
	adiw R24,4
	ldi R20,64
	ldi R21,66
	ldi R22,15
	ldi R23,0
	movw R30,R24
	ldd R2,z+0
	ldd R3,z+1
	ldd R4,z+2
	ldd R5,z+3
	add R2,R20
	adc R3,R21
	adc R4,R22
	adc R5,R23
	std z+0,R2
	std z+1,R3
	std z+2,R4
	std z+3,R5
	.dbline 244
;          timer->seconds--;
	ldi R20,1
	ldi R21,0
	ldi R22,0
	ldi R23,0
	movw R30,R10
	ldd R2,z+0
	ldd R3,z+1
	ldd R4,z+2
	ldd R5,z+3
	sub R2,R20
	sbc R3,R21
	sbc R4,R22
	sbc R5,R23
	std z+0,R2
	std z+1,R3
	std z+2,R4
	std z+3,R5
	.dbline 245
;       }
	.dbline 246
;    }
	xjmp L26
L25:
	.dbline 247
;    else if (timer != NULL)
	tst R10
	brne X8
	tst R11
	breq L30
X8:
	.dbline 248
;    {
	.dbline 249
;       timer->seconds = 0;
	ldi R20,0
	ldi R21,0
	ldi R22,0
	ldi R23,0
	movw R30,R10
	std z+0,R20
	std z+1,R21
	std z+2,R22
	std z+3,R23
	.dbline 250
;       timer->micros  = 0;
	ldi R20,0
	ldi R21,0
	ldi R22,0
	ldi R23,0
	std z+4,R20
	std z+5,R21
	std z+6,R22
	std z+7,R23
	.dbline 251
;    }
L30:
L26:
	.dbline 253
; 
;    return timer;
	movw R16,R10
	.dbline -2
L24:
	.dbline 0 ; func end
	adiw R28,8
	xjmp pop_xgsetF03C
	.dbsym l now 0 S[.1]
	.dbsym r start 12 pS[.1]
	.dbsym r timer 10 pS[.1]
	.dbend
; }
; 
