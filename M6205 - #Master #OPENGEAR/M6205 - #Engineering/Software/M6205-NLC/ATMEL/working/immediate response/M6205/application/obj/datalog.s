	.module datalog.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\M62053GATMEL\M6205\application\datalog.c
	.area bss(ram, con, rel)
	.dbfile C:\Ali\Projects\M62053GATMEL\M6205\application\datalog.c
_logList::
	.blkb 2
	.dbstruct 0 8 sLogValType
	.dbfield 0 readValue pfc
	.dbfield 2 writeValue pfc
	.dbfield 4 toString pfpc
	.dbfield 6 getSize pfc
	.dbend
	.dbstruct 0 5 sLogVal
	.dbfield 0 addr c
	.dbfield 1 impl pkS[sLogValType]
	.dbfield 3 data pkV
	.dbend
	.dbsym e logList _logList A[2:1]kpkS[sLogVal]
; #include <stdio.h>
; #include <string.h>
; 
; #include "params/logval.h"
; 
; LogVal * const logList[]
; {
; 
; };
