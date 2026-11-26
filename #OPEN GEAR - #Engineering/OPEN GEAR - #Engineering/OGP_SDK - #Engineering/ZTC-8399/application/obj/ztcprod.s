	.module ztcprod.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztcprod.c
	.dbfunc e getSoftwareRevString _getSoftwareRevString fpc
;         buffer -> R10,R11
	.even
_getSoftwareRevString::
	st -y,R10
	st -y,R11
	movw R10,R16
	sbiw R28,6
	.dbline -1
	.dbline 56
; // Filename: ztcprod.c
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
; // $Revision: 1.1 $ $Date: 2009/05/08 16:00:43 $                            
; //                                                                          
; // Description:
; //      Implementation of product definition functions for common/product.h.
; 
; 
; #include <stdio.h>
; #include "common/product.h"
; 
; #define MAJOR_REV     2
; #define MINOR_REV     02
; #define SOFTWARE_TAG  ""
; 
; #define SOFTWARE_REV  ((MAJOR_REV << 8) | MINOR_REV)
; 
; /** return the software revision */
; char* getSoftwareRevString(char* buffer)
; {
	.dbline 57
;    if (buffer != NULL)
	tst R10
	brne X0
	tst R11
	breq L2
X0:
	.dbline 58
;       csprintf(buffer, "%d.%02d%S", MAJOR_REV, MINOR_REV, SOFTWARE_TAG);
	ldi R24,<L5
	ldi R25,>L5
	std y+5,R25
	std y+4,R24
	ldi R24,2
	ldi R25,0
	std y+3,R25
	std y+2,R24
	std y+1,R25
	std y+0,R24
	ldi R18,<L4
	ldi R19,>L4
	movw R16,R10
	xcall _csprintf
L2:
	.dbline 59
;    return buffer;
	movw R16,R10
	.dbline -2
L1:
	.dbline 0 ; func end
	adiw R28,6
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r buffer 10 pc
	.dbend
	.area lit(rom, con, rel)
L5:
	.byte 0
L4:
	.byte 37,'d,46,37,48,50,'d,37,'S,0
; }
