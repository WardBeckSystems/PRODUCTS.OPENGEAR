	.module D6204A.c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\V107-N~1\D6204A.c
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\V107-N~1\D6204A.c
_dip_switch_enabled::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\V107-N~1\D6204A.c
	.dbsym e dip_switch_enabled _dip_switch_enabled c
_parameter_change::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\V107-N~1\D6204A.c
	.dbsym e parameter_change _parameter_change c
_parameter_refresh::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\V107-N~1\D6204A.c
	.dbsym e parameter_refresh _parameter_refresh c
_parameter_tx_complete::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\V107-N~1\D6204A.c
	.dbsym e parameter_tx_complete _parameter_tx_complete c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\V107-N~1\D6204A.c
	.dbfunc e PROCESS_MODES _PROCESS_MODES fV
	.even
_PROCESS_MODES::
	.dbline -1
	.dbline 74
; // D6204A.C
;  
; #include <ioCAN128v.h>
; #include <macros.h>
; #include "common.h"
; #include "D6204A.h"
; #include "paramdef.h"
; #include "OpenGear.h"
; #include "CANmsg.h"
; #include "CAN.h"
; #include "Dashboard.h"
; 
; // CONSTANTS
; 
; #define BIT_COUNTER  	8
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
; unsigned char dip_switch_enabled = NO;
; 
; 
; void PROCESS_MODES(void);
; void PARAMETER_UPDATE(void);
; void SAVE_INFORMATION_EEPROM(void);
; void RESTORE_INFORMATION_EEPROM(void);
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
; 
; // from CAN.c
; 
; extern unsigned char mod_address, aes1_lock, aes2_lock, eq1_active, eq2_active, select1, select2;
; extern unsigned char paes1_lock, paes2_lock, peq1_active, peq2_active;
; extern unsigned char reboot_device;
; extern unsigned char receptions, destination_address, message_type, message_type_response, length;
; extern unsigned char flags, frame_count, mob_temp;
; extern unsigned char allow_tx, command_response, start_parameter_dump;
; extern unsigned char parameter_dump_started;
; extern unsigned long time_elasped, timer_constant;
; extern unsigned char parameter_change = NO, parameter_refresh = PARAMETER_MIN;
; extern unsigned char parameter_tx_complete = NO;
; extern CanBuffer MOb_buffer[NO_MOb_buffers];
; 
; //extern unsigned char MultiFrameMessageTransmission(MultiFrameMessage MessageTemp,
; //		 	  									char *message_buffer, unsigned char frames_transmitted);
; void DATA_SETUP(void);
; void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index);
; void CAN_TX_TIMER(void);
; extern void CANTX(unsigned char MOB_identifier);
; 
; 
; /********************************************************/
; void PROCESS_MODES(void)
; {
	.dbline 75
;    	  if (eq1_active == NO)
	lds R2,_eq1_active
	tst R2
	brne L4
X0:
	.dbline 76
; 	  	 CS8416_write1(0x04,0x80); // GPO = IN1, OUT1 = IN1
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write1
	xjmp L5
L4:
	.dbline 78
; 		 //CS8416_write1(0x04,0x89); // GPO = IN1_EQ, OUT1 = IN1_EQ
; 	  else if (eq1_active == YES)
	lds R24,_eq1_active
	cpi R24,1
	brne L6
X1:
	.dbline 79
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
	.dbline 84
; 		 //CS8416_write1(0x04,0x80); // GPO = IN1, OUT1 = IN1
; }
; /*************************************************************/
; void PROCESS_EQ_PUSHBUTTONS(void)
; {
	.dbline 85
;  eq_pushbuttons = READ_SWITCHES();
	xcall _READ_SWITCHES
	sts _eq_pushbuttons,R16
	.dbline 86
;  TRANSLATE_SWITCHES(eq_pushbuttons);
	xcall _TRANSLATE_SWITCHES
	.dbline 87
;  DEBOUNCE_PUSHBUTTONS();
	xcall _DEBOUNCE_PUSHBUTTONS
	.dbline 88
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
	.dbline 92
; }
; /**************************************************************/
; unsigned char READ_SWITCHES(void)
; {
	.dbline 93
;  unsigned char data_out = 0;
	clr R16
	.dbline 95
;  
;  if ((EQ1_SWITCH) == 0)
	sbic 0xc,2
	rjmp L10
X2:
	.dbline 96
;  	data_out |= BIT0;
	ori R16,1
	xjmp L11
L10:
	.dbline 98
;  else 
;  	data_out &= ~BIT0;
	andi R16,254
L11:
	.dbline 100
; 	
;  if ((EQ2_SWITCH) == 0)
	sbic 0xc,6
	rjmp L12
X3:
	.dbline 101
;  	data_out |= BIT1;
	ori R16,2
	xjmp L13
L12:
	.dbline 103
;  else 
;  	data_out &= ~BIT1;
	andi R16,253
L13:
	.dbline 105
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
	.dbline 109
; }
; /**************************************************************/
; void TRANSLATE_SWITCHES(unsigned char data)
; {
	.dbline 111
; 	//if (pb_release == NO && pb == NO){	   // if pb has been released and pb acknowledged than allow for new push
;   if ((data & EQ_PUSHBUTTON_MASK) != 0){
	sbrs R16,0
	rjmp L15
X4:
	.dbline 111
	.dbline 112
; 	if ((pb_release == NO) && (pb == NO)){
	lds R2,_pb_release
	tst R2
	brne L16
X5:
	lds R2,_pb
	tst R2
	brne L16
X6:
	.dbline 112
	.dbline 113
; 		   pb = YES;	   	  // pb is pressed
	ldi R24,1
	sts _pb,R24
	.dbline 114
; 		   eq_refresh = YES;
	sts _eq_refresh,R24
	.dbline 115
; 		   }
	.dbline 116
; 	}
	xjmp L16
L15:
	.dbline 118
; 		
; 	else{
	.dbline 119
; 		if (pb == YES){
	lds R24,_pb
	cpi R24,1
	brne L19
X7:
	.dbline 119
	.dbline 120
; 		   pb_release = YES;
	ldi R24,1
	sts _pb_release,R24
	.dbline 121
; 		   }
L19:
	.dbline 122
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
	.dbline 126
; }	
; /**************************************************************/
; void DEBOUNCE_PUSHBUTTONS(void)
; {
	.dbline 127
;  if (pb_release == YES){
	lds R24,_pb_release
	cpi R24,1
	brne L22
X8:
	.dbline 127
	.dbline 128
;  	if (pb_counter < EQ_PUSHBUTTON_DEBOUNCE)
	lds R24,_pb_counter
	cpi R24,255
	brsh L24
X9:
	.dbline 129
; 	   pb_counter++;
	subi R24,255    ; addi 1
	sts _pb_counter,R24
	xjmp L25
L24:
	.dbline 130
; 	else{
	.dbline 131
; 		pb_counter = 0;
	clr R2
	sts _pb_counter,R2
	.dbline 132
; 		pb_release = NO;
	sts _pb_release,R2
	.dbline 133
; 		pb = NO;
	sts _pb,R2
	.dbline 134
; 		}
L25:
	.dbline 135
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
	.dbline 139
; }
; /***************************************************************/
; void TRANSLATE_EQ_PUSHBUTTONS(void)
; {
	.dbline 140
;  if (eq_refresh == YES){
	lds R24,_eq_refresh
	cpi R24,1
	brne L27
X10:
	.dbline 140
	.dbline 141
;  	eq_refresh = NO;
	clr R2
	sts _eq_refresh,R2
	.dbline 143
; 	
; 	if ((eq_pushbuttons & BIT0) != NO)
	lds R2,_eq_pushbuttons
	sbrs R2,0
	rjmp L29
X11:
	.dbline 144
; 	   eq1_active = eq1_active ^ BIT0;
	ldi R24,1
	lds R2,_eq1_active
	eor R2,R24
	sts _eq1_active,R2
L29:
	.dbline 145
; 	if ((eq_pushbuttons & BIT1) != NO)
	lds R2,_eq_pushbuttons
	sbrs R2,1
	rjmp L31
X12:
	.dbline 146
; 	   eq2_active = eq2_active ^ BIT0;
	ldi R24,1
	lds R2,_eq2_active
	eor R2,R24
	sts _eq2_active,R2
L31:
	.dbline 147
; 	}
L27:
	.dbline -2
L26:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e ALTERA_write _ALTERA_write fV
;     data_upper -> R22
;     data_lower -> R20
	.even
_ALTERA_write::
	xcall push_xgsetF00C
	.dbline -1
	.dbline 152
; }	
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void ALTERA_write(void)
; {
	.dbline 153
;  unsigned char data_upper = 0xFF, data_lower = 0xFF;
	ldi R22,255
	.dbline 153
	ldi R20,255
	.dbline 155
;  
;  if ((dip_switch_enabled == YES) && (dashboard_enabled == NO)){ // ARE DIP SWITCHES ENABLED			   
	lds R24,_dip_switch_enabled
	cpi R24,1
	brne L34
X13:
	lds R2,_dashboard_enabled
	tst R2
	brne L34
X14:
	.dbline 155
	.dbline 156
;    dip_switches = INVERT_DATA(dip_switches);
	lds R16,_dip_switches
	xcall _INVERT_DATA
	sts _dip_switches,R16
	.dbline 157
;    if ((dip_switches & BIT2) != 0)
	sbrs R16,2
	rjmp L36
X15:
	.dbline 158
;    	  tone_generation = YES;
	ldi R24,1
	sts _tone_generation,R24
	xjmp L37
L36:
	.dbline 160
;    else
;    	   tone_generation = NO;
	clr R2
	sts _tone_generation,R2
L37:
	.dbline 162
;    
;    if ((dip_switches & (BIT0|BIT1)) == 0)
	lds R24,_dip_switches
	andi R24,3
	brne L38
X16:
	.dbline 163
;    	  calibration = CAL_20DBFS;
	ldi R24,1
	sts _calibration,R24
	xjmp L39
L38:
	.dbline 164
;    else if (((dip_switches & BIT1) == 0) && ((dip_switches & BIT0) != 0))
	lds R2,_dip_switches
	sbrc R2,1
	rjmp L40
X17:
	sbrs R2,0
	rjmp L40
X18:
	.dbline 165
;    	  calibration = CAL_18DBFS;
	ldi R24,2
	sts _calibration,R24
	xjmp L41
L40:
	.dbline 166
;    else if (((dip_switches & BIT0) == 0) && ((dip_switches & BIT1) != 0))
	lds R10,_dip_switches
	sbrc R10,0
	rjmp L42
X19:
	sbrs R10,1
	rjmp L42
X20:
	.dbline 167
;    	  calibration = CAL_12DBFS;
	ldi R24,3
	sts _calibration,R24
	xjmp L43
L42:
	.dbline 169
;    else
;    	  calibration = DISABLED;
	clr R2
	sts _calibration,R2
L43:
L41:
L39:
	.dbline 170
;    }
L34:
	.dbline 172
; 
;  if (tone_generation == YES)
	lds R24,_tone_generation
	cpi R24,1
	brne L44
X21:
	.dbline 173
;    data_lower &= ~BIT2;
	andi R20,251
	xjmp L45
L44:
	.dbline 175
;  else
;    data_lower |= BIT2;
	ori R20,4
L45:
	.dbline 177
; 	   
;  if (calibration == DISABLED)
	lds R2,_calibration
	tst R2
	brne L46
X22:
	.dbline 178
;    data_lower &= ~(BIT0|BIT1);
	andi R20,252
	xjmp L47
L46:
	.dbline 179
;  else if (calibration == CAL_20DBFS)
	lds R24,_calibration
	cpi R24,1
	brne L48
X23:
	.dbline 180
;    data_lower |= (BIT0|BIT1);
	ori R20,3
	xjmp L49
L48:
	.dbline 181
;  else if (calibration == CAL_18DBFS){
	lds R24,_calibration
	cpi R24,2
	brne L50
X24:
	.dbline 181
	.dbline 182
;    data_lower |= BIT1;
	ori R20,2
	.dbline 183
;    data_lower &= ~BIT0;
	andi R20,254
	.dbline 184
;    }
	xjmp L51
L50:
	.dbline 185
;  else{
	.dbline 186
;    calibration = CAL_12DBFS;
	ldi R24,3
	sts _calibration,R24
	.dbline 187
;    data_lower |= BIT0;
	ori R20,1
	.dbline 188
;    data_lower &= ~BIT1;
	andi R20,253
	.dbline 189
;    }
L51:
L49:
L47:
	.dbline 191
;  
;  data_upper = (INVERT_DATA(aes1_lock) << 7);
	lds R16,_aes1_lock
	xcall _INVERT_DATA
	mov R10,R16
	mov R22,R10
	lsl R22
	lsl R22
	lsl R22
	lsl R22
	lsl R22
	lsl R22
	lsl R22
	.dbline 193
;     
;  ALTERA1 = write_data(data_upper);
	mov R16,R22
	xcall _write_data
	mov R10,R16
	sts _ALTERA1,R10
	.dbline 194
;  ALTERA2 = write_data(data_lower);
	mov R16,R20
	xcall _write_data
	mov R10,R16
	sts _ALTERA2,R10
	.dbline 196
;  
;  STROBE_WRITE_LOW;
	cbi 0x5,6
	.dbline 197
;  STROBE_WRITE_HIGH;
	sbi 0x5,6
	.dbline 198
;  STROBE_WRITE_LOW;
	cbi 0x5,6
	.dbline 200
; 
;  ALTERA3 = write_data_read_firmware(data_upper);
	mov R16,R22
	xcall _write_data_read_firmware
	mov R10,R16
	sts _ALTERA3,R10
	.dbline 201
;  ALTERA4 = write_data_read_firmware(data_lower);
	mov R16,R20
	xcall _write_data_read_firmware
	mov R10,R16
	sts _ALTERA4,R10
	.dbline 203
;  
;  STROBE_WRITE_LOW;
	cbi 0x5,6
	.dbline 204
;  STROBE_WRITE_HIGH;
	sbi 0x5,6
	.dbline 205
;  STROBE_WRITE_LOW;
	cbi 0x5,6
	.dbline -2
L33:
	.dbline 0 ; func end
	xjmp pop_xgsetF00C
	.dbsym r data_upper 22 c
	.dbsym r data_lower 20 c
	.dbend
	.dbfunc e ALTERA_SORT _ALTERA_SORT fV
	.even
_ALTERA_SORT::
	.dbline -1
	.dbline 211
;  
;    
; }
; /******************************************************************/
; void ALTERA_SORT(void)
; {
	.dbline 213
;  // 32 BITS (REG 1)	  		RESERVED
;  ALTERA_BUFFER_out[0] = chV;
	ldi R24,86
	sts _ALTERA_BUFFER_out,R24
	.dbline 214
;  ALTERA_BUFFER_out[1] = NO2;
	ldi R24,50
	sts _ALTERA_BUFFER_out+1,R24
	.dbline 215
;  ALTERA_BUFFER_out[2] = NO0;
	ldi R24,48
	sts _ALTERA_BUFFER_out+2,R24
	.dbline 216
;  ALTERA_BUFFER_out[3] = NO1;
	ldi R24,49
	sts _ALTERA_BUFFER_out+3,R24
	.dbline 219
;  
;  // 32 BITS (REG 2)	  	  	RESERVED
;  ALTERA_BUFFER_out[4] = 0;
	clr R2
	sts _ALTERA_BUFFER_out+4,R2
	.dbline 220
;  ALTERA_BUFFER_out[5] = 0;
	sts _ALTERA_BUFFER_out+5,R2
	.dbline 221
;  ALTERA_BUFFER_out[6] = 0;
	sts _ALTERA_BUFFER_out+6,R2
	.dbline 222
;  ALTERA_BUFFER_out[7] = 0;
	sts _ALTERA_BUFFER_out+7,R2
	.dbline 225
;  
;  // 32 BITS (REG 3)	  		RESERVED
;  ALTERA_BUFFER_out[8] = 0;
	sts _ALTERA_BUFFER_out+8,R2
	.dbline 226
;  ALTERA_BUFFER_out[9] = 0;
	sts _ALTERA_BUFFER_out+9,R2
	.dbline 227
;  ALTERA_BUFFER_out[10] = 0;
	sts _ALTERA_BUFFER_out+10,R2
	.dbline 228
;  ALTERA_BUFFER_out[11] = 0;
	sts _ALTERA_BUFFER_out+11,R2
	.dbline 231
;  
;  // 32 BITS (REG 4)	  	  	RESERVED
;  ALTERA_BUFFER_out[12] = 0;
	sts _ALTERA_BUFFER_out+12,R2
	.dbline 232
;  ALTERA_BUFFER_out[13] = 0;
	sts _ALTERA_BUFFER_out+13,R2
	.dbline 233
;  ALTERA_BUFFER_out[14] = 0;
	sts _ALTERA_BUFFER_out+14,R2
	.dbline 234
;  ALTERA_BUFFER_out[15] = 0;
	sts _ALTERA_BUFFER_out+15,R2
	.dbline 237
;  
;  // 32 BITS (REG 5)	  		RESERVED
;  ALTERA_BUFFER_out[16] = 0;
	sts _ALTERA_BUFFER_out+16,R2
	.dbline 238
;  ALTERA_BUFFER_out[17] = 0;
	sts _ALTERA_BUFFER_out+17,R2
	.dbline 239
;  ALTERA_BUFFER_out[18] = 0;
	sts _ALTERA_BUFFER_out+18,R2
	.dbline 240
;  ALTERA_BUFFER_out[19] = 0;
	sts _ALTERA_BUFFER_out+19,R2
	.dbline 243
;  
;  // 32 BITS (REG 6)	  	  	RESERVED
;  ALTERA_BUFFER_out[20] = 0;
	sts _ALTERA_BUFFER_out+20,R2
	.dbline 244
;  ALTERA_BUFFER_out[21] = 0;
	sts _ALTERA_BUFFER_out+21,R2
	.dbline 245
;  ALTERA_BUFFER_out[22] = 0;
	sts _ALTERA_BUFFER_out+22,R2
	.dbline 246
;  ALTERA_BUFFER_out[23] = 0;
	sts _ALTERA_BUFFER_out+23,R2
	.dbline 249
;  
;  // 32 BITS (REG 7)	  		RESERVED
;  ALTERA_BUFFER_out[24] = 0;
	sts _ALTERA_BUFFER_out+24,R2
	.dbline 250
;  ALTERA_BUFFER_out[25] = 0;
	sts _ALTERA_BUFFER_out+25,R2
	.dbline -2
L52:
	.dbline 0 ; func end
	ret
	.dbend
; }
;   
