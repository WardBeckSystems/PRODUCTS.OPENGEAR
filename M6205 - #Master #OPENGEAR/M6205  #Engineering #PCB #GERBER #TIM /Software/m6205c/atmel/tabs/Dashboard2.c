// Dashboard.c

#include "common.h"
#include "paramdef.h"
#include "OpenGear.h"
#include "CANmsg.h"
#include "CAN.h"
#include "Dashboard1.h"

unsigned char dashboard_enabled = YES;
unsigned char create_message = YES;

void SAVE_INFORMATION_EEPROM(void);
void RESTORE_INFORMATION_EEPROM(void);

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

void MESSAGE_CREATOR_MENU_SET1(void);
void MESSAGE_CREATOR_MENU_SET2(void);

void MESSAGE_CREATOR_PARAMETER_21(void);
void MESSAGE_CREATOR_PARAMETER_22(void);
void MESSAGE_CREATOR_PARAMETER_23(void);
void MESSAGE_CREATOR_PARAMETER_2D(void);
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
void MESSAGE_CREATOR_PARAMETER_58(void);
void MESSAGE_CREATOR_PARAMETER_59(void);

void MESSAGE_CREATOR_PARAMETER_61_71(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_62_72(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_63_73(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_64_74(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_65_75(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_66_76(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_67_77(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_611_711(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_612_712(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_613_713(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_614_714(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_615_715(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_616_716(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_617_717(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_618_718(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_619_719(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_61A_71A(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_61B_71B(unsigned char OID1, unsigned char OID2);

#define MAX_PROGRAMS  2

unsigned char sd, hd, frame_rate_50, frame_rate_60, lock1080, lock720, lock525, lock625, lock60_5994;
struct Dolby_AC3_Program AC3_program[MAX_PROGRAMS];
 	
const char Menu0OID_Message[] = {0x00, 0x00, 0x00, 6, 0x01, 0x05, 0x01, 0x06, 0x01, 0x02, 0x01, 0x07, 0x01, 0x0B, 0x01, 0x04, 0x03, 0x02};
const char Menu1OID_Message[] = {0x00, 0x00, 0x01, 8, 0x02, 0x04, 0x02, 0x01, 0x02, 0x0F, 0x02, 0x0D, 0x02, 0x0E, 0x05, 0x06, 0x02, 0x02, 0x02, 0x03};
const char Menu2OID_Message[] = {0x00, 0x00, 0x02, 81, 0x05, 0x03, 2, 0x10, 2, 0x14, 2, 0x15, 2, 0x16, 
	  	   					  		   		 	       0x05, 0x04, 6,1, 6,3, 6,5, 6,2, 6,0x12, 6,0x13, 6,4, 6, 0x11, 6, 6, 6, 7, 6, 0x14, 6, 0x15, 6, 0x16, 6, 0x17, 6, 0x18, 6, 0x19, 6, 0x1A, 6, 0x1B,
	  	   					  		   		 	   	   5,    5,    7,1, 7,3, 7,5, 7,2, 7,0x12, 7,0x13, 7,4, 7, 0x11, 7, 6, 7, 7, 7, 0x14, 7, 0x15, 7, 0x16, 7, 0x17, 7, 0x18, 7, 0x19, 7, 0x1A, 7, 0x1B,
													   5,    8,    8,1, 8,3, 8,5, 8,2, 8,0x12, 8,0x13, 8,4, 8, 0x11, 8, 6, 8, 7, 8, 0x14, 8, 0x15, 8, 0x16, 8, 0x17, 8, 0x18, 8, 0x19, 8, 0x1A, 8, 0x1B,
													   5,	 9,	   9,1, 9,3, 9,5, 9,2, 9,0x12, 9,0x13, 9,4, 9, 0x11, 9, 6, 9, 7, 9, 0x14, 9, 0x15, 9, 0x16, 9, 0x17, 9, 0x18, 9, 0x19, 9, 0x1A, 9, 0x1B,
													   
													   0x05, 0x01, 0x04, 0x01, 0x04, 0x02, 0x04, 0x03, 0x04, 0x04, 0x04, 0x05, 0x04, 0x06, 0x04, 0x07}; 


#ifndef SHUFFLE
const char ParamOIDS_Message[] = {0x00, 0x00, 0x00, 32, 
	  	   					0x01, 0x05, 0x01, 0x02, 0x01, 0x0B,
							0x01, 0x06, 0x01, 0x04, 	  	   	  //5
							
							5, 2, 5,3, 5,6,   					  //8
							
							0x02, 0x01, 0x02, 0x02, 0x02, 0x03, 
							//0x02, 0x0D,	
							0x02, 0x0F,	2, 0x16,	  //14
							
							0x02, 0x14, 0x02, 0x0E,
							2,    0x15, 2,    0x10,	   			  //18
							
							5, 4, 
							6, 2,       6, 3, 6, 5,  
							6, 0x11, 	6, 0x15, 6, 0x16,  
							6, 0x17, 6, 0x18, 6, 0x19,  
							6, 0x1A, 6, 0x1B,	  		   //+14
							
							6, 0x12, 6, 0x13, 
							
/*							5, 8, 
							8, 1,	 8, 2,	  8, 3,    8, 4,	8,5,	   	 		  	 				   
							8, 0x11, 8, 0x12, 8, 0x13, 8, 0x15, 8, 0x16,
							8, 0x17, 8, 0x18, 8, 0x19, 8, 6,    8,7,
							8, 0x1A, 8, 0x1B, 8, 0x14, 			   //+19
/*							
							5, 9, 
							9, 1,	 9, 2,	  9, 3,    9, 4,	9,5,	   	 		  	 				   
							9, 0x11, 9, 0x12, 9, 0x13, 9, 0x15, 9, 0x16,
							9, 0x17, 9, 0x18, 9, 0x19, 9, 6,    9,7,
							9, 0x1A, 9, 0x1B, 9, 0x14, 			   //+19
*/													
							5, 5,
							7, 1,    7, 2,    7, 3,    7, 4,    7, 5,  
							7, 0x11, 7, 0x12, 7, 0x13, 7, 0x15, 7, 0x16,  
							7, 0x17, 7, 0x18, 7, 0x19, 7, 6,    7, 7,
							7, 0x1A, 7, 0x1B, 7, 0x14, 	  		   //+19
							
														
							0x04, 0x01, 0x04, 0x02, 0x04, 0x03, 0x04, 0x04,
							0x04, 0x05, 0x04, 0x06, 0x04, 0x07,
							
							5,7, 0x05, 0x01, 
							
							0x02, 0x11, 0x02, 0x12, 0x02, 0x13,
							6, 1, 6, 4,6, 6,   6, 7, 6, 0x14, 
							};    
/*							
							0x02, 0x05, 0x02, 0x06, 
							0x02, 0x07, 0x02, 0x08, 0x02, 0x09,	0x02, 0x0A,	0x02, 0x0B, 
							0x02, 0x0C, }; */
#endif
							

						

// VANC LINE NUMBER
unsigned char line_number_MSB = 0, line_number_LSB = 0, pline_number_MSB = 0, pline_number_LSB = 0;
							

const char Response615_Message[] = {0x00, 0x06, 0x15, 5, chL, chI, chN, chE, NULL};

#ifndef RAW_DATA

// Name Presets
const char Parameter333_Message[] = {0x00, 0x03, 0x33, 29, 0x02, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x00, WIDGET_BUTTON_NO_PROMPT, 13, chN, cha, chm, che, SPACE, chP, chr, che, chs, che, cht, chs, NULL, 
							CHOICE_CONSTRAINT, 7, 1, 
							0x00, 0x01, 3, chO, chK, NULL, 
							};

// Preset 1
const char Parameter334_Message[] = {0x00, 0x03, 0x34, 48, 0x02, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x00, WIDGET_BUTTON_TOGGLE, 16, chP, chr, che, chs, che, cht, SPACE, NO1, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, NULL, 
							CHOICE_CONSTRAINT, 23, 2, 
							0x00, 0x00, 9, chI, chn, cha, chc, cht, chi, chv, che, NULL, 
							0x00, 0x01, 7, chA, chc, cht, chi, chv, che, NULL, 
							};
 
 // Preset 2
const char Parameter335_Message[] = {0x00, 0x03, 0x35, 48, 0x02, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x00, WIDGET_BUTTON_TOGGLE, 16, chP, chr, che, chs, che, cht, SPACE, NO2, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, NULL, 
							CHOICE_CONSTRAINT, 23, 2, 
							0x00, 0x00, 9, chI, chn, cha, chc, cht, chi, chv, che, NULL, 
							0x00, 0x01, 7, chA, chc, cht, chi, chv, che, NULL, 
							};

// Website 
const char Parameter336_Message[] = {0x00, 0x03, 0x36, 17, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x02, WIDGET_TEXT_DISPLAY, 8, chW, che, chb, chs, chi, cht, che, NULL, NULL_CONSTRAINT, 0};

// EMBEDDED INPUT
char Response336_Message[] = {0x00, 0x03, 0x36, 23, 
							chE, chE, chP, chP, SPACE, SPACE, DASH, DASH, DASH, DASH, SPACE, SPACE, DASH, DASH, DASH, DASH, SPACE, SPACE, DASH, DASH, DASH, DASH, NULL};
							
// Product ID 
const char Parameter337_Message[] = {0x00, 0x03, 0x37, 17, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x02, WIDGET_TEXT_DISPLAY, 8, chP, chr, cho, chd, chu, chc, cht, NULL, NULL_CONSTRAINT, 0};

// EMBEDDED INPUT
char Response337_Message[] = {0x00, 0x03, 0x37, 23, 
							chE, chE, chP, chP, SPACE, SPACE, DASH, DASH, DASH, DASH, SPACE, SPACE, DASH, DASH, DASH, DASH, SPACE, SPACE, DASH, DASH, DASH, DASH, NULL};
#endif

/*const char Parameter41_Message[] = {0x00, 0x04, 0x01, 20, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x02, WIDGET_TEXT_DISPLAY, 11, chR, cha, chw, SPACE, chD, cha, cht, cha, SPACE, NO1, NULL, NULL_CONSTRAINT, 0};

/*const char Parameter42_Message[] = {0x00, 0x04, 0x02, 20, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x02, WIDGET_TEXT_DISPLAY, 11, chR, cha, chw, SPACE, chD, cha, cht, cha, SPACE, NO2, NULL, NULL_CONSTRAINT, 0};

const char Parameter43_Message[] = {0x00, 0x04, 0x03, 20, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x02, WIDGET_TEXT_DISPLAY, 11, chR, cha, chw, SPACE, chD, cha, cht, cha, SPACE, NO3, NULL, NULL_CONSTRAINT, 0};

const char Parameter44_Message[] = {0x00, 0x04, 0x04, 20, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x02, WIDGET_TEXT_DISPLAY, 11, chR, cha, chw, SPACE, chD, cha, cht, cha, SPACE, NO4, NULL, NULL_CONSTRAINT, 0};

const char Parameter45_Message[] = {0x00, 0x04, 0x05, 20, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x02, WIDGET_TEXT_DISPLAY, 11, chR, cha, chw, SPACE, chD, cha, cht, cha, SPACE, NO5, NULL, NULL_CONSTRAINT, 0};

const char Parameter46_Message[] = {0x00, 0x04, 0x06, 20, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x02, WIDGET_TEXT_DISPLAY, 11, chR, cha, chw, SPACE, chD, cha, cht, cha, SPACE, NO6, NULL, NULL_CONSTRAINT, 0};

const char Parameter47_Message[] = {0x00, 0x04, 0x07, 20, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x02, WIDGET_TEXT_DISPLAY, 11, chR, cha, chw, SPACE, chD, cha, cht, cha, SPACE, NO7, NULL, NULL_CONSTRAINT, 0};
/*
char Response41_Message[128];
char Response42_Message[128];
char Response43_Message[128];
char Response44_Message[128];
char Response45_Message[128];
char Response46_Message[128];
//char Response47_Message[128];
*/

const char Response51_Message[] = {0x00, 0x05, 0x01, 9, chR, cha, chw, SPACE, chD, cha, cht, cha, NULL};


const char Response52_Message[] = {0x00, 0x05, 0x02, 6, chP, chG, chM, SPACE, NO3, NULL,};


const char Response53_Message[] = {0x00, 0x05, 0x03, 8, chD, cho, chl, chb, chy, SPACE, chE, NULL};

const char Response54_Message[] = {0x00, 0x05, 0x04, 6, chP, chG, chM, SPACE, NO1, NULL};


const char Response55_Message[] = {0x00, 0x05, 0x05, 6, chP, chG, chM, SPACE, NO2, NULL};


const char Response56_Message[] = {0x00, 0x05, 0x06, 6, chP, chG, chM, SPACE, NO3, NULL};


const char Response57_Message[] = {0x00, 0x05, 0x07, 6, chP, chG, chM, SPACE, NO4, NULL};

const char Response58_Message[] = {0x00, 0x05, 0x08, 6, chP, chG, chM, SPACE, NO3, NULL};

const char Response59_Message[] = {0x00, 0x05, 0x09, 6, chP, chG, chM, SPACE, NO4, NULL};

char Current_Message[260];
  							
#ifndef RAW_DATA
MultiFrameMessage Parameter31, Parameter32;
MultiFrameMessage Parameter3C, Parameter3D, Parameter3E;
MultiFrameMessage Parameter31B, Parameter31C, Parameter31D, Parameter31E;
MultiFrameMessage Parameter31F, Response336, Response337;
MultiFrameMessage Parameter323, Parameter333, Parameter334, Parameter335;
MultiFrameMessage Parameter2D, Parameter330, Parameter331, Parameter332, Parameter336, Parameter337, Parameter210;
#endif

MultiFrameMessage ParamOIDS;
MultiFrameMessage Menu0OID, Menu1OID, Menu2OID, Menu3OID, Menu4OID, Menu5OID, MenuSet, MenuSet1, MenuSet2;
//MultiFrameMessage MenuName, MenuName0, MenuName1, MenuName2, MenuName3, MenuName4;

MultiFrameMessage Response31, Response32, Response33, Response34, Response35;
MultiFrameMessage Receive31, Receive32, Receive33, Receive34, Receive35;
#ifdef RAW_DATA
MultiFrameMessage MenuName5, Menu6OID, Response41, Response42, Response43, Response44, Response56, Response57, Response58, Response59;
MultiFrameMessage Response45, Response46, Response47, Response51, Response52, Response53, Response54, Response55;
#endif

MultiFrameMessage Current_Message_Parameter;

unsigned char parameter_change = NO;
unsigned char parameter_tx_complete = YES;
unsigned char parameter_refresh = PARAMETER_MIN;
unsigned char aes1_lock=DOLBY_E, aes2_lock=COMPRESSED, aes3_lock=0, aes4_lock=0;
unsigned char aes5_lock=0, aes6_lock=0, aes7_lock=0, aes8_lock=0;
unsigned char aes_lock1=COMPRESSED, aes_lock2=DOLBY_AC3;

unsigned char paes1_lock = 0xFF;
unsigned char paes2_lock = 0xFF;
unsigned char paes3_lock = 0xFF;
unsigned char paes4_lock = 0xFF;
unsigned char paes5_lock = 0xFF;
unsigned char paes6_lock = 0xFF;
unsigned char paes7_lock = 0xFF;
unsigned char paes8_lock = 0xFF;
unsigned char paes_lock1 = 0xFF;
unsigned char paes_lock2 = 0xFF;

unsigned char psdi_format = 0xFF;
unsigned char audio1 = 0, audio2 = 0;

unsigned char OID_check1 = 0;
unsigned char OID_check0 = 0;
unsigned char frame_tx = NO;

unsigned char vanc_detected, pvanc_detected, metadata_removal;
unsigned char psd, phd, pframe_rate_50, pframe_rate_60, plock1080, plock720, plock60_5994;

		
							
/******************************************************************/
void PARAMETER_UPDATE(void)
{
 if (parameter_change == NO){
 	if (aes1_lock != paes1_lock){
 	   parameter_refresh = AES_LOCK1;
	   parameter_change = YES;
	   paes1_lock = aes1_lock;
	   //signal_status_change = YES;
	   }
 	else if (aes2_lock != paes2_lock){
 	   parameter_refresh = AES_LOCK2;
	   parameter_change = YES;
	   paes2_lock = aes2_lock;
	   //signal_status_change = YES;
	   }
    else if ((psd != sd) || (phd != hd) || (pframe_rate_50 != frame_rate_50) || (pframe_rate_60 != frame_rate_60) || (plock1080 != lock1080) || (plock720 != lock720) || (plock60_5994 != lock60_5994)){
	   parameter_refresh = SDI_FORMAT;
	   parameter_change = YES;
	   psd = sd;
	   phd = hd;
	   pframe_rate_50 = frame_rate_50;
	   pframe_rate_60 = frame_rate_60;
	   plock1080 = lock1080;
	   plock720 = lock720;
	   plock60_5994 = lock60_5994;
	   } 
	else if ((pline_number_LSB != line_number_LSB) || (pline_number_MSB != line_number_MSB)){
	   parameter_refresh = LINE_NUMBER;
	   parameter_change = YES;
	   pline_number_LSB = line_number_LSB;
	   pline_number_MSB = line_number_MSB;
	   } 
	else if (pvanc_detected != vanc_detected){
	   parameter_refresh = VANC_DETECTION;
	   parameter_change = YES;
	   pvanc_detected = vanc_detected;
	   }
/*	else if (paes1_alarm != aes1_alarm){
	   parameter_refresh = AES1_LOCK_PARAM;
	   parameter_change = YES;
	   paes1_alarm = aes1_alarm;
	   }
	else if (paes2_alarm != aes2_alarm){
	   parameter_refresh = AES2_LOCK_PARAM;
	   parameter_change = YES;
	   paes2_alarm = aes2_alarm;
	   }
	else if (aes_lock1 != paes_lock1){
 	   parameter_refresh = AES_LOCK1;
	   parameter_change = YES;
	   paes_lock1 = aes_lock1;
	   }
 	else if (aes_lock2 != paes_lock2){
 	   parameter_refresh = AES_LOCK2;
	   parameter_change = YES;
	   paes_lock2 = aes_lock2;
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
    else if (aes5_lock != paes5_lock){
 	   parameter_refresh = AES5_LOCK;
	   parameter_change = YES;
	   paes5_lock = aes5_lock;
	   signal_status_change = YES;
	   }
 	else if (aes6_lock != paes6_lock){
 	   parameter_refresh = AES6_LOCK;
	   parameter_change = YES;
	   paes6_lock = aes6_lock;
	   signal_status_change = YES;
	   }
    else if (aes7_lock != paes7_lock){
 	   parameter_refresh = AES7_LOCK;
	   parameter_change = YES;
	   paes7_lock = aes7_lock;
	   signal_status_change = YES;
	   }
 	else if (aes8_lock != paes8_lock){
 	   parameter_refresh = AES8_LOCK;
	   parameter_change = YES;
	   paes8_lock = aes8_lock;
	   signal_status_change = YES;
	   }
    else if (signal_status_change == YES){
	   parameter_refresh = SIGNAL_STATUS;
	   parameter_change = YES;
	   signal_status_change = NO;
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
   
  /*    
   
   *(Response43_Message + 0) = 0x00;
   *(Response43_Message + 1) = 0x04;
   *(Response43_Message + 2) = 0x03;
   *(Response43_Message + 3) = 124;
   
   *(Response44_Message + 0) = 0x00;
   *(Response44_Message + 1) = 0x04;
   *(Response44_Message + 2) = 0x04;
   *(Response44_Message + 3) = 124;
  
   *(Response45_Message + 0) = 0x00;
   *(Response45_Message + 1) = 0x04;
   *(Response45_Message + 2) = 0x05;
   *(Response45_Message + 3) = 124;
   
   *(Response46_Message + 0) = 0x00;
   *(Response46_Message + 1) = 0x04;
   *(Response46_Message + 2) = 0x06;
   *(Response46_Message + 3) = 124;
   
   *(Response47_Message + 0) = 0x00;
   *(Response47_Message + 1) = 0x04;
   *(Response47_Message + 2) = 0x07;
   *(Response47_Message + 3) = 124;
  
   //*(ParamBoardRev_Message+8) = board_revision;
   
   *(Response41_Message + 0) = 0x00;
   *(Response41_Message + 1) = 0x04;
   *(Response41_Message + 2) = 0x01;
   *(Response41_Message + 3) = 124;

   *(Response42_Message + 0) = 0x00;
   *(Response42_Message + 1) = 0x04;
   *(Response42_Message + 2) = 0x02;
   *(Response42_Message + 3) = 124;
*/   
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

   
#ifndef RAW_DATA   
   temp = sizeof(Menu3OID_Message);
   Menu3OID.length = temp;
   Menu3OID.CRC = getMessageCrc(Menu3OID_Message, Menu3OID.length, 0);

   temp = sizeof(Menu4OID_Message);
   Menu4OID.length = temp;
   Menu4OID.CRC = getMessageCrc(Menu4OID_Message, Menu4OID.length, 0);

   temp = sizeof(Menu5OID_Message);
   Menu5OID.length = temp;
   Menu5OID.CRC = getMessageCrc(Menu5OID_Message, Menu5OID.length, 0);
#endif
/*#ifdef RAW_DATA
   temp = sizeof(Menu6OID_Message);
   Menu6OID.length = temp;
   Menu6OID.CRC = getMessageCrc(Menu6OID_Message, Menu6OID.length, 0);
#endif   
   */
   temp = sizeof(ParamOIDS_Message);
   ParamOIDS.length = temp;
   ParamOIDS.CRC = getMessageCrc(ParamOIDS_Message, ParamOIDS.length, 0);
   
   WDR();
   
#ifdef SHUFFLE
   temp = sizeof(Parameter31_Message);
   Parameter31.length = temp;
   Parameter31.CRC = getMessageCrc(Parameter31_Message, Parameter31.length, 0);
#endif
   
   WDR();
#ifndef RAW_DATA
   temp = sizeof(Parameter32_Message);
   Parameter32.length = temp;
   Parameter32.CRC = getMessageCrc(Parameter32_Message, Parameter32.length, 0);
#endif  
   WDR();
#ifdef SAVE_SETTINGS_ENABLED   
   temp = sizeof(Parameter3C_Message);
   Parameter3C.length = temp;
   Parameter3C.CRC = getMessageCrc(Parameter3C_Message, Parameter3C.length, 0);
  
   temp = sizeof(Parameter3D_Message);
   Parameter3D.length = temp;
   Parameter3D.CRC = getMessageCrc(Parameter3D_Message, Parameter3D.length, 0);
   
   temp = sizeof(Parameter3E_Message);
   Parameter3E.length = temp;
   Parameter3E.CRC = getMessageCrc(Parameter3E_Message, Parameter3E.length, 0);

#endif
#ifndef RAW_DATA  
   temp = sizeof(Parameter330_Message);
   Parameter330.length = temp;
   Parameter330.CRC = getMessageCrc(Parameter330_Message, Parameter330.length, 0);
   
   temp = sizeof(Parameter331_Message);
   Parameter331.length = temp;
   Parameter331.CRC = getMessageCrc(Parameter331_Message, Parameter331.length, 0);
  
   temp = sizeof(Parameter332_Message);
   Parameter332.length = temp;
   Parameter332.CRC = getMessageCrc(Parameter332_Message, Parameter332.length, 0);

 #endif  
 #ifndef RAW_DATA  
   temp = sizeof(Parameter333_Message);
   Parameter333.length = temp;
   Parameter333.CRC = getMessageCrc(Parameter333_Message, Parameter333.length, 0);
 
   temp = sizeof(Parameter334_Message);
   Parameter334.length = temp;
   Parameter334.CRC = getMessageCrc(Parameter334_Message, Parameter334.length, 0);

   temp = sizeof(Parameter335_Message);
   Parameter335.length = temp;
   Parameter335.CRC = getMessageCrc(Parameter335_Message, Parameter335.length, 0);

   temp = sizeof(Parameter336_Message);
   Parameter336.length = temp;
   Parameter336.CRC = getMessageCrc(Parameter336_Message, Parameter336.length, 0);

   temp = sizeof(Parameter337_Message);
   Parameter337.length = temp;
   Parameter337.CRC = getMessageCrc(Parameter337_Message, Parameter337.length, 0);

   temp = sizeof(Response336_Message);
   Response336.length = temp;
   Response336.CRC = getMessageCrc1(Response336_Message, Response336.length, 0);

   temp = sizeof(Response337_Message);
   Response337.length = temp;
   Response337.CRC = getMessageCrc1(Response337_Message, Response337.length, 0);
#endif
#ifdef RAW_DATA
/*   temp = sizeof(Parameter41_Message);
   Parameter41.length = temp;
   Parameter41.CRC = getMessageCrc(Parameter41_Message, Parameter41.length, 0);

/*   temp = sizeof(Parameter42_Message);
   Parameter42.length = temp;
   Parameter42.CRC = getMessageCrc(Parameter42_Message, Parameter42.length, 0);

   temp = sizeof(Parameter43_Message);
   Parameter43.length = temp;
   Parameter43.CRC = getMessageCrc(Parameter43_Message, Parameter43.length, 0);

   temp = sizeof(Parameter44_Message);
   Parameter44.length = temp;
   Parameter44.CRC = getMessageCrc(Parameter44_Message, Parameter44.length, 0);

   temp = sizeof(Parameter45_Message);
   Parameter45.length = temp;
   Parameter45.CRC = getMessageCrc(Parameter45_Message, Parameter45.length, 0);

   temp = sizeof(Parameter46_Message);
   Parameter46.length = temp;
   Parameter46.CRC = getMessageCrc(Parameter46_Message, Parameter46.length, 0);

   temp = sizeof(Parameter47_Message);
   Parameter47.length = temp;
   Parameter47.CRC = getMessageCrc(Parameter47_Message, Parameter47.length, 0);

   temp = sizeof(Response41_Message);
   Response41.length = temp;
   Response41.CRC = getMessageCrc1(Response41_Message, Response41.length, 0);

   temp = sizeof(Response42_Message);
   Response42.length = temp;
   Response42.CRC = getMessageCrc1(Response42_Message, Response42.length, 0);

   temp = sizeof(Response43_Message);
   Response43.length = temp;
   Response43.CRC = getMessageCrc1(Response43_Message, Response43.length, 0);
/*   
   temp = sizeof(Response44_Message);
   Response44.length = temp;
   Response44.CRC = getMessageCrc1(Response44_Message, Response44.length, 0);

   temp = sizeof(Response45_Message);
   Response45.length = temp;
   Response45.CRC = getMessageCrc1(Response45_Message, Response45.length, 0);

   temp = sizeof(Response46_Message);
   Response46.length = temp;
   Response46.CRC = getMessageCrc1(Response46_Message, Response46.length, 0);
   
   temp = sizeof(Response47_Message);
   Response47.length = temp;
   Response47.CRC = getMessageCrc1(Response47_Message, Response47.length, 0);
   */
#endif

   temp = sizeof(Response51_Message);
   Response51.length = temp;
   Response51.CRC = getMessageCrc(Response51_Message, Response51.length, 0);

   temp = sizeof(Response52_Message);
   Response52.length = temp;
   Response52.CRC = getMessageCrc(Response52_Message, Response52.length, 0);

   temp = sizeof(Response53_Message);
   Response53.length = temp;
   Response53.CRC = getMessageCrc(Response53_Message, Response53.length, 0);

   temp = sizeof(Response54_Message);
   Response54.length = temp;
   Response54.CRC = getMessageCrc(Response54_Message, Response54.length, 0);

   temp = sizeof(Response55_Message);
   Response55.length = temp;
   Response55.CRC = getMessageCrc(Response55_Message, Response55.length, 0);

   temp = sizeof(Response56_Message);
   Response56.length = temp;
   Response56.CRC = getMessageCrc(Response56_Message, Response56.length, 0);

   temp = sizeof(Response57_Message);
   Response57.length = temp;
   Response57.CRC = getMessageCrc(Response57_Message, Response57.length, 0);

   temp = sizeof(Response58_Message);
   Response58.length = temp;
   Response58.CRC = getMessageCrc(Response58_Message, Response58.length, 0);

   temp = sizeof(Response59_Message);
   Response59.length = temp;
   Response59.CRC = getMessageCrc(Response59_Message, Response59.length, 0);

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
			if (parameter_refresh == AES_LOCK1){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   //message_type_response = CANMSG_TRAP;
			   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x02;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x02;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   if (aes1_lock == DOLBY_E){  // AES1
			   	  	 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = 0x03;  // DOLBY E
			   	  	 }
			   	  else if (aes1_lock == DOLBY_AC3){  // AES1
			   	  	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	   MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // DOLBY AC3
			   	  	   }
			   	  else if (aes1_lock != NO_LOCK){  // AES1
			   	  	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // LOCKED
			   	  	   }
			   	  else{
			      	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
			   	  	   }
			   }
			
			else if (parameter_refresh == AES_LOCK2){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x02;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x03;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   if (aes2_lock == DOLBY_E){  // AES2
			   	  	 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = 0x03;  // DOLBY E
			   	  	 }
			   	  else if (aes2_lock == DOLBY_AC3){  // AES2
			   	  	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	   MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // DOLBY AC3
			   	  	   }
			   	  else if (aes2_lock != NO_LOCK){  // AES2
			   	  	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // LOCKED
			   	  	   }
			   	  else{
			      	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
			   	  	   }
			   }
/*		   else if (parameter_refresh == AES1_LOCK_PARAM){ 
			   /*message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 4;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x02;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x02;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = 0x02; 
		 	   //SAVE_INFORMATION_EEPROM();
			   reboot_device = YES;
			   }
		   
/*		   else if (parameter_refresh == AES2_LOCK_PARAM){ 
			   /*message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 4;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x02;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x03;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = 0x02; 
		 	   //SAVE_INFORMATION_EEPROM();
			   reboot_device = YES;
			   }
		   
		   else if (parameter_refresh == AES3_LOCK){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x02;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x05;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   if (aes3_lock == DOLBY_E){  // AES2
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x03;  // DOLBY E
			   	  }
			   else if (aes3_lock == DOLBY_AC3){  // AES2
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // DOLBY AC3
			   	  }
			   else if (aes3_lock != NO_LOCK){  // AES2
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // LOCKED
			   	  }
			   else{
			      MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
			   	  }
			   }
		   else if (parameter_refresh == AES4_LOCK){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x02;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x06;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   if (aes4_lock == DOLBY_E){  // AES2
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x03;  // DOLBY E
			   	  }
			   else if (aes4_lock == DOLBY_AC3){  // AES2
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // DOLBY AC3
			   	  }
			   else if (aes4_lock != NO_LOCK){  // AES2
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // LOCKED
			   	  }
			   else{
			      MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
			   	  }
			   }
		   else if (parameter_refresh == AES5_LOCK){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x02;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x07;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   if (aes5_lock == DOLBY_E){  // AES2
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x03;  // DOLBY E
			   	  }
			   else if (aes5_lock == DOLBY_AC3){  // AES2
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // DOLBY AC3
			   	  }
			   else if (aes5_lock != NO_LOCK){  // AES2
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // LOCKED
			   	  }
			   else{
			      MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
			   	  }
			   }
		   else if (parameter_refresh == AES6_LOCK){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x02;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x08;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   if (aes6_lock == DOLBY_E){  // AES2
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x03;  // DOLBY E
			   	  }
			   else if (aes6_lock == DOLBY_AC3){  // AES2
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // DOLBY AC3
			   	  }
			   else if (aes6_lock != NO_LOCK){  // AES2
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // LOCKED
			   	  }
			   else{
			      MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
			   	  }
			   }
		   else if (parameter_refresh == AES7_LOCK){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x02;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x09;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   if (aes7_lock == DOLBY_E){  // AES2
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x03;  // DOLBY E
			   	  }
			   else if (aes7_lock == DOLBY_AC3){  // AES2
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // DOLBY AC3
			   	  }
			   else if (aes7_lock != NO_LOCK){  // AES2
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // LOCKED
			   	  }
			   else{
			      MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
			   	  }
			   }
		   else if (parameter_refresh == AES8_LOCK){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x02;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x0A;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   if (aes8_lock == DOLBY_E){  // AES2
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x03;  // DOLBY E
			   	  }
			   else if (aes8_lock == DOLBY_AC3){  // AES2
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // DOLBY AC3
			   	  }
			   else if (aes8_lock != NO_LOCK){  // AES2
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // LOCKED
			   	  }
			   else{
			      MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
			   	  }
			   }*/
		   
		   else if (parameter_refresh == LINE_NUMBER){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x02;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x0E;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   MOb_buffer[MOB_buffer_free].buffer[4] = line_number_MSB;
			   MOb_buffer[MOB_buffer_free].buffer[5] = line_number_LSB;  // NO LOCK
			   }
		   else if (parameter_refresh == VANC_DETECTION){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x02;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x0D;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   if (vanc_detected == NO){  // AES2
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // DOLBY E
			   	  }
			   else{ 
			      MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // DOLBY AC3
			   	  }
			   }
			
	       else if (parameter_refresh == SDI_FORMAT){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x02;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x01;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   if (sdi_format == SD_FORMAT){  // SDI FORMAT
			   	  //if (sdi_alarm == YES){
				  	 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // SD
				  	/* }
				  else{
				     MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = 0x08;  // SD
				  	 }*/
			   	  }
			   else if (sdi_format == HD_FORMAT){  
/*			   	  if (sdi_alarm == NO){
				  	 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = 0x08;  // SD
				  	 }
				  else{*/
				  if (lock1080){
				  	 if (frame_rate_50){
			   	  	 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT3;  // HD
				  	 	}
					 else if ((frame_rate_60) && (lock60_5994 == 0)){
					 	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT4;  // HD
				  	 	  }
					 else if ((frame_rate_60) && (lock60_5994 == 1)){
					 	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT5;  // HD
				  	 	  }
			   	  	 }
			   	  else if (lock720){
				  	 if ((frame_rate_60) && (lock60_5994 == 0)){
					 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT6;  // HD
				  	 	}
					 else if ((frame_rate_60) && (lock60_5994 == 1)){
					 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT7;  // HD
				  	 	}
			   	  	 }
				  else{
				     MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT8;  // HD
				  	 }	
				  //}
				  }
			   else{
			     // if (sdi_alarm == YES){
				  	 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // NO LOCK
				 /* 	 }
				  else{
			   	  	 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
				  	 }*/
				  }
			   }
		    else if (parameter_refresh == SIGNAL_STATUS){
		 		 message_type_response = CANMSG_REPORT_PARAM;
	   		   	 length = 6;
		 		 frame_count = 0;
		 		 MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 		 // OID for which the value will be provided
		 		 MOb_buffer[MOB_buffer_free].buffer[1] = 0x02; //0x02
				 MOb_buffer[MOB_buffer_free].buffer[2] = 0x04; //0x02
				 // data field length  = 2
		 		 MOb_buffer[MOB_buffer_free].buffer[3] = ALARM_PARAM_SIZE; 
		 		 // value
		 		 if (sdi_format == NO_LOCK){  // SDI FORMAT
			   	 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // SDI NO LOCK
			   	 	}
				 else if (aes1_lock == NO_LOCK){  
			   	 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // aes1 no lock
			   	 	}
				 else if (aes2_lock == NO_LOCK){  
			   	 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT3;  // aes2 no lock
			   	 	}
				 else{
			   	    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // LOCKED
			   	 	}
			     }
			
			parameter_tx_complete = YES;
			parameter_change = NO;
			
			timer_constant = TIMER_CONSTANT;
			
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
		 if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ 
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
 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ 
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_21();
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
	     else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x10)){ 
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
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x16)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_216();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	  }
///6		 
/*		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x1)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_61_71(6,1);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	  }
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x1)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_61_71(7,1);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	  }
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x1)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_61_71(8,1);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	  }
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x09) && (MOb_buffer[MOB_index].buffer[2] == 0x1)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_61_71(9,1);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	  }
*/
//		 
		 
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x2)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_62_72(6,2);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x2)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_62_72(7,2);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x2)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_62_72(8,2);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x09) && (MOb_buffer[MOB_index].buffer[2] == 0x2)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_62_72(9,2);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
//		 
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x3)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_63_73(6,3);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x3)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_63_73(7,3);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x3)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_63_73(8,3);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x09) && (MOb_buffer[MOB_index].buffer[2] == 3)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_63_73(9,3);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
/*		 
		 
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x4)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_64_74(6,4);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x4)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_64_74(7,4);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}

		  else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x4)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_64_74(8,4);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x09) && (MOb_buffer[MOB_index].buffer[2] == 0x4)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_64_74(9,4);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
*/ 
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x5)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_65_75(6,5);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x5)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_65_75(7,5);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
         else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x5)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_65_75(8,5);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x09) && (MOb_buffer[MOB_index].buffer[2] == 0x5)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_65_75(9,5);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 //			
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x6)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_66_76(6,6);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x6)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_66_76(7,6);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
         
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x6)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_66_76(8,6);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x09) && (MOb_buffer[MOB_index].buffer[2] == 0x6)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_66_76(9,6);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
    			
    //			
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x7)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_67_77(6,7);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x7)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_67_77(7,7);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 8) && (MOb_buffer[MOB_index].buffer[2] == 0x7)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_67_77(8,7);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 9) && (MOb_buffer[MOB_index].buffer[2] == 0x7)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_67_77(9,7);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
//		 
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x11)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_611_711(6,0x11);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x11)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_611_711(7,0x11);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 8) && (MOb_buffer[MOB_index].buffer[2] == 0x11)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_611_711(8,0x11);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 9) && (MOb_buffer[MOB_index].buffer[2] == 0x11)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_611_711(9,0x11);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
//		 
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x12)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_612_712(6,0x12);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x12)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_612_712(7,0x12);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 8) && (MOb_buffer[MOB_index].buffer[2] == 0x12)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_612_712(8,0x12);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 9) && (MOb_buffer[MOB_index].buffer[2] == 0x12)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_612_712(9,0x12);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
//		 
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x13)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_613_713(6,0x13);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x13)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_613_713(7,0x13);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 8) && (MOb_buffer[MOB_index].buffer[2] == 0x13)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_613_713(8,0x13);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 9) && (MOb_buffer[MOB_index].buffer[2] == 0x13)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_613_713(9,0x13);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
//		 
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x14)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_614_714(6,0x14);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x14)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_614_714(7,0x14);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 8) && (MOb_buffer[MOB_index].buffer[2] == 0x14)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_614_714(8,0x14);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 9) && (MOb_buffer[MOB_index].buffer[2] == 0x14)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_614_714(9,0x14);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
//		 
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
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x15)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_615_715(7,0x15);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 8) && (MOb_buffer[MOB_index].buffer[2] == 0x15)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_615_715(8,0x15);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 9) && (MOb_buffer[MOB_index].buffer[2] == 0x15)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_615_715(9,0x15);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
//		 
		 
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x16)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_616_716(6,0x16);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x16)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_616_716(7,0x16);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 8) && (MOb_buffer[MOB_index].buffer[2] == 0x16)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_616_716(8,0x16);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 9) && (MOb_buffer[MOB_index].buffer[2] == 0x16)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_616_716(9,0x16);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
//		 
		 
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x17)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_617_717(6,0x17);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x17)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_617_717(7,0x17);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 8) && (MOb_buffer[MOB_index].buffer[2] == 0x17)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_617_717(8,0x17);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 9) && (MOb_buffer[MOB_index].buffer[2] == 0x17)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_617_717(9,0x17);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
//		 
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x18)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_618_718(6,0x18);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x18)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_618_718(7,0x18);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 8) && (MOb_buffer[MOB_index].buffer[2] == 0x18)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_618_718(8,0x18);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 9) && (MOb_buffer[MOB_index].buffer[2] == 0x18)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_618_718(9,0x18);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
//		 
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x19)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_619_719(6,0x19);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x19)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_619_719(7,0x19);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 8) && (MOb_buffer[MOB_index].buffer[2] == 0x19)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_619_719(8,0x19);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 9) && (MOb_buffer[MOB_index].buffer[2] == 0x19)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_619_719(9,0x19);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
//		 
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x1A)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_61A_71A(6,0x1A);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x1A)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_61A_71A(7,0x1A);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 
		 else if ((MOb_buffer[MOB_index].buffer[1] == 8) && (MOb_buffer[MOB_index].buffer[2] == 0x1A)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_61A_71A(8,0x1A);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 9) && (MOb_buffer[MOB_index].buffer[2] == 0x1A)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_61A_71A(9,0x1A);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
