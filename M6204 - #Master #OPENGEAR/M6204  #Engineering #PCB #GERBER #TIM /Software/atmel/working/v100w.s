	.module v100w.c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6204\Software\atmel\working\v100w.c
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6204\Software\atmel\working\v100w.c
_no_lock_counter::
	.blkb 2
	.area idata
	.word 600
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6204\Software\atmel\working\v100w.c
	.dbsym e no_lock_counter _no_lock_counter i
_audio_leds_on::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6204\Software\atmel\working\v100w.c
	.dbsym e audio_leds_on _audio_leds_on c
_metadata_counter::
	.blkb 2
	.area idata
	.word 300
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6204\Software\atmel\working\v100w.c
	.dbsym e metadata_counter _metadata_counter i
_format_alternate::
	.blkb 1
	.area idata
	.byte 2
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6204\Software\atmel\working\v100w.c
	.dbsym e format_alternate _format_alternate c
_mod_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6204\Software\atmel\working\v100w.c
	.dbsym e mod_address _mod_address c
_slot_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6204\Software\atmel\working\v100w.c
	.dbsym e slot_address _slot_address c
_pslot_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6204\Software\atmel\working\v100w.c
	.dbsym e pslot_address _pslot_address c
_Dolby_card_installed::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6204\Software\atmel\working\v100w.c
	.dbsym e Dolby_card_installed _Dolby_card_installed c
_default_option::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6204\Software\atmel\working\v100w.c
	.dbsym e default_option _default_option c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6204\Software\atmel\working\v100w.c
	.dbfunc e wait _wait fV
;           time -> R16,R17
	.even
_wait::
	.dbline -1
	.dbline 80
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
	.dbline 81
; 	while(time){
	.dbline 82
; 		WDR();
	wdr
	.dbline 83
; 		time--;
	subi R16,1
	sbci R17,0
	.dbline 84
; 		}
L5:
	.dbline 81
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
	.dbline 89
