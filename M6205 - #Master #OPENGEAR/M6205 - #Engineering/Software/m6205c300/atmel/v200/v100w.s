	.module v100w.c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\v200\v100w.c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\v200\v100w.c
_mod_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\v200\v100w.c
	.dbsym e mod_address _mod_address c
_dialnorm_counter::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\v200\v100w.c
	.dbsym e dialnorm_counter _dialnorm_counter c
_slot_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\v200\v100w.c
	.dbsym e slot_address _slot_address c
_pslot_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\v200\v100w.c
	.dbsym e pslot_address _pslot_address c
_Dolby_card_installed::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\v200\v100w.c
	.dbsym e Dolby_card_installed _Dolby_card_installed c
_speaker_mute::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\v200\v100w.c
	.dbsym e speaker_mute _speaker_mute c
_volume_level::
	.blkb 1
	.area idata
	.byte 30
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\v200\v100w.c
	.dbsym e volume_level _volume_level c
_raw_data_tx::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\v200\v100w.c
	.dbsym e raw_data_tx _raw_data_tx c
_SD_ch1_sample_count::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\v200\v100w.c
	.dbsym e SD_ch1_sample_count _SD_ch1_sample_count c
_SD_ch2_sample_count::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\v200\v100w.c
	.dbsym e SD_ch2_sample_count _SD_ch2_sample_count c
_SD_ch3_sample_count::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\v200\v100w.c
	.dbsym e SD_ch3_sample_count _SD_ch3_sample_count c
_SD_ch4_sample_count::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\v200\v100w.c
	.dbsym e SD_ch4_sample_count _SD_ch4_sample_count c
_audio_sync_error_checker::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\v200\v100w.c
	.dbsym e audio_sync_error_checker _audio_sync_error_checker i
_audio_sync_error_counter_constant::
	.blkb 2
	.area idata
	.word 40
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\v200\v100w.c
	.dbsym e audio_sync_error_counter_constant _audio_sync_error_counter_constant i
_error1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\v200\v100w.c
	.dbsym e error1 _error1 c
_sd_clock_phase_error_checker::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\v200\v100w.c
	.dbsym e sd_clock_phase_error_checker _sd_clock_phase_error_checker i
_sd_clock_phase_error_counter_constant::
	.blkb 2
	.area idata
	.word 2
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\v200\v100w.c
	.dbsym e sd_clock_phase_error_counter_constant _sd_clock_phase_error_counter_constant i
_error2::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\v200\v100w.c
	.dbsym e error2 _error2 c
_global_reset_error_checker::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\v200\v100w.c
	.dbsym e global_reset_error_checker _global_reset_error_checker i
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\v200\v100w.c
	.dbfunc e wait _wait fV
;           time -> R16,R17
	.even
_wait::
	.dbline -1
	.dbline 139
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
; unsigned char Dolby_card_installed = NO;
; unsigned char input;
; 
; //unsigned char default_option = NO;
; unsigned char audio_status, input_selected, calibration_data;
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
; unsigned char raw_data_tx = NO;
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
	.dbline 140
; 	while(time){
	.dbline 141
; 		WDR();
	wdr
	.dbline 142
; 		time--;
	subi R16,1
	sbci R17,0
	.dbline 143
; 		}
L6:
	.dbline 140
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
	.dbline 150
