	.module settings.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\M62053Gdts\Atmel\M6205\application\settings.c
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gdts\Atmel\M6205\application\settings.c
_dashboardEnabled:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gdts\Atmel\M6205\application\settings.c
	.dbsym s dashboardEnabled _dashboardEnabled c
_dipsEnabled:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gdts\Atmel\M6205\application\settings.c
	.dbsym s dipsEnabled _dipsEnabled c
_settingsInit:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gdts\Atmel\M6205\application\settings.c
	.dbsym s settingsInit _settingsInit c
_dipSwitch:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gdts\Atmel\M6205\application\settings.c
	.dbsym s dipSwitch _dipSwitch c
_dipSwitch2:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gdts\Atmel\M6205\application\settings.c
	.dbsym s dipSwitch2 _dipSwitch2 c
_audioGroups:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gdts\Atmel\M6205\application\settings.c
	.dbsym s audioGroups _audioGroups c
_dolbySelector:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gdts\Atmel\M6205\application\settings.c
	.dbsym s dolbySelector _dolbySelector c
_dialnormSetting:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gdts\Atmel\M6205\application\settings.c
	.dbsym s dialnormSetting _dialnormSetting c
_dtsUmLfeFunc:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gdts\Atmel\M6205\application\settings.c
	.dbsym s dtsUmLfeFunc _dtsUmLfeFunc c
_dtsUmInMode:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gdts\Atmel\M6205\application\settings.c
	.dbsym s dtsUmInMode _dtsUmInMode c
_dtsUmOutMode:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gdts\Atmel\M6205\application\settings.c
	.dbsym s dtsUmOutMode _dtsUmOutMode c
_dtsSelector:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gdts\Atmel\M6205\application\settings.c
	.dbsym s dtsSelector _dtsSelector c
_dtsUpmixMenuState:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gdts\Atmel\M6205\application\settings.c
	.dbsym s dtsUpmixMenuState _dtsUpmixMenuState c
_dtsUpmixMenuState2:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gdts\Atmel\M6205\application\settings.c
	.dbsym s dtsUpmixMenuState2 _dtsUpmixMenuState2 c
_audioRoutingMenuState:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gdts\Atmel\M6205\application\settings.c
	.dbsym s audioRoutingMenuState _audioRoutingMenuState c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\M62053Gdts\Atmel\M6205\application\settings.c
	.dbfunc s readSW1 _readSW1 fc
;            pin -> R16
	.even
