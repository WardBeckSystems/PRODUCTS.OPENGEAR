// M6205A.C

//#include <iom128v.h>
#include <ioCAN128v.h>
#include <macros.h>
#include "common.h"
#include "CANmsg.h"
#include "common.h"
#include "paramdef.h"
#include "OpenGear.h"
#include "CAN.h"
#include "Dashboard1.h"
#include "sharc.h"

#define  SD_RESET_INACTIVE  		PORTC |= BIT3
#define  SD_RESET_ACTIVE			PORTC &= ~BIT3
//#define  RESET_VECTOR_CONSTANT		100
#define  DIP_SWITCHES_PIN			PINA
#define  DIP_SWITCHES_PIN2			PINC


#define ERROR_COUNTER				1000
#define ERROR_COUNTER1				1000


unsigned char reset_enable = NO;
unsigned int reset_counter;
unsigned char dip_switches, dip_switches2;
unsigned int error_checker = 0;
unsigned int error_counter_constant = ERROR_COUNTER;
unsigned char error0 = 0;

unsigned char sd_reset_only = NO;
unsigned char dip_switch_enabled= YES;
unsigned int sd_audio_stable_counter = SD_AUDIO_STABLE_COUNTER_CONSTANT;
unsigned char sd_audio_stable;
unsigned char audio_groups_enabled = 1;
unsigned char gpi=0;
unsigned char pgpi;
unsigned char sdi_no_lock_occurred = YES;

extern void wait(int time);
extern unsigned char INVERT_DATA(unsigned char data);
unsigned char board_revision = SPACE;
void SD_RESET(void);
unsigned char VOLUME_Table(unsigned char most_significant, unsigned char least_significant);
void PROCESS_DIP_SWITCHES(void);
void READ_DIP_SWITCHES(void);
unsigned char ALTERA_ALIGNMENT_CHECK(void);

#ifdef GPI_ENABLED
#define GPI1_INPUT		  gpi & BIT0
#define GPI2_INPUT  	  gpi & BIT1
#define SWITCH2_DEBOUNCE  100

void READ_GPI(void);
void DEBOUNCE_GPI1(void);
void DEBOUNCE_GPI2(void);

unsigned char gpi1_status, gpi2_status;
unsigned char pgpi1_status, pgpi2_status;
unsigned char gpi1_pressed, gpi1_release;
unsigned char gpi2_pressed, gpi2_release;
unsigned char gpo1_active, gpo2_active;
unsigned char gpi1_counter, gpi2_counter;

/**************************************************************/
void READ_GPI(void)
{
	gpi1_status = (GPI1_INPUT);
	gpi2_status = (GPI2_INPUT);
	
	if (gpi1_status != pgpi1_status){
	 	pgpi1_status = gpi1_status;
	 	if ((GPI1_INPUT) == 0){
		   if (gpi1_pressed == NO){
		   	  if (gpo1_active == YES){
		   	  	 gpo1_active = NO;
				 }
		      else{
		   	  	  gpo1_active = YES;
				  }
		   	  }
		   gpi1_pressed = YES;
		   }
	    else{
	 	   if (gpi1_pressed == YES)
		   	  gpi1_release = YES;
		   }
		} 
		
		
	 if (gpi2_status != pgpi2_status){
	 	pgpi2_status = gpi2_status;
	 	if ((GPI2_INPUT) == 0){
		   if (gpi2_pressed == NO){
		   	  if (gpo2_active == YES){
		   	  	 gpo2_active = NO;
				 }
		      else{
		   	  	  gpo2_active = YES;
				  }
		   	  }
		   gpi2_pressed = YES;
		   //GPI2_TALLEY_ON;
		   }
	    else{
	 	   //gpi2_active = NO;
		   if (gpi2_pressed == YES)
		   	  gpi2_release = YES;
		   //GPI2_TALLEY_OFF;
		   }
		}
}
/**************************************************************/
void DEBOUNCE_GPI1(void)
{
 if (gpi1_release == YES){
 	if (gpi1_counter < SWITCH2_DEBOUNCE)
	   gpi1_counter++;
	else{
		gpi1_counter = 0;
		gpi1_release = NO;
		gpi1_pressed = NO;
		}
	}
}
/**************************************************************/
void DEBOUNCE_GPI2(void)
{
 if (gpi2_release == YES){
 	if (gpi2_counter < SWITCH2_DEBOUNCE)
	   gpi2_counter++;
	else{
		gpi2_counter = 0;
		gpi2_release = NO;
		gpi2_pressed = NO;
		}
	}
}
#endif

/********************************************************/
void READ_DIP_SWITCHES(void)
//Because Dashboard can override these settings only acknowledge
//a state change in jumpers.
{
 dip_switches = DIP_SWITCHES_PIN;
 dip_switches2 = MIRROR(DIP_SWITCHES_PIN2);
}

