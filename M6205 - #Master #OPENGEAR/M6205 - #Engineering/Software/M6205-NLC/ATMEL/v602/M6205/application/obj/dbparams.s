	.module dbparams.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\dbparams.c
	.area lit(rom, con, rel)
_fullNameStringParam:
	.word L4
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
	.word L5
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
	.word L6
	.byte 64
	.word 0
	.word 0
	.word 0
	.dbsym s websiteStringParam _websiteStringParam kS[sStringParam]
_supportWebsiteParam::
	.word L7
	.word 260
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 1
	.word _stringParamType
	.word _websiteStringParam
	.dbsym e supportWebsiteParam _supportWebsiteParam kS[sParam]
_formatStringParam:
	.word L8
	.byte 16
	.word PL_getSdiFormatName
	.word 0
	.word 0
	.dbsym s formatStringParam _formatStringParam kS[sStringParam]
_sdiFormatParam::
	.word L9
	.word 3074
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 1
	.word _stringParamType
	.word _formatStringParam
	.dbsym e sdiFormatParam _sdiFormatParam kS[sParam]
_eAudioStringParam:
	.word L10
	.byte 24
	.word PL_getAudioStatusString
	.word 0
	.word 0
	.dbsym s eAudioStringParam _eAudioStringParam kS[sStringParam]
_eAudioStatusParam::
	.word L11
	.word 3328
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 1
	.word _stringParamType
	.word _eAudioStringParam
	.dbsym e eAudioStatusParam _eAudioStatusParam kS[sParam]
_xAudioStringParam:
	.word L12
	.byte 6
	.word PL_getXAudioStatusString
	.word 0
	.word 0
	.dbsym s xAudioStringParam _xAudioStringParam kS[sStringParam]
_xAudioStatusParam::
	.word L13
	.word 3329
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 1
	.word _stringParamType
	.word _xAudioStringParam
	.dbsym e xAudioStatusParam _xAudioStatusParam kS[sParam]
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\dbparams.c
	.dbfunc s getSdiStandardAlarm _getSdiStandardAlarm fI
	.even
