	.module D6201B.c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\D6201B\atmel\V102-N~1\D6201B.c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\D6201B\atmel\V102-N~1\D6201B.c
_board_revision::
	.blkb 1
	.area idata
	.byte 32
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\D6201B\atmel\V102-N~1\D6201B.c
	.dbsym e board_revision _board_revision c
_input1::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\D6201B\atmel\V102-N~1\D6201B.c
	.dbsym e input1 _input1 c
_input2::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\D6201B\atmel\V102-N~1\D6201B.c
	.dbsym e input2 _input2 c
_dip_switch_enabled::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\D6201B\atmel\V102-N~1\D6201B.c
	.dbsym e dip_switch_enabled _dip_switch_enabled c
_parameter_change::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\D6201B\atmel\V102-N~1\D6201B.c
	.dbsym e parameter_change _parameter_change c
_parameter_refresh::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\D6201B\atmel\V102-N~1\D6201B.c
	.dbsym e parameter_refresh _parameter_refresh c
_parameter_tx_complete::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\D6201B\atmel\V102-N~1\D6201B.c
	.dbsym e parameter_tx_complete _parameter_tx_complete c
_src_reset::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\D6201B\atmel\V102-N~1\D6201B.c
	.dbsym e src_reset _src_reset c
_src_reset_count::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\D6201B\atmel\V102-N~1\D6201B.c
	.dbsym e src_reset_count _src_reset_count c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\D6201B\atmel\V102-N~1\D6201B.c
	.dbfunc e PROCESS_MODES _PROCESS_MODES fV
	.even
