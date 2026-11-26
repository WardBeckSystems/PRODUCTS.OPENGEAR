// Filename: trstable.c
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

 
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <macros.h>

//#include "common/types.h"
#include "platform/trstable.h"


// EAV - end of active video (pixels)
#define HEAV_525            720
#define HEAV_625            720
#define HEAV_720          (1280 + HEAV_HD + HEAV_PROG)
#define HEAV_1080         (1920 + HEAV_HD)

// SAV - start of active video (pixels)
#define HSAV_525            856
#define HSAV_625            862
#define HSAV_720_60P       1646
#define HSAV_720_50P       1976
#define HSAV_1080_60I      2196
#define HSAV_1080_50I      2636
#define HSAV_1080_24P      2746

// vertical sync offset (lines)
#define VOFF_525            264
#define VOFF_625            311
#define VOFF_720P           746
#define VOFF_1080I          561
#define VOFF_1080P         1122



// vertical TRS values for 525i
const TrsList trsv_525[] =
{
   TRS_LINECOUNT   + 525,
   TRS_SET_F       +   1,
   TRS_CLEAR_F     +   4,  // field 0: lines 4-265  
   TRS_SET_F       + 266,  // field 1: lines 266-3
   TRS_SET_V       +   1,
   TRS_CLEAR_V     +  20,  // picture: lines 20-263
   TRS_SET_V       + 264,
   TRS_CLEAR_V     + 283,  // picture: lines 283-525
   TRS_RESERVED_0,
   TRS_RESERVED_0,//TRS_SET_BLANK   +   1,
   TRS_RESERVED_0,//TRS_CLEAR_BLANK +  20,  // picture: lines 20-263
   TRS_RESERVED_0,//TRS_SET_BLANK   + 264,
   TRS_RESERVED_0,//TRS_CLEAR_BLANK + 283,  // picture: lines 283-525
   TRS_RESERVED_0,
   TRS_CLEAR_ACT   +   1,
   TRS_SET_ACT     +  20,  // picture: lines 20-263
   TRS_CLEAR_ACT   + 264,
   TRS_SET_ACT     + 283,  // picture: lines 283-525
   TRS_RESERVED_0,
   TRS_F1_START    +  20,
   TRS_F2_START    + 283,
   TRS_SWITCHLINE  +  10,
   TRS_SWITCHLINE  + 273,
 };

// vertical TRS values for 625i
const TrsList trsv_625[] =
{
   TRS_LINECOUNT   + 625,
   TRS_RESERVED_0,
   TRS_CLEAR_F     +   1,  // field 0: lines 1-312
   TRS_SET_F       + 313,  // field 1: lines 313-625
   TRS_SET_V       +   1,
   TRS_CLEAR_V     +  23,  // picture: lines 23-310
   TRS_SET_V       + 311,
   TRS_CLEAR_V     + 336,  // picture: lines 336-623
   TRS_SET_V       + 624,
   TRS_RESERVED_0,//TRS_SET_BLANK   +   1,
   TRS_RESERVED_0,//TRS_CLEAR_BLANK +  23,  // picture: lines 23-310
   TRS_RESERVED_0,//TRS_SET_BLANK   + 311,
   TRS_RESERVED_0,//TRS_CLEAR_BLANK + 336,  // picture: lines 336-623
   TRS_RESERVED_0,//TRS_SET_BLANK   + 624,
   TRS_CLEAR_ACT   +   1,
   TRS_SET_ACT     +  23,  // picture: lines 23-310
   TRS_CLEAR_ACT   + 311,
   TRS_SET_ACT     + 336,  // picture: lines 336-623
   TRS_CLEAR_ACT   + 624,
   TRS_F1_START    +  23,
   TRS_F2_START    + 336,
   TRS_SWITCHLINE  +   6,
   TRS_SWITCHLINE  + 319,
};

// vertical TRS values for 720p
const TrsList trsv_720[] =
{
   TRS_LINECOUNT   + 750,
   TRS_RESERVED_0,
   TRS_CLEAR_F     +   1,  // progressive
   TRS_RESERVED_0,
   TRS_SET_V       +   1,
   TRS_CLEAR_V     +  26,  // picture: lines 26-745
   TRS_SET_V       + 746,
   TRS_RESERVED_0,
   TRS_RESERVED_0,
   TRS_RESERVED_0,//TRS_SET_BLANK   +   1,
   TRS_RESERVED_0,//TRS_CLEAR_BLANK +  26,  // picture: lines 26-745
   TRS_RESERVED_0,//TRS_SET_BLANK   + 746,
   TRS_RESERVED_0,
   TRS_RESERVED_0,
   TRS_CLEAR_ACT   +   1,
   TRS_SET_ACT     +  26,  // picture: lines 26-745
   TRS_CLEAR_ACT   + 746,
   TRS_RESERVED_0,
   TRS_RESERVED_0,
   TRS_F1_START    +   26,
   TRS_RESERVED_0,
   TRS_SWITCHLINE  +   7,
   TRS_RESERVED_0,
};

