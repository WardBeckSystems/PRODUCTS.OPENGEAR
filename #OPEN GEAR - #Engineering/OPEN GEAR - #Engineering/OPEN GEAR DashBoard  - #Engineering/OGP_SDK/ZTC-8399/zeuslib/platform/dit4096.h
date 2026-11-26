// Filename: dit4096.h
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
//      have access to functions defined in dit4096.c

#ifndef __DIT4096_H_
#define __DIT4096_H_

/*** HEADER FILES TO INCLUDE  ***/
#include "common/types.h"

/*** CONSTANT DEFINITIONS           ***/
// register address for the DIT4096 Transmitter                              
#define  tx_RSVD0                           (0x00)                           
#define  tx_Control                         (0x01)                           
#define  tx_Power_Down_and_Clock            (0x02)                           
#define  tx_Audio_Serial_Port_Control       (0x03)                           
#define  tx_Interrupt_Status                (0x04)                           
#define  tx_Interrupt_Mask                  (0x05)                           
#define  tx_Interrupt_Mode                  (0x06)                           
#define  tx_Channel_Status_Buffer_Control   (0x07)                           
#define  tx_Channel_Buffer                  (0x08)    /* 0x08 to 0x37 */     

/*** TYPES DEFINITIONS              ***/
typedef enum 
{						// list of devices we can spi comm.
    dit40960,	dit4096start = dit40960,
    dit40961,
    dit40962,
    dit40963,	dit4096stop  = dit40963,			
    dit4096max 
} dit4096_list;

/*** EXTERNAL VARIABLE DEFINITIONS  ***/

/***  EXTERNAL FUNCTION PROTOTYPES     ***/
void	dit4096_Init(void);
boolean	dit4096_Write (dit4096_list device, uint8 reg, uint8 data);
boolean	dit4096_Read (dit4096_list device, uint8 reg, uint8 *data);

#endif
