// Dashboard.c
#include "common.h"
#include "paramdef.h"
#include "OpenGear.h"
#include "CANmsg.h"
#include "CAN.h"
#include "Dashboard.h"
#include "Ross Video/eeprom.h"

/***************************************************************/
//    PROTOTYPES
/***************************************************************/
unsigned char dashboard_enabled = YES;
unsigned char create_message = YES;
char Current_Message[260];
unsigned char swap = NO;
unsigned char restart_sent = NO, restore_start = NO;

void SAVE_INFORMATION_EEPROM(void);
void RESTORE_INFORMATION_EEPROM(void);

void DATA_SETUP(void);
void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index);
void CAN_TX_TIMER(void);
void MESSAGE_CREATOR_PARAMETER_2F(void);
void MESSAGE_CREATOR_PARAMETER_2F_RESPONSE(void);
void MESSAGE_CREATOR_PARAMETER_22(void);
void MESSAGE_CREATOR_PARAMETER_22_RESPONSE(void);
void MESSAGE_CREATOR_PARAMETER_24(void);
void MESSAGE_CREATOR_PARAMETER_33(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_25(void);
void MESSAGE_CREATOR_PARAMETER_43(unsigned char OID1, unsigned char OID2);

void MESSAGE_CREATOR_PARAMETER_52(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_52_RESPONSE(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_54(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_54_RESPONSE(unsigned char OID1, unsigned char OID2);

MultiFrameMessage Current_Message_Parameter;

unsigned char sd, hd, frame_rate_50, frame_rate_60, lock1080, lock720, lock525, lock625, lock60_5994;
unsigned char sdi_change = 0;
unsigned char auto_src[8] = {YES};

unsigned char aes1_format, aes2_format, aes3_format, aes4_format, aes5_format, aes6_format, aes7_format, aes8_format;
unsigned char aes1_compressed, aes2_compressed, aes3_compressed, aes4_compressed, aes5_compressed, aes6_compressed, aes7_compressed, aes8_compressed;

unsigned char emb_aes1_format, emb_aes2_format, emb_aes3_format, emb_aes4_format, emb_aes5_format, emb_aes6_format, emb_aes7_format, emb_aes8_format;
unsigned char emb_aes1_compressed, emb_aes2_compressed, emb_aes3_compressed, emb_aes4_compressed, emb_aes5_compressed, emb_aes6_compressed, emb_aes7_compressed, emb_aes8_compressed;
//unsigned char emb_aes1_cha=EMB_AES1_CHA, emb_aes2_cha=EMB_AES2_CHA, emb_aes3_cha=EMB_AES3_CHA, emb_aes4_cha=EMB_AES4_CHA, emb_aes5_cha=EMB_AES5_CHA, emb_aes6_cha=EMB_AES6_CHA, emb_aes7_cha=EMB_AES7_CHA, emb_aes8_cha=EMB_AES8_CHA;
//unsigned char emb_aes1_chb=EMB_AES1_CHB, emb_aes2_chb=EMB_AES2_CHB, emb_aes3_chb=EMB_AES3_CHB, emb_aes4_chb=EMB_AES4_CHB, emb_aes5_chb=EMB_AES5_CHB, emb_aes6_chb=EMB_AES6_CHB, emb_aes7_chb=EMB_AES7_CHB, emb_aes8_chb=EMB_AES8_CHB;
unsigned char emb_aes1_cha=AES_AUDIO, emb_aes2_cha=AES_AUDIO, emb_aes3_cha=AES_AUDIO, emb_aes4_cha=AES_AUDIO, emb_aes5_cha=AES_AUDIO, emb_aes6_cha=AES_AUDIO, emb_aes7_cha=AES_AUDIO, emb_aes8_cha=AES_AUDIO;
unsigned char emb_aes1_chb=EMB_AUDIO, emb_aes2_chb=EMB_AUDIO, emb_aes3_chb=EMB_AUDIO, emb_aes4_chb=EMB_AUDIO, emb_aes5_chb=EMB_AUDIO, emb_aes6_chb=EMB_AUDIO, emb_aes7_chb=EMB_AUDIO, emb_aes8_chb=EMB_AUDIO;

unsigned char number_of_groups=1;

unsigned char parameter_change = NO;
unsigned char parameter_tx_complete = YES;
unsigned char parameter_refresh = NO;
unsigned char aes1_lock=0, aes2_lock=0, aes3_lock=0, aes4_lock=0;
unsigned char aes5_lock=0, aes6_lock=0, aes7_lock=0, aes8_lock=0;

unsigned char aes1_compressed, aes2_compressed, aes3_compressed, aes4_compressed, aes5_compressed, aes6_compressed, aes7_compressed, aes8_compressed;

unsigned char aes_lock1=0, aes_lock2=0, aes_lock3=0, aes_lock4=0;
unsigned char aes_lock5=0, aes_lock6=0, aes_lock7=0, aes_lock8=0;

unsigned char paes_lock1=0xff, paes_lock2=0xff, paes_lock3=0xff, paes_lock4=0xff;
unsigned char paes_lock5=0xff, paes_lock6=0xff, paes_lock7=0xff, paes_lock8=0xff;

unsigned char paes1_lock = 0xFF;
unsigned char paes2_lock = 0xFF;
unsigned char paes3_lock = 0xFF;
unsigned char paes4_lock = 0xFF;
unsigned char paes5_lock = 0xFF;
unsigned char paes6_lock = 0xFF;
unsigned char paes7_lock = 0xFF;
unsigned char paes8_lock = 0xFF;
unsigned char psdi_format = 0xFF;
unsigned char pgroup_sel1 = 0xFF;
unsigned char pgroup_sel2 = 0xFF;
unsigned char audio1, audio2;
unsigned char save_settings;
unsigned char signal_status_change = NO;

// VANC LINE NUMBER
unsigned char line_number_MSB = 0, line_number_LSB = 0, pline_number_MSB, pline_number_LSB;
unsigned char audio_group_detect;

unsigned char vanc_detected, pvanc_detected;//, metadata_removal;
unsigned char psd, phd, pframe_rate_50, pframe_rate_60, plock1080, plock720, plock60_5994, plock525, plock625;
//unsigned char metadata_change = 0, table[NO_OF_METADATA_PARAMETERS], check_metadata_change = YES;
unsigned char dolbye_config, framerate;
unsigned char pdolbye_config, pframerate;

const char MenuName_Message[] = {0x00, 0x01, 0x00, 10, chC, cha, chr, chd, SPACE, chI, chn, chf, cho, NULL}; 
const char MenuName1_Message[] = {0x00, 0x01, 0x02, 14, chC, cha, chr, chd, SPACE, chS, che, cht, cht, chi, chn, chg, chs, NULL}; 
const char MenuName0_Message[] = {0x00, 0x01, 0x01, 12, chC, cha, chr, chd, SPACE, chS, cht, cha, cht, chu, chs, NULL};

const char MenuName2_Message[] = {0x00, 0x00, 0x02, 17, chV, cho, chi, chc, che, cho, chv, che, chr, SPACE, chS, cht, cha, cht, chu, chs, NULL};
const char MenuName3_Message[] = {0x00, 0x01, 0x01, 19, chV, cho, chi, chc, che, cho, chv, che, chr, SPACE, chS, che, cht, cht, chi, chn, chg, chs, NULL};

const char Menu0OID_Message[] = {0x00, 0x01, 0x00, 5, 0x01, 0x05, 0x01, 0x06, 0x01, 0x02, 0x01, 0x0B, 0x01, 0x04}; 
const char Menu1OID_Message[] = {0x00, 0x01, 0x01, 6, 0x02, 0x01, 0x02, 0x04, 0x02, 0x0F, 0x02, 0x02, 0x02, 0x05, 9, 0x0D, 0x02, 0x06, 0x02, 0x07, 0x02, 0x08, 0x02, 0x09, 0x02, 0x0A};
const char Menu2OID_Message[] = {0x00, 0x01, 0x02, 44, 5,4, 5,0, 3,0, 3,1, 3,2, 0x03, 0x03, 5,1, 0x03, 0x04, 0x03, 0x05, 0x03, 0x06, 0x03, 0x07, 5,2, 0x03, 0x08, 0x03, 0x09, 0x03, 0x0A, 3, 0x0B, 5,3, 0x03, 0x0C, 3, 0x0D, 3, 0x0E, 3, 0x0F,9,0x0c,5,5, 5,6, 4,0, 4,1, 4,2, 0x04, 0x03, 5,7, 0x04, 0x04, 0x04, 0x05, 0x04, 0x06, 0x04, 0x07, 5,8, 0x04, 0x08, 0x04, 0x09, 0x04, 0x0A, 4, 0x0B, 5,9, 0x04, 0x0C, 4, 0x0D, 4, 0x0E, 4, 0x0F,9,0x0c}; 

const char Menu4OID_Message[] = {0x00, 0x01, 0x01, 3, 0x03, 0x03, 0x03, 0x06, 0x03, 0x07}; 
const char Menu3OID_Message[] = {0x00, 0x00, 0x02, 3, 0x02, 0x07, 0x02, 0x09}; 

const char MenuSet_Message[] = {0x00, 0x00, 0x00, 7, chS, cht, cha, cht, chu, chs, NULL};
const char MenuSet1_Message[] = {0x00, 0x01, 0x00, 8, chC, cho, chn, cht, chr, cho, chl, NULL};

const char ParamOIDS_Message[] = {0x00, 0x00, 0x00, 36, 0x02, 0x0F, 0x01, 0x05, 0x01, 0x02, 0x01, 0x0B,
							0x01, 0x06, 0x01, 0x04, 0x02, 0x02, 2,4, 0x02, 0x05,
							3,0, 3,2, 0x03, 0x04, 0x03, 0x06,	
							0x03, 0x08,	0x03, 0x0A, 
							0x03, 0x0C, 3, 0x0E, 
							5,0,5,1,5,2,5,3,5,4,5,5,5,6,5,7,5,8,5,9,
							4,0, 4,2, 0x04, 0x04, 0x04, 0x06,	
							0x04, 0x08,	0x04, 0x0A, 
							0x04, 0x0C, 4, 0x0E, 9,0x0c,9,0x0D,
							
							/*0x02, 0x01, 0x01, 0x07,3,1, 3,2, 0x03, 0x03, 0x03, 0x05, 0x03, 0x06, 0x03, 0x0A, 3, 0x0E, 0x03, 0x07, 0x03, 0x09, 0x02, 0x03, 0x02, 0x04, 
							3, 0x0B, 3, 0x0D, 3, 0x0F,  0x02, 0x06, 0x02, 0x07, 0x02, 0x08, 0x02, 0x09,	0x02, 0x0A,*/}; 
							
const char ParamProductName_Message[] = {0x00, 0x01, 0x05, 8, chM, NO6, NO2, NO0, NO4, chA, chE, NULL};
const char ParamName_Message[] = {0x00, 0x01, 0x06, 54, 
	 					 chM, chD, DASH, chS, chD, chI, SPACE,
						 chE, chm, chb, che, chd, chd, che, chd, SPACE, 
						 chA, chu, chd, chi, cho, SPACE,
						 chM, chu, chl, cht, chi, chp, chl, che, chx, che, chr, SPACE,
						 cha, chn, chd, SPACE,
						 chD, cho, chl, chb, chy, SPACE, chE, SPACE,
						 chE, chn, chc, cho, chd, che, chr, NULL};
const char ParamManuName_Message[] = {0x00, 0x01, 0x02, 18, chW, cha, chr, chd, DASH, chB, che, chc, chk, 
	 						   SPACE, chS, chy, chs, cht, che, chm, chs, NULL};
char ParamBoardRev_Message[] = {0x00, 0x01, 0x07, 6, chI, chs, chs, DOT, 0x30+BOARD_ISSUE, NULL};
char ParamSoftwareRev_Message[] = {0x00, 0x01, 0x0B, 5, NO2, DOT, NO0, 0x30+SOFTWARE_VERSION, NULL};
const char ParamWebsite_Message[] = {0x00, 0x01, 0x04, 18, chw, chw, chw, DOT, chw, cha, chr, chd, DASH, chb, che, chc, chk, DOT,
	 					   chc, cho, chm, NULL};

// Website 
const char ParameterWebsite_Message[] = {0x00, 0x01, 0x04, 17, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_COMBO_BOX, 8, chW, che, chb, chs, chi, cht, che, NULL, NULL_CONSTRAINT, 0};
							
// Product ID 
const char ParameterProduct_Message[] = {0x00, 0x01, 0x05, 17, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_COMBO_BOX, 8, chP, chr, cho, chd, chu, chc, cht, NULL, NULL_CONSTRAINT, 0};

// Product Name 
const char ParameterName_Message[] = {0x00, 0x01, 0x06, 14, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_COMBO_BOX, 5, chN, cha, chm, che, NULL, NULL_CONSTRAINT, 0};

// Manufacturer Name
const char ParameterManu_Message[] = {0x00, 0x01, 0x02, 21, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_COMBO_BOX, 13, chM, cha, chn, chu, chf, cha, chc, cht, chu, chr, 
							che, chr, NULL, NULL_CONSTRAINT, 0};

// Board Revision 
const char ParameterBoard_Message[] = {0x00, 0x01, 0x07, 20, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_COMBO_BOX, 10, chB, cho, cha, chr, chd, SPACE, chR, che, chv, NULL, 
							NULL_CONSTRAINT, 0};

// Software Revision
const char ParameterSoftware_Message[] = {0x00, 0x01, 0x0B, 22, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_COMBO_BOX, 13, chS, cho, chf, cht, chw, cha, chr, che, SPACE, 
							chR, che, chv, NULL, NULL_CONSTRAINT, 0};

// SDI FORMAT
const char Parameter24_Message[] = {0x00, 0x02, 0x04, 45, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_COMBO_BOX, 11, chS, chD, chI, SPACE, chF, cho, chr, chm, cha, cht, NULL,
							ALARM_TABLE, 25, 3, 
							0x00, 0x02, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
							0x01, 0x00, 3, chS, chD, NULL, 
							0x02, 0x00, 3, chH, chD, NULL};

// SIGNAL STATUS
const char Parameter21_Message[] = {0x00, 0x02, 0x01, 79, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_COMBO_BOX, 14, chS, chi, chg, chn, cha, chl, SPACE, chS, cht, cha, cht, chu, chs, NULL,
							ALARM_TABLE, 57, 4, 
							0x00, 0x00, 3, chO, chK, NULL, 
							0x01, 0x02, 13, chN, cho, SPACE, chS, chD, chI, SPACE, chI, chn, chp, chu, cht, NULL,
							0x02, 0x01, 14, chA, chE, chS, NO1, SPACE, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
							0x03, 0x01, 14, chA, chE, chS, NO2, SPACE, chU, chn, chl, cho, chc, chk, che, chd, NULL,
							};
// EMBEDDED AUDIO added by peter
/*const char Parameter2B_Message[] = {0x00, 0x02, 0x0D, size?, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
							0X00, WIDGET_COMBO_BOX, 15, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chu,
							chd, chi, cho, NULL, */
// AES1
const char Parameter22_Message[] = {0x00, 0x02, 0x02, 83, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_COMBO_BOX, 11, chA, chE, chS, NO1, SPACE, chI, chn, chp, chu, cht, NULL, 
							CHOICE_CONSTRAINT, 65, 4, 
							0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
							0x00, 0x01, 11, chL, cho, chc, chk, che, chd, DASH, chP, chC, chM, NULL, 
							0x00, 0x03, 15, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chE, NULL,
							0x00, 0x02, 17, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chA, chC, NO3, NULL,
							};

// AES2 
const char Parameter23_Message[] = {0x00, 0x02, 0x03, 83, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_COMBO_BOX, 11, chA, chE, chS, NO2, SPACE, chI, chn, chp, chu, cht, NULL, 
							CHOICE_CONSTRAINT, 65, 4, 
							0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
							0x00, 0x01, 11, chL, cho, chc, chk, che, chd, DASH, chP, chC, chM, NULL, 
							0x00, 0x03, 15, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chE, NULL,
							0x00, 0x02, 17, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chA, chC, NO3, NULL,
							};
// AES3
const char Parameter25_Message[] = {0x00, 0x02, 0x05, 83, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_COMBO_BOX, 11, chA, chE, chS, NO3, SPACE, chI, chn, chp, chu, cht, NULL, 
							CHOICE_CONSTRAINT, 65, 4, 
							0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
							0x00, 0x01, 11, chL, cho, chc, chk, che, chd, DASH, chP, chC, chM, NULL, 
							0x00, 0x03, 15, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chE, NULL,
							0x00, 0x02, 17, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chA, chC, NO3, NULL,
							};

// AES4 
const char Parameter26_Message[] = {0x00, 0x02, 0x06, 83, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_COMBO_BOX, 11, chA, chE, chS, NO4, SPACE, chI, chn, chp, chu, cht, NULL, 
							CHOICE_CONSTRAINT, 65, 4, 
							0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
							0x00, 0x01, 11, chL, cho, chc, chk, che, chd, DASH, chP, chC, chM, NULL, 
							0x00, 0x03, 15, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chE, NULL,
							0x00, 0x02, 17, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chA, chC, NO3, NULL,
							};
// AES5
const char Parameter27_Message[] = {0x00, 0x02, 0x07, 83, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_COMBO_BOX, 11, chA, chE, chS, NO5, SPACE, chI, chn, chp, chu, cht, NULL, 
							CHOICE_CONSTRAINT, 65, 4, 
							0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
							0x00, 0x01, 11, chL, cho, chc, chk, che, chd, DASH, chP, chC, chM, NULL, 
							0x00, 0x03, 15, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chE, NULL,
							0x00, 0x02, 17, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chA, chC, NO3, NULL,
							};

// AES6 
const char Parameter28_Message[] = {0x00, 0x02, 0x08, 83, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_COMBO_BOX, 11, chA, chE, chS, NO6, SPACE, chI, chn, chp, chu, cht, NULL, 
							CHOICE_CONSTRAINT, 65, 4, 
							0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
							0x00, 0x01, 11, chL, cho, chc, chk, che, chd, DASH, chP, chC, chM, NULL, 
							0x00, 0x03, 15, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chE, NULL,
							0x00, 0x02, 17, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chA, chC, NO3, NULL,
							};
// AES7
const char Parameter29_Message[] = {0x00, 0x02, 0x09, 83, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_COMBO_BOX, 11, chA, chE, chS, NO7, SPACE, chI, chn, chp, chu, cht, NULL, 
							CHOICE_CONSTRAINT, 65, 4, 
							0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
							0x00, 0x01, 11, chL, cho, chc, chk, che, chd, DASH, chP, chC, chM, NULL, 
							0x00, 0x03, 15, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chE, NULL,
							0x00, 0x02, 17, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chA, chC, NO3, NULL,
							};

// AES8 
const char Parameter2A_Message[] = {0x00, 0x02, 0x0A, 83, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_COMBO_BOX, 11, chA, chE, chS, NO8, SPACE, chI, chn, chp, chu, cht, NULL, 
							CHOICE_CONSTRAINT, 65, 4, 
							0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
							0x00, 0x01, 11, chL, cho, chc, chk, che, chd, DASH, chP, chC, chM, NULL, 
							0x00, 0x03, 15, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chE, NULL,
							0x00, 0x02, 17, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chA, chC, NO3, NULL,
							};
										
// 1ST GROUP SELECTOR
const char Parameter31_Message[] = {0x00, 0x03, 0x01, 49, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x00, WIDGET_COMBO_BOX, 19, NO1, chs, cht, SPACE, chG, chr, cho, chu, chp, SPACE, chS, che, chl, che, 
							chc, cht, cho, chr, NULL, CHOICE_CONSTRAINT, 21, 4, 
							0x00, 0x00, 2, NO1, NULL, 
							0x00, 0x01,	2, NO2, NULL, 
							0x00, 0x02, 2, NO3, NULL, 
							0x00, 0x03, 2, NO4, NULL};

// 2ND GROUP SELECTOR
const char Parameter32_Message[] = {0x00, 0x03, 0x02, 49, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x00, WIDGET_COMBO_BOX, 19, NO2, chn, chd, SPACE, chG, chr, cho, chu, chp, SPACE, chS, che, chl, che, 
							chc, cht, cho, chr, NULL, CHOICE_CONSTRAINT, 21, 4, 
							0x00, 0x00, 2, NO1, NULL, 
							0x00, 0x01,	2, NO2, NULL, 
							0x00, 0x02, 2, NO3, NULL, 
							0x00, 0x03, 2, NO4, NULL};

// EMBEDDED AES1
const char Parameter33_Message[] = {0x00, 0x03, 0x03, 245, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x00, WIDGET_COMBO_BOX, 21, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO1, SPACE, chO, chu, cht, chp, chu, cht, NULL, 
							CHOICE_CONSTRAINT, 159, 10, 
							0x00, 0x00, 9, chN, cho, SPACE, chA, chu, chd, chi, cho, NULL,
							 
							0x00, 0x01, 5, chA, chE, chS, NO1, NULL, 
	//						0x00, 0x02, 5, chA, chE, chS, NO2, NULL, 
	//						0x00, 0x03, 5, chA, chE, chS, NO3, NULL, 
	//						0x00, 0x04, 5, chA, chE, chS, NO4, NULL, 
	//						0x00, 0x05, 5, chA, chE, chS, NO5, NULL, 
	//						0x00, 0x06, 5, chA, chE, chS, NO6, NULL, 
	//						0x00, 0x07, 5, chA, chE, chS, NO7, NULL, 
	//						0x00, 0x08, 5, chA, chE, chS, NO8, NULL, 
							
							0x00, 0x09, 16, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO1, SPACE, SPACE, NULL,  
							0x00, 0x0A, 14, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO2, NULL, 
							0x00, 0x0B, 14, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO3, NULL, 
							0x00, 0x0C, 14, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO4, NULL, 
							0x00, 0x0D, 14, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO5, NULL, 
							0x00, 0x0E, 14, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO6, NULL, 
							0x00, 0x0F, 14, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO7, NULL, 
							0x00, 0x10, 14, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO8, NULL, 
							};

// EMBEDDED AES2
const char Parameter34_Message[] = {0x00, 0x03, 0x04, 243, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x00, WIDGET_COMBO_BOX, 21, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO2, SPACE, chO, chu, cht, chp, chu, cht, NULL, 
							CHOICE_CONSTRAINT, 157, 10, 
							0x00, 0x00, 9, chN, cho, SPACE, chA, chu, chd, chi, cho, NULL,
							 
				//PL Jan 28, 09			0x00, 0x01, 5, chA, chE, chS, NO1, NULL, 
							0x00, 0x02, 5, chA, chE, chS, NO2, NULL, 
				//	"		0x00, 0x03, 5, chA, chE, chS, NO3, NULL, 
				//	"		0x00, 0x04, 5, chA, chE, chS, NO4, NULL, 
				//	"		0x00, 0x05, 5, chA, chE, chS, NO5, NULL, 
				//	"		0x00, 0x06, 5, chA, chE, chS, NO6, NULL, 
				//	"		0x00, 0x07, 5, chA, chE, chS, NO7, NULL, 
				//	"		0x00, 0x08, 5, chA, chE, chS, NO8, NULL, 
							
							0x00, 0x09, 14, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO1, NULL, 
							0x00, 0x0A, 14, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO2, NULL, 
							0x00, 0x0B, 14, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO3, NULL, 
							0x00, 0x0C, 14, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO4, NULL, 
							0x00, 0x0D, 14, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO5, NULL, 
							0x00, 0x0E, 14, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO6, NULL, 
							0x00, 0x0F, 14, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO7, NULL, 
							0x00, 0x10, 14, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO8, NULL, 
							};

// EMBEDDED AES3
const char Parameter35_Message[] = {0x00, 0x03, 0x05, 243, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x00, WIDGET_COMBO_BOX, 21, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO3, SPACE, chO, chu, cht, chp, chu, cht, NULL, 
							CHOICE_CONSTRAINT, 157, 10, 
							0x00, 0x00, 9, chN, cho, SPACE, chA, chu, chd, chi, cho, NULL,
							 
		//					0x00, 0x01, 5, chA, chE, chS, NO1, NULL, 
		//					0x00, 0x02, 5, chA, chE, chS, NO2, NULL, 
							0x00, 0x03, 5, chA, chE, chS, NO3, NULL, 
		//					0x00, 0x04, 5, chA, chE, chS, NO4, NULL, 
		//					0x00, 0x05, 5, chA, chE, chS, NO5, NULL, 
		//					0x00, 0x06, 5, chA, chE, chS, NO6, NULL, 
		//					0x00, 0x07, 5, chA, chE, chS, NO7, NULL, 
		//					0x00, 0x08, 5, chA, chE, chS, NO8, NULL, 
							
							0x00, 0x09, 14, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO1, NULL, 
							0x00, 0x0A, 14, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO2, NULL, 
							0x00, 0x0B, 14, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO3, NULL, 
							0x00, 0x0C, 14, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO4, NULL, 
							0x00, 0x0D, 14, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO5, NULL, 
							0x00, 0x0E, 14, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO6, NULL, 
							0x00, 0x0F, 14, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO7, NULL, 
							0x00, 0x10, 14, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO8, NULL, 
							};

// EMBEDDED AES4
const char Parameter36_Message[] = {0x00, 0x03, 0x06, 243, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x00, WIDGET_COMBO_BOX, 21, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO4, SPACE, chO, chu, cht, chp, chu, cht, NULL, 
							CHOICE_CONSTRAINT, 157, 10, 
							0x00, 0x00, 9, chN, cho, SPACE, chA, chu, chd, chi, cho, NULL,
							 
		//					0x00, 0x01, 5, chA, chE, chS, NO1, NULL, 
		//					0x00, 0x02, 5, chA, chE, chS, NO2, NULL, 
		//					0x00, 0x03, 5, chA, chE, chS, NO3, NULL, 
							0x00, 0x04, 5, chA, chE, chS, NO4, NULL, 
		//					0x00, 0x05, 5, chA, chE, chS, NO5, NULL, 
		//					0x00, 0x06, 5, chA, chE, chS, NO6, NULL, 
		//					0x00, 0x07, 5, chA, chE, chS, NO7, NULL, 
		//					0x00, 0x08, 5, chA, chE, chS, NO8, NULL, 
							
							0x00, 0x09, 14, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO1, NULL, 
							0x00, 0x0A, 14, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO2, NULL, 
							0x00, 0x0B, 14, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO3, NULL, 
							0x00, 0x0C, 14, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO4, NULL, 
							0x00, 0x0D, 14, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO5, NULL, 
							0x00, 0x0E, 14, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO6, NULL, 
							0x00, 0x0F, 14, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO7, NULL, 
							0x00, 0x10, 14, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO8, NULL, 
							};
							
// EMBEDDED AES5
const char Parameter37_Message[] = {0x00, 0x03, 0x07, 243, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x00, WIDGET_COMBO_BOX, 21, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO5, SPACE, chO, chu, cht, chp, chu, cht, NULL, 
							CHOICE_CONSTRAINT, 157, 10, 
							0x00, 0x00, 9, chN, cho, SPACE, chA, chu, chd, chi, cho, NULL,
							 
			//				0x00, 0x01, 5, chA, chE, chS, NO1, NULL, 
			//				0x00, 0x02, 5, chA, chE, chS, NO2, NULL, 
			//				0x00, 0x03, 5, chA, chE, chS, NO3, NULL, 
			//				0x00, 0x04, 5, chA, chE, chS, NO4, NULL, 
							0x00, 0x05, 5, chA, chE, chS, NO5, NULL, 
			//				0x00, 0x06, 5, chA, chE, chS, NO6, NULL, 
			//				0x00, 0x07, 5, chA, chE, chS, NO7, NULL, 
			//				0x00, 0x08, 5, chA, chE, chS, NO8, NULL, 
							
							0x00, 0x09, 14, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO1, NULL, 
							0x00, 0x0A, 14, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO2, NULL, 
							0x00, 0x0B, 14, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO3, NULL, 
							0x00, 0x0C, 14, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO4, NULL, 
							0x00, 0x0D, 14, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO5, NULL, 
							0x00, 0x0E, 14, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO6, NULL, 
							0x00, 0x0F, 14, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO7, NULL, 
							0x00, 0x10, 14, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO8, NULL, 
							};
							
// EMBEDDED AES6
const char Parameter38_Message[] = {0x00, 0x03, 0x08, 243, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x00, WIDGET_COMBO_BOX, 21, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO6, SPACE, chO, chu, cht, chp, chu, cht, NULL, 
							CHOICE_CONSTRAINT, 157, 10, 
							0x00, 0x00, 9, chN, cho, SPACE, chA, chu, chd, chi, cho, NULL,
							 
			//				0x00, 0x01, 5, chA, chE, chS, NO1, NULL, 
			//				0x00, 0x02, 5, chA, chE, chS, NO2, NULL, 
			//				0x00, 0x03, 5, chA, chE, chS, NO3, NULL, 
			//				0x00, 0x04, 5, chA, chE, chS, NO4, NULL, 
			//				0x00, 0x05, 5, chA, chE, chS, NO5, NULL, 
							0x00, 0x06, 5, chA, chE, chS, NO6, NULL, 
			//				0x00, 0x07, 5, chA, chE, chS, NO7, NULL, 
			//				0x00, 0x08, 5, chA, chE, chS, NO8, NULL, 
							
							0x00, 0x09, 14, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO1, NULL, 
							0x00, 0x0A, 14, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO2, NULL, 
							0x00, 0x0B, 14, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO3, NULL, 
							0x00, 0x0C, 14, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO4, NULL, 
							0x00, 0x0D, 14, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO5, NULL, 
							0x00, 0x0E, 14, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO6, NULL, 
							0x00, 0x0F, 14, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO7, NULL, 
							0x00, 0x10, 14, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO8, NULL, 
							};

// EMBEDDED AES7
const char Parameter39_Message[] = {0x00, 0x03, 0x09, 243, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x00, WIDGET_COMBO_BOX, 21, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO7, SPACE, chO, chu, cht, chp, chu, cht, NULL, 
							CHOICE_CONSTRAINT, 157, 10, 
							0x00, 0x00, 9, chN, cho, SPACE, chA, chu, chd, chi, cho, NULL,
							 
			//				0x00, 0x01, 5, chA, chE, chS, NO1, NULL, 
			//				0x00, 0x02, 5, chA, chE, chS, NO2, NULL, 
			//				0x00, 0x03, 5, chA, chE, chS, NO3, NULL, 
			//				0x00, 0x04, 5, chA, chE, chS, NO4, NULL, 
			//				0x00, 0x05, 5, chA, chE, chS, NO5, NULL, 
			//				0x00, 0x06, 5, chA, chE, chS, NO6, NULL, 
							0x00, 0x07, 5, chA, chE, chS, NO7, NULL, 
			//				0x00, 0x08, 5, chA, chE, chS, NO8, NULL, 
							
							0x00, 0x09, 14, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO1, NULL, 
							0x00, 0x0A, 14, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO2, NULL, 
							0x00, 0x0B, 14, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO3, NULL, 
							0x00, 0x0C, 14, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO4, NULL, 
							0x00, 0x0D, 14, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO5, NULL, 
							0x00, 0x0E, 14, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO6, NULL, 
							0x00, 0x0F, 14, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO7, NULL, 
							0x00, 0x10, 14, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO8, NULL, 
							};
						
// EMBEDDED AES8
const char Parameter3A_Message[] = {0x00, 0x03, 0x0A, 243, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x00, WIDGET_COMBO_BOX, 21, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO8, SPACE, chO, chu, cht, chp, chu, cht, NULL, 
							CHOICE_CONSTRAINT, 157, 10, 
							0x00, 0x00, 9, chN, cho, SPACE, chA, chu, chd, chi, cho, NULL,
							 
			//				0x00, 0x01, 5, chA, chE, chS, NO1, NULL, 
			//				0x00, 0x02, 5, chA, chE, chS, NO2, NULL, 
			//				0x00, 0x03, 5, chA, chE, chS, NO3, NULL, 
			//				0x00, 0x04, 5, chA, chE, chS, NO4, NULL, 
			//				0x00, 0x05, 5, chA, chE, chS, NO5, NULL, 
			//				0x00, 0x06, 5, chA, chE, chS, NO6, NULL, 
			//				0x00, 0x07, 5, chA, chE, chS, NO7, NULL, 
							0x00, 0x08, 5, chA, chE, chS, NO8, NULL, 
							
							0x00, 0x09, 14, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO1, NULL, 
							0x00, 0x0A, 14, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO2, NULL, 
							0x00, 0x0B, 14, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO3, NULL, 
							0x00, 0x0C, 14, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO4, NULL, 
							0x00, 0x0D, 14, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO5, NULL, 
							0x00, 0x0E, 14, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO6, NULL, 
							0x00, 0x0F, 14, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO7, NULL, 
							0x00, 0x10, 14, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO8, NULL, 
							};

// SET AND SAVE 
const char Parameter9C_Message[] = {0x00, 0x09, 0x0C, 23, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x00, WIDGET_COMBO_BOX, 9, chS, che, cht, cht, chi, chn, chg, chs,
							NULL, CHOICE_CONSTRAINT, 9, 1, 
							0x00, 0x00, 5, chS, cha, chv, che, NULL};
												
// SET AND SAVE 
const char Parameter9D_Message[] = {0x00, 0x09, 0x0D, 38, 0x02, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x00, WIDGET_BUTTON_TOGGLE, 5, chS, chw, cha, chp, NULL, 
							CHOICE_CONSTRAINT, 24, 2, 
							0x00, 0x00, 9, chD, chi, chs, cha, chb, chl, che, chd, NULL,
							0x00, 0x01, 8, chE, chn, cha, chb, chl, che, chd, NULL,
							};
														
MultiFrameMessage Parameter21, Parameter22, Parameter23, Parameter24;
MultiFrameMessage Parameter25, Parameter26, Parameter27, Parameter28, Parameter29, Parameter2A;
MultiFrameMessage Parameter2B, Parameter2C, Parameter2D, Parameter2E;
MultiFrameMessage Parameter2F, Parameter210, Parameter211, Parameter212, Parameter213, Parameter214;

MultiFrameMessage Parameter31, Parameter32, Parameter33, Parameter34, Parameter35, Parameter36, Parameter37;
MultiFrameMessage Parameter39, Parameter38, Parameter3A, Parameter9D, Parameter9C;
MultiFrameMessage Parameter310, Parameter311, Parameter312, Parameter313, Parameter314;
MultiFrameMessage Parameter315, Parameter316, Parameter317, Parameter318, Parameter319;

MultiFrameMessage ParamOIDS;
MultiFrameMessage Menu0OID, Menu1OID, Menu2OID, Menu3OID, Menu4OID, MenuSet, MenuSet1, MenuSet2;
MultiFrameMessage MenuName, MenuName0, MenuName1, MenuName2, MenuName3;
MultiFrameMessage ParameterProduct, ParameterBoard, ParameterSoftware, ParameterManu;
MultiFrameMessage ParamProductName, ParamBoardRev, ParamSoftwareRev, ParamManuName;
MultiFrameMessage ParamName, ParameterName;
MultiFrameMessage ParamWebsite, ParameterWebsite;

#define P21_ENTRIES 16
//#define P21_ENTRIES	  15
__flash char *p24_entries[P21_ENTRIES];
int message_counter;
int p24_string_length_entries[P21_ENTRIES];
int p24_value[P21_ENTRIES];

/*****************************************************/
void PARAMETER_UPDATE(void)
{
 if (parameter_change == NO){
 	/*if (aes1_lock != paes1_lock){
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
	   }*/
    if ((paudio_groups_enabled != audio_groups_enabled) && (parameter_change != YES)){
	   parameter_refresh = AUDIO_GROUPS_ENABLED;
	   parameter_change = YES;
	   paudio_groups_enabled = audio_groups_enabled;
	   }
	else if (((psd != sd) || (phd != hd) || (plock525 != lock525) || (plock625 != lock625) || (pframe_rate_50 != frame_rate_50) || (pframe_rate_60 != frame_rate_60) || (plock1080 != lock1080) || (plock720 != lock720) || (plock60_5994 != lock60_5994)) && (parameter_change != YES)){
	   parameter_refresh = SDI_FORMAT;
	   parameter_change = YES;
	   
	   if ((sdi_format != NO_LOCK) && (sdi_no_lock_occurred)){
	   	  sdi_change = YES;
		  sdi_no_lock_occurred = NO;
		  }
		  
	   //sdi_no_lock_occurred = NO;
	   psd = sd;
	   phd = hd;
	   pframe_rate_50 = frame_rate_50;
	   pframe_rate_60 = frame_rate_60;
	   plock1080 = lock1080;
	   plock720 = lock720;
	   plock60_5994 = lock60_5994;
	   plock625 = lock625;
	   plock525 = lock525;
	   } 
	else if (((paes1_lock != aes1_lock) || (paes2_lock != aes2_lock) || (paes3_lock != aes3_lock) || (paes4_lock != aes4_lock) || (paes5_lock != aes5_lock) || (paes6_lock != aes6_lock) || (paes7_lock != aes7_lock) || (paes8_lock != aes8_lock)) && (parameter_change != YES)){
	   parameter_refresh = EXTERNAL_AES;
	   parameter_change = YES;
	   paes1_lock = aes1_lock;
	   paes2_lock = aes2_lock;
	   paes3_lock = aes3_lock;
	   paes4_lock = aes4_lock;
	   paes5_lock = aes5_lock;
	   paes6_lock = aes6_lock;
	   paes7_lock = aes7_lock;
	   paes8_lock = aes8_lock;
	   } 
	   
	else if (((paes_lock1 != aes_lock1) || (paes_lock2 != aes_lock2) || (paes_lock3 != aes_lock3) || (paes_lock4 != aes_lock4) || (paes_lock5 != aes_lock5) || (paes_lock6 != aes_lock6) || (paes_lock7 != aes_lock7) || (paes_lock8 != aes_lock8)) && (parameter_change != YES)){
	   parameter_refresh = EMBEDDED_AUDIO;
	   parameter_change = YES;
	   paes_lock1 = aes_lock1;
	   paes_lock2 = aes_lock2;
	   paes_lock3 = aes_lock3;
	   paes_lock4 = aes_lock4;
	   paes_lock5 = aes_lock5;
	   paes_lock6 = aes_lock6;
	   paes_lock7 = aes_lock7;
	   paes_lock8 = aes_lock8;
	   } 

/*    else if (group_sel1 != pgroup_sel1){
 	   parameter_refresh = GROUP_SEL1;
	   parameter_change = YES;
	   pgroup_sel1 = group_sel1;
	   }
 	else if (group_sel2 != pgroup_sel2){
 	   parameter_refresh = GROUP_SEL2;
	   parameter_change = YES;
	   pgroup_sel2 = group_sel2;
	   }*/
 	
	/*else if (signal_status_change == YES){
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
   
   temp = sizeof(MenuName2_Message);
   MenuName2.length = temp;
   MenuName2.CRC = getMessageCrc(MenuName2_Message, MenuName2.length, 0);
   
   temp = sizeof(MenuName3_Message);
   MenuName3.length = temp;
   MenuName3.CRC = getMessageCrc(MenuName3_Message, MenuName3.length, 0);
   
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

   temp = sizeof(Menu4OID_Message);
   Menu4OID.length = temp;
   Menu4OID.CRC = getMessageCrc(Menu4OID_Message, Menu4OID.length, 0);
   				
   temp = sizeof(ParamOIDS_Message);
   ParamOIDS.length = temp;
   ParamOIDS.CRC = getMessageCrc(ParamOIDS_Message, ParamOIDS.length, 0);
   
   WDR();
   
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
   
   WDR();
   
   temp = sizeof(Parameter26_Message);
   Parameter26.length = temp;
   Parameter26.CRC = getMessageCrc(Parameter26_Message, Parameter26.length, 0);
   
   temp = sizeof(Parameter27_Message);
   Parameter27.length = temp;
   Parameter27.CRC = getMessageCrc(Parameter27_Message, Parameter27.length, 0);
   
   temp = sizeof(Parameter28_Message);
   Parameter28.length = temp;
   Parameter28.CRC = getMessageCrc(Parameter28_Message, Parameter28.length, 0);
  
   temp = sizeof(Parameter29_Message);
   Parameter29.length = temp;
   Parameter29.CRC = getMessageCrc(Parameter29_Message, Parameter29.length, 0);
  
   temp = sizeof(Parameter2A_Message);
   Parameter2A.length = temp;
   Parameter2A.CRC = getMessageCrc(Parameter2A_Message, Parameter2A.length, 0);

   temp = sizeof(Parameter31_Message);
   Parameter31.length = temp;
   Parameter31.CRC = getMessageCrc(Parameter31_Message, Parameter31.length, 0);
   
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
  
   WDR();
   
   temp = sizeof(Parameter36_Message);
   Parameter36.length = temp;
   Parameter36.CRC = getMessageCrc(Parameter36_Message, Parameter36.length, 0);
  
   temp = sizeof(Parameter37_Message);
   Parameter37.length = temp;
   Parameter37.CRC = getMessageCrc(Parameter37_Message, Parameter37.length, 0);
  
   temp = sizeof(Parameter38_Message);
   Parameter38.length = temp;
   Parameter38.CRC = getMessageCrc(Parameter38_Message, Parameter38.length, 0);
   
   WDR();
   
   temp = sizeof(Parameter39_Message);
   Parameter39.length = temp;
   Parameter39.CRC = getMessageCrc(Parameter39_Message, Parameter39.length, 0);
  
   temp = sizeof(Parameter9D_Message);
   Parameter9D.length = temp;
   Parameter9D.CRC = getMessageCrc(Parameter9D_Message, Parameter9D.length, 0);
  
   temp = sizeof(Parameter9C_Message);
   Parameter9C.length = temp;
   Parameter9C.CRC = getMessageCrc(Parameter9C_Message, Parameter9C.length, 0);
   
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
/*   
   temp = sizeof(ParameterBoard_Message);
   ParameterBoard.length = temp;
   ParameterBoard.CRC = getMessageCrc(ParameterBoard_Message, ParameterBoard.length, 0);
  */ 
   temp = sizeof(ParameterSoftware_Message);
   ParameterSoftware.length = temp;
   ParameterSoftware.CRC = getMessageCrc(ParameterSoftware_Message, ParameterSoftware.length, 0);

   temp = sizeof(ParameterManu_Message);
   ParameterManu.length = temp;
   ParameterManu.CRC = getMessageCrc(ParameterManu_Message, ParameterManu.length, 0);
   
   WDR();
   
   temp = sizeof(ParamProductName_Message);
   ParamProductName.length = temp;
   ParamProductName.CRC = getMessageCrc(ParamProductName_Message, ParamProductName.length, 0);
    
   temp = sizeof(ParamManuName_Message);
   ParamManuName.length = temp;
   ParamManuName.CRC = getMessageCrc(ParamManuName_Message, ParamManuName.length, 0);
/*   
   temp = sizeof(ParamBoardRev_Message);
   ParamBoardRev.length = temp;
   ParamBoardRev.CRC = getMessageCrc1(ParamBoardRev_Message, ParamBoardRev.length, 0);
  */	
   temp = sizeof(ParamSoftwareRev_Message);
   ParamSoftwareRev.length = temp;
   ParamSoftwareRev.CRC = getMessageCrc1(ParamSoftwareRev_Message, ParamSoftwareRev.length, 0);
  	   
}
/********************************************************************/
// Function sends updates to dashboard at timed intervals. ie 
// when inputs are inserted or removed.
void CAN_TX_TIMER(void)
{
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

		  CANTX(MOB_buffer_free);
		  time_elasped = 0;
	   	  }
	   else if ((frame_count == 0) && (restore_start == NO)){
	   		PARAMETER_UPDATE();
	   		destination_address = CANADDR_TRAP;
			flags = 3;
			if (parameter_refresh == SDI_FORMAT){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x02;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x04;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   if (sdi_format == SD_FORMAT){  // SDI FORMAT
			   	  if (lock525){
				  	 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // SD
				  	 }
				  else if (lock625){
				     MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // SD
				  	 }
			   	  else{
				  	 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT8;  // SD
				  	 }
				  }
			   else if (sdi_format == HD_FORMAT){  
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
			   	  	 else{
				  	 	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT8;  // SD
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
			   	  	 else{
				  	 	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT8;  // SD
				  	 	  }
					 }
				  else{
				     MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT8;  // HD
				  	 }	
				  }
			   else{
			  	 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			  	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // NO LOCK
			  	 }
			   }

			else if (parameter_refresh == EMBEDDED_AUDIO){ 
		   	   flags = 2;
			   destination_address = GEAR_CONTROLLER;
			   message_type_response = BIT7 | CANMSG_GET_PARAM; 
			   message_type = CANMSG_GET_PARAM;
			   
			   mob_temp = NO_MOb_buffers-2;
			   MOb_buffer[mob_temp].buffer[1] = 2;
			   MOb_buffer[mob_temp].buffer[2] = 0x0F;
			   
			   if (create_message == YES){
			   	  MESSAGE_CREATOR_PARAMETER_2F_RESPONSE();
			   	  create_message = NO;
			   	  }
			
			   frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	   if (flags == 1)
			   	  create_message = YES;
		 	   }
			else if (parameter_refresh == EXTERNAL_AES){ 
		   	   flags = 2;
			   destination_address = GEAR_CONTROLLER;
			   message_type_response = BIT7 | CANMSG_GET_PARAM; 
			   message_type = CANMSG_GET_PARAM;
			   
			   mob_temp = NO_MOb_buffers-2;
			   MOb_buffer[mob_temp].buffer[1] = 2;
			   MOb_buffer[mob_temp].buffer[2] = 0x02;
			   
			   if (create_message == YES){
			   	  MESSAGE_CREATOR_PARAMETER_22_RESPONSE();
			   	  create_message = NO;
			   	  }
			
			   frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	   if (flags == 1)
			   	  create_message = YES;
		 	   }
			
			else if (parameter_refresh == AUDIO_GROUPS_ENABLED){
		 		 message_type_response = CANMSG_REPORT_PARAM;
	   		   	 length = 6;
		 		 //frame_count = 0;
		 		 MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 		 // OID for which the value will be provided
		 		 MOb_buffer[MOB_buffer_free].buffer[1] = 0x02; //0x02
				 MOb_buffer[MOB_buffer_free].buffer[2] = 0x05; //0x02
				 // data field length  = 2
		 		 MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 		 // value
		 		 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	 MOb_buffer[MOB_buffer_free].buffer[5] = audio_groups_enabled;  // SDI NO LOCK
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
			
			//CANTX(9);
			CANTX(MOB_buffer_free);
		  	time_elasped = 0;
	   
			}
	}
 else{
 	 time_elasped = 0;
	 }
}
/**********************************************************************/
// Function sends data to the card instantaneously and not at intervals.
// ie pressing save button.
 
void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index)
{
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
		 	 //CASCADE_LED_ON;
			 length = 1;
		 	 frame_count = 0;  // reset count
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
		 /*else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter22, Parameter22_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}*/
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ 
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
		 	frame_count = MultiFrameMessageTransmission(Parameter23, Parameter23_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){ 
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_24();
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){ 
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_25();
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter26, Parameter26_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter27, Parameter27_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x08)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter28, Parameter28_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x09)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter29, Parameter29_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x0A)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter2A, Parameter2A_Message, frame_count);
		 	mob_temp = MOB_index;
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
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){ 
		 	frame_count = MultiFrameMessageTransmission(ParameterProduct, ParameterProduct_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){ 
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
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){ 
		 	frame_count = MultiFrameMessageTransmission(ParameterBoard, ParameterBoard_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x0B)){ 
		 	frame_count = MultiFrameMessageTransmission(ParameterSoftware, ParameterSoftware_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x09) && (MOb_buffer[MOB_index].buffer[2] == 0x0c)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter9C, Parameter9C_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x09) && (MOb_buffer[MOB_index].buffer[2] == 0x0d)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter9D, Parameter9D_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){ 
		 	//frame_count = MultiFrameMessageTransmission(Parameter31, Parameter31_Message, frame_count);
		 	//mob_temp = MOB_index;
			if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_33(3,0);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ 
		 	//frame_count = MultiFrameMessageTransmission(Parameter31, Parameter31_Message, frame_count);
		 	//mob_temp = MOB_index;
			if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_33(3,1);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ 
		 	//frame_count = MultiFrameMessageTransmission(Parameter32, Parameter32_Message, frame_count);
		 	//mob_temp = MOB_index;
			if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_33(3,2);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	
		 	
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){ 
		 	//frame_count = MultiFrameMessageTransmission(Parameter33, Parameter33_Message, frame_count);
		 	//mob_temp = MOB_index;
			if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_33(3,3);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	
		 	
		 	}
 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){ 
		 	//frame_count = MultiFrameMessageTransmission(Parameter34, Parameter34_Message, frame_count);
		 	//mob_temp = MOB_index;
			if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_33(3,4);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	
		 	
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){ 
		 	//frame_count = MultiFrameMessageTransmission(Parameter35, Parameter35_Message, frame_count);
		 	//mob_temp = MOB_index;
			if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_33(3,5);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	
		 	
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){ 
		 	//frame_count = MultiFrameMessageTransmission(Parameter36, Parameter36_Message, frame_count);
		 	//mob_temp = MOB_index;
			if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_33(3,6);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	
		 	
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){ 
		 	//frame_count = MultiFrameMessageTransmission(Parameter37, Parameter37_Message, frame_count);
		 	//mob_temp = MOB_index;
			if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_33(3,7);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	
		 	
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x08)){ 
		 	//frame_count = MultiFrameMessageTransmission(Parameter38, Parameter38_Message, frame_count);
		 	//mob_temp = MOB_index;
			if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_33(3,8);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	
		 	
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x09)){ 
		 	//frame_count = MultiFrameMessageTransmission(Parameter39, Parameter39_Message, frame_count);
		 	//mob_temp = MOB_index;
			if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_33(3,9);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	
		 	
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x0A)){ 
		 	//frame_count = MultiFrameMessageTransmission(Parameter3A, Parameter3A_Message, frame_count);
		 	//mob_temp = MOB_index;
			if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_33(3,10);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	
		 	
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x0B)){ 
		 	//frame_count = MultiFrameMessageTransmission(Parameter3C, Parameter3C_Message, frame_count);
		 	//mob_temp = MOB_index;
			if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_33(3,11);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	
		 	
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x0C)){ 
		 	//frame_count = MultiFrameMessageTransmission(Parameter3C, Parameter3C_Message, frame_count);
		 	//mob_temp = MOB_index;
			if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_33(3,12);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	
		 	
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x0D)){ 
		 	//frame_count = MultiFrameMessageTransmission(Parameter3C, Parameter3C_Message, frame_count);
		 	//mob_temp = MOB_index;
			if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_33(3,13);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	
		 	
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x0E)){ 
		 	//frame_count = MultiFrameMessageTransmission(Parameter3C, Parameter3C_Message, frame_count);
		 	//mob_temp = MOB_index;
			if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_33(3,14);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	
		 	
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x0F)){ 
		 	//frame_count = MultiFrameMessageTransmission(Parameter3C, Parameter3C_Message, frame_count);
		 	//mob_temp = MOB_index;
			if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_33(3,15);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	
		 	
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){ 
		 	//frame_count = MultiFrameMessageTransmission(Parameter3C, Parameter3C_Message, frame_count);
		 	//mob_temp = MOB_index;
			if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_52(5,0);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	
		 	
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ 
		 	//frame_count = MultiFrameMessageTransmission(Parameter3C, Parameter3C_Message, frame_count);
		 	//mob_temp = MOB_index;
			if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_52(5,1);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	
		 	
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ 
		 	//frame_count = MultiFrameMessageTransmission(Parameter3C, Parameter3C_Message, frame_count);
		 	//mob_temp = MOB_index;
			if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_52(5,2);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	
		 	
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){ 
		 	//frame_count = MultiFrameMessageTransmission(Parameter3C, Parameter3C_Message, frame_count);
		 	//mob_temp = MOB_index;
			if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_52(5,3);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){ 
		 	//frame_count = MultiFrameMessageTransmission(Parameter3C, Parameter3C_Message, frame_count);
		 	//mob_temp = MOB_index;
			if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_54(5,4);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){ 
		 	//frame_count = MultiFrameMessageTransmission(Parameter3C, Parameter3C_Message, frame_count);
		 	//mob_temp = MOB_index;
			if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_54(5,5);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){ 
		 	//frame_count = MultiFrameMessageTransmission(Parameter3C, Parameter3C_Message, frame_count);
		 	//mob_temp = MOB_index;
			if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_52(5,6);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){ 
		 	//frame_count = MultiFrameMessageTransmission(Parameter3C, Parameter3C_Message, frame_count);
		 	//mob_temp = MOB_index;
			if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_52(5,7);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x08)){ 
		 	//frame_count = MultiFrameMessageTransmission(Parameter3C, Parameter3C_Message, frame_count);
		 	//mob_temp = MOB_index;
			if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_52(5,8);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x09)){ 
		 	//frame_count = MultiFrameMessageTransmission(Parameter3C, Parameter3C_Message, frame_count);
		 	//mob_temp = MOB_index;
			if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_52(5,9);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){ 
		 	//frame_count = MultiFrameMessageTransmission(Parameter31, Parameter31_Message, frame_count);
		 	//mob_temp = MOB_index;
			if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_43(4,0);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ 
		 	//frame_count = MultiFrameMessageTransmission(Parameter31, Parameter31_Message, frame_count);
		 	//mob_temp = MOB_index;
			if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_43(4,1);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ 
		 	//frame_count = MultiFrameMessageTransmission(Parameter32, Parameter32_Message, frame_count);
		 	//mob_temp = MOB_index;
			if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_43(4,2);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	
		 	
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){ 
		 	//frame_count = MultiFrameMessageTransmission(Parameter33, Parameter33_Message, frame_count);
		 	//mob_temp = MOB_index;
			if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_43(4,3);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	
		 	
		 	}
 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){ 
		 	//frame_count = MultiFrameMessageTransmission(Parameter34, Parameter34_Message, frame_count);
		 	//mob_temp = MOB_index;
			if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_43(4,4);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	
		 	
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){ 
		 	//frame_count = MultiFrameMessageTransmission(Parameter35, Parameter35_Message, frame_count);
		 	//mob_temp = MOB_index;
			if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_43(4,5);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	
		 	
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){ 
		 	//frame_count = MultiFrameMessageTransmission(Parameter36, Parameter36_Message, frame_count);
		 	//mob_temp = MOB_index;
			if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_43(4,6);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	
		 	
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){ 
		 	//frame_count = MultiFrameMessageTransmission(Parameter37, Parameter37_Message, frame_count);
		 	//mob_temp = MOB_index;
			if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_43(4,7);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	
		 	
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x08)){ 
		 	//frame_count = MultiFrameMessageTransmission(Parameter38, Parameter38_Message, frame_count);
		 	//mob_temp = MOB_index;
			if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_43(4,8);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	
		 	
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x09)){ 
		 	//frame_count = MultiFrameMessageTransmission(Parameter39, Parameter39_Message, frame_count);
		 	//mob_temp = MOB_index;
			if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_43(4,9);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	
		 	
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x0A)){ 
		 	//frame_count = MultiFrameMessageTransmission(Parameter3A, Parameter3A_Message, frame_count);
		 	//mob_temp = MOB_index;
			if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_43(4,10);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	
		 	
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x0B)){ 
		 	//frame_count = MultiFrameMessageTransmission(Parameter3C, Parameter3C_Message, frame_count);
		 	//mob_temp = MOB_index;
			if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_43(4,11);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	
		 	
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x0C)){ 
		 	//frame_count = MultiFrameMessageTransmission(Parameter3C, Parameter3C_Message, frame_count);
		 	//mob_temp = MOB_index;
			if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_43(4,12);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	
		 	
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x0D)){ 
		 	//frame_count = MultiFrameMessageTransmission(Parameter3C, Parameter3C_Message, frame_count);
		 	//mob_temp = MOB_index;
			if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_43(4,13);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	
		 	
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x0E)){ 
		 	//frame_count = MultiFrameMessageTransmission(Parameter3C, Parameter3C_Message, frame_count);
		 	//mob_temp = MOB_index;
			if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_43(4,14);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	
		 	
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x0F)){ 
		 	//frame_count = MultiFrameMessageTransmission(Parameter3C, Parameter3C_Message, frame_count);
		 	//mob_temp = MOB_index;
			if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_43(4,15);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	
		 	
		 	}
		 
		 else{
		 	 //CASCADE_LED_ON;
			 length = 1;
		 	 frame_count = 0;  // reset count
		 	  // return code
		 	 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
		 	 }
		 
			 
		 break;

	case CANMSG_GET_PARAM:
		 message_type_response = (CANMSG_RESPONSE | message_type);
	 	 if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_22_RESPONSE();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	  }
	 	 
