	.module testparams.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
	.area lit(rom, con, rel)
_productStringParam:
	.word L4
	.byte 20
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
	.dbsym s productStringParam _productStringParam kS[sStringParam]
_productViewParam::
	.word L4
	.word 1326
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 3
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
	.dbsym e productViewParam _productViewParam kS[sParam]
_supplierStringParam:
	.word L5
	.byte 32
	.word PL_getSupplierName
	.word 0
	.word 0
	.dbsym s supplierStringParam _supplierStringParam kS[sStringParam]
_supplierViewParam::
	.word L6
	.word 1327
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 3
	.word _stringParamType
	.word _supplierStringParam
	.dbsym e supplierViewParam _supplierViewParam kS[sParam]
_fracVals::
	.word 0x0,0x3f80
	.word 0x0,0x4120
	.word 0x0,0x3f00
	.dbsym e fracVals _fracVals A[12:3]kD
_fracRange::
	.word _floatRangeStepType
	.word 3
	.word _fracVals
	.dbstruct 0 9 sFloatConstraintType
	.dbfield 0 type c
	.dbfield 1 isValid pfc
	.dbfield 3 toString pfpc
	.dbfield 5 adjust pfD
	.dbfield 7 encode pfc
	.dbend
	.dbstruct 0 6 sFloatConstraint
	.dbfield 0 impl pkS[sFloatConstraintType]
	.dbfield 2 length I
	.dbfield 4 cdata pkV
	.dbend
	.dbsym e fracRange _fracRange kS[sFloatConstraint]
_extVals::
	.word 0x0,0x0
	.word 0x0,0x41a0
	.word 0x0,0x0
	.word 0x0,0x41a0
	.dbsym e extVals _extVals A[16:4]kD
_extRange::
	.word _floatRangeType
	.word 4
	.word _extVals
	.dbsym e extRange _extRange kS[sFloatConstraint]
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
	.dbfunc e setFracVal _setFracVal fV
;            val -> y+0
	.even
_setFracVal::
	xcall push_arg4
	.dbline -1
	.dbline 150
; // Filename: testparams.c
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
; // $Revision: 1.1 $ $Date: 2009/05/08 16:00:42 $                            
; //                                                                          
; // Description:
; //      Some parameters to test the database.
; 
; 
; #include <stdio.h>
; #include <string.h>
; 
; #include "common/checkarg.h"
; #include "common/clock.h"
; #include "common/product.h"
; #include "common/ogpdef.h"
; 
; #include "params/extintconst.h"
; #include "params/intconstobj.h"
; #include "params/filedownloadobj.h"
; #include "params/intarray.h"
; #include "params/int32array.h"
; #include "params/intparam.h"
; #include "params/int32param.h"
; #include "params/intrange.h"
; #include "params/intrangestep.h"
; #include "params/int32rangestep.h"
; #include "params/intchoice.h"
; #include "params/floatparam.h"
; #include "params/floatrange.h"
; #include "params/floatrangestep.h"
; #include "params/stringparam.h"
; #include "params/stringchoice.h"
; #include "params/stringarray.h"
; #include "params/paramdef.h"
; #include "params/alarmtable.h"
; 
; #include "framework/parman.h"
; #include "framework/parcomm.h"
; 
; #include "hwif.h"
; #include "lm86drv.h"
; #include "testparams.h"
; #include "vsync.h"
; #include "ztcoids.h"
; #include "ztcboard.h"
; #include "ztcmenus.h"
; #include "psb_test.h"
; #include "ztcparams.h"  // TODO - remove circular dependency
; 
; // define ee tags to be the same as oids
; #define TAG_FRAC      OID_FRAC
; #define TAG_CARDNAME  OID_CARDNAME
; 
; #define FAN_DOOR_CLOSED  1
; #define FAN_DOOR_OPEN    2
; 
; 
; //===========================================================================//
; // product name
; static StringParam productStringParam =
; {
;    "Product",            // default value
;    20,                   // maximum length
;    getProductName,       // get function
;    NULL,                 // set function
;    NULL                  // constraint
; };
; 
; Param productViewParam =
; {
;    "Product",           // name
;    OID_PRODUCT_VIEW,    // oid
;    EETAG_NONE,          // read only
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_TEXT_ENTRY,   // widget
;    &stringParamType,    // type
;    &productStringParam  // type-specific content
; };
; 
; //===========================================================================//
; // supplier name
; static StringParam supplierStringParam =
; {
;    "n/a",                // default value
;    32,                   // maximum length
;    getSupplierName,      // get function
;    NULL,                 // set function
;    NULL                  // constraint
; };
; 
; Param supplierViewParam =
; {
;    "Supplier",          // name
;    OID_SUPPLIER_VIEW,   // oid
;    EETAG_NONE,          // read only
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_TEXT_ENTRY,   // widget
;    &stringParamType,    // type
;    &supplierStringParam  // type-specific content
; };
; 
; //===========================================================================//
; // floating point slider
; // range constraint that limits to [0, 10] in steps of 0.2
; const float fracVals[] = { 1, 10, 0.5};//, 1, 10 };
; FloatConstraint fracRange = MAKE_FLOAT_RANGE_STEP(fracVals);
; const float extVals[] = { 0, 20, 0, 20 };
; FloatConstraint extRange = MAKE_FLOAT_RANGE(extVals);
; 
; // gang together OID_FRAC and OID_FLOAT_VSLIDER
; void setFracVal(float val)
; {
	.dbline 151
;    setFrac(val);
	ldd R16,y+0
	ldd R17,y+1
	ldd R18,y+2
	ldd R19,y+3
	xcall _setFrac
	.dbline 152
;    reportParamValue(OID_FLOAT_VSLIDER);
	ldi R16,1333
	ldi R17,5
	xcall _reportParamValue
	.dbline 153
;    reportParamValue(OID_FLOAT_PROGRESS);
	ldi R16,1352
	ldi R17,5
	xcall _reportParamValue
	.dbline -2
L7:
	.dbline 0 ; func end
	adiw R28,4
	ret
	.dbsym l val 0 D
	.dbend
	.dbfunc e setElevation _setElevation fV
;            val -> y+0
	.even
_setElevation::
	xcall push_arg4
	.dbline -1
	.dbline 156
; }
; void setElevation(float val)
; {
	.dbline 157
;    setFrac(val);
	ldd R16,y+0
	ldd R17,y+1
	ldd R18,y+2
	ldd R19,y+3
	xcall _setFrac
	.dbline 158
;    reportParamValue(OID_FRAC);
	ldi R16,1286
	ldi R17,5
	xcall _reportParamValue
	.dbline 159
;    reportParamValue(OID_FLOAT_PROGRESS);
	ldi R16,1352
	ldi R17,5
	xcall _reportParamValue
	.dbline -2
L8:
	.dbline 0 ; func end
	adiw R28,4
	ret
	.dbsym l val 0 D
	.dbend
	.area lit(rom, con, rel)
_fracFloatParam::
	.word 0x0,0x0
	.word PL_getFrac
	.word PL_setFracVal
	.word _fracRange
	.dbstruct 0 10 sFloatParam
	.dbfield 0 dval D
	.dbfield 4 get pfD
	.dbfield 6 set pfV
	.dbfield 8 constraint pkS[sFloatConstraint]
	.dbend
	.dbsym e fracFloatParam _fracFloatParam kS[sFloatParam]
_fracParam::
	.word L9
	.word 1286
	.word 1286
	.word PL_parAccessReadWrite
	.byte 3
	.byte 3
	.word _floatParamType
	.word _fracFloatParam
	.dbsym e fracParam _fracParam kS[sParam]
_resetValues:
	.word 77
	.word L10
	.dbstruct 0 4 .2
	.dbfield 0 value I
	.dbfield 2 name pkc
	.dbend
	.dbsym s resetValues _resetValues A[4:1]kS[.2]
_resetChoice:
	.word _intChoiceType
	.word 1
	.word _resetValues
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
	.dbsym s resetChoice _resetChoice kS[sIntConstraint]
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
	.dbfunc e resetFrac _resetFrac fV
;            val -> R20,R21
	.even
_resetFrac::
	st -y,R20
	st -y,R21
	movw R20,R16
	.dbline -1
	.dbline 196
; }
; 
; /**
;  *  Finally, we can define the parameters
;  *  Note that the get and set functions come from <hwif.h>
;  */
; FloatParam fracFloatParam =
; {
;    0,                   // default value
;    getFrac,             // get function
;    setFracVal,          // set function
;    &fracRange           // constraint
; };
; 
; Param fracParam =
; {
;    "frac",              // name
;    OID_FRAC,            // oid
;    TAG_FRAC,            // tag
;    ACCESS_READWRITE,    // access
;    PRECISION_3,         // precision - single digit
;    WIDGET_HSLIDER,      // widget
;    &floatParamType,     // type
;    &fracFloatParam      // type-specific content
; };
; 
; //===========================================================================//
; // button to reset frac
; #define RESET_CMD  77
; static const NamedChoice resetValues[] =
; {
;    {  RESET_CMD,  "Reset" },
; };
; 
; static IntConstraint resetChoice = MAKE_INT_CHOICE(resetValues);
; void resetFrac(int val)
; {
	.dbline 197
;    if (val == RESET_CMD)
	cpi R20,77
	ldi R30,0
	cpc R21,R30
	brne L12
X0:
	.dbline 198
;       defaultParamValue(OID_FRAC);
	ldi R16,1286
	ldi R17,5
	xcall _defaultParamValue
L12:
	.dbline -2
L11:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r val 20 I
	.dbend
	.area lit(rom, con, rel)
_resetFracIntParam:
	.word 77
	.word 0
	.word PL_resetFrac
	.word _resetChoice
	.dbstruct 0 8 sIntParam
	.dbfield 0 dval I
	.dbfield 2 get pfI
	.dbfield 4 set pfV
	.dbfield 6 constraint pkS[sIntConstraint]
	.dbend
	.dbsym s resetFracIntParam _resetFracIntParam kS[sIntParam]
_resetFracParam::
	.word L14
	.word 1325
	.word 0
	.word PL_parAccessReadWrite
	.byte 0
	.byte 2
	.word _intParamType
	.word _resetFracIntParam
	.dbsym e resetFracParam _resetFracParam kS[sParam]
_cardNames:
	.word L15
	.word L16
	.word L17
	.word L18
	.dbsym s cardNames _cardNames A[8:4]kpkc
_cardChoice:
	.word _stringChoiceType
	.word 4
	.word _cardNames
	.dbsym s cardChoice _cardChoice kS[sStringConstraint]
_cardNameStringParam::
	.word L15
	.byte 20
	.word PL_getCardName
	.word PL_setCardName
	.word _cardChoice
	.dbsym e cardNameStringParam _cardNameStringParam kS[sStringParam]
_cardNameParam::
	.word L19
	.word 1287
	.word 1287
	.word PL_parAccessReadWrite
	.byte 0
	.byte 11
	.word _stringParamType
	.word _cardNameStringParam
	.dbsym e cardNameParam _cardNameParam kS[sParam]
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
	.dbfunc e getPowerWatts _getPowerWatts fpc
;          power -> R20,R21
;         buffer -> R10,R11
	.even
_getPowerWatts::
	xcall push_xgset300C
	movw R10,R16
	sbiw R28,4
	.dbline -1
	.dbline 257
; }
; 
; static IntParam resetFracIntParam =
; {
;    RESET_CMD,           // default value
;    NULL,                // get function
;    resetFrac,           // set function
;    &resetChoice         // constraint
; };
; 
; Param resetFracParam =
; {
;    "Reset Frac",        // name
;    OID_FRAC_RESET,      // oid
;    EETAG_NONE,          // tag
;    ACCESS_READWRITE,    // access
;    PRECISION_NONE,      // precision
;    2,//WIDGET_BUTTON_NO_PROMPT,// widget
;    &intParamType,       // type
;    &resetFracIntParam   // type-specific content
; };
; 
; //===========================================================================//
; // user-defined card name
; static const char * const cardNames[] = 
; {
;    "Zeus Test Card",
;    "ZTC",
;    "Johnny",
;    "Matilda",
; };
; 
; static StringConstraint cardChoice = MAKE_STRING_CHOICE(cardNames);
; 
; StringParam cardNameStringParam =
; {
;    "Zeus Test Card",    // default value
;    20,                  // maximum length
;    getCardName,         // get function
;    setCardName,         // set function
;    &cardChoice          // constraint
; };
; 
; Param cardNameParam =
; {
;    "Card Name",         // name
;    OID_CARDNAME,        // oid
;    TAG_CARDNAME,        // tag
;    ACCESS_READWRITE,    // access
;    PRECISION_NONE,      // precision
;    WIDGET_COMBO_ENTRY,  // widget
;    &stringParamType,    // type
;    &cardNameStringParam // type-specific content
; };
; 
; //===========================================================================//
; // total power in watts
; char* getPowerWatts(char* buffer)
; {
	.dbline 258
;    int power = getPowerConsumption() + 50;  // round to nearest 10th
	xcall _getPowerConsumption
	movw R20,R16
	subi R20,206  ; offset = 50
	sbci R21,255
	.dbline 259
;    if (buffer)
	tst R10
	brne X1
	tst R11
	breq L21
X1:
	.dbline 260
;       csprintf(buffer, "%d.%d", power / 1000, (power % 1000) / 100);
	ldi R18,1000
	ldi R19,3
	movw R16,R20
	xcall mod16s
	ldi R18,100
	ldi R19,0
	xcall div16s
	std y+3,R17
	std y+2,R16
	ldi R18,1000
	ldi R19,3
	movw R16,R20
	xcall div16s
	std y+1,R17
	std y+0,R16
	ldi R18,<L23
	ldi R19,>L23
	movw R16,R10
	xcall _csprintf
L21:
	.dbline 261
;    return buffer;
	movw R16,R10
	.dbline -2
L20:
	.dbline 0 ; func end
	adiw R28,4
	xjmp pop_xgset300C
	.dbsym r power 20 I
	.dbsym r buffer 10 pc
	.dbend
	.area lit(rom, con, rel)
_powerStringParam::
	.word L24
	.byte 20
	.word PL_getPowerWatts
	.word 0
	.word 0
	.dbsym e powerStringParam _powerStringParam kS[sStringParam]
_powerWatts::
	.word L25
	.word 769
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 0
	.word _stringParamType
	.word _powerStringParam
	.dbsym e powerWatts _powerWatts kS[sParam]
_loadCurrentIntParam::
	.word 0
	.word PL_getLoadCurrent
	.word 0
	.word 0
	.dbsym e loadCurrentIntParam _loadCurrentIntParam kS[sIntParam]
_loadCurrent::
	.word L26
	.word 770
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 0
	.word _intParamType
	.word _loadCurrentIntParam
	.dbsym e loadCurrent _loadCurrent kS[sParam]
_logicCurrentIntParam::
	.word 0
	.word PL_getLogicCurrent
	.word 0
	.word 0
	.dbsym e logicCurrentIntParam _logicCurrentIntParam kS[sIntParam]
_logicCurrent::
	.word L27
	.word 771
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 0
	.word _intParamType
	.word _logicCurrentIntParam
	.dbsym e logicCurrent _logicCurrent kS[sParam]
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
	.dbfunc e getTemperature1 _getTemperature1 fI
	.even
_getTemperature1::
	.dbline -1
	.dbline 331
; }
; 
; StringParam powerStringParam =
; {
;    "0",                 // default value
;    20,                  // maximum length
;    getPowerWatts,       // get function
;    NULL,                // set function
;    NULL                 // constraint
; };
; 
; Param powerWatts =
; {
;    "Total Power (W)",   // name
;    OID_POWER_WATTS,     // oid
;    EETAG_NONE,          // tag
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_NONE,         // widget
;    &stringParamType,    // type
;    &powerStringParam    // type-specific content
; };
; 
; //===========================================================================//
; // load current
; IntParam loadCurrentIntParam =
; {
;    0,                   // default value
;    getLoadCurrent,      // get function
;    NULL,                // set function
;    NULL                 // constraint
; };
; 
; Param loadCurrent =
; {
;    "Load current (mA)", // name
;    OID_LOAD_CURRENT,    // oid
;    EETAG_NONE,          // tag
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_NONE,         // widget
;    &intParamType,       // type
;    &loadCurrentIntParam // type-specific content
; };
; 
; //===========================================================================//
; // logic current
; IntParam logicCurrentIntParam =
; {
;    0,                    // default value
;    getLogicCurrent,      // get function
;    NULL,                 // set function
;    NULL                  // constraint
; };
; 
; Param logicCurrent =
; {
;    "Logic current (mA)", // name
;    OID_LOGIC_CURRENT,    // oid
;    EETAG_NONE,           // tag
;    ACCESS_READONLY,      // access
;    PRECISION_NONE,       // precision
;    WIDGET_NONE,          // widget
;    &intParamType,        // type
;    &logicCurrentIntParam // type-specific content
; };
; 
; //===========================================================================//
; // temperature sensor 1
; int getTemperature1(void) { return lm86ReadTemp(0); }
	.dbline 331
	clr R16
	xcall _lm86ReadTemp
	clr R17
	.dbline -2
L28:
	.dbline 0 ; func end
	ret
	.dbend
	.area lit(rom, con, rel)
_tempSensor1IntParam::
	.word 0
	.word PL_getTemperature1
	.word 0
	.word 0
	.dbsym e tempSensor1IntParam _tempSensor1IntParam kS[sIntParam]
_tempSensor1::
	.word L29
	.word 772
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 0
	.word _intParamType
	.word _tempSensor1IntParam
	.dbsym e tempSensor1 _tempSensor1 kS[sParam]
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
	.dbfunc e getTemperature2 _getTemperature2 fI
	.even
_getTemperature2::
	.dbline -1
	.dbline 354
; IntParam tempSensor1IntParam =
; {
;    0,                   // default value
;    getTemperature1,     // get function
;    NULL,                // set function
;    NULL                 // constraint
; };
; 
; Param tempSensor1 =
; {
;    "Temp_1 (C)",        // name
;    OID_TEMP_1,          // oid
;    EETAG_NONE,          // tag
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_NONE,         // widget
;    &intParamType,       // type
;    &tempSensor1IntParam // type-specific content
; };
; 
; //===========================================================================//
; // temperature sensor 2
; int getTemperature2(void) { return lm86ReadTemp(1); }
	.dbline 354
	ldi R16,1
	xcall _lm86ReadTemp
	clr R17
	.dbline -2
L30:
	.dbline 0 ; func end
	ret
	.dbend
	.area lit(rom, con, rel)
_tempSensor2IntParam::
	.word 0
	.word PL_getTemperature2
	.word 0
	.word 0
	.dbsym e tempSensor2IntParam _tempSensor2IntParam kS[sIntParam]
_tempSensor2::
	.word L31
	.word 773
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 0
	.word _intParamType
	.word _tempSensor2IntParam
	.dbsym e tempSensor2 _tempSensor2 kS[sParam]
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
	.dbfunc e getTemperature3 _getTemperature3 fI
	.even
_getTemperature3::
	.dbline -1
	.dbline 377
; IntParam tempSensor2IntParam =
; {
;    0,                   // default value
;    getTemperature2,     // get function
;    NULL,                // set function
;    NULL                 // constraint
; };
; 
; Param tempSensor2 =
; {
;    "Temp_2 (C)",        // name
;    OID_TEMP_2,          // oid
;    EETAG_NONE,          // tag
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_NONE,         // widget
;    &intParamType,       // type
;    &tempSensor2IntParam // type-specific content
; };
; 
; //===========================================================================//
; // temperature sensor 3
; int getTemperature3(void) { return lm86ReadTemp(2); }
	.dbline 377
	ldi R16,2
	xcall _lm86ReadTemp
	clr R17
	.dbline -2
L32:
	.dbline 0 ; func end
	ret
	.dbend
	.area lit(rom, con, rel)
_tempSensor3IntParam::
	.word 0
	.word PL_getTemperature3
	.word 0
	.word 0
	.dbsym e tempSensor3IntParam _tempSensor3IntParam kS[sIntParam]
_tempSensor3::
	.word L33
	.word 774
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 0
	.word _intParamType
	.word _tempSensor3IntParam
	.dbsym e tempSensor3 _tempSensor3 kS[sParam]
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
	.dbfunc e getTemperature4 _getTemperature4 fI
	.even
_getTemperature4::
	.dbline -1
	.dbline 400
; IntParam tempSensor3IntParam =
; {
;    0,                   // default value
;    getTemperature3,     // get function
;    NULL,                // set function
;    NULL                 // constraint
; };
; 
; Param tempSensor3 =
; {
;    "Temp_3 (C)",        // name
;    OID_TEMP_3,          // oid
;    EETAG_NONE,          // tag
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_NONE,         // widget
;    &intParamType,       // type
;    &tempSensor3IntParam // type-specific content
; };
; 
; //===========================================================================//
; // temperature sensor 4
; int getTemperature4(void) { return lm86ReadTemp(3); }
	.dbline 400
	ldi R16,3
	xcall _lm86ReadTemp
	clr R17
	.dbline -2
L34:
	.dbline 0 ; func end
	ret
	.dbend
	.area lit(rom, con, rel)
_tempSensor4IntParam::
	.word 0
	.word PL_getTemperature4
	.word 0
	.word 0
	.dbsym e tempSensor4IntParam _tempSensor4IntParam kS[sIntParam]
_tempSensor4::
	.word L35
	.word 775
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 0
	.word _intParamType
	.word _tempSensor4IntParam
	.dbsym e tempSensor4 _tempSensor4 kS[sParam]
_refValues::
	.word 0
	.word L36
	.word 1
	.word L37
	.word 2
	.word L38
	.dbsym e refValues _refValues A[12:3]kS[.2]
_refChoice::
	.word _intChoiceType
	.word 3
	.word _refValues
	.dbsym e refChoice _refChoice kS[sIntConstraint]
_refStatus1IntParam::
	.word 0
	.word PL_getRef1Type
	.word 0
	.word _refChoice
	.dbsym e refStatus1IntParam _refStatus1IntParam kS[sIntParam]
_refStatus1::
	.word L39
	.word 776
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 0
	.word _intParamType
	.word _refStatus1IntParam
	.dbsym e refStatus1 _refStatus1 kS[sParam]
_refStatus2IntParam::
	.word 0
	.word PL_getRef2Type
	.word 0
	.word _refChoice
	.dbsym e refStatus2IntParam _refStatus2IntParam kS[sIntParam]
_refStatus2::
	.word L40
	.word 777
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 0
	.word _intParamType
	.word _refStatus2IntParam
	.dbsym e refStatus2 _refStatus2 kS[sParam]
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
_bootCount:
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
	.dbsym s bootCount _bootCount i
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
	.dbfunc s getBootCount _getBootCount fI
	.even
_getBootCount:
	.dbline -1
	.dbline 479
