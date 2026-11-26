	.module process.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\process.c
	.dbfunc e reboot _reboot fV
;     stayInBoot -> R10
	.even
_reboot::
	st -y,R10
	mov R10,R16
	.dbline -1
	.dbline 63
; // Filename: process.c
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
; //      AVR runtime utilities.
; 
; 
; #include "common/types.h"
; #include "common/eeprom.h"
; #include "common/wdgavr.h"
; 
; // boot loader configuration byte in EEPROM
; #define BOOT_CONTROL 0xffe
; #define BOOTC_RUNAPP 0xff
; #define BOOTC_RUNLDR 0x01
; 
; /**
;  *  \fn     void reboot(boolean stayInBoot)
;  *  \brief  reboots the micro after 16 milliseconds
;  *  \param  stayInBoot
;  *               TRUE means stay in the bootloader to accept a new load
;  *               FALSE means let the bootloader fire up the application as normal
;  *  \return void
;  */
; void reboot(boolean stayInBoot)
; {
	.dbline 64
;    if (stayInBoot)
	tst R10
	breq L2
X0:
	.dbline 65
;    {
	.dbline 66
;       eepromWriteByte(BOOT_CONTROL, BOOTC_RUNLDR);
	ldi R18,1
	ldi R16,4094
	ldi R17,15
	xcall _eepromWriteByte
	.dbline 67
;    }
	xjmp L3
L2:
	.dbline 69
;    else
;    {
	.dbline 70
;       eepromWriteByte(BOOT_CONTROL, BOOTC_RUNAPP);
	ldi R18,255
	ldi R16,4094
	ldi R17,15
	xcall _eepromWriteByte
	.dbline 71
;    }
L3:
	.dbline 74
; 
;    // hit the watchdog so the reboot time is predictable
;    WDR();
	wdr
	.dbline 76
;    // let the watchdog reboot us after 16 milliseconds
;    wdgEnable(WDT_16MS);
	clr R16
	xcall _wdgEnable
L4:
	.dbline 78
;    while (1)
;       ;
L5:
	.dbline 77
	xjmp L4
X1:
	.dbline -2
L1:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r stayInBoot 10 c
	.dbend
; }
