// Filename: s2p_lib.h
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
//      have access to functions defined in s2p_lib.c

#ifndef __S2P_H_
#define __S2P_H_

/*** HEADER FILES TO INCLUDE  ***/
#include "common/types.h"
#include "common/vidtypes.h"

/*** CONSTANT DEFINITIONS           ***/

/*** TYPES DEFINITIONS              ***/
typedef enum
{
    s2pve,          // video encoder
    s2pdaug,        // daughter board
    s2pc0vid,       // clock gen 0 video standard
    s2pc1vid,       // clock gen 1 video standard
    s2pc0rst,       // clock gen 0 reset
    s2pc1rst,       // clock gen 1 reset
    s2pdes0,        // gs1560a deserializer 0
    s2pdes1,        // gs1560a serializer 1
    s2pser0,        // gs1532 serializer 0
    s2pser1,        // gs1532 serializer 1
    s2pmax
} s2p_list;

/***  EXTERNAL FUNCTION PROTOTYPES     ***/
void    s2p_Init( void );
boolean s2p_Set ( s2p_list device, uint8 value ); 
uint16  s2p_Read( void );

void flipDeserializerReset( uint8 device );   
void flipSerializerReset( uint8 device );   


void selectReference(uint8 source);


#endif
