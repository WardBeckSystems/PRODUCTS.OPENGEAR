	.module test.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\application\test.c
	.area lit(rom, con, rel)
_helpPageStringParam:
	.word L4
	.byte 10
	.word 0
	.word 0
	.word 0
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
	.dbstruct 0 9 sStringParam
	.dbfield 0 dval pkc
	.dbfield 2 maxlen c
	.dbfield 3 get pfpc
	.dbfield 5 set pfV
	.dbfield 7 constraint pkS[sStringConstraint]
	.dbend
	.dbsym s helpPageStringParam _helpPageStringParam kS[sStringParam]
_helpPageParam::
	.word L5
	.word 2567
	.word 0
	.word PL_parAccessReadOnly
	.byte 0
	.byte 8
	.word _stringParamType
	.word _helpPageStringParam
	.dbstruct 0 20 sParamType
	.dbfield 0 writeDesc pfc
	.dbfield 2 readValue pfc
	.dbfield 4 writeValue pfc
	.dbfield 6 readElement pfc
	.dbfield 8 writeElement pfc
	.dbfield 10 adjustValue pfV
	.dbfield 12 setDefault pfV
	.dbfield 14 toString pfpc
	.dbfield 16 getSize pfc
	.dbfield 18 type I
	.dbend
	.dbstruct 0 14 sParam
	.dbfield 0 name pkc
	.dbfield 2 oid i
	.dbfield 4 tag i
	.dbfield 6 access pfc
	.dbfield 8 precision c
	.dbfield 9 widget c
	.dbfield 10 impl pkS[sParamType]
	.dbfield 12 data pkV
	.dbend
	.dbsym e helpPageParam _helpPageParam kS[sParam]
L5:
	.byte 0
L4:
	.byte 'H,'E,'L,'P,0
; //test.c
; #include <stdio.h>
; #include <string.h>
; 
; #include "test.h"
; 
; //===========================================================================//
; // Help Page
; static StringParam helpPageStringParam =
; {
;    "HELP",  // default value
;    10,                   // maximum length
;    NULL,                 // get function
;    NULL,                 // set function
;    NULL                  // constraint
; };
; 
; Param helpPageParam =
; {
;    "",               // name
;    OID_PAGE_HELP,     // oid
;    EETAG_NONE,           // read only
;    ACCESS_READONLY,      // access
;    PRECISION_NONE,       // precision
;    WIDGET_PAGE_TAB,  // widget
;    &stringParamType,     // type
;    &helpPageStringParam  // type-specific content
; };
; 
;  
	.area  func_lit
PL_parAccessReadOnly:	.word `_parAccessReadOnly
