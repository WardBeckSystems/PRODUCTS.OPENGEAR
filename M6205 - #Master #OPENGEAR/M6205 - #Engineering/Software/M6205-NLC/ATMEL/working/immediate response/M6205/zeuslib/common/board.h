// Filename: board.h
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
// $Revision: 1.1 $ $Date: 2009/05/08 16:00:47 $                            
//                                                                          
// Description:
//      Defines generic prototypes for board-specific functions.
//      These functions must be implemented for each product.


#ifndef __BOARD_H
#define __BOARD_H

#include "framework/parmenu.h"

// rear module values as seen by card
#define REARID(R2,R1)           ((R2<<8)|R1)
     
#define RM_UNKNOWN              (REARID(0,0))          
#define RM_10BNC_8310_030       (REARID(0,1))
#define RM_10BNC_8320_030       (REARID(3,4))
#define RM_2BNC8AUD_8310_034    (REARID(3,4))
#define RM_100BNC_8310_031      (REARID(0,2))
#define RM_6BNC4AES_8310_035    (REARID(5,4))
#define RM_6BNC4AUD_8310_037    (REARID(9,4))
#define RM_10BNCSPLIT_8320_031  (REARID(4,4))

/**
 *  Return the supply voltage for the board (mV).
 *  Must be implemented by the application.
 */
int getSupplyVoltage(void);

/**
 *  Return the total current used by the card (mA).
 *  Must be implemented by the application.
 */
int getCardCurrent(void);

/**
 *  Return the unique rear module id sensed by the card
 *  Must be implemented by the application.
 */
int getRearModuleId(void);

/**
 * Function: getRearModuleName
 *    Return the rear module name.
 *
 * Param:
 *    buffer - the name that is filled in
 *
 * Return:
 *    The rear module name.
 */
char* getRearModuleName(char* buffer);

/**
 * Function: initRearModule
 *    Set the supported rear module array
 *
 * Param:
 *    goodRm - the array of the supported <NamedOid>
 *    length - the array length
 */
void initRearModule(NamedOid* goodRm, int length);

#endif