_readSW1:
	.dbline -1
	.dbline 87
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
; //#include "dtsboard.h"
; #include "dtsserial.h"
; #include "util.h"
; #include "boardtype.h"
; 
; #include "common/eeprom.h"
; #include "framework/parman.h"
; #include "common/ogpdef.h"
; #include "framework/menucomm.h"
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
; static uint8 dipSwitch2 = 0;
; static uint8 audioGroups = 0;
; static uint8 dolbySelector = 0;
; static uint8 dialnormSetting = 0;
; 
; #ifdef DTS_UPMIX
; static uint8 dtsUmLfeFunc = 0;
; static uint8 dtsUmInMode = 0;
; static uint8 dtsUmOutMode = 0;
; static uint8 dtsSelector = 0;
; 
; static uint8 dtsUpmixMenuState = 0;
; static uint8 dtsUpmixMenuState2 = 0;
; #endif
; 
; static uint8 audioRoutingMenuState = 0; 
; 
; #ifdef DTS_MULTIMERGE
; static uint8 dtsMmOutMode = 0;
; static uint8 dtsMmUmLfeCut = 2;
; static uint8 dtsMmDmLfeCut = 2;
; static uint8 dtsMmMode = 0;
; static uint8 dtsMmLatency = 0;
; static uint8 dtsMmInSource = 0;
; 
; static uint8 dtsMmMenuState = 0;
; #endif
; 
; #ifdef AUDIO_SWAP
; static uint8 swapCLfe = 0;
; #endif
; /*******************************************************************************
;  * Functions to read settings from dip switches
;  ******************************************************************************/
; /**
;  *  read the dip switch settings on SW1
;  *  invert the pins so "ON" is high
;  */
; static uint8 readSW1()
; {
	.dbline 88
;    uint8 pin = DIP_PORT_SW1;
	in R16,0x0
	.dbline 89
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
	.dbline 99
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
	.dbline 100
;    uint8 pin = DIP_PORT_SW2;
	in R16,0x6
	.dbline 101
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
	.dbline 108
; } 
; 
; /**
;  *  read the audio group selection from the input on bits[1:0]
;  */
; static uint8 readAudioGroups(uint8 dips)
; {
	.dbline 109
;    uint8 groups = 0;
	clr R20
	.dbline 110
;    if ((dips & BIT1) != 0)
	sbrs R16,1
	rjmp L4
X0:
	.dbline 111
;       groups += 1;
	inc R20
L4:
	.dbline 112
;    if ((dips & BIT0) != 0)
	sbrs R16,0
	rjmp L6
X1:
	.dbline 113
;       groups += 2;
	subi R20,254    ; addi 2
L6:
	.dbline 114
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
	.dbfunc s readUpmixOutMode _readUpmixOutMode fc
;       selector -> R20
;           dips -> R16
	.even
_readUpmixOutMode:
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 184
; }
; 
; /**
;  *  read the DTS Multimerge Output Mode from the dip switch on bit[2]
;  */
; #ifdef DTS_MULTIMERGE
; static uint8 readMmOutMode(uint8 dips)
; {
;    return ((dips & BIT2) != 0 ? TRUE : FALSE);
; }
; #endif
; 
; /**
;  *  read the DTS Multimerge Upmix LFE Cutoff from the dip switch on bit[3:5]
;  */
; #ifdef DTS_MULTIMERGE
; static uint8 readMmUmLfeCut(uint8 dips)
; {
;    uint8 selector = 0;
;    if ((dips & BIT5) != 0)
;       selector += 1;
;    if ((dips & BIT4) != 0)
;       selector += 2;
;    if ((dips & BIT3) != 0)
;       selector += 4;
;    
;    if (selector > 5)
;       selector = 5;
; 	  	  
;    return selector;
; }
; #endif
; 
; /**
;  *  read the DTS Multimerge Downmix LFE Cutoff from the dip switch 2 on bit[0:2]
;  */
; #ifdef DTS_MULTIMERGE
; static uint8 readMmDmLfeCut(uint8 dips)
; {
;    uint8 selector = 0;
;    if ((dips & BIT5) != 0)
;       selector += 1;
;    if ((dips & BIT6) != 0)
;       selector += 2;
;    if ((dips & BIT7) != 0)
;       selector += 4;
;    
;    if (selector > 5)
;       selector = 5;
; 	  	  
;    return selector;
; }
; #endif
; 
; /**
;  *  read the DTS Multimerge Input Source from the dip switch 2 on bit[4]
;  */
; #ifdef DTS_MULTIMERGE
; static uint8 readMmInSource(uint8 dips)
; {
;    return ((dips & BIT4) != 0 ? TRUE : FALSE);
; }
; #endif
; 
; /**
;  *  read the DTS Upmix Output Mode from the dip switch on bits[2:4]
;  */
; #ifdef DTS_UPMIX
; static uint8 readUpmixOutMode(uint8 dips)
; {
	.dbline 185
;    uint8 selector = 0;
	clr R20
	.dbline 186
;    if ((dips & BIT4) != 0)
	sbrs R16,4
	rjmp L9
X2:
	.dbline 187
;       selector += 1;
	inc R20
L9:
	.dbline 188
;    if ((dips & BIT3) != 0)
	sbrs R16,3
	rjmp L11
X3:
	.dbline 189
;       selector += 2;
	subi R20,254    ; addi 2
L11:
	.dbline 190
;    if ((dips & BIT2) != 0)
	sbrs R16,2
	rjmp L13
X4:
	.dbline 191
;       selector += 4;
	subi R20,252    ; addi 4
L13:
	.dbline 193
; 	  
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
	.dbfunc s readUpmixLfe _readUpmixLfe fc
;           dips -> R16
	.even
_readUpmixLfe:
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 202
; }
; #endif
; 
; /**
;  *  read the DTS Upmix LFE setting from the dip switch on bit 5
;  */
; #ifdef DTS_UPMIX
; static uint8 readUpmixLfe(uint8 dips)
; {
	.dbline 203
;    return ((dips & BIT5) != 0 ? TRUE : FALSE);
	sbrs R16,5
	rjmp L16
X5:
	ldi R20,1
	ldi R21,0
	xjmp L17
L16:
	clr R20
	clr R21
L17:
	mov R16,R20
	.dbline -2
L15:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r dips 16 c
	.dbend
	.dbfunc s readDtsSelector _readDtsSelector fc
;       selector -> R20
;           dips -> R16
	.even
_readDtsSelector:
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 212
; }
; #endif
; 
; /**
;  *  read the DTS Upmix Input AES stream from the dip switch 2 on bits[0:1]
;  */
; #ifdef DTS_UPMIX
; static uint8 readDtsSelector(uint8 dips)
; {
	.dbline 213
;    uint8 selector = 0;
	clr R20
	.dbline 214
;    if ((dips & BIT6) != 0)
	sbrs R16,6
	rjmp L19
X6:
	.dbline 215
;       selector += 1;
	inc R20
L19:
	.dbline 216
;    if ((dips & BIT7) != 0)
	sbrs R16,7
	rjmp L21
X7:
	.dbline 217
;       selector += 2;
	subi R20,254    ; addi 2
L21:
	.dbline 219
;    
;    return selector;
	mov R16,R20
	.dbline -2
L18:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r selector 20 c
	.dbsym r dips 16 c
	.dbend
	.dbfunc s loadSettingsFromEE _loadSettingsFromEE fV
	.even
_loadSettingsFromEE:
	st -y,R20
	.dbline -1
	.dbline 230
; }
; #endif
; /*******************************************************************************
;  * Functions to read and write settings to EEProm
;  ******************************************************************************/
; 
; /**
;  *  read the settings from EEProm
;  */
; static void loadSettingsFromEE(void)
; {
	.dbline 231
;    if (eepromReadByte(10) == 0xAA)
	ldi R16,10
	ldi R17,0
	xcall _eepromReadByte
	cpi R16,170
	brne L24
X8:
	.dbline 232
;    {
	.dbline 233
;       audioGroups = eepromReadByte(AUDIO_GRP_ADD) & 0x03;    //legal values 0-3
	ldi R16,16
	ldi R17,0
	xcall _eepromReadByte
	mov R24,R16
	andi R24,3
	sts _audioGroups,R24
	.dbline 235
; #ifdef DTS_UPMIX
;    	  dtsUmLfeFunc = eepromReadByte(DTS_UM_LFE_ADD) & 0x01;  //legal values 0-1
	ldi R16,15
	ldi R17,0
	xcall _eepromReadByte
	mov R20,R16
	mov R24,R20
	andi R24,1
	sts _dtsUmLfeFunc,R24
	.dbline 236
;    	  dtsUmOutMode = eepromReadByte(DTS_UM_OUT_ADD) & 0x07;  //legal values 0-7
	ldi R16,14
	ldi R17,0
	xcall _eepromReadByte
	mov R20,R16
	mov R24,R20
	andi R24,7
	sts _dtsUmOutMode,R24
	.dbline 237
;       dtsSelector = eepromReadByte(DTS_SELECT_ADD) & 0x03;   //legal values 0-3
	ldi R16,18
	ldi R17,0
	xcall _eepromReadByte
	mov R20,R16
	mov R24,R20
	andi R24,3
	sts _dtsSelector,R24
	.dbline 250
; #endif
; #ifdef DTS_MULTIMERGE
;       dtsMmOutMode = eepromReadByte(DTS_MM_OUT_ADD) & 0x01;  //legal values 0-1
;       dtsMmUmLfeCut = eepromReadByte(DTS_MM_UM_LFE_ADD) & 0x07;
; 	  if (dtsMmUmLfeCut > 5)
; 	     dtsMmUmLfeCut = 5;							  	     //legal values 0-5
;       dtsMmDmLfeCut = eepromReadByte(DTS_MM_DM_LFE_ADD) & 0x07;
; 	  if (dtsMmDmLfeCut > 5)
; 	     dtsMmDmLfeCut = 5;							  	     //legal values 0-5
; 	  dtsMmInSource = eepromReadByte(DTS_MM_IN_SRC_ADD) & 0x01; //legal values 0-1
; #endif
; //	  cprintf("restored settings\n");
;    }
L24:
	.dbline -2
L23:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbend
	.dbfunc s saveRoutSettingsToEE _saveRoutSettingsToEE fV
	.even
_saveRoutSettingsToEE:
	.dbline -1
	.dbline 257
; }
; 
; /**
;  *  write the audio routing settings to EEProm
;  */
; static void saveRoutSettingsToEE(void)
; {
	.dbline 258
;    eepromWriteByte(SYNC_WORD_ADD, 0xAA);
	ldi R18,170
	ldi R16,10
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 259
;    eepromWriteByte(AUDIO_GRP_ADD, audioGroups);
	lds R18,_audioGroups
	ldi R16,16
	ldi R17,0
	xcall _eepromWriteByte
	.dbline -2
L26:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc s saveDtsUpmixSettingsToEE _saveDtsUpmixSettingsToEE fV
	.even
_saveDtsUpmixSettingsToEE:
	.dbline -1
	.dbline 268
; //   cprintf("audio routing settings saved\n");
; }
; 
; /**
;  *  write the dts upmix settings to EEProm
;  */
; #ifdef DTS_UPMIX
; static void saveDtsUpmixSettingsToEE(void)
; {
	.dbline 269
;    eepromWriteByte(SYNC_WORD_ADD, 0xAA);
	ldi R18,170
	ldi R16,10
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 270
;    eepromWriteByte(DTS_UM_LFE_ADD, dtsUmLfeFunc);
	lds R18,_dtsUmLfeFunc
	ldi R16,15
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 271
;    eepromWriteByte(DTS_UM_OUT_ADD, dtsUmOutMode);
	lds R18,_dtsUmOutMode
	ldi R16,14
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 272
;    eepromWriteByte(DTS_SELECT_ADD, dtsSelector);
	lds R18,_dtsSelector
	ldi R16,18
	ldi R17,0
	xcall _eepromWriteByte
	.dbline -2
L27:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e initSettings _initSettings fV
	.even
_initSettings::
	xcall push_xgset300C
	.dbline -1
	.dbline 300
; 
; //   cprintf("dts upmix settings saved\n");
; }
; #endif
; 
; /**
;  *  write the dts multimerge settings to EEProm
;  */
; #ifdef DTS_MULTIMERGE
; static void saveDtsMmSettingsToEE(void)
; {
;    eepromWriteByte(SYNC_WORD_ADD, 0xAA);
;    eepromWriteByte(DTS_MM_OUT_ADD, dtsMmOutMode);
;    eepromWriteByte(DTS_MM_UM_LFE_ADD, dtsMmUmLfeCut);
;    eepromWriteByte(DTS_MM_DM_LFE_ADD, dtsMmDmLfeCut);
;    eepromWriteByte(DTS_MM_IN_SRC_ADD, dtsMmInSource);
; 
; //   cprintf("dts multimerge settings saved\n");
; }
; #endif
; /*******************************************************************************
;  * Basic functions to manage the settings
;  ******************************************************************************/
; /**
;  *  initialize the settings on bootup
;  */
; void initSettings(void)
; {
	.dbline 301
;    dipSwitch = readSW1();
	xcall _readSW1
	sts _dipSwitch,R16
	.dbline 302
;    dipSwitch2 = readSW2();
	xcall _readSW2
	sts _dipSwitch2,R16
	.dbline 305
; 
;    // switch in OFF position to enable controls
;    dashboardEnabled = ((dipSwitch & BIT7) == 0 ? TRUE : FALSE);
	lds R2,_dipSwitch
	sbrc R2,7
	rjmp L29
X9:
	ldi R20,1
	ldi R21,0
	xjmp L30
L29:
	clr R20
	clr R21
L30:
	sts _dashboardEnabled,R20
	.dbline 306
;    dipsEnabled      = ((dipSwitch & BIT6) == 0 ? TRUE : FALSE);
	lds R2,_dipSwitch
	sbrc R2,6
	rjmp L31
X10:
	ldi R20,1
	ldi R21,0
	xjmp L32
L31:
	clr R20
	clr R21
L32:
	sts _dipsEnabled,R20
	.dbline 308
;    
;    if (dashboardEnabled)
	lds R2,_dashboardEnabled
	tst R2
	breq L33
X11:
	.dbline 309
;    {
	.dbline 311
; #ifdef DTS_UPMIX
;       dtsUpmixMenuState = 0;
	clr R2
	sts _dtsUpmixMenuState,R2
	.dbline 316
; #endif   
; #ifdef DTS_MULTIMERGE
; 	  dtsMmMenuState = 0;
; #endif   
;       audioRoutingMenuState = 0;
	sts _audioRoutingMenuState,R2
	.dbline 317
;    }
	xjmp L34
L33:
	.dbline 319
;    else 
;    {
	.dbline 321
; #ifdef DTS_UPMIX
;       dtsUpmixMenuState = 1;
	ldi R24,1
	sts _dtsUpmixMenuState,R24
	.dbline 326
; #endif   
; #ifdef DTS_MULTIMERGE
; 	  dtsMmMenuState = 1;
; #endif   
; 	  audioRoutingMenuState = 1;	  
	sts _audioRoutingMenuState,R24
	.dbline 327
;    }
L34:
	.dbline 329
; 
;    if (dipsEnabled)
	lds R2,_dipsEnabled
	tst R2
	breq L35
X12:
	.dbline 330
;    {
	.dbline 331
;       audioGroups     = readAudioGroups(dipSwitch);
	lds R16,_dipSwitch
	xcall _readAudioGroups
	mov R10,R16
	sts _audioGroups,R10
	.dbline 333
; #ifdef DTS_UPMIX
; 	  dtsUmOutMode	  = readUpmixOutMode(dipSwitch);
	lds R16,_dipSwitch
	xcall _readUpmixOutMode
	mov R10,R16
	sts _dtsUmOutMode,R10
	.dbline 334
; 	  dtsUmLfeFunc	  = readUpmixLfe(dipSwitch); 
	lds R16,_dipSwitch
	xcall _readUpmixLfe
	mov R10,R16
	sts _dtsUmLfeFunc,R10
	.dbline 335
; 	  dtsSelector     = readDtsSelector(dipSwitch2);
	lds R16,_dipSwitch2
	xcall _readDtsSelector
	mov R10,R16
	sts _dtsSelector,R10
	.dbline 343
; #endif	  
; #ifdef DTS_MULTIMERGE
;       dtsMmOutMode    = readMmOutMode(dipSwitch);
; 	  dtsMmUmLfeCut   = readMmUmLfeCut(dipSwitch);
; 	  dtsMmDmLfeCut   = readMmDmLfeCut(dipSwitch2);
; 	  dtsMmInSource	  = readMmInSource(dipSwitch2);
; #endif	  
;    }
	xjmp L36
L35:
	.dbline 345
;    else
;    {
	.dbline 346
;       loadSettingsFromEE(); 
	xcall _loadSettingsFromEE
	.dbline 347
;    }
L36:
	.dbline 349
; 
;    settingsInit = TRUE;
	ldi R24,1
	sts _settingsInit,R24
	.dbline -2
L28:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbend
	.dbfunc e updateSettings _updateSettings fV
;         newval -> R10
	.even
_updateSettings::
	xcall push_xgset003C
	sbiw R28,2
	.dbline -1
	.dbline 356
; }
; 
; /**
;  *  update the settings if the dip switches change
;  */
; void updateSettings(void)
; {
	.dbline 358
;    // update dips only if enabled
;    if (dipsEnabled && !dashboardEnabled)
	lds R2,_dipsEnabled
	tst R2
	brne X21
	xjmp L38
X21:
X13:
	lds R2,_dashboardEnabled
	tst R2
	breq X22
	xjmp L38
X22:
X14:
	.dbline 359
;    {
	.dbline 361
;       uint8 newval;
;       dipSwitch = readSW1();
	xcall _readSW1
	sts _dipSwitch,R16
	.dbline 362
; 	  dipSwitch2 = readSW2();
	xcall _readSW2
	sts _dipSwitch2,R16
	.dbline 364
;       
;       newval = readAudioGroups(dipSwitch);
	lds R16,_dipSwitch
	xcall _readAudioGroups
	mov R10,R16
	.dbline 365
;       if (newval != audioGroups)
	lds R2,_audioGroups
	cp R16,R2
	breq L40
X15:
	.dbline 366
;       {
	.dbline 367
;          audioGroups = newval;
	sts _audioGroups,R10
	.dbline 368
;          reportParamValue(OID_AUDIO_GROUPS);
	ldi R16,3330
	ldi R17,13
	xcall _reportParamValue
	.dbline 370
; //         cprintf("audioGroups = %02x\n", audioGroups);
;       }
L40:
	.dbline 373
; 
; #ifdef DTS_UPMIX
;       newval = readUpmixOutMode(dipSwitch);
	lds R16,_dipSwitch
	xcall _readUpmixOutMode
	mov R12,R16
	mov R10,R12
	.dbline 374
;       if (newval != dtsUmOutMode)
	lds R2,_dtsUmOutMode
	cp R16,R2
	breq L42
X16:
	.dbline 375
;       {
	.dbline 376
;          if (Set_OutputMode (0x01, newval))
	mov R2,R10
	clr R3
	clr R4
	clr R5
	std y+0,R4
	std y+1,R5
	movw R18,R2
	ldi R16,1
	xcall _Set_OutputMode
	movw R12,R16
	cpi R16,0
	cpc R16,R17
	breq L44
X17:
	.dbline 377
;  	     {
	.dbline 378
; 		    dtsUmOutMode = newval;
	sts _dtsUmOutMode,R10
	.dbline 379
;             reportParamValue(OID_DTS_UM_OUT_MODE);
	ldi R16,3858
	ldi R17,15
	xcall _reportParamValue
	.dbline 381
; //            cprintf("DTS Upmix Output Mode = %02x\n", dtsUmOutMode);
; 		 }	
L44:
	.dbline 382
;       }
L42:
	.dbline 386
; #endif
; 
; #ifdef DTS_UPMIX
;       newval = readUpmixLfe(dipSwitch);
	lds R16,_dipSwitch
	xcall _readUpmixLfe
	mov R12,R16
	mov R10,R12
	.dbline 387
;       if (newval != dtsUmLfeFunc)
	lds R2,_dtsUmLfeFunc
	cp R16,R2
	breq L46
X18:
	.dbline 388
;       {
	.dbline 389
;          if (Set_LfeMode (0x01, newval))
	mov R2,R10
	clr R3
	clr R4
	clr R5
	std y+0,R4
	std y+1,R5
	movw R18,R2
	ldi R16,1
	xcall _Set_LfeMode
	movw R12,R16
	cpi R16,0
	cpc R16,R17
	breq L48
X19:
	.dbline 390
;  	     {
	.dbline 391
; 		    dtsUmLfeFunc = newval;
	sts _dtsUmLfeFunc,R10
	.dbline 392
;             reportParamValue(OID_DTS_UM_LFE);
	ldi R16,3857
	ldi R17,15
	xcall _reportParamValue
	.dbline 394
; //            cprintf("DTS Upmix LFE = %02x\n", dtsUmLfeFunc);
; 		 }	
L48:
	.dbline 395
;       }
L46:
	.dbline 399
; #endif
; 
; #ifdef DTS_UPMIX
; 	  newval = readDtsSelector(dipSwitch2);
	lds R16,_dipSwitch2
	xcall _readDtsSelector
	mov R12,R16
	mov R10,R12
	.dbline 400
;       if (newval != dtsSelector)
	lds R2,_dtsSelector
	cp R16,R2
	breq L50
X20:
	.dbline 401
;       {
	.dbline 402
; 	     dtsSelector = newval;
	sts _dtsSelector,R10
	.dbline 403
;          reportParamValue(OID_DTS_UM_AUDIO_SOURCE);
	ldi R16,3861
	ldi R17,15
	xcall _reportParamValue
	.dbline 404
;       }
L50:
	.dbline 454
; #endif
; 
; #ifdef DTS_MULTIMERGE
;       newval = readMmOutMode(dipSwitch);
; 	  if (newval != dtsMmOutMode)
; 	  {
;          if (Set_OutputMode (0x04, newval))
; 	     {
; 		    dtsMmOutMode = newval;
; 		    reportParamValue(OID_DTS_MM_OUT_MODE);
; 	     }		
; 	  }
; #endif
; 
; #ifdef DTS_MULTIMERGE
;       newval = readMmUmLfeCut(dipSwitch);
; 	  if (newval != dtsMmUmLfeCut)
; 	  {
;          if (Set_MMR_UM_OutputLFECutoff(0x04,newval))
; 	     {
; 		    dtsMmUmLfeCut = newval;
; 		    reportParamValue(OID_DTS_MM_UM_LFE_CUT);
; 		 }	
; 	  }
; #endif
; 
; #ifdef DTS_MULTIMERGE
;       newval = readMmDmLfeCut(dipSwitch2);
; 	  if (newval != dtsMmDmLfeCut)
; 	  {
;          if (Set_MMR_DM_OutputLFECutoff(0x04,newval))
; 	     {
; 		    dtsMmDmLfeCut = newval;
; 		    reportParamValue(OID_DTS_MM_DM_LFE_CUT);
; 		 }
; 	  }
; #endif 
; 
; #ifdef DTS_MULTIMERGE
; 	  newval = readMmInSource(dipSwitch2);
; 	  if (newval != dtsMmInSource)
; 	  {
;          if (Set_InputSource(0x04, newval))
; 	     {   
; 			dtsMmInSource = newval;
; 		    reportParamValue(OID_DTS_MM_IN_SOURCE);
; 	     }
;       }		 
; #endif
;    }
L38:
	.dbline -2
L37:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgset003C
	.dbsym r newval 10 c
	.dbend
	.dbfunc e saveAllSettings _saveAllSettings fV
	.even
_saveAllSettings::
	.dbline -1
	.dbline 462
; }
; 
; /**
;  * save the current settings
;  * 
;  */
; void saveAllSettings(void)
; {
	.dbline -2
L52:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e isDashboardControlEnabled _isDashboardControlEnabled fc
	.even
_isDashboardControlEnabled::
	.dbline -1
	.dbline 475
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
	.dbline 476
;    return dashboardEnabled;
	lds R16,_dashboardEnabled
	.dbline -2
L53:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getDipSwitch _getDipSwitch fc
	.even
_getDipSwitch::
	.dbline -1
	.dbline 483
; }
; 
; /**
;  * return the dip switch setting
;  */
; uint8 getDipSwitch(void)
; {
	.dbline 484
;    return dipSwitch;
	lds R16,_dipSwitch
	.dbline -2
L54:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getAudioGroups _getAudioGroups fI
	.even
_getAudioGroups::
	.dbline -1
	.dbline 491
; }
; 
; /**
;  * return the audio group setting
;  */
; int getAudioGroups(void)
; {
	.dbline 492
;    return audioGroups;
	lds R16,_audioGroups
	clr R17
	.dbline -2
L55:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setAudioGroups _setAudioGroups fV
;          group -> R16,R17
	.even
_setAudioGroups::
	.dbline -1
	.dbline 499
; }
; 
; /**
;  * set the audio group setting
;  */
; void setAudioGroups(int group)
; {
	.dbline 500
;    if (dashboardEnabled)
	lds R2,_dashboardEnabled
	tst R2
	breq L57
X23:
	.dbline 501
;    {
	.dbline 502
;       audioGroups = group;
	sts _audioGroups,R16
	.dbline 503
;    }
L57:
	.dbline -2
L56:
	.dbline 0 ; func end
	ret
	.dbsym r group 16 I
	.dbend
	.dbfunc e getDolbySelector _getDolbySelector fI
	.even
_getDolbySelector::
	.dbline -1
	.dbline 510
; }
; 
; /**
;  * return the dolby selector setting
;  */
; int getDolbySelector(void)
; {
	.dbline 511
;    return dolbySelector;
	lds R16,_dolbySelector
	clr R17
	.dbline -2
L59:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getDialnormSetting _getDialnormSetting fI
	.even
_getDialnormSetting::
	.dbline -1
	.dbline 518
; } 
; 
; /**
;  * return the dialnorm setting
;  */
; int getDialnormSetting(void)
; {
	.dbline 519
;    return dialnormSetting;
	lds R16,_dialnormSetting
	clr R17
	.dbline -2
L60:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setAudioRoutSave _setAudioRoutSave fV
;              s -> R20,R21
	.even
_setAudioRoutSave::
	st -y,R20
	st -y,R21
	movw R20,R16
	.dbline -1
	.dbline 523
; } 
; 
; void setAudioRoutSave(int s)
; {
	.dbline 524
;    if (dashboardEnabled)
	lds R2,_dashboardEnabled
	tst R2
	breq L62
X24:
	.dbline 525
;    {
	.dbline 526
;       if (s == 1)
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	brne L64
X25:
	.dbline 527
;          saveRoutSettingsToEE();
	xcall _saveRoutSettingsToEE
L64:
	.dbline 528
;    }
L62:
	.dbline -2
L61:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r s 20 I
	.dbend
	.dbfunc e getDtsUmLfeFunc _getDtsUmLfeFunc fI
	.even
_getDtsUmLfeFunc::
	.dbline -1
	.dbline 536
; }   
; 
; /**
;  *  return the dts lfe mode
;  */
; #ifdef DTS_UPMIX
; int getDtsUmLfeFunc(void)
; {
	.dbline 537
;    return dtsUmLfeFunc;
	lds R16,_dtsUmLfeFunc
	clr R17
	.dbline -2
L66:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setDtsUmLfeFunc _setDtsUmLfeFunc fV
;        lfefunc -> R10,R11
	.even
_setDtsUmLfeFunc::
	st -y,R10
	st -y,R11
	movw R10,R16
	sbiw R28,2
	.dbline -1
	.dbline 544
; }
; #endif
; 
; /** set the dts lfe mode */
; #ifdef DTS_UPMIX
; void setDtsUmLfeFunc(int lfefunc)
; {
	.dbline 545
;    if (dashboardEnabled)
	lds R2,_dashboardEnabled
	tst R2
	breq L68
X26:
	.dbline 546
;    {
	.dbline 547
;       if (Set_LfeMode (0x01, lfefunc))
	movw R2,R10
	clr R4
	sbrc R3,7
	com R4
	clr R5
	sbrc R4,7
	com R5
	std y+0,R4
	std y+1,R5
	movw R18,R2
	ldi R16,1
	xcall _Set_LfeMode
	cpi R16,0
	cpc R16,R17
	breq L70
X27:
	.dbline 548
; 	     dtsUmLfeFunc = lfefunc;
	sts _dtsUmLfeFunc,R10
L70:
	.dbline 549
;    }
L68:
	.dbline -2
L67:
	.dbline 0 ; func end
	adiw R28,2
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r lfefunc 10 I
	.dbend
	.dbfunc e getDtsUmOutMode _getDtsUmOutMode fI
	.even
_getDtsUmOutMode::
	.dbline -1
	.dbline 558
; }
; #endif
; 
; /**
;  *  return the dts upmix output mode
;  */
; #ifdef DTS_UPMIX
; int getDtsUmOutMode(void)
; {
	.dbline 559
;    return dtsUmOutMode;
	lds R16,_dtsUmOutMode
	clr R17
	.dbline -2
L72:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setDtsUmOutMode _setDtsUmOutMode fV
;        outmode -> R10,R11
	.even
_setDtsUmOutMode::
	st -y,R10
	st -y,R11
	movw R10,R16
	sbiw R28,2
	.dbline -1
	.dbline 566
; }
; #endif
; 
; /** set the dts upmix output mode */
; #ifdef DTS_UPMIX
; void setDtsUmOutMode(int outmode)
; {
	.dbline 567
;    if (dashboardEnabled)
	lds R2,_dashboardEnabled
	tst R2
	breq L74
X28:
	.dbline 568
;    {
	.dbline 569
;       if (Set_OutputMode (0x01, outmode))
	movw R2,R10
	clr R4
	sbrc R3,7
	com R4
	clr R5
	sbrc R4,7
	com R5
	std y+0,R4
	std y+1,R5
	movw R18,R2
	ldi R16,1
	xcall _Set_OutputMode
	cpi R16,0
	cpc R16,R17
	breq L76
X29:
	.dbline 570
;          dtsUmOutMode = outmode;
	sts _dtsUmOutMode,R10
L76:
	.dbline 571
;    }
L74:
	.dbline -2
L73:
	.dbline 0 ; func end
	adiw R28,2
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r outmode 10 I
	.dbend
	.dbfunc e setDtsUpmixSave _setDtsUpmixSave fV
;              s -> R20,R21
	.even
_setDtsUpmixSave::
	st -y,R20
	st -y,R21
	movw R20,R16
	.dbline -1
	.dbline 578
; }   
; #endif
; 
; /** saves upmix settings to eeprom */
; #ifdef DTS_UPMIX
; void setDtsUpmixSave(int s)
; {
	.dbline 579
;    if (dashboardEnabled)
	lds R2,_dashboardEnabled
	tst R2
	breq L79
X30:
	.dbline 580
;    {
	.dbline 581
;       if (s == 1)
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	brne L81
X31:
	.dbline 582
;          saveDtsUpmixSettingsToEE();
	xcall _saveDtsUpmixSettingsToEE
L81:
	.dbline 583
;    }
L79:
	.dbline -2
L78:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r s 20 I
	.dbend
	.dbfunc e getSW2 _getSW2 fc
	.even
_getSW2::
	.dbline -1
	.dbline 591
; }
; #endif
; 
; /**
;  * return the valure of dipswitch 2
;  */
; uint8 getSW2(void)
; {
	.dbline 592
;    return readSW2();
	xcall _readSW2
	.dbline -2
L83:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getDtsSelector _getDtsSelector fI
	.even
_getDtsSelector::
	.dbline -1
	.dbline 600
; }   
; 
; /**
;  * return the dts selector setting
;  */
; #ifdef DTS_UPMIX
; int getDtsSelector(void)
; {
	.dbline 601
;    return dtsSelector;
	lds R16,_dtsSelector
	clr R17
	.dbline -2
L84:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setDtsSelector _setDtsSelector fV
;          group -> R16,R17
	.even
_setDtsSelector::
	.dbline -1
	.dbline 610
; } 
; #endif
; 
; /**
;  * set the dts selector setting
;  */
; #ifdef DTS_UPMIX
; void setDtsSelector(int group)
; {
	.dbline 611
;    if (dashboardEnabled)
	lds R2,_dashboardEnabled
	tst R2
	breq L86
X32:
	.dbline 612
;    {
	.dbline 613
; 	  dtsSelector = group;
	sts _dtsSelector,R16
	.dbline 614
;    }
L86:
	.dbline -2
L85:
	.dbline 0 ; func end
	ret
	.dbsym r group 16 I
	.dbend
	.dbfunc e getDtsUpmixMenuState _getDtsUpmixMenuState fc
	.even
_getDtsUpmixMenuState::
	.dbline -1
	.dbline 623
; }
; #endif
; 
; /**
;  * return the menu state of (dashboard enabled + dts selector enabled) menu
;  */
; #ifdef DTS_UPMIX
; uint8 getDtsUpmixMenuState(void)
; {
	.dbline 624
;     if ((dtsUpmixMenuState == 1) || (dtsUpmixMenuState2 == 1))
	lds R24,_dtsUpmixMenuState
	cpi R24,1
	breq L91
X33:
	lds R24,_dtsUpmixMenuState2
	cpi R24,1
	brne L89
X34:
L91:
	.dbline 625
; 	   return OGP_MENU_HIDDEN;
	clr R16
	xjmp L88
L89:
	.dbline 627
; 	else  
; 	   return OGP_MENU_NORMAL;
	ldi R16,2
	.dbline -2
L88:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getDtsUpmixMenu2State _getDtsUpmixMenu2State fc
	.even
_getDtsUpmixMenu2State::
	.dbline -1
	.dbline 636
; }
; #endif
; 
; /**
;  * return the menu state of (dashboard disabled) menu
;  */
; #ifdef DTS_UPMIX
; uint8 getDtsUpmixMenu2State(void)
; {
	.dbline 637
;     if (dtsUpmixMenuState == 0)
	lds R2,_dtsUpmixMenuState
	tst R2
	brne L93
X35:
	.dbline 638
; 	   return OGP_MENU_HIDDEN;
	clr R16
	xjmp L92
L93:
	.dbline 640
; 	else 
; 	   return OGP_MENU_READONLY;
	ldi R16,1
	.dbline -2
L92:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getDtsUpmixMenu3State _getDtsUpmixMenu3State fc
	.even
_getDtsUpmixMenu3State::
	.dbline -1
	.dbline 649
; }
; #endif
; 
; /**
;  * return the menu state of (dashboard enabled + dts selector disabled) menu
;  */
; #ifdef DTS_UPMIX
; uint8 getDtsUpmixMenu3State(void)
; {
	.dbline 650
;     if ((dtsUpmixMenuState == 1) || (dtsUpmixMenuState2 == 0))
	lds R24,_dtsUpmixMenuState
	cpi R24,1
	breq L98
X36:
	lds R2,_dtsUpmixMenuState2
	tst R2
	brne L96
X37:
L98:
	.dbline 651
; 	   return OGP_MENU_HIDDEN;
	clr R16
	xjmp L95
L96:
	.dbline 653
; 	else  
; 	   return OGP_MENU_NORMAL;
	ldi R16,2
	.dbline -2
L95:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getAudioRoutingMenuState _getAudioRoutingMenuState fc
	.even
_getAudioRoutingMenuState::
	.dbline -1
	.dbline 661
; }
; #endif
; 
; /**
;  * return the menu state of (dashboard enabled) menu
;  */
; uint8 getAudioRoutingMenuState(void)
; {
	.dbline 662
;     if (audioRoutingMenuState == 1)
	lds R24,_audioRoutingMenuState
	cpi R24,1
	brne L100
X38:
	.dbline 663
; 	   return OGP_MENU_HIDDEN;
	clr R16
	xjmp L99
L100:
	.dbline 665
; 	else 
; 	   return OGP_MENU_NORMAL;
	ldi R16,2
	.dbline -2
L99:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getAudioRoutingMenu2State _getAudioRoutingMenu2State fc
	.even
_getAudioRoutingMenu2State::
	.dbline -1
	.dbline 672
; }
; 
; /**
;  * return the menu state of (dashboard disabled) menu
;  */
; uint8 getAudioRoutingMenu2State(void)
; {
	.dbline 673
;     if (audioRoutingMenuState == 0)
	lds R2,_audioRoutingMenuState
	tst R2
	brne L103
X39:
	.dbline 674
; 	   return OGP_MENU_HIDDEN;
	clr R16
	xjmp L102
L103:
	.dbline 676
; 	else 
; 	   return OGP_MENU_READONLY;
	ldi R16,1
	.dbline -2
L102:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e initDtsBoard _initDtsBoard fV
	.even
_initDtsBoard::
	sbiw R28,2
	.dbline -1
	.dbline 684
; }
; 
; /**
;  * give dts board necessary time to boot up
;  * and initialize the settings of the dts board
;  */
; void initDtsBoard(void)
; {
	.dbline 686
; 
;    wait(60000);
	ldi R16,60000
	ldi R17,234
	xcall _wait
	.dbline 687
;    wait(60000);
	ldi R16,60000
	ldi R17,234
	xcall _wait
	.dbline 688
;    wait(60000);
	ldi R16,60000
	ldi R17,234
	xcall _wait
	.dbline 689
;    wait(60000);
	ldi R16,60000
	ldi R17,234
	xcall _wait
	.dbline 690
;    wait(60000);
	ldi R16,60000
	ldi R17,234
	xcall _wait
	.dbline 691
;    wait(60000);
	ldi R16,60000
	ldi R17,234
	xcall _wait
	.dbline 692
;    wait(60000);
	ldi R16,60000
	ldi R17,234
	xcall _wait
	.dbline 693
;    wait(60000);
	ldi R16,60000
	ldi R17,234
	xcall _wait
	.dbline 694
;    wait(60000);
	ldi R16,60000
	ldi R17,234
	xcall _wait
	.dbline 695
;    wait(60000);
	ldi R16,60000
	ldi R17,234
	xcall _wait
	.dbline 696
;    wait(60000);
	ldi R16,60000
	ldi R17,234
	xcall _wait
	.dbline 697
;    wait(60000);
	ldi R16,60000
	ldi R17,234
	xcall _wait
	.dbline 700
; 
; #ifdef DTS_UPMIX   
;    Set_OutputMode (0x01, dtsUmOutMode);
	lds R2,_dtsUmOutMode
	clr R3
	clr R4
	clr R5
	std y+0,R4
	std y+1,R5
	movw R18,R2
	ldi R16,1
	xcall _Set_OutputMode
	.dbline 702
; 
;    wait(60000);
	ldi R16,60000
	ldi R17,234
	xcall _wait
	.dbline 704
; 
;    Set_LfeMode (0x01, dtsUmLfeFunc);
	lds R2,_dtsUmLfeFunc
	clr R3
	clr R4
	clr R5
	std y+0,R4
	std y+1,R5
	movw R18,R2
	ldi R16,1
	xcall _Set_LfeMode
	.dbline -2
L105:
	.dbline 0 ; func end
	adiw R28,2
	ret
	.dbend
; #endif
; 
; #ifdef DTS_MULTIMERGE
;    if (!Set_OutputMode (0x04, dtsMmOutMode))
;    {
;       wait(60000);
;       if (!Set_OutputMode (0x04, dtsMmOutMode))
;          dtsMmOutMode = 0;
;    }
;    wait(60000);
; 
;    if (!Set_MMR_UM_OutputLFECutoff (0x04, dtsMmUmLfeCut))
;       dtsMmUmLfeCut = 2;
; 	  
;    wait(60000);
;    
;    if (!Set_MMR_DM_OutputLFECutoff (0x04, dtsMmDmLfeCut))
;       dtsMmDmLfeCut = 2;   
; 
;    wait(60000);
; 
;    if (!Set_InputSource(0x04, dtsMmInSource))
;       dtsMmInSource = 0;
; #endif   
; }
; 
; /**
;  *  return the dts multimerge output mode
;  */
; #ifdef DTS_MULTIMERGE
; int getDtsMmOutMode(void)
; {
;    return dtsMmOutMode;
; }
; #endif
; 
; /** set the dts multimerge output mode */
; #ifdef DTS_MULTIMERGE
; void setDtsMmOutMode(int outmode)
; {
;    if (dashboardEnabled)
;    {
;       if (Set_OutputMode (0x04, outmode))
;          dtsMmOutMode = outmode;
;    }
; }   
; #endif
; 
; /**
;  * return the menu state of (dashboard enabled) menu
;  */
; #ifdef DTS_MULTIMERGE
; uint8 getDtsMmMenuState(void)
; {
;     if (dtsMmMenuState == 1) 
; 	   return OGP_MENU_HIDDEN;
; 	else  
; 	   return OGP_MENU_NORMAL;
; }
; #endif
; 
; /**
;  *  return the dts multimerge upmix lfe cut
;  */
; #ifdef DTS_MULTIMERGE
; int getDtsMmUmLfeCut(void)
; {
;    return dtsMmUmLfeCut;
; }
; #endif
; 
; /** set the dts multimerge upmix lfe cut */
; #ifdef DTS_MULTIMERGE
; void setDtsMmUmLfeCut(int lfecut)
; {
;    if (dashboardEnabled)
;    {
;       if (Set_MMR_UM_OutputLFECutoff(0x04,lfecut))
; 	     dtsMmUmLfeCut = lfecut;
;    }
; }   
; #endif
; 
; /**
;  *  return the dts multimerge downmix lfe cut
;  */
; #ifdef DTS_MULTIMERGE
; int getDtsMmDmLfeCut(void)
; {
;    return dtsMmDmLfeCut;
; }
; #endif
; 
; /** set the dts multimerge downmix lfe cut */
; #ifdef DTS_MULTIMERGE
; void setDtsMmDmLfeCut(int lfecut)
; {
;    if (dashboardEnabled)
;    {
;       if (Set_MMR_DM_OutputLFECutoff(0x04,lfecut))
;          dtsMmDmLfeCut = lfecut;
;    }
; }   
; #endif
; 
; /** saves multimerge settings to eeprom */
; #ifdef DTS_MULTIMERGE
; void setDtsMmSave(int s)
; {
;    if (dashboardEnabled)
;    {
;       if (s == 1)
;          saveDtsMmSettingsToEE();
;    }
; }
; #endif
; 
; /** return multimerge mode */
; #ifdef DTS_MULTIMERGE
; int getDtsMmMode(void)
; {
;    return dtsMmMode;
; }
; #endif
; 
; /** return multimerge latency */
; #ifdef DTS_MULTIMERGE
; int getDtsMmLatency(void)
; {
;    return dtsMmLatency;
; }
; #endif
; 
; /**
;  * return the menu state of (dashboard disabled) menu
;  */
; #ifdef DTS_MULTIMERGE
; uint8 getDtsMmMenu2State(void)
; {
;     if (dtsMmMenuState == 0)
; 	   return OGP_MENU_HIDDEN;
; 	else 
; 	   return OGP_MENU_READONLY;
; }
; #endif
; /**
;  * Set C/LFE Swap Status
;  */
; #ifdef AUDIO_SWAP
; void setSwapCLfe(int clfe)
; {
;    if (dashboardEnabled)
;    {
;       swapCLfe = clfe;
;    }
; }   
; #endif
; 
; /**
;  *  return the C/LFE swap status
;  */
; #ifdef AUDIO_SWAP
; int getSwapCLfe(void)
; {
;    return swapCLfe;
; }
; #endif
; 
; /** return dts multimerge input source */
; #ifdef DTS_MULTIMERGE
; int getDtsMmInSource(void)
; {
;    return dtsMmInSource;
; }
; #endif
; 
; /** set dts multimerge input mode */
; #ifdef DTS_MULTIMERGE
; void setDtsMmInSource(int insource)
; {
;    if (dashboardEnabled)
;    {
;       if (Set_InputSource(0x04, insource))
;          dtsMmInSource = insource;
;    }
; }
; #endif
