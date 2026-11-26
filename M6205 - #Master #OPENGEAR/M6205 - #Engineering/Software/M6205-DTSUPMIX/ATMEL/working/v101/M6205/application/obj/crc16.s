	.module crc16.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\crc16.c
	.area lit(rom, con, rel)
_crcTable::
	.word 0
	.word 4489
	.word 8978
	.word 12955
	.word 17956
	.word 22445
	.word 25910
	.word 29887
	.word -29624
	.word -25151
	.word -20646
	.word -16685
	.word -13716
	.word -9243
	.word -5762
	.word -1801
	.word 4225
	.word 264
	.word 13203
	.word 8730
	.word 22181
	.word 18220
	.word 30135
	.word 25662
	.word -25399
	.word -29376
	.word -16421
	.word -20910
	.word -9491
	.word -13468
	.word -1537
	.word -6026
	.word 8450
	.word 12427
	.word 528
	.word 5017
	.word 26406
	.word 30383
	.word 17460
	.word 21949
	.word -21174
	.word -17213
	.word -29096
	.word -24623
	.word -5266
	.word -1305
	.word -14212
	.word -9739
	.word 12675
	.word 8202
	.word 4753
	.word 792
	.word 30631
	.word 26158
	.word 21685
	.word 17724
	.word -16949
	.word -21438
	.word -24871
	.word -28848
	.word -1041
	.word -5530
	.word -9987
	.word -13964
	.word 16900
	.word 21389
	.word 24854
	.word 28831
	.word 1056
	.word 5545
	.word 10034
	.word 14011
	.word -12724
	.word -8251
	.word -4770
	.word -809
	.word -30616
	.word -26143
	.word -21638
	.word -17677
	.word 21125
	.word 17164
	.word 29079
	.word 24606
	.word 5281
	.word 1320
	.word 14259
	.word 9786
	.word -8499
	.word -12476
	.word -545
	.word -5034
	.word -26391
	.word -30368
	.word -17413
	.word -21902
	.word 25350
	.word 29327
	.word 16404
	.word 20893
	.word 9506
	.word 13483
	.word 1584
	.word 6073
	.word -4274
	.word -313
	.word -13220
	.word -8747
	.word -22166
	.word -18205
	.word -30088
	.word -25615
	.word 29575
	.word 25102
	.word 20629
	.word 16668
	.word 13731
	.word 9258
	.word 5809
	.word 1848
	.word -49
	.word -4538
	.word -8995
	.word -12972
	.word -17941
	.word -22430
	.word -25863
	.word -29840
	.word -31736
	.word -27263
	.word -22758
	.word -18797
	.word -15828
	.word -11355
	.word -7874
	.word -3913
	.word 2112
	.word 6601
	.word 11090
	.word 15067
	.word 20068
	.word 24557
	.word 28022
	.word 31999
	.word -27511
	.word -31488
	.word -18533
	.word -23022
	.word -11603
	.word -15580
	.word -3649
	.word -8138
	.word 6337
	.word 2376
	.word 15315
	.word 10842
	.word 24293
	.word 20332
	.word 32247
	.word 27774
	.word -23286
	.word -19325
	.word -31208
	.word -26735
	.word -7378
	.word -3417
	.word -16324
	.word -11851
	.word 10562
	.word 14539
	.word 2640
	.word 7129
	.word 28518
	.word 32495
	.word 19572
	.word 24061
	.word -19061
	.word -23550
	.word -26983
	.word -30960
	.word -3153
	.word -7642
	.word -12099
	.word -16076
	.word 14787
	.word 10314
	.word 6865
	.word 2904
	.word 32743
	.word 28270
	.word 23797
	.word 19836
	.word -14836
	.word -10363
	.word -6882
	.word -2921
	.word -32728
	.word -28255
	.word -23750
	.word -19789
	.word 19012
	.word 23501
	.word 26966
	.word 30943
	.word 3168
	.word 7657
	.word 12146
	.word 16123
	.word -10611
	.word -14588
	.word -2657
	.word -7146
	.word -28503
	.word -32480
	.word -19525
	.word -24014
	.word 23237
	.word 19276
	.word 31191
	.word 26718
	.word 7393
	.word 3432
	.word 16371
	.word 11898
	.word -6386
	.word -2425
	.word -15332
	.word -10859
	.word -24278
	.word -20317
	.word -32200
	.word -27727
	.word 27462
	.word 31439
	.word 18516
	.word 23005
	.word 11618
	.word 15595
	.word 3696
	.word 8185
	.word -2161
	.word -6650
	.word -11107
	.word -15084
	.word -20053
	.word -24542
	.word -27975
	.word -31952
	.word 31687
	.word 27214
	.word 22741
	.word 18780
	.word 15843
	.word 11370
	.word 7921
	.word 3960
	.dbsym e crcTable _crcTable A[512:256]kI
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\common\crc16.c
	.dbfunc e getMessageCrc _getMessageCrc fI
