// M6203A.C

//#include <iom128v.h>
#include <ioCAN128v.h>
#include <macros.h>
#include "common.h"
#include "M62xx.h"
#include "CANmsg.h"
#include "common.h"
#include "paramdef.h"
#include "OpenGear.h"


//unsigned char ALTERA1, ALTERA2, ALTERA3, ALTERA4, ALTERA5, ALTERA6;
//unsigned char ALTERA7, ALTERA8, ALTERA9, ALTERA10, ALTERA11, ALTERA12;
//unsigned char ALTERA13, ALTERA14, ALTERA15, ALTERA16, ALTERA17, ALTERA18;

//unsigned char pALTERA13 = 0x00;

unsigned char rc_byp=0, smpte=0, sd_hd=0, lock60=0;
//unsigned char group_sel1 = GROUP1, group_sel2 = GROUP1;
unsigned char uart0_rx[10];
unsigned char *uart0_pntr = &uart0_rx[0];

unsigned char DIP_SWITCH=0, AUDIO_INFORMATION=0;
unsigned char RESET_VECTOR, RESET_VECTOR1;
unsigned char ERROR_CHECK3=1, ERROR_CHECK4=1, ERROR_CHECK5=1, ERROR_CHECK6=1;
unsigned char ERROR1=1, ERROR2=1, ERROR3=1, ERROR4=1, ERROR5=1, ERROR6=1;
unsigned char ERROR_CHECK2_3=1, ERROR_CHECK2_4=1, ERROR_CHECK2_5=1, ERROR_CHECK2_6=1;
unsigned char ERROR2_1=1, ERROR2_2=1, ERROR2_3=1, ERROR2_4=1, ERROR2_5=1, ERROR2_6=1;

unsigned char RESET1=0, RESET2=0, RESET3=0, RESET4=0;
unsigned char RESET2_1=0, RESET2_2=0, RESET2_3=0, RESET2_4=0;

unsigned char release1, release2, release3, release4;
unsigned char switch1, switch2, switch3, switch4;
unsigned char release2_1, release2_2, release2_3, release2_4;
unsigned char switch2_1, switch2_2, switch2_3, switch2_4;
unsigned int switch1_counter, switch2_counter, switch3_counter, switch4_counter;
unsigned int switch2_1_counter, switch2_2_counter, switch2_3_counter, switch2_4_counter;
unsigned int error2_counter, error3_counter, error4_counter;
unsigned int error2_2_counter, error2_3_counter, error2_4_counter;
unsigned char CD=0, AUDIO1=0, AUDIO2=0, AUDIO3=0, AUDIO4=0;

unsigned char previous_group_sel1 = 0xFF, previous_sd_hd;
unsigned char reset_enable = NO, reset_counter;
unsigned char previous_group_sel2 = 0xFF;
unsigned char reset_enable1 = NO, reset_counter1;

unsigned char audio1, audio2;
unsigned char dolby_upper = 0, dolby_lower = 0;
unsigned char os;
unsigned char cat_input1;
unsigned char cat_input2;
unsigned char DD_located = NO;
unsigned char E_located = NO;
unsigned char pod31_mode = 0;
unsigned char auto_swap = NO;
unsigned char dolby_off_110 = NO;
unsigned char compressed_set2 = NO;

unsigned char aes1_led, aes2_led, aes3_led, aes4_led;
unsigned char Dolby_card_installed = NO, pDolby_card_installed;

unsigned char psdi_format = 0, paes1_lock = 0, paes2_lock = 0, paes3_lock = 0, paes4_lock = 0;
unsigned char poutput1 = 0, poutput2 = 0;

unsigned char pgroup_sel1, pgroup_sel2;
unsigned char ppod31_mode, pauto_swap;

unsigned char ss = 0, pss;
unsigned char los = 0;

//extern unsigned char group_sel2, group_sel2;

//proto's
void ALTERA_RESET(unsigned int delay);//proto power up reset
void ALTERA_write(void);//shift bits into altera
void ALTERA_read(void);//shift 120 bits out store in altera1-18

// from altera.c

extern unsigned char read_data(void);//read byte from altera , used by altera read
extern unsigned char read_data1(void);//read byte from altera , used by altera read
extern unsigned char read_data2(void);//read byte from altera , used by altera read
extern void write_data(unsigned char data_out);

// these are the subroutines pertaining to SDI processing

