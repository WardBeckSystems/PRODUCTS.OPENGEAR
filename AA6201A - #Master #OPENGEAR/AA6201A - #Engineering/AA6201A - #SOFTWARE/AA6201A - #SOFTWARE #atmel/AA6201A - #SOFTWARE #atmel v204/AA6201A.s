	.module AA6201A.c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\V204-N~1\AA6201A.c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\V204-N~1\AA6201A.c
_input::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\V204-N~1\AA6201A.c
	.dbsym e input _input c
_dip_switch_enabled::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\V204-N~1\AA6201A.c
	.dbsym e dip_switch_enabled _dip_switch_enabled c
_parameter_change::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\V204-N~1\AA6201A.c
	.dbsym e parameter_change _parameter_change c
_parameter_tx_complete::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\V204-N~1\AA6201A.c
	.dbsym e parameter_tx_complete _parameter_tx_complete c
_parameter_refresh::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\V204-N~1\AA6201A.c
	.dbsym e parameter_refresh _parameter_refresh c
_input2_count::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\V204-N~1\AA6201A.c
	.dbsym e input2_count _input2_count i
_input1_count::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\V204-N~1\AA6201A.c
	.dbsym e input1_count _input1_count i
_silence_threshold::
	.blkb 2
	.area idata
	.word 39
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\V204-N~1\AA6201A.c
	.dbsym e silence_threshold _silence_threshold i
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\V204-N~1\AA6201A.c
	.dbfunc e PROCESS_MODES _PROCESS_MODES fV
	.even
_PROCESS_MODES::
	.dbline -1
	.dbline 33
