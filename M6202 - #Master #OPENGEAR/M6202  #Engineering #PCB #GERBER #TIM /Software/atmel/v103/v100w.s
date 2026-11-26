	.module v100w.c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6202\Software\atmel\v103\v100w.c
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6202\Software\atmel\v103\v100w.c
_no_lock_counter::
	.blkb 2
	.area idata
	.word 600
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6202\Software\atmel\v103\v100w.c
	.dbsym e no_lock_counter _no_lock_counter i
_audio_leds_on::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6202\Software\atmel\v103\v100w.c
	.dbsym e audio_leds_on _audio_leds_on c
_metadata_counter::
	.blkb 2
	.area idata
	.word 300
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6202\Software\atmel\v103\v100w.c
	.dbsym e metadata_counter _metadata_counter i
_format_alternate::
	.blkb 1
	.area idata
	.byte 2
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6202\Software\atmel\v103\v100w.c
	.dbsym e format_alternate _format_alternate c
_mod_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6202\Software\atmel\v103\v100w.c
	.dbsym e mod_address _mod_address c
_slot_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6202\Software\atmel\v103\v100w.c
	.dbsym e slot_address _slot_address c
_pslot_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6202\Software\atmel\v103\v100w.c
	.dbsym e pslot_address _pslot_address c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6202\Software\atmel\v103\v100w.c
	.dbfunc e port_init _port_init fV
	.even
_port_init::
	.dbline -1
	.dbline 186
