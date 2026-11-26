// Filename: cs8416.h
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
//      have access to functions defined in cs8416.c

#ifndef __CS8416A_H_
#define __CS8416A_H_

/*** HEADER FILES TO INCLUDE  ***/
#include "common/types.h"
#include <macros.h>

/*** CONSTANT DEFINITIONS           ***/
// Audio Format Detect Register.  READ ONLY!
#define AFD_PCM         (BIT(7))
#define AFD_IEC61937    (BIT(5))
#define AFD_DTS_LD      (BIT(4))
#define AFD_DTS_CD      (BIT(3))
#define AFD_DGTL_SIL    (BIT(1))
#define AFD_96KHZ       (BIT(0))

/*** TYPES DEFINITIONS              ***/
typedef enum 
{						// list of devices we can spi comm.
    cs84160,    cs8416start = cs84160,
    cs84161,
    cs84162,
    cs84163,    cs8416stop  = cs84163,			
    cs8416max 
} cs8416_list;
	     
/***  EXTERNAL FUNCTION PROTOTYPES     ***/

void cs8416_SetDirectCopy (cs8416_list device, boolean direct);
uint8 cs8416_GetAudioFormat (cs8416_list device);
boolean cs8416_IsAudioPresent (cs8416_list device);

void	cs8416_Init( void );
boolean	cs8416_Write ( cs8416_list device, uint8 reg, uint8 data );
boolean	cs8416_Read ( cs8416_list device, uint8 reg, uint8 *data );

#endif
