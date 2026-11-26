// Dashboard.c

#include "common.h"
#include "paramdef.h"
#include "OpenGear.h"
#include "CANmsg.h"
#include "CAN.h"
#include "Dashboard.h"
#include "Ross Video/eeprom.h"

unsigned char dashboard_enabled = YES;
unsigned char create_message = YES;
unsigned char smpte_alarm_enabled = NO, psmpte_alarm_enabled = 0xFF;
unsigned char restore_start = NO, restart_sent = NO;

char Current_Message[260];
void MESSAGE_CREATOR_PARAMETER_40(void);
MultiFrameMessage Current_Message_Parameter;
void MESSAGE_CREATOR_PARAMETER_23(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_23_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char data);


const char MenuName_Message[] = {0x00, 0x00, 0x00, 10, chC, cha, chr, chd, SPACE, chI, chn, chf, cho, NULL}; 
const char MenuName1_Message[] = {0x00, 0x01, 0x00, 14, chC, cha, chr, chd, SPACE, chS, che, cht, cht, chi, chn, chg, chs, NULL}; 
const char MenuName0_Message[] = {0x00, 0x0, 0x01, 12, chC, cha, chr, chd, SPACE, chS, cht, cha, cht, chu, chs, NULL}; 
const char Menu2OID_Message[] = {0x00, 0x01, 0x00, 5, 4,0, 0x03, 0x02, 0x03, 0x03, 0x03, 0x04, 3,5}; 
const char Menu1OID_Message[] = {0x00, 0x00, 0x01, 7, 0x02, 0x01, 0x02, 0x02, 0x02, 0x03, 0x02, 0x04, 0x02, 0x05, 0x02, 0x06, 2,7}; 
const char Menu3OID_Message[] = {0x00, 0x01, 0x00, 6, 4,0, 0x03, 0x02, 0x03, 0x03, 0x03, 0x04, 3,5,0x03, 0x01}; 

const char MenuSet_Message[] = {0x00, 0x00, 0x00, 7, chS, cht, cha, cht, chu, chs, NULL};
const char MenuSet1_Message[] = {0x00, 0x01, 0x00, 8, chC, cho, chn, cht, chr, cho, chl, NULL};

const char ParamOIDS_Message[] = {0x00, 0x00, 0x00, 17, 4,0, 0x02, 0x01, 0x02, 0x02, 0x02, 0x03, 0x02, 0x04,
	 					    0x02, 0x05, 0x02, 0x06, 0x01, 0x05, 0x01, 0x04, 0x01, 0x07, 0x01, 0x02, 0x03, 0x01,
							0x03, 0x02, 0x03, 0x03, 0x03, 0x04, 0x01, 0x0B, 0x02, 0x07, 3,5, }; 

#ifdef WARD_BECK
const char ParamManuName_Message[] = {0x00, 0x01, 0x02, 18, chW, cha, chr, chd, DASH, chB, che, chc, chk, 
	 						   SPACE, chS, chy, chs, cht, che, chm, chs, NULL};
const char Menu0OID_Message[] = {0x00, 0x00, 0x00, 5, 0x01, 0x05, 0x01, 0x07, 0x01, 0x02, 0x01, 0x0B, 0x01, 0x04};
const char ParamProductName_Message[] = {0x00, 0x01, 0x05, 7, chM, NO6, NO2, NO0, NO2, chA, NULL};
#endif

#ifdef ROSS_VIDEO
const char ParamManuName_Message[] = {0x00, 0x01, 0x02, 15, chR, cho, chs, chs, SPACE, chV, chi, chd, che, cho, SPACE, chL, cht, chd, NULL};
const char Menu0OID_Message[] = {0x00, 0x00, 0x00, 4, 0x01, 0x05, 0x01, 0x07, 0x01, 0x02, 0x01, 0x0B}; 
const char ParamProductName_Message[] = {0x00, 0x01, 0x05, 7, chM, NO6, NO2, NO0, NO2, chA, NULL};
#endif
							
const char ParamName_Message[] = {0x00, 0x01, 0x07, 36, 
	 					 chM, chD, DASH, chS, chD, chI, SPACE, 
						 chE, chm, chb, che, chd, chd, che, chd, SPACE,
						 chA, chu, chd, chi, cho, SPACE,
						 chD, che, chm, chu, chl, cht, chi, chp, chl, che, chx, che, chr, NULL};
char ParamSoftwareRev_Message[] = {0x00, 0x01, 0x0B, 5, NO1, DOT, NO0, 0x30+SOFTWARE_VERSION, NULL};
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

