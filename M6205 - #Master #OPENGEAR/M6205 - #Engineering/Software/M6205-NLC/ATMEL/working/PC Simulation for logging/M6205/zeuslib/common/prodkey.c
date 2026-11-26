// Filename: prodkey.c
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


#include <string.h>
#include "common/types.h"
#include "common/crc16.h"
#include "common/prodkey.h"

/**
 *  Map a hex digit to ASCII key character (skip 0, 1, O, I) 
 */
char keyCharOf(uint8 digit)
{
   digit = digit & 0x0f;

   if ((digit & 0x01) == 0) // even
      return 'B' + digit;
   else                     // odd
      return '2' + digit / 2;
}

/**
 *  Encode an integer key part into a string 
 */
void encodeKeyPart(uint16 keypart, char* instkey)
{
   int ix;
   for (ix = 0; ix < 4; ix++)
   {
      instkey[ix] = keyCharOf(keypart);
      keypart >>= 4;
   }
   instkey[ix] = 0;
}

/**
 *  Compute the CRC for a null-terminated ascii string 
 */
int getStringCrc(char* message, int crc)
{
   return getMessageCrc(message, strlen(message), crc);
}

/**
 *  Compute the installation key based on three input strings:
 *     sernum   = serial number
 *     product  = product code 
 *     prodinfo = extra product info
 *     instkey  = installation key - must be at least 9 characters
 */
void computeKey(char* sernum, char* product, char* prodinfo, char* instkey)
{
   // part one is CRC(sernum) ^ CRC(product) ^ CRC(prodkey)
   uint16 sernumCrc   = getStringCrc(sernum,  0);
   uint16 productCrc  = getStringCrc(product, 0);
   uint16 prodinfoCrc = getStringCrc(prodinfo, 0);
   uint16 partOne     = sernumCrc ^ productCrc ^ prodinfoCrc;
   // part two is CRC(sernum + product + prodkey)
   uint16 partTwo    = sernumCrc;
   partTwo = getStringCrc(product, partTwo);
   partTwo = getStringCrc(prodinfo,  partTwo);

   // encode the key into its ascii form
   encodeKeyPart(partOne, instkey);
   encodeKeyPart(partTwo, &instkey[4]);
}

/**
 *  Compute the CRC16 hash based on three input strings:
 */
void computeFeatureKey(char* sernum,   int sernumLen,
                       char* product,  int prodLen,
                       char* prodinfo, int prodInfoLen,
                       char* instkey)
{
   // part one is CRC(sernum) ^ CRC(product) ^ CRC(prodkey)
   uint16 sernumCrc   = getMessageCrc(sernum,   sernumLen,   0);
   uint16 productCrc  = getMessageCrc(product,  prodLen,     0);
   uint16 prodinfoCrc = getMessageCrc(prodinfo, prodInfoLen, 0);
   uint16 partOne     = sernumCrc ^ productCrc ^ prodinfoCrc;
   
   // part two is CRC(sernum + product + prodkey)
   uint16 partTwo    = sernumCrc;
   partTwo = getMessageCrc(product,  prodLen, partTwo);
   partTwo = getMessageCrc(prodinfo, prodInfoLen,  partTwo);

   // encode the key into its ascii form
   encodeKeyPart(partOne, instkey);
   encodeKeyPart(partTwo, &instkey[4]);
}

/**
 *  Verify the installation key sent as a file.
 */
boolean verifyInstallationKey(ProductKey *key)
{
   char testKey[9];
   computeKey(key->serialNumber, key->productCode, key->productInfo, testKey);
   return (strcmp(key->installKey, testKey) == 0);
}
