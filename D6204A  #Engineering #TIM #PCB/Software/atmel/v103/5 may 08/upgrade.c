//ICC-AVR application builder : 20/08/2004 11:43:55 AM
// Target : M128
// Crystal: 4.9152Mhz

////////////////////////////////////////////////////////////////////////
// This is the first attempt at writing a Bootloader for ATMEGA128(L) //
// 		   	   		 		 			  			 	 			  //
// Implementation:													  //
// PAGE ERASE - All flash memory updates are done page by page.  	  //
// 			    Before writing new data to a page, the page must be	  //
//				erased.		   	   		   	 	   	   			 	  //
//																	  //
// LOADING BUFFER - To write new data to a page, the Page buffer must //
// 		   		    be filled first.  The Page Buffer is a separate	  //
//					(not SRAM) write-only buffer holding one temporary//
//					page.  The buffer is filled word by word.  The 	  //
//					buffer is copied to the Flash memory in one 	  //
//					operation.		 			  		 			  //
//																	  //
// PAGE WRITE - When the Page Buffer is loaded with new data, it must //
// 			    be written to Flash memory.	   				  	 	  //
//				   		   	  										  //
// RWW BUSY FLAG - When performing a Page Erase or Page Write 		  //
// 	   			   operation on the RWW section, the RWWSB Flag is	  //
//				   set by hardware, indicating that the section is 	  //
//				   inaccesible.  The RWWSB Flag should be cleared in  //
//				   software when the SPM operation is completed.  	  //
//				   				 	 	 		   	  				  //
// BOOT LOCK BITS - Should program sections for future access.  Use   //
// 			 	    Mode 1 for application section and Mode 4 for 	  //
//					Boot Loader section.  Mode 1 allows for constant  //
//					updating while Mode 4 disallows updates.		  //
////////////////////////////////////////////////////////////////////////
/**********************************************************************
;*****************************************************************************
; Data Memory Declarations
;*****************************************************************************
;**** RAM Page Z Select Register **** 
.equ RAMPZ0 = 0 

.equ 	RAMEND	= $10ff		; Highest internal data memory (SRAM) address.
.equ	EEPROMEND = $0fff       ; Highest EEPROM address.
	
;*****************************************************************************
; Program Memory Declarations
;*****************************************************************************

.equ    FLASHEND = $FFFF	;  Highest program memory (flash) address
	                        ; (When addressed as 16 bit words)
		
;**** Boot Vectors ****
			 ;  byte groups
			 ;  /--\/--\/--\/--\ 
.equ 	SMALLBOOTSTART	= 0b1111111000000000	; ($FE00) Smallest boot block is 512W
.equ 	SECONDBOOTSTART	= 0b1111110000000000	; ($FC00) 2'nd boot block size is 1KW
.equ 	THIRDBOOTSTART	= 0b1111100000000000	; ($F800) Third boot block size is 2KW
.equ 	LARGEBOOTSTART	= 0b1111000000000000	; ($F000) Largest boot block is 4KW

*************************************************************************************/

//#include <aioCAN128v.h>
#include <ioCAN128v.h>
#include <macros.h>
#include "upgrade.h"

CanBuffer Upgrade_MOb_buffer[NO_MOb_buffers];
unsigned char bootloader_state = INITIAL;
unsigned char Upgrade_reboot_device = NO;
		
MultiFrameMessage Response_Bootloader;
MultiFrameMessage Receive_Bootloader;
char Receive_Bootloader_Message[40];
char Response_Bootloader_Message[40];
UpgradeBuffer Bootloader;

//MultiFrameMessage Response_Bootloader_Data;
MultiFrameMessage Receive_Bootloader_Data;
char Receive_Bootloader_Data_Message[260];
//char Response_Bootloader_Data_Message[260];

