// Filename: intconst.h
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
//      Parameter database - integer constraint

 
#ifndef __INTCONST_H
#define __INTCONST_H

#include "common/types.h"

// constraint structure
typedef const struct sIntConstraint
{
   const struct sIntConstraintType *impl;  // constraint implementation
   int length;                             // how many values are provided
   const void *cdata;                      // constraint data
} IntConstraint;

/** test if the specified value satisfies this constraint */
typedef boolean (*IntValidator)(IntConstraint *this, int val);

/** write the formatted value to a string */
typedef char*   (*IntFormatter)(IntConstraint *this, int val, char* buff);

/** adjust the value up or down by the specified amount */
typedef int     (*IntAdjuster)(IntConstraint *this, int val, int delta);

/** write the constraint to the buffer */
typedef uint8   (*WriteIntConstraint)(IntConstraint *this, char* buffer);

/** write the specified part of the constraint to the buffer */
typedef uint8   (*WriteIntConstPart)(IntConstraint *this, uint16 *frag,
                 char* buffer, uint16 maxlen);

typedef const struct sIntConstraintType
{
   uint8 type;                    // what type of constraint is it
   IntValidator       isValid;    // function to test if value is OK
   IntFormatter       toString;   // function to format value as a string
   IntAdjuster        adjust;     // function to adjust parameter up or down
   WriteIntConstPart  encodePart; // write part of the constraint to a buffer
   WriteIntConstraint encode;     // write the constraint to a buffer
} IntConstraintType;

#endif
