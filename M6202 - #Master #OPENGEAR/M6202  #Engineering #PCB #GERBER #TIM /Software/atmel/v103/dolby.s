	.module dolby.c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6202\Software\atmel\v103\dolby.c
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6202\Software\atmel\v103\dolby.c
_reset_552::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6202\Software\atmel\v103\dolby.c
	.dbsym e reset_552 _reset_552 c
_Dolby_card_installed::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6202\Software\atmel\v103\dolby.c
	.dbsym e Dolby_card_installed _Dolby_card_installed c
_Dolby_card_status::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6202\Software\atmel\v103\dolby.c
	.dbsym e Dolby_card_status _Dolby_card_status c
_dolby_counter::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6202\Software\atmel\v103\dolby.c
	.dbsym e dolby_counter _dolby_counter c
_pDolby_card_installed::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6202\Software\atmel\v103\dolby.c
	.dbsym e pDolby_card_installed _pDolby_card_installed c
_dialnorm_enable::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6202\Software\atmel\v103\dolby.c
	.dbsym e dialnorm_enable _dialnorm_enable c
_pdialnorm_enable::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6202\Software\atmel\v103\dolby.c
	.dbsym e pdialnorm_enable _pdialnorm_enable c
_dialnorm_settings::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6202\Software\atmel\v103\dolby.c
	.dbsym e dialnorm_settings _dialnorm_settings c
_prologic_disable::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6202\Software\atmel\v103\dolby.c
	.dbsym e prologic_disable _prologic_disable c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6202\Software\atmel\v103\dolby.c
	.dbfunc e RESET_DOLBY _RESET_DOLBY fV
	.even
_RESET_DOLBY::
	.dbline -1
	.dbline 21
; #include <ioCAN128v.h>
; #include <macros.h>
; #include "common.h"
; #include "dolby.h"
; 
; unsigned char reset_552 = 0xFF;
; unsigned char Dolby_card_installed = YES;
; unsigned char Dolby_card_status = NO;
; unsigned char dolby_counter = 0;
; unsigned char pDolby_card_installed = 0xFF;
; 
; unsigned char dialnorm_enable = NO, pdialnorm_enable = 0xFF;
; unsigned char dialnorm_settings = 0xFF;
; unsigned char prologic_disable = YES;
; 
; void RESET_DOLBY(void);
; void DOLBY_DECODER_STATUS(void);
; 
; /******************************************/
; void RESET_DOLBY(void)
; {
	.dbline 22
;  if (Dolby_card_status == ERROR){ 
	lds R2,_Dolby_card_status
	tst R2
	brne L2
X0:
	.dbline 22
	.dbline 23
;     if (dolby_counter <= (LOCK_COUNTER))  //increment counter, the value that is important is that it is greater than LOCK_COUNTER
	ldi R24,25
	lds R2,_dolby_counter
	cp R24,R2
	brlo L4
X1:
	.dbline 24
; 	   dolby_counter++;			  // increment counter
	mov R24,R2
	subi R24,255    ; addi 1
	sts _dolby_counter,R24
	xjmp L3
L4:
	.dbline 25
; 	else{
	.dbline 26
;     	Dolby_card_installed = NO;	  	  // system is not locked
	clr R2
	sts _Dolby_card_installed,R2
	.dbline 27
; 		dolby_counter = 0;
	sts _dolby_counter,R2
	.dbline 28
; 		}
	.dbline 29
; 	}
	xjmp L3
L2:
	.dbline 31
;  
;  else if (Dolby_card_status == OK){ 
	lds R24,_Dolby_card_status
	cpi R24,1
	brne L6
X2:
	.dbline 31
	.dbline 32
; 	Dolby_card_installed = YES;	  	 //system is locked
	ldi R24,1
	sts _Dolby_card_installed,R24
	.dbline 33
;  	}
	xjmp L7
L6:
	.dbline 35
; 
;  else{ 
	.dbline 36
;   	Dolby_card_installed = YES;	  	// system is locked
	ldi R24,1
	sts _Dolby_card_installed,R24
	.dbline 37
; 	dolby_counter = 0;	  		//restart counter
	clr R2
	sts _dolby_counter,R2
	.dbline 38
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
	.dbline 42
; }
; /*******************************************/
; void DOLBY_DECODER_STATUS(void)
; {
	.dbline 43
;  Dolby_card_status = ERROR;
	clr R2
	sts _Dolby_card_status,R2
	.dbline 44
;  if ((DOLBY_INSTALLED) != NO)
	sbis 0x6,2
	rjmp L9
X3:
	.dbline 45
;    Dolby_card_status = OK;
	ldi R24,1
	sts _Dolby_card_status,R24
L9:
	.dbline 47
;    
;  RESET_DOLBY();
	xcall _RESET_DOLBY
	.dbline -2
L8:
	.dbline 0 ; func end
	ret
	.dbend
; }
