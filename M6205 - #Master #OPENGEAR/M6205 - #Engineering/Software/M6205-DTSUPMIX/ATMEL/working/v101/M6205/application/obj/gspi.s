	.module gspi.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\application\gspi.c
	.dbfunc s gspiSelect _gspiSelect fV
;         device -> R10
	.even
_gspiSelect:
	st -y,R10
	mov R10,R16
	.dbline -1
	.dbline 41
; /*******************************************************************************
;  * FILENAME:
;  *    gspi.c
;  *
;  * PROJECT:
;  *    M6205
;  *
;  * FILE DESCRIPTION:
;  *    Gennum Serial Peripheral Interface.
;  *    This is based on the description of the GSPI protocol for
;  *       GS2970:  datasheet section 4.20 GSPI - HOST Interface
;  *       GS2962:  datasheet section 4.11 GSPI Host Interface
;  *
;  * REVISION HISTORY:
;  *    Glenn Greig (12 August 2010)
;  *       Created.
;  ******************************************************************************/
; 
; #include "gspi.h"
; 
; #include "altspi.h"
; #include "bits.h"
; 
; #define GSPI_ADDR_MASK  0x0FFF         // 12 bit address
; #define GSPI_READ_FLAG  0x8000         // set MSB high to read
; #define GSPI_AUTO_FLAG  0x1000         // set to autoincrement addresses
; 
; // IO pins are same as ALTERA
; #define GSPI_SCLK_HIGH     ALTERA_SCLK_HIGH
; #define GSPI_SCLK_LOW      ALTERA_SCLK_LOW
; 
; #define GSPI_MOSI_HIGH     ALTERA_MOSI_HIGH
; #define GSPI_MOSI_LOW      ALTERA_MOSI_LOW
; 
; #define GSPI_MISO_READ     ALTERA_MISO_READ
; 
; /**
;  *  chip select is done by setting a register in the Altera FPGA
;  */
; static void gspiSelect(uint8 device)
; {
	.dbline 42
;    alteraWrite(ALTERA_REG_EXT_CS, device);
	mov R18,R10
	ldi R16,17
	xcall _alteraWrite
	.dbline -2
L1:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r device 10 c
	.dbend
	.dbfunc s gspiWriteByte _gspiWriteByte fc
;             ix -> R22
;        in_data -> R20
;           data -> R16
	.even
_gspiWriteByte:
	st -y,R20
	st -y,R22
	.dbline -1
	.dbline 49
; }
; 
; /**
;  *  write a byte to the selected gspi device.
;  */
; static uint8 gspiWriteByte(uint8 data)
; {
	.dbline 51
;    uint8 ix;
;    uint8 in_data = 0;
	clr R20
	.dbline 53
;    // clock in data on rising edge, MSB first
;    for (ix = 0; ix < 8; ix++)
	clr R22
	xjmp L6
L3:
	.dbline 54
;    {
	.dbline 55
;       if ((data & BIT7) != 0)
	sbrs R16,7
	rjmp L7
X0:
	.dbline 56
;          GSPI_MOSI_HIGH;
	sbi 0xe,6
	xjmp L8
L7:
	.dbline 58
;       else
;          GSPI_MOSI_LOW;
	cbi 0xe,6
L8:
	.dbline 60
; 
;       data <<= 1;
	lsl R16
	.dbline 62
; 
;       GSPI_SCLK_HIGH;
	sbi 0xe,5
	.dbline 66
; //      _NOP();
; //      _NOP();
; //      _NOP();
;       GSPI_SCLK_LOW;
	cbi 0xe,5
	.dbline 68
; 
;       in_data <<= 1;
	lsl R20
	.dbline 69
;       if (GSPI_MISO_READ != 0)
	sbis 0x9,0
	rjmp L9
X1:
	.dbline 70
;          in_data |= 0x01;
	ori R20,1
	xjmp L10
L9:
	.dbline 72
;       else
;          in_data |= 0x00;
L10:
	.dbline 73
;    }
L4:
	.dbline 53
	inc R22
L6:
	.dbline 53
	cpi R22,8
	brlo L3
X2:
	.dbline 75
; 
;    return in_data;
	mov R16,R20
	.dbline -2
L2:
	.dbline 0 ; func end
	ld R22,y+
	ld R20,y+
	ret
	.dbsym r ix 22 c
	.dbsym r in_data 20 c
	.dbsym r data 16 c
	.dbend
	.dbfunc s gspiWriteWord _gspiWriteWord fV
;          lsbin -> R10
;          msbin -> R12
;            lsb -> R10
;            msb -> R12
;           data -> R10,R11
	.even
_gspiWriteWord:
	xcall push_xgset003C
	movw R10,R16
	.dbline -1
	.dbline 83
; }
; 
; /**
;  *  write a 16-bit word to the selected gspi device.
;  */
; #include <stdio.h>
; static void gspiWriteWord(uint16 data)
; {
	.dbline 84
;    uint8 msb = (uint8) (data >> 8);
	movw R12,R10
	mov R12,R13
	clr R13
	.dbline 85
;    uint8 lsb = (uint8) data;
	.dbline 86
;    uint8 msbin = gspiWriteByte(msb);
	mov R16,R12
	xcall _gspiWriteByte
	mov R12,R16
	.dbline 87
;    uint8 lsbin = gspiWriteByte(lsb);
	mov R16,R10
	xcall _gspiWriteByte
	mov R10,R16
	.dbline -2
L11:
	.dbline 0 ; func end
	xjmp pop_xgset003C
	.dbsym r lsbin 10 c
	.dbsym r msbin 12 c
	.dbsym r lsb 10 c
	.dbsym r msb 12 c
	.dbsym r data 10 i
	.dbend
	.dbfunc s gspiReadByte _gspiReadByte fc
;             ix -> R18
;           data -> R16
	.even
_gspiReadByte:
	.dbline -1
	.dbline 95
; //   cprintf("wmsb = %02x, wlsb = %02x\n", msb, lsb);
; }
; 
; /**
;  *  read a byte from the selected gspi device.
;  */
; static uint8 gspiReadByte(void)
; {
	.dbline 97
;    uint8 ix;
;    uint8 data = 0;
	clr R16
	.dbline 101
; 
;    // MSB of output is ready following trailing edge of last write cycle
;    // Therefore, we should read before cycling the clock
;    for (ix = 0; ix < 8; ix++)
	clr R18
	xjmp L16
L13:
	.dbline 102
;    {
	.dbline 103
;       data <<= 1;
	lsl R16
	.dbline 105
; 
;       if (GSPI_MISO_READ != 0)
	sbis 0x9,0
	rjmp L17
X3:
	.dbline 106
;          data |= 0x01;
	ori R16,1
	xjmp L18
L17:
	.dbline 108
;       else
;          data |= 0x00;
L18:
	.dbline 110
; 
;       GSPI_SCLK_HIGH;
	sbi 0xe,5
	.dbline 114
; //      _NOP();
; //      _NOP();
; //      _NOP();
;       GSPI_SCLK_LOW;
	cbi 0xe,5
	.dbline 115
;    }
L14:
	.dbline 101
	inc R18
L16:
	.dbline 101
	cpi R18,8
	brlo L13
X4:
	.dbline 116
;    return data;
	.dbline -2
L12:
	.dbline 0 ; func end
	ret
	.dbsym r ix 18 c
	.dbsym r data 16 c
	.dbend
	.dbfunc s gspiReadWord _gspiReadWord fi
;            lsb -> R10
;            msb -> R12
	.even
_gspiReadWord:
	st -y,R10
	st -y,R12
	.dbline -1
	.dbline 123
; }
; 
; /**
;  *  write a 16-bit word to the selected gspi device.
;  */
; static uint16 gspiReadWord(void)
; {
	.dbline 124
;    uint8 msb = gspiReadByte();
	xcall _gspiReadByte
	mov R12,R16
	.dbline 125
;    uint8 lsb = gspiReadByte();
	xcall _gspiReadByte
	mov R10,R16
	.dbline 127
; //   cprintf("msb = %02x, lsb = %02x\n", msb, lsb);
;    return lsb | (((uint16) msb) << 8);
	mov R2,R12
	clr R3
	mov R3,R2
	clr R2
	clr R17
	or R16,R2
	or R17,R3
	.dbline -2
L19:
	.dbline 0 ; func end
	ld R12,y+
	ld R10,y+
	ret
	.dbsym r lsb 10 c
	.dbsym r msb 12 c
	.dbend
	.dbfunc e gspiWrite _gspiWrite fV
;           data -> y+4
;           addr -> R20,R21
;         device -> R10
	.even
_gspiWrite::
	xcall push_xgset300C
	movw R20,R18
	mov R10,R16
	.dbline -1
	.dbline 139
; }
; 
; /**
;  *  write a 16-bit word to the selected gspi device.
;  *
;  *  Params:
;  *     device - device to be selected
;  *     addr   - address on device
;  *     data   - value to be written
;  */
; void gspiWrite(uint8 device, uint16 addr, uint16 data)
; {
	.dbline 141
;    // clear all control bits out of the command word
;    addr = addr & GSPI_ADDR_MASK;
	andi R21,15
	.dbline 143
; 
;    gspiSelect(device);
	mov R16,R10
	xcall _gspiSelect
	.dbline 146
; 
;    // clock idles low
;    GSPI_SCLK_LOW;
	cbi 0xe,5
	.dbline 148
; 
;    gspiWriteWord(addr);
	movw R16,R20
	xcall _gspiWriteWord
	.dbline 149
;    gspiWriteWord(data);
	ldd R16,y+4
	ldd R17,y+5
	xcall _gspiWriteWord
	.dbline 152
; 
;    // deselect the device
;    gspiSelect(ALTERA_CS_NONE);
	clr R16
	xcall _gspiSelect
	.dbline -2
L20:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym l data 4 i
	.dbsym r addr 20 i
	.dbsym r device 10 c
	.dbend
	.dbfunc e gspiRead _gspiRead fi
;           data -> R10,R11
;           addr -> R20,R21
;         device -> R10
	.even
_gspiRead::
	xcall push_xgset300C
	movw R20,R18
	mov R10,R16
	.dbline -1
	.dbline 171
; }
; 
; /**
;  *  read a 16-bit word from the selected gspi device.
;  *
;  *  Params:
;  *     device - device to be selected
;  *     addr   - address on device
;  *
;  *  Return:
;  *     value read from the specified device and address
;  *
;  *  Comment:
;  *     Gennum datasheet says we must read at least 2 words
;  *     using autoincrement in order to reliably read the LSB.
;  *     So, we read 2 words and discard the second.
;  */
; uint16 gspiRead(uint8 device, uint16 addr)
; {
	.dbline 175
;    uint16 data;
; 
;    // clear all control bits out of the command word
;    addr = addr & GSPI_ADDR_MASK;
	andi R21,15
	.dbline 177
; 
;    gspiSelect(device);
	mov R16,R10
	xcall _gspiSelect
	.dbline 180
; 
;    // clock idles low
;    GSPI_SCLK_LOW;
	cbi 0xe,5
	.dbline 183
; 
; //   gspiWriteWord(addr | GSPI_READ_FLAG);
;    gspiWriteWord(addr | GSPI_READ_FLAG | GSPI_AUTO_FLAG);
	movw R16,R20
	ori R17,144
	xcall _gspiWriteWord
	.dbline 184
;    data = gspiReadWord();
	xcall _gspiReadWord
	movw R10,R16
	.dbline 187
; 
;    // read a second work to work around Gennum bug
;    gspiReadWord();
	xcall _gspiReadWord
	.dbline 190
; 
;    // deselect the device
;    gspiSelect(ALTERA_CS_NONE);
	clr R16
	xcall _gspiSelect
	.dbline 192
; 
;    return data;
	movw R16,R10
	.dbline -2
L21:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r data 10 i
	.dbsym r addr 20 i
	.dbsym r device 10 c
	.dbend
; }
; 
; 
