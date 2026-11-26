// Dashboard.c

#include "common.h"
#include "paramdef.h"
#include "OpenGear.h"
#include "CANmsg.h"
#include "CAN.h"
#include "Dashboardleveler.h"
#include "eeprom.h"
//#include "as.h"


unsigned char sd, hd, frame_rate_50, frame_rate_60, lock1080, lock720, lock525, lock625, lock60_5994;
unsigned char volume_upper, volume_lower;
unsigned char aes_volume_upper, aes_volume_lower;
unsigned char aes1_format, aes2_format, aes3_format, aes4_format, aes5_format, aes6_format, aes7_format, aes8_format;
unsigned char aes1_compressed, aes2_compressed, aes3_compressed, aes4_compressed, aes5_compressed, aes6_compressed, aes7_compressed, aes8_compressed;
unsigned char dialnorm_settings, pdialnorm_settings = 0xFF, dialnorm_change, pcm_delay, ppcm_delay = 0xFF;
unsigned char dolby_card_active, pdolby_card_active, dolby_card_active2_change, dolby_card_active3_change, dolby_card_active4_change;
unsigned char save_settings = NO;
unsigned char raw_dolby_card_active;
unsigned char hd_audio_clock, phd_audio_clock;

// VANC LINE NUMBER
unsigned char line_number_MSB = 0, line_number_LSB = 0, pline_number_MSB, pline_number_LSB;

unsigned char max_programs = 4;
							
//struct Dolby_AC3_Program AC3_Program[MAX_PROGRAMS], pAC3_Program[MAX_PROGRAMS];
unsigned char datarate[MAX_PROGRAMS], pdatarate[MAX_PROGRAMS];
unsigned char segment_id[MAX_PROGRAMS];
unsigned char program_id[MAX_PROGRAMS];
unsigned char acmod[MAX_PROGRAMS], pacmod[MAX_PROGRAMS];
unsigned char bsmod[MAX_PROGRAMS];
unsigned char clev[MAX_PROGRAMS], pclev[MAX_PROGRAMS];
unsigned char slev[MAX_PROGRAMS], pslev[MAX_PROGRAMS];
unsigned char dsurmod[MAX_PROGRAMS], pdsurmod[MAX_PROGRAMS];
unsigned char lfeon[MAX_PROGRAMS], plfeon[MAX_PROGRAMS];
unsigned char dialnorm[MAX_PROGRAMS], pdialnorm[MAX_PROGRAMS];
	   //unsigned char mixlevel;
	   //unsigned char roomtype;
	   //unsigned char copyrightb;
unsigned char xbsi1e[MAX_PROGRAMS], pxbsi1e[MAX_PROGRAMS];
unsigned char dmixmod[MAX_PROGRAMS], pdmixmod[MAX_PROGRAMS];
unsigned char ltrt_clev[MAX_PROGRAMS], pltrt_clev[MAX_PROGRAMS];
unsigned char ltrt_slev[MAX_PROGRAMS], pltrt_slev[MAX_PROGRAMS];
unsigned char loro_clev[MAX_PROGRAMS], ploro_clev[MAX_PROGRAMS];
unsigned char loro_slev[MAX_PROGRAMS], ploro_slev[MAX_PROGRAMS];
	   

unsigned char parameter_tx_complete = YES;
unsigned char parameter_refresh = PARAMETER_MAX;
unsigned char aes1_lock=0, aes2_lock=0, aes3_lock=0, aes4_lock=0;
unsigned char aes5_lock=0, aes6_lock=0, aes7_lock=0, aes8_lock=0;
unsigned char aes_lock1=0, aes_lock2=0;



unsigned char audio_group_detect;


//unsigned char audio1 = 0, audio2 = 0;

//unsigned char OID_check1 = 0;
//unsigned char OID_check0 = 0;
unsigned char frame_tx = NO;

unsigned char vanc_detected, pvanc_detected;//, metadata_removal;
unsigned char psd, phd, pframe_rate_50, pframe_rate_60, plock1080, plock720, plock60_5994, plock525, plock625;
//unsigned char metadata_change = 0, table[NO_OF_METADATA_PARAMETERS], check_metadata_change = YES;
unsigned char dolbye_config, framerate;
unsigned char pdolbye_config, pframerate;




// old

unsigned char x=0;
unsigned char dashboard_enabled = YES;
unsigned char create_message = YES;
unsigned char no_more_programs = NO;
unsigned char datarate_count = 0;
unsigned char program_count = 0;
unsigned char sdi_change = 0;

unsigned char FPGALetter, FPGABuild, FPGAMinor, FPGAMajor;
unsigned char alteraProgReady = NO;
unsigned char alteraEraseComplete = NO;
unsigned char alteraProgStart = NO;
unsigned char productName[16];
unsigned char fpga_firmware_check = YES, pfpga_firmware_check = YES;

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
unsigned char pgroup_sel1 = 0xFF;
unsigned char pgroup_sel2 = 0xFF;
unsigned char audio1 = 0, audio2 = 0;
unsigned char save_settings_output = NO;
unsigned char save_settings_input = NO;
unsigned char save_settings_audio = NO;
unsigned char signal_status_change = NO;

unsigned char group_sel1 = 0, group_sel2 = 0;
unsigned char cascade=0, aes1_output=1, aes2_output=2, aes3_output=3, aes4_output=4;
unsigned char aes5_output=5, aes6_output=6, aes7_output=7, aes8_output=8;

unsigned char parameter_change = NO;



unsigned char aes1_output_trimH = 0, aes2_output_trimH = 0;
unsigned char aes3_output_trimH = 0, aes4_output_trimH = 0;
unsigned char aes5_output_trimH = 0, aes6_output_trimH = 0;
unsigned char aes7_output_trimH = 0, aes8_output_trimH = 0;
unsigned char aes1_output_trimL = 0, aes2_output_trimL = 0;
unsigned char aes3_output_trimL = 0, aes4_output_trimL = 0;
unsigned char aes5_output_trimL = 0, aes6_output_trimL = 0;
unsigned char aes7_output_trimL = 0, aes8_output_trimL = 0;
unsigned char agc_or_leveler;


unsigned char aes1_output_agc_enabled = 0;
unsigned char aes2_output_agc_enabled = 0;
unsigned char aes3_output_agc_enabled = 0;
unsigned char aes4_output_agc_enabled = 0;
unsigned char aes5_output_agc_enabled = 0;
unsigned char aes6_output_agc_enabled = 0;
unsigned char aes7_output_agc_enabled = 0;
unsigned char aes8_output_agc_enabled = 0;

unsigned char target1 = 0xFF, target2 = 0xE3;
unsigned char ratio1 = 0, ratio2 = 4;
unsigned char range1 = 0, range2 = 12;
unsigned char peak1 = 0xFF, peak2 = 0;
unsigned char threshold = 0;

unsigned char OID_check1 = 0;
unsigned char OID_check0 = 0;


