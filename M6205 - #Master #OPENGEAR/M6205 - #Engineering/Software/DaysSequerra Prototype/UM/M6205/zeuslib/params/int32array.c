// Filename: int32array.c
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
//      Parameter database - integer 32 array parameter


#include <stdio.h>
#include <string.h>

#include "common/binio.h"
#include "params/int32array.h"
#include "params/paramdef.h"

/**
 *  return the current value of the array index
 *  as determined by getIndex()
 *  returns 0 if out of range
 */
static int getInt32ArrayIndex(Int32Array* param)
{
   int index = 0;
   if (param->getIndex != NULL)
      index = param->getIndex();
   if (index < 0 || index >= param->length)
      index = 0;
   return index;
}

/**
 *   get an array element as an int
 */
static int32 getInt32ArrayElement(Int32Array* param, int index)
{
   if (param->get != NULL)
      return param->get(index);
   else
      return param->dval;
}

/**
 *   get an array element as a string
 */
static char* getInt32ArrayElementString(Int32Array* param, int index, char* buff)
{
   Int32Constraint *constraint = param->constraint;
   int32 val = getInt32ArrayElement(param, index);

   if (constraint != NULL)
      constraint->impl->toString(param->constraint, val, buff);

   else
      csprintf(buff, "%d", val);

   return buff;
}

/**
 *   set the value of the specified array element
 */
static boolean setInt32ArrayElement(Int32Array* param, int index, int32 val)
{
   Int32Constraint *constraint = param->constraint;

   // if the value does not meet the constraint, reject it
   if (constraint != NULL && !constraint->impl->isValid(constraint, val))
   {
      return FALSE;
   }

   // if there is no set function, we cannot set it
   else if (param->set == NULL)
   {
      return FALSE;
   }

   // everything OK - set the value
   else
   {
      param->set(index, val);
      return TRUE;
   }
}

/**
 *   adjust the value of an element up or down by delta
 */
static int32 nudgeInt32ArrayElement(Int32Array* param, int index, int32 delta)
{
   Int32Constraint *constraint = param->constraint;
   int32 val = getInt32ArrayElement(param, index);

   if (constraint != NULL)
      val = constraint->impl->adjust(param->constraint, val, delta);
   else
      val += delta;

   if (param->set != NULL)
      param->set(index, val);

   return getInt32ArrayElement(param, index);
}

/**
 *   set the parameter to its default value
 */
static void defaultInt32Array(Int32Array* param)
{
   if (param->set != NULL)
   {
      int32 dval = param->dval;
      uint8 ix;
      for (ix = 0; ix < param->length; ix++)
      { 
         param->set(ix, dval);
      }
   }
}

/**
 *  encode the constraint info to the specified byte array
 *  implements ParamType.writeDesc().
 */
static uint8 encodeInt32Array(Param *param, char* buffer)
{
   Int32Array *iarray = (Int32Array*) param->data;
   Int32Constraint *constraint = iarray->constraint;
   if (constraint != NULL)
   {
      return constraint->impl->encode(constraint, buffer);
   }
   else
   {
      buffer[0] = 0;
      buffer[1] = 0;
      return 2;
   }
}

/**
 *  read the param value from the specified byte array
 *  implements ParamType.readValue().
 */
static boolean readInt32ArrayFromBuffer(Param *param, char* buffer, uint8 len)
{
   Int32Array* iarray = (Int32Array*) param->data;
   uint8 length = iarray->length;
   uint8 ix;
   
   // if there is no set function, we cannot set
   if (iarray->set == NULL)
   {
      return FALSE;
   }
   
   // check if there is enough data
   if (len < length * INT32_PARAM_SIZE)
   {
      return FALSE;
   }

   // make sure all elements are valid

   // set all elements
   else
   {
      for (ix = 0; ix < length; ix++)
      {
         int32 value = readUlong(&buffer[INT32_PARAM_SIZE * ix]);
         iarray->set(ix, value);
      }
      return TRUE;
   }
}

/**
 *  write the param value to the specified byte array
 *  implements ParamType.writeValue().
 */
static uint8 writeInt32ArrayToBuffer(Param *param, char* buffer)
{
   Int32Array* iarray = (Int32Array*) param->data;
   uint8 length = iarray->length;
   uint8 ix;
   
   for (ix = 0; ix < length; ix++)
   {
      int32 value = getInt32ArrayElement(iarray, ix);
      writeUlong(value, &buffer[INT32_PARAM_SIZE * ix]); 
   }

   return INT32_PARAM_SIZE * length;
}

/**
 *  read the specified array element from the byte array
 *  implements ParamType.readElement().
 */
static boolean readInt32ArrayElement(Param *param, uint8 index, char* buffer, uint8 len)
{
   Int32Array* iarray = (Int32Array*) param->data;

   // make sure there is enough data and index is in range   
   if (len >= INT32_PARAM_SIZE && index < iarray->length)
   {
      int32 value = readUlong(buffer);
      return setInt32ArrayElement(iarray, index, value);
   }
   else
      return FALSE;
}

/**
 *  write the specified array element to the byte array
 *  implements ParamType.writeElement().
 */
static boolean writeInt32ArrayElement(Param *param, uint8 index, char* buffer)
{
   Int32Array* iarray = (Int32Array*) param->data;

   // make sure that the index is in range   
   if (index < iarray->length)
   {
      int32 value = getInt32ArrayElement(iarray, index);
      writeUlong (value, buffer);
      return INT32_PARAM_SIZE;
   }
   else
      return 0;
}

/**
 *  adjust the param value up or down the specified number of steps
 *  implements ParamType.adjustValue().
 *
 *  this adjusts the element selected by getInt32ArrayIndex() 
 */
static void setInt32ArrayRelative(Param *param, int delta)
{
   Int32Array* iarray = (Int32Array*) param->data;
   int index = getInt32ArrayIndex(iarray);
   nudgeInt32ArrayElement(iarray, index, delta);
}

/**
 *  set the parameter to its default value
 *  implements ParamType.setDefault().
 */
static void setInt32ArrayToDefault(Param *param)
{
   defaultInt32Array((Int32Array*) param->data);
}

/**
 *  write the value as a formatted string
 *  implements ParamType.toString().
 *
 *  this displays the element selected by getInt32ArrayIndex() 
 */
static char* getInt32ArrayToString(Param *param, char *buffer)
{
   Int32Array* iarray = (Int32Array*) param->data;
   int index = getInt32ArrayIndex(iarray);
   return getInt32ArrayElementString(iarray, index, buffer);
}

/**
 *  get the data size
 *  implements ParamType.getSize().
 */
static uint8 getInt32ArraySize(Param *param)
{
   Int32Array* iarray = (Int32Array*) param->data;
   return INT32_PARAM_SIZE * iarray->length; 
}

/**
 *  Create a ParamType instance implementing Int32Array
 */
ParamType int32ArrayType =
{
   encodeInt32Array,
   readInt32ArrayFromBuffer,
   writeInt32ArrayToBuffer,
   readInt32ArrayElement,
   writeInt32ArrayElement,
   setInt32ArrayRelative,
   setInt32ArrayToDefault,
   getInt32ArrayToString,
   getInt32ArraySize,
   INT32_ARRAY_TYPE,
};
