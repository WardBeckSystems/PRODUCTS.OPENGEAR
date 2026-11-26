// M6202A.C

//#include <iom128v.h>
#include <ioCAN128v.h>
#include <macros.h>
#include "common.h"
#include "M6202.h"
#include "CANmsg.h"
#include "common.h"
#include "paramdef.h"
#include "OpenGear.h"
#include "CAN.h"

unsigned char ALTERA1, ALTERA2, ALTERA3, ALTERA4, ALTERA5, ALTERA6;
unsigned char ALTERA7, ALTERA8, ALTERA9, ALTERA10, ALTERA11, ALTERA12;
unsigned char ALTERA13, ALTERA14, ALTERA15, ALTERA16, ALTERA17, ALTERA18;

unsigned char pALTERA13 = 0x00;

unsigned char rc_byp=0, smpte=0, sd_hd=0, lock60=0;
unsigned char group_sel1 = GROUP1, group_sel2 = GROUP1;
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
unsigned char cat_input1 = 0x31;
unsigned char cat_input2 = 0x32;
unsigned char DD_located = NO;
unsigned char E_located = NO;
unsigned char pod31_mode = 0;
unsigned char auto_swap = NO;
unsigned char dolby_off_110 = NO;
unsigned char compressed_set2 = NO;

unsigned char aes1_led, aes2_led, aes3_led, aes4_led;
unsigned char Dolby_card_installed = NO, pDolby_card_installed;

unsigned char psdi_format = 0, paes1_lock = 0, paes2_lock = 0, paes3_lock = 0, paes4_lock = 0;

unsigned char pgroup_sel1, pgroup_sel2;
unsigned char ppod31_mode, pauto_swap;

extern unsigned char group_sel2, group_sel2;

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
void READ_GS1560_STATUS(void);
void PROCESS_SDI_LOCK_STATUS(void);
void PROCESS_DIP_SWITCHES(void);
void PROCESS_AUDIO_FORMAT(void);


extern void wait(int time);
extern unsigned char INVERT_DATA(unsigned char data);
unsigned char board_revision = SPACE;


char MenuName_Message[] = {0x00, 0x00, 0x00, 10, chC, cha, chr, chd, SPACE, chI, chn, chf, cho, NULL}; 
char MenuName1_Message[] = {0x00, 0x01, 0x00, 14, chC, cha, chr, chd, SPACE, chS, che, cht, cht, chi, chn, chg, chs, NULL}; 
char MenuName0_Message[] = {0x00, 0x0, 0x01, 12, chC, cha, chr, chd, SPACE, chS, cht, cha, cht, chu, chs, NULL}; 
char Menu2OID_Message[] = {0x00, 0x01, 0x00, 4, 0x03, 0x01, 0x03, 0x02, 0x03, 0x03, 0x03, 0x04}; 
char Menu1OID_Message[] = {0x00, 0x00, 0x01, 6, 0x02, 0x01, 0x02, 0x02, 0x02, 0x03, 0x02, 0x04, 0x02, 0x05, 0x02, 0x06}; 
char Menu0OID_Message[] = {0x00, 0x00, 0x00, 4, 0x01, 0x05, 0x01, 0x06, 0x01, 0x07, 0x01, 0x08}; 

char MenuSet_Message[] = {0x00, 0x00, 0x00, 7, chS, cht, cha, cht, chu, chs, NULL};
char MenuSet1_Message[] = {0x00, 0x01, 0x00, 8, chC, cho, chn, cht, chr, cho, chl, NULL};

char ParamOIDS_Message[] = {0x00, 0x00, 0x00, 14, 0x02, 0x01, 0x02, 0x02, 0x02, 0x03, 0x02, 0x04,
	 					    0x02, 0x05, 0x02, 0x06, 0x01, 0x05, 0x01, 0x06, 0x01, 0x07, 0x01, 0x08, 0x03, 0x01,
							0x03, 0x02, 0x03, 0x03, 0x03, 0x04}; 

//char ParamOIDS_Message[] = {0x00, 0x00, 0x00, 6, 0x02, 0x01, 0x02, 0x02, 0x03, 0x01, 0x03, 0x02,
//	 					    0x03, 0x03, 0x03, 0x04}; 
							
char ParamProductName_Message[] = {0x00, 0x01, 0x05, 7, chM, NO6, NO2, NO0, NO2, chA, NULL};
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
// AES1
char Parameter2_Message[] = {0x00, 0x02, 0x02, 46, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
		 	  				0x00, WIDGET_NONE, 5, chA, chE, chS, NO1, NULL, CHOICE_CONSTRAINT, 32,
							3, 0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 0x00, 0x01, 7, 
							chL, cho, chc, chk, che, chd, NULL, 0x00, 0x02, 6, chD, cho, chl, chb, chy, NULL};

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
							
							
// MODE 
char Parameter6_Message[] = {0x00, 0x03, 0x01, 35, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x00, WIDGET_RADIO, 5, chM, cho, chd, che, NULL, CHOICE_CONSTRAINT, 21,
							4, 0x00, 0x00, 2, NO1, NULL, 0x00, 0x01, 2, NO2, NULL, 0x00, 0x02, 2, NO3, NULL,
							0x00, 0x03, 2, NO4, NULL};

// FIRST GROUP SELECTOR
char Parameter7_Message[] = {0x00, 0x03, 0x02, 46, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
		 	  				0x00, WIDGET_RADIO, 16, chG, chr, cho, chu, chp, NO1, SPACE, chS, che, chl, che, 
							chc, cht, cho, chr, NULL, CHOICE_CONSTRAINT, 21, 4, 0x00, 0x00, 2, NO1, NULL, 0x00, 0x01, 
							2, NO2, NULL, 0x00, 0x02, 2, NO3, NULL, 0x00, 0x03, 2, NO4, NULL};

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
extern unsigned char reboot_device;
extern unsigned char receptions, destination_address, message_type, message_type_response, length;
extern unsigned char flags, frame_count, mob_temp;
extern unsigned char allow_tx, command_response, initial_start;
extern unsigned long time_elasped, timer_constant;
extern unsigned char parameter_change = NO, parameter_refresh = PARAMETER_MIN;
extern unsigned char parameter_tx_complete = NO;
extern CanBuffer MOb_buffer[NO_MOb_buffers];

extern unsigned char MultiFrameMessageTransmission(MultiFrameMessage MessageTemp,
		 	  									char *message_buffer, unsigned char frames_transmitted);
void DATA_SETUP(void);
void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index);
void CAN_TX_TIMER(void);
extern void CANTX(unsigned char MOB_identifier);

/**********************************************************************/
//With respect to the ALTERA
//Altera 0 = SD data in (atmel output) (C,0)
//Altera 1 = SD data out (atmel input) (C,1)
//Altera 2 through 3 = SD res 3 through 4 (C,2 - C,3)
//Altera 4 = SD reset global (C,4)
//Altera 5 = SD sclk (C,5)
//Altera 6 = SD strobe for shift in (C,6)
//Altera 7 = SD strobe for shift out (C,7)
//Altera 8 = SD reserved (B,0)
//Altera 9 = previously SD data in (atmel output) now metadata from CAT552 (B,1)
//Altera 10 = previously SD data out (atmel input) now metadata from CAT552 (B,2)
//Altera 11 = HD/SD bit 0 - previously HD group sel0 (B,3)
//Altera 12 = HD/SD bit 1 - previously HD group sel1 (B,4)
//Altera 13 = HD/SD bit 2 - previously HD group swap (B,5)
//Altera 14 = HD (B,6)
//Altera 15 is sd/hd demux select (B,7)

