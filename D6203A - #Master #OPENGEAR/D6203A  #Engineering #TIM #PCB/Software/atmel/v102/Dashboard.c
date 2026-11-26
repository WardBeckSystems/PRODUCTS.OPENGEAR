// Dashboard.c

#include <ioCAN128v.h>
#include <macros.h>
#include "common.h"
#include "paramdef.h"
#include "OpenGear.h"
#include "CANmsg.h"
#include "CAN.h"
#include "Dashboard.h"

char Current_Message[260];
unsigned char create_message = YES;
MultiFrameMessage Current_Message_Parameter;

unsigned char dashboard_enabled = YES;
unsigned char parameter_change = NO, parameter_refresh = PARAMETER_MIN;
unsigned char parameter_tx_complete = NO;
unsigned char smpte_alarm_enabled = NO;

void SAVE_INFORMATION_EEPROM(void);
void RESTORE_INFORMATION_EEPROM(void);
void DATA_SETUP(void);
void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index);


const char MenuName_Message[] = {0x00, 0x00, 0x00, 10, chC, cha, chr, chd, SPACE, chI, chn, chf, cho, NULL}; 
const char MenuName1_Message[] = {0x00, 0x01, 0x00, 14, chC, cha, chr, chd, SPACE, chS, che, cht, cht, chi, chn, chg, chs, NULL}; 
const char MenuName0_Message[] = {0x00, 0x00, 0x01, 12, chC, cha, chr, chd, SPACE, chS, cht, cha, cht, chu, chs, NULL}; 

#ifdef WARD_BECK
const char ParamManuName_Message[] = {0x00, 0x01, 0x02, 18, chW, cha, chr, chd, DASH, chB, che, chc, chk, 
	 						   SPACE, chS, chy, chs, cht, che, chm, chs, NULL};
const char Menu0OID_Message[] = {0x00, 0x00, 0x00, 5, 0x01, 0x05, 0x01, 0x07, 0x01, 0x02, 0x01, 0x0B, 0x01, 0x04};
const char ParamProductName_Message[] = {0x00, 0x01, 0x05, 7, chD, NO6, NO2, NO0, NO3, chA, NULL};
#endif

#ifdef ROSS_VIDEO
const char ParamManuName_Message[] = {0x00, 0x01, 0x02, 15, chR, cho, chs, chs, SPACE, chV, chi, chd, che, cho, SPACE, chL, cht, chd, NULL};
const char Menu0OID_Message[] = {0x00, 0x00, 0x00, 4, 0x01, 0x05, 0x01, 0x07, 0x01, 0x02, 0x01, 0x0B};
const char ParamProductName_Message[] = {0x00, 0x01, 0x05, 9, chA, chD, chC, DASH, NO8, NO4, NO3, NO2, NULL};
#endif

#ifdef COBALT
const char ParamManuName_Message[] = {0x00, 0x01, 0x02, 15, chC, cho, chb, cha, chl, cht, SPACE, chD, chi, chg, chi, cht, cha, chl, NULL};
const char Menu0OID_Message[] = {0x00, 0x00, 0x00, 4, 0x01, 0x05, 0x01, 0x07, 0x01, 0x02, 0x01, 0x0B}; 
const char ParamProductName_Message[] = {0x00, 0x01, 0x05, 5, NO9, NO3, NO4, NO5, NULL};
#endif

const char Menu1OID_Message[] = {0x00, 0x00, 0x01, 2, 0x02, 0x01, 0x02, 0x02};
#ifdef DEBUG
const char Menu2OID_Message[] = {0x00, 0x01, 0x00, 6, 4,0, 0x03, 2, 0x03, 0x03, 0x03, 0x05, 0x03, 0x01, 3,6}; 
const char Menu3OID_Message[] = {0x00, 0x01, 0x00, 5, 4,0, 0x03, 2, 0x03, 0x03, 0x03, 0x05, 3,6};
extern unsigned char slot_address; 
#endif
#ifndef DEBUG
const char Menu2OID_Message[] = {0x00, 0x01, 0x00, 5, 4,0, 0x03, 2, 0x03, 0x03, 0x03, 0x05, 0x03, 0x01,}; 
const char Menu3OID_Message[] = {0x00, 0x01, 0x00, 4, 4,0, 0x03, 2, 0x03, 0x03, 0x03, 0x05,}; 
#endif

const char MenuSet_Message[] = {0x00, 0x00, 0x00, 7, chS, cht, cha, cht, chu, chs, NULL};
const char MenuSet1_Message[] = {0x00, 0x01, 0x00, 8, chC, cho, chn, cht, chr, cho, chl, NULL};

#ifndef DEBUG
const char ParamOIDS_Message[] = {0x00, 0x00, 0x00, 9, 
	  	   					   	 		2,2, 0x01, 0x05, 0x01, 0x0B, 0x01, 0x07, 
										0x03, 0x01, 0x03, 0x02,
										3,3, 0x01, 0x04, 1,2, 0x02, 0x01, 4,0, };
#endif										 
#ifdef DEBUG
const char ParamOIDS_Message[] = {0x00, 0x00, 0x00, 10, 
	  	   					   	 		2,2, 0x01, 0x05, 0x01, 0x0B, 0x01, 0x07, 
										3,6, 0x03, 0x01, 0x03, 0x02,
										3,3, 0x01, 0x04, 1,2, 0x02, 0x01, 4,0, }; 
#endif
//char ParamOIDS_Message[] = {0x00, 0x00, 0x00, 6, 0x02, 0x01, 0x02, 0x02, 0x03, 0x01, 0x03, 0x02,
//	 					    0x03, 0x03, 0x03, 0x04}; 

const char ParamName_Message[] = {0x00, 0x01, 0x07, 34, 
	 					 chA, chn, cha, chl, cho, chg, SPACE, 
						 cht, cho, SPACE, chD, chi, chg, chi, cht, cha, chl, SPACE,
						 chA, chu, chd, chi, cho, SPACE,
						 chC, cho, chn, chv, che, chr, cht, che, chr, NULL};
							
