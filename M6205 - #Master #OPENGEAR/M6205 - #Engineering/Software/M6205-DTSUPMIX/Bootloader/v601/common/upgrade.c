// Filename: upgrade.c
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
//      Functions to handle the software upgrade process via CAN bus.
//      This version is for the bootloader - upgrades the AVR application. 

#include <ioCAN128v.h>

#include <macros.h>
#include <string.h>
 
#include "common/types.h"
#include "common/avrflash.h"
#include "common/binio.h"
#include "common/candrv.h"
#include "common/canmsg.h"
#include "common/crc16.h"
#include "common/process.h"
#include "common/prodkey.h"
#include "common/product.h"
#include "common/pstring.h"
#include "common/smallio.h"

#define UPG_PAGE_SIZE     ((unsigned long) FLASH_PAGE)
 
#define USTATE_NORMAL     0x00
#define USTATE_ERASING    0x01
#define USTATE_ERASED     0x02
#define USTATE_UPGRADING  0x04
#define USTATE_VERIFIED   0x08

#define UTYPE_MAIN_SW        0
#define UTYPE_MAIN_FW        1
#define UTYPE_DAUG_SW        2
#define UTYPE_DAUG_FW        3

// time in milliseconds to erase FPGA and prepare for upload
#define FPGA_WAIT_TIME   12000

// time in milliseconds to reboot AVR and prepare for upload 
#define AVR_WAIT_TIME      500

// the start upload header structure
typedef struct uphdr
{
   char name[16];    // product code
   char partnum;     // partition number
   char spare;       // spare byte
   char version[2];  // version major.minor
   char compat[4];   // compatibility
   char date[4];     // date in seconds since 1970
   char length[4];   // number of bytes to be uploaded
   char target[4];   // target address (ignored)
   char dcrc[2];     // crc16 for content
   char hcrc[2];     // crc16 for header
} UploadHeader;

#define UPLOAD_HEADER_LEN  sizeof(UploadHeader)

// the header for each uploaded page
typedef struct pghdr
{
   char rc;
   char partnum;
   char pagenum[2];
} PageHeader;

#define PAGE_HEADER_LEN  sizeof(PageHeader)

// the header for the verify command
typedef struct vhdr
{
   char rc;
   char partnum;
} VerifyHeader;

#define VERIFY_HEADER_LEN  sizeof(VerifyHeader)

// structure for holding the important info about the upgrade
typedef struct
{
   unsigned long length;
   unsigned long start;
   unsigned int  pages;
   unsigned int  crc;
} UpgradeInfo;

// structure for holding the important info about the upgrade
typedef struct
{
   unsigned int partNum;
   unsigned int firstPage;
   unsigned int pageCount;
} PartitionInfo;

// file scope variable keeps track of upgrade state
static unsigned char upgradeState = USTATE_NORMAL;

// file scope variables keep track of upgrade details
static char uploadHeader[UPLOAD_HEADER_LEN];
static UpgradeInfo upgradeInfo;
static PartitionInfo partitionInfo;

/**
 *  write the value to string, LSB first
 */
static void canReply(unsigned char dest, unsigned char msg,
                     unsigned char len, unsigned char* data,
                     unsigned char rc)
{
   data[CANMSG_RC_LOC] = rc;
   canSend(dest, msg | CANMSG_RESPONSE, len, data);
}

/**
 *  return true if the name matches this product name
 */
static boolean isCompatibleProduct(char* name, uint8 part)
{
   const char* productCode = getProductCode();
   
   // product upgrades are stamped by hardware
   if (part == PRODUCT_PARTITION)
      productCode = getHardwareCode();
   
   if (name != NULL && cstrcmpx(productCode, name) == 0)
   //if (name != NULL && strcmp(productCode, name) == 0)
      return TRUE;
   else
      return FALSE;
}

/**
 *  verify software upgrade
 */
