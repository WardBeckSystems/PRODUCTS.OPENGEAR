	.module dbparams.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\M62053G\Atmel\M6205\application\dbparams.c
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
	.word 3074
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
	.word 3329
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 1
	.word _stringParamType
	.word _eAudioStringParam
	.dbsym e eAudioStatusParam _eAudioStatusParam kS[sParam]
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\M62053G\Atmel\M6205\application\dbparams.c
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
; /* Ali-Rem Start // Audio Status from DSP - DEBUG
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
; }; //Ali-Rem End */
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
L14:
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
	.word L15
	.byte 2
	.byte 0
	.word L16
	.byte 3
	.byte 0
	.word L17
	.byte 4
	.byte 0
	.word L18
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
	.word L19
	.word 3073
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
	.word L20
	.byte 1
	.byte 0
	.word L21
	.byte 2
	.byte 0
	.word L22
	.byte 3
	.byte 0
	.word L23
	.byte 4
	.byte 0
	.word L24
	.byte 5
	.byte 0
	.word L25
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
	.word L26
	.word 3585
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 0
	.word _intParamType
	.word _dolbyStatusIntParam
	.dbsym e dolbyStatusParam _dolbyStatusParam kS[sParam]
_audioGroupValues:
	.word 0
	.word L27
	.word 1
	.word L28
	.word 2
	.word L29
	.word 3
	.word L30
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
	.word L31
	.word 3330
	.word 3330
	.word PL_parAccessReadWrite
	.byte 0
	.byte 9
	.word _intParamType
	.word _audioGroupIntParam
	.dbsym e audioGroupParam _audioGroupParam kS[sParam]
_dolbyValues:
	.word 0
	.word L32
	.word 1
	.word L33
	.word 2
	.word L34
	.word 3
	.word L35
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
	.word L36
	.word 3586
	.word 3586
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
	.word L37
	.word 3587
	.word 3587
	.word PL_parAccessReadWrite
	.byte 0
	.byte 9
	.word _intParamType
	.word _dialnormIntParam
	.dbsym e dialnormParam _dialnormParam kS[sParam]
_audioSourceValues:
	.word 0
	.word L38
	.word 1
	.word L19
	.dbsym s audioSourceValues _audioSourceValues A[8:2]kS[.2]
_audioSourceChoice:
	.word _intChoiceType
	.word 2
	.word _audioSourceValues
	.dbsym s audioSourceChoice _audioSourceChoice kS[sIntConstraint]
_groupValues:
	.word 0
	.word L39
	.word 1
	.word L40
	.word 2
	.word L41
	.word 3
	.word L42
	.dbsym s groupValues _groupValues A[16:4]kS[.2]
_groupChoice:
	.word _intChoiceType
	.word 4
	.word _groupValues
	.dbsym s groupChoice _groupChoice kS[sIntConstraint]
_audioRoutSaveValues:
	.word 0
	.word L43
	.word 1
	.word L43
	.dbsym s audioRoutSaveValues _audioRoutSaveValues A[8:2]kS[.2]
_audioRoutSaveChoice:
	.word _intChoiceType
	.word 2
	.word _audioRoutSaveValues
	.dbsym s audioRoutSaveChoice _audioRoutSaveChoice kS[sIntConstraint]
_audioRoutSaveIntParam:
	.word 0
	.word 0
	.word PL_setAudioRoutSave
	.word _audioRoutSaveChoice
	.dbsym s audioRoutSaveIntParam _audioRoutSaveIntParam kS[sIntParam]
_audioRoutSaveParam::
	.word L44
	.word 3331
	.word 0
	.word PL_parAccessReadWrite
	.byte 0
	.byte 11
	.word _intParamType
	.word _audioRoutSaveIntParam
	.dbsym e audioRoutSaveParam _audioRoutSaveParam kS[sParam]
_dolbySaveValues:
	.word 0
	.word L43
	.word 1
	.word L43
	.dbsym s dolbySaveValues _dolbySaveValues A[8:2]kS[.2]
_dolbySaveChoice:
	.word _intChoiceType
	.word 2
	.word _dolbySaveValues
	.dbsym s dolbySaveChoice _dolbySaveChoice kS[sIntConstraint]