; 			  
; }	 
; /**************************************************************/
; 
; /*********************************************************************/
; void port_init(void)
; {
	.dbline 172
;  /*PORTA = 0xFF;		//Altera 0 through 7
;  DDRA  = 0x00;
;  
;  PORTB = 0xFF; 		
;  DDRB  = 0x38;
;  
;  PORTC = 0xF0;		//Altera 8 through 15
;  DDRC  = 0x0A;
;  
;  PORTD = 0x01;
;  DDRD  = 0xEF;
;  
;  PORTE = 0x00;
;  DDRE  = 0xFF;		//bit 1 tx output
;  
;  PORTF = 0x08;
;  DDRF  = 0x0C;
; 
;  PORTG = 0x10;
;  DDRG  = 0x1F;*/
;  
;   PORTA = 0xFF;		//Altera 0 through 7 plo ok
	ldi R24,255
	out 0x2,R24
	.dbline 173
;  DDRA  = 0x00;
	clr R2
	out 0x1,R2
	.dbline 175
;  
;  PORTB = 0xFF; 		// plo ok
	out 0x5,R24
	.dbline 176
;  DDRB  = 0x38;
	ldi R24,56
	out 0x4,R24
	.dbline 178
;  
;  PORTC = 0x00;		//Altera 8 through 15 - plo ok
	out 0x8,R2
	.dbline 180
;  //DDRC = 0x00;
;  DDRC  = 0xCA;		
	ldi R24,202
	out 0x7,R24
	.dbline 182
;  
;  PORTD = 0x01; // plo ok
	ldi R24,1
	out 0xb,R24
	.dbline 183
;  DDRD  = 0xEF;
	ldi R24,239
	out 0xa,R24
	.dbline 185
;  
;  PORTE = 0x00; // plo -ok
	out 0xe,R2
	.dbline 186
;  DDRE  = 0xE0;		//bit 1 tx output
	ldi R24,224
	out 0xd,R24
	.dbline 188
;  
;  PORTF = 0x08;
	ldi R24,8
	out 0x11,R24
	.dbline 191
;  //PORTF = 0X00;	
;  //DDRF = 0X08;
;  DDRF  = 0x0C;
	ldi R24,12
	out 0x10,R24
	.dbline 194
; 
;  //PORTG = 0x10;
;  PORTG = 0x10;
	ldi R24,16
	out 0x14,R24
	.dbline 195
;  DDRG  = 0x0F;
	ldi R24,15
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
	.dbline 203
;  
;  
; }
; /***********************************************************/
; //Watchdog initialize
; // prescale: 16K 
; void watchdog_init(void)
; {
	.dbline 204
;  WDR(); //this prevents a timout on enabling
	wdr
	.dbline 205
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
	.dbline 210
; }
; /************************************************************/
; //call this routine to initialize all peripherals
; void initialization(void)
; {
	.dbline 212
;  //stop errant interrupts until set up
;  CLI(); //disable all interrupts
	cli
	.dbline 214
;  //XDIV  = 0x00; //xtal divider
;  XMCRA = 0x00; //external memory
	clr R2
	sts 116,R2
	.dbline 215
;  port_init();
	xcall _port_init
	.dbline 216
;  watchdog_init();
	xcall _watchdog_init
	.dbline 217
;  adc_init();
	xcall _adc_init
	.dbline 219
;  
;  MCUCR = 0x00;
	clr R2
	out 0x35,R2
	.dbline 220
;  EICRA = 0x00; //extended ext ints
	sts 105,R2
	.dbline 221
;  EICRB = 0x00; //extended ext ints
	sts 106,R2
	.dbline 222
;  EIMSK = 0x00;
	out 0x1d,R2
	.dbline 223
;  TIMSK1 = 0x00; //timer interrupt sources
	sts 111,R2
	.dbline 224
;  TIMSK2 = 0x00; //timer interrupt sources
	sts 112,R2
	.dbline 225
;  TIMSK3 = 0x00; //timer interrupt sources
	sts 113,R2
	.dbline 227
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
	.dbline 248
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
	.dbline 249
;  AES1_LED_OFF;
	lds R24,_input
	andi R24,251
	sts _input,R24
	.dbline 250
;  AES2_LED_OFF;
	andi R24,247
	sts _input,R24
	.dbline 251
;  AES3_LED_OFF;
	andi R24,239
	sts _input,R24
	.dbline 252
;  AES4_LED_OFF;
	andi R24,223
	sts _input,R24
	.dbline 253
;  AES_LED1_OFF;
	andi R24,191
	sts _input,R24
	.dbline 254
;  AES_LED2_OFF;
	andi R24,127
	sts _input,R24
	.dbline 255
;  SD_LED_OFF;
	cbi 0xb,0
	.dbline 256
;  HD_LED_OFF;
	andi R24,254
	sts _input,R24
	.dbline 257
;  METADATA_LED_OFF;
	cbi 0x14,3
	.dbline 258
;  ERROR_LED_ON;
	ori R24,2
	sts _input,R24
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
	.dbline 264
; }
; /*****************************************************/
; // USEFUL SUBROUTINES
; /*****************************************************/
; void HEX2STRING(unsigned char hex_data, unsigned char *result_buffer)
; {
	.dbline 267
;  unsigned char temp_MSB, temp_LSB;
;  
;  if (hex_data < 10){
	cpi R16,10
	brsh L13
X1:
	.dbline 267
	.dbline 268
;  	*(result_buffer + 0) = 0x30;
	ldi R24,48
	movw R30,R18
	std z+0,R24
	.dbline 269
; 	*(result_buffer + 1) = 0x30 + hex_data;
	mov R24,R16
	subi R24,208    ; addi 48
	std z+1,R24
	.dbline 270
; 	}
	xjmp L14
L13:
	.dbline 271
;  else{
	.dbline 272
;  	temp_MSB = (hex_data & (BIT7|BIT6|BIT5|BIT4)) >> 4;
	mov R22,R16
	andi R22,240
	swap R22
	andi R22,#0x0F
	.dbline 273
; 	temp_LSB = (hex_data & (BIT3|BIT2|BIT1|BIT0));
	mov R20,R16
	andi R20,15
	.dbline 275
; 	
; 	if (temp_MSB < 10)
	cpi R22,10
	brsh L15
X2:
	.dbline 276
; 	   *(result_buffer + 0) = 0x30 + temp_MSB;
	mov R24,R22
	subi R24,208    ; addi 48
	movw R30,R18
	std z+0,R24
	xjmp L16
L15:
	.dbline 277
; 	else if (temp_MSB == 0x0A)
	cpi R22,10
	brne L17
X3:
	.dbline 278
; 	   *(result_buffer + 0) = chA;
	ldi R24,65
	movw R30,R18
	std z+0,R24
	xjmp L18
L17:
	.dbline 279
; 	else if (temp_MSB == 0x0B)
	cpi R22,11
	brne L19
X4:
	.dbline 280
; 	   *(result_buffer + 0) = chB;
	ldi R24,66
	movw R30,R18
	std z+0,R24
	xjmp L20
L19:
	.dbline 281
; 	else if (temp_MSB == 0x0C)
	cpi R22,12
	brne L21
X5:
	.dbline 282
; 	   *(result_buffer + 0) = chC;
	ldi R24,67
	movw R30,R18
	std z+0,R24
	xjmp L22
L21:
	.dbline 283
; 	else if (temp_MSB == 0x0D)
	cpi R22,13
	brne L23
X6:
	.dbline 284
; 	   *(result_buffer + 0) = chD;
	ldi R24,68
	movw R30,R18
	std z+0,R24
	xjmp L24
L23:
	.dbline 285
; 	else if (temp_MSB == 0x0E)
	cpi R22,14
	brne L25
X7:
	.dbline 286
; 	   *(result_buffer + 0) = chE;
	ldi R24,69
	movw R30,R18
	std z+0,R24
	xjmp L26
L25:
	.dbline 288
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
	.dbline 290
; 	
; 	if (temp_LSB < 10)
	cpi R20,10
	brsh L27
X8:
	.dbline 291
; 	   *(result_buffer + 1) = 0x30 + temp_LSB;
	mov R24,R20
	subi R24,208    ; addi 48
	movw R30,R18
	std z+1,R24
	xjmp L28
L27:
	.dbline 292
; 	else if (temp_LSB == 0x0A)
	cpi R20,10
	brne L29
X9:
	.dbline 293
; 	   *(result_buffer + 1) = chA;
	ldi R24,65
	movw R30,R18
	std z+1,R24
	xjmp L30
L29:
	.dbline 294
; 	else if (temp_LSB == 0x0B)
	cpi R20,11
	brne L31
X10:
	.dbline 295
; 	   *(result_buffer + 1) = chB;
	ldi R24,66
	movw R30,R18
	std z+1,R24
	xjmp L32
L31:
	.dbline 296
; 	else if (temp_LSB == 0x0C)
	cpi R20,12
	brne L33
X11:
	.dbline 297
; 	   *(result_buffer + 1) = chC;
	ldi R24,67
	movw R30,R18
	std z+1,R24
	xjmp L34
L33:
	.dbline 298
; 	else if (temp_LSB == 0x0D)
	cpi R20,13
	brne L35
X12:
	.dbline 299
; 	   *(result_buffer + 1) = chD;
	ldi R24,68
	movw R30,R18
	std z+1,R24
	xjmp L36
L35:
	.dbline 300
; 	else if (temp_LSB == 0x0E)
	cpi R20,14
	brne L37
X13:
	.dbline 301
; 	   *(result_buffer + 1) = chE;
	ldi R24,69
	movw R30,R18
	std z+1,R24
	xjmp L38
L37:
	.dbline 303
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
	.dbline 305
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
	.dbline 309
; }	
; /*****************************************************************/
; unsigned char INVERT_DATA(unsigned char data)
; {
	.dbline 312
;  unsigned char i;
;  
;  i = data ^ 0xFF;				   //invert data
	ldi R24,255
	ldi R25,0
	mov R10,R16
	clr R11
	eor R10,R24
	eor R11,R25
	.dbline 314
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
	.dbline 318
; }  
; /*****************************************************************/
; unsigned int INVERT_INT_DATA(unsigned int data)
; {
	.dbline 321
;  unsigned int i;
;  
;  i = data ^ 0xFFFF;				   //invert data
	ldi R24,65535
	ldi R25,255
	movw R10,R16
	eor R10,R24
	eor R11,R25
	.dbline 323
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
	.dbline 328
; }  
; 
; /*****************************************************************/
; unsigned char MIRROR(unsigned char data)
; {
	.dbline 331
;  unsigned char data1;
;  
;  if ((data & BIT0) == 0)	  // moving bit 0
	sbrc R16,0
	rjmp L42
X14:
	.dbline 332
;  	data1 &= ~BIT7;
	andi R20,127
	xjmp L43
L42:
	.dbline 334
;  else
;  	data1 |= BIT7;
	ori R20,128
L43:
	.dbline 336
; 
;  if ((data & BIT1) == 0)	  // moving bit 1
	sbrc R16,1
	rjmp L44
X15:
	.dbline 337
;  	data1 &= ~BIT6;
	andi R20,191
	xjmp L45
L44:
	.dbline 339
;  else
;  	data1 |= BIT6;
	ori R20,64
L45:
	.dbline 341
; 	
;  if ((data & BIT2) == 0)	  // moving bit 2
	sbrc R16,2
	rjmp L46
X16:
	.dbline 342
;  	data1 &= ~BIT5;
	andi R20,223
	xjmp L47
L46:
	.dbline 344
;  else
;  	data1 |= BIT5;
	ori R20,32
L47:
	.dbline 346
; 	
;  if ((data & BIT3) == 0)	  // moving bit 3
	sbrc R16,3
	rjmp L48
X17:
	.dbline 347
;  	data1 &= ~BIT4;
	andi R20,239
	xjmp L49
L48:
	.dbline 349
;  else
;  	data1 |= BIT4;
	ori R20,16
L49:
	.dbline 351
; 
;  if ((data & BIT4) == 0)	  // moving bit 4
	sbrc R16,4
	rjmp L50
X18:
	.dbline 352
;  	data1 &= ~BIT3;
	andi R20,247
	xjmp L51
L50:
	.dbline 354
;  else
;  	data1 |= BIT3;
	ori R20,8
L51:
	.dbline 356
; 	
;  if ((data & BIT5) == 0)	  // moving bit 5
	sbrc R16,5
	rjmp L52
X19:
	.dbline 357
;  	data1 &= ~BIT2;
	andi R20,251
	xjmp L53
L52:
	.dbline 359
;  else
;  	data1 |= BIT2;
	ori R20,4
L53:
	.dbline 361
; 
; if ((data & BIT6) == 0)	  	  // moving bit 6
	sbrc R16,6
	rjmp L54
X20:
	.dbline 362
;  	data1 &= ~BIT1;
	andi R20,253
	xjmp L55
L54:
	.dbline 364
;  else
;  	data1 |= BIT1;
	ori R20,2
L55:
	.dbline 366
; 
;  if ((data & BIT7) == 0)	  // moving bit 7
	sbrc R16,7
	rjmp L56
X21:
	.dbline 367
;  	data1 &= ~BIT0;
	andi R20,254
	xjmp L57
L56:
	.dbline 369
;  else
;  	data1 |= BIT0;
	ori R20,1
L57:
	.dbline 371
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
	.dbline 375
; }
; /*************************************************************************/
; void REFRESH_LEDS(void)
; {
	.dbline 376
;  if (sdi_format == SD_FORMAT){
	lds R24,_sdi_format
	cpi R24,1
	brne L59
X22:
	.dbline 376
	.dbline 377
;  	HD_LED_OFF;
	lds R24,_input
	andi R24,254
	sts _input,R24
	.dbline 378
; 	ERROR_LED_OFF;
	andi R24,253
	sts _input,R24
	.dbline 379
; 	SD_LED_ON;
	sbi 0xb,0
	.dbline 380
; 	}
	xjmp L60
L59:
	.dbline 381
;  else if (sdi_format == HD_FORMAT){
	lds R24,_sdi_format
	cpi R24,2
	brne L61
X23:
	.dbline 381
	.dbline 382
;  	HD_LED_ON;
	lds R24,_input
	ori R24,1
	sts _input,R24
	.dbline 383
; 	SD_LED_ON;
	sbi 0xb,0
	.dbline 384
; 	ERROR_LED_OFF;
	andi R24,253
	sts _input,R24
	.dbline 385
; 	}
	xjmp L62
L61:
	.dbline 386
;  else if (smpte){
	lds R2,_smpte
	tst R2
	breq L63
X24:
	.dbline 386
	.dbline 387
;  	HD_LED_OFF;
	lds R24,_input
	andi R24,254
	sts _input,R24
	.dbline 388
; 	ERROR_LED_OFF;
	andi R24,253
	sts _input,R24
	.dbline 389
; 	SD_LED_ON;
	sbi 0xb,0
	.dbline 390
; 	}
	xjmp L64
L63:
	.dbline 391
;  else{
	.dbline 392
;  	HD_LED_OFF;
	lds R24,_input
	andi R24,254
	sts _input,R24
	.dbline 393
; 	SD_LED_OFF;
	cbi 0xb,0
	.dbline 394
; 	ERROR_LED_ON;
	ori R24,2
	sts _input,R24
	.dbline 395
; 	}
L64:
L62:
L60:
	.dbline 397
; 
;  if (aes_lock1 == YES)
	lds R24,_aes_lock1
	cpi R24,1
	brne L65
X25:
	.dbline 398
;  	AES_LED1_ON;
	lds R24,_input
	ori R24,64
	sts _input,R24
	xjmp L66
L65:
	.dbline 400
;  else
;     AES_LED1_OFF;
	lds R24,_input
	andi R24,191
	sts _input,R24
L66:
	.dbline 402
; 	
;  if (aes_lock2 == YES)
	lds R24,_aes_lock2
	cpi R24,1
	brne L67
X26:
	.dbline 403
;  	AES_LED2_ON;
	lds R24,_input
	ori R24,128
	sts _input,R24
	xjmp L68
L67:
	.dbline 405
;  else
;     AES_LED2_OFF;
	lds R24,_input
	andi R24,127
	sts _input,R24
L68:
	.dbline 407
; 
; if (sdi_format == HD_FORMAT){ 
	lds R24,_sdi_format
	cpi R24,2
	breq X95
	xjmp L69
X95:
X27:
	.dbline 407
	.dbline 408
;  if ((audio_group_detect & BIT0) != 0){
	lds R2,_audio_group_detect
	sbrs R2,0
	rjmp L71
X28:
	.dbline 408
	.dbline 409
;  	if (aes1_compressed){
	lds R2,_aes1_compressed
	tst R2
	breq L73
X29:
	.dbline 409
	.dbline 410
; 	   if (aes1_format == PC_DOLBY_AC3)
	lds R24,_aes1_format
	cpi R24,1
	brne L75
X30:
	.dbline 411
; 	   	  aes1_lock = DOLBY_AC3;
	ldi R24,2
	sts _aes1_lock,R24
	xjmp L74
L75:
	.dbline 412
; 	   else if (aes1_format == PC_DOLBY_E)
	lds R24,_aes1_format
	cpi R24,2
	brne L77
X31:
	.dbline 413
; 	   	  aes1_lock = DOLBY_E;
	ldi R24,3
	sts _aes1_lock,R24
	xjmp L74
L77:
	.dbline 415
; 	   else
; 	   	  aes1_lock = COMPRESSED;
	ldi R24,4
	sts _aes1_lock,R24
	.dbline 416
; 	   }
	xjmp L74
L73:
	.dbline 418
; 	else
; 		aes1_lock = PCM;
	ldi R24,1
	sts _aes1_lock,R24
L74:
	.dbline 420
; 	
; 	if (aes2_compressed){
	lds R2,_aes2_compressed
	tst R2
	breq L79
X32:
	.dbline 420
	.dbline 421
; 	   if (aes2_format == PC_DOLBY_AC3)
	lds R24,_aes2_format
	cpi R24,1
	brne L81
X33:
	.dbline 422
; 	   	  aes2_lock = DOLBY_AC3;
	ldi R24,2
	sts _aes2_lock,R24
	xjmp L80
L81:
	.dbline 423
; 	   else if (aes2_format == PC_DOLBY_E)
	lds R24,_aes2_format
	cpi R24,2
	brne L83
X34:
	.dbline 424
; 	   		aes2_lock = DOLBY_E;
	ldi R24,3
	sts _aes2_lock,R24
	xjmp L80
L83:
	.dbline 426
; 	   else
; 	   	   aes2_lock = COMPRESSED;
	ldi R24,4
	sts _aes2_lock,R24
	.dbline 427
; 	   }
	xjmp L80
L79:
	.dbline 429
; 	else
; 		aes2_lock = PCM;
	ldi R24,1
	sts _aes2_lock,R24
L80:
	.dbline 431
; 	
; 	AES1_LED_ON;
	lds R24,_input
	ori R24,4
	sts _input,R24
	.dbline 432
; 	}
	xjmp L72
L71:
	.dbline 433
;  else{
	.dbline 434
;     aes1_lock = NO_LOCK;
	clr R2
	sts _aes1_lock,R2
	.dbline 435
; 	aes2_lock = NO_LOCK;
	sts _aes2_lock,R2
	.dbline 436
; 	AES1_LED_OFF;
	lds R24,_input
	andi R24,251
	sts _input,R24
	.dbline 437
; 	}
L72:
	.dbline 439
;  
;  if ((audio_group_detect & BIT1) != 0){
	lds R2,_audio_group_detect
	sbrs R2,1
	rjmp L85
X35:
	.dbline 439
	.dbline 440
;  	if (aes3_compressed){
	lds R2,_aes3_compressed
	tst R2
	breq L87
X36:
	.dbline 440
	.dbline 441
; 	   if (aes3_format == PC_DOLBY_AC3)
	lds R24,_aes3_format
	cpi R24,1
	brne L89
X37:
	.dbline 442
; 	   	  aes3_lock = DOLBY_AC3;
	ldi R24,2
	sts _aes3_lock,R24
	xjmp L88
L89:
	.dbline 443
; 	   else if (aes3_format == PC_DOLBY_E)
	lds R24,_aes3_format
	cpi R24,2
	brne L91
X38:
	.dbline 444
; 	   	  aes3_lock = DOLBY_E;
	ldi R24,3
	sts _aes3_lock,R24
	xjmp L88
L91:
	.dbline 446
; 	   else
; 	   	  aes3_lock = COMPRESSED;
	ldi R24,4
	sts _aes3_lock,R24
	.dbline 447
; 	   }
	xjmp L88
L87:
	.dbline 449
; 	else
; 	   aes3_lock = PCM;
	ldi R24,1
	sts _aes3_lock,R24
L88:
	.dbline 452
; 	   
; 	
; 	if (aes4_compressed){
	lds R2,_aes4_compressed
	tst R2
	breq L93
X39:
	.dbline 452
	.dbline 453
; 	   if (aes4_format == PC_DOLBY_AC3)
	lds R24,_aes4_format
	cpi R24,1
	brne L95
X40:
	.dbline 454
; 	   	  aes4_lock = DOLBY_AC3;
	ldi R24,2
	sts _aes4_lock,R24
	xjmp L94
L95:
	.dbline 455
; 	   else if (aes4_format == PC_DOLBY_E)
	lds R24,_aes4_format
	cpi R24,2
	brne L97
X41:
	.dbline 456
; 	   		aes4_lock = DOLBY_E;
	ldi R24,3
	sts _aes4_lock,R24
	xjmp L94
L97:
	.dbline 458
; 	   else
; 	   	   aes4_lock = COMPRESSED;
	ldi R24,4
	sts _aes4_lock,R24
	.dbline 459
; 	   }
	xjmp L94
L93:
	.dbline 461
; 	else
; 		aes4_lock = PCM;
	ldi R24,1
	sts _aes4_lock,R24
L94:
	.dbline 463
; 	
; 	AES2_LED_ON;
	lds R24,_input
	ori R24,8
	sts _input,R24
	.dbline 464
; 	}
	xjmp L86
L85:
	.dbline 465
;  else{
	.dbline 466
;     aes3_lock = NO_LOCK;
	clr R2
	sts _aes3_lock,R2
	.dbline 467
; 	aes4_lock = NO_LOCK;
	sts _aes4_lock,R2
	.dbline 468
; 	AES2_LED_OFF;
	lds R24,_input
	andi R24,247
	sts _input,R24
	.dbline 469
; 	}
L86:
	.dbline 471
;  
;  if ((audio_group_detect & BIT2) != 0){
	lds R2,_audio_group_detect
	sbrs R2,2
	rjmp L99
X42:
	.dbline 471
	.dbline 472
;  	if (aes5_compressed){
	lds R2,_aes5_compressed
	tst R2
	breq L101
X43:
	.dbline 472
	.dbline 473
; 	   if (aes5_format == PC_DOLBY_AC3)
	lds R24,_aes5_format
	cpi R24,1
	brne L103
X44:
	.dbline 474
; 	   	  aes5_lock = DOLBY_AC3;
	ldi R24,2
	sts _aes5_lock,R24
	xjmp L102
L103:
	.dbline 475
; 	   else if (aes5_format == PC_DOLBY_E)
	lds R24,_aes5_format
	cpi R24,2
	brne L105
X45:
	.dbline 476
; 	   		aes5_lock = DOLBY_E;
	ldi R24,3
	sts _aes5_lock,R24
	xjmp L102
L105:
	.dbline 478
; 	   else
; 	   	   aes5_lock = COMPRESSED;
	ldi R24,4
	sts _aes5_lock,R24
	.dbline 479
; 	   }
	xjmp L102
L101:
	.dbline 481
; 	else
; 		aes5_lock = PCM;
	ldi R24,1
	sts _aes5_lock,R24
L102:
	.dbline 483
; 		
; 	if (aes6_compressed){
	lds R2,_aes6_compressed
	tst R2
	breq L107
X46:
	.dbline 483
	.dbline 484
; 	   if (aes6_format == PC_DOLBY_AC3)
	lds R24,_aes6_format
	cpi R24,1
	brne L109
X47:
	.dbline 485
; 	   	  aes6_lock = DOLBY_AC3;
	ldi R24,2
	sts _aes6_lock,R24
	xjmp L108
L109:
	.dbline 486
; 	   else if (aes6_format == PC_DOLBY_E)
	lds R24,_aes6_format
	cpi R24,2
	brne L111
X48:
	.dbline 487
; 	   		aes6_lock = DOLBY_E;
	ldi R24,3
	sts _aes6_lock,R24
	xjmp L108
L111:
	.dbline 489
; 	   else
; 	   	   aes6_lock = COMPRESSED;
	ldi R24,4
	sts _aes6_lock,R24
	.dbline 490
; 	   }
	xjmp L108
L107:
	.dbline 492
; 	else
; 	   aes6_lock = PCM;
	ldi R24,1
	sts _aes6_lock,R24
L108:
	.dbline 494
; 	   
; 	AES3_LED_ON;
	lds R24,_input
	ori R24,16
	sts _input,R24
	.dbline 495
; 	}
	xjmp L100
L99:
	.dbline 496
;  else{
	.dbline 497
;     aes5_lock = NO_LOCK;
	clr R2
	sts _aes5_lock,R2
	.dbline 498
; 	aes6_lock = NO_LOCK;
	sts _aes6_lock,R2
	.dbline 499
; 	AES3_LED_OFF;
	lds R24,_input
	andi R24,239
	sts _input,R24
	.dbline 500
; 	}
L100:
	.dbline 502
; 
;  if ((audio_group_detect & BIT3) != 0){
	lds R2,_audio_group_detect
	sbrs R2,3
	rjmp L113
X49:
	.dbline 502
	.dbline 503
;  	if (aes7_compressed){
	lds R2,_aes7_compressed
	tst R2
	breq L115
X50:
	.dbline 503
	.dbline 504
; 	   if (aes7_format == PC_DOLBY_AC3)
	lds R24,_aes7_format
	cpi R24,1
	brne L117
X51:
	.dbline 505
; 	   	  aes7_lock = DOLBY_AC3;
	ldi R24,2
	sts _aes7_lock,R24
	xjmp L116
L117:
	.dbline 506
; 	   else if (aes7_format == PC_DOLBY_E)
	lds R24,_aes7_format
	cpi R24,2
	brne L119
X52:
	.dbline 507
; 	   		aes7_lock = DOLBY_E;
	ldi R24,3
	sts _aes7_lock,R24
	xjmp L116
L119:
	.dbline 509
; 	   else
; 	   	   aes7_lock = COMPRESSED;
	ldi R24,4
	sts _aes7_lock,R24
	.dbline 510
; 	   }
	xjmp L116
L115:
	.dbline 512
; 	else
; 		aes7_lock = PCM;
	ldi R24,1
	sts _aes7_lock,R24
L116:
	.dbline 514
; 		
; 	if (aes8_compressed){
	lds R2,_aes8_compressed
	tst R2
	breq L121
X53:
	.dbline 514
	.dbline 515
; 	   if (aes8_format == PC_DOLBY_AC3)
	lds R24,_aes8_format
	cpi R24,1
	brne L123
X54:
	.dbline 516
; 	   	  aes8_lock = DOLBY_AC3;
	ldi R24,2
	sts _aes8_lock,R24
	xjmp L122
L123:
	.dbline 517
; 	   else if (aes8_format == PC_DOLBY_E)
	lds R24,_aes8_format
	cpi R24,2
	brne L125
X55:
	.dbline 518
; 	   		aes8_lock = DOLBY_E;
	ldi R24,3
	sts _aes8_lock,R24
	xjmp L122
L125:
	.dbline 520
; 	   else
; 	   	   aes8_lock = COMPRESSED;
	ldi R24,4
	sts _aes8_lock,R24
	.dbline 521
; 	   }
	xjmp L122
L121:
	.dbline 523
; 	else
; 	   aes8_lock = PCM;
	ldi R24,1
	sts _aes8_lock,R24
L122:
	.dbline 525
; 	   
; 	AES4_LED_ON;
	lds R24,_input
	ori R24,32
	sts _input,R24
	.dbline 526
; 	}
	xjmp L70
L113:
	.dbline 527
;  else{
	.dbline 528
;     aes7_lock = NO_LOCK;
	clr R2
	sts _aes7_lock,R2
	.dbline 529
; 	aes8_lock = NO_LOCK;
	sts _aes8_lock,R2
	.dbline 530
; 	AES4_LED_OFF;
	lds R24,_input
	andi R24,223
	sts _input,R24
	.dbline 531
; 	}
	.dbline 532
;  }
	xjmp L70
L69:
	.dbline 533
; else{
	.dbline 534
;   if ((Emb_Astatus & (0x000F)) != 0)
	lds R24,_Emb_Astatus
	lds R25,_Emb_Astatus+1
	andi R24,15
	andi R25,0
	cpi R24,0
	cpc R24,R25
	breq L127
X56:
	.dbline 535
;   	 AES1_LED_ON;
	lds R24,_input
	ori R24,4
	sts _input,R24
	xjmp L128
L127:
	.dbline 537
;   else
;   	 AES1_LED_OFF;
	lds R24,_input
	andi R24,251
	sts _input,R24
L128:
	.dbline 539
;   
;   if ((Emb_Astatus & (0x00F0)) != 0)
	lds R24,_Emb_Astatus
	lds R25,_Emb_Astatus+1
	andi R24,240
	andi R25,0
	cpi R24,0
	cpc R24,R25
	breq L129
X57:
	.dbline 540
;   	 AES2_LED_ON;
	lds R24,_input
	ori R24,8
	sts _input,R24
	xjmp L130
L129:
	.dbline 542
;   else
;   	 AES2_LED_OFF;
	lds R24,_input
	andi R24,247
	sts _input,R24
L130:
	.dbline 544
;   
;   if ((Emb_Astatus & (0x0F00)) != 0)
	lds R24,_Emb_Astatus
	lds R25,_Emb_Astatus+1
	andi R24,0
	andi R25,15
	cpi R24,0
	cpc R24,R25
	breq L131
X58:
	.dbline 545
;   	 AES3_LED_ON;
	lds R24,_input
	ori R24,16
	sts _input,R24
	xjmp L132
L131:
	.dbline 547
;   else
;   	 AES3_LED_OFF;
	lds R24,_input
	andi R24,239
	sts _input,R24
L132:
	.dbline 549
;   
;   if ((Emb_Astatus & (0xF000)) != 0)
	lds R24,_Emb_Astatus
	lds R25,_Emb_Astatus+1
	andi R24,0
	andi R25,240
	cpi R24,0
	cpc R24,R25
	breq L133
X59:
	.dbline 550
;   	 AES4_LED_ON;
	lds R24,_input
	ori R24,32
	sts _input,R24
	xjmp L134
L133:
	.dbline 552
;   else
;   	 AES4_LED_OFF;
	lds R24,_input
	andi R24,223
	sts _input,R24
L134:
	.dbline 554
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
	brne L135
X60:
	.dbline 554
	.dbline 555
;   	 if (aes1_compressed){
	lds R2,_aes1_compressed
	tst R2
	breq L137
X61:
	.dbline 555
	.dbline 556
; 	 	if (aes1_format == PC_DOLBY_AC3)
	lds R24,_aes1_format
	cpi R24,1
	brne L139
X62:
	.dbline 557
; 	   	   aes1_lock = DOLBY_AC3;
	ldi R24,2
	sts _aes1_lock,R24
	xjmp L138
L139:
	.dbline 558
; 	 	else if (aes1_format == PC_DOLBY_E)
	lds R24,_aes1_format
	cpi R24,2
	brne L141
X63:
	.dbline 559
; 	   		 aes1_lock = DOLBY_E;
	ldi R24,3
	sts _aes1_lock,R24
	xjmp L138
L141:
	.dbline 561
; 	    else
; 	   		aes1_lock = COMPRESSED;
	ldi R24,4
	sts _aes1_lock,R24
	.dbline 562
; 		}
	xjmp L138
L137:
	.dbline 564
; 	 else
; 	 	aes1_lock = PCM;
	ldi R24,1
	sts _aes1_lock,R24
L138:
	.dbline 566
; 
; 	 aes1_chact = AES1_ACTIVE;
	ldi R24,1
	sts _aes1_chact,R24
	.dbline 567
; 	 }
	xjmp L136
L135:
	.dbline 568
;   else{
	.dbline 569
;   	 aes1_lock = NO;
	clr R2
	sts _aes1_lock,R2
	.dbline 570
; 	 aes1_chact = NO;
	sts _aes1_chact,R2
	.dbline 571
; 	 }
L136:
	.dbline 573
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
	brne L143
X64:
	.dbline 573
	.dbline 574
;   	 if (aes2_compressed){
	lds R2,_aes2_compressed
	tst R2
	breq L145
X65:
	.dbline 574
	.dbline 575
; 	 	if (aes2_format == PC_DOLBY_AC3)
	lds R24,_aes2_format
	cpi R24,1
	brne L147
X66:
	.dbline 576
; 	   	   aes2_lock = DOLBY_AC3;
	ldi R24,2
	sts _aes2_lock,R24
	xjmp L146
L147:
	.dbline 577
; 		else if (aes2_format == PC_DOLBY_E)
	lds R24,_aes2_format
	cpi R24,2
	brne L149
X67:
	.dbline 578
; 	   		 aes2_lock = DOLBY_E;
	ldi R24,3
	sts _aes2_lock,R24
	xjmp L146
L149:
	.dbline 580
; 		else
; 	   		aes2_lock = COMPRESSED;
	ldi R24,4
	sts _aes2_lock,R24
	.dbline 581
; 		}
	xjmp L146
L145:
	.dbline 583
; 	else
; 		aes2_lock = PCM;
	ldi R24,1
	sts _aes2_lock,R24
L146:
	.dbline 585
; 	
; 	aes2_chact = AES2_ACTIVE;
	ldi R24,2
	sts _aes2_chact,R24
	.dbline 587
; 	 
; 	}
	xjmp L144
L143:
	.dbline 588
;   else{
	.dbline 589
;   	 aes2_lock = NO;
	clr R2
	sts _aes2_lock,R2
	.dbline 590
; 	 aes2_chact = NO;
	sts _aes2_chact,R2
	.dbline 591
; 	 }
L144:
	.dbline 593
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
	brne L151
X68:
	.dbline 593
	.dbline 594
;   	 if (aes3_compressed){
	lds R2,_aes3_compressed
	tst R2
	breq L153
X69:
	.dbline 594
	.dbline 595
; 	 	if (aes3_format == PC_DOLBY_AC3)
	lds R24,_aes3_format
	cpi R24,1
	brne L155
X70:
	.dbline 596
; 	       aes3_lock = DOLBY_AC3;
	ldi R24,2
	sts _aes3_lock,R24
	xjmp L154
L155:
	.dbline 597
; 		else if (aes3_format == PC_DOLBY_E)
	lds R24,_aes3_format
	cpi R24,2
	brne L157
X71:
	.dbline 598
; 	       aes3_lock = DOLBY_E;
	ldi R24,3
	sts _aes3_lock,R24
	xjmp L154
L157:
	.dbline 600
; 		else
; 	   	   aes3_lock = COMPRESSED;
	ldi R24,4
	sts _aes3_lock,R24
	.dbline 601
; 		}
	xjmp L154
L153:
	.dbline 603
; 	 else
; 	 	aes3_lock = PCM;
	ldi R24,1
	sts _aes3_lock,R24
L154:
	.dbline 605
; 	
; 	aes3_chact = AES3_ACTIVE;
	ldi R24,4
	sts _aes3_chact,R24
	.dbline 606
; 	}
	xjmp L152
