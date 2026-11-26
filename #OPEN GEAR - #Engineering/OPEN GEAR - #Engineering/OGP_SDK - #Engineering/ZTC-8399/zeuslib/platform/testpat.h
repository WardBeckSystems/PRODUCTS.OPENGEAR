// Filename: testpat.h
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
//      This module provides the software interface to the test pattern tables.

#ifndef __TESTPAT_H_
#define __TESTPAT_H_

/*** HEADER FILES TO INCLUDE  ***/
#include "platform/fpga_lib.h"

/*** TYPES DEFINITIONS              ***/
//test patterns
typedef enum
{
    TPBARS,                               // SMPTE bars 
    TPPATH,                               // pathological   
    TPBLACK,                              // black test pattern
    TPBARS75,                             // 75% colour bars
    TPDISABLED,  TPDEFAULT = TPDISABLED,
                 TPMAX     = TPDISABLED
} testpatterns;

typedef const struct
{
    TestPattern *plist;          // ptr to array containing various test patterns
    uint8       pcount;    
} TestPatternList;

typedef union 
{
    uint16            value;
    TestPatTransition field;
} s_transition;


/*** CONSTANT DEFINITIONS           ***/
// test pattern transition instructions
#define GOTO                        0
#define TILL_H                      1
#define TILL_V                      2
#define LUMA_RAMP                   5

extern TestPatternList tp525list;
extern TestPatternList tp625list;
extern TestPatternList tp720plist;
extern TestPatternList tp1080ilist;
extern TestPatternList tp1080psflist;

/***  EXTERNAL FUNCTION PROTOTYPES     ***/

/*======================================================*/
/*  Functions related to general FPGA operation         */
/*======================================================*/
void captureVideoLine( uint16 htotal, TrsSettings *trs  );

/** DEBUG ONLY - used to grab generated test patterns from fpga buffers to be inserted into pgm code **/
void doTPTransRead(int argc, char *argv[]);
void doTPValueRead(int argc, char *argv[]);

#endif
