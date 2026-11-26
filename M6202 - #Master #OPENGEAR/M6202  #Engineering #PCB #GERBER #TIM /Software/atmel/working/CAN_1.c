// CAN.C

//#include <iom128v.h>
#include <ioCAN128v.h>
#include <macros.h>
#include "M62xx.h"
#include "CANmsg.h"
#include "common.h"
#include "paramdef.h"
#include "OpenGear.h"


///////////////////////////////////////////////////////////

//unsigned int CAN_FRAME_ID_LOW = 0, CAN_FRAME_ID_HIGH = 0;
//unsigned char receptions = 0, 
unsigned char destination_address, message_type, message_type_response, length;
unsigned char flags, frame_count, mob_temp;
unsigned char allow_tx = NO, command_response = NO, initial_start = NO;
unsigned long time_elasped = TIMER_CONSTANT, timer_constant = TIMER_CONSTANT;
unsigned char message_test_buffer[100], message_index = 0;
//unsigned char parameter_change = NO, parameter_refresh = PARAMETER_MIN;
//unsigned char parameter_tx_complete = NO;
unsigned char canbus_status = FREE, canbus_status_page_hold;
unsigned char reboot_device = NO;

unsigned char pointer_index = 0;
unsigned char mob_out_temp;
							
extern unsigned char mod_address;

CanBuffer MOb_buffer[NO_MOb_buffers];
extern void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index, unsigned char MOB_out);

unsigned char MultiFrameMessageTransmission(MultiFrameMessage MessageTemp,
		 	  									char *message_buffer, unsigned char frames_transmitted, unsigned char MOB_out);

void CANinit(void);
void CANreset(void);
#ifndef INTERRUPT
void CANRX(void);
#endif
#ifdef INTERRUPT
void CANRX(unsigned char MOB_identifier, unsigned char MOB_out);
#endif

//void CAN_FRAME_ID_SETUP(unsigned char destination, unsigned char message_type);
void CANTX(unsigned char MOB_identifier);
void CANTX_BUFFER_CHECK(unsigned char MOB_identifier);
//extern void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index);
//extern void DATA_SETUP(void);
void CAN_FUNCTIONS(void);

extern void CAN_TX_TIMER(void);
extern void PARAMETER_UPDATE(void);

// Table used for computing the CRC
const int crcTable[] =
{
 0x0000, 0x1189, 0x2312, 0x329B, 0x4624, 0x57AD, 0x6536, 0x74BF,
 0x8C48, 0x9DC1, 0xAF5A, 0xBED3, 0xCA6C, 0xDBE5, 0xE97E, 0xF8F7,
 0x1081, 0x0108, 0x3393, 0x221A, 0x56A5, 0x472C, 0x75B7, 0x643E,
 0x9CC9, 0x8D40, 0xBFDB, 0xAE52, 0xDAED, 0xCB64, 0xF9FF, 0xE876,
 0x2102, 0x308B, 0x0210, 0x1399, 0x6726, 0x76AF, 0x4434, 0x55BD,
 0xAD4A, 0xBCC3, 0x8E58, 0x9FD1, 0xEB6E, 0xFAE7, 0xC87C, 0xD9F5,
 0x3183, 0x200A, 0x1291, 0x0318, 0x77A7, 0x662E, 0x54B5, 0x453C,
 0xBDCB, 0xAC42, 0x9ED9, 0x8F50, 0xFBEF, 0xEA66, 0xD8FD, 0xC974,
 0x4204, 0x538D, 0x6116, 0x709F, 0x0420, 0x15A9, 0x2732, 0x36BB,
 0xCE4C, 0xDFC5, 0xED5E, 0xFCD7, 0x8868, 0x99E1, 0xAB7A, 0xBAF3,
 0x5285, 0x430C, 0x7197, 0x601E, 0x14A1, 0x0528, 0x37B3, 0x263A,
 0xDECD, 0xCF44, 0xFDDF, 0xEC56, 0x98E9, 0x8960, 0xBBFB, 0xAA72,
 0x6306, 0x728F, 0x4014, 0x519D, 0x2522, 0x34AB, 0x0630, 0x17B9,
 0xEF4E, 0xFEC7, 0xCC5C, 0xDDD5, 0xA96A, 0xB8E3, 0x8A78, 0x9BF1,
 0x7387, 0x620E, 0x5095, 0x411C, 0x35A3, 0x242A, 0x16B1, 0x0738,
 0xFFCF, 0xEE46, 0xDCDD, 0xCD54, 0xB9EB, 0xA862, 0x9AF9, 0x8B70,
 0x8408, 0x9581, 0xA71A, 0xB693, 0xC22C, 0xD3A5, 0xE13E, 0xF0B7,
 0x0840, 0x19C9, 0x2B52, 0x3ADB, 0x4E64, 0x5FED, 0x6D76, 0x7CFF,
 0x9489, 0x8500, 0xB79B, 0xA612, 0xD2AD, 0xC324, 0xF1BF, 0xE036,
 0x18C1, 0x0948, 0x3BD3, 0x2A5A, 0x5EE5, 0x4F6C, 0x7DF7, 0x6C7E,
 0xA50A, 0xB483, 0x8618, 0x9791, 0xE32E, 0xF2A7, 0xC03C, 0xD1B5,
 0x2942, 0x38CB, 0x0A50, 0x1BD9, 0x6F66, 0x7EEF, 0x4C74, 0x5DFD,
 0xB58B, 0xA402, 0x9699, 0x8710, 0xF3AF, 0xE226, 0xD0BD, 0xC134,
 0x39C3, 0x284A, 0x1AD1, 0x0B58, 0x7FE7, 0x6E6E, 0x5CF5, 0x4D7C,
 0xC60C, 0xD785, 0xE51E, 0xF497, 0x8028, 0x91A1, 0xA33A, 0xB2B3,
 0x4A44, 0x5BCD, 0x6956, 0x78DF, 0x0C60, 0x1DE9, 0x2F72, 0x3EFB,
 0xD68D, 0xC704, 0xF59F, 0xE416, 0x90A9, 0x8120, 0xB3BB, 0xA232,
 0x5AC5, 0x4B4C, 0x79D7, 0x685E, 0x1CE1, 0x0D68, 0x3FF3, 0x2E7A,
 0xE70E, 0xF687, 0xC41C, 0xD595, 0xA12A, 0xB0A3, 0x8238, 0x93B1,
 0x6B46, 0x7ACF, 0x4854, 0x59DD, 0x2D62, 0x3CEB, 0x0E70, 0x1FF9,
 0xF78F, 0xE606, 0xD49D, 0xC514, 0xB1AB, 0xA022, 0x92B9, 0x8330,
 0x7BC7, 0x6A4E, 0x58D5, 0x495C, 0x3DE3, 0x2C6A, 0x1EF1, 0x0F78
};



