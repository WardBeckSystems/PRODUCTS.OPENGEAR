	.module intparam.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\params\intparam.c
	.dbfunc s getIntParamValue _getIntParamValue fI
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
;          param -> R20,R21
	.even
_getIntParamValue:
	st -y,R20
	st -y,R21
	movw R20,R16
	.dbline -1
	.dbline 56
; // Filename: intparam.c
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
; //      Parameter database - integer parameter
; 
; 
; #include <stdio.h>
; #include <string.h>
; 
; #include "common/binio.h"
; #include "params/intparam.h"
; #include "params/paramdef.h"
; 
; /**
;  *   get the parameter value as an int
;  */
; static int getIntParamValue(IntParam* param)
; {
	.dbline 57
;    if (param->get != NULL)
	movw R30,R20
	adiw R30,2
	elpm R2,Z+
	elpm R3,Z
	tst R2
	brne X0
	tst R3
	breq L2
X0:
	.dbline 58
;       return param->get();
	movw R30,R20
	adiw R30,2
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	xcall xicallx
	xjmp L1
L2:
	.dbline 60
;    else
;       return param->dval;
	movw R30,R20
	elpm R16,Z+
	elpm R17,Z
	.dbline -2
L1:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r param 20 pkS[sIntParam]
	.dbend
	.dbfunc s getIntParamValueString _getIntParamValueString fpc
;            val -> R12,R13
;     constraint -> R14,R15
;           buff -> R10,R11
;          param -> R20,R21
	.even
_getIntParamValueString:
	xcall push_xgset30FC
	movw R10,R18
	movw R20,R16
	sbiw R28,2
	.dbline -1
	.dbline 67
; }
; 
; /**
;  *   get the parameter value as a string
;  */
; static char* getIntParamValueString(IntParam* param, char* buff)
; {
	.dbline 68
;    IntConstraint *constraint = param->constraint;
	movw R30,R20
	adiw R30,6
	elpm R14,Z+
	elpm R15,Z
	.dbline 69
;    int val = getIntParamValue(param);
	movw R16,R20
	xcall _getIntParamValue
	movw R12,R16
	.dbline 71
; 
;    if (constraint != NULL)
	tst R14
	brne X1
	tst R15
	breq L5
X1:
	.dbline 72
;       constraint->impl->toString(param->constraint, val, buff);
	std y+1,R11
	std y+0,R10
	movw R18,R12
	movw R30,R20
	adiw R30,6
	elpm R16,Z+
	elpm R17,Z
	movw R30,R14
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	adiw R30,3
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	xcall xicallx
	xjmp L6
L5:
	.dbline 75
; 
;    else
;       csprintf(buff, "%d", val);
	std y+1,R13
	std y+0,R12
	ldi R18,<L7
	ldi R19,>L7
	movw R16,R10
	xcall _csprintf
L6:
	.dbline 77
; 
;    return buff;
	movw R16,R10
	.dbline -2
L4:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgset30FC
	.dbsym r val 12 I
	.dbsym r constraint 14 pkS[sIntConstraint]
	.dbsym r buff 10 pc
	.dbsym r param 20 pkS[sIntParam]
	.dbend
	.dbfunc s setIntParam _setIntParam fV
;            val -> R10,R11
;          param -> R20,R21
	.even
_setIntParam:
	xcall push_xgset300C
	movw R10,R18
	movw R20,R16
	.dbline -1
	.dbline 84
; }
; 
; /**
;  *   this is a private function to set the value once validated
;  */
; static void setIntParam(IntParam* param, int val)
; {
	.dbline 85
;    if (param->set != NULL)
	movw R30,R20
	adiw R30,4
	elpm R2,Z+
	elpm R3,Z
	tst R2
	brne X2
	tst R3
	breq L9
X2:
	.dbline 86
;       param->set(val);
	movw R16,R10
	movw R30,R20
	adiw R30,4
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	xcall xicallx
L9:
	.dbline -2
L8:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r val 10 I
	.dbsym r param 20 pkS[sIntParam]
	.dbend
	.dbfunc s setIntParamValue _setIntParamValue fc
;     constraint -> R12,R13
;            val -> R10,R11
;          param -> R20,R21
	.even
_setIntParamValue:
	xcall push_xgset303C
	movw R10,R18
	movw R20,R16
	.dbline -1
	.dbline 93
; }
; 
; /**
;  *   set the parameter value to the specified int
;  */
; static boolean setIntParamValue(IntParam* param, int val)
; {
	.dbline 94
;    IntConstraint *constraint = param->constraint;
	movw R30,R20
	adiw R30,6
	elpm R12,Z+
	elpm R13,Z
	.dbline 97
; 
;    // if the value does not meet the constraint, reject it
;    if (constraint != NULL && !constraint->impl->isValid(constraint, val))
	tst R12
	brne X3
	tst R13
	breq L12
X3:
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
	brne L12
X4:
	.dbline 98
;    {
	.dbline 99
;       return FALSE;
	clr R16
	xjmp L11
L12:
	.dbline 103
;    }
; 
;    else
;    {
	.dbline 104
;       setIntParam(param, val);
	movw R18,R10
	movw R16,R20
	xcall _setIntParam
	.dbline 105
;       return TRUE;
	ldi R16,1
	.dbline -2
L11:
	.dbline 0 ; func end
	xjmp pop_xgset303C
	.dbsym r constraint 12 pkS[sIntConstraint]
	.dbsym r val 10 I
	.dbsym r param 20 pkS[sIntParam]
	.dbend
	.dbfunc s nudgeIntParam _nudgeIntParam fI
;     constraint -> R14,R15
;            val -> R10,R11
;          delta -> R12,R13
;          param -> R20,R21
	.even
_nudgeIntParam:
	xcall push_xgset30FC
	movw R12,R18
	movw R20,R16
	sbiw R28,2
	.dbline -1
	.dbline 113
;    }
; }
; 
; /**
;  *   adjust the value up or down by delta
;  */
; static int nudgeIntParam(IntParam* param, int delta)
; {
	.dbline 114
;    IntConstraint *constraint = param->constraint;
	movw R30,R20
	adiw R30,6
	elpm R14,Z+
	elpm R15,Z
	.dbline 115
;    int val = getIntParamValue(param);
	movw R16,R20
	xcall _getIntParamValue
	movw R10,R16
	.dbline 117
; 
;    if (constraint != NULL)
	tst R14
	brne X5
	tst R15
	breq L15
X5:
	.dbline 118
;       val = constraint->impl->adjust(param->constraint, val, delta);
	std y+1,R13
	std y+0,R12
	movw R18,R10
	movw R30,R20
	adiw R30,6
	elpm R16,Z+
	elpm R17,Z
	movw R30,R14
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	adiw R30,5
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	xcall xicallx
	movw R10,R16
	xjmp L16
L15:
	.dbline 120
;    else 
;       val += delta;
	add R10,R12
	adc R11,R13
L16:
	.dbline 122
;    
;    if (param->set != NULL)
	movw R30,R20
	adiw R30,4
	elpm R2,Z+
	elpm R3,Z
	tst R2
	brne X6
	tst R3
	breq L17
X6:
	.dbline 123
;       param->set(val);
	movw R16,R10
	movw R30,R20
	adiw R30,4
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	xcall xicallx
L17:
	.dbline 125
; 
;    return getIntParamValue(param);
	movw R16,R20
	xcall _getIntParamValue
	movw R10,R16
	.dbline -2
L14:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgset30FC
	.dbsym r constraint 14 pkS[sIntConstraint]
	.dbsym r val 10 I
	.dbsym r delta 12 I
	.dbsym r param 20 pkS[sIntParam]
	.dbend
	.dbfunc s defaultIntParam _defaultIntParam fV
;          param -> R10,R11
	.even
_defaultIntParam:
	st -y,R10
	st -y,R11
	movw R10,R16
	.dbline -1
	.dbline 132
; }
; 
; /**
;  *   set the parameter to its default value
;  */
; static void defaultIntParam(IntParam* param)
; {
	.dbline 133
;    setIntParamValue(param, param->dval);
	movw R30,R10
	elpm R18,Z+
	elpm R19,Z
	movw R16,R10
	xcall _setIntParamValue
	.dbline -2
L19:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r param 10 pkS[sIntParam]
	.dbend
	.dbfunc s encodeIntParam _encodeIntParam fc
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
;         intpar -> R22,R23
;     constraint -> R10,R11
;         buffer -> R20,R21
;          param -> R22,R23
	.even
_encodeIntParam:
	xcall push_xgsetF00C
	movw R20,R18
	movw R22,R16
	.dbline -1
	.dbline 141
; }
; 
; /**
;  *  encode the descriptor info to the specified byte array
;  *  implements ParamType.writeDesc().
;  */
; static uint8 encodeIntParam(Param *param, char* buffer)
; {
	.dbline 142
;    IntParam *intpar = (IntParam*) param->data;
	movw R30,R22
	adiw R30,12
	elpm R22,Z+
	elpm R23,Z
	.dbline 143
;    IntConstraint *constraint = intpar->constraint;
	movw R30,R22
	adiw R30,6
	elpm R10,Z+
	elpm R11,Z
	.dbline 144
;    if (constraint != NULL)
	tst R10
	brne X7
	tst R11
	breq L21
X7:
	.dbline 145
;    {
	.dbline 146
;       return constraint->impl->encode(constraint, buffer);
	movw R18,R20
	movw R16,R10
	movw R30,R10
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	adiw R30,9
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	xcall xicallx
	xjmp L20
L21:
	.dbline 149
;    }
;    else
;    {
	.dbline 150
;       buffer[0] = 0;
	clr R2
	movw R30,R20
	std z+0,R2
	.dbline 151
;       buffer[1] = 0;
	std z+1,R2
	.dbline 152
;       return 2;
	ldi R16,2
	.dbline -2
L20:
	.dbline 0 ; func end
	xjmp pop_xgsetF00C
	.dbsym r intpar 22 pkS[sIntParam]
	.dbsym r constraint 10 pkS[sIntConstraint]
	.dbsym r buffer 20 pc
	.dbsym r param 22 pkS[sParam]
	.dbend
	.dbfunc s readIntParamValue _readIntParamValue fc
;          value -> R10,R11
;            len -> y+4
;         buffer -> R10,R11
;          param -> R20,R21
	.even
_readIntParamValue:
	xcall push_xgset300C
	movw R10,R18
	movw R20,R16
	.dbline -1
	.dbline 161
;    }
; }
; 
; /**
;  *  read the param value from the specified byte array
;  *  implements ParamType.readValue().
;  */
; static boolean readIntParamValue(Param *param, char* buffer, uint8 len)
; {
	.dbline 162
;    if (len >= INT_PARAM_SIZE)
	ldd R24,y+4
	cpi R24,2
	brlo L24
X8:
	.dbline 163
;    {
	.dbline 164
;       int value = readUint(buffer);
	movw R16,R10
	xcall _readUint
	movw R10,R16
	.dbline 165
;       return setIntParamValue((IntParam*) param->data, value);
	movw R18,R10
	movw R30,R20
	adiw R30,12
	elpm R16,Z+
	elpm R17,Z
	xcall _setIntParamValue
	xjmp L23
L24:
	.dbline 168
;    }
;    else
;       return FALSE;
	clr R16
	.dbline -2
L23:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r value 10 I
	.dbsym l len 4 c
	.dbsym r buffer 10 pc
	.dbsym r param 20 pkS[sParam]
	.dbend
	.dbfunc s writeIntParamValue _writeIntParamValue fc
;          value -> R10,R11
;         buffer -> R12,R13
;          param -> R20,R21
	.even
_writeIntParamValue:
	xcall push_xgset303C
	movw R12,R18
	movw R20,R16
	.dbline -1
	.dbline 176
; }
; 
; /**
;  *  write the param value to the specified byte array
;  *  implements ParamType.writeValue().
;  */
; static uint8 writeIntParamValue(Param *param, char* buffer)
; {
	.dbline 177
;    int value = getIntParamValue((IntParam*) param->data);
	movw R30,R20
	adiw R30,12
	elpm R16,Z+
	elpm R17,Z
	xcall _getIntParamValue
	movw R10,R16
	.dbline 178
;    writeUint(value, buffer);
	movw R18,R12
	xcall _writeUint
	.dbline 179
;    return INT_PARAM_SIZE;
	ldi R16,2
	.dbline -2
L26:
	.dbline 0 ; func end
	xjmp pop_xgset303C
	.dbsym r value 10 I
	.dbsym r buffer 12 pc
	.dbsym r param 20 pkS[sParam]
	.dbend
	.dbfunc s setIntParamRelative _setIntParamRelative fV
;          delta -> R10,R11
;          param -> R20,R21
	.even
_setIntParamRelative:
	xcall push_xgset300C
	movw R10,R18
	movw R20,R16
	.dbline -1
	.dbline 187
; }
; 
; /**
;  *  adjust the param value up or down the specified number of steps
;  *  implements ParamType.adjustValue().
;  */
; static void setIntParamRelative(Param *param, int delta)
; {
	.dbline 188
;    nudgeIntParam((IntParam*) param->data, delta);
	movw R18,R10
	movw R30,R20
	adiw R30,12
	elpm R16,Z+
	elpm R17,Z
	xcall _nudgeIntParam
	.dbline -2
L27:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r delta 10 I
	.dbsym r param 20 pkS[sParam]
	.dbend
	.dbfunc s setIntParamToDefault _setIntParamToDefault fV
;          param -> R20,R21
	.even
_setIntParamToDefault:
	st -y,R20
	st -y,R21
	movw R20,R16
	.dbline -1
	.dbline 196
; }
; 
; /**
;  *  set the parameter to its default value
;  *  implements ParamType.setDefault().
;  */
; static void setIntParamToDefault(Param *param)
; {
	.dbline 197
;    defaultIntParam((IntParam*) param->data);
	movw R30,R20
	adiw R30,12
	elpm R16,Z+
	elpm R17,Z
	xcall _defaultIntParam
	.dbline -2
L28:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r param 20 pkS[sParam]
	.dbend
	.dbfunc s getIntParamToString _getIntParamToString fpc
;         buffer -> R10,R11
;          param -> R20,R21
	.even
_getIntParamToString:
	xcall push_xgset300C
	movw R10,R18
	movw R20,R16
	.dbline -1
	.dbline 205
; }
; 
; /**
;  *  write the value as a formatted string
;  *  implements ParamType.toString().
;  */
; static char* getIntParamToString(Param *param, char *buffer)
; {
	.dbline 206
;    return getIntParamValueString((IntParam*) param->data, buffer);
	movw R18,R10
	movw R30,R20
	adiw R30,12
	elpm R16,Z+
	elpm R17,Z
	xcall _getIntParamValueString
	.dbline -2
L29:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r buffer 10 pc
	.dbsym r param 20 pkS[sParam]
	.dbend
	.dbfunc s getIntParamSize _getIntParamSize fc
;          param -> R16,R17
	.even
_getIntParamSize:
	.dbline -1
	.dbline 214
; }
; 
; /**
;  *  get the data size
;  *  implements ParamType.getSize().
;  */
; static uint8 getIntParamSize(Param *param)
; {
	.dbline 215
;    param = NULL;  // eliminate compiler warning
	.dbline 216
;    return INT_PARAM_SIZE;
	ldi R16,2
	.dbline -2
L30:
	.dbline 0 ; func end
	ret
	.dbsym r param 16 pkS[sParam]
	.dbend
	.area lit(rom, con, rel)
_intParamType::
	.word PL_encodeIntParam
	.word PL_readIntParamValue
	.word PL_writeIntParamValue
	.word 0
	.word 0
	.word PL_setIntParamRelative
	.word PL_setIntParamToDefault
	.word PL_getIntParamToString
	.word PL_getIntParamSize
	.word 2
	.dbsym e intParamType _intParamType kS[sParamType]
L7:
	.byte 37,'d,0
; }
; 
; /**
;  *  Create a ParamType instance implementing IntParam
;  */
; ParamType intParamType =
; {
;    encodeIntParam,
;    readIntParamValue,
;    writeIntParamValue,
;    NULL,            // readElement:   array access is not supported
;    NULL,            // writeElement:  array access is not supported
;    setIntParamRelative,
;    setIntParamToDefault,
;    getIntParamToString,
;    getIntParamSize,
;    INT_PARAM_TYPE,
; };
	.area  func_lit
PL_getIntParamSize:	.word `_getIntParamSize
PL_getIntParamToString:	.word `_getIntParamToString
PL_setIntParamToDefault:	.word `_setIntParamToDefault
PL_setIntParamRelative:	.word `_setIntParamRelative
PL_writeIntParamValue:	.word `_writeIntParamValue
PL_readIntParamValue:	.word `_readIntParamValue
PL_encodeIntParam:	.word `_encodeIntParam
