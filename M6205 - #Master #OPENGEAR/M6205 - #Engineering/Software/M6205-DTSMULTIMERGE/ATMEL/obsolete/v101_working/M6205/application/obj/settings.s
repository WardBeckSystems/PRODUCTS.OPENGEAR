	.module settings.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\M62053Gmm\ATMEL\M6205\application\settings.c
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gmm\ATMEL\M6205\application\settings.c
_dashboardEnabled:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gmm\ATMEL\M6205\application\settings.c
	.dbsym s dashboardEnabled _dashboardEnabled c
_dipsEnabled:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gmm\ATMEL\M6205\application\settings.c
	.dbsym s dipsEnabled _dipsEnabled c
_settingsInit:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gmm\ATMEL\M6205\application\settings.c
	.dbsym s settingsInit _settingsInit c
_dipSwitch:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gmm\ATMEL\M6205\application\settings.c
	.dbsym s dipSwitch _dipSwitch c
_dipSwitch2:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gmm\ATMEL\M6205\application\settings.c
	.dbsym s dipSwitch2 _dipSwitch2 c
_audioGroups:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gmm\ATMEL\M6205\application\settings.c
	.dbsym s audioGroups _audioGroups c
_dolbySelector:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gmm\ATMEL\M6205\application\settings.c
	.dbsym s dolbySelector _dolbySelector c
_dialnormSetting:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gmm\ATMEL\M6205\application\settings.c
	.dbsym s dialnormSetting _dialnormSetting c
_audioRoutingMenuState:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gmm\ATMEL\M6205\application\settings.c
	.dbsym s audioRoutingMenuState _audioRoutingMenuState c
_dtsMmOutMode:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gmm\ATMEL\M6205\application\settings.c
	.dbsym s dtsMmOutMode _dtsMmOutMode c
_dtsMmUmLfeCut:
	.blkb 1
	.area idata
	.byte 2
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gmm\ATMEL\M6205\application\settings.c
	.dbsym s dtsMmUmLfeCut _dtsMmUmLfeCut c
_dtsMmDmLfeCut:
	.blkb 1
	.area idata
	.byte 2
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gmm\ATMEL\M6205\application\settings.c
	.dbsym s dtsMmDmLfeCut _dtsMmDmLfeCut c
_dtsMmMode:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gmm\ATMEL\M6205\application\settings.c
	.dbsym s dtsMmMode _dtsMmMode c
_dtsMmLatency:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gmm\ATMEL\M6205\application\settings.c
	.dbsym s dtsMmLatency _dtsMmLatency c
_dtsMmInSource:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gmm\ATMEL\M6205\application\settings.c
	.dbsym s dtsMmInSource _dtsMmInSource c
_dtsMmMenuState:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053Gmm\ATMEL\M6205\application\settings.c
	.dbsym s dtsMmMenuState _dtsMmMenuState c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\M62053Gmm\ATMEL\M6205\application\settings.c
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
	.dbfunc s readMmOutMode _readMmOutMode fc
;           dips -> R16
	.even
