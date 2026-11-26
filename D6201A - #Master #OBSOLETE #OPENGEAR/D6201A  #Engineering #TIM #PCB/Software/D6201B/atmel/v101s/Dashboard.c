// Dashboard.c

#include "common.h"
#include "paramdef.h"
#include "OpenGear.h"
#include "CANmsg.h"
#include "CAN.h"
#include "Dashboard.h"

unsigned char smpte_alarm_enabled = NO;

unsigned char paes1_lock = NO, paes2_lock = NO;
unsigned char peq1_active = NO, peq2_active = NO;
unsigned char signal_status_change = YES;
unsigned char eq1_active = NO, eq2_active = NO;
unsigned char aes1_lock = NO, aes2_lock = NO;
unsigned char select1 = OUTPUT1, select2 = OUTPUT2;
unsigned char pselect1 = OUTPUT1, pselect2 = OUTPUT2;
unsigned char dashboard_enabled = YES;
unsigned char src_select = NO, psrc_select= YES;
unsigned char mode, pmode;

const char MenuName_Message[] = {0x00, 0x00, 0x00, 10, chC, cha, chr, chd, SPACE, chI, chn, chf, cho, NULL}; 
const char MenuName1_Message[] = {0x00, 0x01, 0x00, 14, chC, cha, chr, chd, SPACE, chS, che, cht, cht, chi, chn, chg, chs, NULL}; 
const char MenuName0_Message[] = {0x00, 0x00, 0x01, 12, chC, cha, chr, chd, SPACE, chS, cht, cha, cht, chu, chs, NULL}; 
const char Menu1OID_Message[] = {0x00, 0x01, 0x00, 10, 4,0, 0x03, 10, 7,11, 0x03, 2, 0x03, 5, 7,12, 3,3, 0x03, 6, 3,1, 3,8, 3,11, 3,4, }; 
const char Menu2OID_Message[] = {0x00, 0x00, 0x01, 3, 0x02, 0x01, 0x02, 0x02, 0x02, 0x03}; 
const char Menu3OID_Message[] = {0x00, 0x01, 0x00, 9, 4,0, 0x03, 10, 7,11, 0x03, 2, 0x03, 5, 7,12, 3,3, 0x03, 6, 3,8, 3,11, 3,4, }; 

const char MenuSet_Message[] = {0x00, 0x00, 0x00, 7, chS, cht, cha, cht, chu, chs, NULL};
const char MenuSet1_Message[] = {0x00, 0x01, 0x00, 8, chC, cho, chn, cht, chr, cho, chl, NULL};

const char ParamOIDS_Message[] = {0x00, 0x00, 0x00, 18, 4,0, 0x01, 0x05, 0x01, 0x02, 0x01, 0x0B, 
							0x01, 0x04, 0x02, 0x01, 0x02, 0x02, 0x03, 2, 0x03, 3, 0x02, 0x03, 
							3,1, 1,7,0x03, 10, 3,5, 3,6, 7,11,7,12,7,13,3,8, 0x03, 11, 3,4,}; 
					
const char ParamName_Message[] = {0x00, 0x01, 0x07, 49, 
	 					 chD, chu, cha, chl, SPACE,
						 chU, chn, chb, cha, chl, cha, chn, chc, che, chd, SPACE, 
						 chA, chE, chS, SPACE, chA, chu, chd, chi, cho, SPACE,
						 chD, chi, chs, cht, chr, chi, chb, chu, cht, chi, cho, chn, SPACE,
						 chA, chm, chp, chl, chi, chf, chi, che, chr, 
						 NULL};

