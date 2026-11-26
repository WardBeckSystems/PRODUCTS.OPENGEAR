// Filename: product.h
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
// $Revision: 1.1 $ $Date: 2009/05/08 16:00:47 $                            
//                                                                          
// Description:
//      Functions to identify product type and name and supported upgrade types.

 
#ifndef __PRODUCT_H
#define __PRODUCT_H

#include "Ross Video/types.h"
#include <macros.h>

// what types of upgrade are allowed 
#define MAIN_SOFTWARE  BIT(0)
#define MAIN_FIRMWARE  BIT(1)
#define DAUGHTER_SOFT  BIT(2)
#define DAUGHTER_FIRM  BIT(3)

/** return the name of the supplier */
char* getSupplierName(char* buffer);

/** return the name of the hardware */
char* getHardwareType(char* buffer);

/** return the original name of the product */
char* getProductType(char* buffer);

/** return the serial number of this card */
char* getSerialNumber(char* buffer);

/** return the base OID for the SNMP MIB */
char* getMibBaseOid(char* buffer);

/** return the product name to be reported */
char* getProductName(char* buffer);

/** return a description of the card functionality */
char* getCardDescriptor(char* buffer);

/** return the software revision */
char* getSoftwareRevString(char* buffer);

/** return true if the given upgrade type is supported */
boolean isSupportedUpgrade(unsigned char type);

/** set the base product info - what is reported by the above functions */
void setBaseProductInfo(const char* supplier,
                        const char* product,
                        const char* descriptor,
                        const char* mibOid,
                        uint8 upgradeTypes);
                        
#endif
