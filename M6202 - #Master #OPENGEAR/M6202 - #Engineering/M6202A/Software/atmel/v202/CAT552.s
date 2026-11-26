	.module CAT552.c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\CAT552.c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\CAT552.c
_Dolby_decoder_functioning::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\CAT552.c
	.dbsym e Dolby_decoder_functioning _Dolby_decoder_functioning c
_Dolby_card_status::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\CAT552.c
	.dbsym e Dolby_card_status _Dolby_card_status c
_pDolby_card_status::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\CAT552.c
	.dbsym e pDolby_card_status _pDolby_card_status c
_dolby_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\CAT552.c
	.dbsym e dolby_counter _dolby_counter i
_pDolby_decoder_functioning::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\CAT552.c
	.dbsym e pDolby_decoder_functioning _pDolby_decoder_functioning c
_cat_error_counter::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\CAT552.c
	.dbsym e cat_error_counter _cat_error_counter c
_cat552_map_error_flag::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\CAT552.c
	.dbsym e cat552_map_error_flag _cat552_map_error_flag c
_cat552_error_flag::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\CAT552.c
	.dbsym e cat552_error_flag _cat552_error_flag c
_Dolby_card_stable::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\CAT552.c
	.dbsym e Dolby_card_stable _Dolby_card_stable c
_dolby_audio_cat_error::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\CAT552.c
	.dbsym e dolby_audio_cat_error _dolby_audio_cat_error c
_dolby_audio_cat_error_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\CAT552.c
	.dbsym e dolby_audio_cat_error_counter _dolby_audio_cat_error_counter i
_dolby_error_check_complete::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\CAT552.c
	.dbsym e dolby_error_check_complete _dolby_error_check_complete c
_dolby_audio_cat_not_error_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\CAT552.c
	.dbsym e dolby_audio_cat_not_error_counter _dolby_audio_cat_not_error_counter i
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\CAT552.c
	.dbfunc e init_CAT552 _init_CAT552 fV
	.even
_init_CAT552::
	.dbline -1
	.dbline 38
