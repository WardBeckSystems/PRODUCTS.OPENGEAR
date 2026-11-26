	.module settings.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
_dashboardEnabled:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbsym s dashboardEnabled _dashboardEnabled c
_dipsEnabled:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbsym s dipsEnabled _dipsEnabled c
_dipSwitch:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbsym s dipSwitch _dipSwitch c
_dipSwitch2:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbsym s dipSwitch2 _dipSwitch2 c
_audioGroups:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbsym s audioGroups _audioGroups c
_muxAes1:
	.blkb 2
	.area idata
	.byte 24,25
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbsym s muxAes1 _muxAes1 A[2:2]c
_muxAes2:
	.blkb 2
	.area idata
	.byte 26,27
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbsym s muxAes2 _muxAes2 A[2:2]c
_muxAes3:
	.blkb 2
	.area idata
	.byte 28,29
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbsym s muxAes3 _muxAes3 A[2:2]c
_muxAes4:
	.blkb 2
	.area idata
	.byte 6,7
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbsym s muxAes4 _muxAes4 A[2:2]c
_muxAes5:
	.blkb 2
	.area idata
	.byte 8,9
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbsym s muxAes5 _muxAes5 A[2:2]c
_muxAes6:
	.blkb 2
	.area idata
	.byte 10,11
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbsym s muxAes6 _muxAes6 A[2:2]c
_muxAes7:
	.blkb 2
	.area idata
	.byte 12,13
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbsym s muxAes7 _muxAes7 A[2:2]c
_muxAes8:
	.blkb 2
	.area idata
	.byte 14,15
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbsym s muxAes8 _muxAes8 A[2:2]c
_muxAes1User:
	.blkb 2
	.area idata
	.byte 24,25
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbsym s muxAes1User _muxAes1User A[2:2]c
_muxAes2User:
	.blkb 2
	.area idata
	.byte 26,27
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbsym s muxAes2User _muxAes2User A[2:2]c
_muxAes3User:
	.blkb 2
	.area idata
	.byte 28,29
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbsym s muxAes3User _muxAes3User A[2:2]c
_muxAes4User:
	.blkb 2
	.area idata
	.byte 6,7
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbsym s muxAes4User _muxAes4User A[2:2]c
_muxAes5User:
	.blkb 2
	.area idata
	.byte 8,9
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbsym s muxAes5User _muxAes5User A[2:2]c
_muxAes6User:
	.blkb 2
	.area idata
	.byte 10,11
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbsym s muxAes6User _muxAes6User A[2:2]c
_muxAes7User:
	.blkb 2
	.area idata
	.byte 12,13
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbsym s muxAes7User _muxAes7User A[2:2]c
_muxAes8User:
	.blkb 2
	.area idata
	.byte 14,15
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbsym s muxAes8User _muxAes8User A[2:2]c
_defaultRoutingButton:
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbsym s defaultRoutingButton _defaultRoutingButton c
_dboardDefaultInputs:
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbsym s dboardDefaultInputs _dboardDefaultInputs c
_dboardIn1:
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbsym s dboardIn1 _dboardIn1 A[2:2]c
_dboardIn2:
	.blkb 2
	.area idata
	.byte 2,3
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbsym s dboardIn2 _dboardIn2 A[2:2]c
_dboardIn3:
	.blkb 2
	.area idata
	.byte 4,5
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbsym s dboardIn3 _dboardIn3 A[2:2]c
_dboardIn4:
	.blkb 2
	.area idata
	.byte 6,7
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbsym s dboardIn4 _dboardIn4 A[2:2]c
_dboardIn1User:
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbsym s dboardIn1User _dboardIn1User A[2:2]c
_dboardIn2User:
	.blkb 2
	.area idata
	.byte 2,3
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbsym s dboardIn2User _dboardIn2User A[2:2]c
_dboardIn3User:
	.blkb 2
	.area idata
	.byte 4,5
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbsym s dboardIn3User _dboardIn3User A[2:2]c
_dboardIn4User:
	.blkb 2
	.area idata
	.byte 6,7
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbsym s dboardIn4User _dboardIn4User A[2:2]c
_dtsUmLfeFunc:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbsym s dtsUmLfeFunc _dtsUmLfeFunc c
_dtsUmOutMode:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbsym s dtsUmOutMode _dtsUmOutMode c
_dtsSelector:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbsym s dtsSelector _dtsSelector c
_dtsUmOutLimiter:
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbsym s dtsUmOutLimiter _dtsUmOutLimiter c
_cardAlarm::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbsym e cardAlarm _cardAlarm I
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbfunc s readSW1 _readSW1 fc
;            pin -> R16
	.even
