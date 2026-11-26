	.module dbparams.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\M62053G\Atmel\test\M6205\application\dbparams.c
	.area lit(rom, con, rel)
_enableValues:
	.word 1
	.word L4
	.word 0
	.word L5
	.dbstruct 0 4 .2
	.dbfield 0 value I
	.dbfield 2 name pkc
	.dbend
	.dbsym s enableValues _enableValues A[8:2]kS[.2]
_enableChoice:
	.word _intChoiceType
	.word 2
	.word _enableValues
	.dbstruct 0 11 sIntConstraintType
	.dbfield 0 type c
	.dbfield 1 isValid pfc
	.dbfield 3 toString pfpc
	.dbfield 5 adjust pfI
	.dbfield 7 encodePart pfc
	.dbfield 9 encode pfc
	.dbend
	.dbstruct 0 6 sIntConstraint
	.dbfield 0 impl pkS[sIntConstraintType]
	.dbfield 2 length I
	.dbfield 4 cdata pkV
	.dbend
	.dbsym s enableChoice _enableChoice kS[sIntConstraint]
_fullNameStringParam:
	.word L6
	.byte 64
	.word 0
	.word 0
	.word 0
	.dbstruct 0 5 sStringConstraintType
	.dbfield 0 type c
	.dbfield 1 isValid pfc
	.dbfield 3 encode pfc
	.dbend
	.dbstruct 0 6 sStringConstraint
	.dbfield 0 impl pkS[sStringConstraintType]
	.dbfield 2 length I
	.dbfield 4 cdata pkV
	.dbend
	.dbstruct 0 9 sStringParam
	.dbfield 0 dval pkc
	.dbfield 2 maxlen c
	.dbfield 3 get pfpc
	.dbfield 5 set pfV
	.dbfield 7 constraint pkS[sStringConstraint]
	.dbend
	.dbsym s fullNameStringParam _fullNameStringParam kS[sStringParam]
_productFullNameParam::
	.word L7
	.word 262
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 1
	.word _stringParamType
	.word _fullNameStringParam
	.dbstruct 0 20 sParamType
	.dbfield 0 writeDesc pfc
	.dbfield 2 readValue pfc
	.dbfield 4 writeValue pfc
	.dbfield 6 readElement pfc
	.dbfield 8 writeElement pfc
	.dbfield 10 adjustValue pfV
	.dbfield 12 setDefault pfV
	.dbfield 14 toString pfpc
	.dbfield 16 getSize pfc
	.dbfield 18 type I
	.dbend
	.dbstruct 0 14 sParam
	.dbfield 0 name pkc
	.dbfield 2 oid i
	.dbfield 4 tag i
	.dbfield 6 access pfc
	.dbfield 8 precision c
	.dbfield 9 widget c
	.dbfield 10 impl pkS[sParamType]
	.dbfield 12 data pkV
	.dbend
	.dbsym e productFullNameParam _productFullNameParam kS[sParam]
_websiteStringParam:
	.word L8
	.byte 64
	.word 0
	.word 0
	.word 0
	.dbsym s websiteStringParam _websiteStringParam kS[sStringParam]
_supportWebsiteParam::
	.word L9
	.word 260
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 1
	.word _stringParamType
	.word _websiteStringParam
	.dbsym e supportWebsiteParam _supportWebsiteParam kS[sParam]
_formatStringParam:
	.word L10
	.byte 16
	.word PL_getSdiFormatName
	.word 0
	.word 0
	.dbsym s formatStringParam _formatStringParam kS[sStringParam]
_sdiFormatParam::
	.word L11
	.word 517
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 1
	.word _stringParamType
	.word _formatStringParam
	.dbsym e sdiFormatParam _sdiFormatParam kS[sParam]
_eAudioStringParam:
	.word L12
	.byte 24
	.word PL_getAudioStatusString
	.word 0
	.word 0
	.dbsym s eAudioStringParam _eAudioStringParam kS[sStringParam]
_eAudioStatusParam::
	.word L13
	.word 527
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 1
	.word _stringParamType
	.word _eAudioStringParam
	.dbsym e eAudioStatusParam _eAudioStatusParam kS[sParam]
_dspAudioStringParam:
	.word L12
	.byte 24
	.word PL_getDspAudioStatus
	.word 0
	.word 0
	.dbsym s dspAudioStringParam _dspAudioStringParam kS[sStringParam]
_dspAudioStatusParam::
	.word L14
	.word 1797
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 1
	.word _stringParamType
	.word _dspAudioStringParam
	.dbsym e dspAudioStatusParam _dspAudioStatusParam kS[sParam]
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\M62053G\Atmel\test\M6205\application\dbparams.c
	.dbfunc s getSdiStandardAlarm _getSdiStandardAlarm fI
	.even
_getSdiStandardAlarm:
	.dbline -1
	.dbline 172
