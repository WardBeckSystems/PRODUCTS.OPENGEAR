	.module AV6202A.c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\AV62XX\AV6202\Software\atmel\V101-N~1\AV6202A.c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AV62XX\AV6202\Software\atmel\V101-N~1\AV6202A.c
_input1::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AV62XX\AV6202\Software\atmel\V101-N~1\AV6202A.c
	.dbsym e input1 _input1 c
_input2::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AV62XX\AV6202\Software\atmel\V101-N~1\AV6202A.c
	.dbsym e input2 _input2 c
_dip_switch_enabled::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AV62XX\AV6202\Software\atmel\V101-N~1\AV6202A.c
	.dbsym e dip_switch_enabled _dip_switch_enabled c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\AV62XX\AV6202\Software\atmel\V101-N~1\AV6202A.c
	.dbfunc e PROCESS_MODES _PROCESS_MODES fV
	.even
_PROCESS_MODES::
	.dbline -1
	.dbline 82
; // D6201A.C
; 
; #include "common.h"
; #include "paramdef.h"
; #include "OpenGear.h"
; #include "CANmsg.h"
; #include "CAN.h"
; #include "Dashboard.h"
; 
; // CONSTANTS
; 
; //#define BIT_COUNTER  	8
; //#define LOCK_COUNTER 	200
; #define LOCK_COUNTER 	25
; 
; #define MODE1				 1  // OUT1 = IN1, OUT2 = IN1
; #define MODE2				 2	// OUT1 = IN2, OUT2 = IN2
; #define MODE3				 3	// OUT1 = IN1, OUT2 = IN2
; #define MODE4				 4	// OUT1 = REF1, OUT2 = REF1
; #define MODE5				 5	// OUT1 = REF2, OUT2 = REF2
; #define MODE6				 6	// INVALID ERROR
; 
; 
; unsigned char input1 = ACTIVE, input2 = ACTIVE;
; unsigned char dip_switch_enabled = NO;
; 
; void PROCESS_MODES(void);
; void PARAMETER_UPDATE(void);
; 
; // PUSHBUTTON SUBROUTINES
; 
; void PROCESS_EQ_PUSHBUTTONS(void);
; void TRANSLATE_EQ_PUSHBUTTONS(void);
; unsigned char READ_SWITCHES(void);
; void TRANSLATE_SWITCHES(unsigned char data);
; void DEBOUNCE_PUSHBUTTONS(void);
; 
; 
; //extern unsigned char mode;
; extern unsigned char pb_release, pb_counter;
; extern unsigned char pushbuttons, pb, eq_refresh;
; extern unsigned char eq1_active, eq2_active;
; extern unsigned char eq_pushbuttons;
; extern unsigned char select1, select2;
; 
; extern void CS8416_write1(unsigned char address, unsigned char data);  //this routine writes data to the audio receiver
; extern void CS8416_write2(unsigned char address, unsigned char data);  //this routine writes data to the audio receiver
; 
; 
; void ALTERA_RESET(unsigned int delay);//proto power up reset
; void ALTERA_write(void);//shift bits into altera
; void ALTERA_read(void);//shift 120 bits out store in altera1-18
; 
; // from altera.c
; 
; extern unsigned char read_data(void);//read byte from altera , used by altera read
; extern unsigned char read_data1(void);//read byte from altera , used by altera read
; extern unsigned char read_data2(void);//read byte from altera , used by altera read
; extern void write_data(unsigned char data_out);
; 
; 
; // from CAN.c
; 
; extern unsigned char mod_address, aes1_lock, aes2_lock, eq1_active, eq2_active, select1, select2;
; extern unsigned char paes1_lock, paes2_lock, peq1_active, peq2_active, pselect1, pselect2;
; extern unsigned char reboot_device;
; extern unsigned char receptions, destination_address, message_type, message_type_response, length;
; extern unsigned char flags, frame_count, mob_temp;
; extern unsigned char allow_tx, command_response, initial_start;
; extern unsigned long time_elasped, timer_constant;
; extern unsigned char parameter_change, parameter_refresh;
; extern unsigned char parameter_tx_complete;
; extern CanBuffer MOb_buffer[NO_MOb_buffers];
; 
; extern void CANTX(unsigned char MOB_identifier);
; 
; void SAVE_INFORMATION_EEPROM(void);
; void RESTORE_INFORMATION_EEPROM(void);
; 
; /********************************************************/
; void PROCESS_MODES(void)
; {
	.dbline -2
L3:
	.dbline 0 ; func end
	ret
	.dbend
; }
; /*************************************************************
; void PROCESS_EQ_PUSHBUTTONS(void)
; {
;  eq_pushbuttons = READ_SWITCHES();
;  TRANSLATE_SWITCHES(eq_pushbuttons);
;  DEBOUNCE_PUSHBUTTONS();
;  TRANSLATE_EQ_PUSHBUTTONS();
; }
; /**************************************************************
; unsigned char READ_SWITCHES(void)
; {
;  unsigned char data_out = 0;
;  
;  if ((EQ1_SWITCH) == 0)
;  	data_out |= BIT0;
;  else 
;  	data_out &= ~BIT0;
; #ifdef AES2_AVAILABLE
;  if ((EQ2_SWITCH) == 0)
;  	data_out |= BIT1;
;  else 
;  	data_out &= ~BIT1;
; #endif
; 
;  return data_out;
; }
; /**************************************************************
; void TRANSLATE_SWITCHES(unsigned char data)
; {
; 	//if (pb_release == NO && pb == NO){	   // if pb has been released and pb acknowledged than allow for new push
;   if ((data & EQ_PUSHBUTTON_MASK) != 0){
; 	if ((pb_release == NO) && (pb == NO)){
; 		   pb = YES;	   	  // pb is pressed
; 		   eq_refresh = YES;
; 		   }
; 	}
; 		
; 	else{
; 		if (pb == YES){
; 		   pb_release = YES;
; 		   }
; 	}
; }	
; /**************************************************************
; void DEBOUNCE_PUSHBUTTONS(void)
; {
;  if (pb_release == YES){
;  	if (pb_counter < EQ_PUSHBUTTON_DEBOUNCE)
; 	   pb_counter++;
; 	else{
; 		pb_counter = 0;
; 		pb_release = NO;
; 		pb = NO;
; 		}
; 	}
; }
; /***************************************************************
; void TRANSLATE_EQ_PUSHBUTTONS(void)
; {
;  if (eq_refresh == YES){
;  	eq_refresh = NO;
; 	
; 	if ((eq_pushbuttons & BIT0) != NO)
; 	   eq1_active = eq1_active ^ BIT0;
; #ifdef AES2_AVAILABLE
; 	if ((eq_pushbuttons & BIT1) != NO)
; 	   eq2_active = eq2_active ^ BIT0;
; #endif
; 	}
; }	
; /*****************************************************************
; // call this routine to write to the audio reciever
; void ALTERA_write(void)
; {
;  unsigned char data_upper = 0xFF, data_lower = 0xFF;
;  
;  if ((dip_switch_enabled == YES) && (dashboard_enabled == NO)){ // ARE DIP SWITCHES ENABLED			   
;    //data_lower = dip_switches;
;    if ((dip_switches & BIT2) == 0)
;    	  tone_generation = YES;
;    else
;    	   tone_generation = NO;
;    }
;  else{
;  	if (tone_generation == YES)
; 	   data_lower &= ~BIT2;
; 	else
; 	   data_lower |= BIT2;
; 	}
;  
;  if (tone_generation == YES)
;    data_lower &= ~BIT2;
;  else
;    data_lower |= BIT2;
; 	
;  data_upper = (INVERT_DATA(aes1_lock) << 7);
;   
;  write_data(data_upper);
;  write_data(data_lower);
;  
;  STROBE_WRITE_LOW;
;  STROBE_WRITE_HIGH;
;  STROBE_WRITE_LOW;
; }
; /******** THIS IS THE END OF THE ALTERA SUBROUTINES ***************/