/*		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){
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
			}*/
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
		 	if (sdi_format == SD_FORMAT){  // SDI FORMAT
			   	  if (lock525){
				  	 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // SD
				  	 }
				  else if (lock625){
				     MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // SD
				  	 }
			   	  else{
				  	 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT8;  // SD
				  	 }
				  }
			   else if (sdi_format == HD_FORMAT){  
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
				  }
			   else{
			  	 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
		   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // NO LOCK
			  	 }
			    
			}
/*		else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){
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
			}*/
			
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){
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
			   	  if (lock525){
				  	 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // SD
				  	 }
				  else if (lock625){
				     MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // SD
				  	 }
			   	  else{
				  	 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT8;  // SD
				  	 }
				  }
			   else if (sdi_format == HD_FORMAT){  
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
				  }
			   else{
			  	 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
		   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // NO LOCK
			  	 }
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
		 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			MOb_buffer[MOB_buffer_free].buffer[5] = audio_groups_enabled;  // NO LOCK
			}
		 
/*		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){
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
			}*/
		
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
	 	 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = (emb_aes1_cha+1) >> 1; // GROUP 2 SELECTOR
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
			MOb_buffer[MOB_buffer_free].buffer[5] = emb_aes1_chb; // GROUP 2 SELECTOR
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
			MOb_buffer[MOB_buffer_free].buffer[5] = (emb_aes2_cha+1) >> 1;  // GROUP 1 SELECTOR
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
			MOb_buffer[MOB_buffer_free].buffer[5] = emb_aes2_chb;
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
 		    MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			MOb_buffer[MOB_buffer_free].buffer[5] = (emb_aes3_cha+1) >> 1;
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
		    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			MOb_buffer[MOB_buffer_free].buffer[5] = emb_aes3_chb;  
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
			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			MOb_buffer[MOB_buffer_free].buffer[5] = (emb_aes4_cha+1) >> 1;
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = emb_aes4_chb;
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
 		    MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			MOb_buffer[MOB_buffer_free].buffer[5] = (emb_aes5_cha+1) >> 1;
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x09)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = emb_aes5_chb;  // GROUP 2 SELECTOR
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x0A)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = (emb_aes6_cha+1) >> 1;  
			}
		
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x0B)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = emb_aes6_chb;  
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
			MOb_buffer[MOB_buffer_free].buffer[5] = (emb_aes7_cha+1) >> 1;  
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x0d)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = emb_aes7_chb;  
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x0e)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = (emb_aes8_cha+1) >> 1;  
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x0f)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = emb_aes8_chb;  
			}
		
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){ 
		 	  frame_count = MultiFrameMessageTransmission(ParamProductName, ParamProductName_Message, frame_count);
		 	  mob_temp = MOB_index;
		 	  }

		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){ 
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

		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){ 
		      frame_count = MultiFrameMessageTransmission1(ParamBoardRev, ParamBoardRev_Message, frame_count);
		 	  mob_temp = MOB_index;
		 	  }

		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x0B)){ 
		      frame_count = MultiFrameMessageTransmission1(ParamSoftwareRev, ParamSoftwareRev_Message, frame_count);
		 	  mob_temp = MOB_index;
		 	  }
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_52_RESPONSE(5,0);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	  }
	 	 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_52_RESPONSE(5,1);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	  }
	 	 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_52_RESPONSE(5,2);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	  }
	 	 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_52_RESPONSE(5,3);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	  }
	 	 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_54_RESPONSE(5,4);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	  }
	 	 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_54_RESPONSE(5,5);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	  }
	 	 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_52_RESPONSE(5,6);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	  }
	 	 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_52_RESPONSE(5,7);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	  }
	 	 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x08)){
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_52_RESPONSE(5,8);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	  }
	 	 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x09)){
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_52_RESPONSE(5,9);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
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
			MOb_buffer[MOB_buffer_free].buffer[5] = auto_src[0]; // GROUP 2 SELECTOR
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = emb_aes1_chb; // GROUP 2 SELECTOR
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = auto_src[1];  // GROUP 1 SELECTOR
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = emb_aes2_chb;
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = auto_src[2];
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = emb_aes3_chb;  
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = auto_src[3];
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = emb_aes4_chb;
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x08)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = auto_src[4];
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x09)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = emb_aes5_chb;  // GROUP 2 SELECTOR
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x0A)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = auto_src[5];  
			}
		
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x0B)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = auto_src[6];  
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x0C)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = auto_src[6];  
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x0d)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = emb_aes7_chb;  
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x0e)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = auto_src[7];  
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x0f)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = emb_aes8_chb;  
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x09) && (MOb_buffer[MOB_index].buffer[2] == 0x0C)){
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
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x09) && (MOb_buffer[MOB_index].buffer[2] == 0x0D)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = swap;  
			}
		
		 else{
		 	 //CASCADE_LED_ON;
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
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){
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
			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			   MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];
			   emb_aes1_cha = MOb_buffer[MOB_index].buffer[5];
			   }
			else{
			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			   MOb_buffer[MOB_buffer_free].buffer[5] = emb_aes1_cha;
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
			emb_aes1_chb = MOb_buffer[MOB_index].buffer[5];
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
			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			   MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];
			   emb_aes2_cha = MOb_buffer[MOB_index].buffer[5];
			   }
			else{
			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			   MOb_buffer[MOB_buffer_free].buffer[5] = emb_aes2_cha;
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
			MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];  
			emb_aes2_chb = MOb_buffer[MOB_index].buffer[5];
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
			if (dashboard_enabled){
			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			   MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];
			   emb_aes3_cha = MOb_buffer[MOB_index].buffer[5];
			   }
			else{
			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			   MOb_buffer[MOB_buffer_free].buffer[5] = emb_aes3_cha;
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
			MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];  
			emb_aes3_chb = MOb_buffer[MOB_index].buffer[5];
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
			if (dashboard_enabled){
			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			   MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];
			   emb_aes4_cha = MOb_buffer[MOB_index].buffer[5];
			   }
			else{
			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			   MOb_buffer[MOB_buffer_free].buffer[5] = emb_aes4_cha;
			   }
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){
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
			emb_aes4_chb = MOb_buffer[MOB_index].buffer[5];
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
			if (dashboard_enabled){
			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			   MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];
			   emb_aes5_cha = MOb_buffer[MOB_index].buffer[5];
			   }
			else{
			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			   MOb_buffer[MOB_buffer_free].buffer[5] = emb_aes5_cha;
			   }
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x09)){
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
			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			   MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];
			   emb_aes5_cha = MOb_buffer[MOB_index].buffer[5];
			   }
			else{
			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			   MOb_buffer[MOB_buffer_free].buffer[5] = emb_aes5_cha;
			   }
			}
		 
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x0A)){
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
			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			   MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];
			   emb_aes6_cha = MOb_buffer[MOB_index].buffer[5];
			   }
			else{
			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			   MOb_buffer[MOB_buffer_free].buffer[5] = emb_aes6_cha;
			   }
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x0B)){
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
			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			   MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];
			   emb_aes6_cha = MOb_buffer[MOB_index].buffer[5];
			   }
			else{
			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			   MOb_buffer[MOB_buffer_free].buffer[5] = emb_aes6_cha;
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
			if (dashboard_enabled){
			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			   MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];
			   emb_aes7_cha = MOb_buffer[MOB_index].buffer[5];
			   }
			else{
			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			   MOb_buffer[MOB_buffer_free].buffer[5] = emb_aes7_cha;
			   }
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
			if (dashboard_enabled){
			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			   MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];
			   emb_aes7_cha = MOb_buffer[MOB_index].buffer[5];
			   }
			else{
			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			   MOb_buffer[MOB_buffer_free].buffer[5] = emb_aes7_cha;
			   }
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
			if (dashboard_enabled){
			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			   MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];
			   emb_aes8_cha = MOb_buffer[MOB_index].buffer[5];
			   }
			else{
			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			   MOb_buffer[MOB_buffer_free].buffer[5] = emb_aes8_cha;
			   }
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x0F)){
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
			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			   MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];
			   emb_aes8_cha = MOb_buffer[MOB_index].buffer[5];
			   }
			else{
			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			   MOb_buffer[MOB_buffer_free].buffer[5] = emb_aes8_cha;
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
			//MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			//MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];
			//emb_aes1_cha = (MOb_buffer[MOB_index].buffer[5]*2)-1;
			//emb_aes1_chb = emb_aes1_cha+1;
			if (dashboard_enabled == YES){
			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			   MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];  
			   auto_src[0] = MOb_buffer[MOB_index].buffer[5];
			   }
			else{
			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			   MOb_buffer[MOB_buffer_free].buffer[5] = auto_src[0];  
			   }
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){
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
			emb_aes1_chb = MOb_buffer[MOB_index].buffer[5];
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){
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
			   auto_src[1] = MOb_buffer[MOB_index].buffer[5];
			   }
			else{
			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			   MOb_buffer[MOB_buffer_free].buffer[5] = auto_src[1];  
			   }
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){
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
			emb_aes2_chb = MOb_buffer[MOB_index].buffer[5];
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){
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
			   auto_src[2] = MOb_buffer[MOB_index].buffer[5];
			   }
			else{
			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			   MOb_buffer[MOB_buffer_free].buffer[5] = auto_src[2];  
			   }
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){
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
			emb_aes3_chb = MOb_buffer[MOB_index].buffer[5];
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){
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
			   auto_src[3] = MOb_buffer[MOB_index].buffer[5];
			   }
			else{
			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			   MOb_buffer[MOB_buffer_free].buffer[5] = auto_src[3];  
			   }
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){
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
			emb_aes4_chb = MOb_buffer[MOB_index].buffer[5];
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x08)){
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
			   auto_src[4] = MOb_buffer[MOB_index].buffer[5];
			   }
			else{
			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			   MOb_buffer[MOB_buffer_free].buffer[5] = auto_src[4];  
			   }
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x09)){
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
			emb_aes5_chb = MOb_buffer[MOB_index].buffer[5];
			}
		 
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x0A)){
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
			   auto_src[5] = MOb_buffer[MOB_index].buffer[5];
			   }
			else{
			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			   MOb_buffer[MOB_buffer_free].buffer[5] = auto_src[5];  
			   }
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x0B)){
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
			emb_aes6_chb = MOb_buffer[MOB_index].buffer[5];
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x0C)){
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
			   auto_src[6] = MOb_buffer[MOB_index].buffer[5];
			   }
			else{
			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			   MOb_buffer[MOB_buffer_free].buffer[5] = auto_src[6];  
			   }
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x0D)){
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
			emb_aes7_chb = MOb_buffer[MOB_index].buffer[5];
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x0E)){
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
			   auto_src[7] = MOb_buffer[MOB_index].buffer[5];
			   }
			else{
			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			   MOb_buffer[MOB_buffer_free].buffer[5] = auto_src[7];  
			   }
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x0F)){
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
			emb_aes8_chb = MOb_buffer[MOB_index].buffer[5];
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x09) && (MOb_buffer[MOB_index].buffer[2] == 0x0C)){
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
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x09) && (MOb_buffer[MOB_index].buffer[2] == 0x0D)){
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
			swap = (MOb_buffer[MOB_index].buffer[5]);
			}
		else{
		 	 //CASCADE_LED_ON;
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
		 	  //CASCADE_LED_ON;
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
		 	MOb_buffer[MOB_buffer_free].buffer[2] = 0x00;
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
		 	  //CASCADE_LED_ON;
			  length = 1;
		 	 frame_count = 0;  // reset count
		 	  // return code
		 	 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
		 	 }
		 break;
	case CANMSG_GET_MENU_NAME:
		 message_type_response = (CANMSG_RESPONSE | message_type);
		 if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){ //checking which menu
		 	frame_count = MultiFrameMessageTransmission(MenuName, MenuName_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ //checking which menu
		 	frame_count = MultiFrameMessageTransmission(MenuName1, MenuName1_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ //checking which menu
		 	frame_count = MultiFrameMessageTransmission(MenuName0, MenuName0_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
/*		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ //checking which menu
		 	frame_count = MultiFrameMessageTransmission(MenuName2, MenuName2_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ //checking which menu
		 	frame_count = MultiFrameMessageTransmission(MenuName3, MenuName3_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}*/
		 else{
		 	  //CASCADE_LED_ON;
			  length = 1;
		 	 frame_count = 0;  // reset count
		 	  // return code
		 	 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
		 	 }
		 break;
	case CANMSG_GET_MENU_OIDS:
		 message_type_response = (CANMSG_RESPONSE | message_type);
		 if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){ //checking which menu
		 	frame_count = MultiFrameMessageTransmission(Menu0OID, Menu0OID_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ //checking which menu
		 	frame_count = MultiFrameMessageTransmission(Menu1OID, Menu1OID_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ //checking which menu
		 	frame_count = MultiFrameMessageTransmission(Menu2OID, Menu2OID_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
/*		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ //checking which menu
		 	frame_count = MultiFrameMessageTransmission(Menu3OID, Menu3OID_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ //checking which menu
		 	frame_count = MultiFrameMessageTransmission(Menu4OID, Menu4OID_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}*/
		 else {
		 	  //CASCADE_LED_ON;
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
	default:
	 	message_type_response = (CANMSG_RESPONSE | message_type);
		//CASCADE_LED_ON;
		length = 1;
  	    frame_count = 0;  // reset count
		// return code
		MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
		}
}
/*******************************************************************************/
//#define P21_ENTRIES 16
//#define P21_ENTRIES	  10

void MESSAGE_CREATOR_PARAMETER_24(void)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 0;
 __flash char *p = "SDI";
 
 //int string_length_entries[P21_ENTRIES];
 //int value[P21_ENTRIES];
 //__flash char *p_entries[P21_ENTRIES];
 
 string_length_parameter = cstrlen(p);
 
 p24_entries[0] = "Unlocked";
 p24_value[0] = 0x0002;
 p24_string_length_entries[0] = cstrlen(p24_entries[0]);
 
 p24_entries[1] = "SD 525";
 p24_value[1] = 0x0100;
 p24_string_length_entries[1] = cstrlen(p24_entries[1]);
 
 p24_entries[2] = "SD 625";
 p24_value[2] = 0x0200;
 p24_string_length_entries[2] = cstrlen(p24_entries[2]);
 
 p24_entries[3] = "HD 1080i/50";
 p24_value[3] = 0x0300;
 p24_string_length_entries[3] = cstrlen(p24_entries[3]);
 
 p24_entries[4] = "HD 1080i/59.94";
 p24_value[4] = 0x0400;
 p24_string_length_entries[4] = cstrlen(p24_entries[4]);
 
 p24_entries[5] = "HD 1080i/60";
 p24_value[5] = 0x0500;
 p24_string_length_entries[5] = cstrlen(p24_entries[5]);
 
 p24_entries[6] = "HD 720p/59.94";
 p24_value[6] = 0x0600;
 p24_string_length_entries[6] = cstrlen(p24_entries[6]);
 
 p24_entries[7] = "HD 720p/60";
 p24_value[7] = 0x0700;
 p24_string_length_entries[7] = cstrlen(p24_entries[7]);
 
 p24_entries[8] = "Locked";
 p24_value[8] = 0x0800;
 p24_string_length_entries[8] = cstrlen(p24_entries[8]);
 
 p24_entries[9] = "HD 1080p/29.97";
 p24_value[9] = 0x0900;
 p24_string_length_entries[9] = cstrlen(p24_entries[9]);
 
 p24_entries[10] = "HD 1080p/24";
 p24_value[10] = 0x0A00;
 p24_string_length_entries[10] = cstrlen(p24_entries[10]);
 
 p24_entries[11] = "HD 1080p/23.98";
 p24_value[11] = 0x0B00;
 p24_string_length_entries[11] = cstrlen(p24_entries[11]);
 
 p24_entries[12] = "HD 720p/23.98";
 p24_value[12] = 0x0C00;
 p24_string_length_entries[12] = cstrlen(p24_entries[12]);
 
 p24_entries[13] = "HD 720p/24";
 p24_value[13] = 0x0D00;
 p24_string_length_entries[13] = cstrlen(p24_entries[13]);

 p24_entries[14] = "HD 1080p/30";
 p24_value[14] = 0x0E00;
 p24_string_length_entries[14] = cstrlen(p24_entries[14]);
 
 p24_entries[15] = "HD 1080p/25";
 //p24_entries[15] = "HD";
 p24_value[15] = 0x0F00;
 p24_string_length_entries[15] = cstrlen(p24_entries[15]);

 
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
 j = 0;
 message_counter = 0;
// while (j < P21_ENTRIES){
 while (message_counter < P21_ENTRIES){  
	  WDR();
	  *(Current_Message + offset + running_total + 0) = (p24_value[message_counter] & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (p24_value[message_counter] & 0x00FF);  
 	  *(Current_Message + offset + running_total + 2) = p24_string_length_entries[message_counter] + 1;  
 	  i = 0;
	  while (i < p24_string_length_entries[message_counter]){
 	   		WDR();
	   		*(Current_Message + offset + running_total + 3 + i) = *(p24_entries[message_counter]+i);
	   		i++;
	   		}
 	  *(Current_Message + offset + running_total + 3 + i) = NULL;
	  running_total = running_total + i + 4;
	  message_counter++;
 	  }
	   
 *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
 *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
 
 Current_Message_Parameter.length = *(Current_Message + 3) +4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
}
/*******************************************************************************/
#define P25_ENTRIES 4
void MESSAGE_CREATOR_PARAMETER_25(void)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 0;
 __flash char *p = "Number of Groups Enabled";
 
 int string_length_entries[P25_ENTRIES];
 int value[P25_ENTRIES];
 __flash char *p_entries[P25_ENTRIES];
 
 string_length_parameter = cstrlen(p);
 
 p_entries[0] = "1";
 value[0] = 0x0000;
 string_length_entries[0] = cstrlen(p_entries[0]);
 
 p_entries[1] = "2";
 value[1] = 0x0001;
 string_length_entries[1] = cstrlen(p_entries[1]);
 
 p_entries[2] = "3";
 value[2] = 0x0002;
 string_length_entries[2] = cstrlen(p_entries[2]);
 
 p_entries[3] = "4";
 value[3] = 0x0003;
 string_length_entries[3] = cstrlen(p_entries[3]);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x02;
 *(Current_Message + 2) = 0x05;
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
 *(Current_Message + 11 + string_length_parameter + 3) = P25_ENTRIES;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 while (j < P25_ENTRIES){
 	  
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
 *(Current_Message + 6) = 0;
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
/*****************************************************************************/
void MESSAGE_CREATOR_PARAMETER_2F_RESPONSE(void)
{
 int string_length, i = 0;
 //char *p = "EEPP  ----  ----  ----";
 char p[23];
 
  
 //string_length = strlen(p);
 string_length = 22;
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x02;
 *(Current_Message + 2) = 0x0F;
 *(Current_Message + 3) = string_length + 1;
 //*(Current_Message + 4) = "www.ward-beck.com";
 
 if (aes_lock1 == PCM){
 	p[0] = chP;
	p[1] = chP;
	}
 else if (aes_lock1 == COMPRESSED){
 	p[0] = chC;
	p[1] = chC;
	}
 else if (aes_lock1 == DOLBY_AC3){
 	p[0] = chD;
	p[1] = chD;
	}
 else if (aes_lock1 == DOLBY_E){
 	p[0] = chE;
	p[1] = chE;
	}
 else{
 	p[0] = DASH;
	p[1] = DASH;
	}
 
 if (aes_lock2 == PCM){
 	*(p+2) = chP;
	*(p+3) = chP;
	}
 else if (aes_lock2 == COMPRESSED){
 	*(p+2) = chC;
	*(p+3) = chC;
	}
 else if (aes_lock2 == DOLBY_AC3){
 	*(p+2) = chD;
	*(p+3) = chD;
	}
 else if (aes_lock2 == DOLBY_E){
 	*(p+2) = chE;
	*(p+3) = chE;
	}
 else{
 	*(p+2) = DASH;
	*(p+3) = DASH;
	}
 
 *(p+4) = SPACE;
 *(p+5) = SPACE;
 
 if (aes_lock3 == PCM){
 	*(p+6) = chP;
	*(p+7) = chP;
	}
 else if (aes_lock3 == COMPRESSED){
 	*(p+6) = chC;
	*(p+7) = chC;
	}
 else if (aes_lock3 == DOLBY_AC3){
 	*(p+6) = chD;
	*(p+7) = chD;
	}
 else if (aes_lock3 == DOLBY_E){
 	*(p+6) = chE;
	*(p+7) = chE;
	}
 else{
 	*(p+6) = DASH;
	*(p+7) = DASH;
	}

 if (aes_lock4 == PCM){
 	*(p+8) = chP;
	*(p+9) = chP;
	}
 else if (aes_lock4 == COMPRESSED){
 	*(p+8) = chC;
	*(p+9) = chC;
	}
 else if (aes_lock4 == DOLBY_AC3){
 	*(p+8) = chD;
	*(p+9) = chD;
	}
 else if (aes_lock4 == DOLBY_E){
 	*(p+8) = chE;
	*(p+9) = chE;
	}
 else{
 	*(p+8) = DASH;
	*(p+9) = DASH;
	}
 
 *(p+10) = SPACE;
 *(p+11) = SPACE;

 if (aes_lock5 == PCM){
 	*(p+12) = chP;
	*(p+13) = chP;
	}
 else if (aes_lock5 == COMPRESSED){
 	*(p+12) = chC;
	*(p+13) = chC;
	}
 else if (aes_lock5 == DOLBY_AC3){
 	*(p+12) = chD;
	*(p+13) = chD;
	}
 else if (aes_lock5 == DOLBY_E){
 	*(p+12) = chE;
	*(p+13) = chE;
	}
 else{
 	*(p+12) = DASH;
	*(p+13) = DASH;
	}
 
 if (aes_lock6 == PCM){
 	*(p+14) = chP;
	*(p+15) = chP;
	}
 else if (aes_lock6 == COMPRESSED){
 	*(p+14) = chC;
	*(p+15) = chC;
	}
 else if (aes_lock6 == DOLBY_AC3){
 	*(p+14) = chD;
	*(p+15) = chD;
	}
 else if (aes_lock6 == DOLBY_E){
 	*(p+14) = chE;
	*(p+15) = chE;
	}
 else{
 	*(p+14) = DASH;
	*(p+15) = DASH;
	}
 
 *(p+16) = SPACE;
 *(p+17) = SPACE;

 if (aes_lock7 == PCM){
 	*(p+18) = chP;
	*(p+19) = chP;
	}
 else if (aes_lock7 == COMPRESSED){
 	*(p+18) = chC;
	*(p+19) = chC;
	}
 else if (aes_lock7 == DOLBY_AC3){
 	*(p+18) = chD;
	*(p+19) = chD;
	}
 else if (aes_lock7 == DOLBY_E){
 	*(p+18) = chE;
	*(p+19) = chE;
	}
 else{
 	*(p+18) = DASH;
	*(p+19) = DASH;
	}
 
 if (aes_lock8 == PCM){
 	*(p+20) = chP;
	*(p+21) = chP;
	}
 else if (aes_lock8 == COMPRESSED){
 	*(p+20) = chC;
	*(p+21) = chC;
	}
 else if (aes_lock8 == DOLBY_AC3){
 	*(p+20) = chD;
	*(p+21) = chD;
	}
 else if (aes_lock8 == DOLBY_E){
 	*(p+20) = chE;
	*(p+21) = chE;
	}
 else{
 	*(p+20) = DASH;
	*(p+21) = DASH;
	}
 
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
}
/******************************************************************************/
#define P22_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_22(void)
{
 int string_length, i = 0;
 char version_number = 2;
 __flash char *p = "External AES Inputs";
 
 string_length = cstrlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x02;
 *(Current_Message + 2) = 0x02;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = STRING_PARAM_TYPE;
 *(Current_Message + 6) = 0;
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
/*****************************************************************************/
void MESSAGE_CREATOR_PARAMETER_22_RESPONSE(void)
{
 int string_length, i = 0;
 //char *p = "EEPP  ----  ----  ----";
 char p[23];
 
  
 //string_length = strlen(p);
 string_length = 22;

 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x02;
 *(Current_Message + 2) = 0x02;
 *(Current_Message + 3) = string_length + 1;
 //*(Current_Message + 4) = "www.ward-beck.com";
 
 if (aes1_lock == PCM){
 	*(p+0) = chP;
	*(p+1) = chP;
	}
 else if (aes1_lock == COMPRESSED){
 	*(p+0) = chC;
	*(p+1) = chC;
	}
 else if (aes1_lock == DOLBY_AC3){
 	*(p+0) = chD;
	*(p+1) = chD;
	}
 else if (aes1_lock == DOLBY_E){
 	*(p+0) = chE;
	*(p+1) = chE;
	}
 else{
 	*(p+0) = DASH;
	*(p+1) = DASH;
	}
 
 if (aes2_lock == PCM){
 	*(p+2) = chP;
	*(p+3) = chP;
	}
 else if (aes2_lock == COMPRESSED){
 	*(p+2) = chC;
	*(p+3) = chC;
	}
 else if (aes2_lock == DOLBY_AC3){
 	*(p+2) = chD;
	*(p+3) = chD;
	}
 else if (aes2_lock == DOLBY_E){
 	*(p+2) = chE;
	*(p+3) = chE;
	}
 else{
 	*(p+2) = DASH;
	*(p+3) = DASH;
	}
 
 *(p+4) = SPACE;
 *(p+5) = SPACE;
 

 if (aes3_lock == PCM){
 	*(p+6) = chP;
	*(p+7) = chP;
	}
 else if (aes3_lock == COMPRESSED){
 	*(p+6) = chC;
	*(p+7) = chC;
	}
 else if (aes3_lock == DOLBY_AC3){
 	*(p+6) = chD;
	*(p+7) = chD;
	}
 else if (aes3_lock == DOLBY_E){
 	*(p+6) = chE;
	*(p+7) = chE;
	}
 else{
 	*(p+6) = DASH;
	*(p+7) = DASH;
	}

 if (aes4_lock == PCM){
 	*(p+8) = chP;
	*(p+9) = chP;
	}
 else if (aes4_lock == COMPRESSED){
 	*(p+8) = chC;
	*(p+9) = chC;
	}
 else if (aes4_lock == DOLBY_AC3){
 	*(p+8) = chD;
	*(p+9) = chD;
	}
 else if (aes4_lock == DOLBY_E){
 	*(p+8) = chE;
	*(p+9) = chE;
	}
 else{
 	*(p+8) = DASH;
	*(p+9) = DASH;
	}
 *(p+10) = SPACE;
 *(p+11) = SPACE;


 if (aes5_lock == PCM){
 	*(p+12) = chP;
	*(p+13) = chP;
	}
 else if (aes5_lock == COMPRESSED){
 	*(p+12) = chC;
	*(p+13) = chC;
	}
 else if (aes5_lock == DOLBY_AC3){
 	*(p+12) = chD;
	*(p+13) = chD;
	}
 else if (aes5_lock == DOLBY_E){
 	*(p+12) = chE;
	*(p+13) = chE;
	}
 else{
 	*(p+12) = DASH;
	*(p+13) = DASH;
	}
 
 if (aes6_lock == PCM){
 	*(p+14) = chP;
	*(p+15) = chP;
	}
 else if (aes6_lock == COMPRESSED){
 	*(p+14) = chC;
	*(p+15) = chC;
	}
 else if (aes6_lock == DOLBY_AC3){
 	*(p+14) = chD;
	*(p+15) = chD;
	}
 else if (aes6_lock == DOLBY_E){
 	*(p+14) = chE;
	*(p+15) = chE;
	}
 else{
 	*(p+14) = DASH;
	*(p+15) = DASH;
	}
 
 *(p+16) = SPACE;
 *(p+17) = SPACE;

 if (aes7_lock == PCM){
 	*(p+18) = chP;
	*(p+19) = chP;
	}
 else if (aes7_lock == COMPRESSED){
 	*(p+18) = chC;
	*(p+19) = chC;
	}
 else if (aes7_lock == DOLBY_AC3){
 	*(p+18) = chD;
	*(p+19) = chD;
	}
 else if (aes7_lock == DOLBY_E){
 	*(p+18) = chE;
	*(p+19) = chE;
	}
 else{
 	*(p+18) = DASH;
	*(p+19) = DASH;
	}
 
 if (aes8_lock == PCM){
 	*(p+20) = chP;
	*(p+21) = chP;
	}
 else if (aes8_lock == COMPRESSED){
 	*(p+20) = chC;
	*(p+21) = chC;
	}
 else if (aes8_lock == DOLBY_AC3){
 	*(p+20) = chD;
	*(p+21) = chD;
	}
 else if (aes8_lock == DOLBY_E){
 	*(p+20) = chE;
	*(p+21) = chE;
	}
 else{
 	*(p+20) = DASH;
	*(p+21) = DASH;
	}

 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
}
/*******************************************************************************/
// function not used yet.  find out if fpga supports this functionality.
#define P33_ENTRIES 4
void MESSAGE_CREATOR_PARAMETER_33(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2, choices = 2;
 __flash char *p;
/* __flash char *p1 = "Embedded AES1 chA Output";
 __flash char *p2 = "Embedded AES1 chB Output";
 __flash char *p3 = "Embedded AES2 chA Output";
 __flash char *p4 = "Embedded AES2 chB Output";
 __flash char *p5 = "Embedded AES3 chA Output";
 __flash char *p6 = "Embedded AES3 chB Output";
 __flash char *p7 = "Embedded AES4 chA Output";
 __flash char *p8 = "Embedded AES4 chB Output";
 __flash char *p9 = "Embedded AES5 chA Output";
 __flash char *p10 = "Embedded AES5 chB Output";
 __flash char *p11 = "Embedded AES6 chA Output";
 __flash char *p12 = "Embedded AES6 chB Output";
 __flash char *p13 = "Embedded AES7 chA Output";
 __flash char *p14 = "Embedded AES7 chB Output";
 __flash char *p15 = "Embedded AES8 chA Output";
 __flash char *p16 = "Embedded AES8 chB Output";
 */
 __flash char *p1 = " ";
 __flash char *p2 = " ";
 __flash char *p3 = " ";
 __flash char *p4 = " ";
 __flash char *p5 = " ";
 __flash char *p6 = " ";
 __flash char *p7 = " ";
 __flash char *p8 = " ";
 __flash char *p9 = " ";
 __flash char *p10 = " ";
 __flash char *p11 = " ";
 __flash char *p12 = " ";
 __flash char *p13 = " ";
 __flash char *p14 = " ";
 __flash char *p15 = " ";
 __flash char *p16 = " ";
 
 int string_length_entries;
 int value[P33_ENTRIES];
 __flash char *p_entries[P33_ENTRIES];
 
 if (OID2 == 0)
 	p = p1;
 else if (OID2 == 1)
 	p = p2;
 else if (OID2 == 2)
 	p = p3;
 else if (OID2 == 3)
 	p = p4;
 else if (OID2 == 4)
 	p = p5;
 else if (OID2 == 5)
 	p = p6;
 else if (OID2 == 6)
 	p = p7;
 else if (OID2 == 7)
 	p = p8;
 else if (OID2 == 8)
 	p = p9;
 else if (OID2 == 9)
 	p = p10;
 else if (OID2 == 10)
 	p = p11;
 else if (OID2 == 11)
 	p = p12;
 else if (OID2 == 12)
 	p = p13;
 else if (OID2 == 13)
 	p = p14;
 else if (OID2 == 14)
 	p = p15;
 else if (OID2 == 15)
 	p = p16;
 
 string_length_parameter = cstrlen(p);
 
 /*p_entries[0] = "Mute";
 p_entries[1] = "AES1 chA";
 p_entries[2] = "AES1 chB";
 p_entries[3] = "AES2 chA";
 p_entries[4] = "AES2 chB";
 p_entries[5] = "AES3 chA";
 p_entries[6] = "AES3 chB";
 p_entries[7] = "AES4 chA";
 p_entries[8] = "AES4 chB";
 p_entries[9] = "AES5 chA";
 p_entries[10] = "AES5 chB";
 p_entries[11] = "AES6 chA";
 p_entries[12] = "AES6 chB";
 p_entries[13] = "AES7 chA";
 p_entries[14] = "AES7 chB";
 p_entries[15] = "AES8 chA";
 p_entries[16] = "AES8 chB";
 p_entries[17] = "EmbAES1 chA";
 p_entries[18] = "EmbAES1 chB";
 p_entries[19] = "EmbAES2 chA";
 p_entries[20] = "EmbAES2 chB";
 p_entries[21] = "EmbAES3 chA";
 p_entries[22] = "EmbAES3 chB";
 p_entries[23] = "EmbAES4 chA";
 p_entries[24] = "EmbAES4 chB";
 p_entries[25] = "EmbAES5 chA";
 p_entries[26] = "EmbAES5 chB";
 p_entries[27] = "EmbAES6 chA";
 p_entries[28] = "EmbAES6 chB";
 p_entries[29] = "EmbAES7 chA";
 p_entries[30] = "EmbAES7 chB";
 p_entries[31] = "EmbAES8 chA";
 p_entries[32] = "EmbAES8 chB";*/
 
/* p_entries[0] = "Mute";
 p_entries[1] = "AES1";
 p_entries[2] = "AES2";
 p_entries[3] = "AES3";
 p_entries[4] = "AES4";
 p_entries[5] = "AES5";
 p_entries[6] = "AES6";
 p_entries[7] = "AES7";
 p_entries[8] = "AES8";
 p_entries[9] = "Emb AES1";
 p_entries[10] = "Emb AES2";
 p_entries[11] = "Emb AES3";
 p_entries[12] = "Emb AES4";
 p_entries[13] = "Emb AES5";
 p_entries[14] = "Emb AES6";
 p_entries[15] = "Emb AES7";
 p_entries[16] = "Emb AES8";*/
 
 
 p_entries[1] = "Cascade Embedded AES 1";
 value[1] = 0;
 p_entries[0] = "External AES 1";
 value[0] = 1;
 p_entries[2] = "SRC Audio";
 value[2] = 2;
 p_entries[3] = "Mute";
 value[3] = 3;
 
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_PARAM_TYPE;
 *(Current_Message + 6) = INT16_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READWRITE;
 *(Current_Message + 8) = 0;
 //*(Current_Message + 9) = WIDGET_COMBO_BOX;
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
// *(Current_Message + 11 + string_length_parameter + 3) = P33_ENTRIES;  //ENTRIES LENGTH
  *(Current_Message + 11 + string_length_parameter + 3) = choices;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 //while (j < P33_ENTRIES){
 while (j < choices){
 	  string_length_entries = cstrlen(p_entries[j]);
   	  WDR();
	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
 	  *(Current_Message + offset + running_total + 2) = string_length_entries + 1;  
 	  
	  i = 0;
	  while (i < string_length_entries){
 	   		WDR();
	   		if (i < string_length_entries-1)
			   *(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
			else{
			   if (OID2 ==0)
			   	  *(Current_Message + offset + running_total + 3 + i) = NO1;
			   else if (OID2 ==2)
			   	  *(Current_Message + offset + running_total + 3 + i) = NO2;
			   else if (OID2 ==4)
			   	  *(Current_Message + offset + running_total + 3 + i) = NO3;
			   else if (OID2 ==6)
			   	  *(Current_Message + offset + running_total + 3 + i) = NO4;
			   else if (OID2 ==8)
			   	  *(Current_Message + offset + running_total + 3 + i) = NO5;
			   else if (OID2 ==10)
			   	  *(Current_Message + offset + running_total + 3 + i) = NO6;
			   else if (OID2 ==12)
			   	  *(Current_Message + offset + running_total + 3 + i) = NO7;
			   else if (OID2 ==14)
			   	  *(Current_Message + offset + running_total + 3 + i) = NO8;
 			   else 
			   	  *(Current_Message + offset + running_total + 3 + i) = NO0;
			   }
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
// function not used yet.  find out if fpga supports this functionality.
#define P43_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_43(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2, choices = 2;
 __flash char *p;
/* __flash char *p1 = "Embedded AES1 chA Output";
 __flash char *p2 = "Embedded AES1 chB Output";
 __flash char *p3 = "Embedded AES2 chA Output";
 __flash char *p4 = "Embedded AES2 chB Output";
 __flash char *p5 = "Embedded AES3 chA Output";
 __flash char *p6 = "Embedded AES3 chB Output";
 __flash char *p7 = "Embedded AES4 chA Output";
 __flash char *p8 = "Embedded AES4 chB Output";
 __flash char *p9 = "Embedded AES5 chA Output";
 __flash char *p10 = "Embedded AES5 chB Output";
 __flash char *p11 = "Embedded AES6 chA Output";
 __flash char *p12 = "Embedded AES6 chB Output";
 __flash char *p13 = "Embedded AES7 chA Output";
 __flash char *p14 = "Embedded AES7 chB Output";
 __flash char *p15 = "Embedded AES8 chA Output";
 __flash char *p16 = "Embedded AES8 chB Output";
 */
 __flash char *p1 = "External AES 1   ";
 __flash char *p2 = " ";
 __flash char *p3 = "External AES 2   ";
 __flash char *p4 = " ";
 __flash char *p5 = "External AES 3   ";
 __flash char *p6 = " ";
 __flash char *p7 = "External AES 4   ";
 __flash char *p8 = " ";
 __flash char *p9 = "External AES 5   ";
 __flash char *p10 = " ";
 __flash char *p11 = "External AES 6   ";
 __flash char *p12 = " ";
 __flash char *p13 = "External AES 7   ";
 __flash char *p14 = " ";
 __flash char *p15 = "External AES 8   ";
 __flash char *p16 = " ";
 
 int string_length_entries;
 int value[P33_ENTRIES];
 __flash char *p_entries[P33_ENTRIES];
 
 if (OID2 == 0)
 	p = p1;
 else if (OID2 == 1)
 	p = p2;
 else if (OID2 == 2)
 	p = p3;
 else if (OID2 == 3)
 	p = p4;
 else if (OID2 == 4)
 	p = p5;
 else if (OID2 == 5)
 	p = p6;
 else if (OID2 == 6)
 	p = p7;
 else if (OID2 == 7)
 	p = p8;
 else if (OID2 == 8)
 	p = p9;
 else if (OID2 == 9)
 	p = p10;
 else if (OID2 == 10)
 	p = p11;
 else if (OID2 == 11)
 	p = p12;
 else if (OID2 == 12)
 	p = p13;
 else if (OID2 == 13)
 	p = p14;
 else if (OID2 == 14)
 	p = p15;
 else if (OID2 == 15)
 	p = p16;
 
 string_length_parameter = cstrlen(p);
 
 /*p_entries[0] = "Mute";
 p_entries[1] = "AES1 chA";
 p_entries[2] = "AES1 chB";
 p_entries[3] = "AES2 chA";
 p_entries[4] = "AES2 chB";
 p_entries[5] = "AES3 chA";
 p_entries[6] = "AES3 chB";
 p_entries[7] = "AES4 chA";
 p_entries[8] = "AES4 chB";
 p_entries[9] = "AES5 chA";
 p_entries[10] = "AES5 chB";
 p_entries[11] = "AES6 chA";
 p_entries[12] = "AES6 chB";
 p_entries[13] = "AES7 chA";
 p_entries[14] = "AES7 chB";
 p_entries[15] = "AES8 chA";
 p_entries[16] = "AES8 chB";
 p_entries[17] = "EmbAES1 chA";
 p_entries[18] = "EmbAES1 chB";
 p_entries[19] = "EmbAES2 chA";
 p_entries[20] = "EmbAES2 chB";
 p_entries[21] = "EmbAES3 chA";
 p_entries[22] = "EmbAES3 chB";
 p_entries[23] = "EmbAES4 chA";
 p_entries[24] = "EmbAES4 chB";
 p_entries[25] = "EmbAES5 chA";
 p_entries[26] = "EmbAES5 chB";
 p_entries[27] = "EmbAES6 chA";
 p_entries[28] = "EmbAES6 chB";
 p_entries[29] = "EmbAES7 chA";
 p_entries[30] = "EmbAES7 chB";
 p_entries[31] = "EmbAES8 chA";
 p_entries[32] = "EmbAES8 chB";*/
 
/* p_entries[0] = "Mute";
 p_entries[1] = "AES1";
 p_entries[2] = "AES2";
 p_entries[3] = "AES3";
 p_entries[4] = "AES4";
 p_entries[5] = "AES5";
 p_entries[6] = "AES6";
 p_entries[7] = "AES7";
 p_entries[8] = "AES8";
 p_entries[9] = "Emb AES1";
 p_entries[10] = "Emb AES2";
 p_entries[11] = "Emb AES3";
 p_entries[12] = "Emb AES4";
 p_entries[13] = "Emb AES5";
 p_entries[14] = "Emb AES6";
 p_entries[15] = "Emb AES7";
 p_entries[16] = "Emb AES8";*/
 
 
 p_entries[1] = "Off";
 value[1] = 0;
 p_entries[0] = "Auto";
 value[0] = 1;
 
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_PARAM_TYPE;
 *(Current_Message + 6) = INT16_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READWRITE;
 *(Current_Message + 8) = 0;
 //*(Current_Message + 9) = WIDGET_COMBO_BOX;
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
// *(Current_Message + 11 + string_length_parameter + 3) = P33_ENTRIES;  //ENTRIES LENGTH
  *(Current_Message + 11 + string_length_parameter + 3) = choices;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 //while (j < P33_ENTRIES){
 while (j < choices){
 	  string_length_entries = cstrlen(p_entries[j]);
   	  WDR();
	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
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
/***************************************************************************************/
#define P52_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_52(unsigned char OID1, unsigned char OID2)
{
 int string_length, i = 0;
 char version_number = 2;
 __flash char *p = "Metadata";
 
 string_length = cstrlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = STRING_PARAM_TYPE;
 *(Current_Message + 6) = STRING_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 //*(Current_Message + 9) = WIDGET_TITLE_HEADER;
 *(Current_Message + 9) = WIDGET_TITLE_LINE;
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
const char Response52_Message[] = {0x00, 0x05, 0x02, 6, chP, chG, chM, SPACE, NO3, NULL,};*/
#define P52_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_52_RESPONSE(unsigned char OID1, unsigned char OID2)
{
 int string_length, i = 0;
 char version_number = 2;
 __flash char *p1 = "Group 1";
 __flash char *p2 = "Group 2";
 __flash char *p3 = "Group 3";
 __flash char *p4 = "Group 4";
 __flash char *p5 = "Group 1 SRC";
 __flash char *p6 = "Group 2 SRC";
 __flash char *p7 = "Group 3 SRC";
 __flash char *p8 = "Group 4 SRC";
 
 __flash char *p;
 
 if (OID2 == 0)
 	p=p1;
 else if (OID2 == 1)
 	p=p2;
 else if (OID2 == 2)
 	p=p3;
 else if (OID2 == 3)
 	p=p4;
 else if (OID2 == 6)
 	p=p5;
 else if (OID2 == 7)
 	p=p6;
 else if (OID2 == 8)
 	p=p7;
 else if (OID2 == 9)
 	p=p8;

 string_length = cstrlen(p);
 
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
/****************************************************************************/
void SAVE_INFORMATION_EEPROM(void)
{
	
 eepromWriteByte(10, 0xAA);
 
 WDR();
 
 eepromWriteByte(11, emb_aes1_cha);    

 WDR();
 
 eepromWriteByte(12, emb_aes2_cha);    

 WDR();
 
 eepromWriteByte(13, emb_aes3_cha);    

 WDR();
 
 eepromWriteByte(14, emb_aes4_cha);    

 WDR();
 
 eepromWriteByte(15, emb_aes5_cha);    

 WDR();
 
 eepromWriteByte(16, emb_aes6_cha);    

 WDR();
 
 eepromWriteByte(17, emb_aes7_cha);    

 WDR();
 
 eepromWriteByte(18, emb_aes8_cha);    

 WDR();
 
 eepromWriteByte(21, auto_src[0]);    

 WDR();
 
 eepromWriteByte(22, auto_src[1]);    

 WDR();
 
 eepromWriteByte(23, auto_src[2]);    

 WDR();
 
 eepromWriteByte(24, auto_src[3]);    

 WDR();
 
 eepromWriteByte(25, auto_src[4]);    

 WDR();
 
 eepromWriteByte(26, auto_src[5]);    

 WDR();
 
 eepromWriteByte(27, auto_src[6]);    

 WDR();
 
 eepromWriteByte(28, auto_src[7]);    

 WDR();
 
// eepromWriteByte(30, audio_groups_enabled);    

 }
/*************************************************************************/
void RESTORE_INFORMATION_EEPROM(void)
{
// if (EEPROMread(10) == 0xAA){
   if (eepromReadByte(10) == 0xAA){
 
	WDR();
	emb_aes1_cha = eepromReadByte(11);
 	emb_aes2_cha = eepromReadByte(12);
 	emb_aes3_cha = eepromReadByte(13);
 	emb_aes4_cha = eepromReadByte(14);
 	emb_aes5_cha = eepromReadByte(15);
 	emb_aes6_cha = eepromReadByte(16);
 	emb_aes7_cha = eepromReadByte(17);
 	emb_aes8_cha = eepromReadByte(18);
 	WDR();
	auto_src[0] = eepromReadByte(21);
 	auto_src[1] = eepromReadByte(22);
 	auto_src[2] = eepromReadByte(23);
 	auto_src[3] = eepromReadByte(24);
 	auto_src[4] = eepromReadByte(25);
 	auto_src[5] = eepromReadByte(26);
 	auto_src[6] = eepromReadByte(27);
 	auto_src[7] = eepromReadByte(28);
	WDR();
// 	audio_groups_enabled = eepromReadByte(30);
 	WDR();
	
	}

}
/***************************************************************************************/
void MESSAGE_CREATOR_PARAMETER_54(unsigned char OID1, unsigned char OID2)
{
 int string_length, i = 0;
 char version_number = 2;
 __flash char *p = "Metadata";
 
 string_length = cstrlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = STRING_PARAM_TYPE;
 *(Current_Message + 6) = STRING_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
 //*(Current_Message + 9) = WIDGET_TITLE_HEADER;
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
const char Response52_Message[] = {0x00, 0x05, 0x02, 6, chP, chG, chM, SPACE, NO3, NULL,};*/
void MESSAGE_CREATOR_PARAMETER_54_RESPONSE(unsigned char OID1, unsigned char OID2)
{
 int string_length, i = 0;
 char version_number = 2;
 __flash char *p1 = "Routing";
 __flash char *p2 = "SRC";
 __flash char *p;
 
 if (OID2 == 4)
 	p=p1;
 else if (OID2 == 5)
 	p=p2;
 
 string_length = cstrlen(p);
 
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
