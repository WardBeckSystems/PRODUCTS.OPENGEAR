// Filename: osd_lib.h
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
//      have access to functions defined in osd_lib.c

#ifndef __OSD_LIB_H_
#define __OSD_LIB_H_

/*** HEADER FILES TO INCLUDE  ***/
#include "common/types.h"
#include "common/vidtypes.h"
#include "params/param.h"
#include "framework/parmenu.h"

/*** CONSTANT DEFINITIONS           ***/
#define OSD_BUTTON_NONE       0x1f
#define OSD_BUTTON_DOWN       0x17
#define OSD_BUTTON_UP         0x1b
#define OSD_BUTTON_LEFT       0x1d  // back
#define OSD_BUTTON_RIGHT      0x1e  // forward
#define OSD_BUTTON_ENTER      0x0f

/*** TYPES DEFINITIONS              ***/

typedef enum
{
    osddisplay,       // standard display colour
    osdhilite,
    osdinverse,
    osdborder,
    osddisplaymax
} osddisplay_id;


/***  EXTERNAL FUNCTION PROTOTYPES     ***/
void    InitOSDMenu(ParamMenu *menus,   uint8 osdsize,
                    NamedOid *statOids, uint8 statCount);
void    initOSDMonitor (boolean visible);
void    initOsdTask( uint8 taskid );
void    runOsdMonitorFormat( videoList vid );
void    osdTask( void );
void    processButtonPress( uint8 button );
void    updateDisplay(void);

/** notify the OSD that a parameter has changed */
void reportToOsd(Param* param, uint8 source);

#endif   // #ifndef __OSD_LIB_H_