_readMmOutMode:
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 122
; }
; 
; /**
;  *  read the DTS Multimerge Output Mode from the dip switch on bit[2]
;  */
; #ifdef DTS_MULTIMERGE
; static uint8 readMmOutMode(uint8 dips)
; {
	.dbline 123
;    return ((dips & BIT2) != 0 ? TRUE : FALSE);
	sbrs R16,2
	rjmp L9
X2:
	ldi R20,1
	ldi R21,0
	xjmp L10
L9:
	clr R20
	clr R21
L10:
	mov R16,R20
	.dbline -2
L8:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r dips 16 c
	.dbend
	.dbfunc s readMmUmLfeCut _readMmUmLfeCut fc
;       selector -> R20
;           dips -> R16
	.even
_readMmUmLfeCut:
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 132
; }
; #endif
; 
; /**
;  *  read the DTS Multimerge Upmix LFE Cutoff from the dip switch on bit[3:5]
;  */
; #ifdef DTS_MULTIMERGE
; static uint8 readMmUmLfeCut(uint8 dips)
; {
	.dbline 133
;    uint8 selector = 0;
	clr R20
	.dbline 134
;    if ((dips & BIT5) != 0)
	sbrs R16,5
	rjmp L12
X3:
	.dbline 135
;       selector += 1;
	inc R20
L12:
	.dbline 136
;    if ((dips & BIT4) != 0)
	sbrs R16,4
	rjmp L14
X4:
	.dbline 137
;       selector += 2;
	subi R20,254    ; addi 2
L14:
	.dbline 138
;    if ((dips & BIT3) != 0)
	sbrs R16,3
	rjmp L16
X5:
	.dbline 139
;       selector += 4;
	subi R20,252    ; addi 4
L16:
	.dbline 141
;    
;    if (selector > 5)
	ldi R24,5
	cp R24,R20
	brsh L18
X6:
	.dbline 142
;       selector = 5;
	ldi R20,5
L18:
	.dbline 144
; 	  	  
;    return selector;
	mov R16,R20
	.dbline -2
L11:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r selector 20 c
	.dbsym r dips 16 c
	.dbend
	.dbfunc s readMmDmLfeCut _readMmDmLfeCut fc
;       selector -> R20
;           dips -> R16
	.even
_readMmDmLfeCut:
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 153
; }
; #endif
; 
; /**
;  *  read the DTS Multimerge Downmix LFE Cutoff from the dip switch 2 on bit[0:2]
;  */
; #ifdef DTS_MULTIMERGE
; static uint8 readMmDmLfeCut(uint8 dips)
; {
	.dbline 154
;    uint8 selector = 0;
	clr R20
	.dbline 155
;    if ((dips & BIT5) != 0)
	sbrs R16,5
	rjmp L21
X7:
	.dbline 156
;       selector += 1;
	inc R20
L21:
	.dbline 157
;    if ((dips & BIT6) != 0)
	sbrs R16,6
	rjmp L23
X8:
	.dbline 158
;       selector += 2;
	subi R20,254    ; addi 2
L23:
	.dbline 159
;    if ((dips & BIT7) != 0)
	sbrs R16,7
	rjmp L25
X9:
	.dbline 160
;       selector += 4;
	subi R20,252    ; addi 4
L25:
	.dbline 162
;    
;    if (selector > 5)
	ldi R24,5
	cp R24,R20
	brsh L27
X10:
	.dbline 163
;       selector = 5;
	ldi R20,5
L27:
	.dbline 165
; 	  	  
;    return selector;
	mov R16,R20
	.dbline -2
L20:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r selector 20 c
	.dbsym r dips 16 c
	.dbend
	.dbfunc s readMmInSource _readMmInSource fc
;           dips -> R16
	.even
_readMmInSource:
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 174
; }
; #endif
; 
; /**
;  *  read the DTS Multimerge Input Source from the dip switch 2 on bit[4]
;  */
; #ifdef DTS_MULTIMERGE
; static uint8 readMmInSource(uint8 dips)
; {
	.dbline 175
;    return ((dips & BIT4) != 0 ? TRUE : FALSE);
	sbrs R16,4
	rjmp L30
X11:
	ldi R20,1
	ldi R21,0
	xjmp L31
L30:
	clr R20
	clr R21
L31:
	mov R16,R20
	.dbline -2
L29:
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
	.dbline 230
; }
; #endif
; 
; /**
;  *  read the DTS Upmix Output Mode from the dip switch on bits[2:4]
;  */
; #ifdef DTS_UPMIX
; static uint8 readUpmixOutMode(uint8 dips)
; {
;    uint8 selector = 0;
;    if ((dips & BIT4) != 0)
;       selector += 1;
;    if ((dips & BIT3) != 0)
;       selector += 2;
;    if ((dips & BIT2) != 0)
;       selector += 4;
; 	  
;    return selector;
; }
; #endif
; 
; /**
;  *  read the DTS Upmix LFE setting from the dip switch on bit 5
;  */
; #ifdef DTS_UPMIX
; static uint8 readUpmixLfe(uint8 dips)
; {
;    return ((dips & BIT5) != 0 ? TRUE : FALSE);
; }
; #endif
; 
; /**
;  *  read the DTS Upmix Input AES stream from the dip switch 2 on bits[0:1]
;  */
; #ifdef DTS_UPMIX
; static uint8 readDtsSelector(uint8 dips)
; {
;    uint8 selector = 0;
;    if ((dips & BIT6) != 0)
;       selector += 1;
;    if ((dips & BIT7) != 0)
;       selector += 2;
;    
;    return selector;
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
	brne L33
X12:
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
	.dbline 240
; #ifdef DTS_UPMIX
;    	  dtsUmLfeFunc = eepromReadByte(DTS_UM_LFE_ADD) & 0x01;  //legal values 0-1
;    	  dtsUmOutMode = eepromReadByte(DTS_UM_OUT_ADD) & 0x07;  //legal values 0-7
;       dtsSelector = eepromReadByte(DTS_SELECT_ADD) & 0x03;   //legal values 0-3
; #endif
; #ifdef DTS_MULTIMERGE
;       dtsMmOutMode = eepromReadByte(DTS_MM_OUT_ADD) & 0x01;  //legal values 0-1
	ldi R16,19
	ldi R17,0
	xcall _eepromReadByte
	mov R20,R16
	mov R24,R20
	andi R24,1
	sts _dtsMmOutMode,R24
	.dbline 241
;       dtsMmUmLfeCut = eepromReadByte(DTS_MM_UM_LFE_ADD) & 0x07;
	ldi R16,20
	ldi R17,0
	xcall _eepromReadByte
	mov R20,R16
	mov R24,R20
	andi R24,7
	sts _dtsMmUmLfeCut,R24
	.dbline 242
; 	  if (dtsMmUmLfeCut > 5)
	ldi R24,5
	lds R2,_dtsMmUmLfeCut
	cp R24,R2
	brsh L35
X13:
	.dbline 243
; 	     dtsMmUmLfeCut = 5;							  	     //legal values 0-5
	sts _dtsMmUmLfeCut,R24
L35:
	.dbline 244
;       dtsMmDmLfeCut = eepromReadByte(DTS_MM_DM_LFE_ADD) & 0x07;
	ldi R16,21
	ldi R17,0
	xcall _eepromReadByte
	mov R20,R16
	mov R24,R20
	andi R24,7
	sts _dtsMmDmLfeCut,R24
	.dbline 245
; 	  if (dtsMmDmLfeCut > 5)
	ldi R24,5
	lds R2,_dtsMmDmLfeCut
	cp R24,R2
	brsh L37
X14:
	.dbline 246
; 	     dtsMmDmLfeCut = 5;							  	     //legal values 0-5
	sts _dtsMmDmLfeCut,R24
L37:
	.dbline 247
; 	  dtsMmInSource = eepromReadByte(DTS_MM_IN_SRC_ADD) & 0x01; //legal values 0-1
	ldi R16,22
	ldi R17,0
	xcall _eepromReadByte
	mov R20,R16
	mov R24,R20
	andi R24,1
	sts _dtsMmInSource,R24
	.dbline 250
; #endif
; //	  cprintf("restored settings\n");
;    }
L33:
	.dbline -2
