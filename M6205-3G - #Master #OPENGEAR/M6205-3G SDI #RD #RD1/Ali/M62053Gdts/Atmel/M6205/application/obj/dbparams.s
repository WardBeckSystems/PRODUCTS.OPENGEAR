	.module dbparams.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\M62053Gdts\Atmel\M6205\application\dbparams.c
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
	.dbfile C:\Ali\Projects\M62053Gdts\Atmel\M6205\application\dbparams.c
	.dbfunc s getSdiStandardAlarm _getSdiStandardAlarm fI
	.even
_getSdiStandardAlarm:
	.dbline -1
	.dbline 174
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
;    "SD/HD/3G SDI Embedded Audio Processor w/ DTS UpMix",  // default value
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
	.dbline 175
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
_dtsUmLfeFuncValues:
	.word 0
	.word L37
	.word 1
	.word L38
	.dbsym s dtsUmLfeFuncValues _dtsUmLfeFuncValues A[8:2]kS[.2]
_dtsUmLfeFuncChoice:
	.word _intChoiceType
	.word 2
	.word _dtsUmLfeFuncValues
	.dbsym s dtsUmLfeFuncChoice _dtsUmLfeFuncChoice kS[sIntConstraint]
_dtsUmLfeFuncIntParam:
	.word 0
	.word PL_getDtsUmLfeFunc
	.word PL_setDtsUmLfeFunc
	.word _dtsUmLfeFuncChoice
	.dbsym s dtsUmLfeFuncIntParam _dtsUmLfeFuncIntParam kS[sIntParam]
_dtsUmLfeFuncParam::
	.word L39
	.word 3857
	.word 3857
	.word PL_parAccessReadWrite
	.byte 0
	.byte 9
	.word _intParamType
	.word _dtsUmLfeFuncIntParam
	.dbsym e dtsUmLfeFuncParam _dtsUmLfeFuncParam kS[sParam]
_dtsUmInModeValues:
	.word 0
	.word L40
	.word 1
	.word L41
	.dbsym s dtsUmInModeValues _dtsUmInModeValues A[8:2]kS[.2]
_dtsUmInModeChoice:
	.word _intChoiceType
	.word 2
	.word _dtsUmInModeValues
	.dbsym s dtsUmInModeChoice _dtsUmInModeChoice kS[sIntConstraint]
_dtsUmInModeIntParam:
	.word 0
	.word PL_getDtsUmInMode
	.word PL_setDtsUmInMode
	.word _dtsUmInModeChoice
	.dbsym s dtsUmInModeIntParam _dtsUmInModeIntParam kS[sIntParam]
_dtsUmInModeParam::
	.word L42
	.word 3859
	.word 3859
	.word PL_parAccessReadWrite
	.byte 0
	.byte 9
	.word _intParamType
	.word _dtsUmInModeIntParam
	.dbsym e dtsUmInModeParam _dtsUmInModeParam kS[sParam]
_dtsUmOutModeValues:
	.word 0
	.word L43
	.word 1
	.word L41
	.word 2
	.word L44
	.dbsym s dtsUmOutModeValues _dtsUmOutModeValues A[12:3]kS[.2]
_dtsUmOutModeChoice:
	.word _intChoiceType
	.word 3
	.word _dtsUmOutModeValues
	.dbsym s dtsUmOutModeChoice _dtsUmOutModeChoice kS[sIntConstraint]
_dtsUmOutModeIntParam:
	.word 0
	.word PL_getDtsUmOutMode
	.word PL_setDtsUmOutMode
	.word _dtsUmOutModeChoice
	.dbsym s dtsUmOutModeIntParam _dtsUmOutModeIntParam kS[sIntParam]
_dtsUmOutModeParam::
	.word L45
	.word 3858
	.word 3858
	.word PL_parAccessReadWrite
	.byte 0
	.byte 9
	.word _intParamType
	.word _dtsUmOutModeIntParam
	.dbsym e dtsUmOutModeParam _dtsUmOutModeParam kS[sParam]
_dtsUpmixSaveValues:
	.word 0
	.word L25
	.word 1
	.word L25
	.dbsym s dtsUpmixSaveValues _dtsUpmixSaveValues A[8:2]kS[.2]