unsigned char SDI_Carrier_Detect(unsigned char data);
void TRANSLATE_INPUT(unsigned char data);
void DEBOUNCE_INPUT(void);
void TRANSLATE_ERROR2(unsigned char data);
void DEBOUNCE_ERROR2(void);
void TRANSLATE_ERROR3(unsigned char data);
void DEBOUNCE_ERROR3(void);
void TRANSLATE_ERROR4(unsigned char data);
void DEBOUNCE_ERROR4(void);
void PROCESS_CARRIER_DETECT(void);
unsigned char Audio1_Detect(unsigned char data1, unsigned char data2, unsigned char format);
unsigned char Audio2_Detect(unsigned char data3, unsigned char data4, unsigned char format);
void PROCESS_AUDIO1_DETECT(void);
void PROCESS_AUDIO2_DETECT(void);
void PROCESS_AUDIO_INFORMATION(void);

// these are the subroutines pertaining to data manipulation

unsigned char READ_SWITCHES(unsigned char data);
unsigned char OUTPUT_LEDS(unsigned char data, unsigned char mask);
unsigned char COMPARE_AUDIO1_AUDIO2(void);
unsigned char COMPARE_AUDIO3_AUDIO4(void);
unsigned char SAMPLE_COUNT(unsigned char data1, unsigned char data2);
unsigned char SAMPLE_COMPARE(unsigned char condition, unsigned char data1, unsigned char data2);
unsigned char ISOLATE_VECTOR(unsigned char mask, unsigned char data);
unsigned char ISOLATE_DATA(unsigned char input, unsigned char mask, unsigned char yes_or_no);

void NO_LOCK_CHIRP(void);
void METADATA_CHIRP(void);
unsigned char TRANSLATE_RESET_VECTOR(unsigned char error1, unsigned char error2, unsigned char error3, unsigned char error4, unsigned char error5, unsigned char error6);
unsigned char TRANSLATE_RESET_VECTOR1(unsigned char error1, unsigned char error2, unsigned char error3, unsigned char error4, unsigned char error5, unsigned char error6);

void DOLBY_INITIALIZATION(void);

void PROCESS_HD_SD_CONTROL(void);
void READ_GS2975_STATUS(void);
void PROCESS_SDI_LOCK_STATUS(void);
void PROCESS_DIP_SWITCHES(void);
void PROCESS_AUDIO_FORMAT(void);


extern void wait(int time);
extern unsigned char INVERT_DATA(unsigned char data);
unsigned char board_revision = SPACE;


char MenuName_Message[] = {0x00, 0x00, 0x00, 10, chC, cha, chr, chd, SPACE, chI, chn, chf, cho, NULL}; 
char MenuName1_Message[] = {0x00, 0x01, 0x00, 14, chC, cha, chr, chd, SPACE, chS, che, cht, cht, chi, chn, chg, chs, NULL}; 
char MenuName0_Message[] = {0x00, 0x0, 0x01, 12, chC, cha, chr, chd, SPACE, chS, cht, cha, cht, chu, chs, NULL}; 
char Menu2OID_Message[] = {0x00, 0x01, 0x00, 2, 0x03, 0x01, 0x03, 0x02}; 
char Menu1OID_Message[] = {0x00, 0x00, 0x01, 2, 0x02, 0x01, 0x02, 0x02}; 
char Menu0OID_Message[] = {0x00, 0x00, 0x00, 4, 0x01, 0x05, 0x01, 0x06, 0x01, 0x07, 0x01, 0x08}; 

char MenuSet_Message[] = {0x00, 0x00, 0x00, 7, chS, cht, cha, cht, chu, chs, NULL};
char MenuSet1_Message[] = {0x00, 0x01, 0x00, 8, chC, cho, chn, cht, chr, cho, chl, NULL};

char ParamOIDS_Message[] = {0x00, 0x00, 0x00, 10, 0x02, 0x01, 0x02, 0x02, 0x01, 0x05, 
	 					    0x01, 0x06, 0x01, 0x07, 0x01, 0x08, 0x03, 0x01,
							0x03, 0x02, 0x03, 0x03, 0x03, 0x04}; 

//char ParamOIDS_Message[] = {0x00, 0x00, 0x00, 6, 0x02, 0x01, 0x02, 0x02, 0x03, 0x01, 0x03, 0x02,
//	 					    0x03, 0x03, 0x03, 0x04}; 
							
char ParamProductName_Message[] = {0x00, 0x01, 0x05, 7, chM, NO6, NO2, NO0, NO3, chA, NULL};
char ParamManuName_Message[] = {0x00, 0x01, 0x06, 18, chW, cha, chr, chd, DASH, chB, che, chc, chk, 
	 						   SPACE, chS, chy, chs, cht, che, chm, chs, NULL};
