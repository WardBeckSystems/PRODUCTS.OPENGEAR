// Filename: product.c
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


#include <string.h>

#include "common/types.h"
#include "common/adclib.h"
#include "common/binio.h"
#include "common/candrv.h"
#include "common/canmsg.h"
#include "common/prodkey.h"
#include "common/product.h"
#include "common/pstring.h"

// base product info - 64 bytes
#define BPI_SUPP_LEN      32
#define BPI_FIELD_LEN     16
#define BPI_SIZE          sizeof(BaseProductInfo)

// structure holding the basic info about a product (128 bytes)
typedef struct bpi
{
   char supplierName[BPI_SUPP_LEN];    // Ross Video
   char hardwareCode[BPI_FIELD_LEN];   // board name
   char serialNumber[BPI_FIELD_LEN];   // hardware serial number
   char productCode[BPI_FIELD_LEN];    // Ross product name
   char extField_1[BPI_FIELD_LEN];     // spare
   char extField_2[BPI_FIELD_LEN];     // spare
   char extField_3[BPI_FIELD_LEN];     // spare
} BaseProductInfo;

// structure holding the OEM info (64 bytes)
// the remainder of the OEM block is available for application purposes
typedef struct oem
{
   char supplierName[BPI_SUPP_LEN];    // OEM supplier name
   char productCode[BPI_FIELD_LEN];    // Ross product name
   char productName[BPI_FIELD_LEN];    // OEM product name
} OemProductInfo;

// structure holding all product info
// this includes base information, current product, and oem info
typedef struct bpirpt
{
   char  version[2];                    // boot loader version
   char  spare[BPI_FIELD_LEN - 2];      // 16-byte alignment
   char  supplierName[BPI_SUPP_LEN];    // original or oem
   char  hardwareCode[BPI_FIELD_LEN];   // from base product info
   char  serialNumber[BPI_FIELD_LEN];   // original serial number
   char  productCode[BPI_FIELD_LEN];    // from product key
   char  productName[BPI_FIELD_LEN];    // from oem lookup
} ProductReport;
#define PRODUCT_REPORT_SIZE sizeof(ProductReport)

// partition table header (16 bytes)
typedef struct ptab
{
   uint32 magic;        // boot loader / ptable version
   uint16 version;      // boot loader / ptable version
   uint16 bpiPage;      // where to find base product info
   uint16 keyPage;      // where to find product key info
   uint16 oemPage;      // where to find oem product info
   uint16 ptabOffset;   // offset to first partition table entry
   uint16 ptabSize;     // number of entries in partition table
} PartitionTableHeader;
#define PTAB_HEADER_SIZE sizeof(PartitionTableHeader)

// structure defining a separately addressable flash partition
typedef struct ptabEntry
{
   uint16 partNum;
   uint16 firstPage;
   uint16 pageCount;
   uint16 spare;
} PartitionEntry;

// page holding base product information

#define PARTINFO_OFFSET   BPI_SIZE   // location of partition table header

#define PARTABLE_MAGIC    0xAB1987CD // magic tag denoting header
#define PARTABLE_VERSION  1

#define UNDEFINED_PART    { 0xffff, 0xffff, 0xffff, 0xffff }

#define BLANK_32          { 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, \
                            0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, \
                            0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, \
                            0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff }

#define BLANK_MANUFACTR   BLANK_32

#define BLANK_FIELD       { 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, \
                            0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff }
#define BLANK_SERNUM      BLANK_FIELD


// BPI partition has fixed location, readable by bootloader and application
#pragma lit:bpipart
// structure holding the basic info about a product
/*const BaseProductInfo baseProductInfo =
{
   "Ross Video Ltd.",
   BLANK_FIELD,
   BLANK_FIELD,
   BLANK_SERNUM,
   BLANK_FIELD,
   BLANK_FIELD,
   BLANK_FIELD,
};*/
const BaseProductInfo baseProductInfo =
{
   "Ward-Beck Systems",
   BLANK_FIELD,
   BLANK_FIELD,
   WBS_PRODUCT_NAME,
   BLANK_FIELD,
   BLANK_FIELD,
   BLANK_FIELD,
};

// partition table meta-info for use by software
const PartitionTableHeader ptabHeader =
{
   PARTABLE_MAGIC,     // magic
   PARTABLE_VERSION,   // version
   BPI_PAGE,           // flash page for base product info
   PRODUCT_START,      // flash page for keyed product info
   OEMINFO_START,      // flash page for oem product info
   PTAB_HEADER_SIZE,   // offset to partition table
   PARTABLE_SIZE,      // max nmber of entries in partition table
};

