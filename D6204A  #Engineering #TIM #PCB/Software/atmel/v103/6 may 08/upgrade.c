//#include <aioCAN128v.h>
#include <ioCAN128v.h>
#include <macros.h>
#include "upgrade.h"

unsigned char upgrade_state = INITIAL;
		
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

/** Compute the CRC for a byte - private inline version */
#define Bootloader_updateCrc(data, crc) (((crc >> 8) & 0xff) ^ crcTable [(crc ^ data) & 0xff])

//#pragma text:bootloader
/***********************************************************
void UPGRADE_main(void)
{
 while(1){
   CLI();
   //Upgrade_CANRX_isr();
   Upgrade_reboot_device = YES;
   Bootloader_Reboot();
   }
}
/***********************************************************************/
void canmsg_start_upgrade(unsigned char MOB_number)
{
 
 unsigned int temp;
 unsigned int i, j, index = 0;
 unsigned int message_crc = 0;
 
 message_type_response = (CANMSG_RESPONSE | message_type);
 length = 1;
 // return code
 frame_count = 0;
		 
 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_OK; 
		 
 if (MOb_buffer[MOB_number].flags == 0x02){
 	index = 0;
	while (index < sizeof(Receive_Upgrade_Message)){
	 	*(Receive_Upgrade_Message+index) = 0;
		index++;
		} 
				 
	Receive_Upgrade = MultiFrameMessageReception(Receive_Upgrade, Receive_Upgrade_Message, MOb_buffer[MOB_number].flags, MOB_number, sizeof(Receive_Upgrade_Message));
	//Last_Fragmented_Frame_MOB_Number = LAST_FRAGMENTED_FRAME_MOB_NUMBER;
	//CANreset();
					 
	}
			
 else{
	Receive_Upgrade = MultiFrameMessageReception(Receive_Upgrade, Receive_Upgrade_Message, MOb_buffer[MOB_number].flags, MOB_number, MOb_buffer[MOB_number].length);
	if (MOb_buffer[MOB_number].flags == 1){
			      
		//length_test_buffer[length_index] = Receive_Upgrade.received_length;
	 	//if (length_index < sizeof(length_test_buffer))
	 	//	 length_index++;
	 	//else
	 	//	  length_index = 0;
	        
				  
		if (Receive_Upgrade.received_length != Receive_Upgrade.length){
		  	 MOb_buffer[MOB_buffer_free].buffer[0] = CAN_INVALID_LENGTH;
			 //Last_Fragmented_Frame_MOB_Number = LAST_FRAGMENTED_FRAME_MOB_NUMBER;
			 //CANreset();
			 reboot_device = YES;
			 }
		else{
		   message_crc = getMessageCrc1(Receive_Upgrade_Message, Receive_Upgrade.length, 0);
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
					 
			 length = 3;
			 frame_count = 0;  // reset count
			 // return code
			 if (upgrade_state == INITIAL){
			 	MOb_buffer[MOB_buffer_free].buffer[0] = CAN_UPGRADE_WAIT; 
			 	MOb_buffer[MOB_buffer_free].buffer[1] = 0x07; 
			 	MOb_buffer[MOB_buffer_free].buffer[2] = 0xD0; 
			 	upgrade_state = WAIT;
			 	}
			 else if (upgrade_state == WAIT){
			 	length = 1;
			 	MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_OK; 
			 	upgrade_state = START;
			 	}
			 } 
		   else{
		  	 //OID_check1 = 0;
	   	  	 //OID_check0 = 0;
		  	 //frame_tx = NO;
		  	 //ERROR_LED_ON;
			 length = 1;
			 frame_count = 0;  // reset count
			 // return code
			 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_PARAM_BADVAL; 
				 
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
					 
	Receive_Upgrade_Data = MultiFrameMessageReception(Receive_Upgrade_Data, Receive_Upgrade_Data_Message, MOb_buffer[MOB_number].flags, MOB_number, MOb_buffer[MOB_number].length);
	}
	
 else{
   Receive_Upgrade_Data = MultiFrameMessageReception(Receive_Upgrade_Data, Receive_Upgrade_Data_Message, MOb_buffer[MOB_number].flags, MOB_number, MOb_buffer[MOB_number].length);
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
  	 message_type_response = (CANMSG_RESPONSE | message_type);
	 MOb_buffer[MOB_buffer_free].buffer[0] = CAN_INVALID_LENGTH;
	 length = 1;
	 //MOb_buffer[MOB_buffer_free].buffer[1] = 0; 
	 //MOb_buffer[MOB_buffer_free].buffer[2] = 0; 
	 //length = 1;
	 //Last_Fragmented_Frame_MOB_Number = LAST_FRAGMENTED_FRAME_MOB_NUMBER;
	 //CANreset();
	 upgrade_state = INITIAL;
	 reboot_device = YES;
	 //asm("jmp _main");
	 }
  else{
     message_crc = getMessageCrc1(Receive_Upgrade_Data_Message, Receive_Upgrade_Data.length, 0);
   	 if (message_crc == Receive_Upgrade_Data.CRC){
  	  	if (Upgrade.type == Receive_Upgrade_Data_Message[1]){
	 	   message_type_response = (CANMSG_RESPONSE | message_type);
		   length = 4;
		   // return code
		   frame_count = 0;
	 		   
		   Upgrade.page[0] = Receive_Upgrade_Data_Message[2];
		   Upgrade.page[1] = Receive_Upgrade_Data_Message[3];
						   						   
		   MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_OK; 
		   MOb_buffer[MOB_buffer_free].buffer[1] = Upgrade.type; 
		   MOb_buffer[MOB_buffer_free].buffer[2] = Upgrade.page[0]; 
		   MOb_buffer[MOB_buffer_free].buffer[3] = Upgrade.page[1]; 
					 	 	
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
	 	 length = 4;
	 	 frame_count = 0;  // reset count
	 	 // return code
	 	 MOb_buffer[MOB_buffer_free].buffer[0] = CAN_INVALID_STATE; 
	 	 MOb_buffer[MOB_buffer_free].buffer[1] = Upgrade.type; 
	 	 MOb_buffer[MOB_buffer_free].buffer[2] = Upgrade.page[0]; 
	 	 MOb_buffer[MOB_buffer_free].buffer[3] = Upgrade.page[1]; 
						 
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
 	
 message_type_response = (CANMSG_RESPONSE | message_type);
 length = 2;
 frame_count = 0;  // reset count
 // return code
 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_OK;
 MOb_buffer[MOB_buffer_free].buffer[1] = Upgrade.type;
}
/****************************************************************************/	
//#pragma text:text
