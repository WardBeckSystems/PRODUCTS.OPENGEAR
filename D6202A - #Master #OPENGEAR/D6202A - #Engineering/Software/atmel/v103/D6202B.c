// D6202B.C

//#include <iom128v.h>
//#include <ioCAN128v.h>
//#include <macros.h>
//#include "D6202B.h"
#include "common.h"
#include "paramdef.h"
#include "OpenGear.h"
#include "CANmsg.h"
//#include "altera.h"
#include "CAN.h"
#include "Dashboard.h"

// CONSTANTS

//#define BIT_COUNTER  	8
//#define LOCK_COUNTER 	200
#define LOCK_COUNTER 	25

#define MODE1				 1  // OUT1 = IN1, OUT2 = IN1
#define MODE2				 2	// OUT1 = IN2, OUT2 = IN2
#define MODE3				 3	// OUT1 = IN1, OUT2 = IN2
#define MODE4				 4	// OUT1 = REF1, OUT2 = REF1
#define MODE5				 5	// OUT1 = REF2, OUT2 = REF2
#define MODE6				 6	// INVALID ERROR


unsigned char board_revision = SPACE;
unsigned char input1 = ACTIVE, input2 = ACTIVE;
unsigned char dip_switch_enabled = NO;

void PROCESS_MODES(void);
void PARAMETER_UPDATE(void);

// PUSHBUTTON SUBROUTINES

void PROCESS_EQ_PUSHBUTTONS(void);
void TRANSLATE_EQ_PUSHBUTTONS(void);
unsigned char READ_SWITCHES(void);
void TRANSLATE_SWITCHES(unsigned char data);
void DEBOUNCE_PUSHBUTTONS(void);


//extern unsigned char mode;
extern unsigned char pb_release, pb_counter;
extern unsigned char pushbuttons, pb, eq_refresh;
extern unsigned char eq1_active, eq2_active;
extern unsigned char eq_pushbuttons;
extern unsigned char select1, select2;

extern void CS8416_write1(unsigned char address, unsigned char data);  //this routine writes data to the audio receiver
extern void CS8416_write2(unsigned char address, unsigned char data);  //this routine writes data to the audio receiver


void ALTERA_RESET(unsigned int delay);//proto power up reset
void ALTERA_write(void);//shift bits into altera
void ALTERA_read(void);//shift 120 bits out store in altera1-18

// from altera.c

extern unsigned char read_data(void);//read byte from altera , used by altera read
extern unsigned char read_data1(void);//read byte from altera , used by altera read
extern unsigned char read_data2(void);//read byte from altera , used by altera read
extern void write_data(unsigned char data_out);


// from CAN.c

extern unsigned char mod_address, aes1_lock, aes2_lock, eq1_active, eq2_active, select1, select2;
extern unsigned char paes1_lock, paes2_lock, peq1_active, peq2_active, pselect1, pselect2;
extern unsigned char reboot_device;
extern unsigned char receptions, destination_address, message_type, message_type_response, length;
extern unsigned char flags, frame_count, mob_temp;
extern unsigned char allow_tx, command_response, initial_start;
extern unsigned long time_elasped, timer_constant;
extern unsigned char parameter_change = NO, parameter_refresh = PARAMETER_MIN;
extern unsigned char parameter_tx_complete = NO;
extern CanBuffer MOb_buffer[NO_MOb_buffers];

extern void CANTX(unsigned char MOB_identifier);

unsigned char src_reset = YES, src_reset_count = 0;

#define SRC_CONSTANT 	3
#ifdef AES2_AVAILABLE
/********************************************************/
void PROCESS_MODES(void)
{
   if ((mode == OUTPUT_1x8) || (mode == OUTPUT_2x4) || (mode == OUTPUT_1x8_SRC)){
   	  input1 = ACTIVE;
	  if (eq1_active == NO)
	  	 CS8416_write1(0x04,0x80); // GPO = IN1, OUT1 = IN1
	  else if (eq1_active == YES)
	  	 CS8416_write1(0x04,0x89); // GPO = IN1_EQ, OUT1 = IN1_EQ
	  }
   else{
      input1 = INACTIVE;
	  }
	  
   if ((mode == OUTPUT_2x4) || (mode == OUTPUT_1x8_SRC)){
	  input2 = ACTIVE;
	  if (eq2_active == NO)
	  	 CS8416_write2(0x04,0x80); // GPO = IN2, OUT1 = IN2
	  else if (eq2_active == YES)
	  	 CS8416_write2(0x04,0x89); // GPO = IN2_EQ, OUT1 = IN2_EQ
	  	 }
     else{
      input2 = INACTIVE;
	  }
}
#endif
/********************************************************/
void PROCESS_MODES(void)
{
   input1 = ACTIVE;
   if (eq1_active == NO)
	 	 CS8416_write1(0x04,0x80); // GPO = IN1, OUT1 = IN1
   else if (eq1_active == YES)
	  	 CS8416_write1(0x04,0x89); // GPO = IN1_EQ, OUT1 = IN1_EQ
 }

