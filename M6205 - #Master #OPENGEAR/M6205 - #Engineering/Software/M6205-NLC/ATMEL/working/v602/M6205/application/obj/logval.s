	.module logval.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\zeuslib\params\logval.c
	.dbfunc e readLogValValue _readLogValValue fc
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
;           impl -> R10,R11
;            len -> y+7
;         buffer -> R12,R13
;         logval -> R20,R21
	.even
_readLogValValue::
	xcall push_xgset303C
	movw R12,R18
	movw R20,R16
	sbiw R28,1
	.dbline -1
	.dbline 7
; #include <string.h>
; #include "params/logval.h"
; #include "common/binio.h"
; 
; /** read the logval value from the specified byte array */
; boolean readLogValValue(LogVal *logval, char* buffer, uint8 len)
; {
	.dbline 8
;    LogValType *impl = logval->impl;
	movw R30,R20
	adiw R30,1
	elpm R10,Z+
	elpm R11,Z
	.dbline 9
;    return impl->readValue(logval, buffer, len);
	ldd R0,y+7
	std y+0,R0
	movw R18,R12
	movw R16,R20
	movw R30,R10
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	xcall xicallx
	.dbline -2
L1:
	.dbline 0 ; func end
	adiw R28,1
	xjmp pop_xgset303C
	.dbsym r impl 10 pkS[sLogValType]
	.dbsym l len 7 c
	.dbsym r buffer 12 pc
	.dbsym r logval 20 pkS[sLogVal]
	.dbend
	.dbfunc e writeLogValValue _writeLogValValue fc
;           impl -> R20,R21
;         buffer -> R10,R11
;         logval -> R22,R23
	.even
_writeLogValValue::
	xcall push_xgsetF00C
	movw R10,R18
	movw R22,R16
	.dbline -1
	.dbline 14
; }
; 
; /** write the logval value to the specified byte array */
; uint8 writeLogValValue(LogVal *logval, char* buffer)
; {
	.dbline 15
;    LogValType *impl = logval->impl;
	movw R30,R22
	adiw R30,1
	elpm R20,Z+
	elpm R21,Z
	.dbline 16
;    return impl->writeValue(logval, buffer);
	movw R18,R10
	movw R16,R22
	movw R30,R20
	adiw R30,2
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	xcall xicallx
	.dbline -2
L2:
	.dbline 0 ; func end
	xjmp pop_xgsetF00C
	.dbsym r impl 20 pkS[sLogValType]
	.dbsym r buffer 10 pc
	.dbsym r logval 22 pkS[sLogVal]
	.dbend
	.dbfunc e getLogValSize _getLogValSize fc
;           impl -> R20,R21
;         logval -> R22,R23
	.even
_getLogValSize::
	xcall push_xgsetF000
	movw R22,R16
	.dbline -1
	.dbline 21
; }
; 
; /** get the logval data size */
; uint8 getLogValSize(LogVal *logval)
; {
	.dbline 22
;    LogValType *impl = logval->impl;
	movw R30,R22
	adiw R30,1
	elpm R20,Z+
	elpm R21,Z
	.dbline 23
;    return impl->getSize(logval);
	movw R16,R22
	movw R30,R20
	adiw R30,4
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	xcall xicallx
	.dbline -2
L3:
	.dbline 0 ; func end
	xjmp pop_xgsetF000
	.dbsym r impl 20 pkS[sLogValType]
	.dbsym r logval 22 pkS[sLogVal]
	.dbend
; }
; 
; 
