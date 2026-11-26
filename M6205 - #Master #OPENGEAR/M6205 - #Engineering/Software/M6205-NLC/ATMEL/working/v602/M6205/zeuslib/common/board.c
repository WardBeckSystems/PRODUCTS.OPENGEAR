// Filename: board.c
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

/**
 * File:    board.c
 *       Board-specific functions
 */

#include "common/board.h"

#include <stdio.h>
#include <string.h>

#include "common/types.h"
#include "framework/parmenu.h"

/* Integer:  g_rearMoudleId
 *    The read module ID
 */
//Ali-Rem static NamedOid* m_rearMoudleId = NULL;
//Ali-Rem static int       m_rmLength_i = 0;

/* Section: Local Function */
/**
 *    Set the supported rear module array
 */
/*Ali-Rem Start void initRearModule(NamedOid* goodRm, int length)
{
   m_rearMoudleId = goodRm;
   m_rmLength_i = length;
} //Ali-Rem End */

/**
 *      Return the name of the rear module
 */
/*Ali-Rem Start char* getRearModuleName(char* buffer)
{
   int rmId_i = getRearModuleId();
   int i;
   uint8 r2_ui = (rmId_i >> 8) & 0x0F;
   uint8 r1_ui =  rmId_i       & 0x0F;
   
   csprintf(buffer, "%d.%d ", r2_ui, r1_ui);
   if (NULL != m_rearMoudleId)
   {
      for (i = 0; i < m_rmLength_i; i++)
      {
         if (m_rearMoudleId[i].oid == rmId_i)
         {         
            cstrcpy(&buffer[strlen(buffer)], m_rearMoudleId[i].name);
            break;
         }
      }
      
      if (i == m_rmLength_i)
      {
         cstrcpy(&buffer[strlen(buffer)], "Unsupported");
      }
   }
   
   return buffer;
} // getRearModuleName() //Ali-Rem End */

