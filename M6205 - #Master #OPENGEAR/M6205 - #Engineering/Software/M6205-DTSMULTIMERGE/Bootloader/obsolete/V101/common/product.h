// Filename: product.h
// Project: OGP-SDK-AVR openGear AVR Software Development Kit for the Bootloader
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
// $Revision: 1.1 $ $Date: 2009/05/08 16:00:41 $                            
//                                                                          
// Description:
//      Implements functions related to product keys and product name info.
//      Also implements the flash partition table for the bootloader.


#ifndef __PRODUCT_H
#define __PRODUCT_H

#include "common/types.h"

// partition structure - should not really be public
// page containing base product info and partition table
#define BPI_PAGE           0x1DF

// size of the partition table
#define PARTABLE_OFFSET    128
#define PARTABLE_SIZE      8

// program partition
#define PROGRAM_PARTITION  0
#define PROGRAM_START      0
#define PROGRAM_SIZE       0x1DA
#define PROGRAM_SIGNATURE  PROGRAM_SIZE

// Partition holding product key information
#define PRODUCT_PARTITION  10
#define PRODUCT_START      0x1DE
#define PRODUCT_SIZE       1

// Partition holding OEM-specific product info
#define OEMINFO_PARTITION  11
#define OEMINFO_START      0x1DC
#define OEMINFO_SIZE       2

// spare partition for use by software (not used by boot loader)
#define SPARE_PARTITION    12
#define SPARE_START        0x1DB
#define SPARE_SIZE         1

/** look up a partition by number */
uint8 findPartition(uint16 partNum);

/** get the first page of the partition */
uint16 getPartitionStart(uint8 partix);

/** get the partition size in pages */
uint16 getPartitionSize(uint8 partix);

/** return a pointer to the hardware product code */
const char* getHardwareCode(void);

/** return a pointer to the serial number */
const char* getSerialNumber(void);

/** return a pointer to the current keyed product code */
const char* getProductCode(void);

/** return a pointer to the current keyed product code */
const char* getProductCodeConstant(void);

/** return the product name */
const char* getProductName(void);

/** copy a 16-byte product field to RAM */
void copyField(char* dest, const char* source);
void copyField2(char* dest, const char* source);

/** report product info via CAN */
void reportProductInfo(uint8 source, uint8 dest, uint8 msg,
                       uint16 len, uint8 *data);

//#define COBALT
#define WARD_BECK
//#define ROSS_VIDEO
					   
#ifdef WARD_BECK					   
#define WBS_PRODUCT_NAME  "M6205A-3G+MM" //Ali-Mod "D6204A"
#endif
#ifdef COBALT					   
#define WBS_PRODUCT_NAME  "9262"
#endif
#ifdef ROSS_VIDEO					   
#define WBS_PRODUCT_NAME  "DAC-8416"
#endif
					   
#endif