void MESSAGE_CREATOR_PARAMETER_7B(void);
void MESSAGE_CREATOR_PARAMETER_7B_RESPONSE(void);
void MESSAGE_CREATOR_PARAMETER_7C(void);
void MESSAGE_CREATOR_PARAMETER_7C_RESPONSE(void);
void MESSAGE_CREATOR_PARAMETER_7D(void);
void MESSAGE_CREATOR_PARAMETER_7D_RESPONSE(void);
void MESSAGE_CREATOR_PARAMETER_22_RESPONSE(void);
void MESSAGE_CREATOR_PARAMETER_22(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_21(void);
void MESSAGE_CREATOR_PARAMETER_40(void);

char Current_Message[260];
						 
#ifdef WARD_BECK
const char ParamProductName_Message[] = {0x00, 0x01, 0x05, 7, chD, NO6, NO2, NO0, NO1, chB, NULL};
const char ParamManuName_Message[] = {0x00, 0x01, 0x02, 18, chW, cha, chr, chd, DASH, chB, che, chc, chk, 
	 						   SPACE, chS, chy, chs, cht, che, chm, chs, NULL};
const char Menu0OID_Message[] = {0x00, 0x00, 0x00, 5, 0x01, 0x05, 0x01, 0x07, 0x01, 0x02, 0x01, 0x0B, 0x01, 0x04}; 
#endif
#ifdef ROSS_VIDEO
const char ParamProductName_Message[] = {0x00, 0x01, 0x05, 9, chD, chD, chA, DASH, NO8, NO4, NO1, NO6, NULL};
const char ParamManuName_Message[] = {0x00, 0x01, 0x02, 15, chR, cho, chs, chs, SPACE, chV, chi, chd, che, cho, SPACE, chL, cht, chd, NULL};
const char Menu0OID_Message[] = {0x00, 0x00, 0x00, 4, 0x01, 0x05, 0x01, 0x07, 0x01, 0x02, 0x01, 0x0B}; 
#endif

char ParamSoftwareRev_Message[] = {0x00, 0x01, 0x0B, 6, NO1, DOT, NO0, 0x30+SOFTWARE_VERSION, chS, NULL};
const char ParamWebsite_Message[] = {0x00, 0x01, 0x04, 18, chw, chw, chw, DOT, chw, cha, chr, chd, DASH, chb, che, chc, chk, DOT,
	 					   chc, cho, chm, NULL};

// Website 
const char ParameterWebsite_Message[] = {0x00, 0x01, 0x04, 17, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_TEXT_DISPLAY, 8, chW, che, chb, chs, chi, cht, che, NULL, NULL_CONSTRAINT, 0};
							
// Product ID 
const char ParameterProduct_Message[] = {0x00, 0x01, 0x05, 17, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_TEXT_DISPLAY, 8, chP, chr, cho, chd, chu, chc, cht, NULL, NULL_CONSTRAINT, 0};

// Product Name 
const char ParameterName_Message[] = {0x00, 0x01, 0x07, 14, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_TEXT_DISPLAY, 5, chN, cha, chm, che, NULL, NULL_CONSTRAINT, 0};

// Manufacturer Name
const char ParameterManu_Message[] = {0x00, 0x01, 0x02, 21, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_TEXT_DISPLAY, 13, chM, cha, chn, chu, chf, cha, chc, cht, chu, chr, 
							che, chr, NULL, NULL_CONSTRAINT, 0};

// Software Revision
const char ParameterSoftware_Message[] = {0x00, 0x01, 0x0B, 22, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_TEXT_DISPLAY, 13, chS, cho, chf, cht, chw, cha, chr, che, SPACE, 
							chR, che, chv, NULL, NULL_CONSTRAINT, 0};


// AES1 
const char Parameter22_Message[] = {0x00, 0x02, 0x02, 44, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_TEXT_DISPLAY, 12, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO1, NULL, CHOICE_CONSTRAINT, 23,
							2, 0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 0x00, 0x01, 7, 
							chL, cho, chc, chk, che, chd, NULL};
// AES2
const char Parameter23_Message[] = {0x00, 0x02, 0x03, 44, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_TEXT_DISPLAY, 12, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO2, NULL, CHOICE_CONSTRAINT, 23,
							2, 0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 0x00, 0x01, 7, 
							chL, cho, chc, chk, che, chd, NULL};

// CARD STATUS
const char Parameter21_Message[] = {0x00, 0x02, 0x01, 116, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_TEXT_DISPLAY, 12, chC, cha, chr, chd, SPACE, chS, cht, cha, cht, chu, chs, NULL,
							ALARM_TABLE, 96, 5, 
							0x00, 0x00, 3, chO, chK, NULL, 
							0x01, 0x02, 18, chN, cho, SPACE, chA, chE, chS, SPACE, chA, chu, chd, chi, cho, SPACE, chL, cho, chc, chk, NULL,
							0x02, 0x01, 20, chA, chE, chS, NO1, SPACE, chI, chn, chp, chu, cht, SPACE, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
							0x03, 0x01, 20, chA, chE, chS, NO2, SPACE, chI, chn, chp, chu, cht, SPACE, chU, chn, chl, cho, chc, chk, che, chd, NULL,
							0x04, 0x01, 19, chV, cho, chi, chc, che, cho, chv, che, chr, SPACE, chU, chn, chl, cho, chc, chk, che, chd, NULL
							};
// READWRITE OIDS
// SET AND SAVE 
const char Parameter31_Message[] = {0x00, 3, 1, 23, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x00, WIDGET_BUTTON_PROMPT, 9, chS, che, cht, cht, chi, chn, chg, chs,
							NULL, CHOICE_CONSTRAINT, 9, 1, 
							0x00, 0x00, 5, chS, cha, chv, che, NULL};
							
unsigned char save_settings = NO;


// AES1 OUTPUT
const char Parameter310_Message[] = {0x00, 0x03, 10, 43, 2, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0, WIDGET_RADIO_HORIZONTAL, 5, chM, cho, chd, che, NULL,
							CHOICE_CONSTRAINT, 29, 3, 
							0x00, 0x00, 4, NO1, chx, NO8, NULL, 
							0x00, 0x01, 4, NO2, chx, NO4, NULL,
							0x00, 0x02, 11, NO1, chx, NO8, SPACE, chw, F_SLASH, SPACE, chS, chR, chC, NULL};

// AES2 OUTPUT
const char Parameter311_Message[] = {0x00, 0x03, 11, 43, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x00, WIDGET_COMBO_BOX, 5, chA, chE, chS, NO2, NULL,
							CHOICE_CONSTRAINT, 29, 2, 
							0x00, 0x00, 11, chA, chE, chS, NO1, SPACE, chI, chn, chp, chu, cht, NULL, 
							0x00, 0x01, 11, chA, chE, chS, NO2, SPACE, chI, chn, chp, chu, cht, NULL};

// EQUALIZER1 
const char Parameter32_Message[] = {0x00, 0x03, 2, 43, 2, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x00, WIDGET_RADIO_HORIZONTAL, 10, chE, chq, chu, cha, chl, chi, chz, che, chr, NULL, 
							CHOICE_CONSTRAINT, 24, 2, 
							0x00, 0x01, 8, chE, chn, cha, chb, chl, che, chd, NULL,
							0x00, 0x00, 9, chD, chi, chs, cha, chb, chl, che, chd, NULL, 
							};

// EQUALIZER2 
const char Parameter33_Message[] = {0x00, 0x03, 3, 43, 2, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x00, WIDGET_RADIO_HORIZONTAL, 10, chE, chq, chu, cha, chl, chi, chz, che, chr, NULL, 
							CHOICE_CONSTRAINT, 24, 2, 
							0x00, 0x01, 8, chE, chn, cha, chb, chl, che, chd, NULL,
							0x00, 0x00, 9, chD, chi, chs, cha, chb, chl, che, chd, NULL, 
							};

// EQUALIZER2 
const char Parameter34_Message[] = {0x00, 0x03, 4, 45, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x00, WIDGET_COMBO_BOX, 12, chS, chR, chC, SPACE, chE, chn, cha, chb, chl, che, chd, NULL, 
							CHOICE_CONSTRAINT, 24, 2, 
							0x00, 0x00, 9, chD, chi, chs, cha, chb, chl, che, chd, NULL, 
							0x00, 0x01, 8, chE, chn, cha, chb, chl, che, chd, NULL};

// TONE GENERATION1 
const char Parameter35_Message[] = {0x00, 3, 5, 48, 2, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x00, WIDGET_RADIO_HORIZONTAL, 15, chT, cho, chn, che, SPACE, chG, che, chn, che, chr, cha, cht, cho, chr, NULL, 
							CHOICE_CONSTRAINT, 24, 2, 
							0x00, 0x01, 8, chE, chn, cha, chb, chl, che, chd, NULL,
							0x00, 0x00, 9, chD, chi, chs, cha, chb, chl, che, chd, NULL, 
							};
unsigned char tone_generation1;
unsigned char ptone_generation1;


// TONE GENERATION2
const char Parameter36_Message[] = {0x00, 3, 6, 48, 2, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x00, WIDGET_RADIO_HORIZONTAL, 15, chT, cho, chn, che, SPACE, chG, che, chn, che, chr, cha, cht, cho, chr, NULL, 
							CHOICE_CONSTRAINT, 24, 2, 
							0x00, 0x01, 8, chE, chn, cha, chb, chl, che, chd, NULL,
							0x00, 0x00, 9, chD, chi, chs, cha, chb, chl, che, chd, NULL, 
							};


unsigned char tone_generation2;
unsigned char ptone_generation2;

// AD RESULT 
const char Parameter38_Message[] = {0x00, 3, 8, 25, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x00, WIDGET_COMBO_BOX, 10, chA, chD, SPACE, chR, che, chs, chu, chl, cht, NULL, 
							RANGE_CONSTRAINT, 6, 0,0, 0x03, 0xff, 0,1};
		
MultiFrameMessage Parameter21, Parameter22, Parameter23, Parameter35, Parameter31;
MultiFrameMessage Parameter310, Parameter311, Parameter32, Parameter33, Parameter34, Parameter36;
MultiFrameMessage ParamOIDS, Parameter38;
MultiFrameMessage Menu0OID, Menu1OID, Menu2OID, Menu3OID, MenuSet, MenuSet1;
MultiFrameMessage MenuName, MenuName0, MenuName1;
MultiFrameMessage ParameterProduct, ParameterBoard, ParameterSoftware, ParameterManu;
MultiFrameMessage ParamProductName, ParamBoardRev, ParamSoftwareRev, ParamManuName;
MultiFrameMessage ParamName, ParameterName;
MultiFrameMessage ParamWebsite, ParameterWebsite;
MultiFrameMessage Current_Message_Parameter;
unsigned char create_message = YES;

void MESSAGE_CREATOR_SNMP_BASE_RESPONSE(void);
void MESSAGE_CREATOR_SNMP_OID_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
void MESSAGE_CREATOR_PARAMETER_21_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
void MESSAGE_CREATOR_PARAMETER_22_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
void MESSAGE_CREATOR_PARAMETER_23_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
void MESSAGE_CREATOR_PARAMETER_310_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
void MESSAGE_CREATOR_PARAMETER_35_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
void MESSAGE_CREATOR_PARAMETER_36_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
void MESSAGE_CREATOR_PARAMETER_32_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
void MESSAGE_CREATOR_PARAMETER_33_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
void MESSAGE_CREATOR_PARAMETER_14_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);

