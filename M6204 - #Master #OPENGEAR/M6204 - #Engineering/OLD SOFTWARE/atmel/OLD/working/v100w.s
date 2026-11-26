	.module v100w.c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6204\Software\atmel\working\v100w.c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6204\Software\atmel\working\v100w.c
_no_lock_counter::
	.blkb 2
	.area idata
	.word 600
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6204\Software\atmel\working\v100w.c
	.dbsym e no_lock_counter _no_lock_counter i
_audio_leds_on::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6204\Software\atmel\working\v100w.c
	.dbsym e audio_leds_on _audio_leds_on c
_metadata_counter::
	.blkb 2
	.area idata
	.word 300
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6204\Software\atmel\working\v100w.c
	.dbsym e metadata_counter _metadata_counter i
_format_alternate::
	.blkb 1
	.area idata
	.byte 2
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6204\Software\atmel\working\v100w.c
	.dbsym e format_alternate _format_alternate c
_mod_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6204\Software\atmel\working\v100w.c
	.dbsym e mod_address _mod_address c
_slot_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6204\Software\atmel\working\v100w.c
	.dbsym e slot_address _slot_address c
_pslot_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6204\Software\atmel\working\v100w.c
	.dbsym e pslot_address _pslot_address c
_Dolby_card_installed::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6204\Software\atmel\working\v100w.c
	.dbsym e Dolby_card_installed _Dolby_card_installed c
_default_option::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6204\Software\atmel\working\v100w.c
	.dbsym e default_option _default_option c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6204\Software\atmel\working\v100w.c
	.dbfunc e wait _wait fV
;           time -> R16,R17
	.even
_wait::
	.dbline -1
	.dbline 82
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
	.dbline 83
; 	while(time){
	.dbline 84
; 		WDR();
	wdr
	.dbline 85
; 		time--;
	subi R16,1
	sbci R17,0
	.dbline 86
; 		}
L5:
	.dbline 83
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
	.dbline 91