_dtsUpmixSaveChoice:
	.word _intChoiceType
	.word 2
	.word _dtsUpmixSaveValues
	.dbsym s dtsUpmixSaveChoice _dtsUpmixSaveChoice kS[sIntConstraint]
_dtsUpmixSaveIntParam:
	.word 0
	.word 0
	.word PL_setDtsUpmixSave
	.word _dtsUpmixSaveChoice
	.dbsym s dtsUpmixSaveIntParam _dtsUpmixSaveIntParam kS[sIntParam]
_dtsUpmixSaveParam::
	.word L46
	.word 3860
	.word 0
	.word PL_parAccessReadWrite
	.byte 0
	.byte 11
	.word _intParamType
	.word _dtsUpmixSaveIntParam
	.dbsym e dtsUpmixSaveParam _dtsUpmixSaveParam kS[sParam]
_inputHeaderStringParam:
	.word L47
	.byte 20
	.word 0
	.word 0
	.word 0
	.dbsym s inputHeaderStringParam _inputHeaderStringParam kS[sStringParam]
_inputHeaderParam::
	.word L48
	.word 2564
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 10
	.word _stringParamType
	.word _inputHeaderStringParam
	.dbsym e inputHeaderParam _inputHeaderParam kS[sParam]
_outputHeaderStringParam:
	.word L49
	.byte 20
	.word 0
	.word 0
	.word 0
	.dbsym s outputHeaderStringParam _outputHeaderStringParam kS[sStringParam]
_outputHeaderParam::
	.word L50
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
	.word L51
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
	.word L52
	.word 3843
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 0
	.word _int32ParamType
	.word _dtsSerialNoInt32Param
	.dbsym e dtsSerialNoParam _dtsSerialNoParam kS[sParam]
_dtsHardwareRevIntParam:
	.word 255
	.word PL_getDtsHardwareRev
	.word 0
	.word 0
	.dbsym s dtsHardwareRevIntParam _dtsHardwareRevIntParam kS[sIntParam]
_dtsHardwareRevParam::
	.word L53
	.word 3844
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 0
	.word _intParamType
	.word _dtsHardwareRevIntParam
	.dbsym e dtsHardwareRevParam _dtsHardwareRevParam kS[sParam]
_dtsFirmwareRevStringParam:
	.word L54
	.byte 20
	.word PL_getDtsFirmwareRevString
	.word 0
	.word 0
	.dbsym s dtsFirmwareRevStringParam _dtsFirmwareRevStringParam kS[sStringParam]
_dtsFirmwareRevParam::
	.word L55
	.word 3845
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 0
	.word _stringParamType
	.word _dtsFirmwareRevStringParam
	.dbsym e dtsFirmwareRevParam _dtsFirmwareRevParam kS[sParam]
_dtsAlgorithmRevStringParam:
	.word L54
	.byte 20
	.word PL_getDtsAlgorithmRevString
	.word 0
	.word 0
	.dbsym s dtsAlgorithmRevStringParam _dtsAlgorithmRevStringParam kS[sStringParam]
_dtsAlgorithmRevParam::
	.word L56
	.word 3846
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 0
	.word _stringParamType
	.word _dtsAlgorithmRevStringParam
	.dbsym e dtsAlgorithmRevParam _dtsAlgorithmRevParam kS[sParam]
_wbsLogoStringParam:
	.word L57
	.byte 30
	.word 0
	.word 0
	.word 0
	.dbsym s wbsLogoStringParam _wbsLogoStringParam kS[sStringParam]
_wbsLogoParam::
	.word L50
	.word 2561
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 13
	.word _stringParamType
	.word _wbsLogoStringParam
	.dbsym e wbsLogoParam _wbsLogoParam kS[sParam]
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
	.word _audioGroupParam
	.word _hiddenParam
	.word _separatorParam1
	.word _audioRoutSaveParam
	.word _dtsModelNoParam
	.word _dtsSerialNoParam
	.word _dtsHardwareRevParam
	.word _dtsFirmwareRevParam
	.word _dtsAlgorithmRevParam
	.word _dtsUmLfeFuncParam
	.word _dtsUmInModeParam
	.word _dtsUmOutModeParam
	.word _dtsUpmixSaveParam
	.word _inputHeaderParam
	.word _outputHeaderParam
	.dbsym e dbParams _dbParams A[50:25]kpkS[sParam]
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\M62053Gdts\Atmel\M6205\application\dbparams.c
	.dbfunc e initParams _initParams fV
	.even
