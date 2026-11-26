#ifndef __OPENGEAR_H
#define __OPENGEAR_H

/** Address map */
#define moduleAddress(address_data) (address_data + 0x10)
#define FRAME_CONTROLLER	0x10
#define GEAR_CONTROLLER		0x00

#define CANADDR_BCAST	0x3F	//broadcast from Gear Controller to all modules
#define CANADDR_UPGRADE	0x3E	//reserved for future use
#define CANADDR_PRINT	0x01	//debug messages broadcast from modules
#define CANADDR_TRAP	0x02	//status messages broadcast from modules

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

int getMessageCrc(const char* data, int length, int crc);
int getMessageCrc1(char* data, int length, int crc);

typedef struct {
		unsigned int length;
		unsigned int CRC;
		unsigned char message_error;
		unsigned int received_length;
		} MultiFrameMessage;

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

extern unsigned char bootloader_mod_address, bootloader_init;
extern CanBuffer Bootloader_MOb_buffer[NO_MOb_buffers];
extern MultiFrameMessage Response_Upgrade;
extern MultiFrameMessage Receive_Upgrade;
extern UpgradeBuffer Upgrade;
extern upgrade_state;
extern bootloader_mode;
extern CanBuffer MOb_buffer[NO_MOb_buffers];

extern void BOOTLOADER_RESPONSE_SETUP(unsigned char MOB_identifier);
		
#endif
