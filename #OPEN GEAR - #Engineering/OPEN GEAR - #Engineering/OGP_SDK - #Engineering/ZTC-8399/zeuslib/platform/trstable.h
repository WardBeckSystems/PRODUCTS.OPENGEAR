// Filename: trstable.h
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
// $Revision: 1.1 $ $Date: 2009/05/08 16:01:00 $                            
//                                                                          
// Description:
//      Defines TRS insertion tables for various video standards.


#ifndef __TRSTABLE_H 
#define __TRSTABLE_H 

#include "platform/fpga_lib.h"

// control word to insert line numbers for HD
#define HEAV_HD          0x2000
#define HEAV_PROG        0x4000

// Vertical TRS control word - see platform FPGA register spec
#define TRS_RESERVED_0  0x0000
#define TRS_SET_F       0x1000
#define TRS_CLEAR_F     0x2000
#define TRS_SET_V       0x3000
#define TRS_CLEAR_V     0x4000
#define TRS_LINECOUNT   0x5000
#define TRS_SWITCHLINE  0x6000
//#define TRS_AUDIO_CTRL  0x7000
#define TRS_RESERVED_8  0x8000
#define TRS_SET_BLANK   0x9000
#define TRS_CLEAR_BLANK 0xA000
#define TRS_SET_ACT     0xB000
#define TRS_CLEAR_ACT   0xC000
#define TRS_F1_START    0xD000
#define TRS_F2_START    0xE000
//#define TRS_END         0x0000

#define TRS_MASK        0xF000

// constant TRS tables for each format
extern TrsSettings trs525;
extern TrsSettings trs625;
extern TrsSettings trs720p60;
extern TrsSettings trs720p50;
extern TrsSettings trs1080i60; 
extern TrsSettings trs1080i50; 
extern TrsSettings trs1080s24;

extern TrsBlanks trs4blanks_720p60_525; 
extern TrsBlanks trs4blanks_1080i60_525; 

#endif