//		 
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x1B)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_61B_71B(6,0x1B);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x1B)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_61B_71B(7,0x1B);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 
		 else if ((MOb_buffer[MOB_index].buffer[1] == 8) && (MOb_buffer[MOB_index].buffer[2] == 0x1B)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_61B_71B(8,0x1B);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 9) && (MOb_buffer[MOB_index].buffer[2] == 0x1B)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_61B_71B(9,0x1B);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
//		
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){ 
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
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x0D)){ 
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_2D();
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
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
		 
#ifdef SHUFFLE
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter31, Parameter31_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
#endif			
#ifndef RAW_DATA
 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter32, Parameter32_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x33)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter333, Parameter333_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x30)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter330, Parameter330_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x31)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter331, Parameter331_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x32)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter332, Parameter332_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x34)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter334, Parameter334_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x35)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter335, Parameter335_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x36)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter336, Parameter336_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x37)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter337, Parameter337_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
#endif
#ifdef RAW_DATA
/*	     else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ 
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_41();
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ 
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_42();
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){ 
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_43();
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
/*		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter44, Parameter44_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
/*		else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter45, Parameter45_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
/*		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter46, Parameter46_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
/*		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter47, Parameter47_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}*/

#endif		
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
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ 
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
			  	 MESSAGE_CREATOR_PARAMETER_56();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
  		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x08)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_58();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
  		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x09)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_59();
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
	case CANMSG_GET_PARAM:
		 message_type_response = (CANMSG_RESPONSE | message_type);
		 if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ 
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x011
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		 	if (aes1_lock == DOLBY_E){  // AES1
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x03;  // DOLBY E
			   	  }
			   else if (aes1_lock == DOLBY_AC3){  // AES1
			   		MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   		MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // DOLBY AC3
			   		}
			   else if (aes1_lock != NO_LOCK){  // AES1
			   		MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   		MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // LOCKED
			   		}
			   else{
			   		MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   		MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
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
		 	if (aes2_lock == DOLBY_E){  // AES2
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x03;  // DOLBY E
			   	  }
			   else if (aes2_lock == DOLBY_AC3){  // AES2
			   		MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   		MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // DOLBY AC3
			   		}
			   else if (aes2_lock != NO_LOCK){  // AES2
			   		MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   		MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // LOCKED
			   		}
			   else{
			   		MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   		MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
			   		}
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = ALARM_PARAM_SIZE; 
		 	// value
		 	if (sdi_format == NO_LOCK){  // SDI FORMAT
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // SDI NO LOCK
			   }
			else if (aes1_lock == NO_LOCK){  
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // aes1 no lock
			   }
			else if (aes2_lock == NO_LOCK){  
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT3;  // aes2 no lock
			   }
			else{
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // LOCKED
			   }
			   
			//MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			//MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // aes 2 no lock
			   
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		    if (aes3_lock == DOLBY_E){  // AES3
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x03;  // DOLBY E
			   }
			else if (aes3_lock == DOLBY_AC3){  // AES3
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // DOLBY AC3
			   }
			else if (aes3_lock != NO_LOCK){  // AES3
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // LOCKED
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
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		 	if (sdi_format == SD_FORMAT){  // SDI FORMAT
			   	  //if (sdi_alarm == YES){
				  	 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // SD
				  /*	 }
				  else{
				     MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = 0x08;  // SD
				  	 }*/
			   	  }
			   else if (sdi_format == HD_FORMAT){  
			   	 // if (sdi_alarm == NO){
				  	 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = 0x08;  // SD
				 /* 	 }
				  else{*/
				  if (lock1080){
				  	 if (frame_rate_50){
			   	  	 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT3;  // HD
				  	 	}
					 else if ((frame_rate_60) && (lock60_5994 == 0)){
					 	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT4;  // HD
				  	 	  }
					 else if ((frame_rate_60) && (lock60_5994 == 1)){
					 	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT5;  // HD
				  	 	  }
			   	  	 }
			   	  else if (lock720){
				  	 if ((frame_rate_60) && (lock60_5994 == 0)){
					 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT6;  // HD
				  	 	}
					 else if ((frame_rate_60) && (lock60_5994 == 1)){
					 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT7;  // HD
				  	 	}
			   	  	 }
				  else{
				     MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT8;  // HD
				  	 }	
				  //}
				  }
			   else{
			     // if (sdi_alarm == YES){
				  	 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // NO LOCK
				  /*	 }
				  else{
			   	  	 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
				  	 }*/
				  }
			   }
		 
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		 	if (aes4_lock == DOLBY_E){  // AES4
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x03;  // DOLBY E
			   }
			else if (aes4_lock == DOLBY_AC3){  // AES4
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // DOLBY AC3
			   }
			else if (aes4_lock != NO_LOCK){  // AES4
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // LOCKED
			   }
			else{
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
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
		    if (aes5_lock == DOLBY_E){  // AES5
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x03;  // DOLBY E
			   }
			else if (aes5_lock == DOLBY_AC3){  // AES5
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // DOLBY AC3
			   }
			else if (aes5_lock != NO_LOCK){  // AES5
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // LOCKED
			   }
			else{
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
			   }
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x08)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		 	if (aes6_lock == DOLBY_E){  // AES6
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x03;  // DOLBY E
			   }
			else if (aes6_lock == DOLBY_AC3){  // AES6
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // DOLBY AC3
			   }
			else if (aes6_lock != NO_LOCK){  // AES6
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // LOCKED
			   }
			else{
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
			   }
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x09)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		 	if (aes7_lock == DOLBY_E){  // AES7
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x03;  // DOLBY E
			   }
			else if (aes7_lock == DOLBY_AC3){  // AES7
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // DOLBY AC3
			   }
			else if (aes7_lock != NO_LOCK){  // AES7
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // LOCKED
			   }
			else{
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
			   }
			}
		
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x0A)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		 	if (aes8_lock == DOLBY_E){  // AES8
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x03;  // DOLBY E
			   }
			else if (aes8_lock == DOLBY_AC3){  // AES8
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // DOLBY AC3
			   }
			else if (aes8_lock != NO_LOCK){  // AES8
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // LOCKED
			   }
			else{
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
			   }
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x0B)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		    if (aes_lock1 == DOLBY_E){  // AES1
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x03;  // DOLBY E
			   }
			else if (aes_lock1 == DOLBY_AC3){  // AES1
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // DOLBY AC3
			   }
			else if (aes_lock1 != NO_LOCK){  // AES1
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // LOCKED
			   }
			else{
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
			   }
			}
			
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x0C)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		    if (aes_lock2 == DOLBY_E){  // AES2
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x03;  // DOLBY E
			   }
			else if (aes_lock2 == DOLBY_AC3){  // AES2
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // DOLBY AC3
			   }
			else if (aes_lock2 != NO_LOCK){  // AES2
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // LOCKED
			   }
			else{
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
			   }
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x0D)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		    if (vanc_detected == NO){  // AES2
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // DOLBY E
			   }
			else{ 
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // DOLBY AC3
			   }
			}
		 
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x0E)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		    MOb_buffer[MOB_buffer_free].buffer[4] = line_number_MSB;
			MOb_buffer[MOB_buffer_free].buffer[5] = line_number_LSB;  // DOLBY AC3
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x0F)){
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_2F_RESPONSE();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	  }
#ifdef RAW_DATA	 
/*    	 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){
		 	raw_data_tx = YES;
			if (frame_count == 0){
			   temp = sizeof(Response41_Message);
   			   Response41.length = temp;
   			   Response41.CRC = getMessageCrc1(Response41_Message, Response41.length, 0);
			   }
			
			frame_count = MultiFrameMessageTransmission1(Response41, Response41_Message, frame_count);
		 	mob_temp = MOB_index;
			
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){
		 	if (frame_count == 0){
			   temp = sizeof(Response42_Message);
   			   Response42.length = temp;
   			   Response42.CRC = getMessageCrc1(Response42_Message, Response42.length, 0);
			   }
			
			frame_count = MultiFrameMessageTransmission1(Response42, Response42_Message, frame_count);
		 	mob_temp = MOB_index;
			
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){
		 	if (frame_count == 0){
			   temp = sizeof(Response43_Message);
   			   Response43.length = temp;
   			   Response43.CRC = getMessageCrc1(Response43_Message, Response43.length, 0);
			   }
			frame_count = MultiFrameMessageTransmission1(Response43, Response43_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   raw_data_tx = NO;
			}
/*		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){
		 	temp = sizeof(Response44_Message);
   			Response44.length = temp;
   			Response44.CRC = getMessageCrc1(Response44_Message, Response44.length, 0);
			
			frame_count = MultiFrameMessageTransmission1(Response44, Response44_Message, frame_count);
		 	mob_temp = MOB_index;
			}
/*		else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){
		 	temp = sizeof(Response45_Message);
   			Response45.length = temp;
   			Response45.CRC = getMessageCrc1(Response45_Message, Response45.length, 0);
			
			frame_count = MultiFrameMessageTransmission1(Response45, Response45_Message, frame_count);
		 	mob_temp = MOB_index;
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){
		 	temp = sizeof(Response46_Message);
   			Response46.length = temp;
   			Response46.CRC = getMessageCrc1(Response46_Message, Response46.length, 0);
			
			frame_count = MultiFrameMessageTransmission1(Response46, Response46_Message, frame_count);
		 	mob_temp = MOB_index;
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){
		 	temp = sizeof(Response47_Message);
   			Response47.length = temp;
   			Response47.CRC = getMessageCrc1(Response47_Message, Response47.length, 0);
			
			frame_count = MultiFrameMessageTransmission1(Response47, Response47_Message, frame_count);
		 	mob_temp = MOB_index;
			
			if (flags == 1)
			   raw_data_tx = NO;
			}
*/
#endif		 
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){
			frame_count = MultiFrameMessageTransmission(Response51, Response51_Message, frame_count);
		 	mob_temp = MOB_index;
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){
			frame_count = MultiFrameMessageTransmission(Response52, Response52_Message, frame_count);
		 	mob_temp = MOB_index;
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){
			frame_count = MultiFrameMessageTransmission(Response53, Response53_Message, frame_count);
		 	mob_temp = MOB_index;
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){
			frame_count = MultiFrameMessageTransmission(Response54, Response54_Message, frame_count);
		 	mob_temp = MOB_index;
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){
			frame_count = MultiFrameMessageTransmission(Response55, Response55_Message, frame_count);
		 	mob_temp = MOB_index;
			}
         else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){
			frame_count = MultiFrameMessageTransmission(Response56, Response56_Message, frame_count);
		 	mob_temp = MOB_index;
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){
			frame_count = MultiFrameMessageTransmission(Response57, Response57_Message, frame_count);
		 	mob_temp = MOB_index;
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x08)){
			frame_count = MultiFrameMessageTransmission(Response58, Response58_Message, frame_count);
		 	mob_temp = MOB_index;
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x09)){
			frame_count = MultiFrameMessageTransmission(Response59, Response59_Message, frame_count);
		 	mob_temp = MOB_index;
			}

		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x10)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x14)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO
			}
		 
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x15)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x16)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO
			}
