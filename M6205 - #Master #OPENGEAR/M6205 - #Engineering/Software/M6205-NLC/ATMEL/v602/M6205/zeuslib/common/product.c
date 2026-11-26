// Filename: product.c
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
//      Functions to identify module type and supported upgrade types.


#include <iocan128v.h>
#include <macros.h>
#include <ctype.h>
#include <string.h>

#include "common/product.h"

// page containing base product info and partition table
#define BPI_PAGE           0x1DF

// size of the partition table
#define PARTABLE_OFFSET    128
#define PARTABLE_MAGIC    0xAB1987CD // magic tag denoting header

// length of fields in the product info table
#define BPI_SUPPLIER_LEN   32
#define BPI_FIELD_LEN      16
#define BPI_DESCRIPTOR_LEN 32

// offset from partition base address to fields in the product info table
#define BPI_SUPPLIER_LOC    0
#define BPI_HARDWARE_LOC   32
#define BPI_SERIALNUM_LOC  48   
#define BPI_PRODUCT_LOC    64   

// length of fields in the OEM info table
#define OEM_SUPPLIER_LEN   32
#define OEM_FIELD_LEN      16
#define OEM_SNMPBASE_LEN   32

// offset from partition base address to fields in the OEM info table
#define OEM_SUPPLIER_LOC    0   // OEM supplier - 32 bytes at 0   
#define OEM_BPITYPE_LOC    32   // matching product type - 16 bytes at 32
#define OEM_PRODUCT_LOC    48   // OEM product name - 16 bytes at 48
#define OEM_SNMPBASE_LOC   64   // OEM SNMP base - 32 bytes at 64

// offset from partition base address to fields in the product key table
#define KEY_PRODUCT_LOC    32

// empty string to be used for undefined quantities
#define EMPTY_STRING ""

// string to be used for undefined serial number
#define NO_SERIAL_NUMBER "n/a"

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

// pointers to the base product info in ROM
static const char* supplierName   = EMPTY_STRING;
static const char* productType    = EMPTY_STRING;
static const char* cardDescriptor = EMPTY_STRING;
static const char* mibBaseOid     = EMPTY_STRING;

// what kind of upgrades to accept
static uint8 upgradesAllowed = MAIN_SOFTWARE;

// flag to indicate if partition table header is valid
static boolean ptabOk = FALSE;

// place to store the partition table header
static PartitionTableHeader ptabHeader;

/**
 *  \fn     readFlashBytes(void* dest, uint16 page, uint16 offset, uint16 size)
 *  \brief  read some bytes from flash into RAM
 *  \param  dest - pointer to RAM structure where bytes are to be copied 
 *  \param  page - flash page to read 
 *  \param  offset - data offset from start of page 
 *  \param  size - number of bytes to read 
 *  \return void
 */
void readFlashBytes(void* dest, uint16 page, uint16 offset, uint16 size)
{
   if (dest != NULL)
   {
      uint8  saveRAMPZ = RAMPZ;
      uint8  saveSREG  = SREG;
      uint16 addr = (page << 8) + offset;
      // must disable interrupts while RAMPZ is changed
      // otherwise interrupt may access the wrong page of flash
      CLI();
      RAMPZ = (page >> 8) & 0x01;
      cmemcpyx(dest, (const char*) addr, size);
      RAMPZ = saveRAMPZ;
      SREG  = saveSREG;
   }
}

/**
 *  \fn     readFlashString(char* dest, uint16 page, uint16 offset, uint16 size)
 *  \brief  Read an ascii string from flash into RAM
 *          The first non-prinatble character is replaced with \0.
 *  \param  dest - location to copy the string 
 *  \param  page - flash page to read 
 *  \param  offset - data offset from start of page 
 *  \param  size - maximum number of bytes to read 
 *  \return void
 */
void readFlashString(char* dest, uint16 page, uint16 offset, uint16 size)
{
   if (dest != NULL && size > 0)
   {
      uint16 ix;
      uint16 last = size - 1;
      
      readFlashBytes(dest, page, offset, size);
      for (ix = 0; ix < last; ix++)
      {
         if (!isprint(dest[ix]))
            break;
      }
      
      dest[ix] = 0;
   }
}

/**
 *  \fn     char* copyConstString(char* dest, const char* source, uint16 len)
 *  \brief  copies a const string to a buffer in RAM with argument checking.
 *          If source is NULL, uses empty string.
 *          If dest is NULL, does not copy.
 *          Copies up to (len - 1) characters
 *  \param  dest - where to write the string
 *  \param  source - const string to be copied
 *  \param  len - max length to be copied (including terminating zero)
 *  \return pointer to dest
 */
char* copyConstString(char* dest, const char* source, uint8 len)
{
   if (dest != NULL && len > 0)
   {
      if (source == NULL)
         source = EMPTY_STRING;
      
      cstrncpy(dest, source, len);
      dest[len - 1] = 0;
   }
   
   return dest;
}

/**
 *  read the supplier name into the buffer provided
 */
char* readSupplierName(char* buffer, PartitionTableHeader *phead)
{
   // read the value from the oemPage first, default from bpiPage
   readFlashString(buffer, phead->oemPage, OEM_SUPPLIER_LOC, BPI_SUPPLIER_LEN);
   if (*buffer == 0)
      readFlashString(buffer, phead->bpiPage, BPI_SUPPLIER_LOC, BPI_SUPPLIER_LEN);
   return buffer;
}

