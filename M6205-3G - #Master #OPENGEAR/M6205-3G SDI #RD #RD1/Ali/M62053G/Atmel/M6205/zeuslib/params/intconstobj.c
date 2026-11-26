// Filename: intconstobj.c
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
//      External object type containing an IntConstraint.
//      See also extintconst.c.

 
#include "params/intconstobj.h"
#include "params/intconst.h"
#include "params/paramdef.h"
#include "common/binio.h"

/**
 *  write part of this object to the specified byte array
 */ 
static uint16 writeIntConstraintPart(ExternalObj *obj, uint16 *part, 
                                     char* buffer, uint16 maxlen)
{
   IntConstraint *constraint = (IntConstraint *) obj->data;
   uint16 count = 0;
   
   // first partition should include object type
   // if we insert that, we must shift the actual constraint data 2 bytes
   if (*part == 0)
   {
      writeUint(CONSTRAINT_OBJECT, buffer);
      count = 2;
      maxlen -= 2;
   }
   
   // delegate to the actual constraint
   if (constraint != NULL && constraint->impl != NULL)
   {
      count += constraint->impl->encodePart(constraint, part, 
                                            &buffer[count], maxlen);
   }
   // or encode NULL_CONSTRAINT
   else
   {
      buffer[2] = NULL_CONSTRAINT;
      buffer[3] = NULL_LENGTH;
      count += 2;
      *part = 0;
   }
      
   return count;
}

/**
 *  instance of this type for use by all objects containing an IntConstraint.
 */
ExternalObjType intConstraintObjectType =
{
   CONSTRAINT_OBJECT,      // what type of object it is
   writeIntConstraintPart, // encode the constraint to a buffer
};
