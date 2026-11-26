	.module headroom.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\headroom.c
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\headroom.c
_headroom:
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\headroom.c
	.dbsym s headroom _headroom I
_count:
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\headroom.c
	.dbsym s count _count I
_prev:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\headroom.c
	.dbsym s prev _prev c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\headroom.c
	.dbfunc e headroomCounter _headroomCounter fV
;            sec -> R10
;          loops -> R20
	.even
_headroomCounter::
	st -y,R10
	st -y,R20
	.dbline -1
	.dbline 63
; // Filename: headroom.c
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
; //      Utility to keep track of how busy the CPU is.
; //      Install headroomCounter() as the idle task in the OS.
; //      getHeadroom() tells how much idle time there was in the last second.
; 
; 
; #include "common/types.h"
; #include "common/clock.h"
; #include "common/headroom.h"
; 
; // how many free milliseconds in the last second
; static int headroom = 0;
; // headroom counter for the current second
; static int count = 0;
; // timestamp of the previous second
; static uint8 prev = 0;
; 
; /**
;  *  This idle function spins for 1/16 millisecond then increments the counter.
;  *  At the end of the second, it saves count/16 to headroom.
;  */
; void headroomCounter(void)
; {
	.dbline 64
;    uint8 sec = getSecond();
	xcall _getSecond
	mov R10,R16
	.dbline 65
;    uint8 loops = 125;  // this takes about 1/8 millisecond
	ldi R20,125
	.dbline 68
; 
;    // new second... save and reset the count
;    if (sec != prev)
	lds R2,_prev
	cp R16,R2
	breq L6
X0:
	.dbline 69
;    {
	.dbline 70
;       prev = sec;
	sts _prev,R10
	.dbline 71
;       headroom = count / 8;
	ldi R18,8
	ldi R19,0
	lds R16,_count
	lds R17,_count+1
	xcall div16s
	sts _headroom+1,R17
	sts _headroom,R16
	.dbline 72
;       count = 0;
	clr R2
	clr R3
	sts _count+1,R3
	sts _count,R2
	.dbline 73
;    }
L5:
	.dbline 77
; 
;    // spin for a millisecond
;    while (loops--)
;    {
	.dbline 78
;    }
L6:
	.dbline 76
	mov R2,R20
	clr R3
	subi R20,1
	tst R2
	brne L5
X1:
	.dbline 80
; 
;    count++;
	lds R24,_count
	lds R25,_count+1
	adiw R24,1
	sts _count+1,R25
	sts _count,R24
	.dbline -2
L2:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r sec 10 c
	.dbsym r loops 20 c
	.dbend
	.dbfunc e getHeadroom _getHeadroom fI
	.even
_getHeadroom::
	.dbline -1
	.dbline 87
; }
; 
; /**
;  *  This function returns the number of idle milliseconds in the last second.
;  */
; int getHeadroom(void)
; {
	.dbline 88
;    return headroom;
	lds R16,_headroom
	lds R17,_headroom+1
	.dbline -2
L8:
	.dbline 0 ; func end
	ret
	.dbend
; }
