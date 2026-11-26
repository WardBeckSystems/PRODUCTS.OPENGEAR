// Filename: extintconst.c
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
// $Revision: 1.1 $ $Date: 2009/05/08 16:00:55 $                            
//                                                                          
// Description:
//      External integer constraint.
//      This is used to wrap an integer constraint as an external object.

 
#include <stdio.h>

#include "params/intconst.h"
#include "params/paramdef.h"

#include "common/binio.h"

/**
 *  checks that value is valid according to the wrapped constraint
 */
static boolean isValueValid(IntConstraint *this, int val)
{
   IntConstraint *constraint = (IntConstraint *) this->cdata;

   if (constraint != NULL && constraint->impl != NULL)
      return constraint->impl->isValid(constraint, val);
   else 
      return TRUE;
}

/**
 *  adjust the value by the specified delta
 */
static int adjustValue(IntConstraint *this, int val, int delta)
{
   IntConstraint *constraint = (IntConstraint *) this->cdata;

   if (constraint != NULL && constraint->impl != NULL)
      return constraint->impl->adjust(constraint, val, delta);
   else 
      return val + delta;
}

/**
 *  write the value to the buffer provided and returns the buffer
 */
static char* writeValueToString(IntConstraint *this, int val, char* buff)
{
   IntConstraint *constraint = (IntConstraint *) this->cdata;
   
   if (constraint != NULL && constraint->impl != NULL)
      constraint->impl->toString(constraint, val, buff);

   else
      csprintf(buff, "%d", val);

   return buff;
}

/**
 *  encode the constraint to the buffer provided and return the buffer
 */
static uint8 encodeConstraint(IntConstraint *this, char* buff)
{
   ObjectID oid = this->length;  // oid is embedded as data hint

   buff[0] = EXTERNAL_CONSTRAINT;
   buff[1] = 2;
   writeUint(oid, &buff[2]);
   return 4;
}

/**
 *  encode the constraint to the buffer provided and return the buffer
 */
static uint8 encodePart(IntConstraint *this, uint16 *frag,
                        char* buff, uint16 maxlen)
{
   // encode only in fragment 0
   if (*frag == 0 && maxlen >= 4)
   {
      return encodeConstraint(this, buff);
   }
   else
   {
      *frag = 0;
      return 0;
   }
}

/**
 *  create an instance of this type for use by all external IntConstraints.
 */
IntConstraintType extIntConstraintType =
{
   EXTERNAL_CONSTRAINT,    // what type of constraint is it
   isValueValid,           // test if value is OK
   writeValueToString,     // write formatted value as a string
   adjustValue,            // adjust value up or down
   encodePart,             // encode the constraint to a buffer
   encodeConstraint        // encode the constraint to a buffer
};
