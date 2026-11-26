#ifndef __DASHBOARD_H
#define __DASHBOARD_H

const char MenuName_Message[] = {0x00, 0x00, 0x00, 10, chC, cha, chr, chd, SPACE, chI, chn, chf, cho, NULL}; 
const char MenuName1_Message[] = {0x00, 0x01, 0x00, 14, chC, cha, chr, chd, SPACE, chS, che, cht, cht, chi, chn, chg, chs, NULL}; 
const char MenuName0_Message[] = {0x00, 0x00, 0x01, 12, chC, cha, chr, chd, SPACE, chS, cht, cha, cht, chu, chs, NULL};

const char MenuName2_Message[] = {0x00, 0x00, 0x02, 17, chV, cho, chi, chc, che, cho, chv, che, chr, SPACE, chS, cht, cha, cht, chu, chs, NULL};
const char MenuName3_Message[] = {0x00, 0x01, 0x01, 19, chV, cho, chi, chc, che, cho, chv, che, chr, SPACE, chS, che, cht, cht, chi, chn, chg, chs, NULL};

const char Menu0OID_Message[] = {0x00, 0x00, 0x00, 5, 0x01, 0x05, 0x01, 0x06, 0x01, 0x02, 0x01, 0x0B, 0x01, 0x04}; 
const char Menu1OID_Message[] = {0x00, 0x00, 0x01, 10, 0x02, 0x04, 0x02, 0x01, 0x02, 0x02, 0x02, 0x03, 0x02, 0x05, 0x02, 0x06, 0x02, 0x07, 0x02, 0x08, 0x02, 0x09, 0x02, 0x0A};
const char Menu2OID_Message[] = {0x00, 0x01, 0x00, 9, 0x03, 0x03, 0x03, 0x04, 0x03, 0x05, 0x03, 0x06, 0x03, 0x07, 0x03, 0x08, 0x03, 0x09, 0x03, 0x0A, 0x03, 0x0C}; 

const char Menu4OID_Message[] = {0x00, 0x01, 0x01, 3, 0x03, 0x03, 0x03, 0x06, 0x03, 0x07}; 
const char Menu3OID_Message[] = {0x00, 0x00, 0x02, 3, 0x02, 0x07, 0x02, 0x09}; 

const char MenuSet_Message[] = {0x00, 0x00, 0x00, 7, chS, cht, cha, cht, chu, chs, NULL};
const char MenuSet1_Message[] = {0x00, 0x01, 0x00, 8, chC, cho, chn, cht, chr, cho, chl, NULL};

const char ParamOIDS_Message[] = {0x00, 0x00, 0x00, 24, 0x01, 0x05, 0x01, 0x02, 0x01, 0x0B,
							0x01, 0x06, 0x01, 0x04, 0x02, 0x01, 0x02, 0x02, 0x02, 0x03, 0x02, 0x04, 
							0x02, 0x05, 0x02, 0x06, 0x02, 0x07, 0x02, 0x08, 0x02, 0x09,	0x02, 0x0A,
							0x03, 0x03, 0x03, 0x04, 0x03, 0x05, 0x03, 0x06,	0x03, 0x07, 0x03, 0x08, 
							0x03, 0x09, 0x03, 0x0A, 0x03, 0x0C, 0x01, 0x07}; 
							
const char ParamProductName_Message[] = {0x00, 0x01, 0x05, 7, chM, NO6, NO2, NO0, NO4, chA, NULL};
const char ParamName_Message[] = {0x00, 0x01, 0x06, 34, 
	 					 chM, chD, DASH, chS, chD, chI, SPACE,
						 chE, chm, chb, che, chd, chd, che, chd, SPACE, 
						 chA, chu, chd, chi, cho, SPACE,
						 chM, chu, chl, cht, chi, chp, chl, che, chx, che, chr, NULL};
const char ParamManuName_Message[] = {0x00, 0x01, 0x02, 18, chW, cha, chr, chd, DASH, chB, che, chc, chk, 
	 						   SPACE, chS, chy, chs, cht, che, chm, chs, NULL};
char ParamBoardRev_Message[] = {0x00, 0x01, 0x07, 6, chI, chs, chs, DOT, 0x30+BOARD_ISSUE, NULL};
char ParamSoftwareRev_Message[] = {0x00, 0x01, 0x0B, 5, NO1, DOT, NO0, 0x30+SOFTWARE_VERSION, NULL};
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
const char Parameter21_Message[] = {0x00, 0x02, 0x01, 45, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_COMBO_BOX, 11, chS, chD, chI, SPACE, chF, cho, chr, chm, cha, cht, NULL,
							CHOICE_CONSTRAINT, 25, 3, 
							0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
							0x00, 0x01, 3, chS, chD, NULL, 
							0x00, 0x02, 3, chH, chD, NULL};

