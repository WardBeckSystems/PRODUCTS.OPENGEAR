// Filename: gs1532.h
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
// $Revision: 1.1 $ $Date: 2009/05/08 16:00:59 $                            
//                                                                          
// Description:
//      This file contains the necessary declarations for other modules to
//      have access to functions defined in gs1532.c

#ifndef __GS1532_H_
#define __GS1532_H_

/*** HEADER FILES TO INCLUDE  ***/
#include "common/types.h"

/*** CONSTANT DEFINITIONS           ***/
// register address for the GS1532 serializer.
#define  SER_IOPROC_DISABLE     (0x00)
#define  SER_RSVD0              (0x01)
#define  SER_EDH_FLAG           (0x02)
#define  SER_RSVD1              (0x03)
#define  SER_VIDEO_STANDARD     (0x04)
#define  SER_RSVD2              (0x05)
#define  SER_RSVD3              (0x06)
#define  SER_RSVD4              (0x07)
#define  SER_RSVD5              (0x08)
#define  SER_RSVD6              (0x09)
#define  SER_VIDEO_FORMAT_A     (0x0a)
#define  SER_VIDEO_FORMAT_B     (0x0b)
#define  SER_RSVD7              (0x0c)
#define  SER_RSVD8              (0x0d)
#define  SER_RASTER_STUCTURE1   (0x0e)
#define  SER_RASTER_STUCTURE2   (0x0f)
#define  SER_RASTER_STUCTURE3   (0x10)
#define  SER_RASTER_STUCTURE4   (0x11)
#define  SER_AP_LINE_START_F0   (0x12)
#define  SER_AP_LINE_END_F0     (0x13)
#define  SER_AP_LINE_START_F1   (0x14)
#define  SER_AP_LINE_END_F1     (0x15)
#define  SER_FF_LINE_START_F0   (0x16)
#define  SER_FF_LINE_END_F0     (0x17)
#define  SER_FF_LINE_START_F1   (0x18)
#define  SER_FF_LINE_END_F1     (0x19)
#define  SER_RSVD9              (0x1a)
#define  SER_LINE_352N_f1       (0x1b)
#define  SER_LINE_352N_f2       (0x1c)

// number of channels available
#define  GS1532_COUNT     2

/***  EXTERNAL FUNCTION PROTOTYPES     ***/
void     gs1532_Init(void);
boolean  gs1532_Write(uint8 chan, uint16 reg, uint16 data);
boolean  gs1532_Read(uint8 chan, uint16 reg, uint16 *data);

#endif
