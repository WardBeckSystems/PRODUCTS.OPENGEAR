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
	.byte 30,31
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
	.byte 30,31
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
_dtsNlcPreset:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbsym s dtsNlcPreset _dtsNlcPreset c
_nlcTargetLevel:
	.blkb 1
	.area idata
	.byte 16
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbsym s nlcTargetLevel _nlcTargetLevel c
_nlcOutputMode:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbsym s nlcOutputMode _nlcOutputMode c
_nlcInShortAvg:
	.blkb 4
	.area idata
	.word 0x0,0x0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbsym s nlcInShortAvg _nlcInShortAvg D
_nlcInTruePeak:
	.blkb 4
	.area idata
	.word 0x0,0x0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbsym s nlcInTruePeak _nlcInTruePeak D
_nlcOutShortAvg:
	.blkb 4
	.area idata
	.word 0x0,0x0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbsym s nlcOutShortAvg _nlcOutShortAvg D
_nlcOutTruePeak:
	.blkb 4
	.area idata
	.word 0x0,0x0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbsym s nlcOutTruePeak _nlcOutTruePeak D
_nlcOutCorrection:
	.blkb 4
	.area idata
	.word 0x0,0x0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbsym s nlcOutCorrection _nlcOutCorrection D
_nlcOutCompression:
	.blkb 4
	.area idata
	.word 0x0,0x0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbsym s nlcOutCompression _nlcOutCompression D
_nlcAuxInShortAvg:
	.blkb 4
	.area idata
	.word 0x0,0x0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbsym s nlcAuxInShortAvg _nlcAuxInShortAvg D
_nlcAuxInTruePeak:
	.blkb 4
	.area idata
	.word 0x0,0x0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbsym s nlcAuxInTruePeak _nlcAuxInTruePeak D
_nlcAuxOutShortAvg:
	.blkb 4
	.area idata
	.word 0x0,0x0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbsym s nlcAuxOutShortAvg _nlcAuxOutShortAvg D
_nlcAuxOutTruePeak:
	.blkb 4
	.area idata
	.word 0x0,0x0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbsym s nlcAuxOutTruePeak _nlcAuxOutTruePeak D
_nlcAuxOutCorrection:
	.blkb 4
	.area idata
	.word 0x0,0x0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbsym s nlcAuxOutCorrection _nlcAuxOutCorrection D
_nlcAuxOutCompression:
	.blkb 4
	.area idata
	.word 0x0,0x0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbsym s nlcAuxOutCompression _nlcAuxOutCompression D
_nlcUserCorrectionRatio:
	.blkb 1
	.area idata
	.byte 80
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbsym s nlcUserCorrectionRatio _nlcUserCorrectionRatio c
_nlcUserUpperThreshold:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbsym s nlcUserUpperThreshold _nlcUserUpperThreshold c
_nlcUserLowerThreshold:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbsym s nlcUserLowerThreshold _nlcUserLowerThreshold c
_nlcUserDeadBand:
	.blkb 1
	.area idata
	.byte 12
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbsym s nlcUserDeadBand _nlcUserDeadBand c
_nlcUserNoiseFloor:
	.blkb 1
	.area idata
	.byte 30
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbsym s nlcUserNoiseFloor _nlcUserNoiseFloor c
_nlcUserAttackRise:
	.blkb 1
	.area idata
	.byte 50
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbsym s nlcUserAttackRise _nlcUserAttackRise c
_nlcUserReleaseFall:
	.blkb 2
	.area idata
	.word 220
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbsym s nlcUserReleaseFall _nlcUserReleaseFall i
_nlcUserFrequencyShaping:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbsym s nlcUserFrequencyShaping _nlcUserFrequencyShaping c
_nlcUserCompressorThreshold:
	.blkb 1
	.area idata
	.byte 5
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbsym s nlcUserCompressorThreshold _nlcUserCompressorThreshold c
_nlcUserCompressorRatio:
	.blkb 1
	.area idata
	.byte 50
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbsym s nlcUserCompressorRatio _nlcUserCompressorRatio c
_nlcCorrectionRatio:
	.blkb 1
	.area idata
	.byte 80
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbsym s nlcCorrectionRatio _nlcCorrectionRatio c
_nlcUpperThreshold:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbsym s nlcUpperThreshold _nlcUpperThreshold c
_nlcLowerThreshold:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbsym s nlcLowerThreshold _nlcLowerThreshold c
_nlcDeadBand:
	.blkb 1
	.area idata
	.byte 12
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbsym s nlcDeadBand _nlcDeadBand c
_nlcNoiseFloor:
	.blkb 1
	.area idata
	.byte 30
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbsym s nlcNoiseFloor _nlcNoiseFloor c
_nlcAttackRise:
	.blkb 1
	.area idata
	.byte 50
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbsym s nlcAttackRise _nlcAttackRise c
_nlcReleaseFall:
	.blkb 2
	.area idata
	.word 220
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbsym s nlcReleaseFall _nlcReleaseFall i
_nlcFrequencyShaping:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbsym s nlcFrequencyShaping _nlcFrequencyShaping c
_nlcCompressorThreshold:
	.blkb 1
	.area idata
	.byte 5
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbsym s nlcCompressorThreshold _nlcCompressorThreshold c
_nlcCompressorRatio:
	.blkb 1
	.area idata
	.byte 50
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\settings.c
	.dbsym s nlcCompressorRatio _nlcCompressorRatio c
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
	.dbfunc s readDtsNlcPreset _readDtsNlcPreset fc
;       selector -> R20
;           dips -> R16
	.even
_readDtsNlcPreset:
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 418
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
;    uint8 selector = 0;
;    if ((dips & BIT3) != 0)
;       selector += 1;
;    if ((dips & BIT2) != 0)
;       selector += 2;
; 	  
;    if (selector > 1)
;       selector = 5;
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
; 
; /**
;  * read the DTS NLC Preset from dipswitch bit[3:4]
;  */
; #ifdef DTS_NLC
; static uint8 readDtsNlcPreset(uint8 dips)
; {
	.dbline 419
;    uint8 selector = 0;
	clr R20
	.dbline 420
;    if ((dips & BIT4) != 0)
	sbrs R16,4
	rjmp L9
X2:
	.dbline 421
;       selector += 1;
	inc R20
L9:
	.dbline 422
;    if ((dips & BIT3) != 0)
	sbrs R16,3
	rjmp L11
X3:
	.dbline 423
;       selector += 2;
	subi R20,254    ; addi 2
L11:
	.dbline 425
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
	.dbfunc s readNlcOutputMode _readNlcOutputMode fc
;           dips -> R16
	.even
_readNlcOutputMode:
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 434
; }
; #endif
;  
; /**
;  * read the DTS NLC output mode from dipswitch bit[2]
;  */
; #ifdef DTS_NLC
; static uint8 readNlcOutputMode(uint8 dips)
; {
	.dbline 435
;    return ((dips & BIT2) != 0 ? TRUE : FALSE);
	sbrs R16,2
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
	.dbfunc s readNlcTargetLevel _readNlcTargetLevel fc
;       selector -> R20
;           dips -> R16
	.even
_readNlcTargetLevel:
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 444
; }
; #endif
; 
; /**
;  *  read the DTS NLC Target level from the dip switch 2 on bit[0:3]
;  */
; #ifdef DTS_NLC
; static uint8 readNlcTargetLevel(uint8 dips)
; {
	.dbline 445
;    uint8 selector = 0;
	clr R20
	.dbline 446
;    if ((dips & BIT4) != 0)
	sbrs R16,4
	rjmp L17
X5:
	.dbline 447
;       selector += 1;
	inc R20
L17:
	.dbline 448
;    if ((dips & BIT5) != 0)
	sbrs R16,5
	rjmp L19
X6:
	.dbline 449
;       selector += 2;
	subi R20,254    ; addi 2
L19:
	.dbline 450
;    if ((dips & BIT6) != 0)
	sbrs R16,6
	rjmp L21
X7:
	.dbline 451
;       selector += 4;
	subi R20,252    ; addi 4
L21:
	.dbline 452
;    if ((dips & BIT7) != 0)
	sbrs R16,7
	rjmp L23
X8:
	.dbline 453
;       selector += 8;
	subi R20,248    ; addi 8
L23:
	.dbline 455
;    
;    selector += 5;   
	subi R20,251    ; addi 5
	.dbline 457
; 	  	  
;    return selector;
	mov R16,R20
	.dbline -2
L16:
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
	xcall push_xgset303C
	.dbline -1
	.dbline 468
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
	breq X46
	xjmp L26
X46:
X9:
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
	brsh L36
X10:
	.dbline 524
; 	     muxAes1User[0] = 0x18;   
	ldi R24,24
	sts _muxAes1User,R24
L36:
	.dbline 525
; 	  if (muxAes1User[1] > 0x1F)
	ldi R24,31
	lds R2,_muxAes1User+1
	cp R24,R2
	brsh L38
X11:
	.dbline 526
; 	     muxAes1User[1] = 0x19;   
	ldi R24,25
	sts _muxAes1User+1,R24
L38:
	.dbline 527
; 	  if (muxAes2User[0] > 0x1F)
	ldi R24,31
	lds R2,_muxAes2User
	cp R24,R2
	brsh L42
X12:
	.dbline 528
; 	     muxAes2User[0] = 0x1A;   
	ldi R24,26
	sts _muxAes2User,R24
L42:
	.dbline 529
; 	  if (muxAes2User[1] > 0x1F)
	ldi R24,31
	lds R2,_muxAes2User+1
	cp R24,R2
	brsh L44
X13:
	.dbline 530
; 	     muxAes2User[1] = 0x1B;   
	ldi R24,27
	sts _muxAes2User+1,R24
L44:
	.dbline 531
; 	  if (muxAes3User[0] > 0x1F)
	ldi R24,31
	lds R2,_muxAes3User
	cp R24,R2
	brsh L48
X14:
	.dbline 532
; 	     muxAes3User[0] = 0x1C;   
	ldi R24,28
	sts _muxAes3User,R24
L48:
	.dbline 533
; 	  if (muxAes3User[1] > 0x1F)
	ldi R24,31
	lds R2,_muxAes3User+1
	cp R24,R2
	brsh L50
X15:
	.dbline 534
; 	     muxAes3User[1] = 0x1D;   
	ldi R24,29
	sts _muxAes3User+1,R24
L50:
	.dbline 535
; 	  if (muxAes4User[0] > 0x1F)
	ldi R24,31
	lds R2,_muxAes4User
	cp R24,R2
	brsh L54
X16:
	.dbline 536
; 	     muxAes4User[0] = 0x1E;
	ldi R24,30
	sts _muxAes4User,R24
L54:
	.dbline 541
; #ifdef DTS_UPMIX
;       if (muxAes4User[0] == 0x1E)
; 	     muxAes4User[0] = 0x06;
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
	.dbline 547
; #ifdef DTS_UPMIX
;       if (muxAes4User[1] == 0x1F)
; 	     muxAes4User[1] = 0x07;
; #endif
; 	  if (muxAes5User[0] > 0x1F)
	ldi R24,31
	lds R2,_muxAes5User
	cp R24,R2
	brsh L60
X18:
	.dbline 548
; 	     muxAes5User[0] = 0x08;   
	ldi R24,8
	sts _muxAes5User,R24
L60:
	.dbline 549
; 	  if (muxAes5User[1] > 0x1F)
	ldi R24,31
	lds R2,_muxAes5User+1
	cp R24,R2
	brsh L62
X19:
	.dbline 550
; 	     muxAes5User[1] = 0x09;   
	ldi R24,9
	sts _muxAes5User+1,R24
L62:
	.dbline 551
; 	  if (muxAes6User[0] > 0x1F)
	ldi R24,31
	lds R2,_muxAes6User
	cp R24,R2
	brsh L66
X20:
	.dbline 552
; 	     muxAes6User[0] = 0x0A;   
	ldi R24,10
	sts _muxAes6User,R24
L66:
	.dbline 553
; 	  if (muxAes6User[1] > 0x1F)
	ldi R24,31
	lds R2,_muxAes6User+1
	cp R24,R2
	brsh L68
X21:
	.dbline 554
; 	     muxAes6User[1] = 0x0B;   
	ldi R24,11
	sts _muxAes6User+1,R24
L68:
	.dbline 555
; 	  if (muxAes7User[0] > 0x1F)
	ldi R24,31
	lds R2,_muxAes7User
	cp R24,R2
	brsh L72
X22:
	.dbline 556
; 	     muxAes7User[0] = 0x0C;   
	ldi R24,12
	sts _muxAes7User,R24
L72:
	.dbline 557
; 	  if (muxAes7User[1] > 0x1F)
	ldi R24,31
	lds R2,_muxAes7User+1
	cp R24,R2
	brsh L74
X23:
	.dbline 558
; 	     muxAes7User[1] = 0x0D;   
	ldi R24,13
	sts _muxAes7User+1,R24
L74:
	.dbline 559
; 	  if (muxAes8User[0] > 0x1F)
	ldi R24,31
	lds R2,_muxAes8User
	cp R24,R2
	brsh L78
X24:
	.dbline 560
; 	     muxAes8User[0] = 0x0E;   
	ldi R24,14
	sts _muxAes8User,R24
L78:
	.dbline 561
; 	  if (muxAes8User[1] > 0x1F)
	ldi R24,31
	lds R2,_muxAes8User+1
	cp R24,R2
	brsh L80
X25:
	.dbline 562
; 	     muxAes8User[1] = 0x0F; 
	ldi R24,15
	sts _muxAes8User+1,R24
L80:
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
	brsh L84
X26:
	.dbline 568
; 	     dboardIn1User[0] = 0x00;
	clr R2
	sts _dboardIn1User,R2
L84:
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
	brsh L87
X27:
	.dbline 572
; 	     dboardIn1User[1] = 0x01;
	ldi R24,1
	sts _dboardIn1User+1,R24
L87:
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
	brsh L91
X28:
	.dbline 576
; 	     dboardIn2User[0] = 0x02;
	ldi R24,2
	sts _dboardIn2User,R24
L91:
	.dbline 584
; #ifdef DTS_UPMIX
;       dboardIn2User[0] = 0x02;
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
	brsh L94
X29:
	.dbline 586
; 	     dboardIn2User[1] = 0x03;
	ldi R24,3
	sts _dboardIn2User+1,R24
L94:
	.dbline 594
; #ifdef DTS_UPMIX
;       dboardIn2User[1] = 0x03;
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
	brsh L98
X30:
	.dbline 596
; 	     dboardIn3User[0] = 0x04;
	ldi R24,4
	sts _dboardIn3User,R24
L98:
	.dbline 604
; #ifdef DTS_UPMIX
;       dboardIn3User[0] = 0x04;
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
	brsh L101
X31:
	.dbline 606
; 	     dboardIn3User[1] = 0x05;
	ldi R24,5
	sts _dboardIn3User+1,R24
L101:
	.dbline 614
; #ifdef DTS_UPMIX
;       dboardIn3User[1] = 0x05;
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
	brsh L105
X32:
	.dbline 616
; 	     dboardIn4User[0] = 0x06;
	ldi R24,6
	sts _dboardIn4User,R24
L105:
	.dbline 624
; #ifdef DTS_UPMIX
;       dboardIn4User[0] = 0x06;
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
	brsh L108
X33:
	.dbline 626
; 	     dboardIn4User[1] = 0x07;
	ldi R24,7
	sts _dboardIn4User+1,R24
L108:
	.dbline 637
; #ifdef DTS_UPMIX
;       dboardIn4User[1] = 0x07;
; #endif
; #ifdef DOLBY_DECODER
;       dboardIn4User[1] = 0x07;
; #endif
; #endif
; #endif
; 
; #ifdef DTS_NLC
;    	  nlcUserCorrectionRatio = eepromReadByte(NLC_USER_COR_RATE_ADD);
	ldi R16,61
	ldi R17,0
	xcall _eepromReadByte
	mov R10,R16
	sts _nlcUserCorrectionRatio,R10
	.dbline 638
;    	  if (nlcUserCorrectionRatio > 100)
	ldi R24,100
	cp R24,R16
	brsh L112
X34:
	.dbline 639
; 	     nlcUserCorrectionRatio = 80;
	ldi R24,80
	sts _nlcUserCorrectionRatio,R24
L112:
	.dbline 640
; 	  nlcUserUpperThreshold = eepromReadByte(NLC_USER_UP_THRSH_ADD);
	ldi R16,62
	ldi R17,0
	xcall _eepromReadByte
	mov R10,R16
	sts _nlcUserUpperThreshold,R10
	.dbline 641
; 	  if (nlcUserUpperThreshold > 20)
	ldi R24,20
	cp R24,R16
	brsh L114
X35:
	.dbline 642
; 	     nlcUserUpperThreshold = 0;
	clr R2
	sts _nlcUserUpperThreshold,R2
L114:
	.dbline 643
;    	  nlcUserLowerThreshold = eepromReadByte(NLC_USER_LO_THRSH_ADD);
	ldi R16,63
	ldi R17,0
	xcall _eepromReadByte
	mov R10,R16
	sts _nlcUserLowerThreshold,R10
	.dbline 644
; 	  if (nlcUserLowerThreshold > 20)
	ldi R24,20
	cp R24,R16
	brsh L116
X36:
	.dbline 645
; 	     nlcUserLowerThreshold = 0;
	clr R2
	sts _nlcUserLowerThreshold,R2
L116:
	.dbline 646
;    	  nlcUserDeadBand = eepromReadByte(NLC_USER_DEAD_BND_ADD);
	ldi R16,64
	ldi R17,0
	xcall _eepromReadByte
	mov R10,R16
	sts _nlcUserDeadBand,R10
	.dbline 647
; 	  if (nlcUserDeadBand > 20)
	ldi R24,20
	cp R24,R16
	brsh L118
X37:
	.dbline 648
; 	     nlcUserDeadBand = 12;
	ldi R24,12
	sts _nlcUserDeadBand,R24
L118:
	.dbline 649
;    	  nlcUserNoiseFloor = eepromReadByte(NLC_USER_NOISE_FL_ADD);
	ldi R16,65
	ldi R17,0
	xcall _eepromReadByte
	mov R10,R16
	sts _nlcUserNoiseFloor,R10
	.dbline 650
; 	  if (nlcUserNoiseFloor > 60)
	ldi R24,60
	cp R24,R16
	brsh L120
X38:
	.dbline 651
; 	     nlcUserNoiseFloor = 30;
	ldi R24,30
	sts _nlcUserNoiseFloor,R24
L120:
	.dbline 652
;    	  nlcUserAttackRise = eepromReadByte(NLC_USER_ATTACK_ADD);
	ldi R16,66
	ldi R17,0
	xcall _eepromReadByte
	mov R10,R16
	sts _nlcUserAttackRise,R10
	.dbline 653
;    	  if ((nlcUserAttackRise > 150) || (nlcUserAttackRise < 5))
	mov R20,R10
	ldi R24,150
	cp R24,R16
	brlo L124
X39:
	cpi R16,5
	brsh L122
X40:
L124:
	.dbline 654
; 	     nlcUserAttackRise = 50;
	ldi R24,50
	sts _nlcUserAttackRise,R24
L122:
	.dbline 655
; 	  nlcUserReleaseFall = eepromReadByte(NLC_USER_RELEASE1_ADD) << 8 | eepromReadByte(NLC_USER_RELEASE2_ADD);
	ldi R16,67
	ldi R17,0
	xcall _eepromReadByte
	mov R10,R16
	ldi R16,71
	ldi R17,0
	xcall _eepromReadByte
	mov R12,R16
	mov R3,R10
	mov R2,R12
	sts _nlcUserReleaseFall+1,R3
	sts _nlcUserReleaseFall,R2
	.dbline 656
;    	  if ((nlcUserReleaseFall > 500) || (nlcUserReleaseFall < 20))
	movw R20,R2
	ldi R24,500
	ldi R25,1
	cp R24,R2
	cpc R25,R3
	brlo L127
X41:
	cpi R20,20
	ldi R30,0
	cpc R21,R30
	brsh L125
X42:
L127:
	.dbline 657
; 	     nlcUserReleaseFall = 220;
	ldi R24,220
	ldi R25,0
	sts _nlcUserReleaseFall+1,R25
	sts _nlcUserReleaseFall,R24
L125:
	.dbline 658
; 	  nlcUserFrequencyShaping = eepromReadByte(NLC_USER_FREQ_SHP_ADD);
	ldi R16,68
	ldi R17,0
	xcall _eepromReadByte
	mov R10,R16
	sts _nlcUserFrequencyShaping,R10
	.dbline 659
; 	  if (nlcUserFrequencyShaping > 100)
	ldi R24,100
	cp R24,R16
	brsh L128
X43:
	.dbline 660
; 	     nlcUserFrequencyShaping = 0;
	clr R2
	sts _nlcUserFrequencyShaping,R2
L128:
	.dbline 661
;    	  nlcUserCompressorThreshold = eepromReadByte(NLC_USER_COMP_THR_ADD);
	ldi R16,69
	ldi R17,0
	xcall _eepromReadByte
	mov R10,R16
	sts _nlcUserCompressorThreshold,R10
	.dbline 662
; 	  if (nlcUserCompressorThreshold > 16)
	ldi R24,16
	cp R24,R16
	brsh L130
X44:
	.dbline 663
; 	     nlcUserCompressorThreshold = 5;
	ldi R24,5
	sts _nlcUserCompressorThreshold,R24
L130:
	.dbline 664
;    	  nlcUserCompressorRatio = eepromReadByte(NLC_USER_COMP_RAT_ADD);
	ldi R16,70
	ldi R17,0
	xcall _eepromReadByte
	mov R10,R16
	sts _nlcUserCompressorRatio,R10
	.dbline 665
; 	  if (nlcUserCompressorRatio > 100)
	ldi R24,100
	cp R24,R16
	brlo X47
	xjmp L27
X47:
X45:
	.dbline 666
; 	     nlcUserCompressorRatio = 50;
	ldi R24,50
	sts _nlcUserCompressorRatio,R24
	.dbline 668
; #endif
;    }
	xjmp L27