char ParamSoftwareRev_Message[] = {0x00, 0x01, 0x0B, 6, NO1, DOT, NO0, 0x30+SOFTWARE_VERSION, chS, NULL};
const char ParamWebsite_Message[] = {0x00, 0x01, 0x04, 18, chw, chw, chw, DOT, chw, cha, chr, chd, DASH, chb, che, chc, chk, DOT,
	 					   chc, cho, chm, NULL};

// Website 
const char ParameterWebsite_Message[] = {0x00, 0x01, 0x04, 17, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_COMBO_BOX, 8, chW, che, chb, chs, chi, cht, che, NULL, NULL_CONSTRAINT, 0};
							
// Product ID 
const char ParameterProduct_Message[] = {0x00, 0x01, 0x05, 17, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_COMBO_BOX, 8, chP, chr, cho, chd, chu, chc, cht, NULL, NULL_CONSTRAINT, 0};

// Product Name 
const char ParameterName_Message[] = {0x00, 0x01, 0x07, 14, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_COMBO_BOX, 5, chN, cha, chm, che, NULL, NULL_CONSTRAINT, 0};

// Manufacturer Name
const char ParameterManu_Message[] = {0x00, 0x01, 0x02, 21, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_TEXT_DISPLAY, 9, 
							chS, chu, chp, chp, chl, chi, che, chr, NULL, NULL_CONSTRAINT, 0};

// Software Revision
const char ParameterSoftware_Message[] = {0x00, 0x01, 0x0B, 22, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_COMBO_BOX, 13, chS, cho, chf, cht, chw, cha, chr, che, SPACE, 
							chR, che, chv, NULL, NULL_CONSTRAINT, 0};

// CARD STATUS
const char Parameter21_Message[] = {0x00, 2, 1, 96, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_COMBO_BOX, 12, chC, cha, chr, chd, SPACE, chS, cht, cha, cht, chu, chs, NULL,
							ALARM_TABLE, 76, 4, 
							0x00, 0x00, 17, chR, che, chf, SPACE, chI, chn, chp, chu, cht, SPACE, chL, cho, chc, chk, che, chd, NULL, 
							0x01, 0x02, 13, chN, cho, SPACE, chS, chD, chI, SPACE, chI, chn, chp, chu, cht, NULL,
							0x02, 0x01, 19, chR, che, chf, SPACE, chI, chn, chp, chu, cht, SPACE, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
							0x03, 0x01, 14, chA, chE, chS, NO2, SPACE, chU, chn, chl, cho, chc, chk, che, chd, NULL,
							};
							
unsigned char signal_status_change = NO;

// AES1 
const char Parameter22_Message[] = {0x00, 2, 2, 42, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_COMBO_BOX, 10, chR, che, chf, SPACE, chI, chn ,chp, chu, cht, NULL, 
							CHOICE_CONSTRAINT, 23, 2, 
							0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
							0x00, 0x01, 7, chL, cho, chc, chk, che, chd, NULL};


// SET AND SAVE 
const char Parameter31_Message[] = {0x00, 3, 1, 23, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x00, WIDGET_COMBO_BOX, 9, chS, che, cht, cht, chi, chn, chg, chs,
							NULL, CHOICE_CONSTRAINT, 9, 1, 
							0x00, 0x00, 5, chS, cha, chv, che, NULL};
							
unsigned char save_settings = NO;

// REFERENCE 
const char Parameter33_Message[] = {0x00, 0x03, 0x03, 75, 0x02,INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x00, WIDGET_RADIO_HORIZONTAL, 10, chR, che, chf, che, chr, che, chn, chc, che, NULL, 
							CHOICE_CONSTRAINT, 55, 4, 
							0x00, 0x00, 12, chF, chr, cha, chm, che, SPACE, chR, che, chf, SPACE, NO1, NULL,
							0x00, 0x01, 12, chF, chr, cha, chm, che, SPACE, chR, che, chf, SPACE, NO2, NULL,
							0x00, 0x02, 9, chE, chx, cht, che, chr, chn, cha, chl, NULL, 
							0x00, 0x03, 9, chI, chn, cht, che, chr, chn, cha, chl, NULL, 
							};

unsigned char reference =0, preference = 0xFF;
							
// REFERENCE 
const char Parameter32_Message[] = {0x00, 0x03, 0x02, 84, 0x02, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x00, WIDGET_RADIO_HORIZONTAL, 25, chI, chn, cht, che, chr, chn, cha, chl, SPACE, chR, che, chf, SPACE, chS, cha, chm, chp, chl, che, SPACE, chR, cha, cht, che, NULL, 
							CHOICE_CONSTRAINT, 49, 5, 
							0x00, 0x00, 6, NO3, NO2, chk, chH, chz, NULL, 
							0x00, 0x01, 8, NO4, NO4, DOT, NO1, chk, chH, chz, NULL, 
							0x00, 0x02, 6, NO4, NO8, chk, chH, chz, NULL,
							0x00, 0x03, 6, NO9, NO6, chk, chH, chz, NULL,
							0x00, 0x04, 7, NO1, NO9, NO2, chk, chH, chz, NULL
							};

unsigned char sample_rate = 0, psample_rate = 0xFF;
							
unsigned char send_parameter_change = YES;

// AD RESULT 
const char Parameter36_Message[] = {0x00, 3, 6, 25, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_COMBO_BOX, 10, chA, chD, SPACE, chR, che, chs, chu, chl, cht, NULL, 
							RANGE_CONSTRAINT, 6, 0,0, 0x03, 0xff, 0,1};

		
