	.module M6205A.c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\V106-N~1\M6205A.c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\V106-N~1\M6205A.c
_reset_enable::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\V106-N~1\M6205A.c
	.dbsym e reset_enable _reset_enable c
_error_checker::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\V106-N~1\M6205A.c
	.dbsym e error_checker _error_checker i
_error_counter_constant::
	.blkb 2
	.area idata
	.word 1000
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\V106-N~1\M6205A.c
	.dbsym e error_counter_constant _error_counter_constant i
_error0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\V106-N~1\M6205A.c
	.dbsym e error0 _error0 c
_sd_reset_only::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\V106-N~1\M6205A.c
	.dbsym e sd_reset_only _sd_reset_only c
_dip_switch_enabled::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\V106-N~1\M6205A.c
	.dbsym e dip_switch_enabled _dip_switch_enabled c
_sd_audio_stable_counter::
	.blkb 2
	.area idata
	.word 35
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\V106-N~1\M6205A.c
	.dbsym e sd_audio_stable_counter _sd_audio_stable_counter i
_audio_groups_enabled::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\V106-N~1\M6205A.c
	.dbsym e audio_groups_enabled _audio_groups_enabled c
_gpi::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\V106-N~1\M6205A.c
	.dbsym e gpi _gpi c
_sdi_no_lock_occurred::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\V106-N~1\M6205A.c
	.dbsym e sdi_no_lock_occurred _sdi_no_lock_occurred c
_board_revision::
	.blkb 1
	.area idata
	.byte 32
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\V106-N~1\M6205A.c
	.dbsym e board_revision _board_revision c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\V106-N~1\M6205A.c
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
; #define  DIP_SWITCHES_PIN2			PINC
; 
; 
; #define ERROR_COUNTER				1000
; #define ERROR_COUNTER1				1000
; 
; 
; unsigned char reset_enable = NO;
; unsigned int reset_counter;
; unsigned char dip_switches, dip_switches2;
; unsigned int error_checker = 0;
; unsigned int error_counter_constant = ERROR_COUNTER;
; unsigned char error0 = 0;
; 
; unsigned char sd_reset_only = NO;
; unsigned char dip_switch_enabled= YES;
; unsigned int sd_audio_stable_counter = SD_AUDIO_STABLE_COUNTER_CONSTANT;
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
	.dbline 70
; 	gpi1_status = (GPI1_INPUT);
	lds R24,_gpi
	andi R24,1
	sts _gpi1_status,R24
	.dbline 71
; 	gpi2_status = (GPI2_INPUT);
	lds R24,_gpi
	andi R24,2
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
	sbrc R2,0
	rjmp L7
X1:
	.dbline 75
	.dbline 76
; 		   if (gpi1_pressed == NO){
	lds R2,_gpi1_pressed
	tst R2
	brne L9
X2:
	.dbline 76
	.dbline 77
; 		   	  if (gpo1_active == YES){
	lds R24,_gpo1_active
	cpi R24,1
	brne L11
X3:
	.dbline 77
	.dbline 78
; 		   	  	 gpo1_active = NO;
	clr R2
	sts _gpo1_active,R2
	.dbline 79
; 				 }
	xjmp L12
L11:
	.dbline 80
; 		      else{
	.dbline 81
; 		   	  	  gpo1_active = YES;
	ldi R24,1
	sts _gpo1_active,R24
	.dbline 82
; 				  }
L12:
	.dbline 83
; 		   	  }
L9:
	.dbline 84
; 		   gpi1_pressed = YES;
	ldi R24,1
	sts _gpi1_pressed,R24
	.dbline 85
; 		   }
	xjmp L8
L7:
	.dbline 86
; 	    else{
	.dbline 87
; 	 	   if (gpi1_pressed == YES)
	lds R24,_gpi1_pressed
	cpi R24,1
	brne L13
X4:
	.dbline 88
; 		   	  gpi1_release = YES;
	ldi R24,1
	sts _gpi1_release,R24
L13:
	.dbline 89
; 		   }
L8:
	.dbline 90
; 		} 
L5:
	.dbline 93
