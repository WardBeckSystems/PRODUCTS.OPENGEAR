// Filename: parcomm.c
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
//      Handles OGP access to the parameter database.


// system includes
#include <stdio.h> //Ali-Add
#include <string.h>

#include "common/binio.h"
#include "common/ogp.h"
#include "common/clock.h"

#include "framework/parcomm.h"
#include "framework/parman.h"
#include "framework/logcomm.h" //Ali-Add
#include "framework/logman.h" //Ali-Add

/**
 *  send a parameter value to the control system
 */
static void sendParamValue(Param *param, uint8 dest, uint8 msg)
{
   char buffer[OGP_MTU];
   uint8 dlen = writeParamValue(param, &buffer[4]);

   buffer[0] = OGP_OK;
   writeUint(param->oid, &buffer[1]);
   buffer[3] = dlen;

   ogpSendMessage(dest, msg, dlen + 4, buffer);
}

/**
 *  send an element of an array parameter to the control system
 */
static void sendArrayElement(Param *param, uint8 index, uint8 dest, uint8 msg)
{
   char buffer[OGP_MTU];
   uint8 dlen = writeParamElement(param, index, &buffer[6]);

   // return OK if something is written, otherwise send back an error
   if (dlen > 0)
      buffer[0] = OGP_OK;
   else
      buffer[0] = OGP_PARAM_BADINDEX;

   writeUint(param->oid, &buffer[1]);
   writeUint(index,      &buffer[3]);
   buffer[5] = dlen;

   ogpSendMessage(dest, msg, dlen + 6, buffer);
}

/**
 *  handle the OGP_GET_NUMPARAMS message
 */
void rxGetNumParams(uint8 source, uint8 dest, uint8 msg,
                    uint16 len, unsigned char *data)
{
   char message[8];

   len = 0;       // keep compiler happy
   data = 0;      // keep compiler happy
   dest &= OGP_ADDRESS_MASK;

   message[0] = OGP_OK;
   writeUint(getNumParams(), &message[1]);
   ogpSendMessage(source, msg | OGP_RESPONSE, 3, message);
}

/**
 *  handle the OGP_GET_PARAMOIDS message
 */
void rxGetParamOids(uint8 source, uint8 dest, uint8 msg,
                    uint16 len, unsigned char *data)
{
   dest &= OGP_ADDRESS_MASK;

   // make sure the message is long enough
   if (len < 4)
   {
      ogpSendReply(source, msg, 3, data, OGP_INVALID_LENGTH);
   }

   else
   {
      // read the starting index and the number to get
      uint16 numParams = getNumParams();
      uint16 start = readUint(&data[1]);
      uint8  count = data[3];
      if (count == 0 || count > 128)
        count = 128;

      // return error if not found
      if (start >= numParams)
      {
         ogpSendReply(source, msg, 3, data, OGP_PARAM_NOTFOUND);
      }

      // otherwise fill in the struct and return OK
      else
      {
         char buffer[OGP_MTU];
         uint8 ix;

         if (start + count > numParams)
            count = numParams - start;

         writeUint(start, &buffer[1]);
         buffer[3] = count;

         for (ix = 0; ix < count; ix++)
         {
            writeUint(getParamByIndex(start + ix)->oid, &buffer[4 + 2 * ix]);
         }
         ogpSendReply(source, msg, 4 + 2 * count, buffer, OGP_OK);
      }
   }
}

/**
 *  handle the OGP_GET_DESCRIPTOR message
 */
void rxGetDescriptor(uint8 source, uint8 dest, uint8 msg,
                     uint16 len, unsigned char *data)
{
   dest &= OGP_ADDRESS_MASK;

   // make sure the message is long enough
   if (len < 3)
   {
      ogpSendReply(source, msg, 3, data, OGP_INVALID_LENGTH);
   }

   else
   {
      // read the object ID and look up the param
      uint16 oid = readUint(&data[1]);
      Param *param = getParamByOid(oid);

      // return error if not found
      if (param == NULL)
      {
         ogpSendReply(source, msg, 3, data, OGP_PARAM_NOTFOUND);
      }

      // otherwise fill in the struct and return OK
      else
      {
         char buffer[OGP_MTU];
         uint8 dlen = writeParamDescriptor(param, &buffer[1]);
         ogpSendReply(source, msg, dlen + 1, buffer, OGP_OK);
      }
   }
}