L26:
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
	.dbline 692
; #ifdef DTS_UPMIX
; 	  muxAes4User[0] = 0x06;
; #endif
; 	  muxAes4User[1] = 0x1F;   
	ldi R24,31
	sts _muxAes4User+1,R24
	.dbline 697
; #ifdef DTS_UPMIX
; 	  muxAes4User[1] = 0x07;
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
	.dbline 717
; #endif
; 
; #ifdef DTS_NLC
; 	  nlcUserCorrectionRatio = 80;
	ldi R24,80
	sts _nlcUserCorrectionRatio,R24
	.dbline 718
; 	  nlcUserUpperThreshold = 0;
	sts _nlcUserUpperThreshold,R2
	.dbline 719
; 	  nlcUserLowerThreshold = 0;
	sts _nlcUserLowerThreshold,R2
	.dbline 720
; 	  nlcUserDeadBand = 12;
	ldi R24,12
	sts _nlcUserDeadBand,R24
	.dbline 721
; 	  nlcUserNoiseFloor = 30;
	ldi R24,30
	sts _nlcUserNoiseFloor,R24
	.dbline 722
; 	  nlcUserAttackRise = 50;
	ldi R24,50
	sts _nlcUserAttackRise,R24
	.dbline 723
; 	  nlcUserReleaseFall = 220;
	ldi R24,220
	ldi R25,0
	sts _nlcUserReleaseFall+1,R25
	sts _nlcUserReleaseFall,R24
	.dbline 724
; 	  nlcUserFrequencyShaping = 0;
	sts _nlcUserFrequencyShaping,R2
	.dbline 725
; 	  nlcUserCompressorThreshold = 5;
	ldi R24,5
	sts _nlcUserCompressorThreshold,R24
	.dbline 726
; 	  nlcUserCompressorRatio = 50;
	ldi R24,50
	sts _nlcUserCompressorRatio,R24
	.dbline 728
; #endif
;    }
L27:
	.dbline -2
L25:
	.dbline 0 ; func end
	xjmp pop_xgset303C
	.dbend
	.dbfunc s loadSettingsFromEE _loadSettingsFromEE fV
	.even
_loadSettingsFromEE:
	st -y,R10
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
	breq X50
	xjmp L147
X50:
X48:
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
	.dbline 769
; #endif		    
; #ifdef DOLBY_DECODER
;       dialnormSetting = eepromReadByte(DIAL_NORM_ADD) & 0x01;  // legal values 0-1
;       dolbySelector = eepromReadByte(DOLBY_SEL_ADD) & 0x03;    // legal values 0-3
; #endif	  
; #ifdef DTS_UPMIX
;    	  dtsUmLfeFunc = eepromReadByte(DTS_UM_LFE_ADD) & 0x01;  //legal values 0-1
;    	  dtsUmOutMode = eepromReadByte(DTS_UM_OUT_ADD) & 0x07;  //legal values 0,1,5
; 	  if (dtsUmOutMode > 1)
; 	     dtsUmOutMode = 5;
;       dtsSelector = eepromReadByte(DTS_SELECT_ADD) & 0x03;   //legal values 0-3
; 	  dtsUmOutLimiter = eepromReadByte(DTS_UM_LIMITER_ADD) & 0x01;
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
	ldi R16,51
	ldi R17,0
	xcall _eepromReadByte
	mov R20,R16
	mov R24,R20
	andi R24,3
	sts _dtsNlcPreset,R24
	.dbline 770
; 	  nlcTargetLevel = eepromReadByte(NLC_TARGET_LEVEL_ADD);
	ldi R16,52
	ldi R17,0
	xcall _eepromReadByte
	mov R10,R16
	sts _nlcTargetLevel,R10
	.dbline 771
; 	  if (nlcTargetLevel > 39)       //legal values 0-39
	ldi R24,39
	cp R24,R16
	brsh L149
X49:
	.dbline 772
; 	     nlcTargetLevel = 0;
	clr R2
	sts _nlcTargetLevel,R2
L149:
	.dbline 773
; 	  nlcOutputMode = eepromReadByte(NLC_OUTPUT_LEVEL_ADD) & 0x01; //legal values 0-1
	ldi R16,53
	ldi R17,0
	xcall _eepromReadByte
	mov R20,R16
	mov R24,R20
	andi R24,1
	sts _nlcOutputMode,R24
	.dbline 775
; 
;       updateNlcPresetParams(dtsNlcPreset);		 
	lds R16,_dtsNlcPreset
	xcall _updateNlcPresetParams
	.dbline 778
; #endif	  
; //	  cprintf("restored settings\n");
;    }
	xjmp L148
L147:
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
	.dbline 807
; #endif		    
; #ifdef DOLBY_DECODER
;       dialnormSetting = 0x01;  
;       dolbySelector = 0x00;    
; #endif	  
; #ifdef DTS_UPMIX
;    	  dtsUmLfeFunc = 0x00;  
;    	  dtsUmOutMode = 0x05; 
;       dtsSelector = 0x00;   
; 	  dtsUmOutLimiter = 0x01;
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
	clr R2
	sts _dtsNlcPreset,R2
	.dbline 808
; 	  nlcTargetLevel = 16;
	ldi R24,16
	sts _nlcTargetLevel,R24
	.dbline 809
; 	  nlcOutputMode = 0x00;
	sts _nlcOutputMode,R2
	.dbline 811
; 
;       updateNlcPresetParams(dtsNlcPreset);		 
	mov R16,R2
	xcall _updateNlcPresetParams
	.dbline 814
; #endif	  
; //	  cprintf("restored settings\n");
;    }
L148:
	.dbline -2
L146:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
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
L151:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc s saveDtsNlcSettingsToEE _saveDtsNlcSettingsToEE fV
	.even
_saveDtsNlcSettingsToEE:
	.dbline -1
	.dbline 918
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
;    eepromWriteByte(SYNC_WORD_ADD, 0xAA);
;    eepromWriteByte(DTS_UM_LFE_ADD, dtsUmLfeFunc);
;    eepromWriteByte(DTS_UM_OUT_ADD, dtsUmOutMode);
;    eepromWriteByte(DTS_SELECT_ADD, dtsSelector);
;    eepromWriteByte(DTS_UM_LIMITER_ADD, dtsUmOutLimiter);
; #ifdef COMP_ROUT   
;    eepromWriteByte(DB_IN_1_L_ADD, dboardIn1User[0]);
;    eepromWriteByte(DB_IN_1_R_ADD, dboardIn1User[1]);
;    eepromWriteByte(DEFAULT_DB_IN_ADD, dboardDefaultInputs);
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
	.dbline 919
;    eepromWriteByte(SYNC_WORD_ADD, 0xAA);
	ldi R18,170
	ldi R16,10
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 920
;    eepromWriteByte(NLC_TARGET_LEVEL_ADD, nlcTargetLevel);
	lds R18,_nlcTargetLevel
	ldi R16,52
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 921
;    eepromWriteByte(NLC_OUTPUT_LEVEL_ADD, nlcOutputMode);
	lds R18,_nlcOutputMode
	ldi R16,53
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 924
; 
; #ifdef COMP_ROUT   
;    eepromWriteByte(DB_IN_1_L_ADD, dboardIn1User[0]);
	lds R18,_dboardIn1User
	ldi R16,45
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 925
;    eepromWriteByte(DB_IN_1_R_ADD, dboardIn1User[1]);
	lds R18,_dboardIn1User+1
	ldi R16,46
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 926
;    eepromWriteByte(DB_IN_2_L_ADD, dboardIn2User[0]);
	lds R18,_dboardIn2User
	ldi R16,47
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 927
;    eepromWriteByte(DB_IN_2_R_ADD, dboardIn2User[1]);
	lds R18,_dboardIn2User+1
	ldi R16,48
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 928
;    eepromWriteByte(DB_IN_3_L_ADD, dboardIn3User[0]);
	lds R18,_dboardIn3User
	ldi R16,49
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 929
;    eepromWriteByte(DB_IN_3_R_ADD, dboardIn3User[1]);
	lds R18,_dboardIn3User+1
	ldi R16,50
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 930
;    eepromWriteByte(DB_IN_4_L_ADD, dboardIn4User[0]);
	lds R18,_dboardIn4User
	ldi R16,34
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 931
;    eepromWriteByte(DB_IN_4_R_ADD, dboardIn4User[1]);
	lds R18,_dboardIn4User+1
	ldi R16,35
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 932
;    eepromWriteByte(DEFAULT_DB_IN_ADD, dboardDefaultInputs);
	lds R18,_dboardDefaultInputs
	ldi R16,97
	ldi R17,0
	xcall _eepromWriteByte
	.dbline -2
L160:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc s saveNlcUserParametersToEE _saveNlcUserParametersToEE fV
;           temp -> R10
	.even
_saveNlcUserParametersToEE:
	st -y,R10
	st -y,R11
	.dbline -1
	.dbline 943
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
	.dbline 946
;    unsigned char temp;
;    
;    eepromWriteByte(SYNC_WORD_ADD, 0xAA);
	ldi R18,170
	ldi R16,10
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 947
;    eepromWriteByte(DTS_NLC_PRESET_ADD, dtsNlcPreset);
	lds R18,_dtsNlcPreset
	ldi R16,51
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 948
;    if (dtsNlcPreset == 3)
	lds R24,_dtsNlcPreset
	cpi R24,3
	breq X52
	xjmp L166
X52:
X51:
	.dbline 949
;    {
	.dbline 950
;       eepromWriteByte(NLC_USER_COR_RATE_ADD, nlcUserCorrectionRatio);
	lds R18,_nlcUserCorrectionRatio
	ldi R16,61
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 951
;       eepromWriteByte(NLC_USER_UP_THRSH_ADD, nlcUserUpperThreshold);
	lds R18,_nlcUserUpperThreshold
	ldi R16,62
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 952
;       eepromWriteByte(NLC_USER_LO_THRSH_ADD, nlcUserLowerThreshold);
	lds R18,_nlcUserLowerThreshold
	ldi R16,63
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 953
;       eepromWriteByte(NLC_USER_DEAD_BND_ADD, nlcUserDeadBand);
	lds R18,_nlcUserDeadBand
	ldi R16,64
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 954
;       eepromWriteByte(NLC_USER_NOISE_FL_ADD, nlcUserNoiseFloor);
	lds R18,_nlcUserNoiseFloor
	ldi R16,65
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 955
;       eepromWriteByte(NLC_USER_ATTACK_ADD, nlcUserAttackRise);
	lds R18,_nlcUserAttackRise
	ldi R16,66
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 956
;       temp = nlcUserReleaseFall >> 8;
	lds R10,_nlcUserReleaseFall
	lds R11,_nlcUserReleaseFall+1
	mov R10,R11
	clr R11
	.dbline 957
;       eepromWriteByte(NLC_USER_RELEASE1_ADD, temp);
	mov R18,R10
	ldi R16,67
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 958
;       temp = nlcUserReleaseFall & 0xFF;
	lds R24,_nlcUserReleaseFall
	lds R25,_nlcUserReleaseFall+1
	andi R25,0
	mov R10,R24
	.dbline 959
;       eepromWriteByte(NLC_USER_RELEASE2_ADD, temp);
	mov R18,R24
	ldi R16,71
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 960
;       eepromWriteByte(NLC_USER_FREQ_SHP_ADD, nlcUserFrequencyShaping);
	lds R18,_nlcUserFrequencyShaping
	ldi R16,68
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 961
;       eepromWriteByte(NLC_USER_COMP_THR_ADD, nlcUserCompressorThreshold);
	lds R18,_nlcUserCompressorThreshold
	ldi R16,69
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 962
;       eepromWriteByte(NLC_USER_COMP_RAT_ADD, nlcUserCompressorRatio);
	lds R18,_nlcUserCompressorRatio
	ldi R16,70
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 963
;    }	  
L166:
	.dbline -2
L165:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r temp 10 c
	.dbend
	.dbfunc e initSettings _initSettings fV
	.even
_initSettings::
	xcall push_xgset300C
	.dbline -1
	.dbline 975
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
	rjmp L169
X53:
	ldi R20,1
	ldi R21,0
	xjmp L170
L169:
	clr R20
	clr R21
L170:
	sts _dashboardEnabled,R20
	.dbline 981
;    dipsEnabled      = ((dipSwitch & BIT6) == 0 ? TRUE : FALSE);
	lds R2,_dipSwitch
	sbrc R2,6
	rjmp L171
X54:
	ldi R20,1
	ldi R21,0
	xjmp L172
L171:
	clr R20
	clr R21
L172:
	sts _dipsEnabled,R20
	.dbline 983
;    
;    if (dipsEnabled)
	tst R20
	brne X56
	xjmp L173
X56:
X55:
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
	.dbline 1003
; #ifdef DOLBY_DECODER
;       dolbySelector   = readDolbySelector(dipSwitch);
;       dialnormSetting = readDialnorm(dipSwitch);
; #endif
; #ifdef DTS_UPMIX
; 	  dtsUmOutMode	  = readUpmixOutMode(dipSwitch);
; 	  dtsUmLfeFunc	  = readUpmixLfe(dipSwitch); 
; 	  dtsSelector     = readDtsSelector(dipSwitch2);
; #endif	  
; #ifdef DTS_MULTIMERGE
;       dtsMmOutMode    = readMmOutMode(dipSwitch);
; 	  dtsMmUmLfeCut   = readMmUmLfeCut(dipSwitch);
; 	  dtsMmDmLfeCut   = readMmDmLfeCut(dipSwitch2);
; 	  dtsMmInSource	  = readMmInSource(dipSwitch2);
; #endif
; #ifdef DTS_NLC
; 	  dtsNlcPreset    = readDtsNlcPreset(dipSwitch);
	lds R16,_dipSwitch
	xcall _readDtsNlcPreset
	mov R10,R16
	sts _dtsNlcPreset,R10
	.dbline 1004
