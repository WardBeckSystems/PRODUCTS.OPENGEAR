// Dashboard.c

#include "common.h"
#include "paramdef.h"
#include "OpenGear.h"
#include "CANmsg.h"
#include "CAN.h"
#include "Dashboard.h"
#include "Ross Video/eeprom.h"

unsigned char dashboard_enabled = YES;
unsigned char smpte_alarm_enabled = NO;
unsigned char restore_start = NO;
unsigned char restart_sent = NO;

//Ali-Add Start
unsigned char snmpInitialized = 0;
const char snmpBaseMibMessage[] = 
{
   0x00, 
   12, 
   NO2,NO5, NO0, NO3, NO0, DOT, NO1, DOT, NO1, DOT, NO4, NULL
};    

MultiFrameMessage snmpBaseMib;

void MESSAGE_CREATOR_GET_SNMP_BASE_RESPONSE(void);
void MESSAGE_CREATOR_GET_SNMP_OID_01_04_RESPONSE(void);
void MESSAGE_CREATOR_GET_SNMP_OID_01_07_RESPONSE(void);
void MESSAGE_CREATOR_GET_SNMP_OID_01_0B_RESPONSE(void);
void MESSAGE_CREATOR_GET_SNMP_OID_01_05_RESPONSE(void);
void MESSAGE_CREATOR_GET_SNMP_OID_01_02_RESPONSE(void);
void MESSAGE_CREATOR_GET_SNMP_OID_02_01_RESPONSE(void);
void MESSAGE_CREATOR_GET_SNMP_OID_02_02_RESPONSE(void);
void MESSAGE_CREATOR_GET_SNMP_OID_02_03_RESPONSE(void);
void MESSAGE_CREATOR_GET_SNMP_OID_04_00_RESPONSE(void);
void MESSAGE_CREATOR_GET_SNMP_OID_03_02_RESPONSE(void);
void MESSAGE_CREATOR_GET_SNMP_OID_03_03_RESPONSE(void);
void MESSAGE_CREATOR_GET_SNMP_OID_03_04_RESPONSE(void);
void MESSAGE_CREATOR_GET_SNMP_OID_03_01_RESPONSE(void);
void MESSAGE_CREATOR_GET_SNMP_TRAP_02_01_RESPONSE(void);
void MESSAGE_CREATOR_GET_SNMP_TRAP_02_02_RESPONSE(void);
void MESSAGE_CREATOR_GET_SNMP_TRAP_02_03_RESPONSE(void);
//Ali-Add End