; /*******************************************************************************
;  * FILENAME:
;  *    dbparams.c
;  *
;  * PROJECT:
;  *    M6205
;  *
;  * FILE DESCRIPTION:
;  *    Dashboard status and control parameters for the M6205CE.
;  *
;  * REVISION HISTORY:
;  *    Glenn Greig (26 August 2010)
;  *      Created based on the OGP-SDK-AVR openGear AVR Software Development Kit,
;  *      as licensed by Ross Video Limited.
;  ******************************************************************************/
; 
; #include <stdio.h>
; #include <string.h>
; 
; #include "dboids.h"
; #include "dbparams.h"
; #include "settings.h"
; #include "sigstat.h"
; 
; #include "common/checkarg.h"
; #include "common/clock.h"
; #include "common/product.h"
; #include "common/ogpdef.h"
; 
; #include "params/intarray.h"
; #include "params/intparam.h"
; #include "params/intrange.h"
; #include "params/intrangestep.h"
; #include "params/intchoice.h"
; #include "params/stringparam.h"
; #include "params/stringchoice.h"
; #include "params/paramdef.h"
; #include "params/alarmtable.h"
; 
; #include "framework/parman.h"
; #include "framework/parcomm.h"
; #include "framework/stdparam.h"
; 
; //===========================================================================//
; // Enable/disable choice used by several params
; static const NamedChoice enableValues[] =
; {
;    {   1, "Enabled" },
;    {   0, "Disabled" },
; };
; 
; static IntConstraint enableChoice = MAKE_INT_CHOICE(enableValues);
; 
; //===========================================================================//
; // product full name
; static StringParam fullNameStringParam =
; {
;    "MD-SDI Embedded Audio Processor w/ Dolby Decoding",  // default value
;    64,                   // maximum length
;    NULL,                 // get function
;    NULL,                 // set function
;    NULL                  // constraint
; };
; 
; Param productFullNameParam =
; {
;    "Name",               // name
;    OID_FULLCARDNAME,     // oid
;    EETAG_NONE,           // read only
;    ACCESS_READONLY,      // access
;    PRECISION_NONE,       // precision
;    WIDGET_TEXT_DISPLAY,  // widget
;    &stringParamType,     // type
;    &fullNameStringParam  // type-specific content
; };
; 
; //===========================================================================//
; // support web site
; static StringParam websiteStringParam =
; {
;    "www.ward-beck.com",  // default value
;    64,                   // maximum length
;    NULL,                 // get function
;    NULL,                 // set function
;    NULL                  // constraint
; };
; 
; Param supportWebsiteParam =
; {
;    "Website",            // name
;    OID_WEBITE_URL,       // oid
;    EETAG_NONE,           // read only
;    ACCESS_READONLY,      // access
;    PRECISION_NONE,       // precision
;    WIDGET_TEXT_DISPLAY,  // widget
;    &stringParamType,     // type
;    &websiteStringParam   // type-specific content
; };
; 
; //===========================================================================//
; // SDI Format Name
; static StringParam formatStringParam =
; {
;    "Unlocked",           // default value
;    16,                   // maximum length
;    getSdiFormatName,     // get function
;    NULL,                 // set function
;    NULL                  // constraint
; };
; 
; Param sdiFormatParam =
; {
;    "SDI Format",         // name
;    OID_SDI_FORMAT,       // oid
;    EETAG_NONE,           // read only
;    ACCESS_READONLY,      // access
;    PRECISION_NONE,       // precision
;    WIDGET_TEXT_DISPLAY,  // widget
;    &stringParamType,     // type
;    &formatStringParam    // type-specific content
; };
; 
; //===========================================================================//
; // Embedded audio status
; static StringParam eAudioStringParam =
; {
;    "----  ----  ----  ----",  // default value
;    24,                   // maximum length
;    getAudioStatusString, // get function
;    NULL,                 // set function
;    NULL                  // constraint
; };
; 
; Param eAudioStatusParam =
; {
;    "Embedded Audio",     // name
;    OID_EAUDIO_STATUS,    // oid
;    EETAG_NONE,           // read only
;    ACCESS_READONLY,      // access
;    PRECISION_NONE,       // precision
;    WIDGET_TEXT_DISPLAY,  // widget
;    &stringParamType,     // type
;    &eAudioStringParam  // type-specific content
; };
; 
; //===========================================================================//
; // Audio Status from DSP - DEBUG
; static StringParam dspAudioStringParam =
; {
;    "----  ----  ----  ----",  // default value
;    24,                   // maximum length
;    getDspAudioStatus,    // get function
;    NULL,                 // set function
;    NULL                  // constraint
; };
; 
; Param dspAudioStatusParam =
; {
;    "DSP Audio",          // name
;    OID_DSP_AUDIO,        // oid
;    EETAG_NONE,           // read only
;    ACCESS_READONLY,      // access
;    PRECISION_NONE,       // precision
;    WIDGET_TEXT_DISPLAY,  // widget
;    &stringParamType,     // type
;    &dspAudioStringParam  // type-specific content
; };
; 
; //===========================================================================//
; // SDI input status - Green if locked, otherwise red
; static int getSdiStandardAlarm(void)
; {
	.dbline 173
;    return 1 << getSdiStandard();
	xcall _getSdiStandard
	movw R2,R16
	ldi R16,1
	ldi R17,0
	movw R18,R2
	xcall lsl16
	.dbline -2
L15:
	.dbline 0 ; func end
	ret
	.dbend
	.area lit(rom, con, rel)
_stdAlarms::
	.byte 0
	.byte 2
	.word L10
	.byte 1
	.byte 0
	.word L16
	.byte 2
	.byte 0
	.word L17
	.byte 3
	.byte 0
	.word L18
	.byte 4
	.byte 0
	.word L19
	.dbstruct 0 4 .3
	.dbfield 0 shift c
	.dbfield 1 severity c
	.dbfield 2 name pkc
	.dbend
	.dbsym e stdAlarms _stdAlarms A[20:5]kS[.3]
_stdAlarmTable:
	.word _alarmTableType
	.word 5
	.word _stdAlarms
	.dbsym s stdAlarmTable _stdAlarmTable kS[sIntConstraint]
_sdiStandardIntParam::
	.word 0
	.word PL_getSdiStandardAlarm
	.word 0
	.word _stdAlarmTable
	.dbstruct 0 8 sIntParam
	.dbfield 0 dval I
	.dbfield 2 get pfI
	.dbfield 4 set pfV
	.dbfield 6 constraint pkS[sIntConstraint]
	.dbend
	.dbsym e sdiStandardIntParam _sdiStandardIntParam kS[sIntParam]
_sdiStandardParam::
	.word L20
	.word 516
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 9
	.word _intParamType
	.word _sdiStandardIntParam
	.dbsym e sdiStandardParam _sdiStandardParam kS[sParam]
_dolbyAlarms::
	.byte 0
	.byte 2
	.word L21
	.byte 1
	.byte 0
	.word L22
	.byte 2
	.byte 0
	.word L23
	.byte 3
	.byte 0
	.word L24
	.byte 4
	.byte 0
	.word L25
	.byte 5
	.byte 0
	.word L26
	.dbsym e dolbyAlarms _dolbyAlarms A[24:6]kS[.3]
_dolbyAlarmTable:
	.word _alarmTableType
	.word 6
	.word _dolbyAlarms
	.dbsym s dolbyAlarmTable _dolbyAlarmTable kS[sIntConstraint]
_dolbyStatusIntParam::
	.word 1
	.word PL_getDolbyStatus
	.word 0
	.word _dolbyAlarmTable
	.dbsym e dolbyStatusIntParam _dolbyStatusIntParam kS[sIntParam]
_dolbyStatusParam::
	.word L27
	.word 1796
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 0
	.word _intParamType
	.word _dolbyStatusIntParam
	.dbsym e dolbyStatusParam _dolbyStatusParam kS[sParam]
_sdoLevelValues:
	.word 0
	.word L28
	.word 1
	.word L29
	.word 2
	.word L30
	.dbsym s sdoLevelValues _sdoLevelValues A[12:3]kS[.2]
_sdoLevelChoice:
	.word _intChoiceType
	.word 3
	.word _sdoLevelValues
	.dbsym s sdoLevelChoice _sdoLevelChoice kS[sIntConstraint]
_sdoLevelIntParam:
	.word 0
	.word PL_getSdoLevelSetting
	.word PL_setSdoLevelSetting
	.word _sdoLevelChoice
	.dbsym s sdoLevelIntParam _sdoLevelIntParam kS[sIntParam]
_sdoLevelParam::
	.word L31
	.word 2307
	.word 2307
	.word PL_parAccessReadWrite
	.byte 0
	.byte 9
	.word _intParamType
	.word _sdoLevelIntParam
	.dbsym e sdoLevelParam _sdoLevelParam kS[sParam]
_audioGroupValues:
	.word 0
	.word L32
	.word 1
	.word L33
	.word 2
	.word L34
	.word 3
	.word L35
	.dbsym s audioGroupValues _audioGroupValues A[16:4]kS[.2]
_audioGroupChoice:
	.word _intChoiceType
	.word 4
	.word _audioGroupValues
	.dbsym s audioGroupChoice _audioGroupChoice kS[sIntConstraint]
_audioGroupIntParam:
	.word 0
	.word PL_getAudioGroups
	.word PL_setAudioGroups
	.word _audioGroupChoice
	.dbsym s audioGroupIntParam _audioGroupIntParam kS[sIntParam]
_audioGroupParam::
	.word L36
	.word 2305
	.word 2305
	.word PL_parAccessReadWrite
	.byte 0
	.byte 9
	.word _intParamType
	.word _audioGroupIntParam
	.dbsym e audioGroupParam _audioGroupParam kS[sParam]
_dolbyValues:
	.word 0
	.word L37
	.word 1
	.word L38
	.word 2
	.word L39
	.word 3
	.word L40
	.dbsym s dolbyValues _dolbyValues A[16:4]kS[.2]
_dolbyChoice:
	.word _intChoiceType
	.word 4
	.word _dolbyValues
	.dbsym s dolbyChoice _dolbyChoice kS[sIntConstraint]
_dolbySelectIntParam:
	.word 0
	.word PL_getDolbySelector
	.word PL_setDolbySelector
	.word _dolbyChoice
	.dbsym s dolbySelectIntParam _dolbySelectIntParam kS[sIntParam]
_dolbySelectParam::
	.word L41
	.word 2306
	.word 2306
	.word PL_parAccessReadWrite
	.byte 0
	.byte 9
	.word _intParamType
	.word _dolbySelectIntParam
	.dbsym e dolbySelectParam _dolbySelectParam kS[sParam]
_dialnormIntParam:
	.word 0
	.word PL_getDialnormSetting
	.word PL_setDialnormSetting
	.word _enableChoice
	.dbsym s dialnormIntParam _dialnormIntParam kS[sIntParam]
_dialnormParam::
	.word L42
	.word 1795
	.word 1795
	.word PL_parAccessReadWrite
	.byte 0
	.byte 9
	.word _intParamType
	.word _dialnormIntParam
	.dbsym e dialnormParam _dialnormParam kS[sParam]
_pcmDelayIntParam:
	.word 0
	.word PL_getPcmDelaySetting
	.word PL_setPcmDelaySetting
	.word _enableChoice
	.dbsym s pcmDelayIntParam _pcmDelayIntParam kS[sIntParam]
_pcmDelayParam::
	.word L42
	.word 1802
	.word 1802
	.word PL_parAccessReadWrite
	.byte 0
	.byte 9
	.word _intParamType
	.word _pcmDelayIntParam
	.dbsym e pcmDelayParam _pcmDelayParam kS[sParam]
_audioSourceValues:
	.word 0
	.word L43
	.word 1
	.word L20
	.dbsym s audioSourceValues _audioSourceValues A[8:2]kS[.2]
_audioSourceChoice:
	.word _intChoiceType
	.word 2
	.word _audioSourceValues
	.dbsym s audioSourceChoice _audioSourceChoice kS[sIntConstraint]
_groupValues:
	.word 0
	.word L44
	.word 1
	.word L45
	.word 2
	.word L46
	.word 3
	.word L47
	.dbsym s groupValues _groupValues A[16:4]kS[.2]
_groupChoice:
	.word _intChoiceType
	.word 4
	.word _groupValues
	.dbsym s groupChoice _groupChoice kS[sIntConstraint]
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053G\Atmel\test\M6205\application\dbparams.c
_groupName:
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053G\Atmel\test\M6205\application\dbparams.c
	.blkb 2
	.area idata
	.byte 2,3
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053G\Atmel\test\M6205\application\dbparams.c
	.dbsym s groupName _groupName A[4:4]c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\M62053G\Atmel\test\M6205\application\dbparams.c
	.dbfunc s getGroupName _getGroupName fI
;             ix -> R16,R17
	.even
_getGroupName:
	.dbline -1
	.dbline 405
; }
; 
; const NamedAlarm stdAlarms[] =
; {
;    {  LOCK_NONE, ALARM_RED,    "Unlocked" },
;    {  LOCK_SD,   ALARM_GREEN,  "Locked (SD)" },
;    {  LOCK_HD,   ALARM_GREEN,  "Locked (HD)" },
;    {  LOCK_3GA,  ALARM_GREEN,  "Locked (3G A)" },
;    {  LOCK_3GB,  ALARM_GREEN,  "Locked (3G B)" },
; };
; 
; static IntConstraint stdAlarmTable = MAKE_ALARM_TABLE(stdAlarms);
; 
; IntParam sdiStandardIntParam =
; {
;    0,                   // default value
;    getSdiStandardAlarm, // get function
;    NULL,                // set function
;    &stdAlarmTable       // constraint
; };
; 
; Param sdiStandardParam = 
; {
;    "SDI",                // name
;    OID_SDI_STANDARD,     // oid
;    EETAG_NONE,           // tag
;    ACCESS_READONLY,      // access
;    PRECISION_NONE,       // precision
;    WIDGET_RADIO_HORIZONTAL,         // widget
;    &intParamType,        // type
;    &sdiStandardIntParam  // type-specific content
; };
; 
; //===========================================================================//
; // Dolby status
; const NamedAlarm dolbyAlarms[] =
; {
;    { 0, ALARM_RED,   "Error" },
;    { 1, ALARM_GREEN, "PCM" },
;    { 2, ALARM_GREEN, "Dolby-AC3" },
;    { 3, ALARM_GREEN, "Dolby-E" },
;    { 4, ALARM_GREEN, "Compressed" },
;    { 5, ALARM_GREEN, "OK" },
; };
;  
; static IntConstraint dolbyAlarmTable = MAKE_ALARM_TABLE(dolbyAlarms);
; 
; IntParam dolbyStatusIntParam =
; {
;    0x01,                // default value
;    getDolbyStatus,      // get function
;    NULL,                // set function
;    &dolbyAlarmTable     // constraint
; };
; 
; Param dolbyStatusParam = 
; {
;    "Dolby Decoding",    // name
;    OID_DOLBY_STATUS,    // oid
;    EETAG_NONE,          // tag
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_NONE,         // widget
;    &intParamType,       // type
;    &dolbyStatusIntParam // type-specific content
; };
; 
; //===========================================================================//
; // Audio group selection
; static const NamedChoice sdoLevelValues[] =
; {
;    {  SDO_3G_A,  "Level A" },
;    {  SDO_3G_B,  "Level B" },
;    {  SDO_3G_IN, "Follow input" },
; };
; 
; static IntConstraint sdoLevelChoice = MAKE_INT_CHOICE(sdoLevelValues);
; 
; static IntParam sdoLevelIntParam =
; {
;    SDO_3G_A,            // default value
;    getSdoLevelSetting,  // get function
;    setSdoLevelSetting,  // set function
;    &sdoLevelChoice      // constraint
; };
; 
; Param sdoLevelParam =
; {
;    "3G Output",             // name
;    OID_SDO_3GLEVEL,         // oid
;    OID_SDO_3GLEVEL,         // EE tag 
;    ACCESS_READWRITE,        // access
;    PRECISION_NONE,          // precision
;    WIDGET_RADIO_HORIZONTAL, // widget
;    &intParamType,           // type
;    &sdoLevelIntParam        // type-specific content
; };
; 
; //===========================================================================//
; // Audio group selection
; static const NamedChoice audioGroupValues[] =
; {
;    {   0, "1" },
;    {   1, "2" },
;    {   2, "3" },
;    {   3, "4" },
; };
; 
; static IntConstraint audioGroupChoice = MAKE_INT_CHOICE(audioGroupValues);
; 
; static IntParam audioGroupIntParam =
; {
;    0,                   // default value
;    getAudioGroups,      // get function
;    setAudioGroups,      // set function
;    &audioGroupChoice    // constraint
; };
; 
; Param audioGroupParam =
; {
;    "Audio Groups Enabled",  // name
;    OID_AUDIO_GROUPS,        // oid
;    OID_AUDIO_GROUPS,        // EE tag 
;    ACCESS_READWRITE,        // access
;    PRECISION_NONE,          // precision
;    WIDGET_RADIO_HORIZONTAL, // widget
;    &intParamType,           // type
;    &audioGroupIntParam      // type-specific content
; };
; 
; //===========================================================================//
; // Dolby decoder selection
; static const NamedChoice dolbyValues[] =
; {
;    {   0, "AES 1" },
;    {   1, "AES 2" },
;    {   2, "AES 3" },
;    {   3, "AES 4" },
; };
; 
; static IntConstraint dolbyChoice = MAKE_INT_CHOICE(dolbyValues);
; 
; static IntParam dolbySelectIntParam =
; {
;    0,                   // default value
;    getDolbySelector,    // get function
;    setDolbySelector,    // set function
;    &dolbyChoice    // constraint
; };
; 
; Param dolbySelectParam =
; {
;    "Dolby Decoder Selector", // name
;    OID_DOLBY_AUDIO_SOURCE,   // oid
;    OID_DOLBY_AUDIO_SOURCE,   // EE tag 
;    ACCESS_READWRITE,         // access
;    PRECISION_NONE,           // precision
;    WIDGET_RADIO_HORIZONTAL,  // widget
;    &intParamType,            // type
;    &dolbySelectIntParam      // type-specific content
; };
; 
; //===========================================================================//
; // Dialnorm selection
; static IntParam dialnormIntParam =
; {
;    0,                   // default value
;    getDialnormSetting,  // get function
;    setDialnormSetting,  // set function
;    &enableChoice        // constraint
; };
; 
; Param dialnormParam =
; {
;    "Dialnorm",              // name
;    OID_DIALNORM_SELECT,     // oid
;    OID_DIALNORM_SELECT,     // EE tag 
;    ACCESS_READWRITE,        // access
;    PRECISION_NONE,          // precision
;    WIDGET_RADIO_HORIZONTAL, // widget
;    &intParamType,           // type
;    &dialnormIntParam        // type-specific content
; };
; 
; //===========================================================================//
; // PCM Delay selection - unused??
; static IntParam pcmDelayIntParam =
; {
;    0,                   // default value
;    getPcmDelaySetting,  // get function
;    setPcmDelaySetting,  // set function
;    &enableChoice        // constraint
; };
; 
; Param pcmDelayParam =
; {
;    "Dialnorm",              // name
;    OID_PCM_SELECTOR,        // oid
;    OID_PCM_SELECTOR,        // EE tag 
;    ACCESS_READWRITE,        // access
;    PRECISION_NONE,          // precision
;    WIDGET_RADIO_HORIZONTAL, // widget
;    &intParamType,           // type
;    &pcmDelayIntParam        // type-specific content
; };
; 
; //===========================================================================//
; // Selection of audio source for outputs
; static const NamedChoice audioSourceValues[] =
; {
;    {   0, "Dolby" },
;    {   1, "SDI" },
; };
; 
; static IntConstraint audioSourceChoice = MAKE_INT_CHOICE(audioSourceValues);
; 
; //===========================================================================//
; // Array headers providing element names
; static const NamedChoice groupValues[] =
; {
;    {  0, "Group 1" },
;    {  1, "Group 2" },
;    {  2, "Group 3" },
;    {  3, "Group 4" },
; };
; 
; static IntConstraint groupChoice = MAKE_INT_CHOICE(groupValues);
; 
; //===========================================================================//
; // array of group names
; static uint8 groupName[4] = { 0, 1, 2, 3 };
; static int getGroupName(int ix) { return groupName[ix]; }
	.dbline 405
	ldi R24,<_groupName
	ldi R25,>_groupName
	movw R30,R16
	add R30,R24
	adc R31,R25
	ldd R16,z+0
	clr R17
	.dbline -2