// SIGNAL STATUS
const char Parameter24_Message[] = {0x00, 0x02, 0x04, 79, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_COMBO_BOX, 14, chS, chi, chg, chn, cha, chl, SPACE, chS, cht, cha, cht, chu, chs, NULL,
							ALARM_TABLE, 57, 4, 
							0x00, 0x00, 3, chO, chK, NULL, 
							0x01, 0x02, 13, chN, cho, SPACE, chS, chD, chI, SPACE, chI, chn, chp, chu, cht, NULL,
							0x02, 0x01, 14, chA, chE, chS, NO1, SPACE, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
							0x03, 0x01, 14, chA, chE, chS, NO2, SPACE, chU, chn, chl, cho, chc, chk, che, chd, NULL,
							};
							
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
							CHOICE_CONSTRAINT, 215, 17, 
							0x00, 0x00, 9, chN, cho, SPACE, chA, chu, chd, chi, cho, NULL,
							 
							0x00, 0x01, 5, chA, chE, chS, NO1, NULL, 
							0x00, 0x02, 5, chA, chE, chS, NO2, NULL, 
							0x00, 0x03, 5, chA, chE, chS, NO3, NULL, 
							0x00, 0x04, 5, chA, chE, chS, NO4, NULL, 
							0x00, 0x05, 5, chA, chE, chS, NO5, NULL, 
							0x00, 0x06, 5, chA, chE, chS, NO6, NULL, 
							0x00, 0x07, 5, chA, chE, chS, NO7, NULL, 
							0x00, 0x08, 5, chA, chE, chS, NO8, NULL, 
							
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
							CHOICE_CONSTRAINT, 213, 17, 
							0x00, 0x00, 9, chN, cho, SPACE, chA, chu, chd, chi, cho, NULL,
							 
							0x00, 0x01, 5, chA, chE, chS, NO1, NULL, 
							0x00, 0x02, 5, chA, chE, chS, NO2, NULL, 
							0x00, 0x03, 5, chA, chE, chS, NO3, NULL, 
							0x00, 0x04, 5, chA, chE, chS, NO4, NULL, 
							0x00, 0x05, 5, chA, chE, chS, NO5, NULL, 
							0x00, 0x06, 5, chA, chE, chS, NO6, NULL, 
							0x00, 0x07, 5, chA, chE, chS, NO7, NULL, 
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

