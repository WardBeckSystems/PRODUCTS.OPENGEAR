	.module binio.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\binio.c
	.dbfunc e writeUint _writeUint fV
;         stream -> R18,R19
;            val -> R16,R17
	.even
_writeUint::
	.dbline -1
	.dbline 52
; // Filename: binio.c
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
; // $Revision: 1.1 $ $Date: 2009/05/08 16:00:47 $                            
; //                                                                          
; // Description:
; //      Functions to write binary values to a string.
; //      Data are written in big-endian byte order (MSB first).
; 
; 
; #include "common/binio.h"
; 
; /**
;  *  write the value to string, MSB first
;  */
; void writeUint(uint16 val, char* stream)
; {
	.dbline 53
;    stream[0] = (val >> 8) & 0xff;
	movw R24,R16
	mov R24,R25
	clr R25
	andi R25,0
	movw R30,R18
	std z+0,R24
	.dbline 54
;    stream[1] = val & 0xff;
	movw R24,R16
	andi R25,0
	std z+1,R24
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbsym r stream 18 pc
	.dbsym r val 16 i
	.dbend
	.dbfunc e readUint _readUint fi
;         stream -> R16,R17
	.even
_readUint::
	.dbline -1
	.dbline 61
; }
; 
; /**
;  *  read an unsigned int from the byte stream, MSB first
;  */
; uint16 readUint(char* stream)
; {
	.dbline 62
;    return ((stream[0] & 0xff) << 8) |
	movw R30,R16
	ldd R24,z+1
	andi R24,255
	ldd R25,z+0
	andi R25,255
	mov R17,R25
	mov R16,R24
	.dbline -2
L2:
	.dbline 0 ; func end
	ret
	.dbsym r stream 16 pc
	.dbend
	.dbfunc e writeUlong _writeUlong fV
;         stream -> R20,R21
;            val -> y+2
	.even
_writeUlong::
	xcall push_arg4
	st -y,R20
	st -y,R21
	ldd R20,y+6
	ldd R21,y+7
	.dbline -1
	.dbline 71
;           ((stream[1] & 0xff));
;    
; }
; 
; /**
;  *  write the value to string, MSB first
;  */
; void writeUlong(uint32 val, char* stream)
; {
	.dbline 72
;    writeUint(val >> 16, stream);
	movw R18,R20
	ldd R2,y+2
	ldd R3,y+3
	ldd R4,y+4
	ldd R5,y+5
	movw R16,R4
	xcall _writeUint
	.dbline 73
;    writeUint(val, &stream[2]);
	movw R18,R20
	subi R18,254  ; offset = 2
	sbci R19,255
	ldd R16,y+2
	ldd R17,y+3
	xcall _writeUint
	.dbline -2
L3:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	adiw R28,4
	ret
	.dbsym r stream 20 pc
	.dbsym l val 2 l
	.dbend
	.dbfunc e readUlong _readUlong fl
;            val -> y+0
;         stream -> R20,R21
	.even
_readUlong::
	st -y,R20
	st -y,R21
	movw R20,R16
	sbiw R28,4
	.dbline -1
	.dbline 80
; }
; 
; /**
;  *  read an unsigned int from the byte stream, MSB first
;  */
; uint32 readUlong(char* stream)
; {
	.dbline 81
;    unsigned long val = (readUint(&stream[0]) & 0xffff);
	movw R16,R20
	xcall _readUint
	movw R2,R16
	clr R4
	clr R5
	std y+0,R2
	std y+1,R3
	std y+2,R4
	std y+3,R5
	.dbline 82
;    val = (val << 16) | (readUint(&stream[2]) & 0xffff);
	movw R16,R20
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _readUint
	movw R2,R16
	clr R4
	clr R5
	ldd R6,y+0
	ldd R7,y+1
	ldd R8,y+2
	ldd R9,y+3
	movw R8,R6
	clr R6
	clr R7
	or R6,R2
	or R7,R3
	or R8,R4
	or R9,R5
	std y+0,R6
	std y+1,R7
	std y+2,R8
	std y+3,R9
	.dbline 83
;    return val;
	ldd R16,y+0
	ldd R17,y+1
	ldd R18,y+2
	ldd R19,y+3
	.dbline -2
L4:
	.dbline 0 ; func end
	adiw R28,4
	ld R21,y+
	ld R20,y+
	ret
	.dbsym l val 0 l
	.dbsym r stream 20 pc
	.dbend
	.dbfunc e writeFloat _writeFloat fV
;         stream -> y+6
;            val -> y+2
	.even
_writeFloat::
	xcall push_arg4
	sbiw R28,2
	.dbline -1
	.dbline 90
; }
; 
; /**
;  *  write the value to string, LSB first
;  */
; void writeFloat(float val, char* stream)
; {
	.dbline 91
;    writeUlong(* (uint32*) &val, stream);
	ldd R0,y+6
	ldd R1,y+7
	std y+1,R1
	std y+0,R0
	movw R30,R28
	ldd R16,z+2
	ldd R17,z+3
	ldd R18,z+4
	ldd R19,z+5
	xcall _writeUlong
	.dbline -2
L5:
	.dbline 0 ; func end
	adiw R28,6
	ret
	.dbsym l stream 6 pc
	.dbsym l val 2 D
	.dbend
	.dbfunc e readFloat _readFloat fD
;            val -> y+0
;         stream -> R10,R11
	.even
_readFloat::
	st -y,R10
	st -y,R11
	movw R10,R16
	sbiw R28,4
	.dbline -1
	.dbline 98
; }
; 
; /**
;  *  read a float from the byte stream, LSB first
;  */
; float readFloat(char* stream)
; {
	.dbline 99
;    uint32 val = readUlong(stream);
	movw R16,R10
	xcall _readUlong
	std y+0,R16
	std y+1,R17
	std y+2,R18
	std y+3,R19
	.dbline 100
;    return * (float *) &val;
	movw R30,R28
	ldd R16,z+0
	ldd R17,z+1
	ldd R18,z+2
	ldd R19,z+3
	.dbline -2
L6:
	.dbline 0 ; func end
	adiw R28,4
	ld R11,y+
	ld R10,y+
	ret
	.dbsym l val 0 l
	.dbsym r stream 10 pc
	.dbend
; }
