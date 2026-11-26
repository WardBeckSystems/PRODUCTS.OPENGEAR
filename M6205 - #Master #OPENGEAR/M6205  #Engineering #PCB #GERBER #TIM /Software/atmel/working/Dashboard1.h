#ifndef __DASHBOARD_H
#define __DASHBOARD_H

const char MenuName_Message[] = {0x00, 0x00, 0x00, 10, chC, cha, chr, chd, SPACE, chI, chn, chf, cho, NULL}; 
const char MenuName0_Message[] = {0x00, 0x00, 0x01, 12, chC, cha, chr, chd, SPACE, chS, cht, cha, cht, chu, chs, NULL};
const char MenuName1_Message[] = {0x00, 0x01, 0x02, 17, chA, chu, chd, chi, cho, SPACE, chP, chr, cho, chc, che, chs, chs, chi, chn, chg, NULL}; 
const char MenuName2_Message[] = {0x00, 0x01, 0x00, 11, chI, chn, chp, chu, cht, SPACE, chT, chr, chi, chm, NULL}; 
//const char MenuName3_Message[] = {0x00, 0x01, 0x01, 4, chA, chG, chC, NULL};
const char MenuName3_Message[] = {0x00, 0x01, 0x01,8, chR, cho, chu, cht, chi, chn, chg, NULL}; 


const char Menu0OID_Message[] = {0x00, 0x00, 0x00, 6, 0x01, 0x05, 0x01, 0x06, 0x01, 0x02, 0x01, 0x07, 0x01, 0x0B, 0x01, 0x04, 0x03, 0x02}; 
const char Menu1OID_Message[] = {0x00, 0x00, 0x01, 12, 0x02, 0x04, 0x02, 0x01, 0x02, 0x05, 0x02, 0x06, 0x02, 0x07, 0x02, 0x08, 0x02, 0x09, 0x02, 0x0A, 0x02, 0x0B, 0x02, 0x0C, 0x02, 0x02, 0x02, 0x03};
const char Menu2OID_Message[] = {0x00, 0x01, 0x02, 11, 0x03, 0x23, 0x03, 0x1A, 0x03, 0x20, 0x03, 0x21, 0x03, 0x22, 0x03, 0x01B, 0x03, 0x1C, 0x03, 0x1D, 0x03, 0x1F, 0x03, 0x1E, 0x03, 0x0E}; 
const char Menu3OID_Message[] = {0x00, 0x01, 0x00, 11, 0x03, 0x12, 0x03, 0x13, 0x03, 0x14, 0x03, 0x15, 0x03, 0x16, 0x03, 0x17, 0x03, 0x18, 0x03, 0x19, 0x03, 0x10, 0x03, 0x11, 0x03, 0x0D}; 
const char Menu4OID_Message[] = {0x00, 0x01, 0x01, 5, 0x03, 0x01, 0x03, 0x03, 0x03, 0x04, 0x03, 0x05, 0x03, 0x02}; 


const char MenuSet_Message[] = {0x00, 0x00, 0x00, 7, chS, cht, cha, cht, chu, chs, NULL};
const char MenuSet1_Message[] = {0x00, 0x01, 0x00, 8, chC, cho, chn, cht, chr, cho, chl, NULL};

const char ParamOIDS_Message[] = {0x00, 0x00, 0x00, 28, 0x01, 0x05, 0x01, 0x02, 0x01, 0x0B,
							0x01, 0x06, 0x01, 0x04, 0x02, 0x01, 0x02, 0x02, 0x02, 0x03, 0x02, 0x04, 
							0x02, 0x05, 0x02, 0x06, 0x02, 0x07, 0x02, 0x08, 0x02, 0x09,	0x02, 0x0A,
							0x02, 0x0B, 0x02, 0x0C, 0x03, 0x01, 0x03, 0x05, 0x03, 0x03, 0x03, 0x04,
							0x03, 0x1B, 0x03, 0x1F,	0x03, 0x1D,	0x03, 0x1E, 0x03, 0x1C, 0x03, 0x23,	
							0x03, 0x02}; 
							
