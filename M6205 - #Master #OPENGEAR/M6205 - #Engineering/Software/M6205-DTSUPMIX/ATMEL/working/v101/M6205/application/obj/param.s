	.module param.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\params\param.c
	.dbfunc e getParamName _getParamName fpc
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
;         buffer -> R10,R11
;          param -> R12,R13
	.even
_getParamName::
	xcall push_xgset003C
	movw R10,R18
	movw R12,R16
	.dbline -1
	.dbline 52
; // Filename: param.c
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
; //      Parameter database - generic parameter
; 
;  
; #include <string.h>
; #include "params/param.h"
; #include "params/paramdef.h"
; #include "common/binio.h"
; 
; /** get the parameter name as a string */
; char* getParamName(Param *param, char* buffer)
; {
	.dbline 53
;    cstrcpy(buffer, param->name);
	movw R30,R12
	elpm R18,Z+
	elpm R19,Z
	movw R16,R10
	xcall _cstrcpy
	.dbline 54
;    return buffer;
	movw R16,R10
	.dbline -2
L1:
	.dbline 0 ; func end
	xjmp pop_xgset003C
	.dbsym r buffer 10 pc
	.dbsym r param 12 pkS[sParam]
	.dbend
	.dbfunc e getParamString _getParamString fpc
;           impl -> R20,R21
;         buffer -> R10,R11
;          param -> R22,R23
	.even
_getParamString::
	xcall push_xgsetF00C
	movw R10,R18
	movw R22,R16
	.dbline -1
	.dbline 59
; }
; 
; /** get the parameter value as a formatted string */
; char* getParamString(Param *param, char* buffer)
; {
	.dbline 60
;    ParamType *impl = param->impl;
	movw R30,R22
	adiw R30,10
	elpm R20,Z+
	elpm R21,Z
	.dbline 61
;    return impl->toString(param, buffer);
	movw R18,R10
	movw R16,R22
	movw R30,R20
	adiw R30,14
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	xcall xicallx
	.dbline -2
L2:
	.dbline 0 ; func end
	xjmp pop_xgsetF00C
	.dbsym r impl 20 pkS[sParamType]
	.dbsym r buffer 10 pc
	.dbsym r param 22 pkS[sParam]
	.dbend
	.dbfunc e readParamValue _readParamValue fc
;           impl -> R20,R21
;            len -> y+7
;         buffer -> R10,R11
;          param -> R22,R23
	.even
_readParamValue::
	xcall push_xgsetF00C
	movw R10,R18
	movw R22,R16
	sbiw R28,1
	.dbline -1
	.dbline 66
; }
; 
; /** read the param value from the specified byte array */
; boolean readParamValue(Param *param, char* buffer, uint8 len)
; {
	.dbline 67
;    ParamType *impl = param->impl;
	movw R30,R22
	adiw R30,10
	elpm R20,Z+
	elpm R21,Z
	.dbline 68
;    return impl->readValue(param, buffer, len);
	ldd R0,y+7
	std y+0,R0
	movw R18,R10
	movw R16,R22
	movw R30,R20
	adiw R30,2
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	xcall xicallx
	.dbline -2
L3:
	.dbline 0 ; func end
	adiw R28,1
	xjmp pop_xgsetF00C
	.dbsym r impl 20 pkS[sParamType]
	.dbsym l len 7 c
	.dbsym r buffer 10 pc
	.dbsym r param 22 pkS[sParam]
	.dbend
	.dbfunc e writeParamValue _writeParamValue fc
;           impl -> R20,R21
;         buffer -> R10,R11
;          param -> R22,R23
	.even
_writeParamValue::
	xcall push_xgsetF00C
	movw R10,R18
	movw R22,R16
	.dbline -1
	.dbline 73
; }
; 
; /** write the param value to the specified byte array */
; uint8 writeParamValue(Param *param, char* buffer)
; {
	.dbline 74
;    ParamType *impl = param->impl;
	movw R30,R22
	adiw R30,10
	elpm R20,Z+
	elpm R21,Z
	.dbline 75
;    return impl->writeValue(param, buffer);
	movw R18,R10
	movw R16,R22
	movw R30,R20
	adiw R30,4
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	xcall xicallx
	.dbline -2
L4:
	.dbline 0 ; func end
	xjmp pop_xgsetF00C
	.dbsym r impl 20 pkS[sParamType]
	.dbsym r buffer 10 pc
	.dbsym r param 22 pkS[sParam]
	.dbend
	.dbfunc e readParamElement _readParamElement fc
;           impl -> R20,R21
;            len -> y+11
;         buffer -> y+9
;          index -> R10
;          param -> R22,R23
	.even
_readParamElement::
	xcall push_xgsetF00C
	mov R10,R18
	movw R22,R16
	sbiw R28,3
	.dbline -1
	.dbline 80
; }
; 
; /** read the specified element of an array param from the byte array */
; boolean readParamElement(Param* param, uint8 index, char* buffer, uint8 len)
; {
	.dbline 81
;    ParamType *impl = param->impl;
	movw R30,R22
	adiw R30,10
	elpm R20,Z+
	elpm R21,Z
	.dbline 82
;    if (impl->readElement != NULL)
	movw R30,R20
	adiw R30,6
	elpm R2,Z+
	elpm R3,Z
	tst R2
	brne X0
	tst R3
	breq L6
X0:
	.dbline 83
;       return impl->readElement(param, index, buffer, len);
	ldd R0,y+11
	std y+2,R0
	ldd R0,y+9
	ldd R1,y+10
	std y+1,R1
	std y+0,R0
	mov R18,R10
	movw R16,R22
	movw R30,R20
	adiw R30,6
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	xcall xicallx
	xjmp L5
L6:
	.dbline 85
;    else
;       return FALSE;
	clr R16
	.dbline -2
L5:
	.dbline 0 ; func end
	adiw R28,3
	xjmp pop_xgsetF00C
	.dbsym r impl 20 pkS[sParamType]
	.dbsym l len 11 c
	.dbsym l buffer 9 pc
	.dbsym r index 10 c
	.dbsym r param 22 pkS[sParam]
	.dbend
	.dbfunc e writeParamElement _writeParamElement fc
;           impl -> R20,R21
;         buffer -> y+8
;          index -> R10
;          param -> R22,R23
	.even
_writeParamElement::
	xcall push_xgsetF00C
	mov R10,R18
	movw R22,R16
	sbiw R28,2
	.dbline -1
	.dbline 90
; }
; 
; /** write the specified element of an array param to the byte array */
; uint8 writeParamElement(Param *param, uint8 index, char* buffer)
; {
	.dbline 91
;    ParamType *impl = param->impl;
	movw R30,R22
	adiw R30,10
	elpm R20,Z+
	elpm R21,Z
	.dbline 92
;    if (impl->writeElement != NULL)
	movw R30,R20
	adiw R30,8
	elpm R2,Z+
	elpm R3,Z
	tst R2
	brne X1
	tst R3
	breq L9
X1:
	.dbline 93
;       return impl->writeElement(param, index, buffer);
	ldd R0,y+8
	ldd R1,y+9
	std y+1,R1
	std y+0,R0
	mov R18,R10
	movw R16,R22
	movw R30,R20
	adiw R30,8
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	xcall xicallx
	xjmp L8
L9:
	.dbline 95
;    else
;       return 0;
	clr R16
	.dbline -2
L8:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF00C
	.dbsym r impl 20 pkS[sParamType]
	.dbsym l buffer 8 pc
	.dbsym r index 10 c
	.dbsym r param 22 pkS[sParam]
	.dbend
	.dbfunc e setParamToDefault _setParamToDefault fV
;           impl -> R20,R21
;          param -> R22,R23
	.even
_setParamToDefault::
	xcall push_xgsetF000
	movw R22,R16
	.dbline -1
	.dbline 100
; }
; 
; /** set the parameter to its default value */
; void setParamToDefault(Param *param)
; {
	.dbline 101
;    ParamType *impl = param->impl;
	movw R30,R22
	adiw R30,10
	elpm R20,Z+
	elpm R21,Z
	.dbline 102
;    impl->setDefault(param);
	movw R16,R22
	movw R30,R20
	adiw R30,12
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	xcall xicallx
	.dbline -2
L11:
	.dbline 0 ; func end
	xjmp pop_xgsetF000
	.dbsym r impl 20 pkS[sParamType]
	.dbsym r param 22 pkS[sParam]
	.dbend
	.dbfunc e setParamRelative _setParamRelative fV
;           impl -> R20,R21
;          delta -> R10,R11
;          param -> R22,R23
	.even
_setParamRelative::
	xcall push_xgsetF00C
	movw R10,R18
	movw R22,R16
	.dbline -1
	.dbline 107
; }
; 
; /** set the parameter to its default value */
; void setParamRelative(Param *param, int delta)
; {
	.dbline 108
;    ParamType *impl = param->impl;
	movw R30,R22
	adiw R30,10
	elpm R20,Z+
	elpm R21,Z
	.dbline 109
;    impl->adjustValue(param, delta);
	movw R18,R10
	movw R16,R22
	movw R30,R20
	adiw R30,10
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	xcall xicallx
	.dbline -2
L12:
	.dbline 0 ; func end
	xjmp pop_xgsetF00C
	.dbsym r impl 20 pkS[sParamType]
	.dbsym r delta 10 I
	.dbsym r param 22 pkS[sParam]
	.dbend
	.dbfunc e getParamSize _getParamSize fc
;           impl -> R20,R21
;          param -> R22,R23
	.even
_getParamSize::
	xcall push_xgsetF000
	movw R22,R16
	.dbline -1
	.dbline 114
; }
; 
; /** get the parameter data size */
; uint8 getParamSize(Param *param)
; {
	.dbline 115
;    ParamType *impl = param->impl;
	movw R30,R22
	adiw R30,10
	elpm R20,Z+
	elpm R21,Z
	.dbline 116
;    return impl->getSize(param);
	movw R16,R22
	movw R30,R20
	adiw R30,16
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	xcall xicallx
	.dbline -2
L13:
	.dbline 0 ; func end
	xjmp pop_xgsetF000
	.dbsym r impl 20 pkS[sParamType]
	.dbsym r param 22 pkS[sParam]
	.dbend
	.dbfunc e getParamType _getParamType fc
;           impl -> R20,R21
;          param -> R16,R17
	.even
_getParamType::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 121
; }
; 
; /** get the parameter data type */
; uint8 getParamType(Param *param)
; {
	.dbline 122
;    ParamType *impl = param->impl;
	movw R30,R16
	adiw R30,10
	elpm R20,Z+
	elpm R21,Z
	.dbline 123
;    return impl->type;
	movw R30,R20
	adiw R30,18
	elpm R16,Z
	.dbline -2
L14:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r impl 20 pkS[sParamType]
	.dbsym r param 16 pkS[sParam]
	.dbend
	.dbfunc e parAccessReadWrite _parAccessReadWrite fc
	.even
_parAccessReadWrite::
	.dbline -1
	.dbline 141
; }
; 
; // these define where info is coded in the param descriptor message
; #define PARAM_OFFSET_OID          0   // 2 byte value
; #define PARAM_OFFSET_LENGTH       2
; #define PARAM_OFFSET_VERSION      3
; #define PARAM_OFFSET_TYPE         4
; #define PARAM_OFFSET_SIZE         5
; #define PARAM_OFFSET_ACCESS       6
; #define PARAM_OFFSET_PRECISION    7
; #define PARAM_OFFSET_WIDGET       8
; #define PARAM_OFFSET_NAMELEN      9
; #define PARAM_OFFSET_NAME        10
; 
; #define PARAM_VERSION             2   // version of this param format
; 
; uint8 parAccessReadWrite (void)
; {
	.dbline 142
;    return  ACCESS_CTRL_READWRITE;
	ldi R16,1
	.dbline -2
L15:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e parAccessReadOnly _parAccessReadOnly fc
	.even
_parAccessReadOnly::
	.dbline -1
	.dbline 146
; }
; 
; uint8 parAccessReadOnly (void)
; {
	.dbline 147
;    return  ACCESS_CTRL_READONLY;
	clr R16
	.dbline -2
L16:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e writeParamDescriptor _writeParamDescriptor fc
;           clen -> R10
;           impl -> R10,R11
;         offset -> R20
;        namelen -> R14
;         length -> R20
;         buffer -> R22,R23
;          param -> y+10
	.even
_writeParamDescriptor::
	xcall push_arg4
	xcall push_xgsetF0FC
	movw R22,R18
	.dbline -1
	.dbline 152
; }
; 
; /** write all of the parameter data to the specified buffer */
; uint8 writeParamDescriptor(Param *param, char *buffer)
; {
	.dbline 153
;    ParamType *impl = param->impl;
	ldd R30,y+10
	ldd R31,y+11
	adiw R30,10
	elpm R10,Z+
	elpm R11,Z
	.dbline 156
;    uint8 length; // total length
;    uint8 clen;   // constraint length
;    uint8 namelen = cstrlen(param->name) + 1;
	ldd R30,y+10
	ldd R31,y+11
	elpm R16,Z+
	elpm R17,Z
	xcall _cstrlen
	movw R24,R16
	adiw R24,1
	mov R14,R24
	.dbline 157
;    uint8 offset  = PARAM_OFFSET_NAME + namelen;
	mov R20,R24
	subi R20,246    ; addi 10
	.dbline 160
; 
;    // fill in all of the fixed-length fields
;    writeUint(param->oid, &buffer[PARAM_OFFSET_OID]);
	movw R18,R22
	ldd R30,y+10
	ldd R31,y+11
	adiw R30,2
	elpm R16,Z+
	elpm R17,Z
	xcall _writeUint
	.dbline 161
;    buffer[PARAM_OFFSET_VERSION]   = PARAM_VERSION;
	ldi R24,2
	movw R30,R22
	std z+3,R24
	.dbline 162
;    buffer[PARAM_OFFSET_TYPE]      = getParamType(param);
	ldd R16,y+10
	ldd R17,y+11
	xcall _getParamType
	movw R30,R22
	std z+4,R16
	.dbline 163
;    buffer[PARAM_OFFSET_SIZE]      = getParamSize(param);
	ldd R16,y+10
	ldd R17,y+11
	xcall _getParamSize
	mov R12,R16
	movw R30,R22
	std z+5,R12
	.dbline 164
;    buffer[PARAM_OFFSET_ACCESS]    = 
	ldd R30,y+10
	ldd R31,y+11
	adiw R30,6
	elpm R2,Z+
	elpm R3,Z
	tst R2
	brne X2
	tst R3
	breq L18
X2:
	ldd R30,y+10
	ldd R31,y+11
	adiw R30,6
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	xcall xicallx
	mov R12,R16
	clr R13
	xjmp L19
L18:
	clr R12
	clr R13
L19:
	movw R30,R22
	std z+6,R12
	.dbline 166
;           param->access ? param->access () : ACCESS_CTRL_READONLY;
;    buffer[PARAM_OFFSET_PRECISION] = param->precision;
	ldd R30,y+10
	ldd R31,y+11
	adiw R30,8
	elpm R2,Z
	movw R30,R22
	std z+7,R2
	.dbline 167
;    buffer[PARAM_OFFSET_WIDGET]    = param->widget;
	ldd R30,y+10
	ldd R31,y+11
	adiw R30,9
	elpm R2,Z
	movw R30,R22
	std z+8,R2
	.dbline 170
; 
;    // fill in the name
;    buffer[PARAM_OFFSET_NAMELEN]   = namelen;
	std z+9,R14
	.dbline 171
;    cstrcpy(&buffer[PARAM_OFFSET_NAME], param->name);
	ldd R30,y+10
	ldd R31,y+11
	elpm R18,Z+
	elpm R19,Z
	movw R16,R22
	subi R16,246  ; offset = 10
	sbci R17,255
	xcall _cstrcpy
	.dbline 174
; 
;    // write the type-specific content
;    clen = impl->writeDesc(param, &buffer[offset]);
	mov R18,R20
	clr R19
	add R18,R22
	adc R19,R23
	ldd R16,y+10
	ldd R17,y+11
	movw R30,R10
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	xcall xicallx
	mov R10,R16
	.dbline 175
;    length = offset + clen;
	add R20,R16
	.dbline 178
; 
;    // fill in the total length
;    buffer[PARAM_OFFSET_LENGTH]   = length - PARAM_OFFSET_VERSION;
	mov R24,R20
	subi R24,3
	movw R30,R22
	std z+2,R24
	.dbline 179
;    return length;
	mov R16,R20
	.dbline -2
L17:
	.dbline 0 ; func end
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym r clen 10 c
	.dbsym r impl 10 pkS[sParamType]
	.dbsym r offset 20 c
	.dbsym r namelen 14 c
	.dbsym r length 20 c
	.dbsym r buffer 22 pc
	.dbsym l param 10 pkS[sParam]
	.dbend
; }
