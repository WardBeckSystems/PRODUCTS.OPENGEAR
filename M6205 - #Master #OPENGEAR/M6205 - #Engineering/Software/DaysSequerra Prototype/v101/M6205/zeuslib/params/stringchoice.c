// Filename: stringchoice.c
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
// $Revision: 1.1 $ $Date: 2009/05/08 16:00:57 $                            
//                                                                          
// Description:
//      String choice constraint - provides a list of available strings
//                                 but does not enforce any constraint.

 
#include <stdio.h>
#include <string.h>

#include "common/binio.h"
#include "params/stringchoice.h"
#include "params/paramdef.h"

/**
 *  implements StringConstraintType.isValid()
 *  this constraint allows any value (except NULL)
 */
static boolean isValidString(StringConstraint *this, char* val)
{
   const char * const * choices = (const char * const *) this->cdata;
   return (val != NULL);
}

/**
 *  write out the constraint to the buffer
 */
static uint8 encodeStringChoice(StringConstraint *this, char* buffer)
{
   const char * const * choices = (const char * const *) this->cdata; 
   int numChoice = this->length;
   int ix;
   int offset;

   buffer[0] = STRING_CHOICE;
   buffer[1] = 0;
   writeUint(numChoice, &buffer[2]);
   
   offset = 4;

   for (ix = 0; ix < numChoice; ix++)
   {
      const char* choice = choices[ix];
      int namelen = cstrlen(choice) + 1;
      buffer[offset] = namelen;
      offset++;
      cstrcpy(&buffer[offset], choice);
      offset += namelen;
   }
   
   // write in the total length excluding type and length
   buffer[1] = offset - 2;
   return offset;
}

/**
 *  create an instance of this type for use by all instances of StringTable.
 */
StringConstraintType stringChoiceType =
{
   STRING_CHOICE,          // what type of constraint is it
   isValidString,          // function to test if value is OK
   encodeStringChoice,     // write the constraint to a buffer
};