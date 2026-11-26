// Filename: upgrade.c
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
// $Revision: 1.1 $ $Date: 2009/05/08 16:01:00 $                            
//                                                                          
// Description:
//      Functions to handle the software upgrade process via OGP.
//      This version should be used for platform card variants which require
//      FPGA upgrade (in place of common/upgrade.c).


#include <macros.h>
#include <stdio.h> 
#include <string.h>
 
#include "common/types.h"
#include "common/binio.h"
#include "common/ogp.h"
#include "common/checkarg.h"
#include "common/crc16.h"
#include "common/product.h"
#include "common/process.h"
#include "common/upgrade.h"
#include "platform/serflash.h"

#define UPG_PAGE_SIZE      256
 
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
#define FPGA_WAIT_TIME   8000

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

// file scope variable keeps track of upgrade state
static unsigned char upgradeState = USTATE_NORMAL;
// file scope variable keeps track of upgrade state
static unsigned char upgradeType  = 0;
// which memory bank to write
static unsigned char memBank  = 0;

// file scope variables keep track of upgrade details
static char uploadHeader[UPLOAD_HEADER_LEN];
static UpgradeInfo upgradeInfo;

/**
 *  return true if the name matches this product name
 */
static boolean isCompatibleProduct(char* name)
{
   char buffer[32];
   
   if (name != NULL && strcmp(getProductType(buffer), name) == 0)
      return TRUE;
   else
      return FALSE;
}

/**
 *  send the "try-again-later" response
 */
void sendUpgradeWait(unsigned char dest, unsigned int millis)
{
   unsigned char message[3];
   message[0] = OGP_UPGRADE_WAIT;
   writeUint(millis, &message[1]);
   ogpSendMessage(dest, OGP_START_UPGRADE + OGP_RESPONSE, 3, message);
}

/**
 *  verify software upgrade
 */
void startUpgrade(unsigned char source, unsigned char dest, unsigned char msg,
                  unsigned int len, unsigned char *data)
{
   // what type of upgrade is being requested?
   unsigned char requestType;
   // structure to interpret the data
   UploadHeader *header = (UploadHeader *) data;
   flagUnusedArgument(dest);
   
   cprintf("starting upgrade...\n");
   
   // verify that this is the correct message
   if (msg != OGP_START_UPGRADE)
      return;
      
   // make sure the message is the right length
   if (len != UPLOAD_HEADER_LEN)
   {
      cprintf("start upgrade - length error\n");
      ogpSendErrorMessage(source, msg + OGP_RESPONSE, OGP_INVALID_LENGTH);
      return;
   }
   
   // extract the upgrade type from the message 
   requestType = header->partnum;
   cprintf("start upgrade - %s %d\n", header->name, requestType);
      
   // make sure the product type is correct
   if (!isCompatibleProduct(header->name))
   {
      cprintf("upgrade error - wrong product\n");
      ogpSendErrorMessage(source, msg + OGP_RESPONSE, OGP_INVALID_PRODUCT);
      return;
   }
      
   // make sure the upgrade type is supported
   if (!isSupportedUpgrade(requestType))
   {
      cprintf("upgrade error - wrong type\n");
      ogpSendErrorMessage(source, msg + OGP_RESPONSE, OGP_INVALID_UPGRADE);
      return;
   }
   
   // make sure we are not already busy with a different upgrade
   if ((upgradeState != USTATE_NORMAL) && (upgradeType != requestType))
   {
      cprintf("upgrade error - state %d %d\n", upgradeState, upgradeType);
      ogpSendErrorMessage(source, msg + OGP_RESPONSE, OGP_INVALID_STATE);
      return;
   }
   
   // if we are upgrading the main software, let the bootloader do it
   if (requestType == UTYPE_MAIN_SW)
   {
      cprintf("rebooting to upgrade software\n");
      sendUpgradeWait(source, AVR_WAIT_TIME);
      reboot(TRUE);
      return;
   }
   
   // if we are erasing, see if we are finished
   if (upgradeState == USTATE_ERASING)
   {
      // if still erasing, just say "later"
      if (sfmIsWriteInProgress(memBank))
      {
         cprintf("still erasing\n");
         sendUpgradeWait(source, FPGA_WAIT_TIME / 4);
         return;
      }
      // otherwise, mark it as erased
      cprintf("finished erasing\n");
      upgradeState = USTATE_ERASED;
   }

   // if we have finished erasing, save the info about this upgrade
   // we do not clear the ERASED bit until we write the first page
   if ((upgradeState & USTATE_ERASED) != 0)
   {
      memcpy(&uploadHeader, data, UPLOAD_HEADER_LEN);
      upgradeInfo.length   = readUlong(header->length);
      upgradeInfo.start    = SFM_START + readUlong(header->target);
      upgradeInfo.pages    = (upgradeInfo.length + UPG_PAGE_SIZE - 1) / UPG_PAGE_SIZE;   
      upgradeInfo.crc      = readUint(header->dcrc);

      upgradeState |= USTATE_UPGRADING;
      cprintf("ready to accept messages\n");
      ogpSendErrorMessage(source, msg + OGP_RESPONSE, OGP_OK);
   }
   
   // otherwise, start erasing and return "try later"
   else
   {
      cprintf("about to start erasing\n");
      upgradeState = USTATE_ERASING;
      upgradeType  = requestType;
      // main board to bank 0, daughter to bank 1
      memBank      = upgradeType / 2;
      sfmEraseAll(memBank);
      cprintf("started erasing\n");
      sendUpgradeWait(source, FPGA_WAIT_TIME);
   }
}

