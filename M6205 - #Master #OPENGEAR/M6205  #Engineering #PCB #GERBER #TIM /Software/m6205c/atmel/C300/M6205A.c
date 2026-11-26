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


#define ERROR_COUNTER				1000
#define ERROR_COUNTER1				4000


unsigned char reset_enable = NO;
unsigned int reset_counter;
unsigned char dip_switches;
unsigned int error_checker = 0;
unsigned int error_counter_constant = ERROR_COUNTER;
unsigned char error0 = 0;

unsigned char sd_reset_only = NO;

extern void wait(int time);
extern unsigned char INVERT_DATA(unsigned char data);
unsigned char board_revision = SPACE;
void SD_RESET(void);
unsigned char VOLUME_Table(unsigned char most_significant, unsigned char least_significant);
void PROCESS_DIP_SWITCHES(void);
void READ_DIP_SWITCHES(void);
unsigned char ALTERA_ALIGNMENT_CHECK(void);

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
	  //SHARC_RESET(100);
	  SD_RESET_ACTIVE;
	  if (sd_reset_only == NO)
	  	 (SHARC_RESET_PORT) &= ~(sharc_reset);	  // reset the SHARC
	  sd_reset_only = NO;
	  }
   else{
      if (reset_enable == YES){
		NOP();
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
