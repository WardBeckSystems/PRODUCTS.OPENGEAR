	.module floatlogval.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\zeuslib\params\floatlogval.c
	.dbfunc s getFloatLogValValue _getFloatLogValValue fD
	.dbstruct 0 8 sFloatLogVal
	.dbfield 0 dval D
	.dbfield 4 get pfD
	.dbfield 6 set pfV
	.dbend
;         logval -> R20,R21
	.even
_getFloatLogValValue:
	st -y,R20
	st -y,R21
	movw R20,R16
	.dbline -1
	.dbline 11
; #include <stdio.h>
; #include <string.h>
; 
; #include "common/binio.h"
; #include "params/floatlogval.h" 
; 
; /**
;  *   get the logval value as a float
;  */
; static float getFloatLogValValue(FloatLogVal* logval)
; {
	.dbline 12
;    if (logval->get != NULL)
	movw R30,R20
	adiw R30,4
	elpm R2,Z+
	elpm R3,Z
	tst R2
	brne X0
	tst R3
	breq L2
X0:
	.dbline 13
;       return logval->get();
	movw R30,R20
	adiw R30,4
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	xcall xicallx
	xjmp L1
L2:
	.dbline 15
;    else
;       return logval->dval;
	movw R16,R20
	xcall elpm32
	.dbline -2
L1:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r logval 20 pkS[sFloatLogVal]
	.dbend
	.dbfunc s setFloatLogValValue _setFloatLogValValue fc
;            val -> y+2
;         logval -> R20,R21
	.even
_setFloatLogValValue:
	st -y,r19
	st -y,r18
	st -y,R20
	st -y,R21
	movw R20,R16
	.dbline -1
	.dbline 22
; }
; 
; /**
;  *   set the logval value to the specified float
;  */
; static boolean setFloatLogValValue(FloatLogVal* logval, float val)
; {
	.dbline 23
;    if (logval->set != NULL)
	movw R30,R20
	adiw R30,6
	elpm R2,Z+
	elpm R3,Z
	tst R2
	brne X1
	tst R3
	breq L5
X1:
	.dbline 24
;       logval->set(val);
	ldd R16,y+2
	ldd R17,y+3
	ldd R18,y+4
	ldd R19,y+5
	movw R30,R20
	adiw R30,6
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	xcall xicallx
L5:
	.dbline 25
;    return TRUE;
	ldi R16,1
	.dbline -2
L4:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	adiw R28,2
	ret
	.dbsym l val 2 D
	.dbsym r logval 20 pkS[sFloatLogVal]
	.dbend
	.dbfunc s readFloatLogValValue _readFloatLogValValue fc
	.dbstruct 0 6 sLogValType
	.dbfield 0 readValue pfc
	.dbfield 2 writeValue pfc
	.dbfield 4 getSize pfc
	.dbend
	.dbstruct 0 5 sLogVal
	.dbfield 0 addr c
	.dbfield 1 impl pkS[sLogValType]
	.dbfield 3 data pkV
	.dbend
;          value -> y+2
;            len -> y+10
;         buffer -> R10,R11
;         logval -> R20,R21
	.even
_readFloatLogValValue:
	xcall push_xgset300C
	movw R10,R18
	movw R20,R16
	sbiw R28,6
	.dbline -1
	.dbline 33
; }
; 
; /**
;  *  read the logval value from the specified byte array
;  *  implements LogValType.readValue().
;  */
; static boolean readFloatLogValValue(LogVal *logval, char* buffer, uint8 len)
; {
	.dbline 34
;    if (len == 4)
	ldd R24,y+10
	cpi R24,4
	brne L8
X2:
	.dbline 35
;    {
	.dbline 36
;       float value = readFloat(buffer);
	movw R16,R10
	xcall _readFloat
	std y+2,R16
	std y+3,R17
	std y+4,R18
	std y+5,R19
	.dbline 37
;       return setFloatLogValValue((FloatLogVal*) logval->data, value);
	ldd R2,y+2
	ldd R3,y+3
	ldd R4,y+4
	ldd R5,y+5
	std y+0,R4
	std y+1,R5
	movw R18,R2
	movw R30,R20
	adiw R30,3
	elpm R16,Z+
	elpm R17,Z
	xcall _setFloatLogValValue
	xjmp L7
L8:
	.dbline 40
;    }
;    else
;       return FALSE;
	clr R16
	.dbline -2
L7:
	.dbline 0 ; func end
	adiw R28,6
	xjmp pop_xgset300C
	.dbsym l value 2 D
	.dbsym l len 10 c
	.dbsym r buffer 10 pc
	.dbsym r logval 20 pkS[sLogVal]
	.dbend
	.dbfunc s writeFloatLogValValue _writeFloatLogValValue fc
;          value -> y+2
;         buffer -> R10,R11
;         logval -> R20,R21
	.even
_writeFloatLogValValue:
	xcall push_xgset300C
	movw R10,R18
	movw R20,R16
	sbiw R28,6
	.dbline -1
	.dbline 48
; }
; 
; /**
;  *  write the logval value to the specified byte array
;  *  implements LogValType.writeValue().
;  */
; static uint8 writeFloatLogValValue(LogVal *logval, char* buffer)
; {
	.dbline 49
;    float value = getFloatLogValValue((FloatLogVal*) logval->data);
	movw R30,R20
	adiw R30,3
	elpm R16,Z+
	elpm R17,Z
	xcall _getFloatLogValValue
	std y+2,R16
	std y+3,R17
	std y+4,R18
	std y+5,R19
	.dbline 50
;    writeFloat(value, buffer);
	std y+1,R11
	std y+0,R10
	ldd R16,y+2
	ldd R17,y+3
	ldd R18,y+4
	ldd R19,y+5
	xcall _writeFloat
	.dbline 51
;    return 4;
	ldi R16,4
	.dbline -2
L10:
	.dbline 0 ; func end
	adiw R28,6
	xjmp pop_xgset300C
	.dbsym l value 2 D
	.dbsym r buffer 10 pc
	.dbsym r logval 20 pkS[sLogVal]
	.dbend
	.dbfunc s getFloatLogValSize _getFloatLogValSize fc
;         logval -> R16,R17
	.even
_getFloatLogValSize:
	.dbline -1
	.dbline 59
; }
; 
; /**
;  *  get the data size
;  *  implements LogValType.getSize().
;  */
; static uint8 getFloatLogValSize(LogVal *logval)
; {
	.dbline 60
;    logval = NULL;  // eliminate compiler warning
	.dbline 61
;    return 4;
	ldi R16,4
	.dbline -2
L11:
	.dbline 0 ; func end
	ret
	.dbsym r logval 16 pkS[sLogVal]
	.dbend
	.area lit(rom, con, rel)
_floatLogValType::
	.word PL_readFloatLogValValue
	.word PL_writeFloatLogValValue
	.word PL_getFloatLogValSize
	.dbsym e floatLogValType _floatLogValType kS[sLogValType]
; }
; 
; /**
;  *  Create a LogValType instance implementing FloatLogVal
;  */
; LogValType floatLogValType =
; {
;    readFloatLogValValue,
;    writeFloatLogValValue,
;    getFloatLogValSize,
; };
	.area  func_lit
PL_getFloatLogValSize:	.word `_getFloatLogValSize
PL_writeFloatLogValValue:	.word `_writeFloatLogValValue
PL_readFloatLogValValue:	.word `_readFloatLogValValue