char ParamBoardRev_Message[] = {0x00, 0x01, 0x07, 6, chI, chs, chs, DOT, 0x30+BOARD_ISSUE, NULL};
char ParamSoftwareRev_Message[] = {0x00, 0x01, 0x08, 5, NO1, DOT, NO0, 0x30+SOFTWARE_VERSION, NULL};
//char ParamManuName_Message[] = {0x00, 0x01, 0x06, 18, chw, chw, chw, DOT, chw, cha, chr, chd, DASH, 
//	 						   chb, che, chc, chk, DOT, chc, cho, chm, NULL};
							
// Product Name 
char ParameterProduct_Message[] = {0x00, 0x01, 0x05, 17, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_NONE, 8, chP, chr, cho, chd, chu, chc, cht, NULL, NULL_CONSTRAINT, 0};
// Manufacturer Name
char ParameterManu_Message[] = {0x00, 0x01, 0x06, 21, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_NONE, 13, chM, cha, chn, chu, chf, cha, chc, cht, chu, chr, 
							che, chr, NULL, NULL_CONSTRAINT, 0};

// Board Revision 
char ParameterBoard_Message[] = {0x00, 0x01, 0x07, 20, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_NONE, 10, chB, cho, cha, chr, chd, SPACE, chR, che, chv, NULL, 
							NULL_CONSTRAINT, 0};

// Software Revision
char ParameterSoftware_Message[] = {0x00, 0x01, 0x08, 22, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_NONE, 13, chS, cho, chf, cht, chw, cha, chr, che, SPACE, 
							chR, che, chv, NULL, NULL_CONSTRAINT, 0};

// SDI FORMAT
char Parameter1_Message[] = {0x00, 0x02, 0x01, 44, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_NONE, 10, chS, chD, chI, SPACE, chI, chn, chp, chu, cht, NULL,
							CHOICE_CONSTRAINT, 25, 3, 0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che,
							chd, NULL, 0x00, 0x01, 3, chS, chD, NULL, 0x00, 0x02, 3, chH, chD, NULL};
// SAMPLE RATE
char Parameter2_Message[] = {0x00, 0x02, 0x02, 69, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_NONE, 12, chS, cha, chm, chp, chl, che, SPACE, chR, cha, cht, che, NULL,
							CHOICE_CONSTRAINT, 49, 4, 0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
							0x00, 0x01, 9, NO2, NO7, NO0, SPACE, chM, chb, chp, chs, NULL, 
							0x00, 0x02, 9, NO1, DOT, NO5, SPACE, chG, chb, chp, chs, NULL, 
							0x00, 0x03, 9, NO3, DOT, NO0, SPACE, chG, chb, chp, chs, NULL};

// AES2 
char Parameter3_Message[] = {0x00, 0x02, 0x03, 46, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_NONE, 5, chA, chE, chS, NO2, NULL, CHOICE_CONSTRAINT, 32,
							3, 0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 0x00, 0x01, 7, 
							chL, cho, chc, chk, che, chd, NULL, 0x00, 0x02, 6, chD, cho, chl, chb, chy, NULL};
// AES3
char Parameter4_Message[] = {0x00, 0x02, 0x04, 46, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_NONE, 5, chA, chE, chS, NO3, NULL, CHOICE_CONSTRAINT, 32,
							3, 0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 0x00, 0x01, 7, 
							chL, cho, chc, chk, che, chd, NULL, 0x00, 0x02, 6, chD, cho, chl, chb, chy, NULL};
// AES4 
char Parameter5_Message[] = {0x00, 0x02, 0x05, 46, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_NONE, 5, chA, chE, chS, NO4, NULL, CHOICE_CONSTRAINT, 32,
							3, 0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 0x00, 0x01, 7, 
							chL, cho, chc, chk, che, chd, NULL, 0x00, 0x02, 6, chD, cho, chl, chb, chy, NULL};

// DOLBY DECODER INSTALLED
char Parameter10_Message[] = {0x00, 0x02, 0x06, 47, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_NONE, 24, chD, cho, chl, chb, chy, SPACE, chD, che, chc, cho, chd, che, chr,
							SPACE, chI, chn, chs, cht, cha, chl, chl, che, chd, NULL, CHOICE_CONSTRAINT, 14, 2, 0x00, 0x00, 
							3, chN, cho, NULL, 0x00, 0x01, 4, chY, che, chs, NULL};
							
							
