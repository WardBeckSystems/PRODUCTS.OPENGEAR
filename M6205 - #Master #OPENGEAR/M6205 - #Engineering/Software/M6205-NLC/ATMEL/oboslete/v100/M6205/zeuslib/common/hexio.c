// Filename: hexio.c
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
//      Hex conversion functions.


#include "common/hexio.h"

/** read a half-byte from a string */
static unsigned char parseNibble(unsigned char val)
{
   unsigned char result = 0 - '0';
   if (val >= 'a')
      result = 10 - 'a';
   else if (val >= 'A')
      result = 10 - 'A';
   result += val;
   if (result > 0x0f)
      result = 0xff;
   return result;
}

/**
 * read a hex byte from a string
 * stops when it reads an illegal character
 * returns the LSB of the value read if more than 2 characters
 */
unsigned char parseByte(char* source)
{
   unsigned char val = 0;
   while (*source)
   {
      unsigned char nibble = parseNibble(*source);
      if (nibble > 0x0f)
         break;
      val = (val << 4) + nibble;
      source ++;
   }
   return val;
}

/**
 * read a long hex value from a string
 * stops when it reads an illegal character
 * returns the lesat significant 4 bytes of the value if more than 8 characters
 */
unsigned long parseHex(char* source)
{
   unsigned long val = 0;
   while (*source)
   {
      unsigned char nibble = parseNibble(*source);
      if (nibble > 0x0f)
         break;
      val = (val << 4) + nibble;
      source ++;
   }
   return val;
}
