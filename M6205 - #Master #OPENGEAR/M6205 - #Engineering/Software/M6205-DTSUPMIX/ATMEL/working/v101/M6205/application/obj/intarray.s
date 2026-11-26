	.module intarray.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\params\intarray.c
	.dbfunc s getIntArrayIndex _getIntArrayIndex fI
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
	.dbstruct 0 11 sIntArray
	.dbfield 0 dval I
	.dbfield 2 length c
	.dbfield 3 getIndex pfI
	.dbfield 5 get pfI
	.dbfield 7 set pfV
	.dbfield 9 constraint pkS[sIntConstraint]
	.dbend
;          index -> R20,R21
;          param -> R22,R23
	.even
_getIntArrayIndex:
	xcall push_xgsetF000
	movw R22,R16
	.dbline -1
	.dbline 58
; // Filename: intarray.c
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
; //      Parameter database - integer array parameter
; 
; 
; #include <stdio.h>
; #include <string.h>
; 
; #include "common/binio.h"
; #include "params/intarray.h"
; #include "params/paramdef.h"
; 
; /**
;  *  return the current value of the array index
;  *  as determined by getIndex()
;  *  returns 0 if out of range
;  */
; static int getIntArrayIndex(IntArray* param)
; {
	.dbline 59
;    int index = 0;
	clr R20
	clr R21
	.dbline 60
;    if (param->getIndex != NULL)
	movw R30,R22
	adiw R30,3
	elpm R2,Z+
	elpm R3,Z
	tst R2
	brne X0
	tst R3
	breq L2
X0:
	.dbline 61
;       index = param->getIndex();
	movw R30,R22
	adiw R30,3
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	xcall xicallx
	movw R20,R16
L2:
	.dbline 62
;    if (index < 0 || index >= param->length)
	cpi R20,0
	ldi R30,0
	cpc R21,R30
	brlt L6
X1:
	movw R30,R22
	adiw R30,2
	elpm R2,Z
	clr R3
	cp R20,R2
	cpc R21,R3
	brlt L4
X2:
L6:
	.dbline 63
;       index = 0;
	clr R20
	clr R21
L4:
	.dbline 64
;    return index;
	movw R16,R20
	.dbline -2
L1:
	.dbline 0 ; func end
	xjmp pop_xgsetF000
	.dbsym r index 20 I
	.dbsym r param 22 pkS[sIntArray]
	.dbend
	.dbfunc s getIntArrayElement _getIntArrayElement fI
;          index -> R10,R11
;          param -> R20,R21
	.even
_getIntArrayElement:
	xcall push_xgset300C
	movw R10,R18
	movw R20,R16
	.dbline -1
	.dbline 71
; }
; 
; /**
;  *   get an array element as an int
;  */
; static int getIntArrayElement(IntArray* param, int index)
; {
	.dbline 72
;    if (param->get != NULL)
	movw R30,R20
	adiw R30,5
	elpm R2,Z+
	elpm R3,Z
	tst R2
	brne X3
	tst R3
	breq L8
X3:
	.dbline 73
;       return param->get(index);
	movw R16,R10
	movw R30,R20
	adiw R30,5
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	xcall xicallx
	xjmp L7
L8:
	.dbline 75
;    else
;       return param->dval;
	movw R30,R20
	elpm R16,Z+
	elpm R17,Z
	.dbline -2
L7:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r index 10 I
	.dbsym r param 20 pkS[sIntArray]
	.dbend
	.dbfunc s getIntArrayElementString _getIntArrayElementString fpc
;            val -> R12,R13
;     constraint -> R14,R15
;           buff -> R10,R11
;          index -> R12,R13
;          param -> R20,R21
	.even
_getIntArrayElementString:
	xcall push_xgset30FC
	movw R12,R18
	movw R20,R16
	sbiw R28,2
	ldd R10,y+10
	ldd R11,y+11
	.dbline -1
	.dbline 82
; }
; 
; /**
;  *   get an array element as a string
;  */
; static char* getIntArrayElementString(IntArray* param, int index, char* buff)
; {
	.dbline 83
;    IntConstraint *constraint = param->constraint;
	movw R30,R20
	adiw R30,9
	elpm R14,Z+
	elpm R15,Z
	.dbline 84
;    int val = getIntArrayElement(param, index);
	movw R18,R12
	movw R16,R20
	xcall _getIntArrayElement
	movw R12,R16
	.dbline 86
; 
;    if (constraint != NULL)
	tst R14
	brne X4
	tst R15
	breq L11
X4:
	.dbline 87
;       constraint->impl->toString(param->constraint, val, buff);
	std y+1,R11
	std y+0,R10
	movw R18,R12
	movw R30,R20
	adiw R30,9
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
	xjmp L12
L11:
	.dbline 90
; 
;    else
;       csprintf(buff, "%d", val);
	std y+1,R13
	std y+0,R12
	ldi R18,<L13
	ldi R19,>L13
	movw R16,R10
	xcall _csprintf
L12:
	.dbline 92
; 
;    return buff;
	movw R16,R10
	.dbline -2
L10:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgset30FC
	.dbsym r val 12 I
	.dbsym r constraint 14 pkS[sIntConstraint]
	.dbsym r buff 10 pc
	.dbsym r index 12 I
	.dbsym r param 20 pkS[sIntArray]
	.dbend
	.dbfunc s setIntArrayElement _setIntArrayElement fc
;     constraint -> R14,R15
;            val -> R12,R13
;          index -> R10,R11
;          param -> R20,R21
	.even
_setIntArrayElement:
	xcall push_xgset30FC
	movw R10,R18
	movw R20,R16
	ldd R12,y+8
	ldd R13,y+9
	.dbline -1
	.dbline 99
; }
; 
; /**
;  *   set the value of the specified array element
;  */
; static boolean setIntArrayElement(IntArray* param, int index, int val)
; {
	.dbline 100
;    IntConstraint *constraint = param->constraint;
	movw R30,R20
	adiw R30,9
	elpm R14,Z+
	elpm R15,Z
	.dbline 103
; 
;    // if the value does not meet the constraint, reject it
;    if (constraint != NULL && !constraint->impl->isValid(constraint, val))
	tst R14
	brne X5
	tst R15
	breq L15
X5:
	movw R18,R12
	movw R16,R14
	movw R30,R14
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	adiw R30,1
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	xcall xicallx
	tst R16
	brne L15
X6:
	.dbline 104
;    {
	.dbline 105
;       return FALSE;
	clr R16
	xjmp L14
L15:
	.dbline 109
;    }
; 
;    // if there is no set function, we cannot set it
;    else if (param->set == NULL)
	movw R30,R20
	adiw R30,7
	elpm R2,Z+
	elpm R3,Z
	tst R2
	brne L17
	tst R3
	brne L17
X7:
	.dbline 110
;    {
	.dbline 111
;       return FALSE;
	clr R16
	xjmp L14
L17:
	.dbline 116
;    }
; 
;    // everything OK - set the value
;    else
;    {
	.dbline 117
;       param->set(index, val);
	movw R18,R12
	movw R16,R10
	movw R30,R20
	adiw R30,7
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	xcall xicallx
	.dbline 118
;       return TRUE;
	ldi R16,1
	.dbline -2
L14:
	.dbline 0 ; func end
	xjmp pop_xgset30FC
	.dbsym r constraint 14 pkS[sIntConstraint]
	.dbsym r val 12 I
	.dbsym r index 10 I
	.dbsym r param 20 pkS[sIntArray]
	.dbend
	.dbfunc s nudgeIntArrayElement _nudgeIntArrayElement fI
;     constraint -> R22,R23
;            val -> R12,R13
;          delta -> R14,R15
;          index -> R10,R11
;          param -> R20,R21
	.even
_nudgeIntArrayElement:
	xcall push_xgsetF0FC
	movw R10,R18
	movw R20,R16
	sbiw R28,2
	ldd R14,y+12
	ldd R15,y+13
	.dbline -1
	.dbline 126
;    }
; }
; 
; /**
;  *   adjust the value of an element up or down by delta
;  */
; static int nudgeIntArrayElement(IntArray* param, int index, int delta)
; {
	.dbline 127
;    IntConstraint *constraint = param->constraint;
	movw R30,R20
	adiw R30,9
	elpm R22,Z+
	elpm R23,Z
	.dbline 128
;    int val = getIntArrayElement(param, index);
	movw R18,R10
	movw R16,R20
	xcall _getIntArrayElement
	movw R12,R16
	.dbline 130
; 
;    if (constraint != NULL)
	cpi R22,0
	cpc R22,R23
	breq L20
X8:
	.dbline 131
;       val = constraint->impl->adjust(param->constraint, val, delta);
	std y+1,R15
	std y+0,R14
	movw R18,R12
	movw R30,R20
	adiw R30,9
	elpm R16,Z+
	elpm R17,Z
	movw R30,R22
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	adiw R30,5
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	xcall xicallx
	movw R12,R16
	xjmp L21
L20:
	.dbline 133
;    else
;       val += delta;
	add R12,R14
	adc R13,R15
L21:
	.dbline 135
; 
;    if (param->set != NULL)
	movw R30,R20
	adiw R30,7
	elpm R2,Z+
	elpm R3,Z
	tst R2
	brne X9
	tst R3
	breq L22
X9:
	.dbline 136
;       param->set(index, val);
	movw R18,R12
	movw R16,R10
	movw R30,R20
	adiw R30,7
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	xcall xicallx
L22:
	.dbline 138
; 
;    return getIntArrayElement(param, index);
	movw R18,R10
	movw R16,R20
	xcall _getIntArrayElement
	movw R10,R16
	.dbline -2
L19:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF0FC
	.dbsym r constraint 22 pkS[sIntConstraint]
	.dbsym r val 12 I
	.dbsym r delta 14 I
	.dbsym r index 10 I
	.dbsym r param 20 pkS[sIntArray]
	.dbend
	.dbfunc s defaultIntArray _defaultIntArray fV
;           dval -> R12,R13
;             ix -> R10
;          param -> R20,R21
	.even
_defaultIntArray:
	xcall push_xgset303C
	movw R20,R16
	.dbline -1
	.dbline 145
; }
; 
; /**
;  *   set the parameter to its default value
;  */
; static void defaultIntArray(IntArray* param)
; {
	.dbline 146
;    if (param->set != NULL)
	movw R30,R20
	adiw R30,7
	elpm R2,Z+
	elpm R3,Z
	tst R2
	brne X10
	tst R3
	breq L25
X10:
	.dbline 147
;    {
	.dbline 148
;       int dval = param->dval;
	movw R30,R20
	elpm R12,Z+
	elpm R13,Z
	.dbline 150
;       uint8 ix;
;       for (ix = 0; ix < param->length; ix++)
	clr R10
	xjmp L30
L27:
	.dbline 151
;       { 
	.dbline 152
;          param->set(ix, dval);
	movw R18,R12
	mov R16,R10
	clr R17
	movw R30,R20
	adiw R30,7
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	xcall xicallx
	.dbline 153
;       }
L28:
	.dbline 150
	inc R10
L30:
	.dbline 150
	movw R30,R20
	adiw R30,2
	elpm R2,Z
	cp R10,R2
	brlo L27
X11:
	.dbline 154
;    }
L25:
	.dbline -2
L24:
	.dbline 0 ; func end
	xjmp pop_xgset303C
	.dbsym r dval 12 I
	.dbsym r ix 10 c
	.dbsym r param 20 pkS[sIntArray]
	.dbend
	.dbfunc s encodeIntArray _encodeIntArray fc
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
;         iarray -> R22,R23
;     constraint -> R10,R11
;         buffer -> R20,R21
;          param -> R22,R23
	.even
_encodeIntArray:
	xcall push_xgsetF00C
	movw R20,R18
	movw R22,R16
	.dbline -1
	.dbline 162
; }
; 
; /**
;  *  encode the constraint info to the specified byte array
;  *  implements ParamType.writeDesc().
;  */
; static uint8 encodeIntArray(Param *param, char* buffer)
; {
	.dbline 163
;    IntArray *iarray = (IntArray*) param->data;
	movw R30,R22
	adiw R30,12
	elpm R22,Z+
	elpm R23,Z
	.dbline 164
;    IntConstraint *constraint = iarray->constraint;
	movw R30,R22
	adiw R30,9
	elpm R10,Z+
	elpm R11,Z
	.dbline 165
;    if (constraint != NULL)
	tst R10
	brne X12
	tst R11
	breq L32
X12:
	.dbline 166
;    {
	.dbline 167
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
	xjmp L31
L32:
	.dbline 170
;    }
;    else
;    {
	.dbline 171
;       buffer[0] = 0;
	clr R2
	movw R30,R20
	std z+0,R2
	.dbline 172
;       buffer[1] = 0;
	std z+1,R2
	.dbline 173
;       return 2;
	ldi R16,2
	.dbline -2
L31:
	.dbline 0 ; func end
	xjmp pop_xgsetF00C
	.dbsym r iarray 22 pkS[sIntArray]
	.dbsym r constraint 10 pkS[sIntConstraint]
	.dbsym r buffer 20 pc
	.dbsym r param 22 pkS[sParam]
	.dbend
	.dbfunc s readIntArrayFromBuffer _readIntArrayFromBuffer fc
;          value -> R22,R23
;         length -> R12
;         iarray -> R20,R21
;             ix -> R10
;            len -> y+10
;         buffer -> R14,R15
;          param -> R20,R21
	.even
_readIntArrayFromBuffer:
	xcall push_xgsetF0FC
	movw R14,R18
	movw R20,R16
	.dbline -1
	.dbline 182
;    }
; }
; 
; /**
;  *  read the param value from the specified byte array
;  *  implements ParamType.readValue().
;  */
; static boolean readIntArrayFromBuffer(Param *param, char* buffer, uint8 len)
; {
	.dbline 183
;    IntArray* iarray = (IntArray*) param->data;
	movw R30,R20
	adiw R30,12
	elpm R20,Z+
	elpm R21,Z
	.dbline 184
;    uint8 length = iarray->length;
	movw R30,R20
	adiw R30,2
	elpm R12,Z
	.dbline 188
;    uint8 ix;
;    
;    // if there is no set function, we cannot set
;    if (iarray->set == NULL)
	movw R30,R20
	adiw R30,7
	elpm R2,Z+
	elpm R3,Z
	tst R2
	brne L35
	tst R3
	brne L35
X13:
	.dbline 189
;    {
	.dbline 190
;       return FALSE;
	clr R16
	xjmp L34
L35:
	.dbline 194
;    }
;    
;    // check if there is enough data
;    if (len < length * INT16_PARAM_SIZE)
	mov R2,R12
	lsl R2
	ldd R0,y+10
	cp R0,R2
	brsh L37
X14:
	.dbline 195
;    {
	.dbline 196
;       return FALSE;
	clr R16
	xjmp L34
L37:
	.dbline 203
;    }
; 
;    // make sure all elements are valid
; 
;    // set all elements
;    else
;    {
	.dbline 204
;       for (ix = 0; ix < length; ix++)
	clr R10
	xjmp L42
L39:
	.dbline 205
;       {
	.dbline 206
;          int value = readUint(&buffer[2 * ix]);
	mov R16,R10
	clr R17
	lsl R16
	rol R17
	add R16,R14
	adc R17,R15
	xcall _readUint
	movw R22,R16
	.dbline 207
;          iarray->set(ix, value);
	movw R18,R22
	mov R16,R10
	clr R17
	movw R30,R20
	adiw R30,7
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	xcall xicallx
	.dbline 208
;       }
L40:
	.dbline 204
	inc R10
L42:
	.dbline 204
	cp R10,R12
	brlo L39
X15:
	.dbline 209
;       return TRUE;
	ldi R16,1
	.dbline -2
L34:
	.dbline 0 ; func end
	xjmp pop_xgsetF0FC
	.dbsym r value 22 I
	.dbsym r length 12 c
	.dbsym r iarray 20 pkS[sIntArray]
	.dbsym r ix 10 c
	.dbsym l len 10 c
	.dbsym r buffer 14 pc
	.dbsym r param 20 pkS[sParam]
	.dbend
	.dbfunc s writeIntArrayToBuffer _writeIntArrayToBuffer fc
;          value -> R22,R23
;         length -> R10
;         iarray -> R20,R21
;             ix -> R12
;         buffer -> R14,R15
;          param -> R20,R21
	.even
_writeIntArrayToBuffer:
	xcall push_xgsetF0FC
	movw R14,R18
	movw R20,R16
	.dbline -1
	.dbline 218
;    }
; }
; 
; /**
;  *  write the param value to the specified byte array
;  *  implements ParamType.writeValue().
;  */
; static uint8 writeIntArrayToBuffer(Param *param, char* buffer)
; {
	.dbline 219
;    IntArray* iarray = (IntArray*) param->data;
	movw R30,R20
	adiw R30,12
	elpm R20,Z+
	elpm R21,Z
	.dbline 220
;    uint8 length = iarray->length;
	movw R30,R20
	adiw R30,2
	elpm R10,Z
	.dbline 223
;    uint8 ix;
;    
;    for (ix = 0; ix < length; ix++)
	clr R12
	xjmp L47
L44:
	.dbline 224
;    {
	.dbline 225
;       int value = getIntArrayElement(iarray, ix);
	mov R18,R12
	clr R19
	movw R16,R20
	xcall _getIntArrayElement
	movw R22,R16
	.dbline 226
;       writeUint(value, &buffer[2 * ix]); 
	mov R18,R12
	clr R19
	lsl R18
	rol R19
	add R18,R14
	adc R19,R15
	xcall _writeUint
	.dbline 227
;    }
L45:
	.dbline 223
	inc R12
L47:
	.dbline 223
	cp R12,R10
	brlo L44
X16:
	.dbline 229
; 
;    return INT16_PARAM_SIZE * length;
	mov R16,R10
	lsl R16
	.dbline -2
L43:
	.dbline 0 ; func end
	xjmp pop_xgsetF0FC
	.dbsym r value 22 I
	.dbsym r length 10 c
	.dbsym r iarray 20 pkS[sIntArray]
	.dbsym r ix 12 c
	.dbsym r buffer 14 pc
	.dbsym r param 20 pkS[sParam]
	.dbend
	.dbfunc s readIntArrayElement _readIntArrayElement fc
;          value -> R12,R13
;         iarray -> R20,R21
;            len -> y+10
;         buffer -> y+8
;          index -> R10
;          param -> R20,R21
	.even
_readIntArrayElement:
	xcall push_xgset303C
	mov R10,R18
	movw R20,R16
	sbiw R28,2
	.dbline -1
	.dbline 237
; }
; 
; /**
;  *  read the specified array element from the byte array
;  *  implements ParamType.readElement().
;  */
; static boolean readIntArrayElement(Param *param, uint8 index, char* buffer, uint8 len)
; {
	.dbline 238
;    IntArray* iarray = (IntArray*) param->data;
	movw R30,R20
	adiw R30,12
	elpm R20,Z+
	elpm R21,Z
	.dbline 241
; 
;    // make sure there is enough data and index is in range   
;    if (len >= INT16_PARAM_SIZE && index < iarray->length)
	ldd R24,y+10
	cpi R24,2
	brlo L49
X17:
	movw R30,R20
	adiw R30,2
	elpm R2,Z
	cp R10,R2
	brsh L49
X18:
	.dbline 242
;    {
	.dbline 243
;       int value = readUint(buffer);
	ldd R16,y+8
	ldd R17,y+9
	xcall _readUint
	movw R12,R16
	.dbline 244
;       return setIntArrayElement(iarray, index, value);
	std y+1,R13
	std y+0,R12
	mov R18,R10
	clr R19
	movw R16,R20
	xcall _setIntArrayElement
	xjmp L48
L49:
	.dbline 247
;    }
;    else
;       return FALSE;
	clr R16
	.dbline -2
L48:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgset303C
	.dbsym r value 12 I
	.dbsym r iarray 20 pkS[sIntArray]
	.dbsym l len 10 c
	.dbsym l buffer 8 pc
	.dbsym r index 10 c
	.dbsym r param 20 pkS[sParam]
	.dbend
	.dbfunc s writeIntArrayElement _writeIntArrayElement fc
;          value -> R10,R11
;         iarray -> R20,R21
;         buffer -> y+4
;          index -> R10
;          param -> R20,R21
	.even
_writeIntArrayElement:
	xcall push_xgset300C
	mov R10,R18
	movw R20,R16
	.dbline -1
	.dbline 255
; }
; 
; /**
;  *  write the specified array element to the byte array
;  *  implements ParamType.writeElement().
;  */
; static boolean writeIntArrayElement(Param *param, uint8 index, char* buffer)
; {
	.dbline 256
;    IntArray* iarray = (IntArray*) param->data;
	movw R30,R20
	adiw R30,12
	elpm R20,Z+
	elpm R21,Z
	.dbline 259
; 
;    // make sure that the index is in range   
;    if (index < iarray->length)
	movw R30,R20
	adiw R30,2
	elpm R2,Z
	cp R10,R2
	brsh L52
X19:
	.dbline 260
;    {
	.dbline 261
;       int value = getIntArrayElement(iarray, index);
	mov R18,R10
	clr R19
	movw R16,R20
	xcall _getIntArrayElement
	movw R10,R16
	.dbline 262
;       writeUint(value, buffer);
	ldd R18,y+4
	ldd R19,y+5
	xcall _writeUint
	.dbline 263
;       return INT16_PARAM_SIZE;
	ldi R16,2
	xjmp L51
L52:
	.dbline 266
;    }
;    else
;       return 0;
	clr R16
	.dbline -2
L51:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r value 10 I
	.dbsym r iarray 20 pkS[sIntArray]
	.dbsym l buffer 4 pc
	.dbsym r index 10 c
	.dbsym r param 20 pkS[sParam]
	.dbend
	.dbfunc s setIntArrayRelative _setIntArrayRelative fV
;          index -> R12,R13
;         iarray -> R10,R11
;          delta -> R14,R15
;          param -> R20,R21
	.even
_setIntArrayRelative:
	xcall push_xgset30FC
	movw R14,R18
	movw R20,R16
	sbiw R28,2
	.dbline -1
	.dbline 276
; }
; 
; /**
;  *  adjust the param value up or down the specified number of steps
;  *  implements ParamType.adjustValue().
;  *
;  *  this adjusts the element selected by getIntArrayIndex() 
;  */
; static void setIntArrayRelative(Param *param, int delta)
; {
	.dbline 277
;    IntArray* iarray = (IntArray*) param->data;
	movw R30,R20
	adiw R30,12
	elpm R10,Z+
	elpm R11,Z
	.dbline 278
;    int index = getIntArrayIndex(iarray);
	movw R16,R10
	xcall _getIntArrayIndex
	movw R12,R16
	.dbline 279
;    nudgeIntArrayElement(iarray, index, delta);
	std y+1,R15
	std y+0,R14
	movw R18,R12
	movw R16,R10
	xcall _nudgeIntArrayElement
	.dbline -2
L54:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgset30FC
	.dbsym r index 12 I
	.dbsym r iarray 10 pkS[sIntArray]
	.dbsym r delta 14 I
	.dbsym r param 20 pkS[sParam]
	.dbend
	.dbfunc s setIntArrayToDefault _setIntArrayToDefault fV
;          param -> R20,R21
	.even
_setIntArrayToDefault:
	st -y,R20
	st -y,R21
	movw R20,R16
	.dbline -1
	.dbline 287
; }
; 
; /**
;  *  set the parameter to its default value
;  *  implements ParamType.setDefault().
;  */
; static void setIntArrayToDefault(Param *param)
; {
	.dbline 288
;    defaultIntArray((IntArray*) param->data);
	movw R30,R20
	adiw R30,12
	elpm R16,Z+
	elpm R17,Z
	xcall _defaultIntArray
	.dbline -2
L55:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r param 20 pkS[sParam]
	.dbend
	.dbfunc s getIntArrayToString _getIntArrayToString fpc
;          index -> R12,R13
;         iarray -> R10,R11
;         buffer -> R14,R15
;          param -> R20,R21
	.even
_getIntArrayToString:
	xcall push_xgset30FC
	movw R14,R18
	movw R20,R16
	sbiw R28,2
	.dbline -1
	.dbline 298
; }
; 
; /**
;  *  write the value as a formatted string
;  *  implements ParamType.toString().
;  *
;  *  this displays the element selected by getIntArrayIndex() 
;  */
; static char* getIntArrayToString(Param *param, char *buffer)
; {
	.dbline 299
;    IntArray* iarray = (IntArray*) param->data;
	movw R30,R20
	adiw R30,12
	elpm R10,Z+
	elpm R11,Z
	.dbline 300
;    int index = getIntArrayIndex(iarray);
	movw R16,R10
	xcall _getIntArrayIndex
	movw R12,R16
	.dbline 301
;    return getIntArrayElementString(iarray, index, buffer);
	std y+1,R15
	std y+0,R14
	movw R18,R12
	movw R16,R10
	xcall _getIntArrayElementString
	.dbline -2
L56:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgset30FC
	.dbsym r index 12 I
	.dbsym r iarray 10 pkS[sIntArray]
	.dbsym r buffer 14 pc
	.dbsym r param 20 pkS[sParam]
	.dbend
	.dbfunc s getIntArraySize _getIntArraySize fc
;         iarray -> R20,R21
;          param -> R16,R17
	.even
_getIntArraySize:
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 309
; }
; 
; /**
;  *  get the data size
;  *  implements ParamType.getSize().
;  */
; static uint8 getIntArraySize(Param *param)
; {
	.dbline 310
;    IntArray* iarray = (IntArray*) param->data;
	movw R30,R16
	adiw R30,12
	elpm R20,Z+
	elpm R21,Z
	.dbline 311
;    return INT16_PARAM_SIZE * iarray->length; 
	movw R30,R20
	adiw R30,2
	elpm R16,Z
	lsl R16
	.dbline -2
L57:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r iarray 20 pkS[sIntArray]
	.dbsym r param 16 pkS[sParam]
	.dbend
	.area lit(rom, con, rel)
_intArrayType::
	.word PL_encodeIntArray
	.word PL_readIntArrayFromBuffer
	.word PL_writeIntArrayToBuffer
	.word PL_readIntArrayElement
	.word PL_writeIntArrayElement
	.word PL_setIntArrayRelative
	.word PL_setIntArrayToDefault
	.word PL_getIntArrayToString
	.word PL_getIntArraySize
	.word 12
	.dbsym e intArrayType _intArrayType kS[sParamType]
L13:
	.byte 37,'d,0
; }
; 
; /**
;  *  Create a ParamType instance implementing IntArray
;  */
; ParamType intArrayType =
; {
;    encodeIntArray,
;    readIntArrayFromBuffer,
;    writeIntArrayToBuffer,
;    readIntArrayElement,
;    writeIntArrayElement,
;    setIntArrayRelative,
;    setIntArrayToDefault,
;    getIntArrayToString,
;    getIntArraySize,
;    INT16_ARRAY_TYPE,
; };
	.area  func_lit
PL_getIntArraySize:	.word `_getIntArraySize
PL_getIntArrayToString:	.word `_getIntArrayToString
PL_setIntArrayToDefault:	.word `_setIntArrayToDefault
PL_setIntArrayRelative:	.word `_setIntArrayRelative
PL_writeIntArrayElement:	.word `_writeIntArrayElement
PL_readIntArrayElement:	.word `_readIntArrayElement
PL_writeIntArrayToBuffer:	.word `_writeIntArrayToBuffer
PL_readIntArrayFromBuffer:	.word `_readIntArrayFromBuffer
PL_encodeIntArray:	.word `_encodeIntArray
