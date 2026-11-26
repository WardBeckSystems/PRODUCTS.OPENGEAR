	.module dbparams.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\M62053Gmm\ATMEL\M6205\application\dbparams.c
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
	.dbfile C:\Ali\Projects\M62053Gmm\ATMEL\M6205\application\dbparams.c
	.dbfunc s getSdiStandardAlarm _getSdiStandardAlarm fI
	.even
_getSdiStandardAlarm:
	.dbline -1
	.dbline 181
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
; #ifdef DTS_UPMIX
;    "SD/HD/3G SDI Embedded Audio Processor w/ DTS UpMix",  // default value
; #endif
; #ifdef DTS_MULTIMERGE
;    "SD/HD/3G SDI Embedded Audio Processor w/ DTS Multi-Merge",  // default value
; #endif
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
	.dbline 182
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
_dtsMmOutModeValues:
	.word 0
	.word L50
	.word 1
	.word L51
	.dbsym s dtsMmOutModeValues _dtsMmOutModeValues A[8:2]kS[.2]
_dtsMmOutModeChoice:
	.word _intChoiceType
	.word 2
	.word _dtsMmOutModeValues
	.dbsym s dtsMmOutModeChoice _dtsMmOutModeChoice kS[sIntConstraint]
_dtsMmOutModeIntParam:
	.word 0
	.word PL_getDtsMmOutMode
	.word PL_setDtsMmOutMode
	.word _dtsMmOutModeChoice
	.dbsym s dtsMmOutModeIntParam _dtsMmOutModeIntParam kS[sIntParam]
_dtsMmOutModeParam::
	.word L52
	.word 3889
	.word 3889
	.word PL_parAccessReadWrite
	.byte 0
	.byte 9
	.word _intParamType
	.word _dtsMmOutModeIntParam
	.dbsym e dtsMmOutModeParam _dtsMmOutModeParam kS[sParam]
_dtsMmUmLfeCutValues:
	.word 0
	.word L53
	.word 1
	.word L54
	.word 2
	.word L55
	.word 3
	.word L56
	.word 4
	.word L57
	.word 5
	.word L58
	.dbsym s dtsMmUmLfeCutValues _dtsMmUmLfeCutValues A[24:6]kS[.2]
_dtsMmUmLfeCutChoice:
	.word _intChoiceType
	.word 6
	.word _dtsMmUmLfeCutValues
	.dbsym s dtsMmUmLfeCutChoice _dtsMmUmLfeCutChoice kS[sIntConstraint]
_dtsMmUmLfeCutIntParam:
	.word 0
	.word PL_getDtsMmUmLfeCut
	.word PL_setDtsMmUmLfeCut
	.word _dtsMmUmLfeCutChoice
	.dbsym s dtsMmUmLfeCutIntParam _dtsMmUmLfeCutIntParam kS[sIntParam]
_dtsMmUmLfeCutParam::
	.word L59
	.word 3890
	.word 3890
	.word PL_parAccessReadWrite
	.byte 0
	.byte 7
	.word _intParamType
	.word _dtsMmUmLfeCutIntParam
	.dbsym e dtsMmUmLfeCutParam _dtsMmUmLfeCutParam kS[sParam]
_dtsMmDmLfeCutValues:
	.word 0
	.word L53
	.word 1
	.word L54
	.word 2
	.word L55
	.word 3
	.word L56
	.word 4
	.word L57
	.word 5
	.word L58
	.dbsym s dtsMmDmLfeCutValues _dtsMmDmLfeCutValues A[24:6]kS[.2]
_dtsMmDmLfeCutChoice:
	.word _intChoiceType
	.word 6
	.word _dtsMmDmLfeCutValues
	.dbsym s dtsMmDmLfeCutChoice _dtsMmDmLfeCutChoice kS[sIntConstraint]
_dtsMmDmLfeCutIntParam:
	.word 0
	.word PL_getDtsMmDmLfeCut
	.word PL_setDtsMmDmLfeCut
	.word _dtsMmDmLfeCutChoice
	.dbsym s dtsMmDmLfeCutIntParam _dtsMmDmLfeCutIntParam kS[sIntParam]
_dtsMmDmLfeCutParam::
	.word L60
	.word 3891
	.word 3891
	.word PL_parAccessReadWrite
	.byte 0
	.byte 7
	.word _intParamType
	.word _dtsMmDmLfeCutIntParam
	.dbsym e dtsMmDmLfeCutParam _dtsMmDmLfeCutParam kS[sParam]
_dtsMmSaveValues:
	.word 0
	.word L25
	.word 1
	.word L25
	.dbsym s dtsMmSaveValues _dtsMmSaveValues A[8:2]kS[.2]
_dtsMmSaveChoice:
	.word _intChoiceType
	.word 2
	.word _dtsMmSaveValues
	.dbsym s dtsMmSaveChoice _dtsMmSaveChoice kS[sIntConstraint]
