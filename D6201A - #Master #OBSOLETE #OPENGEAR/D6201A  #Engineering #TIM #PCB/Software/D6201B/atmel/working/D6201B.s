	.module D6201B.c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6201A\Software\D6201B\atmel\working\D6201B.c
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6201A\Software\D6201B\atmel\working\D6201B.c
_board_revision::
	.blkb 1
	.area idata
	.byte 32
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6201A\Software\D6201B\atmel\working\D6201B.c
	.dbsym e board_revision _board_revision c
_input1::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6201A\Software\D6201B\atmel\working\D6201B.c
	.dbsym e input1 _input1 c
_input2::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6201A\Software\D6201B\atmel\working\D6201B.c
	.dbsym e input2 _input2 c
_dip_switch_enabled::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6201A\Software\D6201B\atmel\working\D6201B.c
	.dbsym e dip_switch_enabled _dip_switch_enabled c
_parameter_change::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6201A\Software\D6201B\atmel\working\D6201B.c
	.dbsym e parameter_change _parameter_change c
_parameter_refresh::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6201A\Software\D6201B\atmel\working\D6201B.c
	.dbsym e parameter_refresh _parameter_refresh c
_parameter_tx_complete::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6201A\Software\D6201B\atmel\working\D6201B.c
	.dbsym e parameter_tx_complete _parameter_tx_complete c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6201A\Software\D6201B\atmel\working\D6201B.c
	.dbfunc e PROCESS_MODES _PROCESS_MODES fV
	.even
_PROCESS_MODES::
	.dbline -1
	.dbline 86
