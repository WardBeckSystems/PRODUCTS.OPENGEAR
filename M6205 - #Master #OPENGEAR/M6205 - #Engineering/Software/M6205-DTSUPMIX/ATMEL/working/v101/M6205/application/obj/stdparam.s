	.module stdparam.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\framework\stdparam.c
	.area lit(rom, con, rel)
_productStringParam::
	.word L2
	.byte 16
	.word PL_getProductName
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
	.dbsym e productStringParam _productStringParam kS[sStringParam]
_productParam::
	.word L2
	.word 261
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 0
	.word _stringParamType
	.word _productStringParam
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
	.dbsym e productParam _productParam kS[sParam]
_supplierStringParam::
	.word L3
	.byte 32
	.word PL_getSupplierName
	.word 0
	.word 0
	.dbsym e supplierStringParam _supplierStringParam kS[sStringParam]
_supplierParam::
	.word L4
	.word 258
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 0
	.word _stringParamType
	.word _supplierStringParam
	.dbsym e supplierParam _supplierParam kS[sParam]
_sernumStringParam::
	.word L3
	.byte 20
	.word PL_getSerialNumber
	.word 0
	.word 0
	.dbsym e sernumStringParam _sernumStringParam kS[sStringParam]
_sernumParam::
	.word L5
	.word 262
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 0
	.word _stringParamType
	.word _sernumStringParam
	.dbsym e sernumParam _sernumParam kS[sParam]
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\framework\stdparam.c
	.dbfunc e getBoardInfo _getBoardInfo fpc
;           buff -> R10,R11
	.even
_getBoardInfo::
	st -y,R10
	st -y,R11
	movw R10,R16
	sbiw R28,4
	.dbline -1
	.dbline 139
