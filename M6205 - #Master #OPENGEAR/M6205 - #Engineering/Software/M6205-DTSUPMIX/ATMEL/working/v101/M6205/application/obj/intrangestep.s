	.module intrangestep.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\params\intrangestep.c
	.dbfunc s getStepsOf _getStepsOf fI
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
;            val -> R10,R11
;           this -> R20,R21
	.even
_getStepsOf:
	xcall push_xgset300C
	movw R10,R18
	movw R20,R16
	.dbline -1
	.dbline 57
; // Filename: intrangestep.c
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
; #include "params/intrangestep.h"
; #include "params/paramdef.h"
; 
; /**
;  *  find position of value in the range in steps
;  *  constraint data: 0 - min, 1 - max, 2 - step size 
;  */
; static int getStepsOf(IntConstraint *this, int val)
; {
	.dbline 58
;    const int *limits = (const int*) this->cdata;
	movw R30,R20
	adiw R30,4
	elpm R20,Z+
	elpm R21,Z
	.dbline 59
;    return (val - limits[0]) / limits[2];    
	movw R30,R20
	elpm R2,Z+
	elpm R3,Z
	movw R16,R10
	sub R16,R2
	sbc R17,R3
	movw R30,R20
	adiw R30,4
	elpm R18,Z+
	elpm R19,Z
	xcall div16s
	.dbline -2
L1:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r limits 20 pkI
	.dbsym r val 10 I
	.dbsym r this 20 pkS[sIntConstraint]
	.dbend
	.dbfunc s getValueOf _getValueOf fI
;         limits -> R20,R21
;          steps -> R10,R11
;           this -> R20,R21
	.even
_getValueOf:
	xcall push_xgset300C
	movw R10,R18
	movw R20,R16
	.dbline -1
	.dbline 63
; }
; 
; static int getValueOf (IntConstraint *this, int steps)
; {
	.dbline 64
;    const int *limits = (const int*) this->cdata;
	movw R30,R20
	adiw R30,4
	elpm R20,Z+
	elpm R21,Z
	.dbline 65
;    return limits[0] + limits[2] * steps;    
	movw R30,R20
	adiw R30,4
	elpm R16,Z+
	elpm R17,Z
	movw R18,R10
	xcall empy16s
	movw R2,R16
	movw R30,R20
	elpm R16,Z+
	elpm R17,Z
	add R16,R2
	adc R17,R3
	.dbline -2
L2:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r limits 20 pkI
	.dbsym r steps 10 I
	.dbsym r this 20 pkS[sIntConstraint]
	.dbend
	.dbfunc s getMaxStepsOf _getMaxStepsOf fI
;         limits -> R20,R21
;           this -> R20,R21
	.even
_getMaxStepsOf:
	st -y,R20
	st -y,R21
	movw R20,R16
	.dbline -1
	.dbline 69
; }
; 
; static int getMaxStepsOf (IntConstraint *this)
; {
	.dbline 70
;    const int *limits = (const int*) this->cdata;
	movw R30,R20
	adiw R30,4
	elpm R20,Z+
	elpm R21,Z
	.dbline 71
;    return (limits[1] - limits[0]) / limits[2];
	movw R30,R20
	elpm R2,Z+
	elpm R3,Z
	movw R30,R20
	adiw R30,2
	elpm R16,Z+
	elpm R17,Z
	sub R16,R2
	sbc R17,R3
	movw R30,R20
	adiw R30,4
	elpm R18,Z+
	elpm R19,Z
	xcall div16s
	.dbline -2
L3:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r limits 20 pkI
	.dbsym r this 20 pkS[sIntConstraint]
	.dbend
	.dbfunc s isValidForIntRange _isValidForIntRange fc
;         limits -> R20,R21
;            val -> R10,R11
;           this -> R20,R21
	.even
_isValidForIntRange:
	xcall push_xgset300C
	movw R10,R18
	movw R20,R16
	.dbline -1
	.dbline 78
; }
; 
; /**
;  *  checks that value falls within the min/max range
;  */
; static boolean isValidForIntRange(IntConstraint *this, int val)
; {
	.dbline 79
;    const int *limits = (const int*) this->cdata;
	movw R30,R20
	adiw R30,4
	elpm R20,Z+
	elpm R21,Z
	.dbline 80
;    return (val >= limits[0] && val <= limits[1] &&
	movw R30,R20
	elpm R4,Z+
	elpm R5,Z
	cp R10,R4
	cpc R11,R5
	brlt L5
X0:
	movw R30,R20
	adiw R30,2
	elpm R2,Z+
	elpm R3,Z
	cp R2,R10
	cpc R3,R11
	brlt L5
X1:
	movw R16,R10
	sub R16,R4
	sbc R17,R5
	movw R30,R20
	adiw R30,4
	elpm R18,Z+
	elpm R19,Z
	xcall mod16s
	cpi R16,0
	cpc R16,R17
	brne L5
X2:
	ldi R20,1
	ldi R21,0
	xjmp L6
L5:
	clr R20
	clr R21
L6:
	mov R16,R20
	.dbline -2
L4:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r limits 20 pkI
	.dbsym r val 10 I
	.dbsym r this 20 pkS[sIntConstraint]
	.dbend
	.dbfunc s adjustIntAsValid _adjustIntAsValid fI
;         limits -> R14,R15
;             ix -> R22,R23
;          delta -> R12,R13
;            val -> R10,R11
;           this -> R20,R21
	.even
_adjustIntAsValid:
	xcall push_xgsetF0FC
	movw R10,R18
	movw R20,R16
	ldd R12,y+10
	ldd R13,y+11
	.dbline -1
	.dbline 88
;            ((val - limits[0]) % limits[2]) == 0);
; }
; 
; /**
;  *  adjusts int by the specified value (keeping as a valid value)
;  */
; static int adjustIntAsValid (IntConstraint *this, int val, int delta)
; {
	.dbline 89
;    const int *limits = (const int*) this->cdata;   
	movw R30,R20
	adiw R30,4
	elpm R14,Z+
	elpm R15,Z
	.dbline 90
;    int ix = getStepsOf (this, val);
	movw R18,R10
	movw R16,R20
	xcall _getStepsOf
	movw R22,R16
	.dbline 92
;    
;    if (delta > 0)
	clr R2
	clr R3
	cp R2,R12
	cpc R3,R13
	brge L8
X3:
	.dbline 93
;    {
	.dbline 94
;       ix ++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 95
;    }
	xjmp L9
L8:
	.dbline 96
;    else if (delta < 0)
	movw R24,R12
	cpi R24,0
	ldi R30,0
	cpc R25,R30
	brge L10
X4:
	.dbline 97
;    {
	.dbline 98
;       ix --;
	subi R22,1
	sbci R23,0
	.dbline 99
;    }
L10:
L9:
	.dbline 101
;    
;    if (ix > getMaxStepsOf (this))
	movw R16,R20
	xcall _getMaxStepsOf
	cp R16,R22
	cpc R17,R23
	brge L12
X5:
	.dbline 102
;    {  
	.dbline 103
; 	 ix = getMaxStepsOf (this);
	movw R16,R20
	xcall _getMaxStepsOf
	movw R12,R16
	movw R22,R12
	.dbline 104
;    }
	xjmp L13
L12:
	.dbline 105
;    else if (ix < 0)
	cpi R22,0
	ldi R30,0
	cpc R23,R30
	brge L14
X6:
	.dbline 106
;    {
	.dbline 107
;      ix = 0;
	clr R22
	clr R23
	.dbline 108
;    }
L14:
L13:
	.dbline 110
;    
;    val = getValueOf(this, ix);
	movw R18,R22
	movw R16,R20
	xcall _getValueOf
	movw R12,R16
	movw R10,R12
	.dbline 112
;    
;    return val;
	.dbline -2
L7:
	.dbline 0 ; func end
	xjmp pop_xgsetF0FC
	.dbsym r limits 14 pkI
	.dbsym r ix 22 I
	.dbsym r delta 12 I
	.dbsym r val 10 I
	.dbsym r this 20 pkS[sIntConstraint]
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
	.dbline 119
; }
; 
; /**
;  *  writes the int to the buffer provided and returns the length
;  */
; static char* writeIntToString(IntConstraint *this, int val, char* buff)
; {
	.dbline 120
;    this = NULL;  // eliminate compiler warning
	clr R14
	clr R15
	.dbline 121
;    csprintf(buff, "%d", val);
	std y+1,R13
	std y+0,R12
	ldi R18,<L17
	ldi R19,>L17
	movw R16,R10
	xcall _csprintf
	.dbline 122
;    return buff;
	movw R16,R10
	.dbline -2
L16:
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
	.dbline 129
; }
; 
; /**
;  *  writes the constraint to the buffer provided and returns the length
;  */
; static uint8 encodeIntRange(IntConstraint *this, char* buff)
; {
	.dbline 131
;    int ix;
;    int clen = INT_PARAM_SIZE * this->length;
	movw R30,R10
	adiw R30,2
	elpm R20,Z+
	elpm R21,Z
	lsl R20
	rol R21
	.dbline 132
;    const int *limits = (const int*) this->cdata;
	movw R30,R10
	adiw R30,4
	elpm R14,Z+
	elpm R15,Z
	.dbline 134
; 
;    buff[0] = RANGE_STEP_CONSTRAINT;
	ldi R24,5
	movw R30,R12
	std z+0,R24
	.dbline 135
;    buff[1] = clen;
	std z+1,R20
	.dbline 136
;    for (ix = 0; ix < this->length; ix++)
	clr R22
	clr R23
	xjmp L22
L19:
	.dbline 137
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
L20:
	.dbline 136
	subi R22,255  ; offset = 1
	sbci R23,255
L22:
	.dbline 136
	movw R30,R10
	adiw R30,2
	elpm R2,Z+
	elpm R3,Z
	cp R22,R2
	cpc R23,R3
	brlt L19
X7:
	.dbline 139
; 
;    return 2 + clen;
	mov R16,R20
	subi R16,254  ; offset = 2
	sbci R17,255
	.dbline -2
L18:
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
	.dbline 147
; }
; 
; /**
;  *  writes part of the constraint to the buffer provided and returns the length
;  */
; static uint8 encodeIntRangePart(IntConstraint *this, uint16 *frag,
;                                 char* buff, uint16 maxlen)
; {
	.dbline 148
;    int bytesNeeded = 2 + INT_PARAM_SIZE * this->length;
	movw R30,R20
	adiw R30,2
	elpm R22,Z+
	elpm R23,Z
	lsl R22
	rol R23
	subi R22,254  ; offset = 2
	sbci R23,255
	.dbline 149
;    if (*frag == 0 && bytesNeeded <= maxlen)
	movw R30,R10
	ldd R2,z+0
	ldd R3,z+1
	tst R2
	brne L24
	tst R3
	brne L24
X8:
	ldd R0,y+8
	ldd R1,y+9
	cp R0,R22
	cpc R1,R23
	brlo L24
X9:
	.dbline 150
;    {
	.dbline 151
;       return encodeIntRange(this, buff);
	ldd R18,y+6
	ldd R19,y+7
	movw R16,R20
	xcall _encodeIntRange
	xjmp L23
L24:
	.dbline 154
;    }
;    else
;    {
	.dbline 155
;       *frag = 0;
	clr R2
	clr R3
	movw R30,R10
	std z+1,R3
	std z+0,R2
	.dbline 156
;       return 0;
	clr R16
	.dbline -2
L23:
	.dbline 0 ; func end
	xjmp pop_xgsetF00C
	.dbsym r bytesNeeded 22 I
	.dbsym l maxlen 8 i
	.dbsym l buff 6 pc
	.dbsym r frag 10 pi
	.dbsym r this 20 pkS[sIntConstraint]
	.dbend
	.area lit(rom, con, rel)
_intRangeStepType::
	.byte 5
	.word PL_isValidForIntRange
	.word PL_writeIntToString
	.word PL_adjustIntAsValid
	.word PL_encodeIntRangePart
	.word PL_encodeIntRange
	.dbsym e intRangeStepType _intRangeStepType kS[sIntConstraintType]
L17:
	.byte 37,'d,0
;    }
; }
; 
; /**
;  *  create an instance of this type for use by all instances of IntRange.
;  */
; IntConstraintType intRangeStepType =
; {
;    RANGE_STEP_CONSTRAINT,       // what type of constraint is it
;    isValidForIntRange,     // test if value is OK
;    writeIntToString,       // write formatted value as a string
;    adjustIntAsValid,       // adjust value up or down
;    encodeIntRangePart,     // encode the constraint to a buffer
;    encodeIntRange          // encode the constraint to a buffer
; };
	.area  func_lit
PL_encodeIntRange:	.word `_encodeIntRange
PL_encodeIntRangePart:	.word `_encodeIntRangePart
PL_adjustIntAsValid:	.word `_adjustIntAsValid
PL_writeIntToString:	.word `_writeIntToString
PL_isValidForIntRange:	.word `_isValidForIntRange