void MESSAGE_CREATOR_PARAMETER_40(void);
void MESSAGE_CREATOR_PARAMETER_34(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_21(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_22(unsigned char OID1, unsigned char OID2);
//void MESSAGE_CREATOR_PARAMETER_23(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_50(unsigned char OID1, unsigned char OID2);
void MESSAGE_CREATOR_PARAMETER_22_RESPONSE(void);
void MESSAGE_CREATOR_PARAMETER_23_RESPONSE(void);
unsigned char calibration_left_upper, calibration_left_lower;
unsigned char calibration_right_upper, calibration_right_lower;
void SAVE_CALIBRATION_EEPROM(void);
void RESTORE_CALIBRATION_EEPROM(void);

char Current_Message[260];
unsigned char create_message = YES;
MultiFrameMessage Current_Message_Parameter;

const char MenuName_Message[] = {0x00, 0x00, 0x00, 10, chC, cha, chr, chd, SPACE, chI, chn, chf, cho, NULL}; 
const char MenuName1_Message[] = {0x00, 0x01, 0x00, 14, chC, cha, chr, chd, SPACE, chS, che, cht, cht, chi, chn, chg, chs, NULL}; 
const char MenuName0_Message[] = {0x00, 0x00, 0x01, 12, chC, cha, chr, chd, SPACE, chS, cht, cha, cht, chu, chs, NULL}; 
const char Menu2OID_Message[] = {0x00, 0x00, 0x01, 3, 0x02, 0x01, 0x02, 0x02, 2,3}; 
#ifdef DEBUG
const char Menu1OID_Message[] = {0x00, 0x01, 0x00, 7, 0x03, 0x02, 3,3, 3,4, 3,1, 5,0, 5,1, 3,6}; 
const char Menu3OID_Message[] = {0x00, 0x01, 0x00, 6, 0x03, 0x02, 3,3, 3,4, 5,0, 5,1, 3,6}; 
#endif
#ifndef DEBUG
//Ali-Rem const char Menu1OID_Message[] = {0x00, 0x01, 0x00, 7, 4,0, 0x03, 0x02, 3,3, 3,4, 3,1, 5,0, 5,1}; 
//Ali-Add Start
const char Menu1OID_Message[] = 
{
   0x00, 
   0x01, 0x00, 
   5, 
   4,0, 
   0x03, 0x02, 
   3,3, 
   3,4, 
   3,1
};
//Ali-Add End
//Ali-Rem const char Menu3OID_Message[] = {0x00, 0x01, 0x00, 6, 4,0, 0x03, 0x02, 3,3, 3,4, 5,0, 5,1 }; 
//Ali-Add Start
const char Menu3OID_Message[] = 
{
   0x00, 
   0x01, 0x00, 
   4, 
   4,0, 
   0x03, 0x02, 
   3,3, 
   3,4
}; 
//Ali-Add End 
#endif

const char MenuSet_Message[] = {0x00, 0x00, 0x00, 7, chS, cht, cha, cht, chu, chs, NULL};
const char MenuSet1_Message[] = {0x00, 0x01, 0x00, 8, chC, cho, chn, cht, chr, cho, chl, NULL};

/*Ali-Rem Start
const char ParamOIDS_Message[] = {0x00, 0x00, 0x00, 14, 4,0, 0x02, 0x01, 2,2,
	 					    2,3, 0x03, 0x02, 0x01, 0x05, 0x01, 0x02, 0x01, 0x0B, 
							0x01, 0x07, 3,1, 0x01, 0x04, 3,6, 3,3, 3,4};
Ali-Rem End */							 
//Ali-Add Start
const char ParamOIDS_Message[] = 
{
   0x00, 
   0x00, 0x00, 
   13, 
   0x01, 0x02, 
   0x01, 0x04, 
   0x01, 0x05, 
   0x01, 0x07, 
   0x01, 0x0B, 
   0x02, 0x01, 
   2,2,
   2,3, 
   3,1, 
   0x03, 0x02, 
   3,3, 
   3,4,
   4,0 
};
//Ali-Add End
#ifdef WARD_BECK
const char ParamManuName_Message[] = {0x00, 0x01, 0x02, 18, chW, cha, chr, chd, DASH, chB, che, chc, chk, 
	 						   SPACE, chS, chy, chs, cht, che, chm, chs, NULL};
const char ParamProductName_Message[] = {0x00, 0x01, 0x05, 8, chA, chA, NO6, NO2, NO0, NO1, chA, NULL};
//Ali-Rem const char Menu0OID_Message[] = {0x00, 0x00, 0x00, 5, 0x01, 0x05, 0x01, 0x07, 0x01, 0x02, 0x01, 0x0B, 0x01, 0x04}; 
//Ali-Add Start
const char Menu0OID_Message[] = 
{
   0x00, 
   0x00, 0x00, 
   5, 
   0x01, 0x05, 
   0x01, 0x07, 
   0x01, 0x02, 
   0x01, 0x0B, 
   0x01, 0x04
}; 
//Ali-Add End
#endif
#ifdef COBALT
const char ParamManuName_Message[] = {0x00, 0x01, 0x02, 15, chC, cho, chb, cha, chl, cht, SPACE, chD, chi, chg, chi, cht, cha, chl, NULL};
const char Menu0OID_Message[] = {0x00, 0x00, 0x00, 4, 0x01, 0x05, 0x01, 0x07, 0x01, 0x02, 0x01, 0x0B}; 
const char ParamProductName_Message[] = {0x00, 0x01, 0x05, 5, NO9, NO2, NO4, NO1, NULL};
#endif
#ifdef ROSS_VIDEO
const char ParamManuName_Message[] = {0x00, 0x01, 0x02, 15, chR, cho, chs, chs, SPACE, chV, chi, chd, che, cho, SPACE, chL, cht, chd, NULL};
const char Menu0OID_Message[] = {0x00, 0x00, 0x00, 4, 0x01, 0x05, 0x01, 0x07, 0x01, 0x02, 0x01, 0x0B}; 
const char ParamProductName_Message[] = {0x00, 0x01, 0x05, 11, chA, chD, chA, DASH, NO8, NO4, NO0, NO4, DASH, chC, NULL};
#endif

//Ali-Rem char ParamSoftwareRev_Message[] = {0x00, 0x01, 0x0B, 5, NO2, DOT, NO0, 0x30+SOFTWARE_VERSION, NULL};
char ParamSoftwareRev_Message[] = {0x00, 0x01, 0x0B, 5, NO5, DOT, NO0, 0x30+SOFTWARE_VERSION, NULL}; //Ali-Add
const char ParamWebsite_Message[] = {0x00, 0x01, 0x04, 18, chw, chw, chw, DOT, chw, cha, chr, chd, DASH, chb, che, chc, chk, DOT,
	 					   chc, cho, chm, NULL};
// Website 
/*Ali-Rem Start
const char ParameterWebsite_Message[] = {0x00, 0x01, 0x04, 17, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_TEXT_DISPLAY, 8, chW, che, chb, chs, chi, cht, che, NULL, NULL_CONSTRAINT, 0};
Ali-Rem End */
//Ali-Add Start							
const char ParameterWebsite_Message[] = 
{
   0x00, 
   0x01, 0x04, 
   17, 
   0x02, 
   STRING_PARAM_TYPE, 
   STRING_PARAM_SIZE, 
   ACCESS_READONLY,
   0x00, 
   WIDGET_DEFAULT, 
   8, 
   chW, che, chb, chs, chi, cht, che, NULL, 
   NULL_CONSTRAINT, 
   0
};
//Ali-Add End							
// Product ID 
/*Ali-Rem Start
const char ParameterProduct_Message[] = {0x00, 0x01, 0x05, 17, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_TEXT_DISPLAY, 8, chP, chr, cho, chd, chu, chc, cht, NULL, NULL_CONSTRAINT, 0};
Ali-Rem End */
//Ali-Add Start
const char ParameterProduct_Message[] = 
{
   0x00, 
   0x01, 0x05, 
   17, 
   0x02, 
   STRING_PARAM_TYPE, 
   STRING_PARAM_SIZE, 
   ACCESS_READONLY,
   0x00, 
   WIDGET_DEFAULT, 
   8, 
   chP, chr, cho, chd, chu, chc, cht, NULL, 
   NULL_CONSTRAINT, 
   0
};
//Ali-Add End
// Product Name 
/*Ali-Rem Start
const char ParameterName_Message[] = {0x00, 0x01, 0x07, 14, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_TEXT_DISPLAY, 5, chN, cha, chm, che, NULL, NULL_CONSTRAINT, 0};
Ali-Rem End */
//Ali-Add Start
const char ParameterName_Message[] = 
{
   0x00, 
   0x01, 0x07, 
   14, 
   0x02, 
   STRING_PARAM_TYPE, 
   STRING_PARAM_SIZE, 
   ACCESS_READONLY,
   0x00, 
   WIDGET_DEFAULT, 
   5, 
   chN, cha, chm, che, NULL, 
   NULL_CONSTRAINT, 
   0
};
//Ali-Add End
// Manufacturer Name
/*Ali-Rem Start
const char ParameterManu_Message[] = {0x00, 0x01, 0x02, 21, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_TEXT_DISPLAY, 9, 
							chS, chu, chp, chp, chl, chi, che, chr, NULL, NULL_CONSTRAINT, 0};
Ali-Rem End */
//Ali-Add Start
const char ParameterManu_Message[] = 
{
   0x00, 
   0x01, 0x02, 
   18, 
   0x02, 
   STRING_PARAM_TYPE, 
   STRING_PARAM_SIZE, 
   ACCESS_READONLY,
   0x00, 
   WIDGET_DEFAULT, 
   9,
   chS, chu, chp, chp, chl, chi, che, chr, NULL, 
   NULL_CONSTRAINT, 
   0
};
//Ali-Add End
// Software Revision
/*Ali-Rem Start
const char ParameterSoftware_Message[] = {0x00, 0x01, 0x0B, 22, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_TEXT_DISPLAY, 13, chS, cho, chf, cht, chw, cha, chr, che, SPACE, 
							chR, che, chv, NULL, NULL_CONSTRAINT, 0};
Ali-Rem End */
//Ali-Add Start							
const char ParameterSoftware_Message[] = 
{
   0x00, 
   0x01, 0x0B, 
   22, 
   0x02, 
   STRING_PARAM_TYPE, 
   STRING_PARAM_SIZE, 
   ACCESS_READONLY,
   0x00, 
   WIDGET_DEFAULT, 
   13, 
   chS, cho, chf, cht, chw, cha, chr, che, SPACE, chR, che, chv, NULL, 
   NULL_CONSTRAINT, 
   0
};
//Ali-Add End							
const char ParamName_Message[] = {0x00, 0x01, 0x07, 36, 
	 					 chA, chn, cha, chl, cho, chg, SPACE, 
						 chA, chu, chd, chi, cho, SPACE,
						 chD, chi, chs, cht, chr, chi, chb, chu, cht, chi, cho, chn, SPACE,
						 chA, chm, chp, chl, chi, chf, chi, che, chr, NULL};


// CARD STATUS
const char Parameter21_Message[] = {0x00, 2, 1, 107, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x02, WIDGET_TEXT_DISPLAY, 12, chC, cha, chr, chd, SPACE, chS, cht, cha, cht, chu, chs, NULL,
							ALARM_TABLE, 87, 4, 
							0x00, 0x00, 3, chO, chK, NULL, 
							0x01, 0x02, 29, chC, chh, chA, SPACE, cha, chn, chd, SPACE, chC, chh, chB, SPACE, chS, chi, chl, che, chn, chc, che, SPACE, chD, che, cht, che, chc, cht, che, chd, NULL,
							0x02, 0x02, 21, chC, chh, chA, SPACE, chS, chi, chl, che, chn, chc, che, SPACE, chD, che, cht, che, chc, cht, che, chd, NULL, 
							0x03, 0x02, 21, chC, chh, chB, SPACE, chS, chi, chl, che, chn, chc, che, SPACE, chD, che, cht, che, chc, cht, che, chd, NULL,
							};

unsigned char signal_status_change = YES;
							
// AES1 INPUT
const char Parameter22_Message[] = {0x00, 2, 2, 70, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x02, WIDGET_TEXT_DISPLAY, 10, chI, chn ,chp, chu, cht, SPACE, chC, chH, chA, NULL, 
							ALARM_TABLE, 51, 3, 
							0x00, 0x02, 17, chS, chi, chl, che, chn, chc, che, SPACE, chD, che ,cht, che, chc, cht, che, chd, NULL, 
							0x01, 0x00, 15, chA, chu, chd, chi, cho, SPACE, chD, che, cht, che, chc, cht, che, chd, NULL,
							0x02, 0x00, 9, chN, cho, cht, SPACE, chU, chs, che, chd, NULL};

unsigned char audio1 = NO;
unsigned char paudio1 = NO;

// AES1 INPUT
const char Parameter23_Message[] = {0x00, 2, 3, 70, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x02, WIDGET_TEXT_DISPLAY, 10, chI, chn ,chp, chu, cht, SPACE, chC, chH, chB, NULL, 
							ALARM_TABLE, 51, 3, 
							0x00, 0x02, 17, chS, chi, chl, che, chn, chc, che, SPACE, chD, che ,cht, che, chc, cht, che, chd, NULL, 
							0x01, 0x00, 15, chA, chu, chd, chi, cho, SPACE, chD, che, cht, che, chc, cht, che, chd, NULL,
							0x02, 0x00, 9, chN, cho, cht, SPACE, chU, chs, che, chd, NULL};

unsigned char audio2 = NO;
unsigned char paudio2 = NO;
							
// READWRITE OIDS
// SET AND SAVE 
/*Ali-Rem Start
const char Parameter31_Message[] = {0x00, 3, 1, 23, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x00, WIDGET_BUTTON_PROMPT, 9, chS, che, cht, cht, chi, chn, chg, chs,
							NULL, CHOICE_CONSTRAINT, 9, 1, 
							0x00, 0x00, 5, chS, cha, chv, che, NULL};
Ali-Rem End */
//Ali-Add Start							
const char Parameter31_Message[] = 
{
   0x00, 
   3, 1, 
   27, 
   0x02, 
   INT16_PARAM_TYPE, 
   INT16_PARAM_SIZE, 
   ACCESS_READWRITE,
   0x00, 
   WIDGET_BUTTON_PROMPT, 
   9, 
   chS, che, cht, cht, chi, chn, chg, chs, NULL, 
   CHOICE_CONSTRAINT, 
   9, 
   1, 
   0x00, 0x00, 
   5, 
   chS, cha, chv, che, NULL
};
//Ali-Add End 
unsigned char save_settings = NO;

// MODE 
/*Ali-Rem Start
const char Parameter32_Message[] = {0x00, 3, 2, 99, 2, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x00, WIDGET_COMBO_BOX, 5, chM, cho, chd, che, NULL, 
							CHOICE_CONSTRAINT, 96, 3, 
							0x00, 0x00, 21, chS, cht, che, chr, che, cho, SPACE, chD, chA, SPACE, OPEN_BRACKET, chD, chu, cha, chl, SPACE, NO1, chx, NO4, CLOSED_BRACKET, NULL,
							0x00, 0x01, 23, chM, cho, chn, cho, SPACE, chM, chi, chx, SPACE, OPEN_BRACKET, OPEN_BRACKET, chC, chh, chA, PLUS, chC, chh, chB, CLOSED_BRACKET, F_SLASH, NO2, CLOSED_BRACKET, NULL,
							0x00, 0x02, 20, chM, cho, chn, cho, SPACE, chD, chA, SPACE, OPEN_BRACKET, chC, chh, chA, SPACE, DASH, SPACE, NO1, chx, NO8, CLOSED_BRACKET, NULL,
							0x00, 0x03, 19, chM, cho, chn, cho, SPACE, chD, chA, SPACE, OPEN_BRACKET, chC, chh, chB, SPACE, chO, chn, chl, chy, CLOSED_BRACKET, NULL,
							}; 
Ali-Rem End */
//Ali-Add Start							
const char Parameter32_Message[] = 
{
   0x00, 
   3, 2, 
   89, 
   2, 
   INT16_PARAM_TYPE, 
   INT16_PARAM_SIZE, 
   ACCESS_READWRITE,
   0x00, 
   WIDGET_COMBO_BOX, 
   5, 
   chM, cho, chd, che, NULL, 
   CHOICE_CONSTRAINT, 
   74, 
   3, 
   0x00, 0x00, 
   21, 
   chS, cht, che, chr, che, cho, SPACE, chD, chA, SPACE, OPEN_BRACKET, chD, chu, cha, chl, SPACE, NO1, chx, NO4, CLOSED_BRACKET, NULL,
   0x00, 0x01, 
   23, 
   chM, cho, chn, cho, SPACE, chM, chi, chx, SPACE, OPEN_BRACKET, OPEN_BRACKET, chC, chh, chA, PLUS, chC, chh, chB, CLOSED_BRACKET, F_SLASH, NO2, CLOSED_BRACKET, NULL,
   0x00, 0x02, 
   20, 
   chM, cho, chn, cho, SPACE, chD, chA, SPACE, OPEN_BRACKET, chC, chh, chA, SPACE, DASH, SPACE, NO1, chx, NO8, CLOSED_BRACKET, NULL
};
//Ali-Add End							 
unsigned char mode = STEREO;
unsigned char pmode = STEREO;

// SILENCE DETECTION TIME 
/*Ali-Rem Start
const char Parameter33_Message[] = {0x00, 3, 3, 147, 0x02, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x00, WIDGET_COMBO_BOX, 32, 
							chS, chi, chl, che, chn, chc, che, SPACE, 
							chD, che, cht, che, chc, cht, chi, cho, chn, SPACE, chT, chi, chm, che, SPACE,
							chI, chn, cht, che, chr, chv, cha, chl, NULL, 
							CHOICE_CONSTRAINT, 106, 10, 
							0x00, 0x00, 4, chO, chf, chf, NULL,
							0x00, 0x01, 7, NO5, SPACE, chS, che, chc, chs, NULL,
							0x00, 0x02, 8, NO1, NO0, SPACE, chS, che, chc, chs, NULL,
							0x00, 0x03, 8, NO1, NO5, SPACE, chS, che, chc, chs, NULL,
							0x00, 0x04, 8, NO2, NO0, SPACE, chS, che, chc, chs, NULL,
							0x00, 0x05, 8, NO2, NO5, SPACE, chS, che, chc, chs, NULL,
							0x00, 0x06, 8, NO3, NO0, SPACE, chS, che, chc, chs, NULL,
							0x00, 0x07, 8, NO3, NO5, SPACE, chS, che, chc, chs, NULL,
							0x00, 0x08, 8, NO4, NO0, SPACE, chS, che, chc, chs, NULL,
							0x00, 0x09, 8, NO4, NO5, SPACE, chS, che, chc, chs, NULL,
							};
Ali-Rem End */
//Ali-Add Start
const char Parameter33_Message[] = 
{
   0x00, 
   3, 3, 
   147, 
   0x02, 
   INT16_PARAM_TYPE, 
   INT16_PARAM_SIZE, 
   ACCESS_READWRITE,
   0x00, 
   WIDGET_COMBO_BOX, 
   32, 
   chS, chi, chl, che, chn, chc, che, SPACE, chD, che, cht, che, chc, cht, chi, 
      cho, chn, SPACE, chT, chi, chm, che, SPACE, chI, chn, cht, che, chr, chv, cha, chl, NULL, 
   CHOICE_CONSTRAINT, 
   106, 
   10,
   0x00, 0x00, 
   4, 
   chO, chf, chf, NULL,
   0x00, 0x01, 
   7, 
   NO5, SPACE, chS, che, chc, chs, NULL,
   0x00, 0x02, 
   8, 
   NO1, NO0, SPACE, chS, che, chc, chs, NULL,
   0x00, 0x03, 
   8, 
   NO1, NO5, SPACE, chS, che, chc, chs, NULL,
   0x00, 0x04, 
   8, 
   NO2, NO0, SPACE, chS, che, chc, chs, NULL,
   0x00, 0x05, 
   8, 
   NO2, NO5, SPACE, chS, che, chc, chs, NULL,
   0x00, 0x06, 
   8, 
   NO3, NO0, SPACE, chS, che, chc, chs, NULL,
   0x00, 0x07, 
   8, 
   NO3, NO5, SPACE, chS, che, chc, chs, NULL,
   0x00, 0x08, 
   8, 
   NO4, NO0, SPACE, chS, che, chc, chs, NULL,
   0x00, 0x09, 
   8, 
   NO4, NO5, SPACE, chS, che, chc, chs, NULL,
};
//Ali-Add End 							
unsigned char silence_detection_time_interval = OFF;
unsigned char psilence_detection_time_interval = OFF;

// SILENCE DETECTION LEVEL 
const char Parameter34_Message[] = {0x00, 3, 4, 105, 0x02, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x00, WIDGET_COMBO_BOX, 34, 
							chS, chi, chl, che, chn, chc, che, SPACE, 
							chD, che, cht, che, chc, cht, chi, cho, chn, SPACE, 
							chT, chh, chr, che, chs, chh, cho, chl, chd, SPACE,
							OPEN_BRACKET, chd, chB, chu, CLOSED_BRACKET, NULL, 
							CHOICE_CONSTRAINT, 29, 4, //50 was 64 /  7 was 9
							0x00, 0x00, 4, DASH, NO2, NO0, NULL,
							0x00, 0x01, 4, DASH, NO2, NO5, NULL,
							0x00, 0x02, 4, DASH, NO3, NO0, NULL,
							0x00, 0x03, 4, DASH, NO3, NO5, NULL,
						// pl Jan 15, 09	
							//0x00, 0x04, 4, DASH, NO4, NO0, NULL,
							//0x00, 0x05, 4, DASH, NO4, NO5, NULL,
							//0x00, 0x06, 4, DASH, NO5, NO0, NULL,
						//dsb nov17	
							//0x00, 0x07, 4, DASH, NO5, NO5, NULL,
							//0x00, 0x08, 4, DASH, NO5, NO0, NULL,
							};

unsigned char silence_detection_threshold = 2;
unsigned char psilence_detection_threshold = 2;

// TONE GENERATION 
const char Parameter35_Message[] = {0x00, 3, 5, 48, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x00, WIDGET_COMBO_BOX, 15, chT, cho, chn, che, SPACE, chG, che, chn, che, chr, cha, cht, cho, chr, NULL, 
							CHOICE_CONSTRAINT, 24, 2, 
							0x00, 0x00, 9, chD, chi, chs, cha, chb, chl, che, chd, NULL, 
							0x00, 0x01, 8, chE, chn, cha, chb, chl, che, chd, NULL};

unsigned char tone_generation;
unsigned char ptone_generation;

// AD RESULT 
const char Parameter36_Message[] = {0x00, 3, 6, 25, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_COMBO_BOX, 10, chA, chD, SPACE, chR, che, chs, chu, chl, cht, NULL, 
							RANGE_CONSTRAINT, 6, 0,0, 0x03, 0xff, 0,1};

unsigned char ad_result_upper_dashboard, ad_result_lower_dashboard;
	
MultiFrameMessage Parameter21, Parameter22, Parameter32, Parameter23, Parameter31, Parameter36;
MultiFrameMessage Parameter33, Parameter34, ParamOIDS;
MultiFrameMessage Menu0OID, Menu1OID, Menu2OID, Menu3OID, MenuSet, MenuSet1;
MultiFrameMessage MenuName, MenuName0, MenuName1;
MultiFrameMessage ParameterProduct, ParameterBoard, ParameterSoftware, ParameterManu;
MultiFrameMessage ParamProductName, ParamBoardRev, ParamSoftwareRev, ParamManuName;
MultiFrameMessage ParamName, ParameterName;
MultiFrameMessage ParamWebsite, ParameterWebsite;

void DATA_SETUP(void);
void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index);
void CAN_TX_TIMER(void);

/**************************************************************/
/******** THIS IS THE SECTION FOR CAN SUBROUTINES *****************/
/***********************************************************/
void DATA_SETUP(void)
{
   unsigned char temp;
   
//Ali-Add Start
   temp = sizeof(snmpBaseMibMessage);
   snmpBaseMib.length = temp;
   snmpBaseMib.CRC = getMessageCrc(snmpBaseMibMessage, snmpBaseMib.length, 0);
//Ali-Add End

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
   
   temp = sizeof(Parameter32_Message);
   Parameter32.length = temp;
   Parameter32.CRC = getMessageCrc(Parameter32_Message, Parameter32.length, 0);
   
   temp = sizeof(Parameter23_Message);
   Parameter23.length = temp;
   Parameter23.CRC = getMessageCrc(Parameter23_Message, Parameter23.length, 0);
  
   temp = sizeof(Parameter31_Message);
   Parameter31.length = temp;
   Parameter31.CRC = getMessageCrc(Parameter31_Message, Parameter31.length, 0);
   
   temp = sizeof(Parameter33_Message);
   Parameter33.length = temp;
   Parameter33.CRC = getMessageCrc(Parameter33_Message, Parameter33.length, 0);
   
   temp = sizeof(Parameter34_Message);
   Parameter34.length = temp;
   Parameter34.CRC = getMessageCrc(Parameter34_Message, Parameter34.length, 0);
  
   temp = sizeof(Parameter36_Message);
   Parameter36.length = temp;
   Parameter36.CRC = getMessageCrc(Parameter36_Message, Parameter36.length, 0);
  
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
/*************************************************************************************/
void PARAMETER_UPDATE(void)
{
   if (parameter_change == NO)
   {
      if (audio1 != paudio1)
	  {
 	     parameter_refresh = AUDIO1;
	     parameter_change = YES;
	     paudio1 = audio1;
	     signal_status_change = YES;
	  }
 	  else if (mode != pmode)
	  {
 	     parameter_refresh = MODE;
	     parameter_change = YES;
	   	 pmode = mode;
	   	 signal_status_change = YES;
	  }
	  else if (audio2 != paudio2)
	  {
 	     parameter_refresh = AUDIO2;
	   	 parameter_change = YES;
	     paudio2 = audio2;
	  }
	  else if (signal_status_change == YES)
	  {
	     parameter_refresh = SIGNAL_STATUS;
	     parameter_change = YES;
	     signal_status_change = NO;
	  }
	  else if ((parameter_change == NO) && (parameter_tx_complete == YES))
	  {
	     if (parameter_refresh == PARAMETER_MAX)
	   	    parameter_refresh = PARAMETER_MIN;
	     else
	        parameter_refresh++;
	  }
   }
}
 
/********************************************************************/
void CAN_TX_TIMER(void)
{
   if (completed_CAN_tx == YES)
   {//if (allow_tx == NO){
      completed_CAN_tx = NO; //allow_tx = YES;
	  if ((frame_count == 0) && (restart_sent == NO))
	  {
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
	  else if ((frame_count == 0) && (restore_start == NO))
	  {
//    		COM_ACTIVITY_LED_ON;
			//COM_ERROR_LED_OFF;
         destination_address = CANADDR_TRAP;
		 flags = 3;
			
//Ali-Add Start
         if (0)
		 {
		    destination_address = GEAR_CONTROLLER;
			message_type_response = 0xD6;
		 
		 	frame_count = MultiFrameMessageTransmission(ParamOIDS, ParamOIDS_Message, frame_count);
			//mob_temp = MOB_index;
		    /*message_type_response = CANMSG_REPORT_PARAM;
			length = 6;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00;
		 	MOb_buffer[MOB_buffer_free].buffer[1] = 0x02;
			MOb_buffer[MOB_buffer_free].buffer[2] = 0x01;
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;*/ 


		    parameter_tx_complete = YES;
		    parameter_change = NO;
			
		    timer_constant = TIMER_CONSTANT;
			
		    CANTX(MOB_buffer_free);
	   	    time_elasped = 0;
         }
		 else
		 {
//Ali-Add End   
		    if (parameter_refresh == AUDIO1)
		    { 
		       message_type_response = CANMSG_REPORT_PARAM;
			   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x02;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x02;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   if (mode == MONO_CHB)
			   {
			      MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // LOCKED
			   }
			   else if (audio1 != NO_LOCK)
			   {  // AES1
			      MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // LOCKED
			   }
			   else
			   {
			      audio1= NO;
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // NO LOCK
			   }
		    }
		 	else if (parameter_refresh == MODE)
		 	{ 
		       message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 3;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 2;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = mode;  // DISABLED
		    }
		 	if (parameter_refresh == AUDIO2)
		 	{ 
		       message_type_response = CANMSG_REPORT_PARAM;
	   		   //message_type_response = CANMSG_TRAP;
			   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 2;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 3;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   if (mode == MONO_CHA)
			   {
			      MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // LOCKED
			   }
			   else if (audio2 == YES)
			   {
		   	      MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // ENABLED
			   }
			   else
			   {
			      audio2 = NO;
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // DISABLED
			   }
		    }
			
		    else if (parameter_refresh == SIGNAL_STATUS)
		 	{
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
			   if (((audio1 == NO_LOCK) && (audio2 == NO_LOCK) && (silence_detection_time_interval != 0) && ((mode == MONO) || (mode == STEREO))) && (smpte_alarm_enabled))
			   {  
			      MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // aes1 & aes2 no lock
			   }
			   else if (((audio1 == NO_LOCK) && (silence_detection_time_interval != 0) && ((mode == MONO_CHA) || (mode == MONO) || (mode == STEREO))) && (smpte_alarm_enabled))
			   {  
			      MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			      MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // aes1 no lock
			   }
			   else if (((audio2 == NO_LOCK) && (silence_detection_time_interval != 0) && ((mode == MONO_CHB) || (mode == MONO) || (mode == STEREO))) && (smpte_alarm_enabled))
			   {  
			      MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			      MOb_buffer[MOB_buffer_free].buffer[5] = BIT3;  // aes2 no lock
			   } 
			   else
			   {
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
		 } //Ali-Add End If
	  }
	  else if (frame_count != 0)
	  {
	     DASHBOARD_RESPONSE_SETUP(mob_temp);
			
		 CANTX(MOB_buffer_free);
	   	 time_elasped = 0;
	  }
   }
   else
   {
      time_elasped = 0;
//	 COM_ACTIVITY_LED_OFF;
   }
}
/**********************************************************************/
void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index)
{
   flags = 3;
   switch(message_type)
   {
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
		 
		 if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x00))
		 {
		 	frame_count = MultiFrameMessageTransmission(ParamOIDS, ParamOIDS_Message, frame_count);
			mob_temp = MOB_index;
		 }
		 else
		 {
		    //COM_ERROR_LED_ON;
			length = 1;
		 	frame_count = 0;  // reset count
		 	// return code
		 	MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
		 }
	  break;
	  case CANMSG_GET_DESCRIPTOR:
         message_type_response = (CANMSG_RESPONSE | message_type);
		 
		 if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x01))
		 { 
		    if (create_message == YES)
			{
			   MESSAGE_CREATOR_PARAMETER_21(2,1);
			   create_message = NO;
			}
				 
			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	mob_temp = MOB_index;
			  
			if (flags == 1)
			   create_message = YES;
		 }
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x02))
		 { 
		    if (create_message == YES)
			{
			   MESSAGE_CREATOR_PARAMETER_22(2,2);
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
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_34(3,4);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
 		 /*Ali-Rem Start else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter36, Parameter36_Message, frame_count);
		 	mob_temp = MOB_index;
		 	} Ali-Rem End */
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
		 /*Ali-Rem Start
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_50(5,0);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 Ali-Rem End */
		 /*Ali-Rem Start	
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ 
		 	if (create_message == YES){
			  	 MESSAGE_CREATOR_PARAMETER_50(5,1);
				 create_message = NO;
				 }
				 
			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
		 	  mob_temp = MOB_index;
			  
			  if (flags == 1)
			  	 create_message = YES;
		 	}
		 Ali-Rem End */	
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
		 else{
		 	 //COM_ERROR_LED_ON;
			 //Ali-Rem length = 1;
			 length = 3; //Ali-Add
		 	 frame_count = 0;  // reset count
		 	  // return code
		 	 //Ali-Rem MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
		 	 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_PARAM_NOTFOUND; //Ali-Add 
		 	 MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //Ali-Add
		 	 MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //Ali-Add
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
		 	if (mode == MONO_CHB){
			    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // LOCKED
			   	}
			else if (audio1 != NO_LOCK){  // AES1
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // LOCKED
			   }
			else{
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // NO LOCK
			   }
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
		 	if (((audio1 == NO_LOCK) && (audio2 == NO_LOCK) && (silence_detection_time_interval != 0)) && (smpte_alarm_enabled)){  
			 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // aes1 & aes2 no lock
			 	}
			else if (((audio1 == NO_LOCK) && (silence_detection_time_interval != 0) && ((mode == MONO_CHA) || (mode == MONO))) && (smpte_alarm_enabled)){  
			 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // aes1 no lock
			 	}
			else if (((audio2 == NO_LOCK) && (silence_detection_time_interval != 0)  && ((mode == MONO_CHB) || (mode == MONO))) && (smpte_alarm_enabled)){  
			 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT3;  // aes2 no lock
			 	}
			else{
			    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			 	MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // LOCKED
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
		 	if (mode == MONO_CHA){
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // LOCKED
			   }
			else if (audio2 == YES){
		   	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // ENABLED
			   }
			else{
			   audio2 = NO;
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // DISABLED
			   }
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 2)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = mode;  // DISABLED
			}
		  else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 3)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = silence_detection_time_interval;  // DISABLED
			}
		  else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 4)){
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
			MOb_buffer[MOB_buffer_free].buffer[5] = silence_detection_threshold;  // DISABLED
			}
		  /*Ali-Rem Start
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
		 Ali-Rem End */
		 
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
		 /*Ali-Rem Start
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		 	MOb_buffer[MOB_buffer_free].buffer[4] = calibration_left_upper;
			MOb_buffer[MOB_buffer_free].buffer[5] = calibration_left_lower;  // ENABLED
			}
			Ali-Rem End */
			/*Ali-Rem Start
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		 	MOb_buffer[MOB_buffer_free].buffer[4] = calibration_right_upper;
			MOb_buffer[MOB_buffer_free].buffer[5] = calibration_right_lower;  // ENABLED
			}
			Ali-Rem End */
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
		 	 //COM_ERROR_LED_ON;
			 //Ali-Rem length = 1;
			 length = 3; //Ali-Add
		 	 frame_count = 0;  // reset count
		 	  // return code
		 	 //Ali-Rem MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
		 	 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_PARAM_NOTFOUND; //Ali-Add 
		 	 MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //Ali-Add
		 	 MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //Ali-Add
		 	 }
		 break;
	case CANMSG_SET_PARAM:
		 message_type_response = (CANMSG_RESPONSE | message_type);
		 /*Ali-Rem Start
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
		 Ali-Rem End */
		 /*Ali-Rem Start	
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
		 Ali-Rem End */
		 /*Ali-Rem Start	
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
		 Ali-Rem End */	
		 /*Ali-Rem else */ if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){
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
			silence_detection_time_interval = MOb_buffer[MOB_index].buffer[5];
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
			silence_detection_threshold = MOb_buffer[MOB_index].buffer[5];
			}
		 /*Ali-Rem Start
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
			 if ((MOb_buffer[MOB_index].buffer[4] == 0x00) && (MOb_buffer[MOB_index].buffer[5] == 0x0)){
		 	   tone_generation = NO;
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // DISABLED
			   }
			 else{
			   tone_generation = YES;
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // ENABLED
			   }
			 }
			else{
			  if (tone_generation == YES){
		   	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // ENABLED
			   }
			  else{
			   tone_generation = NO;
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // DISABLED
			   }
			  }
			}
			Ali-Rem End */
		 /*Ali-Rem Start	
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 4
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
			MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5]; 
			calibration_left_upper = MOb_buffer[MOB_index].buffer[4];
			calibration_left_lower = MOb_buffer[MOB_index].buffer[5];
			}
		 Ali-Rem End */
		 /*Ali-Rem Start	
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 4
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
			MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5]; 
			calibration_right_upper = MOb_buffer[MOB_index].buffer[4];
			calibration_right_lower = MOb_buffer[MOB_index].buffer[5];
			}
		 Ali-Rem End */
		 /*Ali-Rem Start	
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
			MOb_buffer[MOB_buffer_free].buffer[4] = ad_result_upper_dashboard;
			MOb_buffer[MOB_buffer_free].buffer[5] = ad_result_lower_dashboard;  
			}
			Ali-Rem End */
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
			 MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];  // ENABLED
			 mode = MOb_buffer[MOB_index].buffer[5];
			 pmode = mode;
			 }
			else{
			 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			 MOb_buffer[MOB_buffer_free].buffer[5] = mode;  // DISABLED
			 }
			}
		 else{
		 	 //COM_ERROR_LED_ON;
			 //Ali-Rem length = 1;
			 length = 3; //Ali-Add
		 	 frame_count = 0;  // reset count
		 	  // return code
		 	 //Ali-Rem MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
		 	 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_PARAM_NOTFOUND; //Ali-Add 
		 	 MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //Ali-Add
		 	 MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //Ali-Add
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
			 //Ali-Rem length = 1;
			 length = 2; //Ali-Add
		 	 frame_count = 0;  // reset count
		 	  // return code
		 	 //AliRem MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
		 	 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_NOTFOUND; //Ali-Add 
		 	 MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //Ali-Add 
			 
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
			 //Ali-Rem length = 1;
			 length = 2; //Ali-Add
		 	 frame_count = 0;  // reset count
		 	  // return code
		 	 //AliRem MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
		 	 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_NOTFOUND; //Ali-Add 
		 	 MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //Ali-Add 
			 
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
			 //Ali-Rem length = 1;
			 length = 3; //Ali-Add
		 	 frame_count = 0;  // reset count
		 	  // return code
		 	 //Ali-Rem MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
		 	 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_NOTFOUND; //Ali-Add
		 	 MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //Ali-Add 
		 	 MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //Ali-Add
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
	   
	  if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x04))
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
	  else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x07))
	  {
	     if (create_message == YES)
		 {
	        MESSAGE_CREATOR_GET_SNMP_OID_01_07_RESPONSE();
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
	  else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x01))
	  {
	     if (create_message == YES)
		 {
	        MESSAGE_CREATOR_GET_SNMP_OID_02_01_RESPONSE();
		    create_message = NO;
	     }
				 
	     frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	     mob_temp = MOB_index;
			  
	     if (flags == 1)
	        create_message = YES;
	  }
	  else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x02))
	  {
	     if (create_message == YES)
		 {
	        MESSAGE_CREATOR_GET_SNMP_OID_02_02_RESPONSE();
		    create_message = NO;
	     }
				 
	     frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	     mob_temp = MOB_index;
			  
	     if (flags == 1)
	        create_message = YES;
	  }
	  else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x03))
	  {
	     if (create_message == YES)
		 {
	        MESSAGE_CREATOR_GET_SNMP_OID_02_03_RESPONSE();
		    create_message = NO;
	     }
				 
	     frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	     mob_temp = MOB_index;
			  
	     if (flags == 1)
	        create_message = YES;
	  }
	  else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x00))
	  {
	     if (create_message == YES)
		 {
	        MESSAGE_CREATOR_GET_SNMP_OID_04_00_RESPONSE();
		    create_message = NO;
	     }
				 
	     frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	     mob_temp = MOB_index;
			  
	     if (flags == 1)
	        create_message = YES;
	  }
	  else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x02))
	  {
	     if (create_message == YES)
		 {
	        MESSAGE_CREATOR_GET_SNMP_OID_03_02_RESPONSE();
		    create_message = NO;
	     }
				 
	     frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	     mob_temp = MOB_index;
			  
	     if (flags == 1)
	        create_message = YES;
	  }
	  else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x03))
	  {
	     if (create_message == YES)
		 {
	        MESSAGE_CREATOR_GET_SNMP_OID_03_03_RESPONSE();
		    create_message = NO;
	     }
				 
	     frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	     mob_temp = MOB_index;
			  
	     if (flags == 1)
	        create_message = YES;
	  }
	  else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x04))
	  {
	     if (create_message == YES)
		 {
	        MESSAGE_CREATOR_GET_SNMP_OID_03_04_RESPONSE();
		    create_message = NO;
	     }
				 
	     frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	     mob_temp = MOB_index;
			  
	     if (flags == 1)
	        create_message = YES;
	  }
	  else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x01))
	  {
	     if (create_message == YES)
		 {
	        MESSAGE_CREATOR_GET_SNMP_OID_03_01_RESPONSE();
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
	   
	  if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x01))
	  {
	     if (create_message == YES)
		 {
	        MESSAGE_CREATOR_GET_SNMP_TRAP_02_01_RESPONSE();
		    create_message = NO;
	     }
				 
	     frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	     mob_temp = MOB_index;
			  
	     if (flags == 1)
	        create_message = YES;
	  }
	  else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x02))
	  {
	     if (create_message == YES)
		 {
	        MESSAGE_CREATOR_GET_SNMP_TRAP_02_02_RESPONSE();
		    create_message = NO;
	     }
				 
	     frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	     mob_temp = MOB_index;
			  
	     if (flags == 1)
	        create_message = YES;
	  }
	  else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x03))
	  {
	     if (create_message == YES)
		 {
	        MESSAGE_CREATOR_GET_SNMP_TRAP_02_03_RESPONSE();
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
	
 eepromWriteByte(10, 0xAA);
 
 WDR();
 
 eepromWriteByte(11, smpte_alarm_enabled); 
 
 WDR();
 
 eepromWriteByte(12, mode); 
 
 WDR();
 
 eepromWriteByte(13, silence_detection_time_interval); 
 
 WDR();
 
 eepromWriteByte(14, silence_detection_threshold); 
 
 WDR();
}
/************************************************************/
void SAVE_CALIBRATION_EEPROM(void)
{
 
 eepromWriteByte(10, 0xAA);
 
 WDR();
 
 eepromWriteByte(15, calibration_left_upper); 
 
 WDR();
 
 eepromWriteByte(16, calibration_left_lower); 
 
 WDR();
 
 eepromWriteByte(17, calibration_right_upper); 
 
 WDR();
 
 eepromWriteByte(18, calibration_right_lower); 
 
 WDR();

}
/*************************************************************************/
void RESTORE_INFORMATION_EEPROM(void)
{
 if (eepromReadByte(10) == 0xAA){
 	
	WDR();
	smpte_alarm_enabled = eepromReadByte(11);
    WDR();
	mode = eepromReadByte(12);
    WDR();
	silence_detection_time_interval = eepromReadByte(13);
    WDR();
	silence_detection_threshold = eepromReadByte(14);
    WDR();
	calibration_left_upper = eepromReadByte(15);
	calibration_left_lower = eepromReadByte(16);
	if (calibration_left_lower == 0xFF){
	   calibration_left_upper = 0;
	   calibration_left_lower = 0;
	   }
    WDR();
	calibration_right_upper = eepromReadByte(17);
	calibration_right_lower = eepromReadByte(18);
	if (calibration_right_lower == 0xFF){
	   calibration_right_upper = 0;
	   calibration_right_lower = 0;
       }
    WDR();
	}

}
/*************************************************************************/
void RESTORE_CALIBRATION_EEPROM(void)
{
 if (eepromReadByte(10) == 0xAA){
 	
	calibration_left_upper = eepromReadByte(15);
	calibration_left_lower = eepromReadByte(16);
	if (calibration_left_lower == 0xFF){
	   calibration_left_upper = 0;
	   calibration_left_lower = 0;
	   }
    WDR();
	calibration_right_upper = eepromReadByte(17);
	calibration_right_lower = eepromReadByte(18);
	if (calibration_right_lower == 0xFF){
	   calibration_right_upper = 0;
	   calibration_right_lower = 0;
       }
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
#define P34_ENTRIES	8
void MESSAGE_CREATOR_PARAMETER_34(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 char choices = 3;
 __flash char *p = "Silence Detection Threshold (dBu)";
 
 __flash char *p_entries[P34_ENTRIES];
 int string_length_entries;
 int value[P34_ENTRIES];
 
 string_length_parameter = cstrlen(p);
 
 p_entries[0] = "-20";
 value[0] = 0;
 
 p_entries[2] = "-30";
 value[2] = 2;
 
 p_entries[4] = "-40";
 value[4] = 4;
 
 //p_entries[3] = "-35";
// value[3] = 3;
 
 //p_entries[4] = "-40";
 //value[4] = 4;
 
 //p_entries[5] = "-45";
 //value[5] = 5;
 
 //p_entries[6] = "-50";
 //value[6] = 6;
 
 //p_entries[7] = "-55";
 //value[7] = 7;
 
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
 *(Current_Message + 11 + string_length_parameter + 3) = choices;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 while (j < choices){
 	  string_length_entries = cstrlen(p_entries[j*2]);
	  // PL Jan 21 09 was-> string_length_entries = strlen(p_entries[j]);
   	  WDR();
	  *(Current_Message + offset + running_total + 0) = (value[j*2] & 0xFF00) >> 8;  
	  // PL Jan 21, 09 was -> *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8; 
 	  *(Current_Message + offset + running_total + 1) = (value[j*2] & 0x00FF);  
	  //PL Jan 21, 09 was -> *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);
 	  *(Current_Message + offset + running_total + 2) = string_length_entries + 1;  
 	  i = 0;
	  while (i < string_length_entries){
 	   		WDR();
	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j*2]+i);
			// PL jan 21, 09 was -> *(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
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
#define P21_ENTRIES	4
void MESSAGE_CREATOR_PARAMETER_21(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 //Ali-Rem char version_number = 0;
 char version_number = 2; //Ali-Add
 char choices = 4;
 __flash char *p = "Card Status";
 
 __flash char *p_entries[P21_ENTRIES];
 int string_length_entries[P21_ENTRIES];
 int value[P21_ENTRIES];
 
 string_length_parameter = cstrlen(p);
 
 p_entries[0] = "Ok";
 value[0] = 0x0000;
 string_length_entries[0] = cstrlen(p_entries[0]);
 
 p_entries[1] = "CHA and CHB Silence Detected";
 value[1] = 0x0102;
 string_length_entries[1] = cstrlen(p_entries[1]);
 
 p_entries[2] = "CHA Silence Detected";
 value[2] = 0x0202;
 string_length_entries[2] = cstrlen(p_entries[2]);
 
 p_entries[3] = "CHB Silence Detected";
 value[3] = 0x0302;
 string_length_entries[3] = cstrlen(p_entries[3]);
  
   *(Current_Message + 0) = 0x00;
   *(Current_Message + 1) = OID1;
   *(Current_Message + 2) = OID2;
   *(Current_Message + 4) = version_number;
   *(Current_Message + 5) = INT16_PARAM_TYPE;
   *(Current_Message + 6) = INT16_PARAM_SIZE;
   *(Current_Message + 7) = ACCESS_READONLY;
   *(Current_Message + 8) = 0;
//Ali-Rem   *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
   *(Current_Message + 9) = WIDGET_DEFAULT; //Ali-Add
   *(Current_Message + 10) = string_length_parameter + 1;
   i = 0;
   while (i < string_length_parameter)
   {
      *(Current_Message + 11 + i) = *(p+i);
	  i++;
   }
   *(Current_Message + 11 + string_length_parameter) = NULL;
   *(Current_Message + 11 + string_length_parameter + 1) = ALARM_TABLE;
   *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
   *(Current_Message + 11 + string_length_parameter + 3) = choices;  //ENTRIES LENGTH
   offset = string_length_parameter + 3 + 11;
   running_total = 1;
   i = 0;
   while (j < choices)
   {
      WDR();
	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
 	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
 	  *(Current_Message + offset + running_total + 2) = string_length_entries[j] + 1;  
 	  i = 0;
	  while (i < string_length_entries[j])
	  {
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
#define P22_ENTRIES	3
void MESSAGE_CREATOR_PARAMETER_22(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
//Ali-Rem char version_number = 0;
 char version_number = 2; //Ali-Add
 char choices = 3;
 
 __flash char *p_entries[P22_ENTRIES];
 int string_length_entries[P22_ENTRIES];
 int value[P22_ENTRIES];
 
 __flash char *p1 = "Input CHA";
 __flash char *p2 = "Input CHB";
 __flash char *p;
 
 if (OID2 == 2)
 	p = p1;
 else
   	p = p2;
	
 string_length_parameter = cstrlen(p);
 
 p_entries[0] = "Silence Detected";
 value[0] = 0x0002;
 string_length_entries[0] = cstrlen(p_entries[0]);
 
 p_entries[1] = "Audio Detected";
 value[1] = 0x0100;
 string_length_entries[1] = cstrlen(p_entries[1]);
 
 p_entries[2] = "Not Used";
 value[2] = 0x0200;
 string_length_entries[2] = cstrlen(p_entries[2]);
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = OID1;
 *(Current_Message + 2) = OID2;
 *(Current_Message + 4) = version_number;
 *(Current_Message + 5) = INT16_PARAM_TYPE;
 *(Current_Message + 6) = INT16_PARAM_SIZE;
 *(Current_Message + 7) = ACCESS_READONLY;
 *(Current_Message + 8) = 0;
//Ali-Rem   *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
   *(Current_Message + 9) = WIDGET_DEFAULT; //Ali-Add
 *(Current_Message + 10) = string_length_parameter + 1;
 i = 0;
 while (i < string_length_parameter){
 	   *(Current_Message + 11 + i) = *(p+i);
	   i++;
	   }
 *(Current_Message + 11 + string_length_parameter) = NULL;
 *(Current_Message + 11 + string_length_parameter + 1) = ALARM_TABLE;
 *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
 *(Current_Message + 11 + string_length_parameter + 3) = choices;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 while (j < choices){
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
void MESSAGE_CREATOR_PARAMETER_22_RESPONSE(void)
{
 //int string_length_parameter;
 int string_length;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 0;
 char choices = 3;
 __flash char *p1 = "Silence Detected <#FF0000>";
 __flash char *p2 = "Audio Detected <#00FF00>";
 __flash char *p3 = "Not Used <#FF0000>";
 __flash char *p;
 
 *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 2;
 *(Current_Message + 2) = 2;
 
 if ((audio1 == LOCK) && ((mode == MONO_CHA) || (mode == STEREO))){  
	p = p2;
	}
 else if ((audio1 == NO_LOCK) && ((mode == MONO_CHA) || (mode == STEREO))){  
	p = p1;
	}
 else{
 	p = p3;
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
/*****************************************************************************
void MESSAGE_CREATOR_PARAMETER_23_RESPONSE(void)
{
 //int string_length_parameter;
 int string_length;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 0;
 char choices = 3;
 __flash char *p1 = "Silence Detected <#FF0000>";
 __flash char *p2 = "Audio Detected <#00FF00>";
 __flash char *p3 = "Not Used <#FF0000>";
 __flash char *p;
 
  *(Current_Message + 0) = 0x00;
 *(Current_Message + 1) = 2;
 *(Current_Message + 2) = 3;
 
 if ((audio2 == LOCK) && ((mode == MONO_CHB) || (mode == STEREO))){  
	p = p2;
	}
 else if ((audio2 == NO_LOCK) && ((mode == MONO_CHB) || (mode == STEREO))){  
	p = p1;
	}
 else{
 	p = p3;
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
/*****************************************************************************
#define P22_ENTRIES	3
void MESSAGE_CREATOR_PARAMETER_22(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 0;
 char choices = 3;
 __flash char *p = "Input CHA";
 
 __flash char *p_entries[P22_ENTRIES];
 int string_length_entries[P22_ENTRIES];
 int value[P22_ENTRIES];
 
 string_length_parameter = cstrlen(p);
 
 p_entries[0] = "Silence Detected";
 value[0] = 0x0002;
 string_length_entries[0] = cstrlen(p_entries[0]);
 
 p_entries[1] = "Audio Detected";
 value[1] = 0x0100;
 string_length_entries[1] = cstrlen(p_entries[1]);
 
 p_entries[2] = "Not Used";
 value[2] = 0x0200;
 string_length_entries[2] = cstrlen(p_entries[2]);
 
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
 *(Current_Message + 11 + string_length_parameter + 3) = choices;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 while (j < choices){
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
/**************************************************************************
#define P23_ENTRIES	3
void MESSAGE_CREATOR_PARAMETER_23(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 0;
 char choices = 3;
 __flash char *p = "Input CHB";
 
 __flash char *p_entries[P23_ENTRIES];
 int string_length_entries[P23_ENTRIES];
 int value[P23_ENTRIES];
 
 string_length_parameter = cstrlen(p);
 
 p_entries[0] = "Silence Detected";
 value[0] = 0x0002;
 string_length_entries[0] = cstrlen(p_entries[0]);
 
 p_entries[1] = "Audio Detected";
 value[1] = 0x0100;
 string_length_entries[1] = cstrlen(p_entries[1]);
 
 p_entries[2] = "Not Used";
 value[2] = 0x0200;
 string_length_entries[2] = cstrlen(p_entries[2]);
  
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
 *(Current_Message + 11 + string_length_parameter + 3) = choices;  //ENTRIES LENGTH
 offset = string_length_parameter + 3 + 11;
 running_total = 1;
 i = 0;
 while (j < choices){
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
void MESSAGE_CREATOR_PARAMETER_50(unsigned char OID1, unsigned char OID2)
{
 int string_length_parameter;
 int i = 0, j=0, running_total = 0, offset;
 char version_number = 2;
 __flash char *p;
 __flash char *p1 = "Calibration Left";
 __flash char *p2 = "Calibration Right";
 
 int lower, upper, step;
 
 if (OID2 == 0)
 	p = p1;
 else
    p = p2;
	
 string_length_parameter = cstrlen(p);
 
 lower = 0xFFC0;
 upper = 100;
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
					
//Ali-Add Start
void MESSAGE_CREATOR_GET_SNMP_BASE_RESPONSE(void)
{
   int string_length, i = 0;
#ifdef WARD_BECK
   __flash char *p = "25030.1.1.4";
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

void MESSAGE_CREATOR_GET_SNMP_OID_01_07_RESPONSE(void)
{
   int string_length, i = 0;
   __flash char *p = "1.2.1.7";
 
   string_length = cstrlen(p);
 
   *(Current_Message + 0) = 0x00;
   *(Current_Message + 1) = 0x01;
   *(Current_Message + 2) = 0x07;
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

void MESSAGE_CREATOR_GET_SNMP_OID_02_01_RESPONSE(void)
{
   int string_length, i = 0;
   __flash char *p = "1.3.1.1";
 
   string_length = cstrlen(p);
 
   *(Current_Message + 0) = 0x00;
   *(Current_Message + 1) = 0x02;
   *(Current_Message + 2) = 0x01;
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

void MESSAGE_CREATOR_GET_SNMP_OID_02_02_RESPONSE(void)
{
   int string_length, i = 0;
   __flash char *p = "1.3.1.2";
 
   string_length = cstrlen(p);
 
   *(Current_Message + 0) = 0x00;
   *(Current_Message + 1) = 0x02;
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

void MESSAGE_CREATOR_GET_SNMP_OID_02_03_RESPONSE(void)
{
   int string_length, i = 0;
   __flash char *p = "1.3.1.3";
 
   string_length = cstrlen(p);
 
   *(Current_Message + 0) = 0x00;
   *(Current_Message + 1) = 0x02;
   *(Current_Message + 2) = 0x03;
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

void MESSAGE_CREATOR_GET_SNMP_OID_04_00_RESPONSE(void)
{
   int string_length, i = 0;
   __flash char *p = "1.4.1.1";
 
   string_length = cstrlen(p);
 
   *(Current_Message + 0) = 0x00;
   *(Current_Message + 1) = 0x04;
   *(Current_Message + 2) = 0x00;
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

void MESSAGE_CREATOR_GET_SNMP_OID_03_02_RESPONSE(void)
{
   int string_length, i = 0;
   __flash char *p = "1.4.1.2";
 
   string_length = cstrlen(p);
 
   *(Current_Message + 0) = 0x00;
   *(Current_Message + 1) = 0x03;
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

void MESSAGE_CREATOR_GET_SNMP_OID_03_03_RESPONSE(void)
{
   int string_length, i = 0;
   __flash char *p = "1.4.1.3";
 
   string_length = cstrlen(p);
 
   *(Current_Message + 0) = 0x00;
   *(Current_Message + 1) = 0x03;
   *(Current_Message + 2) = 0x03;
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

void MESSAGE_CREATOR_GET_SNMP_OID_03_04_RESPONSE(void)
{
   int string_length, i = 0;
   __flash char *p = "1.4.1.4";
 
   string_length = cstrlen(p);
 
   *(Current_Message + 0) = 0x00;
   *(Current_Message + 1) = 0x03;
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

void MESSAGE_CREATOR_GET_SNMP_TRAP_02_01_RESPONSE(void)
{
   int string_length, i = 0;
   __flash char *p = "0.3";
 
   string_length = cstrlen(p);
 
   *(Current_Message + 0) = 0x00;
   *(Current_Message + 1) = 0x02;
   *(Current_Message + 2) = 0x01;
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

void MESSAGE_CREATOR_GET_SNMP_TRAP_02_02_RESPONSE(void)
{
   int string_length, i = 0;
   __flash char *p = "0.4";
 
   string_length = cstrlen(p);
 
   *(Current_Message + 0) = 0x00;
   *(Current_Message + 1) = 0x02;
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

void MESSAGE_CREATOR_GET_SNMP_TRAP_02_03_RESPONSE(void)
{
   int string_length, i = 0;
   __flash char *p = "0.5";
 
   snmpInitialized = 1;

   string_length = cstrlen(p);
 
   *(Current_Message + 0) = 0x00;
   *(Current_Message + 1) = 0x02;
   *(Current_Message + 2) = 0x03;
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

void MESSAGE_CREATOR_GET_SNMP_OID_03_01_RESPONSE(void)
{
   int string_length, i = 0;
   __flash char *p = "1.4.1.5";
 
   string_length = cstrlen(p);
 
   *(Current_Message + 0) = 0x00;
   *(Current_Message + 1) = 0x03;
   *(Current_Message + 2) = 0x01;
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