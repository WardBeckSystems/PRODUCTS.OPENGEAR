	.module ztcmib.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztcmib.c
	.area lit(rom, con, rel)
_snmpOids::
	.word 264
	.word L1
	.word 515
	.word L2
	.word 519
	.word L3
	.word 523
	.word L4
	.word 1287
	.word L5
	.word 784
	.word L6
	.word 1537
	.word L7
	.word 1332
	.word L8
	.word 1299
	.word L9
	.word 1298
	.word L10
	.word 1357
	.word L11
	.word 1364
	.word L12
	.dbstruct 0 4 sNamedOid
	.dbfield 0 oid i
	.dbfield 2 name pkc
	.dbend
	.dbsym e snmpOids _snmpOids A[48:12]kS[sNamedOid]
_snmpTraps::
	.word 515
	.word L13
	.dbsym e snmpTraps _snmpTraps A[4:1]kS[sNamedOid]
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztcmib.c
	.dbfunc e initZtcMib _initZtcMib fV
	.even
_initZtcMib::
	sbiw R28,4
	.dbline -1
	.dbline 97
; // Filename: ztcmib.c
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
; // $Revision: 1.1 $ $Date: 2009/05/08 16:00:42 $                            
; //                                                                          
; // Description:
; //      Defines the SNMP MIB for the ZTC-8399.
; //      SNMP OIDS are defined relative to the MIB Base OID.
; 
; 
; #include "ztcmib.h"
; #include "ztcoids.h"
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
;    { OID_BOARD_REV,        "1.2.1.1" },
;    { OID_SIGNALSTATUS,     "1.2.1.2" },
;    { OID_REAR_MODULE,      "1.2.1.3" },
;    { OID_EEBANK,           "1.2.1.4" },
; 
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
;    { OID_INT_ADDRESS_ARRAY,  "1.5.2.1.4"},
; };
; 
; /** Table of SNMP traps for all devices */
; NamedOid snmpTraps[] =
; {
;    { OID_SIGNALSTATUS,     "0.1" },
; };
; 
; #define OIDCOUNT(table) (sizeof(table) / sizeof(NamedOid))
; 
; /**
;  *  initialize the SNMP tables on startup
;  */
; void initZtcMib(void)
; {
	.dbline 98
;    initSnmpMap(snmpOids,  OIDCOUNT(snmpOids),
	ldi R24,1
	ldi R25,0
	std y+3,R25
	std y+2,R24
	ldi R24,<_snmpTraps
	ldi R25,>_snmpTraps
	std y+1,R25
	std y+0,R24
	ldi R18,12
	ldi R19,0
	ldi R16,<_snmpOids
	ldi R17,>_snmpOids
	xcall _initSnmpMap
	.dbline -2
L14:
	.dbline 0 ; func end
	adiw R28,4
	ret
	.dbend
	.area lit(rom, con, rel)
L13:
	.byte 48,46,49,0
L12:
	.byte 49,46,53,46,50,46,49,46,52,0
L11:
	.byte 49,46,53,46,50,46,49,46,51,0
L10:
	.byte 49,46,53,46,50,46,49,46,50,0
L9:
	.byte 49,46,51,46,50,46,49,46,50,0
L8:
	.byte 49,46,50,46,49,46,50,48,0
L7:
	.byte 49,46,50,46,49,46,49,57,0
L6:
	.byte 49,46,50,46,49,46,54,0
L5:
	.byte 49,46,50,46,49,46,53,0
L4:
	.byte 49,46,50,46,49,46,52,0
L3:
	.byte 49,46,50,46,49,46,51,0
L2:
	.byte 49,46,50,46,49,46,50,0
L1:
	.byte 49,46,50,46,49,46,49,0
;                snmpTraps, OIDCOUNT(snmpTraps));
; }
; 