_dtsMmSaveIntParam:
	.word 0
	.word 0
	.word PL_setDtsMmSave
	.word _dtsMmSaveChoice
	.dbsym s dtsMmSaveIntParam _dtsMmSaveIntParam kS[sIntParam]
_dtsMmSaveParam::
	.word L61
	.word 3892
	.word 0
	.word PL_parAccessReadWrite
	.byte 0
	.byte 11
	.word _intParamType
	.word _dtsMmSaveIntParam
	.dbsym e dtsMmSaveParam _dtsMmSaveParam kS[sParam]
_helpMmOutputModeStringParam:
	.word L40
	.byte 240
	.word PL_getHelpMmOutputMode
	.word 0
	.word 0
	.dbsym s helpMmOutputModeStringParam _helpMmOutputModeStringParam kS[sStringParam]
_helpMmOutputModeParam::
	.word L40
	.word 3905
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 13
	.word _stringParamType
	.word _helpMmOutputModeStringParam
	.dbsym e helpMmOutputModeParam _helpMmOutputModeParam kS[sParam]
_helpMmUmLfeCutStringParam:
	.word L40
	.byte 240
	.word PL_getHelpMmUmLfeCut
	.word 0
	.word 0
	.dbsym s helpMmUmLfeCutStringParam _helpMmUmLfeCutStringParam kS[sStringParam]
_helpMmUmLfeCutParam::
	.word L40
	.word 3906
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 13
	.word _stringParamType
	.word _helpMmUmLfeCutStringParam
	.dbsym e helpMmUmLfeCutParam _helpMmUmLfeCutParam kS[sParam]
_helpMmDmLfeCutStringParam:
	.word L40
	.byte 240
	.word PL_getHelpMmDmLfeCut
	.word 0
	.word 0
	.dbsym s helpMmDmLfeCutStringParam _helpMmDmLfeCutStringParam kS[sStringParam]
_helpMmDmLfeCutParam::
	.word L40
	.word 3907
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 13
	.word _stringParamType
	.word _helpMmDmLfeCutStringParam
	.dbsym e helpMmDmLfeCutParam _helpMmDmLfeCutParam kS[sParam]
_helpDtsMmSaveStringParam:
	.word L40
	.byte 240
	.word PL_getHelpDtsMmSave
	.word 0
	.word 0
	.dbsym s helpDtsMmSaveStringParam _helpDtsMmSaveStringParam kS[sStringParam]
_helpDtsMmSaveParam::
	.word L40
	.word 3908
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 13
	.word _stringParamType
	.word _helpDtsMmSaveStringParam
	.dbsym e helpDtsMmSaveParam _helpDtsMmSaveParam kS[sParam]
_dtsMmInSourceValues:
	.word 0
	.word L62
	.word 1
	.word L63
	.dbsym s dtsMmInSourceValues _dtsMmInSourceValues A[8:2]kS[.2]
_dtsMmInSourceChoice:
	.word _intChoiceType
	.word 2
	.word _dtsMmInSourceValues
	.dbsym s dtsMmInSourceChoice _dtsMmInSourceChoice kS[sIntConstraint]
_dtsMmInSourceIntParam:
	.word 0
	.word PL_getDtsMmInSource
	.word PL_setDtsMmInSource
	.word _dtsMmInSourceChoice
	.dbsym s dtsMmInSourceIntParam _dtsMmInSourceIntParam kS[sIntParam]
_dtsMmInSourceParam::
	.word L64
	.word 3895
	.word 3895
	.word PL_parAccessReadWrite
	.byte 0
	.byte 9
	.word _intParamType
	.word _dtsMmInSourceIntParam
	.dbsym e dtsMmInSourceParam _dtsMmInSourceParam kS[sParam]
_helpMmInSourceStringParam:
	.word L40
	.byte 240
	.word PL_getHelpMmInSource
	.word 0
	.word 0
	.dbsym s helpMmInSourceStringParam _helpMmInSourceStringParam kS[sStringParam]
_helpMmInSourceParam::
	.word L40
	.word 3909
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 13
	.word _stringParamType
	.word _helpMmInSourceStringParam
	.dbsym e helpMmInSourceParam _helpMmInSourceParam kS[sParam]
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
	.word _dtsMmOutModeParam
	.word _dtsMmUmLfeCutParam
	.word _dtsMmDmLfeCutParam
	.word _dtsMmSaveParam
	.word _dtsMmInSourceParam
	.word _helpMmOutputModeParam
	.word _helpMmUmLfeCutParam
	.word _helpMmDmLfeCutParam
	.word _helpDtsMmSaveParam
	.word _helpMmInSourceParam
	.dbsym e dbParams _dbParams A[72:36]kpkS[sParam]
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\M62053Gmm\ATMEL\M6205\application\dbparams.c
	.dbfunc e initParams _initParams fV
	.even
