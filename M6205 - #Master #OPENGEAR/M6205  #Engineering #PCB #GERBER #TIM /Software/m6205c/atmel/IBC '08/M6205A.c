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

#define  SD_RESET_INACTIVE  		PORTC |= BIT3
#define  SD_RESET_ACTIVE			PORTC &= ~BIT3
#define  RESET_VECTOR_CONSTANT		1000
#define  DIP_SWITCHES_PIN			PINA

unsigned char reset_enable = NO;
unsigned int reset_counter;
unsigned char dip_switches;

extern void wait(int time);
extern unsigned char INVERT_DATA(unsigned char data);
unsigned char board_revision = SPACE;
void SD_RESET(void);
unsigned char VOLUME_Table(unsigned char most_significant, unsigned char least_significant);
void PROCESS_DIP_SWITCHES(void);
void READ_DIP_SWITCHES(void);

/********************************************************/
void READ_DIP_SWITCHES(void)
//Because Dashboard can override these settings only acknowledge
//a state change in jumpers.
{
 dip_switches = DIP_SWITCHES_PIN;
}

/*****************************************************************/
// call this routine to write to the audio reciever
void PROCESS_DIP_SWITCHES(void)
{
   dip_switches = INVERT_DATA(dip_switches);
   if ((dip_switches & BIT0) == 0)
   	  max_programs = 4;
   else
   	  max_programs = 8;
   
}
/*****************************************************************************/
void SD_RESET(void)
{
 if (smpte){
   if ((reset_enable == YES) && (reset_counter != 0)){
   	  reset_counter--;
	  SD_RESET_ACTIVE;
	  }
   else{
      if (reset_enable == YES){
	  	//dolby_audio_cat_error_counter = 0;
 	  	//dolby_audio_cat_not_error_counter = 0;
	  	//dolby_error_check_complete = NO;
	  	//dolby_audio_cat_error = NO;
	  	//dsp_sync_detected = NO;
  		//dsp_sync_detector_disable = YES;
		}
	  
	  SD_RESET_INACTIVE;
   	  reset_enable = NO;
	    
	  
	  //if (dolby_audio_cat_error == NO)
	  //	 ERROR_LED_OFF;
	  
	  //reset_interrupt_enable = NO;
	  //PORTF &= ~BIT3;
	  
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