L32:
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
L39:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc s saveDtsMmSettingsToEE _saveDtsMmSettingsToEE fV
	.even
_saveDtsMmSettingsToEE:
	.dbline -1
	.dbline 283
; //   cprintf("audio routing settings saved\n");
; }
; 
; /**
;  *  write the dts upmix settings to EEProm
;  */
; #ifdef DTS_UPMIX
; static void saveDtsUpmixSettingsToEE(void)
; {
;    eepromWriteByte(SYNC_WORD_ADD, 0xAA);
;    eepromWriteByte(DTS_UM_LFE_ADD, dtsUmLfeFunc);
;    eepromWriteByte(DTS_UM_OUT_ADD, dtsUmOutMode);
;    eepromWriteByte(DTS_SELECT_ADD, dtsSelector);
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
	.dbline 284
;    eepromWriteByte(SYNC_WORD_ADD, 0xAA);
	ldi R18,170
	ldi R16,10
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 285
;    eepromWriteByte(DTS_MM_OUT_ADD, dtsMmOutMode);
	lds R18,_dtsMmOutMode
	ldi R16,19
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 286
;    eepromWriteByte(DTS_MM_UM_LFE_ADD, dtsMmUmLfeCut);
	lds R18,_dtsMmUmLfeCut
	ldi R16,20
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 287
;    eepromWriteByte(DTS_MM_DM_LFE_ADD, dtsMmDmLfeCut);
	lds R18,_dtsMmDmLfeCut
	ldi R16,21
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 288
;    eepromWriteByte(DTS_MM_IN_SRC_ADD, dtsMmInSource);
	lds R18,_dtsMmInSource
	ldi R16,22
	ldi R17,0
	xcall _eepromWriteByte
	.dbline -2
L40:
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
	rjmp L42
X15:
	ldi R20,1
	ldi R21,0
	xjmp L43
L42:
	clr R20
	clr R21
L43:
	sts _dashboardEnabled,R20
	.dbline 306
;    dipsEnabled      = ((dipSwitch & BIT6) == 0 ? TRUE : FALSE);
	lds R2,_dipSwitch
	sbrc R2,6
	rjmp L44
X16:
	ldi R20,1
	ldi R21,0
	xjmp L45
L44:
	clr R20
	clr R21
L45:
	sts _dipsEnabled,R20
	.dbline 308
;    
;    if (dashboardEnabled)
	lds R2,_dashboardEnabled
	tst R2
	breq L46
X17:
	.dbline 309
;    {
	.dbline 314
; #ifdef DTS_UPMIX
;       dtsUpmixMenuState = 0;
; #endif   
; #ifdef DTS_MULTIMERGE
; 	  dtsMmMenuState = 0;
	clr R2
	sts _dtsMmMenuState,R2
	.dbline 316
; #endif   
;       audioRoutingMenuState = 0;
	sts _audioRoutingMenuState,R2
	.dbline 317
;    }
	xjmp L47
L46:
	.dbline 319
;    else 
;    {
	.dbline 324
; #ifdef DTS_UPMIX
;       dtsUpmixMenuState = 1;
; #endif   
; #ifdef DTS_MULTIMERGE
; 	  dtsMmMenuState = 1;
	ldi R24,1
	sts _dtsMmMenuState,R24
	.dbline 326
; #endif   
; 	  audioRoutingMenuState = 1;	  
	sts _audioRoutingMenuState,R24
	.dbline 327
;    }
L47:
	.dbline 329
; 
;    if (dipsEnabled)
	lds R2,_dipsEnabled
	tst R2
	breq L48
X18:
	.dbline 330
;    {
	.dbline 331
;       audioGroups     = readAudioGroups(dipSwitch);
	lds R16,_dipSwitch
	xcall _readAudioGroups
	mov R10,R16
	sts _audioGroups,R10
	.dbline 338
; #ifdef DTS_UPMIX
; 	  dtsUmOutMode	  = readUpmixOutMode(dipSwitch);
; 	  dtsUmLfeFunc	  = readUpmixLfe(dipSwitch); 
; 	  dtsSelector     = readDtsSelector(dipSwitch2);
; #endif	  
; #ifdef DTS_MULTIMERGE
;       dtsMmOutMode    = readMmOutMode(dipSwitch);
	lds R16,_dipSwitch
	xcall _readMmOutMode
	mov R10,R16
	sts _dtsMmOutMode,R10
	.dbline 339
; 	  dtsMmUmLfeCut   = readMmUmLfeCut(dipSwitch);
	lds R16,_dipSwitch
	xcall _readMmUmLfeCut
	mov R10,R16
	sts _dtsMmUmLfeCut,R10
	.dbline 340
; 	  dtsMmDmLfeCut   = readMmDmLfeCut(dipSwitch2);
	lds R16,_dipSwitch2
	xcall _readMmDmLfeCut
	mov R10,R16
	sts _dtsMmDmLfeCut,R10
	.dbline 341
; 	  dtsMmInSource	  = readMmInSource(dipSwitch2);
	lds R16,_dipSwitch2
	xcall _readMmInSource
	mov R10,R16
	sts _dtsMmInSource,R10
	.dbline 343
; #endif	  
;    }
	xjmp L49
L48:
	.dbline 345
;    else
;    {
	.dbline 346
;       loadSettingsFromEE(); 
	xcall _loadSettingsFromEE
	.dbline 347
;    }
L49:
	.dbline 349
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
	brne X30
	xjmp L51
X30:
X19:
	lds R2,_dashboardEnabled
	tst R2
	breq X31
	xjmp L51
X31:
X20:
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
	breq L53
X21:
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
L53:
	.dbline 408
; 
; #ifdef DTS_UPMIX
;       newval = readUpmixOutMode(dipSwitch);
;       if (newval != dtsUmOutMode)
;       {
;          if (Set_OutputMode (0x01, newval))
;  	     {
; 		    dtsUmOutMode = newval;
;             reportParamValue(OID_DTS_UM_OUT_MODE);
; //            cprintf("DTS Upmix Output Mode = %02x\n", dtsUmOutMode);
; 		 }	
;       }
; #endif
; 
; #ifdef DTS_UPMIX
;       newval = readUpmixLfe(dipSwitch);
;       if (newval != dtsUmLfeFunc)
;       {
;          if (Set_LfeMode (0x01, newval))
;  	     {
; 		    dtsUmLfeFunc = newval;
;             reportParamValue(OID_DTS_UM_LFE);
; //            cprintf("DTS Upmix LFE = %02x\n", dtsUmLfeFunc);
; 		 }	
;       }
; #endif
; 
; #ifdef DTS_UPMIX
; 	  newval = readDtsSelector(dipSwitch2);
;       if (newval != dtsSelector)
;       {
; 	     dtsSelector = newval;
;          reportParamValue(OID_DTS_UM_AUDIO_SOURCE);
;       }
; #endif
; 
; #ifdef DTS_MULTIMERGE
;       newval = readMmOutMode(dipSwitch);
	lds R16,_dipSwitch
	xcall _readMmOutMode
	mov R12,R16
	mov R10,R12
	.dbline 409
; 	  if (newval != dtsMmOutMode)
	lds R2,_dtsMmOutMode
	cp R16,R2
	breq L55
X22:
	.dbline 410
; 	  {
	.dbline 411
;          if (Set_OutputMode (0x04, newval))
	mov R2,R10
	clr R3
	clr R4
	clr R5
	std y+0,R4
	std y+1,R5
	movw R18,R2
	ldi R16,4
	xcall _Set_OutputMode
	movw R12,R16
	cpi R16,0
	cpc R16,R17
	breq L57
X23:
	.dbline 412
; 	     {
	.dbline 413
; 		    dtsMmOutMode = newval;
	sts _dtsMmOutMode,R10
	.dbline 414
; 		    reportParamValue(OID_DTS_MM_OUT_MODE);
	ldi R16,3889
	ldi R17,15
	xcall _reportParamValue
	.dbline 415
; 	     }		
L57:
	.dbline 416
; 	  }
L55:
	.dbline 420
; #endif
; 
; #ifdef DTS_MULTIMERGE
;       newval = readMmUmLfeCut(dipSwitch);
	lds R16,_dipSwitch
	xcall _readMmUmLfeCut
	mov R12,R16
	mov R10,R12
	.dbline 421
; 	  if (newval != dtsMmUmLfeCut)
	lds R2,_dtsMmUmLfeCut
	cp R16,R2
	breq L59
X24:
	.dbline 422
; 	  {
	.dbline 423
;          if (Set_MMR_UM_OutputLFECutoff(0x04,newval))
	mov R2,R10
	clr R3
	clr R4
	clr R5
	std y+0,R4
	std y+1,R5
	movw R18,R2
	ldi R16,4
	xcall _Set_MMR_UM_OutputLFECutoff
	movw R12,R16
	cpi R16,0
	cpc R16,R17
	breq L61
X25:
	.dbline 424
; 	     {
	.dbline 425
; 		    dtsMmUmLfeCut = newval;
	sts _dtsMmUmLfeCut,R10
	.dbline 426
; 		    reportParamValue(OID_DTS_MM_UM_LFE_CUT);
	ldi R16,3890
	ldi R17,15
	xcall _reportParamValue
	.dbline 427
; 		 }	
L61:
	.dbline 428
; 	  }
L59:
	.dbline 432
; #endif
; 
; #ifdef DTS_MULTIMERGE
;       newval = readMmDmLfeCut(dipSwitch2);
	lds R16,_dipSwitch2
	xcall _readMmDmLfeCut
	mov R12,R16
	mov R10,R12
	.dbline 433
; 	  if (newval != dtsMmDmLfeCut)
	lds R2,_dtsMmDmLfeCut
	cp R16,R2
	breq L63
X26:
	.dbline 434
; 	  {
	.dbline 435
;          if (Set_MMR_DM_OutputLFECutoff(0x04,newval))
	mov R2,R10
	clr R3
	clr R4
	clr R5
	std y+0,R4
	std y+1,R5
	movw R18,R2
	ldi R16,4
	xcall _Set_MMR_DM_OutputLFECutoff
	movw R12,R16
	cpi R16,0
	cpc R16,R17
	breq L65
X27:
	.dbline 436
; 	     {
	.dbline 437
; 		    dtsMmDmLfeCut = newval;
	sts _dtsMmDmLfeCut,R10
	.dbline 438
; 		    reportParamValue(OID_DTS_MM_DM_LFE_CUT);
	ldi R16,3891
	ldi R17,15
	xcall _reportParamValue
	.dbline 439
; 		 }
L65:
	.dbline 440
; 	  }
L63:
	.dbline 444
; #endif 
; 
; #ifdef DTS_MULTIMERGE
; 	  newval = readMmInSource(dipSwitch2);
	lds R16,_dipSwitch2
	xcall _readMmInSource
	mov R12,R16
	mov R10,R12
	.dbline 445
; 	  if (newval != dtsMmInSource)
	lds R2,_dtsMmInSource
	cp R16,R2
	breq L67
X28:
	.dbline 446
; 	  {
	.dbline 447
;          if (Set_InputSource(0x04, newval))
	mov R2,R10
	clr R3
	clr R4
	clr R5
	std y+0,R4
	std y+1,R5
	movw R18,R2
	ldi R16,4
	xcall _Set_InputSource
	movw R12,R16
	cpi R16,0
	cpc R16,R17
	breq L69
X29:
	.dbline 448
; 	     {   
	.dbline 449
; 			dtsMmInSource = newval;
	sts _dtsMmInSource,R10
	.dbline 450
; 		    reportParamValue(OID_DTS_MM_IN_SOURCE);
	ldi R16,3895
	ldi R17,15
	xcall _reportParamValue
	.dbline 451
; 	     }
L69:
	.dbline 452
;       }		 
L67:
	.dbline 454
; #endif
;    }
L51:
	.dbline -2