///6		
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x1)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 1;  // NO
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x2)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 1;  // NO
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x3)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 1;  // NO
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x4)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 1;  // NO
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x5)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 1;  // NO
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x6)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 1;  // NO
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x7)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 1;  // NO
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x11)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 27;  // NO
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x12)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x13)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x14)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x15)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x16)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x17)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x18)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x19)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x1A)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x1B)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
			}
		
		///6		
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x1)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 1;  // NO
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x2)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 1;  // NO
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x3)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 1;  // NO
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x4)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 1;  // NO
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x5)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 1;  // NO
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x6)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 1;  // NO
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x7)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 1;  // NO
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x11)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 27;  // NO
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x12)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x13)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x14)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x15)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x16)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x17)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x18)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x19)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x1A)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x1B)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
			}
		///8		
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x1)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 1;  // NO
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x2)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 1;  // NO
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x3)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 1;  // NO
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x4)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 1;  // NO
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x5)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 1;  // NO
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x6)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 1;  // NO
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x7)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 1;  // NO
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x11)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 27;  // NO
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x12)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x13)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x14)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x15)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x16)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x17)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x18)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x19)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x1A)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x1B)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
			}
		///9		
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x09) && (MOb_buffer[MOB_index].buffer[2] == 0x1)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 1;  // NO
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x09) && (MOb_buffer[MOB_index].buffer[2] == 0x2)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 1;  // NO
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x09) && (MOb_buffer[MOB_index].buffer[2] == 0x3)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 1;  // NO
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x09) && (MOb_buffer[MOB_index].buffer[2] == 0x4)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 1;  // NO
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x09) && (MOb_buffer[MOB_index].buffer[2] == 0x5)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 1;  // NO
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x09) && (MOb_buffer[MOB_index].buffer[2] == 0x6)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 1;  // NO
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x09) && (MOb_buffer[MOB_index].buffer[2] == 0x7)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 1;  // NO
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x09) && (MOb_buffer[MOB_index].buffer[2] == 0x11)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 27;  // NO
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x09) && (MOb_buffer[MOB_index].buffer[2] == 0x12)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x09) && (MOb_buffer[MOB_index].buffer[2] == 0x13)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x09) && (MOb_buffer[MOB_index].buffer[2] == 0x14)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x09) && (MOb_buffer[MOB_index].buffer[2] == 0x15)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x09) && (MOb_buffer[MOB_index].buffer[2] == 0x16)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x09) && (MOb_buffer[MOB_index].buffer[2] == 0x17)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x09) && (MOb_buffer[MOB_index].buffer[2] == 0x18)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x09) && (MOb_buffer[MOB_index].buffer[2] == 0x19)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x09) && (MOb_buffer[MOB_index].buffer[2] == 0x1A)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x09) && (MOb_buffer[MOB_index].buffer[2] == 0x1B)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
			}
		

