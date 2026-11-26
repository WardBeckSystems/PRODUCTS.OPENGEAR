	.module ztcalarm.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztcalarm.c
	.area lit(rom, con, rel)
_alarmValues::
	.word 0
	.word L3
	.word 1
	.word L4
	.dbstruct 0 4 .2
	.dbfield 0 value I
	.dbfield 2 name pkc
	.dbend
	.dbsym e alarmValues _alarmValues A[8:2]kS[.2]
_alarmChoice:
	.word _intChoiceType
	.word 2
	.word _alarmValues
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
	.dbsym s alarmChoice _alarmChoice kS[sIntConstraint]
_hwAlarmValues::
	.word 0
	.word L5
	.word 1
	.word L6
	.word 2
	.word L7
	.word 3
	.word L8
	.word 4
	.word L9
	.word 5
	.word L10
	.dbsym e hwAlarmValues _hwAlarmValues A[24:6]kS[.2]
_hwAlarmChoice:
	.word _intChoiceType
	.word 6
	.word _hwAlarmValues
	.dbsym s hwAlarmChoice _hwAlarmChoice kS[sIntConstraint]
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztcalarm.c
_hw1:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztcalarm.c
	.dbsym s hw1 _hw1 c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztcalarm.c
	.dbfunc e setHW1 _setHW1 fV
;            val -> R16,R17
	.even
_setHW1::
	.dbline -1
	.dbline 77
