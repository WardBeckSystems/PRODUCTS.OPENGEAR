	.module stringlogval.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\zeuslib\params\stringlogval.c
	.dbfunc s getStringLogValValue _getStringLogValValue fpc
	.dbstruct 0 7 sStringLogVal
	.dbfield 0 dval pkc
	.dbfield 2 maxlen c
	.dbfield 3 get pfpc
	.dbfield 5 set pfV
	.dbend
;         buffer -> R10,R11
;         logval -> R20,R21
	.even
_getStringLogValValue:
	xcall push_xgset300C
	movw R10,R18
	movw R20,R16
	sbiw R28,2
	.dbline -1
	.dbline 12
; #include <stdio.h>
; #include <string.h>
; 
; #include "params/stringlogval.h" 
; #include "params/paramdef.h"
; #define MAX_STRING_LENGTH  32
; 
; /**
;  *   get the logval value
;  */
; static char* getStringLogValValue(StringLogVal* logval, char* buffer)
; {
	.dbline 13
;    buffer[0] = 0;
	clr R2
	movw R30,R10
	std z+0,R2
	.dbline 14
;    if (logval->get != NULL)
	movw R30,R20
	adiw R30,3
	elpm R2,Z+
	elpm R3,Z
	tst R2
	brne X0
	tst R3
	breq L2
X0:
	.dbline 15
;       logval->get(buffer);
	movw R16,R10
	movw R30,R20
	adiw R30,3
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	xcall xicallx
	xjmp L3
L2:
	.dbline 17
;    else
;    {
	.dbline 18
;       cstrncpy(buffer, logval->dval, logval->maxlen);
	movw R30,R20
	adiw R30,2
	elpm R2,Z
	clr R3
	std y+1,R3
	std y+0,R2
	movw R30,R20
	elpm R18,Z+
	elpm R19,Z
	movw R16,R10
	xcall _cstrncpy
	.dbline 19
;       buffer[logval->maxlen - 1] = 0;
	movw R30,R20
	adiw R30,2
	elpm R30,Z
	clr R31
	sbiw R30,1
	add R30,R10
	adc R31,R11
	clr R2
	std z+0,R2
	.dbline 20
;    }	  
L3:
	.dbline 21
;    return buffer;
	movw R16,R10
	.dbline -2
L1:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgset300C
	.dbsym r buffer 10 pc
	.dbsym r logval 20 pkS[sStringLogVal]
	.dbend
	.dbfunc s setStringLogValValue _setStringLogValValue fc
;            val -> R10,R11
;         logval -> R20,R21
	.even
_setStringLogValValue:
	xcall push_xgset300C
	movw R10,R18
	movw R20,R16
	.dbline -1
	.dbline 28
; }
; 
; /**
;  *   set the parameter value to the specified string
;  */
; static boolean setStringLogValValue(StringLogVal* logval, char* val)
; {
	.dbline 29
;    if (logval->set != NULL)
	movw R30,R20
	adiw R30,5
	elpm R2,Z+
	elpm R3,Z
	tst R2
	brne X1
	tst R3
	breq L5
X1:
	.dbline 30
;       logval->set(val);
	movw R16,R10
	movw R30,R20
	adiw R30,5
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	xcall xicallx
L5:
	.dbline 31
;    return TRUE;
	ldi R16,1
	.dbline -2
L4:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r val 10 pc
	.dbsym r logval 20 pkS[sStringLogVal]
	.dbend
	.dbfunc s readStringLogValValue _readStringLogValValue fc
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
;            len -> y+4
;         buffer -> R10,R11
;         logval -> R20,R21
	.even
_readStringLogValValue:
	xcall push_xgset300C
	movw R10,R18
	movw R20,R16
	.dbline -1
	.dbline 39
; }
; 
; /**
;  *  read the logval value from the specified byte array
;  *  implements LogValType.readValue().
;  */
; static boolean readStringLogValValue(LogVal *logval, char* buffer, uint8 len)
; {
	.dbline 40
;    len = 0;  // eliminate compiler warning
	clr R0
	std y+4,R0
	.dbline 41
;    return setStringLogValValue((StringLogVal*) logval->data, buffer);
	movw R18,R10
	movw R30,R20
	adiw R30,3
	elpm R16,Z+
	elpm R17,Z
	xcall _setStringLogValValue
	.dbline -2
L7:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym l len 4 c
	.dbsym r buffer 10 pc
	.dbsym r logval 20 pkS[sLogVal]
	.dbend
	.dbfunc s writeStringLogValValue _writeStringLogValValue fc
;         buffer -> R10,R11
;         logval -> R20,R21
	.even
_writeStringLogValValue:
	xcall push_xgset300C
	movw R10,R18
	movw R20,R16
	.dbline -1
	.dbline 49
; }
; 
; /**
;  *  write the logval value to the specified byte array
;  *  implements LogValType.writeValue().
;  */
; static uint8 writeStringLogValValue(LogVal *logval, char* buffer)
; {
	.dbline 50
;    getStringLogValValue((StringLogVal*) logval->data, buffer);
	movw R18,R10
	movw R30,R20
	adiw R30,3
	elpm R16,Z+
	elpm R17,Z
	xcall _getStringLogValValue
	.dbline 51
;    return strlen(buffer) + 1;
	movw R16,R10
	xcall _strlen
	subi R16,255  ; offset = 1
	sbci R17,255
	.dbline -2
L8:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r buffer 10 pc
	.dbsym r logval 20 pkS[sLogVal]
	.dbend
	.dbfunc s getStringLogValSize _getStringLogValSize fc
;           spar -> R20,R21
;         logval -> R16,R17
	.even
_getStringLogValSize:
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 59
; }
; 
; /**
;  *  get the data size
;  *  implements LogValType.getSize().
;  */
; static uint8 getStringLogValSize(LogVal *logval)
; {
	.dbline 60
;    StringLogVal *spar = (StringLogVal *) logval->data;
	movw R30,R16
	adiw R30,3
	elpm R20,Z+
	elpm R21,Z
	.dbline 61
;    return spar->maxlen;
	movw R30,R20
	adiw R30,2
	elpm R16,Z
	.dbline -2
L9:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r spar 20 pkS[sStringLogVal]
	.dbsym r logval 16 pkS[sLogVal]
	.dbend
	.area lit(rom, con, rel)
_stringLogValType::
	.word PL_readStringLogValValue
	.word PL_writeStringLogValValue
	.word PL_getStringLogValSize
	.dbsym e stringLogValType _stringLogValType kS[sLogValType]
; }
; 
; /**
;  *  Create a LogValType instance implementing StringLogVal
;  */
; LogValType stringLogValType =
; {
;    readStringLogValValue,
;    writeStringLogValValue,
;    getStringLogValSize,
; };
	.area  func_lit
PL_getStringLogValSize:	.word `_getStringLogValSize
PL_writeStringLogValValue:	.word `_writeStringLogValValue
PL_readStringLogValValue:	.word `_readStringLogValValue
