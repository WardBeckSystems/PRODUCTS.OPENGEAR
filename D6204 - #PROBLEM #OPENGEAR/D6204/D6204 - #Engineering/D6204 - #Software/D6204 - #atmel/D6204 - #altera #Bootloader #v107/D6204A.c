// D6204A.C
 
#include <ioCAN128v.h>
#include <macros.h>
#include "common.h"
#include "D6204A.h"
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


unsigned char dip_switch_enabled = NO;


void PROCESS_MODES(void);
void PARAMETER_UPDATE(void);
void SAVE_INFORMATION_EEPROM(void);
void RESTORE_INFORMATION_EEPROM(void);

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

// from CAN.c

extern unsigned char mod_address, aes1_lock, aes2_lock, eq1_active, eq2_active, select1, select2;
extern unsigned char paes1_lock, paes2_lock, peq1_active, peq2_active;
extern unsigned char reboot_device;
extern unsigned char receptions, destination_address, message_type, message_type_response, length;
extern unsigned char flags, frame_count, mob_temp;
extern unsigned char allow_tx, command_response, start_parameter_dump;
extern unsigned char parameter_dump_started;
extern unsigned long time_elasped, timer_constant;
extern unsigned char parameter_change = NO, parameter_refresh = PARAMETER_MIN;
extern unsigned char parameter_tx_complete = NO;
extern CanBuffer MOb_buffer[NO_MOb_buffers];

//extern unsigned char MultiFrameMessageTransmission(MultiFrameMessage MessageTemp,
//		 	  									char *message_buffer, unsigned char frames_transmitted);
void DATA_SETUP(void);
void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index);
void CAN_TX_TIMER(void);
extern void CANTX(unsigned char MOB_identifier);


/********************************************************/
void PROCESS_MODES(void)
{
   	  if (eq1_active == NO)
	  	 CS8416_write1(0x04,0x80); // GPO = IN1, OUT1 = IN1
		 //CS8416_write1(0x04,0x89); // GPO = IN1_EQ, OUT1 = IN1_EQ
	  else if (eq1_active == YES)
	  	 CS8416_write1(0x04,0x89); // GPO = IN1_EQ, OUT1 = IN1_EQ
		 //CS8416_write1(0x04,0x80); // GPO = IN1, OUT1 = IN1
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
	if ((eq_pushbuttons & BIT1) != NO)
	   eq2_active = eq2_active ^ BIT0;
	}
}	
/*****************************************************************/
// call this routine to write to the audio reciever
void ALTERA_write(void)
{
 unsigned char data_upper = 0xFF, data_lower = 0xFF;
 
 if ((dip_switch_enabled == YES) && (dashboard_enabled == NO)){ // ARE DIP SWITCHES ENABLED			   
   dip_switches = INVERT_DATA(dip_switches);
   if ((dip_switches & BIT2) != 0)
   	  tone_generation = YES;
   else
   	   tone_generation = NO;
   
   if ((dip_switches & (BIT0|BIT1)) == 0)
   	  calibration = CAL_20DBFS;
   else if (((dip_switches & BIT1) == 0) && ((dip_switches & BIT0) != 0))
   	  calibration = CAL_18DBFS;
   else if (((dip_switches & BIT0) == 0) && ((dip_switches & BIT1) != 0))
   	  calibration = CAL_12DBFS;
   else
   	  calibration = DISABLED;
   }

 if (tone_generation == YES)
   data_lower &= ~BIT2;
 else
   data_lower |= BIT2;
	   
 if (calibration == DISABLED)
   data_lower &= ~(BIT0|BIT1);
 else if (calibration == CAL_20DBFS)
   data_lower |= (BIT0|BIT1);
 else if (calibration == CAL_18DBFS){
   data_lower |= BIT1;
   data_lower &= ~BIT0;
   }
 else{
   calibration = CAL_12DBFS;
   data_lower |= BIT0;
   data_lower &= ~BIT1;
   }
 
 data_upper = (INVERT_DATA(aes1_lock) << 7);
    
 ALTERA1 = write_data(data_upper);
 ALTERA2 = write_data(data_lower);
 
 STROBE_WRITE_LOW;
 STROBE_WRITE_HIGH;
 STROBE_WRITE_LOW;

 ALTERA3 = write_data_read_firmware(data_upper);
 ALTERA4 = write_data_read_firmware(data_lower);
 
 STROBE_WRITE_LOW;
 STROBE_WRITE_HIGH;
 STROBE_WRITE_LOW;
 
   
}
/******************************************************************/
void ALTERA_SORT(void)
{
 // 32 BITS (REG 1)	  		RESERVED
 ALTERA_BUFFER_out[0] = chV;
 ALTERA_BUFFER_out[1] = NO2;
 ALTERA_BUFFER_out[2] = NO0;
 ALTERA_BUFFER_out[3] = NO1;
 
 // 32 BITS (REG 2)	  	  	RESERVED
 ALTERA_BUFFER_out[4] = 0;
 ALTERA_BUFFER_out[5] = 0;
 ALTERA_BUFFER_out[6] = 0;
 ALTERA_BUFFER_out[7] = 0;
 
 // 32 BITS (REG 3)	  		RESERVED
 ALTERA_BUFFER_out[8] = 0;
 ALTERA_BUFFER_out[9] = 0;
 ALTERA_BUFFER_out[10] = 0;
 ALTERA_BUFFER_out[11] = 0;
 
 // 32 BITS (REG 4)	  	  	RESERVED
 ALTERA_BUFFER_out[12] = 0;
 ALTERA_BUFFER_out[13] = 0;
 ALTERA_BUFFER_out[14] = 0;
 ALTERA_BUFFER_out[15] = 0;
 
 // 32 BITS (REG 5)	  		RESERVED
 ALTERA_BUFFER_out[16] = 0;
 ALTERA_BUFFER_out[17] = 0;
 ALTERA_BUFFER_out[18] = 0;
 ALTERA_BUFFER_out[19] = 0;
 
 // 32 BITS (REG 6)	  	  	RESERVED
 ALTERA_BUFFER_out[20] = 0;
 ALTERA_BUFFER_out[21] = 0;
 ALTERA_BUFFER_out[22] = 0;
 ALTERA_BUFFER_out[23] = 0;
 
 // 32 BITS (REG 7)	  		RESERVED
 ALTERA_BUFFER_out[24] = 0;
 ALTERA_BUFFER_out[25] = 0;
}
  