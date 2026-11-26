// Filename: intparamvarconst.c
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
//      Parameter database - integer parameter


#include <stdio.h>
#include <string.h>

#include "common/binio.h"
#include "params/intparamvarconst.h"
#include "params/paramdef.h"

/**
 *   get the parameter value as a string
 */
static char* getIntParamVarConstValueString(IntParamVarConst* param, char* buff)
{
   IntConstraint *constraint = param->constraint ? param->constraint() : NULL;
   int val = param->get ? param->get() : param->dval;

   if (constraint != NULL)
      constraint->impl->toString(constraint, val, buff);

   else
      csprintf(buff, "%d", val);

   return buff;
}

/**
 *   set the parameter value to the specified int
 */
static boolean setIntParamVarConstValue(IntParamVarConst* param, int val)
{
   IntConstraint *constraint = param->constraint ? param->constraint() : NULL;

   // if the value does not meet the constraint, reject it
   if (constraint != NULL && !constraint->impl->isValid(constraint, val))
   {
      return FALSE;
   }

   else
   {
      if (param->set != NULL)
         param->set(val);		 
      return TRUE;
   }
}

/**
 *   adjust the value up or down by delta
 */
static int nudgeIntParamVarConst(IntParamVarConst* param, int delta)
{
   IntConstraint *constraint = param->constraint ? param->constraint() : NULL;
   int val =  param->get != NULL ? param->get() : param->dval;

   if (constraint != NULL)
      val = constraint->impl->adjust(constraint, val, delta);
   else 
      val += delta;
   
   if (param->set != NULL)
      param->set(val);

   return param->get != NULL ? param->get() : param->dval;
}

/**
 *   set the parameter to its default value
 */
static void defaultIntParamVarConst(IntParamVarConst* param)
{
   setIntParamVarConstValue(param, param->dval);
}

/**
 *  encode the descriptor info to the specified byte array
 *  implements ParamType.writeDesc().
 */   
static uint8 encodeIntParamVarConst(Param *param, char* buffer)
{
   IntConstraint *constraint = ((IntParamVarConst*)param->data)->constraint ?
     ((IntParamVarConst*)param->data)->constraint() : NULL;
	    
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
static boolean readIntParamVarConstValue(Param *param, char* buffer, uint8 len)
{
   if (len >= INT_PARAM_SIZE)
   {
      int value = readUint(buffer);
      return setIntParamVarConstValue((IntParamVarConst*) param->data, value);
   }
   else
      return FALSE;
}

/**
 *  write the param value to the specified byte array
 *  implements ParamType.writeValue().
 */
static uint8 writeIntParamVarConstValue(Param *param, char* buffer)
{
   int value = ((IntParamVarConst*) param->data)->get ?
               ((IntParamVarConst*) param->data)->get() :
               ((IntParamVarConst*) param->data)->dval;			    
   writeUint(value, buffer);
   return INT_PARAM_SIZE;
}

/**
 *  adjust the param value up or down the specified number of steps
 *  implements ParamType.adjustValue().
 */
static void setIntParamVarConstRelative(Param *param, int delta)
{
   nudgeIntParamVarConst((IntParamVarConst*) param->data, delta);
}

/**
 *  set the parameter to its default value
 *  implements ParamType.setDefault().
 */
static void setIntParamVarConstToDefault(Param *param)
{
   defaultIntParamVarConst((IntParamVarConst*) param->data);
}

/**
 *  write the value as a formatted string
 *  implements ParamType.toString().
 */
static char* getIntParamVarConstToString(Param *param, char *buffer)
{
   return getIntParamVarConstValueString((IntParamVarConst*) param->data, buffer);
}

/**
 *  get the data size
 *  implements ParamType.getSize().
 */
static uint8 getIntParamSize(Param *param)
{
   param = NULL;  // eliminate compiler warning
   return INT_PARAM_SIZE;
}

/**
 *  Create a ParamType instance implementing IntParamVarConstr
 */
ParamType intParamVarConstType =
{
   encodeIntParamVarConst,
   readIntParamVarConstValue,
   writeIntParamVarConstValue,
   NULL,            // readElement:   array access is not supported
   NULL,            // writeElement:  array access is not supported
   setIntParamVarConstRelative,
   setIntParamVarConstToDefault,
   getIntParamVarConstToString,
   getIntParamSize,
   INT_PARAM_TYPE,
};
