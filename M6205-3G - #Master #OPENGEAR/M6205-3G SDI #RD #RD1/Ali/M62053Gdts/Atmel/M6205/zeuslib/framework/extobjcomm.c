// Filename: extobjcomm.c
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
//      Handles OGP messages relating to extended objects.


//#include <stdio.h>
//#include <string.h>

#include "framework/extobjcomm.h"
#include "common/binio.h"
#include "common/ogp.h"

// defines the structure of the extended object messages
#define XO_RC_OFFSET     0
#define XO_OID_OFFSET    1
#define XO_FRAG_OFFSET   3
#define XO_NEXT_OFFSET   5
#define XO_DLEN_OFFSET   7
#define XO_DATA_OFFSET   8

#define XO_REQ_LENGTH    5
#define XO_RESP_LENGTH   OGP_MTU
#define XO_DATA_LENGTH   (XO_RESP_LENGTH - XO_DATA_OFFSET)

// pointer to the table of external objects
static ExternalObj * const *objects = NULL;

// number of objects in the table
static uint16      numObjects = 0;

/**
 *  install the array of external objects
 *  so they are available for remote access
 */
void initExtObjTable(ExternalObj * const *objArray, uint16 objCount)
{
   objects    = objArray;
   numObjects = objCount;
}

/**
 *  return a pointer to the object with the specified oid
 */
static ExternalObj* getObjectByOid(uint16 oid)
{
   int ix;
   for (ix = 0; ix < numObjects; ix++)
   {
      if (objects[ix]->oid == oid)
         return objects[ix];
   }
   return NULL;
}

/**
 *  handle the OGP_GET_NUM_EXTOBJ message
 *  sends a response containing the number of objects
 *  NOT IMPLEMENTED
 */
void rxGetNumExtObj(uint8 source, uint8 dest, uint8 msg,
                    uint16 len, unsigned char *data);

/**
 *  handle the OGP_GET_EXT_OIDS message
 *  sends a response containing object IDs for the requested objects
 *  NOT IMPLEMENTED
 */
void rxGetExtObjOids(uint8 source, uint8 dest, uint8 msg,
                     uint16 len, unsigned char *data);

/**
 *  send an external object response to the control system
 */
static void sendExternalObj(ExternalObj *obj, uint16 frag, 
                            uint8 dest, uint8 msg)
{
   char buffer[OGP_MTU];
   uint8 dlen;

   // fill in the message
   buffer[XO_RC_OFFSET] = OGP_OK;                    // return code
   writeUint(obj->oid, &buffer[XO_OID_OFFSET]);      // object ID
   writeUint(frag,     &buffer[XO_FRAG_OFFSET]);     // fragment number
   
   // get the object itself to fill in the data field and return length
   dlen = writeExternalObj(obj, &frag, &buffer[XO_DATA_OFFSET], XO_DATA_LENGTH);
   
   writeUint(frag,     &buffer[XO_NEXT_OFFSET]);     // next fragment
   buffer[XO_DLEN_OFFSET] = dlen;                    // fragment length
   
   // and fire off the message
   ogpSendMessage(dest, msg, XO_DATA_OFFSET + dlen, buffer);
}

/**
 *  handle the OGP_GET_EXTERNAL_OBJ message
 *  sends a response containing part or all of the external object
 */
void rxGetExternalObj(uint8 source, uint8 dest, uint8 msg,
                      uint16 len, unsigned char *data)
{
   dest &= OGP_ADDRESS_MASK;

   // make sure the message is long enough
   if (len < XO_REQ_LENGTH)
   {
      ogpSendReply(source, msg, XO_REQ_LENGTH, data, OGP_INVALID_LENGTH);
   }

   else
   {
      // read the object ID and look up the param
      uint16 oid  = readUint(&data[XO_OID_OFFSET]);
      uint16 frag = readUint(&data[XO_FRAG_OFFSET]);
      ExternalObj *obj = getObjectByOid(oid);

      // return error if not found
      if (obj == NULL)
      {
         ogpSendReply(source, msg, XO_REQ_LENGTH, data, OGP_PARAM_NOTFOUND);
      }

      // otherwise fill in the struct and return OK
      else
      {
         sendExternalObj(obj, frag, source, msg | OGP_RESPONSE);
      }
   }
}

