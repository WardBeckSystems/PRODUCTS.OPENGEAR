	.module floatparam.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\params\floatparam.c
	.dbfunc s getFloatParamValue _getFloatParamValue fD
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
	.dbstruct 0 10 sFloatParam
	.dbfield 0 dval D
	.dbfield 4 get pfD
	.dbfield 6 set pfV
	.dbfield 8 constraint pkS[sFloatConstraint]
	.dbend
;          param -> R20,R21
	.even
_getFloatParamValue:
	st -y,R20
	st -y,R21
	movw R20,R16
	.dbline -1
	.dbline 56
; // Filename: floatparam.c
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
; // $Revision: 1.1 $ $Date: 2009/05/08 16:00:56 $                            
; //                                                                          
; // Description:
; //      Parameter database - float parameter
; 
; 
; #include <stdio.h>
; #include <string.h>
; 
; #include "common/binio.h"
; #include "params/floatparam.h" 
; #include "params/paramdef.h"
; 
; /**
;  *   get the parameter value as a float
;  */
; static float getFloatParamValue(FloatParam* param)
; {
	.dbline 57
;    if (param->get != NULL)
	movw R30,R20
	adiw R30,4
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
	adiw R30,4
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	xcall xicallx
	xjmp L1
L2:
	.dbline 60
;    else
;       return param->dval;
	movw R16,R20
	xcall elpm32
	.dbline -2
L1:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r param 20 pkS[sFloatParam]
	.dbend
	.dbfunc s getFloatParamValueString _getFloatParamValueString fpc
;            val -> y+6
;     constraint -> R20,R21
;           buff -> R10,R11
;      precision -> R12
;          param -> R22,R23
	.even
_getFloatParamValueString:
	xcall push_xgsetF03C
	mov R12,R18
	movw R22,R16
	sbiw R28,10
	ldd R10,y+18
	ldd R11,y+19
	.dbline -1
	.dbline 68
; }
; 
; /**
;  *   get the parameter value as a string
;  */
; static char* getFloatParamValueString(FloatParam* param, uint8 precision,
;                                       char* buff)
; {
	.dbline 69
;    FloatConstraint *constraint = param->constraint;
	movw R30,R22
	adiw R30,8
	elpm R20,Z+
	elpm R21,Z
	.dbline 70
;    float val = getFloatParamValue(param);
	movw R16,R22
	xcall _getFloatParamValue
	std y+6,R16
	std y+7,R17
	std y+8,R18
	std y+9,R19
	.dbline 72
; 
;    if (constraint != NULL && 4 <= constraint->length)
	cpi R20,0
	cpc R20,R21
	breq L5
X1:
	movw R30,R20
	adiw R30,2
	elpm R2,Z+
	elpm R3,Z
	ldi R24,4
	ldi R25,0
	cp R2,R24
	cpc R3,R25
	brlt L5
X2:
	.dbline 73
;       constraint->impl->toString(constraint, val, precision, buff);
	std y+5,R11
	std y+4,R10
	std y+2,R12
	ldd R2,y+6
	ldd R3,y+7
	ldd R4,y+8
	ldd R5,y+9
	std y+0,R4
	std y+1,R5
	movw R18,R2
	movw R16,R20
	movw R30,R20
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
;    else
;       csprintf(buff, "%.2f", val);
	ldd R2,y+6
	ldd R3,y+7
	ldd R4,y+8
	ldd R5,y+9
	std y+0,R2
	std y+1,R3
	std y+2,R4
	std y+3,R5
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
	adiw R28,10
	xjmp pop_xgsetF03C
	.dbsym l val 6 D
	.dbsym r constraint 20 pkS[sFloatConstraint]
	.dbsym r buff 10 pc
	.dbsym r precision 12 c
	.dbsym r param 22 pkS[sFloatParam]
	.dbend
	.dbfunc s setFloatParam _setFloatParam fV
;            val -> y+2
;          param -> R20,R21
	.even
_setFloatParam:
	st -y,r19
	st -y,r18
	st -y,R20
	st -y,R21
	movw R20,R16
	.dbline -1
	.dbline 84
; }
; 
; /**
;  *   this is a private function to set the value once validated
;  */
; static void setFloatParam(FloatParam* param, float val)
; {
	.dbline 85
;    if (param->set != NULL)
	movw R30,R20
	adiw R30,6
	elpm R2,Z+
	elpm R3,Z
	tst R2
	brne X3
	tst R3
	breq L9
X3:
	.dbline 86
;       param->set(val);
	ldd R16,y+2
	ldd R17,y+3
	ldd R18,y+4
	ldd R19,y+5
	movw R30,R20
	adiw R30,6
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	xcall xicallx
L9:
	.dbline -2
L8:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	adiw R28,2
	ret
	.dbsym l val 2 D
	.dbsym r param 20 pkS[sFloatParam]
	.dbend
	.dbfunc s setFloatParamValue _setFloatParamValue fc
;     constraint -> R10,R11
;            val -> y+6
;          param -> R20,R21
	.even
_setFloatParamValue:
	st -y,r19
	st -y,r18
	xcall push_xgset300C
	movw R20,R16
	sbiw R28,2
	.dbline -1
	.dbline 93
; }
; 
; /**
;  *   set the parameter value to the specified float
;  */
; static boolean setFloatParamValue(FloatParam* param, float val)
; {
	.dbline 94
;    FloatConstraint *constraint = param->constraint;
	movw R30,R20
	adiw R30,8
	elpm R10,Z+
	elpm R11,Z
	.dbline 97
; 
;    // if the value does not meet the constraint, reject it
;    if (constraint != NULL && !constraint->impl->isValid(constraint, val))
	tst R10
	brne X4
	tst R11
	breq L12
X4:
	ldd R2,y+6
	ldd R3,y+7
	ldd R4,y+8
	ldd R5,y+9
	std y+0,R4
	std y+1,R5
	movw R18,R2
	movw R16,R10
	movw R30,R10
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
X5:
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
;       setFloatParam(param, val);
	ldd R2,y+6
	ldd R3,y+7
	ldd R4,y+8
	ldd R5,y+9
	std y+0,R4
	std y+1,R5
	movw R18,R2
	movw R16,R20
	xcall _setFloatParam
	.dbline 105
;       return TRUE;
	ldi R16,1
	.dbline -2
L11:
	.dbline 0 ; func end
	adiw R28,2
	xcall pop_xgset300C
	adiw R28,2
	ret
	.dbsym r constraint 10 pkS[sFloatConstraint]
	.dbsym l val 6 D
	.dbsym r param 20 pkS[sFloatParam]
	.dbend
	.dbfunc s nudgeFloatParam _nudgeFloatParam fD
;            val -> y+6
;     constraint -> R12,R13
;          delta -> R10,R11
;      precision -> R14
;          param -> R20,R21
	.even
_nudgeFloatParam:
	xcall push_xgset30FC
	mov R14,R18
	movw R20,R16
	sbiw R28,10
	ldd R10,y+18
	ldd R11,y+19
	.dbline -1
	.dbline 113
;    }
; }
; 
; /**
;  *   adjust the value up or down by delta
;  */
; static float nudgeFloatParam(FloatParam* param, uint8 precision, int delta)
; {
	.dbline 114
;    FloatConstraint *constraint = param->constraint;
	movw R30,R20
	adiw R30,8
	elpm R12,Z+
	elpm R13,Z
	.dbline 115
;    float val = getFloatParamValue(param);
	movw R16,R20
	xcall _getFloatParamValue
	std y+6,R16
	std y+7,R17
	std y+8,R18
	std y+9,R19
	.dbline 117
; 
;    if (constraint != NULL)
	tst R12
	brne X6
	tst R13
	breq L15
X6:
	.dbline 118
;       val = constraint->impl->adjust(constraint, precision, val, delta);
	std y+5,R11
	std y+4,R10
	ldd R2,y+6
	ldd R3,y+7
	ldd R4,y+8
	ldd R5,y+9
	std y+0,R2
	std y+1,R3
	std y+2,R4
	std y+3,R5
	mov R18,R14
	movw R16,R12
	movw R30,R12
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	adiw R30,5
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	xcall xicallx
	std y+6,R16
	std y+7,R17
	std y+8,R18
	std y+9,R19
	xjmp L16
L15:
	.dbline 120
;    else 
;       val += delta;
	ldd R2,y+6
	ldd R3,y+7
	ldd R4,y+8
	ldd R5,y+9
	movw R16,R10
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	movw R16,R2
	movw R18,R4
	xcall fpadd2
	std y+6,R16
	std y+7,R17
	std y+8,R18
	std y+9,R19
L16:
	.dbline 122
;    
;    if (param->set != NULL)
	movw R30,R20
	adiw R30,6
	elpm R2,Z+
	elpm R3,Z
	tst R2
	brne X7
	tst R3
	breq L17
X7:
	.dbline 123
;       param->set(val);
	ldd R16,y+6
	ldd R17,y+7
	ldd R18,y+8
	ldd R19,y+9
	movw R30,R20
	adiw R30,6
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	xcall xicallx
L17:
	.dbline 125
; 
;    return getFloatParamValue(param);
	movw R16,R20
	xcall _getFloatParamValue
	.dbline -2
L14:
	.dbline 0 ; func end
	adiw R28,10
	xjmp pop_xgset30FC
	.dbsym l val 6 D
	.dbsym r constraint 12 pkS[sFloatConstraint]
	.dbsym r delta 10 I
	.dbsym r precision 14 c
	.dbsym r param 20 pkS[sFloatParam]
	.dbend
	.dbfunc s defaultFloatParam _defaultFloatParam fV
;          param -> R10,R11
	.even
_defaultFloatParam:
	st -y,R10
	st -y,R11
	movw R10,R16
	sbiw R28,2
	.dbline -1
	.dbline 132
; }
; 
; /**
;  *   set the parameter to its default value
;  */
; static void defaultFloatParam(FloatParam* param)
; {
	.dbline 133
;    setFloatParamValue(param, param->dval);
	movw R16,R10
	xcall elpm32
	std y+0,R18
	std y+1,R19
	movw R18,R16
	movw R16,R10
	xcall _setFloatParamValue
	.dbline -2
L19:
	.dbline 0 ; func end
	adiw R28,2
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r param 10 pkS[sFloatParam]
	.dbend
	.dbfunc s encodeFloatParam _encodeFloatParam fc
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
;           fpar -> R22,R23
;     constraint -> R10,R11
;         buffer -> R20,R21
;          param -> R22,R23
	.even
_encodeFloatParam:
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
; static uint8 encodeFloatParam(Param *param, char* buffer)
; {
	.dbline 142
;    FloatParam *fpar = (FloatParam*) param->data;
	movw R30,R22
	adiw R30,12
	elpm R22,Z+
	elpm R23,Z
	.dbline 143
;    FloatConstraint *constraint = fpar->constraint;
	movw R30,R22
	adiw R30,8
	elpm R10,Z+
	elpm R11,Z
	.dbline 144
;    if (constraint != NULL)
	tst R10
	brne X8
	tst R11
	breq L21
X8:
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
	adiw R30,7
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
	.dbsym r fpar 22 pkS[sFloatParam]
	.dbsym r constraint 10 pkS[sFloatConstraint]
	.dbsym r buffer 20 pc
	.dbsym r param 22 pkS[sParam]
	.dbend
	.dbfunc s readFloatParamValue _readFloatParamValue fc
;          value -> y+2
;            len -> y+10
;         buffer -> R10,R11
;          param -> R20,R21
	.even
_readFloatParamValue:
	xcall push_xgset300C
	movw R10,R18
	movw R20,R16
	sbiw R28,6
	.dbline -1
	.dbline 161
;    }
; }
; 
; /**
;  *  read the param value from the specified byte array
;  *  implements ParamType.readValue().
;  */
; static boolean readFloatParamValue(Param *param, char* buffer, uint8 len)
; {
	.dbline 162
;    if (len >= FLOAT_PARAM_SIZE)
	ldd R24,y+10
	cpi R24,4
	brlo L24
X9:
	.dbline 163
;    {
	.dbline 164
;       float value = readFloat(buffer);
	movw R16,R10
	xcall _readFloat
	std y+2,R16
	std y+3,R17
	std y+4,R18
	std y+5,R19
	.dbline 165
;       return setFloatParamValue((FloatParam*) param->data, value);
	ldd R2,y+2
	ldd R3,y+3
	ldd R4,y+4
	ldd R5,y+5
	std y+0,R4
	std y+1,R5
	movw R18,R2
	movw R30,R20
	adiw R30,12
	elpm R16,Z+
	elpm R17,Z
	xcall _setFloatParamValue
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
	adiw R28,6
	xjmp pop_xgset300C
	.dbsym l value 2 D
	.dbsym l len 10 c
	.dbsym r buffer 10 pc
	.dbsym r param 20 pkS[sParam]
	.dbend
	.dbfunc s writeFloatParamValue _writeFloatParamValue fc
;          value -> y+2
;         buffer -> R10,R11
;          param -> R20,R21
	.even
_writeFloatParamValue:
	xcall push_xgset300C
	movw R10,R18
	movw R20,R16
	sbiw R28,6
	.dbline -1
	.dbline 176
; }
; 
; /**
;  *  write the param value to the specified byte array
;  *  implements ParamType.writeValue().
;  */
; static uint8 writeFloatParamValue(Param *param, char* buffer)
; {
	.dbline 177
;    float value = getFloatParamValue((FloatParam*) param->data);
	movw R30,R20
	adiw R30,12
	elpm R16,Z+
	elpm R17,Z
	xcall _getFloatParamValue
	std y+2,R16
	std y+3,R17
	std y+4,R18
	std y+5,R19
	.dbline 178
;    writeFloat(value, buffer);
	std y+1,R11
	std y+0,R10
	ldd R16,y+2
	ldd R17,y+3
	ldd R18,y+4
	ldd R19,y+5
	xcall _writeFloat
	.dbline 179
;    return FLOAT_PARAM_SIZE;
	ldi R16,4
	.dbline -2
L26:
	.dbline 0 ; func end
	adiw R28,6
	xjmp pop_xgset300C
	.dbsym l value 2 D
	.dbsym r buffer 10 pc
	.dbsym r param 20 pkS[sParam]
	.dbend
	.dbfunc s setFloatParamRelative _setFloatParamRelative fV
;          delta -> R10,R11
;          param -> R20,R21
	.even
_setFloatParamRelative:
	xcall push_xgset300C
	movw R10,R18
	movw R20,R16
	sbiw R28,2
	.dbline -1
	.dbline 187
; }
; 
; /**
;  *  adjust the param value up or down the specified number of steps
;  *  implements ParamType.adjustValue().
;  */
; static void setFloatParamRelative(Param *param, int delta)
; {
	.dbline 188
;    nudgeFloatParam((FloatParam*) param->data, param->precision, delta);
	std y+1,R11
	std y+0,R10
	movw R30,R20
	adiw R30,8
	elpm R18,Z
	movw R30,R20
	adiw R30,12
	elpm R16,Z+
	elpm R17,Z
	xcall _nudgeFloatParam
	.dbline -2
L27:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgset300C
	.dbsym r delta 10 I
	.dbsym r param 20 pkS[sParam]
	.dbend
	.dbfunc s setFloatParamToDefault _setFloatParamToDefault fV
;          param -> R20,R21
	.even
_setFloatParamToDefault:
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
; static void setFloatParamToDefault(Param *param)
; {
	.dbline 197
;    defaultFloatParam((FloatParam*) param->data);
	movw R30,R20
	adiw R30,12
	elpm R16,Z+
	elpm R17,Z
	xcall _defaultFloatParam
	.dbline -2
L28:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r param 20 pkS[sParam]
	.dbend
	.dbfunc s getFloatParamToString _getFloatParamToString fpc
;         buffer -> R10,R11
;          param -> R20,R21
	.even
_getFloatParamToString:
	xcall push_xgset300C
	movw R10,R18
	movw R20,R16
	sbiw R28,2
	.dbline -1
	.dbline 205
; }
; 
; /**
;  *  write the value as a formatted string
;  *  implements ParamType.toString().
;  */
; static char* getFloatParamToString(Param *param, char *buffer)
; {
	.dbline 206
;    return getFloatParamValueString((FloatParam*) param->data,
	std y+1,R11
	std y+0,R10
	movw R30,R20
	adiw R30,8
	elpm R18,Z
	movw R30,R20
	adiw R30,12
	elpm R16,Z+
	elpm R17,Z
	xcall _getFloatParamValueString
	.dbline -2
L29:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgset300C
	.dbsym r buffer 10 pc
	.dbsym r param 20 pkS[sParam]
	.dbend
	.dbfunc s getFloatParamSize _getFloatParamSize fc
;          param -> R16,R17
	.even
_getFloatParamSize:
	.dbline -1
	.dbline 215
;                                    param->precision, buffer);
; }
; 
; /**
;  *  get the data size
;  *  implements ParamType.getSize().
;  */
; static uint8 getFloatParamSize(Param *param)
; {
	.dbline 216
;    param = NULL;  // eliminate compiler warning
	.dbline 217
;    return FLOAT_PARAM_SIZE;
	ldi R16,4
	.dbline -2
L30:
	.dbline 0 ; func end
	ret
	.dbsym r param 16 pkS[sParam]
	.dbend
	.area lit(rom, con, rel)
_floatParamType::
	.word PL_encodeFloatParam
	.word PL_readFloatParamValue
	.word PL_writeFloatParamValue
	.word 0
	.word 0
	.word PL_setFloatParamRelative
	.word PL_setFloatParamToDefault
	.word PL_getFloatParamToString
	.word PL_getFloatParamSize
	.word 6
	.dbsym e floatParamType _floatParamType kS[sParamType]
L7:
	.byte 37,46,50,'f,0
; }
; 
; /**
;  *  Create a ParamType instance implementing FloatParam
;  */
; ParamType floatParamType =
; {
;    encodeFloatParam,
;    readFloatParamValue,
;    writeFloatParamValue,
;    NULL,            // readElement:   array access is not supported
;    NULL,            // writeElement:  array access is not supported
;    setFloatParamRelative,
;    setFloatParamToDefault,
;    getFloatParamToString,
;    getFloatParamSize,
;    FLOAT_PARAM_TYPE,
; };
	.area  func_lit
PL_getFloatParamSize:	.word `_getFloatParamSize
PL_getFloatParamToString:	.word `_getFloatParamToString
PL_setFloatParamToDefault:	.word `_setFloatParamToDefault
PL_setFloatParamRelative:	.word `_setFloatParamRelative
PL_writeFloatParamValue:	.word `_writeFloatParamValue
PL_readFloatParamValue:	.word `_readFloatParamValue
PL_encodeFloatParam:	.word `_encodeFloatParam
