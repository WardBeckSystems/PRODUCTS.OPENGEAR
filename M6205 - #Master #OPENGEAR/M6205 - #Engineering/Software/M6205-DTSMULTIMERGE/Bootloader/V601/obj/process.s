	.module process.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSMULTIMERGE\ATMEL\Bootloader\V601\common\process.c
	.dbfunc e reboot _reboot fV
;    controlByte -> R20
;     stayInBoot -> R10
	.even
_reboot::
	st -y,R10
	st -y,R20
	mov R10,R16
	.dbline -1
	.dbline 52
; // Filename: process.c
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
; //      AVR runtime utilities.
; 
; 
; #include "common/types.h"
; #include "common/eeprom.h"
; #include "common/process.h"
; #include "common/wdgavr.h"
; 
; /** reboot the application */
; void reboot(boolean stayInBoot)
; {
	.dbline 53
;    uint8 controlByte = BOOTC_RUNAPP;
	ldi R20,255
	.dbline 54
;    if (stayInBoot)
	tst R10
	breq L2
X0:
	.dbline 55
;       controlByte = BOOTC_RUNLDR;
	ldi R20,1
L2:
	.dbline 57
; 
;    eepromWriteByte(BOOT_CONTROL, controlByte);
	mov R18,R20
	ldi R16,4094
	ldi R17,15
	xcall _eepromWriteByte
	.dbline 60
;    
;    // let the watchdog reboot us
;    wdgEnable(WDT_16MS);
	clr R16
	xcall _wdgEnable
L4:
	.dbline 62
;    while (1)
;       ;
L5:
	.dbline 61
	xjmp L4
X1:
	.dbline -2
L1:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r controlByte 20 c
	.dbsym r stayInBoot 10 c
	.dbend
; }