; //ICC-AVR V7 
; // Target : AT90CAN128 VIA ATMEGA128 WIZARD
; // Crystal: 8.0000Mhz
; // PRODUCT: OPEN GEAR (M6202A)
; // DATE: APRIL 1, 2008
; // VERSION: V101
; 
; // Modified so the COM ERROR LED nevers turns on.
; 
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
; #include "CAN.h"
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
; //extern void CANRX(void);
; extern unsigned char parameter_change, parameter_refresh;
; extern unsigned char parameter_tx_complete;
; extern void CANTX_BUFFER_CHECK(void);
; extern void CAN_FUNCTIONS(void);
; 
; void CANinit_temp(void);
; 
; /**************************************************/
; //  SUBROUTINES
; /**************************************************/
; void port_init(void)
; {
	.dbline 187
;  PORTA = 0xBF;		//Altera 0 through 7
	ldi R24,191
	out 0x2,R24
	.dbline 188
;  DDRA  = 0xBF;
	out 0x1,R24
	.dbline 190
; 
;  PORTB = 0xFF; 		
	ldi R24,255
	out 0x5,R24
	.dbline 191
;  DDRB  = 0xFF;
	out 0x4,R24
	.dbline 193
;  
;  PORTC = 0x01;		//Altera 8 through 15
	ldi R24,1
	out 0x8,R24
	.dbline 194
;  DDRC = 0x01;
	out 0x7,R24
	.dbline 196
;  
;  PORTD = 0x01;
	out 0xb,R24
	.dbline 197
;  DDRD  = 0x01;
	out 0xa,R24
	.dbline 199
; 
;  PORTE = 0x02;
	ldi R24,2
	out 0xe,R24
	.dbline 200
;  DDRE  = 0x66;		//bit 1 tx output
	ldi R24,102
	out 0xd,R24
	.dbline 202
; 
;  PORTF = 0x08;
	ldi R24,8
	out 0x11,R24
	.dbline 203
;  DDRF  = 0x0C;
	ldi R24,12
	out 0x10,R24
	.dbline 205
; 
;  PORTG = 0x10;
	ldi R24,16
	out 0x14,R24
	.dbline 206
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
	.dbline 212
; }
; /***********************************************************/
; //Watchdog initialize
; // prescale: 16K 
; void watchdog_init(void)
; {
	.dbline 213
;  WDR(); //this prevents a timout on enabling
	wdr
	.dbline 214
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
	.dbline 219
; }
; /************************************************************/
; //call this routine to initialize all peripherals
; void initialization(void)
; {
	.dbline 221
;  //stop errant interrupts until set up
;  CLI(); //disable all interrupts
	cli
	.dbline 223
;  //XDIV  = 0x00; //xtal divider
;  XMCRA = 0x00; //external memory
	clr R2
	sts 116,R2
	.dbline 224
;  port_init();
	xcall _port_init
	.dbline 225
;  watchdog_init();
	xcall _watchdog_init
	.dbline 226
;  adc_init();
	xcall _adc_init
	.dbline 228
;  
;  MCUCR = 0x00;
	clr R2
	out 0x35,R2
	.dbline 229
;  EICRA = 0x00; //extended ext ints
	sts 105,R2
	.dbline 230
;  EICRB = 0x00; //extended ext ints
	sts 106,R2
	.dbline 231
;  EIMSK = 0x00;
	out 0x1d,R2
	.dbline 232
;  TIMSK1 = 0x00; //timer interrupt sources
	sts 111,R2
	.dbline 233
;  TIMSK2 = 0x00; //timer interrupt sources
	sts 112,R2
	.dbline 234
;  TIMSK3 = 0x00; //timer interrupt sources
	sts 113,R2
	.dbline 236
; // ETIMSK = 0x00; //extended timer interrupt sources
;  SEI(); //re-enable interrupts
	sei
	.dbline 239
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
	.dbline 257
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
	.dbline 258
;  DOLBY1_LED_OFF;
	cbi 0x5,4
	.dbline 259
;  DOLBY2_LED_OFF;
	cbi 0x5,5
	.dbline 260
;  DOLBY3_LED_OFF;
	cbi 0x5,6
	.dbline 261
;  DOLBY4_LED_OFF;
	cbi 0x14,1
	.dbline 262
;  AES1_LED_OFF;
	cbi 0x5,0
	.dbline 263
;  AES2_LED_OFF;
	cbi 0x5,1
	.dbline 264
;  AES3_LED_OFF;
	cbi 0x5,2
	.dbline 265
;  AES4_LED_OFF;
	cbi 0x5,3
	.dbline 266
;  SD_LED_OFF;
	cbi 0xe,2
	.dbline 267
;  HD_LED_OFF;
	cbi 0xe,5
	.dbline 268
;  COM_ACTIVITY_LED_OFF;
	cbi 0x14,0
	.dbline 269
;  ERROR_LED_OFF;
	cbi 0xe,6
	.dbline 270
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
	.dbline 374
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
	.dbline 375
;  if (!no_lock_counter){
	lds R2,_no_lock_counter
	lds R3,_no_lock_counter+1
	tst R2
	brne L8
	tst R3
	brne L8
X0:
	.dbline 375
	.dbline 376
;   	if (audio_leds_on){
	lds R2,_audio_leds_on
	tst R2
	breq L10
X1:
	.dbline 376
	.dbline 377
; 	   audio_leds_on = NO;
	clr R2
	sts _audio_leds_on,R2
	.dbline 378
; 	   no_lock_counter = NO_LOCK_CHIRP_CONSTANT_OFF;
	ldi R24,600
	ldi R25,2
	sts _no_lock_counter+1,R25
	sts _no_lock_counter,R24
	.dbline 379
; 	   }
	xjmp L9
L10:
	.dbline 380
; 	else{
	.dbline 381
; 	   audio_leds_on = YES;
	ldi R24,1
	sts _audio_leds_on,R24
	.dbline 382
; 	   no_lock_counter = NO_LOCK_CHIRP_CONSTANT_ON;
	ldi R24,100
	ldi R25,0
	sts _no_lock_counter+1,R25
	sts _no_lock_counter,R24
	.dbline 383
; 	   }
	.dbline 384
; 	}
	xjmp L9
L8:
	.dbline 386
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
	.dbline 390
; }
; /*************************************************************************/
; void METADATA_CHIRP(void)
; {
	.dbline 391
;  if (!metadata_counter){
	lds R2,_metadata_counter
	lds R3,_metadata_counter+1
	tst R2
	brne L13
	tst R3
	brne L13
X2:
	.dbline 391
	.dbline 392
;   	metadata_counter = METADATA_CHIRP_CONSTANT;
	ldi R24,300
	ldi R25,1
	sts _metadata_counter+1,R25
	sts _metadata_counter,R24
	.dbline 393
; 	if (format_alternate == DOLBY_AC3){
	lds R24,_format_alternate
	cpi R24,2
	brne L15
X3:
	.dbline 393
	.dbline 394
; 	   format_alternate = DOLBY_E;
	ldi R24,3
	sts _format_alternate,R24
	.dbline 395
; 	   }
	xjmp L14
L15:
	.dbline 396
; 	else{
	.dbline 397
; 	   format_alternate = DOLBY_AC3;
	ldi R24,2
	sts _format_alternate,R24
	.dbline 398
; 	   }
	.dbline 399
; 	}
	xjmp L14
L13:
	.dbline 401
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
	.dbline 405
; }
; /*************************************************************************/
; void REFRESH_LEDS(void)
; {
	.dbline 406
;  unsigned char no1_set = NO;
	clr R16
	.dbline 408
;  
;  DD_located = NO;
	clr R2
	sts _DD_located,R2
	.dbline 409
;  E_located = NO;
	sts _E_located,R2
	.dbline 541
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
	.dbline 543
;  	//DD_LED_ON;
; 	DD_located = YES;
	ldi R24,1
	sts _DD_located,R24
	xjmp L19
L18:
	.dbline 546
;  else
; // 	DD_LED_OFF;
; 	NOP();
	nop
L19:
	.dbline 549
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
	.dbline 551
;  	//E_LED_ON;
; 	E_located = YES;
	ldi R24,1
	sts _E_located,R24
	xjmp L24
L23:
	.dbline 554
;  else
; // 	E_LED_OFF;
; 	NOP();
	nop
L24:
	.dbline 558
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
	.dbline 558
	.dbline 559
;   if (aes1_led != PCM){
	lds R2,_aes1_led
	tst R2
	breq L30
X13:
	.dbline 559
	.dbline 560
;  	if ((E_located == NO) && (DD_located == NO)){
	lds R2,_E_located
	tst R2
	brne L32
X14:
	lds R2,_DD_located
	tst R2
	brne L32
X15:
	.dbline 560
	.dbline 561
; 	   AES1_LED_ON;
	sbi 0x5,0
	.dbline 562
; 	   DOLBY1_LED_OFF;
	cbi 0x5,4
	.dbline 563
; 	   aes1_lock = LOCK;
	ldi R24,1
	sts _aes1_lock,R24
	.dbline 564
; 	   }
	xjmp L29
L32:
	.dbline 565
; 	else if (aes1_led == DOLBY_AC3){
	lds R24,_aes1_led
	cpi R24,2
	brne L34
X16:
	.dbline 565
	.dbline 566
; 	   	  AES1_LED_ON;
	sbi 0x5,0
	.dbline 567
; 		  aes1_lock = DOLBY_AC3;
	ldi R24,2
	sts _aes1_lock,R24
	.dbline 568
; 		  if (format_alternate == DOLBY_AC3){
	lds R24,_format_alternate
	cpi R24,2
	brne L36
X17:
	.dbline 568
	.dbline 570
; 		  	 //AES1_LED_ON;
; 			 DOLBY1_LED_ON;
	sbi 0x5,4
	.dbline 572
; 			 //DD_LED_ON;
; 			 }
	xjmp L29
L36:
	.dbline 573
; 		  else if (format_alternate == DOLBY_E){
	lds R24,_format_alternate
	cpi R24,3
	brne L29
X18:
	.dbline 573
	.dbline 575
; 		  	 //AES1_LED_OFF;
; 			 DOLBY1_LED_ON;
	sbi 0x5,4
	.dbline 577
; 			 //DD_LED_OFF;
; 			 }
	.dbline 578
; 		  }
	xjmp L29
L34:
	.dbline 579
; 	else if (aes1_led == DOLBY_E){
	lds R24,_aes1_led
	cpi R24,3
	brne L29
X19:
	.dbline 579
	.dbline 580
; 	   	  AES1_LED_ON;
	sbi 0x5,0
	.dbline 581
; 		  aes1_lock = DOLBY_E;
	ldi R24,3
	sts _aes1_lock,R24
	.dbline 583
; 		  //no1_set = YES;
; 		  if (format_alternate == DOLBY_E){
	lds R24,_format_alternate
	cpi R24,3
	brne L42
X20:
	.dbline 583
	.dbline 585
; 		  	 //AES1_LED_ON;
; 			 DOLBY1_LED_ON;
	sbi 0x5,4
	.dbline 587
; 			 //E_LED_ON;
; 			 }
	xjmp L29
L42:
	.dbline 588
; 		  else if (format_alternate == DOLBY_AC3){
	lds R24,_format_alternate
	cpi R24,2
	brne L29
X21:
	.dbline 588
	.dbline 590
; 		  	 //AES1_LED_OFF;
; 			 DOLBY1_LED_ON;
	sbi 0x5,4
	.dbline 592
; 			 //E_LED_OFF;
; 			 }
	.dbline 593
; 		  }
	.dbline 594
; 	 }
	xjmp L29
L30:
	.dbline 595
;   else{
	.dbline 597
;  	//AES1_LED_OFF;
; 	aes1_lock = LOCK;
	ldi R24,1
	sts _aes1_lock,R24
	.dbline 598
; 	AES1_LED_ON;
	sbi 0x5,0
	.dbline 599
; 	DOLBY1_LED_OFF;
	cbi 0x5,4
	.dbline 600
;     }
	.dbline 601
;    }
	xjmp L29
L28:
	.dbline 602
;  else{
	.dbline 603
;   aes1_lock = NO_LOCK;
	clr R2
	sts _aes1_lock,R2
	.dbline 604
;   AES1_LED_OFF;
	cbi 0x5,0
	.dbline 605
;   DOLBY1_LED_OFF;
	cbi 0x5,4
	.dbline 606
;   }
L29:
	.dbline 610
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
	.dbline 610
	.dbline 611
