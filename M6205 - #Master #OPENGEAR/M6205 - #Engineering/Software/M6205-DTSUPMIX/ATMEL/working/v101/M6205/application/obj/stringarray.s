	.module stringarray.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\params\stringarray.c
	.dbfunc s getStringArrayNumElements _getStringArrayNumElements fc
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
	.dbstruct 0 11 sStringArray
	.dbfield 0 dval pkc
	.dbfield 2 maxLen c
	.dbfield 3 getIndex pfI
	.dbfield 5 get pfpc
	.dbfield 7 set pfV
	.dbfield 9 constraint pkS[sStringConstraint]
	.dbend
;         sarray -> R20,R21
;          param -> R22,R23
	.even
_getStringArrayNumElements:
	xcall push_xgsetF000
	movw R22,R16
	.dbline -1
	.dbline 55
; // Filename: stringarray.c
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
; //      Parameter database - string array parameter
; 
; 
; #include <stdio.h>
; #include <string.h>
; 
; #include "common/binio.h"
; #include "params/stringarray.h"
; #include "params/paramdef.h"
; 
; #define MAX_STRING_LENGTH  32
; 
; static uint8 getStringArrayNumElements (Param* param)
; {
	.dbline 56
;    StringArray* sarray = (StringArray*)param->data;
	movw R30,R22
	adiw R30,12
	elpm R20,Z+
	elpm R21,Z
	.dbline 59
;    // maxLen is the max size of the serialized data, including a length byte
;    // and null character byte for each element 
;    return sarray->maxLen / (param->precision + 2);
	movw R30,R22
	adiw R30,8
	elpm R17,Z
	subi R17,254    ; addi 2
	movw R30,R20
	adiw R30,2
	elpm R16,Z
	xcall div8u
	.dbline -2
L1:
	.dbline 0 ; func end
	xjmp pop_xgsetF000
	.dbsym r sarray 20 pkS[sStringArray]
	.dbsym r param 22 pkS[sParam]
	.dbend
	.dbfunc s getMaxElementSize _getMaxElementSize fc
;          param -> R16,R17
	.even
_getMaxElementSize:
	.dbline -1
	.dbline 65
; }
; 
; // Precision is the string length. Maximum element size includes the null 
; // character
; static uint8 getMaxElementSize (Param* param)
; {
	.dbline 66
;     return param->precision + 1;
	movw R30,R16
	adiw R30,8
	elpm R16,Z
	subi R16,255    ; addi 1
	.dbline -2
L2:
	.dbline 0 ; func end
	ret
	.dbsym r param 16 pkS[sParam]
	.dbend
	.dbfunc s getStringArrayDefaultElementValue _getStringArrayDefaultElementValue fpc
;            len -> R12
; maxElementSize -> R22,R23
;         buffer -> R10,R11
;          index -> R20,R21
;          param -> R14,R15
	.even
_getStringArrayDefaultElementValue:
	xcall push_xgsetF0FC
	movw R20,R18
	movw R14,R16
	sbiw R28,2
	ldd R10,y+12
	ldd R11,y+13
	ldd R22,y+14
	ldd R23,y+15
	.dbline -1
	.dbline 71
; }
; 
; static char* getStringArrayDefaultElementValue(StringArray* param, int index, 
;                                                char* buffer, int maxElementSize)
; {
	.dbline 72
;     uint8 len = cstrlen(param->dval);
	movw R30,R14
	elpm R16,Z+
	elpm R17,Z
	xcall _cstrlen
	mov R12,R16
	.dbline 73
;     cstrncpy(buffer, param->dval, maxElementSize);
	std y+1,R23
	std y+0,R22
	movw R30,R14
	elpm R18,Z+
	elpm R19,Z
	movw R16,R10
	xcall _cstrncpy
	.dbline 74
; 	buffer[maxElementSize - 1] = 0;
	movw R30,R22
	sbiw R30,1
	add R30,R10
	adc R31,R11
	clr R2
	std z+0,R2
	.dbline 77
; 	// try to append 4 bytes which includes 1-byte space, 2-byte index and 
; 	// 1-byte null character
; 	if (len > (maxElementSize - 4))
	movw R24,R22
	sbiw R24,4
	mov R2,R12
	clr R3
	cp R24,R2
	cpc R25,R3
	brge L4
X0:
	.dbline 78
; 	   len = maxElementSize - 4;
	movw R24,R22
	sbiw R24,4
	mov R12,R24
L4:
	.dbline 79
; 	csprintf (&buffer[len], " %02x", index + 1);
	movw R24,R20
	adiw R24,1
	std y+1,R25
	std y+0,R24
	ldi R18,<L6
	ldi R19,>L6
	mov R16,R12
	clr R17
	add R16,R10
	adc R17,R11
	xcall _csprintf
	.dbline 80
;     return buffer;
	movw R16,R10
	.dbline -2
L3:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF0FC
	.dbsym r len 12 c
	.dbsym r maxElementSize 22 I
	.dbsym r buffer 10 pc
	.dbsym r index 20 I
	.dbsym r param 14 pkS[sStringArray]
	.dbend
	.dbfunc s getStringArrayIndex _getStringArrayIndex fI
;          index -> R20,R21
;    numElements -> R10
;          param -> R22,R23
	.even
_getStringArrayIndex:
	xcall push_xgsetF00C
	mov R10,R18
	movw R22,R16
	.dbline -1
	.dbline 89
; }
; 
; /**
;  *  return the current value of the array index
;  *  as determined by getIndex()
;  *  returns 0 if out of range
;  */
; static int getStringArrayIndex(StringArray* param, uint8 numElements)
; {
	.dbline 90
;    int index = 0;
	clr R20
	clr R21
	.dbline 91
;    if (param->getIndex != NULL)
	movw R30,R22
	adiw R30,3
	elpm R2,Z+
	elpm R3,Z
	tst R2
	brne X1
	tst R3
	breq L8
X1:
	.dbline 92
;       index = param->getIndex();
	movw R30,R22
	adiw R30,3
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	xcall xicallx
	movw R20,R16
L8:
	.dbline 93
;    if (index < 0 || index >= numElements)
	cpi R20,0
	ldi R30,0
	cpc R21,R30
	brlt L12
X2:
	mov R2,R10
	clr R3
	cp R20,R2
	cpc R21,R3
	brlt L10
X3:
L12:
	.dbline 94
;       index = 0;
	clr R20
	clr R21
L10:
	.dbline 95
;    return index;
	movw R16,R20
	.dbline -2
L7:
	.dbline 0 ; func end
	xjmp pop_xgsetF00C
	.dbsym r index 20 I
	.dbsym r numElements 10 c
	.dbsym r param 22 pkS[sStringArray]
	.dbend
	.dbfunc s getStringArrayElement _getStringArrayElement fpc
; maxElementSize -> y+12
;         buffer -> R10,R11
;          index -> R12,R13
;          param -> R20,R21
	.even
_getStringArrayElement:
	xcall push_xgset303C
	movw R12,R18
	movw R20,R16
	sbiw R28,4
	ldd R10,y+10
	ldd R11,y+11
	.dbline -1
	.dbline 103
; }
; 
; /**
;  *   get an array element
;  */
; static char* getStringArrayElement(StringArray* param, int index, 
;                                    char* buffer,       int maxElementSize)
; {
	.dbline 104
;    if (param->get != NULL)
	movw R30,R20
	adiw R30,5
	elpm R2,Z+
	elpm R3,Z
	tst R2
	brne X4
	tst R3
	breq L14
X4:
	.dbline 105
;       return param->get(index, buffer);
	movw R18,R10
	movw R16,R12
	movw R30,R20
	adiw R30,5
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	xcall xicallx
	xjmp L13
L14:
	.dbline 107
;    else
;    {
	.dbline 108
;       getStringArrayDefaultElementValue (param, index, buffer, maxElementSize);
	ldd R0,y+12
	ldd R1,y+13
	std y+3,R1
	std y+2,R0
	std y+1,R11
	std y+0,R10
	movw R18,R12
	movw R16,R20
	xcall _getStringArrayDefaultElementValue
	.dbline 109
;       return buffer;
	movw R16,R10
	.dbline -2
L13:
	.dbline 0 ; func end
	adiw R28,4
	xjmp pop_xgset303C
	.dbsym l maxElementSize 12 I
	.dbsym r buffer 10 pc
	.dbsym r index 12 I
	.dbsym r param 20 pkS[sStringArray]
	.dbend
	.dbfunc s getStringArrayElementString _getStringArrayElementString fpc
; maxElementSize -> y+10
;           buff -> y+8
;          index -> R12,R13
;          param -> R10,R11
	.even
_getStringArrayElementString:
	xcall push_xgset003C
	movw R12,R18
	movw R10,R16
	sbiw R28,4
	.dbline -1
	.dbline 118
;    }
; }
; 
; /**
;  *   get an array element as a string
;  */
; static char* getStringArrayElementString(StringArray* param, int index, 
;                                          char* buff, int maxElementSize)
; {
	.dbline 119
;    return getStringArrayElement (param, index, buff, maxElementSize);
	ldd R0,y+10
	ldd R1,y+11
	std y+3,R1
	std y+2,R0
	ldd R0,y+8
	ldd R1,y+9
	std y+1,R1
	std y+0,R0
	movw R18,R12
	movw R16,R10
	xcall _getStringArrayElement
	.dbline -2
L16:
	.dbline 0 ; func end
	adiw R28,4
	xjmp pop_xgset003C
	.dbsym l maxElementSize 10 I
	.dbsym l buff 8 pc
	.dbsym r index 12 I
	.dbsym r param 10 pkS[sStringArray]
	.dbend
	.dbfunc s setStringArrayElement _setStringArrayElement fc
;     constraint -> R14,R15
;            val -> R12,R13
;          index -> R10,R11
;          param -> R20,R21
	.even
_setStringArrayElement:
	xcall push_xgset30FC
	movw R10,R18
	movw R20,R16
	ldd R12,y+8
	ldd R13,y+9
	.dbline -1
	.dbline 126
; }
; 
; /**
;  *   set the value of the specified array element
;  */
; static boolean setStringArrayElement(StringArray* param, int index, char* val)
; {
	.dbline 127
;    StringConstraint *constraint = param->constraint;
	movw R30,R20
	adiw R30,9
	elpm R14,Z+
	elpm R15,Z
	.dbline 130
; 
;    // if the value does not meet the constraint, reject it
;    if (constraint != NULL && !constraint->impl->isValid(constraint, val))
	tst R14
	brne X5
	tst R15
	breq L18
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
	brne L18
X6:
	.dbline 131
;    {
	.dbline 132
;       return FALSE;
	clr R16
	xjmp L17
L18:
	.dbline 136
;    }
; 
;    // if there is no set function, we cannot set it
;    else if (param->set == NULL)
	movw R30,R20
	adiw R30,7
	elpm R2,Z+
	elpm R3,Z
	tst R2
	brne L20
	tst R3
	brne L20
X7:
	.dbline 137
;    {
	.dbline 138
;       return FALSE;
	clr R16
	xjmp L17
L20:
	.dbline 143
;    }
; 
;    // everything OK - set the value
;    else
;    {
	.dbline 144
;       param->set(index, val);
	movw R18,R12
	movw R16,R10
	movw R30,R20
	adiw R30,7
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	xcall xicallx
	.dbline 145
;       return TRUE;
	ldi R16,1
	.dbline -2
L17:
	.dbline 0 ; func end
	xjmp pop_xgset30FC
	.dbsym r constraint 14 pkS[sStringConstraint]
	.dbsym r val 12 pc
	.dbsym r index 10 I
	.dbsym r param 20 pkS[sStringArray]
	.dbend
	.dbfunc s defaultStringArray _defaultStringArray fV
;         buffer -> y+4
;             ix -> R10
; maxElementSize -> y+42
;    numElements -> R12,R13
;          param -> R20,R21
	.even
_defaultStringArray:
	xcall push_xgset303C
	movw R12,R18
	movw R20,R16
	sbiw R28,36
	.dbline -1
	.dbline 154
;    }
; }
; 
; /**
;  *   set the parameter to its default value
;  */
; static void defaultStringArray(StringArray* param, int numElements, 
;                                int maxElementSize)
; {
	.dbline 155
;    if (param->set != NULL)
	movw R30,R20
	adiw R30,7
	elpm R2,Z+
	elpm R3,Z
	tst R2
	brne X8
	tst R3
	breq L23
X8:
	.dbline 156
;    {
	.dbline 161
;      uint8 ix;
;      // we have to copy the const string into a RAM string
;      char buffer[MAX_STRING_LENGTH];
; 
;      for (ix = 0; ix < numElements; ix++)
	clr R10
	xjmp L28
L25:
	.dbline 162
;      {
	.dbline 163
;          getStringArrayDefaultElementValue(param, ix, buffer, maxElementSize);
	ldd R0,y+42
	ldd R1,y+43
	std y+3,R1
	std y+2,R0
	movw R24,R28
	adiw R24,4
	std y+1,R25
	std y+0,R24
	mov R18,R10
	clr R19
	movw R16,R20
	xcall _getStringArrayDefaultElementValue
	.dbline 164
;          param->set(ix, buffer);
	movw R18,R28
	subi R18,252  ; offset = 4
	sbci R19,255
	mov R16,R10
	clr R17
	movw R30,R20
	adiw R30,7
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	xcall xicallx
	.dbline 165
;      }
L26:
	.dbline 161
	inc R10
L28:
	.dbline 161
	mov R2,R10
	clr R3
	cp R2,R12
	cpc R3,R13
	brlt L25
X9:
	.dbline 166
;    }
L23:
	.dbline -2
L22:
	.dbline 0 ; func end
	adiw R28,36
	xjmp pop_xgset303C
	.dbsym l buffer 4 A[32:32]c
	.dbsym r ix 10 c
	.dbsym l maxElementSize 42 I
	.dbsym r numElements 12 I
	.dbsym r param 20 pkS[sStringArray]
	.dbend
	.dbfunc s encodeStringArray _encodeStringArray fc
;         sarray -> R22,R23
;     constraint -> R10,R11
;         buffer -> R20,R21
;          param -> R22,R23
	.even
_encodeStringArray:
	xcall push_xgsetF00C
	movw R20,R18
	movw R22,R16
	.dbline -1
	.dbline 174
; }
; 
; /**
;  *  encode the constraint info to the specified byte array
;  *  implements ParamType.writeDesc().
;  */
; static uint8 encodeStringArray(Param *param, char* buffer)
; {
	.dbline 175
;    StringArray *sarray = (StringArray*) param->data;
	movw R30,R22
	adiw R30,12
	elpm R22,Z+
	elpm R23,Z
	.dbline 176
;    StringConstraint *constraint = sarray->constraint;
	movw R30,R22
	adiw R30,9
	elpm R10,Z+
	elpm R11,Z
	.dbline 177
;    if (constraint != NULL)
	tst R10
	brne X10
	tst R11
	breq L30
X10:
	.dbline 178
;    {
	.dbline 179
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
	xjmp L29
L30:
	.dbline 182
;    }
;    else
;    {
	.dbline 183
;       buffer[0] = NULL_CONSTRAINT;
	clr R2
	movw R30,R20
	std z+0,R2
	.dbline 184
;       buffer[1] = NULL_LENGTH;
	std z+1,R2
	.dbline 185
;       return 2;
	ldi R16,2
	.dbline -2
L29:
	.dbline 0 ; func end
	xjmp pop_xgsetF00C
	.dbsym r sarray 22 pkS[sStringArray]
	.dbsym r constraint 10 pkS[sStringConstraint]
	.dbsym r buffer 20 pc
	.dbsym r param 22 pkS[sParam]
	.dbend
	.dbfunc s readStringArrayFromBuffer _readStringArrayFromBuffer fc
;         length -> R20
;    numElements -> R12
;         sarray -> y+0
;    nextReadIdx -> R22
;       arrayIdx -> R10
;        readIdx -> R14
;            len -> R20
;         buffer -> y+12
;          param -> R12,R13
	.even
_readStringArrayFromBuffer:
	st -y,r19
	st -y,r18
	xcall push_xgsetF0FC
	movw R12,R16
	sbiw R28,2
	ldd R20,y+14
	.dbline -1
	.dbline 194
;    }
; }
; 
; /**
;  *  read the param value from the specified byte array
;  *  implements ParamType.readValue().
;  */
; static boolean readStringArrayFromBuffer(Param *param, char* buffer, uint8 len)
; {
	.dbline 195
;    StringArray* sarray = (StringArray*) param->data;
	movw R30,R12
	adiw R30,12
	elpm R2,Z+
	elpm R3,Z
	std y+1,R3
	std y+0,R2
	.dbline 197
; 
;    uint8 readIdx = 0; 
	clr R14
	.dbline 198
;    uint8 arrayIdx = 0;     
	clr R10
	.dbline 200
; 
;    uint8 nextReadIdx = (uint8) buffer[readIdx] + 1;   
	mov R30,R14
	clr R31
	ldd R0,y+12
	ldd R1,y+13
	add R30,R0
	adc R31,R1
	ldd R22,z+0
	subi R22,255    ; addi 1
	.dbline 202
;    
;    uint8 length = len < sarray->maxLen ? len : sarray->maxLen;
	movw R30,R2
	adiw R30,2
	elpm R2,Z
	cp R20,R2
	brsh L33
X11:
	clr R21
	xjmp L34
L33:
	ldd R30,y+0
	ldd R31,y+1
	adiw R30,2
	elpm R20,Z
	clr R21
L34:
	.dbline 204
;    
;    uint8 numElements = getStringArrayNumElements (param);
	movw R16,R12
	xcall _getStringArrayNumElements
	mov R12,R16
	.dbline 207
;  
;    // if there is no set function, we cannot set
;    if (sarray->set == NULL)
	ldd R30,y+0
	ldd R31,y+1
	adiw R30,7
	elpm R2,Z+
	elpm R3,Z
	tst R2
	brne L35
	tst R3
	brne L35
X12:
	.dbline 208
;    {
	.dbline 209
;       return FALSE;
	clr R16
	xjmp L32
L35:
	.dbline 213
;    }
;    
;    // check if there is enough data
;    if ((nextReadIdx > length) || (arrayIdx >= numElements))
	mov R2,R20
	clr R3
	mov R4,R22
	clr R5
	cp R2,R4
	cpc R3,R5
	brlt L39
X13:
	cp R10,R12
	brlo L41
X14:
L39:
	.dbline 214
;    {
	.dbline 215
;       return FALSE;
	clr R16
	xjmp L32
L40:
	.dbline 222
;    }
; 
;    // make sure all elements are valid
; 
;    // set all elements
;    while ((nextReadIdx <= length) && (arrayIdx < numElements))
;    {
	.dbline 225
;       // buffer[readIdx] is the length of the element. readIdx + 1 is the
; 	  // start of the element value
;       sarray->set(arrayIdx, &buffer[readIdx + 1]);
	mov R18,R14
	clr R19
	ldd R0,y+12
	ldd R1,y+13
	add R18,R0
	adc R19,R1
	subi R18,255  ; offset = 1
	sbci R19,255
	mov R16,R10
	clr R17
	ldd R30,y+0
	ldd R31,y+1
	adiw R30,7
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	xcall xicallx
	.dbline 226
;       readIdx = nextReadIdx;
	mov R14,R22
	.dbline 227
;       nextReadIdx = readIdx + (uint8) buffer[readIdx] + 1;      
	mov R30,R14
	clr R31
	ldd R0,y+12
	ldd R1,y+13
	add R30,R0
	adc R31,R1
	ldd R2,z+0
	add R22,R2
	subi R22,255    ; addi 1
	.dbline 228
;       arrayIdx ++;
	inc R10
	.dbline 229
;    }
L41:
	.dbline 221
	mov R2,R20
	clr R3
	mov R4,R22
	clr R5
	cp R2,R4
	cpc R3,R5
	brlt L43
X15:
	cp R10,R12
	brlo L40
X16:
L43:
	.dbline 231
;    
;    if (arrayIdx < numElements)
	cp R10,R12
	brsh L44
X17:
	.dbline 232
;    {
	.dbline 234
;       // did not read all elements
;       return FALSE;
	clr R16
	xjmp L32
L44:
	.dbline 237
;    }
;    else
;    {
	.dbline 238
;       return TRUE;
	ldi R16,1
	.dbline -2
L32:
	.dbline 0 ; func end
	adiw R28,2
	xcall pop_xgsetF0FC
	adiw R28,2
	ret
	.dbsym r length 20 c
	.dbsym r numElements 12 c
	.dbsym l sarray 0 pkS[sStringArray]
	.dbsym r nextReadIdx 22 c
	.dbsym r arrayIdx 10 c
	.dbsym r readIdx 14 c
	.dbsym r len 20 c
	.dbsym l buffer 12 pc
	.dbsym r param 12 pkS[sParam]
	.dbend
	.dbfunc s writeStringArrayToBuffer _writeStringArrayToBuffer fc
;        element -> R14,R15
;    elementSize -> R14
;    numElements -> R20
;         sarray -> R22,R23
;             ix -> R12
;          bytes -> R10
;         buffer -> y+16
;          param -> y+14
	.even
_writeStringArrayToBuffer:
	xcall push_arg4
	xcall push_xgsetF0FC
	sbiw R28,4
	.dbline -1
	.dbline 247
;    }
; }
; 
; /**
;  *  write the param value to the specified byte array
;  *  implements ParamType.writeValue().
;  */
; static uint8 writeStringArrayToBuffer(Param *param, char* buffer)
; {
	.dbline 248
;    StringArray* sarray = (StringArray*) param->data;
	ldd R30,y+14
	ldd R31,y+15
	adiw R30,12
	elpm R22,Z+
	elpm R23,Z
	.dbline 249
;    uint8 ix, bytes = 0;
	clr R10
	.dbline 250
;    uint8 numElements = getStringArrayNumElements (param);
	ldd R16,y+14
	ldd R17,y+15
	xcall _getStringArrayNumElements
	mov R20,R16
	.dbline 252
;    
;    for (ix = 0; ix < numElements; ix++)
	clr R12
	xjmp L50
L47:
	.dbline 253
;    {
	.dbline 255
;       uint8 elementSize;	   
;       char* element = getStringArrayElement(sarray, ix, &buffer[bytes+1],
	ldd R16,y+14
	ldd R17,y+15
	xcall _getMaxElementSize
	mov R2,R16
	clr R3
	std y+3,R3
	std y+2,R2
	mov R24,R10
	clr R25
	ldd R0,y+16
	ldd R1,y+17
	add R24,R0
	adc R25,R1
	adiw R24,1
	std y+1,R25
	std y+0,R24
	mov R18,R12
	clr R19
	movw R16,R22
	xcall _getStringArrayElement
	.dbline 257
; 	                                        getMaxElementSize (param));
;       elementSize = strlen (element) + 1;
	xcall _strlen
	movw R14,R16
	movw R24,R14
	adiw R24,1
	mov R14,R24
	.dbline 258
;       buffer[bytes] = elementSize;
	mov R30,R10
	clr R31
	ldd R0,y+16
	ldd R1,y+17
	add R30,R0
	adc R31,R1
	std z+0,R14
	.dbline 259
;       bytes += elementSize + 1;
	subi R24,255    ; addi 1
	add R10,R24
	.dbline 260
;    }
L48:
	.dbline 252
	inc R12
L50:
	.dbline 252
	cp R12,R20
	brlo L47
X18:
	.dbline 262
; 
;    return bytes;
	mov R16,R10
	.dbline -2
L46:
	.dbline 0 ; func end
	adiw R28,4
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym r element 14 pc
	.dbsym r elementSize 14 c
	.dbsym r numElements 20 c
	.dbsym r sarray 22 pkS[sStringArray]
	.dbsym r ix 12 c
	.dbsym r bytes 10 c
	.dbsym l buffer 16 pc
	.dbsym l param 14 pkS[sParam]
	.dbend
	.dbfunc s readStringArrayElement _readStringArrayElement fc
;         sarray -> R10,R11
;    numElements -> R14
;     elmentSize -> R22
;            len -> y+18
;         buffer -> R20,R21
;          index -> R12
;          param -> y+12
	.even
_readStringArrayElement:
	xcall push_arg4
	xcall push_xgsetF0FC
	mov R12,R18
	sbiw R28,2
	ldd R20,y+16
	ldd R21,y+17
	.dbline -1
	.dbline 271
; }
; 
; /**
;  *  read the specified array element from the byte array
;  *  implements ParamType.readElement().
;  */
; static boolean readStringArrayElement(Param *param, uint8 index, char* buffer, 
;                                       uint8 len)
; {
	.dbline 272
;    StringArray* sarray = (StringArray*) param->data;
	ldd R30,y+12
	ldd R31,y+13
	adiw R30,12
	elpm R10,Z+
	elpm R11,Z
	.dbline 274
;    
;    uint8 elmentSize = (uint8)buffer[0];
	movw R30,R20
	ldd R22,z+0
	.dbline 276
;    
;    uint8 numElements = getStringArrayNumElements (param);   
	ldd R16,y+12
	ldd R17,y+13
	xcall _getStringArrayNumElements
	mov R14,R16
	.dbline 279
;    
;    // make sure there is enough data and index is in range   
;    if ((index < numElements) && (len >= (elmentSize + 1))
	cp R12,R16
	brsh L52
X19:
	mov R24,R22
	subi R24,255    ; addi 1
	ldd R0,y+18
	cp R0,R24
	brlo L52
X20:
	ldd R16,y+12
	ldd R17,y+13
	xcall _getMaxElementSize
	mov R2,R16
	clr R3
	mov R4,R22
	clr R5
	cp R2,R4
	cpc R3,R5
	brlt L52
X21:
	.dbline 281
;        && (elmentSize <= getMaxElementSize (param)))
;    {
	.dbline 284
;       // buffer[0] is the length of the element, buffer[1] is the start 
; 	  // of the element val	   
;       return setStringArrayElement(sarray, index, buffer + 1);
	movw R24,R20
	adiw R24,1
	std y+1,R25
	std y+0,R24
	mov R18,R12
	clr R19
	movw R16,R10
	xcall _setStringArrayElement
	mov R10,R16
	xjmp L51
L52:
	.dbline 287
;    }
;    else
;       return FALSE;
	clr R16
	.dbline -2
L51:
	.dbline 0 ; func end
	adiw R28,2
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym r sarray 10 pkS[sStringArray]
	.dbsym r numElements 14 c
	.dbsym r elmentSize 22 c
	.dbsym l len 18 c
	.dbsym r buffer 20 pc
	.dbsym r index 12 c
	.dbsym l param 12 pkS[sParam]
	.dbend
	.dbfunc s writeStringArrayElement _writeStringArrayElement fc
;          value -> R10,R11
;         sarray -> R10,R11
;    numElements -> R14
;         buffer -> R20,R21
;          index -> R12
;          param -> R22,R23
	.even
_writeStringArrayElement:
	xcall push_xgsetF0FC
	mov R12,R18
	movw R22,R16
	sbiw R28,4
	ldd R20,y+14
	ldd R21,y+15
	.dbline -1
	.dbline 295
; }
; 
; /**
;  *  write the specified array element to the byte array
;  *  implements ParamType.writeElement().
;  */
; static boolean writeStringArrayElement(Param *param, uint8 index, char* buffer)
; {
	.dbline 296
;    StringArray* sarray = (StringArray*) param->data;
	movw R30,R22
	adiw R30,12
	elpm R10,Z+
	elpm R11,Z
	.dbline 298
;    
;    uint8 numElements = getStringArrayNumElements (param);   
	movw R16,R22
	xcall _getStringArrayNumElements
	mov R14,R16
	.dbline 301
; 
;    // make sure that the index is in range   
;    if (index < numElements)
	cp R12,R16
	brsh L55
X22:
	.dbline 302
;    {
	.dbline 305
;       // buffer[0] is the length of the element, buffer[1] is the start of the 
; 	  // element val   
;       char* value = getStringArrayElement(sarray, index, buffer + 1,
	movw R16,R22
	xcall _getMaxElementSize
	mov R2,R16
	clr R3
	std y+3,R3
	std y+2,R2
	movw R24,R20
	adiw R24,1
	std y+1,R25
	std y+0,R24
	mov R18,R12
	clr R19
	movw R16,R10
	xcall _getStringArrayElement
	movw R10,R16
	.dbline 307
; 	                getMaxElementSize (param));
;       buffer[0] = strlen(value) + 1;
	xcall _strlen
	movw R22,R16
	movw R24,R22
	adiw R24,1
	movw R30,R20
	std z+0,R24
	.dbline 308
;       return buffer[0] + 1;
	ldd R16,z+0
	subi R16,255    ; addi 1
	xjmp L54
L55:
	.dbline 311
;    }
;    else
;       return 0;
	clr R16
	.dbline -2
L54:
	.dbline 0 ; func end
	adiw R28,4
	xjmp pop_xgsetF0FC
	.dbsym r value 10 pc
	.dbsym r sarray 10 pkS[sStringArray]
	.dbsym r numElements 14 c
	.dbsym r buffer 20 pc
	.dbsym r index 12 c
	.dbsym r param 22 pkS[sParam]
	.dbend
	.dbfunc s setStringArrayRelative _setStringArrayRelative fV
;          delta -> R1,R2
;          param -> R0,R1
	.even
_setStringArrayRelative:
	.dbline -1
	.dbline 321
; }
; 
; /**
;  *  adjust the param value up or down the specified number of steps
;  *  implements ParamType.adjustValue().
;  *
;  *  this adjusts the element selected by getIntArrayIndex() 
;  */
; static void setStringArrayRelative(Param *param, int delta)
; {
	.dbline -2
L57:
	.dbline 0 ; func end
	ret
	.dbsym l delta 2 I
	.dbsym l param 0 pkS[sParam]
	.dbend
	.dbfunc s setStringArrayToDefault _setStringArrayToDefault fV
;          param -> R20,R21
	.even
_setStringArrayToDefault:
	st -y,R20
	st -y,R21
	movw R20,R16
	sbiw R28,2
	.dbline -1
	.dbline 330
;    // cannot perform relative set on a string
; }
; 
; /**
;  *  set the parameter to its default value
;  *  implements ParamType.setDefault().
;  */
; static void setStringArrayToDefault(Param *param)
; {
	.dbline 331
;    defaultStringArray((StringArray*) param->data, 
	movw R16,R20
	xcall _getStringArrayNumElements
	mov R4,R16
	movw R16,R20
	push R4
	xcall _getMaxElementSize
	pop R4
	mov R2,R16
	clr R3
	std y+1,R3
	std y+0,R2
	mov R18,R4
	clr R19
	movw R30,R20
	adiw R30,12
	elpm R16,Z+
	elpm R17,Z
	xcall _defaultStringArray
	.dbline -2
L58:
	.dbline 0 ; func end
	adiw R28,2
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r param 20 pkS[sParam]
	.dbend
	.dbfunc s getStringArrayToString _getStringArrayToString fpc
;          index -> R12,R13
;         sarray -> R10,R11
;         buffer -> R14,R15
;          param -> R20,R21
	.even
_getStringArrayToString:
	xcall push_xgset30FC
	movw R14,R18
	movw R20,R16
	sbiw R28,4
	.dbline -1
	.dbline 343
;                        getStringArrayNumElements(param),
;                        getMaxElementSize (param));
; }
; 
; /**
;  *  write the value as a formatted string
;  *  implements ParamType.toString().
;  *
;  *  this displays the element selected by getStringArrayIndex() 
;  */
; static char* getStringArrayToString(Param *param, char *buffer)
; {
	.dbline 344
;    StringArray* sarray = (StringArray*) param->data;
	movw R30,R20
	adiw R30,12
	elpm R10,Z+
	elpm R11,Z
	.dbline 345
;    int index = getStringArrayIndex(sarray, getStringArrayNumElements (param));
	movw R16,R20
	xcall _getStringArrayNumElements
	mov R18,R16
	movw R16,R10
	xcall _getStringArrayIndex
	movw R12,R16
	.dbline 346
;    return getStringArrayElementString(sarray, index, buffer,
	movw R16,R20
	xcall _getMaxElementSize
	mov R20,R16
	mov R2,R20
	clr R3
	std y+3,R3
	std y+2,R2
	std y+1,R15
	std y+0,R14
	movw R18,R12
	movw R16,R10
	xcall _getStringArrayElementString
	movw R10,R16
	.dbline -2
L59:
	.dbline 0 ; func end
	adiw R28,4
	xjmp pop_xgset30FC
	.dbsym r index 12 I
	.dbsym r sarray 10 pkS[sStringArray]
	.dbsym r buffer 14 pc
	.dbsym r param 20 pkS[sParam]
	.dbend
	.dbfunc s getStringArraySize _getStringArraySize fc
;         sarray -> R20,R21
;          param -> R16,R17
	.even
_getStringArraySize:
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 355
;                                       getMaxElementSize (param));
; }
; 
; /**
;  *  get the data size
;  *  implements ParamType.getSize().
;  */
; static uint8 getStringArraySize(Param *param)
; {
	.dbline 356
;    StringArray* sarray = (StringArray*) param->data;
	movw R30,R16
	adiw R30,12
	elpm R20,Z+
	elpm R21,Z
	.dbline 357
;    return sarray->maxLen;
	movw R30,R20
	adiw R30,2
	elpm R16,Z
	.dbline -2
L60:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r sarray 20 pkS[sStringArray]
	.dbsym r param 16 pkS[sParam]
	.dbend
	.area lit(rom, con, rel)
_stringArrayType::
	.word PL_encodeStringArray
	.word PL_readStringArrayFromBuffer
	.word PL_writeStringArrayToBuffer
	.word PL_readStringArrayElement
	.word PL_writeStringArrayElement
	.word PL_setStringArrayRelative
	.word PL_setStringArrayToDefault
	.word PL_getStringArrayToString
	.word PL_getStringArraySize
	.word 17
	.dbsym e stringArrayType _stringArrayType kS[sParamType]
L6:
	.byte 32,37,48,50,'x,0
; }
; 
; /**
;  *  Create a ParamType instance implementing IntArray
;  */
; ParamType stringArrayType =
; {
;    encodeStringArray,
;    readStringArrayFromBuffer,
;    writeStringArrayToBuffer,
;    readStringArrayElement,
;    writeStringArrayElement,
;    setStringArrayRelative,
;    setStringArrayToDefault,
;    getStringArrayToString,
;    getStringArraySize,
;    STRING_ARRAY_TYPE,
; };
	.area  func_lit
PL_getStringArraySize:	.word `_getStringArraySize
PL_getStringArrayToString:	.word `_getStringArrayToString
PL_setStringArrayToDefault:	.word `_setStringArrayToDefault
PL_setStringArrayRelative:	.word `_setStringArrayRelative
PL_writeStringArrayElement:	.word `_writeStringArrayElement
PL_readStringArrayElement:	.word `_readStringArrayElement
PL_writeStringArrayToBuffer:	.word `_writeStringArrayToBuffer
PL_readStringArrayFromBuffer:	.word `_readStringArrayFromBuffer
PL_encodeStringArray:	.word `_encodeStringArray
