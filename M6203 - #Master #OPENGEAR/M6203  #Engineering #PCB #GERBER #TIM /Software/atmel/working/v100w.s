	.module v100w.c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\v100w.c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\v100w.c
_no_lock_counter::
	.blkb 2
	.area idata
	.word 600
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\v100w.c
	.dbsym e no_lock_counter _no_lock_counter i
_audio_leds_on::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\v100w.c
	.dbsym e audio_leds_on _audio_leds_on c
_metadata_counter::
	.blkb 2
	.area idata
	.word 300
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\v100w.c
	.dbsym e metadata_counter _metadata_counter i
_mod_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\v100w.c
	.dbsym e mod_address _mod_address c
_slot_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\v100w.c
	.dbsym e slot_address _slot_address c
_pslot_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\v100w.c
	.dbsym e pslot_address _pslot_address c
_output1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\v100w.c
	.dbsym e output1 _output1 c
_output2::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\v100w.c
	.dbsym e output2 _output2 c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\v100w.c
	.dbfunc e wait _wait fV
;           time -> R16,R17
	.even
_wait::
	.dbline -1
	.dbline 205
; //ICC-AVR V7 
; // Target : AT90CAN128 VIA ATMEGA128 WIZARD
; // Crystal: 8.0000Mhz
; // PRODUCT: OPEN GEAR (M6203A)
; // DATE: AUGUST 21, 2007
; // VERSION: PROTOTYPE
; 
; //#include <iom128v.h>
; #include <ioCAN128v.h>
; #include <macros.h>
; #include <eeprom.h>		//The EEPROM read and write functions
; #include "common.h"
; #include "M62xx.h"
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
; 
; unsigned char mod_address = 0;
; 
; unsigned char slot_address = 0, pslot_address = 0;
; unsigned char sdi_format, aes1_lock, aes2_lock, aes3_lock, aes4_lock;
; unsigned char output1  = 0, output2 = 0;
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
; extern unsigned char poutput1, poutput2;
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
; extern void PARAMETER_UPDATE(void);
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
; extern void READ_GS2975_STATUS(void);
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
; extern void timer0_init(void);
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
	.dbline 206
; 	while(time){
	.dbline 207
; 		WDR();
	wdr
	.dbline 208
; 		time--;
	subi R16,1
	sbci R17,0
	.dbline 209
; 		}
L5:
	.dbline 206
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
	.dbline 216