; 			  
; }	 
; /*********************************************************************/
; void port_init(void)
; {
	.dbline 92
;  PORTA = 0xBF;		//Altera 0 through 7
	ldi R24,191
	out 0x2,R24
	.dbline 93
;  DDRA  = 0xFF;
	ldi R24,255
	out 0x1,R24
	.dbline 95
;  
;  PORTB = 0xFF; 		
	out 0x5,R24
	.dbline 96
;  DDRB  = 0xBF;
	ldi R24,191
	out 0x4,R24
	.dbline 98
;  
;  PORTC = 0xFF;		//Altera 8 through 15
	ldi R24,255
	out 0x8,R24
	.dbline 99
;  DDRC  = 0xFF;
	out 0x7,R24
	.dbline 101
;  
;  PORTD = 0x7F;
	ldi R24,127
	out 0xb,R24
	.dbline 102
;  DDRD  = 0x7E;
	ldi R24,126
	out 0xa,R24
	.dbline 104
; 
;  PORTE = 0xFF;
	ldi R24,255
	out 0xe,R24
	.dbline 105
;  DDRE  = 0xFF;		//bit 1 tx output
	out 0xd,R24
	.dbline 107
; 
;  PORTF = 0x00;
	clr R2
	out 0x11,R2
	.dbline 108
;  DDRF  = 0x08;
	ldi R24,8
	out 0x10,R24
	.dbline 110
; 
;  PORTG = 0x10;
	ldi R24,16
	out 0x14,R24
	.dbline 111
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
	.dbline 117
; }
; /***********************************************************/
; //Watchdog initialize
; // prescale: 16K 
; void watchdog_init(void)
; {
	.dbline 118
;  WDR(); //this prevents a timout on enabling
	wdr
	.dbline 119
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
	.dbline 124
; }
; /************************************************************/
; //call this routine to initialize all peripherals
; void initialization(void)
; {
	.dbline 126
;  //stop errant interrupts until set up
;  CLI(); //disable all interrupts
	cli
	.dbline 128
;  //XDIV  = 0x00; //xtal divider
;  XMCRA = 0x00; //external memory
	clr R2
	sts 116,R2
	.dbline 129
;  port_init();
	xcall _port_init
	.dbline 130
;  watchdog_init();
	xcall _watchdog_init
	.dbline 131
;  adc_init();
	xcall _adc_init
	.dbline 133
;  
;  MCUCR = 0x00;
	clr R2
	out 0x35,R2
	.dbline 134
;  EICRA = 0x00; //extended ext ints
	sts 105,R2
	.dbline 135
;  EICRB = 0x00; //extended ext ints
	sts 106,R2
	.dbline 136
;  EIMSK = 0x00;
	out 0x1d,R2
	.dbline 138
;  
;  TIMSK0 = 0x00;  //the TIMSK and ETIMSK in M128 equivalents
	sts 110,R2
	.dbline 139
;  TIMSK1 = 0x00; //timer interrupt sources
	sts 111,R2
	.dbline 140
;  TIMSK2 = 0x00; //timer interrupt sources
	sts 112,R2
	.dbline 141
;  TIMSK3 = 0x00; //timer interrupt sources
	sts 113,R2
	.dbline 143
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
	.dbline 164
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
	.dbline 165
;  AES1_LED_OFF;
	cbi 0x2,4
	.dbline 166
;  AES2_LED_OFF;
	cbi 0x2,3
	.dbline 167
;  AES3_LED_OFF;
	cbi 0x2,2
	.dbline 168
;  AES4_LED_OFF;
	cbi 0x2,1
	.dbline 169
;  AES5_LED_OFF;
	cbi 0x2,0
	.dbline 170
;  AES6_LED_OFF;
	cbi 0xe,4
	.dbline 171
;  AES7_LED_OFF;
	cbi 0xe,5
	.dbline 172
;  AES8_LED_OFF;
	cbi 0xe,6
	.dbline 173
;  SD_LED_OFF;
	cbi 0x2,7
	.dbline 174
;  HD_LED_OFF;
	cbi 0x2,6
	.dbline 175
;  COM_ACTIVITY_LED_OFF;
	cbi 0x14,3
	.dbline 176
;  ERROR_LED_ON;
	sbi 0x2,5
	.dbline 177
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
	.dbline 283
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
	.dbline 286
;  unsigned char i;
;  
;  i = data ^ 0xFF;				   //invert data
	ldi R24,255
	ldi R25,0
	mov R10,R16
	clr R11
	eor R10,R24
	eor R11,R25
	.dbline 288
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
	.dbline 292
; }  
; /*****************************************************************/
; unsigned char MIRROR(unsigned char data)
; {
	.dbline 295
;  unsigned char data1;
;  
;  if ((data & BIT0) == 0)	  // moving bit 0
	sbrc R16,0
	rjmp L13
X1:
	.dbline 296
;  	data1 &= ~BIT7;
	andi R20,127
	xjmp L14
L13:
	.dbline 298
;  else
;  	data1 |= BIT7;
	ori R20,128
L14:
	.dbline 300
; 
;  if ((data & BIT1) == 0)	  // moving bit 1
	sbrc R16,1
	rjmp L15
X2:
	.dbline 301
;  	data1 &= ~BIT6;
	andi R20,191
	xjmp L16
L15:
	.dbline 303
;  else
;  	data1 |= BIT6;
	ori R20,64
L16:
	.dbline 305
; 	
;  if ((data & BIT2) == 0)	  // moving bit 2
	sbrc R16,2
	rjmp L17
X3:
	.dbline 306
;  	data1 &= ~BIT5;
	andi R20,223
	xjmp L18
L17:
	.dbline 308
;  else
;  	data1 |= BIT5;
	ori R20,32
L18:
	.dbline 310
; 	
;  if ((data & BIT3) == 0)	  // moving bit 3
	sbrc R16,3
	rjmp L19
X4:
	.dbline 311
;  	data1 &= ~BIT4;
	andi R20,239
	xjmp L20
L19:
	.dbline 313
;  else
;  	data1 |= BIT4;
	ori R20,16
L20:
	.dbline 315
; 
;  if ((data & BIT4) == 0)	  // moving bit 4
	sbrc R16,4
	rjmp L21
X5:
	.dbline 316
;  	data1 &= ~BIT3;
	andi R20,247
	xjmp L22
L21:
	.dbline 318
;  else
;  	data1 |= BIT3;
	ori R20,8
L22:
	.dbline 320
; 	
;  if ((data & BIT5) == 0)	  // moving bit 5
	sbrc R16,5
	rjmp L23
X6:
	.dbline 321
;  	data1 &= ~BIT2;
	andi R20,251
	xjmp L24
L23:
	.dbline 323
;  else
;  	data1 |= BIT2;
	ori R20,4
L24:
	.dbline 325
; 
; if ((data & BIT6) == 0)	  	  // moving bit 6
	sbrc R16,6
	rjmp L25
X7:
	.dbline 326
;  	data1 &= ~BIT1;
	andi R20,253
	xjmp L26
L25:
	.dbline 328
;  else
;  	data1 |= BIT1;
	ori R20,2
L26:
	.dbline 330
; 
;  if ((data & BIT7) == 0)	  // moving bit 7
	sbrc R16,7
	rjmp L27
X8:
	.dbline 331
;  	data1 &= ~BIT0;
	andi R20,254
	xjmp L28
L27:
	.dbline 333
;  else
;  	data1 |= BIT0;
	ori R20,1
L28:
	.dbline 335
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
	.dbline 339
; }
; /**************************************************************/
; void REFRESH_LEDS(void)
; {
	.dbline 340
;  if (sdi_format == SD_FORMAT){
	lds R24,_sdi_format
	cpi R24,1
	brne L30
X9:
	.dbline 340
	.dbline 341
;  	HD_LED_OFF;
	cbi 0x2,6
	.dbline 342
; 	ERROR_LED_OFF;
	cbi 0x2,5
	.dbline 343
; 	SD_LED_ON;
	sbi 0x2,7
	.dbline 344
; 	}
	xjmp L31
L30:
	.dbline 345
;  else if (sdi_format == HD_FORMAT){
	lds R24,_sdi_format
	cpi R24,2
	brne L32
X10:
	.dbline 345
	.dbline 346
;  	HD_LED_ON;
	sbi 0x2,6
	.dbline 347
; 	SD_LED_ON;
	sbi 0x2,7
	.dbline 348
; 	ERROR_LED_OFF;
	cbi 0x2,5
	.dbline 349
; 	}
	xjmp L33
L32:
	.dbline 350
;  else{
	.dbline 351
;  	HD_LED_OFF;
	cbi 0x2,6
	.dbline 352
; 	SD_LED_OFF;
	cbi 0x2,7
	.dbline 353
; 	ERROR_LED_ON;
	sbi 0x2,5
	.dbline 354
; 	}
L33:
L31:
	.dbline 356
;  
;  if (aes1_lock)
	lds R2,_aes1_lock
	tst R2
	breq L34
X11:
	.dbline 357
;  	AES1_LED_ON;
	sbi 0x2,4
	xjmp L35
L34:
	.dbline 359
;  else
;  	AES1_LED_OFF;
	cbi 0x2,4
L35:
	.dbline 361
; 	
;  if (aes2_lock)
	lds R2,_aes2_lock
	tst R2
	breq L36
X12:
	.dbline 362
;  	AES2_LED_ON;
	sbi 0x2,3
	xjmp L37
L36:
	.dbline 364
;  else
;  	AES2_LED_OFF;
	cbi 0x2,3
L37:
	.dbline 366
; 	
;  if (aes3_lock)
	lds R2,_aes3_lock
	tst R2
	breq L38
X13:
	.dbline 367
;  	AES3_LED_ON;
	sbi 0x2,2
	xjmp L39
L38:
	.dbline 369
;  else
;  	AES3_LED_OFF;
	cbi 0x2,2
L39:
	.dbline 371
; 	
;  if (aes4_lock)
	lds R2,_aes4_lock
	tst R2
	breq L40
X14:
	.dbline 372
;  	AES4_LED_ON;
	sbi 0x2,1
	xjmp L41
L40:
	.dbline 374
;  else
;  	AES4_LED_OFF;
	cbi 0x2,1
L41:
	.dbline 376
; 	
;  if (aes5_lock)
	lds R2,_aes5_lock
	tst R2
	breq L42
X15:
	.dbline 377
;  	AES5_LED_ON;
	sbi 0x2,0
	xjmp L43
L42:
	.dbline 379
;  else
;  	AES5_LED_OFF;
	cbi 0x2,0
L43:
	.dbline 381
; 	
;  if (aes6_lock)
	lds R2,_aes6_lock
	tst R2
	breq L44
X16:
	.dbline 382
;  	AES6_LED_ON;
	sbi 0xe,4
	xjmp L45
L44:
	.dbline 384
;  else
;  	AES6_LED_OFF;
	cbi 0xe,4
L45:
	.dbline 386
; 	
;  if (aes7_lock)
	lds R2,_aes7_lock
	tst R2
	breq L46
X17:
	.dbline 387
;  	AES7_LED_ON;
	sbi 0xe,5
	xjmp L47
L46:
	.dbline 389
;  else
;  	AES7_LED_OFF;
	cbi 0xe,5
L47:
	.dbline 391
; 	
;  if (aes8_lock)
	lds R2,_aes8_lock
	tst R2
	breq L48
X18:
	.dbline 392
;  	AES8_LED_ON;
	sbi 0xe,6
	xjmp L49
L48:
	.dbline 394
;  else
;  	AES8_LED_OFF;
	cbi 0xe,6
L49:
	.dbline 396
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
	.dbline 401
;  
; }
; /*************************************************************************/
; void PROCESS_AUDIO_INFORMATION(void)
; {
	.dbline 402
;  if ((Astatus & BIT0) != 0)  //AES 1 LOCKED
	lds R2,_Astatus
	sbrs R2,0
	rjmp L51
X19:
	.dbline 403
;  	aes1_lock = YES;
	ldi R24,1
	sts _aes1_lock,R24
	xjmp L52
L51:
	.dbline 405
;  else
;     aes1_lock = NO;
	clr R2
	sts _aes1_lock,R2
L52:
	.dbline 407
;  
;  if ((Astatus & BIT1) != 0)  //AES 2 LOCKED
	lds R2,_Astatus
	sbrs R2,1
	rjmp L53
X20:
	.dbline 408
;  	aes2_lock = YES;
	ldi R24,1
	sts _aes2_lock,R24
	xjmp L54
L53:
	.dbline 410
;  else
;     aes2_lock = NO;
	clr R2
	sts _aes2_lock,R2
L54:
	.dbline 412
;  
;  if ((Astatus & BIT2) != 0)  //AES 3 LOCKED
	lds R2,_Astatus
	sbrs R2,2
	rjmp L55
X21:
	.dbline 413
;  	aes3_lock = YES;
	ldi R24,1
	sts _aes3_lock,R24
	xjmp L56
L55:
	.dbline 415
;  else
;     aes3_lock = NO;
	clr R2
	sts _aes3_lock,R2
L56:
	.dbline 417
; 
;  if ((Astatus & BIT3) != 0)  //AES 4 LOCKED
	lds R2,_Astatus
	sbrs R2,3
	rjmp L57
X22:
	.dbline 418
;  	aes4_lock = YES;
	ldi R24,1
	sts _aes4_lock,R24
	xjmp L58
L57:
	.dbline 420
;  else
;     aes4_lock = NO;
	clr R2
	sts _aes4_lock,R2
L58:
	.dbline 422
; 
;  if ((Astatus & BIT4) != 0)  //AES 5 LOCKED
	lds R2,_Astatus
	sbrs R2,4
	rjmp L59
X23:
	.dbline 423
;  	aes5_lock = YES;
	ldi R24,1
	sts _aes5_lock,R24
	xjmp L60
L59:
	.dbline 425
;  else
;     aes5_lock = NO;
	clr R2
	sts _aes5_lock,R2
L60:
	.dbline 427
; 
;  if ((Astatus & BIT5) != 0)  //AES 6 LOCKED
	lds R2,_Astatus
	sbrs R2,5
	rjmp L61
X24:
	.dbline 428
;  	aes6_lock = YES;
	ldi R24,1
	sts _aes6_lock,R24
	xjmp L62
L61:
	.dbline 430
;  else
;     aes6_lock = NO;
	clr R2
	sts _aes6_lock,R2
L62:
	.dbline 432
; 
;  if ((Astatus & BIT6) != 0)  //AES 7 LOCKED
	lds R2,_Astatus
	sbrs R2,6
	rjmp L63
X25:
	.dbline 433
;  	aes7_lock = YES;
	ldi R24,1
	sts _aes7_lock,R24
	xjmp L64
L63:
	.dbline 435
;  else
;     aes7_lock = NO;
	clr R2
	sts _aes7_lock,R2
L64:
	.dbline 437
; 
;  if ((Astatus & BIT7) != 0)  //AES 8 LOCKED
	lds R2,_Astatus
	sbrs R2,7
	rjmp L65
X26:
	.dbline 438
;  	aes8_lock = YES;
	ldi R24,1
	sts _aes8_lock,R24
	xjmp L66
L65:
	.dbline 440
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
	.dbline 449
; 
; }
; 
; 
; /****************************************************/
; // MAIN
; /****************************************************/
; void main()
; {
	.dbline 450
;  long ad_result_sum = 0;
	ldi R20,0
	ldi R21,0
	ldi R22,0
	ldi R23,0
	std y+0,R20
	std y+1,R21
	std y+2,R22
	std y+3,R23
	.dbline 451
;  int samples=0, ad_result_high = 0, ad_result_low = 1023;
	clr R10
	clr R11
	.dbline 451
	clr R12
	clr R13
	.dbline 451
	ldi R24,1023
	ldi R25,3
	movw R14,R24
	.dbline 453
;  
;  initialization();
	xcall _initialization
	.dbline 454
;  DATA_INITIALIZATION();
	xcall _DATA_INITIALIZATION
	.dbline 456
;  
;  CAN_RX;
	sbi 0xb,7
	.dbline 458
;  
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 459
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 460
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 461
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
	xjmp L69
L68:
	.dbline 492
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
	.dbline 493
;   	   WDR();
	wdr
	.dbline 494
; 	   AD_CONVERTER_SETUP();
	xcall _AD_CONVERTER_SETUP
	.dbline 495
; 	   if (ad_flag == WAIT){
	lds R2,_ad_flag
	tst R2
	brne L71
X27:
	.dbline 495
	.dbline 496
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
	.dbline 497
; 	   	  samples++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 498
; 	   	  if (ad_result > ad_result_high)
	cp R12,R2
	cpc R13,R3
	brsh L73
X28:
	.dbline 499
; 	   	  	 ad_result_high = ad_result;
	movw R12,R2
L73:
	.dbline 500
; 	   	  if (ad_result < ad_result_low)
	lds R2,_ad_result
	lds R3,_ad_result+1
	cp R2,R14
	cpc R3,R15
	brsh L75
X29:
	.dbline 501
; 	   	  	 ad_result_low = ad_result;
	movw R14,R2
L75:
	.dbline 502
; 		  }
L71:
	.dbline 503
; 	   }
L69:
	.dbline 492
	ldi R24,99
	ldi R25,0
	cp R24,R10
	cpc R25,R11
	brge L68
