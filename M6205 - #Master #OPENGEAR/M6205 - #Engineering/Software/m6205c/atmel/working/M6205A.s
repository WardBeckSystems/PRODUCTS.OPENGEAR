	.module M6205A.c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\working\M6205A.c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\working\M6205A.c
_reset_enable::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\working\M6205A.c
	.dbsym e reset_enable _reset_enable c
_error_checker::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\working\M6205A.c
	.dbsym e error_checker _error_checker i
_error_counter_constant::
	.blkb 2
	.area idata
	.word 1000
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\working\M6205A.c
	.dbsym e error_counter_constant _error_counter_constant i
_error0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\working\M6205A.c
	.dbsym e error0 _error0 c
_sd_reset_only::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\working\M6205A.c
	.dbsym e sd_reset_only _sd_reset_only c
_dip_switch_enabled::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\working\M6205A.c
	.dbsym e dip_switch_enabled _dip_switch_enabled c
_sd_audio_stable_counter::
	.blkb 1
	.area idata
	.byte 35
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\working\M6205A.c
	.dbsym e sd_audio_stable_counter _sd_audio_stable_counter c
_audio_groups_enabled::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\working\M6205A.c
	.dbsym e audio_groups_enabled _audio_groups_enabled c
_gpi::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\working\M6205A.c
	.dbsym e gpi _gpi c
_board_revision::
	.blkb 1
	.area idata
	.byte 32
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\working\M6205A.c
	.dbsym e board_revision _board_revision c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\working\M6205A.c
	.dbfunc e READ_GPI _READ_GPI fV
	.even
_READ_GPI::
	.dbline -1
	.dbline 68