MultiFrameMessage Parameter21, Parameter22, Parameter31;
MultiFrameMessage Parameter32, Parameter36, Parameter33;
MultiFrameMessage ParamOIDS;
MultiFrameMessage Menu0OID, Menu1OID, Menu2OID, Menu3OID, MenuSet, MenuSet1;
MultiFrameMessage MenuName, MenuName0, MenuName1;
MultiFrameMessage ParameterProduct, ParameterBoard, ParameterSoftware, ParameterManu;
MultiFrameMessage ParamProductName, ParamBoardRev, ParamSoftwareRev, ParamManuName;
MultiFrameMessage ParamWebsite, ParameterWebsite;
MultiFrameMessage ParamName, ParameterName;

void MESSAGE_CREATOR_PARAMETER_22_RESPONSE(void);
void MESSAGE_CREATOR_PARAMETER_22(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_21(void);
void MESSAGE_CREATOR_PARAMETER_40(void);
void MESSAGE_CREATOR_SNMP_BASE_RESPONSE(void);
void MESSAGE_CREATOR_SNMP_OID_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
void MESSAGE_CREATOR_PARAMETER_12_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
void MESSAGE_CREATOR_PARAMETER_15_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
void MESSAGE_CREATOR_PARAMETER_1B_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
void MESSAGE_CREATOR_PARAMETER_17_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
void MESSAGE_CREATOR_PARAMETER_22_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
void MESSAGE_CREATOR_PARAMETER_31_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
void MESSAGE_CREATOR_PARAMETER_32_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
void MESSAGE_CREATOR_PARAMETER_33_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
void MESSAGE_CREATOR_PARAMETER_14_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);

void MESSAGE_CREATOR_PARAMETER_22_SNMP_TRAP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);

/*****************************************************/
void PARAMETER_UPDATE(void)
{
 if (parameter_change == NO){
 	//if (Astatus != pAstatus){
	if (Astatus_change == YES){
 	   Astatus_change = NO;
	   parameter_refresh = AES1_LOCK;
	   parameter_change = YES;
	   //pAstatus = Astatus;
	   signal_status_change = YES;
	   //send_parameter_change = YES;
	   //lock_status_changed = YES;
	   }
	else if (reference != preference){
 	   parameter_refresh = REFERENCE;
	   parameter_change = YES;
	   preference = reference;
	   //send_parameter_change = YES;
	   }
 	//else if (sample_rate != psample_rate){
	else if (sample_rate_change == YES){
	   sample_rate_change = NO;
	   parameter_refresh = SAMPLE_RATE;
	   parameter_change = YES;
	   //psample_rate = sample_rate;
	   //if (reference_sel == INTERNAL_REF)
	   //	  reset_adc = YES;
	   }
	else if (signal_status_change == YES){
	   parameter_refresh = SIGNAL_STATUS;
	   parameter_change = YES;
	   signal_status_change = NO;
	   }
/*	else if (send_parameter_change == YES){
	   parameter_refresh = PARAMETER_CHANGE;
	   parameter_change = YES;
	   send_parameter_change = NO;
	   }*/
	else if ((parameter_change == NO) && (parameter_tx_complete == YES)){
	   if (parameter_refresh >= PARAMETER_MAX)
	   	  parameter_refresh = PARAMETER_MIN;
	   else
	      parameter_refresh++;
	   }
 	}
}
 