void startUpgrade(unsigned char source, unsigned char dest, unsigned char msg,
                  unsigned int len, unsigned char *data)
{
   // what type of upgrade is being requested?
   unsigned char requestType;
   // partition index
   unsigned char partix;
   // structure to interpret the data
   UploadHeader *header = (UploadHeader *) data; 
   
   // verify that this is the correct message
   if (msg != CANMSG_START_UPGRADE)
      return;
      
   // make sure the message is the right length
   if (len != UPLOAD_HEADER_LEN)
   {
      sendCanErrorMessage(source, msg | CANMSG_RESPONSE, CAN_INVALID_LENGTH);
      return;
   }
   
   // extract the upgrade type from the message 
   requestType = header->partnum;
   partix = findPartition(requestType);
   
   // record the relevant partition info if found
   if (partix < PARTABLE_SIZE)
   {
      partitionInfo.partNum   = requestType;
      partitionInfo.firstPage = getPartitionStart(partix);
      partitionInfo.pageCount = getPartitionSize(partix);
   }
      
   // otherwise boot loader does not support this upgrade type
   else
   {
      sendCanErrorMessage(source, msg | CANMSG_RESPONSE, CAN_INVALID_UPGRADE);
      return;
   }
   
   // make sure the product type is correct
   if (!isCompatibleProduct(data, requestType))
   {
      sendCanErrorMessage(source, msg | CANMSG_RESPONSE, CAN_INVALID_PRODUCT);
      return;
   }
      
   // save the info about this upgrade
   memcpy(&uploadHeader, data, UPLOAD_HEADER_LEN);
   upgradeInfo.length   = readUlong(header->length);
   upgradeInfo.start    = partitionInfo.firstPage * UPG_PAGE_SIZE;
   upgradeInfo.pages    = (upgradeInfo.length + UPG_PAGE_SIZE - 1) / UPG_PAGE_SIZE;   
   upgradeInfo.crc      = readUint(header->dcrc);

   // make sure the upgrade can fit in the partition
   if (upgradeInfo.pages > partitionInfo.pageCount)
   {
      sendCanErrorMessage(source, msg | CANMSG_RESPONSE, CAN_INVALID_FILESIZE);
      return;
   } 
   
   // for software load, start a new upgrade by erasing the last flash page
   if (requestType == PROGRAM_PARTITION)
   {
      flashErasePage(PROGRAM_SIGNATURE);
   }

   upgradeState = USTATE_UPGRADING;
   canAddRxAddress(CAN_UPGRADE_ADDR);
   sendCanErrorMessage(source, msg | CANMSG_RESPONSE, CANRESP_OK);
}

/**
 *  upgrade a page of software
 */
void upgradePage(unsigned char source, unsigned char dest, unsigned char msg,
                 unsigned int len, unsigned char *data)
{
   // what page to write
   unsigned int page;
   // what code we are updating
   unsigned char requestType;
   // structure to interpret the data
   PageHeader *header = (PageHeader *) data; 
   
   // verify that this is the correct message
   if (msg != CANMSG_UPGRADE_PAGE)
      return;

   // make sure the message is long enough
   if (len <= PAGE_HEADER_LEN)
   {
      sendCanErrorMessage(source, msg | CANMSG_RESPONSE, CAN_INVALID_LENGTH);
      return;
   }
   
   // get the info from the message
   requestType = header->partnum;
   page = readUint(header->pagenum);
   
   if ((requestType  != partitionInfo.partNum) ||
       (upgradeState != USTATE_UPGRADING))
   { 
      canReply(source, msg, PAGE_HEADER_LEN, data, CAN_INVALID_STATE);
      return;
   }

   // make sure the page is in range
   if (page > upgradeInfo.pages)
   {
      canReply(source, msg, PAGE_HEADER_LEN, data, CAN_INVALID_PAGE);
      return;
   }
   
   // do security check on key upload
   if (partitionInfo.partNum == PRODUCT_PARTITION)
   {
      ProductKey *productKey = (ProductKey *) &data[PAGE_HEADER_LEN];
      
      // only check if there is a product code or signature provided
      // otherwise, we are just removing the key (no need for check)  
      if (isprint(productKey->productCode[0]) ||
          isprint(productKey->installKey[0]))
      {
         // reject the upgrade if serial number and key don't match
         // but always accept if productCode field is empty 
         if (cstrcmpx(getSerialNumber(), productKey->serialNumber) ||
		 //if (strcmp(getSerialNumber(), productKey->serialNumber) ||
             !verifyInstallationKey(productKey))
         {
            canReply(source, msg, PAGE_HEADER_LEN, data, CAN_INVALID_KEY);
            reboot(FALSE);
            return;
         }
      }
   }
   
   // now just write the page
   flashWritePage(partitionInfo.firstPage + page,
                  &data[PAGE_HEADER_LEN], len - PAGE_HEADER_LEN);
   canReply(source, msg, PAGE_HEADER_LEN, data, CANRESP_OK);
}

