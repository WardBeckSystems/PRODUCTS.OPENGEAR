// Filename: ztcmib.c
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
// $Revision: 1.1 $ $Date: 2009/05/08 16:00:42 $                            
//                                                                          
// Description:
//      Defines the SNMP MIB for the ZTC-8399.
//      SNMP OIDS are defined relative to the MIB Base OID.


#include "ztcmib.h"
#include "ztcoids.h"

#include "framework/parmenu.h"
#include "framework/snmpmap.h"

/** Table of SNMP OIDS for all devices */
NamedOid snmpOids[] =
{
//   { OID_SOFTWARE_REV,     "software rev" },
//   { OID_PRODUCT_NAME,     "product name" },
//   { OID_SUPPLIER,         "supplier name" },
//   { OID_HEADROOM,         "CPU headroom" },
//   { OID_STACK_MARGIN,     "stack margin" },
//   { OID_VOLTAGE,          "voltage" },
//   { OID_CURRENT,          "current" },

   { OID_BOARD_REV,        "1.2.1.1" },
   { OID_SIGNALSTATUS,     "1.2.1.2" },
   { OID_REAR_MODULE,      "1.2.1.3" },
   { OID_EEBANK,           "1.2.1.4" },

   { OID_CARDNAME,         "1.2.1.5" },
   { OID_RESET_ALL,        "1.2.1.6" },
   { OID_EDIT_PERMISSION,  "1.2.1.19" },
   { OID_FLOAT_HSLIDER,    "1.2.1.20" },
   
   // Group 3 - table 2
   // audio channel parameters
   { OID_ARRAY_DELAY,      "1.3.2.1.2"},
   //{ OID_ARRAY_GAIN,       "1.3.2.1.3"},
   // Group 3 - table 3
   //{ OID_ARRAY_GAIN,       "1.3.3.1.1"},
   // Group 5 - table 2
   { OID_ARRAY_SOURCE,       "1.5.2.1.2"},
   { OID_ARRAY_CHAN_STR_HOR, "1.5.2.1.3"},
   { OID_INT_ADDRESS_ARRAY,  "1.5.2.1.4"},
};

/** Table of SNMP traps for all devices */
NamedOid snmpTraps[] =
{
   { OID_SIGNALSTATUS,     "0.1" },
};

#define OIDCOUNT(table) (sizeof(table) / sizeof(NamedOid))

/**
 *  initialize the SNMP tables on startup
 */
void initZtcMib(void)
{
   initSnmpMap(snmpOids,  OIDCOUNT(snmpOids),
               snmpTraps, OIDCOUNT(snmpTraps));
}

