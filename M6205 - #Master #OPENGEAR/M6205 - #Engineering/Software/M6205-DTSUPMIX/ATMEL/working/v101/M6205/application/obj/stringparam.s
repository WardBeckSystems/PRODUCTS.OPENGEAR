	.module stringparam.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\params\stringparam.c
	.dbfunc s getStringParamValue _getStringParamValue fpc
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
;         buffer -> R10,R11
;          param -> R20,R21
	.even
_getStringParamValue:
	xcall push_xgset300C
	movw R10,R18
	movw R20,R16
	sbiw R28,2
	.dbline -1
	.dbline 56
; // Filename: stringparam.c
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
; // $Revision: 1.1 $ $Date: 2009/05/08 16:00:57 $                            
; //                                                                          
; // Description:
; //      Parameter database - string parameter
; 
; 
; #include <stdio.h>
; #include <string.h>
; 
; #include "params/stringparam.h" 
; #include "params/paramdef.h"
; #define MAX_STRING_LENGTH  32
; 
; /**
;  *   get the parameter value
;  */
; static char* getStringParamValue(StringParam* param, char* buffer)
; {
	.dbline 57
;    buffer[0] = 0;
	clr R2
	movw R30,R10
	std z+0,R2
	.dbline 59
;    // call the accessor function if it exists
;    if (param->get != NULL)
	movw R30,R20
	adiw R30,3
	elpm R2,Z+
	elpm R3,Z
	tst R2
	brne X0
	tst R3
	breq L2
X0:
	.dbline 60
;    {
	.dbline 61
;       param->get(buffer);
	movw R16,R10
	movw R30,R20
	adiw R30,3
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	xcall xicallx
	.dbline 62
;    }
	xjmp L3
L2:
	.dbline 65
;    // otherwise just use the default value
;    else
;    {
	.dbline 66
;       cstrncpy(buffer, param->dval, param->maxlen);
	movw R30,R20
	adiw R30,2
	elpm R2,Z
	clr R3
	std y+1,R3
	std y+0,R2
	movw R30,R20
	elpm R18,Z+
	elpm R19,Z
	movw R16,R10
	xcall _cstrncpy
	.dbline 67
;       buffer[param->maxlen - 1] = 0;
	movw R30,R20
	adiw R30,2
	elpm R30,Z
	clr R31
	sbiw R30,1
	add R30,R10
	adc R31,R11
	clr R2
	std z+0,R2
	.dbline 68
;    }
L3:
	.dbline 69
;    return buffer;
	movw R16,R10
	.dbline -2
L1:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgset300C
	.dbsym r buffer 10 pc
	.dbsym r param 20 pkS[sStringParam]
	.dbend
	.dbfunc s getStringParamValueString _getStringParamValueString fpc
;           buff -> R12,R13
;          param -> R10,R11
	.even
_getStringParamValueString:
	xcall push_xgset003C
	movw R12,R18
	movw R10,R16
	.dbline -1
	.dbline 76
; }
; 
; /**
;  *   get the parameter value as a string
;  */
; static char* getStringParamValueString(StringParam* param, char* buff)
; {
	.dbline 78
;    // it is already a string
;    return getStringParamValue(param, buff);
	movw R18,R12
	movw R16,R10
	xcall _getStringParamValue
	.dbline -2
L4:
	.dbline 0 ; func end
	xjmp pop_xgset003C
	.dbsym r buff 12 pc
	.dbsym r param 10 pkS[sStringParam]
	.dbend
	.dbfunc s setStringParam _setStringParam fV
;            val -> R10,R11
;          param -> R20,R21
	.even
_setStringParam:
	xcall push_xgset300C
	movw R10,R18
	movw R20,R16
	.dbline -1
	.dbline 85
; }
; 
; /**
;  *   this is a private function to set the value once validated
;  */
; static void setStringParam(StringParam* param, char* val)
; {
	.dbline 86
;    if (param->set != NULL)
	movw R30,R20
	adiw R30,5
	elpm R2,Z+
	elpm R3,Z
	tst R2
	brne X1
	tst R3
	breq L6
X1:
	.dbline 87
;       param->set(val);
	movw R16,R10
	movw R30,R20
	adiw R30,5
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	xcall xicallx
L6:
	.dbline -2
L5:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r val 10 pc
	.dbsym r param 20 pkS[sStringParam]
	.dbend
	.dbfunc s setStringParamValue _setStringParamValue fc
;     constraint -> R12,R13
;            val -> R10,R11
;          param -> R20,R21
	.even
_setStringParamValue:
	xcall push_xgset303C
	movw R10,R18
	movw R20,R16
	.dbline -1
	.dbline 94
; }
; 
; /**
;  *   set the parameter value to the specified float
;  */
; static boolean setStringParamValue(StringParam* param, char* val)
; {
	.dbline 95
;    StringConstraint *constraint = param->constraint;
	movw R30,R20
	adiw R30,7
	elpm R12,Z+
	elpm R13,Z
	.dbline 98
; 
;    // if the value does not meet the constraint, reject it
;    if (constraint != NULL && !constraint->impl->isValid(constraint, val))
	tst R12
	brne X2
	tst R13
	breq L9
X2:
	movw R18,R10
	movw R16,R12
	movw R30,R12
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	adiw R30,1
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	xcall xicallx
	tst R16
	brne L9
X3:
	.dbline 99
;    {
	.dbline 100
;       return FALSE;
	clr R16
	xjmp L8
L9:
	.dbline 104
;    }
; 
;    else
;    {
	.dbline 105
;       setStringParam(param, val);
	movw R18,R10
	movw R16,R20
	xcall _setStringParam
	.dbline 106
;       return TRUE;
	ldi R16,1
	.dbline -2
L8:
	.dbline 0 ; func end
	xjmp pop_xgset303C
	.dbsym r constraint 12 pkS[sStringConstraint]
	.dbsym r val 10 pc
	.dbsym r param 20 pkS[sStringParam]
	.dbend
	.dbfunc s defaultStringParam _defaultStringParam fV
;         buffer -> y+2
;          param -> R10,R11
	.even
_defaultStringParam:
	st -y,R10
	st -y,R11
	movw R10,R16
	sbiw R28,34
	.dbline -1
	.dbline 114
;    }
; }
; 
; /**
;  *   set the parameter to its default value
;  */
; static void defaultStringParam(StringParam* param)
; {
	.dbline 117
;    // we have to copy the const string into a RAM string
;    char buffer[MAX_STRING_LENGTH];
;    cstrncpy(buffer, param->dval, MAX_STRING_LENGTH);
	ldi R24,32
	ldi R25,0
	std y+1,R25
	std y+0,R24
	movw R30,R10
	elpm R18,Z+
	elpm R19,Z
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _cstrncpy
	.dbline 118
;    buffer[MAX_STRING_LENGTH - 1] = 0;
	clr R2
	std y+33,R2
	.dbline 119
;    setStringParamValue(param, buffer);
	movw R18,R28
	subi R18,254  ; offset = 2
	sbci R19,255
	movw R16,R10
	xcall _setStringParamValue
	.dbline -2
L11:
	.dbline 0 ; func end
	adiw R28,34
	ld R11,y+
	ld R10,y+
	ret
	.dbsym l buffer 2 A[32:32]c
	.dbsym r param 10 pkS[sStringParam]
	.dbend
	.dbfunc s encodeStringParam _encodeStringParam fc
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
;           spar -> R22,R23
;     constraint -> R10,R11
;         buffer -> R20,R21
;          param -> R22,R23
	.even
_encodeStringParam:
	xcall push_xgsetF00C
	movw R20,R18
	movw R22,R16
	.dbline -1
	.dbline 127
; }
; 
; /**
;  *  encode the descriptor info to the specified byte array
;  *  implements ParamType.writeDesc().
;  */
; static uint8 encodeStringParam(Param *param, char* buffer)
; {
	.dbline 128
;    StringParam *spar = (StringParam*) param->data;
	movw R30,R22
	adiw R30,12
	elpm R22,Z+
	elpm R23,Z
	.dbline 129
;    StringConstraint *constraint = spar->constraint;
	movw R30,R22
	adiw R30,7
	elpm R10,Z+
	elpm R11,Z
	.dbline 130
;    if (constraint != NULL)
	tst R10
	brne X4
	tst R11
	breq L14
X4:
	.dbline 131
;    {
	.dbline 132
;       return constraint->impl->encode(constraint, buffer);
	movw R18,R20
	movw R16,R10
	movw R30,R10
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	adiw R30,3
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	xcall xicallx
	xjmp L13
L14:
	.dbline 135
;    }
;    else
;    {
	.dbline 136
;       buffer[0] = NULL_CONSTRAINT;
	clr R2
	movw R30,R20
	std z+0,R2
	.dbline 137
;       buffer[1] = NULL_LENGTH;
	std z+1,R2
	.dbline 138
;       return 2;
	ldi R16,2
	.dbline -2
L13:
	.dbline 0 ; func end
	xjmp pop_xgsetF00C
	.dbsym r spar 22 pkS[sStringParam]
	.dbsym r constraint 10 pkS[sStringConstraint]
	.dbsym r buffer 20 pc
	.dbsym r param 22 pkS[sParam]
	.dbend
	.dbfunc s readStringParamValue _readStringParamValue fc
;            len -> y+4
;         buffer -> R10,R11
;          param -> R20,R21
	.even
_readStringParamValue:
	xcall push_xgset300C
	movw R10,R18
	movw R20,R16
	.dbline -1
	.dbline 147
;    }
; }
; 
; /**
;  *  read the param value from the specified byte array
;  *  implements ParamType.readValue().
;  */
; static boolean readStringParamValue(Param *param, char* buffer, uint8 len)
; {
	.dbline 148
;    len = 0;  // eliminate compiler warning
	clr R0
	std y+4,R0
	.dbline 149
;    return setStringParamValue((StringParam*) param->data, buffer);
	movw R18,R10
	movw R30,R20
	adiw R30,12
	elpm R16,Z+
	elpm R17,Z
	xcall _setStringParamValue
	.dbline -2
L16:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym l len 4 c
	.dbsym r buffer 10 pc
	.dbsym r param 20 pkS[sParam]
	.dbend
	.dbfunc s writeStringParamValue _writeStringParamValue fc
;         buffer -> R10,R11
;          param -> R20,R21
	.even
_writeStringParamValue:
	xcall push_xgset300C
	movw R10,R18
	movw R20,R16
	.dbline -1
	.dbline 157
; }
; 
; /**
;  *  write the param value to the specified byte array
;  *  implements ParamType.writeValue().
;  */
; static uint8 writeStringParamValue(Param *param, char* buffer)
; {
	.dbline 158
;    getStringParamValue((StringParam*) param->data, buffer);
	movw R18,R10
	movw R30,R20
	adiw R30,12
	elpm R16,Z+
	elpm R17,Z
	xcall _getStringParamValue
	.dbline 159
;    return strlen(buffer) + 1;
	movw R16,R10
	xcall _strlen
	subi R16,255  ; offset = 1
	sbci R17,255
	.dbline -2
L17:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r buffer 10 pc
	.dbsym r param 20 pkS[sParam]
	.dbend
	.dbfunc s setStringParamRelative _setStringParamRelative fV
;          delta -> R1,R2
;          param -> R0,R1
	.even
_setStringParamRelative:
	.dbline -1
	.dbline 167
; }
; 
; /**
;  *  adjust the param value up or down the specified number of steps
;  *  implements ParamType.adjustValue().
;  */
; static void setStringParamRelative(Param *param, int delta)
; {
	.dbline -2
L18:
	.dbline 0 ; func end
	ret
	.dbsym l delta 2 I
	.dbsym l param 0 pkS[sParam]
	.dbend
	.dbfunc s setStringParamToDefault _setStringParamToDefault fV
;          param -> R20,R21
	.even
_setStringParamToDefault:
	st -y,R20
	st -y,R21
	movw R20,R16
	.dbline -1
	.dbline 176
;    // cannot perform relative set on a string
; }
; 
; /**
;  *  set the parameter to its default value
;  *  implements ParamType.setDefault().
;  */
; static void setStringParamToDefault(Param *param)
; {
	.dbline 177
;    defaultStringParam((StringParam*) param->data);
	movw R30,R20
	adiw R30,12
	elpm R16,Z+
	elpm R17,Z
	xcall _defaultStringParam
	.dbline -2
L19:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r param 20 pkS[sParam]
	.dbend
	.dbfunc s getStringParamToString _getStringParamToString fpc
;         buffer -> R10,R11
;          param -> R20,R21
	.even
_getStringParamToString:
	xcall push_xgset300C
	movw R10,R18
	movw R20,R16
	.dbline -1
	.dbline 185
; }
; 
; /**
;  *  write the value as a formatted string
;  *  implements ParamType.toString().
;  */
; static char* getStringParamToString(Param *param, char *buffer)
; {
	.dbline 186
;    return getStringParamValueString((StringParam*) param->data, buffer);
	movw R18,R10
	movw R30,R20
	adiw R30,12
	elpm R16,Z+
	elpm R17,Z
	xcall _getStringParamValueString
	.dbline -2
L20:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r buffer 10 pc
	.dbsym r param 20 pkS[sParam]
	.dbend
	.dbfunc s getStringParamSize _getStringParamSize fc
;           spar -> R20,R21
;          param -> R16,R17
	.even
_getStringParamSize:
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 194
; }
; 
; /**
;  *  get the data size
;  *  implements ParamType.getSize().
;  */
; static uint8 getStringParamSize(Param *param)
; {
	.dbline 195
;    StringParam *spar = (StringParam *) param->data;
	movw R30,R16
	adiw R30,12
	elpm R20,Z+
	elpm R21,Z
	.dbline 196
;    return spar->maxlen;
	movw R30,R20
	adiw R30,2
	elpm R16,Z
	.dbline -2
L21:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r spar 20 pkS[sStringParam]
	.dbsym r param 16 pkS[sParam]
	.dbend
	.area lit(rom, con, rel)
_stringParamType::
	.word PL_encodeStringParam
	.word PL_readStringParamValue
	.word PL_writeStringParamValue
	.word 0
	.word 0
	.word PL_setStringParamRelative
	.word PL_setStringParamToDefault
	.word PL_getStringParamToString
	.word PL_getStringParamSize
	.word 7
	.dbsym e stringParamType _stringParamType kS[sParamType]
; }
; 
; /**
;  *  Create a ParamType instance implementing StringParam
;  */
; ParamType stringParamType =
; {
;    encodeStringParam,
;    readStringParamValue,
;    writeStringParamValue,
;    NULL,            // readElement:   array access is not supported
;    NULL,            // writeElement:  array access is not supported
;    setStringParamRelative,
;    setStringParamToDefault,
;    getStringParamToString,
;    getStringParamSize,
;    STRING_PARAM_TYPE,
; };
	.area  func_lit
PL_getStringParamSize:	.word `_getStringParamSize
PL_getStringParamToString:	.word `_getStringParamToString
PL_setStringParamToDefault:	.word `_setStringParamToDefault
PL_setStringParamRelative:	.word `_setStringParamRelative
PL_writeStringParamValue:	.word `_writeStringParamValue
PL_readStringParamValue:	.word `_readStringParamValue
PL_encodeStringParam:	.word `_encodeStringParam