L48:
	.dbline 0 ; func end
	ret
	.dbsym r ix 16 I
	.dbend
	.area lit(rom, con, rel)
_groupNameIntArray::
	.word 0
	.byte 4
	.word 0
	.word PL_getGroupName
	.word 0
	.word _groupChoice
	.dbstruct 0 11 sIntArray
	.dbfield 0 dval I
	.dbfield 2 length c
	.dbfield 3 getIndex pfI
	.dbfield 5 get pfI
	.dbfield 7 set pfV
	.dbfield 9 constraint pkS[sIntConstraint]
	.dbend
	.dbsym e groupNameIntArray _groupNameIntArray kS[sIntArray]
_groupHeaderParam::
	.word L49
	.word 1932
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 15
	.word _intArrayType
	.word _groupNameIntArray
	.dbsym e groupHeaderParam _groupHeaderParam kS[sParam]
_sdoAudioSourceIntArray::
	.word 0
	.byte 4
	.word 0
	.word PL_getSdoAudioSource
	.word PL_setSdoAudioSource
	.word _audioSourceChoice
	.dbsym e sdoAudioSourceIntArray _sdoAudioSourceIntArray kS[sIntArray]
_sdoAudioSourceParam::
	.word L50
	.word 1804
	.word 1804
	.word PL_parAccessReadWrite
	.byte 0
	.byte 9
	.word _intArrayType
	.word _sdoAudioSourceIntArray
	.dbsym e sdoAudioSourceParam _sdoAudioSourceParam kS[sParam]
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053G\Atmel\test\M6205\application\dbparams.c
_aesName:
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053G\Atmel\test\M6205\application\dbparams.c
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053G\Atmel\test\M6205\application\dbparams.c
	.dbsym s aesName _aesName A[4:4]c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\M62053G\Atmel\test\M6205\application\dbparams.c
	.dbfunc s getAesName _getAesName fI
