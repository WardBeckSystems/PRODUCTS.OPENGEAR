// Filename: floatparam.c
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
//      Parameter database - float parameter


#include <stdio.h>
#include <string.h>

#include "common/binio.h"
#include "params/floatparam.h" 
#include "params/paramdef.h"

/**
 *   get the parameter value as a float
 */
static float getFloatParamValue(FloatParam* param)
{
   if (param->get != NULL)
      return param->get();
   else
      return param->dval;
}

/**
 *   get the parameter value as a string
 */
static char* getFloatParamValueString(FloatParam* param, uint8 precision,
                                      char* buff)
{
   FloatConstraint *constraint = param->constraint;
   float val = getFloatParamValue(param);

   if (constraint != NULL && 4 <= constraint->length)
      constraint->impl->toString(constraint, val, precision, buff);
   else
      csprintf(buff, "%.2f", val);

   return buff;
}

/**
 *   this is a private function to set the value once validated
 */
static void setFloatParam(FloatParam* param, float val)
{
   if (param->set != NULL)
      param->set(val);
}

/**
 *   set the parameter value to the specified float
 */
static boolean setFloatParamValue(FloatParam* param, float val)
{
   FloatConstraint *constraint = param->constraint;

   // if the value does not meet the constraint, reject it
   if (constraint != NULL && !constraint->impl->isValid(constraint, val))
   {
      return FALSE;
   }

   else
   {
      setFloatParam(param, val);
      return TRUE;
   }
}

/**
 *   adjust the value up or down by delta
 */
static float nudgeFloatParam(FloatParam* param, uint8 precision, int delta)
{
   FloatConstraint *constraint = param->constraint;
   float val = getFloatParamValue(param);

   if (constraint != NULL)
      val = constraint->impl->adjust(constraint, precision, val, delta);
   else 
      val += delta;
   
   if (param->set != NULL)
      param->set(val);

   return getFloatParamValue(param);
}

/**
 *   set the parameter to its default value
 */
static void defaultFloatParam(FloatParam* param)
{
   setFloatParamValue(param, param->dval);
}

/**
 *  encode the descriptor info to the specified byte array
 *  implements ParamType.writeDesc().
 */
static uint8 encodeFloatParam(Param *param, char* buffer)
{
   FloatParam *fpar = (FloatParam*) param->data;
   FloatConstraint *constraint = fpar->constraint;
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
static boolean readFloatParamValue(Param *param, char* buffer, uint8 len)
{
   if (len >= FLOAT_PARAM_SIZE)
   {
      float value = readFloat(buffer);
      return setFloatParamValue((FloatParam*) param->data, value);
   }
   else
      return FALSE;
}

/**
 *  write the param value to the specified byte array
 *  implements ParamType.writeValue().
 */
static uint8 writeFloatParamValue(Param *param, char* buffer)
{
   float value = getFloatParamValue((FloatParam*) param->data);
   writeFloat(value, buffer);
   return FLOAT_PARAM_SIZE;
}

/**
 *  adjust the param value up or down the specified number of steps
 *  implements ParamType.adjustValue().
 */
static void setFloatParamRelative(Param *param, int delta)
{
   nudgeFloatParam((FloatParam*) param->data, param->precision, delta);
}

/**
 *  set the parameter to its default value
 *  implements ParamType.setDefault().
 */
static void setFloatParamToDefault(Param *param)
{
   defaultFloatParam((FloatParam*) param->data);
}

/**
 *  write the value as a formatted string
 *  implements ParamType.toString().
 */
static char* getFloatParamToString(Param *param, char *buffer)
{
   return getFloatParamValueString((FloatParam*) param->data,
                                   param->precision, buffer);
}

/**
 *  get the data size
 *  implements ParamType.getSize().
 */
static uint8 getFloatParamSize(Param *param)
{
   param = NULL;  // eliminate compiler warning
   return FLOAT_PARAM_SIZE;
}

/**
 *  Create a ParamType instance implementing FloatParam
 */
ParamType floatParamType =
{
   encodeFloatParam,
   readFloatParamValue,
   writeFloatParamValue,
   NULL,            // readElement:   array access is not supported
   NULL,            // writeElement:  array access is not supported
   setFloatParamRelative,
   setFloatParamToDefault,
   getFloatParamToString,
   getFloatParamSize,
   FLOAT_PARAM_TYPE,
};
