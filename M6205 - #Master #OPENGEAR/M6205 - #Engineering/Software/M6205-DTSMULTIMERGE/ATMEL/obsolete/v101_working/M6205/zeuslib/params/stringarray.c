// Filename: stringarray.c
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
//      Parameter database - string array parameter


#include <stdio.h>
#include <string.h>

#include "common/binio.h"
#include "params/stringarray.h"
#include "params/paramdef.h"

#define MAX_STRING_LENGTH  32

static uint8 getStringArrayNumElements (Param* param)
{
   StringArray* sarray = (StringArray*)param->data;
   // maxLen is the max size of the serialized data, including a length byte
   // and null character byte for each element 
   return sarray->maxLen / (param->precision + 2);
}

// Precision is the string length. Maximum element size includes the null 
// character
static uint8 getMaxElementSize (Param* param)
{
    return param->precision + 1;
}

static char* getStringArrayDefaultElementValue(StringArray* param, int index, 
                                               char* buffer, int maxElementSize)
{
    uint8 len = cstrlen(param->dval);
    cstrncpy(buffer, param->dval, maxElementSize);
	buffer[maxElementSize - 1] = 0;
	// try to append 4 bytes which includes 1-byte space, 2-byte index and 
	// 1-byte null character
	if (len > (maxElementSize - 4))
	   len = maxElementSize - 4;
	csprintf (&buffer[len], " %02x", index + 1);
    return buffer;
}

/**
 *  return the current value of the array index
 *  as determined by getIndex()
 *  returns 0 if out of range
 */
static int getStringArrayIndex(StringArray* param, uint8 numElements)
{
   int index = 0;
   if (param->getIndex != NULL)
      index = param->getIndex();
   if (index < 0 || index >= numElements)
      index = 0;
   return index;
}

/**
 *   get an array element
 */
static char* getStringArrayElement(StringArray* param, int index, 
                                   char* buffer,       int maxElementSize)
{
   if (param->get != NULL)
      return param->get(index, buffer);
   else
   {
      getStringArrayDefaultElementValue (param, index, buffer, maxElementSize);
      return buffer;
   }
}

/**
 *   get an array element as a string
 */
static char* getStringArrayElementString(StringArray* param, int index, 
                                         char* buff, int maxElementSize)
{
   return getStringArrayElement (param, index, buff, maxElementSize);
}

/**
 *   set the value of the specified array element
 */
