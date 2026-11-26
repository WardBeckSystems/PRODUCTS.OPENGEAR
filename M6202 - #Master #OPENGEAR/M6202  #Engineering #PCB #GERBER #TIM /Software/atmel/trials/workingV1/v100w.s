	.module v100w.c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\workingV1\v100w.c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\workingV1\v100w.c
_no_lock_counter::
	.blkb 2
	.area idata
	.word 600
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\workingV1\v100w.c
	.dbsym e no_lock_counter _no_lock_counter i
_audio_leds_on::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\workingV1\v100w.c
	.dbsym e audio_leds_on _audio_leds_on c
_metadata_counter::
	.blkb 2
	.area idata
	.word 300
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\workingV1\v100w.c
	.dbsym e metadata_counter _metadata_counter i
_format_alternate::
	.blkb 1
	.area idata
	.byte 2
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\workingV1\v100w.c
	.dbsym e format_alternate _format_alternate c
_mod_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\workingV1\v100w.c
	.dbsym e mod_address _mod_address c
_slot_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\workingV1\v100w.c
	.dbsym e slot_address _slot_address c
_pslot_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\workingV1\v100w.c
	.dbsym e pslot_address _pslot_address c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\workingV1\v100w.c
	.dbfunc e wait _wait fV
;           time -> R16,R17
	.even
