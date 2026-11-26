// Filename: types.h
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
// $Revision: 1.1 $ $Date: 2009/05/08 16:00:48 $                            
//                                                                          
// Description:
//      Header file for commonly used definitions and data types

#ifndef Z_TYPES_H
#define Z_TYPES_H

/***  CONSTANT DEFINITIONS  ***/
#define TRUE      1
#define FALSE     0

#define ASSERT    1
#define NEGATE    0

#define SET    1
#define CLR    0

#ifndef NULL
#define NULL  ((void *) 0)
#endif

// ImageCraft does not support inline
#define INLINE // __inline__

/***  TYPE DEFINITIONS  ***/

typedef unsigned char uchar;
typedef unsigned char uint8;
typedef unsigned int  uint16;
typedef unsigned long uint32;
typedef signed   char int8;
typedef signed   int  int16;
typedef signed   long int32;
typedef unsigned char boolean;

// these are here for compatibility
typedef unsigned char UCHAR;
typedef unsigned char UINT8;
typedef unsigned int  UINT16;
typedef unsigned long UINT32;
typedef signed   char INT8;
typedef signed   int  INT16;
typedef signed   long INT32;
typedef unsigned char BOOLEAN;

// these are here for compatibility
typedef unsigned char  INT8U;      /*!< unsigned char  type */
typedef signed   char  INT8S;      /*!<   signed char  type */
typedef unsigned short INT16U;     /*!< unsigned short type */
typedef signed   short INT16S;     /*!<   signed short type */
typedef unsigned long  INT32U;     /*!< unsigned long  type */
typedef signed   long  INT32S;     /*!<   signed long  type */

// this defines an object ID
typedef uint16 ObjectID;

// this associates an object ID with a name.
typedef struct sNamedOid
{
   ObjectID    oid;
   const char* name;
};
typedef const struct sNamedOid NamedOid;

// widely used function type
typedef void (*ActionFunc)(void);

#endif