; #include "common.h"
; 
; //unsigned char reset_552 = 0xFF;
; unsigned char Dolby_decoder_functioning = NO;
; unsigned char Dolby_card_status = NO, pDolby_card_status = 0xFF;
; unsigned int dolby_counter = 0;
; unsigned char pDolby_decoder_functioning = 0xFF;
; unsigned char cat_error_counter = 0;
; unsigned char cat552_map_error_flag = 0;
; unsigned char cat552_error_flag = 0;
; unsigned char Dolby_card_installed, pDolby_card_installed;
; 
; //unsigned char dialnorm_enable = NO, pdialnorm_enable = 0xFF;
; //unsigned char dialnorm_settings = 0xFF;
; //unsigned char prologic_disable = YES;
; unsigned char Dolby_card_stable = NO;
; 
; //unsigned char dolby_read = NO;
; //unsigned char dolby_changed = NO;
; //unsigned int  dolby_change_counter = 0;
; 
; unsigned char dolby_audio_cat_error = NO;
; unsigned int dolby_audio_cat_error_counter = 0;
; unsigned char dolby_error_check_complete = NO;
; unsigned int dolby_audio_cat_not_error_counter = 0;
; 
; void RESET_DOLBY(void);
; void DOLBY_DECODER_STATUS(void);
; void DOLBY_DECODER_STABILITY(void);
; void init_DOLBY(void);
; void DOLBY_CAT552_AUDIO_ERROR_CHECK(void);
; 
; void init_CAT552(void);
; void CAT552_RESET(unsigned int delay);
; 
; /******************************************************************/
; void init_CAT552(void)
; {
	.dbline 39
;  (CAT552_RESET_PORT) |= (cat552_reset_pin);		 // take the CAT552 out of reset
	lds R24,_dolby_upper
	ori R24,128
	sts _dolby_upper,R24
	.dbline 40
;  ALTERA_write();
	xcall _ALTERA_write
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e CAT552_RESET _CAT552_RESET fV
;          delay -> R10,R11
	.even
_CAT552_RESET::
	st -y,R10
	st -y,R11
	movw R10,R16
	.dbline -1
	.dbline 44
; }
; /*****************************************************************/
; void CAT552_RESET(unsigned int delay)
; {
	.dbline 45
;  (CAT552_RESET_PORT) &= ~(cat552_reset_pin);	  // reset the CAT552
	lds R24,_dolby_upper
	andi R24,127
	sts _dolby_upper,R24
	.dbline 46
;  ALTERA_write();
	xcall _ALTERA_write
	.dbline 47
;  wait(delay);
	movw R16,R10
	xcall _wait
	.dbline 48
;  (CAT552_RESET_PORT) |= (cat552_reset_pin);		  // take the CAT552 out of reset
	lds R24,_dolby_upper
	ori R24,128
	sts _dolby_upper,R24
	.dbline 49
;  ALTERA_write();
	xcall _ALTERA_write
	.dbline -2
L2:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r delay 10 i
	.dbend
	.dbfunc e RESET_DOLBY _RESET_DOLBY fV
	.even
_RESET_DOLBY::
	.dbline -1
	.dbline 63
; }
; /*****************************************************************/
; 
; 
; /******************************************
; void init_DOLBY(void)
; {
; 
;  timer3_init();
; }
;  
; /******************************************/
; void RESET_DOLBY(void)
; {
	.dbline 64
;  if (Dolby_card_status == ERROR){ 
	lds R2,_Dolby_card_status
	tst R2
	brne L4
X0:
	.dbline 64
	.dbline 65
;     if (dolby_counter <= (DOLBY_ERROR_COUNTER))  //increment counter, the value that is important is that it is greater than LOCK_COUNTER
	ldi R24,5000
	ldi R25,19
	lds R2,_dolby_counter
	lds R3,_dolby_counter+1
	cp R24,R2
	cpc R25,R3
	brlo L6
X1:
	.dbline 66
; 	   dolby_counter++;			  // increment counter
	movw R24,R2
	adiw R24,1
	sts _dolby_counter+1,R25
	sts _dolby_counter,R24
	xjmp L5
L6:
	.dbline 67
; 	else{
	.dbline 68
;     	Dolby_decoder_functioning = NO;	  	  // decoder error has occurred
	clr R2
	sts _Dolby_decoder_functioning,R2
	.dbline 69
; 		dolby_counter = 0;
	clr R3
	sts _dolby_counter+1,R3
	sts _dolby_counter,R2
	.dbline 71
; 		
; 		Dolby_card_status = OK;			  //reset counters and status
	ldi R24,1
	sts _Dolby_card_status,R24
	.dbline 72
; 		reset_enable = YES;
	sts _reset_enable,R24
	.dbline 73
; 		reset_counter = RESET_VECTOR_CONSTANT;
	ldi R24,2
	ldi R25,0
	sts _reset_counter+1,R25
	sts _reset_counter,R24
	.dbline 74
; 		CAT552_RESET(1000);
	ldi R16,1000
	ldi R17,3
	xcall _CAT552_RESET
	.dbline 75
; 		}
	.dbline 76
; 	}
	xjmp L5
L4:
	.dbline 78
;  
;  else if (Dolby_card_status == OK){ 
	lds R24,_Dolby_card_status
	cpi R24,1
	brne L8
X2:
	.dbline 78
	.dbline 79
;  	  Dolby_decoder_functioning = YES;	  	 //decoder is functioning ok
	ldi R24,1
	sts _Dolby_decoder_functioning,R24
	.dbline 80
; 	  dolby_counter = 0;
	clr R2
	clr R3
	sts _dolby_counter+1,R3
	sts _dolby_counter,R2
	.dbline 81
;  	  }
	xjmp L9
L8:
	.dbline 83
; 
;  else{ 
	.dbline 84
;   	Dolby_decoder_functioning = YES;	  	// decoder is functioning ok
	ldi R24,1
	sts _Dolby_decoder_functioning,R24
	.dbline 85
; 	dolby_counter = 0;	  		//restart counter
	clr R2
	clr R3
	sts _dolby_counter+1,R3
	sts _dolby_counter,R2
	.dbline 86
; 	}	
L9:
L5:
	.dbline -2
L3:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e DOLBY_DECODER_STATUS _DOLBY_DECODER_STATUS fV
	.even
_DOLBY_DECODER_STATUS::
	.dbline -1
	.dbline 90
; }
; /*******************************************/
; void DOLBY_DECODER_STATUS(void)
; {
	.dbline 91
;  if ((cat552_error_flag) != NO)
	lds R2,_cat552_error_flag
	tst R2
	breq L11
X3:
	.dbline 92
;    Dolby_card_status = OK;
	ldi R24,1
	sts _Dolby_card_status,R24
	xjmp L12
L11:
	.dbline 94
;  else
;    Dolby_card_status = ERROR;
	clr R2
	sts _Dolby_card_status,R2
L12:
	.dbline 96
;  
;  RESET_DOLBY();
	xcall _RESET_DOLBY
	.dbline -2
L10:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e DOLBY_CAT552_AUDIO_ERROR_CHECK _DOLBY_CAT552_AUDIO_ERROR_CHECK fV
	.even
_DOLBY_CAT552_AUDIO_ERROR_CHECK::
	.dbline -1
	.dbline 100
; }
; /*******************************************/
; void DOLBY_CAT552_AUDIO_ERROR_CHECK(void)
; {
	.dbline 101
;  if (dolby_error_check_complete == NO){
	lds R2,_dolby_error_check_complete
	tst R2
	breq X8
	xjmp L14
X8:
X4:
	.dbline 101
	.dbline 103
; //  PORTC ^= BIT6;
;   if ((cat552_map_error_flag) != NO){
	lds R2,_cat552_map_error_flag
	tst R2
	breq L16
X5:
	.dbline 103
	.dbline 104
; 	 dolby_audio_cat_not_error_counter = 0;
	clr R2
	clr R3
	sts _dolby_audio_cat_not_error_counter+1,R3
	sts _dolby_audio_cat_not_error_counter,R2
	.dbline 105
; 	 if (dolby_audio_cat_error_counter <= DOLBY_CAT_AUDIO_ERROR_COUNTER)
	ldi R24,10000
	ldi R25,39
	lds R2,_dolby_audio_cat_error_counter
	lds R3,_dolby_audio_cat_error_counter+1
	cp R24,R2
	cpc R25,R3
	brlo L18
X6:
	.dbline 106
; 	 	dolby_audio_cat_error_counter++;
	movw R24,R2
	adiw R24,1
	sts _dolby_audio_cat_error_counter+1,R25
	sts _dolby_audio_cat_error_counter,R24
	xjmp L17
L18:
	.dbline 107
; 	 else{
	.dbline 108
; 	 	 dolby_audio_cat_error = YES;
	ldi R24,1
	sts _dolby_audio_cat_error,R24
	.dbline 109
; 		 dolby_audio_cat_error_counter = 0;
	clr R2
	clr R3
	sts _dolby_audio_cat_error_counter+1,R3
	sts _dolby_audio_cat_error_counter,R2
	.dbline 110
; 		 dolby_error_check_complete = YES;
	sts _dolby_error_check_complete,R24
	.dbline 112
; 		 //ERROR_LED_ON;
; 		 cat_error_counter = YES;
	sts _cat_error_counter,R24
	.dbline 113
; 		 }
	.dbline 114
; 	 }
	xjmp L17
L16:
	.dbline 115
;   else{
	.dbline 116
;  	 dolby_audio_cat_error_counter = 0;
	clr R2
	clr R3
	sts _dolby_audio_cat_error_counter+1,R3
	sts _dolby_audio_cat_error_counter,R2
	.dbline 117
; 	 if (dolby_audio_cat_not_error_counter <= DOLBY_CAT_AUDIO_ERROR_COUNTER)
	ldi R24,10000
	ldi R25,39
	lds R2,_dolby_audio_cat_not_error_counter
	lds R3,_dolby_audio_cat_not_error_counter+1
	cp R24,R2
	cpc R25,R3
	brlo L20
X7:
	.dbline 118
; 	 	dolby_audio_cat_not_error_counter++;
	movw R24,R2
	adiw R24,1
	sts _dolby_audio_cat_not_error_counter+1,R25
	sts _dolby_audio_cat_not_error_counter,R24
	xjmp L21
L20:
	.dbline 119
; 	 else{
	.dbline 120
; 	 	 dolby_audio_cat_error = NO;
	clr R2
	sts _dolby_audio_cat_error,R2
	.dbline 121
; 		 dolby_audio_cat_not_error_counter = 0;
	clr R3
	sts _dolby_audio_cat_not_error_counter+1,R3
	sts _dolby_audio_cat_not_error_counter,R2
	.dbline 122
; 		 dolby_error_check_complete = YES;
	ldi R24,1
	sts _dolby_error_check_complete,R24
	.dbline 123
; 		 }
L21:
	.dbline 124
; 	 }
L17:
	.dbline 125
;    }
L14:
	.dbline -2
L13:
	.dbline 0 ; func end
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\CAT552.c
_Dolby_card_installed::
	.blkb 1
	.dbsym e Dolby_card_installed _Dolby_card_installed c
_pDolby_card_installed::
	.blkb 1
	.dbsym e pDolby_card_installed _pDolby_card_installed c
;   //else
; //    PORTC ^= BIT6;
;   
; }
; /**************************************************
; //TIMER3 initialize - prescale:64
; // WGM: 0) Normal, TOP=0xFFFF
; // desired value: 33mSec
; // actual value: 32.992mSec (0.0%)
; void timer3_init(void)
; {
;  TCCR3B = 0x00; //stop
;  TCNT3H = 0xEF; //setup
;  TCNT3L = 0xE4;
;  OCR3AH = 0x00;
;  OCR3AL = 0x0C;
;  OCR3BH = 0x00;
;  OCR3BL = 0x0C;
;  OCR3CH = 0x00;
;  OCR3CL = 0x0C;
;  ICR3H  = 0x00;
;  ICR3L  = 0x0C;
;  TCCR3A = 0x00;
;  TCCR3B = 0x03; //start Timer
;  TIMSK3 = BIT0; //enable timer3 overflow interrupt
; }
; 
; #define TIME_CONSTANT	1
; /*********************************************************
; #pragma interrupt_handler timer3_ovf_isr:iv_TIMER3_OVF
; void timer3_ovf_isr(void)
; {
;  if (dolby_read == YES){
; 	 if (dolby_change_counter <= TIME_CONSTANT)
; 	 	dolby_change_counter++;
; 	 else{
; 	 	 dolby_changed = YES;
; 		 dolby_change_counter = 0;
; 		 }
; 	 }
;  
;  //if (reset_enable == YES)
;  //	reset_interrupt_enable = YES;
; 	
;  //for 33 ms use below
;  TCNT3H = 0xEF; //reload counter high value
;  TCNT3L = 0xE4; //reload counter low value
; }
; *********************************************************************/
;    