;   if (aes2_led != PCM){
	lds R2,_aes2_led
	tst R2
	breq L48
X23:
	.dbline 611
	.dbline 612
;  	if ((E_located == NO) && (DD_located == NO)){
	lds R2,_E_located
	tst R2
	brne L50
X24:
	lds R2,_DD_located
	tst R2
	brne L50
X25:
	.dbline 612
	.dbline 613
; 	   aes2_lock = LOCK;
	ldi R24,1
	sts _aes2_lock,R24
	.dbline 614
;   	   AES2_LED_ON;
	sbi 0x5,1
	.dbline 615
; 	   DOLBY2_LED_OFF;
	cbi 0x5,5
	.dbline 616
; 	   }
	xjmp L47
L50:
	.dbline 617
; 	else if (aes2_led == DOLBY_AC3){
	lds R24,_aes2_led
	cpi R24,2
	brne L52
X26:
	.dbline 617
	.dbline 618
; 	   	  aes2_lock = DOLBY_AC3;
	ldi R24,2
	sts _aes2_lock,R24
	.dbline 619
;   		  AES2_LED_ON;
	sbi 0x5,1
	.dbline 621
; 		  //if (no1_set == YES)
; 		  	 if (format_alternate == DOLBY_AC3){
	lds R24,_format_alternate
	cpi R24,2
	brne L54
X27:
	.dbline 621
	.dbline 623
; 		  	 	//AES2_LED_ON;
; 				DOLBY2_LED_ON;
	sbi 0x5,5
	.dbline 625
; 			 	//DD_LED_ON;
; 			 	}
	xjmp L47
L54:
	.dbline 626
; 		     else if (format_alternate == DOLBY_E){
	lds R24,_format_alternate
	cpi R24,3
	brne L47
X28:
	.dbline 626
	.dbline 628
; 		  	 	//AES2_LED_OFF;
; 				DOLBY2_LED_ON;
	sbi 0x5,5
	.dbline 630
; 			 	//DD_LED_OFF;
; 			 	}
	.dbline 631
; 		  	}
	xjmp L47
L52:
	.dbline 632
; 	else if (aes2_led == DOLBY_E){
	lds R24,_aes2_led
	cpi R24,3
	brne L47
X29:
	.dbline 632
	.dbline 633
; 	   	  aes2_lock = DOLBY_E;
	ldi R24,3
	sts _aes2_lock,R24
	.dbline 634
;   		  AES2_LED_ON;
	sbi 0x5,1
	.dbline 636
; 		  //if (no1_set == YES)
; 		  	 if (format_alternate == DOLBY_E){
	lds R24,_format_alternate
	cpi R24,3
	brne L60
X30:
	.dbline 636
	.dbline 638
; 		  	 	//AES2_LED_ON;
; 				DOLBY2_LED_ON;
	sbi 0x5,5
	.dbline 640
; 			 	//E_LED_ON;
; 			 	}
	xjmp L47
L60:
	.dbline 641
; 		     else if (format_alternate == DOLBY_AC3){
	lds R24,_format_alternate
	cpi R24,2
	brne L47
X31:
	.dbline 641
	.dbline 643
; 		  	 	//AES2_LED_OFF;
; 				DOLBY2_LED_ON;
	sbi 0x5,5
	.dbline 645
; 			 	//E_LED_OFF;
; 			 	}
	.dbline 646
; 		  	}
	.dbline 647
; 	}
	xjmp L47
L48:
	.dbline 648
;   else{
	.dbline 650
;  	//AES2_LED_OFF;
; 	aes2_lock = LOCK;
	ldi R24,1
	sts _aes2_lock,R24
	.dbline 651
;   	AES2_LED_ON;
	sbi 0x5,1
	.dbline 652
; 	DOLBY2_LED_OFF;
	cbi 0x5,5
	.dbline 653
;     }
	.dbline 654
;    }
	xjmp L47
L46:
	.dbline 655
;  else{
	.dbline 656
;   aes2_lock = NO_LOCK;
	clr R2
	sts _aes2_lock,R2
	.dbline 657
;   AES2_LED_OFF;
	cbi 0x5,1
	.dbline 658
;   DOLBY2_LED_OFF;
	cbi 0x5,5
	.dbline 659
;   }  
L47:
	.dbline 662
; 	
;   // PROCESS AES 3 LED
;  if (AUDIO3 != NO){
	lds R2,_AUDIO3
	tst R2
	brne X64
	xjmp L64
X64:
X32:
	.dbline 662
	.dbline 663
;   if (aes3_led != PCM){
	lds R2,_aes3_led
	tst R2
	breq L66
X33:
	.dbline 663
	.dbline 664
;  	if ((E_located == NO) && (DD_located == NO)){
	lds R2,_E_located
	tst R2
	brne L68
X34:
	lds R2,_DD_located
	tst R2
	brne L68
X35:
	.dbline 664
	.dbline 665
; 	   aes3_lock = LOCK;
	ldi R24,1
	sts _aes3_lock,R24
	.dbline 666
;   	   AES3_LED_ON;
	sbi 0x5,2
	.dbline 667
; 	   DOLBY3_LED_OFF;
	cbi 0x5,6
	.dbline 668
; 	   }
	xjmp L65
L68:
	.dbline 669
; 	else if (aes3_led == DOLBY_AC3){
	lds R24,_aes3_led
	cpi R24,2
	brne L70
X36:
	.dbline 669
	.dbline 670
; 	   	  aes3_lock = DOLBY_AC3;
	ldi R24,2
	sts _aes3_lock,R24
	.dbline 671
;   		  AES3_LED_ON;
	sbi 0x5,2
	.dbline 673
; 		  //if (no1_set == YES)
; 		  	 if (format_alternate == DOLBY_AC3){
	lds R24,_format_alternate
	cpi R24,2
	brne L72
X37:
	.dbline 673
	.dbline 675
; 		  	 	//AES3_LED_ON;
; 				DOLBY3_LED_ON;
	sbi 0x5,6
	.dbline 677
; 			 	//DD_LED_ON;
; 			 	}
	xjmp L65
L72:
	.dbline 678
; 		     else if (format_alternate == DOLBY_E){
	lds R24,_format_alternate
	cpi R24,3
	brne L65
X38:
	.dbline 678
	.dbline 680
; 		  	 	//AES3_LED_OFF;
; 				DOLBY3_LED_ON;
	sbi 0x5,6
	.dbline 682
; 			 	//DD_LED_OFF;
; 			 	}
	.dbline 683
; 		  	}
	xjmp L65
L70:
	.dbline 684
; 	else if (aes3_led == DOLBY_E){
	lds R24,_aes3_led
	cpi R24,3
	brne L65
X39:
	.dbline 684
	.dbline 685
; 	   	  aes3_lock = DOLBY_E;
	ldi R24,3
	sts _aes3_lock,R24
	.dbline 686
;   		  AES3_LED_ON;
	sbi 0x5,2
	.dbline 688
; 		  //if (no1_set == YES)
; 		  	 if (format_alternate == DOLBY_E){
	lds R24,_format_alternate
	cpi R24,3
	brne L78
X40:
	.dbline 688
	.dbline 690
; 		  	 	//AES3_LED_ON;
; 				DOLBY3_LED_ON;
	sbi 0x5,6
	.dbline 692
; 			 	//E_LED_ON;
; 			 	}
	xjmp L65
L78:
	.dbline 693
; 		     else if (format_alternate == DOLBY_AC3){
	lds R24,_format_alternate
	cpi R24,2
	brne L65
X41:
	.dbline 693
	.dbline 695
; 		  	 	//AES3_LED_OFF;
; 				DOLBY3_LED_ON;
	sbi 0x5,6
	.dbline 697
; 			 	//E_LED_OFF;
; 			 	}
	.dbline 698
; 		  	}
	.dbline 699
; 	}
	xjmp L65
L66:
	.dbline 700
;   else{
	.dbline 702
;  	//AES3_LED_OFF;
; 	aes3_lock = LOCK;
	ldi R24,1
	sts _aes3_lock,R24
	.dbline 703
;   	AES3_LED_ON;
	sbi 0x5,2
	.dbline 704
; 	DOLBY3_LED_OFF;
	cbi 0x5,6
	.dbline 705
;     }
	.dbline 706
;    }
	xjmp L65
