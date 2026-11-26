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
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\working\v100w.c
	.dbfunc e wait _wait fV
;           time -> R16,R17
	.even
_wait::
	.dbline -1
	.dbline 151
; //ICC-AVR V7 
; // Target : AT90CAN128 VIA ATMEGA128 WIZARD
; // Crystal: 8.0000Mhz
; // PRODUCT: OPEN GEAR (M6202A)
; // DATE: AUGUST 28, 2006
; // VERSION: PROTOTYPE
; 
; //#include <iom128v.h>
; #include <ioCAN128v.h>
; #include <macros.h>
; #include "common.h"
; #include "M62xx.h"
; 
; // DECLARATIONS
; 
; unsigned int no_lock_counter = NO_LOCK_CHIRP_CONSTANT_OFF;
; unsigned char audio_leds_on = YES;
; unsigned int metadata_counter = METADATA_CHIRP_CONSTANT;
; unsigned char format_alternate = DOLBY_AC3;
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
; 
; // from D6201A.c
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
; 
; /**************************************************/
; //  SUBROUTINES
; /**************************************************/
; /****************************************************************/
; /*	This section for initialization and useful subroutines  	*/
; /****************************************************************/
; void wait(int time)
; {
	xjmp L3
L2:
	.dbline 152
; 	while(time){
	.dbline 153
; 		WDR();
	wdr
	.dbline 154
; 		time--;
	subi R16,1
	sbci R17,0
	.dbline 155
; 		}
L3:
	.dbline 152
	cpi R16,0
	cpc R16,R17
	brne L2
X0:
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbsym r time 16 I
	.dbend
	.dbfunc e port_init _port_init fV
	.even
_port_init::
	.dbline -1
	.dbline 162
; 			  
; }	 
; /**************************************************************/
; 
; /*********************************************************************/
; void port_init(void)
; {
	.dbline 163
;  PORTA = 0xBF;		//Altera 0 through 7
	ldi R24,191
	out 0x2,R24
	.dbline 164
;  DDRA  = 0xBF;
	out 0x1,R24
	.dbline 166
; 
;  PORTB = 0xFF; 		
	ldi R24,255
	out 0x5,R24
	.dbline 167
;  DDRB  = 0xFF;
	out 0x4,R24
	.dbline 169
;  
;  PORTC = 0x01;		//Altera 8 through 15
	ldi R24,1
	out 0x8,R24
	.dbline 170
;  DDRC = 0x01;
	out 0x7,R24
	.dbline 172
;  
;  PORTD = 0x01;
	out 0xb,R24
	.dbline 173
;  DDRD  = 0x01;
	out 0xa,R24
	.dbline 175
; 
;  PORTE = 0x02;
	ldi R24,2
	out 0xe,R24
	.dbline 176
;  DDRE  = 0x66;		//bit 1 tx output
	ldi R24,102
	out 0xd,R24
	.dbline 178
; 
;  PORTF = 0x08;
	ldi R24,8
	out 0x11,R24
	.dbline 179
;  DDRF  = 0x0C;
	ldi R24,12
	out 0x10,R24
	.dbline 181
; 
;  PORTG = 0x10;
	ldi R24,16
	out 0x14,R24
	.dbline 182
;  DDRG  = 0x17;
	ldi R24,23
	out 0x13,R24
	.dbline -2
L5:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e watchdog_init _watchdog_init fV
	.even
_watchdog_init::
	.dbline -1
	.dbline 188
; }
; /***********************************************************/
; //Watchdog initialize
; // prescale: 16K 
; void watchdog_init(void)
; {
	.dbline 189
;  WDR(); //this prevents a timout on enabling
	wdr
	.dbline 190
;  WDTCR = 0x08; //WATCHDOG ENABLED - dont forget to issue WDRs
	ldi R24,8
	sts 96,R24
	.dbline -2
L6:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e initialization _initialization fV
	.even
_initialization::
	.dbline -1
	.dbline 195
; }
; /************************************************************/
; //call this routine to initialize all peripherals
; void initialization(void)
; {
	.dbline 197
;  //stop errant interrupts until set up
;  CLI(); //disable all interrupts
	cli
	.dbline 199
;  //XDIV  = 0x00; //xtal divider
;  XMCRA = 0x00; //external memory
	clr R2
	sts 116,R2
	.dbline 200
;  port_init();
	xcall _port_init
	.dbline 201
;  watchdog_init();
	xcall _watchdog_init
	.dbline 203
; 
;  MCUCR = 0x00;
	clr R2
	out 0x35,R2
	.dbline 204
;  EICRA = 0x00; //extended ext ints
	sts 105,R2
	.dbline 205
;  EICRB = 0x00; //extended ext ints
	sts 106,R2
	.dbline 206
;  EIMSK = 0x00;
	out 0x1d,R2
	.dbline 207
;  TIMSK1 = 0x00; //timer interrupt sources
	sts 111,R2
	.dbline 208
;  TIMSK2 = 0x00; //timer interrupt sources
	sts 112,R2
	.dbline 209
;  TIMSK3 = 0x00; //timer interrupt sources
	sts 113,R2
	.dbline 211
; // ETIMSK = 0x00; //extended timer interrupt sources
;  SEI(); //re-enable interrupts
	sei
	.dbline -2
L7:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e DATA_INITIALIZATION _DATA_INITIALIZATION fV
	.even
_DATA_INITIALIZATION::
	.dbline -1
	.dbline 221
;  //all peripherals are now initialized
; }
; /****************************************************/
; //  CS8416 SUBROUTINES
; /****************************************************/
; /*****************************************************/
; // COMMON SUBROUTINES
; /*****************************************************/
; void DATA_INITIALIZATION(void)
; {
	.dbline 222
;  DOLBY1_LED_OFF;
	cbi 0x5,4
	.dbline 223
;  DOLBY2_LED_OFF;
	cbi 0x5,5
	.dbline 224
;  DOLBY3_LED_OFF;
	cbi 0x5,6
	.dbline 225
;  DOLBY4_LED_OFF;
	cbi 0x14,1
	.dbline 226
;  AES1_LED_OFF;
	cbi 0x5,0
	.dbline 227
;  AES2_LED_OFF;
	cbi 0x5,1
	.dbline 228
;  AES3_LED_OFF;
	cbi 0x5,2
	.dbline 229
;  AES4_LED_OFF;
	cbi 0x5,3
	.dbline 230
;  SD_LED_OFF;
	cbi 0xe,2
	.dbline 231
;  HD_LED_OFF;
	cbi 0xe,5
	.dbline 232
;  COM_ACTIVITY_LED_OFF;
	cbi 0x14,0
	.dbline 233
;  ERROR_LED_OFF;
	cbi 0xe,6
	.dbline 234
;  COM_ERROR_LED_OFF;
	cbi 0x5,7
	.dbline -2
L8:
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
	.dbline 340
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
	.dbline 343
;  unsigned char i;
;  
;  i = data ^ 0xFF;				   //invert data
	ldi R24,255
	ldi R25,0
	mov R10,R16
	clr R11
	eor R10,R24
	eor R11,R25
	.dbline 345
; 
;  return i;
	mov R16,R10
	.dbline -2
L9:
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
	.dbline 349
; }  
; /*****************************************************************/
; unsigned char MIRROR(unsigned char data)
; {
	.dbline 352
;  unsigned char data1;
;  
;  if ((data & BIT0) == 0)	  // moving bit 0
	sbrc R16,0
	rjmp L11
X1:
	.dbline 353
;  	data1 &= ~BIT7;
	andi R20,127
	xjmp L12
L11:
	.dbline 355
;  else
;  	data1 |= BIT7;
	ori R20,128
L12:
	.dbline 357
; 
;  if ((data & BIT1) == 0)	  // moving bit 1
	sbrc R16,1
	rjmp L13
X2:
	.dbline 358
;  	data1 &= ~BIT6;
	andi R20,191
	xjmp L14
L13:
	.dbline 360
;  else
;  	data1 |= BIT6;
	ori R20,64
L14:
	.dbline 362
; 	
;  if ((data & BIT2) == 0)	  // moving bit 2
	sbrc R16,2
	rjmp L15
X3:
	.dbline 363
;  	data1 &= ~BIT5;
	andi R20,223
	xjmp L16
L15:
	.dbline 365
;  else
;  	data1 |= BIT5;
	ori R20,32
L16:
	.dbline 367
; 	
;  if ((data & BIT3) == 0)	  // moving bit 3
	sbrc R16,3
	rjmp L17
X4:
	.dbline 368
;  	data1 &= ~BIT4;
	andi R20,239
	xjmp L18
L17:
	.dbline 370
;  else
;  	data1 |= BIT4;
	ori R20,16
L18:
	.dbline 372
; 
;  if ((data & BIT4) == 0)	  // moving bit 4
	sbrc R16,4
	rjmp L19
X5:
	.dbline 373
;  	data1 &= ~BIT3;
	andi R20,247
	xjmp L20
L19:
	.dbline 375
;  else
;  	data1 |= BIT3;
	ori R20,8
L20:
	.dbline 377
; 	
;  if ((data & BIT5) == 0)	  // moving bit 5
	sbrc R16,5
	rjmp L21
X6:
	.dbline 378
;  	data1 &= ~BIT2;
	andi R20,251
	xjmp L22
L21:
	.dbline 380
;  else
;  	data1 |= BIT2;
	ori R20,4
L22:
	.dbline 382
; 
; if ((data & BIT6) == 0)	  	  // moving bit 6
	sbrc R16,6
	rjmp L23
X7:
	.dbline 383
;  	data1 &= ~BIT1;
	andi R20,253
	xjmp L24
L23:
	.dbline 385
;  else
;  	data1 |= BIT1;
	ori R20,2
L24:
	.dbline 387
; 
;  if ((data & BIT7) == 0)	  // moving bit 7
	sbrc R16,7
	rjmp L25
X8:
	.dbline 388
;  	data1 &= ~BIT0;
	andi R20,254
	xjmp L26
L25:
	.dbline 390
;  else
;  	data1 |= BIT0;
	ori R20,1
L26:
	.dbline 392
; 	
;  return data1;
	mov R16,R20
	.dbline -2
L10:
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
	.dbline 397
; }
; /**************************************************************/
; /*************************************************************************/
; void NO_LOCK_CHIRP(void)
; {
	.dbline 398
;  if (!no_lock_counter){
	lds R2,_no_lock_counter
	lds R3,_no_lock_counter+1
	tst R2
	brne L28
	tst R3
	brne L28
X9:
	.dbline 398
	.dbline 399
;   	if (audio_leds_on){
	lds R2,_audio_leds_on
	tst R2
	breq L30
X10:
	.dbline 399
	.dbline 400
; 	   audio_leds_on = NO;
	clr R2
	sts _audio_leds_on,R2
	.dbline 401
; 	   no_lock_counter = NO_LOCK_CHIRP_CONSTANT_OFF;
	ldi R24,600
	ldi R25,2
	sts _no_lock_counter+1,R25
	sts _no_lock_counter,R24
	.dbline 402
; 	   }
	xjmp L29
L30:
	.dbline 403
; 	else{
	.dbline 404
; 	   audio_leds_on = YES;
	ldi R24,1
	sts _audio_leds_on,R24
	.dbline 405
; 	   no_lock_counter = NO_LOCK_CHIRP_CONSTANT_ON;
	ldi R24,100
	ldi R25,0
	sts _no_lock_counter+1,R25
	sts _no_lock_counter,R24
	.dbline 406
; 	   }
	.dbline 407
; 	}
	xjmp L29
L28:
	.dbline 409
;  else
;  	no_lock_counter--;
	lds R24,_no_lock_counter
	lds R25,_no_lock_counter+1
	sbiw R24,1
	sts _no_lock_counter+1,R25
	sts _no_lock_counter,R24
L29:
	.dbline -2
L27:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e METADATA_CHIRP _METADATA_CHIRP fV
	.even
_METADATA_CHIRP::
	.dbline -1
	.dbline 413
; }
; /*************************************************************************/
; void METADATA_CHIRP(void)
; {
	.dbline 414
;  if (!metadata_counter){
	lds R2,_metadata_counter
	lds R3,_metadata_counter+1
	tst R2
	brne L33
	tst R3
	brne L33
X11:
	.dbline 414
	.dbline 415
;   	metadata_counter = METADATA_CHIRP_CONSTANT;
	ldi R24,300
	ldi R25,1
	sts _metadata_counter+1,R25
	sts _metadata_counter,R24
	.dbline 416
; 	if (format_alternate == DOLBY_AC3){
	lds R24,_format_alternate
	cpi R24,2
	brne L35
X12:
	.dbline 416
	.dbline 417
; 	   format_alternate = DOLBY_E;
	ldi R24,3
	sts _format_alternate,R24
	.dbline 418
; 	   }
	xjmp L34
L35:
	.dbline 419
; 	else{
	.dbline 420
; 	   format_alternate = DOLBY_AC3;
	ldi R24,2
	sts _format_alternate,R24
	.dbline 421
; 	   }
	.dbline 422
; 	}
	xjmp L34
L33:
	.dbline 424
;  else
;  	metadata_counter--;
	lds R24,_metadata_counter
	lds R25,_metadata_counter+1
	sbiw R24,1
	sts _metadata_counter+1,R25
	sts _metadata_counter,R24
L34:
	.dbline -2
L32:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e REFRESH_LEDS _REFRESH_LEDS fV
;        no1_set -> R16
	.even
_REFRESH_LEDS::
	.dbline -1
	.dbline 428
; }
; /*************************************************************************/
; void REFRESH_LEDS(void)
; {
	.dbline 429
;  unsigned char no1_set = NO;
	clr R16
	.dbline 431
;  
;  DD_located = NO;
	clr R2
	sts _DD_located,R2
	.dbline 432
;  E_located = NO;
	sts _E_located,R2
	.dbline 564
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
	breq L42
X13:
	lds R24,_aes2_led
	cpi R24,2
	breq L42
X14:
	lds R24,_aes3_led
	cpi R24,2
	breq L42
X15:
	lds R24,_aes4_led
	cpi R24,2
	brne L38
X16:
L42:
	.dbline 566
;  	//DD_LED_ON;
; 	DD_located = YES;
	ldi R24,1
	sts _DD_located,R24
	xjmp L39
L38:
	.dbline 569
;  else
; // 	DD_LED_OFF;
; 	NOP();
	nop
L39:
	.dbline 572
; 	
; 
;  if ((aes1_led == DOLBY_E) || (aes2_led == DOLBY_E) || (aes3_led == DOLBY_E) || (aes4_led == DOLBY_E))
	lds R24,_aes1_led
	cpi R24,3
	breq L47
X17:
	lds R24,_aes2_led
	cpi R24,3
	breq L47
X18:
	lds R24,_aes3_led
	cpi R24,3
	breq L47
X19:
	lds R24,_aes4_led
	cpi R24,3
	brne L43
X20:
L47:
	.dbline 574
;  	//E_LED_ON;
; 	E_located = YES;
	ldi R24,1
	sts _E_located,R24
	xjmp L44
L43:
	.dbline 577
;  else
; // 	E_LED_OFF;
; 	NOP();
	nop
L44:
	.dbline 581
; 	
; 
;  // PROCESS AES 1 LED
;  if (AUDIO1 != NO){
	lds R2,_AUDIO1
	tst R2
	breq L48
X21:
	.dbline 581
	.dbline 582
;   if (aes1_led != PCM){
	lds R2,_aes1_led
	tst R2
	breq L50
X22:
	.dbline 582
	.dbline 583
;  	if ((E_located == NO) && (DD_located == NO)){
	lds R2,_E_located
	tst R2
	brne L52
X23:
	lds R2,_DD_located
	tst R2
	brne L52
X24:
	.dbline 583
	.dbline 584
; 	   AES1_LED_ON;
	sbi 0x5,0
	.dbline 585
; 	   DOLBY1_LED_OFF;
	cbi 0x5,4
	.dbline 586
; 	   }
	xjmp L49
L52:
	.dbline 587
; 	else if (aes1_led == DOLBY_AC3){
	lds R24,_aes1_led
	cpi R24,2
	brne L54
X25:
	.dbline 587
	.dbline 588
; 	   	  AES1_LED_ON;
	sbi 0x5,0
	.dbline 589
; 		  if (format_alternate == DOLBY_AC3){
	lds R24,_format_alternate
	cpi R24,2
	brne L56
X26:
	.dbline 589
	.dbline 591
; 		  	 //AES1_LED_ON;
; 			 DOLBY1_LED_ON;
	sbi 0x5,4
	.dbline 593
; 			 //DD_LED_ON;
; 			 }
	xjmp L49
L56:
	.dbline 594
; 		  else if (format_alternate == DOLBY_E){
	lds R24,_format_alternate
	cpi R24,3
	brne L49
X27:
	.dbline 594
	.dbline 596
; 		  	 //AES1_LED_OFF;
; 			 DOLBY1_LED_ON;
	sbi 0x5,4
	.dbline 598
; 			 //DD_LED_OFF;
; 			 }
	.dbline 599
; 		  }
	xjmp L49
L54:
	.dbline 600
; 	else if (aes1_led == DOLBY_E){
	lds R24,_aes1_led
	cpi R24,3
	brne L49
X28:
	.dbline 600
	.dbline 601
; 	   	  AES1_LED_ON;
	sbi 0x5,0
	.dbline 603
; 		  //no1_set = YES;
; 		  if (format_alternate == DOLBY_E){
	lds R24,_format_alternate
	cpi R24,3
	brne L62
X29:
	.dbline 603
	.dbline 605
; 		  	 //AES1_LED_ON;
; 			 DOLBY1_LED_ON;
	sbi 0x5,4
	.dbline 607
; 			 //E_LED_ON;
; 			 }
	xjmp L49
L62:
	.dbline 608
; 		  else if (format_alternate == DOLBY_AC3){
	lds R24,_format_alternate
	cpi R24,2
	brne L49
X30:
	.dbline 608
	.dbline 610
; 		  	 //AES1_LED_OFF;
; 			 DOLBY1_LED_ON;
	sbi 0x5,4
	.dbline 612
; 			 //E_LED_OFF;
; 			 }
	.dbline 613
; 		  }
	.dbline 614
; 	 }
	xjmp L49
L50:
	.dbline 615
;   else{
	.dbline 617
;  	//AES1_LED_OFF;
; 	AES1_LED_ON;
	sbi 0x5,0
	.dbline 618
; 	DOLBY1_LED_OFF;
	cbi 0x5,4
	.dbline 619
;     }
	.dbline 620
;    }
	xjmp L49
L48:
	.dbline 621
;  else{
	.dbline 622
;   AES1_LED_OFF;
	cbi 0x5,0
	.dbline 623
;   DOLBY1_LED_OFF;
	cbi 0x5,4
	.dbline 624
;   }
L49:
	.dbline 628
;     
; 	
;  // PROCESS AES 2 LED
;  if (AUDIO2 != NO){
	lds R2,_AUDIO2
	tst R2
	breq L66
X31:
	.dbline 628
	.dbline 629
;   if (aes2_led != PCM){
	lds R2,_aes2_led
	tst R2
	breq L68
X32:
	.dbline 629
	.dbline 630
;  	if ((E_located == NO) && (DD_located == NO)){
	lds R2,_E_located
	tst R2
	brne L70
X33:
	lds R2,_DD_located
	tst R2
	brne L70
X34:
	.dbline 630
	.dbline 631
; 	   AES2_LED_ON;
	sbi 0x5,1
	.dbline 632
; 	   DOLBY2_LED_OFF;
	cbi 0x5,5
	.dbline 633
; 	   }
	xjmp L67
L70:
	.dbline 634
; 	else if (aes2_led == DOLBY_AC3){
	lds R24,_aes2_led
	cpi R24,2
	brne L72
X35:
	.dbline 634
	.dbline 635
; 	   	  AES2_LED_ON;
	sbi 0x5,1
	.dbline 637
; 		  //if (no1_set == YES)
; 		  	 if (format_alternate == DOLBY_AC3){
	lds R24,_format_alternate
	cpi R24,2
	brne L74
X36:
	.dbline 637
	.dbline 639
; 		  	 	//AES2_LED_ON;
; 				DOLBY2_LED_ON;
	sbi 0x5,5
	.dbline 641
; 			 	//DD_LED_ON;
; 			 	}
	xjmp L67
L74:
	.dbline 642
; 		     else if (format_alternate == DOLBY_E){
	lds R24,_format_alternate
	cpi R24,3
	brne L67
X37:
	.dbline 642
	.dbline 644
; 		  	 	//AES2_LED_OFF;
; 				DOLBY2_LED_ON;
	sbi 0x5,5
	.dbline 646
; 			 	//DD_LED_OFF;
; 			 	}
	.dbline 647
; 		  	}
	xjmp L67
L72:
	.dbline 648
; 	else if (aes2_led == DOLBY_E){
	lds R24,_aes2_led
	cpi R24,3
	brne L67
X38:
	.dbline 648
	.dbline 649
; 	   	  AES2_LED_ON;
	sbi 0x5,1
	.dbline 651
; 		  //if (no1_set == YES)
; 		  	 if (format_alternate == DOLBY_E){
	lds R24,_format_alternate
	cpi R24,3
	brne L80
X39:
	.dbline 651
	.dbline 653
; 		  	 	//AES2_LED_ON;
; 				DOLBY2_LED_ON;
	sbi 0x5,5
	.dbline 655
; 			 	//E_LED_ON;
; 			 	}
	xjmp L67
L80:
	.dbline 656
; 		     else if (format_alternate == DOLBY_AC3){
	lds R24,_format_alternate
	cpi R24,2
	brne L67
X40:
	.dbline 656
	.dbline 658
; 		  	 	//AES2_LED_OFF;
; 				DOLBY2_LED_ON;
	sbi 0x5,5
	.dbline 660
; 			 	//E_LED_OFF;
; 			 	}
	.dbline 661
; 		  	}
	.dbline 662
; 	}
	xjmp L67
L68:
	.dbline 663
;   else{
	.dbline 665
;  	//AES2_LED_OFF;
; 	AES2_LED_ON;
	sbi 0x5,1
	.dbline 666
; 	DOLBY2_LED_OFF;
	cbi 0x5,5
	.dbline 667
;     }
	.dbline 668
;    }
	xjmp L67
L66:
	.dbline 669
;  else{
	.dbline 670
;   AES2_LED_OFF;
	cbi 0x5,1
	.dbline 671
;   DOLBY2_LED_OFF;
	cbi 0x5,5
	.dbline 672
;   }  
L67:
	.dbline 675
; 	
;   // PROCESS AES 3 LED
;  if (AUDIO3 != NO){
	lds R2,_AUDIO3
	tst R2
	breq L84
X41:
	.dbline 675
	.dbline 676
;   if (aes3_led != PCM){
	lds R2,_aes3_led
	tst R2
	breq L86
X42:
	.dbline 676
	.dbline 677
;  	if ((E_located == NO) && (DD_located == NO)){
	lds R2,_E_located
	tst R2
	brne L88
X43:
	lds R2,_DD_located
	tst R2
	brne L88
X44:
	.dbline 677
	.dbline 678
; 	   AES3_LED_ON;
	sbi 0x5,2
	.dbline 679
; 	   DOLBY3_LED_OFF;
	cbi 0x5,6
	.dbline 680
; 	   }
	xjmp L85
L88:
	.dbline 681
; 	else if (aes3_led == DOLBY_AC3){
	lds R24,_aes3_led
	cpi R24,2
	brne L90
X45:
	.dbline 681
	.dbline 682
; 	   	  AES3_LED_ON;
	sbi 0x5,2
	.dbline 684
; 		  //if (no1_set == YES)
; 		  	 if (format_alternate == DOLBY_AC3){
	lds R24,_format_alternate
	cpi R24,2
	brne L92
X46:
	.dbline 684
	.dbline 686
; 		  	 	//AES3_LED_ON;
; 				DOLBY3_LED_ON;
	sbi 0x5,6
	.dbline 688
; 			 	//DD_LED_ON;
; 			 	}
	xjmp L85
L92:
	.dbline 689
; 		     else if (format_alternate == DOLBY_E){
	lds R24,_format_alternate
	cpi R24,3
	brne L85
X47:
	.dbline 689
	.dbline 691
; 		  	 	//AES3_LED_OFF;
; 				DOLBY3_LED_ON;
	sbi 0x5,6
	.dbline 693
; 			 	//DD_LED_OFF;
; 			 	}
	.dbline 694
; 		  	}
	xjmp L85
L90:
	.dbline 695
; 	else if (aes3_led == DOLBY_E){
	lds R24,_aes3_led
	cpi R24,3
	brne L85
X48:
	.dbline 695
	.dbline 696
; 	   	  AES3_LED_ON;
	sbi 0x5,2
	.dbline 698
; 		  //if (no1_set == YES)
; 		  	 if (format_alternate == DOLBY_E){
	lds R24,_format_alternate
	cpi R24,3
	brne L98
X49:
	.dbline 698
	.dbline 700
; 		  	 	//AES3_LED_ON;
; 				DOLBY3_LED_ON;
	sbi 0x5,6
	.dbline 702
; 			 	//E_LED_ON;
; 			 	}
	xjmp L85
L98:
	.dbline 703
; 		     else if (format_alternate == DOLBY_AC3){
	lds R24,_format_alternate
	cpi R24,2
	brne L85
X50:
	.dbline 703
	.dbline 705
; 		  	 	//AES3_LED_OFF;
; 				DOLBY3_LED_ON;
	sbi 0x5,6
	.dbline 707
; 			 	//E_LED_OFF;
; 			 	}
	.dbline 708
; 		  	}
	.dbline 709
; 	}
	xjmp L85
L86:
	.dbline 710
;   else{
	.dbline 712
;  	//AES3_LED_OFF;
; 	AES3_LED_ON;
	sbi 0x5,2
	.dbline 713
; 	DOLBY3_LED_OFF;
	cbi 0x5,6
	.dbline 714
;     }
	.dbline 715
;    }
	xjmp L85
L84:
	.dbline 716
;  else{
	.dbline 717
;   AES3_LED_OFF;
	cbi 0x5,2
	.dbline 718
;   DOLBY3_LED_OFF;
	cbi 0x5,6
	.dbline 719
;   }  
L85:
	.dbline 722
; 	
;  // PROCESS AES 4 LED
;  if (AUDIO4 != NO){
	lds R2,_AUDIO4
	tst R2
	breq L102
X51:
	.dbline 722
	.dbline 723
;   if (aes4_led != PCM){
	lds R2,_aes4_led
	tst R2
	breq L104
X52:
	.dbline 723
	.dbline 724
;  	if ((E_located == NO) && (DD_located == NO)){
	lds R2,_E_located
	tst R2
	brne L106
X53:
	lds R2,_DD_located
	tst R2
	brne L106
X54:
	.dbline 724
	.dbline 725
; 	   AES4_LED_ON;
	sbi 0x5,3
	.dbline 726
; 	   DOLBY4_LED_OFF;
	cbi 0x14,1
	.dbline 727
; 	   }
	xjmp L103
L106:
	.dbline 728
; 	else if (aes4_led == DOLBY_AC3){
	lds R24,_aes4_led
	cpi R24,2
	brne L108
X55:
	.dbline 728
	.dbline 729
; 	   	  AES4_LED_ON;
	sbi 0x5,3
	.dbline 731
; 		  //if (no1_set == YES)
; 		  	 if (format_alternate == DOLBY_AC3){
	lds R24,_format_alternate
	cpi R24,2
	brne L110
X56:
	.dbline 731
	.dbline 733
; 		  	 	//AES4_LED_ON;
; 				DOLBY4_LED_ON;
	sbi 0x14,1
	.dbline 735
; 			 	//DD_LED_ON;
; 			 	}
	xjmp L103
L110:
	.dbline 736
; 		     else if (format_alternate == DOLBY_E){
	lds R24,_format_alternate
	cpi R24,3
	brne L103
X57:
	.dbline 736
	.dbline 738
; 		  	 	//AES4_LED_OFF;
; 				DOLBY4_LED_ON;
	sbi 0x14,1
	.dbline 740
; 			 	//DD_LED_OFF;
; 			 	}
	.dbline 741
; 		  	}
	xjmp L103
L108:
	.dbline 742
; 	else if (aes4_led == DOLBY_E){
	lds R24,_aes4_led
	cpi R24,3
	brne L103
X58:
	.dbline 742
	.dbline 743
; 	   	  AES4_LED_ON;
	sbi 0x5,3
	.dbline 745
; 		  //if (no1_set == YES)
; 		  	 if (format_alternate == DOLBY_E){
	lds R24,_format_alternate
	cpi R24,3
	brne L116
X59:
	.dbline 745
	.dbline 747
; 		  	 	//AES4_LED_ON;
; 				DOLBY4_LED_ON;
	sbi 0x14,1
	.dbline 749
; 			 	//E_LED_ON;
; 			 	}
	xjmp L103
L116:
	.dbline 750
; 		     else if (format_alternate == DOLBY_AC3){
	lds R24,_format_alternate
	cpi R24,2
	brne L103
X60:
	.dbline 750
	.dbline 752
; 		  	 	//AES4_LED_OFF;
; 				DOLBY4_LED_ON;
	sbi 0x14,1
	.dbline 754
; 			 	//E_LED_OFF;
; 			 	}
	.dbline 755
; 		  	}
	.dbline 756
; 	}
	xjmp L103
L104:
	.dbline 757
;   else{
	.dbline 759
;  	//AES4_LED_OFF;
; 	AES4_LED_ON;
	sbi 0x5,3
	.dbline 760
; 	DOLBY4_LED_OFF;
	cbi 0x14,1
	.dbline 761
;     }
	.dbline 762
;    }
	xjmp L103
L102:
	.dbline 763
;  else{
	.dbline 764
;   AES4_LED_OFF;
	cbi 0x5,3
	.dbline 765
;   DOLBY4_LED_OFF;
	cbi 0x14,1
	.dbline 766
;   }
L103:
	.dbline 771
;     	
;  
;  // if both Dolby AC3 and Dolby E are present than alternate leds to reflect where
;  // the compressed audio is located.
;  if (!(E_located && DD_located)){
	lds R2,_E_located
	tst R2
	breq L122
X61:
	lds R2,_DD_located
	tst R2
	brne L120
X62:
L122:
	.dbline 771
	.dbline 772
;  	if ((aes1_led == DOLBY_AC3) || (aes2_led == DOLBY_AC3) || (aes3_led == DOLBY_AC3) || (aes4_led == DOLBY_AC3))
	lds R24,_aes1_led
	cpi R24,2
	breq L127
X63:
	lds R24,_aes2_led
	cpi R24,2
	breq L127
X64:
	lds R24,_aes3_led
	cpi R24,2
	breq L127
X65:
	lds R24,_aes4_led
	cpi R24,2
	brne L123
X66:
L127:
	.dbline 774
;  	   //DD_LED_ON;
; 	   NOP();
	nop
	xjmp L124
L123:
	.dbline 777
;     else
;  	   //DD_LED_OFF;
; 	   NOP();
	nop
L124:
	.dbline 779
; 	   
;  	if ((aes1_led == DOLBY_E) || (aes2_led == DOLBY_E) || (aes3_led == DOLBY_E) || (aes4_led == DOLBY_E))
	lds R24,_aes1_led
	cpi R24,3
	breq L132
X67:
	lds R24,_aes2_led
	cpi R24,3
	breq L132
X68:
	lds R24,_aes3_led
	cpi R24,3
	breq L132
X69:
	lds R24,_aes4_led
	cpi R24,3
	brne L128
X70:
L132:
	.dbline 781
;  	   //E_LED_ON;
; 	   NOP();
	nop
	xjmp L129
L128:
	.dbline 784
;  	else
;  	   //E_LED_OFF;
; 	   NOP();
	nop
L129:
	.dbline 785
; 	}
L120:
	.dbline -2
L37:
	.dbline 0 ; func end
	ret
	.dbsym r no1_set 16 c
	.dbend
	.dbfunc e main _main fV
	.even
_main::
	sbiw R28,7
	.dbline -1
	.dbline 792
; }
; 
; /****************************************************/
; // MAIN
; /****************************************************/
; void main()
; {
	.dbline 793
;  initialization();
	xcall _initialization
	.dbline 794
;  DATA_INITIALIZATION();
	xcall _DATA_INITIALIZATION
	.dbline 796
;  
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 798
;  
;  ALTERA_RESET(1000);
	ldi R16,1000
	ldi R17,3
	xcall _ALTERA_RESET
	.dbline 799
;  DOLBY_INITIALIZATION();
	xcall _DOLBY_INITIALIZATION
	xjmp L135
L134:
	.dbline 801
;  	
;  while(1){
	.dbline 803
;      
; 	WDR();
	wdr
	.dbline 806
; 	
;  	//read GS1560 status bits  
;  	READ_GS1560_STATUS();
	xcall _READ_GS1560_STATUS
	.dbline 808
; 	//LOCK STATUS 
;  	PROCESS_SDI_LOCK_STATUS();
	xcall _PROCESS_SDI_LOCK_STATUS
	.dbline 810
; 	//Is it SD(1) or HD(0) from GS1560    
;  	PROCESS_HD_SD_CONTROL();
	xcall _PROCESS_HD_SD_CONTROL
	.dbline 813
; 	
; 	// add CD debounce here
; 	TRANSLATE_INPUT(CD);				   	   // read CD
	lds R16,_CD
	xcall _TRANSLATE_INPUT
	.dbline 814
; 	DEBOUNCE_INPUT();					   	   // if the CD is locked for 255 good SDI
	xcall _DEBOUNCE_INPUT
	.dbline 817
; 		 
; 	// Read group from PortA and relay information to ALTERA
; 	PROCESS_AUDIO_INFORMATION();				// translate the audio information for the REST_VECTOR
	xcall _PROCESS_AUDIO_INFORMATION
	.dbline 820
; 	 		 
; 	// Write data to ALTERA
; 	ALTERA_write();  // write data to altera
	xcall _ALTERA_write
	.dbline 822
; 	// Read data from ALTERA
; 	ALTERA_read();	   		 			   		 // read data from altera (6 bytes)
	xcall _ALTERA_read
	.dbline 824
; 	// Process Dip Switches from ALTERA
; 	PROCESS_DIP_SWITCHES();  				    // read the rear panel dip switches
	xcall _PROCESS_DIP_SWITCHES
	.dbline 826
; 	// Process Audio format form ALTERA
; 	PROCESS_AUDIO_FORMAT();		 	   			// read the SMPTE337M data
	xcall _PROCESS_AUDIO_FORMAT
	.dbline 828
; 		 	
; 	WDR();
	wdr
	.dbline 833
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
	sts _AUDIO1,R16
	.dbline 834
; 	PROCESS_AUDIO1_DETECT();		   	   		 // process the audio1 information
	xcall _PROCESS_AUDIO1_DETECT
	.dbline 837
; 	 
; 	//OR altera3,7 and altera4,7 for audio2 led
; 	AUDIO2 = Audio2_Detect(ALTERA3, ALTERA4, sd_hd);	 // READ ALTERA3,7 OR ALTERA4,7 pin
	lds R2,_sd_hd
	std y+0,R2
	lds R18,_ALTERA4
	lds R16,_ALTERA3
	xcall _Audio2_Detect
	sts _AUDIO2,R16
	.dbline 838
; 	PROCESS_AUDIO2_DETECT();		   	   		 // process the audio2 information
	xcall _PROCESS_AUDIO2_DETECT
	.dbline 840
; 	
; 	WDR();
	wdr
	.dbline 843
; 	 		
; 	// ALTERA Error Checking
; 	ERROR2 = ALIGNMENT_CHECK(ALTERA6);			   // check if data from altera is aligned
	lds R16,_ALTERA6
	xcall _ALIGNMENT_CHECK
	mov R10,R16
	sts _ERROR2,R10
	.dbline 844
; 	TRANSLATE_ERROR2(ERROR2);				   	   // read ERROR2
	xcall _TRANSLATE_ERROR2
	.dbline 845
; 	DEBOUNCE_ERROR2();					   	   	   // if the ERROR2 is ALIGNED for 255 good DATA
	xcall _DEBOUNCE_ERROR2
	.dbline 846
; 	PROCESS_ALIGNMENT_CHECK();					   // if ERROR2 occurs than re-configure
	xcall _PROCESS_ALIGNMENT_CHECK
	.dbline 848
; 	 
; 	ERROR_CHECK3 = COMPARE_AUDIO1_AUDIO2();	   // check if audio1 and audio2 count are similar
	xcall _COMPARE_AUDIO1_AUDIO2
	mov R10,R16
	sts _ERROR_CHECK3,R10
	.dbline 849
; 	TRANSLATE_ERROR3(ERROR_CHECK3);			   // read ERROR3
	xcall _TRANSLATE_ERROR3
	.dbline 850
; 	DEBOUNCE_ERROR3();					   	   	   // if the ERROR3 is DIFFERENCE IS GOOD for 255 good DATA
	xcall _DEBOUNCE_ERROR3
	.dbline 851
; 	PROCESS_SAMPLE12_COMPARE();				   // if ERROR3 occurs than adjust RESET_VECTOR
	xcall _PROCESS_SAMPLE12_COMPARE
	.dbline 853
; 		 
; 	ERROR_CHECK4 = COMPARE_AUDIO3_AUDIO4();	   // check if audio3 and audio4 count are similar
	xcall _COMPARE_AUDIO3_AUDIO4
	mov R10,R16
	sts _ERROR_CHECK4,R10
	.dbline 854
; 	TRANSLATE_ERROR4(ERROR_CHECK4);			   // read ERROR4
	xcall _TRANSLATE_ERROR4
	.dbline 855
; 	DEBOUNCE_ERROR4();					   	   	   // if the ERROR4 is DIFFERENCE IS GOOD for 255 good DATA
	xcall _DEBOUNCE_ERROR4
	.dbline 856
; 	PROCESS_SAMPLE34_COMPARE();				   // if ERROR4 occurs than adjust RESET_VECTOR
	xcall _PROCESS_SAMPLE34_COMPARE
	.dbline 858
; 	
; 	WDR();
	wdr
	.dbline 863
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
	.dbline 864
; 	PROCESS_AUDIO3_DETECT();		   	   		   // process the audio1 information
	xcall _PROCESS_AUDIO3_DETECT
	.dbline 867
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
	.dbline 868
; 	PROCESS_AUDIO4_DETECT();		   	   		   // process the audio2 information
	xcall _PROCESS_AUDIO4_DETECT
	.dbline 870
; 	
; 	WDR();
	wdr
	.dbline 872
; 	
; 	ERROR_CHECK2_3 = COMPARE_AUDIO5_AUDIO6();	   // check if audio1 and audio2 count are similar
	xcall _COMPARE_AUDIO5_AUDIO6
	mov R10,R16
	sts _ERROR_CHECK2_3,R10
	.dbline 873
; 	TRANSLATE_ERROR2_3(ERROR_CHECK2_3);			   // read ERROR3
	xcall _TRANSLATE_ERROR2_3
	.dbline 874
; 	DEBOUNCE_ERROR2_3();					   	   	   // if the ERROR3 is DIFFERENCE IS GOOD for 255 good DATA
	xcall _DEBOUNCE_ERROR2_3
	.dbline 875
; 	PROCESS_SAMPLE56_COMPARE();				   // if ERROR3 occurs than adjust RESET_VECTOR
	xcall _PROCESS_SAMPLE56_COMPARE
	.dbline 877
; 		 
; 	ERROR_CHECK2_4 = COMPARE_AUDIO7_AUDIO8();	   // check if audio3 and audio4 count are similar
	xcall _COMPARE_AUDIO7_AUDIO8
	mov R10,R16
	sts _ERROR_CHECK2_4,R10
	.dbline 878
; 	TRANSLATE_ERROR2_4(ERROR_CHECK2_4);			   // read ERROR4
	xcall _TRANSLATE_ERROR2_4
	.dbline 879
; 	DEBOUNCE_ERROR2_4();					   	   	   // if the ERROR4 is DIFFERENCE IS GOOD for 255 good DATA
	xcall _DEBOUNCE_ERROR2_4
	.dbline 880
; 	PROCESS_SAMPLE78_COMPARE();				   // if ERROR4 occurs than adjust RESET_VECTOR
	xcall _PROCESS_SAMPLE78_COMPARE
	.dbline 882
; 	
; 	PROCESS_GROUP_COMPARE1();					   // check if group select has changed
	xcall _PROCESS_GROUP_COMPARE1
	.dbline 884
; 	
; 	PROCESS_HD_SD_COMPARE();					   // check if HD or SD has changed
	xcall _PROCESS_HD_SD_COMPARE
	.dbline 886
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
	.dbline 920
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
	.dbline 922
; 	
; 	PROCESS_HD_SD_COMPARE();					   // check if HD or SD has changed
	xcall _PROCESS_HD_SD_COMPARE
	.dbline 924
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
	.dbline 929
; 	
; 	/*************************************************************/
; 	
; 	// UPDATE THE LEDS ON THE FRONT DISPLAY
; 	NO_LOCK_CHIRP();						       // for chirping audio leds for no lock
	xcall _NO_LOCK_CHIRP
	.dbline 930
; 	METADATA_CHIRP();							   // for chirping metadata leds for E and DD
	xcall _METADATA_CHIRP
	.dbline 931
; 	REFRESH_LEDS();							       // refresh the front panel leds
	xcall _REFRESH_LEDS
	.dbline 936
; 	
; 	//SPI_translation();							   //this routine translates the data for the SPI
; 	//Metadata_translation();						   //this routine translates the metadata
; 		
; 	}
L135:
	.dbline 801
	xjmp L134
X71:
	.dbline -2
L133:
	.dbline 0 ; func end
	adiw R28,7
	ret
	.dbend
; }
; 
