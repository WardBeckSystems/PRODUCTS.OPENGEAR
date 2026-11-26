// Filename: floatrange.c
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
// $Revision: 1.1 $ $Date: 2009/05/08 16:00:56 $                            
//                                                                          
// Description:
//      Float range constraint.

 
#include <math.h>
#include <stdio.h>
#include <string.h>

#include "common/binio.h"
#include "params/floatrange.h"
#include "params/paramdef.h"

/**
 *  checks that value falls within the min/max range
 */
static boolean isValidForFloatRange(FloatConstraint *this, float val)
{
   const float *limits = (const float*) this->cdata;
   return (val >= limits[0] && val <= limits[1]);
}

/**
 *  adjusts value by the specified amount, keeping it within the range
 */
static float adjustFloatInRange(FloatConstraint *this, uint8 precision,
                                float val, int delta)
{
   const float *limits = (const float*) this->cdata;

   val += delta / exp10f(precision);

   if (val > limits[1])
      val = limits[1];
   else if (val < limits[0])
      val = limits[0];

   return val;
}

/**
 *  writes the formatted value to the buffer provided 
 */
static char* writeFloatToString(FloatConstraint *this, float val,
                                uint8 precision, char* buff)
{
   const float *limits = (const float*) this->cdata;
   // (realValue / dispValue)
   float multiple_f;
   char  fmt[6];
   float dispVal_f;
   
   if (4 > this->length)
   {
      // No display value in the constraint
      csprintf(buff, "%.2f", val);
   }
   else
   {
      multiple_f = (limits[1] - limits[0]) / (limits[3] - limits[2]);
      // Figure out the precision
      if ( 1. < multiple_f)
         precision +=  ceilf(log10f(multiple_f));
      csprintf(fmt, "%%#.%df", precision);
      
      // Calculate the display value
      dispVal_f = limits[2] + (val - limits[0]) / multiple_f;
      dispVal_f = fround(dispVal_f * exp10f(precision)) / exp10f(precision);
      sprintf(buff, fmt, dispVal_f);
   }
   return buff;
}

/**
 *  encodes the constraint to the buffer provided and returns the length
 */
static uint8 encodeFloatRange(FloatConstraint *this, char* buff)
{
   int ix;
   int clen = FLOAT_PARAM_SIZE * this->length;
   const float *limits = (const float*) this->cdata;

   buff[0] = RANGE_CONSTRAINT;
   buff[1] = clen;
   for (ix = 0; ix < this->length; ix++)
      writeFloat(limits[ix], &buff[2 + FLOAT_PARAM_SIZE * ix]);

   return 2 + clen;
}

/**
 *  create an instance of this type for use by all instances of FloatRange.
 */
FloatConstraintType floatRangeType =
{
   RANGE_CONSTRAINT,       // what type of constraint is it
   isValidForFloatRange,   // test if value is OK
   writeFloatToString,     // write formatted value as a string
   adjustFloatInRange,     // adjust value up or down
   encodeFloatRange        // encode the constraint to a buffer
};