const char MenuName_Message[] = {0x00, 0x00, 0x00, 10, chC, cha, chr, chd, SPACE, chI, chn, chf, cho, NULL}; 
const char MenuName0_Message[] = {0x00, 0x00, 0x01, 12, chC, cha, chr, chd, SPACE, chS, cht, cha, cht, chu, chs, NULL};
const char MenuName1_Message[] = {0x00, 0x01, 0x02, 17, chA, chu, chd, chi, cho, SPACE, chP, chr, cho, chc, che, chs, chs, chi, chn, chg, NULL}; 
const char MenuName2_Message[] = {0x00, 0x01, 0x00, 11, chI, chn, chp, chu, cht, SPACE, chT, chr, chi, chm, NULL}; 
//const char MenuName3_Message[] = {0x00, 0x01, 0x01, 4, chA, chG, chC, NULL};
const char MenuName3_Message[] = {0x00, 0x01, 0x01,8, chR, cho, chu, cht, chi, chn, chg, NULL}; 


const char Menu0OID_Message[] = {0x00, 0x00, 0x00, 6, 0x01, 0x05, 0x01, 0x06, 0x01, 0x02, 0x01, 0x07, 0x01, 0x0B, 0x01, 0x04, 0x03, 0x02}; 
//const char Menu1OID_Message[] = {0x00, 0x00, 0x01, 13, 0x02, 0x04, 0x02, 0x01, 2, 0x0f, 0x02, 0x05, 0x02, 0x06, 0x02, 0x07, 0x02, 0x08, 0x02, 0x09, 0x02, 0x0A, 0x02, 0x0B, 0x02, 0x0C, 0x02, 0x02, 0x02, 0x03};
const char Menu1OID_Message[] = {0x00, 0x00, 0x01, 4, 0x02, 0x04, 2, 0x0f, 0x02, 0x02, 0x02, 0x03};
const char Menu2OID_Message[] = {0x00, 0x01, 0x02, 12, 4,1, 0x03, 0x23, 0x03, 0x1A, 0x03, 0x20, 0x03, 0x21, 0x03, 0x22, 0x03, 0x01B, 0x03, 0x1C, 0x03, 0x1D, 0x03, 0x1F, 0x03, 0x1E, 0x03, 0x0E, }; 
//const char Menu2OID_Message[] = {0x00, 0x01, 0x02, 11, 4,1, 0x03, 0x1A, 0x03, 0x20, 0x03, 0x21, 0x03, 0x22, 0x03, 0x01B, 0x03, 0x1C, 0x03, 0x1D, 0x03, 0x1F, 0x03, 0x1E, 0x03, 0x0E}; 
const char Menu3OID_Message[] = {0x00, 0x01, 0x00, 11, 0x03, 0x12, 0x03, 0x13, 0x03, 0x14, 0x03, 0x15, 0x03, 0x16, 0x03, 0x17, 0x03, 0x18, 0x03, 0x19, 0x03, 0x10, 0x03, 0x11, 0x03, 0x0D}; 
const char Menu4OID_Message[] = {0x00, 0x01, 0x01, 5, 0x03, 0x01, 0x03, 0x03, 0x03, 0x04, 0x03, 0x05, 0x03, 0x02}; 


const char MenuSet_Message[] = {0x00, 0x00, 0x00, 7, chS, cht, cha, cht, chu, chs, NULL};
const char MenuSet1_Message[] = {0x00, 0x01, 0x00, 8, chC, cho, chn, cht, chr, cho, chl, NULL};

const char ParamOIDS_Message[] = {0x00, 0x00, 0x00, 29, 4,1, 2, 0x0f, 0x01, 0x05, 0x01, 0x02, 0x01, 0x0B,
							0x01, 0x06, 0x01, 0x04, 0x02, 0x01, 0x02, 0x02, 0x02, 0x03, 0x02, 0x04, 
							0x02, 0x05, 0x02, 0x06, 0x02, 0x07, 0x02, 0x08, 0x02, 0x09,	0x02, 0x0A,
							0x02, 0x0B, 0x02, 0x0C, 0x03, 0x01, 0x03, 0x05, 0x03, 0x03, 0x03, 0x04,
							0x03, 0x1B, 0x03, 0x1F,	0x03, 0x1D,	0x03, 0x1E, 0x03, 0x1C, 0x03, 0x23,	
							0x03, 0x02,
							}; 
							
const char ParamProductName_Message[] = {0x00, 0x01, 0x05, 7, chM, NO6, NO2, NO0, NO5, chA, NULL};
const char ParamName_Message[] = {0x00, 0x01, 0x06, 32, 
	 					 chM, chD, DASH, chS, chD, chI, SPACE, 
						 chE, chm, chb, che, chd, chd, che, chd, SPACE,
						 chA, chu, chd, chi, cho, SPACE,
						 chP, chr, cho, chc, che, chs, chs, cho, chr, NULL};
const char ParamManuName_Message[] = {0x00, 0x01, 0x02, 18, chW, cha, chr, chd, DASH, chB, che, chc, chk, 
	 						   SPACE, chS, chy, chs, cht, che, chm, chs, NULL};
const char ParamBoardRev_Message[] = {0x00, 0x01, 0x07, 6, chI, chs, chs, DOT, 0x30+BOARD_ISSUE, NULL};
char ParamSoftwareRev_Message[] = {0x00, 0x01, 0x0B, 5, NO1, DOT, NO0, 0x30+SOFTWARE_VERSION, NULL};
const char ParamWebsite_Message[] = {0x00, 0x01, 0x04, 18, chw, chw, chw, DOT, chw, cha, chr, chd, DASH, chb, che, chc, chk, DOT,
	 					   chc, cho, chm, NULL};

// Website 
const char ParameterWebsite_Message[] = {0x00, 0x01, 0x04, 17, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x02, WIDGET_TEXT_DISPLAY, 8, chW, che, chb, chs, chi, cht, che, NULL, NULL_CONSTRAINT, 0};
							
// Product ID 
const char ParameterProduct_Message[] = {0x00, 0x01, 0x05, 17, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x02, WIDGET_TEXT_DISPLAY, 8, chP, chr, cho, chd, chu, chc, cht, NULL, NULL_CONSTRAINT, 0};

// Product Name 
const char ParameterName_Message[] = {0x00, 0x01, 0x06, 14, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x02, WIDGET_TEXT_DISPLAY, 5, chN, cha, chm, che, NULL, NULL_CONSTRAINT, 0};

// Manufacturer Name
const char ParameterManu_Message[] = {0x00, 0x01, 0x02, 21, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x02, WIDGET_TEXT_DISPLAY, 13, chM, cha, chn, chu, chf, cha, chc, cht, chu, chr, 
							che, chr, NULL, NULL_CONSTRAINT, 0};

// Board Revision 
const char ParameterBoard_Message[] = {0x00, 0x01, 0x07, 20, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x02, WIDGET_TEXT_DISPLAY, 10, chB, cho, cha, chr, chd, SPACE, chR, che, chv, NULL, 
							NULL_CONSTRAINT, 0};

