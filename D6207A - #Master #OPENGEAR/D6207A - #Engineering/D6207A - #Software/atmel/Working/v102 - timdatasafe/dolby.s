	.module dolby.c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6207A\Software\atmel\V102-N~1\dolby.c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6207A\Software\atmel\V102-N~1\dolby.c
_reset_552::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6207A\Software\atmel\V102-N~1\dolby.c
	.dbsym e reset_552 _reset_552 c
_Dolby_card_installed::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6207A\Software\atmel\V102-N~1\dolby.c
	.dbsym e Dolby_card_installed _Dolby_card_installed c
_Dolby_card_status::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6207A\Software\atmel\V102-N~1\dolby.c
	.dbsym e Dolby_card_status _Dolby_card_status c
_dolby_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6207A\Software\atmel\V102-N~1\dolby.c
	.dbsym e dolby_counter _dolby_counter i
_pDolby_card_installed::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6207A\Software\atmel\V102-N~1\dolby.c
	.dbsym e pDolby_card_installed _pDolby_card_installed c
_dialnorm_enable::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6207A\Software\atmel\V102-N~1\dolby.c
	.dbsym e dialnorm_enable _dialnorm_enable c
_pdialnorm_enable::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6207A\Software\atmel\V102-N~1\dolby.c
	.dbsym e pdialnorm_enable _pdialnorm_enable c
_dialnorm_settings::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6207A\Software\atmel\V102-N~1\dolby.c
	.dbsym e dialnorm_settings _dialnorm_settings c
_prologic_disable::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6207A\Software\atmel\V102-N~1\dolby.c
	.dbsym e prologic_disable _prologic_disable c
_downmix_type::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6207A\Software\atmel\V102-N~1\dolby.c
	.dbsym e downmix_type _downmix_type c
_pdownmix_type::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6207A\Software\atmel\V102-N~1\dolby.c
	.dbsym e pdownmix_type _pdownmix_type c
_reset_enable::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6207A\Software\atmel\V102-N~1\dolby.c
	.dbsym e reset_enable _reset_enable c
_reset_counter::
	.blkb 1
	.area idata
	.byte 200
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6207A\Software\atmel\V102-N~1\dolby.c
	.dbsym e reset_counter _reset_counter c
_cat_error_counter::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6207A\Software\atmel\V102-N~1\dolby.c
	.dbsym e cat_error_counter _cat_error_counter c
_dolby_audio_cat_error::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6207A\Software\atmel\V102-N~1\dolby.c
	.dbsym e dolby_audio_cat_error _dolby_audio_cat_error c
_dolby_audio_cat_error_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6207A\Software\atmel\V102-N~1\dolby.c
	.dbsym e dolby_audio_cat_error_counter _dolby_audio_cat_error_counter i
_dolby_error_check_complete::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6207A\Software\atmel\V102-N~1\dolby.c
	.dbsym e dolby_error_check_complete _dolby_error_check_complete c
_dolby_audio_cat_not_error_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6207A\Software\atmel\V102-N~1\dolby.c
	.dbsym e dolby_audio_cat_not_error_counter _dolby_audio_cat_not_error_counter i
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6207A\Software\atmel\V102-N~1\dolby.c
	.dbfunc e RESET_DOLBY _RESET_DOLBY fV
	.even
_RESET_DOLBY::
	.dbline -1
	.dbline 32