_dolbySaveIntParam:
	.word 0
	.word 0
	.word PL_setDolbySave
	.word _dolbySaveChoice
	.dbsym s dolbySaveIntParam _dolbySaveIntParam kS[sIntParam]
_dolbySaveParam::
	.word L45
	.word 3588
	.word 0
	.word PL_parAccessReadWrite
	.byte 0
	.byte 11
	.word _intParamType
	.word _dolbySaveIntParam
	.dbsym e dolbySaveParam _dolbySaveParam kS[sParam]
_sep1StringParam:
	.word L46
	.byte 12
	.word 0
	.word 0
	.word 0
	.dbsym s sep1StringParam _sep1StringParam kS[sStringParam]
_separatorParam1::
	.word L47
	.word 2561
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 6
	.word _stringParamType
	.word _sep1StringParam
	.dbsym e separatorParam1 _separatorParam1 kS[sParam]
_hidStringParam:
	.word L48
	.byte 20
	.word 0
	.word 0
	.word 0
	.dbsym s hidStringParam _hidStringParam kS[sStringParam]
_hiddenParam::
	.word L49
	.word 2562
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 2
	.word _stringParamType
	.word _hidStringParam
	.dbsym e hiddenParam _hiddenParam kS[sParam]
_dbParams::
	.word _productParam
	.word _productFullNameParam
	.word _supplierParam
	.word _softwareParam
	.word _supportWebsiteParam
	.word _sdiStandardParam
	.word _sdiFormatParam
	.word _eAudioStatusParam
	.word _dolbyStatusParam
	.word _audioGroupParam
	.word _hiddenParam
	.word _separatorParam1
	.word _audioRoutSaveParam
	.word _dolbySelectParam
	.word _dialnormParam
	.word _dolbySaveParam
	.dbsym e dbParams _dbParams A[32:16]kpkS[sParam]
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\M62053G\Atmel\M6205\application\dbparams.c
	.dbfunc e initParams _initParams fV
	.even
