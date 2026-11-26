	.module M6205A.c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\C300\M6205A.c
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\C300\M6205A.c
_reset_enable::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\C300\M6205A.c
	.dbsym e reset_enable _reset_enable c
_error_checker::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\C300\M6205A.c
	.dbsym e error_checker _error_checker i
_error_counter_constant::
	.blkb 2
	.area idata
	.word 1000
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\C300\M6205A.c
	.dbsym e error_counter_constant _error_counter_constant i
_error0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\C300\M6205A.c
	.dbsym e error0 _error0 c
_sd_reset_only::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\C300\M6205A.c
	.dbsym e sd_reset_only _sd_reset_only c
_board_revision::
	.blkb 1
	.area idata
	.byte 32
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\C300\M6205A.c
	.dbsym e board_revision _board_revision c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\C300\M6205A.c
	.dbfunc e READ_DIP_SWITCHES _READ_DIP_SWITCHES fV
	.even
_READ_DIP_SWITCHES::
	.dbline -1
	.dbline 47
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
; /********************************************************/
; void READ_DIP_SWITCHES(void)
; //Because Dashboard can override these settings only acknowledge
; //a state change in jumpers.
; {
	.dbline 48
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
	.dbline 54
; }
; 
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void PROCESS_DIP_SWITCHES(void)
; {
	.dbline 55
;    dip_switches = INVERT_DATA(dip_switches);
	lds R16,_dip_switches
	xcall _INVERT_DATA
	sts _dip_switches,R16
	.dbline 56
;    if ((dip_switches & BIT0) == 0)
	sbrc R16,0
	rjmp L6
X0:
	.dbline 57
;    	  max_programs = 4;
	ldi R24,4
	sts _max_programs,R24
	xjmp L7
L6:
	.dbline 59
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
	.dbline 64
;    
; }
; /*****************************************************************************/
; void SD_RESET(void)
; {
	.dbline 65
;  if (smpte){
	lds R2,_smpte
	tst R2
	breq L9
X1:
	.dbline 65
	.dbline 66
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
	.dbline 66
	.dbline 67
;    	  reset_counter--;
	movw R24,R2
	sbiw R24,1
	sts _reset_counter+1,R25
	sts _reset_counter,R24
	.dbline 69
; 	  //SHARC_RESET(100);
; 	  SD_RESET_ACTIVE;
	cbi 0x8,3
	.dbline 70
; 	  if (sd_reset_only == NO)
	lds R2,_sd_reset_only
	tst R2
	brne L13
X4:
	.dbline 71
; 	  	 (SHARC_RESET_PORT) &= ~(sharc_reset);	  // reset the SHARC
	cbi 0x5,3
L13:
	.dbline 72
; 	  sd_reset_only = NO;
	clr R2
	sts _sd_reset_only,R2
	.dbline 73
; 	  }
	xjmp L10
L11:
	.dbline 74
;    else{
	.dbline 75
;       if (reset_enable == YES){
	lds R24,_reset_enable
	cpi R24,1
	brne L15
X5:
	.dbline 75
	.dbline 76
; 		NOP();
	nop
	.dbline 77
; 		}
L15:
	.dbline 79
; 	  
; 	  (SHARC_RESET_PORT) |= (sharc_reset);		  // take the SHARC out of reset
	sbi 0x5,3
	.dbline 80
;    	  SD_RESET_INACTIVE;
	sbi 0x8,3
	.dbline 82
; 	  //wait(100);
; 	  reset_enable = NO;
	clr R2
	sts _reset_enable,R2
	.dbline 83
; 	  reset_counter = RESET_VECTOR_CONSTANT;
	ldi R24,1
	ldi R25,0
	sts _reset_counter+1,R25
	sts _reset_counter,R24
	.dbline 84
; 	  }
	.dbline 85
;    }
	xjmp L10
L9:
	.dbline 86
;  else{
	.dbline 87
;    	reset_counter = RESET_VECTOR_CONSTANT;
	ldi R24,1
	ldi R25,0
	sts _reset_counter+1,R25
	sts _reset_counter,R24
	.dbline 88
; 	}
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
	.dbline 92
