	.module cansetup.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\framework\cansetup.c
	.area lit(rom, con, rel)
_msgHandlers::
	.byte 68
	.word PL_cmdMsgHandler
	.byte 73
	.word PL_rxGetParam
	.byte 74
	.word PL_rxSetParam
	.byte 76
	.word PL_rxGetArrayElement
	.byte 77
	.word PL_rxSetArrayElement
	.byte 75
	.word PL_rxSetRelative
	.byte 69
	.word PL_rxGetNumParams
	.byte 71
	.word PL_rxGetDescriptor
	.byte 70
	.word PL_rxGetParamOids
	.byte 72
	.word PL_rxGetParamName
	.byte 89
	.word PL_rxGetExternalObj
	.byte 16
	.word PL_rxParamReport
	.byte 1
	.word PL_rxOgpTime
	.byte 0
	.word PL_debugMsgHandler
	.byte 64
	.word PL_startUpgrade
	.byte 65
	.word PL_upgradePage
	.byte 66
	.word PL_verifyUpgrade
	.byte 67
	.word PL_rebootApp
	.byte 80
	.word PL_rxGetMenuSetName
	.byte 81
	.word PL_rxGetMenuCount
	.byte 82
	.word PL_rxGetMenuName
	.byte 83
	.word PL_rxGetMenuOids
	.byte 90
	.word PL_rxGetMenuState
	.byte 86
	.word PL_rxGetMibBaseOid
	.byte 87
	.word PL_rxGetMibObject
	.byte 88
	.word PL_rxGetTrapObject
	.dbstruct 0 3 sRxMsgHandler
	.dbfield 0 msg c
	.dbfield 1 handler pfV
	.dbend
	.dbsym e msgHandlers _msgHandlers A[78:26]kS[sRxMsgHandler]
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\framework\cansetup.c
	.dbfunc e setupCan _setupCan fV
;           addr -> R20
	.even