// EMBEDDED AES3
const char Parameter35_Message[] = {0x00, 0x03, 0x05, 243, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x00, WIDGET_COMBO_BOX, 21, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO3, SPACE, chO, chu, cht, chp, chu, cht, NULL, 
							CHOICE_CONSTRAINT, 213, 17, 
							0x00, 0x00, 9, chN, cho, SPACE, chA, chu, chd, chi, cho, NULL,
							 
							0x00, 0x01, 5, chA, chE, chS, NO1, NULL, 
							0x00, 0x02, 5, chA, chE, chS, NO2, NULL, 
							0x00, 0x03, 5, chA, chE, chS, NO3, NULL, 
							0x00, 0x04, 5, chA, chE, chS, NO4, NULL, 
							0x00, 0x05, 5, chA, chE, chS, NO5, NULL, 
							0x00, 0x06, 5, chA, chE, chS, NO6, NULL, 
							0x00, 0x07, 5, chA, chE, chS, NO7, NULL, 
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

// EMBEDDED AES4
const char Parameter36_Message[] = {0x00, 0x03, 0x06, 243, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x00, WIDGET_COMBO_BOX, 21, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO4, SPACE, chO, chu, cht, chp, chu, cht, NULL, 
							CHOICE_CONSTRAINT, 213, 17, 
							0x00, 0x00, 9, chN, cho, SPACE, chA, chu, chd, chi, cho, NULL,
							 
							0x00, 0x01, 5, chA, chE, chS, NO1, NULL, 
							0x00, 0x02, 5, chA, chE, chS, NO2, NULL, 
							0x00, 0x03, 5, chA, chE, chS, NO3, NULL, 
							0x00, 0x04, 5, chA, chE, chS, NO4, NULL, 
							0x00, 0x05, 5, chA, chE, chS, NO5, NULL, 
							0x00, 0x06, 5, chA, chE, chS, NO6, NULL, 
							0x00, 0x07, 5, chA, chE, chS, NO7, NULL, 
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
							
// EMBEDDED AES5
const char Parameter37_Message[] = {0x00, 0x03, 0x07, 243, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x00, WIDGET_COMBO_BOX, 21, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO5, SPACE, chO, chu, cht, chp, chu, cht, NULL, 
							CHOICE_CONSTRAINT, 213, 17, 
							0x00, 0x00, 9, chN, cho, SPACE, chA, chu, chd, chi, cho, NULL,
							 
							0x00, 0x01, 5, chA, chE, chS, NO1, NULL, 
							0x00, 0x02, 5, chA, chE, chS, NO2, NULL, 
							0x00, 0x03, 5, chA, chE, chS, NO3, NULL, 
							0x00, 0x04, 5, chA, chE, chS, NO4, NULL, 
							0x00, 0x05, 5, chA, chE, chS, NO5, NULL, 
							0x00, 0x06, 5, chA, chE, chS, NO6, NULL, 
							0x00, 0x07, 5, chA, chE, chS, NO7, NULL, 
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
							
// EMBEDDED AES6
const char Parameter38_Message[] = {0x00, 0x03, 0x08, 243, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x00, WIDGET_COMBO_BOX, 21, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO6, SPACE, chO, chu, cht, chp, chu, cht, NULL, 
							CHOICE_CONSTRAINT, 213, 17, 
							0x00, 0x00, 9, chN, cho, SPACE, chA, chu, chd, chi, cho, NULL,
							 
							0x00, 0x01, 5, chA, chE, chS, NO1, NULL, 
							0x00, 0x02, 5, chA, chE, chS, NO2, NULL, 
							0x00, 0x03, 5, chA, chE, chS, NO3, NULL, 
							0x00, 0x04, 5, chA, chE, chS, NO4, NULL, 
							0x00, 0x05, 5, chA, chE, chS, NO5, NULL, 
							0x00, 0x06, 5, chA, chE, chS, NO6, NULL, 
							0x00, 0x07, 5, chA, chE, chS, NO7, NULL, 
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

// EMBEDDED AES7
const char Parameter39_Message[] = {0x00, 0x03, 0x09, 243, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x00, WIDGET_COMBO_BOX, 21, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO7, SPACE, chO, chu, cht, chp, chu, cht, NULL, 
							CHOICE_CONSTRAINT, 213, 17, 
							0x00, 0x00, 9, chN, cho, SPACE, chA, chu, chd, chi, cho, NULL,
							 
							0x00, 0x01, 5, chA, chE, chS, NO1, NULL, 
							0x00, 0x02, 5, chA, chE, chS, NO2, NULL, 
							0x00, 0x03, 5, chA, chE, chS, NO3, NULL, 
							0x00, 0x04, 5, chA, chE, chS, NO4, NULL, 
							0x00, 0x05, 5, chA, chE, chS, NO5, NULL, 
							0x00, 0x06, 5, chA, chE, chS, NO6, NULL, 
							0x00, 0x07, 5, chA, chE, chS, NO7, NULL, 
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
						
// EMBEDDED AES8
const char Parameter3A_Message[] = {0x00, 0x03, 0x0A, 243, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x00, WIDGET_COMBO_BOX, 21, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO8, SPACE, chO, chu, cht, chp, chu, cht, NULL, 
							CHOICE_CONSTRAINT, 213, 17, 
							0x00, 0x00, 9, chN, cho, SPACE, chA, chu, chd, chi, cho, NULL,
							 
							0x00, 0x01, 5, chA, chE, chS, NO1, NULL, 
							0x00, 0x02, 5, chA, chE, chS, NO2, NULL, 
							0x00, 0x03, 5, chA, chE, chS, NO3, NULL, 
							0x00, 0x04, 5, chA, chE, chS, NO4, NULL, 
							0x00, 0x05, 5, chA, chE, chS, NO5, NULL, 
							0x00, 0x06, 5, chA, chE, chS, NO6, NULL, 
							0x00, 0x07, 5, chA, chE, chS, NO7, NULL, 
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
const char Parameter3C_Message[] = {0x00, 0x03, 0x0C, 23, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x00, WIDGET_COMBO_BOX, 9, chS, che, cht, cht, chi, chn, chg, chs,
							NULL, CHOICE_CONSTRAINT, 9, 1, 
							0x00, 0x00, 5, chS, cha, chv, che, NULL};
												
														
MultiFrameMessage Parameter21, Parameter22, Parameter23, Parameter24;
MultiFrameMessage Parameter25, Parameter26, Parameter27, Parameter28, Parameter29, Parameter2A;
MultiFrameMessage Parameter2B, Parameter2C, Parameter2D, Parameter2E;
MultiFrameMessage Parameter2F, Parameter210, Parameter211, Parameter212, Parameter213, Parameter214;

MultiFrameMessage Parameter31, Parameter32, Parameter33, Parameter34, Parameter35, Parameter36, Parameter37;
MultiFrameMessage Parameter39, Parameter38, Parameter3A, Parameter3B, Parameter3C;
MultiFrameMessage Parameter310, Parameter311, Parameter312, Parameter313, Parameter314;
MultiFrameMessage Parameter315, Parameter316, Parameter317, Parameter318, Parameter319;

MultiFrameMessage ParamOIDS;
MultiFrameMessage Menu0OID, Menu1OID, Menu2OID, Menu3OID, Menu4OID, MenuSet, MenuSet1, MenuSet2;
MultiFrameMessage MenuName, MenuName0, MenuName1, MenuName2, MenuName3;
MultiFrameMessage ParameterProduct, ParameterBoard, ParameterSoftware, ParameterManu;
MultiFrameMessage ParamProductName, ParamBoardRev, ParamSoftwareRev, ParamManuName;
MultiFrameMessage ParamName, ParameterName;
MultiFrameMessage ParamWebsite, ParameterWebsite;

#endif