// vertical TRS values for 1080i and 1080pSF
const TrsList trsv_1080i[] =
{
   TRS_LINECOUNT   + 1125,
   TRS_RESERVED_0,
   TRS_CLEAR_F     +    1,  // frame 0:  lines 1-563
   TRS_SET_F       +  564,  // frame 1:  lines 564-1125
   TRS_SET_V       +    1,
   TRS_CLEAR_V     +   21,  // picture: lines 21-560
   TRS_SET_V       +  561,
   TRS_CLEAR_V     +  584,  // picture: lines 584-1123
   TRS_SET_V       + 1124,
   TRS_RESERVED_0,//TRS_SET_BLANK   +    1,
   TRS_RESERVED_0,//TRS_CLEAR_BLANK +   21,  // picture: lines 21-560
   TRS_RESERVED_0,//TRS_SET_BLANK   +  561,
   TRS_RESERVED_0,//TRS_CLEAR_BLANK +  584,  // picture: lines 584-1123
   TRS_RESERVED_0,//TRS_SET_BLANK   + 1124,
   TRS_CLEAR_ACT   +    1,
   TRS_SET_ACT     +   21,  // picture: lines 21-560
   TRS_CLEAR_ACT   +  561,
   TRS_SET_ACT     +  584,  // picture: lines 584-1123
   TRS_CLEAR_ACT   + 1124,
   TRS_F1_START    +   21, 
   TRS_F2_START    +  584,
   TRS_SWITCHLINE  +    7,
   TRS_SWITCHLINE  +  569,
};

// vertical TRS values for 1080p
const TrsList trsv_1080psf[] =
{
   TRS_LINECOUNT   + 1125,
   TRS_RESERVED_0,
   TRS_CLEAR_F     +    1,  // progressive
   TRS_RESERVED_0,
   TRS_SET_V       +    1,
   TRS_CLEAR_V     +   42,  // picture: lines 42-1121
   TRS_SET_V       + 1122,
   TRS_RESERVED_0,
   TRS_RESERVED_0,
   TRS_RESERVED_0,//TRS_SET_BLANK   +    1,
   TRS_RESERVED_0,//TRS_CLEAR_BLANK +   42,  // picture: lines 42-1121
   TRS_RESERVED_0,//TRS_SET_BLANK   + 1122,
   TRS_RESERVED_0,
   TRS_RESERVED_0,
   TRS_CLEAR_ACT   +    1,
   TRS_SET_ACT     +   42,  // picture: lines 42-1121
   TRS_CLEAR_ACT   + 1122,
   TRS_RESERVED_0,
   TRS_RESERVED_0,
   TRS_RESERVED_0,
   TRS_RESERVED_0,
   TRS_SWITCHLINE  +    7,
   TRS_RESERVED_0,
};




// create the TrsSetting structure for each format
TrsSettings trs525     = MAKE_TRS(HEAV_525,  HSAV_525,      VOFF_525,   trsv_525);
TrsSettings trs625     = MAKE_TRS(HEAV_625,  HSAV_625,      VOFF_625,   trsv_625);
TrsSettings trs720p60  = MAKE_TRS(HEAV_720,  HSAV_720_60P,  VOFF_720P,  trsv_720);
TrsSettings trs720p50  = MAKE_TRS(HEAV_720,  HSAV_720_50P,  VOFF_720P,  trsv_720);
TrsSettings trs1080i60 = MAKE_TRS(HEAV_1080, HSAV_1080_60I, VOFF_1080I, trsv_1080i); 
TrsSettings trs1080i50 = MAKE_TRS(HEAV_1080, HSAV_1080_50I, VOFF_1080I, trsv_1080i); 
TrsSettings trs1080s24 = MAKE_TRS(HEAV_1080, HSAV_1080_24P, VOFF_1080I, trsv_1080psf);

TrsBlanks trs4blanks_720p60_525  = 
{
   TRS_RESERVED_0,//TRS_SET_BLANK   +   1,
   TRS_RESERVED_0,//TRS_CLEAR_BLANK +  23,  // picture: lines 20-263
   TRS_RESERVED_0,//TRS_SET_BLANK   + 263,
   TRS_RESERVED_0,//TRS_CLEAR_BLANK + 286,  // picture: lines 283-525
   TRS_RESERVED_0,    
};

TrsBlanks trs4blanks_1080i60_525 = 
{
   TRS_RESERVED_0,//TRS_SET_BLANK   +   1,
   TRS_RESERVED_0,//TRS_CLEAR_BLANK +  23,  // picture: lines 20-263
   TRS_RESERVED_0,//TRS_SET_BLANK   + 263,
   TRS_RESERVED_0,//TRS_CLEAR_BLANK + 286,  // picture: lines 283-525
   TRS_RESERVED_0,    
};

