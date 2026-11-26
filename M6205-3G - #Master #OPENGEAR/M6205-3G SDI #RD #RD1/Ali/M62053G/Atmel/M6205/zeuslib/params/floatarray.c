// Filename: floatarray.c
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
//      Parameter database - float array parameter
//                                                                               /


#include <stdio.h>
#include <string.h>

#include "common/binio.h"
#include "params/floatarray.h"
#include "params/paramdef.h"

/**
 *  return the current value of the array index
 *  as determined by getIndex()
 *  returns 0 if out of range
 */
static int getFloatArrayIndex(FloatArray* param)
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
static float getFloatArrayElement(FloatArray* param, int index)
{
   if (param->get != NULL)
      return param->get(index);
   else
      return param->dval;
}

/**
 *   get an array element as a string
 */
static char* getFloatArrayElementString(FloatArray* param, int index,
                                        uint8 precision, char* buff)
{
   FloatConstraint *constraint = param->constraint;
   float val = getFloatArrayElement(param, index);

   if (constraint != NULL)
      constraint->impl->toString(param->constraint, val, precision, buff);

   else
      csprintf(buff, "%d", val);

   return buff;
}

/**
 *   set the value of the specified array element
 */
static boolean setFloatArrayElement(FloatArray* param, int index, float val)
{
   FloatConstraint *constraint = param->constraint;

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
static float nudgeFloatArrayElement(FloatArray* param, uint8 precision,
                                    int index,         float delta)
{
   FloatConstraint *constraint = param->constraint;
   float val = getFloatArrayElement(param, index);

   if (constraint != NULL)
      val = constraint->impl->adjust(param->constraint, precision, val, delta);
   else
      val += delta;

   if (param->set != NULL)
      param->set(index, val);

   return getFloatArrayElement(param, index);
}

/**
 *   set the parameter to its default value
 */
static void defaultFloatArray(FloatArray* param)
{
   if (param->set != NULL)
   {
      float dval = param->dval;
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
static uint8 encodeFloatArray(Param *param, char* buffer)
{
   FloatArray *farray = (FloatArray*) param->data;
   FloatConstraint *constraint = farray->constraint;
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
static boolean readFloatArrayFromBuffer(Param *param, char* buffer, uint8 len)
{
   FloatArray* farray = (FloatArray*) param->data;
   uint8 length = farray->length;
   uint8 ix;
   
   // if there is no set function, we cannot set
   if (farray->set == NULL)
   {
      return FALSE;
   }
   // check if there is enough data
   if (len < length * FLOAT_PARAM_SIZE)
   {
      return FALSE;
   }
   // make sure all elements are valid
   // set all elements
   else
   {
      for (ix = 0; ix < length; ix++)
      {
         float value = readFloat(&buffer[FLOAT_PARAM_SIZE * ix]);
         farray->set(ix, value);
      }
      return TRUE;
   }
}

/**
 *  write the param value to the specified byte array
 *  implements ParamType.writeValue().
 */
static uint8 writeFloatArrayToBuffer(Param *param, char* buffer)
{
   FloatArray* farray = (FloatArray*) param->data;
   uint8 length = farray->length;
   uint8 ix;
   
   for (ix = 0; ix < length; ix++)
   {
      float value = getFloatArrayElement(farray, ix);
      writeFloat(value, &buffer[FLOAT_PARAM_SIZE * ix]); 
   }

   return FLOAT_PARAM_SIZE * length;
}

/**
 *  read the specified array element from the byte array
 *  implements ParamType.readElement().
 */
static boolean readFloatArrayElement(Param *param, uint8 index,
                                     char* buffer, uint8 len)
{
   FloatArray* farray = (FloatArray*) param->data;

   // make sure there is enough data and index is in range   
   if (len >= FLOAT_PARAM_SIZE && index < farray->length)
   {
      float value = readFloat(buffer);
      return setFloatArrayElement(farray, index, value);
   }
   else
      return FALSE;
}

/**
 *  write the specified array element to the byte array
 *  implements ParamType.writeElement().
 */
static boolean writeFloatArrayElement(Param *param, uint8 index, char* buffer)
{
   FloatArray* farray = (FloatArray*) param->data;

   // make sure that the index is in range   
   if (index < farray->length)
   {
      float value = getFloatArrayElement(farray, index);
      writeFloat(value, buffer);
      return FLOAT_PARAM_SIZE;
   }
   else
      return 0;
}

/**
 *  adjust the param value up or down the specified number of steps
 *  implements ParamType.adjustValue().
 *
 *  this adjusts the element selected by getFloatArrayIndex() 
 */
static void setFloatArrayRelative(Param *param, int delta)
{
   FloatArray* farray = (FloatArray*) param->data;
   int index = getFloatArrayIndex(farray);
   nudgeFloatArrayElement(farray, param->precision, index, delta);
}

/**
 *  set the parameter to its default value
 *  implements ParamType.setDefault().
 */
static void setFloatArrayToDefault(Param *param)
{
   defaultFloatArray((FloatArray*) param->data);
}

/**
 *  write the value as a formatted string
 *  implements ParamType.toString().
 *
 *  this displays the element selected by getFloatArrayIndex() 
 */
static char* getFloatArrayToString(Param *param, char *buffer)
{
   FloatArray* farray = (FloatArray*) param->data;
   int index = getFloatArrayIndex(farray);
   return getFloatArrayElementString(farray, index, param->precision, buffer);
}

/**
 *  get the data size
 *  implements ParamType.getSize().
 */
static uint8 getFloatArraySize(Param *param)
{
   FloatArray* farray = (FloatArray*) param->data;
   return FLOAT_PARAM_SIZE * farray->length; 
}

/**
 *  Create a ParamType instance implementing FloatArray
 */
ParamType floatArrayType =
{
   encodeFloatArray,
   readFloatArrayFromBuffer,
   writeFloatArrayToBuffer,
   readFloatArrayElement,
   writeFloatArrayElement,
   setFloatArrayRelative,
   setFloatArrayToDefault,
   getFloatArrayToString,
   getFloatArraySize,
   FLOAT_ARRAY_TYPE,
};

