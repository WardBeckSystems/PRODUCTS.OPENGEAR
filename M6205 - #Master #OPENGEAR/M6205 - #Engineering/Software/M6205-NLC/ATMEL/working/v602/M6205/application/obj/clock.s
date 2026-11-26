	.module clock.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\zeuslib\common\clock.c
	.area vector(rom, abs)
	.org 64
	jmp _timer_isr
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\zeuslib\common\clock.c
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\zeuslib\common\clock.c
_subsec:
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\zeuslib\common\clock.c
	.dbsym s subsec _subsec i
_tickCount:
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\zeuslib\common\clock.c
	.dbsym s tickCount _tickCount i
_sectick:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\zeuslib\common\clock.c
	.dbsym s sectick _sectick c
_tickFunc:
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\zeuslib\common\clock.c
	.dbsym s tickFunc _tickFunc pfV
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\zeuslib\common\clock.c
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
; //Ali-Rem static unsigned long bootTime = 0;      // boot time in UT seconds
; //Ali-Rem static unsigned long secSinceBoot = 0;  // time since boot in seconds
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
	.dbline 76
; 
;    // set the counter rate to CLK/64 = 125 kHz
;    TCCR0A |= BIT(CS01) | BIT(CS00);
	in R24,0x24
	ori R24,3
	out 0x24,R24
	.dbline 79
; 
;    // interrupt when count == 125 (every 1 millisecond)
;    OCR0   = 124;
	ldi R24,124
	out 0x27,R24
	.dbline 82
; 
;    // clear the counter
;    TCNT0  = 0;
	clr R2
	out 0x26,R2
	.dbline 85
; 
;    // enable output compare match interrupt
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
	.dbline -1
	.dbline 92
