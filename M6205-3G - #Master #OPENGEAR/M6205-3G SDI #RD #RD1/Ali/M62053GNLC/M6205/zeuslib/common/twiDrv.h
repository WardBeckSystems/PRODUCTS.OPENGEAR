// Filename: twiDrv.h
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
// $Revision: 1.1 $ $Date: 2009/05/08 16:00:48 $                            
//                                                                          
// Description:

/**
 * File:    twiDrv.h
 *    Two-wire serial interface driver. This drive does not use the ISR
 *    instead, it uses while loop to check TWINT bit in TWCR register.
 *    and it only handles Master Transmitter and Master Receiver modes.
 */

#ifndef TWIDRV_H_
#define TWIDRV_H_

#include "common/types.h"

/*******************************************************************
                 P R O T O T Y P E S
*******************************************************************/
/**
 *  Function:  twiInit
 *    initialize the AVR port for the TWI/I2C interface
 */
void twiInit(void);

/**
 *  Function:  twiStart
 *    Set START condition on TWI/I2C interface
 *
 *  Param:
 *    errNum - The status code in TWSR with Prescaler Bits are 0
 *
 *  Return:
 *    The boolean to indicate success or fail
 */
boolean twiStart(uint8* errNum);

/**
 *  Function:  twiReStart
 *    Set RESTART condition on TWI/I2C interface
 *
 *  Param:
 *    errNum - The status code in TWSR with Prescaler Bits are 0
 *
 *  Return:
 *    The boolean to indicate success or fail
 */
boolean twiReStart(uint8* errNum);

/**
 *  Function:  twiStop
 *    Set STOP condition on TWI/I2C interface
 */
void twiStop(void);

/**
 *  Function:  twiWriteSLAW
 *    Write SLA+W (slave write address) byte to enter into
 *    Master Transmitter Mode
 *
 *  Param:
 *    byte - a byte write to the I2C device
 *    errNum - The status code in TWSR with Prescaler Bits are 0
 *
 *  Return:
 *    The boolean to indicate success or fail
 */
boolean twiWriteSLAW(uint8 byte_ui, uint8* errNum);

/**
 *  Function:  twiWriteSLAR
 *    Write SLA+R (slave read address) byte to enter into
 *    Master Receiver Mode
 *
 *  Param:
 *    byte_ui - a byte write to the I2C device
 *    errNum - The status code in TWSR with Prescaler Bits are 0
 *
 *  Return:
 *    The boolean to indicate success or fail
 */
boolean twiWriteSLAR(uint8 byte_ui, uint8* errNum);

/**
 *  Function:  twiWriteData
 *    Write data bytes to slave device
 *
 *  Param:
 *    byte_ui - a bytes array to write to the I2C device
 *    len_ui  - the length of the bytes array
 *    errNum - The status code in TWSR with Prescaler Bits are 0
 *
 *  Return:
 *    The boolean to indicate success or fail
 */
boolean twiWriteData(uint8* byte_ui, uint8 len_ui, uint8* errNum);

/**
 *  Function:  twiReadData
 *    Read data bytes from slave device
 *
 *  Param:
 *    byte_ui - a bytes array to store the data from the slave device
 *    len_ui  - the length of the bytes array
 *    errNum - The status code in TWSR with Prescaler Bits are 0
 *
 *  Return:
 *    The boolean to indicate success or fail
 */
boolean twiReadData(uint8* byte_ui, uint8 len_ui, uint8* errNum);

#endif

