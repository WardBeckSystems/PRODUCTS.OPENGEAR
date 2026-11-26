// CAN.C

//#include <iom128v.h>
#include <ioCAN128v.h>
#include <macros.h>
#include "D6201A.h"
#include "CANmsg.h"
#include "common.h"
#include "paramdef.h"
#include "OpenGear.h"

#define  NO_MOb_buffers		15
#define  NO_TX_MObs			0
#define  BUFFER_SIZE		8

#define  MAX_RECEPTIONS 	10
#define  TIMER_CONSTANT		8000
#define  FRAME_TIMER_CONSTANT 80

///////////////////////////////////////////////////////////

unsigned int CAN_FRAME_ID_LOW = 0, CAN_FRAME_ID_HIGH = 0;
unsigned char receptions = 0, destination_address, message_type, message_type_response, length;
unsigned char flags, frame_count, mob_temp;
unsigned char allow_tx = NO, command_response = NO, initial_start = NO;
unsigned long time_elasped = TIMER_CONSTANT, timer_constant = TIMER_CONSTANT;
unsigned char message_test_buffer[100], message_index = 0;
unsigned char parameter_change = NO, parameter_refresh = PARAMETER_MIN;
unsigned char parameter_tx_complete = NO;

char MenuName_Message[] = {0x00, 0x00, 0x00, 10, chC, cha, chr, chd, SPACE, chI, chn, chf, cho, NULL}; 
char MenuName1_Message[] = {0x00, 0x01, 0x00, 14, chC, cha, chr, chd, SPACE, chS, che, cht, cht, chi, chn, chg, chs, NULL}; 
char MenuName0_Message[] = {0x00, 0x00, 0x01, 12, chC, cha, chr, chd, SPACE, chS, cht, cha, cht, chu, chs, NULL}; 
char Menu1OID_Message[] = {0x00, 0x01, 0x00, 4, 0x03, 0x01, 0x03, 0x02, 0x03, 0x03, 0x03, 0x04}; 

char MenuSet_Message[] = {0x00, 0x00, 0x00, 7, chS, cht, cha, cht, chu, chs, NULL};
char MenuSet1_Message[] = {0x00, 0x01, 0x00, 8, chC, cho, chn, cht, chr, cho, chl, NULL};

//char ParamOIDS_Message[] = {0x00, 0x00, 0x00, 10, 0x02, 0x01, 0x02, 0x02, 0x03, 0x01, 0x03, 0x02,
//	 					    0x03, 0x03, 0x03, 0x04, 0x01, 0x05, 0x01, 0x06, 0x01, 0x07, 0x01, 0x08}; 

char ParamOIDS_Message[] = {0x00, 0x00, 0x00, 6, 0x02, 0x01, 0x02, 0x02, 0x03, 0x01, 0x03, 0x02,
	 					    0x03, 0x03, 0x03, 0x04}; 
							
char ParamProductName_Message[] = {0x00, 0x01, 0x05, STRING_PARAM_SIZE, chD, NO6, NO2, NO0, NO1, chA, NULL};
char ParamManuName_Message[] = {0x00, 0x01, 0x06, STRING_PARAM_SIZE, chW, cha, chr, chd, chB, che, chk, NULL};
char ParamBoardRev_Message[] = {0x00, 0x01, 0x07, STRING_PARAM_SIZE, chI, chs, chs, DOT, 0x30+BOARD_ISSUE, NULL};
char ParamSoftwareRev_Message[] = {0x00, 0x01, 0x08, STRING_PARAM_SIZE, NO1, DOT, NO0, 0x30+SOFTWARE_VERSION, NULL};
							
// Product Name 
char ParameterProduct_Message[] = {0x00, 0x02, 0x01, 27, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_NONE, 8, chP, chr, cho, chd, chu, chc, cht, NULL, CHOICE_CONSTRAINT, 11,
							1, 0x00, 0x00, 7, chD, NO6, NO2, NO0, NO1, chA, NULL};
// Manufacturer Name
char ParameterManu_Message[] = {0x00, 0x01, 0x06, 42, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_NONE, 13, chM, cha, chn, chu, chf, cha, chc, cht, chu, chr, 
							che, chr, NULL, CHOICE_CONSTRAINT, 21, 1, 0x00, 0x00, 17, chW, cha, chr, chd, 
							DASH, chB, che, chc, chk, SPACE, chS, chy, chs, cht, che, chm, NULL};

// Board Revision 
char ParameterBoard_Message[] = {0x00, 0x01, 0x07, 28, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_NONE, 10, chB, cho, cha, chr, chd, SPACE, chR, che, chv, NULL, 
							CHOICE_CONSTRAINT, 10, 1, 0x00, 0x00, 6, chI, chs, chs, DOT, 0x30+BOARD_ISSUE, NULL};

// Software Revision
char ParameterSoftware_Message[] = {0x00, 0x01, 0x08, 31, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_NONE, 13, chS, cho, chf, cht, chw, cha, chr, che, SPACE, 
							chR, che, chv, NULL, CHOICE_CONSTRAINT, 8, 1, 0x00, 0x00, 5, NO1, DOT, NO0, 
							0x30+SOFTWARE_VERSION, NULL};

// AES1 
char Parameter1_Message[] = {0x00, 0x02, 0x01, 34, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_NONE, 5, chA, chE, chS, NO1, NULL, CHOICE_CONSTRAINT, 20,
							2, 0x00, 0x00, 8, chN, cho, SPACE, chL, cho, chc, chk, NULL, 0x00, 0x01, 5, 
							chL, cho, chc, chk, NULL};
// AES2
char Parameter2_Message[] = {0x00, 0x02, 0x02, 34, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_NONE, 5, chA, chE, chS, NO2, NULL, CHOICE_CONSTRAINT, 20,
							2, 0x00, 0x00, 8, chN, cho, SPACE, chL, cho, chc, chk, NULL, 0x00, 0x01, 5, 
							chL, cho, chc, chk, NULL};

// AES1 OUTPUT SELECTOR
char Parameter3_Message[] = {0x00, 0x03, 0x01, 54, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x00, WIDGET_RADIO, 12, chA, chE, chS, NO1, SPACE, chO, chu, cht, chp, chu, cht, NULL,
							CHOICE_CONSTRAINT, 33, 4, 0x00, 0x00, 5, chA, chE, chS, NO1, NULL, 0x00, 0x01, 5, 
							chA, chE, chS, NO2, NULL, 0x00, 0x02, 5, chR, che, chf, NO1, NULL, 0x00, 0x03, 5,
							chR, che, chf, NO2, NULL};

/// AES2 OUTPUT SELECTOR
char Parameter4_Message[] = {0x00, 0x03, 0x02, 54, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x00, WIDGET_RADIO, 12, chA, chE, chS, NO2, SPACE, chO, chu, cht, chp, chu, cht, NULL,
							CHOICE_CONSTRAINT, 33, 4, 0x00, 0x00, 5, chA, chE, chS, NO1, NULL, 0x00, 0x01, 5, 
							chA, chE, chS, NO2, NULL, 0x00, 0x02, 5, chR, che, chf, NO1, NULL, 0x00, 0x03, 5,
							chR, che, chf, NO2, NULL};

// EQUALIZER1 
char Parameter5_Message[] = {0x00, 0x03, 0x03, 37, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x00, WIDGET_RADIO, 4, chE, chQ, NO1, NULL, CHOICE_CONSTRAINT, 24,
							2, 0x00, 0x00, 9, chD, chi, chs, cha, chb, chl, che, chd, NULL, 0x00, 0x01, 8, 
							chE, chn, cha, chb, chl, che, chd, NULL};

// EQUALIZER2 
char Parameter6_Message[] = {0x00, 0x03, 0x04, 37, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x00, WIDGET_RADIO, 4, chE, chQ, NO2, NULL, CHOICE_CONSTRAINT, 24,
							2, 0x00, 0x00, 9, chD, chi, chs, cha, chb, chl, che, chd, NULL, 0x00, 0x01, 8, 
							chE, chn, cha, chb, chl, che, chd, NULL};

							
							
extern unsigned char mod_address, aes1_lock, aes2_lock, eq1_active, eq2_active, select1, select2;
extern unsigned char paes1_lock, paes2_lock, peq1_active, peq2_active, pselect1, pselect2;

typedef struct {
		unsigned int length;
		unsigned int CRC;
		} MultiFrameMessage;
		
MultiFrameMessage Parameter1, Parameter2, Parameter3;
MultiFrameMessage Parameter4, Parameter5, Parameter6;
MultiFrameMessage ParamOIDS;
MultiFrameMessage Menu1OID, MenuSet, MenuSet1;
MultiFrameMessage MenuName, MenuName0, MenuName1;
MultiFrameMessage ParameterProduct, ParameterBoard, ParameterSoftware, ParameterManu;
MultiFrameMessage ParamProductName, ParamBoardRev, ParamSoftwareRev, ParamManuName;

typedef struct {
		unsigned char length;
		//unsigned char idtag1;
		//unsigned char idtag2;
		//unsigned char idtag3;
		//unsigned char idtag4;
		unsigned char destination_address;
		unsigned char source_address;
		unsigned char priority;
		unsigned char flags;
		unsigned char message_type;
		unsigned char buffer[BUFFER_SIZE];
		} CanBuffer;
CanBuffer MOb_buffer[NO_MOb_buffers];

void CANinit(void);
void CANreset(void);
#ifndef INTERRUPT
void CANRX(void);
#endif
#ifdef INTERRUPT
void CANRX(unsigned char MOB_identifier);
#endif

int getMessageCrc(char* data, int length, int crc);
//void CAN_FRAME_ID_SETUP(unsigned char destination, unsigned char message_type);
void CANTX(unsigned char MOB_identifier);
void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index);
void DATA_SETUP(void);

// Table used for computing the CRC
const int crcTable[] =
{
 0x0000, 0x1189, 0x2312, 0x329B, 0x4624, 0x57AD, 0x6536, 0x74BF,
 0x8C48, 0x9DC1, 0xAF5A, 0xBED3, 0xCA6C, 0xDBE5, 0xE97E, 0xF8F7,
 0x1081, 0x0108, 0x3393, 0x221A, 0x56A5, 0x472C, 0x75B7, 0x643E,
 0x9CC9, 0x8D40, 0xBFDB, 0xAE52, 0xDAED, 0xCB64, 0xF9FF, 0xE876,
 0x2102, 0x308B, 0x0210, 0x1399, 0x6726, 0x76AF, 0x4434, 0x55BD,
 0xAD4A, 0xBCC3, 0x8E58, 0x9FD1, 0xEB6E, 0xFAE7, 0xC87C, 0xD9F5,
 0x3183, 0x200A, 0x1291, 0x0318, 0x77A7, 0x662E, 0x54B5, 0x453C,
 0xBDCB, 0xAC42, 0x9ED9, 0x8F50, 0xFBEF, 0xEA66, 0xD8FD, 0xC974,
 0x4204, 0x538D, 0x6116, 0x709F, 0x0420, 0x15A9, 0x2732, 0x36BB,
 0xCE4C, 0xDFC5, 0xED5E, 0xFCD7, 0x8868, 0x99E1, 0xAB7A, 0xBAF3,
 0x5285, 0x430C, 0x7197, 0x601E, 0x14A1, 0x0528, 0x37B3, 0x263A,
 0xDECD, 0xCF44, 0xFDDF, 0xEC56, 0x98E9, 0x8960, 0xBBFB, 0xAA72,
 0x6306, 0x728F, 0x4014, 0x519D, 0x2522, 0x34AB, 0x0630, 0x17B9,
 0xEF4E, 0xFEC7, 0xCC5C, 0xDDD5, 0xA96A, 0xB8E3, 0x8A78, 0x9BF1,
 0x7387, 0x620E, 0x5095, 0x411C, 0x35A3, 0x242A, 0x16B1, 0x0738,
 0xFFCF, 0xEE46, 0xDCDD, 0xCD54, 0xB9EB, 0xA862, 0x9AF9, 0x8B70,
 0x8408, 0x9581, 0xA71A, 0xB693, 0xC22C, 0xD3A5, 0xE13E, 0xF0B7,
 0x0840, 0x19C9, 0x2B52, 0x3ADB, 0x4E64, 0x5FED, 0x6D76, 0x7CFF,
 0x9489, 0x8500, 0xB79B, 0xA612, 0xD2AD, 0xC324, 0xF1BF, 0xE036,
 0x18C1, 0x0948, 0x3BD3, 0x2A5A, 0x5EE5, 0x4F6C, 0x7DF7, 0x6C7E,
 0xA50A, 0xB483, 0x8618, 0x9791, 0xE32E, 0xF2A7, 0xC03C, 0xD1B5,
 0x2942, 0x38CB, 0x0A50, 0x1BD9, 0x6F66, 0x7EEF, 0x4C74, 0x5DFD,
 0xB58B, 0xA402, 0x9699, 0x8710, 0xF3AF, 0xE226, 0xD0BD, 0xC134,
 0x39C3, 0x284A, 0x1AD1, 0x0B58, 0x7FE7, 0x6E6E, 0x5CF5, 0x4D7C,
 0xC60C, 0xD785, 0xE51E, 0xF497, 0x8028, 0x91A1, 0xA33A, 0xB2B3,
 0x4A44, 0x5BCD, 0x6956, 0x78DF, 0x0C60, 0x1DE9, 0x2F72, 0x3EFB,
 0xD68D, 0xC704, 0xF59F, 0xE416, 0x90A9, 0x8120, 0xB3BB, 0xA232,
 0x5AC5, 0x4B4C, 0x79D7, 0x685E, 0x1CE1, 0x0D68, 0x3FF3, 0x2E7A,
 0xE70E, 0xF687, 0xC41C, 0xD595, 0xA12A, 0xB0A3, 0x8238, 0x93B1,
 0x6B46, 0x7ACF, 0x4854, 0x59DD, 0x2D62, 0x3CEB, 0x0E70, 0x1FF9,
 0xF78F, 0xE606, 0xD49D, 0xC514, 0xB1AB, 0xA022, 0x92B9, 0x8330,
 0x7BC7, 0x6A4E, 0x58D5, 0x495C, 0x3DE3, 0x2C6A, 0x1EF1, 0x0F78
};

/** Compute the CRC for a byte - private inline version */
#define updateCrc(data, crc) (((crc >> 8) & 0xff) ^ crcTable [(crc ^ data) & 0xff])

#ifdef INTERRUPT
/** CAN interrupt handler **/
#pragma interrupt_handler can_rx_isr:iv_CAN
void can_rx_isr(void)
{
 if ((CANSIT1 & BIT6) == BIT6){	// MOb14 interrupt (SIT14=1)
 	CANPAGE = (0x0E << 4);		// select MOb14
	CANSTMOB = 0x00;   			// reset MOb14 status
	CANRX(14);
	CANCDMOB = 0x88;			// reception enable
	CANTX(9);
	}
 else if ((CANSIT1 & BIT5) == BIT5){	// MOb13 interrupt (SIT13=1)
 	CANPAGE = (0x0D << 4);		// select MOb13
	CANSTMOB = 0x00;   			// reset MOb13 status
	CANRX(13);
	CANCDMOB = 0x88;			// reception enable
	CANTX(9);
	}
 else if ((CANSIT1 & BIT4) == BIT4){	// MOb12 interrupt (SIT12=1)
 	CANPAGE = (0x0C << 4);		// select MOb12
	CANSTMOB = 0x00;   			// reset MOb12 status
	CANRX(12);
	CANCDMOB = 0x88;			// reception enable
	CANTX(9);
	}
 else if ((CANSIT1 & BIT3) == BIT3){	// MOb11 interrupt (SIT11=1)
 	CANPAGE = (0x0B << 4);		// select MOb11
	CANSTMOB = 0x00;   			// reset MOb11 status
	CANRX(11);
	CANCDMOB = 0x88;			// reception enable
	CANTX(9);
	}
 else if ((CANSIT1 & BIT2) == BIT2){	// MOb10 interrupt (SIT10=1)
 	CANPAGE = (0x0A << 4);		// select MOb10
	CANSTMOB = 0x00;   			// reset MOb10 status
	CANRX(10);
	CANCDMOB = 0x88;			// reception enable
	CANTX(9);
	}
/* else if ((CANSIT1 & BIT1) == BIT1){	// MOb9 interrupt (SIT9=1)
 	CANPAGE = (0x09 << 4);		// select MOb9
	CANSTMOB = 0x00;   			// reset MOb9 status
	CANRX(9);
	CANCDMOB = 0x88;			// reception enable
	CANTX(9);
	}*/
 else if ((CANSIT1 & BIT0) == BIT0){	// MOb8 interrupt (SIT8=1)
 	CANPAGE = (0x08 << 4);		// select MOb8
	CANSTMOB = 0x00;   			// reset MOb8 status
	CANRX(8);
	CANCDMOB = 0x88;			// reception enable
	//CANTX(9);
	}
 else if ((CANSIT2 & BIT7) == BIT7){	// MOb7 interrupt (SIT7=1)
 	CANPAGE = (0x07 << 4);		// select MOb7
	CANSTMOB = 0x00;   			// reset MOb7 status
	CANRX(7);
	CANCDMOB = 0x88;			// reception enable
	//CANTX(9);
	}
 else if ((CANSIT2 & BIT6) == BIT6){	// MOb6 interrupt (SIT6=1)
 	CANPAGE = (0x06 << 4);		// select MOb6
	CANSTMOB = 0x00;   			// reset MOb6 status
	CANRX(6);
	CANCDMOB = 0x88;			// reception enable
	//CANTX(9);
	}
 else if ((CANSIT2 & BIT5) == BIT5){	// MOb5 interrupt (SIT5=1)
 	CANPAGE = (0x05 << 4);		// select MOb5
	CANSTMOB = 0x00;   			// reset MOb5 status
	CANRX(5);
	CANCDMOB = 0x88;			// reception enable
	//CANTX(9);
	}
 else if ((CANSIT2 & BIT4) == BIT4){	// MOb4 interrupt (SIT4=1)
 	CANPAGE = (0x04 << 4);		// select MOb4
	CANSTMOB = 0x00;   			// reset MOb4 status
	CANRX(4);
	CANCDMOB = 0x88;			// reception enable
	//CANTX(9);
	}
 else if ((CANSIT2 & BIT3) == BIT3){	// MOb3 interrupt (SIT3=1)
 	CANPAGE = (0x03 << 4);		// select MOb3
	CANSTMOB = 0x00;   			// reset MOb3 status
	CANRX(3);
	CANCDMOB = 0x88;			// reception enable
	//CANTX(9);
	}
 else if ((CANSIT2 & BIT2) == BIT2){	// MOb2 interrupt (SIT2=1)
 	CANPAGE = (0x02 << 4);		// select MOb2
	CANSTMOB = 0x00;   			// reset MOb2 status
	CANRX(2);
	CANCDMOB = 0x88;			// reception enable
	CANTX(9);
	}
 else if ((CANSIT2 & BIT1) == BIT1){	// MOb1 interrupt (SIT1=1)
 	CANPAGE = (0x01 << 4);		// select MOb1
	CANSTMOB = 0x00;   			// reset MOb1 status
	CANRX(1);
	CANCDMOB = 0x88;			// reception enable
	CANTX(9);
	}
 else if ((CANSIT2 & BIT0) == BIT0){	// MOb0 interrupt (SIT0=1)
 	CANPAGE = (0x00 << 4);		// select MOb0
	CANSTMOB = 0x00;   			// reset MOb0 status
	CANRX(0);
	CANCDMOB = 0x88;			// reception enable
	CANTX(9);
	}
}

