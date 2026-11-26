	.module clock.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSMULTIMERGE\ATMEL\Bootloader\V601\common\clock.c
	.area vector(rom, abs)
	.org 64
	jmp _timer_isr
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSMULTIMERGE\ATMEL\Bootloader\V601\common\clock.c
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSMULTIMERGE\ATMEL\Bootloader\V601\common\clock.c
_subsec:
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSMULTIMERGE\ATMEL\Bootloader\V601\common\clock.c
	.dbsym s subsec _subsec i
_tickCount:
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSMULTIMERGE\ATMEL\Bootloader\V601\common\clock.c
	.dbsym s tickCount _tickCount i
_sectick:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSMULTIMERGE\ATMEL\Bootloader\V601\common\clock.c
	.dbsym s sectick _sectick c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSMULTIMERGE\ATMEL\Bootloader\V601\common\clock.c
	.dbfunc e clockInit _clockInit fV
	.even
_clockInit::
	.dbline -1
	.dbline 67
; // Filename: clock.c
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
; //      Simple system clock, using basic timer 0.
; 
; 
; #include <ioCAN128v.h>
; #include <macros.h>
; 
; #include "common/types.h"
; #include "common/clock.h"
; 
; #pragma interrupt_handler timer_isr:iv_TIMER0_COMP
; 
; #define TICS_PER_SEC 1000
; 
; // stores the time in seconds
; static unsigned int subsec = 0;
; static unsigned int tickCount = 0;
; static unsigned char sectick = 0;
; 
; #define TIMER_COUNT TCNT0
; #define TIMER_TICK  8  // 8 microseconds per count
; 
; /**
;  *  initialize the clock and set up the timer
;  */
; void clockInit(void)
; {
	.dbline 69
;    // configure the timer mode
;    TCCR0A  = BIT(WGM01);
	ldi R24,8
	out 0x24,R24
	.dbline 71
;    // set the counter rate to CLK/64 = 125 kHz
;    TCCR0A |= BIT(CS01) | BIT(CS00);
	in R24,0x24
	ori R24,3
	out 0x24,R24
	.dbline 73
;    // interrupt when count == 125 (every 1 millisecond)
;    OCR0   = 124;
	ldi R24,124
	out 0x27,R24
	.dbline 75
;    // clear the counter
;    TCNT0  = 0;
	clr R2
	out 0x26,R2
	.dbline 77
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
	st -y,R2
	st -y,R3
	st -y,R24
	st -y,R25
	st -y,R26
	st -y,R30
	in R2,0x3f
	st -y,R2
	.dbline -1
	.dbline 85
; }
; 
; /**
;  *  Basic Timer interrupt service routine.
;  *  This modifies the SR for main to exit LPM3 mode.
;  */
; void timer_isr(void)
; {
	.dbline 86
;    tickCount++;
	lds R24,_tickCount
	lds R25,_tickCount+1
	adiw R24,1
	sts _tickCount+1,R25
	sts _tickCount,R24
	.dbline 87
;    subsec++;
	lds R24,_subsec
	lds R25,_subsec+1
	adiw R24,1
	sts _subsec+1,R25
	sts _subsec,R24
	.dbline 90
;   
;    // every second, increment the main counter and wake up main
;    if (subsec >= TICS_PER_SEC)
	cpi R24,232
	ldi R30,3
	cpc R25,R30
	brlo L4
X0:
	.dbline 91
;    {
	.dbline 92
;       sectick++;
	lds R24,_sectick
	subi R24,255    ; addi 1
	sts _sectick,R24
	.dbline 93
;       subsec = 0;
	clr R2
	clr R3
	sts _subsec+1,R3
	sts _subsec,R2
	.dbline 94
;    }
L4:
	.dbline -2
L3:
	.dbline 0 ; func end
	ld R2,y+
	out 0x3f,R2
	ld R30,y+
	ld R26,y+
	ld R25,y+
	ld R24,y+
	ld R3,y+
	ld R2,y+
	reti
	.dbend
	.dbfunc e getSecond _getSecond fc
	.even
_getSecond::
	.dbline -1
	.dbline 102
; }
; 
; /**
;  *  read the tick count in seconds.
;  *  this wraps every 256 seconds but is useful for detecting timeouts.
;  */
; unsigned char getSecond(void)
; {
	.dbline 103
;    return sectick;
	lds R16,_sectick
	.dbline -2
L6:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getTickCount _getTickCount fi
;       saveSREG -> R18
;          count -> R16,R17
	.even
_getTickCount::
	.dbline -1
	.dbline 112
; }
; 
; /**
;  *  get the processor time in milliseconds
;  *  This wraps every 1000 milliseconds,
;  *  but it is useful for detecting short timeouts.
;  */
; unsigned int getTickCount(void)
; {
	.dbline 114
;    unsigned int count;
;    char saveSREG = SREG;
	in R18,0x3f
	.dbline 115
;    CLI(); 
	cli
	.dbline 116
;    count = tickCount;
	lds R16,_tickCount
	lds R17,_tickCount+1
	.dbline 117
;    SREG = saveSREG;
	out 0x3f,R18
	.dbline 118
;    return count;
	.dbline -2
L7:
	.dbline 0 ; func end
	ret
	.dbsym r saveSREG 18 c
	.dbsym r count 16 i
	.dbend
; }
; 
