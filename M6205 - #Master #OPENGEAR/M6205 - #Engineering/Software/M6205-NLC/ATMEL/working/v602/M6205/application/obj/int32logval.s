	.module int32logval.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\zeuslib\params\int32logval.c
	.dbfunc s getInt32LogValValue _getInt32LogValValue fL
	.dbstruct 0 8 sInt32LogVal
	.dbfield 0 dval L
	.dbfield 4 get pfL
	.dbfield 6 set pfV
	.dbend
;         logval -> R20,R21
	.even
_getInt32LogValValue:
	st -y,R20
	st -y,R21
	movw R20,R16
	.dbline -1
	.dbline 12
; #include <stdio.h>
; #include <string.h>
; 
; #include "common/binio.h"
; #include "params/int32logval.h"
; #include "params/paramdef.h"
; 
; /**
;  *   get the logval value as a int32
;  */
; static int32 getInt32LogValValue(Int32LogVal* logval)
; {
	.dbline 13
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
	.dbline 14
;       return logval->get();
	movw R30,R20
	adiw R30,4
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	xcall xicallx
	xjmp L1
L2:
	.dbline 16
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
	.dbsym r logval 20 pkS[sInt32LogVal]
	.dbend
	.dbfunc s setInt32LogValValue _setInt32LogValValue fc
;            val -> y+2
;         logval -> R20,R21
	.even
_setInt32LogValValue:
	st -y,r19
	st -y,r18
	st -y,R20
	st -y,R21
	movw R20,R16
	.dbline -1
	.dbline 23
; }
; 
; /**
;  *   set the logval value to the specified int32
;  */
; static boolean setInt32LogValValue(Int32LogVal* logval, int32 val)
; {
	.dbline 24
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
	.dbline 25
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
	.dbline 26
;    return TRUE;
	ldi R16,1
	.dbline -2
L4:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	adiw R28,2
	ret
	.dbsym l val 2 L
	.dbsym r logval 20 pkS[sInt32LogVal]
	.dbend
	.dbfunc s readInt32LogValValue _readInt32LogValValue fc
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
_readInt32LogValValue:
	xcall push_xgset300C
	movw R10,R18
	movw R20,R16
	sbiw R28,6
	.dbline -1
	.dbline 34
; }
; 
; /**
;  *  read the logval value from the specified byte array
;  *  implements LogValType.readValue().
;  */
; static boolean readInt32LogValValue(LogVal *logval, char* buffer, uint8 len)
; {
	.dbline 35
;    if (len >= 4)
	ldd R24,y+10
	cpi R24,4
	brlo L8
X2:
	.dbline 36
;    {
	.dbline 37
;       int32 value = readUlong(buffer);
	movw R16,R10
	xcall _readUlong
	std y+2,R16
	std y+3,R17
	std y+4,R18
	std y+5,R19
	.dbline 38
;       return setInt32LogValValue((Int32LogVal*) logval->data, value);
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
	xcall _setInt32LogValValue
	xjmp L7
L8:
	.dbline 41
;    }
;    else
;       return FALSE;
	clr R16
	.dbline -2
L7:
	.dbline 0 ; func end
	adiw R28,6
	xjmp pop_xgset300C
	.dbsym l value 2 L
	.dbsym l len 10 c
	.dbsym r buffer 10 pc
	.dbsym r logval 20 pkS[sLogVal]
	.dbend
	.dbfunc s writeInt32LogValValue _writeInt32LogValValue fc
;          value -> y+2
;         buffer -> R10,R11
;         logval -> R20,R21
	.even
_writeInt32LogValValue:
	xcall push_xgset300C
	movw R10,R18
	movw R20,R16
	sbiw R28,6
	.dbline -1
	.dbline 49
; }
; 
; /**
;  *  write the logval value to the specified byte array
;  *  implements LogValType.writeValue().
;  */
; static uint8 writeInt32LogValValue(LogVal *logval, char* buffer)
; {
	.dbline 50
;    int32 value = getInt32LogValValue((Int32LogVal*) logval->data);
	movw R30,R20
	adiw R30,3
	elpm R16,Z+
	elpm R17,Z
	xcall _getInt32LogValValue
	std y+2,R16
	std y+3,R17
	std y+4,R18
	std y+5,R19
	.dbline 51
;    writeUlong(value, buffer);
	std y+1,R11
	std y+0,R10
	ldd R16,y+2
	ldd R17,y+3
	ldd R18,y+4
	ldd R19,y+5
	xcall _writeUlong
	.dbline 52
;    return 4;
	ldi R16,4
	.dbline -2
L10:
	.dbline 0 ; func end
	adiw R28,6
	xjmp pop_xgset300C
	.dbsym l value 2 L
	.dbsym r buffer 10 pc
	.dbsym r logval 20 pkS[sLogVal]
	.dbend
	.dbfunc s getInt32LogValSize _getInt32LogValSize fc
;         logval -> R16,R17
	.even
_getInt32LogValSize:
	.dbline -1
	.dbline 60
; }
; 
; /**
;  *  get the data size
;  *  implements LogValType.getSize().
;  */
; static uint8 getInt32LogValSize(LogVal *logval)
; {
	.dbline 61
;    logval = NULL;  // eliminate compiler warning
	.dbline 62
;    return 4;
	ldi R16,4
	.dbline -2
L11:
	.dbline 0 ; func end
	ret
	.dbsym r logval 16 pkS[sLogVal]
	.dbend
	.area lit(rom, con, rel)
_int32LogValType::
	.word PL_readInt32LogValValue
	.word PL_writeInt32LogValValue
	.word PL_getInt32LogValSize
	.dbsym e int32LogValType _int32LogValType kS[sLogValType]
; }
; 
; /**
;  *  Create a ParamType instance implementing Int32Param
;  */
; LogValType int32LogValType =
; {
;    readInt32LogValValue,
;    writeInt32LogValValue,
;    getInt32LogValSize,
; };
	.area  func_lit
PL_getInt32LogValSize:	.word `_getInt32LogValSize
PL_writeInt32LogValValue:	.word `_writeInt32LogValValue
PL_readInt32LogValValue:	.word `_readInt32LogValValue