/** Compute the CRC for a byte - private inline version */
#define updateCrc(data, crc) (((crc >> 8) & 0xff) ^ crcTable [(crc ^ data) & 0xff])


#ifdef INTERRUPT
/** CAN interrupt handler **/
#pragma interrupt_handler can_rx_isr:iv_CAN
void can_rx_isr(void)
{
 if ((CANSIT1 & BIT6) == BIT6){	// MOb14 interrupt (SIT14=1)
 	CANPAGE = (0x0E << 4);		// select MOb14
	CANSTMOB = 0x00;   			// reset MOb14 status

	if (MOb_buffer[3].canbus_status == FREE){
	   CANRX(14,3);
	   CANTX(3);
	   }
	else if (MOb_buffer[4].canbus_status == FREE){
	   CANRX(14,4);
	   CANTX(4);
	   }
	else if (MOb_buffer[5].canbus_status == FREE){
	   CANRX(14,5);
	   CANTX(5);
	   }
	else if (MOb_buffer[6].canbus_status == FREE){
	   CANRX(14,6);
	   CANTX(6);
	   }
	else if (MOb_buffer[7].canbus_status == FREE){
	   CANRX(14,7);
	   CANTX(7);
	   }
	else if (MOb_buffer[8].canbus_status == FREE){
	   CANRX(14,8);
	   CANTX(8);
	   }
	
	//CANRX(14);
	CANPAGE = (0x0E << 4);		// select MOb1
	CANCDMOB = 0x88;			// reception enable
	}
 else if ((CANSIT1 & BIT5) == BIT5){	// MOb13 interrupt (SIT13=1)
 	CANPAGE = (0x0D << 4);		// select MOb13
	CANSTMOB = 0x00;   			// reset MOb13 status
	
	if (MOb_buffer[3].canbus_status == FREE){
	   CANRX(13,3);
	   CANTX(3);
	   }
	else if (MOb_buffer[4].canbus_status == FREE){
	   CANRX(13,4);
	   CANTX(4);
	   }
	else if (MOb_buffer[5].canbus_status == FREE){
	   CANRX(13,5);
	   CANTX(5);
	   }
	else if (MOb_buffer[6].canbus_status == FREE){
	   CANRX(13,6);
	   CANTX(6);
	   }
	else if (MOb_buffer[7].canbus_status == FREE){
	   CANRX(13,7);
	   CANTX(7);
	   }
	else if (MOb_buffer[8].canbus_status == FREE){
	   CANRX(13,8);
	   CANTX(8);
	   }
	
	//CANRX(13);
	CANPAGE = (0x0D << 4);		// select MOb1
	CANCDMOB = 0x88;			// reception enable
	}
 else if ((CANSIT1 & BIT4) == BIT4){	// MOb12 interrupt (SIT12=1)
 	CANPAGE = (0x0C << 4);		// select MOb12
	CANSTMOB = 0x00;   			// reset MOb12 status
	
	if (MOb_buffer[3].canbus_status == FREE){
	   CANRX(12,3);
	   CANTX(3);
	   }
	else if (MOb_buffer[4].canbus_status == FREE){
	   CANRX(12,4);
	   CANTX(4);
	   }
	else if (MOb_buffer[5].canbus_status == FREE){
	   CANRX(12,5);
	   CANTX(5);
	   }
	else if (MOb_buffer[6].canbus_status == FREE){
	   CANRX(12,6);
	   CANTX(6);
	   }
	else if (MOb_buffer[7].canbus_status == FREE){
	   CANRX(12,7);
	   CANTX(7);
	   }
	else if (MOb_buffer[8].canbus_status == FREE){
	   CANRX(12,8);
	   CANTX(8);
	   }
	
	//CANRX(12);
	CANPAGE = (0x0C << 4);		// select MOb1
	CANCDMOB = 0x88;			// reception enable
	}
 else if ((CANSIT1 & BIT3) == BIT3){	// MOb11 interrupt (SIT11=1)
 	CANPAGE = (0x0B << 4);		// select MOb11
	CANSTMOB = 0x00;   			// reset MOb11 status
	
	if (MOb_buffer[3].canbus_status == FREE){
	   CANRX(11,3);
	   CANTX(3);
	   }
	else if (MOb_buffer[4].canbus_status == FREE){
	   CANRX(11,4);
	   CANTX(4);
	   }
	else if (MOb_buffer[5].canbus_status == FREE){
	   CANRX(11,5);
	   CANTX(5);
	   }
	else if (MOb_buffer[6].canbus_status == FREE){
	   CANRX(11,6);
	   CANTX(6);
	   }
	else if (MOb_buffer[7].canbus_status == FREE){
	   CANRX(11,7);
	   CANTX(7);
	   }
	else if (MOb_buffer[8].canbus_status == FREE){
	   CANRX(11,8);
	   CANTX(8);
	   }

	//CANRX(11);
	CANPAGE = (0x0B << 4);		// select MOb1
	CANCDMOB = 0x88;			// reception enable
	}
 else if ((CANSIT1 & BIT2) == BIT2){	// MOb10 interrupt (SIT10=1)
 	CANPAGE = (0x0A << 4);		// select MOb10
	CANSTMOB = 0x00;   			// reset MOb10 status
	
	if (MOb_buffer[3].canbus_status == FREE){
	   CANRX(10,3);
	   CANTX(3);
	   }
	else if (MOb_buffer[4].canbus_status == FREE){
	   CANRX(10,4);
	   CANTX(4);
	   }
	else if (MOb_buffer[5].canbus_status == FREE){
	   CANRX(10,5);
	   CANTX(5);
	   }
	else if (MOb_buffer[6].canbus_status == FREE){
	   CANRX(10,6);
	   CANTX(6);
	   }
	else if (MOb_buffer[7].canbus_status == FREE){
	   CANRX(10,7);
	   CANTX(7);
	   }
	else if (MOb_buffer[8].canbus_status == FREE){
	   CANRX(10,8);
	   CANTX(8);
	   }

	//CANRX(10);
	CANPAGE = (0x0A << 4);		// select MOb1
	CANCDMOB = 0x88;			// reception enable
	}
/* else if ((CANSIT1 & BIT1) == BIT1){	// MOb9 interrupt (SIT9=1)
 	CANPAGE = (0x09 << 4);		// select MOb9
	CANSTMOB = 0x00;   			// reset MOb9 status
	CANRX(9);
	CANCDMOB = 0x88;			// reception enable
	CANTX(9);
	}
 else if ((CANSIT1 & BIT0) == BIT0){	// MOb8 interrupt (SIT8=1)
 	CANPAGE = (0x08 << 4);		// select MOb8
	CANSTMOB = 0x00;   			// reset MOb8 status
	CANRX(8);
	CANCDMOB = 0x88;			// reception enable
	//CANTX(9);
	}
 else if ((CANSIT2 & BIT7) == BIT7){	// MOb7 interrupt (SIT7=1)
 	CANPAGE = (0x07 << 4);		// select MOb7
	CANSTMOB = 0x00;   			// reset MOb7 status
	CANRX(7);
	CANCDMOB = 0x88;			// reception enable
	//CANTX(9);
	}
 else if ((CANSIT2 & BIT6) == BIT6){	// MOb6 interrupt (SIT6=1)
 	CANPAGE = (0x06 << 4);		// select MOb6
	CANSTMOB = 0x00;   			// reset MOb6 status
	CANRX(6);
	CANCDMOB = 0x88;			// reception enable
	//CANTX(9);
	}
 else if ((CANSIT2 & BIT5) == BIT5){	// MOb5 interrupt (SIT5=1)
 	CANPAGE = (0x05 << 4);		// select MOb5
	CANSTMOB = 0x00;   			// reset MOb5 status
	CANRX(5);
	CANCDMOB = 0x88;			// reception enable
	//CANTX(9);
	}
 else if ((CANSIT2 & BIT4) == BIT4){	// MOb4 interrupt (SIT4=1)
 	CANPAGE = (0x04 << 4);		// select MOb4
	CANSTMOB = 0x00;   			// reset MOb4 status
	CANRX(4);
	CANCDMOB = 0x88;			// reception enable
	//CANTX(9);
	}
 else if ((CANSIT2 & BIT3) == BIT3){	// MOb3 interrupt (SIT3=1)
 	CANPAGE = (0x03 << 4);		// select MOb3
	CANSTMOB = 0x00;   			// reset MOb3 status
	CANRX(3);
	CANCDMOB = 0x88;			// reception enable
	//CANTX(9);
	}
 else if ((CANSIT2 & BIT2) == BIT2){	// MOb2 interrupt (SIT2=1)
 	CANPAGE = (0x02 << 4);		// select MOb2
	CANSTMOB = 0x00;   			// reset MOb2 status
	//CANRX(2);
	
	if (MOb_buffer[3].canbus_status == FREE){
	   CANRX(2,3);
	   CANTX(3);
	   }
	else if (MOb_buffer[4].canbus_status == FREE){
	   CANRX(2,4);
	   CANTX(4);
	   }
	else if (MOb_buffer[5].canbus_status == FREE){
	   CANRX(2,5);
	   CANTX(5);
	   }
	else if (MOb_buffer[6].canbus_status == FREE){
	   CANRX(2,6);
	   CANTX(6);
	   }
	else if (MOb_buffer[7].canbus_status == FREE){
	   CANRX(2,7);
	   CANTX(7);
	   }
	else if (MOb_buffer[8].canbus_status == FREE){
	   CANRX(2,8);
	   CANTX(8);
	   }
	
	CANCDMOB = 0x88;			// reception enable
	//CANTX(9);
	}*/
 else if ((CANSIT2 & BIT1) == BIT1){	// MOb1 interrupt (SIT1=1)
 	CANPAGE = (0x01 << 4);		// select MOb1
	CANSTMOB = 0x00;   			// reset MOb1 status
	
	if (MOb_buffer[3].canbus_status == FREE){
	   CANRX(1,3);
	   CANTX(3);
	   }
	else if (MOb_buffer[4].canbus_status == FREE){
	   CANRX(1,4);
	   CANTX(4);
	   }
	else if (MOb_buffer[5].canbus_status == FREE){
	   CANRX(1,5);
	   CANTX(5);
	   }
	else if (MOb_buffer[6].canbus_status == FREE){
	   CANRX(1,6);
	   CANTX(6);
	   }
	else if (MOb_buffer[7].canbus_status == FREE){
	   CANRX(1,7);
	   CANTX(7);
	   }
	else if (MOb_buffer[8].canbus_status == FREE){
	   CANRX(1,8);
	   CANTX(8);
	   }
	
	//CANRX(1);
	CANPAGE = (0x01 << 4);		// select MOb1
	CANCDMOB = 0x88;			// reception enable
	}
 else if ((CANSIT2 & BIT0) == BIT0){	// MOb0 interrupt (SIT0=1)
 	CANPAGE = (0x00 << 4);		// select MOb0
	CANSTMOB = 0x00;   			// reset MOb0 status
	
	if (MOb_buffer[3].canbus_status == FREE){
	   CANRX(0,3);
	   CANTX(3);
	   }
	else if (MOb_buffer[4].canbus_status == FREE){
	   CANRX(0,4);
	   CANTX(4);
	   }
	else if (MOb_buffer[5].canbus_status == FREE){
	   CANRX(0,5);
	   CANTX(5);
	   }
	else if (MOb_buffer[6].canbus_status == FREE){
	   CANRX(0,6);
	   CANTX(6);
	   }
	else if (MOb_buffer[7].canbus_status == FREE){
	   CANRX(0,7);
	   CANTX(7);
	   }
	else if (MOb_buffer[8].canbus_status == FREE){
	   CANRX(0,8);
	   CANTX(8);
	   }
	
	//CANRX(0);
	CANPAGE = (0x00 << 4);		// select MOb1
	CANCDMOB = 0x88;			// reception enable
	
	}
}