/*****************************************************************/
// dolby_upper = (RESET_552, OS1, OS0, CAT1   CAT0, MAP1, MAP0, PRG2)
// dolby_lower = (PRG1, PRG0, DLM2, DLM1  DLM0, PLE, PLS, PGP)
// CAT1/0 - indicates which input is routed to the CAT552
// OS1/0 - indicates the output select mode
void DOLBY_INITIALIZATION(void)
{
  dolby_upper = 0xFF;		   //
  dolby_upper &= ~BIT6;		   //OS1
  dolby_upper &= ~BIT5;		   //OS0
  dolby_upper &= ~BIT4;		   //CAT1
  dolby_upper &= ~BIT3;		   //CAT0
    
  dolby_lower = 0xFF;		   //
  
}
/*******END OF DOLBY SUBROUTINES**********************************/
/*************************************************************************/
void ALTERA_RESET(unsigned int delay)
{
 
 PORTG |= altera_reset;	   	 // altera in reset
 
 while (delay != 0){
  WDR();
  delay--;
  }
 
  PORTG &= ~altera_reset;	// altera out of reset
  PORTA |= 0xF8; 			//SET SD RESETS
}
/*****************************************************************/
// call this routine to write to the audio reciever
void ALTERA_write(void)
{
 //STROBE_WRITE_LOW;
 //STROBE_WRITE_HIGH;
 //STROBE_WRITE_LOW;
 unsigned char group_data, reset_data_upper, reset_data_lower;
 unsigned int reset_data;
 
// group_data = group_sel1 | (group_sel2 << 3);
 group_data = audio1 | (audio2 <<3) | (dolby_off_110 << 6);
 
 //RESET_VECTOR1 = 0x1F;
 
 reset_data = RESET_VECTOR1;
 reset_data = reset_data << 5;
 reset_data = reset_data | RESET_VECTOR;
 
 reset_data_lower = reset_data & 0x00FF;
 reset_data_upper = (reset_data >> 8) & 0x00FF;

/* 
 if (!os)
 	dolby_upper &= ~BIT5;
 else
    dolby_upper |= BIT5;
	
 if (!cat_input)
 	dolby_upper &= ~BIT6;
 else
    dolby_upper |= BIT6;
*/	

 dolby_upper &= ~(BIT6 | BIT5 | BIT4 | BIT3);
 dolby_upper = dolby_upper | (pod31_mode << 5);
 
 if (auto_swap){  // if auto swap is selected use 2nd compressed signal else use 1st
 	if (compressed_set2)
	   dolby_upper = dolby_upper | ((cat_input2-0x31) << 3);
	else
	   dolby_upper = dolby_upper | ((cat_input1-0x31) << 3);
	}	
 else
 	dolby_upper = dolby_upper | ((cat_input1-0x31) << 3);
 
 write_data(dolby_upper);
 write_data(dolby_lower);
 write_data(reset_data_upper);
 write_data(reset_data_lower);
 write_data(AUDIO_INFORMATION);
 write_data(group_data);
 
 STROBE_WRITE_LOW;
 STROBE_WRITE_HIGH;
 STROBE_WRITE_LOW;
}
/******************************************************************/
 // call this routine to reads the ALTERA data
 // 18 BYTES of data
 // ALTERA 1-6 are for the first group of audio
 
 // ALTERA 1-4 are audio sample counts
 // ALTERA 5 
 // ALTERA 6 is alignment check
 
 // ALTERA 7-12 are for the second group of audio
 
 // ALTERA 7-10 are audio sample counts
 // ALTERA 11 
 // ALTERA 12 is alignment check
 
 // ALTERA 13-18 aux
 
 // ALTERA 13 is the DIP SWITCH settings
 // ALTERA 14-16 
 // ALTERA 17 
 // ALTERA 18 is alignment check
 
 
void ALTERA_read(void)
{
 STROBE_READ_LOW;
 STROBE_READ_HIGH;
 STROBE_READ_LOW;
 
 ALTERA1 = read_data();
 ALTERA2 = read_data();
 ALTERA3 = read_data();
 ALTERA4 = read_data();
 ALTERA5 = read_data();
 ALTERA6 = read_data();
 
 STROBE_READ_LOW;
 STROBE_READ_HIGH;
 STROBE_READ_LOW;
 
 ALTERA7 = read_data1();
 ALTERA8 = read_data1();
 ALTERA9 = read_data1();
 ALTERA10 = read_data1();
 ALTERA11 = read_data1();
 ALTERA12 = read_data1();
 
 STROBE_READ_LOW;
 STROBE_READ_HIGH;
 STROBE_READ_LOW;
 
 ALTERA13 = read_data2();
 ALTERA14 = read_data2();
 ALTERA15 = read_data2();
 ALTERA16 = read_data2();
 ALTERA17 = read_data2();
 ALTERA18 = read_data2();
 
}
/******** THIS IS THE END OF THE ALTERA SUBROUTINES ***************/
/******************************************************************/
void READ_GS1560_STATUS(void)
{
 rc_byp = RC_BYP_mask & PINE;		
 lock60 = lock60_mask & PIND;		
 smpte =  SMPTE_mask & PING;		
 sd_hd =  SD_HD_mask & PIND;		
}
/******************************************************************/
void PROCESS_SDI_LOCK_STATUS(void)
{
 if ((rc_byp != 0) && (lock60 != 0) && (smpte != 0)){
	//PORTA |= LED_Y_mask;	 //the signal is valid yellow is on
	//PORTA &= ~LED_R_mask;	 //red is off
	ERROR_LED_OFF;
	CD = 1;
	SD_LED_ON;
	if (sd_hd != 0){
	 	HD_LED_OFF;
		sdi_format = SD_FORMAT;
		}
	else{
	 	HD_LED_ON;
		sdi_format = HD_FORMAT;
		}
	}	 	  	 	   	  	  
 else{
	//PORTA |= LED_R_mask;	 //the signal is not valid red is on
	//PORTA &= ~LED_Y_mask;	 //yellow is off
	ERROR_LED_ON;
	SD_LED_OFF;
	HD_LED_OFF;
	CD = 0;
	sdi_format = NO_LOCK;
	}	 
}
/******************************************************************/
void PROCESS_HD_SD_CONTROL(void)
{
 //Is it SD(1) or HD(0) from GS1559    
 if (sd_hd != HD){
	PORTC |= BIT0;					//SET ALTERA15 TO SELECT SD
	PORTG &= ~BIT20_10_mask;		//10 bit mode
	}
 else{
	PORTC &= ~BIT0;					//CLEAR ALTERA15 TO SELECT HD
	PORTG |= BIT20_10_mask;	    	//20 bit mode
	}	
}
/*************************************************************************/
// 		ERROR CHECKING FUNCTIONS
/*************************************************************************/
void ALTERA_IN_NORMAL_OPERATION(void)
{
 PORTG &= ~altera_reset;		  //ALTERA NOT IN CONFIG MODE (ALTERA_RESET = 0)
 }