void MESSAGE_CREATOR_PARAMETER_21_SNMP_TRAP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
void MESSAGE_CREATOR_PARAMETER_22_SNMP_TRAP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
void MESSAGE_CREATOR_PARAMETER_23_SNMP_TRAP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);

void DATA_SETUP(void);
void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index);
void CAN_TX_TIMER(void);

/***************************************************************************/
void PARAMETER_UPDATE(void)
{
 if (parameter_change == NO){
 	if (aes1_lock != paes1_lock){
 	   parameter_refresh = AES1_LOCK;
	   parameter_change = YES;
	   paes1_lock = aes1_lock;
	   signal_status_change = YES;
	   }
 	else if (aes2_lock != paes2_lock){
 	   parameter_refresh = AES2_LOCK;
	   parameter_change = YES;
	   paes2_lock = aes2_lock;
	   signal_status_change = YES;
	   if (aes2_lock == YES)
	   	  src_reset = YES;
	   }
 	else if (eq1_active != peq1_active){
 	   parameter_refresh = EQ1_ENABLE;
	   parameter_change = YES;
	   peq1_active = eq1_active;
	   }
 	else if (eq2_active != peq2_active){
 	   parameter_refresh = EQ2_ENABLE;
	   parameter_change = YES;
	   peq2_active = eq2_active;
	   }
	else if (mode != pmode){
 	   parameter_refresh = MODE;
	   parameter_change = YES;
	   pmode = mode;
	   if (aes2_lock == YES)
	   	  src_reset = YES;
	   }
/* 	else if (select2 != pselect2){
 	   parameter_refresh = AES2_OUTPUT;
	   parameter_change = YES;
	   pselect2 = select2;
	   }*/
	else if (tone_generation1 != ptone_generation1){
 	   parameter_refresh = TONE_GENERATION1;
	   parameter_change = YES;
	   ptone_generation1 = tone_generation1;
	   }
	else if (tone_generation2 != ptone_generation2){
 	   parameter_refresh = TONE_GENERATION2;
	   parameter_change = YES;
	   ptone_generation2 = tone_generation2;
	   }
	/*else if (src_select != psrc_select){
 	   parameter_refresh = SRC_SELECT;
	   parameter_change = YES;
	   psrc_select = src_select;
	   }*/
	else if (signal_status_change == YES){
	   parameter_refresh = SIGNAL_STATUS;
	   parameter_change = YES;
	   signal_status_change = NO;
	   }
	else if ((parameter_change == NO) && (parameter_tx_complete == YES)){
	   if (parameter_refresh == PARAMETER_MAX)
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
   
   temp = sizeof(Parameter23_Message);
   Parameter23.length = temp;
   Parameter23.CRC = getMessageCrc(Parameter23_Message, Parameter23.length, 0);

   temp = sizeof(Parameter310_Message);
   Parameter310.length = temp;
   Parameter310.CRC = getMessageCrc(Parameter310_Message, Parameter310.length, 0);
   
   temp = sizeof(Parameter311_Message);
   Parameter311.length = temp;
   Parameter311.CRC = getMessageCrc(Parameter311_Message, Parameter311.length, 0);
   
   temp = sizeof(Parameter33_Message);
   Parameter33.length = temp;
   Parameter33.CRC = getMessageCrc(Parameter33_Message, Parameter33.length, 0);
   
   temp = sizeof(Parameter32_Message);
   Parameter32.length = temp;
   Parameter32.CRC = getMessageCrc(Parameter32_Message, Parameter32.length, 0);
   
   temp = sizeof(Parameter34_Message);
   Parameter34.length = temp;
   Parameter34.CRC = getMessageCrc(Parameter34_Message, Parameter34.length, 0);
  
   temp = sizeof(Parameter35_Message);
   Parameter35.length = temp;
   Parameter35.CRC = getMessageCrc(Parameter35_Message, Parameter35.length, 0);
  
   temp = sizeof(Parameter36_Message);
   Parameter36.length = temp;
   Parameter36.CRC = getMessageCrc(Parameter36_Message, Parameter36.length, 0);
   
   temp = sizeof(Parameter38_Message);
   Parameter38.length = temp;
   Parameter38.CRC = getMessageCrc(Parameter38_Message, Parameter38.length, 0);

   temp = sizeof(Parameter31_Message);
   Parameter31.length = temp;
   Parameter31.CRC = getMessageCrc(Parameter31_Message, Parameter31.length, 0);
  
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
			//COM_ERROR_LED_OFF;
			destination_address = CANADDR_TRAP;
			flags = 3;
			
			if (parameter_refresh == AES1_LOCK){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x02;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x02;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   if ((aes1_lock == NO_LOCK) && (input1 == ACTIVE)){  // AES1
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // LOCKED
			   	  }
			   else if (input1 != ACTIVE){  // AES1
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // LOCKED
			   	  }
			   else{
			      MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // NO LOCK
			   	  }
			  }
			
			else if (parameter_refresh == AES2_LOCK){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x02;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x03;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   if ((aes2_lock == NO_LOCK) && (input2 == ACTIVE)){  // AES1
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // LOCKED
			   	  }
			   else if (input2 != ACTIVE){  // AES1
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // LOCKED
			   	  }
			   else{
			      MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // NO LOCK
			   	  }
			  }
			
			else if (parameter_refresh == EQ1_ENABLE){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x03;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x02;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   if (eq1_active == YES){  // EQ1
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // ENABLED
			   	  }
			   else{
			      MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // DISABLED
			   	  }
			   }
			
			else if (parameter_refresh == EQ2_ENABLE){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x03;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x03;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   if (eq2_active == YES){  // EQ2
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // ENABLED
			   	  }
			   else{
			      MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // DISABLED
			   	  }
			   }
			else if (parameter_refresh == TONE_GENERATION1){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   //message_type_response = CANMSG_TRAP;
			   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 3;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 5;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   if (tone_generation1 == YES){
		   	   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // ENABLED
			   	  }
			   else{
			      tone_generation1 = NO;
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // DISABLED
			   	  }
			   }
			else if (parameter_refresh == TONE_GENERATION2){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   //message_type_response = CANMSG_TRAP;
			   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 3;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 6;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   if (tone_generation2 == YES){
		   	   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // ENABLED
			   	  }
			   else{
			      tone_generation2 = NO;
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // DISABLED
			   	  }
			   }
			
			else if (parameter_refresh == MODE){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 3;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 10;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   if (mode == OUTPUT_2x4){
		   	   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // ENABLED
			   	  }
			   else if (mode == OUTPUT_1x8_SRC){
		   	   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // ENABLED
			   	  }
			   else{
			      mode = OUTPUT_1x8;
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // DISABLED
			   	  }
			   }
			
/*			else if (parameter_refresh == AES2_OUTPUT){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 3;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 11;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   if (select2 == AES2){
		   	   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // ENABLED
			   	  }
			   else{
			      select2 = AES1;
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // DISABLED
			   	  }
			   }*/
			
/*			else if (parameter_refresh == AES2_OUTPUT){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 3;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 4;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   if (src_select == ENABLED){
		   	   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // ENABLED
			   	  }
			   else{
			      src_select = DISABLED;
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // DISABLED
			   	  }
			   }*/
			
			
			else if (parameter_refresh == SIGNAL_STATUS){
		 		 message_type_response = CANMSG_REPORT_PARAM;
	   		   	 length = 6;
		 		 frame_count = 0;
		 		 MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 		 // OID for which the value will be provided
		 		 MOb_buffer[MOB_buffer_free].buffer[1] = 0x02; //0x02
				 MOb_buffer[MOB_buffer_free].buffer[2] = 0x01; //0x02
				 // data field length  = 2
		 		 MOb_buffer[MOB_buffer_free].buffer[3] = ALARM_PARAM_SIZE; 
		 		 // value
		 		 if ((aes1_lock == NO_LOCK) && (aes2_lock == NO_LOCK) && (smpte_alarm_enabled)){  
			   	 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // no aes lock
			   	 	}
				 else if ((aes1_lock == NO_LOCK) && (input1 == ACTIVE) && (smpte_alarm_enabled)){  
			   	 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // aes1 no lock
			   	 	}
				 else if ((aes2_lock == NO_LOCK) && (input2 == ACTIVE) && (smpte_alarm_enabled)){  
			   	 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT3;  // aes2 no lock
			   	 	}
				 else{
			   	    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // LOCKED
			   	 	}
			     }
			parameter_tx_complete = YES;
			parameter_change = NO;
			
			timer_constant = TIMER_CONSTANT;
			//start_parameter_dump = YES;
			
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
		 //initial_start = YES; 		   // TRAP RESTART has been acknowledged
		 frame_count = 0;  // reset count
		 message_type_response = (CANMSG_RESPONSE | message_type);
		 start_parameter_dump = YES;
			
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
  		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_22(2,3);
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
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter34, Parameter34_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter35, Parameter35_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter36, Parameter36_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x08)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter38, Parameter38_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 10)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter310, Parameter310_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 11)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter311, Parameter311_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter33, Parameter33_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter32, Parameter32_Message, frame_count);
		 	mob_temp = MOB_index;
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
 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){ 
		 	frame_count = MultiFrameMessageTransmission(ParameterProduct, ParameterProduct_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){ 
		 	frame_count = MultiFrameMessageTransmission(ParameterName, ParameterName_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ 
		 	frame_count = MultiFrameMessageTransmission(ParameterManu, ParameterManu_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){ 
		 	frame_count = MultiFrameMessageTransmission(ParameterWebsite, ParameterWebsite_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x0B)){ 
		 	frame_count = MultiFrameMessageTransmission(ParameterSoftware, ParameterSoftware_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 11)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_7B();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 12)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_7C();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 13)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_7D();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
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
		 if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ 
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x01
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		 	if ((aes1_lock != NO_LOCK) && (input1 == ACTIVE)){  // AES1
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // LOCKED
			   }
			else if (input1 != ACTIVE){
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // NO LOCK
			   }
			else{
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // NO LOCK
			   }
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		 	if ((aes2_lock != NO_LOCK) && (input2 == ACTIVE)){  // AES2
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // LOCKED
			   }
			else if (input2 != ACTIVE){
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // NO LOCK
			   }
			else{
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
			   }
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = ALARM_PARAM_SIZE; 
		 	// value
		 	if ((aes1_lock == NO_LOCK) && (aes2_lock == NO_LOCK) && (smpte_alarm_enabled)){ 
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // no aes lock
			   }
			else if ((aes1_lock == NO_LOCK) && (input1 == ACTIVE) && (smpte_alarm_enabled)){  
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // aes1 no lock
			   }
			else if ((aes2_lock == NO_LOCK) && (input2 == ACTIVE) && (smpte_alarm_enabled)){  
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT3;  // aes2 no lock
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
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		 	if (src_select == YES){
		   	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // ENABLED
			   }
			else{
			   src_select = NO;
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // DISABLED
			   }
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		 	if (tone_generation1 == YES){
		   	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // ENABLED
			   }
			else{
			   tone_generation1 = NO;
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // DISABLED
			   }
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x08)){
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
		 	if (tone_generation2 == YES){
		   	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // ENABLED
			   }
			else{
			   tone_generation2 = NO;
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // DISABLED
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
		 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // DISABLED
			}
		  else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 10)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		 	if (mode == OUTPUT_1x8_SRC){  // AES1 SELECTOR
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // OUTPUT1
			   }
			else if (mode == OUTPUT_2x4){
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // OUTPUT2
			   }
			else{  
			   mode = OUTPUT_1x8;
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // OUTPUT1
			   }
			
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 11)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		 	if (select2 == AES1){  // AES1 SELECTOR
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // OUTPUT1
			   }
			else if (select2 == AES2){
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // OUTPUT2
			   }
			else{  
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // OUTPUT1
			   }
			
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
		 	if (eq1_active == YES){
		   	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // ENABLED
			   }
			else{
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // DISABLED
			   }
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
		 	if (eq2_active == YES){
		   	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // ENABLED
			   }
			else{
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // DISABLED
			   }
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
		 
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){ 
		 	  frame_count = MultiFrameMessageTransmission(ParamWebsite, ParamWebsite_Message, frame_count);
		 	  mob_temp = MOB_index;
		 	  }
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x0B)){ 
		      frame_count = MultiFrameMessageTransmission1(ParamSoftwareRev, ParamSoftwareRev_Message, frame_count);
		 	  mob_temp = MOB_index;
		 	  }
		 else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 11)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_7B_RESPONSE();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
  
  		else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 12)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_7C_RESPONSE();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
  
  		else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 13)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_7D_RESPONSE();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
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
		 if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 1)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x04
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = ALARM_PARAM_SIZE; 
		 	// value
		 	MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];  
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
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x08)){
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
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		 	if (dashboard_enabled == YES){
			 if ((MOb_buffer[MOB_index].buffer[4] == 0x00) && (MOb_buffer[MOB_index].buffer[5] == 0x0)){
		 	   src_select = NO;
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // DISABLED
			   }
			 else{
			   src_select = YES;
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // ENABLED
			   }
			 }
			else{
			  if (src_select == YES){
		   	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // ENABLED
			   }
			  else{
			   src_select = NO;
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // DISABLED
			   }
			  }
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		 	if (dashboard_enabled == YES){
			 if (mode != OUTPUT_1x8_SRC){
			   if ((MOb_buffer[MOB_index].buffer[4] == 0x00) && (MOb_buffer[MOB_index].buffer[5] == 0x0)){
		 	   	  tone_generation1 = NO;
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // DISABLED
			   	  }
			   else{
			   	  tone_generation1 = YES;
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // ENABLED
			   	  }
			   }
			 else{
			   tone_generation1 = NO;
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // DISABLED
			   }	  
			 }
			else{
			  if (tone_generation1 == YES){
		   	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // ENABLED
			   }
			  else{
			   tone_generation1 = NO;
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // DISABLED
			   }
			  }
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
		 	if (dashboard_enabled == YES){
			 if (mode == OUTPUT_2x4){
			 	if ((MOb_buffer[MOB_index].buffer[4] == 0x00) && (MOb_buffer[MOB_index].buffer[5] == 0x0)){
		 	   	   tone_generation2 = NO;
			   	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // DISABLED
			   	   }
			    else{
			   	   tone_generation2 = YES;
			   	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // ENABLED
			   	   }
				}
			 else{
			   tone_generation2 = NO;
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // DISABLED
			   }	  
			 }
			else{
			  if (tone_generation2 == YES){
		   	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // ENABLED
			   }
			  else{
			   tone_generation2 = NO;
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // DISABLED
			   }
			  }
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 10)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		 	if (dashboard_enabled == YES){
			 if ((MOb_buffer[MOB_index].buffer[4] == 0x00) && (MOb_buffer[MOB_index].buffer[5] == 0x00)){
		 	   mode = OUTPUT_1x8;
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // OUTPUT 1x8
			   }
			 else if((MOb_buffer[MOB_index].buffer[4] == 0x00) && (MOb_buffer[MOB_index].buffer[5] == 0x01)){
			   mode = OUTPUT_2x4;
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // OUTPUT 2x4
			   }
			 else{
		 	   mode = OUTPUT_1x8_SRC;
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // OUTPUT 2x4
			   }
			 }
			else{
			 if (mode == OUTPUT_1x8){
		 	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // OUTPUT1
			   }
			 else if (mode == OUTPUT_2x4){
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // OUTPUT2
			   }
			 else{
		 	   mode = OUTPUT_1x8_SRC;
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // OUTPUT1
			   }
			 }
		   }
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 11)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		 	if (dashboard_enabled == YES){
			 if ((MOb_buffer[MOB_index].buffer[4] == 0x00) && (MOb_buffer[MOB_index].buffer[5] == 0x00)){
		 	   select2 = AES1;
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // OUTPUT1
			   }
			 else if((MOb_buffer[MOB_index].buffer[4] == 0x00) && (MOb_buffer[MOB_index].buffer[5] == 0x01)){
			   select2 = AES2;
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // OUTPUT2
			   }
			 else{
		 	   select2 = AES1;
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // OUTPUT1
			   }
			 }
		    else{
			 if (select2 == AES1){
		 	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // OUTPUT1
			   }
			 else if (select2 == AES2){
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // OUTPUT2
			   }
			 else{
		 	   select2 = AES1;
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // OUTPUT1
			   }
			 }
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
		 	if (dashboard_enabled == YES){
			 if ((MOb_buffer[MOB_index].buffer[4] == 0x00) && (MOb_buffer[MOB_index].buffer[5] == 0x0)){
		 	   eq1_active = NO;
			   peq1_active = NO;
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // DISABLED
			   }
			 else{
			   eq1_active = YES;
			   peq1_active = YES;
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // ENABLED
			   }
			  }
			else{
			 if (eq1_active == YES){
		   	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // ENABLED
			   }
			 else{
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // DISABLED
			   }
			 }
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
		 	if (dashboard_enabled == YES){
			 if (mode != OUTPUT_1x8){
			 	if ((MOb_buffer[MOB_index].buffer[4] == 0x00) && (MOb_buffer[MOB_index].buffer[5] == 0x0)){
		 	   	   eq2_active = NO;
			   	   peq2_active = NO;
			   	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // DISABLED
			   	   }
			 	else{
			   	   eq2_active = YES;
			   	   peq2_active = YES;
			   	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // ENABLED
			   	   }
			  	}
			  else{
			  	 eq2_active = NO;
			   	 peq2_active = NO;
			   	 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	 MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // DISABLED
			   	 }  
			   }
			else{
			 if (eq2_active == YES){
		   	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // ENABLED
			   }
			 else{
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // DISABLED
			   }
			 }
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
		 if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){ //checking which menu
		 	frame_count = MultiFrameMessageTransmission(Menu0OID, Menu0OID_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ //checking which menu
		 	frame_count = MultiFrameMessageTransmission(Menu2OID, Menu2OID_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){ //checking which menu
		 	if (dashboard_enabled == YES)
			   frame_count = MultiFrameMessageTransmission(Menu1OID, Menu1OID_Message, frame_count);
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
		
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_23_SNMP_RESPONSE(MOb_buffer[MOB_index].buffer[1], MOb_buffer[MOB_index].buffer[2]);
			   create_message = NO;
			   }
				 
		 	frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			  
		 	if (flags == 1)
			   create_message = YES;
		    }
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_21_SNMP_RESPONSE(MOb_buffer[MOB_index].buffer[1], MOb_buffer[MOB_index].buffer[2]);
			   create_message = NO;
			   }
				 
		 	frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			  
		 	if (flags == 1)
			   create_message = YES;
		    }
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x10)){
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_310_SNMP_RESPONSE(MOb_buffer[MOB_index].buffer[1], MOb_buffer[MOB_index].buffer[2]);
			   create_message = NO;
			   }
				 
		 	frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			  
		 	if (flags == 1)
			   create_message = YES;
		    }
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
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_35_SNMP_RESPONSE(MOb_buffer[MOB_index].buffer[1], MOb_buffer[MOB_index].buffer[2]);
			   create_message = NO;
			   }
				 
		 	frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			  
		 	if (flags == 1)
			   create_message = YES;
		    }
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_36_SNMP_RESPONSE(MOb_buffer[MOB_index].buffer[1], MOb_buffer[MOB_index].buffer[2]);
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
		 if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_21_SNMP_TRAP_RESPONSE(MOb_buffer[MOB_index].buffer[1], MOb_buffer[MOB_index].buffer[2]);
			   create_message = NO;
			   }
				 
		 	frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			  
		 	if (flags == 1)
			   create_message = YES;
		    }
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){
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
	 	//COM_ERROR_LED_ON;
		message_type_response = (CANMSG_RESPONSE | message_type);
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
 
 SAVE_DATA(11, mode); 
 
 WDR();
 
 //SAVE_DATA(12, select2); 
 
 //WDR();
 
 SAVE_DATA(13, tone_generation1); 
 
 WDR();
 
 SAVE_DATA(14, tone_generation2); 
 
 WDR();
}
/*************************************************************************/
void RESTORE_INFORMATION_EEPROM(void)
{
 if (EEPROMread(10) == 0xAA){
 	
	WDR();
	mode = EEPROMread(11);
    //select2 = EEPROMread(12);
    tone_generation1 = EEPROMread(13);
    tone_generation2 = EEPROMread(14);
    WDR();
	}

}
/***************************************************************************************/
#define P52_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_7B(void)
{
 int string_length, i = 0;
 char version_number = 2;
 char *p = "Metadata";
 
 string_length = strlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x07;
 *(Current_Message + 2) = 0x0B;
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

/******************************************************************************/
void MESSAGE_CREATOR_PARAMETER_7B_RESPONSE(void)
{
 int string_length, i = 0;
 char version_number = 2;
 char *p = "AES Input 1";
 
 string_length = strlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x07;
 *(Current_Message + 2) = 0x0B;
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
/***************************************************************************************/
#define P52_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_7C(void)
{
 int string_length, i = 0;
 char version_number = 2;
 char *p = "Metadata";
 
 string_length = strlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x07;
 *(Current_Message + 2) = 0x0C;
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

/******************************************************************************/
void MESSAGE_CREATOR_PARAMETER_7C_RESPONSE(void)
{
 int string_length, i = 0;
 char version_number = 2;
 char *p = "AES Input 2";
 
 string_length = strlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x07;
 *(Current_Message + 2) = 0x0C;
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
/***************************************************************************************/
#define P52_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_7D(void)
{
 int string_length, i = 0;
 char version_number = 2;
 char *p = "Metadata";
 
 string_length = strlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x07;
 *(Current_Message + 2) = 0x0D;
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

/******************************************************************************/
void MESSAGE_CREATOR_PARAMETER_7D_RESPONSE(void)
{
 int string_length, i = 0;
 char version_number = 2;
 char *p = "Outputs";
 
 string_length = strlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x07;
 *(Current_Message + 2) = 0x0D;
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
#define P22_ENTRIES 3
void MESSAGE_CREATOR_PARAMETER_22(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 0;
 char *p1 = "AES Input #1";
 char *p2 = "AES Input #2";
 char *p;
 
 int string_length_entries[P22_ENTRIES];
 int value[P22_ENTRIES];
 char *p_entries[P22_ENTRIES];
 
 if (OID2 == 2)
 	p = p1;
 else
    p = p2;
	
 string_length_parameter = strlen(p);
 
 p_entries[0] = "Locked";
 value[0] = 0x0000;
 string_length_entries[0] = strlen(p_entries[0]);
 
 p_entries[1] = "Not Used";
 value[1] = 0x0100;
 string_length_entries[1] = strlen(p_entries[1]);
 
 p_entries[2] = "Unlocked";
 value[2] = 0x0202;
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
/******************************************************************************
#define P22_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_22(unsigned char OID1, unsigned char OID2)
{
 int string_length, i = 0;
 char version_number = 2;
 char *p = "AES Input";
 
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
/*****************************************************************************/
void MESSAGE_CREATOR_PARAMETER_22_RESPONSE(void)
{
 int string_length, i = 0;
 char *p1 = "Unlocked <#FF0000>";
 char *p2 = "Locked <#00FF00>";
 char *p3 = "L/R <#00FF00>";
 char *p;
 
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 2;
 *(Current_Message + 2) = 2;
 
 if (aes1_lock == YES){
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
#define P21_ENTRIES 4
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
 
 p_entries[1] = "AES Input #1 Unlocked";
 value[1] = 0x0202;
 string_length_entries[1] = strlen(p_entries[1]);
 
 p_entries[2] = "AES Input #2 Unlocked";
 value[2] = 0x0302;
 string_length_entries[2] = strlen(p_entries[2]);
 
 p_entries[3] = "No AES Audio Lock";
 value[3] = 0x0102;
 string_length_entries[3] = strlen(p_entries[3]);
 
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
 
 p_entries[1] = "Disabled";
 value[1] = 0x0000;
 string_length_entries[1] = strlen(p_entries[1]);
 
 p_entries[0] = "Enabled";
 value[0] = 0x0001;
 string_length_entries[0] = strlen(p_entries[0]);
 
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x04;
 *(Current_Message + 2) = 0x00;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_PARAM_TYPE;
 *(Current_Message + 6) = INT16_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READWRITE;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_RADIO_HORIZONTAL;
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
 char *p = "27399.1.1.1";
#endif

#ifdef WARD_BECK
 char *p = "25030.1.1.1";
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
 char *p = "1.4.1.2";
 
 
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
void MESSAGE_CREATOR_PARAMETER_21_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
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
void MESSAGE_CREATOR_PARAMETER_23_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
{
 int string_length, i = 0;
// char *p = "0.1";
 char *p = "1.4.1.3";
 
 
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
void MESSAGE_CREATOR_PARAMETER_2B_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
{
 int string_length, i = 0;
// char *p = "0.1";
 char *p = "1.4.1.4";
 
 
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
void MESSAGE_CREATOR_PARAMETER_21_SNMP_TRAP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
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
void MESSAGE_CREATOR_PARAMETER_22_SNMP_TRAP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
{
 int string_length, i = 0;
 char *p = "0.2";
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
void MESSAGE_CREATOR_PARAMETER_23_SNMP_TRAP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
{
 int string_length, i = 0;
 char *p = "0.3";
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
void MESSAGE_CREATOR_PARAMETER_36_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
{
 int string_length, i = 0;
 char *p = "1.3.1.5";
 
 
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
void MESSAGE_CREATOR_PARAMETER_35_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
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
/*****************************************************************************
void MESSAGE_CREATOR_PARAMETER_23_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
{
 int string_length, i = 0;
 char *p = "1.4.1.3";
 
 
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
/*****************************************************************************
void MESSAGE_CREATOR_PARAMETER_2B_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
{
 int string_length, i = 0;
 char *p = "1.4.1.4";
 
 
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
void MESSAGE_CREATOR_PARAMETER_310_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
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
void MESSAGE_CREATOR_PARAMETER_32_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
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
void MESSAGE_CREATOR_PARAMETER_33_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
{
 int string_length, i = 0;
 char *p = "1.3.1.4";
 
 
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
	  