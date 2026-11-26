// Dashboard.c
#include <ioCAN128v.h>
#include <macros.h>
#include "common.h"
#include "CANmsg.h"
#include "common.h"
#include "paramdef.h"
#include "OpenGear.h"
#include "CAN.h"

char Current_Message[260];
unsigned char create_message = YES;
MultiFrameMessage Current_Message_Parameter;

unsigned char dashboard_enabled = YES;
void SAVE_INFORMATION_EEPROM(void);
void RESTORE_INFORMATION_EEPROM(void);

const char MenuName_Message[] = {0x00, 0x00, 0x00, 10, chC, cha, chr, chd, SPACE, chI, chn, chf, cho, NULL}; 
const char MenuName1_Message[] = {0x00, 0x01, 0x00, 14, chC, cha, chr, chd, SPACE, chS, che, cht, cht, chi, chn, chg, chs, NULL}; 
const char MenuName0_Message[] = {0x00, 0x00, 0x01, 12, chC, cha, chr, chd, SPACE, chS, cht, cha, cht, chu, chs, NULL};

const char Menu1OID_Message[] = {0x00, 0x00, 0x01, 11, 0x02, 0x04, 0x02, 0x01, 0x02, 0x02, 0x02, 0x03, 0x02, 0x05, 0x02, 0x06, 0x02, 0x07, 0x02, 0x08, 0x02, 0x09, 0x02, 0x0A, 0x02, 0x0B};
//const char Menu2OID_Message[] = {0x00, 0x01, 0x00, 5, 3,2, 3,3, 0x03, 0x0D, 0x03, 0x0E, 0x03, 0x0C}; 
//const char Menu3OID_Message[] = {0x00, 0x01, 0x00, 4, 3,2, 3,3, 0x03, 0x0D, 0x03, 0x0E}; 

//const char Menu4OID_Message[] = {0x00, 0x01, 0x01, 3, 0x03, 0x03, 0x03, 0x06, 0x03, 0x07}; 
#ifndef DEBUG
const char Menu2OID_Message[] = {0x00, 0x01, 0x00, 6, 3,2, 3,3, 3,1, 0x03, 0x0D, 0x03, 0x0E, 0x03, 0x0C}; 
const char Menu3OID_Message[] = {0x00, 0x01, 0x00, 5, 3,2, 3,3, 3,1, 0x03, 0x0D, 0x03, 0x0E}; 
#endif
#ifdef DEBUG
const char Menu2OID_Message[] = {0x00, 0x01, 0x00, 7, 3,2, 3,3, 3,1, 0x03, 0x0D, 0x03, 0x0E, 0x03, 0x0C, 3,6}; 
const char Menu3OID_Message[] = {0x00, 0x01, 0x00, 6, 3,2, 3,3, 3,1, 0x03, 0x0D, 0x03, 0x0E, 3,6}; 
#endif
unsigned char menu_change;

const char MenuSet_Message[] = {0x00, 0x00, 0x00, 7, chS, cht, cha, cht, chu, chs, NULL};
const char MenuSet1_Message[] = {0x00, 0x01, 0x00, 8, chC, cho, chn, cht, chr, cho, chl, NULL};

const char ParamOIDS_Message[] = {0x00, 0x00, 0x00, 15, 2,4, 2, 0x0b, 0x01, 0x05, 0x01, 0x07, 0x01, 0x0B,
							0x01, 0x02, 0x02, 0x02, 0x03, 0x0C, 
							0x03, 0x0D, 0x03, 0x0E, 0x01, 0x04, 2,3, 3,3, 3, 6, 3,2, 3,1, }; 
							
const char ParamName_Message[] = {0x00, 0x01, 0x07, 14, 
	 					 chD, cho, chl, chb, chy, SPACE,
						 chD, che, chc, cho, chd, che, chr, NULL};
						 
#ifdef WARD_BECK
const char ParamManuName_Message[] = {0x00, 0x01, 0x02, 18, chW, cha, chr, chd, DASH, chB, che, chc, chk, 
	 						   SPACE, chS, chy, chs, cht, che, chm, chs, NULL};
const char Menu0OID_Message[] = {0x00, 0x00, 0x00, 5, 0x01, 0x05, 0x01, 0x07, 0x01, 0x02, 0x01, 0x0B, 0x01, 0x04}; 
const char ParamProductName_Message[] = {0x00, 0x01, 0x05, 7, chD, NO6, NO2, NO0, NO7, chA, NULL};
#endif

#ifdef ROSS_VIDEO
const char ParamManuName_Message[] = {0x00, 0x01, 0x02, 15, chR, cho, chs, chs, SPACE, chV, chi, chd, che, cho, SPACE, chL, cht, chd, NULL};
const char Menu0OID_Message[] = {0x00, 0x00, 0x00, 4, 0x01, 0x05, 0x01, 0x07, 0x01, 0x02, 0x01, 0x0B};
const char ParamProductName_Message[] = {0x00, 0x01, 0x05, 9, chD, chE, chD, DASH, NO8, NO4, NO2, NO0, NULL};
#endif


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
							
#ifdef AES2_AVAILABLE
//SIGNAL STATUS
const char Parameter24A_Message[] = {0x00, 0x02, 0x04, 238, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_COMBO_BOX, 12, chC, cha, chr, chd, SPACE, chS, cht, cha, cht, chu, chs, NULL,
							ALARM_TABLE, 218, 8, 
							0x00, 0x00, 3, chO, chK, NULL, 
							0x01, 0x02, 18, chN, cho, SPACE, chA, chE, chS, SPACE, chA, chu, chd, chi, cho, SPACE, chL, cho, chc, chk, NULL,
							0x02, 0x02, 21, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO1, SPACE, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
							0x03, 0x01, 21, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO2, SPACE, chU, chn, chl, cho, chc, chk, che, chd, NULL,
							0x04, 0x01, 30, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO2, SPACE, chi, chs, SPACE, cha, SPACE, chD, cho, chl, chb, chy, SPACE, chS, chi, chg, chn, cha, chl, NULL, 
							0x05, 0x01, 34, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO1, SPACE, chi, chs, SPACE, chn, cho, cht, SPACE, cha, SPACE, chD, cho, chl, chb, chy, SPACE, chS, chi, chg, chn, cha, chl, NULL,
							0x06, 0x01, 34, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO2, SPACE, chi, chs, SPACE, chn, cho, cht, SPACE, cha, SPACE, chD, cho, chl, chb, chy, SPACE, chS, chi, chg, chn, cha, chl, NULL,
							0x07, 0x01, 32, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, chi, chs, SPACE, chg, chr, che, cha, cht, che, chr, SPACE, cht, chh, cha, chn, SPACE, NO4, NO8, chk, chH, chz, NULL,
							};