#ifndef RAW_DATA		
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){
		 	frame_count = MultiFrameMessageTransmission(Response32, Response32_Message, frame_count);
		 	mob_temp = MOB_index;
			}
#endif			
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x0C)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  
			}
		 
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x0D)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  
			}
		 
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x0E)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x30)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = metadata_removal;  
			}
		 
/*		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x31)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = aes1_alarm;  
			}
		 
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x32)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = aes2_alarm;  
			}*/
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x33)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  
			//save_settings_output = INVERT_DATA(MOb_buffer[MOB_index].buffer[5]);
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x34)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  
			//save_settings_output = INVERT_DATA(MOb_buffer[MOB_index].buffer[5]);
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x35)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  
			//save_settings_output = INVERT_DATA(MOb_buffer[MOB_index].buffer[5]);
			}
		
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){ 
		 	  if (create_message == YES){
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
#ifndef RAW_DATA
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x36)){ 
		      frame_count = MultiFrameMessageTransmission1(Response336, Response336_Message, frame_count);
		 	  mob_temp = MOB_index;
		 	  }
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x37)){ 
		      frame_count = MultiFrameMessageTransmission1(Response337, Response337_Message, frame_count);
		 	  mob_temp = MOB_index;
		 	  }
#endif			  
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
/*		 if (MOb_buffer[MOB_index].flags == 0x02){
		 	if ((MOb_buffer[MOB_index].buffer[5] == 0x03) && (MOb_buffer[MOB_index].buffer[6] == 0x03)){
		 	    Receive33 = MultiFrameMessageReception(Receive33, Receive33_Message, MOb_buffer[MOB_index].flags, MOB_index, MOb_buffer[MOB_index].length);
		 		OID_check1 = 0x03;
				OID_check0 = 0x03;
				if (frame_tx == YES){
				   frame_tx = NO;
				   //length = 1;
				   frame_count = 0;  // reset count
				   // return code
				   //MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_OK; 
				   }
				}
			else if ((MOb_buffer[MOB_index].buffer[5] == 0x03) && (MOb_buffer[MOB_index].buffer[6] == 0x04)){
		 	    Receive34 = MultiFrameMessageReception(Receive34, Receive34_Message, MOb_buffer[MOB_index].flags, MOB_index, MOb_buffer[MOB_index].length);
		 		OID_check1 = 0x03;
				OID_check0 = 0x04;
				if (frame_tx == YES){
				   frame_tx = NO;
				   //length = 1;
				   frame_count = 0;  // reset count
				   // return code
				   //MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_OK; 
				   }
				}
			else if ((MOb_buffer[MOB_index].buffer[5] == 0x03) && (MOb_buffer[MOB_index].buffer[6] == 0x05)){
		 	    Receive35 = MultiFrameMessageReception(Receive35, Receive35_Message, MOb_buffer[MOB_index].flags, MOB_index, MOb_buffer[MOB_index].length);
		 		OID_check1 = 0x03;
				OID_check0 = 0x05;
				if (frame_tx == YES){
				   frame_tx = NO;
				   //length = 1;
				   frame_count = 0;  // reset count
				   // return code
				   //MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_OK; 
				   }
				}
			 }
			
		 else if ((OID_check1 == 0x03) && (OID_check0 == 0x03)){
		 	if (frame_tx == YES){
			   frame_count = MultiFrameMessageTransmission1(Response33, Response33_Message, frame_count);
		 	   mob_temp = MOB_index;
			   if (frame_count == 0){
			   	  OID_check1 = 0;
			   	  OID_check0 = 0;
				  frame_tx = NO;
				  }
			   }
			else{
			   Receive33 = MultiFrameMessageReception(Receive33, Receive33_Message, MOb_buffer[MOB_index].flags, MOB_index, MOb_buffer[MOB_index].length);
		 	   if (MOb_buffer[MOB_index].flags == 1){
			      temp = getMessageCrc1(Receive33_Message, Receive33.length, 0);
  			   	  if (temp == Receive33.CRC){
			   	  	 Response33.CRC = Receive33.CRC;
					 Response33.length = Receive33.length;
					 
					 i = 0;
					 while (i < sizeof(Receive33_Message)){
					 	*(Response33_Message+i) = *(Receive33_Message+i);
						i++;
						} 
					 
					 aes1_output = *(Receive33_Message+5);
				  	 aes2_output = *(Receive33_Message+7);
				  	 aes3_output = *(Receive33_Message+9);
				  	 aes4_output = *(Receive33_Message+11);
				  	 aes5_output = *(Receive33_Message+13);
				  	 aes6_output = *(Receive33_Message+15);
				  	 aes7_output = *(Receive33_Message+17);
				  	 aes8_output = *(Receive33_Message+19);
				  
			   	  	 frame_count = MultiFrameMessageTransmission1(Response33, Response33_Message, frame_count);
		 	   	  	 mob_temp = MOB_index;
			   	  	 frame_tx = YES;
					 }
				  else{
				  	 OID_check1 = 0;
			   	  	 OID_check0 = 0;
				  	 frame_tx = NO;
				  	 //ERROR_LED_ON;
					 length = 1;
					 frame_count = 0;  // reset count
					 // return code
					 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_PARAM_BADVAL; 
					 }
				  }
			   }
			}
		 else if ((OID_check1 == 0x03) && (OID_check0 == 0x04)){
		 	if (frame_tx == YES){
			   frame_count = MultiFrameMessageTransmission1(Response34, Response34_Message, frame_count);
		 	   mob_temp = MOB_index;
			   if (frame_count == 0){
			   	  OID_check1 = 0;
			   	  OID_check0 = 0;
				  frame_tx = NO;
				  }
			   }
			else{
			   Receive34 = MultiFrameMessageReception(Receive34, Receive34_Message, MOb_buffer[MOB_index].flags, MOB_index, MOb_buffer[MOB_index].length);
		 	   if (MOb_buffer[MOB_index].flags == 1){
			      
				  temp = getMessageCrc1(Receive34_Message, Receive34.length, 0);
  			   	  if (temp == Receive34.CRC){
			   	  	 Response34.CRC = Receive34.CRC;
					 Response34.length = Receive34.length;
					 
					 i = 0;
					 while (i < sizeof(Receive34_Message)){
					 	*(Response34_Message+i) = *(Receive34_Message+i);
						i++;
						} 
											 
					 aes1_output_trimH = *(Receive34_Message+4);
				  	 aes1_output_trimL = *(Receive34_Message+5);
				  	 aes2_output_trimH = *(Receive34_Message+6);
				  	 aes2_output_trimL = *(Receive34_Message+7);
				  	 aes3_output_trimH = *(Receive34_Message+8);
				  	 aes3_output_trimL = *(Receive34_Message+9);
				  	 aes4_output_trimH = *(Receive34_Message+10);
				  	 aes4_output_trimL = *(Receive34_Message+11);
				  	 aes5_output_trimH = *(Receive34_Message+12);
				  	 aes5_output_trimL = *(Receive34_Message+13);
				  	 aes6_output_trimH = *(Receive34_Message+14);
				  	 aes6_output_trimL = *(Receive34_Message+15);
				  	 aes7_output_trimH = *(Receive34_Message+16);
				  	 aes7_output_trimL = *(Receive34_Message+17);
				  	 aes8_output_trimH = *(Receive34_Message+18);
				     aes8_output_trimL = *(Receive34_Message+19);
				  
			   	  	 frame_count = MultiFrameMessageTransmission1(Response34, Response34_Message, frame_count);
		 	   	  	 mob_temp = MOB_index;
			   	  	 frame_tx = YES;
					 }
				  else{
				  	 OID_check1 = 0;
			   	  	 OID_check0 = 0;
				  	 frame_tx = NO;
				  	 //ERROR_LED_ON;
					 length = 1;
					 frame_count = 0;  // reset count
					 // return code
					 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_PARAM_BADVAL; 
					 }
				  }
			   }
			}
		 else if ((OID_check1 == 0x03) && (OID_check0 == 0x05)){
		 	if (frame_tx == YES){
			   frame_count = MultiFrameMessageTransmission1(Response35, Response35_Message, frame_count);
		 	   mob_temp = MOB_index;
			   if (frame_count == 0){
			   	  OID_check1 = 0;
			   	  OID_check0 = 0;
				  frame_tx = NO;
				  }
			   }
			else{
			   Receive35 = MultiFrameMessageReception(Receive35, Receive35_Message, MOb_buffer[MOB_index].flags, MOB_index, MOb_buffer[MOB_index].length);
		 	   if (MOb_buffer[MOB_index].flags == 1){
			      
				  temp = getMessageCrc1(Receive35_Message, Receive35.length, 0);
  			   	  if (temp == Receive35.CRC){
			   	  	 Response35.CRC = Receive35.CRC;
					 Response35.length = Receive35.length;
					 
					 i = 0;
					 while (i < sizeof(Receive35_Message)){
					 	*(Response35_Message+i) = *(Receive35_Message+i);
						i++;
						} 
						
					 aes1_output_agc_enabled = *(Receive35_Message+5);
				  	 aes2_output_agc_enabled = *(Receive35_Message+7);
				  	 aes3_output_agc_enabled = *(Receive35_Message+9);
				  	 aes4_output_agc_enabled = *(Receive35_Message+11);
				  	 aes5_output_agc_enabled = *(Receive35_Message+13);
				  	 aes6_output_agc_enabled = *(Receive35_Message+15);
				  	 aes7_output_agc_enabled = *(Receive35_Message+17);
				  	 aes8_output_agc_enabled = *(Receive35_Message+19);
				  
			   	  	 frame_count = MultiFrameMessageTransmission1(Response35, Response35_Message, frame_count);
		 	   	  	 mob_temp = MOB_index;
			   	  	 frame_tx = YES;
					 }
				  else{
				  	 OID_check1 = 0;
			   	  	 OID_check0 = 0;
				  	 frame_tx = NO;
				  	 //ERROR_LED_ON;
					 length = 1;
					 frame_count = 0;  // reset count
					 // return code
					 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_PARAM_BADVAL; 
					 }
				  }
			   }
			}
		 
		 else*/ if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = ALARM_PARAM_SIZE; 
		 	// value
			MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];
			}
