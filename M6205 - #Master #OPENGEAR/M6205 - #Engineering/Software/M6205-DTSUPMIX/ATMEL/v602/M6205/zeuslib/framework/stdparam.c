// Filename: stdparam.c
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
//      This defines standard parameters used by all products.


#include <stdio.h>

#include "common/adclib.h"
#include "common/board.h"
#include "common/headroom.h"
#include "common/product.h"
#include "common/stackchk.h"
#include "common/errlog.h"

#include "params/intparam.h"
#include "params/intrange.h"
#include "params/intchoice.h"
#include "params/stringparam.h"
#include "params/paramdef.h"
#include "params/oids.h"

#include "framework/parman.h"
#include "framework/stdparam.h"

// EE tags associated with each persistent param
#define TAG_VERBOSITY       OID_VERBOSITY

//===========================================================================//
// product name
StringParam productStringParam =
{
   "Product",            // default value
   16,                   // maximum length
   getProductName,       // get function
   NULL,                 // set function
   NULL                  // constraint
};

Param productParam =
{
   "Product",           // name
   OID_PRODUCT_NAME,    // oid
   EETAG_NONE,          // read only
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_NONE,         // widget
   &stringParamType,    // type
   &productStringParam  // type-specific content
};

//===========================================================================//
// supplier name
StringParam supplierStringParam =
{
   "n/a",                // default value
   32,                   // maximum length
   getSupplierName,      // get function
   NULL,                 // set function
   NULL                  // constraint
};

Param supplierParam =
{
   "Supplier",          // name
   OID_SUPPLIER,        // oid
   EETAG_NONE,          // read only
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_NONE,         // widget
   &stringParamType,    // type
   &supplierStringParam  // type-specific content
};

//===========================================================================//
// serial number
/* Ali-Rem Start StringParam sernumStringParam =
{
   "n/a",                // default value
   20,                   // maximum length
   getSerialNumber,      // get function
   NULL,                 // set function
   NULL                  // constraint
};

Param sernumParam =
{
   "Serial Number",     // name
   OID_SERIAL_NUM,      // oid
   EETAG_NONE,          // read only
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_NONE,         // widget
   &stringParamType,    // type
   &sernumStringParam   // type-specific content
}; //Ali-Rem End */

//===========================================================================//
// board issue/rev
/* Ali-Rem Start char* getBoardInfo(char* buff)
{
   if (buff != NULL)
   {
      csprintf(buff, "%d%c",  getAdcBin(ADC_BOARDISSUE),
                              getAdcLetter(ADC_BOARDREV));
   }
   return buff;
}

StringParam boardStringParam =
{
   "board",              // default value
   16,                   // maximum length
   getBoardInfo,         // get function
   NULL,                 // set function
   NULL                  // constraint
};

Param boardRevParam =
{
   "Board Rev",         // name
   OID_BOARD_REV,       // oid
   EETAG_NONE,          // tag - store in RAM only
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_NONE,         // widget
   &stringParamType,    // type
   &boardStringParam    // type-specific content
}; //Ali-Rem End */

//===========================================================================//
// daughter board type
/*Ali-Rem Start IntParam optionCardIntParam =
{
   0,                    // default value
   getOptionCardType,    // get function
   NULL,                 // set function
   NULL                  // constraint
};

Param optionCardParam =
{
   "Option Board",      // name
   OID_DAUGHTER_TYPE,   // oid
   EETAG_NONE,          // tag
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_NONE,         // widget
   &intParamType,       // type
   &optionCardIntParam  // type-specific content
}; //Ali-Rem End */

//===========================================================================//
/* Ali-Rem Start StringParam rearModuleStringParam =
{
   "Unsupported",       // default value
   32,                  // maximum length
   getRearModuleName,   // get function
   NULL,                // set function
   NULL                 // constraint
};

Param rearModuleParam =
{
   "Rear Module",          // name
   OID_REAR_MODULE,        // oid
   EETAG_NONE,             // tag
   ACCESS_READONLY,        // access
   PRECISION_NONE,         // precision
   WIDGET_NONE,            // widget
   &stringParamType,       // type
   &rearModuleStringParam  // type-specific content
}; //Ali-Rem End */

//===========================================================================//
// software revision
StringParam softwareStringParam =
{
   "1.0",                // default value
   20,                   // maximum length
   getSoftwareRevString, // get function
   NULL,                 // set function
   NULL                  // constraint
};

