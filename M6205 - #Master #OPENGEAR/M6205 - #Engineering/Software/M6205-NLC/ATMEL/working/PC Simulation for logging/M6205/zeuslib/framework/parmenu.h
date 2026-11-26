// Filename: parmenu.h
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
//      Definition of menu structures.


#ifndef __PARMENU_H 
#define __PARMENU_H
 
#include "common/types.h"

// maximum number of items in a single menu
#define MAX_MENU_ITEMS  64

// function to return visibility for a function
typedef uint8 (*MenuStateFunc)(void);

// this defines a menu with a title and a set of parameter object IDs
typedef struct sParamMenu
{
   const char*     name;       // menu name
   MenuStateFunc   getState;   // function to provide visibility state
   const ObjectID *items;      // items in the menu
   const uint8     numItems;   // how many items
   const uint16    uniqueId;   // group unique ID //Ali-Add
};
typedef const struct sParamMenu ParamMenu;

// this defines a set of menus to be grouped in a tabbed page.
typedef struct sMenuGroup
{
   const char*     name;
   ParamMenu      *menu;
   const uint8     numMenus;
};
typedef const struct sMenuGroup MenuGroup;

/*Ali-Rem Start
// macro to create a ParamMenu that is always enabled
#define CREATE_MENU(name, oids)        \
   {                                   \
      name,                            \
      NULL,                            \
      oids,                            \
      sizeof(oids) / sizeof(ObjectID)  \
   }
//Ali-Rem End */

//Ali-Add Start
// macro to create a ParamMenu that is always enabled
#define CREATE_MENU(name, oids, uid)   \
   {                                   \
      name,                            \
      NULL,                            \
      oids,                            \
      sizeof(oids) / sizeof(ObjectID), \
	  uid		   	 				   \
   }
//Ali-Add End

/*Ali-Rem Start
// macro to create a ParamMenu with a visibility function
#define CREATE_HIDABLE_MENU(name, oids, func)  \
   {                                   \
      name,                            \
      func,                            \
      oids,                            \
      sizeof(oids) / sizeof(ObjectID)  \
   }
//Ali-Rem End */

//Ali-Add Start
// macro to create a ParamMenu with a visibility function
#define CREATE_HIDABLE_MENU(name, oids, func, uid)  \
   {                                   \
      name,                            \
      func,                            \
      oids,                            \
      sizeof(oids) / sizeof(ObjectID), \
	  uid		   	 				   \
   }
//Ali-Add End

// macro to create a MenuGroup
#define CREATE_MENU_GROUP(name, menu)  \
   {                                   \
      name,                            \
      menu,                            \
      sizeof(menu) / sizeof(ParamMenu) \
   }

#endif