void ALTERA_IN_RESET(void)
{
 PORTG |= altera_reset;		  	  //ALTERA IN CONFIG MODE (ALTERA_RESET = 1)
}
void CD_DETECTED_ALTERA_IN_NORMAL_OPERATION(void)
{
 PORTB |= 0x40;			  //ALTERA10 SWITCH CONTROLLED (ALTERA10 = 1)
}
void CD_NOT_DETECTED_ALTERA_IN_RESET(void)
{
 PORTB &= ~0x40;		  //ALTERA10 SWITCH CONTROLLED (ALTERA10 = 0)
}
void RESET_VECTOR_init(void)
{
// PORTC = PORTC & RESET_MASK;		// SET RESET VECTORS TO 0
   PORTA = PORTA & RESET_MASK;		// SET RESET VECTORS TO 0   
}
/***************************************************************************/
unsigned char TRANSLATE_RESET_VECTOR(unsigned char error1, unsigned char error2, unsigned char error3, unsigned char error4, unsigned char error5, unsigned char error6)
{
 unsigned char data;
 
 //RESET_VECTOR = 0x0F;			   //assume no errors
 data = 0x0F;
 
 if (error1 == 0)				   //error has occurred if error1=0
 	//RESET_VECTOR &= ~0x01;		   //altera0
	data &= ~BIT0;
 if (error2 == 0)				   //error has occurred if error2=0
 	//RESET_VECTOR &= ~0x02;		   //altera1
	data &= ~BIT1;
 if (error3 == 0)				   //error has occurred if error3=0
 	//RESET_VECTOR &= ~0x04;		   //altera2
	data &= ~BIT2;
 if (error4 == 0)				   //error has occurred if error4=0
 	//RESET_VECTOR &= ~0x08;		   //altera3
	data &= ~BIT3;

 //if ((data & 0x0F) != 0x0F){
 if ((error5 == 0) || (error6 == 0)){
	data &= ~BIT4;
	reset_enable = YES;
	reset_counter = 255;
	}
 else if ((reset_enable == YES) && (reset_counter != 0)){
 	reset_counter--;
	}
 else{
    data |= BIT4;
	reset_enable = NO;
	}
	
 return data;
}
/***************************************************************************/
unsigned char TRANSLATE_RESET_VECTOR1(unsigned char error1, unsigned char error2, unsigned char error3, unsigned char error4, unsigned char error5, unsigned char error6)
{
 unsigned char data;
 
 //RESET_VECTOR = 0x0F;			   //assume no errors
 data = 0x0F;
 
 if (error1 == 0)				   //error has occurred if error1=0
 	//RESET_VECTOR &= ~0x01;		   //altera0
	data &= ~BIT0;
 if (error2 == 0)				   //error has occurred if error2=0
 	//RESET_VECTOR &= ~0x02;		   //altera1
	data &= ~BIT1;
 if (error3 == 0)				   //error has occurred if error3=0
 	//RESET_VECTOR &= ~0x04;		   //altera2
	data &= ~BIT2;
 if (error4 == 0)				   //error has occurred if error4=0
 	//RESET_VECTOR &= ~0x08;		   //altera3
	data &= ~BIT3;

 if ((error5 == 0) || (error6 == 0)){
	data &= ~BIT4;
	reset_enable1 = YES;
	reset_counter1 = 255;
	}
 else if ((reset_enable1 == YES) && (reset_counter1 != 0)){
 	reset_counter1--;
	}
 else{
    data |= BIT4;
	reset_enable1 = NO;
	}
	
 return data;
}
/*********************************************************************/
void CONFIGURE_ALTERA(void)
{
 ALTERA_IN_RESET();
 //CD_NOT_DETECTED_ALTERA_IN_RESET();
 //RESET_VECTOR_init();
 wait(10);
 ALTERA_IN_NORMAL_OPERATION();
}
/********************************************************************/
//	data1 = the current status of the REGISTER to be modified
//  mask = the bits within the register not to be modified
//  returns the modified value of the REGISTER with RESET_VECTOR
//  e.g. PORTD=PROCESS_RESET_VECTOR(PORTD, MASK1);

unsigned char PROCESS_RESET_VECTOR(unsigned char data1, unsigned char mask)
{
 data1 = (data1 & mask) | RESET_VECTOR; 	 		// isolate bits with mask
 
 return data1;
}
/*********************************************************************/
// data = the current status of the REGISTER that contains the ALIGNMENT DATA
// ALIGNMENT_MASK = allows to isolate the data to be compared with ALIGNMENT DATA
// returns the 1 if data is correct, 0 if incorrect
// e.g. ERROR=ALIGNMENT_CHECK(ALTERA1);

unsigned char ALIGNMENT_CHECK(unsigned char data)
{
 unsigned char i = 1;
 
 if ((data & ALIGNMENT_MASK) != ALIGNED_DATA)
 	i = 0; 	 				 // an error has occurred
	
 return i;
}
/*********************************************************************/
// This routine debounces the ALIGNMENT CHECK reception 0xA0. If it
// do not receive the correct data on numerous occasions 
// thus becoming unstable than the altera is considered 
// not to be functioning and must be re_configured.

void PROCESS_ALIGNMENT_CHECK(void)
{
  	 
	if ((RESET2 == 0) && (switch2 == 0))
 		{
		 // Hold altera in RESET with altera10
		 // switch2 = 0, then 0xA0 has not been received in ALTERA6 byte
		 //CONFIGURE_ALTERA();
		 RESET2 = 1;			  	   	 //ALTERA HAS BEEN RESET
		 error2_counter = 0;			 //reset counter
		 }
	else if ((RESET2 == 1) && (switch2 == 0))
		 {
		 // if the altera never aligns re-configure
		 if (error2_counter == ERROR2_DEBOUNCE)
		 	RESET2 = 0;
		 else 
		 	error2_counter++;  //increment counter
		 }
	else if ((RESET2 == 1) && (switch2 == 1))
		 {
	 	 // Do not hold altera in RESET with altera10
		 // if switch2 = 1, then 0xA0 has been received in ALTERA6 byte
		 RESET2 = 0;			 //ALTERA HAS BEEN (RE-)ALIGNED
		 }
}	
/*********************************************************************/
// This routine debounces the ALIGNMENT CHECK reception 0xA0. If it
// do not receive the correct data on numerous occasions 
// thus becoming unstable than the altera is considered 
// not to be functioning and must be re_configured.

void PROCESS_ALIGNMENT_CHECK2(void)
{
  	 
	if ((RESET2_2 == 0) && (switch2_2 == 0))
 		{
		 // Hold altera in RESET with altera10
		 // switch2 = 0, then 0xA0 has not been received in ALTERA6 byte
		 //CONFIGURE_ALTERA();
		 RESET2_2 = 1;			  	   	 //ALTERA HAS BEEN RESET
		 error2_2_counter = 0;			 //reset counter
		 }
	else if ((RESET2_2 == 1) && (switch2_2 == 0))
		 {
		 // if the altera never aligns re-configure
		 if (error2_2_counter == ERROR2_DEBOUNCE)
		 	RESET2_2 = 0;
		 else 
		 	error2_2_counter++;  //increment counter
		 }
	else if ((RESET2_2 == 1) && (switch2_2 == 1))
		 {
	 	 // Do not hold altera in RESET with altera10
		 // if switch2 = 1, then 0xA0 has been received in ALTERA6 byte
		 RESET2_2 = 0;			 //ALTERA HAS BEEN (RE-)ALIGNED
		 }
}	
/*********************************************************************/
// This routine debounces the SAMPLE COUNT COMPARE. If the difference
// remains too great for many reads than send the data to the RESET_VECTOR

void PROCESS_SAMPLE12_COMPARE(void)
{
  	 
	if ((RESET3 == 0) && (switch3 == 0))
 		{
		 // Hold altera in RESET with altera10
		 // switch3 = 0, then sample compare is difference is
		 // too large
		 //CONFIGURE_ALTERA();
		 RESET3 = 1;			  	   	 //ALTERA HAS BEEN RESET
		 error3_counter = 0;			 //reset counter
		 ERROR3 = 0;		  				 //ERROR HAS OCCURRED
		 }
	else if ((RESET3 == 1) && (switch3 == 0))
		 {
		 // if the difference is still too large reset again
		 if (error3_counter == ERROR3_DEBOUNCE)
		 	RESET3 = 0;
		 else 
		 	error3_counter++;  //increment counter
		 }
	else if ((RESET3 == 1) && (switch3 == 1))
		 {
	 	 // Do not hold altera in RESET with altera10
		 // if switch3 = 1, and the difference is within tolerance
		 RESET3 = 0;			//ALTERA is within tolerance
		 ERROR3 = 1;			//ERROR HAS NOT OCCURRED
		 }
}
/*********************************************************************/
// This routine debounces the SAMPLE COUNT COMPARE. If the difference
// remains too great for many reads than send the data to the RESET_VECTOR

void PROCESS_SAMPLE34_COMPARE(void)
{
  	 
	if ((RESET4 == 0) && (switch4 == 0))
 		{
		 // Hold altera in RESET with altera10
		 // switch3 = 0, then sample compare is difference is
		 // too large
		 //CONFIGURE_ALTERA();
		 RESET4 = 1;			  	   	 //ALTERA HAS BEEN RESET
		 error4_counter = 0;			 //reset counter
		 ERROR4 = 0;		  				 // ERROR HAS OCCURRED
		 }
	else if ((RESET4 == 1) && (switch4 == 0))
		 {
		 // if the difference is still too large reset again
		 if (error4_counter == ERROR4_DEBOUNCE)
		 	RESET4 = 0;
		 else 
		 	error4_counter++;  //increment counter
		 }
	else if ((RESET4 == 1) && (switch4 == 1))
		 {
	 	 // Do not hold altera in RESET with altera10
		 // if switch4 = 1, and the difference is within tolerance
		 RESET4 = 0;			 //ALTERA is within tolerance
		 ERROR4 = 1;			 // ERROR HAS NOT OCCURRED
		 }
}		
/*********************************************************************/
// This routine debounces the SAMPLE COUNT COMPARE. If the difference
// remains too great for many reads than send the data to the RESET_VECTOR

