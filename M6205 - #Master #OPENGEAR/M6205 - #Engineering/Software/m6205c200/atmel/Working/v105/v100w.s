	.module v100w.c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c200\atmel\v105Working\v100w.c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c200\atmel\v105Working\v100w.c
_mod_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c200\atmel\v105Working\v100w.c
	.dbsym e mod_address _mod_address c
_dialnorm_counter::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c200\atmel\v105Working\v100w.c
	.dbsym e dialnorm_counter _dialnorm_counter c
_slot_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c200\atmel\v105Working\v100w.c
	.dbsym e slot_address _slot_address c
_pslot_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c200\atmel\v105Working\v100w.c
	.dbsym e pslot_address _pslot_address c
_speaker_mute::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c200\atmel\v105Working\v100w.c
	.dbsym e speaker_mute _speaker_mute c
_volume_level::
	.blkb 1
	.area idata
	.byte 30
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c200\atmel\v105Working\v100w.c
	.dbsym e volume_level _volume_level c
_SD_ch1_sample_count::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c200\atmel\v105Working\v100w.c
	.dbsym e SD_ch1_sample_count _SD_ch1_sample_count c
_SD_ch2_sample_count::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c200\atmel\v105Working\v100w.c
	.dbsym e SD_ch2_sample_count _SD_ch2_sample_count c
_SD_ch3_sample_count::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c200\atmel\v105Working\v100w.c
	.dbsym e SD_ch3_sample_count _SD_ch3_sample_count c
_SD_ch4_sample_count::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c200\atmel\v105Working\v100w.c
	.dbsym e SD_ch4_sample_count _SD_ch4_sample_count c
_audio_sync_error_checker::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c200\atmel\v105Working\v100w.c
	.dbsym e audio_sync_error_checker _audio_sync_error_checker i
_audio_sync_error_counter_constant::
	.blkb 2
	.area idata
	.word 40
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c200\atmel\v105Working\v100w.c
	.dbsym e audio_sync_error_counter_constant _audio_sync_error_counter_constant i
_error1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c200\atmel\v105Working\v100w.c
	.dbsym e error1 _error1 c
_sd_clock_phase_error_checker::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c200\atmel\v105Working\v100w.c
	.dbsym e sd_clock_phase_error_checker _sd_clock_phase_error_checker i
_sd_clock_phase_error_counter_constant::
	.blkb 2
	.area idata
	.word 2
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c200\atmel\v105Working\v100w.c
	.dbsym e sd_clock_phase_error_counter_constant _sd_clock_phase_error_counter_constant i
_error2::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c200\atmel\v105Working\v100w.c
	.dbsym e error2 _error2 c
_global_reset_error_checker::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c200\atmel\v105Working\v100w.c
	.dbsym e global_reset_error_checker _global_reset_error_checker i
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c200\atmel\v105Working\v100w.c
	.dbfunc e wait _wait fV
;           time -> R16,R17
	.even
_wait::
	.dbline -1
	.dbline 138