#ifndef RAW_DATA	 
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){
		 	frame_count = MultiFrameMessageTransmission(Response32, Response32_Message, frame_count);
		 	mob_temp = MOB_index;
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x36)){ 
		      frame_count = MultiFrameMessageTransmission1(Response336, Response336_Message, frame_count);
		 	  mob_temp = MOB_index;
		 	  }
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x37)){ 
		      frame_count = MultiFrameMessageTransmission1(Response337, Response337_Message, frame_count);
		 	  mob_temp = MOB_index;
		 	  }
#endif			  
	 
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x30)){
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
			metadata_removal = MOb_buffer[MOB_index].buffer[5];
			}
	/*	 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x31)){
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
			aes1_alarm = MOb_buffer[MOB_index].buffer[5];
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x32)){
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
			aes2_alarm = MOb_buffer[MOB_index].buffer[5];
			}
		*/
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x33)){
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
			//save_settings_output = INVERT_DATA(MOb_buffer[MOB_index].buffer[5]);
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x34)){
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
			//save_settings_output = INVERT_DATA(MOb_buffer[MOB_index].buffer[5]);
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x35)){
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
			//save_settings_output = INVERT_DATA(MOb_buffer[MOB_index].buffer[5]);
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
#ifndef RAW_DATA
		 	MOb_buffer[MOB_buffer_free].buffer[2] = 0x01;
#endif
#ifdef RAW_DATA
	   		MOb_buffer[MOB_buffer_free].buffer[2] = 0x03;
#endif

			}
		 else if (MOb_buffer[MOB_index].buffer[1] == 0x01){ //checking which menu
		 	// return code
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; 
		 	// which group is being reported
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x01
			// submenu count
#ifndef RAW_DATA
		 	MOb_buffer[MOB_buffer_free].buffer[2] = 0x05;
#endif
#ifdef RAW_DATA
	   		MOb_buffer[MOB_buffer_free].buffer[2] = 0x00;
#endif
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
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ //checking which menu
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_MENU_NAME2();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	  }
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ //checking which menu
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_MENU_NAME3();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	  }
		 
