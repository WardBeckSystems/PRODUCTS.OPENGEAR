	.module intrange.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\params\intrange.c
	.dbfunc s isValidForIntRange _isValidForIntRange fc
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
;         limits -> R20,R21
;            val -> R18,R19
;           this -> R16,R17
	.even
_isValidForIntRange:
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 56
; // Filename: intrange.c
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
; //      Integer range constraint.
; 
;  
; #include <stdio.h>
; #include <string.h>
; 
; #include "common/binio.h"
; #include "params/intrange.h"
; #include "params/paramdef.h"
; 
; /**
;  *  checks that value falls within the min/max range
;  */
; static boolean isValidForIntRange(IntConstraint *this, int val)
; {
	.dbline 57
;    const int *limits = (const int*) this->cdata;
	movw R30,R16
	adiw R30,4
	elpm R20,Z+
	elpm R21,Z
	.dbline 58
;    return (val >= limits[0] && val <= limits[1]);
	movw R30,R20
	elpm R2,Z+
	elpm R3,Z
	cp R18,R2
	cpc R19,R3
	brlt L2
X0:
	movw R30,R20
	adiw R30,2
	elpm R2,Z+
	elpm R3,Z
	cp R2,R18
	cpc R3,R19
	brlt L2
X1:
	ldi R20,1
	ldi R21,0
	xjmp L3
L2:
	clr R20
	clr R21
L3:
	mov R16,R20
	.dbline -2
L1:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r limits 20 pkI
	.dbsym r val 18 I
	.dbsym r this 16 pkS[sIntConstraint]
	.dbend
	.dbfunc s adjustIntInRange _adjustIntInRange fI
;          below -> R14,R15
;          above -> R20,R21
;         limits -> R10,R11
;           step -> R22,R23
;          delta -> y+12
;            val -> y+10
;           this -> R12,R13
	.even
_adjustIntInRange:
	st -y,r19
	st -y,r18
	xcall push_xgsetF0FC
	movw R12,R16
	.dbline -1
	.dbline 65
; }
; 
; /**
;  *  adjusts int by the specified value (keeping within range
;  */
; static int adjustIntInRange(IntConstraint *this, int val, int delta)
; {
	.dbline 66
;    const int *limits = (const int*) this->cdata;
	movw R30,R12
	adiw R30,4
	elpm R10,Z+
	elpm R11,Z
	.dbline 67
;    int above = limits[1] - val;
	movw R30,R10
	adiw R30,2
	elpm R20,Z+
	elpm R21,Z
	ldd R0,y+10
	ldd R1,y+11
	sub R20,R0
	sbc R21,R1
	.dbline 68
;    int below = limits[0] - val;
	movw R30,R10
	elpm R14,Z+
	elpm R15,Z
	sub R14,R0
	sbc R15,R1
	.dbline 70
; 
;    int step = 0;
	clr R22
	clr R23
	.dbline 71
;    if (this->length > 2)
	ldi R24,2
	ldi R25,0
	movw R30,R12
	adiw R30,2
	elpm R2,Z+
	elpm R3,Z
	cp R24,R2
	cpc R25,R3
	brge L5
X2:
	.dbline 72
;       step = limits[2];
	movw R30,R10
	adiw R30,4
	elpm R22,Z+
	elpm R23,Z
L5:
	.dbline 74
; 
;    if (step == 0)
	cpi R22,0
	cpc R22,R23
	brne L7
X3:
	.dbline 75
;       step = 1;
	ldi R22,1
	ldi R23,0
L7:
	.dbline 77
; 
;    delta *= step;
	movw R18,R22
	ldd R16,y+12
	ldd R17,y+13
	xcall empy16s
	std y+13,R17
	std y+12,R16
	.dbline 79
; 
;    if (delta > above)
	movw R0,R16
	cp R20,R16
	cpc R21,R17
	brge L9
X4:
	.dbline 80
;       delta = above;
	std y+13,R21
	std y+12,R20
	xjmp L10
L9:
	.dbline 81
;    else if (delta < below)
	ldd R0,y+12
	ldd R1,y+13
	cp R0,R14
	cpc R1,R15
	brge L11
X5:
	.dbline 82
;       delta = below;
	std y+13,R15
	std y+12,R14
L11:
L10:
	.dbline 84
; 
;    val += delta;
	ldd R0,y+10
	ldd R1,y+11
	ldd R16,y+12
	ldd R17,y+13
	add R0,R16
	adc R1,R17
	std y+11,R1
	std y+10,R0
	.dbline 85
;    return val;
	movw R16,R0
	.dbline -2
L4:
	.dbline 0 ; func end
	xcall pop_xgsetF0FC
	adiw R28,2
	ret
	.dbsym r below 14 I
	.dbsym r above 20 I
	.dbsym r limits 10 pkI
	.dbsym r step 22 I
	.dbsym l delta 12 I
	.dbsym l val 10 I
	.dbsym r this 12 pkS[sIntConstraint]
	.dbend
	.dbfunc s writeIntToString _writeIntToString fpc
;           buff -> R10,R11
;            val -> R12,R13
;           this -> R14,R15
	.even
_writeIntToString:
	xcall push_xgset00FC
	movw R12,R18
	movw R14,R16
	sbiw R28,2
	ldd R10,y+8
	ldd R11,y+9
	.dbline -1
	.dbline 92
; }
; 
; /**
;  *  writes the int to the buffer provided and returns the length
;  */
; static char* writeIntToString(IntConstraint *this, int val, char* buff)
; {
	.dbline 93
;    this = NULL;  // eliminate compiler warning
	clr R14
	clr R15
	.dbline 94
;    csprintf(buff, "%d", val);
	std y+1,R13
	std y+0,R12
	ldi R18,<L14
	ldi R19,>L14
	movw R16,R10
	xcall _csprintf
	.dbline 95
;    return buff;
	movw R16,R10
	.dbline -2
L13:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgset00FC
	.dbsym r buff 10 pc
	.dbsym r val 12 I
	.dbsym r this 14 pkS[sIntConstraint]
	.dbend
	.dbfunc s encodeIntRange _encodeIntRange fc
;           clen -> R20,R21
;         limits -> R14,R15
;             ix -> R22,R23
;           buff -> R12,R13
;           this -> R10,R11
	.even
_encodeIntRange:
	xcall push_xgsetF0FC
	movw R12,R18
	movw R10,R16
	.dbline -1
	.dbline 102
; }
; 
; /**
;  *  writes the constraint to the buffer provided and returns the length
;  */
; static uint8 encodeIntRange(IntConstraint *this, char* buff)
; {
	.dbline 104
;    int ix;
;    int clen = INT_PARAM_SIZE * this->length;
	movw R30,R10
	adiw R30,2
	elpm R20,Z+
	elpm R21,Z
	lsl R20
	rol R21
	.dbline 105
;    const int *limits = (const int*) this->cdata;
	movw R30,R10
	adiw R30,4
	elpm R14,Z+
	elpm R15,Z
	.dbline 107
; 
;    buff[0] = RANGE_CONSTRAINT;
	ldi R24,1
	movw R30,R12
	std z+0,R24
	.dbline 108
;    buff[1] = clen;
	std z+1,R20
	.dbline 109
;    for (ix = 0; ix < this->length; ix++)
	clr R22
	clr R23
	xjmp L19
L16:
	.dbline 110
;       writeUint(limits[ix], &buff[2 + INT_PARAM_SIZE * ix]);
	movw R2,R22
	lsl R2
	rol R3
	movw R18,R2
	add R18,R12
	adc R19,R13
	subi R18,254  ; offset = 2
	sbci R19,255
	movw R30,R2
	add R30,R14
	adc R31,R15
	elpm R16,Z+
	elpm R17,Z
	xcall _writeUint
L17:
	.dbline 109
	subi R22,255  ; offset = 1
	sbci R23,255
L19:
	.dbline 109
	movw R30,R10
	adiw R30,2
	elpm R2,Z+
	elpm R3,Z
	cp R22,R2
	cpc R23,R3
	brlt L16
X6:
	.dbline 112
; 
;    return 2 + clen;
	mov R16,R20
	subi R16,254  ; offset = 2
	sbci R17,255
	.dbline -2
L15:
	.dbline 0 ; func end
	xjmp pop_xgsetF0FC
	.dbsym r clen 20 I
	.dbsym r limits 14 pkI
	.dbsym r ix 22 I
	.dbsym r buff 12 pc
	.dbsym r this 10 pkS[sIntConstraint]
	.dbend
	.dbfunc s encodeIntRangePart _encodeIntRangePart fc
;    bytesNeeded -> R22,R23
;         maxlen -> y+8
;           buff -> y+6
;           frag -> R10,R11
;           this -> R20,R21
	.even
_encodeIntRangePart:
	xcall push_xgsetF00C
	movw R10,R18
	movw R20,R16
	.dbline -1
	.dbline 120
; }
; 
; /**
;  *  writes part of the constraint to the buffer provided and returns the length
;  */
; static uint8 encodeIntRangePart(IntConstraint *this, uint16 *frag,
;                                 char* buff, uint16 maxlen)
; {
	.dbline 121
;    int bytesNeeded = 2 + INT_PARAM_SIZE * this->length;
	movw R30,R20
	adiw R30,2
	elpm R22,Z+
	elpm R23,Z
	lsl R22
	rol R23
	subi R22,254  ; offset = 2
	sbci R23,255
	.dbline 122
;    if (*frag == 0 && bytesNeeded <= maxlen)
	movw R30,R10
	ldd R2,z+0
	ldd R3,z+1
	tst R2
	brne L21
	tst R3
	brne L21
X7:
	ldd R0,y+8
	ldd R1,y+9
	cp R0,R22
	cpc R1,R23
	brlo L21
X8:
	.dbline 123
;    {
	.dbline 124
;       return encodeIntRange(this, buff);
	ldd R18,y+6
	ldd R19,y+7
	movw R16,R20
	xcall _encodeIntRange
	xjmp L20
L21:
	.dbline 127
;    }
;    else
;    {
	.dbline 128
;       *frag = 0;
	clr R2
	clr R3
	movw R30,R10
	std z+1,R3
	std z+0,R2
	.dbline 129
;       return 0;
	clr R16
	.dbline -2
L20:
	.dbline 0 ; func end
	xjmp pop_xgsetF00C
	.dbsym r bytesNeeded 22 I
	.dbsym l maxlen 8 i
	.dbsym l buff 6 pc
	.dbsym r frag 10 pi
	.dbsym r this 20 pkS[sIntConstraint]
	.dbend
	.area lit(rom, con, rel)
_intRangeType::
	.byte 1
	.word PL_isValidForIntRange
	.word PL_writeIntToString
	.word PL_adjustIntInRange
	.word PL_encodeIntRangePart
	.word PL_encodeIntRange
	.dbsym e intRangeType _intRangeType kS[sIntConstraintType]
L14:
	.byte 37,'d,0
;    }
; }
; 
; /**
;  *  create an instance of this type for use by all instances of IntRange.
;  */
; IntConstraintType intRangeType =
; {
;    RANGE_CONSTRAINT,       // what type of constraint is it
;    isValidForIntRange,     // test if value is OK
;    writeIntToString,       // write formatted value as a string
;    adjustIntInRange,       // adjust value up or down
;    encodeIntRangePart,     // encode the constraint to a buffer
;    encodeIntRange          // encode the constraint to a buffer
; };
	.area  func_lit
PL_encodeIntRange:	.word `_encodeIntRange
PL_encodeIntRangePart:	.word `_encodeIntRangePart
PL_adjustIntInRange:	.word `_adjustIntInRange
PL_writeIntToString:	.word `_writeIntToString
PL_isValidForIntRange:	.word `_isValidForIntRange
