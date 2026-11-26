// Filename: cansetup.c
// Project: OGP-SDK-AVR openGear AVR Software Development Kit for the ZTC-8399
//                                                                          
// Copyright (c) 2009 Ross Video Limited. www.rossvideo.com                 
//                                                                          
// This file is distributed under the terms of the License Agreement made   
// between Ross Video Limited and you, as licensee, (the "License"). Use of 
// this file by you constitutes your agreement to be bound by the License.  
// If you do not intend to be bound by the License, then you must immediately
// cease to use this file and delete all copies of it from your system and/or
// equipment. In the event of any conflict or inconsistency between the      
// License and the statements made herein, the provisions of the License shall
// govern.                                                                  
//                                                                          
// This file is owned and controlled by and the property of Ross Video Ltd. 
// and may be reproduced by you solely for design, simulation, implementation
// and creation of design files limited to openGear devices or technologies. 
// Any unauthorized use, including use with non-openGear devices or          
// technologies is expressly prohibited and immediately terminates your     
// license. You are prohibited from reverse engineering this file and from  
// modifying it in any way without the express prior written consent of     
// Ross Video Ltd, which may be withheld for any reason. Any reproduction by
// you of this file must acknowledge in writing that it is the property of  
// Ross Video Ltd and used under license.                                   
//                                                                          
// This file is provided without any express or implied warranties, including,
// but not limited to, the implied warranties of merchantability and fitness
// for a particular purpose. It is not intended for use in life support     
// appliances, devices, or systems. Use in such applications is expressly   
// prohibited.                                                              
//                                                                          
// Ross Video Inc. makes no guarantee or representations regarding the use  
// of, or the results of the use of, the software and documentation in terms 
// of correctness, accuracy, reliability, currency, or otherwise; and you   
// rely on the software, documentation and results solely at your own risk. 
//                                                                          
// "openGear" is a trade-mark of Ross Video Limited.  All rights reserved. 
//                                                                          
// $Revision: 1.1 $ $Date: 2009/05/08 16:00:53 $                            
//                                                                          
// Description:
//      Setup the OGP communications via CAN bus.


#include "common/adclib.h"
#include "common/candrv.h"
#include "common/ogp.h"
#include "common/rxmsgproc.h"
#include "common/upgrade.h"

// standard framework components
#include "framework/cansetup.h"
#include "framework/parcomm.h"
#include "framework/menucomm.h"
#include "framework/snmpmap.h"
#include "framework/extobjcomm.h"

#ifdef FINC_AVR
void rxOgpTrap(uint8 source, uint8 dest, uint8 msg, uint16 len,
               unsigned char *data);
#endif

// this defines the messages understood by this module
// for efficiency the most common messages should be first
const RxMsgHandler msgHandlers[] =
{
   // command interface
   { OGP_COMMAND,           cmdMsgHandler },
   // parameter get/set messages
   { OGP_GET_PARAM,         rxGetParam  },
   { OGP_SET_PARAM,         rxSetParam  },
   { OGP_GET_ARRAY_ELEMENT, rxGetArrayElement  },
   { OGP_SET_ARRAY_ELEMENT, rxSetArrayElement  },
   { OGP_SET_RELATIVE,      rxSetRelative  },
   // param descriptor messages
   { OGP_GET_NUMPARAMS,     rxGetNumParams  },
   { OGP_GET_DESCRIPTOR,    rxGetDescriptor  },
   { OGP_GET_PARAM_OIDS,    rxGetParamOids },
   { OGP_GET_PARAM_NAME,    rxGetParamName },
   // external object messages
   { OGP_GET_EXTERNAL_OBJ,  rxGetExternalObj },
   { OGP_REPORT_PARAM,      rxParamReport  },   
   // messages from other cards (for FINC only)
#ifdef FINC_AVR
   { OGP_TRAP,              rxOgpTrap  },
#else
   { OGP_TIME,              rxOgpTime },   
#endif
   { OGP_PRINT,             debugMsgHandler },   
   // software upgrade messages
   { OGP_START_UPGRADE,     startUpgrade  },
   { OGP_UPGRADE_PAGE,      upgradePage   },
   { OGP_VERIFY_UPGRADE,    verifyUpgrade },
   { OGP_REBOOT,            rebootApp     },
   // menu system messages
   { OGP_GET_MENUSET_NAME,  rxGetMenuSetName },
   { OGP_GET_MENU_COUNT,    rxGetMenuCount  },
   { OGP_GET_MENU_NAME,     rxGetMenuName  },
   { OGP_GET_MENU_OIDS,     rxGetMenuOids  },
   { OGP_GET_MENU_STATE,    rxGetMenuState },
   // SNMP mapping messages
   { OGP_GET_SNMP_BASE,     rxGetMibBaseOid },
   //{ OGP_GET_SNMP_BASE,     rxGetMibBaseOid2 }, //Ali-Add Test
   { OGP_GET_SNMP_OID,      rxGetMibObject },
   { OGP_GET_SNMP_TRAP,     rxGetTrapObject },
};
#define RXTABLESIZE (sizeof(msgHandlers)/sizeof(RxMsgHandler))

/**
 *  set up the CAN bus and configure the rx message dispatcher
 */
void setupCan(void)
{
   uint8 addr;

   // configure the receive dispatcher to use the table defined above
   initRxMsgProc(msgHandlers, RXTABLESIZE);

   // determine the OGP address for this card
   getAdcValue(0);
   addr = 16 + getSlotID();

   // initialize OGP to send via CAN
   ogpInit(addr, canSend);

   // initialize CAN to listen on the given address
   canInit(addr);
   canSetRxHandler(rxMsgProc);

   // configure the CAN driver to listen to extra addresses
   canAddRxAddress(OGP_ADDR_BCAST);
#ifdef FINC_AVR
   canAddRxAddress(OGP_ADDR_TRAP);
#endif
}