_readSW1:
	.dbline -1
	.dbline 251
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
; #include "dtsserial.h"
; #include "util.h"
; #include "boardtype.h"
; #include "altspi.h"
; #include "sigstat.h"
; #include "apptask.h"
; 
; #include "framework/parman.h"
; #include "framework/menucomm.h"
; #include "framework/parcomm.h"
; #include "framework/snmpmap.h"
; 
; #include "common/eeprom.h"
; #include "common/ogpdef.h"
; #include "common/candrv.h"
; 
; // definition of DIP switch ports
; #define DIP_PORT_SW1  PINA
; #define DIP_PORT_SW2  PINC
; 
; // settings read from dip switch SW1
; static boolean dashboardEnabled = FALSE;
; static boolean dipsEnabled = FALSE;
; 
; static uint8 dipSwitch = 0;
; static uint8 dipSwitch2 = 0;
; 
; // audio routing variables
; static uint8 audioGroups = 0;
; 
; #ifndef M6205A
; #define muxAes10Def 0x18
; #define muxAes11Def 0x19
; #define muxAes20Def 0x1A
; #define muxAes21Def 0x1B
; #define muxAes30Def 0x1C
; #define muxAes31Def 0x1D
; #ifndef DTS_UPMIX
; #define muxAes40Def 0x1E
; #else
; #define muxAes40Def 0x06
; #endif
; #ifndef DTS_UPMIX
; #define muxAes41Def 0x1F
; #else
; #define muxAes41Def 0x07
; #endif
; #else
; #define muxAes10Def 0x00
; #define muxAes11Def 0x01
; #define muxAes20Def 0x02
; #define muxAes21Def 0x03
; #define muxAes30Def 0x04
; #define muxAes31Def 0x05
; #define muxAes40Def 0x06
; #define muxAes41Def 0x07
; #endif
; #define muxAes50Def 0x08
; #define muxAes51Def 0x09
; #define muxAes60Def 0x0A
; #define muxAes61Def 0x0B
; #define muxAes70Def 0x0C
; #define muxAes71Def 0x0D
; #define muxAes80Def 0x0E
; #define muxAes81Def 0x0F
; 
; #define dboardIn10Def 0x00
; #define dboardIn11Def 0x01
; #define dboardIn20Def 0x02
; #define dboardIn21Def 0x03
; #define dboardIn30Def 0x04
; #define dboardIn31Def 0x05
; #define dboardIn40Def 0x06
; #define dboardIn41Def 0x07
; 
; #ifdef COMP_ROUT
; static uint8 muxAes1[2] = {0x18, 0x19};
; static uint8 muxAes2[2] = {0x1A, 0x1B};
; static uint8 muxAes3[2] = {0x1C, 0x1D};
; #ifdef DTS_UPMIX
; static uint8 muxAes4[2] = {0x06, 0x07};
; #else
; static uint8 muxAes4[2] = {0x1E, 0x1F};
; #endif
; static uint8 muxAes5[2] = {0x08, 0x09};
; static uint8 muxAes6[2] = {0x0A, 0x0B};
; static uint8 muxAes7[2] = {0x0C, 0x0D};
; static uint8 muxAes8[2] = {0x0E, 0x0F};
; 
; static uint8 muxAes1User[2] = {0x18, 0x19};
; static uint8 muxAes2User[2] = {0x1A, 0x1B};
; static uint8 muxAes3User[2] = {0x1C, 0x1D};
; #ifdef DTS_UPMIX
; static uint8 muxAes4User[2] = {0x06, 0x07};
; #else
; static uint8 muxAes4User[2] = {0x1E, 0x1F};
; #endif
; static uint8 muxAes5User[2] = {0x08, 0x09};
; static uint8 muxAes6User[2] = {0x0A, 0x0B};
; static uint8 muxAes7User[2] = {0x0C, 0x0D};
; static uint8 muxAes8User[2] = {0x0E, 0x0F};
; 
; static uint8 defaultRoutingButton = 1; // 1 = Default routing 	 0 = Custom routing 
; static uint8 dboardDefaultInputs = 1;  // 1 = Default routing 	 0 = Custom routing
; 
; static uint8 dboardIn1[2] = {0x00, 0x01};
; static uint8 dboardIn2[2] = {0x02, 0x03};
; static uint8 dboardIn3[2] = {0x04, 0x05};
; static uint8 dboardIn4[2] = {0x06, 0x07};
; 
; static uint8 dboardIn1User[2] = {0x00, 0x01};
; static uint8 dboardIn2User[2] = {0x02, 0x03};
; static uint8 dboardIn3User[2] = {0x04, 0x05};
; static uint8 dboardIn4User[2] = {0x06, 0x07};
; #endif
; 
; // dolby variables
; #ifdef DOLBY_DECODER
; static uint8 dolbySelector = 0;
; static uint8 dialnormSetting = 0;
; #endif
; 
; // upmix variables
; #ifdef DTS_UPMIX
; static uint8 dtsUmLfeFunc = 0;
; static uint8 dtsUmOutMode = 0;
; static uint8 dtsSelector = 0;
; static uint8 dtsUmOutLimiter = 1;
; #endif
; 
; // multimerge variables
; #ifdef DTS_MULTIMERGE
; static uint8 dtsMmOutMode = 0;
; static uint8 dtsMmUmLfeCut = 2;
; static uint8 dtsMmDmLfeCut = 2;
; static uint8 dtsMmInSource = 0;
; static uint8 dtsMmOutLimiter = 1;
; #endif
; 
; //nlc variables
; #ifdef DTS_NLC
; static uint8 dtsNlcPreset = 0;
; static uint8 nlcTargetLevel = 16;
; static uint8 nlcOutputMode = 0;
; static float nlcInShortAvg = 0;
; static float nlcInTruePeak = 0;
; static float nlcOutShortAvg = 0;
; static float nlcOutTruePeak = 0;
; static float nlcOutCorrection = 0;
; static float nlcOutCompression = 0;
; static float nlcAuxInShortAvg = 0;
; static float nlcAuxInTruePeak = 0;
; static float nlcAuxOutShortAvg = 0;
; static float nlcAuxOutTruePeak = 0;
; static float nlcAuxOutCorrection = 0;
; static float nlcAuxOutCompression = 0;
; 
; static  uint8 nlcUserCorrectionRatio = 80;
; static  uint8 nlcUserUpperThreshold = 0;
; static  uint8 nlcUserLowerThreshold = 0;
; static  uint8 nlcUserDeadBand = 12;
; static  uint8 nlcUserNoiseFloor = 30;
; static  uint8 nlcUserAttackRise = 50;
; static uint16 nlcUserReleaseFall = 220;
; static  uint8 nlcUserFrequencyShaping = 0;
; static  uint8 nlcUserCompressorThreshold = 5;
; static  uint8 nlcUserCompressorRatio = 50;    
; 
; static  uint8 nlcCorrectionRatio = 80;
; static  uint8 nlcUpperThreshold = 0;
; static  uint8 nlcLowerThreshold = 0;
; static  uint8 nlcDeadBand = 12;
; static  uint8 nlcNoiseFloor = 30;
; static  uint8 nlcAttackRise = 50;
; static uint16 nlcReleaseFall = 220;
; static  uint8 nlcFrequencyShaping = 0;
; static  uint8 nlcCompressorThreshold = 5;
; static  uint8 nlcCompressorRatio = 50;    
; 
; #define nlcLightCorrectionRatio 	   		  80
; #define nlcLightUpperThreshold 				  0
; #define nlcLightLowerThreshold 				  0
; #define nlcLightDeadBand 					  12
; #define nlcLightNoiseFloor 					  30
; #define nlcLightAttackRise 					  50
; #define nlcLightReleaseFall 				  220
; #define nlcLightFrequencyShaping 			  0
; #define nlcLightCompressorThreshold 		  5
; #define nlcLightCompressorRatio 			  50
;     
; #define nlcMediumCorrectionRatio  	   		  95
; #define nlcMediumUpperThreshold 			  0
; #define nlcMediumLowerThreshold 			  0
; #define nlcMediumDeadBand 					  8
; #define nlcMediumNoiseFloor 				  30
; #define nlcMediumAttackRise 				  30
; #define nlcMediumReleaseFall 				  120
; #define nlcMediumFrequencyShaping 			  0
; #define nlcMediumCompressorThreshold 		  5
; #define nlcMediumCompressorRatio 			  50
; 
; #define nlcAggressiveCorrectionRatio   		  100
; #define nlcAggressiveUpperThreshold 		  0
; #define nlcAggressiveLowerThreshold 		  0
; #define nlcAggressiveDeadBand 				  2
; #define nlcAggressiveNoiseFloor 			  30
; #define nlcAggressiveAttackRise 			  15
; #define nlcAggressiveReleaseFall 			  60
; #define nlcAggressiveFrequencyShaping 		  0
; #define nlcAggressiveCompressorThreshold 	  3
; #define nlcAggressiveCompressorRatio 	  	  80
; 
; #endif
; 
; int cardAlarm = 0;
; /*******************************************************************************
;  * Functions to read settings from dip switches
;  ******************************************************************************/
; /**
;  *  read the dip switch settings on SW1
;  *  invert the pins so "ON" is high
;  */
; static uint8 readSW1()
; {
	.dbline 252
;    uint8 pin = DIP_PORT_SW1;
	in R16,0x0
	.dbline 253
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
	.dbline 263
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
	.dbline 264
;    uint8 pin = DIP_PORT_SW2;
	in R16,0x6
	.dbline 265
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
	.dbline 272
; } 
; 
; /**
;  *  read the audio group selection from the input on bits[1:0]
;  */
; static uint8 readAudioGroups(uint8 dips)
; {
	.dbline 273
;    uint8 groups = 0;
	clr R20
	.dbline 274
;    if ((dips & BIT1) != 0)
	sbrs R16,1
	rjmp L4
X0:
	.dbline 275
;       groups += 1;
	inc R20
L4:
	.dbline 276
;    if ((dips & BIT0) != 0)
	sbrs R16,0
	rjmp L6
X1:
	.dbline 277
;       groups += 2;
	subi R20,254    ; addi 2
L6:
	.dbline 278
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
	.dbline 373
; }
; 
; /**
;  *  read the dolby selection from the input on bits[3:2]
;  */
; #ifdef DOLBY_DECODER
; static uint8 readDolbySelector(uint8 dips)
; {
;    uint8 selector = 0;
;    if ((dips & BIT3) != 0)
;       selector += 1;
;    if ((dips & BIT2) != 0)
;       selector += 2;
;    return selector;
; }
; #endif
; 
; /**
;  *  read the dialnorm setting from the input on bit 5
;  */
; #ifdef DOLBY_DECODER
; static uint8 readDialnorm(uint8 dips)
; {
;    return ((dips & BIT5) != 0 ? TRUE : FALSE);
; }
; #endif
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
;  *  read the DTS Upmix Output Mode from the dip switch on bits[2:3]
;  */
; #ifdef DTS_UPMIX
; static uint8 readUpmixOutMode(uint8 dips)
; {
	.dbline 374
;    uint8 selector = 0;
	clr R20
	.dbline 375
;    if ((dips & BIT3) != 0)
	sbrs R16,3
	rjmp L9
X2:
	.dbline 376
;       selector += 1;
	inc R20
L9:
	.dbline 377
;    if ((dips & BIT2) != 0)
	sbrs R16,2
	rjmp L11
X3:
	.dbline 378
;       selector += 2;
	subi R20,254    ; addi 2
L11:
	.dbline 380
; 	  
;    if (selector > 1)
	ldi R24,1
	cp R24,R20
	brsh L13
X4:
	.dbline 381
;       selector = 5;
	ldi R20,5
L13:
	.dbline 383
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
	.dbline 392
; }
; #endif
; 
; /**
;  *  read the DTS Upmix LFE setting from the dip switch on bit 5
;  */
; #ifdef DTS_UPMIX
; static uint8 readUpmixLfe(uint8 dips)
; {
	.dbline 393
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
	.dbline 402
; }
; #endif
; 
; /**
;  *  read the DTS Upmix Input AES stream from the dip switch 2 on bits[0:1]
;  */
; #ifdef DTS_UPMIX
; static uint8 readDtsSelector(uint8 dips)
; {
	.dbline 403
;    uint8 selector = 0;
	clr R20
	.dbline 404
;    if ((dips & BIT6) != 0)
	sbrs R16,6
	rjmp L19
X6:
	.dbline 405
;       selector += 1;
	inc R20
L19:
	.dbline 406
;    if ((dips & BIT7) != 0)
	sbrs R16,7
	rjmp L21
X7:
	.dbline 407
;       selector += 2;
	subi R20,254    ; addi 2
L21:
	.dbline 409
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
	.dbfunc s loadUserSettingsFromEE _loadUserSettingsFromEE fV
	.even
_loadUserSettingsFromEE:
	st -y,R10
	.dbline -1
	.dbline 468
; }
; #endif
; 
; /**
;  * read the DTS NLC Preset from dipswitch bit[3:4]
;  */
; #ifdef DTS_NLC
; static uint8 readDtsNlcPreset(uint8 dips)
; {
;    uint8 selector = 0;
;    if ((dips & BIT4) != 0)
;       selector += 1;
;    if ((dips & BIT3) != 0)
;       selector += 2;
;  
;    return selector;
; }
; #endif
;  
; /**
;  * read the DTS NLC output mode from dipswitch bit[2]
;  */
; #ifdef DTS_NLC
; static uint8 readNlcOutputMode(uint8 dips)
; {
;    return ((dips & BIT2) != 0 ? TRUE : FALSE);
; }
; #endif
; 
; /**
;  *  read the DTS NLC Target level from the dip switch 2 on bit[0:3]
;  */
; #ifdef DTS_NLC
; static uint8 readNlcTargetLevel(uint8 dips)
; {
;    uint8 selector = 0;
;    if ((dips & BIT4) != 0)
;       selector += 1;
;    if ((dips & BIT5) != 0)
;       selector += 2;
;    if ((dips & BIT6) != 0)
;       selector += 4;
;    if ((dips & BIT7) != 0)
;       selector += 8;
;    
;    selector += 5;   
; 	  	  
;    return selector;
; }
; #endif
; /*******************************************************************************
;  * Functions to read and write settings to EEProm
;  ******************************************************************************/
; 
; /**
;  * read audio routing, dboard input routing and nlc user parameters from EEProm
;  */
; static void loadUserSettingsFromEE(void)
; {
	.dbline 469
;    if (eepromReadByte(10) == 0xAA)
	ldi R16,10
	ldi R17,0
	xcall _eepromReadByte
	cpi R16,170
	breq X35
	xjmp L24
X35:
X8:
	.dbline 470
;    {
	.dbline 472
; #ifdef COMP_ROUT
;       muxAes1User[0] = eepromReadByte(MUX_AES_1_L_ADD);
	ldi R16,80
	ldi R17,0
	xcall _eepromReadByte
	sts _muxAes1User,R16
	.dbline 473
;    	  muxAes1User[1] = eepromReadByte(MUX_AES_1_R_ADD); 
	ldi R16,81
	ldi R17,0
	xcall _eepromReadByte
	mov R10,R16
	sts _muxAes1User+1,R10
	.dbline 474
;    	  muxAes2User[0] = eepromReadByte(MUX_AES_2_L_ADD); 
	ldi R16,82
	ldi R17,0
	xcall _eepromReadByte
	mov R10,R16
	sts _muxAes2User,R10
	.dbline 475
;    	  muxAes2User[1] = eepromReadByte(MUX_AES_2_R_ADD); 
	ldi R16,83
	ldi R17,0
	xcall _eepromReadByte
	mov R10,R16
	sts _muxAes2User+1,R10
	.dbline 476
;    	  muxAes3User[0] = eepromReadByte(MUX_AES_3_L_ADD); 
	ldi R16,84
	ldi R17,0
	xcall _eepromReadByte
	mov R10,R16
	sts _muxAes3User,R10
	.dbline 477
;    	  muxAes3User[1] = eepromReadByte(MUX_AES_3_R_ADD); 
	ldi R16,85
	ldi R17,0
	xcall _eepromReadByte
	mov R10,R16
	sts _muxAes3User+1,R10
	.dbline 478
;    	  muxAes4User[0] = eepromReadByte(MUX_AES_4_L_ADD); 
	ldi R16,86
	ldi R17,0
	xcall _eepromReadByte
	mov R10,R16
	sts _muxAes4User,R10
	.dbline 479
;    	  muxAes4User[1] = eepromReadByte(MUX_AES_4_R_ADD); 
	ldi R16,87
	ldi R17,0
	xcall _eepromReadByte
	mov R10,R16
	sts _muxAes4User+1,R10
	.dbline 480
;    	  muxAes5User[0] = eepromReadByte(MUX_AES_5_L_ADD); 
	ldi R16,88
	ldi R17,0
	xcall _eepromReadByte
	mov R10,R16
	sts _muxAes5User,R10
	.dbline 481
;    	  muxAes5User[1] = eepromReadByte(MUX_AES_5_R_ADD); 
	ldi R16,89
	ldi R17,0
	xcall _eepromReadByte
	mov R10,R16
	sts _muxAes5User+1,R10
	.dbline 482
;    	  muxAes6User[0] = eepromReadByte(MUX_AES_6_L_ADD); 
	ldi R16,90
	ldi R17,0
	xcall _eepromReadByte
	mov R10,R16
	sts _muxAes6User,R10
	.dbline 483
;    	  muxAes6User[1] = eepromReadByte(MUX_AES_6_R_ADD); 
	ldi R16,91
	ldi R17,0
	xcall _eepromReadByte
	mov R10,R16
	sts _muxAes6User+1,R10
	.dbline 484
;    	  muxAes7User[0] = eepromReadByte(MUX_AES_7_L_ADD); 
	ldi R16,92
	ldi R17,0
	xcall _eepromReadByte
	mov R10,R16
	sts _muxAes7User,R10
	.dbline 485
;    	  muxAes7User[1] = eepromReadByte(MUX_AES_7_R_ADD); 
	ldi R16,93
	ldi R17,0
	xcall _eepromReadByte
	mov R10,R16
	sts _muxAes7User+1,R10
	.dbline 486
;    	  muxAes8User[0] = eepromReadByte(MUX_AES_8_L_ADD); 
	ldi R16,94
	ldi R17,0
	xcall _eepromReadByte
	mov R10,R16
	sts _muxAes8User,R10
	.dbline 487
;    	  muxAes8User[1] = eepromReadByte(MUX_AES_8_R_ADD); 
	ldi R16,95
	ldi R17,0
	xcall _eepromReadByte
	mov R10,R16
	sts _muxAes8User+1,R10
	.dbline 523
; 
; #ifdef M6205A
;       if (muxAes1User[0] > 0x17)
; 	     muxAes1User[0] = 0x00;   
; 	  if (muxAes1User[1] > 0x17)
; 	     muxAes1User[1] = 0x01;   
; 	  if (muxAes2User[0] > 0x17)
; 	     muxAes2User[0] = 0x02;   
; 	  if (muxAes2User[1] > 0x17)
; 	     muxAes2User[1] = 0x03;   
; 	  if (muxAes3User[0] > 0x17)
; 	     muxAes3User[0] = 0x04;   
; 	  if (muxAes3User[1] > 0x17)
; 	     muxAes3User[1] = 0x05;   
; 	  if (muxAes4User[0] > 0x17)
; 	     muxAes4User[0] = 0x06;
; 	  if (muxAes4User[1] > 0x17)
; 	     muxAes4User[1] = 0x07;   
; 	  if (muxAes5User[0] > 0x17)
; 	     muxAes5User[0] = 0x08;   
; 	  if (muxAes5User[1] > 0x17)
; 	     muxAes5User[1] = 0x09;   
; 	  if (muxAes6User[0] > 0x17)
; 	     muxAes6User[0] = 0x0A;   
; 	  if (muxAes6User[1] > 0x17)
; 	     muxAes6User[1] = 0x0B;   
; 	  if (muxAes7User[0] > 0x17)
; 	     muxAes7User[0] = 0x0C;   
; 	  if (muxAes7User[1] > 0x17)
; 	     muxAes7User[1] = 0x0D;   
; 	  if (muxAes8User[0] > 0x17)
; 	     muxAes8User[0] = 0x0E;   
; 	  if (muxAes8User[1] > 0x17)
; 	     muxAes8User[1] = 0x0F; 
; #else
;       if (muxAes1User[0] > 0x1F)
	ldi R24,31
	lds R2,_muxAes1User
	cp R24,R2
	brsh L34
X9:
	.dbline 524
; 	     muxAes1User[0] = 0x18;   
	ldi R24,24
	sts _muxAes1User,R24
L34:
	.dbline 525
; 	  if (muxAes1User[1] > 0x1F)
	ldi R24,31
	lds R2,_muxAes1User+1
	cp R24,R2
	brsh L36
X10:
	.dbline 526
; 	     muxAes1User[1] = 0x19;   
	ldi R24,25
	sts _muxAes1User+1,R24
L36:
	.dbline 527
; 	  if (muxAes2User[0] > 0x1F)
	ldi R24,31
	lds R2,_muxAes2User
	cp R24,R2
	brsh L40
X11:
	.dbline 528
; 	     muxAes2User[0] = 0x1A;   
	ldi R24,26
	sts _muxAes2User,R24
L40:
	.dbline 529
; 	  if (muxAes2User[1] > 0x1F)
	ldi R24,31
	lds R2,_muxAes2User+1
	cp R24,R2
	brsh L42
X12:
	.dbline 530
; 	     muxAes2User[1] = 0x1B;   
	ldi R24,27
	sts _muxAes2User+1,R24
L42:
	.dbline 531
; 	  if (muxAes3User[0] > 0x1F)
	ldi R24,31
	lds R2,_muxAes3User
	cp R24,R2
	brsh L46
X13:
	.dbline 532
; 	     muxAes3User[0] = 0x1C;   
	ldi R24,28
	sts _muxAes3User,R24
L46:
	.dbline 533
; 	  if (muxAes3User[1] > 0x1F)
	ldi R24,31
	lds R2,_muxAes3User+1
	cp R24,R2
	brsh L48
X14:
	.dbline 534
; 	     muxAes3User[1] = 0x1D;   
	ldi R24,29
	sts _muxAes3User+1,R24
L48:
	.dbline 535
; 	  if (muxAes4User[0] > 0x1F)
	ldi R24,31
	lds R2,_muxAes4User
	cp R24,R2
	brsh L52
X15:
	.dbline 536
; 	     muxAes4User[0] = 0x1E;
	ldi R24,30
	sts _muxAes4User,R24
L52:
	.dbline 538
; #ifdef DTS_UPMIX
;       if (muxAes4User[0] == 0x1E)
	lds R24,_muxAes4User
	cpi R24,30
	brne L54
X16:
	.dbline 539
; 	     muxAes4User[0] = 0x06;
	ldi R24,6
	sts _muxAes4User,R24
L54:
	.dbline 541
; #endif
; 	  if (muxAes4User[1] > 0x1F)
	ldi R24,31
	lds R2,_muxAes4User+1
	cp R24,R2
	brsh L56
X17:
	.dbline 542
; 	     muxAes4User[1] = 0x1F;   
	sts _muxAes4User+1,R24
L56:
	.dbline 544
; #ifdef DTS_UPMIX
;       if (muxAes4User[1] == 0x1F)
	lds R24,_muxAes4User+1
	cpi R24,31
	brne L60
X18:
	.dbline 545
; 	     muxAes4User[1] = 0x07;
	ldi R24,7
	sts _muxAes4User+1,R24
L60:
	.dbline 547
; #endif
; 	  if (muxAes5User[0] > 0x1F)
	ldi R24,31
	lds R2,_muxAes5User
	cp R24,R2
	brsh L64
X19:
	.dbline 548
; 	     muxAes5User[0] = 0x08;   
	ldi R24,8
	sts _muxAes5User,R24
L64:
	.dbline 549
; 	  if (muxAes5User[1] > 0x1F)
	ldi R24,31
	lds R2,_muxAes5User+1
	cp R24,R2
	brsh L66
X20:
	.dbline 550
; 	     muxAes5User[1] = 0x09;   
	ldi R24,9
	sts _muxAes5User+1,R24
L66:
	.dbline 551
; 	  if (muxAes6User[0] > 0x1F)
	ldi R24,31
	lds R2,_muxAes6User
	cp R24,R2
	brsh L70
X21:
	.dbline 552
; 	     muxAes6User[0] = 0x0A;   
	ldi R24,10
	sts _muxAes6User,R24
L70:
	.dbline 553
; 	  if (muxAes6User[1] > 0x1F)
	ldi R24,31
	lds R2,_muxAes6User+1
	cp R24,R2
	brsh L72
X22:
	.dbline 554
; 	     muxAes6User[1] = 0x0B;   
	ldi R24,11
	sts _muxAes6User+1,R24
L72:
	.dbline 555
; 	  if (muxAes7User[0] > 0x1F)
	ldi R24,31
	lds R2,_muxAes7User
	cp R24,R2
	brsh L76
X23:
	.dbline 556
; 	     muxAes7User[0] = 0x0C;   
	ldi R24,12
	sts _muxAes7User,R24
L76:
	.dbline 557
; 	  if (muxAes7User[1] > 0x1F)
	ldi R24,31
	lds R2,_muxAes7User+1
	cp R24,R2
	brsh L78
X24:
	.dbline 558
; 	     muxAes7User[1] = 0x0D;   
	ldi R24,13
	sts _muxAes7User+1,R24
L78:
	.dbline 559
; 	  if (muxAes8User[0] > 0x1F)
	ldi R24,31
	lds R2,_muxAes8User
	cp R24,R2
	brsh L82
X25:
	.dbline 560
; 	     muxAes8User[0] = 0x0E;   
	ldi R24,14
	sts _muxAes8User,R24
L82:
	.dbline 561
; 	  if (muxAes8User[1] > 0x1F)
	ldi R24,31
	lds R2,_muxAes8User+1
	cp R24,R2
	brsh L84
X26:
	.dbline 562
; 	     muxAes8User[1] = 0x0F; 
	ldi R24,15
	sts _muxAes8User+1,R24
L84:
	.dbline 566
; #endif
; 
; #ifndef M6205A
; 	  dboardIn1User[0] = eepromReadByte(DB_IN_1_L_ADD);
	ldi R16,45
	ldi R17,0
	xcall _eepromReadByte
	mov R10,R16
	sts _dboardIn1User,R10
	.dbline 567
; 	  if (dboardIn1User[0] > 0x17)  
	ldi R24,23
	cp R24,R16
	brsh L88
X27:
	.dbline 568
; 	     dboardIn1User[0] = 0x00;
	clr R2
	sts _dboardIn1User,R2
L88:
	.dbline 570
; 
;    	  dboardIn1User[1] = eepromReadByte(DB_IN_1_R_ADD);
	ldi R16,46
	ldi R17,0
	xcall _eepromReadByte
	mov R10,R16
	sts _dboardIn1User+1,R10
	.dbline 571
; 	  if (dboardIn1User[1] > 0x17)  
	ldi R24,23
	cp R24,R16
	brsh L91
X28:
	.dbline 572
; 	     dboardIn1User[1] = 0x01;
	ldi R24,1
	sts _dboardIn1User+1,R24
L91:
	.dbline 574
; 
;   	  dboardIn2User[0] = eepromReadByte(DB_IN_2_L_ADD);
	ldi R16,47
	ldi R17,0
	xcall _eepromReadByte
	mov R10,R16
	sts _dboardIn2User,R10
	.dbline 575
; 	  if (dboardIn2User[0] > 0x17)  
	ldi R24,23
	cp R24,R16
	brsh L95
X29:
	.dbline 576
; 	     dboardIn2User[0] = 0x02;
	ldi R24,2
	sts _dboardIn2User,R24
L95:
	.dbline 578
; #ifdef DTS_UPMIX
;       dboardIn2User[0] = 0x02;
	ldi R24,2
	sts _dboardIn2User,R24
	.dbline 584
; #endif
; #ifdef DOLBY_DECODER
;       dboardIn2User[0] = 0x02;
; #endif
; 
;    	  dboardIn2User[1] = eepromReadByte(DB_IN_2_R_ADD);
	ldi R16,48
	ldi R17,0
	xcall _eepromReadByte
	mov R10,R16
	sts _dboardIn2User+1,R10
	.dbline 585
; 	  if (dboardIn2User[1] > 0x17)  
	ldi R24,23
	cp R24,R16
	brsh L98
X30:
	.dbline 586
; 	     dboardIn2User[1] = 0x03;
	ldi R24,3
	sts _dboardIn2User+1,R24
L98:
	.dbline 588
; #ifdef DTS_UPMIX
;       dboardIn2User[1] = 0x03;
	ldi R24,3
	sts _dboardIn2User+1,R24
	.dbline 594
; #endif
; #ifdef DOLBY_DECODER
;       dboardIn2User[1] = 0x03;
; #endif
; 
;    	  dboardIn3User[0] = eepromReadByte(DB_IN_3_L_ADD);
	ldi R16,49
	ldi R17,0
	xcall _eepromReadByte
	mov R10,R16
	sts _dboardIn3User,R10
	.dbline 595
; 	  if (dboardIn3User[0] > 0x17)  
	ldi R24,23
	cp R24,R16
	brsh L103
X31:
	.dbline 596
; 	     dboardIn3User[0] = 0x04;
	ldi R24,4
	sts _dboardIn3User,R24
L103:
	.dbline 598
; #ifdef DTS_UPMIX
;       dboardIn3User[0] = 0x04;
	ldi R24,4
	sts _dboardIn3User,R24
	.dbline 604
; #endif
; #ifdef DOLBY_DECODER
;       dboardIn3User[0] = 0x04;
; #endif
; 
;    	  dboardIn3User[1] = eepromReadByte(DB_IN_3_R_ADD);
	ldi R16,50
	ldi R17,0
	xcall _eepromReadByte
	mov R10,R16
	sts _dboardIn3User+1,R10
	.dbline 605
; 	  if (dboardIn3User[1] > 0x17)  
	ldi R24,23
	cp R24,R16
	brsh L106
X32:
	.dbline 606
; 	     dboardIn3User[1] = 0x05;
	ldi R24,5
	sts _dboardIn3User+1,R24
L106:
	.dbline 608
; #ifdef DTS_UPMIX
;       dboardIn3User[1] = 0x05;
	ldi R24,5
	sts _dboardIn3User+1,R24
	.dbline 614
; #endif
; #ifdef DOLBY_DECODER
;       dboardIn3User[1] = 0x05;
; #endif
; 
; 	  dboardIn4User[0] = eepromReadByte(DB_IN_4_L_ADD);
	ldi R16,34
	ldi R17,0
	xcall _eepromReadByte
	mov R10,R16
	sts _dboardIn4User,R10
	.dbline 615
; 	  if (dboardIn4User[0] > 0x17)  
	ldi R24,23
	cp R24,R16
	brsh L111
X33:
	.dbline 616
; 	     dboardIn4User[0] = 0x06;
	ldi R24,6
	sts _dboardIn4User,R24
L111:
	.dbline 618
; #ifdef DTS_UPMIX
;       dboardIn4User[0] = 0x06;
	ldi R24,6
	sts _dboardIn4User,R24
	.dbline 624
; #endif
; #ifdef DOLBY_DECODER
;       dboardIn4User[0] = 0x06;
; #endif
; 
;    	  dboardIn4User[1] = eepromReadByte(DB_IN_4_R_ADD);
	ldi R16,35
	ldi R17,0
	xcall _eepromReadByte
	mov R10,R16
	sts _dboardIn4User+1,R10
	.dbline 625
; 	  if (dboardIn4User[1] > 0x17)  
	ldi R24,23
	cp R24,R16
	brsh L114
X34:
	.dbline 626
; 	     dboardIn4User[1] = 0x07;
	ldi R24,7
	sts _dboardIn4User+1,R24
L114:
	.dbline 628
; #ifdef DTS_UPMIX
;       dboardIn4User[1] = 0x07;
	ldi R24,7
	sts _dboardIn4User+1,R24
	.dbline 668
; #endif
; #ifdef DOLBY_DECODER
;       dboardIn4User[1] = 0x07;
; #endif
; #endif
; #endif
; 
; #ifdef DTS_NLC
;    	  nlcUserCorrectionRatio = eepromReadByte(NLC_USER_COR_RATE_ADD);
;    	  if (nlcUserCorrectionRatio > 100)
; 	     nlcUserCorrectionRatio = 80;
; 	  nlcUserUpperThreshold = eepromReadByte(NLC_USER_UP_THRSH_ADD);
; 	  if (nlcUserUpperThreshold > 20)
; 	     nlcUserUpperThreshold = 0;
;    	  nlcUserLowerThreshold = eepromReadByte(NLC_USER_LO_THRSH_ADD);
; 	  if (nlcUserLowerThreshold > 20)
; 	     nlcUserLowerThreshold = 0;
;    	  nlcUserDeadBand = eepromReadByte(NLC_USER_DEAD_BND_ADD);
; 	  if (nlcUserDeadBand > 20)
; 	     nlcUserDeadBand = 12;
;    	  nlcUserNoiseFloor = eepromReadByte(NLC_USER_NOISE_FL_ADD);
; 	  if (nlcUserNoiseFloor > 60)
; 	     nlcUserNoiseFloor = 30;
;    	  nlcUserAttackRise = eepromReadByte(NLC_USER_ATTACK_ADD);
;    	  if ((nlcUserAttackRise > 150) || (nlcUserAttackRise < 5))
; 	     nlcUserAttackRise = 50;
; 	  nlcUserReleaseFall = eepromReadByte(NLC_USER_RELEASE1_ADD) << 8 | eepromReadByte(NLC_USER_RELEASE2_ADD);
;    	  if ((nlcUserReleaseFall > 500) || (nlcUserReleaseFall < 20))
; 	     nlcUserReleaseFall = 220;
; 	  nlcUserFrequencyShaping = eepromReadByte(NLC_USER_FREQ_SHP_ADD);
; 	  if (nlcUserFrequencyShaping > 100)
; 	     nlcUserFrequencyShaping = 0;
;    	  nlcUserCompressorThreshold = eepromReadByte(NLC_USER_COMP_THR_ADD);
; 	  if (nlcUserCompressorThreshold > 16)
; 	     nlcUserCompressorThreshold = 5;
;    	  nlcUserCompressorRatio = eepromReadByte(NLC_USER_COMP_RAT_ADD);
; 	  if (nlcUserCompressorRatio > 100)
; 	     nlcUserCompressorRatio = 50;
; #endif
;    }
	xjmp L25
L24:
	.dbline 670
;    else
;    {
	.dbline 682
; #ifdef COMP_ROUT
; #ifdef M6205A
;       muxAes1User[0] = 0x00;   
; 	  muxAes1User[1] = 0x01;   
; 	  muxAes2User[0] = 0x02;   
; 	  muxAes2User[1] = 0x03;   
; 	  muxAes3User[0] = 0x04;   
; 	  muxAes3User[1] = 0x05;   
; 	  muxAes4User[0] = 0x06;
; 	  muxAes4User[1] = 0x07;   
; #else
;       muxAes1User[0] = 0x18;   
	ldi R24,24
	sts _muxAes1User,R24
	.dbline 683
; 	  muxAes1User[1] = 0x19;   
	ldi R24,25
	sts _muxAes1User+1,R24
	.dbline 684
; 	  muxAes2User[0] = 0x1A;   
	ldi R24,26
	sts _muxAes2User,R24
	.dbline 685
; 	  muxAes2User[1] = 0x1B;   
	ldi R24,27
	sts _muxAes2User+1,R24
	.dbline 686
; 	  muxAes3User[0] = 0x1C;   
	ldi R24,28
	sts _muxAes3User,R24
	.dbline 687
; 	  muxAes3User[1] = 0x1D;   
	ldi R24,29
	sts _muxAes3User+1,R24
	.dbline 688
; 	  muxAes4User[0] = 0x1E;
	ldi R24,30
	sts _muxAes4User,R24
	.dbline 690
; #ifdef DTS_UPMIX
; 	  muxAes4User[0] = 0x06;
	ldi R24,6
	sts _muxAes4User,R24
	.dbline 692
; #endif
; 	  muxAes4User[1] = 0x1F;   
	ldi R24,31
	sts _muxAes4User+1,R24
	.dbline 694
; #ifdef DTS_UPMIX
; 	  muxAes4User[1] = 0x07;
	ldi R24,7
	sts _muxAes4User+1,R24
	.dbline 697
; #endif
; #endif
; 	  muxAes5User[0] = 0x08;   
	ldi R24,8
	sts _muxAes5User,R24
	.dbline 698
; 	  muxAes5User[1] = 0x09;   
	ldi R24,9
	sts _muxAes5User+1,R24
	.dbline 699
; 	  muxAes6User[0] = 0x0A;   
	ldi R24,10
	sts _muxAes6User,R24
	.dbline 700
; 	  muxAes6User[1] = 0x0B;   
	ldi R24,11
	sts _muxAes6User+1,R24
	.dbline 701
; 	  muxAes7User[0] = 0x0C;   
	ldi R24,12
	sts _muxAes7User,R24
	.dbline 702
; 	  muxAes7User[1] = 0x0D;   
	ldi R24,13
	sts _muxAes7User+1,R24
	.dbline 703
; 	  muxAes8User[0] = 0x0E;   
	ldi R24,14
	sts _muxAes8User,R24
	.dbline 704
; 	  muxAes8User[1] = 0x0F; 
	ldi R24,15
	sts _muxAes8User+1,R24
	.dbline 706
; 
; 	  dboardIn1User[0] = 0x00;
	clr R2
	sts _dboardIn1User,R2
	.dbline 707
; 	  dboardIn1User[1] = 0x01;
	ldi R24,1
	sts _dboardIn1User+1,R24
	.dbline 708
; 	  dboardIn2User[0] = 0x02;
	ldi R24,2
	sts _dboardIn2User,R24
	.dbline 709
; 	  dboardIn2User[1] = 0x03;
	ldi R24,3
	sts _dboardIn2User+1,R24
	.dbline 710
; 	  dboardIn3User[0] = 0x04;
	ldi R24,4
	sts _dboardIn3User,R24
	.dbline 711
; 	  dboardIn3User[1] = 0x05;
	ldi R24,5
	sts _dboardIn3User+1,R24
	.dbline 712
; 	  dboardIn4User[0] = 0x06;
	ldi R24,6
	sts _dboardIn4User,R24
	.dbline 713
; 	  dboardIn4User[1] = 0x07;
	ldi R24,7
	sts _dboardIn4User+1,R24
	.dbline 728
; #endif
; 
; #ifdef DTS_NLC
; 	  nlcUserCorrectionRatio = 80;
; 	  nlcUserUpperThreshold = 0;
; 	  nlcUserLowerThreshold = 0;
; 	  nlcUserDeadBand = 12;
; 	  nlcUserNoiseFloor = 30;
; 	  nlcUserAttackRise = 50;
; 	  nlcUserReleaseFall = 220;
; 	  nlcUserFrequencyShaping = 0;
; 	  nlcUserCompressorThreshold = 5;
; 	  nlcUserCompressorRatio = 50;
; #endif
;    }
L25:
	.dbline -2
L23:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbend
	.dbfunc s loadSettingsFromEE _loadSettingsFromEE fV
	.even
_loadSettingsFromEE:
	st -y,R20
	.dbline -1
	.dbline 734
; }   
; /**
;  *  read the settings from EEProm
;  */
; static void loadSettingsFromEE(void)
; {
	.dbline 735
;    if (eepromReadByte(10) == 0xAA)
	ldi R16,10
	ldi R17,0
	xcall _eepromReadByte
	cpi R16,170
	breq X38
	xjmp L133
X38:
X36:
	.dbline 736
;    {
	.dbline 737
;    	  loadUserSettingsFromEE();
	xcall _loadUserSettingsFromEE
	.dbline 738
;       audioGroups = eepromReadByte(AUDIO_GRP_ADD) & 0x03;    //legal values 0-3
	ldi R16,11
	ldi R17,0
	xcall _eepromReadByte
	mov R24,R16
	andi R24,3
	sts _audioGroups,R24
	.dbline 740
; #ifdef COMP_ROUT
; 	  defaultRoutingButton = eepromReadByte(DEFAULT_ROUT_ADD) & 0x01;
	ldi R16,96
	ldi R17,0
	xcall _eepromReadByte
	mov R20,R16
	mov R24,R20
	andi R24,1
	sts _defaultRoutingButton,R24
	.dbline 741
; 	  dboardDefaultInputs = eepromReadByte(DEFAULT_DB_IN_ADD) & 0x01;
	ldi R16,97
	ldi R17,0
	xcall _eepromReadByte
	mov R20,R16
	mov R24,R20
	andi R24,1
	sts _dboardDefaultInputs,R24
	.dbline 742
;       updateMuxAudioRouting(defaultRoutingButton);
	lds R16,_defaultRoutingButton
	xcall _updateMuxAudioRouting
	.dbline 743
;       updateDboardAudio(dboardDefaultInputs);
	lds R16,_dboardDefaultInputs
	xcall _updateDboardAudio
	.dbline 750
; #endif		    
; #ifdef DOLBY_DECODER
;       dialnormSetting = eepromReadByte(DIAL_NORM_ADD) & 0x01;  // legal values 0-1
;       dolbySelector = eepromReadByte(DOLBY_SEL_ADD) & 0x03;    // legal values 0-3
; #endif	  
; #ifdef DTS_UPMIX
;    	  dtsUmLfeFunc = eepromReadByte(DTS_UM_LFE_ADD) & 0x01;  //legal values 0-1
	ldi R16,33
	ldi R17,0
	xcall _eepromReadByte
	mov R20,R16
	mov R24,R20
	andi R24,1
	sts _dtsUmLfeFunc,R24
	.dbline 751
;    	  dtsUmOutMode = eepromReadByte(DTS_UM_OUT_ADD) & 0x07;  //legal values 0,1,5
	ldi R16,32
	ldi R17,0
	xcall _eepromReadByte
	mov R20,R16
	mov R24,R20
	andi R24,7
	sts _dtsUmOutMode,R24
	.dbline 752
; 	  if (dtsUmOutMode > 1)
	ldi R24,1
	lds R2,_dtsUmOutMode
	cp R24,R2
	brsh L135
X37:
	.dbline 753
; 	     dtsUmOutMode = 5;
	ldi R24,5
	sts _dtsUmOutMode,R24
L135:
	.dbline 754
;       dtsSelector = eepromReadByte(DTS_SELECT_ADD) & 0x03;   //legal values 0-3
	ldi R16,31
	ldi R17,0
	xcall _eepromReadByte
	mov R20,R16
	mov R24,R20
	andi R24,3
	sts _dtsSelector,R24
	.dbline 755
; 	  dtsUmOutLimiter = eepromReadByte(DTS_UM_LIMITER_ADD) & 0x01;
	ldi R16,34
	ldi R17,0
	xcall _eepromReadByte
	mov R20,R16
	mov R24,R20
	andi R24,1
	sts _dtsUmOutLimiter,R24
	.dbline 778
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
; 	  dtsMmOutLimiter = eepromReadByte(DTS_MM_LIMITER_ADD) & 0x01;
; #endif
; #ifdef DTS_NLC
; 	  dtsNlcPreset = eepromReadByte(DTS_NLC_PRESET_ADD) & 0x03; //legal values 0-3
; 	  nlcTargetLevel = eepromReadByte(NLC_TARGET_LEVEL_ADD);
; 	  if (nlcTargetLevel > 39)       //legal values 0-39
; 	     nlcTargetLevel = 0;
; 	  nlcOutputMode = eepromReadByte(NLC_OUTPUT_LEVEL_ADD) & 0x01; //legal values 0-1
; 
;       updateNlcPresetParams(dtsNlcPreset);		 
; #endif	  
; //	  cprintf("restored settings\n");
;    }
	xjmp L134
L133:
	.dbline 780
;    else
;    {
	.dbline 781
;    	  loadUserSettingsFromEE();
	xcall _loadUserSettingsFromEE
	.dbline 782
;       audioGroups = 0x03;
	ldi R24,3
	sts _audioGroups,R24
	.dbline 784
; #ifdef COMP_ROUT
; 	  defaultRoutingButton = 0x01;
	ldi R24,1
	sts _defaultRoutingButton,R24
	.dbline 785
; 	  dboardDefaultInputs = 0x01;
	sts _dboardDefaultInputs,R24
	.dbline 786
;       updateMuxAudioRouting(defaultRoutingButton);
	mov R16,R24
	xcall _updateMuxAudioRouting
	.dbline 787
;       updateDboardAudio(dboardDefaultInputs);
	lds R16,_dboardDefaultInputs
	xcall _updateDboardAudio
	.dbline 794
; #endif		    
; #ifdef DOLBY_DECODER
;       dialnormSetting = 0x01;  
;       dolbySelector = 0x00;    
; #endif	  
; #ifdef DTS_UPMIX
;    	  dtsUmLfeFunc = 0x00;  
	clr R2
	sts _dtsUmLfeFunc,R2
	.dbline 795
;    	  dtsUmOutMode = 0x05; 
	ldi R24,5
	sts _dtsUmOutMode,R24
	.dbline 796
;       dtsSelector = 0x00;   
	sts _dtsSelector,R2
	.dbline 797
; 	  dtsUmOutLimiter = 0x01;
	ldi R24,1
	sts _dtsUmOutLimiter,R24
	.dbline 814
; #endif
; #ifdef DTS_MULTIMERGE
;       dtsMmOutMode = 0x00;  
; 	  dtsMmUmLfeCut = 5;	
; 	  dtsMmDmLfeCut = 5;					
; 	  dtsMmInSource = 0x00; 
; 	  dtsMmOutLimiter = 0x01;
; #endif
; #ifdef DTS_NLC
; 	  dtsNlcPreset = 0x00; //legal values 0-3
; 	  nlcTargetLevel = 16;
; 	  nlcOutputMode = 0x00;
; 
;       updateNlcPresetParams(dtsNlcPreset);		 
; #endif	  
; //	  cprintf("restored settings\n");
;    }
L134:
	.dbline -2
L132:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbend
	.dbfunc s saveRoutSettingsToEE _saveRoutSettingsToEE fV
	.even
_saveRoutSettingsToEE:
	.dbline -1
	.dbline 821
; }
; 
; /**
;  *  write the audio routing settings to EEProm
;  */
; static void saveRoutSettingsToEE(void)
; {
	.dbline 822
;    eepromWriteByte(SYNC_WORD_ADD, 0xAA);
	ldi R18,170
	ldi R16,10
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 823
;    eepromWriteByte(AUDIO_GRP_ADD, audioGroups);
	lds R18,_audioGroups
	ldi R16,11
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 825
; #ifdef COMP_ROUT
;    eepromWriteByte(MUX_AES_1_L_ADD, muxAes1User[0]); 
	lds R18,_muxAes1User
	ldi R16,80
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 826
;    eepromWriteByte(MUX_AES_1_R_ADD, muxAes1User[1]); 
	lds R18,_muxAes1User+1
	ldi R16,81
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 827
;    eepromWriteByte(MUX_AES_2_L_ADD, muxAes2User[0]); 
	lds R18,_muxAes2User
	ldi R16,82
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 828
;    eepromWriteByte(MUX_AES_2_R_ADD, muxAes2User[1]); 
	lds R18,_muxAes2User+1
	ldi R16,83
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 829
;    eepromWriteByte(MUX_AES_3_L_ADD, muxAes3User[0]); 
	lds R18,_muxAes3User
	ldi R16,84
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 830
;    eepromWriteByte(MUX_AES_3_R_ADD, muxAes3User[1]); 
	lds R18,_muxAes3User+1
	ldi R16,85
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 831
;    eepromWriteByte(MUX_AES_4_L_ADD, muxAes4User[0]); 
	lds R18,_muxAes4User
	ldi R16,86
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 832
;    eepromWriteByte(MUX_AES_4_R_ADD, muxAes4User[1]); 
	lds R18,_muxAes4User+1
	ldi R16,87
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 833
;    eepromWriteByte(MUX_AES_5_L_ADD, muxAes5User[0]); 
	lds R18,_muxAes5User
	ldi R16,88
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 834
;    eepromWriteByte(MUX_AES_5_R_ADD, muxAes5User[1]); 
	lds R18,_muxAes5User+1
	ldi R16,89
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 835
;    eepromWriteByte(MUX_AES_6_L_ADD, muxAes6User[0]); 
	lds R18,_muxAes6User
	ldi R16,90
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 836
;    eepromWriteByte(MUX_AES_6_R_ADD, muxAes6User[1]); 
	lds R18,_muxAes6User+1
	ldi R16,91
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 837
;    eepromWriteByte(MUX_AES_7_L_ADD, muxAes7User[0]); 
	lds R18,_muxAes7User
	ldi R16,92
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 838
;    eepromWriteByte(MUX_AES_7_R_ADD, muxAes7User[1]); 
	lds R18,_muxAes7User+1
	ldi R16,93
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 839
;    eepromWriteByte(MUX_AES_8_L_ADD, muxAes8User[0]); 
	lds R18,_muxAes8User
	ldi R16,94
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 840
;    eepromWriteByte(MUX_AES_8_R_ADD, muxAes8User[1]);
	lds R18,_muxAes8User+1
	ldi R16,95
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 841
;    eepromWriteByte(DEFAULT_ROUT_ADD, defaultRoutingButton); 
	lds R18,_defaultRoutingButton
	ldi R16,96
	ldi R17,0
	xcall _eepromWriteByte
	.dbline -2
L137:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc s saveDtsUpmixSettingsToEE _saveDtsUpmixSettingsToEE fV
	.even
_saveDtsUpmixSettingsToEE:
	.dbline -1
	.dbline 870
; #endif    
; //   cprintf("audio routing settings saved\n");
; }
; 
; /**
;  * write dolby settings to EEProm 
;  */
; #ifdef DOLBY_DECODER 
; static void saveDolbySettingsToEE(void)
; {
;    eepromWriteByte(SYNC_WORD_ADD, 0xAA);
;    eepromWriteByte(DIAL_NORM_ADD, dialnormSetting);
;    eepromWriteByte(DOLBY_SEL_ADD, dolbySelector);
; #ifdef COMP_ROUT   
;    eepromWriteByte(DB_IN_1_L_ADD, dboardIn1User[0]);
;    eepromWriteByte(DB_IN_1_R_ADD, dboardIn1User[1]);
;    eepromWriteByte(DEFAULT_DB_IN_ADD, dboardDefaultInputs);
; #endif
; 
; //   cprintf("dolby settings saved\n");
; }
; #endif
; 
; /**
;  *  write the dts upmix settings to EEProm
;  */
; #ifdef DTS_UPMIX
; static void saveDtsUpmixSettingsToEE(void)
; {
	.dbline 871
;    eepromWriteByte(SYNC_WORD_ADD, 0xAA);
	ldi R18,170
	ldi R16,10
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 872
;    eepromWriteByte(DTS_UM_LFE_ADD, dtsUmLfeFunc);
	lds R18,_dtsUmLfeFunc
	ldi R16,33
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 873
;    eepromWriteByte(DTS_UM_OUT_ADD, dtsUmOutMode);
	lds R18,_dtsUmOutMode
	ldi R16,32
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 874
;    eepromWriteByte(DTS_SELECT_ADD, dtsSelector);
	lds R18,_dtsSelector
	ldi R16,31
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 875
;    eepromWriteByte(DTS_UM_LIMITER_ADD, dtsUmOutLimiter);
	lds R18,_dtsUmOutLimiter
	ldi R16,34
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 877
; #ifdef COMP_ROUT   
;    eepromWriteByte(DB_IN_1_L_ADD, dboardIn1User[0]);
	lds R18,_dboardIn1User
	ldi R16,45
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 878
;    eepromWriteByte(DB_IN_1_R_ADD, dboardIn1User[1]);
	lds R18,_dboardIn1User+1
	ldi R16,46
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 879
;    eepromWriteByte(DEFAULT_DB_IN_ADD, dboardDefaultInputs);
	lds R18,_dboardDefaultInputs
	ldi R16,97
	ldi R17,0
	xcall _eepromWriteByte
	.dbline -2
L146:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e initSettings _initSettings fV
	.even
_initSettings::
	xcall push_xgset300C
	.dbline -1
	.dbline 975
; #endif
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
;    eepromWriteByte(DTS_MM_LIMITER_ADD, dtsMmOutLimiter);
; #ifdef COMP_ROUT   
;    eepromWriteByte(DB_IN_1_L_ADD, dboardIn1User[0]);
;    eepromWriteByte(DB_IN_1_R_ADD, dboardIn1User[1]);
;    eepromWriteByte(DB_IN_2_L_ADD, dboardIn2User[0]);
;    eepromWriteByte(DB_IN_2_R_ADD, dboardIn2User[1]);
;    eepromWriteByte(DB_IN_3_L_ADD, dboardIn3User[0]);
;    eepromWriteByte(DB_IN_3_R_ADD, dboardIn3User[1]);
;    eepromWriteByte(DB_IN_4_L_ADD, dboardIn4User[0]);
;    eepromWriteByte(DB_IN_4_R_ADD, dboardIn4User[1]);
;    eepromWriteByte(DEFAULT_DB_IN_ADD, dboardDefaultInputs);
; #endif
; //   cprintf("dts multimerge settings saved\n");
; }
; #endif
; 
; /**
;  *  write the dts nlc settings to EEProm
;  */
; #ifdef DTS_NLC 
; static void saveDtsNlcSettingsToEE(void)
; {
;    eepromWriteByte(SYNC_WORD_ADD, 0xAA);
;    eepromWriteByte(NLC_TARGET_LEVEL_ADD, nlcTargetLevel);
;    eepromWriteByte(NLC_OUTPUT_LEVEL_ADD, nlcOutputMode);
; 
; #ifdef COMP_ROUT   
;    eepromWriteByte(DB_IN_1_L_ADD, dboardIn1User[0]);
;    eepromWriteByte(DB_IN_1_R_ADD, dboardIn1User[1]);
;    eepromWriteByte(DB_IN_2_L_ADD, dboardIn2User[0]);
;    eepromWriteByte(DB_IN_2_R_ADD, dboardIn2User[1]);
;    eepromWriteByte(DB_IN_3_L_ADD, dboardIn3User[0]);
;    eepromWriteByte(DB_IN_3_R_ADD, dboardIn3User[1]);
;    eepromWriteByte(DB_IN_4_L_ADD, dboardIn4User[0]);
;    eepromWriteByte(DB_IN_4_R_ADD, dboardIn4User[1]);
;    eepromWriteByte(DEFAULT_DB_IN_ADD, dboardDefaultInputs);
; #endif
; //   cprintf("dts nlc settings saved\n");
; }
; #endif
; 
; /**
;  *  write the dts nlc user parameters to EEProm
;  */
; #ifdef DTS_NLC 
; static void saveNlcUserParametersToEE(void)
; {
;    unsigned char temp;
;    
;    eepromWriteByte(SYNC_WORD_ADD, 0xAA);
;    eepromWriteByte(DTS_NLC_PRESET_ADD, dtsNlcPreset);
;    if (dtsNlcPreset == 3)
;    {
;       eepromWriteByte(NLC_USER_COR_RATE_ADD, nlcUserCorrectionRatio);
;       eepromWriteByte(NLC_USER_UP_THRSH_ADD, nlcUserUpperThreshold);
;       eepromWriteByte(NLC_USER_LO_THRSH_ADD, nlcUserLowerThreshold);
;       eepromWriteByte(NLC_USER_DEAD_BND_ADD, nlcUserDeadBand);
;       eepromWriteByte(NLC_USER_NOISE_FL_ADD, nlcUserNoiseFloor);
;       eepromWriteByte(NLC_USER_ATTACK_ADD, nlcUserAttackRise);
;       temp = nlcUserReleaseFall >> 8;
;       eepromWriteByte(NLC_USER_RELEASE1_ADD, temp);
;       temp = nlcUserReleaseFall & 0xFF;
;       eepromWriteByte(NLC_USER_RELEASE2_ADD, temp);
;       eepromWriteByte(NLC_USER_FREQ_SHP_ADD, nlcUserFrequencyShaping);
;       eepromWriteByte(NLC_USER_COMP_THR_ADD, nlcUserCompressorThreshold);
;       eepromWriteByte(NLC_USER_COMP_RAT_ADD, nlcUserCompressorRatio);
;    }	  
; //   cprintf("dts nlc settings saved\n");
; }
; #endif
; 
; /*******************************************************************************
;  * Basic functions to manage the settings
;  ******************************************************************************/
; /**
;  *  initialize the settings on bootup
;  */
; void initSettings(void)
; {
	.dbline 976
;    dipSwitch = readSW1();
	xcall _readSW1
	sts _dipSwitch,R16
	.dbline 977
;    dipSwitch2 = readSW2();
	xcall _readSW2
	sts _dipSwitch2,R16
	.dbline 980
; 
;    // switch in OFF position to enable controls
;    dashboardEnabled = ((dipSwitch & BIT7) == 0 ? TRUE : FALSE);
	lds R2,_dipSwitch
	sbrc R2,7
	rjmp L149
X39:
	ldi R20,1
	ldi R21,0
	xjmp L150
L149:
	clr R20
	clr R21
L150:
	sts _dashboardEnabled,R20
	.dbline 981
;    dipsEnabled      = ((dipSwitch & BIT6) == 0 ? TRUE : FALSE);
	lds R2,_dipSwitch
	sbrc R2,6
	rjmp L151
X40:
	ldi R20,1
	ldi R21,0
	xjmp L152
L151:
	clr R20
	clr R21
L152:
	sts _dipsEnabled,R20
	.dbline 983
;    
;    if (dipsEnabled)
	tst R20
	brne X42
	xjmp L153
X42:
X41:
	.dbline 984
;    {
	.dbline 985
;    	  loadUserSettingsFromEE();
	xcall _loadUserSettingsFromEE
	.dbline 986
;       audioGroups     = readAudioGroups(dipSwitch);
	lds R16,_dipSwitch
	xcall _readAudioGroups
	mov R10,R16
	sts _audioGroups,R10
	.dbline 992
; #ifdef DOLBY_DECODER
;       dolbySelector   = readDolbySelector(dipSwitch);
;       dialnormSetting = readDialnorm(dipSwitch);
; #endif
; #ifdef DTS_UPMIX
; 	  dtsUmOutMode	  = readUpmixOutMode(dipSwitch);
	lds R16,_dipSwitch
	xcall _readUpmixOutMode
	mov R10,R16
	sts _dtsUmOutMode,R10
	.dbline 993
; 	  dtsUmLfeFunc	  = readUpmixLfe(dipSwitch); 
	lds R16,_dipSwitch
	xcall _readUpmixLfe
	mov R10,R16
	sts _dtsUmLfeFunc,R10
	.dbline 994
; 	  dtsSelector     = readDtsSelector(dipSwitch2);
	lds R16,_dipSwitch2
	xcall _readDtsSelector
	mov R10,R16
	sts _dtsSelector,R10
	.dbline 1020
; #endif	  
; #ifdef DTS_MULTIMERGE
;       dtsMmOutMode    = readMmOutMode(dipSwitch);
; 	  dtsMmUmLfeCut   = readMmUmLfeCut(dipSwitch);
; 	  dtsMmDmLfeCut   = readMmDmLfeCut(dipSwitch2);
; 	  dtsMmInSource	  = readMmInSource(dipSwitch2);
; #endif
; #ifdef DTS_NLC
; 	  dtsNlcPreset    = readDtsNlcPreset(dipSwitch);
; 	  nlcOutputMode   = readNlcOutputMode(dipSwitch);
; 	  nlcTargetLevel = readNlcTargetLevel(dipSwitch2);  
; 
; 	  updateNlcPresetParams(dtsNlcPreset);
; #endif	  	  
; #ifdef COMP_ROUT
; #ifdef M6205A
;       muxAes1[0] = 0x00;   
;       muxAes1[1] = 0x01;   
;       muxAes2[0] = 0x02;   
;       muxAes2[1] = 0x03;   
;       muxAes3[0] = 0x04;   
;       muxAes3[1] = 0x05;   
;       muxAes4[0] = 0x06;   
;       muxAes4[1] = 0x07;   
; #else
;       muxAes1[0] = 0x18;   
	ldi R24,24
	sts _muxAes1,R24
	.dbline 1021
;       muxAes1[1] = 0x19;   
	ldi R24,25
	sts _muxAes1+1,R24
	.dbline 1022
;       muxAes2[0] = 0x1A;   
	ldi R24,26
	sts _muxAes2,R24
	.dbline 1023
;       muxAes2[1] = 0x1B;   
	ldi R24,27
	sts _muxAes2+1,R24
	.dbline 1024
;       muxAes3[0] = 0x1C;   
	ldi R24,28
	sts _muxAes3,R24
	.dbline 1025
;       muxAes3[1] = 0x1D;   
	ldi R24,29
	sts _muxAes3+1,R24
	.dbline 1026
;       muxAes4[0] = 0x1E;   
	ldi R24,30
	sts _muxAes4,R24
	.dbline 1027
;       muxAes4[1] = 0x1F;   
	ldi R24,31
	sts _muxAes4+1,R24
	.dbline 1029
; #ifdef DTS_UPMIX
; 	  muxAes4[0] = 0x06;
	ldi R24,6
	sts _muxAes4,R24
	.dbline 1030
; 	  muxAes4[1] = 0x07;
	ldi R24,7
	sts _muxAes4+1,R24
	.dbline 1033
; #endif
; #endif
;       muxAes5[0] = 0x08;   
	ldi R24,8
	sts _muxAes5,R24
	.dbline 1034
;       muxAes5[1] = 0x09;   
	ldi R24,9
	sts _muxAes5+1,R24
	.dbline 1035
;       muxAes6[0] = 0x0A;   
	ldi R24,10
	sts _muxAes6,R24
	.dbline 1036
;       muxAes6[1] = 0x0B;   
	ldi R24,11
	sts _muxAes6+1,R24
	.dbline 1037
;       muxAes7[0] = 0x0C;   
	ldi R24,12
	sts _muxAes7,R24
	.dbline 1038
;       muxAes7[1] = 0x0D;   
	ldi R24,13
	sts _muxAes7+1,R24
	.dbline 1039
;       muxAes8[0] = 0x0E;   
	ldi R24,14
	sts _muxAes8,R24
	.dbline 1040
;       muxAes8[1] = 0x0F;   
	ldi R24,15
	sts _muxAes8+1,R24
	.dbline 1042
; 
;       dboardIn1[0] = 0x00;
	clr R2
	sts _dboardIn1,R2
	.dbline 1043
; 	  dboardIn1[1] = 0x01;
	ldi R24,1
	sts _dboardIn1+1,R24
	.dbline 1044
; 	  dboardIn2[0] = 0x02;
	ldi R24,2
	sts _dboardIn2,R24
	.dbline 1045
; 	  dboardIn2[1] = 0x03;
	ldi R24,3
	sts _dboardIn2+1,R24
	.dbline 1046
; 	  dboardIn3[0] = 0x04;
	ldi R24,4
	sts _dboardIn3,R24
	.dbline 1047
; 	  dboardIn3[1] = 0x05;
	ldi R24,5
	sts _dboardIn3+1,R24
	.dbline 1048
; 	  dboardIn4[0] = 0x06;
	ldi R24,6
	sts _dboardIn4,R24
	.dbline 1049
; 	  dboardIn4[1] = 0x07;
	ldi R24,7
	sts _dboardIn4+1,R24
	.dbline 1051
; #endif
;    }
	xjmp L154
L153:
	.dbline 1053
;    else
;    {
	.dbline 1054
;       loadSettingsFromEE(); 
	xcall _loadSettingsFromEE
	.dbline 1055
;    }
L154:
	.dbline -2
L148:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbend
	.dbfunc e isDashboardControlEnabled _isDashboardControlEnabled fc
	.even
_isDashboardControlEnabled::
	.dbline -1
	.dbline 1064
; 
;    //settingsInit = TRUE; //not used anymore
; }
; 
; /**
;  * return true is remote control is turned on
;  */
; boolean isDashboardControlEnabled()
; {
	.dbline 1065
;    return dashboardEnabled;
	lds R16,_dashboardEnabled
	.dbline -2
L168:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e initRouting _initRouting fV
;          dipEn -> R10
;            dip -> R10
	.even
_initRouting::
	xcall push_xgset300C
	.dbline -1
	.dbline 1074
; }
; 
; /**
;  * initialize the routing state (custom routing or default routing)
;  * in order to select the correct set of parameters for dashboard
;  */
; #ifdef COMP_ROUT
; void initRouting(void)
; {
	.dbline 1078
;    uint8 dip;
;    uint8 dipEn;
;    
;    dip = readSW1();
	xcall _readSW1
	mov R10,R16
	.dbline 1080
; 
;    dipEn = ((dip & BIT6) == 0 ? TRUE : FALSE);
	sbrc R16,6
	rjmp L170
X43:
	ldi R20,1
	ldi R21,0
	xjmp L171
L170:
	clr R20
	clr R21
L171:
	mov R10,R20
	.dbline 1082
;    
;    if (!dipEn)
	tst R20
	brne L172
X44:
	.dbline 1083
;    {
	.dbline 1084
;       if (eepromReadByte(10) == 0xAA)
	ldi R16,10
	ldi R17,0
	xcall _eepromReadByte
	cpi R16,170
	brne L174
X45:
	.dbline 1085
;       {
	.dbline 1086
; 	     defaultRoutingButton = eepromReadByte(DEFAULT_ROUT_ADD) & 0x01;
	ldi R16,96
	ldi R17,0
	xcall _eepromReadByte
	mov R20,R16
	mov R24,R20
	andi R24,1
	sts _defaultRoutingButton,R24
	.dbline 1087
; 	  	 dboardDefaultInputs = eepromReadByte(DEFAULT_DB_IN_ADD) & 0x01;
	ldi R16,97
	ldi R17,0
	xcall _eepromReadByte
	mov R20,R16
	mov R24,R20
	andi R24,1
	sts _dboardDefaultInputs,R24
	.dbline 1088
;       }
	xjmp L173
L174:
	.dbline 1090
; 	  else
; 	  {
	.dbline 1091
; 	     defaultRoutingButton = 0x01;
	ldi R24,1
	sts _defaultRoutingButton,R24
	.dbline 1092
; 	  	 dboardDefaultInputs = 0x01;
	sts _dboardDefaultInputs,R24
	.dbline 1093
; 	  }
	.dbline 1094
;    }
	xjmp L173
L172:
	.dbline 1096
;    else
;    {
	.dbline 1097
;       defaultRoutingButton = 0x01;
	ldi R24,1
	sts _defaultRoutingButton,R24
	.dbline 1098
; 	  dboardDefaultInputs = 0x01;
	sts _dboardDefaultInputs,R24
	.dbline 1099
;    }
L173:
	.dbline -2
L169:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r dipEn 10 c
	.dbsym r dip 10 c
	.dbend
	.dbfunc e saveAllSettings _saveAllSettings fV
	.even
_saveAllSettings::
	.dbline -1
	.dbline 1108
; }
; #endif		    
; 
; /**
;  * save the current settings
;  * 
;  */
; void saveAllSettings(void)
; {
	.dbline -2
L176:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e initDtsBoard _initDtsBoard fc
	.even
_initDtsBoard::
	st -y,R10
	st -y,R11
	sbiw R28,2
	.dbline -1
	.dbline 1119
; //   if (settingsInit)
; //      saveSettingsToEE();
; }
; 
; /**
;  * initialize the settings of the dts board
;  */
; #ifndef M6205A
; #ifndef DOLBY_DECODER
; uint8 initDtsBoard(void)
; {
	.dbline 1121
;    //cprintf("reading model number\n");
;    if (!readDtsModelNo())
	xcall _readDtsModelNo
	tst R16
	brne L178
X46:
	.dbline 1122
;    {
	.dbline 1124
;       //cprintf("model number unsuccessful\n");
; 	  return FALSE;
	clr R16
	xjmp L177
L178:
	.dbline 1127
;    }
;    else
;    {
	.dbline 1129
;       //cprintf("model number successful\n");
;       reportParamValue(OID_DTS_MODEL_NO);
	ldi R16,3841
	ldi R17,15
	xcall _reportParamValue
	.dbline 1130
;    }
	.dbline 1132
; 
;    wait(60000);
	ldi R16,60000
	ldi R17,234
	xcall _wait
	.dbline 1135
; 
;    //cprintf("reading serial number\n");
;    if (!readDtsSerialNo())
	xcall _readDtsSerialNo
	tst R16
	brne L180
X47:
	.dbline 1136
;    {
	.dbline 1138
;       //cprintf("serial number unsuccessful\n");
; 	  return FALSE;
	clr R16
	xjmp L177
L180:
	.dbline 1141
;    }
;    else
;    {
	.dbline 1143
;       //cprintf("serial number successful\n");
;       reportParamValue(OID_DTS_SERIAL_NO);
	ldi R16,3842
	ldi R17,15
	xcall _reportParamValue
	.dbline 1144
;    }
	.dbline 1146
; 
;    wait(60000);
	ldi R16,60000
	ldi R17,234
	xcall _wait
	.dbline 1149
; 
;    //cprintf("reading hardware revision\n");
;    if (!readDtsHardwareRev())
	xcall _readDtsHardwareRev
	mov R10,R16
	tst R16
	brne L182
X48:
	.dbline 1150
;    {
	.dbline 1152
;       //cprintf("hardware revision unsuccessful\n");
; 	  return FALSE;
	clr R16
	xjmp L177
L182:
	.dbline 1155
;    }
;    else
;    {
	.dbline 1157
;       //cprintf("hardware revision successful\n");
;       reportParamValue(OID_DTS_HARDWARE_REV);
	ldi R16,3843
	ldi R17,15
	xcall _reportParamValue
	.dbline 1158
;    }
	.dbline 1160
; 
;    wait(60000);
	ldi R16,60000
	ldi R17,234
	xcall _wait
	.dbline 1163
; 
;    //cprintf("reading firmware revision\n");
;    if (!readDtsFirmwareRev())
	xcall _readDtsFirmwareRev
	mov R10,R16
	tst R16
	brne L184
X49:
	.dbline 1164
;    {
	.dbline 1166
;       //cprintf("firmware revision unsuccessful\n");
; 	  return FALSE;
	clr R16
	xjmp L177
L184:
	.dbline 1169
;    }
;    else
;    {
	.dbline 1171
;       //cprintf("firmware revision successful\n");
;       reportParamValue(OID_DTS_FIRMWARE_REV);
	ldi R16,3844
	ldi R17,15
	xcall _reportParamValue
	.dbline 1172
;    }
	.dbline 1174
; 
;    wait(60000);
	ldi R16,60000
	ldi R17,234
	xcall _wait
	.dbline 1177
; 
;    //cprintf("reading dts alg revision\n");
;    if (!readDtsAlgorithmRev())
	xcall _readDtsAlgorithmRev
	mov R10,R16
	tst R16
	brne L186
X50:
	.dbline 1178
;    {
	.dbline 1180
;       //cprintf("dts alg revision unsuccessful\n");
; 	  return FALSE;
	clr R16
	xjmp L177
L186:
	.dbline 1183
;    }
;    else
;    {
	.dbline 1185
;       //cprintf("dts alg revision successful\n");
;       reportParamValue(OID_DTS_ALGORITHM_REV);
	ldi R16,3845
	ldi R17,15
	xcall _reportParamValue
	.dbline 1186
;    }
	.dbline 1188
; 
;    wait(60000);
	ldi R16,60000
	ldi R17,234
	xcall _wait
	.dbline 1191
; 
; #ifdef DTS_UPMIX   
;    if (!Set_OutputMode (0x01, dtsUmOutMode))
	lds R2,_dtsUmOutMode
	clr R3
	clr R4
	clr R5
	std y+0,R4
	std y+1,R5
	movw R18,R2
	ldi R16,1
	xcall _Set_OutputMode
	movw R10,R16
	cpi R16,0
	cpc R16,R17
	brne L188
X51:
	.dbline 1192
;    {     
	.dbline 1194
;       //result = FALSE;
; 	  return FALSE;
	clr R16
	xjmp L177
L188:
	.dbline 1197
;    }
;    
;    wait(60000);
	ldi R16,60000
	ldi R17,234
	xcall _wait
	.dbline 1199
; 
;    if (!Set_LfeMode (0x01, dtsUmLfeFunc))
	lds R2,_dtsUmLfeFunc
	clr R3
	clr R4
	clr R5
	std y+0,R4
	std y+1,R5
	movw R18,R2
	ldi R16,1
	xcall _Set_LfeMode
	movw R10,R16
	cpi R16,0
	cpc R16,R17
	brne L190
X52:
	.dbline 1201
; //      result = FALSE;
;       return FALSE;
	clr R16
	xjmp L177
L190:
	.dbline 1203
; 
;    wait(60000);
	ldi R16,60000
	ldi R17,234
	xcall _wait
	.dbline 1206
; 
; //   if (!Set_OutputLimiter(0x01, dtsUmOutLimiter))
;    if (!Set_OutputLimiter(0x01, 1))
	ldi R24,1
	ldi R25,0
	ldi R26,0
	ldi R27,0
	std y+0,R26
	std y+1,R27
	movw R18,R24
	ldi R16,1
	xcall _Set_OutputLimiter
	movw R10,R16
	cpi R16,0
	cpc R16,R17
	brne L192
X53:
	.dbline 1208
; //      result = FALSE;
;       return FALSE;
	clr R16
	xjmp L177
L192:
	.dbline 1314
; 	  
; #endif
; 
; #ifdef DTS_MULTIMERGE
;    if (!Set_OutputMode (0x04, dtsMmOutMode))
; //      result = FALSE;
;       return FALSE;
;    
;    wait(60000);
; 
;    if (!Set_MMR_UM_OutputLFECutoff (0x04, dtsMmUmLfeCut))
; //      result = FALSE;
;       return FALSE;
; 	  
;    wait(60000);
;    
;    if (!Set_MMR_DM_OutputLFECutoff (0x04, dtsMmDmLfeCut))
; //      result = FALSE;
;       return FALSE;
; 
;    wait(60000);
; 
;    if (!Set_InputSource(0x04, dtsMmInSource))
; //      result = FALSE;
;       return FALSE;
; 
;    wait(60000);
; 
; //   if (!Set_MM_EnableMultiFinalLimiter(0x04, dtsMmOutLimiter))
;    if (!Set_MM_EnableMultiFinalLimiter(0x04, 1))
; //      result = FALSE;
;       return FALSE;
; 
; #endif   
; 
; #ifdef DTS_NLC
; 
;    //cprintf("setting user params\n");
;    if (!Set_NLC_UserParams(0x05, nlcTargetLevel))
;    {
;       //cprintf("user params\n");
;       //cprintf("user params unsuccessful\n");
; 	  return FALSE;
;    }
;    else
;    {
;       //cprintf("user params successful\n");
;    }
;    wait(60000);
; 
;    //cprintf("setting preset mode\n");
;    if (!Set_NLC_Preset(0x05, dtsNlcPreset))
;    {
;       //cprintf("preset\n");
;       //cprintf("preset unsuccessful\n");
; 	  return FALSE;
;    }
;    else
;    {
;       //cprintf("preset successful\n");
;    }
; 
;    wait(60000);
; 
;    //cprintf("setting target level mode\n");
;    if (!Set_NLC_TargetLevel(0x05, dtsNlcPreset, nlcTargetLevel))
;    {
;       //cprintf("target level\n");
;       //cprintf("target level unsuccessful\n");
; 	  return FALSE;
;    }
;    else
;    {
;       //cprintf("target level successful\n");
;    }
; 
;    wait(60000);
;    
;    //cprintf("setting output mode\n");
;    if (!Set_NLC_OutMode(0x05, nlcOutputMode))
;    {
;       //cprintf("output mode\n");
;       //cprintf("output mode unsuccessful\n");
; 	  return FALSE;
;    }
;    else
;    {
;       //cprintf("output mode successful\n");
;    }
; 
;    wait(60000);
; 
;    //cprintf("setting aux output mode\n");
;    if (!Set_NLC_AuxOutMode(0x05, nlcOutputMode))
;    {
;       //cprintf("aux output mode\n");
;       //cprintf("aux output mode unsuccessful\n");
; 	  return FALSE;
;    }
;    else
;    {
;       //cprintf("aux output mode successful\n");
;    }
; #endif
; 
;    return TRUE;
	ldi R16,1
	.dbline -2
L177:
	.dbline 0 ; func end
	adiw R28,2
	ld R11,y+
	ld R10,y+
	ret
	.dbend
	.dbfunc e getAudioGroups _getAudioGroups fI
	.even
_getAudioGroups::
	.dbline -1
	.dbline 1326
; }
; #endif 
; #endif
; /*******************************************************************************
;  * External get and set functions (used by Dashboard params)
;  ******************************************************************************/
; 
; /**
;  * return the audio group setting
;  */
; int getAudioGroups(void)
; {
	.dbline 1327
;    return audioGroups;
	lds R16,_audioGroups
	clr R17
	.dbline -2
L194:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setAudioGroups _setAudioGroups fV
;          group -> R16,R17
	.even
_setAudioGroups::
	.dbline -1
	.dbline 1334
; }
; 
; /**
;  * set the audio group setting
;  */
; void setAudioGroups(int group)
; {
	.dbline 1335
;    if (dashboardEnabled)
	lds R2,_dashboardEnabled
	tst R2
	breq L196
X54:
	.dbline 1336
;    {
	.dbline 1337
;       audioGroups = group;
	sts _audioGroups,R16
	.dbline 1416
; 	  
; //Ali-Add Test Start
; //#define TEST_FOR_ALARM
; 
; #ifdef TEST_FOR_ALARM
; 	  if (audioGroups == 1)
; 	     cardAlarm = 0;
; 	  else if (audioGroups == 3)
; 	     cardAlarm = 1;
; 		 
; 	  reportParamValue(OID_CARD_ALARM_PARAM);	 
; #endif
; //#define JUST_FOR_TEST	  
; #ifdef JUST_FOR_TEST
;       if (audioGroups == 1)
; 	  {
; 	     /*float temp = 0;
; 		 uint8 temp2[4];
; 		 temp2[0] = 0x00;
; 		 temp2[1] = 0x00;
; 		 temp2[2] = 0x80;
; 		 temp2[3] = 0xBF;
; 		 
; 		 memcpy(&temp, temp2, 4);//*/
; 	     
; 	     /*cprintf("5.1 short average = %f\n", temp);//*/
; 		 if (Get_NLC_InShortAvg (0x05, &nlcInShortAvg))
; 		    cprintf("5.1 in short average = %f\n", nlcInShortAvg);
; 		 wait(6000);
; 		 
; 		 if (Get_NLC_InTruePeak (0x05, &nlcInTruePeak))
; 		    cprintf("5.1 in true peak = %f\n", nlcInTruePeak);
; 		 wait(6000);
; 		 
; 		 if (Get_NLC_OutShortAvg (0x05, &nlcOutShortAvg))
; 		    cprintf("5.1 out short average = %f\n", nlcOutShortAvg);
; 		 wait(6000);
; 		 
; 		 if (Get_NLC_OutTruePeak (0x05, &nlcOutTruePeak))
; 		    cprintf("5.1 out true peak = %f\n", nlcOutTruePeak);
; 		 wait(6000);
; 		 
; 		 if (Get_NLC_OutCorrection (0x05, &nlcOutCorrection))
; 		    cprintf("5.1 Correction = %f\n", nlcOutCorrection);
; 		 wait(6000);
; 		 
; 		 if (Get_NLC_OutCompression (0x05, &nlcOutCompression))
; 		    cprintf("5.1 Compression = %f\n", nlcOutCompression);
; 		 wait(6000);
; 		 
; 		 if (Get_NLC_AuxInShortAvg (0x05, &nlcAuxInShortAvg))
; 		    cprintf("2.0 in short average = %f\n", nlcAuxInShortAvg);
; 		 wait(6000);
; 		 
; 		 if (Get_NLC_AuxInTruePeak (0x05, &nlcAuxInTruePeak))
; 		    cprintf("2.0 in true peak = %f\n", nlcAuxInTruePeak);
; 		 wait(6000);
; 		 
; 		 if (Get_NLC_AuxOutShortAvg (0x05, &nlcAuxOutShortAvg))
; 		    cprintf("2.0 out short average = %f\n", nlcAuxOutShortAvg);
; 		 wait(6000);
; 		 
; 		 if (Get_NLC_AuxOutTruePeak (0x05, &nlcAuxOutTruePeak))
; 		    cprintf("2.0 out true peak = %f\n", nlcAuxOutTruePeak);
; 		 wait(6000);
; 		 
; 		 if (Get_NLC_AuxOutCorrection (0x05, &nlcAuxOutCorrection))
; 		    cprintf("2.0 Correction = %f\n", nlcAuxOutCorrection);
; 		 wait(6000);
; 		 
; 		 if (Get_NLC_OutCompression (0x05, &nlcOutCompression))
; 		    cprintf("2.0 Compression = %f\n", nlcOutCompression);
; 		 wait(6000);
; 		 
; 		 Get_NLC_Status(0x05);//*/
; 	  }
; #endif	  
; //Ali-Add Test End
;    }
L196:
	.dbline -2
L195:
	.dbline 0 ; func end
	ret
	.dbsym r group 16 I
	.dbend
	.dbfunc e setAudioRoutSave _setAudioRoutSave fV
;              s -> R20,R21
	.even
_setAudioRoutSave::
	st -y,R20
	st -y,R21
	movw R20,R16
	.dbline -1
	.dbline 1423
; }
; 
; /*
;  * saves the audio routing settings 
;  */ 
; void setAudioRoutSave(int s)
; {
	.dbline 1424
;    if (dashboardEnabled)
	lds R2,_dashboardEnabled
	tst R2
	breq L199
X55:
	.dbline 1425
;    {
	.dbline 1426
;       if (s == 1)
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	brne L201
X56:
	.dbline 1427
;          saveRoutSettingsToEE();
	xcall _saveRoutSettingsToEE
L201:
	.dbline 1428
;    }
L199:
	.dbline -2
L198:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r s 20 I
	.dbend
	.dbfunc e getMuxAes1 _getMuxAes1 fI
;             ix -> R16,R17
	.even
_getMuxAes1::
	.dbline -1
	.dbline 1436
; }   
; 
; /**
;  * return mux aes1 value
;  */
; #ifdef COMP_ROUT 
; int getMuxAes1(int ix)
; {
	.dbline 1437
;    return muxAes1[ix];
	ldi R24,<_muxAes1
	ldi R25,>_muxAes1
	movw R30,R16
	add R30,R24
	adc R31,R25
	ldd R16,z+0
	clr R17
	.dbline -2
L203:
	.dbline 0 ; func end
	ret
	.dbsym r ix 16 I
	.dbend
	.dbfunc e setMuxAes1 _setMuxAes1 fV
;            mux -> R10,R11
;             ix -> R12,R13
	.even
_setMuxAes1::
	xcall push_xgset003C
	movw R10,R18
	movw R12,R16
	.dbline -1
	.dbline 1446
; }
; #endif
; 
; /**
;  * set mux aes1 value
;  */
; #ifdef COMP_ROUT 
; void setMuxAes1(int ix, int mux)
; {
	.dbline 1447
;    if (dashboardEnabled)
	lds R2,_dashboardEnabled
	tst R2
	breq L205
X57:
	.dbline 1448
;    {
	.dbline 1449
;       muxAes1User[ix] = mux;
	ldi R24,<_muxAes1User
	ldi R25,>_muxAes1User
	movw R30,R12
	add R30,R24
	adc R31,R25
	std z+0,R10
	.dbline 1450
;       muxAes1[ix] = mux;
	ldi R24,<_muxAes1
	ldi R25,>_muxAes1
	movw R30,R12
	add R30,R24
	adc R31,R25
	std z+0,R10
	.dbline 1452
; 
;       writeMuxAudio2FPGA();
	xcall _writeMuxAudio2FPGA
	.dbline 1453
;    }	  
L205:
	.dbline -2
L204:
	.dbline 0 ; func end
	xjmp pop_xgset003C
	.dbsym r mux 10 I
	.dbsym r ix 12 I
	.dbend
	.dbfunc e getMuxAes2 _getMuxAes2 fI
;             ix -> R16,R17
	.even
_getMuxAes2::
	.dbline -1
	.dbline 1462
; }
; #endif
; 
; /**
;  * return mux aes2 value
;  */
; #ifdef COMP_ROUT 
; int getMuxAes2(int ix)
; {
	.dbline 1463
;    return muxAes2[ix];
	ldi R24,<_muxAes2
	ldi R25,>_muxAes2
	movw R30,R16
	add R30,R24
	adc R31,R25
	ldd R16,z+0
	clr R17
	.dbline -2
L207:
	.dbline 0 ; func end
	ret
	.dbsym r ix 16 I
	.dbend
	.dbfunc e setMuxAes2 _setMuxAes2 fV
;            mux -> R10,R11
;             ix -> R12,R13
	.even
_setMuxAes2::
	xcall push_xgset003C
	movw R10,R18
	movw R12,R16
	.dbline -1
	.dbline 1472
; }
; #endif
; 
; /**
;  * set mux aes2 value
;  */
; #ifdef COMP_ROUT 
; void setMuxAes2(int ix, int mux)
; {
	.dbline 1473
;    if (dashboardEnabled)
	lds R2,_dashboardEnabled
	tst R2
	breq L209
X58:
	.dbline 1474
;    {
	.dbline 1475
;       muxAes2User[ix] = mux;
	ldi R24,<_muxAes2User
	ldi R25,>_muxAes2User
	movw R30,R12
	add R30,R24
	adc R31,R25
	std z+0,R10
	.dbline 1476
;       muxAes2[ix] = mux;
	ldi R24,<_muxAes2
	ldi R25,>_muxAes2
	movw R30,R12
	add R30,R24
	adc R31,R25
	std z+0,R10
	.dbline 1478
; 
;       writeMuxAudio2FPGA();
	xcall _writeMuxAudio2FPGA
	.dbline 1479
;    }
L209:
	.dbline -2
L208:
	.dbline 0 ; func end
	xjmp pop_xgset003C
	.dbsym r mux 10 I
	.dbsym r ix 12 I
	.dbend
	.dbfunc e getMuxAes3 _getMuxAes3 fI
;             ix -> R16,R17
	.even
_getMuxAes3::
	.dbline -1
	.dbline 1488
; }
; #endif
; 
; /**
;  * return mux aes3 value
;  */
; #ifdef COMP_ROUT 
; int getMuxAes3(int ix)
; {
	.dbline 1489
;    return muxAes3[ix];
	ldi R24,<_muxAes3
	ldi R25,>_muxAes3
	movw R30,R16
	add R30,R24
	adc R31,R25
	ldd R16,z+0
	clr R17
	.dbline -2
L211:
	.dbline 0 ; func end
	ret
	.dbsym r ix 16 I
	.dbend
	.dbfunc e setMuxAes3 _setMuxAes3 fV
;            mux -> R10,R11
;             ix -> R12,R13
	.even
_setMuxAes3::
	xcall push_xgset003C
	movw R10,R18
	movw R12,R16
	.dbline -1
	.dbline 1498
; }
; #endif
; 
; /**
;  * set mux aes3 value
;  */
; #ifdef COMP_ROUT 
; void setMuxAes3(int ix, int mux)
; {
	.dbline 1499
;    if (dashboardEnabled)
	lds R2,_dashboardEnabled
	tst R2
	breq L213
X59:
	.dbline 1500
;    {
	.dbline 1501
;       muxAes3User[ix] = mux;
	ldi R24,<_muxAes3User
	ldi R25,>_muxAes3User
	movw R30,R12
	add R30,R24
	adc R31,R25
	std z+0,R10
	.dbline 1502
;       muxAes3[ix] = mux;
	ldi R24,<_muxAes3
	ldi R25,>_muxAes3
	movw R30,R12
	add R30,R24
	adc R31,R25
	std z+0,R10
	.dbline 1504
; 
;       writeMuxAudio2FPGA();
	xcall _writeMuxAudio2FPGA
	.dbline 1505
;    }
L213:
	.dbline -2
L212:
	.dbline 0 ; func end
	xjmp pop_xgset003C
	.dbsym r mux 10 I
	.dbsym r ix 12 I
	.dbend
	.dbfunc e getMuxAes4 _getMuxAes4 fI
;             ix -> R16,R17
	.even
_getMuxAes4::
	.dbline -1
	.dbline 1514
; }
; #endif
; 
; /**
;  * return mux aes4 value
;  */
; #ifdef COMP_ROUT 
; int getMuxAes4(int ix)
; {
	.dbline 1515
;    return muxAes4[ix];
	ldi R24,<_muxAes4
	ldi R25,>_muxAes4
	movw R30,R16
	add R30,R24
	adc R31,R25
	ldd R16,z+0
	clr R17
	.dbline -2
L215:
	.dbline 0 ; func end
	ret
	.dbsym r ix 16 I
	.dbend
	.dbfunc e setMuxAes4 _setMuxAes4 fV
;            mux -> R10,R11
;             ix -> R12,R13
	.even
_setMuxAes4::
	xcall push_xgset003C
	movw R10,R18
	movw R12,R16
	.dbline -1
	.dbline 1524
; }
; #endif
; 
; /**
;  * set mux aes4 value
;  */
; #ifdef COMP_ROUT 
; void setMuxAes4(int ix, int mux)
; {
	.dbline 1525
;    if (dashboardEnabled)
	lds R2,_dashboardEnabled
	tst R2
	breq L217
X60:
	.dbline 1526
;    {
	.dbline 1527
;       muxAes4User[ix] = mux;
	ldi R24,<_muxAes4User
	ldi R25,>_muxAes4User
	movw R30,R12
	add R30,R24
	adc R31,R25
	std z+0,R10
	.dbline 1528
;       muxAes4[ix] = mux;
	ldi R24,<_muxAes4
	ldi R25,>_muxAes4
	movw R30,R12
	add R30,R24
	adc R31,R25
	std z+0,R10
	.dbline 1530
; 
;       writeMuxAudio2FPGA();
	xcall _writeMuxAudio2FPGA
	.dbline 1531
;    }
L217:
	.dbline -2
L216:
	.dbline 0 ; func end
	xjmp pop_xgset003C
	.dbsym r mux 10 I
	.dbsym r ix 12 I
	.dbend
	.dbfunc e getMuxAes5 _getMuxAes5 fI
;             ix -> R16,R17
	.even
_getMuxAes5::
	.dbline -1
	.dbline 1540
; }   
; #endif
; 
; /**
;  * return mux aes5 value
;  */
; #ifdef COMP_ROUT 
; int getMuxAes5(int ix)
; {
	.dbline 1541
;    return muxAes5[ix];
	ldi R24,<_muxAes5
	ldi R25,>_muxAes5
	movw R30,R16
	add R30,R24
	adc R31,R25
	ldd R16,z+0
	clr R17
	.dbline -2
L219:
	.dbline 0 ; func end
	ret
	.dbsym r ix 16 I
	.dbend
	.dbfunc e setMuxAes5 _setMuxAes5 fV
;            mux -> R10,R11
;             ix -> R12,R13
	.even
_setMuxAes5::
	xcall push_xgset003C
	movw R10,R18
	movw R12,R16
	.dbline -1
	.dbline 1550
; }
; #endif
; 
; /**
;  * set mux aes5 value
;  */
; #ifdef COMP_ROUT 
; void setMuxAes5(int ix, int mux)
; {
	.dbline 1551
;    if (dashboardEnabled)
	lds R2,_dashboardEnabled
	tst R2
	breq L221
X61:
	.dbline 1552
;    {
	.dbline 1553
;       muxAes5User[ix] = mux;
	ldi R24,<_muxAes5User
	ldi R25,>_muxAes5User
	movw R30,R12
	add R30,R24
	adc R31,R25
	std z+0,R10
	.dbline 1554
;       muxAes5[ix] = mux;
	ldi R24,<_muxAes5
	ldi R25,>_muxAes5
	movw R30,R12
	add R30,R24
	adc R31,R25
	std z+0,R10
	.dbline 1556
; 
;       writeMuxAudio2FPGA();
	xcall _writeMuxAudio2FPGA
	.dbline 1557
;    }
L221:
	.dbline -2
L220:
	.dbline 0 ; func end
	xjmp pop_xgset003C
	.dbsym r mux 10 I
	.dbsym r ix 12 I
	.dbend
	.dbfunc e getMuxAes6 _getMuxAes6 fI
;             ix -> R16,R17
	.even
_getMuxAes6::
	.dbline -1
	.dbline 1566
; }
; #endif
; 
; /**
;  * return mux aes6 value
;  */
; #ifdef COMP_ROUT 
; int getMuxAes6(int ix)
; {
	.dbline 1567
;    return muxAes6[ix];
	ldi R24,<_muxAes6
	ldi R25,>_muxAes6
	movw R30,R16
	add R30,R24
	adc R31,R25
	ldd R16,z+0
	clr R17
	.dbline -2
L223:
	.dbline 0 ; func end
	ret
	.dbsym r ix 16 I
	.dbend
	.dbfunc e setMuxAes6 _setMuxAes6 fV
;            mux -> R10,R11
;             ix -> R12,R13
	.even
_setMuxAes6::
	xcall push_xgset003C
	movw R10,R18
	movw R12,R16
	.dbline -1
	.dbline 1576
; }
; #endif
; 
; /**
;  * set mux aes6 value
;  */
; #ifdef COMP_ROUT 
; void setMuxAes6(int ix, int mux)
; {
	.dbline 1577
;    if (dashboardEnabled)
	lds R2,_dashboardEnabled
	tst R2
	breq L225
X62:
	.dbline 1578
;    {
	.dbline 1579
;       muxAes6User[ix] = mux;
	ldi R24,<_muxAes6User
	ldi R25,>_muxAes6User
	movw R30,R12
	add R30,R24
	adc R31,R25
	std z+0,R10
	.dbline 1580
;       muxAes6[ix] = mux;
	ldi R24,<_muxAes6
	ldi R25,>_muxAes6
	movw R30,R12
	add R30,R24
	adc R31,R25
	std z+0,R10
	.dbline 1582
; 
;       writeMuxAudio2FPGA();
	xcall _writeMuxAudio2FPGA
	.dbline 1583
;    }
L225:
	.dbline -2
L224:
	.dbline 0 ; func end
	xjmp pop_xgset003C
	.dbsym r mux 10 I
	.dbsym r ix 12 I
	.dbend
	.dbfunc e getMuxAes7 _getMuxAes7 fI
;             ix -> R16,R17
	.even
_getMuxAes7::
	.dbline -1
	.dbline 1592
; }
; #endif
; 
; /**
;  * return mux aes7 value
;  */
; #ifdef COMP_ROUT 
; int getMuxAes7(int ix)
; {
	.dbline 1593
;    return muxAes7[ix];
	ldi R24,<_muxAes7
	ldi R25,>_muxAes7
	movw R30,R16
	add R30,R24
	adc R31,R25
	ldd R16,z+0
	clr R17
	.dbline -2
L227:
	.dbline 0 ; func end
	ret
	.dbsym r ix 16 I
	.dbend
	.dbfunc e setMuxAes7 _setMuxAes7 fV
;            mux -> R10,R11
;             ix -> R12,R13
	.even
_setMuxAes7::
	xcall push_xgset003C
	movw R10,R18
	movw R12,R16
	.dbline -1
	.dbline 1602
; }
; #endif
; 
; /**
;  * set mux aes7 value
;  */
; #ifdef COMP_ROUT 
; void setMuxAes7(int ix, int mux)
; {
	.dbline 1603
;    if (dashboardEnabled)
	lds R2,_dashboardEnabled
	tst R2
	breq L229
X63:
	.dbline 1604
;    {
	.dbline 1605
;       muxAes7User[ix] = mux;
	ldi R24,<_muxAes7User
	ldi R25,>_muxAes7User
	movw R30,R12
	add R30,R24
	adc R31,R25
	std z+0,R10
	.dbline 1606
;       muxAes7[ix] = mux;
	ldi R24,<_muxAes7
	ldi R25,>_muxAes7
	movw R30,R12
	add R30,R24
	adc R31,R25
	std z+0,R10
	.dbline 1608
; 
;       writeMuxAudio2FPGA();
	xcall _writeMuxAudio2FPGA
	.dbline 1609
;    }
L229:
	.dbline -2
L228:
	.dbline 0 ; func end
	xjmp pop_xgset003C
	.dbsym r mux 10 I
	.dbsym r ix 12 I
	.dbend
	.dbfunc e getMuxAes8 _getMuxAes8 fI
;             ix -> R16,R17
	.even
_getMuxAes8::
	.dbline -1
	.dbline 1618
; }
; #endif
; 
; /**
;  * return mux aes8 value
;  */
; #ifdef COMP_ROUT 
; int getMuxAes8(int ix)
; {
	.dbline 1619
;    return muxAes8[ix];
	ldi R24,<_muxAes8
	ldi R25,>_muxAes8
	movw R30,R16
	add R30,R24
	adc R31,R25
	ldd R16,z+0
	clr R17
	.dbline -2
L231:
	.dbline 0 ; func end
	ret
	.dbsym r ix 16 I
	.dbend
	.dbfunc e setMuxAes8 _setMuxAes8 fV
;            mux -> R10,R11
;             ix -> R12,R13
	.even
_setMuxAes8::
	xcall push_xgset003C
	movw R10,R18
	movw R12,R16
	.dbline -1
	.dbline 1628
; }
; #endif
; 
; /**
;  * set mux aes8 value
;  */
; #ifdef COMP_ROUT 
; void setMuxAes8(int ix, int mux)
; {
	.dbline 1629
;    if (dashboardEnabled)
	lds R2,_dashboardEnabled
	tst R2
	breq L233
X64:
	.dbline 1630
;    {
	.dbline 1631
;       muxAes8User[ix] = mux;
	ldi R24,<_muxAes8User
	ldi R25,>_muxAes8User
	movw R30,R12
	add R30,R24
	adc R31,R25
	std z+0,R10
	.dbline 1632
;       muxAes8[ix] = mux;
	ldi R24,<_muxAes8
	ldi R25,>_muxAes8
	movw R30,R12
	add R30,R24
	adc R31,R25
	std z+0,R10
	.dbline 1634
; 
;       writeMuxAudio2FPGA();
	xcall _writeMuxAudio2FPGA
	.dbline 1635
;    }
L233:
	.dbline -2
L232:
	.dbline 0 ; func end
	xjmp pop_xgset003C
	.dbsym r mux 10 I
	.dbsym r ix 12 I
	.dbend
	.dbfunc e getDboardIn1 _getDboardIn1 fI
;             ix -> R16,R17
	.even
_getDboardIn1::
	.dbline -1
	.dbline 1644
; }
; #endif
; 
; /**
;  * return dts aes1 input value
;  */
; #ifdef COMP_ROUT 
; int getDboardIn1(int ix)
; {
	.dbline 1645
;    return dboardIn1[ix];
	ldi R24,<_dboardIn1
	ldi R25,>_dboardIn1
	movw R30,R16
	add R30,R24
	adc R31,R25
	ldd R16,z+0
	clr R17
	.dbline -2
L235:
	.dbline 0 ; func end
	ret
	.dbsym r ix 16 I
	.dbend
	.dbfunc e setDboardIn1 _setDboardIn1 fV
;            val -> R10,R11
;             ix -> R12,R13
	.even
_setDboardIn1::
	xcall push_xgset003C
	movw R10,R18
	movw R12,R16
	.dbline -1
	.dbline 1654
; }
; #endif
; 
; /**
;  * set dts aes1 input value
;  */
; #ifdef COMP_ROUT
; void setDboardIn1(int ix, int val)
; {
	.dbline 1655
;    if (dashboardEnabled)
	lds R2,_dashboardEnabled
	tst R2
	breq L237
X65:
	.dbline 1656
;    {
	.dbline 1657
;       dboardIn1User[ix] = val;
	ldi R24,<_dboardIn1User
	ldi R25,>_dboardIn1User
	movw R30,R12
	add R30,R24
	adc R31,R25
	std z+0,R10
	.dbline 1658
;       dboardIn1[ix] = val;
	ldi R24,<_dboardIn1
	ldi R25,>_dboardIn1
	movw R30,R12
	add R30,R24
	adc R31,R25
	std z+0,R10
	.dbline 1660
;    
;       writeDboardInputs2FPGA();
	xcall _writeDboardInputs2FPGA
	.dbline 1661
;    }
L237:
	.dbline -2
L236:
	.dbline 0 ; func end
	xjmp pop_xgset003C
	.dbsym r val 10 I
	.dbsym r ix 12 I
	.dbend
	.dbfunc e getDboardIn2 _getDboardIn2 fI
;             ix -> R16,R17
	.even
_getDboardIn2::
	.dbline -1
	.dbline 1670
; }
; #endif
; 
; /**
;  * return dts aes2 input value
;  */
; #ifdef COMP_ROUT
; int getDboardIn2(int ix)
; {
	.dbline 1671
;    return dboardIn2[ix];
	ldi R24,<_dboardIn2
	ldi R25,>_dboardIn2
	movw R30,R16
	add R30,R24
	adc R31,R25
	ldd R16,z+0
	clr R17
	.dbline -2
L239:
	.dbline 0 ; func end
	ret
	.dbsym r ix 16 I
	.dbend
	.dbfunc e setDboardIn2 _setDboardIn2 fV
;            val -> R10,R11
;             ix -> R12,R13
	.even
_setDboardIn2::
	xcall push_xgset003C
	movw R10,R18
	movw R12,R16
	.dbline -1
	.dbline 1680
; }
; #endif
; 
; /**
;  * set dts aes2 input value
;  */
; #ifdef COMP_ROUT
; void setDboardIn2(int ix, int val)
; {
	.dbline 1681
;    if (dashboardEnabled)
	lds R2,_dashboardEnabled
	tst R2
	breq L241
X66:
	.dbline 1682
;    {
	.dbline 1683
;       dboardIn2User[ix] = val;
	ldi R24,<_dboardIn2User
	ldi R25,>_dboardIn2User
	movw R30,R12
	add R30,R24
	adc R31,R25
	std z+0,R10
	.dbline 1684
;       dboardIn2[ix] = val;
	ldi R24,<_dboardIn2
	ldi R25,>_dboardIn2
	movw R30,R12
	add R30,R24
	adc R31,R25
	std z+0,R10
	.dbline 1686
;    
;       writeDboardInputs2FPGA();
	xcall _writeDboardInputs2FPGA
	.dbline 1687
;    }
L241:
	.dbline -2
L240:
	.dbline 0 ; func end
	xjmp pop_xgset003C
	.dbsym r val 10 I
	.dbsym r ix 12 I
	.dbend
	.dbfunc e getDboardIn3 _getDboardIn3 fI
;             ix -> R16,R17
	.even
_getDboardIn3::
	.dbline -1
	.dbline 1696
; }
; #endif
; 
; /**
;  * return dts aes3 input value
;  */
; #ifdef COMP_ROUT
; int getDboardIn3(int ix)
; {
	.dbline 1697
;    return dboardIn3[ix];
	ldi R24,<_dboardIn3
	ldi R25,>_dboardIn3
	movw R30,R16
	add R30,R24
	adc R31,R25
	ldd R16,z+0
	clr R17
	.dbline -2
L243:
	.dbline 0 ; func end
	ret
	.dbsym r ix 16 I
	.dbend
	.dbfunc e setDboardIn3 _setDboardIn3 fV
;            mux -> R10,R11
;             ix -> R12,R13
	.even
_setDboardIn3::
	xcall push_xgset003C
	movw R10,R18
	movw R12,R16
	.dbline -1
	.dbline 1706
; }
; #endif
; 
; /**
;  * set dts aes3 input value
;  */
; #ifdef COMP_ROUT
; void setDboardIn3(int ix, int mux)
; {
	.dbline 1707
;    if (dashboardEnabled)
	lds R2,_dashboardEnabled
	tst R2
	breq L245
X67:
	.dbline 1708
;    {
	.dbline 1709
;       dboardIn3User[ix] = mux;
	ldi R24,<_dboardIn3User
	ldi R25,>_dboardIn3User
	movw R30,R12
	add R30,R24
	adc R31,R25
	std z+0,R10
	.dbline 1710
;       dboardIn3[ix] = mux;
	ldi R24,<_dboardIn3
	ldi R25,>_dboardIn3
	movw R30,R12
	add R30,R24
	adc R31,R25
	std z+0,R10
	.dbline 1712
;    
;       writeDboardInputs2FPGA();
	xcall _writeDboardInputs2FPGA
	.dbline 1713
;    }
L245:
	.dbline -2
L244:
	.dbline 0 ; func end
	xjmp pop_xgset003C
	.dbsym r mux 10 I
	.dbsym r ix 12 I
	.dbend
	.dbfunc e getDboardIn4 _getDboardIn4 fI
;             ix -> R16,R17
	.even
_getDboardIn4::
	.dbline -1
	.dbline 1722
; }
; #endif
; 
; /**
;  * return dts aes4 input value
;  */
; #ifdef COMP_ROUT
; int getDboardIn4(int ix)
; {
	.dbline 1723
;    return dboardIn4[ix];
	ldi R24,<_dboardIn4
	ldi R25,>_dboardIn4
	movw R30,R16
	add R30,R24
	adc R31,R25
	ldd R16,z+0
	clr R17
	.dbline -2
L247:
	.dbline 0 ; func end
	ret
	.dbsym r ix 16 I
	.dbend
	.dbfunc e setDboardIn4 _setDboardIn4 fV
;            mux -> R10,R11
;             ix -> R12,R13
	.even
_setDboardIn4::
	xcall push_xgset003C
	movw R10,R18
	movw R12,R16
	.dbline -1
	.dbline 1732
; }
; #endif
; 
; /**
;  * set dts aes4 input value
;  */
; #ifdef COMP_ROUT
; void setDboardIn4(int ix, int mux)
; {
	.dbline 1733
;    if (dashboardEnabled)
	lds R2,_dashboardEnabled
	tst R2
	breq L249
X68:
	.dbline 1734
;    {
	.dbline 1735
;       dboardIn4User[ix] = mux;
	ldi R24,<_dboardIn4User
	ldi R25,>_dboardIn4User
	movw R30,R12
	add R30,R24
	adc R31,R25
	std z+0,R10
	.dbline 1736
;       dboardIn4[ix] = mux;
	ldi R24,<_dboardIn4
	ldi R25,>_dboardIn4
	movw R30,R12
	add R30,R24
	adc R31,R25
	std z+0,R10
	.dbline 1738
;    
;       writeDboardInputs2FPGA();
	xcall _writeDboardInputs2FPGA
	.dbline 1739
;    }
L249:
	.dbline -2
L248:
	.dbline 0 ; func end
	xjmp pop_xgset003C
	.dbsym r mux 10 I
	.dbsym r ix 12 I
	.dbend
	.dbfunc e getOutputRoutingState _getOutputRoutingState fI
	.even
_getOutputRoutingState::
	.dbline -1
	.dbline 1748
; }
; #endif
; 
; /**
;  * returns default/custom state of output routing
;  */
; #ifdef COMP_ROUT
; int getOutputRoutingState(void)
; {
	.dbline 1749
;    return defaultRoutingButton;
	lds R16,_defaultRoutingButton
	clr R17
	.dbline -2
L251:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setOutputRoutingState _setOutputRoutingState fV
;            val -> R16,R17
	.even
_setOutputRoutingState::
	.dbline -1
	.dbline 1758
; }
; #endif
; 
; /**
;  * set default/custom state of output routing
;  */
; #ifdef COMP_ROUT
; void setOutputRoutingState(int val)
; {
	.dbline 1759
;    defaultRoutingButton = val;
	sts _defaultRoutingButton,R16
	.dbline -2
L252:
	.dbline 0 ; func end
	ret
	.dbsym r val 16 I
	.dbend
	.dbfunc e getDboardRoutingState _getDboardRoutingState fI
	.even
_getDboardRoutingState::
	.dbline -1
	.dbline 1768
; }
; #endif
; 
; /**
;  * returns default/custom state of dboard input routing
;  */
; #ifdef COMP_ROUT
; int getDboardRoutingState(void)
; {
	.dbline 1769
;    return dboardDefaultInputs;
	lds R16,_dboardDefaultInputs
	clr R17
	.dbline -2
L253:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setDboardRoutingState _setDboardRoutingState fV
;            val -> R16,R17
	.even
_setDboardRoutingState::
	.dbline -1
	.dbline 1778
; }
; #endif
; 
; /**
;  * set default/custom stateof dboard input routing
;  */
; #ifdef COMP_ROUT
; void setDboardRoutingState(int val)
; {
	.dbline 1779
;    dboardDefaultInputs = val;
	sts _dboardDefaultInputs,R16
	.dbline -2
L254:
	.dbline 0 ; func end
	ret
	.dbsym r val 16 I
	.dbend
	.dbfunc e getDtsUmLfeFunc _getDtsUmLfeFunc fI
	.even
_getDtsUmLfeFunc::
	.dbline -1
	.dbline 1848
; }
; #endif
; 
; /**
;  * return the dolby selector setting
;  */
; #ifdef DOLBY_DECODER
; int getDolbySelector(void)
; {
;    return dolbySelector;
; } 
; #endif
; 
; /**
;  * set the dolby selector setting
;  */
; #ifdef DOLBY_DECODER
; void setDolbySelector(int group)
; {
;    if (dashboardEnabled)
;    {
;       dolbySelector = group;
;       
; 	  writeDboardInputs2FPGA();
;    }
; }
; #endif
; 
; /**
;  * return the dialnorm setting
;  */
; #ifdef DOLBY_DECODER
; int getDialnormSetting(void)
; {
;    return dialnormSetting;
; } 
; #endif
; 
; /**
;  * set the dialnorm setting
;  */
; #ifdef DOLBY_DECODER
; void setDialnormSetting(int group)
; {
;    if (dashboardEnabled)
;    {
;       dialnormSetting = group;
;       updateDialnorm();
;    }
; }
; #endif
; 
; /*
;  * saves dolby settings
;  */
; #ifdef DOLBY_DECODER 
; void setDolbySave(int s)
; {
;    if (s == 1)
;       saveDolbySettingsToEE();
; }
; #endif
; 
; /**
;  *  return the dts lfe mode
;  */
; #ifdef DTS_UPMIX
; int getDtsUmLfeFunc(void)
; {
	.dbline 1849
;    return dtsUmLfeFunc;
	lds R16,_dtsUmLfeFunc
	clr R17
	.dbline -2
L255:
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
	.dbline 1856
; }
; #endif
; 
; /** set the dts lfe mode */
; #ifdef DTS_UPMIX
; void setDtsUmLfeFunc(int lfefunc)
; {
	.dbline 1857
;    if (dashboardEnabled)
	lds R2,_dashboardEnabled
	tst R2
	breq L257
X69:
	.dbline 1858
;    {
	.dbline 1859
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
	breq L259
X70:
	.dbline 1860
; 	     dtsUmLfeFunc = lfefunc;
	sts _dtsUmLfeFunc,R10
L259:
	.dbline 1861
;    }
L257:
	.dbline -2
L256:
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
	.dbline 1870
; }
; #endif
; 
; /**
;  *  return the dts upmix output mode
;  */
; #ifdef DTS_UPMIX
; int getDtsUmOutMode(void)
; {
	.dbline 1871
;    return dtsUmOutMode;
	lds R16,_dtsUmOutMode
	clr R17
	.dbline -2
L261:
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
	.dbline 1878
; }
; #endif
; 
; /** set the dts upmix output mode */
; #ifdef DTS_UPMIX
; void setDtsUmOutMode(int outmode)
; {
	.dbline 1879
;    if (dashboardEnabled)
	lds R2,_dashboardEnabled
	tst R2
	breq L263
X71:
	.dbline 1880
;    {
	.dbline 1881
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
	breq L265
X72:
	.dbline 1882
;          dtsUmOutMode = outmode;
	sts _dtsUmOutMode,R10
L265:
	.dbline 1883
;    }
L263:
	.dbline -2
L262:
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
	.dbline 1890
; }   
; #endif
; 
; /** saves upmix settings to eeprom */
; #ifdef DTS_UPMIX
; void setDtsUpmixSave(int s)
; {
	.dbline 1891
;    if (dashboardEnabled)
	lds R2,_dashboardEnabled
	tst R2
	breq L268
X73:
	.dbline 1892
;    {
	.dbline 1893
;       if (s == 1)
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	brne L270
X74:
	.dbline 1894
;          saveDtsUpmixSettingsToEE();
	xcall _saveDtsUpmixSettingsToEE
L270:
	.dbline 1895
;    }
L268:
	.dbline -2
L267:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r s 20 I
	.dbend
	.dbfunc e getDtsSelector _getDtsSelector fI
	.even
_getDtsSelector::
	.dbline -1
	.dbline 1904
; }
; #endif
; 
; /**
;  * return the dts selector setting
;  */
; #ifdef DTS_UPMIX
; int getDtsSelector(void)
; {
	.dbline 1905
;    return dtsSelector;
	lds R16,_dtsSelector
	clr R17
	.dbline -2
L272:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setDtsSelector _setDtsSelector fV
;          group -> R10,R11
	.even
_setDtsSelector::
	st -y,R10
	movw R10,R16
	.dbline -1
	.dbline 1914
; } 
; #endif
; 
; /**
;  * set the dts selector setting
;  */
; #ifdef DTS_UPMIX
; void setDtsSelector(int group)
; {
	.dbline 1915
;    if (dashboardEnabled)
	lds R2,_dashboardEnabled
	tst R2
	breq L274
X75:
	.dbline 1916
;    {
	.dbline 1917
; 	  dtsSelector = group;
	sts _dtsSelector,R10
	.dbline 1918
;       writeDboardInputs2FPGA();
	xcall _writeDboardInputs2FPGA
	.dbline 1919
;    }
L274:
	.dbline -2
L273:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r group 10 I
	.dbend
	.dbfunc e getDtsUmOutLimiter _getDtsUmOutLimiter fI
	.even
_getDtsUmOutLimiter::
	.dbline -1
	.dbline 1928
; }
; #endif
; 
; /**
;  *  return the dts upmix output limiter
;  */
; #ifdef DTS_UPMIX
; int getDtsUmOutLimiter(void)
; {
	.dbline 1929
;    return dtsUmOutLimiter;
	lds R16,_dtsUmOutLimiter
	clr R17
	.dbline -2
L276:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setDtsUmOutLimiter _setDtsUmOutLimiter fV
;     outlimiter -> R10,R11
	.even
_setDtsUmOutLimiter::
	st -y,R10
	st -y,R11
	movw R10,R16
	sbiw R28,2
	.dbline -1
	.dbline 1936
; }
; #endif
; 
; /** set the dts upmix output Limiter */
; #ifdef DTS_UPMIX
; void setDtsUmOutLimiter(int outlimiter)
; {
	.dbline 1937
;    if (dashboardEnabled)
	lds R2,_dashboardEnabled
	tst R2
	breq L278
X76:
	.dbline 1938
;    {
	.dbline 1939
;       if (Set_OutputLimiter(0x01, outlimiter))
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
	xcall _Set_OutputLimiter
	cpi R16,0
	cpc R16,R17
	breq L280
X77:
	.dbline 1940
;          dtsUmOutLimiter = outlimiter;
	sts _dtsUmOutLimiter,R10
L280:
	.dbline 1941
;    }
L278:
	.dbline -2
L277:
	.dbline 0 ; func end
	adiw R28,2
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r outlimiter 10 I
	.dbend
	.dbfunc e getDtsUpmixDeMenuState _getDtsUpmixDeMenuState fc
	.even
_getDtsUpmixDeMenuState::
	.dbline -1
	.dbline 3056
; }   
; #endif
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
; 
; /**
;  *  return the dts multimerge output limiter
;  */
; #ifdef DTS_MULTIMERGE
; int getDtsMmOutLimiter(void)
; {
;    return dtsMmOutLimiter;
; }
; #endif
; 
; /** set the dts multimerge output Limiter */
; #ifdef DTS_MULTIMERGE
; void setDtsMmOutLimiter(int outlimiter)
; {
;    if (dashboardEnabled)
;    {
; 	  if (Set_MM_EnableMultiFinalLimiter(0x04, outlimiter))
;          dtsMmOutLimiter = outlimiter;
;    }
; }   
; #endif
; 
; /** saves nlc settings to eeprom */
; #ifdef DTS_NLC
; void setDtsNlcSave(int s)
; {
;    if (dashboardEnabled)
;    {
;       if (s == 1)
;          saveDtsNlcSettingsToEE();
;    }
; }
; #endif
; 
; /**
;  * return the nlc preset
;  */
; #ifdef DTS_NLC
; int getDtsNlcPreset(void)
; {
;    return dtsNlcPreset;
; }   
; #endif
; 
; /**
;  * set the nlc preset
;  */
; #ifdef DTS_NLC
; void setDtsNlcPreset(int preset)
; {
;    if (dashboardEnabled)
;    {
;       unsigned char temp = 0;
; 	  
; 	  if (Set_NLC_Preset(0x05, preset))
;       {
;          wait(6000);
; 	     if (Set_NLC_TargetLevel(0x05, preset, nlcTargetLevel))
; 	     {
;             dtsNlcPreset = preset;
; 		    updateNlcPresetParams(dtsNlcPreset);
; 		    if (dtsNlcPreset == 3) //user preset
; 		    {
; 			   sendMenuChangeTrap(1, 4, 2);
; 			   sendMenuChangeTrap(1, 6, 0);
; 		       reportParamValue(OID_NLC_USER_CORRECTION); 
; 		       reportParamValue(OID_NLC_USER_UPPER_TH);
; 		       reportParamValue(OID_NLC_USER_LOWER_TH);
; 		       reportParamValue(OID_NLC_USER_DEAD_BAND);
; 		       reportParamValue(OID_NLC_USER_NOISE_FLOOR);
; 		       reportParamValue(OID_NLC_USER_ATTACK_RISE);
; 		       reportParamValue(OID_NLC_USER_RELEASE_FALL);
; 		       reportParamValue(OID_NLC_USER_FREQ_SHAPING);
; 		       reportParamValue(OID_NLC_USER_COMP_THRESH);
; 		       reportParamValue(OID_NLC_USER_COMP_RATIO);
;             }
; 		    else
; 		    {
; 			   sendMenuChangeTrap(1, 6, 2);
; 			   sendMenuChangeTrap(1, 4, 0);
; 		       reportParamValue(OID_NLC_USER_CORRECTION_ALT); 
; 		       reportParamValue(OID_NLC_USER_UPPER_TH_ALT);
; 		       reportParamValue(OID_NLC_USER_LOWER_TH_ALT);
; 		       reportParamValue(OID_NLC_USER_DEAD_BAND_ALT);
; 		       reportParamValue(OID_NLC_USER_NOISE_FLOOR_ALT);
; 		       reportParamValue(OID_NLC_USER_ATTACK_RISE_ALT);
; 		       reportParamValue(OID_NLC_USER_RELEASE_FALL_ALT);
; 		       reportParamValue(OID_NLC_USER_FREQ_SHAPING_ALT);
; 		       reportParamValue(OID_NLC_USER_COMP_THRESH_ALT);
; 		       reportParamValue(OID_NLC_USER_COMP_RATIO_ALT);
;             }
; 	     }	 
;       }
; 	  //if (Get_NLC_Preset (0x05, &temp))
; 	     //cprintf("preset = %d\n", temp);
;    }
; }
; #endif
; 
; /**
;  * return the nlc target level
;  */
; #ifdef DTS_NLC
; int getNlcTargetLevel(void)
; {
;    return nlcTargetLevel;
; }   
; #endif
; 
; /**
;  * set the nlc preset
;  */
; #ifdef DTS_NLC
; void setNlcTargetLevel(int level)
; {
;    if (dashboardEnabled)
;    {
;       unsigned long target = 0;
; 
; 	  if (Set_NLC_TargetLevel(0x05, dtsNlcPreset, level))
;          nlcTargetLevel = level;
; 	  	 
;       //wait(6000);
; 
;       //if (Get_NLC_TargetLevel (0x05, dtsNlcPreset, &target))
; 	     //cprintf("target = %d\n", target);
;    }
; }
; #endif
; 
; /**
;  * return the nlc output mode
;  */
; #ifdef DTS_NLC
; int getNlcOutputMode(void)
; {
;    return nlcOutputMode;
; }   
; #endif
; 
; /**
;  * set the nlc output mode
;  */
; #ifdef DTS_NLC
; void setNlcOutputMode(int mode)
; {
;    if (dashboardEnabled)
;    {
;       unsigned char temp = 0;
; 	     
;       if (Set_NLC_OutMode(0x05, mode))
;       {
;          wait(6000);
; 	     if (Set_NLC_AuxOutMode(0x05, mode))
;             nlcOutputMode = mode;
;       }
; 
;       //if (Get_NLC_OutMode(0x05, &temp))
; 	     //cprintf("outmode = %d\n", temp);
;    }
; }
; #endif
; 
; /**
;  * return the nlc correction ratio
;  */
; #ifdef DTS_NLC
; int getNlcCorrectionRatio(void)
; {
;    return nlcCorrectionRatio;
; }   
; #endif
; 
; /**
;  * return the nlc user correction ratio
;  */
; #ifdef DTS_NLC
; int getNlcUserCorrectionRatio(void)
; {
;    return nlcUserCorrectionRatio;
; }   
; #endif
; 
; /**
;  * set the nlc User Correction ratio
;  */
; #ifdef DTS_NLC
; void setNlcUserCorrectionRatio(int ratio)
; {
;    uint8 temp1 = 0;
;    
;    if (dashboardEnabled)
;    {
;       uint8 temp = nlcUserCorrectionRatio;
; 	  
; 	  nlcUserCorrectionRatio = ratio;
; 	  nlcCorrectionRatio = ratio;
; 
; 	  if (!Set_NLC_UserParams(0x05, nlcTargetLevel))
; 	  {
; 	     nlcUserCorrectionRatio = temp;
; 	  }	 
; 
;       //wait(6000);
; 
;       //NLC_GetUserPresetParams(0x05);
; 
;       wait(6000);
; 
; 	  //Get_NLC_Preset (0x05, &temp1);
; 	  //cprintf("-=-=-=-=-=-=-=-=-=-=-\n");
; 	  //cprintf("Preset = %d\n",temp1);//*/
;       
;       //wait(6000);
; 
; 	  Set_NLC_Preset(0x05, dtsNlcPreset);
; 
;       wait(6000);
; 
;       Set_NLC_TargetLevel(0x05, dtsNlcPreset, nlcTargetLevel);
;       
;       updateNlcPresetParams(dtsNlcPreset);
;    }		 
; }
; #endif
; 
; /**
;  * return the nlc upper threshold
;  */
; #ifdef DTS_NLC
; int getNlcUpperThreshold(void)
; {
;    return nlcUpperThreshold;
; }   
; #endif
; 
; /**
;  * return the nlc user upper threshold
;  */
; #ifdef DTS_NLC
; int getNlcUserUpperThreshold(void)
; {
;    return nlcUserUpperThreshold;
; }   
; #endif
; 
; /**
;  * set the nlc User upper threshold
;  */
; #ifdef DTS_NLC
; void setNlcUserUpperThreshold(int threshold)
; {
;    if (dashboardEnabled)
;    {
;       uint8 temp = nlcUserUpperThreshold;
; 	  
;       nlcUserUpperThreshold = threshold;
;       nlcUpperThreshold = threshold;
; 	  if (!Set_NLC_UserParams(0x05, nlcTargetLevel))
; 	     nlcUserUpperThreshold = temp;
; 
;       wait(6000);
; 
;       Set_NLC_Preset(0x05, dtsNlcPreset);
; 
;       wait(6000);
; 
;       Set_NLC_TargetLevel(0x05, dtsNlcPreset, nlcTargetLevel);
; 
;       updateNlcPresetParams(dtsNlcPreset);
;    }	  
; }
; #endif
; 
; /**
;  * return the nlc lower threshold
;  */
; #ifdef DTS_NLC
; int getNlcLowerThreshold(void)
; {
;    return nlcLowerThreshold;
; }   
; #endif
; 
; /**
;  * return the nlc user lower threshold
;  */
; #ifdef DTS_NLC
; int getNlcUserLowerThreshold(void)
; {
;    return nlcUserLowerThreshold;
; }   
; #endif
; 
; /**
;  * set the nlc user lower threshold
;  */
; #ifdef DTS_NLC
; void setNlcUserLowerThreshold(int threshold)
; {
;    if (dashboardEnabled)
;    {
;       uint8 temp = nlcUserLowerThreshold;
; 	  
;       nlcUserLowerThreshold = threshold;
;       nlcLowerThreshold = threshold;
; 	  if (!Set_NLC_UserParams(0x05, nlcTargetLevel))
; 	     nlcUserLowerThreshold = temp;
;       
;       wait(6000);
; 
;       Set_NLC_Preset(0x05, dtsNlcPreset);
; 
;       wait(6000);
; 
;       Set_NLC_TargetLevel(0x05, dtsNlcPreset, nlcTargetLevel);
; 
; 	  updateNlcPresetParams(dtsNlcPreset);
;    }
; }
; #endif
; 
; /**
;  * return the nlc dead band
;  */
; #ifdef DTS_NLC
; int getNlcDeadBand(void)
; {
;    return nlcDeadBand;
; }   
; #endif
; 
; /**
;  * return the nlc user dead band
;  */
; #ifdef DTS_NLC
; int getNlcUserDeadBand(void)
; {
;    return nlcUserDeadBand;
; }   
; #endif
; 
; /**
;  * set the nlc user dead band
;  */
; #ifdef DTS_NLC
; void setNlcUserDeadBand(int band)
; {
;    uint8 temp1 = 0;
; 
;    if (dashboardEnabled)
;    {
;       uint8 temp = nlcUserDeadBand;
;       //float temp2 = (float) nlcUserDeadBand;
; 	  //temp2 /= 2;
; 	  
;       nlcUserDeadBand = band;
;       nlcDeadBand = band;
; 
; 	  if (!Set_NLC_UserParams(0x05, nlcTargetLevel))
; 	     nlcUserDeadBand = temp;
;       
;       wait(6000);
; 
;       //NLC_GetUserPresetParams(0x05);
; 
;       //wait(6000);
; 
; 	  //Get_NLC_Preset (0x05, &temp1);
; 	  //cprintf("-=-=-=-=-=-=-=-=-=-=-\n");
; 	  //cprintf("Preset = %d\n",temp1);//*/
;       
;       //wait(6000);
; 
;       Set_NLC_Preset(0x05, dtsNlcPreset);
; 
;       wait(6000);
; 
;       Set_NLC_TargetLevel(0x05, dtsNlcPreset, nlcTargetLevel);
; 
; 	  updateNlcPresetParams(dtsNlcPreset);
;    }
; }
; #endif
; 
; /**
;  * return the nlc noise floor
;  */
; #ifdef DTS_NLC
; int getNlcNoiseFloor(void)
; {
;    return nlcNoiseFloor;
; }   
; #endif
; 
; /**
;  * return the nlc user noise floor
;  */
; #ifdef DTS_NLC
; int getNlcUserNoiseFloor(void)
; {
;    return nlcUserNoiseFloor;
; }   
; #endif
; 
; /**
;  * set the nlc user noise floor
;  */
; #ifdef DTS_NLC
; void setNlcUserNoiseFloor(int floor)
; {
;    if (dashboardEnabled)
;    {
;       uint8 temp = nlcUserNoiseFloor;
;    
;       nlcUserNoiseFloor = floor;
;       nlcNoiseFloor = floor;
; 	  if (!Set_NLC_UserParams(0x05, nlcTargetLevel))
; 	     nlcUserNoiseFloor = temp;
;       
;       wait(6000);
; 
;       Set_NLC_Preset(0x05, dtsNlcPreset);
; 
;       wait(6000);
; 
;       Set_NLC_TargetLevel(0x05, dtsNlcPreset, nlcTargetLevel);
; 
; 	  updateNlcPresetParams(dtsNlcPreset);
;    }	  
; }
; #endif
; 
; /**
;  * return the nlc attack/rise
;  */
; #ifdef DTS_NLC
; int getNlcAttackRise(void)
; {
;    return nlcAttackRise;
; }   
; #endif
; 
; /**
;  * return the nlc user attack/rise
;  */
; #ifdef DTS_NLC
; int getNlcUserAttackRise(void)
; {
;    return nlcUserAttackRise;
; }   
; #endif
; 
; /**
;  * set the nlc user attack rise
;  */
; #ifdef DTS_NLC
; void setNlcUserAttackRise(int attack)
; {
;    if (dashboardEnabled)
;    {
;       uint8 temp = nlcUserAttackRise;
;    
;       nlcUserAttackRise = attack;
;       nlcAttackRise = attack;
; 	  if (!Set_NLC_UserParams(0x05, nlcTargetLevel))
; 	     nlcUserAttackRise = temp;
;       
;       wait(6000);
; 
;       Set_NLC_Preset(0x05, dtsNlcPreset);
; 
;       wait(6000);
; 
;       Set_NLC_TargetLevel(0x05, dtsNlcPreset, nlcTargetLevel);
; 
; 	  updateNlcPresetParams(dtsNlcPreset);
;    }
; }   
; #endif
; 
; /**
;  * return the nlc release/fall
;  */
; #ifdef DTS_NLC
; int getNlcReleaseFall(void)
; {
;    return nlcReleaseFall;
; }   
; #endif
; 
; /**
;  * return the nlc user release/fall
;  */
; #ifdef DTS_NLC
; int getNlcUserReleaseFall(void)
; {
;    return nlcUserReleaseFall;
; }   
; #endif
; 
; /**
;  * set the nlc user release/fall
;  */
; #ifdef DTS_NLC
; void setNlcUserReleaseFall(int release)
; {
;    if (dashboardEnabled)
;    {
;       uint16 temp = nlcUserReleaseFall;
;    
;       nlcUserReleaseFall = release;
;       nlcReleaseFall = release;
; 	  if (!Set_NLC_UserParams(0x05, nlcTargetLevel))
; 	     nlcUserReleaseFall = temp;
;       
;       wait(6000);
; 
;       Set_NLC_Preset(0x05, dtsNlcPreset);
; 
;       wait(6000);
; 
;       Set_NLC_TargetLevel(0x05, dtsNlcPreset, nlcTargetLevel);
; 
; 	  updateNlcPresetParams(dtsNlcPreset);
;    }
; }
; #endif
; 
; /**
;  * return the nlc frequency shaping
;  */
; #ifdef DTS_NLC
; int getNlcFrequencyShaping(void)
; {
;    return nlcFrequencyShaping;
; }   
; #endif
; 
; /**
;  * return the nlc user frequency shaping
;  */
; #ifdef DTS_NLC
; int getNlcUserFrequencyShaping(void)
; {
;    return nlcUserFrequencyShaping;
; }   
; #endif
; 
; /**
;  * set the nlc user frequency shaping
;  */
; #ifdef DTS_NLC
; void setNlcUserFrequencyShaping(int shaping)
; {
;    if (dashboardEnabled)
;    {
;       uint8 temp = nlcUserFrequencyShaping;
;    
;       nlcUserFrequencyShaping = shaping;
;       nlcFrequencyShaping = shaping;
; 	  if (!Set_NLC_UserParams(0x05, nlcTargetLevel))
; 	     nlcUserFrequencyShaping = temp;
;       
;       wait(6000);
; 
;       Set_NLC_Preset(0x05, dtsNlcPreset);
; 
;       wait(6000);
; 
;       Set_NLC_TargetLevel(0x05, dtsNlcPreset, nlcTargetLevel);
; 
; 	  updateNlcPresetParams(dtsNlcPreset);
;    }
; }
; #endif
; 
; /**
;  * return the nlc compressor threshold
;  */
; #ifdef DTS_NLC
; int getNlcCompressorThreshold(void)
; {
;    return nlcCompressorThreshold;
; }   
; #endif
; 
; /**
;  * return the nlc user compressor threshold
;  */
; #ifdef DTS_NLC
; int getNlcUserCompressorThreshold(void)
; {
;    return nlcUserCompressorThreshold;
; }   
; #endif
; 
; /**
;  * set the nlc user compressor threshold
;  */
; #ifdef DTS_NLC
; void setNlcUserCompressorThreshold(int threshold)
; {
;    if (dashboardEnabled)
;    {
;       uint8 temp = nlcUserCompressorThreshold;
;    
;       nlcUserCompressorThreshold = threshold;
;       nlcCompressorThreshold = threshold;
; 	  if (!Set_NLC_UserParams(0x05, nlcTargetLevel))
; 	     nlcUserCompressorThreshold = temp;
;       
;       wait(6000);
; 
;       Set_NLC_Preset(0x05, dtsNlcPreset);
; 
;       wait(6000);
; 
;       Set_NLC_TargetLevel(0x05, dtsNlcPreset, nlcTargetLevel);
; 
; 	  updateNlcPresetParams(dtsNlcPreset);
;    }
; }
; #endif
; 
; /**
;  * return the nlc compressor ratio
;  */
; #ifdef DTS_NLC
; int getNlcCompressorRatio(void)
; {
;    return nlcCompressorRatio;
; }   
; #endif
; 
; /**
;  * return the nlc user compressor ratio
;  */
; #ifdef DTS_NLC
; int getNlcUserCompressorRatio(void)
; {
;    return nlcUserCompressorRatio;
; }   
; #endif
; 
; /**
;  * set the nlc user compressor ratio
;  */
; #ifdef DTS_NLC
; void setNlcUserCompressorRatio(int ratio)
; {
;    if (dashboardEnabled)
;    {
;       uint8 temp = nlcUserCompressorRatio;
;    
;       nlcUserCompressorRatio = ratio;
;       nlcCompressorRatio = ratio;
; 	  if (!Set_NLC_UserParams(0x05, nlcTargetLevel))
; 	     nlcUserCompressorRatio = temp;
;       
;       wait(6000);
; 
;       Set_NLC_Preset(0x05, dtsNlcPreset);
; 
;       wait(6000);
; 
;       Set_NLC_TargetLevel(0x05, dtsNlcPreset, nlcTargetLevel);
; 
; 	  updateNlcPresetParams(dtsNlcPreset);
;    }
; }
; #endif
; 
; /** saves nlc user parameters to eeprom */
; #ifdef DTS_NLC
; void setNlcUserSave(int s)
; {
;    if (dashboardEnabled)
;    {
;       if (s == 1)
;          saveNlcUserParametersToEE();
;    }
; }
; #endif
; 
; /**
;  * set NLC target level to -24LKFS
;  */
; #ifdef DTS_NLC
; void setTargetLevel1770(int val)
; {
;    if (dashboardEnabled)
;    {
;       if (val == 1)
; 	  {
; 	     setNlcTargetLevel(16);
; 		 reportParamValue(OID_NLC_TARGET_LEVEL);
; 	  }
;    }
; }
; #endif
; 
; /**
;  * return the nlc in short average
;  */
; #ifdef DTS_NLC
; float getNlcInShortAvg(void)
; {
;    if (isDtsInitialized())
;       if (Get_NLC_InShortAvg (0x05, &nlcInShortAvg))
;          return nlcInShortAvg;
; 
;    return 0;
; }   
; #endif
; 
; /**
;  * set the nlc in short average
;  */
; #ifdef DTS_NLC
; void setNlcInShortAvg(float val)
; {
;    nlcInShortAvg = val;
; }   
; #endif
; 
; /**
;  * return the nlc in true peak
;  */
; #ifdef DTS_NLC
; float getNlcInTruePeak(void)
; {
;    if (isDtsInitialized())
;       if (Get_NLC_InTruePeak (0x05, &nlcInTruePeak))
;          return nlcInTruePeak;
; 
;    return 0;
; }   
; #endif
; 
; /**
;  * set the nlc in true peak
;  */
; #ifdef DTS_NLC
; void setNlcInTruePeak(float val)
; {
;    nlcInTruePeak = val;
; }   
; #endif
; 
; /**
;  * return the nlc out short average
;  */
; #ifdef DTS_NLC
; float getNlcOutShortAvg(void)
; {
;    if (isDtsInitialized())
;       if (Get_NLC_OutShortAvg (0x05, &nlcOutShortAvg))
;          return nlcOutShortAvg;
; 
;    return 0;
; }   
; #endif
; 
; /**
;  * set the nlc out short average
;  */
; #ifdef DTS_NLC
; void setNlcOutShortAvg(float val)
; {
;    nlcOutShortAvg = val;
; }   
; #endif
; 
; /**
;  * return the nlc out true peak
;  */
; #ifdef DTS_NLC
; float getNlcOutTruePeak(void)
; {
;    if (isDtsInitialized())
;       if (Get_NLC_OutTruePeak (0x05, &nlcOutTruePeak))
;          return nlcOutTruePeak;
; 
;    return 0;
; }   
; #endif
; 
; /**
;  * set the nlc out true peak
;  */
; #ifdef DTS_NLC
; void setNlcOutTruePeak(float val)
; {
;    nlcOutTruePeak = val;
; }   
; #endif
; 
; /**
;  * return the nlc out correction
;  */
; #ifdef DTS_NLC
; float getNlcOutCorrection(void)
; {
;    if (isDtsInitialized())
;       if (Get_NLC_OutCorrection (0x05, &nlcOutCorrection))
;          return nlcOutCorrection;
; 
;    return 0;
; }   
; #endif
; 
; /**
;  * set the nlc out correction
;  */
; #ifdef DTS_NLC
; void setNlcOutCorrection(float val)
; {
;    nlcOutCorrection = val;
; }   
; #endif
; 
; /**
;  * return the nlc out compression
;  */
; #ifdef DTS_NLC
; float getNlcOutCompression(void)
; {
;    if (isDtsInitialized())
;       if (Get_NLC_OutCompression (0x05, &nlcOutCompression))
;          return nlcOutCompression;
; 
;    return 0;
; }   
; #endif
; 
; /**
;  * set the nlc out compression
;  */
; #ifdef DTS_NLC
; void setNlcOutCompression(float val)
; {
;    nlcOutCompression = val;
; }   
; #endif
; 
; /**
;  * return the nlc aux in short average
;  */
; #ifdef DTS_NLC
; float getNlcAuxInShortAvg(void)
; {
;    if (isDtsInitialized())
;       if (Get_NLC_AuxInShortAvg (0x05, &nlcAuxInShortAvg))
;          return nlcAuxInShortAvg;
; 
;    return 0;	  
; }   
; #endif
; 
; /**
;  * set the nlc aux in short average
;  */
; #ifdef DTS_NLC
; void setNlcAuxInShortAvg(float val)
; {
;    nlcAuxInShortAvg = val;
; }   
; #endif
; 
; /**
;  * return the nlc aux in true peak
;  */
; #ifdef DTS_NLC
; float getNlcAuxInTruePeak(void)
; {
;    if (isDtsInitialized())
;       if (Get_NLC_AuxInTruePeak (0x05, &nlcAuxInTruePeak))
;          return nlcAuxInTruePeak;
; 
;    return 0;
; }   
; #endif
; 
; /**
;  * set the nlc aux in true peak
;  */
; #ifdef DTS_NLC
; void setNlcAuxInTruePeak(float val)
; {
;    nlcAuxInTruePeak = val;
; }   
; #endif
; 
; /**
;  * return the nlc aux out short average
;  */
; #ifdef DTS_NLC
; float getNlcAuxOutShortAvg(void)
; {
;    if (isDtsInitialized())
;       if (Get_NLC_AuxOutShortAvg (0x05, &nlcAuxOutShortAvg))
;          return nlcAuxOutShortAvg;
; 
;    return 0;
; }   
; #endif
; 
; /**
;  * set the nlc aux out short average
;  */
; #ifdef DTS_NLC
; void setNlcAuxOutShortAvg(float val)
; {
;    nlcAuxOutShortAvg = val;
; }   
; #endif
; 
; /**
;  * return the nlc aux out true peak
;  */
; #ifdef DTS_NLC
; float getNlcAuxOutTruePeak(void)
; {
;    if (isDtsInitialized())
;       if (Get_NLC_AuxOutTruePeak (0x05, &nlcAuxOutTruePeak))
;          return nlcAuxOutTruePeak;
; 
;    return 0;	  
; }   
; #endif
; 
; /**
;  * set the nlc aux out true peak
;  */
; #ifdef DTS_NLC
; void setNlcAuxOutTruePeak(float val)
; {
;    nlcAuxOutTruePeak = val;
; }   
; #endif
; 
; /**
;  * return the nlc aux out correction
;  */
; #ifdef DTS_NLC
; float getNlcAuxOutCorrection(void)
; {
;    if (isDtsInitialized())
;       if (Get_NLC_AuxOutCorrection (0x05, &nlcAuxOutCorrection))
;          return nlcAuxOutCorrection;
;    
;    return 0;
; }   
; #endif
; 
; /**
;  * set the nlc aux out correction
;  */
; #ifdef DTS_NLC
; void setNlcAuxOutCorrection(float val)
; {
;    nlcAuxOutCorrection = val;
; }   
; #endif
; 
; /**
;  * return the nlc aux out compression
;  */
; #ifdef DTS_NLC
; float getNlcAuxOutCompression(void)
; {
;    if (isDtsInitialized())
;       if (Get_NLC_AuxOutCompression (0x05, &nlcAuxOutCompression))
;          return nlcAuxOutCompression;
; 
;    return 0;
; }   
; #endif
; 
; /**
;  * set the nlc aux out compression
;  */
; #ifdef DTS_NLC
; void setNlcAuxOutCompression(float val)
; {
;    nlcAuxOutCompression = val;
; }   
; #endif
; 
; /**
;  * read all the logging parameters from daughter board at once
;  */
; #ifdef DTS_NLC
; void readNlcLoggingValues(void)
; {
;    if (isDtsInitialized())
;    {
;       if(Get_NLC_Status (0x05))
;          NOP();
;    }		 
; }
; #endif
;  
; /*******************************************************************************
;  * External get functions for Dashboard menus
;  ******************************************************************************/
; 
; /**
;  * return the menu state of upmix settings dashboard enabled menu
;  */
; #ifdef DTS_UPMIX
; uint8 getDtsUpmixDeMenuState(void)
; {
	.dbline 3057
;     if (dashboardEnabled)
	lds R2,_dashboardEnabled
	tst R2
	breq L283
X78:
	.dbline 3058
; 	   return OGP_MENU_NORMAL;
	ldi R16,2
	xjmp L282
L283:
	.dbline 3060
; 	else  
; 	   return OGP_MENU_HIDDEN;
	clr R16
	.dbline -2
L282:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getDtsUpmixDdMenuState _getDtsUpmixDdMenuState fc
	.even
_getDtsUpmixDdMenuState::
	.dbline -1
	.dbline 3069
; }
; #endif
; 
; /**
;  * return the menu state of upmix settings (dashboard disabled) menu
;  */
; #ifdef DTS_UPMIX
; uint8 getDtsUpmixDdMenuState(void)
; {
	.dbline 3070
;     if (dashboardEnabled)
	lds R2,_dashboardEnabled
	tst R2
	breq L286
X79:
	.dbline 3071
; 	   return OGP_MENU_HIDDEN;
	clr R16
	xjmp L285
L286:
	.dbline 3073
; 	else 
; 	   return OGP_MENU_READONLY;
	ldi R16,1
	.dbline -2
L285:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getAudioRoutingDeMenuState _getAudioRoutingDeMenuState fc
	.even
_getAudioRoutingDeMenuState::
	.dbline -1
	.dbline 3081
; }
; #endif
; 
; /**
;  * return the menu state of audio routing (dashboard enabled) menu
;  */
; uint8 getAudioRoutingDeMenuState(void)
; {
	.dbline 3082
;     if (dashboardEnabled)
	lds R2,_dashboardEnabled
	tst R2
	breq L289
X80:
	.dbline 3083
; 	   return OGP_MENU_NORMAL;
	ldi R16,2
	xjmp L288
L289:
	.dbline 3085
; 	else 
; 	   return OGP_MENU_HIDDEN;
	clr R16
	.dbline -2
L288:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getAudioRoutingDdMenuState _getAudioRoutingDdMenuState fc
	.even
_getAudioRoutingDdMenuState::
	.dbline -1
	.dbline 3092
; }
; 
; /**
;  * return the menu state of audio routing (dashboard disabled) menu
;  */
; uint8 getAudioRoutingDdMenuState(void)
; {
	.dbline 3093
;     if (dashboardEnabled)
	lds R2,_dashboardEnabled
	tst R2
	breq L292
X81:
	.dbline 3094
; 	   return OGP_MENU_HIDDEN;
	clr R16
	xjmp L291
L292:
	.dbline 3096
; 	else 
; 	   return OGP_MENU_READONLY;
	ldi R16,1
	.dbline -2
L291:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e writeMuxAudio2FPGA _writeMuxAudio2FPGA fV
	.even
_writeMuxAudio2FPGA::
	.dbline -1
	.dbline 3224
; }
; 
; /**
;  * return the menu state of multimerge (dashboard enabled) menu
;  */
; #ifdef DTS_MULTIMERGE
; uint8 getDtsMmDeMenuState(void)
; {
;     if (dashboardEnabled) 
; 	   return OGP_MENU_NORMAL;
; 	else  
; 	   return OGP_MENU_HIDDEN;
; }
; #endif
; 
; /**
;  * return the menu state of (dashboard disabled) menu
;  */
; #ifdef DTS_MULTIMERGE
; uint8 getDtsMmDdMenuState(void)
; {
;     if (dashboardEnabled)
; 	   return OGP_MENU_HIDDEN;
; 	else 
; 	   return OGP_MENU_READONLY;
; }
; #endif
; 
; /**
;  * return the menu state of (dashboard enabled) menu
;  */
; #ifdef DOLBY_DECODER
; uint8 getDolbyDeMenuState(void)
; {
;     if (dashboardEnabled) 
; 	   return OGP_MENU_NORMAL;
; 	else  
; 	   return OGP_MENU_HIDDEN;
; }
; #endif
; 
; /**
;  * return the menu state of (dashboard disabled) menu
;  */
; #ifdef DOLBY_DECODER
; uint8 getDolbyDdMenuState(void)
; {
;     if (dashboardEnabled)
; 	   return OGP_MENU_HIDDEN;
; 	else 
; 	   return OGP_MENU_READONLY;
; }
; #endif
; 
; /**
;  * return the menu state of NLC (dashboard enabled) menu
;  */
; #ifdef DTS_NLC
; uint8 getDtsNlcDeMenuState(void)
; {
;     if (dashboardEnabled) 
; 	   return OGP_MENU_NORMAL;
; 	else  
; 	   return OGP_MENU_HIDDEN;
; }
; #endif
; 
; /**
;  * return the menu state of NLC (dashboard disabled) menu
;  */
; #ifdef DTS_NLC
; uint8 getDtsNlcDdMenuState(void)
; {
;    if (dashboardEnabled)
;       return OGP_MENU_HIDDEN;
;    else 
; 	  return OGP_MENU_READONLY;
; }
; #endif
; 
; /**
;  * return the menu state of user preset(dashboard enabled) menu
;  */
; #ifdef DTS_NLC
; uint8 getDtsNlcPresetUserMenuState(void)
; {
;    if ((dashboardEnabled) && (dtsNlcPreset == 3)) 
; 	  return OGP_MENU_NORMAL;
;    else	  
; 	  return OGP_MENU_HIDDEN;
; }
; #endif
; 
; /**
;  * return the menu state of nlc preset(dashboard disabled) menu
;  */
; #ifdef DTS_NLC
; uint8 getDtsNlcPresetDdMenuState(void)
; {
;    if (dashboardEnabled)
;       return OGP_MENU_HIDDEN;
;    else 
; 	  return OGP_MENU_READONLY;
; }
; #endif
; 
; /**
;  * return the menu state of light meduim aggressive(dashboard enabled) menu
;  */
; #ifdef DTS_NLC
; uint8 getDtsNlcPresetLmaMenuState(void)
; {
;    if ((dashboardEnabled) && (dtsNlcPreset < 3))
; 	  return OGP_MENU_NORMAL;
;    else	  
; 	  return OGP_MENU_HIDDEN;
; }
; #endif
; 
; /*******************************************************************************
;  * Utility functions
;  ******************************************************************************/
; 
; /**
;   * writes the correct values for audio routing to FPGA
;   */
; void writeMuxAudio2FPGA(void)
; {
	.dbline 3226
; #ifdef COMP_ROUT
;    alteraWrite(ALTERA_REG_CH01_SEL, muxAes1[0]);
	lds R18,_muxAes1
	ldi R16,80
	xcall _alteraWrite
	.dbline 3227
;    alteraWrite(ALTERA_REG_CH02_SEL, muxAes1[1]);
	lds R18,_muxAes1+1
	ldi R16,81
	xcall _alteraWrite
	.dbline 3229
;     
;    alteraWrite(ALTERA_REG_CH03_SEL, muxAes2[0]);
	lds R18,_muxAes2
	ldi R16,82
	xcall _alteraWrite
	.dbline 3230
;    alteraWrite(ALTERA_REG_CH04_SEL, muxAes2[1]);
	lds R18,_muxAes2+1
	ldi R16,83
	xcall _alteraWrite
	.dbline 3232
; 
;    alteraWrite(ALTERA_REG_CH05_SEL, muxAes3[0]);
	lds R18,_muxAes3
	ldi R16,84
	xcall _alteraWrite
	.dbline 3233
;    alteraWrite(ALTERA_REG_CH06_SEL, muxAes3[1]);
	lds R18,_muxAes3+1
	ldi R16,85
	xcall _alteraWrite
	.dbline 3235
; 
;    alteraWrite(ALTERA_REG_CH07_SEL, muxAes4[0]);
	lds R18,_muxAes4
	ldi R16,86
	xcall _alteraWrite
	.dbline 3236
;    alteraWrite(ALTERA_REG_CH08_SEL, muxAes4[1]);
	lds R18,_muxAes4+1
	ldi R16,87
	xcall _alteraWrite
	.dbline 3238
; 
;    alteraWrite(ALTERA_REG_CH09_SEL, muxAes5[0]);
	lds R18,_muxAes5
	ldi R16,88
	xcall _alteraWrite
	.dbline 3239
;    alteraWrite(ALTERA_REG_CH10_SEL, muxAes5[1]);
	lds R18,_muxAes5+1
	ldi R16,89
	xcall _alteraWrite
	.dbline 3241
; 
;    alteraWrite(ALTERA_REG_CH11_SEL, muxAes6[0]);
	lds R18,_muxAes6
	ldi R16,90
	xcall _alteraWrite
	.dbline 3242
;    alteraWrite(ALTERA_REG_CH12_SEL, muxAes6[1]);
	lds R18,_muxAes6+1
	ldi R16,91
	xcall _alteraWrite
	.dbline 3244
; 
;    alteraWrite(ALTERA_REG_CH13_SEL, muxAes7[0]);
	lds R18,_muxAes7
	ldi R16,92
	xcall _alteraWrite
	.dbline 3245
;    alteraWrite(ALTERA_REG_CH14_SEL, muxAes7[1]);
	lds R18,_muxAes7+1
	ldi R16,93
	xcall _alteraWrite
	.dbline 3247
; 
;    alteraWrite(ALTERA_REG_CH15_SEL, muxAes8[0]);
	lds R18,_muxAes8
	ldi R16,94
	xcall _alteraWrite
	.dbline 3248
;    alteraWrite(ALTERA_REG_CH16_SEL, muxAes8[1]);
	lds R18,_muxAes8+1
	ldi R16,95
	xcall _alteraWrite
	.dbline -2
L294:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e writeDboardInputs2FPGA _writeDboardInputs2FPGA fV
;           temp -> R10,R11
	.even
_writeDboardInputs2FPGA::
	st -y,R10
	st -y,R11
	.dbline -1
	.dbline 3281
; #else
;    alteraWrite(ALTERA_REG_CH01_SEL, muxAes10Def);
;    alteraWrite(ALTERA_REG_CH02_SEL, muxAes11Def);
;     
;    alteraWrite(ALTERA_REG_CH03_SEL, muxAes20Def);
;    alteraWrite(ALTERA_REG_CH04_SEL, muxAes21Def);
; 
;    alteraWrite(ALTERA_REG_CH05_SEL, muxAes30Def);
;    alteraWrite(ALTERA_REG_CH06_SEL, muxAes31Def);
; 
;    alteraWrite(ALTERA_REG_CH07_SEL, muxAes40Def);
;    alteraWrite(ALTERA_REG_CH08_SEL, muxAes41Def);
; 
;    alteraWrite(ALTERA_REG_CH09_SEL, muxAes50Def);
;    alteraWrite(ALTERA_REG_CH10_SEL, muxAes51Def);
; 
;    alteraWrite(ALTERA_REG_CH11_SEL, muxAes60Def);
;    alteraWrite(ALTERA_REG_CH12_SEL, muxAes61Def);
; 
;    alteraWrite(ALTERA_REG_CH13_SEL, muxAes70Def);
;    alteraWrite(ALTERA_REG_CH14_SEL, muxAes71Def);
; 
;    alteraWrite(ALTERA_REG_CH15_SEL, muxAes80Def);
;    alteraWrite(ALTERA_REG_CH16_SEL, muxAes81Def);
; #endif   
; }
; 
; /*
;  * writes the correct values for daughter board input audio routing
;  * to FPGA
;  */
; void writeDboardInputs2FPGA(void)
; {
	.dbline 3282
;    int temp = 0;
	clr R10
	clr R11
	.dbline 3286
;    
; #ifndef M6205A
;    #ifdef COMP_ROUT
;       alteraWrite(ALTERA_REG_CH1_SEL_IN, dboardIn1[0]);
	lds R18,_dboardIn1
	ldi R16,96
	xcall _alteraWrite
	.dbline 3287
;       alteraWrite(ALTERA_REG_CH2_SEL_IN, dboardIn1[1]);
	lds R18,_dboardIn1+1
	ldi R16,97
	xcall _alteraWrite
	.dbline 3288
;       alteraWrite(ALTERA_REG_CH3_SEL_IN, dboardIn2[0]);
	lds R18,_dboardIn2
	ldi R16,98
	xcall _alteraWrite
	.dbline 3289
;       alteraWrite(ALTERA_REG_CH4_SEL_IN, dboardIn2[1]);
	lds R18,_dboardIn2+1
	ldi R16,99
	xcall _alteraWrite
	.dbline 3290
;       alteraWrite(ALTERA_REG_CH5_SEL_IN, dboardIn3[0]);
	lds R18,_dboardIn3
	ldi R16,100
	xcall _alteraWrite
	.dbline 3291
;       alteraWrite(ALTERA_REG_CH6_SEL_IN, dboardIn3[1]);
	lds R18,_dboardIn3+1
	ldi R16,101
	xcall _alteraWrite
	.dbline 3292
;    	  alteraWrite(ALTERA_REG_CH7_SEL_IN, dboardIn4[0]);
	lds R18,_dboardIn4
	ldi R16,102
	xcall _alteraWrite
	.dbline 3293
;    	  alteraWrite(ALTERA_REG_CH8_SEL_IN, dboardIn4[1]);
	lds R18,_dboardIn4+1
	ldi R16,103
	xcall _alteraWrite
	.dbline -2
L303:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r temp 10 I
	.dbend
	.dbfunc e updateMuxAudioRouting _updateMuxAudioRouting fV
;            def -> R16
	.even
_updateMuxAudioRouting::
	.dbline -1
	.dbline 3393
;    #endif
;    #ifndef COMP_ROUT
;       #ifdef DTS_UPMIX
;          temp = getDtsSelector();
;    
;          alteraWrite(ALTERA_REG_CH1_SEL_IN, temp * 2);
;          alteraWrite(ALTERA_REG_CH2_SEL_IN, temp * 2 + 1);
;       #else
;          alteraWrite(ALTERA_REG_CH1_SEL_IN, dboardIn10Def);
;    	     alteraWrite(ALTERA_REG_CH2_SEL_IN, dboardIn11Def);
;       #endif
;       #ifdef DOLBY_DECODER
;          temp = getDolbySelector();
;    
;          alteraWrite(ALTERA_REG_CH1_SEL_IN, temp * 2);
;          alteraWrite(ALTERA_REG_CH2_SEL_IN, temp * 2 + 1);
;       #else
;          alteraWrite(ALTERA_REG_CH1_SEL_IN, dboardIn10Def);
;          alteraWrite(ALTERA_REG_CH2_SEL_IN, dboardIn11Def);
;       #endif
;       alteraWrite(ALTERA_REG_CH3_SEL_IN, dboardIn20Def);
;       alteraWrite(ALTERA_REG_CH4_SEL_IN, dboardIn21Def);
;       alteraWrite(ALTERA_REG_CH5_SEL_IN, dboardIn30Def);
;       alteraWrite(ALTERA_REG_CH6_SEL_IN, dboardIn31Def);
;       alteraWrite(ALTERA_REG_CH7_SEL_IN, dboardIn40Def);
;       alteraWrite(ALTERA_REG_CH8_SEL_IN, dboardIn41Def);
;    #endif   
; #endif 
; }
; 
; /** update the nlc parameters according to the preset */
; #ifdef DTS_NLC
; void updateNlcPresetParams(uint8 preset)
; {
;    switch (preset)
;    {
;       case 0: //light
; 	     nlcCorrectionRatio = nlcLightCorrectionRatio;
; 		 nlcUpperThreshold = nlcLightUpperThreshold;
; 		 nlcLowerThreshold = nlcLightLowerThreshold;
; 		 nlcDeadBand = nlcLightDeadBand;
; 		 nlcNoiseFloor = nlcLightNoiseFloor;
; 		 nlcAttackRise = nlcLightAttackRise;
; 		 nlcReleaseFall = nlcLightReleaseFall;
; 		 nlcFrequencyShaping = nlcLightFrequencyShaping;
; 		 nlcCompressorThreshold = nlcLightCompressorThreshold;
; 		 nlcCompressorRatio = nlcLightCompressorRatio;    
; //	     cprintf("5- nlcCorrectionRatio = %d\n", nlcCorrectionRatio);
; 	  break;
; 
; 	  case 1: //medium
; 	     nlcCorrectionRatio = nlcMediumCorrectionRatio;
; 		 nlcUpperThreshold = nlcMediumUpperThreshold;
; 		 nlcLowerThreshold = nlcMediumLowerThreshold;
; 		 nlcDeadBand = nlcMediumDeadBand;
; 		 nlcNoiseFloor = nlcMediumNoiseFloor;
; 		 nlcAttackRise = nlcMediumAttackRise;
; 		 nlcReleaseFall = nlcMediumReleaseFall;
; 		 nlcFrequencyShaping = nlcMediumFrequencyShaping;
; 		 nlcCompressorThreshold = nlcMediumCompressorThreshold;
; 		 nlcCompressorRatio = nlcMediumCompressorRatio;    
; //	     cprintf("6- nlcCorrectionRatio = %d\n", nlcCorrectionRatio);
;       break;
; 
; 	  case 2: //aggressive
; 	     nlcCorrectionRatio = nlcAggressiveCorrectionRatio;
; 		 nlcUpperThreshold = nlcAggressiveUpperThreshold;
; 		 nlcLowerThreshold = nlcAggressiveLowerThreshold;
; 		 nlcDeadBand = nlcAggressiveDeadBand;
; 		 nlcNoiseFloor = nlcAggressiveNoiseFloor;
; 		 nlcAttackRise = nlcAggressiveAttackRise;
; 		 nlcReleaseFall = nlcAggressiveReleaseFall;
; 		 nlcFrequencyShaping = nlcAggressiveFrequencyShaping;
; 		 nlcCompressorThreshold = nlcAggressiveCompressorThreshold;
; 		 nlcCompressorRatio = nlcAggressiveCompressorRatio;    
; //	     cprintf("7- nlcCorrectionRatio = %d\n", nlcCorrectionRatio);
;       break;
; 	  case 3: //user
; 	     nlcCorrectionRatio = nlcUserCorrectionRatio;
; 		 nlcUpperThreshold = nlcUserUpperThreshold;
; 		 nlcLowerThreshold = nlcUserLowerThreshold;
; 		 nlcDeadBand = nlcUserDeadBand;
; 		 nlcNoiseFloor = nlcUserNoiseFloor;
; 		 nlcAttackRise = nlcUserAttackRise;
; 		 nlcReleaseFall = nlcUserReleaseFall;
; 		 nlcFrequencyShaping = nlcUserFrequencyShaping;
; 		 nlcCompressorThreshold = nlcUserCompressorThreshold;
; 		 nlcCompressorRatio = nlcUserCompressorRatio;    
; //	     cprintf("8- nlcCorrectionRatio = %d\n", nlcCorrectionRatio);
;       break;
;    }
; }
; #endif
; 
; /**
;  * updates the value for output routing according to default/custom state
;  */
; #ifdef COMP_ROUT
; void updateMuxAudioRouting(uint8 def)
; {
	.dbline 3394
;    if (def == 1)
	cpi R16,1
	brne L309
X82:
	.dbline 3395
;    {
	.dbline 3396
;       muxAes1[0] = muxAes10Def;
	ldi R24,24
	sts _muxAes1,R24
	.dbline 3397
;       muxAes1[1] = muxAes11Def;
	ldi R24,25
	sts _muxAes1+1,R24
	.dbline 3398
;       muxAes2[0] = muxAes20Def;
	ldi R24,26
	sts _muxAes2,R24
	.dbline 3399
;       muxAes2[1] = muxAes21Def;
	ldi R24,27
	sts _muxAes2+1,R24
	.dbline 3400
;       muxAes3[0] = muxAes30Def;
	ldi R24,28
	sts _muxAes3,R24
	.dbline 3401
;       muxAes3[1] = muxAes31Def;
	ldi R24,29
	sts _muxAes3+1,R24
	.dbline 3402
;       muxAes4[0] = muxAes40Def;
	ldi R24,6
	sts _muxAes4,R24
	.dbline 3403
;       muxAes4[1] = muxAes41Def;
	ldi R24,7
	sts _muxAes4+1,R24
	.dbline 3404
;       muxAes5[0] = muxAes50Def;
	ldi R24,8
	sts _muxAes5,R24
	.dbline 3405
;       muxAes5[1] = muxAes51Def;
	ldi R24,9
	sts _muxAes5+1,R24
	.dbline 3406
;       muxAes6[0] = muxAes60Def;
	ldi R24,10
	sts _muxAes6,R24
	.dbline 3407
;       muxAes6[1] = muxAes61Def;
	ldi R24,11
	sts _muxAes6+1,R24
	.dbline 3408
;       muxAes7[0] = muxAes70Def;
	ldi R24,12
	sts _muxAes7,R24
	.dbline 3409
;       muxAes7[1] = muxAes71Def;
	ldi R24,13
	sts _muxAes7+1,R24
	.dbline 3410
;       muxAes8[0] = muxAes80Def;
	ldi R24,14
	sts _muxAes8,R24
	.dbline 3411
;       muxAes8[1] = muxAes81Def;
	ldi R24,15
	sts _muxAes8+1,R24
	.dbline 3412
;    }
	xjmp L310
L309:
	.dbline 3413
;    else if (def == 0)
	tst R16
	breq X84
	xjmp L319
X84:
X83:
	.dbline 3414
;    {
	.dbline 3415
;       muxAes1[0] = muxAes1User[0];
	lds R2,_muxAes1User
	sts _muxAes1,R2
	.dbline 3416
;       muxAes1[1] = muxAes1User[1];
	lds R2,_muxAes1User+1
	sts _muxAes1+1,R2
	.dbline 3417
;       muxAes2[0] = muxAes2User[0];
	lds R2,_muxAes2User
	sts _muxAes2,R2
	.dbline 3418
;       muxAes2[1] = muxAes2User[1];
	lds R2,_muxAes2User+1
	sts _muxAes2+1,R2
	.dbline 3419
;       muxAes3[0] = muxAes3User[0];
	lds R2,_muxAes3User
	sts _muxAes3,R2
	.dbline 3420
;       muxAes3[1] = muxAes3User[1];
	lds R2,_muxAes3User+1
	sts _muxAes3+1,R2
	.dbline 3421
;       muxAes4[0] = muxAes4User[0];
	lds R2,_muxAes4User
	sts _muxAes4,R2
	.dbline 3422
;       muxAes4[1] = muxAes4User[1];
	lds R2,_muxAes4User+1
	sts _muxAes4+1,R2
	.dbline 3423
;       muxAes5[0] = muxAes5User[0];
	lds R2,_muxAes5User
	sts _muxAes5,R2
	.dbline 3424
;       muxAes5[1] = muxAes5User[1];
	lds R2,_muxAes5User+1
	sts _muxAes5+1,R2
	.dbline 3425
;       muxAes6[0] = muxAes6User[0];
	lds R2,_muxAes6User
	sts _muxAes6,R2
	.dbline 3426
;       muxAes6[1] = muxAes6User[1];
	lds R2,_muxAes6User+1
	sts _muxAes6+1,R2
	.dbline 3427
;       muxAes7[0] = muxAes7User[0];
	lds R2,_muxAes7User
	sts _muxAes7,R2
	.dbline 3428
;       muxAes7[1] = muxAes7User[1];
	lds R2,_muxAes7User+1
	sts _muxAes7+1,R2
	.dbline 3429
;       muxAes8[0] = muxAes8User[0];
	lds R2,_muxAes8User
	sts _muxAes8,R2
	.dbline 3430
;       muxAes8[1] = muxAes8User[1];
	lds R2,_muxAes8User+1
	sts _muxAes8+1,R2
	.dbline 3431
;    }
L319:
L310:
	.dbline -2
L308:
	.dbline 0 ; func end
	ret
	.dbsym r def 16 c
	.dbend
	.dbfunc e updateDboardAudio _updateDboardAudio fV
;            def -> R16
	.even
_updateDboardAudio::
	.dbline -1
	.dbline 3440
; }
; #endif
; 
; /**
;  * updates the values for dboard input routing according to default/custom state
;  */
; #ifdef COMP_ROUT
; void updateDboardAudio(uint8 def)
; {
	.dbline 3441
;    if (def == 1)
	cpi R16,1
	brne L338
X85:
	.dbline 3442
;    {
	.dbline 3443
;       dboardIn1[0] = dboardIn10Def;
	clr R2
	sts _dboardIn1,R2
	.dbline 3444
;       dboardIn1[1] = dboardIn11Def;
	ldi R24,1
	sts _dboardIn1+1,R24
	.dbline 3445
;       dboardIn2[0] = dboardIn20Def;
	ldi R24,2
	sts _dboardIn2,R24
	.dbline 3446
;       dboardIn2[1] = dboardIn21Def;
	ldi R24,3
	sts _dboardIn2+1,R24
	.dbline 3447
;       dboardIn3[0] = dboardIn30Def;
	ldi R24,4
	sts _dboardIn3,R24
	.dbline 3448
;       dboardIn3[1] = dboardIn31Def;
	ldi R24,5
	sts _dboardIn3+1,R24
	.dbline 3449
;       dboardIn4[0] = dboardIn40Def;
	ldi R24,6
	sts _dboardIn4,R24
	.dbline 3450
;       dboardIn4[1] = dboardIn41Def;
	ldi R24,7
	sts _dboardIn4+1,R24
	.dbline 3451
;    }
	xjmp L339
L338:
	.dbline 3452
;    else if (def == 0)
	tst R16
	brne L344
X86:
	.dbline 3453
;    {
	.dbline 3454
;       dboardIn1[0] = dboardIn1User[0];
	lds R2,_dboardIn1User
	sts _dboardIn1,R2
	.dbline 3455
;       dboardIn1[1] = dboardIn1User[1];
	lds R2,_dboardIn1User+1
	sts _dboardIn1+1,R2
	.dbline 3456
;       dboardIn2[0] = dboardIn2User[0];
	lds R2,_dboardIn2User
	sts _dboardIn2,R2
	.dbline 3457
;       dboardIn2[1] = dboardIn2User[1];
	lds R2,_dboardIn2User+1
	sts _dboardIn2+1,R2
	.dbline 3458
;       dboardIn3[0] = dboardIn3User[0];
	lds R2,_dboardIn3User
	sts _dboardIn3,R2
	.dbline 3459
;       dboardIn3[1] = dboardIn3User[1];
	lds R2,_dboardIn3User+1
	sts _dboardIn3+1,R2
	.dbline 3460
;       dboardIn4[0] = dboardIn4User[0];
	lds R2,_dboardIn4User
	sts _dboardIn4,R2
	.dbline 3461
;       dboardIn4[1] = dboardIn4User[1];
	lds R2,_dboardIn4User+1
	sts _dboardIn4+1,R2
	.dbline 3462
;    }
L344:
L339:
	.dbline -2
L337:
	.dbline 0 ; func end
	ret
	.dbsym r def 16 c
	.dbend
	.dbfunc e getCardAlarm _getCardAlarm fI
	.even
_getCardAlarm::
	.dbline -1
	.dbline 3467
; }
; #endif
; 
; int getCardAlarm(void)
; {
	.dbline 3468
;    return cardAlarm;
	lds R16,_cardAlarm
	lds R17,_cardAlarm+1
	.dbline -2
L354:
	.dbline 0 ; func end
	ret
	.dbend
; }
