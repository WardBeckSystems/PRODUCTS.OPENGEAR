	.module util.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\application\util.c
	.dbfunc e wait _wait fV
;          delay -> R16,R17
	.even
_wait::
	.dbline -1
	.dbline 24
; /*******************************************************************************
;  * FILENAME:
;  *    util.c
;  *
;  * PROJECT:
;  *    M6205 3G
;  *
;  * FILE DESCRIPTION:
;  *    This is a collection of utility functions.
;  *
;  * REVISION HISTORY:
;  *    Glenn Greig (24 August 2010)
;  *       Adapted from WBS source.
;  ******************************************************************************/
; 
; #include <ioCAN128v.h>
; #include <macros.h>
; #include <stdio.h>
; #include "util.h"
; #include "common/clock.h"
; 
; /** wait for a little while */
; void wait(unsigned int delay)
; {
	xjmp L4
L3:
	.dbline 26
;    while(delay)
;    {
	.dbline 27
;       WDR();
	wdr
	.dbline 28
;       delay--;
	subi R16,1
	sbci R17,0
	.dbline 29
;    }
L4:
	.dbline 25
	cpi R16,0
	cpc R16,R17
	brne L3
X0:
	.dbline -2
L2:
	.dbline 0 ; func end
	ret
	.dbsym r delay 16 i
	.dbend
	.dbfunc e waitMillis _waitMillis fV
;          start -> R10,R11
;          delay -> R12,R13
	.even
_waitMillis::
	xcall push_xgset003C
	movw R12,R16
	.dbline -1
	.dbline 36
; }
; 
; /**
;  * wait for the specified number of milliseconds
;   */
; void waitMillis(unsigned int delay)
; {
	.dbline 37
;    uint16 start = getTickCount();
	xcall _getTickCount
	movw R10,R16
	xjmp L8
L7:
	.dbline 39
;    while (getTickCount() - start < delay)
;       WDR();
	wdr
L8:
	.dbline 38
	xcall _getTickCount
	movw R2,R16
	sub R2,R10
	sbc R3,R11
	cp R2,R12
	cpc R3,R13
	brlo L7
X1:
	.dbline -2
L6:
	.dbline 0 ; func end
	xjmp pop_xgset003C
	.dbsym r start 10 i
	.dbsym r delay 12 i
	.dbend
	.dbfunc e displayByteReg _displayByteReg fV
;           last -> R22,R23
;             ix -> R20,R21
;           addr -> y+8
;          count -> R10,R11
;           data -> R12,R13
	.even
_displayByteReg::
	xcall push_xgsetF03C
	movw R10,R18
	movw R12,R16
	.dbline -1
	.dbline 84
; }
; 
;    
; 
; /**
;  *  return the bitwise inverse of the data
;  */
; /*Ali-Rem Start unsigned char INVERT_DATA(unsigned char data)
; {
;    return data ^ 0xFF;
; }  //Ali-Rem End */
; 
; /**
;  *  return the bitwise inverse of the data
;  */
; /* Ali-Rem Start unsigned int INVERT_INT_DATA(unsigned int data)
; {
;    return data ^ 0xFFFF;
; }  //Ali-Rem End */
; 
; /**
;  *  reverse the bits of a byte
;  */
; /*Ali-Rem Start unsigned char MIRROR(unsigned char data)
; {
;    unsigned char odata = 0;
;    unsigned char ix;
;    
;    for (ix = 0; ix < 8; ix++)
;    {
;       odata <<= 1;
;       if ((data & 0x01) != 0)
;          odata |= 0x01;
;       data >>= 1;
;    }
;    return odata;
; } //Ali-Rem End */
; 
; /**********************************************/
; /* static helper functions                    */
; /**********************************************/
; 
; /** display an array of 8-bit register values in standard form */
; void displayByteReg(uint8 *data, uint16 count, uint16 addr)
; {
	.dbline 85
;    uint16 ix = 0;
	clr R20
	clr R21
	xjmp L12
L11:
	.dbline 88
;    uint16 last;
;    while (ix < count)
;    {
	.dbline 90
;       // print 16 bytes per line
;       last = ix + 16;
	movw R22,R20
	subi R22,240  ; offset = 16
	sbci R23,255
	.dbline 91
;       if (last > count)
	cp R10,R22
	cpc R11,R23
	brsh L14
X2:
	.dbline 92
;          last = count;
	movw R22,R10
L14:
	.dbline 94
;          
;       cprintf("%04x  ", addr + ix);
	ldd R18,y+8
	ldd R19,y+9
	add R18,R20
	adc R19,R21
	ldi R16,<L16
	ldi R17,>L16
	xcall _cprintf
	xjmp L18
L17:
	.dbline 96
;       while (ix < last)
;       {
	.dbline 97
;          if (ix % 4 == 0)
	movw R24,R20
	andi R24,3
	andi R25,0
	cpi R24,0
	cpc R24,R25
	brne L20
X3:
	.dbline 98
;             cprintf("  ");
	ldi R16,<L22
	ldi R17,>L22
	xcall _cprintf
L20:
	.dbline 99
;          cprintf(" %02x", data[ix]);
	movw R30,R20
	add R30,R12
	adc R31,R13
	ldd R18,z+0
	clr R19
	ldi R16,<L23
	ldi R17,>L23
	xcall _cprintf
	.dbline 100
;          ix++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 101
;       }
L18:
	.dbline 95
	cp R20,R22
	cpc R21,R23
	brlo L17
X4:
	.dbline 102
;       cprintf("\n");
	ldi R16,<L24
	ldi R17,>L24
	xcall _cprintf
	.dbline 103
;    }
L12:
	.dbline 87
	cp R20,R10
	cpc R21,R11
	brlo L11
X5:
	.dbline -2
L10:
	.dbline 0 ; func end
	xjmp pop_xgsetF03C
	.dbsym r last 22 i
	.dbsym r ix 20 i
	.dbsym l addr 8 i
	.dbsym r count 10 i
	.dbsym r data 12 pc
	.dbend
	.dbfunc e displayWordReg _displayWordReg fV
;           last -> R22,R23
;             ix -> R20,R21
;           addr -> y+8
;          count -> R10,R11
;           data -> R12,R13
	.even
_displayWordReg::
	xcall push_xgsetF03C
	movw R10,R18
	movw R12,R16
	.dbline -1
	.dbline 108
; }
; 
; /** display an array of 16-bit register values in standard form */
; void displayWordReg(uint16 *data, uint16 count, uint16 addr)
; {
	.dbline 109
;    uint16 ix = 0;
	clr R20
	clr R21
	xjmp L27
L26:
	.dbline 112
;    uint16 last;
;    while (ix < count)
;    {
	.dbline 114
;       // print 8 words per line
;       last = ix + 8;
	movw R22,R20
	subi R22,248  ; offset = 8
	sbci R23,255
	.dbline 115
;       if (last > count)
	cp R10,R22
	cpc R11,R23
	brsh L29
X6:
	.dbline 116
;          last = count;
	movw R22,R10
L29:
	.dbline 118
;          
;       cprintf("%04x  ", addr + ix);
	ldd R18,y+8
	ldd R19,y+9
	add R18,R20
	adc R19,R21
	ldi R16,<L16
	ldi R17,>L16
	xcall _cprintf
	xjmp L32
L31:
	.dbline 120
;       while (ix < last)
;       {
	.dbline 121
;          if (ix % 2 == 0)
	sbrc R20,0
	rjmp L34
X7:
	.dbline 122
;             cprintf(" ");
	ldi R16,<L36
	ldi R17,>L36
	xcall _cprintf
L34:
	.dbline 123
;          cprintf(" %04x", data[ix]);
	movw R30,R20
	lsl R30
	rol R31
	add R30,R12
	adc R31,R13
	ldd R18,z+0
	ldd R19,z+1
	ldi R16,<L37
	ldi R17,>L37
	xcall _cprintf
	.dbline 124
;          ix++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 125
;       }
L32:
	.dbline 119
	cp R20,R22
	cpc R21,R23
	brlo L31
X8:
	.dbline 126
;       cprintf("\n");
	ldi R16,<L24
	ldi R17,>L24
	xcall _cprintf
	.dbline 127
;    }
L27:
	.dbline 111
	cp R20,R10
	cpc R21,R11
	brlo L26
X9:
	.dbline -2
L25:
	.dbline 0 ; func end
	xjmp pop_xgsetF03C
	.dbsym r last 22 i
	.dbsym r ix 20 i
	.dbsym l addr 8 i
	.dbsym r count 10 i
	.dbsym r data 12 pi
	.dbend
	.area lit(rom, con, rel)
L37:
	.byte 32,37,48,52,'x,0
L36:
	.byte 32,0
L24:
	.byte 10,0
L23:
	.byte 32,37,48,50,'x,0
L22:
	.byte 32,32,0
L16:
	.byte 37,48,52,'x,32,32,0
; }
; 
