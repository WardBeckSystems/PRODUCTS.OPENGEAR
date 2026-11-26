//#include <aioCAN128v.h>
#include <ioCAN128v.h>
#include <macros.h>
#include "upgrade.h"

unsigned char upgrade_state = INITIAL;
unsigned char Bootloader_MOb_buffer_free;
CanBuffer Bootloader_MOb_buffer[NO_MOb_buffers];
unsigned char bootloader_CANTX_allowed = NO, bootloader_reboot_device = NO;
unsigned char bootloader_mod_address, bootloader_message_type_response;
unsigned char bootloader_destination_address, bootloader_flags;
unsigned char bootloader_completed_CAN_tx, bootloader_message_type;
unsigned char bootloader_length, bootloader_rx_pointer_index, bootloader_init = 0;
unsigned char bootloader_mode = NO;

MultiFrameMessage Response_Upgrade;
MultiFrameMessage Receive_Upgrade;
char Receive_Upgrade_Message[40];
char Response_Upgrade_Message[40];
UpgradeBuffer Upgrade;

MultiFrameMessage Response_Upgrade_Data;
MultiFrameMessage Receive_Upgrade_Data;
char Receive_Upgrade_Data_Message[260];
char Response_Upgrade_Data_Message[260];

void canmsg_start_upgrade(unsigned char MOB_number);
void canmsg_upgrade_page(unsigned char MOB_number);
void canmsg_verify_upgrade(void);
void canmsg_reboot(void);

void UPGRADE_main(void);
void BOOTLOADER_RESPONSE_SETUP(unsigned char MOB_identifier);
void BOOTLOADER_CANReset(void);
int BOOTLOADER_getMessageCrc(char* data, int length, int crc);
void BOOTLOADER_CANinit(void);
void BOOTLOADER_CAN_TX(unsigned char MOB_identifier);
void BOOTLOADER_CAN_RX(void);
MultiFrameMessage Bootloader_MultiFrameMessageReception(MultiFrameMessage MessageTemp, 
		 char *message_buffer, unsigned char flags, unsigned MOB_index,
		 unsigned int buffer_size);

/** Compute the CRC for a byte - private inline version */
#define updateCrc(data, crc) (((crc >> 8) & 0xff) ^ crcTable [(crc ^ data) & 0xff])

// Table used for computing the CRC
extern const int crcTable[];