L151:
	.dbline 607
;   else{
	.dbline 608
;   	 aes3_lock = NO;
	clr R2
	sts _aes3_lock,R2
	.dbline 609
; 	 aes3_chact = NO;
	sts _aes3_chact,R2
	.dbline 610
; 	 }
L152:
	.dbline 612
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
	brne L159
X72:
	.dbline 612
	.dbline 613
;   	 if (aes4_compressed){
	lds R2,_aes4_compressed
	tst R2
	breq L161
X73:
	.dbline 613
	.dbline 614
; 	 	if (aes4_format == PC_DOLBY_AC3)
	lds R24,_aes4_format
	cpi R24,1
	brne L163
X74:
	.dbline 615
; 	       aes4_lock = DOLBY_AC3;
	ldi R24,2
	sts _aes4_lock,R24
	xjmp L162
L163:
	.dbline 616
; 		else if (aes4_format == PC_DOLBY_E)
	lds R24,_aes4_format
	cpi R24,2
	brne L165
X75:
	.dbline 617
; 	   	   aes4_lock = DOLBY_E;
	ldi R24,3
	sts _aes4_lock,R24
	xjmp L162
L165:
	.dbline 619
; 		else
; 	   	   aes4_lock = COMPRESSED;
	ldi R24,4
	sts _aes4_lock,R24
	.dbline 620
; 		}
	xjmp L162
L161:
	.dbline 622
; 	 else
; 	 	aes4_lock = PCM;
	ldi R24,1
	sts _aes4_lock,R24
L162:
	.dbline 624
; 	
; 	aes4_chact = AES4_ACTIVE;
	ldi R24,8
	sts _aes4_chact,R24
	.dbline 626
; 		
; 	}
	xjmp L160
L159:
	.dbline 627
;   else{
	.dbline 628
;   	 aes4_lock = NO;
	clr R2
	sts _aes4_lock,R2
	.dbline 629
; 	 aes4_chact = NO;
	sts _aes4_chact,R2
	.dbline 630
; 	 }
L160:
	.dbline 632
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
	brne L167
X76:
	.dbline 632
	.dbline 633
;   	 if (aes5_compressed){
	lds R2,_aes5_compressed
	tst R2
	breq L169
X77:
	.dbline 633
	.dbline 634
; 	 	if (aes5_format == PC_DOLBY_AC3)
	lds R24,_aes5_format
	cpi R24,1
	brne L171
X78:
	.dbline 635
; 	       aes5_lock = DOLBY_AC3;
	ldi R24,2
	sts _aes5_lock,R24
	xjmp L168
L171:
	.dbline 636
; 		else if (aes5_format == PC_DOLBY_E)
	lds R24,_aes5_format
	cpi R24,2
	brne L173
X79:
	.dbline 637
; 	    	 aes5_lock = DOLBY_E;
	ldi R24,3
	sts _aes5_lock,R24
	xjmp L168
L173:
	.dbline 639
; 		else
; 	    	aes5_lock = COMPRESSED;
	ldi R24,4
	sts _aes5_lock,R24
	.dbline 640
; 		}
	xjmp L168
L169:
	.dbline 642
; 	 else
; 	 	aes5_lock = PCM;
	ldi R24,1
	sts _aes5_lock,R24
	.dbline 643
; 	}
	xjmp L168
L167:
	.dbline 645
;   else
;   	 aes5_lock = NO;
	clr R2
	sts _aes5_lock,R2
L168:
	.dbline 647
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
	brne L175
X80:
	.dbline 647
	.dbline 648
;   	 if (aes6_compressed){
	lds R2,_aes6_compressed
	tst R2
	breq L177
X81:
	.dbline 648
	.dbline 649
; 	 	if (aes6_format == PC_DOLBY_AC3)
	lds R24,_aes6_format
	cpi R24,1
	brne L179
X82:
	.dbline 650
; 	       aes6_lock = DOLBY_AC3;
	ldi R24,2
	sts _aes6_lock,R24
	xjmp L176
L179:
	.dbline 651
; 		else if (aes6_format == PC_DOLBY_E)
	lds R24,_aes6_format
	cpi R24,2
	brne L181
X83:
	.dbline 652
; 	   		 aes6_lock = DOLBY_E;
	ldi R24,3
	sts _aes6_lock,R24
	xjmp L176
L181:
	.dbline 654
; 		else
; 	    	aes6_lock = COMPRESSED;
	ldi R24,4
	sts _aes6_lock,R24
	.dbline 655
; 		}
	xjmp L176
L177:
	.dbline 657
; 	 else
; 	 	 aes6_lock = PCM;
	ldi R24,1
	sts _aes6_lock,R24
	.dbline 658
; 	}
	xjmp L176
L175:
	.dbline 660
;   else
;   	 aes6_lock = NO;
	clr R2
	sts _aes6_lock,R2
L176:
	.dbline 662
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
	brne L183
X84:
	.dbline 662
	.dbline 663
;     if (aes7_compressed){
	lds R2,_aes7_compressed
	tst R2
	breq L185
X85:
	.dbline 663
	.dbline 664
; 	   if (aes7_format == PC_DOLBY_AC3)
	lds R24,_aes7_format
	cpi R24,1
	brne L187
X86:
	.dbline 665
; 	   	  aes7_lock = DOLBY_AC3;
	ldi R24,2
	sts _aes7_lock,R24
	xjmp L184
L187:
	.dbline 666
; 	   else if (aes7_format == PC_DOLBY_E)
	lds R24,_aes7_format
	cpi R24,2
	brne L189
X87:
	.dbline 667
; 	   		aes7_lock = DOLBY_E;
	ldi R24,3
	sts _aes7_lock,R24
	xjmp L184
L189:
	.dbline 669
; 	   else
; 	   	   aes7_lock = COMPRESSED;
	ldi R24,4
	sts _aes7_lock,R24
	.dbline 670
; 	   }
	xjmp L184
L185:
	.dbline 672
; 	else
; 		aes7_lock = PCM;
	ldi R24,1
	sts _aes7_lock,R24
	.dbline 673
; 	}
	xjmp L184
L183:
	.dbline 675
;   else
;   	 aes7_lock = NO;
	clr R2
	sts _aes7_lock,R2
L184:
	.dbline 677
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
	brne L191
X88:
	.dbline 677
	.dbline 678
;   	if (aes8_compressed){
	lds R2,_aes8_compressed
	tst R2
	breq L193
X89:
	.dbline 678
	.dbline 679
; 	   if (aes8_format == PC_DOLBY_AC3)
	lds R24,_aes8_format
	cpi R24,1
	brne L195
X90:
	.dbline 680
; 	   	  aes8_lock = DOLBY_AC3;
	ldi R24,2
	sts _aes8_lock,R24
	xjmp L192
L195:
	.dbline 681
; 	   else if (aes8_format == PC_DOLBY_E)
	lds R24,_aes8_format
	cpi R24,2
	brne L197
X91:
	.dbline 682
; 	   		aes8_lock = DOLBY_E;
	ldi R24,3
	sts _aes8_lock,R24
	xjmp L192
L197:
	.dbline 684
; 	   else
; 	   	   aes8_lock = COMPRESSED;
	ldi R24,4
	sts _aes8_lock,R24
	.dbline 685
; 	   }
	xjmp L192
L193:
	.dbline 687
; 	else
; 		aes8_lock = PCM;
	ldi R24,1
	sts _aes8_lock,R24
	.dbline 688
; 	}
	xjmp L192
L191:
	.dbline 690
;   else
;   	 aes8_lock = NO;
	clr R2
	sts _aes8_lock,R2
L192:
	.dbline 692
;   
;   }
L70:
	.dbline 694
;   
;  if (vanc_detected)
	lds R2,_vanc_detected
	tst R2
	breq L199
X92:
	.dbline 695
;  	METADATA_LED_ON;
	sbi 0x14,3
	xjmp L200
L199:
	.dbline 697
;  else
;   	METADATA_LED_OFF;
	cbi 0x14,3
L200:
	.dbline 700
; 
;  //if ((aes1_lock)|| (aes2_lock)||(aes3_lock)||(aes4_lock)||(aes5_lock)||(aes6_lock)||(aes7_lock)||(aes8_lock))
;  if ((aes1_lock)|| (aes2_lock))
	lds R2,_aes1_lock
	tst R2
	brne L203
X93:
	lds R2,_aes2_lock
	tst R2
	breq L201
X94:
L203:
	.dbline 701
;   	 dolby_card_active = raw_dolby_card_active;
	lds R2,_raw_dolby_card_active
	sts _dolby_card_active,R2
	xjmp L202
L201:
	.dbline 703
;  else
;   	 dolby_card_active = NO;
	clr R2
	sts _dolby_card_active,R2
L202:
	.dbline 705
;   
;   SHIFT_OUT_LEDS();
	xcall _SHIFT_OUT_LEDS
	.dbline -2
L58:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbend
	.dbfunc e SHIFT_OUT_LEDS _SHIFT_OUT_LEDS fV
;      mod_input -> R20
	.even
_SHIFT_OUT_LEDS::
	st -y,R20
	.dbline -1
	.dbline 711
;  
; }
; 
; /**********************************************************************/
; void SHIFT_OUT_LEDS(void)
; {
	.dbline 712
;  unsigned char mod_input = 0;
	clr R20
	.dbline 714
;  
;  if ((input & BIT0) != 0)   //preset A
	lds R2,_input
	sbrs R2,0
	rjmp L205
X96:
	.dbline 715
;  	mod_input |= BIT2;
	ori R20,4
L205:
	.dbline 716
;  if ((input & BIT1) != 0)	//input 1
	lds R2,_input
	sbrs R2,1
	rjmp L207
X97:
	.dbline 717
;  	mod_input |= BIT6;
	ori R20,64
L207:
	.dbline 718
;  if ((input & BIT2) != 0)	//input 2
	lds R2,_input
	sbrs R2,2
	rjmp L209
X98:
	.dbline 719
;  	mod_input |= BIT7;
	ori R20,128
L209:
	.dbline 720
;  if ((input & BIT3) != 0)	//preset B
	lds R2,_input
	sbrs R2,3
	rjmp L211
X99:
	.dbline 721
;  	mod_input |= BIT3;
	ori R20,8
L211:
	.dbline 722
;  if ((input & BIT4) != 0)	//input 3
	lds R2,_input
	sbrs R2,4
	rjmp L213
X100:
	.dbline 723
;  	mod_input |= BIT5;
	ori R20,32
L213:
	.dbline 724
;  if ((input & BIT5) != 0)	//preset C
	lds R2,_input
	sbrs R2,5
	rjmp L215
X101:
	.dbline 725
;  	mod_input |= BIT1;
	ori R20,2
L215:
	.dbline 726
;  if ((input & BIT6) != 0)	//input 4
	lds R2,_input
	sbrs R2,6
	rjmp L217
X102:
	.dbline 727
;  	mod_input |= BIT4;
	ori R20,16
L217:
	.dbline 728
;  if ((input & BIT7) != 0)	//preset D
	lds R2,_input
	sbrs R2,7
	rjmp L219
X103:
	.dbline 729
;  	mod_input |= BIT0;
	ori R20,1
L219:
	.dbline 732
;  
;  //PORTA = 0;
;  SHIFT_OUT(input);
	lds R16,_input
	xcall _SHIFT_OUT
	.dbline -2
L204:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r mod_input 20 c
	.dbend
	.dbfunc e AUDIO_SYNC_CHECK _AUDIO_SYNC_CHECK fc
;              i -> R20
	.even
_AUDIO_SYNC_CHECK::
	st -y,R20
	.dbline -1
	.dbline 777
;  
; /* if (led_shift == 6)
;  	led_shift = 3;
;  else
;     led_shift++;
; 	
;  //PORTA = INVERT_DATA(PORTA) & (BIT6|BIT5|BIT4|BIT3);*/
;  
;  
; }
; 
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
	.dbline 778
;  unsigned char i = 0;
	clr R20
	.dbline 780
;  
;  if (INVERT_DATA(Audio_sync_flag) == 0){
	lds R16,_Audio_sync_flag
	xcall _INVERT_DATA
	tst R16
	brne L222
X104:
	.dbline 780
	.dbline 781
;  	i = 0;
	.dbline 782
; 	audio_sync_error_checker = 0;
	clr R2
	clr R3
	sts _audio_sync_error_checker+1,R3
	sts _audio_sync_error_checker,R2
	.dbline 783
; 	audio_sync_error_counter_constant = AUDIO_SYNC_ERROR_COUNTER;
	ldi R24,40
	ldi R25,0
	sts _audio_sync_error_counter_constant+1,R25
	sts _audio_sync_error_counter_constant,R24
	.dbline 784
; 	} 	 				 
	xjmp L223
L222:
	.dbline 785
;  else if (audio_sync_error_checker <= audio_sync_error_counter_constant)
	lds R2,_audio_sync_error_counter_constant
	lds R3,_audio_sync_error_counter_constant+1
	lds R4,_audio_sync_error_checker
	lds R5,_audio_sync_error_checker+1
	cp R2,R4
	cpc R3,R5
	brlo L224
X105:
	.dbline 786
;  	audio_sync_error_checker++;
	movw R24,R4
	adiw R24,1
	sts _audio_sync_error_checker+1,R25
	sts _audio_sync_error_checker,R24
	xjmp L225
L224:
	.dbline 787
;  else{
	.dbline 788
;  	i = 1;					 // an error has occurred
	ldi R20,1
	.dbline 789
; 	audio_sync_error_checker = 0;
	clr R2
	clr R3
	sts _audio_sync_error_checker+1,R3
	sts _audio_sync_error_checker,R2
	.dbline 790
; 	audio_sync_error_counter_constant = AUDIO_SYNC_ERROR_COUNTER;
	ldi R24,40
	ldi R25,0
	sts _audio_sync_error_counter_constant+1,R25
	sts _audio_sync_error_counter_constant,R24
	.dbline 791
; 	}
L225:
L223:
	.dbline 794
; 	
; 	
;  return i;
	mov R16,R20
	.dbline -2
L221:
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
	.dbline 802
