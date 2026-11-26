	.module M6205A.c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\M6205C700\ATMEL\V101-N~1\M6205A.c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\M6205C700\ATMEL\V101-N~1\M6205A.c
_reset_enable::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\M6205C700\ATMEL\V101-N~1\M6205A.c
	.dbsym e reset_enable _reset_enable c
_error_checker::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\M6205C700\ATMEL\V101-N~1\M6205A.c
	.dbsym e error_checker _error_checker i
_error_counter_constant::
	.blkb 2
	.area idata
	.word 1000
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\M6205C700\ATMEL\V101-N~1\M6205A.c
	.dbsym e error_counter_constant _error_counter_constant i
_error0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\M6205C700\ATMEL\V101-N~1\M6205A.c
	.dbsym e error0 _error0 c
_sd_reset_only::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\M6205C700\ATMEL\V101-N~1\M6205A.c
	.dbsym e sd_reset_only _sd_reset_only c
_dip_switch_enabled::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\M6205C700\ATMEL\V101-N~1\M6205A.c
	.dbsym e dip_switch_enabled _dip_switch_enabled c
_sd_audio_stable_counter::
	.blkb 1
	.area idata
	.byte 35
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\M6205C700\ATMEL\V101-N~1\M6205A.c
	.dbsym e sd_audio_stable_counter _sd_audio_stable_counter c
_audio_groups_enabled::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\M6205C700\ATMEL\V101-N~1\M6205A.c
	.dbsym e audio_groups_enabled _audio_groups_enabled c
_sdi_no_lock_occurred::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\M6205C700\ATMEL\V101-N~1\M6205A.c
	.dbsym e sdi_no_lock_occurred _sdi_no_lock_occurred c
_board_revision::
	.blkb 1
	.area idata
	.byte 32
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\M6205C700\ATMEL\V101-N~1\M6205A.c
	.dbsym e board_revision _board_revision c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\M6205C700\ATMEL\V101-N~1\M6205A.c
	.dbfunc e READ_DIP_SWITCHES _READ_DIP_SWITCHES fV
	.even
