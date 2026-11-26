// Filename: menucomm.c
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
//      Handles OGP messages relating to menu structure.


#include <stdio.h>
#include <string.h>

#include "common/binio.h"
#include "common/ogp.h"
#include "framework/menucomm.h"

// defines the structure of the menu messages
#define MSG_RC_OFFSET     0
#define MSG_GROUP_OFFSET  1
#define MSG_MENU_OFFSET   2
#define MSG_DLEN_OFFSET   3
#define MSG_DATA_OFFSET   4

// special offset for menu count and menu state
#define MSG_COUNT_OFFSET  2
#define MSG_STATE_OFFSET  3

// length of messages
#define MSG_STATE_LENGTH  4

// required length for each request type
#define MSN_REQ_LEN       2  // get menuset name
#define MC_REQ_LEN        2  // get menu count
#define MN_REQ_LEN        3  // get menu name
#define MO_REQ_LEN        3  // get menu oids

// pointer to the available menu groups
static MenuGroup *menuGroups = NULL;

// number of menu groups available
static uint8     numGroups  = 0;

/**
 *  install the specified menus
 *  so they are exposed for remote access
 */
void initMenuComm(MenuGroup *groups, uint8 groupCount)
{
   menuGroups = groups;
   numGroups  = groupCount;
}

/**
 *  handle the OGP_GET_MENUSET_NAME message
 *  sends a response containing the name of the requested menu group
 */
void rxGetMenuSetName(uint8 source, uint8 dest, uint8 msg, uint16 len,
                      unsigned char *data)
{
   dest &= OGP_ADDRESS_MASK;

   // make sure message is long enough
   if (len < MSN_REQ_LEN)
   {
      ogpSendErrorMessage(source, msg | OGP_RESPONSE, OGP_INVALID_LENGTH);
   }
   else
   {
      uint8 group = data[MSG_GROUP_OFFSET];
      if (group < numGroups)
      {
         char buffer[64];
         const char* name = menuGroups[group].name;
         int dlen = cstrlen(name) + 1;

         buffer[MSG_GROUP_OFFSET] = group;
         buffer[MSG_DLEN_OFFSET]  = dlen;
         cstrcpy(&buffer[MSG_DATA_OFFSET], name);
         ogpSendReply(source, msg, MSG_DATA_OFFSET + dlen, buffer, OGP_OK);
      }
      else
      {
         ogpSendReply(source, msg, MSN_REQ_LEN, data, OGP_PARAM_NOTFOUND);
      }
   }
}

/**
 *  handle the OGP_GET_MENU_COUNT message
 *  sends a response containing the number of menus in the requested group
 */
void rxGetMenuCount(uint8 source, uint8 dest, uint8 msg,
                    uint16 len, unsigned char *data)
{
   dest &= OGP_ADDRESS_MASK;

   // make sure message is long enough
   if (len < MC_REQ_LEN)
   {
      ogpSendErrorMessage(source, msg | OGP_RESPONSE, OGP_INVALID_LENGTH);
   }
   else
   {
      uint8 group = data[MSG_GROUP_OFFSET];
      if (group < numGroups)
      {
         char buffer[8];
         buffer[MSG_GROUP_OFFSET] = group;
         buffer[MSG_COUNT_OFFSET] = menuGroups[group].numMenus;
         ogpSendReply(source, msg, MSG_COUNT_OFFSET + 1, buffer, OGP_OK);
      }
      else
      {
         ogpSendReply(source, msg, MC_REQ_LEN, data, OGP_PARAM_NOTFOUND);
      }
   }
}

/**
 *  handle the OGP_GET_MENU_NAME message
 *  sends a response containing the name of the specified menu
 */
void rxGetMenuName(uint8 source, uint8 dest, uint8 msg,
                   uint16 len, unsigned char *data)
{
   dest &= OGP_ADDRESS_MASK;

   // make sure message is long enough
   if (len < MN_REQ_LEN)
   {
      ogpSendErrorMessage(source, msg | OGP_RESPONSE, OGP_INVALID_LENGTH);
   }
   else
   {
      uint8 group = data[MSG_GROUP_OFFSET];
      uint8 menu  = data[MSG_MENU_OFFSET];
      if (group < numGroups && menu < menuGroups[group].numMenus)
      {
         char buffer[64];
         const char* name = menuGroups[group].menu[menu].name;
         int dlen = cstrlen(name) + 1;
         int uid = menuGroups[group].menu[menu].uniqueId; //Ali-Add
		  
         buffer[MSG_GROUP_OFFSET] = group;
         buffer[MSG_MENU_OFFSET]  = menu;
         buffer[MSG_DLEN_OFFSET]  = dlen;
         cstrcpy(&buffer[MSG_DATA_OFFSET], name);
		 //writeUint(uid, &buffer[MSG_DATA_OFFSET + dlen]); //Ali-Add
 		 buffer[MSG_DATA_OFFSET + dlen] = group; //Ali-Add
		 buffer[MSG_DATA_OFFSET + dlen + 1] = menu;//Ali-Add
		    
//Ali-Rem         ogpSendReply(source, msg, MSG_DATA_OFFSET + dlen, buffer, OGP_OK);
         ogpSendReply(source, msg, MSG_DATA_OFFSET + dlen + 2, buffer, OGP_OK); //Ali-Add
      }
      else
      {
         ogpSendReply(source, msg, MN_REQ_LEN, data, OGP_PARAM_NOTFOUND);
      }
   }
}