void PROCESS_SAMPLE56_COMPARE(void)
{
  	 
	if ((RESET3 == 0) && (switch2_3 == 0))
 		{
		 // Hold altera in RESET with altera10
		 // switch3 = 0, then sample compare is difference is
		 // too large
		 //CONFIGURE_ALTERA();
		 RESET2_3 = 1;			  	   	 //ALTERA HAS BEEN RESET
		 error2_3_counter = 0;			 //reset counter
		 ERROR2_3 = 0;		  				 //ERROR HAS OCCURRED
		 }
	else if ((RESET2_3 == 1) && (switch2_3 == 0))
		 {
		 // if the difference is still too large reset again
		 if (error2_3_counter == ERROR3_DEBOUNCE)
		 	RESET2_3 = 0;
		 else 
		 	error2_3_counter++;  //increment counter
		 }
	else if ((RESET2_3 == 1) && (switch2_3 == 1))
		 {
	 	 // Do not hold altera in RESET with altera10
		 // if switch3 = 1, and the difference is within tolerance
		 RESET2_3 = 0;			//ALTERA is within tolerance
		 ERROR2_3 = 1;			//ERROR HAS NOT OCCURRED
		 }
}
/*********************************************************************/
// This routine debounces the SAMPLE COUNT COMPARE. If the difference
// remains too great for many reads than send the data to the RESET_VECTOR

void PROCESS_SAMPLE78_COMPARE(void)
{
  	 
	if ((RESET2_4 == 0) && (switch2_4 == 0))
 		{
		 // Hold altera in RESET with altera10
		 // switch3 = 0, then sample compare is difference is
		 // too large
		 //CONFIGURE_ALTERA();
		 RESET2_4 = 1;			  	   	 //ALTERA HAS BEEN RESET
		 error2_4_counter = 0;			 //reset counter
		 ERROR2_4 = 0;		  				 // ERROR HAS OCCURRED
		 }
	else if ((RESET2_4 == 1) && (switch2_4 == 0))
		 {
		 // if the difference is still too large reset again
		 if (error2_4_counter == ERROR4_DEBOUNCE)
		 	RESET2_4 = 0;
		 else 
		 	error2_4_counter++;  //increment counter
		 }
	else if ((RESET2_4 == 1) && (switch2_4 == 1))
		 {
	 	 // Do not hold altera in RESET with altera10
		 // if switch4 = 1, and the difference is within tolerance
		 RESET2_4 = 0;			 //ALTERA is within tolerance
		 ERROR2_4 = 1;			 // ERROR HAS NOT OCCURRED
		 }
}		

/*********************************************************************/
// This routine debounces the ALIGNMENT CHECK reception 0xA0. If it
// do not receive the correct data on numerous occasions 
// thus becoming unstable than the altera is considered 
// not to be functioning and must be re_configured.

void PROCESS_GROUP_COMPARE1(void)
{
  	unsigned char temp, temp1;
	
	//temp = ((group_sel1 & (BIT2 | BIT1)) >> 1);
	temp = group_sel1;
	
	if (temp != previous_group_sel1)
	    ERROR5 = 0;			  	   	 //ALTERA HAS BEEN RESET
	else
		ERROR5 = 1;			 		 //ALTERA HAS BEEN (RE-)ALIGNED

	previous_group_sel1 = temp;
			 
}

void PROCESS_GROUP_COMPARE2(void)
{
  	unsigned char temp1;
	
	//temp1 = ((group_sel2 & (BIT2 | BIT1)) >> 1);
	temp1 = group_sel2;
	
	if (temp1 != previous_group_sel2)
	    ERROR2_5 = 0;			  	   	 //ALTERA HAS BEEN RESET
		//ERROR5 = 0;
	else
		ERROR2_5 = 1;			 		 //ALTERA HAS BEEN (RE-)ALIGNED
		//ERROR5 = 1;
	
	previous_group_sel2 = temp1;
}	

/*********************************************************************/
// This routine debounces the ALIGNMENT CHECK reception 0xA0. If it
// do not receive the correct data on numerous occasions 
// thus becoming unstable than the altera is considered 
// not to be functioning and must be re_configured.

void PROCESS_HD_SD_COMPARE(void)
{
  	unsigned char temp;
	
	if (sd_hd != previous_sd_hd){
	    ERROR6 = 0;			  	   	 //ALTERA HAS BEEN RESET
		ERROR2_6 = 0;
		}
	else{
		ERROR6 = 1;			 		 //ALTERA HAS BEEN (RE-)ALIGNED
		ERROR2_6 = 1;
		}
		
		 
	previous_sd_hd = sd_hd;
}	

/*********************************************************************/
// This information is to turn on the Audio1 led.
// In one group demux mode - data1 = AES1 CHA, data2 = AES1 CHB.
// In two group demux mode - data1 = AES1, data2 = AES2.
// Audio1_MASK and Audio2_MASK are used to isolate the bits containing
// the audio lock information.
// if format is SD compare ALTERA1, ALTERA1.
// if format is HD check PORTB,6 ALTERA14
// e.g. AUDIO1 = Audio1_Detect(ALTERA1, ALTERA2, hd_sd);

unsigned char Audio1_Detect(unsigned char data1, unsigned char data2, unsigned char format)
{
 unsigned char i;
 	 
 if (format == SD){
 	if ((((data1 & Audio1_MASK) != 0) || ((data2 & Audio2_MASK) != 0)) && (CD != 0))
 	   i = 1;		   	  // a valid AES signal is available
 	else
       i = 0; 	 	   	  // audio1 is not present or invalid
	}
 
 else if (format == HD){
 	if (((HD_AUDIO_LOCK_PIN1) != NO) && (CD != 0))
	   i = 1;		   // a valid AES signal is available
	else
	   i = 0;		   // audio is not present or invalid
	}
	

 return i;
}  
/*********************************************************************/
// This routine is used to turn on the Audio1 led.  If the AUDIO1 is a
// non-zero byte than the audio is locked, otherwise the audio is not
// locked.

void PROCESS_AUDIO1_DETECT(void)
{
  	 // Turn on AUDIO1 led 
	if (AUDIO1 !=0){
 		 //AES1_LED_ON;	   		   //turn on AUDIO1 led
		 //RESET_VECTOR |= 0x01; 	   // no reset necessary
		 }		 
	else {
		 //AES1_LED_OFF;    		   //turn on AUDIO1 led
		 //RESET_VECTOR &= ~0x01;	   // reset is necessary
		 }
}
/*********************************************************************/
// This information is to turn on the Audio2 led.
// In one group demux mode - data1 = AES2 CHA, data2 = AES2 CHB.
// In two group demux mode - data1 = AES3, data2 = AES4.
// Audio3_MASK and Audio4_MASK are used to isolate the bits containing
// the audio lock information.
// if format is SD compare ALTERA1, ALTERA1.
// if format is HD check PORTB,6 ALTERA14
// e.g. AUDIO2 = Audio2_Detect(ALTERA3, ALTERA4, hd_sd);

unsigned char Audio2_Detect(unsigned char data3, unsigned char data4, unsigned char format)
{
 unsigned char i;
 	 
 if (format == SD){
 	if ((((data3 & Audio3_MASK) != 0) || ((data4 & Audio4_MASK) != 0)) && (CD != 0))
 	   i = 1;		   	  // a valid AES signal is available
    else
       i = 0; 	 	   	  // audio1 is not present or invalid
	}
 
 else if (format == HD){
 	if (((HD_AUDIO_LOCK_PIN1) != NO) && (CD != 0))
	   i = 1;		   // a valid AES signal is available
	else
	   i = 0;		   // audio is not present or invalid
	}

 return i;
}  	
/*********************************************************************/
// This routine is used to turn on the Audio2 led.  If the AUDIO2 is a
// non-zero byte than the audio is locked, otherwise the audio is not
// locked.