// Software Revision
const char ParameterSoftware_Message[] = {0x00, 0x01, 0x0B, 22, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x02, WIDGET_TEXT_DISPLAY, 13, chS, cho, chf, cht, chw, cha, chr, che, SPACE, 
							chR, che, chv, NULL, NULL_CONSTRAINT, 0};

// SDI FORMAT
const char Parameter24_Message[] = {0x00, 0x02, 0x04, 45, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x02, WIDGET_TEXT_DISPLAY, 11, chS, chD, chI, SPACE, chF, cho, chr, chm, cha, cht, NULL,
							CHOICE_CONSTRAINT, 25, 3, 
							0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
							0x00, 0x01, 3, chS, chD, NULL, 
							0x00, 0x02, 3, chH, chD, NULL};

// SIGNAL STATUS
const char Parameter21_Message[] = {0x00, 0x02, 0x01, 79, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x02, WIDGET_TEXT_DISPLAY, 14, chS, chi, chg, chn, cha, chl, SPACE, chS, cht, cha, cht, chu, chs, NULL,
							ALARM_TABLE, 57, 4, 
							0x00, 0x00, 3, chO, chK, NULL, 
							0x01, 0x02, 13, chN, cho, SPACE, chS, chD, chI, SPACE, chI, chn, chp, chu, cht, NULL,
							0x02, 0x01, 14, chA, chE, chS, NO1, SPACE, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
							0x03, 0x01, 14, chA, chE, chS, NO2, SPACE, chU, chn, chl, cho, chc, chk, che, chd, NULL,
							};
							
// AES1
const char Parameter22_Message[] = {0x00, 0x02, 0x02, 93, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x02, WIDGET_TEXT_DISPLAY, 21, chE, chx, cht, che, chr, chn, cha, chl, SPACE, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO1, NULL, 
							CHOICE_CONSTRAINT, 65, 4, 
							0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
							0x00, 0x01, 11, chL, cho, chc, chk, che, chd, DASH, chP, chC, chM, NULL, 
							0x00, 0x03, 15, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chE, NULL,
							0x00, 0x02, 17, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chA, chC, NO3, NULL,
							};

// AES2 
const char Parameter23_Message[] = {0x00, 0x02, 0x03, 93, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x02, WIDGET_TEXT_DISPLAY, 21, chE, chx, cht, che, chr, chn, cha, chl, SPACE, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO2, NULL, 
							CHOICE_CONSTRAINT, 65, 4, 
							0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
							0x00, 0x01, 11, chL, cho, chc, chk, che, chd, DASH, chP, chC, chM, NULL, 
							0x00, 0x03, 15, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chE, NULL,
							0x00, 0x02, 17, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chA, chC, NO3, NULL,
							};
// Embedded AES1
const char Parameter25_Message[] = {0x00, 0x02, 0x05, 89, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x02, WIDGET_TEXT_DISPLAY, 17, chE, chm, chb, che, chd, chd, che, chd, SPACE, chI, chn, chp, chu, cht, SPACE, NO1, NULL, 
							CHOICE_CONSTRAINT, 65, 4, 
							0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
							0x00, 0x01, 11, chL, cho, chc, chk, che, chd, DASH, chP, chC, chM, NULL, 
							0x00, 0x03, 15, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chE, NULL,
							0x00, 0x02, 17, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chA, chC, NO3, NULL,
							};

// Embedded AES2 
const char Parameter26_Message[] = {0x00, 0x02, 0x06, 89, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x02, WIDGET_TEXT_DISPLAY, 17, chE, chm, chb, che, chd, chd, che, chd, SPACE, chI, chn, chp, chu, cht, SPACE, NO2, NULL, 
							CHOICE_CONSTRAINT, 65, 4, 
							0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
							0x00, 0x01, 11, chL, cho, chc, chk, che, chd, DASH, chP, chC, chM, NULL, 
							0x00, 0x03, 15, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chE, NULL,
							0x00, 0x02, 17, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chA, chC, NO3, NULL,
							};

// Embedded AES3
const char Parameter27_Message[] = {0x00, 0x02, 0x07, 89, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x02, WIDGET_TEXT_DISPLAY, 17, chE, chm, chb, che, chd, chd, che, chd, SPACE, chI, chn, chp, chu, cht, SPACE, NO3, NULL, 
							CHOICE_CONSTRAINT, 65, 4, 
							0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
							0x00, 0x01, 11, chL, cho, chc, chk, che, chd, DASH, chP, chC, chM, NULL, 
							0x00, 0x03, 15, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chE, NULL,
							0x00, 0x02, 17, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chA, chC, NO3, NULL,
							};

// Embedded AES4 
const char Parameter28_Message[] = {0x00, 0x02, 0x08, 89, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x02, WIDGET_TEXT_DISPLAY, 17, chE, chm, chb, che, chd, chd, che, chd, SPACE, chI, chn, chp, chu, cht, SPACE, NO4, NULL, 
							CHOICE_CONSTRAINT, 65, 4, 
							0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
							0x00, 0x01, 11, chL, cho, chc, chk, che, chd, DASH, chP, chC, chM, NULL, 
							0x00, 0x03, 15, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chE, NULL,
							0x00, 0x02, 17, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chA, chC, NO3, NULL,
							};
// Embedded AES5
const char Parameter29_Message[] = {0x00, 0x02, 0x09, 89, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x02, WIDGET_TEXT_DISPLAY, 17, chE, chm, chb, che, chd, chd, che, chd, SPACE, chI, chn, chp, chu, cht, SPACE, NO5, NULL, 
							CHOICE_CONSTRAINT, 65, 4, 
							0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
							0x00, 0x01, 11, chL, cho, chc, chk, che, chd, DASH, chP, chC, chM, NULL, 
							0x00, 0x03, 15, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chE, NULL,
							0x00, 0x02, 17, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chA, chC, NO3, NULL,
							};

// Embedded AES6 
const char Parameter2A_Message[] = {0x00, 0x02, 0x0A, 89, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x02, WIDGET_TEXT_DISPLAY, 17, chE, chm, chb, che, chd, chd, che, chd, SPACE, chI, chn, chp, chu, cht, SPACE, NO6, NULL, 
							CHOICE_CONSTRAINT, 65, 4, 
							0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
							0x00, 0x01, 11, chL, cho, chc, chk, che, chd, DASH, chP, chC, chM, NULL, 
							0x00, 0x03, 15, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chE, NULL,
							0x00, 0x02, 17, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chA, chC, NO3, NULL,
							};
// Embedded AES7
const char Parameter2B_Message[] = {0x00, 0x02, 0x0B, 89, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x02, WIDGET_TEXT_DISPLAY, 17, chE, chm, chb, che, chd, chd, che, chd, SPACE, chI, chn, chp, chu, cht, SPACE, NO7, NULL, 
							CHOICE_CONSTRAINT, 65, 4, 
							0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
							0x00, 0x01, 11, chL, cho, chc, chk, che, chd, DASH, chP, chC, chM, NULL, 
							0x00, 0x03, 15, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chE, NULL,
							0x00, 0x02, 17, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chA, chC, NO3, NULL,
							};

