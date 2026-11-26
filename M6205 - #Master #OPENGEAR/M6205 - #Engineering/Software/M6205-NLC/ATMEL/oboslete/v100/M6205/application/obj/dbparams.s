	.module dbparams.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\M62053Gnlc\ATMEL\M6205\application\dbparams.c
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
	.word 263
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
	.dbfile C:\Ali\Projects\M62053Gnlc\ATMEL\M6205\application\dbparams.c
	.dbfunc s getSdiStandardAlarm _getSdiStandardAlarm fI
	.even
_getSdiStandardAlarm:
	.dbline -1
	.dbline 188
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
; #include "helptext.h"
; #include "boardtype.h"
; 
; #include "common/checkarg.h"
; #include "common/clock.h"
; #include "common/product.h"
; #include "common/ogpdef.h"
; #include "common/types.h"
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
; #include "params/int32param.h"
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
; #ifdef DOLBY_DECODER
;    "SD/HD/3G SDI Embedded Audio Processor w/ Dolby Decoder", 
; #endif
; #ifdef DTS_UPMIX
;    "SD/HD/3G SDI Embedded Audio Processor w/ DTS UpMix",  // default value
; #endif
; #ifdef DTS_MULTIMERGE
;    "SD/HD/3G SDI Embedded Audio Processor w/ DTS Multi-Merge",  // default value
; #endif
; #ifdef DTS_NLC
;    "SD/HD/3G SDI Embedded Audio Processor w/ DTS NLC",
; #endif					   
; 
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
	.dbline 189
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
	.byte 2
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
_audioGroupValues:
	.word 0
	.word L20
	.word 1
	.word L21
	.word 2
	.word L22
	.word 3
	.word L23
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
	.word L24
	.word 3330
	.word 3330
	.word PL_parAccessReadWrite
	.byte 0
	.byte 9
	.word _intParamType
	.word _audioGroupIntParam
	.dbsym e audioGroupParam _audioGroupParam kS[sParam]
_audioRoutSaveValues:
	.word 0
	.word L25
	.word 1
	.word L25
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
	.word L26
	.word 3331
	.word 0
	.word PL_parAccessReadWrite
	.byte 0
	.byte 11
	.word _intParamType
	.word _audioRoutSaveIntParam
	.dbsym e audioRoutSaveParam _audioRoutSaveParam kS[sParam]
_sep1StringParam:
	.word L27
	.byte 12
	.word 0
	.word 0
	.word 0
	.dbsym s sep1StringParam _sep1StringParam kS[sStringParam]
_separatorParam1::
	.word L28
	.word 2562
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 6
	.word _stringParamType
	.word _sep1StringParam
	.dbsym e separatorParam1 _separatorParam1 kS[sParam]
_hidStringParam:
	.word L29
	.byte 20
	.word 0
	.word 0
	.word 0
	.dbsym s hidStringParam _hidStringParam kS[sStringParam]
_hiddenParam::
	.word L30
	.word 2563
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 2
	.word _stringParamType
	.word _hidStringParam
	.dbsym e hiddenParam _hiddenParam kS[sParam]
_dtsAlarms::
	.byte 0
	.byte 2
	.word L31
	.byte 1
	.byte 0
	.word L32
	.byte 2
	.byte 0
	.word L33
	.byte 3
	.byte 0
	.word L34
	.byte 4
	.byte 0
	.word L35
	.dbsym e dtsAlarms _dtsAlarms A[20:5]kS[.3]
_dtsAlarmTable:
	.word _alarmTableType
	.word 5
	.word _dtsAlarms
	.dbsym s dtsAlarmTable _dtsAlarmTable kS[sIntConstraint]
_dtsStatusIntParam::
	.word 1
	.word PL_getDtsStatus
	.word 0
	.word _dtsAlarmTable
	.dbsym e dtsStatusIntParam _dtsStatusIntParam kS[sIntParam]
_dtsStatusParam::
	.word L36
	.word 3841
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 0
	.word _intParamType
	.word _dtsStatusIntParam
	.dbsym e dtsStatusParam _dtsStatusParam kS[sParam]
_inputHeaderStringParam:
	.word L37
	.byte 20
	.word 0
	.word 0
	.word 0
	.dbsym s inputHeaderStringParam _inputHeaderStringParam kS[sStringParam]
_inputHeaderParam::
	.word L38
	.word 2564
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 10
	.word _stringParamType
	.word _inputHeaderStringParam
	.dbsym e inputHeaderParam _inputHeaderParam kS[sParam]
_outputHeaderStringParam:
	.word L39
	.byte 20
	.word 0
	.word 0
	.word 0
	.dbsym s outputHeaderStringParam _outputHeaderStringParam kS[sStringParam]
_outputHeaderParam::
	.word L40
	.word 2565
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 10
	.word _stringParamType
	.word _outputHeaderStringParam
	.dbsym e outputHeaderParam _outputHeaderParam kS[sParam]
_dtsModelNoIntParam:
	.word 32767
	.word PL_getDtsModelNo
	.word 0
	.word 0
	.dbsym s dtsModelNoIntParam _dtsModelNoIntParam kS[sIntParam]
_dtsModelNoParam::
	.word L41
	.word 3842
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 0
	.word _intParamType
	.word _dtsModelNoIntParam
	.dbsym e dtsModelNoParam _dtsModelNoParam kS[sParam]
_dtsSerialNoInt32Param:
	.word 57599,1525
	.word PL_getDtsSerialNo
	.word 0
	.word 0
	.dbstruct 0 9 sInt32ConstraintType
	.dbfield 0 type c
	.dbfield 1 isValid pfc
	.dbfield 3 toString pfpc
	.dbfield 5 adjust pfL
	.dbfield 7 encode pfc
	.dbend
	.dbstruct 0 6 sInt32Constraint
	.dbfield 0 impl pkS[sInt32ConstraintType]
	.dbfield 2 length I
	.dbfield 4 cdata pkV
	.dbend
	.dbstruct 0 10 sInt32Param
	.dbfield 0 dval L
	.dbfield 4 get pfL
	.dbfield 6 set pfV
	.dbfield 8 constraint pkS[sInt32Constraint]
	.dbend
	.dbsym s dtsSerialNoInt32Param _dtsSerialNoInt32Param kS[sInt32Param]
_dtsSerialNoParam::
	.word L42
	.word 3843
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 0
	.word _int32ParamType
	.word _dtsSerialNoInt32Param
	.dbsym e dtsSerialNoParam _dtsSerialNoParam kS[sParam]
_dtsHardwareRevStringParam:
	.word L43
	.byte 20
	.word PL_getDtsHardwareRevString
	.word 0
	.word 0
	.dbsym s dtsHardwareRevStringParam _dtsHardwareRevStringParam kS[sStringParam]
_dtsHardwareRevParam::
	.word L44
	.word 3844
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 0
	.word _stringParamType
	.word _dtsHardwareRevStringParam
	.dbsym e dtsHardwareRevParam _dtsHardwareRevParam kS[sParam]
_dtsFirmwareRevStringParam:
	.word L43
	.byte 20
	.word PL_getDtsFirmwareRevString
	.word 0
	.word 0
	.dbsym s dtsFirmwareRevStringParam _dtsFirmwareRevStringParam kS[sStringParam]
_dtsFirmwareRevParam::
	.word L45
	.word 3845
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 0
	.word _stringParamType
	.word _dtsFirmwareRevStringParam
	.dbsym e dtsFirmwareRevParam _dtsFirmwareRevParam kS[sParam]
_dtsAlgorithmRevStringParam:
	.word L43
	.byte 20
	.word PL_getDtsAlgorithmRevString
	.word 0
	.word 0
	.dbsym s dtsAlgorithmRevStringParam _dtsAlgorithmRevStringParam kS[sStringParam]
_dtsAlgorithmRevParam::
	.word L46
	.word 3846
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 0
	.word _stringParamType
	.word _dtsAlgorithmRevStringParam
	.dbsym e dtsAlgorithmRevParam _dtsAlgorithmRevParam kS[sParam]
_wbsLogoStringParam:
	.word L47
	.byte 30
	.word 0
	.word 0
	.word 0
	.dbsym s wbsLogoStringParam _wbsLogoStringParam kS[sStringParam]
_wbsLogoParam::
	.word L40
	.word 2561
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 13
	.word _stringParamType
	.word _wbsLogoStringParam
	.dbsym e wbsLogoParam _wbsLogoParam kS[sParam]
_setPageStringParam:
	.word L48
	.byte 10
	.word 0
	.word 0
	.word 0
	.dbsym s setPageStringParam _setPageStringParam kS[sStringParam]
_setPageParam::
	.word L40
	.word 2566
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 8
	.word _stringParamType
	.word _setPageStringParam
	.dbsym e setPageParam _setPageParam kS[sParam]
_helpPageStringParam:
	.word L49
	.byte 10
	.word 0
	.word 0
	.word 0
	.dbsym s helpPageStringParam _helpPageStringParam kS[sStringParam]
_helpPageParam::
	.word L40
	.word 2567
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 8
	.word _stringParamType
	.word _helpPageStringParam
	.dbsym e helpPageParam _helpPageParam kS[sParam]
_helpAudioGroupsStringParam:
	.word L40
	.byte 240
	.word PL_getHelpAudioGroups
	.word 0
	.word 0
	.dbsym s helpAudioGroupsStringParam _helpAudioGroupsStringParam kS[sStringParam]
_helpAudioGroupsParam::
	.word L40
	.word 3345
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 13
	.word _stringParamType
	.word _helpAudioGroupsStringParam
	.dbsym e helpAudioGroupsParam _helpAudioGroupsParam kS[sParam]
_helpDashDisabledStringParam:
	.word L40
	.byte 240
	.word PL_getHelpDashDisabled
	.word 0
	.word 0
	.dbsym s helpDashDisabledStringParam _helpDashDisabledStringParam kS[sStringParam]
_helpDashDisabledParam::
	.word L40
	.word 2577
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 13
	.word _stringParamType
	.word _helpDashDisabledStringParam
	.dbsym e helpDashDisabledParam _helpDashDisabledParam kS[sParam]
_helpAudioSaveStringParam:
	.word L40
	.byte 240
	.word PL_getHelpAudioSave
	.word 0
	.word 0
	.dbsym s helpAudioSaveStringParam _helpAudioSaveStringParam kS[sStringParam]
_helpAudioSaveParam::
	.word L40
	.word 3346
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 13
	.word _stringParamType
	.word _helpAudioSaveStringParam
	.dbsym e helpAudioSaveParam _helpAudioSaveParam kS[sParam]
_dtsNlcSaveValues:
	.word 0
	.word L25
	.word 1
	.word L25
	.dbsym s dtsNlcSaveValues _dtsNlcSaveValues A[8:2]kS[.2]
_dtsNlcSaveChoice:
	.word _intChoiceType
	.word 2
	.word _dtsNlcSaveValues
	.dbsym s dtsNlcSaveChoice _dtsNlcSaveChoice kS[sIntConstraint]
_dtsNlcSaveIntParam:
	.word 0
	.word 0
	.word PL_setDtsNlcSave
	.word _dtsNlcSaveChoice
	.dbsym s dtsNlcSaveIntParam _dtsNlcSaveIntParam kS[sIntParam]
_dtsNlcSaveParam::
	.word L50
	.word 3921
	.word 0
	.word PL_parAccessReadWrite
	.byte 0
	.byte 11
	.word _intParamType
	.word _dtsNlcSaveIntParam
	.dbsym e dtsNlcSaveParam _dtsNlcSaveParam kS[sParam]
_dtsNlcPresetValues:
	.word 0
	.word L51
	.word 1
	.word L52
	.word 2
	.word L53
	.word 3
	.word L54
	.dbsym s dtsNlcPresetValues _dtsNlcPresetValues A[16:4]kS[.2]
_dtsNlcPresetChoice:
	.word _intChoiceType
	.word 4
	.word _dtsNlcPresetValues
	.dbsym s dtsNlcPresetChoice _dtsNlcPresetChoice kS[sIntConstraint]
_dtsNlcPresetIntParam:
	.word 0
	.word PL_getDtsNlcPreset
	.word PL_setDtsNlcPreset
	.word _dtsNlcPresetChoice
	.dbsym s dtsNlcPresetIntParam _dtsNlcPresetIntParam kS[sIntParam]
_dtsNlcPresetParam::
	.word L55
	.word 3922
	.word 3922
	.word PL_parAccessReadWrite
	.byte 0
	.byte 7
	.word _intParamType
	.word _dtsNlcPresetIntParam
	.dbsym e dtsNlcPresetParam _dtsNlcPresetParam kS[sParam]
_nlcTargetLevelValues:
	.word 0
	.word 40
	.word -40
	.word 0
	.dbsym s nlcTargetLevelValues _nlcTargetLevelValues A[8:4]kI
_nlcTargetLevelRange:
	.word _intRangeType
	.word 4
	.word _nlcTargetLevelValues
	.dbsym s nlcTargetLevelRange _nlcTargetLevelRange kS[sIntConstraint]
_nlcTargetLevelIntParam:
	.word 0
	.word PL_getNlcTargetLevel
	.word PL_setNlcTargetLevel
	.word _nlcTargetLevelRange
	.dbsym s nlcTargetLevelIntParam _nlcTargetLevelIntParam kS[sIntParam]
_nlcTargetLevelParam::
	.word L56
	.word 3923
	.word 3923
	.word PL_parAccessReadWrite
	.byte 0
	.byte 3
	.word _intParamType
	.word _nlcTargetLevelIntParam
	.dbsym e nlcTargetLevelParam _nlcTargetLevelParam kS[sParam]
_nlcOutputModeValues:
	.word 0
	.word L57
	.word 1
	.word L58
	.dbsym s nlcOutputModeValues _nlcOutputModeValues A[8:2]kS[.2]
