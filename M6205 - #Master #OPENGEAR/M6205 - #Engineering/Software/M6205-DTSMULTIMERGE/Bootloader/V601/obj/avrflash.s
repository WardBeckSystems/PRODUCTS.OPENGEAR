	.module avrflash.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSMULTIMERGE\ATMEL\Bootloader\V601\common\avrflash.c
	.dbfunc e flashReadPage _flashReadPage fpc
;      saveRAMPZ -> R10
;           data -> R12,R13
;             ix -> R20,R21
;         buffer -> R18,R19
;           page -> R16,R17
	.even
_flashReadPage::
	xcall push_xgset303C
	.dbline -1
	.dbline 58
; // Filename: avrflash.c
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
; // $Revision: 1.1 $ $Date: 2009/05/08 16:00:40 $                            
; //                                                                          
; // Description:
; //      Functions to read and write flash on the AVR.
; //      Low level support is provided by flashdrv.s.
; 
; 
; #include <ioCAN128v.h>
; #include <macros.h>
; #include <string.h>
; 
; #include "common/types.h"
; #include "common/avrflash.h"
; #include "common/flashdrv.h"
; 
; /**
;  * read the specified 256-byte page from flash into the buffer
;  */
; unsigned char* flashReadPage(unsigned int page, unsigned char* buffer)
; {
	.dbline 59
;    unsigned char saveRAMPZ = RAMPZ;
	in R10,0x3b
	.dbline 60
;    const unsigned char *data = (const unsigned char *) (page << 8);
	movw R12,R16
	mov R13,R12
	clr R12
	.dbline 63
;    unsigned int ix;  // loop counter
;    
;    if (buffer)
	cpi R18,0
	cpc R18,R19
	breq L2
X0:
	.dbline 64
;    {
	.dbline 65
;       RAMPZ = (page >> 8) & 0x01;
	movw R24,R16
	mov R24,R25
	clr R25
	andi R24,1
	andi R25,0
	out 0x3b,R24
	.dbline 66
;       for (ix = 0; ix < FLASH_PAGE; ix++)
	clr R20
	clr R21
	xjmp L7
L4:
	.dbline 67
;       {
	.dbline 68
;          buffer[ix] = data[ix];
	movw R30,R20
	add R30,R12
	adc R31,R13
	elpm R2,Z
	movw R30,R20
	add R30,R18
	adc R31,R19
	std z+0,R2
	.dbline 69
;       }
L5:
	.dbline 66
	subi R20,255  ; offset = 1
	sbci R21,255
L7:
	.dbline 66
	cpi R20,0
	ldi R30,1
	cpc R21,R30
	brlo L4
X1:
	.dbline 70
;       RAMPZ = saveRAMPZ;
	out 0x3b,R10
	.dbline 71
;    }
L2:
	.dbline 72
;    return buffer;
	movw R16,R18
	.dbline -2
L1:
	.dbline 0 ; func end
	xjmp pop_xgset303C
	.dbsym r saveRAMPZ 10 c
	.dbsym r data 12 pkc
	.dbsym r ix 20 i
	.dbsym r buffer 18 pc
	.dbsym r page 16 i
	.dbend
	.dbfunc e flashErasePage _flashErasePage fV
;           page -> R20,R21
	.even
_flashErasePage::
	st -y,R20
	st -y,R21
	movw R20,R16
	.dbline -1
	.dbline 77
; }
; 
; /** erase the flash page containing the specified address */
; void flashErasePage(unsigned int page)
; {
	.dbline 78
;    flashProgram(page << 8, (page & 0xff00) | BIT(PGERS) | BIT(SPMEN));              
	movw R18,R20
	andi R18,0
	ori R18,3
	movw R16,R20
	mov R17,R16
	clr R16
	xcall _flashProgram
	.dbline -2
L8:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r page 20 i
	.dbend
	.dbfunc e flashStorePage _flashStorePage fV
;           page -> R20,R21
	.even
_flashStorePage::
	st -y,R20
	st -y,R21
	movw R20,R16
	.dbline -1
	.dbline 83
; }
;  
; /** store the flash page containing the specified address */
; void flashStorePage(unsigned int page)
; {
	.dbline 84
;    flashProgram(page << 8, (page & 0xff00) | BIT(PGWRT) | BIT(SPMEN));              
	movw R18,R20
	andi R18,0
	ori R18,5
	movw R16,R20
	mov R17,R16
	clr R16
	xcall _flashProgram
	.dbline -2
L9:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r page 20 i
	.dbend
	.dbfunc e flashEnableRWW _flashEnableRWW fV
	.even
_flashEnableRWW::
	.dbline -1
	.dbline 89
; }
;  
; /** enable flash reads from the application area */
; void flashEnableRWW(void)
; {
	.dbline 90
;    flashProgram(0x00, BIT(RWWSRE)|BIT(SPMEN));
	ldi R18,17
	ldi R19,0
	clr R16
	clr R17
	xcall _flashProgram
	.dbline -2
L10:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e flashWritePage _flashWritePage fV
;           buff -> y+2
;      saveRAMPZ -> R12
;           dest -> R22,R23
;            src -> R14,R15
;             ix -> R20,R21
;            len -> R20,R21
;           data -> R12,R13
;           page -> R10,R11
	.even
_flashWritePage::
	xcall push_xgsetF0FC
	movw R12,R18
	movw R10,R16
	sbiw R28,63
	sbiw R28,63
	sbiw R28,63
	sbiw R28,63
	sbiw R28,6  ; offset = 258
	movw R30,R28
	subi R30,244  ; addi 268
	sbci R31,254
	ldd R20,z+0
	ldd R21,z+1
	.dbline -1
	.dbline 97
; }
; 
; /**
;  *  write len bytes from data to dest
;  */
; void flashWritePage(unsigned int page, unsigned char* data, int len)
; {
	.dbline 99
;    int ix;  // loop counter
;    unsigned int dest = page << 8;
	movw R22,R10
	mov R23,R22
	clr R22
	.dbline 101
;    unsigned char buff[FLASH_PAGE];
;    unsigned char *src = data;
	movw R14,R12
	.dbline 105
;    unsigned char saveRAMPZ;
;    
;    // make sure we have real data
;    if (!data)
	tst R14
	brne L12
	tst R15
	brne L12
X2:
	.dbline 106
;       return;
	xjmp L11
L12:
	.dbline 109
; 
;    // if writing less than a full page, read the current page first
;    if (len < FLASH_PAGE)
	cpi R20,0
	ldi R30,1
	cpc R21,R30
	brge L14
X3:
	.dbline 110
;    {
	.dbline 111
;       flashReadPage(page, buff);
	movw R18,R28
	subi R18,254  ; offset = 2
	sbci R19,255
	movw R16,R10
	xcall _flashReadPage
	.dbline 112
;       memcpy(buff, data,  len);
	std y+1,R21
	std y+0,R20
	movw R18,R12
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _memcpy
	.dbline 113
;       src = buff;
	movw R24,R28
	adiw R24,2
	movw R14,R24
	.dbline 114
;    }
L14:
	.dbline 116
; 
;    saveRAMPZ = RAMPZ;
	in R12,0x3b
	.dbline 117
;    RAMPZ = (page >> 8) & 0x01;
	movw R24,R10
	mov R24,R25
	clr R25
	andi R24,1
	andi R25,0
	out 0x3b,R24
	.dbline 120
; 
;    // copy all the data into the temp buffer
;    for (ix = 0; ix < FLASH_PAGE; ix += 2)
	clr R20
	clr R21
L16:
	.dbline 121
;    {
	.dbline 122
;       flashFillBuffer(dest + ix, *(unsigned int*) (src + ix));
	movw R30,R20
	add R30,R14
	adc R31,R15
	ldd R18,z+0
	ldd R19,z+1
	movw R16,R22
	add R16,R20
	adc R17,R21
	xcall _flashFillBuffer
	.dbline 123
;    }
L17:
	.dbline 120
	subi R20,254  ; offset = 2
	sbci R21,255
	.dbline 120
	cpi R20,0
	ldi R30,1
	cpc R21,R30
	brlt L16
X4:
	.dbline 124
;    RAMPZ = saveRAMPZ;
	out 0x3b,R12
	.dbline 127
; 
;    // erase the page and write the new one
;    flashErasePage(page);
	movw R16,R10
	xcall _flashErasePage
	.dbline 128
;    flashStorePage(page);
	movw R16,R10
	xcall _flashStorePage
	.dbline 131
;    
;    // enable the RWW section
;    flashEnableRWW(); 
	xcall _flashEnableRWW
	.dbline -2
L11:
	.dbline 0 ; func end
	adiw R28,63
	adiw R28,63
	adiw R28,63
	adiw R28,63
	adiw R28,6  ; offset = 258
	xjmp pop_xgsetF0FC
	.dbsym l buff 2 A[256:256]c
	.dbsym r saveRAMPZ 12 c
	.dbsym r dest 22 i
	.dbsym r src 14 pc
	.dbsym r ix 20 I
	.dbsym r len 20 I
	.dbsym r data 12 pc
	.dbsym r page 10 i
	.dbend
; }
