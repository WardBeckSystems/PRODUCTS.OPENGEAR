	.module M6205A.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205C600\atmel\v101\M6205A.c
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205C600\atmel\v101\M6205A.c
_reset_enable::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205C600\atmel\v101\M6205A.c
	.dbsym e reset_enable _reset_enable c
_error_checker::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205C600\atmel\v101\M6205A.c
	.dbsym e error_checker _error_checker i
_error_counter_constant::
	.blkb 2
	.area idata
	.word 1000
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205C600\atmel\v101\M6205A.c
	.dbsym e error_counter_constant _error_counter_constant i
_error0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205C600\atmel\v101\M6205A.c
	.dbsym e error0 _error0 c
_sd_reset_only::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205C600\atmel\v101\M6205A.c
	.dbsym e sd_reset_only _sd_reset_only c
_dip_switch_enabled::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205C600\atmel\v101\M6205A.c
	.dbsym e dip_switch_enabled _dip_switch_enabled c
_sd_audio_stable_counter::
	.blkb 1
	.area idata
	.byte 35
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205C600\atmel\v101\M6205A.c
	.dbsym e sd_audio_stable_counter _sd_audio_stable_counter c
_audio_groups_enabled::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205C600\atmel\v101\M6205A.c
	.dbsym e audio_groups_enabled _audio_groups_enabled c
_gpi::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205C600\atmel\v101\M6205A.c
	.dbsym e gpi _gpi c
_sdi_no_lock_occurred::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205C600\atmel\v101\M6205A.c
	.dbsym e sdi_no_lock_occurred _sdi_no_lock_occurred c
_board_revision::
	.blkb 1
	.area idata
	.byte 32
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205C600\atmel\v101\M6205A.c
	.dbsym e board_revision _board_revision c
_pgpi1_status::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205C600\atmel\v101\M6205A.c
	.dbsym e pgpi1_status _pgpi1_status c
_pgpi2_status::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205C600\atmel\v101\M6205A.c
	.dbsym e pgpi2_status _pgpi2_status c
_pgpo1_active::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205C600\atmel\v101\M6205A.c
	.dbsym e pgpo1_active _pgpo1_active c
_pgpo2_active::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205C600\atmel\v101\M6205A.c
	.dbsym e pgpo2_active _pgpo2_active c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205C600\atmel\v101\M6205A.c
	.dbfunc e READ_GPI _READ_GPI fV
	.even
_READ_GPI::
	.dbline -1
	.dbline 69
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
; unsigned char gpi=0;
; unsigned char pgpi;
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
	.dbline 70
; 	gpi1_status = (GPI1_INPUT);
	lds R24,_gpi
	andi R24,2
	sts _gpi1_status,R24
	.dbline 71
; 	gpi2_status = (GPI2_INPUT);
	lds R24,_gpi
	andi R24,1
	sts _gpi2_status,R24
	.dbline 73
; 	
; 	if (gpi1_status != pgpi1_status){
	lds R2,_pgpi1_status
	lds R3,_gpi1_status
	cp R3,R2
	breq L5
X0:
	.dbline 73
	.dbline 74
; 	 	pgpi1_status = gpi1_status;
	mov R2,R3
	sts _pgpi1_status,R2
	.dbline 75
; 	 	if ((GPI1_INPUT) == 0){
	lds R2,_gpi
	sbrc R2,1
	rjmp L7
X1:
	.dbline 75
	.dbline 76
; 		   if (gpi1_pressed == NO)
	lds R2,_gpi1_pressed
	tst R2
	brne L9
X2:
	.dbline 77
; 	   	  	  gpo1_active = YES;
	ldi R24,1
	sts _gpo1_active,R24
L9:
	.dbline 78
; 		   gpi1_pressed = YES;
	ldi R24,1
	sts _gpi1_pressed,R24
	.dbline 79
; 		   gpi1_counter = 0;
	clr R2
	clr R3
	sts _gpi1_counter+1,R3
	sts _gpi1_counter,R2
	.dbline 80
; 		   gpi1_release = NO;
	sts _gpi1_release,R2
	.dbline 81
; 		   }
	xjmp L8
L7:
	.dbline 82
; 	    else{
	.dbline 83
; 	 	   if (gpi1_pressed == YES)
	lds R24,_gpi1_pressed
	cpi R24,1
	brne L11
X3:
	.dbline 84
; 		   	  gpi1_release = YES;
	ldi R24,1
	sts _gpi1_release,R24
L11:
	.dbline 85
; 		   gpi1_pressed = NO;
	clr R2
	sts _gpi1_pressed,R2
	.dbline 86
; 		   }
L8:
	.dbline 87
; 		} 
L5:
	.dbline 90