/**********************************************************/
void CANRX(unsigned char MOB_identifier, unsigned char MOB_out)
{
 unsigned char message_length = 0;
 unsigned char i = 0;
  
 message_length = (CANCDMOB & 0x0F);
 MOb_buffer[MOB_identifier].destination_address = (CANIDT2 & 0x3F);
  	 
 if ((message_length != 0) && (MOb_buffer[MOB_identifier].destination_address == mod_address)){
 //if (message_length != 0){
  	 allow_tx = YES;
	 ERROR_LED_OFF;
	 command_response = YES;
	 COM_ACTIVITY_LED_ON;
		 
	 MOb_buffer[MOB_identifier].length = message_length;
	  
  	 MOb_buffer[MOB_identifier].flags = ((CANIDT4 & 0xF8) >> 3);
  	 MOb_buffer[MOB_identifier].message_type = CANIDT3;
  	 MOb_buffer[MOB_identifier].destination_address = (CANIDT2 & 0x3F);
  	 MOb_buffer[MOB_identifier].source_address = ((CANIDT1 & 0x0F) << 2) | ((CANIDT2 & 0xC0) >> 6);
	 MOb_buffer[MOB_identifier].priority = ((CANIDT1 & 0xC0) >> 6);
	 	 
	 destination_address = MOb_buffer[MOB_identifier].source_address;
	 message_type = MOb_buffer[MOB_identifier].message_type;
	 
	 message_test_buffer[message_index] = message_type;
	 if (message_index < (sizeof(message_test_buffer)))
	 	message_index++;
	 else
	 	 message_index = 0;
	 
  	 for (i = 0; i < BUFFER_SIZE; i++){
	   	  WDR();
		  MOb_buffer[MOB_identifier].buffer[i] = 0x00;
		  }
	 for (i = 0; i < message_length; i++){
	   	  WDR();
		  CANPAGE = (CANPAGE | i);
		  MOb_buffer[MOB_identifier].buffer[i] = CANMSG;
		  }
	 
	 DASHBOARD_RESPONSE_SETUP(MOB_identifier, MOB_out);
	 }
	 
	 
/* else{
    if (receptions >= MAX_RECEPTIONS){
  	 allow_tx = YES;
	 receptions = 0;
	 }
    else
     receptions++;*/
  //}
}