// Embedded AES8 
const char Parameter2C_Message[] = {0x00, 0x02, 0x0C, 89, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x02, WIDGET_TEXT_DISPLAY, 17, chE, chm, chb, che, chd, chd, che, chd, SPACE, chI, chn, chp, chu, cht, SPACE, NO8, NULL, 
							CHOICE_CONSTRAINT, 65, 4, 
							0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
							0x00, 0x01, 11, chL, cho, chc, chk, che, chd, DASH, chP, chC, chM, NULL, 
							0x00, 0x03, 15, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chE, NULL,
							0x00, 0x02, 17, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chA, chC, NO3, NULL,
							};
// READ-WRITE PARAMETERS
/*const char Parameter33_Message[] = {0x00, 0x03, 0x03, 250, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x02, WIDGET_RADIO, 18, chE, chm, chb, che, chd, chd, che, chd, SPACE, chO, chu, cht, chp, chu, cht, SPACE, NO1, NULL, 
							CHOICE_CONSTRAINT, 223, 11, 
							0x00, 0x00, 9, chN, cho, SPACE, chA, chu, chd, chi, cho, NULL, 
							
							0x00, 0x01, 21, chE, chx, cht, che, chr, chn, cha, chl, SPACE, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO1, NULL, 
							0x00, 0x02, 21, chE, chx, cht, che, chr, chn, cha, chl, SPACE, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO2, NULL, 
							
							0x00, 0x03, 19, chE, chm, chb, che, chd, chd, che, chd, SPACE, chI, chn, chp, chu, cht, SPACE, NO1, SPACE, SPACE, NULL, 
							0x00, 0x04, 17, chE, chm, chb, che, chd, chd, che, chd, SPACE, chI, chn, chp, chu, cht, SPACE, NO2, NULL, 
							0x00, 0x05, 17, chE, chm, chb, che, chd, chd, che, chd, SPACE, chI, chn, chp, chu, cht, SPACE, NO3, NULL, 
							0x00, 0x06, 17, chE, chm, chb, che, chd, chd, che, chd, SPACE, chI, chn, chp, chu, cht, SPACE, NO4, NULL, 
							0x00, 0x07, 17, chE, chm, chb, che, chd, chd, che, chd, SPACE, chI, chn, chp, chu, cht, SPACE, NO5, NULL, 
							0x00, 0x08, 17, chE, chm, chb, che, chd, chd, che, chd, SPACE, chI, chn, chp, chu, cht, SPACE, NO6, NULL, 
							0x00, 0x09, 17, chE, chm, chb, che, chd, chd, che, chd, SPACE, chI, chn, chp, chu, cht, SPACE, NO7, NULL, 
							0x00, 0x0A, 17, chE, chm, chb, che, chd, chd, che, chd, SPACE, chI, chn, chp, chu, cht, SPACE, NO8, NULL, 
							};
*/
// Header
const char Parameter31_Message[] = {0x00, 0x03, 0x01, 130, 0x02, INT16_ARRAY_TYPE, 16, ACCESS_READONLY,
		 	  				0x00, WIDGET_ARRAY_HEADER_VERTICAL, 8, chC, chh, cha, chn, chn, che, chl, NULL, 
							CHOICE_CONSTRAINT, 113, 8, 
							0x00, 0x00, 11, chE, chm, chb, chd, SPACE, chO, chu, cht, SPACE, NO1, NULL, 
							0x00, 0x01, 11, chE, chm, chb, chd, SPACE, chO, chu, cht, SPACE, NO2, NULL, 
							0x00, 0x02, 11, chE, chm, chb, chd, SPACE, chO, chu, cht, SPACE, NO3, NULL, 
							0x00, 0x03, 11, chE, chm, chb, chd, SPACE, chO, chu, cht, SPACE, NO4, NULL, 
							0x00, 0x04, 11, chE, chm, chb, chd, SPACE, chO, chu, cht, SPACE, NO5, NULL, 
							0x00, 0x05, 11, chE, chm, chb, chd, SPACE, chO, chu, cht, SPACE, NO6, NULL, 
							0x00, 0x06, 11, chE, chm, chb, chd, SPACE, chO, chu, cht, SPACE, NO7, NULL, 
							0x00, 0x07, 11, chE, chm, chb, chd, SPACE, chO, chu, cht, SPACE, NO8, NULL, 
							};
const char Response31_Message[] = {0x00, 0x03, 0x01, 8,  
							0x00, 0x00, 0x00, 0x01, 0x00, 0x02, 0x00, 0x03, 0x00, 0x04, 0x00, 0x05,
							0x00, 0x06, 0x00, 0x07,
							};

// Manufacturer Name
const char Parameter32_Message[] = {0x00, 0x03, 0x02, 17, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x02, WIDGET_TITLE_HEADER, 6, chT, chi, cht, chl, che, NULL, NULL_CONSTRAINT, 0};

const char Response32_Message[] = {0x00, 0x03, 0x02, 59, ASTERISK, chT, chh, che, SPACE, chA, chu, chd, chi, cho, SPACE,
	  	   					chP, chr, cho, chc, che, chs, chs, cho, chr, SPACE, chi, chs, SPACE, chl, chi, chm, chi, cht, che, chd, SPACE, 
							cht, cho, SPACE, chf, cho, chu, chr, SPACE, chi, chn, chp, chu, cht, chs, SPACE, cha, cht,
							SPACE, cho, chn, che, SPACE, cht, chi, chm, che, NULL};
							
// EMBEDDED AES1
const char Parameter33_Message[] = {0x00, 0x03, 0x03, 237, 0x02, INT16_ARRAY_TYPE, 16, ACCESS_READWRITE,
		 	  				0x00, WIDGET_COMBO_BOX, 7, chS, cho, chu, chr, chc, che, NULL, 
							CHOICE_CONSTRAINT, 223, 11, 
							0x00, 0x00, 9, chN, cho, SPACE, chA, chu, chd, chi, cho, NULL, 
							
							0x00, 0x01, 21, chE, chx, cht, che, chr, chn, cha, chl, SPACE, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO1, NULL, 
							0x00, 0x02, 21, chE, chx, cht, che, chr, chn, cha, chl, SPACE, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO2, NULL, 
							
							0x00, 0x03, 19, chE, chm, chb, che, chd, chd, che, chd, SPACE, chI, chn, chp, chu, cht, SPACE, NO1, SPACE, SPACE, NULL, 
							0x00, 0x04, 17, chE, chm, chb, che, chd, chd, che, chd, SPACE, chI, chn, chp, chu, cht, SPACE, NO2, NULL, 
							0x00, 0x05, 17, chE, chm, chb, che, chd, chd, che, chd, SPACE, chI, chn, chp, chu, cht, SPACE, NO3, NULL, 
							0x00, 0x06, 17, chE, chm, chb, che, chd, chd, che, chd, SPACE, chI, chn, chp, chu, cht, SPACE, NO4, NULL, 
							0x00, 0x07, 17, chE, chm, chb, che, chd, chd, che, chd, SPACE, chI, chn, chp, chu, cht, SPACE, NO5, NULL, 
							0x00, 0x08, 17, chE, chm, chb, che, chd, chd, che, chd, SPACE, chI, chn, chp, chu, cht, SPACE, NO6, NULL, 
							0x00, 0x09, 17, chE, chm, chb, che, chd, chd, che, chd, SPACE, chI, chn, chp, chu, cht, SPACE, NO7, NULL, 
							0x00, 0x0A, 17, chE, chm, chb, che, chd, chd, che, chd, SPACE, chI, chn, chp, chu, cht, SPACE, NO8, NULL, 
							};
