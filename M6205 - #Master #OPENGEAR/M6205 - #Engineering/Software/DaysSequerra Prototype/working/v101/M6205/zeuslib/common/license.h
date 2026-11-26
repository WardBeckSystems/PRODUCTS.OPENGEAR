// Filename: license.h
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
//      The functions related to Feature License.
//                                                                               /


#ifndef __LICENSE_H
#define __LICENSE_H

#include "common/types.h"

#include "params/oids.h"
#include "params/param.h"

#define REMOVE   "remove"
#define N_A      "n/a"
#define LICENSED "Licensed"

extern Param bootCountParam;

/**
 *  Function: getBootCount
 *    Get the boot count of the card.
 *  
 *  Return:
 *    The boot count.
 */
int getBootCount(void);

/**
 *  Function: setBootCount
 *    Set the boot count of the card.
 *  
 *  Param:
 *    The boot count.
 */
void setBootCount(int bootCount);

/**
 *  Function: incrementBootCount
 *    Increment the boot count of the card.
 */
void incrementBootCount(void);

/**
 *  Function: initReqCode
 *    Initialize the request code
 *
 *  Param:
 *    productId - product Id (2 byte)
 *    featureId - featrue Id (2 byte)
 */
void initReqCode(const char* productId, const char* featureId);

/**
 *  Function: createKeyReqCode
 *    Create the feature key request code.
 *
 *  Param:
 *    reqCode - the request code, (15 characters, 16-byte)
 *
 *  Return:
 *    return <reqCode>
 */
char* createKeyReqCode(char* reqCode);

/**
 *  Function: verifyKey
 *    Verify the feature key
 *
 *  Param:
 *    inputKey - the key needs to be verified (8 characters, 9-byte)
 *    permFlg  - the flag to verify the permanent key, otherwise temporary
 */
boolean verifyKey(char* inputKey, boolean permFlg);

#endif

