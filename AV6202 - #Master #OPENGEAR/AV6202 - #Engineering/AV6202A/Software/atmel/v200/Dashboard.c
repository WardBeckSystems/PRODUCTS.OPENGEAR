#include "paramdef.h"
#include "OpenGear.h"
#include "CANmsg.h"
#include "CAN.h"
#include "Dashboard.h"

unsigned char dashboard_enabled = YES;
unsigned char create_message = YES;
unsigned char no_more_programs = NO;
unsigned char datarate_count = 0;
unsigned char program_count = 0;
unsigned char restore_start = NO;
unsigned char restart_sent = NO;
unsigned char pformat = NO_LOCK; //Ali-Add

//Ali-Add Start
void MESSAGE_CREATOR_GET_SNMP_BASE_RESPONSE(void);
void MESSAGE_CREATOR_GET_SNMP_OID_02_04_RESPONSE(void);
void MESSAGE_CREATOR_GET_SNMP_TRAP_02_04_RESPONSE(void);
void MESSAGE_CREATOR_GET_SNMP_OID_01_06_RESPONSE(void);
void MESSAGE_CREATOR_GET_SNMP_OID_01_04_RESPONSE(void);
void MESSAGE_CREATOR_GET_SNMP_OID_01_02_RESPONSE(void);
void MESSAGE_CREATOR_GET_SNMP_OID_01_05_RESPONSE(void);
void MESSAGE_CREATOR_GET_SNMP_OID_01_0B_RESPONSE(void);
void MESSAGE_CREATOR_GET_SNMP_TRAP_01_05_RESPONSE(void);
//Ali-Add End

void SAVE_INFORMATION_EEPROM(void);
void RESTORE_INFORMATION_EEPROM(void);

void BROADCAST_MESSAGE_SETUP(unsigned char MOB_index);
void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index);

void MESSAGE_CREATOR_WEBSITE(void);
void MESSAGE_CREATOR_WEBSITE_RESPONSE(void);
void MESSAGE_CREATOR_NAME(void);
void MESSAGE_CREATOR_NAME_RESPONSE(void);
void MESSAGE_CREATOR_PRODUCT(void);
void MESSAGE_CREATOR_PRODUCT_RESPONSE(void);
void MESSAGE_CREATOR_SUPPLIER(void);
void MESSAGE_CREATOR_SUPPLIER_RESPONSE(void);
void MESSAGE_CREATOR_SOFTWARE_REVISION(void);
void MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE(void);

void MESSAGE_CREATOR_MENU_NAME1(void);
void MESSAGE_CREATOR_MENU_NAME2(void);
void MESSAGE_CREATOR_MENU_NAME3(void);
void MESSAGE_CREATOR_MENU_NAME4(void);

void MESSAGE_CREATOR_MENU_SET1(void);
void MESSAGE_CREATOR_MENU_SET2(void);

void MESSAGE_CREATOR_PARAMETER_24(void);
//void MESSAGE_CREATOR_PARAMETER_22(void);
//void MESSAGE_CREATOR_PARAMETER_23(void);
//void MESSAGE_CREATOR_PARAMETER_2D(void);
void MESSAGE_CREATOR_PARAMETER_2E(void);
void MESSAGE_CREATOR_PARAMETER_2F(void);
void MESSAGE_CREATOR_PARAMETER_2F_RESPONSE(void);
void MESSAGE_CREATOR_PARAMETER_210(void);
void MESSAGE_CREATOR_PARAMETER_214(void);
void MESSAGE_CREATOR_PARAMETER_215(void);
void MESSAGE_CREATOR_PARAMETER_216(void);

void MESSAGE_CREATOR_PARAMETER_41(void);
void MESSAGE_CREATOR_PARAMETER_42(void);
void MESSAGE_CREATOR_PARAMETER_43(void);

void MESSAGE_CREATOR_PARAMETER_51(void);
void MESSAGE_CREATOR_PARAMETER_52(void);
void MESSAGE_CREATOR_PARAMETER_53(void);
void MESSAGE_CREATOR_PARAMETER_54(void);
void MESSAGE_CREATOR_PARAMETER_55(void);
void MESSAGE_CREATOR_PARAMETER_56(void);
void MESSAGE_CREATOR_PARAMETER_57(void);
void MESSAGE_CREATOR_PARAMETER_52_RESPONSE(void);

void MESSAGE_CREATOR_PARAMETER_HEADER(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_DATARATE(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_ACMOD(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_AC3LFEON(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_AC3CLEV(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_AC3SLEV(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_AC3DIALNORM(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_LTRT_CLEV(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_LTRT_SLEV(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_LORO_CLEV(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_LORO_SLEV(unsigned char OID1, unsigned char OID2);

unsigned int MESSAGE_CREATOR_PARAMETER_HEADER_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index);
unsigned int MESSAGE_CREATOR_PARAMETER_DATARATE_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index);
unsigned int MESSAGE_CREATOR_PARAMETER_ACMOD_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index);
unsigned int MESSAGE_CREATOR_PARAMETER_AC3LFEON_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index);
unsigned int MESSAGE_CREATOR_PARAMETER_AC3CLEV_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index);
unsigned int MESSAGE_CREATOR_PARAMETER_AC3SLEV_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index);
unsigned int MESSAGE_CREATOR_PARAMETER_AC3DIALNORM_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index);
unsigned int MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index);
unsigned int MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index);
unsigned int MESSAGE_CREATOR_PARAMETER_LTRT_CLEV_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index);
unsigned int MESSAGE_CREATOR_PARAMETER_LTRT_SLEV_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index);
unsigned int MESSAGE_CREATOR_PARAMETER_LORO_CLEV_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index);
unsigned int MESSAGE_CREATOR_PARAMETER_LORO_SLEV_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index);

