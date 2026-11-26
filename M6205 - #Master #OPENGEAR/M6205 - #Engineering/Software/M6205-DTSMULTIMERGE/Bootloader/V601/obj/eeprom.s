	.module eeprom.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSMULTIMERGE\ATMEL\Bootloader\V601\common\eeprom.c
	.dbfunc e eepromReadByte _eepromReadByte fc
;        address -> R16,R17
	.even
_eepromReadByte::
	.dbline -1
	.dbline 53
; // Filename: eeprom.c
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
; //      Functions to read and write EEPROM on Atmel AVR.
; 
; 
; #include <ioCAN128v.h>
; #include <macros.h>
; #include "common/eeprom.h"
; 
; /*
;  * read one byte from the EEPROM at the specified address
;  */
; unsigned char eepromReadByte(unsigned int address)
; {
L2:
	.dbline 56
;    // wait for the previous write to finish
;    while (EECR & BIT(EEWE))
;       ;
L3:
	.dbline 55
	sbic 0x1f,1
	rjmp L2
X0:
	.dbline 59
;       
;    // set up the address register
;    EEAR = address;
	out 0x22,R17
	out 0x21,R16
	.dbline 62
;    
;    // set the read enable bit
;    EECR |= BIT(EERE);
	sbi 0x1f,0
	.dbline 65
;    
;    // return the data
;    return EEDR;
	in R16,0x20
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbsym r address 16 i
	.dbend
	.dbfunc e _eepromWriteByte __eepromWriteByte fV
;           data -> R18
;        address -> R16,R17
	.even
__eepromWriteByte::
	.dbline -1
	.dbline 72
; }
; 
; /*
;  * write one byte to the EEPROM at the specified address
;  */
; void _eepromWriteByte(unsigned int address, unsigned char data)
; {
L6:
	.dbline 75
;    // wait for the previous write to finish
;    while (EECR & BIT(EEWE))
;       ;
L7:
	.dbline 74
	sbic 0x1f,1
	rjmp L6
X1:
	.dbline 78
;       
;    // set up the address and data registers
;    EEAR = address;
	out 0x22,R17
	out 0x21,R16
	.dbline 79
;    EEDR = data;
	out 0x20,R18
	.dbline 82
; 
;    // set the master write enable bit
;    EECR |= BIT(EEMWE);
	sbi 0x1f,2
	.dbline 85
;    
;    // set the write enable bit (within 4 clock cycles)
;    EECR |= BIT(EEWE);
	sbi 0x1f,1
	.dbline -2
L5:
	.dbline 0 ; func end
	ret
	.dbsym r data 18 c
	.dbsym r address 16 i
	.dbend
	.dbfunc e eepromWriteByte _eepromWriteByte fV
;           data -> R10
;        address -> R12,R13
	.even
_eepromWriteByte::
	xcall push_xgset003C
	mov R10,R18
	movw R12,R16
	.dbline -1
	.dbline 93
; }
; 
; /*
;  * write one byte to the EEPROM at the specified address.
;  * Retry until it succeeds.
;  */
; void eepromWriteByte(unsigned int address, unsigned char data)
; {
	xjmp L11
L10:
	.dbline 95
;    while (data != eepromReadByte(address))
;       _eepromWriteByte(address, data);
	mov R18,R10
	movw R16,R12
	xcall __eepromWriteByte
L11:
	.dbline 94
	movw R16,R12
	xcall _eepromReadByte
	cp R10,R16
	brne L10
X2:
	.dbline -2
L9:
	.dbline 0 ; func end
	xjmp pop_xgset003C
	.dbsym r data 10 c
	.dbsym r address 12 i
	.dbend
; }