const char Parameter24B_Message[] = {0x00, 0x02, 0x04, 102, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_COMBO_BOX, 14, chS, chi, chg, chn, cha, chl, SPACE, chS, cht, cha, cht, chu, chs, NULL,
							ALARM_TABLE, 80, 4, 
							0x00, 0x00, 3, chO, chK, NULL, 
							0x01, 0x02, 18, chN, cho, SPACE, chA, chE, chS, SPACE, chA, chu, chd, chi, cho, SPACE, chL, cho, chc, chk, NULL,
							};
							
							

// AES1
const char Parameter22A_Message[] = {0x00, 0x02, 0x02, 89, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_COMBO_BOX, 17, chM, cha, chi, chn, SPACE, chA, chu, chd, chi, cho, SPACE, chI, chn, chp, chu, cht, NULL, 
							CHOICE_CONSTRAINT, 65, 4, 
							0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
							0x00, 0x01, 11, chL, cho, chc, chk, che, chd, DASH, chP, chC, chM, NULL, 
							0x00, 0x03, 15, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chE, NULL,
							0x00, 0x02, 17, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chA, chC, NO3, NULL,
							};
const char Parameter22B_Message[] = {0x00, 0x02, 0x02, 84, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_COMBO_BOX, 12, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO1, NULL, 
							CHOICE_CONSTRAINT, 65, 4, 
							0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
							0x00, 0x01, 11, chL, cho, chc, chk, che, chd, DASH, chP, chC, chM, NULL, 
							0x00, 0x03, 15, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chE, NULL,
							0x00, 0x02, 17, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chA, chC, NO3, NULL,
							};

							
#endif
#ifndef AES2_AVAILABLE
// SIGNAL STATUS
const char Parameter24A_Message[] = {0x00, 0x02, 0x04, 85, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_COMBO_BOX, 14, chS, chi, chg, chn, cha, chl, SPACE, chS, cht, cha, cht, chu, chs, NULL,
							ALARM_TABLE, 61, 4, 
							0x00, 0x00, 3, chO, chK, NULL, 
							0x01, 0x02, 13, chN, cho, SPACE, chS, chD, chI, SPACE, chI, chn, chp, chu, cht, NULL,
							0x02, 0x02, 18, chN, cho, SPACE, chA, chE, chS, SPACE, chA, chu, chd, chi, cho, SPACE, chL, cho, chc ,chk, NULL, 
							0x03, 0x01, 14, chA, chE, chS, NO2, SPACE, chU, chn, chl, cho, chc, chk, che, chd, NULL,
							};

const char Parameter24B_Message[] = {0x00, 0x02, 0x04, 94, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_COMBO_BOX, 14, chS, chi, chg, chn, cha, chl, SPACE, chS, cht, cha, cht, chu, chs, NULL,
							ALARM_TABLE, 72, 4, 
							0x00, 0x00, 3, chO, chK, NULL, 
							0x01, 0x02, 18, chN, cho, SPACE, chA, chE, chS, SPACE, chA, chu, chd, chi, cho, SPACE, chL, cho, chc, chk, NULL,
							0x02, 0x00, 19, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO2, SPACE, chA, chc, cht, chi, chv, che, NULL, 
							0x03, 0x00, 19, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO1, SPACE, chA, chc, cht, chi, chv, che, NULL,
							};
							
// AES1
/*const char Parameter22_Message[] = {0x00, 0x02, 0x02, 82, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_COMBO_BOX, 10, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, NULL, 
							CHOICE_CONSTRAINT, 65, 4, 
							0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
							0x00, 0x01, 11, chL, cho, chc, chk, che, chd, DASH, chP, chC, chM, NULL, 
							0x00, 0x03, 15, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chE, NULL,
							0x00, 0x02, 17, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chA, chC, NO3, NULL,
							};*/
const char Parameter22B_Message[] = {0x00, 0x02, 0x02, 84, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_COMBO_BOX, 12, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO1, NULL, 
							CHOICE_CONSTRAINT, 65, 4, 
							0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
							0x00, 0x01, 11, chL, cho, chc, chk, che, chd, DASH, chP, chC, chM, NULL, 
							0x00, 0x03, 15, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chE, NULL,
							0x00, 0x02, 17, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chA, chC, NO3, NULL,
							};
const char Parameter22A_Message[] = {0x00, 0x02, 0x02, 89, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_COMBO_BOX, 17, chM, cha, chi, chn, SPACE, chA, chu, chd, chi, cho, SPACE, chI, chn, chp, chu, cht, NULL, 
							CHOICE_CONSTRAINT, 65, 4, 
							0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
							0x00, 0x01, 11, chL, cho, chc, chk, che, chd, DASH, chP, chC, chM, NULL, 
							0x00, 0x03, 15, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chE, NULL,
							0x00, 0x02, 17, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chA, chC, NO3, NULL,
							};
							
							
#endif
unsigned char descriptor_change3;

// AES2 
const char Parameter23A_Message[] = {0x00, 0x02, 0x03, 62, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_COMBO_BOX, 12, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO2, NULL, 
							CHOICE_CONSTRAINT, 43, 4, 
							0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
							0x00, 0x01, 7, chL, cho, chc, chk, che, chd, NULL, 
							0x00, 0x03, 7, chL, cho, chc, chk, che, chd, NULL,
							0x00, 0x02, 7, chL, cho, chc, chk, che, chd, NULL,
							};
const char Parameter23B_Message[] = {0x00, 0x02, 0x03, 91, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_COMBO_BOX, 12, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO2, NULL, 
							CHOICE_CONSTRAINT, 72, 5, 
							0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
							0x00, 0x01, 11, chL, cho, chc, chk, che, chd, DASH, chP, chC, chM, NULL, 
							0x00, 0x03, 15, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chE, NULL,
							0x00, 0x02, 17, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chA, chC, NO3, NULL,
							0x00, 0x04, 4, chN, F_SLASH, chA, NULL, 
							};
							