; // D6201A.C
; 
; //#include <iom128v.h>
; //#include <ioCAN128v.h>
; //#include <macros.h>
; //#include "D6201A.h"
; #include "common.h"
; #include "paramdef.h"
; #include "OpenGear.h"
; #include "CANmsg.h"
; //#include "altera.h"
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
; unsigned char board_revision = SPACE;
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
; 
; /********************************************************/
; void PROCESS_MODES(void)
; {
	.dbline 88
; //   if ((select1 == OUTPUT1) || (select2 == OUTPUT1)){
;    	  input1 = ACTIVE;
	ldi R24,1
	sts _input1,R24
	.dbline 89
; 	  if (eq1_active == NO)
	lds R2,_eq1_active
	tst R2
	brne L4
X0:
	.dbline 90
; 	  	 CS8416_write1(0x04,0x80); // GPO = IN1, OUT1 = IN1
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write1
	xjmp L5
L4:
	.dbline 91
; 	  else if (eq1_active == YES)
	lds R24,_eq1_active
	cpi R24,1
	brne L6
X1:
	.dbline 92
; 	  	 CS8416_write1(0x04,0x89); // GPO = IN1_EQ, OUT1 = IN1_EQ
	ldi R18,137
	ldi R16,4
	xcall _CS8416_write1
L6:
L5:
	.dbline 99
; //	  }
; //   else{
; //      input1 = INACTIVE;
; //	  }
; 	  
; //   if ((select1 == OUTPUT2) || (select2 == OUTPUT2)){
; 	 if (select1 == OUTPUT_2x4){
	lds R24,_select1
	cpi R24,1
	brne L8
X2:
	.dbline 99
	.dbline 100
; 	  input2 = ACTIVE;
	ldi R24,1
	sts _input2,R24
	.dbline 101
; 	  if (eq2_active == NO)
	lds R2,_eq2_active
	tst R2
	brne L10
X3:
	.dbline 102
; 	  	 CS8416_write2(0x04,0x80); // GPO = IN2, OUT1 = IN2
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write2
	xjmp L9
L10:
	.dbline 103
; 	  else if (eq2_active == YES)
	lds R24,_eq2_active
	cpi R24,1
	brne L9
X4:
	.dbline 104
; 	  	 CS8416_write2(0x04,0x89); // GPO = IN2_EQ, OUT1 = IN2_EQ
	ldi R18,137
	ldi R16,4
	xcall _CS8416_write2
	.dbline 105
; 	  	 }
	xjmp L9
L8:
	.dbline 106
;      else{
	.dbline 107
;       input2 = INACTIVE;
	clr R2
	sts _input2,R2
	.dbline 108
; 	  }
L9:
	.dbline -2
L3:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e PROCESS_EQ_PUSHBUTTONS _PROCESS_EQ_PUSHBUTTONS fV
	.even
_PROCESS_EQ_PUSHBUTTONS::
	.dbline -1
	.dbline 112
; }
; /*************************************************************/
; void PROCESS_EQ_PUSHBUTTONS(void)
; {
	.dbline 113
;  eq_pushbuttons = READ_SWITCHES();
	xcall _READ_SWITCHES
	sts _eq_pushbuttons,R16
	.dbline 114
;  TRANSLATE_SWITCHES(eq_pushbuttons);
	xcall _TRANSLATE_SWITCHES
	.dbline 115
;  DEBOUNCE_PUSHBUTTONS();
	xcall _DEBOUNCE_PUSHBUTTONS
	.dbline 116
;  TRANSLATE_EQ_PUSHBUTTONS();
	xcall _TRANSLATE_EQ_PUSHBUTTONS
	.dbline -2
L14:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e READ_SWITCHES _READ_SWITCHES fc
;       data_out -> R16
	.even
_READ_SWITCHES::
	.dbline -1
	.dbline 120
; }
; /**************************************************************/
; unsigned char READ_SWITCHES(void)
; {
	.dbline 121
;  unsigned char data_out = 0;
	clr R16
	.dbline 123
;  
;  if ((EQ1_SWITCH) == 0)
	sbic 0xc,2
	rjmp L16
X5:
	.dbline 124
;  	data_out |= BIT0;
	ori R16,1
	xjmp L17
L16:
	.dbline 126
;  else 
;  	data_out &= ~BIT0;
	andi R16,254
L17:
	.dbline 128
; 	
;  if ((EQ2_SWITCH) == 0)
	sbic 0xc,6
	rjmp L18
X6:
	.dbline 129
;  	data_out |= BIT1;
	ori R16,2
	xjmp L19
L18:
	.dbline 131
;  else 
;  	data_out &= ~BIT1;
	andi R16,253
L19:
	.dbline 133
; 
;  return data_out;
	.dbline -2
L15:
	.dbline 0 ; func end
	ret
	.dbsym r data_out 16 c
	.dbend
	.dbfunc e TRANSLATE_SWITCHES _TRANSLATE_SWITCHES fV
;           data -> R16
	.even
_TRANSLATE_SWITCHES::
	.dbline -1
	.dbline 137
; }
; /**************************************************************/
; void TRANSLATE_SWITCHES(unsigned char data)
; {
	.dbline 139
; 	//if (pb_release == NO && pb == NO){	   // if pb has been released and pb acknowledged than allow for new push
;   if ((data & EQ_PUSHBUTTON_MASK) != 0){
	mov R24,R16
	andi R24,3
	breq L21
X7:
	.dbline 139
	.dbline 140
; 	if ((pb_release == NO) && (pb == NO)){
	lds R2,_pb_release
	tst R2
	brne L22
X8:
	lds R2,_pb
	tst R2
	brne L22
X9:
	.dbline 140
	.dbline 141
; 		   pb = YES;	   	  // pb is pressed
	ldi R24,1
	sts _pb,R24
	.dbline 142
; 		   eq_refresh = YES;
	sts _eq_refresh,R24
	.dbline 143
; 		   }
	.dbline 144
; 	}
	xjmp L22
L21:
	.dbline 146
; 		
; 	else{
	.dbline 147
; 		if (pb == YES){
	lds R24,_pb
	cpi R24,1
	brne L25
X10:
	.dbline 147
	.dbline 148
; 		   pb_release = YES;
	ldi R24,1
	sts _pb_release,R24
	.dbline 149
; 		   }
L25:
	.dbline 150
; 	}
L22:
	.dbline -2
L20:
	.dbline 0 ; func end
	ret
	.dbsym r data 16 c
	.dbend
	.dbfunc e DEBOUNCE_PUSHBUTTONS _DEBOUNCE_PUSHBUTTONS fV
	.even
_DEBOUNCE_PUSHBUTTONS::
	.dbline -1
	.dbline 154
; }	
; /**************************************************************/
; void DEBOUNCE_PUSHBUTTONS(void)
; {
	.dbline 155
;  if (pb_release == YES){
	lds R24,_pb_release
	cpi R24,1
	brne L28
X11:
	.dbline 155
	.dbline 156
;  	if (pb_counter < EQ_PUSHBUTTON_DEBOUNCE)
	lds R24,_pb_counter
	cpi R24,255
	brsh L30
X12:
	.dbline 157
; 	   pb_counter++;
	subi R24,255    ; addi 1
	sts _pb_counter,R24
	xjmp L31
L30:
	.dbline 158
; 	else{
	.dbline 159
; 		pb_counter = 0;
	clr R2
	sts _pb_counter,R2
	.dbline 160
; 		pb_release = NO;
	sts _pb_release,R2
	.dbline 161
; 		pb = NO;
	sts _pb,R2
	.dbline 162
; 		}
L31:
	.dbline 163
; 	}
L28:
	.dbline -2
L27:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e TRANSLATE_EQ_PUSHBUTTONS _TRANSLATE_EQ_PUSHBUTTONS fV
	.even
_TRANSLATE_EQ_PUSHBUTTONS::
	.dbline -1
	.dbline 167
; }
; /***************************************************************/
; void TRANSLATE_EQ_PUSHBUTTONS(void)
; {
	.dbline 168
;  if (eq_refresh == YES){
	lds R24,_eq_refresh
	cpi R24,1
	brne L33
X13:
	.dbline 168
	.dbline 169
;  	eq_refresh = NO;
	clr R2
	sts _eq_refresh,R2
	.dbline 171
; 	
; 	if ((eq_pushbuttons & BIT0) != NO)
	lds R2,_eq_pushbuttons
	sbrs R2,0
	rjmp L35
X14:
	.dbline 172
; 	   eq1_active = eq1_active ^ BIT0;
	ldi R24,1
	lds R2,_eq1_active
	eor R2,R24
	sts _eq1_active,R2
L35:
	.dbline 173
; 	if ((eq_pushbuttons & BIT1) != NO)
	lds R2,_eq_pushbuttons
	sbrs R2,1
	rjmp L37
X15:
	.dbline 174
; 	   eq2_active = eq2_active ^ BIT0;
	ldi R24,1
	lds R2,_eq2_active
	eor R2,R24
	sts _eq2_active,R2
L37:
	.dbline 175
; 	}
L33:
	.dbline -2
L32:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e ALTERA_write _ALTERA_write fV
;     data_upper -> R10
;     data_lower -> R20
	.even
_ALTERA_write::
	st -y,R10
	st -y,R20
	.dbline -1
	.dbline 180
; }	
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void ALTERA_write(void)
; {
	.dbline 181
;  unsigned char data_upper = 0, data_lower = 0;
	clr R10
	.dbline 181
	clr R20
	.dbline 183
;  
;   if ((dip_switch_enabled == YES) && (dashboard_enabled == NO)){ // ARE DIP SWITCHES ENABLED			   
	lds R24,_dip_switch_enabled
	cpi R24,1
	brne L40
X16:
	lds R2,_dashboard_enabled
	tst R2
	brne L40
X17:
	.dbline 183
	.dbline 185
;    //data_lower = dip_switches;
;    if ((dip_switches & BIT0) == 0)
	lds R2,_dip_switches
	sbrc R2,0
	rjmp L42
X18:
	.dbline 186
;    	  select1 = OUTPUT_1x8;
	clr R2
	sts _select1,R2
	xjmp L43
L42:
	.dbline 188
;    else
;    	   select1 = OUTPUT_2x4;
	ldi R24,1
	sts _select1,R24
L43:
	.dbline 195
;    
;    /*if ((dip_switches & BIT1) != 0)
;    	  select2 = YES;
;    else
;    	   select2 = NO;*/
;     
;    if ((dip_switches & BIT2) == 0)
	lds R2,_dip_switches
	sbrc R2,2
	rjmp L44
X19:
	.dbline 196
;    	  tone_generation1 = YES;
	ldi R24,1
	sts _tone_generation1,R24
	xjmp L45
L44:
	.dbline 198
;    else
;    	   tone_generation1 = NO;
	clr R2
	sts _tone_generation1,R2
L45:
	.dbline 200
;    
;    if ((dip_switches & BIT3) == 0)
	lds R2,_dip_switches
	sbrc R2,3
	rjmp L46
X20:
	.dbline 201
;    	  tone_generation2 = YES;
	ldi R24,1
	sts _tone_generation2,R24
	xjmp L47
L46:
	.dbline 203
;    else
;    	   tone_generation2 = NO;
	clr R2
	sts _tone_generation2,R2
L47:
	.dbline 204
;    }
L40:
	.dbline 207
; 
;    
;    if (select1 == OUTPUT_1x8)
	lds R2,_select1
	tst R2
	brne L48
X21:
	.dbline 208
; 	  data_lower |= BIT0;
	ori R20,1
	xjmp L49
L48:
	.dbline 209
;    else{
	.dbline 210
; 	  select1 = OUTPUT_2x4;
	ldi R24,1
	sts _select1,R24
	.dbline 211
; 	  data_lower &= ~BIT0;
	andi R20,254
	.dbline 212
; 	  }
L49:
	.dbline 221
; 	/*
; 	if (select2 == YES)
; 	   data_lower |= BIT1;
; 	else{
; 	   select2 = NO;
; 	   data_lower &= ~BIT1;
; 	   } */
; 	   
; 	if (tone_generation1 == YES)
	lds R24,_tone_generation1
	cpi R24,1
	brne L50
X22:
	.dbline 222
; 	   data_lower &= ~BIT2;
	andi R20,251
	xjmp L51
L50:
	.dbline 224
; 	else
; 	   data_lower |= BIT2;
	ori R20,4
L51:
	.dbline 226
; 	
; 	if (tone_generation2 == YES)
	lds R24,_tone_generation2
	cpi R24,1
	brne L52
X23:
	.dbline 227
; 	   data_lower &= ~BIT3;
	andi R20,247
	xjmp L53
L52:
	.dbline 229
; 	else
; 	   data_lower |= BIT3;
	ori R20,8
L53:
	.dbline 233
; 	
;  
; 
;  data_upper = ((INVERT_DATA(aes1_lock) & BIT0) << 7) | ((INVERT_DATA(aes2_lock) & BIT0) << 6);
	lds R16,_aes1_lock
	xcall _INVERT_DATA
	mov R3,R16
	lds R16,_aes2_lock
	push R3
	xcall _INVERT_DATA
	pop R3
	mov R24,R16
	andi R24,1
	mov R2,R24
	lsl R2
	lsl R2
	lsl R2
	lsl R2
	lsl R2
	lsl R2
	mov R24,R3
	andi R24,1
	mov R10,R24
	lsl R10
	lsl R10
	lsl R10
	lsl R10
	lsl R10
	lsl R10
	lsl R10
	or R10,R2
	.dbline 235
;  
;  write_data(data_upper);
	mov R16,R10
	xcall _write_data
	.dbline 236
;  write_data(data_lower);
	mov R16,R20
	xcall _write_data
	.dbline 238
;  
;  STROBE_WRITE_LOW;
	cbi 0x5,6
	.dbline 239
;  STROBE_WRITE_HIGH;
	sbi 0x5,6
	.dbline 240
;  STROBE_WRITE_LOW;
	cbi 0x5,6
	.dbline -2
L39:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r data_upper 10 c
	.dbsym r data_lower 20 c
	.dbend
; }
; /******** THIS IS THE END OF THE ALTERA SUBROUTINES ***************/
