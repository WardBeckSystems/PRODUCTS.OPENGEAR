// Filename: gs1560a.h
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
//      have access to functions defined in gs1560a.c

#ifndef __GS1560A_H_
#define __GS1560A_H_

/*** HEADER FILES TO INCLUDE  ***/
#include "common/types.h"

/*** CONSTANT DEFINITIONS           ***/

// these are the most common GS1560 input formats
#define GS1560_525         0x16
#define GS1560_525_507     0x17
#define GS1560_625         0x18
#define GS1560_720_50P     0x04
#define GS1560_720_60P     0x00
#define GS1560_1080_50P    0x0C
#define GS1560_1080_60P    0x0A
#define GS1560_1080_24PSF  0x11
#define GS1560_UNKNOWN_HD  0x1D
#define GS1560_UNKNOWN_SD  0x1E

// register address for the GS1560a de-serializer.
#define  DES_IOPROC_DISABLE      (0x00)
#define  DES_ERROR_STATUS        (0x01)
#define  DES_RSVD0               (0x02)
#define  DES_EDH_FLAG            (0x03)
#define  DES_VIDEO_STANDARD      (0x04)
#define  DES_ANC_TYPE1           (0x05)
#define  DES_ANC_TYPE2           (0x06)
#define  DES_ANC_TYPE3           (0x07)
#define  DES_ANC_TYPE4           (0x08)
#define  DES_ANC_TYPE5           (0x09)
#define  DES_RSVD1               (0x0a)
#define  DES_RSVD2               (0x0b)
#define  DES_VIDEO_FORMAT_OUT_A  (0x0c)
#define  DES_VIDEO_FORMAT_OUT_B  (0x0d)
#define  DES_RASTER_STUCTURE1    (0x0e)
#define  DES_RASTER_STUCTURE2    (0x0f)
#define  DES_CLOCKS_PER_LINE     (0x0f)
#define  DES_RASTER_STUCTURE3    (0x10)
#define  DES_LINES_PER_FRAME     (0x10)
#define  DES_RASTER_STUCTURE4    (0x11)
#define  DES_AP_LINE_START_F0    (0x12)
#define  DES_AP_LINE_END_F0      (0x13)
#define  DES_AP_LINE_START_F1    (0x14)
#define  DES_AP_LINE_END_F1      (0x15)
#define  DES_FF_LINE_START_F0    (0x16)
#define  DES_FF_LINE_END_F0      (0x17)
#define  DES_FF_LINE_START_F1    (0x18)
#define  DES_FF_LINE_END_F1      (0x19)
#define  DES_ERROR_MASK          (0x1a)

#define  DESERRORS               (0x07ff)

/*** TYPES DEFINITIONS              ***/
typedef union
{
   struct
   {
      uint16               :11;      // reserved for component checks
      uint16               : 5;      // reserved (name)  b[11]
   } component; 
} gs1560aprobe;

typedef enum
{                 // list of devices we can spi comm.
    gs1560a0,  gs1560astart = gs1560a0,
    gs1560a1,  gs1560astop  = gs1560a1,
    gs1560amax
} gs1560a_list;

/***  EXTERNAL FUNCTION PROTOTYPES     ***/
void     gs1560a_Init(void);
boolean  gs1560a_Write(gs1560a_list device, uint16 reg, uint16 data);
boolean  gs1560a_Read (gs1560a_list device, uint16 reg, uint16 *data);
uint8    gs1560a_ReadVideoStandard (gs1560a_list device, boolean relaxed);

/** This function returns the name of the specified input standard */
const char* getGS1560FormatName(uint8 standard);

#endif   // #ifndef __GS1560A_H_
