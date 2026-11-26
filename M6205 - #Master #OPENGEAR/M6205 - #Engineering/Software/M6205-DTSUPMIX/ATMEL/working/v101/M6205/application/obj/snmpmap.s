	.module snmpmap.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\framework\snmpmap.c
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\framework\snmpmap.c
_mibOids:
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\framework\snmpmap.c
	.dbstruct 0 4 sNamedOid
	.dbfield 0 oid i
	.dbfield 2 name pkc
	.dbend
	.dbsym s mibOids _mibOids pkS[sNamedOid]
_mibCount:
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\framework\snmpmap.c
	.dbsym s mibCount _mibCount i
_trapOids:
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\framework\snmpmap.c
	.dbsym s trapOids _trapOids pkS[sNamedOid]
_trapCount:
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\framework\snmpmap.c
	.dbsym s trapCount _trapCount i
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\framework\snmpmap.c
	.dbfunc e initSnmpMap _initSnmpMap fV
;     pTrapCount -> y+2
;      pTrapOids -> y+0
;      pMibCount -> R18,R19
;       pMibOids -> R16,R17
	.even
_initSnmpMap::
	.dbline -1
	.dbline 87
; // Filename: snmpmap.c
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
; //      Handles OGP messages relating to SNMP structure.
; 
; 
; #include <stdio.h>
; #include <string.h>
; 
; #include "common/binio.h"
; #include "common/ogp.h"
; #include "common/product.h"
; 
; #include "framework/snmpmap.h"
; 
; // defines the structure of the response messages
; // MIBBASEOID and TRAPBASEOID
; #define MBASE_RC_OFFSET     0
; #define MBASE_LEN_OFFSET    1
; #define MBASE_NAME_OFFSET   2
; 
; // MIB_OBJOID and MIB_TRAPOID
; #define MIB_RC_OFFSET      0
; #define MIB_OID_OFFSET     1
; #define MIB_LEN_OFFSET     3
; #define MIB_NAME_OFFSET    4
; #define MIB_MSG_LEN        64
; 
; // required length for each request type
; #define MBASE_REQ_LEN      1  // get the base MIB object
; #define MIB_REQ_LEN        3  // get MIB for parameter
; 
; // array of params with their SNMP OIDs
; static NamedOid *mibOids = NULL;
; static uint16    mibCount = 0;
; 
; // array of params with their TRAP OIDs
; static NamedOid *trapOids = NULL;
; static uint16    trapCount = 0;
; 
; /**
;  *  initialize the SNMP data structures
;  *  so they are available for remote access
;  */
; void initSnmpMap(NamedOid*   pMibOids,
;                  uint16      pMibCount,
;                  NamedOid*   pTrapOids,
;                  uint16      pTrapCount)
; {
	.dbline 88
;    mibOids   = pMibOids;
	sts _mibOids+1,R17
	sts _mibOids,R16
	.dbline 89
;    mibCount  = pMibCount;
	sts _mibCount+1,R19
	sts _mibCount,R18
	.dbline 90
;    trapOids  = pTrapOids;
	ldd R0,y+0
	ldd R1,y+1
	sts _trapOids+1,R1
	sts _trapOids,R0
	.dbline 91
;    trapCount = pTrapCount;
	ldd R0,y+2
	ldd R1,y+3
	sts _trapCount+1,R1
	sts _trapCount,R0
	.dbline 93
; 
;    if (mibOids == NULL)
	cpi R16,0
	cpc R16,R17
	brne L2
X0:
	.dbline 94
;       mibCount = 0;
	clr R2
	clr R3
	sts _mibCount+1,R3
	sts _mibCount,R2
L2:
	.dbline 96
; 
;    if (trapOids == NULL)
	lds R2,_trapOids
	lds R3,_trapOids+1
	tst R2
	brne L4
	tst R3
	brne L4
X1:
	.dbline 97
;       trapCount = 0;
	clr R2
	clr R3
	sts _trapCount+1,R3
	sts _trapCount,R2
L4:
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbsym l pTrapCount 2 i
	.dbsym l pTrapOids 0 pkS[sNamedOid]
	.dbsym r pMibCount 18 i
	.dbsym r pMibOids 16 pkS[sNamedOid]
	.dbend
	.dbfunc s useUnused _useUnused fV
;           data -> R2,R3
;            len -> R1
;           dest -> R0
	.even
_useUnused:
	.dbline -1
	.dbline 104
; }
; 
; /**
;  *  hide the compiler warnings
;  */
; static void useUnused(uint8 dest, uint8 len, uint8* data)
; {
	.dbline -2
L6:
	.dbline 0 ; func end
	ret
	.dbsym l data 4 pc
	.dbsym l len 2 c
	.dbsym l dest 0 c
	.dbend
	.dbfunc e rxGetMibBaseOid _rxGetMibBaseOid fV
;         oidstr -> R14,R15
;           dlen -> R14
;         buffer -> y+5
;           data -> y+79
;            len -> y+77
;            msg -> y+75
;           dest -> R10
;         source -> R12
	.even
_rxGetMibBaseOid::
	xcall push_xgset00FC
	mov R10,R18
	mov R12,R16
	sbiw R28,63
	sbiw R28,6  ; offset = 69
	.dbline -1
	.dbline 113
; }
; 
; /**
;  *  handle the OGP_GET_SNMP_MIBBASE message
;  *  sends a response containing the base OID for the MIB
;  */
; void rxGetMibBaseOid(uint8 source, uint8 dest, uint8 msg, uint16 len,
;                      unsigned char *data)
; {
	.dbline 115
;    char  buffer[MIB_MSG_LEN];
;    char* oidstr = getMibBaseOid(&buffer[MBASE_NAME_OFFSET]);
	movw R16,R28
	subi R16,249  ; offset = 7
	sbci R17,255
	xcall _getMibBaseOid
	.dbline 116
;    uint8 dlen   = strlen(oidstr) + 1;
	xcall _strlen
	movw R24,R16
	adiw R24,1
	mov R14,R24
	.dbline 118
; 
;    buffer[MBASE_LEN_OFFSET] = dlen;
	std y+6,R14
	.dbline 119
;    ogpSendReply(source, msg, MBASE_NAME_OFFSET + dlen, buffer, OGP_OK);
	clr R2
	std y+4,R2
	movw R24,R28
	adiw R24,5
	std y+3,R25
	std y+2,R24
	mov R24,R14
	clr R25
	adiw R24,2
	std y+1,R25
	std y+0,R24
	movw R30,R28
	subi R30,181  ; addi 75
	sbci R31,255
	ldd R18,z+0
	mov R16,R12
	xcall _ogpSendReply
	.dbline 120
;    useUnused(dest, len, data);
	movw R30,R28
	subi R30,177  ; addi 79
	sbci R31,255
	ldd R0,z+0
	ldd R1,z+1
	std y+1,R1
	std y+0,R0
	movw R30,R28
	subi R30,179  ; addi 77
	sbci R31,255
	ldd R18,z+0
	mov R16,R10
	xcall _useUnused
	.dbline -2
L7:
	.dbline 0 ; func end
	adiw R28,63
	adiw R28,6  ; offset = 69
	xjmp pop_xgset00FC
	.dbsym r oidstr 14 pc
	.dbsym r dlen 14 c
	.dbsym l buffer 5 A[64:64]c
	.dbsym l data 79 pc
	.dbsym l len 77 i
	.dbsym l msg 75 c
	.dbsym r dest 10 c
	.dbsym r source 12 c
	.dbend
	.dbfunc s findNamedOid _findNamedOid fi
;             ix -> R20,R21
;          count -> y+2
;           oids -> R18,R19
;            oid -> R16,R17
	.even
_findNamedOid:
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 128
; }
; 
; /**
;  *  find the index of the given oid in an array of NamedOids
;  *  returns the index or count if not found
;  */
; static uint16 findNamedOid(ObjectID oid, NamedOid *oids, uint16 count)
; {
	.dbline 130
;    uint16 ix;
;    for (ix = 0; ix < count; ix++)
	clr R20
	clr R21
	xjmp L14
L11:
	.dbline 131
;    {
	.dbline 132
;       if (oid == oids[ix].oid)
	movw R30,R20
	lsl R30
	rol R31
	lsl R30
	rol R31
	add R30,R18
	adc R31,R19
	elpm R2,Z+
	elpm R3,Z
	cp R16,R2
	cpc R17,R3
	brne L15
X2:
	.dbline 133
;          break;
	xjmp L13
L15:
	.dbline 134
;    }
L12:
	.dbline 130
	subi R20,255  ; offset = 1
	sbci R21,255
L14:
	.dbline 130
	ldd R0,y+2
	ldd R1,y+3
	cp R20,R0
	cpc R21,R1
	brlo L11
X3:
L13:
	.dbline 135
;    return ix;
	movw R16,R20
	.dbline -2
L10:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r ix 20 i
	.dbsym l count 2 i
	.dbsym r oids 18 pkS[sNamedOid]
	.dbsym r oid 16 i
	.dbend
	.dbfunc s rxGetSnmpOid _rxGetSnmpOid fV
;         buffer -> y+5
;           dlen -> R22,R23
;           name -> R12,R13
;          index -> R22,R23
;            oid -> R14,R15
;      numParams -> R20,R21
;         params -> R12,R13
;           data -> R10,R11
;            len -> y+83
;            msg -> y+81
;         source -> y+79
	.even
_rxGetSnmpOid:
	xcall push_arg4
	xcall push_xgsetF0FC
	sbiw R28,63
	sbiw R28,6  ; offset = 69
	movw R30,R28
	subi R30,171  ; addi 85
	sbci R31,255
	ldd R10,z+0
	ldd R11,z+1
	movw R30,R28
	subi R30,169  ; addi 87
	sbci R31,255
	ldd R12,z+0
	ldd R13,z+1
	movw R30,R28
	subi R30,167  ; addi 89
	sbci R31,255
	ldd R20,z+0
	ldd R21,z+1
	.dbline -1
	.dbline 144
; }
; 
; /**
;  *  handle the OGP_GET_SNMP_OID and OGP_GET_TRAP_OID messages
;  *  sends a response containing the SNMP OID for a parameter
;  */
; static void rxGetSnmpOid(uint8 source, uint8 msg, uint16 len, uint8 *data,
;                          NamedOid *params, uint16 numParams)
; {
	.dbline 146
;    // make sure request is long enough
;    if (len < MIB_REQ_LEN)
	movw R30,R28
	subi R30,173  ; addi 83
	sbci R31,255
	ldd R24,z+0
	ldd R25,z+1
	cpi R24,3
	ldi R30,0
	cpc R25,R30
	brsh L18
X4:
	.dbline 147
;    {
	.dbline 148
;       ogpSendErrorMessage(source, msg | OGP_RESPONSE, OGP_INVALID_LENGTH);
	ldi R24,2
	std y+0,R24
	movw R30,R28
	subi R30,175  ; addi 81
	sbci R31,255
	ldd R18,z+0
	ori R18,128
	movw R30,R28
	subi R30,177  ; addi 79
	sbci R31,255
	ldd R16,z+0
	xcall _ogpSendErrorMessage
	.dbline 149
;    }
	xjmp L19
L18:
	.dbline 151
;    else
;    {
	.dbline 152
;       uint16 oid = readUint(&data[MIB_OID_OFFSET]);
	movw R16,R10
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _readUint
	movw R14,R16
	.dbline 153
;       uint16 index = findNamedOid(oid, params, numParams);
	std y+1,R21
	std y+0,R20
	movw R18,R12
	xcall _findNamedOid
	movw R22,R16
	.dbline 156
; 
;       // return error message if not found
;       if (index >= numParams)
	cp R16,R20
	cpc R17,R21
	brlo L20
X5:
	.dbline 157
;       {
	.dbline 158
;          ogpSendReply(source, msg, 3, data, OGP_PARAM_NOTFOUND);
	ldi R24,17
	std y+4,R24
	std y+3,R11
	std y+2,R10
	ldi R24,3
	ldi R25,0
	std y+1,R25
	std y+0,R24
	movw R30,R28
	subi R30,175  ; addi 81
	sbci R31,255
	ldd R18,z+0
	movw R30,R28
	subi R30,177  ; addi 79
	sbci R31,255
	ldd R16,z+0
	xcall _ogpSendReply
	.dbline 159
;       }
	xjmp L21
L20:
	.dbline 163
; 
;       // otherwise fill in the struct and return OK
;       else
;       {
	.dbline 165
;          char buffer[MIB_MSG_LEN];
;          const char* name = params[index].name;
	movw R30,R22
	lsl R30
	rol R31
	lsl R30
	rol R31
	add R30,R12
	adc R31,R13
	adiw R30,2
	elpm R12,Z+
	elpm R13,Z
	.dbline 166
;          int dlen = cstrlen(name) + 1;
	movw R16,R12
	xcall _cstrlen
	movw R22,R16
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 168
; 
;          writeUint(oid, &buffer[MIB_OID_OFFSET]);
	movw R18,R28
	subi R18,250  ; offset = 6
	sbci R19,255
	movw R16,R14
	xcall _writeUint
	.dbline 169
;          buffer[MIB_LEN_OFFSET] = dlen;
	std y+8,R22
	.dbline 170
;          cstrcpy(&buffer[MIB_NAME_OFFSET], name);
	movw R18,R12
	movw R16,R28
	subi R16,247  ; offset = 9
	sbci R17,255
	xcall _cstrcpy
	.dbline 171
;          ogpSendReply(source, msg, MIB_NAME_OFFSET + dlen, buffer, OGP_OK);
	clr R2
	std y+4,R2
	movw R24,R28
	adiw R24,5
	std y+3,R25
	std y+2,R24
	movw R24,R22
	adiw R24,4
	std y+1,R25
	std y+0,R24
	movw R30,R28
	subi R30,175  ; addi 81
	sbci R31,255
	ldd R18,z+0
	movw R30,R28
	subi R30,177  ; addi 79
	sbci R31,255
	ldd R16,z+0
	xcall _ogpSendReply
	.dbline 172
;       }
L21:
	.dbline 173
;    }
L19:
	.dbline -2
L17:
	.dbline 0 ; func end
	adiw R28,63
	adiw R28,6  ; offset = 69
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym l buffer 5 A[64:64]c
	.dbsym r dlen 22 I
	.dbsym r name 12 pkc
	.dbsym r index 22 i
	.dbsym r oid 14 i
	.dbsym r numParams 20 i
	.dbsym r params 12 pkS[sNamedOid]
	.dbsym r data 10 pc
	.dbsym l len 83 i
	.dbsym l msg 81 c
	.dbsym l source 79 c
	.dbend
	.dbfunc e rxGetMibObject _rxGetMibObject fV
;           data -> y+14
;            len -> y+12
;            msg -> y+10
;           dest -> R20
;         source -> R10
	.even
_rxGetMibObject::
	st -y,R10
	st -y,R20
	mov R20,R18
	mov R10,R16
	sbiw R28,8
	.dbline -1
	.dbline 183
; }
; 
; /**
;  *  handle the OGP_GET_SNMP_OID message
;  *  sends a response containing the SNMP OID for a param,
;  *  relative to the base MIB OID.
;  */
; void rxGetMibObject(uint8 source, uint8 dest, uint8 msg, uint16 len,
;                     unsigned char *data)
; {
	.dbline 184
;    rxGetSnmpOid(source, msg, len, data, mibOids, mibCount);
	lds R2,_mibCount
	lds R3,_mibCount+1
	std y+7,R3
	std y+6,R2
	lds R2,_mibOids
	lds R3,_mibOids+1
	std y+5,R3
	std y+4,R2
	ldd R0,y+14
	ldd R1,y+15
	std y+3,R1
	std y+2,R0
	ldd R0,y+12
	ldd R1,y+13
	std y+1,R1
	std y+0,R0
	ldd R18,y+10
	mov R16,R10
	xcall _rxGetSnmpOid
	.dbline 185
;    dest &= OGP_ADDRESS_MASK; // hide compiler warning
	andi R20,63
	.dbline -2
L25:
	.dbline 0 ; func end
	adiw R28,8
	ld R20,y+
	ld R10,y+
	ret
	.dbsym l data 14 pc
	.dbsym l len 12 i
	.dbsym l msg 10 c
	.dbsym r dest 20 c
	.dbsym r source 10 c
	.dbend
	.dbfunc e rxGetTrapObject _rxGetTrapObject fV
;           data -> y+14
;            len -> y+12
;            msg -> y+10
;           dest -> R20
;         source -> R10
	.even
_rxGetTrapObject::
	st -y,R10
	st -y,R20
	mov R20,R18
	mov R10,R16
	sbiw R28,8
	.dbline -1
	.dbline 195
; }
; 
; /**
;  *  handle the OGP_GET_TRAP_OID message
;  *  sends a response containing the trap OID for a param,
;  *  relative to the base MIB OID.
;  */
; void rxGetTrapObject(uint8 source, uint8 dest, uint8 msg, uint16 len,
;                      unsigned char *data)
; {
	.dbline 196
;    rxGetSnmpOid(source, msg, len, data, trapOids, trapCount);
	lds R2,_trapCount
	lds R3,_trapCount+1
	std y+7,R3
	std y+6,R2
	lds R2,_trapOids
	lds R3,_trapOids+1
	std y+5,R3
	std y+4,R2
	ldd R0,y+14
	ldd R1,y+15
	std y+3,R1
	std y+2,R0
	ldd R0,y+12
	ldd R1,y+13
	std y+1,R1
	std y+0,R0
	ldd R18,y+10
	mov R16,R10
	xcall _rxGetSnmpOid
	.dbline 197
;    dest &= OGP_ADDRESS_MASK; // hide compiler warning
	andi R20,63
	.dbline -2
L26:
	.dbline 0 ; func end
	adiw R28,8
	ld R20,y+
	ld R10,y+
	ret
	.dbsym l data 14 pc
	.dbsym l len 12 i
	.dbsym l msg 10 c
	.dbsym r dest 20 c
	.dbsym r source 10 c
	.dbend
; }
