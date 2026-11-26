	.module altera.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\application\altera.c
	.dbfunc e isAlteraReady _isAlteraReady fc
	.even
_isAlteraReady::
	.dbline -1
	.dbline 200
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
; /*Ali-Rem Start static uint8 alteraRWRegByte(uint8 odata)
; {
;    uint8 ix;
;    uint8 idata = 0;
; 
;    for (ix = 0; ix < 8; ix++)
;    {
;       // clock out data on leading edge, MSB first
;       if ((odata & BIT7) != 0)
;          ALTERA_WRITE_HIGH;
;       else
;          ALTERA_WRITE_LOW;
; 
;       odata <<= 1;
; 
;       // DEBUG: should cycle the clock here
;       // ALTERA_CLOCK_HIGH;
;       // ALTERA_CLOCK_LOW;
; 
;       // clock in data following trailing edge, MSB first
;       idata <<= 1;
;       if ((ALTERA_DATA_READ) != 0)
;          idata |= 0x01;
;       else
;          idata |= 0x00;
; 
;       // DEBUG: but it seems we have to do it here...
;       ALTERA_CLOCK_HIGH;
;       ALTERA_CLOCK_LOW;
;    }
;    return idata;
; } //Ali-Rem End */
; 
; /**
;  *  simultaneous read/write of the entire signal registry
;  *  2010/10/24 - deprecated - this interface is no longer used
;  */
; /* Ali-Rem Start void alteraSwapSignalReg(char *outbuff, int outsize, char* inbuff, int insize)
; {
;    uint16 ix;
;    int last = (insize < outsize ? insize : outsize);
;    
;    // make sure pins are confugured correctly
;    alteraInitRegIO();
; 
;    // pulse the sync line high   
;    ALTERA_FSYNCH_HIGH;
;    NOP();
;    ALTERA_FSYNCH_LOW;
;  
;    // do a bidirectional transfer for overlapping bytes   
;    for (ix = 0; ix < last; ix++)
;    {
;       inbuff[ix] = alteraRWRegByte(outbuff[ix]);
;       WDR();
;    }
; 
;    // single-direction transfer if insize > outsize   
;    for (ix = last; ix < insize; ix++)
;    {
;       inbuff[ix] = alteraRWRegByte(0);
;       WDR();
;    }
; 
;    // single-direction transfer if insize < outsize   
;    for (ix = last; ix < outsize; ix++)
;    {
;       alteraRWRegByte(outbuff[ix]);
;       WDR();
;    }
; 
;    // leave output in known state
;    ALTERA_WRITE_LOW;
; } //Ali-Rem End */
; 
; /**
;  *  simultaneous read/write of the entire signal registry
;  *  this version transfers 440 bytes
;  *  2010/10/24 - deprecated - this interface is no longer used
;  */
; /*Ali-Rem Start void alteraSwapFullReg(char *outbuff, int outsize, char* inbuff, int insize)
; {
;    uint16 ix;
;    int last = (insize < outsize ? insize : outsize);
;    
;    // make sure pins are confugured correctly
;    alteraInitRegIO();
; 
;    // pulse the sync line high   
;    ALTERA_FSYNCH_HIGH;
;    NOP();
;    ALTERA_FSYNCH_LOW;
;  
;    // do a bidirectional transfer for overlapping bytes   
;    for (ix = 0; ix < last; ix++)
;    {
;       inbuff[ix] = alteraRWRegByte(outbuff[ix]);
;       WDR();
;    }
; 
;    // single-direction transfer if insize > outsize   
;    for (ix = last; ix < insize; ix++)
;    {
;       inbuff[ix] = alteraRWRegByte(0);
;       WDR();
;    }
; 
;    // single-direction transfer if insize < outsize   
;    for (ix = last; ix < outsize; ix++)
;    {
;       alteraRWRegByte(outbuff[ix]);
;       WDR();
;    }
; 
;    // finish off the 440-byte transfer   
;    for (; ix < 440; ix++)
;    {
;       alteraRWRegByte(0);
;       WDR();
;    }
; 
;    // leave output in known state
;    ALTERA_WRITE_LOW;
; } //Ali-Rem End */
; 
; /**
;  *  initialize the io pins to talk to the altera
;  *  2010/10/24 - deprecated - this interface is no longer used
;  */
; /*Ali-Rem Start void alteraInitRegIO(void)
; {
;    // sync signal on PF3
;    ALTERA_FSYNCH_LOW;
;    DDRF |= BIT3;
;    // serial clock out on PB4
;    ALTERA_CLOCK_LOW;
;    DDRB |= BIT4;
;    // serial data out on PB5
;    ALTERA_WRITE_LOW;
;    DDRB |= BIT5;
;    // serial data in on PB6 
;    DDRB &= ~BIT6;
;    PORTB |= BIT6;
; } //Ali-Rem End */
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
L1:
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
L2:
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
L3:
	.dbline 0 ; func end
	ret
	.dbend
; }
; 
; /**
;  *  put the Altera fpga in reset for the specified delay
;  */
; /*Ali-Rem Start void resetAltera(unsigned int delay)
; {
;    disableAltera();
;    wait(delay);
;    enableAltera();
; } //Ali-Rem End */
; 