; }
; 
; /**
;  *  Basic Timer interrupt service routine.
;  */
; void timer_isr(void)
; {
	.dbline 93
;    tickCount++;
	lds R24,_tickCount
	lds R25,_tickCount+1
	adiw R24,1
	sts _tickCount+1,R25
	sts _tickCount,R24
	.dbline 94
;    subsec++;
	lds R24,_subsec
	lds R25,_subsec+1
	adiw R24,1
	sts _subsec+1,R25
	sts _subsec,R24
	.dbline 97
; 
; //Ali-Add Start
;    if (tickFunc != NULL)
	lds R2,_tickFunc
	lds R3,_tickFunc+1
	tst R2
	brne X0
	tst R3
	breq L4
X0:
	.dbline 98
;       tickFunc();
	movw R30,R2
	xcall xicallx
L4:
	.dbline -2
L3:
	.dbline 0 ; func end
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
	.dbend
	.dbfunc s getSubsec _getSubsec fi
;       saveSREG -> R18
;      subSec_ui -> R16,R17
	.even
_getSubsec:
	.dbline -1
	.dbline 106
; //Ali-Add End 	  
; }
; 
; /**
;  *  get the subsec in millisecond
;  */
; static unsigned int getSubsec(void)
; {
	.dbline 108
;    unsigned int subSec_ui;
;    char saveSREG = SREG;
	in R18,0x3f
	.dbline 109
;    CLI();
	cli
	.dbline 110
;    subSec_ui = subsec;
	lds R16,_subsec
	lds R17,_subsec+1
	.dbline 111
;    SREG = saveSREG;
	out 0x3f,R18
	.dbline 112
;    return subSec_ui;
	.dbline -2
L6:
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
	.dbline 119
; }
; 
; /**
;  *  reset the subsec
;  */
; static void resetSubsec(void)
; {
	.dbline 120
;    char saveSREG = SREG;
	in R16,0x3f
	.dbline 121
;    CLI();
	cli
	.dbline 122
;    subsec = 0;
	clr R2
	clr R3
	sts _subsec+1,R3
	sts _subsec,R2
	.dbline 123
;    SREG = saveSREG;
	out 0x3f,R16
	.dbline -2
L7:
	.dbline 0 ; func end
	ret
	.dbsym r saveSREG 16 c
	.dbend
	.dbfunc e getTickCount _getTickCount fi
;       saveSREG -> R18
;          count -> R16,R17
	.even
_getTickCount::
	.dbline -1
	.dbline 130
; }
; 
; /**
;  *  get the processor time in milliseconds
;  */
; unsigned int getTickCount(void)
; {
	.dbline 132
;    unsigned int count;
;    char saveSREG = SREG;
	in R18,0x3f
	.dbline 133
;    CLI();
	cli
	.dbline 134
;    count = tickCount;
	lds R16,_tickCount
	lds R17,_tickCount+1
	.dbline 135
;    SREG = saveSREG;
	out 0x3f,R18
	.dbline 136
;    return count;
	.dbline -2
L8:
	.dbline 0 ; func end
	ret
	.dbsym r saveSREG 18 c
	.dbsym r count 16 i
	.dbend
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\zeuslib\common\clock.c
L10:
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\zeuslib\common\clock.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\zeuslib\common\clock.c
	.dbfunc e updateClock _updateClock fV
	.dbsym s prevTick L10 i
;      subSec_ui -> R20,R21
;          ticks -> R10,R11
	.even
_updateClock::
	xcall push_xgset300C
	.dbline -1
	.dbline 143
; }
; 
; /**
;  *  Update the clock parameters.
;  */
; void updateClock(void)
; {
	.dbline 145
;    static uint16 prevTick = 0;
;    uint16 ticks = getTickCount();
	xcall _getTickCount
	movw R10,R16
	.dbline 146
;    uint16 subSec_ui = getSubsec();
	xcall _getSubsec
	movw R20,R16
	xjmp L12
L11:
	.dbline 149
; 
;    while (ticks != prevTick)
;    {
	.dbline 151
;       //prevTick++;
;       prevTick = ticks;
	sts L10+1,R11
	sts L10,R10
	.dbline 154
; 
;       // every second, increment the main counter and wake up main
;       if (subSec_ui >= TICS_PER_SEC)
	cpi R20,232
	ldi R30,3
	cpc R21,R30
	brlo L14
X1:
	.dbline 155
;       {
	.dbline 157
;          //Ali-Rem secSinceBoot++;
;          sectick++;
	lds R24,_sectick
	subi R24,255    ; addi 1
	sts _sectick,R24
	.dbline 158
;          resetSubsec();
	xcall _resetSubsec
	.dbline 159
;       }
L14:
	.dbline 163
; 
; /*Ali-Rem Start       if (tickFunc != NULL)
;          tickFunc(); //Ali-Rem End */
;    }
L12:
	.dbline 148
	lds R2,L10
	lds R3,L10+1
	cp R10,R2
	cpc R11,R3
	brne L11
X2:
	.dbline -2
L9:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r subSec_ui 20 i
	.dbsym r ticks 10 i
	.dbend
	.dbfunc e setTickHandler _setTickHandler fV
;        handler -> R16,R17
	.even
_setTickHandler::
	.dbline -1
	.dbline 170
; }
; 
; /**
;  * Install a function to be called every clock tick.
;  */
; void setTickHandler(ActionFunc handler)
; {
	.dbline 171
;    tickFunc = handler;
	sts _tickFunc+1,R17
	sts _tickFunc,R16
	.dbline -2
L16:
	.dbline 0 ; func end
	ret
	.dbsym r handler 16 pfV
	.dbend
	.dbfunc e getSecond _getSecond fc
	.even
_getSecond::
	.dbline -1
	.dbline 179
; }
; 
; /**
;  *  read the tick count in seconds.
;  *  this wraps every 256 seconds but is useful for detecting timeouts.
;  */
; unsigned char getSecond(void)
; {
	.dbline 180
;    return sectick;
	lds R16,_sectick
	.dbline -2
L17:
	.dbline 0 ; func end
	ret
	.dbend
; }
; 
; /**
;  *  Set the clock to the nearest second.
;  *  We just set the boot time, which is used as the offset in getClock().
;  */
; /* Ali-Rem Start void setClock(unsigned long time)
; {
;    bootTime = time - getUpTime();
; } //Ali-Rem End */
; 
; /**
;  *  read the clock time to the nearest second
;  */
; /*Ali-Rem Start unsigned long getClock(void)
; {
;    return bootTime + getUpTime();
; } //Ali-Rem End */
; 
; /**
;  *  read the time since bootup to the nearest second
;  */
; /*Ali-Rem Start unsigned long getUpTime(void)
; {
;    return secSinceBoot;
; }//Ali-Rem End */
; 
; /**
;  * retrieve the full clock reading into the structure provided
;  */
; /*Ali-Rem Start clock_t *getSystemTime(clock_t* info)
; {
;    unsigned long time; // seconds
;    unsigned int  subs; // milliseconds
;    unsigned int  frac; // timer counts
; 
;    // critical section to retrieve clock info
;    if (info)
;    {
;       // critical section to retrieve clock info
;       char saveSREG = SREG;
;       updateClock();
;       CLI();
;       frac = TIMER_COUNT;
;       time = secSinceBoot;
;       subs = subsec;
;       SREG = saveSREG;
; 
;       // save the info into the structure
;       info->seconds = time + bootTime;
;       info->micros  = subs * 1000L + frac * TIMER_TICK;
;    }
;    return info;
; }//Ali-Rem End */
; 
; /**
;  * find the time elapsed since start
;  * start and timer may point to the same structure
;  * returns pointer to timer
;  */
; /*Ali-Rem Start
; clock_t *getElapsedTime(clock_t* timer, clock_t* start)
; {
;    clock_t now;
; 
;    if (timer != NULL && start != NULL)
;    {
;       getSystemTime(&now);
;       timer->seconds = now.seconds - start->seconds;
;       timer->micros  = now.micros  - start->micros;
;       if (timer->micros < 0)
;       {
;          timer->micros += 1000000;
;          timer->seconds--;
;       }
;    }
;    else if (timer != NULL)
;    {
;       timer->seconds = 0;
;       timer->micros  = 0;
;    }
; 
;    return timer;
; } //Ali-Rem End */
; 
