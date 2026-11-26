	.module int8logval.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\zeuslib\params\int8logval.c
	.dbfunc s getInt8LogValValue _getInt8LogValValue fC
	.dbstruct 0 5 sInt8LogVal
	.dbfield 0 dval C
	.dbfield 1 get pfC
	.dbfield 3 set pfV
	.dbend
;         logval -> R20,R21
	.even
_getInt8LogValValue:
	st -y,R20
	st -y,R21
	movw R20,R16
	.dbline -1
	.dbline 12
; #include <stdio.h>
; #include <string.h>
; 
; #include "common/binio.h"
; #include "params/int8logval.h"
; #include "params/paramdef.h"
; 
; /**
;  *   get the logval value as a int8
;  */
; static int8 getInt8LogValValue(Int8LogVal* logval)
; {
	.dbline 13
;    if (logval->get != NULL)
	movw R30,R20
	adiw R30,1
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
	adiw R30,1
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	xcall xicallx
	xjmp L1
L2:
	.dbline 16
;    else
;       return logval->dval;
	movw R30,R20
	elpm R16,Z
	.dbline -2
L1:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r logval 20 pkS[sInt8LogVal]
	.dbend
	.dbfunc s setInt8LogValValue _setInt8LogValValue fc
;            val -> R10
;         logval -> R20,R21
	.even
_setInt8LogValValue:
	xcall push_xgset300C
	mov R10,R18
	movw R20,R16
	.dbline -1
	.dbline 23
; }
; 
; /**
;  *   set the logval value to the specified int8
;  */
; static boolean setInt8LogValValue(Int8LogVal* logval, int8 val)
; {
	.dbline 24
;    if (logval->set != NULL)
	movw R30,R20
	adiw R30,3
	elpm R2,Z+
	elpm R3,Z
	tst R2
	brne X1
	tst R3
	breq L5
X1:
	.dbline 25
;       logval->set(val);
	mov R16,R10
	movw R30,R20
	adiw R30,3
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
	xjmp pop_xgset300C
	.dbsym r val 10 C
	.dbsym r logval 20 pkS[sInt8LogVal]
	.dbend
	.dbfunc s readInt8LogValValue _readInt8LogValValue fc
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
;          value -> R10
;            len -> y+4
;         buffer -> R10,R11
;         logval -> R20,R21
	.even
_readInt8LogValValue:
	xcall push_xgset300C
	movw R10,R18
	movw R20,R16
	.dbline -1
	.dbline 34
; }
; 
; /**
;  *  read the logval value from the specified byte array
;  *  implements LogValType.readValue().
;  */
; static boolean readInt8LogValValue(LogVal *logval, char* buffer, uint8 len)
; {
	.dbline 35
;    if (len >= 1)
	ldd R24,y+4
	cpi R24,1
	brlo L8
X2:
	.dbline 36
;    {
	.dbline 37
;       int8 value = buffer[0];
	movw R30,R10
	ldd R10,z+0
	.dbline 38
;       return setInt8LogValValue((Int8LogVal*) logval->data, value);
	mov R18,R10
	movw R30,R20
	adiw R30,3
	elpm R16,Z+
	elpm R17,Z
	xcall _setInt8LogValValue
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
	xjmp pop_xgset300C
	.dbsym r value 10 C
	.dbsym l len 4 c
	.dbsym r buffer 10 pc
	.dbsym r logval 20 pkS[sLogVal]
	.dbend
	.dbfunc s writeInt8LogValValue _writeInt8LogValValue fc
;          value -> R10
;         buffer -> R12,R13
;         logval -> R20,R21
	.even
_writeInt8LogValValue:
	xcall push_xgset303C
	movw R12,R18
	movw R20,R16
	.dbline -1
	.dbline 49
; }
; 
; /**
;  *  write the logval value to the specified byte array
;  *  implements LogValType.writeValue().
;  */
; static uint8 writeInt8LogValValue(LogVal *logval, char* buffer)
; {
	.dbline 50
;    int8 value = getInt8LogValValue((Int8LogVal*) logval->data);
	movw R30,R20
	adiw R30,3
	elpm R16,Z+
	elpm R17,Z
	xcall _getInt8LogValValue
	mov R10,R16
	.dbline 51
;    buffer[0] = value;
	movw R30,R12
	std z+0,R10
	.dbline 52
;    return 1;
	ldi R16,1
	.dbline -2
L10:
	.dbline 0 ; func end
	xjmp pop_xgset303C
	.dbsym r value 10 C
	.dbsym r buffer 12 pc
	.dbsym r logval 20 pkS[sLogVal]
	.dbend
	.dbfunc s getInt8LogValSize _getInt8LogValSize fc
;         logval -> R16,R17
	.even
_getInt8LogValSize:
	.dbline -1
	.dbline 60
; }
; 
; /**
;  *  get the data size
;  *  implements LogValType.getSize().
;  */
; static uint8 getInt8LogValSize(LogVal *logval)
; {
	.dbline 61
;    logval = NULL;  // eliminate compiler warning
	.dbline 62
;    return 1;
	ldi R16,1
	.dbline -2
L11:
	.dbline 0 ; func end
	ret
	.dbsym r logval 16 pkS[sLogVal]
	.dbend
	.area lit(rom, con, rel)
_int8LogValType::
	.word PL_readInt8LogValValue
	.word PL_writeInt8LogValValue
	.word PL_getInt8LogValSize
	.dbsym e int8LogValType _int8LogValType kS[sLogValType]
; }
; 
; /**
;  *  Create a ParamType instance implementing Int32Param
;  */
; LogValType int8LogValType =
; {
;    readInt8LogValValue,
;    writeInt8LogValValue,
;    getInt8LogValSize,
; };
	.area  func_lit
PL_getInt8LogValSize:	.word `_getInt8LogValSize
PL_writeInt8LogValValue:	.word `_writeInt8LogValValue
PL_readInt8LogValValue:	.word `_readInt8LogValValue
