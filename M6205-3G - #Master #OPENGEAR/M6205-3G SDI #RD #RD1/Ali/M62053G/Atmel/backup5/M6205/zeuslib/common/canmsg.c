// Filename: canmsg.c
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
//      OGP messaging functions.
//      These are functions that depend on the specific message types
//      defined in canmsg.h.


#include "common/candrv.h"
#include "common/canmsg.h"

/**
 *  \fn     void canReply(uint8 dest, uint8 msg, uint8 len, uint8* data, uint8 rc)
 *  \brief  This is a convenience function to reply to an OGP command.
 *          It sets the return code, sets the response flag, and sends
 *          back a message with the specified number of bytes.
 *  \param  dest - destination address for the reply
 *  \param  msg - message being acknowledged
 *  \param  len - length of reply in bytes
 *  \param  data - buffer holding the reply
 *  \param  rc - return code to be sent as data[0]
 *  \return void
 */
void canReply(unsigned char dest, unsigned char msg,
              unsigned int len, unsigned char* data,
              unsigned char rc)
{
   data[OGP_RC_LOC] = rc;
   canSend(dest, msg | OGP_RESPONSE, len, data);
}

/**
 *  \fn     void sendCanTrapCode(unsigned char code)
 *  \brief  Sends a OGP_TRAP message with the specified value.
 *  \param  code - trap value to send
 *  \return void
 */
void sendCanTrapCode(unsigned char code)
{
   canSend(OGP_ADDR_TRAP, OGP_TRAP, 1, &code);
}

/**
 *  \fn     void sendRestartTrap(void)
 *  \brief  Sends a OGP_TRAP message to indicate device has restarted.
 *  \param  void
 *  \return void
 */
void sendRestartTrap(void)
{
   sendCanTrapCode(OGP_RESTART);
}

