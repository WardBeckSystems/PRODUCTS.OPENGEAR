	.module v100w.c
	.area text(rom, con, rel)
	.dbfile C:\DOCUME~1\DOUGLA~1\Desktop\Peter\m6204\Software\atmel\working\v100w.c
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\DOUGLA~1\Desktop\Peter\m6204\Software\atmel\working\v100w.c
_no_lock_counter::
	.blkb 2
	.area idata
	.word 600
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\DOUGLA~1\Desktop\Peter\m6204\Software\atmel\working\v100w.c
	.dbsym e no_lock_counter _no_lock_counter i
_audio_leds_on::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\DOUGLA~1\Desktop\Peter\m6204\Software\atmel\working\v100w.c
	.dbsym e audio_leds_on _audio_leds_on c
_metadata_counter::
	.blkb 2
	.area idata
	.word 300
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\DOUGLA~1\Desktop\Peter\m6204\Software\atmel\working\v100w.c
	.dbsym e metadata_counter _metadata_counter i
_format_alternate::
	.blkb 1
	.area idata
	.byte 2
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\DOUGLA~1\Desktop\Peter\m6204\Software\atmel\working\v100w.c
	.dbsym e format_alternate _format_alternate c
_mod_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\DOUGLA~1\Desktop\Peter\m6204\Software\atmel\working\v100w.c
	.dbsym e mod_address _mod_address c
_slot_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\DOUGLA~1\Desktop\Peter\m6204\Software\atmel\working\v100w.c
	.dbsym e slot_address _slot_address c
_pslot_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\DOUGLA~1\Desktop\Peter\m6204\Software\atmel\working\v100w.c
	.dbsym e pslot_address _pslot_address c
_Dolby_card_installed::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\DOUGLA~1\Desktop\Peter\m6204\Software\atmel\working\v100w.c
	.dbsym e Dolby_card_installed _Dolby_card_installed c
_default_option::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\DOUGLA~1\Desktop\Peter\m6204\Software\atmel\working\v100w.c
	.dbsym e default_option _default_option c
	.area text(rom, con, rel)
	.dbfile C:\DOCUME~1\DOUGLA~1\Desktop\Peter\m6204\Software\atmel\working\v100w.c
	.dbfunc e wait _wait fV
;           time -> R16,R17
	.even
_wait::
	.dbline -1
	.dbline 83
; //ICC-AVR V7 
; // Target : AT90CAN128 VIA ATMEGA128 WIZARD
; // Crystal: 8.0000Mhz
; // PRODUCT: OPEN GEAR (M6204A)
; // DATE: AUGUST 21, 2007
; // VERSION: PROTOTYPE
; 
; //#include <iom128v.h>
; #include <ioCAN128v.h>
; #include <macros.h>
; #include <eeprom.h>		//The EEPROM read and write functions
; #include "common.h"
; #include "M6204.h"
; #include "CANmsg.h"
; #include "common.h"
; #include "paramdef.h"
; #include "OpenGear.h"
; #include "ADC.h"
; #include "CAN.h"
; #include "gennum.h"
; #include "altera.h"
; 
; // CONSTANTS
; 
; #define BIT_COUNTER  	8
; //#define LOCK_COUNTER 	200
; #define LOCK_COUNTER 	25
; #define SWITCH2_DEBOUNCE 254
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
; extern unsigned char sdi_format, aes1_lock, aes2_lock, aes3_lock, aes4_lock;
; unsigned char Dolby_card_installed = NO;
; 
; unsigned char error0;
; 
; unsigned char gpi1_active, gpi2_active;
; unsigned char gpi2_pressed, gpi2_release;
; unsigned char gpi2_counter;
; unsigned char gpi1_status, pgpi1_status;
; unsigned char gpi2_status, pgpi2_status;
; unsigned char default_option = NO;
; 
; extern unsigned char Astatus;
; unsigned int Emb_Astatus;
; 
; extern unsigned char board_revision;
; extern unsigned char save_settings;
;  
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
; void READ_GPI(void);
; void DEBOUNCE_GPI2(void);
; 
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
	xjmp L5
L4:
	.dbline 84
; 	while(time){
	.dbline 85
; 		WDR();
	wdr
	.dbline 86
; 		time--;
	subi R16,1
	sbci R17,0
	.dbline 87
; 		}
L5:
	.dbline 84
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
	.dbline 92
