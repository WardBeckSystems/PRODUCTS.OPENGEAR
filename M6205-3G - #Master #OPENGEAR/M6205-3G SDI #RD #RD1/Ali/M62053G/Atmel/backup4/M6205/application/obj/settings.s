	.module settings.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\M62053G\Atmel\M6205\application\settings.c
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053G\Atmel\M6205\application\settings.c
_dashboardEnabled:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053G\Atmel\M6205\application\settings.c
	.dbsym s dashboardEnabled _dashboardEnabled c
_dipsEnabled:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053G\Atmel\M6205\application\settings.c
	.dbsym s dipsEnabled _dipsEnabled c
_settingsInit:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053G\Atmel\M6205\application\settings.c
	.dbsym s settingsInit _settingsInit c
_dipSwitch:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053G\Atmel\M6205\application\settings.c
	.dbsym s dipSwitch _dipSwitch c
_audioGroups:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053G\Atmel\M6205\application\settings.c
	.dbsym s audioGroups _audioGroups c
_dolbySelector:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053G\Atmel\M6205\application\settings.c
	.dbsym s dolbySelector _dolbySelector c
_dialnormSetting:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053G\Atmel\M6205\application\settings.c
	.dbsym s dialnormSetting _dialnormSetting c
_pcmDelaySetting:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053G\Atmel\M6205\application\settings.c
	.dbsym s pcmDelaySetting _pcmDelaySetting c
_sdoLevelSetting:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053G\Atmel\M6205\application\settings.c
	.dbsym s sdoLevelSetting _sdoLevelSetting c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\M62053G\Atmel\M6205\application\settings.c
	.dbfunc s readSW1 _readSW1 fc
;            pin -> R16
	.even
_readSW1:
	.dbline -1
	.dbline 58