; // AA6201A.C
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
; #define AD_CONVERTER_AA6201A_CONSTANT	3000
; 
; unsigned char input = INPUT1;
; unsigned char dip_switch_enabled = NO;
; unsigned char parameter_change = NO;
; unsigned char parameter_tx_complete = YES;
; unsigned char parameter_refresh = NO;
; unsigned int input2_count = 0;
; unsigned int input1_count = 0;
; unsigned int silence_threshold = CONSTANT_45dBu;
; 
; void PROCESS_MODES(void);
; void PARAMETER_UPDATE(void);
; void AD_CONVERTER_AA6201A_SETUP(void);
; 
; void SAVE_INFORMATION_EEPROM(void);
; void RESTORE_INFORMATION_EEPROM(void);
; unsigned char CALIBRATION_TABLE(unsigned char most_significant, unsigned char least_significant);
; 
; /********************************************************/
; void PROCESS_MODES(void)
; {
	.dbline 34
;  if ((dip_switch_enabled == YES) && (dashboard_enabled == NO)){ // ARE DIP SWITCHES ENABLED			   
	lds R24,_dip_switch_enabled
	cpi R24,1
	brne L4
X0:
	lds R2,_dashboard_enabled
	tst R2
	brne L4
X1:
	.dbline 34
	.dbline 35
;   	dip_switches = INVERT_DATA(dip_switches);
	lds R16,_dip_switches
	xcall _INVERT_DATA
	sts _dip_switches,R16
	.dbline 37
; 	//mode = (dip_switches & (BIT5|BIT4)) >> 4;
; 	mode = 0;
	clr R2
	sts _mode,R2
	.dbline 38
; 	if ((dip_switches & BIT5) != 0)
	sbrs R16,5
	rjmp L6
X2:
	.dbline 39
; 	 mode += 1;
	mov R24,R2
	subi R24,255    ; addi 1
	sts _mode,R24
L6:
	.dbline 40
; 	if ((dip_switches & BIT4) != 0)
	lds R2,_dip_switches
	sbrs R2,4
	rjmp L8
X3:
	.dbline 41
; 	 mode += 2;
	lds R24,_mode
	subi R24,254    ; addi 2
	sts _mode,R24
L8:
	.dbline 43
; 		
; 	if (mode > MONO_CHA)
	ldi R24,2
	lds R2,_mode
	cp R24,R2
	brsh L10
X4:
	.dbline 44
; 	   mode = MONO_CHA;
	sts _mode,R24
L10:
	.dbline 46
; 	   
;   	}
L4:
	.dbline 48
;  
;  if (silence_detection_threshold == SILENCE_20dBu)
	lds R2,_silence_detection_threshold
	tst R2
	brne L12
X5:
	.dbline 49
;  	silence_threshold = CONSTANT_20dBu;
	ldi R24,893
	ldi R25,3
	sts _silence_threshold+1,R25
	sts _silence_threshold,R24
	xjmp L13
L12:
	.dbline 50
;  else if (silence_detection_threshold == SILENCE_25dBu)
	lds R24,_silence_detection_threshold
	cpi R24,1
	brne L14
X6:
	.dbline 51
;  	silence_threshold = CONSTANT_25dBu;
	ldi R24,499
	ldi R25,1
	sts _silence_threshold+1,R25
	sts _silence_threshold,R24
	xjmp L15
L14:
	.dbline 52
;  else if (silence_detection_threshold == SILENCE_30dBu)
	lds R24,_silence_detection_threshold
	cpi R24,2
	brne L16
X7:
	.dbline 53
;  	silence_threshold = CONSTANT_30dBu;
	ldi R24,273
	ldi R25,1
	sts _silence_threshold+1,R25
	sts _silence_threshold,R24
	xjmp L17
L16:
	.dbline 54
;  else if (silence_detection_threshold == SILENCE_35dBu)
	lds R24,_silence_detection_threshold
	cpi R24,3
	brne L18
X8:
	.dbline 55
;  	silence_threshold = CONSTANT_35dBu;
	ldi R24,147
	ldi R25,0
	sts _silence_threshold+1,R25
	sts _silence_threshold,R24
	xjmp L19
L18:
	.dbline 56
;  else if (silence_detection_threshold == SILENCE_40dBu)
	lds R24,_silence_detection_threshold
	cpi R24,4
	brne L20
X9:
	.dbline 57
;  	silence_threshold = CONSTANT_40dBu;
	ldi R24,78
	ldi R25,0
	sts _silence_threshold+1,R25
	sts _silence_threshold,R24
	xjmp L21
L20:
	.dbline 58
;  else if (silence_detection_threshold == SILENCE_45dBu)
	lds R24,_silence_detection_threshold
	cpi R24,5
	brne L22
X10:
	.dbline 59
;  	silence_threshold = CONSTANT_45dBu;
	ldi R24,39
	ldi R25,0
	sts _silence_threshold+1,R25
	sts _silence_threshold,R24
	xjmp L23
L22:
	.dbline 60
;  else if (silence_detection_threshold == SILENCE_50dBu)
	lds R24,_silence_detection_threshold
	cpi R24,6
	brne L24
X11:
	.dbline 61
;  	silence_threshold = CONSTANT_50dBu;
	ldi R24,23
	ldi R25,0
	sts _silence_threshold+1,R25
	sts _silence_threshold,R24
	xjmp L25
L24:
	.dbline 62
;  else if (silence_detection_threshold == SILENCE_55dBu)
	lds R24,_silence_detection_threshold
	cpi R24,7
	brne L26
X12:
	.dbline 63
;  	silence_threshold = CONSTANT_55dBu;
	ldi R24,3
	ldi R25,0
	sts _silence_threshold+1,R25
	sts _silence_threshold,R24
	xjmp L27
L26:
	.dbline 64
;  else if (silence_detection_threshold == SILENCE_60dBu)
	lds R24,_silence_detection_threshold
	cpi R24,8
	brne L28
X13:
	.dbline 65
;  	silence_threshold = CONSTANT_60dBu;
	ldi R24,3
	ldi R25,0
	sts _silence_threshold+1,R25
	sts _silence_threshold,R24
L28:
L27:
L25:
L23:
L21:
L19:
L17:
L15:
L13:
	.dbline 67
;  
;  if (mode == STEREO){
	lds R2,_mode
	tst R2
	brne L30
X14:
	.dbline 67
	.dbline 68
;    	U1_A_LOW;
	cbi 0xe,5
	.dbline 69
; 	U1_B_LOW;
	cbi 0xe,4
	.dbline 70
; 	U1_C_HIGH;
	sbi 0xe,3
	.dbline 71
; 	U5_A_HIGH;
	sbi 0xe,7
	.dbline 72
; 	U5_C_LOW;
	cbi 0xe,6
	.dbline 73
; 	}
	xjmp L31
L30:
	.dbline 74
;  else if (mode == MONO){
	lds R24,_mode
	cpi R24,1
	brne L32
X15:
	.dbline 74
	.dbline 75
;     mode = MONO;
	ldi R24,1
	sts _mode,R24
	.dbline 76
; 	U1_A_LOW;
	cbi 0xe,5
	.dbline 77
; 	U1_B_HIGH;
	sbi 0xe,4
	.dbline 78
; 	U1_C_LOW;
	cbi 0xe,3
	.dbline 79
; 	U5_A_LOW;
	cbi 0xe,7
	.dbline 80
; 	U5_C_HIGH;
	sbi 0xe,6
	.dbline 81
; 	}
	xjmp L33
L32:
	.dbline 82
;  else{// if (mode == MONO_CHA){
	.dbline 83
;     mode = MONO_CHA;
	ldi R24,2
	sts _mode,R24
	.dbline 84
; 	U1_A_LOW;
	cbi 0xe,5
	.dbline 85
; 	U1_B_LOW;
	cbi 0xe,4
	.dbline 86
; 	U1_C_HIGH;
	sbi 0xe,3
	.dbline 87
; 	U5_A_LOW;
	cbi 0xe,7
	.dbline 88
; 	U5_C_HIGH;
	sbi 0xe,6
	.dbline 89
; 	}
L33:
L31:
	.dbline -2
L3:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e AD_CONVERTER_AA6201A_SETUP _AD_CONVERTER_AA6201A_SETUP fV
;           temp -> R10
	.even
_AD_CONVERTER_AA6201A_SETUP::
	st -y,R10
	.dbline -1
	.dbline 101
; /* else{
;     mode = MONO_CHB;
; 	U1_A_HIGH;
; 	U1_B_HIGH;
; 	U1_C_LOW;
; 	U5_A_HIGH;
; 	U5_C_LOW;
; 	}*/
; }
; /*****************************************************/
; void AD_CONVERTER_AA6201A_SETUP(void)
; {
	.dbline 104
;  unsigned char temp;
;  
;  if (ad_flag == READ){
	lds R24,_ad_flag
	cpi R24,1
	brne L35
X16:
	.dbline 104
	.dbline 105
;  	AD_CONVERTER_RESULT();
	xcall _AD_CONVERTER_RESULT
	.dbline 106
; 	}
	xjmp L36
L35:
	.dbline 107
;  else if (ad_flag == WAIT){
	lds R2,_ad_flag
	tst R2
	breq X32
	xjmp L37
X32:
X17:
	.dbline 107
	.dbline 108
;  	if (ad_counter != 0){
	lds R2,_ad_counter
	lds R3,_ad_counter+1
	tst R2
	brne X18
	tst R3
	breq L39
X18:
	.dbline 108
	.dbline 109
; 	   ad_counter--;
	movw R24,R2
	sbiw R24,1
	sts _ad_counter+1,R25
	sts _ad_counter,R24
	.dbline 110
; 	   }
	xjmp L38
L39:
	.dbline 111
; 	else{
	.dbline 112
; 	   ad_flag = RESET;
	ldi R24,2
	sts _ad_flag,R24
	.dbline 113
; 	   ad_counter = AD_CONVERTER_AA6201A_CONSTANT;
	ldi R24,3000
	ldi R25,11
	sts _ad_counter+1,R25
	sts _ad_counter,R24
	.dbline 116
; 	   //ad_result = 0;
; 	   
; 	   if (input == INPUT2){
	lds R24,_input
	cpi R24,1
	breq X33
	xjmp L41
X33:
X19:
	.dbline 116
	.dbline 118
; 	   	  //if (ad_result > INACTIVE){
; 		  temp = CALIBRATION_TABLE(calibration_right_upper, calibration_right_lower);
	lds R18,_calibration_right_lower
	lds R16,_calibration_right_upper
	xcall _CALIBRATION_TABLE
	mov R10,R16
	.dbline 119
; 		  if (calibration_right_upper == 0xFF){
	lds R24,_calibration_right_upper
	cpi R24,255
	brne L43
X20:
	.dbline 119
	.dbline 120
; 	   	  	 if (temp > ad_result)
	lds R2,_ad_result
	lds R3,_ad_result+1
	mov R4,R10
	clr R5
	cp R2,R4
	cpc R3,R5
	brsh L45
X21:
	.dbline 121
; 	   	  	 	ad_result = 0;
	clr R2
	clr R3
	sts _ad_result+1,R3
	sts _ad_result,R2
	xjmp L44
L45:
	.dbline 123
; 	   		 else
; 	   	   	 	 ad_result = ad_result - temp;
	mov R2,R10
	clr R3
	lds R4,_ad_result
	lds R5,_ad_result+1
	sub R4,R2
	sbc R5,R3
	sts _ad_result+1,R5
	sts _ad_result,R4
	.dbline 124
; 	   	  	 }
	xjmp L44
L43:
	.dbline 126
; 	      else
; 	   	     ad_result = ad_result + calibration_right_lower;
	lds R2,_calibration_right_lower
	clr R3
	lds R4,_ad_result
	lds R5,_ad_result+1
	add R4,R2
	adc R5,R3
	sts _ad_result+1,R5
	sts _ad_result,R4
L44:
	.dbline 128
; 	 
; 		  if (ad_result > silence_threshold){
	lds R2,_silence_threshold
	lds R3,_silence_threshold+1
	lds R4,_ad_result
	lds R5,_ad_result+1
	cp R2,R4
	cpc R3,R5
	brsh L47
X22:
	.dbline 128
	.dbline 129
; 	  	  	 audio2 = YES;
	ldi R24,1
	sts _audio2,R24
	.dbline 130
; 			 input2_count = 0;
	clr R2
	clr R3
	sts _input2_count+1,R3
	sts _input2_count,R2
	.dbline 131
; 	   	     }
	xjmp L38
L47:
	.dbline 132
; 		  else{
	.dbline 134
; 		  
; 	  	  	  if (timer0_interrupt_occurred[1] > 0){
	ldi R24,0
	lds R2,_timer0_interrupt_occurred+1
	cp R24,R2
	brsh L49
X23:
	.dbline 134
	.dbline 135
; 			  	 input2_count = input2_count + timer0_interrupt_occurred[1];
	clr R3
	lds R4,_input2_count
	lds R5,_input2_count+1
	add R4,R2
	adc R5,R3
	sts _input2_count+1,R5
	sts _input2_count,R4
	.dbline 136
; 			  	 timer0_interrupt_occurred[1] = 0;
	clr R2
	sts _timer0_interrupt_occurred+1,R2
	.dbline 137
; 				 }
L49:
	.dbline 139
; 				 
; 			  if (input2_count >= (silence_detection_time_interval*10*500)){
	lds R2,_silence_detection_time_interval
	ldi R24,10
	mul R24,R2
	movw R18,R0
	ldi R16,500
	ldi R17,1
	xcall empy16s
	lds R2,_input2_count
	lds R3,_input2_count+1
	cp R2,R16
	cpc R3,R17
	brsh X34
	xjmp L38
X34:
X24:
	.dbline 139
	.dbline 140
; 			  	 audio2 = NO;
	clr R2
	sts _audio2,R2
	.dbline 141
; 				 input2_count = (silence_detection_time_interval*10*500);
	lds R2,_silence_detection_time_interval
	ldi R24,10
	mul R24,R2
	movw R18,R0
	ldi R16,500
	ldi R17,1
	xcall empy16s
	sts _input2_count+1,R17
	sts _input2_count,R16
	.dbline 142
; 				 }
	.dbline 144
; 				 
; 		      }
	.dbline 145
; 	   	  }
	xjmp L38
L41:
	.dbline 146
; 	   else{
	.dbline 148
; 	   	  //if (ad_result > INACTIVE){
; 		  temp = CALIBRATION_TABLE(calibration_left_upper, calibration_left_lower);
	lds R18,_calibration_left_lower
	lds R16,_calibration_left_upper
	xcall _CALIBRATION_TABLE
	mov R10,R16
	.dbline 149
; 		  if (calibration_left_upper == 0xFF){
	lds R24,_calibration_left_upper
	cpi R24,255
	brne L56
X25:
	.dbline 149
	.dbline 150
; 	   	  	 if (temp > ad_result)
	lds R2,_ad_result
	lds R3,_ad_result+1
	mov R4,R10
	clr R5
	cp R2,R4
	cpc R3,R5
	brsh L58
X26:
	.dbline 151
; 	   	  	 	ad_result = 0;
	clr R2
	clr R3
	sts _ad_result+1,R3
	sts _ad_result,R2
	xjmp L57
L58:
	.dbline 153
; 	   		 else
; 	   	   	 	 ad_result = ad_result - temp;
	mov R2,R10
	clr R3
	lds R4,_ad_result
	lds R5,_ad_result+1
	sub R4,R2
	sbc R5,R3
	sts _ad_result+1,R5
	sts _ad_result,R4
	.dbline 154
; 	   	  	 }
	xjmp L57
L56:
	.dbline 156
; 	      else
; 	   	     ad_result = ad_result + calibration_left_lower;
	lds R2,_calibration_left_lower
	clr R3
	lds R4,_ad_result
	lds R5,_ad_result+1
	add R4,R2
	adc R5,R3
	sts _ad_result+1,R5
	sts _ad_result,R4
L57:
	.dbline 158
; 	 
; 		  if (ad_result > silence_threshold){
	lds R2,_silence_threshold
	lds R3,_silence_threshold+1
	lds R4,_ad_result
	lds R5,_ad_result+1
	cp R2,R4
	cpc R3,R5
	brsh L60
X27:
	.dbline 158
	.dbline 159
; 	  	  	 audio1 = YES;
	ldi R24,1
	sts _audio1,R24
	.dbline 160
; 			 input1_count = 0;
	clr R2
	clr R3
	sts _input1_count+1,R3
	sts _input1_count,R2
	.dbline 161
; 			 }
	xjmp L38
L60:
	.dbline 162
; 	   	  else{
	.dbline 164
; 		  
; 	  	  	  if (timer0_interrupt_occurred[0] > 0){
	ldi R24,0
	lds R2,_timer0_interrupt_occurred
	cp R24,R2
	brsh L62
X28:
	.dbline 164
	.dbline 165
; 			  	 input1_count = input1_count + timer0_interrupt_occurred[0];
	clr R3
	lds R4,_input1_count
	lds R5,_input1_count+1
	add R4,R2
	adc R5,R3
	sts _input1_count+1,R5
	sts _input1_count,R4
	.dbline 166
; 			  	 timer0_interrupt_occurred[0] = 0;
	clr R2
	sts _timer0_interrupt_occurred,R2
	.dbline 167
; 				 }
L62:
	.dbline 169
; 				 
; 			  if (input1_count >= (silence_detection_time_interval*10*500)){
	lds R2,_silence_detection_time_interval
	ldi R24,10
	mul R24,R2
	movw R18,R0
	ldi R16,500
	ldi R17,1
	xcall empy16s
	lds R2,_input1_count
	lds R3,_input1_count+1
	cp R2,R16
	cpc R3,R17
	brlo L38
X29:
	.dbline 169
	.dbline 170
; 			  	 audio1 = NO;
	clr R2
	sts _audio1,R2
	.dbline 171
; 				 input1_count = (silence_detection_time_interval*10*500);
	lds R2,_silence_detection_time_interval
	ldi R24,10
	mul R24,R2
	movw R18,R0
	ldi R16,500
	ldi R17,1
	xcall empy16s
	sts _input1_count+1,R17
	sts _input1_count,R16
	.dbline 172
; 				 }
	.dbline 174
; 				 
; 		      }
	.dbline 175
; 	   	  }
	.dbline 176
; 	   }
	.dbline 177
; 	}
	xjmp L38
L37:
	.dbline 178
;  else if (ad_flag == RESET){
	lds R24,_ad_flag
	cpi R24,2
	brne L66
X30:
	.dbline 178
	.dbline 179
;  	if (input == INPUT2){	   
	lds R24,_input
	cpi R24,1
	brne L68
X31:
	.dbline 179
	.dbline 180
; 	   ADMUX = INPUT1; 	 //select adc input 1
	clr R2
	sts 124,R2
	.dbline 181
; 	   input = INPUT1;
	sts _input,R2
	.dbline 182
; 	   }
	xjmp L69
L68:
	.dbline 183
; 	else{
	.dbline 184
; 	   input = INPUT2;
	ldi R24,1
	sts _input,R24
	.dbline 185
; 	   ADMUX = INPUT2;
	sts 124,R24
	.dbline 186
; 	   }
L69:
	.dbline 188
;  	
; 	ADCSRA |= BIT6;
	lds R24,122
	ori R24,64
	sts 122,R24
	.dbline 189
; 	ad_flag = READ;
	ldi R24,1
	sts _ad_flag,R24
	.dbline 190
; 	}
	xjmp L67
L66:
	.dbline 191
;  else{
	.dbline 192
;  	  ad_flag = WAIT;
	clr R2
	sts _ad_flag,R2
	.dbline 193
; 	  }
L67:
L38:
L36:
	.dbline -2
L34:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r temp 10 c
	.dbend
	.dbfunc e CALIBRATION_TABLE _CALIBRATION_TABLE fc
;         result -> R10
;           data -> R20,R21
; least_significant -> R12
; most_significant -> R22
	.even
_CALIBRATION_TABLE::
	xcall push_xgsetF03C
	mov R12,R18
	mov R22,R16
	.dbline -1
	.dbline 197
; }
; /******************************************************************/
; unsigned char CALIBRATION_TABLE(unsigned char most_significant, unsigned char least_significant)
; {
	.dbline 198
;  unsigned char result=0;
	clr R10
	.dbline 199
;  unsigned int data=0;
	.dbline 201
;  
;  data = most_significant << 8;
	mov R20,R22
	clr R21
	mov R21,R20
	clr R20
	.dbline 202
;  data = data | least_significant;
	mov R2,R12
	clr R3
	or R20,R2
	or R21,R3
	.dbline 204
;  
;  if (most_significant == 0xFF){
	cpi R22,255
	brne L71
X35:
	.dbline 204
	.dbline 205
;  	data = INVERT_DATA(data);
	mov R16,R20
	xcall _INVERT_DATA
	mov R20,R16
	clr R21
	.dbline 206
; 	data++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 207
; 	result = data;
	mov R10,R20
	.dbline 208
; 	}
	xjmp L72
L71:
	.dbline 209
;  else if (least_significant == 0)
	tst R12
	brne L73
X36:
	.dbline 210
;  	result = 0;
	clr R10
	xjmp L74
L73:
	.dbline 212
;  else //if (data > 0)
;     result = least_significant;
	mov R10,R12
L74:
L72:
	.dbline 214
; 
;  return result;
	mov R16,R10
	.dbline -2
L70:
	.dbline 0 ; func end
	xjmp pop_xgsetF03C
	.dbsym r result 10 c
	.dbsym r data 20 i
	.dbsym r least_significant 12 c
	.dbsym r most_significant 22 c
	.dbend
; }	 
; 
; /******** THIS IS THE END OF THE ALTERA SUBROUTINES ***************/