void PROCESS_AUDIO2_DETECT(void)
{
  	 // Turn on AUDIO2 led 
	if (AUDIO2 !=0){ 
 		 //AES2_LED_ON;	   		   //turn on AUDIO2 led
		 //RESET_VECTOR |= 0x02; 	   // reset is not necessary
		 }
	else {
		 //AES2_LED_OFF;    		   //turn on AUDIO2 led
		 //RESET_VECTOR &= ~0x02;	   // reset is necessary
		 }
}	
/*********************************************************************/
// This information is to turn on the Audio3 led.
// In one group demux mode - data1 = AES1 CHA, data2 = AES1 CHB.
// In two group demux mode - data1 = AES1, data2 = AES2.
// Audio1_MASK and Audio2_MASK are used to isolate the bits containing
// the audio lock information.
// if format is SD compare ALTERA1, ALTERA1.
// if format is HD check PORTB,6 ALTERA14
// e.g. AUDIO1 = Audio1_Detect(ALTERA1, ALTERA2, hd_sd);

unsigned char Audio3_Detect(unsigned char data1, unsigned char data2, unsigned char format)
{
 unsigned char i;
 	 
 if (format == SD){
 	if ((((data1 & Audio1_MASK) != 0) || ((data2 & Audio2_MASK) != 0)) && (CD != 0))
 	   i = 1;		   	  // a valid AES signal is available
 	else
       i = 0; 	 	   	  // audio1 is not present or invalid
	}
 
 else if (format == HD){
 	if (((HD_AUDIO_LOCK_PIN2) != NO) && (CD != 0))
	   i = 1;		   // a valid AES signal is available
	else
	   i = 0;		   // audio is not present or invalid
	}
	

 return i;
}  
/*********************************************************************/
// This routine is used to turn on the Audio3 led.  If the AUDIO3 is a
// non-zero byte than the audio is locked, otherwise the audio is not
// locked.

void PROCESS_AUDIO3_DETECT(void)
{
  	 // Turn on AUDIO1 led 
	if (AUDIO3 !=0){
 		 //AES1_LED_ON;	   		   //turn on AUDIO1 led
		 //RESET_VECTOR |= 0x01; 	   // no reset necessary
		 }		 
	else {
		 //AES1_LED_OFF;    		   //turn on AUDIO1 led
		 //RESET_VECTOR &= ~0x01;	   // reset is necessary
		 }
}
/*********************************************************************/
// This information is to turn on the Audio4 led.
// In one group demux mode - data1 = AES2 CHA, data2 = AES2 CHB.
// In two group demux mode - data1 = AES3, data2 = AES4.
// Audio3_MASK and Audio4_MASK are used to isolate the bits containing
// the audio lock information.
// if format is SD compare ALTERA1, ALTERA1.
// if format is HD check PORTB,6 ALTERA14
// e.g. AUDIO2 = Audio2_Detect(ALTERA3, ALTERA4, hd_sd);

unsigned char Audio4_Detect(unsigned char data3, unsigned char data4, unsigned char format)
{
 unsigned char i;
 	 
 if (format == SD){
 	if ((((data3 & Audio3_MASK) != 0) || ((data4 & Audio4_MASK) != 0)) && (CD != 0))
 	   i = 1;		   	  // a valid AES signal is available
    else
       i = 0; 	 	   	  // audio1 is not present or invalid
	}
 
 else if (format == HD){
 	if (((HD_AUDIO_LOCK_PIN2) != NO) && (CD != 0))
	   i = 1;		   // a valid AES signal is available
	else
	   i = 0;		   // audio is not present or invalid
	}

 return i;
}  	
/*********************************************************************/
// This routine is used to turn on the Audio2 led.  If the AUDIO2 is a
// non-zero byte than the audio is locked, otherwise the audio is not
// locked.

void PROCESS_AUDIO4_DETECT(void)
{
  	 // Turn on AUDIO2 led 
	if (AUDIO4 !=0){ 
 		 //AES2_LED_ON;	   		   //turn on AUDIO2 led
		 //RESET_VECTOR |= 0x02; 	   // reset is not necessary
		 }
	else {
		 //AES2_LED_OFF;    		   //turn on AUDIO2 led
		 //RESET_VECTOR &= ~0x02;	   // reset is necessary
		 }
}	

/*********************************************************************/
// This routine is used to compare the sample count of CHA and CHB from
// AES1.  If the difference between CHA and CHB are greater than the
// COUNT_DIFFERENCE_MAX than send the information to the RESET_VECTOR.

unsigned char COMPARE_AUDIO1_AUDIO2(void)
{
 unsigned char i, result;
 unsigned char sample_count1, sample_count2;
 
 sample_count1 = SAMPLE_COUNT(AUDIO1, ALTERA1);	//get the sample count for audio1
 sample_count2 = SAMPLE_COUNT(AUDIO1, ALTERA2); //get the sample count for audio2
 
 // if the result is 0xFF than no audio detected, else the result is the difference
 result = SAMPLE_COMPARE(CD, sample_count1, sample_count2);
 if (result > COUNT_DIFFERENCE_MAX)
 	i = 0;	  // if the result is greater than DIFFERENCE_MAX than error
 else
 	i = 1;	  // NO ERROR
	
 return i;
}
/*********************************************************************/
// This routine is used to compare the sample count of CHA and CHB from
// AES2.  If the difference between CHA and CHB are greater than the
// COUNT_DIFFERENCE_MAX than send the information to the RESET_VECTOR.

unsigned char COMPARE_AUDIO3_AUDIO4(void)
{
 unsigned char i, result;
 unsigned char sample_count3, sample_count4;
 
 sample_count3 = SAMPLE_COUNT(AUDIO2, ALTERA3);	//get the sample count for audio3
 sample_count4 = SAMPLE_COUNT(AUDIO2, ALTERA4); //get the sample count for audio4
 
 // if the result is 0xFF than no audio detected, else the result is the difference
 result = SAMPLE_COMPARE(CD, sample_count3, sample_count4);
 if (result > COUNT_DIFFERENCE_MAX)
 	i = 0;	  // if the result is greater than DIFFERENCE_MAX than error
 else
 	i = 1;	  // NO ERROR
	
 return i;
}
/*********************************************************************/
// This routine is used to compare the sample count of CHA and CHB from
// AES1.  If the difference between CHA and CHB are greater than the
// COUNT_DIFFERENCE_MAX than send the information to the RESET_VECTOR.

unsigned char COMPARE_AUDIO5_AUDIO6(void)
{
 unsigned char i, result;
 unsigned char sample_count1, sample_count2;
 
 sample_count1 = SAMPLE_COUNT(AUDIO3, ALTERA7);	//get the sample count for audio1
 sample_count2 = SAMPLE_COUNT(AUDIO3, ALTERA8); //get the sample count for audio2
 
 // if the result is 0xFF than no audio detected, else the result is the difference
 result = SAMPLE_COMPARE(CD, sample_count1, sample_count2);
 if (result > COUNT_DIFFERENCE_MAX)
 	i = 0;	  // if the result is greater than DIFFERENCE_MAX than error
 else
 	i = 1;	  // NO ERROR
	
 return i;
}
/*********************************************************************/
// This routine is used to compare the sample count of CHA and CHB from
// AES2.  If the difference between CHA and CHB are greater than the
// COUNT_DIFFERENCE_MAX than send the information to the RESET_VECTOR.

unsigned char COMPARE_AUDIO7_AUDIO8(void)
{
 unsigned char i, result;
 unsigned char sample_count3, sample_count4;
 
 sample_count3 = SAMPLE_COUNT(AUDIO4, ALTERA9);	//get the sample count for audio3
 sample_count4 = SAMPLE_COUNT(AUDIO4, ALTERA10); //get the sample count for audio4
 
 // if the result is 0xFF than no audio detected, else the result is the difference
 result = SAMPLE_COMPARE(CD, sample_count3, sample_count4);
 if (result > COUNT_DIFFERENCE_MAX)
 	i = 0;	  // if the result is greater than DIFFERENCE_MAX than error
 else
 	i = 1;	  // NO ERROR
	
 return i;
}
/**************************************************************/
// This routine prepares the information about the audio for
// the altera via the RESET_VECTOR. If the bit is a 1 that permits a reset.
 
