	.module AA6201A.c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\AA6201A.c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\AA6201A.c
_input::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\AA6201A.c
	.dbsym e input _input c
_dip_switch_enabled::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\AA6201A.c
	.dbsym e dip_switch_enabled _dip_switch_enabled c
_parameter_change::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\AA6201A.c
	.dbsym e parameter_change _parameter_change c
_parameter_tx_complete::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\AA6201A.c
	.dbsym e parameter_tx_complete _parameter_tx_complete c
_parameter_refresh::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\AA6201A.c
	.dbsym e parameter_refresh _parameter_refresh c
_input2_count::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\AA6201A.c
	.dbsym e input2_count _input2_count i
_input1_count::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\AA6201A.c
	.dbsym e input1_count _input1_count i
_silence_threshold::
	.blkb 2
	.area idata
	.word 19
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\AA6201A.c
	.dbsym e silence_threshold _silence_threshold i
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\AA6201A.c
	.dbfunc e PROCESS_MODES _PROCESS_MODES fV
	.even
_PROCESS_MODES::
	.dbline -1
	.dbline 32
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
; 
; /********************************************************/
; void PROCESS_MODES(void)
; {
	.dbline 33
;  if ((dip_switch_enabled == YES) && (dashboard_enabled == NO)){ // ARE DIP SWITCHES ENABLED			   
	lds R24,_dip_switch_enabled
	cpi R24,1
	brne L4
X0:
	lds R2,_dashboard_enabled
	tst R2
	brne L4
X1:
	.dbline 33
	.dbline 34
;   	dip_switches = INVERT_DATA(dip_switches);
	lds R16,_dip_switches
	xcall _INVERT_DATA
	sts _dip_switches,R16
	.dbline 36
; 	//mode = (dip_switches & (BIT5|BIT4)) >> 4;
; 	mode = 0;
	clr R2
	sts _mode,R2
	.dbline 37
; 	if ((dip_switches & BIT5) != 0)
	sbrs R16,5
	rjmp L6
X2:
	.dbline 38
; 	 mode += 1;
	mov R24,R2
	subi R24,255    ; addi 1
	sts _mode,R24
L6:
	.dbline 39
; 	if ((dip_switches & BIT4) != 0)
	lds R2,_dip_switches
	sbrs R2,4
	rjmp L8
X3:
	.dbline 40
; 	 mode += 2;
	lds R24,_mode
	subi R24,254    ; addi 2
	sts _mode,R24
L8:
	.dbline 42
; 		
; 	if (mode > MONO_CHA)
	ldi R24,2
	lds R2,_mode
	cp R24,R2
	brsh L10
X4:
	.dbline 43
; 	   mode = MONO_CHA;
	sts _mode,R24
L10:
	.dbline 45
; 	   
;   	}
L4:
	.dbline 47
;  
;  if (silence_detection_threshold == SILENCE_20dBu)
	lds R2,_silence_detection_threshold
	tst R2
	brne L12
X5:
	.dbline 48
;  	silence_threshold = CONSTANT_20dBu;
	ldi R24,932
	ldi R25,3
	sts _silence_threshold+1,R25
	sts _silence_threshold,R24
	xjmp L13
L12:
	.dbline 49
;  else if (silence_detection_threshold == SILENCE_25dBu)
	lds R24,_silence_detection_threshold
	cpi R24,1
	brne L14
X6:
	.dbline 50
;  	silence_threshold = CONSTANT_25dBu;
	ldi R24,508
	ldi R25,1
	sts _silence_threshold+1,R25
	sts _silence_threshold,R24
	xjmp L15
L14:
	.dbline 51
;  else if (silence_detection_threshold == SILENCE_30dBu)
	lds R24,_silence_detection_threshold
	cpi R24,2
	brne L16
X7:
	.dbline 52
;  	silence_threshold = CONSTANT_30dBu;
	ldi R24,270
	ldi R25,1
	sts _silence_threshold+1,R25
	sts _silence_threshold,R24
	xjmp L17
L16:
	.dbline 53
;  else if (silence_detection_threshold == SILENCE_35dBu)
	lds R24,_silence_detection_threshold
	cpi R24,3
	brne L18
X8:
	.dbline 54
;  	silence_threshold = CONSTANT_35dBu;
	ldi R24,136
	ldi R25,0
	sts _silence_threshold+1,R25
	sts _silence_threshold,R24
	xjmp L19
L18:
	.dbline 55
;  else if (silence_detection_threshold == SILENCE_40dBu)
	lds R24,_silence_detection_threshold
	cpi R24,4
	brne L20
X9:
	.dbline 56
;  	silence_threshold = CONSTANT_40dBu;
	ldi R24,60
	ldi R25,0
	sts _silence_threshold+1,R25
	sts _silence_threshold,R24
	xjmp L21
L20:
	.dbline 57
;  else if (silence_detection_threshold == SILENCE_45dBu)
	lds R24,_silence_detection_threshold
	cpi R24,5
	brne L22
X10:
	.dbline 58
;  	silence_threshold = CONSTANT_45dBu;
	ldi R24,19
	ldi R25,0
	sts _silence_threshold+1,R25
	sts _silence_threshold,R24
	xjmp L23
L22:
	.dbline 59
;  else if (silence_detection_threshold == SILENCE_50dBu)
	lds R24,_silence_detection_threshold
	cpi R24,6
	brne L24
X11:
	.dbline 60
;  	silence_threshold = CONSTANT_50dBu;
	ldi R24,5
	ldi R25,0
	sts _silence_threshold+1,R25
	sts _silence_threshold,R24
	xjmp L25
L24:
	.dbline 61
;  else if (silence_detection_threshold == SILENCE_55dBu)
	lds R24,_silence_detection_threshold
	cpi R24,7
	brne L26
X12:
	.dbline 62
;  	silence_threshold = CONSTANT_55dBu;
	ldi R24,3
	ldi R25,0
	sts _silence_threshold+1,R25
	sts _silence_threshold,R24
	xjmp L27
L26:
	.dbline 63
;  else if (silence_detection_threshold == SILENCE_60dBu)
	lds R24,_silence_detection_threshold
	cpi R24,8
	brne L28
X13:
	.dbline 64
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
	.dbline 66
;  
;  if (mode == STEREO){
	lds R2,_mode
	tst R2
	brne L30
X14:
	.dbline 66
	.dbline 67
;    	U1_A_LOW;
	cbi 0xe,5
	.dbline 68
; 	U1_B_LOW;
	cbi 0xe,4
	.dbline 69
; 	U1_C_HIGH;
	sbi 0xe,3
	.dbline 70
; 	U5_A_HIGH;
	sbi 0xe,7
	.dbline 71
; 	U5_C_LOW;
	cbi 0xe,6
	.dbline 72
; 	}
	xjmp L31
L30:
	.dbline 73
;  else if (mode == MONO){
	lds R24,_mode
	cpi R24,1
	brne L32
X15:
	.dbline 73
	.dbline 74
;     mode = MONO;
	ldi R24,1
	sts _mode,R24
	.dbline 75
; 	U1_A_LOW;
	cbi 0xe,5
	.dbline 76
; 	U1_B_HIGH;
	sbi 0xe,4
	.dbline 77
; 	U1_C_LOW;
	cbi 0xe,3
	.dbline 78
; 	U5_A_LOW;
	cbi 0xe,7
	.dbline 79
; 	U5_C_HIGH;
	sbi 0xe,6
	.dbline 80
; 	}
	xjmp L33
L32:
	.dbline 81
;  else{// if (mode == MONO_CHA){
	.dbline 82
;     mode = MONO_CHA;
	ldi R24,2
	sts _mode,R24
	.dbline 83
; 	U1_A_LOW;
	cbi 0xe,5
	.dbline 84
; 	U1_B_LOW;
	cbi 0xe,4
	.dbline 85
; 	U1_C_HIGH;
	sbi 0xe,3
	.dbline 86
; 	U5_A_LOW;
	cbi 0xe,7
	.dbline 87
; 	U5_C_HIGH;
	sbi 0xe,6
	.dbline 88
; 	}
L33:
L31:
	.dbline -2
L3:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e AD_CONVERTER_AA6201A_SETUP _AD_CONVERTER_AA6201A_SETUP fV
	.even
_AD_CONVERTER_AA6201A_SETUP::
	.dbline -1
	.dbline 100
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
	.dbline 101
;  if (ad_flag == READ){
	lds R24,_ad_flag
	cpi R24,1
	brne L35
X16:
	.dbline 101
	.dbline 102
;  	AD_CONVERTER_RESULT();
	xcall _AD_CONVERTER_RESULT
	.dbline 103
; 	}
	xjmp L36
L35:
	.dbline 104
;  else if (ad_flag == WAIT){
	lds R2,_ad_flag
	tst R2
	breq X28
	xjmp L37
X28:
X17:
	.dbline 104
	.dbline 105
;  	if (ad_counter != 0){
	lds R2,_ad_counter
	lds R3,_ad_counter+1
	tst R2
	brne X18
	tst R3
	breq L39
X18:
	.dbline 105
	.dbline 106
; 	   ad_counter--;
	movw R24,R2
	sbiw R24,1
	sts _ad_counter+1,R25
	sts _ad_counter,R24
	.dbline 107
; 	   }
	xjmp L38
L39:
	.dbline 108
; 	else{
	.dbline 109
; 	   ad_flag = RESET;
	ldi R24,2
	sts _ad_flag,R24
	.dbline 110
; 	   ad_counter = AD_CONVERTER_AA6201A_CONSTANT;
	ldi R24,3000
	ldi R25,11
	sts _ad_counter+1,R25
	sts _ad_counter,R24
	.dbline 113
; 	   //ad_result = 0;
; 	   
; 	   if (input == INPUT2){
	lds R24,_input
	cpi R24,1
	breq X29
	xjmp L41
X29:
X19:
	.dbline 113
	.dbline 115
; 	   	  //if (ad_result > INACTIVE){
; 		  if (ad_result > silence_threshold){
	lds R2,_silence_threshold
	lds R3,_silence_threshold+1
	lds R4,_ad_result
	lds R5,_ad_result+1
	cp R2,R4
	cpc R3,R5
	brsh L43
X20:
	.dbline 115
	.dbline 116
; 	  	  	 audio2 = YES;
	ldi R24,1
	sts _audio2,R24
	.dbline 117
; 			 input2_count = 0;
	clr R2
	clr R3
	sts _input2_count+1,R3
	sts _input2_count,R2
	.dbline 118
; 	   	     }
	xjmp L38
L43:
	.dbline 119
; 		  else{
	.dbline 121
; 		  
; 	  	  	  if (timer0_interrupt_occurred[1] > 0){
	ldi R24,0
	lds R2,_timer0_interrupt_occurred+1
	cp R24,R2
	brsh L45
X21:
	.dbline 121
	.dbline 122
; 			  	 input2_count = input2_count + timer0_interrupt_occurred[1];
	clr R3
	lds R4,_input2_count
	lds R5,_input2_count+1
	add R4,R2
	adc R5,R3
	sts _input2_count+1,R5
	sts _input2_count,R4
	.dbline 123
; 			  	 timer0_interrupt_occurred[1] = 0;
	clr R2
	sts _timer0_interrupt_occurred+1,R2
	.dbline 124
; 				 }
L45:
	.dbline 126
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
	brsh X30
	xjmp L38
X30:
X22:
	.dbline 126
	.dbline 127
; 			  	 audio2 = NO;
	clr R2
	sts _audio2,R2
	.dbline 128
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
	.dbline 129
; 				 }
	.dbline 131
; 				 
; 		      }
	.dbline 132
; 	   	  }
	xjmp L38
L41:
	.dbline 133
; 	   else{
	.dbline 135
; 	   	  //if (ad_result > INACTIVE){
; 		  if (ad_result > silence_threshold){
	lds R2,_silence_threshold
	lds R3,_silence_threshold+1
	lds R4,_ad_result
	lds R5,_ad_result+1
	cp R2,R4
	cpc R3,R5
	brsh L52
X23:
	.dbline 135
	.dbline 136
; 	  	  	 audio1 = YES;
	ldi R24,1
	sts _audio1,R24
	.dbline 137
; 			 input1_count = 0;
	clr R2
	clr R3
	sts _input1_count+1,R3
	sts _input1_count,R2
	.dbline 138
; 			 }
	xjmp L38
L52:
	.dbline 139
; 	   	  else{
	.dbline 141
; 		  
; 	  	  	  if (timer0_interrupt_occurred[0] > 0){
	ldi R24,0
	lds R2,_timer0_interrupt_occurred
	cp R24,R2
	brsh L54
X24:
	.dbline 141
	.dbline 142
; 			  	 input1_count = input1_count + timer0_interrupt_occurred[0];
	clr R3
	lds R4,_input1_count
	lds R5,_input1_count+1
	add R4,R2
	adc R5,R3
	sts _input1_count+1,R5
	sts _input1_count,R4
	.dbline 143
; 			  	 timer0_interrupt_occurred[0] = 0;
	clr R2
	sts _timer0_interrupt_occurred,R2
	.dbline 144
; 				 }
L54:
	.dbline 146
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
X25:
	.dbline 146
	.dbline 147
; 			  	 audio1 = NO;
	clr R2
	sts _audio1,R2
	.dbline 148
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
	.dbline 149
; 				 }
	.dbline 151
; 				 
; 		      }
	.dbline 152
; 	   	  }
	.dbline 153
; 	   }
	.dbline 154