; 		
; 		
; 	 if (gpi2_status != pgpi2_status){
	lds R2,_pgpi2_status
	lds R3,_gpi2_status
	cp R3,R2
	breq L15
X5:
	.dbline 93
	.dbline 94
; 	 	pgpi2_status = gpi2_status;
	mov R2,R3
	sts _pgpi2_status,R2
	.dbline 95
; 	 	if ((GPI2_INPUT) == 0){
	lds R2,_gpi
	sbrc R2,1
	rjmp L17
X6:
	.dbline 95
	.dbline 96
; 		   if (gpi2_pressed == NO){
	lds R2,_gpi2_pressed
	tst R2
	brne L19
X7:
	.dbline 96
	.dbline 97
; 		   	  if (gpo2_active == YES){
	lds R24,_gpo2_active
	cpi R24,1
	brne L21
X8:
	.dbline 97
	.dbline 98
; 		   	  	 gpo2_active = NO;
	clr R2
	sts _gpo2_active,R2
	.dbline 99
; 				 }
	xjmp L22
L21:
	.dbline 100
; 		      else{
	.dbline 101
; 		   	  	  gpo2_active = YES;
	ldi R24,1
	sts _gpo2_active,R24
	.dbline 102
; 				  }
L22:
	.dbline 103
; 		   	  }
L19:
	.dbline 104
; 		   gpi2_pressed = YES;
	ldi R24,1
	sts _gpi2_pressed,R24
	.dbline 106
; 		   //GPI2_TALLEY_ON;
; 		   }
	xjmp L18
L17:
	.dbline 107
; 	    else{
	.dbline 109
; 	 	   //gpi2_active = NO;
; 		   if (gpi2_pressed == YES)
	lds R24,_gpi2_pressed
	cpi R24,1
	brne L23
X9:
	.dbline 110
; 		   	  gpi2_release = YES;
	ldi R24,1
	sts _gpi2_release,R24
L23:
	.dbline 112
; 		   //GPI2_TALLEY_OFF;
; 		   }
L18:
	.dbline 113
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
	.dbline 117
; }
; /**************************************************************/
; void DEBOUNCE_GPI1(void)
; {
	.dbline 118
;  if (gpi1_release == YES){
	lds R24,_gpi1_release
	cpi R24,1
	brne L26
X10:
	.dbline 118
	.dbline 119
;  	if (gpi1_counter < SWITCH2_DEBOUNCE)
	lds R24,_gpi1_counter
	cpi R24,100
	brsh L28
X11:
	.dbline 120
; 	   gpi1_counter++;
	subi R24,255    ; addi 1
	sts _gpi1_counter,R24
	xjmp L29
L28:
	.dbline 121
; 	else{
	.dbline 122
; 		gpi1_counter = 0;
	clr R2
	sts _gpi1_counter,R2
	.dbline 123
; 		gpi1_release = NO;
	sts _gpi1_release,R2
	.dbline 124
; 		gpi1_pressed = NO;
	sts _gpi1_pressed,R2
	.dbline 125
; 		}
L29:
	.dbline 126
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
	.dbline 130
; }
; /**************************************************************/
; void DEBOUNCE_GPI2(void)
; {
	.dbline 131
;  if (gpi2_release == YES){
	lds R24,_gpi2_release
	cpi R24,1
	brne L31
X12:
	.dbline 131
	.dbline 132
;  	if (gpi2_counter < SWITCH2_DEBOUNCE)
	lds R24,_gpi2_counter
	cpi R24,100
	brsh L33
X13:
	.dbline 133
; 	   gpi2_counter++;
	subi R24,255    ; addi 1
	sts _gpi2_counter,R24
	xjmp L34
L33:
	.dbline 134
; 	else{
	.dbline 135
; 		gpi2_counter = 0;
	clr R2
	sts _gpi2_counter,R2
	.dbline 136
; 		gpi2_release = NO;
	sts _gpi2_release,R2
	.dbline 137
; 		gpi2_pressed = NO;
	sts _gpi2_pressed,R2
	.dbline 138
; 		}
L34:
	.dbline 139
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
	.dbline 147
; }
; #endif
; 
; /********************************************************/
; void READ_DIP_SWITCHES(void)
; //Because Dashboard can override these settings only acknowledge
; //a state change in jumpers.
; {
	.dbline 148
;  dip_switches = DIP_SWITCHES_PIN;
	in R2,0x0
	sts _dip_switches,R2
	.dbline 149
;  dip_switches2 = MIRROR(DIP_SWITCHES_PIN2);
	in R16,0x6
	xcall _MIRROR
	sts _dip_switches2,R16
	.dbline -2
L35:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e PROCESS_DIP_SWITCHES _PROCESS_DIP_SWITCHES fV
;           temp -> R20
	.even
_PROCESS_DIP_SWITCHES::
	st -y,R20
	.dbline -1
	.dbline 155
; }
; 
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void PROCESS_DIP_SWITCHES(void)
; {
	.dbline 159
;  unsigned char temp;
; // if (dip_switch_enabled){
;    
;    dip_switches = INVERT_DATA(dip_switches);
	lds R16,_dip_switches
	xcall _INVERT_DATA
	sts _dip_switches,R16
	.dbline 160
;    dip_switches2 = INVERT_DATA(dip_switches2);
	lds R16,_dip_switches2
	xcall _INVERT_DATA
	sts _dip_switches2,R16
	.dbline 162
; 
;    audio_groups_enabled = 0;
	clr R2
	sts _audio_groups_enabled,R2
	.dbline 163
;    if ((dip_switches & BIT1) != 0)
	lds R2,_dip_switches
	sbrs R2,1
	rjmp L37
X14:
	.dbline 164
;    	  audio_groups_enabled += 1;
	lds R24,_audio_groups_enabled
	subi R24,255    ; addi 1
	sts _audio_groups_enabled,R24
L37:
	.dbline 165
;    if ((dip_switches & BIT0) != 0)
	lds R2,_dip_switches
	sbrs R2,0
	rjmp L39
X15:
	.dbline 166
;    	  audio_groups_enabled += 2;
	lds R24,_audio_groups_enabled
	subi R24,254    ; addi 2
	sts _audio_groups_enabled,R24
L39:
	.dbline 167
;    if (audio_groups_enabled > 4)
	ldi R24,4
	lds R2,_audio_groups_enabled
	cp R24,R2
	brsh L41
X16:
	.dbline 168
;    	  audio_groups_enabled = 4;
	sts _audio_groups_enabled,R24
L41:
	.dbline 170
; 	 		
;    if ((dip_switches & BIT5) == 0)
	lds R2,_dip_switches
	sbrc R2,5
	rjmp L43
X17:
	.dbline 171
;    	  dialnorm_settings = NO;
	clr R2
	sts _dialnorm_settings,R2
	xjmp L44
L43:
	.dbline 173
;    else
;    	  dialnorm_settings = YES;
	ldi R24,1
	sts _dialnorm_settings,R24
L44:
	.dbline 175
;   		
;    if ((dip_switches & BIT4) == 0)
	lds R2,_dip_switches
	sbrc R2,4
	rjmp L45
X18:
	.dbline 176
;    	  pcm_delay = NO;
	clr R2
	sts _pcm_delay,R2
	xjmp L46
L45:
	.dbline 178
;    else
;    	  pcm_delay = YES;
	ldi R24,1
	sts _pcm_delay,R24
L46:
	.dbline 180
;    
;    if ((dip_switches & BIT3) == 0)
	lds R2,_dip_switches
	sbrc R2,3
	rjmp L47
X19:
	.dbline 181
;    	  hd_audio_clock = NO;
	clr R2
	sts _hd_audio_clock,R2
	xjmp L48
L47:
	.dbline 183
;    else
;    	  hd_audio_clock = YES;
	ldi R24,1
	sts _hd_audio_clock,R24
L48:
	.dbline 185
;   
;    metadata_delay = 0;
	clr R2
	sts _metadata_delay,R2
	.dbline 186
;    if ((dip_switches2 & BIT3) != 0)
	lds R2,_dip_switches2
	sbrs R2,3
	rjmp L49
X20:
	.dbline 187
;    	  metadata_delay += 1;
	lds R24,_metadata_delay
	subi R24,255    ; addi 1
	sts _metadata_delay,R24
L49:
	.dbline 188
;    if ((dip_switches2 & BIT2) != 0)
	lds R2,_dip_switches2
	sbrs R2,2
	rjmp L51
X21:
	.dbline 189
;    	  metadata_delay += 2;
	lds R24,_metadata_delay
	subi R24,254    ; addi 2
	sts _metadata_delay,R24
L51:
	.dbline 190
;    if ((dip_switches2 & BIT1) != 0)
	lds R2,_dip_switches2
	sbrs R2,1
	rjmp L53
X22:
	.dbline 191
;    	  metadata_delay += 4;
	lds R24,_metadata_delay
	subi R24,252    ; addi 4
	sts _metadata_delay,R24
L53:
	.dbline 192
;    if (metadata_delay > 7)
	ldi R24,7
	lds R2,_metadata_delay
	cp R24,R2
	brsh L55
X23:
	.dbline 193
;    	  metadata_delay = 7;
	sts _metadata_delay,R24
L55:
	.dbline 196
;    
;    //temp = metadata_delay;
;    if (metadata_delay == 0)
	lds R2,_metadata_delay
	tst R2
	brne L57
X24:
	.dbline 197
;    	  temp = 0;
	clr R20
L57:
	.dbline 198
;    if (metadata_delay == 1)
	lds R24,_metadata_delay
	cpi R24,1
	brne L59
X25:
	.dbline 199
;    	  temp = 7;
	ldi R20,7
L59:
	.dbline 200
;    if (metadata_delay == 2)
	lds R24,_metadata_delay
	cpi R24,2
	brne L61
X26:
	.dbline 201
;    	  temp = 6;
	ldi R20,6
L61:
	.dbline 202
;    if (metadata_delay == 3)
	lds R24,_metadata_delay
	cpi R24,3
	brne L63
X27:
	.dbline 203
;    	  temp = 5;
	ldi R20,5
L63:
	.dbline 204
;    if (metadata_delay == 4)
	lds R24,_metadata_delay
	cpi R24,4
	brne L65
X28:
	.dbline 205
;    	  temp = 4;
	ldi R20,4
L65:
	.dbline 206
;    if (metadata_delay == 5)
	lds R24,_metadata_delay
	cpi R24,5
	brne L67
X29:
	.dbline 207
;    	  temp = 3;
	ldi R20,3
L67:
	.dbline 208
;    if (metadata_delay == 6)
	lds R24,_metadata_delay
	cpi R24,6
	brne L69
X30:
	.dbline 209
;    	  temp = 2;
	ldi R20,2
L69:
	.dbline 210
;    if (metadata_delay == 7)
	lds R24,_metadata_delay
	cpi R24,7
	brne L71
X31:
	.dbline 211
;    	  temp = 1;
	ldi R20,1
L71:
	.dbline 213
; 
; 	dip_switches2 = temp;
	sts _dip_switches2,R20
	.dbline -2
L36:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r temp 20 c
	.dbend
	.dbfunc e SD_RESET _SD_RESET fV
	.even
_SD_RESET::
	.dbline -1
	.dbline 217
; }
; /*****************************************************************************/
; void SD_RESET(void)
; {
	.dbline 218
;  if (smpte){
	lds R2,_smpte
	tst R2
	brne X37
	xjmp L74
X37:
X32:
	.dbline 218
	.dbline 219
;    if ((reset_enable == YES) && (reset_counter != 0)){
	lds R24,_reset_enable
	cpi R24,1
	brne L76
X33:
	lds R2,_reset_counter
	lds R3,_reset_counter+1
	tst R2
	brne X34
	tst R3
	breq L76
X34:
	.dbline 219
	.dbline 220
;    	  reset_counter--;
	movw R24,R2
	sbiw R24,1
	sts _reset_counter+1,R25
	sts _reset_counter,R24
	.dbline 221
; 	  sd_audio_stable_counter = SD_AUDIO_STABLE_COUNTER_CONSTANT;
	ldi R24,35
	ldi R25,0
	sts _sd_audio_stable_counter+1,R25
	sts _sd_audio_stable_counter,R24
	.dbline 223
; 	  //SHARC_RESET(100);
; 	  SD_RESET_ACTIVE;
	cbi 0x8,3
	.dbline 224
; 	  if (sd_reset_only == NO)
	lds R2,_sd_reset_only
	tst R2
	brne L78
X35:
	.dbline 225
; 	  	 (SHARC_RESET_PORT) &= ~(sharc_reset);	  // reset the SHARC
	cbi 0x5,3
L78:
	.dbline 226
; 	  sd_reset_only = NO;
	clr R2
	sts _sd_reset_only,R2
	.dbline 227
; 	  }
	xjmp L75
L76:
	.dbline 228
;    else{
	.dbline 229
;       if (reset_enable == YES){
	lds R24,_reset_enable
	cpi R24,1
	brne L80
X36:
	.dbline 229
	.dbline 231
; 		#ifdef CAT552_MAP_ERROR_ENABLED
;  		dolby_error_check_complete = NO;
	clr R2
	sts _dolby_error_check_complete,R2
	.dbline 232
; 		dolby_audio_cat_error_counter = 0;
	clr R3
	sts _dolby_audio_cat_error_counter+1,R3
	sts _dolby_audio_cat_error_counter,R2
	.dbline 233
; 		dolby_audio_cat_not_error_counter = 0;
	sts _dolby_audio_cat_not_error_counter+1,R3
	sts _dolby_audio_cat_not_error_counter,R2
	.dbline 234
; 		dolby_audio_cat_error = NO;
	sts _dolby_audio_cat_error,R2
	.dbline 236
; 		#endif
;   		}
L80:
	.dbline 238
; 	  
; 	  (SHARC_RESET_PORT) |= (sharc_reset);		  // take the SHARC out of reset
	sbi 0x5,3
	.dbline 239
;    	  SD_RESET_INACTIVE;
	sbi 0x8,3
	.dbline 241
; 	  //wait(100);
; 	  reset_enable = NO;
	clr R2
	sts _reset_enable,R2
	.dbline 242
; 	  reset_counter = RESET_VECTOR_CONSTANT;
	ldi R24,2
	ldi R25,0
	sts _reset_counter+1,R25
	sts _reset_counter,R24
	.dbline 243
; 	  }
	.dbline 244
;    }
	xjmp L75
L74:
	.dbline 245
;  else{
	.dbline 246
;    	reset_counter = RESET_VECTOR_CONSTANT;
	ldi R24,2
	ldi R25,0
	sts _reset_counter+1,R25
	sts _reset_counter,R24
	.dbline 247
; 	}
L75:
	.dbline -2
L73:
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
	.dbline 251
; }					
; /******************************************************************/
; unsigned char VOLUME_Table(unsigned char most_significant, unsigned char least_significant)
; {
	.dbline 252
;  unsigned char result=0;
	clr R20
	.dbline 253
;  unsigned int data=0;
	.dbline 255
;  
;  data = most_significant << 8;
	mov R10,R12
	clr R11
	mov R11,R10
	clr R10
	.dbline 256
;  data = data | least_significant;
	mov R2,R22
	clr R3
	or R10,R2
	or R11,R3
	.dbline 258
;  
;  if (most_significant == 0xFF){
	mov R24,R12
	cpi R24,255
	brne L83
X38:
	.dbline 258
	.dbline 259
;  	data = INVERT_DATA(data);
	mov R16,R10
	xcall _INVERT_DATA
	mov R10,R16
	clr R11
	.dbline 260
; 	data++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 261
; 	result = 60 - data;
	ldi R20,60
	sub R20,R24
	sbc R21,R25
	.dbline 262
; 	}
	xjmp L84
L83:
	.dbline 263
;  else if (least_significant == 0)
	tst R22
	brne L85
X39:
	.dbline 264
;  	result = 60;
	ldi R20,60
	xjmp L86
L85:
	.dbline 266
;  else //if (data > 0)
;     result = least_significant + 60;
	mov R20,R22
	subi R20,196    ; addi 60
L86:
L84:
	.dbline 268
; 
;  return result;
	mov R16,R20
	.dbline -2
L82:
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
	.dbline 276
; }	 
; /*********************************************************************/
; // data = the current status of the REGISTER that contains the ALIGNMENT DATA
; // returns the 1 if data is correct, 0 if incorrect
; // e.g. ERROR=ALIGNMENT_CHECK();
; 
; unsigned char ALTERA_ALIGNMENT_CHECK(void)
; {
	.dbline 277
;  unsigned char i = 0;
	clr R16
	.dbline 279
;  
;  if ((ALTERA_BUFFER_in[0] == ALIGNED_DATA0) && (ALTERA_BUFFER_in[1] == ALIGNED_DATA1) && (ALTERA_BUFFER_in[2] == ALIGNED_DATA2) && (ALTERA_BUFFER_in[3] == ALIGNED_DATA3)){
	lds R24,_ALTERA_BUFFER_in
	cpi R24,83
	brne L88
X40:
	lds R24,_ALTERA_BUFFER_in+1
	cpi R24,89
	brne L88
X41:
	lds R24,_ALTERA_BUFFER_in+2
	cpi R24,78
	brne L88
X42:
	lds R24,_ALTERA_BUFFER_in+3
	cpi R24,67
	brne L88
X43:
	.dbline 279
	.dbline 281
;  //if ((ALTERA_BUFFER_in[28] & (BIT7|BIT6)) == (BIT7|BIT6)){
;  	i = 0;
	.dbline 282
; 	error_checker = 0;
	clr R2
	clr R3
	sts _error_checker+1,R3
	sts _error_checker,R2
	.dbline 283
; 	error_counter_constant = ERROR_COUNTER1;
	ldi R24,1000
	ldi R25,3
	sts _error_counter_constant+1,R25
	sts _error_counter_constant,R24
	.dbline 284
; 	data_sync_verified = YES;
	ldi R24,1
	sts _data_sync_verified,R24
	.dbline 285
; 	} 	 				 
	xjmp L89
L88:
	.dbline 286
;  else if (error_checker <= error_counter_constant)
	lds R2,_error_counter_constant
	lds R3,_error_counter_constant+1
	lds R4,_error_checker
	lds R5,_error_checker+1
	cp R2,R4
	cpc R3,R5
	brlo L93
X44:
	.dbline 287
;  	error_checker++;
	movw R24,R4
	adiw R24,1
	sts _error_checker+1,R25
	sts _error_checker,R24
	xjmp L94
L93:
	.dbline 288
;  else{
	.dbline 289
;  	i = 1;					 // an error has occurred
	ldi R16,1
	.dbline 290
; 	error_checker = 0;
	clr R2
	clr R3
	sts _error_checker+1,R3
	sts _error_checker,R2
	.dbline 291
; 	error_counter_constant = ERROR_COUNTER1;
	ldi R24,1000
	ldi R25,3
	sts _error_counter_constant+1,R25
	sts _error_counter_constant,R24
	.dbline 292
; 	data_sync_verified = NO;
	sts _data_sync_verified,R2
	.dbline 293
; 	}
L94:
L89:
	.dbline 296
; 	
; 	
;  return i;
	.dbline -2
L87:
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
	.dbline 303
; }
; 
; void SHIFT_OUT(unsigned char data_out);
; 
; /********************************************************************/
; void SHIFT_OUT(unsigned char data_out)
; {
	.dbline 306
;  unsigned char i;
;  
;  SHIFT_STROBE_LOW;
	cbi 0xe,7
	.dbline 307
;  SHIFT_CLOCK_LOW;		  	  	  // have clock low
	cbi 0xe,5
	.dbline 309
;  
;  for (i=0;i<BIT_COUNTER;i++) 	  			  //BIT COUNTER = 8
	clr R20
	xjmp L99
L96:
	.dbline 310
;  {
	.dbline 311
;   if ((data_out & BIT7) == 0)
	sbrc R16,7
	rjmp L100
X45:
	.dbline 312
;   	 SHIFT_DATA_WRITE_LOW;		   	      // send 0 for data
	cbi 0xe,6
	xjmp L101
L100:
	.dbline 314
;   else
;   	 SHIFT_DATA_WRITE_HIGH;			  // send 1 for data
	sbi 0xe,6
L101:
	.dbline 316
;   
;   data_out = data_out << 1;	 	  // left shift 1 place
	lsl R16
	.dbline 318
; 
;   SHIFT_CLOCK_HIGH;
	sbi 0xe,5
	.dbline 319
;   SHIFT_CLOCK_LOW;
	cbi 0xe,5
	.dbline 320
;   }
L97:
	.dbline 309
	inc R20
L99:
	.dbline 309
	cpi R20,8
	brlo L96
X46:
	.dbline 322
;   
;   SHIFT_STROBE_HIGH;
	sbi 0xe,7
	.dbline -2
L95:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r i 20 c
	.dbsym r data_out 16 c
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\V106-N~1\M6205A.c
_gpi2_counter::
	.blkb 1
	.dbsym e gpi2_counter _gpi2_counter c
_gpi1_counter::
	.blkb 1
	.dbsym e gpi1_counter _gpi1_counter c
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
_gpo2_active::
	.blkb 1
	.dbsym e gpo2_active _gpo2_active c
_gpo1_active::
	.blkb 1
	.dbsym e gpo1_active _gpo1_active c
_sd_audio_stable::
	.blkb 1
	.dbsym e sd_audio_stable _sd_audio_stable c
_dip_switches2::
	.blkb 1
	.dbsym e dip_switches2 _dip_switches2 c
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
