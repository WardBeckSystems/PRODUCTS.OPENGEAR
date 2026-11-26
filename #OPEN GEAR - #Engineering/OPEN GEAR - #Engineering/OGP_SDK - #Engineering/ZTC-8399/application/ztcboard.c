// Filename: ztcboard.c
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
// $Revision: 1.1 $ $Date: 2009/05/08 16:00:42 $                            
//                                                                          
// Description:
//      ZTC-8399 implementation of board-related functions.


#include "ztcboard.h"
#include "common/adclib.h"

#define ADC_LOGIC  2
#define ADC_LOAD   3
#define ADC_RAIL   4

/**
 *  get the load current in milliamps
 */
int getLoadCurrent(void)
{
   // convert at 3.225 mA/bit = 13 / 4 (approximately)
   unsigned int val = getAdcValue(ADC_LOAD);
   return (val * 13 + 2) / 4;
}

/**
 *  get the logic current in milliamps
 */
int getLogicCurrent(void)
{
   // convert at 0.485 mA/bit = 31/64
   unsigned int val = getAdcValue(ADC_LOGIC);
   return (val * 31 + 32) / 64;
}

/**
 *  get the load current in milliwatts
 */
int getPowerConsumption(void)
{
   // assume 12 volt supply
   return 12 * (getLoadCurrent() + getLogicCurrent());
}

/**
 *  Return the supply voltage for the board (mV)
 *  (prototype in common/board.h)
 */
int getSupplyVoltage(void)
{
   // for ZTC-83909, convert at 12.89 mV per bit
   // unsigned int val = 13 * getAdcValue(ADC_RAIL);
   // return val - (val >> 7);
   return 12000;
}

/**
 *  Return the total current used by the card (mA)
 *  (prototype in common/board.h)
 */
int getCardCurrent(void)
{
   return getLoadCurrent() + getLogicCurrent();
}

/**
 *  Return the unique rear module id sensed by the card
 */
int getRearModuleId(void)
{
   if (getBoardIssue () >= 4)
   {
      return (getOptionCardType() << 8) | (getRearModuleType() & 0xFF);
   }
   else
   {
      return getRearModuleType();   
   }
}

