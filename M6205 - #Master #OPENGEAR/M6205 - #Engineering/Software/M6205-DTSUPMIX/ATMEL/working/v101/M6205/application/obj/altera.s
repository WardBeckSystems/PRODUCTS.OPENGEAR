	.module altera.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\application\altera.c
	.dbfunc s alteraRWRegByte _alteraRWRegByte fc
;             ix -> R22
;          idata -> R20
;          odata -> R16
	.even
_alteraRWRegByte:
	st -y,R20
	st -y,R22
	.dbline -1
	.dbline 52
; /*******************************************************************************
;  * FILENAME:
;  *    altera.c
;  *
;  * PROJECT:
;  *    M6205
;  *
;  * FILE DESCRIPTION:
;  *    Altera FPGA - Signal Registry Interface.
;  *
;  * REVISION HISTORY:
;  *    Glenn Greig (24 August 2010)
;  *       Created.
;  *    Glenn Greig (24 October 2010)
;  *       Most of this file is now obsolete.
;  *       The only functions still used are:
;  *         isAlteraReady(), disableAltera(), enableAltera().
;  ******************************************************************************/
; 
; #include <ioCAN128v.h>
; #include <macros.h>
; 
; #include "altera.h"
; #include "util.h"
; 
; // Altera FPGA reset, M6205 Issue 5
; #define ALTERA_RESET_PORT  PORTG
; #define ALTERA_RESET_DDR   DDRG
; #define ALTERA_RESET_PIN   BIT3
; 
; // Altera FPGA program done, M6205 Issue 5
; #define ALTERA_READY_PORT  PING
; #define ALTERA_READY_DDR   DDRG
; #define ALTERA_READY_PIN   BIT4
; 
; // FPGA registry IO pins for M6205 Issue 5
; #define ALTERA_FSYNCH_LOW    PORTF &= ~BIT3
; #define ALTERA_FSYNCH_HIGH   PORTF |= BIT3
; 
; #define ALTERA_CLOCK_LOW     PORTB &= ~BIT4      
; #define ALTERA_CLOCK_HIGH    PORTB |= BIT4
; #define ALTERA_WRITE_LOW     PORTB &= ~BIT5
; #define ALTERA_WRITE_HIGH    PORTB |= BIT5
; #define ALTERA_DATA_READ     PINB & BIT6
; 
; #define BIT_COUNTER     8
; 
; /**
;  *  single byte read/write to the fpga.
;  */
; static uint8 alteraRWRegByte(uint8 odata)
; {
	.dbline 54
;    uint8 ix;
;    uint8 idata = 0;
	clr R20
	.dbline 56
; 
;    for (ix = 0; ix < 8; ix++)
	clr R22
	xjmp L5
L2:
	.dbline 57
;    {
	.dbline 59
;       // clock out data on leading edge, MSB first
;       if ((odata & BIT7) != 0)
	sbrs R16,7
	rjmp L6
X0:
	.dbline 60
;          ALTERA_WRITE_HIGH;
	sbi 0x5,5
	xjmp L7
L6:
	.dbline 62
;       else
;          ALTERA_WRITE_LOW;
	cbi 0x5,5
L7:
	.dbline 64
; 
;       odata <<= 1;
	lsl R16
	.dbline 71
; 
;       // DEBUG: should cycle the clock here
;       // ALTERA_CLOCK_HIGH;
;       // ALTERA_CLOCK_LOW;
; 
;       // clock in data following trailing edge, MSB first
;       idata <<= 1;
	lsl R20
	.dbline 72
;       if ((ALTERA_DATA_READ) != 0)
	sbis 0x3,6
	rjmp L8
X1:
	.dbline 73
;          idata |= 0x01;
	ori R20,1
	xjmp L9
L8:
	.dbline 75
;       else
;          idata |= 0x00;
L9:
	.dbline 78
; 
;       // DEBUG: but it seems we have to do it here...
;       ALTERA_CLOCK_HIGH;
	sbi 0x5,4
	.dbline 79
;       ALTERA_CLOCK_LOW;
	cbi 0x5,4
	.dbline 80
;    }
L3:
	.dbline 56
	inc R22
L5:
	.dbline 56
	cpi R22,8
	brlo L2
X2:
	.dbline 81
;    return idata;
	mov R16,R20
	.dbline -2
L1:
	.dbline 0 ; func end
	ld R22,y+
	ld R20,y+
	ret
	.dbsym r ix 22 c
	.dbsym r idata 20 c
	.dbsym r odata 16 c
	.dbend
	.dbfunc e alteraSwapSignalReg _alteraSwapSignalReg fV
;           last -> R14,R15
;             ix -> R20,R21
;         insize -> R22,R23
;         inbuff -> R12,R13
;        outsize -> R10,R11
;        outbuff -> y+10
	.even
_alteraSwapSignalReg::
	xcall push_arg4
	xcall push_xgsetF0FC
	movw R10,R18
	ldd R12,y+14
	ldd R13,y+15
	ldd R22,y+16
	ldd R23,y+17
	.dbline -1
	.dbline 89
; }
; 
; /**
;  *  simultaneous read/write of the entire signal registry
;  *  2010/10/24 - deprecated - this interface is no longer used
;  */
; void alteraSwapSignalReg(char *outbuff, int outsize, char* inbuff, int insize)
; {
	.dbline 91
;    uint16 ix;
;    int last = (insize < outsize ? insize : outsize);
	cp R22,R10
	cpc R23,R11
	brge L11
X3:
	movw R14,R22
	xjmp L12
L11:
	movw R14,R10
L12:
	.dbline 94
;    
;    // make sure pins are confugured correctly
;    alteraInitRegIO();
	xcall _alteraInitRegIO
	.dbline 97
; 
;    // pulse the sync line high   
;    ALTERA_FSYNCH_HIGH;
	sbi 0x11,3
	.dbline 98
;    NOP();
	nop
	.dbline 99
;    ALTERA_FSYNCH_LOW;
	cbi 0x11,3
	.dbline 102
;  
;    // do a bidirectional transfer for overlapping bytes   
;    for (ix = 0; ix < last; ix++)
	clr R20
	clr R21
	xjmp L16
L13:
	.dbline 103
;    {
	.dbline 104
;       inbuff[ix] = alteraRWRegByte(outbuff[ix]);
	movw R30,R20
	ldd R0,y+10
	ldd R1,y+11
	add R30,R0
	adc R31,R1
	ldd R16,z+0
	xcall _alteraRWRegByte
	movw R30,R20
	add R30,R12
	adc R31,R13
	std z+0,R16
	.dbline 105
;       WDR();
	wdr
	.dbline 106
;    }
L14:
	.dbline 102
	subi R20,255  ; offset = 1
	sbci R21,255
L16:
	.dbline 102
	cp R20,R14
	cpc R21,R15
	brlo L13
X4:
	.dbline 109
; 
;    // single-direction transfer if insize > outsize   
;    for (ix = last; ix < insize; ix++)
	movw R20,R14
	xjmp L20
L17:
	.dbline 110
;    {
	.dbline 111
;       inbuff[ix] = alteraRWRegByte(0);
	clr R16
	xcall _alteraRWRegByte
	movw R30,R20
	add R30,R12
	adc R31,R13
	std z+0,R16
	.dbline 112
;       WDR();
	wdr
	.dbline 113
;    }
L18:
	.dbline 109
	subi R20,255  ; offset = 1
	sbci R21,255
L20:
	.dbline 109
	cp R20,R22
	cpc R21,R23
	brlo L17
X5:
	.dbline 116
; 
;    // single-direction transfer if insize < outsize   
;    for (ix = last; ix < outsize; ix++)
	movw R20,R14
	xjmp L24
L21:
	.dbline 117
;    {
	.dbline 118
;       alteraRWRegByte(outbuff[ix]);
	movw R30,R20
	ldd R0,y+10
	ldd R1,y+11
	add R30,R0
	adc R31,R1
	ldd R16,z+0
	xcall _alteraRWRegByte
	.dbline 119
;       WDR();
	wdr
	.dbline 120
;    }
L22:
	.dbline 116
	subi R20,255  ; offset = 1
	sbci R21,255
L24:
	.dbline 116
	cp R20,R10
	cpc R21,R11
	brlo L21
X6:
	.dbline 123
; 
;    // leave output in known state
;    ALTERA_WRITE_LOW;
	cbi 0x5,5
	.dbline -2
L10:
	.dbline 0 ; func end
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym r last 14 I
	.dbsym r ix 20 i
	.dbsym r insize 22 I
	.dbsym r inbuff 12 pc
	.dbsym r outsize 10 I
	.dbsym l outbuff 10 pc
	.dbend
	.dbfunc e alteraSwapFullReg _alteraSwapFullReg fV
;           last -> R14,R15
;             ix -> R20,R21
;         insize -> R22,R23
;         inbuff -> R12,R13
;        outsize -> R10,R11
;        outbuff -> y+10
	.even
_alteraSwapFullReg::
	xcall push_arg4
	xcall push_xgsetF0FC
	movw R10,R18
	ldd R12,y+14
	ldd R13,y+15
	ldd R22,y+16
	ldd R23,y+17
	.dbline -1
	.dbline 132
; }
; 
; /**
;  *  simultaneous read/write of the entire signal registry
;  *  this version transfers 440 bytes
;  *  2010/10/24 - deprecated - this interface is no longer used
;  */
; void alteraSwapFullReg(char *outbuff, int outsize, char* inbuff, int insize)
; {
	.dbline 134
;    uint16 ix;
;    int last = (insize < outsize ? insize : outsize);
	cp R22,R10
	cpc R23,R11
	brge L26
X7:
	movw R14,R22
	xjmp L27
L26:
	movw R14,R10
L27:
	.dbline 137
;    
;    // make sure pins are confugured correctly
;    alteraInitRegIO();
	xcall _alteraInitRegIO
	.dbline 140
; 
;    // pulse the sync line high   
;    ALTERA_FSYNCH_HIGH;
	sbi 0x11,3
	.dbline 141
;    NOP();
	nop
	.dbline 142
;    ALTERA_FSYNCH_LOW;
	cbi 0x11,3
	.dbline 145
;  
;    // do a bidirectional transfer for overlapping bytes   
;    for (ix = 0; ix < last; ix++)
	clr R20
	clr R21
	xjmp L31
L28:
	.dbline 146
;    {
	.dbline 147
;       inbuff[ix] = alteraRWRegByte(outbuff[ix]);
	movw R30,R20
	ldd R0,y+10
	ldd R1,y+11
	add R30,R0
	adc R31,R1
	ldd R16,z+0
	xcall _alteraRWRegByte
	movw R30,R20
	add R30,R12
	adc R31,R13
	std z+0,R16
	.dbline 148
;       WDR();
	wdr
	.dbline 149
;    }
L29:
	.dbline 145
	subi R20,255  ; offset = 1
	sbci R21,255
L31:
	.dbline 145
	cp R20,R14
	cpc R21,R15
	brlo L28
X8:
	.dbline 152
; 
;    // single-direction transfer if insize > outsize   
;    for (ix = last; ix < insize; ix++)
	movw R20,R14
	xjmp L35
L32:
	.dbline 153
;    {
	.dbline 154
;       inbuff[ix] = alteraRWRegByte(0);
	clr R16
	xcall _alteraRWRegByte
	movw R30,R20
	add R30,R12
	adc R31,R13
	std z+0,R16
	.dbline 155
;       WDR();
	wdr
	.dbline 156
;    }
L33:
	.dbline 152
	subi R20,255  ; offset = 1
	sbci R21,255
L35:
	.dbline 152
	cp R20,R22
	cpc R21,R23
	brlo L32
X9:
	.dbline 159
; 
;    // single-direction transfer if insize < outsize   
;    for (ix = last; ix < outsize; ix++)
	movw R20,R14
	xjmp L39
L36:
	.dbline 160
;    {
	.dbline 161
;       alteraRWRegByte(outbuff[ix]);
	movw R30,R20
	ldd R0,y+10
	ldd R1,y+11
	add R30,R0
	adc R31,R1
	ldd R16,z+0
	xcall _alteraRWRegByte
	.dbline 162
;       WDR();
	wdr
	.dbline 163
;    }
L37:
	.dbline 159
	subi R20,255  ; offset = 1
	sbci R21,255
L39:
	.dbline 159
	cp R20,R10
	cpc R21,R11
	brlo L36
X10:
	.dbline 166
; 
;    // finish off the 440-byte transfer   
;    for (; ix < 440; ix++)
	xjmp L43
L40:
	.dbline 167
;    {
	.dbline 168
;       alteraRWRegByte(0);
	clr R16
	xcall _alteraRWRegByte
	.dbline 169
;       WDR();
	wdr
	.dbline 170
;    }
L41:
	.dbline 166
	subi R20,255  ; offset = 1
	sbci R21,255
L43:
	.dbline 166
	cpi R20,184
	ldi R30,1
	cpc R21,R30
	brlo L40
X11:
	.dbline 173
; 
;    // leave output in known state
;    ALTERA_WRITE_LOW;
	cbi 0x5,5
	.dbline -2
L25:
	.dbline 0 ; func end
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym r last 14 I
	.dbsym r ix 20 i
	.dbsym r insize 22 I
	.dbsym r inbuff 12 pc
	.dbsym r outsize 10 I
	.dbsym l outbuff 10 pc
	.dbend
	.dbfunc e alteraInitRegIO _alteraInitRegIO fV
	.even
_alteraInitRegIO::
	.dbline -1
	.dbline 181
; }
; 
; /**
;  *  initialize the io pins to talk to the altera
;  *  2010/10/24 - deprecated - this interface is no longer used
;  */
; void alteraInitRegIO(void)
; {
	.dbline 183
;    // sync signal on PF3
;    ALTERA_FSYNCH_LOW;
	cbi 0x11,3
	.dbline 184
;    DDRF |= BIT3;
	sbi 0x10,3
	.dbline 186
;    // serial clock out on PB4
;    ALTERA_CLOCK_LOW;
	cbi 0x5,4
	.dbline 187
;    DDRB |= BIT4;
	sbi 0x4,4
	.dbline 189
;    // serial data out on PB5
;    ALTERA_WRITE_LOW;
	cbi 0x5,5
	.dbline 190
;    DDRB |= BIT5;
	sbi 0x4,5
	.dbline 192
;    // serial data in on PB6 
;    DDRB &= ~BIT6;
	cbi 0x4,6
	.dbline 193
;    PORTB |= BIT6;
	sbi 0x5,6
	.dbline -2
L44:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e isAlteraReady _isAlteraReady fc
	.even
_isAlteraReady::
	.dbline -1
	.dbline 200
; }
; 
; /**
;  *  take the fpga out of reset
;  */
; uint8 isAlteraReady(void)
; {
	.dbline 201
;    return ALTERA_READY_PORT & ALTERA_READY_PIN;
	in R16,0x12
	andi R16,16
	.dbline -2
L45:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e enableAltera _enableAltera fV
	.even
_enableAltera::
	.dbline -1
	.dbline 208
; }
; 
; /**
;  *  take the fpga out of reset
;  */
; void enableAltera(void)
; {
	.dbline 209
;    ALTERA_RESET_PORT |= ALTERA_RESET_PIN;
	sbi 0x14,3
	.dbline 210
;    ALTERA_RESET_DDR  |= ALTERA_RESET_PIN;
	sbi 0x13,3
	.dbline -2
L46:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e disableAltera _disableAltera fV
	.even
_disableAltera::
	.dbline -1
	.dbline 217
; }
; 
; /**
;  *  put the Altera fpga in reset
;  */
; void disableAltera(void)
; {
	.dbline 218
;    ALTERA_RESET_PORT &= ~ALTERA_RESET_PIN;
	cbi 0x14,3
	.dbline 219
;    ALTERA_RESET_DDR  |= ALTERA_RESET_PIN;
	sbi 0x13,3
	.dbline -2
L47:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e resetAltera _resetAltera fV
;          delay -> R10,R11
	.even
_resetAltera::
	st -y,R10
	st -y,R11
	movw R10,R16
	.dbline -1
	.dbline 226
; }
; 
; /**
;  *  put the Altera fpga in reset for the specified delay
;  */
; void resetAltera(unsigned int delay)
; {
	.dbline 227
;    disableAltera();
	xcall _disableAltera
	.dbline 228
;    wait(delay);
	movw R16,R10
	xcall _wait
	.dbline 229
;    enableAltera();
	xcall _enableAltera
	.dbline -2
L48:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r delay 10 i
	.dbend
; }
; 
