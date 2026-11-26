// Filename: snmpmap.c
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
// $Revision: 1.1 $ $Date: 2009/05/08 16:00:53 $                            
//                                                                          
// Description:
//      Handles OGP messages relating to SNMP structure.


#include <stdio.h>
#include <string.h>

#include "common/binio.h"
#include "common/ogp.h"
#include "common/product.h"

#include "framework/snmpmap.h"

// defines the structure of the response messages
// MIBBASEOID and TRAPBASEOID
#define MBASE_RC_OFFSET     0
#define MBASE_LEN_OFFSET    1
#define MBASE_NAME_OFFSET   2

// MIB_OBJOID and MIB_TRAPOID
#define MIB_RC_OFFSET      0
#define MIB_OID_OFFSET     1
#define MIB_LEN_OFFSET     3
#define MIB_NAME_OFFSET    4
#define MIB_MSG_LEN        64

// required length for each request type
#define MBASE_REQ_LEN      1  // get the base MIB object
#define MIB_REQ_LEN        3  // get MIB for parameter

// array of params with their SNMP OIDs
static NamedOid *mibOids = NULL;
static uint16    mibCount = 0;

// array of params with their TRAP OIDs
static NamedOid *trapOids = NULL;
static uint16    trapCount = 0;

/**
 *  initialize the SNMP data structures
 *  so they are available for remote access
 */
void initSnmpMap(NamedOid*   pMibOids,
                 uint16      pMibCount,
                 NamedOid*   pTrapOids,
                 uint16      pTrapCount)
{
   mibOids   = pMibOids;
   mibCount  = pMibCount;
   trapOids  = pTrapOids;
   trapCount = pTrapCount;

   if (mibOids == NULL)
      mibCount = 0;

   if (trapOids == NULL)
      trapCount = 0;
}

/**
 *  hide the compiler warnings
 */
static void useUnused(uint8 dest, uint8 len, uint8* data)
{
}

/**
 *  handle the OGP_GET_SNMP_MIBBASE message
 *  sends a response containing the base OID for the MIB
 */
//Ali-Add Test Start
void rxGetMibBaseOid2(uint8 source, uint8 dest, uint8 msg, uint16 len,
                     unsigned char *data)
{
   cprintf("OGP_GET_SNMP_BASE\n");
   cprintf("source = %X\n", source);
   cprintf("dest = %X\n", dest);
   cprintf("msg = %X\n", msg);
   
   ogpSendErrorMessage(source, msg | OGP_RESPONSE, OGP_UNSUPPORTED); 
   useUnused(dest, len, data);
}

void sendMibBaseOid(void)
{
   char  buffer[MIB_MSG_LEN];
   char* oidstr = getMibBaseOid(&buffer[MBASE_NAME_OFFSET]);
   uint8 dlen   = strlen(oidstr) + 1;

   buffer[MBASE_LEN_OFFSET] = dlen;
   ogpSendReply(0x00, 0x56, MBASE_NAME_OFFSET + dlen, buffer, OGP_OK);
}
//Ali-Add Test End
void rxGetMibBaseOid(uint8 source, uint8 dest, uint8 msg, uint16 len,
                     unsigned char *data)
{
   char  buffer[MIB_MSG_LEN];
   char* oidstr = getMibBaseOid(&buffer[MBASE_NAME_OFFSET]);
   uint8 dlen   = strlen(oidstr) + 1;

   buffer[MBASE_LEN_OFFSET] = dlen;
   ogpSendReply(source, msg, MBASE_NAME_OFFSET + dlen, buffer, OGP_OK);
   useUnused(dest, len, data);
}

/**
 *  find the index of the given oid in an array of NamedOids
 *  returns the index or count if not found
 */
static uint16 findNamedOid(ObjectID oid, NamedOid *oids, uint16 count)
{
   uint16 ix;
   for (ix = 0; ix < count; ix++)
   {
      if (oid == oids[ix].oid)
         break;
   }
   return ix;
}

/**
 *  handle the OGP_GET_SNMP_OID and OGP_GET_TRAP_OID messages
 *  sends a response containing the SNMP OID for a parameter
 */
static void rxGetSnmpOid(uint8 source, uint8 msg, uint16 len, uint8 *data,
                         NamedOid *params, uint16 numParams)
{
   // make sure request is long enough
   if (len < MIB_REQ_LEN)
   {
      ogpSendErrorMessage(source, msg | OGP_RESPONSE, OGP_INVALID_LENGTH);
   }
   else
   {
      uint16 oid = readUint(&data[MIB_OID_OFFSET]);
      uint16 index = findNamedOid(oid, params, numParams);

	  // return error message if not found
      if (index >= numParams)
      {
		 ogpSendReply(source, msg, 3, data, OGP_PARAM_NOTFOUND);
      }

      // otherwise fill in the struct and return OK
      else
      {
         char buffer[MIB_MSG_LEN];
         const char* name = params[index].name;
         int dlen = cstrlen(name) + 1;

         writeUint(oid, &buffer[MIB_OID_OFFSET]);
         buffer[MIB_LEN_OFFSET] = dlen;
         cstrcpy(&buffer[MIB_NAME_OFFSET], name);

         ogpSendReply(source, msg, MIB_NAME_OFFSET + dlen, buffer, OGP_OK);
      }
   }
}

/**
 *  handle the OGP_GET_SNMP_OID message
 *  sends a response containing the SNMP OID for a param,
 *  relative to the base MIB OID.
 */
void rxGetMibObject(uint8 source, uint8 dest, uint8 msg, uint16 len,
                    unsigned char *data)
{
   rxGetSnmpOid(source, msg, len, data, mibOids, mibCount);
   dest &= OGP_ADDRESS_MASK; // hide compiler warning
}

/**
 *  handle the OGP_GET_TRAP_OID message
 *  sends a response containing the trap OID for a param,
 *  relative to the base MIB OID.
 */
void rxGetTrapObject(uint8 source, uint8 dest, uint8 msg, uint16 len,
                     unsigned char *data)
{
   rxGetSnmpOid(source, msg, len, data, trapOids, trapCount);
   dest &= OGP_ADDRESS_MASK; // hide compiler warning
}