/**
 *  handle the OGP_GET_MENU_OIDS message
 *  sends a response containing the OIDS for the specified menu
 */
void rxGetMenuOids(uint8 source, uint8 dest, uint8 msg,
                   uint16 len, unsigned char *data)
{
   dest &= OGP_ADDRESS_MASK;

   // make sure message is long enough
   if (len < MO_REQ_LEN)
   {
      ogpSendErrorMessage(source, msg | OGP_RESPONSE, OGP_INVALID_LENGTH);
   }
   else
   {
      uint8 group = data[MSG_GROUP_OFFSET];
      uint8 menu  = data[MSG_MENU_OFFSET];

      if (group < numGroups && menu < menuGroups[group].numMenus)
      {
         char buffer[OGP_MTU];
         ParamMenu *pmenu = &menuGroups[group].menu[menu];
         int ix;

         uint8 numItems = pmenu->numItems;
         if (numItems > MAX_MENU_ITEMS)
            numItems = MAX_MENU_ITEMS;

         buffer[MSG_GROUP_OFFSET] = group;
         buffer[MSG_MENU_OFFSET]  = menu;
         buffer[MSG_DLEN_OFFSET]  = numItems;

         for (ix = 0; ix < numItems; ix++)
         {
            writeUint(pmenu->items[ix], &buffer[MSG_DATA_OFFSET + 2 * ix]);
         }
         ogpSendReply(source, msg, MSG_DATA_OFFSET + 2 * numItems,
                      buffer, OGP_OK);
      }
      else
      {
         ogpSendReply(source, msg, MO_REQ_LEN, data, OGP_PARAM_NOTFOUND);
      }
   }
}

/**
 *  handle the OGP_GET_MENU_STATE message
 *  sends a response containing the visibility for the specified menu
 */
void rxGetMenuState(uint8 source, uint8 dest, uint8 msg,
                    uint16 len, unsigned char *data)
{
   dest &= OGP_ADDRESS_MASK;

   // make sure message is long enough
   if (len < MO_REQ_LEN)
   {
      ogpSendErrorMessage(source, msg | OGP_RESPONSE, OGP_INVALID_LENGTH);
   }
   else
   {
      uint8 group = data[MSG_GROUP_OFFSET];
      uint8 menu  = data[MSG_MENU_OFFSET];

      if (group < numGroups && menu < menuGroups[group].numMenus)
      {
         ParamMenu *pmenu = &menuGroups[group].menu[menu];
         char buffer[MSG_STATE_LENGTH];
         uint8 state = OGP_MENU_NORMAL;

         if (pmenu->getState != NULL)
            state = pmenu->getState();

         buffer[MSG_GROUP_OFFSET] = group;
         buffer[MSG_MENU_OFFSET]  = menu;
         buffer[MSG_STATE_OFFSET] = state;
         ogpSendReply(source, msg, MSG_STATE_LENGTH, buffer, OGP_OK);
      }
      else
      {
         ogpSendReply(source, msg, MN_REQ_LEN, data, OGP_PARAM_NOTFOUND);
      }
   }
}

/**
 *  send an OGP_MENU_CHANGED trap indicating that a menu has changed
 */
void sendMenuChangeTrap(uint8 group, uint8 menu, uint8 changeCode)
{
   char buffer[MSG_STATE_LENGTH];

   // just format the message and send it
   buffer[0] = OGP_MENU_CHANGED;
   buffer[MSG_GROUP_OFFSET] = group;
   buffer[MSG_MENU_OFFSET]  = menu;
   buffer[MSG_STATE_OFFSET] = changeCode;

   ogpSendMessage(OGP_ADDR_TRAP, OGP_TRAP, MSG_STATE_LENGTH, buffer);
}