Param softwareParam =
{
   "Software Rev",      // name
   OID_SOFTWARE_REV,    // oid
   EETAG_NONE,          // tag - store in RAM only
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_NONE,         // widget
   &stringParamType,    // type
   &softwareStringParam // type-specific content
};

//===========================================================================//
// current consumption
/*Ali-Rem Start IntParam currentIntParam =
{
   0,                   // default value
   getCardCurrent,      // get function
   NULL,                // set function
   NULL                 // constraint
};

Param currentParam =
{
   "Current (mA)",      // name
   OID_CURRENT,         // oid
   EETAG_NONE,          // tag
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_NONE,         // widget
   &intParamType,       // type
   &currentIntParam     // type-specific content
}; //Ali-Rem End */

//===========================================================================//
// supply voltage
/*Ali-Rem Start IntParam voltageIntParam =
{
   0,                   // default value
   getSupplyVoltage,    // get function
   NULL,                // set function
   NULL                 // constraint
};

Param voltageParam =
{
   "Voltage (mV)",      // name
   OID_VOLTAGE,         // oid
   EETAG_NONE,          // tag
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_NONE,         // widget
   &intParamType,       // type
   &voltageIntParam     // type-specific content
}; //Ali-Rem End */

//===========================================================================//
// free RAM
/* Ali-Rem Start IntParam ramIntParam =
{
   0,                   // default value
   getStackMargin,      // get function
   NULL,                // set function
   NULL                 // constraint
};

Param ramParam =
{
   "RAM available",     // name
   OID_STACK_MARGIN,    // oid
   EETAG_NONE,          // tag
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_NONE,         // widget
   &intParamType,       // type
   &ramIntParam         // type-specific content
}; //Ali-Rem End */

//===========================================================================//
// spare CPU capacity
/* Ali-Rem Start IntParam headroomIntParam =
{
   0,                   // default value
   getHeadroom,         // get function
   NULL,                // set function
   NULL                 // constraint
};

Param headroomParam =
{
   "CPU headroom",      // name
   OID_HEADROOM,        // oid
   EETAG_NONE,          // tag
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_NONE,         // widget
   &intParamType,       // type
   &headroomIntParam    // type-specific content
}; //Ali-Rem End */

//===========================================================================//
// which EE bank did we read
/*Ali-Rem Start IntParam eebankIntParam =
{
   0,                   // default value
   getEEbank,           // get function
   NULL,                // set function
   NULL                 // constraint
};

Param eebankParam =
{
   "EE bank",           // name
   OID_EEBANK,          // oid
   EETAG_NONE,          // tag
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_NONE,         // widget
   &intParamType,       // type
   &eebankIntParam      // type-specific content
}; //Ali-Rem End */

//===========================================================================//
// edit permission for configuration parameters
/* Ali-Rem Start const NamedChoice lockValues[] =
{
   {  EDIT_UNLOCKED,    "Unlocked" },
   {  EDIT_LOCKED,      "Locked" }
};

IntConstraint lockChoice = MAKE_INT_CHOICE(lockValues);

IntParam lockIntParam =
{
   EDIT_UNLOCKED,       // default value
   getEditPermission,   // get function
   setEditPermission,   // set function
   &lockChoice          // constraint
};

Param cardLockParam =
{
   "Edit permission",   // name
   OID_EDIT_PERMISSION, // oid
   OID_EDIT_PERMISSION, // tag
   ACCESS_READWRITE,    // access
   PRECISION_NONE,      // precision
   WIDGET_NONE,         // widget
   &intParamType,       // type
   &lockIntParam        // type-specific content
}; //Ali-Rem End */

//===========================================================================//
// error/debug verbosity setting
/*Ali-Rem Start const NamedChoice verbValues[] =
{
   {  LOG_DEBUG,   "Debug" },
   {  LOG_INFO,    "Info" },
   {  LOG_WARNING, "Warning" },
   {  LOG_ERROR,   "Error" },};

IntConstraint verbChoice = MAKE_INT_CHOICE(verbValues);

IntParam verbIntParam =
{
   LOG_DEFAULT,         // default value
   getLogVerbosity,     // get function
   setLogVerbosity,     // set function
   &verbChoice          // constraint
};

Param verbosityParam =
{
   "Log Verbosity",     // name
   OID_VERBOSITY,       // oid
   TAG_VERBOSITY,       // tag
   ACCESS_READWRITE,    // access
   PRECISION_NONE,      // precision
   WIDGET_NONE,         // widget
   &intParamType,       // type
   &verbIntParam        // type-specific content
}; //Ali-Rem End */