L64:
	.dbline 707
;  else{
	.dbline 708
;   aes3_lock = NO_LOCK;
	clr R2
	sts _aes3_lock,R2
	.dbline 709
;   AES3_LED_OFF;
	cbi 0x5,2
	.dbline 710
;   DOLBY3_LED_OFF;
	cbi 0x5,6
	.dbline 711
;   }  
L65:
	.dbline 714
; 	
;  // PROCESS AES 4 LED
;  if (AUDIO4 != NO){
	lds R2,_AUDIO4
	tst R2
	brne X65
	xjmp L82
X65:
X42:
	.dbline 714
	.dbline 715
;   if (aes4_led != PCM){
	lds R2,_aes4_led
	tst R2
	breq L84
X43:
	.dbline 715
	.dbline 716
;  	if ((E_located == NO) && (DD_located == NO)){
	lds R2,_E_located
	tst R2
	brne L86
X44:
	lds R2,_DD_located
	tst R2
	brne L86
X45:
	.dbline 716
	.dbline 717
; 	   aes4_lock = LOCK;
	ldi R24,1
	sts _aes4_lock,R24
	.dbline 718
;   	   AES4_LED_ON;
	sbi 0x5,3
	.dbline 719
; 	   DOLBY4_LED_OFF;
	cbi 0x14,1
	.dbline 720
; 	   }
	xjmp L83
L86:
	.dbline 721
; 	else if (aes4_led == DOLBY_AC3){
	lds R24,_aes4_led
	cpi R24,2
	brne L88
X46:
	.dbline 721
	.dbline 722
; 	   	  aes4_lock = DOLBY_AC3;
	ldi R24,2
	sts _aes4_lock,R24
	.dbline 723
;   		  AES4_LED_ON;
	sbi 0x5,3
	.dbline 725
; 		  //if (no1_set == YES)
; 		  	 if (format_alternate == DOLBY_AC3){
	lds R24,_format_alternate
	cpi R24,2
	brne L90
X47:
	.dbline 725
	.dbline 727
; 		  	 	//AES4_LED_ON;
; 				DOLBY4_LED_ON;
	sbi 0x14,1
	.dbline 729
; 			 	//DD_LED_ON;
; 			 	}
	xjmp L83
L90:
	.dbline 730
; 		     else if (format_alternate == DOLBY_E){
	lds R24,_format_alternate
	cpi R24,3
	brne L83
X48:
	.dbline 730
	.dbline 732
; 		  	 	//AES4_LED_OFF;
; 				DOLBY4_LED_ON;
	sbi 0x14,1
	.dbline 734
; 			 	//DD_LED_OFF;
; 			 	}
	.dbline 735
; 		  	}
	xjmp L83
L88:
	.dbline 736
; 	else if (aes4_led == DOLBY_E){
	lds R24,_aes4_led
	cpi R24,3
	brne L83
X49:
	.dbline 736
	.dbline 737
; 	   	  aes4_lock = DOLBY_E;
	ldi R24,3
	sts _aes4_lock,R24
	.dbline 738
;   		  AES4_LED_ON;
	sbi 0x5,3
	.dbline 740
; 		  //if (no1_set == YES)
; 		  	 if (format_alternate == DOLBY_E){
	lds R24,_format_alternate
	cpi R24,3
	brne L96
X50:
	.dbline 740
	.dbline 742
; 		  	 	//AES4_LED_ON;
; 				DOLBY4_LED_ON;
	sbi 0x14,1
	.dbline 744
; 			 	//E_LED_ON;
; 			 	}
	xjmp L83
L96:
	.dbline 745
; 		     else if (format_alternate == DOLBY_AC3){
	lds R24,_format_alternate
	cpi R24,2
	brne L83
X51:
	.dbline 745
	.dbline 747
; 		  	 	//AES4_LED_OFF;
; 				DOLBY4_LED_ON;
	sbi 0x14,1
	.dbline 749
; 			 	//E_LED_OFF;
; 			 	}
	.dbline 750
; 		  	}
	.dbline 751
; 	}
	xjmp L83
L84:
	.dbline 752
;   else{
	.dbline 754
;  	//AES4_LED_OFF;
; 	aes4_lock = LOCK;
	ldi R24,1
	sts _aes4_lock,R24
	.dbline 755
;   	AES4_LED_ON;
	sbi 0x5,3
	.dbline 756
; 	DOLBY4_LED_OFF;
	cbi 0x14,1
	.dbline 757
;     }
	.dbline 758
;    }
	xjmp L83
L82:
	.dbline 759
;  else{
	.dbline 760
;   aes4_lock = NO_LOCK;
	clr R2
	sts _aes4_lock,R2
	.dbline 761
;   AES4_LED_OFF;
	cbi 0x5,3
	.dbline 762
;   DOLBY4_LED_OFF;
	cbi 0x14,1
	.dbline 763
;   }
L83:
	.dbline 768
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
	.dbline 768
	.dbline 769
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
	.dbline 771
;  	   //DD_LED_ON;
; 	   NOP();
	nop
	xjmp L104
L103:
	.dbline 774
;     else
;  	   //DD_LED_OFF;
; 	   NOP();
	nop
L104:
	.dbline 776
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
	.dbline 778
;  	   //E_LED_ON;
; 	   NOP();
	nop
	xjmp L109
L108:
	.dbline 781
;  	else
;  	   //E_LED_OFF;
; 	   NOP();
	nop
L109:
	.dbline 782
; 	}
L100:
	.dbline -2
L17:
	.dbline 0 ; func end
	ret
	.dbsym r no1_set 16 c
	.dbend
	.dbfunc e CANinit_temp _CANinit_temp fV
;           temp -> <dead>
	.even
_CANinit_temp::
	.dbline -1
	.dbline 786