#endif

/************************************************************
* Compute the CRC for a message (array of bytes).
* @param data - byte array to process
* @param length - number of bytes to process
* @param crc - the starting crc value
* @return - the updated crc value
*/
int getMessageCrc(char* data, int length, int crc)
{
 int ix;
 char temp;
 
 for (ix = 0; ix < length; ix++){
 	 crc = updateCrc(data[ix], crc);
	 temp = data[ix];
	 }
 return crc;
}
/***********************************************************/
void CANreset(void)
{
 unsigned char i = 0, j = 0;
 while (i < 2){   //RX MObs
 	 WDR();
	 // CAN Page MOb Register
 	 CANPAGE = (0x00 | (i << 4));
 	 // CAN MOb Status Register
 	 CANSTMOB = 0x00;
 	 // CAN MOb Control and DLC Register
 	 CANCDMOB = 0x96;
 	 // CAN Identifier Tag Registers
 	 //CANIDT4 = 0x00;
 	 //CANIDT3 = 0x00;
 	 //CANIDT2 = 0x00;
 	 //CANIDT1 = 0x00;
	 
	 MOb_buffer[i].length = 6;
	 MOb_buffer[i].flags = 3;
	 MOb_buffer[i].message_type = 0x10;
	 MOb_buffer[i].destination_address = mod_address;
	 MOb_buffer[i].source_address = GEAR_CONTROLLER;
	 //MOb_buffer[i].destination_address = mod_address;
	 //MOb_buffer[i].source_address = 0x11;
	 MOb_buffer[i].priority = 0x00;
	   
   	  //MOb_buffer[j].flags = ((CANIDT4 & 0xF8) >> 3);
	  //CANIDT4 = (MOb_buffer[i].flags << 3);
	  
	  //MOb_buffer[j].message_type = CANIDT3;
	  //CANIDT3 = MOb_buffer[i].message_type;
	  
	  //MOb_buffer[j].destination_address = (CANIDT2 & 0x3F);
	  CANIDT2 = MOb_buffer[i].destination_address;
	  
	  //MOb_buffer[j].source_address = ((CANIDT1 & 0x0F) << 2) | ((CANIDT2 & 0xC0) >> 2);
	  //CANIDT1 = ((MOb_buffer[i].source_address & 0x3C) >> 2) | (MOb_buffer[i].priority << 6);
	  	 
 	 // CAN Identifier Mask Registers
 	 CANIDM4 = 0x00;
 	 CANIDM3 = 0x00;
 	 //CANIDM2 = 0x00;
 	 CANIDM1 = 0x00;
	 //CANIDM4 = 0xFF;
 	 //CANIDM3 = 0xFF;
 	 CANIDM2 = 0x3F;
 	 //CANIDM1 = 0xFF;
	 
	 WDR();
	 
	 // CAN Enable MOb Registers
	 CANEN2 = 0xFF;
	 CANEN1 = 0xFF;
 	 // CAN Enable Interrupt MOb Registers
	 CANIE2 = 0xFF;
	 CANIE1 = 0xFF;
 	 // CAN Status Interrupt MOb Registers
	 CANSIT2 = 0x00;
	 CANSIT1 = 0x00;

	 for (j=0; j < BUFFER_SIZE; j++)
	 	 CANMSG = 0;
 	 i++;
	 }
 
 #ifdef RECEIVE_MOB
 while (i < 10){  //TX MObs
 	 WDR();
	 // CAN Page MOb Register
 	 CANPAGE = (0x00 | (i << 4));
 	 // CAN MOb Status Register
 	 CANSTMOB = 0x00;
 	 // CAN MOb Control and DLC Register
 	 CANCDMOB = 0x46;
 	 // CAN Identifier Tag Registers
 	 //CANIDT4 = 0x00;
 	 //CANIDT3 = 0x00;
 	 //CANIDT2 = 0x00;
 	 //CANIDT1 = 0x00;
	 
	 MOb_buffer[i].length = 6;
	 MOb_buffer[i].flags = 3;
	 MOb_buffer[i].message_type = 0x10;
	 MOb_buffer[i].destination_address = GEAR_CONTROLLER;
	 MOb_buffer[i].source_address = mod_address;
	 MOb_buffer[i].priority = 0x00;
	   
   	  //MOb_buffer[j].flags = ((CANIDT4 & 0xF8) >> 3);
	  CANIDT4 = (MOb_buffer[i].flags << 3);
	  
	  //MOb_buffer[j].message_type = CANIDT3;
	  CANIDT3 = MOb_buffer[i].message_type;
	  
	  //MOb_buffer[j].destination_address = (CANIDT2 & 0x3F);
	  CANIDT2 = MOb_buffer[i].destination_address | ((MOb_buffer[i].source_address & 0x03) << 6);
	  
	  //MOb_buffer[j].source_address = ((CANIDT1 & 0x0F) << 2) | ((CANIDT2 & 0xC0) >> 2);
	  CANIDT1 = ((MOb_buffer[i].source_address & 0x3C) >> 2) | (MOb_buffer[i].priority << 6);
	  
 	 // CAN Identifier Mask Registers
 	 //CANIDM4 = 0xFF;
 	 //CANIDM3 = 0xFF;
 	 //CANIDM2 = 0xFF;
 	 //CANIDM1 = 0xFF;
	 
	 CANIDM4 = 0x00;
 	 CANIDM3 = 0x00;
 	 CANIDM2 = 0x00;
 	 CANIDM1 = 0x00;
	 
	 WDR();
	 
	 // CAN Enable MOb Registers
	 CANEN2 = 0xFF;
	 CANEN1 = 0xFF;
 	 // CAN Enable Interrupt MOb Registers
	 CANIE2 = 0xFF;
	 CANIE1 = 0xFF;
 	 // CAN Status Interrupt MOb Registers
	 CANSIT2 = 0x00;
	 CANSIT1 = 0x00;

	 for (j=0; j < BUFFER_SIZE; j++)
	 	 CANMSG = 0;
     i++;
 	 }
  #endif
  
  while (i < (NO_MOb_buffers-1)){  //RX MObs
 	 WDR();
	 // CAN Page MOb Register
 	 CANPAGE = (0x00 | (i << 4));
 	 // CAN MOb Status Register
 	 CANSTMOB = 0x00;
 	 // CAN MOb Control and DLC Register
 	 CANCDMOB = 0x98;
 	 // CAN Identifier Tag Registers
 	 //CANIDT4 = 0x00;
 	 //CANIDT3 = 0x00;
 	 //CANIDT2 = 0x00;
 	 //CANIDT1 = 0x00;
	 
	 MOb_buffer[i].length = 6;
	 MOb_buffer[i].flags = 3;
	 MOb_buffer[i].message_type = 0x10;
	 MOb_buffer[i].destination_address = mod_address;
	 MOb_buffer[i].source_address = GEAR_CONTROLLER;
	 MOb_buffer[i].priority = 0x00;
	   
   	  //MOb_buffer[j].flags = ((CANIDT4 & 0xF8) >> 3);
	  //CANIDT4 = (MOb_buffer[i].flags << 3);
	  
	  //MOb_buffer[j].message_type = CANIDT3;
	  //CANIDT3 = MOb_buffer[i].message_type;
	  
	  //MOb_buffer[j].destination_address = (CANIDT2 & 0x3F);
	  //CANIDT2 = MOb_buffer[i].destination_address | ((MOb_buffer[i].source_address & 0x03) << 6);
	  CANIDT2 = MOb_buffer[i].destination_address;
	  	  
	  //MOb_buffer[j].source_address = ((CANIDT1 & 0x0F) << 2) | ((CANIDT2 & 0xC0) >> 2);
	  //CANIDT1 = ((MOb_buffer[i].source_address & 0x3C) >> 2) | (MOb_buffer[i].priority << 6);
	  
	 
	 
 	 // CAN Identifier Mask Registers
 	 //CANIDM4 = 0xFF;
 	 //CANIDM3 = 0xFF;
 	 CANIDM2 = 0x3F;
 	 //CANIDM1 = 0xFF;
	 
	 CANIDM4 = 0x00;
 	 CANIDM3 = 0x00;
 	 //CANIDM2 = 0x00;
 	 CANIDM1 = 0x00;
	 
	 
	 WDR();
	 
	 // CAN Enable MOb Registers
	 CANEN2 = 0xFF;
	 CANEN1 = 0xFF;
 	 // CAN Enable Interrupt MOb Registers
	 CANIE2 = 0xFF;
	 CANIE1 = 0xFF;
 	 // CAN Status Interrupt MOb Registers
	 CANSIT2 = 0x00;
	 CANSIT1 = 0x00;

	 for (j=0; j < BUFFER_SIZE; j++)
	 	 CANMSG = 0;
     i++;
 	 }
	 
  while (i == (NO_MOb_buffers-1)){  //RX MObs
 	 WDR();
	 // CAN Page MOb Register
 	 CANPAGE = (0x00 | (i << 4));
 	 // CAN MOb Status Register
 	 CANSTMOB = 0x00;
 	 // CAN MOb Control and DLC Register
 	 CANCDMOB = 0x98;
 	 // CAN Identifier Tag Registers
 	 //CANIDT4 = 0x00;
 	 //CANIDT3 = 0x00;
 	 //CANIDT2 = 0x00;
 	 //CANIDT1 = 0x00;
	 
	 MOb_buffer[i].length = 6;
	 MOb_buffer[i].flags = 3;
	 MOb_buffer[i].message_type = 0x10;
	 MOb_buffer[i].destination_address = mod_address;
	 MOb_buffer[i].source_address = GEAR_CONTROLLER;
	 MOb_buffer[i].priority = 0x00;
	   
   	  //MOb_buffer[j].flags = ((CANIDT4 & 0xF8) >> 3);
	  //CANIDT4 = (MOb_buffer[i].flags << 3);
	  
	  //MOb_buffer[j].message_type = CANIDT3;
	  //CANIDT3 = MOb_buffer[i].message_type;
	  
	  //MOb_buffer[j].destination_address = (CANIDT2 & 0x3F);
	  //CANIDT2 = MOb_buffer[i].destination_address | ((MOb_buffer[i].source_address & 0x03) << 6);
	  CANIDT2 = MOb_buffer[i].destination_address;
	  	  
	  //MOb_buffer[j].source_address = ((CANIDT1 & 0x0F) << 2) | ((CANIDT2 & 0xC0) >> 2);
	  //CANIDT1 = ((MOb_buffer[i].source_address & 0x3C) >> 2) | (MOb_buffer[i].priority << 6);
	  
	 
	 
 	 // CAN Identifier Mask Registers
 	 //CANIDM4 = 0xFF;
 	 //CANIDM3 = 0xFF;
 	 CANIDM2 = 0x3F;
 	 //CANIDM1 = 0xFF;
	 
	 CANIDM4 = 0x00;
 	 CANIDM3 = 0x00;
 	 //CANIDM2 = 0x00;
 	 CANIDM1 = 0x00;
	 
	 
	 WDR();
	 
	 // CAN Enable MOb Registers
	 CANEN2 = 0xFF;
	 CANEN1 = 0xFF;
 	 // CAN Enable Interrupt MOb Registers
	 CANIE2 = 0xFF;
	 CANIE1 = 0xFF;
 	 // CAN Status Interrupt MOb Registers
	 CANSIT2 = 0x00;
	 CANSIT1 = 0x00;

	 for (j=0; j < BUFFER_SIZE; j++)
	 	 CANMSG = 0;
     i++;
 	 }

}
/***********************************************************/
void CANinit(void)
{
 unsigned char temp;
 
 CANreset();
 CANPAGE = 0x00;
 
 // CAN Time Stamp Registers
 CANSTMH = 0x00;
 CANSTML = 0x00;
 // CAN Highest Priority MOb Register
 CANHPMOB = 0x00;
 // CAN General Control Register
 //CANGCON = 0x0A;  // LISTENING MODE
 CANGCON = 0x02;  // NON-LISTENING MODE
 // CAN General Status Register
 CANGSTA = 0x04;
 // CAN General Interrupt Table
 CANGIT = 0x80;	//pg 253
 // CAN General Interrupt Enable Register
 CANGIE = 0xA0; 	//pg 253
 // CAN bitrate = 1 Mbps for a 8.000 MHz clock
 CANBT1 = 0x00;
 CANBT2 = 0x04;
 CANBT3 = 0x13;
 // CAN Timer Control Register
// CANTCON = 0x00;
 // CAN Timer Registers
// CANTIMH = 0x00;
// CANTIML = 0x00;
 // CAN TTC Timer Registers
// CANTTCH = 0x00;
// CANTTCL = 0x00;
 // CAN Transmit Error Counter Register
// CANTEC = 0x00;
 // CAN Receive Error Counter Register
// CANREC = 0x00;*/
   
   
      
}
/**************************************************************/
unsigned char MultiFrameMessageTransmission(MultiFrameMessage MessageTemp,
		 	  									char *message_buffer, unsigned char frames_transmitted,
												 unsigned char MOB_out)
{
 unsigned char no_of_frames;
 
 no_of_frames = ((MessageTemp.length + 4)/BYTES_IN_FRAME);
 if (frames_transmitted < (no_of_frames)){
 	if (frames_transmitted == 0){
	   	flags = 2; // frame 1
		length = 8;
		// message_length
		MOb_buffer[MOB_out].buffer[0] = ((MessageTemp.length & 0xFF00) >> 8); 
		MOb_buffer[MOB_out].buffer[1] = (MessageTemp.length & 0x00FF);
		// message CRC
		MOb_buffer[MOB_out].buffer[2] = ((MessageTemp.CRC & 0xFF00) >> 8); 
		MOb_buffer[MOB_out].buffer[3] = (MessageTemp.CRC & 0x00FF);
		// return code
		MOb_buffer[MOB_out].buffer[4] = *(message_buffer+0);   //0x00
		MOb_buffer[MOB_out].buffer[5] = *(message_buffer+1); //0x00
		MOb_buffer[MOB_out].buffer[6] = *(message_buffer+2); //0x01
		MOb_buffer[MOB_out].buffer[7] = *(message_buffer+3);   //13
		frames_transmitted = 1;
		pointer_index = 4;
		   
		timer_constant = FRAME_TIMER_CONSTANT;
		}
	else{
	   	flags = 0; 
		length = 8;

		MOb_buffer[MOB_out].buffer[0] = *(message_buffer+pointer_index+0); 
		MOb_buffer[MOB_out].buffer[1] = *(message_buffer+pointer_index+1);
		MOb_buffer[MOB_out].buffer[2] = *(message_buffer+pointer_index+2); 
		MOb_buffer[MOB_out].buffer[3] = *(message_buffer+pointer_index+3);
		MOb_buffer[MOB_out].buffer[4] = *(message_buffer+pointer_index+4);
		MOb_buffer[MOB_out].buffer[5] = *(message_buffer+pointer_index+5);
		MOb_buffer[MOB_out].buffer[6] = *(message_buffer+pointer_index+6);
		MOb_buffer[MOB_out].buffer[7] = *(message_buffer+pointer_index+7);
		frames_transmitted++;
		
		pointer_index = pointer_index + 8;
		   
		timer_constant = FRAME_TIMER_CONSTANT;
		}
	}
	
 else{
   flags = 1;
   length = (MessageTemp.length) - ((frames_transmitted * BYTES_IN_FRAME) - 4);
	  
   MOb_buffer[MOB_out].buffer[0] = *(message_buffer+pointer_index+0); 
   MOb_buffer[MOB_out].buffer[1] = *(message_buffer+pointer_index+1);
   MOb_buffer[MOB_out].buffer[2] = *(message_buffer+pointer_index+2); 
   MOb_buffer[MOB_out].buffer[3] = *(message_buffer+pointer_index+3);
   MOb_buffer[MOB_out].buffer[4] = *(message_buffer+pointer_index+4);
   MOb_buffer[MOB_out].buffer[5] = *(message_buffer+pointer_index+5);
   MOb_buffer[MOB_out].buffer[6] = *(message_buffer+pointer_index+6);
   MOb_buffer[MOB_out].buffer[7] = *(message_buffer+pointer_index+7);
   frames_transmitted = 0;
		
   timer_constant = FRAME_TIMER_CONSTANT;
   pointer_index = 0;
   }
	  
  return frames_transmitted;
}

 
#ifndef INTERRUPT
/**********************************************************/
void CANRX(void)
{
 unsigned char message_length = 0;
 unsigned char i = 0, j = NO_TX_MObs;
  
 while (j < NO_MOb_buffers){
 	 WDR();
	 // CAN Page MOb Register
 	 //CANPAGE = (0x00 | j);
	 CANPAGE = (j << 4);
	 
 	 if ((CANSTMOB & BIT5) != 0){
 	   if ((CANSTMOB & BIT7) != 0){
	   	  CANSTMOB = 0x00;
		  NOP();
		  }
	   else{
	   	  //CANSTMOB = 0x00;
		  message_length = (CANCDMOB & 0x0F);
	  	  if (message_length != 0){
		  	 MOb_buffer[j].length = message_length;
		  
		  	 //MOb_buffer[j].idtag4 = ((CANIDT4 & 0xF8) >> 3);
		  	 //MOb_buffer[j].idtag3 = CANIDT3;
		  	 //MOb_buffer[j].idtag2 = CANIDT2;
		  	 //MOb_buffer[j].idtag1 = CANIDT1;
		  
		  	 MOb_buffer[j].flags = ((CANIDT4 & 0xF8) >> 3);
		  	 MOb_buffer[j].message_type = CANIDT3;
		  	 MOb_buffer[j].destination_address = (CANIDT2 & 0x3F);
		  	 MOb_buffer[j].source_address = ((CANIDT1 & 0x0F) << 2) | ((CANIDT2 & 0xC0) >> 6);
			 MOb_buffer[j].priority = ((CANIDT1 & 0xC0) >> 6);
		  	 
		  
		  	 for (i = 0; i < BUFFER_SIZE; i++){
	  	  	  WDR();
			  MOb_buffer[j].buffer[i] = 0x00;
		  	  }
	      	 for (i = 0; i < message_length; i++){
	  	  	  WDR();
			  CANPAGE = (CANPAGE | i);
			  MOb_buffer[j].buffer[i] = CANMSG;
		  	  }
	      	 //CANreset();
	  	  	 //CANPAGE = 0x00;
 	  	  	 }
			}
	   }
	j++;
	}
}
#endif