_PROCESS_MODES::
	.dbline -1
	.dbline 89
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
; unsigned char src_reset = YES, src_reset_count = 0;
; 
; #define SRC_CONSTANT 	3
; 
; /********************************************************/
; void PROCESS_MODES(void)
; {
	.dbline 90
;    if ((mode == OUTPUT_1x8) || (mode == OUTPUT_2x4) || (mode == OUTPUT_1x8_SRC)){
	lds R2,_mode
	tst R2
	breq L7
X0:
	mov R24,R2
	cpi R24,1
	breq L7
X1:
	cpi R24,2
	brne L4
X2:
L7:
	.dbline 90
	.dbline 91
;    	  input1 = ACTIVE;
	ldi R24,1
	sts _input1,R24
	.dbline 92
; 	  if (eq1_active == NO)
	lds R2,_eq1_active
	tst R2
	brne L8
X3:
	.dbline 93
; 	  	 CS8416_write1(0x04,0x80); // GPO = IN1, OUT1 = IN1
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write1
	xjmp L5
L8:
	.dbline 94
; 	  else if (eq1_active == YES)
	lds R24,_eq1_active
	cpi R24,1
	brne L5
X4:
	.dbline 95
; 	  	 CS8416_write1(0x04,0x89); // GPO = IN1_EQ, OUT1 = IN1_EQ
	ldi R18,137
	ldi R16,4
	xcall _CS8416_write1
	.dbline 96
; 	  }
	xjmp L5
L4:
	.dbline 97
;    else{
	.dbline 98
;       input1 = INACTIVE;
	clr R2
	sts _input1,R2
	.dbline 99
; 	  }
L5:
	.dbline 101
; 	  
;    if ((mode == OUTPUT_2x4) || (mode == OUTPUT_1x8_SRC)){
	lds R2,_mode
	mov R24,R2
	cpi R24,1
	breq L14
X5:
	cpi R24,2
	brne L12
X6:
L14:
	.dbline 101
	.dbline 102
; 	  input2 = ACTIVE;
	ldi R24,1
	sts _input2,R24
	.dbline 103
; 	  if (eq2_active == NO)
	lds R2,_eq2_active
	tst R2
	brne L15
X7:
	.dbline 104
; 	  	 CS8416_write2(0x04,0x80); // GPO = IN2, OUT1 = IN2
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write2
	xjmp L13
L15:
	.dbline 105
; 	  else if (eq2_active == YES)
	lds R24,_eq2_active
	cpi R24,1
	brne L13
X8:
	.dbline 106
; 	  	 CS8416_write2(0x04,0x89); // GPO = IN2_EQ, OUT1 = IN2_EQ
	ldi R18,137
	ldi R16,4
	xcall _CS8416_write2
	.dbline 107
; 	  	 }
	xjmp L13
L12:
	.dbline 108
;      else{
	.dbline 109
;       input2 = INACTIVE;
	clr R2
	sts _input2,R2
	.dbline 110
; 	  }
L13:
	.dbline -2
L3:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e PROCESS_EQ_PUSHBUTTONS _PROCESS_EQ_PUSHBUTTONS fV
	.even
_PROCESS_EQ_PUSHBUTTONS::
	.dbline -1
	.dbline 114
; }
; /*************************************************************/
; void PROCESS_EQ_PUSHBUTTONS(void)
; {
	.dbline 115
;  eq_pushbuttons = READ_SWITCHES();
	xcall _READ_SWITCHES
	sts _eq_pushbuttons,R16
	.dbline 116
;  TRANSLATE_SWITCHES(eq_pushbuttons);
	xcall _TRANSLATE_SWITCHES
	.dbline 117
;  DEBOUNCE_PUSHBUTTONS();
	xcall _DEBOUNCE_PUSHBUTTONS
	.dbline 118
;  TRANSLATE_EQ_PUSHBUTTONS();
	xcall _TRANSLATE_EQ_PUSHBUTTONS
	.dbline -2
L19:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e READ_SWITCHES _READ_SWITCHES fc
;       data_out -> R16
	.even
_READ_SWITCHES::
	.dbline -1
	.dbline 122
; }
; /**************************************************************/
; unsigned char READ_SWITCHES(void)
; {
	.dbline 123
;  unsigned char data_out = 0;
	clr R16
	.dbline 125
;  
;  if ((EQ1_SWITCH) == 0)
	sbic 0xc,2
	rjmp L21
X9:
	.dbline 126
;  	data_out |= BIT0;
	ori R16,1
	xjmp L22
L21:
	.dbline 128
;  else 
;  	data_out &= ~BIT0;
	andi R16,254
L22:
	.dbline 130
; 	
;  if ((EQ2_SWITCH) == 0)
	sbic 0xc,6
	rjmp L23
X10:
	.dbline 131
;  	data_out |= BIT1;
	ori R16,2
	xjmp L24
L23:
	.dbline 133
;  else 
;  	data_out &= ~BIT1;
	andi R16,253
L24:
	.dbline 135
; 
;  return data_out;
	.dbline -2
L20:
	.dbline 0 ; func end
	ret
	.dbsym r data_out 16 c
	.dbend
	.dbfunc e TRANSLATE_SWITCHES _TRANSLATE_SWITCHES fV
;           data -> R16
	.even
_TRANSLATE_SWITCHES::
	.dbline -1
	.dbline 139
; }
; /**************************************************************/
; void TRANSLATE_SWITCHES(unsigned char data)
; {
	.dbline 141
; 	//if (pb_release == NO && pb == NO){	   // if pb has been released and pb acknowledged than allow for new push
;   if ((data & EQ_PUSHBUTTON_MASK) != 0){
	mov R24,R16
	andi R24,3
	breq L26
X11:
	.dbline 141
	.dbline 142
; 	if ((pb_release == NO) && (pb == NO)){
	lds R2,_pb_release
	tst R2
	brne L27
X12:
	lds R2,_pb
	tst R2
	brne L27
X13:
	.dbline 142
	.dbline 143
; 		   pb = YES;	   	  // pb is pressed
	ldi R24,1
	sts _pb,R24
	.dbline 144
; 		   eq_refresh = YES;
	sts _eq_refresh,R24
	.dbline 145
; 		   }
	.dbline 146
; 	}
	xjmp L27
L26:
	.dbline 148
; 		
; 	else{
	.dbline 149
; 		if (pb == YES){
	lds R24,_pb
	cpi R24,1
	brne L30
X14:
	.dbline 149
	.dbline 150
; 		   pb_release = YES;
	ldi R24,1
	sts _pb_release,R24
	.dbline 151
; 		   }
L30:
	.dbline 152
; 	}
L27:
	.dbline -2
L25:
	.dbline 0 ; func end
	ret
	.dbsym r data 16 c
	.dbend
	.dbfunc e DEBOUNCE_PUSHBUTTONS _DEBOUNCE_PUSHBUTTONS fV
	.even
_DEBOUNCE_PUSHBUTTONS::
	.dbline -1
	.dbline 156
; }	
; /**************************************************************/
; void DEBOUNCE_PUSHBUTTONS(void)
; {
	.dbline 157
;  if (pb_release == YES){
	lds R24,_pb_release
	cpi R24,1
	brne L33
X15:
	.dbline 157
	.dbline 158
;  	if (pb_counter < EQ_PUSHBUTTON_DEBOUNCE)
	lds R24,_pb_counter
	cpi R24,255
	brsh L35
X16:
	.dbline 159
; 	   pb_counter++;
	subi R24,255    ; addi 1
	sts _pb_counter,R24
	xjmp L36
L35:
	.dbline 160
; 	else{
	.dbline 161
; 		pb_counter = 0;
	clr R2
	sts _pb_counter,R2
	.dbline 162
; 		pb_release = NO;
	sts _pb_release,R2
	.dbline 163
; 		pb = NO;
	sts _pb,R2
	.dbline 164
; 		}
L36:
	.dbline 165
; 	}
L33:
	.dbline -2
L32:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e TRANSLATE_EQ_PUSHBUTTONS _TRANSLATE_EQ_PUSHBUTTONS fV
	.even
_TRANSLATE_EQ_PUSHBUTTONS::
	.dbline -1
	.dbline 169
; }
; /***************************************************************/
; void TRANSLATE_EQ_PUSHBUTTONS(void)
; {
	.dbline 170
;  if (eq_refresh == YES){
	lds R24,_eq_refresh
	cpi R24,1
	brne L38
X17:
	.dbline 170
	.dbline 171
;  	eq_refresh = NO;
	clr R2
	sts _eq_refresh,R2
	.dbline 173
; 	
; 	if ((eq_pushbuttons & BIT0) != NO)
	lds R2,_eq_pushbuttons
	sbrs R2,0
	rjmp L40
X18:
	.dbline 174
; 	   eq1_active = eq1_active ^ BIT0;
	ldi R24,1
	lds R2,_eq1_active
	eor R2,R24
	sts _eq1_active,R2
L40:
	.dbline 175
; 	if ((eq_pushbuttons & BIT1) != NO)
	lds R2,_eq_pushbuttons
	sbrs R2,1
	rjmp L42
X19:
	.dbline 176
; 	   eq2_active = eq2_active ^ BIT0;
	ldi R24,1
	lds R2,_eq2_active
	eor R2,R24
	sts _eq2_active,R2
L42:
	.dbline 177
; 	}
L38:
	.dbline -2
L37:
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
	.dbline 182
; }	
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void ALTERA_write(void)
; {
	.dbline 183
;  unsigned char data_upper = 0, data_lower = 0;
	clr R10
	.dbline 183
	clr R20
	.dbline 185
;  
;   if ((dip_switch_enabled == YES) && (dashboard_enabled == NO)){ // ARE DIP SWITCHES ENABLED			   
	lds R24,_dip_switch_enabled
	cpi R24,1
	brne L45
X20:
	lds R2,_dashboard_enabled
	tst R2
	brne L45
X21:
	.dbline 185
	.dbline 187
;    
;    mode = 0;
	clr R2
	sts _mode,R2
	.dbline 188
;    if ((dip_switches & BIT0) == 0)
	lds R2,_dip_switches
	sbrc R2,0
	rjmp L47
X22:
	.dbline 189
;    	  mode += 2;
	lds R24,_mode
	subi R24,254    ; addi 2
	sts _mode,R24
L47:
	.dbline 191
;    
;    if ((dip_switches & BIT1) == 0)
	lds R2,_dip_switches
	sbrc R2,1
	rjmp L49
X23:
	.dbline 192
;    	  mode += 1;
	lds R24,_mode
	subi R24,255    ; addi 1
	sts _mode,R24
L49:
	.dbline 194
;    
;    if (mode >= 2)
	lds R24,_mode
	cpi R24,2
	brlo L51
X24:
	.dbline 195
;    	  mode = 2;
	ldi R24,2
	sts _mode,R24
L51:
	.dbline 197
; 	  
;    if ((dip_switches & BIT2) == 0)
	lds R2,_dip_switches
	sbrc R2,2
	rjmp L53
X25:
	.dbline 198
;    	  tone_generation1 = YES;
	ldi R24,1
	sts _tone_generation1,R24
	xjmp L54
L53:
	.dbline 200
;    else
;    	   tone_generation1 = NO;
	clr R2
	sts _tone_generation1,R2
L54:
	.dbline 202
;    
;    if ((dip_switches & BIT3) == 0)
	lds R2,_dip_switches
	sbrc R2,3
	rjmp L55
X26:
	.dbline 203
;    	  tone_generation2 = YES;
	ldi R24,1
	sts _tone_generation2,R24
	xjmp L56
L55:
	.dbline 205
;    else
;    	   tone_generation2 = NO;
	clr R2
	sts _tone_generation2,R2
L56:
	.dbline 207
;        
;    }
L45:
	.dbline 211
; 
;    // TONE GENERATORS
;    
;    if (tone_generation1 == YES)
	lds R24,_tone_generation1
	cpi R24,1
	brne L57
X27:
	.dbline 212
; 	   data_lower &= ~BIT2;
	andi R20,251
	xjmp L58
L57:
	.dbline 214
;    else
; 	   data_lower |= BIT2;
	ori R20,4
L58:
	.dbline 216
; 	
;    if (tone_generation2 == YES)
	lds R24,_tone_generation2
	cpi R24,1
	brne L59
X28:
	.dbline 217
; 	   data_lower &= ~BIT3;
	andi R20,247
	xjmp L60
L59:
	.dbline 219
;    else
; 	   data_lower |= BIT3;
	ori R20,8
L60:
	.dbline 221
;    
;    if (src_reset == YES)
	lds R24,_src_reset
	cpi R24,1
	brne L61
X29:
	.dbline 222
;    	  data_lower &= ~BIT5;
	andi R20,223
	xjmp L62
L61:
	.dbline 224
;    else
;    	  data_lower |= BIT5;
	ori R20,32
L62:
	.dbline 226
;    
;    if (src_reset_count == SRC_CONSTANT){
	lds R24,_src_reset_count
	cpi R24,3
	brne L63
X30:
	.dbline 226
	.dbline 227
;    	  src_reset = NO;
	clr R2
	sts _src_reset,R2
	.dbline 228
; 	  src_reset_count = 0;
	sts _src_reset_count,R2
	.dbline 229
; 	  }
	xjmp L64
L63:
	.dbline 231
;    else
;       src_reset_count++;
	lds R24,_src_reset_count
	subi R24,255    ; addi 1
	sts _src_reset_count,R24
L64:
	.dbline 233
; 	  
;    if (mode == OUTPUT_1x8){    	  //SRC OFF, OUT1= AES1, OUT2= AES1
	lds R2,_mode
	tst R2
	brne L65
X31:
	.dbline 233
	.dbline 234
; 	  data_lower &= ~(BIT4|BIT1|BIT0);
	andi R20,236
	.dbline 235
; 	  tone_generation2 = NO;
	clr R2
	sts _tone_generation2,R2
	.dbline 236
; 	  eq2_active = NO;
	sts _eq2_active,R2
	.dbline 237
; 	  }
	xjmp L66
L65:
	.dbline 238
;    else if (mode == OUTPUT_2x4){  //SRC OFF, OUT1= AES1, OUT2= AES2
	lds R24,_mode
	cpi R24,1
	brne L67
X32:
	.dbline 238
	.dbline 239
; 	  data_lower |= (BIT1);
	ori R20,2
	.dbline 240
; 	  data_lower &= ~(BIT4|BIT0);
	andi R20,238
	.dbline 241
; 	  } 
	xjmp L68
L67:
	.dbline 242
;    else{		 				 //SRC ON, OUT1 = SRC, OUT2=SRC
	.dbline 243
; 	   mode = OUTPUT_1x8_SRC;
	ldi R24,2
	sts _mode,R24
	.dbline 244
; 	   tone_generation1 = NO;
	clr R2
	sts _tone_generation1,R2
	.dbline 245
; 	   tone_generation2 = NO;
	sts _tone_generation2,R2
	.dbline 246
; 	   if (aes2_lock == YES){	 // src on out1 = src, out2 = src
	lds R24,_aes2_lock
	cpi R24,1
	brne L69
X33:
	.dbline 246
	.dbline 247
; 	   	  data_lower |= (BIT4|BIT2|BIT1|BIT0);
	ori R20,23
	.dbline 248
; 	   	  data_lower &= ~(BIT3);
	andi R20,247
	.dbline 249
; 	   	  }
	xjmp L70
L69:
	.dbline 250
; 	   else{		 			 //SRC OFF, OUT1= AES1, OUT2= AES1
	.dbline 251
; 	      data_lower &= ~(BIT4|BIT1|BIT0);
	andi R20,236
	.dbline 252
; 		  data_lower |= (BIT2|BIT3);
	ori R20,12
	.dbline 253
; 	  	  }
L70:
	.dbline 254
; 	   }
L68:
L66:
	.dbline 258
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
	.dbline 260
;  
;  write_data(data_upper);
	mov R16,R10
	xcall _write_data
	.dbline 261
;  write_data(data_lower);
	mov R16,R20
	xcall _write_data
	.dbline 263
;  
;  STROBE_WRITE_LOW;
	cbi 0x5,6
	.dbline 264
;  STROBE_WRITE_HIGH;
	sbi 0x5,6
	.dbline 265
;  STROBE_WRITE_LOW;
	cbi 0x5,6
	.dbline -2
L44:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r data_upper 10 c
	.dbsym r data_lower 20 c
	.dbend
; }
; /******** THIS IS THE END OF THE ALTERA SUBROUTINES ***************/
