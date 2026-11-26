	.module D6202B.c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\D6202B.c
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\D6202B.c
_board_revision::
	.blkb 1
	.area idata
	.byte 32
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\D6202B.c
	.dbsym e board_revision _board_revision c
_input1::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\D6202B.c
	.dbsym e input1 _input1 c
_input2::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\D6202B.c
	.dbsym e input2 _input2 c
_dip_switch_enabled::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\D6202B.c
	.dbsym e dip_switch_enabled _dip_switch_enabled c
_parameter_change::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\D6202B.c
	.dbsym e parameter_change _parameter_change c
_parameter_refresh::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\D6202B.c
	.dbsym e parameter_refresh _parameter_refresh c
_parameter_tx_complete::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\D6202B.c
	.dbsym e parameter_tx_complete _parameter_tx_complete c
_src_reset::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\D6202B.c
	.dbsym e src_reset _src_reset c
_src_reset_count::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\D6202B.c
	.dbsym e src_reset_count _src_reset_count c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\D6202B.c
	.dbfunc e PROCESS_MODES _PROCESS_MODES fV
	.even
_PROCESS_MODES::
	.dbline -1
	.dbline 113
; // D6202B.C
; 
; //#include <iom128v.h>
; //#include <ioCAN128v.h>
; //#include <macros.h>
; //#include "D6202B.h"
; #include "common.h"
; #include "paramdef.h"
; #include "OpenGear.h"
; #include "CANmsg.h"
; //#include "altera.h"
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
; #ifdef AES2_AVAILABLE
; /********************************************************/
; void PROCESS_MODES(void)
; {
;    if ((mode == OUTPUT_1x8) || (mode == OUTPUT_2x4) || (mode == OUTPUT_1x8_SRC)){
;    	  input1 = ACTIVE;
; 	  if (eq1_active == NO)
; 	  	 CS8416_write1(0x04,0x80); // GPO = IN1, OUT1 = IN1
; 	  else if (eq1_active == YES)
; 	  	 CS8416_write1(0x04,0x89); // GPO = IN1_EQ, OUT1 = IN1_EQ
; 	  }
;    else{
;       input1 = INACTIVE;
; 	  }
; 	  
;    if ((mode == OUTPUT_2x4) || (mode == OUTPUT_1x8_SRC)){
; 	  input2 = ACTIVE;
; 	  if (eq2_active == NO)
; 	  	 CS8416_write2(0x04,0x80); // GPO = IN2, OUT1 = IN2
; 	  else if (eq2_active == YES)
; 	  	 CS8416_write2(0x04,0x89); // GPO = IN2_EQ, OUT1 = IN2_EQ
; 	  	 }
;      else{
;       input2 = INACTIVE;
; 	  }
; }
; #endif
; /********************************************************/
; void PROCESS_MODES(void)
; {
	.dbline 114
;    input1 = ACTIVE;
	ldi R24,1
	sts _input1,R24
	.dbline 115
;    if (eq1_active == NO)
	lds R2,_eq1_active
	tst R2
	brne L4
X0:
	.dbline 116
; 	 	 CS8416_write1(0x04,0x80); // GPO = IN1, OUT1 = IN1
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write1
	xjmp L5
L4:
	.dbline 117
;    else if (eq1_active == YES)
	lds R24,_eq1_active
	cpi R24,1
	brne L6
X1:
	.dbline 118
; 	  	 CS8416_write1(0x04,0x89); // GPO = IN1_EQ, OUT1 = IN1_EQ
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
	.dbline 123
;  }
; 
; /*************************************************************/
; void PROCESS_EQ_PUSHBUTTONS(void)
; {
	.dbline 124
;  eq_pushbuttons = READ_SWITCHES();
	xcall _READ_SWITCHES
	sts _eq_pushbuttons,R16
	.dbline 125
;  TRANSLATE_SWITCHES(eq_pushbuttons);
	xcall _TRANSLATE_SWITCHES
	.dbline 126
;  DEBOUNCE_PUSHBUTTONS();
	xcall _DEBOUNCE_PUSHBUTTONS
	.dbline 127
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
	.dbline 131
; }
; /**************************************************************/
; unsigned char READ_SWITCHES(void)
; {
	.dbline 132
;  unsigned char data_out = 0;
	clr R16
	.dbline 134
;  
;  if ((EQ1_SWITCH) == 0)
	sbic 0xc,2
	rjmp L10
X2:
	.dbline 135
;  	data_out |= BIT0;
	ori R16,1
	xjmp L11
L10:
	.dbline 137
;  else 
;  	data_out &= ~BIT0;
	andi R16,254
L11:
	.dbline 139
; 	
;  if ((EQ2_SWITCH) == 0)
	sbic 0xc,6
	rjmp L12
X3:
	.dbline 140
;  	data_out |= BIT1;
	ori R16,2
	xjmp L13
L12:
	.dbline 142
;  else 
;  	data_out &= ~BIT1;
	andi R16,253
L13:
	.dbline 144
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
	.dbline 148
; }
; /**************************************************************/
; void TRANSLATE_SWITCHES(unsigned char data)
; {
	.dbline 150
; 	//if (pb_release == NO && pb == NO){	   // if pb has been released and pb acknowledged than allow for new push
;   if ((data & EQ_PUSHBUTTON_MASK) != 0){
	mov R24,R16
	andi R24,3
	breq L15
X4:
	.dbline 150
	.dbline 151
; 	if ((pb_release == NO) && (pb == NO)){
	lds R2,_pb_release
	tst R2
	brne L16
X5:
	lds R2,_pb
	tst R2
	brne L16
X6:
	.dbline 151
	.dbline 152
; 		   pb = YES;	   	  // pb is pressed
	ldi R24,1
	sts _pb,R24
	.dbline 153
; 		   eq_refresh = YES;
	sts _eq_refresh,R24
	.dbline 154
; 		   }
	.dbline 155
; 	}
	xjmp L16
L15:
	.dbline 157
; 		
; 	else{
	.dbline 158
; 		if (pb == YES){
	lds R24,_pb
	cpi R24,1
	brne L19
X7:
	.dbline 158
	.dbline 159
; 		   pb_release = YES;
	ldi R24,1
	sts _pb_release,R24
	.dbline 160
; 		   }
L19:
	.dbline 161
; 	}
L16:
	.dbline -2
L14:
	.dbline 0 ; func end
	ret
	.dbsym r data 16 c
	.dbend
	.dbfunc e DEBOUNCE_PUSHBUTTONS _DEBOUNCE_PUSHBUTTONS fV
	.even
_DEBOUNCE_PUSHBUTTONS::
	.dbline -1
	.dbline 165
; }	
; /**************************************************************/
; void DEBOUNCE_PUSHBUTTONS(void)
; {
	.dbline 166
;  if (pb_release == YES){
	lds R24,_pb_release
	cpi R24,1
	brne L22
X8:
	.dbline 166
	.dbline 167
;  	if (pb_counter < EQ_PUSHBUTTON_DEBOUNCE)
	lds R24,_pb_counter
	cpi R24,255
	brsh L24
X9:
	.dbline 168
; 	   pb_counter++;
	subi R24,255    ; addi 1
	sts _pb_counter,R24
	xjmp L25
L24:
	.dbline 169
; 	else{
	.dbline 170
; 		pb_counter = 0;
	clr R2
	sts _pb_counter,R2
	.dbline 171
; 		pb_release = NO;
	sts _pb_release,R2
	.dbline 172
; 		pb = NO;
	sts _pb,R2
	.dbline 173
; 		}
L25:
	.dbline 174
; 	}
L22:
	.dbline -2
L21:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e TRANSLATE_EQ_PUSHBUTTONS _TRANSLATE_EQ_PUSHBUTTONS fV
	.even
_TRANSLATE_EQ_PUSHBUTTONS::
	.dbline -1
	.dbline 178
; }
; /***************************************************************/
; void TRANSLATE_EQ_PUSHBUTTONS(void)
; {
	.dbline 179
;  if (eq_refresh == YES){
	lds R24,_eq_refresh
	cpi R24,1
	brne L27
X10:
	.dbline 179
	.dbline 180
;  	eq_refresh = NO;
	clr R2
	sts _eq_refresh,R2
	.dbline 182
; 	
; 	if ((eq_pushbuttons & BIT0) != NO)
	lds R2,_eq_pushbuttons
	sbrs R2,0
	rjmp L29
X11:
	.dbline 183
; 	   eq1_active = eq1_active ^ BIT0;
	ldi R24,1
	lds R2,_eq1_active
	eor R2,R24
	sts _eq1_active,R2
L29:
	.dbline 188
; #ifdef AES2_AVAILABLE
; 	if ((eq_pushbuttons & BIT1) != NO)
; 	   eq2_active = eq2_active ^ BIT0;
; #endif	   
; 	}
L27:
	.dbline -2
L26:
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
	.dbline 193
; }	
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void ALTERA_write(void)
; {
	.dbline 194
;  unsigned char data_upper = 0, data_lower = 0;
	.dbline 194
	clr R20
	.dbline 273
;  
;  #ifdef AES2_AVAILABLE
; 
;   if ((dip_switch_enabled == YES) && (dashboard_enabled == NO)){ // ARE DIP SWITCHES ENABLED			   
;    
;    mode = 0;
;    if ((dip_switches & BIT0) == 0)
;    	  mode += 2;
;    
;    if ((dip_switches & BIT1) == 0)
;    	  mode += 1;
;    
;    if (mode >= 2)
;    	  mode = 2;
; 	  
;    if ((dip_switches & BIT2) == 0)
;    	  tone_generation1 = YES;
;    else
;    	   tone_generation1 = NO;
;    
;    if ((dip_switches & BIT3) == 0)
;    	  tone_generation2 = YES;
;    else
;    	   tone_generation2 = NO;
;        
;    }
; 
;    // TONE GENERATORS
;    
;    if (tone_generation1 == YES)
; 	   data_lower &= ~BIT2;
;    else
; 	   data_lower |= BIT2;
; 	
;    if (tone_generation2 == YES)
; 	   data_lower &= ~BIT3;
;    else
; 	   data_lower |= BIT3;
;    
;    if (src_reset == YES)
;    	  data_lower &= ~BIT5;
;    else
;    	  data_lower |= BIT5;
;    
;    if (src_reset_count == SRC_CONSTANT){
;    	  src_reset = NO;
; 	  src_reset_count = 0;
; 	  }
;    else
;       src_reset_count++;
; 	  
;    if (mode == OUTPUT_1x8){    	  //SRC OFF, OUT1= AES1, OUT2= AES1
; 	  data_lower &= ~(BIT4|BIT1|BIT0);
; 	  tone_generation2 = NO;
; 	  eq2_active = NO;
; 	  }
;    else if (mode == OUTPUT_2x4){  //SRC OFF, OUT1= AES1, OUT2= AES2
; 	  data_lower |= (BIT1);
; 	  data_lower &= ~(BIT4|BIT0);
; 	  } 
;    else{		 				 //SRC ON, OUT1 = SRC, OUT2=SRC
; 	   mode = OUTPUT_1x8_SRC;
; 	   tone_generation1 = NO;
; 	   tone_generation2 = NO;
; 	   if (aes2_lock == YES){	 // src on out1 = src, out2 = src
; 	   	  data_lower |= (BIT4|BIT2|BIT1|BIT0);
; 	   	  data_lower &= ~(BIT3);
; 	   	  }
; 	   else{		 			 //SRC OFF, OUT1= AES1, OUT2= AES1
; 	      data_lower &= ~(BIT4|BIT1|BIT0);
; 		  data_lower |= (BIT2|BIT3);
; 	  	  }
; 	   }
; 
;  data_upper = ((INVERT_DATA(aes1_lock) & BIT0) << 7) | ((INVERT_DATA(aes2_lock) & BIT0) << 6);
; 
; #endif
; #ifndef AES2_AVAILABLE
;  data_lower |= BIT2;
	ori R20,4
	.dbline 274
;  data_lower |= BIT3;
	ori R20,8
	.dbline 275
;  data_lower &= ~(BIT4|BIT1|BIT0);
	andi R20,236
	.dbline 276
;  data_upper = ((INVERT_DATA(aes1_lock) & BIT0) << 7);
	lds R16,_aes1_lock
	xcall _INVERT_DATA
	mov R24,R16
	andi R24,1
	mov R10,R24
	lsl R10
	lsl R10
	lsl R10
	lsl R10
	lsl R10
	lsl R10
	lsl R10
	.dbline 280
; 
; #endif
;  
;  ALTERA1 = write_data(data_upper);
	mov R16,R10
	xcall _write_data
	sts _ALTERA1,R16
	.dbline 281
;  ALTERA2 = write_data(data_lower);
	mov R16,R20
	xcall _write_data
	mov R10,R16
	sts _ALTERA2,R10
	.dbline 283
;  
;  STROBE_WRITE_LOW;
	cbi 0x5,6
	.dbline 284
;  STROBE_WRITE_HIGH;
	sbi 0x5,6
	.dbline 285
;  STROBE_WRITE_LOW;
	cbi 0x5,6
	.dbline -2
L31:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r data_upper 10 c
	.dbsym r data_lower 20 c
	.dbend
; 
;  
; }
; /******** THIS IS THE END OF THE ALTERA SUBROUTINES ***************/