_getSdiStandardAlarm:
	.dbline -1
	.dbline 195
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
; #include "applogvals.h"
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
; #include "params/extintconst.h"
; #include "params/extobj.h"
; #include "params/intconstobj.h"
; #include "params/stringarray.h"
; #include "params/floatparam.h"
; 
; #include "framework/parman.h"
; #include "framework/parcomm.h"
; #include "framework/stdparam.h"
; #include "framework/extobjcomm.h"
; 
; 
; /*****************************************************************************/
; /*****************************************************************************/
; /*************************** General Parameters ******************************/   
; /*****************************************************************************/
; /*****************************************************************************/
; //===========================================================================//
; // product full name
; 
; #ifdef DOLBY_DECODER
;    #define fullNameDval "SD/HD/3G SDI Embedded Audio Processor w/ Dolby Decoder" 
; #endif
; #ifdef DTS_UPMIX
;    #define fullNameDval "SD/HD/3G SDI Embedded Audio Processor w/ DTS UpMix"
; #endif
; #ifdef DTS_MULTIMERGE
;    #define fullNameDval "SD/HD/3G SDI Embedded Audio Processor w/ DTS MultiMerge"
; #endif
; #ifdef DTS_NLC
;    #define fullNameDval "SD/HD/3G SDI Embedded Audio Processor w/ DTS NLC"
; #endif					   
; #ifdef M6205A
;    #define fullNameDval "SD/HD/3G SDI Embedded Audio Processor"
; #endif					   
; static StringParam fullNameStringParam =
; {
;    fullNameDval,   		 // default value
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
;    24,                   	  // maximum length
;    getAudioStatusString, 	  // get function
;    NULL,                 	  // set function
;    NULL                  	  // constraint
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
;    &eAudioStringParam  	 // type-specific content
; };
; 
; //===========================================================================//
; // External audio status
; static StringParam xAudioStringParam =
; {
;    "----",  	   		  // default value
;    6,                     // maximum length
;    getXAudioStatusString, // get function
;    NULL,                  // set function
;    NULL                   // constraint
; };
; 
; Param xAudioStatusParam =
; {
;    "External Audio",     // name
;    OID_XAUDIO_STATUS,    // oid
;    EETAG_NONE,           // read only
;    ACCESS_READONLY,      // access
;    PRECISION_NONE,       // precision
;    WIDGET_TEXT_DISPLAY,  // widget
;    &stringParamType,     // type
;    &xAudioStringParam  	 // type-specific content
; };
; 
; //===========================================================================//
; // SDI input status - Green if locked, otherwise red
; static int getSdiStandardAlarm(void)
; {
	.dbline 196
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
	.word L8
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
_helpDashDisabledStringParam:
	.word L20
	.byte 240
	.word PL_getHelpDashDisabled
	.word 0
	.word 0
	.dbsym s helpDashDisabledStringParam _helpDashDisabledStringParam kS[sStringParam]
_helpDashDisabledParam::
	.word L20
	.word 2688
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 13
	.word _stringParamType
	.word _helpDashDisabledStringParam
	.dbsym e helpDashDisabledParam _helpDashDisabledParam kS[sParam]
_audioGroupValues:
	.word 0
	.word L21
	.word 1
	.word L22
	.word 2
	.word L23
	.word 3
	.word L24
	.dbstruct 0 4 .2
	.dbfield 0 value I
	.dbfield 2 name pkc
	.dbend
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
	.word L25
	.word 3344
	.word 3344
	.word PL_parAccessReadWrite
	.byte 0
	.byte 9
	.word _intParamType
	.word _audioGroupIntParam
	.dbsym e audioGroupParam _audioGroupParam kS[sParam]
_saveValues:
	.word 0
	.word L26
	.word 1
	.word L26
	.dbsym s saveValues _saveValues A[8:2]kS[.2]
_saveChoice:
	.word _intChoiceType
	.word 2
	.word _saveValues
	.dbsym s saveChoice _saveChoice kS[sIntConstraint]
_audioRoutSaveIntParam:
	.word 0
	.word 0
	.word PL_setAudioRoutSave
	.word _saveChoice
	.dbsym s audioRoutSaveIntParam _audioRoutSaveIntParam kS[sIntParam]
_audioRoutSaveParam::
	.word L27
	.word 3330
	.word 0
	.word PL_parAccessReadWrite
	.byte 0
	.byte 11
	.word _intParamType
	.word _audioRoutSaveIntParam
	.dbsym e audioRoutSaveParam _audioRoutSaveParam kS[sParam]
_muxAes1Values:
	.word 24
	.word L28
	.word 25
	.word L29
	.word 26
	.word L30
	.word 27
	.word L31
	.word 28
	.word L32
	.word 29
	.word L33
	.word 30
	.word L34
	.word 31
	.word L35
	.word 16
	.word L36
	.word 17
	.word L37
	.word 18
	.word L38
	.word 19
	.word L39
	.word 20
	.word L40
	.word 21
	.word L41
	.word 22
	.word L42
	.word 23
	.word L43
	.word 0
	.word L44
	.word 1
	.word L45
	.word 2
	.word L46
	.word 3
	.word L47
	.word 4
	.word L48
	.word 5
	.word L49
	.word 6
	.word L50
	.word 7
	.word L51
	.word 8
	.word L52
	.word 9
	.word L53
	.word 10
	.word L54
	.word 11
	.word L55
	.word 12
	.word L56
	.word 13
	.word L57
	.word 14
	.word L58
	.word 15
	.word L59
	.dbsym s muxAes1Values _muxAes1Values A[128:32]kS[.2]
_muxAes1Choice:
	.word _intChoiceType
	.word 32
	.word _muxAes1Values
	.dbsym s muxAes1Choice _muxAes1Choice kS[sIntConstraint]
_extMuxAes1Choice:
	.word _extIntConstraintType
	.word 3345
	.word _muxAes1Choice
	.dbsym s extMuxAes1Choice _extMuxAes1Choice kS[sIntConstraint]
_muxAes1ChoiceObj::
	.word 3345
	.word _intConstraintObjectType
	.word 0
	.word _muxAes1Choice
	.dbstruct 0 4 sExternalObjType
	.dbfield 0 type i
	.dbfield 2 writePart pfi
	.dbend
	.dbstruct 0 8 sExternalObj
	.dbfield 0 oid i
	.dbfield 2 impl pkS[sExternalObjType]
	.dbfield 4 len i
	.dbfield 6 data pkV
	.dbend
	.dbsym e muxAes1ChoiceObj _muxAes1ChoiceObj kS[sExternalObj]
_muxAes1IntParam:
	.word 0
	.byte 2
	.word 0
	.word PL_getMuxAes1
	.word PL_setMuxAes1
	.word _extMuxAes1Choice
	.dbstruct 0 11 sIntArray
	.dbfield 0 dval I
	.dbfield 2 length c
	.dbfield 3 getIndex pfI
	.dbfield 5 get pfI
	.dbfield 7 set pfV
	.dbfield 9 constraint pkS[sIntConstraint]
	.dbend
	.dbsym s muxAes1IntParam _muxAes1IntParam kS[sIntArray]
_muxAes1Param::
	.word L60
	.word 3345
	.word 3345
	.word PL_parAccessReadWrite
	.byte 0
	.byte 7
	.word _intArrayType
	.word _muxAes1IntParam
	.dbsym e muxAes1Param _muxAes1Param kS[sParam]
_muxAes1AltParam::
	.word L60
	.word 3345
	.word 3345
	.word PL_parAccessReadOnly
	.byte 0
	.byte 7
	.word _intArrayType
	.word _muxAes1IntParam
	.dbsym e muxAes1AltParam _muxAes1AltParam kS[sParam]
_muxAes2IntParam:
	.word 0
	.byte 2
	.word 0
	.word PL_getMuxAes2
	.word PL_setMuxAes2
	.word _extMuxAes1Choice
	.dbsym s muxAes2IntParam _muxAes2IntParam kS[sIntArray]
_muxAes2Param::
	.word L61
	.word 3346
	.word 3346
	.word PL_parAccessReadWrite
	.byte 0
	.byte 7
	.word _intArrayType
	.word _muxAes2IntParam
	.dbsym e muxAes2Param _muxAes2Param kS[sParam]
_muxAes2AltParam::
	.word L61
	.word 3346
	.word 3346
	.word PL_parAccessReadOnly
	.byte 0
	.byte 7
	.word _intArrayType
	.word _muxAes2IntParam
	.dbsym e muxAes2AltParam _muxAes2AltParam kS[sParam]
_muxAes3IntParam:
	.word 0
	.byte 2
	.word 0
	.word PL_getMuxAes3
	.word PL_setMuxAes3
	.word _extMuxAes1Choice
	.dbsym s muxAes3IntParam _muxAes3IntParam kS[sIntArray]
_muxAes3Param::
	.word L62
	.word 3347
	.word 3347
	.word PL_parAccessReadWrite
	.byte 0
	.byte 7
	.word _intArrayType
	.word _muxAes3IntParam
	.dbsym e muxAes3Param _muxAes3Param kS[sParam]
_muxAes3AltParam::
	.word L62
	.word 3347
	.word 3347
	.word PL_parAccessReadOnly
	.byte 0
	.byte 7
	.word _intArrayType
	.word _muxAes3IntParam
	.dbsym e muxAes3AltParam _muxAes3AltParam kS[sParam]
_muxAes4IntParam:
	.word 0
	.byte 2
	.word 0
	.word PL_getMuxAes4
	.word PL_setMuxAes4
	.word _extMuxAes1Choice
	.dbsym s muxAes4IntParam _muxAes4IntParam kS[sIntArray]
_muxAes4Param::
	.word L63
	.word 3348
	.word 3348
	.word PL_parAccessReadWrite
	.byte 0
	.byte 7
	.word _intArrayType
	.word _muxAes4IntParam
	.dbsym e muxAes4Param _muxAes4Param kS[sParam]
_muxAes4AltParam::
	.word L63
	.word 3348
	.word 3348
	.word PL_parAccessReadOnly
	.byte 0
	.byte 7
	.word _intArrayType
	.word _muxAes4IntParam
	.dbsym e muxAes4AltParam _muxAes4AltParam kS[sParam]
_muxAes5IntParam:
	.word 0
	.byte 2
	.word 0
	.word PL_getMuxAes5
	.word PL_setMuxAes5
	.word _extMuxAes1Choice
	.dbsym s muxAes5IntParam _muxAes5IntParam kS[sIntArray]
_muxAes5Param::
	.word L64
	.word 3349
	.word 3349
	.word PL_parAccessReadWrite
	.byte 0
	.byte 7
	.word _intArrayType
	.word _muxAes5IntParam
	.dbsym e muxAes5Param _muxAes5Param kS[sParam]
_muxAes5AltParam::
	.word L64
	.word 3349
	.word 3349
	.word PL_parAccessReadOnly
	.byte 0
	.byte 7
	.word _intArrayType
	.word _muxAes5IntParam
	.dbsym e muxAes5AltParam _muxAes5AltParam kS[sParam]
_muxAes6IntParam:
	.word 0
	.byte 2
	.word 0
	.word PL_getMuxAes6
	.word PL_setMuxAes6
	.word _extMuxAes1Choice
	.dbsym s muxAes6IntParam _muxAes6IntParam kS[sIntArray]
_muxAes6Param::
	.word L65
	.word 3350
	.word 3350
	.word PL_parAccessReadWrite
	.byte 0
	.byte 7
	.word _intArrayType
	.word _muxAes6IntParam
	.dbsym e muxAes6Param _muxAes6Param kS[sParam]
_muxAes6AltParam::
	.word L65
	.word 3350
	.word 3350
	.word PL_parAccessReadOnly
	.byte 0
	.byte 7
	.word _intArrayType
	.word _muxAes6IntParam
	.dbsym e muxAes6AltParam _muxAes6AltParam kS[sParam]
_muxAes7IntParam:
	.word 0
	.byte 2
	.word 0
	.word PL_getMuxAes7
	.word PL_setMuxAes7
	.word _extMuxAes1Choice
	.dbsym s muxAes7IntParam _muxAes7IntParam kS[sIntArray]
_muxAes7Param::
	.word L66
	.word 3351
	.word 3351
	.word PL_parAccessReadWrite
	.byte 0
	.byte 7
	.word _intArrayType
	.word _muxAes7IntParam
	.dbsym e muxAes7Param _muxAes7Param kS[sParam]
_muxAes7AltParam::
	.word L66
	.word 3351
	.word 3351
	.word PL_parAccessReadOnly
	.byte 0
	.byte 7
	.word _intArrayType
	.word _muxAes7IntParam
	.dbsym e muxAes7AltParam _muxAes7AltParam kS[sParam]
_muxAes8IntParam:
	.word 0
	.byte 2
	.word 0
	.word PL_getMuxAes8
	.word PL_setMuxAes8
	.word _extMuxAes1Choice
	.dbsym s muxAes8IntParam _muxAes8IntParam kS[sIntArray]
_muxAes8Param::
	.word L67
	.word 3352
	.word 3352
	.word PL_parAccessReadWrite
	.byte 0
	.byte 7
	.word _intArrayType
	.word _muxAes8IntParam
	.dbsym e muxAes8Param _muxAes8Param kS[sParam]
_muxAes8AltParam::
	.word L67
	.word 3352
	.word 3352
	.word PL_parAccessReadOnly
	.byte 0
	.byte 7
	.word _intArrayType
	.word _muxAes8IntParam
	.dbsym e muxAes8AltParam _muxAes8AltParam kS[sParam]
_dboardIn1Values:
	.word 0
	.word L68
	.word 1
	.word L69
	.word 2
	.word L70
	.word 3
	.word L71
	.word 4
	.word L72
	.word 5
	.word L73
	.word 6
	.word L74
	.word 7
	.word L75
	.word 8
	.word L76
	.word 9
	.word L77
	.word 10
	.word L78
	.word 11
	.word L79
	.word 12
	.word L80
	.word 13
	.word L81
	.word 14
	.word L82
	.word 15
	.word L83
	.word 16
	.word L36
	.word 17
	.word L37
	.word 18
	.word L38
	.word 19
	.word L39
	.word 20
	.word L40
	.word 21
	.word L41
	.word 22
	.word L42
	.word 23
	.word L43
	.dbsym s dboardIn1Values _dboardIn1Values A[96:24]kS[.2]
_dboardIn1Choice:
	.word _intChoiceType
	.word 24
	.word _dboardIn1Values
	.dbsym s dboardIn1Choice _dboardIn1Choice kS[sIntConstraint]
_extDboardIn1Choice:
	.word _extIntConstraintType
	.word 3354
	.word _dboardIn1Choice
	.dbsym s extDboardIn1Choice _extDboardIn1Choice kS[sIntConstraint]
_dboardIn1ChoiceObj::
	.word 3354
	.word _intConstraintObjectType
	.word 0
	.word _dboardIn1Choice
	.dbsym e dboardIn1ChoiceObj _dboardIn1ChoiceObj kS[sExternalObj]
_dboardIn1IntParam:
	.word 0
	.byte 2
	.word 0
	.word PL_getDboardIn1
	.word PL_setDboardIn1
	.word _extDboardIn1Choice
	.dbsym s dboardIn1IntParam _dboardIn1IntParam kS[sIntArray]
_dboardIn1Param::
	.word L84
	.word 3354
	.word 3354
	.word PL_parAccessReadWrite
	.byte 0
	.byte 7
	.word _intArrayType
	.word _dboardIn1IntParam
	.dbsym e dboardIn1Param _dboardIn1Param kS[sParam]
_dboardIn1AltParam::
	.word L84
	.word 3354
	.word 3354
	.word PL_parAccessReadOnly
	.byte 0
	.byte 7
	.word _intArrayType
	.word _dboardIn1IntParam
	.dbsym e dboardIn1AltParam _dboardIn1AltParam kS[sParam]
_dboardIn2IntParam:
	.word 0
	.byte 2
	.word 0
	.word PL_getDboardIn2
	.word PL_setDboardIn2
	.word _extDboardIn1Choice
	.dbsym s dboardIn2IntParam _dboardIn2IntParam kS[sIntArray]
_dboardIn2Param::
	.word L85
	.word 3355
	.word 3355
	.word PL_parAccessReadWrite
	.byte 0
	.byte 7
	.word _intArrayType
	.word _dboardIn2IntParam
	.dbsym e dboardIn2Param _dboardIn2Param kS[sParam]
_dboardIn2AltParam::
	.word L85
	.word 3355
	.word 3355
	.word PL_parAccessReadOnly
	.byte 0
	.byte 7
	.word _intArrayType
	.word _dboardIn2IntParam
	.dbsym e dboardIn2AltParam _dboardIn2AltParam kS[sParam]
_dboardIn3IntParam:
	.word 0
	.byte 2
	.word 0
	.word PL_getDboardIn3
	.word PL_setDboardIn3
	.word _extDboardIn1Choice
	.dbsym s dboardIn3IntParam _dboardIn3IntParam kS[sIntArray]
_dboardIn3Param::
	.word L86
	.word 3356
	.word 3356
	.word PL_parAccessReadWrite
	.byte 0
	.byte 7
	.word _intArrayType
	.word _dboardIn3IntParam
	.dbsym e dboardIn3Param _dboardIn3Param kS[sParam]
_dboardIn3AltParam::
	.word L86
	.word 3356
	.word 3356
	.word PL_parAccessReadOnly
	.byte 0
	.byte 7
	.word _intArrayType
	.word _dboardIn3IntParam
	.dbsym e dboardIn3AltParam _dboardIn3AltParam kS[sParam]
_dboardIn4IntParam:
	.word 0
	.byte 2
	.word 0
	.word PL_getDboardIn4
	.word PL_setDboardIn4
	.word _extDboardIn1Choice
	.dbsym s dboardIn4IntParam _dboardIn4IntParam kS[sIntArray]
_dboardIn4Param::
	.word L87
	.word 3357
	.word 3357
	.word PL_parAccessReadWrite
	.byte 0
	.byte 7
	.word _intArrayType
	.word _dboardIn4IntParam
	.dbsym e dboardIn4Param _dboardIn4Param kS[sParam]
_dboardIn4AltParam::
	.word L87
	.word 3357
	.word 3357
	.word PL_parAccessReadOnly
	.byte 0
	.byte 7
	.word _intArrayType
	.word _dboardIn4IntParam
	.dbsym e dboardIn4AltParam _dboardIn4AltParam kS[sParam]
_defaultValues:
	.word 0
	.word L88
	.word 1
	.word L89
	.dbsym s defaultValues _defaultValues A[8:2]kS[.2]
_customValues:
	.word 0
	.word L90
	.word 1
	.word L89
	.dbsym s customValues _customValues A[8:2]kS[.2]
_defaultChoice:
	.word _intChoiceType
	.word 2
	.word _defaultValues
	.dbsym s defaultChoice _defaultChoice kS[sIntConstraint]
_customChoice:
	.word _intChoiceType
	.word 2
	.word _customValues
	.dbsym s customChoice _customChoice kS[sIntConstraint]
_defaultRoutingIntParam:
	.word 0
	.word 0
	.word PL_setDefaultRouting
	.word _defaultChoice
	.dbsym s defaultRoutingIntParam _defaultRoutingIntParam kS[sIntParam]
_customRoutingIntParam:
	.word 0
	.word 0
	.word PL_setDefaultRouting
	.word _customChoice
	.dbsym s customRoutingIntParam _customRoutingIntParam kS[sIntParam]
_defaultRoutingParam::
	.word L20
	.word 3353
	.word 0
	.word PL_parAccessReadWrite
	.byte 0
	.byte 12
	.word _intParamType
	.word _defaultRoutingIntParam
	.dbsym e defaultRoutingParam _defaultRoutingParam kS[sParam]
_customRoutingParam::
	.word L20
	.word 3353
	.word 0
	.word PL_parAccessReadWrite
	.byte 0
	.byte 12
	.word _intParamType
	.word _customRoutingIntParam
	.dbsym e customRoutingParam _customRoutingParam kS[sParam]
_dboardDefaultInputIntParam:
	.word 0
	.word 0
	.word PL_setDboardDefaultInput
	.word _defaultChoice
	.dbsym s dboardDefaultInputIntParam _dboardDefaultInputIntParam kS[sIntParam]
_dboardCustomInputIntParam:
	.word 0
	.word 0
	.word PL_setDboardDefaultInput
	.word _customChoice
	.dbsym s dboardCustomInputIntParam _dboardCustomInputIntParam kS[sIntParam]
_dboardDefaultInputParam::
	.word L20
	.word 3358
	.word 0
	.word PL_parAccessReadWrite
	.byte 0
	.byte 12
	.word _intParamType
	.word _dboardDefaultInputIntParam
	.dbsym e dboardDefaultInputParam _dboardDefaultInputParam kS[sParam]
_dboardCustomInputParam::
	.word L20
	.word 3358
	.word 0
	.word PL_parAccessReadWrite
	.byte 0
	.byte 12
	.word _intParamType
	.word _dboardCustomInputIntParam
	.dbsym e dboardCustomInputParam _dboardCustomInputParam kS[sParam]
_helpAudioGroupsStringParam:
	.word L20
	.byte 240
	.word PL_getHelpAudioGroups
	.word 0
	.word 0
	.dbsym s helpAudioGroupsStringParam _helpAudioGroupsStringParam kS[sStringParam]
_helpAudioGroupsParam::
	.word L20
	.word 3456
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 13
	.word _stringParamType
	.word _helpAudioGroupsStringParam
	.dbsym e helpAudioGroupsParam _helpAudioGroupsParam kS[sParam]
_helpAudioSaveStringParam:
	.word L20
	.byte 240
	.word PL_getHelpAudioSave
	.word 0
	.word 0
	.dbsym s helpAudioSaveStringParam _helpAudioSaveStringParam kS[sStringParam]
_helpAudioSaveParam::
	.word L20
	.word 3457
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 13
	.word _stringParamType
	.word _helpAudioSaveStringParam
	.dbsym e helpAudioSaveParam _helpAudioSaveParam kS[sParam]
_helpSdiAudioEmbedderStringParam:
	.word L20
	.byte 240
	.word PL_getHelpSdiAudioEmbedder
	.word 0
	.word 0
	.dbsym s helpSdiAudioEmbedderStringParam _helpSdiAudioEmbedderStringParam kS[sStringParam]
_helpSdiAudioEmbedderParam::
	.word L20
	.word 3458
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 13
	.word _stringParamType
	.word _helpSdiAudioEmbedderStringParam
	.dbsym e helpSdiAudioEmbedderParam _helpSdiAudioEmbedderParam kS[sParam]
_helpSetDefaultAudioStringParam:
	.word L20
	.byte 240
	.word PL_getHelpSetDefaultAudio
	.word 0
	.word 0
	.dbsym s helpSetDefaultAudioStringParam _helpSetDefaultAudioStringParam kS[sStringParam]
_helpSetDefaultAudioParam::
	.word L20
	.word 3459
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 13
	.word _stringParamType
	.word _helpSetDefaultAudioStringParam
	.dbsym e helpSetDefaultAudioParam _helpSetDefaultAudioParam kS[sParam]
_helpDtsInputAudioStringParam:
	.word L20
	.byte 240
	.word PL_getHelpDtsInputAudio
	.word 0
	.word 0
	.dbsym s helpDtsInputAudioStringParam _helpDtsInputAudioStringParam kS[sStringParam]
_helpDtsInputAudioParam::
	.word L20
	.word 3998
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 13
	.word _stringParamType
	.word _helpDtsInputAudioStringParam
	.dbsym e helpDtsInputAudioParam _helpDtsInputAudioParam kS[sParam]
_helpDtsSetDefaultAudioStringParam:
	.word L20
	.byte 240
	.word PL_getHelpDtsSetDefaultAudio
	.word 0
	.word 0
	.dbsym s helpDtsSetDefaultAudioStringParam _helpDtsSetDefaultAudioStringParam kS[sStringParam]
_helpDtsSetDefaultAudioParam::
	.word L20
	.word 3999
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 13
	.word _stringParamType
	.word _helpDtsSetDefaultAudioStringParam
	.dbsym e helpDtsSetDefaultAudioParam _helpDtsSetDefaultAudioParam kS[sParam]
_helpExternalAudioStringParam:
	.word L20
	.byte 240
	.word PL_getHelpExternalAudio
	.word 0
	.word 0
	.dbsym s helpExternalAudioStringParam _helpExternalAudioStringParam kS[sStringParam]
_helpExternalAudioParam::
	.word L20
	.word 3460
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 13
	.word _stringParamType
	.word _helpExternalAudioStringParam
	.dbsym e helpExternalAudioParam _helpExternalAudioParam kS[sParam]
_sep1StringParam:
	.word L91
	.byte 12
	.word 0
	.word 0
	.word 0
	.dbsym s sep1StringParam _sep1StringParam kS[sStringParam]
_separatorParam1::
	.word L92
	.word 2561
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 6
	.word _stringParamType
	.word _sep1StringParam
	.dbsym e separatorParam1 _separatorParam1 kS[sParam]
_hidStringParam:
	.word L93
	.byte 20
	.word 0
	.word 0
	.word 0
	.dbsym s hidStringParam _hidStringParam kS[sStringParam]
_hiddenParam::
	.word L94
	.word 2562
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 2
	.word _stringParamType
	.word _hidStringParam
	.dbsym e hiddenParam _hiddenParam kS[sParam]
_inputHeaderStringParam:
	.word L95
	.byte 20
	.word 0
	.word 0
	.word 0
	.dbsym s inputHeaderStringParam _inputHeaderStringParam kS[sStringParam]
_inputHeaderParam::
	.word L96
	.word 2563
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 10
	.word _stringParamType
	.word _inputHeaderStringParam
	.dbsym e inputHeaderParam _inputHeaderParam kS[sParam]
_outputHeaderStringParam:
	.word L97
	.byte 20
	.word 0
	.word 0
	.word 0
	.dbsym s outputHeaderStringParam _outputHeaderStringParam kS[sStringParam]
_outputHeaderParam::
	.word L20
	.word 2564
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 10
	.word _stringParamType
	.word _outputHeaderStringParam
	.dbsym e outputHeaderParam _outputHeaderParam kS[sParam]
_wbsLogoStringParam:
	.word L98
	.byte 30
	.word 0
	.word 0
	.word 0
	.dbsym s wbsLogoStringParam _wbsLogoStringParam kS[sStringParam]
_wbsLogoParam::
	.word L20
	.word 2560
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 13
	.word _stringParamType
	.word _wbsLogoStringParam
	.dbsym e wbsLogoParam _wbsLogoParam kS[sParam]
_setPageStringParam:
	.word L99
	.byte 10
	.word 0
	.word 0
	.word 0
	.dbsym s setPageStringParam _setPageStringParam kS[sStringParam]
_setPageParam::
	.word L20
	.word 2566
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 8
	.word _stringParamType
	.word _setPageStringParam
	.dbsym e setPageParam _setPageParam kS[sParam]
_helpPageStringParam:
	.word L100
	.byte 10
	.word 0
	.word 0
	.word 0
	.dbsym s helpPageStringParam _helpPageStringParam kS[sStringParam]
_helpPageParam::
	.word L20
	.word 2567
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 8
	.word _stringParamType
	.word _helpPageStringParam
	.dbsym e helpPageParam _helpPageParam kS[sParam]
_embChanLineStringParam:
	.word L101
	.byte 30
	.word 0
	.word 0
	.word 0
	.dbsym s embChanLineStringParam _embChanLineStringParam kS[sStringParam]
_embChanLineAltStringParam:
	.word L102
	.byte 30
	.word 0
	.word 0
	.word 0
	.dbsym s embChanLineAltStringParam _embChanLineAltStringParam kS[sStringParam]
_embChanLineParam::
	.word L103
	.word 2576
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 7
	.word _stringParamType
	.word _embChanLineStringParam
	.dbsym e embChanLineParam _embChanLineParam kS[sParam]
_embChanLineAltParam::
	.word L103
	.word 2576
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 7
	.word _stringParamType
	.word _embChanLineAltStringParam
	.dbsym e embChanLineAltParam _embChanLineAltParam kS[sParam]
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\dbparams.c
	.dbfunc e getLrLabel _getLrLabel fpc
;         buffer -> R10,R11
;             ix -> R12,R13
	.even
_getLrLabel::
	xcall push_xgset003C
	movw R10,R18
	movw R12,R16
	.dbline -1
	.dbline 1564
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
; // Help Text - Dashboard Disabled
; static StringParam helpDashDisabledStringParam =
; {
;    "",  		   		  // default value
;    240,                   // maximum length
;    getHelpDashDisabled,   // get function
;    NULL,                  // set function
;    NULL                   // constraint
; };
; 
; Param helpDashDisabledParam =
; {
;    "",               		      // name
;    OID_HELP_DASH_DISABLED,     	  // oid
;    EETAG_NONE,           		  // read only
;    ACCESS_READONLY,      		  // access
;    PRECISION_NONE,       		  // precision
;    WIDGET_RICH_LABEL,  			  // widget
;    &stringParamType,     		  // type
;    &helpDashDisabledStringParam   // type-specific content
; };
; 
; /************************* General Parameters END ****************************/   
; /*****************************************************************************/
; /*****************************************************************************/
; 
; /*****************************************************************************/
; /*****************************************************************************/
; /************************ Audio Routing Parameters ***************************/   
; /*****************************************************************************/
; /*****************************************************************************/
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
; // Save Audio Routing Settings
; static const NamedChoice saveValues[] =
; {
;    {  0,   "Save" },
;    {  1,   "Save" },
; };
; 
; static IntConstraint saveChoice = MAKE_INT_CHOICE(saveValues);
; 
; static IntParam audioRoutSaveIntParam =
; {
;    0,        	      // default value
;    NULL,         	  // get function
;    setAudioRoutSave,  // set function
;    &saveChoice        // constraint
; };
; 
; Param audioRoutSaveParam =
; {
;    "Audio Embedder Settings",     // name
;    OID_SAVE_AUDIO_BUT,    		  // oid
;    EETAG_NONE,          		  // tag
;    ACCESS_READWRITE,    		  // access
;    PRECISION_NONE,      		  // precision
;    WIDGET_BUTTON_PROMPT,		  // widget
;    &intParamType,       		  // type
;    &audioRoutSaveIntParam 		  // type-specific content
; };
; 
; //===========================================================================//
; // Muxed Signal for AES1 
; #ifdef COMP_ROUT
; static const NamedChoice muxAes1Values[] =
; {
; #ifdef DOLBY_DECODER
;    {   0x18, "DOLBY L" },
;    {   0x19, "DOLBY R" },
;    {   0x1A, "DOLBY C" },
;    {   0x1B, "DOLBY LFE" },
;    {   0x1C, "DOLBY Ls" },
;    {   0x1D, "DOLBY Rs" },
;    {   0x1E, "DOLBY L2" },
;    {   0x1F, "DOLBY R2" },
; #else 
; #ifndef M6205A  
;    {   0x18, "DTS L" },
;    {   0x19, "DTS R" },
;    {   0x1A, "DTS C" },
;    {   0x1B, "DTS LFE" },
;    {   0x1C, "DTS Ls" },
;    {   0x1D, "DTS Rs" },
; #ifdef DTS_NLC
;    {   0x1E, "DTS Aux L" },
;    {   0x1F, "DTS Aux R" },
; #endif
; #ifdef DTS_MULTIMERGE
;    {   0x1E, "DTS Lt" },
;    {   0x1F, "DTS Rt" },
; #endif   
; #endif
; #endif
;    {   0x10, "Ext AES1 L /SRC OFF" },
;    {   0x11, "Ext AES1 R /SRC OFF" },
;    {   0x12, "Ext AES2 L /SRC OFF" },
;    {   0x13, "Ext AES2 R /SRC OFF" },
;    {   0x14, "Ext AES1 L /SRC ON" },
;    {   0x15, "Ext AES1 R /SRC ON" },
;    {   0x16, "Ext AES2 L /SRC ON" },
;    {   0x17, "Ext AES2 R /SRC ON" },
;    {   0x00, "Emb AES1 L" },
;    {   0x01, "Emb AES1 R" },
;    {   0x02, "Emb AES2 L" },
;    {   0x03 ,"Emb AES2 R" },
;    {   0x04, "Emb AES3 L" },
;    {   0x05, "Emb AES3 R" },
;    {   0x06, "Emb AES4 L" },
;    {   0x07, "Emb AES4 R" },
;    {   0x08, "Emb AES5 L" },
;    {   0x09, "Emb AES5 R" },
;    {   0x0A, "Emb AES6 L" },
;    {   0x0B, "Emb AES6 R" },
;    {   0x0C, "Emb AES7 L" },
;    {   0x0D, "Emb AES7 R" },
;    {   0x0E, "Emb AES8 L" },
;    {   0x0F, "Emb AES8 R" },
; };
; 
; static IntConstraint muxAes1Choice = MAKE_INT_CHOICE(muxAes1Values);
; 
; static IntConstraint extMuxAes1Choice = MAKE_EXT_INT_CONSTRAINT(OID_MUX_AES_1, muxAes1Choice);
; 
; ExternalObj muxAes1ChoiceObj = MAKE_INT_CONSTRAINT_OBJECT(OID_MUX_AES_1, muxAes1Choice);
; 
; static IntArray muxAes1IntParam = 
; {
;    0,                   // default value
;    2,					// number of elements
;    NULL, 				// get current index
;    getMuxAes1,    		// get function
;    setMuxAes1,    		// set function
;    &extMuxAes1Choice    // constraint
; };
; 
; //Custom mode
; Param muxAes1Param =
; {
;    "Group1, AES1",       // name
;    OID_MUX_AES_1,   	 // oid
;    OID_MUX_AES_1,   	 // EE tag 
;    ACCESS_READWRITE,     // access
;    PRECISION_NONE,       // precision
;    WIDGET_COMBO_BOX,  	 // widget
;    &intArrayType,        // type
;    &muxAes1IntParam      // type-specific content
; };
; 
; //Default mode
; Param muxAes1AltParam =
; {
;    "Group1, AES1",       // name
;    OID_MUX_AES_1,    	 // oid
;    OID_MUX_AES_1,    	 // EE tag 
;    ACCESS_READONLY,      // access
;    PRECISION_NONE,       // precision
;    WIDGET_COMBO_BOX,  	 // widget
;    &intArrayType,        // type
;    &muxAes1IntParam      // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // Muxed Signal for AES2 
; #ifdef COMP_ROUT
; static IntArray muxAes2IntParam = 
; {
;    0,                   // default value
;    2,					// number of elements
;    NULL, 				// get current index
;    getMuxAes2,    		// get function
;    setMuxAes2,    		// set function
;    &extMuxAes1Choice    // constraint
; };
; 
; Param muxAes2Param =
; {
;    "Group1, AES2",      // name
;    OID_MUX_AES_2,   	// oid
;    OID_MUX_AES_2,   	// EE tag 
;    ACCESS_READWRITE,    // access
;    PRECISION_NONE,      // precision
;    WIDGET_COMBO_BOX,  	// widget
;    &intArrayType,       // type
;    &muxAes2IntParam     // type-specific content
; };
; 
; Param muxAes2AltParam =
; {
;    "Group1, AES2",      // name
;    OID_MUX_AES_2, 		// oid
;    OID_MUX_AES_2,  		// EE tag 
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_COMBO_BOX, 	// widget
;    &intArrayType,       // type
;    &muxAes2IntParam     // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // Muxed Signal for AES3 
; #ifdef COMP_ROUT
; static IntArray muxAes3IntParam = 
; {
;    0,                   // default value
;    2,					// number of elements
;    NULL, 				// get current index
;    getMuxAes3,    		// get function
;    setMuxAes3,    		// set function
;    &extMuxAes1Choice    // constraint
; };
; 
; Param muxAes3Param =
; {
;    "Group2, AES3", 	    // name
;    OID_MUX_AES_3,   	// oid
;    OID_MUX_AES_3,   	// EE tag 
;    ACCESS_READWRITE,    // access
;    PRECISION_NONE,      // precision
;    WIDGET_COMBO_BOX,  	// widget
;    &intArrayType,       // type
;    &muxAes3IntParam     // type-specific content
; };
; 
; Param muxAes3AltParam =
; {
;    "Group2, AES3",      // name
;    OID_MUX_AES_3, 		// oid
;    OID_MUX_AES_3,  		// EE tag 
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_COMBO_BOX,  	// widget
;    &intArrayType,       // type
;    &muxAes3IntParam     // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // Muxed Signal for AES4 
; #ifdef COMP_ROUT
; static IntArray muxAes4IntParam = 
; {
;    0,                   // default value
;    2,					// number of elements
;    NULL, 				// get current index
;    getMuxAes4,    		// get function
;    setMuxAes4,    		// set function
;    &extMuxAes1Choice    // constraint
; };
; 
; Param muxAes4Param =
; {
;    "Group2, AES4", 		// name
;    OID_MUX_AES_4,   	// oid
;    OID_MUX_AES_4,   	// EE tag 
;    ACCESS_READWRITE,    // access
;    PRECISION_NONE,      // precision
;    WIDGET_COMBO_BOX,  	// widget
;    &intArrayType,       // type
;    &muxAes4IntParam     // type-specific content
; };
; 
; Param muxAes4AltParam =
; {
;    "Group2, AES4", 	    // name
;    OID_MUX_AES_4, 		// oid
;    OID_MUX_AES_4,  		// EE tag 
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_COMBO_BOX,  	// widget
;    &intArrayType,       // type
;    &muxAes4IntParam     // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // Muxed Signal for AES5 
; #ifdef COMP_ROUT
; static IntArray muxAes5IntParam = 
; {
;    0,                   // default value
;    2,					// number of elements
;    NULL, 				// get current index
;    getMuxAes5,    		// get function
;    setMuxAes5,    		// set function
;    &extMuxAes1Choice    // constraint
; };
; 
; Param muxAes5Param =
; {
;    "Group3, AES5", 		// name
;    OID_MUX_AES_5,   	// oid
;    OID_MUX_AES_5,   	// EE tag 
;    ACCESS_READWRITE,    // access
;    PRECISION_NONE,      // precision
;    WIDGET_COMBO_BOX,  	// widget
;    &intArrayType,       // type
;    &muxAes5IntParam     // type-specific content
; };
; 
; Param muxAes5AltParam =
; {
;    "Group3, AES5", 	   	// name
;    OID_MUX_AES_5,   	// oid
;    OID_MUX_AES_5,   	// EE tag 
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_COMBO_BOX,  	// widget
;    &intArrayType,       // type
;    &muxAes5IntParam     // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // Muxed Signal for AES6 
; #ifdef COMP_ROUT
; static IntArray muxAes6IntParam = 
; {
;    0,                   // default value
;    2,					// number of elements
;    NULL, 				// get current index
;    getMuxAes6,    		// get function
;    setMuxAes6,    		// set function
;    &extMuxAes1Choice    // constraint
; };
; 
; Param muxAes6Param =
; {
;    "Group3, AES6", 		// name
;    OID_MUX_AES_6,   	// oid
;    OID_MUX_AES_6,   	// EE tag 
;    ACCESS_READWRITE,    // access
;    PRECISION_NONE,      // precision
;    WIDGET_COMBO_BOX,  	// widget
;    &intArrayType,       // type
;    &muxAes6IntParam     // type-specific content
; };
; 
; Param muxAes6AltParam =
; {
;    "Group3, AES6", 	    // name
;    OID_MUX_AES_6,   // oid
;    OID_MUX_AES_6,   // EE tag 
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_COMBO_BOX,	// widget
;    &intArrayType,       // type
;    &muxAes6IntParam     // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // Muxed Signal for AES7 
; #ifdef COMP_ROUT
; static IntArray muxAes7IntParam = 
; {
;    0,                   // default value
;    2,					// number of elements
;    NULL, 				// get current index
;    getMuxAes7,    		// get function
;    setMuxAes7,    		// set function
;    &extMuxAes1Choice    // constraint
; };
; 
; Param muxAes7Param =
; {
;    "Group4, AES7", 		// name
;    OID_MUX_AES_7,   	// oid
;    OID_MUX_AES_7,   	// EE tag 
;    ACCESS_READWRITE,    // access
;    PRECISION_NONE,      // precision
;    WIDGET_COMBO_BOX,  	// widget
;    &intArrayType,       // type
;    &muxAes7IntParam     // type-specific content
; };
; 
; Param muxAes7AltParam =
; {
;    "Group4, AES7", 	   	// name
;    OID_MUX_AES_7,   	// oid
;    OID_MUX_AES_7,   	// EE tag 
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_COMBO_BOX,  	// widget
;    &intArrayType,       // type
;    &muxAes7IntParam     // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // Muxed Signal for AES8 
; #ifdef COMP_ROUT
; static IntArray muxAes8IntParam = 
; {
;    0,                   // default value
;    2,					// number of elements
;    NULL, 				// get current index
;    getMuxAes8,    		// get function
;    setMuxAes8,    		// set function
;    &extMuxAes1Choice    // constraint
; };
; 
; Param muxAes8Param =
; {
;    "Group4, AES8", 		// name
;    OID_MUX_AES_8,   	// oid
;    OID_MUX_AES_8,   	// EE tag 
;    ACCESS_READWRITE,    // access
;    PRECISION_NONE,      // precision
;    WIDGET_COMBO_BOX,  	// widget
;    &intArrayType,       // type
;    &muxAes8IntParam     // type-specific content
; };
; 
; Param muxAes8AltParam =
; {
;    "Group4, AES8", 	   	// name
;    OID_MUX_AES_8,   	// oid
;    OID_MUX_AES_8,   	// EE tag 
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_COMBO_BOX,  	// widget
;    &intArrayType,       // type
;    &muxAes8IntParam     // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // Input Signal for Daughter board AES1 
; #ifndef M6205A
; #ifdef COMP_ROUT
; static const NamedChoice dboardIn1Values[] =
; {
;    {   0x00, "Embedded AES1 L" },
;    {   0x01, "Embedded AES1 R" },
;    {   0x02, "Embedded AES2 L" },
;    {   0x03 ,"Embedded AES2 R" },
;    {   0x04, "Embedded AES3 L" },
;    {   0x05, "Embedded AES3 R" },
;    {   0x06, "Embedded AES4 L" },
;    {   0x07, "Embedded AES4 R" },
;    {   0x08, "Embedded AES5 L" },
;    {   0x09, "Embedded AES5 R" },
;    {   0x0A, "Embedded AES6 L" },
;    {   0x0B, "Embedded AES6 R" },
;    {   0x0C, "Embedded AES7 L" },
;    {   0x0D, "Embedded AES7 R" },
;    {   0x0E, "Embedded AES8 L" },
;    {   0x0F, "Embedded AES8 R" },
;    {   0x10, "Ext AES1 L /SRC OFF" },
;    {   0x11, "Ext AES1 R /SRC OFF" },
;    {   0x12, "Ext AES2 L /SRC OFF" },
;    {   0x13, "Ext AES2 R /SRC OFF" },
;    {   0x14, "Ext AES1 L /SRC ON" },
;    {   0x15, "Ext AES1 R /SRC ON" },
;    {   0x16, "Ext AES2 L /SRC ON" },
;    {   0x17, "Ext AES2 R /SRC ON" },
; };
; 
; static IntConstraint dboardIn1Choice = MAKE_INT_CHOICE(dboardIn1Values);
; 
; static IntConstraint extDboardIn1Choice = MAKE_EXT_INT_CONSTRAINT(OID_DBOARD_IN_1, dboardIn1Choice);
; 
; ExternalObj dboardIn1ChoiceObj = MAKE_INT_CONSTRAINT_OBJECT(OID_DBOARD_IN_1, dboardIn1Choice);
; 
; static IntArray dboardIn1IntParam = 
; {
;    0,                   // default value
;    2,					// number of elements
;    NULL, 				// get current index
;    getDboardIn1,        // get function
;    setDboardIn1,        // set function
;    &extDboardIn1Choice  // constraint
; };
; 
; //Custom Mode
; Param dboardIn1Param =
; {
; #ifdef DOLBY_DECODER
;    "Dolby Encoded Pair", 	     // name
; #else
;    "AES1 (L / R)", 	     // name
; #endif
;    OID_DBOARD_IN_1,   	 // oid
;    OID_DBOARD_IN_1,   	 // EE tag 
;    ACCESS_READWRITE,     // access
;    PRECISION_NONE,       // precision
;    WIDGET_COMBO_BOX,  	 // widget
;    &intArrayType,        // type
;    &dboardIn1IntParam    // type-specific content
; };
; 
; //Default Mode
; Param dboardIn1AltParam =
; {
; #ifdef DOLBY_DECODER
;    "Dolby Encoded Pair", 	     // name
; #else
;    "AES1 (L / R)",       // name
; #endif
;    OID_DBOARD_IN_1,  	 // oid
;    OID_DBOARD_IN_1,  	 // EE tag 
;    ACCESS_READONLY,      // access
;    PRECISION_NONE,       // precision
;    WIDGET_COMBO_BOX,  	 // widget
;    &intArrayType,        // type
;    &dboardIn1IntParam    // type-specific content
; };
; #endif
; #endif
; 
; //===========================================================================//
; // Input Signal for Daughter board AES2 
; #ifndef M6205A
; #ifdef COMP_ROUT
; static IntArray dboardIn2IntParam = 
; {
;    0,                   // default value
;    2,					// number of elements
;    NULL, 				// get current index
;    getDboardIn2,    	// get function
;    setDboardIn2,    	// set function
;    &extDboardIn1Choice  // constraint
; };
; 
; Param dboardIn2Param =
; {
;    "AES2 (C / LFE)",     // name
;    OID_DBOARD_IN_2,   	 // oid
;    OID_DBOARD_IN_2,   	 // EE tag 
;    ACCESS_READWRITE,     // access
;    PRECISION_NONE,       // precision
;    WIDGET_COMBO_BOX,  	 // widget
;    &intArrayType,        // type
;    &dboardIn2IntParam    // type-specific content
; };
; 
; Param dboardIn2AltParam =
; {
;    "AES2 (C / LFE)", 	 // name
;    OID_DBOARD_IN_2,  	 // oid
;    OID_DBOARD_IN_2,  	 // EE tag 
;    ACCESS_READONLY,      // access
;    PRECISION_NONE,       // precision
;    WIDGET_COMBO_BOX,  	 // widget
;    &intArrayType,        // type
;    &dboardIn2IntParam    // type-specific content
; };
; #endif
; #endif
; 
; //===========================================================================//
; // Input Signal for Daughter board AES3 
; #ifndef M6205A
; #ifdef COMP_ROUT
; static IntArray dboardIn3IntParam = 
; {
;    0,                   // default value
;    2,					// number of elements
;    NULL, 				// get current index
;    getDboardIn3,    	// get function
;    setDboardIn3,    	// set function
;    &extDboardIn1Choice  // constraint
; };
; 
; Param dboardIn3Param =
; {
;    "AES3 (Ls / Rs)",    // name
;    OID_DBOARD_IN_3,   	// oid
;    OID_DBOARD_IN_3,   	// EE tag 
;    ACCESS_READWRITE,    // access
;    PRECISION_NONE,      // precision
;    WIDGET_COMBO_BOX,  	// widget
;    &intArrayType,       // type
;    &dboardIn3IntParam   // type-specific content
; };
; 
; Param dboardIn3AltParam =
; {
;    "AES3 (Ls / Rs)",    // name
;    OID_DBOARD_IN_3, 	// oid
;    OID_DBOARD_IN_3, 	// EE tag 
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_COMBO_BOX,  	// widget
;    &intArrayType,       // type
;    &dboardIn3IntParam   // type-specific content
; };
; #endif
; #endif
; 
; //===========================================================================//
; // Input Signal for Daughter board AES4 
; #ifndef M6205A
; #ifdef COMP_ROUT
; static IntArray dboardIn4IntParam = 
; {
;    0,                   // default value
;    2,					// number of elements
;    NULL, 				// get current index
;    getDboardIn4,    	// get function
;    setDboardIn4,    	// set function
;    &extDboardIn1Choice  // constraint
; };
; 
; Param dboardIn4Param =
; {
;    "AES4 (Aux L / R)", // name
;    OID_DBOARD_IN_4,    // oid
;    OID_DBOARD_IN_4,    // EE tag 
;    ACCESS_READWRITE,   // access
;    PRECISION_NONE,     // precision
;    WIDGET_COMBO_BOX,   // widget
;    &intArrayType,      // type
;    &dboardIn4IntParam  // type-specific content
; };
; 
; Param dboardIn4AltParam =
; {
;    "AES4 (Aux L / R)",  // name
;    OID_DBOARD_IN_4, 	// oid
;    OID_DBOARD_IN_4, 	// EE tag 
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_COMBO_BOX,  	// widget
;    &intArrayType,       // type
;    &dboardIn4IntParam   // type-specific content
; };
; #endif
; #endif
; 
; //===========================================================================//
; // Set Default Audio Routing Settings
; #ifdef COMP_ROUT
; 
; void setDefaultRouting(int s);
; 
; static const NamedChoice defaultValues[] =
; {
;    {  0,   "Go to Default Settings" },
;    {  1,   "Set" },
; };
; 
; static const NamedChoice customValues[] =
; {
;    {  0,   "Go to Custom Settings" },
;    {  1,   "Set" },
; };
; 
; static IntConstraint defaultChoice = MAKE_INT_CHOICE(defaultValues);
; static IntConstraint customChoice = MAKE_INT_CHOICE(customValues);
; 
; static IntParam defaultRoutingIntParam =
; {
;    0,                   // default value
;    NULL,         		// get function
;    setDefaultRouting,   // set function
;    &defaultChoice       // constraint
; };
; 
; static IntParam customRoutingIntParam =
; {
;    0,        		    // default value
;    NULL,         		// get function
;    setDefaultRouting,   // set function
;    &customChoice        // constraint
; };
; 
; Param defaultRoutingParam =
; {
;    "",        			     // name
;    OID_DEF_CUSTM_AUD_BUT,    // oid
;    EETAG_NONE,          	 // tag
;    ACCESS_READWRITE,    	 // access
;    PRECISION_NONE,      	 // precision
;    WIDGET_BUTTON_NO_PROMPT,	 // widget
;    &intParamType,       	 // type
;    &defaultRoutingIntParam 	 // type-specific content
; };
; 
; Param customRoutingParam =
; {
;    "",        			  	 // name
;    OID_DEF_CUSTM_AUD_BUT,    // oid
;    EETAG_NONE,          	 // tag
;    ACCESS_READWRITE,    	 // access
;    PRECISION_NONE,      	 // precision
;    WIDGET_BUTTON_NO_PROMPT,	 // widget
;    &intParamType,       	 // type
;    &customRoutingIntParam 	 // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // Set Default Inputs for Daughter board
; #ifndef M6205A
; #ifdef COMP_ROUT
; void setDboardDefaultInput(int s);
; 
; static IntParam dboardDefaultInputIntParam =
; {
;    0,        				 // default value
;    NULL,         			 // get function
;    setDboardDefaultInput,    // set function
;    &defaultChoice         	 // constraint
; };
; 
; static IntParam dboardCustomInputIntParam =
; {
;    0,        				 // default value
;    NULL,         			 // get function
;    setDboardDefaultInput,    // set function
;    &customChoice         	 // constraint
; };
; 
; Param dboardDefaultInputParam =
; {
;    "",        				     // name
;    OID_DEF_CUSTM_DB_BUT,     	 // oid
;    EETAG_NONE,          		 // tag
;    ACCESS_READWRITE,    		 // access
;    PRECISION_NONE,      		 // precision
;    WIDGET_BUTTON_NO_PROMPT,		 // widget
;    &intParamType,       		 // type
;    &dboardDefaultInputIntParam 	 // type-specific content
; };
; 
; Param dboardCustomInputParam =
; {
;    "",        				  	 // name
;    OID_DEF_CUSTM_DB_BUT,    	 // oid
;    EETAG_NONE,          		 // tag
;    ACCESS_READWRITE,    		 // access
;    PRECISION_NONE,      		 // precision
;    WIDGET_BUTTON_NO_PROMPT,		 // widget
;    &intParamType,       		 // type
;    &dboardCustomInputIntParam 	 // type-specific content
; };
; #endif
; #endif
; 
; //===========================================================================//
; // Audio Routing Help Text - Audio Groups
; static StringParam helpAudioGroupsStringParam =
; {
;    "",  		   		  // default value
;    240,                   // maximum length
;    getHelpAudioGroups,    // get function
;    NULL,                  // set function
;    NULL                   // constraint
; };
; 
; Param helpAudioGroupsParam =
; {
;    "",               	   	    // name
;    OID_HELP_AUDIO_GROUPS,     	// oid
;    EETAG_NONE,           		// read only
;    ACCESS_READONLY,      		// access
;    PRECISION_NONE,      		// precision
;    WIDGET_RICH_LABEL,  			// widget
;    &stringParamType,     		// type
;    &helpAudioGroupsStringParam  // type-specific content
; };
; 
; //===========================================================================//
; // Audio Help Text - Save
; static StringParam helpAudioSaveStringParam =
; {
;    "",  		   		// default value
;    240,                 // maximum length
;    getHelpAudioSave,    // get function
;    NULL,                // set function
;    NULL                 // constraint
; };
; 
; Param helpAudioSaveParam =
; {
;    "",               	   		// name
;    OID_HELP_SAVE_AUDIO,     	// oid
;    EETAG_NONE,           		// read only
;    ACCESS_READONLY,      		// access
;    PRECISION_NONE,       		// precision
;    WIDGET_RICH_LABEL,  			// widget
;    &stringParamType,     		// type
;    &helpAudioSaveStringParam  	// type-specific content
; };
; 
; //===========================================================================//
; // Audio Help Text - Sdi Audio Embedder
; #ifdef COMP_ROUT
; static StringParam helpSdiAudioEmbedderStringParam =
; {
;    "",  		   				// default value
;    240,                   	    // maximum length
;    getHelpSdiAudioEmbedder,     // get function
;    NULL,                 		// set function
;    NULL                  		// constraint
; };
; 
; Param helpSdiAudioEmbedderParam =
; {
;    "",               			// name
;    OID_HELP_SDI_EMBEDDER,     	// oid
;    EETAG_NONE,           		// read only
;    ACCESS_READONLY,      		// access
;    PRECISION_NONE,       		// precision
;    WIDGET_RICH_LABEL,  			// widget
;    &stringParamType,     		// type
;    &helpSdiAudioEmbedderStringParam  // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // Audio Help Text - Default Button
; #ifdef COMP_ROUT
; static StringParam helpSetDefaultAudioStringParam =
; {
;    "",  		   				// default value
;    240,                   		// maximum length
;    getHelpSetDefaultAudio,      // get function
;    NULL,                 		// set function
;    NULL                  		// constraint
; };
; 
; Param helpSetDefaultAudioParam =
; {
;    "",               		    // name
;    OID_HELP_DEFAULT_AUDIO,      // oid
;    EETAG_NONE,           		// read only
;    ACCESS_READONLY,      		// access
;    PRECISION_NONE,       		// precision
;    WIDGET_RICH_LABEL,  			// widget
;    &stringParamType,     		// type
;    &helpSetDefaultAudioStringParam  // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // DTS Help Text - DTS Input
; #ifndef M6205A
; #ifdef COMP_ROUT
; //#ifndef DOLBY_DECODER
; static StringParam helpDtsInputAudioStringParam =
; {
;    "",  		   		  		   // default value
;    240,                   		   // maximum length
;    getHelpDtsInputAudio,  		   // get function
;    NULL,                  		   // set function
;    NULL                   		   // constraint
; };
; 
; Param helpDtsInputAudioParam =
; {
;    "",                    	       // name
;    OID_HELP_DTS_IN_AUDIO,     	   // oid
;    EETAG_NONE,           		   // read only
;    ACCESS_READONLY,      		   // access
;    PRECISION_NONE,       		   // precision
;    WIDGET_RICH_LABEL,  			   // widget
;    &stringParamType,     		   // type
;    &helpDtsInputAudioStringParam   // type-specific content
; };
; //#endif
; #endif
; #endif
; 
; //===========================================================================//
; // DTS Help Text - Default Button
; #ifndef M6205A
; //#ifndef DOLBY_DECODER
; #ifdef COMP_ROUT
; static StringParam helpDtsSetDefaultAudioStringParam =
; {
;    "",  		   				   // default value
;    240,                   		   // maximum length
;    getHelpDtsSetDefaultAudio,      // get function
;    NULL,                 		   // set function
;    NULL                  		   // constraint
; };
; 
; Param helpDtsSetDefaultAudioParam =
; {
;    "",               			   // name
;    OID_HELP_DTS_DEF_AUD,     	   // oid
;    EETAG_NONE,           		   // read only
;    ACCESS_READONLY,      		   // access
;    PRECISION_NONE,       		   // precision
;    WIDGET_RICH_LABEL,  			   // widget
;    &stringParamType,     		   // type
;    &helpDtsSetDefaultAudioStringParam  // type-specific content
; };
; //#endif
; #endif
; #endif
; 
; //===========================================================================//
; // Audio Help Text - External Audio
; #ifdef COMP_ROUT
; static StringParam helpExternalAudioStringParam =
; {
;    "",  		   						// default value
;    240,                   				// maximum length
;    getHelpExternalAudio,                // get function
;    NULL,                 				// set function
;    NULL                  				// constraint
; };
; 
; Param helpExternalAudioParam =
; {
;    "",               		  			// name
;    OID_HELP_EXTERNAL_AUDIO,     		// oid
;    EETAG_NONE,           				// read only
;    ACCESS_READONLY,      				// access
;    PRECISION_NONE,       				// precision
;    WIDGET_RICH_LABEL,  					// widget
;    &stringParamType,     				// type
;    &helpExternalAudioStringParam  		// type-specific content
; };
; #endif
; 
; /********************** Audio Routing Parameters END *************************/   
; /*****************************************************************************/
; /*****************************************************************************/
; 
; /*****************************************************************************/
; /*****************************************************************************/
; /**************************** Dolby Parameters *******************************/   
; /*****************************************************************************/
; /*****************************************************************************/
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
;    &dolbyChoice    		// constraint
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
; static const NamedChoice enableValues[] =
; {
;    {   0, "Enable" },
;    {   1, "Disable" },
; };
; 
; static IntConstraint enableChoice = MAKE_INT_CHOICE(enableValues);
; 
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
; // Save Dolby Settings
; #ifdef DOLBY_DECODER
; static IntParam dolbySaveIntParam =
; {
;    0,               // default value
;    NULL,         	// get function
;    setDolbySave,    // set function
;    &saveChoice      // constraint
; };
; 
; Param dolbySaveParam =
; {
;    "Dolby Settings",        // name
;    OID_DOLBY_SAVE,    		// oid
;    EETAG_NONE,          	// tag
;    ACCESS_READWRITE,    	// access
;    PRECISION_NONE,      	// precision
;    WIDGET_BUTTON_PROMPT,	// widget
;    &intParamType,       	// type
;    &dolbySaveIntParam 		// type-specific content
; }; 
; #endif
; 
; //===========================================================================//
; // Dolby Help Text - Dialnorm
; #ifdef DOLBY_DECODER
; static StringParam helpDolbyDialnormStringParam =
; {
;    "",  		   				   // default value
;    240,                   		   // maximum length
;    getHelpDolbyDialnorm,      	   // get function
;    NULL,                 		   // set function
;    NULL                  		   // constraint
; };
; 
; Param helpDolbyDialnormParam =
; {
;    "",               			   // name
;    OID_HELP_DOLBY_DIALNORM,    	   // oid
;    EETAG_NONE,           		   // read only
;    ACCESS_READONLY,      		   // access
;    PRECISION_NONE,       		   // precision
;    WIDGET_RICH_LABEL,  			   // widget
;    &stringParamType,     		   // type
;    &helpDolbyDialnormStringParam   // type-specific content
; };
; #endif
; 
; /************************** Dolby Parameters END *****************************/   
; /*****************************************************************************/
; /*****************************************************************************/
; 
; /*****************************************************************************/
; /*****************************************************************************/
; /************************ Page Formating Parameters **************************/   
; /*****************************************************************************/
; /*****************************************************************************/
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
;    OID_LINE_ONLY,  		// oid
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
;    "Hidden Line",       // default value
;    20,                  // maximum length
;    NULL,                // get function
;    NULL,                // set function
;    NULL                 // constraint
; };
; 
; Param hiddenParam =
; {
;    "Hid",               // name
;    OID_LINE_HIDDEN,  	// oid
;    EETAG_NONE,          // tag
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_HIDDEN,    	// widget
;    &stringParamType,    // type
;    &hidStringParam     	// type-specific content
; };
; 
; //===========================================================================//
; // input header
; static StringParam inputHeaderStringParam =
; {
;    "INPUT",  	        // default value
;    20,                  // maximum length
;    NULL,                // get function
;    NULL,                // set function
;    NULL                 // constraint
; };
; 
; Param inputHeaderParam =
; {
;    "Input",                 // name
;    OID_HEADER_INPUT,  	    // oid
;    EETAG_NONE,              // tag
;    ACCESS_READONLY,         // access
;    PRECISION_NONE,          // precision
;    WIDGET_TITLE_HEADER,     // widget
;    &stringParamType,        // type
;    &inputHeaderStringParam  // type-specific content
; };
; 
; //===========================================================================//
; // output header
; static StringParam outputHeaderStringParam =
; {
;    "OUTPUT",  	   		// default value
;    20,                  // maximum length
;    NULL,                // get function
;    NULL,                // set function
;    NULL                 // constraint
; };
; 
; Param outputHeaderParam =
; {
;    "",               	     // name
;    OID_HEADER_OUTPUT,  		 // oid
;    EETAG_NONE,          	 // tag
;    ACCESS_READONLY,     	 // access
;    PRECISION_NONE,      	 // precision
;    WIDGET_TITLE_HEADER, 	 // widget
;    &stringParamType,    	 // type
;    &outputHeaderStringParam  // type-specific content
; };
; 
; //===========================================================================//
; // WBS LOGO
; static StringParam wbsLogoStringParam =
; {
;    "<h3>Ward-Beck Systems</h3>",  // default value
;    30,                   		  // maximum length
;    NULL,                 		  // get function
;    NULL,                 		  // set function
;    NULL                  		  // constraint
; };
; 
; Param wbsLogoParam =
; {
;    "",               			  // name
;    OID_LOGO_WBS,     			  // oid
;    EETAG_NONE,           		  // read only
;    ACCESS_READONLY,     		  // access
;    PRECISION_NONE,       		  // precision
;    WIDGET_RICH_LABEL,  			  // widget
;    &stringParamType,     		  // type
;    &wbsLogoStringParam  		  // type-specific content
; };
; 
; //===========================================================================//
; // Settings Page
; static StringParam setPageStringParam =
; {
;    "SETTINGS",     		 // default value
;    10,                   // maximum length
;    NULL,                 // get function
;    NULL,                 // set function
;    NULL                  // constraint
; };
; 
; Param setPageParam =
; {
;    "",               	  // name
;    OID_PAGE_SETTINGS,     // oid
;    EETAG_NONE,            // read only
;    ACCESS_READONLY,       // access
;    PRECISION_NONE,        // precision
;    WIDGET_PAGE_TAB,  	  // widget
;    &stringParamType,      // type
;    &setPageStringParam    // type-specific content
; };
; 
; //===========================================================================//
; // Help Page
; static StringParam helpPageStringParam =
; {
;    "HELP",  	   		 // default value
;    10,                   // maximum length
;    NULL,                 // get function
;    NULL,                 // set function
;    NULL                  // constraint
; };
; 
; Param helpPageParam =
; {
;    "",               	 // name
;    OID_PAGE_HELP,     	 // oid
;    EETAG_NONE,           // read only
;    ACCESS_READONLY,      // access
;    PRECISION_NONE,       // precision
;    WIDGET_PAGE_TAB,  	 // widget
;    &stringParamType,     // type
;    &helpPageStringParam  // type-specific content
; };
; 
; //===========================================================================//
; // embedded channels title
; #ifdef COMP_ROUT 
; static StringParam embChanLineStringParam =
; {
;    "SDI Embedded Audio(Custom):",    // default value
;    30,                  			 // maximum length
;    NULL,                			 // get function
;    NULL,                			 // set function
;    NULL                 			 // constraint
; };
; 
; static StringParam embChanLineAltStringParam =
; {
;    "SDI Embedded Audio(Default):",   // default value
;    30,                  			 // maximum length
;    NULL,                			 // get function
;    NULL,               				 // set function
;    NULL                 			 // constraint
; };
; 
; Param embChanLineParam =
; {
;    "sdi audio",                // name
;    OID_TITLE_EMB_CHAN,  	   // oid
;    EETAG_NONE,          	   // tag
;    ACCESS_READONLY,     	   // access
;    PRECISION_NONE,      	   // precision
;    WIDGET_TITLE_ONLY,    	   // widget
;    &stringParamType,    	   // type
;    &embChanLineStringParam     // type-specific content
; };
; 
; Param embChanLineAltParam =
; {
;    "sdi audio",                // name
;    OID_TITLE_EMB_CHAN,  	   // oid
;    EETAG_NONE,          	   // tag
;    ACCESS_READONLY,     	   // access
;    PRECISION_NONE,      	   // precision
;    WIDGET_TITLE_ONLY,    	   // widget
;    &stringParamType,    	   // type
;    &embChanLineAltStringParam  // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // left channel / right channel label 
; #ifdef COMP_ROUT
; char* getLrLabel(int ix, char* buffer) 
; { 
	.dbline 1565
;    cstrcpy(buffer, "");
	ldi R18,<L20
	ldi R19,>L20
	movw R16,R10
	xcall _cstrcpy
	.dbline 1567
;    
;    if (ix)
	tst R12
	brne X0
	tst R13
	breq L105
X0:
	.dbline 1568
;       cstrcpy(buffer, "Right Channel:");
	ldi R18,<L107
	ldi R19,>L107
	movw R16,R10
	xcall _cstrcpy
	xjmp L106
L105:
	.dbline 1570
;    else
;       cstrcpy(buffer, "Left Channel:");
	ldi R18,<L108
	ldi R19,>L108
	movw R16,R10
	xcall _cstrcpy
L106:
	.dbline 1572
; 	     
;    return buffer;
	movw R16,R10
	.dbline -2
L104:
	.dbline 0 ; func end
	xjmp pop_xgset003C
	.dbsym r buffer 10 pc
	.dbsym r ix 12 I
	.dbend
	.area lit(rom, con, rel)
_lrLabelStringParam:
	.word 0
	.byte 30
	.word 0
	.word PL_getLrLabel
	.word 0
	.word 0
	.dbstruct 0 11 sStringArray
	.dbfield 0 dval pkc
	.dbfield 2 maxLen c
	.dbfield 3 getIndex pfI
	.dbfield 5 get pfpc
	.dbfield 7 set pfV
	.dbfield 9 constraint pkS[sStringConstraint]
	.dbend
	.dbsym s lrLabelStringParam _lrLabelStringParam kS[sStringArray]
_lrLabelParam::
	.word L20
	.word 2565
	.word 0
	.word PL_parAccessReadOnly
	.byte 13
	.byte 13
	.word _stringArrayType
	.word _lrLabelStringParam
	.dbsym e lrLabelParam _lrLabelParam kS[sParam]
_dboardInAudioStringParam:
	.word L109
	.byte 30
	.word 0
	.word 0
	.word 0
	.dbsym s dboardInAudioStringParam _dboardInAudioStringParam kS[sStringParam]
_dboardInAudioAltStringParam:
	.word L110
	.byte 30
	.word 0
	.word 0
	.word 0
	.dbsym s dboardInAudioAltStringParam _dboardInAudioAltStringParam kS[sStringParam]
_dboardInAudioParam::
	.word L111
	.word 2577
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 7
	.word _stringParamType
	.word _dboardInAudioStringParam
	.dbsym e dboardInAudioParam _dboardInAudioParam kS[sParam]
_dboardInAudioAltParam::
	.word L111
	.word 2577
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 7
	.word _stringParamType
	.word _dboardInAudioAltStringParam
	.dbsym e dboardInAudioAltParam _dboardInAudioAltParam kS[sParam]
_dtsAlarms::
	.byte 0
	.byte 2
	.word L112
	.byte 1
	.byte 0
	.word L113
	.byte 2
	.byte 0
	.word L114
	.byte 3
	.byte 0
	.word L115
	.byte 4
	.byte 0
	.word L116
	.byte 5
	.byte 2
	.word L117
	.dbsym e dtsAlarms _dtsAlarms A[24:6]kS[.3]
_dtsAlarmTable:
	.word _alarmTableType
	.word 6
	.word _dtsAlarms
	.dbsym s dtsAlarmTable _dtsAlarmTable kS[sIntConstraint]
_dtsStatusIntParam::
	.word 1
	.word PL_getDtsStatus
	.word 0
	.word _dtsAlarmTable
	.dbsym e dtsStatusIntParam _dtsStatusIntParam kS[sIntParam]
_dtsStatusParam::
	.word L118
	.word 3840
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 0
	.word _intParamType
	.word _dtsStatusIntParam
	.dbsym e dtsStatusParam _dtsStatusParam kS[sParam]
_dtsModelNoStringParam:
	.word L119
	.byte 10
	.word PL_getDtsModelNo
	.word 0
	.word 0
	.dbsym s dtsModelNoStringParam _dtsModelNoStringParam kS[sStringParam]
_dtsModelNoParam::
	.word L120
	.word 3841
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 0
	.word _stringParamType
	.word _dtsModelNoStringParam
	.dbsym e dtsModelNoParam _dtsModelNoParam kS[sParam]
_dtsSerialNoInt32Param:
	.word 0,0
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
	.word L121
	.word 3842
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 0
	.word _int32ParamType
	.word _dtsSerialNoInt32Param
	.dbsym e dtsSerialNoParam _dtsSerialNoParam kS[sParam]
_dtsHardwareRevStringParam:
	.word L122
	.byte 20
	.word PL_getDtsHardwareRevString
	.word 0
	.word 0
	.dbsym s dtsHardwareRevStringParam _dtsHardwareRevStringParam kS[sStringParam]
_dtsHardwareRevParam::
	.word L123
	.word 3843
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 0
	.word _stringParamType
	.word _dtsHardwareRevStringParam
	.dbsym e dtsHardwareRevParam _dtsHardwareRevParam kS[sParam]
_dtsFirmwareRevStringParam:
	.word L124
	.byte 20
	.word PL_getDtsFirmwareRevString
	.word 0
	.word 0
	.dbsym s dtsFirmwareRevStringParam _dtsFirmwareRevStringParam kS[sStringParam]
_dtsFirmwareRevParam::
	.word L125
	.word 3844
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 0
	.word _stringParamType
	.word _dtsFirmwareRevStringParam
	.dbsym e dtsFirmwareRevParam _dtsFirmwareRevParam kS[sParam]
_dtsAlgorithmRevStringParam:
	.word L124
	.byte 20
	.word PL_getDtsAlgorithmRevString
	.word 0
	.word 0
	.dbsym s dtsAlgorithmRevStringParam _dtsAlgorithmRevStringParam kS[sStringParam]
_dtsAlgorithmRevParam::
	.word L126
	.word 3845
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 0
	.word _stringParamType
	.word _dtsAlgorithmRevStringParam
	.dbsym e dtsAlgorithmRevParam _dtsAlgorithmRevParam kS[sParam]
_dtsNlcSaveIntParam:
	.word 0
	.word 0
	.word PL_setDtsNlcSave
	.word _saveChoice
	.dbsym s dtsNlcSaveIntParam _dtsNlcSaveIntParam kS[sIntParam]
_dtsNlcSaveParam::
	.word L127
	.word 3892
	.word 0
	.word PL_parAccessReadWrite
	.byte 0
	.byte 11
	.word _intParamType
	.word _dtsNlcSaveIntParam
	.dbsym e dtsNlcSaveParam _dtsNlcSaveParam kS[sParam]
_dtsNlcPresetValues:
	.word 0
	.word L128
	.word 1
	.word L129
	.word 2
	.word L130
	.word 3
	.word L131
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
	.word L132
	.word 3890
	.word 3890
	.word PL_parAccessReadWrite
	.byte 0
	.byte 7
	.word _intParamType
	.word _dtsNlcPresetIntParam
	.dbsym e dtsNlcPresetParam _dtsNlcPresetParam kS[sParam]
_nlcTargetLevelValues:
	.word 0
	.word 39
	.word -40
	.word -1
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
	.word L133
	.word 3889
	.word 3889
	.word PL_parAccessReadWrite
	.byte 0
	.byte 3
	.word _intParamType
	.word _nlcTargetLevelIntParam
	.dbsym e nlcTargetLevelParam _nlcTargetLevelParam kS[sParam]
_nlcOutputModeValues:
	.word 0
	.word L134
	.word 1
	.word L135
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
	.word L136
	.word 3888
	.word 3888
	.word PL_parAccessReadWrite
	.byte 0
	.byte 9
	.word _intParamType
	.word _nlcOutputModeIntParam
	.dbsym e nlcOutputModeParam _nlcOutputModeParam kS[sParam]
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
	.word PL_getNlcCorrectionRatio
	.word PL_setNlcUserCorrectionRatio
	.word _nlcUserCorrectionRatioRange
	.dbsym s nlcUserCorrectionRatioIntParam _nlcUserCorrectionRatioIntParam kS[sIntParam]
_nlcUserCorrectionRatioParam::
	.word L137
	.word 3904
	.word 3904
	.word PL_parAccessReadWrite
	.byte 2
	.byte 3
	.word _intParamType
	.word _nlcUserCorrectionRatioIntParam
	.dbsym e nlcUserCorrectionRatioParam _nlcUserCorrectionRatioParam kS[sParam]
_nlcUserCorrectionRatioAltParam::
	.word L137
	.word 3920
	.word 3920
	.word PL_parAccessReadOnly
	.byte 2
	.byte 6
	.word _intParamType
	.word _nlcUserCorrectionRatioIntParam
	.dbsym e nlcUserCorrectionRatioAltParam _nlcUserCorrectionRatioAltParam kS[sParam]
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
	.word PL_getNlcUpperThreshold
	.word PL_setNlcUserUpperThreshold
	.word _nlcUserUpperThresholdRange
	.dbsym s nlcUserUpperThresholdIntParam _nlcUserUpperThresholdIntParam kS[sIntParam]
_nlcUserUpperThresholdParam::
	.word L138
	.word 3905
	.word 3905
	.word PL_parAccessReadWrite
	.byte 0
	.byte 3
	.word _intParamType
	.word _nlcUserUpperThresholdIntParam
	.dbsym e nlcUserUpperThresholdParam _nlcUserUpperThresholdParam kS[sParam]
_nlcUserUpperThresholdAltParam::
	.word L138
	.word 3921
	.word 3921
	.word PL_parAccessReadOnly
	.byte 0
	.byte 6
	.word _intParamType
	.word _nlcUserUpperThresholdIntParam
	.dbsym e nlcUserUpperThresholdAltParam _nlcUserUpperThresholdAltParam kS[sParam]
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
	.word PL_getNlcLowerThreshold
	.word PL_setNlcUserLowerThreshold
	.word _nlcUserLowerThresholdRange
	.dbsym s nlcUserLowerThresholdIntParam _nlcUserLowerThresholdIntParam kS[sIntParam]
_nlcUserLowerThresholdParam::
	.word L139
	.word 3906
	.word 3906
	.word PL_parAccessReadWrite
	.byte 0
	.byte 3
	.word _intParamType
	.word _nlcUserLowerThresholdIntParam
	.dbsym e nlcUserLowerThresholdParam _nlcUserLowerThresholdParam kS[sParam]
_nlcUserLowerThresholdAltParam::
	.word L139
	.word 3922
	.word 3922
	.word PL_parAccessReadOnly
	.byte 0
	.byte 6
	.word _intParamType
	.word _nlcUserLowerThresholdIntParam
	.dbsym e nlcUserLowerThresholdAltParam _nlcUserLowerThresholdAltParam kS[sParam]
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
	.word PL_getNlcDeadBand
	.word PL_setNlcUserDeadBand
	.word _nlcUserDeadBandRange
	.dbsym s nlcUserDeadBandIntParam _nlcUserDeadBandIntParam kS[sIntParam]
_nlcUserDeadBandParam::
	.word L140
	.word 3907
	.word 3907
	.word PL_parAccessReadWrite
	.byte 1
	.byte 3
	.word _intParamType
	.word _nlcUserDeadBandIntParam
	.dbsym e nlcUserDeadBandParam _nlcUserDeadBandParam kS[sParam]
_nlcUserDeadBandAltParam::
	.word L140
	.word 3923
	.word 3923
	.word PL_parAccessReadOnly
	.byte 1
	.byte 6
	.word _intParamType
	.word _nlcUserDeadBandIntParam
	.dbsym e nlcUserDeadBandAltParam _nlcUserDeadBandAltParam kS[sParam]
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
	.word PL_getNlcNoiseFloor
	.word PL_setNlcUserNoiseFloor
	.word _nlcUserNoiseFloorRange
	.dbsym s nlcUserNoiseFloorIntParam _nlcUserNoiseFloorIntParam kS[sIntParam]
_nlcUserNoiseFloorParam::
	.word L141
	.word 3908
	.word 3908
	.word PL_parAccessReadWrite
	.byte 0
	.byte 3
	.word _intParamType
	.word _nlcUserNoiseFloorIntParam
	.dbsym e nlcUserNoiseFloorParam _nlcUserNoiseFloorParam kS[sParam]
_nlcUserNoiseFloorAltParam::
	.word L141
	.word 3924
	.word 3924
	.word PL_parAccessReadOnly
	.byte 0
	.byte 6
	.word _intParamType
	.word _nlcUserNoiseFloorIntParam
	.dbsym e nlcUserNoiseFloorAltParam _nlcUserNoiseFloorAltParam kS[sParam]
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
	.word PL_getNlcAttackRise
	.word PL_setNlcUserAttackRise
	.word _nlcUserAttackRiseRange
	.dbsym s nlcUserAttackRiseIntParam _nlcUserAttackRiseIntParam kS[sIntParam]
_nlcUserAttackRiseParam::
	.word L142
	.word 3909
	.word 3909
	.word PL_parAccessReadWrite
	.byte 0
	.byte 3
	.word _intParamType
	.word _nlcUserAttackRiseIntParam
	.dbsym e nlcUserAttackRiseParam _nlcUserAttackRiseParam kS[sParam]
_nlcUserAttackRiseAltParam::
	.word L142
	.word 3925
	.word 3925
	.word PL_parAccessReadOnly
	.byte 0
	.byte 6
	.word _intParamType
	.word _nlcUserAttackRiseIntParam
	.dbsym e nlcUserAttackRiseAltParam _nlcUserAttackRiseAltParam kS[sParam]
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
	.word PL_getNlcReleaseFall
	.word PL_setNlcUserReleaseFall
	.word _nlcUserReleaseFallRange
	.dbsym s nlcUserReleaseFallIntParam _nlcUserReleaseFallIntParam kS[sIntParam]
_nlcUserReleaseFallParam::
	.word L143
	.word 3910
	.word 3910
	.word PL_parAccessReadWrite
	.byte 0
	.byte 3
	.word _intParamType
	.word _nlcUserReleaseFallIntParam
	.dbsym e nlcUserReleaseFallParam _nlcUserReleaseFallParam kS[sParam]
_nlcUserReleaseFallAltParam::
	.word L143
	.word 3926
	.word 3926
	.word PL_parAccessReadOnly
	.byte 0
	.byte 6
	.word _intParamType
	.word _nlcUserReleaseFallIntParam
	.dbsym e nlcUserReleaseFallAltParam _nlcUserReleaseFallAltParam kS[sParam]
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
	.word PL_getNlcFrequencyShaping
	.word PL_setNlcUserFrequencyShaping
	.word _nlcUserFrequencyShapingRange
	.dbsym s nlcUserFrequencyShapingIntParam _nlcUserFrequencyShapingIntParam kS[sIntParam]
_nlcUserFrequencyShapingParam::
	.word L144
	.word 3911
	.word 3911
	.word PL_parAccessReadWrite
	.byte 2
	.byte 3
	.word _intParamType
	.word _nlcUserFrequencyShapingIntParam
	.dbsym e nlcUserFrequencyShapingParam _nlcUserFrequencyShapingParam kS[sParam]
_nlcUserFrequencyShapingAltParam::
	.word L144
	.word 3927
	.word 3927
	.word PL_parAccessReadOnly
	.byte 2
	.byte 6
	.word _intParamType
	.word _nlcUserFrequencyShapingIntParam
	.dbsym e nlcUserFrequencyShapingAltParam _nlcUserFrequencyShapingAltParam kS[sParam]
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
	.word PL_getNlcCompressorThreshold
	.word PL_setNlcUserCompressorThreshold
	.word _nlcUserCompressorThresholdRange
	.dbsym s nlcUserCompressorThresholdIntParam _nlcUserCompressorThresholdIntParam kS[sIntParam]
_nlcUserCompressorThresholdParam::
	.word L145
	.word 3912
	.word 3912
	.word PL_parAccessReadWrite
	.byte 0
	.byte 3
	.word _intParamType
	.word _nlcUserCompressorThresholdIntParam
	.dbsym e nlcUserCompressorThresholdParam _nlcUserCompressorThresholdParam kS[sParam]
_nlcUserCompressorThresholdAltParam::
	.word L145
	.word 3928
	.word 3928
	.word PL_parAccessReadOnly
	.byte 0
	.byte 6
	.word _intParamType
	.word _nlcUserCompressorThresholdIntParam
	.dbsym e nlcUserCompressorThresholdAltParam _nlcUserCompressorThresholdAltParam kS[sParam]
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
	.word PL_getNlcCompressorRatio
	.word PL_setNlcUserCompressorRatio
	.word _nlcUserCompressorRatioRange
	.dbsym s nlcUserCompressorRatioIntParam _nlcUserCompressorRatioIntParam kS[sIntParam]
_nlcUserCompressorRatioParam::
	.word L146
	.word 3913
	.word 3913
	.word PL_parAccessReadWrite
	.byte 2
	.byte 3
	.word _intParamType
	.word _nlcUserCompressorRatioIntParam
	.dbsym e nlcUserCompressorRatioParam _nlcUserCompressorRatioParam kS[sParam]
_nlcUserCompressorRatioAltParam::
	.word L146
	.word 3929
	.word 3929
	.word PL_parAccessReadOnly
	.byte 2
	.byte 6
	.word _intParamType
	.word _nlcUserCompressorRatioIntParam
	.dbsym e nlcUserCompressorRatioAltParam _nlcUserCompressorRatioAltParam kS[sParam]
_nlcUserSaveIntParam:
	.word 0
	.word 0
	.word PL_setNlcUserSave
	.word _saveChoice
	.dbsym s nlcUserSaveIntParam _nlcUserSaveIntParam kS[sIntParam]
_nlcUserSaveParam::
	.word L132
	.word 3915
	.word 0
	.word PL_parAccessReadWrite
	.byte 0
	.byte 11
	.word _intParamType
	.word _nlcUserSaveIntParam
	.dbsym e nlcUserSaveParam _nlcUserSaveParam kS[sParam]
_targetLevel1770Values:
	.word 0
	.word L89
	.word 1
	.word L89
	.dbsym s targetLevel1770Values _targetLevel1770Values A[8:2]kS[.2]
_targetLevel1770Choice:
	.word _intChoiceType
	.word 2
	.word _targetLevel1770Values
	.dbsym s targetLevel1770Choice _targetLevel1770Choice kS[sIntConstraint]
_targetLevel1770IntParam:
	.word 0
	.word 0
	.word PL_setTargetLevel1770
	.word _targetLevel1770Choice
	.dbsym s targetLevel1770IntParam _targetLevel1770IntParam kS[sIntParam]
_targetLevel1770Param::
	.word L147
	.word 3891
	.word 0
	.word PL_parAccessReadWrite
	.byte 0
	.byte 12
	.word _intParamType
	.word _targetLevel1770IntParam
	.dbsym e targetLevel1770Param _targetLevel1770Param kS[sParam]
_helpNlcOutputModeStringParam:
	.word L20
	.byte 240
	.word PL_getHelpNlcOutputMode
	.word 0
	.word 0
	.dbsym s helpNlcOutputModeStringParam _helpNlcOutputModeStringParam kS[sStringParam]
_helpNlcOutputModeParam::
	.word L20
	.word 4000
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 13
	.word _stringParamType
	.word _helpNlcOutputModeStringParam
	.dbsym e helpNlcOutputModeParam _helpNlcOutputModeParam kS[sParam]
_helpNlcTargetLevelStringParam:
	.word L20
	.byte 240
	.word PL_getHelpNlcTargetLevel
	.word 0
	.word 0
	.dbsym s helpNlcTargetLevelStringParam _helpNlcTargetLevelStringParam kS[sStringParam]
_helpNlcTargetLevelParam::
	.word L20
	.word 4001
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 13
	.word _stringParamType
	.word _helpNlcTargetLevelStringParam
	.dbsym e helpNlcTargetLevelParam _helpNlcTargetLevelParam kS[sParam]
_helpNlcRecommendedLevelStringParam:
	.word L20
	.byte 240
	.word PL_getHelpNlcRecommendedLevel
	.word 0
	.word 0
	.dbsym s helpNlcRecommendedLevelStringParam _helpNlcRecommendedLevelStringParam kS[sStringParam]
_helpNlcRecommendedLevelParam::
	.word L20
	.word 4002
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 13
	.word _stringParamType
	.word _helpNlcRecommendedLevelStringParam
	.dbsym e helpNlcRecommendedLevelParam _helpNlcRecommendedLevelParam kS[sParam]
_helpNlcCorrRatioStringParam:
	.word L20
	.byte 240
	.word PL_getHelpNlcCorrRatio
	.word 0
	.word 0
	.dbsym s helpNlcCorrRatioStringParam _helpNlcCorrRatioStringParam kS[sStringParam]
_helpNlcCorrRatioParam::
	.word L20
	.word 4002
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 13
	.word _stringParamType
	.word _helpNlcCorrRatioStringParam
	.dbsym e helpNlcCorrRatioParam _helpNlcCorrRatioParam kS[sParam]
_helpNlcUpperThreshStringParam:
	.word L20
	.byte 240
	.word PL_getHelpNlcUpperThresh
	.word 0
	.word 0
	.dbsym s helpNlcUpperThreshStringParam _helpNlcUpperThreshStringParam kS[sStringParam]
_helpNlcUpperThreshParam::
	.word L20
	.word 4003
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 13
	.word _stringParamType
	.word _helpNlcUpperThreshStringParam
	.dbsym e helpNlcUpperThreshParam _helpNlcUpperThreshParam kS[sParam]
_helpNlcLowerThreshStringParam:
	.word L20
	.byte 240
	.word PL_getHelpNlcLowerThresh
	.word 0
	.word 0
	.dbsym s helpNlcLowerThreshStringParam _helpNlcLowerThreshStringParam kS[sStringParam]
_helpNlcLowerThreshParam::
	.word L20
	.word 4004
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 13
	.word _stringParamType
	.word _helpNlcLowerThreshStringParam
	.dbsym e helpNlcLowerThreshParam _helpNlcLowerThreshParam kS[sParam]
_helpNlcDeadBandStringParam:
	.word L20
	.byte 240
	.word PL_getHelpNlcDeadBand
	.word 0
	.word 0
	.dbsym s helpNlcDeadBandStringParam _helpNlcDeadBandStringParam kS[sStringParam]
_helpNlcDeadBandParam::
	.word L20
	.word 4005
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 13
	.word _stringParamType
	.word _helpNlcDeadBandStringParam
	.dbsym e helpNlcDeadBandParam _helpNlcDeadBandParam kS[sParam]
_helpNlcNoiseFloorStringParam:
	.word L20
	.byte 240
	.word PL_getHelpNlcNoiseFloor
	.word 0
	.word 0
	.dbsym s helpNlcNoiseFloorStringParam _helpNlcNoiseFloorStringParam kS[sStringParam]
_helpNlcNoiseFloorParam::
	.word L20
	.word 4006
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 13
	.word _stringParamType
	.word _helpNlcNoiseFloorStringParam
	.dbsym e helpNlcNoiseFloorParam _helpNlcNoiseFloorParam kS[sParam]
_helpNlcAttackRiseStringParam:
	.word L20
	.byte 240
	.word PL_getHelpNlcAttackRise
	.word 0
	.word 0
	.dbsym s helpNlcAttackRiseStringParam _helpNlcAttackRiseStringParam kS[sStringParam]
_helpNlcAttackRiseParam::
	.word L20
	.word 4007
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 13
	.word _stringParamType
	.word _helpNlcAttackRiseStringParam
	.dbsym e helpNlcAttackRiseParam _helpNlcAttackRiseParam kS[sParam]
_helpNlcReleaseFallStringParam:
	.word L20
	.byte 240
	.word PL_getHelpNlcReleaseFall
	.word 0
	.word 0
	.dbsym s helpNlcReleaseFallStringParam _helpNlcReleaseFallStringParam kS[sStringParam]
_helpNlcReleaseFallParam::
	.word L20
	.word 4008
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 13
	.word _stringParamType
	.word _helpNlcReleaseFallStringParam
	.dbsym e helpNlcReleaseFallParam _helpNlcReleaseFallParam kS[sParam]
_helpNlcCompThreshStringParam:
	.word L20
	.byte 240
	.word PL_getHelpNlcCompThresh
	.word 0
	.word 0
	.dbsym s helpNlcCompThreshStringParam _helpNlcCompThreshStringParam kS[sStringParam]
_helpNlcCompThreshParam::
	.word L20
	.word 4010
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 13
	.word _stringParamType
	.word _helpNlcCompThreshStringParam
	.dbsym e helpNlcCompThreshParam _helpNlcCompThreshParam kS[sParam]
_helpNlcCompRatioStringParam:
	.word L20
	.byte 240
	.word PL_getHelpNlcCompRatio
	.word 0
	.word 0
	.dbsym s helpNlcCompRatioStringParam _helpNlcCompRatioStringParam kS[sStringParam]
_helpNlcCompRatioParam::
	.word L20
	.word 4011
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 13
	.word _stringParamType
	.word _helpNlcCompRatioStringParam
	.dbsym e helpNlcCompRatioParam _helpNlcCompRatioParam kS[sParam]
_helpNlcPresetSaveStringParam:
	.word L20
	.byte 240
	.word PL_getHelpNlcPresetSave
	.word 0
	.word 0
	.dbsym s helpNlcPresetSaveStringParam _helpNlcPresetSaveStringParam kS[sStringParam]
_helpNlcPresetSaveParam::
	.word L20
	.word 4013
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 13
	.word _stringParamType
	.word _helpNlcPresetSaveStringParam
	.dbsym e helpNlcPresetSaveParam _helpNlcPresetSaveParam kS[sParam]
_helpNlcSaveStringParam:
	.word L20
	.byte 240
	.word PL_getHelpNlcSave
	.word 0
	.word 0
	.dbsym s helpNlcSaveStringParam _helpNlcSaveStringParam kS[sStringParam]
_helpNlcSaveParam::
	.word L20
	.word 4014
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 13
	.word _stringParamType
	.word _helpNlcSaveStringParam
	.dbsym e helpNlcSaveParam _helpNlcSaveParam kS[sParam]
_helpNlcPresetStringParam:
	.word L20
	.byte 240
	.word PL_getHelpNlcPreset
	.word 0
	.word 0
	.dbsym s helpNlcPresetStringParam _helpNlcPresetStringParam kS[sStringParam]
_helpNlcPresetParam::
	.word L20
	.word 4012
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 13
	.word _stringParamType
	.word _helpNlcPresetStringParam
	.dbsym e helpNlcPresetParam _helpNlcPresetParam kS[sParam]
_cardAlarmIntParam:
	.word 0
	.word PL_getCardAlarm
	.word 0
	.word 0
	.dbsym s cardAlarmIntParam _cardAlarmIntParam kS[sIntParam]
_cardAlarmParam::
	.word L20
	.word 513
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 0
	.word _intParamType
	.word _cardAlarmIntParam
	.dbsym e cardAlarmParam _cardAlarmParam kS[sParam]
_dbParams00::
	.word _cardAlarmParam
	.word _productParam
	.word _productFullNameParam
	.word _supplierParam
	.word _softwareParam
	.word _supportWebsiteParam
	.word _sdiStandardParam
	.word _sdiFormatParam
	.word _eAudioStatusParam
	.word _xAudioStatusParam
	.word _dtsStatusParam
	.word _wbsLogoParam
	.word _inputHeaderParam
	.word _outputHeaderParam
	.word _hiddenParam
	.word _separatorParam1
	.word _setPageParam
	.word _helpPageParam
	.word _embChanLineParam
	.word _lrLabelParam
	.word _dboardInAudioParam
	.word _audioGroupParam
	.word _audioRoutSaveParam
	.word _muxAes1Param
	.word _muxAes2Param
	.word _muxAes3Param
	.word _muxAes4Param
	.word _muxAes5Param
	.word _muxAes6Param
	.word _muxAes7Param
	.word _muxAes8Param
	.word _defaultRoutingParam
	.word _helpAudioGroupsParam
	.word _helpAudioSaveParam
	.word _helpDashDisabledParam
	.word _helpSdiAudioEmbedderParam
	.word _helpSetDefaultAudioParam
	.word _helpExternalAudioParam
	.word _dboardIn1Param
	.word _dboardIn2Param
	.word _dboardIn3Param
	.word _dboardIn4Param
	.word _dboardDefaultInputParam
	.word _helpDtsInputAudioParam
	.word _helpDtsSetDefaultAudioParam
	.word _dtsModelNoParam
	.word _dtsSerialNoParam
	.word _dtsHardwareRevParam
	.word _dtsFirmwareRevParam
	.word _dtsAlgorithmRevParam
	.word _dtsNlcSaveParam
	.word _dtsNlcPresetParam
	.word _nlcTargetLevelParam
	.word _nlcOutputModeParam
	.word _targetLevel1770Param
	.word _helpNlcOutputModeParam
	.word _helpNlcTargetLevelParam
	.word _helpNlcRecommendedLevelParam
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
	.word _nlcUserCorrectionRatioAltParam
	.word _nlcUserUpperThresholdAltParam
	.word _nlcUserLowerThresholdAltParam
	.word _nlcUserDeadBandAltParam
	.word _nlcUserNoiseFloorAltParam
	.word _nlcUserAttackRiseAltParam
	.word _nlcUserReleaseFallAltParam
	.word _nlcUserFrequencyShapingAltParam
	.word _nlcUserCompressorThresholdAltParam
	.word _nlcUserCompressorRatioAltParam
	.word _nlcUserSaveParam
	.word _helpNlcCorrRatioParam
	.word _helpNlcUpperThreshParam
	.word _helpNlcLowerThreshParam
	.word _helpNlcDeadBandParam
	.word _helpNlcNoiseFloorParam
	.word _helpNlcAttackRiseParam
	.word _helpNlcReleaseFallParam
	.word _helpNlcCompThreshParam
	.word _helpNlcCompRatioParam
	.word _helpNlcPresetParam
	.word _helpNlcPresetSaveParam
	.word _helpNlcSaveParam
	.dbsym e dbParams00 _dbParams00 A[182:91]kpkS[sParam]
_dbParams01::
	.word _cardAlarmParam
	.word _productParam
	.word _productFullNameParam
	.word _supplierParam
	.word _softwareParam
	.word _supportWebsiteParam
	.word _sdiStandardParam
	.word _sdiFormatParam
	.word _eAudioStatusParam
	.word _xAudioStatusParam
	.word _dtsStatusParam
	.word _wbsLogoParam
	.word _inputHeaderParam
	.word _outputHeaderParam
	.word _hiddenParam
	.word _separatorParam1
	.word _setPageParam
	.word _helpPageParam
	.word _embChanLineAltParam
	.word _lrLabelParam
	.word _dboardInAudioParam
	.word _audioGroupParam
	.word _audioRoutSaveParam
	.word _muxAes1AltParam
	.word _muxAes2AltParam
	.word _muxAes3AltParam
	.word _muxAes4AltParam
	.word _muxAes5AltParam
	.word _muxAes6AltParam
	.word _muxAes7AltParam
	.word _muxAes8AltParam
	.word _customRoutingParam
	.word _helpAudioGroupsParam
	.word _helpAudioSaveParam
	.word _helpDashDisabledParam
	.word _helpSdiAudioEmbedderParam
	.word _helpSetDefaultAudioParam
	.word _helpExternalAudioParam
	.word _dboardIn1Param
	.word _dboardIn2Param
	.word _dboardIn3Param
	.word _dboardIn4Param
	.word _dboardDefaultInputParam
	.word _helpDtsInputAudioParam
	.word _helpDtsSetDefaultAudioParam
	.word _dtsModelNoParam
	.word _dtsSerialNoParam
	.word _dtsHardwareRevParam
	.word _dtsFirmwareRevParam
	.word _dtsAlgorithmRevParam
	.word _dtsNlcSaveParam
	.word _dtsNlcPresetParam
	.word _nlcTargetLevelParam
	.word _nlcOutputModeParam
	.word _targetLevel1770Param
	.word _helpNlcOutputModeParam
	.word _helpNlcTargetLevelParam
	.word _helpNlcRecommendedLevelParam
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
	.word _nlcUserCorrectionRatioAltParam
	.word _nlcUserUpperThresholdAltParam
	.word _nlcUserLowerThresholdAltParam
	.word _nlcUserDeadBandAltParam
	.word _nlcUserNoiseFloorAltParam
	.word _nlcUserAttackRiseAltParam
	.word _nlcUserReleaseFallAltParam
	.word _nlcUserFrequencyShapingAltParam
	.word _nlcUserCompressorThresholdAltParam
	.word _nlcUserCompressorRatioAltParam
	.word _nlcUserSaveParam
	.word _helpNlcCorrRatioParam
	.word _helpNlcUpperThreshParam
	.word _helpNlcLowerThreshParam
	.word _helpNlcDeadBandParam
	.word _helpNlcNoiseFloorParam
	.word _helpNlcAttackRiseParam
	.word _helpNlcReleaseFallParam
	.word _helpNlcCompThreshParam
	.word _helpNlcCompRatioParam
	.word _helpNlcPresetParam
	.word _helpNlcPresetSaveParam
	.word _helpNlcSaveParam
	.dbsym e dbParams01 _dbParams01 A[182:91]kpkS[sParam]
_dbParams10::
	.word _cardAlarmParam
	.word _productParam
	.word _productFullNameParam
	.word _supplierParam
	.word _softwareParam
	.word _supportWebsiteParam
	.word _sdiStandardParam
	.word _sdiFormatParam
	.word _eAudioStatusParam
	.word _xAudioStatusParam
	.word _dtsStatusParam
	.word _wbsLogoParam
	.word _inputHeaderParam
	.word _outputHeaderParam
	.word _hiddenParam
	.word _separatorParam1
	.word _setPageParam
	.word _helpPageParam
	.word _embChanLineParam
	.word _lrLabelParam
	.word _dboardInAudioAltParam
	.word _audioGroupParam
	.word _audioRoutSaveParam
	.word _muxAes1Param
	.word _muxAes2Param
	.word _muxAes3Param
	.word _muxAes4Param
	.word _muxAes5Param
	.word _muxAes6Param
	.word _muxAes7Param
	.word _muxAes8Param
	.word _defaultRoutingParam
	.word _helpAudioGroupsParam
	.word _helpAudioSaveParam
	.word _helpDashDisabledParam
	.word _helpSdiAudioEmbedderParam
	.word _helpSetDefaultAudioParam
	.word _helpExternalAudioParam
	.word _dboardIn1AltParam
	.word _dboardIn2AltParam
	.word _dboardIn3AltParam
	.word _dboardIn4AltParam
	.word _dboardCustomInputParam
	.word _helpDtsInputAudioParam
	.word _helpDtsSetDefaultAudioParam
	.word _dtsModelNoParam
	.word _dtsSerialNoParam
	.word _dtsHardwareRevParam
	.word _dtsFirmwareRevParam
	.word _dtsAlgorithmRevParam
	.word _dtsNlcSaveParam
	.word _dtsNlcPresetParam
	.word _nlcTargetLevelParam
	.word _nlcOutputModeParam
	.word _targetLevel1770Param
	.word _helpNlcOutputModeParam
	.word _helpNlcTargetLevelParam
	.word _helpNlcRecommendedLevelParam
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
	.word _nlcUserCorrectionRatioAltParam
	.word _nlcUserUpperThresholdAltParam
	.word _nlcUserLowerThresholdAltParam
	.word _nlcUserDeadBandAltParam
	.word _nlcUserNoiseFloorAltParam
	.word _nlcUserAttackRiseAltParam
	.word _nlcUserReleaseFallAltParam
	.word _nlcUserFrequencyShapingAltParam
	.word _nlcUserCompressorThresholdAltParam
	.word _nlcUserCompressorRatioAltParam
	.word _nlcUserSaveParam
	.word _helpNlcCorrRatioParam
	.word _helpNlcUpperThreshParam
	.word _helpNlcLowerThreshParam
	.word _helpNlcDeadBandParam
	.word _helpNlcNoiseFloorParam
	.word _helpNlcAttackRiseParam
	.word _helpNlcReleaseFallParam
	.word _helpNlcCompThreshParam
	.word _helpNlcCompRatioParam
	.word _helpNlcPresetParam
	.word _helpNlcPresetSaveParam
	.word _helpNlcSaveParam
	.dbsym e dbParams10 _dbParams10 A[182:91]kpkS[sParam]
_dbParams11::
	.word _cardAlarmParam
	.word _productParam
	.word _productFullNameParam
	.word _supplierParam
	.word _softwareParam
	.word _supportWebsiteParam
	.word _sdiStandardParam
	.word _sdiFormatParam
	.word _eAudioStatusParam
	.word _xAudioStatusParam
	.word _dtsStatusParam
	.word _wbsLogoParam
	.word _inputHeaderParam
	.word _outputHeaderParam
	.word _hiddenParam
	.word _separatorParam1
	.word _setPageParam
	.word _helpPageParam
	.word _embChanLineAltParam
	.word _lrLabelParam
	.word _dboardInAudioAltParam
	.word _audioGroupParam
	.word _audioRoutSaveParam
	.word _muxAes1AltParam
	.word _muxAes2AltParam
	.word _muxAes3AltParam
	.word _muxAes4AltParam
	.word _muxAes5AltParam
	.word _muxAes6AltParam
	.word _muxAes7AltParam
	.word _muxAes8AltParam
	.word _customRoutingParam
	.word _helpAudioGroupsParam
	.word _helpAudioSaveParam
	.word _helpDashDisabledParam
	.word _helpSdiAudioEmbedderParam
	.word _helpSetDefaultAudioParam
	.word _helpExternalAudioParam
	.word _dboardIn1AltParam
	.word _dboardIn2AltParam
	.word _dboardIn3AltParam
	.word _dboardIn4AltParam
	.word _dboardCustomInputParam
	.word _helpDtsInputAudioParam
	.word _helpDtsSetDefaultAudioParam
	.word _dtsModelNoParam
	.word _dtsSerialNoParam
	.word _dtsHardwareRevParam
	.word _dtsFirmwareRevParam
	.word _dtsAlgorithmRevParam
	.word _dtsNlcSaveParam
	.word _dtsNlcPresetParam
	.word _nlcTargetLevelParam
	.word _nlcOutputModeParam
	.word _targetLevel1770Param
	.word _helpNlcOutputModeParam
	.word _helpNlcTargetLevelParam
	.word _helpNlcRecommendedLevelParam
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
	.word _nlcUserCorrectionRatioAltParam
	.word _nlcUserUpperThresholdAltParam
	.word _nlcUserLowerThresholdAltParam
	.word _nlcUserDeadBandAltParam
	.word _nlcUserNoiseFloorAltParam
	.word _nlcUserAttackRiseAltParam
	.word _nlcUserReleaseFallAltParam
	.word _nlcUserFrequencyShapingAltParam
	.word _nlcUserCompressorThresholdAltParam
	.word _nlcUserCompressorRatioAltParam
	.word _nlcUserSaveParam
	.word _helpNlcCorrRatioParam
	.word _helpNlcUpperThreshParam
	.word _helpNlcLowerThreshParam
	.word _helpNlcDeadBandParam
	.word _helpNlcNoiseFloorParam
	.word _helpNlcAttackRiseParam
	.word _helpNlcReleaseFallParam
	.word _helpNlcCompThreshParam
	.word _helpNlcCompRatioParam
	.word _helpNlcPresetParam
	.word _helpNlcPresetSaveParam
	.word _helpNlcSaveParam
	.dbsym e dbParams11 _dbParams11 A[182:91]kpkS[sParam]
_dbObjects::
	.word _muxAes1ChoiceObj
	.word _dboardIn1ChoiceObj
	.dbsym e dbObjects _dbObjects A[4:2]kpkS[sExternalObj]
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\v602\M6205\application\dbparams.c
	.dbfunc e initParams _initParams fV
	.even
_initParams::
	xcall push_xgset300C
	.dbline -1
	.dbline 4281
; }
; 
; static StringArray lrLabelStringParam = 
; {
;    0,                   // default value
;    30,					// max len // 30 = (14 + 1) * 2
;    NULL, 				// get current index
;    getLrLabel,    		// get function
;    NULL,    			// set function
;    NULL,    			// constraint
; };
; 
; Param lrLabelParam =
; {
;    "", 			   		    // name
;    OID_HEADER_LEFT_RIGHT,   // oid
;    EETAG_NONE,   			// EE tag 
;    ACCESS_READONLY,         // access
;    13,           			// precision //13 = 14 - 1
;    WIDGET_RICH_LABEL,  		// widget
;    &stringArrayType,        // type
;    &lrLabelStringParam      // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // dts input selector title
; #ifdef COMP_ROUT 
; static StringParam dboardInAudioStringParam =
; {
; #ifndef DOLBY_DECODER
;    "DTS Audio In (Custom):",         // default value
; #else
;    "DOLBY Audio In (Custom):",         // default value
; #endif
;    30,                  // maximum length
;    NULL,                // get function
;    NULL,                // set function
;    NULL                 // constraint
; };
; 
; static StringParam dboardInAudioAltStringParam =
; {
; #ifndef DOLBY_DECODER
;    "DTS Audio In (Default):",         // default value
; #else
;    "DOLBY Audio In (Default):",         // default value
; #endif
;    30,                  // maximum length
;    NULL,                // get function
;    NULL,                // set function
;    NULL                 // constraint
; };
; 
; Param dboardInAudioParam =
; {
;    "dts audio",             // name
;    OID_TITLE_IN_AUDIO,  	// oid
;    EETAG_NONE,          	// tag
;    ACCESS_READONLY,     	// access
;    PRECISION_NONE,      	// precision
;    WIDGET_TITLE_ONLY,    	// widget
;    &stringParamType,    	// type
;    &dboardInAudioStringParam   // type-specific content
; };
; 
; Param dboardInAudioAltParam =
; {
;    "dts audio",                // name
;    OID_TITLE_IN_AUDIO,  	   // oid
;    EETAG_NONE,          	   // tag
;    ACCESS_READONLY,     	   // access
;    PRECISION_NONE,      	   // precision
;    WIDGET_TITLE_ONLY,    	   // widget
;    &stringParamType,    	   // type
;    &dboardInAudioAltStringParam   // type-specific content
; };
; #endif
; 
; /********************** Page Formating Parameters END ************************/   
; /*****************************************************************************/
; /*****************************************************************************/
; 
; /*****************************************************************************/
; /*****************************************************************************/
; /***************************** DTS Parameters ********************************/   
; /*****************************************************************************/
; /*****************************************************************************/
; //===========================================================================//
; // DTS status
; #ifndef M6205A
; #ifndef DOLBY_DECODER
; const NamedAlarm dtsAlarms[] =
; {
;    { 0, ALARM_RED,   "Error" },
;    { 1, ALARM_GREEN, "Auto" },
;    { 2, ALARM_GREEN, "Pass-Through" },
;    { 3, ALARM_GREEN, "Upmix" },
;    { 4, ALARM_GREEN, "OK" },
;    { 5, ALARM_RED, "Error-Incompatible DTS Board"},
; };
;  
; static IntConstraint dtsAlarmTable = MAKE_ALARM_TABLE(dtsAlarms);
; 
; IntParam dtsStatusIntParam =
; {
;    0x01,                // default value
;    getDtsStatus,      	// get function
;    NULL,                // set function
;    &dtsAlarmTable     	// constraint
; };
; 
; Param dtsStatusParam = 
; {
;    "DTS Function",      // name
;    OID_DTS_STATUS,    	// oid
;    EETAG_NONE,          // tag
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_NONE,         // widget
;    &intParamType,       // type
;    &dtsStatusIntParam 	// type-specific content
; };
; #endif
; #endif
; 
; //===========================================================================//
; // DTS Model Number
; #ifndef M6205A
; #ifndef DOLBY_DECODER
; static StringParam dtsModelNoStringParam =
; {
;    "0000",              // default value
;    10,					//maximum length
;    getDtsModelNo,  		// get function
;    NULL,  				// set function
;    NULL      			// constraint
; };
; 
; Param dtsModelNoParam =
; {
;    "Model No.",             // name
;    OID_DTS_MODEL_NO,        // oid
;    EETAG_NONE,         		// EE tag 
;    ACCESS_READONLY,         // access
;    PRECISION_NONE,          // precision
;    WIDGET_NONE, 			// widget
;    &stringParamType,        // type
;    &dtsModelNoStringParam   // type-specific content
; };
; #endif
; #endif
; 
; //===========================================================================//
; // DTS Serial Number
; #ifndef M6205A
; #ifndef DOLBY_DECODER
; static Int32Param dtsSerialNoInt32Param =
; {
;    0,         	     // default value
;    getDtsSerialNo,   // get function
;    NULL,  			 // set function
;    NULL      		 // constraint
; };
; 
; Param dtsSerialNoParam =
; {
;    "Serial No.",             // name
;    OID_DTS_SERIAL_NO,        // oid
;    EETAG_NONE,         		 // EE tag 
;    ACCESS_READONLY,        	 // access
;    PRECISION_NONE,           // precision
;    WIDGET_NONE, 			 // widget
;    &int32ParamType,          // type
;    &dtsSerialNoInt32Param    // type-specific content
; };
; #endif
; #endif
; 
; //===========================================================================//
; // DTS Hardware Revision
; #ifndef M6205A
; #ifndef DOLBY_DECODER
; static StringParam dtsHardwareRevStringParam =
; {
;    "0.0",            		 // default value
;    20, 				 		 //maximum length
;    getDtsHardwareRevString,  // get function
;    NULL,  					 // set function
;    NULL      				 // constraint
; };
; 
; Param dtsHardwareRevParam =
; {
;    "Hardware Revision",      // name
;    OID_DTS_HARDWARE_REV,     // oid
;    EETAG_NONE,         		 // EE tag 
;    ACCESS_READONLY,        	 // access
;    PRECISION_NONE,           // precision
;    WIDGET_NONE, 			 // widget
;    &stringParamType,         // type
;    &dtsHardwareRevStringParam    // type-specific content
; };
; #endif
; #endif
; 
; //===========================================================================//
; // DTS Firmware revision
; #ifndef M6205A
; #ifndef DOLBY_DECODER
; static StringParam dtsFirmwareRevStringParam =
; {
;    "1.0",                   // default value
;    20,                   	// maximum length
;    getDtsFirmwareRevString, // get function
;    NULL,                 	// set function
;    NULL                  	// constraint
; };
; 
; Param dtsFirmwareRevParam =
; {
;    "Firmware Revision",     // name
;    OID_DTS_FIRMWARE_REV,    // oid
;    EETAG_NONE,           	// tag - store in RAM only
;    ACCESS_READONLY,    		// access
;    PRECISION_NONE,      	// precision
;    WIDGET_NONE,         	// widget
;    &stringParamType,    	// type
;    &dtsFirmwareRevStringParam  // type-specific content
; };
; #endif
; #endif
; 
; //===========================================================================//
; // DTS Algorithm revision
; #ifndef M6205A
; #ifndef DOLBY_DECODER
; static StringParam dtsAlgorithmRevStringParam =
; {
;    "1.0",                    // default value
;    20,                   	 // maximum length
;    getDtsAlgorithmRevString, // get function
;    NULL,                 	 // set function
;    NULL                  	 // constraint
; };
; 
; Param dtsAlgorithmRevParam =
; {
;    "DTS Algorithm Revision",   // name
;    OID_DTS_ALGORITHM_REV,      // oid
;    EETAG_NONE,          	   // tag - store in RAM only
;    ACCESS_READONLY,     	   // access
;    PRECISION_NONE,      	   // precision
;    WIDGET_NONE,         	   // widget
;    &stringParamType,    	   // type
;    &dtsAlgorithmRevStringParam // type-specific content
; };
; #endif
; #endif
; 
; /*************************** DTS Parameters END ******************************/   
; /*****************************************************************************/
; /*****************************************************************************/
; 
; /*****************************************************************************/
; /*****************************************************************************/
; /************************** DTS Upmix Parameters *****************************/   
; /*****************************************************************************/
; /*****************************************************************************/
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
;    0,                    // default value
;    getDtsUmLfeFunc,  	 // get function
;    setDtsUmLfeFunc,  	 // set function
;    &dtsUmLfeFuncChoice   // constraint
; };
; 
; Param dtsUmLfeFuncParam =
; {
;    "LFE Mode",              // name
;    OID_DTS_UM_LFE,         	// oid
;    OID_DTS_UM_LFE,         	// EE tag 
;    ACCESS_READWRITE,        // access
;    PRECISION_NONE,          // precision
;    WIDGET_RADIO_HORIZONTAL, // widget
;    &intParamType,           // type
;    &dtsUmLfeFuncIntParam    // type-specific content
; };
; #endif
; //===========================================================================//
; // DTS UpMix Output Mode
; #ifdef DTS_UPMIX
; static const NamedChoice dtsUmOutModeValues[] =
; {
;    {  0,  "Bypass" },
;    {  1,  "Stereo" },
; //   {  2,  "2.1"    },
; //   {  3,  "3.1"    },
; //   {  4,  "4.1"    },
;    {  5,  "5.1"    },
; //   {  6,  "6.1"    },
; //   {  7,  "7.1"    },
; };
; 
; static IntConstraint dtsUmOutModeChoice = MAKE_INT_CHOICE(dtsUmOutModeValues);
; 
; static IntParam dtsUmOutModeIntParam =
; {
;    0,            		    // default value
;    getDtsUmOutMode,  		// get function
;    setDtsUmOutMode,  		// set function
;    &dtsUmOutModeChoice      // constraint
; };
; 
; Param dtsUmOutModeParam =
; {
;    "Output Mode",             // name
;    OID_DTS_UM_OUT_MODE,       // oid
;    OID_DTS_UM_OUT_MODE,       // EE tag 
;    ACCESS_READWRITE,          // access
;    PRECISION_NONE,            // precision
;    WIDGET_RADIO_HORIZONTAL,	  // widget
;    &intParamType,             // type
;    &dtsUmOutModeIntParam      // type-specific content
; };
; #endif
; //===========================================================================//
; // Save DTS Upmix Settings
; #ifdef DTS_UPMIX
; static IntParam dtsUpmixSaveIntParam =
; {
;    0,        		 // default value
;    NULL,         	 // get function
;    setDtsUpmixSave,  // set function
;    &saveChoice       // constraint
; };
; 
; Param dtsUpmixSaveParam =
; {
;    "UpMix Settings",        // name
;    OID_DTS_UM_SAVE_SET,    	// oid
;    EETAG_NONE,          	// tag
;    ACCESS_READWRITE,    	// access
;    PRECISION_NONE,      	// precision
;    WIDGET_BUTTON_PROMPT,	// widget
;    &intParamType,       	// type
;    &dtsUpmixSaveIntParam 	// type-specific content
; };
; #endif
; 
; //===========================================================================//
; // Dts input selection
; #ifdef DTS_UPMIX
; #ifndef COMP_ROUT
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
;    getDtsSelector,    	// get function
;    setDtsSelector,    	// set function
;    &dtsChoice    		// constraint
; };
; 
; Param dtsSelectParam =
; {
;    "Upmix Input Selector",    // name
;    OID_DTS_UM_AUDIO_SOURCE,   // oid
;    OID_DTS_UM_AUDIO_SOURCE,   // EE tag 
;    ACCESS_READWRITE,          // access
;    PRECISION_NONE,            // precision
;    WIDGET_COMBO_BOX,  		  // widget
;    &intParamType,             // type
;    &dtsSelectIntParam      	  // type-specific content
; }; 
; #endif
; #endif
; 
; //===========================================================================//
; // DTS Help Text - Input Selector
; #ifdef DTS_UPMIX
; static StringParam helpDtsSelectorStringParam =
; {
;    "",  		   		  // default value
;    240,                   // maximum length
;    getHelpDtsSelector,    // get function
;    NULL,                  // set function
;    NULL                   // constraint
; };
; 
; Param helpDtsSelectorParam =
; {
;    "",               	          // name
;    OID_HELP_DTS_SELECTOR,     	  // oid
;    EETAG_NONE,           		  // read only
;    ACCESS_READONLY,      		  // access
;    PRECISION_NONE,       		  // precision
;    WIDGET_RICH_LABEL,  			  // widget
;    &stringParamType,     		  // type
;    &helpDtsSelectorStringParam    // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // DTS Help Text - Output Mode
; #ifdef DTS_UPMIX
; static StringParam helpOutputModeStringParam =
; {
;    "",  		   		  // default value
;    240,                   // maximum length
;    getHelpOutputMode,     // get function
;    NULL,                  // set function
;    NULL                   // constraint
; };
; 
; Param helpOutputModeParam =
; {
;    "",               	       // name
;    OID_HELP_OUTPUT_MODE,  	   // oid
;    EETAG_NONE,           	   // read only
;    ACCESS_READONLY,      	   // access
;    PRECISION_NONE,       	   // precision
;    WIDGET_RICH_LABEL,  		   // widget
;    &stringParamType,     	   // type
;    &helpOutputModeStringParam  // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // DTS Help Text - Output Mode 2
; #ifdef DTS_UPMIX
; static StringParam helpOutputMode2StringParam =
; {
;    "",  		   		  // default value
;    240,                   // maximum length
;    getHelpOutputMode2,    // get function
;    NULL,                  // set function
;    NULL                   // constraint
; };
; 
; Param helpOutputMode2Param =
; {
;    "",               	       // name
;    OID_HELP_OUTPUT_MODE_2,     // oid
;    EETAG_NONE,           	   // read only
;    ACCESS_READONLY,      	   // access
;    PRECISION_NONE,       	   // precision
;    WIDGET_RICH_LABEL,  		   // widget
;    &stringParamType,     	   // type
;    &helpOutputMode2StringParam // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // DTS Help Text - LFE Mode
; #ifdef DTS_UPMIX
; static StringParam helpLfeModeStringParam =
; {
;    "",  		   		  // default value
;    240,                   // maximum length
;    getHelpLfeMode,        // get function
;    NULL,                  // set function
;    NULL                   // constraint
; };
; 
; Param helpLfeModeParam =
; {
;    "",                 	     // name
;    OID_HELP_LFE_MODE,     	 // oid
;    EETAG_NONE,           	 // read only
;    ACCESS_READONLY,      	 // access
;    PRECISION_NONE,      	 // precision
;    WIDGET_RICH_LABEL,  		 // widget
;    &stringParamType,     	 // type
;    &helpLfeModeStringParam   // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // DTS Help Text - Save
; #ifdef DTS_UPMIX
; static StringParam helpDtsSaveStringParam =
; {
;    "",  		   		// default value
;    240,                 // maximum length
;    getHelpDtsSave,      // get function
;    NULL,                // set function
;    NULL                 // constraint
; };
; 
; Param helpDtsSaveParam =
; {
;    "",                 	    // name
;    OID_HELP_DTS_SAVE,     	// oid
;    EETAG_NONE,            	// read only
;    ACCESS_READONLY,         // access
;    PRECISION_NONE,          // precision
;    WIDGET_RICH_LABEL,  		// widget
;    &stringParamType,     	// type
;    &helpDtsSaveStringParam  // type-specific content
; };
; #endif
; 
; /************************ DTS Upmix Parameters END ***************************/   
; /*****************************************************************************/
; /*****************************************************************************/
; 
; /*****************************************************************************/
; /*****************************************************************************/
; /************************ DTS Multimerge Parameters **************************/   
; /*****************************************************************************/
; /*****************************************************************************/
; //===========================================================================//
; // DTS Multimerge Input Source
; #ifdef DTS_MULTIMERGE
; static const NamedChoice dtsMmInSourceValues[] =
; {
;    {  0,  "AES1~AES3 (5.1)" },
;    {  1,  "AES4 (2.0)" },
; };
; 
; static IntConstraint dtsMmInSourceChoice = MAKE_INT_CHOICE(dtsMmInSourceValues);
; 
; static IntParam dtsMmInSourceIntParam =
; {
;    0,            			// default value
;    getDtsMmInSource,  		// get function
;    setDtsMmInSource,  		// set function
;    &dtsMmInSourceChoice     // constraint
; };
; 
; Param dtsMmInSourceParam =
; {
;    "Input Source (Mode)",             // name
;    OID_DTS_MM_IN_SOURCE,         	  // oid
;    OID_DTS_MM_IN_SOURCE,         	  // EE tag 
;    ACCESS_READWRITE,        		  // access
;    PRECISION_NONE,          		  // precision
;    WIDGET_RADIO_HORIZONTAL, 		  // widget
;    &intParamType,           		  // type
;    &dtsMmInSourceIntParam        	  // type-specific content
; };
; #endif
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
;    0,            		    // default value
;    getDtsMmOutMode,  		// get function
;    setDtsMmOutMode,  		// set function
;    &dtsMmOutModeChoice      // constraint
; };
; 
; Param dtsMmOutModeParam =
; {
;    "Output Mode",               // name
;    OID_DTS_MM_OUT_MODE,         // oid
;    OID_DTS_MM_OUT_MODE,         // EE tag 
;    ACCESS_READWRITE,        	// access
;    PRECISION_NONE,          	// precision
;    WIDGET_RADIO_HORIZONTAL, 	// widget
;    &intParamType,           	// type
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
;    0,            			// default value
;    getDtsMmUmLfeCut,  		// get function
;    setDtsMmUmLfeCut,  		// set function
;    &dtsMmUmLfeCutChoice     // constraint
; };
; 
; Param dtsMmUmLfeCutParam =
; {
;    "Upmix LFE Cutoff (Hz)",       // name
;    OID_DTS_MM_UM_LFE_CUT,         // oid
;    OID_DTS_MM_UM_LFE_CUT,         // EE tag 
;    ACCESS_READWRITE,        	  // access
;    PRECISION_NONE,          	  // precision
;    WIDGET_COMBO_BOX, 			  // widget
;    &intParamType,           	  // type
;    &dtsMmUmLfeCutIntParam         // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // DTS Multimerge Downmix Lfe Cutoff
; #ifdef DTS_MULTIMERGE
; static const NamedChoice dtsMmDmLfeCutValues[] =
; {
;    {  0,  "Pass Through" },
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
;    0,                     // default value
;    getDtsMmDmLfeCut,  	  // get function
;    setDtsMmDmLfeCut,  	  // set function
;    &dtsMmDmLfeCutChoice   // constraint
; };
; 
; Param dtsMmDmLfeCutParam =
; {
;    "Downmix LFE Cutoff (Hz)",     // name
;    OID_DTS_MM_DM_LFE_CUT,         // oid
;    OID_DTS_MM_DM_LFE_CUT,         // EE tag 
;    ACCESS_READWRITE,        	  // access
;    PRECISION_NONE,          	  // precision
;    WIDGET_COMBO_BOX, 			  // widget
;    &intParamType,           	  // type
;    &dtsMmDmLfeCutIntParam         // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // Save DTS Multimerge Settings
; #ifdef DTS_MULTIMERGE
; static IntParam dtsMmSaveIntParam =
; {
;    0,        	  // default value
;    NULL,          // get function
;    setDtsMmSave,  // set function
;    &saveChoice    // constraint
; };
; 
; Param dtsMmSaveParam =
; {
;    "MultiMerge Settings",        // name
;    OID_DTS_MM_SAVE_SET,    		 // oid
;    EETAG_NONE,          		 // tag
;    ACCESS_READWRITE,    		 // access
;    PRECISION_NONE,      		 // precision
;    WIDGET_BUTTON_PROMPT,		 // widget
;    &intParamType,       		 // type
;    &dtsMmSaveIntParam 			 // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // DTS MM Help Text - Output Mode
; #ifdef DTS_MULTIMERGE
; static StringParam helpMmOutputModeStringParam =
; {
;    "",  		          // default value
;    240,                   // maximum length
;    getHelpMmOutputMode,   // get function
;    NULL,                  // set function
;    NULL                   // constraint
; };
; 
; Param helpMmOutputModeParam =
; {
;    "",               		    // name
;    OID_HELP_MM_OUTPUT_MODE,     // oid
;    EETAG_NONE,           		// read only
;    ACCESS_READONLY,      		// access
;    PRECISION_NONE,       		// precision
;    WIDGET_RICH_LABEL,  			// widget
;    &stringParamType,     		// type
;    &helpMmOutputModeStringParam // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // DTS MM Help Text - Upmix Lfe Cutoff
; #ifdef DTS_MULTIMERGE
; static StringParam helpMmUmLfeCutStringParam =
; {
;    "",  		   		  // default value
;    240,                   // maximum length
;    getHelpMmUmLfeCut,  	  // get function
;    NULL,                  // set function
;    NULL                   // constraint
; };
; 
; Param helpMmUmLfeCutParam =
; {
;    "",               	   	   // name
;    OID_HELP_MM_UM_LFE_CUT,     // oid
;    EETAG_NONE,           	   // read only
;    ACCESS_READONLY,      	   // access
;    PRECISION_NONE,       	   // precision
;    WIDGET_RICH_LABEL,  		   // widget
;    &stringParamType,     	   // type
;    &helpMmUmLfeCutStringParam  // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // DTS MM Help Text - Downmix Lfe Cutoff
; #ifdef DTS_MULTIMERGE
; static StringParam helpMmDmLfeCutStringParam =
; {
;    "",  		   		// default value
;    240,                 // maximum length
;    getHelpMmDmLfeCut,  	// get function
;    NULL,                // set function
;    NULL                 // constraint
; };
; 
; Param helpMmDmLfeCutParam =
; {
;    "",               	      // name
;    OID_HELP_MM_DM_LFE_CUT,    // oid
;    EETAG_NONE,           	  // read only
;    ACCESS_READONLY,      	  // access
;    PRECISION_NONE,       	  // precision
;    WIDGET_RICH_LABEL,  		  // widget
;    &stringParamType,     	  // type
;    &helpMmDmLfeCutStringParam // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // DTS MM Help Text - Save Button
; #ifdef DTS_MULTIMERGE
; static StringParam helpDtsMmSaveStringParam =
; {
;    "",  		   			 // default value
;    240,                   	 // maximum length
;    getHelpDtsMmSave,  		 // get function
;    NULL,                 	 // set function
;    NULL                  	 // constraint
; };
; 
; Param helpDtsMmSaveParam =
; {
;    "",               	     // name
;    OID_HELP_DTS_MM_SAVE,     // oid
;    EETAG_NONE,           	 // read only
;    ACCESS_READONLY,      	 // access
;    PRECISION_NONE,       	 // precision
;    WIDGET_RICH_LABEL,  		 // widget
;    &stringParamType,     	 // type
;    &helpDtsMmSaveStringParam // type-specific content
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
; /********************** DTS Multimerge Parameters END ************************/   
; /*****************************************************************************/
; /*****************************************************************************/
; 
; /*****************************************************************************/
; /*****************************************************************************/
; /**************************** DTS NLC Parameters *****************************/   
; /*****************************************************************************/
; /*****************************************************************************/
; //===========================================================================//
; // Save DTS NLC Settings
; #ifdef DTS_NLC
; static IntParam dtsNlcSaveIntParam =
; {
;    0,        	    // default value
;    NULL,         	// get function
;    setDtsNlcSave,   // set function
;    &saveChoice      // constraint
; };
; 
; Param dtsNlcSaveParam =
; {
;    "NLC Settings",          // name
;    OID_DTS_NLC_SAVE_SET,    // oid
;    EETAG_NONE,          	// tag
;    ACCESS_READWRITE,    	// access
;    PRECISION_NONE,      	// precision
;    WIDGET_BUTTON_PROMPT,	// widget
;    &intParamType,       	// type
;    &dtsNlcSaveIntParam 		// type-specific content
; };
; #endif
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
;    0,            	      // default value
;    getDtsNlcPreset,  	  // get function
;    setDtsNlcPreset,  	  // set function
;    &dtsNlcPresetChoice    // constraint
; };
; 
; Param dtsNlcPresetParam =
; {
;    "Preset",               // name
;    OID_DTS_NLC_PRESET,     // oid
;    OID_DTS_NLC_PRESET,     // EE tag 
;    ACCESS_READWRITE,       // access
;    PRECISION_NONE,         // precision
;    WIDGET_COMBO_BOX, 	   // widget
;    &intParamType,          // type
;    &dtsNlcPresetIntParam   // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // DTS NLC Target Level
; #ifdef DTS_NLC
; static const int nlcTargetLevelValues[] =
; {
;      0,  39, //value min, max
;    -40,  -1, //display min, max
; };
; 
; static IntConstraint nlcTargetLevelRange = MAKE_INT_RANGE(nlcTargetLevelValues);
; 
; static IntParam nlcTargetLevelIntParam =
; {
;    0,            		// default value
;    getNlcTargetLevel,   // get function
;    setNlcTargetLevel,   // set function
;    &nlcTargetLevelRange // constraint
; };
; 
; Param nlcTargetLevelParam =
; {
;    "ITU-R BS.1770 Target Loudness (LKFS)",             // name
;    OID_NLC_TARGET_LEVEL,     // oid
;    OID_NLC_TARGET_LEVEL,     // EE tag 
;    ACCESS_READWRITE,         // access
;    PRECISION_NONE,           // precision
;    WIDGET_SLIDER_HORIZONTAL, // widget
;    &intParamType,            // type
;    &nlcTargetLevelIntParam   // type-specific content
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
;    0,            	      // default value
;    getNlcOutputMode,  	  // get function
;    setNlcOutputMode,  	  // set function
;    &nlcOutputModeChoice   // constraint
; };
; 
; Param nlcOutputModeParam =
; {
;    "Output Mode",           // name
;    OID_NLC_OUTPUT_MODE,     // oid
;    OID_NLC_OUTPUT_MODE,     // EE tag 
;    ACCESS_READWRITE,        // access
;    PRECISION_NONE,          // precision
;    WIDGET_RADIO_HORIZONTAL, // widget
;    &intParamType,           // type
;    &nlcOutputModeIntParam   // type-specific content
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
;    80,            				   // default value
;    getNlcCorrectionRatio,  		   // get function
;    setNlcUserCorrectionRatio,  	   // set function
;    &nlcUserCorrectionRatioRange    // constraint
; };
; 
; Param nlcUserCorrectionRatioParam =
; {
;    "Correction Ratio",              // name
;    OID_NLC_USER_CORRECTION,         // oid
;    OID_NLC_USER_CORRECTION,         // EE tag 
;    ACCESS_READWRITE,        		// access
;    PRECISION_2,          			// precision
;    WIDGET_SLIDER_HORIZONTAL, 		// widget
;    &intParamType,           		// type
;    &nlcUserCorrectionRatioIntParam  // type-specific content
; };
; 
; Param nlcUserCorrectionRatioAltParam =
; {
;    "Correction Ratio",               // name
;    OID_NLC_USER_CORRECTION_ALT,      // oid
;    OID_NLC_USER_CORRECTION_ALT,      // EE tag 
;    ACCESS_READONLY,        			 // access
;    PRECISION_2,          			 // precision
;    WIDGET_TEXTBOX, 					 // widget
;    &intParamType,           		 // type
;    &nlcUserCorrectionRatioIntParam   // type-specific content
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
;    0,            			     // default value
;    getNlcUpperThreshold,  		 // get function
;    setNlcUserUpperThreshold,  	 // set function
;    &nlcUserUpperThresholdRange   // constraint
; };
; 
; Param nlcUserUpperThresholdParam =
; {
;    "Upper Threshold (db)",        	 // name
;    OID_NLC_USER_UPPER_TH,         	 // oid
;    OID_NLC_USER_UPPER_TH,         	 // EE tag 
;    ACCESS_READWRITE,        		 // access
;    PRECISION_NONE,          		 // precision
;    WIDGET_SLIDER_HORIZONTAL, 		 // widget
;    &intParamType,           		 // type
;    &nlcUserUpperThresholdIntParam    // type-specific content
; };
; 
; Param nlcUserUpperThresholdAltParam =
; {
;    "Upper Threshold (db)",            // name
;    OID_NLC_USER_UPPER_TH_ALT,         // oid
;    OID_NLC_USER_UPPER_TH_ALT,         // EE tag 
;    ACCESS_READONLY,        			  // access
;    PRECISION_NONE,          		  // precision
;    WIDGET_TEXTBOX, 					  // widget
;    &intParamType,           		  // type
;    &nlcUserUpperThresholdIntParam     // type-specific content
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
;    0,            				 // default value
;    getNlcLowerThreshold,  		 // get function
;    setNlcUserLowerThreshold,  	 // set function
;    &nlcUserLowerThresholdRange   // constraint
; };
; 
; Param nlcUserLowerThresholdParam =
; {
;    "Lower Threshold (db)",             // name
;    OID_NLC_USER_LOWER_TH,         	   // oid
;    OID_NLC_USER_LOWER_TH,         	   // EE tag 
;    ACCESS_READWRITE,        		   // access
;    PRECISION_NONE,          		   // precision
;    WIDGET_SLIDER_HORIZONTAL,		   // widget
;    &intParamType,           		   // type
;    &nlcUserLowerThresholdIntParam      // type-specific content
; };
; 
; Param nlcUserLowerThresholdAltParam =
; {
;    "Lower Threshold (db)",            // name
;    OID_NLC_USER_LOWER_TH_ALT,         // oid
;    OID_NLC_USER_LOWER_TH_ALT,         // EE tag 
;    ACCESS_READONLY,        			  // access
;    PRECISION_NONE,          		  // precision
;    WIDGET_TEXTBOX, 					  // widget
;    &intParamType,           		  // type
;    &nlcUserLowerThresholdIntParam     // type-specific content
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
;    12,            			// default value
;    getNlcDeadBand,  		// get function
;    setNlcUserDeadBand,  	// set function
;    &nlcUserDeadBandRange    // constraint
; };
; 
; Param nlcUserDeadBandParam =
; {
;    "Dead Band (db)",             // name
;    OID_NLC_USER_DEAD_BAND,       // oid
;    OID_NLC_USER_DEAD_BAND,       // EE tag 
;    ACCESS_READWRITE,        	 // access
;    PRECISION_1,          		 // precision
;    WIDGET_SLIDER_HORIZONTAL, 	 // widget
;    &intParamType,           	 // type
;    &nlcUserDeadBandIntParam      // type-specific content
; };
; 
; Param nlcUserDeadBandAltParam =
; {
;    "Dead Band (db)",             // name
;    OID_NLC_USER_DEAD_BAND_ALT,   // oid
;    OID_NLC_USER_DEAD_BAND_ALT,   // EE tag 
;    ACCESS_READONLY,       		 // access
;    PRECISION_1,          		 // precision
;    WIDGET_TEXTBOX, 				 // widget
;    &intParamType,           	 // type
;    &nlcUserDeadBandIntParam      // type-specific content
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
;    30,           			  // default value
;    getNlcNoiseFloor,  		  // get function
;    setNlcUserNoiseFloor,  	  // set function
;    &nlcUserNoiseFloorRange    // constraint
; };
; 
; Param nlcUserNoiseFloorParam =
; {
;    "Noise Floor (db)",          // name
;    OID_NLC_USER_NOISE_FLOOR,    // oid
;    OID_NLC_USER_NOISE_FLOOR,    // EE tag 
;    ACCESS_READWRITE,        	// access
;    PRECISION_NONE,          	// precision
;    WIDGET_SLIDER_HORIZONTAL, 	// widget
;    &intParamType,           	// type
;    &nlcUserNoiseFloorIntParam   // type-specific content
; };
; 
; Param nlcUserNoiseFloorAltParam =
; {
;    "Noise Floor (db)",             // name
;    OID_NLC_USER_NOISE_FLOOR_ALT,   // oid
;    OID_NLC_USER_NOISE_FLOOR_ALT,   // EE tag 
;    ACCESS_READONLY,        		   // access
;    PRECISION_NONE,          	   // precision
;    WIDGET_TEXTBOX, 				   // widget
;    &intParamType,           	   // type
;    &nlcUserNoiseFloorIntParam      // type-specific content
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
;    50,            				 // default value
;    getNlcAttackRise,  			 // get function
;    setNlcUserAttackRise,  		 // set function
;    &nlcUserAttackRiseRange       // constraint
; };
; 
; Param nlcUserAttackRiseParam =
; {
;    "Attack/Rise (ms)",             // name
;    OID_NLC_USER_ATTACK_RISE,       // oid
;    OID_NLC_USER_ATTACK_RISE,       // EE tag 
;    ACCESS_READWRITE,        	   // access
;    PRECISION_NONE,          	   // precision
;    WIDGET_SLIDER_HORIZONTAL, 	   // widget
;    &intParamType,           	   // type
;    &nlcUserAttackRiseIntParam      // type-specific content
; };
; 
; Param nlcUserAttackRiseAltParam =
; {
;    "Attack/Rise (ms)",             // name
;    OID_NLC_USER_ATTACK_RISE_ALT,   // oid
;    OID_NLC_USER_ATTACK_RISE_ALT,   // EE tag 
;    ACCESS_READONLY,        		   // access
;    PRECISION_NONE,          	   // precision
;    WIDGET_TEXTBOX, 				   // widget
;    &intParamType,           	   // type
;    &nlcUserAttackRiseIntParam      // type-specific content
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
;    220,            		          // default value
;    getNlcReleaseFall,  			  // get function
;    setNlcUserReleaseFall,  		  // set function
;    &nlcUserReleaseFallRange       // constraint
; };
; 
; Param nlcUserReleaseFallParam =
; {
;    "Release/Fall (ms)",             // name
;    OID_NLC_USER_RELEASE_FALL,       // oid
;    OID_NLC_USER_RELEASE_FALL,       // EE tag 
;    ACCESS_READWRITE,        		// access
;    PRECISION_NONE,          		// precision
;    WIDGET_SLIDER_HORIZONTAL, 		// widget
;    &intParamType,           		// type
;    &nlcUserReleaseFallIntParam      // type-specific content
; };
; 
; Param nlcUserReleaseFallAltParam =
; {
;    "Release/Fall (ms)",             // name
;    OID_NLC_USER_RELEASE_FALL_ALT,   // oid
;    OID_NLC_USER_RELEASE_FALL_ALT,   // EE tag 
;    ACCESS_READONLY,        			// access
;    PRECISION_NONE,          		// precision
;    WIDGET_TEXTBOX, 					// widget
;    &intParamType,           		// type
;    &nlcUserReleaseFallIntParam      // type-specific content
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
;    0,            				     // default value
;    getNlcFrequencyShaping,  		 // get function
;    setNlcUserFrequencyShaping,  	 // set function
;    &nlcUserFrequencyShapingRange     // constraint
; };
; 
; Param nlcUserFrequencyShapingParam =
; {
;    "Frequency Shaping",               // name
;    OID_NLC_USER_FREQ_SHAPING,         // oid
;    OID_NLC_USER_FREQ_SHAPING,         // EE tag 
;    ACCESS_READWRITE,        		  // access
;    PRECISION_2,          			  // precision
;    WIDGET_SLIDER_HORIZONTAL, 		  // widget
;    &intParamType,           		  // type
;    &nlcUserFrequencyShapingIntParam   // type-specific content
; };
; 
; Param nlcUserFrequencyShapingAltParam =
; {
;    "Frequency Shaping",                	 // name
;    OID_NLC_USER_FREQ_SHAPING_ALT,        // oid
;    OID_NLC_USER_FREQ_SHAPING_ALT,        // EE tag 
;    ACCESS_READONLY,        				 // access
;    PRECISION_2,          				 // precision
;    WIDGET_TEXTBOX, 						 // widget
;    &intParamType,           			 // type
;    &nlcUserFrequencyShapingIntParam      // type-specific content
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
;    5,            					    // default value
;    getNlcCompressorThreshold,  			// get function
;    setNlcUserCompressorThreshold,  		// set function
;    &nlcUserCompressorThresholdRange     // constraint
; };
; 
; Param nlcUserCompressorThresholdParam =
; {
;    "Compressor Threshold (db)",             // name
;    OID_NLC_USER_COMP_THRESH,         		// oid
;    OID_NLC_USER_COMP_THRESH,        		// EE tag 
;    ACCESS_READWRITE,        				// access
;    PRECISION_NONE,          				// precision
;    WIDGET_SLIDER_HORIZONTAL, 				// widget
;    &intParamType,           				// type
;    &nlcUserCompressorThresholdIntParam      // type-specific content
; };
; 
; Param nlcUserCompressorThresholdAltParam =
; {
;    "Compressor Threshold (db)",             // name
;    OID_NLC_USER_COMP_THRESH_ALT,         	// oid
;    OID_NLC_USER_COMP_THRESH_ALT,         	// EE tag 
;    ACCESS_READONLY,        					// access
;    PRECISION_NONE,          				// precision
;    WIDGET_TEXTBOX, 							// widget
;    &intParamType,           				// type
;    &nlcUserCompressorThresholdIntParam      // type-specific content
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
;    50,            				   // default value
;    getNlcCompressorRatio,  		   // get function
;    setNlcUserCompressorRatio,  	   // set function
;    &nlcUserCompressorRatioRange    // constraint
; };
; 
; Param nlcUserCompressorRatioParam =
; {
;    "Compressor Ratio",              // name
;    OID_NLC_USER_COMP_RATIO,         // oid
;    OID_NLC_USER_COMP_RATIO,         // EE tag 
;    ACCESS_READWRITE,        		// access
;    PRECISION_2,          			// precision
;    WIDGET_SLIDER_HORIZONTAL, 		// widget
;    &intParamType,           		// type
;    &nlcUserCompressorRatioIntParam  // type-specific content
; };
; 
; Param nlcUserCompressorRatioAltParam =
; {
;    "Compressor Ratio",                 // name
;    OID_NLC_USER_COMP_RATIO_ALT,        // oid
;    OID_NLC_USER_COMP_RATIO_ALT,        // EE tag 
;    ACCESS_READONLY,        			   // access
;    PRECISION_2,          			   // precision
;    WIDGET_TEXTBOX, 					   // widget
;    &intParamType,           		   // type
;    &nlcUserCompressorRatioIntParam     // type-specific content
; };
; #endif
; 
; 
; //===========================================================================//
; // Save DTS NLC User Settings
; #ifdef DTS_NLC
; static IntParam nlcUserSaveIntParam =
; {
;    0,        		   // default value
;    NULL,         	   // get function
;    setNlcUserSave,     // set function
;    &saveChoice         // constraint
; };
; 
; Param nlcUserSaveParam =
; {
;    "Preset",             // name
;    OID_NLC_USER_SAVE,    // oid
;    EETAG_NONE,           // tag
;    ACCESS_READWRITE,     // access
;    PRECISION_NONE,       // precision
;    WIDGET_BUTTON_PROMPT, // widget
;    &intParamType,        // type
;    &nlcUserSaveIntParam  // type-specific content
; }; 
; #endif
; 
; //===========================================================================//
; // Set Default Target Level for 1770
; #ifdef DTS_NLC
; static const NamedChoice targetLevel1770Values[] =
; {
;    {  0,   "Set" },
;    {  1,   "Set" },
; };
; 
; static IntConstraint targetLevel1770Choice = MAKE_INT_CHOICE(targetLevel1770Values);
; 
; static IntParam targetLevel1770IntParam =
; {
;    0,                      // default value
;    NULL,        		   // get function
;    setTargetLevel1770,     // set function
;    &targetLevel1770Choice  // constraint
; };
; 
; Param targetLevel1770Param =
; {
;    "ATSC Recommended Loudness(-24 LKFS)",    // name
;    OID_DTS_NLC_1770_SET,    // oid
;    EETAG_NONE,          	// tag
;    ACCESS_READWRITE,    	// access
;    PRECISION_NONE,      	// precision
;    WIDGET_BUTTON_NO_PROMPT, // widget
;    &intParamType,       	// type
;    &targetLevel1770IntParam // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // DTS NLC Help Text - Output Mode
; #ifdef DTS_NLC
; static StringParam helpNlcOutputModeStringParam =
; {
;    "",  		   		  // default value
;    240,                   // maximum length
;    getHelpNlcOutputMode,  // get function
;    NULL,                  // set function
;    NULL                   // constraint
; };
; 
; Param helpNlcOutputModeParam =
; {
;    "",               		  // name
;    OID_HELP_NLC_OUT_MODE,     // oid
;    EETAG_NONE,           	  // read only
;    ACCESS_READONLY,      	  // access
;    PRECISION_NONE,      	  // precision
;    WIDGET_RICH_LABEL,  		  // widget
;    &stringParamType,     	  // type
;    &helpNlcOutputModeStringParam  // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // DTS NLC Help Text - Target Level
; #ifdef DTS_NLC
; static StringParam helpNlcTargetLevelStringParam =
; {
;    "",  		   			// default value
;    240,                   	// maximum length
;    getHelpNlcTargetLevel,  	// get function
;    NULL,                 	// set function
;    NULL                  	// constraint
; };
; 
; Param helpNlcTargetLevelParam =
; {
;    "",               		  // name
;    OID_HELP_NLC_TRGT_LVL,     // oid
;    EETAG_NONE,           	  // read only
;    ACCESS_READONLY,      	  // access
;    PRECISION_NONE,       	  // precision
;    WIDGET_RICH_LABEL,  		  // widget
;    &stringParamType,     	  // type
;    &helpNlcTargetLevelStringParam  // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // DTS NLC Help Text - Recommended Level
; #ifdef DTS_NLC
; static StringParam helpNlcRecommendedLevelStringParam =
; {
;    "",  		   			    // default value
;    240,                      	// maximum length
;    getHelpNlcRecommendedLevel,  // get function
;    NULL,                 		// set function
;    NULL                  		// constraint
; };
; 
; Param helpNlcRecommendedLevelParam =
; {
;    "",               		   	        // name
;    OID_HELP_NLC_RECOM_LEVEL,     		// oid
;    EETAG_NONE,           	  			// read only
;    ACCESS_READONLY,      	  			// access
;    PRECISION_NONE,       	  			// precision
;    WIDGET_RICH_LABEL,  		  			// widget
;    &stringParamType,     	  	   	    // type
;    &helpNlcRecommendedLevelStringParam  // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // DTS NLC Help Text - Correction Ratio
; #ifdef DTS_NLC
; static StringParam helpNlcCorrRatioStringParam =
; {
;    "",  		   		 // default value
;    240,                  // maximum length
;    getHelpNlcCorrRatio,  // get function
;    NULL,                 // set function
;    NULL                  // constraint
; };
; 
; Param helpNlcCorrRatioParam =
; {
;    "",               		     // name
;    OID_HELP_NLC_CORR_RATIO,      // oid
;    EETAG_NONE,           		 // read only
;    ACCESS_READONLY,      		 // access
;    PRECISION_NONE,       		 // precision
;    WIDGET_RICH_LABEL,  			 // widget
;    &stringParamType,     		 // type
;    &helpNlcCorrRatioStringParam  // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // DTS NLC Help Text - Upper Threshold
; #ifdef DTS_NLC
; static StringParam helpNlcUpperThreshStringParam =
; {
;    "",  		          // default value
;    240,                   // maximum length
;    getHelpNlcUpperThresh, // get function
;    NULL,                  // set function
;    NULL                   // constraint
; };
; 
; Param helpNlcUpperThreshParam =
; {
;    "",                            // name
;    OID_HELP_NLC_UPPER_THRESH,     // oid
;    EETAG_NONE,           		  // read only
;    ACCESS_READONLY,      		  // access
;    PRECISION_NONE,       		  // precision
;    WIDGET_RICH_LABEL,  			  // widget
;    &stringParamType,     		  // type
;    &helpNlcUpperThreshStringParam // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // DTS NLC Help Text - Lower Threshold
; #ifdef DTS_NLC
; static StringParam helpNlcLowerThreshStringParam =
; {
;    "",  		           // default value
;    240,                    // maximum length
;    getHelpNlcLowerThresh,  // get function
;    NULL,                   // set function
;    NULL                    // constraint
; };
; 
; Param helpNlcLowerThreshParam =
; {
;    "",               		      // name
;    OID_HELP_NLC_LOWER_THRESH,     // oid
;    EETAG_NONE,           		  // read only
;    ACCESS_READONLY,      		  // access
;    PRECISION_NONE,       		  // precision
;    WIDGET_RICH_LABEL,  			  // widget
;    &stringParamType,     		  // type
;    &helpNlcLowerThreshStringParam  // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // DTS NLC Help Text - Dead Band
; #ifdef DTS_NLC
; static StringParam helpNlcDeadBandStringParam =
; {
;    "",  		          // default value
;    240,                   // maximum length
;    getHelpNlcDeadBand,    // get function
;    NULL,                  // set function
;    NULL                   // constraint
; };
; 
; Param helpNlcDeadBandParam =
; {
;    "",               	        // name
;    OID_HELP_NLC_DEAD_BAND,      // oid
;    EETAG_NONE,           		// read only
;    ACCESS_READONLY,      		// access
;    PRECISION_NONE,       		// precision
;    WIDGET_RICH_LABEL,  			// widget
;    &stringParamType,     		// type
;    &helpNlcDeadBandStringParam  // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // DTS NLC Help Text - Noise Floor
; #ifdef DTS_NLC
; static StringParam helpNlcNoiseFloorStringParam =
; {
;    "",  		           // default value
;    240,                    // maximum length
;    getHelpNlcNoiseFloor,   // get function
;    NULL,                   // set function
;    NULL                    // constraint
; };
; 
; Param helpNlcNoiseFloorParam =
; {
;    "",               		       // name
;    OID_HELP_NLC_NOISE_FLOOR,       // oid
;    EETAG_NONE,           		   // read only
;    ACCESS_READONLY,      		   // access
;    PRECISION_NONE,       		   // precision
;    WIDGET_RICH_LABEL,  			   // widget
;    &stringParamType,     		   // type
;    &helpNlcNoiseFloorStringParam   // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // DTS NLC Help Text - Attack Rise
; #ifdef DTS_NLC
; static StringParam helpNlcAttackRiseStringParam =
; {
;    "",  		          // default value
;    240,                   // maximum length
;    getHelpNlcAttackRise,  // get function
;    NULL,                  // set function
;    NULL                   // constraint
; };
; 
; Param helpNlcAttackRiseParam =
; {
;    "",               		     // name
;    OID_HELP_NLC_ATTACK_RISE,     // oid
;    EETAG_NONE,           		 // read only
;    ACCESS_READONLY,      		 // access
;    PRECISION_NONE,       		 // precision
;    WIDGET_RICH_LABEL,  			 // widget
;    &stringParamType,     		 // type
;    &helpNlcAttackRiseStringParam  // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // DTS NLC Help Text - Release Fall
; #ifdef DTS_NLC
; static StringParam helpNlcReleaseFallStringParam =
; {
;    "",  		   			// default value
;    240,                   	// maximum length
;    getHelpNlcReleaseFall,   // get function
;    NULL,                 	// set function
;    NULL                  	// constraint
; };
; 
; Param helpNlcReleaseFallParam =
; {
;    "",               		      // name
;    OID_HELP_NLC_RELEASE_FALL,     // oid
;    EETAG_NONE,           		  // read only
;    ACCESS_READONLY,      		  // access
;    PRECISION_NONE,       		  // precision
;    WIDGET_RICH_LABEL,  			  // widget
;    &stringParamType,     		  // type
;    &helpNlcReleaseFallStringParam // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // DTS NLC Help Text - Compressor Threshold
; #ifdef DTS_NLC
; static StringParam helpNlcCompThreshStringParam =
; {
;    "",  		   			// default value
;    240,                   	// maximum length
;    getHelpNlcCompThresh,    // get function
;    NULL,                 	// set function
;    NULL                  	// constraint
; };
; 
; Param helpNlcCompThreshParam =
; {
;    "",               		     // name
;    OID_HELP_NLC_COMP_THRESH,     // oid
;    EETAG_NONE,           		 // read only
;    ACCESS_READONLY,      		 // access
;    PRECISION_NONE,       		 // precision
;    WIDGET_RICH_LABEL,  			 // widget
;    &stringParamType,     		 // type
;    &helpNlcCompThreshStringParam  // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // DTS NLC Help Text - Compressor Ratio
; #ifdef DTS_NLC
; static StringParam helpNlcCompRatioStringParam =
; {
;    "",  		          // default value
;    240,                   // maximum length
;    getHelpNlcCompRatio,   // get function
;    NULL,                  // set function
;    NULL                   // constraint
; };
; 
; Param helpNlcCompRatioParam =
; {
;    "",               		    // name
;    OID_HELP_NLC_COMP_RATIO,     // oid
;    EETAG_NONE,           		// read only
;    ACCESS_READONLY,      		// access
;    PRECISION_NONE,       		// precision
;    WIDGET_RICH_LABEL,  			// widget
;    &stringParamType,     		// type
;    &helpNlcCompRatioStringParam // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // DTS NLC Help Text - Preset Save
; #ifdef DTS_NLC
; static StringParam helpNlcPresetSaveStringParam =
; {
;    "",  		          // default value
;    240,                   // maximum length
;    getHelpNlcPresetSave,  // get function
;    NULL,                  // set function
;    NULL                   // constraint
; };
; 
; Param helpNlcPresetSaveParam =
; {
;    "",               		     // name
;    OID_HELP_NLC_PRESET_SAVE,     // oid
;    EETAG_NONE,           		 // read only
;    ACCESS_READONLY,      		 // access
;    PRECISION_NONE,       		 // precision
;    WIDGET_RICH_LABEL,  			 // widget
;    &stringParamType,     		 // type
;    &helpNlcPresetSaveStringParam  // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // DTS NLC Help Text - Save Settings
; #ifdef DTS_NLC
; static StringParam helpNlcSaveStringParam =
; {
;    "",  		          // default value
;    240,                   // maximum length
;    getHelpNlcSave,  	  // get function
;    NULL,                  // set function
;    NULL                   // constraint
; };
; 
; Param helpNlcSaveParam =
; {
;    "",                      // name
;    OID_HELP_NLC_SAVE,     	// oid
;    EETAG_NONE,            	// read only
;    ACCESS_READONLY,       	// access
;    PRECISION_NONE,        	// precision
;    WIDGET_RICH_LABEL,       // widget
;    &stringParamType,        // type
;    &helpNlcSaveStringParam  // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // DTS NLC Help Text - Preset
; #ifdef DTS_NLC
; static StringParam helpNlcPresetStringParam =
; {
;    "",  		       // default value
;    240,                // maximum length
;    getHelpNlcPreset,   // get function
;    NULL,               // set function
;    NULL                // constraint
; };
; 
; Param helpNlcPresetParam =
; {
;    "",               	      // name
;    OID_HELP_NLC_PRESET,       // oid
;    EETAG_NONE,           	  // read only
;    ACCESS_READONLY,      	  // access
;    PRECISION_NONE,       	  // precision
;    WIDGET_RICH_LABEL,  		  // widget
;    &stringParamType,     	  // type
;    &helpNlcPresetStringParam  // type-specific content
; };
; #endif
; 
; /************************** DTS NLC Parameters END ***************************/   
; /*****************************************************************************/
; /*****************************************************************************/
; 
; /*****************************************************************************/
; /*****************************************************************************/
; /************************ DTS NLC Logging Parameters *************************/   
; /*****************************************************************************/
; /*****************************************************************************/
; //===========================================================================//
; // NLC Logging live puls string
; #ifdef NLC_LOG
; static StringParam nlcLogLiveStringParam =
; {
;    "",                   // default value
;    13,                   // maximum length
;    getNlcLogLive,     	 // get function
;    NULL,                 // set function
;    NULL                  // constraint
; };
; 
; Param nlcLogLiveParam =
; {
;    "nlcloglive",            // name
;    OID_NLC_LOG_1,        	// oid
;    EETAG_NONE,           	// read only
;    ACCESS_READONLY,      	// access
;    PRECISION_NONE,			// precision
;    WIDGET_HIDDEN,  			// widget
;    &stringParamType,     	// type
;    &nlcLogLiveStringParam   // type-specific content
; };
; #endif
; 
; //===========================================================================//
; // Card ID for Logging
; #ifdef NLC_LOG
; static StringParam cardIdStringParam =
; {
;    "-",            // default value
;    16,			   //maximum length
;    getCardId,  	   // get function
;    NULL,  		   // set function
;    NULL      	   // constraint
; };
; 
; Param cardIdParam =
; {
;    "Logging ID",            // name
;    OID_NLC_LOG_ID,        	// oid
;    EETAG_NONE,         		// EE tag 
;    ACCESS_READONLY,        	// access
;    PRECISION_NONE,          // precision
;    WIDGET_NONE, 			// widget
;    &stringParamType,        // type
;    &cardIdStringParam   	// type-specific content
; };
; #endif
; 
; /********************** DTS NLC Logging Parameters END ***********************/   
; /*****************************************************************************/
; /*****************************************************************************/
; 
; /*****************************************************************************/
; /*****************************************************************************/
; /*************************** Temporary Parameters ****************************/   
; /*****************************************************************************/
; /*****************************************************************************/
; 
; //===========================================================================//
; // Card Alarm Parameter
; static IntParam cardAlarmIntParam =
; {
;    0,        				 // default value
;    getCardAlarm,             // get function
;    NULL,    				 // set function
;    NULL        	 			 // constraint
; };
; 
; Param cardAlarmParam =
; {
;    "",        				     // name
;    OID_CARD_ALARM_PARAM,  	 	 // oid
;    EETAG_NONE,          		 // tag
;    ACCESS_READONLY,    		 	 // access
;    PRECISION_NONE,      		 // precision
;    WIDGET_NONE,		 			 // widget
;    &intParamType,       		 // type
;    &cardAlarmIntParam 	 		 // type-specific content
; };
; 
; /************************* Temporary Parameters END **************************/   
; /*****************************************************************************/
; /*****************************************************************************/
; 
; 
; /*******************************************************************************
;  * All parameters are defined above.
;  * The following section defines the list of params to be sent to DashBoard.
;  ******************************************************************************/
; //Custom output routing - Custom input routing
; Param * const dbParams00[] =
; {
;    // Temporary Parameters
;    &cardAlarmParam,
;    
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
;    &xAudioStatusParam,
; #ifndef M6205A
; #ifdef DOLBY_DECODER
;    &dolbyStatusParam,
; #else
;    &dtsStatusParam, 
; #endif   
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
; #ifdef COMP_ROUT
;    &embChanLineParam,
;    &lrLabelParam,
;    &dboardInAudioParam,
; #endif
; 
;    // audio routing menu
;    &audioGroupParam,
;    &audioRoutSaveParam,
; #ifdef COMP_ROUT
;    &muxAes1Param,
;    &muxAes2Param,
;    &muxAes3Param,
;    &muxAes4Param,
;    &muxAes5Param,
;    &muxAes6Param,
;    &muxAes7Param,
;    &muxAes8Param,
;    &defaultRoutingParam,
; #endif
;    
;    &helpAudioGroupsParam,
;    &helpAudioSaveParam,
;    &helpDashDisabledParam,
; #ifdef COMP_ROUT
;    &helpSdiAudioEmbedderParam,
;    &helpSetDefaultAudioParam,
;    &helpExternalAudioParam,
; #endif
; 
;    // audio routing in daughter board menu
; #ifndef M6205A
; #ifdef COMP_ROUT
;    &dboardIn1Param,
;    &dboardIn2Param,
;    &dboardIn3Param,
;    &dboardIn4Param,
;    &dboardDefaultInputParam,
;    
;    &helpDtsInputAudioParam,
;    &helpDtsSetDefaultAudioParam,
; #endif
; #endif
; 
;    // dolby menu
; #ifdef DOLBY_DECODER
;    &dolbySelectParam,
;    &dialnormParam,
;    &dolbySaveParam,
; 
;    &helpDolbyDialnormParam,
; #endif
;    
;    //dts info menu
; #ifndef M6205A
; #ifndef DOLBY_DECODER
;    &dtsModelNoParam,
;    &dtsSerialNoParam,
;    &dtsHardwareRevParam,
;    &dtsFirmwareRevParam,
;    &dtsAlgorithmRevParam,
; #endif
; #endif
; 
;    //upmix menu
; #ifdef DTS_UPMIX
;    &dtsUmLfeFuncParam,
;    &dtsUmOutModeParam,
;    &dtsUpmixSaveParam,
; #ifndef COMP_ROUT
;    &dtsSelectParam,
; #endif
; 
;    &helpDtsSelectorParam,
;    &helpOutputModeParam,
;    &helpOutputMode2Param,
;    &helpLfeModeParam,
;    &helpDtsSaveParam,
; #endif
; 
;    //Multimerge menu
; #ifdef DTS_MULTIMERGE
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
;    //NLC menu
; #ifdef DTS_NLC
;    &dtsNlcSaveParam,
;    &dtsNlcPresetParam,
;    &nlcTargetLevelParam,
;    &nlcOutputModeParam,
;    &targetLevel1770Param,
; 
;    &helpNlcOutputModeParam,
;    &helpNlcTargetLevelParam,
;    &helpNlcRecommendedLevelParam,
; #endif
;    
;    //NLC User menu
; #ifdef DTS_NLC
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
; 
;    &nlcUserCorrectionRatioAltParam,
;    &nlcUserUpperThresholdAltParam,
;    &nlcUserLowerThresholdAltParam,
;    &nlcUserDeadBandAltParam,
;    &nlcUserNoiseFloorAltParam,
;    &nlcUserAttackRiseAltParam,
;    &nlcUserReleaseFallAltParam,
;    &nlcUserFrequencyShapingAltParam,
;    &nlcUserCompressorThresholdAltParam,
;    &nlcUserCompressorRatioAltParam,
; 
;    &nlcUserSaveParam,
;    
;    &helpNlcCorrRatioParam,
;    &helpNlcUpperThreshParam,
;    &helpNlcLowerThreshParam,
;    &helpNlcDeadBandParam,
;    &helpNlcNoiseFloorParam,
;    &helpNlcAttackRiseParam,
;    &helpNlcReleaseFallParam,
;    &helpNlcCompThreshParam,
;    &helpNlcCompRatioParam,
;    &helpNlcPresetParam,
;    &helpNlcPresetSaveParam,
;    &helpNlcSaveParam,
; #endif   
; 
;    //NLC Logging Params
; #ifdef NLC_LOG
;    &nlcLogLiveParam,
;    &cardIdParam,
; #endif      
; };
; 
; #define numParams00 (sizeof(dbParams00) / sizeof(Param*))
; 
; #ifdef COMP_ROUT
; // Default output routing - Custom input routing
; Param * const dbParams01[] =
; {
;    // Temporary Parameters
;    &cardAlarmParam,
;    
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
;    &xAudioStatusParam,
; #ifndef M6205A
; #ifdef DOLBY_DECODER
;    &dolbyStatusParam,
; #else
;    &dtsStatusParam, 
; #endif   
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
; #ifdef COMP_ROUT
;    &embChanLineAltParam,
;    &lrLabelParam,
;    &dboardInAudioParam,
; #endif
; 
;    // audio routing menu
;    &audioGroupParam,
;    &audioRoutSaveParam,
; #ifdef COMP_ROUT
;    &muxAes1AltParam,
;    &muxAes2AltParam,
;    &muxAes3AltParam,
;    &muxAes4AltParam,
;    &muxAes5AltParam,
;    &muxAes6AltParam,
;    &muxAes7AltParam,
;    &muxAes8AltParam,
;    &customRoutingParam,
; #endif
;    
;    &helpAudioGroupsParam,
;    &helpAudioSaveParam,
;    &helpDashDisabledParam,
; #ifdef COMP_ROUT
;    &helpSdiAudioEmbedderParam,
;    &helpSetDefaultAudioParam,
;    &helpExternalAudioParam,
; #endif
; 
;    // audio routing in daughter board menu
; #ifndef M6205A
; #ifdef COMP_ROUT
;    &dboardIn1Param,
;    &dboardIn2Param,
;    &dboardIn3Param,
;    &dboardIn4Param,
;    &dboardDefaultInputParam,
;    
;    &helpDtsInputAudioParam,
;    &helpDtsSetDefaultAudioParam,
; #endif
; #endif
; 
;    // dolby menu
; #ifdef DOLBY_DECODER
;    &dolbySelectParam,
;    &dialnormParam,
;    &dolbySaveParam,
; 
;    &helpDolbyDialnormParam,
; #endif
;    
;    //dts info menu
; #ifndef M6205A
; #ifndef DOLBY_DECODER
;    &dtsModelNoParam,
;    &dtsSerialNoParam,
;    &dtsHardwareRevParam,
;    &dtsFirmwareRevParam,
;    &dtsAlgorithmRevParam,
; #endif
; #endif
; 
;    //upmix menu
; #ifdef DTS_UPMIX
;    &dtsUmLfeFuncParam,
;    &dtsUmOutModeParam,
;    &dtsUpmixSaveParam,
; #ifndef COMP_ROUT
;    &dtsSelectParam,
; #endif
; 
;    &helpDtsSelectorParam,
;    &helpOutputModeParam,
;    &helpOutputMode2Param,
;    &helpLfeModeParam,
;    &helpDtsSaveParam,
; #endif
; 
;    //Multimerge menu
; #ifdef DTS_MULTIMERGE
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
;    //NLC menu
; #ifdef DTS_NLC
;    &dtsNlcSaveParam,
;    &dtsNlcPresetParam,
;    &nlcTargetLevelParam,
;    &nlcOutputModeParam,
;    &targetLevel1770Param,
; 
;    &helpNlcOutputModeParam,
;    &helpNlcTargetLevelParam,
;    &helpNlcRecommendedLevelParam,
; #endif
;    
;    //NLC User menu
; #ifdef DTS_NLC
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
; 
;    &nlcUserCorrectionRatioAltParam,
;    &nlcUserUpperThresholdAltParam,
;    &nlcUserLowerThresholdAltParam,
;    &nlcUserDeadBandAltParam,
;    &nlcUserNoiseFloorAltParam,
;    &nlcUserAttackRiseAltParam,
;    &nlcUserReleaseFallAltParam,
;    &nlcUserFrequencyShapingAltParam,
;    &nlcUserCompressorThresholdAltParam,
;    &nlcUserCompressorRatioAltParam,
; 
;    &nlcUserSaveParam,
;    
;    &helpNlcCorrRatioParam,
;    &helpNlcUpperThreshParam,
;    &helpNlcLowerThreshParam,
;    &helpNlcDeadBandParam,
;    &helpNlcNoiseFloorParam,
;    &helpNlcAttackRiseParam,
;    &helpNlcReleaseFallParam,
;    &helpNlcCompThreshParam,
;    &helpNlcCompRatioParam,
;    &helpNlcPresetParam,
;    &helpNlcPresetSaveParam,
;    &helpNlcSaveParam,
; #endif   
; 
;    //NLC Logging Params
; #ifdef NLC_LOG
;    &nlcLogLiveParam,
;    &cardIdParam,
; #endif      
; };
; #endif
; 
; #define numParams01 (sizeof(dbParams01) / sizeof(Param*))
; 
; #ifdef COMP_ROUT
; //Custom output routing - Default input routing
; Param * const dbParams10[] =
; {
;    // Temporary Parameters
;    &cardAlarmParam,
;    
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
;    &xAudioStatusParam,
; #ifndef M6205A
; #ifdef DOLBY_DECODER
;    &dolbyStatusParam,
; #else
;    &dtsStatusParam, 
; #endif   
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
; #ifdef COMP_ROUT
;    &embChanLineParam,
;    &lrLabelParam,
;    &dboardInAudioAltParam,
; #endif
; 
;    // audio routing menu
;    &audioGroupParam,
;    &audioRoutSaveParam,
; #ifdef COMP_ROUT
;    &muxAes1Param,
;    &muxAes2Param,
;    &muxAes3Param,
;    &muxAes4Param,
;    &muxAes5Param,
;    &muxAes6Param,
;    &muxAes7Param,
;    &muxAes8Param,
;    &defaultRoutingParam,
; #endif
;    
;    &helpAudioGroupsParam,
;    &helpAudioSaveParam,
;    &helpDashDisabledParam,
; #ifdef COMP_ROUT
;    &helpSdiAudioEmbedderParam,
;    &helpSetDefaultAudioParam,
;    &helpExternalAudioParam,
; #endif
; 
;    // audio routing in daughter board menu
; #ifndef M6205A
; #ifdef COMP_ROUT
;    &dboardIn1AltParam,
;    &dboardIn2AltParam,
;    &dboardIn3AltParam,
;    &dboardIn4AltParam,
;    &dboardCustomInputParam,
;    
;    &helpDtsInputAudioParam,
;    &helpDtsSetDefaultAudioParam,
; #endif
; #endif
; 
;    // dolby menu
; #ifdef DOLBY_DECODER
;    &dolbySelectParam,
;    &dialnormParam,
;    &dolbySaveParam,
; 
;    &helpDolbyDialnormParam,
; #endif
;    
;    //dts info menu
; #ifndef M6205A
; #ifndef DOLBY_DECODER
;    &dtsModelNoParam,
;    &dtsSerialNoParam,
;    &dtsHardwareRevParam,
;    &dtsFirmwareRevParam,
;    &dtsAlgorithmRevParam,
; #endif
; #endif
; 
;    //upmix menu
; #ifdef DTS_UPMIX
;    &dtsUmLfeFuncParam,
;    &dtsUmOutModeParam,
;    &dtsUpmixSaveParam,
; #ifndef COMP_ROUT
;    &dtsSelectParam,
; #endif
; 
;    &helpDtsSelectorParam,
;    &helpOutputModeParam,
;    &helpOutputMode2Param,
;    &helpLfeModeParam,
;    &helpDtsSaveParam,
; #endif
; 
;    //Multimerge menu
; #ifdef DTS_MULTIMERGE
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
;    //NLC menu
; #ifdef DTS_NLC
;    &dtsNlcSaveParam,
;    &dtsNlcPresetParam,
;    &nlcTargetLevelParam,
;    &nlcOutputModeParam,
;    &targetLevel1770Param,
; 
;    &helpNlcOutputModeParam,
;    &helpNlcTargetLevelParam,
;    &helpNlcRecommendedLevelParam,
; #endif
;    
;    //NLC User menu
; #ifdef DTS_NLC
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
; 
;    &nlcUserCorrectionRatioAltParam,
;    &nlcUserUpperThresholdAltParam,
;    &nlcUserLowerThresholdAltParam,
;    &nlcUserDeadBandAltParam,
;    &nlcUserNoiseFloorAltParam,
;    &nlcUserAttackRiseAltParam,
;    &nlcUserReleaseFallAltParam,
;    &nlcUserFrequencyShapingAltParam,
;    &nlcUserCompressorThresholdAltParam,
;    &nlcUserCompressorRatioAltParam,
; 
;    &nlcUserSaveParam,
;    
;    &helpNlcCorrRatioParam,
;    &helpNlcUpperThreshParam,
;    &helpNlcLowerThreshParam,
;    &helpNlcDeadBandParam,
;    &helpNlcNoiseFloorParam,
;    &helpNlcAttackRiseParam,
;    &helpNlcReleaseFallParam,
;    &helpNlcCompThreshParam,
;    &helpNlcCompRatioParam,
;    &helpNlcPresetParam,
;    &helpNlcPresetSaveParam,
;    &helpNlcSaveParam,
; #endif   
; 
;    //NLC Logging Params
; #ifdef NLC_LOG
;    &nlcLogLiveParam,
;    &cardIdParam,
; #endif      
; };
; #endif
; 
; #define numParams10 (sizeof(dbParams10) / sizeof(Param*))
; 
; #ifdef COMP_ROUT
; //Default output routing - Default input routing
; Param * const dbParams11[] =
; {
;    // Temporary Parameters
;    &cardAlarmParam,
;    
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
;    &xAudioStatusParam,
; #ifndef M6205A
; #ifdef DOLBY_DECODER
;    &dolbyStatusParam,
; #else
;    &dtsStatusParam, 
; #endif   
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
; #ifdef COMP_ROUT
;    &embChanLineAltParam,
;    &lrLabelParam,
;    &dboardInAudioAltParam,
; #endif
; 
;    // audio routing menu
;    &audioGroupParam,
;    &audioRoutSaveParam,
; #ifdef COMP_ROUT
;    &muxAes1AltParam,
;    &muxAes2AltParam,
;    &muxAes3AltParam,
;    &muxAes4AltParam,
;    &muxAes5AltParam,
;    &muxAes6AltParam,
;    &muxAes7AltParam,
;    &muxAes8AltParam,
;    &customRoutingParam,
; #endif
;    
;    &helpAudioGroupsParam,
;    &helpAudioSaveParam,
;    &helpDashDisabledParam,
; #ifdef COMP_ROUT
;    &helpSdiAudioEmbedderParam,
;    &helpSetDefaultAudioParam,
;    &helpExternalAudioParam,
; #endif
; 
;    // audio routing in daughter board menu
; #ifndef M6205A
; #ifdef COMP_ROUT
;    &dboardIn1AltParam,
;    &dboardIn2AltParam,
;    &dboardIn3AltParam,
;    &dboardIn4AltParam,
;    &dboardCustomInputParam,
;    
;    &helpDtsInputAudioParam,
;    &helpDtsSetDefaultAudioParam,
; #endif
; #endif
; 
;    // dolby menu
; #ifdef DOLBY_DECODER
;    &dolbySelectParam,
;    &dialnormParam,
;    &dolbySaveParam,
; 
;    &helpDolbyDialnormParam,
; #endif
;    
;    //dts info menu
; #ifndef M6205A
; #ifndef DOLBY_DECODER
;    &dtsModelNoParam,
;    &dtsSerialNoParam,
;    &dtsHardwareRevParam,
;    &dtsFirmwareRevParam,
;    &dtsAlgorithmRevParam,
; #endif
; #endif
; 
;    //upmix menu
; #ifdef DTS_UPMIX
;    &dtsUmLfeFuncParam,
;    &dtsUmOutModeParam,
;    &dtsUpmixSaveParam,
; #ifndef COMP_ROUT
;    &dtsSelectParam,
; #endif
; 
;    &helpDtsSelectorParam,
;    &helpOutputModeParam,
;    &helpOutputMode2Param,
;    &helpLfeModeParam,
;    &helpDtsSaveParam,
; #endif
; 
;    //Multimerge menu
; #ifdef DTS_MULTIMERGE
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
;    //NLC menu
; #ifdef DTS_NLC
;    &dtsNlcSaveParam,
;    &dtsNlcPresetParam,
;    &nlcTargetLevelParam,
;    &nlcOutputModeParam,
;    &targetLevel1770Param,
; 
;    &helpNlcOutputModeParam,
;    &helpNlcTargetLevelParam,
;    &helpNlcRecommendedLevelParam,
; #endif
;    
;    //NLC User menu
; #ifdef DTS_NLC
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
; 
;    &nlcUserCorrectionRatioAltParam,
;    &nlcUserUpperThresholdAltParam,
;    &nlcUserLowerThresholdAltParam,
;    &nlcUserDeadBandAltParam,
;    &nlcUserNoiseFloorAltParam,
;    &nlcUserAttackRiseAltParam,
;    &nlcUserReleaseFallAltParam,
;    &nlcUserFrequencyShapingAltParam,
;    &nlcUserCompressorThresholdAltParam,
;    &nlcUserCompressorRatioAltParam,
; 
;    &nlcUserSaveParam,
;    
;    &helpNlcCorrRatioParam,
;    &helpNlcUpperThreshParam,
;    &helpNlcLowerThreshParam,
;    &helpNlcDeadBandParam,
;    &helpNlcNoiseFloorParam,
;    &helpNlcAttackRiseParam,
;    &helpNlcReleaseFallParam,
;    &helpNlcCompThreshParam,
;    &helpNlcCompRatioParam,
;    &helpNlcPresetParam,
;    &helpNlcPresetSaveParam,
;    &helpNlcSaveParam,
; #endif   
; 
;    //NLC Logging Params
; #ifdef NLC_LOG
;    &nlcLogLiveParam,
;    &cardIdParam,
; #endif      
; };
; #endif
; 
; #define numParams11 (sizeof(dbParams11) / sizeof(Param*))
; 
; /**
;  *  External objects encoding long choice constraints
;  */
; #ifdef COMP_ROUT
; ExternalObj * const dbObjects[] =
; {
;    &muxAes1ChoiceObj,
; #ifndef M6205A
;    &dboardIn1ChoiceObj,
; #endif   
; };
; 
; #define numObjects (sizeof(dbObjects) / sizeof(ExternalObj*))
; #endif
; 
; /**
;  *  initialize all the params on boot
;  */
; void initParams(void)
; {
	.dbline 4283
; #ifdef COMP_ROUT
;    initExtObjTable(dbObjects, numObjects);
	ldi R18,2
	ldi R19,0
	ldi R16,<_dbObjects
	ldi R17,>_dbObjects
	xcall _initExtObjTable
	.dbline 4284
;    if ((getDboardRoutingState() == 0) && (getOutputRoutingState() == 0))
	xcall _getDboardRoutingState
	cpi R16,0
	cpc R16,R17
	brne L149
X1:
	xcall _getOutputRoutingState
	cpi R16,0
	cpc R16,R17
	brne L149
X2:
	.dbline 4285
;       initParamManager(dbParams00, numParams00);
	ldi R18,91
	ldi R19,0
	ldi R16,<_dbParams00
	ldi R17,>_dbParams00
	xcall _initParamManager
	xjmp L150
L149:
	.dbline 4286
;    else if ((getDboardRoutingState() == 0) && (getOutputRoutingState() == 1))
	xcall _getDboardRoutingState
	movw R10,R16
	cpi R16,0
	cpc R16,R17
	brne L151
X3:
	xcall _getOutputRoutingState
	movw R20,R16
	cpi R16,1
	ldi R30,0
	cpc R17,R30
	brne L151
X4:
	.dbline 4287
;       initParamManager(dbParams01, numParams01);
	ldi R18,91
	ldi R19,0
	ldi R16,<_dbParams01
	ldi R17,>_dbParams01
	xcall _initParamManager
	xjmp L152
L151:
	.dbline 4288
;    else if ((getDboardRoutingState() == 1) && (getOutputRoutingState() == 0))
	xcall _getDboardRoutingState
	movw R20,R16
	cpi R16,1
	ldi R30,0
	cpc R17,R30
	brne L153
X5:
	xcall _getOutputRoutingState
	movw R10,R16
	cpi R16,0
	cpc R16,R17
	brne L153
X6:
	.dbline 4289
;       initParamManager(dbParams10, numParams10);
	ldi R18,91
	ldi R19,0
	ldi R16,<_dbParams10
	ldi R17,>_dbParams10
	xcall _initParamManager
	xjmp L154
L153:
	.dbline 4290
;    else if ((getDboardRoutingState() == 1) && (getOutputRoutingState() == 1))
	xcall _getDboardRoutingState
	movw R20,R16
	cpi R16,1
	ldi R30,0
	cpc R17,R30
	brne L155
X7:
	xcall _getOutputRoutingState
	movw R20,R16
	cpi R16,1
	ldi R30,0
	cpc R17,R30
	brne L155
X8:
	.dbline 4291
;       initParamManager(dbParams11, numParams11);
	ldi R18,91
	ldi R19,0
	ldi R16,<_dbParams11
	ldi R17,>_dbParams11
	xcall _initParamManager
L155:
L154:
L152:
L150:
	.dbline 4296
; #endif
; #ifndef COMP_ROUT
;    initParamManager(dbParams00, numParams00);
; #endif
;    addParamListener(reportToCan);
	ldi R16,<PL_reportToCan
	ldi R17,>PL_reportToCan
	xcall _addParamListener
	.dbline -2
L148:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbend
	.dbfunc e setDefaultRouting _setDefaultRouting fV
;              s -> R20,R21
	.even
_setDefaultRouting::
	xcall push_xgset300C
	movw R20,R16
	.dbline -1
	.dbline 4304
; }
; 
; /** 
;  * set default/custom output routing
;  */
; #ifdef COMP_ROUT
; void setDefaultRouting(int s)
; {
	.dbline 4305
;    if (isDashboardControlEnabled())
	xcall _isDashboardControlEnabled
	tst R16
	brne X16
	xjmp L158
X16:
X9:
	.dbline 4306
;    {
	.dbline 4307
;       if (s == 1)
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	breq X17
	xjmp L160
X17:
X10:
	.dbline 4308
; 	  {
	.dbline 4309
; 	     if (getOutputRoutingState() == 0)
	xcall _getOutputRoutingState
	cpi R16,0
	cpc R16,R17
	breq X18
	xjmp L162
X18:
X11:
	.dbline 4310
; 		 {
	.dbline 4311
; 		    setOutputRoutingState(1);
	ldi R16,1
	ldi R17,0
	xcall _setOutputRoutingState
	.dbline 4312
; 			if (getDboardRoutingState() == 0)
	xcall _getDboardRoutingState
	movw R10,R16
	cpi R16,0
	cpc R16,R17
	brne L164
X12:
	.dbline 4313
; 			   swapParams(dbParams01, numParams01);
	ldi R18,91
	ldi R19,0
	ldi R16,<_dbParams01
	ldi R17,>_dbParams01
	xcall _swapParams
	xjmp L165
L164:
	.dbline 4314
; 			else if (getDboardRoutingState() == 1)
	xcall _getDboardRoutingState
	movw R20,R16
	cpi R16,1
	ldi R30,0
	cpc R17,R30
	brne L166
X13:
	.dbline 4315
; 			   swapParams(dbParams11, numParams11);
	ldi R18,91
	ldi R19,0
	ldi R16,<_dbParams11
	ldi R17,>_dbParams11
	xcall _swapParams
L166:
L165:
	.dbline 4317
; 			
;             updateMuxAudioRouting(1);
	ldi R16,1
	xcall _updateMuxAudioRouting
	.dbline 4319
; 
; 		 	reportParamValue(OID_MUX_AES_1);
	ldi R16,3345
	ldi R17,13
	xcall _reportParamValue
	.dbline 4320
; 		 	reportParamValue(OID_MUX_AES_2);
	ldi R16,3346
	ldi R17,13
	xcall _reportParamValue
	.dbline 4321
; 		 	reportParamValue(OID_MUX_AES_3);
	ldi R16,3347
	ldi R17,13
	xcall _reportParamValue
	.dbline 4322
; 		 	reportParamValue(OID_MUX_AES_4);
	ldi R16,3348
	ldi R17,13
	xcall _reportParamValue
	.dbline 4323
; 		 	reportParamValue(OID_MUX_AES_5);
	ldi R16,3349
	ldi R17,13
	xcall _reportParamValue
	.dbline 4324
; 		 	reportParamValue(OID_MUX_AES_6);
	ldi R16,3350
	ldi R17,13
	xcall _reportParamValue
	.dbline 4325
; 		 	reportParamValue(OID_MUX_AES_7);
	ldi R16,3351
	ldi R17,13
	xcall _reportParamValue
	.dbline 4326
; 		 	reportParamValue(OID_MUX_AES_8);
	ldi R16,3352
	ldi R17,13
	xcall _reportParamValue
	.dbline 4328
; 		 
; 		 	sendParamChangeTrap(OID_MUX_AES_1, 0x02);
	ldi R18,2
	ldi R16,3345
	ldi R17,13
	xcall _sendParamChangeTrap
	.dbline 4329
; 		 	sendParamChangeTrap(OID_MUX_AES_2, 0x02);
	ldi R18,2
	ldi R16,3346
	ldi R17,13
	xcall _sendParamChangeTrap
	.dbline 4330
; 		 	sendParamChangeTrap(OID_MUX_AES_3, 0x02);
	ldi R18,2
	ldi R16,3347
	ldi R17,13
	xcall _sendParamChangeTrap
	.dbline 4331
; 		 	sendParamChangeTrap(OID_MUX_AES_4, 0x02);
	ldi R18,2
	ldi R16,3348
	ldi R17,13
	xcall _sendParamChangeTrap
	.dbline 4332
; 		 	sendParamChangeTrap(OID_MUX_AES_5, 0x02);
	ldi R18,2
	ldi R16,3349
	ldi R17,13
	xcall _sendParamChangeTrap
	.dbline 4333
; 		 	sendParamChangeTrap(OID_MUX_AES_6, 0x02);
	ldi R18,2
	ldi R16,3350
	ldi R17,13
	xcall _sendParamChangeTrap
	.dbline 4334
; 		 	sendParamChangeTrap(OID_MUX_AES_7, 0x02);
	ldi R18,2
	ldi R16,3351
	ldi R17,13
	xcall _sendParamChangeTrap
	.dbline 4335
; 		 	sendParamChangeTrap(OID_MUX_AES_8, 0x02);
	ldi R18,2
	ldi R16,3352
	ldi R17,13
	xcall _sendParamChangeTrap
	.dbline 4336
; 		 	sendParamChangeTrap(OID_DEF_CUSTM_AUD_BUT, 0x02);
	ldi R18,2
	ldi R16,3353
	ldi R17,13
	xcall _sendParamChangeTrap
	.dbline 4337
; 			sendParamChangeTrap(OID_TITLE_EMB_CHAN, 0x02);
	ldi R18,2
	ldi R16,2576
	ldi R17,10
	xcall _sendParamChangeTrap
	.dbline 4338
; 	  	 }	
	xjmp L163
L162:
	.dbline 4340
; 		 else 
; 		 {
	.dbline 4341
; 		    setOutputRoutingState(0);
	clr R16
	clr R17
	xcall _setOutputRoutingState
	.dbline 4342
; 			if (getDboardRoutingState() == 0)
	xcall _getDboardRoutingState
	movw R10,R16
	cpi R16,0
	cpc R16,R17
	brne L168
X14:
	.dbline 4343
; 			   swapParams(dbParams00, numParams00);
	ldi R18,91
	ldi R19,0
	ldi R16,<_dbParams00
	ldi R17,>_dbParams00
	xcall _swapParams
	xjmp L169
L168:
	.dbline 4344
; 			else if (getDboardRoutingState() == 1)
	xcall _getDboardRoutingState
	movw R20,R16
	cpi R16,1
	ldi R30,0
	cpc R17,R30
	brne L170
X15:
	.dbline 4345
; 			   swapParams(dbParams10, numParams10);
	ldi R18,91
	ldi R19,0
	ldi R16,<_dbParams10
	ldi R17,>_dbParams10
	xcall _swapParams
L170:
L169:
	.dbline 4347
; 
;             updateMuxAudioRouting(0);
	clr R16
	xcall _updateMuxAudioRouting
	.dbline 4349
; 
; 		 	reportParamValue(OID_MUX_AES_1);
	ldi R16,3345
	ldi R17,13
	xcall _reportParamValue
	.dbline 4350
; 		 	reportParamValue(OID_MUX_AES_2);
	ldi R16,3346
	ldi R17,13
	xcall _reportParamValue
	.dbline 4351
; 		 	reportParamValue(OID_MUX_AES_3);
	ldi R16,3347
	ldi R17,13
	xcall _reportParamValue
	.dbline 4352
; 		 	reportParamValue(OID_MUX_AES_4);
	ldi R16,3348
	ldi R17,13
	xcall _reportParamValue
	.dbline 4353
; 		 	reportParamValue(OID_MUX_AES_5);
	ldi R16,3349
	ldi R17,13
	xcall _reportParamValue
	.dbline 4354
; 		 	reportParamValue(OID_MUX_AES_6);
	ldi R16,3350
	ldi R17,13
	xcall _reportParamValue
	.dbline 4355
; 		 	reportParamValue(OID_MUX_AES_7);
	ldi R16,3351
	ldi R17,13
	xcall _reportParamValue
	.dbline 4356
; 		 	reportParamValue(OID_MUX_AES_8);
	ldi R16,3352
	ldi R17,13
	xcall _reportParamValue
	.dbline 4358
; 
; 		 	sendParamChangeTrap(OID_MUX_AES_2, 0x02);
	ldi R18,2
	ldi R16,3346
	ldi R17,13
	xcall _sendParamChangeTrap
	.dbline 4359
; 		 	sendParamChangeTrap(OID_MUX_AES_3, 0x02);
	ldi R18,2
	ldi R16,3347
	ldi R17,13
	xcall _sendParamChangeTrap
	.dbline 4360
; 		 	sendParamChangeTrap(OID_MUX_AES_4, 0x02);
	ldi R18,2
	ldi R16,3348
	ldi R17,13
	xcall _sendParamChangeTrap
	.dbline 4361
; 		 	sendParamChangeTrap(OID_MUX_AES_5, 0x02);
	ldi R18,2
	ldi R16,3349
	ldi R17,13
	xcall _sendParamChangeTrap
	.dbline 4362
; 		 	sendParamChangeTrap(OID_MUX_AES_6, 0x02);
	ldi R18,2
	ldi R16,3350
	ldi R17,13
	xcall _sendParamChangeTrap
	.dbline 4363
; 		 	sendParamChangeTrap(OID_MUX_AES_7, 0x02);
	ldi R18,2
	ldi R16,3351
	ldi R17,13
	xcall _sendParamChangeTrap
	.dbline 4364
; 		 	sendParamChangeTrap(OID_MUX_AES_8, 0x02);
	ldi R18,2
	ldi R16,3352
	ldi R17,13
	xcall _sendParamChangeTrap
	.dbline 4365
; 		 	sendParamChangeTrap(OID_MUX_AES_1, 0x02);
	ldi R18,2
	ldi R16,3345
	ldi R17,13
	xcall _sendParamChangeTrap
	.dbline 4366
; 		 	sendParamChangeTrap(OID_DEF_CUSTM_AUD_BUT, 0x02);
	ldi R18,2
	ldi R16,3353
	ldi R17,13
	xcall _sendParamChangeTrap
	.dbline 4367
; 			sendParamChangeTrap(OID_TITLE_EMB_CHAN, 0x02);
	ldi R18,2
	ldi R16,2576
	ldi R17,10
	xcall _sendParamChangeTrap
	.dbline 4368
; 		 } 
L163:
	.dbline 4369
; 	     writeMuxAudio2FPGA();
	xcall _writeMuxAudio2FPGA
	.dbline 4370
;       } 
L160:
	.dbline 4371
;    }
L158:
	.dbline -2
L157:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r s 20 I
	.dbend
	.dbfunc e setDboardDefaultInput _setDboardDefaultInput fV
;              s -> R20,R21
	.even
_setDboardDefaultInput::
	xcall push_xgset300C
	movw R20,R16
	.dbline -1
	.dbline 4379
; }   
; #endif
; 
; /** set default input for daughter board */
; #ifndef M6205A
; #ifdef COMP_ROUT
; void setDboardDefaultInput(int s)
; {
	.dbline 4380
;    if (isDashboardControlEnabled())
	xcall _isDashboardControlEnabled
	tst R16
	brne X26
	xjmp L173
X26:
X19:
	.dbline 4381
;    {
	.dbline 4382
; 	  if (s == 1)
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	breq X27
	xjmp L175
X27:
X20:
	.dbline 4383
; 	  {
	.dbline 4384
; 	     if (getDboardRoutingState() == 0)
	xcall _getDboardRoutingState
	cpi R16,0
	cpc R16,R17
	breq X28
	xjmp L177
X28:
X21:
	.dbline 4385
; 		 {
	.dbline 4386
; 		    setDboardRoutingState(1);
	ldi R16,1
	ldi R17,0
	xcall _setDboardRoutingState
	.dbline 4387
; 			if (getOutputRoutingState() == 0)
	xcall _getOutputRoutingState
	movw R10,R16
	cpi R16,0
	cpc R16,R17
	brne L179
X22:
	.dbline 4388
; 			   swapParams(dbParams10, numParams10);
	ldi R18,91
	ldi R19,0
	ldi R16,<_dbParams10
	ldi R17,>_dbParams10
	xcall _swapParams
	xjmp L180
L179:
	.dbline 4389
; 			else if (getOutputRoutingState() == 1)
	xcall _getOutputRoutingState
	movw R20,R16
	cpi R16,1
	ldi R30,0
	cpc R17,R30
	brne L181
X23:
	.dbline 4390
; 			   swapParams(dbParams11, numParams11);
	ldi R18,91
	ldi R19,0
	ldi R16,<_dbParams11
	ldi R17,>_dbParams11
	xcall _swapParams
L181:
L180:
	.dbline 4392
; 			      
;             updateDboardAudio(1);
	ldi R16,1
	xcall _updateDboardAudio
	.dbline 4394
; 
; 		    reportParamValue(OID_DBOARD_IN_1);
	ldi R16,3354
	ldi R17,13
	xcall _reportParamValue
	.dbline 4395
; 		    reportParamValue(OID_DBOARD_IN_2);
	ldi R16,3355
	ldi R17,13
	xcall _reportParamValue
	.dbline 4396
; 		    reportParamValue(OID_DBOARD_IN_3);
	ldi R16,3356
	ldi R17,13
	xcall _reportParamValue
	.dbline 4397
; 		    reportParamValue(OID_DBOARD_IN_4);
	ldi R16,3357
	ldi R17,13
	xcall _reportParamValue
	.dbline 4399
; 
; 		 	sendParamChangeTrap(OID_DBOARD_IN_1, 0x02);
	ldi R18,2
	ldi R16,3354
	ldi R17,13
	xcall _sendParamChangeTrap
	.dbline 4400
; 		 	sendParamChangeTrap(OID_DBOARD_IN_2, 0x02);
	ldi R18,2
	ldi R16,3355
	ldi R17,13
	xcall _sendParamChangeTrap
	.dbline 4401
; 		 	sendParamChangeTrap(OID_DBOARD_IN_3, 0x02);
	ldi R18,2
	ldi R16,3356
	ldi R17,13
	xcall _sendParamChangeTrap
	.dbline 4402
; 		 	sendParamChangeTrap(OID_DBOARD_IN_4, 0x02);
	ldi R18,2
	ldi R16,3357
	ldi R17,13
	xcall _sendParamChangeTrap
	.dbline 4404
; 
; 		 	sendParamChangeTrap(OID_DEF_CUSTM_DB_BUT, 0x02);
	ldi R18,2
	ldi R16,3358
	ldi R17,13
	xcall _sendParamChangeTrap
	.dbline 4406
; 
; 			sendParamChangeTrap(OID_TITLE_IN_AUDIO, 0x02);
	ldi R18,2
	ldi R16,2577
	ldi R17,10
	xcall _sendParamChangeTrap
	.dbline 4407
; 	     }
	xjmp L178
L177:
	.dbline 4409
; 		 else
; 		 {
	.dbline 4410
; 		    setDboardRoutingState(0);
	clr R16
	clr R17
	xcall _setDboardRoutingState
	.dbline 4411
; 			if (getOutputRoutingState() == 0)
	xcall _getOutputRoutingState
	movw R10,R16
	cpi R16,0
	cpc R16,R17
	brne L183
X24:
	.dbline 4412
; 			   swapParams(dbParams00, numParams00);
	ldi R18,91
	ldi R19,0
	ldi R16,<_dbParams00
	ldi R17,>_dbParams00
	xcall _swapParams
	xjmp L184
L183:
	.dbline 4413
; 			else if (getOutputRoutingState() == 1)
	xcall _getOutputRoutingState
	movw R20,R16
	cpi R16,1
	ldi R30,0
	cpc R17,R30
	brne L185
X25:
	.dbline 4414
; 			   swapParams(dbParams01, numParams01);
	ldi R18,91
	ldi R19,0
	ldi R16,<_dbParams01
	ldi R17,>_dbParams01
	xcall _swapParams
L185:
L184:
	.dbline 4416
; 		 
;             updateDboardAudio(0);
	clr R16
	xcall _updateDboardAudio
	.dbline 4418
; 
; 		    reportParamValue(OID_DBOARD_IN_1);
	ldi R16,3354
	ldi R17,13
	xcall _reportParamValue
	.dbline 4419
; 		    reportParamValue(OID_DBOARD_IN_2);
	ldi R16,3355
	ldi R17,13
	xcall _reportParamValue
	.dbline 4420
; 		    reportParamValue(OID_DBOARD_IN_3);
	ldi R16,3356
	ldi R17,13
	xcall _reportParamValue
	.dbline 4421
; 		    reportParamValue(OID_DBOARD_IN_4);
	ldi R16,3357
	ldi R17,13
	xcall _reportParamValue
	.dbline 4423
; 
; 		 	sendParamChangeTrap(OID_DBOARD_IN_1, 0x02);
	ldi R18,2
	ldi R16,3354
	ldi R17,13
	xcall _sendParamChangeTrap
	.dbline 4424
; 		 	sendParamChangeTrap(OID_DBOARD_IN_2, 0x02);
	ldi R18,2
	ldi R16,3355
	ldi R17,13
	xcall _sendParamChangeTrap
	.dbline 4425
; 		 	sendParamChangeTrap(OID_DBOARD_IN_3, 0x02);
	ldi R18,2
	ldi R16,3356
	ldi R17,13
	xcall _sendParamChangeTrap
	.dbline 4426
; 		 	sendParamChangeTrap(OID_DBOARD_IN_4, 0x02);
	ldi R18,2
	ldi R16,3357
	ldi R17,13
	xcall _sendParamChangeTrap
	.dbline 4428
; 
; 		 	sendParamChangeTrap(OID_DEF_CUSTM_DB_BUT, 0x02);
	ldi R18,2
	ldi R16,3358
	ldi R17,13
	xcall _sendParamChangeTrap
	.dbline 4430
; 			
; 			sendParamChangeTrap(OID_TITLE_IN_AUDIO, 0x02);
	ldi R18,2
	ldi R16,2577
	ldi R17,10
	xcall _sendParamChangeTrap
	.dbline 4431
; 		 }
L178:
	.dbline 4432
; 		 writeDboardInputs2FPGA();
	xcall _writeDboardInputs2FPGA
	.dbline 4433
; 	  }	 
L175:
	.dbline 4434
;    }
L173:
	.dbline -2
L172:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r s 20 I
	.dbend
	.area lit(rom, con, rel)
L147:
	.byte 'A,'T,'S,'C,32,'R,'e,'c,'o,'m,'m,'e,'n,'d,'e,'d
	.byte 32,'L,'o,'u,'d,'n,'e,'s,'s,40,45,50,52,32,'L,'K
	.byte 'F,'S,41,0
L146:
	.byte 'C,'o,'m,'p,'r,'e,'s,'s,'o,'r,32,'R,'a,'t,'i,'o
	.byte 0
L145:
	.byte 'C,'o,'m,'p,'r,'e,'s,'s,'o,'r,32,'T,'h,'r,'e,'s
	.byte 'h,'o,'l,'d,32,40,'d,'b,41,0
L144:
	.byte 'F,'r,'e,'q,'u,'e,'n,'c,'y,32,'S,'h,'a,'p,'i,'n
	.byte 'g,0
L143:
	.byte 'R,'e,'l,'e,'a,'s,'e,47,'F,'a,'l,'l,32,40,'m,'s
	.byte 41,0
L142:
	.byte 'A,'t,'t,'a,'c,'k,47,'R,'i,'s,'e,32,40,'m,'s,41
	.byte 0
L141:
	.byte 'N,'o,'i,'s,'e,32,'F,'l,'o,'o,'r,32,40,'d,'b,41
	.byte 0
L140:
	.byte 'D,'e,'a,'d,32,'B,'a,'n,'d,32,40,'d,'b,41,0
L139:
	.byte 'L,'o,'w,'e,'r,32,'T,'h,'r,'e,'s,'h,'o,'l,'d,32
	.byte 40,'d,'b,41,0
L138:
	.byte 'U,'p,'p,'e,'r,32,'T,'h,'r,'e,'s,'h,'o,'l,'d,32
	.byte 40,'d,'b,41,0
L137:
	.byte 'C,'o,'r,'r,'e,'c,'t,'i,'o,'n,32,'R,'a,'t,'i,'o
	.byte 0
L136:
	.byte 'O,'u,'t,'p,'u,'t,32,'M,'o,'d,'e,0
L135:
	.byte 'B,'y,'p,'a,'s,'s,0
L134:
	.byte 'I,'n,45,'l,'i,'n,'e,0
L133:
	.byte 'I,'T,'U,45,'R,32,'B,'S,46,49,55,55,48,32,'T,'a
	.byte 'r,'g,'e,'t,32,'L,'o,'u,'d,'n,'e,'s,'s,32,40,'L
	.byte 'K,'F,'S,41,0
L132:
	.byte 'P,'r,'e,'s,'e,'t,0
L131:
	.byte 'U,'s,'e,'r,0
L130:
	.byte 'A,'g,'g,'r,'e,'s,'s,'i,'v,'e,0
L129:
	.byte 'M,'e,'d,'i,'u,'m,0
L128:
	.byte 'L,'i,'g,'h,'t,0
L127:
	.byte 'N,'L,'C,32,'S,'e,'t,'t,'i,'n,'g,'s,0
L126:
	.byte 'D,'T,'S,32,'A,'l,'g,'o,'r,'i,'t,'h,'m,32,'R,'e
	.byte 'v,'i,'s,'i,'o,'n,0
L125:
	.byte 'F,'i,'r,'m,'w,'a,'r,'e,32,'R,'e,'v,'i,'s,'i,'o
	.byte 'n,0
L124:
	.byte 49,46,48,0
L123:
	.byte 'H,'a,'r,'d,'w,'a,'r,'e,32,'R,'e,'v,'i,'s,'i,'o
	.byte 'n,0
L122:
	.byte 48,46,48,0
L121:
	.byte 'S,'e,'r,'i,'a,'l,32,'N,'o,46,0
L120:
	.byte 'M,'o,'d,'e,'l,32,'N,'o,46,0
L119:
	.byte 48,48,48,48,0
L118:
	.byte 'D,'T,'S,32,'F,'u,'n,'c,'t,'i,'o,'n,0
L117:
	.byte 'E,'r,'r,'o,'r,45,'I,'n,'c,'o,'m,'p,'a,'t,'i,'b
	.byte 'l,'e,32,'D,'T,'S,32,'B,'o,'a,'r,'d,0
L116:
	.byte 'O,'K,0
L115:
	.byte 'U,'p,'m,'i,'x,0
L114:
	.byte 'P,'a,'s,'s,45,'T,'h,'r,'o,'u,'g,'h,0
L113:
	.byte 'A,'u,'t,'o,0
L112:
	.byte 'E,'r,'r,'o,'r,0
L111:
	.byte 'd,'t,'s,32,'a,'u,'d,'i,'o,0
L110:
	.byte 'D,'T,'S,32,'A,'u,'d,'i,'o,32,'I,'n,32,40,'D,'e
	.byte 'f,'a,'u,'l,'t,41,58,0
L109:
	.byte 'D,'T,'S,32,'A,'u,'d,'i,'o,32,'I,'n,32,40,'C,'u
	.byte 's,'t,'o,'m,41,58,0
L108:
	.byte 'L,'e,'f,'t,32,'C,'h,'a,'n,'n,'e,'l,58,0
L107:
	.byte 'R,'i,'g,'h,'t,32,'C,'h,'a,'n,'n,'e,'l,58,0
L103:
	.byte 's,'d,'i,32,'a,'u,'d,'i,'o,0
L102:
	.byte 'S,'D,'I,32,'E,'m,'b,'e,'d,'d,'e,'d,32,'A,'u,'d
	.byte 'i,'o,40,'D,'e,'f,'a,'u,'l,'t,41,58,0
L101:
	.byte 'S,'D,'I,32,'E,'m,'b,'e,'d,'d,'e,'d,32,'A,'u,'d
	.byte 'i,'o,40,'C,'u,'s,'t,'o,'m,41,58,0
L100:
	.byte 'H,'E,'L,'P,0
L99:
	.byte 'S,'E,'T,'T,'I,'N,'G,'S,0
L98:
	.byte 60,'h,51,62,'W,'a,'r,'d,45,'B,'e,'c,'k,32,'S,'y
	.byte 's,'t,'e,'m,'s,60,47,'h,51,62,0
L97:
	.byte 'O,'U,'T,'P,'U,'T,0
L96:
	.byte 'I,'n,'p,'u,'t,0
L95:
	.byte 'I,'N,'P,'U,'T,0
L94:
	.byte 'H,'i,'d,0
L93:
	.byte 'H,'i,'d,'d,'e,'n,32,'L,'i,'n,'e,0
L92:
	.byte 'S,'e,'p,45,49,0
L91:
	.byte 'L,'i,'n,'e,32,'O,'n,'l,'y,0
L90:
	.byte 'G,'o,32,'t,'o,32,'C,'u,'s,'t,'o,'m,32,'S,'e,'t
	.byte 't,'i,'n,'g,'s,0
L89:
	.byte 'S,'e,'t,0
L88:
	.byte 'G,'o,32,'t,'o,32,'D,'e,'f,'a,'u,'l,'t,32,'S,'e
	.byte 't,'t,'i,'n,'g,'s,0
L87:
	.byte 'A,'E,'S,52,32,40,'A,'u,'x,32,'L,32,47,32,'R,41
	.byte 0
L86:
	.byte 'A,'E,'S,51,32,40,'L,'s,32,47,32,'R,'s,41,0
L85:
	.byte 'A,'E,'S,50,32,40,'C,32,47,32,'L,'F,'E,41,0
L84:
	.byte 'A,'E,'S,49,32,40,'L,32,47,32,'R,41,0
L83:
	.byte 'E,'m,'b,'e,'d,'d,'e,'d,32,'A,'E,'S,56,32,'R,0
L82:
	.byte 'E,'m,'b,'e,'d,'d,'e,'d,32,'A,'E,'S,56,32,'L,0
L81:
	.byte 'E,'m,'b,'e,'d,'d,'e,'d,32,'A,'E,'S,55,32,'R,0
L80:
	.byte 'E,'m,'b,'e,'d,'d,'e,'d,32,'A,'E,'S,55,32,'L,0
L79:
	.byte 'E,'m,'b,'e,'d,'d,'e,'d,32,'A,'E,'S,54,32,'R,0
L78:
	.byte 'E,'m,'b,'e,'d,'d,'e,'d,32,'A,'E,'S,54,32,'L,0
L77:
	.byte 'E,'m,'b,'e,'d,'d,'e,'d,32,'A,'E,'S,53,32,'R,0
L76:
	.byte 'E,'m,'b,'e,'d,'d,'e,'d,32,'A,'E,'S,53,32,'L,0
L75:
	.byte 'E,'m,'b,'e,'d,'d,'e,'d,32,'A,'E,'S,52,32,'R,0
L74:
	.byte 'E,'m,'b,'e,'d,'d,'e,'d,32,'A,'E,'S,52,32,'L,0
L73:
	.byte 'E,'m,'b,'e,'d,'d,'e,'d,32,'A,'E,'S,51,32,'R,0
L72:
	.byte 'E,'m,'b,'e,'d,'d,'e,'d,32,'A,'E,'S,51,32,'L,0
L71:
	.byte 'E,'m,'b,'e,'d,'d,'e,'d,32,'A,'E,'S,50,32,'R,0
L70:
	.byte 'E,'m,'b,'e,'d,'d,'e,'d,32,'A,'E,'S,50,32,'L,0
L69:
	.byte 'E,'m,'b,'e,'d,'d,'e,'d,32,'A,'E,'S,49,32,'R,0
L68:
	.byte 'E,'m,'b,'e,'d,'d,'e,'d,32,'A,'E,'S,49,32,'L,0
L67:
	.byte 'G,'r,'o,'u,'p,52,44,32,'A,'E,'S,56,0
L66:
	.byte 'G,'r,'o,'u,'p,52,44,32,'A,'E,'S,55,0
L65:
	.byte 'G,'r,'o,'u,'p,51,44,32,'A,'E,'S,54,0
L64:
	.byte 'G,'r,'o,'u,'p,51,44,32,'A,'E,'S,53,0
L63:
	.byte 'G,'r,'o,'u,'p,50,44,32,'A,'E,'S,52,0
L62:
	.byte 'G,'r,'o,'u,'p,50,44,32,'A,'E,'S,51,0
L61:
	.byte 'G,'r,'o,'u,'p,49,44,32,'A,'E,'S,50,0
L60:
	.byte 'G,'r,'o,'u,'p,49,44,32,'A,'E,'S,49,0
L59:
	.byte 'E,'m,'b,32,'A,'E,'S,56,32,'R,0
L58:
	.byte 'E,'m,'b,32,'A,'E,'S,56,32,'L,0
L57:
	.byte 'E,'m,'b,32,'A,'E,'S,55,32,'R,0
L56:
	.byte 'E,'m,'b,32,'A,'E,'S,55,32,'L,0
L55:
	.byte 'E,'m,'b,32,'A,'E,'S,54,32,'R,0
L54:
	.byte 'E,'m,'b,32,'A,'E,'S,54,32,'L,0
L53:
	.byte 'E,'m,'b,32,'A,'E,'S,53,32,'R,0
L52:
	.byte 'E,'m,'b,32,'A,'E,'S,53,32,'L,0
L51:
	.byte 'E,'m,'b,32,'A,'E,'S,52,32,'R,0
L50:
	.byte 'E,'m,'b,32,'A,'E,'S,52,32,'L,0
L49:
	.byte 'E,'m,'b,32,'A,'E,'S,51,32,'R,0
L48:
	.byte 'E,'m,'b,32,'A,'E,'S,51,32,'L,0
L47:
	.byte 'E,'m,'b,32,'A,'E,'S,50,32,'R,0
L46:
	.byte 'E,'m,'b,32,'A,'E,'S,50,32,'L,0
L45:
	.byte 'E,'m,'b,32,'A,'E,'S,49,32,'R,0
L44:
	.byte 'E,'m,'b,32,'A,'E,'S,49,32,'L,0
L43:
	.byte 'E,'x,'t,32,'A,'E,'S,50,32,'R,32,47,'S,'R,'C,32
	.byte 'O,'N,0
L42:
	.byte 'E,'x,'t,32,'A,'E,'S,50,32,'L,32,47,'S,'R,'C,32
	.byte 'O,'N,0
L41:
	.byte 'E,'x,'t,32,'A,'E,'S,49,32,'R,32,47,'S,'R,'C,32
	.byte 'O,'N,0
L40:
	.byte 'E,'x,'t,32,'A,'E,'S,49,32,'L,32,47,'S,'R,'C,32
	.byte 'O,'N,0
L39:
	.byte 'E,'x,'t,32,'A,'E,'S,50,32,'R,32,47,'S,'R,'C,32
	.byte 'O,'F,'F,0
L38:
	.byte 'E,'x,'t,32,'A,'E,'S,50,32,'L,32,47,'S,'R,'C,32
	.byte 'O,'F,'F,0
L37:
	.byte 'E,'x,'t,32,'A,'E,'S,49,32,'R,32,47,'S,'R,'C,32
	.byte 'O,'F,'F,0
L36:
	.byte 'E,'x,'t,32,'A,'E,'S,49,32,'L,32,47,'S,'R,'C,32
	.byte 'O,'F,'F,0
L35:
	.byte 'D,'T,'S,32,'A,'u,'x,32,'R,0
L34:
	.byte 'D,'T,'S,32,'A,'u,'x,32,'L,0
L33:
	.byte 'D,'T,'S,32,'R,'s,0
L32:
	.byte 'D,'T,'S,32,'L,'s,0
L31:
	.byte 'D,'T,'S,32,'L,'F,'E,0
L30:
	.byte 'D,'T,'S,32,'C,0
L29:
	.byte 'D,'T,'S,32,'R,0
L28:
	.byte 'D,'T,'S,32,'L,0
L27:
	.byte 'A,'u,'d,'i,'o,32,'E,'m,'b,'e,'d,'d,'e,'r,32,'S
	.byte 'e,'t,'t,'i,'n,'g,'s,0
L26:
	.byte 'S,'a,'v,'e,0
L25:
	.byte 'A,'u,'d,'i,'o,32,'G,'r,'o,'u,'p,'s,32,'E,'n,'a
	.byte 'b,'l,'e,'d,0
L24:
	.byte 52,0
L23:
	.byte 51,0
L22:
	.byte 50,0
L21:
	.byte 49,0
L20:
	.byte 0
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
	.byte 'E,'x,'t,'e,'r,'n,'a,'l,32,'A,'u,'d,'i,'o,0
L12:
	.byte 45,45,45,45,0
L11:
	.byte 'E,'m,'b,'e,'d,'d,'e,'d,32,'A,'u,'d,'i,'o,0
L10:
	.byte 45,45,45,45,32,32,45,45,45,45,32,32,45,45,45,45
	.byte 32,32,45,45,45,45,0
L9:
	.byte 'S,'D,'I,32,'F,'o,'r,'m,'a,'t,0
L8:
	.byte 'U,'n,'l,'o,'c,'k,'e,'d,0
L7:
	.byte 'W,'e,'b,'s,'i,'t,'e,0
L6:
	.byte 'w,'w,'w,46,'w,'a,'r,'d,45,'b,'e,'c,'k,46,'c,'o
	.byte 'm,0
L5:
	.byte 'N,'a,'m,'e,0
L4:
	.byte 'S,'D,47,'H,'D,47,51,'G,32,'S,'D,'I,32,'E,'m,'b
	.byte 'e,'d,'d,'e,'d,32,'A,'u,'d,'i,'o,32,'P,'r,'o,'c
	.byte 'e,'s,'s,'o,'r,32,'w,47,32,'D,'T,'S,32,'N,'L,'C
	.byte 0
; }
; #endif
; #endif
	.area  func_lit
PL_reportToCan:	.word `_reportToCan
PL_getCardAlarm:	.word `_getCardAlarm
PL_getHelpNlcPreset:	.word `_getHelpNlcPreset
PL_getHelpNlcSave:	.word `_getHelpNlcSave
PL_getHelpNlcPresetSave:	.word `_getHelpNlcPresetSave
PL_getHelpNlcCompRatio:	.word `_getHelpNlcCompRatio
PL_getHelpNlcCompThresh:	.word `_getHelpNlcCompThresh
PL_getHelpNlcReleaseFall:	.word `_getHelpNlcReleaseFall
PL_getHelpNlcAttackRise:	.word `_getHelpNlcAttackRise
PL_getHelpNlcNoiseFloor:	.word `_getHelpNlcNoiseFloor
PL_getHelpNlcDeadBand:	.word `_getHelpNlcDeadBand
PL_getHelpNlcLowerThresh:	.word `_getHelpNlcLowerThresh
PL_getHelpNlcUpperThresh:	.word `_getHelpNlcUpperThresh
PL_getHelpNlcCorrRatio:	.word `_getHelpNlcCorrRatio
PL_getHelpNlcRecommendedLevel:	.word `_getHelpNlcRecommendedLevel
PL_getHelpNlcTargetLevel:	.word `_getHelpNlcTargetLevel
PL_getHelpNlcOutputMode:	.word `_getHelpNlcOutputMode
PL_setTargetLevel1770:	.word `_setTargetLevel1770
PL_setNlcUserSave:	.word `_setNlcUserSave
PL_setNlcUserCompressorRatio:	.word `_setNlcUserCompressorRatio
PL_getNlcCompressorRatio:	.word `_getNlcCompressorRatio
PL_setNlcUserCompressorThreshold:	.word `_setNlcUserCompressorThreshold
PL_getNlcCompressorThreshold:	.word `_getNlcCompressorThreshold
PL_setNlcUserFrequencyShaping:	.word `_setNlcUserFrequencyShaping
PL_getNlcFrequencyShaping:	.word `_getNlcFrequencyShaping
PL_setNlcUserReleaseFall:	.word `_setNlcUserReleaseFall
PL_getNlcReleaseFall:	.word `_getNlcReleaseFall
PL_setNlcUserAttackRise:	.word `_setNlcUserAttackRise
PL_getNlcAttackRise:	.word `_getNlcAttackRise
PL_setNlcUserNoiseFloor:	.word `_setNlcUserNoiseFloor
PL_getNlcNoiseFloor:	.word `_getNlcNoiseFloor
PL_setNlcUserDeadBand:	.word `_setNlcUserDeadBand
PL_getNlcDeadBand:	.word `_getNlcDeadBand
PL_setNlcUserLowerThreshold:	.word `_setNlcUserLowerThreshold
PL_getNlcLowerThreshold:	.word `_getNlcLowerThreshold
PL_setNlcUserUpperThreshold:	.word `_setNlcUserUpperThreshold
PL_getNlcUpperThreshold:	.word `_getNlcUpperThreshold
PL_setNlcUserCorrectionRatio:	.word `_setNlcUserCorrectionRatio
PL_getNlcCorrectionRatio:	.word `_getNlcCorrectionRatio
PL_setNlcOutputMode:	.word `_setNlcOutputMode
PL_getNlcOutputMode:	.word `_getNlcOutputMode
PL_setNlcTargetLevel:	.word `_setNlcTargetLevel
PL_getNlcTargetLevel:	.word `_getNlcTargetLevel
PL_setDtsNlcPreset:	.word `_setDtsNlcPreset
PL_getDtsNlcPreset:	.word `_getDtsNlcPreset
PL_setDtsNlcSave:	.word `_setDtsNlcSave
PL_getDtsAlgorithmRevString:	.word `_getDtsAlgorithmRevString
PL_getDtsFirmwareRevString:	.word `_getDtsFirmwareRevString
PL_getDtsHardwareRevString:	.word `_getDtsHardwareRevString
PL_getDtsSerialNo:	.word `_getDtsSerialNo
PL_getDtsModelNo:	.word `_getDtsModelNo
PL_getDtsStatus:	.word `_getDtsStatus
PL_getLrLabel:	.word `_getLrLabel
PL_getHelpExternalAudio:	.word `_getHelpExternalAudio
PL_getHelpDtsSetDefaultAudio:	.word `_getHelpDtsSetDefaultAudio
PL_getHelpDtsInputAudio:	.word `_getHelpDtsInputAudio
PL_getHelpSetDefaultAudio:	.word `_getHelpSetDefaultAudio
PL_getHelpSdiAudioEmbedder:	.word `_getHelpSdiAudioEmbedder
PL_getHelpAudioSave:	.word `_getHelpAudioSave
PL_getHelpAudioGroups:	.word `_getHelpAudioGroups
PL_setDboardDefaultInput:	.word `_setDboardDefaultInput
PL_setDefaultRouting:	.word `_setDefaultRouting
PL_setDboardIn4:	.word `_setDboardIn4
PL_getDboardIn4:	.word `_getDboardIn4
PL_setDboardIn3:	.word `_setDboardIn3
PL_getDboardIn3:	.word `_getDboardIn3
PL_setDboardIn2:	.word `_setDboardIn2
PL_getDboardIn2:	.word `_getDboardIn2
PL_setDboardIn1:	.word `_setDboardIn1
PL_getDboardIn1:	.word `_getDboardIn1
PL_setMuxAes8:	.word `_setMuxAes8
PL_getMuxAes8:	.word `_getMuxAes8
PL_setMuxAes7:	.word `_setMuxAes7
PL_getMuxAes7:	.word `_getMuxAes7
PL_setMuxAes6:	.word `_setMuxAes6
PL_getMuxAes6:	.word `_getMuxAes6
PL_setMuxAes5:	.word `_setMuxAes5
PL_getMuxAes5:	.word `_getMuxAes5
PL_setMuxAes4:	.word `_setMuxAes4
PL_getMuxAes4:	.word `_getMuxAes4
PL_setMuxAes3:	.word `_setMuxAes3
PL_getMuxAes3:	.word `_getMuxAes3
PL_setMuxAes2:	.word `_setMuxAes2
PL_getMuxAes2:	.word `_getMuxAes2
PL_setMuxAes1:	.word `_setMuxAes1
PL_getMuxAes1:	.word `_getMuxAes1
PL_setAudioRoutSave:	.word `_setAudioRoutSave
PL_parAccessReadWrite:	.word `_parAccessReadWrite
PL_setAudioGroups:	.word `_setAudioGroups
PL_getAudioGroups:	.word `_getAudioGroups
PL_getHelpDashDisabled:	.word `_getHelpDashDisabled
PL_getSdiStandardAlarm:	.word `_getSdiStandardAlarm
PL_getXAudioStatusString:	.word `_getXAudioStatusString
PL_getAudioStatusString:	.word `_getAudioStatusString
PL_getSdiFormatName:	.word `_getSdiFormatName
PL_parAccessReadOnly:	.word `_parAccessReadOnly