/**************************************************************/
/******** THIS IS THE SECTION FOR CAN SUBROUTINES *****************/
/***********************************************************/
void DATA_SETUP(void)
{
   unsigned char temp;
   
//   *(ParamBoardRev_Message+8) = board_revision;
   
   temp = sizeof(MenuSet_Message);
   MenuSet.length = temp;
   MenuSet.CRC = getMessageCrc(MenuSet_Message, MenuSet.length, 0);
   
   temp = sizeof(MenuName_Message);
   MenuName.length = temp;
   MenuName.CRC = getMessageCrc(MenuName_Message, MenuName.length, 0);
   
   temp = sizeof(MenuName0_Message);
   MenuName0.length = temp;
   MenuName0.CRC = getMessageCrc(MenuName0_Message, MenuName0.length, 0);
  
   temp = sizeof(MenuName1_Message);
   MenuName1.length = temp;
   MenuName1.CRC = getMessageCrc(MenuName1_Message, MenuName1.length, 0);
   
   temp = sizeof(MenuSet1_Message);
   MenuSet1.length = temp;
   MenuSet1.CRC = getMessageCrc(MenuSet1_Message, MenuSet1.length, 0);

   temp = sizeof(Menu0OID_Message);
   Menu0OID.length = temp;
   Menu0OID.CRC = getMessageCrc(Menu0OID_Message, Menu0OID.length, 0);

   temp = sizeof(Menu1OID_Message);
   Menu1OID.length = temp;
   Menu1OID.CRC = getMessageCrc(Menu1OID_Message, Menu1OID.length, 0);

   temp = sizeof(Menu2OID_Message);
   Menu2OID.length = temp;
   Menu2OID.CRC = getMessageCrc(Menu2OID_Message, Menu2OID.length, 0);

   temp = sizeof(Menu3OID_Message);
   Menu3OID.length = temp;
   Menu3OID.CRC = getMessageCrc(Menu3OID_Message, Menu3OID.length, 0);

   temp = sizeof(ParamOIDS_Message);
   ParamOIDS.length = temp;
   ParamOIDS.CRC = getMessageCrc(ParamOIDS_Message, ParamOIDS.length, 0);
   
   temp = sizeof(Parameter21_Message);
   Parameter21.length = temp;
   Parameter21.CRC = getMessageCrc(Parameter21_Message, Parameter21.length, 0);
   
   temp = sizeof(Parameter22_Message);
   Parameter22.length = temp;
   Parameter22.CRC = getMessageCrc(Parameter22_Message, Parameter22.length, 0);
   
   temp = sizeof(Parameter31_Message);
   Parameter31.length = temp;
   Parameter31.CRC = getMessageCrc(Parameter31_Message, Parameter31.length, 0);
   
   temp = sizeof(Parameter32_Message);
   Parameter32.length = temp;
   Parameter32.CRC = getMessageCrc(Parameter32_Message, Parameter32.length, 0);
   
   temp = sizeof(Parameter36_Message);
   Parameter36.length = temp;
   Parameter36.CRC = getMessageCrc(Parameter36_Message, Parameter36.length, 0);
  
   temp = sizeof(Parameter33_Message);
   Parameter33.length = temp;
   Parameter33.CRC = getMessageCrc(Parameter33_Message, Parameter33.length, 0);
   
   temp = sizeof(ParameterProduct_Message);
   ParameterProduct.length = temp;
   ParameterProduct.CRC = getMessageCrc(ParameterProduct_Message, ParameterProduct.length, 0);
   
   temp = sizeof(ParameterName_Message);
   ParameterName.length = temp;
   ParameterName.CRC = getMessageCrc(ParameterName_Message, ParameterName.length, 0);
   
   WDR();
   
   temp = sizeof(ParamWebsite_Message);
   ParamWebsite.length = temp;
   ParamWebsite.CRC = getMessageCrc(ParamWebsite_Message, ParamWebsite.length, 0);
   
   temp = sizeof(ParameterWebsite_Message);
   ParameterWebsite.length = temp;
   ParameterWebsite.CRC = getMessageCrc(ParameterWebsite_Message, ParameterWebsite.length, 0);
   
   WDR();
   
   temp = sizeof(ParamName_Message);
   ParamName.length = temp;
   ParamName.CRC = getMessageCrc(ParamName_Message, ParamName.length, 0);
   
   temp = sizeof(ParameterSoftware_Message);
   ParameterSoftware.length = temp;
   ParameterSoftware.CRC = getMessageCrc(ParameterSoftware_Message, ParameterSoftware.length, 0);

   temp = sizeof(ParameterManu_Message);
   ParameterManu.length = temp;
   ParameterManu.CRC = getMessageCrc(ParameterManu_Message, ParameterManu.length, 0);
   
   temp = sizeof(ParamProductName_Message);
   ParamProductName.length = temp;
   ParamProductName.CRC = getMessageCrc(ParamProductName_Message, ParamProductName.length, 0);
    
   temp = sizeof(ParamManuName_Message);
   ParamManuName.length = temp;
   ParamManuName.CRC = getMessageCrc(ParamManuName_Message, ParamManuName.length, 0);
   
   temp = sizeof(ParamSoftwareRev_Message);
   ParamSoftwareRev.length = temp;
   ParamSoftwareRev.CRC = getMessageCrc1(ParamSoftwareRev_Message, ParamSoftwareRev.length, 0);
 	 
}
/********************************************************************/
void CAN_TX_TIMER(void)
{
 	 if (completed_CAN_tx == YES){//if (allow_tx == NO){
	   completed_CAN_tx = NO; //allow_tx = YES;
	   if ((frame_count == 0) && (start_parameter_dump == NO)){
	   	  //COM_ACTIVITY_LED_ON;
	   	  destination_address = CANADDR_TRAP;
		  flags = 3;
			
		  message_type_response = CANMSG_TRAP;
		  length = 1;
		  MOb_buffer[MOB_buffer_free].buffer[0] = CANTRAP_RESTART; // return code
		  
		  timer_constant = TIMER_CONSTANT;
		  //start_parameter_dump = YES;
		  
		  CANTX(MOB_buffer_free);
	   	  time_elasped = 0;
	   	  }
	   else if (frame_count == 0){
    		COM_ACTIVITY_LED_ON;
	   		destination_address = CANADDR_TRAP;
			//destination_address = GEAR_CONTROLLER;
			flags = 3;
			
			if (parameter_refresh == AES1_LOCK){ 
/*			   flags = 2;
			   destination_address = GEAR_CONTROLLER;
			   message_type_response = BIT7 | CANMSG_GET_PARAM; 
			   message_type = CANMSG_GET_PARAM;
			   
			   mob_temp = NO_MOb_buffers-2;
			   MOb_buffer[mob_temp].buffer[1] = 2;
			   MOb_buffer[mob_temp].buffer[2] = 2;
			   
			   if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_22_RESPONSE();
				 create_message = NO;
				 }
				 
			   frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	   if (flags == 1)
			  	 create_message = YES;*/
			 message_type_response = CANMSG_REPORT_PARAM;
	   		     
			length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x02;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x02;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	if ((Astatus == NO_LOCK) && (reference != INTERNAL_REF) && (smpte_alarm_enabled)){  
		 		 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
		 		 MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // aes1 no lock
		 		 }
			else if ((Astatus == NO_LOCK) && (reference != INTERNAL_REF) && (smpte_alarm_enabled != YES)){  
		 		 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
		 		 MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // aes1 no lock
		 		 }
			else{
		     	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
		 	 	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // LOCKED
		 	 	  }
			
		 	   }
/*			else if (parameter_refresh == PARAMETER_CHANGE){
			  destination_address = CANADDR_TRAP;
		  	  flags = 3;
			
		  	  message_type_response = CANMSG_TRAP;
		  	  length = 4;
		  	  MOb_buffer[MOB_buffer_free].buffer[0] = OGP_PARAM_CHANGE; // return code
		  	  MOb_buffer[MOB_buffer_free].buffer[1] = 3; // return code
		  	  MOb_buffer[MOB_buffer_free].buffer[2] = 2; // return code
		  	  if ((reference == INTERNAL_REF) || (Astatus == NO_LOCK))
			  	 MOb_buffer[MOB_buffer_free].buffer[3] = ACCESS_READWRITE; // return code
		  	  else
			  	  MOb_buffer[MOB_buffer_free].buffer[3] = ACCESS_READONLY; // return code
			  }*/
			else if (parameter_refresh == REFERENCE){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x03;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x03;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = reference;  // NO LOCK
			   }
			
			else if (parameter_refresh == SIGNAL_STATUS){
				 message_type_response = CANMSG_REPORT_PARAM;
	   			 length = 6;
				 frame_count = 0;
				 MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
				 // OID for which the value will be provided
				 MOb_buffer[MOB_buffer_free].buffer[1] = 0x02;
				 MOb_buffer[MOB_buffer_free].buffer[2] = 0x01;
				 // data field length  = 2
				 MOb_buffer[MOB_buffer_free].buffer[3] = ALARM_PARAM_SIZE; 
				 // value
				 if ((Astatus == NO_LOCK) && (reference != INTERNAL_REF) && (smpte_alarm_enabled)){  
		 		 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
		 		 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // aes1 no lock
		 		 	}
				 else{
		    	 	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
		 		 	  MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // LOCKED
		 		 	  }
				 }
			
			else if (parameter_refresh == SAMPLE_RATE){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x03;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x02;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = sample_rate;  // DISABLED
			   }
			           
			parameter_tx_complete = YES;
			parameter_change = NO;
			
			timer_constant = TIMER_CONSTANT;
			//initial_start = YES;
			
			CANTX(MOB_buffer_free);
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
	 COM_ACTIVITY_LED_OFF;
	 }
}
/**********************************************************************/
void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index)
{
 flags = 3;
 switch(message_type){
 	case CANMSG_GET_NUMPARAMS:
		 length = 3;
		 frame_count = 0;  // reset count
		 message_type_response = (CANMSG_RESPONSE | message_type);
		 //initial_start = YES;
		 start_parameter_dump = YES;
		 
		 // return code
		 MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; 
		 // number of parameters = 11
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
		 	 //COM_ERROR_LED_ON;
			 length = 1;
		 	 frame_count = 0;  // reset count
		 	  // return code
		 	 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
		 	 }
		 break;
	case CANMSG_GET_DESCRIPTOR:
		 message_type_response = (CANMSG_RESPONSE | message_type);
		 if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_21();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_22(2,2);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
			 
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_40();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter31, Parameter31_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter32, Parameter32_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter36, Parameter36_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter33, Parameter33_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){ 
		 	frame_count = MultiFrameMessageTransmission(ParameterProduct, ParameterProduct_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ 
		 	frame_count = MultiFrameMessageTransmission(ParameterManu, ParameterManu_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){ 
		 	frame_count = MultiFrameMessageTransmission(ParameterName, ParameterName_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
/*		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){ 
		 	frame_count = MultiFrameMessageTransmission(ParameterBoard, ParameterBoard_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}*/
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x0B)){ 
		 	frame_count = MultiFrameMessageTransmission(ParameterSoftware, ParameterSoftware_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){ 
		 	frame_count = MultiFrameMessageTransmission(ParameterWebsite, ParameterWebsite_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else{
		 	 //COM_ERROR_LED_ON;
			 length = 1;
		 	 frame_count = 0;  // reset count
		 	  // return code
		 	 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
		 	 }
		 	 
		 break;
	  case CANMSG_GET_PARAM:
		 message_type_response = (CANMSG_RESPONSE | message_type);
		 if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ 
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x01
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		 	if ((Astatus == NO_LOCK) && (reference != INTERNAL_REF) && (smpte_alarm_enabled)){  
		 		 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
		 		 MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // aes1 no lock
		 		 }
			else{
		     	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
		 	 	  MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // LOCKED
		 	 	  }
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){
/*		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_22_RESPONSE();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;*/
			length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x01
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		 	if ((Astatus == NO_LOCK) && (reference != INTERNAL_REF) && (smpte_alarm_enabled)){  
		 		 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
		 		 MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // aes1 no lock
		 		 }
			else if ((Astatus == NO_LOCK) && (reference != INTERNAL_REF) && (smpte_alarm_enabled != YES)){  
		 		 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
		 		 MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // aes1 no lock
		 		 }
			else{
		     	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
		 	 	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // LOCKED
		 	 	  }
			
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			MOb_buffer[MOB_buffer_free].buffer[5] = smpte_alarm_enabled;  // ENABLED
			}
		 
		  else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			MOb_buffer[MOB_buffer_free].buffer[5] = reference;  // OUTPUT1
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			MOb_buffer[MOB_buffer_free].buffer[5] = sample_rate;  // OUTPUT1
			}
	  else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // DISABLED
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		 	MOb_buffer[MOB_buffer_free].buffer[4] = ad_result_upper;
			MOb_buffer[MOB_buffer_free].buffer[5] = ad_result_lower;  // ENABLED
			//MOb_buffer[MOB_buffer_free].buffer[4] = 0;
			//MOb_buffer[MOB_buffer_free].buffer[5] = slot_address;  // ENABLED
			}
		  
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){ 
		 	  frame_count = MultiFrameMessageTransmission(ParamProductName, ParamProductName_Message, frame_count);
		 	  mob_temp = MOB_index;
		 	  }

		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){ 
		 	  frame_count = MultiFrameMessageTransmission(ParamName, ParamName_Message, frame_count);
		 	  mob_temp = MOB_index;
		 	  }

		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ 
		 	  frame_count = MultiFrameMessageTransmission(ParamManuName, ParamManuName_Message, frame_count);
		 	  mob_temp = MOB_index;
		 	  }