; //ICC-AVR V7 
; // Target : AT90CAN128 VIA ATMEGA128 WIZARD
; // Crystal: 8.0000Mhz
; // PRODUCT: OPEN GEAR (M6205A)
; // DATE: AUGUST 28, 2007
; // VERSION: PROTOTYPE
; 
; //#include <iom128v.h>
; #include <ioCAN128v.h>
; #include <macros.h>
; #include <eeprom.h>		//The EEPROM read and write functions
; #include "common.h"
; #include "CANmsg.h"
; #include "paramdef.h"
; #include "OpenGear.h"
; #include "ADC.h"
; #include "CAN.h"
; #include "Dashboard1.h"
; 
; // CONSTANTS
; 
; #define BIT_COUNTER  	8
; //#define LOCK_COUNTER 	200
; #define LOCK_COUNTER 	25
; #define SWITCH2_DEBOUNCE 254
; 
; #define Transmit_Counter	  2
; #define VOLUME_START_UP		  30
; #define VOL_HUND_MAX		  1
; #define VOL_TENS_MAX		  10
; #define VOL_ONES_MAX		  10
; #define FIXED_VOLUME		  61
; 
; #define LEFT						0
; #define RIGHT						1
; #define LEFT_AND_RIGHT				2
; #define LEFT_PLUS_RIGHT				3
; #define LEFT_AND_RIGHT_OFF			255
; 
; #define PRESETA						0
; #define PRESETB						1
; #define PRESETC						2
; #define PRESETD						3
; #define NO_PRESET					255
; 
; // DECLARATIONS
; 
; #ifndef CAN_ENABLED
; extern void timer0_init(void);
; #endif
; 
; unsigned char mod_address = 0;
; unsigned char dialnorm_counter =0;
; unsigned char group1_mux_detect;
; unsigned char sd_fifo_full;
; 
; unsigned char slot_address = 0, pslot_address = 0;
; //unsigned char Dolby_card_installed = NO;
; 
; //unsigned char default_option = NO;
; //unsigned char audio_status, input_selected, calibration_data;
; unsigned char aes1_chact, aes2_chact, aes3_chact, aes4_chact;
; unsigned char speaker_mute = NO, volume_level = VOLUME_START_UP;
; //unsigned char audio_monitor = 0;
; //unsigned char volume1L, volume2L, volume3L, volume4L, volume5L;
; //unsigned char volume6L, volume7L, volume8L, volume9L, volume10L;
; //unsigned char volume1R, volume2R, volume3R, volume4R, volume5R;
; //unsigned char volume6R, volume7R, volume8R, volume9R, volume10R;
; //unsigned char output1, output2, output3, output4;
; //unsigned char preset_index = NO_PRESET, current_preset = NO_PRESET, save_preset = NO_PRESET, preset_selector = LEFT_AND_RIGHT_OFF;
; //unsigned char save_data = NO, setup_mode = NO, setup_temp_mode = MODE1;
; //unsigned char PLEenable = YES, PLE = YES, pPLEenable = YES;
; //unsigned char preset_gain_receive = NO;
; //unsigned char monitor = ON, mode = MODE1, output = VARIABLE;
; //unsigned char monitorON = 0x10;
; //unsigned char ext_volume_level = VOLUME_START_UP;
; //unsigned char ext_volume_level = FIXED_VOLUME;
; //unsigned char summing_mode = NO;
; //unsigned char volume_reset = YES;
; //unsigned char input_stable_checker = 0;
; //unsigned char channel_monitor = LEFT_AND_RIGHT;
; //unsigned char raw_data_tx = NO;
; 
; #define AUDIO_SYNC_ERROR_COUNTER	    40
; #define SD_CLOCK_PHASE_ERROR_COUNTER 	2
; #define GLOBAL_RESET_COUNTER		 	40
; 
; #define ERROR_COUNTER				2000
; //#define ERROR_COUNTER1				4000
; 
; #define GLOBAL_RESET				PORTC &= ~BIT3
; #define NORMAL_OPERATION			PORTC |= BIT3
; 
; unsigned char Audio_sync_flag, Dolby_Astatus, SD_Astatus_clock_phase;
; unsigned char SD_ch1_sample_count=0, SD_ch2_sample_count=0, SD_ch3_sample_count=0, SD_ch4_sample_count=0;
; unsigned int Emb_Astatus;
; 
; unsigned int audio_sync_error_checker = 0;
; unsigned int audio_sync_error_counter_constant = AUDIO_SYNC_ERROR_COUNTER;
; unsigned char error1 = 0;
; 
; unsigned int sd_clock_phase_error_checker = 0;
; unsigned int sd_clock_phase_error_counter_constant = SD_CLOCK_PHASE_ERROR_COUNTER;
; unsigned char error2 = 0;
; 
; unsigned int global_reset_error_checker = 0;
; 
; unsigned char vertical_sync_received;
; unsigned char vertical_sync_counter;
; // PROTOTYPES
; 
; void port_init(void);
; void watchdog_init(void);
; void initialization(void);
; void wait(int time);
; unsigned char INVERT_DATA(unsigned char data);
; unsigned int INVERT_INT_DATA(unsigned int data);
; void HEX2STRING(unsigned char hex_data, unsigned char *result_buffer);
; void REFRESH_LEDS(void);
; void DATA_INITIALIZATION(void);
; unsigned char MIRROR(unsigned char data);
; void NO_LOCK_CHIRP(void);
; void METADATA_CHIRP(void);
; 
; unsigned char ALTERA_ALIGNMENT_CHECK(void);
; unsigned char AUDIO_SYNC_CHECK(void);
; unsigned char SD_CLOCK_PHASE_CHECK(void);
; void ALTERA_SORT(void);
; void PROCESS_AUDIO_INFORMATION(void);
; 
; /**************************************************/
; //  SUBROUTINES
; /**************************************************/
; /****************************************************************/
; /*	This section for initialization and useful subroutines  	*/
; /****************************************************************/
; void wait(int time)
; {
	xjmp L6
L5:
	.dbline 139
; 	while(time){
	.dbline 140
; 		WDR();
	wdr
	.dbline 141
; 		time--;
	subi R16,1
	sbci R17,0
	.dbline 142
; 		}
L6:
	.dbline 139
	cpi R16,0
	cpc R16,R17
	brne L5
X0:
	.dbline -2
L4:
	.dbline 0 ; func end
	ret
	.dbsym r time 16 I
	.dbend
	.dbfunc e port_init _port_init fV
	.even
_port_init::
	.dbline -1
	.dbline 149
; 			  
; }	 
; /**************************************************************/
; 
; /*********************************************************************/
; void port_init(void)
; {
	.dbline 150
;  PORTA = 0xFF;		//Altera 0 through 7
	ldi R24,255
	out 0x2,R24
	.dbline 151
;  DDRA  = 0x00;
	clr R2
	out 0x1,R2
	.dbline 153
;  
;  PORTB = 0xFF; 		
	out 0x5,R24
	.dbline 154
;  DDRB  = 0x38;
	ldi R24,56
	out 0x4,R24
	.dbline 156
;  
;  PORTC = 0x00;		//Altera 8 through 15
	out 0x8,R2
	.dbline 157
;  DDRC  = 0xFA;
	ldi R24,250
	out 0x7,R24
	.dbline 159
;  
;  PORTD = 0x01;
	ldi R24,1
	out 0xb,R24
	.dbline 160
;  DDRD  = 0xEF;
	ldi R24,239
	out 0xa,R24
	.dbline 162
;  
;  PORTE = 0x00;
	out 0xe,R2
	.dbline 163
;  DDRE  = 0xFF;		//bit 1 tx output
	ldi R24,255
	out 0xd,R24
	.dbline 165
;  
;  PORTF = 0x08;
	ldi R24,8
	out 0x11,R24
	.dbline 166
;  DDRF  = 0x0C;
	ldi R24,12
	out 0x10,R24
	.dbline 168
; 
;  PORTG = 0x10;
	ldi R24,16
	out 0x14,R24
	.dbline 169
;  DDRG  = 0x1F;
	ldi R24,31
	out 0x13,R24
	.dbline -2
L8:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e watchdog_init _watchdog_init fV
	.even
_watchdog_init::
	.dbline -1
	.dbline 176
;  
; }
; /***********************************************************/
; //Watchdog initialize
; // prescale: 16K 
; void watchdog_init(void)
; {
	.dbline 177
;  WDR(); //this prevents a timout on enabling
	wdr
	.dbline 178
;  WDTCR = 0x08; //WATCHDOG ENABLED - dont forget to issue WDRs
	ldi R24,8
	sts 96,R24
	.dbline -2
L9:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e initialization _initialization fV
	.even
_initialization::
	.dbline -1
	.dbline 183
; }
; /************************************************************/
; //call this routine to initialize all peripherals
; void initialization(void)
; {
	.dbline 185
;  //stop errant interrupts until set up
;  CLI(); //disable all interrupts
	cli
	.dbline 187
;  //XDIV  = 0x00; //xtal divider
;  XMCRA = 0x00; //external memory
	clr R2
	sts 116,R2
	.dbline 188
;  port_init();
	xcall _port_init
	.dbline 189
;  watchdog_init();
	xcall _watchdog_init
	.dbline 190
;  adc_init();
	xcall _adc_init
	.dbline 192
;  
;  MCUCR = 0x00;
	clr R2
	out 0x35,R2
	.dbline 193
;  EICRA = 0x00; //extended ext ints
	sts 105,R2
	.dbline 194
;  EICRB = 0x00; //extended ext ints
	sts 106,R2
	.dbline 195
;  EIMSK = 0x00;
	out 0x1d,R2
	.dbline 196
;  TIMSK1 = 0x00; //timer interrupt sources
	sts 111,R2
	.dbline 197
;  TIMSK2 = 0x00; //timer interrupt sources
	sts 112,R2
	.dbline 198
;  TIMSK3 = 0x00; //timer interrupt sources
	sts 113,R2
	.dbline 200
; // ETIMSK = 0x00; //extended timer interrupt sources
;  SEI(); //re-enable interrupts
	sei
	.dbline -2
L10:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e DATA_INITIALIZATION _DATA_INITIALIZATION fV
	.even
_DATA_INITIALIZATION::
	.dbline -1
	.dbline 221
;  //all peripherals are now initialized
;  
;  //EEPROM_initialization();
; 
; }
; /****************************************************/
; //  EEPROM SUBROUTINES
; /****************************************************
; void RECALL_BOARD_VERSION_FROM_EEPROM(void)
; {
;  board_issue = EEPROMread(BOARD_ISSUE_ADDRESS);		// check if valid data has been stored in EEPROM
; }
; void SAVE_BOARD_VERSION_IN_EEPROM(void)
; {
;  SAVE_DATA(BOARD_ISSUE_ADDRESS, board_issue);
; }
; /*****************************************************/
; // COMMON SUBROUTINES
; /*****************************************************/
; void DATA_INITIALIZATION(void)
; {
	.dbline 222
;  AES1_LED_OFF;
	cbi 0xe,2
	.dbline 223
;  AES2_LED_OFF;
	cbi 0xe,3
	.dbline 224
;  AES3_LED_OFF;
	cbi 0xe,4
	.dbline 225
;  AES4_LED_OFF;
	cbi 0xe,5
	.dbline 226
;  AES_LED1_OFF;
	cbi 0xe,6
	.dbline 227
;  AES_LED2_OFF;
	cbi 0xe,7
	.dbline 228
;  SD_LED_OFF;
	cbi 0xb,0
	.dbline 229
;  HD_LED_OFF;
	cbi 0xe,0
	.dbline 230
;  METADATA_LED_OFF;
	cbi 0x14,3
	.dbline 231
;  ERROR_LED_ON;
	sbi 0xe,1
	.dbline -2
L11:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e HEX2STRING _HEX2STRING fV
;       temp_LSB -> R20
;       temp_MSB -> R22
;  result_buffer -> R18,R19
;       hex_data -> R16
	.even
_HEX2STRING::
	st -y,R20
	st -y,R22
	.dbline -1
	.dbline 237
; }
; /*****************************************************/
; // USEFUL SUBROUTINES
; /*****************************************************/
; void HEX2STRING(unsigned char hex_data, unsigned char *result_buffer)
; {
	.dbline 240
;  unsigned char temp_MSB, temp_LSB;
;  
;  if (hex_data < 10){
	cpi R16,10
	brsh L13
X1:
	.dbline 240
	.dbline 241
;  	*(result_buffer + 0) = 0x30;
	ldi R24,48
	movw R30,R18
	std z+0,R24
	.dbline 242
; 	*(result_buffer + 1) = 0x30 + hex_data;
	mov R24,R16
	subi R24,208    ; addi 48
	std z+1,R24
	.dbline 243
; 	}
	xjmp L14
L13:
	.dbline 244
;  else{
	.dbline 245
;  	temp_MSB = (hex_data & (BIT7|BIT6|BIT5|BIT4)) >> 4;
	mov R22,R16
	andi R22,240
	swap R22
	andi R22,#0x0F
	.dbline 246
; 	temp_LSB = (hex_data & (BIT3|BIT2|BIT1|BIT0));
	mov R20,R16
	andi R20,15
	.dbline 248
; 	
; 	if (temp_MSB < 10)
	cpi R22,10
	brsh L15
X2:
	.dbline 249
; 	   *(result_buffer + 0) = 0x30 + temp_MSB;
	mov R24,R22
	subi R24,208    ; addi 48
	movw R30,R18
	std z+0,R24
	xjmp L16
L15:
	.dbline 250
; 	else if (temp_MSB == 0x0A)
	cpi R22,10
	brne L17
X3:
	.dbline 251
; 	   *(result_buffer + 0) = chA;
	ldi R24,65
	movw R30,R18
	std z+0,R24
	xjmp L18
L17:
	.dbline 252
; 	else if (temp_MSB == 0x0B)
	cpi R22,11
	brne L19
X4:
	.dbline 253
; 	   *(result_buffer + 0) = chB;
	ldi R24,66
	movw R30,R18
	std z+0,R24
	xjmp L20
L19:
	.dbline 254
; 	else if (temp_MSB == 0x0C)
	cpi R22,12
	brne L21
X5:
	.dbline 255
; 	   *(result_buffer + 0) = chC;
	ldi R24,67
	movw R30,R18
	std z+0,R24
	xjmp L22
L21:
	.dbline 256
; 	else if (temp_MSB == 0x0D)
	cpi R22,13
	brne L23
X6:
	.dbline 257
; 	   *(result_buffer + 0) = chD;
	ldi R24,68
	movw R30,R18
	std z+0,R24
	xjmp L24
L23:
	.dbline 258
; 	else if (temp_MSB == 0x0E)
	cpi R22,14
	brne L25
X7:
	.dbline 259
; 	   *(result_buffer + 0) = chE;
	ldi R24,69
	movw R30,R18
	std z+0,R24
	xjmp L26
L25:
	.dbline 261
; 	else// if (temp_LSB == 0x0F)
; 	   *(result_buffer + 0) = chF;
	ldi R24,70
	movw R30,R18
	std z+0,R24
L26:
L24:
L22:
L20:
L18:
L16:
	.dbline 263
; 	
; 	if (temp_LSB < 10)
	cpi R20,10
	brsh L27
X8:
	.dbline 264
; 	   *(result_buffer + 1) = 0x30 + temp_LSB;
	mov R24,R20
	subi R24,208    ; addi 48
	movw R30,R18
	std z+1,R24
	xjmp L28
L27:
	.dbline 265
; 	else if (temp_LSB == 0x0A)
	cpi R20,10
	brne L29
X9:
	.dbline 266
; 	   *(result_buffer + 1) = chA;
	ldi R24,65
	movw R30,R18
	std z+1,R24
	xjmp L30
L29:
	.dbline 267
; 	else if (temp_LSB == 0x0B)
	cpi R20,11
	brne L31
X10:
	.dbline 268
; 	   *(result_buffer + 1) = chB;
	ldi R24,66
	movw R30,R18
	std z+1,R24
	xjmp L32
L31:
	.dbline 269
; 	else if (temp_LSB == 0x0C)
	cpi R20,12
	brne L33
X11:
	.dbline 270
; 	   *(result_buffer + 1) = chC;
	ldi R24,67
	movw R30,R18
	std z+1,R24
	xjmp L34
L33:
	.dbline 271
; 	else if (temp_LSB == 0x0D)
	cpi R20,13
	brne L35
X12:
	.dbline 272
; 	   *(result_buffer + 1) = chD;
	ldi R24,68
	movw R30,R18
	std z+1,R24
	xjmp L36
L35:
	.dbline 273
; 	else if (temp_LSB == 0x0E)
	cpi R20,14
	brne L37
X13:
	.dbline 274
; 	   *(result_buffer + 1) = chE;
	ldi R24,69
	movw R30,R18
	std z+1,R24
	xjmp L38
L37:
	.dbline 276
; 	else// if (temp_LSB == 0x0F)
; 	   *(result_buffer + 1) = chF;
	ldi R24,70
	movw R30,R18
	std z+1,R24
L38:
L36:
L34:
L32:
L30:
L28:
	.dbline 278
; 	
; 	}
L14:
	.dbline -2
L12:
	.dbline 0 ; func end
	ld R22,y+
	ld R20,y+
	ret
	.dbsym r temp_LSB 20 c
	.dbsym r temp_MSB 22 c
	.dbsym r result_buffer 18 pc
	.dbsym r hex_data 16 c
	.dbend
	.dbfunc e INVERT_DATA _INVERT_DATA fc
;              i -> R10
;           data -> R16
	.even
_INVERT_DATA::
	st -y,R10
	st -y,R11
	.dbline -1
	.dbline 282
; }	
; /*****************************************************************/
; unsigned char INVERT_DATA(unsigned char data)
; {
	.dbline 285
;  unsigned char i;
;  
;  i = data ^ 0xFF;				   //invert data
	ldi R24,255
	ldi R25,0
	mov R10,R16
	clr R11
	eor R10,R24
	eor R11,R25
	.dbline 287
; 
;  return i;
	mov R16,R10
	.dbline -2
L39:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r i 10 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e INVERT_INT_DATA _INVERT_INT_DATA fi
;              i -> R10,R11
;           data -> R16,R17
	.even
_INVERT_INT_DATA::
	st -y,R10
	st -y,R11
	.dbline -1
	.dbline 291
; }  
; /*****************************************************************/
; unsigned int INVERT_INT_DATA(unsigned int data)
; {
	.dbline 294
;  unsigned int i;
;  
;  i = data ^ 0xFFFF;				   //invert data
	ldi R24,65535
	ldi R25,255
	movw R10,R16
	eor R10,R24
	eor R11,R25
	.dbline 296
; 
;  return i;
	movw R16,R10
	.dbline -2
L40:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r i 10 i
	.dbsym r data 16 i
	.dbend
	.dbfunc e MIRROR _MIRROR fc
;          data1 -> R20
;           data -> R16
	.even
_MIRROR::
	st -y,R20
	.dbline -1
	.dbline 301
; }  
; 
; /*****************************************************************/
; unsigned char MIRROR(unsigned char data)
; {
	.dbline 304
;  unsigned char data1;
;  
;  if ((data & BIT0) == 0)	  // moving bit 0
	sbrc R16,0
	rjmp L42
X14:
	.dbline 305
;  	data1 &= ~BIT7;
	andi R20,127
	xjmp L43
L42:
	.dbline 307
;  else
;  	data1 |= BIT7;
	ori R20,128
L43:
	.dbline 309
; 
;  if ((data & BIT1) == 0)	  // moving bit 1
	sbrc R16,1
	rjmp L44
X15:
	.dbline 310
;  	data1 &= ~BIT6;
	andi R20,191
	xjmp L45
L44:
	.dbline 312
;  else
;  	data1 |= BIT6;
	ori R20,64
L45:
	.dbline 314
; 	
;  if ((data & BIT2) == 0)	  // moving bit 2
	sbrc R16,2
	rjmp L46
X16:
	.dbline 315
;  	data1 &= ~BIT5;
	andi R20,223
	xjmp L47
L46:
	.dbline 317
;  else
;  	data1 |= BIT5;
	ori R20,32
L47:
	.dbline 319
; 	
;  if ((data & BIT3) == 0)	  // moving bit 3
	sbrc R16,3
	rjmp L48
X17:
	.dbline 320
;  	data1 &= ~BIT4;
	andi R20,239
	xjmp L49
L48:
	.dbline 322
;  else
;  	data1 |= BIT4;
	ori R20,16
L49:
	.dbline 324
; 
;  if ((data & BIT4) == 0)	  // moving bit 4
	sbrc R16,4
	rjmp L50
X18:
	.dbline 325
;  	data1 &= ~BIT3;
	andi R20,247
	xjmp L51
L50:
	.dbline 327
;  else
;  	data1 |= BIT3;
	ori R20,8
L51:
	.dbline 329
; 	
;  if ((data & BIT5) == 0)	  // moving bit 5
	sbrc R16,5
	rjmp L52
X19:
	.dbline 330
;  	data1 &= ~BIT2;
	andi R20,251
	xjmp L53
L52:
	.dbline 332
;  else
;  	data1 |= BIT2;
	ori R20,4
L53:
	.dbline 334
; 
; if ((data & BIT6) == 0)	  	  // moving bit 6
	sbrc R16,6
	rjmp L54
X20:
	.dbline 335
;  	data1 &= ~BIT1;
	andi R20,253
	xjmp L55
L54:
	.dbline 337
;  else
;  	data1 |= BIT1;
	ori R20,2
L55:
	.dbline 339
; 
;  if ((data & BIT7) == 0)	  // moving bit 7
	sbrc R16,7
	rjmp L56
X21:
	.dbline 340
;  	data1 &= ~BIT0;
	andi R20,254
	xjmp L57
L56:
	.dbline 342
;  else
;  	data1 |= BIT0;
	ori R20,1
L57:
	.dbline 344
; 	
;  return data1;
	mov R16,R20
	.dbline -2
L41:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r data1 20 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e REFRESH_LEDS _REFRESH_LEDS fV
	.even
_REFRESH_LEDS::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 348
; }
; /*************************************************************************/
; void REFRESH_LEDS(void)
; {
	.dbline 349
;  if (sdi_format == SD_FORMAT){
	lds R24,_sdi_format
	cpi R24,1
	brne L59
X22:
	.dbline 349
	.dbline 350
;  	HD_LED_OFF;
	cbi 0xe,0
	.dbline 351
; 	ERROR_LED_OFF;
	cbi 0xe,1
	.dbline 352
; 	SD_LED_ON;
	sbi 0xb,0
	.dbline 353
; 	}
	xjmp L60
L59:
	.dbline 354
;  else if (sdi_format == HD_FORMAT){
	lds R24,_sdi_format
	cpi R24,2
	brne L61
X23:
	.dbline 354
	.dbline 355
;  	HD_LED_ON;
	sbi 0xe,0
	.dbline 356
; 	SD_LED_ON;
	sbi 0xb,0
	.dbline 357
; 	ERROR_LED_OFF;
	cbi 0xe,1
	.dbline 358
; 	}
	xjmp L62
L61:
	.dbline 359
;  else if (smpte){
	lds R2,_smpte
	tst R2
	breq L63
X24:
	.dbline 359
	.dbline 360
;  	HD_LED_OFF;
	cbi 0xe,0
	.dbline 361
; 	ERROR_LED_OFF;
	cbi 0xe,1
	.dbline 362
; 	SD_LED_ON;
	sbi 0xb,0
	.dbline 363
; 	}
	xjmp L64
L63:
	.dbline 364
;  else{
	.dbline 365
;  	HD_LED_OFF;
	cbi 0xe,0
	.dbline 366
; 	SD_LED_OFF;
	cbi 0xb,0
	.dbline 367
; 	ERROR_LED_ON;
	sbi 0xe,1
	.dbline 368
; 	}
L64:
L62:
L60:
	.dbline 380
; 
; /* if (aes_lock1 == YES)
;  	AES_LED1_ON;
;  else
;     AES_LED1_OFF;
; 	
;  if (aes_lock2 == YES)
;  	AES_LED2_ON;
;  else
;     AES_LED2_OFF;
; */
; if (sdi_format == HD_FORMAT){ 
	lds R24,_sdi_format
	cpi R24,2
	breq X91
	xjmp L65
X91:
X25:
	.dbline 380
	.dbline 381
;  if ((audio_group_detect & BIT0) != 0){
	lds R2,_audio_group_detect
	sbrs R2,0
	rjmp L67
X26:
	.dbline 381
	.dbline 382
;  	if (aes1_compressed){
	lds R2,_aes1_compressed
	tst R2
	breq L69
X27:
	.dbline 382
	.dbline 383
; 	   if (aes1_format == PC_DOLBY_AC3)
	lds R24,_aes1_format
	cpi R24,1
	brne L71
X28:
	.dbline 384
; 	   	  aes1_lock = DOLBY_AC3;
	ldi R24,2
	sts _aes1_lock,R24
	xjmp L70
L71:
	.dbline 385
; 	   else if (aes1_format == PC_DOLBY_E)
	lds R24,_aes1_format
	cpi R24,2
	brne L73
X29:
	.dbline 386
; 	   	  aes1_lock = DOLBY_E;
	ldi R24,3
	sts _aes1_lock,R24
	xjmp L70
L73:
	.dbline 388
; 	   else
; 	   	  aes1_lock = COMPRESSED;
	ldi R24,4
	sts _aes1_lock,R24
	.dbline 389
; 	   }
	xjmp L70
L69:
	.dbline 391
; 	else
; 		aes1_lock = PCM;
	ldi R24,1
	sts _aes1_lock,R24
L70:
	.dbline 393
; 	
; 	if (aes2_compressed){
	lds R2,_aes2_compressed
	tst R2
	breq L75
X30:
	.dbline 393
	.dbline 394
; 	   if (aes2_format == PC_DOLBY_AC3)
	lds R24,_aes2_format
	cpi R24,1
	brne L77
X31:
	.dbline 395
; 	   	  aes2_lock = DOLBY_AC3;
	ldi R24,2
	sts _aes2_lock,R24
	xjmp L76
L77:
	.dbline 396
; 	   else if (aes2_format == PC_DOLBY_E)
	lds R24,_aes2_format
	cpi R24,2
	brne L79
X32:
	.dbline 397
; 	   		aes2_lock = DOLBY_E;
	ldi R24,3
	sts _aes2_lock,R24
	xjmp L76
L79:
	.dbline 399
; 	   else
; 	   	   aes2_lock = COMPRESSED;
	ldi R24,4
	sts _aes2_lock,R24
	.dbline 400
; 	   }
	xjmp L76
L75:
	.dbline 402
; 	else
; 		aes2_lock = PCM;
	ldi R24,1
	sts _aes2_lock,R24
L76:
	.dbline 404
; 	
; 	AES1_LED_ON;
	sbi 0xe,2
	.dbline 405
; 	}
	xjmp L68
L67:
	.dbline 406
;  else{
	.dbline 407
;     aes1_lock = NO_LOCK;
	clr R2
	sts _aes1_lock,R2
	.dbline 408
; 	aes2_lock = NO_LOCK;
	sts _aes2_lock,R2
	.dbline 409
; 	AES1_LED_OFF;
	cbi 0xe,2
	.dbline 410
; 	}
L68:
	.dbline 412
;  
;  if ((audio_group_detect & BIT1) != 0){
	lds R2,_audio_group_detect
	sbrs R2,1
	rjmp L81
X33:
	.dbline 412
	.dbline 413
;  	if (aes3_compressed){
	lds R2,_aes3_compressed
	tst R2
	breq L83
X34:
	.dbline 413
	.dbline 414
; 	   if (aes3_format == PC_DOLBY_AC3)
	lds R24,_aes3_format
	cpi R24,1
	brne L85
X35:
	.dbline 415
; 	   	  aes3_lock = DOLBY_AC3;
	ldi R24,2
	sts _aes3_lock,R24
	xjmp L84
L85:
	.dbline 416
; 	   else if (aes3_format == PC_DOLBY_E)
	lds R24,_aes3_format
	cpi R24,2
	brne L87
X36:
	.dbline 417
; 	   	  aes3_lock = DOLBY_E;
	ldi R24,3
	sts _aes3_lock,R24
	xjmp L84
L87:
	.dbline 419
; 	   else
; 	   	  aes3_lock = COMPRESSED;
	ldi R24,4
	sts _aes3_lock,R24
	.dbline 420
; 	   }
	xjmp L84
L83:
	.dbline 422
; 	else
; 	   aes3_lock = PCM;
	ldi R24,1
	sts _aes3_lock,R24
L84:
	.dbline 425
; 	   
; 	
; 	if (aes4_compressed){
	lds R2,_aes4_compressed
	tst R2
	breq L89
X37:
	.dbline 425
	.dbline 426
; 	   if (aes4_format == PC_DOLBY_AC3)
	lds R24,_aes4_format
	cpi R24,1
	brne L91
X38:
	.dbline 427
; 	   	  aes4_lock = DOLBY_AC3;
	ldi R24,2
	sts _aes4_lock,R24
	xjmp L90
L91:
	.dbline 428
; 	   else if (aes4_format == PC_DOLBY_E)
	lds R24,_aes4_format
	cpi R24,2
	brne L93
X39:
	.dbline 429
; 	   		aes4_lock = DOLBY_E;
	ldi R24,3
	sts _aes4_lock,R24
	xjmp L90
L93:
	.dbline 431
; 	   else
; 	   	   aes4_lock = COMPRESSED;
	ldi R24,4
	sts _aes4_lock,R24
	.dbline 432
; 	   }
	xjmp L90
L89:
	.dbline 434
; 	else
; 		aes4_lock = PCM;
	ldi R24,1
	sts _aes4_lock,R24
L90:
	.dbline 436
; 	
; 	AES2_LED_ON;
	sbi 0xe,3
	.dbline 437
; 	}
	xjmp L82
L81:
	.dbline 438
;  else{
	.dbline 439
;     aes3_lock = NO_LOCK;
	clr R2
	sts _aes3_lock,R2
	.dbline 440
; 	aes4_lock = NO_LOCK;
	sts _aes4_lock,R2
	.dbline 441
; 	AES2_LED_OFF;
	cbi 0xe,3
	.dbline 442
; 	}
L82:
	.dbline 444
;  
;  if ((audio_group_detect & BIT2) != 0){
	lds R2,_audio_group_detect
	sbrs R2,2
	rjmp L95
X40:
	.dbline 444
	.dbline 445
;  	if (aes5_compressed){
	lds R2,_aes5_compressed
	tst R2
	breq L97
X41:
	.dbline 445
	.dbline 446
; 	   if (aes5_format == PC_DOLBY_AC3)
	lds R24,_aes5_format
	cpi R24,1
	brne L99
X42:
	.dbline 447
; 	   	  aes5_lock = DOLBY_AC3;
	ldi R24,2
	sts _aes5_lock,R24
	xjmp L98
L99:
	.dbline 448
; 	   else if (aes5_format == PC_DOLBY_E)
	lds R24,_aes5_format
	cpi R24,2
	brne L101
X43:
	.dbline 449
; 	   		aes5_lock = DOLBY_E;
	ldi R24,3
	sts _aes5_lock,R24
	xjmp L98
L101:
	.dbline 451
; 	   else
; 	   	   aes5_lock = COMPRESSED;
	ldi R24,4
	sts _aes5_lock,R24
	.dbline 452
; 	   }
	xjmp L98
L97:
	.dbline 454
; 	else
; 		aes5_lock = PCM;
	ldi R24,1
	sts _aes5_lock,R24
L98:
	.dbline 456
; 		
; 	if (aes6_compressed){
	lds R2,_aes6_compressed
	tst R2
	breq L103
X44:
	.dbline 456
	.dbline 457
; 	   if (aes6_format == PC_DOLBY_AC3)
	lds R24,_aes6_format
	cpi R24,1
	brne L105
X45:
	.dbline 458
; 	   	  aes6_lock = DOLBY_AC3;
	ldi R24,2
	sts _aes6_lock,R24
	xjmp L104
L105:
	.dbline 459
; 	   else if (aes6_format == PC_DOLBY_E)
	lds R24,_aes6_format
	cpi R24,2
	brne L107
X46:
	.dbline 460
; 	   		aes6_lock = DOLBY_E;
	ldi R24,3
	sts _aes6_lock,R24
	xjmp L104
L107:
	.dbline 462
; 	   else
; 	   	   aes6_lock = COMPRESSED;
	ldi R24,4
	sts _aes6_lock,R24
	.dbline 463
; 	   }
	xjmp L104
L103:
	.dbline 465
; 	else
; 	   aes6_lock = PCM;
	ldi R24,1
	sts _aes6_lock,R24
L104:
	.dbline 467
; 	   
; 	AES3_LED_ON;
	sbi 0xe,4
	.dbline 468
; 	}
	xjmp L96
L95:
	.dbline 469
;  else{
	.dbline 470
;     aes5_lock = NO_LOCK;
	clr R2
	sts _aes5_lock,R2
	.dbline 471
; 	aes6_lock = NO_LOCK;
	sts _aes6_lock,R2
	.dbline 472
; 	AES3_LED_OFF;
	cbi 0xe,4
	.dbline 473
; 	}
L96:
	.dbline 475
; 
;  if ((audio_group_detect & BIT3) != 0){
	lds R2,_audio_group_detect
	sbrs R2,3
	rjmp L109
X47:
	.dbline 475
	.dbline 476
;  	if (aes7_compressed){
	lds R2,_aes7_compressed
	tst R2
	breq L111
X48:
	.dbline 476
	.dbline 477
; 	   if (aes7_format == PC_DOLBY_AC3)
	lds R24,_aes7_format
	cpi R24,1
	brne L113
X49:
	.dbline 478
; 	   	  aes7_lock = DOLBY_AC3;
	ldi R24,2
	sts _aes7_lock,R24
	xjmp L112
L113:
	.dbline 479
; 	   else if (aes7_format == PC_DOLBY_E)
	lds R24,_aes7_format
	cpi R24,2
	brne L115
X50:
	.dbline 480
; 	   		aes7_lock = DOLBY_E;
	ldi R24,3
	sts _aes7_lock,R24
	xjmp L112
L115:
	.dbline 482
; 	   else
; 	   	   aes7_lock = COMPRESSED;
	ldi R24,4
	sts _aes7_lock,R24
	.dbline 483
; 	   }
	xjmp L112
L111:
	.dbline 485
; 	else
; 		aes7_lock = PCM;
	ldi R24,1
	sts _aes7_lock,R24
L112:
	.dbline 487
; 		
; 	if (aes8_compressed){
	lds R2,_aes8_compressed
	tst R2
	breq L117
X51:
	.dbline 487
	.dbline 488
; 	   if (aes8_format == PC_DOLBY_AC3)
	lds R24,_aes8_format
	cpi R24,1
	brne L119
X52:
	.dbline 489
; 	   	  aes8_lock = DOLBY_AC3;
	ldi R24,2
	sts _aes8_lock,R24
	xjmp L118
L119:
	.dbline 490
; 	   else if (aes8_format == PC_DOLBY_E)
	lds R24,_aes8_format
	cpi R24,2
	brne L121
X53:
	.dbline 491
; 	   		aes8_lock = DOLBY_E;
	ldi R24,3
	sts _aes8_lock,R24
	xjmp L118
L121:
	.dbline 493
; 	   else
; 	   	   aes8_lock = COMPRESSED;
	ldi R24,4
	sts _aes8_lock,R24
	.dbline 494
; 	   }
	xjmp L118
L117:
	.dbline 496
; 	else
; 	   aes8_lock = PCM;
	ldi R24,1
	sts _aes8_lock,R24
L118:
	.dbline 498
; 	   
; 	AES4_LED_ON;
	sbi 0xe,5
	.dbline 499
; 	}
	xjmp L66
L109:
	.dbline 500
;  else{
	.dbline 501
;     aes7_lock = NO_LOCK;
	clr R2
	sts _aes7_lock,R2
	.dbline 502
; 	aes8_lock = NO_LOCK;
	sts _aes8_lock,R2
	.dbline 503
; 	AES4_LED_OFF;
	cbi 0xe,5
	.dbline 504
; 	}
	.dbline 505
;  }
	xjmp L66
L65:
	.dbline 506
; else{
	.dbline 507
;   if ((Emb_Astatus & (0x000F)) != 0)
	lds R24,_Emb_Astatus
	lds R25,_Emb_Astatus+1
	andi R24,15
	andi R25,0
	cpi R24,0
	cpc R24,R25
	breq L123
X54:
	.dbline 508
;   	 AES1_LED_ON;
	sbi 0xe,2
	xjmp L124
L123:
	.dbline 510
;   else
;   	 AES1_LED_OFF;
	cbi 0xe,2
L124:
	.dbline 512
;   
;   if ((Emb_Astatus & (0x00F0)) != 0)
	lds R24,_Emb_Astatus
	lds R25,_Emb_Astatus+1
	andi R24,240
	andi R25,0
	cpi R24,0
	cpc R24,R25
	breq L125
X55:
	.dbline 513
;   	 AES2_LED_ON;
	sbi 0xe,3
	xjmp L126
L125:
	.dbline 515
;   else
;   	 AES2_LED_OFF;
	cbi 0xe,3
L126:
	.dbline 517
;   
;   if ((Emb_Astatus & (0x0F00)) != 0)
	lds R24,_Emb_Astatus
	lds R25,_Emb_Astatus+1
	andi R24,0
	andi R25,15
	cpi R24,0
	cpc R24,R25
	breq L127
X56:
	.dbline 518
;   	 AES3_LED_ON;
	sbi 0xe,4
	xjmp L128
L127:
	.dbline 520
;   else
;   	 AES3_LED_OFF;
	cbi 0xe,4
L128:
	.dbline 522
;   
;   if ((Emb_Astatus & (0xF000)) != 0)
	lds R24,_Emb_Astatus
	lds R25,_Emb_Astatus+1
	andi R24,0
	andi R25,240
	cpi R24,0
	cpc R24,R25
	breq L129
X57:
	.dbline 523
;   	 AES4_LED_ON;
	sbi 0xe,5
	xjmp L130
L129:
	.dbline 525
;   else
;   	 AES4_LED_OFF;
	cbi 0xe,5
L130:
	.dbline 527
;   
;   if ((INVERT_INT_DATA(Emb_Astatus) & (0x0003)) == 0){
	lds R16,_Emb_Astatus
	lds R17,_Emb_Astatus+1
	xcall _INVERT_INT_DATA
	movw R24,R16
	andi R24,3
	andi R25,0
	cpi R24,0
	cpc R24,R25
	brne L131
X58:
	.dbline 527
	.dbline 528
;   	 if (aes1_compressed){
	lds R2,_aes1_compressed
	tst R2
	breq L133
X59:
	.dbline 528
	.dbline 529
; 	 	if (aes1_format == PC_DOLBY_AC3)
	lds R24,_aes1_format
	cpi R24,1
	brne L135
X60:
	.dbline 530
; 	   	   aes1_lock = DOLBY_AC3;
	ldi R24,2
	sts _aes1_lock,R24
	xjmp L134
L135:
	.dbline 531
; 	 	else if (aes1_format == PC_DOLBY_E)
	lds R24,_aes1_format
	cpi R24,2
	brne L137
X61:
	.dbline 532
; 	   		 aes1_lock = DOLBY_E;
	ldi R24,3
	sts _aes1_lock,R24
	xjmp L134
L137:
	.dbline 534
; 	    else
; 	   		aes1_lock = COMPRESSED;
	ldi R24,4
	sts _aes1_lock,R24
	.dbline 535
; 		}
	xjmp L134
L133:
	.dbline 537
; 	 else
; 	 	aes1_lock = PCM;
	ldi R24,1
	sts _aes1_lock,R24
L134:
	.dbline 539
; 
; 	 aes1_chact = AES1_ACTIVE;
	ldi R24,1
	sts _aes1_chact,R24
	.dbline 540
; 	 }
	xjmp L132
L131:
	.dbline 541
;   else{
	.dbline 542
;   	 aes1_lock = NO;
	clr R2
	sts _aes1_lock,R2
	.dbline 543
; 	 aes1_chact = NO;
	sts _aes1_chact,R2
	.dbline 544
; 	 }
L132:
	.dbline 546
;   
;   if ((INVERT_INT_DATA(Emb_Astatus) & (0x000C)) == 0){
	lds R16,_Emb_Astatus
	lds R17,_Emb_Astatus+1
	xcall _INVERT_INT_DATA
	movw R24,R16
	andi R24,12
	andi R25,0
	cpi R24,0
	cpc R24,R25
	brne L139
X62:
	.dbline 546
	.dbline 547
;   	 if (aes2_compressed){
	lds R2,_aes2_compressed
	tst R2
	breq L141
X63:
	.dbline 547
	.dbline 548
; 	 	if (aes2_format == PC_DOLBY_AC3)
	lds R24,_aes2_format
	cpi R24,1
	brne L143
X64:
	.dbline 549
; 	   	   aes2_lock = DOLBY_AC3;
	ldi R24,2
	sts _aes2_lock,R24
	xjmp L142
L143:
	.dbline 550
; 		else if (aes2_format == PC_DOLBY_E)
	lds R24,_aes2_format
	cpi R24,2
	brne L145
X65:
	.dbline 551
; 	   		 aes2_lock = DOLBY_E;
	ldi R24,3
	sts _aes2_lock,R24
	xjmp L142
L145:
	.dbline 553
; 		else
; 	   		aes2_lock = COMPRESSED;
	ldi R24,4
	sts _aes2_lock,R24
	.dbline 554
; 		}
	xjmp L142
L141:
	.dbline 556
; 	else
; 		aes2_lock = PCM;
	ldi R24,1
	sts _aes2_lock,R24
L142:
	.dbline 558
; 	
; 	aes2_chact = AES2_ACTIVE;
	ldi R24,2
	sts _aes2_chact,R24
	.dbline 560
; 	 
; 	}
	xjmp L140
L139:
	.dbline 561
;   else{
	.dbline 562
;   	 aes2_lock = NO;
	clr R2
	sts _aes2_lock,R2
	.dbline 563
; 	 aes2_chact = NO;
	sts _aes2_chact,R2
	.dbline 564
; 	 }
L140:
	.dbline 566
;   
;   if ((INVERT_INT_DATA(Emb_Astatus) & (0x0030)) == 0){
	lds R16,_Emb_Astatus
	lds R17,_Emb_Astatus+1
	xcall _INVERT_INT_DATA
	movw R20,R16
	movw R24,R20
	andi R24,48
	andi R25,0
	cpi R24,0
	cpc R24,R25
	brne L147
X66:
	.dbline 566
	.dbline 567
;   	 if (aes3_compressed){
	lds R2,_aes3_compressed
	tst R2
	breq L149
X67:
	.dbline 567
	.dbline 568
; 	 	if (aes3_format == PC_DOLBY_AC3)
	lds R24,_aes3_format
	cpi R24,1
	brne L151
X68:
	.dbline 569
; 	       aes3_lock = DOLBY_AC3;
	ldi R24,2
	sts _aes3_lock,R24
	xjmp L150
L151:
	.dbline 570
; 		else if (aes3_format == PC_DOLBY_E)
	lds R24,_aes3_format
	cpi R24,2
	brne L153
X69:
	.dbline 571
; 	       aes3_lock = DOLBY_E;
	ldi R24,3
	sts _aes3_lock,R24
	xjmp L150
L153:
	.dbline 573
; 		else
; 	   	   aes3_lock = COMPRESSED;
	ldi R24,4
	sts _aes3_lock,R24
	.dbline 574
; 		}
	xjmp L150
L149:
	.dbline 576
; 	 else
; 	 	aes3_lock = PCM;
	ldi R24,1
	sts _aes3_lock,R24
L150:
	.dbline 578
; 	
; 	aes3_chact = AES3_ACTIVE;
	ldi R24,4
	sts _aes3_chact,R24
	.dbline 579
; 	}
	xjmp L148
L147:
	.dbline 580
;   else{
	.dbline 581
;   	 aes3_lock = NO;
	clr R2
	sts _aes3_lock,R2
	.dbline 582
; 	 aes3_chact = NO;
	sts _aes3_chact,R2
	.dbline 583
; 	 }
L148:
	.dbline 585
;   
;   if ((INVERT_INT_DATA(Emb_Astatus) & (0x00C0)) == 0){
	lds R16,_Emb_Astatus
	lds R17,_Emb_Astatus+1
	xcall _INVERT_INT_DATA
	movw R20,R16
	movw R24,R20
	andi R24,192
	andi R25,0
	cpi R24,0
	cpc R24,R25
	brne L155
X70:
	.dbline 585
	.dbline 586
;   	 if (aes4_compressed){
	lds R2,_aes4_compressed
	tst R2
	breq L157
X71:
	.dbline 586
	.dbline 587
; 	 	if (aes4_format == PC_DOLBY_AC3)
	lds R24,_aes4_format
	cpi R24,1
	brne L159
X72:
	.dbline 588
; 	       aes4_lock = DOLBY_AC3;
	ldi R24,2
	sts _aes4_lock,R24
	xjmp L158
L159:
	.dbline 589
; 		else if (aes4_format == PC_DOLBY_E)
	lds R24,_aes4_format
	cpi R24,2
	brne L161
X73:
	.dbline 590
; 	   	   aes4_lock = DOLBY_E;
	ldi R24,3
	sts _aes4_lock,R24
	xjmp L158
L161:
	.dbline 592
; 		else
; 	   	   aes4_lock = COMPRESSED;
	ldi R24,4
	sts _aes4_lock,R24
	.dbline 593
; 		}
	xjmp L158
L157:
	.dbline 595
; 	 else
; 	 	aes4_lock = PCM;
	ldi R24,1
	sts _aes4_lock,R24
L158:
	.dbline 597
; 	
; 	aes4_chact = AES4_ACTIVE;
	ldi R24,8
	sts _aes4_chact,R24
	.dbline 599
; 		
; 	}
	xjmp L156
L155:
	.dbline 600
;   else{
	.dbline 601
;   	 aes4_lock = NO;
	clr R2
	sts _aes4_lock,R2
	.dbline 602
; 	 aes4_chact = NO;
	sts _aes4_chact,R2
	.dbline 603
; 	 }
L156:
	.dbline 605
;   
;   if ((INVERT_INT_DATA(Emb_Astatus) & (0x0300)) == 0){
	lds R16,_Emb_Astatus
	lds R17,_Emb_Astatus+1
	xcall _INVERT_INT_DATA
	movw R20,R16
	movw R24,R20
	andi R24,0
	andi R25,3
	cpi R24,0
	cpc R24,R25
	brne L163
X74:
	.dbline 605
	.dbline 606
;   	 if (aes5_compressed){
	lds R2,_aes5_compressed
	tst R2
	breq L165
X75:
	.dbline 606
	.dbline 607
; 	 	if (aes5_format == PC_DOLBY_AC3)
	lds R24,_aes5_format
	cpi R24,1
	brne L167
X76:
	.dbline 608
; 	       aes5_lock = DOLBY_AC3;
	ldi R24,2
	sts _aes5_lock,R24
	xjmp L164
L167:
	.dbline 609
; 		else if (aes5_format == PC_DOLBY_E)
	lds R24,_aes5_format
	cpi R24,2
	brne L169
X77:
	.dbline 610
; 	    	 aes5_lock = DOLBY_E;
	ldi R24,3
	sts _aes5_lock,R24
	xjmp L164
L169:
	.dbline 612
; 		else
; 	    	aes5_lock = COMPRESSED;
	ldi R24,4
	sts _aes5_lock,R24
	.dbline 613
; 		}
	xjmp L164
L165:
	.dbline 615
; 	 else
; 	 	aes5_lock = PCM;
	ldi R24,1
	sts _aes5_lock,R24
	.dbline 616
; 	}
	xjmp L164
L163:
	.dbline 618
;   else
;   	 aes5_lock = NO;
	clr R2
	sts _aes5_lock,R2
L164:
	.dbline 620
;   
;   if ((INVERT_INT_DATA(Emb_Astatus) & (0x0C00)) == 0){
	lds R16,_Emb_Astatus
	lds R17,_Emb_Astatus+1
	xcall _INVERT_INT_DATA
	movw R20,R16
	movw R24,R20
	andi R24,0
	andi R25,12
	cpi R24,0
	cpc R24,R25
	brne L171
X78:
	.dbline 620
	.dbline 621
;   	 if (aes6_compressed){
	lds R2,_aes6_compressed
	tst R2
	breq L173
X79:
	.dbline 621
	.dbline 622
; 	 	if (aes6_format == PC_DOLBY_AC3)
	lds R24,_aes6_format
	cpi R24,1
	brne L175
X80:
	.dbline 623
; 	       aes6_lock = DOLBY_AC3;
	ldi R24,2
	sts _aes6_lock,R24
	xjmp L172
L175:
	.dbline 624
; 		else if (aes6_format == PC_DOLBY_E)
	lds R24,_aes6_format
	cpi R24,2
	brne L177
X81:
	.dbline 625
; 	   		 aes6_lock = DOLBY_E;
	ldi R24,3
	sts _aes6_lock,R24
	xjmp L172
L177:
	.dbline 627
; 		else
; 	    	aes6_lock = COMPRESSED;
	ldi R24,4
	sts _aes6_lock,R24
	.dbline 628
; 		}
	xjmp L172
L173:
	.dbline 630
; 	 else
; 	 	 aes6_lock = PCM;
	ldi R24,1
	sts _aes6_lock,R24
	.dbline 631
; 	}
	xjmp L172
L171:
	.dbline 633
;   else
;   	 aes6_lock = NO;
	clr R2
	sts _aes6_lock,R2
L172:
	.dbline 635
;   
;   if ((INVERT_INT_DATA(Emb_Astatus) & (0x3000)) == 0){
	lds R16,_Emb_Astatus
	lds R17,_Emb_Astatus+1
	xcall _INVERT_INT_DATA
	movw R20,R16
	movw R24,R20
	andi R24,0
	andi R25,48
	cpi R24,0
	cpc R24,R25
	brne L179
X82:
	.dbline 635
	.dbline 636
;     if (aes7_compressed){
	lds R2,_aes7_compressed
	tst R2
	breq L181
X83:
	.dbline 636
	.dbline 637
; 	   if (aes7_format == PC_DOLBY_AC3)
	lds R24,_aes7_format
	cpi R24,1
	brne L183
X84:
	.dbline 638
; 	   	  aes7_lock = DOLBY_AC3;
	ldi R24,2
	sts _aes7_lock,R24
	xjmp L180
L183:
	.dbline 639
; 	   else if (aes7_format == PC_DOLBY_E)
	lds R24,_aes7_format
	cpi R24,2
	brne L185
X85:
	.dbline 640
; 	   		aes7_lock = DOLBY_E;
	ldi R24,3
	sts _aes7_lock,R24
	xjmp L180
L185:
	.dbline 642
; 	   else
; 	   	   aes7_lock = COMPRESSED;
	ldi R24,4
	sts _aes7_lock,R24
	.dbline 643
; 	   }
	xjmp L180
L181:
	.dbline 645
; 	else
; 		aes7_lock = PCM;
	ldi R24,1
	sts _aes7_lock,R24
	.dbline 646
; 	}
	xjmp L180
L179:
	.dbline 648
;   else
;   	 aes7_lock = NO;
	clr R2
	sts _aes7_lock,R2
L180:
	.dbline 650
;   
;   if ((INVERT_INT_DATA(Emb_Astatus) & (0xC000)) == 0){
	lds R16,_Emb_Astatus
	lds R17,_Emb_Astatus+1
	xcall _INVERT_INT_DATA
	movw R20,R16
	movw R24,R20
	andi R24,0
	andi R25,192
	cpi R24,0
	cpc R24,R25
	brne L187
X86:
	.dbline 650
	.dbline 651
;   	if (aes8_compressed){
	lds R2,_aes8_compressed
	tst R2
	breq L189
X87:
	.dbline 651
	.dbline 652
; 	   if (aes8_format == PC_DOLBY_AC3)
	lds R24,_aes8_format
	cpi R24,1
	brne L191
X88:
	.dbline 653
; 	   	  aes8_lock = DOLBY_AC3;
	ldi R24,2
	sts _aes8_lock,R24
	xjmp L188
L191:
	.dbline 654
; 	   else if (aes8_format == PC_DOLBY_E)
	lds R24,_aes8_format
	cpi R24,2
	brne L193
X89:
	.dbline 655
; 	   		aes8_lock = DOLBY_E;
	ldi R24,3
	sts _aes8_lock,R24
	xjmp L188
L193:
	.dbline 657
; 	   else
; 	   	   aes8_lock = COMPRESSED;
	ldi R24,4
	sts _aes8_lock,R24
	.dbline 658
; 	   }
	xjmp L188
L189:
	.dbline 660
; 	else
; 		aes8_lock = PCM;
	ldi R24,1
	sts _aes8_lock,R24
	.dbline 661
; 	}
	xjmp L188
L187:
	.dbline 663
;   else
;   	 aes8_lock = NO;
	clr R2
	sts _aes8_lock,R2
L188:
	.dbline 665
;   
;   }
L66:
	.dbline 668
;  
; 
;  if (vanc_detected)
	lds R2,_vanc_detected
	tst R2
	breq L195
X90:
	.dbline 669
;  	METADATA_LED_ON;
	sbi 0x14,3
	xjmp L196
L195:
	.dbline 671
;  else
;   	METADATA_LED_OFF;
	cbi 0x14,3
L196:
	.dbline -2
L58:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbend
	.dbfunc e AUDIO_SYNC_CHECK _AUDIO_SYNC_CHECK fc
;              i -> R20
	.even
_AUDIO_SYNC_CHECK::
	st -y,R20
	.dbline -1
	.dbline 713
; 
; // if ((aes1_lock)|| (aes2_lock)||(aes3_lock)||(aes4_lock)||(aes5_lock)||(aes6_lock)||(aes7_lock)||(aes8_lock))
; //  	 dolby_card_active = raw_dolby_card_active;
; // else
; //  	 dolby_card_active = NO;
;   
;  
; }
; /*********************************************************************
; // data = the current status of the REGISTER that contains the ALIGNMENT DATA
; // returns the 1 if data is correct, 0 if incorrect
; // e.g. ERROR=ALIGNMENT_CHECK();
; 
; unsigned char ALTERA_ALIGNMENT_CHECK(void)
; {
;  unsigned char i = 0;
;  
;  if ((ALTERA_BUFFER_in[0] == ALIGNED_DATA0) && (ALTERA_BUFFER_in[1] == ALIGNED_DATA1) && (ALTERA_BUFFER_in[2] == ALIGNED_DATA2) && (ALTERA_BUFFER_in[3] == ALIGNED_DATA3)){
;  	i = 0;
; 	error_checker = 0;
; 	error_counter_constant = ERROR_COUNTER1;
; 	data_sync_verified = YES;
; 	} 	 				 
;  else if (error_checker <= error_counter_constant)
;  	error_checker++;
;  else{
;  	i = 1;					 // an error has occurred
; 	error_checker = 0;
; 	error_counter_constant = ERROR_COUNTER1;
; 	data_sync_verified = NO;
; 	}
; 	
; 	
;  return i;
; }
; /*********************************************************************/
; // data = the current status of the REGISTER that contains the ALIGNMENT DATA
; // returns the 1 if data is correct, 0 if incorrect
; // e.g. ERROR=ALIGNMENT_CHECK();
; 
; unsigned char AUDIO_SYNC_CHECK(void)
; {
	.dbline 714
;  unsigned char i = 0;
	clr R20
	.dbline 716
;  
;  if (INVERT_DATA(Audio_sync_flag) == 0){
	lds R16,_Audio_sync_flag
	xcall _INVERT_DATA
	tst R16
	brne L198
X92:
	.dbline 716
	.dbline 717
;  	i = 0;
	.dbline 718
; 	audio_sync_error_checker = 0;
	clr R2
	clr R3
	sts _audio_sync_error_checker+1,R3
	sts _audio_sync_error_checker,R2
	.dbline 719
; 	audio_sync_error_counter_constant = AUDIO_SYNC_ERROR_COUNTER;
	ldi R24,40
	ldi R25,0
	sts _audio_sync_error_counter_constant+1,R25
	sts _audio_sync_error_counter_constant,R24
	.dbline 720
; 	} 	 				 
	xjmp L199
L198:
	.dbline 721
;  else if (audio_sync_error_checker <= audio_sync_error_counter_constant)
	lds R2,_audio_sync_error_counter_constant
	lds R3,_audio_sync_error_counter_constant+1
	lds R4,_audio_sync_error_checker
	lds R5,_audio_sync_error_checker+1
	cp R2,R4
	cpc R3,R5
	brlo L200
X93:
	.dbline 722
;  	audio_sync_error_checker++;
	movw R24,R4
	adiw R24,1
	sts _audio_sync_error_checker+1,R25
	sts _audio_sync_error_checker,R24
	xjmp L201
L200:
	.dbline 723
;  else{
	.dbline 724
;  	i = 1;					 // an error has occurred
	ldi R20,1
	.dbline 725
; 	audio_sync_error_checker = 0;
	clr R2
	clr R3
	sts _audio_sync_error_checker+1,R3
	sts _audio_sync_error_checker,R2
	.dbline 726
; 	audio_sync_error_counter_constant = AUDIO_SYNC_ERROR_COUNTER;
	ldi R24,40
	ldi R25,0
	sts _audio_sync_error_counter_constant+1,R25
	sts _audio_sync_error_counter_constant,R24
	.dbline 727
; 	}
L201:
L199:
	.dbline 730
; 	
; 	
;  return i;
	mov R16,R20
	.dbline -2
L197:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r i 20 c
	.dbend
	.dbfunc e SD_CLOCK_PHASE_CHECK _SD_CLOCK_PHASE_CHECK fc
;              i -> R16
;           temp -> R18
	.even
_SD_CLOCK_PHASE_CHECK::
	.dbline -1
	.dbline 738
; }
; /*********************************************************************/
; // data = the current status of the REGISTER that contains the ALIGNMENT DATA
; // returns the 1 if data is correct, 0 if incorrect
; // e.g. ERROR=ALIGNMENT_CHECK();
; 
; unsigned char SD_CLOCK_PHASE_CHECK(void)
; {
	.dbline 739
;  unsigned char i = 0;
	clr R16
	.dbline 740
;  unsigned char temp=1;
	ldi R18,1
	.dbline 742
;  
;  if (((Emb_Astatus & BIT0) != 0) && ((SD_Astatus_clock_phase & BIT0) == 0))
	lds R2,_Emb_Astatus
	lds R3,_Emb_Astatus+1
	sbrs R2,0
	rjmp L203
X94:
	lds R2,_SD_Astatus_clock_phase
	sbrc R2,0
	rjmp L203
X95:
	.dbline 743
;  	temp = 0;
	clr R18
L203:
	.dbline 744
;  if (((Emb_Astatus & BIT1) != 0) && ((SD_Astatus_clock_phase & BIT1) == 0))
	lds R2,_Emb_Astatus
	lds R3,_Emb_Astatus+1
	sbrs R2,1
	rjmp L205
X96:
	lds R2,_SD_Astatus_clock_phase
	sbrc R2,1
	rjmp L205
X97:
	.dbline 745
;  	temp = 0;
	clr R18
L205:
	.dbline 746
;  if (((Emb_Astatus & BIT2) != 0) && ((SD_Astatus_clock_phase & BIT2) == 0))
	lds R2,_Emb_Astatus
	lds R3,_Emb_Astatus+1
	sbrs R2,2
	rjmp L207
X98:
	lds R2,_SD_Astatus_clock_phase
	sbrc R2,2
	rjmp L207
X99:
	.dbline 747
;  	temp = 0;
	clr R18
L207:
	.dbline 748
;  if (((Emb_Astatus & BIT3) != 0) && ((SD_Astatus_clock_phase & BIT3) == 0))
	lds R2,_Emb_Astatus
	lds R3,_Emb_Astatus+1
	sbrs R2,3
	rjmp L209
X100:
	lds R2,_SD_Astatus_clock_phase
	sbrc R2,3
	rjmp L209
X101:
	.dbline 749
;  	temp = 0;
	clr R18
L209:
	.dbline 750
;  if (((Emb_Astatus & BIT4) != 0) && ((SD_Astatus_clock_phase & BIT4) == 0))
	lds R2,_Emb_Astatus
	lds R3,_Emb_Astatus+1
	sbrs R2,4
	rjmp L211
X102:
	lds R2,_SD_Astatus_clock_phase
	sbrc R2,4
	rjmp L211
X103:
	.dbline 751
;  	temp = 0;
	clr R18
L211:
	.dbline 752
;  if (((Emb_Astatus & BIT5) != 0) && ((SD_Astatus_clock_phase & BIT5) == 0))
	lds R2,_Emb_Astatus
	lds R3,_Emb_Astatus+1
	sbrs R2,5
	rjmp L213
X104:
	lds R2,_SD_Astatus_clock_phase
	sbrc R2,5
	rjmp L213
X105:
	.dbline 753
;  	temp = 0;
	clr R18
L213:
	.dbline 754
;  if (((Emb_Astatus & BIT6) != 0) && ((SD_Astatus_clock_phase & BIT6) == 0))
	lds R2,_Emb_Astatus
	lds R3,_Emb_Astatus+1
	sbrs R2,6
	rjmp L215
X106:
	lds R2,_SD_Astatus_clock_phase
	sbrc R2,6
	rjmp L215
X107:
	.dbline 755
;  	temp = 0;
	clr R18
L215:
	.dbline 756
;  if (((Emb_Astatus & BIT7) != 0) && ((SD_Astatus_clock_phase & BIT7) == 0))
	lds R2,_Emb_Astatus
	lds R3,_Emb_Astatus+1
	sbrs R2,7
	rjmp L217
X108:
	lds R2,_SD_Astatus_clock_phase
	sbrc R2,7
	rjmp L217
X109:
	.dbline 757
;  	temp = 0;
	clr R18
L217:
	.dbline 761
;  
;  	
;  
;  if (temp == 1){
	cpi R18,1
	brne L219
X110:
	.dbline 761
	.dbline 762
;  	i = 0;
	clr R16
	.dbline 763
; 	sd_clock_phase_error_checker = 0;
	clr R2
	clr R3
	sts _sd_clock_phase_error_checker+1,R3
	sts _sd_clock_phase_error_checker,R2
	.dbline 764
; 	sd_clock_phase_error_counter_constant = SD_CLOCK_PHASE_ERROR_COUNTER;
	ldi R24,2
	ldi R25,0
	sts _sd_clock_phase_error_counter_constant+1,R25
	sts _sd_clock_phase_error_counter_constant,R24
	.dbline 765
; 	} 	 				 
	xjmp L220
L219:
	.dbline 766
;  else if (sd_clock_phase_error_checker <= sd_clock_phase_error_counter_constant)
	lds R2,_sd_clock_phase_error_counter_constant
	lds R3,_sd_clock_phase_error_counter_constant+1
	lds R4,_sd_clock_phase_error_checker
	lds R5,_sd_clock_phase_error_checker+1
	cp R2,R4
	cpc R3,R5
	brlo L221
X111:
	.dbline 767
;  	sd_clock_phase_error_checker++;
	movw R24,R4
	adiw R24,1
	sts _sd_clock_phase_error_checker+1,R25
	sts _sd_clock_phase_error_checker,R24
	xjmp L222
L221:
	.dbline 768
;  else{
	.dbline 769
;  	i = 1;					 // an error has occurred
	ldi R16,1
	.dbline 770
; 	sd_clock_phase_error_checker = 0;
	clr R2
	clr R3
	sts _sd_clock_phase_error_checker+1,R3
	sts _sd_clock_phase_error_checker,R2
	.dbline 771
; 	sd_clock_phase_error_counter_constant = SD_CLOCK_PHASE_ERROR_COUNTER;
	ldi R24,2
	ldi R25,0
	sts _sd_clock_phase_error_counter_constant+1,R25
	sts _sd_clock_phase_error_counter_constant,R24
	.dbline 772
; 	}
L222:
L220:
	.dbline 775
; 	
; 	
;  return i;
	.dbline -2
L202:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbsym r temp 18 c
	.dbend
	.dbfunc e PROCESS_AUDIO_INFORMATION _PROCESS_AUDIO_INFORMATION fV
	.even
_PROCESS_AUDIO_INFORMATION::
	.dbline -1
	.dbline 779
; }
; /*************************************************************************/
; void PROCESS_AUDIO_INFORMATION(void)
; {
	.dbline -2
L223:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e ALTERA_SORT _ALTERA_SORT fV
;              j -> R10
;              i -> R10
;           temp -> R20
	.even
_ALTERA_SORT::
	st -y,R10
	st -y,R20
	.dbline -1
	.dbline 794
; #ifdef EXTERNAL_AES_INPUTS
;  if ((Astatus & BIT0) != 0)  //AES 1 LOCKED
;  	aes_lock1 = YES;
;  else
;     aes_lock1 = NO;
;  
;  if ((Astatus & BIT1) != 0)  //AES 2 LOCKED
;  	aes_lock2 = YES;
;  else
;     aes_lock2 = NO;
; #endif
; }
; /*****************************************************************/
; void ALTERA_SORT(void)
; {
	.dbline 795
;  unsigned char i = 0, j = 0, temp = 0;
	.dbline 795
	.dbline 795
	clr R20
	.dbline 798
;  
;  // 32 BITS (REG 1)	  		RESERVED
;  ALTERA_BUFFER_out[0] = ALIGNED_DATA0;
	ldi R24,83
	sts _ALTERA_BUFFER_out,R24
	.dbline 799
;  ALTERA_BUFFER_out[1] = ALIGNED_DATA1;
	ldi R24,89
	sts _ALTERA_BUFFER_out+1,R24
	.dbline 800
;  ALTERA_BUFFER_out[2] = ALIGNED_DATA2;
	ldi R24,78
	sts _ALTERA_BUFFER_out+2,R24
	.dbline 801
;  ALTERA_BUFFER_out[3] = ALIGNED_DATA3;
	ldi R24,67
	sts _ALTERA_BUFFER_out+3,R24
	.dbline 804
;  
;  // 32 BITS (REG 2)	  	  	RESERVED
;  ALTERA_BUFFER_out[4] = (audio_groups_enabled << 6);
	lds R2,_audio_groups_enabled
	lsl R2
	lsl R2
	lsl R2
	lsl R2
	lsl R2
	lsl R2
	sts _ALTERA_BUFFER_out+4,R2
	.dbline 805
;  ALTERA_BUFFER_out[5] = (hd_audio_clock << 3)|(pcm_delay << 2)|(dialnorm_settings << 0);
	lds R2,_pcm_delay
	lsl R2
	lsl R2
	lds R3,_hd_audio_clock
	lsl R3
	lsl R3
	lsl R3
	or R3,R2
	lds R2,_dialnorm_settings
	or R3,R2
	sts _ALTERA_BUFFER_out+5,R3
	.dbline 806
;  ALTERA_BUFFER_out[6] = VOLUME_Table(volume_upper[1],volume_lower[1]);
	lds R18,_volume_lower+1
	lds R16,_volume_upper+1
	xcall _VOLUME_Table
	sts _ALTERA_BUFFER_out+6,R16
	.dbline 807
;  ALTERA_BUFFER_out[7] = VOLUME_Table(volume_upper[0],volume_lower[0]);
	lds R18,_volume_lower
	lds R16,_volume_upper
	xcall _VOLUME_Table
	sts _ALTERA_BUFFER_out+7,R16
	.dbline 810
; 
;  // 32 BITS (REG 3)	  		RESERVED
;  ALTERA_BUFFER_out[8] = VOLUME_Table(volume_upper[2],volume_lower[2]);
	lds R18,_volume_lower+2
	lds R16,_volume_upper+2
	xcall _VOLUME_Table
	mov R10,R16
	sts _ALTERA_BUFFER_out+8,R10
	.dbline 811
;  ALTERA_BUFFER_out[9] = 0;
	clr R2
	sts _ALTERA_BUFFER_out+9,R2
	.dbline 812
;  ALTERA_BUFFER_out[10] = 0;
	sts _ALTERA_BUFFER_out+10,R2
	.dbline 813
;  ALTERA_BUFFER_out[11] = (dip_switches & ~BIT2); // PLo April 14, 09 - removed dip switch 3 functionality
	lds R24,_dip_switches
	andi R24,251
	sts _ALTERA_BUFFER_out+11,R24
	.dbline 816
;  
;  // 32 BITS (REG 4)	  	  	RESERVED
;  ALTERA_BUFFER_out[12] = ALIGNED_DATA0;
	ldi R24,83
	sts _ALTERA_BUFFER_out+12,R24
	.dbline 817
;  ALTERA_BUFFER_out[13] = ALIGNED_DATA1;
	ldi R24,89
	sts _ALTERA_BUFFER_out+13,R24
	.dbline 818
;  ALTERA_BUFFER_out[14] = ALIGNED_DATA2;
	ldi R24,78
	sts _ALTERA_BUFFER_out+14,R24
	.dbline 819
;  ALTERA_BUFFER_out[15] = ALIGNED_DATA3;
	ldi R24,67
	sts _ALTERA_BUFFER_out+15,R24
	.dbline 822
;  
;  // 32 BITS (REG 5)	  		RESERVED
;  ALTERA_BUFFER_out[16] = 0;
	sts _ALTERA_BUFFER_out+16,R2
	.dbline 823
;  ALTERA_BUFFER_out[17] = 0;
	sts _ALTERA_BUFFER_out+17,R2
	.dbline 824
;  ALTERA_BUFFER_out[18] = 0;
	sts _ALTERA_BUFFER_out+18,R2
	.dbline 825
;  ALTERA_BUFFER_out[19] = 0;
	sts _ALTERA_BUFFER_out+19,R2
	.dbline 828
;  
;  // 32 BITS (REG 6)	  	  	RESERVED
;  ALTERA_BUFFER_out[20] = ALIGNED_DATA0;
	ldi R24,83
	sts _ALTERA_BUFFER_out+20,R24
	.dbline 829
;  ALTERA_BUFFER_out[21] = ALIGNED_DATA1;
	ldi R24,89
	sts _ALTERA_BUFFER_out+21,R24
	.dbline 830
;  ALTERA_BUFFER_out[22] = ALIGNED_DATA2;
	ldi R24,78
	sts _ALTERA_BUFFER_out+22,R24
	.dbline 831
;  ALTERA_BUFFER_out[23] = ALIGNED_DATA3;
	ldi R24,67
	sts _ALTERA_BUFFER_out+23,R24
	.dbline 834
;  
;  // 32 BITS (REG 7)	  	  	RESERVED
;  ALTERA_BUFFER_out[24] = 0;
	sts _ALTERA_BUFFER_out+24,R2
	.dbline 835
;  ALTERA_BUFFER_out[25] = 0;
	sts _ALTERA_BUFFER_out+25,R2
	.dbline 836
;  ALTERA_BUFFER_out[26] = 0;
	sts _ALTERA_BUFFER_out+26,R2
	.dbline 837
;  ALTERA_BUFFER_out[27] = 0;
	sts _ALTERA_BUFFER_out+27,R2
	.dbline 840
;  
;  // 32 BITS (REG 8)	  		RESERVED
;  ALTERA_BUFFER_out[28] = 0;
	sts _ALTERA_BUFFER_out+28,R2
	.dbline 841
;  ALTERA_BUFFER_out[29] = 0;
	sts _ALTERA_BUFFER_out+29,R2
	.dbline 842
;  ALTERA_BUFFER_out[30] = 0;
	sts _ALTERA_BUFFER_out+30,R2
	.dbline 843
;  ALTERA_BUFFER_out[31] = 0;
	sts _ALTERA_BUFFER_out+31,R2
	.dbline 846
;  
;  // 32 BITS (REG 9)	  	  	RESERVED
;  ALTERA_BUFFER_out[32] = 0;
	sts _ALTERA_BUFFER_out+32,R2
	.dbline 847
;  ALTERA_BUFFER_out[33] = 0;
	sts _ALTERA_BUFFER_out+33,R2
	.dbline 848
;  ALTERA_BUFFER_out[34] = 0;
	sts _ALTERA_BUFFER_out+34,R2
	.dbline 849
;  ALTERA_BUFFER_out[35] = 0;
	sts _ALTERA_BUFFER_out+35,R2
	.dbline 852
;  
;  // 32 BITS (REG 10)	  	  	RESERVED
;  ALTERA_BUFFER_out[36] = 0;
	sts _ALTERA_BUFFER_out+36,R2
	.dbline 853
;  ALTERA_BUFFER_out[37] = 0;
	sts _ALTERA_BUFFER_out+37,R2
	.dbline 854
;  ALTERA_BUFFER_out[38] = 0;
	sts _ALTERA_BUFFER_out+38,R2
	.dbline 855
;  ALTERA_BUFFER_out[39] = 0;
	sts _ALTERA_BUFFER_out+39,R2
	.dbline 858
;  
;  //if (data_sync_verified == YES){
;  if ((ALTERA_BUFFER_in[0] == ALIGNED_DATA0) && (ALTERA_BUFFER_in[1] == ALIGNED_DATA1) && (ALTERA_BUFFER_in[2] == ALIGNED_DATA2) && (ALTERA_BUFFER_in[3] == ALIGNED_DATA3)){
	lds R24,_ALTERA_BUFFER_in
	cpi R24,83
	breq X154
	xjmp L268
X154:
X112:
	lds R24,_ALTERA_BUFFER_in+1
	cpi R24,89
	breq X155
	xjmp L268
X155:
X113:
	lds R24,_ALTERA_BUFFER_in+2
	cpi R24,78
	breq X156
	xjmp L268
X156:
X114:
	lds R24,_ALTERA_BUFFER_in+3
	cpi R24,67
	breq X157
	xjmp L268
X157:
X115:
	.dbline 858
	.dbline 859
;  	no_more_programs = NO;
	sts _no_more_programs,R2
	.dbline 860
; 	program_count = 1;
	ldi R24,1
	sts _program_count,R24
	.dbline 863
;  	
; 	// REG 11  	
; 	temp = ALTERA_BUFFER_in[40];
	lds R20,_ALTERA_BUFFER_in+40
	.dbline 865
; 	//if (ALTERA_BUFFER_in[48] != 0){
; 	if (smpte == NO_LOCK)
	lds R2,_smpte
	tst R2
	brne L274
X116:
	.dbline 866
; 	   vanc_detected = NO;
	clr R2
	sts _vanc_detected,R2
L274:
	.dbline 868
; 	   
; 	   temp = ALTERA_BUFFER_in[41];
	lds R20,_ALTERA_BUFFER_in+41
	.dbline 869
; 	   if (vanc_detected == YES){
	lds R24,_vanc_detected
	cpi R24,1
	brne L277
X117:
	.dbline 869
	.dbline 870
; 	   	  framerate = ALTERA_BUFFER_in[42]+1;
	lds R24,_ALTERA_BUFFER_in+42
	subi R24,255    ; addi 1
	sts _framerate,R24
	.dbline 871
; 	   	  dolbye_config = ALTERA_BUFFER_in[43]+1;
	lds R24,_ALTERA_BUFFER_in+43
	subi R24,255    ; addi 1
	sts _dolbye_config,R24
	.dbline 872
; 		  }
	xjmp L278
L277:
	.dbline 873
; 	   else{
	.dbline 874
; 	      framerate = 0;
	clr R2
	sts _framerate,R2
	.dbline 875
; 	   	  dolbye_config = 0;
	sts _dolbye_config,R2
	.dbline 876
; 		  }
L278:
	.dbline 879
; 	   //Program 1
; 	   	   
; 	   if ((smpte != NO_LOCK) && (ALTERA_BUFFER_in[48] != 0) && (vanc_detected != NO)){
	lds R2,_smpte
	tst R2
	brne X158
	xjmp L281
X158:
X118:
	lds R2,_ALTERA_BUFFER_in+48
	tst R2
	brne X159
	xjmp L281
X159:
X119:
	lds R2,_vanc_detected
	tst R2
	brne X160
	xjmp L281
X160:
X120:
	.dbline 879
	.dbline 881
; 	   	  //REG 13
; 	   	  temp = 0;
	clr R20
	.dbline 882
; 	   	  segment_id[temp] = ALTERA_BUFFER_in[48];
	ldi R24,<_segment_id
	ldi R25,>_segment_id
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,_ALTERA_BUFFER_in+48
	std z+0,R2
	.dbline 883
; 	   	  program_id[temp] = 0;
	ldi R24,<_program_id
	ldi R25,>_program_id
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 884
; 	   	  datarate[temp] = ALTERA_BUFFER_in[50]+1;
	ldi R24,<_datarate
	ldi R25,>_datarate
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+50
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 885
; 	   	  bsmod[temp] = ALTERA_BUFFER_in[51]+1;
	ldi R24,<_bsmod
	ldi R25,>_bsmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+51
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 888
; 	
; 	   	  //REG 14
; 	   	  acmod[temp] = ALTERA_BUFFER_in[52]+1;
	ldi R24,<_acmod
	ldi R25,>_acmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+52
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 889
; 	   	  clev[temp] = ALTERA_BUFFER_in[53]+1;
	ldi R24,<_clev
	ldi R25,>_clev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+53
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 890
; 	   	  slev[temp] = ALTERA_BUFFER_in[54]+1;
	ldi R24,<_slev
	ldi R25,>_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+54
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 891
; 	   	  dsurmod[temp] = ALTERA_BUFFER_in[55]+1;
	ldi R24,<_dsurmod
	ldi R25,>_dsurmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+55
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 894
; 	
; 	   	  //REG 15
; 	   	  lfeon[temp] = ALTERA_BUFFER_in[56]+1;
	ldi R24,<_lfeon
	ldi R25,>_lfeon
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+56
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 895
; 	   	  dialnorm[temp] = ALTERA_BUFFER_in[57];
	ldi R24,<_dialnorm
	ldi R25,>_dialnorm
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,_ALTERA_BUFFER_in+57
	std z+0,R2
	.dbline 896
; 	   	  xbsi1e[temp] = ALTERA_BUFFER_in[58]+1;
	ldi R24,<_xbsi1e
	ldi R25,>_xbsi1e
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+58
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 897
; 	   	  dmixmod[temp] = ALTERA_BUFFER_in[59]+1;
	ldi R24,<_dmixmod
	ldi R25,>_dmixmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+59
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 900
; 	
; 	   	  //REG 16
; 	   	  ltrt_clev[temp] = ALTERA_BUFFER_in[60]+1;
	ldi R24,<_ltrt_clev
	ldi R25,>_ltrt_clev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+60
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 901
; 	   	  ltrt_slev[temp] = ALTERA_BUFFER_in[61]+1;
	ldi R24,<_ltrt_slev
	ldi R25,>_ltrt_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+61
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 902
; 	   	  loro_clev[temp] = ALTERA_BUFFER_in[62]+1;
	ldi R24,<_loro_clev
	ldi R25,>_loro_clev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+62
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 903
; 	   	  loro_slev[temp] = ALTERA_BUFFER_in[63]+1;
	ldi R24,<_loro_slev
	ldi R25,>_loro_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+63
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 904
; 	   	  }
	xjmp L282
L281:
	.dbline 905
; 	   else{
	.dbline 906
; 	      temp = 0;
	clr R20
	.dbline 907
; 	   	  segment_id[temp] = 0;
	ldi R24,<_segment_id
	ldi R25,>_segment_id
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 908
; 	   	  program_id[temp] = 0;
	ldi R24,<_program_id
	ldi R25,>_program_id
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 909
; 	   	  datarate[temp] = 0;
	ldi R24,<_datarate
	ldi R25,>_datarate
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 910
; 	   	  bsmod[temp] = 0;
	ldi R24,<_bsmod
	ldi R25,>_bsmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 913
; 	
; 	   	  //REG 14
; 	   	  acmod[temp] = 0;
	ldi R24,<_acmod
	ldi R25,>_acmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 914
; 	   	  clev[temp] = 0;
	ldi R24,<_clev
	ldi R25,>_clev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 915
; 	   	  slev[temp] = 0;
	ldi R24,<_slev
	ldi R25,>_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 916
; 	   	  dsurmod[temp] = 0;
	ldi R24,<_dsurmod
	ldi R25,>_dsurmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 919
; 	
; 	   	  //REG 15
; 	   	  lfeon[temp] = 0;
	ldi R24,<_lfeon
	ldi R25,>_lfeon
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 920
; 	   	  dialnorm[temp] = 0;
	ldi R24,<_dialnorm
	ldi R25,>_dialnorm
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 921
; 	   	  xbsi1e[temp] = 0;
	ldi R24,<_xbsi1e
	ldi R25,>_xbsi1e
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 922
; 	   	  dmixmod[temp] = 0;
	ldi R24,<_dmixmod
	ldi R25,>_dmixmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 925
; 	
; 	   	  //REG 16
; 	   	  ltrt_clev[temp] = 0;
	ldi R24,<_ltrt_clev
	ldi R25,>_ltrt_clev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 926
; 	   	  ltrt_slev[temp] = 0;
	ldi R24,<_ltrt_slev
	ldi R25,>_ltrt_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 927
; 	   	  loro_clev[temp] = 0;
	ldi R24,<_loro_clev
	ldi R25,>_loro_clev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 928
; 	   	  loro_slev[temp] = 0;
	ldi R24,<_loro_slev
	ldi R25,>_loro_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 929
; 	   	  ALTERA_BUFFER_in[83] = 8;
	ldi R24,8
	sts _ALTERA_BUFFER_in+83,R24
	.dbline 930
; 		  }
L282:
	.dbline 933
; 	   
; 	   //Program 2
; 	   temp = 1;
	ldi R20,1
	.dbline 935
; 	
; 	   if ((ALTERA_BUFFER_in[83] != 8) && (smpte != NO_LOCK) && (vanc_detected != NO)){
	lds R24,_ALTERA_BUFFER_in+83
	cpi R24,8
	brne X161
	xjmp L300
X161:
X121:
	lds R2,_smpte
	tst R2
	brne X162
	xjmp L300
X162:
X122:
	lds R2,_vanc_detected
	tst R2
	brne X163
	xjmp L300
X163:
X123:
	.dbline 935
	.dbline 936
; 	   	  program_count++;
	lds R24,_program_count
	subi R24,255    ; addi 1
	sts _program_count,R24
	.dbline 937
; 	   	  segment_id[temp] = ALTERA_BUFFER_in[80];
	ldi R24,<_segment_id
	ldi R25,>_segment_id
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,_ALTERA_BUFFER_in+80
	std z+0,R2
	.dbline 938
; 	   	  program_id[temp] = 1;
	ldi R24,<_program_id
	ldi R25,>_program_id
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 939
; 	   	  datarate[temp] = ALTERA_BUFFER_in[82]+1;
	ldi R24,<_datarate
	ldi R25,>_datarate
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+82
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 940
; 	   	  bsmod[temp] = ALTERA_BUFFER_in[83]+1;
	ldi R24,<_bsmod
	ldi R25,>_bsmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+83
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 942
; 	
; 	   	  acmod[temp] = ALTERA_BUFFER_in[84]+1;
	ldi R24,<_acmod
	ldi R25,>_acmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+84
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 943
; 	   	  clev[temp] = ALTERA_BUFFER_in[85]+1;
	ldi R24,<_clev
	ldi R25,>_clev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+85
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 944
; 	   	  slev[temp] = ALTERA_BUFFER_in[86]+1;
	ldi R24,<_slev
	ldi R25,>_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+86
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 945
; 	   	  dsurmod[temp] = ALTERA_BUFFER_in[87]+1;
	ldi R24,<_dsurmod
	ldi R25,>_dsurmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+87
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 947
; 	
; 	   	  lfeon[temp] = ALTERA_BUFFER_in[88]+1;
	ldi R24,<_lfeon
	ldi R25,>_lfeon
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+88
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 948
; 	   	  dialnorm[temp] = ALTERA_BUFFER_in[89];
	ldi R24,<_dialnorm
	ldi R25,>_dialnorm
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,_ALTERA_BUFFER_in+89
	std z+0,R2
	.dbline 949
; 	   	  xbsi1e[temp] = ALTERA_BUFFER_in[90]+1;
	ldi R24,<_xbsi1e
	ldi R25,>_xbsi1e
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+90
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 950
; 	   	  dmixmod[temp] = ALTERA_BUFFER_in[91]+1;
	ldi R24,<_dmixmod
	ldi R25,>_dmixmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+91
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 952
; 	
; 	   	  ltrt_clev[temp] = ALTERA_BUFFER_in[92]+1;
	ldi R24,<_ltrt_clev
	ldi R25,>_ltrt_clev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+92
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 953
; 	   	  ltrt_slev[temp] = ALTERA_BUFFER_in[93]+1;
	ldi R24,<_ltrt_slev
	ldi R25,>_ltrt_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+93
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 954
; 	   	  loro_clev[temp] = ALTERA_BUFFER_in[94]+1;
	ldi R24,<_loro_clev
	ldi R25,>_loro_clev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+94
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 955
; 	 	  loro_slev[temp] = ALTERA_BUFFER_in[95]+1;
	ldi R24,<_loro_slev
	ldi R25,>_loro_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+95
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 956
; 		  }
	xjmp L301
L300:
	.dbline 957
; 	   else{
	.dbline 958
; 	   	  no_more_programs = YES;
	ldi R24,1
	sts _no_more_programs,R24
	.dbline 959
; 	   	  segment_id[temp] = ALTERA_BUFFER_in[80];
	ldi R24,<_segment_id
	ldi R25,>_segment_id
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,_ALTERA_BUFFER_in+80
	std z+0,R2
	.dbline 960
; 	 	  program_id[temp] = 1;
	ldi R24,<_program_id
	ldi R25,>_program_id
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 961
; 	 	  datarate[temp] = 0;
	ldi R24,<_datarate
	ldi R25,>_datarate
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 962
; 	 	  bsmod[temp] = 0;
	ldi R24,<_bsmod
	ldi R25,>_bsmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 964
; 	
; 	 	  acmod[temp] = 0;
	ldi R24,<_acmod
	ldi R25,>_acmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 965
; 	 	  clev[temp] = 0;
	ldi R24,<_clev
	ldi R25,>_clev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 966
; 	 	  slev[temp] = 0;
	ldi R24,<_slev
	ldi R25,>_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 967
; 	 	  dsurmod[temp] = 0;
	ldi R24,<_dsurmod
	ldi R25,>_dsurmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 969
; 	
; 	 	  lfeon[temp] = 0;
	ldi R24,<_lfeon
	ldi R25,>_lfeon
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 970
; 	 	  dialnorm[temp] = 0;
	ldi R24,<_dialnorm
	ldi R25,>_dialnorm
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 971
; 	 	  xbsi1e[temp] = 0;
	ldi R24,<_xbsi1e
	ldi R25,>_xbsi1e
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 972
; 	 	  dmixmod[temp] = 0;
	ldi R24,<_dmixmod
	ldi R25,>_dmixmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 974
; 	
; 	 	  ltrt_clev[temp] = 0;
	ldi R24,<_ltrt_clev
	ldi R25,>_ltrt_clev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 975
; 	 	  ltrt_slev[temp] = 0;
	ldi R24,<_ltrt_slev
	ldi R25,>_ltrt_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 976
; 	 	  loro_clev[temp] = 0;
	ldi R24,<_loro_clev
	ldi R25,>_loro_clev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 977
; 	 	  loro_slev[temp] = 0;
	ldi R24,<_loro_slev
	ldi R25,>_loro_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 978
; 		  }
L301:
	.dbline 981
; 	
; 		//Program 3
; 		temp = 2;
	ldi R20,2
	.dbline 982
; 		if ((no_more_programs == YES) || (ALTERA_BUFFER_in[115] == 8)){
	lds R24,_no_more_programs
	cpi R24,1
	breq L322
X124:
	lds R24,_ALTERA_BUFFER_in+115
	cpi R24,8
	breq X164
	xjmp L319
X164:
X125:
L322:
	.dbline 982
	.dbline 983
; 		   no_more_programs = YES;
	ldi R24,1
	sts _no_more_programs,R24
	.dbline 984
; 	 	   segment_id[temp] = ALTERA_BUFFER_in[112];
	ldi R24,<_segment_id
	ldi R25,>_segment_id
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,_ALTERA_BUFFER_in+112
	std z+0,R2
	.dbline 985
; 	 	   program_id[temp] = 2;
	ldi R24,<_program_id
	ldi R25,>_program_id
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 986
; 	 	   datarate[temp] = 0;
	ldi R24,<_datarate
	ldi R25,>_datarate
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 987
; 	 	   bsmod[temp] = 0;
	ldi R24,<_bsmod
	ldi R25,>_bsmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 989
; 	
; 	 	   acmod[temp] = 0;
	ldi R24,<_acmod
	ldi R25,>_acmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 990
; 	 	   clev[temp] = 0;
	ldi R24,<_clev
	ldi R25,>_clev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 991
; 	 	   slev[temp] = 0;
	ldi R24,<_slev
	ldi R25,>_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 992
; 	 	   dsurmod[temp] = 0;
	ldi R24,<_dsurmod
	ldi R25,>_dsurmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 994
; 	
; 	 	   lfeon[temp] = 0;
	ldi R24,<_lfeon
	ldi R25,>_lfeon
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 995
; 	 	   dialnorm[temp] = 0;
	ldi R24,<_dialnorm
	ldi R25,>_dialnorm
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 996
; 	 	   xbsi1e[temp] = 0;
	ldi R24,<_xbsi1e
	ldi R25,>_xbsi1e
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 997
; 	 	   dmixmod[temp] = 0;
	ldi R24,<_dmixmod
	ldi R25,>_dmixmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 999
; 	
; 	 	   ltrt_clev[temp] = 0;
	ldi R24,<_ltrt_clev
	ldi R25,>_ltrt_clev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1000
; 	 	   ltrt_slev[temp] = 0;
	ldi R24,<_ltrt_slev
	ldi R25,>_ltrt_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1001
; 	 	   loro_clev[temp] = 0;
	ldi R24,<_loro_clev
	ldi R25,>_loro_clev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1002
; 	 	   loro_slev[temp] = 0;
	ldi R24,<_loro_slev
	ldi R25,>_loro_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1003
; 		   }
	xjmp L320
L319:
	.dbline 1004
; 		 else{
	.dbline 1005
; 		   program_count++;
	lds R24,_program_count
	subi R24,255    ; addi 1
	sts _program_count,R24
	.dbline 1006
; 	 	   segment_id[temp] = ALTERA_BUFFER_in[112];
	ldi R24,<_segment_id
	ldi R25,>_segment_id
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,_ALTERA_BUFFER_in+112
	std z+0,R2
	.dbline 1007
; 	 	   program_id[temp] = 2;
	ldi R24,<_program_id
	ldi R25,>_program_id
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 1008
; 	 	   datarate[temp] = ALTERA_BUFFER_in[114]+1;
	ldi R24,<_datarate
	ldi R25,>_datarate
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+114
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1009
; 	 	   bsmod[temp] = ALTERA_BUFFER_in[115]+1;
	ldi R24,<_bsmod
	ldi R25,>_bsmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+115
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1011
; 	
; 	 	   acmod[temp] = ALTERA_BUFFER_in[116]+1;
	ldi R24,<_acmod
	ldi R25,>_acmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+116
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1012
; 	 	   clev[temp] = ALTERA_BUFFER_in[117]+1;
	ldi R24,<_clev
	ldi R25,>_clev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+117
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1013
; 	 	   slev[temp] = ALTERA_BUFFER_in[118]+1;
	ldi R24,<_slev
	ldi R25,>_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+118
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1014
; 	 	   dsurmod[temp] = ALTERA_BUFFER_in[119]+1;
	ldi R24,<_dsurmod
	ldi R25,>_dsurmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+119
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1016
; 	
; 	 	   lfeon[temp] = ALTERA_BUFFER_in[120]+1;
	ldi R24,<_lfeon
	ldi R25,>_lfeon
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+120
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1017
; 	 	   dialnorm[temp] = ALTERA_BUFFER_in[121];
	ldi R24,<_dialnorm
	ldi R25,>_dialnorm
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,_ALTERA_BUFFER_in+121
	std z+0,R2
	.dbline 1018
; 	 	   xbsi1e[temp] = ALTERA_BUFFER_in[122]+1;
	ldi R24,<_xbsi1e
	ldi R25,>_xbsi1e
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+122
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1019
; 	 	   dmixmod[temp] = ALTERA_BUFFER_in[123]+1;
	ldi R24,<_dmixmod
	ldi R25,>_dmixmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+123
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1021
; 	
; 	 	   ltrt_clev[temp] = ALTERA_BUFFER_in[124]+1;
	ldi R24,<_ltrt_clev
	ldi R25,>_ltrt_clev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+124
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1022
; 	 	   ltrt_slev[temp] = ALTERA_BUFFER_in[125]+1;
	ldi R24,<_ltrt_slev
	ldi R25,>_ltrt_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+125
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1023
; 	 	   loro_clev[temp] = ALTERA_BUFFER_in[126]+1;
	ldi R24,<_loro_clev
	ldi R25,>_loro_clev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+126
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1024
; 	 	   loro_slev[temp] = ALTERA_BUFFER_in[127]+1;
	ldi R24,<_loro_slev
	ldi R25,>_loro_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+127
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1025
; 		   }
L320:
	.dbline 1028
; 	
; 		 //Program 4
; 		 temp = 3;
	ldi R20,3
	.dbline 1030
; 	
; 		 if ((ALTERA_BUFFER_in[147] == 8) || (no_more_programs == YES)){
	lds R24,_ALTERA_BUFFER_in+147
	cpi R24,8
	breq L342
X126:
	lds R24,_no_more_programs
	cpi R24,1
	breq X165
	xjmp L339
X165:
X127:
L342:
	.dbline 1030
	.dbline 1031
; 		 	no_more_programs = YES;
	ldi R24,1
	sts _no_more_programs,R24
	.dbline 1032
; 	 		segment_id[temp] = ALTERA_BUFFER_in[144];
	ldi R24,<_segment_id
	ldi R25,>_segment_id
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,_ALTERA_BUFFER_in+144
	std z+0,R2
	.dbline 1033
; 	 		program_id[temp] = 3;
	ldi R24,<_program_id
	ldi R25,>_program_id
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,3
	std z+0,R24
	.dbline 1034
; 	 		datarate[temp] = 0;
	ldi R24,<_datarate
	ldi R25,>_datarate
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1035
; 	 		bsmod[temp] = 0;
	ldi R24,<_bsmod
	ldi R25,>_bsmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1037
; 	
; 	 		acmod[temp] = 0;
	ldi R24,<_acmod
	ldi R25,>_acmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1038
; 	 		clev[temp] = 0;
	ldi R24,<_clev
	ldi R25,>_clev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1039
; 	 		slev[temp] = 0;
	ldi R24,<_slev
	ldi R25,>_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1040
; 	 		dsurmod[temp] = 0;
	ldi R24,<_dsurmod
	ldi R25,>_dsurmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1042
; 	
; 	 		lfeon[temp] = 0;
	ldi R24,<_lfeon
	ldi R25,>_lfeon
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1043
; 	 		dialnorm[temp] = 0;
	ldi R24,<_dialnorm
	ldi R25,>_dialnorm
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1044
; 	 		xbsi1e[temp] = 0;
	ldi R24,<_xbsi1e
	ldi R25,>_xbsi1e
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1045
; 	 		dmixmod[temp] = 0;
	ldi R24,<_dmixmod
	ldi R25,>_dmixmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1047
; 	
; 	 		ltrt_clev[temp] = 0;
	ldi R24,<_ltrt_clev
	ldi R25,>_ltrt_clev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1048
; 	 		ltrt_slev[temp] = 0;
	ldi R24,<_ltrt_slev
	ldi R25,>_ltrt_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1049
; 	 		loro_clev[temp] = 0;
	ldi R24,<_loro_clev
	ldi R25,>_loro_clev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1050
; 	 		loro_slev[temp] = 0;
	ldi R24,<_loro_slev
	ldi R25,>_loro_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1051
; 			}
	xjmp L340
L339:
	.dbline 1052
; 	     else{
	.dbline 1053
; 		 	program_count++;
	lds R24,_program_count
	subi R24,255    ; addi 1
	sts _program_count,R24
	.dbline 1054
; 	 		segment_id[temp] = ALTERA_BUFFER_in[144];
	ldi R24,<_segment_id
	ldi R25,>_segment_id
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,_ALTERA_BUFFER_in+144
	std z+0,R2
	.dbline 1055
; 	 		program_id[temp] = 3;
	ldi R24,<_program_id
	ldi R25,>_program_id
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,3
	std z+0,R24
	.dbline 1056
; 	 		datarate[temp] = ALTERA_BUFFER_in[146]+1;
	ldi R24,<_datarate
	ldi R25,>_datarate
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+146
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1057
; 	 		bsmod[temp] = ALTERA_BUFFER_in[147]+1;
	ldi R24,<_bsmod
	ldi R25,>_bsmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+147
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1059
; 	
; 	 		acmod[temp] = ALTERA_BUFFER_in[148]+1;
	ldi R24,<_acmod
	ldi R25,>_acmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+148
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1060
; 	 		clev[temp] = ALTERA_BUFFER_in[149]+1;
	ldi R24,<_clev
	ldi R25,>_clev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+149
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1061
; 	 		slev[temp] = ALTERA_BUFFER_in[150]+1;
	ldi R24,<_slev
	ldi R25,>_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+150
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1062
; 	 		dsurmod[temp] = ALTERA_BUFFER_in[151]+1;
	ldi R24,<_dsurmod
	ldi R25,>_dsurmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+151
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1064
; 	
; 	 		lfeon[temp] = ALTERA_BUFFER_in[152]+1;
	ldi R24,<_lfeon
	ldi R25,>_lfeon
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+152
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1065
; 	 		dialnorm[temp] = ALTERA_BUFFER_in[153];
	ldi R24,<_dialnorm
	ldi R25,>_dialnorm
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,_ALTERA_BUFFER_in+153
	std z+0,R2
	.dbline 1066
; 	 		xbsi1e[temp] = ALTERA_BUFFER_in[154]+1;
	ldi R24,<_xbsi1e
	ldi R25,>_xbsi1e
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+154
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1067
; 	 		dmixmod[temp] = ALTERA_BUFFER_in[155]+1;
	ldi R24,<_dmixmod
	ldi R25,>_dmixmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+155
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1069
; 	
; 	 		ltrt_clev[temp] = ALTERA_BUFFER_in[156]+1;
	ldi R24,<_ltrt_clev
	ldi R25,>_ltrt_clev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+156
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1070
; 	 		ltrt_slev[temp] = ALTERA_BUFFER_in[157]+1;
	ldi R24,<_ltrt_slev
	ldi R25,>_ltrt_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+157
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1071
; 	 		loro_clev[temp] = ALTERA_BUFFER_in[158]+1;
	ldi R24,<_loro_clev
	ldi R25,>_loro_clev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+158
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1072
; 	 		loro_slev[temp] = ALTERA_BUFFER_in[159]+1;
	ldi R24,<_loro_slev
	ldi R25,>_loro_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+159
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1073
; 			}
L340:
	.dbline 1076
; 	
; 		//Program 5
; 		temp = 4;
	ldi R20,4
	.dbline 1077
; 		if ((ALTERA_BUFFER_in[179] == 8) || (no_more_programs == YES)){
	lds R24,_ALTERA_BUFFER_in+179
	cpi R24,8
	breq L362
X128:
	lds R24,_no_more_programs
	cpi R24,1
	breq X166
	xjmp L359
X166:
X129:
L362:
	.dbline 1077
	.dbline 1078
; 		   no_more_programs = YES;
	ldi R24,1
	sts _no_more_programs,R24
	.dbline 1079
; 	 	   segment_id[temp] = ALTERA_BUFFER_in[176];
	ldi R24,<_segment_id
	ldi R25,>_segment_id
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,_ALTERA_BUFFER_in+176
	std z+0,R2
	.dbline 1080
; 	 	   program_id[temp] = 4;
	ldi R24,<_program_id
	ldi R25,>_program_id
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,4
	std z+0,R24
	.dbline 1081
; 	 	   datarate[temp] = 0;
	ldi R24,<_datarate
	ldi R25,>_datarate
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1082
; 	 	   bsmod[temp] = 0;
	ldi R24,<_bsmod
	ldi R25,>_bsmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1084
; 	
; 	 	   acmod[temp] = 0;
	ldi R24,<_acmod
	ldi R25,>_acmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1085
; 	 	   clev[temp] = 0;
	ldi R24,<_clev
	ldi R25,>_clev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1086
; 	 	   slev[temp] = 0;
	ldi R24,<_slev
	ldi R25,>_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1087
; 	 	   dsurmod[temp] = 0;
	ldi R24,<_dsurmod
	ldi R25,>_dsurmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1089
; 	
; 	 	   lfeon[temp] = 0;
	ldi R24,<_lfeon
	ldi R25,>_lfeon
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1090
; 	 	   dialnorm[temp] = 0;
	ldi R24,<_dialnorm
	ldi R25,>_dialnorm
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1091
; 	 	   xbsi1e[temp] = 0;
	ldi R24,<_xbsi1e
	ldi R25,>_xbsi1e
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1092
; 	 	   dmixmod[temp] = 0;
	ldi R24,<_dmixmod
	ldi R25,>_dmixmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1094
; 	
; 	 	   ltrt_clev[temp] = 0;
	ldi R24,<_ltrt_clev
	ldi R25,>_ltrt_clev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1095
; 	 	   ltrt_slev[temp] = 0;
	ldi R24,<_ltrt_slev
	ldi R25,>_ltrt_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1096
; 	 	   loro_clev[temp] = 0;
	ldi R24,<_loro_clev
	ldi R25,>_loro_clev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1097
; 	 	   loro_slev[temp] = 0;
	ldi R24,<_loro_slev
	ldi R25,>_loro_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1098
; 		   }
	xjmp L360
L359:
	.dbline 1099
; 		 else{
	.dbline 1100
; 		   program_count++;
	lds R24,_program_count
	subi R24,255    ; addi 1
	sts _program_count,R24
	.dbline 1101
; 	 	   segment_id[temp] = ALTERA_BUFFER_in[176];
	ldi R24,<_segment_id
	ldi R25,>_segment_id
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,_ALTERA_BUFFER_in+176
	std z+0,R2
	.dbline 1102
; 	 	   program_id[temp] = 4;
	ldi R24,<_program_id
	ldi R25,>_program_id
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,4
	std z+0,R24
	.dbline 1103
; 	 	   datarate[temp] = ALTERA_BUFFER_in[178]+1;
	ldi R24,<_datarate
	ldi R25,>_datarate
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+178
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1104
; 	 	   bsmod[temp] = ALTERA_BUFFER_in[179]+1;
	ldi R24,<_bsmod
	ldi R25,>_bsmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+179
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1106
; 	
; 	 	   acmod[temp] = ALTERA_BUFFER_in[180]+1;
	ldi R24,<_acmod
	ldi R25,>_acmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+180
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1107
; 	 	   clev[temp] = ALTERA_BUFFER_in[181]+1;
	ldi R24,<_clev
	ldi R25,>_clev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+181
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1108
; 	 	   slev[temp] = ALTERA_BUFFER_in[182]+1;
	ldi R24,<_slev
	ldi R25,>_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+182
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1109
; 	 	   dsurmod[temp] = ALTERA_BUFFER_in[183]+1;
	ldi R24,<_dsurmod
	ldi R25,>_dsurmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+183
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1111
; 	
; 	 	   lfeon[temp] = ALTERA_BUFFER_in[184]+1;
	ldi R24,<_lfeon
	ldi R25,>_lfeon
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+184
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1112
; 	 	   dialnorm[temp] = ALTERA_BUFFER_in[185];
	ldi R24,<_dialnorm
	ldi R25,>_dialnorm
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,_ALTERA_BUFFER_in+185
	std z+0,R2
	.dbline 1113
; 	 	   xbsi1e[temp] = ALTERA_BUFFER_in[186]+1;
	ldi R24,<_xbsi1e
	ldi R25,>_xbsi1e
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+186
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1114
; 	 	   dmixmod[temp] = ALTERA_BUFFER_in[187]+1;
	ldi R24,<_dmixmod
	ldi R25,>_dmixmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+187
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1116
; 	
; 	 	   ltrt_clev[temp] = ALTERA_BUFFER_in[188]+1;
	ldi R24,<_ltrt_clev
	ldi R25,>_ltrt_clev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+188
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1117
; 	 	   ltrt_slev[temp] = ALTERA_BUFFER_in[189]+1;
	ldi R24,<_ltrt_slev
	ldi R25,>_ltrt_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+189
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1118
; 	 	   loro_clev[temp] = ALTERA_BUFFER_in[190]+1;
	ldi R24,<_loro_clev
	ldi R25,>_loro_clev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+190
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1119
; 	 	   loro_slev[temp] = ALTERA_BUFFER_in[191]+1;
	ldi R24,<_loro_slev
	ldi R25,>_loro_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+191
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1120
; 		   }
L360:
	.dbline 1123
; 	
; 		//Program 6
; 		temp = 5;
	ldi R20,5
	.dbline 1124
; 		if ((ALTERA_BUFFER_in[211] == 8) || (no_more_programs == YES)){
	lds R24,_ALTERA_BUFFER_in+211
	cpi R24,8
	breq L382
X130:
	lds R24,_no_more_programs
	cpi R24,1
	breq X167
	xjmp L379
X167:
X131:
L382:
	.dbline 1124
	.dbline 1125
; 		   no_more_programs = YES;
	ldi R24,1
	sts _no_more_programs,R24
	.dbline 1126
; 	 	   segment_id[temp] = ALTERA_BUFFER_in[176];
	ldi R24,<_segment_id
	ldi R25,>_segment_id
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,_ALTERA_BUFFER_in+176
	std z+0,R2
	.dbline 1127
; 	 	   program_id[temp] = 5;
	ldi R24,<_program_id
	ldi R25,>_program_id
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,5
	std z+0,R24
	.dbline 1128
; 	 	   datarate[temp] = 0;
	ldi R24,<_datarate
	ldi R25,>_datarate
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1129
; 	 	   bsmod[temp] = 0;
	ldi R24,<_bsmod
	ldi R25,>_bsmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1131
; 	
; 	 	   acmod[temp] = 0;
	ldi R24,<_acmod
	ldi R25,>_acmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1132
; 	 	   clev[temp] = 0;
	ldi R24,<_clev
	ldi R25,>_clev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1133
; 	 	   slev[temp] = 0;
	ldi R24,<_slev
	ldi R25,>_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1134
; 	 	   dsurmod[temp] = 0;
	ldi R24,<_dsurmod
	ldi R25,>_dsurmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1136
; 	
; 	 	   lfeon[temp] = 0;
	ldi R24,<_lfeon
	ldi R25,>_lfeon
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1137
; 	 	   dialnorm[temp] = 0;
	ldi R24,<_dialnorm
	ldi R25,>_dialnorm
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1138
; 	 	   xbsi1e[temp] = 0;
	ldi R24,<_xbsi1e
	ldi R25,>_xbsi1e
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1139
; 	 	   dmixmod[temp] = 0;
	ldi R24,<_dmixmod
	ldi R25,>_dmixmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1141
; 	
; 	 	   ltrt_clev[temp] = 0;
	ldi R24,<_ltrt_clev
	ldi R25,>_ltrt_clev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1142
; 	 	   ltrt_slev[temp] = 0;
	ldi R24,<_ltrt_slev
	ldi R25,>_ltrt_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1143
; 	 	   loro_clev[temp] = 0;
	ldi R24,<_loro_clev
	ldi R25,>_loro_clev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1144
; 	 	   loro_slev[temp] = 0;
	ldi R24,<_loro_slev
	ldi R25,>_loro_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1145
; 		   }
	xjmp L380
L379:
	.dbline 1146
; 		 else{
	.dbline 1147
; 		   program_count++;
	lds R24,_program_count
	subi R24,255    ; addi 1
	sts _program_count,R24
	.dbline 1148
; 	 	   segment_id[temp] = ALTERA_BUFFER_in[208];
	ldi R24,<_segment_id
	ldi R25,>_segment_id
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,_ALTERA_BUFFER_in+208
	std z+0,R2
	.dbline 1149
; 	 	   program_id[temp] = 5;
	ldi R24,<_program_id
	ldi R25,>_program_id
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,5
	std z+0,R24
	.dbline 1150
; 	 	   datarate[temp] = ALTERA_BUFFER_in[210]+1;
	ldi R24,<_datarate
	ldi R25,>_datarate
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+210
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1151
; 	 	   bsmod[temp] = ALTERA_BUFFER_in[211]+1;
	ldi R24,<_bsmod
	ldi R25,>_bsmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+211
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1153
; 	
; 	 	   acmod[temp] = ALTERA_BUFFER_in[212]+1;
	ldi R24,<_acmod
	ldi R25,>_acmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+212
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1154
; 	 	   clev[temp] = ALTERA_BUFFER_in[213]+1;
	ldi R24,<_clev
	ldi R25,>_clev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+213
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1155
; 	 	   slev[temp] = ALTERA_BUFFER_in[214]+1;
	ldi R24,<_slev
	ldi R25,>_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+214
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1156
; 	 	   dsurmod[temp] = ALTERA_BUFFER_in[215]+1;
	ldi R24,<_dsurmod
	ldi R25,>_dsurmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+215
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1158
; 	
; 	 	   lfeon[temp] = ALTERA_BUFFER_in[216]+1;
	ldi R24,<_lfeon
	ldi R25,>_lfeon
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+216
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1159
; 	 	   dialnorm[temp] = ALTERA_BUFFER_in[217];
	ldi R24,<_dialnorm
	ldi R25,>_dialnorm
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,_ALTERA_BUFFER_in+217
	std z+0,R2
	.dbline 1160
; 	 	   xbsi1e[temp] = ALTERA_BUFFER_in[218]+1;
	ldi R24,<_xbsi1e
	ldi R25,>_xbsi1e
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+218
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1161
; 	 	   dmixmod[temp] = ALTERA_BUFFER_in[219]+1;
	ldi R24,<_dmixmod
	ldi R25,>_dmixmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+219
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1163
; 	
; 	 	   ltrt_clev[temp] = ALTERA_BUFFER_in[220]+1;
	ldi R24,<_ltrt_clev
	ldi R25,>_ltrt_clev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+220
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1164
; 	 	   ltrt_slev[temp] = ALTERA_BUFFER_in[221]+1;
	ldi R24,<_ltrt_slev
	ldi R25,>_ltrt_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+221
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1165
; 	 	   loro_clev[temp] = ALTERA_BUFFER_in[222]+1;
	ldi R24,<_loro_clev
	ldi R25,>_loro_clev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+222
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1166
; 	 	   loro_slev[temp]= ALTERA_BUFFER_in[223]+1;
	ldi R24,<_loro_slev
	ldi R25,>_loro_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+223
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1167
; 		   }
L380:
	.dbline 1170
; 	
; 		 //Program 7
; 		 temp = 6;
	ldi R20,6
	.dbline 1172
; 	
; 		 if ((ALTERA_BUFFER_in[243] == 8) || (no_more_programs == YES)){
	lds R24,_ALTERA_BUFFER_in+243
	cpi R24,8
	breq L402
X132:
	lds R24,_no_more_programs
	cpi R24,1
	breq X168
	xjmp L399
X168:
X133:
L402:
	.dbline 1172
	.dbline 1173
; 		 	no_more_programs = YES;
	ldi R24,1
	sts _no_more_programs,R24
	.dbline 1174
; 	 	 	segment_id[temp] = ALTERA_BUFFER_in[240];
	ldi R24,<_segment_id
	ldi R25,>_segment_id
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,_ALTERA_BUFFER_in+240
	std z+0,R2
	.dbline 1175
; 	 	 	program_id[temp] = 6;
	ldi R24,<_program_id
	ldi R25,>_program_id
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,6
	std z+0,R24
	.dbline 1176
; 		 	datarate[temp] = 0;
	ldi R24,<_datarate
	ldi R25,>_datarate
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1177
; 	 		bsmod[temp] = 0;
	ldi R24,<_bsmod
	ldi R25,>_bsmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1179
; 	
; 	 		acmod[temp] = 0;
	ldi R24,<_acmod
	ldi R25,>_acmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1180
; 	 		clev[temp] = 0;
	ldi R24,<_clev
	ldi R25,>_clev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1181
; 	 		slev[temp] = 0;
	ldi R24,<_slev
	ldi R25,>_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1182
; 	 		dsurmod[temp] = 0;
	ldi R24,<_dsurmod
	ldi R25,>_dsurmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1184
; 	
; 	 		lfeon[temp] = 0;
	ldi R24,<_lfeon
	ldi R25,>_lfeon
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1185
; 	 		dialnorm[temp] = 0;
	ldi R24,<_dialnorm
	ldi R25,>_dialnorm
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1186
; 	 		xbsi1e[temp] = 0;
	ldi R24,<_xbsi1e
	ldi R25,>_xbsi1e
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1187
; 	 		dmixmod[temp] = 0;
	ldi R24,<_dmixmod
	ldi R25,>_dmixmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1189
; 	
; 	 		ltrt_clev[temp] = 0;
	ldi R24,<_ltrt_clev
	ldi R25,>_ltrt_clev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1190
; 	 		ltrt_slev[temp] = 0;
	ldi R24,<_ltrt_slev
	ldi R25,>_ltrt_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1191
; 	 		loro_clev[temp] = 0;
	ldi R24,<_loro_clev
	ldi R25,>_loro_clev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1192
; 	 		loro_slev[temp] = 0;
	ldi R24,<_loro_slev
	ldi R25,>_loro_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1193
; 			}
	xjmp L400
L399:
	.dbline 1194
; 		  else{
	.dbline 1195
; 		  	program_count++;
	lds R24,_program_count
	subi R24,255    ; addi 1
	sts _program_count,R24
	.dbline 1196
; 	 	  	segment_id[temp] = ALTERA_BUFFER_in[240];
	ldi R24,<_segment_id
	ldi R25,>_segment_id
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,_ALTERA_BUFFER_in+240
	std z+0,R2
	.dbline 1197
; 	 	  	program_id[temp] = 6;
	ldi R24,<_program_id
	ldi R25,>_program_id
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,6
	std z+0,R24
	.dbline 1198
; 	 	  	datarate[temp] = ALTERA_BUFFER_in[242]+1;
	ldi R24,<_datarate
	ldi R25,>_datarate
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+242
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1199
; 	 	  	bsmod[temp] = ALTERA_BUFFER_in[243]+1;
	ldi R24,<_bsmod
	ldi R25,>_bsmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+243
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1201
; 	
; 	 		acmod[temp] = ALTERA_BUFFER_in[244]+1;
	ldi R24,<_acmod
	ldi R25,>_acmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+244
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1202
; 	 		clev[temp] = ALTERA_BUFFER_in[245]+1;
	ldi R24,<_clev
	ldi R25,>_clev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+245
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1203
; 	 		slev[temp] = ALTERA_BUFFER_in[246]+1;
	ldi R24,<_slev
	ldi R25,>_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+246
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1204
; 	 		dsurmod[temp] = ALTERA_BUFFER_in[247]+1;
	ldi R24,<_dsurmod
	ldi R25,>_dsurmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+247
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1206
; 	
; 	 		lfeon[temp] = ALTERA_BUFFER_in[248]+1;
	ldi R24,<_lfeon
	ldi R25,>_lfeon
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+248
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1207
; 	 		dialnorm[temp] = ALTERA_BUFFER_in[249];
	ldi R24,<_dialnorm
	ldi R25,>_dialnorm
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,_ALTERA_BUFFER_in+249
	std z+0,R2
	.dbline 1208
; 	 		xbsi1e[temp] = ALTERA_BUFFER_in[250]+1;
	ldi R24,<_xbsi1e
	ldi R25,>_xbsi1e
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+250
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1209
; 	 		dmixmod[temp] = ALTERA_BUFFER_in[251]+1;
	ldi R24,<_dmixmod
	ldi R25,>_dmixmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+251
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1211
; 	
; 	 		ltrt_clev[temp] = ALTERA_BUFFER_in[252]+1;
	ldi R24,<_ltrt_clev
	ldi R25,>_ltrt_clev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+252
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1212
; 	 		ltrt_slev[temp] = ALTERA_BUFFER_in[253]+1;
	ldi R24,<_ltrt_slev
	ldi R25,>_ltrt_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+253
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1213
; 	 		loro_clev[temp] = ALTERA_BUFFER_in[254]+1;
	ldi R24,<_loro_clev
	ldi R25,>_loro_clev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+254
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1214
; 	 		loro_slev[temp] = ALTERA_BUFFER_in[255]+1;
	ldi R24,<_loro_slev
	ldi R25,>_loro_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+255
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1215
; 			}
L400:
	.dbline 1218
; 	
; 		//Program 8
; 		temp = 7;
	ldi R20,7
	.dbline 1220
; 	
; 		if ((ALTERA_BUFFER_in[275] == 8) || (no_more_programs == YES)){
	lds R24,_ALTERA_BUFFER_in+275
	cpi R24,8
	breq L422
X134:
	lds R24,_no_more_programs
	cpi R24,1
	breq X169
	xjmp L419
X169:
X135:
L422:
	.dbline 1220
	.dbline 1221
; 		   no_more_programs = YES;
	ldi R24,1
	sts _no_more_programs,R24
	.dbline 1222
; 	 	   segment_id[temp] = ALTERA_BUFFER_in[272];
	ldi R24,<_segment_id
	ldi R25,>_segment_id
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,_ALTERA_BUFFER_in+272
	std z+0,R2
	.dbline 1223
; 	 	   program_id[temp] = 7;
	ldi R24,<_program_id
	ldi R25,>_program_id
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,7
	std z+0,R24
	.dbline 1224
; 	 	   datarate[temp] = 0;
	ldi R24,<_datarate
	ldi R25,>_datarate
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1225
; 	 	   bsmod[temp] = 0;
	ldi R24,<_bsmod
	ldi R25,>_bsmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1227
; 	
; 	 	   acmod[temp] = 0;
	ldi R24,<_acmod
	ldi R25,>_acmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1228
; 	 	   clev[temp] = 0;
	ldi R24,<_clev
	ldi R25,>_clev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1229
; 	 	   slev[temp] = 0;
	ldi R24,<_slev
	ldi R25,>_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1230
; 	 	   dsurmod[temp] = 0;
	ldi R24,<_dsurmod
	ldi R25,>_dsurmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1232
; 	
; 	 	   lfeon[temp] = 0;
	ldi R24,<_lfeon
	ldi R25,>_lfeon
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1233
; 	 	   dialnorm[temp] = 0;
	ldi R24,<_dialnorm
	ldi R25,>_dialnorm
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1234
; 	 	   xbsi1e[temp] = 0;
	ldi R24,<_xbsi1e
	ldi R25,>_xbsi1e
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1235
; 	 	   dmixmod[temp] = 0;
	ldi R24,<_dmixmod
	ldi R25,>_dmixmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1237
; 	
; 	 	   ltrt_clev[temp] = 0;
	ldi R24,<_ltrt_clev
	ldi R25,>_ltrt_clev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1238
; 	 	   ltrt_slev[temp] = 0;
	ldi R24,<_ltrt_slev
	ldi R25,>_ltrt_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1239
; 	 	   loro_clev[temp] = 0;
	ldi R24,<_loro_clev
	ldi R25,>_loro_clev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1240
; 	 	   loro_slev[temp] = 0;
	ldi R24,<_loro_slev
	ldi R25,>_loro_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1241
; 		   }
	xjmp L420
L419:
	.dbline 1242
; 		 else{
	.dbline 1243
; 		   program_count++;
	lds R24,_program_count
	subi R24,255    ; addi 1
	sts _program_count,R24
	.dbline 1244
; 	 	   segment_id[temp] = ALTERA_BUFFER_in[272];
	ldi R24,<_segment_id
	ldi R25,>_segment_id
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,_ALTERA_BUFFER_in+272
	std z+0,R2
	.dbline 1245
; 		   program_id[temp] = 7;
	ldi R24,<_program_id
	ldi R25,>_program_id
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,7
	std z+0,R24
	.dbline 1246
; 	 	   datarate[temp] = ALTERA_BUFFER_in[274]+1;
	ldi R24,<_datarate
	ldi R25,>_datarate
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+274
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1247
; 	 	   bsmod[temp] = ALTERA_BUFFER_in[275]+1;
	ldi R24,<_bsmod
	ldi R25,>_bsmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+275
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1249
; 	
; 	 	   acmod[temp] = ALTERA_BUFFER_in[276]+1;
	ldi R24,<_acmod
	ldi R25,>_acmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+276
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1250
; 	 	   clev[temp] = ALTERA_BUFFER_in[277]+1;
	ldi R24,<_clev
	ldi R25,>_clev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+277
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1251
; 	 	   slev[temp] = ALTERA_BUFFER_in[278]+1;
	ldi R24,<_slev
	ldi R25,>_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+278
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1252
; 	 	   dsurmod[temp] = ALTERA_BUFFER_in[279]+1;
	ldi R24,<_dsurmod
	ldi R25,>_dsurmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+279
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1254
; 	
; 	 	   lfeon[temp] = ALTERA_BUFFER_in[280]+1;
	ldi R24,<_lfeon
	ldi R25,>_lfeon
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+280
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1255
; 	 	   dialnorm[temp] = ALTERA_BUFFER_in[281];
	ldi R24,<_dialnorm
	ldi R25,>_dialnorm
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,_ALTERA_BUFFER_in+281
	std z+0,R2
	.dbline 1256
; 	 	   xbsi1e[temp] = ALTERA_BUFFER_in[282]+1;
	ldi R24,<_xbsi1e
	ldi R25,>_xbsi1e
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+282
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1257
; 	 	   dmixmod[temp] = ALTERA_BUFFER_in[283]+1;
	ldi R24,<_dmixmod
	ldi R25,>_dmixmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+283
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1259
; 	
; 	 	   ltrt_clev[temp] = ALTERA_BUFFER_in[284]+1;
	ldi R24,<_ltrt_clev
	ldi R25,>_ltrt_clev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+284
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1260
; 	 	   ltrt_slev[temp] = ALTERA_BUFFER_in[285]+1;
	ldi R24,<_ltrt_slev
	ldi R25,>_ltrt_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+285
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1261
; 	 	   loro_clev[temp] = ALTERA_BUFFER_in[286]+1;
	ldi R24,<_loro_clev
	ldi R25,>_loro_clev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+286
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1262
; 	 	   loro_slev[temp] = ALTERA_BUFFER_in[287]+1; 
	ldi R24,<_loro_slev
	ldi R25,>_loro_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R24,_ALTERA_BUFFER_in+287
	subi R24,255    ; addi 1
	std z+0,R24
	.dbline 1263
; 		   }
L420:
	.dbline 1267
; 		//}
; 	
; 	//smpte = (ALTERA_BUFFER_in[24] & BIT7) >> 7;
;  	if (smpte != NO_LOCK){
	lds R2,_smpte
	tst R2
	brne X170
	xjmp L439
X170:
X136:
	.dbline 1267
	.dbline 1268
; 	   sd = (ALTERA_BUFFER_in[24] & BIT6) >> 6;
	lds R24,_ALTERA_BUFFER_in+24
	andi R24,64
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	sts _sd,R24
	.dbline 1269
;  	   hd = (ALTERA_BUFFER_in[24] & BIT5) >> 5;
	lds R24,_ALTERA_BUFFER_in+24
	andi R24,32
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	sts _hd,R24
	.dbline 1270
;  	   frame_rate_50 = (ALTERA_BUFFER_in[24] & BIT4) >> 4;
	lds R24,_ALTERA_BUFFER_in+24
	andi R24,16
	swap R24
	andi R24,#0x0F
	sts _frame_rate_50,R24
	.dbline 1271
; 	   frame_rate_60 = (ALTERA_BUFFER_in[24] & BIT3) >> 3;
	lds R24,_ALTERA_BUFFER_in+24
	andi R24,8
	lsr R24
	lsr R24
	lsr R24
	sts _frame_rate_60,R24
	.dbline 1272
; 	   lock1080 = (ALTERA_BUFFER_in[24] & BIT2) >> 2;
	lds R24,_ALTERA_BUFFER_in+24
	andi R24,4
	lsr R24
	lsr R24
	sts _lock1080,R24
	.dbline 1273
; 	   lock720 = (ALTERA_BUFFER_in[24] & BIT1) >> 1;
	lds R24,_ALTERA_BUFFER_in+24
	andi R24,2
	lsr R24
	sts _lock720,R24
	.dbline 1274
; 	   lock525 = (ALTERA_BUFFER_in[24] & BIT0) >> 0;
	lds R24,_ALTERA_BUFFER_in+24
	andi R24,1
	sts _lock525,R24
	.dbline 1275
; 	   lock625 = (ALTERA_BUFFER_in[25] & BIT7) >> 7;
	lds R24,_ALTERA_BUFFER_in+25
	andi R24,128
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	sts _lock625,R24
	.dbline 1276
; 	   lock60_5994 = (ALTERA_BUFFER_in[25] & BIT6) >> 6;
	lds R24,_ALTERA_BUFFER_in+25
	andi R24,64
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	sts _lock60_5994,R24
	.dbline 1277
; 	   vanc_detected = (ALTERA_BUFFER_in[26] & BIT7) >> 7;
	lds R24,_ALTERA_BUFFER_in+26
	andi R24,128
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	sts _vanc_detected,R24
	.dbline 1278
; 	   line_number_MSB = (ALTERA_BUFFER_in[26] & (BIT0|BIT1));
	lds R24,_ALTERA_BUFFER_in+26
	andi R24,3
	sts _line_number_MSB,R24
	.dbline 1279
; 	   line_number_LSB = (ALTERA_BUFFER_in[27]);
	lds R2,_ALTERA_BUFFER_in+27
	sts _line_number_LSB,R2
	.dbline 1281
; 	   	   
; 	   Audio_sync_flag = ((ALTERA_BUFFER_in[28] & (BIT7|BIT6)) >> 6) | (0xFC);
	lds R24,_ALTERA_BUFFER_in+28
	andi R24,192
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	ori R24,252
	sts _Audio_sync_flag,R24
	.dbline 1286
; #ifdef M6205CE
; 	   cat552_map_error_flag = (ALTERA_BUFFER_in[28] & BIT5) >> 5;
; 	   cat552_error_flag = (ALTERA_BUFFER_in[28] & BIT4) >> 4;
; #endif
; 	   group1_mux_detect = (ALTERA_BUFFER_in[28] & BIT3) >> 3;
	lds R24,_ALTERA_BUFFER_in+28
	andi R24,8
	lsr R24
	lsr R24
	lsr R24
	sts _group1_mux_detect,R24
	.dbline 1287
; 	   sd_fifo_full = (ALTERA_BUFFER_in[28] & BIT2) >> 2;
	lds R24,_ALTERA_BUFFER_in+28
	andi R24,4
	lsr R24
	lsr R24
	sts _sd_fifo_full,R24
	.dbline 1290
; 
; #ifdef GPI_ENABLED
;    	   gpi = (ALTERA_BUFFER_in[28] & (BIT1|BIT0));
	lds R24,_ALTERA_BUFFER_in+28
	andi R24,3
	sts _gpi,R24
	.dbline 1297
; #endif
; 
;  	   //aes2_format = ALTERA_BUFFER_in[29] & (BIT4|BIT3|BIT2|BIT1|BIT0);
; 	   //aes2_compressed = (ALTERA_BUFFER_in[29] & BIT7) >> 7;
; 	   //aes1_format = ALTERA_BUFFER_in[30] & (BIT4|BIT3|BIT2|BIT1|BIT0);
; 	   //aes1_compressed = (ALTERA_BUFFER_in[30] & BIT7) >> 7;
; 	   audio_group_detect = (ALTERA_BUFFER_in[31] & (BIT3|BIT2|BIT1|BIT0));
	lds R24,_ALTERA_BUFFER_in+31
	andi R24,15
	sts _audio_group_detect,R24
	.dbline 1299
; 	   
; 	   Emb_Astatus = ALTERA_BUFFER_in[34];
	lds R2,_ALTERA_BUFFER_in+34
	clr R3
	sts _Emb_Astatus+1,R3
	sts _Emb_Astatus,R2
	.dbline 1300
; 	   Emb_Astatus = Emb_Astatus << 8;
	lds R2,_Emb_Astatus
	lds R3,_Emb_Astatus+1
	mov R3,R2
	clr R2
	sts _Emb_Astatus+1,R3
	sts _Emb_Astatus,R2
	.dbline 1301
; 	   Emb_Astatus = Emb_Astatus | ALTERA_BUFFER_in[35];
	lds R2,_ALTERA_BUFFER_in+35
	clr R3
	lds R4,_Emb_Astatus
	lds R5,_Emb_Astatus+1
	or R4,R2
	or R5,R3
	sts _Emb_Astatus+1,R5
	sts _Emb_Astatus,R4
	.dbline 1307
; 
; #ifdef M6205CE
; //	   raw_dolby_card_active = (ALTERA_BUFFER_in[439] & BIT0)+ 1;
; #endif
; 	   
; 	   aes1_format = ALTERA_BUFFER_in[39] & (BIT2|BIT1|BIT0);
	lds R24,_ALTERA_BUFFER_in+39
	andi R24,7
	sts _aes1_format,R24
	.dbline 1308
; 	   aes1_compressed = (ALTERA_BUFFER_in[39] & BIT3) >> 3;
	lds R24,_ALTERA_BUFFER_in+39
	andi R24,8
	lsr R24
	lsr R24
	lsr R24
	sts _aes1_compressed,R24
	.dbline 1309
; 	   aes2_format = (ALTERA_BUFFER_in[39] & (BIT6|BIT5|BIT4)) >> 4;
	lds R24,_ALTERA_BUFFER_in+39
	andi R24,112
	swap R24
	andi R24,#0x0F
	sts _aes2_format,R24
	.dbline 1310
; 	   aes2_compressed = (ALTERA_BUFFER_in[39] & BIT7) >> 7;
	lds R24,_ALTERA_BUFFER_in+39
	andi R24,128
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	sts _aes2_compressed,R24
	.dbline 1311
; 	   aes3_format = ALTERA_BUFFER_in[38] & (BIT2|BIT1|BIT0);
	lds R24,_ALTERA_BUFFER_in+38
	andi R24,7
	sts _aes3_format,R24
	.dbline 1312
; 	   aes3_compressed = (ALTERA_BUFFER_in[38] & BIT3) >> 3;
	lds R24,_ALTERA_BUFFER_in+38
	andi R24,8
	lsr R24
	lsr R24
	lsr R24
	sts _aes3_compressed,R24
	.dbline 1313
; 	   aes4_format = (ALTERA_BUFFER_in[38] & (BIT6|BIT5|BIT4)) >> 4;
	lds R24,_ALTERA_BUFFER_in+38
	andi R24,112
	swap R24
	andi R24,#0x0F
	sts _aes4_format,R24
	.dbline 1314
; 	   aes4_compressed = (ALTERA_BUFFER_in[38] & BIT7) >> 7;
	lds R24,_ALTERA_BUFFER_in+38
	andi R24,128
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	sts _aes4_compressed,R24
	.dbline 1315
; 	   aes5_format = ALTERA_BUFFER_in[37] & (BIT2|BIT1|BIT0);
	lds R24,_ALTERA_BUFFER_in+37
	andi R24,7
	sts _aes5_format,R24
	.dbline 1316
; 	   aes5_compressed = (ALTERA_BUFFER_in[37] & BIT3) >> 3;
	lds R24,_ALTERA_BUFFER_in+37
	andi R24,8
	lsr R24
	lsr R24
	lsr R24
	sts _aes5_compressed,R24
	.dbline 1317
; 	   aes6_format = (ALTERA_BUFFER_in[37] & (BIT6|BIT5|BIT4)) >> 4;
	lds R24,_ALTERA_BUFFER_in+37
	andi R24,112
	swap R24
	andi R24,#0x0F
	sts _aes6_format,R24
	.dbline 1318
; 	   aes6_compressed = (ALTERA_BUFFER_in[37] & BIT7) >> 7;
	lds R24,_ALTERA_BUFFER_in+37
	andi R24,128
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	sts _aes6_compressed,R24
	.dbline 1319
; 	   aes7_format = ALTERA_BUFFER_in[36] & (BIT2|BIT1|BIT0);
	lds R24,_ALTERA_BUFFER_in+36
	andi R24,7
	sts _aes7_format,R24
	.dbline 1320
; 	   aes7_compressed = (ALTERA_BUFFER_in[36] & BIT3) >> 3;
	lds R24,_ALTERA_BUFFER_in+36
	andi R24,8
	lsr R24
	lsr R24
	lsr R24
	sts _aes7_compressed,R24
	.dbline 1321
; 	   aes8_format = (ALTERA_BUFFER_in[36] & (BIT6|BIT5|BIT4)) >> 4;
	lds R24,_ALTERA_BUFFER_in+36
	andi R24,112
	swap R24
	andi R24,#0x0F
	sts _aes8_format,R24
	.dbline 1322
; 	   aes8_compressed = (ALTERA_BUFFER_in[36] & BIT7) >> 7;
	lds R24,_ALTERA_BUFFER_in+36
	andi R24,128
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	sts _aes8_compressed,R24
	.dbline 1326
; 	   
; 	      
; 	   //sd_reset_only = YES;
; 	   if ((sd_audio_stable) && (INVERT_DATA(ALTERA_BUFFER_in[32]) & (aes1_chact|aes2_chact|aes3_chact|aes4_chact)) != 0){  
	lds R2,_sd_audio_stable
	tst R2
	breq L476
X137:
	lds R16,_ALTERA_BUFFER_in+32
	xcall _INVERT_DATA
	mov R10,R16
	lds R2,_aes2_chact
	lds R3,_aes1_chact
	or R3,R2
	lds R2,_aes3_chact
	or R3,R2
	lds R2,_aes4_chact
	or R3,R2
	mov R2,R10
	and R2,R3
	breq L476
X138:
	.dbline 1326
	.dbline 1327
; 	   	  if ((reset_enable == NO) && (smpte) && (sdi_format == SD_FORMAT)){
	lds R2,_reset_enable
	tst R2
	brne L479
X139:
	lds R2,_smpte
	tst R2
	breq L479
X140:
	lds R24,_sdi_format
	cpi R24,1
	brne L479
X141:
	.dbline 1327
	.dbline 1328
; 	   	  	 reset_enable = YES;
	ldi R24,1
	sts _reset_enable,R24
	.dbline 1329
; 		  	 sd_reset_only = NO;
	clr R2
	sts _sd_reset_only,R2
	.dbline 1330
; 		  	 }
L479:
	.dbline 1331
; 	   	  }
L476:
	.dbline 1333
; 	   
; 	   error1 = AUDIO_SYNC_CHECK();
	xcall _AUDIO_SYNC_CHECK
	mov R10,R16
	sts _error1,R10
	.dbline 1334
; 	   if ((sd_audio_stable) && (error1 == YES)){  //TDM Sync error
	lds R2,_sd_audio_stable
	tst R2
	breq L481
X142:
	cpi R16,1
	brne L481
X143:
	.dbline 1334
	.dbline 1335
; 	   	  reset_enable = YES;
	ldi R24,1
	sts _reset_enable,R24
	.dbline 1336
; 	  	  error1 = NO;
	clr R2
	sts _error1,R2
	.dbline 1337
; 	  	  sd_reset_only = NO;
	sts _sd_reset_only,R2
	.dbline 1338
; 		  }
L481:
	.dbline 1347
; 
; #ifdef M6205CE
; //	   if (dolby_card_active == 2){
; //	   	  DOLBY_DECODER_STATUS();
; //	   	  DOLBY_CAT552_AUDIO_ERROR_CHECK();
; //		  }
; #endif
; 	   
; 	   if ((sd_audio_stable) && (sd_fifo_full)){
	lds R2,_sd_audio_stable
	tst R2
	breq L483
X144:
	lds R2,_sd_fifo_full
	tst R2
	breq L483
X145:
	.dbline 1347
	.dbline 1348
; 	   	  if ((reset_enable == NO) && (sdi_format == SD_FORMAT))
	lds R2,_reset_enable
	tst R2
	brne L485
X146:
	lds R24,_sdi_format
	cpi R24,1
	brne L485
X147:
	.dbline 1349
; 	   	  	 reset_enable = YES;
	ldi R24,1
	sts _reset_enable,R24
L485:
	.dbline 1350
; 	   	  }
L483:
	.dbline 1351
; 	   if ((sd_audio_stable) && (group1_mux_detect == 0)){
	lds R2,_sd_audio_stable
	tst R2
	breq L487
X148:
	lds R2,_group1_mux_detect
	tst R2
	brne L487
X149:
	.dbline 1351
	.dbline 1352
;      	  if ((reset_enable == NO) && (sdi_format == SD_FORMAT))
	lds R2,_reset_enable
	tst R2
	brne L489
X150:
	lds R24,_sdi_format
	cpi R24,1
	brne L489
X151:
	.dbline 1353
; 	   	  	 reset_enable = YES;
	ldi R24,1
	sts _reset_enable,R24
L489:
	.dbline 1354
; 	   	  }
L487:
	.dbline 1356
; 	
; 	   if (sdi_change){
	lds R2,_sdi_change
	tst R2
	brne X171
	xjmp L269
X171:
X152:
	.dbline 1356
	.dbline 1357
; 	   	  if (reset_enable == NO)
	lds R2,_reset_enable
	tst R2
	brne L493
X153:
	.dbline 1358
; 	   	  	 reset_enable = YES;
	ldi R24,1
	sts _reset_enable,R24
L493:
	.dbline 1359
; 	   	  sdi_change = NO;
	clr R2
	sts _sdi_change,R2
	.dbline 1360
; 		  }
	.dbline 1362
; 	
; 	   }
	xjmp L269
L439:
	.dbline 1363
; 	else{
	.dbline 1365
; #ifdef GPI_ENABLED
;    	   gpi = (ALTERA_BUFFER_in[28] & (BIT1|BIT0));
	lds R24,_ALTERA_BUFFER_in+28
	andi R24,3
	sts _gpi,R24
	.dbline 1369
; #endif
; 	   
; //	   dolby_card_active = 0;
; 	   sd = 0;
	clr R2
	sts _sd,R2
	.dbline 1370
;  	   hd = 0;
	sts _hd,R2
	.dbline 1371
;  	   frame_rate_50 = 0;
	sts _frame_rate_50,R2
	.dbline 1372
; 	   frame_rate_60 = 0;
	sts _frame_rate_60,R2
	.dbline 1373
; 	   lock1080 = 0;
	sts _lock1080,R2
	.dbline 1374
; 	   lock720 = 0;
	sts _lock720,R2
	.dbline 1375
; 	   lock525 = 0;
	sts _lock525,R2
	.dbline 1376
; 	   lock625 = 0;
	sts _lock625,R2
	.dbline 1377
; 	   lock60_5994 = 0;
	sts _lock60_5994,R2
	.dbline 1378
; 	   vanc_detected = 0;
	sts _vanc_detected,R2
	.dbline 1379
; 	   line_number_MSB = 0;
	sts _line_number_MSB,R2
	.dbline 1380
; 	   line_number_LSB = 0;
	sts _line_number_LSB,R2
	.dbline 1381
; 	   audio_group_detect = 0;
	sts _audio_group_detect,R2
	.dbline 1382
; 	   aes1_format = 0;
	sts _aes1_format,R2
	.dbline 1383
; 	   aes2_format = 0;
	sts _aes2_format,R2
	.dbline 1384
; 	   aes1_compressed = 0;
	sts _aes1_compressed,R2
	.dbline 1385
; 	   aes2_compressed = 0;
	sts _aes2_compressed,R2
	.dbline 1386
; 	   aes3_format = 0;
	sts _aes3_format,R2
	.dbline 1387
; 	   aes4_format = 0;
	sts _aes4_format,R2
	.dbline 1388
; 	   aes3_compressed = 0;
	sts _aes3_compressed,R2
	.dbline 1389
; 	   aes4_compressed = 0;
	sts _aes4_compressed,R2
	.dbline 1390
; 	   aes5_format = 0;
	sts _aes5_format,R2
	.dbline 1391
; 	   aes6_format = 0;
	sts _aes6_format,R2
	.dbline 1392
; 	   aes5_compressed = 0;
	sts _aes5_compressed,R2
	.dbline 1393
; 	   aes6_compressed = 0;
	sts _aes6_compressed,R2
	.dbline 1394
; 	   aes7_format = 0;
	sts _aes7_format,R2
	.dbline 1395
; 	   aes8_format = 0;
	sts _aes8_format,R2
	.dbline 1396
; 	   aes7_compressed = 0;
	sts _aes7_compressed,R2
	.dbline 1397
; 	   aes8_compressed = 0;
	sts _aes8_compressed,R2
	.dbline 1398
; 	   Audio_sync_flag = 0;
	sts _Audio_sync_flag,R2
	.dbline 1399
;  	   SD_Astatus_clock_phase = 0; 
	sts _SD_Astatus_clock_phase,R2
	.dbline 1400
; 	   Emb_Astatus = 0;
	clr R3
	sts _Emb_Astatus+1,R3
	sts _Emb_Astatus,R2
	.dbline 1403
; 	   //psmpte = NO_LOCK;
; 	   
; 	   SD_RESET_ACTIVE;	  //while no sdi input keep sd in reset
	cbi 0x8,3
	.dbline 1404
; 	   sd_audio_stable_counter = SD_AUDIO_STABLE_COUNTER_CONSTANT;
	ldi R24,35
	sts _sd_audio_stable_counter,R24
	.dbline 1405
; 	   sd_audio_stable = NO;
	sts _sd_audio_stable,R2
	.dbline 1406
; 	   }
	.dbline 1407
; 	}
	xjmp L269
L268:
	.dbline 1409
;   else
;   	 NOP();
	nop
L269:
	.dbline -2
L224:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r j 10 c
	.dbsym r i 10 c
	.dbsym r temp 20 c
	.dbend
	.dbfunc e main _main fV
;  ad_result_low -> R14,R15
; ad_result_high -> R12,R13
;  ad_result_sum -> y+0
;        samples -> R10,R11
	.even
_main::
	sbiw R28,4
	.dbline -1
	.dbline 1416
; 	 
; }
; /****************************************************/
; // MAIN
; /****************************************************/
; void main()
; {
	.dbline 1417
;  long ad_result_sum = 0;
	ldi R20,0
	ldi R21,0
	ldi R22,0
	ldi R23,0
	std y+0,R20
	std y+1,R21
	std y+2,R22
	std y+3,R23
	.dbline 1418
;  int samples=0, ad_result_high = 0, ad_result_low = 1023;
	clr R10
	clr R11
	.dbline 1418
	clr R12
	clr R13
	.dbline 1418
	ldi R24,1023
	ldi R25,3
	movw R14,R24
	.dbline 1420
; 
;  initialization();
	xcall _initialization
	.dbline 1421
;  DATA_INITIALIZATION();
	xcall _DATA_INITIALIZATION
	.dbline 1423
;  
;  CAN_RX;
	sbi 0xb,7
	.dbline 1425
;  
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 1427
;  
;  wait(63000);
	ldi R20,24
	ldi R21,246
	ldi R22,0
	ldi R23,0
	movw R16,R20
	xcall _wait
	.dbline 1428
;  wait(63000);
	ldi R20,24
	ldi R21,246
	ldi R22,0
	ldi R23,0
	movw R16,R20
	xcall _wait
	.dbline 1429
;  wait(63000);
	ldi R20,24
	ldi R21,246
	ldi R22,0
	ldi R23,0
	movw R16,R20
	xcall _wait
	.dbline 1430
;  wait(63000);
	ldi R20,24
	ldi R21,246
	ldi R22,0
	ldi R23,0
	movw R16,R20
	xcall _wait
	xjmp L498
L497:
	.dbline 1432
;  
;  while (samples <= (COUNTER_CONSTANT-1)){
	.dbline 1433
;   	   WDR();
	wdr
	.dbline 1434
; 	   AD_CONVERTER_SETUP();
	xcall _AD_CONVERTER_SETUP
	.dbline 1435
; 	   if (ad_flag == WAIT){
	lds R2,_ad_flag
	tst R2
	brne L500
X172:
	.dbline 1435
	.dbline 1436
; 	   	  ad_result_sum = ad_result_sum + ad_result;
	lds R2,_ad_result
	lds R3,_ad_result+1
	clr R4
	clr R5
	ldd R6,y+0
	ldd R7,y+1
	ldd R8,y+2
	ldd R9,y+3
	add R6,R2
	adc R7,R3
	adc R8,R4
	adc R9,R5
	std y+0,R6
	std y+1,R7
	std y+2,R8
	std y+3,R9
	.dbline 1437
; 	   	  samples++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 1438
; 	   	  if (ad_result > ad_result_high)
	cp R12,R2
	cpc R13,R3
	brsh L502
X173:
	.dbline 1439
; 	   	  	 ad_result_high = ad_result;
	movw R12,R2
L502:
	.dbline 1440
; 	   	  if (ad_result < ad_result_low)
	lds R2,_ad_result
	lds R3,_ad_result+1
	cp R2,R14
	cpc R3,R15
	brsh L504
X174:
	.dbline 1441
; 	   	  	 ad_result_low = ad_result;
	movw R14,R2
L504:
	.dbline 1442
; 		  }
L500:
	.dbline 1443
; 	   }
L498:
	.dbline 1432
	ldi R24,99
	ldi R25,0
	cp R24,R10
	cpc R25,R11
	brge L497
X175:
	.dbline 1445
;  
;    ad_result = ad_result_sum / samples;
	movw R2,R10
	clr R4
	sbrc R3,7
	com R4
	clr R5
	sbrc R4,7
	com R5
	ldd R16,y+0
	ldd R17,y+1
	ldd R18,y+2
	ldd R19,y+3
	st -y,R5
	st -y,R4
	st -y,R3
	st -y,R2
	xcall div32s
	sts _ad_result+1,R17
	sts _ad_result,R16
	.dbline 1446
;    slot_address = ADDRESS_TABLE(ad_result);
	xcall _ADDRESS_TABLE
	sts _slot_address,R16
	.dbline 1447
;    mod_address = moduleAddress(slot_address);
	mov R24,R16
	subi R24,240    ; addi 16
	sts _mod_address,R24
	.dbline 1449
;  
;  wait(63000);
	ldi R20,24
	ldi R21,246
	ldi R22,0
	ldi R23,0
	movw R16,R20
	xcall _wait
	.dbline 1450
;  wait(63000);
	ldi R20,24
	ldi R21,246
	ldi R22,0
	ldi R23,0
	movw R16,R20
	xcall _wait
	.dbline 1451
;  wait(63000);
	ldi R20,24
	ldi R21,246
	ldi R22,0
	ldi R23,0
	movw R16,R20
	xcall _wait
	.dbline 1452
;  wait(63000);
	ldi R20,24
	ldi R21,246
	ldi R22,0
	ldi R23,0
	movw R16,R20
	xcall _wait
	.dbline 1454
;  
;  ad_result_sum = 0;
	ldi R20,0
	ldi R21,0
	ldi R22,0
	ldi R23,0
	std y+0,R20
	std y+1,R21
	std y+2,R22
	std y+3,R23
	.dbline 1455
;  samples=0; ad_result_high = 0; ad_result_low = 1023;
	clr R10
	clr R11
	.dbline 1455
	clr R12
	clr R13
	.dbline 1455
	ldi R24,1023
	ldi R25,3
	movw R14,R24
	xjmp L507
L506:
	.dbline 1457
; 
;  while (samples <= (COUNTER_CONSTANT-1)){
	.dbline 1458
;   	   WDR();
	wdr
	.dbline 1459
; 	   AD_CONVERTER_SETUP();
	xcall _AD_CONVERTER_SETUP
	.dbline 1460
; 	   if (ad_flag == WAIT){
	lds R2,_ad_flag
	tst R2
	brne L509
X176:
	.dbline 1460
	.dbline 1461
; 	   	  ad_result_sum = ad_result_sum + ad_result;
	lds R2,_ad_result
	lds R3,_ad_result+1
	clr R4
	clr R5
	ldd R6,y+0
	ldd R7,y+1
	ldd R8,y+2
	ldd R9,y+3
	add R6,R2
	adc R7,R3
	adc R8,R4
	adc R9,R5
	std y+0,R6
	std y+1,R7
	std y+2,R8
	std y+3,R9
	.dbline 1462
; 	   	  samples++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 1463
; 	   	  if (ad_result > ad_result_high)
	cp R12,R2
	cpc R13,R3
	brsh L511
X177:
	.dbline 1464
; 	   	  	 ad_result_high = ad_result;
	movw R12,R2
L511:
	.dbline 1465
; 	   	  if (ad_result < ad_result_low)
	lds R2,_ad_result
	lds R3,_ad_result+1
	cp R2,R14
	cpc R3,R15
	brsh L513
X178:
	.dbline 1466
; 	   	  	 ad_result_low = ad_result;
	movw R14,R2
L513:
	.dbline 1467
; 		  }
L509:
	.dbline 1468
; 	   }
L507:
	.dbline 1457
	ldi R24,99
	ldi R25,0
	cp R24,R10
	cpc R25,R11
	brge L506
X179:
	.dbline 1470
;  
;    ad_result = ad_result_sum / samples;
	movw R2,R10
	clr R4
	sbrc R3,7
	com R4
	clr R5
	sbrc R4,7
	com R5
	ldd R16,y+0
	ldd R17,y+1
	ldd R18,y+2
	ldd R19,y+3
	st -y,R5
	st -y,R4
	st -y,R3
	st -y,R2
	xcall div32s
	sts _ad_result+1,R17
	sts _ad_result,R16
	.dbline 1471
;    slot_address = ADDRESS_TABLE(ad_result);
	xcall _ADDRESS_TABLE
	sts _slot_address,R16
	.dbline 1472
;    mod_address = moduleAddress(slot_address);
	mov R24,R16
	subi R24,240    ; addi 16
	sts _mod_address,R24
	.dbline 1474
;  
;  ALTERA_RESET(1000);
	ldi R16,1000
	ldi R17,3
	xcall _ALTERA_RESET
	.dbline 1476
;  
;  wait(63000);
	ldi R20,24
	ldi R21,246
	ldi R22,0
	ldi R23,0
	movw R16,R20
	xcall _wait
	.dbline 1477
;  wait(63000);
	ldi R20,24
	ldi R21,246
	ldi R22,0
	ldi R23,0
	movw R16,R20
	xcall _wait
	.dbline 1478
;  wait(63000);
	ldi R20,24
	ldi R21,246
	ldi R22,0
	ldi R23,0
	movw R16,R20
	xcall _wait
	.dbline 1479
;  wait(63000);
	ldi R20,24
	ldi R21,246
	ldi R22,0
	ldi R23,0
	movw R16,R20
	xcall _wait
	.dbline 1480
;   wait(63000);
	ldi R20,24
	ldi R21,246
	ldi R22,0
	ldi R23,0
	movw R16,R20
	xcall _wait
	.dbline 1481
;  wait(63000);
	ldi R20,24
	ldi R21,246
	ldi R22,0
	ldi R23,0
	movw R16,R20
	xcall _wait
	.dbline 1482
;   wait(63000);
	ldi R20,24
	ldi R21,246
	ldi R22,0
	ldi R23,0
	movw R16,R20
	xcall _wait
	.dbline 1483
;  wait(63000);
	ldi R20,24
	ldi R21,246
	ldi R22,0
	ldi R23,0
	movw R16,R20
	xcall _wait
	.dbline 1491
;    
;  //(CAT552_RESET_PORT) &= ~(cat552_reset_pin);
;  
; #ifdef EXTERNAL_AES_INPUTS
;  init_CS8416();
; #endif
; #ifndef EXTERNAL_AES_INPUTS
;  CS8416_RS1_LOW;
	cbi 0xb,1
	.dbline 1492
;  CS8416_RS2_LOW;
	cbi 0xb,1
	.dbline 1494
; #endif
;  SHARC_RESET(1000);
	ldi R16,1000
	ldi R17,3
	xcall _SHARC_RESET
	.dbline 1507
;  
; /* while (counter != 0){
;  	   WDR();
; 	   AD_CONVERTER_SETUP();
; 	   slot_address = ADDRESS_TABLE(ad_result);
; 		
; 	   if (slot_address != pslot_address)
; 		   counter = COUNTER_CONSTANT;
; 	   pslot_address = slot_address;
; 	   }
; 
;    */
;    WDR();
	wdr
	.dbline 1510
;    
;    //slot_address = 10;
;    mod_address = moduleAddress(slot_address);
	lds R24,_slot_address
	subi R24,240    ; addi 16
	sts _mod_address,R24
	.dbline 1513
; //   ALTERA_RESET(1000);
;    
;     READ_DIP_SWITCHES();
	xcall _READ_DIP_SWITCHES
	.dbline 1515
; 	 
;  	if ((dip_switches & BIT6) != 0){ // OFF =1 
	lds R2,_dip_switches
	sbrs R2,6
	rjmp L515
X180:
	.dbline 1515
	.dbline 1516
;  	   dip_switch_enabled = YES;
	ldi R24,1
	sts _dip_switch_enabled,R24
	.dbline 1517
; 	   }
	xjmp L516
L515:
	.dbline 1519
;  	else
;  	   dip_switch_enabled = NO;
	clr R2
	sts _dip_switch_enabled,R2
L516:
	.dbline 1521
; 	 
;  	if ((dip_switches & BIT7) == 0){
	lds R2,_dip_switches
	sbrc R2,7
	rjmp L517
X181:
	.dbline 1521
	.dbline 1522
;  	   dashboard_enabled = YES;
	ldi R24,1
	sts _dashboard_enabled,R24
	.dbline 1523
; 	   }
	xjmp L518
L517:
	.dbline 1525
;  	else
;   	 	dashboard_enabled = NO;
	clr R2
	sts _dashboard_enabled,R2
L518:
	.dbline 1528
; 	
; //	if (dip_switch_enabled){
; 	 	dip_switches = INVERT_DATA(dip_switches);
	lds R16,_dip_switches
	xcall _INVERT_DATA
	mov R10,R16
	sts _dip_switches,R10
	.dbline 1531
; //#ifdef M6205C    	
; //		if ((dip_switches & BIT0) == 0)
; 		   max_programs = 4;
	ldi R24,4
	sts _max_programs,R24
	.dbline 1536
; //		else
; //		   max_programs = 8;
; //#endif		   
; //#ifdef M6205CE		
; 		audio_groups_enabled = 0;
	clr R2
	sts _audio_groups_enabled,R2
	.dbline 1537
;    		if ((dip_switches & BIT1) != 0)
	sbrs R16,1
	rjmp L519
X182:
	.dbline 1538
;    	  	   audio_groups_enabled += 1;
	mov R24,R2
	subi R24,255    ; addi 1
	sts _audio_groups_enabled,R24
L519:
	.dbline 1539
;    		if ((dip_switches & BIT0) != 0)
	lds R2,_dip_switches
	sbrs R2,0
	rjmp L521
X183:
	.dbline 1540
;    	  	   audio_groups_enabled += 2;
	lds R24,_audio_groups_enabled
	subi R24,254    ; addi 2
	sts _audio_groups_enabled,R24
L521:
	.dbline 1541
;    		if (audio_groups_enabled > 4)
	ldi R24,4
	lds R2,_audio_groups_enabled
	cp R24,R2
	brsh L523
X184:
	.dbline 1542
;    	  	   audio_groups_enabled = 4;
	sts _audio_groups_enabled,R24
L523:
	.dbline 1544
; 	
; 		if ((dip_switches & BIT5) == 0)
	lds R2,_dip_switches
	sbrc R2,5
	rjmp L525
X185:
	.dbline 1545
;    	 	   dialnorm_settings = NO;
	clr R2
	sts _dialnorm_settings,R2
	xjmp L526
L525:
	.dbline 1547
;    		else
;    	 	 	dialnorm_settings = YES;
	ldi R24,1
	sts _dialnorm_settings,R24
L526:
	.dbline 1549
;   		
; 		if ((dip_switches & BIT4) == 0)
	lds R2,_dip_switches
	sbrc R2,4
	rjmp L527
X186:
	.dbline 1550
;    	 	   pcm_delay = NO;
	clr R2
	sts _pcm_delay,R2
	xjmp L528
L527:
	.dbline 1552
;    		else
;    	 	 	pcm_delay = YES;
	ldi R24,1
	sts _pcm_delay,R24
L528:
	.dbline 1554
; 		
; 		if ((dip_switches & BIT3) == 0)
	lds R2,_dip_switches
	sbrc R2,3
	rjmp L529
X187:
	.dbline 1555
; 		   hd_audio_clock = NO;
	clr R2
	sts _hd_audio_clock,R2
	xjmp L530
L529:
	.dbline 1557
; 		else
; 		   hd_audio_clock = YES;
	ldi R24,1
	sts _hd_audio_clock,R24
L530:
	.dbline 1589
; //#endif			
;   
; //	}
; //   else
; //	 RESTORE_INFORMATION_EEPROM();
; 
; /*   if (dip_switch_enabled == NO)
;  	RESTORE_INFORMATION_EEPROM();
;    else{*/
;    
;    //dialnorm_settings = YES;
;    
;    //CAT552_RESET(5000);
; /*   ALTERA_SORT();
;    
;    ALTERA_read_write();
;    
;    wait(3000);
;    wait(3000);
;    
;    ALTERA_read_write();
;    //CAT552_RESET(55000);
;    //ALTERA_read_write();
;    
;    wait(3000);
;    wait(3000);*/
; 
; //   CAT552_RESET(55000);
; 
;    
; #ifdef CAN_ENABLED
;    DATA_SETUP();
	xcall _DATA_SETUP
	.dbline 1590
;    CAN_setup();
	xcall _CAN_setup
	.dbline 1591
;    CAN_TX;
	cbi 0xb,7
	xjmp L532
L531:
	.dbline 1601
; #endif   
; #ifndef CAN_ENABLED
;    timer0_init();
; #endif
;       
; //   paes1_alarm = aes1_alarm;
;  //  paes2_alarm = aes2_alarm;
;    
;    
;  while(1){
	.dbline 1603
;  	
; 	WDR();
	wdr
	.dbline 1606
;    	//PORTC ^= BIT5;
; 	
; 	READ_DIP_SWITCHES();
	xcall _READ_DIP_SWITCHES
	.dbline 1607
; 	PROCESS_DIP_SWITCHES();
	xcall _PROCESS_DIP_SWITCHES
	.dbline 1609
; 		
; 	ALTERA_SORT();
	xcall _ALTERA_SORT
	.dbline 1613
; 	//SD_RESET();
; 	
; 	//if (((PINC & BIT0) != 0) || (smpte == NO_LOCK)){		// is everything ok?
; 	if (smpte == NO_LOCK){		// is everything ok?
	lds R2,_smpte
	tst R2
	brne L534
X188:
	.dbline 1613
	.dbline 1614
; 	   reset_enable = NO;
	clr R2
	sts _reset_enable,R2
	.dbline 1615
; 	   reset_counter = RESET_VECTOR_CONSTANT;
	ldi R24,2
	ldi R25,0
	sts _reset_counter+1,R25
	sts _reset_counter,R24
	.dbline 1617
; 		
; 	   if (vertical_sync_counter >= 1500){
	lds R24,_vertical_sync_counter
	cpi R24,220
	brlo L536
X189:
	.dbline 1617
	.dbline 1621
; 	   	  //dialnorm_settings ^= BIT0;
; 	   
; 	   	  //CLI(); //disable all interrupts
;  		  ALTERA_read_write();
	xcall _ALTERA_read_write
	.dbline 1623
; 	   	  //SEI(); //re-enable interrupts
;  		  error0 = ALTERA_ALIGNMENT_CHECK();
	xcall _ALTERA_ALIGNMENT_CHECK
	mov R10,R16
	sts _error0,R10
	.dbline 1624
; 	   	  altera_buffer_constant = ALTERA_BUFFER_METADATA;
	ldi R24,440
	ldi R25,1
	sts _altera_buffer_constant+1,R25
	sts _altera_buffer_constant,R24
	.dbline 1625
; 		  vertical_sync_counter = 0;
	clr R2
	sts _vertical_sync_counter,R2
	.dbline 1626
; 		  vertical_sync_received = NO;
	sts _vertical_sync_received,R2
	.dbline 1627
; 		  }
	xjmp L543
L536:
	.dbline 1629
; 	   else
; 	      vertical_sync_counter++;
	lds R24,_vertical_sync_counter
	subi R24,255    ; addi 1
	sts _vertical_sync_counter,R24
	.dbline 1630
; 	   }
	xjmp L543
L534:
	.dbline 1631
; 	else if ((PINC & BIT0) != 0){		// is everything ok?
	sbis 0x6,0
	rjmp L538
X190:
	.dbline 1631
	.dbline 1637
; 	   //reset_enable = YES;
; 	  // dialnorm_settings ^= BIT0;
; 	   
; 	   //raw_data_tx = NO;
; 	   //CLI(); //disable all interrupts
;  	   ALTERA_read_write();
	xcall _ALTERA_read_write
	.dbline 1639
; 	   //SEI(); //re-enable interrupts
;  	   error0 = ALTERA_ALIGNMENT_CHECK();
	xcall _ALTERA_ALIGNMENT_CHECK
	mov R10,R16
	sts _error0,R10
	.dbline 1640
; 	   altera_buffer_constant = ALTERA_BUFFER_METADATA;
	ldi R24,440
	ldi R25,1
	sts _altera_buffer_constant+1,R25
	sts _altera_buffer_constant,R24
	.dbline 1641
; 	   vertical_sync_received = YES;
	ldi R24,1
	sts _vertical_sync_received,R24
	.dbline 1642
; 	   vertical_sync_counter = 0;
	clr R2
	sts _vertical_sync_counter,R2
	.dbline 1643
; 	   }
	xjmp L543
L538:
	.dbline 1644
; 	else {		// is everything ok?
	.dbline 1645
; 	   if (vertical_sync_counter >= 1500){
	lds R24,_vertical_sync_counter
	cpi R24,220
	brlo L540
X191:
	.dbline 1645
	.dbline 1648
; 	   	  //dialnorm_settings ^= BIT0;
; 	   	  //CLI(); //disable all interrupts
;  		  ALTERA_read_write();
	xcall _ALTERA_read_write
	.dbline 1650
; 	   	  //SEI(); //re-enable interrupts
;  		  error0 = ALTERA_ALIGNMENT_CHECK();
	xcall _ALTERA_ALIGNMENT_CHECK
	mov R10,R16
	sts _error0,R10
	.dbline 1651
; 	   	  altera_buffer_constant = ALTERA_BUFFER_METADATA;
	ldi R24,440
	ldi R25,1
	sts _altera_buffer_constant+1,R25
	sts _altera_buffer_constant,R24
	.dbline 1652
; 		  vertical_sync_counter = 0;
	clr R2
	sts _vertical_sync_counter,R2
	.dbline 1653
; 		  vertical_sync_received = NO;
	sts _vertical_sync_received,R2
	.dbline 1654
; 		  }
	xjmp L543
L540:
	.dbline 1656
; 	   else
; 	      vertical_sync_counter++;
	lds R24,_vertical_sync_counter
	subi R24,255    ; addi 1
	sts _vertical_sync_counter,R24
	.dbline 1657
; 	   }
	xjmp L543
L542:
	.dbline 1661
; 	  
; 	
; 	
; 	while(error0){  //SYNC has not been received
	.dbline 1662
; 		  CLI();
	cli
	.dbline 1664
; 		  //PORTC ^= BIT5;
; 		  }
L543:
	.dbline 1661
	lds R2,_error0
	tst R2
	brne L542
X192:
	.dbline 1666
;    						   
; 	WDR();
	wdr
	.dbline 1668
; 	
; 	READ_GS1559_STATUS();
	xcall _READ_GS1559_STATUS
	.dbline 1669
; 	PROCESS_SDI_LOCK_STATUS();
	xcall _PROCESS_SDI_LOCK_STATUS
	.dbline 1671
; 	
; 	if (psmpte != smpte){
	lds R2,_smpte
	lds R3,_psmpte
	cp R3,R2
	breq L545
X193:
	.dbline 1671
	.dbline 1672
; 	   if (smpte == NO_LOCK)
	tst R2
	brne L547
X194:
	.dbline 1673
; 	   	  sdi_no_lock_occurred = YES;
	ldi R24,1
	sts _sdi_no_lock_occurred,R24
L547:
	.dbline 1674
; 	   psmpte = smpte;
	lds R2,_smpte
	sts _psmpte,R2
	.dbline 1675
; 	   }
L545:
	.dbline 1678
; 	
; 	   
; 	vertical_sync_received = NO;
	clr R2
	sts _vertical_sync_received,R2
	.dbline 1680
; 	
; 	WDR();
	wdr
	.dbline 1683
; 
; #ifdef GPI_ENABLED
; 	READ_GPI();
	xcall _READ_GPI
	.dbline 1684
; 	DEBOUNCE_GPI1();
	xcall _DEBOUNCE_GPI1
	.dbline 1685
; 	DEBOUNCE_GPI2();
	xcall _DEBOUNCE_GPI2
	.dbline 1691
; #endif
; #ifdef EXTERNAL_AES_INPUTS	
; 	Astatus = CS8416_READ_LOCK_ALL();
; 	Astatus = INVERT_DATA(Astatus);
; #endif	
; 	PROCESS_AUDIO_INFORMATION();
	xcall _PROCESS_AUDIO_INFORMATION
	.dbline 1695
; 	
; 	//DOLBY_DECODER_STATUS()
; 
; 	WDR();
	wdr
	.dbline 1697
; 	    	 
; 	REFRESH_LEDS();							       // refresh the front panel leds
	xcall _REFRESH_LEDS
	.dbline 1699
; 	
; 	WDR();
	wdr
	.dbline 1702
; 	
; #ifdef CAN_ENABLED
; 	CAN_FUNCTIONS();
	xcall _CAN_FUNCTIONS
	.dbline 1707
; #endif
; 	
; //	if (line_number_LSB != 0)
; //	   NOP();
; 	}
L532:
	.dbline 1601
	xjmp L531
X195:
	.dbline -2
L496:
	.dbline 0 ; func end
	adiw R28,4
	ret
	.dbsym r ad_result_low 14 I
	.dbsym r ad_result_high 12 I
	.dbsym l ad_result_sum 0 L
	.dbsym r samples 10 I
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c200\atmel\v105Working\v100w.c
_vertical_sync_counter::
	.blkb 1
	.dbsym e vertical_sync_counter _vertical_sync_counter c
_vertical_sync_received::
	.blkb 1
	.dbsym e vertical_sync_received _vertical_sync_received c
_Emb_Astatus::
	.blkb 2
	.dbsym e Emb_Astatus _Emb_Astatus i
_SD_Astatus_clock_phase::
	.blkb 1
	.dbsym e SD_Astatus_clock_phase _SD_Astatus_clock_phase c
_Dolby_Astatus::
	.blkb 1
	.dbsym e Dolby_Astatus _Dolby_Astatus c
_Audio_sync_flag::
	.blkb 1
	.dbsym e Audio_sync_flag _Audio_sync_flag c
_aes4_chact::
	.blkb 1
	.dbsym e aes4_chact _aes4_chact c
_aes3_chact::
	.blkb 1
	.dbsym e aes3_chact _aes3_chact c
_aes2_chact::
	.blkb 1
	.dbsym e aes2_chact _aes2_chact c
_aes1_chact::
	.blkb 1
	.dbsym e aes1_chact _aes1_chact c
_sd_fifo_full::
	.blkb 1
	.dbsym e sd_fifo_full _sd_fifo_full c
_group1_mux_detect::
	.blkb 1
	.dbsym e group1_mux_detect _group1_mux_detect c
;  }
; 