// OUTPUT1
char Parameter6_Message[] = {0x00, 0x03, 0x01, 35, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x00, WIDGET_RADIO, 9, chO, chu, cht, chp, chu, cht, SPACE, NO1, NULL, CHOICE_CONSTRAINT, 
							18,	2, 0x00, 0x00, 5, chD, cha, cht, cha, NULL, 0x00, 0x01, 6, chC, chl, cho, chc, chk, NULL};

// OUTPUT2
char Parameter7_Message[] = {0x00, 0x03, 0x02, 35, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x00, WIDGET_RADIO, 9, chO, chu, cht, chp, chu, cht, SPACE, NO2, NULL, CHOICE_CONSTRAINT, 
							18,	2, 0x00, 0x00, 5, chD, cha, cht, cha, NULL, 0x00, 0x01, 6, chC, chl, cho, chc, chk, NULL};

/// SECOND GROUP SELECTOR
char Parameter8_Message[] = {0x00, 0x03, 0x03, 46, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x00, WIDGET_RADIO, 16, chG, chr, cho, chu, chp, NO2, SPACE, chS, che, chl, che, 
							chc, cht, cho, chr, NULL, CHOICE_CONSTRAINT, 21, 4, 0x00, 0x00, 2, NO1, NULL, 0x00, 0x01, 
							2, NO2, NULL, 0x00, 0x02, 2, NO3, NULL, 0x00, 0x03, 2, NO4, NULL};

// AUTO SWAP 
char Parameter9_Message[] = {0x00, 0x03, 0x04, 43, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x00, WIDGET_RADIO, 10, chA, chu, cht, cho, SPACE, chS, chw, cha, chp, NULL, CHOICE_CONSTRAINT, 24,
							2, 0x00, 0x00, 9, chD, chi, chs, cha, chb, chl, che, chd, NULL, 0x00, 0x01, 8, 
							chE, chn, cha, chb, chl, che, chd, NULL};

		
MultiFrameMessage Parameter1, Parameter2, Parameter3;
MultiFrameMessage Parameter4, Parameter5, Parameter6;
MultiFrameMessage Parameter7, Parameter8, Parameter9, Parameter10;
MultiFrameMessage ParamOIDS;
MultiFrameMessage Menu0OID, Menu1OID, Menu2OID, MenuSet, MenuSet1;
MultiFrameMessage MenuName, MenuName0, MenuName1;
MultiFrameMessage ParameterProduct, ParameterBoard, ParameterSoftware, ParameterManu;
MultiFrameMessage ParamProductName, ParamBoardRev, ParamSoftwareRev, ParamManuName;
							
// from CAN.c

extern unsigned char mod_address;
extern unsigned char aes1_lock, aes2_lock, aes3_lock, aes4_lock, sdi_format;
extern unsigned char paes1_lock, paes2_lock, paes3_lock, paes4_lock, psdi_format;
extern unsigned char output1, output2, poutput1, poutput2;
extern unsigned char reboot_device;
extern unsigned char receptions, destination_address, message_type, message_type_response, length;
extern unsigned char flags, frame_count, mob_temp;
extern unsigned char allow_tx, command_response, initial_start;
extern unsigned long time_elasped, timer_constant;
unsigned char parameter_change = NO, parameter_refresh = PARAMETER_MIN;
extern unsigned char parameter_tx_complete = NO;
extern CanBuffer MOb_buffer[NO_MOb_buffers];

extern unsigned char MultiFrameMessageTransmission(MultiFrameMessage MessageTemp,
		 	  									char *message_buffer, unsigned char frames_transmitted);
void DATA_SETUP(void);
void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index);
void CAN_TX_TIMER(void);
extern void CANTX(unsigned char MOB_identifier);