/**
 *  upgrade a page of software
 */
void upgradePage(unsigned char source, unsigned char dest, unsigned char msg,
                 unsigned int len, unsigned char *data)
{
   // what page to write
   unsigned long page;
   // what code we are updating
   unsigned char requestType;
   // structure to interpret the data
   PageHeader *header = (PageHeader *) data;

   flagUnusedArgument(dest);
   
   // verify that this is the correct message
   if (msg != OGP_UPGRADE_PAGE)
      return;

   // make sure the message is long enough
   if (len <= PAGE_HEADER_LEN)
   {
      ogpSendErrorMessage(source, msg + OGP_RESPONSE, OGP_INVALID_LENGTH);
      return;
   }
   
   // get the info from the message
   requestType = header->partnum;
   page = readUint(header->pagenum);
   
   if ((upgradeType != requestType) || (upgradeState & USTATE_UPGRADING) == 0)
   { 
      ogpSendReply(source, msg, PAGE_HEADER_LEN, data, OGP_INVALID_STATE);
      return;
   }

   // make sure the page is in range
   if (page > upgradeInfo.pages)
   {
      ogpSendReply(source, msg, PAGE_HEADER_LEN, data, OGP_INVALID_PAGE);
      return;
   }
   
   // now just write the page
   upgradeState = USTATE_UPGRADING;
   sfmWriteBytes(memBank, upgradeInfo.start + page * UPG_PAGE_SIZE,
                 &data[PAGE_HEADER_LEN], len - PAGE_HEADER_LEN);
   ogpSendReply(source, msg, PAGE_HEADER_LEN, data, OGP_OK);
}

/**
 *  compute the crc for the data stored in flash
 */
unsigned int getFirmwareCrc(unsigned long start, unsigned long length)
{
   char data[128];
   unsigned int crc = 0;
   unsigned int len = 128;

   while (length > 0)
   {
      if (length < 128)
         len = length;
      sfmReadBytes(memBank, start, data, len);
      crc = getMessageCrc(data, len, crc);
      
      length -= len;
      start  += len;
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

   flagUnusedArgument(dest);

   // verify that this is the correct message
   if (msg != OGP_VERIFY_UPGRADE)
      return;

   cprintf("verifying software upgrade\n");

   // make sure the message is long enough
   if (len < VERIFY_HEADER_LEN)
   {
      cprintf("verify message too short\n");
      ogpSendErrorMessage(source, msg + OGP_RESPONSE, OGP_INVALID_LENGTH);
      return;
   }

   // get the info from the message
   requestType = header->partnum;
  
   // make sure we are actually upgrading this code
   if ((upgradeType != requestType) || (upgradeState & USTATE_UPGRADING) == 0)
   { 
      cprintf("state error %d %d (%d)\n", upgradeState, upgradeType, requestType);
      ogpSendReply(source, msg, VERIFY_HEADER_LEN, data, OGP_INVALID_STATE);
      return;
   }
   
   cprintf("upgrade length is %ld\n", upgradeInfo.length);

   // read back the flash and compute the CRC
   crc = getFirmwareCrc(upgradeInfo.start, upgradeInfo.length);
   cprintf("crc is %04x\n", crc);
   
   // if crc is bad, notify the sender
   if (crc != upgradeInfo.crc)
   {
      cprintf("crc error expected %04x\n", upgradeInfo.crc);
      ogpSendReply(source, msg, VERIFY_HEADER_LEN, data, OGP_INVALID_CRC);
      return;
   }
   
   upgradeState = USTATE_VERIFIED;
   sfmWriteBytes(memBank, SFM_HEADOFF, uploadHeader, UPLOAD_HEADER_LEN);

   ogpSendReply(source, msg, VERIFY_HEADER_LEN, data, OGP_OK);
   cprintf("verified OK - wrote header\n");
}

/**
 *  reboot the application
 */
void rebootApp(unsigned char source, unsigned char dest, unsigned char msg,
               unsigned int len, unsigned char *data)
{
   flagUnusedArgument(dest);
   flagUnusedArgument(len);
   // verify that this is the correct message
   if (msg != OGP_REBOOT)
      return;
      
   // just send an acknowledgement and reboot   
   ogpSendReply(source, msg, 1, data, OGP_OK);

   reboot(FALSE);
}
