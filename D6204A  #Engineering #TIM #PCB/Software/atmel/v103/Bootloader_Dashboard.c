// Dashboard.c
 
#include "common.h"
#include "paramdef.h"
#include "OpenGear.h"
#include "CANmsg.h"
#include "CAN.h"
#include "Dashboard.h"


#define INITIAL			  1
#define START			  2

//#pragma data:mydata

extern unsigned char upgrade_state;
//unsigned char upgrade_state = INITIAL;

//MultiFrameMessage Response_Upgrade;
extern MultiFrameMessage Receive_Upgrade;
extern char Receive_Upgrade_Message[40];
//char Response_Upgrade_Message[40];
extern UpgradeBuffer Upgrade;

extern MultiFrameMessage Response_Upgrade_Data;
extern MultiFrameMessage Receive_Upgrade_Data;
extern char Receive_Upgrade_Data_Message[260];
extern char Response_Upgrade_Data_Message[260];
//#pragma data:data
extern MultiFrameMessage BOOTLOADER_MultiFrameMessageReception(MultiFrameMessage MessageTemp, 
		 char *message_buffer, unsigned char flags, unsigned MOB_index,
		 unsigned int buffer_size);
extern int BOOTLOADER_getMessageCrc1(char* data, int length, int crc);

//#pragma text:bootloader
/**********************************************************************/
void BOOTLOADER_DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index)
{
 unsigned int temp;
 unsigned int i, j, index = 0;
 unsigned int message_crc = 0;
 
  flags = 3;
  //frame_count = 0;
  
	if (message_type == CANMSG_REBOOT){
		 message_type_response = (CANMSG_RESPONSE | message_type);
		 length = 1;
		 // return code
		 MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; 
		 reboot_device = YES;
		 }//break;

	else if (message_type == CANMSG_START_UPGRADE){
		 EQ_LED_ON;
		 message_type_response = (CANMSG_RESPONSE | message_type);
		 length = 1;
		  
		 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_OK; 
		 
		 if (MOb_buffer[MOB_index].flags == 0x02){
		 	index = 0;
			while (index < sizeof(Receive_Upgrade_Message)){
			 	*(Receive_Upgrade_Message+index) = 0;
				index++;
				} 
					 
			Receive_Upgrade = BOOTLOADER_MultiFrameMessageReception(Receive_Upgrade, Receive_Upgrade_Message, MOb_buffer[MOB_index].flags, MOB_index, sizeof(Receive_Upgrade_Message));
			}
			
		 else{
		 	   Receive_Upgrade = BOOTLOADER_MultiFrameMessageReception(Receive_Upgrade, Receive_Upgrade_Message, MOb_buffer[MOB_index].flags, MOB_index, MOb_buffer[MOB_index].length);
		 	   if (MOb_buffer[MOB_index].flags == 1){
			      if (Receive_Upgrade.received_length != Receive_Upgrade.length){
				  	 MOb_buffer[MOB_buffer_free].buffer[0] = CAN_INVALID_LENGTH;
					 reboot_device = YES;
					 }
				  else{
				   message_crc = BOOTLOADER_getMessageCrc1(Receive_Upgrade_Message, Receive_Upgrade.length, 0);
  			   	   if (message_crc == Receive_Upgrade.CRC){
			   	  	 index = 0;
					 while (index < 16){
					 	*(Upgrade.Product_Name+index) = *(Receive_Upgrade_Message+index);
						index++;
						} 
					 
					 Upgrade.type = Receive_Upgrade_Message[16];
					 
					 Upgrade.revision[0] = Receive_Upgrade_Message[18];
					 Upgrade.revision[1] = Receive_Upgrade_Message[19];
					 
					 Upgrade.compatibility = Receive_Upgrade_Message[20];
					 Upgrade.compatibility = (Upgrade.compatibility << 8) | Receive_Upgrade_Message[21];
					 Upgrade.compatibility = (Upgrade.compatibility << 8) | Receive_Upgrade_Message[22];
					 Upgrade.compatibility = (Upgrade.compatibility << 8) | Receive_Upgrade_Message[23];
					 					 
					 Upgrade.date = Receive_Upgrade_Message[24];
					 Upgrade.date = (Upgrade.date << 8) | Receive_Upgrade_Message[25];
					 Upgrade.date = (Upgrade.date << 8) | Receive_Upgrade_Message[26];
					 Upgrade.date = (Upgrade.date << 8) | Receive_Upgrade_Message[27];
					 
					 Upgrade.length = Receive_Upgrade_Message[28];
					 Upgrade.length = (Upgrade.length << 8) | Receive_Upgrade_Message[29];
					 Upgrade.length = (Upgrade.length << 8) | Receive_Upgrade_Message[30];
					 Upgrade.length = (Upgrade.length << 8) | Receive_Upgrade_Message[31];
					 
					 Upgrade.target = Receive_Upgrade_Message[32];
					 Upgrade.target = (Upgrade.target << 8) | Receive_Upgrade_Message[33];
					 Upgrade.target = (Upgrade.target << 8) | Receive_Upgrade_Message[34];
					 Upgrade.target = (Upgrade.target << 8) | Receive_Upgrade_Message[35];
					 
					 Upgrade.CRC = Receive_Upgrade_Message[36];
					 Upgrade.CRC = Upgrade.CRC << 8;
					 Upgrade.CRC = Upgrade.CRC | Receive_Upgrade_Message[37];
					 
					 Upgrade.HCRC = Receive_Upgrade_Message[38];
					 Upgrade.HCRC = Upgrade.HCRC << 8;
					 Upgrade.HCRC = Upgrade.HCRC | Receive_Upgrade_Message[39];
					 
					 Upgrade.page[1] = 0;
					 Upgrade.page[0] = 0;
					 				 
					 length = 3;
					 //frame_count = 0;  // reset count
					 // return code
					 if (upgrade_state == INITIAL){
					 	MOb_buffer[MOB_buffer_free].buffer[0] = CAN_UPGRADE_WAIT; 
					 	MOb_buffer[MOB_buffer_free].buffer[1] = 0x13; 
					 	MOb_buffer[MOB_buffer_free].buffer[2] = 0x88; 
					 	upgrade_state = WAIT;
					 	}
					 else if (upgrade_state == WAIT){
					 	length = 1;
					 	MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_OK; 
					 	upgrade_state = START;
					 	}
					 } 
				   else{
				  	 length = 1;
					 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_PARAM_BADVAL; 
					 }
					}
				  }
			 }
		 }
	else if (message_type == CANMSG_UPGRADE_PAGE){
		 message_type_response = (CANMSG_RESPONSE | message_type);
		 
		 if (MOb_buffer[MOB_index].flags == 0x02){
		 	index = 0;
			while (index < sizeof(Receive_Upgrade_Data_Message)){
			 	WDR();
				*(Receive_Upgrade_Data_Message+index) = 0;
				index++;
				} 
					 
			Receive_Upgrade_Data = BOOTLOADER_MultiFrameMessageReception(Receive_Upgrade_Data, Receive_Upgrade_Data_Message, MOb_buffer[MOB_index].flags, MOB_index, MOb_buffer[MOB_index].length);
			}
			
		 else{
		 	   Receive_Upgrade_Data = BOOTLOADER_MultiFrameMessageReception(Receive_Upgrade_Data, Receive_Upgrade_Data_Message, MOb_buffer[MOB_index].flags, MOB_index, MOb_buffer[MOB_index].length);
		 	   if (MOb_buffer[MOB_index].flags == 1){
			      
/*				  i = 4;
				  j = 0;
				  while (i < (sizeof(Receive_Upgrade_Data_Message))){
					  *(Response_Upgrade_Data_Message+j) = *(Receive_Upgrade_Data_Message+i);
					  i++;
					  j++;
					  }
					       */
				  if (Receive_Upgrade_Data.received_length != Receive_Upgrade_Data.length){
				  	 message_type_response = (CANMSG_RESPONSE | message_type);
		 			 MOb_buffer[MOB_buffer_free].buffer[0] = CAN_INVALID_LENGTH;
					 length = 1;
					 upgrade_state = INITIAL;
					 reboot_device = YES;
					 }
				  else{
				     message_crc = BOOTLOADER_getMessageCrc1(Receive_Upgrade_Data_Message, Receive_Upgrade_Data.length, 0);
  			   	   	 if (message_crc == Receive_Upgrade_Data.CRC){
			   	  	  	if (Upgrade.type == Receive_Upgrade_Data_Message[1]){
					 	   NO_LOCK_LED_ON;
  
						   
						   message_type_response = (CANMSG_RESPONSE | message_type);
		 				   length = 4;
		 				   // return code
		 				   //frame_count = 0;
		 		   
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
					     
						 } 
				      else{
				  	     length = 4;
					 	 MOb_buffer[MOB_buffer_free].buffer[0] = CAN_INVALID_STATE; 
					 	 MOb_buffer[MOB_buffer_free].buffer[1] = Upgrade.type; 
					 	 MOb_buffer[MOB_buffer_free].buffer[2] = Upgrade.page[0]; 
					 	 MOb_buffer[MOB_buffer_free].buffer[3] = Upgrade.page[1]; 
						 }
					  }
				  }
			 }
		 }
	else if (message_type == CANMSG_VERIFY_UPGRADE){
		message_type_response = (CANMSG_RESPONSE | message_type);
		length = 2;
		MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_OK;
		MOb_buffer[MOB_buffer_free].buffer[1] = Upgrade.type;
		}
	else{
	 	message_type_response = (CANMSG_RESPONSE | message_type);
		length = 1;
		MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
		}
}
/***************************************************************************/
//#pragma text:text
		
