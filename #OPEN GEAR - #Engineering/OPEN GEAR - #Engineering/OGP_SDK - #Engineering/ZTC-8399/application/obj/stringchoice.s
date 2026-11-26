	.module stringchoice.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\zeuslib\params\stringchoice.c
	.dbfunc s isValidString _isValidString fc
	.dbstruct 0 5 sStringConstraintType
	.dbfield 0 type c
	.dbfield 1 isValid pfc
	.dbfield 3 encode pfc
	.dbend
	.dbstruct 0 6 sStringConstraint
	.dbfield 0 impl pkS[sStringConstraintType]
	.dbfield 2 length I
	.dbfield 4 cdata pkV
	.dbend
;        choices -> R10,R11
;            val -> R18,R19
;           this -> R16,R17
	.even
_isValidString:
	xcall push_xgset300C
	.dbline -1
	.dbline 58
; // Filename: stringchoice.c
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
; //      String choice constraint - provides a list of available strings
; //                                 but does not enforce any constraint.
; 
;  
; #include <stdio.h>
; #include <string.h>
; 
; #include "common/binio.h"
; #include "params/stringchoice.h"
; #include "params/paramdef.h"
; 
; /**
;  *  implements StringConstraintType.isValid()
;  *  this constraint allows any value (except NULL)
;  */
; static boolean isValidString(StringConstraint *this, char* val)
; {
	.dbline 59
;    const char * const * choices = (const char * const *) this->cdata;
	movw R30,R16
	adiw R30,4
	elpm R10,Z+
	elpm R11,Z
	.dbline 60
;    return (val != NULL);
	cpi R18,0
	cpc R18,R19
	breq L2
X0:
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
	xjmp pop_xgset300C
	.dbsym r choices 10 pkpkc
	.dbsym r val 18 pc
	.dbsym r this 16 pkS[sStringConstraint]
	.dbend
	.dbfunc s encodeStringChoice _encodeStringChoice fc
;        namelen -> R22,R23
;         choice -> R14,R15
;        choices -> y+0
;      numChoice -> R12,R13
;             ix -> R10,R11
;         offset -> R20,R21
;         buffer -> y+12
;           this -> R20,R21
	.even
_encodeStringChoice:
	st -y,r19
	st -y,r18
	xcall push_xgsetF0FC
	movw R20,R16
	sbiw R28,2
	.dbline -1
	.dbline 67
; }
; 
; /**
;  *  write out the constraint to the buffer
;  */
; static uint8 encodeStringChoice(StringConstraint *this, char* buffer)
; {
	.dbline 68
;    const char * const * choices = (const char * const *) this->cdata; 
	movw R30,R20
	adiw R30,4
	elpm R2,Z+
	elpm R3,Z
	std y+1,R3
	std y+0,R2
	.dbline 69
;    int numChoice = this->length;
	movw R30,R20
	adiw R30,2
	elpm R12,Z+
	elpm R13,Z
	.dbline 73
;    int ix;
;    int offset;
; 
;    buffer[0] = STRING_CHOICE;
	ldi R24,4
	ldd R30,y+12
	ldd R31,y+13
	std z+0,R24
	.dbline 74
;    buffer[1] = 0;
	clr R2
	std z+1,R2
	.dbline 75
;    writeUint(numChoice, &buffer[2]);
	movw R18,R30
	subi R18,254  ; offset = 2
	sbci R19,255
	movw R16,R12
	xcall _writeUint
	.dbline 77
;    
;    offset = 4;
	ldi R20,4
	ldi R21,0
	.dbline 79
; 
;    for (ix = 0; ix < numChoice; ix++)
	clr R10
	clr R11
	xjmp L8
L5:
	.dbline 80
;    {
	.dbline 81
;       const char* choice = choices[ix];
	movw R30,R10
	lsl R30
	rol R31
	ldd R0,y+0
	ldd R1,y+1
	add R30,R0
	adc R31,R1
	elpm R14,Z+
	elpm R15,Z
	.dbline 82
;       int namelen = cstrlen(choice) + 1;
	movw R16,R14
	xcall _cstrlen
	movw R22,R16
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 83
;       buffer[offset] = namelen;
	movw R30,R20
	ldd R0,y+12
	ldd R1,y+13
	add R30,R0
	adc R31,R1
	std z+0,R22
	.dbline 84
;       offset++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 85
;       cstrcpy(&buffer[offset], choice);
	movw R18,R14
	movw R16,R20
	add R16,R0
	adc R17,R1
	xcall _cstrcpy
	.dbline 86
;       offset += namelen;
	add R20,R22
	adc R21,R23
	.dbline 87
;    }
L6:
	.dbline 79
	movw R24,R10
	adiw R24,1
	movw R10,R24
L8:
	.dbline 79
	cp R10,R12
	cpc R11,R13
	brlt L5
X1:
	.dbline 90
;    
;    // write in the total length excluding type and length
;    buffer[1] = offset - 2;
	movw R24,R20
	sbiw R24,2
	ldd R30,y+12
	ldd R31,y+13
	std z+1,R24
	.dbline 91
;    return offset;
	mov R16,R20
	.dbline -2
L4:
	.dbline 0 ; func end
	adiw R28,2
	xcall pop_xgsetF0FC
	adiw R28,2
	ret
	.dbsym r namelen 22 I
	.dbsym r choice 14 pkc
	.dbsym l choices 0 pkpkc
	.dbsym r numChoice 12 I
	.dbsym r ix 10 I
	.dbsym r offset 20 I
	.dbsym l buffer 12 pc
	.dbsym r this 20 pkS[sStringConstraint]
	.dbend
	.area lit(rom, con, rel)
_stringChoiceType::
	.byte 4
	.word PL_isValidString
	.word PL_encodeStringChoice
	.dbsym e stringChoiceType _stringChoiceType kS[sStringConstraintType]
; }
; 
; /**
;  *  create an instance of this type for use by all instances of StringTable.
;  */
; StringConstraintType stringChoiceType =
; {
;    STRING_CHOICE,          // what type of constraint is it
;    isValidString,          // function to test if value is OK
;    encodeStringChoice,     // write the constraint to a buffer
; };
	.area  func_lit
PL_encodeStringChoice:	.word `_encodeStringChoice
PL_isValidString:	.word `_isValidString