; // Filename: stdparam.c
; // Project: OGP-SDK-AVR openGear AVR Software Development Kit for the ZTC-8399
; //                                                                          
; // Copyright (c) 2009 Ross Video Limited. www.rossvideo.com                 
; //                                                                          
; // This file is distributed under the terms of the License Agreement made   
; // between Ross Video Limited and you, as licensee, (the "License"). Use of 
; // this file by you constitutes your agreement to be bound by the License.  
; // If you do not intend to be bound by the License, then you must immediately
; // cease to use this file and delete all copies of it from your system and/or
; // equipment. In the event of any conflict or inconsistency between the      
; // License and the statements made herein, the provisions of the License shall
; // govern.                                                                  
; //                                                                          
; // This file is owned and controlled by and the property of Ross Video Ltd. 
; // and may be reproduced by you solely for design, simulation, implementation
; // and creation of design files limited to openGear devices or technologies. 
; // Any unauthorized use, including use with non-openGear devices or          
; // technologies is expressly prohibited and immediately terminates your     
; // license. You are prohibited from reverse engineering this file and from  
; // modifying it in any way without the express prior written consent of     
; // Ross Video Ltd, which may be withheld for any reason. Any reproduction by
; // you of this file must acknowledge in writing that it is the property of  
; // Ross Video Ltd and used under license.                                   
; //                                                                          
; // This file is provided without any express or implied warranties, including,
; // but not limited to, the implied warranties of merchantability and fitness
; // for a particular purpose. It is not intended for use in life support     
; // appliances, devices, or systems. Use in such applications is expressly   
; // prohibited.                                                              
; //                                                                          
; // Ross Video Inc. makes no guarantee or representations regarding the use  
; // of, or the results of the use of, the software and documentation in terms 
; // of correctness, accuracy, reliability, currency, or otherwise; and you   
; // rely on the software, documentation and results solely at your own risk. 
; //                                                                          
; // "openGear" is a trade-mark of Ross Video Limited.  All rights reserved. 
; //                                                                          
; // $Revision: 1.1 $ $Date: 2009/05/08 16:00:53 $                            
; //                                                                          
; // Description:
; //      This defines standard parameters used by all products.
; 
; 
; #include <stdio.h>
; 
; #include "common/adclib.h"
; #include "common/board.h"
; #include "common/headroom.h"
; #include "common/product.h"
; #include "common/stackchk.h"
; #include "common/errlog.h"
; 
; #include "params/intparam.h"
; #include "params/intrange.h"
; #include "params/intchoice.h"
; #include "params/stringparam.h"
; #include "params/paramdef.h"
; #include "params/oids.h"
; 
; #include "framework/parman.h"
; #include "framework/stdparam.h"
; 
; // EE tags associated with each persistent param
; #define TAG_VERBOSITY       OID_VERBOSITY
; 
; //===========================================================================//
; // product name
; StringParam productStringParam =
; {
;    "Product",            // default value
;    16,                   // maximum length
;    getProductName,       // get function
;    NULL,                 // set function
;    NULL                  // constraint
; };
; 
; Param productParam =
; {
;    "Product",           // name
;    OID_PRODUCT_NAME,    // oid
;    EETAG_NONE,          // read only
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_NONE,         // widget
;    &stringParamType,    // type
;    &productStringParam  // type-specific content
; };
; 
; //===========================================================================//
; // supplier name
; StringParam supplierStringParam =
; {
;    "n/a",                // default value
;    32,                   // maximum length
;    getSupplierName,      // get function
;    NULL,                 // set function
;    NULL                  // constraint
; };
; 
; Param supplierParam =
; {
;    "Supplier",          // name
;    OID_SUPPLIER,        // oid
;    EETAG_NONE,          // read only
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_NONE,         // widget
;    &stringParamType,    // type
;    &supplierStringParam  // type-specific content
; };
; 
; //===========================================================================//
; // serial number
; StringParam sernumStringParam =
; {
;    "n/a",                // default value
;    20,                   // maximum length
;    getSerialNumber,      // get function
;    NULL,                 // set function
;    NULL                  // constraint
; };
; 
; Param sernumParam =
; {
;    "Serial Number",     // name
;    OID_SERIAL_NUM,      // oid
;    EETAG_NONE,          // read only
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_NONE,         // widget
;    &stringParamType,    // type
;    &sernumStringParam   // type-specific content
; };
; 
; //===========================================================================//
; // board issue/rev
; char* getBoardInfo(char* buff)
; {
	.dbline 140
;    if (buff != NULL)
	tst R10
	brne X0
	tst R11
	breq L7
X0:
	.dbline 141
;    {
	.dbline 142
;       csprintf(buff, "%d%c",  getAdcBin(ADC_BOARDISSUE),
	ldi R16,7
	xcall _getAdcBin
	movw R4,R16
	ldi R16,6
	push R4
	push R5
	xcall _getAdcLetter
	pop R5
	pop R4
	mov R2,R16
	clr R3
	std y+3,R3
	std y+2,R2
	std y+1,R5
	std y+0,R4
	ldi R18,<L9
	ldi R19,>L9
	movw R16,R10
	xcall _csprintf
	.dbline 144
;                               getAdcLetter(ADC_BOARDREV));
;    }
L7:
	.dbline 145
;    return buff;
	movw R16,R10
	.dbline -2
L6:
	.dbline 0 ; func end
	adiw R28,4
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r buff 10 pc
	.dbend
	.area lit(rom, con, rel)
_boardStringParam::
	.word L10
	.byte 16
	.word PL_getBoardInfo
	.word 0
	.word 0
	.dbsym e boardStringParam _boardStringParam kS[sStringParam]
_boardRevParam::
	.word L11
	.word 264
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 0
	.word _stringParamType
	.word _boardStringParam
	.dbsym e boardRevParam _boardRevParam kS[sParam]
_optionCardIntParam::
	.word 0
	.word PL_getOptionCardType
	.word 0
	.word 0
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
	.dbstruct 0 8 sIntParam
	.dbfield 0 dval I
	.dbfield 2 get pfI
	.dbfield 4 set pfV
	.dbfield 6 constraint pkS[sIntConstraint]
	.dbend
	.dbsym e optionCardIntParam _optionCardIntParam kS[sIntParam]
_optionCardParam::
	.word L12
	.word 266
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 0
	.word _intParamType
	.word _optionCardIntParam
	.dbsym e optionCardParam _optionCardParam kS[sParam]
_rearModuleStringParam::
	.word L13
	.byte 32
	.word PL_getRearModuleName
	.word 0
	.word 0
	.dbsym e rearModuleStringParam _rearModuleStringParam kS[sStringParam]
_rearModuleParam::
	.word L14
	.word 519
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 0
	.word _stringParamType
	.word _rearModuleStringParam
	.dbsym e rearModuleParam _rearModuleParam kS[sParam]
_softwareStringParam::
	.word L15
	.byte 20
	.word PL_getSoftwareRevString
	.word 0
	.word 0
	.dbsym e softwareStringParam _softwareStringParam kS[sStringParam]
_softwareParam::
	.word L16
	.word 267
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 0
	.word _stringParamType
	.word _softwareStringParam
	.dbsym e softwareParam _softwareParam kS[sParam]
_currentIntParam::
	.word 0
	.word PL_getCardCurrent
	.word 0
	.word 0
	.dbsym e currentIntParam _currentIntParam kS[sIntParam]
_currentParam::
	.word L17
	.word 517
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 0
	.word _intParamType
	.word _currentIntParam
	.dbsym e currentParam _currentParam kS[sParam]
_voltageIntParam::
	.word 0
	.word PL_getSupplyVoltage
	.word 0
	.word 0
	.dbsym e voltageIntParam _voltageIntParam kS[sIntParam]
_voltageParam::
	.word L18
	.word 516
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 0
	.word _intParamType
	.word _voltageIntParam
	.dbsym e voltageParam _voltageParam kS[sParam]
_ramIntParam::
	.word 0
	.word PL_getStackMargin
	.word 0
	.word 0
	.dbsym e ramIntParam _ramIntParam kS[sIntParam]
_ramParam::
	.word L19
	.word 522
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 0
	.word _intParamType
	.word _ramIntParam
	.dbsym e ramParam _ramParam kS[sParam]
_headroomIntParam::
	.word 0
	.word PL_getHeadroom
	.word 0
	.word 0
	.dbsym e headroomIntParam _headroomIntParam kS[sIntParam]
_headroomParam::
	.word L20
	.word 521
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 0
	.word _intParamType
	.word _headroomIntParam
	.dbsym e headroomParam _headroomParam kS[sParam]
_eebankIntParam::
	.word 0
	.word PL_getEEbank
	.word 0
	.word 0
	.dbsym e eebankIntParam _eebankIntParam kS[sIntParam]
_eebankParam::
	.word L21
	.word 523
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 0
	.word _intParamType
	.word _eebankIntParam
	.dbsym e eebankParam _eebankParam kS[sParam]
_lockValues::
	.word 0
	.word L22
	.word 1
	.word L23
	.dbstruct 0 4 .1
	.dbfield 0 value I
	.dbfield 2 name pkc
	.dbend
	.dbsym e lockValues _lockValues A[8:2]kS[.1]
_lockChoice::
	.word _intChoiceType
	.word 2
	.word _lockValues
	.dbsym e lockChoice _lockChoice kS[sIntConstraint]
_lockIntParam::
	.word 0
	.word PL_getEditPermission
	.word PL_setEditPermission
	.word _lockChoice
	.dbsym e lockIntParam _lockIntParam kS[sIntParam]
_cardLockParam::
	.word L24
	.word 1537
	.word 1537
	.word PL_parAccessReadWrite
	.byte 0
	.byte 0
	.word _intParamType
	.word _lockIntParam
	.dbsym e cardLockParam _cardLockParam kS[sParam]
_verbValues::
	.word 0
	.word L25
	.word 1
	.word L26
	.word 2
	.word L27
	.word 3
	.word L28
	.dbsym e verbValues _verbValues A[16:4]kS[.1]
_verbChoice::
	.word _intChoiceType
	.word 4
	.word _verbValues
	.dbsym e verbChoice _verbChoice kS[sIntConstraint]
_verbIntParam::
	.word 2
	.word PL_getLogVerbosity
	.word PL_setLogVerbosity
	.word _verbChoice
	.dbsym e verbIntParam _verbIntParam kS[sIntParam]
_verbosityParam::
	.word L29
	.word 1538
	.word 1538
	.word PL_parAccessReadWrite
	.byte 0
	.byte 0
	.word _intParamType
	.word _verbIntParam
	.dbsym e verbosityParam _verbosityParam kS[sParam]
L29:
	.byte 'L,'o,'g,32,'V,'e,'r,'b,'o,'s,'i,'t,'y,0
L28:
	.byte 'E,'r,'r,'o,'r,0
L27:
	.byte 'W,'a,'r,'n,'i,'n,'g,0
L26:
	.byte 'I,'n,'f,'o,0
L25:
	.byte 'D,'e,'b,'u,'g,0
L24:
	.byte 'E,'d,'i,'t,32,'p,'e,'r,'m,'i,'s,'s,'i,'o,'n,0
L23:
	.byte 'L,'o,'c,'k,'e,'d,0
L22:
	.byte 'U,'n,'l,'o,'c,'k,'e,'d,0
L21:
	.byte 'E,'E,32,'b,'a,'n,'k,0
L20:
	.byte 'C,'P,'U,32,'h,'e,'a,'d,'r,'o,'o,'m,0
L19:
	.byte 'R,'A,'M,32,'a,'v,'a,'i,'l,'a,'b,'l,'e,0
L18:
	.byte 'V,'o,'l,'t,'a,'g,'e,32,40,'m,'V,41,0
L17:
	.byte 'C,'u,'r,'r,'e,'n,'t,32,40,'m,'A,41,0
L16:
	.byte 'S,'o,'f,'t,'w,'a,'r,'e,32,'R,'e,'v,0
L15:
	.byte 49,46,48,0
L14:
	.byte 'R,'e,'a,'r,32,'M,'o,'d,'u,'l,'e,0
L13:
	.byte 'U,'n,'s,'u,'p,'p,'o,'r,'t,'e,'d,0
L12:
	.byte 'O,'p,'t,'i,'o,'n,32,'B,'o,'a,'r,'d,0
L11:
	.byte 'B,'o,'a,'r,'d,32,'R,'e,'v,0
L10:
	.byte 'b,'o,'a,'r,'d,0
L9:
	.byte 37,'d,37,'c,0
L5:
	.byte 'S,'e,'r,'i,'a,'l,32,'N,'u,'m,'b,'e,'r,0
L4:
	.byte 'S,'u,'p,'p,'l,'i,'e,'r,0
L3:
	.byte 'n,47,'a,0
L2:
	.byte 'P,'r,'o,'d,'u,'c,'t,0
; }
; 
; StringParam boardStringParam =
; {
;    "board",              // default value
;    16,                   // maximum length
;    getBoardInfo,         // get function
;    NULL,                 // set function
;    NULL                  // constraint
; };
; 
; Param boardRevParam =
; {
;    "Board Rev",         // name
;    OID_BOARD_REV,       // oid
;    EETAG_NONE,          // tag - store in RAM only
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_NONE,         // widget
;    &stringParamType,    // type
;    &boardStringParam    // type-specific content
; };
; 
; //===========================================================================//
; // daughter board type
; IntParam optionCardIntParam =
; {
;    0,                    // default value
;    getOptionCardType,    // get function
;    NULL,                 // set function
;    NULL                  // constraint
; };
; 
; Param optionCardParam =
; {
;    "Option Board",      // name
;    OID_DAUGHTER_TYPE,   // oid
;    EETAG_NONE,          // tag
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_NONE,         // widget
;    &intParamType,       // type
;    &optionCardIntParam  // type-specific content
; };
; 
; //===========================================================================//
; StringParam rearModuleStringParam =
; {
;    "Unsupported",       // default value
;    32,                  // maximum length
;    getRearModuleName,   // get function
;    NULL,                // set function
;    NULL                 // constraint
; };
; 
; Param rearModuleParam =
; {
;    "Rear Module",          // name
;    OID_REAR_MODULE,        // oid
;    EETAG_NONE,             // tag
;    ACCESS_READONLY,        // access
;    PRECISION_NONE,         // precision
;    WIDGET_NONE,            // widget
;    &stringParamType,       // type
;    &rearModuleStringParam  // type-specific content
; };
; 
; //===========================================================================//
; // software revision
; StringParam softwareStringParam =
; {
;    "1.0",                // default value
;    20,                   // maximum length
;    getSoftwareRevString, // get function
;    NULL,                 // set function
;    NULL                  // constraint
; };
; 
; Param softwareParam =
; {
;    "Software Rev",      // name
;    OID_SOFTWARE_REV,    // oid
;    EETAG_NONE,          // tag - store in RAM only
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_NONE,         // widget
;    &stringParamType,    // type
;    &softwareStringParam // type-specific content
; };
; 
; //===========================================================================//
; // current consumption
; IntParam currentIntParam =
; {
;    0,                   // default value
;    getCardCurrent,      // get function
;    NULL,                // set function
;    NULL                 // constraint
; };
; 
; Param currentParam =
; {
;    "Current (mA)",      // name
;    OID_CURRENT,         // oid
;    EETAG_NONE,          // tag
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_NONE,         // widget
;    &intParamType,       // type
;    &currentIntParam     // type-specific content
; };
; 
; //===========================================================================//
; // supply voltage
; IntParam voltageIntParam =
; {
;    0,                   // default value
;    getSupplyVoltage,    // get function
;    NULL,                // set function
;    NULL                 // constraint
; };
; 
; Param voltageParam =
; {
;    "Voltage (mV)",      // name
;    OID_VOLTAGE,         // oid
;    EETAG_NONE,          // tag
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_NONE,         // widget
;    &intParamType,       // type
;    &voltageIntParam     // type-specific content
; };
; 
; //===========================================================================//
; // free RAM
; IntParam ramIntParam =
; {
;    0,                   // default value
;    getStackMargin,      // get function
;    NULL,                // set function
;    NULL                 // constraint
; };
; 
; Param ramParam =
; {
;    "RAM available",     // name
;    OID_STACK_MARGIN,    // oid
;    EETAG_NONE,          // tag
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_NONE,         // widget
;    &intParamType,       // type
;    &ramIntParam         // type-specific content
; };
; 
; //===========================================================================//
; // spare CPU capacity
; IntParam headroomIntParam =
; {
;    0,                   // default value
;    getHeadroom,         // get function
;    NULL,                // set function
;    NULL                 // constraint
; };
; 
; Param headroomParam =
; {
;    "CPU headroom",      // name
;    OID_HEADROOM,        // oid
;    EETAG_NONE,          // tag
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_NONE,         // widget
;    &intParamType,       // type
;    &headroomIntParam    // type-specific content
; };
; 
; //===========================================================================//
; // which EE bank did we read
; IntParam eebankIntParam =
; {
;    0,                   // default value
;    getEEbank,           // get function
;    NULL,                // set function
;    NULL                 // constraint
; };
; 
; Param eebankParam =
; {
;    "EE bank",           // name
;    OID_EEBANK,          // oid
;    EETAG_NONE,          // tag
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_NONE,         // widget
;    &intParamType,       // type
;    &eebankIntParam      // type-specific content
; };
; 
; //===========================================================================//
; // edit permission for configuration parameters
; const NamedChoice lockValues[] =
; {
;    {  EDIT_UNLOCKED,    "Unlocked" },
;    {  EDIT_LOCKED,      "Locked" }
; };
; 
; IntConstraint lockChoice = MAKE_INT_CHOICE(lockValues);
; 
; IntParam lockIntParam =
; {
;    EDIT_UNLOCKED,       // default value
;    getEditPermission,   // get function
;    setEditPermission,   // set function
;    &lockChoice          // constraint
; };
; 
; Param cardLockParam =
; {
;    "Edit permission",   // name
;    OID_EDIT_PERMISSION, // oid
;    OID_EDIT_PERMISSION, // tag
;    ACCESS_READWRITE,    // access
;    PRECISION_NONE,      // precision
;    WIDGET_NONE,         // widget
;    &intParamType,       // type
;    &lockIntParam        // type-specific content
; };
; 
; //===========================================================================//
; // error/debug verbosity setting
; const NamedChoice verbValues[] =
; {
;    {  LOG_DEBUG,   "Debug" },
;    {  LOG_INFO,    "Info" },
;    {  LOG_WARNING, "Warning" },
;    {  LOG_ERROR,   "Error" },};
; 
; IntConstraint verbChoice = MAKE_INT_CHOICE(verbValues);
; 
; IntParam verbIntParam =
; {
;    LOG_DEFAULT,         // default value
;    getLogVerbosity,     // get function
;    setLogVerbosity,     // set function
;    &verbChoice          // constraint
; };
; 
; Param verbosityParam =
; {
;    "Log Verbosity",     // name
;    OID_VERBOSITY,       // oid
;    TAG_VERBOSITY,       // tag
;    ACCESS_READWRITE,    // access
;    PRECISION_NONE,      // precision
;    WIDGET_NONE,         // widget
;    &intParamType,       // type
;    &verbIntParam        // type-specific content
; };
; 
; 
	.area  func_lit
PL_setLogVerbosity:	.word `_setLogVerbosity
PL_getLogVerbosity:	.word `_getLogVerbosity
PL_parAccessReadWrite:	.word `_parAccessReadWrite
PL_setEditPermission:	.word `_setEditPermission
PL_getEditPermission:	.word `_getEditPermission
PL_getEEbank:	.word `_getEEbank
PL_getHeadroom:	.word `_getHeadroom
PL_getStackMargin:	.word `_getStackMargin
PL_getSupplyVoltage:	.word `_getSupplyVoltage
PL_getCardCurrent:	.word `_getCardCurrent
PL_getSoftwareRevString:	.word `_getSoftwareRevString
PL_getRearModuleName:	.word `_getRearModuleName
PL_getOptionCardType:	.word `_getOptionCardType
PL_getBoardInfo:	.word `_getBoardInfo
PL_getSerialNumber:	.word `_getSerialNumber
PL_getSupplierName:	.word `_getSupplierName
PL_parAccessReadOnly:	.word `_parAccessReadOnly
PL_getProductName:	.word `_getProductName