_nlcOutputModeChoice:
	.word _intChoiceType
	.word 2
	.word _nlcOutputModeValues
	.dbsym s nlcOutputModeChoice _nlcOutputModeChoice kS[sIntConstraint]
_nlcOutputModeIntParam:
	.word 0
	.word PL_getNlcOutputMode
	.word PL_setNlcOutputMode
	.word _nlcOutputModeChoice
	.dbsym s nlcOutputModeIntParam _nlcOutputModeIntParam kS[sIntParam]
_nlcOutputModeParam::
	.word L59
	.word 3924
	.word 3924
	.word PL_parAccessReadWrite
	.byte 0
	.byte 9
	.word _intParamType
	.word _nlcOutputModeIntParam
	.dbsym e nlcOutputModeParam _nlcOutputModeParam kS[sParam]
_nlcAuxOutputModeValues:
	.word 0
	.word L57
	.word 1
	.word L58
	.dbsym s nlcAuxOutputModeValues _nlcAuxOutputModeValues A[8:2]kS[.2]
_nlcAuxOutputModeChoice:
	.word _intChoiceType
	.word 2
	.word _nlcAuxOutputModeValues
	.dbsym s nlcAuxOutputModeChoice _nlcAuxOutputModeChoice kS[sIntConstraint]
_nlcAuxOutputModeIntParam:
	.word 0
	.word PL_getNlcAuxOutputMode
	.word PL_setNlcAuxOutputMode
	.word _nlcAuxOutputModeChoice
	.dbsym s nlcAuxOutputModeIntParam _nlcAuxOutputModeIntParam kS[sIntParam]
_nlcAuxOutputModeParam::
	.word L60
	.word 3925
	.word 3925
	.word PL_parAccessReadWrite
	.byte 0
	.byte 9
	.word _intParamType
	.word _nlcAuxOutputModeIntParam
	.dbsym e nlcAuxOutputModeParam _nlcAuxOutputModeParam kS[sParam]
_nlcInShortAvgIntParam:
	.word 0
	.word PL_getNlcInShortAvg
	.word 0
	.word 0
	.dbsym s nlcInShortAvgIntParam _nlcInShortAvgIntParam kS[sIntParam]
_nlcInShortAvgParam::
	.word L61
	.word 3926
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 0
	.word _intParamType
	.word _nlcInShortAvgIntParam
	.dbsym e nlcInShortAvgParam _nlcInShortAvgParam kS[sParam]
_nlcInTruePeakIntParam:
	.word 0
	.word PL_getNlcInTruePeak
	.word 0
	.word 0
	.dbsym s nlcInTruePeakIntParam _nlcInTruePeakIntParam kS[sIntParam]
_nlcInTruePeakParam::
	.word L62
	.word 3927
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 0
	.word _intParamType
	.word _nlcInTruePeakIntParam
	.dbsym e nlcInTruePeakParam _nlcInTruePeakParam kS[sParam]
_nlcOutShortAvgIntArrayParam:
	.word 0
	.word PL_getNlcOutShortAvg
	.word 0
	.word 0
	.dbsym s nlcOutShortAvgIntArrayParam _nlcOutShortAvgIntArrayParam kS[sIntParam]
_nlcOutShortAvgParam::
	.word L61
	.word 3930
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 0
	.word _intParamType
	.word _nlcOutShortAvgIntArrayParam
	.dbsym e nlcOutShortAvgParam _nlcOutShortAvgParam kS[sParam]
_nlcOutTruePeakIntParam:
	.word 0
	.word PL_getNlcOutTruePeak
	.word 0
	.word 0
	.dbsym s nlcOutTruePeakIntParam _nlcOutTruePeakIntParam kS[sIntParam]
_nlcOutTruePeakParam::
	.word L62
	.word 3931
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 0
	.word _intParamType
	.word _nlcOutTruePeakIntParam
	.dbsym e nlcOutTruePeakParam _nlcOutTruePeakParam kS[sParam]
_nlcOutCorrectionIntParam:
	.word 0
	.word PL_getNlcOutCorrection
	.word 0
	.word 0
	.dbsym s nlcOutCorrectionIntParam _nlcOutCorrectionIntParam kS[sIntParam]
_nlcOutCorrectionParam::
	.word L63
	.word 3932
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 0
	.word _intParamType
	.word _nlcOutCorrectionIntParam
	.dbsym e nlcOutCorrectionParam _nlcOutCorrectionParam kS[sParam]
_nlcOutCompressionIntParam:
	.word 0
	.word PL_getNlcOutCompression
	.word 0
	.word 0
	.dbsym s nlcOutCompressionIntParam _nlcOutCompressionIntParam kS[sIntParam]
_nlcOutCompressionParam::
	.word L64
	.word 3933
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 0
	.word _intParamType
	.word _nlcOutCompressionIntParam
	.dbsym e nlcOutCompressionParam _nlcOutCompressionParam kS[sParam]
_nlcOutHeaderValues:
	.word 0
	.word L65
	.word 1
	.word L66
	.dbsym s nlcOutHeaderValues _nlcOutHeaderValues A[8:2]kS[.2]
_nlcOutHeaderChoice:
	.word _intChoiceType
	.word 2
	.word _nlcOutHeaderValues
	.dbsym s nlcOutHeaderChoice _nlcOutHeaderChoice kS[sIntConstraint]
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\M62053Gnlc\ATMEL\M6205\application\dbparams.c
	.dbfunc s getNlcOutHeader _getNlcOutHeader fI
;             ix -> R16,R17
	.even
_getNlcOutHeader:
	.dbline -1
	.dbline 2157