; 	  nlcOutputMode   = readNlcOutputMode(dipSwitch);
	lds R16,_dipSwitch
	xcall _readNlcOutputMode
	mov R10,R16
	sts _nlcOutputMode,R10
	.dbline 1005
; 	  nlcTargetLevel = readNlcTargetLevel(dipSwitch2);  
	lds R16,_dipSwitch2
	xcall _readNlcTargetLevel
	mov R10,R16
	sts _nlcTargetLevel,R10
	.dbline 1007
; 
; 	  updateNlcPresetParams(dtsNlcPreset);
	lds R16,_dtsNlcPreset
	xcall _updateNlcPresetParams
	.dbline 1020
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
	.dbline 1033
; #ifdef DTS_UPMIX
; 	  muxAes4[0] = 0x06;
; 	  muxAes4[1] = 0x07;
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
	xjmp L174
L173:
	.dbline 1053
;    else
;    {
	.dbline 1054
;       loadSettingsFromEE(); 
	xcall _loadSettingsFromEE
	.dbline 1055
;    }
L174:
	.dbline -2
L168:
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
L187:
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
	rjmp L189
X57:
	ldi R20,1
	ldi R21,0
	xjmp L190
L189:
	clr R20
	clr R21
L190:
	mov R10,R20
	.dbline 1082
;    
;    if (!dipEn)
	tst R20
	brne L191
X58:
	.dbline 1083