; #include <ioCAN128v.h>
; #include <macros.h>
; #include "common.h"
; #include "dolby.h"
; 
; unsigned char reset_552 = 0xFF;
; unsigned char Dolby_card_installed = NO;
; unsigned char Dolby_card_status = NO;
; unsigned int dolby_counter = 0;
; unsigned char pDolby_card_installed = 0xFF;
; 
; unsigned char dialnorm_enable = NO, pdialnorm_enable = 0xFF;
; unsigned char dialnorm_settings = 0xFF;
; unsigned char prologic_disable = YES;
; unsigned char downmix_type = LORO, pdownmix_type = 0xFF;
; unsigned char reset_enable = NO;
; unsigned char reset_counter = RESET_CONSTANT;
; 
; unsigned char cat_error_counter = 0;
; unsigned char dolby_audio_cat_error = NO;
; unsigned int dolby_audio_cat_error_counter = 0;
; unsigned char dolby_error_check_complete = NO;
; unsigned int dolby_audio_cat_not_error_counter = 0;
; 
; void RESET_DOLBY(void);
; void DOLBY_DECODER_STATUS(void);
; void RESET_COUNTER(void);
; void DOLBY_CAT552_AUDIO_ERROR_CHECK(void);
; 
; /******************************************/
; void RESET_DOLBY(void)
; {
	.dbline 33
;  if (Dolby_card_status == ERROR){ 
	lds R2,_Dolby_card_status
	tst R2
	brne L2
X0:
	.dbline 33
	.dbline 34
;     if (dolby_counter <= (DOLBY_LOCK_COUNTER))  //increment counter, the value that is important is that it is greater than LOCK_COUNTER
	ldi R24,2000
	ldi R25,7
	lds R2,_dolby_counter
	lds R3,_dolby_counter+1
	cp R24,R2
	cpc R25,R3
	brlo L4
X1:
	.dbline 35
; 	   dolby_counter++;			  // increment counter
	movw R24,R2
	adiw R24,1
	sts _dolby_counter+1,R25
	sts _dolby_counter,R24
	xjmp L3
L4:
	.dbline 36
; 	else{
	.dbline 37
;     	Dolby_card_installed = NO;	  	  // system is not locked
	clr R2
	sts _Dolby_card_installed,R2
	.dbline 38
; 		dolby_counter = 0;
	clr R3
	sts _dolby_counter+1,R3
	sts _dolby_counter,R2
	.dbline 39
; 		Dolby_card_status = OK;			  //reset counters and status
	ldi R24,1
	sts _Dolby_card_status,R24
	.dbline 40
; 		reset_552 = 0x00;
	sts _reset_552,R2
	.dbline 41
; 		ALTERA_SORT();
	xcall _ALTERA_SORT
	.dbline 43
; 		//ALTERA_read_write();
; 		ALTERA_write()
	xcall _ALTERA_write
	nop
	.dbline 45
; 		NOP();
; 		NOP();
	nop
	.dbline 47
; 		//ALTERA_read_write();
; 		reset_552 = 0xFF;
	ldi R24,255
	sts _reset_552,R24
	.dbline 48
; 		ALTERA_write();
	xcall _ALTERA_write
	.dbline 49
; 		reset_enable = YES;
	ldi R24,1
	sts _reset_enable,R24
	.dbline 50
; 		reset_counter = RESET_CONSTANT;
	ldi R24,200
	sts _reset_counter,R24
	.dbline 51
; 		}
	.dbline 52
; 	}
	xjmp L3
L2:
	.dbline 54
;  
;  else if (Dolby_card_status == OK){ 
	lds R24,_Dolby_card_status
	cpi R24,1
	brne L6
X2:
	.dbline 54
	.dbline 55
; 	Dolby_card_installed = YES;	  	 //system is locked
	ldi R24,1
	sts _Dolby_card_installed,R24
	.dbline 56
;  	}
	xjmp L7
L6:
	.dbline 58
; 
;  else{ 
	.dbline 59
;   	Dolby_card_installed = YES;	  	// system is locked
	ldi R24,1
	sts _Dolby_card_installed,R24
	.dbline 60
; 	dolby_counter = 0;	  		//restart counter
	clr R2
	clr R3
	sts _dolby_counter+1,R3
	sts _dolby_counter,R2
	.dbline 61
; 	}	
L7:
L3:
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e DOLBY_DECODER_STATUS _DOLBY_DECODER_STATUS fV
	.even
_DOLBY_DECODER_STATUS::
	.dbline -1
	.dbline 65
; }
; /*******************************************/
; void DOLBY_DECODER_STATUS(void)
; {
	.dbline 66
;  if ((DOLBY_INSTALLED) != NO)
	sbis 0x12,4
	rjmp L9
X3:
	.dbline 67
;    Dolby_card_status = OK;
	ldi R24,1
	sts _Dolby_card_status,R24
	xjmp L10
L9:
	.dbline 69
;  else
;    Dolby_card_status = ERROR;
	clr R2
	sts _Dolby_card_status,R2
L10:
	.dbline 71
;  
;  RESET_DOLBY();
	xcall _RESET_DOLBY
	.dbline -2
L8:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e RESET_COUNTER _RESET_COUNTER fV
	.even
_RESET_COUNTER::
	.dbline -1
	.dbline 75
; }
; /*******************************************************************************/
; void RESET_COUNTER(void)
; {
	.dbline 76
;  if ((reset_enable == YES) && (reset_counter != 0)){
	lds R24,_reset_enable
	cpi R24,1
	brne L12
X4:
	lds R2,_reset_counter
	tst R2
	breq L12
X5:
	.dbline 76
	.dbline 77
;   reset_counter--;
	mov R24,R2
	subi R24,1
	sts _reset_counter,R24
	.dbline 78
;   }
	xjmp L13
L12:
	.dbline 79
;  else{
	.dbline 80
;    if (reset_enable == YES){
	lds R24,_reset_enable
	cpi R24,1
	brne L14
X6:
	.dbline 80
	.dbline 81
;    	  reset_enable = NO;
	clr R2
	sts _reset_enable,R2
	.dbline 82
; 	  reset_552 = 0xFF;
	ldi R24,255
	sts _reset_552,R24
	.dbline 83
; 	  dolby_error_check_complete = NO;
	sts _dolby_error_check_complete,R2
	.dbline 84
; 	  }
L14:
	.dbline 85
;    }
L13:
	.dbline -2
L11:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e DOLBY_CAT552_AUDIO_ERROR_CHECK _DOLBY_CAT552_AUDIO_ERROR_CHECK fV
	.even
_DOLBY_CAT552_AUDIO_ERROR_CHECK::
	.dbline -1
	.dbline 89
; }
; /*******************************************/
; void DOLBY_CAT552_AUDIO_ERROR_CHECK(void)
; {
	.dbline 90
;  if (dolby_error_check_complete == NO){
	lds R2,_dolby_error_check_complete
	tst R2
	breq X11
	xjmp L17
X11:
X7:
	.dbline 90
	.dbline 91
;   if ((DOLBY_AUDIO_CAT_ERROR_FLAG) != NO){
	lds R2,_ALTERA2
	sbrs R2,7
	rjmp L19
X8:
	.dbline 91
	.dbline 92
; 	 dolby_audio_cat_not_error_counter = 0;
	clr R2
	clr R3
	sts _dolby_audio_cat_not_error_counter+1,R3
	sts _dolby_audio_cat_not_error_counter,R2
	.dbline 93
; 	 if (dolby_audio_cat_error_counter <= DOLBY_CAT_AUDIO_ERROR_COUNTER)
	ldi R24,1000
	ldi R25,3
	lds R2,_dolby_audio_cat_error_counter
	lds R3,_dolby_audio_cat_error_counter+1
	cp R24,R2
	cpc R25,R3
	brlo L21
X9:
	.dbline 94
; 	 	dolby_audio_cat_error_counter++;
	movw R24,R2
	adiw R24,1
	sts _dolby_audio_cat_error_counter+1,R25
	sts _dolby_audio_cat_error_counter,R24
	xjmp L20
L21:
	.dbline 95
; 	 else{
	.dbline 96
; 	 	 dolby_audio_cat_error = YES;
	ldi R24,1
	sts _dolby_audio_cat_error,R24
	.dbline 97
; 		 dolby_audio_cat_error_counter = 0;
	clr R2
	clr R3
	sts _dolby_audio_cat_error_counter+1,R3
	sts _dolby_audio_cat_error_counter,R2
	.dbline 98
; 		 dolby_error_check_complete = YES;
	sts _dolby_error_check_complete,R24
	.dbline 100
; 		 //ERROR_LED_ON;
; 		 cat_error_counter = YES;
	sts _cat_error_counter,R24
	.dbline 101
; 		 }
	.dbline 102
; 	 }
	xjmp L20
L19:
	.dbline 103
;   else{
	.dbline 104
;  	 dolby_audio_cat_error_counter = 0;
	clr R2
	clr R3
	sts _dolby_audio_cat_error_counter+1,R3
	sts _dolby_audio_cat_error_counter,R2
	.dbline 105
; 	 if (dolby_audio_cat_not_error_counter <= DOLBY_CAT_AUDIO_ERROR_COUNTER)
	ldi R24,1000
	ldi R25,3
	lds R2,_dolby_audio_cat_not_error_counter
	lds R3,_dolby_audio_cat_not_error_counter+1
	cp R24,R2
	cpc R25,R3
	brlo L23
X10:
	.dbline 106
; 	 	dolby_audio_cat_not_error_counter++;
	movw R24,R2
	adiw R24,1
	sts _dolby_audio_cat_not_error_counter+1,R25
	sts _dolby_audio_cat_not_error_counter,R24
	xjmp L24
L23:
	.dbline 107
; 	 else{
	.dbline 108
; 	 	 dolby_audio_cat_error = NO;
	clr R2
	sts _dolby_audio_cat_error,R2
	.dbline 109
; 		 dolby_audio_cat_not_error_counter = 0;
	clr R3
	sts _dolby_audio_cat_not_error_counter+1,R3
	sts _dolby_audio_cat_not_error_counter,R2
	.dbline 110
; 		 dolby_error_check_complete = YES;
	ldi R24,1
	sts _dolby_error_check_complete,R24
	.dbline 111
; 		 }
L24:
	.dbline 112
; 	 }
L20:
	.dbline 113
;    }
L17:
	.dbline -2
L16:
	.dbline 0 ; func end
	ret
	.dbend
; }
; 
