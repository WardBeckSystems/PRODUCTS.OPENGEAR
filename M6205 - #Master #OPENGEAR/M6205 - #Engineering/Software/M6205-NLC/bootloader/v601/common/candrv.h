// Filename: candrv.h
// Project: OGP-SDK-AVR openGear AVR Software Development Kit for the Bootloader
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
// $Revision: 1.1 $ $Date: 2009/05/08 16:00:41 $                            
//                                                                          
// Description:
//      Header file for AVR CAN driver.


#ifndef __candrv_h
#define __candrv_h

#include "common/types.h"

// return codes
#define CANERR_OK         0  // success
#define CANERR_NOSOCK     1  // no socket (mob) available
#define CANERR_NOSPACE    2  // not enough space in the tx queue
#define CANERR_TOOLONG    3  // message exceeds MTU

// CAN broadcast address
#define CANBCAST          0x3F
// CAN multicast address for software upgrade
#define CAN_UPGRADE_ADDR  0x3E
// Invalid CAN address for modules
#define CANADDR_NONE      0x00
// CAN address for the FINC
#define CANADDR_FINC      0x00
// CAN address for inbound messages (e.g. traps)
#define CANADDR_TRAP      0x01

// can receive handlers must follow this prototype
typedef void (*CanRxHandler)(unsigned char source,  // source address
                             unsigned char dest,    // destination address
                             unsigned char msg,     // message type
                             unsigned int len,      // message length
                             unsigned char *data);  // message body

// initialize the CAN bus
void canInit(unsigned char addr);

// provide a callback function to handle incoming messages
void canSetRxHandler(CanRxHandler handler);

// process whatever is in the receive buffer
void canReceive(void);

// set the local address (source address for outgoing messages)
void canSetLocalAddr(unsigned char addr);

// Start listening for messages on the specified address.
boolean canAddRxAddress(unsigned char addr);

// Start listening for messages on the specified address.
void canRemoveRxAddress(unsigned char addr);

// send a message via the CAN bus
unsigned char canSend(unsigned char dest,           // destination address
                      unsigned char msg,            // message type
                      unsigned int len,             // message length
                      unsigned char *data);         // message body

// how much space is available on tx queue
unsigned int canTxSpace(void);

// reset the CAN error counts
void canClearErrors(void);

// clear the CAN rx and tx buffers
void canClearBuffers(void);

// build an error report for the CAN bus
void canErrorReport(unsigned char *message);

/** send a standard one byte error message */
void sendCanErrorMessage(unsigned char dest,
                         unsigned char msg,
                         unsigned char rc);

#endif