/*************************************************************/
void PROCESS_EQ_PUSHBUTTONS(void)
{
 eq_pushbuttons = READ_SWITCHES();
 TRANSLATE_SWITCHES(eq_pushbuttons);
 DEBOUNCE_PUSHBUTTONS();
 TRANSLATE_EQ_PUSHBUTTONS();
}
/**************************************************************/
unsigned char READ_SWITCHES(void)
{
 unsigned char data_out = 0;
 
 if ((EQ1_SWITCH) == 0)
 	data_out |= BIT0;
 else 
 	data_out &= ~BIT0;
	
 if ((EQ2_SWITCH) == 0)
 	data_out |= BIT1;
 else 
 	data_out &= ~BIT1;

 return data_out;
}
/**************************************************************/
void TRANSLATE_SWITCHES(unsigned char data)
{
	//if (pb_release == NO && pb == NO){	   // if pb has been released and pb acknowledged than allow for new push
  if ((data & EQ_PUSHBUTTON_MASK) != 0){
	if ((pb_release == NO) && (pb == NO)){
		   pb = YES;	   	  // pb is pressed
		   eq_refresh = YES;
		   }
	}
		
	else{
		if (pb == YES){
		   pb_release = YES;
		   }
	}
}	
/**************************************************************/
void DEBOUNCE_PUSHBUTTONS(void)
{
 if (pb_release == YES){
 	if (pb_counter < EQ_PUSHBUTTON_DEBOUNCE)
	   pb_counter++;
	else{
		pb_counter = 0;
		pb_release = NO;
		pb = NO;
		}
	}
}
/***************************************************************/
void TRANSLATE_EQ_PUSHBUTTONS(void)
{
 if (eq_refresh == YES){
 	eq_refresh = NO;
	
	if ((eq_pushbuttons & BIT0) != NO)
	   eq1_active = eq1_active ^ BIT0;
#ifdef AES2_AVAILABLE
	if ((eq_pushbuttons & BIT1) != NO)
	   eq2_active = eq2_active ^ BIT0;
#endif	   
	}
}	
/*****************************************************************/
// call this routine to write to the audio reciever
void ALTERA_write(void)
{
 unsigned char data_upper = 0, data_lower = 0;
 
 #ifdef AES2_AVAILABLE

  if ((dip_switch_enabled == YES) && (dashboard_enabled == NO)){ // ARE DIP SWITCHES ENABLED			   
   
   mode = 0;
   if ((dip_switches & BIT0) == 0)
   	  mode += 2;
   
   if ((dip_switches & BIT1) == 0)
   	  mode += 1;
   
   if (mode >= 2)
   	  mode = 2;
	  
   if ((dip_switches & BIT2) == 0)
   	  tone_generation1 = YES;
   else
   	   tone_generation1 = NO;
   
   if ((dip_switches & BIT3) == 0)
   	  tone_generation2 = YES;
   else
   	   tone_generation2 = NO;
       
   }

   // TONE GENERATORS
   
   if (tone_generation1 == YES)
	   data_lower &= ~BIT2;
   else
	   data_lower |= BIT2;
	
   if (tone_generation2 == YES)
	   data_lower &= ~BIT3;
   else
	   data_lower |= BIT3;
   
   if (src_reset == YES)
   	  data_lower &= ~BIT5;
   else
   	  data_lower |= BIT5;
   
   if (src_reset_count == SRC_CONSTANT){
   	  src_reset = NO;
	  src_reset_count = 0;
	  }
   else
      src_reset_count++;
	  
   if (mode == OUTPUT_1x8){    	  //SRC OFF, OUT1= AES1, OUT2= AES1
	  data_lower &= ~(BIT4|BIT1|BIT0);
	  tone_generation2 = NO;
	  eq2_active = NO;
	  }
   else if (mode == OUTPUT_2x4){  //SRC OFF, OUT1= AES1, OUT2= AES2
	  data_lower |= (BIT1);
	  data_lower &= ~(BIT4|BIT0);
	  } 
   else{		 				 //SRC ON, OUT1 = SRC, OUT2=SRC
	   mode = OUTPUT_1x8_SRC;
	   tone_generation1 = NO;
	   tone_generation2 = NO;
	   if (aes2_lock == YES){	 // src on out1 = src, out2 = src
	   	  data_lower |= (BIT4|BIT2|BIT1|BIT0);
	   	  data_lower &= ~(BIT3);
	   	  }
	   else{		 			 //SRC OFF, OUT1= AES1, OUT2= AES1
	      data_lower &= ~(BIT4|BIT1|BIT0);
		  data_lower |= (BIT2|BIT3);
	  	  }
	   }

 data_upper = ((INVERT_DATA(aes1_lock) & BIT0) << 7) | ((INVERT_DATA(aes2_lock) & BIT0) << 6);

#endif
#ifndef AES2_AVAILABLE
 data_lower |= BIT2;
 data_lower |= BIT3;
 data_lower &= ~(BIT4|BIT1|BIT0);
 data_upper = ((INVERT_DATA(aes1_lock) & BIT0) << 7);

#endif
 
 write_data(data_upper);
 write_data(data_lower);
 
 STROBE_WRITE_LOW;
 STROBE_WRITE_HIGH;
 STROBE_WRITE_LOW;
}
/******** THIS IS THE END OF THE ALTERA SUBROUTINES ***************/