;             ix -> R16,R17
	.even
_getAesName:
	.dbline -1
	.dbline 456
; 
; IntArray groupNameIntArray =
; {
;    0,                   // default value
;    4,                   // number of elements
;    NULL,                // get current index
;    getGroupName,        // get function
;    NULL,                // set function
;    &groupChoice         // constraint
; };
; 
; Param groupHeaderParam =
; {
;    "SDO Group",          // name 
;    OID_SDO_AUDIO_HEADER, // oid
;    EETAG_NONE,           // tag
;    ACCESS_READONLY,      // access
;    PRECISION_NONE,       // precision
;    WIDGET_ARRAY_HEADER_VERTICAL, // widget
;    &intArrayType,        // type
;    &groupNameIntArray    // type-specific content
; };
; 
; //===========================================================================//
; // Selection of audio source for SDI outputs
; IntArray sdoAudioSourceIntArray =
; {
;    0,                     // default value
;    4,                     // number of elements
;    NULL,                  // get current index
;    getSdoAudioSource,     // get function
;    setSdoAudioSource,     // set function
;    &audioSourceChoice     // constraint
; };
; 
; Param sdoAudioSourceParam =
; {
;    "SDO Audio Source",      // name
;    OID_SDO_AUDIO_SOURCE,    // oid
;    OID_SDO_AUDIO_SOURCE,    // EE tag 
;    ACCESS_READWRITE,        // access
;    PRECISION_NONE,          // precision
;    WIDGET_RADIO_HORIZONTAL, // widget
;    &intArrayType,           // type
;    &sdoAudioSourceIntArray  // type-specific content
; };
; 
; //===========================================================================//
; // array of AES output names
; static uint8 aesName[4] = { 0, 1 };
; static int getAesName(int ix) { return aesName[ix]; }
	.dbline 456
	ldi R24,<_aesName
	ldi R25,>_aesName
	movw R30,R16
	add R30,R24
	adc R31,R25
	ldd R16,z+0
	clr R17
	.dbline -2