/*		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){ 
		      frame_count = MultiFrameMessageTransmission1(ParamBoardRev, ParamBoardRev_Message, frame_count);
		 	  mob_temp = MOB_index;
		 	  }
*/
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x0B)){ 
		      frame_count = MultiFrameMessageTransmission1(ParamSoftwareRev, ParamSoftwareRev_Message, frame_count);
		 	  mob_temp = MOB_index;
		 	  }
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){ 
		 	  frame_count = MultiFrameMessageTransmission(ParamWebsite, ParamWebsite_Message, frame_count);
		 	  mob_temp = MOB_index;
		 	  }

		 else{
		 	 //COM_ERROR_LED_ON;
			 length = 1;
		 	 frame_count = 0;  // reset count
		 	  // return code
		 	 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
		 	 }
		 break;
	case CANMSG_SET_PARAM:
		 message_type_response = (CANMSG_RESPONSE | message_type);
		 if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		 	if (dashboard_enabled){
			   reference = MOb_buffer[MOB_index].buffer[5];
			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4]; //0x02
			   MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5]; //0x02
			   }
			else{
			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4]; //0x02
			   MOb_buffer[MOB_buffer_free].buffer[5] = reference; //0x02
			   }
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){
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
			save_settings = INVERT_DATA(MOb_buffer[MOB_index].buffer[5]);
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){
		 	length = 6;
		 	frame_count = 0;
		 	
			MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
			// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		 	if (dashboard_enabled){
			   sample_rate = MOb_buffer[MOB_index].buffer[5];
			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4]; //0x02
			   MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5]; //0x02
			   }
			else{
			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4]; //0x02
			   MOb_buffer[MOB_buffer_free].buffer[5] = sample_rate; //0x02
			   }
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 4
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
			MOb_buffer[MOB_buffer_free].buffer[4] = ad_result_upper;
			MOb_buffer[MOB_buffer_free].buffer[5] = ad_result_lower;  
			//MOb_buffer[MOB_buffer_free].buffer[4] = 0;
			//MOb_buffer[MOB_buffer_free].buffer[5] = slot_address;  // ENABLED
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){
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
			smpte_alarm_enabled = (MOb_buffer[MOB_index].buffer[5]);
			}
		 
		 else{
		 	 //COM_ERROR_LED_ON;
			 length = 1;
		 	 frame_count = 0;  // reset count
		 	  // return code
		 	 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
		 	 }
		 break;
	
	case CANMSG_GET_MENUSET_NAME:
		 message_type_response = (CANMSG_RESPONSE | message_type);
		 COM_ERROR_LED_OFF;
		 if (MOb_buffer[MOB_index].buffer[1] == 0x00){ //checking which menu
		 	frame_count = MultiFrameMessageTransmission(MenuSet, MenuSet_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if (MOb_buffer[MOB_index].buffer[1] == 0x01){ //checking which menu
		 	frame_count = MultiFrameMessageTransmission(MenuSet1, MenuSet1_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else{
		 	 //COM_ERROR_LED_ON;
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
		 COM_ERROR_LED_OFF;
		 
		 if (MOb_buffer[MOB_index].buffer[1] == 0x00){ //checking which menu
		 	// return code
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; 
		 	// which group is being reported
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x00
			// submenu count
		 	MOb_buffer[MOB_buffer_free].buffer[2] = 0x02;
			}
		 else if (MOb_buffer[MOB_index].buffer[1] == 0x01){ //checking which menu
		 	// return code
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; 
		 	// which group is being reported
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x01
			// submenu count
		 	MOb_buffer[MOB_buffer_free].buffer[2] = 0x01;
			}
		 
		 else{
		 	 //COM_ERROR_LED_ON;
			 length = 1;
		 	 frame_count = 0;  // reset count
		 	  // return code
		 	 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
		 	 
			 }
		 break;
	case CANMSG_GET_MENU_NAME:
		 message_type_response = (CANMSG_RESPONSE | message_type);
		 COM_ERROR_LED_OFF;
		 if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){ //checking which menu
		 	frame_count = MultiFrameMessageTransmission(MenuName, MenuName_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){ //checking which menu
		 	frame_count = MultiFrameMessageTransmission(MenuName1, MenuName1_Message, frame_count);
			mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ //checking which menu
		 	frame_count = MultiFrameMessageTransmission(MenuName0, MenuName0_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else{
		 	 //COM_ERROR_LED_ON;
			 length = 1;
		 	 frame_count = 0;  // reset count
		 	  // return code
		 	 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
		 	 }
		 break;
	case CANMSG_GET_MENU_OIDS:
		 message_type_response = (CANMSG_RESPONSE | message_type);
		 COM_ERROR_LED_OFF;
		 if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){ //checking which menu
		 	frame_count = MultiFrameMessageTransmission(Menu0OID, Menu0OID_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ //checking which menu
		 	frame_count = MultiFrameMessageTransmission(Menu1OID, Menu1OID_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){ //checking which menu
		 	if (dashboard_enabled == YES)
			   frame_count = MultiFrameMessageTransmission(Menu2OID, Menu2OID_Message, frame_count);
			else
				frame_count = MultiFrameMessageTransmission(Menu3OID, Menu3OID_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else{
		 	 //COM_ERROR_LED_ON;
			 length = 1;
		 	 frame_count = 0;  // reset count
		 	  // return code
		 	 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
		 	 
			 } 
		 break;
	case CANMSG_REBOOT:
		 message_type_response = (CANMSG_RESPONSE | message_type);
		 length = 1;
		 frame_count = 0;
		 // return code
		 MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; 
		 reboot_device = YES;
		 break;
   case CANMSG_GET_SNMP_BASE:
		 message_type_response = (CANMSG_RESPONSE | message_type);
		 //length = 1;
		 //frame_count = 0;  // reset count
		 // return code
		 //MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED;
		 
		 if (create_message == YES){
			MESSAGE_CREATOR_SNMP_BASE_RESPONSE();
			create_message = NO;
			}
				 
		 frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 mob_temp = MOB_index;
			  
		 if (flags == 1)
			create_message = YES;
		 break;
	case CANMSG_GET_SNMP_OID:
		 message_type_response = (CANMSG_RESPONSE | message_type);
		 if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_22_SNMP_RESPONSE(MOb_buffer[MOB_index].buffer[1], MOb_buffer[MOB_index].buffer[2]);
			   create_message = NO;
			   }
				 
		 	frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			  
		 	if (flags == 1)
			   create_message = YES;
		    }
		 
/*		 if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_12_SNMP_RESPONSE(MOb_buffer[MOB_index].buffer[1], MOb_buffer[MOB_index].buffer[2]);
			   create_message = NO;
			   }
				 
		 	frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			  
		 	if (flags == 1)
			   create_message = YES;
		    }*/
#ifdef WARD_BECK			
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_14_SNMP_RESPONSE(MOb_buffer[MOB_index].buffer[1], MOb_buffer[MOB_index].buffer[2]);
			   create_message = NO;
			   }
				 
		 	frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			  
		 	if (flags == 1)
			   create_message = YES;
		    }
#endif
/*		
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_15_SNMP_RESPONSE(MOb_buffer[MOB_index].buffer[1], MOb_buffer[MOB_index].buffer[2]);
			   create_message = NO;
			   }
				 
		 	frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			  
		 	if (flags == 1)
			   create_message = YES;
		    }
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_17_SNMP_RESPONSE(MOb_buffer[MOB_index].buffer[1], MOb_buffer[MOB_index].buffer[2]);
			   create_message = NO;
			   }
				 
		 	frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			  
		 	if (flags == 1)
			   create_message = YES;
		    }
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x0B)){
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_1B_SNMP_RESPONSE(MOb_buffer[MOB_index].buffer[1], MOb_buffer[MOB_index].buffer[2]);
			   create_message = NO;
			   }
				 
		 	frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			  
		 	if (flags == 1)
			   create_message = YES;
		    }*/
/*		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_31_SNMP_RESPONSE(MOb_buffer[MOB_index].buffer[1], MOb_buffer[MOB_index].buffer[2]);
			   create_message = NO;
			   }
				 
		 	frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			  
		 	if (flags == 1)
			   create_message = YES;
		    }*/
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_32_SNMP_RESPONSE(MOb_buffer[MOB_index].buffer[1], MOb_buffer[MOB_index].buffer[2]);
			   create_message = NO;
			   }
				 
		 	frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			  
		 	if (flags == 1)
			   create_message = YES;
		    }
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_33_SNMP_RESPONSE(MOb_buffer[MOB_index].buffer[1], MOb_buffer[MOB_index].buffer[2]);
			   create_message = NO;
			   }
				 
		 	frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			  
		 	if (flags == 1)
			   create_message = YES;
		    }
		 else{
		    length = 3;
		 	frame_count = 0;  // reset count
		 	// return code
		 	MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_PARAM_NOTFOUND;
			MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1];
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2];
			
			}
		 break;
	case CANMSG_GET_SNMP_TRAP:
		 message_type_response = (CANMSG_RESPONSE | message_type);
		 if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_22_SNMP_TRAP_RESPONSE(MOb_buffer[MOB_index].buffer[1], MOb_buffer[MOB_index].buffer[2]);
			   create_message = NO;
			   }
				 
		 	frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			  
		 	if (flags == 1)
			   create_message = YES;
		    }
		 else{
		 	length = 3;
		 	frame_count = 0;  // reset count
		 	// return code
		 	MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_PARAM_NOTFOUND;
			MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1];
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2];
			}
		 break;

	default:
	 	message_type_response = (CANMSG_RESPONSE | message_type);
		//COM_ERROR_LED_ON;
		length = 1;
		frame_count = 0;  // reset count
		// return code
		MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
		}
}
/****************************************************************************/
void SAVE_INFORMATION_EEPROM(void)
{
	
 SAVE_DATA(10, 0xAA);
 
 WDR();
 
 SAVE_DATA(13, reference);      
 
 WDR();
 
 SAVE_DATA(14, sample_rate);  
 
 WDR();
 }