/**********************************************************/
void CANRX(unsigned char MOB_identifier)
{
 unsigned char message_length = 0;
 unsigned char i = 0;
  
 message_length = (CANCDMOB & 0x0F);
 MOb_buffer[MOB_identifier].destination_address = (CANIDT2 & 0x3F);
  	 
 if ((message_length != 0) && (MOb_buffer[MOB_identifier].destination_address == mod_address)){
 //if (message_length != 0){
  	 allow_tx = YES;
	 ERROR_LED_OFF;
	 command_response = YES;
	 COM_ACTIVITY_LED_ON;
		 
	 MOb_buffer[MOB_identifier].length = message_length;
	  
  	 MOb_buffer[MOB_identifier].flags = ((CANIDT4 & 0xF8) >> 3);
  	 MOb_buffer[MOB_identifier].message_type = CANIDT3;
  	 MOb_buffer[MOB_identifier].destination_address = (CANIDT2 & 0x3F);
  	 MOb_buffer[MOB_identifier].source_address = ((CANIDT1 & 0x0F) << 2) | ((CANIDT2 & 0xC0) >> 6);
	 MOb_buffer[MOB_identifier].priority = ((CANIDT1 & 0xC0) >> 6);
	 	 
	 destination_address = MOb_buffer[MOB_identifier].source_address;
	 message_type = MOb_buffer[MOB_identifier].message_type;
	 
	 message_test_buffer[message_index] = message_type;
	 if (message_index < (sizeof(message_test_buffer)))
	 	message_index++;
	 else
	 	 message_index = 0;
	 
  	 for (i = 0; i < BUFFER_SIZE; i++){
	   	  WDR();
		  MOb_buffer[MOB_identifier].buffer[i] = 0x00;
		  }
	 for (i = 0; i < message_length; i++){
	   	  WDR();
		  CANPAGE = (CANPAGE | i);
		  MOb_buffer[MOB_identifier].buffer[i] = CANMSG;
		  }
	 
	 DASHBOARD_RESPONSE_SETUP(MOB_identifier);
	 }
	 
	 
/* else{
    if (receptions >= MAX_RECEPTIONS){
  	 allow_tx = YES;
	 receptions = 0;
	 }
    else
     receptions++;*/
  //}
}

#endif

/************************************************************
* Compute the CRC for a message (array of bytes).
* @param data - byte array to process
* @param length - number of bytes to process
* @param crc - the starting crc value
* @return - the updated crc value
*/
int getMessageCrc(char* data, int length, int crc)
{
 int ix;
 char temp;
 
 for (ix = 0; ix < length; ix++){
 	 crc = updateCrc(data[ix], crc);
	 temp = data[ix];
	 }
 return crc;
}
/***********************************************************/
void CANreset(void)
{
 unsigned char i = 0, j = 0;
 while (i < 2){   //RX MObs
 	 WDR();
	 // CAN Page MOb Register
 	 CANPAGE = (0x00 | (i << 4));
 	 // CAN MOb Status Register
 	 CANSTMOB = 0x00;
 	 // CAN MOb Control and DLC Register
 	 CANCDMOB = 0x96;
 	 // CAN Identifier Tag Registers
 	 //CANIDT4 = 0x00;
 	 //CANIDT3 = 0x00;
 	 //CANIDT2 = 0x00;
 	 //CANIDT1 = 0x00;
	 
	 MOb_buffer[i].length = 6;
	 MOb_buffer[i].flags = 3;
	 MOb_buffer[i].message_type = 0x10;
	 MOb_buffer[i].destination_address = mod_address;
	 MOb_buffer[i].source_address = GEAR_CONTROLLER;
	 //MOb_buffer[i].destination_address = mod_address;
	 //MOb_buffer[i].source_address = 0x11;
	 MOb_buffer[i].priority = 0x00;
	   
   	  //MOb_buffer[j].flags = ((CANIDT4 & 0xF8) >> 3);
	  //CANIDT4 = (MOb_buffer[i].flags << 3);
	  
	  //MOb_buffer[j].message_type = CANIDT3;
	  //CANIDT3 = MOb_buffer[i].message_type;
	  
	  //MOb_buffer[j].destination_address = (CANIDT2 & 0x3F);
	  CANIDT2 = MOb_buffer[i].destination_address;
	  
	  //MOb_buffer[j].source_address = ((CANIDT1 & 0x0F) << 2) | ((CANIDT2 & 0xC0) >> 2);
	  //CANIDT1 = ((MOb_buffer[i].source_address & 0x3C) >> 2) | (MOb_buffer[i].priority << 6);
	  	 
 	 // CAN Identifier Mask Registers
 	 CANIDM4 = 0x00;
 	 CANIDM3 = 0x00;
 	 //CANIDM2 = 0x00;
 	 CANIDM1 = 0x00;
	 //CANIDM4 = 0xFF;
 	 //CANIDM3 = 0xFF;
 	 CANIDM2 = 0x3F;
 	 //CANIDM1 = 0xFF;
	 
	 WDR();
	 
	 // CAN Enable MOb Registers
	 CANEN2 = 0xFF;
	 CANEN1 = 0xFF;
 	 // CAN Enable Interrupt MOb Registers
	 CANIE2 = 0xFF;
	 CANIE1 = 0xFF;
 	 // CAN Status Interrupt MOb Registers
	 CANSIT2 = 0x00;
	 CANSIT1 = 0x00;

	 for (j=0; j < BUFFER_SIZE; j++)
	 	 CANMSG = 0;
 	 i++;
	 }
 
 #ifdef RECEIVE_MOB
 while (i < 10){  //TX MObs
 	 WDR();
	 // CAN Page MOb Register
 	 CANPAGE = (0x00 | (i << 4));
 	 // CAN MOb Status Register
 	 CANSTMOB = 0x00;
 	 // CAN MOb Control and DLC Register
 	 CANCDMOB = 0x46;
 	 // CAN Identifier Tag Registers
 	 //CANIDT4 = 0x00;
 	 //CANIDT3 = 0x00;
 	 //CANIDT2 = 0x00;
 	 //CANIDT1 = 0x00;
	 
	 MOb_buffer[i].length = 6;
	 MOb_buffer[i].flags = 3;
	 MOb_buffer[i].message_type = 0x10;
	 MOb_buffer[i].destination_address = GEAR_CONTROLLER;
	 MOb_buffer[i].source_address = mod_address;
	 MOb_buffer[i].priority = 0x00;
	   
   	  //MOb_buffer[j].flags = ((CANIDT4 & 0xF8) >> 3);
	  CANIDT4 = (MOb_buffer[i].flags << 3);
	  
	  //MOb_buffer[j].message_type = CANIDT3;
	  CANIDT3 = MOb_buffer[i].message_type;
	  
	  //MOb_buffer[j].destination_address = (CANIDT2 & 0x3F);
	  CANIDT2 = MOb_buffer[i].destination_address | ((MOb_buffer[i].source_address & 0x03) << 6);
	  
	  //MOb_buffer[j].source_address = ((CANIDT1 & 0x0F) << 2) | ((CANIDT2 & 0xC0) >> 2);
	  CANIDT1 = ((MOb_buffer[i].source_address & 0x3C) >> 2) | (MOb_buffer[i].priority << 6);
	  
 	 // CAN Identifier Mask Registers
 	 //CANIDM4 = 0xFF;
 	 //CANIDM3 = 0xFF;
 	 //CANIDM2 = 0xFF;
 	 //CANIDM1 = 0xFF;
	 
	 CANIDM4 = 0x00;
 	 CANIDM3 = 0x00;
 	 CANIDM2 = 0x00;
 	 CANIDM1 = 0x00;
	 
	 WDR();
	 
	 // CAN Enable MOb Registers
	 CANEN2 = 0xFF;
	 CANEN1 = 0xFF;
 	 // CAN Enable Interrupt MOb Registers
	 CANIE2 = 0xFF;
	 CANIE1 = 0xFF;
 	 // CAN Status Interrupt MOb Registers
	 CANSIT2 = 0x00;
	 CANSIT1 = 0x00;

	 for (j=0; j < BUFFER_SIZE; j++)
	 	 CANMSG = 0;
     i++;
 	 }
  #endif
  
  while (i < (NO_MOb_buffers-1)){  //RX MObs
 	 WDR();
	 // CAN Page MOb Register
 	 CANPAGE = (0x00 | (i << 4));
 	 // CAN MOb Status Register
 	 CANSTMOB = 0x00;
 	 // CAN MOb Control and DLC Register
 	 CANCDMOB = 0x98;
 	 // CAN Identifier Tag Registers
 	 //CANIDT4 = 0x00;
 	 //CANIDT3 = 0x00;
 	 //CANIDT2 = 0x00;
 	 //CANIDT1 = 0x00;
	 
	 MOb_buffer[i].length = 6;
	 MOb_buffer[i].flags = 3;
	 MOb_buffer[i].message_type = 0x10;
	 MOb_buffer[i].destination_address = mod_address;
	 MOb_buffer[i].source_address = GEAR_CONTROLLER;
	 MOb_buffer[i].priority = 0x00;
	   
   	  //MOb_buffer[j].flags = ((CANIDT4 & 0xF8) >> 3);
	  //CANIDT4 = (MOb_buffer[i].flags << 3);
	  
	  //MOb_buffer[j].message_type = CANIDT3;
	  //CANIDT3 = MOb_buffer[i].message_type;
	  
	  //MOb_buffer[j].destination_address = (CANIDT2 & 0x3F);
	  //CANIDT2 = MOb_buffer[i].destination_address | ((MOb_buffer[i].source_address & 0x03) << 6);
	  CANIDT2 = MOb_buffer[i].destination_address;
	  	  
	  //MOb_buffer[j].source_address = ((CANIDT1 & 0x0F) << 2) | ((CANIDT2 & 0xC0) >> 2);
	  //CANIDT1 = ((MOb_buffer[i].source_address & 0x3C) >> 2) | (MOb_buffer[i].priority << 6);
	  
	 
	 
 	 // CAN Identifier Mask Registers
 	 //CANIDM4 = 0xFF;
 	 //CANIDM3 = 0xFF;
 	 CANIDM2 = 0x3F;
 	 //CANIDM1 = 0xFF;
	 
	 CANIDM4 = 0x00;
 	 CANIDM3 = 0x00;
 	 //CANIDM2 = 0x00;
 	 CANIDM1 = 0x00;
	 
	 
	 WDR();
	 
	 // CAN Enable MOb Registers
	 CANEN2 = 0xFF;
	 CANEN1 = 0xFF;
 	 // CAN Enable Interrupt MOb Registers
	 CANIE2 = 0xFF;
	 CANIE1 = 0xFF;
 	 // CAN Status Interrupt MOb Registers
	 CANSIT2 = 0x00;
	 CANSIT1 = 0x00;

	 for (j=0; j < BUFFER_SIZE; j++)
	 	 CANMSG = 0;
     i++;
 	 }
	 
  while (i == (NO_MOb_buffers-1)){  //RX MObs
 	 WDR();
	 // CAN Page MOb Register
 	 CANPAGE = (0x00 | (i << 4));
 	 // CAN MOb Status Register
 	 CANSTMOB = 0x00;
 	 // CAN MOb Control and DLC Register
 	 CANCDMOB = 0x98;
 	 // CAN Identifier Tag Registers
 	 //CANIDT4 = 0x00;
 	 //CANIDT3 = 0x00;
 	 //CANIDT2 = 0x00;
 	 //CANIDT1 = 0x00;
	 
	 MOb_buffer[i].length = 6;
	 MOb_buffer[i].flags = 3;
	 MOb_buffer[i].message_type = 0x10;
	 MOb_buffer[i].destination_address = mod_address;
	 MOb_buffer[i].source_address = GEAR_CONTROLLER;
	 MOb_buffer[i].priority = 0x00;
	   
   	  //MOb_buffer[j].flags = ((CANIDT4 & 0xF8) >> 3);
	  //CANIDT4 = (MOb_buffer[i].flags << 3);
	  
	  //MOb_buffer[j].message_type = CANIDT3;
	  //CANIDT3 = MOb_buffer[i].message_type;
	  
	  //MOb_buffer[j].destination_address = (CANIDT2 & 0x3F);
	  //CANIDT2 = MOb_buffer[i].destination_address | ((MOb_buffer[i].source_address & 0x03) << 6);
	  CANIDT2 = MOb_buffer[i].destination_address;
	  	  
	  //MOb_buffer[j].source_address = ((CANIDT1 & 0x0F) << 2) | ((CANIDT2 & 0xC0) >> 2);
	  //CANIDT1 = ((MOb_buffer[i].source_address & 0x3C) >> 2) | (MOb_buffer[i].priority << 6);
	  
	 
	 
 	 // CAN Identifier Mask Registers
 	 //CANIDM4 = 0xFF;
 	 //CANIDM3 = 0xFF;
 	 CANIDM2 = 0x3F;
 	 //CANIDM1 = 0xFF;
	 
	 CANIDM4 = 0x00;
 	 CANIDM3 = 0x00;
 	 //CANIDM2 = 0x00;
 	 CANIDM1 = 0x00;
	 
	 
	 WDR();
	 
	 // CAN Enable MOb Registers
	 CANEN2 = 0xFF;
	 CANEN1 = 0xFF;
 	 // CAN Enable Interrupt MOb Registers
	 CANIE2 = 0xFF;
	 CANIE1 = 0xFF;
 	 // CAN Status Interrupt MOb Registers
	 CANSIT2 = 0x00;
	 CANSIT1 = 0x00;

	 for (j=0; j < BUFFER_SIZE; j++)
	 	 CANMSG = 0;
     i++;
 	 }

}
/***********************************************************/
void CANinit(void)
{
 unsigned char temp;
 
 CANreset();
 CANPAGE = 0x00;
 
 // CAN Time Stamp Registers
 CANSTMH = 0x00;
 CANSTML = 0x00;
 // CAN Highest Priority MOb Register
 CANHPMOB = 0x00;
 // CAN General Control Register
 //CANGCON = 0x0A;  // LISTENING MODE
 CANGCON = 0x02;  // NON-LISTENING MODE
 // CAN General Status Register
 CANGSTA = 0x04;
 // CAN General Interrupt Table
 CANGIT = 0x80;	//pg 253
 // CAN General Interrupt Enable Register
 CANGIE = 0xA0; 	//pg 253
 // CAN bitrate = 1 Mbps for a 8.000 MHz clock
 CANBT1 = 0x00;
 CANBT2 = 0x04;
 CANBT3 = 0x13;
 // CAN Timer Control Register
// CANTCON = 0x00;
 // CAN Timer Registers
// CANTIMH = 0x00;
// CANTIML = 0x00;
 // CAN TTC Timer Registers
// CANTTCH = 0x00;
// CANTTCL = 0x00;
 // CAN Transmit Error Counter Register
// CANTEC = 0x00;
 // CAN Receive Error Counter Register
// CANREC = 0x00;*/
   
   DATA_SETUP();
   
      
}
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

   temp = sizeof(Menu1OID_Message);
   Menu1OID.length = temp;
   Menu1OID.CRC = getMessageCrc(Menu1OID_Message, Menu1OID.length, 0);

   temp = sizeof(ParamOIDS_Message);
   ParamOIDS.length = temp;
   ParamOIDS.CRC = getMessageCrc(ParamOIDS_Message, ParamOIDS.length, 0);
   
   temp = sizeof(Parameter1_Message);
   Parameter1.length = temp;
   Parameter1.CRC = getMessageCrc(Parameter1_Message, Parameter1.length, 0);
   
   temp = sizeof(Parameter2_Message);
   Parameter2.length = temp;
   Parameter2.CRC = getMessageCrc(Parameter2_Message, Parameter2.length, 0);
   
   temp = sizeof(Parameter3_Message);
   Parameter3.length = temp;
   Parameter3.CRC = getMessageCrc(Parameter3_Message, Parameter3.length, 0);
   
   temp = sizeof(Parameter4_Message);
   Parameter4.length = temp;
   Parameter4.CRC = getMessageCrc(Parameter4_Message, Parameter4.length, 0);
   
   temp = sizeof(Parameter5_Message);
   Parameter5.length = temp;
   Parameter5.CRC = getMessageCrc(Parameter5_Message, Parameter5.length, 0);
   
   temp = sizeof(Parameter6_Message);
   Parameter6.length = temp;
   Parameter6.CRC = getMessageCrc(Parameter6_Message, Parameter6.length, 0);
   
   temp = sizeof(ParameterProduct_Message);
   ParameterProduct.length = temp;
   ParameterProduct.CRC = getMessageCrc(ParameterProduct_Message, ParameterProduct.length, 0);
   
   temp = sizeof(ParameterBoard_Message);
   ParameterBoard.length = temp;
   ParameterBoard.CRC = getMessageCrc(ParameterBoard_Message, ParameterBoard.length, 0);
   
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
   
   temp = sizeof(ParamBoardRev_Message);
   ParamBoardRev.length = temp;
   ParamBoardRev.CRC = getMessageCrc(ParamBoardRev_Message, ParamBoardRev.length, 0);
  	
   temp = sizeof(ParamSoftwareRev_Message);
   ParamSoftwareRev.length = temp;
   ParamSoftwareRev.CRC = getMessageCrc(ParamSoftwareRev_Message, ParamSoftwareRev.length, 0);
  	   
}
 