/******************************************************************/
void READ_GS2975_STATUS(void)
{
 los = los_mask & PINA;		
 lock60 = lock60_mask & PINA;		
 //smpte =  SMPTE_mask & PING;		
 sd_hd =  SD_HD_mask & PIND;	
 ss = (PINA & (BIT3 | BIT2 | BIT1)) >> 1;
}
/******************************************************************
void PROCESS_SDI_LOCK_STATUS(void)
{
 sdi_format = HD_FORMAT;
 ss = SR_1G5;
 SR_270_LED_OFF;
 SR_1G5_LED_ON;
 SR_3G0_LED_OFF;
 NO_LOCK_LED_OFF;
 LOCK_LED_ON;
}
/******************************************************************/
void PROCESS_SDI_LOCK_STATUS(void)
{
 if (lock60 != 0){
	//PORTA |= LED_Y_mask;	 //the signal is valid yellow is on
	//PORTA &= ~LED_R_mask;	 //red is off
	NO_LOCK_LED_OFF;
	CD = 1;
	LOCK_LED_ON;
	BYPASS_MODE_OFF;
	DDO_MUTE_DISABLED;
 	DATA_NOT_CLOCK_ENABLED;
    
	if (sd_hd != 0){
	  //HD_LED_OFF;
	  sdi_format = SD_FORMAT;
	  if (los == 0){
		if (ss == SR_270){
	   	   SR_270_LED_ON;
	   	   SR_1G5_LED_OFF;
	   	   SR_3G0_LED_OFF;
		   }
		else{
		   ss = 0;
		   SR_270_LED_OFF;
	   	   SR_1G5_LED_OFF;
	   	   SR_3G0_LED_OFF;
		   }
		 }
	  else{
	    ss = 0;
	  	SR_270_LED_OFF;
	  	SR_1G5_LED_OFF;
	  	SR_3G0_LED_OFF;
	  	}
	  }
	  
	  else{
	 	//HD_LED_ON;
		sdi_format = HD_FORMAT;
		if (los == 0){
		  if (ss == SR_1G5){
	   	   SR_270_LED_OFF;
	   	   SR_1G5_LED_ON;
	   	   SR_3G0_LED_OFF;
		   }
		  else if (ss == SR_3G0){
	   	   SR_270_LED_OFF;
	   	   SR_1G5_LED_OFF;
	   	   SR_3G0_LED_ON;
		   }
		  else{
		   ss = 0;
		   SR_270_LED_OFF;
	   	   SR_1G5_LED_OFF;
	   	   SR_3G0_LED_OFF;
		   }
		  }
	    else{
		   ss = 0;
		   SR_270_LED_OFF;
	   	   SR_1G5_LED_OFF;
	   	   SR_3G0_LED_OFF;
		   }
		}
	}	
 else{
	//PORTA |= LED_R_mask;	 //the signal is not valid red is on
	//PORTA &= ~LED_Y_mask;	 //yellow is off
	NO_LOCK_LED_ON;
	LOCK_LED_OFF;
	//HD_LED_OFF;
	BYPASS_MODE_OFF;
	DDO_MUTE_ENABLED;
 	CD = 0;
	sdi_format = NO_LOCK;
	
	ss = 0;
	SR_270_LED_OFF;
	SR_1G5_LED_OFF;
	SR_3G0_LED_OFF;
		   
	}	 
}
/*****************************************************/
void PARAMETER_UPDATE(void)
{
 if (parameter_change == NO){
 	if (sdi_format != psdi_format){
 	   parameter_refresh = SDI_FORMAT;
	   parameter_change = YES;
	   psdi_format = sdi_format;
	   }
 	else if (ss != pss){
 	   parameter_refresh = SAMPLE_RATE;
	   parameter_change = YES;
	   pss = ss;
	   }
 	else if (output1 != poutput1){
 	   parameter_refresh = OUTPUT1;
	   parameter_change = YES;
	   poutput1 = output1;
	   output1 = 0;		  //always data
	   }
 	else if (output2 != poutput2){
 	   parameter_refresh = OUTPUT2;
	   parameter_change = YES;
	   poutput2 = output2;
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
   
   *(ParamBoardRev_Message+8) = board_revision;
      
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
   
   temp = sizeof(Parameter7_Message);
   Parameter7.length = temp;
   Parameter7.CRC = getMessageCrc(Parameter7_Message, Parameter7.length, 0);
   
   temp = sizeof(Parameter8_Message);
   Parameter8.length = temp;
   Parameter8.CRC = getMessageCrc(Parameter8_Message, Parameter8.length, 0);
   
   temp = sizeof(Parameter9_Message);
   Parameter9.length = temp;
   Parameter9.CRC = getMessageCrc(Parameter9_Message, Parameter9.length, 0);
   
   temp = sizeof(Parameter10_Message);
   Parameter10.length = temp;
   Parameter10.CRC = getMessageCrc(Parameter10_Message, Parameter10.length, 0);
  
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
	   	  length = 6;
		  MOb_buffer[9].buffer[0] = 0x00; // return code
		  // OID for which the value will be provided
		  MOb_buffer[9].buffer[1] = 0x02;
		  MOb_buffer[9].buffer[2] = 0x01; // Device Name OID = 2.1
		  // data field length  = 1
		  MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
		  // value
		  MOb_buffer[9].buffer[4] = 0x00;
		  MOb_buffer[9].buffer[5] = 0x00;
		    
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
			
			if (parameter_refresh == SDI_FORMAT){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 6;
		 	   MOb_buffer[9].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[9].buffer[1] = 0x02;
			   MOb_buffer[9].buffer[2] = 0x01;
			   // data field length  = 2
		 	   MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   if (sdi_format == SD_FORMAT){  // SDI FORMAT
			   	  MOb_buffer[9].buffer[4] = 0x00;
			   	  MOb_buffer[9].buffer[5] = 0x01;  // SD
			   	  }
			   else if (sdi_format == HD_FORMAT){  
			   	  MOb_buffer[9].buffer[4] = 0x00;
			   	  MOb_buffer[9].buffer[5] = 0x02;  // HD
			   	  }
			   else{
			      MOb_buffer[9].buffer[4] = 0x00;
			   	  MOb_buffer[9].buffer[5] = 0x00;  // NO LOCK
				  }
			   
			   }
		    
			else if (parameter_refresh == SAMPLE_RATE){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 6;
		 	   MOb_buffer[9].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[9].buffer[1] = 0x02;
			   MOb_buffer[9].buffer[2] = 0x02;
			   // data field length  = 2
		 	   MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   if (ss == SR_1G5){
		   	   	  MOb_buffer[9].buffer[4] = 0x00;
			   	  MOb_buffer[9].buffer[5] = 0x02;  // YES
			   	  }
			   else if (ss == SR_3G0){
		   	   	  MOb_buffer[9].buffer[4] = 0x00;
			   	  MOb_buffer[9].buffer[5] = 0x03;  // YES
			   	  }
			   else if (ss == SR_270){
		   	   	  MOb_buffer[9].buffer[4] = 0x00;
			   	  MOb_buffer[9].buffer[5] = 0x01;  // YES
			   	  }
			   else{
			      ss = 0;
				  MOb_buffer[9].buffer[4] = 0x00;
			   	  MOb_buffer[9].buffer[5] = 0x00;  // NO
			   	  }
			   }
		    
			else if (parameter_refresh == OUTPUT1){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 6;
		 	   MOb_buffer[9].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[9].buffer[1] = 0x03;
			   MOb_buffer[9].buffer[2] = 0x01;
			   // data field length  = 2
		 	   MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   if (output1 == CLOCK){
		   	   	  MOb_buffer[9].buffer[4] = 0x00;
			   	  MOb_buffer[9].buffer[5] = 0x00;  // YES
			   	  }
			   else{
			      MOb_buffer[9].buffer[4] = 0x00;
			   	  MOb_buffer[9].buffer[5] = 0x00;  // NO
			   	  }
			   }
		     else if (parameter_refresh == OUTPUT2){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 6;
		 	   MOb_buffer[9].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[9].buffer[1] = 0x03;
			   MOb_buffer[9].buffer[2] = 0x02;
			   // data field length  = 2
		 	   MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   if (output2 == CLOCK){
		   	   	  MOb_buffer[9].buffer[4] = 0x00;
			   	  MOb_buffer[9].buffer[5] = 0x01;  // YES
			   	  }
			   else{
			      MOb_buffer[9].buffer[4] = 0x00;
			   	  MOb_buffer[9].buffer[5] = 0x00;  // NO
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
		 message_type_response = (CANMSG_RESPONSE | message_type);
		 
		 // return code
		 MOb_buffer[9].buffer[0] = 0x00; 
		 // number of parameters = 10
		 MOb_buffer[9].buffer[1] = 0x00; 
		 MOb_buffer[9].buffer[2] = 5;
		 //MOb_buffer[9].buffer[2] = 0x02; 
		  
		 break;
	case CANMSG_GET_PARAM_OIDS:
		 message_type_response = (CANMSG_RESPONSE | message_type);
		 
		 if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){
		 	frame_count = MultiFrameMessageTransmission(ParamOIDS, ParamOIDS_Message, frame_count);
			mob_temp = MOB_index;
			}
		 else
		 	 ERROR_LED_ON;
		 break;
	case CANMSG_GET_DESCRIPTOR:
		 message_type_response = (CANMSG_RESPONSE | message_type);
		 if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter1, Parameter1_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter2, Parameter2_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter3, Parameter3_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter4, Parameter4_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter5, Parameter5_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter10, Parameter10_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){ 
		 	frame_count = MultiFrameMessageTransmission(ParameterProduct, ParameterProduct_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){ 
		 	frame_count = MultiFrameMessageTransmission(ParameterManu, ParameterManu_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){ 
		 	frame_count = MultiFrameMessageTransmission(ParameterBoard, ParameterBoard_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x08)){ 
		 	frame_count = MultiFrameMessageTransmission(ParameterSoftware, ParameterSoftware_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter6, Parameter6_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter7, Parameter7_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter8, Parameter8_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){ 
		 	frame_count = MultiFrameMessageTransmission(Parameter9, Parameter9_Message, frame_count);
		 	mob_temp = MOB_index;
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
		 	MOb_buffer[9].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[9].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		 	if (sdi_format == HD_FORMAT){  // SDI FORMAT
			   MOb_buffer[9].buffer[4] = 0x00;
			   MOb_buffer[9].buffer[5] = 0x02;  // HD
			   }
			else if (sdi_format == SD_FORMAT){  
			   MOb_buffer[9].buffer[4] = 0x00;
			   MOb_buffer[9].buffer[5] = 0x01;  // SD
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
		 	if (ss == SR_1G5){ 
			   MOb_buffer[9].buffer[4] = 0x00;
			   MOb_buffer[9].buffer[5] = 0x02;  // YES
			   }
			else if (ss == SR_3G0){ 
			   MOb_buffer[9].buffer[4] = 0x00;
			   MOb_buffer[9].buffer[5] = 0x03;  // YES
			   }
			else if (ss == SR_270){ 
			   MOb_buffer[9].buffer[4] = 0x00;
			   MOb_buffer[9].buffer[5] = 0x01;  // YES
			   }
			else{
			   ss = 0;
			   MOb_buffer[9].buffer[4] = 0x00;
			   MOb_buffer[9].buffer[5] = 0x00;  // NO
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
		 	
			MOb_buffer[9].buffer[4] = 0x00;
			MOb_buffer[9].buffer[5] = output1;  // output1 always data
									   
/*			if (select1 == OUTPUT1){  // AES1 SELECTOR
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
			   }*/
			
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
			MOb_buffer[9].buffer[4] = 0x00;
			MOb_buffer[9].buffer[5] = output2; //group_sel1;  // GROUP 1 SELECTOR
			
			   
/*		 	if (select2 == OUTPUT1){  // AES1 SELECTOR
			   MOb_buffer[9].buffer[4] = 0x00;
			   MOb_buffer[9].buffer[5] = 0x00;  // OUTPUT1
			   }
			else if (select2 == OUTPUT2){
			   MOb_buffer[9].buffer[4] = 0x00;
			   MOb_buffer[9].buffer[5] = 0x01;  // OUTPUT2
			   }
			else if (select2 == OUTPUT2){
			   MOb_buffer[9].buffer[4] = 0x00;
			   MOb_buffer[9].buffer[5] = 0x01;  // OUTPUT2
			   }
			else{  
			   MOb_buffer[9].buffer[4] = 0x00;
			   MOb_buffer[9].buffer[5] = 0x00;  // OUTPUT1
			   }*/
			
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
			MOb_buffer[9].buffer[4] = 0x00;
			MOb_buffer[9].buffer[5] = 0x00;//group_sel2;  // GROUP 2 SELECTOR
			   
//		 	if (eq1_active == YES){
//		   	   MOb_buffer[9].buffer[4] = 0x00;
//			   MOb_buffer[9].buffer[5] = 0x01;  // ENABLED
//			   }
//			else{
//			   MOb_buffer[9].buffer[4] = 0x00;
//			   MOb_buffer[9].buffer[5] = 0x00;  // DISABLED
//			   }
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
		 	if (auto_swap == YES){
		   	   MOb_buffer[9].buffer[4] = 0x00;
			   MOb_buffer[9].buffer[5] = 0x01;  // ENABLED
			   }
			else{
			   MOb_buffer[9].buffer[4] = 0x00;
			   MOb_buffer[9].buffer[5] = 0x00;  // DISABLED
			   }
			}
		 
		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){ 
		 	  frame_count = MultiFrameMessageTransmission(ParamProductName, ParamProductName_Message, frame_count);
		 	  mob_temp = MOB_index;
		 	  }

		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){ 
		 	  frame_count = MultiFrameMessageTransmission(ParamManuName, ParamManuName_Message, frame_count);
		 	  mob_temp = MOB_index;
		 	  }

		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){ 
		      frame_count = MultiFrameMessageTransmission(ParamBoardRev, ParamBoardRev_Message, frame_count);
		 	  mob_temp = MOB_index;
		 	  }

		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x08)){ 
		      frame_count = MultiFrameMessageTransmission(ParamSoftwareRev, ParamSoftwareRev_Message, frame_count);
		 	  mob_temp = MOB_index;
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
		 	//MOb_buffer[9].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			//MOb_buffer[9].buffer[5] = MOb_buffer[MOB_index].buffer[5];  
			
			MOb_buffer[9].buffer[4] = 0x00;
			MOb_buffer[9].buffer[5] = 0x00;  
			output1 = 0x00; // always data
					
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
			MOb_buffer[9].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			MOb_buffer[9].buffer[5] = MOb_buffer[MOB_index].buffer[5];  
			//group_sel1 
			output2 = MOb_buffer[MOB_index].buffer[5];
			//audio1 = group_sel1 << 1;
			//group_sel1 = audio1;
					
//			   
//		 	if ((MOb_buffer[MOB_index].buffer[4] == 0x00) && (MOb_buffer[MOB_index].buffer[5] == 0x00)){
//		 	   select2 = OUTPUT1;
//			   MOb_buffer[9].buffer[4] = 0x00;
//			   MOb_buffer[9].buffer[5] = 0x00;  // OUTPUT1
//			   }
//			else if((MOb_buffer[MOB_index].buffer[4] == 0x00) && (MOb_buffer[MOB_index].buffer[5] == 0x01)){
//			   select2 = OUTPUT2;
//			   MOb_buffer[9].buffer[4] = 0x00;
//			   MOb_buffer[9].buffer[5] = 0x01;  // OUTPUT2
//			   }
//			else{
//		 	   select2 = OUTPUT1;
//			   MOb_buffer[9].buffer[4] = 0x00;
//			   MOb_buffer[9].buffer[5] = 0x00;  // OUTPUT1
//			   }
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
			MOb_buffer[9].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			MOb_buffer[9].buffer[5] = MOb_buffer[MOB_index].buffer[5];  
			//group_sel2 
			audio2 = MOb_buffer[MOB_index].buffer[5];
			//audio2 = group_sel2 << 1;
			//group_sel2 = audio2;
			
			
//		 	if ((MOb_buffer[MOB_index].buffer[4] == 0x00) && (MOb_buffer[MOB_index].buffer[5] == 0x0)){
//		 	   eq1_active = NO;
//			   peq1_active = NO;
//			   MOb_buffer[9].buffer[4] = 0x00;
//			   MOb_buffer[9].buffer[5] = 0x00;  // DISABLED
//			   }
//			else{
//			   eq1_active = YES;
//			   peq1_active = YES;
//			   MOb_buffer[9].buffer[4] = 0x00;
//			   MOb_buffer[9].buffer[5] = 0x01;  // ENABLED
//			   }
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
			MOb_buffer[9].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			MOb_buffer[9].buffer[5] = MOb_buffer[MOB_index].buffer[5];  
			auto_swap = MOb_buffer[MOB_index].buffer[5];
			
//		 	if ((MOb_buffer[MOB_index].buffer[4] == 0x00) && (MOb_buffer[MOB_index].buffer[5] == 0x0)){
//		 	   eq2_active = NO;
//			   peq2_active = NO;
//			   MOb_buffer[9].buffer[4] = 0x00;
//			   MOb_buffer[9].buffer[5] = 0x00;  // DISABLED
//			   }
//			else{
//			   eq2_active = YES;
//			   peq2_active = YES;
//			   MOb_buffer[9].buffer[4] = 0x00;
//			   MOb_buffer[9].buffer[5] = 0x01;  // ENABLED
//			   }
			}
		 else
		 	 ERROR_LED_ON;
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
		 	  ERROR_LED_ON;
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
		 	frame_count = MultiFrameMessageTransmission(Menu2OID, Menu2OID_Message, frame_count);
		 	mob_temp = MOB_index;
		 	}
		 else {
		 	  ERROR_LED_ON;
			  } 
		 break;
	case CANMSG_REBOOT:
		 message_type_response = (CANMSG_RESPONSE | message_type);
		 length = 1;
		 frame_count = 0;
		 // return code
		 MOb_buffer[9].buffer[0] = 0x00; 
		 reboot_device = YES;
		 break;
	
	default:
	 	ERROR_LED_ON;
		}
}
		
  