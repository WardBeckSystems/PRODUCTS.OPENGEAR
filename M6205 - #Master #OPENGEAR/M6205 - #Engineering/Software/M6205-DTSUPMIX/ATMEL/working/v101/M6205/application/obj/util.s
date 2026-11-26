	.module util.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\application\util.c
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
	.dbfunc e INVERT_DATA _INVERT_DATA fc
;           data -> R16
	.even
_INVERT_DATA::
	.dbline -1
	.dbline 48
; }
; 
;    
; 
; /**
;  *  return the bitwise inverse of the data
;  */
; unsigned char INVERT_DATA(unsigned char data)
; {
	.dbline 49
;    return data ^ 0xFF;
	ldi R24,255
	ldi R25,0
	mov R2,R16
	clr R3
	eor R2,R24
	eor R3,R25
	mov R16,R2
	.dbline -2
L10:
	.dbline 0 ; func end
	ret
	.dbsym r data 16 c
	.dbend
	.dbfunc e INVERT_INT_DATA _INVERT_INT_DATA fi
;           data -> R16,R17
	.even
_INVERT_INT_DATA::
	.dbline -1
	.dbline 56
; }  
; 
; /**
;  *  return the bitwise inverse of the data
;  */
; unsigned int INVERT_INT_DATA(unsigned int data)
; {
	.dbline 57
;    return data ^ 0xFFFF;
	ldi R24,65535
	ldi R25,255
	eor R16,R24
	eor R17,R25
	.dbline -2
L11:
	.dbline 0 ; func end
	ret
	.dbsym r data 16 i
	.dbend
	.dbfunc e MIRROR _MIRROR fc
;          odata -> R20
;             ix -> R22
;           data -> R16
	.even
_MIRROR::
	st -y,R20
	st -y,R22
	.dbline -1
	.dbline 64
; }  
; 
; /**
;  *  reverse the bits of a byte
;  */
; unsigned char MIRROR(unsigned char data)
; {
	.dbline 65
;    unsigned char odata = 0;
	clr R20
	.dbline 68
;    unsigned char ix;
;    
;    for (ix = 0; ix < 8; ix++)
	clr R22
	xjmp L16
L13:
	.dbline 69
;    {
	.dbline 70
;       odata <<= 1;
	lsl R20
	.dbline 71
;       if ((data & 0x01) != 0)
	sbrs R16,0
	rjmp L17
X2:
	.dbline 72
;          odata |= 0x01;
	ori R20,1
L17:
	.dbline 73
;       data >>= 1;
	lsr R16
	.dbline 74
;    }
L14:
	.dbline 68
	inc R22
L16:
	.dbline 68
	cpi R22,8
	brlo L13
X3:
	.dbline 75
;    return odata;
	mov R16,R20
	.dbline -2
L12:
	.dbline 0 ; func end
	ld R22,y+
	ld R20,y+
	ret
	.dbsym r odata 20 c
	.dbsym r ix 22 c
	.dbsym r data 16 c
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
	xjmp L21
L20:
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
	brsh L23
X4:
	.dbline 92
;          last = count;
	movw R22,R10
L23:
	.dbline 94
;          
;       cprintf("%04x  ", addr + ix);
	ldd R18,y+8
	ldd R19,y+9
	add R18,R20
	adc R19,R21
	ldi R16,<L25
	ldi R17,>L25
	xcall _cprintf
	xjmp L27
L26:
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
	brne L29
X5:
	.dbline 98
;             cprintf("  ");
	ldi R16,<L31
	ldi R17,>L31
	xcall _cprintf
L29:
	.dbline 99
;          cprintf(" %02x", data[ix]);
	movw R30,R20
	add R30,R12
	adc R31,R13
	ldd R18,z+0
	clr R19
	ldi R16,<L32
	ldi R17,>L32
	xcall _cprintf
	.dbline 100
;          ix++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 101
;       }
L27:
	.dbline 95
	cp R20,R22
	cpc R21,R23
	brlo L26
X6:
	.dbline 102
;       cprintf("\n");
	ldi R16,<L33
	ldi R17,>L33
	xcall _cprintf
	.dbline 103
;    }
L21:
	.dbline 87
	cp R20,R10
	cpc R21,R11
	brlo L20
X7:
	.dbline -2
L19:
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
	xjmp L36
L35:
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
	brsh L38
X8:
	.dbline 116
;          last = count;
	movw R22,R10
L38:
	.dbline 118
;          
;       cprintf("%04x  ", addr + ix);
	ldd R18,y+8
	ldd R19,y+9
	add R18,R20
	adc R19,R21
	ldi R16,<L25
	ldi R17,>L25
	xcall _cprintf
	xjmp L41
L40:
	.dbline 120
;       while (ix < last)
;       {
	.dbline 121
;          if (ix % 2 == 0)
	sbrc R20,0
	rjmp L43
X9:
	.dbline 122
;             cprintf(" ");
	ldi R16,<L45
	ldi R17,>L45
	xcall _cprintf
L43:
	.dbline 123
;          cprintf(" %04x", data[ix]);
	movw R30,R20
	lsl R30
	rol R31
	add R30,R12
	adc R31,R13
	ldd R18,z+0
	ldd R19,z+1
	ldi R16,<L46
	ldi R17,>L46
	xcall _cprintf
	.dbline 124
;          ix++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 125
;       }
L41:
	.dbline 119
	cp R20,R22
	cpc R21,R23
	brlo L40
X10:
	.dbline 126
;       cprintf("\n");
	ldi R16,<L33
	ldi R17,>L33
	xcall _cprintf
	.dbline 127
;    }
L36:
	.dbline 111
	cp R20,R10
	cpc R21,R11
	brlo L35
X11:
	.dbline -2
L34:
	.dbline 0 ; func end
	xjmp pop_xgsetF03C
	.dbsym r last 22 i
	.dbsym r ix 20 i
	.dbsym l addr 8 i
	.dbsym r count 10 i
	.dbsym r data 12 pi
	.dbend
	.area lit(rom, con, rel)
L46:
	.byte 32,37,48,52,'x,0
L45:
	.byte 32,0
L33:
	.byte 10,0
L32:
	.byte 32,37,48,50,'x,0
L31:
	.byte 32,32,0
L25:
	.byte 37,48,52,'x,32,32,0
; }
; 