_initParams::
	.dbline -1
	.dbline 1128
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
;    { 1, ALARM_GREEN, "UpMix" },
;    { 2, ALARM_GREEN, "DownMix" },
;    { 3, ALARM_GREEN, "Bypass" },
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
; 
; //===========================================================================//
; // DTS UpMix Input Mode
; static const NamedChoice dtsUmInModeValues[] =
; {
;    {  0,  "2.1" },
;    {  1,  "5.1" },
; };
; 
; static IntConstraint dtsUmInModeChoice = MAKE_INT_CHOICE(dtsUmInModeValues);
; 
; static IntParam dtsUmInModeIntParam =
; {
;    0,            // default value
;    getDtsUmInMode,  // get function
;    setDtsUmInMode,  // set function
;    &dtsUmInModeChoice      // constraint
; };
; 
; Param dtsUmInModeParam =
; {
;    "Input Mode",             // name
;    OID_DTS_UM_IN_MODE,         // oid
;    OID_DTS_UM_IN_MODE,         // EE tag 
;    ACCESS_READWRITE,        // access
;    PRECISION_NONE,          // precision
;    WIDGET_RADIO_HORIZONTAL, // widget
;    &intParamType,           // type
;    &dtsUmInModeIntParam        // type-specific content
; };
; 
; //===========================================================================//
; // DTS UpMix Output Mode
; static const NamedChoice dtsUmOutModeValues[] =
; {
;    {  0,  "BYPASS" },
;    {  1,  "5.1" },
;    {  2,  "7.1" },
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
;    WIDGET_RADIO_HORIZONTAL, // widget
;    &intParamType,           // type
;    &dtsUmOutModeIntParam        // type-specific content
; };
; 
; //===========================================================================//
; // Save DTS Upmix Settings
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
; 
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
; static IntParam dtsHardwareRevIntParam =
; {
;    255,            // default value
;    getDtsHardwareRev,  // get function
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
;    &intParamType,           // type
;    &dtsHardwareRevIntParam        // type-specific content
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
;    "WARD-BECK SYSTEMS LTD",  // default value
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
; //Ali-Rem   &dolbyStatusParam,
;    &dtsStatusParam, //Ali-Add
;    &wbsLogoParam, //Ali-Add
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
; //   &dolbySelectParam,
; //   &dialnormParam,
; //   &dolbySaveParam,
; 
;    //dts info menu
;    &dtsModelNoParam,
;    &dtsSerialNoParam,
;    &dtsHardwareRevParam,
;    &dtsFirmwareRevParam,
;    &dtsAlgorithmRevParam,
; 
;    //upmix menu
;    &dtsUmLfeFuncParam,
;    &dtsUmInModeParam,
;    &dtsUmOutModeParam,
;    &dtsUpmixSaveParam,
;    &inputHeaderParam,
;    &outputHeaderParam,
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
	.dbline 1129
;    initParamManager(dbParams, numParams);
	ldi R18,25
	ldi R19,0
	ldi R16,<_dbParams
	ldi R17,>_dbParams
	xcall _initParamManager
	.dbline 1130
;    addParamListener(reportToCan);
	ldi R16,<PL_reportToCan
	ldi R17,>PL_reportToCan
	xcall _addParamListener
	.dbline -2
L58:
	.dbline 0 ; func end
	ret
	.dbend
	.area lit(rom, con, rel)
L57:
	.byte 'W,'A,'R,'D,45,'B,'E,'C,'K,32,'S,'Y,'S,'T,'E,'M
	.byte 'S,32,'L,'T,'D,0
L56:
	.byte 'D,'T,'S,32,'A,'l,'g,'o,'r,'i,'t,'h,'m,32,'R,'e
	.byte 'v,'i,'s,'i,'o,'n,0
L55:
	.byte 'F,'i,'r,'m,'w,'a,'r,'e,32,'R,'e,'v,'i,'s,'i,'o
	.byte 'n,0
L54:
	.byte 49,46,48,0
L53:
	.byte 'H,'a,'r,'d,'w,'a,'r,'e,32,'R,'e,'v,'i,'s,'i,'o
	.byte 'n,0
L52:
	.byte 'S,'e,'r,'i,'a,'l,32,'N,'o,46,0
L51:
	.byte 'M,'o,'d,'e,'l,32,'N,'o,46,0
L50:
	.byte 0
L49:
	.byte 'O,'U,'T,'P,'U,'T,0
L48:
	.byte 'I,'n,'p,'u,'t,0
L47:
	.byte 'I,'N,'P,'U,'T,0
L46:
	.byte 'U,'p,'M,'i,'x,32,'S,'e,'t,'t,'i,'n,'g,'s,0
L45:
	.byte 'O,'u,'t,'p,'u,'t,32,'M,'o,'d,'e,0
L44:
	.byte 55,46,49,0
L43:
	.byte 'B,'Y,'P,'A,'S,'S,0
L42:
	.byte 'I,'n,'p,'u,'t,32,'M,'o,'d,'e,0
L41:
	.byte 53,46,49,0
L40:
	.byte 50,46,49,0
L39:
	.byte 'L,'F,'E,32,'M,'o,'d,'e,0
L38:
	.byte 'M,'u,'t,'e,0
L37:
	.byte 'N,'o,'r,'m,'a,'l,0
L36:
	.byte 'D,'T,'S,32,'F,'u,'n,'c,'t,'i,'o,'n,0
L35:
	.byte 'O,'K,0
L34:
	.byte 'B,'y,'p,'a,'s,'s,0
L33:
	.byte 'D,'o,'w,'n,'M,'i,'x,0
L32:
	.byte 'U,'p,'M,'i,'x,0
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
	.byte 'S,'D,47,'H,'D,47,51,'G,32,'S,'D,'I,32,'E,'m,'b
	.byte 'e,'d,'d,'e,'d,32,'A,'u,'d,'i,'o,32,'P,'r,'o,'c
	.byte 'e,'s,'s,'o,'r,32,'w,47,32,'D,'T,'S,32,'U,'p,'M
	.byte 'i,'x,0
L5:
	.byte 'D,'i,'s,'a,'b,'l,'e,'d,0
L4:
	.byte 'E,'n,'a,'b,'l,'e,'d,0
; }
; 
	.area  func_lit
