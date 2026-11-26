	.module cs8416.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\application\cs8416.c
	.area lit(rom, con, rel)
_selector::
	.byte 0,2
	.byte 1
	.dbsym e selector _selector A[3:3]kc
_maxDevice::
	.byte 2
	.dbsym e maxDevice _maxDevice kc
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\application\cs8416.c
	.dbfunc s aesWriteByte _aesWriteByte fV
;             ix -> R20
;           data -> R16
	.even
_aesWriteByte:
	st -y,R20
	.dbline -1
	.dbline 62
; /*******************************************************************************
;  * FILENAME:
;  *    cs8416.c
;  *
;  * PROJECT:
;  *    M6205
;  *
;  * FILE DESCRIPTION:
;  *    Serial Peripheral Interface to CS8416 audio receivers.
;  *    This is based on the description provided in the CS8416 datasheet,
;  *    Cirrus document DS578F3, section 12.1 SPI mode, page 33.
;  *
;  *    The interface is set up for two devices with separate CS on PORTG.
;  *    It could be readily extended to multiple devices.
;  *
;  * REVISION HISTORY:
;  *    Glenn Greig (12 August 2010)
;  *       Created.
;  ******************************************************************************/
; 
; #include <ioCAN128v.h>
; #include <macros.h>
; #include <stdio.h>
; 
; #include "cs8416.h"
; #include "bits.h"
; #include "util.h"
; #include "common/types.h"
; 
; // reset for both chips is on PD1
; #define AES_ENABLE           (PORTD |= BIT1)
; #define AES_DISABLE          (PORTD &= ~BIT1)
; 
; // chip select on PORTG, active LOW
; #define AES_SELECT(device)   (PORTG &= ~(selector[device]))
; #define AES_DESELECT(device) (PORTG |= (selector[device]))
; 
; // device 1 on PG1, device 2 on PG0, default (device 0) does no CS
; const uint8 selector[3] = { 0x00, 0x02, 0x01 };
; const uint8 maxDevice = 2;
; 
; // Definition of IO pins
; #define AES_SCLK_HIGH   (PORTD |= BIT3)   // SCLK on PD3
; #define AES_SCLK_LOW    (PORTD &= ~BIT3)
; 
; #define AES_MOSI_HIGH   (PORTD |= BIT2)   // serial data out on PD2
; #define AES_MOSI_LOW    (PORTD &= ~BIT2)
; 
; #define AES_MISO_READ_1   (PIND & BIT4)     // serial data in on PD4
; #define AES_MISO_READ_2   (PINC & BIT0)
; 
; #define AES_READ_FLAG    0x21             // device tag, bit 0 high to read
; #define AES_WRITE_FLAG   0x20             // device tag, bit 0 low to write
; 
; #define AES_ADDR_MASK    0x7F             // limit address to 7 bits
; 
; /**
;  *  write an 8-bit value to the selected device.
;  *  assumes device is selected, clock is low
;  */
; static void aesWriteByte(uint8 data)
; {
	.dbline 66
;    uint8 ix;
; 
;    // clock in data on rising edge, MSB first
;    for (ix = 0; ix < 8; ix++)
	clr R20
	xjmp L5
L2:
	.dbline 67
;    {
	.dbline 68
;       if ((data & BIT7) != 0)
	sbrs R16,7
	rjmp L6
X0:
	.dbline 69
;          AES_MOSI_HIGH;
	sbi 0xb,2
	xjmp L7
L6:
	.dbline 71
;       else
;          AES_MOSI_LOW;
	cbi 0xb,2
L7:
	.dbline 73
; 
;       data <<= 1;
	lsl R16
	.dbline 75
; 
;       AES_SCLK_HIGH;
	sbi 0xb,3
	.dbline 76
;       AES_SCLK_LOW;
	cbi 0xb,3
	.dbline 77
;    }
L3:
	.dbline 66
	inc R20
L5:
	.dbline 66
	cpi R20,8
	brlo L2
X1:
	.dbline -2
L1:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r ix 20 c
	.dbsym r data 16 c
	.dbend
	.dbfunc s aesReadByte _aesReadByte fc
;           data -> R20
;             ix -> R22
;         device -> R16
	.even
_aesReadByte:
	st -y,R20
	st -y,R22
	.dbline -1
	.dbline 85
; }
; 
; /**
;  *  read an 8-bit value from the selected device.
;  *  assumes device is selected, clock is low, memory address already set
;  */
; static uint8 aesReadByte(uint8 device)
; {
	.dbline 87
;    uint8 ix;
;    uint8 data = 0;
	clr R20
	.dbline 91
; 
;    // MSB of output is ready following trailing edge of last write cycle
;    // Therefore, we should read before cycling the clock
;    for (ix = 0; ix < 8; ix++)
	clr R22
	xjmp L12
L9:
	.dbline 92
;    {
	.dbline 93
;       data <<= 1;
	lsl R20
	.dbline 95
; 
;       if (device == 1)
	cpi R16,1
	brne L13
X2:
	.dbline 96
; 	  {
	.dbline 97
;          if (AES_MISO_READ_1 != 0)
	sbis 0x9,4
	rjmp L15
X3:
	.dbline 98
;             data |= 0x01;
	ori R20,1
	xjmp L14
L15:
	.dbline 100
;          else
;             data |= 0x00;
	.dbline 101
;       }
	xjmp L14
L13:
	.dbline 102
; 	  else if (device == 2)
	cpi R16,2
	brne L17
X4:
	.dbline 103
; 	  {
	.dbline 104
;          if (AES_MISO_READ_2 != 0)
	sbis 0x6,0
	rjmp L19
X5:
	.dbline 105
;             data |= 0x01;
	ori R20,1
	xjmp L20
L19:
	.dbline 107
;          else
;             data |= 0x00;
L20:
	.dbline 108
;       }
L17:
L14:
	.dbline 111
; 	  
; 	   
;       AES_SCLK_HIGH;
	sbi 0xb,3
	.dbline 112
;       AES_SCLK_LOW;
	cbi 0xb,3
	.dbline 113
;    }
L10:
	.dbline 91
	inc R22
L12:
	.dbline 91
	cpi R22,8
	brlo L9
X6:
	.dbline 114
;    return data;
	mov R16,R20
	.dbline -2
L8:
	.dbline 0 ; func end
	ld R22,y+
	ld R20,y+
	ret
	.dbsym r data 20 c
	.dbsym r ix 22 c
	.dbsym r device 16 c
	.dbend
	.dbfunc e cs8416Write _cs8416Write fV
;           data -> y+2
;           addr -> R20
;         device -> R10
	.even
_cs8416Write::
	st -y,R10
	st -y,R20
	mov R20,R18
	mov R10,R16
	.dbline -1
	.dbline 126
; }
; 
; /**
;  *  write an 8-bit register on the selected cs8416 device.
;  *
;  *  Params:
;  *     device - device to be selected
;  *     addr   - address on device
;  *     data   - value to be written
;  */
; void cs8416Write(uint8 device, uint8 addr, uint8 data)
; {
	.dbline 127
;    if (device > maxDevice)
	ldi R30,<_maxDevice
	ldi R31,>_maxDevice
	elpm R2,Z
	clr R3
	mov R4,R10
	clr R5
	cp R2,R4
	cpc R3,R5
	brge L22
X7:
	.dbline 128
;       device = 0;
	clr R10
L22:
	.dbline 130
;       
;    AES_SELECT(device);
	ldi R24,<_selector
	ldi R25,>_selector
	mov R30,R10
	clr R31
	add R30,R24
	adc R31,R25
	elpm R2,Z
	com R2
	in R3,0x14
	and R3,R2
	out 0x14,R3
	.dbline 131
;    aesWriteByte(AES_WRITE_FLAG);
	ldi R16,32
	xcall _aesWriteByte
	.dbline 132
;    aesWriteByte(addr & AES_ADDR_MASK);
	mov R16,R20
	andi R16,127
	xcall _aesWriteByte
	.dbline 133
;    aesWriteByte(data);
	ldd R16,y+2
	xcall _aesWriteByte
	.dbline 134
;    AES_DESELECT(device);
	ldi R24,<_selector
	ldi R25,>_selector
	mov R30,R10
	clr R31
	add R30,R24
	adc R31,R25
	elpm R2,Z
	in R3,0x14
	or R3,R2
	out 0x14,R3
	.dbline -2
L21:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym l data 2 c
	.dbsym r addr 20 c
	.dbsym r device 10 c
	.dbend
	.dbfunc e cs8416Read _cs8416Read fc
;           data -> R10
;           addr -> R20
;         device -> R12
	.even
_cs8416Read::
	xcall push_xgset303C
	mov R20,R18
	mov R12,R16
	.dbline -1
	.dbline 148
; }
; 
; /**
;  *  read an 8-bit register on the selected cs8416 device.
;  *
;  *  Params:
;  *     device - device to be selected
;  *     addr   - address on device
;  *
;  *  Return:
;  *     value read from the specified device and address
;  */
; uint8 cs8416Read(uint8 device, uint8 addr)
; {
	.dbline 151
;    uint8 data;
;    
;    if (device > maxDevice)
	ldi R30,<_maxDevice
	ldi R31,>_maxDevice
	elpm R2,Z
	clr R3
	mov R4,R12
	clr R5
	cp R2,R4
	cpc R3,R5
	brge L25
X8:
	.dbline 152
;       device = 0;
	clr R12
L25:
	.dbline 155
; 
;    // set the MAP (memory address pointer) using a partial write (no data)      
;    AES_SELECT(device);
	ldi R24,<_selector
	ldi R25,>_selector
	mov R30,R12
	clr R31
	add R30,R24
	adc R31,R25
	elpm R2,Z
	com R2
	in R3,0x14
	and R3,R2
	out 0x14,R3
	.dbline 156
;    aesWriteByte(AES_WRITE_FLAG);
	ldi R16,32
	xcall _aesWriteByte
	.dbline 157
;    aesWriteByte(addr & AES_ADDR_MASK);
	mov R16,R20
	andi R16,127
	xcall _aesWriteByte
	.dbline 158
;    AES_DESELECT(device);
	ldi R24,<_selector
	ldi R25,>_selector
	mov R30,R12
	clr R31
	add R30,R24
	adc R31,R25
	elpm R2,Z
	in R3,0x14
	or R3,R2
	out 0x14,R3
	.dbline 161
; 
;    // set the read flag and start clocking in data      
;    AES_SELECT(device);
	mov R30,R12
	clr R31
	add R30,R24
	adc R31,R25
	elpm R2,Z
	com R2
	in R3,0x14
	and R3,R2
	out 0x14,R3
	.dbline 162
;    aesWriteByte(AES_READ_FLAG);
	ldi R16,33
	xcall _aesWriteByte
	.dbline 163
;    data = aesReadByte(device);
	mov R16,R12
	xcall _aesReadByte
	mov R10,R16
	.dbline 164
;    AES_DESELECT(device);
	ldi R24,<_selector
	ldi R25,>_selector
	mov R30,R12
	clr R31
	add R30,R24
	adc R31,R25
	elpm R2,Z
	in R3,0x14
	or R3,R2
	out 0x14,R3
	.dbline 166
; 
;    return data;
	.dbline -2
L24:
	.dbline 0 ; func end
	xjmp pop_xgset303C
	.dbsym r data 10 c
	.dbsym r addr 20 c
	.dbsym r device 12 c
	.dbend
	.dbfunc e cs8416Enable _cs8416Enable fV
	.even
_cs8416Enable::
	.dbline -1
	.dbline 173
; }
; 
; /**
;  *  enable the cs8416 devices.
;  */
; void cs8416Enable(void)
; {
	.dbline 174
;    AES_ENABLE;
	sbi 0xb,1
	.dbline -2
L27:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e cs8416Disable _cs8416Disable fV
	.even
_cs8416Disable::
	.dbline -1
	.dbline 181
; }
; 
; /**
;  *  disable the cs8416 devices.
;  */
; void cs8416Disable(void)
; {
	.dbline 182
;    AES_DISABLE;
	cbi 0xb,1
	.dbline -2
L28:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e cs8416Reset _cs8416Reset fV
	.even
_cs8416Reset::
	.dbline -1
	.dbline 189
; }
; 
; /**
;  *  reset the cs8416 devices.
;  */
; void cs8416Reset(void)
; {
	.dbline 190
;    AES_DISABLE;
	cbi 0xb,1
	.dbline 192
; 
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 193
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 194
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 195
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 196
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 198
; 
;    AES_ENABLE;
	sbi 0xb,1
	.dbline -2
L29:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e cs8416Init _cs8416Init fV
;         device -> R10
	.even
_cs8416Init::
	st -y,R10
	mov R10,R16
	sbiw R28,1
	.dbline -1
	.dbline 207
; }
; 
; /**
;  *  Set up the registers on the specified device.
;  *  See datasheet starting on page 36.
;  *  These values taken from original WBS code for M6205.
;  */
; void cs8416Init(uint8 device)
; {
	.dbline 208
;    cs8416Write(device, 0x00, 0x00); // reg 0 - default
	clr R2
	std y+0,R2
	clr R18
	mov R16,R10
	xcall _cs8416Write
	.dbline 209
;    cs8416Write(device, 0x01, 0x04); // reg 1 - mute on receive error
	ldi R24,4
	std y+0,R24
	ldi R18,1
	mov R16,R10
	xcall _cs8416Write
	.dbline 210
;    cs8416Write(device, 0x02, 0x0B); // reg 2 - GPO0 pass through
	ldi R24,11
	std y+0,R24
	ldi R18,2
	mov R16,R10
	xcall _cs8416Write
	.dbline 211
;    cs8416Write(device, 0x03, 0xBB); // reg 3 - GPO2/1 AES PASS THROUGHS
	ldi R24,187
	std y+0,R24
	ldi R18,3
	mov R16,R10
	xcall _cs8416Write
	.dbline 212
;    cs8416Write(device, 0x04, 0x80); // reg 4 - bit 7 high to run
	ldi R24,128
	std y+0,R24
	ldi R18,4
	mov R16,R10
	xcall _cs8416Write
	.dbline 213
;    cs8416Write(device, 0x05, 0x80); // reg 5 - Master Mode - I2S output
	ldi R24,128
	std y+0,R24
	ldi R18,5
	mov R16,R10
	xcall _cs8416Write
	.dbline 214
;    cs8416Write(device, 0x06, 0x10); // reg 6 - Error Mask
	ldi R24,16
	std y+0,R24
	ldi R18,6
	mov R16,R10
	xcall _cs8416Write
	.dbline -2
L30:
	.dbline 0 ; func end
	adiw R28,1
	ld R10,y+
	ret
	.dbsym r device 10 c
	.dbend
; }
; 
