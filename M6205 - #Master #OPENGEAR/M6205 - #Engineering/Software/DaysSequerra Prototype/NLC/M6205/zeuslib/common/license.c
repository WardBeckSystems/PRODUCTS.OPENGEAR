// Filename: license.c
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
//                                                                              /


#include "common/license.h"

#include <string.h>
#include <stdio.h>

#include "common/adclib.h"
#include "common/product.h"
#include "common/prodkey.h"

#include "framework/parman.h"

#include "params/intchoice.h"
#include "params/intparam.h"
#include "params/oids.h"
#include "params/paramdef.h"
#include "params/stringparam.h"

static const char FIVE_BITS[] = 
{ '0', '1', '2', '3', '4', '5', '6', '7',
  '8', '9', 'B', 'C', 'D', 'E', 'F', 'G',
  'H', 'J', 'K', 'L', 'M', 'N', 'P', 'Q',
  'R', 'S', 'T', 'V', 'W', 'X', 'Y', 'Z'};

#define PERM "PERM"
#define TEMP "TEMP"

static uint8 AVR_KEY_REQ[] =
{'0', '1',                     // manufacturer id
 0, 0,                         // product id
 0, 0,                         // feature id
 0, 0, 0, 0, 0, 0, 0           // hardward id
};

static int              m_bootCount;         // Boot count
//===========================================================================//
// BOOT COUNT
IntParam bootCountIntParam =
{
   0,                   // default value
   getBootCount,        // get function
   setBootCount,        // set function
   NULL                 // constraint
};

Param bootCountParam =
{
   "Boot Count",         // name
   OID_BOOTCOUNT,        // oid
   OID_BOOTCOUNT,        // tag
   ACCESS_READONLY,      // access
   PRECISION_NONE,       // precision
   WIDGET_NONE,          // widget
   &intParamType,        // type
   &bootCountIntParam    // type-specific content
};


char* createKeyReqCode(char* reqCode)
{
   char serNum[32];
   int bootCount;
   
   getSerialNumber(serNum);
   if (0 == cstrcmp(N_A, serNum))
      cstrcpy(reqCode, N_A);
   else
   {
      // Construct request code
      memcpy(reqCode, AVR_KEY_REQ, 13);
      // Put in the random number
      bootCount = getBootCount() % 0x01FF;
      reqCode[13] = FIVE_BITS[(bootCount >> 5) & 0x0F];
      reqCode[14] = FIVE_BITS[ bootCount & 0x1F];
      reqCode[15] = 0;
   }
   
   return reqCode;
}

/**    Verify the feature key */
boolean verifyKey(char* inputKey, boolean permFlg)
{
   char keyType[6];
   int  length;
   char serNum[32];
   char instKey[9];
   instKey[8] = 0;
   
   getSerialNumber(serNum);
   if (0 == cstrcmp(N_A, serNum))
      return FALSE;

   if (permFlg)
   {
      cstrcpy(keyType, PERM);
      length = 4;
   }
   else
   {
      int bootCount = getBootCount() % 0x01FF;
      cstrcpy(keyType, TEMP);
      length = 6;
      keyType[4] = FIVE_BITS[(bootCount >> 5) & 0x0F];
      keyType[5] = FIVE_BITS[ bootCount       & 0x1F];
   }
   
   computeFeatureKey(&(AVR_KEY_REQ[0]), 6,
                     &(AVR_KEY_REQ[6]), 7,
                     keyType, length,
                     instKey);
   
   return (0 == strcmp(instKey, inputKey));
}

/** Get the boot count of the card. */
int getBootCount(void)
{
   return m_bootCount;
}

/**
 *  Function: incrementBootCount
 *    Increment the boot count of the card.
 */
void incrementBootCount(void)
{
   m_bootCount = (m_bootCount + 1) % 0x01FF;
   reportParamValue(OID_BOOTCOUNT);
}

/** Set the boot count of the card. */
void setBootCount(int bootCount)
{
   m_bootCount = bootCount % 0x01FF;
}

/**    Initialize the request code */
void initReqCode(const char* productId, const char* featureId)
{
   int i;
   char serNum[32];
   
   getSerialNumber(serNum);
   if (0 == cstrcmp(N_A, serNum))
      return;
   else
   {
      char hardwareId[9];
      char product[] = {'R', 'o', 's', 's', 0};
      char prodinfo[] = {'A', 'V', 'R', 0};
      
      cstrcpy(&AVR_KEY_REQ[2], productId);    // set product id
      cstrcpy(&AVR_KEY_REQ[4], featureId);    // set feature id
      
      computeKey(serNum, product, prodinfo, hardwareId);
      // Put in the 1st 7 number
      for (i = 0; i < 7; i++)
      {
         AVR_KEY_REQ[6 + i] = FIVE_BITS[hardwareId[i] & 0x1F];
         AVR_KEY_REQ[6 + i] = FIVE_BITS[hardwareId[i] & 0x1F];
      }
   }
}

