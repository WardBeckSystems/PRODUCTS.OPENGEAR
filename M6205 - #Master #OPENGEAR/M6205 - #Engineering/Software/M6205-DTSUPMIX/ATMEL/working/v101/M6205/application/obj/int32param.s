	.module int32param.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\params\int32param.c
	.dbfunc s getInt32ParamValue _getInt32ParamValue fL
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
;          param -> R20,R21
	.even
_getInt32ParamValue:
	st -y,R20
	st -y,R21
	movw R20,R16
	.dbline -1
	.dbline 56
; // Filename: int32param.c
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
; //      Parameter database - int32 parameter
; 
; 
; #include <stdio.h>
; #include <string.h>
; 
; #include "common/binio.h"
; #include "params/int32param.h"
; #include "params/paramdef.h"
; 
; /**
;  *   get the parameter value as a int32
;  */
; static int32 getInt32ParamValue(Int32Param* param)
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
	.dbsym r param 20 pkS[sInt32Param]
	.dbend
	.dbfunc s getInt32ParamValueString _getInt32ParamValueString fpc
;            val -> y+4
;     constraint -> R12,R13
;           buff -> R10,R11
;          param -> R20,R21
	.even
_getInt32ParamValueString:
	xcall push_xgset303C
	movw R10,R18
	movw R20,R16
	sbiw R28,8
	.dbline -1
	.dbline 67