PL_reportToCan:	.word `_reportToCan
PL_getDtsAlgorithmRevString:	.word `_getDtsAlgorithmRevString
PL_getDtsFirmwareRevString:	.word `_getDtsFirmwareRevString
PL_getDtsHardwareRev:	.word `_getDtsHardwareRev
PL_getDtsSerialNo:	.word `_getDtsSerialNo
PL_getDtsModelNo:	.word `_getDtsModelNo
PL_setDtsUpmixSave:	.word `_setDtsUpmixSave
PL_setDtsUmOutMode:	.word `_setDtsUmOutMode
PL_getDtsUmOutMode:	.word `_getDtsUmOutMode
PL_setDtsUmInMode:	.word `_setDtsUmInMode
PL_getDtsUmInMode:	.word `_getDtsUmInMode
PL_setDtsUmLfeFunc:	.word `_setDtsUmLfeFunc
PL_getDtsUmLfeFunc:	.word `_getDtsUmLfeFunc
PL_getDtsStatus:	.word `_getDtsStatus
PL_setAudioRoutSave:	.word `_setAudioRoutSave
PL_parAccessReadWrite:	.word `_parAccessReadWrite
PL_setAudioGroups:	.word `_setAudioGroups
PL_getAudioGroups:	.word `_getAudioGroups
PL_getSdiStandardAlarm:	.word `_getSdiStandardAlarm
PL_getAudioStatusString:	.word `_getAudioStatusString
PL_getSdiFormatName:	.word `_getSdiFormatName
PL_parAccessReadOnly:	.word `_parAccessReadOnly