void MESSAGE_CREATOR_PARAMETER_615_715(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_615_715_RESPONSE(unsigned char OID1, unsigned char OID2);

void MESSAGE_CREATOR_PARAMETER_71(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_72(unsigned char OID1, unsigned char OID2);

void CHECK_METADATA_PARAMETERS_CHANGED(void);


unsigned char hsynch_detected, phsynch_detected;
   
unsigned char parameter_change = NO;
unsigned char parameter_tx_complete = YES;
unsigned char parameter_refresh = PARAMETER_MIN;
unsigned char frame_tx = NO;


char Current_Message[260];
const char Menu0OID_Message[] = {0x00, 0x00, 0x00, 6, 0x01, 0x05, 0x01, 0x06, 0x01, 0x02, 0x01, 0x07, 0x01, 0x0B, 0x01, 0x04, 0x03, 0x02};

//const char Menu1OID_Message[] = {0x00, 0x01, 0x00, 8, 0x02, 0x04, 0x02, 0x01, 0x02, 0x0F, 0x02, 0x0D, 0x02, 0x0E, 0x05, 0x07, 0x02, 0x02, 0x02, 0x03};
const char Menu1OID_Message[] = {0x00, 0x01, 0x00, 1, 0x02, 0x04};
const char Menu2OID_Message[] = {0x00, 0x01, 0x01, 18,  5,6, 2, 0x10, 2, 0x14, 2, 0x15, 2, 0x16, 
														5,2, 6,1, 6,2, 6,3,  6,5, 6, 6, 6, 7, 6, 0x11, 6,0x12, 6, 0x18, 6, 0x19, 6, 0x1A, 6, 0x1B,
	  	   					  		   		 	   	    
	  	   					  		   		 	       5,3, 
													    6,0x13,    6, 0x14, 6, 0x15, 6, 0x16, 6, 0x17, 
	  	   					  		   		 	   	   0x05, 0x01, 0x04, 0x01, 0x04, 0x02, 0x04, 0x03, 0x04, 0x04, 0x04, 0x05, 0x04, 0x06, 0x04, 0x07, 6,4,}; 

const char Menu4OID_Message[] = {0x00, 0x01, 0x02, 2, 7,1, 7,2};

#ifdef WARD_BECK
const char ParamOIDS_Message[] = {0x00, 0x00, 0x00, 6, 
	  	   					 0x02, 0x04,
							
							 0x01, 0x05, 0x01, 0x02, 0x01, 0x0B,
							0x01, 0x06, 0x01, 0x04,	  	   	   //5
							};    
#endif
#ifdef COBALT
const char ParamOIDS_Message[] = {0x00, 0x00, 0x00, 5, 
	  	   					 0x02, 0x04,
							 0x01, 0x05, 0x01, 0x02, 0x01, 0x0B,
							0x01, 0x06,  	   	   //5
							};    
#endif

const char Response51_Message[] = {0x00, 0x05, 0x01, 9, chR, cha, chw, SPACE, chD, cha, cht, cha, NULL};


const char Response52_Message[] = {0x00, 0x05, 0x02, 11, chD, cho, chl, chb, chy, SPACE, chA, chC, DASH, NO3, NULL,};


const char Response53_Message[] = {0x00, 0x05, 0x03, 8, chD, cho, chl, chb, chy, SPACE, chE, NULL};

const char Response54_Message[] = {0x00, 0x05, 0x04, 6, chP, chG, chM, SPACE, NO1, NULL};


const char Response55_Message[] = {0x00, 0x05, 0x05, 6, chP, chG, chM, SPACE, NO2, NULL};


const char Response56_Message[] = {0x00, 0x05, 0x06, 7, chD, cho, chl, chb, chy, SPACE, chE, NULL};


const char Response57_Message[] = {0x00, 0x05, 0x07, 6, chP, chG, chM, SPACE, NO4, NULL};

MultiFrameMessage ParamOIDS;
MultiFrameMessage Menu0OID, Menu1OID, Menu2OID, Menu3OID, Menu4OID, MenuSet, MenuSet1, MenuSet2;
//MultiFrameMessage MenuName, MenuName0, MenuName1, MenuName2, MenuName3, MenuName4;

//MultiFrameMessage Response31, Response32, Response33, Response34, Response35;
//MultiFrameMessage Receive31, Receive32, Receive33, Receive34, Receive35;
#ifdef RAW_DATA
MultiFrameMessage MenuName5, Menu6OID,Response56, Response57;
MultiFrameMessage Response51, Response52, Response53, Response54, Response55;
#endif

MultiFrameMessage Current_Message_Parameter;

#define P21_ENTRIES 8
int p21_string_length_entries[P21_ENTRIES];
int p21_value[P21_ENTRIES];
__flash char *p21_entries[P21_ENTRIES];
int Message_counter;
 								
/******************************************************************/
void PARAMETER_UPDATE(void)
{
 unsigned char n;
 
    if ((hsynch_detected != phsynch_detected) && (parameter_change != YES)){
 	   parameter_refresh = VIDEO_DETECTION;
	   parameter_change = YES;
	   phsynch_detected = hsynch_detected;
	   }
  
   else if ((parameter_change == NO) && (parameter_tx_complete == YES)){
	   if (parameter_refresh >= PARAMETER_MAX)
	   	  parameter_refresh = PARAMETER_MIN;
	   else
	      parameter_refresh++;
	   }
}
/**************************************************************/
/******** THIS IS THE SECTION FOR CAN SUBROUTINES *****************/
/***********************************************************/
void DATA_SETUP(void)
{
   unsigned char temp;
   
   temp = sizeof(Menu0OID_Message);
   Menu0OID.length = temp;
   Menu0OID.CRC = getMessageCrc(Menu0OID_Message, Menu0OID.length, 0);

   WDR();
   
   temp = sizeof(Menu1OID_Message);
   Menu1OID.length = temp;
   Menu1OID.CRC = getMessageCrc(Menu1OID_Message, Menu1OID.length, 0);

   temp = sizeof(Menu2OID_Message);
   Menu2OID.length = temp;
   Menu2OID.CRC = getMessageCrc(Menu2OID_Message, Menu2OID.length, 0);

   temp = sizeof(Menu4OID_Message);
   Menu4OID.length = temp;
   Menu4OID.CRC = getMessageCrc(Menu4OID_Message, Menu4OID.length, 0);

  
   temp = sizeof(ParamOIDS_Message);
   ParamOIDS.length = temp;
   ParamOIDS.CRC = getMessageCrc(ParamOIDS_Message, ParamOIDS.length, 0);
   
   WDR();
   
}
/********************************************************************/
void CAN_TX_TIMER(void)
{
 unsigned int temp, n=0;
 
 if (completed_CAN_tx == YES){//if (allow_tx == NO){
	   completed_CAN_tx = NO; //allow_tx = YES;
	   if ((frame_count == 0) && (restart_sent == NO)){
	   	  destination_address = CANADDR_TRAP;
		  flags = 3;
		  restart_sent = YES;
		  
		  message_type_response = CANMSG_TRAP;
		  length = 1;
		  MOb_buffer[MOB_buffer_free].buffer[0] = CANTRAP_RESTART; // return code
		  
		  timer_constant = TIMER_CONSTANT;
		  //start_parameter_dump = YES;
		  
		  CANTX(MOB_buffer_free);
	   	  time_elasped = 0;
	   	  }
	   else if ((frame_count == 0) && (restore_start == NO)){
	   		//COM_ACTIVITY_LED_ON;
	   		destination_address = CANADDR_TRAP;
			//destination_address = GEAR_CONTROLLER;
			flags = 3;
			if (parameter_refresh == VIDEO_DETECTION){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   //message_type_response = CANMSG_TRAP;
			   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x02;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x04;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
			   if (format)
			   {  // SDI FORMAT
			      //unsigned int temp = 1 << format; //Ali-Add
				  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
		 	      if (pformat == 0) //Ali-Add
			   	  {//Ali-Add
				     MOb_buffer[MOB_buffer_free].buffer[5] = 1 << format;  // SD
				    pformat = format; //Ali-Add	 
				  } //Ali-Add
				  else //Ali-Add
			   	     MOb_buffer[MOB_buffer_free].buffer[5] = 1 << pformat;  // SD //Ali-Add
				  
				  //MOb_buffer[MOB_buffer_free].buffer[4] = temp >> 8; //Ali-Add
				  //MOb_buffer[MOB_buffer_free].buffer[5] = temp; //Ali-Add	           
			   }
		       else{
			   		MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   		MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // NO LOCK
				    pformat = format; //Ali-Add	 
			   		}
			}
			
			timer_constant = TIMER_CONSTANT;
			
			CANTX(MOB_buffer_free);
			if (frame_count == 0){
			   parameter_tx_complete = YES;
			   parameter_change = NO;
			   }
			   
	   		time_elasped = 0;
	   		
			}
		else if (frame_count != 0){
	   		DASHBOARD_RESPONSE_SETUP(mob_temp);
			
			CANTX(MOB_buffer_free);
	   		time_elasped = 0;
	   
			}
	   
	}
 else{
 	 time_elasped = 0;
	 //COM_ACTIVITY_LED_OFF;
	 }
}
/**********************************************************************
void BROADCAST_MESSAGE_SETUP(unsigned char MOB_index)
{
 unsigned int temp;
 unsigned int i;
  
 flags = 3;
 switch(message_type){
 	case 0x10:
		 NOP();
		 break;
	default:
		 NOP();
		 }
}
/**********************************************************************/
void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index)
{
 unsigned int temp;
 unsigned int i;
  
 flags = 3;
 switch(message_type){
 	case CANMSG_GET_NUMPARAMS:
		 length = 3;
		 start_parameter_dump = YES;
		 frame_count = 0;  // reset count
		 message_type_response = (CANMSG_RESPONSE | message_type);
		 
		 // return code
		 MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; 
		 // number of parameters = 10
		 MOb_buffer[MOB_buffer_free].buffer[1] = 0x00; 
		 MOb_buffer[MOB_buffer_free].buffer[2] = *(ParamOIDS_Message+3);
		 //MOb_buffer[MOB_buffer_free].buffer[2] = 0x02; 
		  
		 break;
	case CANMSG_GET_PARAM_OIDS:
		 message_type_response = (CANMSG_RESPONSE | message_type);
		 
		 if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){
		 	frame_count = MultiFrameMessageTransmission(ParamOIDS, ParamOIDS_Message, frame_count);
			mob_temp = MOB_index;
			}
		 else{
		 	 //ERROR_LED_ON;
			 length = 1;
		 	 frame_count = 0;  // reset count
		 	  // return code
		 	 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
		 	 }
		 break;
	case CANMSG_GET_DESCRIPTOR:
		 message_type_response = (CANMSG_RESPONSE | message_type);
/*		 if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ 
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_22();
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){ 
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_23();
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
 		 else*/ if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){ 
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_24();
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
/*	     else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x10)){ 
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_210();
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x14)){ 
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_214();
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
		 
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x15)){ 
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_215();
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}*/
#ifdef M6205A
///6		 
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x1)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_HEADER(6,1);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	  }
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x2)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_ACMOD(6,2);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x3)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_AC3LFEON(6,3);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x4)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_DATARATE(6,4);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x5)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_AC3CLEV(6,5);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x6)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_AC3SLEV(6,6);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x7)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_AC3DIALNORM(6,7);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x11)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM(6,0x11);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x12)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX(6,0x12);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x15)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_615_715(6,0x15);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x18)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_LTRT_CLEV(6,0x18);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x19)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_LTRT_SLEV(6,0x19);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x1A)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_LORO_CLEV(6,0x1A);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x1B)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_LORO_SLEV(6,0x1B);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
#endif			
/*		 else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 1)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_71(7,1);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 2)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_72(7,2);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
*/		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){ 
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PRODUCT();
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){ 
		 	if (create_message == YES){
			   MESSAGE_CREATOR_NAME();
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ 
		 	if (create_message == YES){
			   MESSAGE_CREATOR_SUPPLIER();
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){ 
		 	if (create_message == YES){
			   MESSAGE_CREATOR_WEBSITE();
			   create_message = NO;
			   }
			   
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x0B)){ 
		 	if (create_message == YES){
			   MESSAGE_CREATOR_SOFTWARE_REVISION();
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
/*		else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x0D)){ 
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_2D();
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}*/
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x0E)){ 
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_2E();
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
		 
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x0F)){ 
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_2F();
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
/*		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_51();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	  }
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_52();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	  }
  		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_53();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	 }
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_54();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
  		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_55();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
  		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_56();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
  		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_57();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
  
*/		 else{
		 	 //ERROR_LED_ON;
			 length = 1;
		 	 frame_count = 0;  // reset count
		 	  // return code
		 	 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
		 	 }
		 break;
	case CANMSG_GET_PARAM:
		 message_type_response = (CANMSG_RESPONSE | message_type);
		 if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
			   if (format)
			   {  // SDI FORMAT
			      //unsigned int temp = 1 << format; //Ali-Add
				  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
		 	      if (pformat == 0) //Ali-Add
			   	  {//Ali-Add
				     MOb_buffer[MOB_buffer_free].buffer[5] = 1 << format;  // SD
				    pformat = format; //Ali-Add	 
				  } //Ali-Add
				  else //Ali-Add
			   	     MOb_buffer[MOB_buffer_free].buffer[5] = 1 << pformat;  // SD //Ali-Add
				  
				  //MOb_buffer[MOB_buffer_free].buffer[4] = temp >> 8; //Ali-Add
				  //MOb_buffer[MOB_buffer_free].buffer[5] = temp; //Ali-Add	           
			   }
		       else{
			   		MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   		MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // NO LOCK
				    pformat = format; //Ali-Add	 
			   		}
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x05))
		 { 
		    if (create_message == YES)
			{
			   MESSAGE_CREATOR_PRODUCT_RESPONSE();
			   create_message = NO;
			}
				 
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			  
			if (flags == 1)
			   create_message = YES;
	     }

		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){ 
		 	  if (create_message == YES){
			  	 MESSAGE_CREATOR_NAME_RESPONSE();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	  }

		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ 
		 	  if (create_message == YES){
			  	 MESSAGE_CREATOR_SUPPLIER_RESPONSE();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	  }
		 
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){ 
		 	  if (create_message == YES){
			  	 MESSAGE_CREATOR_WEBSITE_RESPONSE();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	  }

/*		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){ 
		      frame_count = MultiFrameMessageTransmission1(ParamBoardRev, ParamBoardRev_Message, frame_count);
		 	  mob_temp = MOB_index;
		 	  }*/

		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x0B)){ 
		      if (create_message == YES){
			  	 MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	  }
		 else{
		 	 //ERROR_LED_ON;
			 length = 1;
		 	 frame_count = 0;  // reset count
		 	  // return code
		 	 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
		 	 }
		 break;
	case CANMSG_SET_PARAM:
		 message_type_response = (CANMSG_RESPONSE | message_type);
		 if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = ALARM_PARAM_SIZE; 
		 	// value
			if (format){  // SDI FORMAT
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 1 << format;  // SD
			   	  }
		       else{
			   		MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   		MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // NO LOCK
			   		}
			}

		 else if ((MOb_buffer[MOB_index].buffer[1] == 0xFF) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
			MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];  
			restore_start = (MOb_buffer[MOB_index].buffer[5]);
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0xFF) && (MOb_buffer[MOB_index].buffer[2] == 0x08)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
			MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];  
			restore_start = (INVERT_DATA(MOb_buffer[MOB_index].buffer[5])) & BIT0;
			}
		 else{
		 	 //ERROR_LED_ON;
			 length = 1;
		 	 frame_count = 0;  // reset count
		 	  // return code
		 	 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
		 	 }
		 break;
	
	case CANMSG_GET_MENUSET_NAME:
		 message_type_response = (CANMSG_RESPONSE | message_type);
		 if (MOb_buffer[MOB_index].buffer[1] == 0x00){ //checking which menu
/*		 	 length = 1;
		 	 frame_count = 0;  // reset count
		 	  // return code
		 	 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
*/		 	 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_MENU_SET1();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
				 
		 	  }
		 else if (MOb_buffer[MOB_index].buffer[1] == 0x01){ //checking which menu
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_MENU_SET2();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	  }
		 
		 else{
		 	  //ERROR_LED_ON;
			  length = 1;
		 	  frame_count = 0;  // reset count
		 	  // return code
		 	  MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
			  }
		 break;
	case CANMSG_GET_MENU_COUNT:
		 message_type_response = (CANMSG_RESPONSE | message_type);
		 length = 3;
		 frame_count = 0;
		 
		 if (MOb_buffer[MOB_index].buffer[1] == 0x00){ //checking which menu
		 	// return code
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; 
		 	// which group is being reported
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x00
			// submenu count
			MOb_buffer[MOB_buffer_free].buffer[2] = 0x01;
			}
		 else if (MOb_buffer[MOB_index].buffer[1] == 0x01){ //checking which menu
		 	// return code
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; 
		 	// which group is being reported
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x01
			// submenu count
			MOb_buffer[MOB_buffer_free].buffer[2] = 0x03;
	  		}
		 
		 else {
		 	  //ERROR_LED_ON;
			  length = 1;
		 	  frame_count = 0;  // reset count
		 	  // return code
		 	  MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
		 	 
			  }
		 break;
	case CANMSG_GET_MENU_NAME:
		 message_type_response = (CANMSG_RESPONSE | message_type);
		 if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){ //checking which menu
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_MENU_NAME1();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	  }
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){ //checking which menu
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_MENU_NAME2();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	  }
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ //checking which menu
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_MENU_NAME3();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	  }
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ //checking which menu
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_MENU_NAME4();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	  }
		
	 	 else{
		 	  //ERROR_LED_ON;
			  length = 1;
		 	  frame_count = 0;  // reset count
		 	  // return code
		 	  MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
		 	 
			  }
		 break;
	case CANMSG_GET_MENU_OIDS:
		 message_type_response = (CANMSG_RESPONSE | message_type);
		 if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){ //checking which menu
		 	frame_count = MultiFrameMessageTransmission(Menu0OID, Menu0OID_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){ //checking which menu
		 	frame_count = MultiFrameMessageTransmission(Menu1OID, Menu1OID_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ //checking which menu
		 	frame_count = MultiFrameMessageTransmission(Menu2OID, Menu2OID_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ //checking which menu
		 	frame_count = MultiFrameMessageTransmission(Menu4OID, Menu4OID_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 
		  else {
		 	  //ERROR_LED_ON;
			  length = 1;
		 	  frame_count = 0;  // reset count
		 	  // return code
		 	  MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
		 	 
			  } 
		 break;
/*	case CANMSG_GET_ARRAY_ELEMENT:
		 message_type_response = (CANMSG_RESPONSE | message_type);
		 if ((MOb_buffer[MOB_index].buffer[1] == 6) && (MOb_buffer[MOB_index].buffer[2] == 1)){
		 	if (MOb_buffer[MOB_index].buffer[3] == 0)
			   NOP();
			if (MOb_buffer[MOB_index].buffer[3] == 1)
			   NOP();
			if (MOb_buffer[MOB_index].buffer[3] == 2)
			   NOP();
			if (MOb_buffer[MOB_index].buffer[3] == 3)
			   NOP();
			if (MOb_buffer[MOB_index].buffer[3] == 4)
			   NOP();
			if (MOb_buffer[MOB_index].buffer[3] == 5)
			   NOP();
			if (MOb_buffer[MOB_index].buffer[3] == 6)
			   NOP();
			   
			length = 7;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[3] = MOb_buffer[MOB_index].buffer[3]; 
		 	MOb_buffer[MOB_buffer_free].buffer[4] = INT16_PARAM_SIZE; 
		 	// value
			temp = MESSAGE_CREATOR_PARAMETER_HEADER_RESPONSE(6,1,MOb_buffer[MOB_index].buffer[3]);
			MOb_buffer[MOB_buffer_free].buffer[5] = (temp & 0xFF00) >> 8;
			MOb_buffer[MOB_buffer_free].buffer[6] = temp & 0x00FF;
			}
		else{
		//COM_ERROR_LED_ON;
		 length = 1;
		 frame_count = 0;  // reset count
		 // return code
		 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
		 }
		 break;*/
	
	case CANMSG_SET_ARRAY_ELEMENT:
		 message_type_response = (CANMSG_RESPONSE | message_type);
		 //COM_ERROR_LED_ON;
		 length = 1;
		 frame_count = 0;  // reset count
		 // return code
		 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
		 break;
	
	case CANMSG_REBOOT:
		 message_type_response = (CANMSG_RESPONSE | message_type);
		 length = 1;
		 frame_count = 0;
		 // return code
		 MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; 
		 reboot_device = YES;
		 break;
/*Ali-Rem Start
	case CANMSG_GET_SNMP_BASE:
		 message_type_response = (CANMSG_RESPONSE | message_type);
		 //COM_ERROR_LED_ON;
		 length = 1;
		 frame_count = 0;  // reset count
		 // return code
		 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
		 break;
Ali-Rem End */

//Ali-Add Start		 
   case CANMSG_GET_SNMP_BASE:
      message_type_response = (CANMSG_RESPONSE | message_type);
      
	  if (create_message == YES)
	  {
	     MESSAGE_CREATOR_GET_SNMP_BASE_RESPONSE();
		 create_message = NO;
	  }
				 
	  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	  mob_temp = MOB_index;
			  
	  if (flags == 1)
	     create_message = YES;
   
   break;
//Ali-Add End		 

/*Ali-Rem Start
	case CANMSG_GET_SNMP_OID:
		 message_type_response = (CANMSG_RESPONSE | message_type);
		 //COM_ERROR_LED_ON;
		 length = 1;
		 frame_count = 0;  // reset count
		 // return code
		 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
		 break;
Ali-Rem End */
		 
//Ali-Add Start
   case CANMSG_GET_SNMP_OID:
      message_type_response = (CANMSG_RESPONSE | message_type);
	   
	  if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x04))
	  {
	     if (create_message == YES)
		 {
	        MESSAGE_CREATOR_GET_SNMP_OID_02_04_RESPONSE();
		    create_message = NO;
	     }
				 
	     frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	     mob_temp = MOB_index;
			  
	     if (flags == 1)
	        create_message = YES;
	  }
	  else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x06))
	  {
	     if (create_message == YES)
		 {
	        MESSAGE_CREATOR_GET_SNMP_OID_01_06_RESPONSE();
		    create_message = NO;
	     }
				 
	     frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	     mob_temp = MOB_index;
			  
	     if (flags == 1)
	        create_message = YES;
	  }
	  else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x04))
	  {
	     if (create_message == YES)
		 {
	        MESSAGE_CREATOR_GET_SNMP_OID_01_04_RESPONSE();
		    create_message = NO;
	     }
				 
	     frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	     mob_temp = MOB_index;
			  
	     if (flags == 1)
	        create_message = YES;
	  }
	  else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x02))
	  {
	     if (create_message == YES)
		 {
	        MESSAGE_CREATOR_GET_SNMP_OID_01_02_RESPONSE();
		    create_message = NO;
	     }
				 
	     frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	     mob_temp = MOB_index;
			  
	     if (flags == 1)
	        create_message = YES;
	  }
	  else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x05))
	  {
	     if (create_message == YES)
		 {
	        MESSAGE_CREATOR_GET_SNMP_OID_01_05_RESPONSE();
		    create_message = NO;
	     }
				 
	     frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	     mob_temp = MOB_index;
			  
	     if (flags == 1)
	        create_message = YES;
	  }
	  else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x0B))
	  {
	     if (create_message == YES)
		 {
	        MESSAGE_CREATOR_GET_SNMP_OID_01_0B_RESPONSE();
		    create_message = NO;
	     }
				 
	     frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	     mob_temp = MOB_index;
			  
	     if (flags == 1)
	        create_message = YES;
	  }
	  else
	  {
	     length = 3;
		 frame_count = 0;
		 MOb_buffer[MOB_buffer_free].buffer[0] = 0x11; // return code == OGP_PARAM_NOTFOUND
		  
		 // OID for which the value will be provided
		 MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; 
		 MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; 
      }
   break;
