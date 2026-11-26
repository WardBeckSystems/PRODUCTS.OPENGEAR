// Filename: paramtest.c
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
// $Revision: 1.1 $ $Date: 2009/05/08 16:00:42 $                            
//                                                                          
// Description:
//      Test code for parameter database.
//      These are command line functions for test only.

 
// system includes
#include <stdlib.h>
#include <stdio.h>
#include <string.h>

#include "common/binio.h"
#include "params/paramdef.h"
#include "framework/parman.h"
#include "framework/osdmenu.h"

/*****************************************************************************
 * NAME:
 *    parseOid
 *
 * SYNOPSYS:
 *    uint16 parseOid(char* arg)
 *
 * DESCRIPTION:
 *    Reads an object ID from string in the form N.M.
 *
 * PARAMETERS:
 *    arg - string containing the object ID
 *
 * OUTPUTS:
 *    Returns the object ID
 *
 * REVISION HISTORY:
 *    Glenn Greig (11 July 2005)
 *       Created.
 ****************************************************************************/
static uint16 parseOid(char* arg)
{
   char *arg2 = strchr(arg, '.');
   uint8 major = atoi(arg);
   uint8 minor = 0;
   if (arg2)
      minor = atoi(++arg2);
   return (major << 8) | minor;
}

/**
 *  display one or more parameters to the console
 */
void showParam(int argc, char* argv[])
{
   if (argc < 2)
   {
      cprintf("usage:  %s [oid | all]\n", argv[0]);
   }
   else if (cstrcmp("all", argv[1]) == 0)
   {
      displayParams();
   }
   else
   {
      char* oidstr = argv[1]; 
      uint16 oid = parseOid(oidstr);
      Param* param = getParamByOid(oid);
      if (param == NULL)
         cprintf("object not found: %s\n", oidstr);
      else
         displayParam(param);
   }
}

/**
 *  increment a parameter by the delta specified in argument 2
 */
void incParam(int argc, char* argv[])
{
   if (argc < 3)
   {
      cprintf("usage:  %s oid delta\n", argv[0]);
   }
   else
   {
      char* oidstr = argv[1]; 
      uint16 oid = parseOid(oidstr);
      int delta = atoi(argv[2]);
      Param* param = getParamByOid(oid);

      if (param == NULL)
         cprintf("object not found: %s\n", oidstr);
      else
      {
         setParamRelative(param, delta);
         displayParam(param);
      }
   }
}

/**
 *  display the binary content of a parameter
 */
void getParam(int argc, char* argv[])
{
   if (argc < 2)
   {
      cprintf("usage:  %s oid\n", argv[0]);
   }
   else
   {
      char* oidstr = argv[1]; 
      uint16 oid = parseOid(oidstr);
      Param* param = getParamByOid(oid);
      if (param == NULL)
         cprintf("object not found: %s\n", oidstr);
      else
      {
         char buffer[64];
         int len = writeParamValue(param, buffer);
         int ix;
         
         cprintf("parameter %s contains", oidstr);
         for (ix = 0; ix < len; ix++)
         {
            if (ix % 4 == 16)
               cprintf("\n");
            if (ix % 4 == 0)
               cprintf(" ");
            cprintf("%02x ", buffer[ix] & 0xff);
         }
         cprintf("\n");
      }
   }
}

/**
 *  set the value of a parameter
 */
void setParam(int argc, char* argv[])
{
   if (argc < 2)
   {
      cprintf("usage:  %s oid\n", argv[0]);
   }
   else
   {
      char* oidstr = argv[1]; 
      uint16 oid = parseOid(oidstr);
      Param* param = getParamByOid(oid);
      if (param == NULL)
         cprintf("object not found: %s\n", oidstr);
      else
      {
         int type = getParamType(param);
         
         if (type == INT_PARAM_TYPE)
         {
            char buffer[2];
            int val = atoi(argv[2]);
            writeUint(val, buffer);
            setParamValueAbs(oid, buffer, 2, PARAMSRC_LOCAL);
         }
         else if (type == FLOAT_PARAM_TYPE)
         {
            char buffer[4];
            int val = atof(argv[2]);
            writeFloat(val, buffer);
            setParamValueAbs(oid, buffer, 4, PARAMSRC_LOCAL);
         }
         else if (type == STRING_PARAM_TYPE)
         {
            setParamValueAbs(oid, argv[2], strlen(argv[2]) + 1, PARAMSRC_LOCAL);
         }
         else
         {
            cprintf("unknown parameter type %d\n", type);
         }
         displayParam(param);
      }
   }
}

/**
 *  display the OSD menu
 */
void showOsdMenu(int argc, char* argv[])
{
   if (argc > 1)
   {
      uint8 menu = atoi(argv[1]);
      displayOsdMenu(menu);
   }
   else
   {
      displayOsdMenus();
   }
}
