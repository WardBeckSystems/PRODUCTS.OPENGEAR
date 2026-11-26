	.module eeprom.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\eeprom.c
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\eeprom.c
_asyncSource:
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\eeprom.c
	.dbsym s asyncSource _asyncSource pc
_asyncDest:
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\eeprom.c
	.dbsym s asyncDest _asyncDest i
_asyncCount:
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\eeprom.c
	.dbsym s asyncCount _asyncCount i
	.area vector(rom, abs)
	.org 104
	jmp _eeprom_isr
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\eeprom.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\eeprom.c
	.dbfunc e eeprom_isr _eeprom_isr fV
;       saveSREG -> R16
;           data -> R16
	.even
_eeprom_isr::
	st -y,R2
	st -y,R3
	st -y,R16
	st -y,R24
	st -y,R25
	st -y,R30
	st -y,R31
	in R2,0x3f
	st -y,R2
	.dbline -1
	.dbline 67
; // Filename: eeprom.c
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
; //      Functions to read and write EEPROM on Atmel AVR.
; 
; 
; #include <ioCAN128v.h>
; #include <macros.h>
; #include "common/eeprom.h"
; 
; // source for async write operation
; static char* asyncSource = NULL;
; 
; // destination for async write operation
; static unsigned int asyncDest = 0;
; 
; // number of async bytes left to write
; static unsigned int asyncCount = 0;
; 
; // interrupt handler for EEPROM ready
; #define EEPROM_READY  27  
; #pragma interrupt_handler eeprom_isr:EEPROM_READY
; 
; /*
;  * Interrupt handler for EEPROM_READY interrupt.
;  * If async write is in progress, transfer next byte.
;  */
; void eeprom_isr(void)
; {
	.dbline 72
;    char saveSREG;
;    char data;
; 
;    // if there is something to write, do it
;    if (asyncCount > 0)
	lds R2,_asyncCount
	lds R3,_asyncCount+1
	tst R2
	brne X0
	tst R3
	breq L2
X0:
	.dbline 73
;    {
	.dbline 75
;       // set up the address and read the byte
;       EEAR = asyncDest;
	lds R2,_asyncDest
	lds R3,_asyncDest+1
	out 0x22,R3
	out 0x21,R2
	.dbline 76
;       EECR |= BIT(EERE);
	sbi 0x1f,0
	.dbline 79
; 
;       // write the new value only if it has changed
;       data = *asyncSource;
	lds R30,_asyncSource
	lds R31,_asyncSource+1
	ldd R16,z+0
	.dbline 80
;       if (data != EEDR)
	in R2,0x20
	cp R16,R2
	breq L4
X1:
	.dbline 81
;       {
	.dbline 82
;          EEDR = data;
	out 0x20,R16
	.dbline 85
; 
;          // make sure the following operation is not interrupted
;          saveSREG = SREG;
	in R16,0x3f
	.dbline 86
;          CLI();
	cli
	.dbline 90
; 
;          // set the master write enable bit
;          // then set the write enable bit within 4 clock cycles
;          EECR |= BIT(EEMWE);
	sbi 0x1f,2
	.dbline 91
;          EECR |= BIT(EEWE);
	sbi 0x1f,1
	.dbline 94
; 
;          // restore the status register
;          SREG = saveSREG;
	out 0x3f,R16
	.dbline 95
;       }
L4:
	.dbline 98
;       
;       // adjust the count for next time
;       asyncCount--;
	lds R24,_asyncCount
	lds R25,_asyncCount+1
	sbiw R24,1
	sts _asyncCount+1,R25
	sts _asyncCount,R24
	.dbline 99
;       asyncSource++;
	lds R24,_asyncSource
	lds R25,_asyncSource+1
	adiw R24,1
	sts _asyncSource+1,R25
	sts _asyncSource,R24
	.dbline 100
;       asyncDest++;
	lds R24,_asyncDest
	lds R25,_asyncDest+1
	adiw R24,1
	sts _asyncDest+1,R25
	sts _asyncDest,R24
	.dbline 101
;    }
	xjmp L3
L2:
	.dbline 105
;    
;    // otherwise, disable the interrupt   
;    else
;    {
	.dbline 106
;       EECR &= ~BIT(EERIE);
	cbi 0x1f,3
	.dbline 107
;    }
L3:
	.dbline -2
L1:
	.dbline 0 ; func end
	ld R2,y+
	out 0x3f,R2
	ld R31,y+
	ld R30,y+
	ld R25,y+
	ld R24,y+
	ld R16,y+
	ld R3,y+
	ld R2,y+
	reti
	.dbsym r saveSREG 16 c
	.dbsym r data 16 c
	.dbend
	.dbfunc s _eepromLimit __eepromLimit fi
;         length -> R18,R19
;        address -> R16,R17
	.even
__eepromLimit:
	.dbline -1
	.dbline 114
; }
; 
; /*
;  * determine how many bytes we can read or write
;  */
; static unsigned int _eepromLimit(unsigned int address, unsigned int length)
; {
	.dbline 115
;    if (address >= EEPROM_SIZE)
	cpi R16,0
	ldi R30,16
	cpc R17,R30
	brlo L7
X2:
	.dbline 116
;       length = 0;
	clr R18
	clr R19
	xjmp L8
L7:
	.dbline 117
;    else if (address + length > EEPROM_SIZE)
	movw R2,R16
	add R2,R18
	adc R3,R19
	ldi R24,4096
	ldi R25,16
	cp R24,R2
	cpc R25,R3
	brsh L9
X3:
	.dbline 118
;       length = EEPROM_SIZE - address;
	ldi R18,4096
	ldi R19,16
	sub R18,R16
	sbc R19,R17
L9:
L8:
	.dbline 119
;    return length;
	movw R16,R18
	.dbline -2
L6:
	.dbline 0 ; func end
	ret
	.dbsym r length 18 i
	.dbsym r address 16 i
	.dbend
	.dbfunc e isEepromReady _isEepromReady fc
	.even
_isEepromReady::
	.dbline -1
	.dbline 126
; }
;                     
; /*
;  *  return TRUE if eeprom is available for asynchronous write
;  */
; boolean isEepromReady(void)
; {
	.dbline 127
;    return (asyncCount == 0);
	lds R2,_asyncCount
	lds R3,_asyncCount+1
	tst R2
	brne L12
	tst R3
	brne L12
X4:
	ldi R16,1
	ldi R17,0
	xjmp L13
L12:
	clr R16
	clr R17
L13:
	.dbline -2
L11:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e startEepromWrite _startEepromWrite fc
;         length -> R10,R11
;           data -> R14,R15
;        address -> R12,R13
	.even
_startEepromWrite::
	xcall push_xgset00FC
	movw R14,R18
	movw R12,R16
	ldd R10,y+6
	ldd R11,y+7
	.dbline -1
	.dbline 135
; }
; 
; /*
;  *  Start an asynchronous write to the specified address in Eeprom
;  */
; boolean startEepromWrite(unsigned int address, unsigned char *data, 
;                          unsigned int length)
; {
	.dbline 136
;    length = _eepromLimit(address, length);
	movw R18,R10
	movw R16,R12
	xcall __eepromLimit
	movw R10,R16
	.dbline 138
;    // invalid pointer
;    if (data == NULL)
	tst R14
	brne L15
	tst R15
	brne L15
X5:
	.dbline 139
;       return FALSE;
	clr R16
	xjmp L14
L15:
	.dbline 141
;    // nothing to write
;    if (length == 0)
	tst R10
	brne L17
	tst R11
	brne L17
X6:
	.dbline 142
;       return FALSE;
	clr R16
	xjmp L14
L17:
	.dbline 144
;    // a write is already in progress
;    if (asyncCount > 0)
	lds R2,_asyncCount
	lds R3,_asyncCount+1
	tst R2
	brne X7
	tst R3
	breq L19
X7:
	.dbline 145
;       return FALSE;
	clr R16
	xjmp L14
L19:
	.dbline 148
; 
;    // cache the information and enable the eeprom-ready interrupt
;    asyncSource = data;
	sts _asyncSource+1,R15
	sts _asyncSource,R14
	.dbline 149
;    asyncDest = address;
	sts _asyncDest+1,R13
	sts _asyncDest,R12
	.dbline 150
;    asyncCount = length;
	sts _asyncCount+1,R11
	sts _asyncCount,R10
	.dbline 151
;    EECR |= BIT(EERIE);
	sbi 0x1f,3
	.dbline 152
;    return TRUE;
	ldi R16,1
	.dbline -2
L14:
	.dbline 0 ; func end
	xjmp pop_xgset00FC
	.dbsym r length 10 i
	.dbsym r data 14 pc
	.dbsym r address 12 i
	.dbend
	.dbfunc e eepromReadByte _eepromReadByte fc
;        address -> R16,R17
	.even
_eepromReadByte::
	.dbline -1
	.dbline 159
; }   
; 
; /*
;  * read one byte from the EEPROM at the specified address
;  */
; unsigned char eepromReadByte(unsigned int address)
; {
L22:
	.dbline 162
;    // wait for the previous write to finish
;    while (EECR & BIT(EEWE))
;       ;
L23:
	.dbline 161
	sbic 0x1f,1
	rjmp L22
X8:
	.dbline 165
;       
;    // set up the address register
;    EEAR = address;
	out 0x22,R17
	out 0x21,R16
	.dbline 168
;    
;    // set the read enable bit
;    EECR |= BIT(EERE);
	sbi 0x1f,0
	.dbline 171
;    
;    // return the data
;    return EEDR;
	in R16,0x20
	.dbline -2
L21:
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
	.dbline 178
; }
; 
; /*
;  * write one byte to the EEPROM at the specified address
;  */
; void _eepromWriteByte(unsigned int address, unsigned char data)
; {
L26:
	.dbline 181
;    // wait for the previous write to finish
;    while (EECR & BIT(EEWE))
;       ;
L27:
	.dbline 180
	sbic 0x1f,1
	rjmp L26
X9:
	.dbline 184
;       
;    // set up the address and data registers
;    EEAR = address;
	out 0x22,R17
	out 0x21,R16
	.dbline 185
;    EEDR = data;
	out 0x20,R18
	.dbline 188
; 
;    // set the master write enable bit
;    EECR |= BIT(EEMWE);
	sbi 0x1f,2
	.dbline 191
;    
;    // set the write enable bit (within 4 clock cycles)
;    EECR |= BIT(EEWE);
	sbi 0x1f,1
	.dbline -2
L25:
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
	.dbline 199
; }
; 
; /*
;  * write one byte to the EEPROM at the specified address.
;  * Retry until it succeeds.
;  */
; void eepromWriteByte(unsigned int address, unsigned char data)
; {
	xjmp L31
L30:
	.dbline 201
;    while (data != eepromReadByte(address))
;       _eepromWriteByte(address, data);
	mov R18,R10
	movw R16,R12
	xcall __eepromWriteByte
L31:
	.dbline 200
	movw R16,R12
	xcall _eepromReadByte
	cp R10,R16
	brne L30
X10:
	.dbline -2
L29:
	.dbline 0 ; func end
	xjmp pop_xgset003C
	.dbsym r data 10 c
	.dbsym r address 12 i
	.dbend
	.dbfunc e eepromRead _eepromRead fi
;             ix -> R20,R21
;         length -> R10,R11
;           data -> R14,R15
;        address -> R12,R13
	.even
_eepromRead::
	xcall push_xgset30FC
	movw R14,R18
	movw R12,R16
	ldd R10,y+8
	ldd R11,y+9
	.dbline -1
	.dbline 209
; }
; 
; /*
;  *  Read the data from the specified address in Eeprom
;  */
; unsigned int eepromRead(unsigned int address, unsigned char *data, 
;                         unsigned int length)
; {
	.dbline 211
;    unsigned int ix;  // loop variable
;    length = _eepromLimit(address, length);
	movw R18,R10
	movw R16,R12
	xcall __eepromLimit
	movw R10,R16
	.dbline 212
;    for (ix = 0; ix < length; ix++)
	clr R20
	clr R21
	xjmp L37
L34:
	.dbline 213
;       data[ix] = eepromReadByte(address + ix);
	movw R16,R12
	add R16,R20
	adc R17,R21
	xcall _eepromReadByte
	movw R30,R20
	add R30,R14
	adc R31,R15
	std z+0,R16
L35:
	.dbline 212
	subi R20,255  ; offset = 1
	sbci R21,255
L37:
	.dbline 212
	cp R20,R10
	cpc R21,R11
	brlo L34
X11:
	.dbline 214
;    return length;
	movw R16,R10
	.dbline -2
L33:
	.dbline 0 ; func end
	xjmp pop_xgset30FC
	.dbsym r ix 20 i
	.dbsym r length 10 i
	.dbsym r data 14 pc
	.dbsym r address 12 i
	.dbend
	.dbfunc e eepromWrite _eepromWrite fi
;             ix -> R20,R21
;         length -> R10,R11
;           data -> R14,R15
;        address -> R12,R13
	.even
_eepromWrite::
	xcall push_xgset30FC
	movw R14,R18
	movw R12,R16
	ldd R10,y+8
	ldd R11,y+9
	.dbline -1
	.dbline 222
; }
; 
; /*
;  *  Write the data to the specified address in Eeprom
;  */
; unsigned int eepromWrite(unsigned int address, unsigned char *data, 
;                          unsigned int length)
; {
	.dbline 224
;    unsigned int ix;  // loop variable
;    length = _eepromLimit(address, length);
	movw R18,R10
	movw R16,R12
	xcall __eepromLimit
	movw R10,R16
	.dbline 225
;    for (ix = 0; ix < length; ix++)
	clr R20
	clr R21
	xjmp L42
L39:
	.dbline 226
;       eepromWriteByte(address + ix, data[ix]);
	movw R30,R20
	add R30,R14
	adc R31,R15
	ldd R18,z+0
	movw R16,R12
	add R16,R20
	adc R17,R21
	xcall _eepromWriteByte
L40:
	.dbline 225
	subi R20,255  ; offset = 1
	sbci R21,255
L42:
	.dbline 225
	cp R20,R10
	cpc R21,R11
	brlo L39
X12:
	.dbline 227
;    return length;
	movw R16,R10
	.dbline -2
L38:
	.dbline 0 ; func end
	xjmp pop_xgset30FC
	.dbsym r ix 20 i
	.dbsym r length 10 i
	.dbsym r data 14 pc
	.dbsym r address 12 i
	.dbend
	.dbfunc e eepromCompare _eepromCompare fI
;            val -> R12,R13
;             ix -> R20,R21
;         length -> y+8
;           data -> R10,R11
;        address -> R22,R23
	.even
_eepromCompare::
	xcall push_xgsetF03C
	movw R10,R18
	movw R22,R16
	.dbline -1
	.dbline 233
; }
; 
; /* compare data in eeprom to the supplied array (like memcmp) */
; int eepromCompare(unsigned int address, unsigned char *data, 
;                   unsigned int length)
; {
	.dbline 235
;    unsigned int ix;  // loop variable
;    for (ix = 0; ix < length; ix++, address++)
	clr R20
	clr R21
	xjmp L47
L44:
	.dbline 236
;    {
	.dbline 237
;       int val = eepromReadByte(address);
	movw R16,R22
	xcall _eepromReadByte
	mov R12,R16
	clr R13
	.dbline 238
;       if (val != data[ix])
	movw R30,R20
	add R30,R10
	adc R31,R11
	ldd R2,z+0
	clr R3
	cp R12,R2
	cpc R13,R3
	breq L48
X13:
	.dbline 239
;          return val - data[ix];      
	movw R30,R20
	add R30,R10
	adc R31,R11
	ldd R2,z+0
	clr R3
	movw R16,R12
	sub R16,R2
	sbc R17,R3
	xjmp L43
L48:
	.dbline 240
;    }
L45:
	.dbline 235
	subi R20,255  ; offset = 1
	sbci R21,255
	subi R22,255  ; offset = 1
	sbci R23,255
L47:
	.dbline 235
	ldd R0,y+8
	ldd R1,y+9
	cp R20,R0
	cpc R21,R1
	brlo L44
X14:
	.dbline 241
;    return 0;
	clr R16
	clr R17
	.dbline -2
L43:
	.dbline 0 ; func end
	xjmp pop_xgsetF03C
	.dbsym r val 12 I
	.dbsym r ix 20 i
	.dbsym l length 8 i
	.dbsym r data 10 pc
	.dbsym r address 22 i
	.dbend
; }