//Ali-Add End
		 
/*Ali-Rem Start
	case CANMSG_GET_SNMP_TRAP:
		 message_type_response = (CANMSG_RESPONSE | message_type);
		 //COM_ERROR_LED_ON;
		 length = 1;
		 frame_count = 0;  // reset count
		 // return code
		 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
		 break;
Ali-Rem End */

//Ali-Add Start
	case CANMSG_GET_SNMP_TRAP:
      message_type_response = (CANMSG_RESPONSE | message_type);
	   
	  if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x04))
	  {
	     if (create_message == YES)
		 {
	        MESSAGE_CREATOR_GET_SNMP_TRAP_02_04_RESPONSE();
		    create_message = NO;
	     }
				 
	     frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	     mob_temp = MOB_index;
			  
	     if (flags == 1)
	        create_message = YES;
	  }
	  else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x05))
	  {
	     if (create_message == YES)
		 {
	        MESSAGE_CREATOR_GET_SNMP_TRAP_01_05_RESPONSE();
		    create_message = NO;
	     }
				 
	     frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	     mob_temp = MOB_index;
			  
	     if (flags == 1)
	        create_message = YES;
	  }
	  else
	  {
	     length = 3;
		 frame_count = 0;
		 MOb_buffer[MOB_buffer_free].buffer[0] = 0x11; // return code == OGP_PARAM_NOTFOUND
		  
		 // OID for which the value will be provided
		 MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; 
		 MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; 
      }
   break;
//Ali-Add End
	case CANMSG_START_UPGRADE:
		 message_type_response = (CANMSG_RESPONSE | message_type);
		 length = 3;
		 frame_count = 0;
		 MOb_buffer[MOB_buffer_free].buffer[0] = CAN_UPGRADE_WAIT;
		 MOb_buffer[MOB_buffer_free].buffer[1] = 0x03;
		 MOb_buffer[MOB_buffer_free].buffer[2] = 0xE8;
		 reboot_device = YES;
		 upgrade_device = YES;
		 break;
	
