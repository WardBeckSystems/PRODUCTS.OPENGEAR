// D6203A.C

//#include <iom128v.h>
#include <ioCAN128v.h>
#include <macros.h>
//#include "D6203A.h"
#include "common.h"
#include "paramdef.h"
#include "OpenGear.h"
#include "CANmsg.h"
#include "CAN.h"
#include "Dashboard.h"

// CONSTANTS

#define BIT_COUNTER  	8
//#define LOCK_COUNTER 	200
#define LOCK_COUNTER 	25

#define MODE1				 1  // OUT1 = IN1, OUT2 = IN1
#define MODE2				 2	// OUT1 = IN2, OUT2 = IN2
#define MODE3				 3	// OUT1 = IN1, OUT2 = IN2
#define MODE4				 4	// OUT1 = REF1, OUT2 = REF1
#define MODE5				 5	// OUT1 = REF2, OUT2 = REF2
#define MODE6				 6	// INVALID ERROR

unsigned char board_revision = SPACE;
unsigned char paes1_lock = NO, paes2_lock = NO;
unsigned char peq1_active = NO, peq2_active = NO;
unsigned char adc_reset = NO;
//unsigned char dashboard_enabled = YES;
unsigned char dip_switch_enabled = NO;
unsigned char reset_adc = NO;

unsigned char aes1_lock = 0, paes1_lock;
unsigned char reference_sel = INTERNAL_REF;
unsigned char preference_sel = 0xFF;
unsigned int clocks_stable_count = NO, reset_count = 0;
unsigned char clocks_stable = NO;

unsigned char Astatus_change = NO, sample_rate_change = NO;
					

void PROCESS_MODES(void);
void PARAMETER_UPDATE(void);

// PUSHBUTTON SUBROUTINES

void PROCESS_EQ_PUSHBUTTONS(void);
void TRANSLATE_EQ_PUSHBUTTONS(void);
unsigned char READ_SWITCHES(void);
void TRANSLATE_SWITCHES(unsigned char data);
void DEBOUNCE_PUSHBUTTONS(void);
void ALTERA_translate(void);

unsigned char adc_reset_complete = NO;
unsigned int count = 0;
unsigned char ad_master_mode = YES;
unsigned char ad_zcal = YES;

//extern unsigned char mode;
//extern unsigned char pb_release, pb_counter;
//extern unsigned char pushbuttons, pb, eq_refresh;
//extern unsigned char eq1_active, eq2_active;
//extern unsigned char eq_pushbuttons;
//extern unsigned char select1, select2;
//extern unsigned char calibration_mode;

// from CAN.c

//extern unsigned char mod_address, aes1_lock, aes2_lock, eq1_active, eq2_active, select1, select2;
//extern unsigned char paes1_lock, paes2_lock, peq1_active, peq2_active, pselect1, pselect2;
//extern unsigned char reboot_device;
//extern unsigned char receptions, destination_address, message_type, message_type_response, length;
//extern unsigned char flags, frame_count, mob_temp;
//extern unsigned char allow_tx, command_response, initial_start;
//extern unsigned long time_elasped, timer_constant;
//extern CanBuffer MOb_buffer[NO_MOb_buffers];

//extern unsigned char MultiFrameMessageTransmission(MultiFrameMessage MessageTemp,
//		 	  									char *message_buffer, unsigned char frames_transmitted);
void CAN_TX_TIMER(void);
extern void CANTX(unsigned char MOB_identifier);
void ALTERA_write(void);

unsigned char lock_status_changed = YES;
unsigned char da_disabled = NO, initial_write = YES;

/*****************************************************************/
// call this routine to write to the audio reciever
void ALTERA_write(void)
{
 unsigned char data_upper = 0xFF, data_lower = 0xFF, temp;
 
 temp = INVERT_DATA(dip_switches);
 
 if (initial_write == NO){
  if ((dip_switch_enabled == YES) && (dashboard_enabled == NO)){ // ARE DIP SWITCHES ENABLED			   
   temp = INVERT_DATA(dip_switches);
 
   reference = 0;
   if ((temp & BIT6) != 0)
 	reference += 1;
   if ((temp & BIT7) != 0)
    reference += 2;
	
   sample_rate = 0;
   if ((temp & BIT3) != 0)
 	sample_rate += 1;
   if ((temp & BIT4) != 0)
 	sample_rate += 2;
   if ((temp & BIT5) != 0)
    sample_rate += 4;
 
   if (sample_rate > 4)
 	sample_rate = 4;
   }
 
/*  if ((temp & BIT2) != 0)
 	da_disabled = YES;
  else
    da_disabled = NO;*/
	
  //if (Astatus == NO_LOCK)
 //	reference_sel = INTERNAL_REF;
  //else
  //  reference_sel = reference;
  
  if ((Astatus != NO_LOCK) && (clocks_stable == YES))
  	 reference_sel = reference;
  else
     reference_sel = INTERNAL_REF;
	 
  }
  
 data_upper = 0;
 data_lower = (da_disabled << 7) | (reference_sel << 5) | (sample_rate << 2) | (reference);
  
 ALTERA1 = write_data(data_upper);
 ALTERA2 = write_data(data_lower);
 
 STROBE_WRITE_LOW;
 STROBE_WRITE_HIGH;
 STROBE_WRITE_LOW;
  
}

			
  