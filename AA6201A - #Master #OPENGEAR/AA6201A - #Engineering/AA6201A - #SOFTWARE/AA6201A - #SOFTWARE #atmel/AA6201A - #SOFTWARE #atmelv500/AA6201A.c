// AA6201A.C

#include "common.h"
#include "paramdef.h"
#include "OpenGear.h"
#include "CANmsg.h"
#include "CAN.h"
#include "Dashboard.h"

// CONSTANTS

#define AD_CONVERTER_AA6201A_CONSTANT	3000

unsigned char input = INPUT1;
unsigned char dip_switch_enabled = NO;
unsigned char parameter_change = NO;
unsigned char parameter_tx_complete = YES;
unsigned char parameter_refresh = NO;
unsigned int input2_count = 0;
unsigned int input1_count = 0;
unsigned int silence_threshold = CONSTANT_45dBu;

void PROCESS_MODES(void);
void PARAMETER_UPDATE(void);
void AD_CONVERTER_AA6201A_SETUP(void);

void SAVE_INFORMATION_EEPROM(void);
void RESTORE_INFORMATION_EEPROM(void);
unsigned char CALIBRATION_TABLE(unsigned char most_significant, unsigned char least_significant);

/********************************************************/
void PROCESS_MODES(void)
{
 if ((dip_switch_enabled == YES) && (dashboard_enabled == NO)){ // ARE DIP SWITCHES ENABLED			   
  	dip_switches = INVERT_DATA(dip_switches);
	//mode = (dip_switches & (BIT5|BIT4)) >> 4;
	mode = 0;
	if ((dip_switches & BIT5) != 0)
	 mode += 1;
	if ((dip_switches & BIT4) != 0)
	 mode += 2;
		
	if (mode > MONO_CHA)
	   mode = MONO_CHA;
	   
  	}
 
 if (silence_detection_threshold == SILENCE_20dBu)
 	silence_threshold = CONSTANT_20dBu;
 else if (silence_detection_threshold == SILENCE_25dBu)
 	silence_threshold = CONSTANT_25dBu;
 else if (silence_detection_threshold == SILENCE_30dBu)
 	silence_threshold = CONSTANT_30dBu;
 else if (silence_detection_threshold == SILENCE_35dBu)
 	silence_threshold = CONSTANT_35dBu;
 else if (silence_detection_threshold == SILENCE_40dBu)
 	silence_threshold = CONSTANT_40dBu;
 else if (silence_detection_threshold == SILENCE_45dBu)
 	silence_threshold = CONSTANT_45dBu;
 else if (silence_detection_threshold == SILENCE_50dBu)
 	silence_threshold = CONSTANT_50dBu;
 else if (silence_detection_threshold == SILENCE_55dBu)
 	silence_threshold = CONSTANT_55dBu;
 else if (silence_detection_threshold == SILENCE_60dBu)
 	silence_threshold = CONSTANT_60dBu;
 
 if (mode == STEREO){
   	U1_A_LOW;
	U1_B_LOW;
	U1_C_HIGH;
	U5_A_HIGH;
	U5_C_LOW;
	}
 else if (mode == MONO){
    mode = MONO;
	U1_A_LOW;
	U1_B_HIGH;
	U1_C_LOW;
	U5_A_LOW;
	U5_C_HIGH;
	}
 else{// if (mode == MONO_CHA){
    mode = MONO_CHA;
	U1_A_LOW;
	U1_B_LOW;
	U1_C_HIGH;
	U5_A_LOW;
	U5_C_HIGH;
	}
/* else{
    mode = MONO_CHB;
	U1_A_HIGH;
	U1_B_HIGH;
	U1_C_LOW;
	U5_A_HIGH;
	U5_C_LOW;
	}*/
}
/*****************************************************/
void AD_CONVERTER_AA6201A_SETUP(void)
{
 unsigned char temp;
 
 if (ad_flag == READ){
 	AD_CONVERTER_RESULT();
	}
 else if (ad_flag == WAIT){
 	if (ad_counter != 0){
	   ad_counter--;
	   }
	else{
	   ad_flag = RESET;
	   ad_counter = AD_CONVERTER_AA6201A_CONSTANT;
	   //ad_result = 0;
	   
	   if (input == INPUT2){
	   	  //if (ad_result > INACTIVE){
		  temp = CALIBRATION_TABLE(calibration_right_upper, calibration_right_lower);
		  if (calibration_right_upper == 0xFF){
	   	  	 if (temp > ad_result)
	   	  	 	ad_result = 0;
	   		 else
	   	   	 	 ad_result = ad_result - temp;
	   	  	 }
	      else
	   	     ad_result = ad_result + calibration_right_lower;
	 
		  if (ad_result > silence_threshold){
	  	  	 audio2 = YES;
			 input2_count = 0;
	   	     }
		  else{
		  
	  	  	  if (timer0_interrupt_occurred[1] > 0){
			  	 input2_count = input2_count + timer0_interrupt_occurred[1];
			  	 timer0_interrupt_occurred[1] = 0;
				 }
				 
			  if (input2_count >= (silence_detection_time_interval*10*500)){
			  	 audio2 = NO;
				 input2_count = (silence_detection_time_interval*10*500);
				 }
				 
		      }
	   	  }
	   else{
	   	  //if (ad_result > INACTIVE){
		  temp = CALIBRATION_TABLE(calibration_left_upper, calibration_left_lower);
		  if (calibration_left_upper == 0xFF){
	   	  	 if (temp > ad_result)
	   	  	 	ad_result = 0;
	   		 else
	   	   	 	 ad_result = ad_result - temp;
	   	  	 }
	      else
	   	     ad_result = ad_result + calibration_left_lower;
	 
		  if (ad_result > silence_threshold){
	  	  	 audio1 = YES;
			 input1_count = 0;
			 }
	   	  else{
		  
	  	  	  if (timer0_interrupt_occurred[0] > 0){
			  	 input1_count = input1_count + timer0_interrupt_occurred[0];
			  	 timer0_interrupt_occurred[0] = 0;
				 }
				 
			  if (input1_count >= (silence_detection_time_interval*10*500)){
			  	 audio1 = NO;
				 input1_count = (silence_detection_time_interval*10*500);
				 }
				 
		      }
	   	  }
	   }
	}
 else if (ad_flag == RESET){
 	if (input == INPUT2){	   
	   ADMUX = INPUT1; 	 //select adc input 1
	   input = INPUT1;
	   }
	else{
	   input = INPUT2;
	   ADMUX = INPUT2;
	   }
 	
	ADCSRA |= BIT6;
	ad_flag = READ;
	}
 else{
 	  ad_flag = WAIT;
	  }
}
/******************************************************************/
unsigned char CALIBRATION_TABLE(unsigned char most_significant, unsigned char least_significant)
{
 unsigned char result=0;
 unsigned int data=0;
 
 data = most_significant << 8;
 data = data | least_significant;
 
 if (most_significant == 0xFF){
 	data = INVERT_DATA(data);
	data++;
	result = data;
	}
 else if (least_significant == 0)
 	result = 0;
 else //if (data > 0)
    result = least_significant;

 return result;
}	 

/******** THIS IS THE END OF THE ALTERA SUBROUTINES ***************/
