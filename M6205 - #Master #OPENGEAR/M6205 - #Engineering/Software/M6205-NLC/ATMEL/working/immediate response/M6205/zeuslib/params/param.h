// Filename: param.h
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

 
#ifndef __PARAM_H
#define __PARAM_H

#include "common/types.h"

typedef uint8 (*AccessFunc)(void);

// This structure defines the basic content of a config or status parameter
typedef const struct sParam
{
   const char     *name;       // descriptive name for this param
   uint16           oid;       // object ID used to identify this param
   uint16           tag;       // tag used for storage in EEPROM
   AccessFunc    access;    // the function to define read only or read/write
   uint8      precision;       // precision for float or percent
   uint8         widget;      // display hint - suggested widget 

   const struct sParamType *impl;    // type-specific implementation
   const void*              data;    // type-specific parameter info
} Param;

// write the param descriptor info to the specified byte array 
typedef uint8 (*WriteDescriptor)(Param *param, char* buffer);

// read the param value from the specified byte array 
typedef boolean (*ReadParamValue)(Param *param, char* buffer, uint8 len);

// write the param value to the specified byte array 
typedef uint8 (*WriteParamValue)(Param *param, char* buffer);

// read one array element from the specified byte array 
typedef boolean (*ReadParamElement)(Param *param, uint8 index, char* buffer, uint8 len);

// write one array element to the specified byte array 
typedef uint8 (*WriteParamElement)(Param *param, uint8 index, char* buffer);

// adjust the param value up or down the specified number of steps
typedef void (*SetParamRelative)(Param *param, int delta);

// set the parameter to its default value
typedef void (*SetParamDefault)(Param *param);

// write the param value to a formatted string
typedef char* (*ParamToString)(Param *param, char *buffer);

// return the data size for this param
typedef uint8 (*GetParamSize)(Param *param);

// ParamType provides access to the type-specific parameter info
// note readElement and writeElement may be NULL (e.g. for scalars)
typedef const struct sParamType
{
   WriteDescriptor   writeDesc;    // write descriptor info to a byte array
   ReadParamValue    readValue;    // read the param value from a byte array
   WriteParamValue   writeValue;   // write the param value to a byte array
   ReadParamElement  readElement;  // read one array element from a byte array
   WriteParamElement writeElement; // write one array element to a byte array
   SetParamRelative  adjustValue;  // adjust the parameter up or down
   SetParamDefault   setDefault;   // set the parameter to its default value
   ParamToString     toString;     // write the value to a string
   GetParamSize      getSize;      // number of bytes for binary storage
   int               type;         // the parameter type
} ParamType;

/** get the parameter name as a string */
char* getParamName(Param* param, char* buff);

/** get the parameter value as a string */
char* getParamString(Param* param, char* buff);

/** read the param value from the specified byte array */
boolean readParamValue(Param* param, char* buffer, uint8 len);

/** write the param value to the specified byte array */
uint8 writeParamValue(Param *param, char* buffer);

/** read the specified element of an array param from the byte array */
boolean readParamElement(Param* param, uint8 index, char* buffer, uint8 len);

/** write the specified element of an array param to the byte array */
uint8 writeParamElement(Param *param, uint8 index, char* buffer);

/** set the parameter to its default value */
void setParamToDefault(Param* param);

/** set the parameter to its default value */
void setParamRelative(Param* param, int delta);

/** get the parameter data size */
uint8 getParamSize(Param* param);

/** get the parameter data type */
uint8 getParamType(Param* param);

/** write the param descriptor to the specified byte array */
uint8 writeParamDescriptor(Param *param, char* buffer);

#endif