/*****************************************************************/
// call this routine to write to the audio reciever
void PROCESS_DIP_SWITCHES(void)
{
 unsigned char temp;
// if (dip_switch_enabled){
   
   dip_switches = INVERT_DATA(dip_switches);
   dip_switches2 = INVERT_DATA(dip_switches2);

   audio_groups_enabled = 0;
   if ((dip_switches & BIT1) != 0)
   	  audio_groups_enabled += 1;
   if ((dip_switches & BIT0) != 0)
   	  audio_groups_enabled += 2;
   if (audio_groups_enabled > 4)
   	  audio_groups_enabled = 4;
	 		
   if ((dip_switches & BIT5) == 0)
   	  dialnorm_settings = NO;
   else
   	  dialnorm_settings = YES;
  		
   if ((dip_switches & BIT4) == 0)
   	  pcm_delay = NO;
   else
   	  pcm_delay = YES;
   
   if ((dip_switches & BIT3) == 0)
   	  hd_audio_clock = NO;
   else
   	  hd_audio_clock = YES;
  
   metadata_delay = 0;
   if ((dip_switches2 & BIT3) != 0)
   	  metadata_delay += 1;
   if ((dip_switches2 & BIT2) != 0)
   	  metadata_delay += 2;
   if ((dip_switches2 & BIT1) != 0)
   	  metadata_delay += 4;
   if (metadata_delay > 7)
   	  metadata_delay = 7;
   
   //temp = metadata_delay;
   if (metadata_delay == 0)
   	  temp = 0;
   if (metadata_delay == 1)
   	  temp = 7;
   if (metadata_delay == 2)
   	  temp = 6;
   if (metadata_delay == 3)
   	  temp = 5;
   if (metadata_delay == 4)
   	  temp = 4;
   if (metadata_delay == 5)
   	  temp = 3;
   if (metadata_delay == 6)
   	  temp = 2;
   if (metadata_delay == 7)
   	  temp = 1;

	dip_switches2 = temp;
}
/*****************************************************************************/
void SD_RESET(void)
{
 if (smpte){
   if ((reset_enable == YES) && (reset_counter != 0)){
   	  reset_counter--;
	  sd_audio_stable_counter = SD_AUDIO_STABLE_COUNTER_CONSTANT;
	  //SHARC_RESET(100);
	  SD_RESET_ACTIVE;
	  if (sd_reset_only == NO)
	  	 (SHARC_RESET_PORT) &= ~(sharc_reset);	  // reset the SHARC
	  sd_reset_only = NO;
	  }
   else{
      if (reset_enable == YES){
		#ifdef CAT552_MAP_ERROR_ENABLED
 		dolby_error_check_complete = NO;
		dolby_audio_cat_error_counter = 0;
		dolby_audio_cat_not_error_counter = 0;
		dolby_audio_cat_error = NO;
		#endif
  		}
	  
	  (SHARC_RESET_PORT) |= (sharc_reset);		  // take the SHARC out of reset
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
/******************************************************************/
unsigned char VOLUME_Table(unsigned char most_significant, unsigned char least_significant)
{
 unsigned char result=0;
 unsigned int data=0;
 
 data = most_significant << 8;
 data = data | least_significant;
 
 if (most_significant == 0xFF){
 	data = INVERT_DATA(data);
	data++;
	result = 60 - data;
	}
 else if (least_significant == 0)
 	result = 60;
 else //if (data > 0)
    result = least_significant + 60;

 return result;
}	 
/*********************************************************************/
// data = the current status of the REGISTER that contains the ALIGNMENT DATA
// returns the 1 if data is correct, 0 if incorrect
// e.g. ERROR=ALIGNMENT_CHECK();

unsigned char ALTERA_ALIGNMENT_CHECK(void)
{
 unsigned char i = 0;
 
 if ((ALTERA_BUFFER_in[0] == ALIGNED_DATA0) && (ALTERA_BUFFER_in[1] == ALIGNED_DATA1) && (ALTERA_BUFFER_in[2] == ALIGNED_DATA2) && (ALTERA_BUFFER_in[3] == ALIGNED_DATA3)){
 //if ((ALTERA_BUFFER_in[28] & (BIT7|BIT6)) == (BIT7|BIT6)){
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

void SHIFT_OUT(unsigned char data_out);

/********************************************************************/
void SHIFT_OUT(unsigned char data_out)
{
 unsigned char i;
 
 SHIFT_STROBE_LOW;
 SHIFT_CLOCK_LOW;		  	  	  // have clock low
 
 for (i=0;i<BIT_COUNTER;i++) 	  			  //BIT COUNTER = 8
 {
  if ((data_out & BIT7) == 0)
  	 SHIFT_DATA_WRITE_LOW;		   	      // send 0 for data
  else
  	 SHIFT_DATA_WRITE_HIGH;			  // send 1 for data
  
  data_out = data_out << 1;	 	  // left shift 1 place

  SHIFT_CLOCK_HIGH;
  SHIFT_CLOCK_LOW;
  }
  
  SHIFT_STROBE_HIGH;
}
