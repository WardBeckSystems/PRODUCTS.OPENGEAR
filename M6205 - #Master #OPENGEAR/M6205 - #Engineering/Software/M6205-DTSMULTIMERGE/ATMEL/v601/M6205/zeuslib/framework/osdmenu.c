// Filename: osdmenu.c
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
//      Basic interface for Onscreen Display menu.
//      To be merged with Scot's code from SFS-8221. 

 
#include <stdio.h>
#include <string.h>

#include "framework/osdmenu.h"
#include "framework/parman.h"

// pointer to structure containing the menus
static ParamMenu *osdMenus = NULL;

// pointer to structure containing the menus
static uint8 numMenus = 0;

/**
 *  install the specified menus to the onscreen display
 */
void initOsdMenu(ParamMenu *menus, uint8 count)
{
   osdMenus = menus;
   numMenus = count;
}

/**
 *  report a parameter change to the onscreen display
 */
void reportToOsd(Param* param, uint8 source)
{
   // what to do???
}

/**
 *  display the specified menu to the debug port
 */
void displayOsdMenu(uint8 menu)
{
   if (menu < numMenus)
   {
      ParamMenu *pmenu = &osdMenus[menu];
      uint8 numItems = pmenu->numItems;
      uint8 ix;
      
      cprintf("OSD menu %d:  %S\n", menu, pmenu->name);
      for (ix = 0; ix < numItems; ix++)
      {
         ObjectID oid = pmenu->items[ix];
         Param* param = getParamByOid(oid);
         if (param != NULL)
         {
            displayParam(param);
         }
         else
         {
            cprintf("%2d.%-2d is undefined\n", oid >> 8, oid & 0xff);
         }
      }
   }
   else
   {
      cprintf("invalid menu selection %d\n", menu);
   }
}

/** display all menus to the debug port */
void displayOsdMenus(void)
{
   uint8 ix;
   
   for (ix = 0; ix < numMenus; ix++)
      displayOsdMenu(ix); 
}


