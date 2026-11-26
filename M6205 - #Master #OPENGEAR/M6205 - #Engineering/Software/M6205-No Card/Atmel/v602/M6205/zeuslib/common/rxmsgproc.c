// Filename: rxmsgproc.c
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
//      Old version of rx message handler.

#include "common/rxmsgproc.h"
#include "common/command.h"
#include "common/ogp.h"

//#define COMMAND_OK

// structure for holding the handlers
static const RxMsgHandler *dispatchTable = NULL;

// number of handlers in table
static char numHandlers = 0;

// number of handlers in table
static uint8 msgCount = 0;

/**
 *  handle incoming debug messages
 */
void debugMsgHandler(uint8 source, uint8 dest, uint8 msg, uint16 len, 
                     unsigned char *data)
{
}

/**
 *  handle incoming command-line messages
 */
void cmdMsgHandler(uint8 source, uint8 dest, uint8 msg, uint16 len,
                   unsigned char *data)
{
   dest &= OGP_ADDRESS_MASK;
   ogpSendErrorMessage(source, msg | OGP_RESPONSE, OGP_OK);
   // make sure line is null-terminated
   data[len] = 0; 
#ifdef COMMAND_OK
   processLine(data);
#endif   
}

/**
 * initialize the message dispatcher
 */
void initRxMsgProc(const RxMsgHandler *table, uint8 tableSize)
{
   if (table != NULL)
   {
      dispatchTable = table;
      numHandlers = tableSize;
   }
   else
   {
      numHandlers = 0;
   }
}

/**
 *  return the number of messages received
 */
uint8 getRxMessageCount(void)
{
   return msgCount;
}

/** deal with OGP messages */
void rxMsgProc(unsigned char source, unsigned char dest, unsigned char msg,
               unsigned int len, unsigned char *data)
{
   uint8 ix;  // loop counter
   msgCount++;
   
   for (ix = 0; ix < numHandlers; ix++)
   {
      if (msg == dispatchTable[ix].msg)
      break;
   }

   // send to the handler if there is one
   if (ix < numHandlers)
      dispatchTable[ix].handler(source, dest, msg, len, data);

   // otherwise acknowledge the message but note it is unsupported
   else if (isOgpLocalAddr(dest) && ((msg & OGP_RESPONSE) == 0))
   {
      ogpSendErrorMessage(source, msg | OGP_RESPONSE, OGP_UNSUPPORTED); 
   }
}

