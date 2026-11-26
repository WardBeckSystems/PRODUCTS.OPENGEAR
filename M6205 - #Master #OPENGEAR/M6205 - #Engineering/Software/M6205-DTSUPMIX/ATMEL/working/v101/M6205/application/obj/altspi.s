	.module altspi.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\application\altspi.c
	.dbfunc s alteraRWByte _alteraRWByte fc
;             ix -> R22
;          idata -> R20
;          odata -> R16
	.even
_alteraRWByte:
	st -y,R20
	st -y,R22
	.dbline -1
	.dbline 22
; /*******************************************************************************
;  * FILENAME:
;  *    altspi.c
;  *
;  * PROJECT:
;  *    M6205
;  *
;  * FILE DESCRIPTION:
;  *    Altera Serial Peripheral Interface.
;  *
;  * REVISION HISTORY:
;  *    Glenn Greig (12 August 2010)
;  *       Created.
;  ******************************************************************************/
; 
; #include "altspi.h"
; 
; /**
;  *  single byte read/write to the fpga.
;  */
; static uint8 alteraRWByte(uint8 odata)
; {
	.dbline 24
;    uint8 ix;
;    uint8 idata = 0;
	clr R20
	.dbline 26
; 
;    for (ix = 0; ix < 8; ix++)
	clr R22
	xjmp L5
L2:
	.dbline 27
;    {
	.dbline 29
;       // clock out data on leading edge, MSB first
;       if ((odata & BIT7) != 0)
	sbrs R16,7
	rjmp L6
X0:
	.dbline 30
;          ALTERA_MOSI_HIGH;
	sbi 0xe,6
	xjmp L7
L6:
	.dbline 32
;       else
;          ALTERA_MOSI_LOW;
	cbi 0xe,6
L7:
	.dbline 34
; 
;       odata <<= 1;
	lsl R16
	.dbline 36
; 
;       ALTERA_SCLK_HIGH;
	sbi 0xe,5
	.dbline 37
;       ALTERA_SCLK_LOW;
	cbi 0xe,5
	.dbline 40
; 
;       // clock in data following trailing edge, MSB first
;       idata <<= 1;
	lsl R20
	.dbline 41
;       if ((ALTERA_MISO_READ) != 0)
	sbis 0x9,0
	rjmp L8
X1:
	.dbline 42
;          idata |= 0x01;
	ori R20,1
	xjmp L9
L8:
	.dbline 44
;       else
;          idata |= 0x00;
L9:
	.dbline 45
;    }
L3:
	.dbline 26
	inc R22
L5:
	.dbline 26
	cpi R22,8
	brlo L2
X2:
	.dbline 46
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
	.dbfunc s alteraReadWrite _alteraReadWrite fc
;         regval -> R10
;           data -> R10
;           addr -> R12
	.even
_alteraReadWrite:
	st -y,R10
	st -y,R12
	mov R10,R18
	mov R12,R16
	.dbline -1
	.dbline 53
; }
; 
; /**
;  *  single register read/write operation to the fpga.
;  */
; static uint8 alteraReadWrite(uint8 addr, uint8 data)
; {
	.dbline 57
;    // value stored in the register
;    uint8 regval;
; 
;    ALTERA_CS_HIGH;                     // chip select
	sbi 0xe,7
	.dbline 58
;    ALTERA_SCLK_LOW ;                   // clock to idle
	cbi 0xe,5
	.dbline 60
; 
;    alteraRWByte(addr);                 // write the address
	mov R16,R12
	xcall _alteraRWByte
	.dbline 61
;    regval = alteraRWByte(data);        // write the data
	mov R16,R10
	xcall _alteraRWByte
	mov R10,R16
	.dbline 64
; 
;    // leave output pin in consistent state
;    ALTERA_MOSI_LOW;
	cbi 0xe,6
	.dbline 65
;    ALTERA_CS_LOW;                      // deselect
	cbi 0xe,7
	.dbline 67
; 
;    return regval;
	.dbline -2
L10:
	.dbline 0 ; func end
	ld R12,y+
	ld R10,y+
	ret
	.dbsym r regval 10 c
	.dbsym r data 10 c
	.dbsym r addr 12 c
	.dbend
	.dbfunc e alteraRead _alteraRead fc
;        address -> R20
	.even
_alteraRead::
	st -y,R20
	mov R20,R16
	.dbline -1
	.dbline 74
; }
; 
; /**
;  *  read an 8-bit register value from the specified address
;  */
; uint8 alteraRead(uint8 address)
; {
	.dbline 75
;    return alteraReadWrite(address | ALTERA_READ_FLAG, 0);
	clr R18
	mov R16,R20
	ori R16,128
	xcall _alteraReadWrite
	.dbline -2
L11:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r address 20 c
	.dbend
	.dbfunc e alteraWrite _alteraWrite fV
;         regval -> R10
;        address -> R20
	.even
_alteraWrite::
	st -y,R10
	st -y,R20
	mov R10,R18
	mov R20,R16
	.dbline -1
	.dbline 82
; }
; 
; /**
;  *  write an 8-bit regval to the specified address
;  */
; void alteraWrite(uint8 address, uint8 regval)
; {
	.dbline 83
;    alteraReadWrite(address & ~ALTERA_READ_FLAG, regval);
	mov R18,R10
	mov R16,R20
	andi R16,127
	xcall _alteraReadWrite
	.dbline -2
L12:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r regval 10 c
	.dbsym r address 20 c
	.dbend
	.dbfunc e alteraInitSpi _alteraInitSpi fV
	.even
_alteraInitSpi::
	.dbline -1
	.dbline 90
; }
; 
; /**
;  *  initialize the io pins to talk to the altera
;  */
; void  alteraInitSpi(void)
; {
	.dbline 92
;    // serial data out on PD0
;    PORTE &= ~BIT6;
	cbi 0xe,6
	.dbline 93
;    DDRE |= BIT6;
	sbi 0xd,6
	.dbline 95
;    // SCLK on PE5
;    PORTE &= ~BIT5;
	cbi 0xe,5
	.dbline 96
;    DDRE |= BIT5;
	sbi 0xd,5
	.dbline 98
;    // CS on PE7, active high 
;    PORTE &= ~BIT7;
	cbi 0xe,7
	.dbline 99
;    DDRE |= BIT7;
	sbi 0xd,7
	.dbline -2
L13:
	.dbline 0 ; func end
	ret
	.dbend
; }
; 
; 