#ifndef INTERRUPT
/**********************************************************/
void CANRX(void)
{
 unsigned char message_length = 0;
 unsigned char i = 0, j = NO_TX_MObs;
  
 while (j < NO_MOb_buffers){
 	 WDR();
	 // CAN Page MOb Register
 	 //CANPAGE = (0x00 | j);
	 CANPAGE = (j << 4);
	 
 	 if ((CANSTMOB & BIT5) != 0){
 	   if ((CANSTMOB & BIT7) != 0){
	   	  CANSTMOB = 0x00;
		  NOP();
		  }
	   else{
	   	  //CANSTMOB = 0x00;
		  message_length = (CANCDMOB & 0x0F);
	  	  if (message_length != 0){
		  	 MOb_buffer[j].length = message_length;
		  
		  	 //MOb_buffer[j].idtag4 = ((CANIDT4 & 0xF8) >> 3);
		  	 //MOb_buffer[j].idtag3 = CANIDT3;
		  	 //MOb_buffer[j].idtag2 = CANIDT2;
		  	 //MOb_buffer[j].idtag1 = CANIDT1;
		  
		  	 MOb_buffer[j].flags = ((CANIDT4 & 0xF8) >> 3);
		  	 MOb_buffer[j].message_type = CANIDT3;
		  	 MOb_buffer[j].destination_address = (CANIDT2 & 0x3F);
		  	 MOb_buffer[j].source_address = ((CANIDT1 & 0x0F) << 2) | ((CANIDT2 & 0xC0) >> 6);
			 MOb_buffer[j].priority = ((CANIDT1 & 0xC0) >> 6);
		  	 
		  
		  	 for (i = 0; i < BUFFER_SIZE; i++){
	  	  	  WDR();
			  MOb_buffer[j].buffer[i] = 0x00;
		  	  }
	      	 for (i = 0; i < message_length; i++){
	  	  	  WDR();
			  CANPAGE = (CANPAGE | i);
			  MOb_buffer[j].buffer[i] = CANMSG;
		  	  }
	      	 //CANreset();
	  	  	 //CANPAGE = 0x00;
 	  	  	 }
			}
	   }
	j++;
	}
}
#endif

