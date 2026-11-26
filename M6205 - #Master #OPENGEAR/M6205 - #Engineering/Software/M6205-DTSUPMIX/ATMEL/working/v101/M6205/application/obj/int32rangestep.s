	.module int32rangestep.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\params\int32rangestep.c
	.dbfunc s getStepsOf _getStepsOf fI
	.dbstruct 0 9 sInt32ConstraintType
	.dbfield 0 type c
	.dbfield 1 isValid pfc
	.dbfield 3 toString pfpc
	.dbfield 5 adjust pfL
	.dbfield 7 encode pfc
	.dbend
	.dbstruct 0 6 sInt32Constraint
	.dbfield 0 impl pkS[sInt32ConstraintType]
	.dbfield 2 length I
	.dbfield 4 cdata pkV
	.dbend
;         limits -> R20,R21
;            val -> y+2
;           this -> R20,R21
	.even
_getStepsOf:
	st -y,r19
	st -y,r18
	st -y,R20
	st -y,R21
	movw R20,R16
	.dbline -1
	.dbline 57
; // Filename: int32rangestep.c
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
; #include "params/int32rangestep.h"
; #include "params/paramdef.h"
; 
; /**
;  *  find position of value in the range in steps
;  *  constraint data: 0 - min, 1 - max, 2 - step size 
;  */
; static int getStepsOf(Int32Constraint *this, int32 val)
; {
	.dbline 58
;    const int32 *limits = (const int32*) this->cdata;
	movw R30,R20
	adiw R30,4
	elpm R20,Z+
	elpm R21,Z
	.dbline 59
;    return (val - limits[0]) / limits[2];    
	movw R16,R20
	xcall elpm32
	ldd R2,y+2
	ldd R3,y+3
	ldd R4,y+4
	ldd R5,y+5
	sub R2,R16
	sbc R3,R17
	sbc R4,R18
	sbc R5,R19
	movw R16,R20
	subi R16,248  ; offset = 8
	sbci R17,255
	xcall elpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	movw R16,R2
	movw R18,R4
	xcall div32s
	.dbline -2
L1:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	adiw R28,2
	ret
	.dbsym r limits 20 pkL
	.dbsym l val 2 L
	.dbsym r this 20 pkS[sInt32Constraint]
	.dbend
	.dbfunc s getValueOf _getValueOf fL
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
; static int32 getValueOf (Int32Constraint *this, int steps)
; {
	.dbline 64
;    const int32 *limits = (const int32*) this->cdata;
	movw R30,R20
	adiw R30,4
	elpm R20,Z+
	elpm R21,Z
	.dbline 65
;    return limits[0] + limits[2] * steps;    
	movw R2,R10
	clr R4
	sbrc R3,7
	com R4
	clr R5
	sbrc R4,7
	com R5
	movw R16,R20
	subi R16,248  ; offset = 8
	sbci R17,255
	xcall elpm32
	st -y,R5
	st -y,R4
	st -y,R3
	st -y,R2
	xcall empy32s
	movw R2,R16
	movw R4,R18
	movw R16,R20
	xcall elpm32
	add R16,R2
	adc R17,R3
	adc R18,R4
	adc R19,R5
	.dbline -2
L2:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r limits 20 pkL
	.dbsym r steps 10 I
	.dbsym r this 20 pkS[sInt32Constraint]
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
; static int getMaxStepsOf (Int32Constraint *this)
; {
	.dbline 70
;    const int32 *limits = (const int32*) this->cdata;
	movw R30,R20
	adiw R30,4
	elpm R20,Z+
	elpm R21,Z
	.dbline 71
;    return (limits[1] - limits[0]) / limits[2];
	movw R16,R20
	xcall elpm32
	movw R2,R16
	movw R4,R18
	movw R16,R20
	subi R16,252  ; offset = 4
	sbci R17,255
	xcall elpm32
	movw R6,R16
	movw R8,R18
	sub R6,R2
	sbc R7,R3
	sbc R8,R4
	sbc R9,R5
	movw R16,R20
	subi R16,248  ; offset = 8
	sbci R17,255
	xcall elpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	movw R16,R6
	movw R18,R8
	xcall div32s
	.dbline -2
L3:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r limits 20 pkL
	.dbsym r this 20 pkS[sInt32Constraint]
	.dbend
	.dbfunc s isValidForIntRange _isValidForIntRange fc
;      remainder -> y+0
;         limits -> R10,R11
;            val -> y+10
;           this -> R10,R11
	.even
_isValidForIntRange:
	st -y,r19
	st -y,r18
	xcall push_xgsetF00C
	movw R10,R16
	sbiw R28,4
	.dbline -1
	.dbline 78
; }
; 
; /**
;  *  checks that value falls within the min/max range
;  */
; static boolean isValidForIntRange(Int32Constraint *this, int32 val)
; {
	.dbline 79
;    const int32 *limits = (const int32*) this->cdata;
	movw R30,R10
	adiw R30,4
	elpm R10,Z+
	elpm R11,Z
	.dbline 80
;    int32 remainder = (val - limits[0]) % limits[2];  
	movw R16,R10
	xcall elpm32
	ldd R2,y+10
	ldd R3,y+11
	ldd R4,y+12
	ldd R5,y+13
	sub R2,R16
	sbc R3,R17
	sbc R4,R18
	sbc R5,R19
	movw R16,R10
	subi R16,248  ; offset = 8
	sbci R17,255
	xcall elpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	movw R16,R2
	movw R18,R4
	xcall mod32s
	std y+0,R16
	std y+1,R17
	std y+2,R18
	std y+3,R19
	.dbline 81
;    return (val >= limits[0] && val <= limits[1] && remainder == 0);   
	movw R16,R10
	xcall elpm32
	ldd R2,y+10
	ldd R3,y+11
	ldd R4,y+12
	ldd R5,y+13
	cp R2,R16
	cpc R3,R17
	cpc R4,R18
	cpc R5,R19
	brlt L5
X0:
	movw R16,R10
	subi R16,252  ; offset = 4
	sbci R17,255
	xcall elpm32
	ldd R2,y+10
	ldd R3,y+11
	ldd R4,y+12
	ldd R5,y+13
	cp R16,R2
	cpc R17,R3
	cpc R18,R4
	cpc R19,R5
	brlt L5
X1:
	ldi R20,0
	ldi R21,0
	ldi R22,0
	ldi R23,0
	ldd R2,y+0
	ldd R3,y+1
	ldd R4,y+2
	ldd R5,y+3
	cp R2,R20
	cpc R3,R21
	cpc R4,R22
	cpc R5,R23
	brne L5
X2:
	ldi R24,1
	ldi R25,0
	movw R10,R24
	xjmp L6
L5:
	clr R10
	clr R11
L6:
	mov R16,R10
	.dbline -2
L4:
	.dbline 0 ; func end
	adiw R28,4
	xcall pop_xgsetF00C
	adiw R28,2
	ret
	.dbsym l remainder 0 L
	.dbsym r limits 10 pkL
	.dbsym l val 10 L
	.dbsym r this 10 pkS[sInt32Constraint]
	.dbend
	.dbfunc s adjustIntAsValid _adjustIntAsValid fL
;         limits -> R12,R13
;             ix -> R22,R23
;          delta -> R10,R11
;            val -> y+10
;           this -> R20,R21
	.even
_adjustIntAsValid:
	st -y,r19
	st -y,r18
	xcall push_xgsetF03C
	movw R20,R16
	sbiw R28,2
	ldd R10,y+14
	ldd R11,y+15
	.dbline -1
	.dbline 88
; }
; 
; /**
;  *  adjusts int by the specified value (keeping as a valid value)
;  */
; static int32 adjustIntAsValid (Int32Constraint *this, int32 val, int delta)
; {
	.dbline 89
;    const int32 *limits = (const int32*) this->cdata;   
	movw R30,R20
	adiw R30,4
	elpm R12,Z+
	elpm R13,Z
	.dbline 90
;    int ix = getStepsOf (this, val);
	ldd R2,y+10
	ldd R3,y+11
	ldd R4,y+12
	ldd R5,y+13
	std y+0,R4
	std y+1,R5
	movw R18,R2
	movw R16,R20
	xcall _getStepsOf
	movw R22,R16
	.dbline 92
; 
;    if (delta > 0)
	clr R2
	clr R3
	cp R2,R10
	cpc R3,R11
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
	movw R24,R10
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
;   {
	.dbline 103
; 	 ix = getMaxStepsOf (this);
	movw R16,R20
	xcall _getMaxStepsOf
	movw R10,R16
	movw R22,R10
	.dbline 104
;   }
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
	std y+10,R16
	std y+11,R17
	std y+12,R18
	std y+13,R19
	.dbline 112
;    
;    return val;
	ldd R16,y+10
	ldd R17,y+11
	ldd R18,y+12
	ldd R19,y+13
	.dbline -2
L7:
	.dbline 0 ; func end
	adiw R28,2
	xcall pop_xgsetF03C
	adiw R28,2
	ret
	.dbsym r limits 12 pkL
	.dbsym r ix 22 I
	.dbsym r delta 10 I
	.dbsym l val 10 L
	.dbsym r this 20 pkS[sInt32Constraint]
	.dbend
	.dbfunc s writeIntToString _writeIntToString fpc
;           buff -> R10,R11
;            val -> y+8
;           this -> R12,R13
	.even
_writeIntToString:
	st -y,r19
	st -y,r18
	xcall push_xgset003C
	movw R12,R16
	sbiw R28,4
	ldd R10,y+12
	ldd R11,y+13
	.dbline -1
	.dbline 119
; }
; 
; /**
;  *  writes the int to the buffer provided and returns the length
;  */
; static char* writeIntToString(Int32Constraint *this, int32 val, char* buff)
; {
	.dbline 120
;    this = NULL;  // eliminate compiler warning
	clr R12
	clr R13
	.dbline 121
;    csprintf(buff, "%0.2f", val);
	ldd R2,y+8
	ldd R3,y+9
	ldd R4,y+10
	ldd R5,y+11
	std y+0,R2
	std y+1,R3
	std y+2,R4
	std y+3,R5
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
	adiw R28,4
	xcall pop_xgset003C
	adiw R28,2
	ret
	.dbsym r buff 10 pc
	.dbsym l val 8 L
	.dbsym r this 12 pkS[sInt32Constraint]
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
	sbiw R28,2
	.dbline -1
	.dbline 129
; }
; 
; /**
;  *  writes the constraint to the buffer provided and returns the length
;  */
; static uint8 encodeIntRange(Int32Constraint *this, char* buff)
; {
	.dbline 131
;    int ix;
;    int clen = INT32_PARAM_SIZE * this->length;
	movw R30,R10
	adiw R30,2
	elpm R20,Z+
	elpm R21,Z
	lsl R20
	rol R21
	lsl R20
	rol R21
	.dbline 132
;    const int32 *limits = (const int32*) this->cdata;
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
;    {
	.dbline 138
;       writeUlong(limits[ix], &buff[2 + INT32_PARAM_SIZE * ix]);
	movw R2,R22
	lsl R2
	rol R3
	lsl R2
	rol R3
	movw R24,R2
	add R24,R12
	adc R25,R13
	adiw R24,2
	std y+1,R25
	std y+0,R24
	movw R16,R2
	add R16,R14
	adc R17,R15
	xcall elpm32
	xcall _writeUlong
	.dbline 139
;    }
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
	.dbline 141
; 
;    return 2 + clen;
	mov R16,R20
	subi R16,254  ; offset = 2
	sbci R17,255
	.dbline -2
L18:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF0FC
	.dbsym r clen 20 I
	.dbsym r limits 14 pkL
	.dbsym r ix 22 I
	.dbsym r buff 12 pc
	.dbsym r this 10 pkS[sInt32Constraint]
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
	.dbline 149
; }
; 
; /**
;  *  writes part of the constraint to the buffer provided and returns the length
;  */
; static uint8 encodeIntRangePart(Int32Constraint *this, uint16 *frag,
;                                 char* buff, uint16 maxlen)
; {
	.dbline 150
;    int bytesNeeded = 2 + INT32_PARAM_SIZE * this->length; 
	movw R30,R20
	adiw R30,2
	elpm R22,Z+
	elpm R23,Z
	lsl R22
	rol R23
	lsl R22
	rol R23
	subi R22,254  ; offset = 2
	sbci R23,255
	.dbline 151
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
	.dbline 152
;    {
	.dbline 153
;       return encodeIntRange(this, buff);
	ldd R18,y+6
	ldd R19,y+7
	movw R16,R20
	xcall _encodeIntRange
	xjmp L23
L24:
	.dbline 156
;    }
;    else
;    {
	.dbline 157
;       *frag = 0;
	clr R2
	clr R3
	movw R30,R10
	std z+1,R3
	std z+0,R2
	.dbline 158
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
	.dbsym r this 20 pkS[sInt32Constraint]
	.dbend
	.area lit(rom, con, rel)
_int32RangeStepType::
	.byte 5
	.word PL_isValidForIntRange
	.word PL_writeIntToString
	.word PL_adjustIntAsValid
	.word PL_encodeIntRange
	.dbsym e int32RangeStepType _int32RangeStepType kS[sInt32ConstraintType]
L17:
	.byte 37,48,46,50,'f,0
;    }
; }
; 
; /**
;  *  create an instance of this type for use by all instances of IntRange.
;  */
; Int32ConstraintType int32RangeStepType =
; {
;    RANGE_STEP_CONSTRAINT,  // what type of constraint is it
;    isValidForIntRange,     // test if value is OK
;    writeIntToString,       // write formatted value as a string
;    adjustIntAsValid,       // adjust value up or down
;    encodeIntRange          // encode the constraint to a buffer
; };
	.area  func_lit
PL_encodeIntRange:	.word `_encodeIntRange
PL_adjustIntAsValid:	.word `_adjustIntAsValid
PL_writeIntToString:	.word `_writeIntToString
PL_isValidForIntRange:	.word `_isValidForIntRange
