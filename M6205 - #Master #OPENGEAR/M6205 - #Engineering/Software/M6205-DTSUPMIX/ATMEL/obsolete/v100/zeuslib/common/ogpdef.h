// Filename: ogpdef.h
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
//      Message type definitions for the openGear communications protocol (OGP).


#ifndef __OGPDEF_H
#define __OGPDEF_H

// maximum length of OGP messages
#define OGP_MTU         260

// mask limiting OGP addresses to 6 bits
#define OGP_ADDRESS_MASK    0x3f

// OGP broadcast address
#define OGP_ADDR_BCAST    0x3F
// OGP multicast address for software upgrade
#define OGP_ADDR_UPGRADE  0x3E
// Invalid OGP address for modules
#define OGP_ADDR_NONE     0x00
// OGP address for the FINC
#define OGP_ADDR_FINC     0x00
// OGP address for debug messages
#define OGP_ADDR_PRINT    0x01
// OGP address for inbound messages (e.g. traps)
#define OGP_ADDR_TRAP     0x02

// this is used to map a request to a response
#define OGP_RESPONSE           0x80

// messages broadcast to openGear devices
#define  OGP_TIME              0x01  // UTC time broadcast

// byte position of the return code
#define  OGP_RC_LOC            0x00

// messages broadcast by the Zeus modules
#define  OGP_PRINT             0x00  // debug / print message
#define  OGP_DEBUG             0x00  // same as print
#define  OGP_REPORT_PARAM      0x10  // report the value of a param
#define  OGP_TRAP              0x11  // report a status event
#define  OGP_EVENT_LOG         0x12  // report a log message - not implemented
#define  OGP_BOOTLOAD          0x13  // boot loader is running
#define  OGP_BUSTEST           0x14  // message for stress-test

// messages related to software upgrade
#define  OGP_START_UPGRADE     0x40  // start the upgrade process
#define  OGP_UPGRADE_PAGE      0x41  // send a single page of code
#define  OGP_VERIFY_UPGRADE    0x42  // verify the upgrade was successful
#define  OGP_REBOOT            0x43  // reboot the processor

// command-line interface
#define  OGP_COMMAND           0x44  // ascii command

// messages to exchange parameter info
#define  OGP_GET_NUMPARAMS     0x45  // ask how many params in table
#define  OGP_GET_PARAM_OIDS    0x46  // request the object IDs
#define  OGP_GET_DESCRIPTOR    0x47  // request the descriptor for a param
#define  OGP_GET_PARAM_NAME    0x48  // request the parameter name
#define  OGP_GET_PARAM         0x49  // request the value of a param
#define  OGP_SET_PARAM         0x4A  // set the value of a param (absolute)
#define  OGP_SET_RELATIVE      0x4B  // set the value of a param (relative)
#define  OGP_GET_ARRAY_ELEMENT 0x4C  // get the value of an array element
#define  OGP_SET_ARRAY_ELEMENT 0x4D  // set the value of an array element
// spare 0x4E and 0x4F

// messages related to the menu structure
#define  OGP_GET_MENUSET_NAME  0x50  // get the name of a menu group
#define  OGP_GET_MENU_COUNT    0x51  // get the number of menus in a group
#define  OGP_GET_MENU_NAME     0x52  // get the name of a menu
#define  OGP_GET_MENU_OIDS     0x53  // get the object IDs for a menu

// messages to request product information
#define  OGP_GET_PRODUCT_INFO  0x54  // get a structure holding product info
#define  OGP_GET_PRODUCT_KEY   0x55  // get the current product key

// messages to request SNMP mappings
#define OGP_GET_SNMP_BASE      0x56  // get the SNMP base OID
#define OGP_GET_SNMP_OID       0x57  // get the SNMP OID for a param
#define OGP_GET_SNMP_TRAP      0x58  // get the SNMP TRAP for a param

// messages to request external objects
#define OGP_GET_EXTERNAL_OBJ   0x59  // get the object with specified OID

// message to request menu state
#define OGP_GET_MENU_STATE     0x5A  // get the visibility of a menu

// spare 0x5B to 0x6F

// generic error codes
#define  OGP_OK               0x00  // no error
#define  OGP_UNSUPPORTED      0x01  // unsupported OGP message
#define  OGP_INVALID_LENGTH   0x02  // message is wrong length
#define  OGP_REQUEST_DENIED   0x03  // request denied (card may provide reason)
#define  OGP_NO_RESP          0xFF  // no response received

// error codes for parameter messages (should not be here)
#define  OGP_PARAM_NOTFOUND   0x11  // parameter not found
#define  OGP_PARAM_BADVAL     0x12  // parameter value out of range
#define  OGP_PARAM_READONLY   0x13  // parameter is read only
#define  OGP_PARAM_LOCKED     0x14  // parameter is read only
#define  OGP_PARAM_BADINDEX   0x15  // array index out of bounds

// error codes for upgrade (should not be here)
#define  OGP_INVALID_PRODUCT      0x11  // wrong product name for upgrade
#define  OGP_INVALID_UPGRADE      0x12  // unsupported upgrade type
#define  OGP_INVALID_STATE        0x13  // wrong message for current state
#define  OGP_UPGRADE_WAIT         0x14  // try again after N milliseconds
#define  OGP_INVALID_PAGE         0x15  // data out of range (past length)
#define  OGP_INVALID_CRC          0x16  // CRC mismatch
#define  OGP_INVALID_FILESIZE     0x17  // upload file size is wrong size
#define  OGP_INVALID_KEY          0x18  // product key mismatch

// well-defined trap messages (to be used with OGP_TRAP
#define  OGP_RESTART           0x01  // product has just booted up
#define  OGP_PARAM_CHANGED     0x02  // a parameter descriptor has changed
#define  OGP_MENU_CHANGED      0x03  // a parameter descriptor has changed
#define  OGP_EXTOBJ_CHANGED    0x04  // an external object has changed

// macros defining the allowable content for OGP_PARAM_CHANGED trap
#define OGP_PARAM_ACCESS_READONLY   0  // access changed to read only
#define OGP_PARAM_ACCESS_READWRITE  1  // access changed to read/write
#define OGP_PARAM_DESC_CHANGED      2  // descriptor changed

// macros defining the allowable content for OGP_MENU_CHANGED trap
#define OGP_MENU_HIDDEN        0   // menu is hidden
#define OGP_MENU_READONLY      1   // menu is visible, but disabled
#define OGP_MENU_NORMAL        2   // menu is visible and enabled
#define OGP_MENU_DESC_CHANGED  3   // descriptor changed

// length of fixed-length messages (should not be here)
#define  OGP_START_UPGRADE_LEN    40

#endif
