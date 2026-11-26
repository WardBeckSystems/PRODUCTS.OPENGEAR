	.module intchoice.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\params\intchoice.c
	.dbfunc s findIndexOf _findIndexOf fI
	.dbstruct 0 4 .1
	.dbfield 0 value I
	.dbfield 2 name pkc
	.dbend
;             ix -> R20,R21
;      numChoice -> y+2
;        choices -> R18,R19
;            val -> R16,R17
	.even
_findIndexOf:
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 57
; // Filename: intchoice.c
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
; //      Integer choice constraint.
; 
;  
; #include <stdio.h>
; #include <string.h>
; 
; #include "common/binio.h"
; #include "params/intchoice.h"
; #include "params/paramdef.h"
; 
; /**
;  *  find index of value in an array of ints
;  *  returns -1 if not found
;  */
; static int findIndexOf(int val, const NamedChoice *choices, int numChoice)
; {
	.dbline 59
;    int ix;
;    for (ix = 0; ix < numChoice; ix++)
	clr R20
	clr R21
	xjmp L6
L3:
	.dbline 60
;    {
	.dbline 61
;       if (val == choices[ix].value)
	movw R30,R20
	lsl R30
	rol R31
	lsl R30
	rol R31
	add R30,R18
	adc R31,R19
	elpm R2,Z+
	elpm R3,Z
	cp R16,R2
	cpc R17,R3
	brne L7
X0:
	.dbline 62
;          return ix;
	movw R16,R20
	xjmp L2
L7:
	.dbline 63
;    }
L4:
	.dbline 59
	subi R20,255  ; offset = 1
	sbci R21,255
L6:
	.dbline 59
	ldd R0,y+2
	ldd R1,y+3
	cp R20,R0
	cpc R21,R1
	brlt L3
X1:
	.dbline 64
;    return -1;
	ldi R16,-1
	ldi R17,-1
	.dbline -2
L2:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r ix 20 I
	.dbsym l numChoice 2 I
	.dbsym r choices 18 pkS[.1]
	.dbsym r val 16 I
	.dbend
	.dbfunc s isValidForIntChoice _isValidForIntChoice fc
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
;          found -> R20,R21
;        choices -> R12,R13
;            val -> R10,R11
;           this -> R20,R21
	.even
_isValidForIntChoice:
	xcall push_xgset303C
	movw R10,R18
	movw R20,R16
	sbiw R28,2
	.dbline -1
	.dbline 71
; }
; 
; /**
;  *  checks that value falls within the min/max range
;  */
; static boolean isValidForIntChoice(IntConstraint *this, int val)
; {
	.dbline 72
;    const NamedChoice *choices = (const NamedChoice*) this->cdata; 
	movw R30,R20
	adiw R30,4
	elpm R12,Z+
	elpm R13,Z
	.dbline 73
;    int found = findIndexOf(val, choices, this->length);
	movw R30,R20
	adiw R30,2
	elpm R2,Z+
	elpm R3,Z
	std y+1,R3
	std y+0,R2
	movw R18,R12
	movw R16,R10
	xcall _findIndexOf
	movw R20,R16
	.dbline 74
;    return (found >= 0);
	cpi R16,0
	ldi R30,0
	cpc R17,R30
	brlt L10
X2:
	ldi R20,1
	ldi R21,0
	xjmp L11
L10:
	clr R20
	clr R21
L11:
	mov R16,R20
	.dbline -2
L9:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgset303C
	.dbsym r found 20 I
	.dbsym r choices 12 pkS[.1]
	.dbsym r val 10 I
	.dbsym r this 20 pkS[sIntConstraint]
	.dbend
	.dbfunc s adjustIntForChoice _adjustIntForChoice fI
;        choices -> R10,R11
;      numChoice -> R22,R23
;          found -> R20,R21
;          delta -> R12,R13
;            val -> R14,R15
;           this -> R20,R21
	.even
_adjustIntForChoice:
	xcall push_xgsetF0FC
	movw R14,R18
	movw R20,R16
	sbiw R28,2
	ldd R12,y+12
	ldd R13,y+13
	.dbline -1
	.dbline 81
; }
; 
; /**
;  *  adjusts int by the specified value (keeping as valid choice)
;  */
; static int adjustIntForChoice(IntConstraint *this, int val, int delta)
; {
	.dbline 82
;    const NamedChoice *choices = (const NamedChoice*) this->cdata; 
	movw R30,R20
	adiw R30,4
	elpm R10,Z+
	elpm R11,Z
	.dbline 83
;    int numChoice = this->length;
	movw R30,R20
	adiw R30,2
	elpm R22,Z+
	elpm R23,Z
	.dbline 84
;    int found = findIndexOf(val, choices, numChoice);
	std y+1,R23
	std y+0,R22
	movw R18,R10
	movw R16,R14
	xcall _findIndexOf
	movw R20,R16
	.dbline 86
; 
;    if (delta > 0)
	clr R2
	clr R3
	cp R2,R12
	cpc R3,R13
	brge L13
X3:
	.dbline 87
;       found++;
	subi R20,255  ; offset = 1
	sbci R21,255
	xjmp L14
L13:
	.dbline 88
;    else if (delta < 0)
	movw R24,R12
	cpi R24,0
	ldi R30,0
	cpc R25,R30
	brge L15
X4:
	.dbline 89
;       found--;
	subi R20,1
	sbci R21,0
L15:
L14:
	.dbline 92
; 
;    // if we go past the end, wrap
;    if (found >= numChoice)
	cp R20,R22
	cpc R21,R23
	brlt L17
X5:
	.dbline 93
;       found = 0;
	clr R20
	clr R21
L17:
	.dbline 95
; 
;    if (found < 0)
	cpi R20,0
	ldi R30,0
	cpc R21,R30
	brge L19
X6:
	.dbline 96
;       found = numChoice - 1;
	movw R20,R22
	subi R20,1
	sbci R21,0
L19:
	.dbline 98
; 
;    return choices[found].value;
	movw R30,R20
	lsl R30
	rol R31
	lsl R30
	rol R31
	add R30,R10
	adc R31,R11
	elpm R16,Z+
	elpm R17,Z
	.dbline -2
L12:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF0FC
	.dbsym r choices 10 pkS[.1]
	.dbsym r numChoice 22 I
	.dbsym r found 20 I
	.dbsym r delta 12 I
	.dbsym r val 14 I
	.dbsym r this 20 pkS[sIntConstraint]
	.dbend
	.dbfunc s writeChoiceToString _writeChoiceToString fpc
;      numChoice -> R20,R21
;          found -> R20,R21
;        choices -> R12,R13
;           buff -> R10,R11
;            val -> R14,R15
;           this -> R20,R21
	.even
_writeChoiceToString:
	xcall push_xgset30FC
	movw R14,R18
	movw R20,R16
	sbiw R28,2
	ldd R10,y+10
	ldd R11,y+11
	.dbline -1
	.dbline 105
; }
; 
; /**
;  *  writes the int to the buffer provided and returns the length
;  */
; static char* writeChoiceToString(IntConstraint *this, int val, char* buff)
; {
	.dbline 106
;    const NamedChoice *choices = (const NamedChoice*) this->cdata; 
	movw R30,R20
	adiw R30,4
	elpm R12,Z+
	elpm R13,Z
	.dbline 107
;    int numChoice = this->length;
	movw R30,R20
	adiw R30,2
	elpm R20,Z+
	elpm R21,Z
	.dbline 108
;    int found = findIndexOf(val, choices, numChoice);
	std y+1,R21
	std y+0,R20
	movw R18,R12
	movw R16,R14
	xcall _findIndexOf
	movw R20,R16
	.dbline 110
; 
;    if (found < 0)
	cpi R16,0
	ldi R30,0
	cpc R17,R30
	brge L22
X7:
	.dbline 111
;       csprintf(buff, "invalid", val);
	std y+1,R15
	std y+0,R14
	ldi R18,<L24
	ldi R19,>L24
	movw R16,R10
	xcall _csprintf
	xjmp L23
L22:
	.dbline 113
;    else
;       csprintf(buff, "%S", choices[found].name);
	movw R30,R20
	lsl R30
	rol R31
	lsl R30
	rol R31
	add R30,R12
	adc R31,R13
	adiw R30,2
	elpm R2,Z+
	elpm R3,Z
	std y+1,R3
	std y+0,R2
	ldi R18,<L25
	ldi R19,>L25
	movw R16,R10
	xcall _csprintf
L23:
	.dbline 115
; 
;    return buff;
	movw R16,R10
	.dbline -2
L21:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgset30FC
	.dbsym r numChoice 20 I
	.dbsym r found 20 I
	.dbsym r choices 12 pkS[.1]
	.dbsym r buff 10 pc
	.dbsym r val 14 I
	.dbsym r this 20 pkS[sIntConstraint]
	.dbend
	.dbfunc s encodeIntChoice _encodeIntChoice fc
;        namelen -> R22,R23
;         choice -> R14,R15
;        choices -> y+0
;      numChoice -> R12,R13
;             ix -> R10,R11
;         offset -> R20,R21
;           buff -> y+12
;           this -> R20,R21
	.even
_encodeIntChoice:
	st -y,r19
	st -y,r18
	xcall push_xgsetF0FC
	movw R20,R16
	sbiw R28,2
	.dbline -1
	.dbline 122
; }
; 
; /**
;  *  writes the int to the buffer provided and returns the length
;  */
; static uint8 encodeIntChoice(IntConstraint *this, char* buff)
; {
	.dbline 123
;    const NamedChoice *choices = (const NamedChoice*) this->cdata; 
	movw R30,R20
	adiw R30,4
	elpm R2,Z+
	elpm R3,Z
	std y+1,R3
	std y+0,R2
	.dbline 124
;    int numChoice = this->length;
	movw R30,R20
	adiw R30,2
	elpm R12,Z+
	elpm R13,Z
	.dbline 128
;    int ix;
;    int offset;
; 
;    buff[0] = CHOICE_CONSTRAINT;
	ldi R24,2
	ldd R30,y+12
	ldd R31,y+13
	std z+0,R24
	.dbline 129
;    buff[1] = 0;
	clr R2
	std z+1,R2
	.dbline 130
;    buff[2] = numChoice;
	std z+2,R12
	.dbline 132
;    
;    offset = 3;
	ldi R20,3
	ldi R21,0
	.dbline 134
; 
;    for (ix = 0; ix < numChoice; ix++)
	clr R10
	clr R11
	xjmp L30
L27:
	.dbline 135
;    {
	.dbline 136
;       const NamedChoice *choice = &choices[ix];
	movw R14,R10
	lsl R14
	rol R15
	lsl R14
	rol R15
	ldd R0,y+0
	ldd R1,y+1
	add R14,R0
	adc R15,R1
	.dbline 137
;       int namelen = cstrlen(choice->name) + 1;
	movw R30,R14
	adiw R30,2
	elpm R16,Z+
	elpm R17,Z
	xcall _cstrlen
	movw R22,R16
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 138
;       writeUint(choice->value, &buff[offset]);
	movw R18,R20
	ldd R0,y+12
	ldd R1,y+13
	add R18,R0
	adc R19,R1
	movw R30,R14
	elpm R16,Z+
	elpm R17,Z
	xcall _writeUint
	.dbline 139
;       offset += 2;
	subi R20,254  ; offset = 2
	sbci R21,255
	.dbline 140
;       buff[offset] = namelen;
	movw R30,R20
	ldd R0,y+12
	ldd R1,y+13
	add R30,R0
	adc R31,R1
	std z+0,R22
	.dbline 141
;       offset++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 142
;       cstrcpy(&buff[offset], choice->name);
	movw R30,R14
	adiw R30,2
	elpm R18,Z+
	elpm R19,Z
	movw R16,R20
	add R16,R0
	adc R17,R1
	xcall _cstrcpy
	.dbline 143
;       offset += namelen;
	add R20,R22
	adc R21,R23
	.dbline 144
;    }
L28:
	.dbline 134
	movw R24,R10
	adiw R24,1
	movw R10,R24
L30:
	.dbline 134
	cp R10,R12
	cpc R11,R13
	brge X9
	xjmp L27
X9:
X8:
	.dbline 147
;    
;    // write in the total length excluding type and length
;    buff[1] = offset - 2;
	movw R24,R20
	sbiw R24,2
	ldd R30,y+12
	ldd R31,y+13
	std z+1,R24
	.dbline 148
;    return offset;
	mov R16,R20
	.dbline -2
L26:
	.dbline 0 ; func end
	adiw R28,2
	xcall pop_xgsetF0FC
	adiw R28,2
	ret
	.dbsym r namelen 22 I
	.dbsym r choice 14 pkS[.1]
	.dbsym l choices 0 pkS[.1]
	.dbsym r numChoice 12 I
	.dbsym r ix 10 I
	.dbsym r offset 20 I
	.dbsym l buff 12 pc
	.dbsym r this 20 pkS[sIntConstraint]
	.dbend
	.dbfunc s encodeIntChoicePart _encodeIntChoicePart fc
;      choicelen -> R12,R13
;        namelen -> R14,R15
;         choice -> R10,R11
;        choices -> y+2
;      numChoice -> y+0
;             ix -> R22,R23
;         offset -> R20,R21
;         maxlen -> y+18
;           buff -> y+16
;           frag -> y+14
;           this -> R20,R21
	.even
_encodeIntChoicePart:
	st -y,r19
	st -y,r18
	xcall push_xgsetF0FC
	movw R20,R16
	sbiw R28,4
	.dbline -1
	.dbline 156
; }
; 
; /**
;  *  writes the int to the buffer provided and returns the length
;  */
; static uint8 encodeIntChoicePart(IntConstraint *this, uint16 *frag,
;                                  char* buff, uint16 maxlen)
; {
	.dbline 157
;    const NamedChoice *choices = (const NamedChoice*) this->cdata; 
	movw R30,R20
	adiw R30,4
	elpm R2,Z+
	elpm R3,Z
	std y+3,R3
	std y+2,R2
	.dbline 158
;    int numChoice = this->length;
	movw R30,R20
	adiw R30,2
	elpm R2,Z+
	elpm R3,Z
	std y+1,R3
	std y+0,R2
	.dbline 160
;    int ix;
;    int offset = 0;
	clr R20
	clr R21
	.dbline 162
;    
;    if (*frag == 0)
	ldd R30,y+14
	ldd R31,y+15
	ldd R2,z+0
	ldd R3,z+1
	tst R2
	brne L32
	tst R3
	brne L32
X10:
	.dbline 163
;    {
	.dbline 164
;       buff[0] = CHOICE_CONSTRAINT;
	ldi R24,2
	ldd R30,y+16
	ldd R31,y+17
	std z+0,R24
	.dbline 165
;       buff[1] = 0;
	clr R2
	std z+1,R2
	.dbline 166
;       buff[2] = numChoice;
	ldd R2,y+0
	ldd R3,y+1
	std z+2,R2
	.dbline 167
;       offset += 3;
	subi R20,253  ; offset = 3
	sbci R21,255
	.dbline 168
;    }
L32:
	.dbline 170
; 
;    for (ix = *frag; ix < numChoice; ix++)
	ldd R30,y+14
	ldd R31,y+15
	ldd R22,z+0
	ldd R23,z+1
	xjmp L37
L34:
	.dbline 171
;    {
	.dbline 172
;       const NamedChoice *choice = &choices[ix];
	movw R10,R22
	lsl R10
	rol R11
	lsl R10
	rol R11
	ldd R0,y+2
	ldd R1,y+3
	add R10,R0
	adc R11,R1
	.dbline 173
;       int namelen = cstrlen(choice->name) + 1;
	movw R30,R10
	adiw R30,2
	elpm R16,Z+
	elpm R17,Z
	xcall _cstrlen
	movw R24,R16
	adiw R24,1
	movw R14,R24
	.dbline 174
;       int choicelen = namelen + 3;
	adiw R24,3
	movw R12,R24
	.dbline 177
;          
;       // write the info if there is room
;       if (offset + choicelen <= maxlen)
	movw R2,R20
	add R2,R24
	adc R3,R25
	ldd R0,y+18
	ldd R1,y+19
	cp R0,R2
	cpc R1,R3
	brlo L36
X11:
	.dbline 178
;       {
	.dbline 179
;          writeUint(choice->value, &buff[offset]);
	movw R18,R20
	ldd R0,y+16
	ldd R1,y+17
	add R18,R0
	adc R19,R1
	movw R30,R10
	elpm R16,Z+
	elpm R17,Z
	xcall _writeUint
	.dbline 180
;          offset += 2;
	subi R20,254  ; offset = 2
	sbci R21,255
	.dbline 181
;          buff[offset] = namelen;
	movw R30,R20
	ldd R0,y+16
	ldd R1,y+17
	add R30,R0
	adc R31,R1
	std z+0,R14
	.dbline 182
;          offset++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 183
;          cstrcpy(&buff[offset], choice->name);
	movw R30,R10
	adiw R30,2
	elpm R18,Z+
	elpm R19,Z
	movw R16,R20
	add R16,R0
	adc R17,R1
	xcall _cstrcpy
	.dbline 184
;          offset += namelen;
	add R20,R14
	adc R21,R15
	.dbline 185
;       }
	.dbline 188
;       // otherwise end this part
;       else
;       {
	.dbline 189
;          break;
L39:
	.dbline 191
;       }
;    }
L35:
	.dbline 170
	subi R22,255  ; offset = 1
	sbci R23,255
L37:
	.dbline 170
	ldd R0,y+0
	ldd R1,y+1
	cp R22,R0
	cpc R23,R1
	brge X15
	xjmp L34
X15:
X12:
L36:
	.dbline 194
;    
;    // on first fragment, write in the total length excluding type and length
;    if (*frag == 0)
	ldd R30,y+14
	ldd R31,y+15
	ldd R2,z+0
	ldd R3,z+1
	tst R2
	brne L40
	tst R3
	brne L40
X13:
	.dbline 195
;    {
	.dbline 196
;       buff[1] = offset - 2;
	movw R24,R20
	sbiw R24,2
	ldd R30,y+16
	ldd R31,y+17
	std z+1,R24
	.dbline 197
;    }
L40:
	.dbline 200
;    
;    // adjust the fragment value to indicate where we left off
;    if (ix < numChoice)
	ldd R0,y+0
	ldd R1,y+1
	cp R22,R0
	cpc R23,R1
	brge L42
X14:
	.dbline 201
;       *frag = ix;
	ldd R30,y+14
	ldd R31,y+15
	std z+1,R23
	std z+0,R22
	xjmp L43
L42:
	.dbline 203
;    else
;       *frag = 0;
	clr R2
	clr R3
	ldd R30,y+14
	ldd R31,y+15
	std z+1,R3
	std z+0,R2
L43:
	.dbline 205
;       
;    return offset;
	mov R16,R20
	.dbline -2
L31:
	.dbline 0 ; func end
	adiw R28,4
	xcall pop_xgsetF0FC
	adiw R28,2
	ret
	.dbsym r choicelen 12 I
	.dbsym r namelen 14 I
	.dbsym r choice 10 pkS[.1]
	.dbsym l choices 2 pkS[.1]
	.dbsym l numChoice 0 I
	.dbsym r ix 22 I
	.dbsym r offset 20 I
	.dbsym l maxlen 18 i
	.dbsym l buff 16 pc
	.dbsym l frag 14 pi
	.dbsym r this 20 pkS[sIntConstraint]
	.dbend
	.area lit(rom, con, rel)
_intChoiceType::
	.byte 2
	.word PL_isValidForIntChoice
	.word PL_writeChoiceToString
	.word PL_adjustIntForChoice
	.word PL_encodeIntChoicePart
	.word PL_encodeIntChoice
	.dbsym e intChoiceType _intChoiceType kS[sIntConstraintType]
L25:
	.byte 37,'S,0
L24:
	.byte 'i,'n,'v,'a,'l,'i,'d,0
; }
; 
; /**
;  *  create an instance of this type for use by all instances of IntChoice.
;  */
; IntConstraintType intChoiceType =
; {
;    CHOICE_CONSTRAINT,      // what type of constraint is it
;    isValidForIntChoice,    // test if value is OK
;    writeChoiceToString,    // write formatted value as a string
;    adjustIntForChoice,     // adjust value up or down
;    encodeIntChoicePart,    // encode the constraint to a buffer
;    encodeIntChoice         // encode the constraint to a buffer
; };
	.area  func_lit
PL_encodeIntChoice:	.word `_encodeIntChoice
PL_encodeIntChoicePart:	.word `_encodeIntChoicePart
PL_adjustIntForChoice:	.word `_adjustIntForChoice
PL_writeChoiceToString:	.word `_writeChoiceToString
PL_isValidForIntChoice:	.word `_isValidForIntChoice
