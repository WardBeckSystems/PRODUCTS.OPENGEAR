// Filename: stringparam.c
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
//      Parameter database - string parameter


#include <stdio.h>
#include <string.h>

#include "params/stringparam.h" 
#include "params/paramdef.h"
#define MAX_STRING_LENGTH  32

/**
 *   get the parameter value
 */
static char* getStringParamValue(StringParam* param, char* buffer)
{
   buffer[0] = 0;
   // call the accessor function if it exists
   if (param->get != NULL)
   {
      param->get(buffer);
   }
   // otherwise just use the default value
   else
   {
      cstrncpy(buffer, param->dval, param->maxlen);
      buffer[param->maxlen - 1] = 0;
   }
   return buffer;
}

/**
 *   get the parameter value as a string
 */
static char* getStringParamValueString(StringParam* param, char* buff)
{
   // it is already a string
   return getStringParamValue(param, buff);
}

/**
 *   this is a private function to set the value once validated
 */
static void setStringParam(StringParam* param, char* val)
{
   if (param->set != NULL)
      param->set(val);
}

/**
 *   set the parameter value to the specified float
 */
static boolean setStringParamValue(StringParam* param, char* val)
{
   StringConstraint *constraint = param->constraint;

   // if the value does not meet the constraint, reject it
   if (constraint != NULL && !constraint->impl->isValid(constraint, val))
   {
      return FALSE;
   }

   else
   {
      setStringParam(param, val);
      return TRUE;
   }
}

/**
 *   set the parameter to its default value
 */
static void defaultStringParam(StringParam* param)
{
   // we have to copy the const string into a RAM string
   char buffer[MAX_STRING_LENGTH];
   cstrncpy(buffer, param->dval, MAX_STRING_LENGTH);
   buffer[MAX_STRING_LENGTH - 1] = 0;
   setStringParamValue(param, buffer);
}

/**
 *  encode the descriptor info to the specified byte array
 *  implements ParamType.writeDesc().
 */
static uint8 encodeStringParam(Param *param, char* buffer)
{
   StringParam *spar = (StringParam*) param->data;
   StringConstraint *constraint = spar->constraint;
   if (constraint != NULL)
   {
      return constraint->impl->encode(constraint, buffer);
   }
   else
   {
      buffer[0] = NULL_CONSTRAINT;
      buffer[1] = NULL_LENGTH;
      return 2;
   }
}

/**
 *  read the param value from the specified byte array
 *  implements ParamType.readValue().
 */
static boolean readStringParamValue(Param *param, char* buffer, uint8 len)
{
   len = 0;  // eliminate compiler warning
   return setStringParamValue((StringParam*) param->data, buffer);
}

/**
 *  write the param value to the specified byte array
 *  implements ParamType.writeValue().
 */
static uint8 writeStringParamValue(Param *param, char* buffer)
{
   getStringParamValue((StringParam*) param->data, buffer);
   return strlen(buffer) + 1;
}

/**
 *  adjust the param value up or down the specified number of steps
 *  implements ParamType.adjustValue().
 */
static void setStringParamRelative(Param *param, int delta)
{
   // cannot perform relative set on a string
}

/**
 *  set the parameter to its default value
 *  implements ParamType.setDefault().
 */
static void setStringParamToDefault(Param *param)
{
   defaultStringParam((StringParam*) param->data);
}

/**
 *  write the value as a formatted string
 *  implements ParamType.toString().
 */
static char* getStringParamToString(Param *param, char *buffer)
{
   return getStringParamValueString((StringParam*) param->data, buffer);
}

/**
 *  get the data size
 *  implements ParamType.getSize().
 */
static uint8 getStringParamSize(Param *param)
{
   StringParam *spar = (StringParam *) param->data;
   return spar->maxlen;
}

/**
 *  Create a ParamType instance implementing StringParam
 */
ParamType stringParamType =
{
   encodeStringParam,
   readStringParamValue,
   writeStringParamValue,
   NULL,            // readElement:   array access is not supported
   NULL,            // writeElement:  array access is not supported
   setStringParamRelative,
   setStringParamToDefault,
   getStringParamToString,
   getStringParamSize,
   STRING_PARAM_TYPE,
};