; 			  
; }	 
; /*********************************************************************/
; void port_init(void)
; {
	.dbline 93
;  PORTA = 0xBF;		//Altera 0 through 7
	ldi R24,191
	out 0x2,R24
	.dbline 94
;  DDRA  = 0xFF;
	ldi R24,255
	out 0x1,R24
	.dbline 96
;  
;  PORTB = 0xFF; 		
	out 0x5,R24
	.dbline 97
;  DDRB  = 0xBF;
	ldi R24,191
	out 0x4,R24
	.dbline 99
;  
;  PORTC = 0xFF;		//Altera 8 through 15
	ldi R24,255
	out 0x8,R24
	.dbline 100
;  DDRC  = 0xFF;
	out 0x7,R24
	.dbline 102
;  
;  PORTD = 0x7F;
	ldi R24,127
	out 0xb,R24
	.dbline 103
;  DDRD  = 0x7E;
	ldi R24,126
	out 0xa,R24
	.dbline 105
; 
;  PORTE = 0xFF;
	ldi R24,255
	out 0xe,R24
	.dbline 106
;  DDRE  = 0xFF;		//bit 1 tx output
	out 0xd,R24
	.dbline 108
; 
;  PORTF = 0x00;
	clr R2
	out 0x11,R2
	.dbline 109
;  DDRF  = 0x08;
	ldi R24,8
	out 0x10,R24
	.dbline 111
; 
;  PORTG = 0x10;
	ldi R24,16
	out 0x14,R24
	.dbline 112
;  DDRG  = 0x1F;
	ldi R24,31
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
	.dbline 118
; }
; /***********************************************************/
; //Watchdog initialize
; // prescale: 16K 
; void watchdog_init(void)
; {
	.dbline 119
;  WDR(); //this prevents a timout on enabling
	wdr
	.dbline 120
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
	.dbline 125
; }
; /************************************************************/
; //call this routine to initialize all peripherals
; void initialization(void)
; {
	.dbline 127
;  //stop errant interrupts until set up
;  CLI(); //disable all interrupts
	cli
	.dbline 129
;  //XDIV  = 0x00; //xtal divider
;  XMCRA = 0x00; //external memory
	clr R2
	sts 116,R2
	.dbline 130
;  port_init();
	xcall _port_init
	.dbline 131
;  watchdog_init();
	xcall _watchdog_init
	.dbline 132
;  adc_init();
	xcall _adc_init
	.dbline 134
;  
;  MCUCR = 0x00;
	clr R2
	out 0x35,R2
	.dbline 135
;  EICRA = 0x00; //extended ext ints
	sts 105,R2
	.dbline 136
;  EICRB = 0x00; //extended ext ints
	sts 106,R2
	.dbline 137
;  EIMSK = 0x00;
	out 0x1d,R2
	.dbline 139
;  
;  TIMSK0 = 0x00;  //the TIMSK and ETIMSK in M128 equivalents
	sts 110,R2
	.dbline 140
;  TIMSK1 = 0x00; //timer interrupt sources
	sts 111,R2
	.dbline 141
;  TIMSK2 = 0x00; //timer interrupt sources
	sts 112,R2
	.dbline 142
;  TIMSK3 = 0x00; //timer interrupt sources
	sts 113,R2
	.dbline 144
; // ETIMSK = 0x00; //extended timer interrupt sources
;  SEI(); //re-enable interrupts
	sei
	.dbline -2
L9:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e DATA_INITIALIZATION _DATA_INITIALIZATION fV
	.even
_DATA_INITIALIZATION::
	.dbline -1
	.dbline 165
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
	.dbline 166
;  AES1_LED_OFF;
	cbi 0x2,4
	.dbline 167
;  AES2_LED_OFF;
	cbi 0x2,3
	.dbline 168
;  AES3_LED_OFF;
	cbi 0x2,2
	.dbline 169
;  AES4_LED_OFF;
	cbi 0x2,1
	.dbline 170
;  AES5_LED_OFF;
	cbi 0x2,0
	.dbline 171
;  AES6_LED_OFF;
	cbi 0xe,4
	.dbline 172
;  AES7_LED_OFF;
	cbi 0xe,5
	.dbline 173
;  AES8_LED_OFF;
	cbi 0xe,6
	.dbline 174
;  SD_LED_OFF;
	cbi 0x2,7
	.dbline 175
;  HD_LED_OFF;
	cbi 0x2,6
	.dbline 176
;  COM_ACTIVITY_LED_OFF;
	cbi 0x14,3
	.dbline 177
;  ERROR_LED_ON;
	sbi 0x2,5
	.dbline 178
;  CASCADE_LED_OFF;
	cbi 0xe,7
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
	.dbline 284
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
	.dbline 287
;  unsigned char i;
;  
;  i = data ^ 0xFF;				   //invert data
	ldi R24,255
	ldi R25,0
	mov R10,R16
	clr R11
	eor R10,R24
	eor R11,R25
	.dbline 289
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
	.dbline -1
	.dbline 293
; }  
; /*****************************************************************/
; unsigned char MIRROR(unsigned char data)
; {
	.dbline 296
;  unsigned char data1;
;  
;  if ((data & BIT0) == 0)	  // moving bit 0
	sbrc R16,0
	rjmp L13
X1:
	.dbline 297
;  	data1 &= ~BIT7;
	andi R20,127
	xjmp L14
L13:
	.dbline 299
;  else
;  	data1 |= BIT7;
	ori R20,128
L14:
	.dbline 301
; 
;  if ((data & BIT1) == 0)	  // moving bit 1
	sbrc R16,1
	rjmp L15
X2:
	.dbline 302
;  	data1 &= ~BIT6;
	andi R20,191
	xjmp L16
L15:
	.dbline 304
;  else
;  	data1 |= BIT6;
	ori R20,64
L16:
	.dbline 306
; 	
;  if ((data & BIT2) == 0)	  // moving bit 2
	sbrc R16,2
	rjmp L17
X3:
	.dbline 307
;  	data1 &= ~BIT5;
	andi R20,223
	xjmp L18
L17:
	.dbline 309
;  else
;  	data1 |= BIT5;
	ori R20,32
L18:
	.dbline 311
; 	
;  if ((data & BIT3) == 0)	  // moving bit 3
	sbrc R16,3
	rjmp L19
X4:
	.dbline 312
;  	data1 &= ~BIT4;
	andi R20,239
	xjmp L20
L19:
	.dbline 314
;  else
;  	data1 |= BIT4;
	ori R20,16
L20:
	.dbline 316
; 
;  if ((data & BIT4) == 0)	  // moving bit 4
	sbrc R16,4
	rjmp L21
X5:
	.dbline 317
;  	data1 &= ~BIT3;
	andi R20,247
	xjmp L22
L21:
	.dbline 319
;  else
;  	data1 |= BIT3;
	ori R20,8
L22:
	.dbline 321
; 	
;  if ((data & BIT5) == 0)	  // moving bit 5
	sbrc R16,5
	rjmp L23
X6:
	.dbline 322
;  	data1 &= ~BIT2;
	andi R20,251
	xjmp L24
L23:
	.dbline 324
;  else
;  	data1 |= BIT2;
	ori R20,4
L24:
	.dbline 326
; 
; if ((data & BIT6) == 0)	  	  // moving bit 6
	sbrc R16,6
	rjmp L25
X7:
	.dbline 327
;  	data1 &= ~BIT1;
	andi R20,253
	xjmp L26
L25:
	.dbline 329
;  else
;  	data1 |= BIT1;
	ori R20,2
L26:
	.dbline 331
; 
;  if ((data & BIT7) == 0)	  // moving bit 7
	sbrc R16,7
	rjmp L27
X8:
	.dbline 332
;  	data1 &= ~BIT0;
	andi R20,254
	xjmp L28
L27:
	.dbline 334
;  else
;  	data1 |= BIT0;
	ori R20,1
L28:
	.dbline 336
; 	
;  return data1;
	mov R16,R20
	.dbline -2
L12:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r data1 20 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e REFRESH_LEDS _REFRESH_LEDS fV
	.even
_REFRESH_LEDS::
	.dbline -1
	.dbline 340
; }
; /**************************************************************/
; void REFRESH_LEDS(void)
; {
	.dbline 341
;  if (sdi_format == SD_FORMAT){
	lds R24,_sdi_format
	cpi R24,1
	brne L30
X9:
	.dbline 341
	.dbline 342
;  	HD_LED_OFF;
	cbi 0x2,6
	.dbline 343
; 	ERROR_LED_OFF;
	cbi 0x2,5
	.dbline 344
; 	SD_LED_ON;
	sbi 0x2,7
	.dbline 345
; 	}
	xjmp L31
L30:
	.dbline 346
;  else if (sdi_format == HD_FORMAT){
	lds R24,_sdi_format
	cpi R24,2
	brne L32
X10:
	.dbline 346
	.dbline 347
;  	HD_LED_ON;
	sbi 0x2,6
	.dbline 348
; 	SD_LED_ON;
	sbi 0x2,7
	.dbline 349
; 	ERROR_LED_OFF;
	cbi 0x2,5
	.dbline 350
; 	}
	xjmp L33
L32:
	.dbline 351
;  else{
	.dbline 352
;  	HD_LED_OFF;
	cbi 0x2,6
	.dbline 353
; 	SD_LED_OFF;
	cbi 0x2,7
	.dbline 354
; 	ERROR_LED_ON;
	sbi 0x2,5
	.dbline 355
; 	}
L33:
L31:
	.dbline 357
;  
;  if (aes1_lock)
	lds R2,_aes1_lock
	tst R2
	breq L34
X11:
	.dbline 358
;  	AES1_LED_ON;
	sbi 0x2,4
	xjmp L35
L34:
	.dbline 360
;  else
;  	AES1_LED_OFF;
	cbi 0x2,4
L35:
	.dbline 362
; 	
;  if (aes2_lock)
	lds R2,_aes2_lock
	tst R2
	breq L36
X12:
	.dbline 363
;  	AES2_LED_ON;
	sbi 0x2,3
	xjmp L37
L36:
	.dbline 365
;  else
;  	AES2_LED_OFF;
	cbi 0x2,3
L37:
	.dbline 367
; 	
;  if (aes3_lock)
	lds R2,_aes3_lock
	tst R2
	breq L38
X13:
	.dbline 368
;  	AES3_LED_ON;
	sbi 0x2,2
	xjmp L39
L38:
	.dbline 370
;  else
;  	AES3_LED_OFF;
	cbi 0x2,2
L39:
	.dbline 372
; 	
;  if (aes4_lock)
	lds R2,_aes4_lock
	tst R2
	breq L40
X14:
	.dbline 373
;  	AES4_LED_ON;
	sbi 0x2,1
	xjmp L41
L40:
	.dbline 375
;  else
;  	AES4_LED_OFF;
	cbi 0x2,1
L41:
	.dbline 377
; 	
;  if (aes5_lock)
	lds R2,_aes5_lock
	tst R2
	breq L42
X15:
	.dbline 378
;  	AES5_LED_ON;
	sbi 0x2,0
	xjmp L43
L42:
	.dbline 380
;  else
;  	AES5_LED_OFF;
	cbi 0x2,0
L43:
	.dbline 382
; 	
;  if (aes6_lock)
	lds R2,_aes6_lock
	tst R2
	breq L44
X16:
	.dbline 383
;  	AES6_LED_ON;
	sbi 0xe,4
	xjmp L45
L44:
	.dbline 385
;  else
;  	AES6_LED_OFF;
	cbi 0xe,4
L45:
	.dbline 387
; 	
;  if (aes7_lock)
	lds R2,_aes7_lock
	tst R2
	breq L46
X17:
	.dbline 388
;  	AES7_LED_ON;
	sbi 0xe,5
	xjmp L47
L46:
	.dbline 390
;  else
;  	AES7_LED_OFF;
	cbi 0xe,5
L47:
	.dbline 392
; 	
;  if (aes8_lock)
	lds R2,_aes8_lock
	tst R2
	breq L48
X18:
	.dbline 393
;  	AES8_LED_ON;
	sbi 0xe,6
	xjmp L49
L48:
	.dbline 395
;  else
;  	AES8_LED_OFF;
	cbi 0xe,6
L49:
	.dbline 399
; 	
; 
; 	
;  CASCADE_LED_OFF;
	cbi 0xe,7
	.dbline -2
L29:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e PROCESS_AUDIO_INFORMATION _PROCESS_AUDIO_INFORMATION fV
	.even
_PROCESS_AUDIO_INFORMATION::
	.dbline -1
	.dbline 404
;  
; }
; /*************************************************************************/
; void PROCESS_AUDIO_INFORMATION(void)
; {
	.dbline 405
;  if ((Astatus & BIT0) != 0)  //AES 1 LOCKED
	lds R2,_Astatus
	sbrs R2,0
	rjmp L51
X19:
	.dbline 406
;  	aes1_lock = YES;
	ldi R24,1
	sts _aes1_lock,R24
	xjmp L52
L51:
	.dbline 408
;  else
;     aes1_lock = NO;
	clr R2
	sts _aes1_lock,R2
L52:
	.dbline 410
;  
;  if ((Astatus & BIT1) != 0)  //AES 2 LOCKED
	lds R2,_Astatus
	sbrs R2,1
	rjmp L53
X20:
	.dbline 411
;  	aes2_lock = YES;
	ldi R24,1
	sts _aes2_lock,R24
	xjmp L54
L53:
	.dbline 413
;  else
;     aes2_lock = NO;
	clr R2
	sts _aes2_lock,R2
L54:
	.dbline 415
;  
;  if ((Astatus & BIT2) != 0)  //AES 3 LOCKED
	lds R2,_Astatus
	sbrs R2,2
	rjmp L55
X21:
	.dbline 416
;  	aes3_lock = YES;
	ldi R24,1
	sts _aes3_lock,R24
	xjmp L56
L55:
	.dbline 418
;  else
;     aes3_lock = NO;
	clr R2
	sts _aes3_lock,R2
L56:
	.dbline 420
; 
;  if ((Astatus & BIT3) != 0)  //AES 4 LOCKED
	lds R2,_Astatus
	sbrs R2,3
	rjmp L57
X22:
	.dbline 421
;  	aes4_lock = YES;
	ldi R24,1
	sts _aes4_lock,R24
	xjmp L58
L57:
	.dbline 423
;  else
;     aes4_lock = NO;
	clr R2
	sts _aes4_lock,R2
L58:
	.dbline 425
; 
;  if ((Astatus & BIT4) != 0)  //AES 5 LOCKED
	lds R2,_Astatus
	sbrs R2,4
	rjmp L59
X23:
	.dbline 426
;  	aes5_lock = YES;
	ldi R24,1
	sts _aes5_lock,R24
	xjmp L60
L59:
	.dbline 428
;  else
;     aes5_lock = NO;
	clr R2
	sts _aes5_lock,R2
L60:
	.dbline 430
; 
;  if ((Astatus & BIT5) != 0)  //AES 6 LOCKED
	lds R2,_Astatus
	sbrs R2,5
	rjmp L61
X24:
	.dbline 431
;  	aes6_lock = YES;
	ldi R24,1
	sts _aes6_lock,R24
	xjmp L62
L61:
	.dbline 433
;  else
;     aes6_lock = NO;
	clr R2
	sts _aes6_lock,R2
L62:
	.dbline 435
; 
;  if ((Astatus & BIT6) != 0)  //AES 7 LOCKED
	lds R2,_Astatus
	sbrs R2,6
	rjmp L63
X25:
	.dbline 436
;  	aes7_lock = YES;
	ldi R24,1
	sts _aes7_lock,R24
	xjmp L64
L63:
	.dbline 438
;  else
;     aes7_lock = NO;
	clr R2
	sts _aes7_lock,R2
L64:
	.dbline 440
; 
;  if ((Astatus & BIT7) != 0)  //AES 8 LOCKED
	lds R2,_Astatus
	sbrs R2,7
	rjmp L65
X26:
	.dbline 441
;  	aes8_lock = YES;
	ldi R24,1
	sts _aes8_lock,R24
	xjmp L66
L65:
	.dbline 443
;  else
;     aes8_lock = NO;
	clr R2
	sts _aes8_lock,R2
L66:
	.dbline -2
L50:
	.dbline 0 ; func end
	ret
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
	.dbline 452
; 
; }
; 
; 
; /****************************************************/
; // MAIN
; /****************************************************/
; void main()
; {
	.dbline 453
;  long ad_result_sum = 0;
	ldi R20,0
	ldi R21,0
	ldi R22,0
	ldi R23,0
	std y+0,R20
	std y+1,R21
	std y+2,R22
	std y+3,R23
	.dbline 454
;  int samples=0, ad_result_high = 0, ad_result_low = 1023;
	clr R10
	clr R11
	.dbline 454
	clr R12
	clr R13
	.dbline 454
	ldi R24,1023
	ldi R25,3
	movw R14,R24
	.dbline 456
;  
;  initialization();
	xcall _initialization
	.dbline 457
;  DATA_INITIALIZATION();
	xcall _DATA_INITIALIZATION
	.dbline 459
;  
;  CAN_RX;
	sbi 0xb,7
	.dbline 461
;  
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 462
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 463
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 464
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 465
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 466
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	xjmp L69
L68:
	.dbline 495
;  
;  /* 
;  #ifdef DEBUG
;  WDR();
;  SAVE_DATA(0x01, 0xAA);
;  WDR();
;  SAVE_DATA(BOARD_ISSUE_ADDRESS, BOARD_ISSUE);
;  #endif
;  
;  if (READ_BOARD_ISSUE(BOARD_ISSUE_ADDRESS) == 0)
;  	board_revision = SPACE;
;  else
;  	board_revision = 0x30 + READ_BOARD_ISSUE(BOARD_ISSUE_ADDRESS);
; */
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
;    
;    
;    while (samples <= (COUNTER_CONSTANT-1)){
	.dbline 496
;   	   WDR();
	wdr
	.dbline 497
; 	   AD_CONVERTER_SETUP();
	xcall _AD_CONVERTER_SETUP
	.dbline 498
; 	   if (ad_flag == WAIT){
	lds R2,_ad_flag
	tst R2
	brne L71
X27:
	.dbline 498
	.dbline 499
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
	.dbline 500
; 	   	  samples++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 501
; 	   	  if (ad_result > ad_result_high)
	cp R12,R2
	cpc R13,R3
	brsh L73
X28:
	.dbline 502
; 	   	  	 ad_result_high = ad_result;
	movw R12,R2
L73:
	.dbline 503
; 	   	  if (ad_result < ad_result_low)
	lds R2,_ad_result
	lds R3,_ad_result+1
	cp R2,R14
	cpc R3,R15
	brsh L75
X29:
	.dbline 504
; 	   	  	 ad_result_low = ad_result;
	movw R14,R2
L75:
	.dbline 505
; 		  }
L71:
	.dbline 506
; 	   }
L69:
	.dbline 495
	ldi R24,99
	ldi R25,0
	cp R24,R10
	cpc R25,R11
	brge L68
X30:
	.dbline 508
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
	.dbline 509
;    slot_address = ADDRESS_TABLE(ad_result);
	xcall _ADDRESS_TABLE
	sts _slot_address,R16
	.dbline 511
;    
;    wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 512
;    wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 513
;    wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 514
;    wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 515
;    wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 516
;    wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 518
;  
;    ALTERA_RESET(1000);
	ldi R16,1000
	ldi R17,3
	xcall _ALTERA_RESET
	.dbline 519
;    init_CS8416();
	xcall _init_CS8416
	.dbline 522
;  
;    
;    WDR();
	wdr
	.dbline 525
;    
;    //slot_address = 10;
;    mod_address = moduleAddress(slot_address);
	lds R24,_slot_address
	subi R24,240    ; addi 16
	sts _mod_address,R24
	.dbline 526
;    DATA_SETUP();
	xcall _DATA_SETUP
	.dbline 527
;    CANinit();
	xcall _CANinit
	.dbline 529
;    
;    CAN_TX;
	cbi 0xb,7
	xjmp L78
L77:
	.dbline 531
;    
;  while(1){
	.dbline 533
; 
;     wait(300);
	ldi R16,300
	ldi R17,1
	xcall _wait
	.dbline 535
; 	
; 	WDR();
	wdr
	.dbline 537
; 	
; 	Astatus = CS8416_READ_LOCK_ALL();
	xcall _CS8416_READ_LOCK_ALL
	sts _Astatus,R16
	.dbline 538
; 	Astatus = INVERT_DATA(Astatus);
	xcall _INVERT_DATA
	mov R10,R16
	sts _Astatus,R10
	.dbline 540
; 	
; 	Emb_Astatus = ALTERA_BUFFER_in[34];
	lds R2,_ALTERA_BUFFER_in+34
	clr R3
	sts _Emb_Astatus+1,R3
	sts _Emb_Astatus,R2
	.dbline 541
; 	Emb_Astatus = Emb_Astatus << 8;
	lds R2,_Emb_Astatus
	lds R3,_Emb_Astatus+1
	mov R3,R2
	clr R2
	sts _Emb_Astatus+1,R3
	sts _Emb_Astatus,R2
	.dbline 542
; 	Emb_Astatus = Emb_Astatus | ALTERA_BUFFER_in[35];
	lds R2,_ALTERA_BUFFER_in+35
	clr R3
	lds R4,_Emb_Astatus
	lds R5,_Emb_Astatus+1
	or R4,R2
	or R5,R3
	sts _Emb_Astatus+1,R5
	sts _Emb_Astatus,R4
	.dbline 544
; 	
; 	WDR();
	wdr
	.dbline 546
; 	
; 	ALTERA_read_write();
	xcall _ALTERA_read_write
	.dbline 548
; 	
; 	WDR();
	wdr
	.dbline 550
; 	
; 	READ_GS1559_STATUS();
	xcall _READ_GS1559_STATUS
	.dbline 551
; 	PROCESS_SDI_LOCK_STATUS();
	xcall _PROCESS_SDI_LOCK_STATUS
	.dbline 553
; 	
; 	lock31 = (ALTERA_BUFFER_in[0] & BIT5) >> 5;
	lds R24,_ALTERA_BUFFER_in
	andi R24,32
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	sts _lock31,R24
	.dbline 555
; 	
; 	WDR();
	wdr
	.dbline 557
; 	
; 	PROCESS_AUDIO_INFORMATION();
	xcall _PROCESS_AUDIO_INFORMATION
	.dbline 558
; 	REFRESH_LEDS();							       // refresh the front panel leds
	xcall _REFRESH_LEDS
	.dbline 560
; 	
; 	WDR();
	wdr
	.dbline 562
; 	
; 	CAN_FUNCTIONS();
	xcall _CAN_FUNCTIONS
	.dbline 564
; 	
; 	WDR();
	wdr
	.dbline 566
; 	
; 	if (save_settings){
	lds R2,_save_settings
	tst R2
	breq L82
X31:
	.dbline 566
	.dbline 567
; 	   save_settings = NO;
	clr R2
	sts _save_settings,R2
	.dbline 568
; 	   }
L82:
	.dbline 569
; 	}
L78:
	.dbline 531
	xjmp L77
X32:
	.dbline -2
L67:
	.dbline 0 ; func end
	adiw R28,4
	ret
	.dbsym r ad_result_low 14 I
	.dbsym r ad_result_high 12 I
	.dbsym l ad_result_sum 0 L
	.dbsym r samples 10 I
	.dbend
	.area bss(ram, con, rel)
	.dbfile C:\DOCUME~1\DOUGLA~1\Desktop\Peter\m6204\Software\atmel\working\v100w.c
_Emb_Astatus::
	.blkb 2
	.dbsym e Emb_Astatus _Emb_Astatus i
_pgpi2_status::
	.blkb 1
	.dbsym e pgpi2_status _pgpi2_status c
_gpi2_status::
	.blkb 1
	.dbsym e gpi2_status _gpi2_status c
_pgpi1_status::
	.blkb 1
	.dbsym e pgpi1_status _pgpi1_status c
_gpi1_status::
	.blkb 1
	.dbsym e gpi1_status _gpi1_status c
_gpi2_counter::
	.blkb 1
	.dbsym e gpi2_counter _gpi2_counter c
_gpi2_release::
	.blkb 1
	.dbsym e gpi2_release _gpi2_release c
_gpi2_pressed::
	.blkb 1
	.dbsym e gpi2_pressed _gpi2_pressed c
_error0::
	.blkb 1
	.dbsym e error0 _error0 c
_gpi2_active::
	.blkb 1
	.dbsym e gpi2_active _gpi2_active c
_gpi1_active::
	.blkb 1
	.dbsym e gpi1_active _gpi1_active c
; }
; 
