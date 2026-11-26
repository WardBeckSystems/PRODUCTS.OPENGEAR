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
#include "Dashboard.h"


#define ERROR_COUNTER				1000
#define ERROR_COUNTER1				1000


unsigned char dip_switch_enabled = NO;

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
unsigned int switch1_counter, switch2_counter, switch3_counter, switch4_counter;

/*unsigned char release2_1, release2_2, release2_3, release2_4;
unsigned char switch2_1, switch2_2, switch2_3, switch2_4;
unsigned int switch2_1_counter, switch2_2_counter, switch2_3_counter, switch2_4_counter;
unsigned int error2_counter, error3_counter, error4_counter;
unsigned int error2_2_counter, error2_3_counter, error2_4_counter;

unsigned char previous_group_sel1 = 0xFF, previous_sd_hd;
unsigned char reset_enable = NO, reset_counter;
unsigned char previous_group_sel2 = 0xFF;
unsigned char reset_enable1 = NO, reset_counter1;
*/
unsigned char CD=0, AUDIO1=0, AUDIO2=0, AUDIO3=0, AUDIO4=0;

unsigned char audio1, audio2;
unsigned char dolby_upper = 0xFF, dolby_lower = 0xFF;
unsigned char os;
unsigned char cat_input1 = 0x31;
unsigned char cat_input2 = 0x32;
unsigned char DD_located = NO;
unsigned char E_located = NO;
unsigned char dolby_off_110 = NO;
unsigned char compressed_set2 = NO;

unsigned char aes1_led, aes2_led, aes3_led, aes4_led;

unsigned char reset_enable = NO;
unsigned int reset_counter;
unsigned char dip_switches, dip_switches2;
unsigned int error_checker = 0;
unsigned int error_counter_constant = ERROR_COUNTER;
unsigned char error0 = 0;

unsigned char sd_reset_only = NO;
unsigned int sd_audio_stable_counter = SD_AUDIO_STABLE_COUNTER_CONSTANT;
unsigned char sd_audio_stable;
unsigned char audio_groups_enabled = 1;
unsigned char gpi=0;
unsigned char pgpi;
unsigned char sdi_no_lock_occurred = YES;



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
unsigned char ALTERA_ALIGNMENT_CHECK(void);

void DOLBY_INITIALIZATION(void);

void PROCESS_HD_SD_CONTROL(void);
void READ_GS1560_STATUS(void);
void PROCESS_SDI_LOCK_STATUS(void);
void PROCESS_DIP_SWITCHES(void);
void PROCESS_AUDIO_FORMAT(void);
void SD_RESET(void);


extern void wait(int time);
extern unsigned char INVERT_DATA(unsigned char data);
unsigned char board_revision = SPACE;

// from CAN.c

extern unsigned char mod_address;
extern unsigned char reboot_device;
extern unsigned char receptions, destination_address, message_type, message_type_response, length;
extern unsigned char flags, frame_count, mob_temp;
extern unsigned char allow_tx, command_response, initial_start;
extern unsigned long time_elasped, timer_constant;
extern unsigned char parameter_change, parameter_refresh;
extern unsigned char parameter_tx_complete;
extern CanBuffer MOb_buffer[NO_MOb_buffers];

extern unsigned char MultiFrameMessageTransmission(MultiFrameMessage MessageTemp,
		 	  									const char *message_buffer, unsigned char frames_transmitted);
extern unsigned char MultiFrameMessageTransmission1(MultiFrameMessage MessageTemp,
		 	  									char *message_buffer, unsigned char frames_transmitted);
												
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

