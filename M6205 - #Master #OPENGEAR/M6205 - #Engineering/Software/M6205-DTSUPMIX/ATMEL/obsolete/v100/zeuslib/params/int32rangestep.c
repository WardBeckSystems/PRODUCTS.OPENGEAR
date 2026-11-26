// Filename: int32rangestep.c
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
//      Integer range constraint.

 
#include <stdio.h>
#include <string.h>

#include "common/binio.h"
#include "params/int32rangestep.h"
#include "params/paramdef.h"

/**
 *  find position of value in the range in steps
 *  constraint data: 0 - min, 1 - max, 2 - step size 
 */
static int getStepsOf(Int32Constraint *this, int32 val)
{
   const int32 *limits = (const int32*) this->cdata;
   return (val - limits[0]) / limits[2];    
}
   
static int32 getValueOf (Int32Constraint *this, int steps)
{
   const int32 *limits = (const int32*) this->cdata;
   return limits[0] + limits[2] * steps;    
}

static int getMaxStepsOf (Int32Constraint *this)
{
   const int32 *limits = (const int32*) this->cdata;
   return (limits[1] - limits[0]) / limits[2];
}

/**
 *  checks that value falls within the min/max range
 */
static boolean isValidForIntRange(Int32Constraint *this, int32 val)
{
   const int32 *limits = (const int32*) this->cdata;
   int32 remainder = (val - limits[0]) % limits[2];  
   return (val >= limits[0] && val <= limits[1] && remainder == 0);   
}

/**
 *  adjusts int by the specified value (keeping as a valid value)
 */
static int32 adjustIntAsValid (Int32Constraint *this, int32 val, int delta)
{
   const int32 *limits = (const int32*) this->cdata;   
   int ix = getStepsOf (this, val);

   if (delta > 0)
   {
      ix ++;
   }
   else if (delta < 0)
   {
      ix --;
   }
   
   if (ix > getMaxStepsOf (this))
  {
	 ix = getMaxStepsOf (this);
  }
   else if (ix < 0)
   {
     ix = 0;
   }
   
   val = getValueOf(this, ix);
   
   return val;
}

/**
 *  writes the int to the buffer provided and returns the length
 */
static char* writeIntToString(Int32Constraint *this, int32 val, char* buff)
{
   this = NULL;  // eliminate compiler warning
   csprintf(buff, "%0.2f", val);
   return buff;
}

/**
 *  writes the constraint to the buffer provided and returns the length
 */
static uint8 encodeIntRange(Int32Constraint *this, char* buff)
{
   int ix;
   int clen = INT32_PARAM_SIZE * this->length;
   const int32 *limits = (const int32*) this->cdata;

   buff[0] = RANGE_STEP_CONSTRAINT;
   buff[1] = clen;
   for (ix = 0; ix < this->length; ix++)
   {
      writeUlong(limits[ix], &buff[2 + INT32_PARAM_SIZE * ix]);
   }

   return 2 + clen;
}

/**
 *  writes part of the constraint to the buffer provided and returns the length
 */
static uint8 encodeIntRangePart(Int32Constraint *this, uint16 *frag,
                                char* buff, uint16 maxlen)
{
   int bytesNeeded = 2 + INT32_PARAM_SIZE * this->length; 
   if (*frag == 0 && bytesNeeded <= maxlen)
   {
      return encodeIntRange(this, buff);
   }
   else
   {
      *frag = 0;
      return 0;
   }
}

/**
 *  create an instance of this type for use by all instances of IntRange.
 */
Int32ConstraintType int32RangeStepType =
{
   RANGE_STEP_CONSTRAINT,  // what type of constraint is it
   isValidForIntRange,     // test if value is OK
   writeIntToString,       // write formatted value as a string
   adjustIntAsValid,       // adjust value up or down
   encodeIntRange          // encode the constraint to a buffer
};