; }
; 
; const NamedAlarm stdAlarms[] =
; {
;    {  LOCK_NONE, ALARM_RED,    "Unlocked" },
;    {  LOCK_SD,   ALARM_GREEN,  "Locked (SD)" },
;    {  LOCK_HD,   ALARM_GREEN,  "Locked (HD)" },
;    {  LOCK_3GA,  ALARM_GREEN,  "Locked (3G A)" },
;    {  LOCK_3GB,  ALARM_RED,  "3GB Not Supported" },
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
; #ifdef DOLBY_DECODER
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
; #endif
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
; #ifdef DOLBY_DECODER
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
; #endif
; 
; //===========================================================================//
; // Dialnorm selection
; #ifdef DOLBY_DECODER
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
; #endif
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
; /*Ali-Rem Start static const NamedChoice audioSourceValues[] =
; {
;    {   0, "Dolby" },
;    {   1, "SDI" },
; };
; 
; static IntConstraint audioSourceChoice = MAKE_INT_CHOICE(audioSourceValues); //Ali-Rem End */
; 
; //===========================================================================//
; // Array headers providing element names
; /* ALi-Rem Start static const NamedChoice groupValues[] =
; {
;    {  0, "Group 1" },
;    {  1, "Group 2" },
;    {  2, "Group 3" },
;    {  3, "Group 4" },
; };
; 
; static IntConstraint groupChoice = MAKE_INT_CHOICE(groupValues); // Ali-Rem End */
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
; #ifdef DOLBY_DECODER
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
; #endif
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
; //===========================================================================//
; // DTS status
; #ifndef DOLBY_DECODER
; const NamedAlarm dtsAlarms[] =
; {
;    { 0, ALARM_RED,   "Error" },
;    { 1, ALARM_GREEN, "Auto" },
;    { 2, ALARM_GREEN, "Pass-Through" },
;    { 3, ALARM_GREEN, "Upmix" },
;    { 4, ALARM_GREEN, "OK" },
; };
;  
; static IntConstraint dtsAlarmTable = MAKE_ALARM_TABLE(dtsAlarms);
; 
; IntParam dtsStatusIntParam =
; {
;    0x01,                // default value
;    getDtsStatus,      // get function
;    NULL,                // set function
;    &dtsAlarmTable     // constraint
; };
; 
; Param dtsStatusParam = 
; {
;    "DTS Function",    // name
;    OID_DTS_STATUS,    // oid
;    EETAG_NONE,          // tag
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_NONE,         // widget
;    &intParamType,       // type
;    &dtsStatusIntParam // type-specific content
; };
; #endif
; //===========================================================================//
; // DTS UpMix LFE Function
; #ifdef DTS_UPMIX
; static const NamedChoice dtsUmLfeFuncValues[] =
; {
;    {  0,  "Normal" },
;    {  1,  "Mute" },
; };
; 
; static IntConstraint dtsUmLfeFuncChoice = MAKE_INT_CHOICE(dtsUmLfeFuncValues);
; 
; static IntParam dtsUmLfeFuncIntParam =
; {
;    0,            // default value
;    getDtsUmLfeFunc,  // get function
;    setDtsUmLfeFunc,  // set function
;    &dtsUmLfeFuncChoice      // constraint
; };
; 
; Param dtsUmLfeFuncParam =
; {
;    "LFE Mode",             // name
;    OID_DTS_UM_LFE,         // oid
;    OID_DTS_UM_LFE,         // EE tag 
;    ACCESS_READWRITE,        // access
;    PRECISION_NONE,          // precision
;    WIDGET_RADIO_HORIZONTAL, // widget
;    &intParamType,           // type
;    &dtsUmLfeFuncIntParam        // type-specific content
; };
; #endif
; //===========================================================================//
; // DTS UpMix Output Mode
; #ifdef DTS_UPMIX
; static const NamedChoice dtsUmOutModeValues[] =
; {
;    {  0,  "Bypass" },
;    {  1,  "Stereo" },
;    {  2,  "2.1"    },
;    {  3,  "3.1"    },
;    {  4,  "4.1"    },
;    {  5,  "5.1"    },
;    {  6,  "6.1"    },
;    {  7,  "7.1"    },
; };
; 
; static IntConstraint dtsUmOutModeChoice = MAKE_INT_CHOICE(dtsUmOutModeValues);
; 
; static IntParam dtsUmOutModeIntParam =
; {
;    0,            // default value
;    getDtsUmOutMode,  // get function
;    setDtsUmOutMode,  // set function
;    &dtsUmOutModeChoice      // constraint
; };
; 
; Param dtsUmOutModeParam =
; {
;    "Output Mode",             // name
;    OID_DTS_UM_OUT_MODE,         // oid
;    OID_DTS_UM_OUT_MODE,         // EE tag 
;    ACCESS_READWRITE,        // access
;    PRECISION_NONE,          // precision
;    WIDGET_COMBO_BOX, // widget
;    &intParamType,           // type
;    &dtsUmOutModeIntParam        // type-specific content
; };
; #endif
; //===========================================================================//
; // Save DTS Upmix Settings
; #ifdef DTS_UPMIX
; static const NamedChoice dtsUpmixSaveValues[] =
; {
;    {  0,   "Save" },
;    {  1,   "Save" },
; };
; 
; static IntConstraint dtsUpmixSaveChoice = MAKE_INT_CHOICE(dtsUpmixSaveValues);
; 
; static IntParam dtsUpmixSaveIntParam =
; {
;    0,        // default value
;    NULL,         // get function
;    setDtsUpmixSave,         // set function
;    &dtsUpmixSaveChoice         // constraint
; };
; 
; Param dtsUpmixSaveParam =
; {
;    "UpMix Settings",        // name
;    OID_DTS_UM_SAVE_SET,    // oid
;    EETAG_NONE,          // tag
;    ACCESS_READWRITE,    // access
;    PRECISION_NONE,      // precision
;    WIDGET_BUTTON_PROMPT,// widget
;    &intParamType,       // type
;    &dtsUpmixSaveIntParam // type-specific content
; };
; #endif
; //===========================================================================//
; // input header
; static StringParam inputHeaderStringParam =
; {
;    "INPUT",  // default value
;    20,                  // maximum length
;    NULL,                // get function
;    NULL,                // set function
;    NULL                 // constraint
; };
; 
; Param inputHeaderParam =
; {
;    "Input",               // name
;    OID_INPUT_HEADER,  // oid
;    EETAG_NONE,          // tag
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_TITLE_HEADER, // widget
;    &stringParamType,    // type
;    &inputHeaderStringParam  // type-specific content
; };
; 
; //===========================================================================//
; // output header
; static StringParam outputHeaderStringParam =
; {
;    "OUTPUT",  // default value
;    20,                  // maximum length
;    NULL,                // get function
;    NULL,                // set function
;    NULL                 // constraint
; };
; 
; Param outputHeaderParam =
; {
;    "",               // name
;    OID_OUTPUT_HEADER,  // oid
;    EETAG_NONE,          // tag
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_TITLE_HEADER, // widget
;    &stringParamType,    // type
;    &outputHeaderStringParam  // type-specific content
; };
; 
; //===========================================================================//
; // DTS Model Number
; #ifndef DOLBY_DECODER
; static IntParam dtsModelNoIntParam =
; {
;    32767,            // default value
;    getDtsModelNo,  // get function
;    NULL,  // set function
;    NULL      // constraint
; };
; 
; Param dtsModelNoParam =
; {
;    "Model No.",             // name
;    OID_DTS_MODEL_NO,         // oid
;    EETAG_NONE,         // EE tag 
;    ACCESS_READONLY,        // access
;    PRECISION_NONE,          // precision
;    WIDGET_NONE, // widget
;    &intParamType,           // type
;    &dtsModelNoIntParam        // type-specific content
; };
; #endif
; //===========================================================================//
; // DTS Serial Number
; #ifndef DOLBY_DECODER
; static Int32Param dtsSerialNoInt32Param =
; {
;    99999999,            // default value
;    getDtsSerialNo,  // get function
;    NULL,  // set function
;    NULL      // constraint
; };
; 
; Param dtsSerialNoParam =
; {
;    "Serial No.",             // name
;    OID_DTS_SERIAL_NO,         // oid
;    EETAG_NONE,         // EE tag 
;    ACCESS_READONLY,        // access
;    PRECISION_NONE,          // precision
;    WIDGET_NONE, // widget
;    &int32ParamType,           // type
;    &dtsSerialNoInt32Param        // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // DTS Hardware Revision
; #ifndef DOLBY_DECODER
; static StringParam dtsHardwareRevStringParam =
; {
;    "1.0",            // default value
;    20, 				 //maximum length
;    getDtsHardwareRevString,  // get function
;    NULL,  // set function
;    NULL      // constraint
; };
; 
; Param dtsHardwareRevParam =
; {
;    "Hardware Revision",             // name
;    OID_DTS_HARDWARE_REV,         // oid
;    EETAG_NONE,         // EE tag 
;    ACCESS_READONLY,        // access
;    PRECISION_NONE,          // precision
;    WIDGET_NONE, // widget
;    &stringParamType,           // type
;    &dtsHardwareRevStringParam        // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // DTS Firmware revision
; #ifndef DOLBY_DECODER
; static StringParam dtsFirmwareRevStringParam =
; {
;    "1.0",                // default value
;    20,                   // maximum length
;    getDtsFirmwareRevString, // get function
;    NULL,                 // set function
;    NULL                  // constraint
; };
; 
; Param dtsFirmwareRevParam =
; {
;    "Firmware Revision",      // name
;    OID_DTS_FIRMWARE_REV,    // oid
;    EETAG_NONE,          // tag - store in RAM only
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_NONE,         // widget
;    &stringParamType,    // type
;    &dtsFirmwareRevStringParam // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // DTS Algorithm revision
; #ifndef DOLBY_DECODER
; static StringParam dtsAlgorithmRevStringParam =
; {
;    "1.0",                // default value
;    20,                   // maximum length
;    getDtsAlgorithmRevString, // get function
;    NULL,                 // set function
;    NULL                  // constraint
; };
; 
; Param dtsAlgorithmRevParam =
; {
;    "DTS Algorithm Revision",      // name
;    OID_DTS_ALGORITHM_REV,    // oid
;    EETAG_NONE,          // tag - store in RAM only
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_NONE,         // widget
;    &stringParamType,    // type
;    &dtsAlgorithmRevStringParam // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // WBS LOGO
; static StringParam wbsLogoStringParam =
; {
;    "<h3>Ward-Beck Systems</h3>",  // default value
;    30,                   // maximum length
;    NULL,                 // get function
;    NULL,                 // set function
;    NULL                  // constraint
; };
; 
; Param wbsLogoParam =
; {
;    "",               // name
;    OID_WBS_LOGO,     // oid
;    EETAG_NONE,           // read only
;    ACCESS_READONLY,      // access
;    PRECISION_NONE,       // precision
;    WIDGET_RICH_LABEL,  // widget
;    &stringParamType,     // type
;    &wbsLogoStringParam  // type-specific content
; };
; 
; //===========================================================================//
; // Settings Page
; static StringParam setPageStringParam =
; {
;    "SETTINGS",  // default value
;    10,                   // maximum length
;    NULL,                 // get function
;    NULL,                 // set function
;    NULL                  // constraint
; };
; 
; Param setPageParam =
; {
;    "",               // name
;    OID_SETTINGS_PAGE,     // oid
;    EETAG_NONE,           // read only
;    ACCESS_READONLY,      // access
;    PRECISION_NONE,       // precision
;    WIDGET_PAGE_TAB,  // widget
;    &stringParamType,     // type
;    &setPageStringParam  // type-specific content
; };
; 
; //===========================================================================//
; // Help Page
; static StringParam helpPageStringParam =
; {
;    "HELP",  // default value
;    10,                   // maximum length
;    NULL,                 // get function
;    NULL,                 // set function
;    NULL                  // constraint
; };
; 
; Param helpPageParam =
; {
;    "",               // name
;    OID_HELP_PAGE,     // oid
;    EETAG_NONE,           // read only
;    ACCESS_READONLY,      // access
;    PRECISION_NONE,       // precision
;    WIDGET_PAGE_TAB,  // widget
;    &stringParamType,     // type
;    &helpPageStringParam  // type-specific content
; };
; 
; //===========================================================================//
; // Dts input selection
; #ifdef DTS_UPMIX
; static const NamedChoice dtsValues[] =
; {
;    {   0, "Embedded AES 1" },
;    {   1, "Embedded AES 2" },
;    {   2, "Embedded AES 3" },
;    {   3, "Embedded AES 4" },
; };
; 
; static IntConstraint dtsChoice = MAKE_INT_CHOICE(dtsValues);
; 
; static IntParam dtsSelectIntParam =
; {
;    0,                   // default value
;    getDtsSelector,    // get function
;    setDtsSelector,    // set function
;    &dtsChoice    // constraint
; };
; 
; Param dtsSelectParam =
; {
;    "Upmix Input Selector", // name
;    OID_DTS_UM_AUDIO_SOURCE,   // oid
;    OID_DTS_UM_AUDIO_SOURCE,   // EE tag 
;    ACCESS_READWRITE,         // access
;    PRECISION_NONE,           // precision
;    WIDGET_COMBO_BOX,  // widget
;    &intParamType,            // type
;    &dtsSelectIntParam      // type-specific content
; }; 
; #endif
; //===========================================================================//
; // DTS Help Text - Input Selector
; #ifdef DTS_UPMIX
; static StringParam helpDtsSelectorStringParam =
; {
;    "",  // default value
;    240,                   // maximum length
;    getHelpDtsSelector,                 // get function
;    NULL,                 // set function
;    NULL                  // constraint
; };
; 
; Param helpDtsSelectorParam =
; {
;    "",               // name
;    OID_HELP_DTS_SELECTOR,     // oid
;    EETAG_NONE,           // read only
;    ACCESS_READONLY,      // access
;    PRECISION_NONE,       // precision
;    WIDGET_RICH_LABEL,  // widget
;    &stringParamType,     // type
;    &helpDtsSelectorStringParam  // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // DTS Help Text - Output Mode
; #ifdef DTS_UPMIX
; static StringParam helpOutputModeStringParam =
; {
;    "",  // default value
;    240,                   // maximum length
;    getHelpOutputMode,                 // get function
;    NULL,                 // set function
;    NULL                  // constraint
; };
; 
; Param helpOutputModeParam =
; {
;    "",               // name
;    OID_HELP_OUTPUT_MODE,     // oid
;    EETAG_NONE,           // read only
;    ACCESS_READONLY,      // access
;    PRECISION_NONE,       // precision
;    WIDGET_RICH_LABEL,  // widget
;    &stringParamType,     // type
;    &helpOutputModeStringParam  // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // DTS Help Text - Output Mode 2
; #ifdef DTS_UPMIX
; static StringParam helpOutputMode2StringParam =
; {
;    "",  // default value
;    240,                   // maximum length
;    getHelpOutputMode2,                 // get function
;    NULL,                 // set function
;    NULL                  // constraint
; };
; 
; Param helpOutputMode2Param =
; {
;    "",               // name
;    OID_HELP_OUTPUT_MODE_2,     // oid
;    EETAG_NONE,           // read only
;    ACCESS_READONLY,      // access
;    PRECISION_NONE,       // precision
;    WIDGET_RICH_LABEL,  // widget
;    &stringParamType,     // type
;    &helpOutputMode2StringParam  // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // DTS Help Text - LFE Mode
; #ifdef DTS_UPMIX
; static StringParam helpLfeModeStringParam =
; {
;    "",  // default value
;    240,                   // maximum length
;    getHelpLfeMode,                 // get function
;    NULL,                 // set function
;    NULL                  // constraint
; };
; 
; Param helpLfeModeParam =
; {
;    "",               // name
;    OID_HELP_LFE_MODE,     // oid
;    EETAG_NONE,           // read only
;    ACCESS_READONLY,      // access
;    PRECISION_NONE,       // precision
;    WIDGET_RICH_LABEL,  // widget
;    &stringParamType,     // type
;    &helpLfeModeStringParam  // type-specific content
; };
; #endif
; //===========================================================================//
; // DTS Help Text - Save
; #ifdef DTS_UPMIX
; static StringParam helpDtsSaveStringParam =
; {
;    "",  // default value
;    240,                   // maximum length
;    getHelpDtsSave,                 // get function
;    NULL,                 // set function
;    NULL                  // constraint
; };
; 
; Param helpDtsSaveParam =
; {
;    "",               // name
;    OID_HELP_DTS_SAVE,     // oid
;    EETAG_NONE,           // read only
;    ACCESS_READONLY,      // access
;    PRECISION_NONE,       // precision
;    WIDGET_RICH_LABEL,  // widget
;    &stringParamType,     // type
;    &helpDtsSaveStringParam  // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // Audio Routing Help Text - Audio Groups
; static StringParam helpAudioGroupsStringParam =
; {
;    "",  // default value
;    240,                   // maximum length
;    getHelpAudioGroups,                 // get function
;    NULL,                 // set function
;    NULL                  // constraint
; };
; 
; Param helpAudioGroupsParam =
; {
;    "",               // name
;    OID_HELP_AUDIO_GROUPS,     // oid
;    EETAG_NONE,           // read only
;    ACCESS_READONLY,      // access
;    PRECISION_NONE,       // precision
;    WIDGET_RICH_LABEL,  // widget
;    &stringParamType,     // type
;    &helpAudioGroupsStringParam  // type-specific content
; };
; 
; //===========================================================================//
; // Help Text - Dashboard Disabled
; static StringParam helpDashDisabledStringParam =
; {
;    "",  // default value
;    240,                   // maximum length
;    getHelpDashDisabled,                 // get function
;    NULL,                 // set function
;    NULL                  // constraint
; };
; 
; Param helpDashDisabledParam =
; {
;    "",               // name
;    OID_HELP_DASH_DISABLED,     // oid
;    EETAG_NONE,           // read only
;    ACCESS_READONLY,      // access
;    PRECISION_NONE,       // precision
;    WIDGET_RICH_LABEL,  // widget
;    &stringParamType,     // type
;    &helpDashDisabledStringParam  // type-specific content
; };
; 
; //===========================================================================//
; // Audio Help Text - Save
; static StringParam helpAudioSaveStringParam =
; {
;    "",  // default value
;    240,                   // maximum length
;    getHelpAudioSave,                 // get function
;    NULL,                 // set function
;    NULL                  // constraint
; };
; 
; Param helpAudioSaveParam =
; {
;    "",               // name
;    OID_HELP_AUDIO_SAVE,     // oid
;    EETAG_NONE,           // read only
;    ACCESS_READONLY,      // access
;    PRECISION_NONE,       // precision
;    WIDGET_RICH_LABEL,  // widget
;    &stringParamType,     // type
;    &helpAudioSaveStringParam  // type-specific content
; };
; 
; //===========================================================================//
; // DTS Multimerge Output Mode
; #ifdef DTS_MULTIMERGE
; static const NamedChoice dtsMmOutModeValues[] =
; {
;    {  0,  "In-Line" },
;    {  1,  "Bypass" },
; };
; 
; static IntConstraint dtsMmOutModeChoice = MAKE_INT_CHOICE(dtsMmOutModeValues);
; 
; static IntParam dtsMmOutModeIntParam =
; {
;    0,            // default value
;    getDtsMmOutMode,  // get function
;    setDtsMmOutMode,  // set function
;    &dtsMmOutModeChoice      // constraint
; };
; 
; Param dtsMmOutModeParam =
; {
;    "Output Mode",             // name
;    OID_DTS_MM_OUT_MODE,         // oid
;    OID_DTS_MM_OUT_MODE,         // EE tag 
;    ACCESS_READWRITE,        // access
;    PRECISION_NONE,          // precision
;    WIDGET_RADIO_HORIZONTAL, // widget
;    &intParamType,           // type
;    &dtsMmOutModeIntParam        // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // DTS Multimerge Upmix Lfe Cutoff
; #ifdef DTS_MULTIMERGE
; static const NamedChoice dtsMmUmLfeCutValues[] =
; {
;    {  0,  "0" },
;    {  1,  "60" },
;    {  2,  "80" },
;    {  3,  "100" },
;    {  4,  "120" },
;    {  5,  "140" },
; };
; 
; static IntConstraint dtsMmUmLfeCutChoice = MAKE_INT_CHOICE(dtsMmUmLfeCutValues);
; 
; static IntParam dtsMmUmLfeCutIntParam =
; {
;    0,            // default value
;    getDtsMmUmLfeCut,  // get function
;    setDtsMmUmLfeCut,  // set function
;    &dtsMmUmLfeCutChoice      // constraint
; };
; 
; Param dtsMmUmLfeCutParam =
; {
;    "Upmix LFE Cutoff (Hz)",             // name
;    OID_DTS_MM_UM_LFE_CUT,         // oid
;    OID_DTS_MM_UM_LFE_CUT,         // EE tag 
;    ACCESS_READWRITE,        // access
;    PRECISION_NONE,          // precision
;    WIDGET_COMBO_BOX, // widget
;    &intParamType,           // type
;    &dtsMmUmLfeCutIntParam        // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // DTS Multimerge Downmix Lfe Cutoff
; #ifdef DTS_MULTIMERGE
; static const NamedChoice dtsMmDmLfeCutValues[] =
; {
;    {  0,  "0" },
;    {  1,  "60" },
;    {  2,  "80" },
;    {  3,  "100" },
;    {  4,  "120" },
;    {  5,  "140" },
; };
; 
; static IntConstraint dtsMmDmLfeCutChoice = MAKE_INT_CHOICE(dtsMmDmLfeCutValues);
; 
; static IntParam dtsMmDmLfeCutIntParam =
; {
;    0,            // default value
;    getDtsMmDmLfeCut,  // get function
;    setDtsMmDmLfeCut,  // set function
;    &dtsMmDmLfeCutChoice      // constraint
; };
; 
; Param dtsMmDmLfeCutParam =
; {
;    "Downmix LFE Cutoff (Hz)",             // name
;    OID_DTS_MM_DM_LFE_CUT,         // oid
;    OID_DTS_MM_DM_LFE_CUT,         // EE tag 
;    ACCESS_READWRITE,        // access
;    PRECISION_NONE,          // precision
;    WIDGET_COMBO_BOX, // widget
;    &intParamType,           // type
;    &dtsMmDmLfeCutIntParam        // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // Save DTS Multimerge Settings
; #ifdef DTS_MULTIMERGE
; static const NamedChoice dtsMmSaveValues[] =
; {
;    {  0,   "Save" },
;    {  1,   "Save" },
; };
; 
; static IntConstraint dtsMmSaveChoice = MAKE_INT_CHOICE(dtsMmSaveValues);
; 
; static IntParam dtsMmSaveIntParam =
; {
;    0,        // default value
;    NULL,         // get function
;    setDtsMmSave,         // set function
;    &dtsMmSaveChoice         // constraint
; };
; 
; Param dtsMmSaveParam =
; {
;    "Multi-Merge Settings",        // name
;    OID_DTS_MM_SAVE_SET,    // oid
;    EETAG_NONE,          // tag
;    ACCESS_READWRITE,    // access
;    PRECISION_NONE,      // precision
;    WIDGET_BUTTON_PROMPT,// widget
;    &intParamType,       // type
;    &dtsMmSaveIntParam // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // DTS MM Help Text - Output Mode
; #ifdef DTS_MULTIMERGE
; static StringParam helpMmOutputModeStringParam =
; {
;    "",  // default value
;    240,                   // maximum length
;    getHelpMmOutputMode,  // get function
;    NULL,                 // set function
;    NULL                  // constraint
; };
; 
; Param helpMmOutputModeParam =
; {
;    "",               // name
;    OID_HELP_MM_OUTPUT_MODE,     // oid
;    EETAG_NONE,           // read only
;    ACCESS_READONLY,      // access
;    PRECISION_NONE,       // precision
;    WIDGET_RICH_LABEL,  // widget
;    &stringParamType,     // type
;    &helpMmOutputModeStringParam  // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // DTS MM Help Text - Upmix Lfe Cutoff
; #ifdef DTS_MULTIMERGE
; static StringParam helpMmUmLfeCutStringParam =
; {
;    "",  // default value
;    240,                   // maximum length
;    getHelpMmUmLfeCut,  // get function
;    NULL,                 // set function
;    NULL                  // constraint
; };
; 
; Param helpMmUmLfeCutParam =
; {
;    "",               // name
;    OID_HELP_MM_UM_LFE_CUT,     // oid
;    EETAG_NONE,           // read only
;    ACCESS_READONLY,      // access
;    PRECISION_NONE,       // precision
;    WIDGET_RICH_LABEL,  // widget
;    &stringParamType,     // type
;    &helpMmUmLfeCutStringParam  // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // DTS MM Help Text - Downmix Lfe Cutoff
; #ifdef DTS_MULTIMERGE
; static StringParam helpMmDmLfeCutStringParam =
; {
;    "",  // default value
;    240,                   // maximum length
;    getHelpMmDmLfeCut,  // get function
;    NULL,                 // set function
;    NULL                  // constraint
; };
; 
; Param helpMmDmLfeCutParam =
; {
;    "",               // name
;    OID_HELP_MM_DM_LFE_CUT,     // oid
;    EETAG_NONE,           // read only
;    ACCESS_READONLY,      // access
;    PRECISION_NONE,       // precision
;    WIDGET_RICH_LABEL,  // widget
;    &stringParamType,     // type
;    &helpMmDmLfeCutStringParam  // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // DTS MM Help Text - Save Button
; #ifdef DTS_MULTIMERGE
; static StringParam helpDtsMmSaveStringParam =
; {
;    "",  // default value
;    240,                   // maximum length
;    getHelpDtsMmSave,  // get function
;    NULL,                 // set function
;    NULL                  // constraint
; };
; 
; Param helpDtsMmSaveParam =
; {
;    "",               // name
;    OID_HELP_DTS_MM_SAVE,     // oid
;    EETAG_NONE,           // read only
;    ACCESS_READONLY,      // access
;    PRECISION_NONE,       // precision
;    WIDGET_RICH_LABEL,  // widget
;    &stringParamType,     // type
;    &helpDtsMmSaveStringParam  // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // Swap C/LFE
; #ifdef AUDIO_SWAP
; static const NamedChoice swapCLfeValues[] =
; {
;    {  0,  "C/LFE" },
;    {  1,  "LFE/C" },
; };
; 
; static IntConstraint swapCLfeChoice = MAKE_INT_CHOICE(swapCLfeValues);
; 
; static IntParam swapCLfeIntParam =
; {
;    0,            // default value
;    getSwapCLfe,  // get function
;    setSwapCLfe,  // set function
;    &swapCLfeChoice      // constraint
; };
; 
; Param swapCLfeParam =
; {
;    "Swap C and LFE",             // name
;    OID_C_LFE_SWAP,         // oid
;    OID_C_LFE_SWAP,         // EE tag 
;    ACCESS_READWRITE,        // access
;    PRECISION_NONE,          // precision
;    WIDGET_RADIO_HORIZONTAL, // widget
;    &intParamType,           // type
;    &swapCLfeIntParam        // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // DTS Multimerge Input Source
; #ifdef DTS_MULTIMERGE
; static const NamedChoice dtsMmInSourceValues[] =
; {
;    {  0,  "AES1~AES3 (Auto)" },
;    {  1,  "AES4 (Upmix)" },
; };
; 
; static IntConstraint dtsMmInSourceChoice = MAKE_INT_CHOICE(dtsMmInSourceValues);
; 
; static IntParam dtsMmInSourceIntParam =
; {
;    0,            // default value
;    getDtsMmInSource,  // get function
;    setDtsMmInSource,  // set function
;    &dtsMmInSourceChoice      // constraint
; };
; 
; Param dtsMmInSourceParam =
; {
;    "Input Source (Mode)",             // name
;    OID_DTS_MM_IN_SOURCE,         // oid
;    OID_DTS_MM_IN_SOURCE,         // EE tag 
;    ACCESS_READWRITE,        // access
;    PRECISION_NONE,          // precision
;    WIDGET_RADIO_HORIZONTAL, // widget
;    &intParamType,           // type
;    &dtsMmInSourceIntParam        // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // DTS MM Help Text - Input Source
; #ifdef DTS_MULTIMERGE
; static StringParam helpMmInSourceStringParam =
; {
;    "",  // default value
;    240,                   // maximum length
;    getHelpMmInSource,  // get function
;    NULL,                 // set function
;    NULL                  // constraint
; };
; 
; Param helpMmInSourceParam =
; {
;    "",               // name
;    OID_HELP_MM_IN_SOURCE,     // oid
;    EETAG_NONE,           // read only
;    ACCESS_READONLY,      // access
;    PRECISION_NONE,       // precision
;    WIDGET_RICH_LABEL,  // widget
;    &stringParamType,     // type
;    &helpMmInSourceStringParam  // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // Save DTS NLC Settings
; #ifdef DTS_NLC
; static const NamedChoice dtsNlcSaveValues[] =
; {
;    {  0,   "Save" },
;    {  1,   "Save" },
; };
; 
; static IntConstraint dtsNlcSaveChoice = MAKE_INT_CHOICE(dtsNlcSaveValues);
; 
; static IntParam dtsNlcSaveIntParam =
; {
;    0,        // default value
;    NULL,         // get function
;    setDtsNlcSave,         // set function
;    &dtsNlcSaveChoice         // constraint
; };
; 
; Param dtsNlcSaveParam =
; {
;    "NLC Settings",        // name
;    OID_DTS_NLC_SAVE_SET,    // oid
;    EETAG_NONE,          // tag
;    ACCESS_READWRITE,    // access
;    PRECISION_NONE,      // precision
;    WIDGET_BUTTON_PROMPT,// widget
;    &intParamType,       // type
;    &dtsNlcSaveIntParam // type-specific content
; };
; #endif
; 
; 
; //===========================================================================//
; // DTS NLC Preset
; #ifdef DTS_NLC
; static const NamedChoice dtsNlcPresetValues[] =
; {
;    {  0,  "Light"        },
;    {  1,  "Medium"       },
;    {  2,  "Aggressive"   },
;    {  3,  "User"		 },
; };
; 
; static IntConstraint dtsNlcPresetChoice = MAKE_INT_CHOICE(dtsNlcPresetValues);
; 
; static IntParam dtsNlcPresetIntParam =
; {
;    0,            // default value
;    getDtsNlcPreset,  // get function
;    setDtsNlcPreset,  // set function
;    &dtsNlcPresetChoice      // constraint
; };
; 
; Param dtsNlcPresetParam =
; {
;    "Preset",             // name
;    OID_DTS_NLC_PRESET,         // oid
;    OID_DTS_NLC_PRESET,         // EE tag 
;    ACCESS_READWRITE,        // access
;    PRECISION_NONE,          // precision
;    WIDGET_COMBO_BOX, // widget
;    &intParamType,           // type
;    &dtsNlcPresetIntParam        // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // DTS NLC Target Level
; #ifdef DTS_NLC
; static const int nlcTargetLevelValues[] =
; {
;      0, 40, //value min, max
;    -40,  0, //display min, max
; };
; 
; static IntConstraint nlcTargetLevelRange = MAKE_INT_RANGE(nlcTargetLevelValues);
; 
; static IntParam nlcTargetLevelIntParam =
; {
;    0,            // default value
;    getNlcTargetLevel,  // get function
;    setNlcTargetLevel,  // set function
;    &nlcTargetLevelRange      // constraint
; };
; 
; Param nlcTargetLevelParam =
; {
;    "Target Level (db)",             // name
;    OID_NLC_TARGET_LEVEL,         // oid
;    OID_NLC_TARGET_LEVEL,         // EE tag 
;    ACCESS_READWRITE,        // access
;    PRECISION_NONE,          // precision
;    WIDGET_SLIDER_HORIZONTAL, // widget
;    &intParamType,           // type
;    &nlcTargetLevelIntParam        // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // DTS NLC Output Mode
; #ifdef DTS_NLC
; static const NamedChoice nlcOutputModeValues[] =
; {
;    {  0,  "In-line"        },
;    {  1,  "Bypass"        },
; };
; 
; static IntConstraint nlcOutputModeChoice = MAKE_INT_CHOICE(nlcOutputModeValues);
; 
; static IntParam nlcOutputModeIntParam =
; {
;    0,            // default value
;    getNlcOutputMode,  // get function
;    setNlcOutputMode,  // set function
;    &nlcOutputModeChoice      // constraint
; };
; 
; Param nlcOutputModeParam =
; {
;    "Output Mode",             // name
;    OID_NLC_OUTPUT_MODE,         // oid
;    OID_NLC_OUTPUT_MODE,         // EE tag 
;    ACCESS_READWRITE,        // access
;    PRECISION_NONE,          // precision
;    WIDGET_RADIO_HORIZONTAL, // widget
;    &intParamType,           // type
;    &nlcOutputModeIntParam        // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // DTS NLC Aux Output Mode
; #ifdef DTS_NLC
; static const NamedChoice nlcAuxOutputModeValues[] =
; {
;    {  0,  "In-line"        },
;    {  1,  "Bypass"         },
; };
; 
; static IntConstraint nlcAuxOutputModeChoice = MAKE_INT_CHOICE(nlcAuxOutputModeValues);
; 
; static IntParam nlcAuxOutputModeIntParam =
; {
;    0,            // default value
;    getNlcAuxOutputMode,  // get function
;    setNlcAuxOutputMode,  // set function
;    &nlcAuxOutputModeChoice      // constraint
; };
; 
; Param nlcAuxOutputModeParam =
; {
;    "Aux Output Mode",             // name
;    OID_NLC_AUX_OUT_MODE,         // oid
;    OID_NLC_AUX_OUT_MODE,         // EE tag 
;    ACCESS_READWRITE,        // access
;    PRECISION_NONE,          // precision
;    WIDGET_RADIO_HORIZONTAL, // widget
;    &intParamType,           // type
;    &nlcAuxOutputModeIntParam        // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // Info Page
; /*static StringParam infoPageStringParam =
; {
;    "INFO",  // default value
;    10,                   // maximum length
;    NULL,                 // get function
;    NULL,                 // set function
;    NULL                  // constraint
; };
; 
; Param infoPageParam =
; {
;    "",               // name
;    OID_INFO_PAGE,     // oid
;    EETAG_NONE,           // read only
;    ACCESS_READONLY,      // access
;    PRECISION_NONE,       // precision
;    WIDGET_PAGE_TAB,  // widget
;    &stringParamType,     // type
;    &infoPageStringParam  // type-specific content
; };*/
; 
; //===========================================================================//
; // DTS NLC In Short Average
; #ifdef DTS_NLC
; 
; static IntParam nlcInShortAvgIntParam =
; {
;    0,            // default value
;    getNlcInShortAvg,  // get function
;    NULL,  // set function
;    NULL      // constraint
; };
; 
; Param nlcInShortAvgParam =
; {
;    "Short Average",             // name
;    OID_NLC_IN_SHORT_AVG,         // oid
;    EETAG_NONE,         // EE tag 
;    ACCESS_READONLY,        // access
;    PRECISION_NONE,          // precision
;    WIDGET_DEFAULT, // widget
;    &intParamType,           // type
;    &nlcInShortAvgIntParam        // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // DTS NLC In True Peak
; #ifdef DTS_NLC
; 
; static IntParam nlcInTruePeakIntParam =
; {
;    0,            // default value
;    getNlcInTruePeak,  // get function
;    NULL,  // set function
;    NULL      // constraint
; };
; 
; Param nlcInTruePeakParam =
; {
;    "True Peak",             // name
;    OID_NLC_IN_TRUE_PEAK,         // oid
;    EETAG_NONE,         // EE tag 
;    ACCESS_READONLY,        // access
;    PRECISION_NONE,          // precision
;    WIDGET_DEFAULT, // widget
;    &intParamType,           // type
;    &nlcInTruePeakIntParam        // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // DTS NLC Aux In Short Average
; /*#ifdef DTS_NLC
; 
; static IntParam nlcAuxInShortAvgIntParam =
; {
;    0,            // default value
;    getNlcAuxInShortAvg,  // get function
;    NULL,  // set function
;    NULL      // constraint
; };
; 
; Param nlcAuxInShortAvgParam =
; {
;    "Aux Input Short Average",             // name
;    OID_NLC_AUX_IN_AVG,         // oid
;    EETAG_NONE,         // EE tag 
;    ACCESS_READONLY,        // access
;    PRECISION_NONE,          // precision
;    WIDGET_DEFAULT, // widget
;    &intParamType,           // type
;    &nlcAuxInShortAvgIntParam        // type-specific content
; };
; #endif*/
; 
; //===========================================================================//
; // DTS NLC Aux In True Peak
; /*#ifdef DTS_NLC
; 
; static IntParam nlcAuxInTruePeakIntParam =
; {
;    0,            // default value
;    getNlcAuxInTruePeak,  // get function
;    NULL,  // set function
;    NULL      // constraint
; };
; 
; Param nlcAuxInTruePeakParam =
; {
;    "Aux Input True Peak",             // name
;    OID_NLC_AUX_IN_PEAK,         // oid
;    EETAG_NONE,         // EE tag 
;    ACCESS_READONLY,        // access
;    PRECISION_NONE,          // precision
;    WIDGET_DEFAULT, // widget
;    &intParamType,           // type
;    &nlcAuxInTruePeakIntParam        // type-specific content
; };
; #endif*/
; 
; //===========================================================================//
; // DTS NLC Out Short Average
; #ifdef DTS_NLC
; 
; static IntParam nlcOutShortAvgIntArrayParam =
; {
;    0,            // default value
;    getNlcOutShortAvg,  // get function
;    NULL,  // set function
;    NULL      // constraint
; };
; 
; Param nlcOutShortAvgParam =
; {
;    "Short Average",             // name
;    OID_NLC_OUT_SHORT_AVG,         // oid
;    EETAG_NONE,         // EE tag 
;    ACCESS_READONLY,        // access
;    PRECISION_NONE,          // precision
;    WIDGET_DEFAULT, // widget
;    &intParamType,           // type
;    &nlcOutShortAvgIntArrayParam        // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // DTS NLC Out True Peak
; #ifdef DTS_NLC
; 
; static IntParam nlcOutTruePeakIntParam =
; {
;    0,            // default value
;    getNlcOutTruePeak,  // get function
;    NULL,  // set function
;    NULL      // constraint
; };
; 
; Param nlcOutTruePeakParam =
; {
;    "True Peak",             // name
;    OID_NLC_OUT_TRUE_PEAK,         // oid
;    EETAG_NONE,         // EE tag 
;    ACCESS_READONLY,        // access
;    PRECISION_NONE,          // precision
;    WIDGET_DEFAULT, // widget
;    &intParamType,           // type
;    &nlcOutTruePeakIntParam        // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // DTS NLC Out Correction
; #ifdef DTS_NLC
; 
; static IntParam nlcOutCorrectionIntParam =
; {
;    0,            // default value
;    getNlcOutCorrection,  // get function
;    NULL,  // set function
;    NULL      // constraint
; };
; 
; Param nlcOutCorrectionParam =
; {
;    "Correction",             // name
;    OID_NLC_OUT_CORRECTION,         // oid
;    EETAG_NONE,         // EE tag 
;    ACCESS_READONLY,        // access
;    PRECISION_NONE,          // precision
;    WIDGET_DEFAULT, // widget
;    &intParamType,           // type
;    &nlcOutCorrectionIntParam        // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // DTS NLC Out Compression
; #ifdef DTS_NLC
; 
; static IntParam nlcOutCompressionIntParam =
; {
;    0,            // default value
;    getNlcOutCompression,  // get function
;    NULL,  // set function
;    NULL      // constraint
; };
; 
; Param nlcOutCompressionParam =
; {
;    "Compression",             // name
;    OID_NLC_OUT_COMPRESSION,         // oid
;    EETAG_NONE,         // EE tag 
;    ACCESS_READONLY,        // access
;    PRECISION_NONE,          // precision
;    WIDGET_DEFAULT, // widget
;    &intParamType,           // type
;    &nlcOutCompressionIntParam        // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // DTS NLC Aux Out Short Average
; /*#ifdef DTS_NLC
; 
; static IntParam nlcAuxOutShortAvgIntParam =
; {
;    0,            // default value
;    getNlcAuxOutShortAvg,  // get function
;    NULL,  // set function
;    NULL      // constraint
; };
; 
; Param nlcAuxOutShortAvgParam =
; {
;    "Aux Output Short Average",             // name
;    OID_NLC_AUX_OUT_AVG,         // oid
;    EETAG_NONE,         // EE tag 
;    ACCESS_READONLY,        // access
;    PRECISION_NONE,          // precision
;    WIDGET_DEFAULT, // widget
;    &intParamType,           // type
;    &nlcAuxOutShortAvgIntParam        // type-specific content
; };
; #endif*/
; 
; //===========================================================================//
; // DTS NLC Aux Out True Peak
; /*#ifdef DTS_NLC
; 
; static IntParam nlcAuxOutTruePeakIntParam =
; {
;    0,            // default value
;    getNlcAuxOutTruePeak,  // get function
;    NULL,  // set function
;    NULL      // constraint
; };
; 
; Param nlcAuxOutTruePeakParam =
; {
;    "Aux Output True Peak",             // name
;    OID_NLC_AUX_OUT_PEAK,         // oid
;    EETAG_NONE,         // EE tag 
;    ACCESS_READONLY,        // access
;    PRECISION_NONE,          // precision
;    WIDGET_DEFAULT, // widget
;    &intParamType,           // type
;    &nlcAuxOutTruePeakIntParam        // type-specific content
; };
; #endif*/
; 
; //===========================================================================//
; // DTS NLC Aux Out Correction
; /*#ifdef DTS_NLC
; 
; static IntParam nlcAuxOutCorrectionIntParam =
; {
;    0,            // default value
;    getNlcAuxOutCorrection,  // get function
;    NULL,  // set function
;    NULL      // constraint
; };
; 
; Param nlcAuxOutCorrectionParam =
; {
;    "Aux Output Correction",             // name
;    OID_NLC_AUX_OUT_CORR,         // oid
;    EETAG_NONE,         // EE tag 
;    ACCESS_READONLY,        // access
;    PRECISION_NONE,          // precision
;    WIDGET_DEFAULT, // widget
;    &intParamType,           // type
;    &nlcAuxOutCorrectionIntParam        // type-specific content
; };
; #endif*/
; 
; //===========================================================================//
; // DTS NLC Aux Out Compression
; /*#ifdef DTS_NLC
; 
; static IntParam nlcAuxOutCompressionIntParam =
; {
;    0,            // default value
;    getNlcAuxOutCompression,  // get function
;    NULL,  // set function
;    NULL      // constraint
; };
; 
; Param nlcAuxOutCompressionParam =
; {
;    "Aux Output Compression",             // name
;    OID_NLC_AUX_OUT_COMP,         // oid
;    EETAG_NONE,         // EE tag 
;    ACCESS_READONLY,        // access
;    PRECISION_NONE,          // precision
;    WIDGET_DEFAULT, // widget
;    &intParamType,           // type
;    &nlcAuxOutCompressionIntParam        // type-specific content
; };
; #endif*/
; 
; //===========================================================================//
; // nlc output array header horizontal
; #ifdef DTS_NLC
; static const NamedChoice nlcOutHeaderValues[] =
; {
;    {  0, "5.1 Output"  },
;    {  1, "Aux Output"  },
; };
; 
; static IntConstraint nlcOutHeaderChoice = MAKE_INT_CHOICE(nlcOutHeaderValues);
; 
; static int getNlcOutHeader(int ix) { return ix; }
	.dbline 2157
	.dbline -2
L67:
	.dbline 0 ; func end
	ret
	.dbsym r ix 16 I
	.dbend
	.area lit(rom, con, rel)
_nlcOutHeaderIntArrayParam:
	.word 0
	.byte 2
	.word 0
	.word PL_getNlcOutHeader
	.word 0
	.word _nlcOutHeaderChoice
	.dbstruct 0 11 sIntArray
	.dbfield 0 dval I
	.dbfield 2 length c
	.dbfield 3 getIndex pfI
	.dbfield 5 get pfI
	.dbfield 7 set pfV
	.dbfield 9 constraint pkS[sIntConstraint]
	.dbend
	.dbsym s nlcOutHeaderIntArrayParam _nlcOutHeaderIntArrayParam kS[sIntArray]
_nlcOutHeaderParam::
	.word L40
	.word 2593
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 16
	.word _intArrayType
	.word _nlcOutHeaderIntArrayParam
	.dbsym e nlcOutHeaderParam _nlcOutHeaderParam kS[sParam]
_nlcInHeaderValues:
	.word 0
	.word L68
	.word 1
	.word L69
	.dbsym s nlcInHeaderValues _nlcInHeaderValues A[8:2]kS[.2]
_nlcInHeaderChoice:
	.word _intChoiceType
	.word 2
	.word _nlcInHeaderValues
	.dbsym s nlcInHeaderChoice _nlcInHeaderChoice kS[sIntConstraint]
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\M62053Gnlc\ATMEL\M6205\application\dbparams.c
	.dbfunc s getNlcInHeader _getNlcInHeader fI
;             ix -> R16,R17
	.even
_getNlcInHeader:
	.dbline -1
	.dbline 2192
; static IntArray nlcOutHeaderIntArrayParam = 
; {
;    0,                   // default value
;    2,                   // number of elements
;    NULL,                // get current index
;    getNlcOutHeader,      			// get function
;    NULL,                // set function
;    &nlcOutHeaderChoice     // constraint
; };
; 
; Param nlcOutHeaderParam =
; {
;    "",           // name
;    OID_NLC_OUT_HEADER,      // oid
;    EETAG_NONE,          // tag
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_ARRAY_HEADER_HORIZONTAL, // widget
;    &intArrayType,       // type
;    &nlcOutHeaderIntArrayParam    // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // nlc input array header horizontal
; #ifdef DTS_NLC
; static const NamedChoice nlcInHeaderValues[] =
; {
;    {  0, "5.1 Input"  },
;    {  1, "Aux Input"  },
; };
; 
; static IntConstraint nlcInHeaderChoice = MAKE_INT_CHOICE(nlcInHeaderValues);
; 
; static int getNlcInHeader(int ix) { return ix; }
	.dbline 2192
	.dbline -2
L70:
	.dbline 0 ; func end
	ret
	.dbsym r ix 16 I
	.dbend
	.area lit(rom, con, rel)
_nlcInHeaderIntArrayParam:
	.word 0
	.byte 2
	.word 0
	.word PL_getNlcInHeader
	.word 0
	.word _nlcInHeaderChoice
	.dbsym s nlcInHeaderIntArrayParam _nlcInHeaderIntArrayParam kS[sIntArray]
_nlcInHeaderParam::
	.word L40
	.word 2594
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 16
	.word _intArrayType
	.word _nlcInHeaderIntArrayParam
	.dbsym e nlcInHeaderParam _nlcInHeaderParam kS[sParam]
_nlcUserCorrectionRatioValues:
	.word 0
	.word 100
	.word 0
	.word 1
	.dbsym s nlcUserCorrectionRatioValues _nlcUserCorrectionRatioValues A[8:4]kI
_nlcUserCorrectionRatioRange:
	.word _intRangeType
	.word 4
	.word _nlcUserCorrectionRatioValues
	.dbsym s nlcUserCorrectionRatioRange _nlcUserCorrectionRatioRange kS[sIntConstraint]
_nlcUserCorrectionRatioIntParam:
	.word 80
	.word PL_getNlcUserCorrectionRatio
	.word PL_setNlcUserCorrectionRatio
	.word _nlcUserCorrectionRatioRange
	.dbsym s nlcUserCorrectionRatioIntParam _nlcUserCorrectionRatioIntParam kS[sIntParam]
_nlcUserCorrectionRatioParam::
	.word L71
	.word 3938
	.word 3938
	.word PL_parAccessReadWrite
	.byte 2
	.byte 3
	.word _intParamType
	.word _nlcUserCorrectionRatioIntParam
	.dbsym e nlcUserCorrectionRatioParam _nlcUserCorrectionRatioParam kS[sParam]
_nlcUserUpperThresholdValues:
	.word 0
	.word 20
	.word 0
	.word 20
	.dbsym s nlcUserUpperThresholdValues _nlcUserUpperThresholdValues A[8:4]kI
_nlcUserUpperThresholdRange:
	.word _intRangeType
	.word 4
	.word _nlcUserUpperThresholdValues
	.dbsym s nlcUserUpperThresholdRange _nlcUserUpperThresholdRange kS[sIntConstraint]
_nlcUserUpperThresholdIntParam:
	.word 0
	.word PL_getNlcUserUpperThreshold
	.word PL_setNlcUserUpperThreshold
	.word _nlcUserUpperThresholdRange
	.dbsym s nlcUserUpperThresholdIntParam _nlcUserUpperThresholdIntParam kS[sIntParam]
_nlcUserUpperThresholdParam::
	.word L72
	.word 3939
	.word 3939
	.word PL_parAccessReadWrite
	.byte 0
	.byte 3
	.word _intParamType
	.word _nlcUserUpperThresholdIntParam
	.dbsym e nlcUserUpperThresholdParam _nlcUserUpperThresholdParam kS[sParam]
_nlcUserLowerThresholdValues:
	.word 0
	.word 20
	.word 0
	.word 20
	.dbsym s nlcUserLowerThresholdValues _nlcUserLowerThresholdValues A[8:4]kI
_nlcUserLowerThresholdRange:
	.word _intRangeType
	.word 4
	.word _nlcUserLowerThresholdValues
	.dbsym s nlcUserLowerThresholdRange _nlcUserLowerThresholdRange kS[sIntConstraint]
_nlcUserLowerThresholdIntParam:
	.word 0
	.word PL_getNlcUserLowerThreshold
	.word PL_setNlcUserLowerThreshold
	.word _nlcUserLowerThresholdRange
	.dbsym s nlcUserLowerThresholdIntParam _nlcUserLowerThresholdIntParam kS[sIntParam]
_nlcUserLowerThresholdParam::
	.word L73
	.word 3940
	.word 3940
	.word PL_parAccessReadWrite
	.byte 0
	.byte 3
	.word _intParamType
	.word _nlcUserLowerThresholdIntParam
	.dbsym e nlcUserLowerThresholdParam _nlcUserLowerThresholdParam kS[sParam]
_nlcUserDeadBandValues:
	.word 0
	.word 20
	.word 0
	.word 10
	.dbsym s nlcUserDeadBandValues _nlcUserDeadBandValues A[8:4]kI
_nlcUserDeadBandRange:
	.word _intRangeType
	.word 4
	.word _nlcUserDeadBandValues
	.dbsym s nlcUserDeadBandRange _nlcUserDeadBandRange kS[sIntConstraint]
_nlcUserDeadBandIntParam:
	.word 12
	.word PL_getNlcUserDeadBand
	.word PL_setNlcUserDeadBand
	.word _nlcUserDeadBandRange
	.dbsym s nlcUserDeadBandIntParam _nlcUserDeadBandIntParam kS[sIntParam]
_nlcUserDeadBandParam::
	.word L74
	.word 3941
	.word 3941
	.word PL_parAccessReadWrite
	.byte 1
	.byte 3
	.word _intParamType
	.word _nlcUserDeadBandIntParam
	.dbsym e nlcUserDeadBandParam _nlcUserDeadBandParam kS[sParam]
_nlcUserNoiseFloorValues:
	.word 0
	.word 60
	.word -80
	.word -20
	.dbsym s nlcUserNoiseFloorValues _nlcUserNoiseFloorValues A[8:4]kI
_nlcUserNoiseFloorRange:
	.word _intRangeType
	.word 4
	.word _nlcUserNoiseFloorValues
	.dbsym s nlcUserNoiseFloorRange _nlcUserNoiseFloorRange kS[sIntConstraint]
_nlcUserNoiseFloorIntParam:
	.word 30
	.word PL_getNlcUserNoiseFloor
	.word PL_setNlcUserNoiseFloor
	.word _nlcUserNoiseFloorRange
	.dbsym s nlcUserNoiseFloorIntParam _nlcUserNoiseFloorIntParam kS[sIntParam]
_nlcUserNoiseFloorParam::
	.word L75
	.word 3942
	.word 3942
	.word PL_parAccessReadWrite
	.byte 0
	.byte 3
	.word _intParamType
	.word _nlcUserNoiseFloorIntParam
	.dbsym e nlcUserNoiseFloorParam _nlcUserNoiseFloorParam kS[sParam]
_nlcUserAttackRiseValues:
	.word 5
	.word 150
	.word 5
	.word 150
	.dbsym s nlcUserAttackRiseValues _nlcUserAttackRiseValues A[8:4]kI
_nlcUserAttackRiseRange:
	.word _intRangeType
	.word 4
	.word _nlcUserAttackRiseValues
	.dbsym s nlcUserAttackRiseRange _nlcUserAttackRiseRange kS[sIntConstraint]
_nlcUserAttackRiseIntParam:
	.word 50
	.word PL_getNlcUserAttackRise
	.word PL_setNlcUserAttackRise
	.word _nlcUserAttackRiseRange
	.dbsym s nlcUserAttackRiseIntParam _nlcUserAttackRiseIntParam kS[sIntParam]
_nlcUserAttackRiseParam::
	.word L76
	.word 3943
	.word 3943
	.word PL_parAccessReadWrite
	.byte 0
	.byte 3
	.word _intParamType
	.word _nlcUserAttackRiseIntParam
	.dbsym e nlcUserAttackRiseParam _nlcUserAttackRiseParam kS[sParam]
_nlcUserReleaseFallValues:
	.word 20
	.word 500
	.word 20
	.word 500
	.dbsym s nlcUserReleaseFallValues _nlcUserReleaseFallValues A[8:4]kI
_nlcUserReleaseFallRange:
	.word _intRangeType
	.word 4
	.word _nlcUserReleaseFallValues
	.dbsym s nlcUserReleaseFallRange _nlcUserReleaseFallRange kS[sIntConstraint]
_nlcUserReleaseFallIntParam:
	.word 220
	.word PL_getNlcUserReleaseFall
	.word PL_setNlcUserReleaseFall
	.word _nlcUserReleaseFallRange
	.dbsym s nlcUserReleaseFallIntParam _nlcUserReleaseFallIntParam kS[sIntParam]
_nlcUserReleaseFallParam::
	.word L77
	.word 3944
	.word 3944
	.word PL_parAccessReadWrite
	.byte 0
	.byte 3
	.word _intParamType
	.word _nlcUserReleaseFallIntParam
	.dbsym e nlcUserReleaseFallParam _nlcUserReleaseFallParam kS[sParam]
_nlcUserFrequencyShapingValues:
	.word 0
	.word 100
	.word 0
	.word 1
	.dbsym s nlcUserFrequencyShapingValues _nlcUserFrequencyShapingValues A[8:4]kI
_nlcUserFrequencyShapingRange:
	.word _intRangeType
	.word 4
	.word _nlcUserFrequencyShapingValues
	.dbsym s nlcUserFrequencyShapingRange _nlcUserFrequencyShapingRange kS[sIntConstraint]
_nlcUserFrequencyShapingIntParam:
	.word 0
	.word PL_getNlcUserFrequencyShaping
	.word PL_setNlcUserFrequencyShaping
	.word _nlcUserFrequencyShapingRange
	.dbsym s nlcUserFrequencyShapingIntParam _nlcUserFrequencyShapingIntParam kS[sIntParam]
_nlcUserFrequencyShapingParam::
	.word L78
	.word 3945
	.word 3945
	.word PL_parAccessReadWrite
	.byte 2
	.byte 3
	.word _intParamType
	.word _nlcUserFrequencyShapingIntParam
	.dbsym e nlcUserFrequencyShapingParam _nlcUserFrequencyShapingParam kS[sParam]
_nlcUserCompressorThresholdValues:
	.word 0
	.word 16
	.word 0
	.word 16
	.dbsym s nlcUserCompressorThresholdValues _nlcUserCompressorThresholdValues A[8:4]kI
_nlcUserCompressorThresholdRange:
	.word _intRangeType
	.word 4
	.word _nlcUserCompressorThresholdValues
	.dbsym s nlcUserCompressorThresholdRange _nlcUserCompressorThresholdRange kS[sIntConstraint]
_nlcUserCompressorThresholdIntParam:
	.word 5
	.word PL_getNlcUserCompressorThreshold
	.word PL_setNlcUserCompressorThreshold
	.word _nlcUserCompressorThresholdRange
	.dbsym s nlcUserCompressorThresholdIntParam _nlcUserCompressorThresholdIntParam kS[sIntParam]
_nlcUserCompressorThresholdParam::
	.word L79
	.word 3952
	.word 3952
	.word PL_parAccessReadWrite
	.byte 0
	.byte 3
	.word _intParamType
	.word _nlcUserCompressorThresholdIntParam
	.dbsym e nlcUserCompressorThresholdParam _nlcUserCompressorThresholdParam kS[sParam]
_nlcUserCompressorRatioValues:
	.word 0
	.word 100
	.word 0
	.word 1
	.dbsym s nlcUserCompressorRatioValues _nlcUserCompressorRatioValues A[8:4]kI
_nlcUserCompressorRatioRange:
	.word _intRangeType
	.word 4
	.word _nlcUserCompressorRatioValues
	.dbsym s nlcUserCompressorRatioRange _nlcUserCompressorRatioRange kS[sIntConstraint]
_nlcUserCompressorRatioIntParam:
	.word 50
	.word PL_getNlcUserCompressorRatio
	.word PL_setNlcUserCompressorRatio
	.word _nlcUserCompressorRatioRange
	.dbsym s nlcUserCompressorRatioIntParam _nlcUserCompressorRatioIntParam kS[sIntParam]
_nlcUserCompressorRatioParam::
	.word L80
	.word 3953
	.word 3953
	.word PL_parAccessReadWrite
	.byte 2
	.byte 3
	.word _intParamType
	.word _nlcUserCompressorRatioIntParam
	.dbsym e nlcUserCompressorRatioParam _nlcUserCompressorRatioParam kS[sParam]
_nlcUserSaveValues:
	.word 0
	.word L25
	.word 1
	.word L25
	.dbsym s nlcUserSaveValues _nlcUserSaveValues A[8:2]kS[.2]
_nlcUserSaveChoice:
	.word _intChoiceType
	.word 2
	.word _nlcUserSaveValues
	.dbsym s nlcUserSaveChoice _nlcUserSaveChoice kS[sIntConstraint]
_nlcUserSaveIntParam:
	.word 0
	.word 0
	.word PL_setNlcUserSave
	.word _nlcUserSaveChoice
	.dbsym s nlcUserSaveIntParam _nlcUserSaveIntParam kS[sIntParam]
_nlcUserSaveParam::
	.word L81
	.word 3955
	.word 0
	.word PL_parAccessReadWrite
	.byte 0
	.byte 11
	.word _intParamType
	.word _nlcUserSaveIntParam
	.dbsym e nlcUserSaveParam _nlcUserSaveParam kS[sParam]
_nlcUserPageStringParam:
	.word L82
	.byte 20
	.word 0
	.word 0
	.word 0
	.dbsym s nlcUserPageStringParam _nlcUserPageStringParam kS[sStringParam]
_nlcUserPageParam::
	.word L40
	.word 2595
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 8
	.word _stringParamType
	.word _nlcUserPageStringParam
	.dbsym e nlcUserPageParam _nlcUserPageParam kS[sParam]
_dbParams::
	.word _productParam
	.word _productFullNameParam
	.word _supplierParam
	.word _softwareParam
	.word _supportWebsiteParam
	.word _sdiStandardParam
	.word _sdiFormatParam
	.word _eAudioStatusParam
	.word _dtsStatusParam
	.word _wbsLogoParam
	.word _inputHeaderParam
	.word _outputHeaderParam
	.word _hiddenParam
	.word _separatorParam1
	.word _setPageParam
	.word _helpPageParam
	.word _nlcOutHeaderParam
	.word _nlcInHeaderParam
	.word _nlcUserPageParam
	.word _audioGroupParam
	.word _audioRoutSaveParam
	.word _helpAudioGroupsParam
	.word _helpAudioSaveParam
	.word _helpDashDisabledParam
	.word _dtsModelNoParam
	.word _dtsSerialNoParam
	.word _dtsHardwareRevParam
	.word _dtsFirmwareRevParam
	.word _dtsAlgorithmRevParam
	.word _dtsNlcSaveParam
	.word _dtsNlcPresetParam
	.word _nlcTargetLevelParam
	.word _nlcOutputModeParam
	.word _nlcAuxOutputModeParam
	.word _nlcInShortAvgParam
	.word _nlcInTruePeakParam
	.word _nlcOutShortAvgParam
	.word _nlcOutTruePeakParam
	.word _nlcOutCorrectionParam
	.word _nlcOutCompressionParam
	.word _nlcUserCorrectionRatioParam
	.word _nlcUserUpperThresholdParam
	.word _nlcUserLowerThresholdParam
	.word _nlcUserDeadBandParam
	.word _nlcUserNoiseFloorParam
	.word _nlcUserAttackRiseParam
	.word _nlcUserReleaseFallParam
	.word _nlcUserFrequencyShapingParam
	.word _nlcUserCompressorThresholdParam
	.word _nlcUserCompressorRatioParam
	.word _nlcUserSaveParam
	.dbsym e dbParams _dbParams A[102:51]kpkS[sParam]
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\M62053Gnlc\ATMEL\M6205\application\dbparams.c
	.dbfunc e initParams _initParams fV
	.even
_initParams::
	.dbline -1
	.dbline 2730
; static IntArray nlcInHeaderIntArrayParam = 
; {
;    0,                   // default value
;    2,                   // number of elements
;    NULL,                // get current index
;    getNlcInHeader,      			// get function
;    NULL,                // set function
;    &nlcInHeaderChoice     // constraint
; };
; 
; Param nlcInHeaderParam =
; {
;    "",           // name
;    OID_NLC_IN_HEADER,      // oid
;    EETAG_NONE,          // tag
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_ARRAY_HEADER_HORIZONTAL, // widget
;    &intArrayType,       // type
;    &nlcInHeaderIntArrayParam    // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // DTS NLC USER Correction Ratio
; #ifdef DTS_NLC
; static const int nlcUserCorrectionRatioValues[] =
; {
;      0, 100, //value min, max
;      0,   1, //display min, max
; };
; 
; static IntConstraint nlcUserCorrectionRatioRange = MAKE_INT_RANGE(nlcUserCorrectionRatioValues);
; 
; static IntParam nlcUserCorrectionRatioIntParam =
; {
;    80,            // default value
;    getNlcUserCorrectionRatio,  // get function
;    setNlcUserCorrectionRatio,  // set function
;    &nlcUserCorrectionRatioRange      // constraint
; };
; 
; Param nlcUserCorrectionRatioParam =
; {
;    "Correction Ratio",             // name
;    OID_NLC_USER_CORRECTION,         // oid
;    OID_NLC_USER_CORRECTION,         // EE tag 
;    ACCESS_READWRITE,        // access
;    PRECISION_2,          // precision
;    WIDGET_SLIDER_HORIZONTAL, // widget
;    &intParamType,           // type
;    &nlcUserCorrectionRatioIntParam        // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // DTS NLC USER Upper Threshold
; #ifdef DTS_NLC
; static const int nlcUserUpperThresholdValues[] =
; {
;      0, 20, //value min, max
;      0, 20, //display min, max
; };
; 
; static IntConstraint nlcUserUpperThresholdRange = MAKE_INT_RANGE(nlcUserUpperThresholdValues);
; 
; static IntParam nlcUserUpperThresholdIntParam =
; {
;    0,            // default value
;    getNlcUserUpperThreshold,  // get function
;    setNlcUserUpperThreshold,  // set function
;    &nlcUserUpperThresholdRange      // constraint
; };
; 
; Param nlcUserUpperThresholdParam =
; {
;    "Upper Threshold (db)",             // name
;    OID_NLC_USER_UPPER_TH,         // oid
;    OID_NLC_USER_UPPER_TH,         // EE tag 
;    ACCESS_READWRITE,        // access
;    PRECISION_NONE,          // precision
;    WIDGET_SLIDER_HORIZONTAL, // widget
;    &intParamType,           // type
;    &nlcUserUpperThresholdIntParam        // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // DTS NLC USER Lower Threshold
; #ifdef DTS_NLC
; static const int nlcUserLowerThresholdValues[] =
; {
;      0, 20, //value min, max
;      0, 20, //display min, max
; };
; 
; static IntConstraint nlcUserLowerThresholdRange = MAKE_INT_RANGE(nlcUserLowerThresholdValues);
; 
; static IntParam nlcUserLowerThresholdIntParam =
; {
;    0,            // default value
;    getNlcUserLowerThreshold,  // get function
;    setNlcUserLowerThreshold,  // set function
;    &nlcUserLowerThresholdRange      // constraint
; };
; 
; Param nlcUserLowerThresholdParam =
; {
;    "Lower Threshold (db)",             // name
;    OID_NLC_USER_LOWER_TH,         // oid
;    OID_NLC_USER_LOWER_TH,         // EE tag 
;    ACCESS_READWRITE,        // access
;    PRECISION_NONE,          // precision
;    WIDGET_SLIDER_HORIZONTAL, // widget
;    &intParamType,           // type
;    &nlcUserLowerThresholdIntParam        // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // DTS NLC USER Dead Band
; #ifdef DTS_NLC
; static const int nlcUserDeadBandValues[] =
; {
;      0, 20, //value min, max
;      0, 10, //display min, max
; };
; 
; static IntConstraint nlcUserDeadBandRange = MAKE_INT_RANGE(nlcUserDeadBandValues);
; 
; static IntParam nlcUserDeadBandIntParam =
; {
;    12,            // default value
;    getNlcUserDeadBand,  // get function
;    setNlcUserDeadBand,  // set function
;    &nlcUserDeadBandRange      // constraint
; };
; 
; Param nlcUserDeadBandParam =
; {
;    "Dead Band (db)",             // name
;    OID_NLC_USER_DEAD_BAND,         // oid
;    OID_NLC_USER_DEAD_BAND,         // EE tag 
;    ACCESS_READWRITE,        // access
;    PRECISION_1,          // precision
;    WIDGET_SLIDER_HORIZONTAL, // widget
;    &intParamType,           // type
;    &nlcUserDeadBandIntParam        // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // DTS NLC USER Noise Floor
; #ifdef DTS_NLC
; static const int nlcUserNoiseFloorValues[] =
; {
;      0,  60, //value min, max
;    -80, -20, //display min, max
; };
; 
; static IntConstraint nlcUserNoiseFloorRange = MAKE_INT_RANGE(nlcUserNoiseFloorValues);
; 
; static IntParam nlcUserNoiseFloorIntParam =
; {
;    30,            // default value
;    getNlcUserNoiseFloor,  // get function
;    setNlcUserNoiseFloor,  // set function
;    &nlcUserNoiseFloorRange      // constraint
; };
; 
; Param nlcUserNoiseFloorParam =
; {
;    "Noise Floor (db)",             // name
;    OID_NLC_USER_NOISE_FLOOR,         // oid
;    OID_NLC_USER_NOISE_FLOOR,         // EE tag 
;    ACCESS_READWRITE,        // access
;    PRECISION_NONE,          // precision
;    WIDGET_SLIDER_HORIZONTAL, // widget
;    &intParamType,           // type
;    &nlcUserNoiseFloorIntParam        // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // DTS NLC USER Attack/Rise
; #ifdef DTS_NLC
; static const int nlcUserAttackRiseValues[] =
; {
;      5, 150, //value min, max
;      5, 150, //display min, max
; };
; 
; static IntConstraint nlcUserAttackRiseRange = MAKE_INT_RANGE(nlcUserAttackRiseValues);
; 
; static IntParam nlcUserAttackRiseIntParam =
; {
;    50,            // default value
;    getNlcUserAttackRise,  // get function
;    setNlcUserAttackRise,  // set function
;    &nlcUserAttackRiseRange      // constraint
; };
; 
; Param nlcUserAttackRiseParam =
; {
;    "Attack/Rise (ms)",             // name
;    OID_NLC_USER_ATTACK_RISE,         // oid
;    OID_NLC_USER_ATTACK_RISE,         // EE tag 
;    ACCESS_READWRITE,        // access
;    PRECISION_NONE,          // precision
;    WIDGET_SLIDER_HORIZONTAL, // widget
;    &intParamType,           // type
;    &nlcUserAttackRiseIntParam        // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // DTS NLC USER Release/Fall
; #ifdef DTS_NLC
; static const int nlcUserReleaseFallValues[] =
; {
;      20, 500, //value min, max
;      20, 500, //display min, max
; };
; 
; static IntConstraint nlcUserReleaseFallRange = MAKE_INT_RANGE(nlcUserReleaseFallValues);
; 
; static IntParam nlcUserReleaseFallIntParam =
; {
;    220,            // default value
;    getNlcUserReleaseFall,  // get function
;    setNlcUserReleaseFall,  // set function
;    &nlcUserReleaseFallRange      // constraint
; };
; 
; Param nlcUserReleaseFallParam =
; {
;    "Release/Fall (ms)",             // name
;    OID_NLC_USER_RELEASE_FALL,         // oid
;    OID_NLC_USER_RELEASE_FALL,         // EE tag 
;    ACCESS_READWRITE,        // access
;    PRECISION_NONE,          // precision
;    WIDGET_SLIDER_HORIZONTAL, // widget
;    &intParamType,           // type
;    &nlcUserReleaseFallIntParam        // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // DTS NLC USER Frequency Shaping
; #ifdef DTS_NLC
; static const int nlcUserFrequencyShapingValues[] =
; {
;      0, 100, //value min, max
;      0,   1, //display min, max
; };
; 
; static IntConstraint nlcUserFrequencyShapingRange = MAKE_INT_RANGE(nlcUserFrequencyShapingValues);
; 
; static IntParam nlcUserFrequencyShapingIntParam =
; {
;    0,            // default value
;    getNlcUserFrequencyShaping,  // get function
;    setNlcUserFrequencyShaping,  // set function
;    &nlcUserFrequencyShapingRange      // constraint
; };
; 
; Param nlcUserFrequencyShapingParam =
; {
;    "Frequency Shaping",             // name
;    OID_NLC_USER_FREQ_SHAPING,         // oid
;    OID_NLC_USER_FREQ_SHAPING,         // EE tag 
;    ACCESS_READWRITE,        // access
;    PRECISION_2,          // precision
;    WIDGET_SLIDER_HORIZONTAL, // widget
;    &intParamType,           // type
;    &nlcUserFrequencyShapingIntParam        // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // DTS NLC USER Compressor Threshold
; #ifdef DTS_NLC
; static const int nlcUserCompressorThresholdValues[] =
; {
;      0, 16, //value min, max
;      0, 16, //display min, max
; };
; 
; static IntConstraint nlcUserCompressorThresholdRange = MAKE_INT_RANGE(nlcUserCompressorThresholdValues);
; 
; static IntParam nlcUserCompressorThresholdIntParam =
; {
;    5,            // default value
;    getNlcUserCompressorThreshold,  // get function
;    setNlcUserCompressorThreshold,  // set function
;    &nlcUserCompressorThresholdRange      // constraint
; };
; 
; Param nlcUserCompressorThresholdParam =
; {
;    "Compressor Threshold (db)",             // name
;    OID_NLC_USER_COMP_THRESH,         // oid
;    OID_NLC_USER_COMP_THRESH,         // EE tag 
;    ACCESS_READWRITE,        // access
;    PRECISION_NONE,          // precision
;    WIDGET_SLIDER_HORIZONTAL, // widget
;    &intParamType,           // type
;    &nlcUserCompressorThresholdIntParam        // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // DTS NLC USER Compressor Ratio
; #ifdef DTS_NLC
; static const int nlcUserCompressorRatioValues[] =
; {
;      0, 100, //value min, max
;      0, 1, //display min, max
; };
; 
; static IntConstraint nlcUserCompressorRatioRange = MAKE_INT_RANGE(nlcUserCompressorRatioValues);
; 
; static IntParam nlcUserCompressorRatioIntParam =
; {
;    50,            // default value
;    getNlcUserCompressorRatio,  // get function
;    setNlcUserCompressorRatio,  // set function
;    &nlcUserCompressorRatioRange      // constraint
; };
; 
; Param nlcUserCompressorRatioParam =
; {
;    "Compressor Ratio",             // name
;    OID_NLC_USER_COMP_RATIO,         // oid
;    OID_NLC_USER_COMP_RATIO,         // EE tag 
;    ACCESS_READWRITE,        // access
;    PRECISION_2,          // precision
;    WIDGET_SLIDER_HORIZONTAL, // widget
;    &intParamType,           // type
;    &nlcUserCompressorRatioIntParam        // type-specific content
; };
; #endif
; 
; 
; //===========================================================================//
; // Save DTS NLC User Settings
; #ifdef DTS_NLC
; static const NamedChoice nlcUserSaveValues[] =
; {
;    {  0,   "Save" },
;    {  1,   "Save" },
; };
; 
; static IntConstraint nlcUserSaveChoice = MAKE_INT_CHOICE(nlcUserSaveValues);
; 
; static IntParam nlcUserSaveIntParam =
; {
;    0,        // default value
;    NULL,         // get function
;    setNlcUserSave,         // set function
;    &nlcUserSaveChoice         // constraint
; };
; 
; Param nlcUserSaveParam =
; {
;    "User Parameters",        // name
;    OID_NLC_USER_SAVE,    // oid
;    EETAG_NONE,          // tag
;    ACCESS_READWRITE,    // access
;    PRECISION_NONE,      // precision
;    WIDGET_BUTTON_PROMPT,// widget
;    &intParamType,       // type
;    &nlcUserSaveIntParam // type-specific content
; }; 
; #endif
; 
; //===========================================================================//
; // NLC User Parameters Page
; #ifdef DTS_NLC
; static StringParam nlcUserPageStringParam =
; {
;    "USER PARAMETERS",  // default value
;    20,                   // maximum length
;    NULL,                 // get function
;    NULL,                 // set function
;    NULL                  // constraint
; };
; 
; Param nlcUserPageParam =
; {
;    "",               // name
;    OID_NLC_USER_PAGE,     // oid
;    EETAG_NONE,           // read only
;    ACCESS_READONLY,      // access
;    PRECISION_NONE,       // precision
;    WIDGET_PAGE_TAB,  // widget
;    &stringParamType,     // type
;    &nlcUserPageStringParam  // type-specific content
; };
; #endif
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
;    &eAudioStatusParam,
; #ifdef DOLBY_DECODER
;    &dolbyStatusParam,
; #endif
; #ifndef DOLBY_DECODER   
;    &dtsStatusParam, 
; #endif   
;    &wbsLogoParam, 
; 
;    //formating params
;    &inputHeaderParam,
;    &outputHeaderParam,
;    &hiddenParam,
;    &separatorParam1,
;    &setPageParam,
;    &helpPageParam,
; #ifdef DTS_NLC
; //   &infoPageParam,
;    &nlcOutHeaderParam,
;    &nlcInHeaderParam,
;    &nlcUserPageParam,
; #endif
; 
;    // audio routing menu
;    &audioGroupParam,
;    &audioRoutSaveParam,
;    &helpAudioGroupsParam,
;    &helpAudioSaveParam,
;    &helpDashDisabledParam,
; #ifdef AUDIO_SWAP
;    &swapCLfeParam,
; #endif
; 
; #ifdef DOLBY_DECODER
;    // dolby menu
;    &dolbySelectParam,
;    &dialnormParam,
;    &dolbySaveParam,
; #endif
;    
; #ifndef DOLBY_DECODER
;    //dts info menu
;    &dtsModelNoParam,
;    &dtsSerialNoParam,
;    &dtsHardwareRevParam,
;    &dtsFirmwareRevParam,
;    &dtsAlgorithmRevParam,
; #endif
; 
; #ifdef DTS_UPMIX
;    //upmix menu
;    &dtsUmLfeFuncParam,
;    &dtsUmOutModeParam,
;    &dtsUpmixSaveParam,
;    &dtsSelectParam,
; 
;    &helpDtsSelectorParam,
;    &helpOutputModeParam,
;    &helpOutputMode2Param,
;    &helpLfeModeParam,
;    &helpDtsSaveParam,
; #endif
; 
; #ifdef DTS_MULTIMERGE
;    //Multimerge menu
;    &dtsMmOutModeParam,
;    &dtsMmUmLfeCutParam,
;    &dtsMmDmLfeCutParam,
;    &dtsMmSaveParam,
;    &dtsMmInSourceParam,
; 
;    &helpMmOutputModeParam,
;    &helpMmUmLfeCutParam,
;    &helpMmDmLfeCutParam,
;    &helpDtsMmSaveParam,
;    &helpMmInSourceParam,
; #endif
; 
; #ifdef DTS_NLC
;    //NLC menu
;    &dtsNlcSaveParam,
;    &dtsNlcPresetParam,
;    &nlcTargetLevelParam,
;    &nlcOutputModeParam,
;    &nlcAuxOutputModeParam,
;    
;    //NLC Info menu
;    &nlcInShortAvgParam,
;    &nlcInTruePeakParam,
; //   &nlcAuxInShortAvgParam,
; //   &nlcAuxInTruePeakParam,
;    &nlcOutShortAvgParam,
;    &nlcOutTruePeakParam,
;    &nlcOutCorrectionParam,
;    &nlcOutCompressionParam,
; //   &nlcAuxOutShortAvgParam,
; //   &nlcAuxOutTruePeakParam,
; //   &nlcAuxOutCorrectionParam,
; //   &nlcAuxOutCompressionParam,
;    &nlcUserCorrectionRatioParam,
;    &nlcUserUpperThresholdParam,
;    &nlcUserLowerThresholdParam,
;    &nlcUserDeadBandParam,
;    &nlcUserNoiseFloorParam,
;    &nlcUserAttackRiseParam,
;    &nlcUserReleaseFallParam,
;    &nlcUserFrequencyShapingParam,
;    &nlcUserCompressorThresholdParam,
;    &nlcUserCompressorRatioParam,
;    &nlcUserSaveParam,
; #endif      
; };
; 
; #define numParams (sizeof(dbParams) / sizeof(Param*))
; 
; /**
;  *  initialize all the params on boot
;  */
; void initParams(void)
; {
	.dbline 2731
;    initParamManager(dbParams, numParams);
	ldi R18,51
	ldi R19,0
	ldi R16,<_dbParams
	ldi R17,>_dbParams
	xcall _initParamManager
	.dbline 2732
;    addParamListener(reportToCan);
	ldi R16,<PL_reportToCan
	ldi R17,>PL_reportToCan
	xcall _addParamListener
	.dbline -2
L83:
	.dbline 0 ; func end
	ret
	.dbend
	.area lit(rom, con, rel)
L82:
	.byte 'U,'S,'E,'R,32,'P,'A,'R,'A,'M,'E,'T,'E,'R,'S,0
L81:
	.byte 'U,'s,'e,'r,32,'P,'a,'r,'a,'m,'e,'t,'e,'r,'s,0
L80:
	.byte 'C,'o,'m,'p,'r,'e,'s,'s,'o,'r,32,'R,'a,'t,'i,'o
	.byte 0
L79:
	.byte 'C,'o,'m,'p,'r,'e,'s,'s,'o,'r,32,'T,'h,'r,'e,'s
	.byte 'h,'o,'l,'d,32,40,'d,'b,41,0
L78:
	.byte 'F,'r,'e,'q,'u,'e,'n,'c,'y,32,'S,'h,'a,'p,'i,'n
	.byte 'g,0
L77:
	.byte 'R,'e,'l,'e,'a,'s,'e,47,'F,'a,'l,'l,32,40,'m,'s
	.byte 41,0
L76:
	.byte 'A,'t,'t,'a,'c,'k,47,'R,'i,'s,'e,32,40,'m,'s,41
	.byte 0
L75:
	.byte 'N,'o,'i,'s,'e,32,'F,'l,'o,'o,'r,32,40,'d,'b,41
	.byte 0
L74:
	.byte 'D,'e,'a,'d,32,'B,'a,'n,'d,32,40,'d,'b,41,0
L73:
	.byte 'L,'o,'w,'e,'r,32,'T,'h,'r,'e,'s,'h,'o,'l,'d,32
	.byte 40,'d,'b,41,0
L72:
	.byte 'U,'p,'p,'e,'r,32,'T,'h,'r,'e,'s,'h,'o,'l,'d,32
	.byte 40,'d,'b,41,0
L71:
	.byte 'C,'o,'r,'r,'e,'c,'t,'i,'o,'n,32,'R,'a,'t,'i,'o
	.byte 0
L69:
	.byte 'A,'u,'x,32,'I,'n,'p,'u,'t,0
L68:
	.byte 53,46,49,32,'I,'n,'p,'u,'t,0
L66:
	.byte 'A,'u,'x,32,'O,'u,'t,'p,'u,'t,0
L65:
	.byte 53,46,49,32,'O,'u,'t,'p,'u,'t,0
L64:
	.byte 'C,'o,'m,'p,'r,'e,'s,'s,'i,'o,'n,0
L63:
	.byte 'C,'o,'r,'r,'e,'c,'t,'i,'o,'n,0
L62:
	.byte 'T,'r,'u,'e,32,'P,'e,'a,'k,0
L61:
	.byte 'S,'h,'o,'r,'t,32,'A,'v,'e,'r,'a,'g,'e,0
L60:
	.byte 'A,'u,'x,32,'O,'u,'t,'p,'u,'t,32,'M,'o,'d,'e,0
L59:
	.byte 'O,'u,'t,'p,'u,'t,32,'M,'o,'d,'e,0
L58:
	.byte 'B,'y,'p,'a,'s,'s,0
L57:
	.byte 'I,'n,45,'l,'i,'n,'e,0
L56:
	.byte 'T,'a,'r,'g,'e,'t,32,'L,'e,'v,'e,'l,32,40,'d,'b
	.byte 41,0
L55:
	.byte 'P,'r,'e,'s,'e,'t,0
L54:
	.byte 'U,'s,'e,'r,0
L53:
	.byte 'A,'g,'g,'r,'e,'s,'s,'i,'v,'e,0
L52:
	.byte 'M,'e,'d,'i,'u,'m,0
L51:
	.byte 'L,'i,'g,'h,'t,0
L50:
	.byte 'N,'L,'C,32,'S,'e,'t,'t,'i,'n,'g,'s,0
L49:
	.byte 'H,'E,'L,'P,0
L48:
	.byte 'S,'E,'T,'T,'I,'N,'G,'S,0
L47:
	.byte 60,'h,51,62,'W,'a,'r,'d,45,'B,'e,'c,'k,32,'S,'y
	.byte 's,'t,'e,'m,'s,60,47,'h,51,62,0
L46:
	.byte 'D,'T,'S,32,'A,'l,'g,'o,'r,'i,'t,'h,'m,32,'R,'e
	.byte 'v,'i,'s,'i,'o,'n,0
L45:
	.byte 'F,'i,'r,'m,'w,'a,'r,'e,32,'R,'e,'v,'i,'s,'i,'o
	.byte 'n,0
L44:
	.byte 'H,'a,'r,'d,'w,'a,'r,'e,32,'R,'e,'v,'i,'s,'i,'o
	.byte 'n,0
L43:
	.byte 49,46,48,0
L42:
	.byte 'S,'e,'r,'i,'a,'l,32,'N,'o,46,0
L41:
	.byte 'M,'o,'d,'e,'l,32,'N,'o,46,0
L40:
	.byte 0
L39:
	.byte 'O,'U,'T,'P,'U,'T,0
L38:
	.byte 'I,'n,'p,'u,'t,0
L37:
	.byte 'I,'N,'P,'U,'T,0
L36:
	.byte 'D,'T,'S,32,'F,'u,'n,'c,'t,'i,'o,'n,0
L35:
	.byte 'O,'K,0
L34:
	.byte 'U,'p,'m,'i,'x,0
L33:
	.byte 'P,'a,'s,'s,45,'T,'h,'r,'o,'u,'g,'h,0
L32:
	.byte 'A,'u,'t,'o,0
L31:
	.byte 'E,'r,'r,'o,'r,0
L30:
	.byte 'H,'i,'d,0
L29:
	.byte 'H,'i,'d,'d,'e,'n,32,'L,'i,'n,'e,0
L28:
	.byte 'S,'e,'p,45,49,0
L27:
	.byte 'L,'i,'n,'e,32,'O,'n,'l,'y,0
L26:
	.byte 'A,'u,'d,'i,'o,32,'R,'o,'u,'t,'i,'n,'g,32,'S,'e
	.byte 't,'t,'i,'n,'g,'s,0
L25:
	.byte 'S,'a,'v,'e,0
L24:
	.byte 'A,'u,'d,'i,'o,32,'G,'r,'o,'u,'p,'s,32,'E,'n,'a
	.byte 'b,'l,'e,'d,0
L23:
	.byte 52,0
L22:
	.byte 51,0
L21:
	.byte 50,0
L20:
	.byte 49,0
L19:
	.byte 'S,'D,'I,0
L18:
	.byte 51,'G,'B,32,'N,'o,'t,32,'S,'u,'p,'p,'o,'r,'t,'e
	.byte 'd,0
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
	.byte 'S,'D,47,'H,'D,47,51,'G,32,'S,'D,'I,32,'E,'m,'b
	.byte 'e,'d,'d,'e,'d,32,'A,'u,'d,'i,'o,32,'P,'r,'o,'c
	.byte 'e,'s,'s,'o,'r,32,'w,47,32,'D,'T,'S,32,'N,'L,'C
	.byte 0
L5:
	.byte 'D,'i,'s,'a,'b,'l,'e,'d,0
L4:
	.byte 'E,'n,'a,'b,'l,'e,'d,0
; }
; 
	.area  func_lit
PL_reportToCan:	.word `_reportToCan
PL_setNlcUserSave:	.word `_setNlcUserSave
PL_setNlcUserCompressorRatio:	.word `_setNlcUserCompressorRatio
PL_getNlcUserCompressorRatio:	.word `_getNlcUserCompressorRatio
PL_setNlcUserCompressorThreshold:	.word `_setNlcUserCompressorThreshold
PL_getNlcUserCompressorThreshold:	.word `_getNlcUserCompressorThreshold
PL_setNlcUserFrequencyShaping:	.word `_setNlcUserFrequencyShaping
PL_getNlcUserFrequencyShaping:	.word `_getNlcUserFrequencyShaping
PL_setNlcUserReleaseFall:	.word `_setNlcUserReleaseFall
PL_getNlcUserReleaseFall:	.word `_getNlcUserReleaseFall
PL_setNlcUserAttackRise:	.word `_setNlcUserAttackRise
PL_getNlcUserAttackRise:	.word `_getNlcUserAttackRise
PL_setNlcUserNoiseFloor:	.word `_setNlcUserNoiseFloor
PL_getNlcUserNoiseFloor:	.word `_getNlcUserNoiseFloor
PL_setNlcUserDeadBand:	.word `_setNlcUserDeadBand
PL_getNlcUserDeadBand:	.word `_getNlcUserDeadBand
PL_setNlcUserLowerThreshold:	.word `_setNlcUserLowerThreshold
PL_getNlcUserLowerThreshold:	.word `_getNlcUserLowerThreshold
PL_setNlcUserUpperThreshold:	.word `_setNlcUserUpperThreshold
PL_getNlcUserUpperThreshold:	.word `_getNlcUserUpperThreshold
PL_setNlcUserCorrectionRatio:	.word `_setNlcUserCorrectionRatio
PL_getNlcUserCorrectionRatio:	.word `_getNlcUserCorrectionRatio
PL_getNlcInHeader:	.word `_getNlcInHeader
PL_getNlcOutHeader:	.word `_getNlcOutHeader
PL_getNlcOutCompression:	.word `_getNlcOutCompression
PL_getNlcOutCorrection:	.word `_getNlcOutCorrection
PL_getNlcOutTruePeak:	.word `_getNlcOutTruePeak
PL_getNlcOutShortAvg:	.word `_getNlcOutShortAvg
PL_getNlcInTruePeak:	.word `_getNlcInTruePeak
PL_getNlcInShortAvg:	.word `_getNlcInShortAvg
PL_setNlcAuxOutputMode:	.word `_setNlcAuxOutputMode
PL_getNlcAuxOutputMode:	.word `_getNlcAuxOutputMode
PL_setNlcOutputMode:	.word `_setNlcOutputMode
PL_getNlcOutputMode:	.word `_getNlcOutputMode
PL_setNlcTargetLevel:	.word `_setNlcTargetLevel
PL_getNlcTargetLevel:	.word `_getNlcTargetLevel
PL_setDtsNlcPreset:	.word `_setDtsNlcPreset
PL_getDtsNlcPreset:	.word `_getDtsNlcPreset
PL_setDtsNlcSave:	.word `_setDtsNlcSave
PL_getHelpAudioSave:	.word `_getHelpAudioSave
PL_getHelpDashDisabled:	.word `_getHelpDashDisabled
PL_getHelpAudioGroups:	.word `_getHelpAudioGroups
PL_getDtsAlgorithmRevString:	.word `_getDtsAlgorithmRevString
PL_getDtsFirmwareRevString:	.word `_getDtsFirmwareRevString
PL_getDtsHardwareRevString:	.word `_getDtsHardwareRevString
PL_getDtsSerialNo:	.word `_getDtsSerialNo
PL_getDtsModelNo:	.word `_getDtsModelNo
PL_getDtsStatus:	.word `_getDtsStatus
PL_setAudioRoutSave:	.word `_setAudioRoutSave
PL_parAccessReadWrite:	.word `_parAccessReadWrite
PL_setAudioGroups:	.word `_setAudioGroups
PL_getAudioGroups:	.word `_getAudioGroups
PL_getSdiStandardAlarm:	.word `_getSdiStandardAlarm
PL_getAudioStatusString:	.word `_getAudioStatusString
PL_getSdiFormatName:	.word `_getSdiFormatName
PL_parAccessReadOnly:	.word `_parAccessReadOnly
