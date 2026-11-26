// Filename: menucomm.h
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


#ifndef __MENUCOMM_H
#define __MENUCOMM_H

#include "framework/parmenu.h"

/**
 *  install the specified menus
 *  so they are exposed for remote access
 */
void initMenuComm(MenuGroup *groups, uint8 groupCount);

/**
 *  handle the OGP_GET_MENUSET_NAME message
 *  sends a response containing the name of the requested menu group
 */
void rxGetMenuSetName(uint8 source, uint8 dest, uint8 msg, uint16 len,
                      unsigned char *data);

/**
 *  handle the OGP_GET_MENU_COUNT message
 *  sends a response containing the number of menus in the requested group
 */
void rxGetMenuCount(uint8 source, uint8 dest, uint8 msg,
                    uint16 len, unsigned char *data);

/**
 *  handle the OGP_GET_MENU_NAME message
 *  sends a response containing the name of the specified menu
 */
void rxGetMenuName(uint8 source, uint8 dest, uint8 msg,
                   uint16 len, unsigned char *data);

/**
 *  handle the OGP_GET_MENU_OIDS message
 *  sends a response containing the OIDS for the specified menu
 */
void rxGetMenuOids(uint8 source, uint8 dest, uint8 msg,
                   uint16 len, unsigned char *data);

/**
 *  handle the OGP_GET_MENU_STATE message
 *  sends a response containing the visibility for the specified menu
 */
void rxGetMenuState(uint8 source, uint8 dest, uint8 msg,
                    uint16 len, unsigned char *data);

/**
 *  send an OGP_MENU_CHANGED trap indicating that a menu has changed
 */
void sendMenuChangeTrap(uint8 group, uint8 menu, uint8 code);

#endif
