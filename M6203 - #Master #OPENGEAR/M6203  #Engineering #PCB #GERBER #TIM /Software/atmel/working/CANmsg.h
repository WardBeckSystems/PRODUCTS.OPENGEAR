/****************************************************************************
* FILENAME:
* common/canmsg.h
*
* PROJECT:
* ZeusAVR common
*
* FILE DESCRIPTION:
* Defines CAN message types for Gear MD communications.
*
* REVISION HISTORY:
* Glenn Greig (01 May 2005)
* Created.
***************************************************************************/
#ifndef __CANMSG_H
#define __CANMSG_H

// this is used to map a request to a response
#define CANMSG_RESPONSE  		   0x80

// byte position of the return code
#define CANMSG_RC_LOC 		   	   0x00

// messages broadcast by the Zeus modules
#define CANMSG_PRINT  	 	 	   0x00	 // debug / print message
#define CANMSG_DEBUG 			   0x00
#define CANMSG_REPORT_PARAM 	   0x10	 // report the value of a param
#define CANMSG_TRAP 			   0x11	 // report a status event
#define CANMSG_EVENT_LOG 		   0x12	 // report a log message
#define CANMSG_BOOTING 			   0x13	 // boot loader is running

// messages related to software upgrade
#define CANMSG_START_UPGRADE 	   0x40	 // start the upgrade process
#define CANMSG_UPGRADE_PAGE 	   0x41	 // send a single page of code
#define CANMSG_VERIFY_UPGRADE 	   0x42	 // verify the upgrade was successful
#define CANMSG_REBOOT 			   0x43	 // reboot the processor

// command-line interface
#define CANMSG_COMMAND 	 		   0x44	 // ascii command

// messages to exchange parameter info
#define CANMSG_GET_NUMPARAMS 	   0x45	 // ask how many params in table
#define CANMSG_GET_PARAM_OIDS 	   0x46	 // request the object IDs
#define CANMSG_GET_DESCRIPTOR 	   0x47	 // request the descriptor for a param
#define CANMSG_GET_PARAM_NAME 	   0x48	 // request the parameter name
#define CANMSG_GET_PARAM 		   0x49	 // request the value of a param
#define CANMSG_SET_PARAM 		   0x4A	 // set the value of a param
#define CANMSG_SET_RELATIVE 	   0x4B	 // not supported
// spare 0x4C to 0x4F

// messages related to the menu structure
#define CANMSG_GET_MENUSET_NAME    0x50	 // get the name of a menu group
#define CANMSG_GET_MENU_COUNT 	   0x51	 // get the number of menus in a group
#define CANMSG_GET_MENU_NAME 	   0x52	 // get the name of a menu

//3-26 • Communication Protocols openGear Development Guide (Iss. 02)
#define CANMSG_GET_MENU_OIDS 	   0x53	 // get the object IDs for a menu

// generic error codes
#define CANRESP_OK 	  			   0x00	 // no error
#define CANRESP_UNSUPPORTED 	   0x01  // unsupported CAN message
#define CAN_INVALID_LENGTH 		   0x02  // message is wrong length
#define CANRESP_NONE 			   0xFF  // no response received

// error codes for parameter messages (should not be here)
#define CANRESP_PARAM_NOTFOUND 	   0x11  // parameter not found
#define CANRESP_PARAM_BADVAL 	   0x12  // parameter value out of range
#define CANRESP_PARAM_READONLY 	   0x13  // parameter is read only
#define CANRESP_PARAM_LOCKED 	   0x14  // parameter change is locked

// error codes for upgrade (should not be here)
#define CAN_INVALID_PRODUCT 	   0x11  // wrong product name for upgrade
#define CAN_INVALID_UPGRADE 	   0x12  // unsupported upgrade type
#define CAN_INVALID_STATE 		   0x13  // wrong message for current state
#define CAN_UPGRADE_WAIT 		   0x14  // try again after N milliseconds
#define CAN_INVALID_PAGE 		   0x15  // data out of range (past length)
#define CAN_INVALID_CRC 		   0x16  // CRC mismatch

// length of fixed-length messages (should not be here)
#define CAN_START_UPGRADE_LEN 	   40

#endif