// DOLBY DECODER INSTALLED
const char Parameter2B_Message[] = {0x00, 0x02, 0x0B, 83, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_COMBO_BOX, 14, chD, cho, chl, chb, chy, SPACE, chD, che, chc, cho, chd, che, chr, NULL, 
							ALARM_TABLE, 60, 4, 
							0x00, 0x00, 3, chO, chK, NULL,
							0x01, 0x02, 6, chE, chr, chr, cho, chr, NULL, 
							0x02, 0x00, 19, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO1, SPACE, chA, chc, cht, chi, chv, che, NULL, 
							0x03, 0x00, 19, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO2, SPACE, chA, chc, cht, chi, chv, che, NULL,
							};
//READ-WRITE OIDS
// AUTO SWAP 
const char Parameter31_Message[] = {0x00, 0x03, 0x01, 43, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x00, WIDGET_COMBO_BOX, 10, chA, chu, cht, cho, SPACE, chS, chw, cha, chp, NULL,
							CHOICE_CONSTRAINT, 24, 2, 
							0x00, 0x00, 9, chD, chi, chs, cha, chb, chl, che, chd, NULL,
							0x00, 0x01, 8, chE, chn, cha, chb, chl, che, chd, NULL, 
							};

unsigned char auto_swap, pauto_swap, descriptor_change;
// MODE 
const char Parameter32_Message[] = {0x00, 0x03, 0x02, 214, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x00, WIDGET_COMBO_BOX, 13, chP, chr ,cho, chg, chr, cha, chm, SPACE, chM, cho, chd, che, NULL,
							CHOICE_CONSTRAINT, 192, 4, 
							0x00, 0x02, 36, chS, chi, chn, chg, chl, che, SPACE, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, 
								  			SPACE, OPEN_BRACKET, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, 
											SPACE, NO1, SPACE, cho, chn, chl, chy, CLOSED_BRACKET, NULL, 
							
							0x00, 0x00, 64, chS, chi, chn, chg, chl, che, SPACE, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, 
								  		    chw, F_SLASH, SPACE, chS, chR, chC, SPACE, OPEN_BRACKET,
								  			chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO1, SPACE, chD, cho, chl, chb, chy, F_SLASH,
											chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO2, SPACE, chS, chR, chC, SPACE, chR, che, chf, CLOSED_BRACKET,
											NULL,
											
							0x00, 0x03, 51, chD, chu, cha, chl, SPACE, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, OPEN_BRACKET,
								  			chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO1, SPACE, chD, cho, chl, chb, chy, F_SLASH,
											chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO2, SPACE, chP, chC, chM, CLOSED_BRACKET,
											NULL, 
							
							0x00, 0x01, 28, chD, chu, cha, chl, SPACE, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, chw, F_SLASH,
								  			SPACE, chA, chu, cht, cho, SPACE, chS, chw, cha, chp, NULL, 
							
							
							};

unsigned char mode=MODE1, pmode;

/*// Main Audio Selector
const char Parameter32_Message[] = {0x00, 0x03, 0x02, 87, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x00, WIDGET_RADIO_HORIZONTAL, 17, chM, cha, chi, chn, SPACE, chA, chu, chd, chi, cho, SPACE, chI, chn, chp, chu, cht, NULL, 
							CHOICE_CONSTRAINT, 61,	2, 
							0x00, 0x00, 12, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO1, NULL, 
							0x00, 0x01, 12, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO2, NULL,
							0x00, 0x02, 12, chF, chr, cha, chm, che, SPACE, chR, che, chf, SPACE, NO1, NULL,
							0x00, 0x03, 12, chF, chr, cha, chm, che, SPACE, chR, che, chf, SPACE, NO2, NULL,
							};*/

unsigned char main_audio_sel = AES1, pmain_audio_sel;

// Reference Selector
const char Parameter33A_Message[] = {0x00, 0x03, 0x03, 97, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x00, WIDGET_RADIO_HORIZONTAL, 19, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO2, SPACE, chS, cho, chu, chr, chc, che, NULL, 
							CHOICE_CONSTRAINT, 69,	3, 
							0x00, 0x01, 20, chR, che, cha, chr, SPACE, chM, cho, chd, chu, chl, che, SPACE, chI, chn, chp, chu, cht, SPACE, NO2, NULL,
							0x00, 0x02, 12, chF, chr, cha, chm, che, SPACE, chR, che, chf, SPACE, NO1, NULL,
							0x00, 0x03, 12, chF, chr, cha, chm, che, SPACE, chR, che, chf, SPACE, NO2, NULL,
							0x00, 0x00, 12, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO1, NULL, 
							};

const char Parameter33B_Message[] = {0x00, 0x03, 0x03, 86, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_RADIO_HORIZONTAL, 16, chS, che, chc, cho, chn, chd, cha, chr, chy, SPACE, chI, chn, chp, chu, cht, NULL, 
							CHOICE_CONSTRAINT, 61,	2, 
							0x00, 0x00, 12, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO1, NULL, 
							0x00, 0x01, 12, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO2, NULL,
							0x00, 0x02, 12, chF, chr, cha, chm, che, SPACE, chR, che, chf, SPACE, NO1, NULL,
							0x00, 0x03, 12, chF, chr, cha, chm, che, SPACE, chR, che, chf, SPACE, NO2, NULL,
							};

unsigned char reference_sel = REF2, preference_sel;
unsigned char descriptor_change2;
							
// SET AND SAVE 
const char Parameter3C_Message[] = {0x00, 0x03, 0x0C, 23, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x00, WIDGET_RADIO_HORIZONTAL, 9, chS, che, cht, cht, chi, chn, chg, chs,
							NULL, CHOICE_CONSTRAINT, 9, 1, 
							0x00, 0x00, 5, chS, cha, chv, che, NULL};
												
// DIALNORM ENABLED
const char Parameter3D_Message[] = {0x00, 0x03, 0x0D, 32, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x00, WIDGET_RADIO_HORIZONTAL, 9, chD, chi, cha, chl, chn, cho, chr, chm, NULL, CHOICE_CONSTRAINT, 24,	2, 
							0x00, 0x00, 9, chD, chi, chs, cha, chb, chl, che, chd, NULL, 
							0x00, 0x01, 8, chE, chn, cha, chb, chl, che, chd, NULL};

// TYPE OF DOWNMIX
const char Parameter3E_Message[] = {0x00, 0x03, 0x0E, 29, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x00, WIDGET_RADIO_HORIZONTAL, 13, chD, cho, chw, chn, chm, chi, chx, SPACE, chT, chy, chp, che, NULL, 
							CHOICE_CONSTRAINT, 17,	2, 
							0x00, 0x00, 5, chL, cht, chR, cht, NULL, 
							0x00, 0x01, 5, chL, cho, chR, cho, NULL};