; IntParam tempSensor4IntParam =
; {
;    0,                   // default value
;    getTemperature4,     // get function
;    NULL,                // set function
;    NULL                 // constraint
; };
; 
; Param tempSensor4 =
; {
;    "Temp_4 (C)",        // name
;    OID_TEMP_4,          // oid
;    EETAG_NONE,          // tag
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_NONE,         // widget
;    &intParamType,       // type
;    &tempSensor4IntParam // type-specific content
; };
; 
; //===========================================================================//
; // reference status 1
; const NamedChoice refValues[] =
; {
;    {  REF_TYPE_NONE,    "None" },
;    {  REF_TYPE_NTSC,    "NTSC" },
;    {  REF_TYPE_PAL,     "PAL" }
; };
; 
; IntConstraint refChoice = MAKE_INT_CHOICE(refValues);
; 
; IntParam refStatus1IntParam =
; {
;    0,                   // default value
;    getRef1Type,         // get function
;    NULL,                // set function
;    &refChoice            // constraint
; };
; 
; Param refStatus1 =
; {
;    "Reference_1",       // name
;    OID_REF1_STATUS,     // oid
;    EETAG_NONE,          // tag
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_NONE,         // widget
;    &intParamType,       // type
;    &refStatus1IntParam  // type-specific content
; };
; 
; //===========================================================================//
; // reference status 2
; IntParam refStatus2IntParam =
; {
;    0,                   // default value
;    getRef2Type,         // get function
;    NULL,                // set function
;    &refChoice            // constraint
; };
; 
; Param refStatus2 =
; {
;    "Reference_2",       // name
;    OID_REF2_STATUS,     // oid
;    EETAG_NONE,          // tag
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_NONE,         // widget
;    &intParamType,       // type
;    &refStatus2IntParam  // type-specific content
; };
; 
; //===========================================================================//
; // boot count parameter
; 
; static uint16 bootCount = 0;
; static int getBootCount(void) 
; {
	.dbline 480
;    return bootCount;
	lds R16,_bootCount
	lds R17,_bootCount+1
	.dbline -2
L41:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc s setBootCount _setBootCount fV
;          count -> R16,R17
	.even
_setBootCount:
	.dbline -1
	.dbline 484
; }
; 
; static void setBootCount(int count)
; {
	.dbline 485
;    bootCount = count;
	sts _bootCount+1,R17
	sts _bootCount,R16
	.dbline -2
L42:
	.dbline 0 ; func end
	ret
	.dbsym r count 16 I
	.dbend
	.dbfunc e incrementBootCount _incrementBootCount fV
	.even
_incrementBootCount::
	.dbline -1
	.dbline 489
; }
; 
; void incrementBootCount(void)
; {
	.dbline 490
;    bootCount++;
	lds R24,_bootCount
	lds R25,_bootCount+1
	adiw R24,1
	sts _bootCount+1,R25
	sts _bootCount,R24
	.dbline 491
;    reportParamValue(OID_BOOTCOUNT);
	ldi R16,524
	ldi R17,2
	xcall _reportParamValue
	.dbline -2
L43:
	.dbline 0 ; func end
	ret
	.dbend
	.area lit(rom, con, rel)
_bootCountIntParam::
	.word 0
	.word PL_getBootCount
	.word PL_setBootCount
	.word 0
	.dbsym e bootCountIntParam _bootCountIntParam kS[sIntParam]
_bootCountParam::
	.word L44
	.word 524
	.word 524
	.word PL_parAccessReadOnly
	.byte 0
	.byte 6
	.word _intParamType
	.word _bootCountIntParam
	.dbsym e bootCountParam _bootCountParam kS[sParam]
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
_outputChan:
	.blkb 2
	.area idata
	.word 1
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
	.dbsym s outputChan _outputChan I
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
	.dbfunc s getOutputChan _getOutputChan fI
	.even
_getOutputChan:
	.dbline -1
	.dbline 519
; }
; 
; IntParam bootCountIntParam =
; {
;    0,                   // default value
;    getBootCount,        // get function
;    setBootCount,        // set function
;    NULL                 // constraint
; };
; 
; Param bootCountParam =
; {
;    "Boot Count",        // name
;    OID_BOOTCOUNT,       // oid
;    OID_BOOTCOUNT,       // tag
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_TEXTBOX,      // widget
;    &intParamType,       // type
;    &bootCountIntParam   // type-specific content
; };
; 
; //===========================================================================//
; // extended choice selector
; 
; static int outputChan = 1;
; static int getOutputChan(void)
; {
	.dbline 520
;    return outputChan;
	lds R16,_outputChan
	lds R17,_outputChan+1
	.dbline -2
L45:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc s setOutputChan _setOutputChan fV
;           chan -> R16,R17
	.even
_setOutputChan:
	.dbline -1
	.dbline 523
; }
; static void setOutputChan(int chan) 
; {
	.dbline 524
;    outputChan = chan;
	sts _outputChan+1,R17
	sts _outputChan,R16
	.dbline -2
L46:
	.dbline 0 ; func end
	ret
	.dbsym r chan 16 I
	.dbend
	.area lit(rom, con, rel)
_outputValues:
	.word 1
	.word L47
	.word 2
	.word L48
	.word 3
	.word L49
	.word 4
	.word L50
	.word 5
	.word L51
	.word 6
	.word L52
	.word 7
	.word L53
	.word 8
	.word L54
	.word 9
	.word L55
	.word 10
	.word L56
	.word 11
	.word L57
	.word 12
	.word L58
	.word 13
	.word L59
	.word 14
	.word L60
	.word 15
	.word L61
	.word 16
	.word L62
	.word 17
	.word L63
	.word 18
	.word L64
	.word 19
	.word L65
	.word 20
	.word L66
	.word 21
	.word L67
	.word 22
	.word L68
	.word 23
	.word L69
	.word 24
	.word L70
	.word 25
	.word L71
	.word 26
	.word L72
	.word 27
	.word L73
	.word 28
	.word L74
	.word 29
	.word L75
	.word 30
	.word L76
	.word 31
	.word L77
	.word 32
	.word L78
	.word 33
	.word L79
	.word 34
	.word L80
	.word 35
	.word L81
	.word 36
	.word L82
	.word 37
	.word L83
	.word 38
	.word L84
	.word 39
	.word L85
	.word 40
	.word L86
	.dbsym s outputValues _outputValues A[160:40]kS[.2]
_outputChoice:
	.word _intChoiceType
	.word 40
	.word _outputValues
	.dbsym s outputChoice _outputChoice kS[sIntConstraint]
_extOutputChoice:
	.word _extIntConstraintType
	.word 1303
	.word _outputChoice
	.dbsym s extOutputChoice _extOutputChoice kS[sIntConstraint]
_outputChoiceObj::
	.word 1303
	.word _intConstraintObjectType
	.word 0
	.word _outputChoice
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
	.dbsym e outputChoiceObj _outputChoiceObj kS[sExternalObj]
_contentValues:
	.word 1
	.word L87
	.word 2
	.word L88
	.word 3
	.word L89
	.word 4
	.word L90
	.word 5
	.word L91
	.word 6
	.word L92
	.word 7
	.word L93
	.word 8
	.word L94
	.word 9
	.word L95
	.word 10
	.word L96
	.word 11
	.word L97
	.word 12
	.word L98
	.word 13
	.word L99
	.word 14
	.word L100
	.word 15
	.word L101
	.word 16
	.word L102
	.word 17
	.word L103
	.word 18
	.word L104
	.word 19
	.word L105
	.word 20
	.word L106
	.word 21
	.word L107
	.word 22
	.word L89
	.word 23
	.word L108
	.word 24
	.word L109
	.word 25
	.word L110
	.word 26
	.word L111
	.word 27
	.word L112
	.word 28
	.word L113
	.word 29
	.word L114
	.word 30
	.word L115
	.word 31
	.word L116
	.word 32
	.word L117
	.word 33
	.word L118
	.word 34
	.word L119
	.word 35
	.word L120
	.word 36
	.word L121
	.word 37
	.word L122
	.word 38
	.word L123
	.word 39
	.word L124
	.word 40
	.word L125
	.dbsym s contentValues _contentValues A[160:40]kS[.2]
_contentChoice:
	.word _intChoiceType
	.word 40
	.word _contentValues
	.dbsym s contentChoice _contentChoice kS[sIntConstraint]
_extContentChoice:
	.word _extIntConstraintType
	.word 1304
	.word _contentChoice
	.dbsym s extContentChoice _extContentChoice kS[sIntConstraint]
_contentChoiceObj::
	.word 1304
	.word _intConstraintObjectType
	.word 0
	.word _contentChoice
	.dbsym e contentChoiceObj _contentChoiceObj kS[sExternalObj]
_outputChanIntParam:
	.word 1
	.word PL_getOutputChan
	.word PL_setOutputChan
	.word _extContentChoice
	.dbsym s outputChanIntParam _outputChanIntParam kS[sIntParam]
_outputChanParam::
	.word L126
	.word 1303
	.word 1303
	.word PL_parAccessReadWrite
	.byte 0
	.byte 7
	.word _intParamType
	.word _outputChanIntParam
	.dbsym e outputChanParam _outputChanParam kS[sParam]
_outputChanIntParamExt:
	.word 1
	.word PL_getOutputChan
	.word PL_setOutputChan
	.word _extOutputChoice
	.dbsym s outputChanIntParamExt _outputChanIntParamExt kS[sIntParam]
_outputChanParamExt::
	.word L126
	.word 1303
	.word 1303
	.word PL_parAccessReadWrite
	.byte 0
	.byte 7
	.word _intParamType
	.word _outputChanIntParamExt
	.dbsym e outputChanParamExt _outputChanParamExt kS[sParam]
_horzTabStringParam:
	.word L127
	.byte 12
	.word 0
	.word 0
	.word 0
	.dbsym s horzTabStringParam _horzTabStringParam kS[sStringParam]
_horzTabParam::
	.word L128
	.word 1289
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 8
	.word _stringParamType
	.word _horzTabStringParam
	.dbsym e horzTabParam _horzTabParam kS[sParam]
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
	.dbfunc s getVertTabName _getVertTabName fpc
;         buffer -> R10,R11
	.even
_getVertTabName:
	st -y,R10
	st -y,R11
	movw R10,R16
	.dbline -1
	.dbline 694
; }
; 
; static const NamedChoice outputValues[] =
; {
;    {   1, "Channel  1" },
;    {   2, "Channel  2" },
;    {   3, "Channel  3" },
;    {   4, "Channel  4" },
;    {   5, "Channel  5" },
;    {   6, "Channel  6" },
;    {   7, "Channel  7" },
;    {   8, "Channel  8" },
;    {   9, "Channel  9" },
;    {  10, "Channel 10" },
;    {  11, "Channel 11" },
;    {  12, "Channel 12" },
;    {  13, "Channel 13" },
;    {  14, "Channel 14" },
;    {  15, "Channel 15" },
;    {  16, "Channel 16" },
;    {  17, "Channel 17" },
;    {  18, "Channel 18" },
;    {  19, "Channel 19" },
;    {  20, "Channel 20" },
;    {  21, "Channel 21" },
;    {  22, "Channel 22" },
;    {  23, "Channel 23" },
;    {  24, "Channel 24" },
;    {  25, "Channel 25" },
;    {  26, "Channel 26" },
;    {  27, "Channel 27" },
;    {  28, "Channel 28" },
;    {  29, "Channel 29" },
;    {  30, "Channel 30" },
;    {  31, "Channel 31" },
;    {  32, "Channel 32" },
;    {  33, "Channel 33" },
;    {  34, "Channel 34" },
;    {  35, "Channel 35" },
;    {  36, "Channel 36" },
;    {  37, "Channel 37" },
;    {  38, "Channel 38" },
;    {  39, "Channel 39" },
;    {  40, "Channel 40" },
; };
; 
; static IntConstraint outputChoice = MAKE_INT_CHOICE(outputValues);
; static IntConstraint extOutputChoice = 
;    MAKE_EXT_INT_CONSTRAINT(OID_OUT_SELECT, outputChoice);
; ExternalObj outputChoiceObj = 
;    MAKE_INT_CONSTRAINT_OBJECT(OID_OUT_SELECT, outputChoice); 
; 
; static const NamedChoice contentValues[] =
; {
;    {   1, "News" },
;    {   2, "Headlines" },
;    {   3, "Commentary" },
;    {   4, "Sports" },
;    {   5, "Weather" },
;    {   6, "Euro News (BBC)" },
;    {   7, "US News (NBC)" },
;    {   8, "News - en Francais" },
;    {   9, "Talk Talk" },
;    {  10, "Discovery" },
;    {  11, "Nature" },
;    {  12, "Science 1" },
;    {  13, "Science 2" },
;    {  14, "History" },
;    {  15, "Hi tech" },
;    {  16, "Hockey" },
;    {  17, "Wrestling" },
;    {  18, "Simpsons" },
;    {  19, "Adventure" },
;    {  20, "Space Channel" },
;    {  21, "Futurama" },
;    {  22, "Commentary" },
;    {  23, "Movies" },
;    {  24, "Classics" },
;    {  25, "Adult" },
;    {  26, "Fantasy" },
;    {  27, "Cartoons" },
;    {  28, "Music - Rap" },
;    {  29, "Music - Rock" },
;    {  30, "Community" },
;    {  31, "Food" },
;    {  32, "Automotive" },
;    {  33, "Home Repairs" },
;    {  34, "Knitting" },
;    {  35, "Cooking" },
;    {  36, "Gardening" },
;    {  37, "Parliament" },
;    {  38, "City Hall" },
;    {  39, "Trivia" },
;    {  40, "Geraldo" },
; };
; 
; static IntConstraint contentChoice = MAKE_INT_CHOICE(contentValues);
; static IntConstraint extContentChoice = 
;    MAKE_EXT_INT_CONSTRAINT(OID_OUT_SELECT + 1, contentChoice);
; ExternalObj contentChoiceObj = 
;    MAKE_INT_CONSTRAINT_OBJECT(OID_OUT_SELECT + 1, contentChoice); 
; 
; static IntParam outputChanIntParam =
; {
;    1,                   // default value
;    getOutputChan,       // get function
;    setOutputChan,       // set function
;    &extContentChoice    // constraint
; };
; 
; Param outputChanParam =
; {
;    "Selected Output",   // name
;    OID_OUT_SELECT,      // oid
;    OID_OUT_SELECT,      // tag
;    ACCESS_READWRITE,    // access
;    PRECISION_NONE,      // precision
;    WIDGET_COMBO_BOX,    // widget
;    &intParamType,       // type
;    &outputChanIntParam  // type-specific content
; };
; 
; // alternate version with content names
; static IntParam outputChanIntParamExt =
; {
;    1,                   // default value
;    getOutputChan,       // get function
;    setOutputChan,       // set function
;    &extOutputChoice     // constraint
; };
; 
; Param outputChanParamExt =
; {
;    "Selected Output",   // name
;    OID_OUT_SELECT,      // oid
;    OID_OUT_SELECT,      // tag
;    ACCESS_READWRITE,    // access
;    PRECISION_NONE,      // precision
;    WIDGET_COMBO_BOX,    // widget
;    &intParamType,       // type
;    &outputChanIntParamExt  // type-specific content
; };
; 
; //===========================================================================//
; // horizontal tab header
; static StringParam horzTabStringParam =
; {
;    "Horizontal",        // default value
;    12,                  // maximum length
;    NULL,                // get function
;    NULL,                // set function
;    NULL                 // constraint
; };
; 
; Param horzTabParam =
; {
;    "H-Tab",             // name
;    OID_TAB_HORZ,        // oid
;    EETAG_NONE,          // tag
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_PAGE_TAB,     // widget
;    &stringParamType,    // type
;    &horzTabStringParam  // type-specific content
; };
; 
; static char vertTabName[13];
; 
; static char* getVertTabName (char* buffer)
; {
	.dbline 695
;     if (vertTabName[0] == '\0')
	lds R2,_vertTabName
	tst R2
	brne L130
X2:
	.dbline 696
; 	{
	.dbline 697
; 	   cstrcpy (buffer, "Vertical");
	ldi R18,<L132
	ldi R19,>L132
	movw R16,R10
	xcall _cstrcpy
	.dbline 698
; 	}
	xjmp L131
L130:
	.dbline 700
; 	else
; 	{
	.dbline 701
; 	   strcpy (buffer, vertTabName);	  
	ldi R18,<_vertTabName
	ldi R19,>_vertTabName
	movw R16,R10
	xcall _strcpy
	.dbline 702
; 	}
L131:
	.dbline 703
; 	return buffer;
	movw R16,R10
	.dbline -2
L129:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r buffer 10 pc
	.dbend
	.dbfunc s setVertTabName _setVertTabName fV
;         buffer -> R10,R11
	.even
_setVertTabName:
	st -y,R10
	st -y,R11
	movw R10,R16
	sbiw R28,2
	.dbline -1
	.dbline 707
; }
; 
; static void setVertTabName (char* buffer)
; {
	.dbline 708
;    strncpy (vertTabName, buffer, 13);
	ldi R24,13
	ldi R25,0
	std y+1,R25
	std y+0,R24
	movw R18,R10
	ldi R16,<_vertTabName
	ldi R17,>_vertTabName
	xcall _strncpy
	.dbline 709
;    reportParamValue (OID_TAB_VERT);
	ldi R16,1290
	ldi R17,5
	xcall _reportParamValue
	.dbline -2
L133:
	.dbline 0 ; func end
	adiw R28,2
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r buffer 10 pc
	.dbend
	.area lit(rom, con, rel)
_vertTabStringParam:
	.word L132
	.byte 12
	.word PL_getVertTabName
	.word PL_setVertTabName
	.word 0
	.dbsym s vertTabStringParam _vertTabStringParam kS[sStringParam]
_vertTabParam::
	.word L134
	.word 1290
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 8
	.word _stringParamType
	.word _vertTabStringParam
	.dbsym e vertTabParam _vertTabParam kS[sParam]
_vertTabUpdateParam::
	.word L135
	.word 1362
	.word 0
	.word PL_parAccessReadWrite
	.byte 0
	.byte 0
	.word _stringParamType
	.word _vertTabStringParam
	.dbsym e vertTabUpdateParam _vertTabUpdateParam kS[sParam]
_radioTabStringParam:
	.word L136
	.byte 12
	.word 0
	.word 0
	.word 0
	.dbsym s radioTabStringParam _radioTabStringParam kS[sStringParam]
_radioTabParam::
	.word L137
	.word 1319
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 8
	.word _stringParamType
	.word _radioTabStringParam
	.dbsym e radioTabParam _radioTabParam kS[sParam]
_sep1StringParam:
	.word L138
	.byte 12
	.word 0
	.word 0
	.word 0
	.dbsym s sep1StringParam _sep1StringParam kS[sStringParam]
_separatorParam1::
	.word L139
	.word 1291
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 5
	.word _stringParamType
	.word _sep1StringParam
	.dbsym e separatorParam1 _separatorParam1 kS[sParam]
_sep2StringParam:
	.word L140
	.byte 12
	.word 0
	.word 0
	.word 0
	.dbsym s sep2StringParam _sep2StringParam kS[sStringParam]
_separatorParam2::
	.word L141
	.word 1292
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 6
	.word _stringParamType
	.word _sep2StringParam
	.dbsym e separatorParam2 _separatorParam2 kS[sParam]
_sep3StringParam:
	.word L142
	.byte 12
	.word 0
	.word 0
	.word 0
	.dbsym s sep3StringParam _sep3StringParam kS[sStringParam]
_separatorParam3::
	.word L143
	.word 1293
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 7
	.word _stringParamType
	.word _sep3StringParam
	.dbsym e separatorParam3 _separatorParam3 kS[sParam]
_sep4StringParam:
	.word L144
	.byte 20
	.word 0
	.word 0
	.word 0
	.dbsym s sep4StringParam _sep4StringParam kS[sStringParam]
_separatorParam4::
	.word L145
	.word 1294
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 10
	.word _stringParamType
	.word _sep4StringParam
	.dbsym e separatorParam4 _separatorParam4 kS[sParam]
_sep5StringParam:
	.word L146
	.byte 20
	.word 0
	.word 0
	.word 0
	.dbsym s sep5StringParam _sep5StringParam kS[sStringParam]
_separatorParam5::
	.word L147
	.word 1295
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 10
	.word _stringParamType
	.word _sep5StringParam
	.dbsym e separatorParam5 _separatorParam5 kS[sParam]
_sep6StringParam:
	.word L148
	.byte 20
	.word 0
	.word 0
	.word 0
	.dbsym s sep6StringParam _sep6StringParam kS[sStringParam]
_separatorParam6::
	.word L149
	.word 1324
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 10
	.word _stringParamType
	.word _sep6StringParam
	.dbsym e separatorParam6 _separatorParam6 kS[sParam]
_simpsonValues:
	.word 1
	.word L150
	.word 2
	.word L151
	.word 3
	.word L152
	.word 4
	.word L153
	.dbsym s simpsonValues _simpsonValues A[16:4]kS[.2]
_simpsonChoice:
	.word _intChoiceType
	.word 4
	.word _simpsonValues
	.dbsym s simpsonChoice _simpsonChoice kS[sIntConstraint]
_simpsonValuesExt:
	.word 5
	.word L154
	.word 6
	.word L155
	.word 7
	.word L156
	.dbsym s simpsonValuesExt _simpsonValuesExt A[12:3]kS[.2]
_simpsonChoiceExt:
	.word _intChoiceType
	.word 3
	.word _simpsonValuesExt
	.dbsym s simpsonChoiceExt _simpsonChoiceExt kS[sIntConstraint]
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
_simpson:
	.blkb 2
	.area idata
	.word 1
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
	.dbsym s simpson _simpson I
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
	.dbfunc s getSimpson _getSimpson fI
	.even
_getSimpson:
	.dbline -1
	.dbline 925
; }
; 
; //===========================================================================//
; // vertical tab header
; static StringParam vertTabStringParam =
; {
;    "Vertical",          // default value
;    12,                  // maximum length
;    getVertTabName,      // get function
;    setVertTabName,      // set function
;    NULL                 // constraint
; };
; 
; Param vertTabParam =
; {
;    "V-Tab",             // name
;    OID_TAB_VERT,        // oid
;    EETAG_NONE,          // tag
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_PAGE_TAB,     // widget
;    &stringParamType,    // type
;    &vertTabStringParam  // type-specific content
; };
; 
; Param vertTabUpdateParam =
; {
;    "V-Tab Update",      // name
;    OID_TAB_VERT_UDDATE, // oid
;    EETAG_NONE,          // tag
;    ACCESS_READWRITE,    // access
;    PRECISION_NONE,      // precision
;    WIDGET_DEFAULT,      // widget
;    &stringParamType,    // type
;    &vertTabStringParam  // type-specific content
; };
; 
; //===========================================================================//
; // vertical tab header
; static StringParam radioTabStringParam =
; {
;    "Matrix",            // default value
;    12,                  // maximum length
;    NULL,                // get function
;    NULL,                // set function
;    NULL                 // constraint
; };
; 
; Param radioTabParam =
; {
;    "M-Tab",             // name
;    OID_TAB_RADIO,       // oid
;    EETAG_NONE,          // tag
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_PAGE_TAB,     // widget
;    &stringParamType,    // type
;    &radioTabStringParam // type-specific content
; };
; 
; //===========================================================================//
; // separator params
; static StringParam sep1StringParam =
; {
;    "Card Info",         // default value
;    12,                  // maximum length
;    NULL,                // get function
;    NULL,                // set function
;    NULL                 // constraint
; };
; 
; Param separatorParam1 =
; {
;    "Sep-1",             // name
;    OID_SEPARATOR1,      // oid
;    EETAG_NONE,          // tag
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_TITLE_LINE,   // widget
;    &stringParamType,    // type
;    &sep1StringParam     // type-specific content
; };
; 
; static StringParam sep2StringParam =
; {
;    "Line Only",         // default value
;    12,                  // maximum length
;    NULL,                // get function
;    NULL,                // set function
;    NULL                 // constraint
; };
; 
; Param separatorParam2 =
; {
;    "Sep-2",             // name
;    OID_SEPARATOR_LINE,  // oid
;    EETAG_NONE,          // tag
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_LINE_ONLY,    // widget
;    &stringParamType,    // type
;    &sep2StringParam     // type-specific content
; };
; 
; static StringParam sep3StringParam =
; {
;    "Other Stuff",       // default value
;    12,                  // maximum length
;    NULL,                // get function
;    NULL,                // set function
;    NULL                 // constraint
; };
; 
; Param separatorParam3 =
; {
;    "Sep-3",             // name
;    OID_SEPARATOR3,      // oid
;    EETAG_NONE,          // tag
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_TITLE_ONLY,   // widget
;    &stringParamType,    // type
;    &sep3StringParam     // type-specific content
; };
; 
; static StringParam sep4StringParam =
; {
;    "Choice Selectors",  // default value
;    20,                  // maximum length
;    NULL,                // get function
;    NULL,                // set function
;    NULL                 // constraint
; };
; 
; Param separatorParam4 =
; {
;    "Sep-4",             // name
;    OID_SEPARATOR4,      // oid
;    EETAG_NONE,          // tag
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_TITLE_HEADER, // widget
;    &stringParamType,    // type
;    &sep4StringParam     // type-specific content
; };
; 
; static StringParam sep5StringParam =
; {
;    "Binary Selectors",  // default value
;    20,                  // maximum length
;    NULL,                // get function
;    NULL,                // set function
;    NULL                 // constraint
; };
; 
; Param separatorParam5 =
; {
;    "Sep-5",             // name
;    OID_SEPARATOR5,      // oid
;    EETAG_NONE,          // tag
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_TITLE_HEADER, // widget
;    &stringParamType,    // type
;    &sep5StringParam     // type-specific content
; };
; 
; static StringParam sep6StringParam =
; {
;    "String Fields",     // default value
;    20,                  // maximum length
;    NULL,                // get function
;    NULL,                // set function
;    NULL                 // constraint
; };
; 
; Param separatorParam6 =
; {
;    "Sep-6",             // name
;    OID_SEPARATOR6,      // oid
;    EETAG_NONE,          // tag
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_TITLE_HEADER, // widget
;    &stringParamType,    // type
;    &sep6StringParam     // type-specific content
; };
; 
; //===========================================================================//
; // choice selectors
; static const NamedChoice simpsonValues[] =
; {
;    {   1, "Bart" },
;    {   2, "Lisa" },
;    {   3, "Homer" },
;    {   4, "Marge" },
; };
; 
; static IntConstraint simpsonChoice = MAKE_INT_CHOICE(simpsonValues);
; 
; static const NamedChoice simpsonValuesExt[] =
; {
; //   {   1, "Bart" },
; //   {   2, "Lisa" },
; //   {   3, "Homer" },
; //   {   4, "Marge" },
;    {   5, "Maggie" },
;    {   6, "Abe" },
;    {   7, "Moe" },
; };
; 
; static IntConstraint simpsonChoiceExt = MAKE_INT_CHOICE(simpsonValuesExt);
; 
; // simpsons character choice selection
; static int simpson = 1;
; static int getSimpson(void)     {  return simpson; }
	.dbline 925
	lds R16,_simpson
	lds R17,_simpson+1
	.dbline -2
L157:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc s setSimpson _setSimpson fV
;            val -> R16,R17
	.even
_setSimpson:
	.dbline -1
	.dbline 926
; static void setSimpson(int val) {  simpson = val;  }
	.dbline 926
	sts _simpson+1,R17
	sts _simpson,R16
	.dbline -2
L158:
	.dbline 0 ; func end
	ret
	.dbsym r val 16 I
	.dbend
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
_hRadio:
	.blkb 2
	.area idata
	.word 1
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
	.dbsym s hRadio _hRadio I
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
	.dbfunc s getHRadio _getHRadio fI
	.even
_getHRadio:
	.dbline -1
	.dbline 930
; 
; // simpsons character radio selection
; static int hRadio = 1;
; static int getHRadio(void)      {  return hRadio; }
	.dbline 930
	lds R16,_hRadio
	lds R17,_hRadio+1
	.dbline -2
L159:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc s setHRadio _setHRadio fV
;            val -> R16,R17
	.even
_setHRadio:
	.dbline -1
	.dbline 931
; static void setHRadio(int val)  {  hRadio = val;  }
	.dbline 931
	sts _hRadio+1,R17
	sts _hRadio,R16
	.dbline -2
L160:
	.dbline 0 ; func end
	ret
	.dbsym r val 16 I
	.dbend
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
_vRadio:
	.blkb 2
	.area idata
	.word 1
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
	.dbsym s vRadio _vRadio I
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
	.dbfunc s getVRadio _getVRadio fI
	.even
_getVRadio:
	.dbline -1
	.dbline 935
; 
; // simpsons character vertical radio selection
; static int vRadio = 1;
; static int getVRadio(void)      {  return vRadio; }
	.dbline 935
	lds R16,_vRadio
	lds R17,_vRadio+1
	.dbline -2
L161:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc s setVRadio _setVRadio fV
;            val -> R16,R17
	.even
_setVRadio:
	.dbline -1
	.dbline 936
; static void setVRadio(int val)  {  vRadio = val;  }
	.dbline 936
	sts _vRadio+1,R17
	sts _vRadio,R16
	.dbline -2
L162:
	.dbline 0 ; func end
	ret
	.dbsym r val 16 I
	.dbend
	.dbfunc e trimRadio _trimRadio fV
	.even
_trimRadio::
	.dbline -1
	.dbline 940
; 
; // ensure the value is legal for the short choice list
; void trimRadio(void)
; {
	.dbline 941
;    if (vRadio > 4)
	ldi R24,4
	ldi R25,0
	lds R2,_vRadio
	lds R3,_vRadio+1
	cp R24,R2
	cpc R25,R3
	brge L164
X3:
	.dbline 942
;    {
	.dbline 943
;       defaultParamValue(OID_CHOICE_RADIOV);
	ldi R16,1314
	ldi R17,5
	xcall _defaultParamValue
	.dbline 944
;    }
L164:
	.dbline -2
L163:
	.dbline 0 ; func end
	ret
	.dbend
	.area lit(rom, con, rel)
_simpsonIntParam:
	.word 1
	.word PL_getSimpson
	.word PL_setSimpson
	.word _simpsonChoice
	.dbsym s simpsonIntParam _simpsonIntParam kS[sIntParam]
_simpsonParam::
	.word L166
	.word 1312
	.word 1312
	.word PL_parAccessReadWrite
	.byte 0
	.byte 7
	.word _intParamType
	.word _simpsonIntParam
	.dbsym e simpsonParam _simpsonParam kS[sParam]
_simpsonParamRO::
	.word L166
	.word 1312
	.word 1312
	.word PL_parAccessReadOnly
	.byte 0
	.byte 7
	.word _intParamType
	.word _simpsonIntParam
	.dbsym e simpsonParamRO _simpsonParamRO kS[sParam]
_hRadioIntParam:
	.word 1
	.word PL_getHRadio
	.word PL_setHRadio
	.word _simpsonChoice
	.dbsym s hRadioIntParam _hRadioIntParam kS[sIntParam]
_hRadioParam::
	.word L167
	.word 1313
	.word 1313
	.word PL_parAccessReadWrite
	.byte 0
	.byte 9
	.word _intParamType
	.word _hRadioIntParam
	.dbsym e hRadioParam _hRadioParam kS[sParam]
_vRadioIntParam:
	.word 1
	.word PL_getVRadio
	.word PL_setVRadio
	.word _simpsonChoice
	.dbsym s vRadioIntParam _vRadioIntParam kS[sIntParam]
_vRadioParam::
	.word L168
	.word 1314
	.word 1314
	.word PL_parAccessReadWrite
	.byte 0
	.byte 7
	.word _intParamType
	.word _vRadioIntParam
	.dbsym e vRadioParam _vRadioParam kS[sParam]
_vRadioIntParamExt:
	.word 1
	.word PL_getVRadio
	.word PL_setVRadio
	.word _simpsonChoiceExt
	.dbsym s vRadioIntParamExt _vRadioIntParamExt kS[sIntParam]
_vRadioParamExt::
	.word L168
	.word 1314
	.word 1314
	.word PL_parAccessReadWrite
	.byte 0
	.byte 7
	.word _intParamType
	.word _vRadioIntParamExt
	.dbsym e vRadioParamExt _vRadioParamExt kS[sParam]
_yesNoValues:
	.word 0
	.word L169
	.word 1
	.word L170
	.dbsym s yesNoValues _yesNoValues A[8:2]kS[.2]
_yesNoChoice:
	.word _intChoiceType
	.word 2
	.word _yesNoValues
	.dbsym s yesNoChoice _yesNoChoice kS[sIntConstraint]
_onOffValues:
	.word 0
	.word L171
	.word 1
	.word L172
	.dbsym s onOffValues _onOffValues A[8:2]kS[.2]
_onOffChoice:
	.word _intChoiceType
	.word 2
	.word _onOffValues
	.dbsym s onOffChoice _onOffChoice kS[sIntConstraint]
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
_toggler:
	.blkb 2
	.area idata
	.word 1
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
	.dbsym s toggler _toggler I
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
	.dbfunc s getToggler _getToggler fI
	.even
_getToggler:
	.dbline -1
	.dbline 1067
; }
; 
; static IntParam simpsonIntParam =
; {
;    1,                   // default value
;    getSimpson,          // get function
;    setSimpson,          // set function
;    &simpsonChoice       // constraint
; };
; 
; Param simpsonParam =
; {
;    "Character",         // name
;    OID_CHOICE_COMBO,    // oid
;    OID_CHOICE_COMBO,    // tag
;    ACCESS_READWRITE,    // access
;    PRECISION_NONE,      // precision
;    WIDGET_COMBO_BOX,    // widget
;    &intParamType,       // type
;    &simpsonIntParam     // type-specific content
; };
; 
; // read-only version of this param
; Param simpsonParamRO =
; {
;    "Character",         // name
;    OID_CHOICE_COMBO,    // oid
;    OID_CHOICE_COMBO,    // tag
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_COMBO_BOX,    // widget
;    &intParamType,       // type
;    &simpsonIntParam     // type-specific content
; };
; 
; static IntParam hRadioIntParam =
; {
;    1,                   // default value
;    getHRadio,           // get function
;    setHRadio,           // set function
;    &simpsonChoice       // constraint
; };
; 
; Param hRadioParam =
; {
;    "Radio Choice",      // name
;    OID_CHOICE_RADIOH,   // oid
;    OID_CHOICE_RADIOH,   // tag
;    ACCESS_READWRITE,    // access
;    PRECISION_NONE,      // precision
;    WIDGET_RADIO_HORIZONTAL, // widget
;    &intParamType,       // type
;    &hRadioIntParam      // type-specific content
; };
; 
; static IntParam vRadioIntParam =
; {
;    1,                   // default value
;    getVRadio,           // get function
;    setVRadio,           // set function
;    &simpsonChoice       // constraint
; };
; 
; Param vRadioParam =
; {
;    "Vertical Radio",      // name
;    OID_CHOICE_RADIOV,   // oid
;    OID_CHOICE_RADIOV,   // tag
;    ACCESS_READWRITE,    // access
;    PRECISION_NONE,      // precision
;    WIDGET_COMBO, //   WIDGET_RADIO_VERTICAL,    // widget
;    &intParamType,       // type
;    &vRadioIntParam      // type-specific content
; };
; 
; static IntParam vRadioIntParamExt =
; {
;    1,                   // default value
;    getVRadio,           // get function
;    setVRadio,           // set function
;    &simpsonChoiceExt    // constraint
; };
; 
; Param vRadioParamExt =
; {
;    "Vertical Radio",      // name
;    OID_CHOICE_RADIOV,   // oid
;    OID_CHOICE_RADIOV,   // tag
;    ACCESS_READWRITE,    // access
;    PRECISION_NONE,      // precision
;    WIDGET_COMBO, //   WIDGET_RADIO_VERTICAL,    // widget
;    &intParamType,       // type
;    &vRadioIntParamExt   // type-specific content
; };
; 
; //===========================================================================//
; // binary choice selectors
; #define CHOICE_NO  0
; #define CHOICE_YES 1
; static const NamedChoice yesNoValues[] =
; {
;    {   CHOICE_NO,  "No" },
;    {   CHOICE_YES, "Yes" },
; };
; 
; static IntConstraint yesNoChoice = MAKE_INT_CHOICE(yesNoValues);
; 
; // binary choice selectors
; #define CHOICE_OFF 0
; #define CHOICE_ON  1
; static const NamedChoice onOffValues[] =
; {
;    {   CHOICE_OFF, "Off" },
;    {   CHOICE_ON, "On" },
; };
; 
; static IntConstraint onOffChoice = MAKE_INT_CHOICE(onOffValues);
; 
; //===========================================================================//
; // binary choice selectors
; // yes/no toggle selection
; static int toggler = CHOICE_YES;
; static int getToggler(void)      {  return toggler; }
	.dbline 1067
	lds R16,_toggler
	lds R17,_toggler+1
	.dbline -2
