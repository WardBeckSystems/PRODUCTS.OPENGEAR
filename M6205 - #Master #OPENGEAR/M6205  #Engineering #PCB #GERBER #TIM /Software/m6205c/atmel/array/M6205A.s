	.module M6205A.c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\M6205A.c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\M6205A.c
_reset_enable::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\M6205A.c
	.dbsym e reset_enable _reset_enable c
_board_revision::
	.blkb 1
	.area idata
	.byte 32
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\M6205A.c
	.dbsym e board_revision _board_revision c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\M6205A.c
	.dbfunc e SD_RESET _SD_RESET fV
	.even
_SD_RESET::
	.dbline -1
	.dbline 28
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
; 
; #define  SD_RESET_INACTIVE  		PORTC |= BIT3
; #define  SD_RESET_ACTIVE			PORTC &= ~BIT3
; #define  RESET_VECTOR_CONSTANT		1000
; 
; unsigned char reset_enable = NO;
; unsigned int reset_counter;
; 
; extern void wait(int time);
; extern unsigned char INVERT_DATA(unsigned char data);
; unsigned char board_revision = SPACE;
; void SD_RESET(void);
; unsigned char VOLUME_Table(unsigned char most_significant, unsigned char least_significant);
; 
; void SD_RESET(void)
; {
	.dbline 29
;  if (smpte){
	lds R2,_smpte
	tst R2
	breq L5
X0:
	.dbline 29
	.dbline 30
;    if ((reset_enable == YES) && (reset_counter != 0)){
	lds R24,_reset_enable
	cpi R24,1
	brne L7
X1:
	lds R2,_reset_counter
	lds R3,_reset_counter+1
	tst R2
	brne X2
	tst R3
	breq L7
X2:
	.dbline 30
	.dbline 31
;    	  reset_counter--;
	movw R24,R2
	sbiw R24,1
	sts _reset_counter+1,R25
	sts _reset_counter,R24
	.dbline 32
; 	  SD_RESET_ACTIVE;
	cbi 0x8,3
	.dbline 33
; 	  }
	xjmp L6
L7:
	.dbline 34
;    else{
	.dbline 35
;       if (reset_enable == YES){
	lds R24,_reset_enable
	cpi R24,1
	brne L9
X3:
	.dbline 35
	.dbline 42
; 	  	//dolby_audio_cat_error_counter = 0;
;  	  	//dolby_audio_cat_not_error_counter = 0;
; 	  	//dolby_error_check_complete = NO;
; 	  	//dolby_audio_cat_error = NO;
; 	  	//dsp_sync_detected = NO;
;   		//dsp_sync_detector_disable = YES;
; 		}
L9:
	.dbline 44
; 	  
; 	  SD_RESET_INACTIVE;
	sbi 0x8,3
	.dbline 45
;    	  reset_enable = NO;
	clr R2
	sts _reset_enable,R2
	.dbline 54
; 	    
; 	  
; 	  //if (dolby_audio_cat_error == NO)
; 	  //	 ERROR_LED_OFF;
; 	  
; 	  //reset_interrupt_enable = NO;
; 	  //PORTF &= ~BIT3;
; 	  
; 	  }
	.dbline 55
;    }
	xjmp L6
L5:
	.dbline 56
;    else{
	.dbline 57
;      	reset_counter = RESET_VECTOR_CONSTANT;
	ldi R24,1000
	ldi R25,3
	sts _reset_counter+1,R25
	sts _reset_counter,R24
	.dbline 58
; 		}
L6:
	.dbline -2
L4:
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
	.dbline 62
; }					
; /******************************************************************/
; unsigned char VOLUME_Table(unsigned char most_significant, unsigned char least_significant)
; {
	.dbline 63
;  unsigned char result=0;
	clr R20
	.dbline 64
;  unsigned int data=0;
	.dbline 66
;  
;  data = most_significant << 8;
	mov R10,R12
	clr R11
	mov R11,R10
	clr R10
	.dbline 67
;  data = data | least_significant;
	mov R2,R22
	clr R3
	or R10,R2
	or R11,R3
	.dbline 69
;  
;  if (most_significant == 0xFF){
	mov R24,R12
	cpi R24,255
	brne L12
X4:
	.dbline 69
	.dbline 70
;  	data = INVERT_DATA(data);
	mov R16,R10
	xcall _INVERT_DATA
	mov R10,R16
	clr R11
	.dbline 71
; 	data++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 72
; 	result = 60 - data;
	ldi R20,60
	sub R20,R24
	sbc R21,R25
	.dbline 73
; 	}
	xjmp L13
L12:
	.dbline 74
;  else if (least_significant == 0)
	tst R22
	brne L14
X5:
	.dbline 75
;  	result = 60;
	ldi R20,60
	xjmp L15
L14:
	.dbline 77
;  else //if (data > 0)
;     result = least_significant + 60;
	mov R20,R22
	subi R20,196    ; addi 60
L15:
L13:
	.dbline 79
; 
;  return result;
	mov R16,R20
	.dbline -2
L11:
	.dbline 0 ; func end
	xjmp pop_xgsetF03C
	.dbsym r result 20 c
	.dbsym r data 10 i
	.dbsym r least_significant 22 c
	.dbsym r most_significant 12 c
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\M6205A.c
_reset_counter::
	.blkb 2
	.dbsym e reset_counter _reset_counter i
; }	 
