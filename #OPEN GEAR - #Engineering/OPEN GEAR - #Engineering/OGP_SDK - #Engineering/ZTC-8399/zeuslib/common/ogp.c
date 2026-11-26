// Filename: ogp.c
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


#include "common/types.h"
#include "common/ogp.h"

// object used to send OGP messages
static OgpHandler sender = NULL;

// the local address (source address for transmitted frames)
static unsigned char localAddr = 0;

/**
 *  \fn     void setOgpLocalAddr(unsigned char addr)
 *  \brief  set the local address - source address for outgoing OGP messages.
 *  \param  addr - the new value of the local address
 *  \return void
 */
void setOgpLocalAddr(unsigned char addr)
{
   localAddr = addr & OGP_ADDRESS_MASK;
}

/**
 *  \fn     unsigned char getOgpLocalAddr(void)
 *  \brief  get the local address - source address for outgoing OGP messages.
 *  \param  void
 *  \return the value of the local address
 */
unsigned char getOgpLocalAddr(void)
{
   return localAddr;
}

/**
 *  \fn     boolean isOgpLocalAddr(unsigned char addr)
 *  \brief  Returns TRUE if the given address matches the local address
 *  \param  addr - address to be checked
 *  \return TRUE if addr is the local address, FALSE otherwise
 */
boolean isOgpLocalAddr(unsigned char addr)
{
   return (addr == localAddr);
}

/**
 *  \fn     void setOgpSender(OgpSender sender);
 *  \brief  initialize the OGP interface by installing a send function
 *  \param  handler - function to send OGP messages
 *  \return void
 */
void setOgpSender(OgpHandler handler)
{
   sender = handler;
}

/**
 *  \fn     void ogpInit(unsigned char addr, OgpHandler handler)
 *  \brief  convenience function to initialize the OGP interface
 *  \param  addr - source address for outgoing messages
 *  \param  handler - function to send OGP messages
 *  \return void
 */
void ogpInit(unsigned char addr, OgpHandler handler)
{
   setOgpLocalAddr(addr);
   setOgpSender(handler);
}

/**
 *  \fn     void ogpSendMessage(unsigned char dest,
 *                              unsigned char msg,
 *                              unsigned int len,
 *                              unsigned char *data);
 *  \brief  sends an OGP message via the configured interface
 *  \param  dest - destination address for the message
 *  \param  msg - message type
 *  \param  len - content length
 *  \param  data - content data
 *  \return void
 */
void ogpSendMessage(unsigned char dest,
                    unsigned char msg,
                    unsigned int len,
                    unsigned char *data)
{
   if (sender != NULL)
   {
      sender(localAddr, dest, msg, len, data);
   }
}

/**
 *  \fn     void ogpSendReply(unsigned char dest,
 *                            unsigned char msg,
 *                            unsigned int len,
 *                            unsigned char* data,
 *                            unsigned char rc);
 *  \brief  sends an OGP reply message via the configured interface
 *  \param  dest - destination address for the message
 *  \param  msg - original message type
 *  \param  len - content length
 *  \param  data - content data
 *  \param  rc - return code (to be stuffed into data[0]
 *  \return void
 */
void ogpSendReply(unsigned char dest,
                  unsigned char msg,
                  unsigned int len,
                  unsigned char* data,
                  unsigned char rc)
{
   data[OGP_RC_LOC] = rc;
   ogpSendMessage(dest, msg | OGP_RESPONSE, len, data);
}

/**
 *  \fn     void ogpSendErrorMessage(unsigned char dest,
 *                                   unsigned char msg,
 *                                   unsigned char rc)
 *  \brief  sends a one-byte OGP error message
 *  \param  dest - destination address for the message
 *  \param  msg - message type
 *  \param  rc - return code
 *  \return void
 */
void ogpSendErrorMessage(unsigned char dest,
                         unsigned char msg,
                         unsigned char rc)
{
   ogpSendMessage(dest, msg, 1, &rc);
}

/**
 *  \fn     void ogpSendTrap(unsigned char *content, unsigned int len);
 *  \brief  sends an OGP_TRAP message with the given content
 *  \param  content - message content
 *  \param  len - content length
 *  \return void
 */
void ogpSendTrap(unsigned char *content, unsigned int len)
{
   ogpSendMessage(OGP_ADDR_TRAP, OGP_TRAP, len, content);
}

/**
 *  \fn     void ogpSendRestartTrap(void);
 *  \brief  sends an OGP_TRAP message with value OGP_RESTART
 *  \param  void
 *  \return void
 */
/** Send an OGP_TRAP message with value OGP_RESTART. */
void ogpSendRestartTrap(void)
{
   char trapCode = OGP_RESTART;
   ogpSendTrap(&trapCode, 1);
}