; 			  
; }	 
; /*********************************************************************/
; void port_init(void)
; {
	.dbline 90
;  PORTA = 0xBF;		//Altera 0 through 7
	ldi R24,191
	out 0x2,R24
	.dbline 91
;  DDRA  = 0xFF;
	ldi R24,255
	out 0x1,R24
	.dbline 93
;  
;  PORTB = 0xFF; 		
	out 0x5,R24
	.dbline 94
;  DDRB  = 0x00;
	clr R2
	out 0x4,R2
	.dbline 96
;  
;  PORTC = 0xFF;		//Altera 8 through 15
	out 0x8,R24
	.dbline 97
;  DDRC  = 0xFF;
	out 0x7,R24
	.dbline 99
;  
;  PORTD = 0x7F;
	ldi R24,127
	out 0xb,R24
	.dbline 100
;  DDRD  = 0x7E;
	ldi R24,126
	out 0xa,R24
	.dbline 102
; 
;  PORTE = 0xFF;
	ldi R24,255
	out 0xe,R24
	.dbline 103
;  DDRE  = 0xFF;		//bit 1 tx output
	out 0xd,R24
	.dbline 105
; 
;  PORTF = 0x08;
	ldi R24,8
	out 0x11,R24
	.dbline 106
;  DDRF  = 0x00;
	out 0x10,R2
	.dbline 108
; 
;  PORTG = 0x10;
	ldi R24,16
	out 0x14,R24
	.dbline 109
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
	.dbline 115
; }
; /***********************************************************/
; //Watchdog initialize
; // prescale: 16K 
; void watchdog_init(void)
; {
	.dbline 116
;  WDR(); //this prevents a timout on enabling
	wdr
	.dbline 117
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
	.dbline 122
; }
; /************************************************************/
; //call this routine to initialize all peripherals
; void initialization(void)
; {
	.dbline 124
;  //stop errant interrupts until set up
;  CLI(); //disable all interrupts
	cli
	.dbline 126
;  //XDIV  = 0x00; //xtal divider
;  XMCRA = 0x00; //external memory
	clr R2
	sts 116,R2
	.dbline 127
;  port_init();
	xcall _port_init
	.dbline 128
;  watchdog_init();
	xcall _watchdog_init
	.dbline 129
;  adc_init();
	xcall _adc_init
	.dbline 131
;  
;  MCUCR = 0x00;
	clr R2
	out 0x35,R2
	.dbline 132
;  EICRA = 0x00; //extended ext ints
	sts 105,R2
	.dbline 133
;  EICRB = 0x00; //extended ext ints
	sts 106,R2
	.dbline 134
;  EIMSK = 0x00;
	out 0x1d,R2
	.dbline 136
;  
;  TIMSK0 = 0x00;  //the TIMSK and ETIMSK in M128 equivalents
	sts 110,R2
	.dbline 137
;  TIMSK1 = 0x00; //timer interrupt sources
	sts 111,R2
	.dbline 138
;  TIMSK2 = 0x00; //timer interrupt sources
	sts 112,R2
	.dbline 139
;  TIMSK3 = 0x00; //timer interrupt sources
	sts 113,R2
	.dbline 141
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
	.dbline 162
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
	.dbline 163
;  AES1_LED_OFF;
	cbi 0x2,4
	.dbline 164
;  AES2_LED_OFF;
	cbi 0x2,3
	.dbline 165
;  AES3_LED_OFF;
	cbi 0x2,2
	.dbline 166
;  AES4_LED_OFF;
	cbi 0x2,1
	.dbline 167
;  AES5_LED_OFF;
	cbi 0x2,0
	.dbline 168
;  AES6_LED_OFF;
	cbi 0xe,4
	.dbline 169
;  AES7_LED_OFF;
	cbi 0xe,5
	.dbline 170
;  AES8_LED_OFF;
	cbi 0xe,6
	.dbline 171
;  SD_LED_OFF;
	cbi 0x2,7
	.dbline 172
;  HD_LED_OFF;
	cbi 0x2,6
	.dbline 173
;  COM_ACTIVITY_LED_OFF;
	cbi 0x14,3
	.dbline 174
;  ERROR_LED_ON;
	sbi 0x2,5
	.dbline 175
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
	.dbline 281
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
	.dbline 284
;  unsigned char i;
;  
;  i = data ^ 0xFF;				   //invert data
	ldi R24,255
	ldi R25,0
	mov R10,R16
	clr R11
	eor R10,R24
	eor R11,R25
	.dbline 286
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
	.dbline 290
; }  
; /*****************************************************************/
; unsigned char MIRROR(unsigned char data)
; {
	.dbline 293
;  unsigned char data1;
;  
;  if ((data & BIT0) == 0)	  // moving bit 0
	sbrc R16,0
	rjmp L13
X1:
	.dbline 294
;  	data1 &= ~BIT7;
	andi R20,127
	xjmp L14
L13:
	.dbline 296
;  else
;  	data1 |= BIT7;
	ori R20,128
L14:
	.dbline 298
; 
;  if ((data & BIT1) == 0)	  // moving bit 1
	sbrc R16,1
	rjmp L15
X2:
	.dbline 299
;  	data1 &= ~BIT6;
	andi R20,191
	xjmp L16
L15:
	.dbline 301
;  else
;  	data1 |= BIT6;
	ori R20,64
L16:
	.dbline 303
; 	
;  if ((data & BIT2) == 0)	  // moving bit 2
	sbrc R16,2
	rjmp L17
X3:
	.dbline 304
;  	data1 &= ~BIT5;
	andi R20,223
	xjmp L18
L17:
	.dbline 306
;  else
;  	data1 |= BIT5;
	ori R20,32
L18:
	.dbline 308
; 	
;  if ((data & BIT3) == 0)	  // moving bit 3
	sbrc R16,3
	rjmp L19
X4:
	.dbline 309
;  	data1 &= ~BIT4;
	andi R20,239
	xjmp L20
L19:
	.dbline 311
;  else
;  	data1 |= BIT4;
	ori R20,16
L20:
	.dbline 313
; 
;  if ((data & BIT4) == 0)	  // moving bit 4
	sbrc R16,4
	rjmp L21
X5:
	.dbline 314
;  	data1 &= ~BIT3;
	andi R20,247
	xjmp L22
L21:
	.dbline 316
;  else
;  	data1 |= BIT3;
	ori R20,8
L22:
	.dbline 318
; 	
;  if ((data & BIT5) == 0)	  // moving bit 5
	sbrc R16,5
	rjmp L23
X6:
	.dbline 319
;  	data1 &= ~BIT2;
	andi R20,251
	xjmp L24
L23:
	.dbline 321
;  else
;  	data1 |= BIT2;
	ori R20,4
L24:
	.dbline 323
; 
; if ((data & BIT6) == 0)	  	  // moving bit 6
	sbrc R16,6
	rjmp L25
X7:
	.dbline 324
;  	data1 &= ~BIT1;
	andi R20,253
	xjmp L26
L25:
	.dbline 326
;  else
;  	data1 |= BIT1;
	ori R20,2
L26:
	.dbline 328
; 
;  if ((data & BIT7) == 0)	  // moving bit 7
	sbrc R16,7
	rjmp L27
X8:
	.dbline 329
;  	data1 &= ~BIT0;
	andi R20,254
	xjmp L28
L27:
	.dbline 331
;  else
;  	data1 |= BIT0;
	ori R20,1
L28:
	.dbline 333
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
	.dbline 337
; }
; /**************************************************************/
; void REFRESH_LEDS(void)
; {
	.dbline 338
;  if (aes1_lock)
	lds R2,_aes1_lock
	tst R2
	breq L30
X9:
	.dbline 339
;  	AES1_LED_ON;
	sbi 0x2,4
	xjmp L31
L30:
	.dbline 341
;  else
;  	AES1_LED_OFF;
	cbi 0x2,4
L31:
	.dbline 343
; 	
;  if (aes2_lock)
	lds R2,_aes2_lock
	tst R2
	breq L32
X10:
	.dbline 344
;  	AES2_LED_ON;
	sbi 0x2,3
	xjmp L33
L32:
	.dbline 346
;  else
;  	AES2_LED_OFF;
	cbi 0x2,3
L33:
	.dbline 348
; 	
;  if (aes3_lock)
	lds R2,_aes3_lock
	tst R2
	breq L34
X11:
	.dbline 349
;  	AES3_LED_ON;
	sbi 0x2,2
	xjmp L35
L34:
	.dbline 351
;  else
;  	AES3_LED_OFF;
	cbi 0x2,2
L35:
	.dbline 353
; 	
;  if (aes4_lock)
	lds R2,_aes4_lock
	tst R2
	breq L36
X12:
	.dbline 354
;  	AES4_LED_ON;
	sbi 0x2,1
	xjmp L37
L36:
	.dbline 356
;  else
;  	AES4_LED_OFF;
	cbi 0x2,1
L37:
	.dbline 358
; 	
;  if (aes5_lock)
	lds R2,_aes5_lock
	tst R2
	breq L38
X13:
	.dbline 359
;  	AES5_LED_ON;
	sbi 0x2,0
	xjmp L39
L38:
	.dbline 361
;  else
;  	AES5_LED_OFF;
	cbi 0x2,0
L39:
	.dbline 363
; 	
;  if (aes6_lock)
	lds R2,_aes6_lock
	tst R2
	breq L40
X14:
	.dbline 364
;  	AES6_LED_ON;
	sbi 0xe,4
	xjmp L41
L40:
	.dbline 366
;  else
;  	AES6_LED_OFF;
	cbi 0xe,4
L41:
	.dbline 368
; 	
;  if (aes7_lock)
	lds R2,_aes7_lock
	tst R2
	breq L42
X15:
	.dbline 369
;  	AES7_LED_ON;
	sbi 0xe,5
	xjmp L43
L42:
	.dbline 371
;  else
;  	AES7_LED_OFF;
	cbi 0xe,5
L43:
	.dbline 373
; 	
;  if (aes8_lock)
	lds R2,_aes8_lock
	tst R2
	breq L44
X16:
	.dbline 374
;  	AES8_LED_ON;
	sbi 0xe,6
	xjmp L45
L44:
	.dbline 376
;  else
;  	AES8_LED_OFF;
	cbi 0xe,6
L45:
	.dbline 378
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
	.dbline 383
;  
; }
; /*************************************************************************/
; void PROCESS_AUDIO_INFORMATION(void)
; {
	.dbline 384
;  if ((Astatus & BIT0) != 0)  //AES 1 LOCKED
	lds R2,_Astatus
	sbrs R2,0
	rjmp L47
X17:
	.dbline 385
;  	aes1_lock = YES;
	ldi R24,1
	sts _aes1_lock,R24
	xjmp L48
L47:
	.dbline 387
;  else
;     aes1_lock = NO;
	clr R2
	sts _aes1_lock,R2
L48:
	.dbline 389
;  
;  if ((Astatus & BIT1) != 0)  //AES 2 LOCKED
	lds R2,_Astatus
	sbrs R2,1
	rjmp L49
X18:
	.dbline 390
;  	aes2_lock = YES;
	ldi R24,1
	sts _aes2_lock,R24
	xjmp L50
L49:
	.dbline 392
;  else
;     aes2_lock = NO;
	clr R2
	sts _aes2_lock,R2
L50:
	.dbline 394
;  
;  if ((Astatus & BIT2) != 0)  //AES 3 LOCKED
	lds R2,_Astatus
	sbrs R2,2
	rjmp L51
X19:
	.dbline 395
;  	aes3_lock = YES;
	ldi R24,1
	sts _aes3_lock,R24
	xjmp L52
L51:
	.dbline 397
;  else
;     aes3_lock = NO;
	clr R2
	sts _aes3_lock,R2
L52:
	.dbline 399
; 
;  if ((Astatus & BIT3) != 0)  //AES 4 LOCKED
	lds R2,_Astatus
	sbrs R2,3
	rjmp L53
X20:
	.dbline 400
;  	aes4_lock = YES;
	ldi R24,1
	sts _aes4_lock,R24
	xjmp L54
L53:
	.dbline 402
;  else
;     aes4_lock = NO;
	clr R2
	sts _aes4_lock,R2
L54:
	.dbline 404
; 
;  if ((Astatus & BIT4) != 0)  //AES 5 LOCKED
	lds R2,_Astatus
	sbrs R2,4
	rjmp L55
X21:
	.dbline 405
;  	aes5_lock = YES;
	ldi R24,1
	sts _aes5_lock,R24
	xjmp L56
L55:
	.dbline 407
;  else
;     aes5_lock = NO;
	clr R2
	sts _aes5_lock,R2
L56:
	.dbline 409
; 
;  if ((Astatus & BIT5) != 0)  //AES 6 LOCKED
	lds R2,_Astatus
	sbrs R2,5
	rjmp L57
X22:
	.dbline 410
;  	aes6_lock = YES;
	ldi R24,1
	sts _aes6_lock,R24
	xjmp L58
L57:
	.dbline 412
;  else
;     aes6_lock = NO;
	clr R2
	sts _aes6_lock,R2
L58:
	.dbline 414
; 
;  if ((Astatus & BIT6) != 0)  //AES 7 LOCKED
	lds R2,_Astatus
	sbrs R2,6
	rjmp L59
X23:
	.dbline 415
;  	aes7_lock = YES;
	ldi R24,1
	sts _aes7_lock,R24
	xjmp L60
L59:
	.dbline 417
;  else
;     aes7_lock = NO;
	clr R2
	sts _aes7_lock,R2
L60:
	.dbline 419
; 
;  if ((Astatus & BIT7) != 0)  //AES 8 LOCKED
	lds R2,_Astatus
	sbrs R2,7
	rjmp L61
X24:
	.dbline 420
;  	aes8_lock = YES;
	ldi R24,1
	sts _aes8_lock,R24
	xjmp L62
L61:
	.dbline 422
;  else
;     aes8_lock = NO;
	clr R2
	sts _aes8_lock,R2
L62:
	.dbline -2
L46:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e main _main fV
	.even
_main::
	.dbline -1
	.dbline 431
; 
; }
; 
; 
; /****************************************************/
; // MAIN
; /****************************************************/
; void main()
; {
	.dbline 432
;  initialization();
	xcall _initialization
	.dbline 433
;  DATA_INITIALIZATION();
	xcall _DATA_INITIALIZATION
	.dbline 435
;    
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 437
;  
;  ALTERA_RESET(1000);
	ldi R16,1000
	ldi R17,3
	xcall _ALTERA_RESET
	.dbline 438
;  init_CS8416();
	xcall _init_CS8416
	.dbline 440
;  
;  WDR();
	wdr
	.dbline 443
;  
;  #ifdef DEBUG
;  WDR();
	wdr
	.dbline 444
;  SAVE_DATA(0x01, 0xAA);
	ldi R18,170
	ldi R16,1
	xcall _SAVE_DATA
	.dbline 445
;  WDR();
	wdr
	.dbline 446
;  SAVE_DATA(BOARD_ISSUE_ADDRESS, BOARD_ISSUE);
	ldi R18,1
	ldi R16,2
	xcall _SAVE_DATA
	.dbline 449
;  #endif
;  
;  if (READ_BOARD_ISSUE(BOARD_ISSUE_ADDRESS) == 0)
	ldi R16,2
	xcall _READ_BOARD_ISSUE
	tst R16
	brne L64
X25:
	.dbline 450
;  	board_revision = SPACE;
	ldi R24,32
	sts _board_revision,R24
	xjmp L67
L64:
	.dbline 452
;  else
;  	board_revision = 0x30 + READ_BOARD_ISSUE(BOARD_ISSUE_ADDRESS);
	ldi R16,2
	xcall _READ_BOARD_ISSUE
	mov R24,R16
	subi R24,208    ; addi 48
	sts _board_revision,R24
	xjmp L67
L66:
	.dbline 455
; 
;     
;  while (counter != 0){
	.dbline 456
;  	   WDR();
	wdr
	.dbline 457
; 	   AD_CONVERTER_SETUP();
	xcall _AD_CONVERTER_SETUP
	.dbline 458
; 	   slot_address = ADDRESS_TABLE(ad_result);
	lds R16,_ad_result
	lds R17,_ad_result+1
	xcall _ADDRESS_TABLE
	mov R10,R16
	sts _slot_address,R10
	.dbline 460
; 		
; 	   if (slot_address != pslot_address)
	lds R2,_pslot_address
	cp R16,R2
	breq L69
X26:
	.dbline 461
; 		   counter = COUNTER_CONSTANT;
	ldi R24,3
	sts _counter,R24
L69:
	.dbline 462
; 	   pslot_address = slot_address;
	lds R2,_slot_address
	sts _pslot_address,R2
	.dbline 463
; 	   }
L67:
	.dbline 455
	lds R2,_counter
	tst R2
	brne L66
X27:
	.dbline 466
; 
;    
;    WDR();
	wdr
	.dbline 469
;    
;    //slot_address = 10;
;    mod_address = moduleAddress(slot_address);
	lds R24,_slot_address
	subi R24,240    ; addi 16
	sts _mod_address,R24
	.dbline 470
;    DATA_SETUP();
	xcall _DATA_SETUP
	.dbline 471
;    CANinit();
	xcall _CANinit
	xjmp L72
L71:
	.dbline 473
;    
;  while(1){
	.dbline 475
; 
;     WDR();
	wdr
	.dbline 477
; 	
; 	Astatus = CS8416_READ_LOCK_ALL();
	xcall _CS8416_READ_LOCK_ALL
	mov R10,R16
	sts _Astatus,R10
	.dbline 478
; 	Astatus = INVERT_DATA(Astatus);
	xcall _INVERT_DATA
	mov R10,R16
	sts _Astatus,R10
	.dbline 480
; 	
; 	WDR();
	wdr
	.dbline 482
; 	
; 	PROCESS_AUDIO_INFORMATION();
	xcall _PROCESS_AUDIO_INFORMATION
	.dbline 483
; 	REFRESH_LEDS();							       // refresh the front panel leds
	xcall _REFRESH_LEDS
	.dbline 485
; 	
; 	WDR();
	wdr
	.dbline 487
; 	
; 	CAN_FUNCTIONS();
	xcall _CAN_FUNCTIONS
	.dbline 489
; 	
; 	WDR();
	wdr
	.dbline 491
; 	
; 	if (save_settings){
	lds R2,_save_settings
	tst R2
	breq L74
X28:
	.dbline 491
	.dbline 492
; 	   save_settings = NO;
	clr R2
	sts _save_settings,R2
	.dbline 493
; 	   }
L74:
	.dbline 494
; 	}
L72:
	.dbline 473
	xjmp L71
X29:
	.dbline -2
L63:
	.dbline 0 ; func end
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6204\Software\atmel\working\v100w.c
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
