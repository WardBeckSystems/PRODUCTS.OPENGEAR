// M6203A.C

//#include <iom128v.h>
#include "common.h"


//unsigned char ALTERA1, ALTERA2, ALTERA3, ALTERA4, ALTERA5, ALTERA6;
//unsigned char ALTERA7, ALTERA8, ALTERA9, ALTERA10, ALTERA11, ALTERA12;
//unsigned char ALTERA13, ALTERA14, ALTERA15, ALTERA16, ALTERA17, ALTERA18;

//unsigned char pALTERA13 = 0x00;

int i, lock60_counter, lock60_loop, lock60_nolock_limit, lock60_lock_limit;

unsigned char rc_byp=0, smpte=0, sd_hd=0, lock60=0, lock60_dynamic=0;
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

extern unsigned char sdi_format;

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
void PROCESS_SDI_LOCK_STATUS_UPDATE(void);
void PROCESS_DIP_SWITCHES(void);
void PROCESS_AUDIO_FORMAT(void);


extern void wait(int time);
extern unsigned char INVERT_DATA(unsigned char data);
unsigned char board_revision = SPACE;


		

/******************************************************************/
void READ_GS2975_STATUS(void)
{
 los = los_mask & PINA;		
 //lock60 = lock60_mask & PINA;  // REMOVED BY PL		
 //smpte =  SMPTE_mask & PING;		
 sd_hd =  SD_HD_mask & PIND;	
 ss = (PINA & (BIT3 | BIT2 | BIT1)) >> 1;
 
 //lock60 = LOCK;
 //sd_hd = 0;
 //ss = SR_1G5;
 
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
/* Function Name: PROCESS_SDI_LOCK_STATUS
** Created by: PL 
** Date: Jan 10, 09
** Description: Function reads the lock status (Pin 4 of PORTA) 100 times.  This 
   				Function ensures that the lock status is locked 95 (adjustable
				by changing the lock60_lock_limit) times out of
				a hundred in order for lock60=0x10.
				
				Alternatively, lock60=0 when the lock status loses lock
				10 (adjustable by changing the lock60_nolock_limit) times out 
				of 100
				
********************************************************************/  				
void PROCESS_SDI_LOCK_STATUS_UPDATE(void)
{
 lock60_counter = 0;
 lock60_loop = 100;
 lock60_nolock_limit = 5;
 lock60_lock_limit = 95;
 
 switch(lock60){
 	case 0x00: // When Lock60 is not locked
 		 PORTC |= BIT1;
   	 	 for (i=0; i<= lock60_loop; i++){
		 	 WDR();
			 lock60_dynamic = lock60_mask & PINA;
		 PORTC &= ~BIT1;	 
   	   	 	 if (lock60_dynamic !=0){
	   	  	 	lock60_counter++;
	   		 	}
   		 	}
   
   		 if (lock60_counter >= lock60_lock_limit){
   	  	 	lock60=0x10;
   		 	}
    	 
		 break;
    case 0x10: // When Lock60 is locked
  		 PORTC |= BIT1;
   	 	 for (i = 0; i<= lock60_loop; i++){  
   	  	 	 WDR();
			 lock60_dynamic = lock60_mask & PINA;
		 PORTC &= ~BIT1; 
			 if (lock60_dynamic == 0){
	   	 	 	lock60_counter++;
	  		 	}   
   		 	}
   		 if (lock60_counter >= lock60_nolock_limit){
   	  	 	lock60=0x00;
   		 	}
    
    	 break; 

 }
}
/*************************************************************************/
void PROCESS_SDI_LOCK_STATUS(void)
{
// SDI_OUTPUTS_ENABLED;
 if (lock60 != 0){
	//PORTA |= LED_Y_mask;	 //the signal is valid yellow is on
	//PORTA &= ~LED_R_mask;	 //red is off
	CD = 1;
	LOCK_LED_ON;
	BYPASS_MODE_OFF;
	DDO_MUTE_DISABLED;
 	DATA_NOT_CLOCK_ENABLED;
    SDI_OUTPUTS_ENABLED;
	
	if (sd_hd != 0){
	  //HD_LED_OFF;
	  sdi_format = SD_FORMAT;
	  //if (los == 0){
		NO_LOCK_LED_OFF;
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
	//	 }
/*	  else{
	    NO_LOCK_LED_ON;
		ss = 0;
	  	SR_270_LED_OFF;
	  	SR_1G5_LED_OFF;
	  	SR_3G0_LED_OFF;
	  	}*/
	  }
	  
   else{
	 	//HD_LED_ON;
		sdi_format = HD_FORMAT;
		//if (los == 0){
		  NO_LOCK_LED_OFF;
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
		  //}
/*	    else{
		   NO_LOCK_LED_ON;
		   ss = 0;
		   SR_270_LED_OFF;
	   	   SR_1G5_LED_OFF;
	   	   SR_3G0_LED_OFF;
		   }*/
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
	SDI_OUTPUTS_DISABLED;
	
	}	 
}