// defines separately writable partitions available on this card
const PartitionEntry partitions[PARTABLE_SIZE] =
{
   { PROGRAM_PARTITION, PROGRAM_START, PROGRAM_SIZE, 0xffff },
   { PRODUCT_PARTITION, PRODUCT_START, PRODUCT_SIZE, 0xffff },
   { OEMINFO_PARTITION, OEMINFO_START, OEMINFO_SIZE, 0xffff },
   { SPARE_PARTITION,   SPARE_START,   SPARE_SIZE,   0xffff },
     UNDEFINED_PART, // 4
     UNDEFINED_PART, // 5
     UNDEFINED_PART, // 6
     UNDEFINED_PART, // 7
};
#pragma lit:lit

// key partition holds any uploaded product key
#pragma lit:keypart
const ProductKey currentProduct =
{
   BLANK_FIELD, // hardware code
   BLANK_FIELD, // serial number
   WBS_PRODUCT_NAME, // product code
   BLANK_FIELD, // product info
   BLANK_FIELD, // creation date
   BLANK_FIELD, // installation key
};
#pragma lit:lit

// OEM partition holds the OEM-specific product info
#pragma lit:oempart
const OemProductInfo oemProductInfo =
{
   BLANK_MANUFACTR, // manufacturer
   BLANK_FIELD,     // product code
   BLANK_SERNUM     // oem serial number
};
#pragma lit:lit

/**
 *  look up the partition by number
 *  returns 0xff (-1) if not found
 */
uint8 findPartition(uint16 partNum)
{
   uint8 ix;
   for (ix = 0; ix < PARTABLE_SIZE; ix++)
   {
      if (partitions[ix].partNum == partNum)
         return ix;
   }
   return 0xff;
}

/**
 * get the first page of the partition
 */
uint16 getPartitionStart(uint8 partix)
{
   if (partix < PARTABLE_SIZE)
      return partitions[partix].firstPage;
   else
      return 0x1ff;
}

/**
 * get the partition size in pages
 */
uint16 getPartitionSize(uint8 partix)
{
   if (partix < PARTABLE_SIZE)
      return partitions[partix].pageCount;
   else
      return 0;
}

/**
 *  return a pointer to the hardware product code
 */
const char* getHardwareCode(void)
{
   return baseProductInfo.hardwareCode;
}

/**
 *  return a pointer to the hardware product code
 */
const char* getSerialNumber(void)
{
   return baseProductInfo.serialNumber;
}

/**
 *  return a pointer to the current keyed product code
 */
const char* getProductCode(void)
{
   if (isprint(currentProduct.productCode[0]))
      return currentProduct.productCode;
   else
      return baseProductInfo.productCode;
}
/**
 *  return a pointer to the supplier name
 *  use OEM supplier if defined
 *  otherwise use the base name
 */
const char* getSupplierName(void)
{
   if (isprint(oemProductInfo.supplierName[0]))
      return oemProductInfo.supplierName;
   else
      return baseProductInfo.supplierName;
}

/**
 *  return a pointer to the product name
 *  use OEM product name if defined
 *  otherwise use the product code
 */
const char* getProductName(void)
{
   if (isprint(oemProductInfo.productName[0]))
      return oemProductInfo.productName;
   else
      return getProductCode();
}

/**
 *  copy a printable string from source (flash) to dest (RAM)
 */
void copyField(char* dest, const char* source)
{
   cpstrncpy(dest, source, BPI_FIELD_LEN - 1);
}

void copyField2(char* dest, const char* source)
{
   cpstrncpy(dest, source, BPI_SUPP_LEN - 1);
}

/**
 *  report product info via CAN
 */
void reportProductInfo(uint8 source, uint8 dest, uint8 msg,
                       uint16 len, uint8 *data)
{
   uint8 buffer[2 + PRODUCT_REPORT_SIZE];
   ProductReport *info = (ProductReport *)&buffer[2];
   buffer[0] = 0;
   buffer[1] = PRODUCT_REPORT_SIZE;
   writeUint(PARTABLE_VERSION, info->version);

   cpstrncpy(info->supplierName, getSupplierName(), BPI_SUPP_LEN - 1);
   copyField(info->hardwareCode, getHardwareCode());
   copyField(info->serialNumber, getSerialNumber());
   copyField(info->productCode,  getProductCode());
   copyField(info->productName,  getProductName());

   canSend(source, msg | CANMSG_RESPONSE, 2 + PRODUCT_REPORT_SIZE, buffer);
}
