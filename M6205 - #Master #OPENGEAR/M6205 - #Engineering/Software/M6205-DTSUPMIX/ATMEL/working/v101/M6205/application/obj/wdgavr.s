	.module wdgavr.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\wdgavr.c
	.dbfunc e wdgDisable _wdgDisable fV
	.even
_wdgDisable::
	.dbline -1
	.dbline 52
; // Filename: wdgavr.c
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
; //      API for management of Atmel AVR watchdog.
; 
; 
; #include <ioCAN128v.h>
; #include <macros.h>
; 
; #include "common/wdgavr.h"
; 
; /** disable the watchdog (see AT90CAN128 datasheet page 56 */
; void wdgDisable(void)
; {
	.dbline 53
;   WDTCR = BIT(WDCE) | BIT(WDE);    // start the timed cycle
	ldi R24,24
	sts 96,R24
	.dbline 54
;   WDTCR = 0x00;                     // clear the enable bit
	clr R2
	sts 96,R2
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e wdgEnable _wdgEnable fV
;       interval -> R16
	.even
_wdgEnable::
	.dbline -1
	.dbline 59
; }
; 
; /** enable the watchdog with the specified ping interval */
; void wdgEnable(char interval)
; {
	.dbline 60
;   interval = interval & WDT_MASK;  // only the clock bits
	andi R16,7
	.dbline 61
;   interval = interval | BIT(WDE);  // plus the enable bit
	ori R16,8
	.dbline 62
;   WDTCR = BIT(WDCE) | BIT(WDE);    // start the timed cycle
	ldi R24,24
	sts 96,R24
	.dbline 63
;   WDTCR = interval;                // write the interval
	sts 96,R16
	.dbline -2
L2:
	.dbline 0 ; func end
	ret
	.dbsym r interval 16 c
	.dbend
	.dbfunc e wdgPing _wdgPing fV
	.even
_wdgPing::
	.dbline -1
	.dbline 68
; }
; 
; /** ping the watchdog - reset for 1-second interval */
; void wdgPing(void)
; {
	.dbline 69
;   WDR();
	wdr
	.dbline -2
L3:
	.dbline 0 ; func end
	ret
	.dbend
; }
