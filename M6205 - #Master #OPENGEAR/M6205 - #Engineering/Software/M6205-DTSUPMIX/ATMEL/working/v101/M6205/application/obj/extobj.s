	.module extobj.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\params\extobj.c
	.dbfunc e writeExternalObj _writeExternalObj fi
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
;            len -> y+10
;         buffer -> y+8
;           part -> R10,R11
;            obj -> R20,R21
	.even
_writeExternalObj::
	xcall push_xgset300C
	movw R10,R18
	movw R20,R16
	sbiw R28,4
	.dbline -1
	.dbline 52
; // Filename: extobj.c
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
; // $Revision: 1.1 $ $Date: 2009/05/08 16:00:55 $                            
; //                                                                          
; // Description:
; //      Parameter database - generic external object
; 
;  
; #include "params/extobj.h"
; 
; /** 
;  *  write the specified part of an external object to a byte array
;  */
; uint16 writeExternalObj(ExternalObj *obj, uint16 *part,
;                         char* buffer, uint16 len)
; {
	.dbline 54
;    // delegate to impl if it is valid
;    if (obj != NULL && obj->impl != NULL)
	cpi R20,0
	cpc R20,R21
	breq L2
X0:
	movw R30,R20
	adiw R30,2
	elpm R2,Z+
	elpm R3,Z
	tst R2
	brne X1
	tst R3
	breq L2
X1:
	.dbline 55
;    {
	.dbline 56
;       return obj->impl->writePart(obj, part, buffer, len);
	ldd R0,y+10
	ldd R1,y+11
	std y+3,R1
	std y+2,R0
	ldd R0,y+8
	ldd R1,y+9
	std y+1,R1
	std y+0,R0
	movw R18,R10
	movw R16,R20
	movw R30,R20
	adiw R30,2
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	adiw R30,2
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	xcall xicallx
	xjmp L1
L2:
	.dbline 60
;    }
;    // otherwise write nothing and mark this as the end
;    else
;    {
	.dbline 61
;       *part = 0;
	clr R2
	clr R3
	movw R30,R10
	std z+1,R3
	std z+0,R2
	.dbline 62
;       return 0;
	clr R16
	clr R17
	.dbline -2
L1:
	.dbline 0 ; func end
	adiw R28,4
	xjmp pop_xgset300C
	.dbsym l len 10 i
	.dbsym l buffer 8 pc
	.dbsym r part 10 pi
	.dbsym r obj 20 pkS[sExternalObj]
	.dbend
;    }
; }
; 