; 	}
	xjmp L38
L37:
	.dbline 155
;  else if (ad_flag == RESET){
	lds R24,_ad_flag
	cpi R24,2
	brne L58
X26:
	.dbline 155
	.dbline 156
;  	if (input == INPUT2){	   
	lds R24,_input
	cpi R24,1
	brne L60
X27:
	.dbline 156
	.dbline 157
; 	   ADMUX = INPUT1; 	 //select adc input 1
	clr R2
	sts 124,R2
	.dbline 158
; 	   input = INPUT1;
	sts _input,R2
	.dbline 159
; 	   }
	xjmp L61
L60:
	.dbline 160
; 	else{
	.dbline 161
; 	   input = INPUT2;
	ldi R24,1
	sts _input,R24
	.dbline 162
; 	   ADMUX = INPUT2;
	sts 124,R24
	.dbline 163
; 	   }
L61:
	.dbline 165
;  	
; 	ADCSRA |= BIT6;
	lds R24,122
	ori R24,64
	sts 122,R24
	.dbline 166
; 	ad_flag = READ;
	ldi R24,1
	sts _ad_flag,R24
	.dbline 167
; 	}
	xjmp L59
L58:
	.dbline 168
;  else{
	.dbline 169
;  	  ad_flag = WAIT;
	clr R2
	sts _ad_flag,R2
	.dbline 170
; 	  }
L59:
L38:
L36:
	.dbline -2
L34:
	.dbline 0 ; func end
	ret
	.dbend
; }
; 
; /******** THIS IS THE END OF THE ALTERA SUBROUTINES ***************/
