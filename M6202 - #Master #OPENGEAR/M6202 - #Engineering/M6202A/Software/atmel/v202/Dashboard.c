// Dashboard.c

#include "common.h"
#include "paramdef.h"
#include "OpenGear.h"
#include "CANmsg.h"
#include "CAN.h"
#include "Dashboard.h"
#include "Ross Video/eeprom.h"

unsigned char x=0;
 
unsigned char dashboard_enabled = YES;
unsigned char create_message = YES;
unsigned char smpte_alarm_enabled = NO, psmpte_alarm_enabled = 0xFF;
unsigned char dolby_selector, group3_sel, downmix_settings, dolby_swap, dolby_enabled, dolby_stereo_output;
unsigned char pdolby_selector = 0xFF, pgroup3_sel = 0xFF, pdolby_enabled = 0xFF, pdolby_stereo_output = 0xFF;
unsigned char restore_start = NO, restart_sent = NO;

unsigned char aes1_lock=DOLBY_E, aes2_lock=COMPRESSED, aes3_lock=0, aes4_lock=0;
unsigned char aes5_lock=0, aes6_lock=0, aes7_lock=0, aes8_lock=0;
unsigned char aes_lock1=0, aes_lock2=0;
unsigned char aes1_output_status_change = YES;
unsigned char aes2_output_status_change = YES;
unsigned char aes3_output_status_change = YES;
unsigned char aes4_output_status_change = YES;
unsigned char aes5_output_status_change = YES;
unsigned char aes6_output_status_change = YES;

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

unsigned char audio_group_detect;
unsigned char sd, hd, frame_rate_50, frame_rate_60, frame_rate_25, lock1080, lock720, lock525, lock625, lock60_5994, frame_rate_24, frame_rate_30;
unsigned char aes1_format, aes2_format, aes3_format, aes4_format, aes5_format, aes6_format, aes7_format, aes8_format;
unsigned char aes1_compressed, aes2_compressed, aes3_compressed, aes4_compressed, aes5_compressed, aes6_compressed, aes7_compressed, aes8_compressed;
unsigned char dialnorm_settings = DISABLED, pdialnorm_settings = 0xFF, dialnorm_change, downmix_settings = LTRT, pdownmix_settings = 0xFF, downmix_change = YES;
unsigned char dolby_card_active, pdolby_card_active, dolby_card_active2_change, dolby_card_active3_change, dolby_card_active4_change;
unsigned char raw_dolby_card_active;
unsigned char hd_audio_clock, phd_audio_clock;
unsigned char sdi_change = 0;
unsigned char pcm_metadata = ENABLED, ppcm_metadata = 0xFF, pcm_metadata_change;
unsigned char psdi_format = 0xFF;
//unsigned char audio1 = 0, audio2 = 0;

//unsigned char OID_check1 = 0;
//unsigned char OID_check0 = 0;
unsigned char frame_tx = NO;

unsigned char psd, phd, pframe_rate_50, pframe_rate_60, pframe_rate_25, plock1080, plock720, plock60_5994, plock525, plock625, pframe_rate_24, pframe_rate_30;
//unsigned char metadata_change = 0, table[NO_OF_METADATA_PARAMETERS], check_metadata_change = YES;
unsigned char dolbye_config, framerate;
unsigned char pdolbye_config, pframerate;

