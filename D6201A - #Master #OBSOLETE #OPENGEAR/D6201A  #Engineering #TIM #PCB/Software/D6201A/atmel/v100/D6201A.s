	.module D6201A.c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\D6201A\atmel\v100\D6201A.c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\D6201A\atmel\v100\D6201A.c
_input1::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\D6201A\atmel\v100\D6201A.c
	.dbsym e input1 _input1 c
_input2::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\D6201A\atmel\v100\D6201A.c
	.dbsym e input2 _input2 c
_dip_switch_enabled::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\D6201A\atmel\v100\D6201A.c
	.dbsym e dip_switch_enabled _dip_switch_enabled c
_parameter_change::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\D6201A\atmel\v100\D6201A.c
	.dbsym e parameter_change _parameter_change c
_parameter_refresh::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\D6201A\atmel\v100\D6201A.c
	.dbsym e parameter_refresh _parameter_refresh c
_parameter_tx_complete::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\D6201A\atmel\v100\D6201A.c
	.dbsym e parameter_tx_complete _parameter_tx_complete c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\D6201A\atmel\v100\D6201A.c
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
; extern unsigned char parameter_change = NO, parameter_refresh = PARAMETER_MIN;
; extern unsigned char parameter_tx_complete = NO;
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
	.dbline 83
;   if (eq1_active == NO)
	lds R2,_eq1_active
	tst R2
	brne L4
X0:
	.dbline 84
; 	 CS8416_write1(0x04,0x80); // GPO = IN1, OUT1 = IN1
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write1
	xjmp L5
L4:
	.dbline 85
;   else if (eq1_active == YES)
	lds R24,_eq1_active
	cpi R24,1
	brne L6
X1:
	.dbline 86
;   	 CS8416_write1(0x04,0x89); // GPO = IN1_EQ, OUT1 = IN1_EQ
	ldi R18,137
	ldi R16,4
	xcall _CS8416_write1
L6:
L5:
	.dbline -2
L3:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e PROCESS_EQ_PUSHBUTTONS _PROCESS_EQ_PUSHBUTTONS fV
	.even
_PROCESS_EQ_PUSHBUTTONS::
	.dbline -1
	.dbline 97
