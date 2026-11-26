	.module mib.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\M62053GATMEL\M6205\application\mib.c
	.area lit(rom, con, rel)
_snmpOids::
	.word 3878
	.word L1
	.dbstruct 0 4 sNamedOid
	.dbfield 0 oid i
	.dbfield 2 name pkc
	.dbend
	.dbsym e snmpOids _snmpOids A[4:1]kS[sNamedOid]
_snmpTraps::
	.word 3878
	.word L2
	.dbsym e snmpTraps _snmpTraps A[4:1]kS[sNamedOid]
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\M62053GATMEL\M6205\application\mib.c
	.dbfunc e initMib _initMib fV
	.even
_initMib::
	sbiw R28,4
	.dbline -1
	.dbline 56
; #include "mib.h"
; #include "dboids.h"
; 
; #include "framework/parmenu.h"
; #include "framework/snmpmap.h"
; 
; /** Table of SNMP OIDS for all devices */
; NamedOid snmpOids[] =
; {
; //   { OID_SOFTWARE_REV,     "software rev" },
; //   { OID_PRODUCT_NAME,     "product name" },
; //   { OID_SUPPLIER,         "supplier name" },
; //   { OID_HEADROOM,         "CPU headroom" },
; //   { OID_STACK_MARGIN,     "stack margin" },
; //   { OID_VOLTAGE,          "voltage" },
; //   { OID_CURRENT,          "current" },
; 
;    //{ OID_SDI_STATUS,     "1.2.1.2" }, //Ali-Add
;    { OID_DTS_MM_IN_SOURCE,     "1.2.1.7" }, //Ali-Add
; 
; /*Ali-Rem Start
;    { OID_BOARD_REV,        "1.2.1.1" },
;    { OID_SIGNALSTATUS,     "1.2.1.2" },
;    { OID_REAR_MODULE,      "1.2.1.3" },
;    { OID_EEBANK,           "1.2.1.4" },
;    { OID_CARDNAME,         "1.2.1.5" },
;    { OID_RESET_ALL,        "1.2.1.6" },
;    { OID_EDIT_PERMISSION,  "1.2.1.19" },
;    { OID_FLOAT_HSLIDER,    "1.2.1.20" },
;    
;    // Group 3 - table 2
;    // audio channel parameters
;    { OID_ARRAY_DELAY,      "1.3.2.1.2"},
;    //{ OID_ARRAY_GAIN,       "1.3.2.1.3"},
;    // Group 3 - table 3
;    //{ OID_ARRAY_GAIN,       "1.3.3.1.1"},
;    // Group 5 - table 2
;    { OID_ARRAY_SOURCE,       "1.5.2.1.2"},
;    { OID_ARRAY_CHAN_STR_HOR, "1.5.2.1.3"},
;    { OID_INT_ADDRESS_ARRAY,  "1.5.2.1.4"}, //Ali-Rem End */
; };
; 
; /** Table of SNMP traps for all devices */
; NamedOid snmpTraps[] =
; {
;    { OID_DTS_MM_IN_SOURCE,     "0.1" }, 
;    //{ OID_SDI_STATUS,     "0.2" }, 
; };
; 
; #define OIDCOUNT(table) (sizeof(table) / sizeof(NamedOid))
; 
; /**
;  *  initialize the SNMP tables on startup
;  */
; void initMib(void)
; {
	.dbline 57
;    initSnmpMap(snmpOids,  OIDCOUNT(snmpOids),
	ldi R24,1
	ldi R25,0
	std y+3,R25
	std y+2,R24
	ldi R24,<_snmpTraps
	ldi R25,>_snmpTraps
	std y+1,R25
	std y+0,R24
	ldi R18,1
	ldi R19,0
	ldi R16,<_snmpOids
	ldi R17,>_snmpOids
	xcall _initSnmpMap
	.dbline -2
L3:
	.dbline 0 ; func end
	adiw R28,4
	ret
	.dbend
	.area lit(rom, con, rel)
L2:
	.byte 48,46,49,0
L1:
	.byte 49,46,50,46,49,46,55,0
;                snmpTraps, OIDCOUNT(snmpTraps));
; }
; 