L173:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc s setToggler _setToggler fV
;            val -> R10,R11
	.even
_setToggler:
	st -y,R10
	st -y,R11
	movw R10,R16
	.dbline -1
	.dbline 1069
; static void setToggler(int val)
; {
	.dbline 1070
;    toggler = val;
	sts _toggler+1,R11
	sts _toggler,R10
	.dbline 1071
;    reportParamValue(OID_DISPLAY_TOGGLE);
	ldi R16,1318
	ldi R17,5
	xcall _reportParamValue
	.dbline 1072
;    reportParamValue(OID_ICON_DISPLAY);
	ldi R16,1353
	ldi R17,5
	xcall _reportParamValue
	.dbline -2
L174:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r val 10 I
	.dbend
	.area lit(rom, con, rel)
_toggleIntParam:
	.word 1
	.word PL_getToggler
	.word PL_setToggler
	.word _onOffChoice
	.dbsym s toggleIntParam _toggleIntParam kS[sIntParam]
_toggleParam::
	.word L175
	.word 1316
	.word 1316
	.word PL_parAccessReadWrite
	.byte 0
	.byte 13
	.word _intParamType
	.word _toggleIntParam
	.dbsym e toggleParam _toggleParam kS[sParam]
_toggleViewIntParam:
	.word 1
	.word PL_getToggler
	.word 0
	.word _onOffChoice
	.dbsym s toggleViewIntParam _toggleViewIntParam kS[sIntParam]
_toggleViewParam::
	.word L176
	.word 1318
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 7
	.word _intParamType
	.word _toggleViewIntParam
	.dbsym e toggleViewParam _toggleViewParam kS[sParam]
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
_checker:
	.blkb 2
	.area idata
	.word 1
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
	.dbsym s checker _checker I
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
	.dbfunc s getChecker _getChecker fI
	.even
_getChecker:
	.dbline -1
	.dbline 1117
; }
; 
; static IntParam toggleIntParam =
; {
;    CHOICE_YES,          // default value
;    getToggler,          // get function
;    setToggler,          // set function
;    &onOffChoice         // constraint
; };
; 
; Param toggleParam =
; {
;    "Bold Toggler",      // name
;    OID_CHOICE_TOGGLE,   // oid
;    OID_CHOICE_TOGGLE,   // tag
;    ACCESS_READWRITE,    // access
;    PRECISION_NONE,      // precision
;    WIDGET_BUTTON_TOGGLE,// widget
;    &intParamType,       // type
;    &toggleIntParam     // type-specific content
; };
; 
; static IntParam toggleViewIntParam =
; {
;    CHOICE_YES,          // default value
;    getToggler,          // get function
;    NULL,                // set function
;    &onOffChoice         // constraint
; };
; 
; Param toggleViewParam =
; {
;    "Toggler State",     // name
;    OID_DISPLAY_TOGGLE,  // oid
;    EETAG_NONE,          // tag
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_COMBO_BOX,    // widget
;    &intParamType,       // type
;    &toggleViewIntParam  // type-specific content
; };
; 
; // yes/no checkBox selection
; static int checker = CHOICE_YES;
; static int getChecker(void)      {  return checker; }
	.dbline 1117
	lds R16,_checker
	lds R17,_checker+1
	.dbline -2
L177:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc s setChecker _setChecker fV
;            val -> R10,R11
	.even
_setChecker:
	st -y,R10
	st -y,R11
	movw R10,R16
	.dbline -1
	.dbline 1119
; static void setChecker(int val)
; {
	.dbline 1120
;   checker = val;
	sts _checker+1,R11
	sts _checker,R10
	.dbline 1121
;   reportParamValue(OID_DISPLAY_CHECK);
	ldi R16,1317
	ldi R17,5
	xcall _reportParamValue
	.dbline 1122
;   reportParamValue(OID_UPLOAD_URL);
	ldi R16,65282
	ldi R17,255
	xcall _reportParamValue
	.dbline -2
L178:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r val 10 I
	.dbend
	.area lit(rom, con, rel)
_checkBoxIntParam:
	.word 1
	.word PL_getChecker
	.word PL_setChecker
	.word _yesNoChoice
	.dbsym s checkBoxIntParam _checkBoxIntParam kS[sIntParam]
_checkBoxParam::
	.word L179
	.word 1315
	.word 1315
	.word PL_parAccessReadWrite
	.byte 0
	.byte 8
	.word _intParamType
	.word _checkBoxIntParam
	.dbsym e checkBoxParam _checkBoxParam kS[sParam]
_checkViewIntParam:
	.word 1
	.word PL_getChecker
	.word 0
	.word _yesNoChoice
	.dbsym s checkViewIntParam _checkViewIntParam kS[sIntParam]
_checkViewParam::
	.word L180
	.word 1317
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 7
	.word _intParamType
	.word _checkViewIntParam
	.dbsym e checkViewParam _checkViewParam kS[sParam]
_channelValues:
	.word 0
	.word L181
	.word 1
	.word L182
	.word 2
	.word L183
	.word 3
	.word L184
	.dbsym s channelValues _channelValues A[16:4]kS[.2]
_channelChoice:
	.word _intChoiceType
	.word 4
	.word _channelValues
	.dbsym s channelChoice _channelChoice kS[sIntConstraint]
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
	.dbfunc s getChannelName _getChannelName fI
;             ix -> R16,R17
	.even
_getChannelName:
	.dbline -1
	.dbline 1181
; }
; 
; static IntParam checkBoxIntParam =
; {
;    CHOICE_YES,          // default value
;    getChecker,          // get function
;    setChecker,          // set function
;    &yesNoChoice         // constraint
; };
; 
; Param checkBoxParam =
; {
;    "Enable Upload",     // name
;    OID_CHOICE_CHECK,    // oid
;    OID_CHOICE_CHECK,    // tag
;    ACCESS_READWRITE,    // access
;    PRECISION_NONE,      // precision
;    WIDGET_CHECKBOX,     // widget
;    &intParamType,       // type
;    &checkBoxIntParam    // type-specific content
; };
; 
; static IntParam checkViewIntParam =
; {
;    CHOICE_YES,          // default value
;    getChecker,          // get function
;    NULL,                // set function
;    &yesNoChoice         // constraint
; };
; 
; Param checkViewParam =
; {
;    "Check View",        // name
;    OID_DISPLAY_CHECK,   // oid
;    EETAG_NONE,          // tag
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_COMBO_BOX,    // widget
;    &intParamType,       // type
;    &checkViewIntParam   // type-specific content
; };
; 
; //===========================================================================//
; // Array headers providing element names
; 
; static const NamedChoice channelValues[] =
; {
;    {  0, "Chan 01" },
;    {  1, "Chan 02" },
;    {  2, "Chan 03" },
;    {  3, "Chan 04" },
; };
; 
; static IntConstraint channelChoice = MAKE_INT_CHOICE(channelValues);
; 
; //===========================================================================//
; // array of channel names
; static uint8 channelNameIdx[4];
; static int getChannelName(int ix) { return channelNameIdx[ix]; }
	.dbline 1181
	ldi R24,<_channelNameIdx
	ldi R25,>_channelNameIdx
	movw R30,R16
	add R30,R24
	adc R31,R25
	ldd R16,z+0
	clr R17
	.dbline -2
L185:
	.dbline 0 ; func end
	ret
	.dbsym r ix 16 I
	.dbend
	.dbfunc s setChannelName _setChannelName fV
;            val -> R10,R11
;             ix -> R20,R21
	.even
_setChannelName:
	xcall push_xgset300C
	movw R10,R18
	movw R20,R16
	.dbline -1
	.dbline 1183