; }
; /******************************************************/
; void CANinit_temp(void)
; {
	.dbline 790
;  unsigned char temp;
;  
;  // CAN Time Stamp Registers
;  CANSTMH = 0x00;
	clr R2
	sts 249,R2
	.dbline 791
;  CANSTML = 0x00;
	sts 248,R2
	.dbline 793
;  // CAN Highest Priority MOb Register
;  CANHPMOB = 0x00;
	sts 236,R2
	.dbline 796
;  // CAN General Control Register
;  //CANGCON = 0x0A;  // LISTENING MODE
;  CANGCON = 0x02;  // NON-LISTENING MODE
	ldi R24,2
	sts 216,R24
	.dbline 798
;  // CAN General Status Register
;  CANGSTA = 0x04;
	ldi R24,4
	sts 217,R24
	.dbline 800
;  // CAN General Interrupt Table
;  CANGIT = 0x00;	//pg 253
	sts 218,R2
	.dbline 804
;  // CAN General Interrupt Enable Register
;  //CANGIE = 0xA0; 	//pg 253
;  //CANGIE = 0xA0 | BIT3;
;  CANGIE = BIT7 | BIT6 | BIT5 | BIT3 | BIT2 | BIT1;
	ldi R24,238
	sts 219,R24
	.dbline 807
;  //CANGIE = BIT7 | BIT6 | BIT5 | BIT3;
;  // CAN bitrate = 1 Mbps for a 8.000 MHz clock
;  CANBT1 = 0x00;
	sts 226,R2
	.dbline 808
;  CANBT2 = 0x04;
	ldi R24,4
	sts 227,R24
	.dbline 810
;  //CANBT3 = 0x13;
;  CANBT3 = 0x12;
	ldi R24,18
	sts 228,R24
	.dbline 812
;  
;  STANDBY_MODE();
	xcall _STANDBY_MODE
	.dbline -2
L113:
	.dbline 0 ; func end
	ret
	.dbsym l temp 1 c
	.dbend
	.dbfunc e main _main fV
;           data -> R10
;  ad_result_low -> R14,R15
; ad_result_high -> R12,R13
;  ad_result_sum -> y+7
;        samples -> R10,R11
	.even
_main::
	sbiw R28,11
	.dbline -1
	.dbline 819
; }
; 
; /****************************************************/
; // MAIN
; /****************************************************/
; void main()
; {
	.dbline 820
;  unsigned char data = 0;
	.dbline 821
;  long ad_result_sum = 0;
	ldi R20,0
	ldi R21,0
	ldi R22,0
	ldi R23,0
	std y+7,R20
	std y+8,R21
	std y+9,R22
	std y+10,R23
	.dbline 822
;  int samples=0, ad_result_high = 0, ad_result_low = 1023;
	clr R10
	clr R11
	.dbline 822
	clr R12
	clr R13
	.dbline 822
	ldi R24,1023
	ldi R25,3
	movw R14,R24
	.dbline 824
; 
;  initialization();
	xcall _initialization
	.dbline 825
;  DATA_INITIALIZATION();
	xcall _DATA_INITIALIZATION
	.dbline 826
;  CANinit_temp();
	xcall _CANinit_temp
	.dbline 828
;  
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 829
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 830
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 831
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 832
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 834
;  
;  wait(63000);
	ldi R20,24
	ldi R21,246
	ldi R22,0
	ldi R23,0
	movw R16,R20
	xcall _wait
	.dbline 835
;  wait(63000);
	ldi R20,24
	ldi R21,246
	ldi R22,0
	ldi R23,0
	movw R16,R20
	xcall _wait
	.dbline 836
;  wait(63000);
	ldi R20,24
	ldi R21,246
	ldi R22,0
	ldi R23,0
	movw R16,R20
	xcall _wait
	.dbline 837
;  wait(63000);
	ldi R20,24
	ldi R21,246
	ldi R22,0
	ldi R23,0
	movw R16,R20
	xcall _wait
	xjmp L116
L115:
	.dbline 839
;  
;  while (samples <= (COUNTER_CONSTANT-1)){
	.dbline 840
;   	   WDR();
	wdr
	.dbline 841
; 	   AD_CONVERTER_SETUP();
	xcall _AD_CONVERTER_SETUP
	.dbline 842
; 	   if (ad_flag == WAIT){
	lds R2,_ad_flag
	tst R2
	brne L118
X66:
	.dbline 842
	.dbline 843
; 	   	  ad_result_sum = ad_result_sum + ad_result;
	lds R2,_ad_result
	lds R3,_ad_result+1
	clr R4
	clr R5
	ldd R6,y+7
	ldd R7,y+8
	ldd R8,y+9
	ldd R9,y+10
	add R6,R2
	adc R7,R3
	adc R8,R4
	adc R9,R5
	std y+7,R6
	std y+8,R7
	std y+9,R8
	std y+10,R9
	.dbline 844
; 	   	  samples++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 845
; 	   	  if (ad_result > ad_result_high)
	cp R12,R2
	cpc R13,R3
	brsh L120
X67:
	.dbline 846
; 	   	  	 ad_result_high = ad_result;
	movw R12,R2
L120:
	.dbline 847
; 	   	  if (ad_result < ad_result_low)
	lds R2,_ad_result
	lds R3,_ad_result+1
	cp R2,R14
	cpc R3,R15
	brsh L122
X68:
	.dbline 848
; 	   	  	 ad_result_low = ad_result;
	movw R14,R2
L122:
	.dbline 849
; 		  }
L118:
	.dbline 850
; 	   }
L116:
	.dbline 839
	ldi R24,2
	ldi R25,0
	cp R24,R10
	cpc R25,R11
	brge L115
X69:
	.dbline 852
;  
;    ad_result = ad_result_sum / samples;
	movw R2,R10
	clr R4
	sbrc R3,7
	com R4
	clr R5
	sbrc R4,7
	com R5
	ldd R16,y+7
	ldd R17,y+8
	ldd R18,y+9
	ldd R19,y+10
	st -y,R5
	st -y,R4
	st -y,R3
	st -y,R2
	xcall div32s
	sts _ad_result+1,R17
	sts _ad_result,R16
	.dbline 853
;    slot_address = ADDRESS_TABLE(ad_result);
	xcall _ADDRESS_TABLE
	sts _slot_address,R16
	.dbline 854
;    mod_address = moduleAddress(slot_address);
	mov R24,R16
	subi R24,240    ; addi 16
	sts _mod_address,R24
	.dbline 856
;  
;  wait(63000);
	ldi R20,24
	ldi R21,246
	ldi R22,0
	ldi R23,0
	movw R16,R20
	xcall _wait
	.dbline 857
;  wait(63000);
	ldi R20,24
	ldi R21,246
	ldi R22,0
	ldi R23,0
	movw R16,R20
	xcall _wait
	.dbline 858
;  wait(63000);
	ldi R20,24
	ldi R21,246
	ldi R22,0
	ldi R23,0
	movw R16,R20
	xcall _wait
	.dbline 859
;  wait(63000);
	ldi R20,24
	ldi R21,246
	ldi R22,0
	ldi R23,0
	movw R16,R20
	xcall _wait
	.dbline 861
;  
;  ad_result_sum = 0;
	ldi R20,0
	ldi R21,0
	ldi R22,0
	ldi R23,0
	std y+7,R20
	std y+8,R21
	std y+9,R22
	std y+10,R23
	.dbline 862
;  samples=0; ad_result_high = 0; ad_result_low = 1023;
	clr R10
	clr R11
	.dbline 862
	clr R12
	clr R13
	.dbline 862
	ldi R24,1023
	ldi R25,3
	movw R14,R24
	xjmp L125
L124:
	.dbline 864
; 
;  while (samples <= (COUNTER_CONSTANT-1)){
	.dbline 865
;   	   WDR();
	wdr
	.dbline 866
; 	   AD_CONVERTER_SETUP();
	xcall _AD_CONVERTER_SETUP
	.dbline 867
; 	   if (ad_flag == WAIT){
	lds R2,_ad_flag
	tst R2
	brne L127
X70:
	.dbline 867
	.dbline 868
; 	   	  ad_result_sum = ad_result_sum + ad_result;
	lds R2,_ad_result
	lds R3,_ad_result+1
	clr R4
	clr R5
	ldd R6,y+7
	ldd R7,y+8
	ldd R8,y+9
	ldd R9,y+10
	add R6,R2
	adc R7,R3
	adc R8,R4
	adc R9,R5
	std y+7,R6
	std y+8,R7
	std y+9,R8
	std y+10,R9
	.dbline 869
; 	   	  samples++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 870
; 	   	  if (ad_result > ad_result_high)
	cp R12,R2
	cpc R13,R3
	brsh L129
X71:
	.dbline 871
; 	   	  	 ad_result_high = ad_result;
	movw R12,R2
L129:
	.dbline 872
; 	   	  if (ad_result < ad_result_low)
	lds R2,_ad_result
	lds R3,_ad_result+1
	cp R2,R14
	cpc R3,R15
	brsh L131
X72:
	.dbline 873
; 	   	  	 ad_result_low = ad_result;
	movw R14,R2
L131:
	.dbline 874
; 		  }
L127:
	.dbline 875
; 	   }
L125:
	.dbline 864
	ldi R24,2
	ldi R25,0
	cp R24,R10
	cpc R25,R11
	brge L124
X73:
	.dbline 877
;  
;    ad_result = ad_result_sum / samples;
	movw R2,R10
	clr R4
	sbrc R3,7
	com R4
	clr R5
	sbrc R4,7
	com R5
	ldd R16,y+7
	ldd R17,y+8
	ldd R18,y+9
	ldd R19,y+10
	st -y,R5
	st -y,R4
	st -y,R3
	st -y,R2
	xcall div32s
	sts _ad_result+1,R17
	sts _ad_result,R16
	.dbline 878
;    slot_address = ADDRESS_TABLE(ad_result);
	xcall _ADDRESS_TABLE
	sts _slot_address,R16
	.dbline 879
;    mod_address = moduleAddress(slot_address);
	mov R24,R16
	subi R24,240    ; addi 16
	sts _mod_address,R24
	.dbline 881
;  
;  ALTERA_RESET(1000);
	ldi R16,1000
	ldi R17,3
	xcall _ALTERA_RESET
	.dbline 883
;  
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 884
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 885
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 886
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 887
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 889
;  
;  DOLBY_INITIALIZATION();
	xcall _DOLBY_INITIALIZATION
	.dbline 901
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
; 	   */
;    WDR();
	wdr
	.dbline 904
;    
;    // Write data to ALTERA
;    ALTERA_write();  // write data to altera
	xcall _ALTERA_write
	.dbline 906
;    // Read data from ALTERA
;    ALTERA_read();	   		 			   		 // read data from altera (6 bytes)
	xcall _ALTERA_read
	.dbline 908
;    
;    wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 909
;    wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 910
;    wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 911
;    wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 912
;    wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 914
;  
;    wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 915
;    wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 916
;    wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 917
;    wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 918
;    wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 921
;  
;    // Write data to ALTERA
;    ALTERA_write();  // write data to altera
	xcall _ALTERA_write
	.dbline 923
;    // Read data from ALTERA
;    ALTERA_read();	   		 			   		 // read data from altera (6 bytes)
	xcall _ALTERA_read
	.dbline 925
;    
;    wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 926
;    wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 927
;    wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 928
;    wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 929
;    wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 931
;  
;    wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 932
;    wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 933
;    wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 934
;    wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 935
;    wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 938
;  
;    // Write data to ALTERA
;    ALTERA_write();  // write data to altera
	xcall _ALTERA_write
	.dbline 940
;    // Read data from ALTERA
;    ALTERA_read();	   		 			   		 // read data from altera (6 bytes)
	xcall _ALTERA_read
	xjmp L134
L133:
	.dbline 943
;    //	
;    
;    while(ALTERA6 != 0xA8){
	.dbline 944
;    		wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 945
;    		wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 946
;    		wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 947
;    		wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 948
;    		wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 950
;  
;    		wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 951
;    		wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 952
;    		wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 953
;    		wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 954
;    		wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 957
;  
;    		// Write data to ALTERA
;    		ALTERA_write();  // write data to altera
	xcall _ALTERA_write
	.dbline 959
;    		// Read data from ALTERA
;    		ALTERA_read();	   		 			   		 // read data from altera (6 bytes)
	xcall _ALTERA_read
	.dbline 960
;    		}
L134:
	.dbline 943
	lds R24,_ALTERA6
	cpi R24,168
	brne L133
X74:
	.dbline 962
; 		
;    DOLBY_DECODER_STATUS();
	xcall _DOLBY_DECODER_STATUS
	.dbline 964
;    
;    ALTERA13 = MIRROR(ALTERA13);
	lds R16,_ALTERA13
	xcall _MIRROR
	mov R10,R16
	sts _ALTERA13,R10
	.dbline 970
;    //ALTERA13 = INVERT_DATA(ALTERA13);
;    
; //   dip_switch_enabled = YES;
; //   dashboard_enabled = YES;
;    
;   if ((ALTERA13 & BIT6) != 0){ // OFF =1 
	sbrs R16,6
	rjmp L136
X75:
	.dbline 970
	.dbline 971
;  	dip_switch_enabled = YES;
	ldi R24,1
	sts _dip_switch_enabled,R24
	.dbline 972
; 	}
	xjmp L137
L136:
	.dbline 974
;    else
;  	 dip_switch_enabled = NO;
	clr R2
	sts _dip_switch_enabled,R2
L137:
	.dbline 976
; 	 
;    if ((ALTERA13 & BIT7) != 0){
	lds R2,_ALTERA13
	sbrs R2,7
	rjmp L138
X76:
	.dbline 976
	.dbline 977
;  	dashboard_enabled = YES;
	ldi R24,1
	sts _dashboard_enabled,R24
	.dbline 978
; 	}
	xjmp L139
L138:
	.dbline 980
;    else
;   	 dashboard_enabled = NO;
	clr R2
	sts _dashboard_enabled,R2
L139:
	.dbline 983
; 	 
; 
;    if (dip_switch_enabled == NO){
	lds R2,_dip_switch_enabled
	tst R2
	brne L140
X77:
	.dbline 983
	.dbline 984
;  	RESTORE_INFORMATION_EEPROM();
	xcall _RESTORE_INFORMATION_EEPROM
	.dbline 985
; 	audio1 = group_sel1 << 1;
	lds R2,_group_sel1
	lsl R2
	sts _audio1,R2
	.dbline 986
; 	audio2 = group_sel2 << 1;
	lds R2,_group_sel2
	lsl R2
	sts _audio2,R2
	.dbline 987
; 	}
	xjmp L141
L140:
	.dbline 988
;    else{
	.dbline 989
;     group_sel1 = 0;
	clr R2
	sts _group_sel1,R2
	.dbline 990
; 	group_sel2 = 0;
	sts _group_sel2,R2
	.dbline 991
; 	audio1 = 0;
	sts _audio1,R2
	.dbline 992
; 	audio2 = 0;
	sts _audio2,R2
	.dbline 993
; 	pod31_mode = 0;
	sts _pod31_mode,R2
	.dbline 995
; 	//auto_swap = NO;
; 	auto_swap = YES;
	ldi R24,1
	sts _auto_swap,R24
	.dbline 996
; 	os = 0;
	sts _os,R2
	.dbline 998
; 	//cat_input = 0;
; 	dolby_off_110 = NO;
	sts _dolby_off_110,R2
	.dbline 1011
; 	
; 	
; /*	if (Dolby_card_installed == YES){
; 	   data = (ALTERA13 & BIT5);
; 	   if (data == 0)
; 	   	 pod31_mode += 1;
; 	
; 	   data = (ALTERA13 & BIT4);
; 	   if (data == 0)
; 	   	 pod31_mode += 2;
; 	   }
; 	else*/
; 	   pod31_mode = 0;
	sts _pod31_mode,R2
	.dbline 1025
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
	rjmp L142
X78:
	.dbline 1026
; 	  audio1 += 2;
	lds R24,_audio1
	subi R24,254    ; addi 2
	sts _audio1,R24
L142:
	.dbline 1027
; 	if ((ALTERA13 & BIT0) == 0)
	lds R2,_ALTERA13
	sbrc R2,0
	rjmp L144
X79:
	.dbline 1028
; 	  audio1 += 4;
	lds R24,_audio1
	subi R24,252    ; addi 4
	sts _audio1,R24
L144:
	.dbline 1030
; 	
; 	group_sel1 = audio1 >> 1;
	lds R2,_audio1
	lsr R2
	sts _group_sel1,R2
	.dbline 1034
; 	
; 	  
; 	// demux 2nd group selector
; 	if ((ALTERA13 & BIT3) == 0)
	lds R2,_ALTERA13
	sbrc R2,3
	rjmp L146
X80:
	.dbline 1035
; 	  audio2 += 2;
	lds R24,_audio2
	subi R24,254    ; addi 2
	sts _audio2,R24
L146:
	.dbline 1036
; 	if ((ALTERA13 & BIT2) == 0)
	lds R2,_ALTERA13
	sbrc R2,2
	rjmp L148
X81:
	.dbline 1037
; 	  audio2 += 4;
	lds R24,_audio2
	subi R24,252    ; addi 4
	sts _audio2,R24
L148:
	.dbline 1039
; 	
; 	group_sel2 = audio2 >> 1;
	lds R2,_audio2
	lsr R2
	sts _group_sel2,R2
	.dbline 1042
; 	
; 	
; 	}
L141:
	.dbline 1045
; 	    
; 	// Write data to ALTERA
;     ALTERA_write();
	xcall _ALTERA_write
	.dbline 1052
; 	
; 	
;    //	
;    //DOLBY_DECODER_STATUS();
;    
;    //mod_address = moduleAddress(slot_address);
;    DATA_SETUP();
	xcall _DATA_SETUP
	.dbline 1053
;    CANinit();
	xcall _CANinit
	xjmp L151
L150:
	.dbline 1055
;      
;  while(1){
	.dbline 1057
;     
; 	DOLBY_DECODER_STATUS();
	xcall _DOLBY_DECODER_STATUS
	.dbline 1059
; 		 
; 	WDR();
	wdr
	.dbline 1062
; 	
;  	//read GS1560 status bits  
;  	READ_GS1560_STATUS();
	xcall _READ_GS1560_STATUS
	.dbline 1064
; 	//LOCK STATUS 
;  	PROCESS_SDI_LOCK_STATUS();
	xcall _PROCESS_SDI_LOCK_STATUS
	.dbline 1066
; 	//Is it SD(1) or HD(0) from GS1560    
;  	PROCESS_HD_SD_CONTROL();
	xcall _PROCESS_HD_SD_CONTROL
	.dbline 1069
; 	
; 	// add CD debounce here
; 	TRANSLATE_INPUT(CD);				   	   // read CD
	lds R16,_CD
	xcall _TRANSLATE_INPUT
	.dbline 1070
; 	DEBOUNCE_INPUT();					   	   // if the CD is locked for 255 good SDI
	xcall _DEBOUNCE_INPUT
	.dbline 1073
; 		 
; 	// Read group from PortA and relay information to ALTERA
; 	PROCESS_AUDIO_INFORMATION();				// translate the audio information for the REST_VECTOR
	xcall _PROCESS_AUDIO_INFORMATION
	.dbline 1079
; 	
; //	RESET_VECTOR = 0xFF;
; //	RESET_VECTOR1 = 0xFF;
; 			 		 
; 	// Write data to ALTERA
; 	ALTERA_write();  // write data to altera
	xcall _ALTERA_write
	.dbline 1081
; 	// Read data from ALTERA
; 	ALTERA_read();	   		 			   		 // read data from altera (6 bytes)
	xcall _ALTERA_read
	.dbline 1083
; 	// Process Dip Switches from ALTERA
; 	PROCESS_DIP_SWITCHES();  				    // read the rear panel dip switches
	xcall _PROCESS_DIP_SWITCHES
	.dbline 1085
; 	// Process Audio format form ALTERA
; 	PROCESS_AUDIO_FORMAT();		 	   			// read the SMPTE337M data
	xcall _PROCESS_AUDIO_FORMAT
	.dbline 1087
; 		 	
; 	WDR();
	wdr
	.dbline 1092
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
	.dbline 1093
; 	PROCESS_AUDIO1_DETECT();		   	   		 // process the audio1 information
	xcall _PROCESS_AUDIO1_DETECT
	.dbline 1096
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
	.dbline 1097
; 	PROCESS_AUDIO2_DETECT();		   	   		 // process the audio2 information
	xcall _PROCESS_AUDIO2_DETECT
	.dbline 1099
; 	
; 	WDR();
	wdr
	.dbline 1102
; 	 		
; 	// ALTERA Error Checking
; 	ERROR2 = ALIGNMENT_CHECK(ALTERA6);			   // check if data from altera is aligned
	lds R16,_ALTERA6
	xcall _ALIGNMENT_CHECK
	mov R10,R16
	sts _ERROR2,R10
	.dbline 1103
; 	TRANSLATE_ERROR2(ERROR2);				   	   // read ERROR2
	xcall _TRANSLATE_ERROR2
	.dbline 1104
; 	DEBOUNCE_ERROR2();					   	   	   // if the ERROR2 is ALIGNED for 255 good DATA
	xcall _DEBOUNCE_ERROR2
	.dbline 1105
; 	PROCESS_ALIGNMENT_CHECK();					   // if ERROR2 occurs than re-configure
	xcall _PROCESS_ALIGNMENT_CHECK
	.dbline 1107
; 	 
; 	ERROR_CHECK3 = COMPARE_AUDIO1_AUDIO2();	   // check if audio1 and audio2 count are similar
	xcall _COMPARE_AUDIO1_AUDIO2
	mov R10,R16
	sts _ERROR_CHECK3,R10
	.dbline 1108
; 	TRANSLATE_ERROR3(ERROR_CHECK3);			   // read ERROR3
	xcall _TRANSLATE_ERROR3
	.dbline 1109
; 	DEBOUNCE_ERROR3();					   	   	   // if the ERROR3 is DIFFERENCE IS GOOD for 255 good DATA
	xcall _DEBOUNCE_ERROR3
	.dbline 1110
; 	PROCESS_SAMPLE12_COMPARE();				   // if ERROR3 occurs than adjust RESET_VECTOR
	xcall _PROCESS_SAMPLE12_COMPARE
	.dbline 1112
; 		 
; 	ERROR_CHECK4 = COMPARE_AUDIO3_AUDIO4();	   // check if audio3 and audio4 count are similar
	xcall _COMPARE_AUDIO3_AUDIO4
	mov R10,R16
	sts _ERROR_CHECK4,R10
	.dbline 1113
; 	TRANSLATE_ERROR4(ERROR_CHECK4);			   // read ERROR4
	xcall _TRANSLATE_ERROR4
	.dbline 1114
; 	DEBOUNCE_ERROR4();					   	   	   // if the ERROR4 is DIFFERENCE IS GOOD for 255 good DATA
	xcall _DEBOUNCE_ERROR4
	.dbline 1115
; 	PROCESS_SAMPLE34_COMPARE();				   // if ERROR4 occurs than adjust RESET_VECTOR
	xcall _PROCESS_SAMPLE34_COMPARE
	.dbline 1117
; 	
; 	WDR();
	wdr
	.dbline 1122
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
	.dbline 1123
; 	PROCESS_AUDIO3_DETECT();		   	   		   // process the audio1 information
	xcall _PROCESS_AUDIO3_DETECT
	.dbline 1126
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
	.dbline 1127
; 	PROCESS_AUDIO4_DETECT();		   	   		   // process the audio2 information
	xcall _PROCESS_AUDIO4_DETECT
	.dbline 1129
; 	
; 	WDR();
	wdr
	.dbline 1131
; 	
; 	ERROR_CHECK2_3 = COMPARE_AUDIO5_AUDIO6();	   // check if audio1 and audio2 count are similar
	xcall _COMPARE_AUDIO5_AUDIO6
	mov R10,R16
	sts _ERROR_CHECK2_3,R10
	.dbline 1132
; 	TRANSLATE_ERROR2_3(ERROR_CHECK2_3);			   // read ERROR3
	xcall _TRANSLATE_ERROR2_3
	.dbline 1133
; 	DEBOUNCE_ERROR2_3();					   	   	   // if the ERROR3 is DIFFERENCE IS GOOD for 255 good DATA
	xcall _DEBOUNCE_ERROR2_3
	.dbline 1134
; 	PROCESS_SAMPLE56_COMPARE();				   // if ERROR3 occurs than adjust RESET_VECTOR
	xcall _PROCESS_SAMPLE56_COMPARE
	.dbline 1136
; 		 
; 	ERROR_CHECK2_4 = COMPARE_AUDIO7_AUDIO8();	   // check if audio3 and audio4 count are similar
	xcall _COMPARE_AUDIO7_AUDIO8
	mov R10,R16
	sts _ERROR_CHECK2_4,R10
	.dbline 1137
; 	TRANSLATE_ERROR2_4(ERROR_CHECK2_4);			   // read ERROR4
	xcall _TRANSLATE_ERROR2_4
	.dbline 1138
; 	DEBOUNCE_ERROR2_4();					   	   	   // if the ERROR4 is DIFFERENCE IS GOOD for 255 good DATA
	xcall _DEBOUNCE_ERROR2_4
	.dbline 1139
; 	PROCESS_SAMPLE78_COMPARE();				   // if ERROR4 occurs than adjust RESET_VECTOR
	xcall _PROCESS_SAMPLE78_COMPARE
	.dbline 1141
; 	
; 	PROCESS_GROUP_COMPARE1();					   // check if group select has changed
	xcall _PROCESS_GROUP_COMPARE1
	.dbline 1143
; 	
; 	PROCESS_HD_SD_COMPARE();					   // check if HD or SD has changed
	xcall _PROCESS_HD_SD_COMPARE
	.dbline 1145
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
	.dbline 1179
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
	.dbline 1181
; 	
; 	PROCESS_HD_SD_COMPARE();					   // check if HD or SD has changed
	xcall _PROCESS_HD_SD_COMPARE
	.dbline 1183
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
	.dbline 1188
; 	
; 	/*************************************************************/
; 	
; 	// UPDATE THE LEDS ON THE FRONT DISPLAY
; 	NO_LOCK_CHIRP();						       // for chirping audio leds for no lock
	xcall _NO_LOCK_CHIRP
	.dbline 1189
; 	METADATA_CHIRP();							   // for chirping metadata leds for E and DD
	xcall _METADATA_CHIRP
	.dbline 1190
; 	REFRESH_LEDS();							       // refresh the front panel leds
	xcall _REFRESH_LEDS
	.dbline 1195
; 	
; 	//SPI_translation();							   //this routine translates the data for the SPI
; 	//Metadata_translation();						   //this routine translates the metadata
;     
; 	WDR();
	wdr
	.dbline 1197
; 	
; 	CAN_FUNCTIONS();
	xcall _CAN_FUNCTIONS
	.dbline 1199
; 	
; 	if (save_settings){
	lds R2,_save_settings
	tst R2
	breq L153
X82:
	.dbline 1199
	.dbline 1200
;    	   save_settings = NO;
	clr R2
	sts _save_settings,R2
	.dbline 1201
;    	   SAVE_INFORMATION_EEPROM();
	xcall _SAVE_INFORMATION_EEPROM
	.dbline 1202
;    	   }
L153:
	.dbline 1203
; 	}
L151:
	.dbline 1055
	xjmp L150
X83:
	.dbline -2
L114:
	.dbline 0 ; func end
	adiw R28,11
	ret
	.dbsym r data 10 c
	.dbsym r ad_result_low 14 I
	.dbsym r ad_result_high 12 I
	.dbsym l ad_result_sum 7 L
	.dbsym r samples 10 I
	.dbend
; }
; 