// CARD STATUS
const char Parameter21_Message[] = {0x00, 2, 1, 113, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_TEXT_DISPLAY, 12, chC, cha, chr, chd, SPACE, chS, cht, cha, cht, chu, chs, NULL,
							ALARM_TABLE, 93, 5, 
							0x00, 0x00, 3, chO, chK, NULL, 
							0x01, 0x02, 13, chN, cho, SPACE, chS, chD, chI, SPACE, chI, chn, chp, chu, cht, NULL,
							0x02, 0x02, 22, chN, cho, SPACE, chA, chE, chS, SPACE, chA, chu, chd, chi, cho, SPACE, chD, che, cht, che, chc, cht, che, chd, NULL,
							0x03, 0x02, 20, chD, cho, chl, chb, chy, SPACE, chD, che, chc, cho, chd, che, chr, SPACE, chE, chr, chr, cho, chr, NULL,
							0x04, 0x01, 19, chV, cho, chi, chc, che, cho, chv, che, chr, SPACE, chU, chn, chl, cho, chc, chk, che, chd, NULL
							};

unsigned char signal_status_change = YES;
							

// SDI FORMAT
const char Parameter22_Message[] = {0x00, 0x02, 0x02, 44, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_TEXT_DISPLAY, 10, chS, chD, chI, SPACE, chI, chn, chp, chu, cht, NULL,
							ALARM_TABLE, 25, 3, 
							0x00, 0x02, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
							0x01, 0x00, 3, chS, chD, NULL, 
							0x02, 0x00, 3, chH, chD, NULL,
							};
// AES1
const char Parameter23_Message[] = {0x00, 2, 3, 88, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_COMBO_BOX, 16, chG, chr, SPACE, NO1, SPACE, chE, chm, chb, chd, SPACE, chA, chE, chS, SPACE, NO1, NULL, 
							CHOICE_CONSTRAINT, 65, 4, 
							0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
							0x00, 0x01, 11, chL, cho, chc, chk, che, chd, DASH, chP, chC, chM, NULL, 
							0x00, 0x03, 15, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chE, NULL,
							0x00, 0x02, 17, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chA, chC, NO3, NULL,
							};

// AES2 
const char Parameter24_Message[] = {0x00, 2, 4, 88, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_COMBO_BOX, 16, chG, chr, SPACE, NO1, SPACE, chE, chm, chb, chd, SPACE, chA, chE, chS, SPACE, NO2, NULL, 
							CHOICE_CONSTRAINT, 65, 4, 
							0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
							0x00, 0x01, 11, chL, cho, chc, chk, che, chd, DASH, chP, chC, chM, NULL, 
							0x00, 0x03, 15, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chE, NULL,
							0x00, 0x02, 17, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chA, chC, NO3, NULL,
							};
// AES3
const char Parameter25_Message[] = {0x00, 2, 5, 88, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_COMBO_BOX, 16, chG, chr, SPACE, NO2, SPACE, chE, chm, chb, chd, SPACE, chA, chE, chS, SPACE, NO1, NULL, 
							CHOICE_CONSTRAINT, 65, 4, 
							0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
							0x00, 0x01, 11, chL, cho, chc, chk, che, chd, DASH, chP, chC, chM, NULL, 
							0x00, 0x03, 15, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chE, NULL,
							0x00, 0x02, 17, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chA, chC, NO3, NULL,
							};
// AES4 
const char Parameter26_Message[] = {0x00, 2, 6, 88, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_COMBO_BOX, 16, chG, chr, SPACE, NO2, SPACE, chE, chm, chb, chd, SPACE, chA, chE, chS, SPACE, NO2, NULL, 
							CHOICE_CONSTRAINT, 65, 4, 
							0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
							0x00, 0x01, 11, chL, cho, chc, chk, che, chd, DASH, chP, chC, chM, NULL, 
							0x00, 0x03, 15, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chE, NULL,
							0x00, 0x02, 17, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chA, chC, NO3, NULL,
							};
// DOLBY DECODER INSTALLED
const char Parameter27_Message[] = {0x00, 0x02, 0x07, 48, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_TEXT_DISPLAY, 14, chD, cho, chl, chb, chy, SPACE, chD, che, chc, cho, chd, che, chr, NULL, 
							ALARM_TABLE, 23, 3, 
							0x00, 0x00, 3, chO, chK, NULL,
							0x01, 0x02, 6, chE, chr, chr, cho, chr, NULL, 
							0x02, 0x00, 4, chN, F_SLASH, chA, NULL,
							};
							
							
// SET AND SAVE 
const char Parameter31_Message[] = {0x00, 3, 1, 23, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x00, WIDGET_BUTTON_PROMPT, 9, chS, che, cht, cht, chi, chn, chg, chs,
							NULL, CHOICE_CONSTRAINT, 9, 1, 
							0x00, 0x00, 5, chS, cha, chv, che, NULL};
							
unsigned char save_settings = NO;