; /*******************************************************************************
;  * FILENAME:
;  *    settings.c
;  *
;  * PROJECT:
;  *    M6205
;  *
;  * FILE DESCRIPTION:
;  *    Provides access to user-configurable settings.
;  *
;  * REVISION HISTORY:
;  *    Glenn Greig (26 August 2010)
;  *       Created.
;  ******************************************************************************/
; 
; #include <ioCAN128v.h>
; #include <macros.h>
; 
; // system includes
; #include <stdlib.h>
; #include <stdio.h>
; #include <string.h>
; 
; #include "settings.h"
; #include "dboids.h"
; #include "bits.h"
; #include "wbseeadd.h"
; 
; #include "common/eeprom.h"
; #include "framework/parman.h"
; 
; // definition of DIP switch ports
; #define DIP_PORT_SW1  PINA
; #define DIP_PORT_SW2  PINC
; 
; // settings read from dip switch SW1
; static boolean dashboardEnabled = FALSE;
; static boolean dipsEnabled = FALSE;
; static boolean settingsInit = FALSE;
; 
; static uint8 dipSwitch = 0;
; static uint8 audioGroups = 0;
; static uint8 dolbySelector = 0;
; static uint8 dialnormSetting = 0;
; static uint8 pcmDelaySetting = 0;
; static uint8 sdoAudioSource[4];
; static uint8 aesAudioSource[2];
; static uint8 sdoLevelSetting = SDO_3G_A;
; 
; /*******************************************************************************
;  * Functions to read settings from dip switches
;  ******************************************************************************/
; /**
;  *  read the dip switch settings on SW1
;  *  invert the pins so "ON" is high
;  */
; static uint8 readSW1()
; {
	.dbline 59
;    uint8 pin = DIP_PORT_SW1;
	in R16,0x0
	.dbline 60
;    return ~pin;
	com R16
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbsym r pin 16 c
	.dbend
	.dbfunc s readSW2 _readSW2 fc
;            pin -> R16
	.even
_readSW2:
	.dbline -1
	.dbline 70
; }
; 
; /**
;  *  read the dip switch settings on SW2
;  *  invert the pins so "ON" is high
;  *  mask off bits[3:0] (not SW2)
;  *  Note:  as of 2010-08-27, SW2 is unused.
;  */
; static uint8 readSW2()
; {
	.dbline 71
;    uint8 pin = DIP_PORT_SW2;
	in R16,0x6
	.dbline 72
;    return (~pin) & 0xF0;
	com R16
	andi R16,240
	.dbline -2
L2:
	.dbline 0 ; func end
	ret
	.dbsym r pin 16 c
	.dbend
	.dbfunc s readAudioGroups _readAudioGroups fc
;         groups -> R20
;           dips -> R16
	.even
_readAudioGroups:
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 79
; }
; 
; /**
;  *  read the audio group selection from the input on bits[1:0]
;  */
; static uint8 readAudioGroups(uint8 dips)
; {
	.dbline 80
;    uint8 groups = 0;
	clr R20
	.dbline 81
;    if ((dips & BIT1) != 0)
	sbrs R16,1
	rjmp L4
X0:
	.dbline 82
;       groups += 1;
	inc R20
L4:
	.dbline 83
;    if ((dips & BIT0) != 0)
	sbrs R16,0
	rjmp L6
X1:
	.dbline 84
;       groups += 2;
	subi R20,254    ; addi 2
L6:
	.dbline 85
;    return groups;
	mov R16,R20
	.dbline -2
L3:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r groups 20 c
	.dbsym r dips 16 c
	.dbend
	.dbfunc s readDolbySelector _readDolbySelector fc
;       selector -> R20
;           dips -> R16
	.even
_readDolbySelector:
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 92
; }
; 
; /**
;  *  read the dolby selection from the input on bits[3:2]
;  */
; static uint8 readDolbySelector(uint8 dips)
; {
	.dbline 93
;    uint8 selector = 0;
	clr R20
	.dbline 94
;    if ((dips & BIT3) != 0)
	sbrs R16,3
	rjmp L9
X2:
	.dbline 95
;       selector += 1;
	inc R20
L9:
	.dbline 96
;    if ((dips & BIT2) != 0)
	sbrs R16,2
	rjmp L11
X3:
	.dbline 97
;       selector += 2;
	subi R20,254    ; addi 2
L11:
	.dbline 98
;    return selector;
	mov R16,R20
	.dbline -2
L8:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r selector 20 c
	.dbsym r dips 16 c
	.dbend
	.dbfunc s readDialnorm _readDialnorm fc
;           dips -> R16
	.even
_readDialnorm:
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 105
; }
; 
; /**
;  *  read the dialnorm setting from the input on bit 5
;  */
; static uint8 readDialnorm(uint8 dips)
; {
	.dbline 106
;    return ((dips & BIT5) != 0 ? TRUE : FALSE);
	sbrs R16,5
	rjmp L14
X4:
	ldi R20,1
	ldi R21,0
	xjmp L15
L14:
	clr R20
	clr R21
L15:
	mov R16,R20
	.dbline -2
L13:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r dips 16 c
	.dbend
	.dbfunc s readPcmDelay _readPcmDelay fc
;           dips -> R16
	.even
_readPcmDelay:
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 113
; }
; 
; /**
;  *  read the pcm delay setting from the input on bit 4
;  */
; static uint8 readPcmDelay(uint8 dips)
; {
	.dbline 114
;    return ((dips & BIT4) != 0 ? TRUE : FALSE);
	sbrs R16,4
	rjmp L17
X5:
	ldi R20,1
	ldi R21,0
	xjmp L18
L17:
	clr R20
	clr R21
L18:
	mov R16,R20
	.dbline -2
L16:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r dips 16 c
	.dbend
	.dbfunc s loadSettingsFromEE _loadSettingsFromEE fV
	.even
_loadSettingsFromEE:
	st -y,R20
	.dbline -1
	.dbline 125
; }
; 
; /*******************************************************************************
;  * Functions to read and write settings to EEProm
;  ******************************************************************************/
; 
; /**
;  *  read the settings from EEProm
;  */
; static void loadSettingsFromEE(void)
; {
	.dbline 126
;    if (eepromReadByte(10) == 0xAA)
	ldi R16,10
	ldi R17,0
	xcall _eepromReadByte
	cpi R16,170
	brne L20
X6:
	.dbline 127
;    {
	.dbline 128
;       dialnormSetting = eepromReadByte(12) & 0x01;  // legal values 0-1
	ldi R16,12
	ldi R17,0
	xcall _eepromReadByte
	mov R24,R16
	andi R24,1
	sts _dialnormSetting,R24
	.dbline 129
;       audioGroups = eepromReadByte(13) & 0x03;      // legal values 0-3
	ldi R16,13
	ldi R17,0
	xcall _eepromReadByte
	mov R20,R16
	mov R24,R20
	andi R24,3
	sts _audioGroups,R24
	.dbline 130
;       dolbySelector = eepromReadByte(14) & 0x03;    // legal values 0-3
	ldi R16,14
	ldi R17,0
	xcall _eepromReadByte
	mov R20,R16
	mov R24,R20
	andi R24,3
	sts _dolbySelector,R24
	.dbline 131
;       cprintf("restored settings\n");
	ldi R16,<L22
	ldi R17,>L22
	xcall _cprintf
	.dbline 132
;    }
L20:
	.dbline -2
L19:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbend
	.dbfunc s settingsChanged _settingsChanged fc
	.even
_settingsChanged:
	xcall push_xgset300C
	.dbline -1
	.dbline 139
; }
; 
; /**
;  *  read the settings from EEProm
;  */
; static boolean settingsChanged(void)
; {
	.dbline 140
;    return eepromReadByte(10) != 0xAA ||
	ldi R16,10
	ldi R17,0
	xcall _eepromReadByte
	cpi R16,170
	brne L30
X7:
	ldi R16,12
	ldi R17,0
	xcall _eepromReadByte
	lds R2,_dialnormSetting
	cp R2,R16
	breq L28
X8:
	ldi R20,1
	ldi R21,0
	xjmp L29
L28:
	clr R20
	clr R21
L29:
	sbrc R20,0
	rjmp L30
X9:
	ldi R16,13
	ldi R17,0
	xcall _eepromReadByte
	mov R10,R16
	lds R2,_audioGroups
	cp R2,R16
	breq L31
X10:
	ldi R20,1
	ldi R21,0
	xjmp L32
L31:
	clr R20
	clr R21
L32:
	movw R24,R20
	andi R24,3
	andi R25,0
	cpi R24,0
	cpc R24,R25
	brne L30
X11:
	ldi R16,14
	ldi R17,0
	xcall _eepromReadByte
	mov R10,R16
	lds R2,_dolbySelector
	cp R2,R16
	breq L33
X12:
	ldi R20,1
	ldi R21,0
	xjmp L34
L33:
	clr R20
	clr R21
L34:
	movw R24,R20
	andi R24,3
	andi R25,0
	cpi R24,0
	cpc R24,R25
	breq L24
X13:
L30:
	ldi R20,1
	ldi R21,0
	xjmp L25
L24:
	clr R20
	clr R21
L25:
	mov R16,R20
	.dbline -2
L23:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbend
	.dbfunc s saveSettingsToEE _saveSettingsToEE fV
	.even
_saveSettingsToEE:
	.dbline -1
	.dbline 150
;           dialnormSetting != eepromReadByte(12) & 0x01 ||
;           audioGroups     != eepromReadByte(13) & 0x03 ||
;           dolbySelector   != eepromReadByte(14) & 0x03;
; }
; 
; /**
;  *  write the settings to EEProm
;  */
; static void saveSettingsToEE(void)
; {
	.dbline 153
; //Ali-Rem   if (settingsChanged())
; //Ali-Rem   {
;       eepromWriteByte(10, 0xAA);
	ldi R18,170
	ldi R16,10
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 154
;       eepromWriteByte(12, dialnormSetting);
	lds R18,_dialnormSetting
	ldi R16,12
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 155
;       eepromWriteByte(13, audioGroups);
	lds R18,_audioGroups
	ldi R16,13
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 156
;       eepromWriteByte(14, dolbySelector);
	lds R18,_dolbySelector
	ldi R16,14
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 157
;       cprintf("saved settings\n");
	ldi R16,<L36
	ldi R17,>L36
	xcall _cprintf
	.dbline -2
L35:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc s saveRoutSettingsToEE _saveRoutSettingsToEE fV
	.even
_saveRoutSettingsToEE:
	.dbline -1
	.dbline 162
; //Ali-Rem   }
; }
; 
; static void saveRoutSettingsToEE(void)
; {
	.dbline 163
;    eepromWriteByte(SYNC_WORD_ADD, 0xAA);
	ldi R18,170
	ldi R16,10
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 164
;    eepromWriteByte(AUDIO_GRP_ADD, audioGroups);
	lds R18,_audioGroups
	ldi R16,13
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 165
;    cprintf("audio routing settings saved\n");
	ldi R16,<L38
	ldi R17,>L38
	xcall _cprintf
	.dbline -2
L37:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc s saveDolbySettingsToEE _saveDolbySettingsToEE fV
	.even
_saveDolbySettingsToEE:
	.dbline -1
	.dbline 169
; }
; 
; static void saveDolbySettingsToEE(void)
; {
	.dbline 170
;    eepromWriteByte(SYNC_WORD_ADD, 0xAA);
	ldi R18,170
	ldi R16,10
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 171
;    eepromWriteByte(DIAL_NORM_ADD, dialnormSetting);
	lds R18,_dialnormSetting
	ldi R16,12
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 172
;    eepromWriteByte(DOLBY_SEL_ADD, dolbySelector);
	lds R18,_dolbySelector
	ldi R16,14
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 173
;    cprintf("dolby settings saved\n");
	ldi R16,<L40
	ldi R17,>L40
	xcall _cprintf
	.dbline -2
L39:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e initSettings _initSettings fV
	.even
_initSettings::
	xcall push_xgset300C
	.dbline -1
	.dbline 183
; }
; 
; /*******************************************************************************
;  * Basic functions to manage the settings
;  ******************************************************************************/
; /**
;  *  initialize the settings on bootup
;  */
; void initSettings(void)
; {
	.dbline 184
;    dipSwitch = readSW1();
	xcall _readSW1
	sts _dipSwitch,R16
	.dbline 187
; 
; //Ali-Add Start
;    if (dipSwitch & BIT4 != 0)
	sbrs R16,0
	rjmp L42
X14:
	.dbline 188
;       PORTC |= BIT2;
	sbi 0x8,2
	xjmp L43
L42:
	.dbline 190
;    else 
;       PORTC &= ~BIT2;
	cbi 0x8,2
L43:
	.dbline 194
; //Ali-Add End   
;    
;    // switch in OFF position to enable controls
;    dashboardEnabled = ((dipSwitch & BIT7) == 0 ? TRUE : FALSE);
	lds R2,_dipSwitch
	sbrc R2,7
	rjmp L44
X15:
	ldi R20,1
	ldi R21,0
	xjmp L45
L44:
	clr R20
	clr R21
L45:
	sts _dashboardEnabled,R20
	.dbline 195
;    dipsEnabled      = ((dipSwitch & BIT6) == 0 ? TRUE : FALSE);
	lds R2,_dipSwitch
	sbrc R2,6
	rjmp L46
X16:
	ldi R20,1
	ldi R21,0
	xjmp L47
L46:
	clr R20
	clr R21
L47:
	sts _dipsEnabled,R20
	.dbline 197
;    
;    if (dipsEnabled)
	tst R20
	breq L48
X17:
	.dbline 198
;    {
	.dbline 199
;       audioGroups     = readAudioGroups(dipSwitch);
	lds R16,_dipSwitch
	xcall _readAudioGroups
	sts _audioGroups,R16
	.dbline 200
;       dolbySelector   = readDolbySelector(dipSwitch);
	lds R16,_dipSwitch
	xcall _readDolbySelector
	mov R10,R16
	sts _dolbySelector,R10
	.dbline 201
;       dialnormSetting = readDialnorm(dipSwitch);
	lds R16,_dipSwitch
	xcall _readDialnorm
	mov R10,R16
	sts _dialnormSetting,R10
	.dbline 202
;       pcmDelaySetting = readPcmDelay(dipSwitch);
	lds R16,_dipSwitch
	xcall _readPcmDelay
	mov R10,R16
	sts _pcmDelaySetting,R10
	.dbline 203
;    }
	xjmp L49
L48:
	.dbline 205
;    else
;    {
	.dbline 206
;       loadSettingsFromEE(); //Ali-Add
	xcall _loadSettingsFromEE
	.dbline 207
;    }
L49:
	.dbline 209
; 
;    settingsInit = TRUE;
	ldi R24,1
	sts _settingsInit,R24
	.dbline -2
L41:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbend
	.dbfunc e updateSettings _updateSettings fV
;         newval -> R10
	.even
_updateSettings::
	st -y,R10
	st -y,R12
	.dbline -1
	.dbline 216
; }
; 
; /**
;  *  update the settings if the dip switches change
;  */
; void updateSettings(void)
; {
	.dbline 218
; //Ali-Add Start
;    dipSwitch = readSW1();
	xcall _readSW1
	sts _dipSwitch,R16
	.dbline 219
;    if (dipSwitch & BIT4 != 0)
	sbrs R16,0
	rjmp L51
X18:
	.dbline 220
;       PORTC |= BIT2;
	sbi 0x8,2
	xjmp L52
L51:
	.dbline 222
;    else 
;       PORTC &= ~BIT2;
	cbi 0x8,2
L52:
	.dbline 226
; //Ali-Add End   
; 
;    // update dips only if enabled
;    if (dipsEnabled && !dashboardEnabled)
	lds R2,_dipsEnabled
	tst R2
	brne X24
	xjmp L53
X24:
X19:
	lds R2,_dashboardEnabled
	tst R2
	breq X25
	xjmp L53
X25:
X20:
	.dbline 227
;    {
	.dbline 229
;       uint8 newval;
;       dipSwitch = readSW1();
	xcall _readSW1
	sts _dipSwitch,R16
	.dbline 231
;       
;       newval = readAudioGroups(dipSwitch);
	xcall _readAudioGroups
	mov R10,R16
	.dbline 232
;       if (newval != audioGroups)
	lds R2,_audioGroups
	cp R16,R2
	breq L55
X21:
	.dbline 233
;       {
	.dbline 234
;          audioGroups = newval;
	sts _audioGroups,R10
	.dbline 235
;          reportParamValue(OID_AUDIO_GROUPS);
	ldi R16,3330
	ldi R17,13
	xcall _reportParamValue
	.dbline 236
;          cprintf("audioGroups = %02x\n", audioGroups);
	lds R18,_audioGroups
	clr R19
	ldi R16,<L57
	ldi R17,>L57
	xcall _cprintf
	.dbline 237
;       }
L55:
	.dbline 239
; 
;       newval = readDolbySelector(dipSwitch);
	lds R16,_dipSwitch
	xcall _readDolbySelector
	mov R12,R16
	mov R10,R12
	.dbline 240
;       if (newval != dolbySelector)
	lds R2,_dolbySelector
	cp R16,R2
	breq L58
X22:
	.dbline 241
;       {
	.dbline 242
;          dolbySelector = newval;
	sts _dolbySelector,R10
	.dbline 243
;          reportParamValue(OID_DOLBY_AUDIO_SOURCE);
	ldi R16,3586
	ldi R17,14
	xcall _reportParamValue
	.dbline 244
;          cprintf("dolbySelector = %02x\n", dolbySelector);
	lds R18,_dolbySelector
	clr R19
	ldi R16,<L60
	ldi R17,>L60
	xcall _cprintf
	.dbline 245
;       }
L58:
	.dbline 247
; 
;       newval = readDialnorm(dipSwitch);
	lds R16,_dipSwitch
	xcall _readDialnorm
	mov R12,R16
	mov R10,R12
	.dbline 248
;       if (newval != dialnormSetting)
	lds R2,_dialnormSetting
	cp R16,R2
	breq L61
X23:
	.dbline 249
;       {
	.dbline 250
;          dialnormSetting = newval;
	sts _dialnormSetting,R10
	.dbline 251
;          reportParamValue(OID_DIALNORM_SELECT);
	ldi R16,3587
	ldi R17,14
	xcall _reportParamValue
	.dbline 252
;          cprintf("dialnormSetting = %02x\n", dialnormSetting);
	lds R18,_dialnormSetting
	clr R19
	ldi R16,<L63
	ldi R17,>L63
	xcall _cprintf
	.dbline 253
;       }
L61:
	.dbline 262
; 
; /* Ali-Rem Start      newval = readPcmDelay(dipSwitch);
;       if (newval != pcmDelaySetting)
;       {
;          pcmDelaySetting = newval;
;          reportParamValue(OID_PCM_SELECTOR);
;          cprintf("pcmDelay = %02x\n", pcmDelaySetting);
;       } //Ali-Rem End */
;    }
L53:
	.dbline -2
L50:
	.dbline 0 ; func end
	ld R12,y+
	ld R10,y+
	ret
	.dbsym r newval 10 c
	.dbend
	.dbfunc e saveAllSettings _saveAllSettings fV
	.even
_saveAllSettings::
	.dbline -1
	.dbline 270
; }
; 
; /**
;  * save the current settings
;  * 
;  */
; void saveAllSettings(void)
; {
	.dbline -2
L64:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e isDashboardControlEnabled _isDashboardControlEnabled fc
	.even
_isDashboardControlEnabled::
	.dbline -1
	.dbline 283
; //   if (settingsInit)
; //      saveSettingsToEE();
; }
; 
; /*******************************************************************************
;  * External get and set functions (used by Dashboard params)
;  ******************************************************************************/
; 
; /**
;  * return true is remote control is turned on
;  */
; boolean isDashboardControlEnabled()
; {
	.dbline 284
;    return dashboardEnabled;
	lds R16,_dashboardEnabled
	.dbline -2
L65:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getDipSwitch _getDipSwitch fc
	.even
_getDipSwitch::
	.dbline -1
	.dbline 291
; }
; 
; /**
;  * return the dip switch setting
;  */
; uint8 getDipSwitch(void)
; {
	.dbline 292
;    return dipSwitch;
	lds R16,_dipSwitch
	.dbline -2
L66:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getAudioGroups _getAudioGroups fI
	.even
_getAudioGroups::
	.dbline -1
	.dbline 299
; }
; 
; /**
;  * return the audio group setting
;  */
; int getAudioGroups(void)
; {
	.dbline 300
;    return audioGroups;
	lds R16,_audioGroups
	clr R17
	.dbline -2
L67:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setAudioGroups _setAudioGroups fV
;          group -> R16,R17
	.even
_setAudioGroups::
	.dbline -1
	.dbline 307
; }
; 
; /**
;  * set the audio group setting
;  */
; void setAudioGroups(int group)
; {
	.dbline 308
;    if (dashboardEnabled)
	lds R2,_dashboardEnabled
	tst R2
	breq L69
X26:
	.dbline 309
;    {
	.dbline 310
;       audioGroups = group;
	sts _audioGroups,R16
	.dbline 311
;    }
L69:
	.dbline -2
L68:
	.dbline 0 ; func end
	ret
	.dbsym r group 16 I
	.dbend
	.dbfunc e getDolbySelector _getDolbySelector fI
	.even
_getDolbySelector::
	.dbline -1
	.dbline 318
; }
; 
; /**
;  * return the dolby selector setting
;  */
; int getDolbySelector(void)
; {
	.dbline 319
;    return dolbySelector;
	lds R16,_dolbySelector
	clr R17
	.dbline -2
L71:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setDolbySelector _setDolbySelector fV
;          group -> R16,R17
	.even
_setDolbySelector::
	.dbline -1
	.dbline 326
; }
; 
; /**
;  * set the dolby selector setting
;  */
; void setDolbySelector(int group)
; {
	.dbline 327
;    if (dashboardEnabled)
	lds R2,_dashboardEnabled
	tst R2
	breq L73
X27:
	.dbline 328
;    {
	.dbline 329
;       dolbySelector = group;
	sts _dolbySelector,R16
	.dbline 330
;    }
L73:
	.dbline -2
L72:
	.dbline 0 ; func end
	ret
	.dbsym r group 16 I
	.dbend
	.dbfunc e getDialnormSetting _getDialnormSetting fI
	.even
_getDialnormSetting::
	.dbline -1
	.dbline 337
; }
; 
; /**
;  * return the dialnorm setting
;  */
; int getDialnormSetting(void)
; {
	.dbline 338
;    return dialnormSetting;
	lds R16,_dialnormSetting
	clr R17
	.dbline -2
L75:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setDialnormSetting _setDialnormSetting fV
;          group -> R16,R17
	.even
_setDialnormSetting::
	.dbline -1
	.dbline 345
; }
; 
; /**
;  * set the dialnorm setting
;  */
; void setDialnormSetting(int group)
; {
	.dbline 346
;    if (dashboardEnabled)
	lds R2,_dashboardEnabled
	tst R2
	breq L77
X28:
	.dbline 347
;    {
	.dbline 348
;       dialnormSetting = group;
	sts _dialnormSetting,R16
	.dbline 349
;    }
L77:
	.dbline -2
L76:
	.dbline 0 ; func end
	ret
	.dbsym r group 16 I
	.dbend
	.dbfunc e getPcmDelaySetting _getPcmDelaySetting fI
	.even
_getPcmDelaySetting::
	.dbline -1
	.dbline 356
; }
; 
; /**
;  * return the PCM delay setting
;  */
; int getPcmDelaySetting(void)
; {
	.dbline 357
;    return pcmDelaySetting;
	lds R16,_pcmDelaySetting
	clr R17
	.dbline -2
L79:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setPcmDelaySetting _setPcmDelaySetting fV
;          group -> R16,R17
	.even
_setPcmDelaySetting::
	.dbline -1
	.dbline 364
; }
; 
; /**
;  * set the PCM delay setting
;  */
; void setPcmDelaySetting(int group)
; {
	.dbline 365
;    if (dashboardEnabled)
	lds R2,_dashboardEnabled
	tst R2
	breq L81
X29:
	.dbline 366
;    {
	.dbline 367
;       pcmDelaySetting = group;
	sts _pcmDelaySetting,R16
	.dbline 368
;    }
L81:
	.dbline -2
L80:
	.dbline 0 ; func end
	ret
	.dbsym r group 16 I
	.dbend
	.dbfunc e getSdoAudioSource _getSdoAudioSource fI
;          group -> R16,R17
	.even
_getSdoAudioSource::
	.dbline -1
	.dbline 375
; }
; 
; /**
;  *  return the sdo audio source for the specified group
;  */
; int getSdoAudioSource(int group)
; {
	.dbline 376
;    return sdoAudioSource[group];
	ldi R24,<_sdoAudioSource
	ldi R25,>_sdoAudioSource
	movw R30,R16
	add R30,R24
	adc R31,R25
	ldd R16,z+0
	clr R17
	.dbline -2
L83:
	.dbline 0 ; func end
	ret
	.dbsym r group 16 I
	.dbend
	.dbfunc e setSdoAudioSource _setSdoAudioSource fV
;            val -> R18,R19
;          group -> R16,R17
	.even
_setSdoAudioSource::
	.dbline -1
	.dbline 383
; }
; 
; /**
;  *  set the sdo audio source for the specified group
;  */
; void setSdoAudioSource(int group, int val)
; {
	.dbline 384
;    if (group < 4)
	cpi R16,4
	ldi R30,0
	cpc R17,R30
	brge L85
X30:
	.dbline 385
;    { 
	.dbline 386
;       sdoAudioSource[group] = val; 
	ldi R24,<_sdoAudioSource
	ldi R25,>_sdoAudioSource
	movw R30,R16
	add R30,R24
	adc R31,R25
	std z+0,R18
	.dbline 387
;    }
L85:
	.dbline -2
L84:
	.dbline 0 ; func end
	ret
	.dbsym r val 18 I
	.dbsym r group 16 I
	.dbend
	.dbfunc e getAesAudioSource _getAesAudioSource fI
;          group -> R16,R17
	.even
_getAesAudioSource::
	.dbline -1
	.dbline 394
; }
; 
; /**
;  *  return the AES audio source for the specified group
;  */
; int getAesAudioSource(int group)
; {
	.dbline 395
;    return aesAudioSource[group];
	ldi R24,<_aesAudioSource
	ldi R25,>_aesAudioSource
	movw R30,R16
	add R30,R24
	adc R31,R25
	ldd R16,z+0
	clr R17
	.dbline -2
L87:
	.dbline 0 ; func end
	ret
	.dbsym r group 16 I
	.dbend
	.dbfunc e setAesAudioSource _setAesAudioSource fV
;            val -> R18,R19
;          group -> R16,R17
	.even
_setAesAudioSource::
	.dbline -1
	.dbline 402
; }
; 
; /**
;  *  set the AES audio source for the specified group
;  */
; void setAesAudioSource(int group, int val)
; {
	.dbline 403
;    if (group < 4)
	cpi R16,4
	ldi R30,0
	cpc R17,R30
	brge L89
X31:
	.dbline 404
;    { 
	.dbline 405
;       aesAudioSource[group] = val; 
	ldi R24,<_aesAudioSource
	ldi R25,>_aesAudioSource
	movw R30,R16
	add R30,R24
	adc R31,R25
	std z+0,R18
	.dbline 406
;    }
L89:
	.dbline -2
L88:
	.dbline 0 ; func end
	ret
	.dbsym r val 18 I
	.dbsym r group 16 I
	.dbend
	.dbfunc e getSdoLevelSetting _getSdoLevelSetting fI
	.even
_getSdoLevelSetting::
	.dbline -1
	.dbline 413
; }
; 
; /**
;  *  return the sdo level
;  */
; int getSdoLevelSetting(void)
; {
	.dbline 414
;    return sdoLevelSetting;
	lds R16,_sdoLevelSetting
	clr R17
	.dbline -2
L91:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setSdoLevelSetting _setSdoLevelSetting fV
;          level -> R16,R17
	.even
_setSdoLevelSetting::
	.dbline -1
	.dbline 419
; }
; 
; /** set the sdo level */
; void setSdoLevelSetting(int level)
; {
	.dbline 420
;    if (dashboardEnabled)
	lds R2,_dashboardEnabled
	tst R2
	breq L93
X32:
	.dbline 421
;    {
	.dbline 422
;       sdoLevelSetting = level;
	sts _sdoLevelSetting,R16
	.dbline 423
;    }
L93:
	.dbline -2
L92:
	.dbline 0 ; func end
	ret
	.dbsym r level 16 I
	.dbend
	.dbfunc e getAesAudioSourceBits _getAesAudioSourceBits fc
;         regval -> R10
;             ix -> R20
	.even
_getAesAudioSourceBits::
	st -y,R10
	st -y,R20
	.dbline -1
	.dbline 430
; }
; 
; /**
;  *  return the AES audio source encoded into a single register 
;  */
; uint8 getAesAudioSourceBits(void)
; {
	.dbline 431
;    uint8 regval = 0;
	clr R10
	.dbline 433
;    uint8 ix;
;    for (ix = 0; ix < 2; ix++)
	clr R20
	xjmp L99
L96:
	.dbline 434
;    {
	.dbline 435
;       if (aesAudioSource[ix])
	ldi R24,<_aesAudioSource
	ldi R25,>_aesAudioSource
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	breq L100
X33:
	.dbline 436
;          regval |= (BIT0 << (2 * ix));
	mov R17,R20
	lsl R17
	ldi R16,1
	xcall lsl8
	or R10,R16
L100:
	.dbline 437
;    }
L97:
	.dbline 433
	inc R20
L99:
	.dbline 433
	cpi R20,2
	brlo L96
X34:
	.dbline 438
;    return regval;
	mov R16,R10
	.dbline -2
L95:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r regval 10 c
	.dbsym r ix 20 c
	.dbend
	.dbfunc e getSdoAudioSourceBits _getSdoAudioSourceBits fc
;         regval -> R10
;             ix -> R20
	.even
_getSdoAudioSourceBits::
	st -y,R10
	st -y,R20
	.dbline -1
	.dbline 443
; }
; 
; /** return the SDO audio source encoded into a single register */
; uint8 getSdoAudioSourceBits(void)
; {
	.dbline 444
;    uint8 regval = 0;
	clr R10
	.dbline 446
;    uint8 ix;
;    for (ix = 0; ix < 4; ix++)
	clr R20
	xjmp L106
L103:
	.dbline 447
;    {
	.dbline 448
;       if (sdoAudioSource[ix])
	ldi R24,<_sdoAudioSource
	ldi R25,>_sdoAudioSource
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	breq L107
X35:
	.dbline 449
;          regval |= (BIT0 << (2 * ix));
	mov R17,R20
	lsl R17
	ldi R16,1
	xcall lsl8
	or R10,R16
L107:
	.dbline 450
;    }
L104:
	.dbline 446
	inc R20
L106:
	.dbline 446
	cpi R20,4
	brlo L103
X36:
	.dbline 451
;    return regval;
	mov R16,R10
	.dbline -2
L102:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r regval 10 c
	.dbsym r ix 20 c
	.dbend
	.dbfunc e setAudioRoutSave _setAudioRoutSave fV
;              s -> R20,R21
	.even
_setAudioRoutSave::
	st -y,R20
	st -y,R21
	movw R20,R16
	.dbline -1
	.dbline 455
; }
; 
; void setAudioRoutSave(int s)
; {
	.dbline 456
;    if (s == 1)
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	brne L110
X37:
	.dbline 457
;       saveRoutSettingsToEE();
	xcall _saveRoutSettingsToEE
L110:
	.dbline -2
L109:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r s 20 I
	.dbend
	.dbfunc e setDolbySave _setDolbySave fV
;              s -> R20,R21
	.even
_setDolbySave::
	st -y,R20
	st -y,R21
	movw R20,R16
	.dbline -1
	.dbline 461
; }
; 
; void setDolbySave(int s)
; {
	.dbline 462
;    if (s == 1)
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	brne L113
X38:
	.dbline 463
;       saveDolbySettingsToEE();
	xcall _saveDolbySettingsToEE
L113:
	.dbline -2
L112:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r s 20 I
	.dbend
	.area bss(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053G\Atmel\M6205\application\settings.c
_aesAudioSource:
	.blkb 2
	.dbsym s aesAudioSource _aesAudioSource A[2:2]c
_sdoAudioSource:
	.blkb 4
	.dbsym s sdoAudioSource _sdoAudioSource A[4:4]c
	.area lit(rom, con, rel)
L63:
	.byte 'd,'i,'a,'l,'n,'o,'r,'m,'S,'e,'t,'t,'i,'n,'g,32
	.byte 61,32,37,48,50,'x,10,0
L60:
	.byte 'd,'o,'l,'b,'y,'S,'e,'l,'e,'c,'t,'o,'r,32,61,32
	.byte 37,48,50,'x,10,0
L57:
	.byte 'a,'u,'d,'i,'o,'G,'r,'o,'u,'p,'s,32,61,32,37,48
	.byte 50,'x,10,0
L40:
	.byte 'd,'o,'l,'b,'y,32,'s,'e,'t,'t,'i,'n,'g,'s,32,'s
	.byte 'a,'v,'e,'d,10,0
L38:
	.byte 'a,'u,'d,'i,'o,32,'r,'o,'u,'t,'i,'n,'g,32,'s,'e
	.byte 't,'t,'i,'n,'g,'s,32,'s,'a,'v,'e,'d,10,0
L36:
	.byte 's,'a,'v,'e,'d,32,'s,'e,'t,'t,'i,'n,'g,'s,10,0
L22:
	.byte 'r,'e,'s,'t,'o,'r,'e,'d,32,'s,'e,'t,'t,'i,'n,'g
	.byte 's,10,0
; }
; 