char Response33_Message[] = {0x00, 0x03, 0x03, 8,  
							0x00, 0x00, 0x00, 0x01, 0x00, 0x02, 0x00, 0x03, 0x00, 0x04, 0x00, 0x05,
							0x00, 0x06, 0x00, 0x07,
							};

char Receive33_Message[] = {0x00, 0x03, 0x03, 8,  
							0x00, 0x00, 0x00, 0x01, 0x00, 0x02, 0x00, 0x03, 0x00, 0x04, 0x00, 0x05,
							0x00, 0x06, 0x00, 0x07,
							};
							
// AES1 Input Trim 
const char Parameter34_Message[] = {0x00, 0x03, 0x04, 25, 0x02, INT16_ARRAY_TYPE, 16, ACCESS_READWRITE,
		 	  				0x00, WIDGET_SPINNER,
							10, chG, cha, chi, chn, SPACE, OPEN_BRACKET, chd, chB, CLOSED_BRACKET, NULL, 
							RANGE_CONSTRAINT, 6,
							0xFF, 0xF1, 0x00, 15, 0x00, 1};

char Response34_Message[] = {0x00, 0x03, 0x04, 8,  
							0x00, 0x00, 0x00, 0x01, 0x00, 0x02, 0x00, 0x03, 0x00, 0x04, 0x00, 0x05,
							0x00, 0x06, 0x00, 0x07,
							};
char Receive34_Message[] = {0x00, 0x03, 0x04, 8,  
							0x00, 0x00, 0x00, 0x01, 0x00, 0x02, 0x00, 0x03, 0x00, 0x04, 0x00, 0x05,
							0x00, 0x06, 0x00, 0x07,
							};

// AGC input
const char Parameter35_Message[] = {0x00, 0x03, 0x05, 43, 0x02, INT16_ARRAY_TYPE, 16, ACCESS_READWRITE,
		 	  				0x00, WIDGET_BUTTON_TOGGLE, 16, chA, chu, chd, chi, cho, SPACE, 
							chP, chr, cho, chc, che, chs, chs, cho, chr, NULL, 
							CHOICE_CONSTRAINT, 14, 2, 
							0x00, 0x00, 4, chO, chu, cht, NULL, 
							0x00, 0x01, 3, chI, chn, NULL, 
							};
char Response35_Message[] = {0x00, 0x03, 0x05, 16,  
							0x00, 0x00, 0x00, 0x00, 0,0,0,0,0,0,0,0,0,0,0,0
							};

char Receive35_Message[] = {0x00, 0x03, 0x05, 16,  
							0x00, 0x00, 0x00, 0x00, 0,0,0,0,0,0,0,0,0,0,0,0
							};
							
unsigned char agc_input_count = 0;
// SET AND SAVE 
const char Parameter3C_Message[] = {0x00};
// SET AND SAVE 
const char Parameter3D_Message[] = {0x00};
// SET AND SAVE 
const char Parameter3E_Message[] = {0x00};
		
// AGC input
const char Parameter31A_Message[] = {0x00, 0x03, 0x1A, 239, 0x02, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x00, WIDGET_COMBO_BOX, 8, chI, chn, chp, chu, cht, SPACE, NO1, NULL, 
							CHOICE_CONSTRAINT, 223, 11, 
							0x00, 0x00, 9, chN, cho, cht, SPACE, chU, chs, che, chd, NULL, 
							
							0x00, 0x01, 23, chE, chx, cht, che, chr, chn, cha, chl, SPACE, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO1, SPACE, SPACE, NULL, 
							0x00, 0x02, 21, chE, chx, cht, che, chr, chn, cha, chl, SPACE, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO2, NULL, 
							
							0x00, 0x03, 17, chE, chm, chb, che, chd, chd, che, chd, SPACE, chI, chn, chp, chu, cht, SPACE, NO1, NULL, 
							0x00, 0x04, 17, chE, chm, chb, che, chd, chd, che, chd, SPACE, chI, chn, chp, chu, cht, SPACE, NO2, NULL, 
							0x00, 0x05, 17, chE, chm, chb, che, chd, chd, che, chd, SPACE, chI, chn, chp, chu, cht, SPACE, NO3, NULL, 
							0x00, 0x06, 17, chE, chm, chb, che, chd, chd, che, chd, SPACE, chI, chn, chp, chu, cht, SPACE, NO4, NULL, 
							0x00, 0x07, 17, chE, chm, chb, che, chd, chd, che, chd, SPACE, chI, chn, chp, chu, cht, SPACE, NO5, NULL, 
							0x00, 0x08, 17, chE, chm, chb, che, chd, chd, che, chd, SPACE, chI, chn, chp, chu, cht, SPACE, NO6, NULL, 
							0x00, 0x09, 17, chE, chm, chb, che, chd, chd, che, chd, SPACE, chI, chn, chp, chu, cht, SPACE, NO7, NULL, 
							0x00, 0x0A, 17, chE, chm, chb, che, chd, chd, che, chd, SPACE, chI, chn, chp, chu, cht, SPACE, NO8, NULL, 
							};

// Header
const char Parameter41_Message[] = {0x00, 0x04, 0x01, 17, 0x02, INT16_ARRAY_TYPE, 2, ACCESS_READONLY,
		 	  				0x00, WIDGET_ARRAY_HEADER_VERTICAL, 2, SPACE, NULL, 
							CHOICE_CONSTRAINT, 6, 1, 
							0x00, 0x00, 2, SPACE, NULL, 
							};
const char Response41_Message[] = {0x00, 0x04, 0x01, 2,  
							0x00, 0x00 
							};
							
// Target Level 
const char Parameter31B_Message[] = //{0x00, 0x03, 0x1b, 35, 0x02, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
	  	   					{0x00, 0x03, 0x1b, 35, 0x02, INT16_ARRAY_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				//0x00, WIDGET_SLIDER_HORIZONTAL,
							0x00, WIDGET_SLIDER_VERTICAL, 
							20, chT, cha, chr, chg, che, cht, SPACE, chL, che, chv, che, chl, SPACE, OPEN_BRACKET, chd, chB, chF, chS, CLOSED_BRACKET, NULL, 
							RANGE_CONSTRAINT, 6,
							0xFF, 0xD8, 0x00, 0, 0x00, 1};

// Ratio Level 
const char Parameter31C_Message[] = //{0x00, 0x03, 0x1c, 27, 0x02, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
	  	   					{0x00, 0x03, 0x1c, 27, 0x02, INT16_ARRAY_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				//0x00, WIDGET_SLIDER_HORIZONTAL,
							0x00, WIDGET_SLIDER_VERTICAL, 
							12, chR, cha, cht, chi, cho, SPACE, OPEN_BRACKET, chx, COLON, NO1, CLOSED_BRACKET, NULL, 
							RANGE_CONSTRAINT, 6,
							0, 1, 0x00, 12, 0x00, 1};