_READ_DIP_SWITCHES::
	.dbline -1
	.dbline 140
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
; #define ERROR_COUNTER1				1000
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
; unsigned char sdi_no_lock_occurred = YES;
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
; #define GPI1_INPUT		  gpi & BIT1
; #define GPI2_INPUT  	  gpi & BIT0
; #define SWITCH2_DEBOUNCE  1000
; 
; void READ_GPI(void);
; void DEBOUNCE_GPI1(void);
; void DEBOUNCE_GPI2(void);
; #ifdef GPI_ENABLED
; unsigned char gpi=0;
; unsigned char pgpi;
; 
; unsigned char gpi1_status, gpi2_status;
; unsigned char pgpi1_status = 0xFF, pgpi2_status = 0xFF;
; unsigned char gpi1_pressed, gpi1_release;
; unsigned char gpi2_pressed, gpi2_release;
; unsigned char gpo1_active, gpo2_active;
; unsigned char pgpo1_active = 0xFF, pgpo2_active = 0xFF;
; unsigned int gpi1_counter, gpi2_counter;
; 
; /**************************************************************/
; void READ_GPI(void)
; {
; 	gpi1_status = (GPI1_INPUT);
; 	gpi2_status = (GPI2_INPUT);
; 	
; 	if (gpi1_status != pgpi1_status){
; 	 	pgpi1_status = gpi1_status;
; 	 	if ((GPI1_INPUT) == 0){
; 		   if (gpi1_pressed == NO)
; 	   	  	  gpo1_active = YES;
; 		   gpi1_pressed = YES;
; 		   gpi1_counter = 0;
; 		   gpi1_release = NO;
; 		   }
; 	    else{
; 	 	   if (gpi1_pressed == YES)
; 		   	  gpi1_release = YES;
; 		   gpi1_pressed = NO;
; 		   }
; 		} 
; 		
; 		
; 	 if (gpi2_status != pgpi2_status){
; 	 	pgpi2_status = gpi2_status;
; 	 	if ((GPI2_INPUT) == 0){
; 		   if (gpi2_pressed == NO)
; 	   	  	  gpo2_active = YES;
; 		   gpi2_pressed = YES;
; 		   gpi2_counter = 0;
; 		   gpi2_release = NO;
; 		   }
; 	    else{
; 		   if (gpi2_pressed == YES)
; 		   	  gpi2_release = YES;
; 		   gpi2_pressed = NO;
; 		   }
; 		}
; }
; /**************************************************************/
; void DEBOUNCE_GPI1(void)
; {
;  if (gpi1_release == YES){
;  	if (gpi1_counter < SWITCH2_DEBOUNCE)
; 	   gpi1_counter++;
; 	else{
; 		gpi1_counter = 0;
; 		gpi1_release = NO;
; 		gpi1_pressed = NO;
; 		gpo1_active = NO;
; 		}
; 	}
; }
; /**************************************************************/
; void DEBOUNCE_GPI2(void)
; {
;  if (gpi2_release == YES){
;  	if (gpi2_counter < SWITCH2_DEBOUNCE)
; 	   gpi2_counter++;
; 	else{
; 		gpi2_counter = 0;
; 		gpi2_release = NO;
; 		gpi2_pressed = NO;
; 		gpo2_active = NO;
; 		}
; 	}
; }
; #endif
; /********************************************************/
; void READ_DIP_SWITCHES(void)
; //Because Dashboard can override these settings only acknowledge
; //a state change in jumpers.
; {
	.dbline 141
;  dip_switches = DIP_SWITCHES_PIN;
	in R2,0x0
	sts _dip_switches,R2
	.dbline -2
L4:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e PROCESS_DIP_SWITCHES _PROCESS_DIP_SWITCHES fV
	.even
_PROCESS_DIP_SWITCHES::
	.dbline -1
	.dbline 147
; }
; 
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void PROCESS_DIP_SWITCHES(void)
; {
	.dbline 150
; // if (dip_switch_enabled){
;    
;    dip_switches = INVERT_DATA(dip_switches);
	lds R16,_dip_switches
	xcall _INVERT_DATA
	sts _dip_switches,R16
	.dbline 153
; //#ifdef M6205C   
; //   if ((dip_switches & BIT0) == 0)
;    	  max_programs = 4;
	ldi R24,4
	sts _max_programs,R24
	.dbline 158
; //   else
; //   	  max_programs = 8;
; //#endif
; /*#ifdef M6205CE */  
;    audio_groups_enabled = 0;
	clr R2
	sts _audio_groups_enabled,R2
	.dbline 159
;    if ((dip_switches & BIT1) != 0)
	sbrs R16,1
	rjmp L6
X0:
	.dbline 160
;    	  audio_groups_enabled += 1;
	mov R24,R2
	subi R24,255    ; addi 1
	sts _audio_groups_enabled,R24
L6:
	.dbline 161
;    if ((dip_switches & BIT0) != 0)
	lds R2,_dip_switches
	sbrs R2,0
	rjmp L8
X1:
	.dbline 162
;    	  audio_groups_enabled += 2;
	lds R24,_audio_groups_enabled
	subi R24,254    ; addi 2
	sts _audio_groups_enabled,R24
L8:
	.dbline 163
;    if (audio_groups_enabled > 4)
	ldi R24,4
	lds R2,_audio_groups_enabled
	cp R24,R2
	brsh L10
X2:
	.dbline 164
;    	  audio_groups_enabled = 4;
	sts _audio_groups_enabled,R24
L10:
	.dbline 166
; 	 		
;    if ((dip_switches & BIT5) == 0)
	lds R2,_dip_switches
	sbrc R2,5
	rjmp L12
X3:
	.dbline 167
;    	  dialnorm_settings = NO;
	clr R2
	sts _dialnorm_settings,R2
	xjmp L13
L12:
	.dbline 169
;    else
;    	  dialnorm_settings = YES;
	ldi R24,1
	sts _dialnorm_settings,R24
L13:
	.dbline 171
;   		
;    if ((dip_switches & BIT4) == 0)
	lds R2,_dip_switches
	sbrc R2,4
	rjmp L14
X4:
	.dbline 172
;    	  pcm_delay = NO;
	clr R2
	sts _pcm_delay,R2
	xjmp L15
L14:
	.dbline 174
;    else
;    	  pcm_delay = YES;
	ldi R24,1
	sts _pcm_delay,R24
L15:
	.dbline 176
;    
;    if ((dip_switches & BIT2) != 0)
	lds R2,_dip_switches
	sbrs R2,2
	rjmp L16
X5:
	.dbline 177
; 	aes1_src_bypass = NO;
	clr R2
	sts _aes1_src_bypass,R2
	xjmp L17
L16:
	.dbline 179
;    else
; 	aes1_src_bypass = YES;
	ldi R24,1
	sts _aes1_src_bypass,R24
L17:
	.dbline 181
; 		
; 	if ((dip_switches & BIT3) != 0)
	lds R2,_dip_switches
	sbrs R2,3
	rjmp L18
X6:
	.dbline 182
;       aes2_src_bypass = NO;
	clr R2
	sts _aes2_src_bypass,R2
	xjmp L19
L18:
	.dbline 184
; 	else
; 	   aes2_src_bypass = YES;
	ldi R24,1
	sts _aes2_src_bypass,R24
L19:
	.dbline -2
L5:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e SD_RESET _SD_RESET fV
	.even
_SD_RESET::
	.dbline -1
	.dbline 192
;   
; //#endif
; 	  
; //   }  
; }
; /*****************************************************************************/
; void SD_RESET(void)
; {
	.dbline 193
;  if (smpte){
	lds R2,_smpte
	tst R2
	breq L21
X7:
	.dbline 193
	.dbline 194
;    if ((reset_enable == YES) && (reset_counter != 0)){
	lds R24,_reset_enable
	cpi R24,1
	brne L23
X8:
	lds R2,_reset_counter
	lds R3,_reset_counter+1
	tst R2
	brne X9
	tst R3
	breq L23
X9:
	.dbline 194
	.dbline 195
;    	  reset_counter--;
	movw R24,R2
	sbiw R24,1
	sts _reset_counter+1,R25
	sts _reset_counter,R24
	.dbline 196
; 	  sd_audio_stable_counter = SD_AUDIO_STABLE_COUNTER_CONSTANT;
	ldi R24,35
	sts _sd_audio_stable_counter,R24
	.dbline 198
; 	  //SHARC_RESET(100);
; 	  SD_RESET_ACTIVE;
	cbi 0x8,3
	.dbline 199
; 	  if (sd_reset_only == NO)
	lds R2,_sd_reset_only
	tst R2
	brne L25
X10:
	.dbline 200
; 	  	 (SHARC_RESET_PORT) &= ~(sharc_reset);	  // reset the SHARC
	cbi 0x5,3
L25:
	.dbline 201
; 	  sd_reset_only = NO;
	clr R2
	sts _sd_reset_only,R2
	.dbline 202
; 	  }
	xjmp L22
L23:
	.dbline 203
;    else{
	.dbline 204
;       if (reset_enable == YES){
	lds R24,_reset_enable
	cpi R24,1
	brne L27
X11:
	.dbline 204
	.dbline 209
; 		#ifdef CAT552_MAP_ERROR_ENABLED
;  		dolby_error_check_complete = NO;
; 		#endif
; 		//NOP();
;   		}
L27:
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
	xjmp L22
L21:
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
L22:
	.dbline -2
L20:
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
	brne L30
X12:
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
	xjmp L31
L30:
	.dbline 236
;  else if (least_significant == 0)
	tst R22
	brne L32
X13:
	.dbline 237
;  	result = 60;
	ldi R20,60
	xjmp L33
L32:
	.dbline 239
;  else //if (data > 0)
;     result = least_significant + 60;
	mov R20,R22
	subi R20,196    ; addi 60
L33:
L31:
	.dbline 241
; 
;  return result;
	mov R16,R20
	.dbline -2
L29:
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
	brne L35
X14:
	lds R24,_ALTERA_BUFFER_in+1
	cpi R24,89
	brne L35
X15:
	lds R24,_ALTERA_BUFFER_in+2
	cpi R24,78
	brne L35
X16:
	lds R24,_ALTERA_BUFFER_in+3
	cpi R24,67
	brne L35
X17:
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
	ldi R24,1000
	ldi R25,3
	sts _error_counter_constant+1,R25
	sts _error_counter_constant,R24
	.dbline 257
; 	data_sync_verified = YES;
	ldi R24,1
	sts _data_sync_verified,R24
	.dbline 258
; 	} 	 				 
	xjmp L36
L35:
	.dbline 259
;  else if (error_checker <= error_counter_constant)
	lds R2,_error_counter_constant
	lds R3,_error_counter_constant+1
	lds R4,_error_checker
	lds R5,_error_checker+1
	cp R2,R4
	cpc R3,R5
	brlo L40
X18:
	.dbline 260
;  	error_checker++;
	movw R24,R4
	adiw R24,1
	sts _error_checker+1,R25
	sts _error_checker,R24
	xjmp L41
L40:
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
	ldi R24,1000
	ldi R25,3
	sts _error_counter_constant+1,R25
	sts _error_counter_constant,R24
	.dbline 265
; 	data_sync_verified = NO;
	sts _data_sync_verified,R2
	.dbline 266
; 	}
L41:
L36:
	.dbline 269
; 	
; 	
;  return i;
	.dbline -2
L34:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbend
	.dbfunc e SHIFT_OUT _SHIFT_OUT fV
;              i -> R20
;       data_out -> R16
	.even
_SHIFT_OUT::
	st -y,R20
	.dbline -1
	.dbline 276
; }
; 
; void SHIFT_OUT(unsigned char data_out);
; 
; /********************************************************************/
; void SHIFT_OUT(unsigned char data_out)
; {
	.dbline 279
;  unsigned char i;
;  
;  SHIFT_STROBE_LOW;
	cbi 0xe,7
	.dbline 280
;  SHIFT_CLOCK_LOW;		  	  	  // have clock low
	cbi 0xe,5
	.dbline 282
;  
;  for (i=0;i<BIT_COUNTER;i++) 	  			  //BIT COUNTER = 8
	clr R20
	xjmp L46
L43:
	.dbline 283
;  {
	.dbline 284
;   if ((data_out & BIT7) == 0)
	sbrc R16,7
	rjmp L47
X19:
	.dbline 285
;   	 SHIFT_DATA_WRITE_LOW;		   	      // send 0 for data
	cbi 0xe,6
	xjmp L48
L47:
	.dbline 287
;   else
;   	 SHIFT_DATA_WRITE_HIGH;			  // send 1 for data
	sbi 0xe,6
L48:
	.dbline 289
;   
;   data_out = data_out << 1;	 	  // left shift 1 place
	lsl R16
	.dbline 291
; 
;   SHIFT_CLOCK_HIGH;
	sbi 0xe,5
	.dbline 292
;   SHIFT_CLOCK_LOW;
	cbi 0xe,5
	.dbline 293
;   }
L44:
	.dbline 282
	inc R20
L46:
	.dbline 282
	cpi R20,8
	brlo L43
X20:
	.dbline 295
;   
;   SHIFT_STROBE_HIGH;
	sbi 0xe,7
	.dbline -2
L42:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r i 20 c
	.dbsym r data_out 16 c
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\M6205C700\ATMEL\V101-N~1\M6205A.c
_sd_audio_stable::
	.blkb 1
	.dbsym e sd_audio_stable _sd_audio_stable c
_dip_switches::
	.blkb 1
	.dbsym e dip_switches _dip_switches c
_reset_counter::
	.blkb 2
	.dbsym e reset_counter _reset_counter i
; }
