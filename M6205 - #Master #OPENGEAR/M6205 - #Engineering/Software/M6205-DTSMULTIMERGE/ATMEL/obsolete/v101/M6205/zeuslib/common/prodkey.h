// Filename: prodkey.h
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
//      Functions related to installable product keys.
//      Includes key verification algorithm.


#ifndef __PRODKEY_H
#define __PRODKEY_H

#define PKEY_FIELD_LEN     16
#define PKEY_SIZE          sizeof(ProductKey)

// structure defining a product and its installation keys
typedef struct pkey
{
   char hardwareCode[PKEY_FIELD_LEN];
   char serialNumber[PKEY_FIELD_LEN];
   char productCode[PKEY_FIELD_LEN];
   char productInfo[PKEY_FIELD_LEN];
   char issueDate[PKEY_FIELD_LEN];
   char installKey[PKEY_FIELD_LEN];
} ProductKey;

/**
 *  Compute the installation key based on three input strings:
 *     sernum   = serial number
 *     product  = product code
 *     prodinfo = extra product info
 *     instkey  = installation key - must be at least 9 characters
 */
void computeKey(char* sernum, char* product, char* prodinfo, char* instkey);

/**
 * Function: computeFeatureKey
 *  Compute the installation key based on three input strings:
 *
 * Param:
 *     sernum      - serial number
 *     sernumLen   - the length of sernum
 *     product     - product code 
 *     sernumLen   - the length of product
 *     prodinfo    - extra product info
 *     prodInfoLen - the length of prodinfo
 *     instkey     - the feature key - must be at least 9 characters
 */
void computeFeatureKey(char* sernum,   int sernumLen,
                       char* product,  int prodLen,
                       char* prodinfo, int prodInfoLen,
                       char* instkey);

/** Verify the installation key sent as a file. */
boolean verifyInstallationKey(ProductKey *pkey);

#endif