/*// MODE 
const char Parameter32_Message[] = {0x00, 0x03, 0x02, 35, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x00, WIDGET_COMBO_BOX, 5, chM, cho, chd, che, NULL,
							CHOICE_CONSTRAINT, 21, 4, 
							0x00, 0x00, 2, NO1, NULL, 
							0x00, 0x01, 2, NO2, NULL,
							0x00, 0x02, 2, NO3, NULL,
							0x00, 0x03, 2, NO4, NULL};*/
// MODE 
const char Parameter32_Message[] = {0x00, 0x03, 0x02, 215, 0, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x00, WIDGET_TEXT_DISPLAY, 5, chM, cho, chd, che, NULL,
							CHOICE_CONSTRAINT, 201, 4, 
							0x00, 0x00, 34, NO2, SPACE, chG, chr, cho, chu, chp, SPACE, chD, che, chm, chu, chx, SPACE, OPEN_BRACKET,
							chN, cho, SPACE, chD, cho, chl, chb, chy, SPACE, 
							chD, che, chc, cho, chd, chi, chn, chg, CLOSED_BRACKET, NULL, 
							
							0x00, 0x01, 51, NO1, SPACE, chG, chr, cho, chu, chp, SPACE, chD, che, chm, chu, chx, SPACE, OPEN_BRACKET,
							NO6, SPACE, chC, chh, cha, chn, chn, che, chl, SPACE, chD, cho, chl, chb, chy, SPACE, 
							chD, che, chc, cho, chd, chi, chn, chg, SPACE, cha, chn, chd, SPACE, NO1, SPACE, chP, chC, chM, CLOSED_BRACKET, NULL, 
							
							0x00, 0x02, 41, NO1, SPACE, chG, chr, cho, chu, chp, SPACE, chD, che, chm, chu, chx, SPACE, OPEN_BRACKET,
							NO8, SPACE, chC, chh, cha, chn, chn, che, chl, SPACE, chD, cho, chl, chb, chy, SPACE, 
							chD, che, chc, cho, chd, chi, chn, chg, CLOSED_BRACKET, NULL, 
							
							0x00, 0x03, 62, NO1, SPACE, chG, chr, cho, chu, chp, SPACE, chD, che, chm, chu, chx, SPACE, OPEN_BRACKET,
							NO6, SPACE, chC, chh, cha, chn, chn, che, chl, SPACE, chD, cho, chl, chb, chy, SPACE, 
							chD, che, chc, cho, chd, chi, chn, chg, SPACE, cha, chn, chd, SPACE, NO1, SPACE, chD, cho, chw, chn, chm, chi, chx,
							SPACE, OPEN_BRACKET, chL, cht, chR, cht, CLOSED_BRACKET, CLOSED_BRACKET, NULL, 
							};


// FIRST GROUP SELECTOR
const char Parameter33_Message[] = {0x00, 0x03, 0x03, 47, 0x02, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x00, WIDGET_RADIO_HORIZONTAL, 17, chG, chr, cho, chu, chp, SPACE, NO1, SPACE, chS, che, chl, che, 
							chc, cht, cho, chr, NULL, CHOICE_CONSTRAINT, 21, 4, 0x00, 0x00, 2, NO1, NULL, 0x00, 0x01, 
							2, NO2, NULL, 0x00, 0x02, 2, NO3, NULL, 0x00, 0x03, 2, NO4, NULL};

/// SECOND GROUP SELECTOR
const char Parameter34_Message[] = {0x00, 0x03, 0x04, 47, 0x02, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x00, WIDGET_RADIO_HORIZONTAL, 17, chG, chr, cho, chu, chp, SPACE, NO2, SPACE, chS, che, chl, che, 
							chc, cht, cho, chr, NULL, CHOICE_CONSTRAINT, 21, 4, 0x00, 0x00, 2, NO1, NULL, 0x00, 0x01, 
							2, NO2, NULL, 0x00, 0x02, 2, NO3, NULL, 0x00, 0x03, 2, NO4, NULL};

// AUTO SWAP 
const char Parameter35_Message[] = {0x00, 0x03, 0x05, 49, 0x02, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x00, WIDGET_BUTTON_TOGGLE, 
							16, chD, cho, chl, chb, chy, SPACE, chA, chu, cht, cho, SPACE, chS, chw, cha, chp, NULL, 
							CHOICE_CONSTRAINT, 24, 2, 
							0x00, 0x00, 9, chD, chi, chs, cha, chb, chl, che, chd, NULL, 
							0x00, 0x01, 8, chE, chn, cha, chb, chl, che, chd, NULL};

		