; static void setChannelName (int ix, int val)
; {
	.dbline 1184
;    if (ix < 4)
	cpi R20,4
	ldi R30,0
	cpc R21,R30
	brge L187
X4:
	.dbline 1185
;    { 
	.dbline 1186
;      channelNameIdx[ix] = val; 
	ldi R24,<_channelNameIdx
	ldi R25,>_channelNameIdx
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R10
	.dbline 1187
; 	 reportParamValue(OID_ARRAY_HORZ);	 
	ldi R16,1296
	ldi R17,5
	xcall _reportParamValue
	.dbline 1188
; 	 reportParamValue(OID_ARRAY_VERT);
	ldi R16,1297
	ldi R17,5
	xcall _reportParamValue
	.dbline 1189
;    }
L187:
	.dbline -2
L186:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r val 10 I
	.dbsym r ix 20 I
	.dbend
	.area lit(rom, con, rel)
_chanNameIntArray::
	.word 0
	.byte 4
	.word 0
	.word PL_getChannelName
	.word PL_setChannelName
	.word _channelChoice
	.dbstruct 0 11 sIntArray
	.dbfield 0 dval I
	.dbfield 2 length c
	.dbfield 3 getIndex pfI
	.dbfield 5 get pfI
	.dbfield 7 set pfV
	.dbfield 9 constraint pkS[sIntConstraint]
	.dbend
	.dbsym e chanNameIntArray _chanNameIntArray kS[sIntArray]
_horzHeaderParamName:
	.byte 233,162
	.byte 145,233
	.byte 129,147
	.byte 0
	.dbsym s horzHeaderParamName _horzHeaderParamName A[7:7]kc
_horzHeaderParam::
	.word _horzHeaderParamName
	.word 1296
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 16
	.word _intArrayType
	.word _chanNameIntArray
	.dbsym e horzHeaderParam _horzHeaderParam kS[sParam]
_vertHeaderParam::
	.word L189
	.word 1297
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 15
	.word _intArrayType
	.word _chanNameIntArray
	.dbsym e vertHeaderParam _vertHeaderParam kS[sParam]
_vertHeaderUpdateParam::
	.word L190
	.word 1361
	.word 1361
	.word PL_parAccessReadWrite
	.byte 0
	.byte 7
	.word _intArrayType
	.word _chanNameIntArray
	.dbsym e vertHeaderUpdateParam _vertHeaderUpdateParam kS[sParam]
_radioHeaderParam::
	.word L189
	.word 1305
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 15
	.word _intArrayType
	.word _chanNameIntArray
	.dbsym e radioHeaderParam _radioHeaderParam kS[sParam]
_radioHeaderParamAlt::
	.word L189
	.word 1305
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 16
	.word _intArrayType
	.word _chanNameIntArray
	.dbsym e radioHeaderParamAlt _radioHeaderParamAlt kS[sParam]
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
	.dbfunc s getSourceVal _getSourceVal fI
;             ix -> R16,R17
	.even
_getSourceVal:
	.dbline -1
	.dbline 1269
; }
; 
; IntArray chanNameIntArray =
; {
;    0,                   // default value
;    4,                   // number of elements
;    NULL,                // get current index
;    getChannelName,      // get function
;    setChannelName,      // set function
;    &channelChoice       // constraint
; };
; // UTF-8 code
; static const char horzHeaderParamName [] = {0xE9, 0xA2, 0x91, 0xE9, 0x81, 0x93, 0};
; 
; Param horzHeaderParam =
; {
; //   "Channel",           // name
;    horzHeaderParamName,  // name 
;    OID_ARRAY_HORZ,      // oid
;    EETAG_NONE,          // tag
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_ARRAY_HEADER_HORIZONTAL, // widget
;    &intArrayType,       // type
;    &chanNameIntArray    // type-specific content
; };
; 
; Param vertHeaderParam =
; {
;    "Channel",           // name
;    OID_ARRAY_VERT,      // oid
;    EETAG_NONE,          // tag
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_ARRAY_HEADER_VERTICAL, // widget
;    &intArrayType,       // type
;    &chanNameIntArray    // type-specific content
; };
; 
; Param vertHeaderUpdateParam =
; {
;    "Channel Update",           // name
;    OID_ARRAY_VERT_UPDATE,   // oid
;    OID_ARRAY_VERT_UPDATE,    // tag
;    ACCESS_READWRITE,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_COMBO_BOX, // widget
;    &intArrayType,       // type
;    &chanNameIntArray    // type-specific content
; };
; 
; Param radioHeaderParam =
; {
;    "Channel",           // name
;    OID_RADIO_HEADER,    // oid
;    EETAG_NONE,          // tag
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_ARRAY_HEADER_VERTICAL, // widget
;    &intArrayType,       // type
;    &chanNameIntArray    // type-specific content
; };
; 
; Param radioHeaderParamAlt =
; {
;    "Channel",           // name
;    OID_RADIO_HEADER,    // oid
;    EETAG_NONE,          // tag
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_ARRAY_HEADER_HORIZONTAL, // widget
;    &intArrayType,       // type
;    &chanNameIntArray    // type-specific content
; };
; 
; //===========================================================================//
; // source selection for each channel
; static int sourceVals[4];
; static int getSourceVal(int ix)
; {
	.dbline 1270
;    return sourceVals[ix];
	ldi R24,<_sourceVals
	ldi R25,>_sourceVals
	movw R30,R16
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	ldd R16,z+0
	ldd R17,z+1
	.dbline -2
L191:
	.dbline 0 ; func end
	ret
	.dbsym r ix 16 I
	.dbend
	.dbfunc s setSourceVal _setSourceVal fV
;            val -> R18,R19
;             ix -> R16,R17
	.even
_setSourceVal:
	.dbline -1
	.dbline 1273
; }
; static void setSourceVal(int ix, int val)
; {
	.dbline 1274
;    sourceVals[ix] = val;
	ldi R24,<_sourceVals
	ldi R25,>_sourceVals
	movw R30,R16
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	std z+1,R19
	std z+0,R18
	.dbline -2
L192:
	.dbline 0 ; func end
	ret
	.dbsym r val 18 I
	.dbsym r ix 16 I
	.dbend
	.area lit(rom, con, rel)
_sourceValue_0:
	.byte 'A,'E
	.byte 'S,49
	.byte 32,229
	.byte 183,166
	.byte 232,190
	.byte 185,0
	.dbsym s sourceValue_0 _sourceValue_0 A[12:12]kc
_sourceValue_2:
	.byte 'A,'E
	.byte 'S,50
	.byte 32,229
	.byte 183,166
	.byte 232,190
	.byte 185,0
	.dbsym s sourceValue_2 _sourceValue_2 A[12:12]kc
_sourceValue_4:
	.byte 'A,'E
	.byte 'S,52
	.byte 32,229
	.byte 183,166
	.byte 232,190
	.byte 185,0
	.dbsym s sourceValue_4 _sourceValue_4 A[12:12]kc
_sourceValue_6:
	.byte 'A,'E
	.byte 'S,54
	.byte 32,229
	.byte 183,166
	.byte 232,190
	.byte 185,0
	.dbsym s sourceValue_6 _sourceValue_6 A[12:12]kc
_sourceValues::
	.word 0
	.word _sourceValue_0
	.word 1
	.word L193
	.word 2
	.word _sourceValue_2
	.word 3
	.word L194
	.word 4
	.word _sourceValue_4
	.word 5
	.word L195
	.word 6
	.word _sourceValue_6
	.word 7
	.word L196
	.dbsym e sourceValues _sourceValues A[32:8]kS[.2]
_sourceChoice::
	.word _intChoiceType
	.word 8
	.word _sourceValues
	.dbsym e sourceChoice _sourceChoice kS[sIntConstraint]
_sourceIntArray::
	.word 0
	.byte 4
	.word 0
	.word PL_getSourceVal
	.word PL_setSourceVal
	.word _sourceChoice
	.dbsym e sourceIntArray _sourceIntArray kS[sIntArray]
_sourceParam::
	.word L197
	.word 1298
	.word 1298
	.word PL_parAccessReadWrite
	.byte 0
	.byte 7
	.word _intArrayType
	.word _sourceIntArray
	.dbsym e sourceParam _sourceParam kS[sParam]
_sourceParamRO::
	.word L197
	.word 1298
	.word 1298
	.word PL_parAccessReadOnly
	.byte 0
	.byte 7
	.word _intArrayType
	.word _sourceIntArray
	.dbsym e sourceParamRO _sourceParamRO kS[sParam]
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
	.dbfunc s getChanNameStr _getChanNameStr fpc
;         buffer -> R10,R11
;             ix -> R12,R13
	.even
_getChanNameStr:
	xcall push_xgset003C
	movw R10,R18
	movw R12,R16
	.dbline -1
	.dbline 1344
; }
; 
; static const char sourceValue_0 [] = {'A', 'E', 'S', '1', ' ',
;                                        0xE5, 0xB7, 0xA6, 0xE8, 0xBE, 0xB9, 0};
; static const char sourceValue_2 [] = {'A', 'E', 'S', '2', ' ',
;                                        0xE5, 0xB7, 0xA6, 0xE8, 0xBE, 0xB9, 0};
; static const char sourceValue_4 [] = {'A', 'E', 'S', '4', ' ', 
;                                       0xE5, 0xB7, 0xA6, 0xE8, 0xBE, 0xB9, 0};
; static const char sourceValue_6 [] = {'A', 'E', 'S', '6', ' ', 
;                                       0xE5, 0xB7, 0xA6, 0xE8, 0xBE, 0xB9, 0};
; 							   
; 
; const NamedChoice sourceValues[] =
; {
; //   {  0, "AES1 Left" },
;    {  0, sourceValue_0 },
;    {  1, "AES1 Right"  },
;    {  2, sourceValue_2 },
;    {  3, "AES2 Right"  },
;    {  4, sourceValue_4 },
;    {  5, "AES3 Right"  },
;    {  6, sourceValue_6 },
;    {  7, "AES4 Right" },
; };
; 
; IntConstraint sourceChoice = MAKE_INT_CHOICE(sourceValues);
; 
; IntArray sourceIntArray =
; {
;    0,                   // default value
;    4,                   // number of elements
;    NULL,                // get current index
;    getSourceVal,        // get function
;    setSourceVal,        // set function
;    &sourceChoice        // constraint
; };
; 
; Param sourceParam =
; {
;    "Source",            // name
;    OID_ARRAY_SOURCE,    // oid
;    OID_ARRAY_SOURCE,    // tag
;    ACCESS_READWRITE,    // access
;    PRECISION_NONE,      // precision
;    WIDGET_COMBO_BOX,    // widget
;    &intArrayType,       // type
;    &sourceIntArray      // type-specific content
; };
; 
; // read-only version of the parameter
; Param sourceParamRO =
; {
;    "Source",            // name
;    OID_ARRAY_SOURCE,    // oid
;    OID_ARRAY_SOURCE,    // tag
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_COMBO_BOX,    // widget
;    &intArrayType,       // type
;    &sourceIntArray      // type-specific content
; };
; 
; //===========================================================================//
; #define MAX_CHAN_NAME_LEN 8 // including the null character
; #define MAX_NUM_CHANS     4
; 
; static uint8 chanNameStr [MAX_CHAN_NAME_LEN * MAX_NUM_CHANS];
; 
; static char* getChanNameStr (int ix, char* buffer)
; {
	.dbline 1345
;    strcpy (buffer, &chanNameStr[ix * MAX_CHAN_NAME_LEN]);
	ldi R24,<_chanNameStr
	ldi R25,>_chanNameStr
	movw R18,R12
	lsl R18
	rol R19
	lsl R18
	rol R19
	lsl R18
	rol R19
	add R18,R24
	adc R19,R25
	movw R16,R10
	xcall _strcpy
	.dbline 1346
;    return buffer;
	movw R16,R10
	.dbline -2
L198:
	.dbline 0 ; func end
	xjmp pop_xgset003C
	.dbsym r buffer 10 pc
	.dbsym r ix 12 I
	.dbend
	.dbfunc s setChanNameStr _setChanNameStr fV
;         newval -> R12,R13
;             ix -> R10,R11
	.even
_setChanNameStr:
	xcall push_xgset003C
	movw R12,R18
	movw R10,R16
	sbiw R28,2
	.dbline -1
	.dbline 1350
; }
; 
; static void  setChanNameStr (int ix, char* newval)
; {
	.dbline 1351
;    strncpy (&chanNameStr[ix * MAX_CHAN_NAME_LEN], newval, MAX_CHAN_NAME_LEN);   
	ldi R24,8
	ldi R25,0
	std y+1,R25
	std y+0,R24
	movw R18,R12
	ldi R24,<_chanNameStr
	ldi R25,>_chanNameStr
	movw R16,R10
	lsl R16
	rol R17
	lsl R16
	rol R17
	lsl R16
	rol R17
	add R16,R24
	adc R17,R25
	xcall _strncpy
	.dbline -2
L199:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgset003C
	.dbsym r newval 12 pc
	.dbsym r ix 10 I
	.dbend
	.area lit(rom, con, rel)
_chanNameStrArray::
	.word L200
	.byte 36
	.word 0
	.word PL_getChanNameStr
	.word PL_setChanNameStr
	.word 0
	.dbstruct 0 11 sStringArray
	.dbfield 0 dval pkc
	.dbfield 2 maxLen c
	.dbfield 3 getIndex pfI
	.dbfield 5 get pfpc
	.dbfield 7 set pfV
	.dbfield 9 constraint pkS[sStringConstraint]
	.dbend
	.dbsym e chanNameStrArray _chanNameStrArray kS[sStringArray]
_chanNameStrParam::
	.word L201
	.word 1357
	.word 1357
	.word PL_parAccessReadOnly
	.byte 7
	.byte 12
	.word _stringArrayType
	.word _chanNameStrArray
	.dbsym e chanNameStrParam _chanNameStrParam kS[sParam]
_chanVerNames:
	.word L202
	.word L203
	.word L204
	.word L205
	.dbsym s chanVerNames _chanVerNames A[8:4]kpkc
_chanVerChoices:
	.word _stringChoiceType
	.word 4
	.word _chanVerNames
	.dbsym s chanVerChoices _chanVerChoices kS[sStringConstraint]
_chanNameVerStrArray::
	.word L200
	.byte 36
	.word 0
	.word PL_getChanNameStr
	.word PL_setChanNameStr
	.word _chanVerChoices
	.dbsym e chanNameVerStrArray _chanNameVerStrArray kS[sStringArray]
_chanNameStrVerParam::
	.word L206
	.word 1359
	.word 1359
	.word PL_parAccessReadWrite
	.byte 7
	.byte 11
	.word _stringArrayType
	.word _chanNameVerStrArray
	.dbsym e chanNameStrVerParam _chanNameStrVerParam kS[sParam]
_chanNameStrVerHiddenParam::
	.word L207
	.word 1360
	.word 1360
	.word PL_parAccessReadWrite
	.byte 7
	.byte 8
	.word _stringArrayType
	.word _chanNameVerStrArray
	.dbsym e chanNameStrVerHiddenParam _chanNameStrVerHiddenParam kS[sParam]
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
	.dbfunc s getInverted _getInverted fI
;             ix -> R16,R17
	.even
_getInverted:
	.dbline -1
	.dbline 1429
; }
; 
; 
; StringArray chanNameStrArray =
; {
;    "Chan",                                  // default value
;    (MAX_CHAN_NAME_LEN + 1)*MAX_NUM_CHANS,   // max size of the array(serialized)
;    NULL,                                    // get current index
;    getChanNameStr,                          // get function
;    setChanNameStr,                          // set function
;    NULL                                     // constraint
; };
; 
; Param chanNameStrParam =
; {
;    "Horizontal Channel",  // name
;    OID_ARRAY_CHAN_STR_HOR,    // oid
;    OID_ARRAY_CHAN_STR_HOR,    // tag
;    ACCESS_READONLY,       // access
;    MAX_CHAN_NAME_LEN - 1, // precision
;    WIDGET_ICON_DISPLAY,   // widget
;    &stringArrayType,       // type
;    &chanNameStrArray      // type-specific content
; };
; 
; // 
; // user-defined card name
; static const char * const chanVerNames[] = 
; {
;    "CH 001",
;    "CH 002",
;    "CH 003",
;    "CH 004",
; };
; 
; static StringConstraint chanVerChoices = MAKE_STRING_CHOICE(chanVerNames);
; 
; StringArray chanNameVerStrArray =
; {
;    "Chan",                                  // default value
;    (MAX_CHAN_NAME_LEN + 1)*MAX_NUM_CHANS,   // max size of the array(serialized)
;    NULL,                                    // get current index
;    getChanNameStr,                          // get function
;    setChanNameStr,                          // set function
;    &chanVerChoices                          // constraint
; };
; 
; 
; Param chanNameStrVerParam =
; {
;    "Vertical Channel",  // name
;    OID_ARRAY_CHAN_STR_VER,    // oid
;    OID_ARRAY_CHAN_STR_VER,    // tag
;    ACCESS_READWRITE,      // access
;    MAX_CHAN_NAME_LEN - 1, // precision
;    WIDGET_COMBO_ENTRY,    // widget
;    &stringArrayType,       // type
;    &chanNameVerStrArray      // type-specific content
; };
; 
; Param chanNameStrVerHiddenParam =
; {
;    "Hidden Channel",  // name
;    OID_ARRAY_CHAN_STR_VER_HIDDEN,    // oid
;    OID_ARRAY_CHAN_STR_VER_HIDDEN,    // tag
;    ACCESS_READWRITE,      // access
;    MAX_CHAN_NAME_LEN - 1, // precision
;    WIDGET_PAGE_TAB,        // widget
;    &stringArrayType,       // type
;    &chanNameVerStrArray      // type-specific content
; };
; 
; 
; //===========================================================================//
; // source inversion for each channel
; static int inverted[4];
; static int getInverted(int ix)
; {
	.dbline 1430
;    return inverted[ix];
	ldi R24,<_inverted
	ldi R25,>_inverted
	movw R30,R16
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	ldd R16,z+0
	ldd R17,z+1
	.dbline -2
L208:
	.dbline 0 ; func end
	ret
	.dbsym r ix 16 I
	.dbend
	.dbfunc s setInverted _setInverted fV
;            val -> R18,R19
;             ix -> R16,R17
	.even
_setInverted:
	.dbline -1
	.dbline 1433
; }
; static void setInverted(int ix, int val)
; {
	.dbline 1434
;    inverted[ix] = val;
	ldi R24,<_inverted
	ldi R25,>_inverted
	movw R30,R16
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	std z+1,R19
	std z+0,R18
	.dbline -2
L209:
	.dbline 0 ; func end
	ret
	.dbsym r val 18 I
	.dbsym r ix 16 I
	.dbend
	.area lit(rom, con, rel)
_invertIntArray:
	.word 0
	.byte 4
	.word 0
	.word PL_getInverted
	.word PL_setInverted
	.word _yesNoChoice
	.dbsym s invertIntArray _invertIntArray kS[sIntArray]
_invertParam::
	.word L210
	.word 1301
	.word 1301
	.word PL_parAccessReadWrite
	.byte 0
	.byte 8
	.word _intArrayType
	.word _invertIntArray
	.dbsym e invertParam _invertParam kS[sParam]
_invertParamRO::
	.word L210
	.word 1301
	.word 1301
	.word PL_parAccessReadOnly
	.byte 0
	.byte 8
	.word _intArrayType
	.word _invertIntArray
	.dbsym e invertParamRO _invertParamRO kS[sParam]
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
	.dbfunc s getDelayMillis _getDelayMillis fI
;             ix -> R16,R17
	.even
_getDelayMillis:
	.dbline -1
	.dbline 1477
; }
; 
; static IntArray invertIntArray =
; {
;    CHOICE_NO,           // default value
;    4,                   // number of elements
;    NULL,                // get current index
;    getInverted,         // get function
;    setInverted,         // set function
;    &yesNoChoice         // constraint
; };
; 
; Param invertParam =
; {
;    "Invert",            // name
;    OID_ARRAY_INVERT,    // oid
;    OID_ARRAY_INVERT,    // tag
;    ACCESS_READWRITE,    // access
;    PRECISION_NONE,      // precision
;    WIDGET_CHECKBOX,     // widget
;    &intArrayType,       // type
;    &invertIntArray      // type-specific content
; };
; 
; // read-only version of the parameter
; Param invertParamRO =
; {
;    "Invert",            // name
;    OID_ARRAY_INVERT,    // oid
;    OID_ARRAY_INVERT,    // tag
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_CHECKBOX,     // widget
;    &intArrayType,       // type
;    &invertIntArray      // type-specific content
; };
; 
; //===========================================================================//
; // delay for each channel
; // range constraint that limits to [0, 10] in steps of 0.1
; static int delayMillis[4];
; static int getDelayMillis(int ix)
; {
	.dbline 1478
;    return delayMillis[ix];
	ldi R24,<_delayMillis
	ldi R25,>_delayMillis
	movw R30,R16
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	ldd R16,z+0
	ldd R17,z+1
	.dbline -2
L211:
	.dbline 0 ; func end
	ret
	.dbsym r ix 16 I
	.dbend
	.dbfunc s setDelayMillis _setDelayMillis fV
;            val -> R18,R19
;             ix -> R16,R17
	.even
_setDelayMillis:
	.dbline -1
	.dbline 1481
; }
; static void setDelayMillis(int ix, int val)
; {
	.dbline 1482
;    delayMillis[ix] = val;
	ldi R24,<_delayMillis
	ldi R25,>_delayMillis
	movw R30,R16
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	std z+1,R19
	std z+0,R18
	.dbline -2
L212:
	.dbline 0 ; func end
	ret
	.dbsym r val 18 I
	.dbsym r ix 16 I
	.dbend
	.area lit(rom, con, rel)
_delayVals::
	.word 0
	.word 1000
	.word 7
	.dbsym e delayVals _delayVals A[6:3]kI
_delayRange::
	.word _intRangeStepType
	.word 3
	.word _delayVals
	.dbsym e delayRange _delayRange kS[sIntConstraint]
_delayIntArray:
	.word 0
	.byte 4
	.word 0
	.word PL_getDelayMillis
	.word PL_setDelayMillis
	.word _delayRange
	.dbsym s delayIntArray _delayIntArray kS[sIntArray]
_delayParam::
	.word L213
	.word 1299
	.word 1299
	.word PL_parAccessReadWrite
	.byte 0
	.byte 4
	.word _intArrayType
	.word _delayIntArray
	.dbsym e delayParam _delayParam kS[sParam]
_delayParamRO::
	.word L214
	.word 1299
	.word 1299
	.word PL_parAccessReadOnly
	.byte 0
	.byte 4
	.word _intArrayType
	.word _delayIntArray
	.dbsym e delayParamRO _delayParamRO kS[sParam]
_gainVals::
	.word 0
	.word 100
	.word 0
	.word 10
	.dbsym e gainVals _gainVals A[8:4]kI
_gainRange::
	.word _intRangeType
	.word 4
	.word _gainVals
	.dbsym e gainRange _gainRange kS[sIntConstraint]
_gainRangeExt::
	.word _extIntConstraintType
	.word 1300
	.word _gainRange
	.dbsym e gainRangeExt _gainRangeExt kS[sIntConstraint]
_gainRangeObj::
	.word 1300
	.word _intConstraintObjectType
	.word 0
	.word _gainRange
	.dbsym e gainRangeObj _gainRangeObj kS[sExternalObj]
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
	.dbfunc s getGainDB _getGainDB fI
;             ix -> R16,R17
	.even
_getGainDB:
	.dbline -1
	.dbline 1533
; }
; 
; const int delayVals[] = { 0, 1000, 7 };
; IntConstraint delayRange = MAKE_INT_RANGE_STEP(delayVals);
; 
; static IntArray delayIntArray =
; {
;    0,                   // default value
;    4,                   // number of elements
;    NULL,                // get current index
;    getDelayMillis,      // get function
;    setDelayMillis,      // set function
;    &delayRange          // constraint
; };
; 
; Param delayParam =
; {
;    "Delay Array (ms)",        // name
;    OID_ARRAY_DELAY,     // oid
;    OID_ARRAY_DELAY,     // tag
;    ACCESS_READWRITE,    // access
;    PRECISION_NONE,      // precision
;    WIDGET_VSLIDER,      // widget
;    &intArrayType,       // type
;    &delayIntArray       // type-specific content
; };
; 
; // read-only version of the parameter
; Param delayParamRO =
; {
;    "Delay (ms)",        // name
;    OID_ARRAY_DELAY,     // oid
;    OID_ARRAY_DELAY,     // tag
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_VSLIDER,      // widget
;    &intArrayType,       // type
;    &delayIntArray       // type-specific content
; };
; 
; //===========================================================================//
; // gain for each channel
; // range constraint that limits to [0, 10] in steps of 0.1
; const int gainVals[] = { 0, 100, 0, 10 };
; IntConstraint gainRange = MAKE_INT_RANGE(gainVals);
; IntConstraint gainRangeExt = MAKE_EXT_INT_CONSTRAINT(OID_ARRAY_GAIN, gainRange);
; ExternalObj gainRangeObj = MAKE_INT_CONSTRAINT_OBJECT(OID_ARRAY_GAIN, gainRange); 
; 
; static int gainDB[4];
; static int getGainDB(int ix)
; {
	.dbline 1534
;    return gainDB[ix];
	ldi R24,<_gainDB
	ldi R25,>_gainDB
	movw R30,R16
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	ldd R16,z+0
	ldd R17,z+1
	.dbline -2
L215:
	.dbline 0 ; func end
	ret
	.dbsym r ix 16 I
	.dbend
	.dbfunc s setGainDB _setGainDB fV
;            val -> R18,R19
;             ix -> R16,R17
	.even
_setGainDB:
	.dbline -1
	.dbline 1537
; }
; static void setGainDB(int ix, int val)
; {
	.dbline 1538
;    gainDB[ix] = val;
	ldi R24,<_gainDB
	ldi R25,>_gainDB
	movw R30,R16
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	std z+1,R19
	std z+0,R18
	.dbline -2
L216:
	.dbline 0 ; func end
	ret
	.dbsym r val 18 I
	.dbsym r ix 16 I
	.dbend
	.area lit(rom, con, rel)
_gainIntArray:
	.word 0
	.byte 4
	.word 0
	.word PL_getGainDB
	.word PL_setGainDB
	.word _gainRange
	.dbsym s gainIntArray _gainIntArray kS[sIntArray]
_gainParam::
	.word L217
	.word 1300
	.word 1300
	.word PL_parAccessReadWrite
	.byte 1
	.byte 5
	.word _intArrayType
	.word _gainIntArray
	.dbsym e gainParam _gainParam kS[sParam]
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
	.dbfunc s getDestination _getDestination fI
;             ix -> R16,R17
	.even
_getDestination:
	.dbline -1
	.dbline 1567
; }
; 
; static IntArray gainIntArray =
; {
;    0,                   // default value
;    4,                   // number of elements
;    NULL,                // get current index
;    getGainDB,           // get function
;    setGainDB,           // set function
;    &gainRange           // constraint
; };
; 
; Param gainParam =
; {
;    "Gain (dB)",         // name
;    OID_ARRAY_GAIN,      // oid
;    OID_ARRAY_GAIN,      // tag
;    ACCESS_READWRITE,    // access
;    PRECISION_1,         // precision
;    WIDGET_SPINNER,      // widget
;    &intArrayType,       // type
;    &gainIntArray        // type-specific content
; };
; 
; //===========================================================================//
; // source selection for each channel
; static int destination[4];
; static int getDestination(int ix)
; {
	.dbline 1568
;    return destination[ix];
	ldi R24,<_destination
	ldi R25,>_destination
	movw R30,R16
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	ldd R16,z+0
	ldd R17,z+1
	.dbline -2
L218:
	.dbline 0 ; func end
	ret
	.dbsym r ix 16 I
	.dbend
	.dbfunc s setDestination _setDestination fV
;            val -> R18,R19
;             ix -> R16,R17
	.even
_setDestination:
	.dbline -1
	.dbline 1571
; }
; static void setDestination(int ix, int val)
; {
	.dbline 1572
;    destination[ix] = val;
	ldi R24,<_destination
	ldi R25,>_destination
	movw R30,R16
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	std z+1,R19
	std z+0,R18
	.dbline -2
L219:
	.dbline 0 ; func end
	ret
	.dbsym r val 18 I
	.dbsym r ix 16 I
	.dbend
	.area lit(rom, con, rel)
_destValues::
	.word 0
	.word L150
	.word 1
	.word L151
	.dbsym e destValues _destValues A[8:2]kS[.2]
_destChoice::
	.word _intChoiceType
	.word 2
	.word _destValues
	.dbsym e destChoice _destChoice kS[sIntConstraint]
_destIntArray:
	.word 0
	.byte 4
	.word 0
	.word PL_getDestination
	.word PL_setDestination
	.word _destChoice
	.dbsym s destIntArray _destIntArray kS[sIntArray]
_destParam::
	.word L220
	.word 1302
	.word 1302
	.word PL_parAccessReadWrite
	.byte 0
	.byte 10
	.word _intArrayType
	.word _destIntArray
	.dbsym e destParam _destParam kS[sParam]
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
	.dbfunc s getSrcVal _getSrcVal fI
;             ix -> R16,R17
	.even
_getSrcVal:
	.dbline -1
	.dbline 1609
; }
; 
; const NamedChoice destValues[] =
; {
;    {  0, "Bart" },
;    {  1, "Lisa" },
; };
; 
; IntConstraint destChoice = MAKE_INT_CHOICE(destValues);
; 
; static IntArray destIntArray =
; {
;    0,                   // default value
;    4,                   // number of elements
;    NULL,                // get current index
;    getDestination,      // get function
;    setDestination,      // set function
;    &destChoice          // constraint
; };
; 
; Param destParam =
; {
;    "Destination",       // name
;    OID_ARRAY_DEST,      // oid
;    OID_ARRAY_DEST,      // tag
;    ACCESS_READWRITE,    // access
;    PRECISION_NONE,      // precision
;    WIDGET_RADIO_VERTICAL,    // widget
;    &intArrayType,       // type
;    &destIntArray        // type-specific content
; };
; 
; //===========================================================================//
; // source selection for each channel
; static int srcVals[4];
; static int getSrcVal(int ix)
; {
	.dbline 1610
;    return srcVals[ix];
	ldi R24,<_srcVals
	ldi R25,>_srcVals
	movw R30,R16
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	ldd R16,z+0
	ldd R17,z+1
	.dbline -2
L221:
	.dbline 0 ; func end
	ret
	.dbsym r ix 16 I
	.dbend
	.dbfunc s setSrcVal _setSrcVal fV
;            val -> R18,R19
;             ix -> R16,R17
	.even
_setSrcVal:
	.dbline -1
	.dbline 1613
; }
; static void setSrcVal(int ix, int val)
; {
	.dbline 1614
;    srcVals[ix] = val;
	ldi R24,<_srcVals
	ldi R25,>_srcVals
	movw R30,R16
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	std z+1,R19
	std z+0,R18
	.dbline -2
L222:
	.dbline 0 ; func end
	ret
	.dbsym r val 18 I
	.dbsym r ix 16 I
	.dbend
	.area lit(rom, con, rel)
_srcValues::
	.word 0
	.word L223
	.word 1
	.word L224
	.word 2
	.word L225
	.word 3
	.word L226
	.word 4
	.word L227
	.word 5
	.word L228
	.word 6
	.word L229
	.word 7
	.word L230
	.dbsym e srcValues _srcValues A[32:8]kS[.2]
_srcChoice::
	.word _intChoiceType
	.word 8
	.word _srcValues
	.dbsym e srcChoice _srcChoice kS[sIntConstraint]
_radioSrcIntArray::
	.word 0
	.byte 4
	.word 0
	.word PL_getSrcVal
	.word PL_setSrcVal
	.word _srcChoice
	.dbsym e radioSrcIntArray _radioSrcIntArray kS[sIntArray]
_radioSrcParam::
	.word L231
	.word 1320
	.word 1320
	.word PL_parAccessReadWrite
	.byte 0
	.byte 9
	.word _intArrayType
	.word _radioSrcIntArray
	.dbsym e radioSrcParam _radioSrcParam kS[sParam]
_radioSrcParamAlt::
	.word L231
	.word 1320
	.word 1320
	.word PL_parAccessReadWrite
	.byte 0
	.byte 10
	.word _intArrayType
	.word _radioSrcIntArray
	.dbsym e radioSrcParamAlt _radioSrcParamAlt kS[sParam]
_hideValues:
	.word 99
	.word L232
	.dbsym s hideValues _hideValues A[4:1]kS[.2]
_hideChoice:
	.word _intChoiceType
	.word 1
	.word _hideValues
	.dbsym s hideChoice _hideChoice kS[sIntConstraint]
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
	.dbfunc s setExtraHidden _setExtraHidden fV
;            val -> R20,R21
	.even
_setExtraHidden:
	st -y,R20
	st -y,R21
	movw R20,R16
	.dbline -1
	.dbline 1680
; }
; 
; const NamedChoice srcValues[] =
; {
;    {  0, "1L  " },
;    {  1, "1R  " },
;    {  2, "2L  " },
;    {  3, "2R  " },
;    {  4, "3L  " },
;    {  5, "3R  " },
;    {  6, "4L  " },
;    {  7, "4R  " },
; };
; 
; IntConstraint srcChoice = MAKE_INT_CHOICE(srcValues);
; 
; IntArray radioSrcIntArray =
; {
;    0,                   // default value
;    4,                   // number of elements
;    NULL,                // get current index
;    getSrcVal,           // get function
;    setSrcVal,           // set function
;    &srcChoice           // constraint
; };
; 
; Param radioSrcParam =
; {
;    "Audio Source",      // name
;    OID_ARRAY_RADSRC,    // oid
;    OID_ARRAY_RADSRC,    // tag
;    ACCESS_READWRITE,    // access
;    PRECISION_NONE,      // precision
;    WIDGET_RADIO_HORIZONTAL, // widget
;    &intArrayType,       // type
;    &radioSrcIntArray    // type-specific content
; };
; 
; // alternate version with vertical radio
; Param radioSrcParamAlt =
; {
;    "Audio Source",      // name
;    OID_ARRAY_RADSRC,    // oid
;    OID_ARRAY_RADSRC,    // tag
;    ACCESS_READWRITE,    // access
;    PRECISION_NONE,      // precision
;    WIDGET_RADIO_VERTICAL, // widget
;    &intArrayType,       // type
;    &radioSrcIntArray    // type-specific content
; };
; 
; //===========================================================================//
; // controls for extra page
; #define HIDE_PAGE  99
; static const NamedChoice hideValues[] =
; {
;    {   HIDE_PAGE,  "Hide" },
; };
; 
; static IntConstraint hideChoice = MAKE_INT_CHOICE(hideValues);
; 
; //===========================================================================//
; // binary choice selectors
; // yes/no toggle selection
; static void setExtraHidden(int val)
; {
	.dbline 1681
;    if (val == HIDE_PAGE)
	cpi R20,99
	ldi R30,0
	cpc R21,R30
	brne L234
X5:
	.dbline 1682
;       setExtraEnabled(FALSE);
	clr R16
	xcall _setExtraEnabled
L234:
	.dbline -2
L233:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r val 20 I
	.dbend
	.area lit(rom, con, rel)
_hideIntParam:
	.word 99
	.word 0
	.word PL_setExtraHidden
	.word _hideChoice
	.dbsym s hideIntParam _hideIntParam kS[sIntParam]
_hideParam::
	.word L236
	.word 1323
	.word 0
	.word PL_parAccessReadWrite
	.byte 0
	.byte 11
	.word _intParamType
	.word _hideIntParam
	.dbsym e hideParam _hideParam kS[sParam]
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
	.dbfunc e checkExtraPassword _checkExtraPassword fV
;          value -> R10,R11
	.even
_checkExtraPassword::
	st -y,R10
	st -y,R11
	movw R10,R16
	.dbline -1
	.dbline 1708
; }
; 
; static IntParam hideIntParam =
; {
;    HIDE_PAGE,           // default value
;    NULL,                // get function
;    setExtraHidden,      // set function
;    &hideChoice          // constraint
; };
; 
; Param hideParam =
; {
;    "Debug Menu",        // name
;    OID_DEBUG_HIDE,      // oid
;    EETAG_NONE,          // tag
;    ACCESS_READWRITE,    // access
;    PRECISION_NONE,      // precision
;    WIDGET_BUTTON_PROMPT,// widget
;    &intParamType,       // type
;    &hideIntParam        // type-specific content
; };
; 
; //===========================================================================//
; // password to enable Extra menu
; void checkExtraPassword(char* value)
; {
	.dbline 1709
;    if (cstrcmp("extra", value) == 0)
	movw R18,R10
	ldi R16,<L240
	ldi R17,>L240
	xcall _cstrcmp
	cpi R16,0
	cpc R16,R17
	brne L238
X6:
	.dbline 1710
;       setExtraEnabled(TRUE);
	ldi R16,1
	xcall _setExtraEnabled
	xjmp L239
L238:
	.dbline 1711
;    else if (cstrcmp("hide", value) == 0)
	movw R18,R10
	ldi R16,<L243
	ldi R17,>L243
	xcall _cstrcmp
	cpi R16,0
	cpc R16,R17
	brne L241
X7:
	.dbline 1712
;       setExtraEnabled(FALSE);
	clr R16
	xcall _setExtraEnabled
L241:
L239:
	.dbline -2
L237:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r value 10 pc
	.dbend
	.area lit(rom, con, rel)
_loginStringParam::
	.word L244
	.byte 20
	.word 0
	.word PL_checkExtraPassword
	.word 0
	.dbsym e loginStringParam _loginStringParam kS[sStringParam]
_loginParam::
	.word L245
	.word 1321
	.word 0
	.word PL_parAccessReadWrite
	.byte 0
	.byte 4
	.word _stringParamType
	.word _loginStringParam
	.dbsym e loginParam _loginParam kS[sParam]
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
	.dbfunc e getFeatureName _getFeatureName fpc
;         buffer -> R10,R11
	.even
_getFeatureName::
	st -y,R10
	st -y,R11
	movw R10,R16
	.dbline -1
	.dbline 1739
; }
; 
; StringParam loginStringParam =
; {
;    "",                  // default value
;    20,                  // maximum length
;    NULL,                // get function
;    checkExtraPassword,  // set function
;    NULL                 // constraint
; };
; 
; Param loginParam =
; {
;    "Extra Menu Login",  // name
;    OID_EXTRA_ENABLE,    // oid
;    EETAG_NONE,          // tag
;    ACCESS_READWRITE,    // access
;    PRECISION_NONE,      // precision
;    WIDGET_PASSWORD,     // widget
;    &stringParamType,    // type
;    &loginStringParam    // type-specific content
; };
; 
; //===========================================================================//
; // Feature name string
; char* getFeatureName(char* buffer)
; {
	.dbline 1740
;    if (isExtraEnabled())
	xcall _isExtraEnabled
	tst R16
	breq L247
X8:
	.dbline 1741
;       cstrcpy(buffer, "-X");
	ldi R18,<L249
	ldi R19,>L249
	movw R16,R10
	xcall _cstrcpy
	xjmp L248
L247:
	.dbline 1743
;    else
;       cstrcpy(buffer, "");
	ldi R18,<L244
	ldi R19,>L244
	movw R16,R10
	xcall _cstrcpy
L248:
	.dbline 1744
;    return buffer;
	movw R16,R10
	.dbline -2
L246:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r buffer 10 pc
	.dbend
	.area lit(rom, con, rel)
_featureStringParam::
	.word L244
	.byte 10
	.word PL_getFeatureName
	.word 0
	.word 0
	.dbsym e featureStringParam _featureStringParam kS[sStringParam]
_featureParam::
	.word L250
	.word 65281
	.word 0
	.word PL_parAccessReadWrite
	.byte 0
	.byte 0
	.word _stringParamType
	.word _featureStringParam
	.dbsym e featureParam _featureParam kS[sParam]
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
	.dbfunc s xgetCardName _xgetCardName fpc
;         buffer -> R10,R11
	.even
_xgetCardName:
	st -y,R10
	st -y,R11
	movw R10,R16
	.dbline -1
	.dbline 1772
; }
; 
; StringParam featureStringParam =
; {
;    "",                  // default value
;    10,                  // maximum length
;    getFeatureName,      // get function
;    NULL,                // set function
;    NULL                 // constraint
; };
; 
; Param featureParam =
; {
;    "Feature",           // name
;    OID_FEATURENAME,     // oid
;    EETAG_NONE,          // tag
;    ACCESS_READWRITE,    // access
;    PRECISION_NONE,      // precision
;    WIDGET_NONE,         // widget
;    &stringParamType,    // type
;    &featureStringParam    // type-specific content
; };
; 
; //===========================================================================//
; // password to enable debug menu
; static char cardName[20];
; static char* xgetCardName(char* buffer)
; {
	.dbline 1773
;    strcpy(buffer, cardName);
	ldi R18,<_cardName
	ldi R19,>_cardName
	movw R16,R10
	xcall _strcpy
	.dbline 1774
;    return buffer;
	movw R16,R10
	.dbline -2
L251:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r buffer 10 pc
	.dbend
	.dbfunc s xsetCardName _xsetCardName fV
;         buffer -> R10,R11
	.even
_xsetCardName:
	st -y,R10
	st -y,R11
	movw R10,R16
	.dbline -1
	.dbline 1777
; }
; static void xsetCardName(char* buffer)
; {
	.dbline 1778
;    strcpy(cardName, buffer);
	movw R18,R10
	ldi R16,<_cardName
	ldi R17,>_cardName
	xcall _strcpy
	.dbline -2
L252:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r buffer 10 pc
	.dbend
	.area lit(rom, con, rel)
_floatHeaderStringParam:
	.word L253
	.byte 20
	.word 0
	.word 0
	.word 0
	.dbsym s floatHeaderStringParam _floatHeaderStringParam kS[sStringParam]
_floatHeaderParam::
	.word L254
	.word 1328
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 10
	.word _stringParamType
	.word _floatHeaderStringParam
	.dbsym e floatHeaderParam _floatHeaderParam kS[sParam]
_intHeaderStringParam:
	.word L255
	.byte 20
	.word 0
	.word 0
	.word 0
	.dbsym s intHeaderStringParam _intHeaderStringParam kS[sStringParam]
_intHeaderParam::
	.word L256
	.word 1329
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 10
	.word _stringParamType
	.word _intHeaderStringParam
	.dbsym e intHeaderParam _intHeaderParam kS[sParam]
_ipHeaderStringParam:
	.word L257
	.byte 20
	.word 0
	.word 0
	.word 0
	.dbsym s ipHeaderStringParam _ipHeaderStringParam kS[sStringParam]
_ipHeaderParam::
	.word L258
	.word 1330
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 10
	.word _stringParamType
	.word _ipHeaderStringParam
	.dbsym e ipHeaderParam _ipHeaderParam kS[sParam]
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
_azimuth:
	.blkb 4
	.area idata
	.word 0x0,0x0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
	.dbsym s azimuth _azimuth D
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
	.dbfunc s getAzimuth _getAzimuth fD
	.even
_getAzimuth:
	.dbline -1
	.dbline 1856
; }
; 
; //===========================================================================//
; // params for the numeric page
; 
; //===========================================================================//
; // header for the float params
; static StringParam floatHeaderStringParam =
; {
;    "Float Variables",   // default value
;    20,                  // maximum length
;    NULL,                // get function
;    NULL,                // set function
;    NULL                 // constraint
; };
; 
; Param floatHeaderParam =
; {
;    "FPH",               // name
;    OID_FLOAT_HEADER,    // oid
;    EETAG_NONE,          // tag
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_TITLE_HEADER, // widget
;    &stringParamType,    // type
;    &floatHeaderStringParam  // type-specific content
; };
; 
; //===========================================================================//
; // header for the int params
; static StringParam intHeaderStringParam =
; {
;    "Integer Variables", // default value
;    20,                  // maximum length
;    NULL,                // get function
;    NULL,                // set function
;    NULL                 // constraint
; };
; 
; Param intHeaderParam =
; {
;    "IntH",              // name
;    OID_INT_HEADER,      // oid
;    EETAG_NONE,          // tag
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_TITLE_HEADER, // widget
;    &stringParamType,    // type
;    &intHeaderStringParam  // type-specific content
; };
; 
; //===========================================================================//
; // header for the special int params (IP address)
; static StringParam ipHeaderStringParam =
; {
;    "Special Integers",  // default value
;    20,                  // maximum length
;    NULL,                // get function
;    NULL,                // set function
;    NULL                 // constraint
; };
; 
; Param ipHeaderParam =
; {
;    "IPH",               // name
;    OID_SPECIAL_HEADER,  // oid
;    EETAG_NONE,          // tag
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_TITLE_HEADER, // widget
;    &stringParamType,    // type
;    &ipHeaderStringParam  // type-specific content
; };
; 
; //===========================================================================//
; // float with horizontal slider
; static float azimuth = 0;
; static float getAzimuth(void) { return azimuth; }
	.dbline 1856
	lds R18,_azimuth+2
	lds R19,_azimuth+2+1
	lds R16,_azimuth
	lds R17,_azimuth+1
	.dbline -2
L259:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc s setAzimuth _setAzimuth fV
;            val -> y+0
	.even
_setAzimuth:
	xcall push_arg4
	.dbline -1
	.dbline 1857
; static void setAzimuth(float val) { azimuth = val; } 
	.dbline 1857
	ldd R2,y+0
	ldd R3,y+1
	ldd R4,y+2
	ldd R5,y+3
	sts _azimuth+1,R3
	sts _azimuth,R2
	sts _azimuth+2+1,R5
	sts _azimuth+2,R4
	.dbline -2