// Range 
const char Parameter31D_Message[] = //{0x00, 0x03, 0x1d, 26, 0x02, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
	  	   					{0x00, 0x03, 0x1d, 26, 0x02, INT16_ARRAY_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				//0x00, WIDGET_SLIDER_HORIZONTAL,
							0x00, WIDGET_SLIDER_VERTICAL, 
							11, chR, cha, chn, chg, che, SPACE, OPEN_BRACKET, chd, chB, CLOSED_BRACKET, NULL, 
							RANGE_CONSTRAINT, 6,
							0, 2, 0x00, 24, 0x00, 1};

// Threshold 
const char Parameter31E_Message[] = //{0x00, 0x03, 0x1E, 75, 0x02, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				{0x00, 0x03, 0x1E, 75, 0x02, INT16_ARRAY_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
							0x00, WIDGET_RADIO_VERTICAL, 
							17, chT, chh, chr, che, chs, chh, cho, chl, chd, SPACE, OPEN_BRACKET, chd, chB, chF, chS, CLOSED_BRACKET, NULL, 
							CHOICE_CONSTRAINT, 50, 7, 
							0x00, 0x00, 4, DASH, NO4, NO0, NULL,
							0x00, 0x01, 4, DASH, NO4, NO5, NULL,
							0x00, 0x02, 4, DASH, NO5, NO0, NULL,
							0x00, 0x03, 4, DASH, NO5, NO5, NULL,
							0x00, 0x04, 4, DASH, NO6, NO0, NULL,
							0x00, 0x05, 4, DASH, NO6, NO5, NULL,
							0x00, 0x06, 4, DASH, NO7, NO0, NULL,
							};
		
// Peak 
const char Parameter31F_Message[] = //{0x00, 0x03, 0x1F, 27, 0x02, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
	  	   					{0x00, 0x03, 0x1F, 27, 0x02, INT16_ARRAY_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				//0x00, WIDGET_SLIDER_HORIZONTAL,
							0x00, WIDGET_SLIDER_VERTICAL, 
							12, chP, che, cha, chk, SPACE, OPEN_BRACKET, chd, chB, chF, chS, CLOSED_BRACKET, NULL, 
							RANGE_CONSTRAINT, 6,
							0xFF, 0xF4, 0x00, 0, 0x00, 1};
// Type of Processing
const char Parameter323_Message[] = {0x00, 0x03, 0x23, 45, 0x02, INT16_ARRAY_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x00, WIDGET_COMBO_BOX, 19, chT, chy, chp, che, SPACE, cho, chf, SPACE, chP, chr, cho, chc, che, chs, chs, chi, chn, chg, NULL, 
							CHOICE_CONSTRAINT, 19, 2, 
							0x00, 0x00, 4, chA, chG, chC, NULL, 
							0x00, 0x01, 8, chL, che, chv, che, chl, che, chr, NULL, 
							};
							
MultiFrameMessage Parameter21, Parameter22, Parameter23, Parameter24;
MultiFrameMessage Parameter25, Parameter26, Parameter27, Parameter28, Parameter29, Parameter2A;
MultiFrameMessage Parameter2B, Parameter2C, Parameter41, Response41;
MultiFrameMessage Parameter31, Parameter32, Parameter33, Parameter34, Parameter35;
MultiFrameMessage Parameter3C, Parameter3D, Parameter3E;
MultiFrameMessage Parameter31A, Parameter31B, Parameter31C, Parameter31D, Parameter31E;
MultiFrameMessage Parameter31F;
MultiFrameMessage Parameter323;

MultiFrameMessage ParamOIDS;
MultiFrameMessage Menu0OID, Menu1OID, Menu2OID, Menu3OID, Menu4OID, MenuSet, MenuSet1, MenuSet2;
MultiFrameMessage MenuName, MenuName0, MenuName1, MenuName2, MenuName3;
MultiFrameMessage ParameterProduct, ParameterSoftware, ParameterManu;
MultiFrameMessage ParamProductName, ParamSoftwareRev, ParamManuName;
MultiFrameMessage ParamName, ParameterName;
MultiFrameMessage ParamWebsite, ParameterWebsite;

MultiFrameMessage Response31, Response32, Response33, Response34, Response35;
MultiFrameMessage Receive31, Receive32, Receive33, Receive34, Receive35;
MultiFrameMessage Current_Message_Parameter;
char Current_Message[260];

void MESSAGE_CREATOR_PARAMETER_2F(void);
void MESSAGE_CREATOR_PARAMETER_2F_RESPONSE(void);

void DATA_SETUP(void);
void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index);
void CAN_TX_TIMER(void);