//#pragma text:bootloader
/***********************************************************/
void UPGRADE_main(void)
{
 //BOOTLOADER_CAN_RX();
 //BOOTLOADER_CANReset();
 //BOOTLOADER_CANinit();
 BOOTLOADER_CAN_TX(MOB_buffer_free);
   	
 while(1){
   WDR();
   //BOOTLOADER_CAN_RX();
   }
}
/***********************************************************************/
void BOOTLOADER_CANReset(void)
{
 unsigned char i = 0, j = 0;
 
 while (i < 4){   //RX MObs (First Frame of Messages)
     WDR();
	 // CAN Page MOb Register
 	 CANPAGE = (0x00 | (i << 4));
 	 // CAN MOb Status Register
 	 CANSTMOB = 0x00;
 	 // CAN MOb Control and DLC Register
 	 CANCDMOB = 0x98;
	 
	 Bootloader_MOb_buffer[i].length = 6;
	 Bootloader_MOb_buffer[i].flags = 2;
	 Bootloader_MOb_buffer[i].message_type = 0x10;
	 Bootloader_MOb_buffer[i].destination_address = bootloader_mod_address;
	 Bootloader_MOb_buffer[i].source_address = GEAR_CONTROLLER;
	 Bootloader_MOb_buffer[i].priority = 0x00;
	 Bootloader_MOb_buffer[i].canbus_status = FREE;
	 
	 // CAN Identifier Tag Registers
 	 CANIDT2 = Bootloader_MOb_buffer[i].destination_address;
	 CANIDT4 = Bootloader_MOb_buffer[i].flags << 3;
	  	 
 	 // CAN Identifier Mask Registers
 	 //CANIDM4 = 0xFC;
	 CANIDM4 = 0x00;
	 CANIDM3 = 0x00;
 	 CANIDM2 = 0x3F;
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
	 //i = LAST_TRANSMIT_MOB_NUMBER;
	 }
 
 while (i <= LAST_TRANSMIT_MOB_NUMBER){  //TX MObs
 	 WDR();
	 // CAN Page MOb Register
 	 CANPAGE = (0x00 | (i << 4));
 	 // CAN MOb Status Register
 	 CANSTMOB = 0x00;
 	 // CAN MOb Control and DLC Register
 	 CANCDMOB = 0x56;
 	  
	 Bootloader_MOb_buffer[i].length = 6;
	 Bootloader_MOb_buffer[i].flags = 3;
	 Bootloader_MOb_buffer[i].message_type = 0x10;
	 Bootloader_MOb_buffer[i].destination_address = GEAR_CONTROLLER;
	 Bootloader_MOb_buffer[i].source_address = bootloader_mod_address;
	 Bootloader_MOb_buffer[i].priority = 0x00;
	 Bootloader_MOb_buffer[i].canbus_status = FREE;
	 //canbus_status_buffer[i] = FREE;
	 
	 // CAN Identifier Tag Registers
 	 //Bootloader_MOb_buffer[j].flags = ((CANIDT4 & 0xF8) >> 3);
	 CANIDT4 = (Bootloader_MOb_buffer[i].flags << 3);
	  
	 //Bootloader_MOb_buffer[j].message_type = CANIDT3;
	 CANIDT3 = Bootloader_MOb_buffer[i].message_type;
	  
	 //Bootloader_MOb_buffer[j].destination_address = (CANIDT2 & 0x3F);
	 CANIDT2 = Bootloader_MOb_buffer[i].destination_address | ((Bootloader_MOb_buffer[i].source_address & 0x03) << 6);
	  
	 //Bootloader_MOb_buffer[j].source_address = ((CANIDT1 & 0x0F) << 2) | ((CANIDT2 & 0xC0) >> 2);
	 CANIDT1 = ((Bootloader_MOb_buffer[i].source_address & 0x3C) >> 2) | (Bootloader_MOb_buffer[i].priority << 6);
	  	 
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

  while (i == (NO_Bootloader_MOb_buffers-1)){  //RX MObs
 	 WDR();
	 // CAN Page MOb Register
 	 CANPAGE = (0x00 | (i << 4));
 	 // CAN MOb Status Register
 	 CANSTMOB = 0x00;
 	 // CAN MOb Control and DLC Register
 	 CANCDMOB = 0x98;
 	 
	 Bootloader_MOb_buffer[i].length = 6;
	 Bootloader_MOb_buffer[i].flags = 1;
	 Bootloader_MOb_buffer[i].message_type = 0x10;
	 //Bootloader_MOb_buffer[i].destination_address = mod_address;
	 Bootloader_MOb_buffer[i].destination_address = CANADDR_BCAST;
	 Bootloader_MOb_buffer[i].source_address = GEAR_CONTROLLER;
	 Bootloader_MOb_buffer[i].priority = 0x00;
	 Bootloader_MOb_buffer[i].canbus_status = FREE;
	 //canbus_status_buffer[i] = FREE;
	 
	 // CAN Identifier Tag Registers
 	 CANIDT2 = Bootloader_MOb_buffer[i].destination_address;
	 CANIDT4 = Bootloader_MOb_buffer[i].flags << 3;
	 	 
 	 // CAN Identifier Mask Registers
 	 CANIDM4 = 0x00;
 	 CANIDM3 = 0x00;
 	 CANIDM2 = 0x3F;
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
/***********************************************************************/
void BOOTLOADER_CANinit(void)
{
 CANPAGE = 0x00;
 
 // CAN Time Stamp Registers
 CANSTMH = 0x00;
 CANSTML = 0x00;
 // CAN Highest Priority MOb Register
 CANHPMOB = 0x00;
 // CAN General Control Register
 CANGCON = 0x02;  // NON-LISTENING MODE
 // CAN General Status Register
 CANGSTA = 0x04;
 // CAN General Interrupt Table
 CANGIT = 0x00;	//pg 253
 // CAN General Interrupt Enable Register
 //CANGIE = BIT7 | BIT6 | BIT5 | BIT3 | BIT2 | BIT1; //pg 253
 CANGIE = 0;  // NO INTERRUPTS;
 // CAN bitrate = 1 Mbps for a 8.000 MHz clock
 CANBT1 = 0x00;
 CANBT2 = 0x04;
 CANBT3 = 0x12;
 
}
/***********************************************************************/
int BOOTLOADER_getMessageCrc(char* data, int length, int crc)
{
 int ix;
 char temp;
 
 for (ix = 0; ix < length; ix++){
 	 crc = updateCrc(data[ix], crc);
	 temp = data[ix];
	 }
 return crc;
}
/***********************************************************************/
void BOOTLOADER_CAN_RX(void)
{
/* if (bootloader_init == YES){
    bootloader_init = NO;
	BOOTLOADER_RESPONSE_SETUP(0);
	}
 else if ((CANSTMOB & BIT5) != 0){
   if ((CANSIT2 & BIT0) == BIT0){	// MOb0 interrupt (SIT0=1)
   	  CANPAGE = (0x00 << 4);		// select MOb0
   	  if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	  	 //CANRX(0);
	 	 BOOTLOADER_RESPONSE_SETUP(0);
	 	 CANSTMOB = 0x00;   			// reset MOb0 status
	 	 CANCDMOB = 0x98;			// reception enable
	 	 }
	  }
   
  if ((CANSIT2 & BIT1) == BIT1){	// MOb1 interrupt (SIT1=1)
 	  CANPAGE = (0x01 << 4);		// select MOb1
	  if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	   	 BOOTLOADER_RESPONSE_SETUP(1);
	  	 CANSTMOB = 0x00;   			// reset MOb1 status
	  	 CANCDMOB = 0x98;			// reception enable
	  	 }
      }
  
  if ((CANSIT2 & BIT2) == BIT2){	// MOb2 interrupt (SIT2=1)
 	  CANPAGE = (0x02 << 4);		// select MOb2
	  if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	   	 BOOTLOADER_RESPONSE_SETUP(2);
	  	 CANSTMOB = 0x00;   			// reset MOb2 status
	  	 CANCDMOB = 0x98;			// reception enable
	  	 }
	  }
  
  if ((CANSIT2 & BIT3) == BIT3){	// MOb3 interrupt (SIT3=1)
 	  CANPAGE = (0x03 << 4);		// select MOb3
	  if ((CANSTMOB & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0)) == 0){
	   	 BOOTLOADER_RESPONSE_SETUP(3);
	  	 CANSTMOB = 0x00;   			// reset MOb3 status
	  	 CANCDMOB = 0x98;			// reception enable
	  	 }
      }
  
     
 if (bootloader_CANTX_allowed){
 	bootloader_CANTX_allowed = NO;
	BOOTLOADER_CAN_TX(LAST_TRANSMIT_MOB_NUMBER);
   	}
 }*/
}
/***********************************************************************/
void BOOTLOADER_RESPONSE_SETUP(unsigned char MOB_identifier)
{
 unsigned char message_length = 0;
 unsigned char i = 0;
 unsigned char flag;
 
 message_length = (CANCDMOB & 0x0F);
 MOb_buffer[MOB_identifier].destination_address = (CANIDT2 & 0x3F);
  	 
 if ((message_length != 0) && (MOb_buffer[MOB_identifier].destination_address == bootloader_mod_address)){
  	 //can_data_rx++;
 
	 bootloader_completed_CAN_tx = NO; //allow_tx = YES;

	 	 
	 //COM_ERROR_LED_OFF;
	 //command_response = YES;
	 //COM_ACTIVITY_LED_ON;
		 
	 MOb_buffer[MOB_identifier].length = message_length;
	  
  	 MOb_buffer[MOB_identifier].flags = ((CANIDT4 & 0xF8) >> 3);
  	 MOb_buffer[MOB_identifier].message_type = CANIDT3;
  	 MOb_buffer[MOB_identifier].destination_address = (CANIDT2 & 0x3F);
  	 MOb_buffer[MOB_identifier].source_address = ((CANIDT1 & 0x0F) << 2) | ((CANIDT2 & 0xC0) >> 6);
	 MOb_buffer[MOB_identifier].priority = ((CANIDT1 & 0xC0) >> 6);
	 	 
	 bootloader_destination_address = MOb_buffer[MOB_identifier].source_address;
	 bootloader_message_type = MOb_buffer[MOB_identifier].message_type;
	 bootloader_flags = MOb_buffer[MOB_identifier].flags;
	 
/*	 message_test_buffer.message_buffer[message_index] = message_type;
	 message_test_buffer.message_flag[message_index] = flag;
	 message_test_buffer.MOB_test_buffer[message_index] = MOB_identifier;
	 message_test_buffer.MOB_read_buffer[message_index] = destination_address;
	 	 
	 //if (message_index < sizeof(message_test_buffer.message_buffer)-1)
	 if (message_index < 99)
	 	message_index++;
	 else
	 	 message_index = 0;*/
	 	 
  	 for (i = 0; i < BUFFER_SIZE; i++){
	   	  WDR();
		  MOb_buffer[MOB_identifier].buffer[i] = 0x00;
		  }
	 for (i = 0; i < message_length; i++){
	   	  WDR();
		  CANPAGE = (CANPAGE | i);
		  MOb_buffer[MOB_identifier].buffer[i] = CANMSG;
		  }
 	 
	 //if (MOb_buffer[MOB_identifier].flags == 3)
	 //	rx_pointer_index = 0;
		
	 //DASHBOARD_RESPONSE_SETUP(MOB_identifier);
	 if (bootloader_message_type == CANMSG_START_UPGRADE){
	    canmsg_start_upgrade(MOB_identifier);
	 	}
	 else if (bootloader_message_type == CANMSG_UPGRADE_PAGE){
	    canmsg_upgrade_page(MOB_identifier);
	 	}
	 else if (bootloader_message_type == CANMSG_VERIFY_UPGRADE){
	    canmsg_verify_upgrade();
		}
	 else if (bootloader_message_type == CANMSG_REBOOT){
	    canmsg_reboot();
		}
	 else{
	    canmsg_reboot();
		}
	 }

}
/***********************************************************************/
void BOOTLOADER_CAN_TX(unsigned char MOB_identifier)
{
 unsigned char message_length = 6;
 unsigned char i = 0, j = NO_TX_MObs;

 if (MOb_buffer[MOB_identifier].canbus_status == FREE){
 	if (bootloader_completed_CAN_tx == NO){  //if (allow_tx == YES){
 	 
	 WDR();
	 
	 MOb_buffer[MOB_identifier].length = bootloader_length;
	 MOb_buffer[MOB_identifier].flags = bootloader_flags;
	 MOb_buffer[MOB_identifier].message_type = bootloader_message_type_response;
	 MOb_buffer[MOB_identifier].destination_address = bootloader_destination_address;
	 //MOb_buffer[MOB_identifier].destination_address = CANADDR_TRAP;
	 MOb_buffer[MOB_identifier].source_address = bootloader_mod_address;
	 MOb_buffer[MOB_identifier].priority = 0x00;
	 MOb_buffer[MOB_identifier].canbus_status = TRANSMITTING;
	 
	  // CAN Page MOb Register
 	  CANPAGE = (MOB_identifier << 4);
	 
   	  for (i = 0; i < bootloader_length; i++){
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
	  
	  if ((CANSTMOB & BIT6) != 0x00){
	  	 bootloader_completed_CAN_tx = YES; //allow_tx = NO;
	  	 MOb_buffer[MOB_identifier].canbus_status = FREE;
	  	 }
	  }
	}
}
/***********************************************************************/
void canmsg_start_upgrade(unsigned char MOB_number)
{
 
 unsigned int temp;
 unsigned int i, j, index = 0;
 unsigned int message_crc = 0;
 
 bootloader_message_type_response = (CANMSG_RESPONSE | bootloader_message_type);
 bootloader_length = 1;
 // return code
 //frame_count = 0;
		 
 MOb_buffer[Bootloader_MOb_buffer_free].buffer[0] = CANRESP_OK; 
		 
 if (MOb_buffer[MOB_number].flags == 0x02){
 	index = 0;
	while (index < sizeof(Receive_Upgrade_Message)){
	 	*(Receive_Upgrade_Message+index) = 0;
		index++;
		} 
				 
	Receive_Upgrade = Bootloader_MultiFrameMessageReception(Receive_Upgrade, Receive_Upgrade_Message, MOb_buffer[MOB_number].flags, MOB_number, sizeof(Receive_Upgrade_Message));
	//Last_Fragmented_Frame_MOB_Number = LAST_FRAGMENTED_FRAME_MOB_NUMBER;
	//CANreset();
					 
	}
			
 else{
	Receive_Upgrade = Bootloader_MultiFrameMessageReception(Receive_Upgrade, Receive_Upgrade_Message, MOb_buffer[MOB_number].flags, MOB_number, MOb_buffer[MOB_number].length);
	if (MOb_buffer[MOB_number].flags == 1){
			      
		//length_test_buffer[length_index] = Receive_Upgrade.received_length;
	 	//if (length_index < sizeof(length_test_buffer))
	 	//	 length_index++;
	 	//else
	 	//	  length_index = 0;
	    bootloader_CANTX_allowed = YES;
				  
		if (Receive_Upgrade.received_length != Receive_Upgrade.length){
		  	 MOb_buffer[Bootloader_MOb_buffer_free].buffer[0] = CAN_INVALID_LENGTH;
			 //Last_Fragmented_Frame_MOB_Number = LAST_FRAGMENTED_FRAME_MOB_NUMBER;
			 //CANreset();
			 bootloader_reboot_device = YES;
			 }
		else{
		   message_crc = BOOTLOADER_getMessageCrc(Receive_Upgrade_Message, Receive_Upgrade.length, 0);
  		   if (message_crc == Receive_Upgrade.CRC){
		 	 Response_Upgrade.CRC = Receive_Upgrade.CRC;
			 Response_Upgrade.length = Receive_Upgrade.length;
			 
			 index = 0;
			 while (index < sizeof(Receive_Upgrade_Message)){
			 	*(Response_Upgrade_Message+index) = *(Receive_Upgrade_Message+index);
				index++;
				} 
					 
			 index = 0;
			 while (index < 16){
			 	*(Upgrade.Product_Name+index) = *(Response_Upgrade_Message+index);
				index++;
				} 
					 
			 Upgrade.type = Response_Upgrade_Message[16];
				 
			 Upgrade.revision[0] = Response_Upgrade_Message[18];
			 Upgrade.revision[1] = Response_Upgrade_Message[19];
					 
			 Upgrade.compatibility = Response_Upgrade_Message[20];
			 Upgrade.compatibility = (Upgrade.compatibility << 8) | Response_Upgrade_Message[21];
			 Upgrade.compatibility = (Upgrade.compatibility << 8) | Response_Upgrade_Message[22];
			 Upgrade.compatibility = (Upgrade.compatibility << 8) | Response_Upgrade_Message[23];
					 					 
			 Upgrade.date = Response_Upgrade_Message[24];
			 Upgrade.date = (Upgrade.date << 8) | Response_Upgrade_Message[25];
			 Upgrade.date = (Upgrade.date << 8) | Response_Upgrade_Message[26];
			 Upgrade.date = (Upgrade.date << 8) | Response_Upgrade_Message[27];
					 
			 Upgrade.length = Response_Upgrade_Message[28];
			 Upgrade.length = (Upgrade.length << 8) | Response_Upgrade_Message[29];
			 Upgrade.length = (Upgrade.length << 8) | Response_Upgrade_Message[30];
			 Upgrade.length = (Upgrade.length << 8) | Response_Upgrade_Message[31];
					 
			 Upgrade.target = Response_Upgrade_Message[32];
			 Upgrade.target = (Upgrade.target << 8) | Response_Upgrade_Message[33];
			 Upgrade.target = (Upgrade.target << 8) | Response_Upgrade_Message[34];
			 Upgrade.target = (Upgrade.target << 8) | Response_Upgrade_Message[35];
					 
			 Upgrade.CRC = Response_Upgrade_Message[36];
			 Upgrade.CRC = Upgrade.CRC << 8;
			 Upgrade.CRC = Upgrade.CRC | Response_Upgrade_Message[37];
					 
			 Upgrade.HCRC = Response_Upgrade_Message[38];
			 Upgrade.HCRC = Upgrade.HCRC << 8;
			 Upgrade.HCRC = Upgrade.HCRC | Response_Upgrade_Message[39];
					 
			 Upgrade.page[1] = 0;
			 Upgrade.page[0] = 0;
					 
			 //Last_Fragmented_Frame_MOB_Number = UPGRADE_LAST_FRAGMENT_FRAME_MOB_NUMBER;
			 //Upgrade_CANreset();
			 //CANreset();
					 
			 bootloader_length = 3;
			 //frame_count = 0;  // reset count
			 // return code
			 if (upgrade_state == INITIAL){
			 	MOb_buffer[Bootloader_MOb_buffer_free].buffer[0] = CAN_UPGRADE_WAIT; 
			 	MOb_buffer[Bootloader_MOb_buffer_free].buffer[1] = 0x07; 
			 	MOb_buffer[Bootloader_MOb_buffer_free].buffer[2] = 0xD0; 
			 	upgrade_state = WAIT;
			 	}
			 else if (upgrade_state == WAIT){
			 	bootloader_length = 1;
			 	MOb_buffer[Bootloader_MOb_buffer_free].buffer[0] = CANRESP_OK; 
			 	upgrade_state = START;
			 	}
			 } 
		   else{
		  	 //OID_check1 = 0;
	   	  	 //OID_check0 = 0;
		  	 //frame_tx = NO;
		  	 //ERROR_LED_ON;
			 bootloader_length = 1;
			 //frame_count = 0;  // reset count
			 // return code
			 MOb_buffer[Bootloader_MOb_buffer_free].buffer[0] = CANRESP_PARAM_BADVAL; 
				 
			 //Last_Fragmented_Frame_MOB_Number = LAST_FRAGMENTED_FRAME_MOB_NUMBER;
			 //CANreset();
					  	 
			 }
			}
		  }
	 }
		 
}
/****************************************************************************/
void canmsg_upgrade_page(unsigned char MOB_number)
{
 unsigned int temp;
 unsigned int i, j, index = 0;
 unsigned int message_crc = 0;
 
 if (MOb_buffer[MOB_number].flags == 0x02){
 	index = 0;
	while (index < sizeof(Receive_Upgrade_Data_Message)){
	 	WDR();
		*(Receive_Upgrade_Data_Message+index) = 0;
		index++;
		} 
					 
	Receive_Upgrade_Data = Bootloader_MultiFrameMessageReception(Receive_Upgrade_Data, Receive_Upgrade_Data_Message, MOb_buffer[MOB_number].flags, MOB_number, MOb_buffer[MOB_number].length);
	}
	
 else{
   Receive_Upgrade_Data = Bootloader_MultiFrameMessageReception(Receive_Upgrade_Data, Receive_Upgrade_Data_Message, MOb_buffer[MOB_number].flags, MOB_number, MOb_buffer[MOB_number].length);
   if (MOb_buffer[MOB_number].flags == 1){
			      
  //length_test_buffer[length_index] = Receive_Upgrade_Data.received_length;
  //page_buffer[length_index] = Receive_Upgrade_Data_Message[3];
			  
/* if (length_index < (sizeof(length_test_buffer)/2))
	 length_index++;
  else
 	  length_index = 0;
*/	        	  
  i = 4;
  j = 0;
  while (i < (sizeof(Receive_Upgrade_Data_Message))){
	  *(Response_Upgrade_Data_Message+j) = *(Receive_Upgrade_Data_Message+i);
	  i++;
	  j++;
	  }
					       
  if (Receive_Upgrade_Data.received_length != Receive_Upgrade_Data.length){
  	 bootloader_message_type_response = (CANMSG_RESPONSE | bootloader_message_type);
	 MOb_buffer[Bootloader_MOb_buffer_free].buffer[0] = CAN_INVALID_LENGTH;
	 bootloader_length = 1;
	 //MOb_buffer[Bootloader_MOb_buffer_free].buffer[1] = 0; 
	 //MOb_buffer[Bootloader_MOb_buffer_free].buffer[2] = 0; 
	 //length = 1;
	 //Last_Fragmented_Frame_MOB_Number = LAST_FRAGMENTED_FRAME_MOB_NUMBER;
	 //CANreset();
	 upgrade_state = INITIAL;
	 bootloader_reboot_device = YES;
	 //asm("jmp _main");
	 }
  else{
     message_crc = BOOTLOADER_getMessageCrc(Receive_Upgrade_Data_Message, Receive_Upgrade_Data.length, 0);
   	 if (message_crc == Receive_Upgrade_Data.CRC){
  	  	if (Upgrade.type == Receive_Upgrade_Data_Message[1]){
	 	   bootloader_message_type_response = (CANMSG_RESPONSE | bootloader_message_type);
		   bootloader_length = 4;
		   // return code
		   //frame_count = 0;
	 		   
		   Upgrade.page[0] = Receive_Upgrade_Data_Message[2];
		   Upgrade.page[1] = Receive_Upgrade_Data_Message[3];
						   						   
		   MOb_buffer[Bootloader_MOb_buffer_free].buffer[0] = CANRESP_OK; 
		   MOb_buffer[Bootloader_MOb_buffer_free].buffer[1] = Upgrade.type; 
		   MOb_buffer[Bootloader_MOb_buffer_free].buffer[2] = Upgrade.page[0]; 
		   MOb_buffer[Bootloader_MOb_buffer_free].buffer[3] = Upgrade.page[1]; 
					 	 	
	 	   i = 4;
		   j = 0;
		   while (i < (sizeof(Receive_Upgrade_Data_Message))){
	 		  *(Response_Upgrade_Data_Message+j) = *(Receive_Upgrade_Data_Message+i);
			  i++;
			  j++;
			  }
	       }
					     
		 //Last_Fragmented_Frame_MOB_Number = LAST_FRAGMENTED_FRAME_MOB_NUMBER;
	 	 //CANreset();
	  	 } 
      else{
  	     //OID_check1 = 0;
  	 	 //OID_check0 = 0;
  	 	 //frame_tx = NO;
  	 	 //ERROR_LED_ON;
	 	 bootloader_length = 4;
	 	 //frame_count = 0;  // reset count
	 	 // return code
	 	 MOb_buffer[Bootloader_MOb_buffer_free].buffer[0] = CAN_INVALID_STATE; 
	 	 MOb_buffer[Bootloader_MOb_buffer_free].buffer[1] = Upgrade.type; 
	 	 MOb_buffer[Bootloader_MOb_buffer_free].buffer[2] = Upgrade.page[0]; 
	 	 MOb_buffer[Bootloader_MOb_buffer_free].buffer[3] = Upgrade.page[1]; 
						 
		 //Last_Fragmented_Frame_MOB_Number = LAST_FRAGMENTED_FRAME_MOB_NUMBER;
	 	 //CANreset();
					  	 
	 	 }
	  }
  }
 }
}
/****************************************************************************/
void canmsg_verify_upgrade(void)
{
 unsigned int temp;
 unsigned int i, j, index = 0;
 unsigned int message_crc = 0;
 	
 bootloader_message_type_response = (CANMSG_RESPONSE | bootloader_message_type);
 bootloader_length = 2;
 //frame_count = 0;  // reset count
 // return code
 MOb_buffer[Bootloader_MOb_buffer_free].buffer[0] = CANRESP_OK;
 MOb_buffer[Bootloader_MOb_buffer_free].buffer[1] = Upgrade.type;
}
/****************************************************************************/
void canmsg_reboot(void)
{
 while(1)
  CLI();
}
/****************************************************************************/
MultiFrameMessage Bootloader_MultiFrameMessageReception(MultiFrameMessage MessageTemp, 
		 char *message_buffer, unsigned char flags, unsigned MOB_index,
		 unsigned int buffer_size)
{
 	
	unsigned char last_frame_data, no_of_frames;
    unsigned int temp;
	
 	no_of_frames = ((MessageTemp.length + 4)/BYTES_IN_FRAME);
    last_frame_data = (((no_of_frames)*BYTES_IN_FRAME)+4) - MessageTemp.length;
		
	//if ((rx_pointer_index <= MessageTemp.length) && (rx_pointer_index < buffer_size)){
	 if (flags == 2){
	   	COM_ACTIVITY_LED_ON;
		//fragmented_frame = YES;
		bootloader_rx_pointer_index = 0;
		MessageTemp.message_error = NO;
		// message_length
		MessageTemp.length = MOb_buffer[MOB_index].buffer[0]; 
		MessageTemp.length = (MessageTemp.length << 8);  
		MessageTemp.length = MessageTemp.length | MOb_buffer[MOB_index].buffer[1];
		// message CRC
		MessageTemp.CRC = MOb_buffer[MOB_index].buffer[2];  
		MessageTemp.CRC = (MessageTemp.CRC << 8);  
		MessageTemp.CRC = MessageTemp.CRC | MOb_buffer[MOB_index].buffer[3];
		// return code
		*(message_buffer+0+bootloader_rx_pointer_index) = MOb_buffer[MOB_index].buffer[4];
		*(message_buffer+1+bootloader_rx_pointer_index) = MOb_buffer[MOB_index].buffer[5];
		*(message_buffer+2+bootloader_rx_pointer_index) = MOb_buffer[MOB_index].buffer[6];
		*(message_buffer+3+bootloader_rx_pointer_index) = MOb_buffer[MOB_index].buffer[7];
		bootloader_rx_pointer_index = 4;
		}
	 else if (flags == 0){
	   	*(message_buffer+bootloader_rx_pointer_index+0) = MOb_buffer[MOB_index].buffer[0]; 
		*(message_buffer+bootloader_rx_pointer_index+1) = MOb_buffer[MOB_index].buffer[1]; 
		*(message_buffer+bootloader_rx_pointer_index+2) = MOb_buffer[MOB_index].buffer[2]; 
		*(message_buffer+bootloader_rx_pointer_index+3) = MOb_buffer[MOB_index].buffer[3]; 
		*(message_buffer+bootloader_rx_pointer_index+4) = MOb_buffer[MOB_index].buffer[4]; 
		*(message_buffer+bootloader_rx_pointer_index+5) = MOb_buffer[MOB_index].buffer[5]; 
		*(message_buffer+bootloader_rx_pointer_index+6) = MOb_buffer[MOB_index].buffer[6]; 
		*(message_buffer+bootloader_rx_pointer_index+7) = MOb_buffer[MOB_index].buffer[7]; 
		bootloader_rx_pointer_index = bootloader_rx_pointer_index + 8;
		//if ((MessageTemp.length - bootloader_rx_pointer_index) < (last_frame_data+1))
		//   permit_last_frame = YES;
		//else
		//   permit_last_frame = NO;
		   
		}
    else if (flags == 1){
		//fragmented_frame = NO;
		*(message_buffer+bootloader_rx_pointer_index+0) = MOb_buffer[MOB_index].buffer[0]; 
		*(message_buffer+bootloader_rx_pointer_index+1) = MOb_buffer[MOB_index].buffer[1]; 
		*(message_buffer+bootloader_rx_pointer_index+2) = MOb_buffer[MOB_index].buffer[2]; 
		*(message_buffer+bootloader_rx_pointer_index+3) = MOb_buffer[MOB_index].buffer[3]; 
		*(message_buffer+bootloader_rx_pointer_index+4) = MOb_buffer[MOB_index].buffer[4]; 
		*(message_buffer+bootloader_rx_pointer_index+5) = MOb_buffer[MOB_index].buffer[5]; 
		*(message_buffer+bootloader_rx_pointer_index+6) = MOb_buffer[MOB_index].buffer[6]; 
		*(message_buffer+bootloader_rx_pointer_index+7) = MOb_buffer[MOB_index].buffer[7]; 
		//if (bootloader_rx_pointer_index == 256)
		//bootloader_rx_pointer_index = bootloader_rx_pointer_index + last_frame_data;
		bootloader_rx_pointer_index = bootloader_rx_pointer_index + buffer_size;
				   
   		if (bootloader_rx_pointer_index != MessageTemp.length){
		   MessageTemp.message_error = YES;
		   }
		MessageTemp.received_length = bootloader_rx_pointer_index;
		//bootloader_rx_pointer_index = 0;
   		COM_ACTIVITY_LED_OFF;
   		}
	 //}
	//else{
	// bootloader_rx_pointer_index = 0;
	// }
	  
  return MessageTemp;
}
/****************************************************************************
void BOOTLOADER_FUNCTIONS(void)
{
 if (reboot_device){
	while(1){
	 CLI(); //disable all interrupts
	 }
	}
}

/****************************************************************************/	
//#pragma text:text