_initParams::
	.dbline -1
	.dbline 1717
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
; /* Ali-Rem Start const NamedAlarm dolbyAlarms[] =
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
; }; //Ali-Rem End */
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
; /* Ali-Rem Start static const NamedChoice dolbyValues[] =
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
; }; //Ali-Rem End */
; 
; //===========================================================================//
; // Dialnorm selection
; /*Ali-Rem Start static IntParam dialnormIntParam =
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
; }; //Ali-Rem End */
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
; /* Ali-Rem Start static const NamedChoice dolbySaveValues[] =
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
; }; //Ali-Rem End */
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
; 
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
; 
; //===========================================================================//
; // DTS Serial Number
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
; 
; //===========================================================================//
; // DTS Hardware Revision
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
; 
; //===========================================================================//
; // DTS Firmware revision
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
; 
; //===========================================================================//
; // DTS Algorithm revision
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
;    &dtsStatusParam, 
;    &wbsLogoParam, 
; 
;    //formating params
;    &inputHeaderParam,
;    &outputHeaderParam,
;    &hiddenParam,
;    &separatorParam1,
;    &setPageParam,
;    &helpPageParam,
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
;    //dts info menu
;    &dtsModelNoParam,
;    &dtsSerialNoParam,
;    &dtsHardwareRevParam,
;    &dtsFirmwareRevParam,
;    &dtsAlgorithmRevParam,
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
; };
; 
; #define numParams (sizeof(dbParams) / sizeof(Param*))
; 
; /**
;  *  initialize all the params on boot
;  */
; void initParams(void)
; {
	.dbline 1718
;    initParamManager(dbParams, numParams);
	ldi R18,36
	ldi R19,0
	ldi R16,<_dbParams
	ldi R17,>_dbParams
	xcall _initParamManager
	.dbline 1719
;    addParamListener(reportToCan);
	ldi R16,<PL_reportToCan
	ldi R17,>PL_reportToCan
	xcall _addParamListener
	.dbline -2
L65:
	.dbline 0 ; func end
	ret
	.dbend
	.area lit(rom, con, rel)
L64:
	.byte 'I,'n,'p,'u,'t,32,'S,'o,'u,'r,'c,'e,32,40,'M,'o
	.byte 'd,'e,41,0
L63:
	.byte 'A,'E,'S,52,32,40,'U,'p,'m,'i,'x,41,0
L62:
	.byte 'A,'E,'S,49,126,'A,'E,'S,51,32,40,'A,'u,'t,'o,41
	.byte 0
L61:
	.byte 'M,'u,'l,'t,'i,45,'M,'e,'r,'g,'e,32,'S,'e,'t,'t
	.byte 'i,'n,'g,'s,0
L60:
	.byte 'D,'o,'w,'n,'m,'i,'x,32,'L,'F,'E,32,'C,'u,'t,'o
	.byte 'f,'f,32,40,'H,'z,41,0
L59:
	.byte 'U,'p,'m,'i,'x,32,'L,'F,'E,32,'C,'u,'t,'o,'f,'f
	.byte 32,40,'H,'z,41,0
L58:
	.byte 49,52,48,0
L57:
	.byte 49,50,48,0
L56:
	.byte 49,48,48,0
L55:
	.byte 56,48,0
L54:
	.byte 54,48,0
L53:
	.byte 48,0
L52:
	.byte 'O,'u,'t,'p,'u,'t,32,'M,'o,'d,'e,0
L51:
	.byte 'B,'y,'p,'a,'s,'s,0
L50:
	.byte 'I,'n,45,'L,'i,'n,'e,0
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
	.byte 'e,'s,'s,'o,'r,32,'w,47,32,'D,'T,'S,32,'M,'u,'l
	.byte 't,'i,45,'M,'e,'r,'g,'e,0
L5:
	.byte 'D,'i,'s,'a,'b,'l,'e,'d,0
L4:
	.byte 'E,'n,'a,'b,'l,'e,'d,0
; }
; 
	.area  func_lit
PL_reportToCan:	.word `_reportToCan
PL_getHelpMmInSource:	.word `_getHelpMmInSource
PL_setDtsMmInSource:	.word `_setDtsMmInSource
PL_getDtsMmInSource:	.word `_getDtsMmInSource
PL_getHelpDtsMmSave:	.word `_getHelpDtsMmSave
PL_getHelpMmDmLfeCut:	.word `_getHelpMmDmLfeCut
PL_getHelpMmUmLfeCut:	.word `_getHelpMmUmLfeCut
PL_getHelpMmOutputMode:	.word `_getHelpMmOutputMode
PL_setDtsMmSave:	.word `_setDtsMmSave
PL_setDtsMmDmLfeCut:	.word `_setDtsMmDmLfeCut
PL_getDtsMmDmLfeCut:	.word `_getDtsMmDmLfeCut
PL_setDtsMmUmLfeCut:	.word `_setDtsMmUmLfeCut
PL_getDtsMmUmLfeCut:	.word `_getDtsMmUmLfeCut
PL_setDtsMmOutMode:	.word `_setDtsMmOutMode
PL_getDtsMmOutMode:	.word `_getDtsMmOutMode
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
