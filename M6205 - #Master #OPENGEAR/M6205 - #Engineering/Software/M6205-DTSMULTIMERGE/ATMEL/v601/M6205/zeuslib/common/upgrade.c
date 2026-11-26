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
// $Revision: 1.1 $ $Date: 2009/05/08 16:00:48 $                            
//                                                                          
// Description:
//      Functions to handle the software upgrade process via OGP.
//      This file is


#include <macros.h>
#include <stdio.h>
#include <string.h>

#include "common/types.h"
#include "common/binio.h"
#include "common/ogp.h"
#include "common/product.h"
#include "common/process.h"

#include "common/as.h" //Ali-Add

#define UTYPE_MAIN_SW        0
#define UTYPE_FPGA_SW		 1 //Ali-Add

// time in milliseconds to reboot AVR and prepare for upload
#define AVR_WAIT_TIME      500

// offset to info in the start upgrade message
#define UST_TYPE_LOC    16

// offset to info in the upgrade page message
#define UPG_LENGTH       4

//Ali-Add Start
#define NO	   0
#define YES    1

static uint8 alteraProgStart = NO;
static uint8 alteraProgComplete = NO;
static uint8 alteraEraseStart = NO;
static uint8 alteraEraseComplete = NO;
static uint8 alteraProgReady = NO;
static uint8 pageVerified = 1;
static uint8 alteraProgVerified = 1;

uint8 hasAlteraProgStart(void)
{
   return alteraProgReady;
}   
//Ali-Add End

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
 *  return true if the name matches this product type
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
 *  verify software upgrade
 */
void startUpgrade(unsigned char source, unsigned char dest, unsigned char msg,
                  unsigned int len, unsigned char *data)
{
   // what type of upgrade is being requested?
   unsigned char requestType;
   dest &= OGP_ADDRESS_MASK;

//   cprintf("starting upgrade...\n");

   // verify that this is the correct message
   if (msg != OGP_START_UPGRADE)
      return;

   // make sure the message is the right length
   if (len != OGP_START_UPGRADE_LEN)
   {
      cprintf("start upgrade - length error\n");
      ogpSendErrorMessage(source, msg + OGP_RESPONSE, OGP_INVALID_LENGTH);
      return;
   }

   // extract the upgrade type from the message
   requestType = data[UST_TYPE_LOC];
//Ali-Rem   cprintf("start upgrade - %s %d\n", data, requestType);

   // make sure the product type is correct
   if (!isCompatibleProduct(data))
   {
      cprintf("upgrade error - wrong product\n");
      ogpSendErrorMessage(source, msg + OGP_RESPONSE, OGP_INVALID_PRODUCT);
      return;
   }

   // if we are upgrading the main software, let the bootloader do it
   if (requestType == UTYPE_MAIN_SW)
   {
      cprintf("rebooting to upgrade software\n");
      sendUpgradeWait(source, AVR_WAIT_TIME);
      reboot(TRUE);
   }

//Ali-Add Start
   else if (requestType == UTYPE_FPGA_SW)
   {
      if ((alteraEraseStart == YES) && (alteraEraseComplete == NO))
	  {
	     if (asIsEraseComplete())
		 {
		    alteraEraseComplete = YES;
			alteraEraseStart = NO;
		 } 	
	  }

	  if (alteraProgReady == NO)
	  {
	     asMain();
         asBulkErase();
		 alteraEraseStart = YES;
		 alteraProgReady = YES;
		 sendUpgradeWait(source, 20000);
      } 
	  else if (alteraEraseComplete == YES)
	  {
         unsigned char message[1];
		 
		 alteraProgStart = YES;
         message[0] = OGP_OK;
         ogpSendMessage(source, OGP_START_UPGRADE + OGP_RESPONSE, 1, message);
	  } 
	  else 
	  {
		 sendUpgradeWait(source, 20000);
	  }
	  
   }
//Ali-Add End   
   // make sure the upgrade type is supported
   else
   {
      cprintf("upgrade error - wrong type\n");
      ogpSendErrorMessage(source, msg + OGP_RESPONSE, OGP_INVALID_UPGRADE);
   }
}

/**
 *  upgrade a page of software
 */
void upgradePage(unsigned char source, unsigned char dest, unsigned char msg,
                 unsigned int len, unsigned char *data)
{
//Ali-Add Start
   unsigned char requestType;
   int pageNum;
   int bytesNum;
   char *pData;
   uint8 finish;
   
   dest &= OGP_ADDRESS_MASK;
   
   if (msg != OGP_UPGRADE_PAGE)
      return;

   requestType = data[1];

   if (requestType == UTYPE_FPGA_SW)
   {
      unsigned char message[4];

      bytesNum = len - 4;
	  pageNum = data[2] * 256 + data[3];
      pData = (char *)(data + 4);
	  asProg(pData, pageNum, bytesNum);
	  finish = asIsEraseComplete();
	  
	  while (!finish)
	     finish = asIsEraseComplete();
	  pageVerified = asVerify(pData, pageNum, bytesNum);
	  alteraProgVerified &= pageVerified;
      
	  message[0] = OGP_OK;
	  message[1] = requestType;
      message[2] = data[2];
	  message[3] = data[3];
      ogpSendMessage(source, OGP_UPGRADE_PAGE + OGP_RESPONSE, 4, message);
   }
   else
   {
//Ali-Add End
   dest &= OGP_ADDRESS_MASK;
   len = 0;  // mask compiler warnings

   // report a state error, since upgrades are only handled by boot loader
   ogpSendReply(source, msg, UPG_LENGTH, data, OGP_INVALID_STATE);
   }//Ali-Add
}

/**
 *  verify software upgrade
 */
void verifyUpgrade(unsigned char source, unsigned char dest, unsigned char msg,
                   unsigned int len, unsigned char *data)
{
//Ali-Add Start
   unsigned char requestType;
   dest &= OGP_ADDRESS_MASK;

   if (msg != OGP_VERIFY_UPGRADE)
      return;

   requestType = data[1];

   if (requestType == UTYPE_FPGA_SW)
   {
      unsigned char message[2];

//      cprintf("FPGA verify upgrade\n");
	  
      alteraProgStart = NO;
	  alteraProgComplete = NO;
	  alteraEraseStart = NO;
	  alteraEraseComplete = NO;
	  alteraProgReady = NO;
	  pageVerified = 1;
      asProgramDone();
      if (alteraProgVerified)
	     message[0] = OGP_OK;
	  else
	     message[1] = OGP_INVALID_CRC;
		 	 
	  message[1] = requestType;
	  alteraProgVerified = 1;
      
	  ogpSendMessage(source, OGP_VERIFY_UPGRADE + OGP_RESPONSE, 2, message);
//      reboot(FALSE);
   }
   else
   {
//Ali-Add End
   dest &= OGP_ADDRESS_MASK;
   len = 0;  // mask compiler warnings

   // report a state error, since upgrades are only handled by boot loader
   ogpSendReply(source, msg, UPG_LENGTH, data, OGP_INVALID_STATE);
   } //Ali-Add
}

/**
 *  reboot the application
 */
void rebootApp(unsigned char source, unsigned char dest, unsigned char msg,
               unsigned int len, unsigned char *data)
{
   dest &= OGP_ADDRESS_MASK;
   len = 0;  // mask compiler warnings

   // verify that this is the correct message
   if (msg != OGP_REBOOT)
      return;

   // just send an acknowledgement and reboot
   ogpSendReply(source, msg, 1, data, OGP_OK);

   reboot(FALSE);
}