L260:
	.dbline 0 ; func end
	adiw R28,4
	ret
	.dbsym l val 0 D
	.dbend
	.area lit(rom, con, rel)
_floatHorzFloatParam::
	.word 0x0,0x0
	.word PL_getAzimuth
	.word PL_setAzimuth
	.word _fracRange
	.dbsym e floatHorzFloatParam _floatHorzFloatParam kS[sFloatParam]
_floatHorzParam::
	.word L261
	.word 1332
	.word 1332
	.word PL_parAccessReadWrite
	.byte 3
	.byte 3
	.word _floatParamType
	.word _floatHorzFloatParam
	.dbsym e floatHorzParam _floatHorzParam kS[sParam]
_floatHorzFloatParamExt::
	.word 0x0,0x0
	.word PL_getAzimuth
	.word PL_setAzimuth
	.word _extRange
	.dbsym e floatHorzFloatParamExt _floatHorzFloatParamExt kS[sFloatParam]
_floatHorzParamExt::
	.word L261
	.word 1332
	.word 1332
	.word PL_parAccessReadWrite
	.byte 1
	.byte 3
	.word _floatParamType
	.word _floatHorzFloatParamExt
	.dbsym e floatHorzParamExt _floatHorzParamExt kS[sParam]
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
	.dbfunc e trimAzimuth _trimAzimuth fV
	.even
_trimAzimuth::
	.dbline -1
	.dbline 1901
; FloatParam floatHorzFloatParam =
; {
;    0,                   // default value
;    getAzimuth,          // get function
;    setAzimuth,          // set function
;    &fracRange           // constraint
; };
; 
; Param floatHorzParam =
; {
;    "Azimuth",           // name
;    OID_FLOAT_HSLIDER,   // oid
;    OID_FLOAT_HSLIDER,   // tag
;    ACCESS_READWRITE,    // access
;    PRECISION_3,         // precision - single digit
;    WIDGET_HSLIDER,      // widget
;    &floatParamType,     // type
;    &floatHorzFloatParam      // type-specific content
; };
; 
; // alternate version with extended range
; FloatParam floatHorzFloatParamExt =
; {
;    0,                   // default value
;    getAzimuth,          // get function
;    setAzimuth,          // set function
;    &extRange            // constraint
; };
; 
; Param floatHorzParamExt =
; {
;    "Azimuth",           // name
;    OID_FLOAT_HSLIDER,   // oid
;    OID_FLOAT_HSLIDER,   // tag
;    ACCESS_READWRITE,    // access
;    PRECISION_1,         // precision - single digit
;    WIDGET_HSLIDER,      // widget
;    &floatParamType,     // type
;    &floatHorzFloatParamExt      // type-specific content
; };
; 
; // ensure the value is legal for the smaller azimuth range
; void trimAzimuth(void)
; {
	.dbline 1902
;    if (azimuth > 10)
	ldi R24,<_azimuth
	ldi R25,>_azimuth
	ldi R16,<L265
	ldi R17,>L265
	xcall elpm32
	st -y,R25
	st -y,R24
	xcall fpcmp1
	brge L263
X9:
	.dbline 1903
;    {
	.dbline 1904
;       defaultParamValue(OID_FLOAT_HSLIDER);
	ldi R16,1332
	ldi R17,5
	xcall _defaultParamValue
	.dbline 1905
;    }
L263:
	.dbline -2
L262:
	.dbline 0 ; func end
	ret
	.dbend
	.area lit(rom, con, rel)
_floatVertFloatParam::
	.word 0x0,0x0
	.word PL_getFrac
	.word PL_setElevation
	.word _fracRange
	.dbsym e floatVertFloatParam _floatVertFloatParam kS[sFloatParam]
_floatVertParam::
	.word L266
	.word 1333
	.word 1333
	.word PL_parAccessReadWrite
	.byte 3
	.byte 4
	.word _floatParamType
	.word _floatVertFloatParam
	.dbsym e floatVertParam _floatVertParam kS[sParam]
_floatVertParamAlt::
	.word L266
	.word 1333
	.word 1333
	.word PL_parAccessReadWrite
	.byte 1
	.byte 3
	.word _floatParamType
	.word _floatVertFloatParam
	.dbsym e floatVertParamAlt _floatVertParamAlt kS[sParam]
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
_density:
	.blkb 4
	.area idata
	.word 0x0,0x0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
	.dbsym s density _density D
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
	.dbfunc s getDensity _getDensity fD
	.even
_getDensity:
	st -y,R10
	st -y,R11
	.dbline -1
	.dbline 1949
; }
; 
; //===========================================================================//
; // float with vertical slider
; //static float elevation = 0;
; //static float getElevation(void) { return elevation; }
; //static void setElevation(float val) { elevation = val; } 
; FloatParam floatVertFloatParam =
; {
;    0,                   // default value
;    getFrac, //getElevation,        // get function
;    setElevation,        // set function
;    &fracRange           // constraint
; };
; 
; Param floatVertParam =
; {
;    "Elevation",           // name
;    OID_FLOAT_VSLIDER,   // oid
;    OID_FLOAT_VSLIDER,   // tag
;    ACCESS_READWRITE,    // access
;    PRECISION_3,         // precision - single digit
;    WIDGET_VSLIDER,      // widget
;    &floatParamType,     // type
;    &floatVertFloatParam      // type-specific content
; };
; 
; // alternate version with horizontal slider
; Param floatVertParamAlt =
; {
;    "Elevation",           // name
;    OID_FLOAT_VSLIDER,   // oid
;    OID_FLOAT_VSLIDER,   // tag
;    ACCESS_READWRITE,    // access
;    PRECISION_1,         // precision - single digit
;    WIDGET_HSLIDER,      // widget
;    &floatParamType,     // type
;    &floatVertFloatParam      // type-specific content
; };
; 
; //===========================================================================//
; // float with spinner
; static float density = 0;
; static float getDensity(void) { return density; }
	.dbline 1949
	lds R18,_density+2
	lds R19,_density+2+1
	lds R16,_density
	lds R17,_density+1
	.dbline -2
L267:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbend
	.dbfunc s setDensity _setDensity fV
;            val -> y+0
	.even
_setDensity:
	xcall push_arg4
	.dbline -1
	.dbline 1950
; static void setDensity(float val) { density = val; } 
	.dbline 1950
	ldd R2,y+0
	ldd R3,y+1
	ldd R4,y+2
	ldd R5,y+3
	sts _density+1,R3
	sts _density,R2
	sts _density+2+1,R5
	sts _density+2,R4
	.dbline -2
L268:
	.dbline 0 ; func end
	adiw R28,4
	ret
	.dbsym l val 0 D
	.dbend
	.area lit(rom, con, rel)
_floatSpinFloatParam::
	.word 0x0,0x0
	.word PL_getDensity
	.word PL_setDensity
	.word _fracRange
	.dbsym e floatSpinFloatParam _floatSpinFloatParam kS[sFloatParam]
_floatSpinParam::
	.word L269
	.word 1334
	.word 1334
	.word PL_parAccessReadWrite
	.byte 1
	.byte 5
	.word _floatParamType
	.word _floatSpinFloatParam
	.dbsym e floatSpinParam _floatSpinParam kS[sParam]
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
_mass:
	.blkb 4
	.area idata
	.word 0x0,0x0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
	.dbsym s mass _mass D
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
	.dbfunc s getMass _getMass fD
	.even
_getMass:
	.dbline -1
	.dbline 1974
; FloatParam floatSpinFloatParam =
; {
;    0,                   // default value
;    getDensity,          // get function
;    setDensity,          // set function
;    &fracRange           // constraint
; };
; 
; Param floatSpinParam =
; {
;    "Density",           // name
;    OID_FLOAT_SPINNER,   // oid
;    OID_FLOAT_SPINNER,   // tag
;    ACCESS_READWRITE,    // access
;    PRECISION_1,         // precision - single digit
;    WIDGET_SPINNER,      // widget
;    &floatParamType,     // type
;    &floatSpinFloatParam  // type-specific content
; };
; 
; //===========================================================================//
; // float with entry field
; static float mass = 0;
; static float getMass(void) { return mass; }
	.dbline 1974
	lds R18,_mass+2
	lds R19,_mass+2+1
	lds R16,_mass
	lds R17,_mass+1
	.dbline -2
L270:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc s setMass _setMass fV
;            val -> y+0
	.even
_setMass:
	xcall push_arg4
	.dbline -1
	.dbline 1975
; static void setMass(float val) { mass = val; } 
	.dbline 1975
	ldd R2,y+0
	ldd R3,y+1
	ldd R4,y+2
	ldd R5,y+3
	sts _mass+1,R3
	sts _mass,R2
	sts _mass+2+1,R5
	sts _mass+2,R4
	.dbline -2
L271:
	.dbline 0 ; func end
	adiw R28,4
	ret
	.dbsym l val 0 D
	.dbend
	.area lit(rom, con, rel)
_floatTextFloatParam::
	.word 0x0,0x0
	.word PL_getMass
	.word PL_setMass
	.word 0
	.dbsym e floatTextFloatParam _floatTextFloatParam kS[sFloatParam]
_floatTextParam::
	.word L272
	.word 1331
	.word 1331
	.word PL_parAccessReadWrite
	.byte 1
	.byte 6
	.word _floatParamType
	.word _floatTextFloatParam
	.dbsym e floatTextParam _floatTextParam kS[sParam]
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
_vgain:
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
	.dbsym s vgain _vgain I
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
	.dbfunc s getVgain _getVgain fI
	.even
_getVgain:
	.dbline -1
	.dbline 1999
; FloatParam floatTextFloatParam =
; {
;    0,                   // default value
;    getMass,             // get function
;    setMass,             // set function
;    NULL                 // constraint
; };
; 
; Param floatTextParam =
; {
;    "Mass",              // name
;    OID_FLOAT_TEXTBOX,   // oid
;    OID_FLOAT_TEXTBOX,   // tag
;    ACCESS_READWRITE,    // access
;    PRECISION_1,         // precision - single digit
;    WIDGET_TEXTBOX,      // widget
;    &floatParamType,     // type
;    &floatTextFloatParam  // type-specific content
; };
; 
; //===========================================================================//
; // int with horizontal slider
; static int vgain = 0;
; static int getVgain(void) { return vgain; }
	.dbline 1999
	lds R16,_vgain
	lds R17,_vgain+1
	.dbline -2
L273:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc s setVgain _setVgain fV
;            val -> R16,R17
	.even
_setVgain:
	.dbline -1
	.dbline 2000
; static void setVgain(int val) { vgain = val; } 
	.dbline 2000
	sts _vgain+1,R17
	sts _vgain,R16
	.dbline -2
L274:
	.dbline 0 ; func end
	ret
	.dbsym r val 16 I
	.dbend
	.area lit(rom, con, rel)
_intHorzIntParam::
	.word 0
	.word PL_getVgain
	.word PL_setVgain
	.word _gainRangeExt
	.dbsym e intHorzIntParam _intHorzIntParam kS[sIntParam]
_intHorzParam::
	.word L275
	.word 1336
	.word 1336
	.word PL_parAccessReadWrite
	.byte 1
	.byte 3
	.word _intParamType
	.word _intHorzIntParam
	.dbsym e intHorzParam _intHorzParam kS[sParam]
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
_chGain:
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
	.dbsym s chGain _chGain I
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
	.dbfunc s getChGain _getChGain fI
	.even
_getChGain:
	.dbline -1
	.dbline 2024
; IntParam intHorzIntParam =
; {
;    0,                   // default value
;    getVgain,            // get function
;    setVgain,            // set function
;    &gainRangeExt        // constraint
; };
; 
; Param intHorzParam =
; {
;    "Video gain",        // name
;    OID_INT_HSLIDER,     // oid
;    OID_INT_HSLIDER,     // tag
;    ACCESS_READWRITE,    // access
;    PRECISION_1,         // precision - single digit
;    WIDGET_HSLIDER,      // widget
;    &intParamType,       // type
;    &intHorzIntParam     // type-specific content
; };
; 
; //===========================================================================//
; // int with vertical slider
; static int chGain = 0;
; static int getChGain(void) { return chGain; }
	.dbline 2024
	lds R16,_chGain
	lds R17,_chGain+1
	.dbline -2
L276:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc s setChGain _setChGain fV
;            val -> R10,R11
	.even
_setChGain:
	st -y,R10
	st -y,R11
	movw R10,R16
	.dbline -1
	.dbline 2026
; static void setChGain(int val)
; {
	.dbline 2027
;    chGain = val;
	sts _chGain+1,R11
	sts _chGain,R10
	.dbline 2028
;    reportParamValue(OID_INT_PROGRESS);
	ldi R16,1351
	ldi R17,5
	xcall _reportParamValue
	.dbline -2
L277:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r val 10 I
	.dbend
	.area lit(rom, con, rel)
_intVertIntParam::
	.word 0
	.word PL_getChGain
	.word PL_setChGain
	.word _gainRange
	.dbsym e intVertIntParam _intVertIntParam kS[sIntParam]
_intVertParam::
	.word L278
	.word 1337
	.word 1337
	.word PL_parAccessReadWrite
	.byte 1
	.byte 4
	.word _intParamType
	.word _intVertIntParam
	.dbsym e intVertParam _intVertParam kS[sParam]
_intVertParamAlt::
	.word L278
	.word 1337
	.word 1337
	.word PL_parAccessReadWrite
	.byte 1
	.byte 3
	.word _intParamType
	.word _intVertIntParam
	.dbsym e intVertParamAlt _intVertParamAlt kS[sParam]
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
_cbGain:
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
	.dbsym s cbGain _cbGain I
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
	.dbfunc s getCbGain _getCbGain fI
	.even
_getCbGain:
	.dbline -1
	.dbline 2066
; } 
; IntParam intVertIntParam =
; {
;    0,                   // default value
;    getChGain,           // get function
;    setChGain,           // set function
;    &gainRange           // constraint
; };
; 
; Param intVertParam =
; {
;    "Chroma Gain",       // name
;    OID_INT_VSLIDER,     // oid
;    OID_INT_VSLIDER,     // tag
;    ACCESS_READWRITE,    // access
;    PRECISION_1,         // precision - single digit
;    WIDGET_VSLIDER,      // widget
;    &intParamType,       // type
;    &intVertIntParam     // type-specific content
; };
; 
; // alternate version with horizontal slider
; Param intVertParamAlt =
; {
;    "Chroma Gain",       // name
;    OID_INT_VSLIDER,     // oid
;    OID_INT_VSLIDER,     // tag
;    ACCESS_READWRITE,    // access
;    PRECISION_1,         // precision - single digit
;    WIDGET_HSLIDER,      // widget
;    &intParamType,       // type
;    &intVertIntParam     // type-specific content
; };
; 
; //===========================================================================//
; // int with spinner
; static int cbGain = 0;
; static int getCbGain(void) { return cbGain; }
	.dbline 2066
	lds R16,_cbGain
	lds R17,_cbGain+1
	.dbline -2
L279:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc s setCbGain _setCbGain fV
;            val -> R16,R17
	.even
_setCbGain:
	.dbline -1
	.dbline 2067
; static void setCbGain(int val) { cbGain = val; } 
	.dbline 2067
	sts _cbGain+1,R17
	sts _cbGain,R16
	.dbline -2
L280:
	.dbline 0 ; func end
	ret
	.dbsym r val 16 I
	.dbend
	.area lit(rom, con, rel)
_intSpinIntParam::
	.word 0
	.word PL_getCbGain
	.word PL_setCbGain
	.word _gainRange
	.dbsym e intSpinIntParam _intSpinIntParam kS[sIntParam]
_intSpinParam::
	.word L281
	.word 1338
	.word 1338
	.word PL_parAccessReadWrite
	.byte 1
	.byte 5
	.word _intParamType
	.word _intSpinIntParam
	.dbsym e intSpinParam _intSpinParam kS[sParam]
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
_offset:
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
	.dbsym s offset _offset I
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
	.dbfunc s getOffset _getOffset fI
	.even
_getOffset:
	.dbline -1
	.dbline 2091
; IntParam intSpinIntParam =
; {
;    0,                  // default value
;    getCbGain,          // get function
;    setCbGain,          // set function
;    &gainRange          // constraint
; };
; 
; Param intSpinParam =
; {
;    "Cb Gain",           // name
;    OID_INT_SPINNER,     // oid
;    OID_INT_SPINNER,     // tag
;    ACCESS_READWRITE,    // access
;    PRECISION_1,         // precision - single digit
;    WIDGET_SPINNER,      // widget
;    &intParamType,       // type
;    &intSpinIntParam     // type-specific content
; };
; 
; //===========================================================================//
; // int with entry field
; static int offset = 0;
; static int getOffset(void) { return offset; }
	.dbline 2091
	lds R16,_offset
	lds R17,_offset+1
	.dbline -2
L282:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc s setOffset _setOffset fV
;            val -> R16,R17
	.even
_setOffset:
	.dbline -1
	.dbline 2092
; static void setOffset(int val) { offset = val; } 
	.dbline 2092
	sts _offset+1,R17
	sts _offset,R16
	.dbline -2
L283:
	.dbline 0 ; func end
	ret
	.dbsym r val 16 I
	.dbend
	.area lit(rom, con, rel)
_intTextIntParam::
	.word 0
	.word PL_getOffset
	.word PL_setOffset
	.word 0
	.dbsym e intTextIntParam _intTextIntParam kS[sIntParam]
_intTextParam::
	.word L284
	.word 1335
	.word 1335
	.word PL_parAccessReadWrite
	.byte 1
	.byte 6
	.word _intParamType
	.word _intTextIntParam
	.dbsym e intTextParam _intTextParam kS[sParam]
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
_ipaddress:
	.blkb 4
	.area idata
	.word 0,0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
	.dbsym s ipaddress _ipaddress L
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
	.dbfunc s getIpAddress _getIpAddress fL
	.even
_getIpAddress:
	.dbline -1
	.dbline 2116
; IntParam intTextIntParam =
; {
;    0,                   // default value
;    getOffset,           // get function
;    setOffset,           // set function
;    NULL                 // constraint
; };
; 
; Param intTextParam =
; {
;    "Black Offset",      // name
;    OID_INT_TEXTBOX,     // oid
;    OID_INT_TEXTBOX,     // tag
;    ACCESS_READWRITE,    // access
;    PRECISION_1,         // precision - single digit
;    WIDGET_TEXTBOX,      // widget
;    &intParamType,       // type
;    &intTextIntParam     // type-specific content
; };
; 
; //===========================================================================//
; // int with IP address
; static int32 ipaddress = 0;
; static int32 getIpAddress(void) { return ipaddress; }
	.dbline 2116
	lds R18,_ipaddress+2
	lds R19,_ipaddress+2+1
	lds R16,_ipaddress
	lds R17,_ipaddress+1
	.dbline -2
L285:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc s setIpAddress _setIpAddress fV
;            val -> y+0
	.even
_setIpAddress:
	xcall push_arg4
	.dbline -1
	.dbline 2117
; static void setIpAddress(int32 val) { ipaddress = val; } 
	.dbline 2117
	ldd R2,y+0
	ldd R3,y+1
	ldd R4,y+2
	ldd R5,y+3
	sts _ipaddress+1,R3
	sts _ipaddress,R2
	sts _ipaddress+2+1,R5
	sts _ipaddress+2,R4
	.dbline -2
L286:
	.dbline 0 ; func end
	adiw R28,4
	ret
	.dbsym l val 0 L
	.dbend
	.area lit(rom, con, rel)
_ipAddressIntParam::
	.word 0,0
	.word PL_getIpAddress
	.word PL_setIpAddress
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
	.dbsym e ipAddressIntParam _ipAddressIntParam kS[sInt32Param]
_ipAddressParam::
	.word L287
	.word 1339
	.word 1339
	.word PL_parAccessReadWrite
	.byte 0
	.byte 14
	.word _int32ParamType
	.word _ipAddressIntParam
	.dbsym e ipAddressParam _ipAddressParam kS[sParam]
_ipAddressRanges::
	.word 0,0
	.word 37888,30517
	.word 38528,152
	.dbsym e ipAddressRanges _ipAddressRanges A[12:3]kL
_ipAddressRangeConst::
	.word _int32RangeStepType
	.word 3
	.word _ipAddressRanges
	.dbsym e ipAddressRangeConst _ipAddressRangeConst kS[sInt32Constraint]
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
	.dbfunc s getOneIpAddress _getOneIpAddress fL
;             ix -> R16,R17
	.even
_getOneIpAddress:
	.dbline -1
	.dbline 2143
; Int32Param ipAddressIntParam =
; {
;    0,                   // default value
;    getIpAddress,        // get function
;    setIpAddress,        // set function
;    NULL                 // constraint
; };
; 
; Param ipAddressParam =
; {
;    "IP Address",        // name
;    OID_INT_ADDRESS,     // oid
;    OID_INT_ADDRESS,     // tag
;    ACCESS_READWRITE,    // access
;    PRECISION_NONE,      // precision - single digit  
;    WIDGET_IP_ADDRESS,   // widget
;    &int32ParamType,     // type
;    &ipAddressIntParam   // type-specific content
; };
; 
; const int32 ipAddressRanges [] = { 0, 2000000000, 10000000 };
;  
; Int32Constraint ipAddressRangeConst = MAKE_INT32_RANGE_STEP(ipAddressRanges);
; 
; static int32 ipaddresses[4];
; static int32 getOneIpAddress(int ix) { return ipaddresses[ix]; }
	.dbline 2143
	ldi R24,<_ipaddresses
	ldi R25,>_ipaddresses
	movw R30,R16
	lsl R30
	rol R31
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	ldd R16,z+0
	ldd R17,z+1
	ldd R18,z+2
	ldd R19,z+3
	.dbline -2
L288:
	.dbline 0 ; func end
	ret
	.dbsym r ix 16 I
	.dbend
	.dbfunc s setOneIpAddress _setOneIpAddress fV
;            val -> y+0
;             ix -> R16,R17
	.even
_setOneIpAddress:
	st -y,r19
	st -y,r18
	.dbline -1
	.dbline 2145