// AD RESULT 
const char Parameter36_Message[] = {0x00, 3, 6, 25, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_COMBO_BOX, 10, chA, chD, SPACE, chR, che, chs, chu, chl, cht, NULL, 
							RANGE_CONSTRAINT, 6, 0,0, 0x03, 0xff, 0,1};

unsigned char ad_result_upper_dashboard;
unsigned char ad_result_lower_dashboard;
														
MultiFrameMessage Parameter22A, Parameter22B, Parameter23A, Parameter24A, Parameter24B;
MultiFrameMessage Parameter2B, Parameter36, Parameter23B;

MultiFrameMessage Parameter31, Parameter32, Parameter33A, Parameter33B, Parameter3C, Parameter3D, Parameter3E;

MultiFrameMessage ParamOIDS;
MultiFrameMessage Menu0OID, Menu1OID, Menu2OID, Menu3OID, MenuSet, MenuSet1, MenuSet2;
MultiFrameMessage MenuName, MenuName0, MenuName1, MenuName2, MenuName3;
MultiFrameMessage ParameterProduct, ParameterBoard, ParameterSoftware, ParameterManu;
MultiFrameMessage ParamProductName, ParamBoardRev, ParamSoftwareRev, ParamManuName;
MultiFrameMessage ParamName, ParameterName;
MultiFrameMessage ParamWebsite, ParameterWebsite;

void MESSAGE_CREATOR_SNMP_BASE_RESPONSE(void);
void MESSAGE_CREATOR_SNMP_OID_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
void MESSAGE_CREATOR_PARAMETER_24_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
void MESSAGE_CREATOR_PARAMETER_22_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
void MESSAGE_CREATOR_PARAMETER_23_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
void MESSAGE_CREATOR_PARAMETER_2B_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
void MESSAGE_CREATOR_PARAMETER_3D_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
void MESSAGE_CREATOR_PARAMETER_3E_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
void MESSAGE_CREATOR_PARAMETER_32_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
void MESSAGE_CREATOR_PARAMETER_33_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
void MESSAGE_CREATOR_PARAMETER_14_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);

void MESSAGE_CREATOR_PARAMETER_24_SNMP_TRAP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
void MESSAGE_CREATOR_PARAMETER_2B_SNMP_TRAP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);