static boolean setStringArrayElement(StringArray* param, int index, char* val)
{
   StringConstraint *constraint = param->constraint;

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
 *   set the parameter to its default value
 */
static void defaultStringArray(StringArray* param, int numElements, 
                               int maxElementSize)
{
   if (param->set != NULL)
   {
     uint8 ix;
     // we have to copy the const string into a RAM string
     char buffer[MAX_STRING_LENGTH];

     for (ix = 0; ix < numElements; ix++)
     {
         getStringArrayDefaultElementValue(param, ix, buffer, maxElementSize);
         param->set(ix, buffer);
     }
   }
}

/**
 *  encode the constraint info to the specified byte array
 *  implements ParamType.writeDesc().
 */
static uint8 encodeStringArray(Param *param, char* buffer)
{
   StringArray *sarray = (StringArray*) param->data;
   StringConstraint *constraint = sarray->constraint;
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
static boolean readStringArrayFromBuffer(Param *param, char* buffer, uint8 len)
{
   StringArray* sarray = (StringArray*) param->data;

   uint8 readIdx = 0; 
   uint8 arrayIdx = 0;     

   uint8 nextReadIdx = (uint8) buffer[readIdx] + 1;   
   
   uint8 length = len < sarray->maxLen ? len : sarray->maxLen;
   
   uint8 numElements = getStringArrayNumElements (param);
 
   // if there is no set function, we cannot set
   if (sarray->set == NULL)
   {
      return FALSE;
   }
   
   // check if there is enough data
   if ((nextReadIdx > length) || (arrayIdx >= numElements))
   {
      return FALSE;
   }

   // make sure all elements are valid

   // set all elements
   while ((nextReadIdx <= length) && (arrayIdx < numElements))
   {
      // buffer[readIdx] is the length of the element. readIdx + 1 is the
	  // start of the element value
      sarray->set(arrayIdx, &buffer[readIdx + 1]);
      readIdx = nextReadIdx;
      nextReadIdx = readIdx + (uint8) buffer[readIdx] + 1;      
      arrayIdx ++;
   }
   
   if (arrayIdx < numElements)
   {
      // did not read all elements
      return FALSE;
   }
   else
   {
      return TRUE;
   }
}

/**
 *  write the param value to the specified byte array
 *  implements ParamType.writeValue().
 */
static uint8 writeStringArrayToBuffer(Param *param, char* buffer)
{
   StringArray* sarray = (StringArray*) param->data;
   uint8 ix, bytes = 0;
   uint8 numElements = getStringArrayNumElements (param);
   
   for (ix = 0; ix < numElements; ix++)
   {
      uint8 elementSize;	   
      char* element = getStringArrayElement(sarray, ix, &buffer[bytes+1],
	                                        getMaxElementSize (param));
      elementSize = strlen (element) + 1;
      buffer[bytes] = elementSize;
      bytes += elementSize + 1;
   }

   return bytes;
}

/**
 *  read the specified array element from the byte array
 *  implements ParamType.readElement().
 */
static boolean readStringArrayElement(Param *param, uint8 index, char* buffer, 
                                      uint8 len)
{
   StringArray* sarray = (StringArray*) param->data;
   
   uint8 elmentSize = (uint8)buffer[0];
   
   uint8 numElements = getStringArrayNumElements (param);   
   
   // make sure there is enough data and index is in range   
   if ((index < numElements) && (len >= (elmentSize + 1))
       && (elmentSize <= getMaxElementSize (param)))
   {
      // buffer[0] is the length of the element, buffer[1] is the start 
	  // of the element val	   
      return setStringArrayElement(sarray, index, buffer + 1);
   }
   else
      return FALSE;
}

/**
 *  write the specified array element to the byte array
 *  implements ParamType.writeElement().
 */
static boolean writeStringArrayElement(Param *param, uint8 index, char* buffer)
{
   StringArray* sarray = (StringArray*) param->data;
   
   uint8 numElements = getStringArrayNumElements (param);   

   // make sure that the index is in range   
   if (index < numElements)
   {
      // buffer[0] is the length of the element, buffer[1] is the start of the 
	  // element val   
      char* value = getStringArrayElement(sarray, index, buffer + 1,
	                getMaxElementSize (param));
      buffer[0] = strlen(value) + 1;
      return buffer[0] + 1;
   }
   else
      return 0;
}

/**
 *  adjust the param value up or down the specified number of steps
 *  implements ParamType.adjustValue().
 *
 *  this adjusts the element selected by getIntArrayIndex() 
 */
static void setStringArrayRelative(Param *param, int delta)
{
   // cannot perform relative set on a string
}

/**
 *  set the parameter to its default value
 *  implements ParamType.setDefault().
 */
static void setStringArrayToDefault(Param *param)
{
   defaultStringArray((StringArray*) param->data, 
                       getStringArrayNumElements(param),
                       getMaxElementSize (param));
}

/**
 *  write the value as a formatted string
 *  implements ParamType.toString().
 *
 *  this displays the element selected by getStringArrayIndex() 
 */
static char* getStringArrayToString(Param *param, char *buffer)
{
   StringArray* sarray = (StringArray*) param->data;
   int index = getStringArrayIndex(sarray, getStringArrayNumElements (param));
   return getStringArrayElementString(sarray, index, buffer,
                                      getMaxElementSize (param));
}

/**
 *  get the data size
 *  implements ParamType.getSize().
 */
static uint8 getStringArraySize(Param *param)
{
   StringArray* sarray = (StringArray*) param->data;
   return sarray->maxLen;
}

/**
 *  Create a ParamType instance implementing IntArray
 */
ParamType stringArrayType =
{
   encodeStringArray,
   readStringArrayFromBuffer,
   writeStringArrayToBuffer,
   readStringArrayElement,
   writeStringArrayElement,
   setStringArrayRelative,
   setStringArrayToDefault,
   getStringArrayToString,
   getStringArraySize,
   STRING_ARRAY_TYPE,
};
