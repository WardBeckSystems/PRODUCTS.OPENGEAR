#ifndef __CAN_H
#define __CAN_H

//// OPEN GEAR CAN BROADCAST/COMMAND/RESPONSE ////
// CAN MESSAGE TYPES

#define DEBUG_TEXT_STRING		0x00
#define CANMSG_COMMAND_MESSAGE	0x44
#define CANMSG_COMMAND_RESPONSE	0xC4

// CAN BROADCAST MESSAGES

#define CANMSG_PRINT	 		0x00
#define CANMSG_REPORT_PARAM		0x10	// report the value of a parameter
#define CANMSG_TRAP				0x11	// report a status event
#define CANMSG_EVENT_LOG		0x12	// report a log message
#define CANMSG_BOOTING			0x13	// the boot loader is running
#define CANTRAP_RESTART			0x01	// product has just booted up
  
// CAN COMMAND/RESPONSE MESSAGES

#define CANMSG_START_UPGRADE	0x40	//start the software upgrade process
#define CANMSG_UPGRADE_PAGE		0x41	//send a single 256-byte page of code
#define CANMSG_VERIFY_UPGRADE	0x42	//verify that the upgrade was successful
#define CANMSG_REBOOT			0x43	//reboot the processor
#define CANMSG_COMMAND			0x44	//ascii command

#define CANMSG_GET_NUMPARAMS	0x45	//ask how many params in table
#define CANMSG_GET_PARAM_OIDS	0x46	//request the object IDs
#define CANMSG_GET_DESCRIPTOR	0x47	//request the descriptor for a param
#define CANMSG_GET_PARAM_NAME	0x48	//request the parameter name
#define CANMSG_GET_PARAM		0x49	//request the value of a param
#define CANMSG_SET_PARAM		0x4A	//set the value of a param (absolute)
#define CANMSG_SET_RELATIVE		0x4B	//set the value of a param (relative)

#define UNDEFINED1				0x4C	//
#define UNDEFINED2				0x4D	//
#define UNDEFINED3				0x4E	//
#define UNDEFINED4				0x4F	//

#define CANMSG_GET_MENUSET_NAME	0x50	//get the name of a menu group
#define CANMSG_GET_MENU_COUNT	0x51	//get the number of menus in a group
#define CANMSG_GET_MENU_NAME	0x52	//get the name of a menu
#define CANMSG_GET_MENU_OIDS	0x53	//get the object IDs for a menu

#define UNDEFINED5				0x54	//
#define UNDEFINED6				0x55	//
#define UNDEFINED7				0x56	//
#define UNDEFINED8				0x57	//
#define UNDEFINED9				0x58	//
#define UNDEFINED10				0x59	//
#define UNDEFINED11				0x5A	//
#define UNDEFINED12				0x5B	//
#define UNDEFINED13				0x5C	//
#define UNDEFINED14				0x5D	//
#define UNDEFINED16				0x5E	//
#define UNDEFINED17				0x5F	//

// CAN COMMAND RESPONSES

#define COMMAND_OK				0x00
#define COMMAND_UNSUPPORTED		0x01

//// OPEN GEAR CAN FRAME ID PROTOCOL ////
// CAN MESSAGE PRIORITY

#define SYSTEM_MESSAGE 			0x00
#define HIGH_PRIORITY			0x01
#define NORMAL_PRIORITY			0x02
#define BACKGROUND_PRIORITY		0x03

// CAN FLAGS

#define FIRST_FRAME_IN_MESSAGE 	CAN_FRAME_low |= BIT4
#define LAST_FRAME_IN_MESSAGE	CAN_FRAME_low &= ~BIT3

// from CAN.c

extern unsigned char MOB_buffer_free;
extern unsigned char mod_address;
extern unsigned char reboot_device;
extern unsigned char receptions, destination_address, message_type, message_type_response, length;
extern unsigned char flags, frame_count, mob_temp;
extern unsigned char allow_tx, completed_CAN_tx, command_response, start_parameter_dump;
extern unsigned long time_elasped, timer_constant;
extern CanBuffer MOb_buffer[NO_MOb_buffers];
extern unsigned char dashboard_initializing;
extern unsigned char upgrade_device;

extern unsigned char MultiFrameMessageTransmission(MultiFrameMessage MessageTemp,
		 	  									const char *message_buffer, unsigned char frames_transmitted);
extern unsigned char MultiFrameMessageTransmission1(MultiFrameMessage MessageTemp,
		 	  									char *message_buffer, unsigned char frames_transmitted);

extern MultiFrameMessage MultiFrameMessageReception(MultiFrameMessage MessageTemp, 
		 char *message_buffer, unsigned char flags, unsigned MOB_index);

extern void CANTX(unsigned char MOB_identifier);
//extern void CANTX(void);

// CAN SUBROUTINES

extern void DATA_SETUP(void);

//from CAN.c

extern void CANinit(void);
extern void CAN_setup(void);
//extern void CANRX(void);
extern unsigned char parameter_change, parameter_refresh;
extern unsigned char parameter_tx_complete;
extern void CANTX_BUFFER_CHECK(void);
extern void CAN_FUNCTIONS(void);

unsigned char getCANFileUploadType(void);
unsigned char getFileUploadBufferFileType(void);
unsigned char getFileUploadBufferPageNumberMSB(void);
unsigned char getFileUploadBufferPageNumberLSB(void);
void setFileUploadBufferPageNumber(void);
void clearCANFileUploadHeader(void);
unsigned char checkCANUploadFileCRCOK(void);
void asProgTest( char alteraConfigData[], int pageCount, int bytesPerPage );
unsigned char compareBuffers( char alteraConfigData[], char alteraConfigData1[], int bytesPerPage );
unsigned char getCANUploadVerifyFailure(void);
unsigned char getCANFileUploadCompatibility(void);
unsigned long getOSTick(void);
unsigned long getProcessingTime(unsigned long time);

#define FPGA_LETTER 0xff0
#define FPGA_BUILD 0xff1
#define FPGA_MAJOR 0xff2
#define FPGA_MINOR 0xff3

void setFPGASoftwareRevision( char letter, char build, char major, char minor);
unsigned char getFPGASoftwareRevisionLetter(void);
unsigned char getFPGASoftwareRevisionBuild(void);
unsigned char getFPGASoftwareRevisionMajor(void);
unsigned char getFPGASoftwareRevisionMinor(void);

#endif