/**************************************************************/
/******** THIS IS THE SECTION FOR CAN SUBROUTINES *****************/
/***********************************************************/
/*****************************************************/
void PARAMETER_UPDATE(void)
{
 if (parameter_change == NO){
 	if (aes1_lock != paes1_lock){
 	   parameter_refresh = AES1_LOCK;
	   parameter_change = YES;
	   paes1_lock = aes1_lock;
	   signal_status_change = YES;
	   pDolby_card_installed = 255;
	   if ((aes1_lock > NO_LOCK) && (active == INPUT1))
	   	  dolby_error_check_complete = NO;
	   }
#ifdef AES2_AVAILABLE
 	else if (aes2_lock != paes2_lock){
 	   parameter_refresh = AES2_LOCK;
	   parameter_change = YES;
	   paes2_lock = aes2_lock;
	   signal_status_change = YES;
	   pDolby_card_installed = 255;
	   if ((aes2_lock > NO_LOCK) && (active == INPUT2))
	   	  dolby_error_check_complete = NO;
	   }
#endif
#ifdef AES3_AVAIABLE
    else if (aes3_lock != paes3_lock){
 	   parameter_refresh = AES3_LOCK;
	   parameter_change = YES;
	   paes3_lock = aes3_lock;
	   signal_status_change = YES;
	   }
#endif
#ifdef AES4_AVAILABLE
 	else if (aes4_lock != paes4_lock){
 	   parameter_refresh = AES4_LOCK;
	   parameter_change = YES;
	   paes4_lock = aes4_lock;
	   signal_status_change = YES;
	   }
#endif
#ifdef AES5_AVAILABLE
    else if (aes5_lock != paes5_lock){
 	   parameter_refresh = AES5_LOCK;
	   parameter_change = YES;
	   paes5_lock = aes5_lock;
	   signal_status_change = YES;
	   }
#endif
#ifdef AES6_AVAILABLE
 	else if (aes6_lock != paes6_lock){
 	   parameter_refresh = AES6_LOCK;
	   parameter_change = YES;
	   paes6_lock = aes6_lock;
	   signal_status_change = YES;
	   }
#endif
#ifdef AES7_AVAILABLE
    else if (aes7_lock != paes7_lock){
 	   parameter_refresh = AES7_LOCK;
	   parameter_change = YES;
	   paes7_lock = aes7_lock;
	   signal_status_change = YES;
	   }
#endif
#ifdef AES8_AVAILABLE
 	else if (aes8_lock != paes8_lock){
 	   parameter_refresh = AES8_LOCK;
	   parameter_change = YES;
	   paes8_lock = aes8_lock;
	   signal_status_change = YES;
	   }
#endif
    else if (dialnorm_enable != pdialnorm_enable){
 	   parameter_refresh = DIALNORM;
	   parameter_change = YES;
	   pgroup_sel1 = group_sel1;
	   }
 	else if (downmix_type != pdownmix_type){
 	   parameter_refresh = DOWNMIX_TYPE;
	   parameter_change = YES;
	   pdownmix_type = downmix_type;
	   }
	else if (mode != pmode){
 	   parameter_refresh = MODE;
	   parameter_change = YES;
	   pmode = mode;
	   signal_status_change = YES;
	   //descriptor_change2 = YES;
	   descriptor_change = YES;
	   pDolby_card_installed = 255;
	   }
	else if (auto_swap != pauto_swap){
 	   parameter_refresh = AUTO_SWAP;
	   parameter_change = YES;
	   pauto_swap = auto_swap;
	   signal_status_change = YES;
	   //descriptor_change3 = YES;
	   //menu_change = YES;
	   //signal_status_change = YES;
	   }
	else if (reference_sel != preference_sel){
 	   parameter_refresh = REFERENCE_SELECTOR;
	   parameter_change = YES;
	   preference_sel = reference_sel;
	   signal_status_change = YES;
	   }
	else if (main_audio_sel != pmain_audio_sel){
 	   parameter_refresh = MAIN_AUDIO_SELECTOR;
	   parameter_change = YES;
	   pmain_audio_sel = main_audio_sel;
	   signal_status_change = YES;
	   }
	else if (Dolby_card_installed != pDolby_card_installed){
 	   parameter_refresh = DOLBY_DECODER;
	   parameter_change = YES;
	   pDolby_card_installed = Dolby_card_installed;
	   }
    else if (menu_change == YES){
	   parameter_refresh = MENU_CHANGE;
	   parameter_change = YES;
	   menu_change = NO;
	   }
	else if (descriptor_change == YES){
	   parameter_refresh = DESCRIPTOR_CHANGE;
	   parameter_change = YES;
	   descriptor_change = NO;
	   }
	else if (descriptor_change2 == YES){
	   parameter_refresh = DESCRIPTOR_CHANGE2;
	   parameter_change = YES;
	   descriptor_change2 = NO;
	   }
	else if (descriptor_change3 == YES){
	   parameter_refresh = DESCRIPTOR_CHANGE3;
	   parameter_change = YES;
	   descriptor_change3 = NO;
	   }
	else if (signal_status_change == YES){
	   parameter_refresh = SIGNAL_STATUS;
	   parameter_change = YES;
	   signal_status_change = NO;
	   }
	else if ((parameter_change == NO) && (parameter_tx_complete == YES)){
	   if (parameter_refresh >= PARAMETER_MAX)
	   	  parameter_refresh = PARAMETER_MIN;
	   else
	      parameter_refresh++;
	   }
 	}
}
/****************************************************************************/
void DATA_SETUP(void)
{
   unsigned char temp;
   
//   *(ParamBoardRev_Message+8) = board_revision;
   
   WDR();
   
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

   WDR();
   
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
   
   WDR();

   temp = sizeof(Parameter22A_Message);
   Parameter22A.length = temp;
   Parameter22A.CRC = getMessageCrc(Parameter22A_Message, Parameter22A.length, 0);
   
   temp = sizeof(Parameter22B_Message);
   Parameter22B.length = temp;
   Parameter22B.CRC = getMessageCrc(Parameter22B_Message, Parameter22B.length, 0);
   
   temp = sizeof(Parameter23A_Message);
   Parameter23A.length = temp;
   Parameter23A.CRC = getMessageCrc(Parameter23A_Message, Parameter23A.length, 0);
   
   temp = sizeof(Parameter23B_Message);
   Parameter23B.length = temp;
   Parameter23B.CRC = getMessageCrc(Parameter23B_Message, Parameter23B.length, 0);
   
   temp = sizeof(Parameter24A_Message);
   Parameter24A.length = temp;
   Parameter24A.CRC = getMessageCrc(Parameter24A_Message, Parameter24A.length, 0);
   
   temp = sizeof(Parameter24B_Message);
   Parameter24B.length = temp;
   Parameter24B.CRC = getMessageCrc(Parameter24B_Message, Parameter24B.length, 0);
  
   temp = sizeof(Parameter2B_Message);
   Parameter2B.length = temp;
   Parameter2B.CRC = getMessageCrc(Parameter2B_Message, Parameter2B.length, 0);

   temp = sizeof(Parameter31_Message);
   Parameter31.length = temp;
   Parameter31.CRC = getMessageCrc(Parameter31_Message, Parameter31.length, 0);
  
   temp = sizeof(Parameter32_Message);
   Parameter32.length = temp;
   Parameter32.CRC = getMessageCrc(Parameter32_Message, Parameter32.length, 0);
  
   temp = sizeof(Parameter33A_Message);
   Parameter33A.length = temp;
   Parameter33A.CRC = getMessageCrc(Parameter33A_Message, Parameter33A.length, 0);
   
   temp = sizeof(Parameter33B_Message);
   Parameter33B.length = temp;
   Parameter33B.CRC = getMessageCrc(Parameter33B_Message, Parameter33B.length, 0);
   
   temp = sizeof(Parameter36_Message);
   Parameter36.length = temp;
   Parameter36.CRC = getMessageCrc(Parameter36_Message, Parameter36.length, 0);
  
   temp = sizeof(Parameter3E_Message);
   Parameter3E.length = temp;
   Parameter3E.CRC = getMessageCrc(Parameter3E_Message, Parameter3E.length, 0);
  
   temp = sizeof(Parameter3C_Message);
   Parameter3C.length = temp;
   Parameter3C.CRC = getMessageCrc(Parameter3C_Message, Parameter3C.length, 0);
   
   temp = sizeof(Parameter3D_Message);
   Parameter3D.length = temp;
   Parameter3D.CRC = getMessageCrc(Parameter3D_Message, Parameter3D.length, 0);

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
//    		COM_ACTIVITY_LED_ON;
//			CASCADE_LED_OFF;
	   		destination_address = CANADDR_TRAP;
			//destination_address = GEAR_CONTROLLER;
			flags = 3;
			
			if (parameter_refresh == AES1_LOCK){ 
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
#ifdef AES2_AVAILABLE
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
		 	   if (mode == MODE3){
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x04;  // N/A
			   	  }
			   else if (aes2_lock == DOLBY_E){  // AES2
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
#endif
			else if (parameter_refresh == DOLBY_DECODER){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x02;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x0B;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = ALARM_PARAM_SIZE; 
		 	   // value
		 	   if (Dolby_card_installed == YES){
		   	   	  if (active == INPUT1){
			   	  	 if (aes1_lock == NO_LOCK){
					 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // NO
			   	  	 	}
			   		 else{
					    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // YES
			   	  	 	}
					  }
			   	  else if (active == INPUT2){
			   	     if (aes2_lock == NO_LOCK){
					 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // NO
			   	  	 	}
			   		 else{
					    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT3;  // YES
						}
			   	  	 }
			   	  else{
			   	     MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // YES
			   	  	 }
			   	  }
			   else{
			      MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // NO
			   	  }
			   }
            else if (parameter_refresh == DIALNORM){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   //message_type_response = CANMSG_TRAP;
			   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 3;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x0D;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   if (dialnorm_enable == YES){
		   	   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // ENABLED
			   	  }
			   else{
			      dialnorm_enable = NO;
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // DISABLED
			   	  }
			   }
			else if (parameter_refresh == DESCRIPTOR_CHANGE){ 
			   //message_type_response = CANMSG_REPORT_PARAM;
	   		   message_type_response = CANMSG_TRAP;
			   length = 4;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = OGP_PARAM_CHANGED; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 2;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 3;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = 2; 
		 	   }
			
			else if (parameter_refresh == DESCRIPTOR_CHANGE3){ 
			   //message_type_response = CANMSG_REPORT_PARAM;
	   		   message_type_response = CANMSG_TRAP;
			   length = 4;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = OGP_PARAM_CHANGED; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 2;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 2;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = 2; 
		 	   }
			else if (parameter_refresh == MENU_CHANGE){ 
			   //message_type_response = CANMSG_REPORT_PARAM;
	   		   message_type_response = CANMSG_TRAP;
			   length = 4;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = OGP_MENU_CHANGED; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 1;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 0;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = 3; 
		 	   }
			
			else if (parameter_refresh == DESCRIPTOR_CHANGE2){ 
			   //message_type_response = CANMSG_REPORT_PARAM;
	   		   message_type_response = CANMSG_TRAP;
			   length = 4;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = OGP_PARAM_CHANGED; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 2;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 4;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = 2; 
			   //paes1_lock = 255;
		 	   }
			
			/*else if (parameter_refresh == MAIN_AUDIO_SELECTOR){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   //message_type_response = CANMSG_TRAP;
			   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 3;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 2;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = main_audio_sel;  
			   }*/
			else if (parameter_refresh == MODE){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   //message_type_response = CANMSG_TRAP;
			   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 3;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 2;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = mode;  
			   }
			else if (parameter_refresh == AUTO_SWAP){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   //message_type_response = CANMSG_TRAP;
			   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 3;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 1;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = auto_swap;  
			   }
			
			else if (parameter_refresh == REFERENCE_SELECTOR){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   //message_type_response = CANMSG_TRAP;
			   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 3;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 3;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = reference_sel;  
			   }

			else if (parameter_refresh == DOWNMIX_TYPE){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   //message_type_response = CANMSG_TRAP;
			   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 3;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x0E;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = downmix_type;  // OUTPUT1
			   }
			
#ifdef AES2_AVAILABLE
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
		 		 //if (auto_swap == DISABLED){
				 if (mode == MODE4){  //dual aes input dolby+pcm
				  if ((aes1_lock == NO_LOCK) && (aes2_lock == NO_LOCK)){
			   	 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  
			   	 	}
				  else if (aes1_lock == NO_LOCK){
			   	 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  
			   	 	}
				  else if (ref_error == YES){  
			   	 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT7;  // AES1 GREATER THAN 48kHz
			   	 	}
				  else if (aes2_lock == NO_LOCK){
			   	 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT3;  
			   	 	}
				  else if (aes2_lock >= DOLBY_E){  
			   	 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT4;  // aes1 no lock
			   	 	}
				  else{
			   	    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // LOCKED
			   	 	}
				  }
				 else if (mode == MODE1){  //single aes input w/ src
				  if ((aes1_lock == NO_LOCK) && (aes2_lock == NO_LOCK)){
			   	 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  
			   	 	}
				  else if (aes1_lock == NO_LOCK){  
			   	 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // aes1 no lock
			   	 	}
				  else if (aes2_lock == NO_LOCK){  
			   	 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT3;  // aes2 no lock
			   	 	}
				  else if (ref_error == YES){  
			   	 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT7;  // AES2 GREATER THAN 48kHz
			   	 	}
				  else{
			   	    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // LOCKED
			   	 	}
				  }
			     else if (mode == MODE3){  //single aes input
				  if ((aes1_lock == NO_LOCK) && (aes2_lock == NO_LOCK)){
			   	 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  
			   	 	}
				  else if (aes1_lock == NO_LOCK){  
			   	 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // aes1 no lock
			   	 	}
				  else if (ref_error == YES){  
			   	 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT7;  // AES2 GREATER THAN 48kHz
			   	 	}
				  
/*				  else if (aes1_lock < DOLBY_E){  
			   	 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT5;  // aes2 no lock
			   	 	}
/*				  else if (aes2_lock == NO_LOCK){  
			   	 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT3;  // aes2 no lock
			   	 	}*/
				  else{
			   	    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // LOCKED
			   	 	}
				  }
			     else{  //dual aes input w/ auto swap
				  if ((aes1_lock == NO_LOCK) && (aes2_lock == NO_LOCK)){
			   	 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  
			   	 	}
				  else if ((active == INPUT1) && (aes1_lock == NO_LOCK)){
				    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // aes2 no lock
			   	 	}
/*			      else if ((active == INPUT1) && (aes1_lock < DOLBY_E)){
				    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT5;  // aes2 no lock
			   	 	}*/
				  else if ((active == INPUT2) && (aes2_lock == NO_LOCK)){
				    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT3;  // aes2 no lock
			   	 	}
/*			      else if ((active == INPUT2) && (aes2_lock < DOLBY_E)){
				    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT6;  // aes2 no lock
			   	 	}*/
				  else if (ref_error == YES){  
			   	 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT7;  // AES2 GREATER THAN 48kHz
			   	 	}
				  else{
			   	    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // LOCKED
			   	 	}
				  
/*				  if (active == INPUT1){
			   	 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  
			   	 	}
				  else{
			   	    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT3;  // LOCKED
			   	 	}*/
				  }
				 }
#endif
#ifndef AES2_AVAILABLE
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
//		 		 if (sdi_format == NO_LOCK){  // SDI FORMAT
//			   	 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
//			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // SDI NO LOCK
//			   	 	}
				 if (aes1_lock == NO_LOCK){  
			   	 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // aes1 no lock
			   	 	}
				 //else if (aes2_lock == NO_LOCK){  
			   	 //	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	 //	MOb_buffer[MOB_buffer_free].buffer[5] = BIT3;  // aes2 no lock
			   	 //	}
				 else{
			   	    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // LOCKED
			   	 	}
			     }
#endif
			
			parameter_tx_complete = YES;
			parameter_change = NO;
			
			timer_constant = TIMER_CONSTANT;
			
			CANTX(MOB_buffer_free);
	   		time_elasped = 0;
	   
	   		}
	   else if (frame_count != 0){
	   		DASHBOARD_RESPONSE_SETUP(mob_temp);
			
			//CANTX(9);
			CANTX(MOB_buffer_free);
		  	time_elasped = 0;
	   
			}
	}
 else{
 	 time_elasped = 0;
//	 COM_ACTIVITY_LED_OFF;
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
//		 	 CASCADE_LED_ON;
			 length = 1;
		 	 frame_count = 0;  // reset count
		 	  // return code
		 	 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
		 	 }
		 
		 break;
	case CANMSG_GET_DESCRIPTOR:
		 message_type_response = (CANMSG_RESPONSE | message_type);
		 if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ 