L50:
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
L71:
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
L72:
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
L73:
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
L74:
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
	breq L76
X32:
	.dbline 501
;    {
	.dbline 502
;       audioGroups = group;
	sts _audioGroups,R16
	.dbline 503
;    }
L76:
	.dbline -2
L75:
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
L78:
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
L79:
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
	breq L81
X33:
	.dbline 525
;    {
	.dbline 526
;       if (s == 1)
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	brne L83
X34:
	.dbline 527
;          saveRoutSettingsToEE();
	xcall _saveRoutSettingsToEE
L83:
	.dbline 528
;    }
L81:
	.dbline -2
L80:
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
; 
; /**
;  *  return the dts lfe mode
;  */
; #ifdef DTS_UPMIX
; int getDtsUmLfeFunc(void)
; {
;    return dtsUmLfeFunc;
; }
; #endif
; 
; /** set the dts lfe mode */
; #ifdef DTS_UPMIX
; void setDtsUmLfeFunc(int lfefunc)
; {
;    if (dashboardEnabled)
;    {
;       if (Set_LfeMode (0x01, lfefunc))
; 	     dtsUmLfeFunc = lfefunc;
;    }
; }
; #endif
; 
; /**
;  *  return the dts upmix output mode
;  */
; #ifdef DTS_UPMIX
; int getDtsUmOutMode(void)
; {
;    return dtsUmOutMode;
; }
; #endif
; 
; /** set the dts upmix output mode */
; #ifdef DTS_UPMIX
; void setDtsUmOutMode(int outmode)
; {
;    if (dashboardEnabled)
;    {
;       if (Set_OutputMode (0x01, outmode))
;          dtsUmOutMode = outmode;
;    }
; }   
; #endif
; 
; /** saves upmix settings to eeprom */
; #ifdef DTS_UPMIX
; void setDtsUpmixSave(int s)
; {
;    if (dashboardEnabled)
;    {
;       if (s == 1)
;          saveDtsUpmixSettingsToEE();
;    }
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
L85:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getAudioRoutingMenuState _getAudioRoutingMenuState fc
	.even
_getAudioRoutingMenuState::
	.dbline -1
	.dbline 661
; }   
; 
; /**
;  * return the dts selector setting
;  */
; #ifdef DTS_UPMIX
; int getDtsSelector(void)
; {
;    return dtsSelector;
; } 
; #endif
; 
; /**
;  * set the dts selector setting
;  */
; #ifdef DTS_UPMIX
; void setDtsSelector(int group)
; {
;    if (dashboardEnabled)
;    {
; 	  dtsSelector = group;
;    }
; }
; #endif
; 
; /**
;  * return the menu state of (dashboard enabled + dts selector enabled) menu
;  */
; #ifdef DTS_UPMIX
; uint8 getDtsUpmixMenuState(void)
; {
;     if ((dtsUpmixMenuState == 1) || (dtsUpmixMenuState2 == 1))
; 	   return OGP_MENU_HIDDEN;
; 	else  
; 	   return OGP_MENU_NORMAL;
; }
; #endif
; 
; /**
;  * return the menu state of (dashboard disabled) menu
;  */
; #ifdef DTS_UPMIX
; uint8 getDtsUpmixMenu2State(void)
; {
;     if (dtsUpmixMenuState == 0)
; 	   return OGP_MENU_HIDDEN;
; 	else 
; 	   return OGP_MENU_READONLY;
; }
; #endif
; 
; /**
;  * return the menu state of (dashboard enabled + dts selector disabled) menu
;  */
; #ifdef DTS_UPMIX
; uint8 getDtsUpmixMenu3State(void)
; {
;     if ((dtsUpmixMenuState == 1) || (dtsUpmixMenuState2 == 0))
; 	   return OGP_MENU_HIDDEN;
; 	else  
; 	   return OGP_MENU_NORMAL;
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
	brne L87
X35:
	.dbline 663
; 	   return OGP_MENU_HIDDEN;
	clr R16
	xjmp L86
L87:
	.dbline 665
; 	else 
; 	   return OGP_MENU_NORMAL;
	ldi R16,2
	.dbline -2
L86:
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
	brne L90
X36:
	.dbline 674
; 	   return OGP_MENU_HIDDEN;
	clr R16
	xjmp L89
L90:
	.dbline 676
; 	else 
; 	   return OGP_MENU_READONLY;
	ldi R16,1
	.dbline -2
L89:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e initDtsBoard _initDtsBoard fV
	.even
_initDtsBoard::
	st -y,R10
	st -y,R11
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
	.dbline 708
; 
; #ifdef DTS_UPMIX   
;    Set_OutputMode (0x01, dtsUmOutMode);
; 
;    wait(60000);
; 
;    Set_LfeMode (0x01, dtsUmLfeFunc);
; #endif
; 
; #ifdef DTS_MULTIMERGE
;    if (!Set_OutputMode (0x04, dtsMmOutMode))
	lds R2,_dtsMmOutMode
	clr R3
	clr R4
	clr R5
	std y+0,R4
	std y+1,R5
	movw R18,R2
	ldi R16,4
	xcall _Set_OutputMode
	cpi R16,0
	cpc R16,R17
	brne L93
X37:
	.dbline 709
;    {
	.dbline 710
;       wait(60000);
	ldi R16,60000
	ldi R17,234
	xcall _wait
	.dbline 711
;       if (!Set_OutputMode (0x04, dtsMmOutMode))
	lds R2,_dtsMmOutMode
	clr R3
	clr R4
	clr R5
	std y+0,R4
	std y+1,R5
	movw R18,R2
	ldi R16,4
	xcall _Set_OutputMode
	cpi R16,0
	cpc R16,R17
	brne L95
X38:
	.dbline 712
;          dtsMmOutMode = 0;
	clr R2
	sts _dtsMmOutMode,R2
L95:
	.dbline 713
;    }
L93:
	.dbline 714
;    wait(60000);
	ldi R16,60000
	ldi R17,234
	xcall _wait
	.dbline 716
; 
;    if (!Set_MMR_UM_OutputLFECutoff (0x04, dtsMmUmLfeCut))
	lds R2,_dtsMmUmLfeCut
	clr R3
	clr R4
	clr R5
	std y+0,R4
	std y+1,R5
	movw R18,R2
	ldi R16,4
	xcall _Set_MMR_UM_OutputLFECutoff
	movw R10,R16
	cpi R16,0
	cpc R16,R17
	brne L97
X39:
	.dbline 717
;       dtsMmUmLfeCut = 2;
	ldi R24,2
	sts _dtsMmUmLfeCut,R24
L97:
	.dbline 719
; 	  
;    wait(60000);
	ldi R16,60000
	ldi R17,234
	xcall _wait
	.dbline 721
;    
;    if (!Set_MMR_DM_OutputLFECutoff (0x04, dtsMmDmLfeCut))
	lds R2,_dtsMmDmLfeCut
	clr R3
	clr R4
	clr R5
	std y+0,R4
	std y+1,R5
	movw R18,R2
	ldi R16,4
	xcall _Set_MMR_DM_OutputLFECutoff
	movw R10,R16
	cpi R16,0
	cpc R16,R17
	brne L99
X40:
	.dbline 722
;       dtsMmDmLfeCut = 2;   
	ldi R24,2
	sts _dtsMmDmLfeCut,R24
L99:
	.dbline 724
; 
;    wait(60000);
	ldi R16,60000
	ldi R17,234
	xcall _wait
	.dbline 726
; 
;    if (!Set_InputSource(0x04, dtsMmInSource))
	lds R2,_dtsMmInSource
	clr R3
	clr R4
	clr R5
	std y+0,R4
	std y+1,R5
	movw R18,R2
	ldi R16,4
	xcall _Set_InputSource
	movw R10,R16
	cpi R16,0
	cpc R16,R17
	brne L101
X41:
	.dbline 727
;       dtsMmInSource = 0;
	clr R2
	sts _dtsMmInSource,R2
L101:
	.dbline -2
L92:
	.dbline 0 ; func end
	adiw R28,2
	ld R11,y+
	ld R10,y+
	ret
	.dbend
	.dbfunc e getDtsMmOutMode _getDtsMmOutMode fI
	.even
_getDtsMmOutMode::
	.dbline -1
	.dbline 736
; #endif   
; }
; 
; /**
;  *  return the dts multimerge output mode
;  */
; #ifdef DTS_MULTIMERGE
; int getDtsMmOutMode(void)
; {
	.dbline 737
;    return dtsMmOutMode;
	lds R16,_dtsMmOutMode
	clr R17
	.dbline -2
L103:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setDtsMmOutMode _setDtsMmOutMode fV
;        outmode -> R10,R11
	.even
_setDtsMmOutMode::
	st -y,R10
	st -y,R11
	movw R10,R16
	sbiw R28,2
	.dbline -1
	.dbline 744
; }
; #endif
; 
; /** set the dts multimerge output mode */
; #ifdef DTS_MULTIMERGE
; void setDtsMmOutMode(int outmode)
; {
	.dbline 745
;    if (dashboardEnabled)
	lds R2,_dashboardEnabled
	tst R2
	breq L105
X42:
	.dbline 746
;    {
	.dbline 747
;       if (Set_OutputMode (0x04, outmode))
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
	ldi R16,4
	xcall _Set_OutputMode
	cpi R16,0
	cpc R16,R17
	breq L107
X43:
	.dbline 748
;          dtsMmOutMode = outmode;
	sts _dtsMmOutMode,R10
L107:
	.dbline 749
;    }
L105:
	.dbline -2
L104:
	.dbline 0 ; func end
	adiw R28,2
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r outmode 10 I
	.dbend
	.dbfunc e getDtsMmMenuState _getDtsMmMenuState fc
	.even
_getDtsMmMenuState::
	.dbline -1
	.dbline 758
; }   
; #endif
; 
; /**
;  * return the menu state of (dashboard enabled) menu
;  */
; #ifdef DTS_MULTIMERGE
; uint8 getDtsMmMenuState(void)
; {
	.dbline 759
;     if (dtsMmMenuState == 1) 
	lds R24,_dtsMmMenuState
	cpi R24,1
	brne L110
X44:
	.dbline 760
; 	   return OGP_MENU_HIDDEN;
	clr R16
	xjmp L109
L110:
	.dbline 762
; 	else  
; 	   return OGP_MENU_NORMAL;
	ldi R16,2
	.dbline -2
L109:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getDtsMmUmLfeCut _getDtsMmUmLfeCut fI
	.even
_getDtsMmUmLfeCut::
	.dbline -1
	.dbline 771
; }
; #endif
; 
; /**
;  *  return the dts multimerge upmix lfe cut
;  */
; #ifdef DTS_MULTIMERGE
; int getDtsMmUmLfeCut(void)
; {
	.dbline 772
;    return dtsMmUmLfeCut;
	lds R16,_dtsMmUmLfeCut
	clr R17
	.dbline -2
L112:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setDtsMmUmLfeCut _setDtsMmUmLfeCut fV
;         lfecut -> R10,R11
	.even
_setDtsMmUmLfeCut::
	st -y,R10
	st -y,R11
	movw R10,R16
	sbiw R28,2
	.dbline -1
	.dbline 779
; }
; #endif
; 
; /** set the dts multimerge upmix lfe cut */
; #ifdef DTS_MULTIMERGE
; void setDtsMmUmLfeCut(int lfecut)
; {
	.dbline 780
;    if (dashboardEnabled)
	lds R2,_dashboardEnabled
	tst R2
	breq L114
X45:
	.dbline 781
;    {
	.dbline 782
;       if (Set_MMR_UM_OutputLFECutoff(0x04,lfecut))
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
	ldi R16,4
	xcall _Set_MMR_UM_OutputLFECutoff
	cpi R16,0
	cpc R16,R17
	breq L116
X46:
	.dbline 783
; 	     dtsMmUmLfeCut = lfecut;
	sts _dtsMmUmLfeCut,R10
L116:
	.dbline 784
;    }
L114:
	.dbline -2
L113:
	.dbline 0 ; func end
	adiw R28,2
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r lfecut 10 I
	.dbend
	.dbfunc e getDtsMmDmLfeCut _getDtsMmDmLfeCut fI
	.even
_getDtsMmDmLfeCut::
	.dbline -1
	.dbline 793
; }   
; #endif
; 
; /**
;  *  return the dts multimerge downmix lfe cut
;  */
; #ifdef DTS_MULTIMERGE
; int getDtsMmDmLfeCut(void)
; {
	.dbline 794
;    return dtsMmDmLfeCut;
	lds R16,_dtsMmDmLfeCut
	clr R17
	.dbline -2
L118:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setDtsMmDmLfeCut _setDtsMmDmLfeCut fV
;         lfecut -> R10,R11
	.even
_setDtsMmDmLfeCut::
	st -y,R10
	st -y,R11
	movw R10,R16
	sbiw R28,2
	.dbline -1
	.dbline 801
; }
; #endif
; 
; /** set the dts multimerge downmix lfe cut */
; #ifdef DTS_MULTIMERGE
; void setDtsMmDmLfeCut(int lfecut)
; {
	.dbline 802
;    if (dashboardEnabled)
	lds R2,_dashboardEnabled
	tst R2
	breq L120
X47:
	.dbline 803
;    {
	.dbline 804
;       if (Set_MMR_DM_OutputLFECutoff(0x04,lfecut))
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
	ldi R16,4
	xcall _Set_MMR_DM_OutputLFECutoff
	cpi R16,0
	cpc R16,R17
	breq L122
X48:
	.dbline 805
;          dtsMmDmLfeCut = lfecut;
	sts _dtsMmDmLfeCut,R10
L122:
	.dbline 806
;    }
L120:
	.dbline -2
L119:
	.dbline 0 ; func end
	adiw R28,2
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r lfecut 10 I
	.dbend
	.dbfunc e setDtsMmSave _setDtsMmSave fV
;              s -> R20,R21
	.even
_setDtsMmSave::
	st -y,R20
	st -y,R21
	movw R20,R16
	.dbline -1
	.dbline 813
; }   
; #endif
; 
; /** saves multimerge settings to eeprom */
; #ifdef DTS_MULTIMERGE
; void setDtsMmSave(int s)
; {
	.dbline 814
;    if (dashboardEnabled)
	lds R2,_dashboardEnabled
	tst R2
	breq L125
X49:
	.dbline 815
;    {
	.dbline 816
;       if (s == 1)
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	brne L127
X50:
	.dbline 817
;          saveDtsMmSettingsToEE();
	xcall _saveDtsMmSettingsToEE
L127:
	.dbline 818
;    }
L125:
	.dbline -2
L124:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r s 20 I
	.dbend
	.dbfunc e getDtsMmMode _getDtsMmMode fI
	.even
_getDtsMmMode::
	.dbline -1
	.dbline 825
; }
; #endif
; 
; /** return multimerge mode */
; #ifdef DTS_MULTIMERGE
; int getDtsMmMode(void)
; {
	.dbline 826
;    return dtsMmMode;
	lds R16,_dtsMmMode
	clr R17
	.dbline -2
L129:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getDtsMmLatency _getDtsMmLatency fI
	.even
_getDtsMmLatency::
	.dbline -1
	.dbline 833
; }
; #endif
; 
; /** return multimerge latency */
; #ifdef DTS_MULTIMERGE
; int getDtsMmLatency(void)
; {
	.dbline 834
;    return dtsMmLatency;
	lds R16,_dtsMmLatency
	clr R17
	.dbline -2
L130:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getDtsMmMenu2State _getDtsMmMenu2State fc
	.even
_getDtsMmMenu2State::
	.dbline -1
	.dbline 843
; }
; #endif
; 
; /**
;  * return the menu state of (dashboard disabled) menu
;  */
; #ifdef DTS_MULTIMERGE
; uint8 getDtsMmMenu2State(void)
; {
	.dbline 844
;     if (dtsMmMenuState == 0)
	lds R2,_dtsMmMenuState
	tst R2
	brne L132
X51:
	.dbline 845
; 	   return OGP_MENU_HIDDEN;
	clr R16
	xjmp L131
L132:
	.dbline 847
; 	else 
; 	   return OGP_MENU_READONLY;
	ldi R16,1
	.dbline -2
L131:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getDtsMmInSource _getDtsMmInSource fI
	.even
_getDtsMmInSource::
	.dbline -1
	.dbline 876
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
	.dbline 877
;    return dtsMmInSource;
	lds R16,_dtsMmInSource
	clr R17
	.dbline -2
L134:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setDtsMmInSource _setDtsMmInSource fV
;       insource -> R10,R11
	.even
_setDtsMmInSource::
	st -y,R10
	st -y,R11
	movw R10,R16
	sbiw R28,2
	.dbline -1
	.dbline 884
; }
; #endif
; 
; /** set dts multimerge input mode */
; #ifdef DTS_MULTIMERGE
; void setDtsMmInSource(int insource)
; {
	.dbline 885
;    if (dashboardEnabled)
	lds R2,_dashboardEnabled
	tst R2
	breq L136
X52:
	.dbline 886
;    {
	.dbline 887
;       if (Set_InputSource(0x04, insource))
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
	ldi R16,4
	xcall _Set_InputSource
	cpi R16,0
	cpc R16,R17
	breq L138
X53:
	.dbline 888
;          dtsMmInSource = insource;
	sts _dtsMmInSource,R10
L138:
	.dbline 889
;    }
L136:
	.dbline -2
L135:
	.dbline 0 ; func end
	adiw R28,2
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r insource 10 I
	.dbend
; }
; #endif