MultiFrameMessage Parameter21, Parameter22, Parameter23;
MultiFrameMessage Parameter24, Parameter25, Parameter26, Parameter27;
MultiFrameMessage Parameter31, Parameter32, Parameter33, Parameter34, Parameter35;
MultiFrameMessage ParamOIDS;
MultiFrameMessage Menu0OID, Menu1OID, Menu2OID, Menu3OID, MenuSet, MenuSet1;
MultiFrameMessage MenuName, MenuName0, MenuName1;
MultiFrameMessage ParameterProduct, ParameterBoard, ParameterSoftware, ParameterManu;
MultiFrameMessage ParamProductName, ParamBoardRev, ParamSoftwareRev, ParamManuName;
MultiFrameMessage ParameterName, ParameterWebsite, ParamName, ParamWebsite;

unsigned char sdi_format, aes1_lock, aes2_lock, aes3_lock, aes4_lock;
unsigned char psdi_format = 0, paes1_lock = 0, paes2_lock = 0, paes3_lock = 0, paes4_lock = 0;
unsigned char pod31_mode = 0;
unsigned char auto_swap = YES;
unsigned char pgroup_sel1, pgroup_sel2;
unsigned char ppod31_mode, pauto_swap;
							
void DATA_SETUP(void);
void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index);
void CAN_TX_TIMER(void);
extern void CANTX(unsigned char MOB_identifier);

/*****************************************************/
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
	   }
 	else if (aes3_lock != paes3_lock){
 	   parameter_refresh = AES3_LOCK;
	   parameter_change = YES;
	   paes3_lock = aes3_lock;
	   signal_status_change = YES;
	   }
 	else if (aes4_lock != paes4_lock){
 	   parameter_refresh = AES4_LOCK;
	   parameter_change = YES;
	   paes4_lock = aes4_lock;
	   signal_status_change = YES;
	   }
	else if (sdi_format != psdi_format){
 	   parameter_refresh = SDI_FORMAT;
	   parameter_change = YES;
	   psdi_format = sdi_format;
	   signal_status_change = YES;
	   }