/*************************************************************************/
void RESTORE_INFORMATION_EEPROM(void)
{
 if (EEPROMread(10) == 0xAA){
 	
	WDR();
	reference =	EEPROMread(13);
 	sample_rate = EEPROMread(14);
    WDR();
	}

}
/******************************************************************************
#define P22_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_22(unsigned char OID1, unsigned char OID2)
{
 int string_length, i = 0;
 char version_number = 2;
 char *p = "Ref Input";
 
 string_length = strlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = STRING_PARAM_TYPE;
 *(Current_Message + 6) = 0;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_ICON_DISPLAY;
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
/******************************************************************************/
#define P22_ENTRIES 3
void MESSAGE_CREATOR_PARAMETER_22(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 0;
 char *p = "Ref Input";
 
 int string_length_entries[P22_ENTRIES];
 int value[P22_ENTRIES];
 char *p_entries[P22_ENTRIES];
 
 string_length_parameter = strlen(p);
 
 p_entries[0] = "Locked";
 value[0] = 0x0000;
 string_length_entries[0] = strlen(p_entries[0]);
 
 p_entries[1] = "Unlocked";
 value[1] = 0x0101;
 string_length_entries[1] = strlen(p_entries[1]);
 
 p_entries[2] = "Unlocked";
 value[2] = 0x0201;
 string_length_entries[2] = strlen(p_entries[2]);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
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
/*****************************************************************************/
void MESSAGE_CREATOR_PARAMETER_22_RESPONSE(void)
{
 int string_length, i = 0;
 char *p1 = "Unlocked <#FF0000>";
 char *p2 = "Locked <#00FF00>";
 char *p;
 
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 2;
 *(Current_Message + 2) = 2;
 
 if ((Astatus != NO_LOCK) || (reference == INTERNAL_REF)){
 	p = p2;
	}
 else{
 	p = p1;
	}
 
 string_length = strlen(p);
 *(Current_Message + 3) = string_length + 1;
 
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
}
/*******************************************************************************/
#define P21_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_21(void)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 0;
 char *p = "Card Status";
 
 int string_length_entries[P21_ENTRIES];
 int value[P21_ENTRIES];
 char *p_entries[P21_ENTRIES];
 
 string_length_parameter = strlen(p);
 
 p_entries[0] = "OK";
 value[0] = 0x0000;
 string_length_entries[0] = strlen(p_entries[0]);
 
 p_entries[1] = "Ref Input Unlocked";
 value[1] = 0x0201;
 //value[1] = 0x0000;
 string_length_entries[1] = strlen(p_entries[1]);
 
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x02;
 *(Current_Message + 2) = 0x01;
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
 while (j < P21_ENTRIES){
 	  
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
/*******************************************************************************/
#define P40_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_40(void)
{
 int string_length_parameter;
 int i = 0, j = 0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Notify on Card Fault";
 
 int string_length_entries[P40_ENTRIES];
 int value[P40_ENTRIES];
 char *p_entries[P40_ENTRIES];
 
 string_length_parameter = strlen(p);
 
 p_entries[0] = "No";
 value[0] = 0x0000;
 string_length_entries[0] = strlen(p_entries[0]);
 
 p_entries[1] = "Yes";
 value[1] = 0x0001;
 string_length_entries[1] = strlen(p_entries[1]);
 
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x04;
 *(Current_Message + 2) = 0x00;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_PARAM_TYPE;
 *(Current_Message + 6) = INT16_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READWRITE;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_CHECKBOX;
 *(Current_Message + 10) = string_length_parameter + 1;
 i = 0;
 while (i < string_length_parameter){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length_parameter) = NULL;
 *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
 *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
 *(Current_Message + 11 + string_length_parameter + 3) = P40_ENTRIES;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 while (j < P40_ENTRIES){
 	  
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
/*****************************************************************************/
void MESSAGE_CREATOR_SNMP_BASE_RESPONSE(void)
{
 int string_length, i = 0;
#ifdef ROSS_VIDEO
 char *p = "27399.1.1.12";
#endif

#ifdef WARD_BECK
 char *p = "25030.1.1.12";
#endif
 
 
 
 *(Current_Message + 0) = 0x00;
 
 string_length = strlen(p);
 *(Current_Message + 1) = string_length + 1;
 
 while (i < string_length){
 	   *(Current_Message + 2 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 2 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 1) + 2;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
}
/*****************************************************************************/
void MESSAGE_CREATOR_PARAMETER_22_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
{
 int string_length, i = 0;
// char *p = "0.1";
 char *p = "1.4.1.1";
 
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = openGearOID_MSB;
 *(Current_Message + 2) = openGearOID_LSB;
 string_length = strlen(p);
 *(Current_Message + 3) = string_length + 1;
 
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
}
/*****************************************************************************/
void MESSAGE_CREATOR_PARAMETER_22_SNMP_TRAP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
{
 int string_length, i = 0;
 char *p = "0.1";
// char *p = "1.4.1.1";
 
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = openGearOID_MSB;
 *(Current_Message + 2) = openGearOID_LSB;
 string_length = strlen(p);
 *(Current_Message + 3) = string_length + 1;
 
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
}
/*****************************************************************************/
void MESSAGE_CREATOR_PARAMETER_14_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
{
 int string_length, i = 0;
 char *p = "1.2.1.8";
 
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = openGearOID_MSB;
 *(Current_Message + 2) = openGearOID_LSB;
 string_length = strlen(p);
 *(Current_Message + 3) = string_length + 1;
 
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
}
/*****************************************************************************/
void MESSAGE_CREATOR_PARAMETER_15_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
{
 int string_length, i = 0;
 char *p = "1.2.1.3";
 
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = openGearOID_MSB;
 *(Current_Message + 2) = openGearOID_LSB;
 string_length = strlen(p);
 *(Current_Message + 3) = string_length + 1;
 
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
}
/*****************************************************************************/
void MESSAGE_CREATOR_PARAMETER_12_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
{
 int string_length, i = 0;
 char *p = "1.2.1.2";
 
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = openGearOID_MSB;
 *(Current_Message + 2) = openGearOID_LSB;
 string_length = strlen(p);
 *(Current_Message + 3) = string_length + 1;
 
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
}
/*****************************************************************************/
void MESSAGE_CREATOR_PARAMETER_17_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
{
 int string_length, i = 0;
 char *p = "1.2.1.7";
 
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = openGearOID_MSB;
 *(Current_Message + 2) = openGearOID_LSB;
 string_length = strlen(p);
 *(Current_Message + 3) = string_length + 1;
 
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
}
/*****************************************************************************/
void MESSAGE_CREATOR_PARAMETER_1B_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
{
 int string_length, i = 0;
 char *p = "1.2.1.4";
 
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = openGearOID_MSB;
 *(Current_Message + 2) = openGearOID_LSB;
 string_length = strlen(p);
 *(Current_Message + 3) = string_length + 1;
 
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
}
/*****************************************************************************/
void MESSAGE_CREATOR_PARAMETER_31_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
{
 int string_length, i = 0;
 char *p = "1.3.1.3";
 
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = openGearOID_MSB;
 *(Current_Message + 2) = openGearOID_LSB;
 string_length = strlen(p);
 *(Current_Message + 3) = string_length + 1;
 
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
}
/*****************************************************************************/
void MESSAGE_CREATOR_PARAMETER_32_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
{
 int string_length, i = 0;
 char *p = "1.3.1.1";
 
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = openGearOID_MSB;
 *(Current_Message + 2) = openGearOID_LSB;
 string_length = strlen(p);
 *(Current_Message + 3) = string_length + 1;
 
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
}
/*****************************************************************************/
void MESSAGE_CREATOR_PARAMETER_33_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
{
 int string_length, i = 0;
 char *p = "1.3.1.2";
 
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = openGearOID_MSB;
 *(Current_Message + 2) = openGearOID_LSB;
 string_length = strlen(p);
 *(Current_Message + 3) = string_length + 1;
 
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
}
/*****************************************************************************/
void MESSAGE_CREATOR_SNMP_OID_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
{
 int string_length, i = 0;
 char *p = "1.1";
 
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = openGearOID_MSB;
 *(Current_Message + 2) = openGearOID_LSB;
 string_length = strlen(p);
 *(Current_Message + 3) = string_length + 1;
 
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
}
			