/**
 *  \fn     char* getSupplierName(char* buffer)
 *  \brief  return the name of the supplier
 *  \param  buffer - character array to hold the name
 *                   length >= BPI_SUPPLIER_LEN
 *  \return pointer to buffer 
 */
char* getSupplierName(char* buffer)
{
   if (ptabOk)
      return readSupplierName(buffer, &ptabHeader);
   else
      return copyConstString(buffer, supplierName, BPI_SUPPLIER_LEN);
}

/**
 *  read the hardware product type into the buffer provided
 */
/*Ali-Rem Start char* readHardwareType(char* buffer, PartitionTableHeader *phead)
{
   readFlashString(buffer, phead->bpiPage, BPI_HARDWARE_LOC, BPI_FIELD_LEN);
   return buffer;
} //Ali-Rem End */

/** return the name of the hardware */
/*Ali-Rem Start char* getHardwareType(char* buffer)
{
   if (ptabOk)
      return readHardwareType(buffer, &ptabHeader);
   else
      return getProductType(buffer);
}//Ali-Rem End */

/**
 *  read the product type into the buffer provided
 */
char* readProductType(char* buffer, PartitionTableHeader *phead)
{
   // read the value from the keyPage first, default from bpipage
   readFlashString(buffer, phead->keyPage, KEY_PRODUCT_LOC, BPI_FIELD_LEN);
   if (*buffer == 0)
      readFlashString(buffer, phead->bpiPage, BPI_PRODUCT_LOC, BPI_FIELD_LEN);
   return buffer;
}

/** return the original name of the product */
char* getProductType(char* buffer)
{
   if (ptabOk)
      return readProductType(buffer, &ptabHeader);
   else
      return copyConstString(buffer, productType, BPI_FIELD_LEN);
}

/**
 *  copy the serial number to the buffer provided
 */
/*Ali-Rem Start char* readSerialNumber(char* buffer, PartitionTableHeader *phead)
{
   readFlashString(buffer, phead->bpiPage, BPI_SERIALNUM_LOC, BPI_FIELD_LEN);
   return buffer;
}//Ali-Rem End */

/** return the serial number of this card */
/*Ali-Rem Start char* getSerialNumber(char* buffer)
{
   if (ptabOk)
      return readSerialNumber(buffer, &ptabHeader);
   else
      return copyConstString(buffer, NO_SERIAL_NUMBER, BPI_SUPPLIER_LEN);
} //Ali-Rem End */

/**
 *  copy the SNMP base from the OEM area to the buffer provided
 */
char* readMibBaseOid(char* buffer, PartitionTableHeader *phead)
{
   // read the value from the oemPage first, default to product type
   readFlashString(buffer, phead->oemPage, OEM_SNMPBASE_LOC, OEM_SNMPBASE_LEN);
   return buffer;
}

/** return the base OID for the SNMP MIB */
char* getMibBaseOid(char* buffer)
{
   buffer[0] = 0;
   
   // read the value from the OEM area
   if (ptabOk)
      readMibBaseOid(buffer, &ptabHeader);
   
   // if nothing there, get the local value
   if (*buffer == 0)
      copyConstString(buffer, mibBaseOid, OEM_SNMPBASE_LEN);
   
   return buffer;
}

/**
 *  read the product name to the buffer provided
 */
char* readProductName(char* buffer, PartitionTableHeader *phead)
{
   // read the value from the oemPage first, default to product type
   readFlashString(buffer, phead->oemPage, OEM_PRODUCT_LOC, BPI_FIELD_LEN);
   
   if (*buffer == 0)
      readProductType(buffer, phead);

   return buffer;
}

/** return the product name to be reported */
char* getProductName(char* buffer)
{
   if (ptabOk)
      return readProductName(buffer, &ptabHeader);
   else
      return copyConstString(buffer, productType, BPI_FIELD_LEN);
}

/** copy the card descriptor to a string */
/*Ali-Rem Start char* getCardDescriptor(char* buffer)
{
   return copyConstString(buffer, cardDescriptor, BPI_DESCRIPTOR_LEN); 
} //Ali-Rem End */

/**
 *  \fn     boolean isSupportedUpgrade(unsigned char type)
 *  \brief  return true if the given upgrade type is supported
 *  \param  type - upgrade type to be checked - see definitions in product.h  
 *  \return TRUE if supported, FALSE otherwise
 */
/*Ali-Rem Start boolean isSupportedUpgrade(unsigned char type)
{
   return ((upgradesAllowed & BIT(type)) != 0);
} //Ali-Rem End */

/**
 *  \fn     setBaseProductInfo 
 *  \brief  set the base product info - what is reported if there is 
 *          no info stored in the card's product info area
 *  \param  supplier - supplier name (Ross)
 *  \param  product - original product name
 *  \param  descriptor - what this card does
 *  \param  mibBase - base OID for the SNMP MIB
 *  \param  upgradeTypes - what upgrade types are supported 
 *  \return void
 */
void setBaseProductInfo(const char* supplier,
                        const char* product,
                        const char* descriptor,
                        const char* mibBase,
                        uint8 upgradeTypes)
{
   supplierName    = supplier;
   productType     = product;
   cardDescriptor  = descriptor;
   mibBaseOid      = mibBase;
   upgradesAllowed = upgradeTypes;

   // read the partition table header and see if it is valid
   readFlashBytes(&ptabHeader, BPI_PAGE, PARTABLE_OFFSET, sizeof(ptabHeader));
   ptabOk = (ptabHeader.magic == PARTABLE_MAGIC);
}
                        