;             ix -> R20,R21
;            crc -> R10,R11
;         length -> R18,R19
;           data -> R16,R17
	.even
_getMessageCrc::
	xcall push_xgset300C
	ldd R10,y+4
	ldd R11,y+5
	.dbline -1
	.dbline 95
; // Filename: crc16.c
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
; //      Methods for computing 16-bit CRC.
; 
; 
; #include "common/crc16.h"
; 
; // Table used for computing the CRC
; const int crcTable[] =
; {
;   0x0000,  0x1189,  0x2312,  0x329B,  0x4624,  0x57AD,  0x6536,  0x74BF,
;   0x8C48,  0x9DC1,  0xAF5A,  0xBED3,  0xCA6C,  0xDBE5,  0xE97E,  0xF8F7,
;   0x1081,  0x0108,  0x3393,  0x221A,  0x56A5,  0x472C,  0x75B7,  0x643E,
;   0x9CC9,  0x8D40,  0xBFDB,  0xAE52,  0xDAED,  0xCB64,  0xF9FF,  0xE876,
;   0x2102,  0x308B,  0x0210,  0x1399,  0x6726,  0x76AF,  0x4434,  0x55BD,
;   0xAD4A,  0xBCC3,  0x8E58,  0x9FD1,  0xEB6E,  0xFAE7,  0xC87C,  0xD9F5,
;   0x3183,  0x200A,  0x1291,  0x0318,  0x77A7,  0x662E,  0x54B5,  0x453C,
;   0xBDCB,  0xAC42,  0x9ED9,  0x8F50,  0xFBEF,  0xEA66,  0xD8FD,  0xC974,
;   0x4204,  0x538D,  0x6116,  0x709F,  0x0420,  0x15A9,  0x2732,  0x36BB,
;   0xCE4C,  0xDFC5,  0xED5E,  0xFCD7,  0x8868,  0x99E1,  0xAB7A,  0xBAF3,
;   0x5285,  0x430C,  0x7197,  0x601E,  0x14A1,  0x0528,  0x37B3,  0x263A,
;   0xDECD,  0xCF44,  0xFDDF,  0xEC56,  0x98E9,  0x8960,  0xBBFB,  0xAA72,
;   0x6306,  0x728F,  0x4014,  0x519D,  0x2522,  0x34AB,  0x0630,  0x17B9,
;   0xEF4E,  0xFEC7,  0xCC5C,  0xDDD5,  0xA96A,  0xB8E3,  0x8A78,  0x9BF1,
;   0x7387,  0x620E,  0x5095,  0x411C,  0x35A3,  0x242A,  0x16B1,  0x0738,
;   0xFFCF,  0xEE46,  0xDCDD,  0xCD54,  0xB9EB,  0xA862,  0x9AF9,  0x8B70,
;   0x8408,  0x9581,  0xA71A,  0xB693,  0xC22C,  0xD3A5,  0xE13E,  0xF0B7,
;   0x0840,  0x19C9,  0x2B52,  0x3ADB,  0x4E64,  0x5FED,  0x6D76,  0x7CFF,
;   0x9489,  0x8500,  0xB79B,  0xA612,  0xD2AD,  0xC324,  0xF1BF,  0xE036,
;   0x18C1,  0x0948,  0x3BD3,  0x2A5A,  0x5EE5,  0x4F6C,  0x7DF7,  0x6C7E,
;   0xA50A,  0xB483,  0x8618,  0x9791,  0xE32E,  0xF2A7,  0xC03C,  0xD1B5,
;   0x2942,  0x38CB,  0x0A50,  0x1BD9,  0x6F66,  0x7EEF,  0x4C74,  0x5DFD,
;   0xB58B,  0xA402,  0x9699,  0x8710,  0xF3AF,  0xE226,  0xD0BD,  0xC134,
;   0x39C3,  0x284A,  0x1AD1,  0x0B58,  0x7FE7,  0x6E6E,  0x5CF5,  0x4D7C,
;   0xC60C,  0xD785,  0xE51E,  0xF497,  0x8028,  0x91A1,  0xA33A,  0xB2B3,
;   0x4A44,  0x5BCD,  0x6956,  0x78DF,  0x0C60,  0x1DE9,  0x2F72,  0x3EFB,
;   0xD68D,  0xC704,  0xF59F,  0xE416,  0x90A9,  0x8120,  0xB3BB,  0xA232,
;   0x5AC5,  0x4B4C,  0x79D7,  0x685E,  0x1CE1,  0x0D68,  0x3FF3,  0x2E7A,
;   0xE70E,  0xF687,  0xC41C,  0xD595,  0xA12A,  0xB0A3,  0x8238,  0x93B1,
;   0x6B46,  0x7ACF,  0x4854,  0x59DD,  0x2D62,  0x3CEB,  0x0E70,  0x1FF9,
;   0xF78F,  0xE606,  0xD49D,  0xC514,  0xB1AB,  0xA022,  0x92B9,  0x8330,
;   0x7BC7,  0x6A4E,  0x58D5,  0x495C,  0x3DE3,  0x2C6A,  0x1EF1,  0x0F78
; };
; 
; /**  Compute the CRC for a byte - private inline version */
; #define updateCrc(data, crc) (((crc >> 8) & 0xff) ^ crcTable [(crc ^ data) & 0xff])
; 
; /**
;  *  Compute the CRC for a message (array af bytes).
;  *  @param data - byte array to process
;  *  @param length - number of bytes to process
;  *  @param crc - the starting crc value
;  *  @return - the updated crc value
;  */
; int getMessageCrc(char* data, int length, int crc)
; {
	.dbline 97
;   int ix;
;   for (ix = 0; ix < length; ix++)
	clr R20
	clr R21
	xjmp L5
L2:
	.dbline 98
;     crc = updateCrc(data[ix], crc);
	movw R30,R20
	add R30,R16
	adc R31,R17
	ldd R2,z+0
	clr R3
	movw R30,R10
	eor R30,R2
	eor R31,R3
	andi R31,0
	lsl R30
	rol R31
	ldi R24,<_crcTable
	ldi R25,>_crcTable
	add R30,R24
	adc R31,R25
	elpm R2,Z+
	elpm R3,Z
	movw R24,R10
	mov R24,R25
	clr R25
	sbrc R24,7
	com R25
	andi R25,0
	movw R10,R24
	eor R10,R2
	eor R11,R3
L3:
	.dbline 97
	subi R20,255  ; offset = 1
	sbci R21,255
L5:
	.dbline 97
	cp R20,R18
	cpc R21,R19
	brlt L2
X0:
	.dbline 99
;   return crc;
	movw R16,R10
	.dbline -2
L1:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r ix 20 I
	.dbsym r crc 10 I
	.dbsym r length 18 I
	.dbsym r data 16 pc
	.dbend
	.dbfunc e getByteCrc _getByteCrc fI
;            crc -> R18,R19
;           data -> R16
	.even
_getByteCrc::
	.dbline -1
	.dbline 109
; }
; 
; /**
;  *  Compute the CRC for a byte.
;  *  @param data - byte to process
;  *  @param crc - the starting crc value
;  *  @return - the updated crc value
;  */
; int getByteCrc(char data, int crc)
; {
	.dbline 110
;   return updateCrc(data, crc);
	mov R2,R16
	clr R3
	movw R30,R18
	eor R30,R2
	eor R31,R3
	andi R31,0
	lsl R30
	rol R31
	ldi R24,<_crcTable
	ldi R25,>_crcTable
	add R30,R24
	adc R31,R25
	elpm R2,Z+
	elpm R3,Z
	movw R16,R18
	mov R16,R17
	clr R17
	sbrc R16,7
	com R17
	andi R17,0
	eor R16,R2
	eor R17,R3
	.dbline -2
L6:
	.dbline 0 ; func end
	ret
	.dbsym r crc 18 I
	.dbsym r data 16 c
	.dbend
; }