_setupCan::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 112
; // Filename: cansetup.c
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
; // $Revision: 1.1 $ $Date: 2009/05/08 16:00:53 $                            
; //                                                                          
; // Description:
; //      Setup the OGP communications via CAN bus.
; 
; 
; #include "common/adclib.h"
; #include "common/candrv.h"
; #include "common/ogp.h"
; #include "common/rxmsgproc.h"
; #include "common/upgrade.h"
; 
; // standard framework components
; #include "framework/cansetup.h"
; #include "framework/parcomm.h"
; #include "framework/menucomm.h"
; #include "framework/snmpmap.h"
; #include "framework/extobjcomm.h"
; 
; #ifdef FINC_AVR
; void rxOgpTrap(uint8 source, uint8 dest, uint8 msg, uint16 len,
;                unsigned char *data);
; #endif
; 
; // this defines the messages understood by this module
; // for efficiency the most common messages should be first
; const RxMsgHandler msgHandlers[] =
; {
;    // command interface
;    { OGP_COMMAND,           cmdMsgHandler },
;    // parameter get/set messages
;    { OGP_GET_PARAM,         rxGetParam  },
;    { OGP_SET_PARAM,         rxSetParam  },
;    { OGP_GET_ARRAY_ELEMENT, rxGetArrayElement  },
;    { OGP_SET_ARRAY_ELEMENT, rxSetArrayElement  },
;    { OGP_SET_RELATIVE,      rxSetRelative  },
;    // param descriptor messages
;    { OGP_GET_NUMPARAMS,     rxGetNumParams  },
;    { OGP_GET_DESCRIPTOR,    rxGetDescriptor  },
;    { OGP_GET_PARAM_OIDS,    rxGetParamOids },
;    { OGP_GET_PARAM_NAME,    rxGetParamName },
;    // external object messages
;    { OGP_GET_EXTERNAL_OBJ,  rxGetExternalObj },
;    { OGP_REPORT_PARAM,      rxParamReport  },   
;    // messages from other cards (for FINC only)
; #ifdef FINC_AVR
;    { OGP_TRAP,              rxOgpTrap  },
; #else
;    { OGP_TIME,              rxOgpTime },   
; #endif
;    { OGP_PRINT,             debugMsgHandler },   
;    // software upgrade messages
;    { OGP_START_UPGRADE,     startUpgrade  },
;    { OGP_UPGRADE_PAGE,      upgradePage   },
;    { OGP_VERIFY_UPGRADE,    verifyUpgrade },
;    { OGP_REBOOT,            rebootApp     },
;    // menu system messages
;    { OGP_GET_MENUSET_NAME,  rxGetMenuSetName },
;    { OGP_GET_MENU_COUNT,    rxGetMenuCount  },
;    { OGP_GET_MENU_NAME,     rxGetMenuName  },
;    { OGP_GET_MENU_OIDS,     rxGetMenuOids  },
;    { OGP_GET_MENU_STATE,    rxGetMenuState },
;    // SNMP mapping messages
;    { OGP_GET_SNMP_BASE,     rxGetMibBaseOid },
;    { OGP_GET_SNMP_OID,      rxGetMibObject },
;    { OGP_GET_SNMP_TRAP,     rxGetTrapObject },
; };
; #define RXTABLESIZE (sizeof(msgHandlers)/sizeof(RxMsgHandler))
; 
; /**
;  *  set up the CAN bus and configure the rx message dispatcher
;  */
; void setupCan(void)
; {
	.dbline 116
;    uint8 addr;
; 
;    // configure the receive dispatcher to use the table defined above
;    initRxMsgProc(msgHandlers, RXTABLESIZE);
	ldi R18,26
	ldi R16,<_msgHandlers
	ldi R17,>_msgHandlers
	xcall _initRxMsgProc
	.dbline 119
; 
;    // determine the OGP address for this card
;    getAdcValue(0);
	clr R16
	xcall _getAdcValue
	.dbline 120
;    addr = 16 + getSlotID();
	xcall _getSlotID
	mov R20,R16
	subi R20,240    ; addi 16
	.dbline 123
; 
;    // initialize OGP to send via CAN
;    ogpInit(addr, canSend);
	ldi R18,<PL_canSend
	ldi R19,>PL_canSend
	mov R16,R20
	xcall _ogpInit
	.dbline 126
; 
;    // initialize CAN to listen on the given address
;    canInit(addr);
	mov R16,R20
	xcall _canInit
	.dbline 127
;    canSetRxHandler(rxMsgProc);
	ldi R16,<PL_rxMsgProc
	ldi R17,>PL_rxMsgProc
	xcall _canSetRxHandler
	.dbline 130
; 
;    // configure the CAN driver to listen to extra addresses
;    canAddRxAddress(OGP_ADDR_BCAST);
	ldi R16,63
	xcall _canAddRxAddress
	.dbline -2
L1:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r addr 20 c
	.dbend
; #ifdef FINC_AVR
;    canAddRxAddress(OGP_ADDR_TRAP);
; #endif
; }
; 
	.area  func_lit
PL_rxMsgProc:	.word `_rxMsgProc
PL_canSend:	.word `_canSend
PL_rxGetTrapObject:	.word `_rxGetTrapObject
PL_rxGetMibObject:	.word `_rxGetMibObject
PL_rxGetMibBaseOid:	.word `_rxGetMibBaseOid
PL_rxGetMenuState:	.word `_rxGetMenuState
PL_rxGetMenuOids:	.word `_rxGetMenuOids
PL_rxGetMenuName:	.word `_rxGetMenuName
PL_rxGetMenuCount:	.word `_rxGetMenuCount
PL_rxGetMenuSetName:	.word `_rxGetMenuSetName
PL_rebootApp:	.word `_rebootApp
PL_verifyUpgrade:	.word `_verifyUpgrade
PL_upgradePage:	.word `_upgradePage
PL_startUpgrade:	.word `_startUpgrade
PL_debugMsgHandler:	.word `_debugMsgHandler
PL_rxOgpTime:	.word `_rxOgpTime
PL_rxParamReport:	.word `_rxParamReport
PL_rxGetExternalObj:	.word `_rxGetExternalObj
PL_rxGetParamName:	.word `_rxGetParamName
PL_rxGetParamOids:	.word `_rxGetParamOids
PL_rxGetDescriptor:	.word `_rxGetDescriptor
PL_rxGetNumParams:	.word `_rxGetNumParams
PL_rxSetRelative:	.word `_rxSetRelative
PL_rxSetArrayElement:	.word `_rxSetArrayElement
PL_rxGetArrayElement:	.word `_rxGetArrayElement
PL_rxSetParam:	.word `_rxSetParam
PL_rxGetParam:	.word `_rxGetParam
PL_cmdMsgHandler:	.word `_cmdMsgHandler
