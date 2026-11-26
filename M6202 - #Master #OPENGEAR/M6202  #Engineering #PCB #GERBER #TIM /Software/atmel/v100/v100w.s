	.module v100w.c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\working\v100w.c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\working\v100w.c
_no_lock_counter::
	.blkb 2
	.area idata
	.word 600
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\working\v100w.c
	.dbsym e no_lock_counter _no_lock_counter i
_audio_leds_on::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\working\v100w.c
	.dbsym e audio_leds_on _audio_leds_on c
_metadata_counter::
	.blkb 2
	.area idata
	.word 300
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\working\v100w.c
	.dbsym e metadata_counter _metadata_counter i
_format_alternate::
	.blkb 1
	.area idata
	.byte 2
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\working\v100w.c
	.dbsym e format_alternate _format_alternate c
_mod_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\working\v100w.c
	.dbsym e mod_address _mod_address c
_slot_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\working\v100w.c
	.dbsym e slot_address _slot_address c
_pslot_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\working\v100w.c
	.dbsym e pslot_address _pslot_address c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\working\v100w.c
	.dbfunc e port_init _port_init fV
	.even
_port_init::
	.dbline -1
	.dbline 180
; //ICC-AVR V7 
; // Target : AT90CAN128 VIA ATMEGA128 WIZARD
; // Crystal: 8.0000Mhz
; // PRODUCT: OPEN GEAR (M6202A)
; // DATE: APRIL 5, 2007
; // VERSION: PROTOTYPE
; 
; //#include <iom128v.h>
; #include <ioCAN128v.h>
; #include <macros.h>
; #include <eeprom.h>		//The EEPROM read and write functions
; #include "common.h"
; #include "M6202.h"
; #include "CANmsg.h"
; #include "common.h"
; #include "paramdef.h"
; #include "OpenGear.h"
; #include "ADC.h"
; #include "Dashboard.h"
; 
; // CONSTANTS
; 
; #define BIT_COUNTER  	8
; //#define LOCK_COUNTER 	200
; #define LOCK_COUNTER 	25
; 
; // DECLARATIONS
; 
; unsigned int no_lock_counter = NO_LOCK_CHIRP_CONSTANT_OFF;
; unsigned char audio_leds_on = YES;
; unsigned int metadata_counter = METADATA_CHIRP_CONSTANT;
; unsigned char format_alternate = DOLBY_AC3;
; 
; unsigned char mod_address = 0;
; 
; unsigned char slot_address = 0, pslot_address = 0;
; 
; extern unsigned char board_revision;
;  
; // from M6202A.c
; 
; extern unsigned char CD, AUDIO1, AUDIO2, AUDIO3, AUDIO4;
; extern unsigned char aes1_led, aes2_led, aes3_led, aes4_led;
; extern unsigned char ALTERA1, ALTERA2, ALTERA3, ALTERA4, ALTERA5, ALTERA6;
; extern unsigned char ALTERA7, ALTERA8, ALTERA9, ALTERA10, ALTERA11, ALTERA12;
; extern unsigned char ALTERA13, ALTERA14, ALTERA15, ALTERA16, ALTERA17, ALTERA18;
; extern unsigned char rc_byp, smpte, sd_hd, lock60;
; extern unsigned char ERROR1, ERROR2, ERROR3, ERROR4, ERROR5, ERROR6;
; extern unsigned char ERROR_CHECK3, ERROR_CHECK4, ERROR_CHECK5, ERROR_CHECK6;
; extern unsigned char ERROR_CHECK2_3, ERROR_CHECK2_4, ERROR_CHECK2_5, ERROR_CHECK2_6;
; extern unsigned char RESET_VECTOR, RESET_VECTOR1;
; extern unsigned char ERROR2_1, ERROR2_2, ERROR2_3, ERROR2_4, ERROR2_5, ERROR2_6;
; extern unsigned char DD_located;
; extern unsigned char E_located;
; 
; extern unsigned char pALTERA13;
; 
; 
; // PROTOTYPES
; 
; void port_init(void);
; void watchdog_init(void);
; void initialization(void);
; void wait(int time);
; unsigned char INVERT_DATA(unsigned char data);
; void REFRESH_LEDS(void);
; void DATA_INITIALIZATION(void);
; unsigned char MIRROR(unsigned char data);
; void NO_LOCK_CHIRP(void);
; void METADATA_CHIRP(void);
; 
; // from M6202A.c
; 
; extern void ALTERA_RESET(unsigned int delay);//proto power up reset
; extern void ALTERA_write(void);//shift bits into altera
; extern void ALTERA_read(void);//shift 120 bits out store in altera1-18
; extern unsigned char read_data(void);//read byte from altera , used by altera read
; extern unsigned char read_data1(void);//read byte from altera , used by altera read
; extern unsigned char read_data2(void);//read byte from altera , used by altera read
; extern void write_data(unsigned char data_out);
; 
; // these are the subroutines pertaining to SDI processing
; 
; extern unsigned char SDI_Carrier_Detect(unsigned char data);
; extern void TRANSLATE_INPUT(unsigned char data);
; extern void DEBOUNCE_INPUT(void);
; extern void TRANSLATE_ERROR2(unsigned char data);
; extern void DEBOUNCE_ERROR2(void);
; extern void TRANSLATE_ERROR3(unsigned char data);
; extern void DEBOUNCE_ERROR3(void);
; extern void TRANSLATE_ERROR4(unsigned char data);
; extern void DEBOUNCE_ERROR4(void);
; extern void PROCESS_CARRIER_DETECT(void);
; extern unsigned char Audio1_Detect(unsigned char data1, unsigned char data2, unsigned char format);
; extern unsigned char Audio2_Detect(unsigned char data3, unsigned char data4, unsigned char format);
; extern void PROCESS_AUDIO1_DETECT(void);
; extern void PROCESS_AUDIO2_DETECT(void);
; extern void PROCESS_AUDIO_INFORMATION(void);
; 
; // these are the subroutines pertaining to data manipulation
; 
; extern unsigned char READ_SWITCHES(unsigned char data);
; extern unsigned char OUTPUT_LEDS(unsigned char data, unsigned char mask);
; extern unsigned char COMPARE_AUDIO1_AUDIO2(void);
; extern unsigned char COMPARE_AUDIO3_AUDIO4(void);
; extern unsigned char SAMPLE_COUNT(unsigned char data1, unsigned char data2);
; extern unsigned char SAMPLE_COMPARE(unsigned char condition, unsigned char data1, unsigned char data2);
; extern unsigned char ISOLATE_VECTOR(unsigned char mask, unsigned char data);
; extern unsigned char ISOLATE_DATA(unsigned char input, unsigned char mask, unsigned char yes_or_no);
; 
; extern unsigned char TRANSLATE_RESET_VECTOR(unsigned char error1, unsigned char error2, unsigned char error3, unsigned char error4, unsigned char error5, unsigned char error6);
; extern unsigned char TRANSLATE_RESET_VECTOR1(unsigned char error1, unsigned char error2, unsigned char error3, unsigned char error4, unsigned char error5, unsigned char error6);
; 
; extern void DOLBY_INITIALIZATION(void);
; extern void PROCESS_HD_SD_CONTROL(void);
; extern void READ_GS1560_STATUS(void);
; extern void PROCESS_SDI_LOCK_STATUS(void);
; 
; extern void PROCESS_DIP_SWITCHES(void);
; extern void PROCESS_AUDIO_FORMAT(void);
; 
; extern unsigned char ALIGNMENT_CHECK(unsigned char data);
; extern void PROCESS_ALIGNMENT_CHECK(void);
; extern void PROCESS_SAMPLE12_COMPARE(void);
; extern void PROCESS_SAMPLE34_COMPARE(void);
; extern void PROCESS_SAMPLE56_COMPARE(void);
; extern void PROCESS_SAMPLE78_COMPARE(void);
; 
; extern unsigned char Audio1_Detect(unsigned char data1, unsigned char data2, unsigned char format);
; extern unsigned char Audio2_Detect(unsigned char data1, unsigned char data2, unsigned char format);
; extern unsigned char Audio3_Detect(unsigned char data1, unsigned char data2, unsigned char format);
; extern unsigned char Audio4_Detect(unsigned char data1, unsigned char data2, unsigned char format);
; 
; extern void PROCESS_AUDIO1_DETECT(void);
; extern void PROCESS_AUDIO2_DETECT(void);
; extern void PROCESS_AUDIO3_DETECT(void);
; extern void PROCESS_AUDIO4_DETECT(void);
; 
; extern unsigned char COMPARE_AUDIO1_AUDIO2(void);
; extern unsigned char COMPARE_AUDIO3_AUDIO4(void);
; extern unsigned char COMPARE_AUDIO5_AUDIO6(void);
; extern unsigned char COMPARE_AUDIO7_AUDIO8(void);
; 
; extern void TRANSLATE_ERROR2_3(unsigned char data);
; extern void TRANSLATE_ERROR2_4(unsigned char data);
; 
; extern void TRANSLATE_ERROR2(unsigned char data);
; extern void DEBOUNCE_ERROR2(void);
; extern void TRANSLATE_ERROR3(unsigned char data);
; extern void DEBOUNCE_ERROR3(void);
; extern void TRANSLATE_ERROR4(unsigned char data);
; extern void DEBOUNCE_ERROR4(void);
; 
; extern void DEBOUNCE_ERROR2_2(void);
; extern void DEBOUNCE_ERROR2_3(void);
; extern void DEBOUNCE_ERROR2_4(void);
; 
; extern void PROCESS_GROUP_COMPARE1(void);
; extern void PROCESS_GROUP_COMPARE2(void);
; 
; extern void PROCESS_HD_SD_COMPARE(void);
; 
; // CAN SUBROUTINES
; 
; extern void DATA_SETUP(void);
; 
; //from CAN.c
; 
; extern void CANinit(void);
; extern void CANRX(void);
; extern unsigned char parameter_change, parameter_refresh;
; extern unsigned char parameter_tx_complete;
; extern void CANTX_BUFFER_CHECK(void);
; extern void CAN_FUNCTIONS(void);
; 
; /**************************************************/
; //  SUBROUTINES
; /**************************************************/
; void port_init(void)
; {
	.dbline 181
;  PORTA = 0xBF;		//Altera 0 through 7
	ldi R24,191
	out 0x2,R24
	.dbline 182
;  DDRA  = 0xBF;
	out 0x1,R24
	.dbline 184
; 
;  PORTB = 0xFF; 		
	ldi R24,255
	out 0x5,R24
	.dbline 185
;  DDRB  = 0xFF;
	out 0x4,R24
	.dbline 187
;  
;  PORTC = 0x01;		//Altera 8 through 15
	ldi R24,1
	out 0x8,R24
	.dbline 188
;  DDRC = 0x01;
	out 0x7,R24
	.dbline 190
;  
;  PORTD = 0x01;
	out 0xb,R24
	.dbline 191
;  DDRD  = 0x01;
	out 0xa,R24
	.dbline 193
; 
;  PORTE = 0x02;
	ldi R24,2
	out 0xe,R24
	.dbline 194
;  DDRE  = 0x66;		//bit 1 tx output
	ldi R24,102
	out 0xd,R24
	.dbline 196
; 
;  PORTF = 0x08;
	ldi R24,8
	out 0x11,R24
	.dbline 197
;  DDRF  = 0x0C;
	ldi R24,12
	out 0x10,R24
	.dbline 199
; 
;  PORTG = 0x10;
	ldi R24,16
	out 0x14,R24
	.dbline 200
;  DDRG  = 0x17;
	ldi R24,23
	out 0x13,R24
	.dbline -2
L3:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e watchdog_init _watchdog_init fV
	.even
_watchdog_init::
	.dbline -1
	.dbline 206
; }
; /***********************************************************/
; //Watchdog initialize
; // prescale: 16K 
; void watchdog_init(void)
; {
	.dbline 207
;  WDR(); //this prevents a timout on enabling
	wdr
	.dbline 208
;  WDTCR = 0x08; //WATCHDOG ENABLED - dont forget to issue WDRs
	ldi R24,8
	sts 96,R24
	.dbline -2
L4:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e initialization _initialization fV
	.even
_initialization::
	.dbline -1
	.dbline 213
; }
; /************************************************************/
; //call this routine to initialize all peripherals
; void initialization(void)
; {
	.dbline 215
;  //stop errant interrupts until set up
;  CLI(); //disable all interrupts
	cli
	.dbline 217
;  //XDIV  = 0x00; //xtal divider
;  XMCRA = 0x00; //external memory
	clr R2
	sts 116,R2
	.dbline 218
;  port_init();
	xcall _port_init
	.dbline 219
;  watchdog_init();
	xcall _watchdog_init
	.dbline 220
;  adc_init();
	xcall _adc_init
	.dbline 222
;  
;  MCUCR = 0x00;
	clr R2
	out 0x35,R2
	.dbline 223
;  EICRA = 0x00; //extended ext ints
	sts 105,R2
	.dbline 224
;  EICRB = 0x00; //extended ext ints
	sts 106,R2
	.dbline 225
;  EIMSK = 0x00;
	out 0x1d,R2
	.dbline 226
;  TIMSK1 = 0x00; //timer interrupt sources
	sts 111,R2
	.dbline 227
;  TIMSK2 = 0x00; //timer interrupt sources
	sts 112,R2
	.dbline 228
;  TIMSK3 = 0x00; //timer interrupt sources
	sts 113,R2
	.dbline 230
; // ETIMSK = 0x00; //extended timer interrupt sources
;  SEI(); //re-enable interrupts
	sei
	.dbline 233
;  //all peripherals are now initialized
;  
;  EEPROM_initialization();
	xcall _EEPROM_initialization
	.dbline -2
L5:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e DATA_INITIALIZATION _DATA_INITIALIZATION fV
	.even
_DATA_INITIALIZATION::
	.dbline -1
	.dbline 251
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
	.dbline 252
;  DOLBY1_LED_OFF;
	cbi 0x5,4
	.dbline 253
;  DOLBY2_LED_OFF;
	cbi 0x5,5
	.dbline 254
;  DOLBY3_LED_OFF;
	cbi 0x5,6
	.dbline 255
;  DOLBY4_LED_OFF;
	cbi 0x14,1
	.dbline 256
;  AES1_LED_OFF;
	cbi 0x5,0
	.dbline 257
;  AES2_LED_OFF;
	cbi 0x5,1
	.dbline 258
;  AES3_LED_OFF;
	cbi 0x5,2
	.dbline 259
;  AES4_LED_OFF;
	cbi 0x5,3
	.dbline 260
;  SD_LED_OFF;
	cbi 0xe,2
	.dbline 261
;  HD_LED_OFF;
	cbi 0xe,5
	.dbline 262
;  COM_ACTIVITY_LED_OFF;
	cbi 0x14,0
	.dbline 263
;  ERROR_LED_OFF;
	cbi 0xe,6
	.dbline 264
;  COM_ERROR_LED_OFF;
	cbi 0x5,7
	.dbline -2
L6:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e NO_LOCK_CHIRP _NO_LOCK_CHIRP fV
	.even
_NO_LOCK_CHIRP::
	.dbline -1
	.dbline 368
; }
; /********************************************************
; void MODE_SELECTOR(void)
; {
;  if ((REF1_SWITCH) == 0)
;  	mode = MODE4;
; 	
;  else if ((REF2_SWITCH) == 0)
;  	mode = MODE5;
; 	
;  else{
;  	if (((OUT1_SWITCH) == 0) && ((OUT2_SWITCH) == 0))
;  	   mode = MODE2;
; 	else if (((OUT1_SWITCH) != 0) && ((OUT2_SWITCH) == 0))
;  	   mode = MODE3;
; 	else if (((OUT1_SWITCH) != 0) && ((OUT2_SWITCH) != 0))
;  	   mode = MODE1;
; 	else
; 	   mode = MODE6;
;  	}
; }
; /********************************************************
; void REFRESH_LEDS(void)
; {
;  	if (mode == MODE4){
; 	   REF1_LED_ON;
; 	   REF2_LED_OFF;
; 	   ERROR_LED_OFF;
; 	   }
; 	else if (mode == MODE5){
; 	   REF2_LED_ON;
; 	   REF1_LED_OFF;
; 	   ERROR_LED_OFF;
; 	   }
; 	else if (mode == MODE6){
; 	   ERROR_LED_ON;
; 	   }
; 	else{
; 	   REF1_LED_OFF;
; 	   REF2_LED_OFF;
; 	   ERROR_LED_OFF;
; 	   }
; 	
; 	   
;  	if ((mode == MODE1) || (mode == MODE3) || (mode == MODE4)){
; 	   if ((Astatus & BIT0) == NO_LOCK){
; 	   	  LOCK1_LED_OFF;
; 	   	  NO_LOCK1_LED_ON;
; 		  }
; 	   else{
; 	   	  LOCK1_LED_ON;
; 	   	  NO_LOCK1_LED_OFF;
; 	   	  }
; 	   
; 	   if ((mode == MODE1) || (mode == MODE3)){
; 	   	  if (eq1_active == YES)
; 		  	 EQ1_LED_ON;
; 	   	  else
; 		  	 EQ1_LED_OFF;
; 		  }
; 	   else{
; 	   	   eq1_active = NO;
; 		   EQ1_LED_OFF;
; 		   }
; 	   }
; 	else{
; 	   LOCK1_LED_OFF;
; 	   NO_LOCK1_LED_OFF;
; 	   EQ1_LED_OFF;
; 	   eq1_active = NO;
; 	   }
; 	   
; 	if ((mode == MODE2) || (mode == MODE3) || (mode == MODE5)){
; 	   if ((Astatus & BIT1) == NO_LOCK){
; 	   	  LOCK2_LED_OFF;
; 	   	  NO_LOCK2_LED_ON;
; 	   	  }
; 	   else{
; 	   	  LOCK2_LED_ON;
; 	   	  NO_LOCK2_LED_OFF;
; 	   	  }
; 
; 	   if ((mode == MODE2) || (mode == MODE3)){
; 	   	  if (eq2_active == YES)
; 		  	 EQ2_LED_ON;
; 	   	  else
; 		  	 EQ2_LED_OFF;
; 		  }
; 	   else{
; 	   	   eq2_active = NO;
; 		   EQ2_LED_OFF;
; 		   }
; 	   }
; 	else{
; 	   LOCK2_LED_OFF;
; 	   NO_LOCK2_LED_OFF;
; 	   EQ2_LED_OFF;
; 	   eq2_active = NO;
; 	   }
; 	
; }
; /*****************************************************/
; void NO_LOCK_CHIRP(void)
; {
	.dbline 369
;  if (!no_lock_counter){
	lds R2,_no_lock_counter
	lds R3,_no_lock_counter+1
	tst R2
	brne L8
	tst R3
	brne L8
X0:
	.dbline 369
	.dbline 370
;   	if (audio_leds_on){
	lds R2,_audio_leds_on
	tst R2
	breq L10
X1:
	.dbline 370
	.dbline 371
; 	   audio_leds_on = NO;
	clr R2
	sts _audio_leds_on,R2
	.dbline 372
; 	   no_lock_counter = NO_LOCK_CHIRP_CONSTANT_OFF;
	ldi R24,600
	ldi R25,2
	sts _no_lock_counter+1,R25
	sts _no_lock_counter,R24
	.dbline 373
; 	   }
	xjmp L9
L10:
	.dbline 374
; 	else{
	.dbline 375
; 	   audio_leds_on = YES;
	ldi R24,1
	sts _audio_leds_on,R24
	.dbline 376
; 	   no_lock_counter = NO_LOCK_CHIRP_CONSTANT_ON;
	ldi R24,100
	ldi R25,0
	sts _no_lock_counter+1,R25
	sts _no_lock_counter,R24
	.dbline 377
; 	   }
	.dbline 378
; 	}
	xjmp L9
L8:
	.dbline 380
;  else
;  	no_lock_counter--;
	lds R24,_no_lock_counter
	lds R25,_no_lock_counter+1
	sbiw R24,1
	sts _no_lock_counter+1,R25
	sts _no_lock_counter,R24
L9:
	.dbline -2
L7:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e METADATA_CHIRP _METADATA_CHIRP fV
	.even
_METADATA_CHIRP::
	.dbline -1
	.dbline 384
; }
; /*************************************************************************/
; void METADATA_CHIRP(void)
; {
	.dbline 385
;  if (!metadata_counter){
	lds R2,_metadata_counter
	lds R3,_metadata_counter+1
	tst R2
	brne L13
	tst R3
	brne L13
X2:
	.dbline 385
	.dbline 386
;   	metadata_counter = METADATA_CHIRP_CONSTANT;
	ldi R24,300
	ldi R25,1
	sts _metadata_counter+1,R25
	sts _metadata_counter,R24
	.dbline 387
; 	if (format_alternate == DOLBY_AC3){
	lds R24,_format_alternate
	cpi R24,2
	brne L15
X3:
	.dbline 387
	.dbline 388
; 	   format_alternate = DOLBY_E;
	ldi R24,3
	sts _format_alternate,R24
	.dbline 389
; 	   }
	xjmp L14
L15:
	.dbline 390
; 	else{
	.dbline 391
; 	   format_alternate = DOLBY_AC3;
	ldi R24,2
	sts _format_alternate,R24
	.dbline 392
; 	   }
	.dbline 393
; 	}
	xjmp L14
L13:
	.dbline 395
;  else
;  	metadata_counter--;
	lds R24,_metadata_counter
	lds R25,_metadata_counter+1
	sbiw R24,1
	sts _metadata_counter+1,R25
	sts _metadata_counter,R24
L14:
	.dbline -2
L12:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e REFRESH_LEDS _REFRESH_LEDS fV
;        no1_set -> R16
	.even
_REFRESH_LEDS::
	.dbline -1
	.dbline 399
; }
; /*************************************************************************/
; void REFRESH_LEDS(void)
; {
	.dbline 400
;  unsigned char no1_set = NO;
	clr R16
	.dbline 402
;  
;  DD_located = NO;
	clr R2
	sts _DD_located,R2
	.dbline 403
;  E_located = NO;
	sts _E_located,R2
	.dbline 535
;  /*
;  if (CD){
;  	// check the first group audio status
; 	GR1_LED_OFF;
; 	GR2_LED_OFF;
; 	GR3_LED_OFF;
; 	GR4_LED_OFF;
; 		
; 	switch(group_sel1){
; 			
; 		case GROUP1:
; 			if ((AUDIO1 != NO) || (AUDIO2 != NO))
; 			   GR1_LED_ON;
;         	else{
;  	 	   	   if (audio_leds_on)
; 		   		  GR1_LED_ON;
; 	           else
; 		   		  GR1_LED_OFF;
;                }
; 			break;
; 	 
; 	 	case GROUP2:
; 			if ((AUDIO1 != NO) || (AUDIO2 != NO))
; 			   GR2_LED_ON;
;         	else{
;  	 	   	   if (audio_leds_on)
; 		   		  GR2_LED_ON;
; 	           else
; 		   		  GR2_LED_OFF;
;                }
; 	        
; 			break;
; 	 
; 	    case GROUP3:
; 			if ((AUDIO1 != NO) || (AUDIO2 != NO))
; 			   GR3_LED_ON;
;         	else{
;  	 	   	   if (audio_leds_on)
; 		   		  GR3_LED_ON;
; 	           else
; 		   		  GR3_LED_OFF;
;                }
; 	        
; 			break;
; 	 
; 	 	case GROUP4:
; 			if ((AUDIO1 != NO) || (AUDIO2 != NO))
; 			   GR4_LED_ON;
;         	else{
;  	 	   	   if (audio_leds_on)
; 		   		  GR4_LED_ON;
; 	           else
; 		   		  GR4_LED_OFF;
;                }
; 	        
; 			break;
; 	 
; 	 	default:
; 	   		GR1_LED_OFF;
;        		GR2_LED_OFF;
;        		GR3_LED_OFF;
;        		GR4_LED_OFF;
;        		}
; 		
; 	switch(group_sel2){
; 		case GROUP1:
; 			if ((AUDIO3 != NO) || (AUDIO4 != NO))
; 			   GR1_LED_ON;
;         	else{
;  	 	   	   if (audio_leds_on)
; 		   		  GR1_LED_ON;
; 	           else
; 		   		  GR1_LED_OFF;
;                }
; 	        
; 			break;
; 	 
; 	 	case GROUP2:
; 			if ((AUDIO3 != NO) || (AUDIO4 != NO))
;  			   GR2_LED_ON;
;         	else{
;  	 	   	   if (audio_leds_on)
; 		   		  GR2_LED_ON;
; 	           else
; 		   		  GR2_LED_OFF;
;                }
; 	        
; 			break;
; 	 
; 	    case GROUP3:
; 			if ((AUDIO3 != NO) || (AUDIO4 != NO))
; 			   GR3_LED_ON;
;         	else{
;  	 	   	   if (audio_leds_on)
; 		   		  GR3_LED_ON;
; 	           else
; 		   		  GR3_LED_OFF;
;                }
; 	        
; 			break;
; 	 
; 	 	case GROUP4:
; 			if ((AUDIO3 != NO) || (AUDIO4 != NO))
; 			   GR4_LED_ON;
;         	else{
;  	 	   	   if (audio_leds_on)
; 		   		  GR4_LED_ON;
; 	           else
; 		   		  GR4_LED_OFF;
;                }
; 	        
; 			break;
; 	 
; 	 	default:
; 	   		GR1_LED_OFF;
;        		GR2_LED_OFF;
;        		GR3_LED_OFF;
;        		GR4_LED_OFF;
;        		}
; 		}
; 	 
;  else{
;  	GR1_LED_OFF;
;     GR2_LED_OFF;
;     GR3_LED_OFF;
;     GR4_LED_OFF;
;     }
;  
;  */
;  // if both Dolby AC3 and Dolby E are present than alternate leds to reflect where
;  // the compressed audio is located.
;  if ((aes1_led == DOLBY_AC3) || (aes2_led == DOLBY_AC3) || (aes3_led == DOLBY_AC3) || (aes4_led == DOLBY_AC3))
	lds R24,_aes1_led
	cpi R24,2
	breq L22
X4:
	lds R24,_aes2_led
	cpi R24,2
	breq L22
X5:
	lds R24,_aes3_led
	cpi R24,2
	breq L22
X6:
	lds R24,_aes4_led
	cpi R24,2
	brne L18
X7:
L22:
	.dbline 537
;  	//DD_LED_ON;
; 	DD_located = YES;
	ldi R24,1
	sts _DD_located,R24
	xjmp L19
L18:
	.dbline 540
;  else
; // 	DD_LED_OFF;
; 	NOP();
	nop
L19:
	.dbline 543
; 	
; 
;  if ((aes1_led == DOLBY_E) || (aes2_led == DOLBY_E) || (aes3_led == DOLBY_E) || (aes4_led == DOLBY_E))
	lds R24,_aes1_led
	cpi R24,3
	breq L27
X8:
	lds R24,_aes2_led
	cpi R24,3
	breq L27
X9:
	lds R24,_aes3_led
	cpi R24,3
	breq L27
X10:
	lds R24,_aes4_led
	cpi R24,3
	brne L23
X11:
L27:
	.dbline 545
;  	//E_LED_ON;
; 	E_located = YES;
	ldi R24,1
	sts _E_located,R24
	xjmp L24
L23:
	.dbline 548
;  else
; // 	E_LED_OFF;
; 	NOP();
	nop
L24:
	.dbline 552
; 	
; 
;  // PROCESS AES 1 LED
;  if (AUDIO1 != NO){
	lds R2,_AUDIO1
	tst R2
	brne X62
	xjmp L28
X62:
X12:
	.dbline 552
	.dbline 553
;   if (aes1_led != PCM){
	lds R2,_aes1_led
	tst R2
	breq L30
X13:
	.dbline 553
	.dbline 554
;  	if ((E_located == NO) && (DD_located == NO)){
	lds R2,_E_located
	tst R2
	brne L32
X14:
	lds R2,_DD_located
	tst R2
	brne L32
X15:
	.dbline 554
	.dbline 555
; 	   AES1_LED_ON;
	sbi 0x5,0
	.dbline 556
; 	   DOLBY1_LED_OFF;
	cbi 0x5,4
	.dbline 557
; 	   aes1_lock = LOCK;
	ldi R24,1
	sts _aes1_lock,R24
	.dbline 558
; 	   }
	xjmp L29
L32:
	.dbline 559
; 	else if (aes1_led == DOLBY_AC3){
	lds R24,_aes1_led
	cpi R24,2
	brne L34
X16:
	.dbline 559
	.dbline 560
; 	   	  AES1_LED_ON;
	sbi 0x5,0
	.dbline 561
; 		  aes1_lock = DOLBY_AC3;
	ldi R24,2
	sts _aes1_lock,R24
	.dbline 562
; 		  if (format_alternate == DOLBY_AC3){
	lds R24,_format_alternate
	cpi R24,2
	brne L36
X17:
	.dbline 562
	.dbline 564
; 		  	 //AES1_LED_ON;
; 			 DOLBY1_LED_ON;
	sbi 0x5,4
	.dbline 566
; 			 //DD_LED_ON;
; 			 }
	xjmp L29
L36:
	.dbline 567
; 		  else if (format_alternate == DOLBY_E){
	lds R24,_format_alternate
	cpi R24,3
	brne L29
X18:
	.dbline 567
	.dbline 569
; 		  	 //AES1_LED_OFF;
; 			 DOLBY1_LED_ON;
	sbi 0x5,4
	.dbline 571
; 			 //DD_LED_OFF;
; 			 }
	.dbline 572
; 		  }
	xjmp L29
L34:
	.dbline 573
; 	else if (aes1_led == DOLBY_E){
	lds R24,_aes1_led
	cpi R24,3
	brne L29
X19:
	.dbline 573
	.dbline 574
; 	   	  AES1_LED_ON;
	sbi 0x5,0
	.dbline 575
; 		  aes1_lock = DOLBY_E;
	ldi R24,3
	sts _aes1_lock,R24
	.dbline 577
; 		  //no1_set = YES;
; 		  if (format_alternate == DOLBY_E){
	lds R24,_format_alternate
	cpi R24,3
	brne L42
X20:
	.dbline 577
	.dbline 579
; 		  	 //AES1_LED_ON;
; 			 DOLBY1_LED_ON;
	sbi 0x5,4
	.dbline 581
; 			 //E_LED_ON;
; 			 }
	xjmp L29
L42:
	.dbline 582
; 		  else if (format_alternate == DOLBY_AC3){
	lds R24,_format_alternate
	cpi R24,2
	brne L29
X21:
	.dbline 582
	.dbline 584
; 		  	 //AES1_LED_OFF;
; 			 DOLBY1_LED_ON;
	sbi 0x5,4
	.dbline 586
; 			 //E_LED_OFF;
; 			 }
	.dbline 587
; 		  }
	.dbline 588
; 	 }
	xjmp L29
L30:
	.dbline 589
;   else{
	.dbline 591
;  	//AES1_LED_OFF;
; 	aes1_lock = LOCK;
	ldi R24,1
	sts _aes1_lock,R24
	.dbline 592
; 	AES1_LED_ON;
	sbi 0x5,0
	.dbline 593
; 	DOLBY1_LED_OFF;
	cbi 0x5,4
	.dbline 594
;     }
	.dbline 595
;    }
	xjmp L29
L28:
	.dbline 596
;  else{
	.dbline 597
;   aes1_lock = NO_LOCK;
	clr R2
	sts _aes1_lock,R2
	.dbline 598
;   AES1_LED_OFF;
	cbi 0x5,0
	.dbline 599
;   DOLBY1_LED_OFF;
	cbi 0x5,4
	.dbline 600
;   }
L29:
	.dbline 604
;     
; 	
;  // PROCESS AES 2 LED
;  if (AUDIO2 != NO){
	lds R2,_AUDIO2
	tst R2
	brne X63
	xjmp L46
X63:
X22:
	.dbline 604
	.dbline 605
;   if (aes2_led != PCM){
	lds R2,_aes2_led
	tst R2
	breq L48
X23:
	.dbline 605
	.dbline 606
;  	if ((E_located == NO) && (DD_located == NO)){
	lds R2,_E_located
	tst R2
	brne L50
X24:
	lds R2,_DD_located
	tst R2
	brne L50
X25:
	.dbline 606
	.dbline 607
; 	   aes2_lock = LOCK;
	ldi R24,1
	sts _aes2_lock,R24
	.dbline 608
;   	   AES2_LED_ON;
	sbi 0x5,1
	.dbline 609
; 	   DOLBY2_LED_OFF;
	cbi 0x5,5
	.dbline 610
; 	   }
	xjmp L47
L50:
	.dbline 611
; 	else if (aes2_led == DOLBY_AC3){
	lds R24,_aes2_led
	cpi R24,2
	brne L52
X26:
	.dbline 611
	.dbline 612
; 	   	  aes2_lock = DOLBY_AC3;
	ldi R24,2
	sts _aes2_lock,R24
	.dbline 613
;   		  AES2_LED_ON;
	sbi 0x5,1
	.dbline 615
; 		  //if (no1_set == YES)
; 		  	 if (format_alternate == DOLBY_AC3){
	lds R24,_format_alternate
	cpi R24,2
	brne L54
X27:
	.dbline 615
	.dbline 617
; 		  	 	//AES2_LED_ON;
; 				DOLBY2_LED_ON;
	sbi 0x5,5
	.dbline 619
; 			 	//DD_LED_ON;
; 			 	}
	xjmp L47
L54:
	.dbline 620
; 		     else if (format_alternate == DOLBY_E){
	lds R24,_format_alternate
	cpi R24,3
	brne L47
X28:
	.dbline 620
	.dbline 622
; 		  	 	//AES2_LED_OFF;
; 				DOLBY2_LED_ON;
	sbi 0x5,5
	.dbline 624
; 			 	//DD_LED_OFF;
; 			 	}
	.dbline 625
; 		  	}
	xjmp L47
L52:
	.dbline 626
; 	else if (aes2_led == DOLBY_E){
	lds R24,_aes2_led
	cpi R24,3
	brne L47
X29:
	.dbline 626
	.dbline 627
; 	   	  aes2_lock = DOLBY_E;
	ldi R24,3
	sts _aes2_lock,R24
	.dbline 628
;   		  AES2_LED_ON;
	sbi 0x5,1
	.dbline 630
; 		  //if (no1_set == YES)
; 		  	 if (format_alternate == DOLBY_E){
	lds R24,_format_alternate
	cpi R24,3
	brne L60
X30:
	.dbline 630
	.dbline 632
; 		  	 	//AES2_LED_ON;
; 				DOLBY2_LED_ON;
	sbi 0x5,5
	.dbline 634
; 			 	//E_LED_ON;
; 			 	}
	xjmp L47
L60:
	.dbline 635
; 		     else if (format_alternate == DOLBY_AC3){
	lds R24,_format_alternate
	cpi R24,2
	brne L47
X31:
	.dbline 635
	.dbline 637
; 		  	 	//AES2_LED_OFF;
; 				DOLBY2_LED_ON;
	sbi 0x5,5
	.dbline 639
; 			 	//E_LED_OFF;
; 			 	}
	.dbline 640
; 		  	}
	.dbline 641
; 	}
	xjmp L47
L48:
	.dbline 642
;   else{
	.dbline 644
;  	//AES2_LED_OFF;
; 	aes2_lock = LOCK;
	ldi R24,1
	sts _aes2_lock,R24
	.dbline 645
;   	AES2_LED_ON;
	sbi 0x5,1
	.dbline 646
; 	DOLBY2_LED_OFF;
	cbi 0x5,5
	.dbline 647
;     }
	.dbline 648
;    }
	xjmp L47
L46:
	.dbline 649
;  else{
	.dbline 650
;   aes2_lock = NO_LOCK;
	clr R2
	sts _aes2_lock,R2
	.dbline 651
;   AES2_LED_OFF;
	cbi 0x5,1
	.dbline 652
;   DOLBY2_LED_OFF;
	cbi 0x5,5
	.dbline 653
;   }  
L47:
	.dbline 656
; 	
;   // PROCESS AES 3 LED
;  if (AUDIO3 != NO){
	lds R2,_AUDIO3
	tst R2
	brne X64
	xjmp L64
X64:
X32:
	.dbline 656
	.dbline 657
;   if (aes3_led != PCM){
	lds R2,_aes3_led
	tst R2
	breq L66
X33:
	.dbline 657
	.dbline 658
;  	if ((E_located == NO) && (DD_located == NO)){
	lds R2,_E_located
	tst R2
	brne L68
X34:
	lds R2,_DD_located
	tst R2
	brne L68
X35:
	.dbline 658
	.dbline 659
; 	   aes3_lock = LOCK;
	ldi R24,1
	sts _aes3_lock,R24
	.dbline 660
;   	   AES3_LED_ON;
	sbi 0x5,2
	.dbline 661
; 	   DOLBY3_LED_OFF;
	cbi 0x5,6
	.dbline 662
; 	   }
	xjmp L65
L68:
	.dbline 663
; 	else if (aes3_led == DOLBY_AC3){
	lds R24,_aes3_led
	cpi R24,2
	brne L70
X36:
	.dbline 663
	.dbline 664
; 	   	  aes3_lock = DOLBY_AC3;
	ldi R24,2
	sts _aes3_lock,R24
	.dbline 665
;   		  AES3_LED_ON;
	sbi 0x5,2
	.dbline 667
; 		  //if (no1_set == YES)
; 		  	 if (format_alternate == DOLBY_AC3){
	lds R24,_format_alternate
	cpi R24,2
	brne L72
X37:
	.dbline 667
	.dbline 669
; 		  	 	//AES3_LED_ON;
; 				DOLBY3_LED_ON;
	sbi 0x5,6
	.dbline 671
; 			 	//DD_LED_ON;
; 			 	}
	xjmp L65
L72:
	.dbline 672
; 		     else if (format_alternate == DOLBY_E){
	lds R24,_format_alternate
	cpi R24,3
	brne L65
X38:
	.dbline 672
	.dbline 674
; 		  	 	//AES3_LED_OFF;
; 				DOLBY3_LED_ON;
	sbi 0x5,6
	.dbline 676
; 			 	//DD_LED_OFF;
; 			 	}
	.dbline 677
; 		  	}
	xjmp L65
L70:
	.dbline 678
; 	else if (aes3_led == DOLBY_E){
	lds R24,_aes3_led
	cpi R24,3
	brne L65
X39:
	.dbline 678
	.dbline 679
; 	   	  aes3_lock = DOLBY_E;
	ldi R24,3
	sts _aes3_lock,R24
	.dbline 680
;   		  AES3_LED_ON;
	sbi 0x5,2
	.dbline 682
; 		  //if (no1_set == YES)
; 		  	 if (format_alternate == DOLBY_E){
	lds R24,_format_alternate
	cpi R24,3
	brne L78
X40:
	.dbline 682
	.dbline 684
; 		  	 	//AES3_LED_ON;
; 				DOLBY3_LED_ON;
	sbi 0x5,6
	.dbline 686
; 			 	//E_LED_ON;
; 			 	}
	xjmp L65
L78:
	.dbline 687
; 		     else if (format_alternate == DOLBY_AC3){
	lds R24,_format_alternate
	cpi R24,2
	brne L65
X41:
	.dbline 687
	.dbline 689
; 		  	 	//AES3_LED_OFF;
; 				DOLBY3_LED_ON;
	sbi 0x5,6
	.dbline 691
; 			 	//E_LED_OFF;
; 			 	}
	.dbline 692
; 		  	}
	.dbline 693
; 	}
	xjmp L65
L66:
	.dbline 694
;   else{
	.dbline 696
;  	//AES3_LED_OFF;
; 	aes3_lock = LOCK;
	ldi R24,1
	sts _aes3_lock,R24
	.dbline 697
;   	AES3_LED_ON;
	sbi 0x5,2
	.dbline 698
; 	DOLBY3_LED_OFF;
	cbi 0x5,6
	.dbline 699
;     }
	.dbline 700
;    }
	xjmp L65
L64:
	.dbline 701
;  else{
	.dbline 702
;   aes3_lock = NO_LOCK;
	clr R2
	sts _aes3_lock,R2
	.dbline 703
;   AES3_LED_OFF;
	cbi 0x5,2
	.dbline 704
;   DOLBY3_LED_OFF;
	cbi 0x5,6
	.dbline 705
;   }  
L65:
	.dbline 708
; 	
;  // PROCESS AES 4 LED
;  if (AUDIO4 != NO){
	lds R2,_AUDIO4
	tst R2
	brne X65
	xjmp L82
X65:
X42:
	.dbline 708
	.dbline 709
;   if (aes4_led != PCM){
	lds R2,_aes4_led
	tst R2
	breq L84
X43:
	.dbline 709
	.dbline 710
;  	if ((E_located == NO) && (DD_located == NO)){
	lds R2,_E_located
	tst R2
	brne L86
X44:
	lds R2,_DD_located
	tst R2
	brne L86
X45:
	.dbline 710
	.dbline 711
; 	   aes4_lock = LOCK;
	ldi R24,1
	sts _aes4_lock,R24
	.dbline 712
;   	   AES4_LED_ON;
	sbi 0x5,3
	.dbline 713
; 	   DOLBY4_LED_OFF;
	cbi 0x14,1
	.dbline 714
; 	   }
	xjmp L83
L86:
	.dbline 715
; 	else if (aes4_led == DOLBY_AC3){
	lds R24,_aes4_led
	cpi R24,2
	brne L88
X46:
	.dbline 715
	.dbline 716
; 	   	  aes4_lock = DOLBY_AC3;
	ldi R24,2
	sts _aes4_lock,R24
	.dbline 717
;   		  AES4_LED_ON;
	sbi 0x5,3
	.dbline 719
; 		  //if (no1_set == YES)
; 		  	 if (format_alternate == DOLBY_AC3){
	lds R24,_format_alternate
	cpi R24,2
	brne L90
X47:
	.dbline 719
	.dbline 721
; 		  	 	//AES4_LED_ON;
; 				DOLBY4_LED_ON;
	sbi 0x14,1
	.dbline 723
; 			 	//DD_LED_ON;
; 			 	}
	xjmp L83
L90:
	.dbline 724
; 		     else if (format_alternate == DOLBY_E){
	lds R24,_format_alternate
	cpi R24,3
	brne L83
X48:
	.dbline 724
	.dbline 726
; 		  	 	//AES4_LED_OFF;
; 				DOLBY4_LED_ON;
	sbi 0x14,1
	.dbline 728
; 			 	//DD_LED_OFF;
; 			 	}
	.dbline 729
; 		  	}
	xjmp L83
L88:
	.dbline 730
; 	else if (aes4_led == DOLBY_E){
	lds R24,_aes4_led
	cpi R24,3
	brne L83
X49:
	.dbline 730
	.dbline 731
; 	   	  aes4_lock = DOLBY_E;
	ldi R24,3
	sts _aes4_lock,R24
	.dbline 732
;   		  AES4_LED_ON;
	sbi 0x5,3
	.dbline 734
; 		  //if (no1_set == YES)
; 		  	 if (format_alternate == DOLBY_E){
	lds R24,_format_alternate
	cpi R24,3
	brne L96
X50:
	.dbline 734
	.dbline 736
; 		  	 	//AES4_LED_ON;
; 				DOLBY4_LED_ON;
	sbi 0x14,1
	.dbline 738
; 			 	//E_LED_ON;
; 			 	}
	xjmp L83
L96:
	.dbline 739
; 		     else if (format_alternate == DOLBY_AC3){
	lds R24,_format_alternate
	cpi R24,2
	brne L83
X51:
	.dbline 739
	.dbline 741
; 		  	 	//AES4_LED_OFF;
; 				DOLBY4_LED_ON;
	sbi 0x14,1
	.dbline 743
; 			 	//E_LED_OFF;
; 			 	}
	.dbline 744
; 		  	}
	.dbline 745
; 	}
	xjmp L83
L84:
	.dbline 746
;   else{
	.dbline 748
;  	//AES4_LED_OFF;
; 	aes4_lock = LOCK;
	ldi R24,1
	sts _aes4_lock,R24
	.dbline 749
;   	AES4_LED_ON;
	sbi 0x5,3
	.dbline 750
; 	DOLBY4_LED_OFF;
	cbi 0x14,1
	.dbline 751
;     }
	.dbline 752
;    }
	xjmp L83
L82:
	.dbline 753
;  else{
	.dbline 754
;   aes4_lock = NO_LOCK;
	clr R2
	sts _aes4_lock,R2
	.dbline 755
;   AES4_LED_OFF;
	cbi 0x5,3
	.dbline 756
;   DOLBY4_LED_OFF;
	cbi 0x14,1
	.dbline 757
;   }
L83:
	.dbline 762
;     	
;  
;  // if both Dolby AC3 and Dolby E are present than alternate leds to reflect where
;  // the compressed audio is located.
;  if (!(E_located && DD_located)){
	lds R2,_E_located
	tst R2
	breq L102
X52:
	lds R2,_DD_located
	tst R2
	brne L100
X53:
L102:
	.dbline 762
	.dbline 763
;  	if ((aes1_led == DOLBY_AC3) || (aes2_led == DOLBY_AC3) || (aes3_led == DOLBY_AC3) || (aes4_led == DOLBY_AC3))
	lds R24,_aes1_led
	cpi R24,2
	breq L107
X54:
	lds R24,_aes2_led
	cpi R24,2
	breq L107
X55:
	lds R24,_aes3_led
	cpi R24,2
	breq L107
X56:
	lds R24,_aes4_led
	cpi R24,2
	brne L103
X57:
L107:
	.dbline 765
;  	   //DD_LED_ON;
; 	   NOP();
	nop
	xjmp L104
L103:
	.dbline 768
;     else
;  	   //DD_LED_OFF;
; 	   NOP();
	nop
L104:
	.dbline 770
; 	   
;  	if ((aes1_led == DOLBY_E) || (aes2_led == DOLBY_E) || (aes3_led == DOLBY_E) || (aes4_led == DOLBY_E))
	lds R24,_aes1_led
	cpi R24,3
	breq L112
X58:
	lds R24,_aes2_led
	cpi R24,3
	breq L112
X59:
	lds R24,_aes3_led
	cpi R24,3
	breq L112
X60:
	lds R24,_aes4_led
	cpi R24,3
	brne L108
X61:
L112:
	.dbline 772
;  	   //E_LED_ON;
; 	   NOP();
	nop
	xjmp L109
L108:
	.dbline 775
;  	else
;  	   //E_LED_OFF;
; 	   NOP();
	nop
L109:
	.dbline 776
; 	}
L100:
	.dbline -2
L17:
	.dbline 0 ; func end
	ret
	.dbsym r no1_set 16 c
	.dbend
	.dbfunc e main _main fV
;           data -> R20
	.even
_main::
	sbiw R28,7
	.dbline -1
	.dbline 784
; }
; 
; 
; /****************************************************/
; // MAIN
; /****************************************************/
; void main()
; {
	.dbline 785
;  unsigned char data = 0;
	clr R20
	.dbline 787
;  
;  initialization();
	xcall _initialization
	.dbline 788
;  DATA_INITIALIZATION();
	xcall _DATA_INITIALIZATION
	.dbline 790
;  
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 791
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 792
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 793
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 794
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 796
;  
;  ALTERA_RESET(1000);
	ldi R16,1000
	ldi R17,3
	xcall _ALTERA_RESET
	.dbline 798
;  
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 799
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 800
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 801
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 802
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 804
;  
;  DOLBY_INITIALIZATION();
	xcall _DOLBY_INITIALIZATION
	xjmp L115
L114:
	.dbline 806
;  
;  while (counter != 0){
	.dbline 807
;  	   WDR();
	wdr
	.dbline 808
; 	   AD_CONVERTER_SETUP();
	xcall _AD_CONVERTER_SETUP
	.dbline 809
; 	   slot_address = ADDRESS_TABLE(ad_result);
	lds R16,_ad_result
	lds R17,_ad_result+1
	xcall _ADDRESS_TABLE
	sts _slot_address,R16
	.dbline 811
; 		
; 	   if (slot_address != pslot_address)
	lds R2,_pslot_address
	cp R16,R2
	breq L117
X66:
	.dbline 812
; 		   counter = COUNTER_CONSTANT;
	ldi R24,3
	sts _counter,R24
L117:
	.dbline 813
; 	   pslot_address = slot_address;
	lds R2,_slot_address
	sts _pslot_address,R2
	.dbline 814
; 	   }
L115:
	.dbline 806
	lds R2,_counter
	tst R2
	brne L114
X67:
	.dbline 816
; 	   
;    WDR();
	wdr
	.dbline 821
;    
;    // Write data to ALTERA
;    //ALTERA_write();  // write data to altera
;    // Read data from ALTERA
;    ALTERA_read();	   		 			   		 // read data from altera (6 bytes)
	xcall _ALTERA_read
	.dbline 823
;    
;    wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 824
;    wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 825
;    wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 826
;    wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 827
;    wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 832
;  
;    // Write data to ALTERA
;    //ALTERA_write();  // write data to altera
;    // Read data from ALTERA
;    ALTERA_read();	   		 			   		 // read data from altera (6 bytes)
	xcall _ALTERA_read
	.dbline 834
;    
;    wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 835
;    wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 836
;    wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 837
;    wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 838
;    wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 843
;  
;    // Write data to ALTERA
;    //ALTERA_write();  // write data to altera
;    // Read data from ALTERA
;    ALTERA_read();	   		 			   		 // read data from altera (6 bytes)
	xcall _ALTERA_read
	.dbline 845
;    //	
;    DOLBY_DECODER_STATUS();
	xcall _DOLBY_DECODER_STATUS
	.dbline 847
;    
;    ALTERA13 = MIRROR(ALTERA13);
	lds R16,_ALTERA13
	xcall _MIRROR
	sts _ALTERA13,R16
	.dbline 850
;    //ALTERA13 = INVERT_DATA(ALTERA13);
;    
;    if ((ALTERA13 & BIT6) != 0){ // OFF =1 
	sbrs R16,6
	rjmp L119
X68:
	.dbline 850
	.dbline 851
;  	dip_switch_enabled = YES;
	ldi R24,1
	sts _dip_switch_enabled,R24
	.dbline 852
; 	}
	xjmp L120
L119:
	.dbline 854
;    else
;  	 dip_switch_enabled = NO;
	clr R2
	sts _dip_switch_enabled,R2
L120:
	.dbline 856
; 	 
;    if ((ALTERA13 & BIT7) != 0){
	lds R2,_ALTERA13
	sbrs R2,7
	rjmp L121
X69:
	.dbline 856
	.dbline 857
;  	dashboard_enabled = YES;
	ldi R24,1
	sts _dashboard_enabled,R24
	.dbline 858
; 	}
	xjmp L122
L121:
	.dbline 860
;    else
;   	 dashboard_enabled = NO;
	clr R2
	sts _dashboard_enabled,R2
L122:
	.dbline 863
; 	 
; 
;    if (dip_switch_enabled == NO)
	lds R2,_dip_switch_enabled
	tst R2
	brne L123
X70:
	.dbline 864
;  	RESTORE_INFORMATION_EEPROM();
	xcall _RESTORE_INFORMATION_EEPROM
	xjmp L124
L123:
	.dbline 865
;    else{
	.dbline 866
;     group_sel1 = 0;
	clr R2
	sts _group_sel1,R2
	.dbline 867
; 	group_sel2 = 0;
	sts _group_sel2,R2
	.dbline 868
; 	audio1 = 0;
	sts _audio1,R2
	.dbline 869
; 	audio2 = 0;
	sts _audio2,R2
	.dbline 870
; 	pod31_mode = 0;
	sts _pod31_mode,R2
	.dbline 872
; 	//auto_swap = NO;
; 	auto_swap = YES;
	ldi R24,1
	sts _auto_swap,R24
	.dbline 873
; 	os = 0;
	sts _os,R2
	.dbline 875
; 	//cat_input = 0;
; 	dolby_off_110 = NO;
	sts _dolby_off_110,R2
	.dbline 878
; 	
; 	
; 	if (Dolby_card_installed == YES){
	lds R24,_Dolby_card_installed
	cpi R24,1
	brne L125
X71:
	.dbline 878
	.dbline 879
; 	   data = (ALTERA13 & BIT5);
	lds R20,_ALTERA13
	andi R20,32
	.dbline 880
; 	   if (data == 0)
	brne L127
X72:
	.dbline 881
; 	   	 pod31_mode += 1;
	lds R24,_pod31_mode
	subi R24,255    ; addi 1
	sts _pod31_mode,R24
L127:
	.dbline 883
; 	
; 	   data = (ALTERA13 & BIT4);
	lds R20,_ALTERA13
	andi R20,16
	.dbline 884
; 	   if (data == 0)
	brne L126
X73:
	.dbline 885
; 	   	 pod31_mode += 2;
	lds R24,_pod31_mode
	subi R24,254    ; addi 2
	sts _pod31_mode,R24
	.dbline 886
; 	   }
	xjmp L126
L125:
	.dbline 888
; 	else
; 	   pod31_mode = 0;
	clr R2
	sts _pod31_mode,R2
L126:
	.dbline 902
; 		   
; 			
; /*	// auto swap enable, looks for compressed audio in any channel other input 1
; 	data = (ALTERA13 & BIT3);
; 	if (data != 0)
; 	  auto_swap = YES;
; 	   
; 	// balanced output with discrete dolby outputs otherwise, raw demuxed outputs
; 	data = (ALTERA13 & BIT2);
; 	if (data != 0)
; 	  dolby_off_110 = YES;*/
; 	
; 	// demux 1st group selector
; 	if ((ALTERA13 & BIT1) == 0)
	lds R2,_ALTERA13
	sbrc R2,1
	rjmp L131
X74:
	.dbline 903
; 	  audio1 += 2;
	lds R24,_audio1
	subi R24,254    ; addi 2
	sts _audio1,R24
L131:
	.dbline 904
; 	if ((ALTERA13 & BIT0) == 0)
	lds R2,_ALTERA13
	sbrc R2,0
	rjmp L133
X75:
	.dbline 905
; 	  audio1 += 4;
	lds R24,_audio1
	subi R24,252    ; addi 4
	sts _audio1,R24
L133:
	.dbline 907
; 	
; 	group_sel1 = audio1 >> 1;
	lds R2,_audio1
	lsr R2
	sts _group_sel1,R2
	.dbline 910
; 	  
; 	// demux 2nd group selector
; 	if ((ALTERA13 & BIT3) == 0)
	lds R2,_ALTERA13
	sbrc R2,3
	rjmp L135
X76:
	.dbline 911
; 	  audio2 += 2;
	lds R24,_audio2
	subi R24,254    ; addi 2
	sts _audio2,R24
L135:
	.dbline 912
; 	if ((ALTERA13 & BIT2) == 0)
	lds R2,_ALTERA13
	sbrc R2,2
	rjmp L137
X77:
	.dbline 913
; 	  audio2 += 4;
	lds R24,_audio2
	subi R24,252    ; addi 4
	sts _audio2,R24
L137:
	.dbline 915
; 	
; 	group_sel2 = audio2 >> 1;
	lds R2,_audio2
	lsr R2
	sts _group_sel2,R2
	.dbline 917
; 	
; 	}
L124:
	.dbline 920
; 	    
; 	// Write data to ALTERA
;     ALTERA_write();
	xcall _ALTERA_write
	.dbline 926
; 	
; 	
;    //	
;    //DOLBY_DECODER_STATUS();
;    
;    mod_address = moduleAddress(slot_address);
	lds R24,_slot_address
	subi R24,240    ; addi 16
	sts _mod_address,R24
	.dbline 927
;    CANinit();
	xcall _CANinit
	.dbline 928
;    DATA_SETUP();
	xcall _DATA_SETUP
	xjmp L140
L139:
	.dbline 930
;      
;  while(1){
	.dbline 932
;     
; 	DOLBY_DECODER_STATUS();
	xcall _DOLBY_DECODER_STATUS
	.dbline 934
; 		 
; 	WDR();
	wdr
	.dbline 937
; 	
;  	//read GS1560 status bits  
;  	READ_GS1560_STATUS();
	xcall _READ_GS1560_STATUS
	.dbline 939
; 	//LOCK STATUS 
;  	PROCESS_SDI_LOCK_STATUS();
	xcall _PROCESS_SDI_LOCK_STATUS
	.dbline 941
; 	//Is it SD(1) or HD(0) from GS1560    
;  	PROCESS_HD_SD_CONTROL();
	xcall _PROCESS_HD_SD_CONTROL
	.dbline 944
; 	
; 	// add CD debounce here
; 	TRANSLATE_INPUT(CD);				   	   // read CD
	lds R16,_CD
	xcall _TRANSLATE_INPUT
	.dbline 945
; 	DEBOUNCE_INPUT();					   	   // if the CD is locked for 255 good SDI
	xcall _DEBOUNCE_INPUT
	.dbline 948
; 		 
; 	// Read group from PortA and relay information to ALTERA
; 	PROCESS_AUDIO_INFORMATION();				// translate the audio information for the REST_VECTOR
	xcall _PROCESS_AUDIO_INFORMATION
	.dbline 954
; 	
; //	RESET_VECTOR = 0xFF;
; //	RESET_VECTOR1 = 0xFF;
; 			 		 
; 	// Write data to ALTERA
; 	ALTERA_write();  // write data to altera
	xcall _ALTERA_write
	.dbline 956
; 	// Read data from ALTERA
; 	ALTERA_read();	   		 			   		 // read data from altera (6 bytes)
	xcall _ALTERA_read
	.dbline 958
; 	// Process Dip Switches from ALTERA
; 	PROCESS_DIP_SWITCHES();  				    // read the rear panel dip switches
	xcall _PROCESS_DIP_SWITCHES
	.dbline 960
; 	// Process Audio format form ALTERA
; 	PROCESS_AUDIO_FORMAT();		 	   			// read the SMPTE337M data
	xcall _PROCESS_AUDIO_FORMAT
	.dbline 962
; 		 	
; 	WDR();
	wdr
	.dbline 967
; 			 
; 	/**********************************************************/
; 	//FOR PROCESSING THE FIRST GROUP OF AUDIO
; 	//OR altera1,7 and altera2,7 for audio1 led
; 	AUDIO1 = Audio1_Detect(ALTERA1, ALTERA2, sd_hd);   // READ ALTERA1,7 OR ALTERA2,7 pin
	lds R2,_sd_hd
	std y+0,R2
	lds R18,_ALTERA2
	lds R16,_ALTERA1
	xcall _Audio1_Detect
	mov R10,R16
	sts _AUDIO1,R10
	.dbline 968
; 	PROCESS_AUDIO1_DETECT();		   	   		 // process the audio1 information
	xcall _PROCESS_AUDIO1_DETECT
	.dbline 971
; 	 
; 	//OR altera3,7 and altera4,7 for audio2 led
; 	AUDIO2 = Audio2_Detect(ALTERA3, ALTERA4, sd_hd);	 // READ ALTERA3,7 OR ALTERA4,7 pin
	lds R2,_sd_hd
	std y+0,R2
	lds R18,_ALTERA4
	lds R16,_ALTERA3
	xcall _Audio2_Detect
	mov R10,R16
	sts _AUDIO2,R10
	.dbline 972
; 	PROCESS_AUDIO2_DETECT();		   	   		 // process the audio2 information
	xcall _PROCESS_AUDIO2_DETECT
	.dbline 974
; 	
; 	WDR();
	wdr
	.dbline 977
; 	 		
; 	// ALTERA Error Checking
; 	ERROR2 = ALIGNMENT_CHECK(ALTERA6);			   // check if data from altera is aligned
	lds R16,_ALTERA6
	xcall _ALIGNMENT_CHECK
	mov R10,R16
	sts _ERROR2,R10
	.dbline 978
; 	TRANSLATE_ERROR2(ERROR2);				   	   // read ERROR2
	xcall _TRANSLATE_ERROR2
	.dbline 979
; 	DEBOUNCE_ERROR2();					   	   	   // if the ERROR2 is ALIGNED for 255 good DATA
	xcall _DEBOUNCE_ERROR2
	.dbline 980
; 	PROCESS_ALIGNMENT_CHECK();					   // if ERROR2 occurs than re-configure
	xcall _PROCESS_ALIGNMENT_CHECK
	.dbline 982
; 	 
; 	ERROR_CHECK3 = COMPARE_AUDIO1_AUDIO2();	   // check if audio1 and audio2 count are similar
	xcall _COMPARE_AUDIO1_AUDIO2
	mov R10,R16
	sts _ERROR_CHECK3,R10
	.dbline 983
; 	TRANSLATE_ERROR3(ERROR_CHECK3);			   // read ERROR3
	xcall _TRANSLATE_ERROR3
	.dbline 984
; 	DEBOUNCE_ERROR3();					   	   	   // if the ERROR3 is DIFFERENCE IS GOOD for 255 good DATA
	xcall _DEBOUNCE_ERROR3
	.dbline 985
; 	PROCESS_SAMPLE12_COMPARE();				   // if ERROR3 occurs than adjust RESET_VECTOR
	xcall _PROCESS_SAMPLE12_COMPARE
	.dbline 987
; 		 
; 	ERROR_CHECK4 = COMPARE_AUDIO3_AUDIO4();	   // check if audio3 and audio4 count are similar
	xcall _COMPARE_AUDIO3_AUDIO4
	mov R10,R16
	sts _ERROR_CHECK4,R10
	.dbline 988
; 	TRANSLATE_ERROR4(ERROR_CHECK4);			   // read ERROR4
	xcall _TRANSLATE_ERROR4
	.dbline 989
; 	DEBOUNCE_ERROR4();					   	   	   // if the ERROR4 is DIFFERENCE IS GOOD for 255 good DATA
	xcall _DEBOUNCE_ERROR4
	.dbline 990
; 	PROCESS_SAMPLE34_COMPARE();				   // if ERROR4 occurs than adjust RESET_VECTOR
	xcall _PROCESS_SAMPLE34_COMPARE
	.dbline 992
; 	
; 	WDR();
	wdr
	.dbline 997
; 	
; 	/**********************************************************/
; 	//FOR PROCESSING THE SECOND GROUP OF AUDIO
; 	//OR altera1,7 and altera2,7 for audio3 led
; 	AUDIO3 = Audio3_Detect(ALTERA7, ALTERA8, sd_hd);   // READ ALTERA1,7 OR ALTERA2,7 pin
	lds R2,_sd_hd
	std y+0,R2
	lds R18,_ALTERA8
	lds R16,_ALTERA7
	xcall _Audio3_Detect
	mov R10,R16
	sts _AUDIO3,R10
	.dbline 998
; 	PROCESS_AUDIO3_DETECT();		   	   		   // process the audio1 information
	xcall _PROCESS_AUDIO3_DETECT
	.dbline 1001
; 	 
; 	//OR altera3,7 and altera4,7 for audio4 led
; 	AUDIO4 = Audio4_Detect(ALTERA9, ALTERA10, sd_hd);	 // READ ALTERA3,7 OR ALTERA4,7 pin
	lds R2,_sd_hd
	std y+0,R2
	lds R18,_ALTERA10
	lds R16,_ALTERA9
	xcall _Audio4_Detect
	mov R10,R16
	sts _AUDIO4,R10
	.dbline 1002
; 	PROCESS_AUDIO4_DETECT();		   	   		   // process the audio2 information
	xcall _PROCESS_AUDIO4_DETECT
	.dbline 1004
; 	
; 	WDR();
	wdr
	.dbline 1006
; 	
; 	ERROR_CHECK2_3 = COMPARE_AUDIO5_AUDIO6();	   // check if audio1 and audio2 count are similar
	xcall _COMPARE_AUDIO5_AUDIO6
	mov R10,R16
	sts _ERROR_CHECK2_3,R10
	.dbline 1007
; 	TRANSLATE_ERROR2_3(ERROR_CHECK2_3);			   // read ERROR3
	xcall _TRANSLATE_ERROR2_3
	.dbline 1008
; 	DEBOUNCE_ERROR2_3();					   	   	   // if the ERROR3 is DIFFERENCE IS GOOD for 255 good DATA
	xcall _DEBOUNCE_ERROR2_3
	.dbline 1009
; 	PROCESS_SAMPLE56_COMPARE();				   // if ERROR3 occurs than adjust RESET_VECTOR
	xcall _PROCESS_SAMPLE56_COMPARE
	.dbline 1011
; 		 
; 	ERROR_CHECK2_4 = COMPARE_AUDIO7_AUDIO8();	   // check if audio3 and audio4 count are similar
	xcall _COMPARE_AUDIO7_AUDIO8
	mov R10,R16
	sts _ERROR_CHECK2_4,R10
	.dbline 1012
; 	TRANSLATE_ERROR2_4(ERROR_CHECK2_4);			   // read ERROR4
	xcall _TRANSLATE_ERROR2_4
	.dbline 1013
; 	DEBOUNCE_ERROR2_4();					   	   	   // if the ERROR4 is DIFFERENCE IS GOOD for 255 good DATA
	xcall _DEBOUNCE_ERROR2_4
	.dbline 1014
; 	PROCESS_SAMPLE78_COMPARE();				   // if ERROR4 occurs than adjust RESET_VECTOR
	xcall _PROCESS_SAMPLE78_COMPARE
	.dbline 1016
; 	
; 	PROCESS_GROUP_COMPARE1();					   // check if group select has changed
	xcall _PROCESS_GROUP_COMPARE1
	.dbline 1018
; 	
; 	PROCESS_HD_SD_COMPARE();					   // check if HD or SD has changed
	xcall _PROCESS_HD_SD_COMPARE
	.dbline 1020
; 	
; 	RESET_VECTOR = TRANSLATE_RESET_VECTOR(ERROR3, ERROR4, ERROR2_3, ERROR2_4, ERROR5, ERROR6); // bring error information to the RESET_VECTOR
	lds R2,_ERROR6
	std y+6,R2
	lds R2,_ERROR5
	std y+4,R2
	lds R2,_ERROR2_4
	std y+2,R2
	lds R2,_ERROR2_3
	std y+0,R2
	lds R18,_ERROR4
	lds R16,_ERROR3
	xcall _TRANSLATE_RESET_VECTOR
	mov R10,R16
	sts _RESET_VECTOR,R10
	.dbline 1054
; 	//RESET_VECTOR = TRANSLATE_RESET_VECTOR(ERROR3, ERROR4, ERROR5, ERROR6); // bring error information to the RESET_VECTOR
; 	//PORTC = PROCESS_RESET_VECTOR(PORTC, RESET_MASK); // send AES RESET VECTOR INFORMATION
; 	
; 	/**********************************************************
; 	//FOR PROCESSING THE SECOND GROUP OF AUDIO
; 	//OR altera1,7 and altera2,7 for audio3 led
; 	AUDIO3 = Audio3_Detect(ALTERA7, ALTERA8, sd_hd);   // READ ALTERA1,7 OR ALTERA2,7 pin
; 	PROCESS_AUDIO3_DETECT();		   	   		   // process the audio1 information
; 	 
; 	//OR altera3,7 and altera4,7 for audio4 led
; 	AUDIO4 = Audio4_Detect(ALTERA9, ALTERA10, sd_hd);	 // READ ALTERA3,7 OR ALTERA4,7 pin
; 	PROCESS_AUDIO4_DETECT();		   	   		   // process the audio2 information
; 	
; 	WDR();
; 	 		
; 	// ALTERA Error Checking
; 	ERROR2_1 = ALIGNMENT_CHECK(ALTERA12);			   // check if data from altera is aligned
; 	TRANSLATE_ERROR2_2(ERROR2_1);				   	   // read ERROR2
; 	DEBOUNCE_ERROR2_2();					   	   	   // if the ERROR2 is ALIGNED for 255 good DATA
; 	PROCESS_ALIGNMENT_CHECK2();					   // if ERROR2 occurs than re-configure
; 	 
; 	
; 	ERROR_CHECK2_3 = COMPARE_AUDIO5_AUDIO6();	   // check if audio1 and audio2 count are similar
; 	TRANSLATE_ERROR2_3(ERROR_CHECK2_3);			   // read ERROR3
; 	DEBOUNCE_ERROR2_3();					   	   	   // if the ERROR3 is DIFFERENCE IS GOOD for 255 good DATA
; 	PROCESS_SAMPLE56_COMPARE();				   // if ERROR3 occurs than adjust RESET_VECTOR
; 		 
; 	ERROR_CHECK2_4 = COMPARE_AUDIO7_AUDIO8();	   // check if audio3 and audio4 count are similar
; 	TRANSLATE_ERROR2_4(ERROR_CHECK2_4);			   // read ERROR4
; 	DEBOUNCE_ERROR2_4();					   	   	   // if the ERROR4 is DIFFERENCE IS GOOD for 255 good DATA
; 	PROCESS_SAMPLE78_COMPARE();				   // if ERROR4 occurs than adjust RESET_VECTOR
; 	*/
; 	
; 	PROCESS_GROUP_COMPARE2();					   // check if group select has changed
	xcall _PROCESS_GROUP_COMPARE2
	.dbline 1056
; 	
; 	PROCESS_HD_SD_COMPARE();					   // check if HD or SD has changed
	xcall _PROCESS_HD_SD_COMPARE
	.dbline 1058
; 
; 	RESET_VECTOR1 = TRANSLATE_RESET_VECTOR1(ERROR2_3, ERROR2_3, ERROR2_3, ERROR2_3, ERROR2_5, ERROR2_6); // bring error information to the RESET_VECTOR
	lds R2,_ERROR2_6
	std y+6,R2
	lds R2,_ERROR2_5
	std y+4,R2
	lds R10,_ERROR2_3
	std y+2,R10
	std y+0,R10
	mov R18,R10
	mov R16,R10
	xcall _TRANSLATE_RESET_VECTOR1
	mov R10,R16
	sts _RESET_VECTOR1,R10
	.dbline 1063
; 	
; 	/*************************************************************/
; 	
; 	// UPDATE THE LEDS ON THE FRONT DISPLAY
; 	NO_LOCK_CHIRP();						       // for chirping audio leds for no lock
	xcall _NO_LOCK_CHIRP
	.dbline 1064
; 	METADATA_CHIRP();							   // for chirping metadata leds for E and DD
	xcall _METADATA_CHIRP
	.dbline 1065
; 	REFRESH_LEDS();							       // refresh the front panel leds
	xcall _REFRESH_LEDS
	.dbline 1070
; 	
; 	//SPI_translation();							   //this routine translates the data for the SPI
; 	//Metadata_translation();						   //this routine translates the metadata
;     
; 	WDR();
	wdr
	.dbline 1072
; 	
; 	CAN_FUNCTIONS();
	xcall _CAN_FUNCTIONS
	.dbline 1074
; 	
; 	if (save_settings){
	lds R2,_save_settings
	tst R2
	breq L142
X78:
	.dbline 1074
	.dbline 1075
;    	   save_settings = NO;
	clr R2
	sts _save_settings,R2
	.dbline 1076
;    	   SAVE_INFORMATION_EEPROM();
	xcall _SAVE_INFORMATION_EEPROM
	.dbline 1077
;    	   }
L142:
	.dbline 1078
; 	}
L140:
	.dbline 930
	xjmp L139
X79:
	.dbline -2
L113:
	.dbline 0 ; func end
	adiw R28,7
	ret
	.dbsym r data 20 c
	.dbend
; }
; 
