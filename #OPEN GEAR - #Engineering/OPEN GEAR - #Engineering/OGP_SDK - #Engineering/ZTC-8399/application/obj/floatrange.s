	.module floatrange.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\zeuslib\params\floatrange.c
	.dbfunc s isValidForFloatRange _isValidForFloatRange fc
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
_isValidForFloatRange:
	st -y,r19
	st -y,r18
	st -y,R20
	st -y,R21
	movw R20,R16
	.dbline -1
	.dbline 57
; // Filename: floatrange.c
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
; #include "params/floatrange.h"
; #include "params/paramdef.h"
; 
; /**
;  *  checks that value falls within the min/max range
;  */
; static boolean isValidForFloatRange(FloatConstraint *this, float val)
; {
	.dbline 58
;    const float *limits = (const float*) this->cdata;
	movw R30,R20
	adiw R30,4
	elpm R20,Z+
	elpm R21,Z
	.dbline 59
;    return (val >= limits[0] && val <= limits[1]);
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
	xcall fpcmp2
	brlt L2
X0:
	movw R24,R28
	adiw R24,2
	movw R16,R20
	subi R16,252  ; offset = 4
	sbci R17,255
	xcall elpm32
	st -y,R25
	st -y,R24
	xcall fpcmp1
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
	adiw R28,2
	ret
	.dbsym r limits 20 pkD
	.dbsym l val 2 D
	.dbsym r this 20 pkS[sFloatConstraint]
	.dbend
	.dbfunc s adjustFloatInRange _adjustFloatInRange fD
;         limits -> R20,R21
;          delta -> y+8
;            val -> y+4
;      precision -> R10
;           this -> R20,R21
	.even
_adjustFloatInRange:
	xcall push_xgset300C
	mov R10,R18
	movw R20,R16
	.dbline -1
	.dbline 67
; }
; 
; /**
;  *  adjusts value by the specified amount, keeping it within the range
;  */
; static float adjustFloatInRange(FloatConstraint *this, uint8 precision,
;                                 float val, int delta)
; {
	.dbline 68
;    const float *limits = (const float*) this->cdata;
	movw R30,R20
	adiw R30,4
	elpm R20,Z+
	elpm R21,Z
	.dbline 70
; 
;    val += delta / exp10f(precision);
	mov R16,R10
	clr R17
	xcall int2fp
	xcall _exp10f
	movw R2,R16
	movw R4,R18
	ldd R6,y+4
	ldd R7,y+5
	ldd R8,y+6
	ldd R9,y+7
	ldd R16,y+8
	ldd R17,y+9
	xcall int2fp
	st -y,R5
	st -y,R4
	st -y,R3
	st -y,R2
	xcall fpdiv2x
	movw R16,R6
	movw R18,R8
	xcall fpadd2
	std y+4,R16
	std y+5,R17
	std y+6,R18
	std y+7,R19
	.dbline 72
; 
;    if (val > limits[1])
	movw R24,R28
	adiw R24,4
	movw R16,R20
	subi R16,252  ; offset = 4
	sbci R17,255
	xcall elpm32
	st -y,R25
	st -y,R24
	xcall fpcmp1
	brge L5
X2:
	.dbline 73
;       val = limits[1];
	movw R16,R20
	subi R16,252  ; offset = 4
	sbci R17,255
	xcall elpm32
	std y+4,R16
	std y+5,R17
	std y+6,R18
	std y+7,R19
	xjmp L6
L5:
	.dbline 74
;    else if (val < limits[0])
	ldd R2,y+4
	ldd R3,y+5
	ldd R4,y+6
	ldd R5,y+7
	movw R16,R20
	xcall elpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	movw R16,R2
	movw R18,R4
	xcall fpcmp2
	brge L7
X3:
	.dbline 75
;       val = limits[0];
	movw R16,R20
	xcall elpm32
	std y+4,R16
	std y+5,R17
	std y+6,R18
	std y+7,R19
L7:
L6:
	.dbline 77
; 
;    return val;
	ldd R16,y+4
	ldd R17,y+5
	ldd R18,y+6
	ldd R19,y+7
	.dbline -2
L4:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r limits 20 pkD
	.dbsym l delta 8 I
	.dbsym l val 4 D
	.dbsym r precision 10 c
	.dbsym r this 20 pkS[sFloatConstraint]
	.dbend
	.dbfunc s writeFloatToString _writeFloatToString fpc
;            fmt -> y+12
;     multiple_f -> y+8
;      dispVal_f -> y+4
;         limits -> R20,R21
;           buff -> R10,R11
;      precision -> R12
;            val -> y+26
;           this -> R22,R23
	.even
_writeFloatToString:
	st -y,r19
	st -y,r18
	xcall push_xgsetF03C
	movw R22,R16
	sbiw R28,18
	ldd R12,y+30
	ldd R10,y+32
	ldd R11,y+33
	.dbline -1
	.dbline 85
; }
; 
; /**
;  *  writes the formatted value to the buffer provided 
;  */
; static char* writeFloatToString(FloatConstraint *this, float val,
;                                 uint8 precision, char* buff)
; {
	.dbline 86
;    const float *limits = (const float*) this->cdata;
	movw R30,R22
	adiw R30,4
	elpm R20,Z+
	elpm R21,Z
	.dbline 92
;    // (realValue / dispValue)
;    float multiple_f;
;    char  fmt[6];
;    float dispVal_f;
;    
;    if (4 > this->length)
	movw R30,R22
	adiw R30,2
	elpm R2,Z+
	elpm R3,Z
	ldi R24,4
	ldi R25,0
	cp R2,R24
	cpc R3,R25
	brge L10
X4:
	.dbline 93
;    {
	.dbline 95
;       // No display value in the constraint
;       csprintf(buff, "%.2f", val);
	ldd R2,y+26
	ldd R3,y+27
	ldd R4,y+28
	ldd R5,y+29
	std y+0,R2
	std y+1,R3
	std y+2,R4
	std y+3,R5
	ldi R18,<L12
	ldi R19,>L12
	movw R16,R10
	xcall _csprintf
	.dbline 96
;    }
	xjmp L11
L10:
	.dbline 98
;    else
;    {
	.dbline 99
;       multiple_f = (limits[1] - limits[0]) / (limits[3] - limits[2]);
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
	subi R16,244  ; offset = 12
	sbci R17,255
	xcall elpm32
	movw R6,R16
	movw R8,R18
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
	xcall fpsub2x
	movw R16,R2
	movw R18,R4
	xcall fpdiv2
	std y+8,R16
	std y+9,R17
	std y+10,R18
	std y+11,R19
	.dbline 101
;       // Figure out the precision
;       if ( 1. < multiple_f)
	ldi R16,<L15
	ldi R17,>L15
	xcall elpm32
	movw R24,R28
	adiw R24,8
	st -y,R25
	st -y,R24
	xcall fpcmp1
	brge L13
X5:
	.dbline 102
;          precision +=  ceilf(log10f(multiple_f));
	ldd R16,y+8
	ldd R17,y+9
	ldd R18,y+10
	ldd R19,y+11
	xcall _log10f
	xcall _ceilf
	movw R2,R16
	movw R4,R18
	mov R16,R12
	clr R17
	xcall int2fp
	st -y,R5
	st -y,R4
	st -y,R3
	st -y,R2
	xcall fpadd2
	xcall fpint
	mov R12,R16
L13:
	.dbline 103
;       csprintf(fmt, "%%#.%df", precision);
	mov R2,R12
	clr R3
	std y+1,R3
	std y+0,R2
	ldi R18,<L16
	ldi R19,>L16
	movw R16,R28
	subi R16,244  ; offset = 12
	sbci R17,255
	xcall _csprintf
	.dbline 106
;       
;       // Calculate the display value
;       dispVal_f = limits[2] + (val - limits[0]) / multiple_f;
	movw R16,R20
	subi R16,248  ; offset = 8
	sbci R17,255
	xcall elpm32
	movw R2,R16
	movw R4,R18
	ldd R6,y+26
	ldd R7,y+27
	ldd R8,y+28
	ldd R9,y+29
	movw R16,R20
	xcall elpm32
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	movw R16,R6
	movw R18,R8
	xcall fpsub2
	movw R24,R28
	adiw R24,8
	st -y,R25
	st -y,R24
	xcall fpdiv1x
	movw R16,R2
	movw R18,R4
	xcall fpadd2
	std y+4,R16
	std y+5,R17
	std y+6,R18
	std y+7,R19
	.dbline 107
;       dispVal_f = fround(dispVal_f * exp10f(precision)) / exp10f(precision);
	mov R16,R12
	clr R17
	xcall int2fp
	xcall _exp10f
	movw R2,R16
	movw R4,R18
	ldd R16,y+4
	ldd R17,y+5
	ldd R18,y+6
	ldd R19,y+7
	st -y,R5
	st -y,R4
	st -y,R3
	st -y,R2
	xcall fpmule2
	xcall _froundf
	movw R2,R16
	movw R4,R18
	mov R16,R12
	clr R17
	xcall int2fp
	push R2
	push R3
	push R4
	push R5
	xcall _exp10f
	pop R5
	pop R4
	pop R3
	pop R2
	st -y,R19
	st -y,R18
	st -y,R17
	st -y,R16
	movw R16,R2
	movw R18,R4
	xcall fpdiv2
	std y+4,R16
	std y+5,R17
	std y+6,R18
	std y+7,R19
	.dbline 108
;       sprintf(buff, fmt, dispVal_f);
	ldd R2,y+4
	ldd R3,y+5
	ldd R4,y+6
	ldd R5,y+7
	std y+0,R2
	std y+1,R3
	std y+2,R4
	std y+3,R5
	movw R18,R28
	subi R18,244  ; offset = 12
	sbci R19,255
	movw R16,R10
	xcall _sprintf
	.dbline 109
;    }
L11:
	.dbline 110
;    return buff;
	movw R16,R10
	.dbline -2
L9:
	.dbline 0 ; func end
	adiw R28,18
	xcall pop_xgsetF03C
	adiw R28,2
	ret
	.dbsym l fmt 12 A[6:6]c
	.dbsym l multiple_f 8 D
	.dbsym l dispVal_f 4 D
	.dbsym r limits 20 pkD
	.dbsym r buff 10 pc
	.dbsym r precision 12 c
	.dbsym l val 26 D
	.dbsym r this 22 pkS[sFloatConstraint]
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
	.dbline 117
; }
; 
; /**
;  *  encodes the constraint to the buffer provided and returns the length
;  */
; static uint8 encodeFloatRange(FloatConstraint *this, char* buff)
; {
	.dbline 119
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
	.dbline 120
;    const float *limits = (const float*) this->cdata;
	movw R30,R10
	adiw R30,4
	elpm R14,Z+
	elpm R15,Z
	.dbline 122
; 
;    buff[0] = RANGE_CONSTRAINT;
	ldi R24,1
	movw R30,R12
	std z+0,R24
	.dbline 123
;    buff[1] = clen;
	std z+1,R20
	.dbline 124
;    for (ix = 0; ix < this->length; ix++)
	clr R22
	clr R23
	xjmp L21
L18:
	.dbline 125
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
L19:
	.dbline 124
	subi R22,255  ; offset = 1
	sbci R23,255
L21:
	.dbline 124
	movw R30,R10
	adiw R30,2
	elpm R2,Z+
	elpm R3,Z
	cp R22,R2
	cpc R23,R3
	brlt L18
X6:
	.dbline 127
; 
;    return 2 + clen;
	mov R16,R20
	subi R16,254  ; offset = 2
	sbci R17,255
	.dbline -2
L17:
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
_floatRangeType::
	.byte 1
	.word PL_isValidForFloatRange
	.word PL_writeFloatToString
	.word PL_adjustFloatInRange
	.word PL_encodeFloatRange
	.dbsym e floatRangeType _floatRangeType kS[sFloatConstraintType]
L16:
	.byte 37,37,35,46,37,'d,'f,0
L15:
	.word 0x0,0x3f80
L12:
	.byte 37,46,50,'f,0
; }
; 
; /**
;  *  create an instance of this type for use by all instances of FloatRange.
;  */
; FloatConstraintType floatRangeType =
; {
;    RANGE_CONSTRAINT,       // what type of constraint is it
;    isValidForFloatRange,   // test if value is OK
;    writeFloatToString,     // write formatted value as a string
;    adjustFloatInRange,     // adjust value up or down
;    encodeFloatRange        // encode the constraint to a buffer
; };
; 
	.area  func_lit
PL_encodeFloatRange:	.word `_encodeFloatRange
PL_adjustFloatInRange:	.word `_adjustFloatInRange
PL_writeFloatToString:	.word `_writeFloatToString
PL_isValidForFloatRange:	.word `_isValidForFloatRange
