// Filename: binio.c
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
// $Revision: 1.1 $ $Date: 2009/05/08 16:00:47 $                            
//                                                                          
// Description:
//      Functions to write binary values to a string.
//      Data are written in big-endian byte order (MSB first).


#include "common/binio.h"

/**
 *  write the value to string, MSB first
 */
void writeUint(uint16 val, char* stream)
{
   stream[0] = (val >> 8) & 0xff;
   stream[1] = val & 0xff;
}

/**
 *  read an unsigned int from the byte stream, MSB first
 */
uint16 readUint(char* stream)
{
   return ((stream[0] & 0xff) << 8) |
          ((stream[1] & 0xff));
   
}

/**
 *  write the value to string, MSB first
 */
void writeUlong(uint32 val, char* stream)
{
   writeUint(val >> 16, stream);
   writeUint(val, &stream[2]);
}

/**
 *  read an unsigned int from the byte stream, MSB first
 */
uint32 readUlong(char* stream)
{
   unsigned long val = (readUint(&stream[0]) & 0xffff);
   val = (val << 16) | (readUint(&stream[2]) & 0xffff);
   return val;
}

/**
 *  write the value to string, LSB first
 */
void writeFloat(float val, char* stream)
{
   writeUlong(* (uint32*) &val, stream);
}

/**
 *  read a float from the byte stream, LSB first
 */
float readFloat(char* stream)
{
   uint32 val = readUlong(stream);
   return * (float *) &val;
}