const char ParamProductName_Message[] = {0x00, 0x01, 0x05, 7, chM, NO6, NO2, NO0, NO5, chA, NULL};
const char ParamName_Message[] = {0x00, 0x01, 0x06, 32, 
	 					 chM, chD, DASH, chS, chD, chI, SPACE, 
						 chE, chm, chb, che, chd, chd, che, chd, SPACE,
						 chA, chu, chd, chi, cho, SPACE,
						 chP, chr, cho, chc, che, chs, chs, cho, chr, NULL};
const char ParamManuName_Message[] = {0x00, 0x01, 0x02, 18, chW, cha, chr, chd, DASH, chB, che, chc, chk, 
	 						   SPACE, chS, chy, chs, cht, che, chm, chs, NULL};
char ParamBoardRev_Message[] = {0x00, 0x01, 0x07, 6, chI, chs, chs, DOT, 0x30+BOARD_ISSUE, NULL};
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
const char Parameter21_Message[] = {0x00, 0x02, 0x01, 45, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x02, WIDGET_TEXT_DISPLAY, 11, chS, chD, chI, SPACE, chF, cho, chr, chm, cha, cht, NULL,
							CHOICE_CONSTRAINT, 25, 3, 
							0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
							0x00, 0x01, 3, chS, chD, NULL, 
							0x00, 0x02, 3, chH, chD, NULL};

// SIGNAL STATUS
const char Parameter24_Message[] = {0x00, 0x02, 0x04, 79, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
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

// Target Level 
const char Parameter31B_Message[] = {0x00, 0x03, 0x1b, 35, 0x02, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x00, WIDGET_SLIDER_HORIZONTAL, 
							20, chT, cha, chr, chg, che, cht, SPACE, chL, che, chv, che, chl, SPACE, OPEN_BRACKET, chd, chB, chF, chS, CLOSED_BRACKET, NULL, 
							RANGE_CONSTRAINT, 6,
							0xFF, 0xD8, 0x00, 0, 0x00, 1};

// Ratio Level 
const char Parameter31C_Message[] = {0x00, 0x03, 0x1c, 27, 0x02, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x00, WIDGET_SLIDER_HORIZONTAL, 
							12, chR, cha, cht, chi, cho, SPACE, OPEN_BRACKET, chx, COLON, NO1, CLOSED_BRACKET, NULL, 
							RANGE_CONSTRAINT, 6,
							0, 1, 0x00, 12, 0x00, 1};

// Range 
const char Parameter31D_Message[] = {0x00, 0x03, 0x1d, 26, 0x02, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x00, WIDGET_SLIDER_HORIZONTAL, 
							11, chR, cha, chn, chg, che, SPACE, OPEN_BRACKET, chd, chB, CLOSED_BRACKET, NULL, 
							RANGE_CONSTRAINT, 6,
							0, 2, 0x00, 24, 0x00, 1};

// Threshold 
const char Parameter31E_Message[] = {0x00, 0x03, 0x1E, 75, 0x02, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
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
		
// Range 
const char Parameter31F_Message[] = {0x00, 0x03, 0x1F, 27, 0x02, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x00, WIDGET_SLIDER_HORIZONTAL, 
							12, chP, che, cha, chk, SPACE, OPEN_BRACKET, chd, chB, chF, chS, CLOSED_BRACKET, NULL, 
							RANGE_CONSTRAINT, 6,
							0xFF, 0xF4, 0x00, 0, 0x00, 1};
// Type of Processing
const char Parameter323_Message[] = {0x00, 0x03, 0x23, 45, 0x02, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x00, WIDGET_COMBO_BOX, 19, chT, chy, chp, che, SPACE, cho, chf, SPACE, chP, chr, cho, chc, che, chs, chs, chi, chn, chg, NULL, 
							CHOICE_CONSTRAINT, 19, 2, 
							0x00, 0x00, 4, chA, chG, chC, NULL, 
							0x00, 0x01, 8, chL, che, chv, che, chl, che, chr, NULL, 
							};
							
MultiFrameMessage Parameter21, Parameter22, Parameter23, Parameter24;
MultiFrameMessage Parameter25, Parameter26, Parameter27, Parameter28, Parameter29, Parameter2A;
MultiFrameMessage Parameter2B, Parameter2C;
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

#endif
