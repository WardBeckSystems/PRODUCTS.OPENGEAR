// Filename: command.c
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
//      Implements command interface menu.


#include <stdio.h>
#include <string.h>

#include "common/types.h"
#include "common/command.h"
#include "common/strutil.h"

// maximum number of command-line tokens
#define MAXTOK 16

// structure for holding menu info
static const MenuItem *menu = NULL;

// number of items in the menu
static char menuSize = 0;

// function to process code upload (hex files)
static UploadHandler uploadHandler = NULL;

/**
 * initialize the command line menu
 */
void initCliMenu(const MenuItem *menuItems, char numItems)
{
   if (menuItems != NULL)
   {
      menu = menuItems;
      menuSize = numItems;
   }
   else
   {
      menuSize = 0;
   }
}

/**
 * set the function to handle hex upload
 */
void setUploadHandler(UploadHandler handler)
{
   uploadHandler = handler;
}

/**
 *  display the menu
 */
void showCliMenu(void)
{
   char menuName[16];  // data space copy of menu name
   char ix;            // loop counter

   cprintf("Options:\n");

   for (ix = 0; ix < menuSize; ix++)
   {
      cstrcpy(menuName, menu[ix].name);
      cprintf("  %6s - ", menuName);
      cprintf(menu[ix].description);
      cprintf("\n");
   }
}

/**
 *  display an error message
 */
static void showError(char* line)
{
   cprintf("Unrecognized input: %s\n", line);
   cprintf("type <help> for help\n");
}

/**
 *  display a prompt symbol to show we are ready for input
 */
void showPrompt(void)
{
  putchar('>');
}

/**
 *  process a line of input
 */
void processLine(char* line)
{
   int argc;
   char* argv[MAXTOK];

   argc = strparse(line, argv, MAXTOK);
   
   // process line if it is not blank
   if (argc > 0)
   {
      char ix;
      char* cmd = argv[0];
   
      // pass hex file on to upload handler
      if (*cmd == ':' && uploadHandler != NULL)
      {
         uploadHandler(cmd);
         return;
      }

      for (ix = 0; ix < menuSize; ix++)
      {
         if (cstrcmp(menu[ix].name, cmd) == 0)
         break;
      }
      if (ix < menuSize)
         menu[ix].handler(argc, argv);
      else if (cstrcmp("help", cmd) == 0)
         showCliMenu();
      else if (*cmd != ':')
         showError(cmd);
   }

   showPrompt();
}