extern unsigned char mod_address;
extern unsigned char MOB_error;
extern unsigned char CANPAGE_temp;
extern unsigned char completed_CAN_tx;
extern unsigned char destination_address;
extern unsigned char message_type;
extern unsigned char flags;
extern unsigned char message_type_response;
extern unsigned char length;
extern unsigned char frame_count;
extern unsigned int rx_pointer_index;

void UPGRADE_CANreset(void);
void Upgrade_CANRX_isr(void);
void Upgrade_CANRX(unsigned char MOB_identifier);
void Upgrade_DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index);
void Upgrade_CANTX(unsigned char MOB_identifier);
void UPGRADE_main(void);
void Bootloader_Reboot(void);

MultiFrameMessage Upgrade_MultiFrameMessageReception(MultiFrameMessage MessageTemp, 
		 char *message_buffer, unsigned char flags, unsigned MOB_index,
		 unsigned int buffer_size);

int Upgrade_getMessageCrc1(char* data, int length, int crc);

extern const int crcTable[];

/** Compute the CRC for a byte - private inline version */
#define Bootloader_updateCrc(data, crc) (((crc >> 8) & 0xff) ^ crcTable [(crc ^ data) & 0xff])

//#pragma text:bootloader
/***********************************************************/
void UPGRADE_main(void)
{
 while(1){
   WDR();
   //Upgrade_CANRX_isr();
   Bootloader_Reboot();
   }
}
/**********************************************************************/
void Upgrade_CANRX(unsigned char MOB_identifier)
{
 unsigned char message_length = 0;
 unsigned char i = 0;
 unsigned char flag;
 
 message_length = (CANCDMOB & 0x0F);
 Upgrade_MOb_buffer[MOB_identifier].destination_address = (CANIDT2 & 0x3F);
  	 
 if ((message_length != 0) && (Upgrade_MOb_buffer[MOB_identifier].destination_address == mod_address)){
  	 //can_data_rx++;
 
	 completed_CAN_tx = NO; //allow_tx = YES;

	 	 
	 //COM_ERROR_LED_OFF;
	 //command_response = YES;
	 //COM_ACTIVITY_LED_ON;
		 
	 Upgrade_MOb_buffer[MOB_identifier].length = message_length;
	  
  	 Upgrade_MOb_buffer[MOB_identifier].flags = ((CANIDT4 & 0xF8) >> 3);
  	 Upgrade_MOb_buffer[MOB_identifier].message_type = CANIDT3;
  	 Upgrade_MOb_buffer[MOB_identifier].destination_address = (CANIDT2 & 0x3F);
  	 Upgrade_MOb_buffer[MOB_identifier].source_address = ((CANIDT1 & 0x0F) << 2) | ((CANIDT2 & 0xC0) >> 6);
	 Upgrade_MOb_buffer[MOB_identifier].priority = ((CANIDT1 & 0xC0) >> 6);
	 	 
	 destination_address = Upgrade_MOb_buffer[MOB_identifier].source_address;
	 message_type = Upgrade_MOb_buffer[MOB_identifier].message_type;
	 flag = Upgrade_MOb_buffer[MOB_identifier].flags;
	 
/*	 message_test_buffer.message_buffer[message_index] = message_type;
	 message_test_buffer.message_flag[message_index] = flag;
	 message_test_buffer.MOB_test_buffer[message_index] = MOB_identifier;
	 message_test_buffer.MOB_read_buffer[message_index] = destination_address;
	 	 
	 //if (message_index < sizeof(message_test_buffer.message_buffer)-1)
	 if (message_index < 99)
	 	message_index++;
	 else
	 	 message_index = 0;
	*/ 	 
  	 for (i = 0; i < BUFFER_SIZE; i++){
	   	  WDR();
		  Upgrade_MOb_buffer[MOB_identifier].buffer[i] = 0x00;
		  }
	 for (i = 0; i < message_length; i++){
	   	  WDR();
		  CANPAGE = (CANPAGE | i);
		  Upgrade_MOb_buffer[MOB_identifier].buffer[i] = CANMSG;
		  }
 	 
	 //if (Upgrade_MOb_buffer[MOB_identifier].flags == 3)
	 //	rx_pointer_index = 0;
		
	 Upgrade_DASHBOARD_RESPONSE_SETUP(MOB_identifier);
	 }
}
/**************************************************************************/
void Upgrade_DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index)
{
 unsigned int temp;
 unsigned int i, j, index = 0;
 unsigned int message_crc = 0;
 
 flags = 3;
 switch(message_type){
 	case CANMSG_REBOOT:
		 message_type_response = (CANMSG_RESPONSE | message_type);
		 length = 1;
		 frame_count = 0;
		 // return code
		 Upgrade_MOb_buffer[FIRST_TRANSMIT_MOB_NUMBER].buffer[0] = 0x00; 
		 Upgrade_reboot_device = YES;
		 break;
	case CANMSG_START_UPGRADE:
		 message_type_response = (CANMSG_RESPONSE | message_type);
		 length = 1;
		 // return code
		 frame_count = 0;
		 
		 Upgrade_MOb_buffer[FIRST_TRANSMIT_MOB_NUMBER].buffer[0] = CANRESP_OK; 
		 
		 if (Upgrade_MOb_buffer[MOB_index].flags == 0x02){
		 	index = 0;
			while (index < sizeof(Receive_Bootloader_Message)){
			 	*(Receive_Bootloader_Message+index) = 0;
				index++;
				} 
					 
			Receive_Bootloader = Upgrade_MultiFrameMessageReception(Receive_Bootloader, Receive_Bootloader_Message, Upgrade_MOb_buffer[MOB_index].flags, MOB_index, Upgrade_MOb_buffer[MOB_index].length);
			//Last_Fragmented_Frame_MOB_Number = LAST_FRAGMENTED_FRAME_MOB_NUMBER;
			//CANreset();
					 
			}
			
		 else{
		 	   Receive_Bootloader = Upgrade_MultiFrameMessageReception(Receive_Bootloader, Receive_Bootloader_Message, Upgrade_MOb_buffer[MOB_index].flags, MOB_index, Upgrade_MOb_buffer[MOB_index].length);
		 	   if (Upgrade_MOb_buffer[MOB_index].flags == 1){
			      
				  //length_test_buffer[length_index] = Receive_Upgrade.received_length;
	 			  //if (length_index < sizeof(length_test_buffer))
	 			  //	 length_index++;
	 			  //else
	 	 		  //	  length_index = 0;
	        
				  
				  if (Receive_Bootloader.received_length != Receive_Bootloader.length){
				  	 Upgrade_MOb_buffer[FIRST_TRANSMIT_MOB_NUMBER].buffer[0] = CAN_INVALID_LENGTH;
					 //Last_Fragmented_Frame_MOB_Number = LAST_FRAGMENTED_FRAME_MOB_NUMBER;
					 //CANreset();
					 Upgrade_reboot_device = YES;
					 }
				  else{
				   message_crc = Upgrade_getMessageCrc1(Receive_Bootloader_Message, Receive_Bootloader.length, 0);
  			   	   if (message_crc == Receive_Bootloader.CRC){
			   	  	 Response_Bootloader.CRC = Receive_Bootloader.CRC;
					 Response_Bootloader.length = Receive_Bootloader.length;
					 
					 index = 0;
 					 while (index < sizeof(Receive_Bootloader_Message)){
					 	*(Response_Bootloader_Message+index) = *(Receive_Bootloader_Message+index);
						index++;
						} 
					 
					 index = 0;
					 while (index < 16){
					 	*(Bootloader.Product_Name+index) = *(Response_Bootloader_Message+index);
						index++;
						} 
					 
					 Bootloader.type = Response_Bootloader_Message[16];
					 
					 Bootloader.revision[0] = Response_Bootloader_Message[18];
					 Bootloader.revision[1] = Response_Bootloader_Message[19];
					 
					 Bootloader.compatibility = Response_Bootloader_Message[20];
					 Bootloader.compatibility = (Bootloader.compatibility << 8) | Response_Bootloader_Message[21];
					 Bootloader.compatibility = (Bootloader.compatibility << 8) | Response_Bootloader_Message[22];
					 Bootloader.compatibility = (Bootloader.compatibility << 8) | Response_Bootloader_Message[23];
					 					 
					 Bootloader.date = Response_Bootloader_Message[24];
					 Bootloader.date = (Bootloader.date << 8) | Response_Bootloader_Message[25];
					 Bootloader.date = (Bootloader.date << 8) | Response_Bootloader_Message[26];
					 Bootloader.date = (Bootloader.date << 8) | Response_Bootloader_Message[27];
					 
					 Bootloader.length = Response_Bootloader_Message[28];
					 Bootloader.length = (Bootloader.length << 8) | Response_Bootloader_Message[29];
					 Bootloader.length = (Bootloader.length << 8) | Response_Bootloader_Message[30];
					 Bootloader.length = (Bootloader.length << 8) | Response_Bootloader_Message[31];
					 
					 Bootloader.target = Response_Bootloader_Message[32];
					 Bootloader.target = (Bootloader.target << 8) | Response_Bootloader_Message[33];
					 Bootloader.target = (Bootloader.target << 8) | Response_Bootloader_Message[34];
					 Bootloader.target = (Bootloader.target << 8) | Response_Bootloader_Message[35];
					 
					 Bootloader.CRC = Response_Bootloader_Message[36];
					 Bootloader.CRC = Bootloader.CRC << 8;
					 Bootloader.CRC = Bootloader.CRC | Response_Bootloader_Message[37];
					 
					 Bootloader.HCRC = Response_Bootloader_Message[38];
					 Bootloader.HCRC = Bootloader.HCRC << 8;
					 Bootloader.HCRC = Bootloader.HCRC | Response_Bootloader_Message[39];
					 
					 Bootloader.page[1] = 0;
					 Bootloader.page[0] = 0;
					 
					 //Last_Fragmented_Frame_MOB_Number = UPGRADE_LAST_FRAGMENT_FRAME_MOB_NUMBER;
					 //Upgrade_CANreset();
					 //CANreset();
					 
					 length = 3;
					 frame_count = 0;  // reset count
					 // return code
					 if (bootloader_state == INITIAL){
					 	Upgrade_MOb_buffer[FIRST_TRANSMIT_MOB_NUMBER].buffer[0] = CAN_UPGRADE_WAIT; 
					 	Upgrade_MOb_buffer[FIRST_TRANSMIT_MOB_NUMBER].buffer[1] = 0x07; 
					 	Upgrade_MOb_buffer[FIRST_TRANSMIT_MOB_NUMBER].buffer[2] = 0xD0; 
					 	bootloader_state = WAIT;
					 	}
					 else if (bootloader_state == WAIT){
					 	length = 1;
					 	Upgrade_MOb_buffer[FIRST_TRANSMIT_MOB_NUMBER].buffer[0] = CANRESP_OK; 
					 	bootloader_state = START;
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
					 Upgrade_MOb_buffer[FIRST_TRANSMIT_MOB_NUMBER].buffer[0] = CANRESP_PARAM_BADVAL; 
					 
					 //Last_Fragmented_Frame_MOB_Number = LAST_FRAGMENTED_FRAME_MOB_NUMBER;
					 //CANreset();
					  	 
					 }
					}
				  }
			 }
		 break;
		case CANMSG_UPGRADE_PAGE:
		 //message_type_response = (CANMSG_RESPONSE | message_type);
		 //length = 4;
		 // return code
		 //frame_count = 0;
		 
		 //Upgrade_MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_OK; 
		 //Upgrade_MOb_buffer[MOB_buffer_free].buffer[1] = Upgrade.type; 
		 //Upgrade_MOb_buffer[MOB_buffer_free].buffer[2] = Upgrade.page[1]; 
		 //Upgrade_MOb_buffer[MOB_buffer_free].buffer[3] = Upgrade.page[0]; 
		
		 if (Upgrade_MOb_buffer[MOB_index].flags == 0x02){
		 	index = 0;
			while (index < sizeof(Receive_Bootloader_Data_Message)){
			 	WDR();
				*(Receive_Bootloader_Data_Message+index) = 0;
				index++;
				} 
					 
			Receive_Bootloader_Data = Upgrade_MultiFrameMessageReception(Receive_Bootloader_Data, Receive_Bootloader_Data_Message, Upgrade_MOb_buffer[MOB_index].flags, MOB_index, Upgrade_MOb_buffer[MOB_index].length);
			}
			
		 else{
		 	   Receive_Bootloader_Data = Upgrade_MultiFrameMessageReception(Receive_Bootloader_Data, Receive_Bootloader_Data_Message, Upgrade_MOb_buffer[MOB_index].flags, MOB_index, Upgrade_MOb_buffer[MOB_index].length);
		 	   if (Upgrade_MOb_buffer[MOB_index].flags == 1){
			      
/*				  length_test_buffer[length_index] = Receive_Bootloader_Data.received_length;
	 			  page_buffer[length_index] = Receive_Bootloader_Data_Message[3];
				  
				  if (length_index < (sizeof(length_test_buffer)/2))
	 			  	 length_index++;
	 			  else
	 	 		  	  length_index = 0;
	        	  */
/*				  i = 4;
				  j = 0;
				  while (i < (sizeof(Receive_Bootloader_Data_Message))){
					  *(Response_Bootloader_Data_Message+j) = *(Receive_Bootloader_Data_Message+i);
					  i++;
					  j++;
					  }
*/					       
				  if (Receive_Bootloader_Data.received_length != Receive_Bootloader_Data.length){
				  	 message_type_response = (CANMSG_RESPONSE | message_type);
		 			 Upgrade_MOb_buffer[FIRST_TRANSMIT_MOB_NUMBER].buffer[0] = CAN_INVALID_LENGTH;
					 length = 1;
					 //Upgrade_MOb_buffer[MOB_buffer_free].buffer[1] = 0; 
		 			 //Upgrade_MOb_buffer[MOB_buffer_free].buffer[2] = 0; 
		 			 //length = 1;
					 //Last_Fragmented_Frame_MOB_Number = LAST_FRAGMENTED_FRAME_MOB_NUMBER;
					 //CANreset();
					 bootloader_state = INITIAL;
					 Upgrade_reboot_device = YES;
					 }
				  else{
				     message_crc = Upgrade_getMessageCrc1(Receive_Bootloader_Data_Message, Receive_Bootloader_Data.length, 0);
  			   	   	 if (message_crc == Receive_Bootloader_Data.CRC){
			   	  	  	if (Bootloader.type == Receive_Bootloader_Data_Message[1]){
					 	   message_type_response = (CANMSG_RESPONSE | message_type);
		 				   length = 4;
		 				   // return code
		 				   frame_count = 0;
		 		   
						   Bootloader.page[0] = Receive_Bootloader_Data_Message[2];
						   Bootloader.page[1] = Receive_Bootloader_Data_Message[3];
						   						   
		 				   Upgrade_MOb_buffer[FIRST_TRANSMIT_MOB_NUMBER].buffer[0] = CANRESP_OK; 
		 				   Upgrade_MOb_buffer[FIRST_TRANSMIT_MOB_NUMBER].buffer[1] = Bootloader.type; 
		 				   Upgrade_MOb_buffer[FIRST_TRANSMIT_MOB_NUMBER].buffer[2] = Bootloader.page[0]; 
		 				   Upgrade_MOb_buffer[FIRST_TRANSMIT_MOB_NUMBER].buffer[3] = Bootloader.page[1]; 
					 	 	
/*					 	   i = 4;
						   j = 0;
						   while (i < (sizeof(Receive_Bootloader_Data_Message))){
					 		  *(Response_Bootloader_Data_Message+j) = *(Receive_Bootloader_Data_Message+i);
							  i++;
							  j++;
							  }
					       }*/
					     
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
					 	 Upgrade_MOb_buffer[FIRST_TRANSMIT_MOB_NUMBER].buffer[0] = CAN_INVALID_STATE; 
					 	 Upgrade_MOb_buffer[FIRST_TRANSMIT_MOB_NUMBER].buffer[1] = Bootloader.type; 
					 	 Upgrade_MOb_buffer[FIRST_TRANSMIT_MOB_NUMBER].buffer[2] = Bootloader.page[0]; 
					 	 Upgrade_MOb_buffer[FIRST_TRANSMIT_MOB_NUMBER].buffer[3] = Bootloader.page[1]; 
						 
						 //Last_Fragmented_Frame_MOB_Number = LAST_FRAGMENTED_FRAME_MOB_NUMBER;
					 	 //CANreset();
					  	 
					 	 }
					  }
				  }
			 }
		 break;
	case CANMSG_VERIFY_UPGRADE:
		message_type_response = (CANMSG_RESPONSE | message_type);
		length = 2;
		frame_count = 0;  // reset count
		// return code
		Upgrade_MOb_buffer[FIRST_TRANSMIT_MOB_NUMBER].buffer[0] = CANRESP_OK;
		Upgrade_MOb_buffer[FIRST_TRANSMIT_MOB_NUMBER].buffer[1] = Bootloader.type;
		break;
	default:
	 	message_type_response = (CANMSG_RESPONSE | message_type);
		//COM_ERROR_LED_ON;
		length = 1;
		frame_count = 0;  // reset count
		// return code
		Upgrade_MOb_buffer[FIRST_TRANSMIT_MOB_NUMBER].buffer[0] = CANRESP_UNSUPPORTED; 
		}
}
/****************************************************************************/
MultiFrameMessage Upgrade_MultiFrameMessageReception(MultiFrameMessage MessageTemp, 
		 char *message_buffer, unsigned char flags, unsigned MOB_index,
		 unsigned int buffer_size)
{
 	
	unsigned char last_frame_data, no_of_frames;
    unsigned int temp;
	
 	no_of_frames = ((MessageTemp.length + 4)/BYTES_IN_FRAME);
    last_frame_data = (((no_of_frames)*BYTES_IN_FRAME)+4) - MessageTemp.length;
		
	//if ((rx_pointer_index <= MessageTemp.length) && (rx_pointer_index < buffer_size)){
	 if (flags == 2){
	   	//COM_ACTIVITY_LED_ON;
		//fragmented_frame = YES;
		rx_pointer_index = 0;
		MessageTemp.message_error = NO;
		// message_length
		MessageTemp.length = Upgrade_MOb_buffer[MOB_index].buffer[0]; 
		MessageTemp.length = (MessageTemp.length << 8);  
		MessageTemp.length = MessageTemp.length | Upgrade_MOb_buffer[MOB_index].buffer[1];
		// message CRC
		MessageTemp.CRC = Upgrade_MOb_buffer[MOB_index].buffer[2];  
		MessageTemp.CRC = (MessageTemp.CRC << 8);  
		MessageTemp.CRC = MessageTemp.CRC | Upgrade_MOb_buffer[MOB_index].buffer[3];
		// return code
		*(message_buffer+0+rx_pointer_index) = Upgrade_MOb_buffer[MOB_index].buffer[4];
		*(message_buffer+1+rx_pointer_index) = Upgrade_MOb_buffer[MOB_index].buffer[5];
		*(message_buffer+2+rx_pointer_index) = Upgrade_MOb_buffer[MOB_index].buffer[6];
		*(message_buffer+3+rx_pointer_index) = Upgrade_MOb_buffer[MOB_index].buffer[7];
		rx_pointer_index = 4;
		}
	 else if (flags == 0){
	   	*(message_buffer+rx_pointer_index+0) = Upgrade_MOb_buffer[MOB_index].buffer[0]; 
		*(message_buffer+rx_pointer_index+1) = Upgrade_MOb_buffer[MOB_index].buffer[1]; 
		*(message_buffer+rx_pointer_index+2) = Upgrade_MOb_buffer[MOB_index].buffer[2]; 
		*(message_buffer+rx_pointer_index+3) = Upgrade_MOb_buffer[MOB_index].buffer[3]; 
		*(message_buffer+rx_pointer_index+4) = Upgrade_MOb_buffer[MOB_index].buffer[4]; 
		*(message_buffer+rx_pointer_index+5) = Upgrade_MOb_buffer[MOB_index].buffer[5]; 
		*(message_buffer+rx_pointer_index+6) = Upgrade_MOb_buffer[MOB_index].buffer[6]; 
		*(message_buffer+rx_pointer_index+7) = Upgrade_MOb_buffer[MOB_index].buffer[7]; 
		rx_pointer_index = rx_pointer_index + 8;
		//if ((MessageTemp.length - rx_pointer_index) < (last_frame_data+1))
		//   permit_last_frame = YES;
		//else
		//   permit_last_frame = NO;
		   
		}
    else if (flags == 1){
		//fragmented_frame = NO;
		*(message_buffer+rx_pointer_index+0) = Upgrade_MOb_buffer[MOB_index].buffer[0]; 
		*(message_buffer+rx_pointer_index+1) = Upgrade_MOb_buffer[MOB_index].buffer[1]; 
		*(message_buffer+rx_pointer_index+2) = Upgrade_MOb_buffer[MOB_index].buffer[2]; 
		*(message_buffer+rx_pointer_index+3) = Upgrade_MOb_buffer[MOB_index].buffer[3]; 
		*(message_buffer+rx_pointer_index+4) = Upgrade_MOb_buffer[MOB_index].buffer[4]; 
		*(message_buffer+rx_pointer_index+5) = Upgrade_MOb_buffer[MOB_index].buffer[5]; 
		*(message_buffer+rx_pointer_index+6) = Upgrade_MOb_buffer[MOB_index].buffer[6]; 
		*(message_buffer+rx_pointer_index+7) = Upgrade_MOb_buffer[MOB_index].buffer[7]; 
		//if (rx_pointer_index == 256)
		//rx_pointer_index = rx_pointer_index + last_frame_data;
		rx_pointer_index = rx_pointer_index + buffer_size;
				   
   		if (rx_pointer_index != MessageTemp.length){
		   MessageTemp.message_error = YES;
		   }
		MessageTemp.received_length = rx_pointer_index;
		//rx_pointer_index = 0;
   		//COM_ACTIVITY_LED_OFF;
   		}
	 //}
	//else{
	// rx_pointer_index = 0;
	// }
	  
  return MessageTemp;
}
/**************************************************************/
void Upgrade_CANTX(unsigned char MOB_identifier)
{
 unsigned char message_length = 6;
 unsigned char i = 0, j = NO_TX_MObs;

// if ((CANGSTA & BIT0) != 0){ // ERROR PASSIVE MODE
// 	STANDBY_MODE();  // GOTO STANDBY MODE
//	}
//else 
   if (Upgrade_MOb_buffer[MOB_identifier].canbus_status == FREE){
 	//CANGCON |= BIT1; // LEAVE STANDBY MODE
	if (completed_CAN_tx == NO){  //if (allow_tx == YES){
 	// COM_ACTIVITY_LED_ON;
	 
	 WDR();
	 
	 Upgrade_MOb_buffer[MOB_identifier].length = length;
	 Upgrade_MOb_buffer[MOB_identifier].flags = flags;
	 Upgrade_MOb_buffer[MOB_identifier].message_type = message_type_response;
	 Upgrade_MOb_buffer[MOB_identifier].destination_address = destination_address;
	 //Upgrade_MOb_buffer[MOB_identifier].destination_address = CANADDR_TRAP;
	 Upgrade_MOb_buffer[MOB_identifier].source_address = mod_address;
	 Upgrade_MOb_buffer[MOB_identifier].priority = 0x00;
	 Upgrade_MOb_buffer[MOB_identifier].canbus_status = TRANSMITTING;
	 
	  // CAN Page MOb Register
 	  CANPAGE = (MOB_identifier << 4);
	 
   	  for (i = 0; i < length; i++){
	   	  WDR();
		  CANMSG = Upgrade_MOb_buffer[MOB_identifier].buffer[i];
	  	  }
	
   	  //Upgrade_MOb_buffer[j].flags = ((CANIDT4 & 0xF8) >> 3);
	  CANIDT4 = (Upgrade_MOb_buffer[MOB_identifier].flags << 3);
	  
	  //Upgrade_MOb_buffer[j].message_type = CANIDT3;
	  CANIDT3 = Upgrade_MOb_buffer[MOB_identifier].message_type;
	  
	  //Upgrade_MOb_buffer[j].destination_address = (CANIDT2 & 0x3F);
	  CANIDT2 = Upgrade_MOb_buffer[MOB_identifier].destination_address | ((Upgrade_MOb_buffer[MOB_identifier].source_address & 0x03) << 6);
	  
	  //Upgrade_MOb_buffer[j].source_address = ((CANIDT1 & 0x0F) << 2) | ((CANIDT2 & 0xC0) >> 2);
	  CANIDT1 = ((Upgrade_MOb_buffer[MOB_identifier].source_address & 0x3C) >> 2) | (Upgrade_MOb_buffer[MOB_identifier].priority << 6);
	  
	  //Upgrade_MOb_buffer[j].priority = ((CANIDT1 & 0xC0) >> 6);
	  
	  //message_length = (CANCDMOB & 0x0F);
	  CANCDMOB = BIT4;
	  CANCDMOB = CANCDMOB | Upgrade_MOb_buffer[MOB_identifier].length | BIT6;
	  
//	  canbus_status = TRANSMITTING;
	  // CAN Page MOb Register
 //	  canbus_status_page_hold = (MOB_identifier << 4);
//	  canbus_status_buffer[MOB_identifier] = TRANSMITTING;
		  
	  
/*	  MOB_test_buffer[MOB_test_index] = MOB_identifier;
	  if (MOB_test_index < (sizeof(MOB_test_buffer)-1))
	 	MOB_test_index++;
	  else
	 	MOB_test_index = 0;
*/	 
	  if ((CANSTMOB & BIT6) != 0x00){
	  	 completed_CAN_tx = YES; //allow_tx = NO;
	  	 Upgrade_MOb_buffer[MOB_identifier].canbus_status = FREE;
//	  	 canbus_status = FREE;
//		 canbus_status_buffer[MOB_identifier] = FREE;
		 //COM_ACTIVITY_LED_OFF;
	  	 }
	  }
	}
}
/***************************************************************************/
int Upgrade_getMessageCrc1(char* data, int length, int crc)
{
 int ix;
 char temp;
 
 for (ix = 0; ix < length; ix++){
 	 crc = Bootloader_updateCrc(data[ix], crc);
	 temp = data[ix];
	 }
 return crc;
}
/****************************************************************************/
void Bootloader_Reboot(void)
{
 if (Upgrade_reboot_device){
 	while(1)
		CLI();
	}
}
/****************************************************************************/	
//#pragma text:text