;    {
	.dbline 1084
;       if (eepromReadByte(10) == 0xAA)
	ldi R16,10
	ldi R17,0
	xcall _eepromReadByte
	cpi R16,170
	brne L193
X59:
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
	xjmp L192
L193:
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
	xjmp L192
L191:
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
L192:
	.dbline -2
L188:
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
L195:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e initDtsBoard _initDtsBoard fc
	.even
_initDtsBoard::
	st -y,R10
	st -y,R11
	sbiw R28,4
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
	brne L197
X60:
	.dbline 1122
;    {
	.dbline 1124
;       //cprintf("model number unsuccessful\n");
; 	  return FALSE;
	clr R16
	xjmp L196
L197:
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
	brne L199
X61:
	.dbline 1136
;    {
	.dbline 1138
;       //cprintf("serial number unsuccessful\n");
; 	  return FALSE;
	clr R16
	xjmp L196
L199:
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
	brne L201
X62:
	.dbline 1150
;    {
	.dbline 1152
;       //cprintf("hardware revision unsuccessful\n");
; 	  return FALSE;
	clr R16
	xjmp L196
L201:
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
	brne L203
X63:
	.dbline 1164
;    {
	.dbline 1166
;       //cprintf("firmware revision unsuccessful\n");
; 	  return FALSE;
	clr R16
	xjmp L196
L203:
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
	brne L205
X64:
	.dbline 1178
;    {
	.dbline 1180
;       //cprintf("dts alg revision unsuccessful\n");
; 	  return FALSE;
	clr R16
	xjmp L196
L205:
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
	.dbline 1247
; 
; #ifdef DTS_UPMIX   
;    if (!Set_OutputMode (0x01, dtsUmOutMode))
;    {     
;       //result = FALSE;
; 	  return FALSE;
;    }
;    
;    wait(60000);
; 
;    if (!Set_LfeMode (0x01, dtsUmLfeFunc))
; //      result = FALSE;
;       return FALSE;
; 
;    wait(60000);
; 
; //   if (!Set_OutputLimiter(0x01, dtsUmOutLimiter))
;    if (!Set_OutputLimiter(0x01, 1))
; //      result = FALSE;
;       return FALSE;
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
	lds R2,_nlcTargetLevel
	clr R3
	clr R4
	clr R5
	std y+0,R4
	std y+1,R5
	movw R18,R2
	ldi R16,5
	xcall _Set_NLC_UserParams
	movw R10,R16
	cpi R16,0
	cpc R16,R17
	brne L207
X65:
	.dbline 1248
;    {
	.dbline 1251
;       //cprintf("user params\n");
;       //cprintf("user params unsuccessful\n");
; 	  return FALSE;
	clr R16
	xjmp L196
L207:
	.dbline 1254
;    }
;    else
;    {
	.dbline 1256
;       //cprintf("user params successful\n");
;    }
	.dbline 1257
;    wait(60000);
	ldi R16,60000
	ldi R17,234
	xcall _wait
	.dbline 1260
; 
;    //cprintf("setting preset mode\n");
;    if (!Set_NLC_Preset(0x05, dtsNlcPreset))
	lds R2,_dtsNlcPreset
	clr R3
	clr R4
	clr R5
	std y+0,R4
	std y+1,R5
	movw R18,R2
	ldi R16,5
	xcall _Set_NLC_Preset
	movw R10,R16
	cpi R16,0
	cpc R16,R17
	brne L209
X66:
	.dbline 1261
;    {
	.dbline 1264
;       //cprintf("preset\n");
;       //cprintf("preset unsuccessful\n");
; 	  return FALSE;
	clr R16
	xjmp L196
L209:
	.dbline 1267
;    }
;    else
;    {
	.dbline 1269
;       //cprintf("preset successful\n");
;    }
	.dbline 1271
; 
;    wait(60000);
	ldi R16,60000
	ldi R17,234
	xcall _wait
	.dbline 1274
; 
;    //cprintf("setting target level mode\n");
;    if (!Set_NLC_TargetLevel(0x05, dtsNlcPreset, nlcTargetLevel))
	lds R2,_nlcTargetLevel
	clr R3
	clr R4
	clr R5
	std y+0,R2
	std y+1,R3
	std y+2,R4
	std y+3,R5
	lds R18,_dtsNlcPreset
	ldi R16,5
	xcall _Set_NLC_TargetLevel
	movw R10,R16
	cpi R16,0
	cpc R16,R17
	brne L211
X67:
	.dbline 1275
;    {
	.dbline 1278
;       //cprintf("target level\n");
;       //cprintf("target level unsuccessful\n");
; 	  return FALSE;
	clr R16
	xjmp L196
L211:
	.dbline 1281
;    }
;    else
;    {
	.dbline 1283
;       //cprintf("target level successful\n");
;    }
	.dbline 1285
; 
;    wait(60000);
	ldi R16,60000
	ldi R17,234
	xcall _wait
	.dbline 1288
;    
;    //cprintf("setting output mode\n");
;    if (!Set_NLC_OutMode(0x05, nlcOutputMode))
	lds R2,_nlcOutputMode
	clr R3
	clr R4
	clr R5
	std y+0,R4
	std y+1,R5
	movw R18,R2
	ldi R16,5
	xcall _Set_NLC_OutMode
	movw R10,R16
	cpi R16,0
	cpc R16,R17
	brne L213
X68:
	.dbline 1289
;    {
	.dbline 1292
;       //cprintf("output mode\n");
;       //cprintf("output mode unsuccessful\n");
; 	  return FALSE;
	clr R16
	xjmp L196
L213:
	.dbline 1295
;    }
;    else
;    {
	.dbline 1297
;       //cprintf("output mode successful\n");
;    }
	.dbline 1299
; 
;    wait(60000);
	ldi R16,60000
	ldi R17,234
	xcall _wait
	.dbline 1302
; 
;    //cprintf("setting aux output mode\n");
;    if (!Set_NLC_AuxOutMode(0x05, nlcOutputMode))
	lds R2,_nlcOutputMode
	clr R3
	clr R4
	clr R5
	std y+0,R4
	std y+1,R5
	movw R18,R2
	ldi R16,5
	xcall _Set_NLC_AuxOutMode
	movw R10,R16
	cpi R16,0
	cpc R16,R17
	brne L215
X69:
	.dbline 1303
;    {
	.dbline 1306
;       //cprintf("aux output mode\n");
;       //cprintf("aux output mode unsuccessful\n");
; 	  return FALSE;
	clr R16
	xjmp L196
L215:
	.dbline 1309
;    }
;    else
;    {
	.dbline 1311
;       //cprintf("aux output mode successful\n");
;    }
	.dbline 1314
; #endif
; 
;    return TRUE;
	ldi R16,1
	.dbline -2
L196:
	.dbline 0 ; func end
	adiw R28,4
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
L217:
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
	breq L219
X70:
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
L219:
	.dbline -2
L218:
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
	breq L222
X71:
	.dbline 1425
;    {
	.dbline 1426
;       if (s == 1)
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	brne L224
X72:
	.dbline 1427
;          saveRoutSettingsToEE();
	xcall _saveRoutSettingsToEE
L224:
	.dbline 1428
;    }
L222:
	.dbline -2
L221:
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
L226:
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
	breq L228
X73:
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
L228:
	.dbline -2
L227:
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
L230:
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
	breq L232
X74:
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
L232:
	.dbline -2
L231:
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
L234:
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
	breq L236
X75:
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
L236:
	.dbline -2
L235:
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
L238:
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
	breq L240
X76:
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
L240:
	.dbline -2
L239:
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
L242:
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
	breq L244
X77:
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
L244:
	.dbline -2
L243:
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
L246:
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
	breq L248
X78:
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
L248:
	.dbline -2
L247:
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
L250:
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
	breq L252
X79:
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
L252:
	.dbline -2
L251:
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
L254:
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
	breq L256
X80:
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
L256:
	.dbline -2
L255:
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
L258:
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
	breq L260
X81:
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
L260:
	.dbline -2
L259:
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
L262:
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
	breq L264
X82:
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
L264:
	.dbline -2
L263:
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
L266:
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
	breq L268
X83:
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
L268:
	.dbline -2
L267:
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
L270:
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
	breq L272
X84:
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
L272:
	.dbline -2
L271:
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
L274:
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
L275:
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
L276:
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
L277:
	.dbline 0 ; func end
	ret
	.dbsym r val 16 I
	.dbend
	.dbfunc e setDtsNlcSave _setDtsNlcSave fV
;              s -> R20,R21
	.even
_setDtsNlcSave::
	st -y,R20
	st -y,R21
	movw R20,R16
	.dbline -1
	.dbline 2068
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
;       writeDboardInputs2FPGA();
;    }
; }
; #endif
; 
; /**
;  *  return the dts upmix output limiter
;  */
; #ifdef DTS_UPMIX
; int getDtsUmOutLimiter(void)
; {
;    return dtsUmOutLimiter;
; }
; #endif
; 
; /** set the dts upmix output Limiter */
; #ifdef DTS_UPMIX
; void setDtsUmOutLimiter(int outlimiter)
; {
;    if (dashboardEnabled)
;    {
;       if (Set_OutputLimiter(0x01, outlimiter))
;          dtsUmOutLimiter = outlimiter;
;    }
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
	.dbline 2069
;    if (dashboardEnabled)
	lds R2,_dashboardEnabled
	tst R2
	breq L279
X85:
	.dbline 2070
;    {
	.dbline 2071
;       if (s == 1)
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	brne L281
X86:
	.dbline 2072
;          saveDtsNlcSettingsToEE();
	xcall _saveDtsNlcSettingsToEE
L281:
	.dbline 2073
;    }
L279:
	.dbline -2
L278:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r s 20 I
	.dbend
	.dbfunc e getDtsNlcPreset _getDtsNlcPreset fI
	.even
_getDtsNlcPreset::
	.dbline -1
	.dbline 2082
; }
; #endif
; 
; /**
;  * return the nlc preset
;  */
; #ifdef DTS_NLC
; int getDtsNlcPreset(void)
; {
	.dbline 2083
;    return dtsNlcPreset;
	lds R16,_dtsNlcPreset
	clr R17
	.dbline -2
L283:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setDtsNlcPreset _setDtsNlcPreset fV
;           temp -> R12
;         preset -> R10,R11
	.even
_setDtsNlcPreset::
	xcall push_xgset003C
	movw R10,R16
	sbiw R28,4
	.dbline -1
	.dbline 2092
; }   
; #endif
; 
; /**
;  * set the nlc preset
;  */
; #ifdef DTS_NLC
; void setDtsNlcPreset(int preset)
; {
	.dbline 2093
;    if (dashboardEnabled)
	lds R2,_dashboardEnabled
	tst R2
	brne X91
	xjmp L285
X91:
X87:
	.dbline 2094
;    {
	.dbline 2095
;       unsigned char temp = 0;
	clr R12
	.dbline 2097
; 	  
; 	  if (Set_NLC_Preset(0x05, preset))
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
	ldi R16,5
	xcall _Set_NLC_Preset
	cpi R16,0
	cpc R16,R17
	brne X92
	xjmp L287
X92:
X88:
	.dbline 2098
;       {
	.dbline 2099
;          wait(6000);
	ldi R16,6000
	ldi R17,23
	xcall _wait
	.dbline 2100
; 	     if (Set_NLC_TargetLevel(0x05, preset, nlcTargetLevel))
	lds R2,_nlcTargetLevel
	clr R3
	clr R4
	clr R5
	std y+0,R2
	std y+1,R3
	std y+2,R4
	std y+3,R5
	mov R18,R10
	ldi R16,5
	xcall _Set_NLC_TargetLevel
	cpi R16,0
	cpc R16,R17
	brne X93
	xjmp L289
X93:
X89:
	.dbline 2101
; 	     {
	.dbline 2102
;             dtsNlcPreset = preset;
	sts _dtsNlcPreset,R10
	.dbline 2103
; 		    updateNlcPresetParams(dtsNlcPreset);
	mov R16,R10
	xcall _updateNlcPresetParams
	.dbline 2104
; 		    if (dtsNlcPreset == 3) //user preset
	lds R24,_dtsNlcPreset
	cpi R24,3
	brne L291
X90:
	.dbline 2105
; 		    {
	.dbline 2106
; 			   sendMenuChangeTrap(1, 4, 2);
	ldi R24,2
	std y+0,R24
	ldi R18,4
	ldi R16,1
	xcall _sendMenuChangeTrap
	.dbline 2107
; 			   sendMenuChangeTrap(1, 6, 0);
	clr R2
	std y+0,R2
	ldi R18,6
	ldi R16,1
	xcall _sendMenuChangeTrap
	.dbline 2108
; 		       reportParamValue(OID_NLC_USER_CORRECTION); 
	ldi R16,3904
	ldi R17,15
	xcall _reportParamValue
	.dbline 2109
; 		       reportParamValue(OID_NLC_USER_UPPER_TH);
	ldi R16,3905
	ldi R17,15
	xcall _reportParamValue
	.dbline 2110
; 		       reportParamValue(OID_NLC_USER_LOWER_TH);
	ldi R16,3906
	ldi R17,15
	xcall _reportParamValue
	.dbline 2111
; 		       reportParamValue(OID_NLC_USER_DEAD_BAND);
	ldi R16,3907
	ldi R17,15
	xcall _reportParamValue
	.dbline 2112
; 		       reportParamValue(OID_NLC_USER_NOISE_FLOOR);
	ldi R16,3908
	ldi R17,15
	xcall _reportParamValue
	.dbline 2113
; 		       reportParamValue(OID_NLC_USER_ATTACK_RISE);
	ldi R16,3909
	ldi R17,15
	xcall _reportParamValue
	.dbline 2114
; 		       reportParamValue(OID_NLC_USER_RELEASE_FALL);
	ldi R16,3910
	ldi R17,15
	xcall _reportParamValue
	.dbline 2115
; 		       reportParamValue(OID_NLC_USER_FREQ_SHAPING);
	ldi R16,3911
	ldi R17,15
	xcall _reportParamValue
	.dbline 2116
; 		       reportParamValue(OID_NLC_USER_COMP_THRESH);
	ldi R16,3912
	ldi R17,15
	xcall _reportParamValue
	.dbline 2117
; 		       reportParamValue(OID_NLC_USER_COMP_RATIO);
	ldi R16,3913
	ldi R17,15
	xcall _reportParamValue
	.dbline 2118
;             }
	xjmp L292
L291:
	.dbline 2120
; 		    else
; 		    {
	.dbline 2121
; 			   sendMenuChangeTrap(1, 6, 2);
	ldi R24,2
	std y+0,R24
	ldi R18,6
	ldi R16,1
	xcall _sendMenuChangeTrap
	.dbline 2122
; 			   sendMenuChangeTrap(1, 4, 0);
	clr R2
	std y+0,R2
	ldi R18,4
	ldi R16,1
	xcall _sendMenuChangeTrap
	.dbline 2123
; 		       reportParamValue(OID_NLC_USER_CORRECTION_ALT); 
	ldi R16,3920
	ldi R17,15
	xcall _reportParamValue
	.dbline 2124
; 		       reportParamValue(OID_NLC_USER_UPPER_TH_ALT);
	ldi R16,3921
	ldi R17,15
	xcall _reportParamValue
	.dbline 2125
; 		       reportParamValue(OID_NLC_USER_LOWER_TH_ALT);
	ldi R16,3922
	ldi R17,15
	xcall _reportParamValue
	.dbline 2126
; 		       reportParamValue(OID_NLC_USER_DEAD_BAND_ALT);
	ldi R16,3923
	ldi R17,15
	xcall _reportParamValue
	.dbline 2127
; 		       reportParamValue(OID_NLC_USER_NOISE_FLOOR_ALT);
	ldi R16,3924
	ldi R17,15
	xcall _reportParamValue
	.dbline 2128
; 		       reportParamValue(OID_NLC_USER_ATTACK_RISE_ALT);
	ldi R16,3925
	ldi R17,15
	xcall _reportParamValue
	.dbline 2129
; 		       reportParamValue(OID_NLC_USER_RELEASE_FALL_ALT);
	ldi R16,3926
	ldi R17,15
	xcall _reportParamValue
	.dbline 2130
; 		       reportParamValue(OID_NLC_USER_FREQ_SHAPING_ALT);
	ldi R16,3927
	ldi R17,15
	xcall _reportParamValue
	.dbline 2131
; 		       reportParamValue(OID_NLC_USER_COMP_THRESH_ALT);
	ldi R16,3928
	ldi R17,15
	xcall _reportParamValue
	.dbline 2132
; 		       reportParamValue(OID_NLC_USER_COMP_RATIO_ALT);
	ldi R16,3929
	ldi R17,15
	xcall _reportParamValue
	.dbline 2133
;             }
L292:
	.dbline 2134
; 	     }	 
L289:
	.dbline 2135
;       }
L287:
	.dbline 2138
; 	  //if (Get_NLC_Preset (0x05, &temp))
; 	     //cprintf("preset = %d\n", temp);
;    }
L285:
	.dbline -2
L284:
	.dbline 0 ; func end
	adiw R28,4
	xjmp pop_xgset003C
	.dbsym r temp 12 c
	.dbsym r preset 10 I
	.dbend
	.dbfunc e getNlcTargetLevel _getNlcTargetLevel fI
	.even
_getNlcTargetLevel::
	.dbline -1
	.dbline 2147
; }
; #endif
; 
; /**
;  * return the nlc target level
;  */
; #ifdef DTS_NLC
; int getNlcTargetLevel(void)
; {
	.dbline 2148
;    return nlcTargetLevel;
	lds R16,_nlcTargetLevel
	clr R17
	.dbline -2
L293:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setNlcTargetLevel _setNlcTargetLevel fV
;         target -> y+4
;          level -> R10,R11
	.even
_setNlcTargetLevel::
	st -y,R10
	st -y,R11
	movw R10,R16
	sbiw R28,8
	.dbline -1
	.dbline 2157
; }   
; #endif
; 
; /**
;  * set the nlc preset
;  */
; #ifdef DTS_NLC
; void setNlcTargetLevel(int level)
; {
	.dbline 2158
;    if (dashboardEnabled)
	lds R2,_dashboardEnabled
	tst R2
	breq L295
X94:
	.dbline 2159
;    {
	.dbline 2160
;       unsigned long target = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	std y+4,R24
	std y+5,R25
	std y+6,R26
	std y+7,R27
	.dbline 2162
; 
; 	  if (Set_NLC_TargetLevel(0x05, dtsNlcPreset, level))
	movw R2,R10
	clr R4
	sbrc R3,7
	com R4
	clr R5
	sbrc R4,7
	com R5
	std y+0,R2
	std y+1,R3
	std y+2,R4
	std y+3,R5
	lds R18,_dtsNlcPreset
	ldi R16,5
	xcall _Set_NLC_TargetLevel
	cpi R16,0
	cpc R16,R17
	breq L297
X95:
	.dbline 2163
;          nlcTargetLevel = level;
	sts _nlcTargetLevel,R10
L297:
	.dbline 2169
; 	  	 
;       //wait(6000);
; 
;       //if (Get_NLC_TargetLevel (0x05, dtsNlcPreset, &target))
; 	     //cprintf("target = %d\n", target);
;    }
L295:
	.dbline -2
L294:
	.dbline 0 ; func end
	adiw R28,8
	ld R11,y+
	ld R10,y+
	ret
	.dbsym l target 4 l
	.dbsym r level 10 I
	.dbend
	.dbfunc e getNlcOutputMode _getNlcOutputMode fI
	.even
_getNlcOutputMode::
	.dbline -1
	.dbline 2178
; }
; #endif
; 
; /**
;  * return the nlc output mode
;  */
; #ifdef DTS_NLC
; int getNlcOutputMode(void)
; {
	.dbline 2179
;    return nlcOutputMode;
	lds R16,_nlcOutputMode
	clr R17
	.dbline -2
L299:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setNlcOutputMode _setNlcOutputMode fV
;           temp -> R12
;           mode -> R10,R11
	.even
_setNlcOutputMode::
	xcall push_xgset003C
	movw R10,R16
	sbiw R28,2
	.dbline -1
	.dbline 2188
; }   
; #endif
; 
; /**
;  * set the nlc output mode
;  */
; #ifdef DTS_NLC
; void setNlcOutputMode(int mode)
; {
	.dbline 2189
;    if (dashboardEnabled)
	lds R2,_dashboardEnabled
	tst R2
	breq L301
X96:
	.dbline 2190
;    {
	.dbline 2191
;       unsigned char temp = 0;
	clr R12
	.dbline 2193
; 	     
;       if (Set_NLC_OutMode(0x05, mode))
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
	ldi R16,5
	xcall _Set_NLC_OutMode
	cpi R16,0
	cpc R16,R17
	breq L303
X97:
	.dbline 2194
;       {
	.dbline 2195
;          wait(6000);
	ldi R16,6000
	ldi R17,23
	xcall _wait
	.dbline 2196
; 	     if (Set_NLC_AuxOutMode(0x05, mode))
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
	ldi R16,5
	xcall _Set_NLC_AuxOutMode
	cpi R16,0
	cpc R16,R17
	breq L305
X98:
	.dbline 2197
;             nlcOutputMode = mode;
	sts _nlcOutputMode,R10
L305:
	.dbline 2198
;       }
L303:
	.dbline 2202
; 
;       //if (Get_NLC_OutMode(0x05, &temp))
; 	     //cprintf("outmode = %d\n", temp);
;    }
L301:
	.dbline -2
L300:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgset003C
	.dbsym r temp 12 c
	.dbsym r mode 10 I
	.dbend
	.dbfunc e getNlcCorrectionRatio _getNlcCorrectionRatio fI
	.even
_getNlcCorrectionRatio::
	.dbline -1
	.dbline 2211
; }
; #endif
; 
; /**
;  * return the nlc correction ratio
;  */
; #ifdef DTS_NLC
; int getNlcCorrectionRatio(void)
; {
	.dbline 2212
;    return nlcCorrectionRatio;
	lds R16,_nlcCorrectionRatio
	clr R17
	.dbline -2
L307:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getNlcUserCorrectionRatio _getNlcUserCorrectionRatio fI
	.even
_getNlcUserCorrectionRatio::
	.dbline -1
	.dbline 2221
; }   
; #endif
; 
; /**
;  * return the nlc user correction ratio
;  */
; #ifdef DTS_NLC
; int getNlcUserCorrectionRatio(void)
; {
	.dbline 2222
;    return nlcUserCorrectionRatio;
	lds R16,_nlcUserCorrectionRatio
	clr R17
	.dbline -2
L308:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setNlcUserCorrectionRatio _setNlcUserCorrectionRatio fV
;           temp -> R10
;          temp1 -> R10
;          ratio -> R12,R13
	.even
_setNlcUserCorrectionRatio::
	st -y,R10
	st -y,R12
	movw R12,R16
	sbiw R28,4
	.dbline -1
	.dbline 2231
; }   
; #endif
; 
; /**
;  * set the nlc User Correction ratio
;  */
; #ifdef DTS_NLC
; void setNlcUserCorrectionRatio(int ratio)
; {
	.dbline 2232
;    uint8 temp1 = 0;
	clr R10
	.dbline 2234
;    
;    if (dashboardEnabled)
	lds R2,_dashboardEnabled
	tst R2
	brne X101
	xjmp L310
X101:
X99:
	.dbline 2235
;    {
	.dbline 2236
;       uint8 temp = nlcUserCorrectionRatio;
	lds R10,_nlcUserCorrectionRatio
	.dbline 2238
; 	  
; 	  nlcUserCorrectionRatio = ratio;
	sts _nlcUserCorrectionRatio,R12
	.dbline 2239
; 	  nlcCorrectionRatio = ratio;
	sts _nlcCorrectionRatio,R12
	.dbline 2241
; 
; 	  if (!Set_NLC_UserParams(0x05, nlcTargetLevel))
	lds R2,_nlcTargetLevel
	clr R3
	clr R4
	clr R5
	std y+0,R4
	std y+1,R5
	movw R18,R2
	ldi R16,5
	xcall _Set_NLC_UserParams
	cpi R16,0
	cpc R16,R17
	brne L312
X100:
	.dbline 2242
; 	  {
	.dbline 2243
; 	     nlcUserCorrectionRatio = temp;
	sts _nlcUserCorrectionRatio,R10
	.dbline 2244
; 	  }	 
L312:
	.dbline 2250
; 
;       //wait(6000);
; 
;       //NLC_GetUserPresetParams(0x05);
; 
;       wait(6000);
	ldi R16,6000
	ldi R17,23
	xcall _wait
	.dbline 2258
; 
; 	  //Get_NLC_Preset (0x05, &temp1);
; 	  //cprintf("-=-=-=-=-=-=-=-=-=-=-\n");
; 	  //cprintf("Preset = %d\n",temp1);//*/
;       
;       //wait(6000);
; 
; 	  Set_NLC_Preset(0x05, dtsNlcPreset);
	lds R2,_dtsNlcPreset
	clr R3
	clr R4
	clr R5
	std y+0,R4
	std y+1,R5
	movw R18,R2
	ldi R16,5
	xcall _Set_NLC_Preset
	.dbline 2260
; 
;       wait(6000);
	ldi R16,6000
	ldi R17,23
	xcall _wait
	.dbline 2262
; 
;       Set_NLC_TargetLevel(0x05, dtsNlcPreset, nlcTargetLevel);
	lds R2,_nlcTargetLevel
	clr R3
	clr R4
	clr R5
	std y+0,R2
	std y+1,R3
	std y+2,R4
	std y+3,R5
	lds R18,_dtsNlcPreset
	ldi R16,5
	xcall _Set_NLC_TargetLevel
	.dbline 2264
;       
;       updateNlcPresetParams(dtsNlcPreset);
	lds R16,_dtsNlcPreset
	xcall _updateNlcPresetParams
	.dbline 2265
;    }		 
L310:
	.dbline -2
L309:
	.dbline 0 ; func end
	adiw R28,4
	ld R12,y+
	ld R10,y+
	ret
	.dbsym r temp 10 c
	.dbsym r temp1 10 c
	.dbsym r ratio 12 I
	.dbend
	.dbfunc e getNlcUpperThreshold _getNlcUpperThreshold fI
	.even
_getNlcUpperThreshold::
	.dbline -1
	.dbline 2274
; }
; #endif
; 
; /**
;  * return the nlc upper threshold
;  */
; #ifdef DTS_NLC
; int getNlcUpperThreshold(void)
; {
	.dbline 2275
;    return nlcUpperThreshold;
	lds R16,_nlcUpperThreshold
	clr R17
	.dbline -2
L314:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getNlcUserUpperThreshold _getNlcUserUpperThreshold fI
	.even
_getNlcUserUpperThreshold::
	.dbline -1
	.dbline 2284
; }   
; #endif
; 
; /**
;  * return the nlc user upper threshold
;  */
; #ifdef DTS_NLC
; int getNlcUserUpperThreshold(void)
; {
	.dbline 2285
;    return nlcUserUpperThreshold;
	lds R16,_nlcUserUpperThreshold
	clr R17
	.dbline -2
L315:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setNlcUserUpperThreshold _setNlcUserUpperThreshold fV
;           temp -> R10
;      threshold -> R12,R13
	.even
_setNlcUserUpperThreshold::
	xcall push_xgset003C
	movw R12,R16
	sbiw R28,4
	.dbline -1
	.dbline 2294
; }   
; #endif
; 
; /**
;  * set the nlc User upper threshold
;  */
; #ifdef DTS_NLC
; void setNlcUserUpperThreshold(int threshold)
; {
	.dbline 2295
;    if (dashboardEnabled)
	lds R2,_dashboardEnabled
	tst R2
	brne X104
	xjmp L317
X104:
X102:
	.dbline 2296
;    {
	.dbline 2297
;       uint8 temp = nlcUserUpperThreshold;
	lds R10,_nlcUserUpperThreshold
	.dbline 2299
; 	  
;       nlcUserUpperThreshold = threshold;
	sts _nlcUserUpperThreshold,R12
	.dbline 2300
;       nlcUpperThreshold = threshold;
	sts _nlcUpperThreshold,R12
	.dbline 2301
; 	  if (!Set_NLC_UserParams(0x05, nlcTargetLevel))
	lds R2,_nlcTargetLevel
	clr R3
	clr R4
	clr R5
	std y+0,R4
	std y+1,R5
	movw R18,R2
	ldi R16,5
	xcall _Set_NLC_UserParams
	cpi R16,0
	cpc R16,R17
	brne L319
X103:
	.dbline 2302
; 	     nlcUserUpperThreshold = temp;
	sts _nlcUserUpperThreshold,R10
L319:
	.dbline 2304
; 
;       wait(6000);
	ldi R16,6000
	ldi R17,23
	xcall _wait
	.dbline 2306
; 
;       Set_NLC_Preset(0x05, dtsNlcPreset);
	lds R2,_dtsNlcPreset
	clr R3
	clr R4
	clr R5
	std y+0,R4
	std y+1,R5
	movw R18,R2
	ldi R16,5
	xcall _Set_NLC_Preset
	.dbline 2308
; 
;       wait(6000);
	ldi R16,6000
	ldi R17,23
	xcall _wait
	.dbline 2310
; 
;       Set_NLC_TargetLevel(0x05, dtsNlcPreset, nlcTargetLevel);
	lds R2,_nlcTargetLevel
	clr R3
	clr R4
	clr R5
	std y+0,R2
	std y+1,R3
	std y+2,R4
	std y+3,R5
	lds R18,_dtsNlcPreset
	ldi R16,5
	xcall _Set_NLC_TargetLevel
	.dbline 2312
; 
;       updateNlcPresetParams(dtsNlcPreset);
	lds R16,_dtsNlcPreset
	xcall _updateNlcPresetParams
	.dbline 2313
;    }	  
L317:
	.dbline -2
L316:
	.dbline 0 ; func end
	adiw R28,4
	xjmp pop_xgset003C
	.dbsym r temp 10 c
	.dbsym r threshold 12 I
	.dbend
	.dbfunc e getNlcLowerThreshold _getNlcLowerThreshold fI
	.even
_getNlcLowerThreshold::
	.dbline -1
	.dbline 2322
; }
; #endif
; 
; /**
;  * return the nlc lower threshold
;  */
; #ifdef DTS_NLC
; int getNlcLowerThreshold(void)
; {
	.dbline 2323
;    return nlcLowerThreshold;
	lds R16,_nlcLowerThreshold
	clr R17
	.dbline -2
L321:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getNlcUserLowerThreshold _getNlcUserLowerThreshold fI
	.even
_getNlcUserLowerThreshold::
	.dbline -1
	.dbline 2332
; }   
; #endif
; 
; /**
;  * return the nlc user lower threshold
;  */
; #ifdef DTS_NLC
; int getNlcUserLowerThreshold(void)
; {
	.dbline 2333
;    return nlcUserLowerThreshold;
	lds R16,_nlcUserLowerThreshold
	clr R17
	.dbline -2
L322:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setNlcUserLowerThreshold _setNlcUserLowerThreshold fV
;           temp -> R10
;      threshold -> R12,R13
	.even
_setNlcUserLowerThreshold::
	st -y,R10
	st -y,R12
	movw R12,R16
	sbiw R28,4
	.dbline -1
	.dbline 2342
; }   
; #endif
; 
; /**
;  * set the nlc user lower threshold
;  */
; #ifdef DTS_NLC
; void setNlcUserLowerThreshold(int threshold)
; {
	.dbline 2343
;    if (dashboardEnabled)
	lds R2,_dashboardEnabled
	tst R2
	brne X107
	xjmp L324
X107:
X105:
	.dbline 2344
;    {
	.dbline 2345
;       uint8 temp = nlcUserLowerThreshold;
	lds R10,_nlcUserLowerThreshold
	.dbline 2347
; 	  
;       nlcUserLowerThreshold = threshold;
	sts _nlcUserLowerThreshold,R12
	.dbline 2348
;       nlcLowerThreshold = threshold;
	sts _nlcLowerThreshold,R12
	.dbline 2349
; 	  if (!Set_NLC_UserParams(0x05, nlcTargetLevel))
	lds R2,_nlcTargetLevel
	clr R3
	clr R4
	clr R5
	std y+0,R4
	std y+1,R5
	movw R18,R2
	ldi R16,5
	xcall _Set_NLC_UserParams
	cpi R16,0
	cpc R16,R17
	brne L326
X106:
	.dbline 2350
; 	     nlcUserLowerThreshold = temp;
	sts _nlcUserLowerThreshold,R10
L326:
	.dbline 2352
;       
;       wait(6000);
	ldi R16,6000
	ldi R17,23
	xcall _wait
	.dbline 2354
; 
;       Set_NLC_Preset(0x05, dtsNlcPreset);
	lds R2,_dtsNlcPreset
	clr R3
	clr R4
	clr R5
	std y+0,R4
	std y+1,R5
	movw R18,R2
	ldi R16,5
	xcall _Set_NLC_Preset
	.dbline 2356
; 
;       wait(6000);
	ldi R16,6000
	ldi R17,23
	xcall _wait
	.dbline 2358
; 
;       Set_NLC_TargetLevel(0x05, dtsNlcPreset, nlcTargetLevel);
	lds R2,_nlcTargetLevel
	clr R3
	clr R4
	clr R5
	std y+0,R2
	std y+1,R3
	std y+2,R4
	std y+3,R5
	lds R18,_dtsNlcPreset
	ldi R16,5
	xcall _Set_NLC_TargetLevel
	.dbline 2360
; 
; 	  updateNlcPresetParams(dtsNlcPreset);
	lds R16,_dtsNlcPreset
	xcall _updateNlcPresetParams
	.dbline 2361
;    }
L324:
	.dbline -2
L323:
	.dbline 0 ; func end
	adiw R28,4
	ld R12,y+
	ld R10,y+
	ret
	.dbsym r temp 10 c
	.dbsym r threshold 12 I
	.dbend
	.dbfunc e getNlcDeadBand _getNlcDeadBand fI
	.even
_getNlcDeadBand::
	.dbline -1
	.dbline 2370
; }
; #endif
; 
; /**
;  * return the nlc dead band
;  */
; #ifdef DTS_NLC
; int getNlcDeadBand(void)
; {
	.dbline 2371
;    return nlcDeadBand;
	lds R16,_nlcDeadBand
	clr R17
	.dbline -2
L328:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getNlcUserDeadBand _getNlcUserDeadBand fI
	.even
_getNlcUserDeadBand::
	.dbline -1
	.dbline 2380
; }   
; #endif
; 
; /**
;  * return the nlc user dead band
;  */
; #ifdef DTS_NLC
; int getNlcUserDeadBand(void)
; {
	.dbline 2381
;    return nlcUserDeadBand;
	lds R16,_nlcUserDeadBand
	clr R17
	.dbline -2
L329:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setNlcUserDeadBand _setNlcUserDeadBand fV
;           temp -> R10
;          temp1 -> R10
;           band -> R12,R13
	.even
_setNlcUserDeadBand::
	st -y,R10
	st -y,R12
	movw R12,R16
	sbiw R28,4
	.dbline -1
	.dbline 2390
; }   
; #endif
; 
; /**
;  * set the nlc user dead band
;  */
; #ifdef DTS_NLC
; void setNlcUserDeadBand(int band)
; {
	.dbline 2391
;    uint8 temp1 = 0;
	clr R10
	.dbline 2393
; 
;    if (dashboardEnabled)
	lds R2,_dashboardEnabled
	tst R2
	brne X110
	xjmp L331
X110:
X108:
	.dbline 2394
;    {
	.dbline 2395
;       uint8 temp = nlcUserDeadBand;
	lds R10,_nlcUserDeadBand
	.dbline 2399
;       //float temp2 = (float) nlcUserDeadBand;
; 	  //temp2 /= 2;
; 	  
;       nlcUserDeadBand = band;
	sts _nlcUserDeadBand,R12
	.dbline 2400
;       nlcDeadBand = band;
	sts _nlcDeadBand,R12
	.dbline 2402
; 
; 	  if (!Set_NLC_UserParams(0x05, nlcTargetLevel))
	lds R2,_nlcTargetLevel
	clr R3
	clr R4
	clr R5
	std y+0,R4
	std y+1,R5
	movw R18,R2
	ldi R16,5
	xcall _Set_NLC_UserParams
	cpi R16,0
	cpc R16,R17
	brne L333
X109:
	.dbline 2403
; 	     nlcUserDeadBand = temp;
	sts _nlcUserDeadBand,R10
L333:
	.dbline 2405
;       
;       wait(6000);
	ldi R16,6000
	ldi R17,23
	xcall _wait
	.dbline 2417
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
	lds R2,_dtsNlcPreset
	clr R3
	clr R4
	clr R5
	std y+0,R4
	std y+1,R5
	movw R18,R2
	ldi R16,5
	xcall _Set_NLC_Preset
	.dbline 2419
; 
;       wait(6000);
	ldi R16,6000
	ldi R17,23
	xcall _wait
	.dbline 2421
; 
;       Set_NLC_TargetLevel(0x05, dtsNlcPreset, nlcTargetLevel);
	lds R2,_nlcTargetLevel
	clr R3
	clr R4
	clr R5
	std y+0,R2
	std y+1,R3
	std y+2,R4
	std y+3,R5
	lds R18,_dtsNlcPreset
	ldi R16,5
	xcall _Set_NLC_TargetLevel
	.dbline 2423
; 
; 	  updateNlcPresetParams(dtsNlcPreset);
	lds R16,_dtsNlcPreset
	xcall _updateNlcPresetParams
	.dbline 2424
;    }
L331:
	.dbline -2
L330:
	.dbline 0 ; func end
	adiw R28,4
	ld R12,y+
	ld R10,y+
	ret
	.dbsym r temp 10 c
	.dbsym r temp1 10 c
	.dbsym r band 12 I
	.dbend
	.dbfunc e getNlcNoiseFloor _getNlcNoiseFloor fI
	.even
_getNlcNoiseFloor::
	.dbline -1
	.dbline 2433
; }
; #endif
; 
; /**
;  * return the nlc noise floor
;  */
; #ifdef DTS_NLC
; int getNlcNoiseFloor(void)
; {
	.dbline 2434
;    return nlcNoiseFloor;
	lds R16,_nlcNoiseFloor
	clr R17
	.dbline -2
L335:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getNlcUserNoiseFloor _getNlcUserNoiseFloor fI
	.even
_getNlcUserNoiseFloor::
	.dbline -1
	.dbline 2443
; }   
; #endif
; 
; /**
;  * return the nlc user noise floor
;  */
; #ifdef DTS_NLC
; int getNlcUserNoiseFloor(void)
; {
	.dbline 2444
;    return nlcUserNoiseFloor;
	lds R16,_nlcUserNoiseFloor
	clr R17
	.dbline -2
L336:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setNlcUserNoiseFloor _setNlcUserNoiseFloor fV
;           temp -> R10
;          floor -> R12,R13
	.even
_setNlcUserNoiseFloor::
	st -y,R10
	st -y,R12
	movw R12,R16
	sbiw R28,4
	.dbline -1
	.dbline 2453
; }   
; #endif
; 
; /**
;  * set the nlc user noise floor
;  */
; #ifdef DTS_NLC
; void setNlcUserNoiseFloor(int floor)
; {
	.dbline 2454
;    if (dashboardEnabled)
	lds R2,_dashboardEnabled
	tst R2
	brne X113
	xjmp L338
X113:
X111:
	.dbline 2455
;    {
	.dbline 2456
;       uint8 temp = nlcUserNoiseFloor;
	lds R10,_nlcUserNoiseFloor
	.dbline 2458
;    
;       nlcUserNoiseFloor = floor;
	sts _nlcUserNoiseFloor,R12
	.dbline 2459
;       nlcNoiseFloor = floor;
	sts _nlcNoiseFloor,R12
	.dbline 2460
; 	  if (!Set_NLC_UserParams(0x05, nlcTargetLevel))
	lds R2,_nlcTargetLevel
	clr R3
	clr R4
	clr R5
	std y+0,R4
	std y+1,R5
	movw R18,R2
	ldi R16,5
	xcall _Set_NLC_UserParams
	cpi R16,0
	cpc R16,R17
	brne L340
X112:
	.dbline 2461
; 	     nlcUserNoiseFloor = temp;
	sts _nlcUserNoiseFloor,R10
L340:
	.dbline 2463
;       
;       wait(6000);
	ldi R16,6000
	ldi R17,23
	xcall _wait
	.dbline 2465
; 
;       Set_NLC_Preset(0x05, dtsNlcPreset);
	lds R2,_dtsNlcPreset
	clr R3
	clr R4
	clr R5
	std y+0,R4
	std y+1,R5
	movw R18,R2
	ldi R16,5
	xcall _Set_NLC_Preset
	.dbline 2467
; 
;       wait(6000);
	ldi R16,6000
	ldi R17,23
	xcall _wait
	.dbline 2469
; 
;       Set_NLC_TargetLevel(0x05, dtsNlcPreset, nlcTargetLevel);
	lds R2,_nlcTargetLevel
	clr R3
	clr R4
	clr R5
	std y+0,R2
	std y+1,R3
	std y+2,R4
	std y+3,R5
	lds R18,_dtsNlcPreset
	ldi R16,5
	xcall _Set_NLC_TargetLevel
	.dbline 2471
; 
; 	  updateNlcPresetParams(dtsNlcPreset);
	lds R16,_dtsNlcPreset
	xcall _updateNlcPresetParams
	.dbline 2472
;    }	  
L338:
	.dbline -2
L337:
	.dbline 0 ; func end
	adiw R28,4
	ld R12,y+
	ld R10,y+
	ret
	.dbsym r temp 10 c
	.dbsym r floor 12 I
	.dbend
	.dbfunc e getNlcAttackRise _getNlcAttackRise fI
	.even
_getNlcAttackRise::
	.dbline -1
	.dbline 2481
; }
; #endif
; 
; /**
;  * return the nlc attack/rise
;  */
; #ifdef DTS_NLC
; int getNlcAttackRise(void)
; {
	.dbline 2482
;    return nlcAttackRise;
	lds R16,_nlcAttackRise
	clr R17
	.dbline -2
L342:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getNlcUserAttackRise _getNlcUserAttackRise fI
	.even
_getNlcUserAttackRise::
	.dbline -1
	.dbline 2491
; }   
; #endif
; 
; /**
;  * return the nlc user attack/rise
;  */
; #ifdef DTS_NLC
; int getNlcUserAttackRise(void)
; {
	.dbline 2492
;    return nlcUserAttackRise;
	lds R16,_nlcUserAttackRise
	clr R17
	.dbline -2
L343:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setNlcUserAttackRise _setNlcUserAttackRise fV
;           temp -> R10
;         attack -> R12,R13
	.even
_setNlcUserAttackRise::
	xcall push_xgset003C
	movw R12,R16
	sbiw R28,4
	.dbline -1
	.dbline 2501
; }   
; #endif
; 
; /**
;  * set the nlc user attack rise
;  */
; #ifdef DTS_NLC
; void setNlcUserAttackRise(int attack)
; {
	.dbline 2502
;    if (dashboardEnabled)
	lds R2,_dashboardEnabled
	tst R2
	brne X116
	xjmp L345
X116:
X114:
	.dbline 2503
;    {
	.dbline 2504
;       uint8 temp = nlcUserAttackRise;
	lds R10,_nlcUserAttackRise
	.dbline 2506
;    
;       nlcUserAttackRise = attack;
	sts _nlcUserAttackRise,R12
	.dbline 2507
;       nlcAttackRise = attack;
	sts _nlcAttackRise,R12
	.dbline 2508
; 	  if (!Set_NLC_UserParams(0x05, nlcTargetLevel))
	lds R2,_nlcTargetLevel
	clr R3
	clr R4
	clr R5
	std y+0,R4
	std y+1,R5
	movw R18,R2
	ldi R16,5
	xcall _Set_NLC_UserParams
	cpi R16,0
	cpc R16,R17
	brne L347
X115:
	.dbline 2509
; 	     nlcUserAttackRise = temp;
	sts _nlcUserAttackRise,R10
L347:
	.dbline 2511
;       
;       wait(6000);
	ldi R16,6000
	ldi R17,23
	xcall _wait
	.dbline 2513
; 
;       Set_NLC_Preset(0x05, dtsNlcPreset);
	lds R2,_dtsNlcPreset
	clr R3
	clr R4
	clr R5
	std y+0,R4
	std y+1,R5
	movw R18,R2
	ldi R16,5
	xcall _Set_NLC_Preset
	.dbline 2515
; 
;       wait(6000);
	ldi R16,6000
	ldi R17,23
	xcall _wait
	.dbline 2517
; 
;       Set_NLC_TargetLevel(0x05, dtsNlcPreset, nlcTargetLevel);
	lds R2,_nlcTargetLevel
	clr R3
	clr R4
	clr R5
	std y+0,R2
	std y+1,R3
	std y+2,R4
	std y+3,R5
	lds R18,_dtsNlcPreset
	ldi R16,5
	xcall _Set_NLC_TargetLevel
	.dbline 2519
; 
; 	  updateNlcPresetParams(dtsNlcPreset);
	lds R16,_dtsNlcPreset
	xcall _updateNlcPresetParams
	.dbline 2520
;    }
L345:
	.dbline -2
L344:
	.dbline 0 ; func end
	adiw R28,4
	xjmp pop_xgset003C
	.dbsym r temp 10 c
	.dbsym r attack 12 I
	.dbend
	.dbfunc e getNlcReleaseFall _getNlcReleaseFall fI
	.even
_getNlcReleaseFall::
	.dbline -1
	.dbline 2529
; }   
; #endif
; 
; /**
;  * return the nlc release/fall
;  */
; #ifdef DTS_NLC
; int getNlcReleaseFall(void)
; {
	.dbline 2530
;    return nlcReleaseFall;
	lds R16,_nlcReleaseFall
	lds R17,_nlcReleaseFall+1
	.dbline -2
L349:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getNlcUserReleaseFall _getNlcUserReleaseFall fI
	.even
_getNlcUserReleaseFall::
	.dbline -1
	.dbline 2539
; }   
; #endif
; 
; /**
;  * return the nlc user release/fall
;  */
; #ifdef DTS_NLC
; int getNlcUserReleaseFall(void)
; {
	.dbline 2540
;    return nlcUserReleaseFall;
	lds R16,_nlcUserReleaseFall
	lds R17,_nlcUserReleaseFall+1
	.dbline -2
L350:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setNlcUserReleaseFall _setNlcUserReleaseFall fV
;           temp -> R10,R11
;        release -> R12,R13
	.even
_setNlcUserReleaseFall::
	xcall push_xgset003C
	movw R12,R16
	sbiw R28,4
	.dbline -1
	.dbline 2549
; }   
; #endif
; 
; /**
;  * set the nlc user release/fall
;  */
; #ifdef DTS_NLC
; void setNlcUserReleaseFall(int release)
; {
	.dbline 2550
;    if (dashboardEnabled)
	lds R2,_dashboardEnabled
	tst R2
	brne X119
	xjmp L352
X119:
X117:
	.dbline 2551
;    {
	.dbline 2552
;       uint16 temp = nlcUserReleaseFall;
	lds R10,_nlcUserReleaseFall
	lds R11,_nlcUserReleaseFall+1
	.dbline 2554
;    
;       nlcUserReleaseFall = release;
	sts _nlcUserReleaseFall+1,R13
	sts _nlcUserReleaseFall,R12
	.dbline 2555
;       nlcReleaseFall = release;
	sts _nlcReleaseFall+1,R13
	sts _nlcReleaseFall,R12
	.dbline 2556
; 	  if (!Set_NLC_UserParams(0x05, nlcTargetLevel))
	lds R2,_nlcTargetLevel
	clr R3
	clr R4
	clr R5
	std y+0,R4
	std y+1,R5
	movw R18,R2
	ldi R16,5
	xcall _Set_NLC_UserParams
	cpi R16,0
	cpc R16,R17
	brne L354
X118:
	.dbline 2557
; 	     nlcUserReleaseFall = temp;
	sts _nlcUserReleaseFall+1,R11
	sts _nlcUserReleaseFall,R10
L354:
	.dbline 2559
;       
;       wait(6000);
	ldi R16,6000
	ldi R17,23
	xcall _wait
	.dbline 2561
; 
;       Set_NLC_Preset(0x05, dtsNlcPreset);
	lds R2,_dtsNlcPreset
	clr R3
	clr R4
	clr R5
	std y+0,R4
	std y+1,R5
	movw R18,R2
	ldi R16,5
	xcall _Set_NLC_Preset
	.dbline 2563
; 
;       wait(6000);
	ldi R16,6000
	ldi R17,23
	xcall _wait
	.dbline 2565
; 
;       Set_NLC_TargetLevel(0x05, dtsNlcPreset, nlcTargetLevel);
	lds R2,_nlcTargetLevel
	clr R3
	clr R4
	clr R5
	std y+0,R2
	std y+1,R3
	std y+2,R4
	std y+3,R5
	lds R18,_dtsNlcPreset
	ldi R16,5
	xcall _Set_NLC_TargetLevel
	.dbline 2567
; 
; 	  updateNlcPresetParams(dtsNlcPreset);
	lds R16,_dtsNlcPreset
	xcall _updateNlcPresetParams
	.dbline 2568
;    }
L352:
	.dbline -2
L351:
	.dbline 0 ; func end
	adiw R28,4
	xjmp pop_xgset003C
	.dbsym r temp 10 i
	.dbsym r release 12 I
	.dbend
	.dbfunc e getNlcFrequencyShaping _getNlcFrequencyShaping fI
	.even
_getNlcFrequencyShaping::
	.dbline -1
	.dbline 2577
; }
; #endif
; 
; /**
;  * return the nlc frequency shaping
;  */
; #ifdef DTS_NLC
; int getNlcFrequencyShaping(void)
; {
	.dbline 2578
;    return nlcFrequencyShaping;
	lds R16,_nlcFrequencyShaping
	clr R17
	.dbline -2
L356:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getNlcUserFrequencyShaping _getNlcUserFrequencyShaping fI
	.even
_getNlcUserFrequencyShaping::
	.dbline -1
	.dbline 2587
; }   
; #endif
; 
; /**
;  * return the nlc user frequency shaping
;  */
; #ifdef DTS_NLC
; int getNlcUserFrequencyShaping(void)
; {
	.dbline 2588
;    return nlcUserFrequencyShaping;
	lds R16,_nlcUserFrequencyShaping
	clr R17
	.dbline -2
L357:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setNlcUserFrequencyShaping _setNlcUserFrequencyShaping fV
;           temp -> R10
;        shaping -> R12,R13
	.even
_setNlcUserFrequencyShaping::
	st -y,R10
	st -y,R12
	movw R12,R16
	sbiw R28,4
	.dbline -1
	.dbline 2597
; }   
; #endif
; 
; /**
;  * set the nlc user frequency shaping
;  */
; #ifdef DTS_NLC
; void setNlcUserFrequencyShaping(int shaping)
; {
	.dbline 2598
;    if (dashboardEnabled)
	lds R2,_dashboardEnabled
	tst R2
	brne X122
	xjmp L359
X122:
X120:
	.dbline 2599
;    {
	.dbline 2600
;       uint8 temp = nlcUserFrequencyShaping;
	lds R10,_nlcUserFrequencyShaping
	.dbline 2602
;    
;       nlcUserFrequencyShaping = shaping;
	sts _nlcUserFrequencyShaping,R12
	.dbline 2603
;       nlcFrequencyShaping = shaping;
	sts _nlcFrequencyShaping,R12
	.dbline 2604
; 	  if (!Set_NLC_UserParams(0x05, nlcTargetLevel))
	lds R2,_nlcTargetLevel
	clr R3
	clr R4
	clr R5
	std y+0,R4
	std y+1,R5
	movw R18,R2
	ldi R16,5
	xcall _Set_NLC_UserParams
	cpi R16,0
	cpc R16,R17
	brne L361
X121:
	.dbline 2605
; 	     nlcUserFrequencyShaping = temp;
	sts _nlcUserFrequencyShaping,R10
L361:
	.dbline 2607
;       
;       wait(6000);
	ldi R16,6000
	ldi R17,23
	xcall _wait
	.dbline 2609
; 
;       Set_NLC_Preset(0x05, dtsNlcPreset);
	lds R2,_dtsNlcPreset
	clr R3
	clr R4
	clr R5
	std y+0,R4
	std y+1,R5
	movw R18,R2
	ldi R16,5
	xcall _Set_NLC_Preset
	.dbline 2611
; 
;       wait(6000);
	ldi R16,6000
	ldi R17,23
	xcall _wait
	.dbline 2613
; 
;       Set_NLC_TargetLevel(0x05, dtsNlcPreset, nlcTargetLevel);
	lds R2,_nlcTargetLevel
	clr R3
	clr R4
	clr R5
	std y+0,R2
	std y+1,R3
	std y+2,R4
	std y+3,R5
	lds R18,_dtsNlcPreset
	ldi R16,5
	xcall _Set_NLC_TargetLevel
	.dbline 2615
; 
; 	  updateNlcPresetParams(dtsNlcPreset);
	lds R16,_dtsNlcPreset
	xcall _updateNlcPresetParams
	.dbline 2616
;    }
L359:
	.dbline -2
L358:
	.dbline 0 ; func end
	adiw R28,4
	ld R12,y+
	ld R10,y+
	ret
	.dbsym r temp 10 c
	.dbsym r shaping 12 I
	.dbend
	.dbfunc e getNlcCompressorThreshold _getNlcCompressorThreshold fI
	.even
_getNlcCompressorThreshold::
	.dbline -1
	.dbline 2625
; }
; #endif
; 
; /**
;  * return the nlc compressor threshold
;  */
; #ifdef DTS_NLC
; int getNlcCompressorThreshold(void)
; {
	.dbline 2626
;    return nlcCompressorThreshold;
	lds R16,_nlcCompressorThreshold
	clr R17
	.dbline -2
L363:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getNlcUserCompressorThreshold _getNlcUserCompressorThreshold fI
	.even
_getNlcUserCompressorThreshold::
	.dbline -1
	.dbline 2635
; }   
; #endif
; 
; /**
;  * return the nlc user compressor threshold
;  */
; #ifdef DTS_NLC
; int getNlcUserCompressorThreshold(void)
; {
	.dbline 2636
;    return nlcUserCompressorThreshold;
	lds R16,_nlcUserCompressorThreshold
	clr R17
	.dbline -2
L364:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setNlcUserCompressorThreshold _setNlcUserCompressorThreshold fV
;           temp -> R10
;      threshold -> R12,R13
	.even
_setNlcUserCompressorThreshold::
	st -y,R10
	st -y,R12
	movw R12,R16
	sbiw R28,4
	.dbline -1
	.dbline 2645
; }   
; #endif
; 
; /**
;  * set the nlc user compressor threshold
;  */
; #ifdef DTS_NLC
; void setNlcUserCompressorThreshold(int threshold)
; {
	.dbline 2646
;    if (dashboardEnabled)
	lds R2,_dashboardEnabled
	tst R2
	brne X125
	xjmp L366
X125:
X123:
	.dbline 2647
;    {
	.dbline 2648
;       uint8 temp = nlcUserCompressorThreshold;
	lds R10,_nlcUserCompressorThreshold
	.dbline 2650
;    
;       nlcUserCompressorThreshold = threshold;
	sts _nlcUserCompressorThreshold,R12
	.dbline 2651
;       nlcCompressorThreshold = threshold;
	sts _nlcCompressorThreshold,R12
	.dbline 2652
; 	  if (!Set_NLC_UserParams(0x05, nlcTargetLevel))
	lds R2,_nlcTargetLevel
	clr R3
	clr R4
	clr R5
	std y+0,R4
	std y+1,R5
	movw R18,R2
	ldi R16,5
	xcall _Set_NLC_UserParams
	cpi R16,0
	cpc R16,R17
	brne L368
X124:
	.dbline 2653
; 	     nlcUserCompressorThreshold = temp;
	sts _nlcUserCompressorThreshold,R10
L368:
	.dbline 2655
;       
;       wait(6000);
	ldi R16,6000
	ldi R17,23
	xcall _wait
	.dbline 2657
; 
;       Set_NLC_Preset(0x05, dtsNlcPreset);
	lds R2,_dtsNlcPreset
	clr R3
	clr R4
	clr R5
	std y+0,R4
	std y+1,R5
	movw R18,R2
	ldi R16,5
	xcall _Set_NLC_Preset
	.dbline 2659
; 
;       wait(6000);
	ldi R16,6000
	ldi R17,23
	xcall _wait
	.dbline 2661
; 
;       Set_NLC_TargetLevel(0x05, dtsNlcPreset, nlcTargetLevel);
	lds R2,_nlcTargetLevel
	clr R3
	clr R4
	clr R5
	std y+0,R2
	std y+1,R3
	std y+2,R4
	std y+3,R5
	lds R18,_dtsNlcPreset
	ldi R16,5
	xcall _Set_NLC_TargetLevel
	.dbline 2663
; 
; 	  updateNlcPresetParams(dtsNlcPreset);
	lds R16,_dtsNlcPreset
	xcall _updateNlcPresetParams
	.dbline 2664
;    }
L366:
	.dbline -2
L365:
	.dbline 0 ; func end
	adiw R28,4
	ld R12,y+
	ld R10,y+
	ret
	.dbsym r temp 10 c
	.dbsym r threshold 12 I
	.dbend
	.dbfunc e getNlcCompressorRatio _getNlcCompressorRatio fI
	.even
_getNlcCompressorRatio::
	.dbline -1
	.dbline 2673
; }
; #endif
; 
; /**
;  * return the nlc compressor ratio
;  */
; #ifdef DTS_NLC
; int getNlcCompressorRatio(void)
; {
	.dbline 2674
;    return nlcCompressorRatio;
	lds R16,_nlcCompressorRatio
	clr R17
	.dbline -2
L370:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getNlcUserCompressorRatio _getNlcUserCompressorRatio fI
	.even
_getNlcUserCompressorRatio::
	.dbline -1
	.dbline 2683
; }   
; #endif
; 
; /**
;  * return the nlc user compressor ratio
;  */
; #ifdef DTS_NLC
; int getNlcUserCompressorRatio(void)
; {
	.dbline 2684
;    return nlcUserCompressorRatio;
	lds R16,_nlcUserCompressorRatio
	clr R17
	.dbline -2
L371:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setNlcUserCompressorRatio _setNlcUserCompressorRatio fV
;           temp -> R10
;          ratio -> R12,R13
	.even
_setNlcUserCompressorRatio::
	st -y,R10
	st -y,R12
	movw R12,R16
	sbiw R28,4
	.dbline -1
	.dbline 2693
; }   
; #endif
; 
; /**
;  * set the nlc user compressor ratio
;  */
; #ifdef DTS_NLC
; void setNlcUserCompressorRatio(int ratio)
; {
	.dbline 2694
;    if (dashboardEnabled)
	lds R2,_dashboardEnabled
	tst R2
	brne X128
	xjmp L373
X128:
X126:
	.dbline 2695
;    {
	.dbline 2696
;       uint8 temp = nlcUserCompressorRatio;
	lds R10,_nlcUserCompressorRatio
	.dbline 2698
;    
;       nlcUserCompressorRatio = ratio;
	sts _nlcUserCompressorRatio,R12
	.dbline 2699
;       nlcCompressorRatio = ratio;
	sts _nlcCompressorRatio,R12
	.dbline 2700
; 	  if (!Set_NLC_UserParams(0x05, nlcTargetLevel))
	lds R2,_nlcTargetLevel
	clr R3
	clr R4
	clr R5
	std y+0,R4
	std y+1,R5
	movw R18,R2
	ldi R16,5
	xcall _Set_NLC_UserParams
	cpi R16,0
	cpc R16,R17
	brne L375
X127:
	.dbline 2701
; 	     nlcUserCompressorRatio = temp;
	sts _nlcUserCompressorRatio,R10
L375:
	.dbline 2703
;       
;       wait(6000);
	ldi R16,6000
	ldi R17,23
	xcall _wait
	.dbline 2705
; 
;       Set_NLC_Preset(0x05, dtsNlcPreset);
	lds R2,_dtsNlcPreset
	clr R3
	clr R4
	clr R5
	std y+0,R4
	std y+1,R5
	movw R18,R2
	ldi R16,5
	xcall _Set_NLC_Preset
	.dbline 2707
; 
;       wait(6000);
	ldi R16,6000
	ldi R17,23
	xcall _wait
	.dbline 2709
; 
;       Set_NLC_TargetLevel(0x05, dtsNlcPreset, nlcTargetLevel);
	lds R2,_nlcTargetLevel
	clr R3
	clr R4
	clr R5
	std y+0,R2
	std y+1,R3
	std y+2,R4
	std y+3,R5
	lds R18,_dtsNlcPreset
	ldi R16,5
	xcall _Set_NLC_TargetLevel
	.dbline 2711
; 
; 	  updateNlcPresetParams(dtsNlcPreset);
	lds R16,_dtsNlcPreset
	xcall _updateNlcPresetParams
	.dbline 2712
;    }
L373:
	.dbline -2
L372:
	.dbline 0 ; func end
	adiw R28,4
	ld R12,y+
	ld R10,y+
	ret
	.dbsym r temp 10 c
	.dbsym r ratio 12 I
	.dbend
	.dbfunc e setNlcUserSave _setNlcUserSave fV
;              s -> R20,R21
	.even
_setNlcUserSave::
	st -y,R20
	st -y,R21
	movw R20,R16
	.dbline -1
	.dbline 2719
; }
; #endif
; 
; /** saves nlc user parameters to eeprom */
; #ifdef DTS_NLC
; void setNlcUserSave(int s)
; {
	.dbline 2720
;    if (dashboardEnabled)
	lds R2,_dashboardEnabled
	tst R2
	breq L378
X129:
	.dbline 2721
;    {
	.dbline 2722
;       if (s == 1)
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	brne L380
X130:
	.dbline 2723
;          saveNlcUserParametersToEE();
	xcall _saveNlcUserParametersToEE
L380:
	.dbline 2724
;    }
L378:
	.dbline -2
L377:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r s 20 I
	.dbend
	.dbfunc e setTargetLevel1770 _setTargetLevel1770 fV
;            val -> R20,R21
	.even
_setTargetLevel1770::
	st -y,R20
	st -y,R21
	movw R20,R16
	.dbline -1
	.dbline 2733
; }
; #endif
; 
; /**
;  * set NLC target level to -24LKFS
;  */
; #ifdef DTS_NLC
; void setTargetLevel1770(int val)
; {
	.dbline 2734
;    if (dashboardEnabled)
	lds R2,_dashboardEnabled
	tst R2
	breq L383
X131:
	.dbline 2735
;    {
	.dbline 2736
;       if (val == 1)
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	brne L385
X132:
	.dbline 2737
; 	  {
	.dbline 2738
; 	     setNlcTargetLevel(16);
	ldi R16,16
	ldi R17,0
	xcall _setNlcTargetLevel
	.dbline 2739
; 		 reportParamValue(OID_NLC_TARGET_LEVEL);
	ldi R16,3889
	ldi R17,15
	xcall _reportParamValue
	.dbline 2740
; 	  }
L385:
	.dbline 2741
;    }
L383:
	.dbline -2
L382:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r val 20 I
	.dbend
	.dbfunc e getNlcInShortAvg _getNlcInShortAvg fD
	.even
_getNlcInShortAvg::
	st -y,R10
	st -y,R11
	.dbline -1
	.dbline 2750
; }
; #endif
; 
; /**
;  * return the nlc in short average
;  */
; #ifdef DTS_NLC
; float getNlcInShortAvg(void)
; {
	.dbline 2751
;    if (isDtsInitialized())
	xcall _isDtsInitialized
	tst R16
	breq L388
X133:
	.dbline 2752
;       if (Get_NLC_InShortAvg (0x05, &nlcInShortAvg))
	ldi R18,<_nlcInShortAvg
	ldi R19,>_nlcInShortAvg
	ldi R16,5
	xcall _Get_NLC_InShortAvg
	cpi R16,0
	cpc R16,R17
	breq L390
X134:
	.dbline 2753
;          return nlcInShortAvg;
	lds R18,_nlcInShortAvg+2
	lds R19,_nlcInShortAvg+2+1
	lds R16,_nlcInShortAvg
	lds R17,_nlcInShortAvg+1
	xjmp L387
L390:
L388:
	.dbline 2755
; 
;    return 0;
	ldi R16,<L392
	ldi R17,>L392
	xcall elpm32
	.dbline -2
L387:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbend
	.dbfunc e setNlcInShortAvg _setNlcInShortAvg fV
;            val -> y+0
	.even
_setNlcInShortAvg::
	xcall push_arg4
	.dbline -1
	.dbline 2764
; }   
; #endif
; 
; /**
;  * set the nlc in short average
;  */
; #ifdef DTS_NLC
; void setNlcInShortAvg(float val)
; {
	.dbline 2765
;    nlcInShortAvg = val;
	ldd R2,y+0
	ldd R3,y+1
	ldd R4,y+2
	ldd R5,y+3
	sts _nlcInShortAvg+1,R3
	sts _nlcInShortAvg,R2
	sts _nlcInShortAvg+2+1,R5
	sts _nlcInShortAvg+2,R4
	.dbline -2
L393:
	.dbline 0 ; func end
	adiw R28,4
	ret
	.dbsym l val 0 D
	.dbend
	.dbfunc e getNlcInTruePeak _getNlcInTruePeak fD
	.even
_getNlcInTruePeak::
	st -y,R10
	st -y,R11
	.dbline -1
	.dbline 2774
; }   
; #endif
; 
; /**
;  * return the nlc in true peak
;  */
; #ifdef DTS_NLC
; float getNlcInTruePeak(void)
; {
	.dbline 2775
;    if (isDtsInitialized())
	xcall _isDtsInitialized
	tst R16
	breq L395
X135:
	.dbline 2776
;       if (Get_NLC_InTruePeak (0x05, &nlcInTruePeak))
	ldi R18,<_nlcInTruePeak
	ldi R19,>_nlcInTruePeak
	ldi R16,5
	xcall _Get_NLC_InTruePeak
	cpi R16,0
	cpc R16,R17
	breq L397
X136:
	.dbline 2777
;          return nlcInTruePeak;
	lds R18,_nlcInTruePeak+2
	lds R19,_nlcInTruePeak+2+1
	lds R16,_nlcInTruePeak
	lds R17,_nlcInTruePeak+1
	xjmp L394
L397:
L395:
	.dbline 2779
; 
;    return 0;
	ldi R16,<L392
	ldi R17,>L392
	xcall elpm32
	.dbline -2
L394:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbend
	.dbfunc e setNlcInTruePeak _setNlcInTruePeak fV
;            val -> y+0
	.even
_setNlcInTruePeak::
	xcall push_arg4
	.dbline -1
	.dbline 2788
; }   
; #endif
; 
; /**
;  * set the nlc in true peak
;  */
; #ifdef DTS_NLC
; void setNlcInTruePeak(float val)
; {
	.dbline 2789
;    nlcInTruePeak = val;
	ldd R2,y+0
	ldd R3,y+1
	ldd R4,y+2
	ldd R5,y+3
	sts _nlcInTruePeak+1,R3
	sts _nlcInTruePeak,R2
	sts _nlcInTruePeak+2+1,R5
	sts _nlcInTruePeak+2,R4
	.dbline -2
L399:
	.dbline 0 ; func end
	adiw R28,4
	ret
	.dbsym l val 0 D
	.dbend
	.dbfunc e getNlcOutShortAvg _getNlcOutShortAvg fD
	.even
_getNlcOutShortAvg::
	st -y,R10
	st -y,R11
	.dbline -1
	.dbline 2798
; }   
; #endif
; 
; /**
;  * return the nlc out short average
;  */
; #ifdef DTS_NLC
; float getNlcOutShortAvg(void)
; {
	.dbline 2799
;    if (isDtsInitialized())
	xcall _isDtsInitialized
	tst R16
	breq L401
X137:
	.dbline 2800
;       if (Get_NLC_OutShortAvg (0x05, &nlcOutShortAvg))
	ldi R18,<_nlcOutShortAvg
	ldi R19,>_nlcOutShortAvg
	ldi R16,5
	xcall _Get_NLC_OutShortAvg
	cpi R16,0
	cpc R16,R17
	breq L403
X138:
	.dbline 2801
;          return nlcOutShortAvg;
	lds R18,_nlcOutShortAvg+2
	lds R19,_nlcOutShortAvg+2+1
	lds R16,_nlcOutShortAvg
	lds R17,_nlcOutShortAvg+1
	xjmp L400
L403:
L401:
	.dbline 2803
; 
;    return 0;
	ldi R16,<L392
	ldi R17,>L392
	xcall elpm32
	.dbline -2
L400:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbend
	.dbfunc e setNlcOutShortAvg _setNlcOutShortAvg fV
;            val -> y+0
	.even
_setNlcOutShortAvg::
	xcall push_arg4
	.dbline -1
	.dbline 2812
; }   
; #endif
; 
; /**
;  * set the nlc out short average
;  */
; #ifdef DTS_NLC
; void setNlcOutShortAvg(float val)
; {
	.dbline 2813
;    nlcOutShortAvg = val;
	ldd R2,y+0
	ldd R3,y+1
	ldd R4,y+2
	ldd R5,y+3
	sts _nlcOutShortAvg+1,R3
	sts _nlcOutShortAvg,R2
	sts _nlcOutShortAvg+2+1,R5
	sts _nlcOutShortAvg+2,R4
	.dbline -2
L405:
	.dbline 0 ; func end
	adiw R28,4
	ret
	.dbsym l val 0 D
	.dbend
	.dbfunc e getNlcOutTruePeak _getNlcOutTruePeak fD
	.even
_getNlcOutTruePeak::
	st -y,R10
	st -y,R11
	.dbline -1
	.dbline 2822
; }   
; #endif
; 
; /**
;  * return the nlc out true peak
;  */
; #ifdef DTS_NLC
; float getNlcOutTruePeak(void)
; {
	.dbline 2823
;    if (isDtsInitialized())
	xcall _isDtsInitialized
	tst R16
	breq L407
X139:
	.dbline 2824
;       if (Get_NLC_OutTruePeak (0x05, &nlcOutTruePeak))
	ldi R18,<_nlcOutTruePeak
	ldi R19,>_nlcOutTruePeak
	ldi R16,5
	xcall _Get_NLC_OutTruePeak
	cpi R16,0
	cpc R16,R17
	breq L409
X140:
	.dbline 2825
;          return nlcOutTruePeak;
	lds R18,_nlcOutTruePeak+2
	lds R19,_nlcOutTruePeak+2+1
	lds R16,_nlcOutTruePeak
	lds R17,_nlcOutTruePeak+1
	xjmp L406
L409:
L407:
	.dbline 2827
; 
;    return 0;
	ldi R16,<L392
	ldi R17,>L392
	xcall elpm32
	.dbline -2
L406:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbend
	.dbfunc e setNlcOutTruePeak _setNlcOutTruePeak fV
;            val -> y+0
	.even
_setNlcOutTruePeak::
	xcall push_arg4
	.dbline -1
	.dbline 2836
; }   
; #endif
; 
; /**
;  * set the nlc out true peak
;  */
; #ifdef DTS_NLC
; void setNlcOutTruePeak(float val)
; {
	.dbline 2837
;    nlcOutTruePeak = val;
	ldd R2,y+0
	ldd R3,y+1
	ldd R4,y+2
	ldd R5,y+3
	sts _nlcOutTruePeak+1,R3
	sts _nlcOutTruePeak,R2
	sts _nlcOutTruePeak+2+1,R5
	sts _nlcOutTruePeak+2,R4
	.dbline -2
L411:
	.dbline 0 ; func end
	adiw R28,4
	ret
	.dbsym l val 0 D
	.dbend
	.dbfunc e getNlcOutCorrection _getNlcOutCorrection fD
	.even
_getNlcOutCorrection::
	.dbline -1
	.dbline 2846
; }   
; #endif
; 
; /**
;  * return the nlc out correction
;  */
; #ifdef DTS_NLC
; float getNlcOutCorrection(void)
; {
	.dbline 2847
;    if (isDtsInitialized())
	xcall _isDtsInitialized
	tst R16
	breq L413
X141:
	.dbline 2848
;       if (Get_NLC_OutCorrection (0x05, &nlcOutCorrection))
	ldi R18,<_nlcOutCorrection
	ldi R19,>_nlcOutCorrection
	ldi R16,5
	xcall _Get_NLC_OutCorrection
	cpi R16,0
	cpc R16,R17
	breq L415
X142:
	.dbline 2849
;          return nlcOutCorrection;
	lds R18,_nlcOutCorrection+2
	lds R19,_nlcOutCorrection+2+1
	lds R16,_nlcOutCorrection
	lds R17,_nlcOutCorrection+1
	xjmp L412
L415:
L413:
	.dbline 2851
; 
;    return 0;
	ldi R16,<L392
	ldi R17,>L392
	xcall elpm32
	.dbline -2
L412:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setNlcOutCorrection _setNlcOutCorrection fV
;            val -> y+0
	.even
_setNlcOutCorrection::
	xcall push_arg4
	.dbline -1
	.dbline 2860
; }   
; #endif
; 
; /**
;  * set the nlc out correction
;  */
; #ifdef DTS_NLC
; void setNlcOutCorrection(float val)
; {
	.dbline 2861
;    nlcOutCorrection = val;
	ldd R2,y+0
	ldd R3,y+1
	ldd R4,y+2
	ldd R5,y+3
	sts _nlcOutCorrection+1,R3
	sts _nlcOutCorrection,R2
	sts _nlcOutCorrection+2+1,R5
	sts _nlcOutCorrection+2,R4
	.dbline -2
L417:
	.dbline 0 ; func end
	adiw R28,4
	ret
	.dbsym l val 0 D
	.dbend
	.dbfunc e getNlcOutCompression _getNlcOutCompression fD
	.even
_getNlcOutCompression::
	.dbline -1
	.dbline 2870
; }   
; #endif
; 
; /**
;  * return the nlc out compression
;  */
; #ifdef DTS_NLC
; float getNlcOutCompression(void)
; {
	.dbline 2871
;    if (isDtsInitialized())
	xcall _isDtsInitialized
	tst R16
	breq L419
X143:
	.dbline 2872
;       if (Get_NLC_OutCompression (0x05, &nlcOutCompression))
	ldi R18,<_nlcOutCompression
	ldi R19,>_nlcOutCompression
	ldi R16,5
	xcall _Get_NLC_OutCompression
	cpi R16,0
	cpc R16,R17
	breq L421
X144:
	.dbline 2873
;          return nlcOutCompression;
	lds R18,_nlcOutCompression+2
	lds R19,_nlcOutCompression+2+1
	lds R16,_nlcOutCompression
	lds R17,_nlcOutCompression+1
	xjmp L418
L421:
L419:
	.dbline 2875
; 
;    return 0;
	ldi R16,<L392
	ldi R17,>L392
	xcall elpm32
	.dbline -2
L418:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setNlcOutCompression _setNlcOutCompression fV
;            val -> y+0
	.even
_setNlcOutCompression::
	xcall push_arg4
	.dbline -1
	.dbline 2884
; }   
; #endif
; 
; /**
;  * set the nlc out compression
;  */
; #ifdef DTS_NLC
; void setNlcOutCompression(float val)
; {
	.dbline 2885
;    nlcOutCompression = val;
	ldd R2,y+0
	ldd R3,y+1
	ldd R4,y+2
	ldd R5,y+3
	sts _nlcOutCompression+1,R3
	sts _nlcOutCompression,R2
	sts _nlcOutCompression+2+1,R5
	sts _nlcOutCompression+2,R4
	.dbline -2
L423:
	.dbline 0 ; func end
	adiw R28,4
	ret
	.dbsym l val 0 D
	.dbend
	.dbfunc e getNlcAuxInShortAvg _getNlcAuxInShortAvg fD
	.even
_getNlcAuxInShortAvg::
	.dbline -1
	.dbline 2894
; }   
; #endif
; 
; /**
;  * return the nlc aux in short average
;  */
; #ifdef DTS_NLC
; float getNlcAuxInShortAvg(void)
; {
	.dbline 2895
;    if (isDtsInitialized())
	xcall _isDtsInitialized
	tst R16
	breq L425
X145:
	.dbline 2896
;       if (Get_NLC_AuxInShortAvg (0x05, &nlcAuxInShortAvg))
	ldi R18,<_nlcAuxInShortAvg
	ldi R19,>_nlcAuxInShortAvg
	ldi R16,5
	xcall _Get_NLC_AuxInShortAvg
	cpi R16,0
	cpc R16,R17
	breq L427
X146:
	.dbline 2897
;          return nlcAuxInShortAvg;
	lds R18,_nlcAuxInShortAvg+2
	lds R19,_nlcAuxInShortAvg+2+1
	lds R16,_nlcAuxInShortAvg
	lds R17,_nlcAuxInShortAvg+1
	xjmp L424
L427:
L425:
	.dbline 2899
; 
;    return 0;	  
	ldi R16,<L392
	ldi R17,>L392
	xcall elpm32
	.dbline -2
L424:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setNlcAuxInShortAvg _setNlcAuxInShortAvg fV
;            val -> y+0
	.even
_setNlcAuxInShortAvg::
	xcall push_arg4
	.dbline -1
	.dbline 2908
; }   
; #endif
; 
; /**
;  * set the nlc aux in short average
;  */
; #ifdef DTS_NLC
; void setNlcAuxInShortAvg(float val)
; {
	.dbline 2909
;    nlcAuxInShortAvg = val;
	ldd R2,y+0
	ldd R3,y+1
	ldd R4,y+2
	ldd R5,y+3
	sts _nlcAuxInShortAvg+1,R3
	sts _nlcAuxInShortAvg,R2
	sts _nlcAuxInShortAvg+2+1,R5
	sts _nlcAuxInShortAvg+2,R4
	.dbline -2
L429:
	.dbline 0 ; func end
	adiw R28,4
	ret
	.dbsym l val 0 D
	.dbend
	.dbfunc e getNlcAuxInTruePeak _getNlcAuxInTruePeak fD
	.even
_getNlcAuxInTruePeak::
	.dbline -1
	.dbline 2918
; }   
; #endif
; 
; /**
;  * return the nlc aux in true peak
;  */
; #ifdef DTS_NLC
; float getNlcAuxInTruePeak(void)
; {
	.dbline 2919
;    if (isDtsInitialized())
	xcall _isDtsInitialized
	tst R16
	breq L431
X147:
	.dbline 2920
;       if (Get_NLC_AuxInTruePeak (0x05, &nlcAuxInTruePeak))
	ldi R18,<_nlcAuxInTruePeak
	ldi R19,>_nlcAuxInTruePeak
	ldi R16,5
	xcall _Get_NLC_AuxInTruePeak
	cpi R16,0
	cpc R16,R17
	breq L433
X148:
	.dbline 2921
;          return nlcAuxInTruePeak;
	lds R18,_nlcAuxInTruePeak+2
	lds R19,_nlcAuxInTruePeak+2+1
	lds R16,_nlcAuxInTruePeak
	lds R17,_nlcAuxInTruePeak+1
	xjmp L430
L433:
L431:
	.dbline 2923
; 
;    return 0;
	ldi R16,<L392
	ldi R17,>L392
	xcall elpm32
	.dbline -2
L430:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setNlcAuxInTruePeak _setNlcAuxInTruePeak fV
;            val -> y+0
	.even
_setNlcAuxInTruePeak::
	xcall push_arg4
	.dbline -1
	.dbline 2932
; }   
; #endif
; 
; /**
;  * set the nlc aux in true peak
;  */
; #ifdef DTS_NLC
; void setNlcAuxInTruePeak(float val)
; {
	.dbline 2933
;    nlcAuxInTruePeak = val;
	ldd R2,y+0
	ldd R3,y+1
	ldd R4,y+2
	ldd R5,y+3
	sts _nlcAuxInTruePeak+1,R3
	sts _nlcAuxInTruePeak,R2
	sts _nlcAuxInTruePeak+2+1,R5
	sts _nlcAuxInTruePeak+2,R4
	.dbline -2
L435:
	.dbline 0 ; func end
	adiw R28,4
	ret
	.dbsym l val 0 D
	.dbend
	.dbfunc e getNlcAuxOutShortAvg _getNlcAuxOutShortAvg fD
	.even
_getNlcAuxOutShortAvg::
	.dbline -1
	.dbline 2942
; }   
; #endif
; 
; /**
;  * return the nlc aux out short average
;  */
; #ifdef DTS_NLC
; float getNlcAuxOutShortAvg(void)
; {
	.dbline 2943
;    if (isDtsInitialized())
	xcall _isDtsInitialized
	tst R16
	breq L437
X149:
	.dbline 2944
;       if (Get_NLC_AuxOutShortAvg (0x05, &nlcAuxOutShortAvg))
	ldi R18,<_nlcAuxOutShortAvg
	ldi R19,>_nlcAuxOutShortAvg
	ldi R16,5
	xcall _Get_NLC_AuxOutShortAvg
	cpi R16,0
	cpc R16,R17
	breq L439
X150:
	.dbline 2945
;          return nlcAuxOutShortAvg;
	lds R18,_nlcAuxOutShortAvg+2
	lds R19,_nlcAuxOutShortAvg+2+1
	lds R16,_nlcAuxOutShortAvg
	lds R17,_nlcAuxOutShortAvg+1
	xjmp L436
L439:
L437:
	.dbline 2947
; 
;    return 0;
	ldi R16,<L392
	ldi R17,>L392
	xcall elpm32
	.dbline -2
L436:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setNlcAuxOutShortAvg _setNlcAuxOutShortAvg fV
;            val -> y+0
	.even
_setNlcAuxOutShortAvg::
	xcall push_arg4
	.dbline -1
	.dbline 2956
; }   
; #endif
; 
; /**
;  * set the nlc aux out short average
;  */
; #ifdef DTS_NLC
; void setNlcAuxOutShortAvg(float val)
; {
	.dbline 2957
;    nlcAuxOutShortAvg = val;
	ldd R2,y+0
	ldd R3,y+1
	ldd R4,y+2
	ldd R5,y+3
	sts _nlcAuxOutShortAvg+1,R3
	sts _nlcAuxOutShortAvg,R2
	sts _nlcAuxOutShortAvg+2+1,R5
	sts _nlcAuxOutShortAvg+2,R4
	.dbline -2
L441:
	.dbline 0 ; func end
	adiw R28,4
	ret
	.dbsym l val 0 D
	.dbend
	.dbfunc e getNlcAuxOutTruePeak _getNlcAuxOutTruePeak fD
	.even
_getNlcAuxOutTruePeak::
	.dbline -1
	.dbline 2966
; }   
; #endif
; 
; /**
;  * return the nlc aux out true peak
;  */
; #ifdef DTS_NLC
; float getNlcAuxOutTruePeak(void)
; {
	.dbline 2967
;    if (isDtsInitialized())
	xcall _isDtsInitialized
	tst R16
	breq L443
X151:
	.dbline 2968
;       if (Get_NLC_AuxOutTruePeak (0x05, &nlcAuxOutTruePeak))
	ldi R18,<_nlcAuxOutTruePeak
	ldi R19,>_nlcAuxOutTruePeak
	ldi R16,5
	xcall _Get_NLC_AuxOutTruePeak
	cpi R16,0
	cpc R16,R17
	breq L445
X152:
	.dbline 2969
;          return nlcAuxOutTruePeak;
	lds R18,_nlcAuxOutTruePeak+2
	lds R19,_nlcAuxOutTruePeak+2+1
	lds R16,_nlcAuxOutTruePeak
	lds R17,_nlcAuxOutTruePeak+1
	xjmp L442
L445:
L443:
	.dbline 2971
; 
;    return 0;	  
	ldi R16,<L392
	ldi R17,>L392
	xcall elpm32
	.dbline -2
L442:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setNlcAuxOutTruePeak _setNlcAuxOutTruePeak fV
;            val -> y+0
	.even
_setNlcAuxOutTruePeak::
	xcall push_arg4
	.dbline -1
	.dbline 2980
; }   
; #endif
; 
; /**
;  * set the nlc aux out true peak
;  */
; #ifdef DTS_NLC
; void setNlcAuxOutTruePeak(float val)
; {
	.dbline 2981
;    nlcAuxOutTruePeak = val;
	ldd R2,y+0
	ldd R3,y+1
	ldd R4,y+2
	ldd R5,y+3
	sts _nlcAuxOutTruePeak+1,R3
	sts _nlcAuxOutTruePeak,R2
	sts _nlcAuxOutTruePeak+2+1,R5
	sts _nlcAuxOutTruePeak+2,R4
	.dbline -2
L447:
	.dbline 0 ; func end
	adiw R28,4
	ret
	.dbsym l val 0 D
	.dbend
	.dbfunc e getNlcAuxOutCorrection _getNlcAuxOutCorrection fD
	.even
_getNlcAuxOutCorrection::
	.dbline -1
	.dbline 2990
; }   
; #endif
; 
; /**
;  * return the nlc aux out correction
;  */
; #ifdef DTS_NLC
; float getNlcAuxOutCorrection(void)
; {
	.dbline 2991
;    if (isDtsInitialized())
	xcall _isDtsInitialized
	tst R16
	breq L449
X153:
	.dbline 2992
;       if (Get_NLC_AuxOutCorrection (0x05, &nlcAuxOutCorrection))
	ldi R18,<_nlcAuxOutCorrection
	ldi R19,>_nlcAuxOutCorrection
	ldi R16,5
	xcall _Get_NLC_AuxOutCorrection
	cpi R16,0
	cpc R16,R17
	breq L451
X154:
	.dbline 2993
;          return nlcAuxOutCorrection;
	lds R18,_nlcAuxOutCorrection+2
	lds R19,_nlcAuxOutCorrection+2+1
	lds R16,_nlcAuxOutCorrection
	lds R17,_nlcAuxOutCorrection+1
	xjmp L448
L451:
L449:
	.dbline 2995
;    
;    return 0;
	ldi R16,<L392
	ldi R17,>L392
	xcall elpm32
	.dbline -2
L448:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setNlcAuxOutCorrection _setNlcAuxOutCorrection fV
;            val -> y+0
	.even
_setNlcAuxOutCorrection::
	xcall push_arg4
	.dbline -1
	.dbline 3004
; }   
; #endif
; 
; /**
;  * set the nlc aux out correction
;  */
; #ifdef DTS_NLC
; void setNlcAuxOutCorrection(float val)
; {
	.dbline 3005
;    nlcAuxOutCorrection = val;
	ldd R2,y+0
	ldd R3,y+1
	ldd R4,y+2
	ldd R5,y+3
	sts _nlcAuxOutCorrection+1,R3
	sts _nlcAuxOutCorrection,R2
	sts _nlcAuxOutCorrection+2+1,R5
	sts _nlcAuxOutCorrection+2,R4
	.dbline -2
L453:
	.dbline 0 ; func end
	adiw R28,4
	ret
	.dbsym l val 0 D
	.dbend
	.dbfunc e getNlcAuxOutCompression _getNlcAuxOutCompression fD
	.even
_getNlcAuxOutCompression::
	.dbline -1
	.dbline 3014
; }   
; #endif
; 
; /**
;  * return the nlc aux out compression
;  */
; #ifdef DTS_NLC
; float getNlcAuxOutCompression(void)
; {
	.dbline 3015
;    if (isDtsInitialized())
	xcall _isDtsInitialized
	tst R16
	breq L455
X155:
	.dbline 3016
;       if (Get_NLC_AuxOutCompression (0x05, &nlcAuxOutCompression))
	ldi R18,<_nlcAuxOutCompression
	ldi R19,>_nlcAuxOutCompression
	ldi R16,5
	xcall _Get_NLC_AuxOutCompression
	cpi R16,0
	cpc R16,R17
	breq L457
X156:
	.dbline 3017
;          return nlcAuxOutCompression;
	lds R18,_nlcAuxOutCompression+2
	lds R19,_nlcAuxOutCompression+2+1
	lds R16,_nlcAuxOutCompression
	lds R17,_nlcAuxOutCompression+1
	xjmp L454
L457:
L455:
	.dbline 3019
; 
;    return 0;
	ldi R16,<L392
	ldi R17,>L392
	xcall elpm32
	.dbline -2
L454:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setNlcAuxOutCompression _setNlcAuxOutCompression fV
;            val -> y+0
	.even
_setNlcAuxOutCompression::
	xcall push_arg4
	.dbline -1
	.dbline 3028
; }   
; #endif
; 
; /**
;  * set the nlc aux out compression
;  */
; #ifdef DTS_NLC
; void setNlcAuxOutCompression(float val)
; {
	.dbline 3029
;    nlcAuxOutCompression = val;
	ldd R2,y+0
	ldd R3,y+1
	ldd R4,y+2
	ldd R5,y+3
	sts _nlcAuxOutCompression+1,R3
	sts _nlcAuxOutCompression,R2
	sts _nlcAuxOutCompression+2+1,R5
	sts _nlcAuxOutCompression+2,R4
	.dbline -2
L459:
	.dbline 0 ; func end
	adiw R28,4
	ret
	.dbsym l val 0 D
	.dbend
	.dbfunc e readNlcLoggingValues _readNlcLoggingValues fV
	.even
_readNlcLoggingValues::
	.dbline -1
	.dbline 3038
; }   
; #endif
; 
; /**
;  * read all the logging parameters from daughter board at once
;  */
; #ifdef DTS_NLC
; void readNlcLoggingValues(void)
; {
	.dbline 3039
;    if (isDtsInitialized())
	xcall _isDtsInitialized
	tst R16
	breq L461
X157:
	.dbline 3040
;    {
	.dbline 3041
;       if(Get_NLC_Status (0x05))
	ldi R16,5
	xcall _Get_NLC_Status
	cpi R16,0
	cpc R16,R17
	breq L463
X158:
	.dbline 3042
;          NOP();
	nop
L463:
	.dbline 3043
;    }		 
L461:
	.dbline -2
L460:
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
;     if (dashboardEnabled)
; 	   return OGP_MENU_NORMAL;
; 	else  
; 	   return OGP_MENU_HIDDEN;
; }
; #endif
; 
; /**
;  * return the menu state of upmix settings (dashboard disabled) menu
;  */
; #ifdef DTS_UPMIX
; uint8 getDtsUpmixDdMenuState(void)
; {
;     if (dashboardEnabled)
; 	   return OGP_MENU_HIDDEN;
; 	else 
; 	   return OGP_MENU_READONLY;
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
	breq L466
X159:
	.dbline 3083
; 	   return OGP_MENU_NORMAL;
	ldi R16,2
	xjmp L465
L466:
	.dbline 3085
; 	else 
; 	   return OGP_MENU_HIDDEN;
	clr R16
	.dbline -2
L465:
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
	breq L469
X160:
	.dbline 3094
; 	   return OGP_MENU_HIDDEN;
	clr R16
	xjmp L468
L469:
	.dbline 3096
; 	else 
; 	   return OGP_MENU_READONLY;
	ldi R16,1
	.dbline -2
L468:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getDtsNlcDeMenuState _getDtsNlcDeMenuState fc
	.even
_getDtsNlcDeMenuState::
	.dbline -1
	.dbline 3156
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
	.dbline 3157
;     if (dashboardEnabled) 
	lds R2,_dashboardEnabled
	tst R2
	breq L472
X161:
	.dbline 3158
; 	   return OGP_MENU_NORMAL;
	ldi R16,2
	xjmp L471
L472:
	.dbline 3160
; 	else  
; 	   return OGP_MENU_HIDDEN;
	clr R16
	.dbline -2
L471:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getDtsNlcDdMenuState _getDtsNlcDdMenuState fc
	.even
_getDtsNlcDdMenuState::
	.dbline -1
	.dbline 3169
; }
; #endif
; 
; /**
;  * return the menu state of NLC (dashboard disabled) menu
;  */
; #ifdef DTS_NLC
; uint8 getDtsNlcDdMenuState(void)
; {
	.dbline 3170
;    if (dashboardEnabled)
	lds R2,_dashboardEnabled
	tst R2
	breq L475
X162:
	.dbline 3171
;       return OGP_MENU_HIDDEN;
	clr R16
	xjmp L474
L475:
	.dbline 3173
;    else 
; 	  return OGP_MENU_READONLY;
	ldi R16,1
	.dbline -2
L474:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getDtsNlcPresetUserMenuState _getDtsNlcPresetUserMenuState fc
	.even
_getDtsNlcPresetUserMenuState::
	.dbline -1
	.dbline 3182
; }
; #endif
; 
; /**
;  * return the menu state of user preset(dashboard enabled) menu
;  */
; #ifdef DTS_NLC
; uint8 getDtsNlcPresetUserMenuState(void)
; {
	.dbline 3183
;    if ((dashboardEnabled) && (dtsNlcPreset == 3)) 
	lds R2,_dashboardEnabled
	tst R2
	breq L478
X163:
	lds R24,_dtsNlcPreset
	cpi R24,3
	brne L478
X164:
	.dbline 3184
; 	  return OGP_MENU_NORMAL;
	ldi R16,2
	xjmp L477
L478:
	.dbline 3186
;    else	  
; 	  return OGP_MENU_HIDDEN;
	clr R16
	.dbline -2
L477:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getDtsNlcPresetDdMenuState _getDtsNlcPresetDdMenuState fc
	.even
_getDtsNlcPresetDdMenuState::
	.dbline -1
	.dbline 3195
; }
; #endif
; 
; /**
;  * return the menu state of nlc preset(dashboard disabled) menu
;  */
; #ifdef DTS_NLC
; uint8 getDtsNlcPresetDdMenuState(void)
; {
	.dbline 3196
;    if (dashboardEnabled)
	lds R2,_dashboardEnabled
	tst R2
	breq L481
X165:
	.dbline 3197
;       return OGP_MENU_HIDDEN;
	clr R16
	xjmp L480
L481:
	.dbline 3199
;    else 
; 	  return OGP_MENU_READONLY;
	ldi R16,1
	.dbline -2
L480:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getDtsNlcPresetLmaMenuState _getDtsNlcPresetLmaMenuState fc
	.even
_getDtsNlcPresetLmaMenuState::
	.dbline -1
	.dbline 3208
; }
; #endif
; 
; /**
;  * return the menu state of light meduim aggressive(dashboard enabled) menu
;  */
; #ifdef DTS_NLC
; uint8 getDtsNlcPresetLmaMenuState(void)
; {
	.dbline 3209
;    if ((dashboardEnabled) && (dtsNlcPreset < 3))
	lds R2,_dashboardEnabled
	tst R2
	breq L484
X166:
	lds R24,_dtsNlcPreset
	cpi R24,3
	brsh L484
X167:
	.dbline 3210
; 	  return OGP_MENU_NORMAL;
	ldi R16,2
	xjmp L483
L484:
	.dbline 3212
;    else	  
; 	  return OGP_MENU_HIDDEN;
	clr R16
	.dbline -2
L483:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e writeMuxAudio2FPGA _writeMuxAudio2FPGA fV
	.even
_writeMuxAudio2FPGA::
	.dbline -1
	.dbline 3224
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
L486:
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
L495:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r temp 10 I
	.dbend
	.dbfunc e updateNlcPresetParams _updateNlcPresetParams fV
;         preset -> R16
	.even
_updateNlcPresetParams::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 3327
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
	.dbline 3328
;    switch (preset)
	mov R20,R16
	clr R21
	cpi R20,0
	cpc R20,R21
	breq L504
X168:
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	breq L505
X169:
	cpi R20,2
	ldi R30,0
	cpc R21,R30
	brne X172
	xjmp L506
X172:
X170:
	cpi R20,3
	ldi R30,0
	cpc R21,R30
	brne X173
	xjmp L507
X173:
X171:
	xjmp L501
L504:
	.dbline 3331
;    {
;       case 0: //light
; 	     nlcCorrectionRatio = nlcLightCorrectionRatio;
	ldi R24,80
	sts _nlcCorrectionRatio,R24
	.dbline 3332
; 		 nlcUpperThreshold = nlcLightUpperThreshold;
	clr R2
	sts _nlcUpperThreshold,R2
	.dbline 3333
; 		 nlcLowerThreshold = nlcLightLowerThreshold;
	sts _nlcLowerThreshold,R2
	.dbline 3334
; 		 nlcDeadBand = nlcLightDeadBand;
	ldi R24,12
	sts _nlcDeadBand,R24
	.dbline 3335
; 		 nlcNoiseFloor = nlcLightNoiseFloor;
	ldi R24,30
	sts _nlcNoiseFloor,R24
	.dbline 3336
; 		 nlcAttackRise = nlcLightAttackRise;
	ldi R24,50
	sts _nlcAttackRise,R24
	.dbline 3337
; 		 nlcReleaseFall = nlcLightReleaseFall;
	ldi R24,220
	ldi R25,0
	sts _nlcReleaseFall+1,R25
	sts _nlcReleaseFall,R24
	.dbline 3338
; 		 nlcFrequencyShaping = nlcLightFrequencyShaping;
	sts _nlcFrequencyShaping,R2
	.dbline 3339
; 		 nlcCompressorThreshold = nlcLightCompressorThreshold;
	ldi R24,5
	sts _nlcCompressorThreshold,R24
	.dbline 3340
; 		 nlcCompressorRatio = nlcLightCompressorRatio;    
	ldi R24,50
	sts _nlcCompressorRatio,R24
	.dbline 3342
; //	     cprintf("5- nlcCorrectionRatio = %d\n", nlcCorrectionRatio);
; 	  break;
	xjmp L502
L505:
	.dbline 3345
; 
; 	  case 1: //medium
; 	     nlcCorrectionRatio = nlcMediumCorrectionRatio;
	ldi R24,95
	sts _nlcCorrectionRatio,R24
	.dbline 3346
; 		 nlcUpperThreshold = nlcMediumUpperThreshold;
	clr R2
	sts _nlcUpperThreshold,R2
	.dbline 3347
; 		 nlcLowerThreshold = nlcMediumLowerThreshold;
	sts _nlcLowerThreshold,R2
	.dbline 3348
; 		 nlcDeadBand = nlcMediumDeadBand;
	ldi R24,8
	sts _nlcDeadBand,R24
	.dbline 3349
; 		 nlcNoiseFloor = nlcMediumNoiseFloor;
	ldi R24,30
	sts _nlcNoiseFloor,R24
	.dbline 3350
; 		 nlcAttackRise = nlcMediumAttackRise;
	sts _nlcAttackRise,R24
	.dbline 3351
; 		 nlcReleaseFall = nlcMediumReleaseFall;
	ldi R24,120
	ldi R25,0
	sts _nlcReleaseFall+1,R25
	sts _nlcReleaseFall,R24
	.dbline 3352
; 		 nlcFrequencyShaping = nlcMediumFrequencyShaping;
	sts _nlcFrequencyShaping,R2
	.dbline 3353
; 		 nlcCompressorThreshold = nlcMediumCompressorThreshold;
	ldi R24,5
	sts _nlcCompressorThreshold,R24
	.dbline 3354
; 		 nlcCompressorRatio = nlcMediumCompressorRatio;    
	ldi R24,50
	sts _nlcCompressorRatio,R24
	.dbline 3356
; //	     cprintf("6- nlcCorrectionRatio = %d\n", nlcCorrectionRatio);
;       break;
	xjmp L502
L506:
	.dbline 3359
; 
; 	  case 2: //aggressive
; 	     nlcCorrectionRatio = nlcAggressiveCorrectionRatio;
	ldi R24,100
	sts _nlcCorrectionRatio,R24
	.dbline 3360
; 		 nlcUpperThreshold = nlcAggressiveUpperThreshold;
	clr R2
	sts _nlcUpperThreshold,R2
	.dbline 3361
; 		 nlcLowerThreshold = nlcAggressiveLowerThreshold;
	sts _nlcLowerThreshold,R2
	.dbline 3362
; 		 nlcDeadBand = nlcAggressiveDeadBand;
	ldi R24,2
	sts _nlcDeadBand,R24
	.dbline 3363
; 		 nlcNoiseFloor = nlcAggressiveNoiseFloor;
	ldi R24,30
	sts _nlcNoiseFloor,R24
	.dbline 3364
; 		 nlcAttackRise = nlcAggressiveAttackRise;
	ldi R24,15
	sts _nlcAttackRise,R24
	.dbline 3365
; 		 nlcReleaseFall = nlcAggressiveReleaseFall;
	ldi R24,60
	ldi R25,0
	sts _nlcReleaseFall+1,R25
	sts _nlcReleaseFall,R24
	.dbline 3366
; 		 nlcFrequencyShaping = nlcAggressiveFrequencyShaping;
	sts _nlcFrequencyShaping,R2
	.dbline 3367
; 		 nlcCompressorThreshold = nlcAggressiveCompressorThreshold;
	ldi R24,3
	sts _nlcCompressorThreshold,R24
	.dbline 3368
; 		 nlcCompressorRatio = nlcAggressiveCompressorRatio;    
	ldi R24,80
	sts _nlcCompressorRatio,R24
	.dbline 3370
; //	     cprintf("7- nlcCorrectionRatio = %d\n", nlcCorrectionRatio);
;       break;
	xjmp L502
L507:
	.dbline 3372
; 	  case 3: //user
; 	     nlcCorrectionRatio = nlcUserCorrectionRatio;
	lds R2,_nlcUserCorrectionRatio
	sts _nlcCorrectionRatio,R2
	.dbline 3373
; 		 nlcUpperThreshold = nlcUserUpperThreshold;
	lds R2,_nlcUserUpperThreshold
	sts _nlcUpperThreshold,R2
	.dbline 3374
; 		 nlcLowerThreshold = nlcUserLowerThreshold;
	lds R2,_nlcUserLowerThreshold
	sts _nlcLowerThreshold,R2
	.dbline 3375
; 		 nlcDeadBand = nlcUserDeadBand;
	lds R2,_nlcUserDeadBand
	sts _nlcDeadBand,R2
	.dbline 3376
; 		 nlcNoiseFloor = nlcUserNoiseFloor;
	lds R2,_nlcUserNoiseFloor
	sts _nlcNoiseFloor,R2
	.dbline 3377
; 		 nlcAttackRise = nlcUserAttackRise;
	lds R2,_nlcUserAttackRise
	sts _nlcAttackRise,R2
	.dbline 3378
; 		 nlcReleaseFall = nlcUserReleaseFall;
	lds R2,_nlcUserReleaseFall
	lds R3,_nlcUserReleaseFall+1
	sts _nlcReleaseFall+1,R3
	sts _nlcReleaseFall,R2
	.dbline 3379
; 		 nlcFrequencyShaping = nlcUserFrequencyShaping;
	lds R2,_nlcUserFrequencyShaping
	sts _nlcFrequencyShaping,R2
	.dbline 3380
; 		 nlcCompressorThreshold = nlcUserCompressorThreshold;
	lds R2,_nlcUserCompressorThreshold
	sts _nlcCompressorThreshold,R2
	.dbline 3381
; 		 nlcCompressorRatio = nlcUserCompressorRatio;    
	lds R2,_nlcUserCompressorRatio
	sts _nlcCompressorRatio,R2
	.dbline 3383
; //	     cprintf("8- nlcCorrectionRatio = %d\n", nlcCorrectionRatio);
;       break;
L501:
L502:
	.dbline -2
L500:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r preset 16 c
	.dbend
	.dbfunc e updateMuxAudioRouting _updateMuxAudioRouting fV
;            def -> R16
	.even
_updateMuxAudioRouting::
	.dbline -1
	.dbline 3393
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
	brne L509
X174:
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
	ldi R24,30
	sts _muxAes4,R24
	.dbline 3403
;       muxAes4[1] = muxAes41Def;
	ldi R24,31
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
	xjmp L510
L509:
	.dbline 3413
;    else if (def == 0)
	tst R16
	breq X176
	xjmp L519
X176:
X175:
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
L519:
L510:
	.dbline -2
L508:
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
	brne L538
X177:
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
	xjmp L539
L538:
	.dbline 3452
;    else if (def == 0)
	tst R16
	brne L544
X178:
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
L544:
L539:
	.dbline -2
L537:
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
L554:
	.dbline 0 ; func end
	ret
	.dbend
	.area lit(rom, con, rel)
L392:
	.word 0x0,0x0
; }