; // Filename: ztcalarm.c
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
; //      Test software to set alarms.
; 
;  
; #include "ztcalarm.h"
; #include "params/alarmtable.h"
; #include "params/intchoice.h"
; #include "params/intparam.h"
; #include "params/paramdef.h"
; 
; // choice constraint for boolean
; const NamedChoice alarmValues[] = 
; {
;    {  0, "Clear" },
;    {  1, "Set" }
; };
; 
; static IntConstraint alarmChoice = MAKE_INT_CHOICE(alarmValues);
; 
; // choice constraint for boolean
; const NamedChoice hwAlarmValues[] = 
; {
;    {  0, "OK" },
;    {  1, "Warning" },
;    {  2, "Error 1" },
;    {  3, "Error 2" },
;    {  4, "All state" },
;    {  5, "None" },
; };
; 
; static IntConstraint hwAlarmChoice = MAKE_INT_CHOICE(hwAlarmValues);
; 
; //===========================================================================//
; // HW_test_1
; static uint8 hw1 = 0;
; void setHW1(int val)
; {
	.dbline 78
;    hw1 = val;
	sts _hw1,R16
	.dbline -2
L11:
	.dbline 0 ; func end
	ret
	.dbsym r val 16 I
	.dbend
	.dbfunc e getHW1 _getHW1 fI
	.even
_getHW1::
	.dbline -1
	.dbline 81
; }
; int getHW1(void)
; {
	.dbline 82
;    return hw1;
	lds R16,_hw1
	clr R17
	.dbline -2
L12:
	.dbline 0 ; func end
	ret
	.dbend
	.area lit(rom, con, rel)
_hw1IntParam::
	.word 0
	.word PL_getHW1
	.word PL_setHW1
	.word _hwAlarmChoice
	.dbstruct 0 8 sIntParam
	.dbfield 0 dval I
	.dbfield 2 get pfI
	.dbfield 4 set pfV
	.dbfield 6 constraint pkS[sIntConstraint]
	.dbend
	.dbsym e hw1IntParam _hw1IntParam kS[sIntParam]
_hws1Param::
	.word L13
	.word 1793
	.word 0
	.word PL_parAccessReadWrite
	.byte 0
	.byte 0
	.word _intParamType
	.word _hw1IntParam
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
	.dbsym e hws1Param _hws1Param kS[sParam]
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztcalarm.c
_hwen:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztcalarm.c
	.dbsym s hwen _hwen c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztcalarm.c
	.dbfunc e setHWen _setHWen fV
;            val -> R16,R17
	.even
_setHWen::
	.dbline -1
	.dbline 109
; }
; 
; IntParam hw1IntParam =
; {
;    0,                   // default value
;    getHW1,              // get function
;    setHW1,              // set function
;    &hwAlarmChoice       // constraint
; };
; 
; Param hws1Param = 
; {
;    "HW test 1",         // name
;    OID_HWTEST1,         // oid
;    EETAG_NONE,          // tag
;    ACCESS_READWRITE,    // access
;    PRECISION_NONE,      // precision
;    WIDGET_NONE,         // widget
;    &intParamType,       // type
;    &hw1IntParam         // type-specific content
; };
; 
; //===========================================================================//
; // HW_alarm_enable
; static uint8 hwen = 0;
; void setHWen(int val)
; {
	.dbline 110
;    hwen = val;
	sts _hwen,R16
	.dbline -2
L14:
	.dbline 0 ; func end
	ret
	.dbsym r val 16 I
	.dbend
	.dbfunc e getHWen _getHWen fI
	.even
_getHWen::
	.dbline -1
	.dbline 113
; }
; int getHWen(void)
; {
	.dbline 114
;    return hwen;
	lds R16,_hwen
	clr R17
	.dbline -2
L15:
	.dbline 0 ; func end
	ret
	.dbend
	.area lit(rom, con, rel)
_hwenIntParam::
	.word 0
	.word PL_getHWen
	.word PL_setHWen
	.word _alarmChoice
	.dbsym e hwenIntParam _hwenIntParam kS[sIntParam]
_hwenParam::
	.word L16
	.word 1794
	.word 0
	.word PL_parAccessReadWrite
	.byte 0
	.byte 0
	.word _intParamType
	.word _hwenIntParam
	.dbsym e hwenParam _hwenParam kS[sParam]
_hwAlarms::
	.byte 0
	.byte 0
	.word L17
	.byte 1
	.byte 1
	.word L18
	.byte 2
	.byte 2
	.word L19
	.byte 3
	.byte 2
	.word L20
	.dbstruct 0 4 .1
	.dbfield 0 shift c
	.dbfield 1 severity c
	.dbfield 2 name pkc
	.dbend
	.dbsym e hwAlarms _hwAlarms A[16:4]kS[.1]
_hwAlarmTable:
	.word _alarmTableType
	.word 4
	.word _hwAlarms
	.dbsym s hwAlarmTable _hwAlarmTable kS[sIntConstraint]
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztcalarm.c
	.dbfunc e getHWAlarm _getHWAlarm fI
;            err -> R20,R21
	.even
_getHWAlarm::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 150
; }
; 
; IntParam hwenIntParam =
; {
;    0,                   // default value
;    getHWen,             // get function
;    setHWen,             // set function
;    &alarmChoice         // constraint
; };
; 
; Param hwenParam = 
; {
;    "HW enable",         // name
;    OID_HWENABLE,        // oid
;    EETAG_NONE,          // tag
;    ACCESS_READWRITE,    // access
;    PRECISION_NONE,      // precision
;    WIDGET_NONE,         // widget
;    &intParamType,       // type
;    &hwenIntParam        // type-specific content
; };
; 
; //===========================================================================//
; // HW_alarm - reports status of the above 4 values
; const NamedAlarm hwAlarms[] =
; {
;    { 0, ALARM_GREEN,  "HW A-OK" },
;    { 1, ALARM_YELLOW, "HW warning" },
;    { 2, ALARM_RED,    "HW error 1" },
;    { 3, ALARM_RED,    "HW error 2" },
; };
; 
; static IntConstraint hwAlarmTable = MAKE_ALARM_TABLE(hwAlarms);
; 
; int getHWAlarm(void)
; {
	.dbline 151
;    int err = getHW1();
	xcall _getHW1
	movw R20,R16
	.dbline 152
;    if (err == 5)
	cpi R16,5
	ldi R30,0
	cpc R17,R30
	brne L22
X0:
	.dbline 153
;       return 0;
	clr R16
	clr R17
	xjmp L21
L22:
	.dbline 154
;    else if (err == 4)
	cpi R20,4
	ldi R30,0
	cpc R21,R30
	brne L24
X1:
	.dbline 155
;       return 0x0f;
	ldi R16,15
	ldi R17,0
	xjmp L21
L24:
	.dbline 157
;    else
;       return 1 << getHW1();
	xcall _getHW1
	movw R2,R16
	ldi R16,1
	ldi R17,0
	movw R18,R2
	xcall lsl16
	.dbline -2
L21:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r err 20 I
	.dbend
	.area lit(rom, con, rel)
_hwAlarmIntParam::
	.word 0
	.word PL_getHWAlarm
	.word 0
	.word _hwAlarmTable
	.dbsym e hwAlarmIntParam _hwAlarmIntParam kS[sIntParam]
_hwAlarmParam::
	.word L26
	.word 514
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 0
	.word _intParamType
	.word _hwAlarmIntParam
	.dbsym e hwAlarmParam _hwAlarmParam kS[sParam]
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztcalarm.c
_sig1:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztcalarm.c
	.dbsym s sig1 _sig1 c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztcalarm.c
	.dbfunc e setSig1 _setSig1 fV
;            val -> R16,R17
	.even
_setSig1::
	.dbline -1
	.dbline 184
; }
; 
; IntParam hwAlarmIntParam =
; {
;    0,                   // default value
;    getHWAlarm,          // get function
;    NULL,                // set function
;    &hwAlarmTable         // constraint
; };
; 
; Param hwAlarmParam = 
; {
;    "HW status",         // name
;    OID_HWALARM,         // oid
;    EETAG_NONE,          // tag
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_NONE,         // widget
;    &intParamType,       // type
;    &hwAlarmIntParam     // type-specific content
; };
; 
; //===========================================================================//
; // sig_test_1
; static uint8 sig1 = 0;
; void setSig1(int val)
; {
	.dbline 185
;    sig1 = val;
	sts _sig1,R16
	.dbline -2
L27:
	.dbline 0 ; func end
	ret
	.dbsym r val 16 I
	.dbend
	.dbfunc e getSig1 _getSig1 fI
	.even
_getSig1::
	.dbline -1
	.dbline 188
; }
; int getSig1(void)
; {
	.dbline 189
;    return sig1;
	lds R16,_sig1
	clr R17
	.dbline -2
L28:
	.dbline 0 ; func end
	ret
	.dbend
	.area lit(rom, con, rel)
_sig1IntParam::
	.word 0
	.word PL_getSig1
	.word PL_setSig1
	.word _alarmChoice
	.dbsym e sig1IntParam _sig1IntParam kS[sIntParam]
_sig1Param::
	.word L29
	.word 1795
	.word 0
	.word PL_parAccessReadWrite
	.byte 0
	.byte 0
	.word _intParamType
	.word _sig1IntParam
	.dbsym e sig1Param _sig1Param kS[sParam]
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztcalarm.c
_sigen:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztcalarm.c
	.dbsym s sigen _sigen c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztcalarm.c
	.dbfunc e setSigen _setSigen fV
;            val -> R16,R17
	.even
_setSigen::
	.dbline -1
	.dbline 216
; }
; 
; IntParam sig1IntParam =
; {
;    0,                   // default value
;    getSig1,             // get function
;    setSig1,             // set function
;    &alarmChoice         // constraint
; };
; 
; Param sig1Param = 
; {
;    "Signal test 1",     // name
;    OID_SIGTEST1,        // oid
;    EETAG_NONE,          // tag
;    ACCESS_READWRITE,    // access
;    PRECISION_NONE,      // precision
;    WIDGET_NONE,         // widget
;    &intParamType,       // type
;    &sig1IntParam        // type-specific content
; };
; 
; //===========================================================================//
; // sig_alarm_enable
; static uint8 sigen = 0;
; void setSigen(int val)
; {
	.dbline 217
;    sigen = val;
	sts _sigen,R16
	.dbline -2
L30:
	.dbline 0 ; func end
	ret
	.dbsym r val 16 I
	.dbend
	.dbfunc e getSigen _getSigen fI
	.even
_getSigen::
	.dbline -1
	.dbline 220
; }
; int getSigen(void)
; {
	.dbline 221
;    return sigen;
	lds R16,_sigen
	clr R17
	.dbline -2
L31:
	.dbline 0 ; func end
	ret
	.dbend
	.area lit(rom, con, rel)
_sigenIntParam::
	.word 0
	.word PL_getSigen
	.word PL_setSigen
	.word _alarmChoice
	.dbsym e sigenIntParam _sigenIntParam kS[sIntParam]
_sigenParam::
	.word L32
	.word 1796
	.word 0
	.word PL_parAccessReadWrite
	.byte 0
	.byte 0
	.word _intParamType
	.word _sigenIntParam
	.dbsym e sigenParam _sigenParam kS[sParam]
_sigAlarms_1:
	.byte 228,184
	.byte 141,231
	.byte 155,184
	.byte 229,174
	.byte 185,231
	.byte 154,132
	.byte 232,190
	.byte 147,229
	.byte 133,165
	.byte 230,160
	.byte 188,229
	.byte 188,143
	.byte 0
	.dbsym s sigAlarms_1 _sigAlarms_1 A[25:25]kc
_sigAlarms::
	.byte 1
	.byte 1
	.word _sigAlarms_1
	.byte 2
	.byte 1
	.word L33
	.byte 3
	.byte 2
	.word L34
	.dbsym e sigAlarms _sigAlarms A[12:3]kS[.1]
_sigAlarmTable:
	.word _alarmTableType
	.word 3
	.word _sigAlarms
	.dbsym s sigAlarmTable _sigAlarmTable kS[sIntConstraint]
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztcalarm.c
	.dbfunc e getSigAlarm _getSigAlarm fI
;          alarm -> R20,R21
	.even
_getSigAlarm::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 261
; }
; 
; IntParam sigenIntParam =
; {
;    0,                   // default value
;    getSigen,             // get function
;    setSigen,             // set function
;    &alarmChoice         // constraint
; };
; 
; Param sigenParam = 
; {
;    "SIG enable",        // name
;    OID_SIGENABLE,       // oid
;    EETAG_NONE,          // tag
;    ACCESS_READWRITE,    // access
;    PRECISION_NONE,      // precision
;    WIDGET_NONE,         // widget
;    &intParamType,       // type
;    &sigenIntParam       // type-specific content
; };
; 
; static const char sigAlarms_1 [] = {0xE4,0xB8,0x8D,0xE7,0x9B,0xB8,0xE5,0xAE,0xB9,
;                                     0xE7,0x9A,0x84,0xE8,0xBE,0x93,0xE5,0x85,0xA5,
; 									0xE6,0xA0,0xBC,0xE5,0xBC,0x8F, 0};
; 
; //===========================================================================//
; // sig_alarm - reports status of the above 4 values
; const NamedAlarm sigAlarms[] =
; {
; //   { 1, ALARM_YELLOW, "Incompatible input format" },
;    { 1, ALARM_YELLOW, sigAlarms_1    },
;    { 2, ALARM_YELLOW, "No reference" },
;    { 3, ALARM_RED,    "No input signal" },
; };
; 
; static IntConstraint sigAlarmTable = MAKE_ALARM_TABLE(sigAlarms);
; 
; int getSigAlarm(void)
; {
	.dbline 262
;    uint16 alarm = getSig1() << 1;
	xcall _getSig1
	movw R20,R16
	lsl R20
	rol R21
	.dbline 263
;    if (getSigen())
	xcall _getSigen
	cpi R16,0
	cpc R16,R17
	breq L36
X2:
	.dbline 264
;       alarm |= ALARM_ENABLED;
	ori R21,128
L36:
	.dbline 265
;    return alarm;
	movw R16,R20
	.dbline -2
L35:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r alarm 20 i
	.dbend
	.area lit(rom, con, rel)
_sigAlarmIntParam::
	.word 0
	.word PL_getSigAlarm
	.word 0
	.word _sigAlarmTable
	.dbsym e sigAlarmIntParam _sigAlarmIntParam kS[sIntParam]
_sigAlarmParam::
	.word L38
	.word 515
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 0
	.word _intParamType
	.word _sigAlarmIntParam
	.dbsym e sigAlarmParam _sigAlarmParam kS[sParam]
L38:
	.byte 'S,'i,'g,'n,'a,'l,32,'s,'t,'a,'t,'u,'s,0
L34:
	.byte 'N,'o,32,'i,'n,'p,'u,'t,32,'s,'i,'g,'n,'a,'l,0
L33:
	.byte 'N,'o,32,'r,'e,'f,'e,'r,'e,'n,'c,'e,0
L32:
	.byte 'S,'I,'G,32,'e,'n,'a,'b,'l,'e,0
L29:
	.byte 'S,'i,'g,'n,'a,'l,32,'t,'e,'s,'t,32,49,0
L26:
	.byte 'H,'W,32,'s,'t,'a,'t,'u,'s,0
L20:
	.byte 'H,'W,32,'e,'r,'r,'o,'r,32,50,0
L19:
	.byte 'H,'W,32,'e,'r,'r,'o,'r,32,49,0
L18:
	.byte 'H,'W,32,'w,'a,'r,'n,'i,'n,'g,0
L17:
	.byte 'H,'W,32,'A,45,'O,'K,0
L16:
	.byte 'H,'W,32,'e,'n,'a,'b,'l,'e,0
L13:
	.byte 'H,'W,32,'t,'e,'s,'t,32,49,0
L10:
	.byte 'N,'o,'n,'e,0
L9:
	.byte 'A,'l,'l,32,'s,'t,'a,'t,'e,0
L8:
	.byte 'E,'r,'r,'o,'r,32,50,0
L7:
	.byte 'E,'r,'r,'o,'r,32,49,0
L6:
	.byte 'W,'a,'r,'n,'i,'n,'g,0
L5:
	.byte 'O,'K,0
L4:
	.byte 'S,'e,'t,0
L3:
	.byte 'C,'l,'e,'a,'r,0
; }
; 
; IntParam sigAlarmIntParam =
; {
;    0,                   // default value
;    getSigAlarm,          // get function
;    NULL,                // set function
;    &sigAlarmTable         // constraint
; };
; 
; Param sigAlarmParam = 
; {
;    "Signal status",     // name
;    OID_SIGALARM,        // oid
;    EETAG_NONE,          // tag
;    ACCESS_READONLY,     // access
;    PRECISION_NONE,      // precision
;    WIDGET_NONE,         // widget
;    &intParamType,       // type
;    &sigAlarmIntParam    // type-specific content
; };
; 
; 
	.area  func_lit
PL_getSigAlarm:	.word `_getSigAlarm
PL_setSigen:	.word `_setSigen
PL_getSigen:	.word `_getSigen
PL_setSig1:	.word `_setSig1
PL_getSig1:	.word `_getSig1
PL_parAccessReadOnly:	.word `_parAccessReadOnly
PL_getHWAlarm:	.word `_getHWAlarm
PL_setHWen:	.word `_setHWen
PL_getHWen:	.word `_getHWen
PL_parAccessReadWrite:	.word `_parAccessReadWrite
PL_setHW1:	.word `_setHW1
PL_getHW1:	.word `_getHW1
