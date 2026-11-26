	.module intconstobj.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\params\intconstobj.c
	.dbfunc s writeIntConstraintPart _writeIntConstraintPart fi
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
	.dbstruct 0 11 sIntConstraintType
	.dbfield 0 type c
	.dbfield 1 isValid pfc
	.dbfield 3 toString pfpc
	.dbfield 5 adjust pfI
	.dbfield 7 encodePart pfc
	.dbfield 9 encode pfc
	.dbend
	.dbstruct 0 6 sIntConstraint
	.dbfield 0 impl pkS[sIntConstraintType]
	.dbfield 2 length I
	.dbfield 4 cdata pkV
	.dbend
;          count -> R20,R21
;     constraint -> R12,R13
;         maxlen -> R14,R15
;         buffer -> R22,R23
;           part -> R10,R11
;            obj -> R20,R21
	.even
_writeIntConstraintPart:
	xcall push_xgsetF0FC
	movw R10,R18
	movw R20,R16
	sbiw R28,4
	ldd R22,y+14
	ldd R23,y+15
	ldd R14,y+16
	ldd R15,y+17
	.dbline -1
	.dbline 56
; // Filename: intconstobj.c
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
; //      External object type containing an IntConstraint.
; //      See also extintconst.c.
; 
;  
; #include "params/intconstobj.h"
; #include "params/intconst.h"
; #include "params/paramdef.h"
; #include "common/binio.h"
; 
; /**
;  *  write part of this object to the specified byte array
;  */ 
; static uint16 writeIntConstraintPart(ExternalObj *obj, uint16 *part, 
;                                      char* buffer, uint16 maxlen)
; {
	.dbline 57
;    IntConstraint *constraint = (IntConstraint *) obj->data;
	movw R30,R20
	adiw R30,6
	elpm R12,Z+
	elpm R13,Z
	.dbline 58
;    uint16 count = 0;
	clr R20
	clr R21
	.dbline 62
;    
;    // first partition should include object type
;    // if we insert that, we must shift the actual constraint data 2 bytes
;    if (*part == 0)
	movw R30,R10
	ldd R2,z+0
	ldd R3,z+1
	tst R2
	brne L2
	tst R3
	brne L2
X0:
	.dbline 63
;    {
	.dbline 64
;       writeUint(CONSTRAINT_OBJECT, buffer);
	movw R18,R22
	ldi R16,1
	ldi R17,0
	xcall _writeUint
	.dbline 65
;       count = 2;
	ldi R20,2
	.dbline 66
;       maxlen -= 2;
	movw R24,R14
	sbiw R24,2
	movw R14,R24
	.dbline 67
;    }
L2:
	.dbline 70
;    
;    // delegate to the actual constraint
;    if (constraint != NULL && constraint->impl != NULL)
	tst R12
	brne X1
	tst R13
	breq L4
X1:
	movw R30,R12
	elpm R2,Z+
	elpm R3,Z
	tst R2
	brne X2
	tst R3
	breq L4
X2:
	.dbline 71
;    {
	.dbline 72
;       count += constraint->impl->encodePart(constraint, part, 
	std y+3,R15
	std y+2,R14
	movw R2,R20
	add R2,R22
	adc R3,R23
	std y+1,R3
	std y+0,R2
	movw R18,R10
	movw R16,R12
	movw R30,R12
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	adiw R30,7
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	xcall xicallx
	mov R2,R16
	clr R3
	add R20,R2
	adc R21,R3
	.dbline 74
;                                             &buffer[count], maxlen);
;    }
	xjmp L5
L4:
	.dbline 77
;    // or encode NULL_CONSTRAINT
;    else
;    {
	.dbline 78
;       buffer[2] = NULL_CONSTRAINT;
	clr R2
	movw R30,R22
	std z+2,R2
	.dbline 79
;       buffer[3] = NULL_LENGTH;
	std z+3,R2
	.dbline 80
;       count += 2;
	subi R20,254  ; offset = 2
	sbci R21,255
	.dbline 81
;       *part = 0;
	clr R3
	movw R30,R10
	std z+1,R3
	std z+0,R2
	.dbline 82
;    }
L5:
	.dbline 84
;       
;    return count;
	movw R16,R20
	.dbline -2
L1:
	.dbline 0 ; func end
	adiw R28,4
	xjmp pop_xgsetF0FC
	.dbsym r count 20 i
	.dbsym r constraint 12 pkS[sIntConstraint]
	.dbsym r maxlen 14 i
	.dbsym r buffer 22 pc
	.dbsym r part 10 pi
	.dbsym r obj 20 pkS[sExternalObj]
	.dbend
	.area lit(rom, con, rel)
_intConstraintObjectType::
	.word 1
	.word PL_writeIntConstraintPart
	.dbsym e intConstraintObjectType _intConstraintObjectType kS[sExternalObjType]
; }
; 
; /**
;  *  instance of this type for use by all objects containing an IntConstraint.
;  */
; ExternalObjType intConstraintObjectType =
; {
;    CONSTRAINT_OBJECT,      // what type of object it is
;    writeIntConstraintPart, // encode the constraint to a buffer
; };
	.area  func_lit
PL_writeIntConstraintPart:	.word `_writeIntConstraintPart