char Current_Message[260];
void MESSAGE_CREATOR_PARAMETER_40(void);
MultiFrameMessage Current_Message_Parameter;
void MESSAGE_CREATOR_PARAMETER_23(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_23_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char data);
void MESSAGE_CREATOR_PARAMETER_22(void);
void MESSAGE_CREATOR_PARAMETER_27(void);
void MESSAGE_CREATOR_PARAMETER_2F(void);
void MESSAGE_CREATOR_PARAMETER_2F_RESPONSE(void);
void MESSAGE_CREATOR_PARAMETER_71(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_72(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_73(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_74(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_75(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_76(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_77(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_78(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_52(void);
void MESSAGE_CREATOR_PARAMETER_52_RESPONSE(void);
void MESSAGE_CREATOR_PARAMETER_53(void);
void MESSAGE_CREATOR_PARAMETER_53_RESPONSE(void);
void MESSAGE_CREATOR_PARAMETER_54(void);
void MESSAGE_CREATOR_PARAMETER_54_RESPONSE(void);
void MESSAGE_CREATOR_PARAMETER_55(void);
void MESSAGE_CREATOR_PARAMETER_55_RESPONSE(void);
void MESSAGE_CREATOR_PARAMETER_85(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_86(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_87(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_88(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_89(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_8A(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_85_RESPONSE(void);
void MESSAGE_CREATOR_PARAMETER_86_RESPONSE(void);
void MESSAGE_CREATOR_PARAMETER_87_RESPONSE(void);
void MESSAGE_CREATOR_PARAMETER_88_RESPONSE(void);
void MESSAGE_CREATOR_PARAMETER_89_RESPONSE(void);
void MESSAGE_CREATOR_PARAMETER_8A_RESPONSE(void);


const char MenuName_Message[] = {0x00, 0x00, 0x00, 10, chC, cha, chr, chd, SPACE, chI, chn, chf, cho, NULL}; 
const char MenuName1_Message[] = {0x00, 0x01, 0x00, 14, chC, cha, chr, chd, SPACE, chS, che, cht, cht, chi, chn, chg, chs, NULL}; 
const char MenuName0_Message[] = {0x00, 0x00, 0x01, 12, chC, cha, chr, chd, SPACE, chS, cht, cha, cht, chu, chs, NULL}; 
const char Menu2OID_Message[] = {0x00, 0x01, 0x00, 8, 5,2, 7,1, 7,7, 7,5, 5,3, 7,2, 7,4, 7,3, 7,8, 5,4, 0x03, 0x02, 0x03, 0x03, 0x03, 0x04, 3,5}; 
const char Menu1OID_Message[] = {0x00, 0x00, 0x01, 15, 5,4, 0x02, 0x01, 0x02, 0x02, 2, 0x0F, 2,7, 5,5, 8,5, 8,6, 8,7, 8,8, 8,9, 8,10, 5,2, 7,1, 7,2, 7,7, 7,5, 5,3, 7,4, 7,3, 7,8}; 
const char Menu3OID_Message[] = {0x00, 0x01, 0x00, 9, 5,2, 7,1, 7,7, 7,5, 5,3, 7,2, 7,4, 7,3, 7,8, 3,1, 5,4, 0x03, 0x02, 0x03, 0x03, 0x03, 0x04, 3,5,0x03, 0x01}; 

const char MenuSet_Message[] = {0x00, 0x00, 0x00, 7, chS, cht, cha, cht, chu, chs, NULL};
const char MenuSet1_Message[] = {0x00, 0x01, 0x00, 8, chC, cho, chn, cht, chr, cho, chl, NULL};

const char ParamOIDS_Message[] = {0x00, 0x00, 0x00, 26, 7,7, 7,1, 7,6, 7,5, 4,0, 
	  	   					0x01, 0x05, 0x01, 0x04,	0x01, 0x07, 0x01, 0x02, 0x01, 0x0B, 2, 0x0F, 
							2,2,  5,2, 5,3, 5,4, 3,1, 0x02, 0x07, 7,8, 8,5,8,6,8,7,8,8,8,9,8,10, 
							5,5, 7,2, 
							5,5,2,1, 7,3, 7,4, }; 

//#ifdef WARD_BECK
const char ParamManuName_Message[] = {0x00, 0x01, 0x02, 18, chW, cha, chr, chd, DASH, chB, che, chc, chk, 
	 						   SPACE, chS, chy, chs, cht, che, chm, chs, NULL};
const char Menu0OID_Message[] = {0x00, 0x00, 0x00, 5, 0x01, 0x05, 0x01, 0x07, 0x01, 0x02, 0x01, 0x0B, 0x01, 0x04};
#ifndef M6202AE
const char ParamProductName_Message[] = {0x00, 0x01, 0x05, 7, chM, NO6, NO2, NO0, NO2, chA, NULL};
#endif
#ifdef M6202AE
const char ParamProductName_Message[] = {0x00, 0x01, 0x05, 8, chM, NO6, NO2, NO0, NO2, chA, chE, NULL};
#endif

//#endif

/*#ifdef ROSS_VIDEO
const char ParamManuName_Message[] = {0x00, 0x01, 0x02, 15, chR, cho, chs, chs, SPACE, chV, chi, chd, che, cho, SPACE, chL, cht, chd, NULL};
const char Menu0OID_Message[] = {0x00, 0x00, 0x00, 4, 0x01, 0x05, 0x01, 0x07, 0x01, 0x02, 0x01, 0x0B}; 
const char ParamProductName_Message[] = {0x00, 0x01, 0x05, 7, chM, NO6, NO2, NO0, NO2, chA, NULL};
#endif
*/							
#ifdef M6202AE
const char ParamName_Message[] = {0x00, 0x01, 0x07, 54, 
	 					 chM, chD, DASH, chS, chD, chI, SPACE, 
						 chE, chm, chb, che, chd, chd, che, chd, SPACE,
						 chA, chu, chd, chi, cho, SPACE,
						 chD, che, chm, chu, chl, cht, chi, chp, chl, che, chx, che, chr, 
						 SPACE, chw, F_SLASH, SPACE, chD, cho, chl, chb, chy, 
						 SPACE, chD, che, chc, cho, chd, chi, chn, chg, NULL};
#endif
#ifndef M6202AE
const char ParamName_Message[] = {0x00, 0x01, 0x07, 36, 
	 					 chM, chD, DASH, chS, chD, chI, SPACE, 
						 chE, chm, chb, che, chd, chd, che, chd, SPACE,
						 chA, chu, chd, chi, cho, SPACE,
						 chD, che, chm, chu, chl, cht, chi, chp, chl, che, chx, che, chr, NULL};
#endif

char ParamSoftwareRev_Message[] = {0x00, 0x01, 0x0B, 5, NO2, DOT, NO0, 0x30+SOFTWARE_VERSION, NULL};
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
#ifdef M6202AE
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
#endif
#ifndef M6202AE
// MODE 
const char Parameter32_Message[] = {0x00, 0x03, 0x02, 215, 0, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x00, WIDGET_TEXT_DISPLAY, 5, chM, cho, chd, che, NULL,
							CHOICE_CONSTRAINT, 201, 1, 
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
#endif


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

unsigned char parameter_change = NO;
unsigned char parameter_tx_complete = YES;
unsigned char parameter_refresh = PARAMETER_MAX;
unsigned char parameter_change_refresh = NO;
unsigned char sdi_format, aes1_lock, aes2_lock, aes3_lock, aes4_lock;
unsigned char pod31_mode = 0;
unsigned char auto_swap = YES;
unsigned char pgroup_sel1, pgroup_sel2;
unsigned char ppod31_mode, pauto_swap;

#define P21_ENTRIES 16
//#define P21_ENTRIES	  15
__flash char *p24_entries[P21_ENTRIES];
int message_counter;
int p24_string_length_entries[P21_ENTRIES];
int p24_value[P21_ENTRIES];
							
void DATA_SETUP(void);
void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index);
void CAN_TX_TIMER(void);
extern void CANTX(unsigned char MOB_identifier);

/*****************************************************/
void PARAMETER_UPDATE(void)
{
 
 if (parameter_change == NO){
  parameter_change_refresh = YES;
  if (((paes1_lock != aes1_lock) || (paes2_lock != aes2_lock) || (paes3_lock != aes3_lock) || (paes4_lock != aes4_lock) || (paes5_lock != aes5_lock) || (paes6_lock != aes6_lock) || (paes7_lock != aes7_lock) || (paes8_lock != aes8_lock)) && (parameter_change != YES)){
	   parameter_refresh = EMBEDDED_AUDIO;
	   parameter_change = YES;
	   signal_status_change = YES;
	   if (x>=2){
	   	   paes1_lock = aes1_lock;
	   	   paes2_lock = aes2_lock;
	   	   paes3_lock = aes3_lock;
	   	   paes4_lock = aes4_lock;
	   	   paes5_lock = aes5_lock;
	   	   paes6_lock = aes6_lock;
	   	   paes7_lock = aes7_lock;
	   	   paes8_lock = aes8_lock;
		   x=0;
		   }
	   x++;
	   } 

	//else if (((psd != sd) || (phd != hd) || (plock525 != lock525) || (plock625 != lock625) || (pframe_rate_30 != frame_rate_30) || (pframe_rate_24 != frame_rate_24) || (pframe_rate_50 != frame_rate_50) || (pframe_rate_60 != frame_rate_60) || (plock1080 != lock1080) || (plock720 != lock720) || (plock60_5994 != lock60_5994)) && (parameter_change != YES)){
	else if (sdi_change == YES){
	   parameter_refresh = SDI_FORMAT;
	   parameter_change = YES;
	   
	   if (x>=2){
	   	  sdi_change = NO;
/*		  psd = sd;
	   	  phd = hd;
	   	  pframe_rate_50 = frame_rate_50;
	   	  pframe_rate_60 = frame_rate_60;
	   	  pframe_rate_30 = frame_rate_30;
	   	  pframe_rate_24 = frame_rate_24;
	   	  plock1080 = lock1080;
	   	  plock720 = lock720;
	   	  plock60_5994 = lock60_5994;
	   	  plock625 = lock625;
	   	  plock525 = lock525;*/
		  x=0;
		  }
	   x++;
	   aes1_output_status_change = YES;
	   aes2_output_status_change = YES;
	   aes3_output_status_change = YES;
	   aes4_output_status_change = YES;
	   aes5_output_status_change = YES;
	   aes6_output_status_change = YES;
	   pDolby_card_status = 0xFF;
	   
	   } 
	else if ((dolby_selector != pdolby_selector) && (parameter_change != YES)){
 	   parameter_refresh = DOLBY_INPUT;
	   parameter_change = YES;
	   if (x>=2){
	   	  pdolby_selector = dolby_selector;
	   	  x=0;
		  }
	   x++;
	   aes1_output_status_change = YES;
	   aes2_output_status_change = YES;
	   aes3_output_status_change = YES;
	   aes4_output_status_change = YES;
	   aes5_output_status_change = YES;
	   aes6_output_status_change = YES;
	   }
 	else if ((group3_sel != pgroup3_sel) && (parameter_change != YES)){
 	   parameter_refresh = GROUP3_OUTPUT_SELECTOR;
	   parameter_change = YES;
	   if (x>=2){
	   	  pgroup3_sel = group3_sel;
		  x=0;
		  }
	   x++;
	   aes1_output_status_change = YES;
	   aes2_output_status_change = YES;
	   aes3_output_status_change = YES;
	   aes4_output_status_change = YES;
	   aes5_output_status_change = YES;
	   aes6_output_status_change = YES;
	   }
 	else if ((dolby_stereo_output != pdolby_stereo_output)  && (parameter_change != YES)){
 	   parameter_refresh = SECONDARY_AUDIO;
	   parameter_change = YES;
	   if (x>=2){
	   	  pdolby_stereo_output = dolby_stereo_output;
		  x=0;
		  }
	   x++;
	   aes1_output_status_change = YES;
	   aes2_output_status_change = YES;
	   aes3_output_status_change = YES;
	   aes4_output_status_change = YES;
	   aes5_output_status_change = YES;
	   aes6_output_status_change = YES;
	   }
 	else if ((dolby_enabled != pdolby_enabled)  && (parameter_change != YES)){
 	   parameter_refresh = DOLBY_ENABLED;
	   parameter_change = YES;
	   if (x>=2){
	   	  pdolby_enabled = dolby_enabled;
		  x=0;
		  }
	   x++;
	   aes1_output_status_change = YES;
	   aes2_output_status_change = YES;
	   aes3_output_status_change = YES;
	   aes4_output_status_change = YES;
	   aes5_output_status_change = YES;
	   aes6_output_status_change = YES;
	   pDolby_card_status = 0xFF;
	   }
	else if ((aes1_output_status_change == YES) && (parameter_change != YES)){
	   parameter_refresh = AES1_OUTPUT;
	   parameter_change = YES;
	   if (x>=2){
	   	  aes1_output_status_change = NO;
		  }
	   x++;
	   }
	else if ((aes2_output_status_change == YES) && (parameter_change != YES)){
	   parameter_refresh = AES2_OUTPUT;
	   parameter_change = YES;
	   if (x>=2){
	   	  aes2_output_status_change = NO;
		  }
	   x++;
	   }
	else if ((aes3_output_status_change == YES) && (parameter_change != YES)){
	   parameter_refresh = AES3_OUTPUT;
	   parameter_change = YES;
	   if (x>=2){
	   	  aes3_output_status_change = NO;
		  }
	   x++;
	   }
	else if ((aes4_output_status_change == YES) && (parameter_change != YES)){
	   parameter_refresh = AES4_OUTPUT;
	   parameter_change = YES;
	   if (x>=2){
	   	  aes4_output_status_change = NO;
		  }
	   x++;
	   }
	else if ((aes5_output_status_change == YES) && (parameter_change != YES)){
	   parameter_refresh = AES5_OUTPUT;
	   parameter_change = YES;
	   if (x>=2){
	   	  aes5_output_status_change = NO;
		  }
	   x++;
	   }
	else if ((aes6_output_status_change == YES) && (parameter_change != YES)){
	   parameter_refresh = AES6_OUTPUT;
	   parameter_change = YES;
	   if (x>=2){
	   	  aes6_output_status_change = NO;
		  }
	   x++;
	   }
	else if ((Dolby_card_status != pDolby_card_status)  && (parameter_change != YES)){// || (mode_changed == YES)){
 	   parameter_refresh = DOLBY_DECODER;
	   parameter_change = YES;
	   if (x>=2){
	   	  pDolby_card_status = Dolby_card_status;
		  x=0;
		  }
	   x++;
	   aes1_output_status_change = YES;
	   aes2_output_status_change = YES;
	   aes3_output_status_change = YES;
	   aes4_output_status_change = YES;
	   aes5_output_status_change = YES;
	   aes6_output_status_change = YES;
	   }
	else if ((parameter_change == NO) && (parameter_tx_complete == YES)){
	   parameter_change_refresh = NO;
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
			
			if (parameter_refresh == SDI_FORMAT){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 6;
		 	   frame_count = 0;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x02;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x02;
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
				  	 MOb_buffer[MOB_buffer_free].buffer[4] = BIT0;
			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // SD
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
			   	  	 	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT4;  // HD 59.94
				  	 	  }
					 else if ((frame_rate_60) && (lock60_5994 == 1)){
					 	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  	 	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT5;  // HD 60
				  	 	  }
			   	  	 else if ((frame_rate_25) && (lock60_5994 == 1)){
					 	  MOb_buffer[MOB_buffer_free].buffer[4] = BIT7;
			   	  	 	  MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // HD 25
				  	 	  }
					 else if ((frame_rate_30) && (lock60_5994 == 0)){
					 	  MOb_buffer[MOB_buffer_free].buffer[4] = BIT1;
			   	  	 	  MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // HD 29.97
				  	 	  }
					 else if ((frame_rate_30) && (lock60_5994 == 1)){
					 	  MOb_buffer[MOB_buffer_free].buffer[4] = BIT6;
			   	  	 	  MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // HD 30
				  	 	  }
					 else if ((frame_rate_24) && (lock60_5994 == 0)){
					 	  MOb_buffer[MOB_buffer_free].buffer[4] = BIT3;
			   	  	 	  MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // HD 23.97
				  	 	  }
					 else if ((frame_rate_24) && (lock60_5994 == 1)){
					 	  MOb_buffer[MOB_buffer_free].buffer[4] = BIT2;
			   	  	 	  MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // HD 24
				  	 	  }
					 else{
				  	 	  MOb_buffer[MOB_buffer_free].buffer[4] = BIT0;
			   	  	 	  MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // SD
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
			   	  	 else if ((frame_rate_24) && (lock60_5994 == 0)){
					 	  MOb_buffer[MOB_buffer_free].buffer[4] = BIT5;
			   	  	 	  MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // HD 23.97
				  	 	  }
					 else if ((frame_rate_24) && (lock60_5994 == 1)){
					 	  MOb_buffer[MOB_buffer_free].buffer[4] = BIT5;
			   	  	 	  MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // HD 24
				  	 	  }
					 else{
				  	 	  MOb_buffer[MOB_buffer_free].buffer[4] = BIT0;
			   	  	 	  MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // SD
				  	 	  }
					 }
				  else{
				     MOb_buffer[MOB_buffer_free].buffer[4] = BIT0;
			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // HD
				  	 }	
				  }
			   else{
			  	 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			  	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // NO LOCK
			  	 }
			   }

			else if (parameter_refresh == AES1_OUTPUT){ 
		   	   flags = 2;
			   destination_address = GEAR_CONTROLLER;
			   message_type_response = BIT7 | CANMSG_GET_PARAM; 
			   message_type = CANMSG_GET_PARAM;
			   
			   mob_temp = NO_MOb_buffers-2;
			   MOb_buffer[mob_temp].buffer[1] = 8;
			   MOb_buffer[mob_temp].buffer[2] = 5;
			   
			   if (create_message == YES){
			   	  MESSAGE_CREATOR_PARAMETER_85_RESPONSE();
			   	  create_message = NO;
			   	  }
			
			   frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	   if (flags == 1)
			   	  create_message = YES;
		 	   }

			 else if (parameter_refresh == AES2_OUTPUT){ 
		   	   flags = 2;
			   destination_address = GEAR_CONTROLLER;
			   message_type_response = BIT7 | CANMSG_GET_PARAM; 
			   message_type = CANMSG_GET_PARAM;
			   
			   mob_temp = NO_MOb_buffers-2;
			   MOb_buffer[mob_temp].buffer[1] = 8;
			   MOb_buffer[mob_temp].buffer[2] = 6;
			   
			   if (create_message == YES){
			   	  MESSAGE_CREATOR_PARAMETER_86_RESPONSE();
			   	  create_message = NO;
			   	  }
			
			   frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	   if (flags == 1)
			   	  create_message = YES;
		 	   }

			 else if (parameter_refresh == AES3_OUTPUT){ 
		   	   flags = 2;
			   destination_address = GEAR_CONTROLLER;
			   message_type_response = BIT7 | CANMSG_GET_PARAM; 
			   message_type = CANMSG_GET_PARAM;
			   
			   mob_temp = NO_MOb_buffers-2;
			   MOb_buffer[mob_temp].buffer[1] = 8;
			   MOb_buffer[mob_temp].buffer[2] = 7;
			   
			   if (create_message == YES){
			   	  MESSAGE_CREATOR_PARAMETER_87_RESPONSE();
			   	  create_message = NO;
			   	  }
			
			   frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	   if (flags == 1)
			   	  create_message = YES;
		 	   }

			 else if (parameter_refresh == AES4_OUTPUT){ 
		   	   flags = 2;
			   destination_address = GEAR_CONTROLLER;
			   message_type_response = BIT7 | CANMSG_GET_PARAM; 
			   message_type = CANMSG_GET_PARAM;
			   
			   mob_temp = NO_MOb_buffers-2;
			   MOb_buffer[mob_temp].buffer[1] = 8;
			   MOb_buffer[mob_temp].buffer[2] = 8;
			   
			   if (create_message == YES){
			   	  MESSAGE_CREATOR_PARAMETER_88_RESPONSE();
			   	  create_message = NO;
			   	  }
			
			   frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	   if (flags == 1)
			   	  create_message = YES;
		 	   }

			 else if (parameter_refresh == AES5_OUTPUT){ 
		   	   flags = 2;
			   destination_address = GEAR_CONTROLLER;
			   message_type_response = BIT7 | CANMSG_GET_PARAM; 
			   message_type = CANMSG_GET_PARAM;
			   
			   mob_temp = NO_MOb_buffers-2;
			   MOb_buffer[mob_temp].buffer[1] = 8;
			   MOb_buffer[mob_temp].buffer[2] = 9;
			   
			   if (create_message == YES){
			   	  MESSAGE_CREATOR_PARAMETER_89_RESPONSE();
			   	  create_message = NO;
			   	  }
			
			   frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	   if (flags == 1)
			   	  create_message = YES;
		 	   }

			 else if (parameter_refresh == AES6_OUTPUT){ 
		   	   flags = 2;
			   destination_address = GEAR_CONTROLLER;
			   message_type_response = BIT7 | CANMSG_GET_PARAM; 
			   message_type = CANMSG_GET_PARAM;
			   
			   mob_temp = NO_MOb_buffers-2;
			   MOb_buffer[mob_temp].buffer[1] = 8;
			   MOb_buffer[mob_temp].buffer[2] = 10;
			   
			   if (create_message == YES){
			   	  MESSAGE_CREATOR_PARAMETER_8A_RESPONSE();
			   	  create_message = NO;
			   	  }
			
			   frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	   if (flags == 1)
			   	  create_message = YES;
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

			else if (parameter_refresh == DOLBY_ENABLED){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 6;
		 	   frame_count = 0;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x07;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x01;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
 		   	   MOb_buffer[MOB_buffer_free].buffer[5] = dolby_enabled;  // mode
			   }
		    else if (parameter_refresh == GROUP3_OUTPUT_SELECTOR){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 6;
		 	   frame_count = 0;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x07;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x05;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = group3_sel;  // GROUP 1 SELECTOR
			   }
		     else if (parameter_refresh == DOLBY_INPUT){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 6;
		 	   frame_count = 0;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x07;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x02;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   //if (dolby_enabled == NO)
			   //	  MOb_buffer[MOB_buffer_free].buffer[5] = 8;  // ENABLED
			   //else
				   MOb_buffer[MOB_buffer_free].buffer[5] = dolby_selector;  // ENABLED
			   }
		     else if (parameter_refresh == SECONDARY_AUDIO){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 6;
		 	   frame_count = 0;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x07;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x07;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = dolby_stereo_output;  // DISABLED
			   }
		       
			else if (parameter_refresh == DOLBY_DECODER){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 6;
		 	   frame_count = 0;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x02;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x07;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = ALARM_PARAM_SIZE; 
		 	   // value
		 	   if ((dolby_enabled == 0) || (sdi_format == NO_LOCK)){
			      MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // N/A
			   	  }
			   else if (Dolby_card_status == YES){
		   	   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // YES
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
				 else if ((Dolby_card_status == NO) && (pod31_mode > 0) && (smpte_alarm_enabled)){  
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
			//if (frame_count == 0){
			//   parameter_tx_complete = YES;
			//   parameter_change = NO;
			//   }
			 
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
		 MOb_buffer[MOB_buffer_free].buffer[2] = *(ParamOIDS_Message + 3);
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
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_22();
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
	     else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){ 
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_27();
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
 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ 
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_71(7,1);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ 
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_72(7,2);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){ 
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_73(7,3);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){ 
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_74(7,4);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){ 
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_75(7,5);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){ 
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_76(7,6);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){ 
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_77(7,7);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x08)){ 
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_78(7,8);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){ 
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_85(8,5);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){ 
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_86(8,6);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){ 
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_87(8,7);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x08)){ 
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_88(8,8);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x09)){ 
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_89(8,9);
			   create_message = NO;
			   }
			
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			if (flags == 1)
			   create_message = YES;
		 	}
 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 10)){ 
		 	if (create_message == YES){
			   MESSAGE_CREATOR_PARAMETER_8A(8,10);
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
		 if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){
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
				  	 MOb_buffer[MOB_buffer_free].buffer[4] = BIT0;
			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // SD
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
			   	  	 else if ((frame_rate_25) && (lock60_5994 == 1)){
					 	  MOb_buffer[MOB_buffer_free].buffer[4] = BIT7;
			   	  	 	  MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // HD 25
				  	 	  }
					 else if ((frame_rate_30) && (lock60_5994 == 0)){
					 	  MOb_buffer[MOB_buffer_free].buffer[4] = BIT1;
			   	  	 	  MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // HD 29.97
				  	 	  }
					 else if ((frame_rate_30) && (lock60_5994 == 1)){
					 	  MOb_buffer[MOB_buffer_free].buffer[4] = BIT6;
			   	  	 	  MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // HD 30
				  	 	  }
					 else if ((frame_rate_24) && (lock60_5994 == 0)){
					 	  MOb_buffer[MOB_buffer_free].buffer[4] = BIT3;
			   	  	 	  MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // HD 23.97
				  	 	  }
					 else if ((frame_rate_24) && (lock60_5994 == 1)){
					 	  MOb_buffer[MOB_buffer_free].buffer[4] = BIT2;
			   	  	 	  MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // HD 24
				  	 	  }
					 else{
				  	 	  MOb_buffer[MOB_buffer_free].buffer[4] = BIT0;
			   	  	 	  MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // SD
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
			   	  	 else if ((frame_rate_30) && (lock60_5994 == 0)){
					 	  MOb_buffer[MOB_buffer_free].buffer[4] = BIT7;
			   	  	 	  MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // HD 29.97
				  	 	  }
					 else if ((frame_rate_24) && (lock60_5994 == 0)){
					 	  MOb_buffer[MOB_buffer_free].buffer[4] = BIT4;
			   	  	 	  MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // HD 23.97
				  	 	  }
					 else if ((frame_rate_24) && (lock60_5994 == 1)){
					 	  MOb_buffer[MOB_buffer_free].buffer[4] = BIT5;
			   	  	 	  MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // HD 24
				  	 	  }
					 else{
				  	 	  MOb_buffer[MOB_buffer_free].buffer[4] = BIT0;
			   	  	 	  MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // SD
				  	 	  }
				  	 }
				  else{
				     MOb_buffer[MOB_buffer_free].buffer[4] = BIT0;
			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // HD
				  	 }	
				  }
			   else{
			  	 MOb_buffer[MOB_buffer_free].buffer[4] = 0;
		   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // NO LOCK
			  	 }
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
	 	 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_52_RESPONSE();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	  }
	 	 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_53_RESPONSE();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	  }
	 	 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_54_RESPONSE();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	  }
	 	 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_55_RESPONSE();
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
			else if ((Dolby_card_status == NO) && (pod31_mode > 0) && (smpte_alarm_enabled)){  
			   	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	MOb_buffer[MOB_buffer_free].buffer[5] = BIT3;  // aes1 no lock
			   	}
			else{
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // LOCKED
			   }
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
		 	if ((dolby_enabled == 0) || (sdi_format == NO_LOCK)){
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // N/A
			   }
			else if (Dolby_card_status == YES){  // DOLBY DECODER
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // YES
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
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = dolby_enabled;  // ENABLED
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = downmix_settings;  // ENABLED
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){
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
			//if (dolby_enabled == NO)
			//   MOb_buffer[MOB_buffer_free].buffer[5] = 8;  // ENABLED
			//else
				MOb_buffer[MOB_buffer_free].buffer[5] = dolby_selector;  // ENABLED
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x08)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = pcm_metadata;  // ENABLED
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = dialnorm_settings;  // ENABLED
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = group3_sel;  // ENABLED
			}
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = dolby_swap;  // ENABLED
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = dolby_stereo_output;  // ENABLED
			}
		 
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_85_RESPONSE();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	  }
	 	 else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_86_RESPONSE();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	  }
	 	 
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_87_RESPONSE();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	  }
	 	 
		else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x08)){
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_88_RESPONSE();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	  }
	 	 else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x09)){
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_89_RESPONSE();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	  }
	 	
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 10)){
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_8A_RESPONSE();
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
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
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){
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
#ifndef M6202AE
			pod31_mode = 0;
			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // mode 1
#endif
#ifdef M6202AE				
		 	if (dashboard_enabled == YES){
//			 if (Dolby_card_status == YES){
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
//			   }
/*			  else{
				pod31_mode = 0;
				MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			    MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // mode 1
				}*/
			  }
			else{
//			  if (Dolby_card_status == YES){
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
//			   }
/*			  else{
				pod31_mode = 0;
				MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			    MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // mode 1
				}*/
			  }
#endif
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
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
/*			if (dashboard_enabled == YES){
			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			   MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];  
			   dolby_enabled = MOb_buffer[MOB_index].buffer[5];
			   }
			else{*/
			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			   MOb_buffer[MOB_buffer_free].buffer[5] = dolby_enabled;  
			   //}
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
/*			if (dashboard_enabled == YES){
			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			   MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];  
			   dolby_swap = MOb_buffer[MOB_index].buffer[5];
			   }
			else{*/
			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			   MOb_buffer[MOB_buffer_free].buffer[5] = dolby_swap;  
			   //}
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
/*			if (dashboard_enabled == YES){
			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			   MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];  
			   dolby_selector = MOb_buffer[MOB_index].buffer[5];
			   }
			else{*/
			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			   if (dolby_enabled == YES)
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = dolby_selector;  
			   //}
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){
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
			   downmix_settings = MOb_buffer[MOB_index].buffer[5];
			   }
			else{
			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			   MOb_buffer[MOB_buffer_free].buffer[5] = downmix_settings;  
			   }
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x08)){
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
			   pcm_metadata = MOb_buffer[MOB_index].buffer[5];
			   }
			else{
			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			   MOb_buffer[MOB_buffer_free].buffer[5] = pcm_metadata;  
			   }
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){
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
			   dialnorm_settings = MOb_buffer[MOB_index].buffer[5];
			   }
			else{
			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			   MOb_buffer[MOB_buffer_free].buffer[5] = dialnorm_settings;  
			   }
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
/*			if (dashboard_enabled == YES){
			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			   MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];  
			   group3_sel = MOb_buffer[MOB_index].buffer[5];
			   }
			else{*/
			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			   MOb_buffer[MOB_buffer_free].buffer[5] = group3_sel;  
			   //}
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
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
/*			if (dashboard_enabled == YES){
			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			   MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];  
			   dolby_stereo_output = MOb_buffer[MOB_index].buffer[5];
			   }
			else{*/
			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			   MOb_buffer[MOB_buffer_free].buffer[5] = dolby_stereo_output;  
			   //}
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
		 	MOb_buffer[MOB_buffer_free].buffer[2] = 0x00;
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
 
 eepromWriteByte(11, pcm_metadata);   
 
 WDR();
 
 eepromWriteByte(12, downmix_settings);  
 
 WDR();
 
 eepromWriteByte(13, dialnorm_settings);  
 
 WDR();
 
 eepromWriteByte(15, smpte_alarm_enabled);  
 
 WDR();

 }