/*****************************************************************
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
/*****************************************************************/
// call this routine to write to the audio reciever
void ALTERA_write(void)
{
 //STROBE_WRITE_LOW;
 //STROBE_WRITE_HIGH;
 //STROBE_WRITE_LOW;
 unsigned char group_data, reset_data_upper, reset_data_lower;
 unsigned int reset_data;
 
  //dolby_upper = 0xFF;		   //
  if (pcm_metadata == ENABLED)
  	 dolby_upper |= BIT6;		   //PME
  else{
  	 pcm_metadata = DISABLED;
	 dolby_upper &= ~BIT6;		   //PME
	 }
	 
  dolby_upper &= ~BIT5;		   //OS0
  dolby_upper &= ~BIT4;		   //CAT1
  dolby_upper &= ~BIT3;		   //CAT0
  
  if (downmix_settings == LORO){
  	 dolby_upper |= BIT2;		   //MAP1
  	 dolby_upper &= ~BIT1;		   //MAP0
	 }
  else{
     downmix_settings = LTRT;
  	 dolby_upper |= BIT2;		   //MAP1
  	 dolby_upper |= BIT1;		   //MAP0
	 }
	 
  dolby_upper |= BIT0;		   //PRG2
  
  dolby_lower |= BIT7;		   //PRG1
  dolby_lower |= BIT6;		   //PRG0
  
  if (dialnorm_settings == ENABLED){
  	 dolby_lower &= ~BIT5;		   //DLM2
  	 dolby_lower &= ~BIT4;		   //DLM1
  	 dolby_lower &= ~BIT3;		   //DLM0
	 }
  else{
  	 dialnorm_settings = DISABLED;
	 dolby_lower |= BIT5;		   //DLM2
  	 dolby_lower |= BIT4;		   //DLM1
  	 dolby_lower |= BIT3;		   //DLM0
	 }
	 
  dolby_lower |= BIT2;		   //PLE
  dolby_lower |= BIT1;		   //PLS
  dolby_lower |= BIT0;		   //PGP
  
  //dolby_lower = 0xFF;		   //
  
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
/*********************************************************************/
// data = the current status of the REGISTER that contains the ALIGNMENT DATA
// returns the 1 if data is correct, 0 if incorrect
// e.g. ERROR=ALIGNMENT_CHECK();

unsigned char ALTERA_ALIGNMENT_CHECK(void)
{
 unsigned char i = 0;
 
 //if ((ALTERA_BUFFER_in[0] == ALIGNED_DATA0) && (ALTERA_BUFFER_in[1] == ALIGNED_DATA1) && (ALTERA_BUFFER_in[2] == ALIGNED_DATA2) && (ALTERA_BUFFER_in[3] == ALIGNED_DATA3)){
 //if ((ALTERA_BUFFER_in[28] & (BIT7|BIT6)) == (BIT7|BIT6)){
 if (ALTERA6 == 0xA8){
 	i = 0;
	error_checker = 0;
	error_counter_constant = ERROR_COUNTER1;
	data_sync_verified = YES;
	} 	 				 
 else if (error_checker <= error_counter_constant)
 	error_checker++;
 else{
 	i = 1;					 // an error has occurred
	error_checker = 0;
	error_counter_constant = ERROR_COUNTER1;
	data_sync_verified = NO;
	}
	
	
 return i;
}
/*****************************************************************************/
void SD_RESET(void)
{
 if (CD){
   if ((reset_enable == YES) && (reset_counter != 0)){
   	  reset_counter--;
	  sd_audio_stable_counter = SD_AUDIO_STABLE_COUNTER_CONSTANT;
	  //SHARC_RESET(100);
	  SD_RESET_ACTIVE;
	  #ifdef SHARC_AVAIALBLE
	  if (sd_reset_only == NO)
	  	 (SHARC_RESET_PORT) &= ~(sharc_reset);	  // reset the SHARC
	  #endif
	  sd_reset_only = NO;
	  }
   else{
   	  if (reset_enable == YES){
		CAT552_RESET(1000);
      	#ifdef CAT552_MAP_ERROR_ENABLED
 		dolby_error_check_complete = NO;
		dolby_audio_cat_error_counter = 0;
		dolby_audio_cat_not_error_counter = 0;
		dolby_audio_cat_error = NO;
		#endif
  		}
	  #ifdef SHARC_AVAILABLE
	  (SHARC_RESET_PORT) |= (sharc_reset);		  // take the SHARC out of reset
	  #endif
   	  SD_RESET_INACTIVE;
	  //wait(100);
	  reset_enable = NO;
	  reset_counter = RESET_VECTOR_CONSTANT;
	  }
   }
 else{
   	reset_counter = RESET_VECTOR_CONSTANT;
	}
}					

/******** THIS IS THE END OF THE ALTERA SUBROUTINES ***************/
/******************************************************************/
void READ_GS1560_STATUS(void)
{
 rc_byp = RC_BYP_mask & PINE;		
 lock60 = lock60_mask & PIND;		
 smpte =  SMPTE_mask & PING;		
 sd_hd =  SD_HD_mask & PINE;		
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
/*********************************************************************/
void CONFIGURE_ALTERA(void)
{
 ALTERA_IN_RESET();
 //CD_NOT_DETECTED_ALTERA_IN_RESET();
 //RESET_VECTOR_init();
 wait(10);
 ALTERA_IN_NORMAL_OPERATION();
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
/*************************************************************************/
//          READ DIP SWITCHES
/*************************************************************************/
void PROCESS_DIP_SWITCHES(void)
{
	unsigned char data;
	
	//DIP_SWITCHES = MIRROR(DIP_SWITCHES);
	
	   
//	if ((dip_switch_enabled == YES) && (dashboard_enabled == NO)){ // ARE DIP SWITCHES ENABLED			   
   	   CLI();
	   dolby_selector = 0;
	   group3_sel = 0;
	   //downmix_settings = LTRT;
	   dolby_swap = NO;
	   dolby_enabled = YES;
	   dolby_stereo_output = 0;
	   
//	if ((DIP_SWITCHES & BIT0) == 0)
//	  dolby_selector += 4;
	  if ((DIP_SWITCHES & BIT1) == 0)
	     dolby_stereo_output = 1;
	  if ((DIP_SWITCHES & BIT2) != 0)
	  	 dolby_enabled = NO;
	
	  //if (dolby_enabled == NO)
	  //	 dolby_selector = 4;
	  //else{
	  if ((DIP_SWITCHES & BIT4) == 0)
	  	 dolby_selector += 4;
	  if ((DIP_SWITCHES & BIT5) == 0)
	  	 dolby_selector += 2;
	  if ((DIP_SWITCHES & BIT3) == 0)
	   	 dolby_selector += 1;
	  //}
	  
	  if ((DIP_SWITCHES & BIT4) == 0)
	  	   	  group3_sel += 2;
	  if ((DIP_SWITCHES & BIT5) == 0)
	  	   	  group3_sel += 1;
	 
	   //ALTERA_write();
	  SEI();
//	  }

}	