L51:
	.dbline 0 ; func end
	ret
	.dbsym r ix 16 I
	.dbend
	.area lit(rom, con, rel)
_aesNameIntArray::
	.word 0
	.byte 2
	.word 0
	.word PL_getAesName
	.word 0
	.word _groupChoice
	.dbsym e aesNameIntArray _aesNameIntArray kS[sIntArray]
_aesHeaderParam::
	.word L52
	.word 1931
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 15
	.word _intArrayType
	.word _aesNameIntArray
	.dbsym e aesHeaderParam _aesHeaderParam kS[sParam]
_aesAudioSourceIntArray::
	.word 0
	.byte 2
	.word 0
	.word PL_getAesAudioSource
	.word PL_setAesAudioSource
	.word _audioSourceChoice
	.dbsym e aesAudioSourceIntArray _aesAudioSourceIntArray kS[sIntArray]
_aesAudioSourceParam::
	.word L53
	.word 1803
	.word 1803
	.word PL_parAccessReadWrite
	.byte 0
	.byte 9
	.word _intArrayType
	.word _aesAudioSourceIntArray
	.dbsym e aesAudioSourceParam _aesAudioSourceParam kS[sParam]
_runValues:
	.word 0
	.word L54
	.word 2
	.word L55
	.dbsym s runValues _runValues A[8:2]kS[.2]
_runChoice:
	.word _intChoiceType
	.word 2
	.word _runValues
	.dbsym s runChoice _runChoice kS[sIntConstraint]
_runStateIntParam:
	.word 0
	.word PL_getRunStatus
	.word 0
	.word _runChoice
	.dbsym s runStateIntParam _runStateIntParam kS[sIntParam]
_runStateParam::
	.word L56
	.word 2049
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 0
	.word _intParamType
	.word _runStateIntParam
	.dbsym e runStateParam _runStateParam kS[sParam]
_sdoValues:
	.word 11
	.word L57
	.word 13
	.word L58
	.word 21
	.word L59
	.word 20
	.word L60
	.word 10
	.word L61
	.word 12
	.word L60
	.word 16
	.word L62
	.word 17
	.word L63
	.word 0
	.word L64
	.word 2
	.word L65
	.word 4
	.word L66
	.word 6
	.word L67
	.word 8
	.word L68
	.word 22
	.word L69
	.word 23
	.word L69
	.word 24
	.word L70
	.word 25
	.word L69
	.word 26
	.word L70
	.word 27
	.word L69
	.word 29
	.word L71
	.word 30
	.word L72
	.word 31
	.word L73
	.dbsym s sdoValues _sdoValues A[88:22]kS[.2]
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\M62053G\Atmel\test\M6205\application\dbparams.c
	.dbfunc s getSdoFormatName _getSdoFormatName fpc