/*		 	if (auto_swap == DISABLED){
			   frame_count = MultiFrameMessageTransmission(Parameter22A, Parameter22A_Message, frame_count);
		 	   mob_temp = MOB_index;
			   }
			else{
			   auto_swap = ENABLED;*/
			   frame_count = MultiFrameMessageTransmission(Parameter22B, Parameter22B_Message, frame_count);
		 	   mob_temp = MOB_index;
			   //}
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){ 
		 	if (mode == MODE1){
			   frame_count = MultiFrameMessageTransmission(Parameter23A, Parameter23A_Message, frame_count);
		 	   mob_temp = MOB_index;
			   }
			else{
			   //auto_swap = ENABLED;
			   frame_count = MultiFrameMessageTransmission(Parameter23B, Parameter23B_Message, frame_count);
		 	   mob_temp = MOB_index;
			   }
			}
 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){ 
/*		 	if ((mode == MODE2) || (mode == MODE4)){
			   frame_count = MultiFrameMessageTransmission(Parameter24B, Parameter24B_Message, frame_count);
		 	   mob_temp = MOB_index;
			   }
			else{*/
			   //auto_swap = ENABLED;
			   frame_count = MultiFrameMessageTransmission(Parameter24A, Parameter24A_Message, frame_count);
		 	   mob_temp = MOB_index;
			   //}
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x0B)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter2B, Parameter2B_Message, frame_count);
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
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter31, Parameter31_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter32, Parameter32_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter33A, Parameter33A_Message, frame_count);
		 	mob_temp = MOB_index;
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter36, Parameter36_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x0E)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter3E, Parameter3E_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x0C)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter3C, Parameter3C_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x0D)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter3D, Parameter3D_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else{
//		 	 CASCADE_LED_ON;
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
		 	if (mode == MODE3){
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x04;  // N/A
			   }
			else if (aes2_lock == DOLBY_E){  // AES2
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
#ifdef AES2_AVAILABLE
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
			if (mode == MODE4){ // Dual Aes input Dolby+PCM
			  if ((aes1_lock == NO_LOCK) && (aes2_lock == NO_LOCK)){
			   	 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  
			   	 	}
			  else if (aes1_lock == NO_LOCK){
			   	 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  
			   	 	}
			  else if (ref_error == YES){  
			   	 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT7;  // AES2 GREATER THAN 48kHz
			   	 	}
			  else if (aes2_lock >= DOLBY_E){  
			   	 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT4;  // aes1 no lock
			   	 	}
			  else if (aes2_lock == NO_LOCK){
			   	 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT3;  
			   	 	}
			  else if (aes1_lock < DOLBY_E){  
			   	 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT5;  // aes2 no lock
			   	 	}
			  else{
			   	    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // LOCKED
			   	 	}
				  }
			else if (mode == MODE1){  //Single AES input w/ src
			  if ((aes1_lock == NO_LOCK) && (aes2_lock == NO_LOCK)){
			 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  
			 	}
			  else if (aes1_lock == NO_LOCK){  
			  	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // aes1 no lock
			   	}
			  else if (aes1_lock < DOLBY_E){  
			   	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	MOb_buffer[MOB_buffer_free].buffer[5] = BIT5;  // aes2 no lock
			   	}
			  else if (aes2_lock == NO_LOCK){  
			  	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			  	MOb_buffer[MOB_buffer_free].buffer[5] = BIT3;  // aes2 no lock
			  	}
			  else if (ref_error == YES){  
			   	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	MOb_buffer[MOB_buffer_free].buffer[5] = BIT7;  // AES2 GREATER THAN 48kHz
			   	}
			  else{
			    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // LOCKED
			 	}
			  }
			else if (mode == MODE3){  //single AES input
			  if ((aes1_lock == NO_LOCK) && (aes2_lock == NO_LOCK)){
			 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  
			 	}
			  else if (aes1_lock == NO_LOCK){  
			  	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // aes1 no lock
			   	}
			  else if (aes1_lock < DOLBY_E){  
			   	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	MOb_buffer[MOB_buffer_free].buffer[5] = BIT5;  // aes2 no lock
			   	}
			  else if (ref_error == YES){  
			   	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	MOb_buffer[MOB_buffer_free].buffer[5] = BIT7;  // AES2 GREATER THAN 48kHz
			   	}
			  else{
			    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // LOCKED
			 	}
			  }
			
			else{ //dual aes input w/ auto swap
			  if ((aes1_lock == NO_LOCK) && (aes2_lock == NO_LOCK)){
			 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  
			 	}
			  else if ((active == INPUT1) && (aes1_lock == NO_LOCK)){
				    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // aes2 no lock
			   	 	}
			  
			  else if ((active == INPUT1) && (aes1_lock < DOLBY_E)){
				    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT5;  // aes2 no lock
			   	 	}
			  else if ((active == INPUT2) && (aes2_lock == NO_LOCK)){
				    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT3;  // aes2 no lock
			   	 	}
			  
			  else if ((active == INPUT2) && (aes2_lock < DOLBY_E)){
				    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT6;  // aes2 no lock
			   	 	}
			  else if (ref_error == YES){  
			   	 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT7;  // AES2 GREATER THAN 48kHz
			   	 	}
				    
			  else{
			    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // LOCKED
			 	}
			  }
			 }
#endif
#ifndef AES2_AVAILABLE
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
//		 	if (sdi_format == NO_LOCK){  // SDI FORMAT
//			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
//			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // SDI NO LOCK
//			   }
			if (aes1_lock == NO_LOCK){  
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // aes1 no lock
			   }
//			else if (aes2_lock == NO_LOCK){  
//			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
//			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT3;  // aes2 no lock
//			   }
			else{
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // LOCKED
			   }
			   
			//MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			//MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // aes 2 no lock
			   
			}