/**
 *  read back the load and compute the crc
 */
unsigned int getLoadCrc(unsigned long start, unsigned long length)
{
   char buffer[FLASH_PAGE];
   unsigned int crc = 0;
   unsigned long ix;
   
   for (ix = 0; ix < length; ix += FLASH_PAGE)
   {
      unsigned int page = (start + ix) >> 8;
      flashReadPage(page, buffer);
         
      if (ix + FLASH_PAGE <= length)
         crc = getMessageCrc(buffer, FLASH_PAGE, crc);
      else
         crc = getMessageCrc(buffer, length - ix, crc);
         
      WDR();
   }
   
   return crc;
}

/**
 *  verify software upgrade
 */
void verifyUpgrade(unsigned char source, unsigned char dest, unsigned char msg,
                   unsigned int len, unsigned char *data)
{
   // the upgrade type from the message
   unsigned char requestType;

   // crc for the code in flash
   unsigned int crc = 0;
   
   // loop counter for address
   unsigned long ix = 0;

   // structure to interpret the data
   VerifyHeader *header = (VerifyHeader *) data; 

   // verify that this is the correct message
   if (msg != CANMSG_VERIFY_UPGRADE)
      return;

   // make sure the message is long enough
   if (len < VERIFY_HEADER_LEN)
   {
      sendCanErrorMessage(source, msg | CANMSG_RESPONSE, CAN_INVALID_LENGTH);
      return;
   }

   // get the info from the message
   requestType = header->partnum;
  
   // make sure we are actually upgrading this code
   if ((requestType != partitionInfo.partNum) ||
       (upgradeState != USTATE_UPGRADING))
   { 
      canReply(source, msg, VERIFY_HEADER_LEN, data, CAN_INVALID_STATE);
      return;
   }
   
   // read back the flash and compute the CRC
   crc = getLoadCrc(upgradeInfo.start, upgradeInfo.length);
   
   // if crc is bad, notify the sender
   if (crc != upgradeInfo.crc)
   {
      canReply(source, msg, VERIFY_HEADER_LEN, data, CAN_INVALID_CRC);
      return;
   }
   
   // for the program partition, write the header to flash
   if (requestType == UTYPE_MAIN_SW)
   {
      // write the upload header to flash so we know we have a good load
      flashWritePage(PROGRAM_SIGNATURE, uploadHeader, UPLOAD_HEADER_LEN);
   }
   
   upgradeState = USTATE_VERIFIED;
   canRemoveRxAddress(CAN_UPGRADE_ADDR);
   canReply(source, msg, VERIFY_HEADER_LEN, data, CANRESP_OK);
}

/**
 *  reboot the application
 */
void rebootApp(unsigned char source, unsigned char dest, unsigned char msg,
               unsigned int len, unsigned char *data)
{
   // verify that this is the correct message
   if (msg != CANMSG_REBOOT)
      return;
      
   // just send an acknowledgement and reboot   
   canReply(source, msg, 1, data, CANRESP_OK);

//Ali-Rem   PORTB |= 0x08;
//Ali-Rem   PORTB &= ~0x02;
//Ali-Rem   PORTB &= ~0x04;
   
   reboot(FALSE);
}

/**
 *  return TRUE if current load is valid
 */
boolean isCurrentLoadValid(void)
{
   char buffer[FLASH_PAGE];
   flashReadPage(PROGRAM_SIGNATURE, buffer);
   return isCompatibleProduct(buffer, PROGRAM_PARTITION);
} 

