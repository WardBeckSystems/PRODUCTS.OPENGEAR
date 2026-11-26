// Filename: pstring.c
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
//      Functions for printable strings.


#include "common/types.h"

// define the printable range 0x20 - 0x7E
#define FIRST_PRINTABLE  0x20
#define LAST_PRINTABLE   0x7E

/**
 *  returns true if the argument is a printable character.
 */
boolean isprint(char arg)
{
   if (arg < FIRST_PRINTABLE) return FALSE;
   if (arg > LAST_PRINTABLE)  return FALSE;
   return TRUE;
}

/**
 *  Copies up to maxlen printable characters from src to dest.
 *  Size of dest must be at least maxlen + 1 to ensure that dest can always be
 *  null-terminated.  Returns dest.
 */
char* pstrncpy(char* dest, char* src, uint8 maxlen)
{
   uint8 ix;

   for (ix = 0; ix < maxlen; ix++)
   {
      char sch = src[ix];
      if (isprint(sch))
         dest[ix] = sch;
      else
         break;
   }
   dest[ix] = 0;
   return dest;
}

/**
 *  Copies up to maxlen printable characters from src (flash) to dest (RAM).
 *  Size of dest must be at least maxlen + 1 to ensure that dest can always be
 *  null-terminated.  Returns dest.
 */
char* cpstrncpy(char* dest, const char* src, uint8 maxlen)
{
   uint8 ix;

   for (ix = 0; ix < maxlen; ix++)
   {
      char sch = src[ix];
      if (isprint(sch))
         dest[ix] = sch;
      else
         break;
   }
   dest[ix] = 0;
   return dest;
}