; // M6205A.C
; 
; //#include <iom128v.h>
; #include <ioCAN128v.h>
; #include <macros.h>
; #include "common.h"
; #include "CANmsg.h"
; #include "common.h"
; #include "paramdef.h"
; #include "OpenGear.h"
; #include "CAN.h"
; #include "Dashboard1.h"
; #include "sharc.h"
; 
; #define  SD_RESET_INACTIVE  		PORTC |= BIT3
; #define  SD_RESET_ACTIVE			PORTC &= ~BIT3
; //#define  RESET_VECTOR_CONSTANT		100
; #define  DIP_SWITCHES_PIN			PINA
; 
; 
; #define ERROR_COUNTER				1000
; #define ERROR_COUNTER1				4000
; #define SD_AUDIO_STABLE_COUNTER_CONSTANT   35
; 
; 
; unsigned char reset_enable = NO;
; unsigned int reset_counter;
; unsigned char dip_switches;
; unsigned int error_checker = 0;
; unsigned int error_counter_constant = ERROR_COUNTER;
; unsigned char error0 = 0;
; 
; unsigned char sd_reset_only = NO;
; unsigned char dip_switch_enabled= YES;
; unsigned char sd_audio_stable_counter = SD_AUDIO_STABLE_COUNTER_CONSTANT;
; unsigned char sd_audio_stable;
; unsigned char audio_groups_enabled = 1;
; unsigned char gpi=0;
; unsigned char pgpi;
; 
; extern void wait(int time);
; extern unsigned char INVERT_DATA(unsigned char data);
; unsigned char board_revision = SPACE;
; void SD_RESET(void);
; unsigned char VOLUME_Table(unsigned char most_significant, unsigned char least_significant);
; void PROCESS_DIP_SWITCHES(void);
; void READ_DIP_SWITCHES(void);
; unsigned char ALTERA_ALIGNMENT_CHECK(void);
; 
; #ifdef GPI_ENABLED
; #define GPI1_INPUT		  gpi & BIT0
; #define GPI2_INPUT  	  gpi & BIT1
; #define SWITCH2_DEBOUNCE  100
; 
; void READ_GPI(void);
; void DEBOUNCE_GPI1(void);
; void DEBOUNCE_GPI2(void);
; 
; unsigned char gpi1_status, gpi2_status;
; unsigned char pgpi1_status, pgpi2_status;
; unsigned char gpi1_pressed, gpi1_release;
; unsigned char gpi2_pressed, gpi2_release;
; unsigned char gpo1_active, gpo2_active;
; unsigned char gpi1_counter, gpi2_counter;
; 
; /**************************************************************/
; void READ_GPI(void)
; {
	.dbline 69
; 	gpi1_status = (GPI1_INPUT);
	lds R24,_gpi
	andi R24,1
	sts _gpi1_status,R24
	.dbline 70
; 	gpi2_status = (GPI2_INPUT);
	lds R24,_gpi
	andi R24,2
	sts _gpi2_status,R24
	.dbline 72
; 	
; 	if (gpi1_status != pgpi1_status){
	lds R2,_pgpi1_status
	lds R3,_gpi1_status
	cp R3,R2
	breq L5
X0:
	.dbline 72
	.dbline 73
; 	 	pgpi1_status = gpi1_status;
	mov R2,R3
	sts _pgpi1_status,R2
	.dbline 74
; 	 	if ((GPI1_INPUT) == 0){
	lds R2,_gpi
	sbrc R2,0
	rjmp L7
X1:
	.dbline 74
	.dbline 75
; 		   if (gpi1_pressed == NO){
	lds R2,_gpi1_pressed
	tst R2
	brne L9
X2:
	.dbline 75
	.dbline 76
; 		   	  if (gpo1_active == YES){
	lds R24,_gpo1_active
	cpi R24,1
	brne L11
X3:
	.dbline 76
	.dbline 77
; 		   	  	 gpo1_active = NO;
	clr R2
	sts _gpo1_active,R2
	.dbline 78
; 				 }
	xjmp L12
L11:
	.dbline 79
; 		      else{
	.dbline 80
; 		   	  	  gpo1_active = YES;
	ldi R24,1
	sts _gpo1_active,R24
	.dbline 81
; 				  }
L12:
	.dbline 82
; 		   	  }
L9:
	.dbline 83
; 		   gpi1_pressed = YES;
	ldi R24,1
	sts _gpi1_pressed,R24
	.dbline 84
; 		   }
	xjmp L8
L7:
	.dbline 85
; 	    else{
	.dbline 86
; 	 	   if (gpi1_pressed == YES)
	lds R24,_gpi1_pressed
	cpi R24,1
	brne L13
X4:
	.dbline 87
; 		   	  gpi1_release = YES;
	ldi R24,1
	sts _gpi1_release,R24
L13:
	.dbline 88
; 		   }
L8:
	.dbline 89
; 		} 
L5:
	.dbline 92
; 		
; 		
; 	 if (gpi2_status != pgpi2_status){
	lds R2,_pgpi2_status
	lds R3,_gpi2_status
	cp R3,R2
	breq L15
X5:
	.dbline 92
	.dbline 93
; 	 	pgpi2_status = gpi2_status;
	mov R2,R3
	sts _pgpi2_status,R2
	.dbline 94
; 	 	if ((GPI2_INPUT) == 0){
	lds R2,_gpi
	sbrc R2,1
	rjmp L17
X6:
	.dbline 94
	.dbline 95
; 		   if (gpi2_pressed == NO){
	lds R2,_gpi2_pressed
	tst R2
	brne L19
X7:
	.dbline 95
	.dbline 96
; 		   	  if (gpo2_active == YES){
	lds R24,_gpo2_active
	cpi R24,1
	brne L21
X8:
	.dbline 96
	.dbline 97
; 		   	  	 gpo2_active = NO;
	clr R2
	sts _gpo2_active,R2
	.dbline 98
; 				 }
	xjmp L22
L21:
	.dbline 99
; 		      else{
	.dbline 100
; 		   	  	  gpo2_active = YES;
	ldi R24,1
	sts _gpo2_active,R24
	.dbline 101
; 				  }
L22:
	.dbline 102
; 		   	  }
L19:
	.dbline 103
; 		   gpi2_pressed = YES;
	ldi R24,1
	sts _gpi2_pressed,R24
	.dbline 105
; 		   //GPI2_TALLEY_ON;
; 		   }
	xjmp L18
L17:
	.dbline 106
; 	    else{
	.dbline 108
; 	 	   //gpi2_active = NO;
; 		   if (gpi2_pressed == YES)
	lds R24,_gpi2_pressed
	cpi R24,1
	brne L23
X9:
	.dbline 109
; 		   	  gpi2_release = YES;
	ldi R24,1
	sts _gpi2_release,R24
L23:
	.dbline 111
; 		   //GPI2_TALLEY_OFF;
; 		   }
L18:
	.dbline 112
; 		}
L15:
	.dbline -2
L4:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e DEBOUNCE_GPI1 _DEBOUNCE_GPI1 fV
	.even
_DEBOUNCE_GPI1::
	.dbline -1
	.dbline 116
; }
; /**************************************************************/
; void DEBOUNCE_GPI1(void)
; {
	.dbline 117
;  if (gpi1_release == YES){
	lds R24,_gpi1_release
	cpi R24,1
	brne L26
X10:
	.dbline 117
	.dbline 118
;  	if (gpi1_counter < SWITCH2_DEBOUNCE)
	lds R24,_gpi1_counter
	cpi R24,100
	brsh L28
X11:
	.dbline 119
; 	   gpi1_counter++;
	subi R24,255    ; addi 1
	sts _gpi1_counter,R24
	xjmp L29
L28:
	.dbline 120
; 	else{
	.dbline 121
; 		gpi1_counter = 0;
	clr R2
	sts _gpi1_counter,R2
	.dbline 122
; 		gpi1_release = NO;
	sts _gpi1_release,R2
	.dbline 123
; 		gpi1_pressed = NO;
	sts _gpi1_pressed,R2
	.dbline 124
; 		}
L29:
	.dbline 125
; 	}
L26:
	.dbline -2
L25:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e DEBOUNCE_GPI2 _DEBOUNCE_GPI2 fV
	.even
_DEBOUNCE_GPI2::
	.dbline -1
	.dbline 129
; }
; /**************************************************************/
; void DEBOUNCE_GPI2(void)
; {
	.dbline 130
;  if (gpi2_release == YES){
	lds R24,_gpi2_release
	cpi R24,1
	brne L31
X12:
	.dbline 130
	.dbline 131
;  	if (gpi2_counter < SWITCH2_DEBOUNCE)
	lds R24,_gpi2_counter
	cpi R24,100
	brsh L33
X13:
	.dbline 132
; 	   gpi2_counter++;
	subi R24,255    ; addi 1
	sts _gpi2_counter,R24
	xjmp L34
L33:
	.dbline 133
; 	else{
	.dbline 134
; 		gpi2_counter = 0;
	clr R2
	sts _gpi2_counter,R2
	.dbline 135
; 		gpi2_release = NO;
	sts _gpi2_release,R2
	.dbline 136
; 		gpi2_pressed = NO;
	sts _gpi2_pressed,R2
	.dbline 137
; 		}
L34:
	.dbline 138
; 	}
L31:
	.dbline -2
L30:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e READ_DIP_SWITCHES _READ_DIP_SWITCHES fV
	.even
_READ_DIP_SWITCHES::
	.dbline -1
	.dbline 146
; }
; #endif
; 
; /********************************************************/
; void READ_DIP_SWITCHES(void)
; //Because Dashboard can override these settings only acknowledge
; //a state change in jumpers.
; {
	.dbline 147
;  dip_switches = DIP_SWITCHES_PIN;
	in R2,0x0
	sts _dip_switches,R2
	.dbline -2
L35:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e PROCESS_DIP_SWITCHES _PROCESS_DIP_SWITCHES fV
	.even
_PROCESS_DIP_SWITCHES::
	.dbline -1
	.dbline 153
; }
; 
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void PROCESS_DIP_SWITCHES(void)
; {
	.dbline 154
;  if (dip_switch_enabled){
	lds R2,_dip_switch_enabled
	tst R2
	breq L37
X14:
	.dbline 154
	.dbline 156
;    
;    dip_switches = INVERT_DATA(dip_switches);
	lds R16,_dip_switches
	xcall _INVERT_DATA
	sts _dip_switches,R16
	.dbline 158
; #ifdef M6205C   
;    if ((dip_switches & BIT0) == 0)
	sbrc R16,0
	rjmp L39
X15:
	.dbline 159
;    	  max_programs = 4;
	ldi R24,4
	sts _max_programs,R24
	xjmp L40
L39:
	.dbline 161
;    else
;    	  max_programs = 8;
	ldi R24,8
	sts _max_programs,R24
L40:
	.dbline 189
; #endif
; #ifdef M6205CE   
;    audio_groups_enabled = 0;
;    if ((dip_switches & BIT1) != 0)
;    	  audio_groups_enabled += 1;
;    if ((dip_switches & BIT0) != 0)
;    	  audio_groups_enabled += 2;
;    if (audio_groups_enabled > 4)
;    	  audio_groups_enabled = 4;
; 	 		
;    if ((dip_switches & BIT5) == 0)
;    	  dialnorm_settings = NO;
;    else
;    	  dialnorm_settings = YES;
;   		
;    if ((dip_switches & BIT4) == 0)
;    	  pcm_delay = NO;
;    else
;    	  pcm_delay = YES;
;    
;    if ((dip_switches & BIT3) == 0)
;    	  hd_audio_clock = NO;
;    else
;    	  hd_audio_clock = YES;
;   
; #endif
; 	  
;    }  
L37:
	.dbline -2
L36:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e SD_RESET _SD_RESET fV
	.even
_SD_RESET::
	.dbline -1
	.dbline 193
; }
; /*****************************************************************************/
; void SD_RESET(void)
; {
	.dbline 194
;  if (smpte){
	lds R2,_smpte
	tst R2
	breq L42
X16:
	.dbline 194
	.dbline 195
;    if ((reset_enable == YES) && (reset_counter != 0)){
	lds R24,_reset_enable
	cpi R24,1
	brne L44
X17:
	lds R2,_reset_counter
	lds R3,_reset_counter+1
	tst R2
	brne X18
	tst R3
	breq L44
X18:
	.dbline 195
	.dbline 196
;    	  reset_counter--;
	movw R24,R2
	sbiw R24,1
	sts _reset_counter+1,R25
	sts _reset_counter,R24
	.dbline 197
; 	  sd_audio_stable_counter = SD_AUDIO_STABLE_COUNTER_CONSTANT;
	ldi R24,35
	sts _sd_audio_stable_counter,R24
	.dbline 199
; 	  //SHARC_RESET(100);
; 	  SD_RESET_ACTIVE;
	cbi 0x8,3
	.dbline 200
; 	  if (sd_reset_only == NO)
	lds R2,_sd_reset_only
	tst R2
	brne L46
X19:
	.dbline 201
; 	  	 (SHARC_RESET_PORT) &= ~(sharc_reset);	  // reset the SHARC
	cbi 0x5,3
L46:
	.dbline 202
; 	  sd_reset_only = NO;
	clr R2
	sts _sd_reset_only,R2
	.dbline 203
; 	  }
	xjmp L43
L44:
	.dbline 204
;    else{
	.dbline 205
;       if (reset_enable == YES){
	lds R24,_reset_enable
	cpi R24,1
	brne L48
X20:
	.dbline 205
	.dbline 207
; 		#ifdef CAT552_MAP_ERROR_ENABLED
;  		dolby_error_check_complete = NO;
	clr R2
	sts _dolby_error_check_complete,R2
	.dbline 209
; 		#endif
;   		}
L48:
	.dbline 211
; 	  
; 	  (SHARC_RESET_PORT) |= (sharc_reset);		  // take the SHARC out of reset
	sbi 0x5,3
	.dbline 212
;    	  SD_RESET_INACTIVE;
	sbi 0x8,3
	.dbline 214
; 	  //wait(100);
; 	  reset_enable = NO;
	clr R2
	sts _reset_enable,R2
	.dbline 215
; 	  reset_counter = RESET_VECTOR_CONSTANT;
	ldi R24,2
	ldi R25,0
	sts _reset_counter+1,R25
	sts _reset_counter,R24
	.dbline 216
; 	  }
	.dbline 217
;    }
	xjmp L43
L42:
	.dbline 218
;  else{
	.dbline 219
;    	reset_counter = RESET_VECTOR_CONSTANT;
	ldi R24,2
	ldi R25,0
	sts _reset_counter+1,R25
	sts _reset_counter,R24
	.dbline 220
; 	}
L43:
	.dbline -2
L41:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e VOLUME_Table _VOLUME_Table fc
;         result -> R20
;           data -> R10,R11
; least_significant -> R22
; most_significant -> R12
	.even
_VOLUME_Table::
	xcall push_xgsetF03C
	mov R22,R18
	mov R12,R16
	.dbline -1
	.dbline 224
; }					
; /******************************************************************/
; unsigned char VOLUME_Table(unsigned char most_significant, unsigned char least_significant)
; {
	.dbline 225
;  unsigned char result=0;
	clr R20
	.dbline 226
;  unsigned int data=0;
	.dbline 228
;  
;  data = most_significant << 8;
	mov R10,R12
	clr R11
	mov R11,R10
	clr R10
	.dbline 229
;  data = data | least_significant;
	mov R2,R22
	clr R3
	or R10,R2
	or R11,R3
	.dbline 231
;  
;  if (most_significant == 0xFF){
	mov R24,R12
	cpi R24,255
	brne L51
X21:
	.dbline 231
	.dbline 232
;  	data = INVERT_DATA(data);
	mov R16,R10
	xcall _INVERT_DATA
	mov R10,R16
	clr R11
	.dbline 233
; 	data++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 234
; 	result = 60 - data;
	ldi R20,60
	sub R20,R24
	sbc R21,R25
	.dbline 235
; 	}
	xjmp L52
L51:
	.dbline 236
;  else if (least_significant == 0)
	tst R22
	brne L53
X22:
	.dbline 237
;  	result = 60;
	ldi R20,60
	xjmp L54
L53:
	.dbline 239
;  else //if (data > 0)
;     result = least_significant + 60;
	mov R20,R22
	subi R20,196    ; addi 60
L54:
L52:
	.dbline 241
; 
;  return result;
	mov R16,R20
	.dbline -2
L50:
	.dbline 0 ; func end
	xjmp pop_xgsetF03C
	.dbsym r result 20 c
	.dbsym r data 10 i
	.dbsym r least_significant 22 c
	.dbsym r most_significant 12 c
	.dbend
	.dbfunc e ALTERA_ALIGNMENT_CHECK _ALTERA_ALIGNMENT_CHECK fc
;              i -> R16
	.even
_ALTERA_ALIGNMENT_CHECK::
	.dbline -1
	.dbline 249
; }	 
; /*********************************************************************/
; // data = the current status of the REGISTER that contains the ALIGNMENT DATA
; // returns the 1 if data is correct, 0 if incorrect
; // e.g. ERROR=ALIGNMENT_CHECK();
; 
; unsigned char ALTERA_ALIGNMENT_CHECK(void)
; {
	.dbline 250
;  unsigned char i = 0;
	clr R16
	.dbline 252
;  
;  if ((ALTERA_BUFFER_in[0] == ALIGNED_DATA0) && (ALTERA_BUFFER_in[1] == ALIGNED_DATA1) && (ALTERA_BUFFER_in[2] == ALIGNED_DATA2) && (ALTERA_BUFFER_in[3] == ALIGNED_DATA3)){
	lds R24,_ALTERA_BUFFER_in
	cpi R24,83
	brne L56
X23:
	lds R24,_ALTERA_BUFFER_in+1
	cpi R24,89
	brne L56
X24:
	lds R24,_ALTERA_BUFFER_in+2
	cpi R24,78
	brne L56
X25:
	lds R24,_ALTERA_BUFFER_in+3
	cpi R24,67
	brne L56
X26:
	.dbline 252
	.dbline 254
;  //if ((ALTERA_BUFFER_in[28] & (BIT7|BIT6)) == (BIT7|BIT6)){
;  	i = 0;
	.dbline 255
; 	error_checker = 0;
	clr R2
	clr R3
	sts _error_checker+1,R3
	sts _error_checker,R2
	.dbline 256
; 	error_counter_constant = ERROR_COUNTER1;
	ldi R24,4000
	ldi R25,15
	sts _error_counter_constant+1,R25
	sts _error_counter_constant,R24
	.dbline 257
; 	data_sync_verified = YES;
	ldi R24,1
	sts _data_sync_verified,R24
	.dbline 258
; 	} 	 				 
	xjmp L57
L56:
	.dbline 259
;  else if (error_checker <= error_counter_constant)
	lds R2,_error_counter_constant
	lds R3,_error_counter_constant+1
	lds R4,_error_checker
	lds R5,_error_checker+1
	cp R2,R4
	cpc R3,R5
	brlo L61
X27:
	.dbline 260
;  	error_checker++;
	movw R24,R4
	adiw R24,1
	sts _error_checker+1,R25
	sts _error_checker,R24
	xjmp L62
L61:
	.dbline 261
;  else{
	.dbline 262
;  	i = 1;					 // an error has occurred
	ldi R16,1
	.dbline 263
; 	error_checker = 0;
	clr R2
	clr R3
	sts _error_checker+1,R3
	sts _error_checker,R2
	.dbline 264
; 	error_counter_constant = ERROR_COUNTER1;
	ldi R24,4000
	ldi R25,15
	sts _error_counter_constant+1,R25
	sts _error_counter_constant,R24
	.dbline 265
; 	data_sync_verified = NO;
	sts _data_sync_verified,R2
	.dbline 266
; 	}
L62:
L57:
	.dbline 269
; 	
; 	
;  return i;
	.dbline -2
L55:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\working\M6205A.c
_gpi2_counter::
	.blkb 1
	.dbsym e gpi2_counter _gpi2_counter c
_gpi1_counter::
	.blkb 1
	.dbsym e gpi1_counter _gpi1_counter c
_gpo2_active::
	.blkb 1
	.dbsym e gpo2_active _gpo2_active c
_gpo1_active::
	.blkb 1
	.dbsym e gpo1_active _gpo1_active c
_gpi2_release::
	.blkb 1
	.dbsym e gpi2_release _gpi2_release c
_gpi2_pressed::
	.blkb 1
	.dbsym e gpi2_pressed _gpi2_pressed c
_gpi1_release::
	.blkb 1
	.dbsym e gpi1_release _gpi1_release c
_gpi1_pressed::
	.blkb 1
	.dbsym e gpi1_pressed _gpi1_pressed c
_pgpi2_status::
	.blkb 1
	.dbsym e pgpi2_status _pgpi2_status c
_pgpi1_status::
	.blkb 1
	.dbsym e pgpi1_status _pgpi1_status c
_gpi2_status::
	.blkb 1
	.dbsym e gpi2_status _gpi2_status c
_gpi1_status::
	.blkb 1
	.dbsym e gpi1_status _gpi1_status c
_sd_audio_stable::
	.blkb 1
	.dbsym e sd_audio_stable _sd_audio_stable c
_dip_switches::
	.blkb 1
	.dbsym e dip_switches _dip_switches c
_reset_counter::
	.blkb 2
	.dbsym e reset_counter _reset_counter i
_pgpi::
	.blkb 1
	.dbsym e pgpi _pgpi c
; }