/**********************************************************
Priority b15,b14 of CAN_HIGH
Version b13,b12 of CAN_HIGH =0
Source Add b11-b6 of CAN_HIGH
Dest. Add b5-b0 of CAN_HIGH

Mess. Type b15-b8 of CAN_LOW
Flags      b7-b0 of CAN_LOW
*
void CAN_FRAME_ID_SETUP(unsigned char destination, unsigned char message_type)
{
 CAN_FRAME_ID_HIGH = 0;
 CAN_FRAME_ID_LOW = 0;
 
 // add source address to CAN FRAME
 CAN_FRAME_ID_HIGH = CAN_FRAME_ID_HIGH | mod_address;
 CAN_FRAME_ID_HIGH = CAN_FRAME_ID_HIGH << 6;
 
 // add destination address to CAN FRAME
 CAN_FRAME_ID_HIGH = CAN_FRAME_ID_HIGH | destination;
 
 // add message type to CAN FRAME
 CAN_FRAME_ID_LOW = CAN_FRAME_ID_LOW | message_type;
 CAN_FRAME_ID_LOW = CAN_FRAME_ID_LOW << 8;
 
}
/**********************************************************/
void CANTX(unsigned char MOB_identifier)
{
 unsigned char message_length = 6;
 unsigned char i = 0, j = NO_TX_MObs;
 
// j = NO_TX_MObs;
 if (allow_tx == YES){
 	 WDR();
	 
	 MOb_buffer[MOB_identifier].length = length;
	 MOb_buffer[MOB_identifier].flags = flags;
	 MOb_buffer[MOB_identifier].message_type = message_type_response;
	 MOb_buffer[MOB_identifier].destination_address = destination_address;
	 //MOb_buffer[MOB_identifier].destination_address = CANADDR_TRAP;
	 MOb_buffer[MOB_identifier].source_address = mod_address;
	 MOb_buffer[MOB_identifier].priority = 0x00;
		
	 
	  // CAN Page MOb Register
 	  CANPAGE = (MOB_identifier << 4);
	 
   	  for (i = 0; i < length; i++){
	   	  WDR();
		  CANMSG = MOb_buffer[MOB_identifier].buffer[i];
	  	  }
	
   	  //MOb_buffer[j].flags = ((CANIDT4 & 0xF8) >> 3);
	  CANIDT4 = (MOb_buffer[MOB_identifier].flags << 3);
	  
	  //MOb_buffer[j].message_type = CANIDT3;
	  CANIDT3 = MOb_buffer[MOB_identifier].message_type;
	  
	  //MOb_buffer[j].destination_address = (CANIDT2 & 0x3F);
	  CANIDT2 = MOb_buffer[MOB_identifier].destination_address | ((MOb_buffer[MOB_identifier].source_address & 0x03) << 6);
	  
	  //MOb_buffer[j].source_address = ((CANIDT1 & 0x0F) << 2) | ((CANIDT2 & 0xC0) >> 2);
	  CANIDT1 = ((MOb_buffer[MOB_identifier].source_address & 0x3C) >> 2) | (MOb_buffer[MOB_identifier].priority << 6);
	  
	  //MOb_buffer[j].priority = ((CANIDT1 & 0xC0) >> 6);
	  
	  //message_length = (CANCDMOB & 0x0F);
	  CANCDMOB = BIT4;
	  CANCDMOB = CANCDMOB | MOb_buffer[MOB_identifier].length | BIT6;
	  
	  while ((CANSTMOB & BIT6) == 0x00)
	  		WDR();
	
	  allow_tx = NO;
	}
}
/********************************************************************/
void CAN_TX_TIMER(void)
{
 if (allow_tx == NO){
 	//if (time_elasped >= TIMER_CONSTANT){
	if (time_elasped >= timer_constant){
	   allow_tx = YES;
	   if ((frame_count == 0) && (initial_start == NO)){
	   	  COM_ACTIVITY_LED_ON;
	   	  destination_address = CANADDR_TRAP;
		  //destination_address = GEAR_CONTROLLER;
		  flags = 3;
			
		  message_type_response = CANMSG_REPORT_PARAM;
	   	  length = 8;
		  MOb_buffer[9].buffer[0] = 0x00; // return code
		  // OID for which the value will be provided
		  MOb_buffer[9].buffer[1] = 0x01;
		  MOb_buffer[9].buffer[2] = 0x05; // Device Name OID = 1.5
		  // data field length  = 1
		  MOb_buffer[9].buffer[3] = STRING_PARAM_SIZE; 
		  // value
		  MOb_buffer[9].buffer[4] = 3;
		  MOb_buffer[9].buffer[5] = chD;  
		  MOb_buffer[9].buffer[6] = NO6;
		  MOb_buffer[9].buffer[7] = NULL;  
		  timer_constant = TIMER_CONSTANT;
		  initial_start = YES;
			
		  CANTX(9);
	   	  time_elasped = 0;
	   	  }
	   else if (frame_count == 0){
    		COM_ACTIVITY_LED_ON;
	   		destination_address = CANADDR_TRAP;
			//destination_address = GEAR_CONTROLLER;
			flags = 3;
			
			if (parameter_refresh == AES1_LOCK){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 6;
		 	   MOb_buffer[9].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[9].buffer[1] = 0x02;
			   MOb_buffer[9].buffer[2] = 0x01;
			   // data field length  = 2
		 	   MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   if (aes1_lock != NO_LOCK){  // AES1
			   	  MOb_buffer[9].buffer[4] = 0x00;
			   	  MOb_buffer[9].buffer[5] = 0x01;  // LOCKED
			   	  }
			   else{
			      MOb_buffer[9].buffer[4] = 0x00;
			   	  MOb_buffer[9].buffer[5] = 0x00;  // NO LOCK
			   	  }
			   }
			
			else if (parameter_refresh == AES2_LOCK){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 6;
		 	   MOb_buffer[9].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[9].buffer[1] = 0x02;
			   MOb_buffer[9].buffer[2] = 0x02;
			   // data field length  = 2
		 	   MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   if (aes2_lock != NO_LOCK){  // AES1
			   	  MOb_buffer[9].buffer[4] = 0x00;
			   	  MOb_buffer[9].buffer[5] = 0x01;  // LOCKED
			   	  }
			   else{
			      MOb_buffer[9].buffer[4] = 0x00;
			   	  MOb_buffer[9].buffer[5] = 0x00;  // NO LOCK
			   	  }
			   }
			
			else if (parameter_refresh == EQ1_ENABLE){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 6;
		 	   MOb_buffer[9].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[9].buffer[1] = 0x03;
			   MOb_buffer[9].buffer[2] = 0x03;
			   // data field length  = 2
		 	   MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   if (eq1_active == YES){  // EQ1
			   	  MOb_buffer[9].buffer[4] = 0x00;
			   	  MOb_buffer[9].buffer[5] = 0x01;  // ENABLED
			   	  }
			   else{
			      MOb_buffer[9].buffer[4] = 0x00;
			   	  MOb_buffer[9].buffer[5] = 0x00;  // DISABLED
			   	  }
			   }
			
			else if (parameter_refresh == EQ2_ENABLE){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 6;
		 	   MOb_buffer[9].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[9].buffer[1] = 0x03;
			   MOb_buffer[9].buffer[2] = 0x04;
			   // data field length  = 2
		 	   MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   if (eq2_active == YES){  // EQ2
			   	  MOb_buffer[9].buffer[4] = 0x00;
			   	  MOb_buffer[9].buffer[5] = 0x01;  // ENABLED
			   	  }
			   else{
			      MOb_buffer[9].buffer[4] = 0x00;
			   	  MOb_buffer[9].buffer[5] = 0x00;  // DISABLED
			   	  }
			   }
			            
			parameter_tx_complete = YES;
			parameter_change = NO;
			
			timer_constant = TIMER_CONSTANT;
			initial_start = YES;
			
			CANTX(9);
	   		time_elasped = 0;
	   
	   		}
	   else if (frame_count != 0){
	   		DASHBOARD_RESPONSE_SETUP(mob_temp);
			
			CANTX(9);
	   		time_elasped = 0;
	   
			}
	   
/*	   else{
	   	    //COM_ACTIVITY_LED_OFF;
	   		destination_address = CANADDR_TRAP;
	   		message_type = CANMSG_REPORT_PARAM;
	   		length = 6;
			flags = 3;
			MOb_buffer[9].buffer[0] = 0x00;
			MOb_buffer[9].buffer[1] = 0x01;
			MOb_buffer[9].buffer[2] = 0x01;
			MOb_buffer[9].buffer[3] = 0x02;
			MOb_buffer[9].buffer[4] = 0x00;
			MOb_buffer[9].buffer[5] = 0x00;
			timer_constant = TIMER_CONSTANT;
			}
/*		   
	   CANTX(9);
	   time_elasped = 0;*/
	   }
    else{
       time_elasped++;
	   COM_ACTIVITY_LED_OFF;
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
		 length = 3;
		 frame_count = 0;  // reset count
		 
		 // return code
		 MOb_buffer[9].buffer[0] = 0x00; 
		 // number of parameters = 0x0001
		 MOb_buffer[9].buffer[1] = 0x00; 
		 MOb_buffer[9].buffer[2] = 0x06;
		 //MOb_buffer[9].buffer[2] = 0x02; 
		 message_type_response = (CANMSG_RESPONSE | message_type);
		  
		 break;
	case CANMSG_GET_PARAM_OIDS:
		 message_type_response = (CANMSG_RESPONSE | message_type);
		 
		 if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){
/*		 	length = 8;
		 	frame_count = 0;
		 	// return code
		 	MOb_buffer[9].buffer[0] = 0x00; 
		 	// index of first oid returned
		 	MOb_buffer[9].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x00
			MOb_buffer[9].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x00
			// number of oids returned
		 	MOb_buffer[9].buffer[3] = 0x02; 
		 	// array of object IDs
		 	MOb_buffer[9].buffer[4] = 0x02;
		 	MOb_buffer[9].buffer[5] = 0x01;
			MOb_buffer[9].buffer[6] = 0x02;
		 	MOb_buffer[9].buffer[7] = 0x02;*/
			
			if (frame_count == 0){
			   flags = 2; // frame 1
			   length = 8;
		 	   // message_length
			   MOb_buffer[9].buffer[0] = ((ParamOIDS.length & 0xFF00) >> 8); 
		 	   MOb_buffer[9].buffer[1] = (ParamOIDS.length & 0x00FF);
		 	   // message CRC
			   MOb_buffer[9].buffer[2] = ((ParamOIDS.CRC & 0xFF00) >> 8); 
		 	   MOb_buffer[9].buffer[3] = (ParamOIDS.CRC & 0x00FF);
		 	   // return code
			   MOb_buffer[9].buffer[4] = *(ParamOIDS_Message+0);   //0x00
			   // index of first oid returned
		 	   MOb_buffer[9].buffer[5] = MOb_buffer[MOB_index].buffer[1]; //0x00
			   MOb_buffer[9].buffer[6] = MOb_buffer[MOB_index].buffer[2]; //0x00
			   // number of oids returned
		 	   MOb_buffer[9].buffer[7] = *(ParamOIDS_Message+3);   //6
			   frame_count = 1;
			   
			   timer_constant = FRAME_TIMER_CONSTANT;
			   mob_temp = MOB_index;
			   
			   }
			else if (frame_count == 1){
			   flags = 0;
			   length = 8;
		 	   
			   MOb_buffer[9].buffer[0] = *(ParamOIDS_Message+4); //0x02
			   MOb_buffer[9].buffer[1] = *(ParamOIDS_Message+5); //0x01
		 	   
			   MOb_buffer[9].buffer[2] = *(ParamOIDS_Message+6); //0x02
			   MOb_buffer[9].buffer[3] = *(ParamOIDS_Message+7); //0x02
		 	   
			   MOb_buffer[9].buffer[4] = *(ParamOIDS_Message+8); //0x03
		 	   MOb_buffer[9].buffer[5] = *(ParamOIDS_Message+9); //0x01
			   
			   MOb_buffer[9].buffer[6] = *(ParamOIDS_Message+10); //0x03
			   MOb_buffer[9].buffer[7] = *(ParamOIDS_Message+11); //0x02
			   frame_count = 2;
			   
			   timer_constant = FRAME_TIMER_CONSTANT;
			   mob_temp = MOB_index;
			   
			   }
		    
			else if (frame_count == 2){
			   flags = 1;
			   length = 4;
		 	   MOb_buffer[9].buffer[0] = *(ParamOIDS_Message+12); //0x03
			   MOb_buffer[9].buffer[1] = *(ParamOIDS_Message+13); //0x03
			   
			   MOb_buffer[9].buffer[2] = *(ParamOIDS_Message+14); //0x03
			   MOb_buffer[9].buffer[3] = *(ParamOIDS_Message+15); //0x04
			   
			   frame_count = 0;
			   
			   timer_constant = TIMER_CONSTANT;
			   
			   }
		    
			
/*			else if (frame_count == 2){
			   flags = 0;
			   length = 8;
		 	   MOb_buffer[9].buffer[0] = *(ParamOIDS_Message+12); //0x03
			   MOb_buffer[9].buffer[1] = *(ParamOIDS_Message+13); //0x03
			   
			   MOb_buffer[9].buffer[2] = *(ParamOIDS_Message+14); //0x03
			   MOb_buffer[9].buffer[3] = *(ParamOIDS_Message+15); //0x04
			   
			   MOb_buffer[9].buffer[4] = *(ParamOIDS_Message+16); //0x01
			   MOb_buffer[9].buffer[5] = *(ParamOIDS_Message+17); //0x05
			   
			   MOb_buffer[9].buffer[6] = *(ParamOIDS_Message+18); //0x01
			   MOb_buffer[9].buffer[7] = *(ParamOIDS_Message+19); //0x06
			   
			   frame_count = 3;
			   
			   timer_constant = FRAME_TIMER_CONSTANT;
			   mob_temp = MOB_index;
			   
			   }*/
		    
			else if (frame_count == 3){
			   flags = 1;
			   length = 4;
		 	   
			   MOb_buffer[9].buffer[0] = *(ParamOIDS_Message+20); //0x01
			   MOb_buffer[9].buffer[1] = *(ParamOIDS_Message+21); //0x07
			   
			   MOb_buffer[9].buffer[2] = *(ParamOIDS_Message+22); //0x01
			   MOb_buffer[9].buffer[3] = *(ParamOIDS_Message+23); //0x08
			   
			   frame_count = 0;
			   
			   timer_constant = TIMER_CONSTANT;
			   
			   }
		    
			
			}
		 else
		 	 ERROR_LED_ON;
		 break;
	case CANMSG_GET_DESCRIPTOR:
		 message_type_response = (CANMSG_RESPONSE | message_type);
		 //OID for which descriptor
		 if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ 
		 	if (frame_count == 0){
			   flags = 2; // frame 1
			   length = 8;
		 	   // message_length
			   MOb_buffer[9].buffer[0] = ((Parameter1.length & 0xFF00) >> 8); 
		 	   MOb_buffer[9].buffer[1] = (Parameter1.length & 0x00FF);
		 	   // message CRC
			   MOb_buffer[9].buffer[2] = ((Parameter1.CRC & 0xFF00) >> 8); 
		 	   MOb_buffer[9].buffer[3] = (Parameter1.CRC & 0x00FF);
		 	   // return code
			   MOb_buffer[9].buffer[4] = *(Parameter1_Message+0);   //0x00
			   // OID for descriptor
			   MOb_buffer[9].buffer[5] = MOb_buffer[MOB_index].buffer[1]; //0x01
			   MOb_buffer[9].buffer[6] = MOb_buffer[MOB_index].buffer[2]; //0x01
			   // length of descriptor
		 	   MOb_buffer[9].buffer[7] = *(Parameter1_Message+3);   //13
			   frame_count = 1;
			   
			   timer_constant = FRAME_TIMER_CONSTANT;
			   mob_temp = MOB_index;
			   
			   }
			else if (frame_count == 1){
			   flags = 0;
			   length = 8;
		 	   // version
			   MOb_buffer[9].buffer[0] = *(Parameter1_Message+4); //0x01
			   // data type
			   MOb_buffer[9].buffer[1] = *(Parameter1_Message+5); //INT16_PARAM_TYPE
		 	   // size of data field
			   MOb_buffer[9].buffer[2] = *(Parameter1_Message+6); //INT16_PARAM_SIZE
			   // read/write access
		 	   MOb_buffer[9].buffer[3] = *(Parameter1_Message+7); //ACCESS_READONLY
		 	   // precision of numbers displayed
			   MOb_buffer[9].buffer[4] = *(Parameter1_Message+8); //0x00
		 	   // widget type
			   MOb_buffer[9].buffer[5] = *(Parameter1_Message+9); //WIDGET_NONE
			   // name length
			   MOb_buffer[9].buffer[6] = *(Parameter1_Message+10); //5
			   // name (first character)
			   MOb_buffer[9].buffer[7] = *(Parameter1_Message+11); //chA
			   frame_count = 2;
			   
			   timer_constant = FRAME_TIMER_CONSTANT;
			   mob_temp = MOB_index;
			   
			   }
		    else if (frame_count == 2){
			   flags = 0;
			   length = 8;
		 	   MOb_buffer[9].buffer[0] = *(Parameter1_Message+12); //chE
		 	   MOb_buffer[9].buffer[1] = *(Parameter1_Message+13); //chS
		 	   MOb_buffer[9].buffer[2] = *(Parameter1_Message+14); //NO1
			   MOb_buffer[9].buffer[3] = *(Parameter1_Message+15); //NULL
		 	   // constraint type
			   MOb_buffer[9].buffer[4] = *(Parameter1_Message+16); //CHOICE_CONSTRAINT
		 	   // constraint length
			   MOb_buffer[9].buffer[5] = *(Parameter1_Message+17); //20
		 	   // 2 choices
			   MOb_buffer[9].buffer[6] = *(Parameter1_Message+18); //2
		 	   // first choice
			   MOb_buffer[9].buffer[7] = *(Parameter1_Message+19); //0x00
		 	   
			   frame_count = 3;
			   timer_constant = FRAME_TIMER_CONSTANT;
			   mob_temp = MOB_index;
			   
			   }
			else if (frame_count == 3){
			   flags = 0;
			   length = 8;
		 	   // first choice
			   MOb_buffer[9].buffer[0] = *(Parameter1_Message+20); //0x00
			   // length  = 5
			   MOb_buffer[9].buffer[1] = *(Parameter1_Message+21); //8
		 	   // No Lock
			   MOb_buffer[9].buffer[2] = *(Parameter1_Message+22); //chN
		 	   MOb_buffer[9].buffer[3] = *(Parameter1_Message+23); //cho
			   MOb_buffer[9].buffer[4] = *(Parameter1_Message+24); //SPACE
			   MOb_buffer[9].buffer[5] = *(Parameter1_Message+25); //chL
			   MOb_buffer[9].buffer[6] = *(Parameter1_Message+26); //cho
			   MOb_buffer[9].buffer[7] = *(Parameter1_Message+27); //chc
			   frame_count = 4;
			   
			   timer_constant = FRAME_TIMER_CONSTANT;
			   mob_temp = MOB_index;
			   
			   }
		    else if (frame_count == 4){
			   flags = 0;
			   length = 8;
		 	   MOb_buffer[9].buffer[0] = *(Parameter1_Message+28); //chK
			   MOb_buffer[9].buffer[1] = *(Parameter1_Message+29); //NULL
		 	   // second choice
			   MOb_buffer[9].buffer[2] = *(Parameter1_Message+30); //0x00
		 	   MOb_buffer[9].buffer[3] = *(Parameter1_Message+31); //0x01
			   //length = 5
			   MOb_buffer[9].buffer[4] = *(Parameter1_Message+32); //5
			   // Lock
			   MOb_buffer[9].buffer[5] = *(Parameter1_Message+33); //chL
			   MOb_buffer[9].buffer[6] = *(Parameter1_Message+34); //cho
			   MOb_buffer[9].buffer[7] = *(Parameter1_Message+35); //chc
			   frame_count = 5;
			   
			   timer_constant = FRAME_TIMER_CONSTANT;
			   mob_temp = MOB_index;
			   
			   }
		    else if (frame_count == 5){
			   flags = 1;
			   length = 2;
		 	   MOb_buffer[9].buffer[0] = *(Parameter1_Message+36); //chk
			   MOb_buffer[9].buffer[1] = *(Parameter1_Message+37); //NULL
			   
			   frame_count = 0;
			   
			   timer_constant = TIMER_CONSTANT;
			   
			   }
		    
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ 
		 	if (frame_count == 0){
			   flags = 2; // frame 1
			   length = 8;
		 	   // message_length
			   MOb_buffer[9].buffer[0] = ((Parameter2.length & 0xFF00) >> 8); 
		 	   MOb_buffer[9].buffer[1] = (Parameter2.length & 0x00FF);
		 	   // message CRC
			   MOb_buffer[9].buffer[2] = ((Parameter2.CRC & 0xFF00) >> 8); 
		 	   MOb_buffer[9].buffer[3] = (Parameter2.CRC & 0x00FF);
		 	   // return code
			   MOb_buffer[9].buffer[4] = *(Parameter2_Message+0);   //0x00
			   // OID for descriptor
			   MOb_buffer[9].buffer[5] = MOb_buffer[MOB_index].buffer[1]; //0x01
			   MOb_buffer[9].buffer[6] = MOb_buffer[MOB_index].buffer[2]; //0x02
			   // length of descriptor
		 	   MOb_buffer[9].buffer[7] = *(Parameter2_Message+3);   //13
			   frame_count = 1;
			   
			   timer_constant = FRAME_TIMER_CONSTANT;
			   mob_temp = MOB_index;
			   
			   }
			else if (frame_count == 1){
			   flags = 0;
			   length = 8;
		 	   // version
			   MOb_buffer[9].buffer[0] = *(Parameter2_Message+4); //0x01
			   // data type
			   MOb_buffer[9].buffer[1] = *(Parameter2_Message+5); //INT16U_PARAM_TYPE
		 	   // size of data field
			   MOb_buffer[9].buffer[2] = *(Parameter2_Message+6); //INT16U_PARAM_SIZE
			   // read/write access
		 	   MOb_buffer[9].buffer[3] = *(Parameter2_Message+7); //ACCESS_READONLY
		 	   // precision of numbers displayed
			   MOb_buffer[9].buffer[4] = *(Parameter2_Message+8); //0x00
		 	   // widget type
			   MOb_buffer[9].buffer[5] = *(Parameter2_Message+9); //WIDGET_NONE
			   // name length
			   MOb_buffer[9].buffer[6] = *(Parameter2_Message+10); //5
			   // name (first character)
			   MOb_buffer[9].buffer[7] = *(Parameter2_Message+11); //chA
			   frame_count = 2;
			   
			   timer_constant = FRAME_TIMER_CONSTANT;
			   mob_temp = MOB_index;
			   
			   }
		    else if (frame_count == 2){
			   flags = 0;
			   length = 8;
		 	   MOb_buffer[9].buffer[0] = *(Parameter2_Message+12); //chE
			   MOb_buffer[9].buffer[1] = *(Parameter2_Message+13); //chS
			   MOb_buffer[9].buffer[2] = *(Parameter2_Message+14); //NO2
		 	   MOb_buffer[9].buffer[3] = *(Parameter2_Message+15); //NULL
		 	   // constraint type
			   MOb_buffer[9].buffer[4] = *(Parameter2_Message+16); //CHOICE_CONSTRAINT
		 	   // constraint length
			   MOb_buffer[9].buffer[5] = *(Parameter2_Message+17); //20
		 	   // 2 choices
			   MOb_buffer[9].buffer[6] = *(Parameter2_Message+18); //2
		 	   // first choice
			   MOb_buffer[9].buffer[7] = *(Parameter2_Message+19); //0x00
		 	   mob_temp = MOB_index;
			   
			   frame_count = 3;
			   
			   timer_constant = FRAME_TIMER_CONSTANT;
			   
			   }
			
			else if (frame_count == 3){
			   flags = 0;
			   length = 8;
		 	   // first choice
			   MOb_buffer[9].buffer[0] = *(Parameter2_Message+20); //0x00
			   // length  = 5
			   MOb_buffer[9].buffer[1] = *(Parameter2_Message+21); //8
		 	   // lock
			   MOb_buffer[9].buffer[2] = *(Parameter2_Message+22); //chN
		 	   MOb_buffer[9].buffer[3] = *(Parameter2_Message+23); //cho
			   MOb_buffer[9].buffer[4] = *(Parameter2_Message+24); //SPACE
			   MOb_buffer[9].buffer[5] = *(Parameter2_Message+25); //chL
			   MOb_buffer[9].buffer[6] = *(Parameter2_Message+26); //cho
			   MOb_buffer[9].buffer[7] = *(Parameter2_Message+27); //chc
			   frame_count = 4;
			   
			   timer_constant = FRAME_TIMER_CONSTANT;
			   mob_temp = MOB_index;
			   
			   }
		    else if (frame_count == 4){
			   flags = 0;
			   length = 8;
			   MOb_buffer[9].buffer[0] = *(Parameter2_Message+28); //chk
			   MOb_buffer[9].buffer[1] = *(Parameter2_Message+29); //NULL
		 	   // second choice
			   MOb_buffer[9].buffer[2] = *(Parameter2_Message+30); //0x00
		 	   MOb_buffer[9].buffer[3] = *(Parameter2_Message+31); //0x01
			   //length
			   MOb_buffer[9].buffer[4] = *(Parameter2_Message+32); //5
			   //lock
			   MOb_buffer[9].buffer[5] = *(Parameter2_Message+33); //chL
			   MOb_buffer[9].buffer[6] = *(Parameter2_Message+34); //cho
			   MOb_buffer[9].buffer[7] = *(Parameter2_Message+35); //chc
			   frame_count = 5;
			   
			   timer_constant = FRAME_TIMER_CONSTANT;
			   mob_temp = MOB_index;
			   
			   }
		    else if (frame_count == 5){
			   flags = 1;
			   length = 2;
		 	   MOb_buffer[9].buffer[0] = *(Parameter2_Message+36); //chk
			   MOb_buffer[9].buffer[1] = *(Parameter2_Message+37); //NULL
			   
			   frame_count = 0;
			   
			   timer_constant = TIMER_CONSTANT;
			   }
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ 
		 	if (frame_count == 0){
			   flags = 2; // frame 1
			   length = 8;
		 	   // message_length
			   MOb_buffer[9].buffer[0] = ((Parameter3.length & 0xFF00) >> 8); 
		 	   MOb_buffer[9].buffer[1] = (Parameter3.length & 0x00FF);
		 	   // message CRC
			   MOb_buffer[9].buffer[2] = ((Parameter3.CRC & 0xFF00) >> 8); 
		 	   MOb_buffer[9].buffer[3] = (Parameter3.CRC & 0x00FF);
		 	   // return code
			   MOb_buffer[9].buffer[4] = *(Parameter3_Message+0);   //0x00
			   // OID for descriptor
			   MOb_buffer[9].buffer[5] = MOb_buffer[MOB_index].buffer[1]; //0x03
			   MOb_buffer[9].buffer[6] = MOb_buffer[MOB_index].buffer[2]; //0x01
			   // length of descriptor
		 	   MOb_buffer[9].buffer[7] = *(Parameter3_Message+3);   //54
			   frame_count = 1;
			   
			   timer_constant = FRAME_TIMER_CONSTANT;
			   mob_temp = MOB_index;
			   
			   }
			else if (frame_count == 1){
			   flags = 0;
			   length = 8;
		 	   // version
			   MOb_buffer[9].buffer[0] = *(Parameter3_Message+4); //0x00
			   // data type
			   MOb_buffer[9].buffer[1] = *(Parameter3_Message+5); //INT16_PARAM_TYPE
		 	   // size of data field
			   MOb_buffer[9].buffer[2] = *(Parameter3_Message+6); //INT16_PARAM_SIZE
			   // read/write access
		 	   MOb_buffer[9].buffer[3] = *(Parameter3_Message+7); //ACCESS_READWRITE
		 	   // precision of numbers displayed
			   MOb_buffer[9].buffer[4] = *(Parameter3_Message+8); //0x00
		 	   // widget type
			   MOb_buffer[9].buffer[5] = *(Parameter3_Message+9); //WIDGET_COMBO
			   // name length
			   MOb_buffer[9].buffer[6] = *(Parameter3_Message+10); //5
			   // name (first character)
			   MOb_buffer[9].buffer[7] = *(Parameter3_Message+11); //chA
			   frame_count = 2;
			   
			   timer_constant = FRAME_TIMER_CONSTANT;
			   mob_temp = MOB_index;
			   
			   }
		    else if (frame_count == 2){
			   flags = 0;
			   length = 8;
		 	   MOb_buffer[9].buffer[0] = *(Parameter3_Message+12); //chE
			   MOb_buffer[9].buffer[1] = *(Parameter3_Message+13); //chS
			   MOb_buffer[9].buffer[2] = *(Parameter3_Message+14); //NO1
			   MOb_buffer[9].buffer[3] = *(Parameter3_Message+15); //SPACE
		 	   MOb_buffer[9].buffer[4] = *(Parameter3_Message+16); //chO
		 	   MOb_buffer[9].buffer[5] = *(Parameter3_Message+17); //chu
		 	   MOb_buffer[9].buffer[6] = *(Parameter3_Message+18); //cht
		 	   MOb_buffer[9].buffer[7] = *(Parameter3_Message+19); //chp
		 	   mob_temp = MOB_index;
			   
			   frame_count = 3;
			   
			   timer_constant = FRAME_TIMER_CONSTANT;
			   
			   }
			
			else if (frame_count == 3){
			   flags = 0;
			   length = 8;
		 	   MOb_buffer[9].buffer[0] = *(Parameter3_Message+20); //chu
		 	   MOb_buffer[9].buffer[1] = *(Parameter3_Message+21); //cht
		 	   MOb_buffer[9].buffer[2] = *(Parameter3_Message+22); //NULL
		 	   // constraint type
			   MOb_buffer[9].buffer[3] = *(Parameter3_Message+23); //CHOICE_CONSTRAINT
		 	   // constraint length
			   MOb_buffer[9].buffer[4] = *(Parameter3_Message+24); //33
		 	   // 4 choices
			   MOb_buffer[9].buffer[5] = *(Parameter3_Message+25); //4
		 	   // first choice
			   MOb_buffer[9].buffer[6] = *(Parameter3_Message+26); //0x00
		 	   MOb_buffer[9].buffer[7] = *(Parameter3_Message+27); //0x00
			   frame_count = 4;
			   
			   timer_constant = FRAME_TIMER_CONSTANT;
			   mob_temp = MOB_index;
			   
			   }
		    else if (frame_count == 4){
			   flags = 0;
			   length = 8;
			   // length  = 5
			   MOb_buffer[9].buffer[0] = *(Parameter3_Message+28); //5
		 	   // AES1
			   MOb_buffer[9].buffer[1] = *(Parameter3_Message+29); //chA
		 	   MOb_buffer[9].buffer[2] = *(Parameter3_Message+30); //chE
			   MOb_buffer[9].buffer[3] = *(Parameter3_Message+31); //chS
			   MOb_buffer[9].buffer[4] = *(Parameter3_Message+32); //NO1
			   MOb_buffer[9].buffer[5] = *(Parameter3_Message+33); //NULL
			   //second choice
			   MOb_buffer[9].buffer[6] = *(Parameter3_Message+34); //0x00
			   MOb_buffer[9].buffer[7] = *(Parameter3_Message+35); //0x01
			   frame_count = 5;
			   
			   timer_constant = FRAME_TIMER_CONSTANT;
			   mob_temp = MOB_index;
			   
			   }
		    else if (frame_count == 5){
			   flags = 0;
			   length = 8;
		 	   //length
			   MOb_buffer[9].buffer[0] = *(Parameter3_Message+36); //5
			   //AES2
			   MOb_buffer[9].buffer[1] = *(Parameter3_Message+37); //chA
			   MOb_buffer[9].buffer[2] = *(Parameter3_Message+38); //chE
			   MOb_buffer[9].buffer[3] = *(Parameter3_Message+39); //chS
			   MOb_buffer[9].buffer[4] = *(Parameter3_Message+40); //NO2
			   MOb_buffer[9].buffer[5] = *(Parameter3_Message+41); //NULL
			   //third choice
			   MOb_buffer[9].buffer[6] = *(Parameter3_Message+42); //0x00
			   MOb_buffer[9].buffer[7] = *(Parameter3_Message+43); //0x02
			   
			   frame_count = 6;
			   
			   timer_constant = FRAME_TIMER_CONSTANT;
			   mob_temp = MOB_index;
			   }
			
			else if (frame_count == 6){
			   flags = 0;
			   length = 8;
		 	   //length
			   MOb_buffer[9].buffer[0] = *(Parameter3_Message+44); //5
			   //REF1
			   MOb_buffer[9].buffer[1] = *(Parameter3_Message+45); //chR
			   MOb_buffer[9].buffer[2] = *(Parameter3_Message+46); //che
			   MOb_buffer[9].buffer[3] = *(Parameter3_Message+47); //chf
			   MOb_buffer[9].buffer[4] = *(Parameter3_Message+48); //NO1
			   MOb_buffer[9].buffer[5] = *(Parameter3_Message+49); //NULL
			   //fourth choice
			   MOb_buffer[9].buffer[6] = *(Parameter3_Message+50); //0x00
			   MOb_buffer[9].buffer[7] = *(Parameter3_Message+51); //0x03
			   
			   frame_count = 7;
			   
			   timer_constant = FRAME_TIMER_CONSTANT;
			   mob_temp = MOB_index;
			   }
			
			else if (frame_count == 7){
			   flags = 1;
			   length = 6;
		 	   //length
			   MOb_buffer[9].buffer[0] = *(Parameter3_Message+52); //5
			   //REF2
			   MOb_buffer[9].buffer[1] = *(Parameter3_Message+53); //chR
			   MOb_buffer[9].buffer[2] = *(Parameter3_Message+54); //che
			   MOb_buffer[9].buffer[3] = *(Parameter3_Message+55); //chf
			   MOb_buffer[9].buffer[4] = *(Parameter3_Message+56); //NO2
			   MOb_buffer[9].buffer[5] = *(Parameter3_Message+57); //NULL
			   
			   frame_count = 0;
			   
			   timer_constant = TIMER_CONSTANT;
			   }
			
			
			}
		
 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ 
		 	if (frame_count == 0){
			   flags = 2; // frame 1
			   length = 8;
		 	   // message_length
			   MOb_buffer[9].buffer[0] = ((Parameter4.length & 0xFF00) >> 8); 
		 	   MOb_buffer[9].buffer[1] = (Parameter4.length & 0x00FF);
		 	   // message CRC
			   MOb_buffer[9].buffer[2] = ((Parameter4.CRC & 0xFF00) >> 8); 
		 	   MOb_buffer[9].buffer[3] = (Parameter4.CRC & 0x00FF);
		 	   // return code
			   MOb_buffer[9].buffer[4] = *(Parameter4_Message+0);   //0x00
			   // OID for descriptor
			   MOb_buffer[9].buffer[5] = MOb_buffer[MOB_index].buffer[1]; //0x03
			   MOb_buffer[9].buffer[6] = MOb_buffer[MOB_index].buffer[2]; //0x01
			   // length of descriptor
		 	   MOb_buffer[9].buffer[7] = *(Parameter4_Message+3);   //47
			   frame_count = 1;
			   
			   timer_constant = FRAME_TIMER_CONSTANT;
			   mob_temp = MOB_index;
			   
			   }
			else if (frame_count == 1){
			   flags = 0;
			   length = 8;
		 	   // version
			   MOb_buffer[9].buffer[0] = *(Parameter4_Message+4); //0x01
			   // data type
			   MOb_buffer[9].buffer[1] = *(Parameter4_Message+5); //INT16U_PARAM_TYPE
		 	   // size of data field
			   MOb_buffer[9].buffer[2] = *(Parameter4_Message+6); //INT16U_PARAM_SIZE
			   // read/write access
		 	   MOb_buffer[9].buffer[3] = *(Parameter4_Message+7); //ACCESS_READWRITE
		 	   // precision of numbers displayed
			   MOb_buffer[9].buffer[4] = *(Parameter4_Message+8); //0x00
		 	   // widget type
			   MOb_buffer[9].buffer[5] = *(Parameter4_Message+9); //WIDGET_NONE
			   // name length
			   MOb_buffer[9].buffer[6] = *(Parameter4_Message+10); //5
			   // name (first character)
			   MOb_buffer[9].buffer[7] = *(Parameter4_Message+11); //chA
			   frame_count = 2;
			   
			   timer_constant = FRAME_TIMER_CONSTANT;
			   mob_temp = MOB_index;
			   
			   }
		    else if (frame_count == 2){
			   flags = 0;
			   length = 8;
		 	   MOb_buffer[9].buffer[0] = *(Parameter4_Message+12); //chE
			   MOb_buffer[9].buffer[1] = *(Parameter4_Message+13); //chS
			   MOb_buffer[9].buffer[2] = *(Parameter4_Message+14); //NO1
			   MOb_buffer[9].buffer[3] = *(Parameter4_Message+15); //SPACE
		 	   MOb_buffer[9].buffer[4] = *(Parameter4_Message+16); //chO
		 	   MOb_buffer[9].buffer[5] = *(Parameter4_Message+17); //chu
		 	   MOb_buffer[9].buffer[6] = *(Parameter4_Message+18); //cht
		 	   MOb_buffer[9].buffer[7] = *(Parameter4_Message+19); //chp
		 	   mob_temp = MOB_index;
			   
			   frame_count = 3;
			   
			   timer_constant = FRAME_TIMER_CONSTANT;
			   
			   }
			
			else if (frame_count == 3){
			   flags = 0;
			   length = 8;
		 	   MOb_buffer[9].buffer[0] = *(Parameter4_Message+20); //chu
		 	   MOb_buffer[9].buffer[1] = *(Parameter4_Message+21); //cht
		 	   MOb_buffer[9].buffer[2] = *(Parameter4_Message+22); //NULL
		 	   // constraint type
			   MOb_buffer[9].buffer[3] = *(Parameter4_Message+23); //CHOICE_CONSTRAINT
		 	   // constraint length
			   MOb_buffer[9].buffer[4] = *(Parameter4_Message+24); //20
		 	   // 2 choices
			   MOb_buffer[9].buffer[5] = *(Parameter4_Message+25); //4
		 	   // first choice
			   MOb_buffer[9].buffer[6] = *(Parameter4_Message+26); //0x00
		 	   MOb_buffer[9].buffer[7] = *(Parameter4_Message+27); //0x00
			   frame_count = 4;
			   
			   timer_constant = FRAME_TIMER_CONSTANT;
			   mob_temp = MOB_index;
			   
			   }
		    else if (frame_count == 4){
			   flags = 0;
			   length = 8;
			   // length  = 5
			   MOb_buffer[9].buffer[0] = *(Parameter4_Message+28); //5
		 	   // AES1
			   MOb_buffer[9].buffer[1] = *(Parameter4_Message+29); //chA
		 	   MOb_buffer[9].buffer[2] = *(Parameter4_Message+30); //chE
			   MOb_buffer[9].buffer[3] = *(Parameter4_Message+31); //chS
			   MOb_buffer[9].buffer[4] = *(Parameter4_Message+32); //NO1
			   MOb_buffer[9].buffer[5] = *(Parameter4_Message+33); //NULL
			   //second choice
			   MOb_buffer[9].buffer[6] = *(Parameter4_Message+34); //0x00
			   MOb_buffer[9].buffer[7] = *(Parameter4_Message+35); //0x01
			   frame_count = 5;
			   
			   timer_constant = FRAME_TIMER_CONSTANT;
			   mob_temp = MOB_index;
			   
			   }
		    else if (frame_count == 5){
			   flags = 0;
			   length = 8;
		 	   //length
			   MOb_buffer[9].buffer[0] = *(Parameter4_Message+36); //5
			   //lock
			   MOb_buffer[9].buffer[1] = *(Parameter4_Message+37); //chA
			   MOb_buffer[9].buffer[2] = *(Parameter4_Message+38); //chE
			   MOb_buffer[9].buffer[3] = *(Parameter4_Message+39); //chS
			   MOb_buffer[9].buffer[4] = *(Parameter4_Message+40); //NO2
			   MOb_buffer[9].buffer[5] = *(Parameter4_Message+41); //NULL
			   //third choice
			   MOb_buffer[9].buffer[6] = *(Parameter4_Message+42); //0x00
			   MOb_buffer[9].buffer[7] = *(Parameter4_Message+43); //0x02
			   
			   frame_count = 6;
			   
			   timer_constant = FRAME_TIMER_CONSTANT;
			   mob_temp = MOB_index;
			   }
			
			else if (frame_count == 6){
			   flags = 0;
			   length = 8;
		 	   //length
			   MOb_buffer[9].buffer[0] = *(Parameter4_Message+44); //5
			   //lock
			   MOb_buffer[9].buffer[1] = *(Parameter4_Message+45); //chR
			   MOb_buffer[9].buffer[2] = *(Parameter4_Message+46); //che
			   MOb_buffer[9].buffer[3] = *(Parameter4_Message+47); //chf
			   MOb_buffer[9].buffer[4] = *(Parameter4_Message+48); //NO1
			   MOb_buffer[9].buffer[5] = *(Parameter4_Message+49); //NULL
			   //fourth choice
			   MOb_buffer[9].buffer[6] = *(Parameter4_Message+50); //0x00
			   MOb_buffer[9].buffer[7] = *(Parameter4_Message+51); //0x03
			   
			   frame_count = 7;
			   
			   timer_constant = FRAME_TIMER_CONSTANT;
			   mob_temp = MOB_index;
			   }
			
			else if (frame_count == 7){
			   flags = 1;
			   length = 6;
		 	   //length
			   MOb_buffer[9].buffer[0] = *(Parameter4_Message+52); //5
			   //lock
			   MOb_buffer[9].buffer[1] = *(Parameter4_Message+53); //chR
			   MOb_buffer[9].buffer[2] = *(Parameter4_Message+54); //che
			   MOb_buffer[9].buffer[3] = *(Parameter4_Message+55); //chf
			   MOb_buffer[9].buffer[4] = *(Parameter4_Message+56); //NO2
			   MOb_buffer[9].buffer[5] = *(Parameter4_Message+57); //NULL
			   
			   frame_count = 0;
			   
			   timer_constant = TIMER_CONSTANT;
			   }
			
			
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){ 
		 	if (frame_count == 0){
			   flags = 2; // frame 1
			   length = 8;
		 	   // message_length
			   MOb_buffer[9].buffer[0] = ((Parameter5.length & 0xFF00) >> 8); 
		 	   MOb_buffer[9].buffer[1] = (Parameter5.length & 0x00FF);
		 	   // message CRC
			   MOb_buffer[9].buffer[2] = ((Parameter5.CRC & 0xFF00) >> 8); 
		 	   MOb_buffer[9].buffer[3] = (Parameter5.CRC & 0x00FF);
		 	   // return code
			   MOb_buffer[9].buffer[4] = *(Parameter5_Message+0);   //0x00
			   // OID for descriptor
			   MOb_buffer[9].buffer[5] = MOb_buffer[MOB_index].buffer[1]; //0x01
			   MOb_buffer[9].buffer[6] = MOb_buffer[MOB_index].buffer[2]; //0x02
			   // length of descriptor
		 	   MOb_buffer[9].buffer[7] = *(Parameter5_Message+3);   //13
			   frame_count = 1;
			   
			   timer_constant = FRAME_TIMER_CONSTANT;
			   mob_temp = MOB_index;
			   
			   }
			else if (frame_count == 1){
			   flags = 0;
			   length = 8;
		 	   // version
			   MOb_buffer[9].buffer[0] = *(Parameter5_Message+4); //0x01
			   // data type
			   MOb_buffer[9].buffer[1] = *(Parameter5_Message+5); //INT16U_PARAM_TYPE
		 	   // size of data field
			   MOb_buffer[9].buffer[2] = *(Parameter5_Message+6); //INT16U_PARAM_SIZE
			   // read/write access
		 	   MOb_buffer[9].buffer[3] = *(Parameter5_Message+7); //ACCESS_READONLY
		 	   // precision of numbers displayed
			   MOb_buffer[9].buffer[4] = *(Parameter5_Message+8); //0x00
		 	   // widget type
			   MOb_buffer[9].buffer[5] = *(Parameter5_Message+9); //WIDGET_NONE
			   // name length
			   MOb_buffer[9].buffer[6] = *(Parameter5_Message+10); //5
			   // name (first character)
			   MOb_buffer[9].buffer[7] = *(Parameter5_Message+11); //chE
			   frame_count = 2;
			   
			   timer_constant = FRAME_TIMER_CONSTANT;
			   mob_temp = MOB_index;
			   
			   }
		    else if (frame_count == 2){
			   flags = 0;
			   length = 8;
		 	   MOb_buffer[9].buffer[0] = *(Parameter5_Message+12); //chQ
			   MOb_buffer[9].buffer[1] = *(Parameter5_Message+13); //NO1
		 	   MOb_buffer[9].buffer[2] = *(Parameter5_Message+14); //NULL
		 	   // constraint type
			   MOb_buffer[9].buffer[3] = *(Parameter5_Message+15); //CHOICE_CONSTRAINT
		 	   // constraint length
			   MOb_buffer[9].buffer[4] = *(Parameter5_Message+16); //20
		 	   // 2 choices
			   MOb_buffer[9].buffer[5] = *(Parameter5_Message+17); //2
		 	   // first choice
			   MOb_buffer[9].buffer[6] = *(Parameter5_Message+18); //0x00
		 	   MOb_buffer[9].buffer[7] = *(Parameter5_Message+19); //0x00
			   mob_temp = MOB_index;
			   
			   frame_count = 3;
			   
			   timer_constant = FRAME_TIMER_CONSTANT;
			   
			   }
			
			else if (frame_count == 3){
			   flags = 0;
			   length = 8;
		 	   // length  = 5
			   MOb_buffer[9].buffer[0] = *(Parameter5_Message+20); //9
		 	   // disabled
			   MOb_buffer[9].buffer[1] = *(Parameter5_Message+21); //chD
		 	   MOb_buffer[9].buffer[2] = *(Parameter5_Message+22); //chi
			   MOb_buffer[9].buffer[3] = *(Parameter5_Message+23); //chs
			   MOb_buffer[9].buffer[4] = *(Parameter5_Message+24); //cha
			   MOb_buffer[9].buffer[5] = *(Parameter5_Message+25); //chb
			   MOb_buffer[9].buffer[6] = *(Parameter5_Message+26); //chl
			   MOb_buffer[9].buffer[7] = *(Parameter5_Message+27); //che
			   frame_count = 4;
			   
			   timer_constant = FRAME_TIMER_CONSTANT;
			   mob_temp = MOB_index;
			   
			   }
		    else if (frame_count == 4){
			   flags = 0;
			   length = 8;
			   MOb_buffer[9].buffer[0] = *(Parameter5_Message+28); //chd
			   MOb_buffer[9].buffer[1] = *(Parameter5_Message+29); //NULL
		 	   // second choice
			   MOb_buffer[9].buffer[2] = *(Parameter5_Message+30); //0x00
		 	   MOb_buffer[9].buffer[3] = *(Parameter5_Message+31); //0x01
			   //length
			   MOb_buffer[9].buffer[4] = *(Parameter5_Message+32); //10
			   //enabled
			   MOb_buffer[9].buffer[5] = *(Parameter5_Message+33); //chE
			   MOb_buffer[9].buffer[6] = *(Parameter5_Message+34); //chn
			   MOb_buffer[9].buffer[7] = *(Parameter5_Message+35); //cha
			   frame_count = 5;
			   
			   timer_constant = FRAME_TIMER_CONSTANT;
			   mob_temp = MOB_index;
			   
			   }
		    else if (frame_count == 5){
			   flags = 1;
			   length = 5;
		 	   MOb_buffer[9].buffer[0] = *(Parameter5_Message+36); //chb
			   MOb_buffer[9].buffer[1] = *(Parameter5_Message+37); //chl
			   MOb_buffer[9].buffer[2] = *(Parameter5_Message+38); //che
			   MOb_buffer[9].buffer[3] = *(Parameter5_Message+39); //chd
			   MOb_buffer[9].buffer[4] = *(Parameter5_Message+40); //NULL
			   
			   frame_count = 0;
			   
			   timer_constant = TIMER_CONSTANT;
			   }
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){ 
		 	if (frame_count == 0){
			   flags = 2; // frame 1
			   length = 8;
		 	   // message_length
			   MOb_buffer[9].buffer[0] = ((Parameter6.length & 0xFF00) >> 8); 
		 	   MOb_buffer[9].buffer[1] = (Parameter6.length & 0x00FF);
		 	   // message CRC
			   MOb_buffer[9].buffer[2] = ((Parameter6.CRC & 0xFF00) >> 8); 
		 	   MOb_buffer[9].buffer[3] = (Parameter6.CRC & 0x00FF);
		 	   // return code
			   MOb_buffer[9].buffer[4] = *(Parameter6_Message+0);   //0x00
			   // OID for descriptor
			   MOb_buffer[9].buffer[5] = MOb_buffer[MOB_index].buffer[1]; //0x01
			   MOb_buffer[9].buffer[6] = MOb_buffer[MOB_index].buffer[2]; //0x02
			   // length of descriptor
		 	   MOb_buffer[9].buffer[7] = *(Parameter6_Message+3);   //13
			   frame_count = 1;
			   
			   timer_constant = FRAME_TIMER_CONSTANT;
			   mob_temp = MOB_index;
			   
			   }
			else if (frame_count == 1){
			   flags = 0;
			   length = 8;
		 	   // version
			   MOb_buffer[9].buffer[0] = *(Parameter6_Message+4); //0x01
			   // data type
			   MOb_buffer[9].buffer[1] = *(Parameter6_Message+5); //INT16U_PARAM_TYPE
		 	   // size of data field
			   MOb_buffer[9].buffer[2] = *(Parameter6_Message+6); //INT16U_PARAM_SIZE
			   // read/write access
		 	   MOb_buffer[9].buffer[3] = *(Parameter6_Message+7); //ACCESS_READONLY
		 	   // precision of numbers displayed
			   MOb_buffer[9].buffer[4] = *(Parameter6_Message+8); //0x00
		 	   // widget type
			   MOb_buffer[9].buffer[5] = *(Parameter6_Message+9); //WIDGET_NONE
			   // name length
			   MOb_buffer[9].buffer[6] = *(Parameter6_Message+10); //5
			   // name (first character)
			   MOb_buffer[9].buffer[7] = *(Parameter6_Message+11); //chE
			   frame_count = 2;
			   
			   timer_constant = FRAME_TIMER_CONSTANT;
			   mob_temp = MOB_index;
			   
			   }
		    else if (frame_count == 2){
			   flags = 0;
			   length = 8;
		 	   MOb_buffer[9].buffer[0] = *(Parameter6_Message+12); //chQ
			   MOb_buffer[9].buffer[1] = *(Parameter6_Message+13); //NO2
		 	   MOb_buffer[9].buffer[2] = *(Parameter6_Message+14); //NULL
		 	   // constraint type
			   MOb_buffer[9].buffer[3] = *(Parameter6_Message+15); //CHOICE_CONSTRAINT
		 	   // constraint length
			   MOb_buffer[9].buffer[4] = *(Parameter6_Message+16); //20
		 	   // 2 choices
			   MOb_buffer[9].buffer[5] = *(Parameter6_Message+17); //2
		 	   // first choice
			   MOb_buffer[9].buffer[6] = *(Parameter6_Message+18); //0x00
		 	   MOb_buffer[9].buffer[7] = *(Parameter6_Message+19); //0x00
			   mob_temp = MOB_index;
			   
			   frame_count = 3;
			   
			   timer_constant = FRAME_TIMER_CONSTANT;
			   
			   }
			
			else if (frame_count == 3){
			   flags = 0;
			   length = 8;
		 	   // length  = 5
			   MOb_buffer[9].buffer[0] = *(Parameter6_Message+20); //9
		 	   // disabled
			   MOb_buffer[9].buffer[1] = *(Parameter6_Message+21); //chD
		 	   MOb_buffer[9].buffer[2] = *(Parameter6_Message+22); //chi
			   MOb_buffer[9].buffer[3] = *(Parameter6_Message+23); //chs
			   MOb_buffer[9].buffer[4] = *(Parameter6_Message+24); //cha
			   MOb_buffer[9].buffer[5] = *(Parameter6_Message+25); //chb
			   MOb_buffer[9].buffer[6] = *(Parameter6_Message+26); //chl
			   MOb_buffer[9].buffer[7] = *(Parameter6_Message+27); //che
			   frame_count = 4;
			   
			   timer_constant = FRAME_TIMER_CONSTANT;
			   mob_temp = MOB_index;
			   
			   }
		    else if (frame_count == 4){
			   flags = 0;
			   length = 8;
			   MOb_buffer[9].buffer[0] = *(Parameter6_Message+28); //chd
			   MOb_buffer[9].buffer[1] = *(Parameter6_Message+29); //NULL
		 	   // second choice
			   MOb_buffer[9].buffer[2] = *(Parameter6_Message+30); //0x00
		 	   MOb_buffer[9].buffer[3] = *(Parameter6_Message+31); //0x01
			   //length
			   MOb_buffer[9].buffer[4] = *(Parameter6_Message+32); //10
			   //enabled
			   MOb_buffer[9].buffer[5] = *(Parameter6_Message+33); //chE
			   MOb_buffer[9].buffer[6] = *(Parameter6_Message+34); //chn
			   MOb_buffer[9].buffer[7] = *(Parameter6_Message+35); //cha
			   frame_count = 5;
			   
			   timer_constant = FRAME_TIMER_CONSTANT;
			   mob_temp = MOB_index;
			   
			   }
		    else if (frame_count == 5){
			   flags = 1;
			   length = 5;
		 	   MOb_buffer[9].buffer[0] = *(Parameter6_Message+36); //chb
			   MOb_buffer[9].buffer[1] = *(Parameter6_Message+37); //chl
			   MOb_buffer[9].buffer[2] = *(Parameter6_Message+38); //che
			   MOb_buffer[9].buffer[3] = *(Parameter6_Message+39); //chd
			   MOb_buffer[9].buffer[4] = *(Parameter6_Message+40); //NULL
			   
			   frame_count = 0;
			   
			   timer_constant = TIMER_CONSTANT;
			   }
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){ 
		 	if (frame_count == 0){
			   flags = 2; // frame 1
			   length = 8;
		 	   // message_length
			   MOb_buffer[9].buffer[0] = ((ParameterProduct.length & 0xFF00) >> 8); 
		 	   MOb_buffer[9].buffer[1] = (ParameterProduct.length & 0x00FF);
		 	   // message CRC
			   MOb_buffer[9].buffer[2] = ((ParameterProduct.CRC & 0xFF00) >> 8); 
		 	   MOb_buffer[9].buffer[3] = (ParameterProduct.CRC & 0x00FF);
		 	   // return code
			   MOb_buffer[9].buffer[4] = *(ParameterProduct_Message+0);   //0x00
			   // OID for descriptor
			   MOb_buffer[9].buffer[5] = MOb_buffer[MOB_index].buffer[1]; //0x01
			   MOb_buffer[9].buffer[6] = MOb_buffer[MOB_index].buffer[2]; //0x05
			   // length of descriptor
		 	   MOb_buffer[9].buffer[7] = *(ParameterProduct_Message+3);   //27
			   frame_count = 1;
			   
			   timer_constant = FRAME_TIMER_CONSTANT;
			   mob_temp = MOB_index;
			   
			   }
			else if (frame_count == 1){
			   flags = 0;
			   length = 8;
		 	   // version
			   MOb_buffer[9].buffer[0] = *(ParameterProduct_Message+4); //0x01
			   // data type
			   MOb_buffer[9].buffer[1] = *(ParameterProduct_Message+5); //INT16_PARAM_TYPE
		 	   // size of data field
			   MOb_buffer[9].buffer[2] = *(ParameterProduct_Message+6); //INT16_PARAM_SIZE
			   // read/write access
		 	   MOb_buffer[9].buffer[3] = *(ParameterProduct_Message+7); //ACCESS_READONLY
		 	   // precision of numbers displayed
			   MOb_buffer[9].buffer[4] = *(ParameterProduct_Message+8); //0x00
		 	   // widget type
			   MOb_buffer[9].buffer[5] = *(ParameterProduct_Message+9); //WIDGET_NONE
			   // name length
			   MOb_buffer[9].buffer[6] = *(ParameterProduct_Message+10); //8
			   // name (first character)
			   MOb_buffer[9].buffer[7] = *(ParameterProduct_Message+11); //chP
			   frame_count = 2;
			   
			   timer_constant = FRAME_TIMER_CONSTANT;
			   mob_temp = MOB_index;
			   
			   }
		    else if (frame_count == 2){
			   flags = 0;
			   length = 8;
		 	   MOb_buffer[9].buffer[0] = *(ParameterProduct_Message+12); //chr
			   MOb_buffer[9].buffer[1] = *(ParameterProduct_Message+13); //cho
			   MOb_buffer[9].buffer[2] = *(ParameterProduct_Message+14); //chd
		 	   MOb_buffer[9].buffer[3] = *(ParameterProduct_Message+15); //chu
		 	   MOb_buffer[9].buffer[4] = *(ParameterProduct_Message+16); //chc
		 	   MOb_buffer[9].buffer[5] = *(ParameterProduct_Message+17); //cht
			   // constraint type
			   MOb_buffer[9].buffer[6] = *(ParameterProduct_Message+18); //CHOICE_CONSTRAINT
		 	   // constraint length
			   MOb_buffer[9].buffer[7] = *(ParameterProduct_Message+19); //11
			   frame_count = 3;
			   
			   timer_constant = FRAME_TIMER_CONSTANT;
			   mob_temp = MOB_index;
			   }
			 else if (frame_count == 3){
			   flags = 0;
			   length = 8;
		 	   
			   MOb_buffer[9].buffer[0] = *(ParameterProduct_Message+20); //1
			   //first choice
			   MOb_buffer[9].buffer[0] = *(ParameterProduct_Message+21); //0x00
			   MOb_buffer[9].buffer[1] = *(ParameterProduct_Message+22); //0x00
			   
			   MOb_buffer[9].buffer[2] = *(ParameterProduct_Message+23); //7
			   
			   MOb_buffer[9].buffer[3] = *(ParameterProduct_Message+24); //chD
		 	   MOb_buffer[9].buffer[4] = *(ParameterProduct_Message+25); //NO6
		 	   MOb_buffer[9].buffer[5] = *(ParameterProduct_Message+26); //NO2
		 	   MOb_buffer[9].buffer[6] = *(ParameterProduct_Message+27); //NO0
			   frame_count = 4;
			   
			   timer_constant = FRAME_TIMER_CONSTANT;
			   mob_temp = MOB_index;
			   }
			
			else if (frame_count == 4){
			   flags = 1;
			   length = 3;
		 	   
			   MOb_buffer[9].buffer[7] = *(ParameterProduct_Message+28); //NO1
			   MOb_buffer[9].buffer[0] = *(ParameterProduct_Message+29); //chA
			   MOb_buffer[9].buffer[1] = *(ParameterProduct_Message+30); //NULL
			     
			   frame_count = 0;
			   
			   timer_constant = TIMER_CONSTANT;
			   
			   }
			}
		 
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){ 
		 	if (frame_count == 0){
			   flags = 2; // frame 1
			   length = 8;
		 	   // message_length
			   MOb_buffer[9].buffer[0] = ((ParameterManu.length & 0xFF00) >> 8); 
		 	   MOb_buffer[9].buffer[1] = (ParameterManu.length & 0x00FF);
		 	   // message CRC
			   MOb_buffer[9].buffer[2] = ((ParameterManu.CRC & 0xFF00) >> 8); 
		 	   MOb_buffer[9].buffer[3] = (ParameterManu.CRC & 0x00FF);
		 	   // return code
			   MOb_buffer[9].buffer[4] = *(ParameterManu_Message+0);   //0x00
			   // OID for descriptor
			   MOb_buffer[9].buffer[5] = MOb_buffer[MOB_index].buffer[1]; //0x01
			   MOb_buffer[9].buffer[6] = MOb_buffer[MOB_index].buffer[2]; //0x06
			   // length of descriptor
		 	   MOb_buffer[9].buffer[7] = *(ParameterManu_Message+3);   //42
			   frame_count = 1;
			   
			   timer_constant = FRAME_TIMER_CONSTANT;
			   mob_temp = MOB_index;
			   
			   }
			else if (frame_count == 1){
			   flags = 0;
			   length = 8;
		 	   // version
			   MOb_buffer[9].buffer[0] = *(ParameterManu_Message+4); //0x01
			   // data type
			   MOb_buffer[9].buffer[1] = *(ParameterManu_Message+5); //INT16_PARAM_TYPE
		 	   // size of data field
			   MOb_buffer[9].buffer[2] = *(ParameterManu_Message+6); //INT16_PARAM_SIZE
			   // read/write access
		 	   MOb_buffer[9].buffer[3] = *(ParameterManu_Message+7); //ACCESS_READONLY
		 	   // precision of numbers displayed
			   MOb_buffer[9].buffer[4] = *(ParameterManu_Message+8); //0x00
		 	   // widget type
			   MOb_buffer[9].buffer[5] = *(ParameterManu_Message+9); //WIDGET_NONE
			   // name length
			   MOb_buffer[9].buffer[6] = *(ParameterManu_Message+10); //8
			   // name (first character)
			   MOb_buffer[9].buffer[7] = *(ParameterManu_Message+11); //chM
			   frame_count = 2;
			   
			   timer_constant = FRAME_TIMER_CONSTANT;
			   mob_temp = MOB_index;
			   
			   }
		    else if (frame_count == 2){
			   flags = 0;
			   length = 8;
		 	   MOb_buffer[9].buffer[0] = *(ParameterManu_Message+12); //cha
			   MOb_buffer[9].buffer[1] = *(ParameterManu_Message+13); //chn
			   MOb_buffer[9].buffer[2] = *(ParameterManu_Message+14); //chu
		 	   MOb_buffer[9].buffer[3] = *(ParameterManu_Message+15); //chf
		 	   MOb_buffer[9].buffer[4] = *(ParameterManu_Message+16); //cha
		 	   MOb_buffer[9].buffer[5] = *(ParameterManu_Message+17); //chc
			   MOb_buffer[9].buffer[6] = *(ParameterManu_Message+18); //cht
			   MOb_buffer[9].buffer[7] = *(ParameterManu_Message+19); //chu
			   frame_count = 3;
			   
			   timer_constant = FRAME_TIMER_CONSTANT;
			   mob_temp = MOB_index;
			   }
			   
			 else if (frame_count == 3){
			   flags = 0;
			   length = 8;
		 	   MOb_buffer[9].buffer[0] = *(ParameterManu_Message+20); //chr
			   MOb_buffer[9].buffer[1] = *(ParameterManu_Message+21); //che
			   MOb_buffer[9].buffer[2] = *(ParameterManu_Message+22); //chr
			   MOb_buffer[9].buffer[3] = *(ParameterManu_Message+23); //NULL
			   // constraint type
			   MOb_buffer[9].buffer[4] = *(ParameterManu_Message+24); //CHOICE_CONSTRAINT
		 	   // constraint length
			   MOb_buffer[9].buffer[5] = *(ParameterManu_Message+25); //21
			   
			   MOb_buffer[9].buffer[6] = *(ParameterManu_Message+26); //1
			   
			   MOb_buffer[9].buffer[7] = *(ParameterManu_Message+27); //0x00
			   frame_count = 4;
			   
			   timer_constant = FRAME_TIMER_CONSTANT;
			   mob_temp = MOB_index;
			   }
			
			else if (frame_count == 4){
			   flags = 0;
			   length = 8;
		 	   MOb_buffer[9].buffer[0] = *(ParameterManu_Message+28); //0x00
			   
			   MOb_buffer[9].buffer[1] = *(ParameterManu_Message+29); //17
			   
			   MOb_buffer[9].buffer[2] = *(ParameterManu_Message+30); //chW
			   MOb_buffer[9].buffer[3] = *(ParameterManu_Message+31); //cha
			   MOb_buffer[9].buffer[4] = *(ParameterManu_Message+32); //chr
			   MOb_buffer[9].buffer[5] = *(ParameterManu_Message+33); //chd
			   MOb_buffer[9].buffer[6] = *(ParameterManu_Message+34); //DASH
			   MOb_buffer[9].buffer[7] = *(ParameterManu_Message+35); //chB

			   frame_count = 3;
			   
			   timer_constant = FRAME_TIMER_CONSTANT;
			   mob_temp = MOB_index;
			   }
			  
		   else if (frame_count == 4){
			   flags = 1;
			   length = 4;
		 	   
   			   MOb_buffer[9].buffer[1] = *(ParameterManu_Message+36); //che
			   MOb_buffer[9].buffer[2] = *(ParameterManu_Message+37); //chc
			   MOb_buffer[9].buffer[1] = *(ParameterManu_Message+38); //chk
			   MOb_buffer[9].buffer[2] = *(ParameterManu_Message+39); //NULL

			   frame_count = 0;
			   
			   timer_constant = TIMER_CONSTANT;
			   
			   }
			}

		 
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){ 
		 	if (frame_count == 0){
			   flags = 2; // frame 1
			   length = 8;
		 	   // message_length
			   MOb_buffer[9].buffer[0] = ((ParameterBoard.length & 0xFF00) >> 8); 
		 	   MOb_buffer[9].buffer[1] = (ParameterBoard.length & 0x00FF);
		 	   // message CRC
			   MOb_buffer[9].buffer[2] = ((ParameterBoard.CRC & 0xFF00) >> 8); 
		 	   MOb_buffer[9].buffer[3] = (ParameterBoard.CRC & 0x00FF);
		 	   // return code
			   MOb_buffer[9].buffer[4] = *(ParameterBoard_Message+0);   //0x00
			   // OID for descriptor
			   MOb_buffer[9].buffer[5] = MOb_buffer[MOB_index].buffer[1]; //0x01
			   MOb_buffer[9].buffer[6] = MOb_buffer[MOB_index].buffer[2]; //0x07
			   // length of descriptor
		 	   MOb_buffer[9].buffer[7] = *(ParameterBoard_Message+3);   //28
			   frame_count = 1;
			   
			   timer_constant = FRAME_TIMER_CONSTANT;
			   mob_temp = MOB_index;
			   
			   }
			else if (frame_count == 1){
			   flags = 0;
			   length = 8;
		 	   // version
			   MOb_buffer[9].buffer[0] = *(ParameterBoard_Message+4); //0x01
			   // data type
			   MOb_buffer[9].buffer[1] = *(ParameterBoard_Message+5); //INT16_PARAM_TYPE
		 	   // size of data field
			   MOb_buffer[9].buffer[2] = *(ParameterBoard_Message+6); //INT16_PARAM_SIZE
			   // read/write access
		 	   MOb_buffer[9].buffer[3] = *(ParameterBoard_Message+7); //ACCESS_READONLY
		 	   // precision of numbers displayed
			   MOb_buffer[9].buffer[4] = *(ParameterBoard_Message+8); //0x00
		 	   // widget type
			   MOb_buffer[9].buffer[5] = *(ParameterBoard_Message+9); //WIDGET_NONE
			   // name length
			   MOb_buffer[9].buffer[6] = *(ParameterBoard_Message+10); //8
			   // name (first character)
			   MOb_buffer[9].buffer[7] = *(ParameterBoard_Message+11); //chB
			   frame_count = 2;
			   
			   timer_constant = FRAME_TIMER_CONSTANT;
			   mob_temp = MOB_index;
			   
			   }
		    else if (frame_count == 2){
			   flags = 1;
			   length = 8;
		 	   MOb_buffer[9].buffer[0] = *(ParameterBoard_Message+12); //cho
			   MOb_buffer[9].buffer[1] = *(ParameterBoard_Message+13); //cha
			   MOb_buffer[9].buffer[2] = *(ParameterBoard_Message+14); //chr
		 	   MOb_buffer[9].buffer[3] = *(ParameterBoard_Message+15); //chd
		 	   MOb_buffer[9].buffer[4] = *(ParameterBoard_Message+16); //SPACE
		 	   MOb_buffer[9].buffer[5] = *(ParameterBoard_Message+17); //chR
			   MOb_buffer[9].buffer[6] = *(ParameterBoard_Message+18); //che
			   MOb_buffer[9].buffer[7] = *(ParameterBoard_Message+19); //chv
			   frame_count = 3;
			   
			   timer_constant = FRAME_TIMER_CONSTANT;
			   mob_temp = MOB_index;
			   }
			   
			 else if (frame_count == 3){
			   MOb_buffer[9].buffer[0] = *(ParameterBoard_Message+20); //NULL
			   // constraint type
			   MOb_buffer[9].buffer[1] = *(ParameterBoard_Message+21); //CHOICE_CONSTRAINT
		 	   // constraint length
			   MOb_buffer[9].buffer[2] = *(ParameterBoard_Message+22); //10
			   
			   MOb_buffer[9].buffer[3] = *(ParameterBoard_Message+23); //1
			   
			   MOb_buffer[9].buffer[4] = *(ParameterBoard_Message+24); //0x00
		 	   MOb_buffer[9].buffer[5] = *(ParameterBoard_Message+25); //0x00
			   
		 	   MOb_buffer[9].buffer[6] = *(ParameterBoard_Message+26); //6
			   
		 	   MOb_buffer[9].buffer[7] = *(ParameterBoard_Message+27); //chI
			   frame_count = 4;
			   
			   timer_constant = FRAME_TIMER_CONSTANT;
			   mob_temp = MOB_index;
			   }
			
			else if (frame_count == 4){
			   
			   MOb_buffer[9].buffer[0] = *(ParameterBoard_Message+28); //chs
			   MOb_buffer[9].buffer[1] = *(ParameterBoard_Message+29); //chs
			   MOb_buffer[9].buffer[2] = *(ParameterBoard_Message+30); //DOT
			   
			   MOb_buffer[9].buffer[3] = *(ParameterBoard_Message+31); //0x30+BOARD_REVISION
			   
			   MOb_buffer[9].buffer[4] = *(ParameterBoard_Message+32); //NULL
			   frame_count = 0;
			   
			   timer_constant = TIMER_CONSTANT;
			   
			   }
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x08)){ 
		 	if (frame_count == 0){
			   flags = 2; // frame 1
			   length = 8;
		 	   // message_length
			   MOb_buffer[9].buffer[0] = ((ParameterSoftware.length & 0xFF00) >> 8); 
		 	   MOb_buffer[9].buffer[1] = (ParameterSoftware.length & 0x00FF);
		 	   // message CRC
			   MOb_buffer[9].buffer[2] = ((ParameterSoftware.CRC & 0xFF00) >> 8); 
		 	   MOb_buffer[9].buffer[3] = (ParameterSoftware.CRC & 0x00FF);
		 	   // return code
			   MOb_buffer[9].buffer[4] = *(ParameterSoftware_Message+0);   //0x00
			   // OID for descriptor
			   MOb_buffer[9].buffer[5] = MOb_buffer[MOB_index].buffer[1]; //0x01
			   MOb_buffer[9].buffer[6] = MOb_buffer[MOB_index].buffer[2]; //0x05
			   // length of descriptor
		 	   MOb_buffer[9].buffer[7] = *(ParameterSoftware_Message+3);   //17
			   frame_count = 1;
			   
			   timer_constant = FRAME_TIMER_CONSTANT;
			   mob_temp = MOB_index;
			   
			   }
			else if (frame_count == 1){
			   flags = 0;
			   length = 8;
		 	   // version
			   MOb_buffer[9].buffer[0] = *(ParameterSoftware_Message+4); //0x01
			   // data type
			   MOb_buffer[9].buffer[1] = *(ParameterSoftware_Message+5); //STRING_PARAM_TYPE
		 	   // size of data field
			   MOb_buffer[9].buffer[2] = *(ParameterSoftware_Message+6); //STRING_PARAM_SIZE
			   // read/write access
		 	   MOb_buffer[9].buffer[3] = *(ParameterSoftware_Message+7); //ACCESS_READONLY
		 	   // precision of numbers displayed
			   MOb_buffer[9].buffer[4] = *(ParameterSoftware_Message+8); //0x00
		 	   // widget type
			   MOb_buffer[9].buffer[5] = *(ParameterSoftware_Message+9); //WIDGET_NONE
			   // name length
			   MOb_buffer[9].buffer[6] = *(ParameterSoftware_Message+10); //8
			   // name (first character)
			   MOb_buffer[9].buffer[7] = *(ParameterSoftware_Message+11); //chS
			   frame_count = 2;
			   
			   timer_constant = FRAME_TIMER_CONSTANT;
			   mob_temp = MOB_index;
			   
			   }
		    else if (frame_count == 2){
			   flags = 0;
			   length = 8;
		 	   MOb_buffer[9].buffer[0] = *(ParameterSoftware_Message+12); //cho
			   MOb_buffer[9].buffer[1] = *(ParameterSoftware_Message+13); //chf
			   MOb_buffer[9].buffer[2] = *(ParameterSoftware_Message+14); //cht
		 	   MOb_buffer[9].buffer[3] = *(ParameterSoftware_Message+15); //chw
		 	   MOb_buffer[9].buffer[4] = *(ParameterSoftware_Message+16); //cha
		 	   MOb_buffer[9].buffer[5] = *(ParameterSoftware_Message+17); //chr
			   MOb_buffer[9].buffer[6] = *(ParameterSoftware_Message+18); //che
			   MOb_buffer[9].buffer[7] = *(ParameterSoftware_Message+19); //SPACE
			   frame_count = 3;
			   
			   timer_constant = FRAME_TIMER_CONSTANT;
			   mob_temp = MOB_index;
			   }
			   
			 else if (frame_count == 3){
			   flags = 0;
			   length = 8;
		 	   MOb_buffer[9].buffer[0] = *(ParameterSoftware_Message+20); //chR
			   MOb_buffer[9].buffer[1] = *(ParameterSoftware_Message+21); //che
			   MOb_buffer[9].buffer[2] = *(ParameterSoftware_Message+22); //chv
			   MOb_buffer[9].buffer[3] = *(ParameterSoftware_Message+23); //NULL
			   // constraint type
			   MOb_buffer[9].buffer[4] = *(ParameterSoftware_Message+24); //CHOICE_CONSTRAINT
		 	   // constraint length
			   MOb_buffer[9].buffer[5] = *(ParameterSoftware_Message+25); //8
			   
			   MOb_buffer[9].buffer[6] = *(ParameterSoftware_Message+26); //1
			   
			   MOb_buffer[9].buffer[7] = *(ParameterSoftware_Message+27); //0x00
			   frame_count = 4;
			   
			   timer_constant = FRAME_TIMER_CONSTANT;
			   mob_temp = MOB_index;
			   }
			   
		     else if (frame_count == 4){
			   flags = 1;
			   length = 7;
		 	   
			   MOb_buffer[9].buffer[0] = *(ParameterSoftware_Message+28); //0x00
			   
			   MOb_buffer[9].buffer[1] = *(ParameterSoftware_Message+29); //5
			   
			   MOb_buffer[9].buffer[2] = *(ParameterSoftware_Message+30); //NO1
			   MOb_buffer[9].buffer[3] = *(ParameterSoftware_Message+31); //DOT
			   MOb_buffer[9].buffer[4] = *(ParameterSoftware_Message+32); //NO0
			   MOb_buffer[9].buffer[5] = *(ParameterSoftware_Message+33); //0x30+SOFTWARE_REVISON
			   MOb_buffer[9].buffer[6] = *(ParameterSoftware_Message+34); //NULL
			   			   
			   frame_count = 0;
			   
			   timer_constant = TIMER_CONSTANT;
			   
			   }
			}

		 
		 else
		 	 ERROR_LED_ON;
			 
		 break;