/**
 *  handle the OGP_GET_PARAM_NAME message
 */
void rxGetParamName(uint8 source, uint8 dest, uint8 msg,
                    uint16 len, unsigned char *data)
{
   dest &= OGP_ADDRESS_MASK;

   // make sure the message is long enough
   if (len < 3)
   {
      ogpSendReply(source, msg, 3, data, OGP_INVALID_LENGTH);
   }

   else
   {
      // read the object ID and look up the param
      uint16 oid = readUint(&data[1]);
      Param *param = getParamByOid(oid);

      // return error if not found
      if (param == NULL)
      {
         ogpSendReply(source, msg, 3, data, OGP_PARAM_NOTFOUND);
      }

      // otherwise fill in the struct and return OK
      else
      {
         char buffer[64];
         uint8 namelen;
         writeUint(param->oid, &buffer[1]);
         getParamName(param, &buffer[4]);
         namelen = strlen(&buffer[4]) + 1;
         buffer[3] = namelen;
         ogpSendReply(source, msg, 4 + namelen, buffer, OGP_OK);
      }
   }
}

/**
 *  handle the OGP_GET_PARAM message
 */
void rxGetParam(uint8 source, uint8 dest, uint8 msg,
                uint16 len, unsigned char *data)
{
   dest &= OGP_ADDRESS_MASK;

   // make sure the message is long enough
   if (len < 3)
   {
      ogpSendReply(source, msg, 3, data, OGP_INVALID_LENGTH);
   }

   else
   {
      // read the object ID and look up the param
      uint16 oid = readUint(&data[1]);
      Param *param = getParamByOid(oid);

//Ali-Add Start
      if (oid == DATA_LOGGING_OID)
	  {
         //unsigned int t = getTickCount();

		 //cprintf("request received: %.5u\n", t);
		 rxLoggingData(data);

   		 if (getCurrentAdd())
   		 {  
	  	    //readNlcLoggingValues();
      	    sendLoggingResponse();
   		 }
/*		 ogpSendMessage(0x00, //dest 
                        msg | 0x80, //msg type
                        len,  //len      
                        data  //data
					    ); // */		 
	  }
	  else
	  {
//Ali-Add End	  
      
	  // return error if not found
      if (param == NULL)
      {
         ogpSendReply(source, msg, 3, data, OGP_PARAM_NOTFOUND);
      }

      // otherwise fill in the struct and return OK
      else
      {
         sendParamValue(param, source, msg | OGP_RESPONSE);
      }
	  } //Ali-Add
   }
}

/**
 *  handle the OGP_SET_PARAM message
 */
void rxSetParam(uint8 source, uint8 dest, uint8 msg,
                uint16 len, unsigned char *data)
{
   dest &= OGP_ADDRESS_MASK;

   // make sure the message is long enough
   if (len < 4)
   {
      ogpSendReply(source, msg, 3, data, OGP_INVALID_LENGTH);
   }

   else
   {
      // read the object ID and look up the param
      uint16 oid  = readUint(&data[1]);
      uint8 size  = data[3];
      uint8 rc = setParamValueAbs(oid, &data[4], size, PARAMSRC_REMOTE);

      // if there is an error, send back the error code
      if (rc != OGP_OK)
      {
         ogpSendReply(source, msg, 3, data, rc);
      }

      // otherwise send back the value
      else
      {
         sendParamValue(getParamByOid(oid), source, msg | OGP_RESPONSE);
      }
   }
}

/**
 *  handle the OGP_SET_RELATIVE message
 */
