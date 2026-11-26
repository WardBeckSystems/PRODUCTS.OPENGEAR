	.module voidlogval.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\zeuslib\params\voidlogval.c
	.dbfunc s getVoidLogValValue _getVoidLogValValue fpc
	.dbstruct 0 7 sVoidLogVal
	.dbfield 0 dval pkc
	.dbfield 2 maxlen c
	.dbfield 3 get pfpc
	.dbfield 5 set pfV
	.dbend
;         buffer -> R10,R11
;         logval -> R20,R21
	.even
_getVoidLogValValue:
	xcall push_xgset300C
	movw R10,R18
	movw R20,R16
	.dbline -1
	.dbline 12
; #include <stdio.h>
; #include <string.h>
; 
; #include "params/voidlogval.h" 
; #include "params/paramdef.h"
; #define MAX_STRING_LENGTH  32
; 
; /**
;  *   get the logval value
;  */
; static char* getVoidLogValValue(VoidLogVal* logval, char* buffer)
; {
	.dbline 13
;    buffer[0] = 0;
	clr R2
	movw R30,R10
	std z+0,R2
	.dbline 14
;    logval->get(buffer);
	movw R16,R30
	movw R30,R20
	adiw R30,3
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	xcall xicallx
	.dbline 15
;    return buffer;
	movw R16,R10
	.dbline -2
L1:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r buffer 10 pc
	.dbsym r logval 20 pkS[sVoidLogVal]
	.dbend
	.dbfunc s setVoidLogValValue _setVoidLogValValue fc
;            len -> y+4
;            val -> R10,R11
;         logval -> R20,R21
	.even
_setVoidLogValValue:
	xcall push_xgset300C
	movw R10,R18
	movw R20,R16
	.dbline -1
	.dbline 22
; }
; 
; /**
;  *   set the parameter value to the specified float
;  */
; static boolean setVoidLogValValue(VoidLogVal* logval, char* val, uint8 len)
; {
	.dbline 23
;    if (logval->set != NULL)
	movw R30,R20
	adiw R30,5
	elpm R2,Z+
	elpm R3,Z
	tst R2
	brne X0
	tst R3
	breq L3
X0:
	.dbline 24
;       logval->set(val, len);
	ldd R18,y+4
	movw R16,R10
	movw R30,R20
	adiw R30,5
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	xcall xicallx
L3:
	.dbline 25
;    return TRUE;
	ldi R16,1
	.dbline -2
L2:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym l len 4 c
	.dbsym r val 10 pc
	.dbsym r logval 20 pkS[sVoidLogVal]
	.dbend
	.dbfunc s readVoidLogValValue _readVoidLogValValue fc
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
;            len -> y+5
;         buffer -> R10,R11
;         logval -> R20,R21
	.even
_readVoidLogValValue:
	xcall push_xgset300C
	movw R10,R18
	movw R20,R16
	sbiw R28,1
	.dbline -1
	.dbline 33
; }
; 
; /**
;  *  read the logval value from the specified byte array
;  *  implements LogValType.readValue().
;  */
; static boolean readVoidLogValValue(LogVal *logval, char* buffer, uint8 len)
; {
	.dbline 34
;    return setVoidLogValValue((VoidLogVal*) logval->data, buffer, len);
	ldd R0,y+5
	std y+0,R0
	movw R18,R10
	movw R30,R20
	adiw R30,3
	elpm R16,Z+
	elpm R17,Z
	xcall _setVoidLogValValue
	.dbline -2
L5:
	.dbline 0 ; func end
	adiw R28,1
	xjmp pop_xgset300C
	.dbsym l len 5 c
	.dbsym r buffer 10 pc
	.dbsym r logval 20 pkS[sLogVal]
	.dbend
	.dbfunc s writeVoidLogValValue _writeVoidLogValValue fc
;           spar -> R20,R21
;         buffer -> R10,R11
;         logval -> R22,R23
	.even
_writeVoidLogValValue:
	xcall push_xgsetF00C
	movw R10,R18
	movw R22,R16
	.dbline -1
	.dbline 42
; }
; 
; /**
;  *  write the logval value to the specified byte array
;  *  implements LogValType.writeValue().
;  */
; static uint8 writeVoidLogValValue(LogVal *logval, char* buffer)
; {
	.dbline 43
;    VoidLogVal *spar = (VoidLogVal *) logval->data;
	movw R30,R22
	adiw R30,3
	elpm R20,Z+
	elpm R21,Z
	.dbline 44
;    getVoidLogValValue((VoidLogVal*) logval->data, buffer);
	movw R18,R10
	movw R30,R22
	adiw R30,3
	elpm R16,Z+
	elpm R17,Z
	xcall _getVoidLogValValue
	.dbline 45
;    return spar->maxlen;
	movw R30,R20
	adiw R30,2
	elpm R16,Z
	.dbline -2
L6:
	.dbline 0 ; func end
	xjmp pop_xgsetF00C
	.dbsym r spar 20 pkS[sVoidLogVal]
	.dbsym r buffer 10 pc
	.dbsym r logval 22 pkS[sLogVal]
	.dbend
	.dbfunc s getVoidLogValSize _getVoidLogValSize fc
;           spar -> R20,R21
;         logval -> R16,R17
	.even
_getVoidLogValSize:
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 53
; }
; 
; /**
;  *  get the data size
;  *  implements LogValType.getSize().
;  */
; static uint8 getVoidLogValSize(LogVal *logval)
; {
	.dbline 54
;    VoidLogVal *spar = (VoidLogVal *) logval->data;
	movw R30,R16
	adiw R30,3
	elpm R20,Z+
	elpm R21,Z
	.dbline 55
;    return spar->maxlen;
	movw R30,R20
	adiw R30,2
	elpm R16,Z
	.dbline -2
L7:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r spar 20 pkS[sVoidLogVal]
	.dbsym r logval 16 pkS[sLogVal]
	.dbend
	.area lit(rom, con, rel)
_voidLogValType::
	.word PL_readVoidLogValValue
	.word PL_writeVoidLogValValue
	.word PL_getVoidLogValSize
	.dbsym e voidLogValType _voidLogValType kS[sLogValType]
; }
; 
; /**
;  *  Create a LogValType instance implementing StringLogVal
;  */
; LogValType voidLogValType =
; {
;    readVoidLogValValue,
;    writeVoidLogValValue,
;    getVoidLogValSize,
; };
	.area  func_lit
PL_getVoidLogValSize:	.word `_getVoidLogValSize
PL_writeVoidLogValValue:	.word `_writeVoidLogValValue
PL_readVoidLogValValue:	.word `_readVoidLogValValue
