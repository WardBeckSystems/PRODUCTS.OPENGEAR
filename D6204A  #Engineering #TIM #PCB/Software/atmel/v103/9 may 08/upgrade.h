#ifndef __UPGRADE_H
#define __UPGRADE_H

#include "CANmsg.h"
#include "paramdef.h"
#include "Dashboard.h"

#define moduleAddress(address_data) (address_data + 0x10)
#define FRAME_CONTROLLER	0x10
#define GEAR_CONTROLLER		0x00

#define CANADDR_BCAST	0x3F	//broadcast from Gear Controller to all modules
#define CANADDR_UPGRADE	0x3E	//reserved for future use
#define CANADDR_PRINT	0x01	//debug messages broadcast from modules
#define CANADDR_TRAP	0x02	//status messages broadcast from modules

#define YES					1
#define NO					0

#define NO_LOCK				0
#define LOCK				1

#define BIT15				0x8000
#define BIT14				0x4000
#define BIT13				0x2000
#define BIT12				0x1000
#define BIT11				0x0800
#define BIT10				0x0400
#define BIT9				0x0200
#define BIT8				0x0100

#define BIT7				0x80
#define BIT6				0x40
#define BIT5				0x20
#define BIT4				0x10
#define BIT3				0x08
#define BIT2				0x04
#define BIT1				0x02
#define BIT0				0x01

#define NO0					0x30
#define NO1					0x31
#define NO2					0x32
#define NO3					0x33
#define NO4					0x34
#define NO5					0x35
#define NO6					0x36
#define NO7					0x37
#define NO8					0x38
#define NO9					0x39

#define chA	  	  		 			0x41
#define chB	  	  		 			0x42
#define chC	  	  		 			0x43
#define chD	  	  		 			0x44
#define chE  	  		 			0x45
#define chF	  	  		 			0x46
#define chG	  	  		 			0x47
#define chH	  	  		 			0x48
#define chI	  	  		 			0x49
#define chJ	  	  		 			0x4A
#define chK	  	  		 			0x4B
#define chL	  	  		 			0x4C
#define chM	  	  		 			0x4D
#define chN	  	  		 			0x4E
#define chO	  	  		 			0x4F
#define chP  	  		 			0x50
#define chQ	  	  		 			0x51
#define chR	  	  		 			0x52
#define chS	  	  		 			0x53
#define chT	  	  		 			0x54
#define chU	  	  		 			0x55
#define chV	  	  		 			0x56
#define chW	  	  		 			0x57
#define chX	  	  		 			0x58
#define chY	  	  		 			0x59
#define chZ	  	  		 			0x5A

#define cha	  	  		 			0x61
#define chb	  	  		 			0x62
#define chc	  	  		 			0x63
#define chd	  	  		 			0x64
#define che	  	  		 			0x65
#define chf	  	  		 			0x66
#define chg	  	  		 			0x67
#define chh	  	  		 			0x68
#define chi	  	  		 			0x69
#define chj	  	  		 			0x6A
#define chk	  	  		 			0x6B
#define chl	  	  		 			0x6C
#define chm	  	  		 			0x6D
#define chn	  	  		 			0x6E
#define cho	  	  		 			0x6F
#define chp	  	  		 			0x70
#define chq	  	  		 			0x71
#define chr	  	  		 			0x72
#define chs	  	  		 			0x73
#define cht	  	  		 			0x74
#define chu	  	  		 			0x75
#define chv	  	  		 			0x76
#define chw	  	  		 			0x77
#define chx	  	  		 			0x78
#define chy	  	  		 			0x79
#define chz	  	  		 			0x7A

#define SPACE						0x20
#define COLON						0x58
#define PLUS						0x2B
#define DOT							0x2E
#define F_SLASH						0x2F
#define DASH						0x2D
#define NULL						0x00
#define OPEN_BRACKET				0x28
#define CLOSED_BRACKET				0x29
#define POUND						0x23
#define EQUAL						0x3D
#define DOLLAR						0x24
#define ACK							0x06
#define PERCENT						0x25
#define QUESTION					0x3F

#define BYTES_IN_FRAME		8
#define BUFFER_SIZE			8

#define  NO_MOb_buffers		15
#define  NO_TX_MObs			0

#define  MAX_RECEPTIONS 	10
//#define  TIMER_CONSTANT		5000
#define  TIMER_CONSTANT		2000
//#define  FRAME_TIMER_CONSTANT 80
#define  FRAME_TIMER_CONSTANT 8

#define FIRST_TRANSMIT_MOB_NUMBER	 	       11
#define LAST_TRANSMIT_MOB_NUMBER	  	 	   13
#define LAST_FRAGMENTED_FRAME_MOB_NUMBER 	   4
#define UPGRADE_LAST_FRAGMENT_FRAME_MOB_NUMBER 8

#define BUS_OFF_MODE				BIT7
#define TRANSMITTING				BIT6
#define BIT_ERROR					BIT5
#define STUFF_ERROR					BIT4
#define CRC_ERROR					BIT3
#define FORM_ERROR					BIT2
#define ACKNOWLEDGE_ERROR			BIT1
#define FREE	   					BIT0

#define WAIT					   0
#define INITIAL					   1
#define START 					   2

#define NO_Bootloader_MOb_buffers  15
extern void canmsg_start_upgrade(unsigned char MOB_number);
extern void canmsg_upgrade_page(unsigned char MOB_number);
extern void canmsg_verify_upgrade(void);

typedef struct {
		unsigned char length;
		//unsigned char idtag1;
		//unsigned char idtag2;
		//unsigned char idtag3;
		//unsigned char idtag4;
		unsigned char destination_address;
		unsigned char source_address;
		unsigned char priority;
		unsigned char flags;
		unsigned char message_type;
		unsigned char buffer[BUFFER_SIZE];
		unsigned char canbus_status;
		} CanBuffer;

typedef struct {
		unsigned int length;
		unsigned int CRC;
		unsigned char message_error;
		unsigned int received_length;
		} MultiFrameMessage;

typedef struct {
		unsigned char Product_Name[16];
		unsigned char type;
		unsigned char revision[2];
		unsigned long compatibility;
		unsigned long date;
		unsigned long length;
		unsigned long target;
		unsigned int CRC;
		unsigned int HCRC;
		unsigned char page[2];
		} UpgradeBuffer;

extern unsigned char bootloader_mod_address;
extern CanBuffer MOb_buffer[NO_MOb_buffers];
extern unsigned char MOB_buffer_free;
//extern MultiFrameMessage MultiFrameMessageReception(MultiFrameMessage MessageTemp, 
//		 char *message_buffer, unsigned char flags, unsigned MOB_index,
//		 unsigned int buffer_size);
		
//extern unsigned char Bootloader_MOb_buffer_free;
//extern unsigned char mod_address;
//extern unsigned char receptions, destination_address, message_type, message_type_response, length;
//extern unsigned char flags, frame_count, mob_temp;
//extern unsigned char allow_tx, completed_CAN_tx, command_response, start_parameter_dump;
//extern unsigned long time_elasped, timer_constant;
//extern CanBuffer Bootloader_MOb_buffer[NO_Bootloader_MOb_buffers];

#endif