#endif
					

		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x0B)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = ALARM_PARAM_SIZE; 
		 	// value
		 	if (Dolby_card_installed == YES){  // DOLBY DECODER
			   if (active == INPUT1){
			   	  	 if (aes1_lock == NO_LOCK){
					 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // NO
			   	  	 	}
			   		 else{
					    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // YES
			   	  	 	}
					  }
			   	  else if (active == INPUT2){
			   	     if (aes2_lock == NO_LOCK){
					 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // NO
			   	  	 	}
			   		 else{
					    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT3;  // YES
						}
			   	  	 }
			   	  else{
			   	     MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // YES
			   	  	 }
			   	  }
			else{
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // NO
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
			MOb_buffer[MOB_buffer_free].buffer[5] = auto_swap;  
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
			MOb_buffer[MOB_buffer_free].buffer[5] = downmix_type;  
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
			MOb_buffer[MOB_buffer_free].buffer[5] = mode;
			//MOb_buffer[MOB_buffer_free].buffer[5] = main_audio_sel;  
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
			MOb_buffer[MOB_buffer_free].buffer[5] = reference_sel;  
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
		 	MOb_buffer[MOB_buffer_free].buffer[4] = ad_result_upper_dashboard;
			MOb_buffer[MOB_buffer_free].buffer[5] = ad_result_lower_dashboard;  // ENABLED
			}
		 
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
 		    MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			MOb_buffer[MOB_buffer_free].buffer[5] = dialnorm_enable;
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
//		 	 CASCADE_LED_ON;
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
			MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];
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
			if (dashboard_enabled == YES){
			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			   MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];  
			   downmix_type = MOb_buffer[MOB_index].buffer[5];
			   }
			else{
			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			   MOb_buffer[MOB_buffer_free].buffer[5] = downmix_type;  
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
			   reference_sel = MOb_buffer[MOB_index].buffer[5];
			   }
			else{
			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			   MOb_buffer[MOB_buffer_free].buffer[5] = reference_sel;  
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
		 	MOb_buffer[MOB_buffer_free].buffer[4] = ad_result_upper_dashboard;
			MOb_buffer[MOB_buffer_free].buffer[5] = ad_result_lower_dashboard;  // ENABLED
			}
		 
		/*else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){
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
			   main_audio_sel = MOb_buffer[MOB_index].buffer[5];
			   }
			else{
			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			   MOb_buffer[MOB_buffer_free].buffer[5] = main_audio_sel;  
			   }
			}*/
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
			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			   MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];  
			   mode = MOb_buffer[MOB_index].buffer[5];
			   }
			else{
			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			   MOb_buffer[MOB_buffer_free].buffer[5] = mode;  
			   }
			}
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
			MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];  
			save_settings = INVERT_DATA(MOb_buffer[MOB_index].buffer[5]);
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
			MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			if (dashboard_enabled){
			   if (Dolby_card_installed == YES){
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];  
			   	  dialnorm_enable = MOb_buffer[MOB_index].buffer[5];
			  	  }
			   else{
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = NO;  
			   	  dialnorm_enable = NO;
			   	  }
			   }
			else{
			   if (Dolby_card_installed == YES){
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = dialnorm_enable;
				  }
			   else{
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = NO;  
			   	  dialnorm_enable = NO;
			   	  }
			   }
			}
		 
		 else{
//		 	 CASCADE_LED_ON;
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
		 
		 else {
//		 	  CASCADE_LED_ON;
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
		 
		 else {
//		 	  CASCADE_LED_ON;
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
//		 	  CASCADE_LED_ON;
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
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){ //checking which menu
		 	if (dashboard_enabled == YES){
			   frame_count = MultiFrameMessageTransmission(Menu2OID, Menu2OID_Message, frame_count);
			   }
			else{
				frame_count = MultiFrameMessageTransmission(Menu3OID, Menu3OID_Message, frame_count);
				}
		 	mob_temp = MOB_index;
		 	}
		 else {
//		 	  CASCADE_LED_ON;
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
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_24_SNMP_RESPONSE(MOb_buffer[MOB_index].buffer[1], MOb_buffer[MOB_index].buffer[2]);
			   create_message = NO;
			   }
				 
		 	frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			  
		 	if (flags == 1)
			   create_message = YES;
		    }
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x0B)){
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_2B_SNMP_RESPONSE(MOb_buffer[MOB_index].buffer[1], MOb_buffer[MOB_index].buffer[2]);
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
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x0D)){
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_3D_SNMP_RESPONSE(MOb_buffer[MOB_index].buffer[1], MOb_buffer[MOB_index].buffer[2]);
			   create_message = NO;
			   }
				 
		 	frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			  
		 	if (flags == 1)
			   create_message = YES;
		    }
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x0E)){
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_3E_SNMP_RESPONSE(MOb_buffer[MOB_index].buffer[1], MOb_buffer[MOB_index].buffer[2]);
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
		 if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_24_SNMP_TRAP_RESPONSE(MOb_buffer[MOB_index].buffer[1], MOb_buffer[MOB_index].buffer[2]);
			   create_message = NO;
			   }
				 
		 	frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			  
		 	if (flags == 1)
			   create_message = YES;
		    }
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x0B)){
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_2B_SNMP_TRAP_RESPONSE(MOb_buffer[MOB_index].buffer[1], MOb_buffer[MOB_index].buffer[2]);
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
//	 	CASCADE_LED_ON;
		length = 1;
  	    frame_count = 0;  // reset count
		// return code
		MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
		message_type_response = (CANMSG_RESPONSE | message_type);
		}
}
/****************************************************************************/
void SAVE_INFORMATION_EEPROM(void)
{
	
 SAVE_DATA(10, 0xAA);
 
 WDR();
 
 SAVE_DATA(11, mode);    

 WDR();
 
 SAVE_DATA(13, downmix_type);    
 
 WDR();
 
 SAVE_DATA(14, dialnorm_enable); 
 
 WDR();
 
 SAVE_DATA(15, reference_sel); 
 
 WDR();
 
 
 }
/*************************************************************************/
void RESTORE_INFORMATION_EEPROM(void)
{
 if (EEPROMread(10) == 0xAA){
 	
	WDR();
	mode = EEPROMread(11);
 	downmix_type = EEPROMread(13);
 	dialnorm_enable = EEPROMread(14);
	reference_sel = EEPROMread(15);
	WDR();
	}

}
/*****************************************************************************/
void MESSAGE_CREATOR_SNMP_BASE_RESPONSE(void)
{
 int string_length, i = 0;
#ifdef ROSS_VIDEO
 char *p = "27399.1.1.11";
#endif

#ifdef WARD_BECK
 char *p = "25030.1.1.11";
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
void MESSAGE_CREATOR_PARAMETER_24_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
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
void MESSAGE_CREATOR_PARAMETER_24_SNMP_TRAP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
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
void MESSAGE_CREATOR_PARAMETER_2B_SNMP_TRAP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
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
void MESSAGE_CREATOR_PARAMETER_3D_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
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
void MESSAGE_CREATOR_PARAMETER_3E_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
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
		