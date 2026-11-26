	.module alarmtable.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\params\alarmtable.c
	.dbfunc s isAlarmSettingValid _isAlarmSettingValid fc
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
;            val -> R18,R19
;           this -> R16,R17
	.even
_isAlarmSettingValid:
	.dbline -1
	.dbline 59
; // Filename: alarmtable.c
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
; //      Alarm report look-up table.
; 
;  
; #include <stdio.h>
; #include <string.h>
; 
; #include "common/binio.h"
; #include "params/alarmtable.h"
; #include "params/paramdef.h"
; 
; // hack - do not encode more than 220 bytes when encoding with param 
; #define MAX_ALARM_TABLE_BYTE_COUNT 220
; 
; /**
;  *  alarms are read only, so validity check for set always returns FALSE
;  */
; static boolean isAlarmSettingValid(IntConstraint *this, int val)
; {
	.dbline 60
;    val = (int) this; // mask compiler warnings
	movw R18,R16
	.dbline 61
;    return 0;
	clr R16
	.dbline -2
L2:
	.dbline 0 ; func end
	ret
	.dbsym r val 18 I
	.dbsym r this 16 pkS[sIntConstraint]
	.dbend
	.dbfunc s adjustAlarmSetting _adjustAlarmSetting fI
;          delta -> y+0
;            val -> R18,R19
;           this -> R16,R17
	.even
_adjustAlarmSetting:
	.dbline -1
	.dbline 68
; }
; 
; /**
;  *  alarms are read only, so increment does nothing
;  */
; static int adjustAlarmSetting(IntConstraint *this, int val, int delta)
; {
	.dbline 69
;    val = (int) this; // mask compiler warnings
	movw R18,R16
	.dbline 70
;    delta = 0;
	clr R0
	clr R1
	std y+1,R1
	std y+0,R0
	.dbline 71
;    return 0;
	clr R16
	clr R17
	.dbline -2
L3:
	.dbline 0 ; func end
	ret
	.dbsym l delta 0 I
	.dbsym r val 18 I
	.dbsym r this 16 pkS[sIntConstraint]
	.dbend
	.dbfunc s writeAlarmsToString _writeAlarmsToString fpc
	.dbstruct 0 4 .1
	.dbfield 0 shift c
	.dbfield 1 severity c
	.dbfield 2 name pkc
	.dbend
;          alarm -> R22,R23
;           pbuf -> R12,R13
;          worst -> R20
;       severity -> R14
;      alarmBits -> y+5
;         alarms -> y+3
;      numAlarms -> y+2
;             ix -> R10
;           buff -> y+17
;            val -> R10,R11
;           this -> R20,R21
	.even
_writeAlarmsToString:
	xcall push_xgsetF0FC
	movw R10,R18
	movw R20,R16
	sbiw R28,7
	.dbline -1
	.dbline 78
; }
; 
; /**
;  *  writes the int to the buffer provided and returns the length
;  */
; static char* writeAlarmsToString(IntConstraint *this, int val, char* buff)
; {
	.dbline 79
;    const NamedAlarm *alarms = (const NamedAlarm*) this->cdata;
	movw R30,R20
	adiw R30,4
	elpm R2,Z+
	elpm R3,Z
	std y+4,R3
	std y+3,R2
	.dbline 80
;    uint16 alarmBits = val; 
	std y+6,R11
	std y+5,R10
	.dbline 81
;    uint8  numAlarms = this->length;
	movw R30,R20
	adiw R30,2
	elpm R2,Z+
	elpm R3,Z
	std y+2,R2
	.dbline 82
;    uint8  severity = ALARM_OK;
	clr R14
	.dbline 83
;    uint8  worst = numAlarms;
	mov R20,R2
	.dbline 86
;    uint8 ix;  // loop counter
; 
;    char*  pbuf = buff;
	ldd R12,y+17
	ldd R13,y+18
	.dbline 89
; 
;    // make sure the string is empty
;    pbuf[0] = 0;   
	clr R2
	movw R30,R12
	std z+0,R2
	.dbline 92
;    
;    // first find worst severity
;    for (ix = 0; ix < numAlarms; ix++)
	clr R10
	xjmp L8
L5:
	.dbline 93
;    {
	.dbline 94
;       const NamedAlarm *alarm = &alarms[ix];
	mov R22,R10
	clr R23
	lsl R22
	rol R23
	lsl R22
	rol R23
	ldd R0,y+3
	ldd R1,y+4
	add R22,R0
	adc R23,R1
	.dbline 95
;       if ((alarmBits >> alarm->shift) & 0x01)
	movw R30,R22
	elpm R18,Z
	clr R19
	ldd R16,y+5
	ldd R17,y+6
	xcall lsr16
	sbrs R16,0
	rjmp L9
X0:
	.dbline 96
;       {
	.dbline 97
;          if (alarm->severity > severity)
	mov R2,R14
	clr R3
	movw R30,R22
	adiw R30,1
	elpm R4,Z
	clr R5
	cp R2,R4
	cpc R3,R5
	brge L11
X1:
	.dbline 98
;          {
	.dbline 99
;             severity = alarm->severity;
	movw R30,R22
	adiw R30,1
	elpm R14,Z
	.dbline 100
;             worst = ix;
	mov R20,R10
	.dbline 101
;          }
L11:
	.dbline 102
;       }
L9:
	.dbline 103
;    }
L6:
	.dbline 92
	inc R10
L8:
	.dbline 92
	ldd R0,y+2
	cp R10,R0
	brlo L5
X2:
	.dbline 106
;    
;    // display the most severe error, or OK
;    if (worst < numAlarms)
	cp R20,R0
	brsh L13
X3:
	.dbline 107
;       csprintf(pbuf, "%S", alarms[worst].name);
	mov R30,R20
	clr R31
	lsl R30
	rol R31
	lsl R30
	rol R31
	ldd R0,y+3
	ldd R1,y+4
	add R30,R0
	adc R31,R1
	adiw R30,2
	elpm R2,Z+
	elpm R3,Z
	std y+1,R3
	std y+0,R2
	ldi R18,<L15
	ldi R19,>L15
	movw R16,R12
	xcall _csprintf
	xjmp L14
L13:
	.dbline 109
;    else
;       csprintf(pbuf, "%S", "OK");
	ldi R24,<L16
	ldi R25,>L16
	std y+1,R25
	std y+0,R24
	ldi R18,<L15
	ldi R19,>L15
	movw R16,R12
	xcall _csprintf
L14:
	.dbline 111
;       
;    return buff;
	ldd R16,y+17
	ldd R17,y+18
	.dbline -2
L4:
	.dbline 0 ; func end
	adiw R28,7
	xjmp pop_xgsetF0FC
	.dbsym r alarm 22 pkS[.1]
	.dbsym r pbuf 12 pc
	.dbsym r worst 20 c
	.dbsym r severity 14 c
	.dbsym l alarmBits 5 i
	.dbsym l alarms 3 pkS[.1]
	.dbsym l numAlarms 2 c
	.dbsym r ix 10 c
	.dbsym l buff 17 pc
	.dbsym r val 10 I
	.dbsym r this 20 pkS[sIntConstraint]
	.dbend
	.dbfunc s encodeAlarmTable _encodeAlarmTable fc
;        namelen -> R22,R23
;          alarm -> R14,R15
;         alarms -> y+0
;      numAlarms -> R12,R13
;             ix -> R10,R11
;         offset -> R20,R21
;           buff -> y+12
;           this -> R20,R21
	.even
_encodeAlarmTable:
	st -y,r19
	st -y,r18
	xcall push_xgsetF0FC
	movw R20,R16
	sbiw R28,2
	.dbline -1
	.dbline 118
; }
; 
; /**
;  *  writes the table to the buffer provided and returns the length
;  */
; static uint8 encodeAlarmTable(IntConstraint *this, char* buff)
; {
	.dbline 119
;    const NamedAlarm *alarms = (const NamedAlarm*) this->cdata; 
	movw R30,R20
	adiw R30,4
	elpm R2,Z+
	elpm R3,Z
	std y+1,R3
	std y+0,R2
	.dbline 120
;    int numAlarms = this->length;
	movw R30,R20
	adiw R30,2
	elpm R12,Z+
	elpm R13,Z
	.dbline 124
;    int ix;
;    int offset;
;    
;    buff[0] = ALARM_TABLE;
	ldi R24,10
	ldd R30,y+12
	ldd R31,y+13
	std z+0,R24
	.dbline 125
;    buff[1] = 0;
	clr R2
	std z+1,R2
	.dbline 126
;    buff[2] = numAlarms;
	std z+2,R12
	.dbline 128
;    
;    offset = 3;
	ldi R20,3
	ldi R21,0
	.dbline 130
; 
;    for (ix = 0; ix < numAlarms; ix++)
	clr R10
	clr R11
	xjmp L21
L18:
	.dbline 131
;    {
	.dbline 132
;       const NamedAlarm *alarm = &alarms[ix];
	movw R14,R10
	lsl R14
	rol R15
	lsl R14
	rol R15
	ldd R0,y+0
	ldd R1,y+1
	add R14,R0
	adc R15,R1
	.dbline 133
;       int namelen = cstrlen(alarm->name) + 1;
	movw R30,R14
	adiw R30,2
	elpm R16,Z+
	elpm R17,Z
	xcall _cstrlen
	movw R22,R16
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 134
;       buff[offset] = alarm->shift;
	movw R30,R20
	ldd R0,y+12
	ldd R1,y+13
	add R30,R0
	adc R31,R1
	movw R26,R14
	st -y,R31
	st -y,R30
	movw R30,R26
	elpm R2,Z
	ld R30,y+
	ld R31,y+
	std z+0,R2
	.dbline 135
;       offset++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 136
;       buff[offset] = alarm->severity;
	movw R30,R20
	add R30,R0
	adc R31,R1
	adiw R26,1
	st -y,R31
	st -y,R30
	movw R30,R26
	elpm R2,Z
	ld R30,y+
	ld R31,y+
	std z+0,R2
	.dbline 137
;       offset++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 138
;       buff[offset] = namelen;
	movw R30,R20
	add R30,R0
	adc R31,R1
	std z+0,R22
	.dbline 139
;       offset++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 140
;       cstrcpy(&buff[offset], alarm->name);
	movw R30,R14
	adiw R30,2
	elpm R18,Z+
	elpm R19,Z
	movw R16,R20
	add R16,R0
	adc R17,R1
	xcall _cstrcpy
	.dbline 141
;       offset += namelen;
	add R20,R22
	adc R21,R23
	.dbline 142
;    }
L19:
	.dbline 130
	movw R24,R10
	adiw R24,1
	movw R10,R24
L21:
	.dbline 130
	cp R10,R12
	cpc R11,R13
	brge X5
	xjmp L18
X5:
X4:
	.dbline 145
;    
;    // write in the total length excluding type and length
;    buff[1] = offset - 2;
	movw R24,R20
	sbiw R24,2
	ldd R30,y+12
	ldd R31,y+13
	std z+1,R24
	.dbline 148
;    
;    // set frag to 0 to mark the end
;    return offset;
	mov R16,R20
	.dbline -2
L17:
	.dbline 0 ; func end
	adiw R28,2
	xcall pop_xgsetF0FC
	adiw R28,2
	ret
	.dbsym r namelen 22 I
	.dbsym r alarm 14 pkS[.1]
	.dbsym l alarms 0 pkS[.1]
	.dbsym r numAlarms 12 I
	.dbsym r ix 10 I
	.dbsym r offset 20 I
	.dbsym l buff 12 pc
	.dbsym r this 20 pkS[sIntConstraint]
	.dbend
	.dbfunc s encodeAlarmTablePart _encodeAlarmTablePart fc
;         maxlen -> y+6
;           buff -> y+4
;           frag -> R10,R11
;           this -> R12,R13
	.even
_encodeAlarmTablePart:
	xcall push_xgset003C
	movw R10,R18
	movw R12,R16
	.dbline -1
	.dbline 160
; }
; 
; /**
;  *  writes part of the constraint to the buffer and returns the length
;  *  /param this - constraint to be encoded
;  *  /param frag - which fragment to write (modified on return)
;  *  /param buff - place to encode the constraint
;  *  /param maxlen - maximum number of bytes to write
;  */
; static uint8 encodeAlarmTablePart(IntConstraint *this, uint16 *frag,
;                                   char* buff, uint16 maxlen)
; {
	.dbline 161
;    maxlen = 0;
	clr R0
	clr R1
	std y+7,R1
	std y+6,R0
	.dbline 162
;    if (*frag == 0)
	movw R30,R10
	ldd R2,z+0
	ldd R3,z+1
	tst R2
	brne L23
	tst R3
	brne L23
X6:
	.dbline 163
;    {
	.dbline 164
;       return encodeAlarmTable(this, buff);
	ldd R18,y+4
	ldd R19,y+5
	movw R16,R12
	xcall _encodeAlarmTable
	xjmp L22
L23:
	.dbline 167
;    }
;    else
;    {
	.dbline 168
;       *frag = 0;
	clr R2
	clr R3
	movw R30,R10
	std z+1,R3
	std z+0,R2
	.dbline 169
;       return 0;
	clr R16
	.dbline -2
L22:
	.dbline 0 ; func end
	xjmp pop_xgset003C
	.dbsym l maxlen 6 i
	.dbsym l buff 4 pc
	.dbsym r frag 10 pi
	.dbsym r this 12 pkS[sIntConstraint]
	.dbend
	.area lit(rom, con, rel)
_alarmTableType::
	.byte 2
	.word PL_isAlarmSettingValid
	.word PL_writeAlarmsToString
	.word PL_adjustAlarmSetting
	.word PL_encodeAlarmTablePart
	.word PL_encodeAlarmTable
	.dbsym e alarmTableType _alarmTableType kS[sIntConstraintType]
L16:
	.byte 'O,'K,0
L15:
	.byte 37,'S,0
;    }
; }
; 
; /**
;  *  create an instance of this type for use by all instances of IntChoice.
;  */
; IntConstraintType alarmTableType =
; {
;    CHOICE_CONSTRAINT,      // what type of constraint is it
;    isAlarmSettingValid,    // test if value is OK
;    writeAlarmsToString,    // write formatted value as a string
;    adjustAlarmSetting,     // adjust value up or down
;    encodeAlarmTablePart,   // encode part of the constraint to a buffer
;    encodeAlarmTable        // encode the constraint to a buffer
; };
	.area  func_lit
PL_encodeAlarmTable:	.word `_encodeAlarmTable
PL_encodeAlarmTablePart:	.word `_encodeAlarmTablePart
PL_adjustAlarmSetting:	.word `_adjustAlarmSetting
PL_writeAlarmsToString:	.word `_writeAlarmsToString
PL_isAlarmSettingValid:	.word `_isAlarmSettingValid