/*	case CANMSG_GET_PARAM_NAME:
		 if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){
		 	length = 7;
		 	frame_count = 0;
		 	MOb_buffer[9].buffer[0] = 0x00; // return code
		 	// OID for which the name will be provided
		 	MOb_buffer[9].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x01
			MOb_buffer[9].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x01
			// length including null = 3
		 	MOb_buffer[9].buffer[3] = 0x03; 
		 	// name
		 	MOb_buffer[9].buffer[4] = chL;
		 	MOb_buffer[9].buffer[5] = chK;
		 	// null termination
		 	MOb_buffer[9].buffer[6] = 0x00;
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){
		 	length = 7;
		 	frame_count = 0;
		 	MOb_buffer[9].buffer[0] = 0x00; // return code
		 	// OID for which the name will be provided
		 	MOb_buffer[9].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x01
			MOb_buffer[9].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// length including null = 3
		 	MOb_buffer[9].buffer[3] = 0x03; 
		 	// name
		 	MOb_buffer[9].buffer[4] = chN;
		 	MOb_buffer[9].buffer[5] = chL;
		 	// null termination
		 	MOb_buffer[9].buffer[6] = 0x00;
			}
		 else
		 	 ERROR_LED_ON;
		 break;*/
	case CANMSG_GET_PARAM:
		 message_type_response = (CANMSG_RESPONSE | message_type);
		 if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ 
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[9].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[9].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x01
			MOb_buffer[9].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		 	if (aes1_lock != NO_LOCK){  // AES1
			   MOb_buffer[9].buffer[4] = 0x00;
			   MOb_buffer[9].buffer[5] = 0x01;  // LOCKED
			   }
			else{
			   MOb_buffer[9].buffer[4] = 0x00;
			   MOb_buffer[9].buffer[5] = 0x00;  // NO LOCK
			   }
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[9].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[9].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[9].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		 	if (aes2_lock != NO_LOCK){  // AES2
			   MOb_buffer[9].buffer[4] = 0x00;
			   MOb_buffer[9].buffer[5] = 0x01;  // LOCKED
			   }
			else{
			   MOb_buffer[9].buffer[4] = 0x00;
			   MOb_buffer[9].buffer[5] = 0x00;  // NO LOCK
			   }
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[9].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[9].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[9].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		 	if (select1 == OUTPUT1){  // AES1 SELECTOR
			   MOb_buffer[9].buffer[4] = 0x00;
			   MOb_buffer[9].buffer[5] = 0x00;  // OUTPUT1
			   }
			else if (select1 == OUTPUT2){
			   MOb_buffer[9].buffer[4] = 0x00;
			   MOb_buffer[9].buffer[5] = 0x01;  // OUTPUT2
			   }
			else{  
			   MOb_buffer[9].buffer[4] = 0x00;
			   MOb_buffer[9].buffer[5] = 0x00;  // OUTPUT1
			   }
			
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[9].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[9].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[9].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		 	if (select2 == OUTPUT1){  // AES1 SELECTOR
			   MOb_buffer[9].buffer[4] = 0x00;
			   MOb_buffer[9].buffer[5] = 0x00;  // OUTPUT1
			   }
			else if (select2 == OUTPUT2){
			   MOb_buffer[9].buffer[4] = 0x00;
			   MOb_buffer[9].buffer[5] = 0x01;  // OUTPUT2
			   }
			else{  
			   MOb_buffer[9].buffer[4] = 0x00;
			   MOb_buffer[9].buffer[5] = 0x00;  // OUTPUT1
			   }
			
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[9].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[9].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[9].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		 	if (eq1_active == YES){
		   	   MOb_buffer[9].buffer[4] = 0x00;
			   MOb_buffer[9].buffer[5] = 0x01;  // ENABLED
			   }
			else{
			   MOb_buffer[9].buffer[4] = 0x00;
			   MOb_buffer[9].buffer[5] = 0x00;  // DISABLED
			   }
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[9].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[9].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[9].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		 	if (eq2_active == YES){
		   	   MOb_buffer[9].buffer[4] = 0x00;
			   MOb_buffer[9].buffer[5] = 0x01;  // ENABLED
			   }
			else{
			   MOb_buffer[9].buffer[4] = 0x00;
			   MOb_buffer[9].buffer[5] = 0x00;  // DISABLED
			   }
			}
		 
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){ 
		 	  length = 6;
		 	  frame_count = 0;
		 	  MOb_buffer[9].buffer[0] = 0x00; // return code
		 	  // OID for which the value will be provided
		 	  MOb_buffer[9].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x01
			  MOb_buffer[9].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x05
			  // data field length  = 2
		 	  MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
		 	  // value
		 	  MOb_buffer[9].buffer[4] = 0x00;
			  MOb_buffer[9].buffer[5] = 0x00;  // ENABLED
			

/*		 	if (frame_count == 0){
			   flags = 2; // frame 1
			   length = 8;
		 	   // message_length
			   MOb_buffer[9].buffer[0] = ((ParamProductName.length & 0xFF00) >> 8); 
		 	   MOb_buffer[9].buffer[1] = (ParamProductName.length & 0x00FF);
		 	   // message CRC
			   MOb_buffer[9].buffer[2] = ((ParamProductName.CRC & 0xFF00) >> 8); 
		 	   MOb_buffer[9].buffer[3] = (ParamProductName.CRC & 0x00FF);
		 	   // return code
			   MOb_buffer[9].buffer[4] = *(ParamProductName_Message+0);   //0x00
			   // OID for descriptor
			   MOb_buffer[9].buffer[5] = MOb_buffer[MOB_index].buffer[1]; //0x01
			   MOb_buffer[9].buffer[6] = MOb_buffer[MOB_index].buffer[2]; //0x05
			   // length of descriptor
		 	   MOb_buffer[9].buffer[7] = *(ParamProductName_Message+3);   //STRING_PARAM_SIZE
			   frame_count = 1;
			   
			   timer_constant = FRAME_TIMER_CONSTANT;
			   mob_temp = MOB_index;
			   
			   }
			else if (frame_count == 1){
			   flags = 1;
			   length = 7;
		 	   MOb_buffer[9].buffer[0] = *(ParamProductName_Message+4); //chD
			   MOb_buffer[9].buffer[1] = *(ParamProductName_Message+5); //NO6
		 	   MOb_buffer[9].buffer[2] = *(ParamProductName_Message+6); //NO2
			   MOb_buffer[9].buffer[3] = *(ParamProductName_Message+7); //NO0
		 	   MOb_buffer[9].buffer[4] = *(ParamProductName_Message+8); //NO1
		 	   MOb_buffer[9].buffer[5] = *(ParamProductName_Message+9); //chA
			   MOb_buffer[9].buffer[6] = *(ParamProductName_Message+10); //NULL
			   frame_count = 0;
			   
			   timer_constant = TIMER_CONSTANT;
			   
			   }*/
			}

		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){ 
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[9].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[9].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x01
			MOb_buffer[9].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x06
			// data field length  = 2
		 	MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		 	MOb_buffer[9].buffer[4] = 0x00;
			MOb_buffer[9].buffer[5] = 0x00;  // DISABLED
		 

/*		 	if (frame_count == 0){
			   flags = 2; // frame 1
			   length = 8;
		 	   // message_length
			   MOb_buffer[9].buffer[0] = ((ParamManuName.length & 0xFF00) >> 8); 
		 	   MOb_buffer[9].buffer[1] = (ParamManuName.length & 0x00FF);
		 	   // message CRC
			   MOb_buffer[9].buffer[2] = ((ParamManuName.CRC & 0xFF00) >> 8); 
		 	   MOb_buffer[9].buffer[3] = (ParamManuName.CRC & 0x00FF);
		 	   // return code
			   MOb_buffer[9].buffer[4] = *(ParamManuName_Message+0);   //0x00
			   // OID for descriptor
			   MOb_buffer[9].buffer[5] = MOb_buffer[MOB_index].buffer[1]; //0x01
			   MOb_buffer[9].buffer[6] = MOb_buffer[MOB_index].buffer[2]; //0x06
			   // length of descriptor
		 	   MOb_buffer[9].buffer[7] = *(ParamManuName_Message+3);   //STRING_PARAM_SIZE
			   frame_count = 1;
			   
			   timer_constant = FRAME_TIMER_CONSTANT;
			   mob_temp = MOB_index;
			   
			   }
			else if (frame_count == 1){
			   flags = 1;
			   length = 8;
		 	   MOb_buffer[9].buffer[0] = *(ParamManuName_Message+4); //chW
			   MOb_buffer[9].buffer[1] = *(ParamManuName_Message+5); //cha
			   MOb_buffer[9].buffer[2] = *(ParamManuName_Message+6); //chr
		 	   MOb_buffer[9].buffer[3] = *(ParamManuName_Message+7); //chd
			   MOb_buffer[9].buffer[4] = *(ParamManuName_Message+8); //chB
			   MOb_buffer[9].buffer[5] = *(ParamManuName_Message+9); //che
			   MOb_buffer[9].buffer[6] = *(ParamManuName_Message+10); //chk
			   MOb_buffer[9].buffer[7] = *(ParamManuName_Message+11); //NULL
			   frame_count = 0;
			   
			   timer_constant = TIMER_CONSTANT;
			   
			   }*/
			}

		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){ 
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[9].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[9].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x01
			MOb_buffer[9].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x07
			// data field length  = 2
		 	MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		    MOb_buffer[9].buffer[4] = 0x00;
			MOb_buffer[9].buffer[5] = 0x00;  // DISABLED
		 
/*		 	if (frame_count == 0){
			   flags = 2; // frame 1
			   length = 8;
		 	   // message_length
			   MOb_buffer[9].buffer[0] = ((ParamBoardRev.length & 0xFF00) >> 8); 
		 	   MOb_buffer[9].buffer[1] = (ParamBoardRev.length & 0x00FF);
		 	   // message CRC
			   MOb_buffer[9].buffer[2] = ((ParamBoardRev.CRC & 0xFF00) >> 8); 
		 	   MOb_buffer[9].buffer[3] = (ParamBoardRev.CRC & 0x00FF);
		 	   // return code
			   MOb_buffer[9].buffer[4] = *(ParamBoardRev_Message+0);   //0x00
			   // OID for descriptor
			   MOb_buffer[9].buffer[5] = MOb_buffer[MOB_index].buffer[1]; //0x01
			   MOb_buffer[9].buffer[6] = MOb_buffer[MOB_index].buffer[2]; //0x07
			   // length of descriptor
		 	   MOb_buffer[9].buffer[7] = *(ParamBoardRev_Message+3);   //STRING_PARAM_SIZE
			   frame_count = 1;
			   
			   timer_constant = FRAME_TIMER_CONSTANT;
			   mob_temp = MOB_index;
			   
			   }
			else if (frame_count == 1){
			   flags = 1;
			   length = 6;
		 	   MOb_buffer[9].buffer[0] = *(ParamBoardRev_Message+4); //chI
			   MOb_buffer[9].buffer[1] = *(ParamBoardRev_Message+5); //chs
			   MOb_buffer[9].buffer[2] = *(ParamBoardRev_Message+6); //chs
		 	   MOb_buffer[9].buffer[3] = *(ParamBoardRev_Message+7); //DOT
			   MOb_buffer[9].buffer[4] = *(ParamBoardRev_Message+8); //0x30+ISSUE
			   MOb_buffer[9].buffer[5] = *(ParamBoardRev_Message+9); //NULL
			   frame_count = 0;
			   
			   timer_constant = TIMER_CONSTANT;
			   
			   }*/
			}

		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x08)){ 
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[9].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[9].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x01
			MOb_buffer[9].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x08
			// data field length  = 2
		 	MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		 	MOb_buffer[9].buffer[4] = 0x00;
			MOb_buffer[9].buffer[5] = 0x00;  // DISABLED
		 

/*		 	if (frame_count == 0){
			   flags = 2; // frame 1
			   length = 8;
		 	   // message_length
			   MOb_buffer[9].buffer[0] = ((ParamBoardRev.length & 0xFF00) >> 8); 
		 	   MOb_buffer[9].buffer[1] = (ParamBoardRev.length & 0x00FF);
		 	   // message CRC
			   MOb_buffer[9].buffer[2] = ((ParamBoardRev.CRC & 0xFF00) >> 8); 
		 	   MOb_buffer[9].buffer[3] = (ParamBoardRev.CRC & 0x00FF);
		 	   // return code
			   MOb_buffer[9].buffer[4] = *(ParamBoardRev_Message+0);   //0x00
			   // OID for descriptor
			   MOb_buffer[9].buffer[5] = MOb_buffer[MOB_index].buffer[1]; //0x01
			   MOb_buffer[9].buffer[6] = MOb_buffer[MOB_index].buffer[2]; //0x08
			   // length of descriptor
		 	   MOb_buffer[9].buffer[7] = *(ParamBoardRev_Message+3);   //STRING_PARAM_SIZE
			   frame_count = 1;
			   
			   timer_constant = FRAME_TIMER_CONSTANT;
			   mob_temp = MOB_index;
			   
			   }
			else if (frame_count == 1){
			   flags = 1;
			   length = 5;
		 	   MOb_buffer[9].buffer[0] = *(ParamBoardRev_Message+4); //NO1
			   MOb_buffer[9].buffer[1] = *(ParamBoardRev_Message+5); //DOT
			   MOb_buffer[9].buffer[2] = *(ParamBoardRev_Message+6); //NO0
		 	   MOb_buffer[9].buffer[3] = *(ParamBoardRev_Message+7); //0x30+SOFTWARE_REVISION
			   MOb_buffer[9].buffer[4] = *(ParamBoardRev_Message+8); //NULL
			   frame_count = 0;
			   
			   timer_constant = TIMER_CONSTANT;
			   
			   }*/
			}
		 else
		 	 ERROR_LED_ON;
		 break;
	case CANMSG_SET_PARAM:
		 message_type_response = (CANMSG_RESPONSE | message_type);
		 if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[9].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[9].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[9].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		 	if ((MOb_buffer[MOB_index].buffer[4] == 0x00) && (MOb_buffer[MOB_index].buffer[5] == 0x00)){
		 	   select1 = OUTPUT1;
			   MOb_buffer[9].buffer[4] = 0x00;
			   MOb_buffer[9].buffer[5] = 0x00;  // OUTPUT1
			   }
			else if((MOb_buffer[MOB_index].buffer[4] == 0x00) && (MOb_buffer[MOB_index].buffer[5] == 0x01)){
			   select1 = OUTPUT2;
			   MOb_buffer[9].buffer[4] = 0x00;
			   MOb_buffer[9].buffer[5] = 0x01;  // OUTPUT2
			   }
			else{
		 	   select1 = OUTPUT1;
			   MOb_buffer[9].buffer[4] = 0x00;
			   MOb_buffer[9].buffer[5] = 0x00;  // OUTPUT1
			   }
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[9].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[9].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[9].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		 	if ((MOb_buffer[MOB_index].buffer[4] == 0x00) && (MOb_buffer[MOB_index].buffer[5] == 0x00)){
		 	   select2 = OUTPUT1;
			   MOb_buffer[9].buffer[4] = 0x00;
			   MOb_buffer[9].buffer[5] = 0x00;  // OUTPUT1
			   }
			else if((MOb_buffer[MOB_index].buffer[4] == 0x00) && (MOb_buffer[MOB_index].buffer[5] == 0x01)){
			   select2 = OUTPUT2;
			   MOb_buffer[9].buffer[4] = 0x00;
			   MOb_buffer[9].buffer[5] = 0x01;  // OUTPUT2
			   }
			else{
		 	   select2 = OUTPUT1;
			   MOb_buffer[9].buffer[4] = 0x00;
			   MOb_buffer[9].buffer[5] = 0x00;  // OUTPUT1
			   }
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[9].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[9].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[9].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		 	if ((MOb_buffer[MOB_index].buffer[4] == 0x00) && (MOb_buffer[MOB_index].buffer[5] == 0x0)){
		 	   eq1_active = NO;
			   peq1_active = NO;
			   MOb_buffer[9].buffer[4] = 0x00;
			   MOb_buffer[9].buffer[5] = 0x00;  // DISABLED
			   }
			else{
			   eq1_active = YES;
			   peq1_active = YES;
			   MOb_buffer[9].buffer[4] = 0x00;
			   MOb_buffer[9].buffer[5] = 0x01;  // ENABLED
			   }
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){
		 	length = 6;
		 	frame_count = 0;
		 	MOb_buffer[9].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[9].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[9].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		 	if ((MOb_buffer[MOB_index].buffer[4] == 0x00) && (MOb_buffer[MOB_index].buffer[5] == 0x0)){
		 	   eq2_active = NO;
			   peq2_active = NO;
			   MOb_buffer[9].buffer[4] = 0x00;
			   MOb_buffer[9].buffer[5] = 0x00;  // DISABLED
			   }
			else{
			   eq2_active = YES;
			   peq2_active = YES;
			   MOb_buffer[9].buffer[4] = 0x00;
			   MOb_buffer[9].buffer[5] = 0x01;  // ENABLED
			   }
			}
		 else
		 	 ERROR_LED_ON;
		 break;
	
	case CANMSG_GET_MENUSET_NAME:
		 message_type_response = (CANMSG_RESPONSE | message_type);
		 if (MOb_buffer[MOB_index].buffer[1] == 0x00){ //checking which menu
		 	if (frame_count == 0){
			   flags = 2;
			   length = 8;
			   frame_count = 1;
			   
			   timer_constant = FRAME_TIMER_CONSTANT;
			   mob_temp = MOB_index;
			  
		 	   // message_length
			   MOb_buffer[9].buffer[0] = ((MenuSet.length & 0xFF00) >> 8); 
		 	   MOb_buffer[9].buffer[1] = (MenuSet.length & 0x00FF);
		 	   // message CRC
			   MOb_buffer[9].buffer[2] = ((MenuSet.CRC & 0xFF00) >> 8); 
		 	   MOb_buffer[9].buffer[3] = (MenuSet.CRC & 0x00FF);
		 	   // return code
			   MOb_buffer[9].buffer[4] = *(MenuSet_Message+0);   //0x00
			   // which group is being reported
			   MOb_buffer[9].buffer[5] = MOb_buffer[MOB_index].buffer[1]; //0x00
			   // spare
			   MOb_buffer[9].buffer[6] = *(MenuSet_Message+2);   //0x00
			   // length of name with null
		 	   MOb_buffer[9].buffer[7] = *(MenuSet_Message+3);   //7
			   }
			else if (frame_count == 1){
			   flags = 1;
			   length = 7;
			   frame_count = 0;
			   
			   timer_constant = TIMER_CONSTANT;
			  
			   MOb_buffer[9].buffer[0] = *(MenuSet_Message+4); //chS
			   MOb_buffer[9].buffer[1] = *(MenuSet_Message+5); //cht
			   MOb_buffer[9].buffer[2] = *(MenuSet_Message+6); //cha
			   MOb_buffer[9].buffer[3] = *(MenuSet_Message+7); //cht
			   MOb_buffer[9].buffer[4] = *(MenuSet_Message+8); //chu
			   MOb_buffer[9].buffer[5] = *(MenuSet_Message+9); //chs
			   MOb_buffer[9].buffer[6] = *(MenuSet_Message+10); //NULL
			   } 
			}
		 
		 else if (MOb_buffer[MOB_index].buffer[1] == 0x01){ //checking which menu
		 	if (frame_count == 0){
			   flags = 2;
			   length = 8;
			   frame_count = 1;
			   
			   timer_constant = FRAME_TIMER_CONSTANT;
			   mob_temp = MOB_index;
			  
		 	   // message_length
			   MOb_buffer[9].buffer[0] = ((MenuSet1.length & 0xFF00) >> 8); 
		 	   MOb_buffer[9].buffer[1] = (MenuSet1.length & 0x00FF);
		 	   // message CRC
			   MOb_buffer[9].buffer[2] = ((MenuSet1.CRC & 0xFF00) >> 8); 
		 	   MOb_buffer[9].buffer[3] = (MenuSet1.CRC & 0x00FF);
		 	   // return code
			   MOb_buffer[9].buffer[4] = *(MenuSet1_Message+0);   //0x00
			   // which group is being reported
			   MOb_buffer[9].buffer[5] = MOb_buffer[MOB_index].buffer[1]; //0x01
			   // spare
			   MOb_buffer[9].buffer[6] = *(MenuSet1_Message+2);   //0x00
			   // length of name with null
		 	   MOb_buffer[9].buffer[7] = *(MenuSet1_Message+3);   //8
			   }
			else if (frame_count == 1){
			   flags = 1;
			   length = 8;
			   frame_count = 0;
			  
			   timer_constant = TIMER_CONSTANT;
			  			  
			   MOb_buffer[9].buffer[0] = *(MenuSet1_Message+4); //chC
			   MOb_buffer[9].buffer[1] = *(MenuSet1_Message+5); //cho
			   MOb_buffer[9].buffer[2] = *(MenuSet1_Message+6); //chn
		 	   MOb_buffer[9].buffer[3] = *(MenuSet1_Message+7); //cht
			   MOb_buffer[9].buffer[4] = *(MenuSet1_Message+8); //chr
			   MOb_buffer[9].buffer[5] = *(MenuSet1_Message+9); //cho
			   MOb_buffer[9].buffer[6] = *(MenuSet1_Message+10); //chl
			   MOb_buffer[9].buffer[7] = *(MenuSet1_Message+11); //NULL
			   } 
			}
			
		 
		 else {
		 	  ERROR_LED_ON;
			  }
		 break;
	case CANMSG_GET_MENU_COUNT:
		 message_type_response = (CANMSG_RESPONSE | message_type);
		 length = 3;
		 frame_count = 0;
		 
		 if (MOb_buffer[MOB_index].buffer[1] == 0x00){ //checking which menu
		 	// return code
		 	MOb_buffer[9].buffer[0] = 0x00; 
		 	// which group is being reported
		 	MOb_buffer[9].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x00
			// submenu count
		 	MOb_buffer[9].buffer[2] = 0x02;
			}
		 else if (MOb_buffer[MOB_index].buffer[1] == 0x01){ //checking which menu
		 	// return code
		 	MOb_buffer[9].buffer[0] = 0x00; 
		 	// which group is being reported
		 	MOb_buffer[9].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x01
			// submenu count
		 	MOb_buffer[9].buffer[2] = 0x01;
			}
		 
		 else {
		 	  ERROR_LED_ON;
			  }
		 break;
	case CANMSG_GET_MENU_NAME:
		 message_type_response = (CANMSG_RESPONSE | message_type);
		 if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){ //checking which menu
		 	if (frame_count == 0){
			   flags = 2;
			   length = 8;
			   frame_count = 1;
			   
			   timer_constant = FRAME_TIMER_CONSTANT;
			   mob_temp = MOB_index;
			  
		 	   // message_length
			   MOb_buffer[9].buffer[0] = ((MenuName.length & 0xFF00) >> 8); 
		 	   MOb_buffer[9].buffer[1] = (MenuName.length & 0x00FF);
		 	   // message CRC
			   MOb_buffer[9].buffer[2] = ((MenuName.CRC & 0xFF00) >> 8); 
		 	   MOb_buffer[9].buffer[3] = (MenuName.CRC & 0x00FF);
		 	   // return code
			   MOb_buffer[9].buffer[4] = *(MenuName_Message+0);   //0x00
			   // which group is being reported
			   MOb_buffer[9].buffer[5] = MOb_buffer[MOB_index].buffer[1]; //0x00
			   // which menu
			   MOb_buffer[9].buffer[6] = MOb_buffer[MOB_index].buffer[2]; //0x00
			   // length of name with null
		 	   MOb_buffer[9].buffer[7] = *(MenuName_Message+3);   //10
			   }
			else if (frame_count == 1){
			   flags = 0;
			   length = 8;
			   frame_count = 2;
			  
			   timer_constant = FRAME_TIMER_CONSTANT;
			   mob_temp = MOB_index;
			  			  
			   MOb_buffer[9].buffer[0] = *(MenuName_Message+4); //chC
			   MOb_buffer[9].buffer[1] = *(MenuName_Message+5); //cha
			   MOb_buffer[9].buffer[2] = *(MenuName_Message+6); //chr
		 	   MOb_buffer[9].buffer[3] = *(MenuName_Message+7); //chd
			   MOb_buffer[9].buffer[4] = *(MenuName_Message+8); //SPACE
			   MOb_buffer[9].buffer[5] = *(MenuName_Message+9); //chI
			   MOb_buffer[9].buffer[6] = *(MenuName_Message+10); //chn
			   MOb_buffer[9].buffer[7] = *(MenuName_Message+11); //chf
			   } 
		    else if (frame_count == 2){
			   flags = 1;
			   length = 2;
			   frame_count = 0;
			   
			   timer_constant = TIMER_CONSTANT;
			  
			   MOb_buffer[9].buffer[0] = *(MenuName_Message+12); //cho
			   MOb_buffer[9].buffer[1] = *(MenuName_Message+13); //NULL
			   }
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){ //checking which menu
		 	if (frame_count == 0){
			   flags = 2;
			   length = 8;
			   frame_count = 1;
			   
			   timer_constant = FRAME_TIMER_CONSTANT;
			   mob_temp = MOB_index;
			  
		 	   // message_length
			   MOb_buffer[9].buffer[0] = ((MenuName1.length & 0xFF00) >> 8); 
		 	   MOb_buffer[9].buffer[1] = (MenuName1.length & 0x00FF);
		 	   // message CRC
			   MOb_buffer[9].buffer[2] = ((MenuName1.CRC & 0xFF00) >> 8); 
		 	   MOb_buffer[9].buffer[3] = (MenuName1.CRC & 0x00FF);
		 	   // return code
			   MOb_buffer[9].buffer[4] = *(MenuName1_Message+0);   //0x00
			   // which group is being reported
			   MOb_buffer[9].buffer[5] = MOb_buffer[MOB_index].buffer[1]; //0x01
			   // which menu
			   MOb_buffer[9].buffer[6] = MOb_buffer[MOB_index].buffer[2]; //0x00
			   // length of name with null
		 	   MOb_buffer[9].buffer[7] = *(MenuName1_Message+3);   //14
			   }
			else if (frame_count == 1){
			   flags = 0;
			   length = 8;
			   frame_count = 2;
			  
			   timer_constant = FRAME_TIMER_CONSTANT;
			   mob_temp = MOB_index;
			  			  
			   MOb_buffer[9].buffer[0] = *(MenuName1_Message+4); //chC
			   MOb_buffer[9].buffer[1] = *(MenuName1_Message+5); //cha
			   MOb_buffer[9].buffer[2] = *(MenuName1_Message+6); //chr
		 	   MOb_buffer[9].buffer[3] = *(MenuName1_Message+7); //chd
			   MOb_buffer[9].buffer[4] = *(MenuName1_Message+8); //SPACE
			   MOb_buffer[9].buffer[5] = *(MenuName1_Message+9); //chS
			   MOb_buffer[9].buffer[6] = *(MenuName1_Message+10); //che
			   MOb_buffer[9].buffer[7] = *(MenuName1_Message+11); //cht
			   } 
		    else if (frame_count == 2){
			   flags = 1;
			   length = 6;
			   frame_count = 0;
			   
			   timer_constant = TIMER_CONSTANT;
			  
			   MOb_buffer[9].buffer[0] = *(MenuName1_Message+12); //cht
			   MOb_buffer[9].buffer[1] = *(MenuName1_Message+13); //chi
			   MOb_buffer[9].buffer[2] = *(MenuName1_Message+14); //chn
			   MOb_buffer[9].buffer[3] = *(MenuName1_Message+15); //chg
			   MOb_buffer[9].buffer[4] = *(MenuName1_Message+16); //chs
			   MOb_buffer[9].buffer[5] = *(MenuName1_Message+17); //NULL
			   }
			}
		
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ //checking which menu
		 	if (frame_count == 0){
			   flags = 2;
			   length = 8;
			   frame_count = 1;
			   
			   timer_constant = FRAME_TIMER_CONSTANT;
			   mob_temp = MOB_index;
			  
		 	   // message_length
			   MOb_buffer[9].buffer[0] = ((MenuName0.length & 0xFF00) >> 8); 
		 	   MOb_buffer[9].buffer[1] = (MenuName0.length & 0x00FF);
		 	   // message CRC
			   MOb_buffer[9].buffer[2] = ((MenuName0.CRC & 0xFF00) >> 8); 
		 	   MOb_buffer[9].buffer[3] = (MenuName0.CRC & 0x00FF);
		 	   // return code
			   MOb_buffer[9].buffer[4] = *(MenuName0_Message+0);   //0x00
			   // which group is being reported
			   MOb_buffer[9].buffer[5] = MOb_buffer[MOB_index].buffer[1]; //0x00
			   // which menu
			   MOb_buffer[9].buffer[6] = MOb_buffer[MOB_index].buffer[2]; //0x01
			   // length of name with null
		 	   MOb_buffer[9].buffer[7] = *(MenuName0_Message+3);   //12
			   }
			else if (frame_count == 1){
			   flags = 0;
			   length = 8;
			   frame_count = 2;
			  
			   timer_constant = FRAME_TIMER_CONSTANT;
			   mob_temp = MOB_index;
			  			  
			   MOb_buffer[9].buffer[0] = *(MenuName0_Message+4); //chC
			   MOb_buffer[9].buffer[1] = *(MenuName0_Message+5); //cha
			   MOb_buffer[9].buffer[2] = *(MenuName0_Message+6); //chr
		 	   MOb_buffer[9].buffer[3] = *(MenuName0_Message+7); //chd
			   MOb_buffer[9].buffer[4] = *(MenuName0_Message+8); //SPACE
			   MOb_buffer[9].buffer[5] = *(MenuName0_Message+9); //chS
			   MOb_buffer[9].buffer[6] = *(MenuName0_Message+10); //cht
			   MOb_buffer[9].buffer[7] = *(MenuName0_Message+11); //cha
			   } 
		    else if (frame_count == 2){
			   flags = 1;
			   length = 4;
			   frame_count = 0;
			   
			   timer_constant = TIMER_CONSTANT;
			  
			   MOb_buffer[9].buffer[0] = *(MenuName0_Message+12); //cht
			   MOb_buffer[9].buffer[1] = *(MenuName0_Message+13); //chu
			   MOb_buffer[9].buffer[2] = *(MenuName0_Message+14); //chs
			   MOb_buffer[9].buffer[3] = *(MenuName0_Message+15); //NULL
			   }
			}
		
		 
		 else{
		 	  ERROR_LED_ON;
			  }
		 break;
	case CANMSG_GET_MENU_OIDS:
		 message_type_response = (CANMSG_RESPONSE | message_type);
		 if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){ //checking which menu
		 	length = 4;
		 	MOb_buffer[9].buffer[0] = 0x00; // return code
		 	MOb_buffer[9].buffer[1] = MOb_buffer[MOB_index].buffer[1]; // which menu group is being reported
		 	MOb_buffer[9].buffer[2] = MOb_buffer[MOB_index].buffer[2]; // which group is being reported
		 	MOb_buffer[9].buffer[3] = 0x00; // number of objects in submenu is 0
		 	//MOb_buffer[9].buffer[4] = 0x01;
		 	//MOb_buffer[9].buffer[5] = 0x05; // the first 0x0105
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ //checking which menu
		 	length = 8;
		 	MOb_buffer[9].buffer[0] = 0x00; // return code
		 	MOb_buffer[9].buffer[1] = MOb_buffer[MOB_index].buffer[1]; // which menu group is being reported
		 	MOb_buffer[9].buffer[2] = MOb_buffer[MOB_index].buffer[2]; // which group is being reported
		 	MOb_buffer[9].buffer[3] = 0x02; // number of objects in submenu is 2
			MOb_buffer[9].buffer[4] = 0x02;
		 	MOb_buffer[9].buffer[5] = 0x01; // the first 0x0201
			MOb_buffer[9].buffer[6] = 0x02;
		 	MOb_buffer[9].buffer[7] = 0x02; // the second 0x0202
			}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){ //checking which menu
/*		 	length = 4;
		 	MOb_buffer[9].buffer[0] = 0x00; // return code
		 	MOb_buffer[9].buffer[1] = MOb_buffer[MOB_index].buffer[1]; // which menu group is being reported
		 	MOb_buffer[9].buffer[2] = MOb_buffer[MOB_index].buffer[2]; // which group is being reported
		 	MOb_buffer[9].buffer[3] = 0x04; // number of objects in submenu is 4
		 	MOb_buffer[9].buffer[4] = 0x03;
		 	MOb_buffer[9].buffer[5] = 0x01; // the first 0x0301*/
			if (frame_count == 0){
			   flags = 2;
			   length = 8;
			   frame_count = 1;
			   
			   timer_constant = FRAME_TIMER_CONSTANT;
			   mob_temp = MOB_index;
			  
		 	   // message_length
			   MOb_buffer[9].buffer[0] = ((Menu1OID.length & 0xFF00) >> 8); 
		 	   MOb_buffer[9].buffer[1] = (Menu1OID.length & 0x00FF);
		 	   // message CRC
			   MOb_buffer[9].buffer[2] = ((Menu1OID.CRC & 0xFF00) >> 8); 
		 	   MOb_buffer[9].buffer[3] = (Menu1OID.CRC & 0x00FF);
		 	   // return code
			   MOb_buffer[9].buffer[4] = *(Menu1OID_Message+0);   //0x00
			   // which group is being reported
			   MOb_buffer[9].buffer[5] = MOb_buffer[MOB_index].buffer[1]; //0x00
			   // which menu
			   MOb_buffer[9].buffer[6] = MOb_buffer[MOB_index].buffer[2]; //0x01
			   // length of name with null
		 	   MOb_buffer[9].buffer[7] = *(Menu1OID_Message+3);   //4
			   }
			else if (frame_count == 1){
			   flags = 1;
			   length = 8;
			   frame_count = 0;
			   
			   timer_constant = TIMER_CONSTANT;
			  
			   MOb_buffer[9].buffer[0] = *(Menu1OID_Message+4); //0x03
			   MOb_buffer[9].buffer[1] = *(Menu1OID_Message+5); //0x01
			   MOb_buffer[9].buffer[2] = *(Menu1OID_Message+6); //0x03
			   MOb_buffer[9].buffer[3] = *(Menu1OID_Message+7); //0x02
			   MOb_buffer[9].buffer[4] = *(Menu1OID_Message+8); //0x03
			   MOb_buffer[9].buffer[5] = *(Menu1OID_Message+9); //0x03
			   MOb_buffer[9].buffer[6] = *(Menu1OID_Message+10); //0x03
			   MOb_buffer[9].buffer[7] = *(Menu1OID_Message+11); //0x04
			   }
			}
		
		 else {
		 	  ERROR_LED_ON;
			  } 
		 break;
	default:
	 	ERROR_LED_ON;
		}
}
		
  