; 		
; 		
; 	 if (gpi2_status != pgpi2_status){
	lds R2,_pgpi2_status
	lds R3,_gpi2_status
	cp R3,R2
	breq L13
X4:
	.dbline 90
	.dbline 91
; 	 	pgpi2_status = gpi2_status;
	mov R2,R3
	sts _pgpi2_status,R2
	.dbline 92
; 	 	if ((GPI2_INPUT) == 0){
	lds R2,_gpi
	sbrc R2,0
	rjmp L15
X5:
	.dbline 92
	.dbline 93
; 		   if (gpi2_pressed == NO)
	lds R2,_gpi2_pressed
	tst R2
	brne L17
X6:
	.dbline 94
; 	   	  	  gpo2_active = YES;
	ldi R24,1
	sts _gpo2_active,R24
L17:
	.dbline 95
; 		   gpi2_pressed = YES;
	ldi R24,1
	sts _gpi2_pressed,R24
	.dbline 96
; 		   gpi2_counter = 0;
	clr R2
	clr R3
	sts _gpi2_counter+1,R3
	sts _gpi2_counter,R2
	.dbline 97
; 		   gpi2_release = NO;
	sts _gpi2_release,R2
	.dbline 98
; 		   }
	xjmp L16
L15:
	.dbline 99
; 	    else{
	.dbline 100
; 		   if (gpi2_pressed == YES)
	lds R24,_gpi2_pressed
	cpi R24,1
	brne L19
X7:
	.dbline 101
; 		   	  gpi2_release = YES;
	ldi R24,1
	sts _gpi2_release,R24
L19:
	.dbline 102
; 		   gpi2_pressed = NO;
	clr R2
	sts _gpi2_pressed,R2
	.dbline 103
; 		   }
L16:
	.dbline 104
; 		}
L13:
	.dbline -2
L4:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e DEBOUNCE_GPI1 _DEBOUNCE_GPI1 fV
	.even
_DEBOUNCE_GPI1::
	.dbline -1
	.dbline 108