_wait::
	.dbline -1
	.dbline 202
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
; unsigned char sdi_format, aes1_lock, aes2_lock, aes3_lock, aes4_lock;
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
; extern unsigned char auto_swap, pod31_mode, group_sel1, group_sel2;
; extern unsigned char pALTERA13;
; extern unsigned char Dolby_card_installed, pDolby_card_installed;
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
; //from ADC.c
; 
; extern unsigned int ad_result;
; extern unsigned char ad_flag;
; extern unsigned int ad_counter;
; extern unsigned char counter;
; extern void AD_CONVERTER_RESULT(void);
; extern unsigned char ADDRESS_TABLE(unsigned int raw_data);
; extern void adc_init(void);
; extern void AD_CONVERTER_SETUP(void);
; 
; //from eeprom.c
; 
; extern void EEPROM_initialization(void);
; extern void SAVE_DATA(unsigned char address1, unsigned char data1);
; extern unsigned char READ_BOARD_ISSUE(unsigned char address);
; 
; /**************************************************/
; //  SUBROUTINES
; /**************************************************/
; /****************************************************************/
; /*	This section for initialization and useful subroutines  	*/
; /****************************************************************/
; void wait(int time)
; {
	xjmp L5
L4:
	.dbline 203
; 	while(time){
	.dbline 204
; 		WDR();
	wdr
	.dbline 205
; 		time--;
	subi R16,1
	sbci R17,0
	.dbline 206
; 		}
L5:
	.dbline 203
	cpi R16,0
	cpc R16,R17
	brne L4
X0:
	.dbline -2
L3:
	.dbline 0 ; func end
	ret
	.dbsym r time 16 I
	.dbend
	.dbfunc e port_init _port_init fV
	.even
_port_init::
	.dbline -1
	.dbline 213
; 			  
; }	 
; /**************************************************************/
; 
; /*********************************************************************/
; void port_init(void)
; {
	.dbline 214
;  PORTA = 0xBF;		//Altera 0 through 7
	ldi R24,191
	out 0x2,R24
	.dbline 215
;  DDRA  = 0xBF;
	out 0x1,R24
	.dbline 217
; 
;  PORTB = 0xFF; 		
	ldi R24,255
	out 0x5,R24
	.dbline 218
;  DDRB  = 0xFF;
	out 0x4,R24
	.dbline 220
;  
;  PORTC = 0x01;		//Altera 8 through 15
	ldi R24,1
	out 0x8,R24
	.dbline 221
;  DDRC = 0x01;
	out 0x7,R24
	.dbline 223
;  
;  PORTD = 0x01;
	out 0xb,R24
	.dbline 224
;  DDRD  = 0x01;
	out 0xa,R24
	.dbline 226
; 
;  PORTE = 0x02;
	ldi R24,2
	out 0xe,R24
	.dbline 227
;  DDRE  = 0x66;		//bit 1 tx output
	ldi R24,102
	out 0xd,R24
	.dbline 229
; 
;  PORTF = 0x08;
	ldi R24,8
	out 0x11,R24
	.dbline 230
;  DDRF  = 0x0C;
	ldi R24,12
	out 0x10,R24
	.dbline 232
; 
;  PORTG = 0x10;
	ldi R24,16
	out 0x14,R24
	.dbline 233
;  DDRG  = 0x17;
	ldi R24,23
	out 0x13,R24
	.dbline -2
L7:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e watchdog_init _watchdog_init fV
	.even
_watchdog_init::
	.dbline -1
	.dbline 239
; }
; /***********************************************************/
; //Watchdog initialize
; // prescale: 16K 
; void watchdog_init(void)
; {
	.dbline 240
;  WDR(); //this prevents a timout on enabling
	wdr
	.dbline 241
;  WDTCR = 0x08; //WATCHDOG ENABLED - dont forget to issue WDRs
	ldi R24,8
	sts 96,R24
	.dbline -2
L8:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e initialization _initialization fV
	.even
_initialization::
	.dbline -1
	.dbline 246
; }
; /************************************************************/
; //call this routine to initialize all peripherals
; void initialization(void)
; {
	.dbline 248
;  //stop errant interrupts until set up
;  CLI(); //disable all interrupts
	cli
	.dbline 250
;  //XDIV  = 0x00; //xtal divider
;  XMCRA = 0x00; //external memory
	clr R2
	sts 116,R2
	.dbline 251
;  port_init();
	xcall _port_init
	.dbline 252
;  watchdog_init();
	xcall _watchdog_init
	.dbline 253
;  adc_init();
	xcall _adc_init
	.dbline 255
;  
;  MCUCR = 0x00;
	clr R2
	out 0x35,R2
	.dbline 256
;  EICRA = 0x00; //extended ext ints
	sts 105,R2
	.dbline 257
;  EICRB = 0x00; //extended ext ints
	sts 106,R2
	.dbline 258
;  EIMSK = 0x00;
	out 0x1d,R2
	.dbline 259
;  TIMSK1 = 0x00; //timer interrupt sources
	sts 111,R2
	.dbline 260
;  TIMSK2 = 0x00; //timer interrupt sources
	sts 112,R2
	.dbline 261
;  TIMSK3 = 0x00; //timer interrupt sources
	sts 113,R2
	.dbline 263
; // ETIMSK = 0x00; //extended timer interrupt sources
;  SEI(); //re-enable interrupts
	sei
	.dbline 266
;  //all peripherals are now initialized
;  
;  EEPROM_initialization();
	xcall _EEPROM_initialization
	.dbline -2
L9:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e DATA_INITIALIZATION _DATA_INITIALIZATION fV
	.even
_DATA_INITIALIZATION::
	.dbline -1
	.dbline 284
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
	.dbline 285
;  DOLBY1_LED_OFF;
	cbi 0x5,4
	.dbline 286
;  DOLBY2_LED_OFF;
	cbi 0x5,5
	.dbline 287
;  DOLBY3_LED_OFF;
	cbi 0x5,6
	.dbline 288
;  DOLBY4_LED_OFF;
	cbi 0x14,1
	.dbline 289
;  AES1_LED_OFF;
	cbi 0x5,0
	.dbline 290
;  AES2_LED_OFF;
	cbi 0x5,1
	.dbline 291
;  AES3_LED_OFF;
	cbi 0x5,2
	.dbline 292
;  AES4_LED_OFF;
	cbi 0x5,3
	.dbline 293
;  SD_LED_OFF;
	cbi 0xe,2
	.dbline 294
;  HD_LED_OFF;
	cbi 0xe,5
	.dbline 295
;  COM_ACTIVITY_LED_OFF;
	cbi 0x14,0
	.dbline 296
;  ERROR_LED_OFF;
	cbi 0xe,6
	.dbline 297
;  COM_ERROR_LED_OFF;
	cbi 0x5,7
	.dbline -2
L10:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e INVERT_DATA _INVERT_DATA fc
;              i -> R10
;           data -> R16
	.even
_INVERT_DATA::
	st -y,R10
	st -y,R11
	.dbline -1
	.dbline 403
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
; // USEFUL SUBROUTINES
; /*****************************************************/
; unsigned char INVERT_DATA(unsigned char data)
; {
	.dbline 406
;  unsigned char i;
;  
;  i = data ^ 0xFF;				   //invert data
	ldi R24,255
	ldi R25,0
	mov R10,R16
	clr R11
	eor R10,R24
	eor R11,R25
	.dbline 408
; 
;  return i;
	mov R16,R10
	.dbline -2
L11:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r i 10 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e MIRROR _MIRROR fc
;          data1 -> R20
;           data -> R16
	.even
_MIRROR::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 412
; }  
; /*****************************************************************/
; unsigned char MIRROR(unsigned char data)
; {
	.dbline 415
;  unsigned char data1;
;  
;  if ((data & BIT0) == 0)	  // moving bit 0
	sbrc R16,0
	rjmp L13
X1:
	.dbline 416
;  	data1 &= ~BIT7;
	andi R20,127
	xjmp L14
L13:
	.dbline 418
;  else
;  	data1 |= BIT7;
	ori R20,128
L14:
	.dbline 420
; 
;  if ((data & BIT1) == 0)	  // moving bit 1
	sbrc R16,1
	rjmp L15
X2:
	.dbline 421
;  	data1 &= ~BIT6;
	andi R20,191
	xjmp L16
L15:
	.dbline 423
;  else
;  	data1 |= BIT6;
	ori R20,64
L16:
	.dbline 425
; 	
;  if ((data & BIT2) == 0)	  // moving bit 2
	sbrc R16,2
	rjmp L17
X3:
	.dbline 426
;  	data1 &= ~BIT5;
	andi R20,223
	xjmp L18
L17:
	.dbline 428
;  else
;  	data1 |= BIT5;
	ori R20,32
L18:
	.dbline 430
; 	
;  if ((data & BIT3) == 0)	  // moving bit 3
	sbrc R16,3
	rjmp L19
X4:
	.dbline 431
;  	data1 &= ~BIT4;
	andi R20,239
	xjmp L20
L19:
	.dbline 433
;  else
;  	data1 |= BIT4;
	ori R20,16
L20:
	.dbline 435
; 
;  if ((data & BIT4) == 0)	  // moving bit 4
	sbrc R16,4
	rjmp L21
X5:
	.dbline 436
;  	data1 &= ~BIT3;
	andi R20,247
	xjmp L22
L21:
	.dbline 438
;  else
;  	data1 |= BIT3;
	ori R20,8
L22:
	.dbline 440
; 	
;  if ((data & BIT5) == 0)	  // moving bit 5
	sbrc R16,5
	rjmp L23
X6:
	.dbline 441
;  	data1 &= ~BIT2;
	andi R20,251
	xjmp L24
L23:
	.dbline 443
;  else
;  	data1 |= BIT2;
	ori R20,4
L24:
	.dbline 445
; 
; if ((data & BIT6) == 0)	  	  // moving bit 6
	sbrc R16,6
	rjmp L25
X7:
	.dbline 446
;  	data1 &= ~BIT1;
	andi R20,253
	xjmp L26
L25:
	.dbline 448
;  else
;  	data1 |= BIT1;
	ori R20,2
L26:
	.dbline 450
; 
;  if ((data & BIT7) == 0)	  // moving bit 7
	sbrc R16,7
	rjmp L27
X8:
	.dbline 451
;  	data1 &= ~BIT0;
	andi R20,254
	xjmp L28
L27:
	.dbline 453
;  else
;  	data1 |= BIT0;
	ori R20,1
L28:
	.dbline 455
; 	
;  return data1;
	mov R16,R20
	.dbline -2
L12:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r data1 20 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e NO_LOCK_CHIRP _NO_LOCK_CHIRP fV
	.even
_NO_LOCK_CHIRP::
	.dbline -1
	.dbline 460
; }
; /**************************************************************/
; /*************************************************************************/
; void NO_LOCK_CHIRP(void)
; {
	.dbline 461
;  if (!no_lock_counter){
	lds R2,_no_lock_counter
	lds R3,_no_lock_counter+1
	tst R2
	brne L30
	tst R3
	brne L30
X9:
	.dbline 461
	.dbline 462
;   	if (audio_leds_on){
	lds R2,_audio_leds_on
	tst R2
	breq L32
X10:
	.dbline 462
	.dbline 463
; 	   audio_leds_on = NO;
	clr R2
	sts _audio_leds_on,R2
	.dbline 464
; 	   no_lock_counter = NO_LOCK_CHIRP_CONSTANT_OFF;
	ldi R24,600
	ldi R25,2
	sts _no_lock_counter+1,R25
	sts _no_lock_counter,R24
	.dbline 465
; 	   }
	xjmp L31
L32:
	.dbline 466
; 	else{
	.dbline 467
; 	   audio_leds_on = YES;
	ldi R24,1
	sts _audio_leds_on,R24
	.dbline 468
; 	   no_lock_counter = NO_LOCK_CHIRP_CONSTANT_ON;
	ldi R24,100
	ldi R25,0
	sts _no_lock_counter+1,R25
	sts _no_lock_counter,R24
	.dbline 469
; 	   }
	.dbline 470
; 	}
	xjmp L31
L30:
	.dbline 472
;  else
;  	no_lock_counter--;
	lds R24,_no_lock_counter
	lds R25,_no_lock_counter+1
	sbiw R24,1
	sts _no_lock_counter+1,R25
	sts _no_lock_counter,R24
L31:
	.dbline -2
L29:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e METADATA_CHIRP _METADATA_CHIRP fV
	.even
_METADATA_CHIRP::
	.dbline -1
	.dbline 476
; }
; /*************************************************************************/
; void METADATA_CHIRP(void)
; {
	.dbline 477
;  if (!metadata_counter){
	lds R2,_metadata_counter
	lds R3,_metadata_counter+1
	tst R2
	brne L35
	tst R3
	brne L35
X11:
	.dbline 477
	.dbline 478
;   	metadata_counter = METADATA_CHIRP_CONSTANT;
	ldi R24,300
	ldi R25,1
	sts _metadata_counter+1,R25
	sts _metadata_counter,R24
	.dbline 479
; 	if (format_alternate == DOLBY_AC3){
	lds R24,_format_alternate
	cpi R24,2
	brne L37
X12:
	.dbline 479
	.dbline 480
; 	   format_alternate = DOLBY_E;
	ldi R24,3
	sts _format_alternate,R24
	.dbline 481
; 	   }
	xjmp L36
L37:
	.dbline 482
; 	else{
	.dbline 483
; 	   format_alternate = DOLBY_AC3;
	ldi R24,2
	sts _format_alternate,R24
	.dbline 484
; 	   }
	.dbline 485
; 	}
	xjmp L36
L35:
	.dbline 487
;  else
;  	metadata_counter--;
	lds R24,_metadata_counter
	lds R25,_metadata_counter+1
	sbiw R24,1
	sts _metadata_counter+1,R25
	sts _metadata_counter,R24
L36:
	.dbline -2
L34:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e REFRESH_LEDS _REFRESH_LEDS fV
;        no1_set -> R16
	.even
_REFRESH_LEDS::
	.dbline -1
	.dbline 491
; }
; /*************************************************************************/
; void REFRESH_LEDS(void)
; {
	.dbline 492
;  unsigned char no1_set = NO;
	clr R16
	.dbline 494
;  
;  DD_located = NO;
	clr R2
	sts _DD_located,R2
	.dbline 495
;  E_located = NO;
	sts _E_located,R2
	.dbline 627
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
	breq L44
X13:
	lds R24,_aes2_led
	cpi R24,2
	breq L44
X14:
	lds R24,_aes3_led
	cpi R24,2
	breq L44
X15:
	lds R24,_aes4_led
	cpi R24,2
	brne L40
X16:
L44:
	.dbline 629
;  	//DD_LED_ON;
; 	DD_located = YES;
	ldi R24,1
	sts _DD_located,R24
	xjmp L41
L40:
	.dbline 632
;  else
; // 	DD_LED_OFF;
; 	NOP();
	nop
L41:
	.dbline 635
; 	
; 
;  if ((aes1_led == DOLBY_E) || (aes2_led == DOLBY_E) || (aes3_led == DOLBY_E) || (aes4_led == DOLBY_E))
	lds R24,_aes1_led
	cpi R24,3
	breq L49
X17:
	lds R24,_aes2_led
	cpi R24,3
	breq L49
X18:
	lds R24,_aes3_led
	cpi R24,3
	breq L49
X19:
	lds R24,_aes4_led
	cpi R24,3
	brne L45
X20:
L49:
	.dbline 637
;  	//E_LED_ON;
; 	E_located = YES;
	ldi R24,1
	sts _E_located,R24
	xjmp L46
L45:
	.dbline 640
;  else
; // 	E_LED_OFF;
; 	NOP();
	nop
L46:
	.dbline 644
; 	
; 
;  // PROCESS AES 1 LED
;  if (AUDIO1 != NO){
	lds R2,_AUDIO1
	tst R2
	brne X71
	xjmp L50
X71:
X21:
	.dbline 644
	.dbline 645
;   if (aes1_led != PCM){
	lds R2,_aes1_led
	tst R2
	breq L52
X22:
	.dbline 645
	.dbline 646
;  	if ((E_located == NO) && (DD_located == NO)){
	lds R2,_E_located
	tst R2
	brne L54
X23:
	lds R2,_DD_located
	tst R2
	brne L54
X24:
	.dbline 646
	.dbline 647
; 	   AES1_LED_ON;
	sbi 0x5,0
	.dbline 648
; 	   DOLBY1_LED_OFF;
	cbi 0x5,4
	.dbline 649
; 	   aes1_lock = LOCK;
	ldi R24,1
	sts _aes1_lock,R24
	.dbline 650
; 	   }
	xjmp L51
L54:
	.dbline 651
; 	else if (aes1_led == DOLBY_AC3){
	lds R24,_aes1_led
	cpi R24,2
	brne L56
X25:
	.dbline 651
	.dbline 652
; 	   	  AES1_LED_ON;
	sbi 0x5,0
	.dbline 653
; 		  aes1_lock = DOLBY;
	ldi R24,2
	sts _aes1_lock,R24
	.dbline 654
; 		  if (format_alternate == DOLBY_AC3){
	lds R24,_format_alternate
	cpi R24,2
	brne L58
X26:
	.dbline 654
	.dbline 656
; 		  	 //AES1_LED_ON;
; 			 DOLBY1_LED_ON;
	sbi 0x5,4
	.dbline 658
; 			 //DD_LED_ON;
; 			 }
	xjmp L51
L58:
	.dbline 659
; 		  else if (format_alternate == DOLBY_E){
	lds R24,_format_alternate
	cpi R24,3
	brne L51
X27:
	.dbline 659
	.dbline 661
; 		  	 //AES1_LED_OFF;
; 			 DOLBY1_LED_ON;
	sbi 0x5,4
	.dbline 663
; 			 //DD_LED_OFF;
; 			 }
	.dbline 664
; 		  }
	xjmp L51
L56:
	.dbline 665
; 	else if (aes1_led == DOLBY_E){
	lds R24,_aes1_led
	cpi R24,3
	brne L51
X28:
	.dbline 665
	.dbline 666
; 	   	  AES1_LED_ON;
	sbi 0x5,0
	.dbline 667
; 		  aes1_lock = DOLBY;
	ldi R24,2
	sts _aes1_lock,R24
	.dbline 669
; 		  //no1_set = YES;
; 		  if (format_alternate == DOLBY_E){
	lds R24,_format_alternate
	cpi R24,3
	brne L64
X29:
	.dbline 669
	.dbline 671
; 		  	 //AES1_LED_ON;
; 			 DOLBY1_LED_ON;
	sbi 0x5,4
	.dbline 673
; 			 //E_LED_ON;
; 			 }
	xjmp L51
L64:
	.dbline 674
; 		  else if (format_alternate == DOLBY_AC3){
	lds R24,_format_alternate
	cpi R24,2
	brne L51
X30:
	.dbline 674
	.dbline 676
; 		  	 //AES1_LED_OFF;
; 			 DOLBY1_LED_ON;
	sbi 0x5,4
	.dbline 678
; 			 //E_LED_OFF;
; 			 }
	.dbline 679
; 		  }
	.dbline 680
; 	 }
	xjmp L51
L52:
	.dbline 681
;   else{
	.dbline 683
;  	//AES1_LED_OFF;
; 	aes1_lock = LOCK;
	ldi R24,1
	sts _aes1_lock,R24
	.dbline 684
; 	AES1_LED_ON;
	sbi 0x5,0
	.dbline 685
; 	DOLBY1_LED_OFF;
	cbi 0x5,4
	.dbline 686
;     }
	.dbline 687
;    }
	xjmp L51
L50:
	.dbline 688
;  else{
	.dbline 689
;   aes1_lock = NO_LOCK;
	clr R2
	sts _aes1_lock,R2
	.dbline 690
;   AES1_LED_OFF;
	cbi 0x5,0
	.dbline 691
;   DOLBY1_LED_OFF;
	cbi 0x5,4
	.dbline 692
;   }
L51:
	.dbline 696
;     
; 	
;  // PROCESS AES 2 LED
;  if (AUDIO2 != NO){
	lds R2,_AUDIO2
	tst R2
	brne X72
	xjmp L68
X72:
X31:
	.dbline 696
	.dbline 697
;   if (aes2_led != PCM){
	lds R2,_aes2_led
	tst R2
	breq L70
X32:
	.dbline 697
	.dbline 698
;  	if ((E_located == NO) && (DD_located == NO)){
	lds R2,_E_located
	tst R2
	brne L72
X33:
	lds R2,_DD_located
	tst R2
	brne L72
X34:
	.dbline 698
	.dbline 699
; 	   aes2_lock = LOCK;
	ldi R24,1
	sts _aes2_lock,R24
	.dbline 700
;   	   AES2_LED_ON;
	sbi 0x5,1
	.dbline 701
; 	   DOLBY2_LED_OFF;
	cbi 0x5,5
	.dbline 702
; 	   }
	xjmp L69
L72:
	.dbline 703
; 	else if (aes2_led == DOLBY_AC3){
	lds R24,_aes2_led
	cpi R24,2
	brne L74
X35:
	.dbline 703
	.dbline 704
; 	   	  aes2_lock = DOLBY;
	ldi R24,2
	sts _aes2_lock,R24
	.dbline 705
;   		  AES2_LED_ON;
	sbi 0x5,1
	.dbline 707
; 		  //if (no1_set == YES)
; 		  	 if (format_alternate == DOLBY_AC3){
	lds R24,_format_alternate
	cpi R24,2
	brne L76
X36:
	.dbline 707
	.dbline 709
; 		  	 	//AES2_LED_ON;
; 				DOLBY2_LED_ON;
	sbi 0x5,5
	.dbline 711
; 			 	//DD_LED_ON;
; 			 	}
	xjmp L69
L76:
	.dbline 712
; 		     else if (format_alternate == DOLBY_E){
	lds R24,_format_alternate
	cpi R24,3
	brne L69
X37:
	.dbline 712
	.dbline 714
; 		  	 	//AES2_LED_OFF;
; 				DOLBY2_LED_ON;
	sbi 0x5,5
	.dbline 716
; 			 	//DD_LED_OFF;
; 			 	}
	.dbline 717
; 		  	}
	xjmp L69
L74:
	.dbline 718
; 	else if (aes2_led == DOLBY_E){
	lds R24,_aes2_led
	cpi R24,3
	brne L69
X38:
	.dbline 718
	.dbline 719
; 	   	  aes2_lock = DOLBY;
	ldi R24,2
	sts _aes2_lock,R24
	.dbline 720
;   		  AES2_LED_ON;
	sbi 0x5,1
	.dbline 722
; 		  //if (no1_set == YES)
; 		  	 if (format_alternate == DOLBY_E){
	lds R24,_format_alternate
	cpi R24,3
	brne L82
X39:
	.dbline 722
	.dbline 724
; 		  	 	//AES2_LED_ON;
; 				DOLBY2_LED_ON;
	sbi 0x5,5
	.dbline 726
; 			 	//E_LED_ON;
; 			 	}
	xjmp L69
L82:
	.dbline 727
; 		     else if (format_alternate == DOLBY_AC3){
	lds R24,_format_alternate
	cpi R24,2
	brne L69
X40:
	.dbline 727
	.dbline 729
; 		  	 	//AES2_LED_OFF;
; 				DOLBY2_LED_ON;
	sbi 0x5,5
	.dbline 731
; 			 	//E_LED_OFF;
; 			 	}
	.dbline 732
; 		  	}
	.dbline 733
; 	}
	xjmp L69
L70:
	.dbline 734
;   else{
	.dbline 736
;  	//AES2_LED_OFF;
; 	aes2_lock = LOCK;
	ldi R24,1
	sts _aes2_lock,R24
	.dbline 737
;   	AES2_LED_ON;
	sbi 0x5,1
	.dbline 738
; 	DOLBY2_LED_OFF;
	cbi 0x5,5
	.dbline 739
;     }
	.dbline 740
;    }
	xjmp L69
L68:
	.dbline 741
;  else{
	.dbline 742
;   aes2_lock = NO_LOCK;
	clr R2
	sts _aes2_lock,R2
	.dbline 743
;   AES2_LED_OFF;
	cbi 0x5,1
	.dbline 744
;   DOLBY2_LED_OFF;
	cbi 0x5,5
	.dbline 745
;   }  
L69:
	.dbline 748
; 	
;   // PROCESS AES 3 LED
;  if (AUDIO3 != NO){
	lds R2,_AUDIO3
	tst R2
	brne X73
	xjmp L86
X73:
X41:
	.dbline 748
	.dbline 749
;   if (aes3_led != PCM){
	lds R2,_aes3_led
	tst R2
	breq L88
X42:
	.dbline 749
	.dbline 750
;  	if ((E_located == NO) && (DD_located == NO)){
	lds R2,_E_located
	tst R2
	brne L90
X43:
	lds R2,_DD_located
	tst R2
	brne L90
X44:
	.dbline 750
	.dbline 751
; 	   aes3_lock = LOCK;
	ldi R24,1
	sts _aes3_lock,R24
	.dbline 752
;   	   AES3_LED_ON;
	sbi 0x5,2
	.dbline 753
; 	   DOLBY3_LED_OFF;
	cbi 0x5,6
	.dbline 754
; 	   }
	xjmp L87
L90:
	.dbline 755
; 	else if (aes3_led == DOLBY_AC3){
	lds R24,_aes3_led
	cpi R24,2
	brne L92
X45:
	.dbline 755
	.dbline 756
; 	   	  aes3_lock = DOLBY;
	ldi R24,2
	sts _aes3_lock,R24
	.dbline 757
;   		  AES3_LED_ON;
	sbi 0x5,2
	.dbline 759
; 		  //if (no1_set == YES)
; 		  	 if (format_alternate == DOLBY_AC3){
	lds R24,_format_alternate
	cpi R24,2
	brne L94
X46:
	.dbline 759
	.dbline 761
; 		  	 	//AES3_LED_ON;
; 				DOLBY3_LED_ON;
	sbi 0x5,6
	.dbline 763
; 			 	//DD_LED_ON;
; 			 	}
	xjmp L87
L94:
	.dbline 764
; 		     else if (format_alternate == DOLBY_E){
	lds R24,_format_alternate
	cpi R24,3
	brne L87
X47:
	.dbline 764
	.dbline 766
; 		  	 	//AES3_LED_OFF;
; 				DOLBY3_LED_ON;
	sbi 0x5,6
	.dbline 768
; 			 	//DD_LED_OFF;
; 			 	}
	.dbline 769
; 		  	}
	xjmp L87
L92:
	.dbline 770
; 	else if (aes3_led == DOLBY_E){
	lds R24,_aes3_led
	cpi R24,3
	brne L87
X48:
	.dbline 770
	.dbline 771
; 	   	  aes3_lock = DOLBY;
	ldi R24,2
	sts _aes3_lock,R24
	.dbline 772
;   		  AES3_LED_ON;
	sbi 0x5,2
	.dbline 774
; 		  //if (no1_set == YES)
; 		  	 if (format_alternate == DOLBY_E){
	lds R24,_format_alternate
	cpi R24,3
	brne L100
X49:
	.dbline 774
	.dbline 776
; 		  	 	//AES3_LED_ON;
; 				DOLBY3_LED_ON;
	sbi 0x5,6
	.dbline 778
; 			 	//E_LED_ON;
; 			 	}
	xjmp L87
L100:
	.dbline 779
; 		     else if (format_alternate == DOLBY_AC3){
	lds R24,_format_alternate
	cpi R24,2
	brne L87
X50:
	.dbline 779
	.dbline 781
; 		  	 	//AES3_LED_OFF;
; 				DOLBY3_LED_ON;
	sbi 0x5,6
	.dbline 783
; 			 	//E_LED_OFF;
; 			 	}
	.dbline 784
; 		  	}
	.dbline 785
; 	}
	xjmp L87
L88:
	.dbline 786
;   else{
	.dbline 788
;  	//AES3_LED_OFF;
; 	aes3_lock = LOCK;
	ldi R24,1
	sts _aes3_lock,R24
	.dbline 789
;   	AES3_LED_ON;
	sbi 0x5,2
	.dbline 790
; 	DOLBY3_LED_OFF;
	cbi 0x5,6
	.dbline 791
;     }
	.dbline 792
;    }
	xjmp L87
L86:
	.dbline 793
;  else{
	.dbline 794
;   aes3_lock = NO_LOCK;
	clr R2
	sts _aes3_lock,R2
	.dbline 795
;   AES3_LED_OFF;
	cbi 0x5,2
	.dbline 796
;   DOLBY3_LED_OFF;
	cbi 0x5,6
	.dbline 797
;   }  
L87:
	.dbline 800
; 	
;  // PROCESS AES 4 LED
;  if (AUDIO4 != NO){
	lds R2,_AUDIO4
	tst R2
	brne X74
	xjmp L104
X74:
X51:
	.dbline 800
	.dbline 801
;   if (aes4_led != PCM){
	lds R2,_aes4_led
	tst R2
	breq L106
X52:
	.dbline 801
	.dbline 802
;  	if ((E_located == NO) && (DD_located == NO)){
	lds R2,_E_located
	tst R2
	brne L108
X53:
	lds R2,_DD_located
	tst R2
	brne L108
X54:
	.dbline 802
	.dbline 803
; 	   aes4_lock = LOCK;
	ldi R24,1
	sts _aes4_lock,R24
	.dbline 804
;   	   AES4_LED_ON;
	sbi 0x5,3
	.dbline 805
; 	   DOLBY4_LED_OFF;
	cbi 0x14,1
	.dbline 806
; 	   }
	xjmp L105
L108:
	.dbline 807
; 	else if (aes4_led == DOLBY_AC3){
	lds R24,_aes4_led
	cpi R24,2
	brne L110
X55:
	.dbline 807
	.dbline 808
; 	   	  aes4_lock = DOLBY;
	ldi R24,2
	sts _aes4_lock,R24
	.dbline 809
;   		  AES4_LED_ON;
	sbi 0x5,3
	.dbline 811
; 		  //if (no1_set == YES)
; 		  	 if (format_alternate == DOLBY_AC3){
	lds R24,_format_alternate
	cpi R24,2
	brne L112
X56:
	.dbline 811
	.dbline 813
; 		  	 	//AES4_LED_ON;
; 				DOLBY4_LED_ON;
	sbi 0x14,1
	.dbline 815
; 			 	//DD_LED_ON;
; 			 	}
	xjmp L105
L112:
	.dbline 816
; 		     else if (format_alternate == DOLBY_E){
	lds R24,_format_alternate
	cpi R24,3
	brne L105
X57:
	.dbline 816
	.dbline 818
; 		  	 	//AES4_LED_OFF;
; 				DOLBY4_LED_ON;
	sbi 0x14,1
	.dbline 820
; 			 	//DD_LED_OFF;
; 			 	}
	.dbline 821
; 		  	}
	xjmp L105
L110:
	.dbline 822
; 	else if (aes4_led == DOLBY_E){
	lds R24,_aes4_led
	cpi R24,3
	brne L105
X58:
	.dbline 822
	.dbline 823
; 	   	  aes4_lock = DOLBY;
	ldi R24,2
	sts _aes4_lock,R24
	.dbline 824
;   		  AES4_LED_ON;
	sbi 0x5,3
	.dbline 826
; 		  //if (no1_set == YES)
; 		  	 if (format_alternate == DOLBY_E){
	lds R24,_format_alternate
	cpi R24,3
	brne L118
X59:
	.dbline 826
	.dbline 828
; 		  	 	//AES4_LED_ON;
; 				DOLBY4_LED_ON;
	sbi 0x14,1
	.dbline 830
; 			 	//E_LED_ON;
; 			 	}
	xjmp L105
L118:
	.dbline 831
; 		     else if (format_alternate == DOLBY_AC3){
	lds R24,_format_alternate
	cpi R24,2
	brne L105
X60:
	.dbline 831
	.dbline 833
; 		  	 	//AES4_LED_OFF;
; 				DOLBY4_LED_ON;
	sbi 0x14,1
	.dbline 835
; 			 	//E_LED_OFF;
; 			 	}
	.dbline 836
; 		  	}
	.dbline 837
; 	}
	xjmp L105
L106:
	.dbline 838
;   else{
	.dbline 840
;  	//AES4_LED_OFF;
; 	aes4_lock = LOCK;
	ldi R24,1
	sts _aes4_lock,R24
	.dbline 841
;   	AES4_LED_ON;
	sbi 0x5,3
	.dbline 842
; 	DOLBY4_LED_OFF;
	cbi 0x14,1
	.dbline 843
;     }
	.dbline 844
;    }
	xjmp L105
L104:
	.dbline 845
;  else{
	.dbline 846
;   aes4_lock = NO_LOCK;
	clr R2
	sts _aes4_lock,R2
	.dbline 847
;   AES4_LED_OFF;
	cbi 0x5,3
	.dbline 848
;   DOLBY4_LED_OFF;
	cbi 0x14,1
	.dbline 849
;   }
L105:
	.dbline 854
;     	
;  
;  // if both Dolby AC3 and Dolby E are present than alternate leds to reflect where
;  // the compressed audio is located.
;  if (!(E_located && DD_located)){
	lds R2,_E_located
	tst R2
	breq L124
X61:
	lds R2,_DD_located
	tst R2
	brne L122
X62:
L124:
	.dbline 854
	.dbline 855
;  	if ((aes1_led == DOLBY_AC3) || (aes2_led == DOLBY_AC3) || (aes3_led == DOLBY_AC3) || (aes4_led == DOLBY_AC3))
	lds R24,_aes1_led
	cpi R24,2
	breq L129
X63:
	lds R24,_aes2_led
	cpi R24,2
	breq L129
X64:
	lds R24,_aes3_led
	cpi R24,2
	breq L129
X65:
	lds R24,_aes4_led
	cpi R24,2
	brne L125
X66:
L129:
	.dbline 857
;  	   //DD_LED_ON;
; 	   NOP();
	nop
	xjmp L126
L125:
	.dbline 860
;     else
;  	   //DD_LED_OFF;
; 	   NOP();
	nop
L126:
	.dbline 862
; 	   
;  	if ((aes1_led == DOLBY_E) || (aes2_led == DOLBY_E) || (aes3_led == DOLBY_E) || (aes4_led == DOLBY_E))
	lds R24,_aes1_led
	cpi R24,3
	breq L134
X67:
	lds R24,_aes2_led
	cpi R24,3
	breq L134
X68:
	lds R24,_aes3_led
	cpi R24,3
	breq L134
X69:
	lds R24,_aes4_led
	cpi R24,3
	brne L130
X70:
L134:
	.dbline 864
;  	   //E_LED_ON;
; 	   NOP();
	nop
	xjmp L131
L130:
	.dbline 867
;  	else
;  	   //E_LED_OFF;
; 	   NOP();
	nop
L131:
	.dbline 868
; 	}
L122:
	.dbline -2
L39:
	.dbline 0 ; func end
	ret
	.dbsym r no1_set 16 c
	.dbend
	.dbfunc e main _main fV
	.even
_main::
	sbiw R28,7
	.dbline -1
	.dbline 876
; }
; 
; 
; /****************************************************/
; // MAIN
; /****************************************************/
; void main()
; {
	.dbline 877
;  initialization();
	xcall _initialization
	.dbline 878
;  DATA_INITIALIZATION();
	xcall _DATA_INITIALIZATION
	.dbline 880
;  
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 882
;  
;  ALTERA_RESET(1000);
	ldi R16,1000
	ldi R17,3
	xcall _ALTERA_RESET
	.dbline 883
;  DOLBY_INITIALIZATION();
	xcall _DOLBY_INITIALIZATION
	.dbline 892
;  
;  #ifdef DEBUG
;  WDR();
;  SAVE_DATA(0x01, 0xAA);
;  WDR();
;  SAVE_DATA(BOARD_ISSUE_ADDRESS, BOARD_ISSUE);
;  #endif
;  
;  if (READ_BOARD_ISSUE(BOARD_ISSUE_ADDRESS) == 0)
	ldi R16,2
	xcall _READ_BOARD_ISSUE
	tst R16
	brne L136
X75:
	.dbline 893
;  	board_revision = SPACE;
	ldi R24,32
	sts _board_revision,R24
	xjmp L139
L136:
	.dbline 895
;  else
;  	board_revision = 0x30 + READ_BOARD_ISSUE(BOARD_ISSUE_ADDRESS);
	ldi R16,2
	xcall _READ_BOARD_ISSUE
	mov R24,R16
	subi R24,208    ; addi 48
	sts _board_revision,R24
	xjmp L139
L138:
	.dbline 897
;     
;  while (counter != 0){
	.dbline 898
;  	   WDR();
	wdr
	.dbline 899
; 	   AD_CONVERTER_SETUP();
	xcall _AD_CONVERTER_SETUP
	.dbline 900
; 	   slot_address = ADDRESS_TABLE(ad_result);
	lds R16,_ad_result
	lds R17,_ad_result+1
	xcall _ADDRESS_TABLE
	mov R10,R16
	sts _slot_address,R10
	.dbline 902
; 		
; 	   if (slot_address != pslot_address)
	lds R2,_pslot_address
	cp R16,R2
	breq L141
X76:
	.dbline 903
; 		   counter = COUNTER_CONSTANT;
	ldi R24,3
	sts _counter,R24
L141:
	.dbline 904
; 	   pslot_address = slot_address;
	lds R2,_slot_address
	sts _pslot_address,R2
	.dbline 905
; 	   }
L139:
	.dbline 897
	lds R2,_counter
	tst R2
	brne L138
X77:
	.dbline 908
; 	   
;    //slot_address = 10;
;    mod_address = moduleAddress(slot_address);
	lds R24,_slot_address
	subi R24,240    ; addi 16
	sts _mod_address,R24
	.dbline 909
;    CANinit();
	xcall _CANinit
	.dbline 910
;    DATA_SETUP();
	xcall _DATA_SETUP
	xjmp L144
L143:
	.dbline 915
;       
;    //if ((DOLBY_INSTALLED) != NO)
;    //	  Dolby_card_installed = YES;
; 	  
;  while(1){
	.dbline 916
;     Dolby_card_installed = NO;
	clr R2
	sts _Dolby_card_installed,R2
	.dbline 917
; 	if ((DOLBY_INSTALLED) != NO)
	sbis 0x6,2
	rjmp L146
X78:
	.dbline 918
;    	  Dolby_card_installed = YES;
	ldi R24,1
	sts _Dolby_card_installed,R24
L146:
	.dbline 920
; 		 
; 	WDR();
	wdr
	.dbline 923
; 	
;  	//read GS1560 status bits  
;  	READ_GS1560_STATUS();
	xcall _READ_GS1560_STATUS
	.dbline 925
; 	//LOCK STATUS 
;  	PROCESS_SDI_LOCK_STATUS();
	xcall _PROCESS_SDI_LOCK_STATUS
	.dbline 927
; 	//Is it SD(1) or HD(0) from GS1560    
;  	PROCESS_HD_SD_CONTROL();
	xcall _PROCESS_HD_SD_CONTROL
	.dbline 930
; 	
; 	// add CD debounce here
; 	TRANSLATE_INPUT(CD);				   	   // read CD
	lds R16,_CD
	xcall _TRANSLATE_INPUT
	.dbline 931
; 	DEBOUNCE_INPUT();					   	   // if the CD is locked for 255 good SDI
	xcall _DEBOUNCE_INPUT
	.dbline 934
; 		 
; 	// Read group from PortA and relay information to ALTERA
; 	PROCESS_AUDIO_INFORMATION();				// translate the audio information for the REST_VECTOR
	xcall _PROCESS_AUDIO_INFORMATION
	.dbline 940
; 	
; //	RESET_VECTOR = 0xFF;
; //	RESET_VECTOR1 = 0xFF;
; 			 		 
; 	// Write data to ALTERA
; 	ALTERA_write();  // write data to altera
	xcall _ALTERA_write
	.dbline 942
; 	// Read data from ALTERA
; 	ALTERA_read();	   		 			   		 // read data from altera (6 bytes)
	xcall _ALTERA_read
	.dbline 944
; 	// Process Dip Switches from ALTERA
; 	PROCESS_DIP_SWITCHES();  				    // read the rear panel dip switches
	xcall _PROCESS_DIP_SWITCHES
	.dbline 946
; 	// Process Audio format form ALTERA
; 	PROCESS_AUDIO_FORMAT();		 	   			// read the SMPTE337M data
	xcall _PROCESS_AUDIO_FORMAT
	.dbline 948
; 		 	
; 	WDR();
	wdr
	.dbline 953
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
	.dbline 954
; 	PROCESS_AUDIO1_DETECT();		   	   		 // process the audio1 information
	xcall _PROCESS_AUDIO1_DETECT
	.dbline 957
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
	.dbline 958
; 	PROCESS_AUDIO2_DETECT();		   	   		 // process the audio2 information
	xcall _PROCESS_AUDIO2_DETECT
	.dbline 960
; 	
; 	WDR();
	wdr
	.dbline 963
; 	 		
; 	// ALTERA Error Checking
; 	ERROR2 = ALIGNMENT_CHECK(ALTERA6);			   // check if data from altera is aligned
	lds R16,_ALTERA6
	xcall _ALIGNMENT_CHECK
	mov R10,R16
	sts _ERROR2,R10
	.dbline 964
; 	TRANSLATE_ERROR2(ERROR2);				   	   // read ERROR2
	xcall _TRANSLATE_ERROR2
	.dbline 965
; 	DEBOUNCE_ERROR2();					   	   	   // if the ERROR2 is ALIGNED for 255 good DATA
	xcall _DEBOUNCE_ERROR2
	.dbline 966
; 	PROCESS_ALIGNMENT_CHECK();					   // if ERROR2 occurs than re-configure
	xcall _PROCESS_ALIGNMENT_CHECK
	.dbline 968
; 	 
; 	ERROR_CHECK3 = COMPARE_AUDIO1_AUDIO2();	   // check if audio1 and audio2 count are similar
	xcall _COMPARE_AUDIO1_AUDIO2
	mov R10,R16
	sts _ERROR_CHECK3,R10
	.dbline 969
; 	TRANSLATE_ERROR3(ERROR_CHECK3);			   // read ERROR3
	xcall _TRANSLATE_ERROR3
	.dbline 970
; 	DEBOUNCE_ERROR3();					   	   	   // if the ERROR3 is DIFFERENCE IS GOOD for 255 good DATA
	xcall _DEBOUNCE_ERROR3
	.dbline 971
; 	PROCESS_SAMPLE12_COMPARE();				   // if ERROR3 occurs than adjust RESET_VECTOR
	xcall _PROCESS_SAMPLE12_COMPARE
	.dbline 973
; 		 
; 	ERROR_CHECK4 = COMPARE_AUDIO3_AUDIO4();	   // check if audio3 and audio4 count are similar
	xcall _COMPARE_AUDIO3_AUDIO4
	mov R10,R16
	sts _ERROR_CHECK4,R10
	.dbline 974
; 	TRANSLATE_ERROR4(ERROR_CHECK4);			   // read ERROR4
	xcall _TRANSLATE_ERROR4
	.dbline 975
; 	DEBOUNCE_ERROR4();					   	   	   // if the ERROR4 is DIFFERENCE IS GOOD for 255 good DATA
	xcall _DEBOUNCE_ERROR4
	.dbline 976
; 	PROCESS_SAMPLE34_COMPARE();				   // if ERROR4 occurs than adjust RESET_VECTOR
	xcall _PROCESS_SAMPLE34_COMPARE
	.dbline 978
; 	
; 	WDR();
	wdr
	.dbline 983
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
	.dbline 984
; 	PROCESS_AUDIO3_DETECT();		   	   		   // process the audio1 information
	xcall _PROCESS_AUDIO3_DETECT
	.dbline 987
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
	.dbline 988
; 	PROCESS_AUDIO4_DETECT();		   	   		   // process the audio2 information
	xcall _PROCESS_AUDIO4_DETECT
	.dbline 990
; 	
; 	WDR();
	wdr
	.dbline 992
; 	
; 	ERROR_CHECK2_3 = COMPARE_AUDIO5_AUDIO6();	   // check if audio1 and audio2 count are similar
	xcall _COMPARE_AUDIO5_AUDIO6
	mov R10,R16
	sts _ERROR_CHECK2_3,R10
	.dbline 993
; 	TRANSLATE_ERROR2_3(ERROR_CHECK2_3);			   // read ERROR3
	xcall _TRANSLATE_ERROR2_3
	.dbline 994
; 	DEBOUNCE_ERROR2_3();					   	   	   // if the ERROR3 is DIFFERENCE IS GOOD for 255 good DATA
	xcall _DEBOUNCE_ERROR2_3
	.dbline 995
; 	PROCESS_SAMPLE56_COMPARE();				   // if ERROR3 occurs than adjust RESET_VECTOR
	xcall _PROCESS_SAMPLE56_COMPARE
	.dbline 997
; 		 
; 	ERROR_CHECK2_4 = COMPARE_AUDIO7_AUDIO8();	   // check if audio3 and audio4 count are similar
	xcall _COMPARE_AUDIO7_AUDIO8
	mov R10,R16
	sts _ERROR_CHECK2_4,R10
	.dbline 998
; 	TRANSLATE_ERROR2_4(ERROR_CHECK2_4);			   // read ERROR4
	xcall _TRANSLATE_ERROR2_4
	.dbline 999
; 	DEBOUNCE_ERROR2_4();					   	   	   // if the ERROR4 is DIFFERENCE IS GOOD for 255 good DATA
	xcall _DEBOUNCE_ERROR2_4
	.dbline 1000
; 	PROCESS_SAMPLE78_COMPARE();				   // if ERROR4 occurs than adjust RESET_VECTOR
	xcall _PROCESS_SAMPLE78_COMPARE
	.dbline 1002
; 	
; 	PROCESS_GROUP_COMPARE1();					   // check if group select has changed
	xcall _PROCESS_GROUP_COMPARE1
	.dbline 1004
; 	
; 	PROCESS_HD_SD_COMPARE();					   // check if HD or SD has changed
	xcall _PROCESS_HD_SD_COMPARE
	.dbline 1006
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
	.dbline 1040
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
	.dbline 1042
; 	
; 	PROCESS_HD_SD_COMPARE();					   // check if HD or SD has changed
	xcall _PROCESS_HD_SD_COMPARE
	.dbline 1044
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
	.dbline 1049
; 	
; 	/*************************************************************/
; 	
; 	// UPDATE THE LEDS ON THE FRONT DISPLAY
; 	NO_LOCK_CHIRP();						       // for chirping audio leds for no lock
	xcall _NO_LOCK_CHIRP
	.dbline 1050
; 	METADATA_CHIRP();							   // for chirping metadata leds for E and DD
	xcall _METADATA_CHIRP
	.dbline 1051
; 	REFRESH_LEDS();							       // refresh the front panel leds
	xcall _REFRESH_LEDS
	.dbline 1056
; 	
; 	//SPI_translation();							   //this routine translates the data for the SPI
; 	//Metadata_translation();						   //this routine translates the metadata
;     
; 	WDR();
	wdr
	.dbline 1058
; 	
; 	CAN_FUNCTIONS();
	xcall _CAN_FUNCTIONS
	.dbline 1059
; 	}
L144:
	.dbline 915
	xjmp L143
X79:
	.dbline -2
L135:
	.dbline 0 ; func end
	adiw R28,7
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\workingV1\v100w.c
_aes4_lock::
	.blkb 1
	.dbsym e aes4_lock _aes4_lock c
_aes3_lock::
	.blkb 1
	.dbsym e aes3_lock _aes3_lock c
_aes2_lock::
	.blkb 1
	.dbsym e aes2_lock _aes2_lock c
_aes1_lock::
	.blkb 1
	.dbsym e aes1_lock _aes1_lock c
_sdi_format::
	.blkb 1
	.dbsym e sdi_format _sdi_format c
; }
; 