; }
; /*********************************************************************/
; // data = the current status of the REGISTER that contains the ALIGNMENT DATA
; // returns the 1 if data is correct, 0 if incorrect
; // e.g. ERROR=ALIGNMENT_CHECK();
; 
; unsigned char SD_CLOCK_PHASE_CHECK(void)
; {
	.dbline 803
;  unsigned char i = 0;
	clr R16
	.dbline 804
;  unsigned char temp=1;
	ldi R18,1
	.dbline 806
;  
;  if (((Emb_Astatus & BIT0) != 0) && ((SD_Astatus_clock_phase & BIT0) == 0))
	lds R2,_Emb_Astatus
	lds R3,_Emb_Astatus+1
	sbrs R2,0
	rjmp L227
X106:
	lds R2,_SD_Astatus_clock_phase
	sbrc R2,0
	rjmp L227
X107:
	.dbline 807
;  	temp = 0;
	clr R18
L227:
	.dbline 808
;  if (((Emb_Astatus & BIT1) != 0) && ((SD_Astatus_clock_phase & BIT1) == 0))
	lds R2,_Emb_Astatus
	lds R3,_Emb_Astatus+1
	sbrs R2,1
	rjmp L229
X108:
	lds R2,_SD_Astatus_clock_phase
	sbrc R2,1
	rjmp L229
X109:
	.dbline 809
;  	temp = 0;
	clr R18
L229:
	.dbline 810
;  if (((Emb_Astatus & BIT2) != 0) && ((SD_Astatus_clock_phase & BIT2) == 0))
	lds R2,_Emb_Astatus
	lds R3,_Emb_Astatus+1
	sbrs R2,2
	rjmp L231
X110:
	lds R2,_SD_Astatus_clock_phase
	sbrc R2,2
	rjmp L231
X111:
	.dbline 811
;  	temp = 0;
	clr R18
L231:
	.dbline 812
;  if (((Emb_Astatus & BIT3) != 0) && ((SD_Astatus_clock_phase & BIT3) == 0))
	lds R2,_Emb_Astatus
	lds R3,_Emb_Astatus+1
	sbrs R2,3
	rjmp L233
X112:
	lds R2,_SD_Astatus_clock_phase
	sbrc R2,3
	rjmp L233
X113:
	.dbline 813
;  	temp = 0;
	clr R18
L233:
	.dbline 814
;  if (((Emb_Astatus & BIT4) != 0) && ((SD_Astatus_clock_phase & BIT4) == 0))
	lds R2,_Emb_Astatus
	lds R3,_Emb_Astatus+1
	sbrs R2,4
	rjmp L235
X114:
	lds R2,_SD_Astatus_clock_phase
	sbrc R2,4
	rjmp L235
X115:
	.dbline 815
;  	temp = 0;
	clr R18
L235:
	.dbline 816
;  if (((Emb_Astatus & BIT5) != 0) && ((SD_Astatus_clock_phase & BIT5) == 0))
	lds R2,_Emb_Astatus
	lds R3,_Emb_Astatus+1
	sbrs R2,5
	rjmp L237
X116:
	lds R2,_SD_Astatus_clock_phase
	sbrc R2,5
	rjmp L237
X117:
	.dbline 817
;  	temp = 0;
	clr R18
L237:
	.dbline 818
;  if (((Emb_Astatus & BIT6) != 0) && ((SD_Astatus_clock_phase & BIT6) == 0))
	lds R2,_Emb_Astatus
	lds R3,_Emb_Astatus+1
	sbrs R2,6
	rjmp L239
X118:
	lds R2,_SD_Astatus_clock_phase
	sbrc R2,6
	rjmp L239
X119:
	.dbline 819
;  	temp = 0;
	clr R18
L239:
	.dbline 820
;  if (((Emb_Astatus & BIT7) != 0) && ((SD_Astatus_clock_phase & BIT7) == 0))
	lds R2,_Emb_Astatus
	lds R3,_Emb_Astatus+1
	sbrs R2,7
	rjmp L241
X120:
	lds R2,_SD_Astatus_clock_phase
	sbrc R2,7
	rjmp L241
X121:
	.dbline 821
;  	temp = 0;
	clr R18
L241:
	.dbline 825
;  
;  	
;  
;  if (temp == 1){
	cpi R18,1
	brne L243
X122:
	.dbline 825
	.dbline 826
;  	i = 0;
	clr R16
	.dbline 827
; 	sd_clock_phase_error_checker = 0;
	clr R2
	clr R3
	sts _sd_clock_phase_error_checker+1,R3
	sts _sd_clock_phase_error_checker,R2
	.dbline 828
; 	sd_clock_phase_error_counter_constant = SD_CLOCK_PHASE_ERROR_COUNTER;
	ldi R24,2
	ldi R25,0
	sts _sd_clock_phase_error_counter_constant+1,R25
	sts _sd_clock_phase_error_counter_constant,R24
	.dbline 829
; 	} 	 				 
	xjmp L244
L243:
	.dbline 830
;  else if (sd_clock_phase_error_checker <= sd_clock_phase_error_counter_constant)
	lds R2,_sd_clock_phase_error_counter_constant
	lds R3,_sd_clock_phase_error_counter_constant+1
	lds R4,_sd_clock_phase_error_checker
	lds R5,_sd_clock_phase_error_checker+1
	cp R2,R4
	cpc R3,R5
	brlo L245
X123:
	.dbline 831
;  	sd_clock_phase_error_checker++;
	movw R24,R4
	adiw R24,1
	sts _sd_clock_phase_error_checker+1,R25
	sts _sd_clock_phase_error_checker,R24
	xjmp L246
L245:
	.dbline 832
;  else{
	.dbline 833
;  	i = 1;					 // an error has occurred
	ldi R16,1
	.dbline 834
; 	sd_clock_phase_error_checker = 0;
	clr R2
	clr R3
	sts _sd_clock_phase_error_checker+1,R3
	sts _sd_clock_phase_error_checker,R2
	.dbline 835
; 	sd_clock_phase_error_counter_constant = SD_CLOCK_PHASE_ERROR_COUNTER;
	ldi R24,2
	ldi R25,0
	sts _sd_clock_phase_error_counter_constant+1,R25
	sts _sd_clock_phase_error_counter_constant,R24
	.dbline 836
; 	}
L246:
L244:
	.dbline 839
; 	
; 	
;  return i;
	.dbline -2
L226:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbsym r temp 18 c
	.dbend
	.dbfunc e PROCESS_AUDIO_INFORMATION _PROCESS_AUDIO_INFORMATION fV
	.even
_PROCESS_AUDIO_INFORMATION::
	.dbline -1
	.dbline 843
; }
; /*************************************************************************/
; void PROCESS_AUDIO_INFORMATION(void)
; {
	.dbline 844
;  if ((Astatus & BIT0) != 0)  //AES 1 LOCKED
	lds R2,_Astatus
	sbrs R2,0
	rjmp L248
X124:
	.dbline 845
;  	aes_lock1 = YES;
	ldi R24,1
	sts _aes_lock1,R24
	xjmp L249
L248:
	.dbline 847
;  else
;     aes_lock1 = NO;
	clr R2
	sts _aes_lock1,R2
L249:
	.dbline 849
;  
;  if ((Astatus & BIT1) != 0)  //AES 2 LOCKED
	lds R2,_Astatus
	sbrs R2,1
	rjmp L250
X125:
	.dbline 850
;  	aes_lock2 = YES;
	ldi R24,1
	sts _aes_lock2,R24
	xjmp L251
L250:
	.dbline 852
;  else
;     aes_lock2 = NO;
	clr R2
	sts _aes_lock2,R2
L251:
	.dbline -2
L247:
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
	.dbline 856
; }
; /*****************************************************************/
; void ALTERA_SORT(void)
; {
	.dbline 857
;  unsigned char i = 0, j = 0, temp = 0;
	.dbline 857
	clr R10
	.dbline 857
	clr R20
	.dbline 860
;  
;  // 32 BITS (REG 1)	  		RESERVED
;  ALTERA_BUFFER_out[0] = ALIGNED_DATA0;
	ldi R24,83
	sts _ALTERA_BUFFER_out,R24
	.dbline 861
;  ALTERA_BUFFER_out[1] = ALIGNED_DATA1;
	ldi R24,89
	sts _ALTERA_BUFFER_out+1,R24
	.dbline 862
;  ALTERA_BUFFER_out[2] = ALIGNED_DATA2;
	ldi R24,78
	sts _ALTERA_BUFFER_out+2,R24
	.dbline 863
;  ALTERA_BUFFER_out[3] = ALIGNED_DATA3;
	ldi R24,67
	sts _ALTERA_BUFFER_out+3,R24
	.dbline 867
;  
; #ifdef M6205CE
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
	.dbline 868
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
	.dbline 869
;  ALTERA_BUFFER_out[6] = 0;//VOLUME_Table(aes_volume_upper,aes_volume_lower);
	clr R2
	sts _ALTERA_BUFFER_out+6,R2
	.dbline 870
;  ALTERA_BUFFER_out[7] = 0;//VOLUME_Table(volume_upper,volume_lower);
	sts _ALTERA_BUFFER_out+7,R2
	.dbline 881
; #endif
; #ifdef M6205C
;  // 32 BITS (REG 2)	  	  	RESERVED
;  ALTERA_BUFFER_out[4] = 0;
;  ALTERA_BUFFER_out[5] = (hd_audio_clock << 3)|(pcm_delay << 2)|(dialnorm_settings << 0);
;  ALTERA_BUFFER_out[6] = VOLUME_Table(aes_volume_upper,aes_volume_lower);
;  ALTERA_BUFFER_out[7] = VOLUME_Table(volume_upper,volume_lower);
; #endif
;  
;  // 32 BITS (REG 3)	  		RESERVED
;  ALTERA_BUFFER_out[8] = 0;
	sts _ALTERA_BUFFER_out+8,R2
	.dbline 882
;  ALTERA_BUFFER_out[9] = 0;
	sts _ALTERA_BUFFER_out+9,R2
	.dbline 883
;  ALTERA_BUFFER_out[10] = dip_switches2;
	lds R2,_dip_switches2
	sts _ALTERA_BUFFER_out+10,R2
	.dbline 884
;  ALTERA_BUFFER_out[11] = dip_switches;
	lds R2,_dip_switches
	sts _ALTERA_BUFFER_out+11,R2
	.dbline 887
;  
;  // 32 BITS (REG 4)	  	  	RESERVED
;  ALTERA_BUFFER_out[12] = ALIGNED_DATA0;
	ldi R24,83
	sts _ALTERA_BUFFER_out+12,R24
	.dbline 888
;  ALTERA_BUFFER_out[13] = ALIGNED_DATA1;
	ldi R24,89
	sts _ALTERA_BUFFER_out+13,R24
	.dbline 889
;  ALTERA_BUFFER_out[14] = ALIGNED_DATA2;
	ldi R24,78
	sts _ALTERA_BUFFER_out+14,R24
	.dbline 890
;  ALTERA_BUFFER_out[15] = ALIGNED_DATA3;
	ldi R24,67
	sts _ALTERA_BUFFER_out+15,R24
	.dbline 893
;  
;  // 32 BITS (REG 5)	  		RESERVED
;  ALTERA_BUFFER_out[16] = 0;
	clr R2
	sts _ALTERA_BUFFER_out+16,R2
	.dbline 894
;  ALTERA_BUFFER_out[17] = 0;
	sts _ALTERA_BUFFER_out+17,R2
	.dbline 895
;  ALTERA_BUFFER_out[18] = 0;
	sts _ALTERA_BUFFER_out+18,R2
	.dbline 896
;  ALTERA_BUFFER_out[19] = 0;
	sts _ALTERA_BUFFER_out+19,R2
	.dbline 899
;  
;  // 32 BITS (REG 6)	  	  	RESERVED
;  ALTERA_BUFFER_out[20] = ALIGNED_DATA0;
	ldi R24,83
	sts _ALTERA_BUFFER_out+20,R24
	.dbline 900
;  ALTERA_BUFFER_out[21] = ALIGNED_DATA1;
	ldi R24,89
	sts _ALTERA_BUFFER_out+21,R24
	.dbline 901
;  ALTERA_BUFFER_out[22] = ALIGNED_DATA2;
	ldi R24,78
	sts _ALTERA_BUFFER_out+22,R24
	.dbline 902
;  ALTERA_BUFFER_out[23] = ALIGNED_DATA3;
	ldi R24,67
	sts _ALTERA_BUFFER_out+23,R24
	.dbline 905
;  
;  // 32 BITS (REG 7)	  	  	RESERVED
;  ALTERA_BUFFER_out[24] = 0;
	sts _ALTERA_BUFFER_out+24,R2
	.dbline 906
;  ALTERA_BUFFER_out[25] = 0;
	sts _ALTERA_BUFFER_out+25,R2
	.dbline 907
;  ALTERA_BUFFER_out[26] = 0;
	sts _ALTERA_BUFFER_out+26,R2
	.dbline 908
;  ALTERA_BUFFER_out[27] = 0;
	sts _ALTERA_BUFFER_out+27,R2
	.dbline 911
;  
;  // 32 BITS (REG 8)	  		RESERVED
;  ALTERA_BUFFER_out[28] = 0;
	sts _ALTERA_BUFFER_out+28,R2
	.dbline 912
;  ALTERA_BUFFER_out[29] = 0;
	sts _ALTERA_BUFFER_out+29,R2
	.dbline 913
;  ALTERA_BUFFER_out[30] = 0;
	sts _ALTERA_BUFFER_out+30,R2
	.dbline 914
;  ALTERA_BUFFER_out[31] = 0;
	sts _ALTERA_BUFFER_out+31,R2
	.dbline 917
;  
;  // 32 BITS (REG 9)	  	  	RESERVED
;  ALTERA_BUFFER_out[32] = 0;
	sts _ALTERA_BUFFER_out+32,R2
	.dbline 918
;  ALTERA_BUFFER_out[33] = 0;
	sts _ALTERA_BUFFER_out+33,R2
	.dbline 919
;  ALTERA_BUFFER_out[34] = 0;
	sts _ALTERA_BUFFER_out+34,R2
	.dbline 920
;  ALTERA_BUFFER_out[35] = 0;
	sts _ALTERA_BUFFER_out+35,R2
	.dbline 923
;  
;  // 32 BITS (REG 10)	  	  	RESERVED
;  ALTERA_BUFFER_out[36] = 0;
	sts _ALTERA_BUFFER_out+36,R2
	.dbline 924
;  ALTERA_BUFFER_out[37] = 0;
	sts _ALTERA_BUFFER_out+37,R2
	.dbline 925
;  ALTERA_BUFFER_out[38] = 0;
	sts _ALTERA_BUFFER_out+38,R2
	.dbline 926
;  ALTERA_BUFFER_out[39] = 0;
	sts _ALTERA_BUFFER_out+39,R2
	.dbline 929
;  
;  //if (data_sync_verified == YES){
;  if ((ALTERA_BUFFER_in[0] == ALIGNED_DATA0) && (ALTERA_BUFFER_in[1] == ALIGNED_DATA1) && (ALTERA_BUFFER_in[2] == ALIGNED_DATA2) && (ALTERA_BUFFER_in[3] == ALIGNED_DATA3)){
	lds R24,_ALTERA_BUFFER_in
	cpi R24,83
	breq X171
	xjmp L292
X171:
X126:
	lds R24,_ALTERA_BUFFER_in+1
	cpi R24,89
	breq X172
	xjmp L292
X172:
X127:
	lds R24,_ALTERA_BUFFER_in+2
	cpi R24,78
	breq X173
	xjmp L292
X173:
X128:
	lds R24,_ALTERA_BUFFER_in+3
	cpi R24,67
	breq X174
	xjmp L292
X174:
X129:
	.dbline 929
	.dbline 930
;  	no_more_programs = NO;
	sts _no_more_programs,R2
	.dbline 931
; 	program_count = 1;
	ldi R24,1
	sts _program_count,R24
	.dbline 934
;  	
; 	// REG 11  	
; 	temp = ALTERA_BUFFER_in[40];
	lds R20,_ALTERA_BUFFER_in+40
	.dbline 936
; 	//if (ALTERA_BUFFER_in[48] != 0){
; 	if (smpte == NO_LOCK)
	lds R2,_smpte
	tst R2
	brne L298
X130:
	.dbline 937
; 	   vanc_detected = NO;
	clr R2
	sts _vanc_detected,R2
L298:
	.dbline 939
; 	   
; 	   temp = ALTERA_BUFFER_in[41];
	lds R20,_ALTERA_BUFFER_in+41
	.dbline 940
; 	   if (vanc_detected == YES){
	lds R24,_vanc_detected
	cpi R24,1
	brne L301
X131:
	.dbline 940
	.dbline 941
; 	   	  framerate = ALTERA_BUFFER_in[42]+1;
	lds R24,_ALTERA_BUFFER_in+42
	subi R24,255    ; addi 1
	sts _framerate,R24
	.dbline 942
; 	   	  dolbye_config = ALTERA_BUFFER_in[43]+1;
	lds R24,_ALTERA_BUFFER_in+43
	subi R24,255    ; addi 1
	sts _dolbye_config,R24
	.dbline 943
; 		  }
	xjmp L302
L301:
	.dbline 944
; 	   else{
	.dbline 945
; 	      framerate = 0;
	clr R2
	sts _framerate,R2
	.dbline 946
; 	   	  dolbye_config = 0;
	sts _dolbye_config,R2
	.dbline 947
; 		  }
L302:
	.dbline 950
; 	   //Program 1
; 	   	   
; 	   if ((smpte != NO_LOCK) && (ALTERA_BUFFER_in[48] != 0) && (vanc_detected != NO)){
	lds R2,_smpte
	tst R2
	brne X175
	xjmp L305
X175:
X132:
	lds R2,_ALTERA_BUFFER_in+48
	tst R2
	brne X176
	xjmp L305
X176:
X133:
	lds R2,_vanc_detected
	tst R2
	brne X177
	xjmp L305
X177:
X134:
	.dbline 950
	.dbline 952
; 	   	  //REG 13
; 	   	  temp = 0;
	clr R20
	.dbline 953
; 	   	  segment_id[temp] = ALTERA_BUFFER_in[48];
	ldi R24,<_segment_id
	ldi R25,>_segment_id
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,_ALTERA_BUFFER_in+48
	std z+0,R2
	.dbline 954
; 	   	  program_id[temp] = 0;
	ldi R24,<_program_id
	ldi R25,>_program_id
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 955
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
	.dbline 956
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
	.dbline 959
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
	.dbline 960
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
	.dbline 961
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
	.dbline 962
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
	.dbline 965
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
	.dbline 966
; 	   	  dialnorm[temp] = ALTERA_BUFFER_in[57];
	ldi R24,<_dialnorm
	ldi R25,>_dialnorm
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,_ALTERA_BUFFER_in+57
	std z+0,R2
	.dbline 967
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
	.dbline 968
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
	.dbline 971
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
	.dbline 972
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
	.dbline 973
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
	.dbline 974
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
	.dbline 975
; 	   	  }
	xjmp L306
L305:
	.dbline 976
; 	   else{
	.dbline 977
; 	      temp = 0;
	clr R20
	.dbline 978
; 	   	  segment_id[temp] = 0;
	ldi R24,<_segment_id
	ldi R25,>_segment_id
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 979
; 	   	  program_id[temp] = 0;
	ldi R24,<_program_id
	ldi R25,>_program_id
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 980
; 	   	  datarate[temp] = 0;
	ldi R24,<_datarate
	ldi R25,>_datarate
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 981
; 	   	  bsmod[temp] = 0;
	ldi R24,<_bsmod
	ldi R25,>_bsmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 984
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
	.dbline 985
; 	   	  clev[temp] = 0;
	ldi R24,<_clev
	ldi R25,>_clev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 986
; 	   	  slev[temp] = 0;
	ldi R24,<_slev
	ldi R25,>_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 987
; 	   	  dsurmod[temp] = 0;
	ldi R24,<_dsurmod
	ldi R25,>_dsurmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 990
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
	.dbline 991
; 	   	  dialnorm[temp] = 0;
	ldi R24,<_dialnorm
	ldi R25,>_dialnorm
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 992
; 	   	  xbsi1e[temp] = 0;
	ldi R24,<_xbsi1e
	ldi R25,>_xbsi1e
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 993
; 	   	  dmixmod[temp] = 0;
	ldi R24,<_dmixmod
	ldi R25,>_dmixmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 996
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
	.dbline 997
; 	   	  ltrt_slev[temp] = 0;
	ldi R24,<_ltrt_slev
	ldi R25,>_ltrt_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 998
; 	   	  loro_clev[temp] = 0;
	ldi R24,<_loro_clev
	ldi R25,>_loro_clev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 999
; 	   	  loro_slev[temp] = 0;
	ldi R24,<_loro_slev
	ldi R25,>_loro_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1000
; 	   	  ALTERA_BUFFER_in[83] = 8;
	ldi R24,8
	sts _ALTERA_BUFFER_in+83,R24
	.dbline 1001
; 		  }
L306:
	.dbline 1004
; 	   
; 	   //Program 2
; 	   temp = 1;
	ldi R20,1
	.dbline 1006
; 	
; 	   if ((ALTERA_BUFFER_in[83] != 8) && (smpte != NO_LOCK) && (vanc_detected != NO)){
	lds R24,_ALTERA_BUFFER_in+83
	cpi R24,8
	brne X178
	xjmp L324
X178:
X135:
	lds R2,_smpte
	tst R2
	brne X179
	xjmp L324
X179:
X136:
	lds R2,_vanc_detected
	tst R2
	brne X180
	xjmp L324
X180:
X137:
	.dbline 1006
	.dbline 1007
; 	   	  program_count++;
	lds R24,_program_count
	subi R24,255    ; addi 1
	sts _program_count,R24
	.dbline 1008
; 	   	  segment_id[temp] = ALTERA_BUFFER_in[80];
	ldi R24,<_segment_id
	ldi R25,>_segment_id
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,_ALTERA_BUFFER_in+80
	std z+0,R2
	.dbline 1009
; 	   	  program_id[temp] = 1;
	ldi R24,<_program_id
	ldi R25,>_program_id
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 1010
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
	.dbline 1011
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
	.dbline 1013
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
	.dbline 1014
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
	.dbline 1015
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
	.dbline 1016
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
	.dbline 1018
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
	.dbline 1019
; 	   	  dialnorm[temp] = ALTERA_BUFFER_in[89];
	ldi R24,<_dialnorm
	ldi R25,>_dialnorm
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,_ALTERA_BUFFER_in+89
	std z+0,R2
	.dbline 1020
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
	.dbline 1021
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
	.dbline 1023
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
	.dbline 1024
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
	.dbline 1025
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
	.dbline 1026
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
	.dbline 1027
; 		  }
	xjmp L325
L324:
	.dbline 1028
; 	   else{
	.dbline 1029
; 	   	  no_more_programs = YES;
	ldi R24,1
	sts _no_more_programs,R24
	.dbline 1030
; 	   	  segment_id[temp] = ALTERA_BUFFER_in[80];
	ldi R24,<_segment_id
	ldi R25,>_segment_id
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,_ALTERA_BUFFER_in+80
	std z+0,R2
	.dbline 1031
; 	 	  program_id[temp] = 1;
	ldi R24,<_program_id
	ldi R25,>_program_id
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 1032
; 	 	  datarate[temp] = 0;
	ldi R24,<_datarate
	ldi R25,>_datarate
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1033
; 	 	  bsmod[temp] = 0;
	ldi R24,<_bsmod
	ldi R25,>_bsmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1035
; 	
; 	 	  acmod[temp] = 0;
	ldi R24,<_acmod
	ldi R25,>_acmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1036
; 	 	  clev[temp] = 0;
	ldi R24,<_clev
	ldi R25,>_clev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1037
; 	 	  slev[temp] = 0;
	ldi R24,<_slev
	ldi R25,>_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1038
; 	 	  dsurmod[temp] = 0;
	ldi R24,<_dsurmod
	ldi R25,>_dsurmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1040
; 	
; 	 	  lfeon[temp] = 0;
	ldi R24,<_lfeon
	ldi R25,>_lfeon
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1041
; 	 	  dialnorm[temp] = 0;
	ldi R24,<_dialnorm
	ldi R25,>_dialnorm
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1042
; 	 	  xbsi1e[temp] = 0;
	ldi R24,<_xbsi1e
	ldi R25,>_xbsi1e
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1043
; 	 	  dmixmod[temp] = 0;
	ldi R24,<_dmixmod
	ldi R25,>_dmixmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1045
; 	
; 	 	  ltrt_clev[temp] = 0;
	ldi R24,<_ltrt_clev
	ldi R25,>_ltrt_clev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1046
; 	 	  ltrt_slev[temp] = 0;
	ldi R24,<_ltrt_slev
	ldi R25,>_ltrt_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1047
; 	 	  loro_clev[temp] = 0;
	ldi R24,<_loro_clev
	ldi R25,>_loro_clev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1048
; 	 	  loro_slev[temp] = 0;
	ldi R24,<_loro_slev
	ldi R25,>_loro_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1049
; 		  }
L325:
	.dbline 1052
; 	
; 		//Program 3
; 		temp = 2;
	ldi R20,2
	.dbline 1053
; 		if ((no_more_programs == YES) || (ALTERA_BUFFER_in[115] == 8)){
	lds R24,_no_more_programs
	cpi R24,1
	breq L346
X138:
	lds R24,_ALTERA_BUFFER_in+115
	cpi R24,8
	breq X181
	xjmp L343
X181:
X139:
L346:
	.dbline 1053
	.dbline 1054
; 		   no_more_programs = YES;
	ldi R24,1
	sts _no_more_programs,R24
	.dbline 1055
; 	 	   segment_id[temp] = ALTERA_BUFFER_in[112];
	ldi R24,<_segment_id
	ldi R25,>_segment_id
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,_ALTERA_BUFFER_in+112
	std z+0,R2
	.dbline 1056
; 	 	   program_id[temp] = 2;
	ldi R24,<_program_id
	ldi R25,>_program_id
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 1057
; 	 	   datarate[temp] = 0;
	ldi R24,<_datarate
	ldi R25,>_datarate
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1058
; 	 	   bsmod[temp] = 0;
	ldi R24,<_bsmod
	ldi R25,>_bsmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1060
; 	
; 	 	   acmod[temp] = 0;
	ldi R24,<_acmod
	ldi R25,>_acmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1061
; 	 	   clev[temp] = 0;
	ldi R24,<_clev
	ldi R25,>_clev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1062
; 	 	   slev[temp] = 0;
	ldi R24,<_slev
	ldi R25,>_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1063
; 	 	   dsurmod[temp] = 0;
	ldi R24,<_dsurmod
	ldi R25,>_dsurmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1065
; 	
; 	 	   lfeon[temp] = 0;
	ldi R24,<_lfeon
	ldi R25,>_lfeon
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1066
; 	 	   dialnorm[temp] = 0;
	ldi R24,<_dialnorm
	ldi R25,>_dialnorm
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1067
; 	 	   xbsi1e[temp] = 0;
	ldi R24,<_xbsi1e
	ldi R25,>_xbsi1e
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1068
; 	 	   dmixmod[temp] = 0;
	ldi R24,<_dmixmod
	ldi R25,>_dmixmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1070
; 	
; 	 	   ltrt_clev[temp] = 0;
	ldi R24,<_ltrt_clev
	ldi R25,>_ltrt_clev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1071
; 	 	   ltrt_slev[temp] = 0;
	ldi R24,<_ltrt_slev
	ldi R25,>_ltrt_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1072
; 	 	   loro_clev[temp] = 0;
	ldi R24,<_loro_clev
	ldi R25,>_loro_clev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1073
; 	 	   loro_slev[temp] = 0;
	ldi R24,<_loro_slev
	ldi R25,>_loro_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1074
; 		   }
	xjmp L344
L343:
	.dbline 1075
; 		 else{
	.dbline 1076
; 		   program_count++;
	lds R24,_program_count
	subi R24,255    ; addi 1
	sts _program_count,R24
	.dbline 1077
; 	 	   segment_id[temp] = ALTERA_BUFFER_in[112];
	ldi R24,<_segment_id
	ldi R25,>_segment_id
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,_ALTERA_BUFFER_in+112
	std z+0,R2
	.dbline 1078
; 	 	   program_id[temp] = 2;
	ldi R24,<_program_id
	ldi R25,>_program_id
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 1079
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
	.dbline 1080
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
	.dbline 1082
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
	.dbline 1083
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
	.dbline 1084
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
	.dbline 1085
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
	.dbline 1087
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
	.dbline 1088
; 	 	   dialnorm[temp] = ALTERA_BUFFER_in[121];
	ldi R24,<_dialnorm
	ldi R25,>_dialnorm
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,_ALTERA_BUFFER_in+121
	std z+0,R2
	.dbline 1089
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
	.dbline 1090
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
	.dbline 1092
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
	.dbline 1093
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
	.dbline 1094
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
	.dbline 1095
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
	.dbline 1096
; 		   }
L344:
	.dbline 1099
; 	
; 		 //Program 4
; 		 temp = 3;
	ldi R20,3
	.dbline 1101
; 	
; 		 if ((ALTERA_BUFFER_in[147] == 8) || (no_more_programs == YES)){
	lds R24,_ALTERA_BUFFER_in+147
	cpi R24,8
	breq L366
X140:
	lds R24,_no_more_programs
	cpi R24,1
	breq X182
	xjmp L363
X182:
X141:
L366:
	.dbline 1101
	.dbline 1102
; 		 	no_more_programs = YES;
	ldi R24,1
	sts _no_more_programs,R24
	.dbline 1103
; 	 		segment_id[temp] = ALTERA_BUFFER_in[144];
	ldi R24,<_segment_id
	ldi R25,>_segment_id
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,_ALTERA_BUFFER_in+144
	std z+0,R2
	.dbline 1104
; 	 		program_id[temp] = 3;
	ldi R24,<_program_id
	ldi R25,>_program_id
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,3
	std z+0,R24
	.dbline 1105
; 	 		datarate[temp] = 0;
	ldi R24,<_datarate
	ldi R25,>_datarate
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1106
; 	 		bsmod[temp] = 0;
	ldi R24,<_bsmod
	ldi R25,>_bsmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1108
; 	
; 	 		acmod[temp] = 0;
	ldi R24,<_acmod
	ldi R25,>_acmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1109
; 	 		clev[temp] = 0;
	ldi R24,<_clev
	ldi R25,>_clev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1110
; 	 		slev[temp] = 0;
	ldi R24,<_slev
	ldi R25,>_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1111
; 	 		dsurmod[temp] = 0;
	ldi R24,<_dsurmod
	ldi R25,>_dsurmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1113
; 	
; 	 		lfeon[temp] = 0;
	ldi R24,<_lfeon
	ldi R25,>_lfeon
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1114
; 	 		dialnorm[temp] = 0;
	ldi R24,<_dialnorm
	ldi R25,>_dialnorm
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1115
; 	 		xbsi1e[temp] = 0;
	ldi R24,<_xbsi1e
	ldi R25,>_xbsi1e
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1116
; 	 		dmixmod[temp] = 0;
	ldi R24,<_dmixmod
	ldi R25,>_dmixmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1118
; 	
; 	 		ltrt_clev[temp] = 0;
	ldi R24,<_ltrt_clev
	ldi R25,>_ltrt_clev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1119
; 	 		ltrt_slev[temp] = 0;
	ldi R24,<_ltrt_slev
	ldi R25,>_ltrt_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1120
; 	 		loro_clev[temp] = 0;
	ldi R24,<_loro_clev
	ldi R25,>_loro_clev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1121
; 	 		loro_slev[temp] = 0;
	ldi R24,<_loro_slev
	ldi R25,>_loro_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1122
; 			}
	xjmp L364
L363:
	.dbline 1123
; 	     else{
	.dbline 1124
; 		 	program_count++;
	lds R24,_program_count
	subi R24,255    ; addi 1
	sts _program_count,R24
	.dbline 1125
; 	 		segment_id[temp] = ALTERA_BUFFER_in[144];
	ldi R24,<_segment_id
	ldi R25,>_segment_id
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,_ALTERA_BUFFER_in+144
	std z+0,R2
	.dbline 1126
; 	 		program_id[temp] = 3;
	ldi R24,<_program_id
	ldi R25,>_program_id
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,3
	std z+0,R24
	.dbline 1127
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
	.dbline 1128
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
	.dbline 1130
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
	.dbline 1131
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
	.dbline 1132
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
	.dbline 1133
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
	.dbline 1135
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
	.dbline 1136
; 	 		dialnorm[temp] = ALTERA_BUFFER_in[153];
	ldi R24,<_dialnorm
	ldi R25,>_dialnorm
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,_ALTERA_BUFFER_in+153
	std z+0,R2
	.dbline 1137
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
	.dbline 1138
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
	.dbline 1140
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
	.dbline 1141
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
	.dbline 1142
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
	.dbline 1143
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
	.dbline 1144
; 			}
L364:
	.dbline 1147
; 	
; 		//Program 5
; 		temp = 4;
	ldi R20,4
	.dbline 1148
; 		if ((ALTERA_BUFFER_in[179] == 8) || (no_more_programs == YES)){
	lds R24,_ALTERA_BUFFER_in+179
	cpi R24,8
	breq L386
X142:
	lds R24,_no_more_programs
	cpi R24,1
	breq X183
	xjmp L383
X183:
X143:
L386:
	.dbline 1148
	.dbline 1149
; 		   no_more_programs = YES;
	ldi R24,1
	sts _no_more_programs,R24
	.dbline 1150
; 	 	   segment_id[temp] = ALTERA_BUFFER_in[176];
	ldi R24,<_segment_id
	ldi R25,>_segment_id
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,_ALTERA_BUFFER_in+176
	std z+0,R2
	.dbline 1151
; 	 	   program_id[temp] = 4;
	ldi R24,<_program_id
	ldi R25,>_program_id
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,4
	std z+0,R24
	.dbline 1152
; 	 	   datarate[temp] = 0;
	ldi R24,<_datarate
	ldi R25,>_datarate
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1153
; 	 	   bsmod[temp] = 0;
	ldi R24,<_bsmod
	ldi R25,>_bsmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1155
; 	
; 	 	   acmod[temp] = 0;
	ldi R24,<_acmod
	ldi R25,>_acmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1156
; 	 	   clev[temp] = 0;
	ldi R24,<_clev
	ldi R25,>_clev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1157
; 	 	   slev[temp] = 0;
	ldi R24,<_slev
	ldi R25,>_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1158
; 	 	   dsurmod[temp] = 0;
	ldi R24,<_dsurmod
	ldi R25,>_dsurmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1160
; 	
; 	 	   lfeon[temp] = 0;
	ldi R24,<_lfeon
	ldi R25,>_lfeon
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1161
; 	 	   dialnorm[temp] = 0;
	ldi R24,<_dialnorm
	ldi R25,>_dialnorm
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1162
; 	 	   xbsi1e[temp] = 0;
	ldi R24,<_xbsi1e
	ldi R25,>_xbsi1e
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1163
; 	 	   dmixmod[temp] = 0;
	ldi R24,<_dmixmod
	ldi R25,>_dmixmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1165
; 	
; 	 	   ltrt_clev[temp] = 0;
	ldi R24,<_ltrt_clev
	ldi R25,>_ltrt_clev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1166
; 	 	   ltrt_slev[temp] = 0;
	ldi R24,<_ltrt_slev
	ldi R25,>_ltrt_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1167
; 	 	   loro_clev[temp] = 0;
	ldi R24,<_loro_clev
	ldi R25,>_loro_clev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1168
; 	 	   loro_slev[temp] = 0;
	ldi R24,<_loro_slev
	ldi R25,>_loro_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1169
; 		   }
	xjmp L384
L383:
	.dbline 1170
; 		 else{
	.dbline 1171
; 		   program_count++;
	lds R24,_program_count
	subi R24,255    ; addi 1
	sts _program_count,R24
	.dbline 1172
; 	 	   segment_id[temp] = ALTERA_BUFFER_in[176];
	ldi R24,<_segment_id
	ldi R25,>_segment_id
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,_ALTERA_BUFFER_in+176
	std z+0,R2
	.dbline 1173
; 	 	   program_id[temp] = 4;
	ldi R24,<_program_id
	ldi R25,>_program_id
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,4
	std z+0,R24
	.dbline 1174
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
	.dbline 1175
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
	.dbline 1177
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
	.dbline 1178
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
	.dbline 1179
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
	.dbline 1180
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
	.dbline 1182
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
	.dbline 1183
; 	 	   dialnorm[temp] = ALTERA_BUFFER_in[185];
	ldi R24,<_dialnorm
	ldi R25,>_dialnorm
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,_ALTERA_BUFFER_in+185
	std z+0,R2
	.dbline 1184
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
	.dbline 1185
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
	.dbline 1187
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
	.dbline 1188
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
	.dbline 1189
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
	.dbline 1190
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
	.dbline 1191
; 		   }
L384:
	.dbline 1194
; 	
; 		//Program 6
; 		temp = 5;
	ldi R20,5
	.dbline 1195
; 		if ((ALTERA_BUFFER_in[211] == 8) || (no_more_programs == YES)){
	lds R24,_ALTERA_BUFFER_in+211
	cpi R24,8
	breq L406
X144:
	lds R24,_no_more_programs
	cpi R24,1
	breq X184
	xjmp L403
X184:
X145:
L406:
	.dbline 1195
	.dbline 1196
; 		   no_more_programs = YES;
	ldi R24,1
	sts _no_more_programs,R24
	.dbline 1197
; 	 	   segment_id[temp] = ALTERA_BUFFER_in[176];
	ldi R24,<_segment_id
	ldi R25,>_segment_id
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,_ALTERA_BUFFER_in+176
	std z+0,R2
	.dbline 1198
; 	 	   program_id[temp] = 5;
	ldi R24,<_program_id
	ldi R25,>_program_id
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,5
	std z+0,R24
	.dbline 1199
; 	 	   datarate[temp] = 0;
	ldi R24,<_datarate
	ldi R25,>_datarate
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1200
; 	 	   bsmod[temp] = 0;
	ldi R24,<_bsmod
	ldi R25,>_bsmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1202
; 	
; 	 	   acmod[temp] = 0;
	ldi R24,<_acmod
	ldi R25,>_acmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1203
; 	 	   clev[temp] = 0;
	ldi R24,<_clev
	ldi R25,>_clev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1204
; 	 	   slev[temp] = 0;
	ldi R24,<_slev
	ldi R25,>_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1205
; 	 	   dsurmod[temp] = 0;
	ldi R24,<_dsurmod
	ldi R25,>_dsurmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1207
; 	
; 	 	   lfeon[temp] = 0;
	ldi R24,<_lfeon
	ldi R25,>_lfeon
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1208
; 	 	   dialnorm[temp] = 0;
	ldi R24,<_dialnorm
	ldi R25,>_dialnorm
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1209
; 	 	   xbsi1e[temp] = 0;
	ldi R24,<_xbsi1e
	ldi R25,>_xbsi1e
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1210
; 	 	   dmixmod[temp] = 0;
	ldi R24,<_dmixmod
	ldi R25,>_dmixmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1212
; 	
; 	 	   ltrt_clev[temp] = 0;
	ldi R24,<_ltrt_clev
	ldi R25,>_ltrt_clev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1213
; 	 	   ltrt_slev[temp] = 0;
	ldi R24,<_ltrt_slev
	ldi R25,>_ltrt_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1214
; 	 	   loro_clev[temp] = 0;
	ldi R24,<_loro_clev
	ldi R25,>_loro_clev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1215
; 	 	   loro_slev[temp] = 0;
	ldi R24,<_loro_slev
	ldi R25,>_loro_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1216
; 		   }
	xjmp L404
L403:
	.dbline 1217
; 		 else{
	.dbline 1218
; 		   program_count++;
	lds R24,_program_count
	subi R24,255    ; addi 1
	sts _program_count,R24
	.dbline 1219
; 	 	   segment_id[temp] = ALTERA_BUFFER_in[208];
	ldi R24,<_segment_id
	ldi R25,>_segment_id
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,_ALTERA_BUFFER_in+208
	std z+0,R2
	.dbline 1220
; 	 	   program_id[temp] = 5;
	ldi R24,<_program_id
	ldi R25,>_program_id
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,5
	std z+0,R24
	.dbline 1221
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
	.dbline 1222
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
	.dbline 1224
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
	.dbline 1225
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
	.dbline 1226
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
	.dbline 1227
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
	.dbline 1229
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
	.dbline 1230
; 	 	   dialnorm[temp] = ALTERA_BUFFER_in[217];
	ldi R24,<_dialnorm
	ldi R25,>_dialnorm
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,_ALTERA_BUFFER_in+217
	std z+0,R2
	.dbline 1231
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
	.dbline 1232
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
	.dbline 1234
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
	.dbline 1235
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
	.dbline 1236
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
	.dbline 1237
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
	.dbline 1238
; 		   }
L404:
	.dbline 1241
; 	
; 		 //Program 7
; 		 temp = 6;
	ldi R20,6
	.dbline 1243
; 	
; 		 if ((ALTERA_BUFFER_in[243] == 8) || (no_more_programs == YES)){
	lds R24,_ALTERA_BUFFER_in+243
	cpi R24,8
	breq L426
X146:
	lds R24,_no_more_programs
	cpi R24,1
	breq X185
	xjmp L423
X185:
X147:
L426:
	.dbline 1243
	.dbline 1244
; 		 	no_more_programs = YES;
	ldi R24,1
	sts _no_more_programs,R24
	.dbline 1245
; 	 	 	segment_id[temp] = ALTERA_BUFFER_in[240];
	ldi R24,<_segment_id
	ldi R25,>_segment_id
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,_ALTERA_BUFFER_in+240
	std z+0,R2
	.dbline 1246
; 	 	 	program_id[temp] = 6;
	ldi R24,<_program_id
	ldi R25,>_program_id
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,6
	std z+0,R24
	.dbline 1247
; 		 	datarate[temp] = 0;
	ldi R24,<_datarate
	ldi R25,>_datarate
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1248
; 	 		bsmod[temp] = 0;
	ldi R24,<_bsmod
	ldi R25,>_bsmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1250
; 	
; 	 		acmod[temp] = 0;
	ldi R24,<_acmod
	ldi R25,>_acmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1251
; 	 		clev[temp] = 0;
	ldi R24,<_clev
	ldi R25,>_clev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1252
; 	 		slev[temp] = 0;
	ldi R24,<_slev
	ldi R25,>_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1253
; 	 		dsurmod[temp] = 0;
	ldi R24,<_dsurmod
	ldi R25,>_dsurmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1255
; 	
; 	 		lfeon[temp] = 0;
	ldi R24,<_lfeon
	ldi R25,>_lfeon
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1256
; 	 		dialnorm[temp] = 0;
	ldi R24,<_dialnorm
	ldi R25,>_dialnorm
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1257
; 	 		xbsi1e[temp] = 0;
	ldi R24,<_xbsi1e
	ldi R25,>_xbsi1e
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1258
; 	 		dmixmod[temp] = 0;
	ldi R24,<_dmixmod
	ldi R25,>_dmixmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1260
; 	
; 	 		ltrt_clev[temp] = 0;
	ldi R24,<_ltrt_clev
	ldi R25,>_ltrt_clev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1261
; 	 		ltrt_slev[temp] = 0;
	ldi R24,<_ltrt_slev
	ldi R25,>_ltrt_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1262
; 	 		loro_clev[temp] = 0;
	ldi R24,<_loro_clev
	ldi R25,>_loro_clev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1263
; 	 		loro_slev[temp] = 0;
	ldi R24,<_loro_slev
	ldi R25,>_loro_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1264
; 			}
	xjmp L424
L423:
	.dbline 1265
; 		  else{
	.dbline 1266
; 		  	program_count++;
	lds R24,_program_count
	subi R24,255    ; addi 1
	sts _program_count,R24
	.dbline 1267
; 	 	  	segment_id[temp] = ALTERA_BUFFER_in[240];
	ldi R24,<_segment_id
	ldi R25,>_segment_id
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,_ALTERA_BUFFER_in+240
	std z+0,R2
	.dbline 1268
; 	 	  	program_id[temp] = 6;
	ldi R24,<_program_id
	ldi R25,>_program_id
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,6
	std z+0,R24
	.dbline 1269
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
	.dbline 1270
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
	.dbline 1272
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
	.dbline 1273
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
	.dbline 1274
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
	.dbline 1275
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
	.dbline 1277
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
	.dbline 1278
; 	 		dialnorm[temp] = ALTERA_BUFFER_in[249];
	ldi R24,<_dialnorm
	ldi R25,>_dialnorm
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,_ALTERA_BUFFER_in+249
	std z+0,R2
	.dbline 1279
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
	.dbline 1280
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
	.dbline 1282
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
	.dbline 1283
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
	.dbline 1284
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
	.dbline 1285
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
	.dbline 1286
; 			}
L424:
	.dbline 1289
; 	
; 		//Program 8
; 		temp = 7;
	ldi R20,7
	.dbline 1291
; 	
; 		if ((ALTERA_BUFFER_in[275] == 8) || (no_more_programs == YES)){
	lds R24,_ALTERA_BUFFER_in+275
	cpi R24,8
	breq L446
X148:
	lds R24,_no_more_programs
	cpi R24,1
	breq X186
	xjmp L443
X186:
X149:
L446:
	.dbline 1291
	.dbline 1292
; 		   no_more_programs = YES;
	ldi R24,1
	sts _no_more_programs,R24
	.dbline 1293
; 	 	   segment_id[temp] = ALTERA_BUFFER_in[272];
	ldi R24,<_segment_id
	ldi R25,>_segment_id
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,_ALTERA_BUFFER_in+272
	std z+0,R2
	.dbline 1294
; 	 	   program_id[temp] = 7;
	ldi R24,<_program_id
	ldi R25,>_program_id
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,7
	std z+0,R24
	.dbline 1295
; 	 	   datarate[temp] = 0;
	ldi R24,<_datarate
	ldi R25,>_datarate
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1296
; 	 	   bsmod[temp] = 0;
	ldi R24,<_bsmod
	ldi R25,>_bsmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1298
; 	
; 	 	   acmod[temp] = 0;
	ldi R24,<_acmod
	ldi R25,>_acmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1299
; 	 	   clev[temp] = 0;
	ldi R24,<_clev
	ldi R25,>_clev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1300
; 	 	   slev[temp] = 0;
	ldi R24,<_slev
	ldi R25,>_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1301
; 	 	   dsurmod[temp] = 0;
	ldi R24,<_dsurmod
	ldi R25,>_dsurmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1303
; 	
; 	 	   lfeon[temp] = 0;
	ldi R24,<_lfeon
	ldi R25,>_lfeon
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1304
; 	 	   dialnorm[temp] = 0;
	ldi R24,<_dialnorm
	ldi R25,>_dialnorm
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1305
; 	 	   xbsi1e[temp] = 0;
	ldi R24,<_xbsi1e
	ldi R25,>_xbsi1e
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1306
; 	 	   dmixmod[temp] = 0;
	ldi R24,<_dmixmod
	ldi R25,>_dmixmod
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1308
; 	
; 	 	   ltrt_clev[temp] = 0;
	ldi R24,<_ltrt_clev
	ldi R25,>_ltrt_clev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1309
; 	 	   ltrt_slev[temp] = 0;
	ldi R24,<_ltrt_slev
	ldi R25,>_ltrt_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1310
; 	 	   loro_clev[temp] = 0;
	ldi R24,<_loro_clev
	ldi R25,>_loro_clev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1311
; 	 	   loro_slev[temp] = 0;
	ldi R24,<_loro_slev
	ldi R25,>_loro_slev
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1312
; 		   }
	xjmp L444
L443:
	.dbline 1313
; 		 else{
	.dbline 1314
; 		   program_count++;
	lds R24,_program_count
	subi R24,255    ; addi 1
	sts _program_count,R24
	.dbline 1315
; 	 	   segment_id[temp] = ALTERA_BUFFER_in[272];
	ldi R24,<_segment_id
	ldi R25,>_segment_id
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,_ALTERA_BUFFER_in+272
	std z+0,R2
	.dbline 1316
; 		   program_id[temp] = 7;
	ldi R24,<_program_id
	ldi R25,>_program_id
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,7
	std z+0,R24
	.dbline 1317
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
	.dbline 1318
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
	.dbline 1320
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
	.dbline 1321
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
	.dbline 1322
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
	.dbline 1323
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
	.dbline 1325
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
	.dbline 1326
; 	 	   dialnorm[temp] = ALTERA_BUFFER_in[281];
	ldi R24,<_dialnorm
	ldi R25,>_dialnorm
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,_ALTERA_BUFFER_in+281
	std z+0,R2
	.dbline 1327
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
	.dbline 1328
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
	.dbline 1330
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
	.dbline 1331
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
	.dbline 1332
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
	.dbline 1333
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
	.dbline 1334
; 		   }
L444:
	.dbline 1338
; 		//}
; 	
; 	//smpte = (ALTERA_BUFFER_in[24] & BIT7) >> 7;
;  	if (smpte != NO_LOCK){
	lds R2,_smpte
	tst R2
	brne X187
	xjmp L463
X187:
X150:
	.dbline 1338
	.dbline 1339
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
	.dbline 1340
;  	   hd = (ALTERA_BUFFER_in[24] & BIT5) >> 5;
	lds R24,_ALTERA_BUFFER_in+24
	andi R24,32
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	sts _hd,R24
	.dbline 1341
;  	   frame_rate_50 = (ALTERA_BUFFER_in[24] & BIT4) >> 4;
	lds R24,_ALTERA_BUFFER_in+24
	andi R24,16
	swap R24
	andi R24,#0x0F
	sts _frame_rate_50,R24
	.dbline 1342
; 	   frame_rate_60 = (ALTERA_BUFFER_in[24] & BIT3) >> 3;
	lds R24,_ALTERA_BUFFER_in+24
	andi R24,8
	lsr R24
	lsr R24
	lsr R24
	sts _frame_rate_60,R24
	.dbline 1343
; 	   lock1080 = (ALTERA_BUFFER_in[24] & BIT2) >> 2;
	lds R24,_ALTERA_BUFFER_in+24
	andi R24,4
	lsr R24
	lsr R24
	sts _lock1080,R24
	.dbline 1344
; 	   lock720 = (ALTERA_BUFFER_in[24] & BIT1) >> 1;
	lds R24,_ALTERA_BUFFER_in+24
	andi R24,2
	lsr R24
	sts _lock720,R24
	.dbline 1345
; 	   lock525 = (ALTERA_BUFFER_in[24] & BIT0) >> 0;
	lds R24,_ALTERA_BUFFER_in+24
	andi R24,1
	sts _lock525,R24
	.dbline 1346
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
	.dbline 1347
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
	.dbline 1348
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
	.dbline 1349
; 	   line_number_MSB = (ALTERA_BUFFER_in[26] & (BIT0|BIT1));
	lds R24,_ALTERA_BUFFER_in+26
	andi R24,3
	sts _line_number_MSB,R24
	.dbline 1350
; 	   line_number_LSB = (ALTERA_BUFFER_in[27]);
	lds R2,_ALTERA_BUFFER_in+27
	sts _line_number_LSB,R2
	.dbline 1352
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
	.dbline 1354
; #ifdef M6205CE
; 	   cat552_map_error_flag = (ALTERA_BUFFER_in[28] & BIT5) >> 5;
	lds R24,_ALTERA_BUFFER_in+28
	andi R24,32
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	sts _cat552_map_error_flag,R24
	.dbline 1355
; 	   cat552_error_flag = (ALTERA_BUFFER_in[28] & BIT4) >> 4;
	lds R24,_ALTERA_BUFFER_in+28
	andi R24,16
	swap R24
	andi R24,#0x0F
	sts _cat552_error_flag,R24
	.dbline 1357
; #endif
; 	   group1_mux_detect = (ALTERA_BUFFER_in[28] & BIT3) >> 3;
	lds R24,_ALTERA_BUFFER_in+28
	andi R24,8
	lsr R24
	lsr R24
	lsr R24
	sts _group1_mux_detect,R24
	.dbline 1358
; 	   sd_fifo_full = (ALTERA_BUFFER_in[28] & BIT2) >> 2;
	lds R24,_ALTERA_BUFFER_in+28
	andi R24,4
	lsr R24
	lsr R24
	sts _sd_fifo_full,R24
	.dbline 1361
; 
; #ifdef GPI_ENABLED
;    	   gpi = (ALTERA_BUFFER_in[28] & (BIT1|BIT0));
	lds R24,_ALTERA_BUFFER_in+28
	andi R24,3
	sts _gpi,R24
	.dbline 1368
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
	.dbline 1370
; 	   
; 	   Emb_Astatus = ALTERA_BUFFER_in[34];
	lds R2,_ALTERA_BUFFER_in+34
	clr R3
	sts _Emb_Astatus+1,R3
	sts _Emb_Astatus,R2
	.dbline 1371
; 	   Emb_Astatus = Emb_Astatus << 8;
	lds R2,_Emb_Astatus
	lds R3,_Emb_Astatus+1
	mov R3,R2
	clr R2
	sts _Emb_Astatus+1,R3
	sts _Emb_Astatus,R2
	.dbline 1372
; 	   Emb_Astatus = Emb_Astatus | ALTERA_BUFFER_in[35];
	lds R2,_ALTERA_BUFFER_in+35
	clr R3
	lds R4,_Emb_Astatus
	lds R5,_Emb_Astatus+1
	or R4,R2
	or R5,R3
	sts _Emb_Astatus+1,R5
	sts _Emb_Astatus,R4
	.dbline 1375
; 
; #ifdef M6205CE
; 	   raw_dolby_card_active = (ALTERA_BUFFER_in[439] & BIT0)+ 1;
	lds R24,_ALTERA_BUFFER_in+439
	andi R24,1
	subi R24,255    ; addi 1
	sts _raw_dolby_card_active,R24
	.dbline 1378
; #endif
; 	   
; 	   aes1_format = ALTERA_BUFFER_in[39] & (BIT2|BIT1|BIT0);
	lds R24,_ALTERA_BUFFER_in+39
	andi R24,7
	sts _aes1_format,R24
	.dbline 1379
; 	   aes1_compressed = (ALTERA_BUFFER_in[39] & BIT3) >> 3;
	lds R24,_ALTERA_BUFFER_in+39
	andi R24,8
	lsr R24
	lsr R24
	lsr R24
	sts _aes1_compressed,R24
	.dbline 1380
; 	   aes2_format = (ALTERA_BUFFER_in[39] & (BIT6|BIT5|BIT4)) >> 4;
	lds R24,_ALTERA_BUFFER_in+39
	andi R24,112
	swap R24
	andi R24,#0x0F
	sts _aes2_format,R24
	.dbline 1381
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
	.dbline 1382
; 	   aes3_format = ALTERA_BUFFER_in[38] & (BIT2|BIT1|BIT0);
	lds R24,_ALTERA_BUFFER_in+38
	andi R24,7
	sts _aes3_format,R24
	.dbline 1383
; 	   aes3_compressed = (ALTERA_BUFFER_in[38] & BIT3) >> 3;
	lds R24,_ALTERA_BUFFER_in+38
	andi R24,8
	lsr R24
	lsr R24
	lsr R24
	sts _aes3_compressed,R24
	.dbline 1384
; 	   aes4_format = (ALTERA_BUFFER_in[38] & (BIT6|BIT5|BIT4)) >> 4;
	lds R24,_ALTERA_BUFFER_in+38
	andi R24,112
	swap R24
	andi R24,#0x0F
	sts _aes4_format,R24
	.dbline 1385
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
	.dbline 1386
; 	   aes5_format = ALTERA_BUFFER_in[37] & (BIT2|BIT1|BIT0);
	lds R24,_ALTERA_BUFFER_in+37
	andi R24,7
	sts _aes5_format,R24
	.dbline 1387
; 	   aes5_compressed = (ALTERA_BUFFER_in[37] & BIT3) >> 3;
	lds R24,_ALTERA_BUFFER_in+37
	andi R24,8
	lsr R24
	lsr R24
	lsr R24
	sts _aes5_compressed,R24
	.dbline 1388
; 	   aes6_format = (ALTERA_BUFFER_in[37] & (BIT6|BIT5|BIT4)) >> 4;
	lds R24,_ALTERA_BUFFER_in+37
	andi R24,112
	swap R24
	andi R24,#0x0F
	sts _aes6_format,R24
	.dbline 1389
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
	.dbline 1390
; 	   aes7_format = ALTERA_BUFFER_in[36] & (BIT2|BIT1|BIT0);
	lds R24,_ALTERA_BUFFER_in+36
	andi R24,7
	sts _aes7_format,R24
	.dbline 1391
; 	   aes7_compressed = (ALTERA_BUFFER_in[36] & BIT3) >> 3;
	lds R24,_ALTERA_BUFFER_in+36
	andi R24,8
	lsr R24
	lsr R24
	lsr R24
	sts _aes7_compressed,R24
	.dbline 1392
; 	   aes8_format = (ALTERA_BUFFER_in[36] & (BIT6|BIT5|BIT4)) >> 4;
	lds R24,_ALTERA_BUFFER_in+36
	andi R24,112
	swap R24
	andi R24,#0x0F
	sts _aes8_format,R24
	.dbline 1393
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
	.dbline 1396
; 	   
; 	   //sd_reset_only = YES;
; 	   if ((sd_audio_stable) && (INVERT_DATA(ALTERA_BUFFER_in[32]) & (aes1_chact|aes2_chact|aes3_chact|aes4_chact)) != 0){  
	lds R2,_sd_audio_stable
	tst R2
	breq L503
X151:
	lds R16,_ALTERA_BUFFER_in+32
	xcall _INVERT_DATA
	lds R2,_aes2_chact
	lds R3,_aes1_chact
	or R3,R2
	lds R2,_aes3_chact
	or R3,R2
	lds R2,_aes4_chact
	or R3,R2
	mov R2,R16
	and R2,R3
	breq L503
X152:
	.dbline 1396
	.dbline 1397
; 	   	  if ((reset_enable == NO) && (smpte) && (sdi_format == SD_FORMAT)){
	lds R2,_reset_enable
	tst R2
	brne L506
X153:
	lds R2,_smpte
	tst R2
	breq L506
X154:
	lds R24,_sdi_format
	cpi R24,1
	brne L506
X155:
	.dbline 1397
	.dbline 1398
; 	   	  	 reset_enable = YES;
	ldi R24,1
	sts _reset_enable,R24
	.dbline 1399
; 		  	 sd_reset_only = NO;
	clr R2
	sts _sd_reset_only,R2
	.dbline 1400
; 		  	 }
L506:
	.dbline 1401
; 	   	  }
L503:
	.dbline 1403
; 	   
; 	   error1 = AUDIO_SYNC_CHECK();
	xcall _AUDIO_SYNC_CHECK
	sts _error1,R16
	.dbline 1404
; 	   if ((sd_audio_stable) && (error1 == YES)){  //TDM Sync error
	lds R2,_sd_audio_stable
	tst R2
	breq L508
X156:
	cpi R16,1
	brne L508
X157:
	.dbline 1404
	.dbline 1405
; 	   	  reset_enable = YES;
	ldi R24,1
	sts _reset_enable,R24
	.dbline 1406
; 	  	  error1 = NO;
	clr R2
	sts _error1,R2
	.dbline 1407
; 	  	  sd_reset_only = NO;
	sts _sd_reset_only,R2
	.dbline 1408
; 		  }
L508:
	.dbline 1411
; 
; //#ifdef M6205CE
; 	   if ((dolby_card_active == 2) && (sd_audio_stable)){
	lds R24,_dolby_card_active
	cpi R24,2
	brne L510
X158:
	lds R2,_sd_audio_stable
	tst R2
	breq L510
X159:
	.dbline 1411
	.dbline 1413
; //	   if (dolby_card_active == 2){
; 	   	  DOLBY_DECODER_STATUS();
	xcall _DOLBY_DECODER_STATUS
	.dbline 1414
; 	   	  DOLBY_CAT552_AUDIO_ERROR_CHECK();
	xcall _DOLBY_CAT552_AUDIO_ERROR_CHECK
	.dbline 1416
; 		  
; 		  if (dolby_audio_cat_error == YES){
	lds R24,_dolby_audio_cat_error
	cpi R24,1
	brne L512
X160:
	.dbline 1416
	.dbline 1417
; 	   	  	 dolby_audio_cat_error = NO;
	clr R2
	sts _dolby_audio_cat_error,R2
	.dbline 1418
; 	   	  	 reset_enable = YES;
	ldi R24,1
	sts _reset_enable,R24
	.dbline 1419
; 	   	  	 reset_counter = RESET_VECTOR_CONSTANT;
	ldi R24,2
	ldi R25,0
	sts _reset_counter+1,R25
	sts _reset_counter,R24
	.dbline 1420
; 	   	  	 CAT552_RESET(1000);
	ldi R16,1000
	ldi R17,3
	xcall _CAT552_RESET
	.dbline 1421
; 		  	 }
L512:
	.dbline 1423
; 	
; 		  }
L510:
	.dbline 1426
; //#endif
; 	   
; 	   if ((sd_audio_stable) && (sd_fifo_full)){
	lds R2,_sd_audio_stable
	tst R2
	breq L514
X161:
	lds R2,_sd_fifo_full
	tst R2
	breq L514
X162:
	.dbline 1426
	.dbline 1427
; 	   	  if ((reset_enable == NO) && (sdi_format == SD_FORMAT))
	lds R2,_reset_enable
	tst R2
	brne L516
X163:
	lds R24,_sdi_format
	cpi R24,1
	brne L516
X164:
	.dbline 1428
; 	   	  	 reset_enable = YES;
	ldi R24,1
	sts _reset_enable,R24
L516:
	.dbline 1429
; 	   	  }
L514:
	.dbline 1430
; 	   if ((sd_audio_stable) && (group1_mux_detect == 0)){
	lds R2,_sd_audio_stable
	tst R2
	breq L518
X165:
	lds R2,_group1_mux_detect
	tst R2
	brne L518
X166:
	.dbline 1430
	.dbline 1431
;      	  if ((reset_enable == NO) && (sdi_format == SD_FORMAT))
	lds R2,_reset_enable
	tst R2
	brne L520
X167:
	lds R24,_sdi_format
	cpi R24,1
	brne L520
X168:
	.dbline 1432
; 	   	  	 reset_enable = YES;
	ldi R24,1
	sts _reset_enable,R24
L520:
	.dbline 1435
; //			 NOP();
; 			 
; 	   	  }
L518:
	.dbline 1437
; 	
; 	   if (sdi_change){
	lds R2,_sdi_change
	tst R2
	brne X188
	xjmp L293
X188:
X169:
	.dbline 1437
	.dbline 1438
; 	   	  if (reset_enable == NO)
	lds R2,_reset_enable
	tst R2
	brne L524
X170:
	.dbline 1439
; 	   	  	 reset_enable = YES;
	ldi R24,1
	sts _reset_enable,R24
L524:
	.dbline 1440
; 	   	  sdi_change = NO;
	clr R2
	sts _sdi_change,R2
	.dbline 1441
; 		  }
	.dbline 1443
; 		  //SD_RESET_INACTIVE;
; 	   }
	xjmp L293
L463:
	.dbline 1444
; 	else{
	.dbline 1446
; #ifdef GPI_ENABLED
;    	   gpi = (ALTERA_BUFFER_in[28] & (BIT1|BIT0));
	lds R24,_ALTERA_BUFFER_in+28
	andi R24,3
	sts _gpi,R24
	.dbline 1449
; #endif
; 	   
; 	   dolby_card_active = 0;
	clr R2
	sts _dolby_card_active,R2
	.dbline 1450
; 	   sd = 0;
	sts _sd,R2
	.dbline 1451
;  	   hd = 0;
	sts _hd,R2
	.dbline 1452
;  	   frame_rate_50 = 0;
	sts _frame_rate_50,R2
	.dbline 1453
; 	   frame_rate_60 = 0;
	sts _frame_rate_60,R2
	.dbline 1454
; 	   lock1080 = 0;
	sts _lock1080,R2
	.dbline 1455
; 	   lock720 = 0;
	sts _lock720,R2
	.dbline 1456
; 	   lock525 = 0;
	sts _lock525,R2
	.dbline 1457
; 	   lock625 = 0;
	sts _lock625,R2
	.dbline 1458
; 	   lock60_5994 = 0;
	sts _lock60_5994,R2
	.dbline 1459
; 	   vanc_detected = 0;
	sts _vanc_detected,R2
	.dbline 1460
; 	   line_number_MSB = 0;
	sts _line_number_MSB,R2
	.dbline 1461
; 	   line_number_LSB = 0;
	sts _line_number_LSB,R2
	.dbline 1462
; 	   audio_group_detect = 0;
	sts _audio_group_detect,R2
	.dbline 1463
; 	   aes1_format = 0;
	sts _aes1_format,R2
	.dbline 1464
; 	   aes2_format = 0;
	sts _aes2_format,R2
	.dbline 1465
; 	   aes1_compressed = 0;
	sts _aes1_compressed,R2
	.dbline 1466
; 	   aes2_compressed = 0;
	sts _aes2_compressed,R2
	.dbline 1467
; 	   aes3_format = 0;
	sts _aes3_format,R2
	.dbline 1468
; 	   aes4_format = 0;
	sts _aes4_format,R2
	.dbline 1469
; 	   aes3_compressed = 0;
	sts _aes3_compressed,R2
	.dbline 1470
; 	   aes4_compressed = 0;
	sts _aes4_compressed,R2
	.dbline 1471
; 	   aes5_format = 0;
	sts _aes5_format,R2
	.dbline 1472
; 	   aes6_format = 0;
	sts _aes6_format,R2
	.dbline 1473
; 	   aes5_compressed = 0;
	sts _aes5_compressed,R2
	.dbline 1474
; 	   aes6_compressed = 0;
	sts _aes6_compressed,R2
	.dbline 1475
; 	   aes7_format = 0;
	sts _aes7_format,R2
	.dbline 1476
; 	   aes8_format = 0;
	sts _aes8_format,R2
	.dbline 1477
; 	   aes7_compressed = 0;
	sts _aes7_compressed,R2
	.dbline 1478
; 	   aes8_compressed = 0;
	sts _aes8_compressed,R2
	.dbline 1479
; 	   Audio_sync_flag = 0;
	sts _Audio_sync_flag,R2
	.dbline 1480
;  	   SD_Astatus_clock_phase = 0; 
	sts _SD_Astatus_clock_phase,R2
	.dbline 1481
; 	   Emb_Astatus = 0;
	clr R3
	sts _Emb_Astatus+1,R3
	sts _Emb_Astatus,R2
	.dbline 1484
; 	   //psmpte = NO_LOCK;
; 	   
; 	   SD_RESET_ACTIVE;	  //while no sdi input keep sd in reset
	cbi 0x8,3
	.dbline 1485
; 	   sd_audio_stable_counter = SD_AUDIO_STABLE_COUNTER_CONSTANT;
	ldi R24,165
	ldi R25,0
	sts _sd_audio_stable_counter+1,R25
	sts _sd_audio_stable_counter,R24
	.dbline 1486
; 	   sd_audio_stable = NO;
	sts _sd_audio_stable,R2
	.dbline 1488
; 	   
; 	   }
	.dbline 1489
; 	}
	xjmp L293
L292:
	.dbline 1491
;   else
;   	 NOP();
	nop
L293:
	.dbline -2
L252:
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
	.dbline 1498
; 	 
; }
; /****************************************************/
; // MAIN
; /****************************************************/
; void main()
; {
	.dbline 1499
;  long ad_result_sum = 0;
	ldi R20,0
	ldi R21,0
	ldi R22,0
	ldi R23,0
	std y+0,R20
	std y+1,R21
	std y+2,R22
	std y+3,R23
	.dbline 1500
;  int samples=0, ad_result_high = 0, ad_result_low = 1023;
	clr R10
	clr R11
	.dbline 1500
	clr R12
	clr R13
	.dbline 1500
	ldi R24,1023
	ldi R25,3
	movw R14,R24
	.dbline 1502
; 
;  initialization();
	xcall _initialization
	.dbline 1503
;  DATA_INITIALIZATION();
	xcall _DATA_INITIALIZATION
	.dbline 1505
;  
;  CAN_RX;
	sbi 0xb,7
	.dbline 1507
;  
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 1509
;  
;  wait(63000);
	ldi R20,24
	ldi R21,246
	ldi R22,0
	ldi R23,0
	movw R16,R20
	xcall _wait
	.dbline 1510
;  wait(63000);
	ldi R20,24
	ldi R21,246
	ldi R22,0
	ldi R23,0
	movw R16,R20
	xcall _wait
	.dbline 1511
;  wait(63000);
	ldi R20,24
	ldi R21,246
	ldi R22,0
	ldi R23,0
	movw R16,R20
	xcall _wait
	.dbline 1512
;  wait(63000);
	ldi R20,24
	ldi R21,246
	ldi R22,0
	ldi R23,0
	movw R16,R20
	xcall _wait
	xjmp L529
L528:
	.dbline 1514
;  
;  while (samples <= (COUNTER_CONSTANT-1)){
	.dbline 1515
;   	   WDR();
	wdr
	.dbline 1516
; 	   AD_CONVERTER_SETUP();
	xcall _AD_CONVERTER_SETUP
	.dbline 1517
; 	   if (ad_flag == WAIT){
	lds R2,_ad_flag
	tst R2
	brne L531
X189:
	.dbline 1517
	.dbline 1518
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
	.dbline 1519
; 	   	  samples++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 1520
; 	   	  if (ad_result > ad_result_high)
	cp R12,R2
	cpc R13,R3
	brsh L533
X190:
	.dbline 1521
; 	   	  	 ad_result_high = ad_result;
	movw R12,R2
L533:
	.dbline 1522
; 	   	  if (ad_result < ad_result_low)
	lds R2,_ad_result
	lds R3,_ad_result+1
	cp R2,R14
	cpc R3,R15
	brsh L535
X191:
	.dbline 1523
; 	   	  	 ad_result_low = ad_result;
	movw R14,R2
L535:
	.dbline 1524
; 		  }
L531:
	.dbline 1525
; 	   }
L529:
	.dbline 1514
	ldi R24,99
	ldi R25,0
	cp R24,R10
	cpc R25,R11
	brge L528
X192:
	.dbline 1527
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
	.dbline 1528
;    slot_address = ADDRESS_TABLE(ad_result);
	xcall _ADDRESS_TABLE
	sts _slot_address,R16
	.dbline 1529
;    mod_address = moduleAddress(slot_address);
	mov R24,R16
	subi R24,240    ; addi 16
	sts _mod_address,R24
	.dbline 1531
;  
;  wait(63000);
	ldi R20,24
	ldi R21,246
	ldi R22,0
	ldi R23,0
	movw R16,R20
	xcall _wait
	.dbline 1532
;  wait(63000);
	ldi R20,24
	ldi R21,246
	ldi R22,0
	ldi R23,0
	movw R16,R20
	xcall _wait
	.dbline 1533
;  wait(63000);
	ldi R20,24
	ldi R21,246
	ldi R22,0
	ldi R23,0
	movw R16,R20
	xcall _wait
	.dbline 1534
;  wait(63000);
	ldi R20,24
	ldi R21,246
	ldi R22,0
	ldi R23,0
	movw R16,R20
	xcall _wait
	.dbline 1536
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
	.dbline 1537
;  samples=0; ad_result_high = 0; ad_result_low = 1023;
	clr R10
	clr R11
	.dbline 1537
	clr R12
	clr R13
	.dbline 1537
	ldi R24,1023
	ldi R25,3
	movw R14,R24
	xjmp L538
L537:
	.dbline 1539
; 
;  while (samples <= (COUNTER_CONSTANT-1)){
	.dbline 1540
;   	   WDR();
	wdr
	.dbline 1541
; 	   AD_CONVERTER_SETUP();
	xcall _AD_CONVERTER_SETUP
	.dbline 1542
; 	   if (ad_flag == WAIT){
	lds R2,_ad_flag
	tst R2
	brne L540
X193:
	.dbline 1542
	.dbline 1543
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
	.dbline 1544
; 	   	  samples++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 1545
; 	   	  if (ad_result > ad_result_high)
	cp R12,R2
	cpc R13,R3
	brsh L542
X194:
	.dbline 1546
; 	   	  	 ad_result_high = ad_result;
	movw R12,R2
L542:
	.dbline 1547
; 	   	  if (ad_result < ad_result_low)
	lds R2,_ad_result
	lds R3,_ad_result+1
	cp R2,R14
	cpc R3,R15
	brsh L544
X195:
	.dbline 1548
; 	   	  	 ad_result_low = ad_result;
	movw R14,R2
L544:
	.dbline 1549
; 		  }
L540:
	.dbline 1550
; 	   }
L538:
	.dbline 1539
	ldi R24,99
	ldi R25,0
	cp R24,R10
	cpc R25,R11
	brge L537
X196:
	.dbline 1552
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
	.dbline 1553
;    slot_address = ADDRESS_TABLE(ad_result);
	xcall _ADDRESS_TABLE
	sts _slot_address,R16
	.dbline 1554
;    mod_address = moduleAddress(slot_address);
	mov R24,R16
	subi R24,240    ; addi 16
	sts _mod_address,R24
	.dbline 1556
;  
;  ALTERA_RESET(1000);
	ldi R16,1000
	ldi R17,3
	xcall _ALTERA_RESET
	.dbline 1558
;  
;  wait(63000);
	ldi R20,24
	ldi R21,246
	ldi R22,0
	ldi R23,0
	movw R16,R20
	xcall _wait
	.dbline 1559
;  wait(63000);
	ldi R20,24
	ldi R21,246
	ldi R22,0
	ldi R23,0
	movw R16,R20
	xcall _wait
	.dbline 1560
;  wait(63000);
	ldi R20,24
	ldi R21,246
	ldi R22,0
	ldi R23,0
	movw R16,R20
	xcall _wait
	.dbline 1561
;  wait(63000);
	ldi R20,24
	ldi R21,246
	ldi R22,0
	ldi R23,0
	movw R16,R20
	xcall _wait
	.dbline 1562
;   wait(63000);
	ldi R20,24
	ldi R21,246
	ldi R22,0
	ldi R23,0
	movw R16,R20
	xcall _wait
	.dbline 1563
;  wait(63000);
	ldi R20,24
	ldi R21,246
	ldi R22,0
	ldi R23,0
	movw R16,R20
	xcall _wait
	.dbline 1564
;   wait(63000);
	ldi R20,24
	ldi R21,246
	ldi R22,0
	ldi R23,0
	movw R16,R20
	xcall _wait
	.dbline 1565
;  wait(63000);
	ldi R20,24
	ldi R21,246
	ldi R22,0
	ldi R23,0
	movw R16,R20
	xcall _wait
	.dbline 1567
;    
;  (CAT552_RESET_PORT) &= ~(cat552_reset_pin);
	cbi 0x8,1
	.dbline 1573
;  
; #ifdef EXTERNAL_AES_INPUTS
;  init_CS8416();
; #endif
; #ifndef EXTERNAL_AES_INPUTS
;  CS8416_RS1_LOW;
	cbi 0xb,1
	.dbline 1574
;  CS8416_RS2_LOW;
	cbi 0xb,1
	.dbline 1576
; #endif
;  SHARC_RESET(1000);
	ldi R16,1000
	ldi R17,3
	xcall _SHARC_RESET
	.dbline 1589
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
	.dbline 1595
;    
;    //slot_address = 10;
;    //mod_address = moduleAddress(slot_address);
; //   ALTERA_RESET(1000);
;    
;     READ_DIP_SWITCHES();
	xcall _READ_DIP_SWITCHES
	.dbline 1597
; 	 
;  	if ((dip_switches & BIT6) != 0){ // OFF =1 
	lds R2,_dip_switches
	sbrs R2,6
	rjmp L546
X197:
	.dbline 1597
	.dbline 1598
;  	   dip_switch_enabled = YES;
	ldi R24,1
	sts _dip_switch_enabled,R24
	.dbline 1599
; 	   }
	xjmp L547
L546:
	.dbline 1601
;  	else
;  	   dip_switch_enabled = NO;
	clr R2
	sts _dip_switch_enabled,R2
L547:
	.dbline 1603
; 	 
;  	if ((dip_switches & BIT7) == 0){
	lds R2,_dip_switches
	sbrc R2,7
	rjmp L548
X198:
	.dbline 1603
	.dbline 1604
;  	   dashboard_enabled = YES;
	ldi R24,1
	sts _dashboard_enabled,R24
	.dbline 1605
; 	   }
	xjmp L549
L548:
	.dbline 1607
;  	else
;   	 	dashboard_enabled = NO;
	clr R2
	sts _dashboard_enabled,R2
L549:
	.dbline 1618
; 	
; /*	if (dip_switch_enabled){
; 	 	dip_switches = INVERT_DATA(dip_switches);
; #ifdef M6205C    	
; 		if ((dip_switches & BIT0) == 0)
; 		   max_programs = 4;
; 		else
; 		   max_programs = 8;
; #endif		   
; #ifdef M6205CE		*/
; 		audio_groups_enabled = 0;
	clr R2
	sts _audio_groups_enabled,R2
	.dbline 1619
;    		if ((dip_switches & BIT1) != 0)
	lds R2,_dip_switches
	sbrs R2,1
	rjmp L550
X199:
	.dbline 1620
;    	  	   audio_groups_enabled += 1;
	lds R24,_audio_groups_enabled
	subi R24,255    ; addi 1
	sts _audio_groups_enabled,R24
L550:
	.dbline 1621
;    		if ((dip_switches & BIT0) != 0)
	lds R2,_dip_switches
	sbrs R2,0
	rjmp L552
X200:
	.dbline 1622
;    	  	   audio_groups_enabled += 2;
	lds R24,_audio_groups_enabled
	subi R24,254    ; addi 2
	sts _audio_groups_enabled,R24
L552:
	.dbline 1623
;    		if (audio_groups_enabled > 4)
	ldi R24,4
	lds R2,_audio_groups_enabled
	cp R24,R2
	brsh L554
X201:
	.dbline 1624
;    	  	   audio_groups_enabled = 4;
	sts _audio_groups_enabled,R24
L554:
	.dbline 1626
; 	
; 		if ((dip_switches & BIT5) == 0)
	lds R2,_dip_switches
	sbrc R2,5
	rjmp L556
X202:
	.dbline 1627
;    	 	   dialnorm_settings = NO;
	clr R2
	sts _dialnorm_settings,R2
	xjmp L557
L556:
	.dbline 1629
;    		else
;    	 	 	dialnorm_settings = YES;
	ldi R24,1
	sts _dialnorm_settings,R24
L557:
	.dbline 1631
;   		
; 		if ((dip_switches & BIT4) == 0)
	lds R2,_dip_switches
	sbrc R2,4
	rjmp L558
X203:
	.dbline 1632
;    	 	   pcm_delay = NO;
	clr R2
	sts _pcm_delay,R2
	xjmp L559
L558:
	.dbline 1634
;    		else
;    	 	 	pcm_delay = YES;
	ldi R24,1
	sts _pcm_delay,R24
L559:
	.dbline 1636
; 		
; 		if ((dip_switches & BIT3) == 0)
	lds R2,_dip_switches
	sbrc R2,3
	rjmp L560
X204:
	.dbline 1637
; 		   hd_audio_clock = NO;
	clr R2
	sts _hd_audio_clock,R2
	xjmp L561
L560:
	.dbline 1639
; 		else
; 		   hd_audio_clock = YES;
	ldi R24,1
	sts _hd_audio_clock,R24
L561:
	.dbline 1653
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
;    ALTERA_SORT();
	xcall _ALTERA_SORT
	.dbline 1655
;    
;    ALTERA_read_write();
	xcall _ALTERA_read_write
	.dbline 1657
;    
;    wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 1658
;    wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 1660
;    
;    ALTERA_read_write();
	xcall _ALTERA_read_write
	.dbline 1664
;    //CAT552_RESET(55000);
;    //ALTERA_read_write();
;    
;    wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 1665
;    wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 1667
; 
;    CAT552_RESET(55000);
	ldi R16,55000
	ldi R17,214
	xcall _CAT552_RESET
	.dbline 1671
; 
;    
; #ifdef CAN_ENABLED
;    DATA_SETUP();
	xcall _DATA_SETUP
	.dbline 1672
;    CAN_setup();
	xcall _CAN_setup
	.dbline 1673
;    CAN_TX;
	cbi 0xb,7
	xjmp L563
L562:
	.dbline 1682
; #endif   
; #ifndef CAN_ENABLED
;    timer0_init();
; #endif
;       
; //   paes1_alarm = aes1_alarm;
;  //  paes2_alarm = aes2_alarm;
;    
;  while(1){
	.dbline 1684
; 
; 	WDR();
	wdr
	.dbline 1686
; 
; 	READ_DIP_SWITCHES();
	xcall _READ_DIP_SWITCHES
	.dbline 1687
; 	PROCESS_DIP_SWITCHES();
	xcall _PROCESS_DIP_SWITCHES
	.dbline 1689
; 		
; 	ALTERA_SORT();
	xcall _ALTERA_SORT
	.dbline 1693
; 	//SD_RESET();
; 	
; 	//if (((PINC & BIT0) != 0) || (smpte == NO_LOCK)){		// is everything ok?
; 	if (smpte == NO_LOCK){		// is everything ok?
	lds R2,_smpte
	tst R2
	brne L565
X205:
	.dbline 1693
	.dbline 1694
; 	   reset_enable = NO;
	clr R2
	sts _reset_enable,R2
	.dbline 1695
; 	   reset_counter = RESET_VECTOR_CONSTANT;
	ldi R24,2
	ldi R25,0
	sts _reset_counter+1,R25
	sts _reset_counter,R24
	.dbline 1697
; 		
; 	   if (vertical_sync_counter >= 1500){
	lds R24,_vertical_sync_counter
	cpi R24,220
	brlo L567
X206:
	.dbline 1697
	.dbline 1701
; 	   	  //dialnorm_settings ^= BIT0;
; 	   
; 	   	  //CLI(); //disable all interrupts
;  		  ALTERA_read_write();
	xcall _ALTERA_read_write
	.dbline 1703
; #ifdef M6205CE
; 		  ALTERA_read_write();
	xcall _ALTERA_read_write
	.dbline 1704
; 		  if (pdialnorm_settings != dialnorm_settings){
	lds R2,_dialnorm_settings
	lds R3,_pdialnorm_settings
	cp R3,R2
	breq L569
X207:
	.dbline 1704
	.dbline 1705
; 		  	 CAT552_RESET(55000);
	ldi R16,55000
	ldi R17,214
	xcall _CAT552_RESET
	.dbline 1706
; 			 pdialnorm_settings = dialnorm_settings;
	lds R2,_dialnorm_settings
	sts _pdialnorm_settings,R2
	.dbline 1707
; 			 dialnorm_change = YES;
	ldi R24,1
	sts _dialnorm_change,R24
	.dbline 1708
; 			 }
L569:
	.dbline 1712
; #endif
; 			 
; 	   	  //SEI(); //re-enable interrupts
;  		  error0 = ALTERA_ALIGNMENT_CHECK();
	xcall _ALTERA_ALIGNMENT_CHECK
	mov R10,R16
	sts _error0,R10
	.dbline 1713
; 	   	  altera_buffer_constant = ALTERA_BUFFER_METADATA;
	ldi R24,440
	ldi R25,1
	sts _altera_buffer_constant+1,R25
	sts _altera_buffer_constant,R24
	.dbline 1714
; 		  vertical_sync_counter = 0;
	clr R2
	sts _vertical_sync_counter,R2
	.dbline 1715
; 		  vertical_sync_received = NO;
	sts _vertical_sync_received,R2
	.dbline 1716
; 		  }
	xjmp L580
L567:
	.dbline 1718
; 	   else
; 	      vertical_sync_counter++;
	lds R24,_vertical_sync_counter
	subi R24,255    ; addi 1
	sts _vertical_sync_counter,R24
	.dbline 1719
; 	   }
	xjmp L580
L565:
	.dbline 1720
; 	else if ((PINC & BIT0) != 0){		// is everything ok?
	sbis 0x6,0
	rjmp L571
X208:
	.dbline 1720
	.dbline 1726
; 	   //reset_enable = YES;
; 	  // dialnorm_settings ^= BIT0;
; 	   
; 	   //raw_data_tx = NO;
; 	   //CLI(); //disable all interrupts
;  	   ALTERA_read_write();
	xcall _ALTERA_read_write
	.dbline 1728
; #ifdef M6205CE
; 		  ALTERA_read_write();
	xcall _ALTERA_read_write
	.dbline 1729
; 	   if (pdialnorm_settings != dialnorm_settings){
	lds R2,_dialnorm_settings
	lds R3,_pdialnorm_settings
	cp R3,R2
	breq L573
X209:
	.dbline 1729
	.dbline 1730
; 		  	 CAT552_RESET(55000);
	ldi R16,55000
	ldi R17,214
	xcall _CAT552_RESET
	.dbline 1731
; 			 pdialnorm_settings = dialnorm_settings;
	lds R2,_dialnorm_settings
	sts _pdialnorm_settings,R2
	.dbline 1732
; 			 dialnorm_change = YES;
	ldi R24,1
	sts _dialnorm_change,R24
	.dbline 1733
; 			 }
L573:
	.dbline 1737
; #endif
; 	   	  
; 	   //SEI(); //re-enable interrupts
;  	   error0 = ALTERA_ALIGNMENT_CHECK();
	xcall _ALTERA_ALIGNMENT_CHECK
	mov R10,R16
	sts _error0,R10
	.dbline 1738
; 	   altera_buffer_constant = ALTERA_BUFFER_METADATA;
	ldi R24,440
	ldi R25,1
	sts _altera_buffer_constant+1,R25
	sts _altera_buffer_constant,R24
	.dbline 1739
; 	   vertical_sync_received = YES;
	ldi R24,1
	sts _vertical_sync_received,R24
	.dbline 1740
; 	   vertical_sync_counter = 0;
	clr R2
	sts _vertical_sync_counter,R2
	.dbline 1741
; 	   }
	xjmp L580
L571:
	.dbline 1742
; 	else {		// is everything ok?
	.dbline 1743
; 	   if (vertical_sync_counter >= 1500){
	lds R24,_vertical_sync_counter
	cpi R24,220
	brlo L575
X210:
	.dbline 1743
	.dbline 1746
; 	   	  //dialnorm_settings ^= BIT0;
; 	   	  //CLI(); //disable all interrupts
;  		  ALTERA_read_write();
	xcall _ALTERA_read_write
	.dbline 1748
; #ifdef M6205CE
; 		  ALTERA_read_write();
	xcall _ALTERA_read_write
	.dbline 1749
; 		  if (pdialnorm_settings != dialnorm_settings){
	lds R2,_dialnorm_settings
	lds R3,_pdialnorm_settings
	cp R3,R2
	breq L577
X211:
	.dbline 1749
	.dbline 1750
; 		  	 CAT552_RESET(55000);
	ldi R16,55000
	ldi R17,214
	xcall _CAT552_RESET
	.dbline 1751
; 			 pdialnorm_settings = dialnorm_settings;
	lds R2,_dialnorm_settings
	sts _pdialnorm_settings,R2
	.dbline 1752
; 			 dialnorm_change = YES;
	ldi R24,1
	sts _dialnorm_change,R24
	.dbline 1753
; 			 }
L577:
	.dbline 1757
; #endif
; 	   	  
; 	   	  //SEI(); //re-enable interrupts
;  		  error0 = ALTERA_ALIGNMENT_CHECK();
	xcall _ALTERA_ALIGNMENT_CHECK
	mov R10,R16
	sts _error0,R10
	.dbline 1758
; 	   	  altera_buffer_constant = ALTERA_BUFFER_METADATA;
	ldi R24,440
	ldi R25,1
	sts _altera_buffer_constant+1,R25
	sts _altera_buffer_constant,R24
	.dbline 1759
; 		  vertical_sync_counter = 0;
	clr R2
	sts _vertical_sync_counter,R2
	.dbline 1760
; 		  vertical_sync_received = NO;
	sts _vertical_sync_received,R2
	.dbline 1761
; 		  }
	xjmp L580
L575:
	.dbline 1763
; 	   else
; 	      vertical_sync_counter++;
	lds R24,_vertical_sync_counter
	subi R24,255    ; addi 1
	sts _vertical_sync_counter,R24
	.dbline 1764
; 	   }
	xjmp L580
L579:
	.dbline 1768
; 	  
; 	
; 	
; 	while(error0){  //SYNC has not been received
	.dbline 1769
; 		  CLI();
	cli
	.dbline 1770
; 		  }
L580:
	.dbline 1768
	lds R2,_error0
	tst R2
	brne L579
X212:
	.dbline 1772
;    						   
; 	WDR();
	wdr
	.dbline 1774
; 	
; 	READ_GS1559_STATUS();
	xcall _READ_GS1559_STATUS
	.dbline 1775
; 	PROCESS_SDI_LOCK_STATUS();
	xcall _PROCESS_SDI_LOCK_STATUS
	.dbline 1777
; 	
; 	if (psmpte != smpte){
	lds R2,_smpte
	lds R3,_psmpte
	cp R3,R2
	breq L582
X213:
	.dbline 1777
	.dbline 1778
; 	   if (smpte == NO_LOCK)
	tst R2
	brne L584
X214:
	.dbline 1779
; 	   {
	.dbline 1780
; 	   	  sdi_no_lock_occurred = YES;
	ldi R24,1
	sts _sdi_no_lock_occurred,R24
	.dbline 1784
; 		  
; 		  #ifdef M6205CE
; 		  		 // hold dolby card in reset when no sdi input
; 				 (CAT552_RESET_PORT) &= ~(cat552_reset_pin);	  // reset the CAT552
	cbi 0x8,1
	.dbline 1786
; 		  #endif
; 	   }
	xjmp L585
L584:
	.dbline 1788
; 	   else
; 	   {
	.dbline 1791
; 	   	   #ifdef M6205CE
; 	   	   // enable dolby upon locking to an SDI signal
; 	   	   CAT552_RESET(1000000000);
	ldi R20,0
	ldi R21,202
	ldi R22,154
	ldi R23,59
	movw R16,R20
	xcall _CAT552_RESET
	.dbline 1793
; 	   	   #endif
; 	   }	
L585:
	.dbline 1794
; 	   psmpte = smpte;
	lds R2,_smpte
	sts _psmpte,R2
	.dbline 1795
; 	   }
L582:
	.dbline 1798
; 	   
;    
; 	vertical_sync_received = NO;
	clr R2
	sts _vertical_sync_received,R2
	.dbline 1800
; 	
; 	WDR();
	wdr
	.dbline 1803
; 
; #ifdef GPI_ENABLED
; 	READ_GPI();
	xcall _READ_GPI
	.dbline 1804
; 	DEBOUNCE_GPI1();
	xcall _DEBOUNCE_GPI1
	.dbline 1805
; 	DEBOUNCE_GPI2();
	xcall _DEBOUNCE_GPI2
	.dbline 1811
; #endif
; #ifdef EXTERNAL_AES_INPUTS	
; 	Astatus = CS8416_READ_LOCK_ALL();
; 	Astatus = INVERT_DATA(Astatus);
; #endif	
; 	PROCESS_AUDIO_INFORMATION();
	xcall _PROCESS_AUDIO_INFORMATION
	.dbline 1815
; 	
; 	//DOLBY_DECODER_STATUS()
; 
; 	WDR();
	wdr
	.dbline 1817
; 	    	 
; 	REFRESH_LEDS();							       // refresh the front panel leds
	xcall _REFRESH_LEDS
	.dbline 1819
; 	
; 	WDR();
	wdr
	.dbline 1822
; 	
; #ifdef CAN_ENABLED
; 	CAN_FUNCTIONS();
	xcall _CAN_FUNCTIONS
	.dbline 1827
; #endif
; 	
; //	if (line_number_LSB != 0)
; //	   NOP();
; 	}
L563:
	.dbline 1682
	xjmp L562
X215:
	.dbline -2
L527:
	.dbline 0 ; func end
	adiw R28,4
	ret
	.dbsym r ad_result_low 14 I
	.dbsym r ad_result_high 12 I
	.dbsym l ad_result_sum 0 L
	.dbsym r samples 10 I
	.dbend
	.dbfunc e SHIFT_OUT _SHIFT_OUT fV
;              i -> R20
;       data_out -> R16
	.even
_SHIFT_OUT::
	st -y,R20
	.dbline -1
	.dbline 1832
; }
; 
; /*******************************************************************************/
; void SHIFT_OUT(unsigned char data_out)
; {
	.dbline 1835
;  unsigned char i;
;  
;  SHIFT_STROBE_LOW;
	cbi 0xe,7
	.dbline 1836
;  SHIFT_CLOCK_LOW;		  	  	  // have clock low
	cbi 0xe,5
	.dbline 1838
;  
;  for (i=0;i<BIT_COUNTER;i++) 	  			  //BIT COUNTER = 8
	clr R20
	xjmp L590
L587:
	.dbline 1839
;  {
	.dbline 1840
;   if ((data_out & BIT7) == 0)
	sbrc R16,7
	rjmp L591
X216:
	.dbline 1841
;   	 SHIFT_DATA_WRITE_LOW;		   	      // send 0 for data
	cbi 0xe,6
	xjmp L592
L591:
	.dbline 1843
;   else
;   	 SHIFT_DATA_WRITE_HIGH;			  // send 1 for data
	sbi 0xe,6
L592:
	.dbline 1845
;   
;   data_out = data_out << 1;	 	  // left shift 1 place
	lsl R16
	.dbline 1847
; 
;   SHIFT_CLOCK_HIGH;
	sbi 0xe,5
	.dbline 1848
;   SHIFT_CLOCK_LOW;
	cbi 0xe,5
	.dbline 1849
;   }
L588:
	.dbline 1838
	inc R20
L590:
	.dbline 1838
	cpi R20,8
	brlo L587
X217:
	.dbline 1851
;   
;   SHIFT_STROBE_HIGH;
	sbi 0xe,7
	.dbline -2
L586:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r i 20 c
	.dbsym r data_out 16 c
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c300\atmel\v200\v100w.c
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
_calibration_data::
	.blkb 1
	.dbsym e calibration_data _calibration_data c
_input_selected::
	.blkb 1
	.dbsym e input_selected _input_selected c
_audio_status::
	.blkb 1
	.dbsym e audio_status _audio_status c
_input::
	.blkb 1
	.dbsym e input _input c
_sd_fifo_full::
	.blkb 1
	.dbsym e sd_fifo_full _sd_fifo_full c
_group1_mux_detect::
	.blkb 1
	.dbsym e group1_mux_detect _group1_mux_detect c
; }
