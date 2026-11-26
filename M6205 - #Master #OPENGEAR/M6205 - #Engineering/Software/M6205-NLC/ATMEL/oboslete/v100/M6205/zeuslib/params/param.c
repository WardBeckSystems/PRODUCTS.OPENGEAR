// Filename: param.c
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
//      Parameter database - generic parameter

 
#include <string.h>
#include "params/param.h"
#include "params/paramdef.h"
#include "common/binio.h"

/** get the parameter name as a string */
char* getParamName(Param *param, char* buffer)
{
   cstrcpy(buffer, param->name);
   return buffer;
}

/** get the parameter value as a formatted string */
char* getParamString(Param *param, char* buffer)
{
   ParamType *impl = param->impl;
   return impl->toString(param, buffer);
}

/** read the param value from the specified byte array */
boolean readParamValue(Param *param, char* buffer, uint8 len)
{
   ParamType *impl = param->impl;
   return impl->readValue(param, buffer, len);
}

/** write the param value to the specified byte array */
uint8 writeParamValue(Param *param, char* buffer)
{
   ParamType *impl = param->impl;
   return impl->writeValue(param, buffer);
}

/** read the specified element of an array param from the byte array */
boolean readParamElement(Param* param, uint8 index, char* buffer, uint8 len)
{
   ParamType *impl = param->impl;
   if (impl->readElement != NULL)
      return impl->readElement(param, index, buffer, len);
   else
      return FALSE;
}

/** write the specified element of an array param to the byte array */
uint8 writeParamElement(Param *param, uint8 index, char* buffer)
{
   ParamType *impl = param->impl;
   if (impl->writeElement != NULL)
      return impl->writeElement(param, index, buffer);
   else
      return 0;
}

/** set the parameter to its default value */
void setParamToDefault(Param *param)
{
   ParamType *impl = param->impl;
   impl->setDefault(param);
}

/** set the parameter to its default value */
void setParamRelative(Param *param, int delta)
{
   ParamType *impl = param->impl;
   impl->adjustValue(param, delta);
}

/** get the parameter data size */
uint8 getParamSize(Param *param)
{
   ParamType *impl = param->impl;
   return impl->getSize(param);
}

/** get the parameter data type */
uint8 getParamType(Param *param)
{
   ParamType *impl = param->impl;
   return impl->type;
}

// these define where info is coded in the param descriptor message
#define PARAM_OFFSET_OID          0   // 2 byte value
#define PARAM_OFFSET_LENGTH       2
#define PARAM_OFFSET_VERSION      3
#define PARAM_OFFSET_TYPE         4
#define PARAM_OFFSET_SIZE         5
#define PARAM_OFFSET_ACCESS       6
#define PARAM_OFFSET_PRECISION    7
#define PARAM_OFFSET_WIDGET       8
#define PARAM_OFFSET_NAMELEN      9
#define PARAM_OFFSET_NAME        10

#define PARAM_VERSION             2   // version of this param format

uint8 parAccessReadWrite (void)
{
   return  ACCESS_CTRL_READWRITE;
}

uint8 parAccessReadOnly (void)
{
   return  ACCESS_CTRL_READONLY;
}

/** write all of the parameter data to the specified buffer */
uint8 writeParamDescriptor(Param *param, char *buffer)
{
   ParamType *impl = param->impl;
   uint8 length; // total length
   uint8 clen;   // constraint length
   uint8 namelen = cstrlen(param->name) + 1;
   uint8 offset  = PARAM_OFFSET_NAME + namelen;

   // fill in all of the fixed-length fields
   writeUint(param->oid, &buffer[PARAM_OFFSET_OID]);
   buffer[PARAM_OFFSET_VERSION]   = PARAM_VERSION;
   buffer[PARAM_OFFSET_TYPE]      = getParamType(param);
   buffer[PARAM_OFFSET_SIZE]      = getParamSize(param);
   buffer[PARAM_OFFSET_ACCESS]    = 
          param->access ? param->access () : ACCESS_CTRL_READONLY;
   buffer[PARAM_OFFSET_PRECISION] = param->precision;
   buffer[PARAM_OFFSET_WIDGET]    = param->widget;

   // fill in the name
   buffer[PARAM_OFFSET_NAMELEN]   = namelen;
   cstrcpy(&buffer[PARAM_OFFSET_NAME], param->name);

   // write the type-specific content
   clen = impl->writeDesc(param, &buffer[offset]);
   length = offset + clen;

   // fill in the total length
   buffer[PARAM_OFFSET_LENGTH]   = length - PARAM_OFFSET_VERSION;
   return length;
}
