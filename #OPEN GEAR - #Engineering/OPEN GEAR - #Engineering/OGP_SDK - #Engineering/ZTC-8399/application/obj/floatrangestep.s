	.module floatrangestep.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\zeuslib\params\floatrangestep.c
	.dbfunc s getStepsOf _getStepsOf fI
	.dbstruct 0 9 sFloatConstraintType
	.dbfield 0 type c
	.dbfield 1 isValid pfc
	.dbfield 3 toString pfpc
	.dbfield 5 adjust pfD
	.dbfield 7 encode pfc
	.dbend
	.dbstruct 0 6 sFloatConstraint
	.dbfield 0 impl pkS[sFloatConstraintType]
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
	.dbline 59
; // Filename: floatrangestep.c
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
; // $Revision: 1.1 $ $Date: 2009/05/08 16:00:56 $                            
; //                                                                          
; // Description:
; //      Float range constraint.
; 
;  
; #include <math.h>
; #include <stdio.h>
; #include <string.h>
; 
; #include "common/binio.h"
; #include "common/checkarg.h"
; #include "params/floatrangestep.h"
; #include "params/paramdef.h"
; 
; /**
;  *  find position of value in the range in steps
;  *  constraint data: 0 - min, 1 - max, 2 - step size 
;  */
; static int getStepsOf(FloatConstraint *this, float val)
; {
	.dbline 60
;    const float *limits = (const float*) this->cdata;
	movw R30,R20
	adiw R30,4
	elpm R20,Z+
	elpm R21,Z
	.dbline 61
;    return (int)((val - limits[0]) / limits[2]);    
	ldd R2,y+2
	ldd R3,y+3
	ldd R4,y+4
	ldd R5,y+5
	movw R16,R20
	xcall elpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	movw R16,R2
	movw R18,R4
	xcall fpsub2
	movw R2,R16
	movw R4,R18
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
	xcall fpdiv2
	xcall fpint
	.dbline -2
L1:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	adiw R28,2
	ret
	.dbsym r limits 20 pkD
	.dbsym l val 2 D
	.dbsym r this 20 pkS[sFloatConstraint]
	.dbend
	.dbfunc s getValueOf _getValueOf fD
;         limits -> R20,R21
;          steps -> R10,R11
;           this -> R20,R21
	.even
_getValueOf:
	xcall push_xgset300C
	movw R10,R18
	movw R20,R16
	.dbline -1
	.dbline 65
; }
; 
; static float getValueOf (FloatConstraint *this, int steps)
; {
	.dbline 66
;    const float *limits = (const float*) this->cdata;
	movw R30,R20
	adiw R30,4
	elpm R20,Z+
	elpm R21,Z
	.dbline 67
;    return limits[0] + limits[2] * steps;    
	movw R16,R20
	xcall elpm32
	movw R2,R16
	movw R4,R18
	movw R16,R20
	subi R16,248  ; offset = 8
	sbci R17,255
	xcall elpm32
	movw R6,R16
	movw R8,R18
	movw R16,R10
	xcall int2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	movw R16,R6
	movw R18,R8
	xcall fpmule2x
	movw R16,R2
	movw R18,R4
	xcall fpadd2
	.dbline -2
L2:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r limits 20 pkD
	.dbsym r steps 10 I
	.dbsym r this 20 pkS[sFloatConstraint]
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
	.dbline 71
; }
; 
; static int getMaxStepsOf (FloatConstraint *this)
; {
	.dbline 72
;    const float *limits = (const float*) this->cdata;
	movw R30,R20
	adiw R30,4
	elpm R20,Z+
	elpm R21,Z
	.dbline 73
;    return (int)((limits[1] - limits[0]) / limits[2]);
	movw R16,R20
	subi R16,252  ; offset = 4
	sbci R17,255
	xcall elpm32
	movw R2,R16
	movw R4,R18
	movw R16,R20
	xcall elpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	movw R16,R2
	movw R18,R4
	xcall fpsub2
	movw R2,R16
	movw R4,R18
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
	xcall fpdiv2
	xcall fpint
	.dbline -2
L3:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r limits 20 pkD
	.dbsym r this 20 pkS[sFloatConstraint]
	.dbend
	.dbfunc s isValidForFloatRange _isValidForFloatRange fc
;     validValue -> y+4
;       quotient -> y+0
;         limits -> R20,R21
;            val -> y+10
;           this -> R20,R21
	.even
_isValidForFloatRange:
	st -y,r19
	st -y,r18
	st -y,R20
	st -y,R21
	movw R20,R16
	sbiw R28,8
	.dbline -1
	.dbline 81
; }
; 
; 
; /**
;  *  checks that value falls within the min/max range
;  */
; static boolean isValidForFloatRange(FloatConstraint *this, float val)
; {
	.dbline 82
;    const float *limits = (const float*) this->cdata;
	movw R30,R20
	adiw R30,4
	elpm R20,Z+
	elpm R21,Z
	.dbline 84
;    
;    volatile int32 quotient = (int32)((val - limits[0]) / limits[2]);   
	ldd R2,y+10
	ldd R3,y+11
	ldd R4,y+12
	ldd R5,y+13
	movw R16,R20
	xcall elpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	movw R16,R2
	movw R18,R4
	xcall fpsub2
	movw R2,R16
	movw R4,R18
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
	xcall fpdiv2
	xcall fpint
	std y+0,R16
	std y+1,R17
	std y+2,R18
	std y+3,R19
	.dbline 85
;    float validValue = limits[2] * quotient + limits[0];
	movw R16,R20
	subi R16,248  ; offset = 8
	sbci R17,255
	xcall elpm32
	movw R2,R16
	movw R4,R18
	ldd R16,y+0
	ldd R17,y+1
	ldd R18,y+2
	ldd R19,y+3
	xcall long2fp
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	movw R16,R2
	movw R18,R4
	xcall fpmule2
	movw R2,R16
	movw R4,R18
	movw R16,R20
	xcall elpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	movw R16,R2
	movw R18,R4
	xcall fpadd2
	std y+4,R16
	std y+5,R17
	std y+6,R18
	std y+7,R19
	.dbline 86
;    return (val >= limits[0] && val <= limits[1] && val == validValue);
	ldd R2,y+10
	ldd R3,y+11
	ldd R4,y+12
	ldd R5,y+13
	movw R16,R20
	xcall elpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	movw R16,R2
	movw R18,R4
	xcall fpcmp2
	brlt L5
X0:
	movw R24,R28
	adiw R24,10
	movw R16,R20
	subi R16,252  ; offset = 4
	sbci R17,255
	xcall elpm32
	st -y,R25
	st -y,R24
	xcall fpcmp1
	brlt L5
X1:
	ldd R16,y+10
	ldd R17,y+11
	ldd R18,y+12
	ldd R19,y+13
	movw R24,R28
	adiw R24,4
	st -y,R25
	st -y,R24
	xcall fpcmp1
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
	adiw R28,8
	ld R21,y+
	ld R20,y+
	adiw R28,2
	ret
	.dbsym l validValue 4 D
	.dbsym l quotient 0 L
	.dbsym r limits 20 pkD
	.dbsym l val 10 D
	.dbsym r this 20 pkS[sFloatConstraint]
	.dbend
	.dbfunc s adjustFloatAsValid _adjustFloatAsValid fD
;         limits -> R14,R15
;             ix -> R22,R23
;          delta -> R10,R11
;            val -> y+12
;      precision -> R12
;           this -> R20,R21
	.even
_adjustFloatAsValid:
	xcall push_xgsetF0FC
	mov R12,R18
	movw R20,R16
	sbiw R28,2
	ldd R10,y+16
	ldd R11,y+17
	.dbline -1
	.dbline 94
; }
; 
; /**
;  *  adjusts value by the specified amount, keeping it as a valid value
;  */
; static float adjustFloatAsValid(FloatConstraint *this, uint8 precision,
;                                 float val, int delta)
; {
	.dbline 95
;    const float *limits = (const float*) this->cdata;
	movw R30,R20
	adiw R30,4
	elpm R14,Z+
	elpm R15,Z
	.dbline 96
;    int ix = getStepsOf (this, val);
	ldd R2,y+12
	ldd R3,y+13
	ldd R4,y+14
	ldd R5,y+15
	std y+0,R4
	std y+1,R5
	movw R18,R2
	movw R16,R20
	xcall _getStepsOf
	movw R22,R16
	.dbline 98
;    // avoid warning
;    flagUnusedArgument(precision);
	mov R16,R12
	clr R17
	xcall _flagUnusedArgument
	.dbline 101
;    
;    // prevent warning
;    precision = 0;
	clr R12
	.dbline 103
;    
;    if (delta > 0)
	clr R2
	clr R3
	cp R2,R10
	cpc R3,R11
	brge L8
X3:
	.dbline 104
;    {
	.dbline 105
;       ix ++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 106
;    }
	xjmp L9
L8:
	.dbline 107
;    else if (delta < 0)
	movw R24,R10
	cpi R24,0
	ldi R30,0
	cpc R25,R30
	brge L10
X4:
	.dbline 108
;    {
	.dbline 109
;       ix --;
	subi R22,1
	sbci R23,0
	.dbline 110
;    }
L10:
L9:
	.dbline 112
;    
;    if (ix > getMaxStepsOf (this))
	movw R16,R20
	xcall _getMaxStepsOf
	cp R16,R22
	cpc R17,R23
	brge L12
X5:
	.dbline 113
;    {  
	.dbline 114
; 	 ix = getMaxStepsOf (this);
	movw R16,R20
	xcall _getMaxStepsOf
	movw R10,R16
	movw R22,R10
	.dbline 115
;    }
	xjmp L13
L12:
	.dbline 116
;    else if (ix < 0)
	cpi R22,0
	ldi R30,0
	cpc R23,R30
	brge L14
X6:
	.dbline 117
;    {
	.dbline 118
;      ix = 0;
	clr R22
	clr R23
	.dbline 119
;    }
L14:
L13:
	.dbline 121
;    
;    val = getValueOf(this, ix);
	movw R18,R22
	movw R16,R20
	xcall _getValueOf
	std y+12,R16
	std y+13,R17
	std y+14,R18
	std y+15,R19
	.dbline 123
;    
;    return val;
	ldd R16,y+12
	ldd R17,y+13
	ldd R18,y+14
	ldd R19,y+15
	.dbline -2
L7:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF0FC
	.dbsym r limits 14 pkD
	.dbsym r ix 22 I
	.dbsym r delta 10 I
	.dbsym l val 12 D
	.dbsym r precision 12 c
	.dbsym r this 20 pkS[sFloatConstraint]
	.dbend
	.dbfunc s writeFloatToString _writeFloatToString fpc
;         limits -> R12,R13
;            fmt -> y+4
;           buff -> R10,R11
;      precision -> y+20
;            val -> y+16
;           this -> R20,R21
	.even
_writeFloatToString:
	st -y,r19
	st -y,r18
	xcall push_xgset303C
	movw R20,R16
	sbiw R28,10
	ldd R10,y+22
	ldd R11,y+23
	.dbline -1
	.dbline 131
; }
; 
; /**
;  *  writes the formatted value to the buffer provided 
;  */
; static char* writeFloatToString(FloatConstraint *this, float val,
;                                 uint8 precision, char* buff)
; {
	.dbline 132
;    const float *limits = (const float*) this->cdata;
	movw R30,R20
	adiw R30,4
	elpm R12,Z+
	elpm R13,Z
	.dbline 136
; 
;    char  fmt[6];
;    
;    csprintf(fmt, "%%#.%df", precision);
	ldd R2,y+20
	clr R3
	std y+1,R3
	std y+0,R2
	ldi R18,<L17
	ldi R19,>L17
	movw R16,R28
	subi R16,252  ; offset = 4
	sbci R17,255
	xcall _csprintf
	.dbline 137
;    sprintf(buff, fmt, val);   
	ldd R2,y+16
	ldd R3,y+17
	ldd R4,y+18
	ldd R5,y+19
	std y+0,R2
	std y+1,R3
	std y+2,R4
	std y+3,R5
	movw R18,R28
	subi R18,252  ; offset = 4
	sbci R19,255
	movw R16,R10
	xcall _sprintf
	.dbline 138
;    return buff;
	movw R16,R10
	.dbline -2
L16:
	.dbline 0 ; func end
	adiw R28,10
	xcall pop_xgset303C
	adiw R28,2
	ret
	.dbsym r limits 12 pkD
	.dbsym l fmt 4 A[6:6]c
	.dbsym r buff 10 pc
	.dbsym l precision 20 c
	.dbsym l val 16 D
	.dbsym r this 20 pkS[sFloatConstraint]
	.dbend
	.dbfunc s encodeFloatRange _encodeFloatRange fc
;           clen -> R20,R21
;         limits -> R14,R15
;             ix -> R22,R23
;           buff -> R12,R13
;           this -> R10,R11
	.even
_encodeFloatRange:
	xcall push_xgsetF0FC
	movw R12,R18
	movw R10,R16
	sbiw R28,2
	.dbline -1
	.dbline 145
; }
; 
; /**
;  *  encodes the constraint to the buffer provided and returns the length
;  */
; static uint8 encodeFloatRange(FloatConstraint *this, char* buff)
; {
	.dbline 147
;    int ix;
;    int clen = FLOAT_PARAM_SIZE * this->length;
	movw R30,R10
	adiw R30,2
	elpm R20,Z+
	elpm R21,Z
	lsl R20
	rol R21
	lsl R20
	rol R21
	.dbline 148
;    const float *limits = (const float*) this->cdata;
	movw R30,R10
	adiw R30,4
	elpm R14,Z+
	elpm R15,Z
	.dbline 150
; 
;    buff[0] = RANGE_STEP_CONSTRAINT;
	ldi R24,5
	movw R30,R12
	std z+0,R24
	.dbline 151
;    buff[1] = clen;
	std z+1,R20
	.dbline 152
;    for (ix = 0; ix < this->length; ix++)
	clr R22
	clr R23
	xjmp L22
L19:
	.dbline 153
;       writeFloat(limits[ix], &buff[2 + FLOAT_PARAM_SIZE * ix]);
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
	xcall _writeFloat
L20:
	.dbline 152
	subi R22,255  ; offset = 1
	sbci R23,255
L22:
	.dbline 152
	movw R30,R10
	adiw R30,2
	elpm R2,Z+
	elpm R3,Z
	cp R22,R2
	cpc R23,R3
	brlt L19
X7:
	.dbline 155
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
	.dbsym r limits 14 pkD
	.dbsym r ix 22 I
	.dbsym r buff 12 pc
	.dbsym r this 10 pkS[sFloatConstraint]
	.dbend
	.area lit(rom, con, rel)
_floatRangeStepType::
	.byte 5
	.word PL_isValidForFloatRange
	.word PL_writeFloatToString
	.word PL_adjustFloatAsValid
	.word PL_encodeFloatRange
	.dbsym e floatRangeStepType _floatRangeStepType kS[sFloatConstraintType]
L17:
	.byte 37,37,35,46,37,'d,'f,0
; }
; 
; /**
;  *  create an instance of this type for use by all instances of FloatRange.
;  */
; FloatConstraintType floatRangeStepType =
; {
;    RANGE_STEP_CONSTRAINT,  // what type of constraint is it
;    isValidForFloatRange,   // test if value is OK
;    writeFloatToString,     // write formatted value as a string
;    adjustFloatAsValid,     // adjust value up or down
;    encodeFloatRange        // encode the constraint to a buffer
; };
; 
	.area  func_lit
PL_encodeFloatRange:	.word `_encodeFloatRange
PL_adjustFloatAsValid:	.word `_adjustFloatAsValid
PL_writeFloatToString:	.word `_writeFloatToString
PL_isValidForFloatRange:	.word `_isValidForFloatRange