/*****************************************************/
void PARAMETER_UPDATE(void)
{
 if (parameter_change == NO){
 	if ((parameter_change == NO) && (parameter_tx_complete == YES)){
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
   
   //*(ParamBoardRev_Message+8) = board_revision;
      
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

   temp = sizeof(Menu3OID_Message);
   Menu3OID.length = temp;
   Menu3OID.CRC = getMessageCrc(Menu3OID_Message, Menu3OID.length, 0);

   temp = sizeof(Menu4OID_Message);
   Menu4OID.length = temp;
   Menu4OID.CRC = getMessageCrc(Menu4OID_Message, Menu4OID.length, 0);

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
   
   temp = sizeof(Parameter28_Message);
   Parameter28.length = temp;
   Parameter28.CRC = getMessageCrc(Parameter28_Message, Parameter28.length, 0);
  
   temp = sizeof(Parameter29_Message);
   Parameter29.length = temp;
   Parameter29.CRC = getMessageCrc(Parameter29_Message, Parameter29.length, 0);
  
   temp = sizeof(Parameter2A_Message);
   Parameter2A.length = temp;
   Parameter2A.CRC = getMessageCrc(Parameter2A_Message, Parameter2A.length, 0);
   
   WDR();
   
   temp = sizeof(Parameter2B_Message);
   Parameter2B.length = temp;
   Parameter2B.CRC = getMessageCrc(Parameter2B_Message, Parameter2B.length, 0);

   temp = sizeof(Parameter2C_Message);
   Parameter2C.length = temp;
   Parameter2C.CRC = getMessageCrc(Parameter2C_Message, Parameter2C.length, 0);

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
   
   temp = sizeof(Parameter3C_Message);
   Parameter3C.length = temp;
   Parameter3C.CRC = getMessageCrc(Parameter3C_Message, Parameter3C.length, 0);
  
   temp = sizeof(Parameter3D_Message);
   Parameter3D.length = temp;
   Parameter3D.CRC = getMessageCrc(Parameter3D_Message, Parameter3D.length, 0);
   
   temp = sizeof(Parameter3E_Message);
   Parameter3E.length = temp;
   Parameter3E.CRC = getMessageCrc(Parameter3E_Message, Parameter3E.length, 0);
  
   temp = sizeof(Parameter31A_Message);
   Parameter31A.length = temp;
   Parameter31A.CRC = getMessageCrc(Parameter31A_Message, Parameter31A.length, 0);
  
   temp = sizeof(Parameter31B_Message);
   Parameter31B.length = temp;
   Parameter31B.CRC = getMessageCrc(Parameter31B_Message, Parameter31B.length, 0);
  
   temp = sizeof(Parameter31C_Message);
   Parameter31C.length = temp;
   Parameter31C.CRC = getMessageCrc(Parameter31C_Message, Parameter31C.length, 0);
  
   temp = sizeof(Parameter31D_Message);
   Parameter31D.length = temp;
   Parameter31D.CRC = getMessageCrc(Parameter31D_Message, Parameter31D.length, 0);
   
   temp = sizeof(Parameter31E_Message);
   Parameter31E.length = temp;
   Parameter31E.CRC = getMessageCrc(Parameter31E_Message, Parameter31E.length, 0);
   
   WDR();
   
   temp = sizeof(Parameter31F_Message);
   Parameter31F.length = temp;
   Parameter31F.CRC = getMessageCrc(Parameter31F_Message, Parameter31F.length, 0);
  
   temp = sizeof(Response41_Message);
   Response41.length = temp;
   Response41.CRC = getMessageCrc(Response41_Message, Response41.length, 0);
  
   temp = sizeof(Parameter41_Message);
   Parameter41.length = temp;
   Parameter41.CRC = getMessageCrc(Parameter41_Message, Parameter41.length, 0);
  
   temp = sizeof(Parameter323_Message);
   Parameter323.length = temp;
   Parameter323.CRC = getMessageCrc(Parameter323_Message, Parameter323.length, 0);
  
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
   
/*   temp = sizeof(ParameterBoard_Message);
   ParameterBoard.length = temp;
   ParameterBoard.CRC = getMessageCrc(ParameterBoard_Message, ParameterBoard.length, 0);
   */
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
   
/*   temp = sizeof(ParamBoardRev_Message);
   ParamBoardRev.length = temp;
   ParamBoardRev.CRC = getMessageCrc1(ParamBoardRev_Message, ParamBoardRev.length, 0);
  	*/
   temp = sizeof(ParamSoftwareRev_Message);
   ParamSoftwareRev.length = temp;
   ParamSoftwareRev.CRC = getMessageCrc1(ParamSoftwareRev_Message, ParamSoftwareRev.length, 0);
  
  
   temp = sizeof(Response31_Message);
   Response31.length = temp;
   Response31.CRC = getMessageCrc(Response31_Message, Response31.length, 0);
   
   temp = sizeof(Response32_Message);
   Response32.length = temp;
   Response32.CRC = getMessageCrc(Response32_Message, Response32.length, 0);
   
   temp = sizeof(Response33_Message);
   Response33.length = temp;
   Response33.CRC = getMessageCrc1(Response33_Message, Response33.length, 0);
   
   temp = sizeof(Response34_Message);
   Response34.length = temp;
   Response34.CRC = getMessageCrc1(Response34_Message, Response34.length, 0);
   
   temp = sizeof(Response35_Message);
   Response35.length = temp;
   Response35.CRC = getMessageCrc1(Response35_Message, Response35.length, 0);
   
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
		  start_parameter_dump = YES;
			
		  CANTX(MOB_buffer_free);
	   	  time_elasped = 0;
	   	  }
	else if (frame_count == 0){
//    		COM_ACTIVITY_LED_ON;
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
			
			else if (parameter_refresh == SDI_FORMAT){ 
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
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // SD
			   	  }
			   else if (sdi_format == HD_FORMAT){  
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // HD
			   	  }
			   else{
			      MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
				  }
			   
			   }
/*		    else if (parameter_refresh == SIGNAL_STATUS){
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
			     }*/
		
			parameter_tx_complete = YES;
			parameter_change = NO;
			
			timer_constant = TIMER_CONSTANT;
			start_parameter_dump = YES;
			
			//CANTX(9);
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
 else
 	 time_elasped = 0;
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
		 	 ERROR_LED_ON;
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
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter22, Parameter22_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter23, Parameter23_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter24, Parameter24_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter25, Parameter25_Message, frame_count);
		 	mob_temp = MOB_index;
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
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x0B)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter2B, Parameter2B_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x0C)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter2C, Parameter2C_Message, frame_count);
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
/*		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){ 
		 	frame_count = MultiFrameMessageTransmission(ParameterBoard, ParameterBoard_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}*/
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
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x0C)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter3C, Parameter3C_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x0D)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter3D, Parameter3D_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x0E)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter3E, Parameter3E_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x1A)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter31A, Parameter31A_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x1B)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter31B, Parameter31B_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x1C)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter31C, Parameter31C_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x1D)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter31D, Parameter31D_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x1E)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter31E, Parameter31E_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x1F)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter31F, Parameter31F_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x23)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter323, Parameter323_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x1)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter41, Parameter41_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else{
		 	 ERROR_LED_ON;
			 length = 1;
		 	 frame_count = 0;  // reset count
		 	  // return code
		 	 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
		 	 }
		 break;
/*	case CANMSG_GET_PARAM_NAME:
		 if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){
		 	length = 7;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the name will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x01
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x01
			// length including null = 3
		 	MOb_buffer[MOB_buffer_free].buffer[3] = 0x03; 
		 	// name
		 	MOb_buffer[MOB_buffer_free].buffer[4] = chL;
		 	MOb_buffer[MOB_buffer_free].buffer[5] = chK;
		 	// null termination
		 	MOb_buffer[MOB_buffer_free].buffer[6] = 0x00;
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){
		 	length = 7;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the name will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x01
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// length including null = 3
		 	MOb_buffer[MOB_buffer_free].buffer[3] = 0x03; 
		 	// name
		 	MOb_buffer[MOB_buffer_free].buffer[4] = chN;
		 	MOb_buffer[MOB_buffer_free].buffer[5] = chL;
		 	// null termination
		 	MOb_buffer[MOB_buffer_free].buffer[6] = 0x00;
			}
		 else
		 	 ERROR_LED_ON;
		 break;*/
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
		 	if (sdi_format == HD_FORMAT){  // SDI FORMAT
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // HD
			   }
			else if (sdi_format == SD_FORMAT){  
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // SD
			   }
			else{
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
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

		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){
		 	frame_count = MultiFrameMessageTransmission(Response31, Response31_Message, frame_count);
		 	mob_temp = MOB_index;
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){
		 	frame_count = MultiFrameMessageTransmission(Response32, Response32_Message, frame_count);
		 	mob_temp = MOB_index;
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){
		 	frame_count = MultiFrameMessageTransmission1(Response33, Response33_Message, frame_count);
		 	mob_temp = MOB_index;
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){
		 	frame_count = MultiFrameMessageTransmission1(Response34, Response34_Message, frame_count);
		 	mob_temp = MOB_index;
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){
		 	frame_count = MultiFrameMessageTransmission(Response41, Response41_Message, frame_count);
		 	mob_temp = MOB_index;
			}
		 
    	 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){
		 	frame_count = MultiFrameMessageTransmission1(Response35, Response35_Message, frame_count);
		 	mob_temp = MOB_index;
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
		  else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x1B)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		    MOb_buffer[MOB_buffer_free].buffer[4] = target1;
			MOb_buffer[MOB_buffer_free].buffer[5] = target2;  
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x1C)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		    MOb_buffer[MOB_buffer_free].buffer[4] = ratio1;
			MOb_buffer[MOB_buffer_free].buffer[5] = ratio2;  
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x1D)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		    MOb_buffer[MOB_buffer_free].buffer[4] = range1;
			MOb_buffer[MOB_buffer_free].buffer[5] = range2;  
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x1E)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = threshold;  
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x1F)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		    MOb_buffer[MOB_buffer_free].buffer[4] = peak1;
			MOb_buffer[MOB_buffer_free].buffer[5] = peak2;  
			}
		
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x23)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = agc_or_leveler;  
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