void PROCESS_AUDIO_INFORMATION(void)
{
 //AUDIO_INFORMATION = 0;				//assume audio is available
 AUDIO_INFORMATION = 255;				//assume audio is available
 
 //BNC
 // if in dolby mode and DD or E is located open all outputs
 if ((pod31_mode > 0) && ((DD_located) || (E_located))){	 				// if in dolby modes do not shut off AES TX
 	AUDIO_INFORMATION = 0xFF;
 	}
 else{
 	if (AUDIO2 == NO_LOCK) 
 	   AUDIO_INFORMATION &= ~BIT7;		//no audio available in AES2, turn audio off
    if (AUDIO1 == NO_LOCK)
 	   AUDIO_INFORMATION &= ~BIT6;		//no audio available in AES1, turn audio off
 	if (AUDIO4 == NO_LOCK) 
 	   AUDIO_INFORMATION &= ~BIT5;		//no audio available in AES4, turn audio off
 	if (AUDIO3 == NO_LOCK)
 	   AUDIO_INFORMATION &= ~BIT4;		//no audio available in AES3, turn audio off
 	}
	
 //PHOENIX
 // if in dolby mode and 110 is in dolby mode and DD or E is located open all outputs
 if ((dolby_off_110 == NO) && ((DD_located) || (E_located)) && (pod31_mode > 0))  
    AUDIO_INFORMATION |= (BIT3 | BIT2 | BIT1 | BIT0);
	   
 else{
 	if (AUDIO2 == NO_LOCK) 
 	   AUDIO_INFORMATION &= ~BIT3;		//no audio available in AES2, turn audio off
 	if (AUDIO1 == NO_LOCK)
 	   AUDIO_INFORMATION &= ~BIT2;		//no audio available in AES1, turn audio off
 	if (AUDIO4 == NO_LOCK) 
 	   AUDIO_INFORMATION &= ~BIT1;		//no audio available in AES4, turn audio off
 	if (AUDIO3 == NO_LOCK)
 	   AUDIO_INFORMATION &= ~BIT0;		//no audio available in AES3, turn audio off
	}
}	
/*********************************************************************/
// This routine isolates the data thats has the number of samples counted
// data1 = audio lock information.
// data2 = register that contains the audio samples information
// COUNT_MASK = isolates the information with the audio samples
// Only count the samples if audio is locked otherwise it is 0.
// e.g. sample_count1 = SAMPLE_COUNT(AUDIO1, ALTERA1);

unsigned char SAMPLE_COUNT(unsigned char data1, unsigned char data2)
{
 unsigned char i = 0;
 
 if (data1 != 0){ 				// ONLY CHECK IF AUDIO IS DETECTED
 	i = data2 & COUNT_MASK;		// FIND THE SAMPLE COUNT - BIT 7 IS THE AUDIO DETECT
	}
	
 return i;
} 
/*********************************************************************/
// This routine compares the sample counts of audio1(CHA) and audio2(CHB).
// If the condition register is not 0, than calculate the difference between
// audio1 and audio2.  If condition = 1, than do calculation, otherwise the
// result is 0.
// e.g. result = SAMPLE_COMPARE(CD, sample_count1, sample_count2);
 
unsigned char SAMPLE_COMPARE(unsigned char condition, unsigned char data1, unsigned char data2)
{
 signed char i;
 
 i = data1 - data2;			// compare the two numbers

 if (condition != 0){
 	if (i < 0)	
	 i = data2 - data1;
	 }
 else if (condition == 0)
 	 i = 0;			//data in not applicable
 else
 	 i = 0xFF;
	 				
 return i;
}  
/**************************************************************/
void TRANSLATE_INPUT(unsigned char data)
{
	 if ((data) == 0){
	 	if (release1 == 0 && switch1 == 0)
		   switch1 = 1;	   // CD is not present
		}
	 	else{
		if (switch1 == 1)	// CD is present
		   release1 = 1;
		}
}
/**************************************************************/
void DEBOUNCE_INPUT(void)
{
 if (release1 == 1){
 	if (switch1_counter < SWITCH1_DEBOUNCE)
	   ++switch1_counter;
	else{
		switch1_counter = 0;
		release1 = 0;
		switch1 = 0;
		}
	}
}
/**************************************************************/
void TRANSLATE_ERROR2(unsigned char data)
{
	 data = INVERT_DATA(data);  // invert data to debounce it errors
	 data = ERROR2_MASK & data; // isolate error2,1
	 
	 if ((data) == 0){
	 	//if (release2 == 0 && switch2 == 0)
		   switch2 = 1;	   // ERROR is not present
		   switch2_counter = 0; // reset counter
		   release2 = 0;   // reset error status
		}
	 	else{
		if (switch2 == 1)	// ERROR is present
		   release2 = 1;
		}
}
/**************************************************************/
void DEBOUNCE_ERROR2(void)
{
 if (release2 == 1){
 	if (switch2_counter < SWITCH1_DEBOUNCE)
	   ++switch2_counter;
	else{
		switch2_counter = 0;
		release2 = 0;
		switch2 = 0;
		}
	}
}
/**************************************************************/
void TRANSLATE_ERROR3(unsigned char data)
{
     data = INVERT_DATA(data);  // invert data to debounce it errors
	 data = ERROR3_MASK & data; // isolate error3,1
	 
	 if ((data) == 0){
	 	//if (release3 == 0 && switch3 == 0)
		   switch3 = 1;	   // ERROR is not present
		   switch3_counter = 0; // reset counter
		   release3 = 0;   // reset error status
		}
	 	else{
		if (switch3 == 1)	// ERROR is present
		   release3 = 1;
		}
}
/**************************************************************/
void DEBOUNCE_ERROR3(void)
{
 if (release3 == 1){
 	if (switch3_counter < SWITCH1_DEBOUNCE)
	   ++switch3_counter;
	else{
		switch3_counter = 0;
		release3 = 0;
		switch3 = 0;
		}
	}
}
/**************************************************************/
void TRANSLATE_ERROR4(unsigned char data)
{
     data = INVERT_DATA(data);  // invert data to debounce it errors
	 data = ERROR4_MASK & data; // isolate error3,1
	 
	 if ((data) == 0){
	 	//if (release3 == 0 && switch3 == 0)
		   switch4 = 1;	   // ERROR is not present
		   switch4_counter = 0; // reset counter
		   release4 = 0;   // reset error status
		}
	 	else{
		if (switch4 == 1)	// ERROR is present
		   release4 = 1;
		}
}
/**************************************************************/
void DEBOUNCE_ERROR4(void)
{
 if (release4 == 1){
 	if (switch4_counter < SWITCH1_DEBOUNCE)
	   ++switch4_counter;
	else{
		switch4_counter = 0;
		release4 = 0;
		switch4 = 0;
		}
	}
}
/**************************************************************/
void TRANSLATE_ERROR2_2(unsigned char data)
{
	 data = INVERT_DATA(data);  // invert data to debounce it errors
	 data = ERROR2_MASK & data; // isolate error2,1
	 
	 if ((data) == 0){
	 	//if (release2 == 0 && switch2 == 0)
		   switch2_2 = 1;	   // ERROR is not present
		   switch2_2_counter = 0; // reset counter
		   release2_2 = 0;   // reset error status
		}
	 	else{
		if (switch2_2 == 1)	// ERROR is present
		   release2_2 = 1;
		}
}
/**************************************************************/
void DEBOUNCE_ERROR2_2(void)
{
 if (release2_2 == 1){
 	if (switch2_2_counter < SWITCH1_DEBOUNCE)
	   ++switch2_2_counter;
	else{
		switch2_2_counter = 0;
		release2_2 = 0;
		switch2_2 = 0;
		}
	}
}
/**************************************************************/
void TRANSLATE_ERROR2_3(unsigned char data)
{
     data = INVERT_DATA(data);  // invert data to debounce it errors
	 data = ERROR3_MASK & data; // isolate error3,1
	 
	 if ((data) == 0){
	 	//if (release3 == 0 && switch3 == 0)
		   switch2_3 = 1;	   // ERROR is not present
		   switch2_3_counter = 0; // reset counter
		   release2_3 = 0;   // reset error status
		}
	 	else{
		if (switch2_3 == 1)	// ERROR is present
		   release2_3 = 1;
		}
}
/**************************************************************/
void DEBOUNCE_ERROR2_3(void)
{
 if (release2_3 == 1){
 	if (switch2_3_counter < SWITCH1_DEBOUNCE)
	   ++switch2_3_counter;
	else{
		switch2_3_counter = 0;
		release2_3 = 0;
		switch2_3 = 0;
		}
	}
}
/**************************************************************/
void TRANSLATE_ERROR2_4(unsigned char data)
{
     data = INVERT_DATA(data);  // invert data to debounce it errors
	 data = ERROR4_MASK & data; // isolate error3,1
	 
	 if ((data) == 0){
	 	//if (release3 == 0 && switch3 == 0)
		   switch2_4 = 1;	   // ERROR is not present
		   switch2_4_counter = 0; // reset counter
		   release2_4 = 0;   // reset error status
		}
	 	else{
		if (switch2_4 == 1)	// ERROR is present
		   release2_4 = 1;
		}
}
/**************************************************************/
void DEBOUNCE_ERROR2_4(void)
{
 if (release2_4 == 1){
 	if (switch2_4_counter < SWITCH1_DEBOUNCE)
	   ++switch2_4_counter;
	else{
		switch2_4_counter = 0;
		release2_4 = 0;
		switch2_4 = 0;
		}
	}
}