/* 	else if (auto_swap != pauto_swap){
 	   parameter_refresh = AUTO_SWAP;
	   parameter_change = YES;
	   pauto_swap = auto_swap;
	   }*/
 	else if (pod31_mode != ppod31_mode){
 	   parameter_refresh = POD31_MODE;
	   parameter_change = YES;
	   ppod31_mode = pod31_mode;
	   //mode_changed = YES;
	   }
 	else if (group_sel1 != pgroup_sel1){
 	   parameter_refresh = GROUP_SEL1;
	   parameter_change = YES;
	   pgroup_sel1 = group_sel1;
	   }
 	else if (group_sel2 != pgroup_sel2){
 	   parameter_refresh = GROUP_SEL2;
	   parameter_change = YES;
	   pgroup_sel2 = group_sel2;
	   }
	else if (Dolby_card_installed != pDolby_card_installed){// || (mode_changed == YES)){
 	   parameter_refresh = DOLBY_DECODER;
	   parameter_change = YES;
	   pDolby_card_installed = Dolby_card_installed;
	   //mode_changed = NO;
	   }
	else if (signal_status_change == YES){
	   parameter_refresh = SIGNAL_STATUS;
	   parameter_change = YES;
	   signal_status_change = NO;
	   }
	else if (smpte_alarm_enabled != psmpte_alarm_enabled){
	   parameter_refresh = SIGNAL_STATUS;
	   parameter_change = YES;
	   psmpte_alarm_enabled = smpte_alarm_enabled;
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
   
   temp = sizeof(Parameter24_Message);
   Parameter24.length = temp;
   Parameter24.CRC = getMessageCrc(Parameter24_Message, Parameter24.length, 0);
   
   temp = sizeof(Parameter25_Message);
   Parameter25.length = temp;
   Parameter25.CRC = getMessageCrc(Parameter25_Message, Parameter25.length, 0);
   
   temp = sizeof(Parameter26_Message);
   Parameter26.length = temp;
   Parameter26.CRC = getMessageCrc(Parameter26_Message, Parameter26.length, 0);
   
   temp = sizeof(Parameter27_Message);
   Parameter27.length = temp;
   Parameter27.CRC = getMessageCrc(Parameter27_Message, Parameter27.length, 0);
   
   temp = sizeof(Parameter31_Message);
   Parameter31.length = temp;
   Parameter31.CRC = getMessageCrc(Parameter31_Message, Parameter31.length, 0);
   
   WDR();
   
   temp = sizeof(Parameter32_Message);
   Parameter32.length = temp;
   Parameter32.CRC = getMessageCrc(Parameter32_Message, Parameter32.length, 0);
   
   temp = sizeof(Parameter33_Message);
   Parameter33.length = temp;
   Parameter33.CRC = getMessageCrc(Parameter33_Message, Parameter33.length, 0);
   
   temp = sizeof(Parameter34_Message);
   Parameter34.length = temp;
   Parameter34.CRC = getMessageCrc(Parameter34_Message, Parameter34.length, 0);
  
   temp = sizeof(Parameter35_Message);
   Parameter35.length = temp;
   Parameter35.CRC = getMessageCrc(Parameter35_Message, Parameter35.length, 0);
  
   temp = sizeof(ParameterProduct_Message);
   ParameterProduct.length = temp;
   ParameterProduct.CRC = getMessageCrc(ParameterProduct_Message, ParameterProduct.length, 0);
   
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
   
}
/********************************************************************/
void CAN_TX_TIMER(void)
{
 if (completed_CAN_tx == YES){//if (allow_tx == NO){
	   completed_CAN_tx = NO; //allow_tx = YES;
	   if ((frame_count == 0) && (restart_sent == NO)){
	   	  //COM_ACTIVITY_LED_ON;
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
			flags = 3;
			
			if (parameter_refresh == AES1_LOCK){ 
			   flags = 2;
			   destination_address = GEAR_CONTROLLER;
			   message_type_response = BIT7 | CANMSG_GET_PARAM; 
			   message_type = CANMSG_GET_PARAM;
			   
			   mob_temp = NO_MOb_buffers-2;
			   MOb_buffer[mob_temp].buffer[1] = 2;
			   MOb_buffer[mob_temp].buffer[2] = 3;
			   
			   if (create_message == YES){
			   	  MESSAGE_CREATOR_PARAMETER_23_RESPONSE(2,3,aes1_lock);
			   	  create_message = NO;
			   	  }
			
			   frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	   if (flags == 1)
			   	  create_message = YES;
		 	   }
			
			else if (parameter_refresh == AES2_LOCK){ 
			   flags = 2;
			   destination_address = GEAR_CONTROLLER;
			   message_type_response = BIT7 | CANMSG_GET_PARAM; 
			   message_type = CANMSG_GET_PARAM;
			   
			   mob_temp = NO_MOb_buffers-2;
			   MOb_buffer[mob_temp].buffer[1] = 2;
			   MOb_buffer[mob_temp].buffer[2] = 4;
			   
			   if (create_message == YES){
			   	  MESSAGE_CREATOR_PARAMETER_23_RESPONSE(2,4,aes2_lock);
			   	  create_message = NO;
			   	  }
			
			   frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	   if (flags == 1)
			   	  create_message = YES;
		 	   }
			
			else if (parameter_refresh == AES3_LOCK){ 
			   flags = 2;
			   destination_address = GEAR_CONTROLLER;
			   message_type_response = BIT7 | CANMSG_GET_PARAM; 
			   message_type = CANMSG_GET_PARAM;
			   
			   mob_temp = NO_MOb_buffers-2;
			   MOb_buffer[mob_temp].buffer[1] = 2;
			   MOb_buffer[mob_temp].buffer[2] = 5;
			   
			   if (create_message == YES){
			   	  MESSAGE_CREATOR_PARAMETER_23_RESPONSE(2,5,aes3_lock);
			   	  create_message = NO;
			   	  }
			
			   frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	   if (flags == 1)
			   	  create_message = YES;
		 	   }
			
			else if (parameter_refresh == AES4_LOCK){ 
			   flags = 2;
			   destination_address = GEAR_CONTROLLER;
			   message_type_response = BIT7 | CANMSG_GET_PARAM; 
			   message_type = CANMSG_GET_PARAM;
			   
			   mob_temp = NO_MOb_buffers-2;
			   MOb_buffer[mob_temp].buffer[1] = 2;
			   MOb_buffer[mob_temp].buffer[2] = 6;
			   
			   if (create_message == YES){
			   	  MESSAGE_CREATOR_PARAMETER_23_RESPONSE(2,6,aes4_lock);
			   	  create_message = NO;
			   	  }
			
			   frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	   if (flags == 1)
			   	  create_message = YES;
		 	   }
			 
			 else if (parameter_refresh == SDI_FORMAT){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x02;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x02;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   if (sdi_format == SD_FORMAT){  // SDI FORMAT
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // SD
			   	  }
			   else if (sdi_format == HD_FORMAT){  
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // HD
			   	  }
			   else{
			      MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // NO LOCK
				  }
			   
			   }
		    
			else if (parameter_refresh == POD31_MODE){ 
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
 		   	   MOb_buffer[MOB_buffer_free].buffer[5] = pod31_mode;  // mode
			   //MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // mode
			   }
		    else if (parameter_refresh == GROUP_SEL1){ 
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
			   MOb_buffer[MOB_buffer_free].buffer[5] = group_sel1;  // GROUP 1 SELECTOR
			   }
		     else if (parameter_refresh == GROUP_SEL2){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x03;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x04;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = group_sel2;  // GROUP 2 SELECTOR
			   }
		     else if (parameter_refresh == AUTO_SWAP){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x03;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x05;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   if (auto_swap == YES){
		   	   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // ENABLED
			   	  }
			   else{
			      MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // DISABLED
			   	  }
			   }
		       
			else if (parameter_refresh == DOLBY_DECODER){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x02;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x07;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = ALARM_PARAM_SIZE; 
		 	   // value
		 	   if (Dolby_card_installed == YES){
		   	   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // YES
			   	  }
			   else if (pod31_mode == 0){
			      MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // N/A
			   	  }
			   else{
			      MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // NO
			   	  }
			   }
		    
			else if (parameter_refresh == SIGNAL_STATUS){
		 		 message_type_response = CANMSG_REPORT_PARAM;
	   		   	 length = 6;
		 		 frame_count = 0;
		 		 MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 		 // OID for which the value will be provided
		 		 MOb_buffer[MOB_buffer_free].buffer[1] = 2; //0x02
				 MOb_buffer[MOB_buffer_free].buffer[2] = 1; //0x02
				 // data field length  = 2
		 		 MOb_buffer[MOB_buffer_free].buffer[3] = ALARM_PARAM_SIZE; 
		 		 // value
				 if ((sdi_format == NO_LOCK) && (smpte_alarm_enabled)){  
			   	 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // sdi no lock
			   	 	}
				 else if ((aes1_lock == NO_LOCK) && (aes2_lock == NO_LOCK) && (aes3_lock == NO_LOCK) && (aes4_lock == NO_LOCK) && (smpte_alarm_enabled)){  
			   	 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // aes1 no lock
			   	 	}
				 else if ((Dolby_card_installed == NO) && (pod31_mode > 0) && (smpte_alarm_enabled)){  
			   		MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   		MOb_buffer[MOB_buffer_free].buffer[5] = BIT3;  // aes1 no lock
			   		}
		    	 else{
			   	    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // LOCKED
			   	 	}
			     }
			  
			//parameter_tx_complete = YES;
			//parameter_change = NO;
			
			timer_constant = TIMER_CONSTANT;
			CANTX(MOB_buffer_free);
	   		
			//added 19 jan 09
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
 else
 	 time_elasped = 0;
}
/**********************************************************************/
void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index)
{
 flags = 3;
 switch(message_type){
 	case CANMSG_GET_NUMPARAMS:
		 //initial_start = YES; //TRAP RESTART has been acknowledged
		 length = 3;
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
		 	 ERROR_LED_ON;
			 length = 1;
		 	 frame_count = 0;  // reset count
		 	 message_type_response = (CANMSG_RESPONSE | message_type);
		 
		 	 // return code
		 	 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED;
			 } 
		 break;
	case CANMSG_GET_DESCRIPTOR:
		 message_type_response = (CANMSG_RESPONSE | message_type);
		 if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter21, Parameter21_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter22, Parameter22_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){ 
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_23(2,3);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){ 
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_23(2,4);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){ 
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_23(2,5);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){ 
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_23(2,6);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter27, Parameter27_Message, frame_count);
		 	mob_temp = MOB_index;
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
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter33, Parameter33_Message, frame_count);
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
		 
		 else{
		 	 //ERROR_LED_ON;
			 length = 1;
		 	 frame_count = 0;  // reset count
		 	 message_type_response = (CANMSG_RESPONSE | message_type);
		 
		 	 // return code
		 	 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED;
			 } 
		 
		 break;
	case CANMSG_GET_PARAM:
		 message_type_response = (CANMSG_RESPONSE | message_type);
		 if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){ 
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_23_RESPONSE(2,3,aes1_lock);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 1)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = ALARM_PARAM_SIZE; 
		 	// value
		 	if ((sdi_format == NO_LOCK) && (smpte_alarm_enabled)){  
			 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // sdi no lock
			 	}
			else if ((aes1_lock == NO_LOCK) && (aes2_lock == NO_LOCK) && (aes3_lock == NO_LOCK) && (aes4_lock == NO_LOCK) && (smpte_alarm_enabled)){  
			 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // aes1 no lock
			 	}
			else if ((Dolby_card_installed == NO) && (pod31_mode > 0) && (smpte_alarm_enabled)){  
			   	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	MOb_buffer[MOB_buffer_free].buffer[5] = BIT3;  // aes1 no lock
			   	}
			else{
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // LOCKED
			   }
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_23_RESPONSE(2,4,aes2_lock);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_23_RESPONSE(2,5,aes3_lock);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_23_RESPONSE(2,6,aes4_lock);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
			
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		 	if (sdi_format == HD_FORMAT){  // SDI FORMAT
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // HD
			   }
			else if (sdi_format == SD_FORMAT){  
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // SD
			   }
			else{
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // NO LOCK
			   }
			}
		 
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		 	if (Dolby_card_installed == YES){  // DOLBY DECODER
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // YES
			   }
			else if (pod31_mode == 0){
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // N/A
			   }
			else{
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // NO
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
			MOb_buffer[MOB_buffer_free].buffer[5] = pod31_mode;  // mode
			//MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // mode
						   
/*			if (select1 == OUTPUT1){  // AES1 SELECTOR
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // OUTPUT1
			   }
			else if (select1 == OUTPUT2){
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // OUTPUT2
			   }
			else{  
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // OUTPUT1
			   }*/
			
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
			MOb_buffer[MOB_buffer_free].buffer[5] = group_sel1;  // GROUP 1 SELECTOR
			
			   
/*		 	if (select2 == OUTPUT1){  // AES1 SELECTOR
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // OUTPUT1
			   }
			else if (select2 == OUTPUT2){
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // OUTPUT2
			   }
			else if (select2 == OUTPUT2){
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // OUTPUT2
			   }
			else{  
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // OUTPUT1
			   }*/
			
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
			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			MOb_buffer[MOB_buffer_free].buffer[5] = group_sel2;  // GROUP 2 SELECTOR
			   
//		 	if (eq1_active == YES){
//		   	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
//			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // ENABLED
//			   }
//			else{
//			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
//			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // DISABLED
//			   }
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
		 	if (auto_swap == YES){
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
		 else{
		 	 //ERROR_LED_ON;
			 length = 1;
		 	 frame_count = 0;  // reset count
		 	 message_type_response = (CANMSG_RESPONSE | message_type);
		 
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
			pod31_mode = 0;
			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // mode 1
				
/*		 	if (dashboard_enabled == YES){
			 if (Dolby_card_installed == YES){
			   if ((MOb_buffer[MOB_index].buffer[4] == 0x00) && (MOb_buffer[MOB_index].buffer[5] == 0x01)){
		 	   	  pod31_mode = 1;
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // mode 2
			   	  }
			   else if((MOb_buffer[MOB_index].buffer[4] == 0x00) && (MOb_buffer[MOB_index].buffer[5] == 0x02)){
			   	  pod31_mode = 2;
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // mode 3
			   	  }
			   else if((MOb_buffer[MOB_index].buffer[4] == 0x00) && (MOb_buffer[MOB_index].buffer[5] == 0x03)){
			      pod31_mode = 3;
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x03;  // mode 4
			   	  }
			   else{
		 	      pod31_mode = 0;
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // mode 1
			   	  }
			   }
			  else{
				pod31_mode = 0;
				MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			    MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // mode 1
				}
			  }
			else{
			  if (Dolby_card_installed == YES){
			   if (pod31_mode == 1){
		 	   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // mode 2
			   	  }
			   else if (pod31_mode == 2){
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // mode 3
			   	  }
			   else if (pod31_mode == 3){
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x03;  // mode 4
			   	  }
			   else{
		 	      pod31_mode = 0;
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // mode 1
			   	  }
			   }
			  else{
				pod31_mode = 0;
				MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			    MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // mode 1
				}
			  }*/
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
			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			   MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];  
			   group_sel1 = MOb_buffer[MOB_index].buffer[5];
			   audio1 = group_sel1 << 1;
			   }
			else{
			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			   MOb_buffer[MOB_buffer_free].buffer[5] = group_sel1;  
			   audio1 = group_sel1 << 1;
			   }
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
			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			   MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];  
			   group_sel2 = MOb_buffer[MOB_index].buffer[5];
			   audio2 = group_sel2 << 1;
			   }
			else{
			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			   MOb_buffer[MOB_buffer_free].buffer[5] = group_sel2;  
			   audio2 = group_sel2 << 1;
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
			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			   MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];  
			   auto_swap = MOb_buffer[MOB_index].buffer[5];
			   }
			else{
			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			   MOb_buffer[MOB_buffer_free].buffer[5] = auto_swap;  
			   }
			}
		 else{
		 	 //ERROR_LED_ON;
			 length = 1;
		 	 frame_count = 0;  // reset count
		 	 message_type_response = (CANMSG_RESPONSE | message_type);
		 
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
		 	 //ERROR_LED_ON;
			 length = 1;
		 	 frame_count = 0;  // reset count
		 	 message_type_response = (CANMSG_RESPONSE | message_type);
		 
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
		 	 //ERROR_LED_ON;
			 length = 1;
		 	 frame_count = 0;  // reset count
		 	 message_type_response = (CANMSG_RESPONSE | message_type);
		 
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
		 	 //ERROR_LED_ON;
			 length = 1;
		 	 frame_count = 0;  // reset count
		 	 message_type_response = (CANMSG_RESPONSE | message_type);
		 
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
		 	frame_count = MultiFrameMessageTransmission(Menu1OID, Menu1OID_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){ //checking which menu
		 	if (dashboard_enabled == YES)
			   frame_count = MultiFrameMessageTransmission(Menu3OID, Menu3OID_Message, frame_count);
		 	else
				frame_count = MultiFrameMessageTransmission(Menu2OID, Menu2OID_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else{
		 	 //ERROR_LED_ON;
			 length = 1;
		 	 frame_count = 0;  // reset count
		 	 message_type_response = (CANMSG_RESPONSE | message_type);
		 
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
		 //COM_ERROR_LED_ON;
		 length = 1;
		 frame_count = 0;  // reset count
		 // return code
		 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
		 break;
	case CANMSG_GET_SNMP_OID:
		 //COM_ERROR_LED_ON;
		 length = 1;
		 frame_count = 0;  // reset count
		 // return code
		 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
		 break;
	case CANMSG_GET_SNMP_TRAP:
		 //COM_ERROR_LED_ON;
		 length = 1;
		 frame_count = 0;  // reset count
		 // return code
		 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
		 break;
	
	default:
	 	//ERROR_LED_ON;
		length = 1;
		frame_count = 0;  // reset count
		message_type_response = (CANMSG_RESPONSE | message_type);
		 
		// return code
		MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED;
		}
}
/****************************************************************************/
void SAVE_INFORMATION_EEPROM(void)
{
	
 eepromWriteByte(10, 0xAA);
 
 WDR();
 
 eepromWriteByte(11, pod31_mode);   
 
 WDR();
 
 eepromWriteByte(12, group_sel1);  
 
 WDR();
 
 eepromWriteByte(13, group_sel2);  
 
 WDR();
 
 eepromWriteByte(14, auto_swap);  
 
 WDR();
 
 eepromWriteByte(15, smpte_alarm_enabled);  
 
 WDR();

 }
/*************************************************************************/
void RESTORE_INFORMATION_EEPROM(void)
{
 if (eepromReadByte(10) == 0xAA){
 	
	WDR();
	pod31_mode = eepromReadByte(11);
 	group_sel1 = eepromReadByte(12);
    group_sel2 = eepromReadByte(13);
 	auto_swap = eepromReadByte(14);
	smpte_alarm_enabled = eepromReadByte(15);
    WDR();
	}

}
/*******************************************************************************/
#define P40_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_40(void)
{
 int string_length_parameter;
 int i = 0, j = 0, running_total = 0, offset;
 char version_number = 2;
 __flash char *p = "Notify on Card Fault";
 
 int string_length_entries[P40_ENTRIES];
 int value[P40_ENTRIES];
 __flash char *p_entries[P40_ENTRIES];
 
 string_length_parameter = cstrlen(p);
 
 p_entries[1] = "Disabled";
 value[1] = 0x0000;
 string_length_entries[1] = cstrlen(p_entries[1]);
 
 p_entries[0] = "Enabled";
 value[0] = 0x0001;
 string_length_entries[0] = cstrlen(p_entries[0]);
 
 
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
/******************************************************************************/
#define P21_ENTRIES 4
void MESSAGE_CREATOR_PARAMETER_23(unsigned char OID1, unsigned char OID2)
{
 int string_length, i = 0;
 char version_number = 2;
 __flash char *p1 = "Gr 1 Embd AES 1";
 __flash char *p2 = "Gr 1 Embd AES 2";
 __flash char *p3 = "Gr 2 Embd AES 1";
 __flash char *p4 = "Gr 2 Embd AES 2";
 __flash char *p;
 
 if (OID2 == 3)
 	p = p1;
 else if (OID2 == 4)
 	p = p2;
 else if (OID2 == 5)
 	p = p3;
 else if (OID2 == 6)
 	p = p4;
	
 string_length = cstrlen(p);
 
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
void MESSAGE_CREATOR_PARAMETER_23_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char data)
{
 int string_length, i = 0;
 __flash char *p1 = "Unlocked <#FF0000>";
 __flash char *p2 = "Locked - PCM <#00FF00>";
 __flash char *p3 = "Locked - Dolby AC3 <#00FF00>";
 __flash char *p4 = "Locked - Dolby E <#00FF00>";
 __flash char *p;
 
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 
 if (data == 1){
 	p = p2;
	}
 else if (data == 2){
 	p = p3;
	}
 else if (data == 3){
 	p = p4;
	}
 else{
 	p = p1;
	}
 
 string_length = cstrlen(p);
 *(Current_Message + 3) = string_length + 1;
 
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
}
		
