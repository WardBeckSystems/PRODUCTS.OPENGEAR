// Filename: flat.c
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
//      This module provides the software interface defining flat colour tables.


#include "platform/flat.h"

/*** TYPES DEFINITIONS        ***/


/*** CONSTANT DEFINITIONS           ***/
#define FLAT_SD_BLACK_CB         (0x200)
#define FLAT_SD_BLACK_Y1         (0x040)
#define FLAT_SD_BLACK_CR         (0x200)
#define FLAT_SD_BLACK_Y2         (0x040)

#define FLAT_SD_BLUE_CB          (0x3c0)
#define FLAT_SD_BLUE_Y1          (0x0b4)
#define FLAT_SD_BLUE_CR          (0x1ab)
#define FLAT_SD_BLUE_Y2          (0x0b4)

#define FLAT_SD_GREEN_CB         (0x080)
#define FLAT_SD_GREEN_Y1         (0x111)
#define FLAT_SD_GREEN_CR         (0x080)
#define FLAT_SD_GREEN_Y2         (0x111)

#define FLAT_HD_BLACK_CB         (0x200)
#define FLAT_HD_BLACK_Y1         (0x040)
#define FLAT_HD_BLACK_CR         (0x200)
#define FLAT_HD_BLACK_Y2         (0x040)
             
#define FLAT_HD_BLUE_CB          (0x3c0)
#define FLAT_HD_BLUE_Y1          (0x08a)
#define FLAT_HD_BLUE_CR          (0x1d0)
#define FLAT_HD_BLUE_Y2          (0x08a)
             
#define FLAT_HD_GREEN_CB         (0x080)
#define FLAT_HD_GREEN_Y1         (0x111)
#define FLAT_HD_GREEN_CR         (0x080)
#define FLAT_HD_GREEN_Y2         (0x111)

/*** VARIABLE DECLARATIONS    ***/
// test pattern values by format and type (bars, pathological, black )
FlatPattern flatsd[] = 
{ 
    {FLAT_SD_BLACK_CB, FLAT_SD_BLACK_Y1, FLAT_SD_BLACK_CR, FLAT_SD_BLACK_Y2,},
    {FLAT_SD_BLUE_CB, FLAT_SD_BLUE_Y1, FLAT_SD_BLUE_CR, FLAT_SD_BLUE_Y2,},
    {FLAT_SD_GREEN_CB, FLAT_SD_GREEN_Y1, FLAT_SD_GREEN_CR, FLAT_SD_GREEN_Y2,},
};
FlatPattern flathd[] = 
{ 
    {FLAT_HD_BLACK_CB, FLAT_HD_BLACK_Y1, FLAT_HD_BLACK_CR, FLAT_HD_BLACK_Y2,},
    {FLAT_HD_BLUE_CB, FLAT_HD_BLUE_Y1, FLAT_HD_BLUE_CR, FLAT_HD_BLUE_Y2,},
    {FLAT_HD_GREEN_CB, FLAT_HD_GREEN_Y1, FLAT_HD_GREEN_CR, FLAT_HD_GREEN_Y2,},
};

#define MAKE_FLATLIST(patternlist)              \
{                                               \
   (patternlist),                               \
   sizeof(patternlist)/sizeof(FlatPattern),     \
}


FlatList flatsdlist             = MAKE_FLATLIST( flatsd );
FlatList flathdlist             = MAKE_FLATLIST( flathd );

/*** FUNCTION PROTOTYPES      ***/