_initParams::
	.dbline -1
	.dbline 776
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
; /* Ali-Rem Start // Audio group selection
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
; }; //Ali-Rem End */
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
; /* Ali-Rem Start // PCM Delay selection - unused??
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
; }; //Ali-Rem End */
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
; /* Ali-Rem Start // array of group names
; static uint8 groupName[4] = { 0, 1, 2, 3 };
; static int getGroupName(int ix) { return groupName[ix]; }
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
; }; //Ali-Rem End */
; 
; //===========================================================================//
; /* Ali-Rem Start // Selection of audio source for SDI outputs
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
; }; //Ali-Rem End */
; 
; //===========================================================================//
; /* Ali-Rem Start // array of AES output names
; static uint8 aesName[4] = { 0, 1 };
; static int getAesName(int ix) { return aesName[ix]; }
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
; }; //Ali-Rem End */
; 
; //===========================================================================//
; /* Ali-Rem Start // Selection of audio source for AES outputs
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
; }; //Ali-Rem End */
; 
; //===========================================================================//
; /* Ali-Rem Start // DEBUG:  run state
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
; }; //Ali-Rem End */
; 
; //===========================================================================//
; /* Ali-Rem Start // DEBUG: SDO format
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
;    uint16 format = getSdoFormat();
;    uint8 locked = format & 0x07;
;    const char* lockstr = (locked == 0x07 ? "locked" : "unlocked"); 
;    uint8 ix;
; 
;    format = (format >> 5) & 0x1F;
;    
;    for (ix = 0; ix < SDO_COUNT; ix++)
;    {
;       if (format == sdoValues[ix].value)
;          break;
;    }
; 
;    if (ix < SDO_COUNT)
;    {
;       csprintf(buffer, "%S (%02x) - %S", sdoValues[ix].name, format, lockstr);
;    }
;    else
;    {
;       csprintf(buffer, "Unknown format %02x (%S)", format, lockstr);
;    }
;    return buffer;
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
; }; //Ali-Rem End */
; 
; //===========================================================================//
; // Save Audio Routing Settings
; static const NamedChoice audioRoutSaveValues[] =
; {
;    {  0,   "Save" },
;    {  1,   "Save" },
; };
; 
; static IntConstraint audioRoutSaveChoice = MAKE_INT_CHOICE(audioRoutSaveValues);
; 
; static IntParam audioRoutSaveIntParam =
; {
;    0,        // default value
;    NULL,         // get function
;    setAudioRoutSave,         // set function
;    &audioRoutSaveChoice         // constraint
; };
; 
; Param audioRoutSaveParam =
; {
;    "Audio Routing Settings",        // name
;    OID_AUDIO_ROUT_SAVE,    // oid
;    EETAG_NONE,          // tag
;    ACCESS_READWRITE,    // access
;    PRECISION_NONE,      // precision
;    WIDGET_BUTTON_PROMPT,// widget
;    &intParamType,       // type
;    &audioRoutSaveIntParam // type-specific content
; };
; 
; //===========================================================================//
; // Save Dolby Settings
; static const NamedChoice dolbySaveValues[] =
; {
;    {  0,   "Save" },
;    {  1,   "Save" },
; };
; 
; static IntConstraint dolbySaveChoice = MAKE_INT_CHOICE(dolbySaveValues);
; 
; static IntParam dolbySaveIntParam =
; {
;    0,        // default value
;    NULL,         // get function
;    setDolbySave,         // set function
;    &dolbySaveChoice         // constraint
; };
; 
; Param dolbySaveParam =
; {
;    "Dolby Settings",        // name
;    OID_DOLBY_SAVE,    // oid
;    EETAG_NONE,          // tag
;    ACCESS_READWRITE,    // access
;    PRECISION_NONE,      // precision
;    WIDGET_BUTTON_PROMPT,// widget
;    &intParamType,       // type
;    &dolbySaveIntParam // type-specific content
; };
; 
; //===========================================================================//
; // separator line 
; static StringParam sep1StringParam =
; {
;    "Line Only",         // default value
;    12,                  // maximum length
;    NULL,                // get function
;    NULL,                // set function
;    NULL                 // constraint
; };
; 
; Param separatorParam1 =
; {
;    "Sep-1",             // name
;    OID_SEPARATOR_LINE,  // oid
;    EETAG_NONE,          // tag
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_LINE_ONLY,    // widget
;    &stringParamType,    // type
;    &sep1StringParam     // type-specific content
; };
; 
; //===========================================================================//
; // hidden line 
; static StringParam hidStringParam =
; {
;    "Hidden Line",         // default value
;    20,                  // maximum length
;    NULL,                // get function
;    NULL,                // set function
;    NULL                 // constraint
; };
; 
; Param hiddenParam =
; {
;    "Hid",             // name
;    OID_HIDDEN_LINE,  // oid
;    EETAG_NONE,          // tag
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_HIDDEN,    // widget
;    &stringParamType,    // type
;    &hidStringParam     // type-specific content
; };
; 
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
; //Ali-Rem   &sdoFormatParam,
;    &eAudioStatusParam,
; //Ali-Rem   &dspAudioStatusParam,
;    &dolbyStatusParam,
; 
; //Ali-Rem   &runStateParam,
; //Ali-Rem   &headroomParam,
; //Ali-Rem   &ramParam,
; 
; /*ALi-Rem Start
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
; Ali-Rem End */
; 
; //Ali-Add Start
;    // audio routing menu
;    &audioGroupParam,
;    &hiddenParam,
;    &separatorParam1,
;    &audioRoutSaveParam,
;    
;    // dolby menu
;    &dolbySelectParam,
;    &dialnormParam,
;    &dolbySaveParam
; //Ali-Add End      
; };
; 
; #define numParams (sizeof(dbParams) / sizeof(Param*))
; 
; /**
;  *  initialize all the params on boot
;  */
; void initParams(void)
; {
	.dbline 777
;    initParamManager(dbParams, numParams);
	ldi R18,16
	ldi R19,0
	ldi R16,<_dbParams
	ldi R17,>_dbParams
	xcall _initParamManager
	.dbline 778
;    addParamListener(reportToCan);
	ldi R16,<PL_reportToCan
	ldi R17,>PL_reportToCan
	xcall _addParamListener
	.dbline -2
L50:
	.dbline 0 ; func end
	ret
	.dbend
	.area lit(rom, con, rel)
L49:
	.byte 'H,'i,'d,0
L48:
	.byte 'H,'i,'d,'d,'e,'n,32,'L,'i,'n,'e,0
L47:
	.byte 'S,'e,'p,45,49,0
L46:
	.byte 'L,'i,'n,'e,32,'O,'n,'l,'y,0
L45:
	.byte 'D,'o,'l,'b,'y,32,'S,'e,'t,'t,'i,'n,'g,'s,0
L44:
	.byte 'A,'u,'d,'i,'o,32,'R,'o,'u,'t,'i,'n,'g,32,'S,'e
	.byte 't,'t,'i,'n,'g,'s,0
L43:
	.byte 'S,'a,'v,'e,0
L42:
	.byte 'G,'r,'o,'u,'p,32,52,0
L41:
	.byte 'G,'r,'o,'u,'p,32,51,0
L40:
	.byte 'G,'r,'o,'u,'p,32,50,0
L39:
	.byte 'G,'r,'o,'u,'p,32,49,0
L38:
	.byte 'D,'o,'l,'b,'y,0
L37:
	.byte 'D,'i,'a,'l,'n,'o,'r,'m,0
L36:
	.byte 'D,'o,'l,'b,'y,32,'D,'e,'c,'o,'d,'e,'r,32,'S,'e
	.byte 'l,'e,'c,'t,'o,'r,0
L35:
	.byte 'A,'E,'S,32,52,0
L34:
	.byte 'A,'E,'S,32,51,0
L33:
	.byte 'A,'E,'S,32,50,0
L32:
	.byte 'A,'E,'S,32,49,0
L31:
	.byte 'A,'u,'d,'i,'o,32,'G,'r,'o,'u,'p,'s,32,'E,'n,'a
	.byte 'b,'l,'e,'d,0
L30:
	.byte 52,0
L29:
	.byte 51,0
L28:
	.byte 50,0
L27:
	.byte 49,0
L26:
	.byte 'D,'o,'l,'b,'y,32,'D,'e,'c,'o,'d,'i,'n,'g,0
L25:
	.byte 'O,'K,0
L24:
	.byte 'C,'o,'m,'p,'r,'e,'s,'s,'e,'d,0
L23:
	.byte 'D,'o,'l,'b,'y,45,'E,0
L22:
	.byte 'D,'o,'l,'b,'y,45,'A,'C,51,0
L21:
	.byte 'P,'C,'M,0
L20:
	.byte 'E,'r,'r,'o,'r,0
L19:
	.byte 'S,'D,'I,0
L18:
	.byte 'L,'o,'c,'k,'e,'d,32,40,51,'G,32,'B,41,0
L17:
	.byte 'L,'o,'c,'k,'e,'d,32,40,51,'G,32,'A,41,0
L16:
	.byte 'L,'o,'c,'k,'e,'d,32,40,'H,'D,41,0
L15:
	.byte 'L,'o,'c,'k,'e,'d,32,40,'S,'D,41,0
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
PL_setDolbySave:	.word `_setDolbySave
PL_setAudioRoutSave:	.word `_setAudioRoutSave
PL_setDialnormSetting:	.word `_setDialnormSetting
PL_getDialnormSetting:	.word `_getDialnormSetting
PL_setDolbySelector:	.word `_setDolbySelector
PL_getDolbySelector:	.word `_getDolbySelector
PL_parAccessReadWrite:	.word `_parAccessReadWrite
PL_setAudioGroups:	.word `_setAudioGroups
PL_getAudioGroups:	.word `_getAudioGroups
PL_getDolbyStatus:	.word `_getDolbyStatus
PL_getSdiStandardAlarm:	.word `_getSdiStandardAlarm
PL_getAudioStatusString:	.word `_getAudioStatusString
PL_getSdiFormatName:	.word `_getSdiFormatName
PL_parAccessReadOnly:	.word `_parAccessReadOnly