/*	case OGP_GET_MENU_STATE:
		if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){ //checking which menu
		 	length = 4;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = 2; 
		 	}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){ //checking which menu
		 	length = 4;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = 2; 
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ //checking which menu
		 	length = 4;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = 2; 
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ //checking which menu
		 	length = 4;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = 2; 
		 	}
		else{
		 	length = 4;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = 0; 
		 	}
		break;*/
	default:
	 	message_type_response = (CANMSG_RESPONSE | message_type);
		//COM_ERROR_LED_ON;
		length = 1;
		frame_count = 0;  // reset count
		// return code
		MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
		}
}
/****************************************************************************
void SAVE_INFORMATION_EEPROM(void)
{
	
 SAVE_DATA(10, 0xAA);
 
 WDR();
 
 SAVE_DATA(13, calibration);      // how the voiceover is mixed
 
 WDR();
 
 SAVE_DATA(14, tone_generation);  // dim level1
 
 WDR();
 }
/*************************************************************************
void RESTORE_INFORMATION_EEPROM(void)
{
 if (EEPROMread(10) == 0xAA){
 	
	WDR();
	calibration  = 	EEPROMread(13);
 	tone_generation = EEPROMread(14);
    WDR();
	}

}
**************************************************************************/		
/*const char ParamWebsite_Message[] = {0x00, 0x01, 0x04, 18, chw, chw, chw, DOT, chw, cha, chr, chd, DASH, chb, che, chc, chk, DOT,
	 					   chc, cho, chm, NULL};
*/
void MESSAGE_CREATOR_WEBSITE_RESPONSE(void)
{
 int string_length, i = 0;
 __flash char *p = "www.ward-beck.com";
 
 string_length = cstrlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x01;
 *(Current_Message + 2) = 0x04;
 *(Current_Message + 3) = string_length + 1;
 //*(Current_Message + 4) = "www.ward-beck.com";
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
}
/***************************************************************************
// Website 
const char ParameterWebsite_Message[] = {0x00, 0x01, 0x04, 17, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x00, WIDGET_TEXT_ENTRY, 8, chW, che, chb, chs, chi, cht, che, NULL, NULL_CONSTRAINT, 0};
*/
void MESSAGE_CREATOR_WEBSITE(void)
{
 int string_length, i = 0;
 char version_number = 2;
 __flash char *p = "Website";
 
 string_length = cstrlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x01;
 *(Current_Message + 2) = 0x04;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = STRING_PARAM_TYPE;
 *(Current_Message + 6) = STRING_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = string_length;
 *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
 *(Current_Message + 10) = string_length + 1;
 while (i < string_length){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length) = NULL;
 *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
 *(Current_Message + 11 + string_length + 2) = 0;
 *(Current_Message + 3) = string_length + 7 + 3;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/*******************************************************************
const char ParamManuName_Message[] = {0x00, 0x01, 0x02, 18, chW, cha, chr, chd, DASH, chB, che, chc, chk, 
	 						   SPACE, chS, chy, chs, cht, che, chm, chs, NULL};
*/							   
void MESSAGE_CREATOR_SUPPLIER_RESPONSE(void)
{
 int string_length, i = 0;
#ifdef WARD_BECK 
 __flash char *p = "Ward-Beck Systems";
#endif
#ifdef COBALT 
 __flash char *p = "Cobalt Digital";
#endif
 
 string_length = cstrlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x01;
 *(Current_Message + 2) = 0x02;
 *(Current_Message + 3) = string_length + 1;
 //*(Current_Message + 4) = "www.ward-beck.com";
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
}
/*********************************************************************/
void MESSAGE_CREATOR_SUPPLIER(void)
{
 int string_length, i = 0;
 char version_number = 2;
 __flash char *p = "Supplier";
 
 string_length = cstrlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x01;
 *(Current_Message + 2) = 0x02;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = STRING_PARAM_TYPE;
 *(Current_Message + 6) = STRING_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = string_length;
 *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
 *(Current_Message + 10) = string_length + 1;
 while (i < string_length){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length) = NULL;
 *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
 *(Current_Message + 11 + string_length + 2) = 0;
 *(Current_Message + 3) = string_length + 7 + 3;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/**************************************************************************
const char ParamProductName_Message[] = {0x00, 0x01, 0x05, 8, chM, NO6, NO2, NO0, NO5, chC, chR, NULL};
*/
void MESSAGE_CREATOR_PRODUCT_RESPONSE(void)
{
 int string_length, i = 0;
#ifdef WARD_BECK
 __flash char *p = "AV6202A";
#endif
#ifdef COBALT
 __flash char *p = "9233";
#endif
 
 string_length = cstrlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x01;
 *(Current_Message + 2) = 0x05;
 *(Current_Message + 3) = string_length + 1;
 //*(Current_Message + 4) = "www.ward-beck.com";
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
}
/*******************************************************************
// Product ID 
const char ParameterProduct_Message[] = {0x00, 0x01, 0x05, 17, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x02, WIDGET_TEXT_DISPLAY, 8, chP, chr, cho, chd, chu, chc, cht, NULL, NULL_CONSTRAINT, 0};
*/
void MESSAGE_CREATOR_PRODUCT(void)
{
 int string_length, i = 0;
 char version_number = 2;
 __flash char *p = "Product";
 
 string_length = cstrlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x01;
 *(Current_Message + 2) = 0x05;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = STRING_PARAM_TYPE;
 *(Current_Message + 6) = STRING_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
 *(Current_Message + 10) = string_length + 1;
 while (i < string_length){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length) = NULL;
 *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
 *(Current_Message + 11 + string_length + 2) = 0;
 *(Current_Message + 3) = string_length + 7 + 3;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/***********************************************************************
char ParamSoftwareRev_Message[] = {0x00, 0x01, 0x0B, 5, NO1, DOT, NO0, 0x30+SOFTWARE_VERSION, NULL};
*/
void MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE(void)
{
 int string_length, i = 0;
//Ali-Rem __flash char *p = "1.00";
 __flash char *p = "2.00"; //Ali-Add
 
 string_length = cstrlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x01;
 *(Current_Message + 2) = 0x0B;
 *(Current_Message + 3) = string_length + 1;
 //*(Current_Message + 4) = "www.ward-beck.com";
 while (i < string_length){
 	   if (i == 3)
	   	  *(Current_Message + 4 + i) = 0x30 + SOFTWARE_VERSION;
	   else
	      *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
}
/***************************************************************
// Software Revision
const char ParameterSoftware_Message[] = {0x00, 0x01, 0x0B, 22, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x02, WIDGET_TEXT_DISPLAY, 13, chS, cho, chf, cht, chw, cha, chr, che, SPACE, 
							chR, che, chv, NULL, NULL_CONSTRAINT, 0};
*/
void MESSAGE_CREATOR_SOFTWARE_REVISION(void)
{
 int string_length, i = 0;
 char version_number = 2;
 __flash char *p = "Software Rev";
 
 string_length = cstrlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x01;
 *(Current_Message + 2) = 0x0B;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = STRING_PARAM_TYPE;
 *(Current_Message + 6) = STRING_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
 *(Current_Message + 10) = string_length + 1;
 while (i < string_length){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length) = NULL;
 *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
 *(Current_Message + 11 + string_length + 2) = 0;
 *(Current_Message + 3) = string_length + 7 + 3;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/***********************************************************************/
void MESSAGE_CREATOR_NAME_RESPONSE(void)
{
 int string_length, i = 0;
 __flash char *p = "Analog Video Distribution Amplifier";
 
 string_length = cstrlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x01;
 *(Current_Message + 2) = 0x06;
 *(Current_Message + 3) = string_length + 1;
 //*(Current_Message + 4) = "www.ward-beck.com";
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
}
/****************************************************************
// Product Name 
const char ParameterName_Message[] = {0x00, 0x01, 0x06, 14, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x02, WIDGET_TEXT_DISPLAY, 5, chN, cha, chm, che, NULL, NULL_CONSTRAINT, 0};
*/
void MESSAGE_CREATOR_NAME(void)
{
 int string_length, i = 0;
 char version_number = 2;
 __flash char *p = "Name";
 
 string_length = cstrlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x01;
 *(Current_Message + 2) = 0x06;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = STRING_PARAM_TYPE;
 *(Current_Message + 6) = STRING_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
 *(Current_Message + 10) = string_length + 1;
 while (i < string_length){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length) = NULL;
 *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
 *(Current_Message + 11 + string_length + 2) = 0;
 *(Current_Message + 3) = string_length + 7 + 3;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/*******************************************************************************/
void MESSAGE_CREATOR_PARAMETER_24(void)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 0;
 __flash char *p = "Video Status";
 
// int string_length_entries[P21_ENTRIES];
// int value[P21_ENTRIES];
// __flash char *p_entries[P21_ENTRIES];
 
 string_length_parameter = cstrlen(p);
 
 p21_entries[0] = "No Video Detected";
 p21_value[0] = 0x0002;
 p21_string_length_entries[0] = cstrlen(p21_entries[0]);
 
 p21_entries[1] = "NTSC";
 p21_value[1] = 0x0100;
 p21_string_length_entries[1] = cstrlen(p21_entries[1]);
 
 p21_entries[2] = "PAL";
 p21_value[2] = 0x0200;
 p21_string_length_entries[2] = cstrlen(p21_entries[2]);
 
 p21_entries[3] = "480p";
 p21_value[3] = 0x0300;
 p21_string_length_entries[3] = cstrlen(p21_entries[3]);
  
 p21_entries[4] = "576p";
 p21_value[4] = 0x0400;
 p21_string_length_entries[4] = cstrlen(p21_entries[4]);
 
 p21_entries[5] = "720p";
 p21_value[5] = 0x0500;
 p21_string_length_entries[5] = cstrlen(p21_entries[5]);
 
 p21_entries[6] = "1080i";
 p21_value[6] = 0x0600;
 p21_string_length_entries[6] = cstrlen(p21_entries[6]);
 
 p21_entries[7] = "1080p";
 p21_value[7] = 0x0700;
 p21_string_length_entries[7] = cstrlen(p21_entries[7]);
  
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x02;
 *(Current_Message + 2) = 0x04;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_PARAM_TYPE;
 *(Current_Message + 6) = INT16_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
 *(Current_Message + 10) = string_length_parameter + 1;
 i = 0;
 while (i < string_length_parameter){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length_parameter) = NULL;
 *(Current_Message + 11 + string_length_parameter + 1) = ALARM_TABLE;
 *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
 *(Current_Message + 11 + string_length_parameter + 3) = P21_ENTRIES;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 Message_counter = 0;
 while (Message_counter < P21_ENTRIES){
 	  WDR();
	  *(Current_Message + offset + running_total + 0) = (p21_value[Message_counter] & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (p21_value[Message_counter] & 0x00FF);  
 	  *(Current_Message + offset + running_total + 2) = p21_string_length_entries[Message_counter] + 1;  
 	  i = 0;
	  while (i < p21_string_length_entries[Message_counter]){
 	   		WDR();
	   		*(Current_Message + offset + running_total + 3 + i) = *(p21_entries[Message_counter]+i);
	   		i++;
	   		}
 	  *(Current_Message + offset + running_total + 3 + i) = NULL;
	  running_total = running_total + i + 4;
	  Message_counter++;
 	  }
	   
 *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
 *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
 
 Current_Message_Parameter.length = *(Current_Message + 3) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/*************************************************************************************
#define P22_ENTRIES 4
void MESSAGE_CREATOR_PARAMETER_22(void)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 __flash char *p = "External AES Input 1";
 
 int string_length_entries[P22_ENTRIES];
 int value[P22_ENTRIES];
 __flash char *p_entries[P22_ENTRIES];
 
 string_length_parameter = cstrlen(p);
 
 p_entries[0] = "Unlocked";
 value[0] = 0x0000;
 string_length_entries[0] = cstrlen(p_entries[0]);
 
 p_entries[1] = "Locked-PCM";
 value[1] = 0x0001;
 string_length_entries[1] = cstrlen(p_entries[1]);
 
 p_entries[2] = "Locked-Dolby E";
 value[2] = 0x0002;
 string_length_entries[2] = cstrlen(p_entries[2]);
 
 p_entries[3] = "Locked-Dolby AC3";
 value[3] = 0x0003;
 string_length_entries[3] = cstrlen(p_entries[3]);
 
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x02;
 *(Current_Message + 2) = 0x02;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_PARAM_TYPE;
 *(Current_Message + 6) = INT16_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
 //*(Current_Message + 9) = WIDGET_ICON_DISPLAY;
 *(Current_Message + 10) = string_length_parameter + 1;
 i = 0;
 while (i < string_length_parameter){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length_parameter) = NULL;
 *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
 *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
 *(Current_Message + 11 + string_length_parameter + 3) = P22_ENTRIES;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 while (j < P22_ENTRIES){
 	  
	  WDR();
	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
 	  *(Current_Message + offset + running_total + 2) = string_length_entries[j] + 1;  
 	  i = 0;
	  while (i < string_length_entries[j]){
 	   		WDR();
	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
	   		i++;
	   		}
 	  *(Current_Message + offset + running_total + 3 + i) = NULL;
	  running_total = running_total + i + 4;
	  j++;
 	  }
	   
 *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
 *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
 
 Current_Message_Parameter.length = *(Current_Message + 3) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/*******************************************************************************
#define P23_ENTRIES 4
void MESSAGE_CREATOR_PARAMETER_23(void)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 __flash char *p = "External AES Input 2";
 
 int string_length_entries[P23_ENTRIES];
 int value[P23_ENTRIES];
 __flash char *p_entries[P23_ENTRIES];
 
 string_length_parameter = cstrlen(p);
 
 p_entries[0] = "Unlocked";
 value[0] = 0x0000;
 string_length_entries[0] = cstrlen(p_entries[0]);
 
 p_entries[1] = "Locked-PCM";
 value[1] = 0x0001;
 string_length_entries[1] = cstrlen(p_entries[1]);
 
 p_entries[2] = "Locked-Dolby E";
 value[2] = 0x0002;
 string_length_entries[2] = cstrlen(p_entries[2]);
 
 p_entries[3] = "Locked-Dolby AC3";
 value[3] = 0x0003;
 string_length_entries[3] = cstrlen(p_entries[3]);
 
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x02;
 *(Current_Message + 2) = 0x03;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_PARAM_TYPE;
 *(Current_Message + 6) = INT16_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
 *(Current_Message + 10) = string_length_parameter + 1;
 i = 0;
 while (i < string_length_parameter){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length_parameter) = NULL;
 *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
 *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
 *(Current_Message + 11 + string_length_parameter + 3) = P23_ENTRIES;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 while (j < P23_ENTRIES){
 	  
	  WDR();
	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
 	  *(Current_Message + offset + running_total + 2) = string_length_entries[j] + 1;  
 	  i = 0;
	  while (i < string_length_entries[j]){
 	   		WDR();
	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
	   		i++;
	   		}
 	  *(Current_Message + offset + running_total + 3 + i) = NULL;
	  running_total = running_total + i + 4;
	  j++;
 	  }
	   
 *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
 *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
 
 Current_Message_Parameter.length = *(Current_Message + 3) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/*****************************************************************************
#define P2D_ENTRIES 21
void MESSAGE_CREATOR_PARAMETER_2D(void)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 0;
 __flash char *p = "VANC Detected";
 
 int string_length_entries;
 __flash char *p_entries[P2D_ENTRIES];
 
 string_length_parameter = cstrlen(p);
 
 p_entries[0] = "Not Detected";
 p_entries[1] = "Line 1";
 p_entries[2] = "Line 2";
 p_entries[3] = "Line 3";
 p_entries[4] = "Line 4";
 p_entries[5] = "Line 5";
 p_entries[6] = "Line 6";
 p_entries[7] = "Line 7";
 p_entries[8] = "Line 8";
 p_entries[9] = "Line 9";
 p_entries[10] = "Line 10";
 p_entries[11] = "Line 11";
 p_entries[12] = "Line 12";
 p_entries[13] = "Line 13";
 p_entries[14] = "Line 14";
 p_entries[15] = "Line 15";
 p_entries[16] = "Line 16";
 p_entries[17] = "Line 17";
 p_entries[18] = "Line 18";
 p_entries[19] = "Line 19";
 p_entries[20] = "Line 20";
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x02;
 *(Current_Message + 2) = 0x0D;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_PARAM_TYPE;
 *(Current_Message + 6) = INT16_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
 *(Current_Message + 10) = string_length_parameter + 1;
 i = 0;
 while (i < string_length_parameter){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length_parameter) = NULL;
 *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
 *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
 *(Current_Message + 11 + string_length_parameter + 3) = P2D_ENTRIES;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 while (j < P2D_ENTRIES){
 	  string_length_entries = cstrlen(p_entries[j]);
   	  WDR();
	  *(Current_Message + offset + running_total + 0) = (j & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (j & 0x00FF);  
 	  *(Current_Message + offset + running_total + 2) = string_length_entries + 1;  
 	  i = 0;
	  while (i < string_length_entries){
 	   		WDR();
	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
	   		i++;
	   		}
 	  *(Current_Message + offset + running_total + 3 + i) = NULL;
	  running_total = running_total + i + 4;
	  j++;
 	  }
	   
 *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
 *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
 
 Current_Message_Parameter.length = *(Current_Message + 3) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/******************************************************************************/
#define P2E_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_2E(void)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 __flash char *p = "VANC Line Number";
 
 int string_length_entries[P2E_ENTRIES];
 int value[P2E_ENTRIES];
 char *p_entries[P2E_ENTRIES];
 int lower, upper, step;
 
 string_length_parameter = cstrlen(p);
 
 lower = 0x0000;
 upper = 0x07FF;
 step = 1;
  
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x02;
 *(Current_Message + 2) = 0x0E;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_PARAM_TYPE;
 *(Current_Message + 6) = INT16_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
 *(Current_Message + 10) = string_length_parameter + 1;
 i = 0;
 while (i < string_length_parameter){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length_parameter) = NULL;
 *(Current_Message + 11 + string_length_parameter + 1) = RANGE_CONSTRAINT;
 *(Current_Message + 11 + string_length_parameter + 2) = 6;  //ENTRIES LENGTH
 *(Current_Message + 11 + string_length_parameter + 3) = (lower & 0xFF00) >> 8;  
 *(Current_Message + 11 + string_length_parameter + 4) = (lower & 0x00FF);  
 *(Current_Message + 11 + string_length_parameter + 5) = (upper & 0xFF00) >> 8;  
 *(Current_Message + 11 + string_length_parameter + 6) = (upper & 0x00FF);  
 *(Current_Message + 11 + string_length_parameter + 7) = (step & 0xFF00) >> 8;  
 *(Current_Message + 11 + string_length_parameter + 8) = (step & 0x00FF);  
 	    
 *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 8;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/******************************************************************************
// EMBEDDED INPUT
const char Parameter2F_Message[] = {0x00, 0x02, 0x0F, 24, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_TEXT_DISPLAY, 15, 
							chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chu, chd, chi, cho, NULL, NULL_CONSTRAINT, 0};

*/
#define P2F_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_2F(void)
{
 int string_length, i = 0;
 char version_number = 2;
 __flash char *p = "Embedded Audio";
 
 string_length = cstrlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x02;
 *(Current_Message + 2) = 0x0F;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = STRING_PARAM_TYPE;
 *(Current_Message + 6) = STRING_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
 *(Current_Message + 10) = string_length + 1;
 while (i < string_length){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length) = NULL;
 *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
 *(Current_Message + 11 + string_length + 2) = 0;
 *(Current_Message + 3) = string_length + 7 + 3;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/*****************************************************************************
void MESSAGE_CREATOR_PARAMETER_2F_RESPONSE(void)
{
 int string_length, i = 0;
 char *p = "EEPP  ----  ----  ----";
 
 string_length = strlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x02;
 *(Current_Message + 2) = 0x0F;
 *(Current_Message + 3) = string_length + 1;
 //*(Current_Message + 4) = "www.ward-beck.com";
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
}
/******************************************************************************
#define P210_ENTRIES 25
void MESSAGE_CREATOR_PARAMETER_210(void)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 0;
 char *p = "Configuration";
 
 int string_length_entries;
 char *p_entries[P210_ENTRIES];
 
 string_length_parameter = strlen(p);
 
 p_entries[0] = "No Metadata";
 p_entries[1] = "5.1+2";
 p_entries[2] = "5.1+2x1";
 p_entries[3] = "4+4";
 p_entries[4] = "4+2x2";
 p_entries[5] = "4+2+2x1";
 p_entries[6] = "4+4x1";
 p_entries[7] = "4x2";
 p_entries[8] = "3x2+2x1";
 p_entries[9] = "2x2+4x1";
 p_entries[10] = "2+6x1";
 p_entries[11] = "8x1";
 p_entries[12] = "5.1";
 p_entries[13] = "4+2";
 p_entries[14] = "4+2x1";
 p_entries[15] = "3x2";
 p_entries[16] = "2x2+2x1";
 p_entries[17] = "2+4x1";
 p_entries[18] = "6x1";
 p_entries[19] = "4";
 p_entries[20] = "2+2";
 p_entries[21] = "2+2x1";
 p_entries[22] = "4x1";
 p_entries[23] = "7.1";
 p_entries[24] = "7.1 Screen";
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x02;
 *(Current_Message + 2) = 0x10;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_PARAM_TYPE;
 *(Current_Message + 6) = INT16_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
 *(Current_Message + 10) = string_length_parameter + 1;
 i = 0;
 while (i < string_length_parameter){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length_parameter) = NULL;
 *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
 *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
 *(Current_Message + 11 + string_length_parameter + 3) = P210_ENTRIES;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 while (j < P210_ENTRIES){
 	  string_length_entries = strlen(p_entries[j]);
   	  WDR();
	  *(Current_Message + offset + running_total + 0) = (j & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (j & 0x00FF);  
 	  *(Current_Message + offset + running_total + 2) = string_length_entries + 1;  
 	  i = 0;
	  while (i < string_length_entries){
 	   		WDR();
	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
	   		i++;
	   		}
 	  *(Current_Message + offset + running_total + 3 + i) = NULL;
	  running_total = running_total + i + 4;
	  j++;
 	  }
	   
 *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
 *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
 
 Current_Message_Parameter.length = *(Current_Message + 3) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/**********************************************************************************
#define P214_ENTRIES 17
void MESSAGE_CREATOR_PARAMETER_214(void)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 0;
 char *p = "Frame Rate";
 
 int string_length_entries;
 char *p_entries[P214_ENTRIES];
 
 string_length_parameter = strlen(p);
 
 p_entries[0] = " ";
 p_entries[1] = "Reserved";
 p_entries[2] = "23.98 Hz";
 p_entries[3] = "24 Hz";
 p_entries[4] = "25 Hz";
 p_entries[5] = "29.97 Hz";
 p_entries[6] = "30 Hz";
 p_entries[7] = "Reserved";
 p_entries[8] = "Reserved";
 p_entries[9] = "Reserved";
 p_entries[10] = "Reserved";
 p_entries[11] = "Reserved";
 p_entries[12] = "Reserved";
 p_entries[13] = "Reserved";
 p_entries[14] = "Reserved";
 p_entries[15] = "Reserved";
 p_entries[16] = "Reserved";
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x02;
 *(Current_Message + 2) = 0x14;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_PARAM_TYPE;
 *(Current_Message + 6) = INT16_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
 *(Current_Message + 10) = string_length_parameter + 1;
 i = 0;
 while (i < string_length_parameter){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length_parameter) = NULL;
 *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
 *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
 *(Current_Message + 11 + string_length_parameter + 3) = P214_ENTRIES;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 while (j < P214_ENTRIES){
 	  string_length_entries = strlen(p_entries[j]);
 	  WDR();
	  *(Current_Message + offset + running_total + 0) = (j & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (j & 0x00FF);  
 	  *(Current_Message + offset + running_total + 2) = string_length_entries + 1;  
 	  i = 0;
	  while (i < string_length_entries){
 	   		WDR();
	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
	   		i++;
	   		}
 	  *(Current_Message + offset + running_total + 3 + i) = NULL;
	  running_total = running_total + i + 4;
	  j++;
 	  }
	   
 *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
 *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
 
 Current_Message_Parameter.length = *(Current_Message + 3) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/*******************************************************************************
#define P215_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_215(void)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Revision id";
 
 int string_length_entries[P215_ENTRIES];
 int value[P215_ENTRIES];
 char *p_entries[P215_ENTRIES];
 int lower, upper, step;
 
 string_length_parameter = strlen(p);
 
 lower = 0;
 upper = 15;
 step = 1;
  
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x02;
 *(Current_Message + 2) = 0x15;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_PARAM_TYPE;
 *(Current_Message + 6) = INT16_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
 *(Current_Message + 10) = string_length_parameter + 1;
 i = 0;
 while (i < string_length_parameter){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length_parameter) = NULL;
 *(Current_Message + 11 + string_length_parameter + 1) = RANGE_CONSTRAINT;
 *(Current_Message + 11 + string_length_parameter + 2) = 6;  //ENTRIES LENGTH
 *(Current_Message + 11 + string_length_parameter + 3) = (lower & 0xFF00) >> 8;  
 *(Current_Message + 11 + string_length_parameter + 4) = (lower & 0x00FF);  
 *(Current_Message + 11 + string_length_parameter + 5) = (upper & 0xFF00) >> 8;  
 *(Current_Message + 11 + string_length_parameter + 6) = (upper & 0x00FF);  
 *(Current_Message + 11 + string_length_parameter + 7) = (step & 0xFF00) >> 8;  
 *(Current_Message + 11 + string_length_parameter + 8) = (step & 0x00FF);  
 	    
 *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 8;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/****************************************************************************
#define P216_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_216(void)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Originator id";
 
 int string_length_entries[P216_ENTRIES];
 int value[P216_ENTRIES];
 char *p_entries[P216_ENTRIES];
 int lower, upper, step;
 
 string_length_parameter = strlen(p);
 
 lower = 0;
 upper = 15;
 step = 1;
  
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x02;
 *(Current_Message + 2) = 0x16;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_PARAM_TYPE;
 *(Current_Message + 6) = INT16_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
 *(Current_Message + 10) = string_length_parameter + 1;
 i = 0;
 while (i < string_length_parameter){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length_parameter) = NULL;
 *(Current_Message + 11 + string_length_parameter + 1) = RANGE_CONSTRAINT;
 *(Current_Message + 11 + string_length_parameter + 2) = 6;  //ENTRIES LENGTH
 *(Current_Message + 11 + string_length_parameter + 3) = (lower & 0xFF00) >> 8;  
 *(Current_Message + 11 + string_length_parameter + 4) = (lower & 0x00FF);  
 *(Current_Message + 11 + string_length_parameter + 5) = (upper & 0xFF00) >> 8;  
 *(Current_Message + 11 + string_length_parameter + 6) = (upper & 0x00FF);  
 *(Current_Message + 11 + string_length_parameter + 7) = (step & 0xFF00) >> 8;  
 *(Current_Message + 11 + string_length_parameter + 8) = (step & 0x00FF);  
 	    
 *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 8;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/***********************************************************************************
#define P51_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_51(void)
{
 int string_length, i = 0;
 char version_number = 2;
 char *p = "Raw Data";
 
 string_length = strlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x05;
 *(Current_Message + 2) = 0x01;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = STRING_PARAM_TYPE;
 *(Current_Message + 6) = STRING_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_PAGE_TAB;
 *(Current_Message + 10) = string_length + 1;
 while (i < string_length){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length) = NULL;
 *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
 *(Current_Message + 11 + string_length + 2) = 0;
 *(Current_Message + 3) = string_length + 7 + 3;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/***************************************************************************************
#define P52_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_52(void)
{
 int string_length, i = 0;
 char version_number = 2;
 char *p = "Metadata";
 
 string_length = strlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x05;
 *(Current_Message + 2) = 0x02;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = STRING_PARAM_TYPE;
 *(Current_Message + 6) = STRING_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_TITLE_HEADER;
 *(Current_Message + 10) = string_length + 1;
 while (i < string_length){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length) = NULL;
 *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
 *(Current_Message + 11 + string_length + 2) = 0;
 *(Current_Message + 3) = string_length + 7 + 3;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/******************************************************************************
#define P52_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_52_RESPONSE(void)
{
 int string_length, i = 0;
 char version_number = 2;
 char *p = "Dolby AC-3";
 
 string_length = strlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x05;
 *(Current_Message + 2) = 0x02;
 *(Current_Message + 3) = string_length + 1;
 //*(Current_Message + 4) = "www.ward-beck.com";
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 }
/******************************************************************************
#define P52_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_615_715_RESPONSE(unsigned char OID1, unsigned char OID2)
{
 int string_length, i = 0;
 char version_number = 2;
 char *p = "Dolby AC-3";
 
 string_length = strlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 3) = string_length + 1;
 //*(Current_Message + 4) = "www.ward-beck.com";
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 }
/******************************************************************************
#define P53_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_53(void)
{
 int string_length, i = 0;
 char version_number = 2;
 char *p = "Dolby E";
 
 string_length = strlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x05;
 *(Current_Message + 2) = 0x03;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = STRING_PARAM_TYPE;
 *(Current_Message + 6) = STRING_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_PAGE_TAB;
 *(Current_Message + 10) = string_length + 1;
 while (i < string_length){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length) = NULL;
 *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
 *(Current_Message + 11 + string_length + 2) = 0;
 *(Current_Message + 3) = string_length + 7 + 3;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/**************************************************************************
#define P54_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_54(void)
{
 int string_length, i = 0;
 char version_number = 2;
 char *p = "PGM 1";
 
 string_length = strlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x05;
 *(Current_Message + 2) = 0x04;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = STRING_PARAM_TYPE;
 *(Current_Message + 6) = STRING_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_PAGE_TAB;
 *(Current_Message + 10) = string_length + 1;
 while (i < string_length){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length) = NULL;
 *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
 *(Current_Message + 11 + string_length + 2) = 0;
 *(Current_Message + 3) = string_length + 7 + 3;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/******************************************************************************
#define P55_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_55(void)
{
 int string_length, i = 0;
 char version_number = 2;
 char *p = "PGM 2";
 
 string_length = strlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x05;
 *(Current_Message + 2) = 0x05;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = STRING_PARAM_TYPE;
 *(Current_Message + 6) = STRING_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_PAGE_TAB;
 *(Current_Message + 10) = string_length + 1;
 while (i < string_length){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length) = NULL;
 *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
 *(Current_Message + 11 + string_length + 2) = 0;
 *(Current_Message + 3) = string_length + 7 + 3;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/*****************************************************************************
#define P56_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_56(void)
{
 int string_length, i = 0;
 char version_number = 2;
 char *p = "Dolby E";
 
 string_length = strlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x05;
 *(Current_Message + 2) = 0x06;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = STRING_PARAM_TYPE;
 *(Current_Message + 6) = STRING_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_TITLE_HEADER;
 *(Current_Message + 10) = string_length + 1;
 while (i < string_length){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length) = NULL;
 *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
 *(Current_Message + 11 + string_length + 2) = 0;
 *(Current_Message + 3) = string_length + 7 + 3;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/******************************************************************************
#define P57_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_57(void)
{
 int string_length, i = 0;
 char version_number = 2;
 char *p = "Dolby E";
 
 string_length = strlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x05;
 *(Current_Message + 2) = 0x07;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = STRING_PARAM_TYPE;
 *(Current_Message + 6) = STRING_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_LINE_ONLY;
 *(Current_Message + 10) = string_length + 1;
 while (i < string_length){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length) = NULL;
 *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
 *(Current_Message + 11 + string_length + 2) = 0;
 *(Current_Message + 3) = string_length + 7 + 3;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
#ifdef M6205A
/*********************************************************************************
#define P61_ENTRIES 8
void MESSAGE_CREATOR_PARAMETER_HEADER(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = " ";
 
 int string_length_entries;
 int value[P61_ENTRIES];
 char *p_entries[P61_ENTRIES];
 
 string_length_parameter = strlen(p);
 
 p_entries[0] = "PGM 1";
 p_entries[1] = "PGM 2";
 p_entries[2] = "PGM 3";
 p_entries[3] = "PGM 4";
 p_entries[4] = "PGM 5";
 p_entries[5] = "PGM 6";
 p_entries[6] = "PGM 7";
 p_entries[7] = "PGM 8";
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_ARRAY_TYPE;
 //*(Current_Message + 6) = P61_ENTRIES*2;
 *(Current_Message + 6) = max_programs*2;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_ARRAY_HEADER_HORIZONTAL;
 *(Current_Message + 10) = string_length_parameter + 1;
 i = 0;
 while (i < string_length_parameter){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length_parameter) = NULL;
 *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
 *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
 //*(Current_Message + 11 + string_length_parameter + 3) = P61_ENTRIES;  //ENTRIES LENGTH
 *(Current_Message + 11 + string_length_parameter + 3) = max_programs;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 //while (j < P61_ENTRIES){
 while (j < max_programs){
 	  string_length_entries = strlen(p_entries[j]);
 	  WDR();
	  *(Current_Message + offset + running_total + 0) = (j & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (j & 0x00FF);  
 	  *(Current_Message + offset + running_total + 2) = string_length_entries + 1;  
 	  i = 0;
	  while (i < string_length_entries){
 	   		WDR();
	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
	   		i++;
	   		}
 	  *(Current_Message + offset + running_total + 3 + i) = NULL;
	  running_total = running_total + i + 4;
	  j++;
 	  }
	   
 *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
 *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
 
 Current_Message_Parameter.length = *(Current_Message + 3) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/**********************************************************************************
unsigned int MESSAGE_CREATOR_PARAMETER_HEADER_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Channel";
 
 int value[P61_ENTRIES];
 
 string_length_parameter = strlen(p);
 
 value[0] = 0;
 value[1] = 1;
 value[2] = 2;
 value[3] = 3;
 value[4] = 4;
 value[5] = 5;
 value[6] = 6;
 value[7] = 7;
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 //*(Current_Message + 3) = P61_ENTRIES;
 *(Current_Message + 3) = max_programs;
 offset = 3;
 running_total = 1;
 i = 0;
 //while (j < P61_ENTRIES){
 while (j < max_programs){
   	   WDR();
	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
 	  running_total = running_total + 2;
	  j++;
	  }
	   
 //Current_Message_Parameter.length = (P61_ENTRIES*2) +4;
 Current_Message_Parameter.length = (max_programs*2) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
 return value[index];
}
/**************************************************************************************************
#define P62_ENTRIES 9
void MESSAGE_CREATOR_PARAMETER_ACMOD(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "ac3_acmod";
 
 char *p_entries[P62_ENTRIES];
 int string_length_entries;
 
 string_length_parameter = strlen(p);
 
 p_entries[0] = "";
 p_entries[1] = "Reserved";
 p_entries[2] = "1/0";
 p_entries[3] = "2/0";
 p_entries[4] = "3/0";
 p_entries[5] = "2/1";
 p_entries[6] = "3/1";
 p_entries[7] = "2/2";
 p_entries[8] = "3/2";
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_ARRAY_TYPE;
 //*(Current_Message + 6) = P61_ENTRIES*2;
 *(Current_Message + 6) = max_programs*2;
 *(Current_Message + 7) = ACCESS_READWRITE;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
 *(Current_Message + 10) = string_length_parameter + 1;
 i = 0;
 while (i < string_length_parameter){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length_parameter) = NULL;
 *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
 *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
 *(Current_Message + 11 + string_length_parameter + 3) = P62_ENTRIES;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 while (j < P62_ENTRIES){
 	  string_length_entries = strlen(p_entries[j]);
   	  WDR();
	  *(Current_Message + offset + running_total + 0) = (j & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (j & 0x00FF);  
 	  *(Current_Message + offset + running_total + 2) = string_length_entries + 1;  
 	  i = 0;
	  while (i < string_length_entries){
 	   		WDR();
	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
	   		i++;
	   		}
 	  *(Current_Message + offset + running_total + 3 + i) = NULL;
	  running_total = running_total + i + 4;
	  j++;
 	  }
	   
 *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
 *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
 
 Current_Message_Parameter.length = *(Current_Message + 3) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/**********************************************************************************
unsigned int MESSAGE_CREATOR_PARAMETER_ACMOD_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "PGM 1";
 
 int value[P61_ENTRIES];
 
 string_length_parameter = strlen(p);
 
 value[0] = acmod[0];
 value[1] = acmod[1];
 value[2] = acmod[2];
 value[3] = acmod[3];
 value[4] = acmod[4];
 value[5] = acmod[5];
 value[6] = acmod[6];
 value[7] = acmod[7];
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 //*(Current_Message + 3) = P61_ENTRIES;
 *(Current_Message + 3) = max_programs;
 offset = 3;
 running_total = 1;
 i = 0;
 //while (j < P61_ENTRIES){
 while (j < max_programs){
 	  
	  WDR();
	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
 	  running_total = running_total + 2;
	  j++;
	  }
	   
 //Current_Message_Parameter.length = (P61_ENTRIES*2) +4;
 Current_Message_Parameter.length = (max_programs*2) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
 return value[index];
}

/*******************************************************************************
#define P63_ENTRIES 3
void MESSAGE_CREATOR_PARAMETER_AC3LFEON(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "ac3_LFEon";
 
 int string_length_entries;
 char *p_entries[P63_ENTRIES];
 
 string_length_parameter = strlen(p);
 
 p_entries[0] = "";
 p_entries[1] = "OFF";
 p_entries[2] = "ON";
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_ARRAY_TYPE;
 //*(Current_Message + 6) = P61_ENTRIES*2;
 *(Current_Message + 6) = max_programs*2;
 *(Current_Message + 7) = ACCESS_READWRITE;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
 *(Current_Message + 10) = string_length_parameter + 1;
 i = 0;
 while (i < string_length_parameter){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length_parameter) = NULL;
 *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
 *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
 *(Current_Message + 11 + string_length_parameter + 3) = P63_ENTRIES;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 while (j < P63_ENTRIES){
 	  string_length_entries = strlen(p_entries[j]);
   	  WDR();
	  *(Current_Message + offset + running_total + 0) = (j & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (j & 0x00FF);  
 	  *(Current_Message + offset + running_total + 2) = string_length_entries + 1;  
 	  i = 0;
	  while (i < string_length_entries){
 	   		WDR();
	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
	   		i++;
	   		}
 	  *(Current_Message + offset + running_total + 3 + i) = NULL;
	  running_total = running_total + i + 4;
	  j++;
 	  }
	   
 *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
 *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
 
 Current_Message_Parameter.length = *(Current_Message + 3) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/**********************************************************************************
unsigned int MESSAGE_CREATOR_PARAMETER_AC3LFEON_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Channel";
 
 int value[P61_ENTRIES];
 
 string_length_parameter = strlen(p);
 
 value[0] = lfeon[0];
 value[1] = lfeon[1];
 value[2] = lfeon[2];
 value[3] = lfeon[3];
 value[4] = lfeon[4];
 value[5] = lfeon[5];
 value[6] = lfeon[6];
 value[7] = lfeon[7];
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 //*(Current_Message + 3) = P61_ENTRIES;
 *(Current_Message + 3) = max_programs;
 offset = 3;
 running_total = 1;
 i = 0;
 //while (j < P61_ENTRIES){
 while (j < max_programs){
   	  WDR();
	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
 	  running_total = running_total + 2;
	  j++;
	  }
	   
 //Current_Message_Parameter.length = (P61_ENTRIES*2) +4;
 Current_Message_Parameter.length = (max_programs*2) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
 return value[index];
}
/*******************************************************************************
#define P64_ENTRIES 22
void MESSAGE_CREATOR_PARAMETER_DATARATE(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "ac3_datarate (kbps)";
 
 int string_length_entries;
 char *p_entries[P64_ENTRIES];
 
 string_length_parameter = strlen(p);
 
 p_entries[0] = "";
 p_entries[1] = "32";
 p_entries[2] = "40";
 p_entries[3] = "48";
 p_entries[4] = "56";
 p_entries[5] = "64";
 p_entries[6] = "80";
 p_entries[7] = "96";
 p_entries[8] = "112";
 p_entries[9] = "128";
 p_entries[10] = "160";
 p_entries[11] = "192";
 p_entries[12] = "224";
 p_entries[13] = "256";
 p_entries[14] = "320";
 p_entries[15] = "384";
 p_entries[16] = "448";
 p_entries[17] = "512";
 p_entries[18] = "576";
 p_entries[19] = "640";
 p_entries[20] = "Reserved";
 p_entries[21] = "Not Specified";

 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_ARRAY_TYPE;
 //*(Current_Message + 6) = P61_ENTRIES*2;
 *(Current_Message + 6) = max_programs*2;
 *(Current_Message + 7) = ACCESS_READWRITE;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
 *(Current_Message + 10) = string_length_parameter + 1;
 i = 0;
 while (i < string_length_parameter){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length_parameter) = NULL;
 *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
 *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
 *(Current_Message + 11 + string_length_parameter + 3) = P64_ENTRIES;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 while (j < P64_ENTRIES){
 	  string_length_entries = strlen(p_entries[j]);
   	  WDR();
	  *(Current_Message + offset + running_total + 0) = (j & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (j & 0x00FF);  
 	  *(Current_Message + offset + running_total + 2) = string_length_entries + 1;  
 	  i = 0;
	  while (i < string_length_entries){
 	   		WDR();
	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
	   		i++;
	   		}
 	  *(Current_Message + offset + running_total + 3 + i) = NULL;
	  running_total = running_total + i + 4;
	  j++;
 	  }
	   
 *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
 *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
 
 Current_Message_Parameter.length = *(Current_Message + 3) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/**********************************************************************************
unsigned int MESSAGE_CREATOR_PARAMETER_DATARATE_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Channel";
 
 int value[P61_ENTRIES];
 
 string_length_parameter = strlen(p);
 
 value[0] = datarate[0];
 value[1] = datarate[1];
 value[2] = datarate[2];
 value[3] = datarate[3];
 value[4] = datarate[4];
 value[5] = datarate[5];
 value[6] = datarate[6];
 value[7] = datarate[7];
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 //*(Current_Message + 3) = P61_ENTRIES;
 *(Current_Message + 3) = max_programs;
 offset = 3;
 running_total = 1;
 i = 0;
 //while (j < P61_ENTRIES){
 while (j < max_programs){
 	  
	  WDR();
	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
 	  running_total = running_total + 2;
	  j++;
	  }
	   
 //Current_Message_Parameter.length = (P61_ENTRIES*2) +4;
 Current_Message_Parameter.length = (max_programs*2) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
 return value[index];
}

/******************************************************************************							
#define P65_ENTRIES 5
void MESSAGE_CREATOR_PARAMETER_AC3CLEV(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "ac3_center_mixlevel (dB)";
 
 int string_length_entries;
 char *p_entries[P65_ENTRIES];
 
 string_length_parameter = strlen(p);
 
 p_entries[0] = " ";
 p_entries[1] = "-3.0";
 p_entries[2] = "-4.5";
 p_entries[3] = "-6.0";
 p_entries[4] = "Reserved";
  
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_ARRAY_TYPE;
 //*(Current_Message + 6) = P61_ENTRIES*2;
 *(Current_Message + 6) = max_programs*2;
 *(Current_Message + 7) = ACCESS_READWRITE;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
 *(Current_Message + 10) = string_length_parameter + 1;
 i = 0;
 while (i < string_length_parameter){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length_parameter) = NULL;
 *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
 *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
 *(Current_Message + 11 + string_length_parameter + 3) = P65_ENTRIES;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 while (j < P65_ENTRIES){
 	  string_length_entries = strlen(p_entries[j]);
	  WDR();
	  *(Current_Message + offset + running_total + 0) = (j & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (j & 0x00FF);  
 	  *(Current_Message + offset + running_total + 2) = string_length_entries + 1;  
 	  i = 0;
	  while (i < string_length_entries){
 	   		WDR();
	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
	   		i++;
	   		}
 	  *(Current_Message + offset + running_total + 3 + i) = NULL;
	  running_total = running_total + i + 4;
	  j++;
 	  }
	   
 *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
 *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
 
 Current_Message_Parameter.length = *(Current_Message + 3) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/**********************************************************************************
unsigned int MESSAGE_CREATOR_PARAMETER_AC3CLEV_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Channel";
 
 int string_length_entries;
 int value[P61_ENTRIES];
 
 string_length_parameter = strlen(p);
 
 value[0] = clev[0];
 value[1] = clev[1];
 value[2] = clev[2];
 value[3] = clev[3];
 value[4] = clev[4];
 value[5] = clev[5];
 value[6] = clev[6];
 value[7] = clev[7];
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 //*(Current_Message + 3) = P61_ENTRIES;
 *(Current_Message + 3) = max_programs;
 offset = 3;
 running_total = 1;
 i = 0;
 //while (j < P61_ENTRIES){
 while (j < max_programs){
 	  
	  WDR();
	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
 	  running_total = running_total + 2;
	  j++;
	  }
	   
 //Current_Message_Parameter.length = (P61_ENTRIES*2) +4;
 Current_Message_Parameter.length = (max_programs*2) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
 return value[index];
}
/********************************************************************************						
#define P66_ENTRIES 5
void MESSAGE_CREATOR_PARAMETER_AC3SLEV(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "ac3_surround mixlevel (dB)";
 
 int string_length_entries;
 char *p_entries[P66_ENTRIES];
 
 string_length_parameter = strlen(p);
 
 p_entries[0] = " ";
 p_entries[1] = "-3.0";
 p_entries[2] = "-6.0";
 p_entries[3] = "0.0";
 p_entries[4] = "Reserved";
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_ARRAY_TYPE;
 //*(Current_Message + 6) = P61_ENTRIES*2;
 *(Current_Message + 6) = max_programs*2;
 *(Current_Message + 7) = ACCESS_READWRITE;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
 *(Current_Message + 10) = string_length_parameter + 1;
 i = 0;
 while (i < string_length_parameter){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length_parameter) = NULL;
 *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
 *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
 *(Current_Message + 11 + string_length_parameter + 3) = P66_ENTRIES;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 while (j < P66_ENTRIES){
 	  string_length_entries = strlen(p_entries[j]);
	  WDR();
	  *(Current_Message + offset + running_total + 0) = (j & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (j & 0x00FF);  
 	  *(Current_Message + offset + running_total + 2) = string_length_entries + 1;  
 	  i = 0;
	  while (i < string_length_entries){
 	   		WDR();
	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
	   		i++;
	   		}
 	  *(Current_Message + offset + running_total + 3 + i) = NULL;
	  running_total = running_total + i + 4;
	  j++;
 	  }
	   
 *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
 *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
 
 Current_Message_Parameter.length = *(Current_Message + 3) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/**********************************************************************************
unsigned int MESSAGE_CREATOR_PARAMETER_AC3SLEV_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Channel";
 
 int value[P61_ENTRIES];
 
 string_length_parameter = strlen(p);
 
 value[0] = slev[0];
 value[1] = slev[1];
 value[2] = slev[2];
 value[3] = slev[3];
 value[4] = slev[4];
 value[5] = slev[5];
 value[6] = slev[6];
 value[7] = slev[7];
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 //*(Current_Message + 3) = P61_ENTRIES;
 *(Current_Message + 3) = max_programs;
 offset = 3;
 running_total = 1;
 i = 0;
 //while (j < P61_ENTRIES){
 while (j < max_programs){
 	  
	  WDR();
	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
 	  running_total = running_total + 2;
	  j++;
	  }
	   
 //Current_Message_Parameter.length = (P61_ENTRIES*2) +4;
 Current_Message_Parameter.length = (max_programs*2) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
 return value[index];
}

/*******************************************************************************						
#define P67_ENTRIES 32
void MESSAGE_CREATOR_PARAMETER_AC3DIALNORM(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "ac3_dialnorm (dB)";
 
 int string_length_entries;
 char *p_entries[P67_ENTRIES];
 int lower, upper, step;
 
 string_length_parameter = strlen(p);
 
 p_entries[0] = " ";
 p_entries[1] = "-1";
 p_entries[2] = "-2";
 p_entries[3] = "-3";
 p_entries[4] = "-4";
 p_entries[5] = "-5";
 p_entries[6] = "-6";
 p_entries[7] = "-7";
 p_entries[8] = "-8";
 p_entries[9] = "-9";
 p_entries[10] = "-10";
 p_entries[11] = "-11";
 p_entries[12] = "-12";
 p_entries[13] = "-13";
 p_entries[14] = "-14";
 p_entries[15] = "-15";
 p_entries[16] = "-16";
 p_entries[17] = "-17";
 p_entries[18] = "-18";
 p_entries[19] = "-19";
 p_entries[20] = "-20";
 p_entries[21] = "-21";
 p_entries[22] = "-22";
 p_entries[23] = "-23";
 p_entries[24] = "-24";
 p_entries[25] = "-25";
 p_entries[26] = "-26";
 p_entries[27] = "-27";
 p_entries[28] = "-28";
 p_entries[29] = "-29";
 p_entries[30] = "-30";
 p_entries[31] = "-31";
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_ARRAY_TYPE;
 //*(Current_Message + 6) = P61_ENTRIES*2;
 *(Current_Message + 6) = max_programs*2;
 *(Current_Message + 7) = ACCESS_READWRITE;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
 *(Current_Message + 10) = string_length_parameter + 1;
 i = 0;
 while (i < string_length_parameter){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length_parameter) = NULL;
 *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
 *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
 *(Current_Message + 11 + string_length_parameter + 3) = P67_ENTRIES;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 while (j < P67_ENTRIES){
 	  string_length_entries = strlen(p_entries[j]);
   	  WDR();
	  *(Current_Message + offset + running_total + 0) = (j & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (j & 0x00FF);  
 	  *(Current_Message + offset + running_total + 2) = string_length_entries + 1;  
 	  i = 0;
	  while (i < string_length_entries){
 	   		WDR();
	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
	   		i++;
	   		}
 	  *(Current_Message + offset + running_total + 3 + i) = NULL;
	  running_total = running_total + i + 4;
	  j++;
 	  }
	   
 *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
 *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
 
 Current_Message_Parameter.length = *(Current_Message + 3) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/**********************************************************************************
unsigned int MESSAGE_CREATOR_PARAMETER_AC3DIALNORM_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Channel";
 
 int value[P61_ENTRIES];
 
 string_length_parameter = strlen(p);
 
 value[0] = dialnorm[0];
 value[1] = dialnorm[1];
 value[2] = dialnorm[2];
 value[3] = dialnorm[3];
 value[4] = dialnorm[4];
 value[5] = dialnorm[5];
 value[6] = dialnorm[6];
 value[7] = dialnorm[7];
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 //*(Current_Message + 3) = P61_ENTRIES;
 *(Current_Message + 3) = max_programs;
 offset = 3;
 running_total = 1;
 i = 0;
 //while (j < P61_ENTRIES){
 while (j < max_programs){
   
	  WDR();
	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
 	  running_total = running_total + 2;
	  j++;
	  }
	   
 //Current_Message_Parameter.length = (P61_ENTRIES*2) +4;
 Current_Message_Parameter.length = (max_programs*2) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
 return value[index];
}
/**********************************************************************************
#define P611_ENTRIES 3
void MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Extended Bitstream";
 
 int string_length_entries;
 char *p_entries[P611_ENTRIES];
 
 string_length_parameter = strlen(p);
 
 p_entries[0] = " ";
 p_entries[1] = "OFF";
 p_entries[2] = "ON";
  
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_ARRAY_TYPE;
 //*(Current_Message + 6) = P61_ENTRIES*2;
 *(Current_Message + 6) = max_programs*2;
 *(Current_Message + 7) = ACCESS_READWRITE;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
 *(Current_Message + 10) = string_length_parameter + 1;
 i = 0;
 while (i < string_length_parameter){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length_parameter) = NULL;
 *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
 *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
 *(Current_Message + 11 + string_length_parameter + 3) = P611_ENTRIES;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 while (j < P611_ENTRIES){
 	  string_length_entries = strlen(p_entries[j]);
   	  WDR();
	  *(Current_Message + offset + running_total + 0) = (j & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (j & 0x00FF);  
 	  *(Current_Message + offset + running_total + 2) = string_length_entries + 1;  
 	  i = 0;
	  while (i < string_length_entries){
 	   		WDR();
	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
	   		i++;
	   		}
 	  *(Current_Message + offset + running_total + 3 + i) = NULL;
	  running_total = running_total + i + 4;
	  j++;
 	  }
	   
 *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
 *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
 
 Current_Message_Parameter.length = *(Current_Message + 3) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/**********************************************************************************
unsigned int MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Channel";
 
 int value[P61_ENTRIES];
 
 string_length_parameter = strlen(p);
 
 value[0] = xbsi1e[0];
 value[1] = xbsi1e[1];
 value[2] = xbsi1e[2];
 value[3] = xbsi1e[3];
 value[4] = xbsi1e[4];
 value[5] = xbsi1e[5];
 value[6] = xbsi1e[6];
 value[7] = xbsi1e[7];
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 //*(Current_Message + 3) = P61_ENTRIES;
 *(Current_Message + 3) = max_programs;
 offset = 3;
 running_total = 1;
 i = 0;
 //while (j < P61_ENTRIES){
 while (j < max_programs){
 	  
	  WDR();
	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
 	  running_total = running_total + 2;
	  j++;
	  }
	   
 //Current_Message_Parameter.length = (P61_ENTRIES*2) +4;
 Current_Message_Parameter.length = (max_programs*2) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
 return value[index];
 }
							
/******************************************************************************
#define P612_ENTRIES 5
void MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Preferred Downmix";
 
 int string_length_entries;
 char *p_entries[P612_ENTRIES];
 
 string_length_parameter = strlen(p);
 
 p_entries[0] = " ";
 p_entries[1] = "Not Indicated";
 p_entries[2] = "Lt/Rt";
 p_entries[3] = "Lo/Ro";
 p_entries[4] = "Reserved";
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_ARRAY_TYPE;
 //*(Current_Message + 6) = P61_ENTRIES*2;
 *(Current_Message + 6) = max_programs*2;
 *(Current_Message + 7) = ACCESS_READWRITE;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
 *(Current_Message + 10) = string_length_parameter + 1;
 i = 0;
 while (i < string_length_parameter){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length_parameter) = NULL;
 *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
 *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
 *(Current_Message + 11 + string_length_parameter + 3) = P612_ENTRIES;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 while (j < P612_ENTRIES){
 	  string_length_entries = strlen(p_entries[j]);
 
	  WDR();
	  *(Current_Message + offset + running_total + 0) = (j & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (j & 0x00FF);  
 	  *(Current_Message + offset + running_total + 2) = string_length_entries + 1;  
 	  i = 0;
	  while (i < string_length_entries){
 	   		WDR();
	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
	   		i++;
	   		}
 	  *(Current_Message + offset + running_total + 3 + i) = NULL;
	  running_total = running_total + i + 4;
	  j++;
 	  }
	   
 *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
 *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
 
 Current_Message_Parameter.length = *(Current_Message + 3) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/**********************************************************************************
unsigned int MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Channel";
 
 int value[P61_ENTRIES];
 
 string_length_parameter = strlen(p);
 
 value[0] = dmixmod[0];
 value[1] = dmixmod[1];
 value[2] = dmixmod[2];
 value[3] = dmixmod[3];
 value[4] = dmixmod[4];
 value[5] = dmixmod[5];
 value[6] = dmixmod[6];
 value[7] = dmixmod[7];
  
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 //*(Current_Message + 3) = P61_ENTRIES;
 *(Current_Message + 3) = max_programs;
 offset = 3;
 running_total = 1;
 i = 0;
 //while (j < P61_ENTRIES){
 while (j < max_programs){
 	  
	  WDR();
	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
 	  running_total = running_total + 2;
	  j++;
	  }
	   
 //Current_Message_Parameter.length = (P61_ENTRIES*2) +4;
 Current_Message_Parameter.length = (max_programs*2) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
 return value[index];
}

							
/******************************************************************************
#define P615_ENTRIES 8
void MESSAGE_CREATOR_PARAMETER_615_715(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Line";
 
 int string_length_entries[P615_ENTRIES];
 int value[P615_ENTRIES];
 char *p_entries[P615_ENTRIES];
 int lower, upper, step;
 
 string_length_parameter = strlen(p);
 
 lower = 0;
 upper = 15;
 step = 1;
  
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = STRING_PARAM_TYPE;
 *(Current_Message + 6) = STRING_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_LINE_ONLY;
 *(Current_Message + 10) = string_length_parameter + 1;
 i = 0;
 while (i < string_length_parameter){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length_parameter) = NULL;
 *(Current_Message + 11 + string_length_parameter + 1) = NULL_CONSTRAINT;
 *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
 	    
 *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 2;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/******************************************************************************						
#define P618_ENTRIES 9
void MESSAGE_CREATOR_PARAMETER_LTRT_CLEV(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Lt/Rt Center Downmix Level (dB)";
 
 char *p_entries[P618_ENTRIES];
 int string_length_entries;
 
 string_length_parameter = strlen(p);
 
 p_entries[0] = " ";
 p_entries[1] = "+3.0";
 p_entries[2] = "+1.5";
 p_entries[3] = "0.0";
 p_entries[4] = "-1.5";
 p_entries[5] = "-3.0";
 p_entries[6] = "-4.5";
 p_entries[7] = "-6.0";
 p_entries[8] = "-inf";
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_ARRAY_TYPE;
 //*(Current_Message + 6) = P61_ENTRIES*2;
 *(Current_Message + 6) = max_programs*2;
 *(Current_Message + 7) = ACCESS_READWRITE;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
 *(Current_Message + 10) = string_length_parameter + 1;
 i = 0;
 while (i < string_length_parameter){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length_parameter) = NULL;
 *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
 *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
 *(Current_Message + 11 + string_length_parameter + 3) = P618_ENTRIES;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 while (j < P618_ENTRIES){
 	  string_length_entries = strlen(p_entries[j]);
   	  WDR();
	  *(Current_Message + offset + running_total + 0) = (j & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (j & 0x00FF);  
 	  *(Current_Message + offset + running_total + 2) = string_length_entries + 1;  
 	  i = 0;
	  while (i < string_length_entries){
 	   		WDR();
	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
	   		i++;
	   		}
 	  *(Current_Message + offset + running_total + 3 + i) = NULL;
	  running_total = running_total + i + 4;
	  j++;
 	  }
	   
 *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
 *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
 
 Current_Message_Parameter.length = *(Current_Message + 3) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/**********************************************************************************
unsigned int MESSAGE_CREATOR_PARAMETER_LTRT_CLEV_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Channel";
 
 int value[P61_ENTRIES];
 
 string_length_parameter = strlen(p);
 
 value[0] = ltrt_clev[0];
 value[1] = ltrt_clev[1];
 value[2] = ltrt_clev[2];
 value[3] = ltrt_clev[3];
 value[4] = ltrt_clev[4];
 value[5] = ltrt_clev[5];
 value[6] = ltrt_clev[6];
 value[7] = ltrt_clev[7];
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 //*(Current_Message + 3) = P61_ENTRIES;
 *(Current_Message + 3) = max_programs;
 offset = 3;
 running_total = 1;
 i = 0;
 //while (j < P61_ENTRIES){
 while (j < max_programs){
 	  
	  WDR();
	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
 	  running_total = running_total + 2;
	  j++;
	  }
	   
 //Current_Message_Parameter.length = (P61_ENTRIES*2) +4;
 Current_Message_Parameter.length = (max_programs*2) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
 return value[index];
}

/******************************************************************************					
#define P619_ENTRIES 9
void MESSAGE_CREATOR_PARAMETER_LTRT_SLEV(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Lt/Rt Surround Downmix Level (dB)";
 
 char *p_entries[P619_ENTRIES];
 int string_length_entries;
 
 string_length_parameter = strlen(p);
 
 p_entries[0] = " ";
 p_entries[1] = "+3.0";
 p_entries[2] = "+1.5";
 p_entries[3] = "0.0";
 p_entries[4] = "-1.5";
 p_entries[5] = "-3.0";
 p_entries[6] = "-4.5";
 p_entries[7] = "-6.0";
 p_entries[8] = "-inf";
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_ARRAY_TYPE;
 //*(Current_Message + 6) = P61_ENTRIES*2;
 *(Current_Message + 6) = max_programs*2;
 *(Current_Message + 7) = ACCESS_READWRITE;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
 *(Current_Message + 10) = string_length_parameter + 1;
 i = 0;
 while (i < string_length_parameter){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length_parameter) = NULL;
 *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
 *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
 *(Current_Message + 11 + string_length_parameter + 3) = P619_ENTRIES;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 while (j < P619_ENTRIES){
 	  string_length_entries = strlen(p_entries[j]);
   	  WDR();
	  *(Current_Message + offset + running_total + 0) = (j & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (j & 0x00FF);  
 	  *(Current_Message + offset + running_total + 2) = string_length_entries + 1;  
 	  i = 0;
	  while (i < string_length_entries){
 	   		WDR();
	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
	   		i++;
	   		}
 	  *(Current_Message + offset + running_total + 3 + i) = NULL;
	  running_total = running_total + i + 4;
	  j++;
 	  }
	   
 *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
 *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
 
 Current_Message_Parameter.length = *(Current_Message + 3) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}			
/**********************************************************************************
unsigned int MESSAGE_CREATOR_PARAMETER_LTRT_SLEV_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Channel";
 
 int value[P61_ENTRIES];
 
 string_length_parameter = strlen(p);
 
 value[0] = ltrt_slev[0];
 value[1] = ltrt_slev[1];
 value[2] = ltrt_slev[2];
 value[3] = ltrt_slev[3];
 value[4] = ltrt_slev[4];
 value[5] = ltrt_slev[5];
 value[6] = ltrt_slev[6];
 value[7] = ltrt_slev[7];
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 //*(Current_Message + 3) = P61_ENTRIES;
 *(Current_Message + 3) = max_programs;
 offset = 3;
 running_total = 1;
 i = 0;
 //while (j < P61_ENTRIES){
 while (j < max_programs){
 	  
	  WDR();
	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
 	  running_total = running_total + 2;
	  j++;
	  }
	   
 //Current_Message_Parameter.length = (P61_ENTRIES*2) +4;
 Current_Message_Parameter.length = (max_programs*2) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
 return value[index];
}
			
/******************************************************************************						
#define P61A_ENTRIES 9
void MESSAGE_CREATOR_PARAMETER_LORO_CLEV(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Lo/Ro Center Downmix Level (dB)";
 
 char *p_entries[P61A_ENTRIES];
 int string_length_entries;
 
 string_length_parameter = strlen(p);
 
 p_entries[0] = " ";
 p_entries[1] = "+3.0";
 p_entries[2] = "+1.5";
 p_entries[3] = "0.0";
 p_entries[4] = "-1.5";
 p_entries[5] = "-3.0";
 p_entries[6] = "-4.5";
 p_entries[7] = "-6.0";
 p_entries[8] = "-inf";
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_ARRAY_TYPE;
 //*(Current_Message + 6) = P61_ENTRIES*2;
 *(Current_Message + 6) = max_programs*2;
 *(Current_Message + 7) = ACCESS_READWRITE;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
 *(Current_Message + 10) = string_length_parameter + 1;
 i = 0;
 while (i < string_length_parameter){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length_parameter) = NULL;
 *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
 *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
 *(Current_Message + 11 + string_length_parameter + 3) = P61A_ENTRIES;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 while (j < P61A_ENTRIES){
 	  string_length_entries = strlen(p_entries[j]);
   	  WDR();
	  *(Current_Message + offset + running_total + 0) = (j & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (j & 0x00FF);  
 	  *(Current_Message + offset + running_total + 2) = string_length_entries + 1;  
 	  i = 0;
	  while (i < string_length_entries){
 	   		WDR();
	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
	   		i++;
	   		}
 	  *(Current_Message + offset + running_total + 3 + i) = NULL;
	  running_total = running_total + i + 4;
	  j++;
 	  }
	   
 *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
 *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
 
 Current_Message_Parameter.length = *(Current_Message + 3) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}		
/**********************************************************************************
unsigned int MESSAGE_CREATOR_PARAMETER_LORO_CLEV_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Channel";
 
 int value[P61_ENTRIES];
 
 string_length_parameter = strlen(p);
 
 value[0] = loro_clev[0];
 value[1] = loro_clev[1];
 value[2] = loro_clev[2];
 value[3] = loro_clev[3];
 value[4] = loro_clev[4];
 value[5] = loro_clev[5];
 value[6] = loro_clev[6];
 value[7] = loro_clev[7];
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 //*(Current_Message + 3) = P61_ENTRIES;
 *(Current_Message + 3) = max_programs;
 offset = 3;
 running_total = 1;
 i = 0;
 //while (j < P61_ENTRIES){
 while (j < max_programs){
 	  
	  WDR();
	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
 	  running_total = running_total + 2;
	  j++;
	  }
	   
 //Current_Message_Parameter.length = (P61_ENTRIES*2) +4;
 Current_Message_Parameter.length = (max_programs*2) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
 return value[index];
}
				
/******************************************************************************						
#define P61B_ENTRIES 9
void MESSAGE_CREATOR_PARAMETER_LORO_SLEV(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Lo/Ro Surround Downmix Level (dB)";
 
 char *p_entries[P61B_ENTRIES];
 int string_length_entries;
 
 string_length_parameter = strlen(p);
 
 p_entries[0] = " ";
 p_entries[1] = "+3.0";
 p_entries[2] = "+1.5";
 p_entries[3] = "0.0";
 p_entries[4] = "-1.5";
 p_entries[5] = "-3.0";
 p_entries[6] = "-4.5";
 p_entries[7] = "-6.0";
 p_entries[8] = "-inf";
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_ARRAY_TYPE;
 //*(Current_Message + 6) = P61_ENTRIES*2;
 *(Current_Message + 6) = max_programs*2;
 *(Current_Message + 7) = ACCESS_READWRITE;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
 *(Current_Message + 10) = string_length_parameter + 1;
 i = 0;
 while (i < string_length_parameter){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length_parameter) = NULL;
 *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
 *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
 *(Current_Message + 11 + string_length_parameter + 3) = P61B_ENTRIES;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 while (j < P61B_ENTRIES){
 	  string_length_entries = strlen(p_entries[j]);
   	  WDR();
	  *(Current_Message + offset + running_total + 0) = (j & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (j & 0x00FF);  
 	  *(Current_Message + offset + running_total + 2) = string_length_entries + 1;  
 	  i = 0;
	  while (i < string_length_entries){
 	   		WDR();
	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
	   		i++;
	   		}
 	  *(Current_Message + offset + running_total + 3 + i) = NULL;
	  running_total = running_total + i + 4;
	  j++;
 	  }
	   
 *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
 *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
 
 Current_Message_Parameter.length = *(Current_Message + 3) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}			
/**********************************************************************************
unsigned int MESSAGE_CREATOR_PARAMETER_LORO_SLEV_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Channel";
 
 int value[P61_ENTRIES];
 
 string_length_parameter = strlen(p);
 
 value[0] = loro_slev[0];
 value[1] = loro_slev[1];
 value[2] = loro_slev[2];
 value[3] = loro_slev[3];
 value[4] = loro_slev[4];
 value[5] = loro_slev[5];
 value[6] = loro_slev[6];
 value[7] = loro_slev[7];
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 //*(Current_Message + 3) = P61_ENTRIES;
 *(Current_Message + 3) = max_programs;
 offset = 3;
 running_total = 1;
 i = 0;
 //while (j < P61_ENTRIES){
 while (j < max_programs){
 	  
	  WDR();
	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
 	  running_total = running_total + 2;
	  j++;
	  }
	   
 //Current_Message_Parameter.length = (P61_ENTRIES*2) +4;
 Current_Message_Parameter.length = (max_programs*2) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
 return value[index];
 
}
/******************************************************************************/					
void MESSAGE_CREATOR_MENU_NAME1(void)
{
 int string_length, i = 0;
 __flash char *p = "Card Info";
 
 string_length = cstrlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x00;
 *(Current_Message + 2) = 0x00;
 *(Current_Message + 3) = string_length + 1;
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
}
/******************************************************************************/						
void MESSAGE_CREATOR_MENU_NAME2(void)
{
 int string_length, i = 0;
 __flash char *p = "Input Signal";
 
 string_length = cstrlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x01;
 *(Current_Message + 2) = 0x00;
 *(Current_Message + 3) = string_length + 1;
 //*(Current_Message + 4) = "www.ward-beck.com";
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
}
/******************************************************************************					
const char MenuName1_Message[] = {0x00, 0x00, 0x02, 9, chM, che, cht, cha, chd, cha, cht, cha, NULL};*/ 
void MESSAGE_CREATOR_MENU_NAME3(void)
{
 int string_length, i = 0;
 __flash char *p = "Metadata";
 
 string_length = cstrlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x01;
 *(Current_Message + 2) = 0x01;
 *(Current_Message + 3) = string_length + 1;
 //*(Current_Message + 4) = "www.ward-beck.com";
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/******************************************************************************					
const char MenuName1_Message[] = {0x00, 0x00, 0x02, 9, chM, che, cht, cha, chd, cha, cht, cha, NULL};*/ 
void MESSAGE_CREATOR_MENU_NAME4(void)
{
 int string_length, i = 0;
 __flash char *p = "Audio Processing";
 
 string_length = cstrlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x01;
 *(Current_Message + 2) = 0x02;
 *(Current_Message + 3) = string_length + 1;
 //*(Current_Message + 4) = "www.ward-beck.com";
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}

/******************************************************************************/
void MESSAGE_CREATOR_MENU_SET1(void)
{
 int string_length, i = 0;
 __flash char *p = "Status";
 
 string_length = cstrlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x00;
 *(Current_Message + 2) = 0x00;
 *(Current_Message + 3) = string_length + 1;
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/******************************************************************************
const char MenuSet1_Message[] = {0x00, 0x01, 0x00, 8, chC, cho, chn, cht, chr, cho, chl, NULL};*/
void MESSAGE_CREATOR_MENU_SET2(void)
{
 int string_length, i = 0;
 __flash char *p = "Control";
 
 string_length = cstrlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x01;
 *(Current_Message + 2) = 0x00;
 *(Current_Message + 3) = string_length + 1;
 //*(Current_Message + 4) = "www.ward-beck.com";
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/******************************************************************************
#define P41_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_41(void)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Raw Data 1";
 
 int string_length_entries[P41_ENTRIES];
 int value[P41_ENTRIES];
 char *p_entries[P41_ENTRIES];
 int lower, upper, step;
 
 string_length_parameter = strlen(p);
 
 lower = 0;
 upper = 15;
 step = 1;
  
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x04;
 *(Current_Message + 2) = 0x01;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = STRING_PARAM_TYPE;
 *(Current_Message + 6) = STRING_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
 *(Current_Message + 10) = string_length_parameter + 1;
 i = 0;
 while (i < string_length_parameter){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length_parameter) = NULL;
 *(Current_Message + 11 + string_length_parameter + 1) = NULL_CONSTRAINT;
 *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
 	    
 *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 2;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/******************************************************************************
#define P42_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_42(void)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Raw Data 2";
 
 int string_length_entries[P42_ENTRIES];
 int value[P42_ENTRIES];
 char *p_entries[P42_ENTRIES];
 int lower, upper, step;
 
 string_length_parameter = strlen(p);
 
 lower = 0;
 upper = 15;
 step = 1;
  
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x04;
 *(Current_Message + 2) = 0x02;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = STRING_PARAM_TYPE;
 *(Current_Message + 6) = STRING_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
 *(Current_Message + 10) = string_length_parameter + 1;
 i = 0;
 while (i < string_length_parameter){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length_parameter) = NULL;
 *(Current_Message + 11 + string_length_parameter + 1) = NULL_CONSTRAINT;
 *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
 	    
 *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 2;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/******************************************************************************
#define P43_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_43(void)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Raw Data 3";
 
 int string_length_entries[P43_ENTRIES];
 int value[P43_ENTRIES];
 char *p_entries[P43_ENTRIES];
 int lower, upper, step;
 
 string_length_parameter = strlen(p);
 
 lower = 0;
 upper = 15;
 step = 1;
  
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x04;
 *(Current_Message + 2) = 0x03;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = STRING_PARAM_TYPE;
 *(Current_Message + 6) = STRING_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
 *(Current_Message + 10) = string_length_parameter + 1;
 i = 0;
 while (i < string_length_parameter){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length_parameter) = NULL;
 *(Current_Message + 11 + string_length_parameter + 1) = NULL_CONSTRAINT;
 *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
 	    
 *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 2;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/******************************************************************************
void MESSAGE_CREATOR_PARAMETER_71(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Volume";
 
 int lower, upper, step;
 
 string_length_parameter = strlen(p);
 
 lower = 0xFFc4;
 upper = 15;
 step = 1;
  
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_PARAM_TYPE;
 *(Current_Message + 6) = INT16_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READWRITE;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_SLIDER_HORIZONTAL;
 *(Current_Message + 10) = string_length_parameter + 1;
 i = 0;
 while (i < string_length_parameter){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length_parameter) = NULL;
 *(Current_Message + 11 + string_length_parameter + 1) = RANGE_CONSTRAINT;
 *(Current_Message + 11 + string_length_parameter + 2) = 6;  //ENTRIES LENGTH
 *(Current_Message + 11 + string_length_parameter + 3) = (lower & 0xFF00) >> 8;  
 *(Current_Message + 11 + string_length_parameter + 4) = (lower & 0x00FF);  
 *(Current_Message + 11 + string_length_parameter + 5) = (upper & 0xFF00) >> 8;  
 *(Current_Message + 11 + string_length_parameter + 6) = (upper & 0x00FF);  
 *(Current_Message + 11 + string_length_parameter + 7) = (step & 0xFF00) >> 8;  
 *(Current_Message + 11 + string_length_parameter + 8) = (step & 0x00FF);  
 	    
 *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 8;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/******************************************************************************
void MESSAGE_CREATOR_PARAMETER_72(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "AES Volume";
 
 int lower, upper, step;
 
 string_length_parameter = strlen(p);
 
 lower = 0xFFc4;
 upper = 15;
 step = 1;
  
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_PARAM_TYPE;
 *(Current_Message + 6) = INT16_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READWRITE;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_SLIDER_HORIZONTAL;
 *(Current_Message + 10) = string_length_parameter + 1;
 i = 0;
 while (i < string_length_parameter){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length_parameter) = NULL;
 *(Current_Message + 11 + string_length_parameter + 1) = RANGE_CONSTRAINT;
 *(Current_Message + 11 + string_length_parameter + 2) = 6;  //ENTRIES LENGTH
 *(Current_Message + 11 + string_length_parameter + 3) = (lower & 0xFF00) >> 8;  
 *(Current_Message + 11 + string_length_parameter + 4) = (lower & 0x00FF);  
 *(Current_Message + 11 + string_length_parameter + 5) = (upper & 0xFF00) >> 8;  
 *(Current_Message + 11 + string_length_parameter + 6) = (upper & 0x00FF);  
 *(Current_Message + 11 + string_length_parameter + 7) = (step & 0xFF00) >> 8;  
 *(Current_Message + 11 + string_length_parameter + 8) = (step & 0x00FF);  
 	    
 *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 8;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/******************************************************************************/
//Ali-Add Start
void MESSAGE_CREATOR_GET_SNMP_BASE_RESPONSE(void)
{
   int string_length, i = 0;
#ifdef WARD_BECK
   __flash char *p = "25030.1.1.6";
#endif

   string_length = cstrlen(p);
 
   *(Current_Message + 0) = 0x00;
   *(Current_Message + 1) = string_length + 1;
   while (i < string_length)
   {
      *(Current_Message + 2 + i) = *(p+i);
	  i++;
   }
   *(Current_Message + 2 + string_length) = NULL;
 
   Current_Message_Parameter.length = *(Current_Message + 1) + 2;
   Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}

void MESSAGE_CREATOR_GET_SNMP_OID_02_04_RESPONSE(void)
{
   int string_length, i = 0;
   __flash char *p = "1.3.1.1";
 
   string_length = cstrlen(p);
 
   *(Current_Message + 0) = 0x00;
   *(Current_Message + 1) = 0x02;
   *(Current_Message + 2) = 0x04;
   *(Current_Message + 3) = string_length + 1;
   while (i < string_length)
   {
      *(Current_Message + 4 + i) = *(p+i);
	  i++;
   }
   *(Current_Message + 4 + string_length) = NULL;
 
   Current_Message_Parameter.length = *(Current_Message + 3) + 4;
   Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}

void MESSAGE_CREATOR_GET_SNMP_TRAP_02_04_RESPONSE(void)
{
   int string_length, i = 0;
   __flash char *p = "0.3";
 
   string_length = cstrlen(p);
 
   *(Current_Message + 0) = 0x00;
   *(Current_Message + 1) = 0x02;
   *(Current_Message + 2) = 0x04;
   *(Current_Message + 3) = string_length + 1;
   while (i < string_length)
   {
      *(Current_Message + 4 + i) = *(p+i);
	  i++;
   }
   *(Current_Message + 4 + string_length) = NULL;
 
   Current_Message_Parameter.length = *(Current_Message + 3) + 4;
   Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}

void MESSAGE_CREATOR_GET_SNMP_OID_01_06_RESPONSE(void)
{
   int string_length, i = 0;
   __flash char *p = "1.2.1.7";
 
   string_length = cstrlen(p);
 
   *(Current_Message + 0) = 0x00;
   *(Current_Message + 1) = 0x01;
   *(Current_Message + 2) = 0x06;
   *(Current_Message + 3) = string_length + 1;
   while (i < string_length)
   {
      *(Current_Message + 4 + i) = *(p+i);
	  i++;
   }
   *(Current_Message + 4 + string_length) = NULL;
 
   Current_Message_Parameter.length = *(Current_Message + 3) + 4;
   Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}

void MESSAGE_CREATOR_GET_SNMP_OID_01_04_RESPONSE(void)
{
   int string_length, i = 0;
   __flash char *p = "1.2.1.8";
 
   string_length = cstrlen(p);
 
   *(Current_Message + 0) = 0x00;
   *(Current_Message + 1) = 0x01;
   *(Current_Message + 2) = 0x04;
   *(Current_Message + 3) = string_length + 1;
   while (i < string_length)
   {
      *(Current_Message + 4 + i) = *(p+i);
	  i++;
   }
   *(Current_Message + 4 + string_length) = NULL;
 
   Current_Message_Parameter.length = *(Current_Message + 3) + 4;
   Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}

void MESSAGE_CREATOR_GET_SNMP_OID_01_02_RESPONSE(void)
{
   int string_length, i = 0;
   __flash char *p = "1.2.1.2";
 
   string_length = cstrlen(p);
 
   *(Current_Message + 0) = 0x00;
   *(Current_Message + 1) = 0x01;
   *(Current_Message + 2) = 0x02;
   *(Current_Message + 3) = string_length + 1;
   while (i < string_length)
   {
      *(Current_Message + 4 + i) = *(p+i);
	  i++;
   }
   *(Current_Message + 4 + string_length) = NULL;
 
   Current_Message_Parameter.length = *(Current_Message + 3) + 4;
   Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}

void MESSAGE_CREATOR_GET_SNMP_OID_01_05_RESPONSE(void)
{
   int string_length, i = 0;
   __flash char *p = "1.2.1.3";
 
   string_length = cstrlen(p);
 
   *(Current_Message + 0) = 0x00;
   *(Current_Message + 1) = 0x01;
   *(Current_Message + 2) = 0x05;
   *(Current_Message + 3) = string_length + 1;
   while (i < string_length)
   {
      *(Current_Message + 4 + i) = *(p+i);
	  i++;
   }
   *(Current_Message + 4 + string_length) = NULL;
 
   Current_Message_Parameter.length = *(Current_Message + 3) + 4;
   Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}

void MESSAGE_CREATOR_GET_SNMP_OID_01_0B_RESPONSE(void)
{
   int string_length, i = 0;
   __flash char *p = "1.2.1.4";
 
   string_length = cstrlen(p);
 
   *(Current_Message + 0) = 0x00;
   *(Current_Message + 1) = 0x01;
   *(Current_Message + 2) = 0x0B;
   *(Current_Message + 3) = string_length + 1;
   while (i < string_length)
   {
      *(Current_Message + 4 + i) = *(p+i);
	  i++;
   }
   *(Current_Message + 4 + string_length) = NULL;
 
   Current_Message_Parameter.length = *(Current_Message + 3) + 4;
   Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}

void MESSAGE_CREATOR_GET_SNMP_TRAP_01_05_RESPONSE(void)
{
   int string_length, i = 0;
   __flash char *p = "0.1";
 
   string_length = cstrlen(p);
 
   *(Current_Message + 0) = 0x00;
   *(Current_Message + 1) = 0x01;
   *(Current_Message + 2) = 0x05;
   *(Current_Message + 3) = string_length + 1;
   while (i < string_length)
   {
      *(Current_Message + 4 + i) = *(p+i);
	  i++;
   }
   *(Current_Message + 4 + string_length) = NULL;
 
   Current_Message_Parameter.length = *(Current_Message + 3) + 4;
   Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}

//Ali-Add End

							