// Filename: ogp.h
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
//      Functions to send OGP messages (openGear communications protocol).


#ifndef __OGP_H
#define __OGP_H

#include "common/ogpdef.h"
#include "common/types.h"

// OGP messages handlers must follow this prototype
typedef void (*OgpHandler)(unsigned char source,  // source address
                           unsigned char dest,    // destination address
                           unsigned char msg,     // message type
                           unsigned int  len,     // message length
                           unsigned char *data);  // message body

/** set the local address - source address for outgoing OGP messages. */
void setOgpLocalAddr(unsigned char addr);

/** get the local address - source address for outgoing OGP messages. */
unsigned char getOgpLocalAddr(void);

/** returns TRUE if the given address matches the local address */
boolean isOgpLocalAddr(unsigned char addr);

/** Set up the interface to send via the configured sender. */
void setOgpSender(OgpHandler txHandler);

/** initialize the OGP interface with the given address and tx handler */
void ogpInit(unsigned char addr, OgpHandler handler);

/** Send an OGP message to the specified destination. */
void ogpSendMessage(unsigned char dest, 
                    unsigned char msg,
                    unsigned int len,   
                    unsigned char *data);

/** Reply to an OGP command, with the given data, length and return code. */
void ogpSendReply(unsigned char dest, 
                  unsigned char msg,
                  unsigned int len, 
                  unsigned char* data,
                  unsigned char rc);

/** Send an OGP message with the specified message type and return code. */
void ogpSendErrorMessage(unsigned char dest,
                         unsigned char msg,
                         unsigned char rc);

/** Send an OGP_TRAP message with the given content. */
void ogpSendTrap(unsigned char *content, unsigned int len);

/** Send an OGP_TRAP message with value OGP_RESTART. */
void ogpSendRestartTrap(void);

#endif
