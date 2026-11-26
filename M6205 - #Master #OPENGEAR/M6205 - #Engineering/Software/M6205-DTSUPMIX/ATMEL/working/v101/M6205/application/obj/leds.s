	.module leds.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\application\leds.c
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\application\leds.c
_ledReg1:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\application\leds.c
	.dbsym s ledReg1 _ledReg1 c
_ledReg2:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\application\leds.c
	.dbsym s ledReg2 _ledReg2 c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\application\leds.c
	.dbfunc s setLedReg _setLedReg fV
;        bitmask -> R10
;        bitmask -> R10
;         turnOn -> R12
;          index -> R20
	.even
_setLedReg:
	xcall push_xgset303C
	mov R12,R18
	mov R20,R16
	.dbline -1
	.dbline 46
; /*******************************************************************************
;  * FILENAME:
;  *    leds.c
;  *
;  * PROJECT:
;  *    M6205
;  *
;  * FILE DESCRIPTION:
;  *    LED interface for M6205 v3.0.
;  *    LEDs are controlled through the fpga registers 0x0e and 0x0f.
;  *
;  * REVISION HISTORY:
;  *    Glenn Greig (23 August 2010)
;  *       Created.
;  ******************************************************************************/
; 
; #include "leds.h"
; #include "altspi.h"
; #include "bits.h"
; 
; static uint8 ledReg1 = 0;
; static uint8 ledReg2 = 0;
; 
; // these define the bit position of each LED register
; #define SDI_LED_HD   0
; #define SDI_LED_SD   1
; #define SDI_LED_ERR  2
; #define SDI_LED_3G  10
; 
; #define AUDIO1_LED   3
; #define AES1_LED     7
; #define META_LED     9
; 
; #define REG2_START   8
; #define LED_COUNT   12 
; 
; // these define the number of audio, AES, or spare leds
; #define NUM_AUDIO_LEDS  4
; #define NUM_AES_LEDS    2
; #define NUM_SPARE_LEDS  2
;  
; /**
;  *  turn the specified led register on or off
;  */
; static void setLedReg(uint8 index, boolean turnOn)
; {
	.dbline 47
;    if (index < REG2_START)
	cpi R20,8
	brsh L2
X0:
	.dbline 48
;    {
	.dbline 49
;       uint8 bitmask = 1 << index;
	ldi R16,1
	mov R17,R20
	xcall lsl8
	mov R10,R16
	.dbline 50
;       if (turnOn)
	tst R12
	breq L4
X1:
	.dbline 51
;          ledReg1 &= ~bitmask;
	mov R2,R10
	com R2
	lds R3,_ledReg1
	and R3,R2
	sts _ledReg1,R3
	xjmp L3
L4:
	.dbline 53
;       else
;          ledReg1 |= bitmask;
	lds R2,_ledReg1
	or R2,R10
	sts _ledReg1,R2
	.dbline 54
;    }
	xjmp L3
L2:
	.dbline 55
;    else if (index < LED_COUNT)
	cpi R20,12
	brsh L6
X2:
	.dbline 56
;    {
	.dbline 57
;       uint8 bitmask = 1 << (index - REG2_START);
	mov R17,R20
	subi R17,8
	ldi R16,1
	xcall lsl8
	mov R10,R16
	.dbline 58
;       if (turnOn)
	tst R12
	breq L8
X3:
	.dbline 59
;          ledReg2 &= ~bitmask;
	mov R2,R10
	com R2
	lds R3,_ledReg2
	and R3,R2
	sts _ledReg2,R3
	xjmp L9
L8:
	.dbline 61
;       else
;          ledReg2 |= bitmask;
	lds R2,_ledReg2
	or R2,R10
	sts _ledReg2,R2
L9:
	.dbline 62
;    }
L6:
L3:
	.dbline -2
L1:
	.dbline 0 ; func end
	xjmp pop_xgset303C
	.dbsym r bitmask 10 c
	.dbsym r bitmask 10 c
	.dbsym r turnOn 12 c
	.dbsym r index 20 c
	.dbend
	.dbfunc e initLeds _initLeds fV
	.even
_initLeds::
	.dbline -1
	.dbline 67
; }  
;  
; /** initialize the led register  */ 
; void initLeds(void)
; {
	.dbline 70
; //   ledReg1 = alteraRead(ALTERA_REG_LED_1);
; //   ledReg2 = alteraRead(ALTERA_REG_LED_2);
;    setAllLeds(0);
	clr R16
	xcall _setAllLeds
	.dbline -2
L10:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setAllLeds _setAllLeds fV
;         turnOn -> R16
	.even
_setAllLeds::
	.dbline -1
	.dbline 75
; }
; 
; /** turn all the leds off or on */ 
; void setAllLeds(boolean turnOn)
; {
	.dbline 76
;    if (turnOn)
	tst R16
	breq L12
X4:
	.dbline 77
;    {
	.dbline 78
;       ledReg1 = 0x00;
	clr R2
	sts _ledReg1,R2
	.dbline 79
;       ledReg2 = 0x00;
	sts _ledReg2,R2
	.dbline 80
;    }
	xjmp L13
L12:
	.dbline 82
;    else
;    {
	.dbline 83
;       ledReg1 = 0xff;
	ldi R24,255
	sts _ledReg1,R24
	.dbline 84
;       ledReg2 = 0x0f;
	ldi R24,15
	sts _ledReg2,R24
	.dbline 85
;    }
L13:
	.dbline -2
L11:
	.dbline 0 ; func end
	ret
	.dbsym r turnOn 16 c
	.dbend
	.dbfunc e setSDLed _setSDLed fV
;         turnOn -> R10
	.even
_setSDLed::
	st -y,R10
	mov R10,R16
	.dbline -1
	.dbline 90
; }
; 
; /** turn the SD led on or off */ 
; void setSDLed(boolean turnOn)
; {
	.dbline 91
;    setLedReg(SDI_LED_SD, turnOn);
	mov R18,R10
	ldi R16,1
	xcall _setLedReg
	.dbline -2
L14:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r turnOn 10 c
	.dbend
	.dbfunc e setHDLed _setHDLed fV
;         turnOn -> R10
	.even
_setHDLed::
	st -y,R10
	mov R10,R16
	.dbline -1
	.dbline 96
; }
; 
; /** turn the HD led on or off */ 
; void setHDLed(boolean turnOn)
; {
	.dbline 97
;    setLedReg(SDI_LED_HD, turnOn);
	mov R18,R10
	clr R16
	xcall _setLedReg
	.dbline -2
L15:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r turnOn 10 c
	.dbend
	.dbfunc e set3GLed _set3GLed fV
;         turnOn -> R10
	.even
_set3GLed::
	st -y,R10
	mov R10,R16
	.dbline -1
	.dbline 102
; }
; 
; /** turn the 3G led on or off */ 
; void set3GLed(boolean turnOn)
; {
	.dbline 103
;    setLedReg(SDI_LED_3G, turnOn);
	mov R18,R10
	ldi R16,10
	xcall _setLedReg
	.dbline -2
L16:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r turnOn 10 c
	.dbend
	.dbfunc e setErrLed _setErrLed fV
;         turnOn -> R10
	.even
_setErrLed::
	st -y,R10
	mov R10,R16
	.dbline -1
	.dbline 108
; }
; 
; /** turn the ERR led on or off */ 
; void setErrLed(boolean turnOn)
; {
	.dbline 109
;    setLedReg(SDI_LED_ERR, turnOn);
	mov R18,R10
	ldi R16,2
	xcall _setLedReg
	.dbline -2
L17:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r turnOn 10 c
	.dbend
	.dbfunc e setVidLed _setVidLed fV
;    vidStandard -> R0
	.even
_setVidLed::
	.dbline -1
	.dbline 114
; }
; 
; /** set the SD, HD and ERR leds to indicate video standard */ 
; void setVidLed(uint8 vidStandard)
; {
	.dbline -2
L18:
	.dbline 0 ; func end
	ret
	.dbsym l vidStandard 0 c
	.dbend
	.dbfunc e setAudioLed _setAudioLed fV
;         turnOn -> R10
;        channel -> R20
	.even
_setAudioLed::
	st -y,R10
	st -y,R20
	mov R10,R18
	mov R20,R16
	.dbline -1
	.dbline 119
; }
;  
; /** turn the specified audio led on or off */ 
; void setAudioLed(uint8 channel, boolean turnOn)
; {
	.dbline 120
;    if (channel < NUM_AUDIO_LEDS)
	cpi R20,4
	brsh L20
X5:
	.dbline 121
;       setLedReg(AUDIO1_LED + channel, turnOn);
	mov R18,R10
	mov R16,R20
	subi R16,253    ; addi 3
	xcall _setLedReg
L20:
	.dbline -2
L19:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r turnOn 10 c
	.dbsym r channel 20 c
	.dbend
	.dbfunc e setAesLed _setAesLed fV
;         turnOn -> R10
;        channel -> R20
	.even
_setAesLed::
	st -y,R10
	st -y,R20
	mov R10,R18
	mov R20,R16
	.dbline -1
	.dbline 126
; }
; 
; /** turn the specified aes led on or off */ 
; void setAesLed(uint8 channel, boolean turnOn)
; {
	.dbline 127
;    if (channel < NUM_AES_LEDS)
	cpi R20,2
	brsh L23
X6:
	.dbline 128
;       setLedReg(AES1_LED + channel, turnOn);
	mov R18,R10
	mov R16,R20
	subi R16,249    ; addi 7
	xcall _setLedReg
L23:
	.dbline -2
L22:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r turnOn 10 c
	.dbsym r channel 20 c
	.dbend
	.dbfunc e setMetaLed _setMetaLed fV
;         turnOn -> R10
	.even
_setMetaLed::
	st -y,R10
	mov R10,R16
	.dbline -1
	.dbline 133
; }
; 
; /** turn the metadata led on or off */ 
; void setMetaLed(boolean turnOn)
; {
	.dbline 134
;    setLedReg(META_LED, turnOn);
	mov R18,R10
	ldi R16,9
	xcall _setLedReg
	.dbline -2
L25:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r turnOn 10 c
	.dbend
	.dbfunc e writeLedReg _writeLedReg fV
	.even
_writeLedReg::
	.dbline -1
	.dbline 139
; }
; 
; /** write the LED settings to the fpga */ 
; void writeLedReg(void)
; {
	.dbline 140
;    alteraWrite(ALTERA_REG_LED_1, ledReg1);
	lds R18,_ledReg1
	ldi R16,15
	xcall _alteraWrite
	.dbline 141
;    alteraWrite(ALTERA_REG_LED_2, ledReg2);
	lds R18,_ledReg2
	ldi R16,14
	xcall _alteraWrite
	.dbline -2
L26:
	.dbline 0 ; func end
	ret
	.dbend
; }
; 
; 