;        lockstr -> R12,R13
;         locked -> R22
;         format -> R20,R21
;             ix -> R22
;         buffer -> R10,R11
	.even
_getSdoFormatName:
	xcall push_xgsetF03C
	movw R10,R16
	sbiw R28,6
	.dbline -1
	.dbline 563
; 
; IntArray aesNameIntArray =
; {
;    0,                   // default value
;    2,                   // number of elements
;    NULL,                // get current index
;    getAesName,          // get function
;    NULL,                // set function
;    &groupChoice         // constraint
; };
; 
; Param aesHeaderParam =
; {
;    "AES Group",          // name 
;    OID_AES_AUDIO_HEADER, // oid
;    EETAG_NONE,           // tag
;    ACCESS_READONLY,      // access
;    PRECISION_NONE,       // precision
;    WIDGET_ARRAY_HEADER_VERTICAL, // widget
;    &intArrayType,        // type
;    &aesNameIntArray      // type-specific content
; };
; 
; //===========================================================================//
; // Selection of audio source for AES outputs
; IntArray aesAudioSourceIntArray =
; {
;    0,                   // default value
;    2,                   // number of elements
;    NULL,                // get current index
;    getAesAudioSource,   // get function
;    setAesAudioSource,   // set function
;    &audioSourceChoice   // constraint
; };
; 
; Param aesAudioSourceParam =
; {
;    "AES Audio Source",      // name
;    OID_AES_AUDIO_SOURCE,    // oid
;    OID_AES_AUDIO_SOURCE,    // EE tag 
;    ACCESS_READWRITE,        // access
;    PRECISION_NONE,          // precision
;    WIDGET_RADIO_HORIZONTAL, // widget
;    &intArrayType,           // type
;    &aesAudioSourceIntArray  // type-specific content
; };
; 
; //===========================================================================//
; // DEBUG:  run state
; static const NamedChoice runValues[] =
; {
;    {   0, "Paused"  },
;    {   2, "Running" },
; };
; 
; static IntConstraint runChoice = MAKE_INT_CHOICE(runValues);
; static IntParam runStateIntParam =
; {
;    0,                   // default value
;    getRunStatus,        // get function
;    NULL,                // set function
;    &runChoice           // constraint
; };
; 
; Param runStateParam =
; {
;    "M6205 app",             // name
;    OID_RUN_STATUS,          // oid
;    EETAG_NONE,              // EE tag 
;    ACCESS_READONLY,         // access
;    PRECISION_NONE,          // precision
;    WIDGET_DEFAULT,          // widget
;    &intParamType,           // type
;    &runStateIntParam        // type-specific content
; };
; 
; //===========================================================================//
; // DEBUG: SDO format
; static const NamedChoice sdoValues[] =
; {
;    {   0x0B, "1080p60 or 1080p30" },
;    {   0x0D, "1080p50 or 1080p25" },
;    {   0x15, "1035i60" },
;    {   0x14, "1080i50" },
;    {   0x0A, "1080i60" },
;    {   0x0C, "1080i50" },
;    {   0x10, "1080p24" },
;    {   0x11, "1080p24psF" },
;    {   0x00, "720p60" },
;    {   0x02, "720p30" },
;    {   0x04, "720p50" },
;    {   0x06, "720p25" },
;    {   0x08, "720p24" },
;    {   0x16, "SD 525" },
;    {   0x17, "SD 525" },
;    {   0x18, "SD 625" },
;    {   0x19, "SD 525" },
;    {   0x1A, "SD 625" },
;    {   0x1B, "SD 525" },
;    {   0x1D, "Unknown HD" },
;    {   0x1E, "Unknown SD" },
;    {   0x1F, "Unknown 3G" },
; };
; #define SDO_COUNT (sizeof(sdoValues)/sizeof(NamedChoice))
; 
; static char* getSdoFormatName(char* buffer)
; {
	.dbline 564
;    uint16 format = getSdoFormat();
	xcall _getSdoFormat
	movw R20,R16
	.dbline 565
;    uint8 locked = format & 0x07;
	mov R22,R20
	andi R22,7
	andi R23,0
	.dbline 566
;    const char* lockstr = (locked == 0x07 ? "locked" : "unlocked"); 
	cpi R22,7
	brne L77
X0:
	ldi R22,<L75
	ldi R23,>L75
	xjmp L78
L77:
	ldi R22,<L76
	ldi R23,>L76
L78:
	movw R12,R22
	.dbline 569
;    uint8 ix;
; 
;    format = (format >> 5) & 0x1F;
	ldi R18,5
	ldi R19,0
	movw R16,R20
	xcall lsr16
	movw R20,R16
	andi R20,31
	andi R21,0
	.dbline 571
;    
;    for (ix = 0; ix < SDO_COUNT; ix++)
	clr R22
	xjmp L82
L79:
	.dbline 572
;    {
	.dbline 573
;       if (format == sdoValues[ix].value)
	ldi R24,<_sdoValues
	ldi R25,>_sdoValues
	mov R30,R22
	clr R31
	lsl R30
	rol R31
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	elpm R2,Z+
	elpm R3,Z
	cp R20,R2
	cpc R21,R3
	brne L83
X1:
	.dbline 574
;          break;
	xjmp L81
L83:
	.dbline 575
;    }
L80:
	.dbline 571
	inc R22
L82:
	.dbline 571
	cpi R22,22
	brlo L79
X2:
L81:
	.dbline 577
; 
;    if (ix < SDO_COUNT)
	cpi R22,22
	brsh L85
X3:
	.dbline 578
;    {
	.dbline 579
;       csprintf(buffer, "%S (%02x) - %S", sdoValues[ix].name, format, lockstr);
	std y+5,R13
	std y+4,R12
	std y+3,R21
	std y+2,R20
	ldi R24,<_sdoValues+2
	ldi R25,>_sdoValues+2
	mov R30,R22
	clr R31
	lsl R30
	rol R31
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	elpm R2,Z+
	elpm R3,Z
	std y+1,R3
	std y+0,R2
	ldi R18,<L87
	ldi R19,>L87
	movw R16,R10
	xcall _csprintf
	.dbline 580
;    }
	xjmp L86
L85:
	.dbline 582
;    else
;    {
	.dbline 583
;       csprintf(buffer, "Unknown format %02x (%S)", format, lockstr);
	std y+3,R13
	std y+2,R12
	std y+1,R21
	std y+0,R20
	ldi R18,<L89
	ldi R19,>L89
	movw R16,R10
	xcall _csprintf
	.dbline 584
;    }
L86:
	.dbline 585
;    return buffer;
	movw R16,R10
	.dbline -2
L74:
	.dbline 0 ; func end
	adiw R28,6
	xjmp pop_xgsetF03C
	.dbsym r lockstr 12 pkc
	.dbsym r locked 22 c
	.dbsym r format 20 i
	.dbsym r ix 22 c
	.dbsym r buffer 10 pc
	.dbend
	.area lit(rom, con, rel)
_sdoFormatStringParam:
	.word L10
	.byte 64
	.word PL_getSdoFormatName
	.word 0
	.word 0
	.dbsym s sdoFormatStringParam _sdoFormatStringParam kS[sStringParam]
_sdoFormatParam::
	.word L90
	.word 2050
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 1
	.word _stringParamType
	.word _sdoFormatStringParam
	.dbsym e sdoFormatParam _sdoFormatParam kS[sParam]
_dbParams::
	.word _productParam
	.word _productFullNameParam
	.word _supplierParam
	.word _softwareParam
	.word _supportWebsiteParam
	.word _sdiStandardParam
	.word _sdiFormatParam
	.word _sdoFormatParam
	.word _eAudioStatusParam
	.word _dspAudioStatusParam
	.word _dolbyStatusParam
	.word _runStateParam
	.word _headroomParam
	.word _ramParam
	.word _audioGroupParam
	.word _dialnormParam
	.word _sdoLevelParam
	.word _dolbySelectParam
	.word _groupHeaderParam
	.word _sdoAudioSourceParam
	.word _aesHeaderParam
	.word _aesAudioSourceParam
	.dbsym e dbParams _dbParams A[44:22]kpkS[sParam]
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\M62053G\Atmel\test\M6205\application\dbparams.c
	.dbfunc e initParams _initParams fV
	.even
_initParams::
	.dbline -1
	.dbline 654
; }
; 
; static StringParam sdoFormatStringParam =
; {
;    "Unlocked",           // default value
;    64,                   // maximum length
;    getSdoFormatName,     // get function
;    NULL,                 // set function
;    NULL                  // constraint
; };
; 
; Param sdoFormatParam =
; {
;    "SDO Format",         // name
;    OID_SDO_FORMAT,       // oid
;    EETAG_NONE,           // read only
;    ACCESS_READONLY,      // access
;    PRECISION_NONE,       // precision
;    WIDGET_TEXT_DISPLAY,  // widget
;    &stringParamType,     // type
;    &sdoFormatStringParam // type-specific content
; };
; 
; /*******************************************************************************
;  * All parameters are defined above.
;  * The following section defines the list of params to be sent to DashBoard.
;  ******************************************************************************/
; 
; Param * const dbParams[] =
; {
;    // product menu
;    &productParam,
;    &productFullNameParam,
;    &supplierParam,
;    &softwareParam,
;    &supportWebsiteParam,
; 
;    // status menu
;    &sdiStandardParam,
;    &sdiFormatParam,
;    &sdoFormatParam,
;    &eAudioStatusParam,
;    &dspAudioStatusParam,
;    &dolbyStatusParam,
; 
;    &runStateParam,
;    &headroomParam,
;    &ramParam,
; 
;    // settings menu
;    &audioGroupParam,
;    &dialnormParam,
;    &sdoLevelParam,
;    
;    // routing menu
;    &dolbySelectParam,
;    &groupHeaderParam,
;    &sdoAudioSourceParam,
;    &aesHeaderParam,
;    &aesAudioSourceParam
; };
; 
; #define numParams (sizeof(dbParams) / sizeof(Param*))
; 
; /**
;  *  initialize all the params on boot
;  */
; void initParams(void)
; {
	.dbline 655
;    initParamManager(dbParams, numParams);
	ldi R18,22
	ldi R19,0
	ldi R16,<_dbParams
	ldi R17,>_dbParams
	xcall _initParamManager
	.dbline 656
;    addParamListener(reportToCan);
	ldi R16,<PL_reportToCan
	ldi R17,>PL_reportToCan
	xcall _addParamListener
	.dbline -2
L91:
	.dbline 0 ; func end
	ret
	.dbend
	.area lit(rom, con, rel)
L90:
	.byte 'S,'D,'O,32,'F,'o,'r,'m,'a,'t,0
L89:
	.byte 'U,'n,'k,'n,'o,'w,'n,32,'f,'o,'r,'m,'a,'t,32,37
	.byte 48,50,'x,32,40,37,'S,41,0
L87:
	.byte 37,'S,32,40,37,48,50,'x,41,32,45,32,37,'S,0
L76:
	.byte 'u,'n,'l,'o,'c,'k,'e,'d,0
L75:
	.byte 'l,'o,'c,'k,'e,'d,0
L73:
	.byte 'U,'n,'k,'n,'o,'w,'n,32,51,'G,0
L72:
	.byte 'U,'n,'k,'n,'o,'w,'n,32,'S,'D,0
L71:
	.byte 'U,'n,'k,'n,'o,'w,'n,32,'H,'D,0
L70:
	.byte 'S,'D,32,54,50,53,0
L69:
	.byte 'S,'D,32,53,50,53,0
L68:
	.byte 55,50,48,'p,50,52,0
L67:
	.byte 55,50,48,'p,50,53,0
L66:
	.byte 55,50,48,'p,53,48,0
L65:
	.byte 55,50,48,'p,51,48,0
L64:
	.byte 55,50,48,'p,54,48,0
L63:
	.byte 49,48,56,48,'p,50,52,'p,'s,'F,0
L62:
	.byte 49,48,56,48,'p,50,52,0
L61:
	.byte 49,48,56,48,'i,54,48,0
L60:
	.byte 49,48,56,48,'i,53,48,0
L59:
	.byte 49,48,51,53,'i,54,48,0
L58:
	.byte 49,48,56,48,'p,53,48,32,'o,'r,32,49,48,56,48,'p
	.byte 50,53,0
L57:
	.byte 49,48,56,48,'p,54,48,32,'o,'r,32,49,48,56,48,'p
	.byte 51,48,0
L56:
	.byte 'M,54,50,48,53,32,'a,'p,'p,0
L55:
	.byte 'R,'u,'n,'n,'i,'n,'g,0
L54:
	.byte 'P,'a,'u,'s,'e,'d,0
L53:
	.byte 'A,'E,'S,32,'A,'u,'d,'i,'o,32,'S,'o,'u,'r,'c,'e
	.byte 0
L52:
	.byte 'A,'E,'S,32,'G,'r,'o,'u,'p,0
L50:
	.byte 'S,'D,'O,32,'A,'u,'d,'i,'o,32,'S,'o,'u,'r,'c,'e
	.byte 0
L49:
	.byte 'S,'D,'O,32,'G,'r,'o,'u,'p,0
L47:
	.byte 'G,'r,'o,'u,'p,32,52,0
L46:
	.byte 'G,'r,'o,'u,'p,32,51,0
L45:
	.byte 'G,'r,'o,'u,'p,32,50,0
L44:
	.byte 'G,'r,'o,'u,'p,32,49,0
L43:
	.byte 'D,'o,'l,'b,'y,0
L42:
	.byte 'D,'i,'a,'l,'n,'o,'r,'m,0
L41:
	.byte 'D,'o,'l,'b,'y,32,'D,'e,'c,'o,'d,'e,'r,32,'S,'e
	.byte 'l,'e,'c,'t,'o,'r,0
L40:
	.byte 'A,'E,'S,32,52,0
L39:
	.byte 'A,'E,'S,32,51,0
L38:
	.byte 'A,'E,'S,32,50,0
L37:
	.byte 'A,'E,'S,32,49,0
L36:
	.byte 'A,'u,'d,'i,'o,32,'G,'r,'o,'u,'p,'s,32,'E,'n,'a
	.byte 'b,'l,'e,'d,0
L35:
	.byte 52,0
L34:
	.byte 51,0
L33:
	.byte 50,0
L32:
	.byte 49,0
L31:
	.byte 51,'G,32,'O,'u,'t,'p,'u,'t,0
L30:
	.byte 'F,'o,'l,'l,'o,'w,32,'i,'n,'p,'u,'t,0
L29:
	.byte 'L,'e,'v,'e,'l,32,'B,0
L28:
	.byte 'L,'e,'v,'e,'l,32,'A,0
L27:
	.byte 'D,'o,'l,'b,'y,32,'D,'e,'c,'o,'d,'i,'n,'g,0
L26:
	.byte 'O,'K,0
L25:
	.byte 'C,'o,'m,'p,'r,'e,'s,'s,'e,'d,0
L24:
	.byte 'D,'o,'l,'b,'y,45,'E,0
L23:
	.byte 'D,'o,'l,'b,'y,45,'A,'C,51,0
L22:
	.byte 'P,'C,'M,0
L21:
	.byte 'E,'r,'r,'o,'r,0
L20:
	.byte 'S,'D,'I,0
L19:
	.byte 'L,'o,'c,'k,'e,'d,32,40,51,'G,32,'B,41,0
L18:
	.byte 'L,'o,'c,'k,'e,'d,32,40,51,'G,32,'A,41,0
L17:
	.byte 'L,'o,'c,'k,'e,'d,32,40,'H,'D,41,0
L16:
	.byte 'L,'o,'c,'k,'e,'d,32,40,'S,'D,41,0
L14:
	.byte 'D,'S,'P,32,'A,'u,'d,'i,'o,0
L13:
	.byte 'E,'m,'b,'e,'d,'d,'e,'d,32,'A,'u,'d,'i,'o,0
L12:
	.byte 45,45,45,45,32,32,45,45,45,45,32,32,45,45,45,45
	.byte 32,32,45,45,45,45,0
L11:
	.byte 'S,'D,'I,32,'F,'o,'r,'m,'a,'t,0
L10:
	.byte 'U,'n,'l,'o,'c,'k,'e,'d,0
L9:
	.byte 'W,'e,'b,'s,'i,'t,'e,0
L8:
	.byte 'w,'w,'w,46,'w,'a,'r,'d,45,'b,'e,'c,'k,46,'c,'o
	.byte 'm,0
L7:
	.byte 'N,'a,'m,'e,0
L6:
	.byte 'M,'D,45,'S,'D,'I,32,'E,'m,'b,'e,'d,'d,'e,'d,32
	.byte 'A,'u,'d,'i,'o,32,'P,'r,'o,'c,'e,'s,'s,'o,'r,32
	.byte 'w,47,32,'D,'o,'l,'b,'y,32,'D,'e,'c,'o,'d,'i,'n
	.byte 'g,0
L5:
	.byte 'D,'i,'s,'a,'b,'l,'e,'d,0
L4:
	.byte 'E,'n,'a,'b,'l,'e,'d,0
; }
; 
	.area  func_lit