/*************************************************************************/
void RESTORE_INFORMATION_EEPROM(void)
{
 if (eepromReadByte(10) == 0xAA){
 	
	WDR();
	pcm_metadata = eepromReadByte(11);
 	downmix_settings = eepromReadByte(12);
    dialnorm_settings = eepromReadByte(13);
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
//#define P21_ENTRIES 4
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
/*****************************************************************************
// EMBEDDED INPUT
char Response2F_Message[] = {0x00, 0x02, 0x0F, 23, 
							chE, chE, chP, chP, SPACE, SPACE, DASH, DASH, DASH, DASH, SPACE, SPACE, DASH, DASH, DASH, DASH, SPACE, SPACE, DASH, DASH, DASH, DASH, NULL};
*/
void MESSAGE_CREATOR_PARAMETER_2F_RESPONSE(void)
{
 int string_length, i = 0;
 //__flash char *p = "EEPP  ----  ----  ----";
 char p[23];
 
 //string_length = strlen(p);
 string_length = 23;
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x02;
 *(Current_Message + 2) = 0x0F;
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

 p[22] = NULL;
 
 while (i < string_length){
 	   *(Current_Message + 4 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 4 + string_length) = NULL;
 
 Current_Message_Parameter.length = *(Current_Message + 3) + 4;
 Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
 
}
/******************************************************************************
#define P22_ENTRIES 16
void MESSAGE_CREATOR_PARAMETER_22(void)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 0;
 __flash char *p = "SDI";
 
 int string_length_entries[P22_ENTRIES];
 int value[P22_ENTRIES];
 __flash char *p_entries[P22_ENTRIES];
 
 string_length_parameter = cstrlen(p);
 
 p_entries[0] = "Unlocked";
 value[0] = 0x0002;
 string_length_entries[0] = cstrlen(p_entries[0]);
 
 p_entries[1] = "SD 525";
 value[1] = 0x0100;
 string_length_entries[1] = cstrlen(p_entries[1]);
 
 p_entries[2] = "SD 625";
 value[2] = 0x0200;
 string_length_entries[2] = cstrlen(p_entries[2]);
 
 p_entries[3] = "HD 1080i/50";
 value[3] = 0x0300;
 string_length_entries[3] = cstrlen(p_entries[3]);
 
 p_entries[4] = "HD 1080i/59.94";
 value[4] = 0x0400;
 string_length_entries[4] = cstrlen(p_entries[4]);
 
 p_entries[5] = "HD 1080i/60";
 value[5] = 0x0500;
 string_length_entries[5] = cstrlen(p_entries[5]);
 
 p_entries[6] = "HD 720p/59.94";
 value[6] = 0x0600;
 string_length_entries[6] = cstrlen(p_entries[6]);
 
 p_entries[7] = "HD 720p/60";
 value[7] = 0x0700;
 string_length_entries[7] = cstrlen(p_entries[7]);
 
 p_entries[8] = "Locked";
 value[8] = 0x0800;
 string_length_entries[8] = cstrlen(p_entries[8]);
 
 p_entries[9] = "HD 1080p/29.97";
 value[9] = 0x0900;
 string_length_entries[9] = cstrlen(p_entries[9]);
 
 p_entries[10] = "HD 1080p/24";
 value[10] = 0x0A00;
 string_length_entries[10] = cstrlen(p_entries[10]);
 
 p_entries[11] = "HD 1080p/23.98";
 value[11] = 0x0B00;
 string_length_entries[11] = cstrlen(p_entries[11]);
 
 p_entries[12] = "HD 720p/23.98";
 value[12] = 0x0C00;
 string_length_entries[12] = cstrlen(p_entries[12]);
 
 p_entries[13] = "HD 720p/24";
 value[13] = 0x0D00;
 string_length_entries[13] = cstrlen(p_entries[13]);

 p_entries[14] = "HD 1080p/30";
 value[14] = 0x0E00;
 string_length_entries[14] = cstrlen(p_entries[14]);
 
 p_entries[15] = "HD 1080p/25";
 value[15] = 0x0F00;
 string_length_entries[15] = cstrlen(p_entries[15]);

 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x02;
 *(Current_Message + 2) = 0x02;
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
/*******************************************************************************/
//#define P21_ENTRIES 16
//#define P21_ENTRIES	  10

void MESSAGE_CREATOR_PARAMETER_22(void)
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
 *(Current_Message + 2) = 0x02;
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
#define P27_ENTRIES 3
void MESSAGE_CREATOR_PARAMETER_27(void)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 0;
 __flash char *p = "Dolby Decoder Status";
 
 int string_length_entries[P27_ENTRIES];
 int value[P27_ENTRIES];
 __flash char *p_entries[P27_ENTRIES];
 
 string_length_parameter = cstrlen(p);
 
 p_entries[0] = "OK";
 value[0] = 0x0000;
 string_length_entries[0] = cstrlen(p_entries[0]);
 
 p_entries[1] = "Error";
 value[1] = 0x0102;
 string_length_entries[1] = cstrlen(p_entries[1]);
 
 p_entries[2] = "N/A";
 value[2] = 0x0200;
 string_length_entries[2] = cstrlen(p_entries[2]);
  
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x02;
 *(Current_Message + 2) = 0x07;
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
 *(Current_Message + 11 + string_length_parameter + 3) = P27_ENTRIES;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 while (j < P27_ENTRIES){
 	  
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
#define P71_ENTRIES	2
void MESSAGE_CREATOR_PARAMETER_71(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 __flash char *p = "Dolby Decoding";
 
 __flash char *p_entries[P71_ENTRIES];
 int string_length_entries;
 int value[P71_ENTRIES];
 
 string_length_parameter = cstrlen(p);
 
 p_entries[0] = "Disabled";
 value[0] = 0;
 p_entries[1] = "Enabled";
 value[1] = 1;
 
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
 *(Current_Message + 11 + string_length_parameter + 3) = P71_ENTRIES;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 while (j < P71_ENTRIES){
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
/******************************************************************************/
#define P76_ENTRIES	2
void MESSAGE_CREATOR_PARAMETER_76(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 __flash char *p = "Dolby Decoder AES Selector";
 
 __flash char *p_entries[P76_ENTRIES];
 int string_length_entries;
 int value[P76_ENTRIES];
 
 string_length_parameter = cstrlen(p);
 
 p_entries[0] = "AES 1";
 value[0] = 0;
 p_entries[1] = "AES 2";
 value[1] = 1;
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_PARAM_TYPE;
 *(Current_Message + 6) = INT16_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READWRITE;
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
 *(Current_Message + 11 + string_length_parameter + 3) = P76_ENTRIES;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 while (j < P76_ENTRIES){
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
/******************************************************************************/
#define P77_ENTRIES	2
void MESSAGE_CREATOR_PARAMETER_77(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 __flash char *p = "Secondary Audio Selector (AES4)";
 
 __flash char *p_entries[P77_ENTRIES];
 int string_length_entries;
 int value[P77_ENTRIES];
 
 string_length_parameter = cstrlen(p);
 
 p_entries[0] = "Embedded Dolby Secondary Audio Program";
 value[0] = 1;
 p_entries[1] = "Dolby Decoder LtRt Downmix";
 value[1] = 0;
 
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
 *(Current_Message + 11 + string_length_parameter + 3) = P76_ENTRIES;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 while (j < P76_ENTRIES){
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
/******************************************************************************/
#define P73_ENTRIES	2
void MESSAGE_CREATOR_PARAMETER_73(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 __flash char *p = "Dialnorm";
 
 __flash char *p_entries[P73_ENTRIES];
 int string_length_entries;
 int value[P73_ENTRIES];
 
 string_length_parameter = cstrlen(p);
 
 p_entries[1] = "Disabled";
 value[1] = 0;
 p_entries[0] = "Enabled";
 value[0] = 1;
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_PARAM_TYPE;
 *(Current_Message + 6) = INT16_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READWRITE;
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
 *(Current_Message + 11 + string_length_parameter + 3) = P73_ENTRIES;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 while (j < P73_ENTRIES){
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
/******************************************************************************/
#define P74_ENTRIES	2
void MESSAGE_CREATOR_PARAMETER_74(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 __flash char *p = "Downmix";
 
 __flash char *p_entries[P74_ENTRIES];
 int string_length_entries;
 int value[P74_ENTRIES];
 
 string_length_parameter = cstrlen(p);
 
 p_entries[1] = "LoRo";
 value[1] = 1;
 p_entries[0] = "LtRt";
 value[0] = 0;
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_PARAM_TYPE;
 *(Current_Message + 6) = INT16_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READWRITE;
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
 *(Current_Message + 11 + string_length_parameter + 3) = P74_ENTRIES;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 while (j < P74_ENTRIES){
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
/******************************************************************************/
#define P75_ENTRIES	4
void MESSAGE_CREATOR_PARAMETER_75(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 __flash char *p = "Group 3 Output Selector (AES5/AES6)";
 
 __flash char *p_entries[P75_ENTRIES];
 int string_length_entries;
 int value[P75_ENTRIES];
 
 string_length_parameter = cstrlen(p);
 
 p_entries[0] = "Emb. Audio Grp 1";
 value[0] = 0;
 p_entries[1] = "Emb. Audio Grp 2";
 value[1] = 1;
 p_entries[2] = "Emb. Audio Grp 3";
 value[2] = 2;
 p_entries[3] = "Emb. Audio Grp 4";
 value[3] = 3;
 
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
 *(Current_Message + 11 + string_length_parameter + 3) = P75_ENTRIES;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 while (j < P75_ENTRIES){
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
/******************************************************************************/
#define P78_ENTRIES	2
void MESSAGE_CREATOR_PARAMETER_78(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 __flash char *p = "PCM Metadata";
 
 __flash char *p_entries[P78_ENTRIES];
 int string_length_entries;
 int value[P78_ENTRIES];
 
 string_length_parameter = cstrlen(p);
 
 p_entries[1] = "Disabled";
 value[1] = 0;
 p_entries[0] = "Enabled";
 value[0] = 1;
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_PARAM_TYPE;
 *(Current_Message + 6) = INT16_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READWRITE;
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
 *(Current_Message + 11 + string_length_parameter + 3) = P78_ENTRIES;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 while (j < P78_ENTRIES){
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
/******************************************************************************/
#define P72_ENTRIES	9
void MESSAGE_CREATOR_PARAMETER_72(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 __flash char *p = "Dolby Decoder Input";
 
 __flash char *p_entries[P72_ENTRIES];
 int string_length_entries;
 int value[P72_ENTRIES];
 
 string_length_parameter = cstrlen(p);
 
 p_entries[0] = "Emb. Audio Grp 1 - AES1";
 value[0] = 0;
 p_entries[1] = "Emb. Audio Grp 1 - AES2";
 value[1] = 1;
 p_entries[2] = "Emb. Audio Grp 2 - AES1";
 value[2] = 2;
 p_entries[3] = "Emb. Audio Grp 2 - AES2";
 value[3] = 3;
 p_entries[4] = "Emb. Audio Grp 3 - AES1";
 value[4] = 4;
 p_entries[5] = "Emb. Audio Grp 3 - AES2";
 value[5] = 5;
 p_entries[6] = "Emb. Audio Grp 4 - AES1";
 value[6] = 6;
 p_entries[7] = "Emb. Audio Grp 4 - AES2";
 value[7] = 7;
 p_entries[8] = "N/A";
 value[8] = 8;
  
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
 *(Current_Message + 11 + string_length_parameter + 3) = P72_ENTRIES;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 while (j < P72_ENTRIES){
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
void MESSAGE_CREATOR_PARAMETER_52(void)
{
 int string_length, i = 0;
 char version_number = 2;
 __flash char *p = "Metadata";
 
 string_length = cstrlen(p);
 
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
const char Response52_Message[] = {0x00, 0x05, 0x02, 6, chP, chG, chM, SPACE, NO3, NULL,};*/
#define P52_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_52_RESPONSE(void)
{
 int string_length, i = 0;
 char version_number = 2;
 __flash char *p = "Settings";
 
 string_length = cstrlen(p);
 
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
/***************************************************************************************/
#define P53_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_53(void)
{
 int string_length, i = 0;
 char version_number = 2;
 __flash char *p = "Metadata";
 
 string_length = cstrlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x05;
 *(Current_Message + 2) = 0x03;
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
const char Response52_Message[] = {0x00, 0x05, 0x02, 6, chP, chG, chM, SPACE, NO3, NULL,};*/
//#define P52_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_53_RESPONSE(void)
{
 int string_length, i = 0;
 char version_number = 2;
 __flash char *p = "Dolby Decoder Settings";
 
 string_length = cstrlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x05;
 *(Current_Message + 2) = 0x03;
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
#define P54_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_54(void)
{
 int string_length, i = 0;
 char version_number = 2;
 __flash char *p = "Metadata";
 
 string_length = cstrlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x05;
 *(Current_Message + 2) = 0x04;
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
const char Response52_Message[] = {0x00, 0x05, 0x02, 6, chP, chG, chM, SPACE, NO3, NULL,};*/
//#define P52_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_54_RESPONSE(void)
{
 int string_length, i = 0;
 char version_number = 2;
 __flash char *p = "Inputs";
 
 string_length = cstrlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x05;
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
/***************************************************************************************/
#define P54_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_55(void)
{
 int string_length, i = 0;
 char version_number = 2;
 __flash char *p = "Metadata";
 
 string_length = cstrlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x05;
 *(Current_Message + 2) = 0x05;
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
const char Response52_Message[] = {0x00, 0x05, 0x02, 6, chP, chG, chM, SPACE, NO3, NULL,};*/
//#define P52_ENTRIES 2
void MESSAGE_CREATOR_PARAMETER_55_RESPONSE(void)
{
 int string_length, i = 0;
 char version_number = 2;
 __flash char *p = "Outputs";
 
 string_length = cstrlen(p);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x05;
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
/******************************************************************************/
#define P85_ENTRIES 3
void MESSAGE_CREATOR_PARAMETER_85(unsigned char OID1, unsigned char OID2)
{
 int string_length, i = 0;
 char version_number = 2;
 __flash char *p = "AES 1";
 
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
void MESSAGE_CREATOR_PARAMETER_85_RESPONSE(void)
{
 int string_length, i = 0;
 __flash char *p1 = "N/A <#FF0000>";
 __flash char *p2 = "Emb. Audio Grp 1 - AES1 <#00FF00>";
 __flash char *p3 = "Dolby Decoder Ch1/2 <#00FF00>";
 __flash char *p4 = "Dolby Decoder Ch1/2 <#FF0000>";
 __flash char *p;
  
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 8;
 *(Current_Message + 2) = 5;
 
 if (sdi_format == NO_LOCK){
 	p = p1;
	}
 else if (dolby_enabled == NO){
 	p = p2;
	}
 else if (dolby_enabled == YES){
 	if (Dolby_card_status == ERROR)
	   p = p4;
	else
	   p = p3;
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
/******************************************************************************/
#define P86_ENTRIES 3
void MESSAGE_CREATOR_PARAMETER_86(unsigned char OID1, unsigned char OID2)
{
 int string_length, i = 0;
 char version_number = 2;
 __flash char *p = "AES 2";
 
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
void MESSAGE_CREATOR_PARAMETER_86_RESPONSE(void)
{
 int string_length, i = 0;
 __flash char *p1 = "N/A <#FF0000>";
 __flash char *p2 = "Emb. Audio Grp 1 - AES2 <#00FF00>";
 __flash char *p3 = "Dolby Decoder Ch3/4 <#00FF00>";
 __flash char *p4 = "Dolby Decoder Ch3/4 <#FF0000>";
 __flash char *p;
 
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 8;
 *(Current_Message + 2) = 6;
 
 if (sdi_format == NO_LOCK){
 	p = p1;
	}
 else if (dolby_enabled == NO){
 	p = p2;
	}
 else if (dolby_enabled == YES){
 	if (Dolby_card_status == ERROR)
	   p = p4;
	else
	   p = p3;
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
/******************************************************************************/
#define P87_ENTRIES 3
void MESSAGE_CREATOR_PARAMETER_87(unsigned char OID1, unsigned char OID2)
{
 int string_length, i = 0;
 char version_number = 2;
 __flash char *p = "AES 3";
 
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
void MESSAGE_CREATOR_PARAMETER_87_RESPONSE(void)
{
 int string_length, i = 0;
 __flash char *p1 = "N/A <#FF0000>";
 __flash char *p2 = "Emb. Audio Grp 2 - AES1 <#00FF00>";
 __flash char *p3 = "Dolby Decoder Ch5/6 <#00FF00>";
 __flash char *p4 = "Dolby Decoder Ch5/6 <#FF0000>";
 __flash char *p;
 
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 8;
 *(Current_Message + 2) = 7;
 
 if (sdi_format == NO_LOCK){
 	p = p1;
	}
 else if (dolby_enabled == NO){
 	p = p2;
	}
 else if (dolby_enabled == YES){
    if (Dolby_card_status == ERROR)
	   p = p4;
	else
	   p = p3;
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
/******************************************************************************/
#define P88_ENTRIES 3
void MESSAGE_CREATOR_PARAMETER_88(unsigned char OID1, unsigned char OID2)
{
 int string_length, i = 0;
 char version_number = 2;
 __flash char *p = "AES 4";
 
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
void MESSAGE_CREATOR_PARAMETER_88_RESPONSE(void)
{
 int string_length, i = 0;
 __flash char *p1 = "N/A <#FF0000>";
 __flash char *p2 = "Emb. Audio Grp 2 - AES2 <#00FF00>";
 __flash char *p3 = "Dolby Decoder Ch7/8 <#00FF00>";
 __flash char *p4 = "Dolby Decoder Main Program Downmix (LtRt) <#00FF00>";
 __flash char *p5 = "Dolby Decoder Ch7/8 <#FF0000>";
 __flash char *p6 = "Dolby Decoder Main Program Downmix (LtRt) <#FF0000>";
 __flash char *p;
 
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 8;
 *(Current_Message + 2) = 8;
 
 if (sdi_format == NO_LOCK){
 	p = p1;
	}
 else if (dolby_enabled == NO){
 	p = p2;
	}
 else if (dolby_enabled == YES){
 	if (dolby_stereo_output == 0){
	   if (Dolby_card_status == ERROR)
	   	  p = p5;
	   else
	      p = p3;
	   }
	else{
	   if (Dolby_card_status == ERROR)
	   	  p = p6;
	   else
	      p = p4;
	   }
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
/******************************************************************************/
#define P88_ENTRIES 3
void MESSAGE_CREATOR_PARAMETER_89(unsigned char OID1, unsigned char OID2)
{
 int string_length, i = 0;
 char version_number = 2;
 __flash char *p = "AES 5";
 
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
void MESSAGE_CREATOR_PARAMETER_89_RESPONSE(void)
{
 int string_length, i = 0;
 __flash char *p1 = "N/A <#FF0000>";
 __flash char *p2 = "Emb. Audio Grp 1 - AES1 <#00FF00>";
 __flash char *p3 = "Emb. Audio Grp 1 - AES2 <#00FF00>";
 __flash char *p4 = "Emb. Audio Grp 2 - AES1 <#00FF00>";
 __flash char *p5 = "Emb. Audio Grp 2 - AES2 <#00FF00>";
 __flash char *p6 = "Emb. Audio Grp 3 - AES1 <#00FF00>";
 __flash char *p7 = "Emb. Audio Grp 3 - AES2 <#00FF00>";
 __flash char *p8 = "Emb. Audio Grp 4 - AES1 <#00FF00>";
 __flash char *p9 = "Emb. Audio Grp 4 - AES2 <#00FF00>";
 __flash char *p;
 
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 8;
 *(Current_Message + 2) = 9;
 
 if (sdi_format == NO_LOCK){
 	p = p1;
	}
 else if (dolby_selector == 0)
 	p = p2;
 else if (dolby_selector == 1)
 	p = p2;
 else if (dolby_selector == 2)
 	p = p4;
 else if (dolby_selector == 3)
 	p = p4;
 else if (dolby_selector == 4)
 	p = p6;
 else if (dolby_selector == 5)
 	p = p6;
 else if (dolby_selector == 6)
 	p = p8;
 else if (dolby_selector == 7)
 	p = p8;
 else
 	p = p2;
	 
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
/******************************************************************************/
#define P88_ENTRIES 3
void MESSAGE_CREATOR_PARAMETER_8A(unsigned char OID1, unsigned char OID2)
{
 int string_length, i = 0;
 char version_number = 2;
 __flash char *p = "AES 6";
 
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
void MESSAGE_CREATOR_PARAMETER_8A_RESPONSE(void)
{
 int string_length, i = 0;
 __flash char *p1 = "N/A <#FF0000>";
 __flash char *p2 = "Emb. Audio Grp 1 - AES1 <#00FF00>";
 __flash char *p3 = "Emb. Audio Grp 1 - AES2 <#00FF00>";
 __flash char *p4 = "Emb. Audio Grp 2 - AES1 <#00FF00>";
 __flash char *p5 = "Emb. Audio Grp 2 - AES2 <#00FF00>";
 __flash char *p6 = "Emb. Audio Grp 3 - AES1 <#00FF00>";
 __flash char *p7 = "Emb. Audio Grp 3 - AES2 <#00FF00>";
 __flash char *p8 = "Emb. Audio Grp 4 - AES1 <#00FF00>";
 __flash char *p9 = "Emb. Audio Grp 4 - AES2 <#00FF00>";
 __flash char *p;
 
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 8;
 *(Current_Message + 2) = 10;
 
 if (sdi_format == NO_LOCK){
 	p = p1;
	}
 else if (dolby_selector == 0)
 	p = p3;
 else if (dolby_selector == 1)
 	p = p3;
 else if (dolby_selector == 2)
 	p = p5;
 else if (dolby_selector == 3)
 	p = p5;
 else if (dolby_selector == 4)
 	p = p7;
 else if (dolby_selector == 5)
 	p = p7;
 else if (dolby_selector == 6)
 	p = p9;
 else if (dolby_selector == 7)
 	p = p9;
 else
 	p = p3;
	
  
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
				