; }					
; /******************************************************************/
; unsigned char VOLUME_Table(unsigned char most_significant, unsigned char least_significant)
; {
	.dbline 93
;  unsigned char result=0;
	clr R20
	.dbline 94
;  unsigned int data=0;
	.dbline 96
;  
;  data = most_significant << 8;
	mov R10,R12
	clr R11
	mov R11,R10
	clr R10
	.dbline 97
;  data = data | least_significant;
	mov R2,R22
	clr R3
	or R10,R2
	or R11,R3
	.dbline 99
;  
;  if (most_significant == 0xFF){
	mov R24,R12
	cpi R24,255
	brne L18
X6:
	.dbline 99
	.dbline 100
;  	data = INVERT_DATA(data);
	mov R16,R10
	xcall _INVERT_DATA
	mov R10,R16
	clr R11
	.dbline 101
; 	data++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 102
; 	result = 60 - data;
	ldi R20,60
	sub R20,R24
	sbc R21,R25
	.dbline 103
; 	}
	xjmp L19
L18:
	.dbline 104
;  else if (least_significant == 0)
	tst R22
	brne L20
X7:
	.dbline 105
;  	result = 60;
	ldi R20,60
	xjmp L21
L20:
	.dbline 107
;  else //if (data > 0)
;     result = least_significant + 60;
	mov R20,R22
	subi R20,196    ; addi 60
L21:
L19:
	.dbline 109
; 
;  return result;
	mov R16,R20
	.dbline -2
L17:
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
	.dbline 117
; }	 
; /*********************************************************************/
; // data = the current status of the REGISTER that contains the ALIGNMENT DATA
; // returns the 1 if data is correct, 0 if incorrect
; // e.g. ERROR=ALIGNMENT_CHECK();
; 
; unsigned char ALTERA_ALIGNMENT_CHECK(void)
; {
	.dbline 118
;  unsigned char i = 0;
	clr R16
	.dbline 120
;  
;  if ((ALTERA_BUFFER_in[0] == ALIGNED_DATA0) && (ALTERA_BUFFER_in[1] == ALIGNED_DATA1) && (ALTERA_BUFFER_in[2] == ALIGNED_DATA2) && (ALTERA_BUFFER_in[3] == ALIGNED_DATA3)){
	lds R24,_ALTERA_BUFFER_in
	cpi R24,83
	brne L23
X8:
	lds R24,_ALTERA_BUFFER_in+1
	cpi R24,89
	brne L23
X9:
	lds R24,_ALTERA_BUFFER_in+2
	cpi R24,78
	brne L23
X10:
	lds R24,_ALTERA_BUFFER_in+3
	cpi R24,67
	brne L23
X11:
	.dbline 120
	.dbline 122
;  //if ((ALTERA_BUFFER_in[28] & (BIT7|BIT6)) == (BIT7|BIT6)){
;  	i = 0;
	.dbline 123
; 	error_checker = 0;
	clr R2
	clr R3
	sts _error_checker+1,R3
	sts _error_checker,R2
	.dbline 124
; 	error_counter_constant = ERROR_COUNTER1;
	ldi R24,4000
	ldi R25,15
	sts _error_counter_constant+1,R25
	sts _error_counter_constant,R24
	.dbline 125
; 	data_sync_verified = YES;
	ldi R24,1
	sts _data_sync_verified,R24
	.dbline 126
; 	} 	 				 
	xjmp L24
L23:
	.dbline 127
;  else if (error_checker <= error_counter_constant)
	lds R2,_error_counter_constant
	lds R3,_error_counter_constant+1
	lds R4,_error_checker
	lds R5,_error_checker+1
	cp R2,R4
	cpc R3,R5
	brlo L28
X12:
	.dbline 128
;  	error_checker++;
	movw R24,R4
	adiw R24,1
	sts _error_checker+1,R25
	sts _error_checker,R24
	xjmp L29
L28:
	.dbline 129
;  else{
	.dbline 130
;  	i = 1;					 // an error has occurred
	ldi R16,1
	.dbline 131
; 	error_checker = 0;
	clr R2
	clr R3
	sts _error_checker+1,R3
	sts _error_checker,R2
	.dbline 132
; 	error_counter_constant = ERROR_COUNTER1;
	ldi R24,4000
	ldi R25,15
	sts _error_counter_constant+1,R25
	sts _error_counter_constant,R24
	.dbline 133
; 	data_sync_verified = NO;
	sts _data_sync_verified,R2
	.dbline 134
; 	}
L29:
L24:
	.dbline 137
; 	
; 	
;  return i;
	.dbline -2
L22:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbend
	.area bss(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\C300\M6205A.c
_dip_switches::
	.blkb 1
	.dbsym e dip_switches _dip_switches c
_reset_counter::
	.blkb 2
	.dbsym e reset_counter _reset_counter i
; }