; }
; 
; /**
;  *   get the parameter value as a string
;  */
; static char* getInt32ParamValueString(Int32Param* param, char* buff)
; {
	.dbline 68
;    Int32Constraint *constraint = param->constraint;
	movw R30,R20
	adiw R30,8
	elpm R12,Z+
	elpm R13,Z
	.dbline 69
;    int32 val = getInt32ParamValue(param);
	movw R16,R20
	xcall _getInt32ParamValue
	std y+4,R16
	std y+5,R17
	std y+6,R18
	std y+7,R19
	.dbline 71
; 
;    if (constraint != NULL)
	tst R12
	brne X1
	tst R13
	breq L5
X1:
	.dbline 72
;       constraint->impl->toString(constraint, val, buff);
	std y+3,R11
	std y+2,R10
	ldd R2,y+4
	ldd R3,y+5
	ldd R4,y+6
	ldd R5,y+7
	std y+0,R4
	std y+1,R5
	movw R18,R2
	movw R16,R12
	movw R30,R12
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
;       csprintf(buff, "%.2f", val);
	ldd R2,y+4
	ldd R3,y+5
	ldd R4,y+6
	ldd R5,y+7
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
	adiw R28,8
	xjmp pop_xgset303C
	.dbsym l val 4 L
	.dbsym r constraint 12 pkS[sInt32Constraint]
	.dbsym r buff 10 pc
	.dbsym r param 20 pkS[sInt32Param]
	.dbend
	.dbfunc s setInt32Param _setInt32Param fV
;            val -> y+2
;          param -> R20,R21
	.even
_setInt32Param:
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
; static void setInt32Param(Int32Param* param, int32 val)
; {
	.dbline 85
;    if (param->set != NULL)
	movw R30,R20
	adiw R30,6
	elpm R2,Z+
	elpm R3,Z
	tst R2
	brne X2
	tst R3
	breq L9
X2:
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
	.dbsym l val 2 L
	.dbsym r param 20 pkS[sInt32Param]
	.dbend
	.dbfunc s setInt32ParamValue _setInt32ParamValue fc
;     constraint -> R10,R11
;            val -> y+6
;          param -> R20,R21
	.even
_setInt32ParamValue:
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
;  *   set the parameter value to the specified int32
;  */
; static boolean setInt32ParamValue(Int32Param* param, int32 val)
; {
	.dbline 94
;    Int32Constraint *constraint = param->constraint;
	movw R30,R20
	adiw R30,8
	elpm R10,Z+
	elpm R11,Z
	.dbline 97
; 
;    // if the value does not meet the constraint, reject it
;    if (constraint != NULL && !constraint->impl->isValid(constraint, val))
	tst R10
	brne X3
	tst R11
	breq L12
X3:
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
;       setInt32Param(param, val);
	ldd R2,y+6
	ldd R3,y+7
	ldd R4,y+8
	ldd R5,y+9
	std y+0,R4
	std y+1,R5
	movw R18,R2
	movw R16,R20
	xcall _setInt32Param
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
	.dbsym r constraint 10 pkS[sInt32Constraint]
	.dbsym l val 6 L
	.dbsym r param 20 pkS[sInt32Param]
	.dbend
	.dbfunc s nudgeInt32Param _nudgeInt32Param fL
;            val -> y+4
;     constraint -> R12,R13
;          delta -> R10,R11
;          param -> R20,R21
	.even
_nudgeInt32Param:
	xcall push_xgset303C
	movw R10,R18
	movw R20,R16
	sbiw R28,8
	.dbline -1
	.dbline 113
;    }
; }
; 
; /**
;  *   adjust the value up or down by delta
;  */
; static int32 nudgeInt32Param(Int32Param* param, int delta)
; {
	.dbline 114
;    Int32Constraint *constraint = param->constraint;
	movw R30,R20
	adiw R30,8
	elpm R12,Z+
	elpm R13,Z
	.dbline 115
;    int32 val = getInt32ParamValue(param);
	movw R16,R20
	xcall _getInt32ParamValue
	std y+4,R16
	std y+5,R17
	std y+6,R18
	std y+7,R19
	.dbline 117
; 
;    if (constraint != NULL)
	tst R12
	brne X5
	tst R13
	breq L15
X5:
	.dbline 118
;       val = constraint->impl->adjust(constraint, val, delta);
	std y+3,R11
	std y+2,R10
	ldd R2,y+4
	ldd R3,y+5
	ldd R4,y+6
	ldd R5,y+7
	std y+0,R4
	std y+1,R5
	movw R18,R2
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
	std y+4,R16
	std y+5,R17
	std y+6,R18
	std y+7,R19
	xjmp L16
L15:
	.dbline 120
;    else
;       val += delta;
	movw R2,R10
	clr R4
	sbrc R3,7
	com R4
	clr R5
	sbrc R4,7
	com R5
	ldd R6,y+4
	ldd R7,y+5
	ldd R8,y+6
	ldd R9,y+7
	add R6,R2
	adc R7,R3
	adc R8,R4
	adc R9,R5
	std y+4,R6
	std y+5,R7
	std y+6,R8
	std y+7,R9
L16:
	.dbline 122
; 
;    if (param->set != NULL)
	movw R30,R20
	adiw R30,6
	elpm R2,Z+
	elpm R3,Z
	tst R2
	brne X6
	tst R3
	breq L17
X6:
	.dbline 123
;       param->set(val);
	ldd R16,y+4
	ldd R17,y+5
	ldd R18,y+6
	ldd R19,y+7
	movw R30,R20
	adiw R30,6
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	xcall xicallx
L17:
	.dbline 125
; 
;    return getInt32ParamValue(param);
	movw R16,R20
	xcall _getInt32ParamValue
	.dbline -2
L14:
	.dbline 0 ; func end
	adiw R28,8
	xjmp pop_xgset303C
	.dbsym l val 4 L
	.dbsym r constraint 12 pkS[sInt32Constraint]
	.dbsym r delta 10 I
	.dbsym r param 20 pkS[sInt32Param]
	.dbend
	.dbfunc s defaultInt32Param _defaultInt32Param fV
;          param -> R10,R11
	.even
_defaultInt32Param:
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
; static void defaultInt32Param(Int32Param* param)
; {
	.dbline 133
;    setInt32ParamValue(param, param->dval);
	movw R16,R10
	xcall elpm32
	std y+0,R18
	std y+1,R19
	movw R18,R16
	movw R16,R10
	xcall _setInt32ParamValue
	.dbline -2
L19:
	.dbline 0 ; func end
	adiw R28,2
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r param 10 pkS[sInt32Param]
	.dbend
	.dbfunc s encodeInt32Param _encodeInt32Param fc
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
_encodeInt32Param:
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
; static uint8 encodeInt32Param(Param *param, char* buffer)
; {
	.dbline 142
;    Int32Param *fpar = (Int32Param*) param->data;
	movw R30,R22
	adiw R30,12
	elpm R22,Z+
	elpm R23,Z
	.dbline 143
;    Int32Constraint *constraint = fpar->constraint;
	movw R30,R22
	adiw R30,8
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
	.dbsym r fpar 22 pkS[sInt32Param]
	.dbsym r constraint 10 pkS[sInt32Constraint]
	.dbsym r buffer 20 pc
	.dbsym r param 22 pkS[sParam]
	.dbend
	.dbfunc s readInt32ParamValue _readInt32ParamValue fc
;          value -> y+2
;            len -> y+10
;         buffer -> R10,R11
;          param -> R20,R21
	.even
_readInt32ParamValue:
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
; static boolean readInt32ParamValue(Param *param, char* buffer, uint8 len)
; {
	.dbline 162
;    if (len >= INT32_PARAM_SIZE)
	ldd R24,y+10
	cpi R24,4
	brlo L24
X8:
	.dbline 163
;    {
	.dbline 164
;       int32 value = readUlong(buffer);
	movw R16,R10
	xcall _readUlong
	std y+2,R16
	std y+3,R17
	std y+4,R18
	std y+5,R19
	.dbline 165
;       return setInt32ParamValue((Int32Param*) param->data, value);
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
	xcall _setInt32ParamValue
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
	.dbsym l value 2 L
	.dbsym l len 10 c
	.dbsym r buffer 10 pc
	.dbsym r param 20 pkS[sParam]
	.dbend
	.dbfunc s writeInt32ParamValue _writeInt32ParamValue fc
;          value -> y+2
;         buffer -> R10,R11
;          param -> R20,R21
	.even
_writeInt32ParamValue:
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
; static uint8 writeInt32ParamValue(Param *param, char* buffer)
; {
	.dbline 177
;    int32 value = getInt32ParamValue((Int32Param*) param->data);
	movw R30,R20
	adiw R30,12
	elpm R16,Z+
	elpm R17,Z
	xcall _getInt32ParamValue
	std y+2,R16
	std y+3,R17
	std y+4,R18
	std y+5,R19
	.dbline 178
;    writeUlong(value, buffer);
	std y+1,R11
	std y+0,R10
	ldd R16,y+2
	ldd R17,y+3
	ldd R18,y+4
	ldd R19,y+5
	xcall _writeUlong
	.dbline 179
;    return INT32_PARAM_SIZE;
	ldi R16,4
	.dbline -2
L26:
	.dbline 0 ; func end
	adiw R28,6
	xjmp pop_xgset300C
	.dbsym l value 2 L
	.dbsym r buffer 10 pc
	.dbsym r param 20 pkS[sParam]
	.dbend
	.dbfunc s setInt32ParamRelative _setInt32ParamRelative fV
;          delta -> R10,R11
;          param -> R20,R21
	.even
_setInt32ParamRelative:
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
; static void setInt32ParamRelative(Param *param, int delta)
; {
	.dbline 188
;    nudgeInt32Param((Int32Param*) param->data, delta);
	movw R18,R10
	movw R30,R20
	adiw R30,12
	elpm R16,Z+
	elpm R17,Z
	xcall _nudgeInt32Param
	.dbline -2
L27:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r delta 10 I
	.dbsym r param 20 pkS[sParam]
	.dbend
	.dbfunc s setInt32ParamToDefault _setInt32ParamToDefault fV
;          param -> R20,R21
	.even
_setInt32ParamToDefault:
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
; static void setInt32ParamToDefault(Param *param)
; {
	.dbline 197
;    defaultInt32Param((Int32Param*) param->data);
	movw R30,R20
	adiw R30,12
	elpm R16,Z+
	elpm R17,Z
	xcall _defaultInt32Param
	.dbline -2
L28:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r param 20 pkS[sParam]
	.dbend
	.dbfunc s getInt32ParamToString _getInt32ParamToString fpc
;         buffer -> R10,R11
;          param -> R20,R21
	.even
_getInt32ParamToString:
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
; static char* getInt32ParamToString(Param *param, char *buffer)
; {
	.dbline 206
;    return getInt32ParamValueString((Int32Param*) param->data, buffer);
	movw R18,R10
	movw R30,R20
	adiw R30,12
	elpm R16,Z+
	elpm R17,Z
	xcall _getInt32ParamValueString
	.dbline -2
L29:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r buffer 10 pc
	.dbsym r param 20 pkS[sParam]
	.dbend
	.dbfunc s getInt32ParamSize _getInt32ParamSize fc
;          param -> R16,R17
	.even
_getInt32ParamSize:
	.dbline -1
	.dbline 214
; }
; 
; /**
;  *  get the data size
;  *  implements ParamType.getSize().
;  */
; static uint8 getInt32ParamSize(Param *param)
; {
	.dbline 215
;    param = NULL;  // eliminate compiler warning
	.dbline 216
;    return INT32_PARAM_SIZE;
	ldi R16,4
	.dbline -2
L30:
	.dbline 0 ; func end
	ret
	.dbsym r param 16 pkS[sParam]
	.dbend
	.area lit(rom, con, rel)
_int32ParamType::
	.word PL_encodeInt32Param
	.word PL_readInt32ParamValue
	.word PL_writeInt32ParamValue
	.word 0
	.word 0
	.word PL_setInt32ParamRelative
	.word PL_setInt32ParamToDefault
	.word PL_getInt32ParamToString
	.word PL_getInt32ParamSize
	.word 4
	.dbsym e int32ParamType _int32ParamType kS[sParamType]
L7:
	.byte 37,46,50,'f,0
; }
; 
; /**
;  *  Create a ParamType instance implementing Int32Param
;  */
; ParamType int32ParamType =
; {
;    encodeInt32Param,
;    readInt32ParamValue,
;    writeInt32ParamValue,
;    NULL,            // readElement:   array access is not supported
;    NULL,            // writeElement:  array access is not supported
;    setInt32ParamRelative,
;    setInt32ParamToDefault,
;    getInt32ParamToString,
;    getInt32ParamSize,
;    INT32_PARAM_TYPE,
; };
	.area  func_lit
PL_getInt32ParamSize:	.word `_getInt32ParamSize
PL_getInt32ParamToString:	.word `_getInt32ParamToString
PL_setInt32ParamToDefault:	.word `_setInt32ParamToDefault
PL_setInt32ParamRelative:	.word `_setInt32ParamRelative
PL_writeInt32ParamValue:	.word `_writeInt32ParamValue
PL_readInt32ParamValue:	.word `_readInt32ParamValue
PL_encodeInt32Param:	.word `_encodeInt32Param