PL_reportToCan:	.word `_reportToCan
PL_getSdoFormatName:	.word `_getSdoFormatName
PL_getRunStatus:	.word `_getRunStatus
PL_setAesAudioSource:	.word `_setAesAudioSource
PL_getAesAudioSource:	.word `_getAesAudioSource
PL_getAesName:	.word `_getAesName
PL_setSdoAudioSource:	.word `_setSdoAudioSource
PL_getSdoAudioSource:	.word `_getSdoAudioSource
PL_getGroupName:	.word `_getGroupName
PL_setPcmDelaySetting:	.word `_setPcmDelaySetting
PL_getPcmDelaySetting:	.word `_getPcmDelaySetting
PL_setDialnormSetting:	.word `_setDialnormSetting
PL_getDialnormSetting:	.word `_getDialnormSetting
PL_setDolbySelector:	.word `_setDolbySelector
PL_getDolbySelector:	.word `_getDolbySelector
PL_setAudioGroups:	.word `_setAudioGroups
PL_getAudioGroups:	.word `_getAudioGroups
PL_parAccessReadWrite:	.word `_parAccessReadWrite
PL_setSdoLevelSetting:	.word `_setSdoLevelSetting
PL_getSdoLevelSetting:	.word `_getSdoLevelSetting
PL_getDolbyStatus:	.word `_getDolbyStatus
PL_getSdiStandardAlarm:	.word `_getSdiStandardAlarm
PL_getDspAudioStatus:	.word `_getDspAudioStatus
PL_getAudioStatusString:	.word `_getAudioStatusString
PL_getSdiFormatName:	.word `_getSdiFormatName
PL_parAccessReadOnly:	.word `_parAccessReadOnly