; static void setOneIpAddress(int ix, int32 val) 
; {
	.dbline 2146
;   if (ix < 4)
	cpi R16,4
	ldi R30,0
	cpc R17,R30
	brge L290
X10:
	.dbline 2147
;   {
	.dbline 2148
;      ipaddresses[ix] = val;
	ldi R24,<_ipaddresses
	ldi R25,>_ipaddresses
	movw R30,R16
	lsl R30
	rol R31
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	ldd R2,y+0
	ldd R3,y+1
	ldd R4,y+2
	ldd R5,y+3
	std z+0,R2
	std z+1,R3
	std z+2,R4
	std z+3,R5
	.dbline 2149
;   }
L290:
	.dbline -2
L289:
	.dbline 0 ; func end
	adiw R28,2
	ret
	.dbsym l val 0 L
	.dbsym r ix 16 I
	.dbend
	.area lit(rom, con, rel)
_ipAddressIntArray::
	.word 100,0
	.byte 4
	.word 0
	.word PL_getOneIpAddress
	.word PL_setOneIpAddress
	.word _ipAddressRangeConst
	.dbstruct 0 13 sInt32Array
	.dbfield 0 dval L
	.dbfield 4 length c
	.dbfield 5 getIndex pfI
	.dbfield 7 get pfL
	.dbfield 9 set pfV
	.dbfield 11 constraint pkS[sInt32Constraint]
	.dbend
	.dbsym e ipAddressIntArray _ipAddressIntArray kS[sInt32Array]
_ipAddressArrayParam::
	.word L292
	.word 1364
	.word 0
	.word PL_parAccessReadWrite
	.byte 0
	.byte 0
	.word _int32ArrayType
	.word _ipAddressIntArray
	.dbsym e ipAddressArrayParam _ipAddressArrayParam kS[sParam]
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
_transSelect:
	.blkb 1
	.area idata
	.byte 4
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
	.dbsym s transSelect _transSelect c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
	.dbfunc s setTransSelect _setTransSelect fV
;          trans -> R10
;             ix -> R10,R11
	.even
_setTransSelect:
	st -y,R10
	movw R10,R16
	.dbline -1
	.dbline 2183
; } 
; 
; Int32Array ipAddressIntArray =
; {
;    100,                  // default value
;    4,                    // number of elements
;    NULL,                 // get current Index
;    getOneIpAddress,      // get function
;    setOneIpAddress,      // set function
;    &ipAddressRangeConst  // constraint
; };
; 
; Param ipAddressArrayParam =
; {
;    "Int32 Array IP",         // name
;    OID_INT_ADDRESS_ARRAY,   // oid
;    EETAG_NONE,          // tag
;    ACCESS_READWRITE,     // access
;    PRECISION_NONE,      // precision - 
; //   WIDGET_IP_ADDRESS,   // widget
;    WIDGET_DEFAULT,   // widget
;    &int32ArrayType,     // type
;    &ipAddressIntArray   // type-specific content
; };
; 
; //===========================================================================//
; // array of buttons
; #define TRANS_SELECT    0
; #define TRANS_SELECTED  1
; #define TRANS_COUNT     4
; 
; static uint8 transSelect = TRANS_COUNT; 
; static void setTransSelect(int ix)
; {
	.dbline 2184
;    uint8 trans = (uint8) ix;
	.dbline 2185
;    if (transSelect != trans)
	lds R2,_transSelect
	cp R2,R10
	breq L294
X11:
	.dbline 2186
;    {
	.dbline 2187
;       transSelect = trans;
	sts _transSelect,R10
	.dbline 2188
;       reportParamValue(OID_TRANS_VIEW);
	ldi R16,1341
	ldi R17,5
	xcall _reportParamValue
	.dbline 2189
;    }
L294:
	.dbline -2
L293:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r trans 10 c
	.dbsym r ix 10 I
	.dbend
	.dbfunc s getTransVal _getTransVal fI
;             ix -> R16,R17
	.even
_getTransVal:
	.dbline -1
	.dbline 2192
; }
; static int getTransVal(int ix)
; {
	.dbline 2193
;    ix = 0;
	clr R16
	clr R17
	.dbline 2194
;    return TRANS_SELECT;
	.dbline -2
L296:
	.dbline 0 ; func end
	ret
	.dbsym r ix 16 I
	.dbend
	.dbfunc s setTransVal _setTransVal fV
;            val -> R20,R21
;             ix -> R10,R11
	.even
_setTransVal:
	xcall push_xgset300C
	movw R20,R18
	movw R10,R16
	.dbline -1
	.dbline 2197
; }
; static void setTransVal(int ix, int val)
; {
	.dbline 2198
;    if (val == TRANS_SELECTED)
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	brne L298
X12:
	.dbline 2199
;    {
	.dbline 2200
;       setTransSelect(ix);
	movw R16,R10
	xcall _setTransSelect
	.dbline 2201
;    }
L298:
	.dbline -2
L297:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r val 20 I
	.dbsym r ix 10 I
	.dbend
	.dbfunc s getTransView _getTransView fpc
;         buffer -> R10,R11
	.even
_getTransView:
	st -y,R10
	st -y,R11
	movw R10,R16
	sbiw R28,2
	.dbline -1
	.dbline 2204
; }
; static char* getTransView(char* buffer)
; {
	.dbline 2205
;    if (transSelect < TRANS_COUNT)
	lds R24,_transSelect
	cpi R24,4
	brsh L301
X13:
	.dbline 2206
;       csprintf(buffer, "Selected %d", transSelect + 1);
	clr R25
	adiw R24,1
	std y+1,R25
	std y+0,R24
	ldi R18,<L303
	ldi R19,>L303
	movw R16,R10
	xcall _csprintf
	xjmp L302
L301:
	.dbline 2208
;    else
;       csprintf(buffer, "Waiting...");
	ldi R18,<L304
	ldi R19,>L304
	movw R16,R10
	xcall _csprintf
L302:
	.dbline 2210
; 
;    return buffer; 
	movw R16,R10
	.dbline -2
L300:
	.dbline 0 ; func end
	adiw R28,2
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r buffer 10 pc
	.dbend
	.area lit(rom, con, rel)
_transValues::
	.word 0
	.word L305
	.word 1
	.word L306
	.dbsym e transValues _transValues A[8:2]kS[.2]
_transChoice::
	.word _intChoiceType
	.word 2
	.word _transValues
	.dbsym e transChoice _transChoice kS[sIntConstraint]
_transSelectIntArray::
	.word 0
	.byte 4
	.word 0
	.word PL_getTransVal
	.word PL_setTransVal
	.word _transChoice
	.dbsym e transSelectIntArray _transSelectIntArray kS[sIntArray]
_transSelectParam::
	.word L307
	.word 1340
	.word 0
	.word PL_parAccessReadWrite
	.byte 0
	.byte 11
	.word _intArrayType
	.word _transSelectIntArray
	.dbsym e transSelectParam _transSelectParam kS[sParam]
_transViewStringParam:
	.word L5
	.byte 16
	.word PL_getTransView
	.word 0
	.word 0
	.dbsym s transViewStringParam _transViewStringParam kS[sStringParam]
_transViewParam::
	.word L308
	.word 1341
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 3
	.word _stringParamType
	.word _transViewStringParam
	.dbsym e transViewParam _transViewParam kS[sParam]
_menuValues:
	.word 0
	.word L309
	.word 1
	.word L310
	.word 2
	.word L311
	.word 3
	.word L312
	.dbsym s menuValues _menuValues A[16:4]kS[.2]
_menuChoice:
	.word _intChoiceType
	.word 4
	.word _menuValues
	.dbsym s menuChoice _menuChoice kS[sIntConstraint]
_menuSelectIntParam:
	.word 0
	.word PL_getMenuSelect
	.word PL_setMenuSelect
	.word _menuChoice
	.dbsym s menuSelectIntParam _menuSelectIntParam kS[sIntParam]
_menuSelectParam::
	.word L313
	.word 1342
	.word 1342
	.word PL_parAccessReadWrite
	.byte 0
	.byte 0
	.word _intParamType
	.word _menuSelectIntParam
	.dbsym e menuSelectParam _menuSelectParam kS[sParam]
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
_paramSelect:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
	.dbsym s paramSelect _paramSelect c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
	.dbfunc s getParamSelect _getParamSelect fI
	.even
_getParamSelect:
	.dbline -1
	.dbline 2303
; }
; 
; const NamedChoice transValues[] =
; {
;    {  TRANS_SELECT,   "Select" },
;    {  TRANS_SELECTED, "Selected" },
; };
; 
; IntConstraint transChoice = MAKE_INT_CHOICE(transValues);
; 
; IntArray transSelectIntArray =
; {
;    TRANS_SELECT,        // default value
;    TRANS_COUNT,         // number of elements
;    NULL,                // get current index
;    getTransVal,         // get function
;    setTransVal,         // set function
;    &transChoice         // constraint
; };
; 
; Param transSelectParam =
; {
;    "Transition",        // name
;    OID_TRANS_SELECT,    // oid
;    EETAG_NONE,          // tag
;    ACCESS_READWRITE,    // access
;    PRECISION_NONE,      // precision
;    WIDGET_BUTTON_PROMPT,// widget
;    &intArrayType,       // type
;    &transSelectIntArray // type-specific content
; };
; 
; //===========================================================================//
; // display the result
; static StringParam transViewStringParam =
; {
;    "n/a",                // default value
;    16,                   // maximum length
;    getTransView,         // get function
;    NULL,                 // set function
;    NULL                  // constraint
; };
; 
; Param transViewParam =
; {
;    "Result",            // name
;    OID_TRANS_VIEW,      // oid
;    EETAG_NONE,          // read only
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_TEXT_ENTRY,   // widget
;    &stringParamType,    // type
;    &transViewStringParam  // type-specific content
; };
; 
; //===========================================================================//
; // menu selection
; static const NamedChoice menuValues[] =
; {
;    {  MENU_SELECT_NORMAL,   "Normal" },
;    {  MENU_SELECT_NO_ARRAY, "No Arrays" },
;    {  MENU_SELECT_ADVANCED, "Advanced" },
;    {  MENU_SELECT_READONLY, "Read Only" },
; };
; 
; static IntConstraint menuChoice = MAKE_INT_CHOICE(menuValues);
; 
; static IntParam menuSelectIntParam =
; {
;    MENU_SELECT_NORMAL,  // default value
;    getMenuSelect,       // get function
;    setMenuSelect,       // set function
;    &menuChoice          // constraint
; };
; 
; Param menuSelectParam =
; {
;    "Menu Selection",    // name
;    OID_MENU_SELECT,     // oid
;    OID_MENU_SELECT,     // tag
;    ACCESS_READWRITE,    // access
;    PRECISION_NONE,      // precision
;    WIDGET_NONE,         // widget
;    &intParamType,       // type
;    &menuSelectIntParam  // type-specific content
; };
; 
; //===========================================================================//
; // param selection
; static uint8 paramSelect = PARAM_SELECT_NORMAL;
; 
; static int getParamSelect(void)
; {
	.dbline 2304
;    return paramSelect;
	lds R16,_paramSelect
	clr R17
	.dbline -2
L314:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc s setParamSelect _setParamSelect fV
;        setting -> R20
;          value -> R10,R11
	.even
_setParamSelect:
	st -y,R10
	st -y,R20
	movw R10,R16
	.dbline -1
	.dbline 2308
; }
; 
; static void setParamSelect(int value)
; {
	.dbline 2309
;    uint8 setting = (uint8) value;
	mov R20,R10
	.dbline 2310
;    if (setting < PARAM_SELECT_COUNT && setting != paramSelect)
	cpi R20,4
	brlo X22
	xjmp L316
X22:
X14:
	lds R2,_paramSelect
	cp R10,R2
	brne X23
	xjmp L316
X23:
X15:
	.dbline 2311
;    {
	.dbline 2313
;       // first make sure we have the correct table selected
;       selectParamTable(setting);
	mov R16,R20
	clr R17
	xcall _selectParamTable
	.dbline 2316
;       
;       // fire any traps required to revert from the old setting
;       if (paramSelect == PARAM_SELECT_ALTVIEW)
	lds R24,_paramSelect
	cpi R24,1
	brne L318
X16:
	.dbline 2317
;       {
	.dbline 2318
;          sendParamChangeTrap(OID_RADIO_HEADER,  OGP_PARAM_DESC_CHANGED);
	ldi R18,2
	ldi R16,1305
	ldi R17,5
	xcall _sendParamChangeTrap
	.dbline 2319
;          sendParamChangeTrap(OID_ARRAY_RADSRC,  OGP_PARAM_DESC_CHANGED);
	ldi R18,2
	ldi R16,1320
	ldi R17,5
	xcall _sendParamChangeTrap
	.dbline 2320
;          sendParamChangeTrap(OID_FLOAT_VSLIDER, OGP_PARAM_DESC_CHANGED);
	ldi R18,2
	ldi R16,1333
	ldi R17,5
	xcall _sendParamChangeTrap
	.dbline 2321
;          sendParamChangeTrap(OID_INT_VSLIDER,   OGP_PARAM_DESC_CHANGED);
	ldi R18,2
	ldi R16,1337
	ldi R17,5
	xcall _sendParamChangeTrap
	.dbline 2322
;       }
	xjmp L319
L318:
	.dbline 2323
;       else if (paramSelect == PARAM_SELECT_EXTENDED)
	lds R24,_paramSelect
	cpi R24,2
	brne L320
X17:
	.dbline 2324
;       {
	.dbline 2325
;          trimRadio();
	xcall _trimRadio
	.dbline 2326
;          trimAzimuth();
	xcall _trimAzimuth
	.dbline 2327
;          setVRadio(4);
	ldi R16,4
	ldi R17,0
	xcall _setVRadio
	.dbline 2328
;          sendParamChangeTrap(OID_OUT_SELECT,    OGP_PARAM_DESC_CHANGED);
	ldi R18,2
	ldi R16,1303
	ldi R17,5
	xcall _sendParamChangeTrap
	.dbline 2329
;          sendParamChangeTrap(OID_CHOICE_RADIOV, OGP_PARAM_DESC_CHANGED);
	ldi R18,2
	ldi R16,1314
	ldi R17,5
	xcall _sendParamChangeTrap
	.dbline 2330
;          sendParamChangeTrap(OID_FLOAT_HSLIDER, OGP_PARAM_DESC_CHANGED);
	ldi R18,2
	ldi R16,1332
	ldi R17,5
	xcall _sendParamChangeTrap
	.dbline 2331
;       }
	xjmp L321
L320:
	.dbline 2332
;       else if (paramSelect == PARAM_SELECT_READONLY)
	lds R24,_paramSelect
	cpi R24,3
	brne L322
X18:
	.dbline 2333
;       {
	.dbline 2334
;          sendParamChangeTrap(OID_CHOICE_COMBO, OGP_PARAM_ACCESS_READWRITE);
	ldi R18,1
	ldi R16,1312
	ldi R17,5
	xcall _sendParamChangeTrap
	.dbline 2335
;          sendParamChangeTrap(OID_ARRAY_DELAY,  OGP_PARAM_ACCESS_READWRITE);
	ldi R18,1
	ldi R16,1299
	ldi R17,5
	xcall _sendParamChangeTrap
	.dbline 2336
;          sendParamChangeTrap(OID_ARRAY_SOURCE, OGP_PARAM_ACCESS_READWRITE);
	ldi R18,1
	ldi R16,1298
	ldi R17,5
	xcall _sendParamChangeTrap
	.dbline 2337
;          sendParamChangeTrap(OID_ARRAY_INVERT, OGP_PARAM_ACCESS_READWRITE);
	ldi R18,1
	ldi R16,1301
	ldi R17,5
	xcall _sendParamChangeTrap
	.dbline 2338
;       }
L322:
L321:
L319:
	.dbline 2340
; 
;       paramSelect = setting;
	sts _paramSelect,R20
	.dbline 2343
; 
;       // fire any traps required to change to the new setting
;       if (paramSelect == PARAM_SELECT_ALTVIEW)
	cpi R20,1
	brne L324
X19:
	.dbline 2344
;       {
	.dbline 2345
;          sendParamChangeTrap(OID_RADIO_HEADER,  OGP_PARAM_DESC_CHANGED);
	ldi R18,2
	ldi R16,1305
	ldi R17,5
	xcall _sendParamChangeTrap
	.dbline 2346
;          sendParamChangeTrap(OID_ARRAY_RADSRC,  OGP_PARAM_DESC_CHANGED);
	ldi R18,2
	ldi R16,1320
	ldi R17,5
	xcall _sendParamChangeTrap
	.dbline 2347
;          sendParamChangeTrap(OID_FLOAT_VSLIDER, OGP_PARAM_DESC_CHANGED);
	ldi R18,2
	ldi R16,1333
	ldi R17,5
	xcall _sendParamChangeTrap
	.dbline 2348
;          sendParamChangeTrap(OID_INT_VSLIDER,   OGP_PARAM_DESC_CHANGED);
	ldi R18,2
	ldi R16,1337
	ldi R17,5
	xcall _sendParamChangeTrap
	.dbline 2349
;       }
	xjmp L325
L324:
	.dbline 2350
;       else if (paramSelect == PARAM_SELECT_EXTENDED)
	lds R24,_paramSelect
	cpi R24,2
	brne L326
X20:
	.dbline 2351
;       {
	.dbline 2352
;          setVRadio(7);
	ldi R16,7
	ldi R17,0
	xcall _setVRadio
	.dbline 2353
;          sendParamChangeTrap(OID_OUT_SELECT,    OGP_PARAM_DESC_CHANGED);
	ldi R18,2
	ldi R16,1303
	ldi R17,5
	xcall _sendParamChangeTrap
	.dbline 2354
;          sendParamChangeTrap(OID_CHOICE_RADIOV, OGP_PARAM_DESC_CHANGED);
	ldi R18,2
	ldi R16,1314
	ldi R17,5
	xcall _sendParamChangeTrap
	.dbline 2355
;          sendParamChangeTrap(OID_FLOAT_HSLIDER, OGP_PARAM_DESC_CHANGED);
	ldi R18,2
	ldi R16,1332
	ldi R17,5
	xcall _sendParamChangeTrap
	.dbline 2356
;       }
	xjmp L327
L326:
	.dbline 2357
;       else if (paramSelect == PARAM_SELECT_READONLY)
	lds R24,_paramSelect
	cpi R24,3
	brne L328
X21:
	.dbline 2358
;       {
	.dbline 2359
;          sendParamChangeTrap(OID_CHOICE_COMBO, OGP_PARAM_ACCESS_READONLY);
	clr R18
	ldi R16,1312
	ldi R17,5
	xcall _sendParamChangeTrap
	.dbline 2360
;          sendParamChangeTrap(OID_ARRAY_DELAY,  OGP_PARAM_ACCESS_READONLY);
	clr R18
	ldi R16,1299
	ldi R17,5
	xcall _sendParamChangeTrap
	.dbline 2361
;          sendParamChangeTrap(OID_ARRAY_SOURCE, OGP_PARAM_ACCESS_READONLY);
	clr R18
	ldi R16,1298
	ldi R17,5
	xcall _sendParamChangeTrap
	.dbline 2362
;          sendParamChangeTrap(OID_ARRAY_INVERT, OGP_PARAM_ACCESS_READONLY);
	clr R18
	ldi R16,1301
	ldi R17,5
	xcall _sendParamChangeTrap
	.dbline 2363
;       }
L328:
L327:
L325:
	.dbline 2364
;    }
L316:
	.dbline -2
L315:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r setting 20 c
	.dbsym r value 10 I
	.dbend
	.area lit(rom, con, rel)
_paramValues::
	.word 0
	.word L309
	.word 1
	.word L330
	.word 2
	.word L331
	.word 3
	.word L312
	.dbsym e paramValues _paramValues A[16:4]kS[.2]
_paramChoice::
	.word _intChoiceType
	.word 4
	.word _paramValues
	.dbsym e paramChoice _paramChoice kS[sIntConstraint]
_paramSelectIntParam::
	.word 0
	.word PL_getParamSelect
	.word PL_setParamSelect
	.word _paramChoice
	.dbsym e paramSelectIntParam _paramSelectIntParam kS[sIntParam]
_paramSelectParam::
	.word L332
	.word 1343
	.word 1343
	.word PL_parAccessReadWrite
	.byte 0
	.byte 0
	.word _intParamType
	.word _paramSelectIntParam
	.dbsym e paramSelectParam _paramSelectParam kS[sParam]
_labValues::
	.word 0
	.word L333
	.word 1
	.word L334
	.word 2
	.word L335
	.word 3
	.word L336
	.dbsym e labValues _labValues A[16:4]kS[.2]
_labChoice::
	.word _intChoiceType
	.word 4
	.word _labValues
	.dbsym e labChoice _labChoice kS[sIntConstraint]
_a1Values::
	.word 0
	.word L337
	.word 1
	.word L338
	.word 2
	.word L339
	.word 3
	.word L340
	.dbsym e a1Values _a1Values A[16:4]kS[.2]
_a1Choice::
	.word _intChoiceType
	.word 4
	.word _a1Values
	.dbsym e a1Choice _a1Choice kS[sIntConstraint]
_a2Values::
	.word 0
	.word L341
	.word 1
	.word L342
	.word 2
	.word L343
	.word 3
	.word L344
	.dbsym e a2Values _a2Values A[16:4]kS[.2]
_a2Choice::
	.word _intChoiceType
	.word 4
	.word _a2Values
	.dbsym e a2Choice _a2Choice kS[sIntConstraint]
_a3Values::
	.word 0
	.word L345
	.word 1
	.word L346
	.word 2
	.word L347
	.word 3
	.word L348
	.dbsym e a3Values _a3Values A[16:4]kS[.2]
_a3Choice::
	.word _intChoiceType
	.word 4
	.word _a3Values
	.dbsym e a3Choice _a3Choice kS[sIntConstraint]
_labIntArray::
	.word 0
	.byte 4
	.word 0
	.word PL_getChannelName
	.word 0
	.word _labChoice
	.dbsym e labIntArray _labIntArray kS[sIntArray]
_hlabHeaderParam::
	.word L349
	.word 1346
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 16
	.word _intArrayType
	.word _labIntArray
	.dbsym e hlabHeaderParam _hlabHeaderParam kS[sParam]
_vlabHeaderParam::
	.word L349
	.word 1347
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 15
	.word _intArrayType
	.word _labIntArray
	.dbsym e vlabHeaderParam _vlabHeaderParam kS[sParam]
_a1IntArray::
	.word 0
	.byte 4
	.word 0
	.word PL_getChannelName
	.word 0
	.word _a1Choice
	.dbsym e a1IntArray _a1IntArray kS[sIntArray]
_a1ArrayParam::
	.word L350
	.word 1348
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 1
	.word _intArrayType
	.word _a1IntArray
	.dbsym e a1ArrayParam _a1ArrayParam kS[sParam]
_a2IntArray::
	.word 0
	.byte 4
	.word 0
	.word PL_getChannelName
	.word 0
	.word _a2Choice
	.dbsym e a2IntArray _a2IntArray kS[sIntArray]
_a2ArrayParam::
	.word L351
	.word 1349
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 1
	.word _intArrayType
	.word _a2IntArray
	.dbsym e a2ArrayParam _a2ArrayParam kS[sParam]
_a3IntArray::
	.word 0
	.byte 4
	.word 0
	.word PL_getChannelName
	.word 0
	.word _a3Choice
	.dbsym e a3IntArray _a3IntArray kS[sIntArray]
_a3ArrayParam::
	.word L352
	.word 1350
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 1
	.word _intArrayType
	.word _a3IntArray
	.dbsym e a3ArrayParam _a3ArrayParam kS[sParam]
_tabhStringParam:
	.word L353
	.byte 12
	.word 0
	.word 0
	.word 0
	.dbsym s tabhStringParam _tabhStringParam kS[sStringParam]
_tabhParam::
	.word L128
	.word 1344
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 8
	.word _stringParamType
	.word _tabhStringParam
	.dbsym e tabhParam _tabhParam kS[sParam]
_tabvStringParam:
	.word L354
	.byte 12
	.word 0
	.word 0
	.word 0
	.dbsym s tabvStringParam _tabvStringParam kS[sStringParam]
_tabvParam::
	.word L134
	.word 1345
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 8
	.word _stringParamType
	.word _tabhStringParam
	.dbsym e tabvParam _tabvParam kS[sParam]
_floatProgFloatParam::
	.word 0x0,0x0
	.word PL_getFrac
	.word 0
	.word _fracRange
	.dbsym e floatProgFloatParam _floatProgFloatParam kS[sFloatParam]
_floatProgParam::
	.word L355
	.word 1352
	.word 0
	.word PL_parAccessReadOnly
	.byte 3
	.byte 17
	.word _floatParamType
	.word _floatProgFloatParam
	.dbsym e floatProgParam _floatProgParam kS[sParam]
_intProgIntParam::
	.word 0
	.word PL_getChGain
	.word 0
	.word 0
	.dbsym e intProgIntParam _intProgIntParam kS[sIntParam]
_intProgParam::
	.word L356
	.word 1351
	.word 0
	.word PL_parAccessReadOnly
	.byte 1
	.byte 17
	.word _intParamType
	.word _intProgIntParam
	.dbsym e intProgParam _intProgParam kS[sParam]
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
	.dbfunc s setIconText _setIconText fV
;          value -> R10,R11
	.even
_setIconText:
	st -y,R10
	st -y,R11
	movw R10,R16
	sbiw R28,2
	.dbline -1
	.dbline 2629
; }
; 
; const NamedChoice paramValues[] =
; {
;    {  PARAM_SELECT_NORMAL,    "Normal" },
;    {  PARAM_SELECT_ALTVIEW,   "Alternate View" },
;    {  PARAM_SELECT_EXTENDED,  "New Constraints" },
;    {  PARAM_SELECT_READONLY,  "Read Only" },
; };
; 
; IntConstraint paramChoice = MAKE_INT_CHOICE(paramValues);
; 
; IntParam paramSelectIntParam =
; {
;    PARAM_SELECT_NORMAL, // default value
;    getParamSelect,      // get function
;    setParamSelect,      // set function
;    &paramChoice         // constraint
; };
; 
; Param paramSelectParam =
; {
;    "Param Selection",   // name
;    OID_PARAM_SELECT,    // oid
;    OID_PARAM_SELECT,    // tag
;    ACCESS_READWRITE,    // access
;    PRECISION_NONE,      // precision
;    WIDGET_NONE,         // widget
;    &intParamType,       // type
;    &paramSelectIntParam // type-specific content
; };
; 
; //===========================================================================//
; // param selection
; 
; const NamedChoice labValues[] =
; {
;    {  0, "Header[0]" },
;    {  1, "Header[1]" },
;    {  2, "Header[2]" },
;    {  3, "Header[3]" },
; };
; 
; IntConstraint labChoice = MAKE_INT_CHOICE(labValues);
; 
; const NamedChoice a1Values[] =
; {
;    {  0, "Array1[0]" },
;    {  1, "Array1[1]" },
;    {  2, "Array1[2]" },
;    {  3, "Array1[3]" },
; };
; 
; IntConstraint a1Choice = MAKE_INT_CHOICE(a1Values);
; 
; const NamedChoice a2Values[] =
; {
;    {  0, "Array2[0]" },
;    {  1, "Array2[1]" },
;    {  2, "Array2[2]" },
;    {  3, "Array2[3]" },
; };
; 
; IntConstraint a2Choice = MAKE_INT_CHOICE(a2Values);
; 
; const NamedChoice a3Values[] =
; {
;    {  0, "Array3[0]" },
;    {  1, "Array3[1]" },
;    {  2, "Array3[2]" },
;    {  3, "Array3[3]" },
; };
; 
; IntConstraint a3Choice = MAKE_INT_CHOICE(a3Values);
; 
; IntArray labIntArray =
; {
;    0,                   // default value
;    4,                   // number of elements
;    NULL,                // get current index
;    getChannelName,      // get function
;    NULL,                // set function
;    &labChoice           // constraint
; };
; 
; Param hlabHeaderParam =
; {
;    "Header Name",       // name
;    OID_ARRAY_LAB_H,     // oid
;    EETAG_NONE,          // tag
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_ARRAY_HEADER_HORIZONTAL, // widget
;    &intArrayType,       // type
;    &labIntArray         // type-specific content
; };
; 
; Param vlabHeaderParam =
; {
;    "Header Name",       // name
;    OID_ARRAY_LAB_V,     // oid
;    EETAG_NONE,          // tag
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_ARRAY_HEADER_VERTICAL, // widget
;    &intArrayType,       // type
;    &labIntArray         // type-specific content
; };
; 
; IntArray a1IntArray =
; {
;    0,                   // default value
;    4,                   // number of elements
;    NULL,                // get current index
;    getChannelName,      // get function
;    NULL,                // set function
;    &a1Choice            // constraint
; };
; 
; Param a1ArrayParam =
; {
;    "Array1 Name",       // name
;    OID_ARRAY_ONE,       // oid
;    EETAG_NONE,          // tag
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_TEXT_DISPLAY, // widget
;    &intArrayType,       // type
;    &a1IntArray         // type-specific content
; };
; 
; IntArray a2IntArray =
; {
;    0,                   // default value
;    4,                   // number of elements
;    NULL,                // get current index
;    getChannelName,      // get function
;    NULL,                // set function
;    &a2Choice            // constraint
; };
; 
; Param a2ArrayParam =
; {
;    "Array2 Name",       // name
;    OID_ARRAY_TWO,       // oid
;    EETAG_NONE,          // tag
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_TEXT_DISPLAY, // widget
;    &intArrayType,       // type
;    &a2IntArray         // type-specific content
; };
; 
; IntArray a3IntArray =
; {
;    0,                   // default value
;    4,                   // number of elements
;    NULL,                // get current index
;    getChannelName,      // get function
;    NULL,                // set function
;    &a3Choice            // constraint
; };
; 
; Param a3ArrayParam =
; {
;    "Array3 Name",       // name
;    OID_ARRAY_THREE,     // oid
;    EETAG_NONE,          // tag
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_TEXT_DISPLAY, // widget
;    &intArrayType,       // type
;    &a3IntArray         // type-specific content
; };
; 
; static StringParam tabhStringParam =
; {
;    "Horz",              // default value
;    12,                  // maximum length
;    NULL,                // get function
;    NULL,                // set function
;    NULL                 // constraint
; };
; 
; Param tabhParam =
; {
;    "H-Tab",             // name
;    OID_ARRAY_TAB_H,     // oid
;    EETAG_NONE,          // tag
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_PAGE_TAB,     // widget
;    &stringParamType,    // type
;    &tabhStringParam     // type-specific content
; };
; 
; static StringParam tabvStringParam =
; {
;    "Vert",              // default value
;    12,                  // maximum length
;    NULL,                // get function
;    NULL,                // set function
;    NULL                 // constraint
; };
; 
; Param tabvParam =
; {
;    "V-Tab",             // name
;    OID_ARRAY_TAB_V,     // oid
;    EETAG_NONE,          // tag
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_PAGE_TAB,     // widget
;    &stringParamType,    // type
;    &tabhStringParam     // type-specific content
; };
; 
; //===========================================================================//
; // progress bars
; FloatParam floatProgFloatParam =
; {
;    0,                   // default value
;    getFrac,             // get function
;    NULL,                // set function
;    &fracRange           // constraint
; };
; 
; Param floatProgParam =
; {
;    "Overall Rating",    // name
;    OID_FLOAT_PROGRESS,  // oid
;    EETAG_NONE,          // tag
;    ACCESS_READONLY,     // access
;    PRECISION_3,         // precision - single digit
;    WIDGET_PROGRESS_BAR, // widget
;    &floatParamType,     // type
;    &floatProgFloatParam      // type-specific content
; };
; 
; IntParam intProgIntParam =
; {
;    0,                   // default value
;    getChGain,           // get function
;    NULL,                // set function
;    NULL                 // constraint
; };
; 
; Param intProgParam =
; {
;    "Upload Progress",   // name
;    OID_INT_PROGRESS,    // oid
;    EETAG_NONE,          // tag
;    ACCESS_READONLY,     // access
;    PRECISION_1,         // precision - single digit
;    WIDGET_PROGRESS_BAR, // widget
;    &intParamType,       // type
;    &intProgIntParam     // type-specific content
; };
; 
; //===========================================================================//
; // allow user to enter text for the icon display
; #define MAX_ICON  32
; static char iconText[MAX_ICON + 1];
; static void setIconText(char* value)
; {
	.dbline 2630
;    strncpy(iconText, value, MAX_ICON);
	ldi R24,32
	ldi R25,0
	std y+1,R25
	std y+0,R24
	movw R18,R10
	ldi R16,<_iconText
	ldi R17,>_iconText
	xcall _strncpy
	.dbline 2631
;    iconText[MAX_ICON] = 0;
	clr R2
	sts _iconText+32,R2
	.dbline 2632
;    reportParamValue(OID_ICON_DISPLAY);
	ldi R16,1353
	ldi R17,5
	xcall _reportParamValue
	.dbline -2
L357:
	.dbline 0 ; func end
	adiw R28,2
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r value 10 pc
	.dbend
	.dbfunc s getIconText _getIconText fpc
;         buffer -> R10,R11
	.even
_getIconText:
	st -y,R10
	st -y,R11
	movw R10,R16
	.dbline -1
	.dbline 2636
; }
; 
; static char* getIconText(char* buffer)
; {
	.dbline 2637
;    strcpy(buffer, iconText);
	ldi R18,<_iconText
	ldi R19,>_iconText
	movw R16,R10
	xcall _strcpy
	.dbline 2638
;    return buffer;
	movw R16,R10
	.dbline -2
L359:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r buffer 10 pc
	.dbend
	.area lit(rom, con, rel)
_iconSourceStringParam:
	.word L360
	.byte 32
	.word PL_getIconText
	.word PL_setIconText
	.word 0
	.dbsym s iconSourceStringParam _iconSourceStringParam kS[sStringParam]
_iconSourceParam::
	.word L361
	.word 1355
	.word 0
	.word PL_parAccessReadWrite
	.byte 0
	.byte 0
	.word _stringParamType
	.word _iconSourceStringParam
	.dbsym e iconSourceParam _iconSourceParam kS[sParam]
_iconStringParam:
	.word L244
	.byte 32
	.word PL_getIconText
	.word 0
	.word 0
	.dbsym s iconStringParam _iconStringParam kS[sStringParam]
_iconParam::
	.word L362
	.word 1353
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 12
	.word _stringParamType
	.word _iconStringParam
	.dbsym e iconParam _iconParam kS[sParam]
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
	.dbfunc s setRichText _setRichText fV
;          value -> R10,R11
	.even
_setRichText:
	st -y,R10
	st -y,R11
	movw R10,R16
	sbiw R28,2
	.dbline -1
	.dbline 2690
; }
; 
; static StringParam iconSourceStringParam =
; {
;    "Royal Blue <#3F3FFF>",
;    MAX_ICON,               // maximum length
;    getIconText,            // get function
;    setIconText,            // set function
;    NULL                    // constraint
; };
; 
; Param iconSourceParam =
; {
;    "Icon Text",            // name
;    OID_ICON_SOURCE,        // oid
;    EETAG_NONE,             // read only
;    ACCESS_READWRITE,       // access
;    PRECISION_NONE,         // precision
;    WIDGET_NONE,            // widget
;    &stringParamType,       // type
;    &iconSourceStringParam  // type-specific content
; };
; 
; //===========================================================================//
; // display a color icon
; static StringParam iconStringParam =
; {
;    "",                     // default value
;    MAX_ICON,               // maximum length
;    getIconText,            // get function
;    NULL,                   // set function
;    NULL                    // constraint
; };
; 
; Param iconParam =
; {
;    "Color Fill",        // name
;    OID_ICON_DISPLAY,    // oid
;    EETAG_NONE,          // read only
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_ICON_DISPLAY, // widget
;    &stringParamType,    // type
;    &iconStringParam     // type-specific content
; };
; 
; //===========================================================================//
; // allow user to enter text for the rich label
; #define MAX_LABEL  50            // reserve the memory
; static char richText[MAX_LABEL + 1];
; static void setRichText(char* value)
; {
	.dbline 2691
;    strncpy(richText, value, MAX_LABEL);
	ldi R24,50
	ldi R25,0
	std y+1,R25
	std y+0,R24
	movw R18,R10
	ldi R16,<_richText
	ldi R17,>_richText
	xcall _strncpy
	.dbline 2692
;    richText[MAX_LABEL] = 0;
	clr R2
	sts _richText+50,R2
	.dbline 2693
;    reportParamValue(OID_RICH_LABEL);
	ldi R16,1354
	ldi R17,5
	xcall _reportParamValue
	.dbline -2
L363:
	.dbline 0 ; func end
	adiw R28,2
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r value 10 pc
	.dbend
	.dbfunc s getRichText _getRichText fpc
;         buffer -> R10,R11
	.even
_getRichText:
	st -y,R10
	st -y,R11
	movw R10,R16
	.dbline -1
	.dbline 2697
; }
; 
; static char* getRichText(char* buffer)
; {
	.dbline 2698
;    strcpy(buffer, richText);
	ldi R18,<_richText
	ldi R19,>_richText
	movw R16,R10
	xcall _strcpy
	.dbline 2699
;    return buffer;
	movw R16,R10
	.dbline -2
L365:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r buffer 10 pc
	.dbend
	.area lit(rom, con, rel)
_richSourceStringParam:
	.word L244
	.byte 50
	.word PL_getRichText
	.word PL_setRichText
	.word 0
	.dbsym s richSourceStringParam _richSourceStringParam kS[sStringParam]
_richSourceParam::
	.word L366
	.word 1356
	.word 0
	.word PL_parAccessReadWrite
	.byte 0
	.byte 14
	.word _stringParamType
	.word _richSourceStringParam
	.dbsym e richSourceParam _richSourceParam kS[sParam]
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
	.dbfunc s setTextArea _setTextArea fV
;          value -> R10,R11
	.even
_setTextArea:
	st -y,R10
	st -y,R11
	movw R10,R16
	sbiw R28,2
	.dbline -1
	.dbline 2728
; }
; 
; static StringParam richSourceStringParam =
; {
;    "",
;    MAX_LABEL,              // maximum length
;    getRichText,            // get function
;    setRichText,            // set function
;    NULL                    // constraint
; };
; 
; Param richSourceParam =
; {
;    "Text Area",            // name
;    OID_RICH_SOURCE,        // oid
;    EETAG_NONE,             // read only
;    ACCESS_READWRITE,       // access
;    PRECISION_NONE,         // precision
;    WIDGET_TEXT_AREA,            // widget
;    &stringParamType,       // type
;    &richSourceStringParam  // type-specific content
; };
; 
; //===========================================================================//
; // allow user to enter text for the rich label
; #define MAX_TEXT_AREA  32
; static char textArea[MAX_TEXT_AREA + 1];
; static void setTextArea(char* value)
; {
	.dbline 2729
;    strncpy(textArea, value, MAX_TEXT_AREA);
	ldi R24,32
	ldi R25,0
	std y+1,R25
	std y+0,R24
	movw R18,R10
	ldi R16,<_textArea
	ldi R17,>_textArea
	xcall _strncpy
	.dbline 2730
;    textArea[MAX_TEXT_AREA] = 0;
	clr R2
	sts _textArea+32,R2
	.dbline 2731
;    reportParamValue(OID_TEXT_AREA_SOURCE);
	ldi R16,1363
	ldi R17,5
	xcall _reportParamValue
	.dbline -2
L367:
	.dbline 0 ; func end
	adiw R28,2
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r value 10 pc
	.dbend
	.dbfunc s getTextArea _getTextArea fpc
;         buffer -> R10,R11
	.even
_getTextArea:
	st -y,R10
	st -y,R11
	movw R10,R16
	.dbline -1
	.dbline 2735
; }
; 
; static char* getTextArea(char* buffer)
; {
	.dbline 2736
;    strcpy(buffer, textArea);
	ldi R18,<_textArea
	ldi R19,>_textArea
	movw R16,R10
	xcall _strcpy
	.dbline 2737
;    return buffer;
	movw R16,R10
	.dbline -2
L369:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r buffer 10 pc
	.dbend
	.area lit(rom, con, rel)
_textAreaSourceStringParam:
	.word L244
	.byte 32
	.word PL_getTextArea
	.word PL_setTextArea
	.word 0
	.dbsym s textAreaSourceStringParam _textAreaSourceStringParam kS[sStringParam]
_textAreaSourceParam::
	.word L370
	.word 1363
	.word 0
	.word PL_parAccessReadWrite
	.byte 0
	.byte 0
	.word _stringParamType
	.word _textAreaSourceStringParam
	.dbsym e textAreaSourceParam _textAreaSourceParam kS[sParam]
_richStringParam:
	.word L244
	.byte 240
	.word PL_getRichText
	.word 0
	.word 0
	.dbsym s richStringParam _richStringParam kS[sStringParam]
_richParam::
	.word L371
	.word 1354
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 13
	.word _stringParamType
	.word _richStringParam
	.dbsym e richParam _richParam kS[sParam]
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
	.dbfunc e getUploadUrl _getUploadUrl fpc
;         buffer -> R10,R11
	.even
_getUploadUrl::
	xcall push_xgset300C
	movw R10,R16
	sbiw R28,2
	.dbline -1
	.dbline 2788
; }
; 
; static StringParam textAreaSourceStringParam =
; {
;    "",
;    MAX_TEXT_AREA,          // maximum length
;    getTextArea,            // get function
;    setTextArea,            // set function
;    NULL                    // constraint
; };
; 
; Param textAreaSourceParam =
; {
;    "Rich Text",            // name
;    OID_TEXT_AREA_SOURCE,        // oid
;    EETAG_NONE,             // read only
;    ACCESS_READWRITE,       // access
;    PRECISION_NONE,         // precision
;    WIDGET_NONE,       // widget
;    &stringParamType,       // type
;    &textAreaSourceStringParam  // type-specific content
; };
; 
; //===========================================================================//
; // display a formatted label
; static StringParam richStringParam =
; {
;    "",
;    240,                    // maximum length
;    getRichText,            // get function
;    NULL,                   // set function
;    NULL                    // constraint
; };
; 
; Param richParam =
; {
;    "QA Status",         // name
;    OID_RICH_LABEL,      // oid
;    EETAG_NONE,          // read only
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_RICH_LABEL,   // widget
;    &stringParamType,    // type
;    &richStringParam     // type-specific content
; };
; 
; //===========================================================================//
; // provide an upload url
; /** return the product name to be reported */
; char* getUploadUrl(char* buffer)
; {
	.dbline 2789
;    csprintf(buffer, "%S", checker ? "" : "Disabled" ); 
	lds R2,_checker
	lds R3,_checker+1
	tst R2
	brne X24
	tst R3
	breq L375
X24:
	ldi R20,<L244
	ldi R21,>L244
	xjmp L376
L375:
	ldi R20,<L374
	ldi R21,>L374
L376:
	std y+1,R21
	std y+0,R20
	ldi R18,<L373
	ldi R19,>L373
	movw R16,R10
	xcall _csprintf
	.dbline 2790
;    return buffer;
	movw R16,R10
	.dbline -2
L372:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgset300C
	.dbsym r buffer 10 pc
	.dbend
	.area lit(rom, con, rel)
_urlStringParam:
	.word L244
	.byte 24
	.word PL_getUploadUrl
	.word 0
	.word 0
	.dbsym s urlStringParam _urlStringParam kS[sStringParam]
_urlParam::
	.word L362
	.word 65282
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 0
	.word _stringParamType
	.word _urlStringParam
	.dbsym e urlParam _urlParam kS[sParam]
_doorValues::
	.word 1
	.word L377
	.word 2
	.word L378
	.dbsym e doorValues _doorValues A[8:2]kS[.2]
_doorTable:
	.word _intChoiceType
	.word 2
	.word _doorValues
	.dbsym s doorTable _doorTable kS[sIntConstraint]
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
_fanDoorState:
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
	.dbsym s fanDoorState _fanDoorState I
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
	.dbfunc s getFanDoorState _getFanDoorState fI
	.even
_getFanDoorState:
	.dbline -1
	.dbline 2827
; }
; 
; static StringParam urlStringParam =
; {
;    "",                     // default value
;    24,                     // maximum length
;    getUploadUrl,           // get function
;    NULL,                   // set function
;    NULL                    // constraint
; };
; 
; Param urlParam =
; {
;    "Color Fill",        // name
;    OID_UPLOAD_URL,      // oid
;    EETAG_NONE,          // read only
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_NONE,         // widget
;    &stringParamType,    // type
;    &urlStringParam      // type-specific content
; };
; 
; //===========================================================================//
; // fan door param
; const NamedChoice doorValues[] =
; {
;    { FAN_DOOR_CLOSED, "Closed" },
;    { FAN_DOOR_OPEN,   "Open" }
; };
; 
; static IntConstraint doorTable = MAKE_INT_CHOICE(doorValues);
; 
; static int fanDoorState = 0;
; 
; static int getFanDoorState (void)
; {
	.dbline 2828
;    return fanDoorState;
	lds R16,_fanDoorState
	lds R17,_fanDoorState+1
	.dbline -2
L379:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setFanDoorState _setFanDoorState fV
;          state -> R10,R11
	.even
_setFanDoorState::
	st -y,R10
	st -y,R11
	movw R10,R16
	.dbline -1
	.dbline 2832
; }
; 
; void setFanDoorState (int state)
; {
	.dbline 2833
;    if (fanDoorState != state)
	lds R2,_fanDoorState
	lds R3,_fanDoorState+1
	cp R2,R10
	cpc R3,R11
	breq L381
X25:
	.dbline 2834
;    {
	.dbline 2835
;       fanDoorState = state;
	sts _fanDoorState+1,R11
	sts _fanDoorState,R10
	.dbline 2836
;       reportParamValue(OID_FAN_DOOR);	  
	ldi R16,1358
	ldi R17,5
	xcall _reportParamValue
	.dbline 2837
;    }
L381:
	.dbline -2
L380:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r state 10 I
	.dbend
	.area lit(rom, con, rel)
_fanDoorIntParam::
	.word 1
	.word PL_getFanDoorState
	.word 0
	.word _doorTable
	.dbsym e fanDoorIntParam _fanDoorIntParam kS[sIntParam]
_fanDoorParam::
	.word L383
	.word 1358
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 0
	.word _intParamType
	.word _fanDoorIntParam
	.dbsym e fanDoorParam _fanDoorParam kS[sParam]
_mainSWDownloadObj::
	.word 1365
	.word _fileDownloadObjectType
	.word 2
	.word 474
	.dbsym e mainSWDownloadObj _mainSWDownloadObj kS[sExternalObj]
_oidFileValues::
	.word 1365
	.word L384
	.dbsym e oidFileValues _oidFileValues A[4:1]kS[.2]
_oidFileTable:
	.word _intChoiceType
	.word 1
	.word _oidFileValues
	.dbsym s oidFileTable _oidFileTable kS[sIntConstraint]
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
	.dbfunc s getFileDownloadOid _getFileDownloadOid fI
	.even
_getFileDownloadOid:
	.dbline -1
	.dbline 2876
; }
; 
; 
; IntParam fanDoorIntParam =
; {
;    FAN_DOOR_CLOSED,     // default value
;    getFanDoorState,     // get function
;    NULL,                // set function
;    &doorTable           // constraint
; };
; 
; Param fanDoorParam =
; {
;    "Fan Door",          // name
;    OID_FAN_DOOR,        // oid
;    EETAG_NONE,          // tag
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_NONE,         // widget
;    &intParamType,       // type
;    &fanDoorIntParam     // type-specific content
; };
; 
; //===========================================================================//
; // file download param
; ExternalObj mainSWDownloadObj = MAKE_FILE_DOWNLOAD_OBJECT(OID_FILE_DOWNLOAD,\
; 2,(void*)0x1DA);
;                              
; const NamedChoice oidFileValues[] =
; {
;    { OID_FILE_DOWNLOAD, "main_software" },
; };
; 
; static IntConstraint oidFileTable = MAKE_INT_CHOICE(oidFileValues);
; 
; static int fileDownloadOid;
; 
; static int getFileDownloadOid (void)
; {
	.dbline 2877
;    return fileDownloadOid;
	lds R16,_fileDownloadOid
	lds R17,_fileDownloadOid+1
	.dbline -2
L385:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setFileDownloadOid _setFileDownloadOid fV
;            oid -> R16,R17
	.even
_setFileDownloadOid::
	.dbline -1
	.dbline 2881
; }
; 
; void setFileDownloadOid (int oid)
; {
	.dbline 2882
;    if (fileDownloadOid != oid)
	lds R2,_fileDownloadOid
	lds R3,_fileDownloadOid+1
	cp R2,R16
	cpc R3,R17
	breq L387
X26:
	.dbline 2883
;    {
	.dbline 2884
;       fileDownloadOid = oid;	  
	sts _fileDownloadOid+1,R17
	sts _fileDownloadOid,R16
	.dbline 2885
;    }
L387:
	.dbline -2
L386:
	.dbline 0 ; func end
	ret
	.dbsym r oid 16 I
	.dbend
	.area lit(rom, con, rel)
_fileDownloadIntParam::
	.word 1365
	.word PL_getFileDownloadOid
	.word PL_setFileDownloadOid
	.word _oidFileTable
	.dbsym e fileDownloadIntParam _fileDownloadIntParam kS[sIntParam]
_fileDownloadParam::
	.word L389
	.word 1365
	.word 0
	.word PL_parAccessReadWrite
	.byte 0
	.byte 18
	.word _intParamType
	.word _fileDownloadIntParam
	.dbsym e fileDownloadParam _fileDownloadParam kS[sParam]
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
	.dbfunc e getDataSafeSetDelay _getDataSafeSetDelay fI
	.even
_getDataSafeSetDelay::
	.dbline -1
	.dbline 2914
; }
; 
; 
; IntParam fileDownloadIntParam =
; {
;    OID_FILE_DOWNLOAD,     // default value
;    getFileDownloadOid,     // get function
;    setFileDownloadOid,  // set function
;    &oidFileTable           // constraint
; };
; 
; Param fileDownloadParam =
; {
;    "File Download",      // name
;    OID_FILE_DOWNLOAD,         // oid
;    EETAG_NONE,           // tag
;    ACCESS_READWRITE,     // access
;    PRECISION_NONE,       // precision
;    WIDGET_FILE_DOWNLOAD, // widget
;    &intParamType,        // type
;    &fileDownloadIntParam     // type-specific content
; };
; 
; //===========================================================================//
; // SET delay for Data Safe
; static int dataSafeSetDelay_i;
; 
; int getDataSafeSetDelay(void)
; {
	.dbline 2915
;    return dataSafeSetDelay_i;
	lds R16,_dataSafeSetDelay_i
	lds R17,_dataSafeSetDelay_i+1
	.dbline -2
L390:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setDataSafeSetDelay _setDataSafeSetDelay fV
;          val_i -> R16,R17
	.even
_setDataSafeSetDelay::
	.dbline -1
	.dbline 2919
; }
; 
; void setDataSafeSetDelay(int val_i)
; {
	.dbline 2920
;    dataSafeSetDelay_i = val_i;
	sts _dataSafeSetDelay_i+1,R17
	sts _dataSafeSetDelay_i,R16
	.dbline -2
L391:
	.dbline 0 ; func end
	ret
	.dbsym r val_i 16 I
	.dbend
	.area lit(rom, con, rel)
_setDelayVals::
	.word -1
	.word 2000
	.word 1
	.dbsym e setDelayVals _setDelayVals A[6:3]kI
_setDelayRange::
	.word _intRangeStepType
	.word 3
	.word _setDelayVals
	.dbsym e setDelayRange _setDelayRange kS[sIntConstraint]
_dataSafeSetDelayIntParam::
	.word 0
	.word PL_getDataSafeSetDelay
	.word PL_setDataSafeSetDelay
	.word _setDelayRange
	.dbsym e dataSafeSetDelayIntParam _dataSafeSetDelayIntParam kS[sIntParam]
_dataSafeSetDelayParam::
	.word L392
	.word 65286
	.word 65286
	.word PL_parAccessReadWrite
	.byte 0
	.byte 0
	.word _intParamType
	.word _dataSafeSetDelayIntParam
	.dbsym e dataSafeSetDelayParam _dataSafeSetDelayParam kS[sParam]
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
	.dbfunc e dataSafeSetStart _dataSafeSetStart fV
;          val_i -> R10,R11
	.even
_dataSafeSetStart::
	st -y,R10
	st -y,R11
	movw R10,R16
	.dbline -1
	.dbline 2949
; }
; 
; const int setDelayVals[] = { -1, 2000, 1 };
; IntConstraint setDelayRange = MAKE_INT_RANGE_STEP(setDelayVals);
; 
; IntParam dataSafeSetDelayIntParam =
; {
;    0,                   // default value
;    getDataSafeSetDelay, // get function
;    setDataSafeSetDelay, // set function
;    &setDelayRange       // constraint
; };
; 
; Param dataSafeSetDelayParam =
; {
;    "DataSafe SET Delay",          // name
;    OID_DATASAFE_SET_DELAY,        // oid
;    OID_DATASAFE_SET_DELAY,        // tag
;    ACCESS_READWRITE,              // access
;    PRECISION_NONE,                // precision
;    WIDGET_NONE,                   // widget
;    &intParamType,                 // type
;    &dataSafeSetDelayIntParam      // type-specific content
; };
; 
; //===========================================================================//
; // Data Safe START and STOP indicator
; void dataSafeSetStart(int val_i)
; {
	.dbline 2950
;    flagUnusedArgument(val_i);
	movw R16,R10
	xcall _flagUnusedArgument
	.dbline 2951
;    cprintf("Data-Safe SET starts at %dms\n", getTickCount());
	xcall _getTickCount
	movw R18,R16
	ldi R16,<L394
	ldi R17,>L394
	xcall _cprintf
	.dbline -2
L393:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r val_i 10 I
	.dbend
	.area lit(rom, con, rel)
_dataSafeSetStartIntParam::
	.word 0
	.word 0
	.word PL_dataSafeSetStart
	.word 0
	.dbsym e dataSafeSetStartIntParam _dataSafeSetStartIntParam kS[sIntParam]
_dataSafeSetStartParam::
	.word L244
	.word 65287
	.word 0
	.word PL_parAccessReadWrite
	.byte 0
	.byte 0
	.word _intParamType
	.word _dataSafeSetStartIntParam
	.dbsym e dataSafeSetStartParam _dataSafeSetStartParam kS[sParam]
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
	.dbfunc e dataSafeSetStop _dataSafeSetStop fV
;          val_i -> R10,R11
	.even
_dataSafeSetStop::
	st -y,R10
	st -y,R11
	movw R10,R16
	.dbline -1
	.dbline 2975
; }
; 
; IntParam dataSafeSetStartIntParam =
; {
;    0,                   // default value
;    NULL,                // get function
;    dataSafeSetStart,    // set function
;    NULL                 // constraint
; };
; 
; Param dataSafeSetStartParam =
; {
;    "",                            // name
;    OID_DATASAFE_SET_START,        // oid
;    EETAG_NONE,                    // no persistence
;    ACCESS_READWRITE,              // access
;    PRECISION_NONE,                // precision
;    WIDGET_NONE,                   // widget
;    &intParamType,                 // type
;    &dataSafeSetStartIntParam      // type-specific content
; };
; 
; void dataSafeSetStop(int val_i)
; {
	.dbline 2976
;    flagUnusedArgument(val_i);
	movw R16,R10
	xcall _flagUnusedArgument
	.dbline 2977
;    cprintf("Data-Safe SET stops at %dms\n", getTickCount());
	xcall _getTickCount
	movw R18,R16
	ldi R16,<L396
	ldi R17,>L396
	xcall _cprintf
	.dbline -2
L395:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r val_i 10 I
	.dbend
	.area lit(rom, con, rel)
_dataSafeSetStopIntParam::
	.word 0
	.word 0
	.word PL_dataSafeSetStop
	.word 0
	.dbsym e dataSafeSetStopIntParam _dataSafeSetStopIntParam kS[sIntParam]
_dataSafeSetStopParam::
	.word L244
	.word 65288
	.word 0
	.word PL_parAccessReadWrite
	.byte 0
	.byte 0
	.word _intParamType
	.word _dataSafeSetStopIntParam
	.dbsym e dataSafeSetStopParam _dataSafeSetStopParam kS[sParam]
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
	.dbfunc s getDataSafeSwVer _getDataSafeSwVer fpc
;         buffer -> R10,R11
	.even
_getDataSafeSwVer:
	st -y,R10
	st -y,R11
	movw R10,R16
	.dbline -1
	.dbline 3004
; }
; 
; IntParam dataSafeSetStopIntParam =
; {
;    0,                   // default value
;    NULL,                // get function
;    dataSafeSetStop,     // set function
;    NULL                 // constraint
; };
; 
; Param dataSafeSetStopParam =
; {
;    "",                            // name
;    OID_DATASAFE_SET_STOP,         // oid
;    EETAG_NONE,                    // no persistence
;    ACCESS_READWRITE,              // access
;    PRECISION_NONE,                // precision
;    WIDGET_NONE,                   // widget
;    &intParamType,                 // type
;    &dataSafeSetStopIntParam       // type-specific content
; };
; 
; //===========================================================================//
; // Data Safe Software Compatibility
; static char dataSafeSwVer_str[20];
; static char* getDataSafeSwVer(char* buffer)
; {
	.dbline 3005
;    strcpy(buffer, dataSafeSwVer_str);
	ldi R18,<_dataSafeSwVer_str
	ldi R19,>_dataSafeSwVer_str
	movw R16,R10
	xcall _strcpy
	.dbline 3006
;    return buffer;
	movw R16,R10
	.dbline -2
L397:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r buffer 10 pc
	.dbend
	.dbfunc s setDataSafeSwVer _setDataSafeSwVer fV
;         buffer -> R10,R11
	.even
_setDataSafeSwVer:
	st -y,R10
	st -y,R11
	movw R10,R16
	sbiw R28,2
	.dbline -1
	.dbline 3010
; }
; 
; static void setDataSafeSwVer(char* buffer)
; {
	.dbline 3011
;    strncpy (dataSafeSwVer_str, buffer, 19);
	ldi R24,19
	ldi R25,0
	std y+1,R25
	std y+0,R24
	movw R18,R10
	ldi R16,<_dataSafeSwVer_str
	ldi R17,>_dataSafeSwVer_str
	xcall _strncpy
	.dbline 3012
;    dataSafeSwVer_str[19] = 0;
	clr R2
	sts _dataSafeSwVer_str+19,R2
	.dbline -2
L398:
	.dbline 0 ; func end
	adiw R28,2
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r buffer 10 pc
	.dbend
	.area lit(rom, con, rel)
_dataSafeSwVerStringParam:
	.word L400
	.byte 20
	.word PL_getDataSafeSwVer
	.word PL_setDataSafeSwVer
	.word 0
	.dbsym s dataSafeSwVerStringParam _dataSafeSwVerStringParam kS[sStringParam]
_dataSafeSwVerParam::
	.word L401
	.word 65285
	.word 65285
	.word PL_parAccessReadWrite
	.byte 0
	.byte 0
	.word _stringParamType
	.word _dataSafeSwVerStringParam
	.dbsym e dataSafeSwVerParam _dataSafeSwVerParam kS[sParam]
_psbTestIntParam::
	.word 0
	.word PL_readPsbStatus
	.word 0
	.word 0
	.dbsym e psbTestIntParam _psbTestIntParam kS[sIntParam]
_psbTestParam::
	.word L402
	.word 1366
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 0
	.word _intParamType
	.word _psbTestIntParam
	.dbsym e psbTestParam _psbTestParam kS[sParam]
	.area bss(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\testparams.c
_dataSafeSwVer_str:
	.blkb 20
	.dbsym s dataSafeSwVer_str _dataSafeSwVer_str A[20:20]c
_dataSafeSetDelay_i:
	.blkb 2
	.dbsym s dataSafeSetDelay_i _dataSafeSetDelay_i I
_fileDownloadOid:
	.blkb 2
	.dbsym s fileDownloadOid _fileDownloadOid I
_textArea:
	.blkb 33
	.dbsym s textArea _textArea A[33:33]c
_richText:
	.blkb 51
	.dbsym s richText _richText A[51:51]c
_iconText:
	.blkb 33
	.dbsym s iconText _iconText A[33:33]c
_ipaddresses:
	.blkb 16
	.dbsym s ipaddresses _ipaddresses A[16:4]L
_cardName:
	.blkb 20
	.dbsym s cardName _cardName A[20:20]c
_srcVals:
	.blkb 8
	.dbsym s srcVals _srcVals A[8:4]I
_destination:
	.blkb 8
	.dbsym s destination _destination A[8:4]I
_gainDB:
	.blkb 8
	.dbsym s gainDB _gainDB A[8:4]I
_delayMillis:
	.blkb 8
	.dbsym s delayMillis _delayMillis A[8:4]I
_inverted:
	.blkb 8
	.dbsym s inverted _inverted A[8:4]I
_chanNameStr:
	.blkb 32
	.dbsym s chanNameStr _chanNameStr A[32:32]c
_sourceVals:
	.blkb 8
	.dbsym s sourceVals _sourceVals A[8:4]I
_channelNameIdx:
	.blkb 4
	.dbsym s channelNameIdx _channelNameIdx A[4:4]c
_vertTabName:
	.blkb 13
	.dbsym s vertTabName _vertTabName A[13:13]c
	.area lit(rom, con, rel)
L402:
	.byte 'P,'S,'B,32,'s,'t,'a,'t,'u,'s,0
L401:
	.byte 'D,'a,'t,'a,32,'S,'a,'f,'e,32,'S,'W,32,'C,'o,'m
	.byte 'p,'a,'t,'i,'b,'i,'l,'i,'t,'y,0
L400:
	.byte 50,46,48,49,0
L396:
	.byte 'D,'a,'t,'a,45,'S,'a,'f,'e,32,'S,'E,'T,32,'s,'t
	.byte 'o,'p,'s,32,'a,'t,32,37,'d,'m,'s,10,0
L394:
	.byte 'D,'a,'t,'a,45,'S,'a,'f,'e,32,'S,'E,'T,32,'s,'t
	.byte 'a,'r,'t,'s,32,'a,'t,32,37,'d,'m,'s,10,0
L392:
	.byte 'D,'a,'t,'a,'S,'a,'f,'e,32,'S,'E,'T,32,'D,'e,'l
	.byte 'a,'y,0
L389:
	.byte 'F,'i,'l,'e,32,'D,'o,'w,'n,'l,'o,'a,'d,0
L384:
	.byte 'm,'a,'i,'n,95,'s,'o,'f,'t,'w,'a,'r,'e,0
L383:
	.byte 'F,'a,'n,32,'D,'o,'o,'r,0
L378:
	.byte 'O,'p,'e,'n,0
L377:
	.byte 'C,'l,'o,'s,'e,'d,0
L374:
	.byte 'D,'i,'s,'a,'b,'l,'e,'d,0
L373:
	.byte 37,'S,0
L371:
	.byte 'Q,'A,32,'S,'t,'a,'t,'u,'s,0
L370:
	.byte 'R,'i,'c,'h,32,'T,'e,'x,'t,0
L366:
	.byte 'T,'e,'x,'t,32,'A,'r,'e,'a,0
L362:
	.byte 'C,'o,'l,'o,'r,32,'F,'i,'l,'l,0
L361:
	.byte 'I,'c,'o,'n,32,'T,'e,'x,'t,0
L360:
	.byte 'R,'o,'y,'a,'l,32,'B,'l,'u,'e,32,60,35,51,'F,51
	.byte 'F,'F,'F,62,0
L356:
	.byte 'U,'p,'l,'o,'a,'d,32,'P,'r,'o,'g,'r,'e,'s,'s,0
L355:
	.byte 'O,'v,'e,'r,'a,'l,'l,32,'R,'a,'t,'i,'n,'g,0
L354:
	.byte 'V,'e,'r,'t,0
L353:
	.byte 'H,'o,'r,'z,0
L352:
	.byte 'A,'r,'r,'a,'y,51,32,'N,'a,'m,'e,0
L351:
	.byte 'A,'r,'r,'a,'y,50,32,'N,'a,'m,'e,0
L350:
	.byte 'A,'r,'r,'a,'y,49,32,'N,'a,'m,'e,0
L349:
	.byte 'H,'e,'a,'d,'e,'r,32,'N,'a,'m,'e,0
L348:
	.byte 'A,'r,'r,'a,'y,51,91,51,93,0
L347:
	.byte 'A,'r,'r,'a,'y,51,91,50,93,0
L346:
	.byte 'A,'r,'r,'a,'y,51,91,49,93,0
L345:
	.byte 'A,'r,'r,'a,'y,51,91,48,93,0
L344:
	.byte 'A,'r,'r,'a,'y,50,91,51,93,0
L343:
	.byte 'A,'r,'r,'a,'y,50,91,50,93,0
L342:
	.byte 'A,'r,'r,'a,'y,50,91,49,93,0
L341:
	.byte 'A,'r,'r,'a,'y,50,91,48,93,0
L340:
	.byte 'A,'r,'r,'a,'y,49,91,51,93,0
L339:
	.byte 'A,'r,'r,'a,'y,49,91,50,93,0
L338:
	.byte 'A,'r,'r,'a,'y,49,91,49,93,0
L337:
	.byte 'A,'r,'r,'a,'y,49,91,48,93,0
L336:
	.byte 'H,'e,'a,'d,'e,'r,91,51,93,0
L335:
	.byte 'H,'e,'a,'d,'e,'r,91,50,93,0
L334:
	.byte 'H,'e,'a,'d,'e,'r,91,49,93,0
L333:
	.byte 'H,'e,'a,'d,'e,'r,91,48,93,0
L332:
	.byte 'P,'a,'r,'a,'m,32,'S,'e,'l,'e,'c,'t,'i,'o,'n,0
L331:
	.byte 'N,'e,'w,32,'C,'o,'n,'s,'t,'r,'a,'i,'n,'t,'s,0
L330:
	.byte 'A,'l,'t,'e,'r,'n,'a,'t,'e,32,'V,'i,'e,'w,0
L313:
	.byte 'M,'e,'n,'u,32,'S,'e,'l,'e,'c,'t,'i,'o,'n,0
L312:
	.byte 'R,'e,'a,'d,32,'O,'n,'l,'y,0
L311:
	.byte 'A,'d,'v,'a,'n,'c,'e,'d,0
L310:
	.byte 'N,'o,32,'A,'r,'r,'a,'y,'s,0
L309:
	.byte 'N,'o,'r,'m,'a,'l,0
L308:
	.byte 'R,'e,'s,'u,'l,'t,0
L307:
	.byte 'T,'r,'a,'n,'s,'i,'t,'i,'o,'n,0
L306:
	.byte 'S,'e,'l,'e,'c,'t,'e,'d,0
L305:
	.byte 'S,'e,'l,'e,'c,'t,0
L304:
	.byte 'W,'a,'i,'t,'i,'n,'g,46,46,46,0
L303:
	.byte 'S,'e,'l,'e,'c,'t,'e,'d,32,37,'d,0
L292:
	.byte 'I,'n,'t,51,50,32,'A,'r,'r,'a,'y,32,'I,'P,0
L287:
	.byte 'I,'P,32,'A,'d,'d,'r,'e,'s,'s,0
L284:
	.byte 'B,'l,'a,'c,'k,32,'O,'f,'f,'s,'e,'t,0
L281:
	.byte 'C,'b,32,'G,'a,'i,'n,0
L278:
	.byte 'C,'h,'r,'o,'m,'a,32,'G,'a,'i,'n,0
L275:
	.byte 'V,'i,'d,'e,'o,32,'g,'a,'i,'n,0
L272:
	.byte 'M,'a,'s,'s,0
L269:
	.byte 'D,'e,'n,'s,'i,'t,'y,0
L266:
	.byte 'E,'l,'e,'v,'a,'t,'i,'o,'n,0
L265:
	.word 0x0,0x4120
L261:
	.byte 'A,'z,'i,'m,'u,'t,'h,0
L258:
	.byte 'I,'P,'H,0
L257:
	.byte 'S,'p,'e,'c,'i,'a,'l,32,'I,'n,'t,'e,'g,'e,'r,'s
	.byte 0
L256:
	.byte 'I,'n,'t,'H,0
L255:
	.byte 'I,'n,'t,'e,'g,'e,'r,32,'V,'a,'r,'i,'a,'b,'l,'e
	.byte 's,0
L254:
	.byte 'F,'P,'H,0
L253:
	.byte 'F,'l,'o,'a,'t,32,'V,'a,'r,'i,'a,'b,'l,'e,'s,0
L250:
	.byte 'F,'e,'a,'t,'u,'r,'e,0
L249:
	.byte 45,'X,0
L245:
	.byte 'E,'x,'t,'r,'a,32,'M,'e,'n,'u,32,'L,'o,'g,'i,'n
	.byte 0
L244:
	.byte 0
L243:
	.byte 'h,'i,'d,'e,0
L240:
	.byte 'e,'x,'t,'r,'a,0
L236:
	.byte 'D,'e,'b,'u,'g,32,'M,'e,'n,'u,0
L232:
	.byte 'H,'i,'d,'e,0
L231:
	.byte 'A,'u,'d,'i,'o,32,'S,'o,'u,'r,'c,'e,0
L230:
	.byte 52,'R,32,32,0
L229:
	.byte 52,'L,32,32,0
L228:
	.byte 51,'R,32,32,0
L227:
	.byte 51,'L,32,32,0
L226:
	.byte 50,'R,32,32,0
L225:
	.byte 50,'L,32,32,0
L224:
	.byte 49,'R,32,32,0
L223:
	.byte 49,'L,32,32,0
L220:
	.byte 'D,'e,'s,'t,'i,'n,'a,'t,'i,'o,'n,0
L217:
	.byte 'G,'a,'i,'n,32,40,'d,'B,41,0
L214:
	.byte 'D,'e,'l,'a,'y,32,40,'m,'s,41,0
L213:
	.byte 'D,'e,'l,'a,'y,32,'A,'r,'r,'a,'y,32,40,'m,'s,41
	.byte 0
L210:
	.byte 'I,'n,'v,'e,'r,'t,0
L207:
	.byte 'H,'i,'d,'d,'e,'n,32,'C,'h,'a,'n,'n,'e,'l,0
L206:
	.byte 'V,'e,'r,'t,'i,'c,'a,'l,32,'C,'h,'a,'n,'n,'e,'l
	.byte 0
L205:
	.byte 'C,'H,32,48,48,52,0
L204:
	.byte 'C,'H,32,48,48,51,0
L203:
	.byte 'C,'H,32,48,48,50,0
L202:
	.byte 'C,'H,32,48,48,49,0
L201:
	.byte 'H,'o,'r,'i,'z,'o,'n,'t,'a,'l,32,'C,'h,'a,'n,'n
	.byte 'e,'l,0
L200:
	.byte 'C,'h,'a,'n,0
L197:
	.byte 'S,'o,'u,'r,'c,'e,0
L196:
	.byte 'A,'E,'S,52,32,'R,'i,'g,'h,'t,0
L195:
	.byte 'A,'E,'S,51,32,'R,'i,'g,'h,'t,0
L194:
	.byte 'A,'E,'S,50,32,'R,'i,'g,'h,'t,0
L193:
	.byte 'A,'E,'S,49,32,'R,'i,'g,'h,'t,0
L190:
	.byte 'C,'h,'a,'n,'n,'e,'l,32,'U,'p,'d,'a,'t,'e,0
L189:
	.byte 'C,'h,'a,'n,'n,'e,'l,0
L184:
	.byte 'C,'h,'a,'n,32,48,52,0
L183:
	.byte 'C,'h,'a,'n,32,48,51,0
L182:
	.byte 'C,'h,'a,'n,32,48,50,0
L181:
	.byte 'C,'h,'a,'n,32,48,49,0
L180:
	.byte 'C,'h,'e,'c,'k,32,'V,'i,'e,'w,0
L179:
	.byte 'E,'n,'a,'b,'l,'e,32,'U,'p,'l,'o,'a,'d,0
L176:
	.byte 'T,'o,'g,'g,'l,'e,'r,32,'S,'t,'a,'t,'e,0
L175:
	.byte 'B,'o,'l,'d,32,'T,'o,'g,'g,'l,'e,'r,0
L172:
	.byte 'O,'n,0
L171:
	.byte 'O,'f,'f,0
L170:
	.byte 'Y,'e,'s,0
L169:
	.byte 'N,'o,0
L168:
	.byte 'V,'e,'r,'t,'i,'c,'a,'l,32,'R,'a,'d,'i,'o,0
L167:
	.byte 'R,'a,'d,'i,'o,32,'C,'h,'o,'i,'c,'e,0
L166:
	.byte 'C,'h,'a,'r,'a,'c,'t,'e,'r,0
L156:
	.byte 'M,'o,'e,0
L155:
	.byte 'A,'b,'e,0
L154:
	.byte 'M,'a,'g,'g,'i,'e,0
L153:
	.byte 'M,'a,'r,'g,'e,0
L152:
	.byte 'H,'o,'m,'e,'r,0
L151:
	.byte 'L,'i,'s,'a,0
L150:
	.byte 'B,'a,'r,'t,0
L149:
	.byte 'S,'e,'p,45,54,0
L148:
	.byte 'S,'t,'r,'i,'n,'g,32,'F,'i,'e,'l,'d,'s,0
L147:
	.byte 'S,'e,'p,45,53,0
L146:
	.byte 'B,'i,'n,'a,'r,'y,32,'S,'e,'l,'e,'c,'t,'o,'r,'s
	.byte 0
L145:
	.byte 'S,'e,'p,45,52,0
L144:
	.byte 'C,'h,'o,'i,'c,'e,32,'S,'e,'l,'e,'c,'t,'o,'r,'s
	.byte 0
L143:
	.byte 'S,'e,'p,45,51,0
L142:
	.byte 'O,'t,'h,'e,'r,32,'S,'t,'u,'f,'f,0
L141:
	.byte 'S,'e,'p,45,50,0
L140:
	.byte 'L,'i,'n,'e,32,'O,'n,'l,'y,0
L139:
	.byte 'S,'e,'p,45,49,0
L138:
	.byte 'C,'a,'r,'d,32,'I,'n,'f,'o,0
L137:
	.byte 'M,45,'T,'a,'b,0
L136:
	.byte 'M,'a,'t,'r,'i,'x,0
L135:
	.byte 'V,45,'T,'a,'b,32,'U,'p,'d,'a,'t,'e,0
L134:
	.byte 'V,45,'T,'a,'b,0
L132:
	.byte 'V,'e,'r,'t,'i,'c,'a,'l,0
L128:
	.byte 'H,45,'T,'a,'b,0
L127:
	.byte 'H,'o,'r,'i,'z,'o,'n,'t,'a,'l,0
L126:
	.byte 'S,'e,'l,'e,'c,'t,'e,'d,32,'O,'u,'t,'p,'u,'t,0
L125:
	.byte 'G,'e,'r,'a,'l,'d,'o,0
L124:
	.byte 'T,'r,'i,'v,'i,'a,0
L123:
	.byte 'C,'i,'t,'y,32,'H,'a,'l,'l,0
L122:
	.byte 'P,'a,'r,'l,'i,'a,'m,'e,'n,'t,0
L121:
	.byte 'G,'a,'r,'d,'e,'n,'i,'n,'g,0
L120:
	.byte 'C,'o,'o,'k,'i,'n,'g,0
L119:
	.byte 'K,'n,'i,'t,'t,'i,'n,'g,0
L118:
	.byte 'H,'o,'m,'e,32,'R,'e,'p,'a,'i,'r,'s,0
L117:
	.byte 'A,'u,'t,'o,'m,'o,'t,'i,'v,'e,0
L116:
	.byte 'F,'o,'o,'d,0
L115:
	.byte 'C,'o,'m,'m,'u,'n,'i,'t,'y,0
L114:
	.byte 'M,'u,'s,'i,'c,32,45,32,'R,'o,'c,'k,0
L113:
	.byte 'M,'u,'s,'i,'c,32,45,32,'R,'a,'p,0
L112:
	.byte 'C,'a,'r,'t,'o,'o,'n,'s,0
L111:
	.byte 'F,'a,'n,'t,'a,'s,'y,0
L110:
	.byte 'A,'d,'u,'l,'t,0
L109:
	.byte 'C,'l,'a,'s,'s,'i,'c,'s,0
L108:
	.byte 'M,'o,'v,'i,'e,'s,0
L107:
	.byte 'F,'u,'t,'u,'r,'a,'m,'a,0
L106:
	.byte 'S,'p,'a,'c,'e,32,'C,'h,'a,'n,'n,'e,'l,0
L105:
	.byte 'A,'d,'v,'e,'n,'t,'u,'r,'e,0
L104:
	.byte 'S,'i,'m,'p,'s,'o,'n,'s,0
L103:
	.byte 'W,'r,'e,'s,'t,'l,'i,'n,'g,0
L102:
	.byte 'H,'o,'c,'k,'e,'y,0
L101:
	.byte 'H,'i,32,'t,'e,'c,'h,0
L100:
	.byte 'H,'i,'s,'t,'o,'r,'y,0
L99:
	.byte 'S,'c,'i,'e,'n,'c,'e,32,50,0
L98:
	.byte 'S,'c,'i,'e,'n,'c,'e,32,49,0
L97:
	.byte 'N,'a,'t,'u,'r,'e,0
L96:
	.byte 'D,'i,'s,'c,'o,'v,'e,'r,'y,0
L95:
	.byte 'T,'a,'l,'k,32,'T,'a,'l,'k,0
L94:
	.byte 'N,'e,'w,'s,32,45,32,'e,'n,32,'F,'r,'a,'n,'c,'a
	.byte 'i,'s,0
L93:
	.byte 'U,'S,32,'N,'e,'w,'s,32,40,'N,'B,'C,41,0
L92:
	.byte 'E,'u,'r,'o,32,'N,'e,'w,'s,32,40,'B,'B,'C,41,0
L91:
	.byte 'W,'e,'a,'t,'h,'e,'r,0
L90:
	.byte 'S,'p,'o,'r,'t,'s,0
L89:
	.byte 'C,'o,'m,'m,'e,'n,'t,'a,'r,'y,0
L88:
	.byte 'H,'e,'a,'d,'l,'i,'n,'e,'s,0
L87:
	.byte 'N,'e,'w,'s,0
L86:
	.byte 'C,'h,'a,'n,'n,'e,'l,32,52,48,0
L85:
	.byte 'C,'h,'a,'n,'n,'e,'l,32,51,57,0
L84:
	.byte 'C,'h,'a,'n,'n,'e,'l,32,51,56,0
L83:
	.byte 'C,'h,'a,'n,'n,'e,'l,32,51,55,0
L82:
	.byte 'C,'h,'a,'n,'n,'e,'l,32,51,54,0
L81:
	.byte 'C,'h,'a,'n,'n,'e,'l,32,51,53,0
L80:
	.byte 'C,'h,'a,'n,'n,'e,'l,32,51,52,0
L79:
	.byte 'C,'h,'a,'n,'n,'e,'l,32,51,51,0
L78:
	.byte 'C,'h,'a,'n,'n,'e,'l,32,51,50,0
L77:
	.byte 'C,'h,'a,'n,'n,'e,'l,32,51,49,0
L76:
	.byte 'C,'h,'a,'n,'n,'e,'l,32,51,48,0
L75:
	.byte 'C,'h,'a,'n,'n,'e,'l,32,50,57,0
L74:
	.byte 'C,'h,'a,'n,'n,'e,'l,32,50,56,0
L73:
	.byte 'C,'h,'a,'n,'n,'e,'l,32,50,55,0
L72:
	.byte 'C,'h,'a,'n,'n,'e,'l,32,50,54,0
L71:
	.byte 'C,'h,'a,'n,'n,'e,'l,32,50,53,0
L70:
	.byte 'C,'h,'a,'n,'n,'e,'l,32,50,52,0
L69:
	.byte 'C,'h,'a,'n,'n,'e,'l,32,50,51,0
L68:
	.byte 'C,'h,'a,'n,'n,'e,'l,32,50,50,0
L67:
	.byte 'C,'h,'a,'n,'n,'e,'l,32,50,49,0
L66:
	.byte 'C,'h,'a,'n,'n,'e,'l,32,50,48,0
L65:
	.byte 'C,'h,'a,'n,'n,'e,'l,32,49,57,0
L64:
	.byte 'C,'h,'a,'n,'n,'e,'l,32,49,56,0
L63:
	.byte 'C,'h,'a,'n,'n,'e,'l,32,49,55,0
L62:
	.byte 'C,'h,'a,'n,'n,'e,'l,32,49,54,0
L61:
	.byte 'C,'h,'a,'n,'n,'e,'l,32,49,53,0
L60:
	.byte 'C,'h,'a,'n,'n,'e,'l,32,49,52,0
L59:
	.byte 'C,'h,'a,'n,'n,'e,'l,32,49,51,0
L58:
	.byte 'C,'h,'a,'n,'n,'e,'l,32,49,50,0
L57:
	.byte 'C,'h,'a,'n,'n,'e,'l,32,49,49,0
L56:
	.byte 'C,'h,'a,'n,'n,'e,'l,32,49,48,0
L55:
	.byte 'C,'h,'a,'n,'n,'e,'l,32,32,57,0
L54:
	.byte 'C,'h,'a,'n,'n,'e,'l,32,32,56,0
L53:
	.byte 'C,'h,'a,'n,'n,'e,'l,32,32,55,0
L52:
	.byte 'C,'h,'a,'n,'n,'e,'l,32,32,54,0
L51:
	.byte 'C,'h,'a,'n,'n,'e,'l,32,32,53,0
L50:
	.byte 'C,'h,'a,'n,'n,'e,'l,32,32,52,0
L49:
	.byte 'C,'h,'a,'n,'n,'e,'l,32,32,51,0
L48:
	.byte 'C,'h,'a,'n,'n,'e,'l,32,32,50,0
L47:
	.byte 'C,'h,'a,'n,'n,'e,'l,32,32,49,0
L44:
	.byte 'B,'o,'o,'t,32,'C,'o,'u,'n,'t,0
L40:
	.byte 'R,'e,'f,'e,'r,'e,'n,'c,'e,95,50,0
L39:
	.byte 'R,'e,'f,'e,'r,'e,'n,'c,'e,95,49,0
L38:
	.byte 'P,'A,'L,0
L37:
	.byte 'N,'T,'S,'C,0
L36:
	.byte 'N,'o,'n,'e,0
L35:
	.byte 'T,'e,'m,'p,95,52,32,40,'C,41,0
L33:
	.byte 'T,'e,'m,'p,95,51,32,40,'C,41,0
L31:
	.byte 'T,'e,'m,'p,95,50,32,40,'C,41,0
L29:
	.byte 'T,'e,'m,'p,95,49,32,40,'C,41,0
L27:
	.byte 'L,'o,'g,'i,'c,32,'c,'u,'r,'r,'e,'n,'t,32,40,'m
	.byte 'A,41,0
L26:
	.byte 'L,'o,'a,'d,32,'c,'u,'r,'r,'e,'n,'t,32,40,'m,'A
	.byte 41,0
L25:
	.byte 'T,'o,'t,'a,'l,32,'P,'o,'w,'e,'r,32,40,'W,41,0
L24:
	.byte 48,0
L23:
	.byte 37,'d,46,37,'d,0
L19:
	.byte 'C,'a,'r,'d,32,'N,'a,'m,'e,0
L18:
	.byte 'M,'a,'t,'i,'l,'d,'a,0
L17:
	.byte 'J,'o,'h,'n,'n,'y,0
L16:
	.byte 'Z,'T,'C,0
L15:
	.byte 'Z,'e,'u,'s,32,'T,'e,'s,'t,32,'C,'a,'r,'d,0
L14:
	.byte 'R,'e,'s,'e,'t,32,'F,'r,'a,'c,0
L10:
	.byte 'R,'e,'s,'e,'t,0
L9:
	.byte 'f,'r,'a,'c,0
L6:
	.byte 'S,'u,'p,'p,'l,'i,'e,'r,0
L5:
	.byte 'n,47,'a,0
L4:
	.byte 'P,'r,'o,'d,'u,'c,'t,0
; }
; 
; static StringParam dataSafeSwVerStringParam =
; {
;    "2.01",              // default value
;    20,                  // maximum length
;    getDataSafeSwVer,    // get function
;    setDataSafeSwVer,    // set function
;    NULL                 // constraint
; };
; 
; Param dataSafeSwVerParam =
; {
;    "Data Safe SW Compatibility",  // name
;    OID_DATASAFE_SW_VER,           // oid
;    OID_DATASAFE_SW_VER,           // no persistence
;    ACCESS_READWRITE,              // access
;    PRECISION_NONE,                // precision
;    WIDGET_NONE,                   // widget
;    &stringParamType,              // type
;    &dataSafeSwVerStringParam      // type-specific content
; };
; 
; IntParam psbTestIntParam =
; {
;    0,     // default value
;    readPsbStatus,     // get function
;    NULL,  // set function
;    NULL           // constraint
; };
; 
; Param psbTestParam = 
; {
;    "PSB status",
;    OID_PSB_TEST,
;    EETAG_NONE,
;    ACCESS_READONLY,
;    PRECISION_NONE,
;    WIDGET_DEFAULT,
;    &intParamType,
;    &psbTestIntParam
; };
	.area  func_lit
PL_readPsbStatus:	.word `_readPsbStatus
PL_setDataSafeSwVer:	.word `_setDataSafeSwVer
PL_getDataSafeSwVer:	.word `_getDataSafeSwVer
PL_dataSafeSetStop:	.word `_dataSafeSetStop
PL_dataSafeSetStart:	.word `_dataSafeSetStart
PL_setDataSafeSetDelay:	.word `_setDataSafeSetDelay
PL_getDataSafeSetDelay:	.word `_getDataSafeSetDelay
PL_setFileDownloadOid:	.word `_setFileDownloadOid
PL_getFileDownloadOid:	.word `_getFileDownloadOid
PL_getFanDoorState:	.word `_getFanDoorState
PL_getUploadUrl:	.word `_getUploadUrl
PL_setTextArea:	.word `_setTextArea
PL_getTextArea:	.word `_getTextArea
PL_setRichText:	.word `_setRichText
PL_getRichText:	.word `_getRichText
PL_setIconText:	.word `_setIconText
PL_getIconText:	.word `_getIconText
PL_setParamSelect:	.word `_setParamSelect
PL_getParamSelect:	.word `_getParamSelect
PL_setMenuSelect:	.word `_setMenuSelect
PL_getMenuSelect:	.word `_getMenuSelect
PL_getTransView:	.word `_getTransView
PL_setTransVal:	.word `_setTransVal
PL_getTransVal:	.word `_getTransVal
PL_setOneIpAddress:	.word `_setOneIpAddress
PL_getOneIpAddress:	.word `_getOneIpAddress
PL_setIpAddress:	.word `_setIpAddress
PL_getIpAddress:	.word `_getIpAddress
PL_setOffset:	.word `_setOffset
PL_getOffset:	.word `_getOffset
PL_setCbGain:	.word `_setCbGain
PL_getCbGain:	.word `_getCbGain
PL_setChGain:	.word `_setChGain
PL_getChGain:	.word `_getChGain
PL_setVgain:	.word `_setVgain
PL_getVgain:	.word `_getVgain
PL_setMass:	.word `_setMass
PL_getMass:	.word `_getMass
PL_setDensity:	.word `_setDensity
PL_getDensity:	.word `_getDensity
PL_setElevation:	.word `_setElevation
PL_setAzimuth:	.word `_setAzimuth
PL_getAzimuth:	.word `_getAzimuth
PL_getFeatureName:	.word `_getFeatureName
PL_checkExtraPassword:	.word `_checkExtraPassword
PL_setExtraHidden:	.word `_setExtraHidden
PL_setSrcVal:	.word `_setSrcVal
PL_getSrcVal:	.word `_getSrcVal
PL_setDestination:	.word `_setDestination
PL_getDestination:	.word `_getDestination
PL_setGainDB:	.word `_setGainDB
PL_getGainDB:	.word `_getGainDB
PL_setDelayMillis:	.word `_setDelayMillis
PL_getDelayMillis:	.word `_getDelayMillis
PL_setInverted:	.word `_setInverted
PL_getInverted:	.word `_getInverted
PL_setChanNameStr:	.word `_setChanNameStr
PL_getChanNameStr:	.word `_getChanNameStr
PL_setSourceVal:	.word `_setSourceVal
PL_getSourceVal:	.word `_getSourceVal
PL_setChannelName:	.word `_setChannelName
PL_getChannelName:	.word `_getChannelName
PL_setChecker:	.word `_setChecker
PL_getChecker:	.word `_getChecker
PL_setToggler:	.word `_setToggler
PL_getToggler:	.word `_getToggler
PL_setVRadio:	.word `_setVRadio
PL_getVRadio:	.word `_getVRadio
PL_setHRadio:	.word `_setHRadio
PL_getHRadio:	.word `_getHRadio
PL_setSimpson:	.word `_setSimpson
PL_getSimpson:	.word `_getSimpson
PL_setVertTabName:	.word `_setVertTabName
PL_getVertTabName:	.word `_getVertTabName
PL_setOutputChan:	.word `_setOutputChan
PL_getOutputChan:	.word `_getOutputChan
PL_setBootCount:	.word `_setBootCount
PL_getBootCount:	.word `_getBootCount
PL_getRef2Type:	.word `_getRef2Type
PL_getRef1Type:	.word `_getRef1Type
PL_getTemperature4:	.word `_getTemperature4
PL_getTemperature3:	.word `_getTemperature3
PL_getTemperature2:	.word `_getTemperature2
PL_getTemperature1:	.word `_getTemperature1
PL_getLogicCurrent:	.word `_getLogicCurrent
PL_getLoadCurrent:	.word `_getLoadCurrent
PL_getPowerWatts:	.word `_getPowerWatts
PL_setCardName:	.word `_setCardName
PL_getCardName:	.word `_getCardName
PL_resetFrac:	.word `_resetFrac
PL_parAccessReadWrite:	.word `_parAccessReadWrite
PL_setFracVal:	.word `_setFracVal
PL_getFrac:	.word `_getFrac
PL_getSupplierName:	.word `_getSupplierName
PL_parAccessReadOnly:	.word `_parAccessReadOnly
PL_getProductName:	.word `_getProductName
