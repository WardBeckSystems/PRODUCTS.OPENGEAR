	.module hwif.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\hwif.c
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\hwif.c
_frac:
	.blkb 4
	.area idata
	.word 0x0,0x3f80
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\hwif.c
	.dbsym s frac _frac D
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\hwif.c
	.dbfunc e getFrac _getFrac fD
	.even
_getFrac::
	.dbline -1
	.dbline 50
; // Filename: hwif.c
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
; // $Revision: 1.1 $ $Date: 2009/05/08 16:00:42 $                            
; //                                                                          
; // Description:
; //      Hardware interface example.
; 
; 
; #include <string.h>
; #include "hwif.h"
; 
; // the following are just test params
; static float frac = 1.0;
; float getFrac(void)     { return frac; }
	.dbline 50
	lds R18,_frac+2
	lds R19,_frac+2+1
	lds R16,_frac
	lds R17,_frac+1
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setFrac _setFrac fV
;            val -> y+0
	.even
_setFrac::
	xcall push_arg4
	.dbline -1
	.dbline 51
; void setFrac(float val) { frac = val;  }
	.dbline 51
	ldd R2,y+0
	ldd R3,y+1
	ldd R4,y+2
	ldd R5,y+3
	sts _frac+1,R3
	sts _frac,R2
	sts _frac+2+1,R5
	sts _frac+2,R4
	.dbline -2
L2:
	.dbline 0 ; func end
	adiw R28,4
	ret
	.dbsym l val 0 D
	.dbend
	.dbfunc e getCardName _getCardName fpc
;         buffer -> R10,R11
	.even
_getCardName::
	st -y,R10
	st -y,R11
	movw R10,R16
	.dbline -1
	.dbline 55
; 
; static char cardName[20];
; char* getCardName(char* buffer)
; {
	.dbline 56
;    strcpy(buffer, cardName);
	ldi R18,<_cardName
	ldi R19,>_cardName
	movw R16,R10
	xcall _strcpy
	.dbline 57
;    return buffer;
	movw R16,R10
	.dbline -2
L3:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r buffer 10 pc
	.dbend
	.dbfunc e setCardName _setCardName fV
;         buffer -> R10,R11
	.even
_setCardName::
	st -y,R10
	st -y,R11
	movw R10,R16
	.dbline -1
	.dbline 60
; }
; void setCardName(char* buffer)
; {
	.dbline 61
;    strcpy(cardName, buffer);
	movw R18,R10
	ldi R16,<_cardName
	ldi R17,>_cardName
	xcall _strcpy
	.dbline -2
L4:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r buffer 10 pc
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\hwif.c
_cardName:
	.blkb 20
	.dbsym s cardName _cardName A[20:20]c
; }
; 