; }
; /**************************************************************/
; void DEBOUNCE_GPI1(void)
; {
	.dbline 109
;  if (gpi1_release == YES){
	lds R24,_gpi1_release
	cpi R24,1
	brne L22
X8:
	.dbline 109
	.dbline 110
;  	if (gpi1_counter < SWITCH2_DEBOUNCE)
	lds R24,_gpi1_counter
	lds R25,_gpi1_counter+1
	cpi R24,232
	ldi R30,3
	cpc R25,R30
	brsh L24
X9:
	.dbline 111
; 	   gpi1_counter++;
	adiw R24,1
	sts _gpi1_counter+1,R25
	sts _gpi1_counter,R24
	xjmp L25
L24:
	.dbline 112
; 	else{
	.dbline 113
; 		gpi1_counter = 0;
	clr R2
	clr R3
	sts _gpi1_counter+1,R3
	sts _gpi1_counter,R2
	.dbline 114
; 		gpi1_release = NO;
	sts _gpi1_release,R2
	.dbline 115
; 		gpi1_pressed = NO;
	sts _gpi1_pressed,R2
	.dbline 116
; 		gpo1_active = NO;
	sts _gpo1_active,R2
	.dbline 117
; 		}
L25:
	.dbline 118
; 	}
L22:
	.dbline -2
L21:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e DEBOUNCE_GPI2 _DEBOUNCE_GPI2 fV
	.even
_DEBOUNCE_GPI2::
	.dbline -1
	.dbline 122
; }
; /**************************************************************/
; void DEBOUNCE_GPI2(void)
; {
	.dbline 123
;  if (gpi2_release == YES){
	lds R24,_gpi2_release
	cpi R24,1
	brne L27
X10:
	.dbline 123
	.dbline 124
;  	if (gpi2_counter < SWITCH2_DEBOUNCE)
	lds R24,_gpi2_counter
	lds R25,_gpi2_counter+1
	cpi R24,232
	ldi R30,3
	cpc R25,R30
	brsh L29
X11:
	.dbline 125
; 	   gpi2_counter++;
	adiw R24,1
	sts _gpi2_counter+1,R25
	sts _gpi2_counter,R24
	xjmp L30
L29:
	.dbline 126
; 	else{
	.dbline 127
; 		gpi2_counter = 0;
	clr R2
	clr R3
	sts _gpi2_counter+1,R3
	sts _gpi2_counter,R2
	.dbline 128
; 		gpi2_release = NO;
	sts _gpi2_release,R2
	.dbline 129
; 		gpi2_pressed = NO;
	sts _gpi2_pressed,R2
	.dbline 130
; 		gpo2_active = NO;
	sts _gpo2_active,R2
	.dbline 131
; 		}
L30:
	.dbline 132
; 	}
L27:
	.dbline -2
L26:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e READ_DIP_SWITCHES _READ_DIP_SWITCHES fV
	.even
_READ_DIP_SWITCHES::
	.dbline -1
	.dbline 139
; }
; 
; /********************************************************/
; void READ_DIP_SWITCHES(void)
; //Because Dashboard can override these settings only acknowledge
; //a state change in jumpers.
; {
	.dbline 140
;  dip_switches = DIP_SWITCHES_PIN;
	in R2,0x0
	sts _dip_switches,R2
	.dbline -2
L31:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e PROCESS_DIP_SWITCHES _PROCESS_DIP_SWITCHES fV
	.even
_PROCESS_DIP_SWITCHES::
	.dbline -1
	.dbline 146
; }
; 
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void PROCESS_DIP_SWITCHES(void)
; {
	.dbline 149
; // if (dip_switch_enabled){
;    
;    dip_switches = INVERT_DATA(dip_switches);
	lds R16,_dip_switches
	xcall _INVERT_DATA
	sts _dip_switches,R16
	.dbline 152
; //#ifdef M6205C   
; //   if ((dip_switches & BIT0) == 0)
;    	  max_programs = 4;
	ldi R24,4
	sts _max_programs,R24
	.dbline 157
; //   else
; //   	  max_programs = 8;
; //#endif
; /*#ifdef M6205CE */  
;    audio_groups_enabled = 0;
	clr R2
	sts _audio_groups_enabled,R2
	.dbline 158
;    if ((dip_switches & BIT1) != 0)
	sbrs R16,1
	rjmp L33
X12:
	.dbline 159
;    	  audio_groups_enabled += 1;
	mov R24,R2
	subi R24,255    ; addi 1
	sts _audio_groups_enabled,R24
L33:
	.dbline 160
;    if ((dip_switches & BIT0) != 0)
	lds R2,_dip_switches
	sbrs R2,0
	rjmp L35
X13:
	.dbline 161
;    	  audio_groups_enabled += 2;
	lds R24,_audio_groups_enabled
	subi R24,254    ; addi 2
	sts _audio_groups_enabled,R24
L35:
	.dbline 162
;    if (audio_groups_enabled > 4)
	ldi R24,4
	lds R2,_audio_groups_enabled
	cp R24,R2
	brsh L37
X14:
	.dbline 163
;    	  audio_groups_enabled = 4;
	sts _audio_groups_enabled,R24
L37:
	.dbline 165
; 	 		
;    if ((dip_switches & BIT5) == 0)
	lds R2,_dip_switches
	sbrc R2,5
	rjmp L39
X15:
	.dbline 166
;    	  dialnorm_settings = NO;
	clr R2
	sts _dialnorm_settings,R2
	xjmp L40
L39:
	.dbline 168
;    else
;    	  dialnorm_settings = YES;
	ldi R24,1
	sts _dialnorm_settings,R24
L40:
	.dbline 170
;   		
;    if ((dip_switches & BIT4) == 0)
	lds R2,_dip_switches
	sbrc R2,4
	rjmp L41
X16:
	.dbline 171
;    	  pcm_delay = NO;
	clr R2
	sts _pcm_delay,R2
	xjmp L42
L41:
	.dbline 173
;    else
;    	  pcm_delay = YES;
	ldi R24,1
	sts _pcm_delay,R24
L42:
	.dbline 175
;    
;    if ((dip_switches & BIT3) == 0)
	lds R2,_dip_switches
	sbrc R2,3
	rjmp L43
X17:
	.dbline 176
;    	  hd_audio_clock = NO;
	clr R2
	sts _hd_audio_clock,R2
	xjmp L44
L43:
	.dbline 178
;    else
;    	  hd_audio_clock = YES;
	ldi R24,1
	sts _hd_audio_clock,R24
L44:
	.dbline -2
L32:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e SD_RESET _SD_RESET fV
	.even
_SD_RESET::
	.dbline -1
	.dbline 186
;   
; //#endif
; 	  
; //   }  
; }
; /*****************************************************************************/
; void SD_RESET(void)
; {
	.dbline 187
;   if (smpte)
	lds R2,_smpte
	tst R2
	breq L46
X18:
	.dbline 188
;   {
	.dbline 189
;     if ((reset_enable == YES) && (reset_counter != 0))
	lds R24,_reset_enable
	cpi R24,1
	brne L48
X19:
	lds R2,_reset_counter
	lds R3,_reset_counter+1
	tst R2
	brne X20
	tst R3
	breq L48
X20:
	.dbline 190
; 	{
	.dbline 191
;    	  reset_counter--;
	movw R24,R2
	sbiw R24,1
	sts _reset_counter+1,R25
	sts _reset_counter,R24
	.dbline 192
; 	  sd_audio_stable_counter = SD_AUDIO_STABLE_COUNTER_CONSTANT;
	ldi R24,35
	sts _sd_audio_stable_counter,R24
	.dbline 194
; 	  //SHARC_RESET(100);
; 	  SD_RESET_ACTIVE;
	cbi 0x8,3
	.dbline 195
; 	  if (sd_reset_only == NO)
	lds R2,_sd_reset_only
	tst R2
	brne L50
X21:
	.dbline 196
; 	    (SHARC_RESET_PORT) &= ~(sharc_reset);	  // reset the SHARC
	cbi 0x5,3
L50:
	.dbline 197
; 	  sd_reset_only = NO;
	clr R2
	sts _sd_reset_only,R2
	.dbline 198
; 	}
	xjmp L47
L48:
	.dbline 200
;     else
; 	{
	.dbline 201
;       if (reset_enable == YES)
	lds R24,_reset_enable
	cpi R24,1
	brne L52
X22:
	.dbline 202
; 	  {
	.dbline 207
; 		#ifdef CAT552_MAP_ERROR_ENABLED
;  		dolby_error_check_complete = NO;
; 		#endif
; 		//NOP();
;   	  }
L52:
	.dbline 209
; 	  
; 	  (SHARC_RESET_PORT) |= (sharc_reset);		  // take the SHARC out of reset
	sbi 0x5,3
	.dbline 210
;    	  SD_RESET_INACTIVE;
	sbi 0x8,3
	.dbline 212
; 	  //wait(100);
; 	  reset_enable = NO;
	clr R2
	sts _reset_enable,R2
	.dbline 213
; 	  reset_counter = RESET_VECTOR_CONSTANT;
	ldi R24,2
	ldi R25,0
	sts _reset_counter+1,R25
	sts _reset_counter,R24
	.dbline 214
; 	}
	.dbline 215
;   }
	xjmp L47
L46:
	.dbline 217
;   else
;   {
	.dbline 218
;    	reset_counter = RESET_VECTOR_CONSTANT;
	ldi R24,2
	ldi R25,0
	sts _reset_counter+1,R25
	sts _reset_counter,R24
	.dbline 219
;   }
L47:
	.dbline -2
L45:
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
	.dbline 223
; }					
; /******************************************************************/
; unsigned char VOLUME_Table(unsigned char most_significant, unsigned char least_significant)
; {
	.dbline 224
;  unsigned char result=0;
	clr R20
	.dbline 225
;  unsigned int data=0;
	.dbline 227
;  
;  data = most_significant << 8;
	mov R10,R12
	clr R11
	mov R11,R10
	clr R10
	.dbline 228
;  data = data | least_significant;
	mov R2,R22
	clr R3
	or R10,R2
	or R11,R3
	.dbline 230
;  
;  if (most_significant == 0xFF){
	mov R24,R12
	cpi R24,255
	brne L55
X23:
	.dbline 230
	.dbline 231
;  	data = INVERT_DATA(data);
	mov R16,R10
	xcall _INVERT_DATA
	mov R10,R16
	clr R11
	.dbline 232
; 	data++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 233
; 	result = 60 - data;
	ldi R20,60
	sub R20,R24
	sbc R21,R25
	.dbline 234
; 	}
	xjmp L56
L55:
	.dbline 235
;  else if (least_significant == 0)
	tst R22
	brne L57
X24:
	.dbline 236
;  	result = 60;
	ldi R20,60
	xjmp L58
L57:
	.dbline 238
;  else //if (data > 0)
;     result = least_significant + 60;
	mov R20,R22
	subi R20,196    ; addi 60
L58:
L56:
	.dbline 240
; 
;  return result;
	mov R16,R20
	.dbline -2
L54:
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
	.dbline 248
; }	 
; /*********************************************************************/
; // data = the current status of the REGISTER that contains the ALIGNMENT DATA
; // returns the 1 if data is correct, 0 if incorrect
; // e.g. ERROR=ALIGNMENT_CHECK();
; 
; unsigned char ALTERA_ALIGNMENT_CHECK(void)
; {
	.dbline 249
;  unsigned char i = 0;
	clr R16
	.dbline 251
;  
;  if ((ALTERA_BUFFER_in[0] == ALIGNED_DATA0) && (ALTERA_BUFFER_in[1] == ALIGNED_DATA1) && (ALTERA_BUFFER_in[2] == ALIGNED_DATA2) && (ALTERA_BUFFER_in[3] == ALIGNED_DATA3)){
	lds R24,_ALTERA_BUFFER_in
	cpi R24,83
	brne L60
X25:
	lds R24,_ALTERA_BUFFER_in+1
	cpi R24,89
	brne L60
X26:
	lds R24,_ALTERA_BUFFER_in+2
	cpi R24,78
	brne L60
X27:
	lds R24,_ALTERA_BUFFER_in+3
	cpi R24,67
	brne L60
X28:
	.dbline 251
	.dbline 253
;  //if ((ALTERA_BUFFER_in[28] & (BIT7|BIT6)) == (BIT7|BIT6)){
;  	i = 0;
	.dbline 254
; 	error_checker = 0;
	clr R2
	clr R3
	sts _error_checker+1,R3
	sts _error_checker,R2
	.dbline 255
; 	error_counter_constant = ERROR_COUNTER1;
	ldi R24,1000
	ldi R25,3
	sts _error_counter_constant+1,R25
	sts _error_counter_constant,R24
	.dbline 256
; 	data_sync_verified = YES;
	ldi R24,1
	sts _data_sync_verified,R24
	.dbline 257
; 	} 	 				 
	xjmp L61
L60:
	.dbline 258
;  else if (error_checker <= error_counter_constant)
	lds R2,_error_counter_constant
	lds R3,_error_counter_constant+1
	lds R4,_error_checker
	lds R5,_error_checker+1
	cp R2,R4
	cpc R3,R5
	brlo L65
X29:
	.dbline 259
;  	error_checker++;
	movw R24,R4
	adiw R24,1
	sts _error_checker+1,R25
	sts _error_checker,R24
	xjmp L66
L65:
	.dbline 260
;  else{
	.dbline 261
;  	i = 1;					 // an error has occurred
	ldi R16,1
	.dbline 262
; 	error_checker = 0;
	clr R2
	clr R3
	sts _error_checker+1,R3
	sts _error_checker,R2
	.dbline 263
; 	error_counter_constant = ERROR_COUNTER1;
	ldi R24,1000
	ldi R25,3
	sts _error_counter_constant+1,R25
	sts _error_counter_constant,R24
	.dbline 264
; 	data_sync_verified = NO;
	sts _data_sync_verified,R2
	.dbline 265
; 	}
L66:
L61:
	.dbline 268
; 	
; 	
;  return i;
	.dbline -2
L59:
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
	.dbline 274
; }
; void SHIFT_OUT(unsigned char data_out);
; 
; /********************************************************************/
; void SHIFT_OUT(unsigned char data_out)
; {
	.dbline 277
;  unsigned char i;
;  
;  SHIFT_STROBE_LOW;
	cbi 0xe,7
	.dbline 278
;  SHIFT_CLOCK_LOW;		  	  	  // have clock low
	cbi 0xe,5
	.dbline 280
;  
;  for (i=0;i<BIT_COUNTER;i++) 	  			  //BIT COUNTER = 8
	clr R20
	xjmp L71
L68:
	.dbline 281
;  {
	.dbline 282
;   if ((data_out & BIT7) == 0)
	sbrc R16,7
	rjmp L72
X30:
	.dbline 283
;   	 SHIFT_DATA_WRITE_LOW;		   	      // send 0 for data
	cbi 0xe,6
	xjmp L73
L72:
	.dbline 285
;   else
;   	 SHIFT_DATA_WRITE_HIGH;			  // send 1 for data
	sbi 0xe,6
L73:
	.dbline 287
;   
;   data_out = data_out << 1;	 	  // left shift 1 place
	lsl R16
	.dbline 289
; 
;   SHIFT_CLOCK_HIGH;
	sbi 0xe,5
	.dbline 290
;   SHIFT_CLOCK_LOW;
	cbi 0xe,5
	.dbline 291
;   }
L69:
	.dbline 280
	inc R20
L71:
	.dbline 280
	cpi R20,8
	brlo L68
X31:
	.dbline 293
;   
;   SHIFT_STROBE_HIGH;
	sbi 0xe,7
	.dbline -2
L67:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r i 20 c
	.dbsym r data_out 16 c
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205C600\atmel\v101\M6205A.c
_gpi2_counter::
	.blkb 2
	.dbsym e gpi2_counter _gpi2_counter i
_gpi1_counter::
	.blkb 2
	.dbsym e gpi1_counter _gpi1_counter i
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
_gpi2_status::
	.blkb 1
	.dbsym e gpi2_status _gpi2_status c
_gpi1_status::
	.blkb 1
	.dbsym e gpi1_status _gpi1_status c
_gpo2_active::
	.blkb 1
	.dbsym e gpo2_active _gpo2_active c
_gpo1_active::
	.blkb 1
	.dbsym e gpo1_active _gpo1_active c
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
