	.module M6205A.c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\IBC'08~1\M6205A.c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\IBC'08~1\M6205A.c
_reset_enable::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\IBC'08~1\M6205A.c
	.dbsym e reset_enable _reset_enable c
_board_revision::
	.blkb 1
	.area idata
	.byte 32
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\IBC'08~1\M6205A.c
	.dbsym e board_revision _board_revision c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\IBC'08~1\M6205A.c
	.dbfunc e READ_DIP_SWITCHES _READ_DIP_SWITCHES fV
	.even
_READ_DIP_SWITCHES::
	.dbline -1
	.dbline 35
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
; #define  DIP_SWITCHES_PIN			PINA
; 
; unsigned char reset_enable = NO;
; unsigned int reset_counter;
; unsigned char dip_switches;
; 
; extern void wait(int time);
; extern unsigned char INVERT_DATA(unsigned char data);
; unsigned char board_revision = SPACE;
; void SD_RESET(void);
; unsigned char VOLUME_Table(unsigned char most_significant, unsigned char least_significant);
; void PROCESS_DIP_SWITCHES(void);
; void READ_DIP_SWITCHES(void);
; 
; /********************************************************/
; void READ_DIP_SWITCHES(void)
; //Because Dashboard can override these settings only acknowledge
; //a state change in jumpers.
; {
	.dbline 36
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
	.dbline 42
; }
; 
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void PROCESS_DIP_SWITCHES(void)
; {
	.dbline 43
;    dip_switches = INVERT_DATA(dip_switches);
	lds R16,_dip_switches
	xcall _INVERT_DATA
	sts _dip_switches,R16
	.dbline 44
;    if ((dip_switches & BIT0) == 0)
	sbrc R16,0
	rjmp L6
X0:
	.dbline 45
;    	  max_programs = 4;
	ldi R24,4
	sts _max_programs,R24
	xjmp L7
L6:
	.dbline 47
;    else
;    	  max_programs = 8;
	ldi R24,8
	sts _max_programs,R24
L7:
	.dbline -2
L5:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e SD_RESET _SD_RESET fV
	.even
_SD_RESET::
	.dbline -1
	.dbline 52
;    
; }
; /*****************************************************************************/
; void SD_RESET(void)
; {
	.dbline 53
;  if (smpte){
	lds R2,_smpte
	tst R2
	breq L9
X1:
	.dbline 53
	.dbline 54
;    if ((reset_enable == YES) && (reset_counter != 0)){
	lds R24,_reset_enable
	cpi R24,1
	brne L11
X2:
	lds R2,_reset_counter
	lds R3,_reset_counter+1
	tst R2
	brne X3
	tst R3
	breq L11
X3:
	.dbline 54
	.dbline 55
;    	  reset_counter--;
	movw R24,R2
	sbiw R24,1
	sts _reset_counter+1,R25
	sts _reset_counter,R24
	.dbline 56
; 	  SD_RESET_ACTIVE;
	cbi 0x8,3
	.dbline 57
; 	  }
	xjmp L10
L11:
	.dbline 58
;    else{
	.dbline 59
;       if (reset_enable == YES){
	lds R24,_reset_enable
	cpi R24,1
	brne L13
X4:
	.dbline 59
	.dbline 66
; 	  	//dolby_audio_cat_error_counter = 0;
;  	  	//dolby_audio_cat_not_error_counter = 0;
; 	  	//dolby_error_check_complete = NO;
; 	  	//dolby_audio_cat_error = NO;
; 	  	//dsp_sync_detected = NO;
;   		//dsp_sync_detector_disable = YES;
; 		}
L13:
	.dbline 68
; 	  
; 	  SD_RESET_INACTIVE;
	sbi 0x8,3
	.dbline 69
;    	  reset_enable = NO;
	clr R2
	sts _reset_enable,R2
	.dbline 78
; 	    
; 	  
; 	  //if (dolby_audio_cat_error == NO)
; 	  //	 ERROR_LED_OFF;
; 	  
; 	  //reset_interrupt_enable = NO;
; 	  //PORTF &= ~BIT3;
; 	  
; 	  }
	.dbline 79
;    }
	xjmp L10
L9:
	.dbline 80
;    else{
	.dbline 81
;      	reset_counter = RESET_VECTOR_CONSTANT;
	ldi R24,1000
	ldi R25,3
	sts _reset_counter+1,R25
	sts _reset_counter,R24
	.dbline 82
; 		}
L10:
	.dbline -2
L8:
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
	.dbline 86
; }					
; /******************************************************************/
; unsigned char VOLUME_Table(unsigned char most_significant, unsigned char least_significant)
; {
	.dbline 87
;  unsigned char result=0;
	clr R20
	.dbline 88
;  unsigned int data=0;
	.dbline 90
;  
;  data = most_significant << 8;
	mov R10,R12
	clr R11
	mov R11,R10
	clr R10
	.dbline 91
;  data = data | least_significant;
	mov R2,R22
	clr R3
	or R10,R2
	or R11,R3
	.dbline 93
;  
;  if (most_significant == 0xFF){
	mov R24,R12
	cpi R24,255
	brne L16
X5:
	.dbline 93
	.dbline 94
;  	data = INVERT_DATA(data);
	mov R16,R10
	xcall _INVERT_DATA
	mov R10,R16
	clr R11
	.dbline 95
; 	data++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 96
; 	result = 60 - data;
	ldi R20,60
	sub R20,R24
	sbc R21,R25
	.dbline 97
; 	}
	xjmp L17
L16:
	.dbline 98
;  else if (least_significant == 0)
	tst R22
	brne L18
X6:
	.dbline 99
;  	result = 60;
	ldi R20,60
	xjmp L19
L18:
	.dbline 101
;  else //if (data > 0)
;     result = least_significant + 60;
	mov R20,R22
	subi R20,196    ; addi 60
L19:
L17:
	.dbline 103
; 
;  return result;
	mov R16,R20
	.dbline -2
L15:
	.dbline 0 ; func end
	xjmp pop_xgsetF03C
	.dbsym r result 20 c
	.dbsym r data 10 i
	.dbsym r least_significant 22 c
	.dbsym r most_significant 12 c
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\IBC'08~1\M6205A.c
_dip_switches::
	.blkb 1
	.dbsym e dip_switches _dip_switches c
_reset_counter::
	.blkb 2
	.dbsym e reset_counter _reset_counter i
; }	 