/**********************************************************
Priority b15,b14 of CAN_HIGH
Version b13,b12 of CAN_HIGH =0
Source Add b11-b6 of CAN_HIGH
Dest. Add b5-b0 of CAN_HIGH

Mess. Type b15-b8 of CAN_LOW
Flags      b7-b0 of CAN_LOW
*
void CAN_FRAME_ID_SETUP(unsigned char destination, unsigned char message_type)
{
 CAN_FRAME_ID_HIGH = 0;
 CAN_FRAME_ID_LOW = 0;
 
 // add source address to CAN FRAME
 CAN_FRAME_ID_HIGH = CAN_FRAME_ID_HIGH | mod_address;
 CAN_FRAME_ID_HIGH = CAN_FRAME_ID_HIGH << 6;
 
 // add destination address to CAN FRAME
 CAN_FRAME_ID_HIGH = CAN_FRAME_ID_HIGH | destination;
 
 // add message type to CAN FRAME
 CAN_FRAME_ID_LOW = CAN_FRAME_ID_LOW | message_type;
 CAN_FRAME_ID_LOW = CAN_FRAME_ID_LOW << 8;
 
}
/**********************************************************/
void CANTX(unsigned char MOB_identifier)
{
 unsigned char message_length = 6;
 unsigned char i = 0, j = NO_TX_MObs;
 
 if (MOb_buffer[MOB_identifier].canbus_status == FREE){
 	if (allow_tx == YES){
 	 WDR();
	 
	 MOb_buffer[MOB_identifier].length = length;
	 MOb_buffer[MOB_identifier].flags = flags;
	 MOb_buffer[MOB_identifier].message_type = message_type_response;
	 MOb_buffer[MOB_identifier].destination_address = destination_address;
	 //MOb_buffer[MOB_identifier].destination_address = CANADDR_TRAP;
	 MOb_buffer[MOB_identifier].source_address = mod_address;
	 MOb_buffer[MOB_identifier].priority = 0x00;
		
	 
	  // CAN Page MOb Register
 	  CANPAGE = (MOB_identifier << 4);
	 
   	  for (i = 0; i < length; i++){
	   	  WDR();
		  CANMSG = MOb_buffer[MOB_identifier].buffer[i];
	  	  }
	
   	  //MOb_buffer[j].flags = ((CANIDT4 & 0xF8) >> 3);
	  CANIDT4 = (MOb_buffer[MOB_identifier].flags << 3);
	  
	  //MOb_buffer[j].message_type = CANIDT3;
	  CANIDT3 = MOb_buffer[MOB_identifier].message_type;
	  
	  //MOb_buffer[j].destination_address = (CANIDT2 & 0x3F);
	  CANIDT2 = MOb_buffer[MOB_identifier].destination_address | ((MOb_buffer[MOB_identifier].source_address & 0x03) << 6);
	  
	  //MOb_buffer[j].source_address = ((CANIDT1 & 0x0F) << 2) | ((CANIDT2 & 0xC0) >> 2);
	  CANIDT1 = ((MOb_buffer[MOB_identifier].source_address & 0x3C) >> 2) | (MOb_buffer[MOB_identifier].priority << 6);
	  
	  //MOb_buffer[j].priority = ((CANIDT1 & 0xC0) >> 6);
	  
	  //message_length = (CANCDMOB & 0x0F);
	  CANCDMOB = BIT4;
	  CANCDMOB = CANCDMOB | MOb_buffer[MOB_identifier].length | BIT6;
	  
	  MOb_buffer[MOB_identifier].canbus_status = TRANSMITTING;
	  // CAN Page MOb Register
 	  canbus_status_page_hold = (MOB_identifier << 4);
	  
	  if ((CANSTMOB & BIT6) != 0x00){
	  	 allow_tx = NO;
	  	 MOb_buffer[MOB_identifier].canbus_status = FREE;
	  	 }
	  }
	}
}

void CANTX_BUFFER_CHECK(unsigned char MOB_identifier)
{
 if (MOb_buffer[MOB_identifier].canbus_status == TRANSMITTING){
	#ifdef DEBUG
	COM_ERROR_LED_ON;
	#endif
	CANPAGE = (MOB_identifier << 4) & 0xF0;
	if ((CANSTMOB & BIT6) != 0x00){
	  #ifdef DEBUG
	  COM_ERROR_LED_OFF;
	  #endif
	  allow_tx = NO;
	  MOb_buffer[MOB_identifier].canbus_status = FREE;
	  }
	}
}

/*************************************************/
void CAN_FUNCTIONS(void)
{
 
 unsigned char i;
 
 i = 0;
 while (i<NO_MOb_buffers){
   WDR();
   CANTX_BUFFER_CHECK(i);
   }
	   
 CAN_TX_TIMER();
 PARAMETER_UPDATE();
		
 if (reboot_device){
	while(1)
	 NOP();
	}
}
			
	