	.module parcomm.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\M6205\zeuslib\framework\parcomm.c
	.dbfunc s sendParamValue _sendParamValue fV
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
;           dlen -> R12
;         buffer -> y+4
;            msg -> y+270
;           dest -> R10
;          param -> R20,R21
	.even
_sendParamValue:
	xcall push_xgset303C
	mov R10,R18
	movw R20,R16
	sbiw R28,63
	sbiw R28,63
	sbiw R28,63
	sbiw R28,63
	sbiw R28,12  ; offset = 264
	.dbline -1
	.dbline 62
; // Filename: parcomm.c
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
; //      Handles OGP access to the parameter database.
; 
; 
; // system includes
; #include <stdio.h> //Ali-Add
; #include <string.h>
; 
; #include "common/binio.h"
; #include "common/ogp.h"
; #include "common/clock.h"
; 
; #include "framework/parcomm.h"
; #include "framework/parman.h"
; #include "framework/logcomm.h" //Ali-Add
; #include "framework/logman.h" //Ali-Add
; 
; /**
;  *  send a parameter value to the control system
;  */
; static void sendParamValue(Param *param, uint8 dest, uint8 msg)
; {
	.dbline 64
;    char buffer[OGP_MTU];
;    uint8 dlen = writeParamValue(param, &buffer[4]);
	movw R18,R28
	subi R18,248  ; offset = 8
	sbci R19,255
	movw R16,R20
	xcall _writeParamValue
	mov R12,R16
	.dbline 66
; 
;    buffer[0] = OGP_OK;
	clr R2
	std y+4,R2
	.dbline 67
;    writeUint(param->oid, &buffer[1]);
	movw R18,R28
	subi R18,251  ; offset = 5
	sbci R19,255
	movw R30,R20
	adiw R30,2
	elpm R16,Z+
	elpm R17,Z
	xcall _writeUint
	.dbline 68
;    buffer[3] = dlen;
	std y+7,R12
	.dbline 70
; 
;    ogpSendMessage(dest, msg, dlen + 4, buffer);
	movw R24,R28
	adiw R24,4
	std y+3,R25
	std y+2,R24
	mov R24,R12
	clr R25
	adiw R24,4
	std y+1,R25
	std y+0,R24
	movw R30,R28
	subi R30,242  ; addi 270
	sbci R31,254
	ldd R18,z+0
	mov R16,R10
	xcall _ogpSendMessage
	.dbline -2
L2:
	.dbline 0 ; func end
	adiw R28,63
	adiw R28,63
	adiw R28,63
	adiw R28,63
	adiw R28,12  ; offset = 264
	xjmp pop_xgset303C
	.dbsym r dlen 12 c
	.dbsym l buffer 4 A[260:260]c
	.dbsym l msg 270 c
	.dbsym r dest 10 c
	.dbsym r param 20 pkS[sParam]
	.dbend
	.dbfunc s sendArrayElement _sendArrayElement fV
;           dlen -> R10
;         buffer -> y+4
;            msg -> y+272
;           dest -> y+270
;          index -> R12
;          param -> R20,R21
	.even
_sendArrayElement:
	xcall push_xgset303C
	mov R12,R18
	movw R20,R16
	sbiw R28,63
	sbiw R28,63
	sbiw R28,63
	sbiw R28,63
	sbiw R28,12  ; offset = 264
	.dbline -1
	.dbline 77
; }
; 
; /**
;  *  send an element of an array parameter to the control system
;  */
; static void sendArrayElement(Param *param, uint8 index, uint8 dest, uint8 msg)
; {
	.dbline 79
;    char buffer[OGP_MTU];
;    uint8 dlen = writeParamElement(param, index, &buffer[6]);
	movw R24,R28
	adiw R24,10
	std y+1,R25
	std y+0,R24
	mov R18,R12
	movw R16,R20
	xcall _writeParamElement
	mov R10,R16
	.dbline 82
; 
;    // return OK if something is written, otherwise send back an error
;    if (dlen > 0)
	ldi R24,0
	cp R24,R16
	brsh L8
X0:
	.dbline 83
;       buffer[0] = OGP_OK;
	clr R2
	std y+4,R2
	xjmp L9
L8:
	.dbline 85
;    else
;       buffer[0] = OGP_PARAM_BADINDEX;
	ldi R24,21
	std y+4,R24
L9:
	.dbline 87
; 
;    writeUint(param->oid, &buffer[1]);
	movw R18,R28
	subi R18,251  ; offset = 5
	sbci R19,255
	movw R30,R20
	adiw R30,2
	elpm R16,Z+
	elpm R17,Z
	xcall _writeUint
	.dbline 88
;    writeUint(index,      &buffer[3]);
	movw R18,R28
	subi R18,249  ; offset = 7
	sbci R19,255
	mov R16,R12
	clr R17
	xcall _writeUint
	.dbline 89
;    buffer[5] = dlen;
	std y+9,R10
	.dbline 91
; 
;    ogpSendMessage(dest, msg, dlen + 6, buffer);
	movw R24,R28
	adiw R24,4
	std y+3,R25
	std y+2,R24
	mov R24,R10
	clr R25
	adiw R24,6
	std y+1,R25
	std y+0,R24
	movw R30,R28
	subi R30,240  ; addi 272
	sbci R31,254
	ldd R18,z+0
	movw R30,R28
	subi R30,242  ; addi 270
	sbci R31,254
	ldd R16,z+0
	xcall _ogpSendMessage
	.dbline -2
L6:
	.dbline 0 ; func end
	adiw R28,63
	adiw R28,63
	adiw R28,63
	adiw R28,63
	adiw R28,12  ; offset = 264
	xjmp pop_xgset303C
	.dbsym r dlen 10 c
	.dbsym l buffer 4 A[260:260]c
	.dbsym l msg 272 c
	.dbsym l dest 270 c
	.dbsym r index 12 c
	.dbsym r param 20 pkS[sParam]
	.dbend
	.dbfunc e rxGetNumParams _rxGetNumParams fV
;        message -> y+4
;           data -> y+18
;            len -> y+16
;            msg -> y+14
;           dest -> R20
;         source -> R10
	.even
_rxGetNumParams::
	st -y,R10
	st -y,R20
	mov R20,R18
	mov R10,R16
	sbiw R28,12
	.dbline -1
	.dbline 99
; }
; 
; /**
;  *  handle the OGP_GET_NUMPARAMS message
;  */
; void rxGetNumParams(uint8 source, uint8 dest, uint8 msg,
;                     uint16 len, unsigned char *data)
; {
	.dbline 102
;    char message[8];
; 
;    len = 0;       // keep compiler happy
	clr R0
	clr R1
	std y+17,R1
	std y+16,R0
	.dbline 103
;    data = 0;      // keep compiler happy
	std y+19,R1
	std y+18,R0
	.dbline 104
;    dest &= OGP_ADDRESS_MASK;
	andi R20,63
	.dbline 106
; 
;    message[0] = OGP_OK;
	clr R2
	std y+4,R2
	.dbline 107
;    writeUint(getNumParams(), &message[1]);
	xcall _getNumParams
	movw R18,R28
	subi R18,251  ; offset = 5
	sbci R19,255
	xcall _writeUint
	.dbline 108
;    ogpSendMessage(source, msg | OGP_RESPONSE, 3, message);
	movw R24,R28
	adiw R24,4
	std y+3,R25
	std y+2,R24
	ldi R24,3
	ldi R25,0
	std y+1,R25
	std y+0,R24
	ldd R18,y+14
	ori R18,128
	mov R16,R10
	xcall _ogpSendMessage
	.dbline -2
L13:
	.dbline 0 ; func end
	adiw R28,12
	ld R20,y+
	ld R10,y+
	ret
	.dbsym l message 4 A[8:8]c
	.dbsym l data 18 pc
	.dbsym l len 16 i
	.dbsym l msg 14 c
	.dbsym r dest 20 c
	.dbsym r source 10 c
	.dbend
	.dbfunc e rxGetParamOids _rxGetParamOids fV
;         buffer -> y+5
;             ix -> R22
;      numParams -> R10,R11
;          start -> R14,R15
;          count -> R20
;           data -> R22,R23
;            len -> y+281
;            msg -> R12
;           dest -> R20
;         source -> y+275
	.even
_rxGetParamOids::
	xcall push_arg4
	xcall push_xgsetF0FC
	mov R20,R18
	sbiw R28,63
	sbiw R28,63
	sbiw R28,63
	sbiw R28,63
	sbiw R28,13  ; offset = 265
	movw R30,R28
	subi R30,233  ; addi 279
	sbci R31,254
	ldd R12,z+0
	movw R30,R28
	subi R30,229  ; addi 283
	sbci R31,254
	ldd R22,z+0
	ldd R23,z+1
	.dbline -1
	.dbline 116
; }
; 
; /**
;  *  handle the OGP_GET_PARAMOIDS message
;  */
; void rxGetParamOids(uint8 source, uint8 dest, uint8 msg,
;                     uint16 len, unsigned char *data)
; {
	.dbline 117
;    dest &= OGP_ADDRESS_MASK;
	andi R20,63
	.dbline 120
; 
;    // make sure the message is long enough
;    if (len < 4)
	movw R30,R28
	subi R30,231  ; addi 281
	sbci R31,254
	ldd R24,z+0
	ldd R25,z+1
	cpi R24,4
	ldi R30,0
	cpc R25,R30
	brsh L16
X1:
	.dbline 121
;    {
	.dbline 122
;       ogpSendReply(source, msg, 3, data, OGP_INVALID_LENGTH);
	ldi R24,2
	std y+4,R24
	std y+3,R23
	std y+2,R22
	ldi R24,3
	ldi R25,0
	std y+1,R25
	std y+0,R24
	mov R18,R12
	movw R30,R28
	subi R30,237  ; addi 275
	sbci R31,254
	ldd R16,z+0
	xcall _ogpSendReply
	.dbline 123
;    }
	xjmp L17
L16:
	.dbline 126
; 
;    else
;    {
	.dbline 128
;       // read the starting index and the number to get
;       uint16 numParams = getNumParams();
	xcall _getNumParams
	movw R10,R16
	.dbline 129
;       uint16 start = readUint(&data[1]);
	movw R16,R22
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _readUint
	movw R14,R16
	.dbline 130
;       uint8  count = data[3];
	movw R30,R22
	ldd R20,z+3
	.dbline 131
;       if (count == 0 || count > 128)
	tst R20
	breq L20
X2:
	ldi R24,128
	cp R24,R20
	brsh L18
X3:
L20:
	.dbline 132
;         count = 128;
	ldi R20,128
L18:
	.dbline 135
; 
;       // return error if not found
;       if (start >= numParams)
	cp R14,R10
	cpc R15,R11
	brlo L21
X4:
	.dbline 136
;       {
	.dbline 137
;          ogpSendReply(source, msg, 3, data, OGP_PARAM_NOTFOUND);
	ldi R24,17
	std y+4,R24
	std y+3,R23
	std y+2,R22
	ldi R24,3
	ldi R25,0
	std y+1,R25
	std y+0,R24
	mov R18,R12
	movw R30,R28
	subi R30,237  ; addi 275
	sbci R31,254
	ldd R16,z+0
	xcall _ogpSendReply
	.dbline 138
;       }
	xjmp L22
L21:
	.dbline 142
; 
;       // otherwise fill in the struct and return OK
;       else
;       {
	.dbline 146
;          char buffer[OGP_MTU];
;          uint8 ix;
; 
;          if (start + count > numParams)
	mov R2,R20
	clr R3
	movw R4,R14
	add R4,R2
	adc R5,R3
	cp R10,R4
	cpc R11,R5
	brsh L23
X5:
	.dbline 147
;             count = numParams - start;
	mov R20,R10
	sub R20,R14
	sbc R21,R15
L23:
	.dbline 149
; 
;          writeUint(start, &buffer[1]);
	movw R18,R28
	subi R18,250  ; offset = 6
	sbci R19,255
	movw R16,R14
	xcall _writeUint
	.dbline 150
;          buffer[3] = count;
	std y+8,R20
	.dbline 152
; 
;          for (ix = 0; ix < count; ix++)
	clr R22
	xjmp L30
L27:
	.dbline 153
;          {
	.dbline 154
;             writeUint(getParamByIndex(start + ix)->oid, &buffer[4 + 2 * ix]);
	mov R2,R22
	clr R3
	movw R16,R14
	add R16,R2
	adc R17,R3
	xcall _getParamByIndex
	movw R10,R16
	movw R24,R28
	adiw R24,9
	mov R18,R22
	clr R19
	lsl R18
	rol R19
	add R18,R24
	adc R19,R25
	movw R30,R10
	adiw R30,2
	elpm R16,Z+
	elpm R17,Z
	xcall _writeUint
	.dbline 155
;          }
L28:
	.dbline 152
	inc R22
L30:
	.dbline 152
	cp R22,R20
	brlo L27
X6:
	.dbline 156
;          ogpSendReply(source, msg, 4 + 2 * count, buffer, OGP_OK);
	clr R2
	std y+4,R2
	movw R24,R28
	adiw R24,5
	std y+3,R25
	std y+2,R24
	mov R24,R20
	clr R25
	lsl R24
	rol R25
	adiw R24,4
	std y+1,R25
	std y+0,R24
	mov R18,R12
	movw R30,R28
	subi R30,237  ; addi 275
	sbci R31,254
	ldd R16,z+0
	xcall _ogpSendReply
	.dbline 157
;       }
L22:
	.dbline 158
;    }
L17:
	.dbline -2
L15:
	.dbline 0 ; func end
	adiw R28,63
	adiw R28,63
	adiw R28,63
	adiw R28,63
	adiw R28,13  ; offset = 265
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym l buffer 5 A[260:260]c
	.dbsym r ix 22 c
	.dbsym r numParams 10 i
	.dbsym r start 14 i
	.dbsym r count 20 c
	.dbsym r data 22 pc
	.dbsym l len 281 i
	.dbsym r msg 12 c
	.dbsym r dest 20 c
	.dbsym l source 275 c
	.dbend
	.dbfunc e rxGetDescriptor _rxGetDescriptor fV
;         buffer -> y+5
;           dlen -> R14
;            oid -> R14,R15
;          param -> R14,R15
;           data -> R20,R21
;            len -> y+277
;            msg -> R12
;           dest -> R22
;         source -> R10
	.even
_rxGetDescriptor::
	xcall push_xgsetF0FC
	mov R22,R18
	mov R10,R16
	sbiw R28,63
	sbiw R28,63
	sbiw R28,63
	sbiw R28,63
	sbiw R28,13  ; offset = 265
	movw R30,R28
	subi R30,237  ; addi 275
	sbci R31,254
	ldd R12,z+0
	movw R30,R28
	subi R30,233  ; addi 279
	sbci R31,254
	ldd R20,z+0
	ldd R21,z+1
	.dbline -1
	.dbline 166
; }
; 
; /**
;  *  handle the OGP_GET_DESCRIPTOR message
;  */
; void rxGetDescriptor(uint8 source, uint8 dest, uint8 msg,
;                      uint16 len, unsigned char *data)
; {
	.dbline 167
;    dest &= OGP_ADDRESS_MASK;
	andi R22,63
	.dbline 170
; 
;    // make sure the message is long enough
;    if (len < 3)
	movw R30,R28
	subi R30,235  ; addi 277
	sbci R31,254
	ldd R24,z+0
	ldd R25,z+1
	cpi R24,3
	ldi R30,0
	cpc R25,R30
	brsh L33
X7:
	.dbline 171
;    {
	.dbline 172
;       ogpSendReply(source, msg, 3, data, OGP_INVALID_LENGTH);
	ldi R24,2
	std y+4,R24
	std y+3,R21
	std y+2,R20
	ldi R24,3
	ldi R25,0
	std y+1,R25
	std y+0,R24
	mov R18,R12
	mov R16,R10
	xcall _ogpSendReply
	.dbline 173
;    }
	xjmp L34
L33:
	.dbline 176
; 
;    else
;    {
	.dbline 178
;       // read the object ID and look up the param
;       uint16 oid = readUint(&data[1]);
	movw R16,R20
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _readUint
	.dbline 179
;       Param *param = getParamByOid(oid);
	xcall _getParamByOid
	movw R14,R16
	.dbline 182
; 
;       // return error if not found
;       if (param == NULL)
	cpi R16,0
	cpc R16,R17
	brne L35
X8:
	.dbline 183
;       {
	.dbline 184
;          ogpSendReply(source, msg, 3, data, OGP_PARAM_NOTFOUND);
	ldi R24,17
	std y+4,R24
	std y+3,R21
	std y+2,R20
	ldi R24,3
	ldi R25,0
	std y+1,R25
	std y+0,R24
	mov R18,R12
	mov R16,R10
	xcall _ogpSendReply
	.dbline 185
;       }
	xjmp L36
L35:
	.dbline 189
; 
;       // otherwise fill in the struct and return OK
;       else
;       {
	.dbline 191
;          char buffer[OGP_MTU];
;          uint8 dlen = writeParamDescriptor(param, &buffer[1]);
	movw R18,R28
	subi R18,250  ; offset = 6
	sbci R19,255
	movw R16,R14
	xcall _writeParamDescriptor
	mov R14,R16
	.dbline 192
;          ogpSendReply(source, msg, dlen + 1, buffer, OGP_OK);
	clr R2
	std y+4,R2
	movw R24,R28
	adiw R24,5
	std y+3,R25
	std y+2,R24
	mov R24,R14
	clr R25
	adiw R24,1
	std y+1,R25
	std y+0,R24
	mov R18,R12
	mov R16,R10
	xcall _ogpSendReply
	.dbline 193
;       }
L36:
	.dbline 194
;    }
L34:
	.dbline -2
L32:
	.dbline 0 ; func end
	adiw R28,63
	adiw R28,63
	adiw R28,63
	adiw R28,63
	adiw R28,13  ; offset = 265
	xjmp pop_xgsetF0FC
	.dbsym l buffer 5 A[260:260]c
	.dbsym r dlen 14 c
	.dbsym r oid 14 i
	.dbsym r param 14 pkS[sParam]
	.dbsym r data 20 pc
	.dbsym l len 277 i
	.dbsym r msg 12 c
	.dbsym r dest 22 c
	.dbsym r source 10 c
	.dbend
	.dbfunc e rxGetParamName _rxGetParamName fV
;        namelen -> R14
;         buffer -> y+5
;            oid -> R14,R15
;          param -> R20,R21
;           data -> R22,R23
;            len -> y+81
;            msg -> R12
;           dest -> R20
;         source -> R10
	.even
_rxGetParamName::
	xcall push_xgsetF0FC
	mov R20,R18
	mov R10,R16
	sbiw R28,63
	sbiw R28,6  ; offset = 69
	movw R30,R28
	subi R30,177  ; addi 79
	sbci R31,255
	ldd R12,z+0
	movw R30,R28
	subi R30,173  ; addi 83
	sbci R31,255
	ldd R22,z+0
	ldd R23,z+1
	.dbline -1
	.dbline 202
; }
; 
; /**
;  *  handle the OGP_GET_PARAM_NAME message
;  */
; void rxGetParamName(uint8 source, uint8 dest, uint8 msg,
;                     uint16 len, unsigned char *data)
; {
	.dbline 203
;    dest &= OGP_ADDRESS_MASK;
	andi R20,63
	.dbline 206
; 
;    // make sure the message is long enough
;    if (len < 3)
	movw R30,R28
	subi R30,175  ; addi 81
	sbci R31,255
	ldd R24,z+0
	ldd R25,z+1
	cpi R24,3
	ldi R30,0
	cpc R25,R30
	brsh L39
X9:
	.dbline 207
;    {
	.dbline 208
;       ogpSendReply(source, msg, 3, data, OGP_INVALID_LENGTH);
	ldi R24,2
	std y+4,R24
	std y+3,R23
	std y+2,R22
	ldi R24,3
	ldi R25,0
	std y+1,R25
	std y+0,R24
	mov R18,R12
	mov R16,R10
	xcall _ogpSendReply
	.dbline 209
;    }
	xjmp L40
L39:
	.dbline 212
; 
;    else
;    {
	.dbline 214
;       // read the object ID and look up the param
;       uint16 oid = readUint(&data[1]);
	movw R16,R22
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _readUint
	movw R14,R16
	.dbline 215
;       Param *param = getParamByOid(oid);
	xcall _getParamByOid
	movw R20,R16
	.dbline 218
; 
;       // return error if not found
;       if (param == NULL)
	cpi R16,0
	cpc R16,R17
	brne L41
X10:
	.dbline 219
;       {
	.dbline 220
;          ogpSendReply(source, msg, 3, data, OGP_PARAM_NOTFOUND);
	ldi R24,17
	std y+4,R24
	std y+3,R23
	std y+2,R22
	ldi R24,3
	ldi R25,0
	std y+1,R25
	std y+0,R24
	mov R18,R12
	mov R16,R10
	xcall _ogpSendReply
	.dbline 221
;       }
	xjmp L42
L41:
	.dbline 225
; 
;       // otherwise fill in the struct and return OK
;       else
;       {
	.dbline 228
;          char buffer[64];
;          uint8 namelen;
;          writeUint(param->oid, &buffer[1]);
	movw R18,R28
	subi R18,250  ; offset = 6
	sbci R19,255
	movw R30,R20
	adiw R30,2
	elpm R16,Z+
	elpm R17,Z
	xcall _writeUint
	.dbline 229
;          getParamName(param, &buffer[4]);
	movw R18,R28
	subi R18,247  ; offset = 9
	sbci R19,255
	movw R16,R20
	xcall _getParamName
	.dbline 230
;          namelen = strlen(&buffer[4]) + 1;
	movw R16,R28
	subi R16,247  ; offset = 9
	sbci R17,255
	xcall _strlen
	movw R20,R16
	movw R24,R20
	adiw R24,1
	mov R14,R24
	.dbline 231
;          buffer[3] = namelen;
	std y+8,R14
	.dbline 232
;          ogpSendReply(source, msg, 4 + namelen, buffer, OGP_OK);
	clr R2
	std y+4,R2
	movw R24,R28
	adiw R24,5
	std y+3,R25
	std y+2,R24
	mov R24,R14
	clr R25
	adiw R24,4
	std y+1,R25
	std y+0,R24
	mov R18,R12
	mov R16,R10
	xcall _ogpSendReply
	.dbline 233
;       }
L42:
	.dbline 234
;    }
L40:
	.dbline -2
L38:
	.dbline 0 ; func end
	adiw R28,63
	adiw R28,6  ; offset = 69
	xjmp pop_xgsetF0FC
	.dbsym r namelen 14 c
	.dbsym l buffer 5 A[64:64]c
	.dbsym r oid 14 i
	.dbsym r param 20 pkS[sParam]
	.dbsym r data 22 pc
	.dbsym l len 81 i
	.dbsym r msg 12 c
	.dbsym r dest 20 c
	.dbsym r source 10 c
	.dbend
	.dbfunc e rxGetParam _rxGetParam fV
;          param -> R10,R11
;            oid -> R14,R15
;           data -> R22,R23
;            len -> y+17
;            msg -> R20
;           dest -> R10
;         source -> R12
	.even
_rxGetParam::
	xcall push_xgsetF0FC
	mov R10,R18
	mov R12,R16
	sbiw R28,5
	ldd R20,y+15
	ldd R22,y+19
	ldd R23,y+20
	.dbline -1
	.dbline 242
; }
; 
; /**
;  *  handle the OGP_GET_PARAM message
;  */
; void rxGetParam(uint8 source, uint8 dest, uint8 msg,
;                 uint16 len, unsigned char *data)
; {
	.dbline 243
;    dest &= OGP_ADDRESS_MASK;
	mov R24,R10
	andi R24,63
	mov R10,R24
	.dbline 246
; 
;    // make sure the message is long enough
;    if (len < 3)
	ldd R24,y+17
	ldd R25,y+18
	cpi R24,3
	ldi R30,0
	cpc R25,R30
	brsh L48
X11:
	.dbline 247
;    {
	.dbline 248
;       ogpSendReply(source, msg, 3, data, OGP_INVALID_LENGTH);
	ldi R24,2
	std y+4,R24
	std y+3,R23
	std y+2,R22
	ldi R24,3
	ldi R25,0
	std y+1,R25
	std y+0,R24
	mov R18,R20
	mov R16,R12
	xcall _ogpSendReply
	.dbline 249
;    }
	xjmp L49
L48:
	.dbline 252
; 
;    else
;    {
	.dbline 254
;       // read the object ID and look up the param
;       uint16 oid = readUint(&data[1]);
	movw R16,R22
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _readUint
	movw R14,R16
	.dbline 255
;       Param *param = getParamByOid(oid);
	xcall _getParamByOid
	movw R10,R16
	.dbline 258
; 
; //Ali-Add Start
;       if (oid == DATA_LOGGING_OID)
	movw R24,R14
	cpi R24,97
	ldi R30,15
	cpc R25,R30
	brne L50
X12:
	.dbline 259
; 	  {
	.dbline 263
;          //unsigned int t = getTickCount();
; 
; 		 //cprintf("request received: %.5u\n", t);
; 		 rxLoggingData(data);
	movw R16,R22
	xcall _rxLoggingData
	.dbline 265
; 
;    		 if (getCurrentAdd())
	xcall _getCurrentAdd
	mov R14,R16
	tst R16
	breq L51
X13:
	.dbline 266
;    		 {  
	.dbline 268
; 	  	    //readNlcLoggingValues();
;       	    sendLoggingResponse();
	xcall _sendLoggingResponse
	.dbline 269
;    		 }
	.dbline 275
; /*		 ogpSendMessage(0x00, //dest 
;                         msg | 0x80, //msg type
;                         len,  //len      
;                         data  //data
; 					    ); // */		 
; 	  }
	xjmp L51
L50:
	.dbline 277
; 	  else
; 	  {
	.dbline 281
; //Ali-Add End	  
;       
; 	  // return error if not found
;       if (param == NULL)
	tst R10
	brne L54
	tst R11
	brne L54
X14:
	.dbline 282
;       {
	.dbline 283
;          ogpSendReply(source, msg, 3, data, OGP_PARAM_NOTFOUND);
	ldi R24,17
	std y+4,R24
	std y+3,R23
	std y+2,R22
	ldi R24,3
	ldi R25,0
	std y+1,R25
	std y+0,R24
	mov R18,R20
	mov R16,R12
	xcall _ogpSendReply
	.dbline 284
;       }
	xjmp L55
L54:
	.dbline 288
; 
;       // otherwise fill in the struct and return OK
;       else
;       {
	.dbline 289
;          sendParamValue(param, source, msg | OGP_RESPONSE);
	mov R24,R20
	ori R24,128
	std y+0,R24
	mov R18,R12
	movw R16,R10
	xcall _sendParamValue
	.dbline 290
;       }
L55:
	.dbline 291
; 	  } //Ali-Add
L51:
	.dbline 292
;    }
L49:
	.dbline -2
L47:
	.dbline 0 ; func end
	adiw R28,5
	xjmp pop_xgsetF0FC
	.dbsym r param 10 pkS[sParam]
	.dbsym r oid 14 i
	.dbsym r data 22 pc
	.dbsym l len 17 i
	.dbsym r msg 20 c
	.dbsym r dest 10 c
	.dbsym r source 12 c
	.dbend
	.dbfunc e rxSetParam _rxSetParam fV
;           size -> R14
;             rc -> R14
;            oid -> R10,R11
;           data -> R22,R23
;            len -> y+17
;            msg -> R20
;           dest -> R10
;         source -> R12
	.even
_rxSetParam::
	xcall push_xgsetF0FC
	mov R10,R18
	mov R12,R16
	sbiw R28,5
	ldd R20,y+15
	ldd R22,y+19
	ldd R23,y+20
	.dbline -1
	.dbline 300
; }
; 
; /**
;  *  handle the OGP_SET_PARAM message
;  */
; void rxSetParam(uint8 source, uint8 dest, uint8 msg,
;                 uint16 len, unsigned char *data)
; {
	.dbline 301
;    dest &= OGP_ADDRESS_MASK;
	mov R24,R10
	andi R24,63
	mov R10,R24
	.dbline 304
; 
;    // make sure the message is long enough
;    if (len < 4)
	ldd R24,y+17
	ldd R25,y+18
	cpi R24,4
	ldi R30,0
	cpc R25,R30
	brsh L57
X15:
	.dbline 305
;    {
	.dbline 306
;       ogpSendReply(source, msg, 3, data, OGP_INVALID_LENGTH);
	ldi R24,2
	std y+4,R24
	std y+3,R23
	std y+2,R22
	ldi R24,3
	ldi R25,0
	std y+1,R25
	std y+0,R24
	mov R18,R20
	mov R16,R12
	xcall _ogpSendReply
	.dbline 307
;    }
	xjmp L58
L57:
	.dbline 310
; 
;    else
;    {
	.dbline 312
;       // read the object ID and look up the param
;       uint16 oid  = readUint(&data[1]);
	movw R16,R22
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _readUint
	movw R10,R16
	.dbline 313
;       uint8 size  = data[3];
	movw R30,R22
	ldd R14,z+3
	.dbline 314
;       uint8 rc = setParamValueAbs(oid, &data[4], size, PARAMSRC_REMOTE);
	ldi R24,3
	std y+2,R24
	std y+0,R14
	movw R18,R30
	subi R18,252  ; offset = 4
	sbci R19,255
	xcall _setParamValueAbs
	mov R14,R16
	.dbline 317
; 
;       // if there is an error, send back the error code
;       if (rc != OGP_OK)
	tst R16
	breq L59
X16:
	.dbline 318
;       {
	.dbline 319
;          ogpSendReply(source, msg, 3, data, rc);
	std y+4,R14
	std y+3,R23
	std y+2,R22
	ldi R24,3
	ldi R25,0
	std y+1,R25
	std y+0,R24
	mov R18,R20
	mov R16,R12
	xcall _ogpSendReply
	.dbline 320
;       }
	xjmp L60
L59:
	.dbline 324
; 
;       // otherwise send back the value
;       else
;       {
	.dbline 325
;          sendParamValue(getParamByOid(oid), source, msg | OGP_RESPONSE);
	movw R16,R10
	xcall _getParamByOid
	movw R10,R16
	mov R24,R20
	ori R24,128
	std y+0,R24
	mov R18,R12
	xcall _sendParamValue
	.dbline 326
;       }
L60:
	.dbline 327
;    }
L58:
	.dbline -2
L56:
	.dbline 0 ; func end
	adiw R28,5
	xjmp pop_xgsetF0FC
	.dbsym r size 14 c
	.dbsym r rc 14 c
	.dbsym r oid 10 i
	.dbsym r data 22 pc
	.dbsym l len 17 i
	.dbsym r msg 20 c
	.dbsym r dest 10 c
	.dbsym r source 12 c
	.dbend
	.dbfunc e rxSetRelative _rxSetRelative fV
;          delta -> R14,R15
;             rc -> R14
;            oid -> R10,R11
;           data -> R22,R23
;            len -> y+17
;            msg -> R20
;           dest -> R10
;         source -> R12
	.even
_rxSetRelative::
	xcall push_xgsetF0FC
	mov R10,R18
	mov R12,R16
	sbiw R28,5
	ldd R20,y+15
	ldd R22,y+19
	ldd R23,y+20
	.dbline -1
	.dbline 335
; }
; 
; /**
;  *  handle the OGP_SET_RELATIVE message
;  */
; void rxSetRelative(uint8 source, uint8 dest, uint8 msg,
;                    uint16 len, unsigned char *data)
; {
	.dbline 336
;    dest &= OGP_ADDRESS_MASK;
	mov R24,R10
	andi R24,63
	mov R10,R24
	.dbline 339
; 
;    // make sure the message is long enough
;    if (len < 6)
	ldd R24,y+17
	ldd R25,y+18
	cpi R24,6
	ldi R30,0
	cpc R25,R30
	brsh L62
X17:
	.dbline 340
;    {
	.dbline 341
;       ogpSendReply(source, msg, 3, data, OGP_INVALID_LENGTH);
	ldi R24,2
	std y+4,R24
	std y+3,R23
	std y+2,R22
	ldi R24,3
	ldi R25,0
	std y+1,R25
	std y+0,R24
	mov R18,R20
	mov R16,R12
	xcall _ogpSendReply
	.dbline 342
;    }
	xjmp L63
L62:
	.dbline 345
; 
;    else
;    {
	.dbline 347
;       // read the object ID and look up the param
;       uint16 oid  = readUint(&data[1]);
	movw R16,R22
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _readUint
	movw R10,R16
	.dbline 348
;       int16 delta = readUint(&data[4]);
	movw R16,R22
	subi R16,252  ; offset = 4
	sbci R17,255
	xcall _readUint
	movw R14,R16
	.dbline 349
;       uint8 rc = setParamValueRel(oid, delta, PARAMSRC_REMOTE);
	ldi R24,3
	std y+0,R24
	movw R18,R14
	movw R16,R10
	xcall _setParamValueRel
	mov R14,R16
	.dbline 352
; 
;       // if there is an error, send back the error code
;       if (rc != OGP_OK)
	tst R16
	breq L64
X18:
	.dbline 353
;       {
	.dbline 354
;          ogpSendReply(source, msg, 3, data, rc);
	std y+4,R14
	std y+3,R23
	std y+2,R22
	ldi R24,3
	ldi R25,0
	std y+1,R25
	std y+0,R24
	mov R18,R20
	mov R16,R12
	xcall _ogpSendReply
	.dbline 355
;       }
	xjmp L65
L64:
	.dbline 359
; 
;       // otherwise send the value
;       else
;       {
	.dbline 360
;          sendParamValue(getParamByOid(oid), source, msg | OGP_RESPONSE);
	movw R16,R10
	xcall _getParamByOid
	movw R10,R16
	mov R24,R20
	ori R24,128
	std y+0,R24
	mov R18,R12
	xcall _sendParamValue
	.dbline 361
;       }
L65:
	.dbline 362
;    }
L63:
	.dbline -2
L61:
	.dbline 0 ; func end
	adiw R28,5
	xjmp pop_xgsetF0FC
	.dbsym r delta 14 I
	.dbsym r rc 14 c
	.dbsym r oid 10 i
	.dbsym r data 22 pc
	.dbsym l len 17 i
	.dbsym r msg 20 c
	.dbsym r dest 10 c
	.dbsym r source 12 c
	.dbend
	.dbfunc e rxGetArrayElement _rxGetArrayElement fV
;          index -> R12
;            oid -> R10,R11
;          param -> R10,R11
;           data -> R22,R23
;            len -> y+17
;            msg -> R20
;           dest -> R10
;         source -> R14
	.even
_rxGetArrayElement::
	xcall push_xgsetF0FC
	mov R10,R18
	mov R14,R16
	sbiw R28,5
	ldd R20,y+15
	ldd R22,y+19
	ldd R23,y+20
	.dbline -1
	.dbline 371
; }
; 
; /**
;  *  handle the OGP_GET_ARRAY_ELEMENT message
;  *  sends a response containing the value of the requested parameter
;  */
; void rxGetArrayElement(uint8 source, uint8 dest, uint8 msg,
;                        uint16 len, unsigned char *data)
; {
	.dbline 372
;    dest &= OGP_ADDRESS_MASK;
	mov R24,R10
	andi R24,63
	mov R10,R24
	.dbline 375
; 
;    // make sure the message is long enough
;    if (len < 5)
	ldd R24,y+17
	ldd R25,y+18
	cpi R24,5
	ldi R30,0
	cpc R25,R30
	brsh L67
X19:
	.dbline 376
;    {
	.dbline 377
;       ogpSendReply(source, msg, 5, data, OGP_INVALID_LENGTH);
	ldi R24,2
	std y+4,R24
	std y+3,R23
	std y+2,R22
	ldi R24,5
	ldi R25,0
	std y+1,R25
	std y+0,R24
	mov R18,R20
	mov R16,R14
	xcall _ogpSendReply
	.dbline 378
;    }
	xjmp L68
L67:
	.dbline 381
; 
;    else
;    {
	.dbline 383
;       // read the object ID and look up the param
;       uint16 oid   = readUint(&data[1]);
	movw R16,R22
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _readUint
	movw R10,R16
	.dbline 384
;       uint8  index = readUint(&data[3]);
	movw R16,R22
	subi R16,253  ; offset = 3
	sbci R17,255
	xcall _readUint
	mov R12,R16
	.dbline 385
;       Param *param = getParamByOid(oid);
	movw R16,R10
	xcall _getParamByOid
	movw R10,R16
	.dbline 388
; 
;       // return error if not found
;       if (param == NULL)
	cpi R16,0
	cpc R16,R17
	brne L69
X20:
	.dbline 389
;       {
	.dbline 390
;          ogpSendReply(source, msg, 5, data, OGP_PARAM_NOTFOUND);
	ldi R24,17
	std y+4,R24
	std y+3,R23
	std y+2,R22
	ldi R24,5
	ldi R25,0
	std y+1,R25
	std y+0,R24
	mov R18,R20
	mov R16,R14
	xcall _ogpSendReply
	.dbline 391
;       }
	xjmp L70
L69:
	.dbline 395
; 
;       // otherwise fill in the struct and return OK
;       else
;       {
	.dbline 396
;          sendArrayElement(param, index, source, msg | OGP_RESPONSE);
	mov R24,R20
	ori R24,128
	std y+2,R24
	std y+0,R14
	mov R18,R12
	movw R16,R10
	xcall _sendArrayElement
	.dbline 397
;       }
L70:
	.dbline 398
;    }
L68:
	.dbline -2
L66:
	.dbline 0 ; func end
	adiw R28,5
	xjmp pop_xgsetF0FC
	.dbsym r index 12 c
	.dbsym r oid 10 i
	.dbsym r param 10 pkS[sParam]
	.dbsym r data 22 pc
	.dbsym l len 17 i
	.dbsym r msg 20 c
	.dbsym r dest 10 c
	.dbsym r source 14 c
	.dbend
	.dbfunc e rxSetArrayElement _rxSetArrayElement fV
;           size -> R14
;             rc -> R14
;          index -> R12,R13
;            oid -> R10,R11
;           data -> R22,R23
;            len -> R10,R11
;            msg -> R20
;           dest -> R12
;         source -> y+15
	.even
_rxSetArrayElement::
	xcall push_arg4
	xcall push_xgsetF0FC
	mov R12,R18
	sbiw R28,5
	ldd R20,y+19
	ldd R10,y+21
	ldd R11,y+22
	ldd R22,y+23
	ldd R23,y+24
	.dbline -1
	.dbline 407
; }
; 
; /**
;  *  handle the OGP_SET_ARRAY_ELEMENT message
;  *  sets the value of the specified parameter
;  */
; void rxSetArrayElement(uint8 source, uint8 dest, uint8 msg,
;                        uint16 len, unsigned char *data)
; {
	.dbline 408
;    dest &= OGP_ADDRESS_MASK;
	mov R24,R12
	andi R24,63
	mov R12,R24
	.dbline 411
; 
;    // make sure the message is long enough
;    if (len < 6 || len < 6 + (uint8) data[5])
	movw R24,R10
	cpi R24,6
	ldi R30,0
	cpc R25,R30
	brlo L74
X21:
	movw R30,R22
	ldd R24,z+5
	clr R25
	adiw R24,6
	cp R10,R24
	cpc R11,R25
	brsh L72
X22:
L74:
	.dbline 412
;    {
	.dbline 413
;       ogpSendReply(source, msg, 6, data, OGP_INVALID_LENGTH);
	ldi R24,2
	std y+4,R24
	std y+3,R23
	std y+2,R22
	ldi R24,6
	ldi R25,0
	std y+1,R25
	std y+0,R24
	mov R18,R20
	ldd R16,y+15
	xcall _ogpSendReply
	.dbline 414
;    }
	xjmp L73
L72:
	.dbline 417
; 
;    else
;    {
	.dbline 419
;       // read the object ID and look up the param
;       uint16 oid    = readUint(&data[1]);
	movw R16,R22
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _readUint
	movw R10,R16
	.dbline 420
;       uint16 index  = readUint(&data[3]);
	movw R16,R22
	subi R16,253  ; offset = 3
	sbci R17,255
	xcall _readUint
	movw R12,R16
	.dbline 421
;       uint8 size    = data[5];
	movw R30,R22
	ldd R14,z+5
	.dbline 422
;       uint8 rc = setParamElement(oid, index, &data[6], size, PARAMSRC_REMOTE);
	ldi R24,3
	std y+4,R24
	std y+2,R14
	movw R24,R30
	adiw R24,6
	std y+1,R25
	std y+0,R24
	mov R18,R12
	movw R16,R10
	xcall _setParamElement
	mov R14,R16
	.dbline 425
; 
;       // if there is an error, send back the error code
;       if (rc != OGP_OK)
	tst R16
	breq L75
X23:
	.dbline 426
;       {
	.dbline 427
;          ogpSendReply(source, msg, 6, data, rc);
	std y+4,R14
	std y+3,R23
	std y+2,R22
	ldi R24,6
	ldi R25,0
	std y+1,R25
	std y+0,R24
	mov R18,R20
	ldd R16,y+15
	xcall _ogpSendReply
	.dbline 428
;       }
	xjmp L76
L75:
	.dbline 432
; 
;       // otherwise send back the value
;       else
;       {
	.dbline 433
;          sendArrayElement(getParamByOid(oid), index, source, msg | OGP_RESPONSE);
	movw R16,R10
	xcall _getParamByOid
	movw R10,R16
	mov R24,R20
	ori R24,128
	std y+2,R24
	ldd R0,y+15
	std y+0,R0
	mov R18,R12
	xcall _sendArrayElement
	.dbline 434
;       }
L76:
	.dbline 435
;    }
L73:
	.dbline -2
L71:
	.dbline 0 ; func end
	adiw R28,5
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym r size 14 c
	.dbsym r rc 14 c
	.dbsym r index 12 i
	.dbsym r oid 10 i
	.dbsym r data 22 pc
	.dbsym r len 10 i
	.dbsym r msg 20 c
	.dbsym r dest 12 c
	.dbsym l source 15 c
	.dbend
	.dbfunc e reportToCan _reportToCan fV
;         source -> R20
;          param -> R10,R11
	.even
_reportToCan::
	xcall push_xgset300C
	mov R20,R18
	movw R10,R16
	sbiw R28,1
	.dbline -1
	.dbline 442
; }
; 
; /**
;  *  report a parameter change to the control system via OGP
;  */
; void reportToCan(Param* param, uint8 source)
; {
	.dbline 443
;    if (source != PARAMSRC_REMOTE)
	cpi R20,3
	breq L78
X24:
	.dbline 444
;    {
	.dbline 445
;       sendParamValue(param, OGP_ADDR_TRAP, OGP_REPORT_PARAM);
	ldi R24,16
	std y+0,R24
	ldi R18,2
	movw R16,R10
	xcall _sendParamValue
	.dbline 446
;    }
L78:
	.dbline -2
L77:
	.dbline 0 ; func end
	adiw R28,1
	xjmp pop_xgset300C
	.dbsym r source 20 c
	.dbsym r param 10 pkS[sParam]
	.dbend
	.dbfunc e reportToBroadcast _reportToBroadcast fV
;         source -> R20
;          param -> R10,R11
	.even
_reportToBroadcast::
	xcall push_xgset300C
	mov R20,R18
	movw R10,R16
	sbiw R28,1
	.dbline -1
	.dbline 453
; }
; 
; /**
;  *  report a parameter change to the cards via OGP
;  */
; void reportToBroadcast(Param* param, uint8 source)
; {
	.dbline 454
;    if (source != PARAMSRC_REMOTE)
	cpi R20,3
	breq L81
X25:
	.dbline 455
;    {
	.dbline 456
;       sendParamValue(param, OGP_ADDR_BCAST, OGP_REPORT_PARAM);
	ldi R24,16
	std y+0,R24
	ldi R18,63
	movw R16,R10
	xcall _sendParamValue
	.dbline 457
;    }
L81:
	.dbline -2
L80:
	.dbline 0 ; func end
	adiw R28,1
	xjmp pop_xgset300C
	.dbsym r source 20 c
	.dbsym r param 10 pkS[sParam]
	.dbend
	.dbfunc e sendParamChangeTrap _sendParamChangeTrap fV
;         buffer -> y+4
;     changeCode -> R10
;            oid -> R12,R13
	.even
_sendParamChangeTrap::
	xcall push_xgset003C
	mov R10,R18
	movw R12,R16
	sbiw R28,8
	.dbline -1
	.dbline 465
; }
; 
; 
; /**
;  *  send an OGP_PARAM_CHANGED trap indicating that a param has changed
;  */
; void sendParamChangeTrap(ObjectID oid, uint8 changeCode)
; {
	.dbline 469
;    char buffer[4];
; 
;    // just format the message and send it
;    buffer[0] = OGP_PARAM_CHANGED;
	ldi R24,2
	std y+4,R24
	.dbline 470
;    writeUint(oid, &buffer[1]);
	movw R18,R28
	subi R18,251  ; offset = 5
	sbci R19,255
	movw R16,R12
	xcall _writeUint
	.dbline 471
;    buffer[3] = changeCode;
	std y+7,R10
	.dbline 473
; 
;    ogpSendMessage(OGP_ADDR_TRAP, OGP_TRAP, 4, buffer);
	movw R24,R28
	adiw R24,4
	std y+3,R25
	std y+2,R24
	ldi R24,4
	ldi R25,0
	std y+1,R25
	std y+0,R24
	ldi R18,17
	ldi R16,2
	xcall _ogpSendMessage
	.dbline -2
L83:
	.dbline 0 ; func end
	adiw R28,8
	xjmp pop_xgset003C
	.dbsym l buffer 4 A[4:4]c
	.dbsym r changeCode 10 c
	.dbsym r oid 12 i
	.dbend
; }