/*************************************************************************/
//          READ DIP SWITCHES
/*************************************************************************/
void PROCESS_DIP_SWITCHES(void)
{
	unsigned char data;
	   
	if (ALTERA13 != pALTERA13){
	   pALTERA13 = ALTERA13;
	   group_sel1 = 0;
	   group_sel2 = 0;
	   audio1 = 0;
	   audio2 = 0;
	   pod31_mode = 0;
	   auto_swap = NO;
	   os = 0;
	   //cat_input = 0;
	   dolby_off_110 = NO;
	
	   //ALTERA13 = INVERT_DATA(ALTERA13); 
	   // SWITCH IS INSTALLED OPPOSITE TO POD31
	   
	   // mode selector for POD31
	   if (Dolby_card_installed == YES){
	   	  data = (ALTERA13 & BIT1);
	   	  if (data != 0)
	   	  	 pod31_mode += 2;
	
	   	  data = (ALTERA13 & BIT0);
	   	  if (data != 0)
	   	  	 pod31_mode += 1;
		  }
	   else
	   	   pod31_mode = 0;
		   
			
	   // auto swap enable, looks for compressed audio in any channel other input 1
	   data = (ALTERA13 & BIT3);
	   if (data != 0)
	   	  auto_swap = YES;
	
	   // balanced output with discrete dolby outputs otherwise, raw demuxed outputs
	   data = (ALTERA13 & BIT2);
	   if (data != 0)
	   	  dolby_off_110 = YES;
	      
	   // demux 2nd group selector
	   if ((ALTERA13 & BIT5) != 0)
	   	  audio2 += 4;
	   if ((ALTERA13 & BIT4) != 0)
	   	  audio2 += 2;
	
	   group_sel2 = audio2 >> 1;
	    
	   // demux 1st group selector
	   if ((ALTERA13 & BIT7) != 0)
	   	  audio1 += 4;
	   if ((ALTERA13 & BIT6) != 0)
	   	  audio1 += 2;
	
	   group_sel1 = audio1 >> 1;
	   
	   }
	
}	
/*************************************************************************/
//          READ DIP SWITCHES
/*************************************************************************/
void PROCESS_AUDIO_FORMAT(void)
{
	unsigned char data, data1;
	unsigned char compressed_set = NO;
	
	aes1_led = PCM;
	aes2_led = PCM;
	aes3_led = PCM;
	aes4_led = PCM;
	
	compressed_set = NO;
	compressed_set2 = NO;
	
	data = (ALTERA14 & (BIT5));  // if bit is set compressed audio is received
	if (data != 0){
	   aes1_led = COMPRESSED;
	   compressed_set = YES;
	   cat_input1 = NO1;
	   data1 = (ALTERA14 & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0));
	   if (data1 == PC_DOLBY_AC3)  // looking for Dolby AC-3 Pc header SMPTE 337/8
	   	  aes1_led = DOLBY_AC3;
	   else if (data1 == PC_DOLBY_E) // looking for Dolby E Pc header SMPTE 337/8
	   	  aes1_led = DOLBY_E;
	   }
	 
	data = (ALTERA15 & (BIT7));	 // if bit is set compressed audio is received
	if (data != 0){
	   aes2_led = COMPRESSED;
	   //if aes1 is not compressed, then allow for aes2 to broken into discrete channels
	   if (!(compressed_set)){	  
	   	  cat_input1 = NO2;		  
		  compressed_set = YES;
		  }
	   else{
	   	  cat_input2 = NO2;	   //if NO1 is dolby then option 2 is NO2
		  compressed_set2 = YES;
		  }
		  
	   data1 = (ALTERA15 & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0));
	   if (data1 == PC_DOLBY_AC3)  // looking for Dolby AC-3 Pc header SMPTE 337/8
	   	  aes2_led = DOLBY_AC3;
	   else if (data1 == PC_DOLBY_E)  // looking for Dolby E Pc header SMPTE 337/8
	   	  aes2_led = DOLBY_E;
	   }  
	   
	data = (ALTERA16 & (BIT7));
	if (data != 0){
	   aes3_led = COMPRESSED;
	   //if aes1 is not compressed, then allow for aes3 to broken into discrete channels
	   if (!(compressed_set)){
	   	  cat_input1 = NO3;
		  compressed_set = YES;
		  }
	   data1 = (ALTERA16 & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0));
	   if (data1 == PC_DOLBY_AC3)  // looking for Dolby AC-3 Pc header SMPTE 337/8
	   	  aes3_led = DOLBY_AC3;
	   else if (data1 == PC_DOLBY_E)  // looking for Dolby E Pc header SMPTE 337/8
	   	  aes3_led = DOLBY_E;
	   }
	
	data = (ALTERA17 & (BIT7));
	if (data != 0){
	   aes4_led = COMPRESSED;
	   //if aes1 is not compressed, then allow for aes4 to broken into discrete channels
	   if (!(compressed_set)){
	   	  cat_input1 = NO4;
		  compressed_set = YES;
		  }
	   else{
	   	  cat_input2 = NO4;	   //if NO3 is dolby then option 2 is NO4
		  compressed_set2 = YES;
		  }
		
	   data1 = (ALTERA17 & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0));
	   if (data1 == PC_DOLBY_AC3)  // looking for Dolby AC-3 Pc header SMPTE 337/8
	   	  aes4_led = DOLBY_AC3;
	   else if (data1 == PC_DOLBY_E)  // looking for Dolby E Pc header SMPTE 337/8
	   	  aes4_led = DOLBY_E;
	   }
}	
/*****************************************************/
void PARAMETER_UPDATE(void)
{
 if (parameter_change == NO){
 	if (aes1_lock != paes1_lock){
 	   parameter_refresh = AES1_LOCK;
	   parameter_change = YES;
	   paes1_lock = aes1_lock;
	   }
 	else if (aes2_lock != paes2_lock){
 	   parameter_refresh = AES2_LOCK;
	   parameter_change = YES;
	   paes2_lock = aes2_lock;
	   }
 	else if (aes3_lock != paes3_lock){
 	   parameter_refresh = AES3_LOCK;
	   parameter_change = YES;
	   paes3_lock = aes3_lock;
	   }
 	else if (aes4_lock != paes4_lock){
 	   parameter_refresh = AES4_LOCK;
	   parameter_change = YES;
	   paes4_lock = aes4_lock;
	   }
	else if (sdi_format != psdi_format){
 	   parameter_refresh = SDI_FORMAT;
	   parameter_change = YES;
	   psdi_format = sdi_format;
	   }
 	else if (auto_swap != pauto_swap){
 	   parameter_refresh = AUTO_SWAP;
	   parameter_change = YES;
	   pauto_swap = auto_swap;
	   }
 	else if (pod31_mode != ppod31_mode){
 	   parameter_refresh = POD31_MODE;
	   parameter_change = YES;
	   ppod31_mode = pod31_mode;
	   }
 	else if (group_sel1 != pgroup_sel1){
 	   parameter_refresh = GROUP_SEL1;
	   parameter_change = YES;
	   pgroup_sel1 = group_sel1;
	   }
 	else if (group_sel2 != pgroup_sel2){
 	   parameter_refresh = GROUP_SEL2;
	   parameter_change = YES;
	   pgroup_sel1 = group_sel1;
	   }
	else if (Dolby_card_installed != pDolby_card_installed){
 	   parameter_refresh = DOLBY_DECODER;
	   parameter_change = YES;
	   pDolby_card_installed = Dolby_card_installed;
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
 	if (time_elasped >= timer_constant){
	   allow_tx = YES;
	   if ((frame_count == 0) && (initial_start == NO)){
	   	  COM_ACTIVITY_LED_ON;
	   	  destination_address = CANADDR_TRAP;
		  //destination_address = GEAR_CONTROLLER;
		  flags = 3;
			
		  //message_type_response = CANMSG_REPORT_PARAM;
		  message_type_response = CANMSG_TRAP;
		  length = 1;
		  MOb_buffer[MOB_buffer_free].buffer[0] = CANTRAP_RESTART; // return code

/*	   	  length = 6;
		  MOb_buffer[9].buffer[0] = 0x00; // return code
		  // OID for which the value will be provided
		  MOb_buffer[9].buffer[1] = 0x02;
		  MOb_buffer[9].buffer[2] = 0x01; // Device Name OID = 2.1
		  // data field length  = 1
		  MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
		  // value
		  MOb_buffer[9].buffer[4] = 0x00;
		  MOb_buffer[9].buffer[5] = 0x00;
		    */
		  timer_constant = TIMER_CONSTANT;
		  initial_start = YES;
			
		  //CANTX(MOB_buffer_free);
		  CANTX(MOB_buffer_free);
		  time_elasped = 0;
	   	  }
	   else if (frame_count == 0){
    		COM_ACTIVITY_LED_ON;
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
		 	   if (aes1_lock == DOLBY){  // AES1
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // DOLBY LOCKED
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
		 	   if (aes2_lock == DOLBY){  // AES2
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // DOLBY LOCKED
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
			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x04;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   if (aes3_lock == DOLBY){  // AES3
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // DOLBY LOCKED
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
			
			else if (parameter_refresh == AES4_LOCK){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x02;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x05;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   if (aes4_lock == DOLBY){  // AES4
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // DOLBY LOCKED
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
		    
			else if (parameter_refresh == POD31_MODE){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x03;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x01;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
 		   	   MOb_buffer[MOB_buffer_free].buffer[5] = pod31_mode;  // mode
			   }
		    else if (parameter_refresh == GROUP_SEL1){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x03;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x02;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = group_sel1;  // GROUP 1 SELECTOR
			   }
		     else if (parameter_refresh == GROUP_SEL2){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x03;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x03;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = group_sel2;  // GROUP 2 SELECTOR
			   }
		     else if (parameter_refresh == AUTO_SWAP){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x03;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x04;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   if (auto_swap == YES){
		   	   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // ENABLED
			   	  }
			   else{
			      MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // DISABLED
			   	  }
			   }
		       
			else if (parameter_refresh == DOLBY_DECODER){ 
			   message_type_response = CANMSG_REPORT_PARAM;
	   		   length = 6;
		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	   // OID for which the value will be provided
		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x02;
			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x06;
			   // data field length  = 2
		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	   // value
		 	   if (Dolby_card_installed == YES){
		   	   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // YES
			   	  }
			   else{
			      MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO
			   	  }
			   }
		       
			parameter_tx_complete = YES;
			parameter_change = NO;
			
			timer_constant = TIMER_CONSTANT;
			initial_start = YES;
			
			//CANTX(MOB_buffer_free);
			CANTX(MOB_buffer_free);
		    time_elasped = 0;
	   
	   		}
	   else if (frame_count != 0){
	   		DASHBOARD_RESPONSE_SETUP(mob_temp);
			
			//CANTX(MOB_buffer_free);
			CANTX(MOB_buffer_free);
		    time_elasped = 0;
	   
			}
	   
/*	   else{
	   	    //COM_ACTIVITY_LED_OFF;
	   		destination_address = CANADDR_TRAP;
	   		message_type = CANMSG_REPORT_PARAM;
	   		length = 6;
			flags = 3;
			MOb_buffer[MOB_buffer_free].buffer[0] = 0x00;
			MOb_buffer[MOB_buffer_free].buffer[1] = 0x01;
			MOb_buffer[MOB_buffer_free].buffer[2] = 0x01;
			MOb_buffer[MOB_buffer_free].buffer[3] = 0x02;
			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;
			timer_constant = TIMER_CONSTANT;
			}
/*		   
	   CANTX(MOB_buffer_free);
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
		 MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; 
		 // number of parameters = 10
		 MOb_buffer[MOB_buffer_free].buffer[1] = 0x00; 
		 MOb_buffer[MOB_buffer_free].buffer[2] = 5;
		 //MOb_buffer[MOB_buffer_free].buffer[2] = 0x02; 
		  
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
		 	if (aes1_lock == DOLBY){  // AES1
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // DOLBY SIGNAL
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
		 	if (aes2_lock == DOLBY){  // AES2
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // DOLBY LOCKED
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
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		 	if (aes3_lock == DOLBY){  // AES3
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // DOLBY LOCKED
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
		 	if (aes4_lock == DOLBY){  // AES4
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // DOLBY LOCKED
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
		 	if (Dolby_card_installed == YES){  // DOLBY DECODER
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // YES
			   }
			else{
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO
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
			MOb_buffer[MOB_buffer_free].buffer[5] = pod31_mode;  // mode
						   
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
		 	if (auto_swap == YES){
		   	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // ENABLED
			   }
			else{
			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // DISABLED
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
		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
		 	// OID for which the value will be provided
		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
			// data field length  = 2
		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
		 	// value
		 	if (Dolby_card_installed == YES){
			   if ((MOb_buffer[MOB_index].buffer[4] == 0x00) && (MOb_buffer[MOB_index].buffer[5] == 0x01)){
		 	   	  pod31_mode = 1;
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // mode 1
			   	  }
			   else if((MOb_buffer[MOB_index].buffer[4] == 0x00) && (MOb_buffer[MOB_index].buffer[5] == 0x02)){
			   	  pod31_mode = 2;
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // mode 2
			   	  }
			   else if((MOb_buffer[MOB_index].buffer[4] == 0x00) && (MOb_buffer[MOB_index].buffer[5] == 0x03)){
			      pod31_mode = 3;
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x03;  // mode 3
			   	  }
			   else{
		 	      pod31_mode = 0;
			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // mode 1
			   	  }
			   }
			else{
				pod31_mode = 0;
				MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
			    MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // mode 1
				}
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
			MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
			MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];  
			group_sel1 = MOb_buffer[MOB_index].buffer[5];
			audio1 = group_sel1 << 1;
			//group_sel1 = audio1;
					
//			   
//		 	if ((MOb_buffer[MOB_index].buffer[4] == 0x00) && (MOb_buffer[MOB_index].buffer[5] == 0x00)){
//		 	   select2 = OUTPUT1;
//			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
//			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // OUTPUT1
//			   }
//			else if((MOb_buffer[MOB_index].buffer[4] == 0x00) && (MOb_buffer[MOB_index].buffer[5] == 0x01)){
//			   select2 = OUTPUT2;
//			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
//			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // OUTPUT2
//			   }
//			else{
//		 	   select2 = OUTPUT1;
//			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
//			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // OUTPUT1
//			   }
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
			group_sel2 = MOb_buffer[MOB_index].buffer[5];
			audio2 = group_sel2 << 1;
			//group_sel2 = audio2;
			
			
//		 	if ((MOb_buffer[MOB_index].buffer[4] == 0x00) && (MOb_buffer[MOB_index].buffer[5] == 0x0)){
//		 	   eq1_active = NO;
//			   peq1_active = NO;
//			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
//			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // DISABLED
//			   }
//			else{
//			   eq1_active = YES;
//			   peq1_active = YES;
//			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
//			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // ENABLED
//			   }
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
			auto_swap = MOb_buffer[MOB_index].buffer[5];
			
//		 	if ((MOb_buffer[MOB_index].buffer[4] == 0x00) && (MOb_buffer[MOB_index].buffer[5] == 0x0)){
//		 	   eq2_active = NO;
//			   peq2_active = NO;
//			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
//			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // DISABLED
//			   }
//			else{
//			   eq2_active = YES;
//			   peq2_active = YES;
//			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
//			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // ENABLED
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
		 MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; 
		 reboot_device = YES;
		 break;
	
	default:
	 	ERROR_LED_ON;
		}
}
		
  