/*		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){ 
		      frame_count = MultiFrameMessageTransmission1(ParamBoardRev, ParamBoardRev_Message, frame_count);
		 	  mob_temp = MOB_index;
		 	  }*/

		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x0B)){ 
		      frame_count = MultiFrameMessageTransmission1(ParamSoftwareRev, ParamSoftwareRev_Message, frame_count);
		 	  mob_temp = MOB_index;
		 	  }
		 else{
		 	 ERROR_LED_ON;
			 length = 1;
		 	 frame_count = 0;  // reset count
		 	  // return code
		 	 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
		 	 }
		 break;
	case CANMSG_SET_PARAM:
		 message_type_response = (CANMSG_RESPONSE | message_type);
		 if (MOb_buffer[MOB_index].flags == 0x02){
		 	if ((MOb_buffer[MOB_index].buffer[5] == 0x03) && (MOb_buffer[MOB_index].buffer[6] == 0x03)){
		 	    Receive33 = MultiFrameMessageReception(Receive33, Receive33_Message, MOb_buffer[MOB_index].flags, MOB_index);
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
		 	    Receive34 = MultiFrameMessageReception(Receive34, Receive34_Message, MOb_buffer[MOB_index].flags, MOB_index);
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
		 	    Receive35 = MultiFrameMessageReception(Receive35, Receive35_Message, MOb_buffer[MOB_index].flags, MOB_index);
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
			   Receive33 = MultiFrameMessageReception(Receive33, Receive33_Message, MOb_buffer[MOB_index].flags, MOB_index);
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
				  	 ERROR_LED_ON;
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
			   Receive34 = MultiFrameMessageReception(Receive34, Receive34_Message, MOb_buffer[MOB_index].flags, MOB_index);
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
				  	 ERROR_LED_ON;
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
			   Receive35 = MultiFrameMessageReception(Receive35, Receive35_Message, MOb_buffer[MOB_index].flags, MOB_index);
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
				  	 ERROR_LED_ON;
					 length = 1;
					 frame_count = 0;  // reset count
					 // return code
					 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_PARAM_BADVAL; 
					 }
				  }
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
			MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];
			}
	 
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){
		 	frame_count = MultiFrameMessageTransmission(Response31, Response31_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){
		 	frame_count = MultiFrameMessageTransmission(Response32, Response32_Message, frame_count);
		 	mob_temp = MOB_index;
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
			MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];  
			aes2_output = MOb_buffer[MOB_index].buffer[5];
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
			save_settings_output = INVERT_DATA(MOb_buffer[MOB_index].buffer[5]);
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
			MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];  
			save_settings_input = INVERT_DATA(MOb_buffer[MOB_index].buffer[5]);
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
			MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];  
			save_settings_audio = INVERT_DATA(MOb_buffer[MOB_index].buffer[5]);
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
			//aes3_output = MOb_buffer[MOB_index].buffer[5];
			}
	 
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x1B)){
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
			target1 = MOb_buffer[MOB_index].buffer[4];
			target2 = MOb_buffer[MOB_index].buffer[5];
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x1C)){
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
			ratio1 = MOb_buffer[MOB_index].buffer[4];
			ratio2 = MOb_buffer[MOB_index].buffer[5];
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x1D)){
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
			range1 = MOb_buffer[MOB_index].buffer[4];
			range2 = MOb_buffer[MOB_index].buffer[5];
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x1E)){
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
			threshold = MOb_buffer[MOB_index].buffer[5];
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x1F)){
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
			peak1 = MOb_buffer[MOB_index].buffer[4];
			peak2 = MOb_buffer[MOB_index].buffer[5];
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x23)){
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
			agc_or_leveler = MOb_buffer[MOB_index].buffer[5];
			}
		 
		 else{
		 	 ERROR_LED_ON;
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
		 	  ERROR_LED_ON;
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
		 	MOb_buffer[MOB_buffer_free].buffer[2] = 0x03;
			}
		 
		 else {
		 	  ERROR_LED_ON;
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
		 	frame_count = MultiFrameMessageTransmission(MenuName2, MenuName2_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ //checking which menu
		 	frame_count = MultiFrameMessageTransmission(MenuName1, MenuName1_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ //checking which menu
		 	frame_count = MultiFrameMessageTransmission(MenuName3, MenuName3_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ //checking which menu
		 	frame_count = MultiFrameMessageTransmission(MenuName0, MenuName0_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else{
		 	  ERROR_LED_ON;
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
		 	frame_count = MultiFrameMessageTransmission(Menu3OID, Menu3OID_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ //checking which menu
		 	frame_count = MultiFrameMessageTransmission(Menu1OID, Menu1OID_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ //checking which menu
		 	frame_count = MultiFrameMessageTransmission(Menu2OID, Menu2OID_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ //checking which menu
		 	frame_count = MultiFrameMessageTransmission(Menu4OID, Menu4OID_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else {
		 	  ERROR_LED_ON;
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
	
	default:
	 	message_type_response = (CANMSG_RESPONSE | message_type);
		 ERROR_LED_ON;
		length = 1;
		frame_count = 0;  // reset count
		// return code
		MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
		 	 
		}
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
 //char *p = "EEPP  ----  ----  ----";
 char p[23];
 
  
 //string_length = strlen(p);
 string_length = 23;
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 0x02;
 *(Current_Message + 2) = 0x0F;
 *(Current_Message + 3) = string_length + 1;
 //*(Current_Message + 4) = "www.ward-beck.com";
 
 if (aes1_lock == PCM){
 	p[0] = chP;
	p[1] = chP;
	}
 else if (aes1_lock == COMPRESSED){
 	p[0] = chC;
	p[1] = chC;
	}
 else if (aes1_lock == DOLBY_AC3){
 	p[0] = chD;
	p[1] = chD;
	}
 else if (aes1_lock == DOLBY_E){
 	p[0] = chE;
	p[1] = chE;
	}
 else{
 	p[0] = DASH;
	p[1] = DASH;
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
 