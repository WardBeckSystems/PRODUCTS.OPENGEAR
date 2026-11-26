	.module D6201A.c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\D6201A\atmel\working\D6201A.c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\D6201A\atmel\working\D6201A.c
_input1::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\D6201A\atmel\working\D6201A.c
	.dbsym e input1 _input1 c
_dip_switch_enabled::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\D6201A\atmel\working\D6201A.c
	.dbsym e dip_switch_enabled _dip_switch_enabled c
_parameter_change::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\D6201A\atmel\working\D6201A.c
	.dbsym e parameter_change _parameter_change c
_parameter_refresh::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\D6201A\atmel\working\D6201A.c
	.dbsym e parameter_refresh _parameter_refresh c
_parameter_tx_complete::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\D6201A\atmel\working\D6201A.c
	.dbsym e parameter_tx_complete _parameter_tx_complete c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\D6201A\atmel\working\D6201A.c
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
; unsigned char input1 = ACTIVE;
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
	.dbline 90
; }
; /*************************************************************/
; void PROCESS_EQ_PUSHBUTTONS(void)
; {
	.dbline 91
;  eq_pushbuttons = READ_SWITCHES();
	xcall _READ_SWITCHES
	sts _eq_pushbuttons,R16
	.dbline 92
;  TRANSLATE_SWITCHES(eq_pushbuttons);
	xcall _TRANSLATE_SWITCHES
	.dbline 93
;  DEBOUNCE_PUSHBUTTONS();
	xcall _DEBOUNCE_PUSHBUTTONS
	.dbline 94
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
	.dbline 98
; }
; /**************************************************************/
; unsigned char READ_SWITCHES(void)
; {
	.dbline 99
;  unsigned char data_out = 0;
	clr R16
	.dbline 101
;  
;  if ((EQ1_SWITCH) == 0)
	sbic 0xc,2
	rjmp L10
X2:
	.dbline 102
;  	data_out |= BIT0;
	ori R16,1
	xjmp L11
L10:
	.dbline 104
;  else 
;  	data_out &= ~BIT0;
	andi R16,254
L11:
	.dbline 106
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
	.dbline 110
; }
; /**************************************************************/
; void TRANSLATE_SWITCHES(unsigned char data)
; {
	.dbline 112
; 	//if (pb_release == NO && pb == NO){	   // if pb has been released and pb acknowledged than allow for new push
;   if ((data & EQ_PUSHBUTTON_MASK) != 0){
	mov R24,R16
	andi R24,3
	breq L13
X3:
	.dbline 112
	.dbline 113
; 	if ((pb_release == NO) && (pb == NO)){
	lds R2,_pb_release
	tst R2
	brne L14
X4:
	lds R2,_pb
	tst R2
	brne L14
X5:
	.dbline 113
	.dbline 114
; 		   pb = YES;	   	  // pb is pressed
	ldi R24,1
	sts _pb,R24
	.dbline 115
; 		   eq_refresh = YES;
	sts _eq_refresh,R24
	.dbline 116
; 		   }
	.dbline 117
; 	}
	xjmp L14
L13:
	.dbline 119
; 		
; 	else{
	.dbline 120
; 		if (pb == YES){
	lds R24,_pb
	cpi R24,1
	brne L17
X6:
	.dbline 120
	.dbline 121
; 		   pb_release = YES;
	ldi R24,1
	sts _pb_release,R24
	.dbline 122
; 		   }
L17:
	.dbline 123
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
	.dbline 127
; }	
; /**************************************************************/
; void DEBOUNCE_PUSHBUTTONS(void)
; {
	.dbline 128
;  if (pb_release == YES){
	lds R24,_pb_release
	cpi R24,1
	brne L20
X7:
	.dbline 128
	.dbline 129
;  	if (pb_counter < EQ_PUSHBUTTON_DEBOUNCE)
	lds R24,_pb_counter
	cpi R24,255
	brsh L22
X8:
	.dbline 130
; 	   pb_counter++;
	subi R24,255    ; addi 1
	sts _pb_counter,R24
	xjmp L23
L22:
	.dbline 131
; 	else{
	.dbline 132
; 		pb_counter = 0;
	clr R2
	sts _pb_counter,R2
	.dbline 133
; 		pb_release = NO;
	sts _pb_release,R2
	.dbline 134
; 		pb = NO;
	sts _pb,R2
	.dbline 135
; 		}
L23:
	.dbline 136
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
	.dbline 140
; }
; /***************************************************************/
; void TRANSLATE_EQ_PUSHBUTTONS(void)
; {
	.dbline 141
;  if (eq_refresh == YES){
	lds R24,_eq_refresh
	cpi R24,1
	brne L25
X9:
	.dbline 141
	.dbline 142
;  	eq_refresh = NO;
	clr R2
	sts _eq_refresh,R2
	.dbline 144
; 	
; 	if ((eq_pushbuttons & BIT0) != NO)
	lds R2,_eq_pushbuttons
	sbrs R2,0
	rjmp L27
X10:
	.dbline 145
; 	   eq1_active = eq1_active ^ BIT0;
	ldi R24,1
	lds R2,_eq1_active
	eor R2,R24
	sts _eq1_active,R2
L27:
	.dbline 146
; 	}
L25:
	.dbline -2
L24:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e ALTERA_write _ALTERA_write fV
;     data_lower -> R20
;     data_upper -> R22
	.even
_ALTERA_write::
	xcall push_xgsetF000
	.dbline -1
	.dbline 151
; }	
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void ALTERA_write(void)
; {
	.dbline 152
;  unsigned char data_upper = 0xFF, data_lower = 0xFF;
	ldi R22,255
	.dbline 152
	ldi R20,255
	.dbline 154
;  
;  if ((dip_switch_enabled) == YES){ // ARE DIP SWITCHES ENABLED			   
	lds R24,_dip_switch_enabled
	cpi R24,1
	brne L30
X11:
	.dbline 154
	.dbline 155
;    data_lower = dip_switches;
	lds R20,_dip_switches
	.dbline 156
;    if ((dip_switches & BIT2) != 0)
	sbrs R20,2
	rjmp L32
X12:
	.dbline 157
;    	  tone_generation = YES;
	ldi R24,1
	sts _tone_generation,R24
	xjmp L31
L32:
	.dbline 159
;    else
;    	   tone_generation = NO;
	clr R2
	sts _tone_generation,R2
	.dbline 160
;    }
	xjmp L31
L30:
	.dbline 161
;  else{
	.dbline 162
;  	if (tone_generation == YES)
	lds R24,_tone_generation
	cpi R24,1
	brne L34
X13:
	.dbline 163
; 	   data_lower &= ~BIT2;
	andi R20,251
	xjmp L35
L34:
	.dbline 165
; 	else
; 	   data_lower |= BIT2;
	ori R20,4
L35:
	.dbline 166
; 	}
L31:
	.dbline 168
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
	.dbline 170
;   
;  write_data(data_upper);
	mov R16,R22
	xcall _write_data
	.dbline 171
;  write_data(data_lower);
	mov R16,R20
	xcall _write_data
	.dbline 173
;  
;  STROBE_WRITE_LOW;
	cbi 0x5,6
	.dbline 174
;  STROBE_WRITE_HIGH;
	sbi 0x5,6
	.dbline 175
;  STROBE_WRITE_LOW;
	cbi 0x5,6
	.dbline -2
L29:
	.dbline 0 ; func end
	xjmp pop_xgsetF000
	.dbsym r data_lower 20 c
	.dbsym r data_upper 22 c
	.dbend
; }
; /******** THIS IS THE END OF THE ALTERA SUBROUTINES ***************/