#ifndef RAW_DATA
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){ //checking which menu
		 	frame_count = MultiFrameMessageTransmission(MenuName2, MenuName2_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ //checking which menu
		 	frame_count = MultiFrameMessageTransmission(MenuName3, MenuName3_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){ //checking which menu
		 	frame_count = MultiFrameMessageTransmission(MenuName4, MenuName4_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
#endif
/*#ifdef RAW_DATA
	    else if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){ //checking which menu
		 	frame_count = MultiFrameMessageTransmission(MenuName5, MenuName5_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
#endif		*/	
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
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ //checking which menu
		 	frame_count = MultiFrameMessageTransmission(Menu1OID, Menu1OID_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ //checking which menu
		 	frame_count = MultiFrameMessageTransmission(Menu2OID, Menu2OID_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
#ifndef RAW_DATA
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){ //checking which menu
		 	frame_count = MultiFrameMessageTransmission(Menu3OID, Menu3OID_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ //checking which menu
		 	frame_count = MultiFrameMessageTransmission(Menu4OID, Menu4OID_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){ //checking which menu
		 	frame_count = MultiFrameMessageTransmission(Menu5OID, Menu5OID_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
#endif
/*#ifdef RAW_DATA
	     else if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){ //checking which menu
		 	frame_count = MultiFrameMessageTransmission(Menu6OID, Menu6OID_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
#endif			*/
		 else {
		 	  //ERROR_LED_ON;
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
		 //COM_ERROR_LED_ON;
		 length = 1;
		 frame_count = 0;  // reset count
		 // return code
		 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
		 break;
	case CANMSG_GET_SNMP_OID:
		 message_type_response = (CANMSG_RESPONSE | message_type);
		 //COM_ERROR_LED_ON;
		 length = 1;
		 frame_count = 0;  // reset count
		 // return code
		 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
		 break;
	case CANMSG_GET_SNMP_TRAP:
		 message_type_response = (CANMSG_RESPONSE | message_type);
		 //COM_ERROR_LED_ON;
		 length = 1;
		 frame_count = 0;  // reset count
		 // return code
		 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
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
 char *p = "www.ward-beck.com";
 
 string_length = strlen("www.ward-beck.com");
 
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
 char *p = "Website";
 
 string_length = strlen("Website");
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x01;
 *(Current_Message + 2) = 0x04;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = STRING_PARAM_TYPE;
 *(Current_Message + 6) = STRING_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READWRITE;
 *(Current_Message + 8) = 0;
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
 char *p = "Ward-Beck Systems";
 
 string_length = strlen("Ward-Beck Systems");
 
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
/*********************************************************************
// Manufacturer Name
const char ParameterManu_Message[] = {0x00, 0x01, 0x02, 21, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_TEXT_DISPLAY, 9, 
							chS, chu, chp, chp, chl, chi, che, chr, NULL, NULL_CONSTRAINT, 0};
*/ 
void MESSAGE_CREATOR_SUPPLIER(void)
{
 int string_length, i = 0;
 char version_number = 2;
 char *p = "Supplier";
 
 string_length = strlen("Supplier");
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x01;
 *(Current_Message + 2) = 0x02;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = STRING_PARAM_TYPE;
 *(Current_Message + 6) = STRING_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READWRITE;
 *(Current_Message + 8) = 0;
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
 char *p = "M6205CR";
 
 string_length = strlen("M6205CR");
 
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
 char *p = "Product";
 
 string_length = strlen("Product");
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x01;
 *(Current_Message + 2) = 0x05;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = STRING_PARAM_TYPE;
 *(Current_Message + 6) = STRING_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READWRITE;
 *(Current_Message + 8) = 0;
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
/***********************************************************************
char ParamSoftwareRev_Message[] = {0x00, 0x01, 0x0B, 5, NO1, DOT, NO0, 0x30+SOFTWARE_VERSION, NULL};
*/
void MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE(void)
{
 int string_length, i = 0;
 char *p = "1.00";
 
 string_length = strlen("1.00");
 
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
 char *p = "Software Rev";
 
 string_length = strlen("Software Rev");
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x01;
 *(Current_Message + 2) = 0x0B;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = STRING_PARAM_TYPE;
 *(Current_Message + 6) = STRING_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READWRITE;
 *(Current_Message + 8) = 0;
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
/***********************************************************************
const char ParamName_Message[] = {0x00, 0x01, 0x06, 50, 
	 					 chM, chD, DASH, chS, chD, chI, SPACE, 
						 chE, chm, chb, che, chd, chd, che, chd, SPACE,
						 chA, chu, chd, chi, cho, SPACE,
						 chP, chr, cho, chc, che, chs, chs, cho, chr, SPACE, 
						 chw, F_SLASH, SPACE, chV, chA, chN, chC, 
						 SPACE, chD, che, cht, che, chc, cht, chi, cho, chn, NULL};
*/
void MESSAGE_CREATOR_NAME_RESPONSE(void)
{
 int string_length, i = 0;
 char *p = "MD-SDI Embedded Audio Processor w/ VANC Detection";
 
 string_length = strlen("MD-SDI Embedded Audio Processor w/ VANC Detection");
 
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
 char *p = "Name";
 
 string_length = strlen("Name");
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x01;
 *(Current_Message + 2) = 0x06;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = STRING_PARAM_TYPE;
 *(Current_Message + 6) = STRING_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READWRITE;
 *(Current_Message + 8) = 0;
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
/*******************************************************************************
// SDI FORMAT
const char Parameter21A_Message[] = {0x00, 0x02, 0x01, 135, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x02, WIDGET_TEXT_DISPLAY, 4, chS, chD, chI, NULL,
							ALARM_TABLE, 122, 9, 
							0x00, 0x02, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
							0x01, 0x00, 7, chS, chD, DASH, NO5, NO2, NO5, NULL, 
							0x02, 0x00, 7, chS, chD, DASH, NO6, NO2, NO5, NULL, 
							0x03, 0x00, 12, chH, chD, DASH, NO1, NO0, NO8, NO0, chi, F_SLASH, NO5, NO0, NULL,
							0x04, 0x00, 12, chH, chD, DASH, NO1, NO0, NO8, NO0, chi, F_SLASH, NO6, NO0, NULL,
							0x05, 0x00, 15, chH, chD, DASH, NO1, NO0, NO8, NO0, chi, F_SLASH, NO5, NO9, DOT, NO9, NO4, NULL,
							0x06, 0x00, 14, chH, chD, DASH, NO7, NO2, NO0, chp, F_SLASH, NO5, NO9, DOT, NO9, NO4, NULL,
							0x07, 0x00, 11, chH, chD, DASH, NO7, NO2, NO0, chp, F_SLASH, NO6, NO0, NULL,
							0x08, 0x00, 7, chL, cho, chc, chk, che, chd, NULL,
							};
*/
#define P21_ENTRIES 9
void MESSAGE_CREATOR_PARAMETER_21(void)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "SDI";
 
 int string_length_entries[P21_ENTRIES];
 int value[P21_ENTRIES];
 char *p_entries[P21_ENTRIES];
 
 string_length_parameter = strlen("SDI");
 
 p_entries[0] = "Unlocked";
 value[0] = 0x0002;
 string_length_entries[0] = strlen(p_entries[0]);
 
 p_entries[1] = "SD 525";
 value[1] = 0x0100;
 string_length_entries[1] = strlen(p_entries[1]);
 
 p_entries[2] = "SD 625";
 value[2] = 0x0200;
 string_length_entries[2] = strlen(p_entries[2]);
 
 p_entries[3] = "HD 1080i/50";
 value[3] = 0x0300;
 string_length_entries[3] = strlen(p_entries[3]);
 
 p_entries[4] = "HD 1080i/60";
 value[4] = 0x0400;
 string_length_entries[4] = strlen(p_entries[4]);
 
 p_entries[5] = "HD 1080i/59.94";
 value[5] = 0x0500;
 string_length_entries[5] = strlen(p_entries[5]);
 
 p_entries[6] = "HD 720p/59.94";
 value[6] = 0x0600;
 string_length_entries[6] = strlen(p_entries[6]);
 
 p_entries[7] = "HD 720p/60";
 value[7] = 0x0700;
 string_length_entries[7] = strlen(p_entries[7]);
 
 p_entries[8] = "Locked";
 value[8] = 0x0800;
 string_length_entries[8] = strlen(p_entries[8]);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x02;
 *(Current_Message + 2) = 0x01;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_PARAM_TYPE;
 *(Current_Message + 6) = INT16_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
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
/*************************************************************************************
const char Parameter22B_Message[] = {0x00, 0x02, 0x02, 93, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x02, WIDGET_TEXT_DISPLAY, 21, chE, chx, cht, che, chr, chn, cha, chl, SPACE, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO1, NULL, 
							CHOICE_CONSTRAINT, 65, 4, 
							0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
							0x00, 0x01, 11, chL, cho, chc, chk, che, chd, DASH, chP, chC, chM, NULL, 
							0x00, 0x02, 15, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chE, NULL,
							0x00, 0x03, 17, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chA, chC, NO3, NULL,
							};
*/							
#define P22_ENTRIES 4
void MESSAGE_CREATOR_PARAMETER_22(void)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "External AES Input 1";
 
 int string_length_entries[P22_ENTRIES];
 int value[P22_ENTRIES];
 char *p_entries[P22_ENTRIES];
 
 string_length_parameter = strlen(p);
 
 p_entries[0] = "Locked";
 value[0] = 0x0000;
 string_length_entries[0] = strlen(p_entries[0]);
 
 p_entries[1] = "Locked-PCM";
 value[1] = 0x0001;
 string_length_entries[1] = strlen(p_entries[1]);
 
 p_entries[2] = "Locked-Dolby E";
 value[2] = 0x0002;
 string_length_entries[2] = strlen(p_entries[2]);
 
 p_entries[3] = "Locked-Dolby AC3";
 value[3] = 0x0003;
 string_length_entries[3] = strlen(p_entries[3]);
 
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x02;
 *(Current_Message + 2) = 0x02;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_PARAM_TYPE;
 *(Current_Message + 6) = INT16_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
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
const char Parameter22B_Message[] = {0x00, 0x02, 0x02, 93, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x02, WIDGET_TEXT_DISPLAY, 21, chE, chx, cht, che, chr, chn, cha, chl, SPACE, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO1, NULL, 
							CHOICE_CONSTRAINT, 65, 4, 
							0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
							0x00, 0x01, 11, chL, cho, chc, chk, che, chd, DASH, chP, chC, chM, NULL, 
							0x00, 0x02, 15, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chE, NULL,
							0x00, 0x03, 17, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chA, chC, NO3, NULL,
							};
*/
#define P23_ENTRIES 4
void MESSAGE_CREATOR_PARAMETER_23(void)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "External AES Input 2";
 
 int string_length_entries[P23_ENTRIES];
 int value[P23_ENTRIES];
 char *p_entries[P23_ENTRIES];
 
 string_length_parameter = strlen(p);
 
 p_entries[0] = "Locked";
 value[0] = 0x0000;
 string_length_entries[0] = strlen(p_entries[0]);
 
 p_entries[1] = "Locked-PCM";
 value[1] = 0x0001;
 string_length_entries[1] = strlen(p_entries[1]);
 
 p_entries[2] = "Locked-Dolby E";
 value[2] = 0x0002;
 string_length_entries[2] = strlen(p_entries[2]);
 
 p_entries[3] = "Locked-Dolby AC3";
 value[3] = 0x0003;
 string_length_entries[3] = strlen(p_entries[3]);
 
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x02;
 *(Current_Message + 2) = 0x03;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_PARAM_TYPE;
 *(Current_Message + 6) = INT16_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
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
// VANC DETECTED
char Parameter2D_Message[] = {0x00, 0x02, 0x0D, 43, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x02, WIDGET_TEXT_DISPLAY, 5, chV, chA, chN, chC, NULL, 
							ALARM_TABLE, 29, 2, 
							0x00, 0x02, 13, chN, cho, cht, SPACE, chD, che, cht, che, chc, cht, che, chd, NULL, 
							0x01, 0x00, 9, chD, che, cht, che, chc, cht, che, chd, NULL, 
							};
*/
#define P2D_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_2D(void)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "VANC";
 
 int string_length_entries[P2D_ENTRIES];
 int value[P2D_ENTRIES];
 char *p_entries[P2D_ENTRIES];
 
 string_length_parameter = strlen(p);
 
 p_entries[0] = "Not Detected";
 value[0] = 0x0002;
 string_length_entries[0] = strlen(p_entries[0]);
 
 p_entries[1] = "Detected";
 value[1] = 0x0100;
 string_length_entries[1] = strlen(p_entries[1]);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x02;
 *(Current_Message + 2) = 0x0D;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_PARAM_TYPE;
 *(Current_Message + 6) = INT16_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
 *(Current_Message + 10) = string_length_parameter + 1;
 i = 0;
 while (i < string_length_parameter){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length_parameter) = NULL;
 *(Current_Message + 11 + string_length_parameter + 1) = ALARM_TABLE;
 *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
 *(Current_Message + 11 + string_length_parameter + 3) = P2D_ENTRIES;  //ENTRIES LENGTH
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
/******************************************************************************
const char Parameter2E_Message[] = {0x00, 0x02, 0x0E, 32, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_COMBO_BOX, 17, chV, chA, chN, chC, SPACE, chL, chi, chn, che, SPACE, chN, chu, chm, chb, che, chr, NULL, 
							RANGE_CONSTRAINT, 6, 0,0, 0x07, 0xff, 0,1};
*/
#define P2E_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_2E(void)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "VANC Line Number";
 
 int string_length_entries[P2E_ENTRIES];
 int value[P2E_ENTRIES];
 char *p_entries[P2E_ENTRIES];
 int lower, upper, step;
 
 string_length_parameter = strlen(p);
 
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
 *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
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
 char *p = "Embedded Audio";
 
 string_length = strlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x02;
 *(Current_Message + 2) = 0x0F;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = STRING_PARAM_TYPE;
 *(Current_Message + 6) = STRING_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READWRITE;
 *(Current_Message + 8) = 0;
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
/*****************************************************************************
// EMBEDDED INPUT
char Response2F_Message[] = {0x00, 0x02, 0x0F, 23, 
							chE, chE, chP, chP, SPACE, SPACE, DASH, DASH, DASH, DASH, SPACE, SPACE, DASH, DASH, DASH, DASH, SPACE, SPACE, DASH, DASH, DASH, DASH, NULL};
*/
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
// Dolby Configuration
const char Parameter210_Message[] = {0x00, 0x02, 0x10, 234, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_COMBO_BOX, 14, chC, cho, chn, chf, chi, chg, chu, chr, cha, cht, chi, cho, chn, NULL, 
							CHOICE_CONSTRAINT, 208, 24, 
							0x00, 0x00, 6, NO5, DOT, NO1, PLUS, NO2, NULL, 
							0x00, 0x01, 8, NO5, DOT, NO1, PLUS, NO1, PLUS, NO1, NULL,
							0x00, 0x02, 4, NO4, PLUS, NO4, NULL, 
							0x00, 0x03, 6, NO4, PLUS, NO2, PLUS, NO2, NULL,
							0x00, 0x04, 8, NO4, PLUS, NO2, PLUS, NO1, PLUS, NO1, NULL, 
							0x00, 0x05, 6, NO4, PLUS, NO4, chx, NO1, NULL,
							0x00, 0x06, 4, NO4, chx, NO2, NULL, 
							0x00, 0x07, 8, NO3, chx, NO2, PLUS, NO2, chx, NO1, NULL,
							0x00, 0x08, 8, NO2, chx, NO2, PLUS, NO4, chx, NO1, NULL, 
							0x00, 0x09, 6, NO2, PLUS, NO5, chx, NO1, NULL,
							0x00, 10, 4, NO8, chx, NO1, NULL, 
							0x00, 11, 4, NO5, DOT, NO1, NULL, 
							0x00, 12, 4, NO4, PLUS, NO2, NULL,
							0x00, 13, 6, NO4, PLUS, NO2, chx, NO1, NULL, 
							0x00, 14, 4, NO3, chx, NO2, NULL,
							0x00, 15, 8, NO2, chx, NO2, PLUS, NO2, chx, NO1, NULL, 
							0x00, 16, 6, NO2, PLUS, NO4, chx, NO1, NULL,
							0x00, 17, 4, NO5, chx, NO1, NULL, 
							0x00, 18, 2, NO4, NULL,
							0x00, 19, 4, NO2, PLUS, NO2, NULL, 
							0x00, 20, 6, NO2, PLUS, NO2, chx, NO1, NULL,
							0x00, 21, 4, NO4, chx, NO1, NULL, 
							0x00, 22, 4, NO7, DOT, NO1, NULL,
							0x00, 23, 11, NO7, DOT, NO1, SPACE, chS, chc, chr, che, che, chn, NULL, 
							};
*/
#define P210_ENTRIES 24
void MESSAGE_CREATOR_PARAMETER_210(void)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 0;
 char *p = "Configuration";
 
 int string_length_entries[P210_ENTRIES];
 int value[P210_ENTRIES];
 char *p_entries[P210_ENTRIES];
 
 string_length_parameter = strlen(p);
 
 p_entries[0] = "5.1+2";
 value[0] = 0;
 string_length_entries[0] = strlen(p_entries[0]);
 
 p_entries[1] = "5.1+1+1";
 value[1] = 1;
 string_length_entries[1] = strlen(p_entries[1]);
 
 p_entries[2] = "4+4";
 value[2] = 2;
 string_length_entries[2] = strlen(p_entries[2]);
 
 p_entries[3] = "4+2+2";
 value[3] = 3;
 string_length_entries[3] = strlen(p_entries[3]);
 
 p_entries[4] = "4+2+1+1";
 value[4] = 4;
 string_length_entries[4] = strlen(p_entries[4]);
 
 p_entries[5] = "4+4x1";
 value[5] = 5;
 string_length_entries[5] = strlen(p_entries[5]);
 
 p_entries[6] = "4x2";
 value[6] = 6;
 string_length_entries[6] = strlen(p_entries[6]);
 
 p_entries[7] = "3x2+2x1";
 value[7] = 7;
 string_length_entries[7] = strlen(p_entries[7]);
 
 p_entries[8] = "2x2+4x2";
 value[8] = 8;
 string_length_entries[8] = strlen(p_entries[8]);
 
 p_entries[9] = "2+5x1";
 value[9] = 9;
 string_length_entries[9] = strlen(p_entries[9]);
 
 p_entries[10] = "8x1";
 value[10] = 2;
 string_length_entries[10] = strlen(p_entries[10]);
 
 p_entries[11] = "5.1";
 value[11] = 11;
 string_length_entries[11] = strlen(p_entries[11]);
 
 p_entries[12] = "4+2";
 value[12] = 12;
 string_length_entries[12] = strlen(p_entries[12]);
 
 p_entries[13] = "4+2x1";
 value[13] = 13;
 string_length_entries[13] = strlen(p_entries[13]);
 
 p_entries[14] = "3x2";
 value[14] = 14;
 string_length_entries[14] = strlen(p_entries[14]);
 
 p_entries[15] = "2x2+2x1";
 value[15] = 15;
 string_length_entries[15] = strlen(p_entries[15]);
 
 p_entries[16] = "2+4x1";
 value[16] = 16;
 string_length_entries[16] = strlen(p_entries[16]);
 
 p_entries[17] = "5x1";
 value[17] = 17;
 string_length_entries[17] = strlen(p_entries[17]);
 
 p_entries[18] = "4";
 value[18] = 18;
 string_length_entries[18] = strlen(p_entries[18]);
 
 p_entries[19] = "2+2";
 value[19] = 19;
 string_length_entries[19] = strlen(p_entries[19]);
 
 p_entries[20] = "2+2x1";
 value[20] = 20;
 string_length_entries[20] = strlen(p_entries[20]);
 
 p_entries[21] = "4x1";
 value[21] = 21;
 string_length_entries[21] = strlen(p_entries[21]);
 
 p_entries[22] = "7.1";
 value[22] = 22;
 string_length_entries[22] = strlen(p_entries[22]);
 
 p_entries[23] = "7.1 Screen";
 value[23] = 23;
 string_length_entries[23] = strlen(p_entries[23]);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x02;
 *(Current_Message + 2) = 0x10;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_PARAM_TYPE;
 *(Current_Message + 6) = INT16_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_COMBO_BOX;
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
/**********************************************************************************
// Dolby Configuration
const char Parameter214_Message[] = {0x00, 0x02, 0x14, 36, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_COMBO_BOX, 11, chF, chr, cha, chm, che, SPACE, chR, cha, cht, che, NULL, 
							CHOICE_CONSTRAINT, 16, 2, 
							0x00, 0x00, 6, NO2, NO9, DOT, NO9, NO7, NULL, 
							0x00, 0x01, 3, NO3, NO0, NULL, 
							};
*/
#define P214_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_214(void)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 0;
 char *p = "Frame Rate";
 
 int string_length_entries[P214_ENTRIES];
 int value[P214_ENTRIES];
 char *p_entries[P214_ENTRIES];
 
 string_length_parameter = strlen(p);
 
 p_entries[0] = "29.97";
 value[0] = 0;
 string_length_entries[0] = strlen(p_entries[0]);
 
 p_entries[1] = "30";
 value[1] = 1;
 string_length_entries[1] = strlen(p_entries[1]);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x02;
 *(Current_Message + 2) = 0x14;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_PARAM_TYPE;
 *(Current_Message + 6) = INT16_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_COMBO_BOX;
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
// Dolby Configuration
const char Parameter215_Message[] = {0x00, 0x02, 0x15, 27, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_COMBO_BOX, 12, chR, che, chv, chi, chs, chi, cho, chn, SPACE, chi, chd, NULL, 
							RANGE_CONSTRAINT, 6, 0,0, 0x00, 15, 0,1 
							};

*/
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
 *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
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
// Dolby Configuration
const char Parameter216_Message[] = {0x00, 0x02, 0x16, 28, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_COMBO_BOX, 14, chO, chr, chi, chg, chi, chn, cha, cht, cho, chr, SPACE, chi, chd, NULL, 
							RANGE_CONSTRAINT, 6, 0,0, 0x00, 255, 0,1 
							};
							
*/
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
 *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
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
// Product ID 
const char Parameter51_Message[] = {0x00, 0x05, 0x1, 18, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_PAGE_TAB, 9, chR, cha, chw, SPACE, chD, cha, cht, cha, NULL, NULL_CONSTRAINT, 0};
*/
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
// Product ID 
const char Parameter52_Message[] = {0x00, 0x05, 0x2, 15, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_PAGE_TAB, 6, chP, chG, chM, SPACE, NO3, NULL, NULL_CONSTRAINT, 0};
*/
#define P52_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_52(void)
{
 int string_length, i = 0;
 char version_number = 2;
 char *p = "PGM 3";
 
 string_length = strlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x05;
 *(Current_Message + 2) = 0x02;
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
// Product ID 
const char Parameter53_Message[] = {0x00, 0x05, 0x3, 17, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_PAGE_TAB, 8, chD, cho, chl, chb, chy, SPACE, chE, NULL, NULL_CONSTRAINT, 0};
*/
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
// Product ID 
const char Parameter54_Message[] = {0x00, 0x05, 0x4, 15, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_PAGE_TAB, 6, chP, chG, chM, SPACE, NO1, NULL, NULL_CONSTRAINT, 0};
*/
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
// Product ID 
const char Parameter55_Message[] = {0x00, 0x05, 0x5, 15, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_PAGE_TAB, 6, chP, chG, chM, SPACE, NO2, NULL, NULL_CONSTRAINT, 0};
*/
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
// Product ID 
const char Parameter56_Message[] = {0x00, 0x05, 0x6, 15, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_PAGE_TAB, 6, chP, chG, chM, SPACE, NO2, NULL, NULL_CONSTRAINT, 0};
*/
#define P56_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_56(void)
{
 int string_length, i = 0;
 char version_number = 2;
 char *p = "PGM 3";
 
 string_length = strlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x05;
 *(Current_Message + 2) = 0x06;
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
/******************************************************************************
// Product ID 
const char Parameter57_Message[] = {0x00, 0x05, 0x7, 15, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_LINE_ONLY, 6, chP, chG, chM, SPACE, NO4, NULL, NULL_CONSTRAINT, 0};
*/
#define P57_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_57(void)
{
 int string_length, i = 0;
 char version_number = 2;
 char *p = "PGM 4";
 
 string_length = strlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x05;
 *(Current_Message + 2) = 0x07;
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
/*******************************************************************************/
#define P51_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_58(void)
{
 int string_length, i = 0;
 char version_number = 2;
 char *p = "PGM 3";
 
 string_length = strlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x05;
 *(Current_Message + 2) = 0x08;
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
/*******************************************************************************/
#define P51_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_59(void)
{
 int string_length, i = 0;
 char version_number = 2;
 char *p = "PGM 4";
 
 string_length = strlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x05;
 *(Current_Message + 2) = 0x09;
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

/*********************************************************************************
// DIALNORM
const char Parameter61_Message[] = {0x00, 0x06, 0x01, 26, 0x02, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_TEXTBOX, 11, chP, chr, cho, chg, chr, cha, chm, SPACE, chi, chd, NULL, 
							RANGE_CONSTRAINT, 6, 0,0, 0x0, 15, 0,1};

#define P61_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_61_71(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Program id";
 
 int string_length_entries[P61_ENTRIES];
 int value[P61_ENTRIES];
 char *p_entries[P61_ENTRIES];
 int lower, upper, step;
 
 string_length_parameter = strlen(p);
 
 lower = 0;
 upper = 7;
 step = 1;
  
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_PARAM_TYPE;
 *(Current_Message + 6) = INT16_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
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
/*******************************************************************************
// DIALNORM
const char Parameter62_Message[] = {0x00, 0x06, 0x02, 28, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_COMBO_BOX, 13, cha, chc, NO3, UNDERSCORE, chd, cha, cht, cha, chr, cha, cht, che, NULL, 
							RANGE_CONSTRAINT, 6, 0,0, 0x0, 15, 0,1};
*/
#define P62_ENTRIES 19
void MESSAGE_CREATOR_PARAMETER_62_72(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "ac3_datarate";
 
 char *p_entries[P62_ENTRIES];
 int string_length_entries;
 
 string_length_parameter = strlen(p);
 
 p_entries[0] = "32 kbps";
 p_entries[1] = "40 kbps";
 p_entries[2] = "48 kbps";
 p_entries[3] = "56 kbps";
 p_entries[4] = "64 kbps";
 p_entries[5] = "80 kbps";
 p_entries[6] = "96 kbps";
 p_entries[7] = "112 kbps";
 p_entries[8] = "128 kbps";
 p_entries[9] = "160 kbps";
 p_entries[10] = "192 kbps";
 p_entries[11] = "224 kbps";
 p_entries[12] = "256 kbps";
 p_entries[13] = "320 kbps";
 p_entries[14] = "384 kbps";
 p_entries[15] = "448 kbps";
 p_entries[16] = "512 kbps";
 p_entries[17] = "576 kbps";
 p_entries[18] = "640 kbps";
 //p_entries[19] = "Reserved";
 //p_entries[20] = "Not Specified";
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_PARAM_TYPE;
 *(Current_Message + 6) = INT16_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_COMBO_BOX;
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
/*******************************************************************************
// DIALNORM
const char Parameter63_Message[] = {0x00, 0x06, 0x03, 26, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_COMBO_BOX, 11, cha, chc, NO3, UNDERSCORE, cha, chc, chm, cho, chd, che, NULL, 
							RANGE_CONSTRAINT, 6, 0,0, 0x0, 7, 0,1};
*/
#define P63_ENTRIES 8
void MESSAGE_CREATOR_PARAMETER_63_73(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "ac3_acmode";
 
 char *p_entries[P62_ENTRIES];
 int string_length_entries;
 
 string_length_parameter = strlen(p);
 
 p_entries[0] = "N/A";
 p_entries[1] = "1/0";
 p_entries[2] = "2/0";
 p_entries[3] = "3/0";
 p_entries[4] = "2/1";
 p_entries[5] = "3/1";
 p_entries[6] = "2/2";
 p_entries[7] = "3/2";
  
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_PARAM_TYPE;
 *(Current_Message + 6) = INT16_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_COMBO_BOX;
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
/*******************************************************************************
// DIALNORM
const char Parameter64_Message[] = {0x00, 0x06, 0x04, 27, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_COMBO_BOX, 12, cha, chc, NO3, UNDERSCORE, chd, chs, chu, chr, chm, cho, chd, NULL, 
							RANGE_CONSTRAINT, 6, 0,0, 0x0, 7, 0,1};
#define P64_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_64_74(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "ac3_dsurmod";
 
 int string_length_entries[P64_ENTRIES];
 int value[P64_ENTRIES];
 char *p_entries[P64_ENTRIES];
 int lower, upper, step;
 
 string_length_parameter = strlen(p);
 
 lower = 0;
 upper = 3;
 step = 1;
  
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_PARAM_TYPE;
 *(Current_Message + 6) = INT16_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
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
// DIALNORM
const char Parameter65_Message[] = {0x00, 0x06, 0x05, 25, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_COMBO_BOX, 10, cha, chc, NO3, UNDERSCORE, chl, chf, che, cho, chn, NULL, 
							RANGE_CONSTRAINT, 6, 0,0, 0x0, 7, 0,1};
							*/
#define P65_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_65_75(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "ac3_lfeon";
 
 char *p_entries[P65_ENTRIES];
 int string_length_entries;
 
 string_length_parameter = strlen(p);
 
 p_entries[0] = "OFF";
 p_entries[1] = "ON";
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_PARAM_TYPE;
 *(Current_Message + 6) = INT16_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_COMBO_BOX;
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
/********************************************************************************							
// DIALNORM
const char Parameter66_Message[] = {0x00, 0x06, 0x06, 28, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_COMBO_BOX, 13, cha, chc, NO3, UNDERSCORE, chm, chi, chx, chl, che, chv, che, chl, NULL, 
							RANGE_CONSTRAINT, 6, 0,0, 0x0, 7, 0,1};*/
#define P66_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_66_76(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "ac3_mixlevel";
 
 int string_length_entries[P66_ENTRIES];
 int value[P66_ENTRIES];
 char *p_entries[P66_ENTRIES];
 int lower, upper, step;
 
 string_length_parameter = strlen(p);
 
 lower = 0;
 upper = 31;
 step = 1;
  
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_PARAM_TYPE;
 *(Current_Message + 6) = INT16_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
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
/*******************************************************************************						
// DIALNORM
const char Parameter67_Message[] = {0x00, 0x06, 0x07, 28, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_COMBO_BOX, 13, cha, chc, NO3, UNDERSCORE, chr, cho, cho, chm, cht, chy, chp, che, NULL, 
							RANGE_CONSTRAINT, 6, 0,0, 0x0, 7, 0,1};*/
#define P67_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_67_77(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "ac3_roomtype";
 
 int string_length_entries[P67_ENTRIES];
 int value[P67_ENTRIES];
 char *p_entries[P67_ENTRIES];
 int lower, upper, step;
 
 string_length_parameter = strlen(p);
 
 lower = 0;
 upper = 1;
 step = 1;
  
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_PARAM_TYPE;
 *(Current_Message + 6) = INT16_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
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
/*********************************************************************************							
// DIALNORM
const char Parameter611_Message[] = {0x00, 0x06, 0x11, 28, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_COMBO_BOX, 13, cha, chc, NO3, UNDERSCORE, chd, chi, cha, chl, chn, cho, chr, chm, NULL, 
							RANGE_CONSTRAINT, 6, 0,0, 0x0, 31, 0,1};*/
#define P611_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_611_711(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "ac3_dialnorm";
 
 int string_length_entries[P611_ENTRIES];
 int value[P611_ENTRIES];
 char *p_entries[P611_ENTRIES];
 int lower, upper, step;
 
 string_length_parameter = strlen(p);
 
 lower = 1;
 upper = 31;
 step = 1;
  
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_PARAM_TYPE;
 *(Current_Message + 6) = INT16_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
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
// Center Downmix
const char Parameter612_Message[] = {0x00, 0x06, 0x12, 35, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_COMBO_BOX, 9, cha, chc, NO3, UNDERSCORE, chc, chl, che, chv, NULL, 
							CHOICE_CONSTRAINT, 17, 2, 
							0x00, 0x00, 5, DASH, NO3, chd, chB, NULL,
							0x00, 0x01, 5, DASH, NO6, chd, chB, NULL,
							};*/
#define P612_ENTRIES 4
void MESSAGE_CREATOR_PARAMETER_612_712(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 0;
 char *p = "ac3_clev";
 
 char *p_entries[P612_ENTRIES];
 int string_length_entries;
 
 string_length_parameter = strlen(p);
 
 p_entries[0] = "-3.0 dB";
 p_entries[1] = "-4.5 dB";
 p_entries[2] = "-6.0 dB";
 p_entries[3] = "Reserved";
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_PARAM_TYPE;
 *(Current_Message + 6) = INT16_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_COMBO_BOX;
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
/******************************************************************************
							
// Surround Downmix
const char Parameter613_Message[] = {0x00, 0x06, 0x13, 35, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_COMBO_BOX, 9, cha, chc, NO3, UNDERSCORE, chs, chl, che, chv, NULL, 
							CHOICE_CONSTRAINT, 17, 2, 
							0x00, 0x00, 5, DASH, NO3, chd, chB, NULL,
							0x00, 0x01, 5, DASH, NO6, chd, chB, NULL,
							};*/
#define P613_ENTRIES 4
void MESSAGE_CREATOR_PARAMETER_613_713(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 0;
 char *p = "ac3_slev";
 
 char *p_entries[P613_ENTRIES];
 int string_length_entries;
 
 string_length_parameter = strlen(p);
 
 p_entries[0] = "-3.0 dB";
 p_entries[1] = "-6.0 dB";
 p_entries[2] = "0 dB";
 p_entries[3] = "Reserved";

 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_PARAM_TYPE;
 *(Current_Message + 6) = INT16_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_COMBO_BOX;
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
 while (j < P613_ENTRIES){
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
							
/******************************************************************************
// Surround Downmix
const char Parameter614_Message[] = {0x00, 0x06, 0x14, 29, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_COMBO_BOX, 14, cha, chc, NO3, UNDERSCORE, chc, cho, chp, chy, chr, chi, chg, chh, cht, NULL, 
							RANGE_CONSTRAINT, 6, 0,0, 0x0, 7, 0,1};*/
							
#define P614_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_614_714(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "ac3_copyrightb";
 
 int string_length_entries[P614_ENTRIES];
 int value[P614_ENTRIES];
 char *p_entries[P614_ENTRIES];
 int lower, upper, step;
 
 string_length_parameter = strlen(p);
 
 lower = 0;
 upper = 1;
 step = 1;
  
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_PARAM_TYPE;
 *(Current_Message + 6) = INT16_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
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
// Product ID 
const char Parameter615_Message[] = {0x00, 0x06, 0x15, 15, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_LINE_ONLY, 5, chL, chI, chN, chE, NULL, NULL_CONSTRAINT, 0};
							*/
#define P615_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_615_715(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Line";
 
// int string_length_entries[P615_ENTRIES];
// int value[P615_ENTRIES];
// char *p_entries[P615_ENTRIES];
// int lower, upper, step;
 
 string_length_parameter = strlen(p);
 
// lower = 0;
// upper = 15;
// step = 1;
  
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
// Surround Downmix
const char Parameter616_Message[] = {0x00, 0x06, 0x16, 34, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_COMBO_BOX, 19, chE, chx, cht, che, chn, chd, che, chd, SPACE, chb, chi, cht, chs, cht, chr, che, cha, chm, NULL, 
							RANGE_CONSTRAINT, 6, 0,0, 0x0, 7, 0,1};

							*/
#define P616_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_616_716(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char *p = "Extended Bitstream";
 
 char *p_entries[P616_ENTRIES];
 int string_length_entries;
 
 string_length_parameter = strlen(p);
 
 p_entries[0] = "OFF";
 p_entries[1] = "ON";
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_PARAM_TYPE;
 *(Current_Message + 6) = INT16_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_COMBO_BOX;
 *(Current_Message + 10) = string_length_parameter + 1;
 i = 0;
 while (i < string_length_parameter){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length_parameter) = NULL;
 *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
 *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
 *(Current_Message + 11 + string_length_parameter + 3) = P616_ENTRIES;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 while (j < P616_ENTRIES){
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
/******************************************************************************
// Surround Downmix
const char Parameter617_Message[] = {0x00, 0x06, 0x17, 32, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_COMBO_BOX, 17, chP, chr, che, chf, che, chr, chr, che, chd, SPACE, chd, cho, chw, chn, chm, chi, chx, NULL, 
							RANGE_CONSTRAINT, 6, 0,0, 0x0, 7, 0,1};*/
#define P617_ENTRIES 4
void MESSAGE_CREATOR_PARAMETER_617_717(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 0;
 char *p = "Preferred Downmix";
 
 char *p_entries[P617_ENTRIES];
 int string_length_entries;
 
 string_length_parameter = strlen(p);
 
 p_entries[0] = "Not Indicated";
 p_entries[1] = "Lt/Rt Downmix";
 p_entries[2] = "Lo/Ro Downmix";
 p_entries[3] = "Reserved";
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_PARAM_TYPE;
 *(Current_Message + 6) = INT16_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_COMBO_BOX;
 *(Current_Message + 10) = string_length_parameter + 1;
 i = 0;
 while (i < string_length_parameter){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length_parameter) = NULL;
 *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
 *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
 *(Current_Message + 11 + string_length_parameter + 3) = P617_ENTRIES;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 while (j < P617_ENTRIES){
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
/******************************************************************************						
							
							
// DIALNORM
const char Parameter618_Message[] = {0x00, 0x06, 0x18, 36, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_COMBO_BOX, 21, chL, cht, F_SLASH, chR, cht, SPACE, chC, che, chn, cht, che, chr, SPACE, chD, cho, chw, chn, chm, chi, chx, NULL, 
							RANGE_CONSTRAINT, 6, 0,0, 0x0, 31, 0,1};*/
#define P618_ENTRIES 8
void MESSAGE_CREATOR_PARAMETER_618_718(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 0;
 char *p = "Lt/Rt Center Downmix Level";
 
 char *p_entries[P618_ENTRIES];
 int string_length_entries;
 
 string_length_parameter = strlen(p);
 
 p_entries[0] = "+3.0 dB";
 p_entries[1] = "+1.5 dB";
 p_entries[2] = "0.0 dB";
 p_entries[3] = "-1.5 dB";
 p_entries[4] = "-3.0 dB";
 p_entries[5] = "-4.5 dB";
 p_entries[6] = "-6.0 dB";
 p_entries[7] = "-inf dB";
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_PARAM_TYPE;
 *(Current_Message + 6) = INT16_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_COMBO_BOX;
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

/******************************************************************************					

// Center Downmix
const char Parameter619_Message[] = {0x00, 0x06, 0x19, 49, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_COMBO_BOX, 23, chL, cht, F_SLASH, chR, cht, SPACE, chS, chu, chr, chr, cho, chu, chn, chd, SPACE, chD, cho, chw, chn, chm, chi, chx, NULL, 
							CHOICE_CONSTRAINT, 17, 2, 
							0x00, 0x00, 5, DASH, NO3, chd, chB, NULL,
							0x00, 0x01, 5, DASH, NO6, chd, chB, NULL,
							};*/
#define P619_ENTRIES 8
void MESSAGE_CREATOR_PARAMETER_619_719(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 0;
 char *p = "Lt/Rt Surround Downmix Level";
 
 char *p_entries[P619_ENTRIES];
 int string_length_entries;
 
 string_length_parameter = strlen(p);
 
 p_entries[0] = "+3.0 dB";
 p_entries[1] = "+1.5 dB";
 p_entries[2] = "0.0 dB";
 p_entries[3] = "-1.5 dB";
 p_entries[4] = "-3.0 dB";
 p_entries[5] = "-4.5 dB";
 p_entries[6] = "-6.0 dB";
 p_entries[7] = "-inf dB";
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_PARAM_TYPE;
 *(Current_Message + 6) = INT16_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_COMBO_BOX;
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
							
/******************************************************************************						
							
// DIALNORM
const char Parameter61A_Message[] = {0x00, 0x06, 0x1A, 36, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_COMBO_BOX, 21, chL, cho, F_SLASH, chR, cho, SPACE, chC, che, chn, cht, che, chr, SPACE, chD, cho, chw, chn, chm, chi, chx, NULL, 
							RANGE_CONSTRAINT, 6, 0,0, 0x0, 31, 0,1};*/
#define P61A_ENTRIES 8
void MESSAGE_CREATOR_PARAMETER_61A_71A(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 0;
 char *p = "Lo/Ro Center Downmix Level";
 
 char *p_entries[P61A_ENTRIES];
 int string_length_entries;
 
 string_length_parameter = strlen(p);
 
 p_entries[0] = "+3.0 dB";
 p_entries[1] = "+1.5 dB";
 p_entries[2] = "0.0 dB";
 p_entries[3] = "-1.5 dB";
 p_entries[4] = "-3.0 dB";
 p_entries[5] = "-4.5 dB";
 p_entries[6] = "-6.0 dB";
 p_entries[7] = "-inf dB";
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_PARAM_TYPE;
 *(Current_Message + 6) = INT16_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_COMBO_BOX;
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
							
/******************************************************************************						

// Center Downmix
const char Parameter61B_Message[] = {0x00, 0x06, 0x1B, 49, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_COMBO_BOX, 23, chL, cho, F_SLASH, chR, cho, SPACE, chS, chu, chr, chr, cho, chu, chn, chd, SPACE, chD, cho, chw, chn, chm, chi, chx, NULL, 
							CHOICE_CONSTRAINT, 17, 2, 
							0x00, 0x00, 5, DASH, NO3, chd, chB, NULL,
							0x00, 0x01, 5, DASH, NO6, chd, chB, NULL,
							};*/
#define P61B_ENTRIES 8
void MESSAGE_CREATOR_PARAMETER_61B_71B(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 0;
 char *p = "Lo/Ro Surround Downmix Level";
 
 char *p_entries[P61B_ENTRIES];
 int string_length_entries;
 
 string_length_parameter = strlen(p);
 
 p_entries[0] = "+3.0 dB";
 p_entries[1] = "+1.5 dB";
 p_entries[2] = "0.0 dB";
 p_entries[3] = "-1.5 dB";
 p_entries[4] = "-3.0 dB";
 p_entries[5] = "-4.5 dB";
 p_entries[6] = "-6.0 dB";
 p_entries[7] = "-inf dB";
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_PARAM_TYPE;
 *(Current_Message + 6) = INT16_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 *(Current_Message + 9) = WIDGET_COMBO_BOX;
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
							
/******************************************************************************					
const char MenuName_Message[] = {0x00, 0x00, 0x00, 10, chC, cha, chr, chd, SPACE, chI, chn, chf, cho, NULL};*/
void MESSAGE_CREATOR_MENU_NAME1(void)
{
 int string_length, i = 0;
 char *p = "Card Info";
 
 string_length = strlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x00;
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
const char MenuName0_Message[] = {0x00, 0x00, 0x01, 14, chI, chn, chp, chu, cht, SPACE, chS, chi, chg, chn, cha, chl, chs, NULL};*/
void MESSAGE_CREATOR_MENU_NAME2(void)
{
 int string_length, i = 0;
 char *p = "Input Signal";
 
 string_length = strlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x00;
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
void MESSAGE_CREATOR_MENU_NAME3(void)
{
 int string_length, i = 0;
 char *p = "Metadata";
 
 string_length = strlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x00;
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
const char MenuSet_Message[] = {0x00, 0x00, 0x00, 7, chS, cht, cha, cht, chu, chs, NULL};*/
void MESSAGE_CREATOR_MENU_SET1(void)
{
 int string_length, i = 0;
 char *p = "Status";
 
 string_length = strlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x00;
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
const char MenuSet1_Message[] = {0x00, 0x01, 0x00, 8, chC, cho, chn, cht, chr, cho, chl, NULL};*/
void MESSAGE_CREATOR_MENU_SET2(void)
{
 int string_length, i = 0;
 char *p = "Control";
 
 string_length = strlen(p);
 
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
const char Parameter41_Message[] = {0x00, 0x04, 0x01, 20, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x02, WIDGET_TEXT_DISPLAY, 11, chR, cha, chw, SPACE, chD, cha, cht, cha, SPACE, NO1, NULL, NULL_CONSTRAINT, 0};
*/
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
const char Parameter41_Message[] = {0x00, 0x04, 0x01, 20, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x02, WIDGET_TEXT_DISPLAY, 11, chR, cha, chw, SPACE, chD, cha, cht, cha, SPACE, NO1, NULL, NULL_CONSTRAINT, 0};
*/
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
/******************************************************************************/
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
/******************************************************************************/

							