X30:
	.dbline 505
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
	.dbline 506
;    slot_address = ADDRESS_TABLE(ad_result);
	xcall _ADDRESS_TABLE
	sts _slot_address,R16
	.dbline 508
;    
;    wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 509
;    wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 510
;    wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 511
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
	.dbline 515
;  
;    ALTERA_RESET(1000);
	ldi R16,1000
	ldi R17,3
	xcall _ALTERA_RESET
	.dbline 516
;    init_CS8416();
	xcall _init_CS8416
	.dbline 519
;  
;    
;    WDR();
	wdr
	.dbline 522
;    
;    //slot_address = 10;
;    mod_address = moduleAddress(slot_address);
	lds R24,_slot_address
	subi R24,240    ; addi 16
	sts _mod_address,R24
	.dbline 523
;    DATA_SETUP();
	xcall _DATA_SETUP
	.dbline 524
;    CANinit();
	xcall _CANinit
	.dbline 526
;    
;    CAN_TX;
	cbi 0xb,7
	xjmp L78
L77:
	.dbline 528
;    
;  while(1){
	.dbline 530
; 
;     wait(300);
	ldi R16,300
	ldi R17,1
	xcall _wait
	.dbline 532
; 	
; 	WDR();
	wdr
	.dbline 534
; 	
; 	Astatus = CS8416_READ_LOCK_ALL();
	xcall _CS8416_READ_LOCK_ALL
	sts _Astatus,R16
	.dbline 535
; 	Astatus = INVERT_DATA(Astatus);
	xcall _INVERT_DATA
	mov R10,R16
	sts _Astatus,R10
	.dbline 537
; 	
; 	WDR();
	wdr
	.dbline 539
; 	
; 	ALTERA_read_write();
	xcall _ALTERA_read_write
	.dbline 541
; 	
; 	WDR();
	wdr
	.dbline 543
; 	
; 	READ_GS1559_STATUS();
	xcall _READ_GS1559_STATUS
	.dbline 544
; 	PROCESS_SDI_LOCK_STATUS();
	xcall _PROCESS_SDI_LOCK_STATUS
	.dbline 546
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
	.dbline 548
; 	
; 	WDR();
	wdr
	.dbline 550
; 	
; 	PROCESS_AUDIO_INFORMATION();
	xcall _PROCESS_AUDIO_INFORMATION
	.dbline 551
; 	REFRESH_LEDS();							       // refresh the front panel leds
	xcall _REFRESH_LEDS
	.dbline 553
; 	
; 	WDR();
	wdr
	.dbline 555
; 	
; 	CAN_FUNCTIONS();
	xcall _CAN_FUNCTIONS
	.dbline 557
; 	
; 	WDR();
	wdr
	.dbline 559
; 	
; 	if (save_settings){
	lds R2,_save_settings
	tst R2
	breq L80
X31:
	.dbline 559
	.dbline 560
; 	   save_settings = NO;
	clr R2
	sts _save_settings,R2
	.dbline 561
; 	   }
L80:
	.dbline 562
; 	}
L78:
	.dbline 528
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
	.dbfile H:\OPENGE~1\M62XX\M6204\Software\atmel\working\v100w.c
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
