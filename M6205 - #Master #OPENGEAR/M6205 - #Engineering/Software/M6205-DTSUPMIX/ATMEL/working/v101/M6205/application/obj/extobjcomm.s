	.module extobjcomm.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\framework\extobjcomm.c
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\framework\extobjcomm.c
_objects:
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\framework\extobjcomm.c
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
	.dbsym s objects _objects pkpkS[sExternalObj]
_numObjects:
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\framework\extobjcomm.c
	.dbsym s numObjects _numObjects i
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\framework\extobjcomm.c
	.dbfunc e initExtObjTable _initExtObjTable fV
;       objCount -> R18,R19
;       objArray -> R16,R17
	.even
_initExtObjTable::
	.dbline -1
	.dbline 75
; // Filename: extobjcomm.c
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
; //      Handles OGP messages relating to extended objects.
; 
; 
; //#include <stdio.h>
; //#include <string.h>
; 
; #include "framework/extobjcomm.h"
; #include "common/binio.h"
; #include "common/ogp.h"
; 
; // defines the structure of the extended object messages
; #define XO_RC_OFFSET     0
; #define XO_OID_OFFSET    1
; #define XO_FRAG_OFFSET   3
; #define XO_NEXT_OFFSET   5
; #define XO_DLEN_OFFSET   7
; #define XO_DATA_OFFSET   8
; 
; #define XO_REQ_LENGTH    5
; #define XO_RESP_LENGTH   OGP_MTU
; #define XO_DATA_LENGTH   (XO_RESP_LENGTH - XO_DATA_OFFSET)
; 
; // pointer to the table of external objects
; static ExternalObj * const *objects = NULL;
; 
; // number of objects in the table
; static uint16      numObjects = 0;
; 
; /**
;  *  install the array of external objects
;  *  so they are available for remote access
;  */
; void initExtObjTable(ExternalObj * const *objArray, uint16 objCount)
; {
	.dbline 76
;    objects    = objArray;
	sts _objects+1,R17
	sts _objects,R16
	.dbline 77
;    numObjects = objCount;
	sts _numObjects+1,R19
	sts _numObjects,R18
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbsym r objCount 18 i
	.dbsym r objArray 16 pkpkS[sExternalObj]
	.dbend
	.dbfunc s getObjectByOid _getObjectByOid fpkS[sExternalObj]
;             ix -> R20,R21
;            oid -> R16,R17
	.even
_getObjectByOid:
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 84
; }
; 
; /**
;  *  return a pointer to the object with the specified oid
;  */
; static ExternalObj* getObjectByOid(uint16 oid)
; {
	.dbline 86
;    int ix;
;    for (ix = 0; ix < numObjects; ix++)
	clr R20
	clr R21
	xjmp L6
L3:
	.dbline 87
;    {
	.dbline 88
;       if (objects[ix]->oid == oid)
	lds R2,_objects
	lds R3,_objects+1
	movw R30,R20
	lsl R30
	rol R31
	add R30,R2
	adc R31,R3
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	elpm R2,Z+
	elpm R3,Z
	cp R2,R16
	cpc R3,R17
	brne L7
X0:
	.dbline 89
;          return objects[ix];
	lds R2,_objects
	lds R3,_objects+1
	movw R30,R20
	lsl R30
	rol R31
	add R30,R2
	adc R31,R3
	elpm R16,Z+
	elpm R17,Z
	xjmp L2
L7:
	.dbline 90
;    }
L4:
	.dbline 86
	subi R20,255  ; offset = 1
	sbci R21,255
L6:
	.dbline 86
	lds R2,_numObjects
	lds R3,_numObjects+1
	cp R20,R2
	cpc R21,R3
	brlo L3
X1:
	.dbline 91
;    return NULL;
	clr R16
	clr R17
	.dbline -2
L2:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r ix 20 I
	.dbsym r oid 16 i
	.dbend
	.dbfunc s sendExternalObj _sendExternalObj fV
;           dlen -> R10
;         buffer -> y+4
;            msg -> y+270
;           dest -> y+268
;           frag -> y+266
;            obj -> R10,R11
	.even
_sendExternalObj:
	st -y,r19
	st -y,r18
	st -y,R10
	st -y,R11
	movw R10,R16
	sbiw R28,63
	sbiw R28,63
	sbiw R28,63
	sbiw R28,63
	sbiw R28,12  ; offset = 264
	.dbline -1
	.dbline 115
; }
; 
; /**
;  *  handle the OGP_GET_NUM_EXTOBJ message
;  *  sends a response containing the number of objects
;  *  NOT IMPLEMENTED
;  */
; void rxGetNumExtObj(uint8 source, uint8 dest, uint8 msg,
;                     uint16 len, unsigned char *data);
; 
; /**
;  *  handle the OGP_GET_EXT_OIDS message
;  *  sends a response containing object IDs for the requested objects
;  *  NOT IMPLEMENTED
;  */
; void rxGetExtObjOids(uint8 source, uint8 dest, uint8 msg,
;                      uint16 len, unsigned char *data);
; 
; /**
;  *  send an external object response to the control system
;  */
; static void sendExternalObj(ExternalObj *obj, uint16 frag, 
;                             uint8 dest, uint8 msg)
; {
	.dbline 120
;    char buffer[OGP_MTU];
;    uint8 dlen;
; 
;    // fill in the message
;    buffer[XO_RC_OFFSET] = OGP_OK;                    // return code
	clr R2
	std y+4,R2
	.dbline 121
;    writeUint(obj->oid, &buffer[XO_OID_OFFSET]);      // object ID
	movw R18,R28
	subi R18,251  ; offset = 5
	sbci R19,255
	movw R30,R10
	elpm R16,Z+
	elpm R17,Z
	xcall _writeUint
	.dbline 122
;    writeUint(frag,     &buffer[XO_FRAG_OFFSET]);     // fragment number
	movw R18,R28
	subi R18,249  ; offset = 7
	sbci R19,255
	movw R30,R28
	subi R30,246  ; addi 266
	sbci R31,254
	ldd R16,z+0
	ldd R17,z+1
	xcall _writeUint
	.dbline 125
;    
;    // get the object itself to fill in the data field and return length
;    dlen = writeExternalObj(obj, &frag, &buffer[XO_DATA_OFFSET], XO_DATA_LENGTH);
	ldi R24,252
	ldi R25,0
	std y+3,R25
	std y+2,R24
	movw R24,R28
	adiw R24,12
	std y+1,R25
	std y+0,R24
	movw R18,R28
	subi R18,246  ; offset = 266
	sbci R19,254
	movw R16,R10
	xcall _writeExternalObj
	mov R10,R16
	.dbline 127
;    
;    writeUint(frag,     &buffer[XO_NEXT_OFFSET]);     // next fragment
	movw R18,R28
	subi R18,247  ; offset = 9
	sbci R19,255
	movw R30,R28
	subi R30,246  ; addi 266
	sbci R31,254
	ldd R16,z+0
	ldd R17,z+1
	xcall _writeUint
	.dbline 128
;    buffer[XO_DLEN_OFFSET] = dlen;                    // fragment length
	std y+11,R10
	.dbline 131
;    
;    // and fire off the message
;    ogpSendMessage(dest, msg, XO_DATA_OFFSET + dlen, buffer);
	movw R24,R28
	adiw R24,4
	std y+3,R25
	std y+2,R24
	mov R24,R10
	clr R25
	adiw R24,8
	std y+1,R25
	std y+0,R24
	movw R30,R28
	subi R30,242  ; addi 270
	sbci R31,254
	ldd R18,z+0
	movw R30,R28
	subi R30,244  ; addi 268
	sbci R31,254
	ldd R16,z+0
	xcall _ogpSendMessage
	.dbline -2
L9:
	.dbline 0 ; func end
	adiw R28,63
	adiw R28,63
	adiw R28,63
	adiw R28,63
	adiw R28,12  ; offset = 264
	ld R11,y+
	ld R10,y+
	adiw R28,2
	ret
	.dbsym r dlen 10 c
	.dbsym l buffer 4 A[260:260]c
	.dbsym l msg 270 c
	.dbsym l dest 268 c
	.dbsym l frag 266 i
	.dbsym r obj 10 pkS[sExternalObj]
	.dbend
	.dbfunc e rxGetExternalObj _rxGetExternalObj fV
;           frag -> R12,R13
;            oid -> R10,R11
;            obj -> R10,R11
;           data -> R22,R23
;            len -> y+17
;            msg -> R20
;           dest -> R10
;         source -> R14
	.even
_rxGetExternalObj::
	xcall push_xgsetF0FC
	mov R10,R18
	mov R14,R16
	sbiw R28,5
	ldd R20,y+15
	ldd R22,y+19
	ldd R23,y+20
	.dbline -1
	.dbline 140
; }
; 
; /**
;  *  handle the OGP_GET_EXTERNAL_OBJ message
;  *  sends a response containing part or all of the external object
;  */
; void rxGetExternalObj(uint8 source, uint8 dest, uint8 msg,
;                       uint16 len, unsigned char *data)
; {
	.dbline 141
;    dest &= OGP_ADDRESS_MASK;
	mov R24,R10
	andi R24,63
	mov R10,R24
	.dbline 144
; 
;    // make sure the message is long enough
;    if (len < XO_REQ_LENGTH)
	ldd R24,y+17
	ldd R25,y+18
	cpi R24,5
	ldi R30,0
	cpc R25,R30
	brsh L16
X2:
	.dbline 145
;    {
	.dbline 146
;       ogpSendReply(source, msg, XO_REQ_LENGTH, data, OGP_INVALID_LENGTH);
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
	.dbline 147
;    }
	xjmp L17
L16:
	.dbline 150
; 
;    else
;    {
	.dbline 152
;       // read the object ID and look up the param
;       uint16 oid  = readUint(&data[XO_OID_OFFSET]);
	movw R16,R22
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _readUint
	movw R10,R16
	.dbline 153
;       uint16 frag = readUint(&data[XO_FRAG_OFFSET]);
	movw R16,R22
	subi R16,253  ; offset = 3
	sbci R17,255
	xcall _readUint
	movw R12,R16
	.dbline 154
;       ExternalObj *obj = getObjectByOid(oid);
	movw R16,R10
	xcall _getObjectByOid
	movw R10,R16
	.dbline 157
; 
;       // return error if not found
;       if (obj == NULL)
	cpi R16,0
	cpc R16,R17
	brne L18
X3:
	.dbline 158
;       {
	.dbline 159
;          ogpSendReply(source, msg, XO_REQ_LENGTH, data, OGP_PARAM_NOTFOUND);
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
	.dbline 160
;       }
	xjmp L19
L18:
	.dbline 164
; 
;       // otherwise fill in the struct and return OK
;       else
;       {
	.dbline 165
;          sendExternalObj(obj, frag, source, msg | OGP_RESPONSE);
	mov R24,R20
	ori R24,128
	std y+2,R24
	std y+0,R14
	movw R18,R12
	movw R16,R10
	xcall _sendExternalObj
	.dbline 166
;       }
L19:
	.dbline 167
;    }
L17:
	.dbline -2
L15:
	.dbline 0 ; func end
	adiw R28,5
	xjmp pop_xgsetF0FC
	.dbsym r frag 12 i
	.dbsym r oid 10 i
	.dbsym r obj 10 pkS[sExternalObj]
	.dbsym r data 22 pc
	.dbsym l len 17 i
	.dbsym r msg 20 c
	.dbsym r dest 10 c
	.dbsym r source 14 c
	.dbend
; }
; 