void rxSetRelative(uint8 source, uint8 dest, uint8 msg,
                   uint16 len, unsigned char *data)
{
   dest &= OGP_ADDRESS_MASK;

   // make sure the message is long enough
   if (len < 6)
   {
      ogpSendReply(source, msg, 3, data, OGP_INVALID_LENGTH);
   }

   else
   {
      // read the object ID and look up the param
      uint16 oid  = readUint(&data[1]);
      int16 delta = readUint(&data[4]);
      uint8 rc = setParamValueRel(oid, delta, PARAMSRC_REMOTE);

      // if there is an error, send back the error code
      if (rc != OGP_OK)
      {
         ogpSendReply(source, msg, 3, data, rc);
      }

      // otherwise send the value
      else
      {
         sendParamValue(getParamByOid(oid), source, msg | OGP_RESPONSE);
      }
   }
}

/**
 *  handle the OGP_GET_ARRAY_ELEMENT message
 *  sends a response containing the value of the requested parameter
 */
void rxGetArrayElement(uint8 source, uint8 dest, uint8 msg,
                       uint16 len, unsigned char *data)
{
   dest &= OGP_ADDRESS_MASK;

   // make sure the message is long enough
   if (len < 5)
   {
      ogpSendReply(source, msg, 5, data, OGP_INVALID_LENGTH);
   }

   else
   {
      // read the object ID and look up the param
      uint16 oid   = readUint(&data[1]);
      uint8  index = readUint(&data[3]);
      Param *param = getParamByOid(oid);

      // return error if not found
      if (param == NULL)
      {
         ogpSendReply(source, msg, 5, data, OGP_PARAM_NOTFOUND);
      }

      // otherwise fill in the struct and return OK
      else
      {
         sendArrayElement(param, index, source, msg | OGP_RESPONSE);
      }
   }
}

/**
 *  handle the OGP_SET_ARRAY_ELEMENT message
 *  sets the value of the specified parameter
 */
void rxSetArrayElement(uint8 source, uint8 dest, uint8 msg,
                       uint16 len, unsigned char *data)
{
   dest &= OGP_ADDRESS_MASK;

   // make sure the message is long enough
   if (len < 6 || len < 6 + (uint8) data[5])
   {
      ogpSendReply(source, msg, 6, data, OGP_INVALID_LENGTH);
   }

   else
   {
      // read the object ID and look up the param
      uint16 oid    = readUint(&data[1]);
      uint16 index  = readUint(&data[3]);
      uint8 size    = data[5];
      uint8 rc = setParamElement(oid, index, &data[6], size, PARAMSRC_REMOTE);

      // if there is an error, send back the error code
      if (rc != OGP_OK)
      {
         ogpSendReply(source, msg, 6, data, rc);
      }

      // otherwise send back the value
      else
      {
         sendArrayElement(getParamByOid(oid), index, source, msg | OGP_RESPONSE);
      }
   }
}

/**
 *  report a parameter change to the control system via OGP
 */
void reportToCan(Param* param, uint8 source)
{
   if (source != PARAMSRC_REMOTE)
   {
      sendParamValue(param, OGP_ADDR_TRAP, OGP_REPORT_PARAM);
   }
}

/**
 *  report a parameter change to the cards via OGP
 */
void reportToBroadcast(Param* param, uint8 source)
{
   if (source != PARAMSRC_REMOTE)
   {
      sendParamValue(param, OGP_ADDR_BCAST, OGP_REPORT_PARAM);
   }
}


/**
 *  send an OGP_PARAM_CHANGED trap indicating that a param has changed
 */
void sendParamChangeTrap(ObjectID oid, uint8 changeCode)
{
   char buffer[4];

   // just format the message and send it
   buffer[0] = OGP_PARAM_CHANGED;
   writeUint(oid, &buffer[1]);
   buffer[3] = changeCode;

   ogpSendMessage(OGP_ADDR_TRAP, OGP_TRAP, 4, buffer);
}
