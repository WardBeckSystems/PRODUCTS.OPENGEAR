// Filename: canmsg.h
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
//      Defines CAN message types for Gear MD communications.


#ifndef __CANMSG_H
#define __CANMSG_H

#include "common/ogp.h"
/**
// this is used to map a request to a response
#define CANMSG_RESPONSE           0x80

// byte position of the return code
#define  CANMSG_RC_LOC            0x00

// messages broadcast by the Zeus modules
#define  CANMSG_PRINT             0x00  // debug / print message
#define  CANMSG_DEBUG             0x00
#define  CANMSG_REPORT_PARAM      0x10  // report the value of a param
#define  CANMSG_TRAP              0x11  // report a status event
#define  CANMSG_EVENT_LOG         0x12  // report a log message
#define  CANMSG_BOOTING           0x13  // boot loader is running
#define  CANMSG_BUSTEST           0x14  // message for stress-test

// messages related to software upgrade
#define  CANMSG_START_UPGRADE     0x40  // start the upgrade process
#define  CANMSG_UPGRADE_PAGE      0x41  // send a single page of code
#define  CANMSG_VERIFY_UPGRADE    0x42  // verify the upgrade was successful
#define  CANMSG_REBOOT            0x43  // reboot the processor

// command-line interface
#define  CANMSG_COMMAND           0x44  // ascii command

// messages to exchange parameter info
#define  CANMSG_GET_NUMPARAMS     0x45  // ask how many params in table
#define  CANMSG_GET_PARAM_OIDS    0x46  // request the object IDs
#define  CANMSG_GET_DESCRIPTOR    0x47  // request the descriptor for a param
#define  CANMSG_GET_PARAM_NAME    0x48  // request the parameter name
#define  CANMSG_GET_PARAM         0x49  // request the value of a param
#define  CANMSG_SET_PARAM         0x4A  // set the value of a param (absolute)
#define  CANMSG_SET_RELATIVE      0x4B  // set the value of a param (relative)
#define  CANMSG_GET_ARRAY_ELEMENT 0x4C  // get the value of an array element
#define  CANMSG_SET_ARRAY_ELEMENT 0x4D  // set the value of an array element
// spare 0x4E and 0x4F

// messages related to the menu structure
#define  CANMSG_GET_MENUSET_NAME  0x50  // get the name of a menu group
#define  CANMSG_GET_MENU_COUNT    0x51  // get the number of menus in a group
#define  CANMSG_GET_MENU_NAME     0x52  // get the name of a menu
#define  CANMSG_GET_MENU_OIDS     0x53  // get the object IDs for a menu

// messages to request product information
#define  CANMSG_GET_PRODUCT_INFO  0x54  // get a structure holding product info
#define  CANMSG_GET_PRODUCT_KEY   0x55  // get the current product key

// messages to request SNMP mappings
#define CANMSG_GET_SNMP_BASE      0x56  // get the SNMP base OID
#define CANMSG_GET_SNMP_OID       0x57  // get the SNMP OID for a param
#define CANMSG_GET_SNMP_TRAP      0x58  // get the SNMP TRAP for a param

// messages to request external objects
#define CANMSG_GET_EXTERNAL_OBJ   0x59  // get the object with specified OID

// message to request menu state
#define CANMSG_GET_MENU_STATE     0x5A  // get the visibility of a menu

// spare 0x5B to 0x6F

// generic error codes
#define  CANRESP_OK               0x00  // no error
#define  CANRESP_UNSUPPORTED      0x01  // unsupported CAN message
#define  CAN_INVALID_LENGTH       0x02  // message is wrong length
#define  CANRESP_NONE             0xFF  // no response received

// error codes for parameter messages (should not be here)
#define  CANRESP_PARAM_NOTFOUND   0x11  // parameter not found
#define  CANRESP_PARAM_BADVAL     0x12  // parameter value out of range
#define  CANRESP_PARAM_READONLY   0x13  // parameter is read only
#define  CANRESP_PARAM_LOCKED     0x14  // parameter is read only
#define  CANRESP_PARAM_BADINDEX   0x15  // array index out of bounds

// error codes for upgrade (should not be here)
#define  CAN_INVALID_PRODUCT      0x11  // wrong product name for upgrade
#define  CAN_INVALID_UPGRADE      0x12  // unsupported upgrade type
#define  CAN_INVALID_STATE        0x13  // wrong message for current state
#define  CAN_UPGRADE_WAIT         0x14  // try again after N milliseconds
#define  CAN_INVALID_PAGE         0x15  // data out of range (past length)
#define  CAN_INVALID_CRC          0x16  // CRC mismatch
#define  CAN_INVALID_FILESIZE     0x17  // upload file size is wrong size
#define  CAN_INVALID_KEY          0x18  // product key mismatch

// well-defined trap messages (to be used with CANMSG_TRAP
#define  OGP_RESTART           0x01  // product has just booted up
#define  OGP_PARAM_CHANGED     0x02  // a parameter descriptor has changed
#define  OGP_MENU_CHANGED      0x03  // a parameter descriptor has changed
#define  OGP_EXTOBJ_CHANGED    0x04  // an external object has changed

// deprecated names - retained for backward compatibility
#define  CANTRAP_RESTART      OGP_RESTART

// length of fixed-length messages (should not be here)
#define  CAN_START_UPGRADE_LEN    40
*/
/** Reply to an OGP command, with the given data, length and return code. */
void canReply(unsigned char dest, unsigned char msg,
              unsigned int len, unsigned char* data,
              unsigned char rc);

/** Send an OGP_TRAP message with the specified value. */
void sendCanTrapCode(unsigned char code);

/** Send an OGP_TRAP message with value OGP_RESTART. */
void sendRestartTrap(void);

#endif
