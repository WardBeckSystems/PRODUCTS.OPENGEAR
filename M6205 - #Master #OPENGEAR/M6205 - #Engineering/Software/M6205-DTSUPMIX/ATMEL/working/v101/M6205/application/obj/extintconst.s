	.module extintconst.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\params\extintconst.c
	.dbfunc s isValueValid _isValueValid fc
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
;     constraint -> R10,R11
;            val -> R12,R13
;           this -> R20,R21
	.even
_isValueValid:
	xcall push_xgset303C
	movw R12,R18
	movw R20,R16
	.dbline -1
	.dbline 57
; // Filename: extintconst.c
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
; //      External integer constraint.
; //      This is used to wrap an integer constraint as an external object.
; 
;  
; #include <stdio.h>
; 
; #include "params/intconst.h"
; #include "params/paramdef.h"
; 
; #include "common/binio.h"
; 
; /**
;  *  checks that value is valid according to the wrapped constraint
;  */
; static boolean isValueValid(IntConstraint *this, int val)
; {
	.dbline 58
;    IntConstraint *constraint = (IntConstraint *) this->cdata;
	movw R30,R20
	adiw R30,4
	elpm R10,Z+
	elpm R11,Z
	.dbline 60
; 
;    if (constraint != NULL && constraint->impl != NULL)
	tst R10
	brne X0
	tst R11
	breq L2
X0:
	movw R30,R10
	elpm R2,Z+
	elpm R3,Z
	tst R2
	brne X1
	tst R3
	breq L2
X1:
	.dbline 61
;       return constraint->impl->isValid(constraint, val);
	movw R18,R12
	movw R16,R10
	movw R30,R10
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	adiw R30,1
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	xcall xicallx
	xjmp L1
L2:
	.dbline 63
;    else 
;       return TRUE;
	ldi R16,1
	.dbline -2
L1:
	.dbline 0 ; func end
	xjmp pop_xgset303C
	.dbsym r constraint 10 pkS[sIntConstraint]
	.dbsym r val 12 I
	.dbsym r this 20 pkS[sIntConstraint]
	.dbend
	.dbfunc s adjustValue _adjustValue fI
;     constraint -> R14,R15
;          delta -> R10,R11
;            val -> R12,R13
;           this -> R20,R21
	.even
_adjustValue:
	xcall push_xgset30FC
	movw R12,R18
	movw R20,R16
	sbiw R28,2
	ldd R10,y+10
	ldd R11,y+11
	.dbline -1
	.dbline 70
; }
; 
; /**
;  *  adjust the value by the specified delta
;  */
; static int adjustValue(IntConstraint *this, int val, int delta)
; {
	.dbline 71
;    IntConstraint *constraint = (IntConstraint *) this->cdata;
	movw R30,R20
	adiw R30,4
	elpm R14,Z+
	elpm R15,Z
	.dbline 73
; 
;    if (constraint != NULL && constraint->impl != NULL)
	tst R14
	brne X2
	tst R15
	breq L5
X2:
	movw R30,R14
	elpm R2,Z+
	elpm R3,Z
	tst R2
	brne X3
	tst R3
	breq L5
X3:
	.dbline 74
;       return constraint->impl->adjust(constraint, val, delta);
	std y+1,R11
	std y+0,R10
	movw R18,R12
	movw R16,R14
	movw R30,R14
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	adiw R30,5
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	xcall xicallx
	xjmp L4
L5:
	.dbline 76
;    else 
;       return val + delta;
	movw R16,R12
	add R16,R10
	adc R17,R11
	.dbline -2
L4:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgset30FC
	.dbsym r constraint 14 pkS[sIntConstraint]
	.dbsym r delta 10 I
	.dbsym r val 12 I
	.dbsym r this 20 pkS[sIntConstraint]
	.dbend
	.dbfunc s writeValueToString _writeValueToString fpc
;     constraint -> R14,R15
;           buff -> R10,R11
;            val -> R12,R13
;           this -> R20,R21
	.even
_writeValueToString:
	xcall push_xgset30FC
	movw R12,R18
	movw R20,R16
	sbiw R28,2
	ldd R10,y+10
	ldd R11,y+11
	.dbline -1
	.dbline 83
; }
; 
; /**
;  *  write the value to the buffer provided and returns the buffer
;  */
; static char* writeValueToString(IntConstraint *this, int val, char* buff)
; {
	.dbline 84
;    IntConstraint *constraint = (IntConstraint *) this->cdata;
	movw R30,R20
	adiw R30,4
	elpm R14,Z+
	elpm R15,Z
	.dbline 86
;    
;    if (constraint != NULL && constraint->impl != NULL)
	tst R14
	brne X4
	tst R15
	breq L8
X4:
	movw R30,R14
	elpm R2,Z+
	elpm R3,Z
	tst R2
	brne X5
	tst R3
	breq L8
X5:
	.dbline 87
;       constraint->impl->toString(constraint, val, buff);
	std y+1,R11
	std y+0,R10
	movw R18,R12
	movw R16,R14
	movw R30,R14
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	adiw R30,3
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	xcall xicallx
	xjmp L9
L8:
	.dbline 90
; 
;    else
;       csprintf(buff, "%d", val);
	std y+1,R13
	std y+0,R12
	ldi R18,<L10
	ldi R19,>L10
	movw R16,R10
	xcall _csprintf
L9:
	.dbline 92
; 
;    return buff;
	movw R16,R10
	.dbline -2
L7:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgset30FC
	.dbsym r constraint 14 pkS[sIntConstraint]
	.dbsym r buff 10 pc
	.dbsym r val 12 I
	.dbsym r this 20 pkS[sIntConstraint]
	.dbend
	.dbfunc s encodeConstraint _encodeConstraint fc
;            oid -> R10,R11
;           buff -> R20,R21
;           this -> R22,R23
	.even
_encodeConstraint:
	xcall push_xgsetF00C
	movw R20,R18
	movw R22,R16
	.dbline -1
	.dbline 99
; }
; 
; /**
;  *  encode the constraint to the buffer provided and return the buffer
;  */
; static uint8 encodeConstraint(IntConstraint *this, char* buff)
; {
	.dbline 100
;    ObjectID oid = this->length;  // oid is embedded as data hint
	movw R30,R22
	adiw R30,2
	elpm R10,Z+
	elpm R11,Z
	.dbline 102
; 
;    buff[0] = EXTERNAL_CONSTRAINT;
	ldi R24,11
	movw R30,R20
	std z+0,R24
	.dbline 103
;    buff[1] = 2;
	ldi R24,2
	std z+1,R24
	.dbline 104
;    writeUint(oid, &buff[2]);
	movw R18,R30
	subi R18,254  ; offset = 2
	sbci R19,255
	movw R16,R10
	xcall _writeUint
	.dbline 105
;    return 4;
	ldi R16,4
	.dbline -2
L11:
	.dbline 0 ; func end
	xjmp pop_xgsetF00C
	.dbsym r oid 10 i
	.dbsym r buff 20 pc
	.dbsym r this 22 pkS[sIntConstraint]
	.dbend
	.dbfunc s encodePart _encodePart fc
;         maxlen -> y+6
;           buff -> y+4
;           frag -> R10,R11
;           this -> R12,R13
	.even
_encodePart:
	xcall push_xgset003C
	movw R10,R18
	movw R12,R16
	.dbline -1
	.dbline 113
; }
; 
; /**
;  *  encode the constraint to the buffer provided and return the buffer
;  */
; static uint8 encodePart(IntConstraint *this, uint16 *frag,
;                         char* buff, uint16 maxlen)
; {
	.dbline 115
;    // encode only in fragment 0
;    if (*frag == 0 && maxlen >= 4)
	movw R30,R10
	ldd R2,z+0
	ldd R3,z+1
	tst R2
	brne L13
	tst R3
	brne L13
X6:
	ldd R24,y+6
	ldd R25,y+7
	cpi R24,4
	ldi R30,0
	cpc R25,R30
	brlo L13
X7:
	.dbline 116
;    {
	.dbline 117
;       return encodeConstraint(this, buff);
	ldd R18,y+4
	ldd R19,y+5
	movw R16,R12
	xcall _encodeConstraint
	xjmp L12
L13:
	.dbline 120
;    }
;    else
;    {
	.dbline 121
;       *frag = 0;
	clr R2
	clr R3
	movw R30,R10
	std z+1,R3
	std z+0,R2
	.dbline 122
;       return 0;
	clr R16
	.dbline -2
L12:
	.dbline 0 ; func end
	xjmp pop_xgset003C
	.dbsym l maxlen 6 i
	.dbsym l buff 4 pc
	.dbsym r frag 10 pi
	.dbsym r this 12 pkS[sIntConstraint]
	.dbend
	.area lit(rom, con, rel)
_extIntConstraintType::
	.byte 11
	.word PL_isValueValid
	.word PL_writeValueToString
	.word PL_adjustValue
	.word PL_encodePart
	.word PL_encodeConstraint
	.dbsym e extIntConstraintType _extIntConstraintType kS[sIntConstraintType]
L10:
	.byte 37,'d,0
;    }
; }
; 
; /**
;  *  create an instance of this type for use by all external IntConstraints.
;  */
; IntConstraintType extIntConstraintType =
; {
;    EXTERNAL_CONSTRAINT,    // what type of constraint is it
;    isValueValid,           // test if value is OK
;    writeValueToString,     // write formatted value as a string
;    adjustValue,            // adjust value up or down
;    encodePart,             // encode the constraint to a buffer
;    encodeConstraint        // encode the constraint to a buffer
; };
	.area  func_lit
PL_encodeConstraint:	.word `_encodeConstraint
PL_encodePart:	.word `_encodePart
PL_adjustValue:	.word `_adjustValue
PL_writeValueToString:	.word `_writeValueToString
PL_isValueValid:	.word `_isValueValid