; 			  
; }	 
; /**************************************************************/
; 
; /*********************************************************************/
; void port_init(void)
; {
	.dbline 217
;  PORTA = 0xFF;		//Altera 0 through 7
	ldi R24,255
	out 0x2,R24
	.dbline 218
;  DDRA  = 0xC1;
	ldi R24,193
	out 0x1,R24
	.dbline 220
; 
;  PORTB = 0xFF; 		
	ldi R24,255
	out 0x5,R24
	.dbline 221
;  DDRB  = 0xFF;
	out 0x4,R24
	.dbline 223
;  
;  PORTC = 0x01;		//Altera 8 through 15
	ldi R24,1
	out 0x8,R24
	.dbline 224
;  DDRC = 0x01;
	out 0x7,R24
	.dbline 226
;  
;  PORTD = 0x01;
	out 0xb,R24
	.dbline 227
;  DDRD  = 0x11;
	ldi R24,17
	out 0xa,R24
	.dbline 229
; 
;  PORTE = 0x02;
	ldi R24,2
	out 0xe,R24
	.dbline 230
;  DDRE  = 0x66;		//bit 1 tx output
	ldi R24,102
	out 0xd,R24
	.dbline 232
; 
;  PORTF = 0x08;
	ldi R24,8
	out 0x11,R24
	.dbline 233
;  DDRF  = 0x0C;
	ldi R24,12
	out 0x10,R24
	.dbline 235
; 
;  PORTG = 0x10;
	ldi R24,16
	out 0x14,R24
	.dbline 236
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
	.dbline 242
; }
; /***********************************************************/
; //Watchdog initialize
; // prescale: 16K 
; void watchdog_init(void)
; {
	.dbline 243
;  WDR(); //this prevents a timout on enabling
	wdr
	.dbline 244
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
	.dbline 249
; }
; /************************************************************/
; //call this routine to initialize all peripherals
; void initialization(void)
; {
	.dbline 251
;  //stop errant interrupts until set up
;  CLI(); //disable all interrupts
	cli
	.dbline 253
;  //XDIV  = 0x00; //xtal divider
;  XMCRA = 0x00; //external memory
	clr R2
	sts 116,R2
	.dbline 254
;  port_init();
	xcall _port_init
	.dbline 255
;  watchdog_init();
	xcall _watchdog_init
	.dbline 256
;  adc_init();
	xcall _adc_init
	.dbline 258
;  
;  MCUCR = 0x00;
	clr R2
	out 0x35,R2
	.dbline 259
;  EICRA = 0x00; //extended ext ints
	sts 105,R2
	.dbline 260
;  EICRB = 0x00; //extended ext ints
	sts 106,R2
	.dbline 261
;  EIMSK = 0x00;
	out 0x1d,R2
	.dbline 262
;  TIMSK0 = 0x00; //timer interrupt sources
	sts 110,R2
	.dbline 263
;  TIMSK1 = 0x00; //timer interrupt sources
	sts 111,R2
	.dbline 264
;  TIMSK2 = 0x00; //timer interrupt sources
	sts 112,R2
	.dbline 265
;  TIMSK3 = 0x00; //timer interrupt sources
	sts 113,R2
	.dbline 267
; // ETIMSK = 0x00; //extended timer interrupt sources
;  SEI(); //re-enable interrupts
	sei
	.dbline 270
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
	.dbline 288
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
	.dbline 289
;  LOCK_LED_OFF;
	cbi 0x5,0
	.dbline 290
;  NO_LOCK_LED_OFF;
	cbi 0x5,4
	.dbline 291
;  COM_ACTIVITY_LED_OFF;
	cbi 0x14,0
	.dbline 292
;  ERROR_LED_OFF;
	cbi 0xe,6
	.dbline 293
;  COM_ERROR_LED_OFF;
	cbi 0x5,7
	.dbline 294
;  BYPASS_MODE_OFF;
	cbi 0x2,0
	.dbline 295
;  DDO_MUTE_DISABLED;
	sbi 0x2,6
	.dbline 296
;  DATA_NOT_CLOCK_ENABLED;
	sbi 0x2,7
	.dbline 298
;  
;  SR_270_LED_OFF;
	cbi 0x5,1
	.dbline 299
;  SR_1G5_LED_OFF;
	cbi 0x5,2
	.dbline 300
;  SR_3G0_LED_OFF;
	cbi 0x5,3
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
	.dbline 343
;  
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
;  if (sd_hd == SD)
;  	if (ss == SR_270){
; 	   SR_270_LED_ON;
; 	   SR_1G5_LED_OFF;
; 	   SR_3G0_LED_OFF;
; 	   
; 	   }
; 	else{
; 		NO_LOCK_LED_ON;
; 		LOCK_LED_OFF;
; 		
; 			
; }
; /*****************************************************/
; // USEFUL SUBROUTINES
; /*****************************************************/
; unsigned char INVERT_DATA(unsigned char data)
; {
	.dbline 346
;  unsigned char i;
;  
;  i = data ^ 0xFF;				   //invert data
	ldi R24,255
	ldi R25,0
	mov R10,R16
	clr R11
	eor R10,R24
	eor R11,R25
	.dbline 348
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
	.dbline 352
; }  
; /*****************************************************************/
; unsigned char MIRROR(unsigned char data)
; {
	.dbline 355
;  unsigned char data1;
;  
;  if ((data & BIT0) == 0)	  // moving bit 0
	sbrc R16,0
	rjmp L13
X1:
	.dbline 356
;  	data1 &= ~BIT7;
	andi R20,127
	xjmp L14
L13:
	.dbline 358
;  else
;  	data1 |= BIT7;
	ori R20,128
L14:
	.dbline 360
; 
;  if ((data & BIT1) == 0)	  // moving bit 1
	sbrc R16,1
	rjmp L15
X2:
	.dbline 361
;  	data1 &= ~BIT6;
	andi R20,191
	xjmp L16
L15:
	.dbline 363
;  else
;  	data1 |= BIT6;
	ori R20,64
L16:
	.dbline 365
; 	
;  if ((data & BIT2) == 0)	  // moving bit 2
	sbrc R16,2
	rjmp L17
X3:
	.dbline 366
;  	data1 &= ~BIT5;
	andi R20,223
	xjmp L18
L17:
	.dbline 368
;  else
;  	data1 |= BIT5;
	ori R20,32
L18:
	.dbline 370
; 	
;  if ((data & BIT3) == 0)	  // moving bit 3
	sbrc R16,3
	rjmp L19
X4:
	.dbline 371
;  	data1 &= ~BIT4;
	andi R20,239
	xjmp L20
L19:
	.dbline 373
;  else
;  	data1 |= BIT4;
	ori R20,16
L20:
	.dbline 375
; 
;  if ((data & BIT4) == 0)	  // moving bit 4
	sbrc R16,4
	rjmp L21
X5:
	.dbline 376
;  	data1 &= ~BIT3;
	andi R20,247
	xjmp L22
L21:
	.dbline 378
;  else
;  	data1 |= BIT3;
	ori R20,8
L22:
	.dbline 380
; 	
;  if ((data & BIT5) == 0)	  // moving bit 5
	sbrc R16,5
	rjmp L23
X6:
	.dbline 381
;  	data1 &= ~BIT2;
	andi R20,251
	xjmp L24
L23:
	.dbline 383
;  else
;  	data1 |= BIT2;
	ori R20,4
L24:
	.dbline 385
; 
; if ((data & BIT6) == 0)	  	  // moving bit 6
	sbrc R16,6
	rjmp L25
X7:
	.dbline 386
;  	data1 &= ~BIT1;
	andi R20,253
	xjmp L26
L25:
	.dbline 388
;  else
;  	data1 |= BIT1;
	ori R20,2
L26:
	.dbline 390
; 
;  if ((data & BIT7) == 0)	  // moving bit 7
	sbrc R16,7
	rjmp L27
X8:
	.dbline 391
;  	data1 &= ~BIT0;
	andi R20,254
	xjmp L28
L27:
	.dbline 393
;  else
;  	data1 |= BIT0;
	ori R20,1
L28:
	.dbline 395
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
	.dbline 400
; }
; /**************************************************************/
; /*************************************************************************/
; void NO_LOCK_CHIRP(void)
; {
	.dbline 401
;  if (!no_lock_counter){
	lds R2,_no_lock_counter
	lds R3,_no_lock_counter+1
	tst R2
	brne L30
	tst R3
	brne L30
X9:
	.dbline 401
	.dbline 402
;   	if (audio_leds_on){
	lds R2,_audio_leds_on
	tst R2
	breq L32
X10:
	.dbline 402
	.dbline 403
; 	   audio_leds_on = NO;
	clr R2
	sts _audio_leds_on,R2
	.dbline 404
; 	   no_lock_counter = NO_LOCK_CHIRP_CONSTANT_OFF;
	ldi R24,600
	ldi R25,2
	sts _no_lock_counter+1,R25
	sts _no_lock_counter,R24
	.dbline 405
; 	   }
	xjmp L31
L32:
	.dbline 406
; 	else{
	.dbline 407
; 	   audio_leds_on = YES;
	ldi R24,1
	sts _audio_leds_on,R24
	.dbline 408
; 	   no_lock_counter = NO_LOCK_CHIRP_CONSTANT_ON;
	ldi R24,100
	ldi R25,0
	sts _no_lock_counter+1,R25
	sts _no_lock_counter,R24
	.dbline 409
; 	   }
	.dbline 410
; 	}
	xjmp L31
L30:
	.dbline 412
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
	.dbfunc e main _main fV
	.even
_main::
	.dbline -1
	.dbline 816
; }
; /*************************************************************************
; void METADATA_CHIRP(void)
; {
;  if (!metadata_counter){
;   	metadata_counter = METADATA_CHIRP_CONSTANT;
; 	if (format_alternate == DOLBY_AC3){
; 	   format_alternate = DOLBY_E;
; 	   }
; 	else{
; 	   format_alternate = DOLBY_AC3;
; 	   }
; 	}
;  else
;  	metadata_counter--;
; }
; /*************************************************************************
; void REFRESH_LEDS(void)
; {
;  unsigned char no1_set = NO;
;  
;  DD_located = NO;
;  E_located = NO;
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
; 
;  // if both Dolby AC3 and Dolby E are present than alternate leds to reflect where
;  // the compressed audio is located.
;  if ((aes1_led == DOLBY_AC3) || (aes2_led == DOLBY_AC3) || (aes3_led == DOLBY_AC3) || (aes4_led == DOLBY_AC3))
;  	//DD_LED_ON;
; 	DD_located = YES;
;  else
; // 	DD_LED_OFF;
; 	NOP();
; 	
; 
;  if ((aes1_led == DOLBY_E) || (aes2_led == DOLBY_E) || (aes3_led == DOLBY_E) || (aes4_led == DOLBY_E))
;  	//E_LED_ON;
; 	E_located = YES;
;  else
; // 	E_LED_OFF;
; 	NOP();
; 	
; 
;  // PROCESS AES 1 LED
;  if (AUDIO1 != NO){
;   if (aes1_led != PCM){
;  	if ((E_located == NO) && (DD_located == NO)){
; 	   AES1_LED_ON;
; 	   DOLBY1_LED_OFF;
; 	   aes1_lock = LOCK;
; 	   }
; 	else if (aes1_led == DOLBY_AC3){
; 	   	  AES1_LED_ON;
; 		  aes1_lock = DOLBY;
; 		  if (format_alternate == DOLBY_AC3){
; 		  	 //AES1_LED_ON;
; 			 DOLBY1_LED_ON;
; 			 //DD_LED_ON;
; 			 }
; 		  else if (format_alternate == DOLBY_E){
; 		  	 //AES1_LED_OFF;
; 			 DOLBY1_LED_ON;
; 			 //DD_LED_OFF;
; 			 }
; 		  }
; 	else if (aes1_led == DOLBY_E){
; 	   	  AES1_LED_ON;
; 		  aes1_lock = DOLBY;
; 		  //no1_set = YES;
; 		  if (format_alternate == DOLBY_E){
; 		  	 //AES1_LED_ON;
; 			 DOLBY1_LED_ON;
; 			 //E_LED_ON;
; 			 }
; 		  else if (format_alternate == DOLBY_AC3){
; 		  	 //AES1_LED_OFF;
; 			 DOLBY1_LED_ON;
; 			 //E_LED_OFF;
; 			 }
; 		  }
; 	 }
;   else{
;  	//AES1_LED_OFF;
; 	aes1_lock = LOCK;
; 	AES1_LED_ON;
; 	DOLBY1_LED_OFF;
;     }
;    }
;  else{
;   aes1_lock = NO_LOCK;
;   AES1_LED_OFF;
;   DOLBY1_LED_OFF;
;   }
;     
; 	
;  // PROCESS AES 2 LED
;  if (AUDIO2 != NO){
;   if (aes2_led != PCM){
;  	if ((E_located == NO) && (DD_located == NO)){
; 	   aes2_lock = LOCK;
;   	   AES2_LED_ON;
; 	   DOLBY2_LED_OFF;
; 	   }
; 	else if (aes2_led == DOLBY_AC3){
; 	   	  aes2_lock = DOLBY;
;   		  AES2_LED_ON;
; 		  //if (no1_set == YES)
; 		  	 if (format_alternate == DOLBY_AC3){
; 		  	 	//AES2_LED_ON;
; 				DOLBY2_LED_ON;
; 			 	//DD_LED_ON;
; 			 	}
; 		     else if (format_alternate == DOLBY_E){
; 		  	 	//AES2_LED_OFF;
; 				DOLBY2_LED_ON;
; 			 	//DD_LED_OFF;
; 			 	}
; 		  	}
; 	else if (aes2_led == DOLBY_E){
; 	   	  aes2_lock = DOLBY;
;   		  AES2_LED_ON;
; 		  //if (no1_set == YES)
; 		  	 if (format_alternate == DOLBY_E){
; 		  	 	//AES2_LED_ON;
; 				DOLBY2_LED_ON;
; 			 	//E_LED_ON;
; 			 	}
; 		     else if (format_alternate == DOLBY_AC3){
; 		  	 	//AES2_LED_OFF;
; 				DOLBY2_LED_ON;
; 			 	//E_LED_OFF;
; 			 	}
; 		  	}
; 	}
;   else{
;  	//AES2_LED_OFF;
; 	aes2_lock = LOCK;
;   	AES2_LED_ON;
; 	DOLBY2_LED_OFF;
;     }
;    }
;  else{
;   aes2_lock = NO_LOCK;
;   AES2_LED_OFF;
;   DOLBY2_LED_OFF;
;   }  
; 	
;   // PROCESS AES 3 LED
;  if (AUDIO3 != NO){
;   if (aes3_led != PCM){
;  	if ((E_located == NO) && (DD_located == NO)){
; 	   aes3_lock = LOCK;
;   	   AES3_LED_ON;
; 	   DOLBY3_LED_OFF;
; 	   }
; 	else if (aes3_led == DOLBY_AC3){
; 	   	  aes3_lock = DOLBY;
;   		  AES3_LED_ON;
; 		  //if (no1_set == YES)
; 		  	 if (format_alternate == DOLBY_AC3){
; 		  	 	//AES3_LED_ON;
; 				DOLBY3_LED_ON;
; 			 	//DD_LED_ON;
; 			 	}
; 		     else if (format_alternate == DOLBY_E){
; 		  	 	//AES3_LED_OFF;
; 				DOLBY3_LED_ON;
; 			 	//DD_LED_OFF;
; 			 	}
; 		  	}
; 	else if (aes3_led == DOLBY_E){
; 	   	  aes3_lock = DOLBY;
;   		  AES3_LED_ON;
; 		  //if (no1_set == YES)
; 		  	 if (format_alternate == DOLBY_E){
; 		  	 	//AES3_LED_ON;
; 				DOLBY3_LED_ON;
; 			 	//E_LED_ON;
; 			 	}
; 		     else if (format_alternate == DOLBY_AC3){
; 		  	 	//AES3_LED_OFF;
; 				DOLBY3_LED_ON;
; 			 	//E_LED_OFF;
; 			 	}
; 		  	}
; 	}
;   else{
;  	//AES3_LED_OFF;
; 	aes3_lock = LOCK;
;   	AES3_LED_ON;
; 	DOLBY3_LED_OFF;
;     }
;    }
;  else{
;   aes3_lock = NO_LOCK;
;   AES3_LED_OFF;
;   DOLBY3_LED_OFF;
;   }  
; 	
;  // PROCESS AES 4 LED
;  if (AUDIO4 != NO){
;   if (aes4_led != PCM){
;  	if ((E_located == NO) && (DD_located == NO)){
; 	   aes4_lock = LOCK;
;   	   AES4_LED_ON;
; 	   DOLBY4_LED_OFF;
; 	   }
; 	else if (aes4_led == DOLBY_AC3){
; 	   	  aes4_lock = DOLBY;
;   		  AES4_LED_ON;
; 		  //if (no1_set == YES)
; 		  	 if (format_alternate == DOLBY_AC3){
; 		  	 	//AES4_LED_ON;
; 				DOLBY4_LED_ON;
; 			 	//DD_LED_ON;
; 			 	}
; 		     else if (format_alternate == DOLBY_E){
; 		  	 	//AES4_LED_OFF;
; 				DOLBY4_LED_ON;
; 			 	//DD_LED_OFF;
; 			 	}
; 		  	}
; 	else if (aes4_led == DOLBY_E){
; 	   	  aes4_lock = DOLBY;
;   		  AES4_LED_ON;
; 		  //if (no1_set == YES)
; 		  	 if (format_alternate == DOLBY_E){
; 		  	 	//AES4_LED_ON;
; 				DOLBY4_LED_ON;
; 			 	//E_LED_ON;
; 			 	}
; 		     else if (format_alternate == DOLBY_AC3){
; 		  	 	//AES4_LED_OFF;
; 				DOLBY4_LED_ON;
; 			 	//E_LED_OFF;
; 			 	}
; 		  	}
; 	}
;   else{
;  	//AES4_LED_OFF;
; 	aes4_lock = LOCK;
;   	AES4_LED_ON;
; 	DOLBY4_LED_OFF;
;     }
;    }
;  else{
;   aes4_lock = NO_LOCK;
;   AES4_LED_OFF;
;   DOLBY4_LED_OFF;
;   }
;     	
;  
;  // if both Dolby AC3 and Dolby E are present than alternate leds to reflect where
;  // the compressed audio is located.
;  if (!(E_located && DD_located)){
;  	if ((aes1_led == DOLBY_AC3) || (aes2_led == DOLBY_AC3) || (aes3_led == DOLBY_AC3) || (aes4_led == DOLBY_AC3))
;  	   //DD_LED_ON;
; 	   NOP();
;     else
;  	   //DD_LED_OFF;
; 	   NOP();
; 	   
;  	if ((aes1_led == DOLBY_E) || (aes2_led == DOLBY_E) || (aes3_led == DOLBY_E) || (aes4_led == DOLBY_E))
;  	   //E_LED_ON;
; 	   NOP();
;  	else
;  	   //E_LED_OFF;
; 	   NOP();
; 	}
; }
; 
; 
; /****************************************************/
; // MAIN
; /****************************************************/
; void main()
; {
	.dbline 817
;  initialization();
	xcall _initialization
	.dbline 818
;  DATA_INITIALIZATION();
	xcall _DATA_INITIALIZATION
	.dbline 820
;  
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 832
;  
;  //ALTERA_RESET(1000);
;  //DOLBY_INITIALIZATION();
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
	brne L35
X11:
	.dbline 833
;  	board_revision = SPACE;
	ldi R24,32
	sts _board_revision,R24
	xjmp L38
L35:
	.dbline 835
;  else
;  	board_revision = 0x30 + READ_BOARD_ISSUE(BOARD_ISSUE_ADDRESS);
	ldi R16,2
	xcall _READ_BOARD_ISSUE
	mov R24,R16
	subi R24,208    ; addi 48
	sts _board_revision,R24
	xjmp L38
L37:
	.dbline 837
;     
;  while (counter != 0){
	.dbline 838
;  	   WDR();
	wdr
	.dbline 839
; 	   AD_CONVERTER_SETUP();
	xcall _AD_CONVERTER_SETUP
	.dbline 840
; 	   slot_address = ADDRESS_TABLE(ad_result);
	lds R16,_ad_result
	lds R17,_ad_result+1
	xcall _ADDRESS_TABLE
	mov R10,R16
	sts _slot_address,R10
	.dbline 842
; 		
; 	   if (slot_address != pslot_address)
	lds R2,_pslot_address
	cp R16,R2
	breq L40
X12:
	.dbline 843
; 		   counter = COUNTER_CONSTANT;
	ldi R24,3
	sts _counter,R24
L40:
	.dbline 844
; 	   pslot_address = slot_address;
	lds R2,_slot_address
	sts _pslot_address,R2
	.dbline 845
; 	   }
L38:
	.dbline 837
	lds R2,_counter
	tst R2
	brne L37
X13:
	.dbline 848
; 	   
; //   slot_address = 10;
;    mod_address = moduleAddress(slot_address);
	lds R24,_slot_address
	subi R24,240    ; addi 16
	sts _mod_address,R24
	.dbline 849
;    CANinit();
	xcall _CANinit
	.dbline 850
;    DATA_SETUP();
	xcall _DATA_SETUP
	xjmp L43
L42:
	.dbline 855
;       
;    //if ((DOLBY_INSTALLED) != NO)
;    //	  Dolby_card_installed = YES;
; 	  
;  while(1){
	.dbline 857
; 
; 	WDR();
	wdr
	.dbline 860
; 	
; 	//read GS2975 status bits  
;  	READ_GS2975_STATUS();
	xcall _READ_GS2975_STATUS
	.dbline 863
; 	
; 	//LOCK STATUS 
;  	PROCESS_SDI_LOCK_STATUS();
	xcall _PROCESS_SDI_LOCK_STATUS
	.dbline 865
; 	
; 	wait(1000);
	ldi R16,1000
	ldi R17,3
	xcall _wait
	.dbline 867
; 	
; 	CAN_FUNCTIONS();
	xcall _CAN_FUNCTIONS
	.dbline 868
; 	}
L43:
	.dbline 855
	xjmp L42
X14:
	.dbline -2
L34:
	.dbline 0 ; func end
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\v100w.c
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
