	.module prodkey.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSMULTIMERGE\ATMEL\Bootloader\V601\common\prodkey.c
	.dbfunc e keyCharOf _keyCharOf fc
;          digit -> R16
	.even
_keyCharOf::
	.dbline -1
	.dbline 55
; // Filename: prodkey.c
; // Project: OGP-SDK-AVR openGear AVR Software Development Kit for the Bootloader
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
; // $Revision: 1.1 $ $Date: 2009/05/08 16:00:41 $                            
; //                                                                          
; // Description:
; //      Functions related to installable product keys.
; //      Includes key verification algorithm.
; 
; 
; #include <string.h>
; #include "common/types.h"
; #include "common/crc16.h"
; #include "common/prodkey.h"
; 
; /**
;  *  Map a hex digit to ASCII key character (skip 0, 1, O, I) 
;  */
; char keyCharOf(uint8 digit)
; {
	.dbline 56
;    digit = digit & 0x0f;
	andi R16,15
	.dbline 58
; 
;    if ((digit & 0x01) == 0) // even
	sbrc R16,0
	rjmp L2
X0:
	.dbline 59
;       return 'B' + digit;
	subi R16,190    ; addi 66
	xjmp L1
L2:
	.dbline 61
;    else                     // odd
;       return '2' + digit / 2;
	lsr R16
	subi R16,206    ; addi 50
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbsym r digit 16 c
	.dbend
	.dbfunc e encodeKeyPart _encodeKeyPart fV
;             ix -> R20,R21
;        instkey -> R10,R11
;        keypart -> R12,R13
	.even
_encodeKeyPart::
	xcall push_xgset303C
	movw R10,R18
	movw R12,R16
	.dbline -1
	.dbline 68
; }
; 
; /**
;  *  Encode an integer key part into a string 
;  */
; void encodeKeyPart(uint16 keypart, char* instkey)
; {
	.dbline 70
;    int ix;
;    for (ix = 0; ix < 4; ix++)
	clr R20
	clr R21
L5:
	.dbline 71
;    {
	.dbline 72
;       instkey[ix] = keyCharOf(keypart);
	mov R16,R12
	xcall _keyCharOf
	movw R30,R20
	add R30,R10
	adc R31,R11
	std z+0,R16
	.dbline 73
;       keypart >>= 4;
	lsr R13
	ror R12
	lsr R13
	ror R12
	lsr R13
	ror R12
	lsr R13
	ror R12
	.dbline 74
;    }
L6:
	.dbline 70
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 70
	cpi R20,4
	ldi R30,0
	cpc R21,R30
	brlt L5
X1:
	.dbline 75
;    instkey[ix] = 0;
	movw R30,R20
	add R30,R10
	adc R31,R11
	clr R2
	std z+0,R2
	.dbline -2
L4:
	.dbline 0 ; func end
	xjmp pop_xgset303C
	.dbsym r ix 20 I
	.dbsym r instkey 10 pc
	.dbsym r keypart 12 i
	.dbend
	.dbfunc e getStringCrc _getStringCrc fI
;            crc -> R12,R13
;        message -> R10,R11
	.even
_getStringCrc::
	xcall push_xgset003C
	movw R12,R18
	movw R10,R16
	sbiw R28,2
	.dbline -1
	.dbline 82
; }
; 
; /**
;  *  Compute the CRC for a null-terminated ascii string 
;  */
; int getStringCrc(char* message, int crc)
; {
	.dbline 83
;    return getMessageCrc(message, strlen(message), crc);
	movw R16,R10
	xcall _strlen
	std y+1,R13
	std y+0,R12
	movw R18,R16
	movw R16,R10
	xcall _getMessageCrc
	.dbline -2
L9:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgset003C
	.dbsym r crc 12 I
	.dbsym r message 10 pc
	.dbend
	.dbfunc e computeKey _computeKey fV
;        partOne -> R12,R13
;    prodinfoCrc -> R12,R13
;     productCrc -> R22,R23
;      sernumCrc -> R10,R11
;        partTwo -> R10,R11
;        instkey -> R20,R21
;       prodinfo -> R14,R15
;        product -> y+10
;         sernum -> R10,R11
	.even
_computeKey::
	st -y,r19
	st -y,r18
	xcall push_xgsetF0FC
	movw R10,R16
	ldd R14,y+12
	ldd R15,y+13
	ldd R20,y+14
	ldd R21,y+15
	.dbline -1
	.dbline 94
; }
; 
; /**
;  *  Compute the installation key based on three input strings:
;  *     sernum   = serial number
;  *     product  = product code 
;  *     prodinfo = extra product info
;  *     instkey  = installation key - must be at least 9 characters
;  */
; void computeKey(char* sernum, char* product, char* prodinfo, char* instkey)
; {
	.dbline 96
;    // part one is CRC(sernum) ^ CRC(product) ^ CRC(prodkey)
;    uint16 sernumCrc   = getStringCrc(sernum,  0);
	clr R18
	clr R19
	movw R16,R10
	xcall _getStringCrc
	movw R10,R16
	.dbline 97
;    uint16 productCrc  = getStringCrc(product, 0);
	clr R18
	clr R19
	ldd R16,y+10
	ldd R17,y+11
	xcall _getStringCrc
	movw R22,R16
	.dbline 98
;    uint16 prodinfoCrc = getStringCrc(prodinfo, 0);
	clr R18
	clr R19
	movw R16,R14
	xcall _getStringCrc
	.dbline 99
;    uint16 partOne     = sernumCrc ^ productCrc ^ prodinfoCrc;
	movw R2,R10
	eor R2,R22
	eor R3,R23
	eor R2,R16
	eor R3,R17
	movw R12,R2
	.dbline 101
;    // part two is CRC(sernum + product + prodkey)
;    uint16 partTwo    = sernumCrc;
	.dbline 102
;    partTwo = getStringCrc(product, partTwo);
	movw R18,R10
	ldd R16,y+10
	ldd R17,y+11
	xcall _getStringCrc
	movw R22,R16
	movw R10,R22
	.dbline 103
;    partTwo = getStringCrc(prodinfo,  partTwo);
	movw R18,R10
	movw R16,R14
	xcall _getStringCrc
	movw R14,R16
	movw R10,R14
	.dbline 106
; 
;    // encode the key into its ascii form
;    encodeKeyPart(partOne, instkey);
	movw R18,R20
	movw R16,R12
	xcall _encodeKeyPart
	.dbline 107
;    encodeKeyPart(partTwo, &instkey[4]);
	movw R18,R20
	subi R18,252  ; offset = 4
	sbci R19,255
	movw R16,R10
	xcall _encodeKeyPart
	.dbline -2
L10:
	.dbline 0 ; func end
	xcall pop_xgsetF0FC
	adiw R28,2
	ret
	.dbsym r partOne 12 i
	.dbsym r prodinfoCrc 12 i
	.dbsym r productCrc 22 i
	.dbsym r sernumCrc 10 i
	.dbsym r partTwo 10 i
	.dbsym r instkey 20 pc
	.dbsym r prodinfo 14 pc
	.dbsym l product 10 pc
	.dbsym r sernum 10 pc
	.dbend
	.dbfunc e verifyInstallationKey _verifyInstallationKey fc
	.dbstruct 0 192 pkey
	.dbfield 0 hardwareCode A[32:32]c
	.dbfield 32 serialNumber A[32:32]c
	.dbfield 64 productCode A[32:32]c
	.dbfield 96 productInfo A[32:32]c
	.dbfield 128 issueDate A[32:32]c
	.dbfield 160 installKey A[32:32]c
	.dbend
;        testKey -> y+4
;            key -> R20,R21
	.even
_verifyInstallationKey::
	st -y,R20
	st -y,R21
	movw R20,R16
	sbiw R28,13
	.dbline -1
	.dbline 114
; }
; 
; /**
;  *  Verify the installation key sent as a file.
;  */
; boolean verifyInstallationKey(ProductKey *key)
; {
	.dbline 116
;    char testKey[9];
;    computeKey(key->serialNumber, key->productCode, key->productInfo, testKey);
	movw R24,R28
	adiw R24,4
	std y+3,R25
	std y+2,R24
	movw R24,R20
	subi R24,160  ; offset = 96
	sbci R25,255
	std y+1,R25
	std y+0,R24
	movw R18,R20
	subi R18,192  ; offset = 64
	sbci R19,255
	movw R16,R20
	subi R16,224  ; offset = 32
	sbci R17,255
	xcall _computeKey
	.dbline 117
;    return (strcmp(key->installKey, testKey) == 0);
	movw R18,R28
	subi R18,252  ; offset = 4
	sbci R19,255
	movw R16,R20
	subi R16,96  ; offset = 160
	sbci R17,255
	xcall _strcmp
	cpi R16,0
	cpc R16,R17
	brne L12
X2:
	ldi R20,1
	ldi R21,0
	xjmp L13
L12:
	clr R20
	clr R21
L13:
	mov R16,R20
	.dbline -2
L11:
	.dbline 0 ; func end
	adiw R28,13
	ld R21,y+
	ld R20,y+
	ret
	.dbsym l testKey 4 A[9:9]c
	.dbsym r key 20 pS[pkey]
	.dbend
; }