; 	 
; #ifdef AES2_AVAILABLE
;   if (eq2_active == NO)
; 	 CS8416_write2(0x04,0x80); // GPO = IN1, OUT1 = IN1
;   else if (eq2_active == YES)
;   	 CS8416_write2(0x04,0x89); // GPO = IN1_EQ, OUT1 = IN1_EQ
; #endif
; }
; /*************************************************************/
; void PROCESS_EQ_PUSHBUTTONS(void)
; {
	.dbline 98
;  eq_pushbuttons = READ_SWITCHES();
	xcall _READ_SWITCHES
	sts _eq_pushbuttons,R16
	.dbline 99
;  TRANSLATE_SWITCHES(eq_pushbuttons);
	xcall _TRANSLATE_SWITCHES
	.dbline 100
;  DEBOUNCE_PUSHBUTTONS();
	xcall _DEBOUNCE_PUSHBUTTONS
	.dbline 101
;  TRANSLATE_EQ_PUSHBUTTONS();
	xcall _TRANSLATE_EQ_PUSHBUTTONS
	.dbline -2
L8:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e READ_SWITCHES _READ_SWITCHES fc
;       data_out -> R16
	.even
_READ_SWITCHES::
	.dbline -1
	.dbline 105
; }
; /**************************************************************/
; unsigned char READ_SWITCHES(void)
; {
	.dbline 106
;  unsigned char data_out = 0;
	clr R16
	.dbline 108
;  
;  if ((EQ1_SWITCH) == 0)
	sbic 0xc,2
	rjmp L10
X2:
	.dbline 109
;  	data_out |= BIT0;
	ori R16,1
	xjmp L11
L10:
	.dbline 111
;  else 
;  	data_out &= ~BIT0;
	andi R16,254
L11:
	.dbline 119
; #ifdef AES2_AVAILABLE
;  if ((EQ2_SWITCH) == 0)
;  	data_out |= BIT1;
;  else 
;  	data_out &= ~BIT1;
; #endif
; 
;  return data_out;
	.dbline -2
L9:
	.dbline 0 ; func end
	ret
	.dbsym r data_out 16 c
	.dbend
	.dbfunc e TRANSLATE_SWITCHES _TRANSLATE_SWITCHES fV
;           data -> R16
	.even
_TRANSLATE_SWITCHES::
	.dbline -1
	.dbline 123
; }
; /**************************************************************/
; void TRANSLATE_SWITCHES(unsigned char data)
; {
	.dbline 125
; 	//if (pb_release == NO && pb == NO){	   // if pb has been released and pb acknowledged than allow for new push
;   if ((data & EQ_PUSHBUTTON_MASK) != 0){
	mov R24,R16
	andi R24,3
	breq L13
X3:
	.dbline 125
	.dbline 126
; 	if ((pb_release == NO) && (pb == NO)){
	lds R2,_pb_release
	tst R2
	brne L14
X4:
	lds R2,_pb
	tst R2
	brne L14
X5:
	.dbline 126
	.dbline 127
; 		   pb = YES;	   	  // pb is pressed
	ldi R24,1
	sts _pb,R24
	.dbline 128
; 		   eq_refresh = YES;
	sts _eq_refresh,R24
	.dbline 129
; 		   }
	.dbline 130
; 	}
	xjmp L14
L13:
	.dbline 132
; 		
; 	else{
	.dbline 133
; 		if (pb == YES){
	lds R24,_pb
	cpi R24,1
	brne L17
X6:
	.dbline 133
	.dbline 134
; 		   pb_release = YES;
	ldi R24,1
	sts _pb_release,R24
	.dbline 135
; 		   }
L17:
	.dbline 136
; 	}
L14:
	.dbline -2
L12:
	.dbline 0 ; func end
	ret
	.dbsym r data 16 c
	.dbend
	.dbfunc e DEBOUNCE_PUSHBUTTONS _DEBOUNCE_PUSHBUTTONS fV
	.even
_DEBOUNCE_PUSHBUTTONS::
	.dbline -1
	.dbline 140
; }	
; /**************************************************************/
; void DEBOUNCE_PUSHBUTTONS(void)
; {
	.dbline 141
;  if (pb_release == YES){
	lds R24,_pb_release
	cpi R24,1
	brne L20
X7:
	.dbline 141
	.dbline 142
;  	if (pb_counter < EQ_PUSHBUTTON_DEBOUNCE)
	lds R24,_pb_counter
	cpi R24,255
	brsh L22
X8:
	.dbline 143
; 	   pb_counter++;
	subi R24,255    ; addi 1
	sts _pb_counter,R24
	xjmp L23
L22:
	.dbline 144
; 	else{
	.dbline 145
; 		pb_counter = 0;
	clr R2
	sts _pb_counter,R2
	.dbline 146
; 		pb_release = NO;
	sts _pb_release,R2
	.dbline 147
; 		pb = NO;
	sts _pb,R2
	.dbline 148
; 		}
L23:
	.dbline 149
; 	}
L20:
	.dbline -2
L19:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e TRANSLATE_EQ_PUSHBUTTONS _TRANSLATE_EQ_PUSHBUTTONS fV
	.even
_TRANSLATE_EQ_PUSHBUTTONS::
	.dbline -1
	.dbline 153
; }
; /***************************************************************/
; void TRANSLATE_EQ_PUSHBUTTONS(void)
; {
	.dbline 154
;  if (eq_refresh == YES){
	lds R24,_eq_refresh
	cpi R24,1
	brne L25
X9:
	.dbline 154
	.dbline 155
;  	eq_refresh = NO;
	clr R2
	sts _eq_refresh,R2
	.dbline 157
; 	
; 	if ((eq_pushbuttons & BIT0) != NO)
	lds R2,_eq_pushbuttons
	sbrs R2,0
	rjmp L27
X10:
	.dbline 158
; 	   eq1_active = eq1_active ^ BIT0;
	ldi R24,1
	lds R2,_eq1_active
	eor R2,R24
	sts _eq1_active,R2
L27:
	.dbline 163
; #ifdef AES2_AVAILABLE
; 	if ((eq_pushbuttons & BIT1) != NO)
; 	   eq2_active = eq2_active ^ BIT0;
; #endif
; 	}
L25:
	.dbline -2
L24:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e ALTERA_write _ALTERA_write fV
;     data_upper -> R22
;     data_lower -> R20
	.even
_ALTERA_write::
	st -y,R20
	st -y,R22
	.dbline -1
	.dbline 168
; }	
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void ALTERA_write(void)
; {
	.dbline 169
;  unsigned char data_upper = 0xFF, data_lower = 0xFF;
	ldi R22,255
	.dbline 169
	ldi R20,255
	.dbline 171
;  
;  if ((dip_switch_enabled == YES) && (dashboard_enabled == NO)){ // ARE DIP SWITCHES ENABLED			   
	lds R24,_dip_switch_enabled
	cpi R24,1
	brne L30
X11:
	lds R2,_dashboard_enabled
	tst R2
	brne L30
X12:
	.dbline 171
	.dbline 173
;    //data_lower = dip_switches;
;    if ((dip_switches & BIT2) == 0)
	lds R2,_dip_switches
	sbrc R2,2
	rjmp L32
X13:
	.dbline 174
;    	  tone_generation = YES;
	ldi R24,1
	sts _tone_generation,R24
	xjmp L31
L32:
	.dbline 176
;    else
;    	   tone_generation = NO;
	clr R2
	sts _tone_generation,R2
	.dbline 177
;    }
	xjmp L31
L30:
	.dbline 178
;  else{
	.dbline 179
;  	if (tone_generation == YES)
	lds R24,_tone_generation
	cpi R24,1
	brne L34
X14:
	.dbline 180
; 	   data_lower &= ~BIT2;
	andi R20,251
	xjmp L35
L34:
	.dbline 182
; 	else
; 	   data_lower |= BIT2;
	ori R20,4
L35:
	.dbline 183
; 	}
L31:
	.dbline 185
;  
;  if (tone_generation == YES)
	lds R24,_tone_generation
	cpi R24,1
	brne L36
X15:
	.dbline 186
;    data_lower &= ~BIT2;
	andi R20,251
	xjmp L37
L36:
	.dbline 188
;  else
;    data_lower |= BIT2;
	ori R20,4
L37:
	.dbline 190
; 	
;  data_upper = (INVERT_DATA(aes1_lock) << 7);
	lds R16,_aes1_lock
	xcall _INVERT_DATA
	mov R22,R16
	lsl R22
	lsl R22
	lsl R22
	lsl R22
	lsl R22
	lsl R22
	lsl R22
	.dbline 192
;   
;  write_data(data_upper);
	mov R16,R22
	xcall _write_data
	.dbline 193
;  write_data(data_lower);
	mov R16,R20
	xcall _write_data
	.dbline 195
;  
;  STROBE_WRITE_LOW;
	cbi 0x5,6
	.dbline 196
;  STROBE_WRITE_HIGH;
	sbi 0x5,6
	.dbline 197
;  STROBE_WRITE_LOW;
	cbi 0x5,6
	.dbline -2
L29:
	.dbline 0 ; func end
	ld R22,y+
	ld R20,y+
	ret
	.dbsym r data_upper 22 c
	.dbsym r data_lower 20 c
	.dbend
; }
; /******** THIS IS THE END OF THE ALTERA SUBROUTINES ***************/
