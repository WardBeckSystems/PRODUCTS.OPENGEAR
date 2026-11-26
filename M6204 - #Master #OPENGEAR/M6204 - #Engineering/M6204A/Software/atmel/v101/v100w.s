	.module v100w.c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6204\M6204A\Software\atmel\v101-working\v100w.c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6204\M6204A\Software\atmel\v101-working\v100w.c
_no_lock_counter::
	.blkb 2
	.area idata
	.word 600
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6204\M6204A\Software\atmel\v101-working\v100w.c
	.dbsym e no_lock_counter _no_lock_counter i
_audio_leds_on::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6204\M6204A\Software\atmel\v101-working\v100w.c
	.dbsym e audio_leds_on _audio_leds_on c
_metadata_counter::
	.blkb 2
	.area idata
	.word 300
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6204\M6204A\Software\atmel\v101-working\v100w.c
	.dbsym e metadata_counter _metadata_counter i
_format_alternate::
	.blkb 1
	.area idata
	.byte 2
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6204\M6204A\Software\atmel\v101-working\v100w.c
	.dbsym e format_alternate _format_alternate c
_emb_aes1::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6204\M6204A\Software\atmel\v101-working\v100w.c
	.dbsym e emb_aes1 _emb_aes1 c
_emb_aes2::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6204\M6204A\Software\atmel\v101-working\v100w.c
	.dbsym e emb_aes2 _emb_aes2 c
_emb_aes3::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6204\M6204A\Software\atmel\v101-working\v100w.c
	.dbsym e emb_aes3 _emb_aes3 c
_emb_aes4::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6204\M6204A\Software\atmel\v101-working\v100w.c
	.dbsym e emb_aes4 _emb_aes4 c
_emb_aes5::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6204\M6204A\Software\atmel\v101-working\v100w.c
	.dbsym e emb_aes5 _emb_aes5 c
_emb_aes6::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6204\M6204A\Software\atmel\v101-working\v100w.c
	.dbsym e emb_aes6 _emb_aes6 c
_emb_aes7::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6204\M6204A\Software\atmel\v101-working\v100w.c
	.dbsym e emb_aes7 _emb_aes7 c
_emb_aes8::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6204\M6204A\Software\atmel\v101-working\v100w.c
	.dbsym e emb_aes8 _emb_aes8 c
_mod_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6204\M6204A\Software\atmel\v101-working\v100w.c
	.dbsym e mod_address _mod_address c
_slot_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6204\M6204A\Software\atmel\v101-working\v100w.c
	.dbsym e slot_address _slot_address c
_pslot_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6204\M6204A\Software\atmel\v101-working\v100w.c
	.dbsym e pslot_address _pslot_address c
_Dolby_card_installed::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6204\M6204A\Software\atmel\v101-working\v100w.c
	.dbsym e Dolby_card_installed _Dolby_card_installed c
_count::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6204\M6204A\Software\atmel\v101-working\v100w.c
	.dbsym e count _count c
_default_option::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6204\M6204A\Software\atmel\v101-working\v100w.c
	.dbsym e default_option _default_option c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6204\M6204A\Software\atmel\v101-working\v100w.c
	.dbfunc e wait _wait fV
;           time -> R16,R17
	.even
_wait::
	.dbline -1
	.dbline 90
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
; #include "common.h"
; #include "M6204.h"
; #include "CANmsg.h"
; #include "paramdef.h"
; #include "OpenGear.h"
; #include "ADC.h"
; #include "CAN.h"
; #include "gennum.h"
; #include "altera.h"
; #include "Dashboard.h"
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
; unsigned char emb_aes1=AES_AUDIO, emb_aes2=AES_AUDIO, emb_aes3=AES_AUDIO, emb_aes4=AES_AUDIO, emb_aes5=AES_AUDIO, emb_aes6=AES_AUDIO, emb_aes7=AES_AUDIO, emb_aes8=AES_AUDIO;
; 
; unsigned char mod_address = 0;
; 
; unsigned char slot_address = 0, pslot_address = 0;
; extern unsigned char sdi_format, aes1_lock, aes2_lock, aes3_lock, aes4_lock;
; unsigned char Dolby_card_installed = NO;
; 
; #define COUNT_MAX 	200
; unsigned char count = 0;
; 
; unsigned char gpi1_active, gpi2_active;
; unsigned char gpi2_pressed, gpi2_release;
; unsigned char gpi2_counter;
; unsigned char gpi1_status, pgpi1_status;
; unsigned char gpi2_status, pgpi2_status;
; unsigned char default_option = NO;
; 
; extern unsigned char Astatus;
; //unsigned int Emb_Astatus;
; 
; extern unsigned char board_revision;
; extern unsigned char save_settings;
;  
; unsigned char group1_mux_detect;
; unsigned char sd_fifo_full;
; unsigned char hd_group1_mux_detect;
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
; unsigned int INVERT_INT_DATA(unsigned int data);
; unsigned char INVERT_DATA(unsigned char data);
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
	.dbline 91
; 	while(time){
	.dbline 92
; 		WDR();
	wdr
	.dbline 93
; 		time--;
	subi R16,1
	sbci R17,0
	.dbline 94
; 		}
L5:
	.dbline 91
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
	.dbline 99
; 			  
; }	 
; /*********************************************************************/
; void port_init(void)
; {
	.dbline 100
;  PORTA = 0xBF;		//Altera 0 through 7
	ldi R24,191
	out 0x2,R24
	.dbline 101
;  DDRA  = 0xFF;
	ldi R24,255
	out 0x1,R24
	.dbline 103
;  
;  PORTB = 0xFF; 		
	out 0x5,R24
	.dbline 104
;  DDRB  = 0x7F;
	ldi R24,127
	out 0x4,R24
	.dbline 106
;  
;  PORTC = 0xFF;		//Altera 8 through 15
	ldi R24,255
	out 0x8,R24
	.dbline 107
;  DDRC  = 0x00;
	clr R2
	out 0x7,R2
	.dbline 109
;  
;  PORTD = 0x7F;
	ldi R24,127
	out 0xb,R24
	.dbline 110
;  DDRD  = 0x7E;
	ldi R24,126
	out 0xa,R24
	.dbline 112
; 
;  PORTE = 0xFF;
	ldi R24,255
	out 0xe,R24
	.dbline 113
;  DDRE  = 0xFF;		//bit 1 tx output
	out 0xd,R24
	.dbline 115
; 
;  PORTF = 0x00;
	out 0x11,R2
	.dbline 116
;  DDRF  = 0x08;
	ldi R24,8
	out 0x10,R24
	.dbline 118
; 
;  PORTG = 0x10;
	ldi R24,16
	out 0x14,R24
	.dbline 119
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
	.dbline 125
; }
; /***********************************************************/
; //Watchdog initialize
; // prescale: 16K 
; void watchdog_init(void)
; {
	.dbline 126
;  WDR(); //this prevents a timout on enabling
	wdr
	.dbline 127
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
	.dbline 132
; }
; /************************************************************/
; //call this routine to initialize all peripherals
; void initialization(void)
; {
	.dbline 134
;  //stop errant interrupts until set up
;  CLI(); //disable all interrupts
	cli
	.dbline 136
;  //XDIV  = 0x00; //xtal divider
;  XMCRA = 0x00; //external memory
	clr R2
	sts 116,R2
	.dbline 137
;  port_init();
	xcall _port_init
	.dbline 138
;  watchdog_init();
	xcall _watchdog_init
	.dbline 139
;  adc_init();
	xcall _adc_init
	.dbline 141
;  
;  MCUCR = 0x00;
	clr R2
	out 0x35,R2
	.dbline 142
;  EICRA = 0x00; //extended ext ints
	sts 105,R2
	.dbline 143
;  EICRB = 0x00; //extended ext ints
	sts 106,R2
	.dbline 144
;  EIMSK = 0x00;
	out 0x1d,R2
	.dbline 146
;  
;  TIMSK0 = 0x00;  //the TIMSK and ETIMSK in M128 equivalents
	sts 110,R2
	.dbline 147
;  TIMSK1 = 0x00; //timer interrupt sources
	sts 111,R2
	.dbline 148
;  TIMSK2 = 0x00; //timer interrupt sources
	sts 112,R2
	.dbline 149
;  TIMSK3 = 0x00; //timer interrupt sources
	sts 113,R2
	.dbline 151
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
	.dbline 172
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
	.dbline 173
;  AES1_LED_OFF;
	cbi 0x2,4
	.dbline 174
;  AES2_LED_OFF;
	cbi 0x2,3
	.dbline 175
;  AES3_LED_OFF;
	cbi 0x2,2
	.dbline 176
;  AES4_LED_OFF;
	cbi 0x2,1
	.dbline 177
;  AES5_LED_OFF;
	cbi 0x2,0
	.dbline 178
;  AES6_LED_OFF;
	cbi 0xe,4
	.dbline 179
;  AES7_LED_OFF;
	cbi 0xe,5
	.dbline 180
;  AES8_LED_OFF;
	cbi 0xe,6
	.dbline 181
;  SD_LED_OFF;
	cbi 0x2,7
	.dbline 182
;  HD_LED_OFF;
	cbi 0x2,6
	.dbline 183
;  COM_ACTIVITY_LED_OFF;
	cbi 0x14,3
	.dbline 184
;  ERROR_LED_ON;
	sbi 0x2,5
	.dbline 185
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
	.dbline 291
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
	.dbline 294
;  unsigned char i;
;  
;  i = data ^ 0xFF;				   //invert data
	ldi R24,255
	ldi R25,0
	mov R10,R16
	clr R11
	eor R10,R24
	eor R11,R25
	.dbline 296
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
	.dbfunc e INVERT_INT_DATA _INVERT_INT_DATA fi
;              i -> R10,R11
;           data -> R16,R17
	.even
_INVERT_INT_DATA::
	st -y,R10
	st -y,R11
	.dbline -1
	.dbline 300
; }  
; /*****************************************************************/
; unsigned int INVERT_INT_DATA(unsigned int data)
; {
	.dbline 303
;  unsigned int i;
;  
;  i = data ^ 0xFFFF;				   //invert data
	ldi R24,65535
	ldi R25,255
	movw R10,R16
	eor R10,R24
	eor R11,R25
	.dbline 305
; 
;  return i;
	movw R16,R10
	.dbline -2
L12:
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
	.dbline 310
; }  
; 
; /*****************************************************************/
; unsigned char MIRROR(unsigned char data)
; {
	.dbline 313
;  unsigned char data1;
;  
;  if ((data & BIT0) == 0)	  // moving bit 0
	sbrc R16,0
	rjmp L14
X1:
	.dbline 314
;  	data1 &= ~BIT7;
	andi R20,127
	xjmp L15
L14:
	.dbline 316
;  else
;  	data1 |= BIT7;
	ori R20,128
L15:
	.dbline 318
; 
;  if ((data & BIT1) == 0)	  // moving bit 1
	sbrc R16,1
	rjmp L16
X2:
	.dbline 319
;  	data1 &= ~BIT6;
	andi R20,191
	xjmp L17
L16:
	.dbline 321
;  else
;  	data1 |= BIT6;
	ori R20,64
L17:
	.dbline 323
; 	
;  if ((data & BIT2) == 0)	  // moving bit 2
	sbrc R16,2
	rjmp L18
X3:
	.dbline 324
;  	data1 &= ~BIT5;
	andi R20,223
	xjmp L19
L18:
	.dbline 326
;  else
;  	data1 |= BIT5;
	ori R20,32
L19:
	.dbline 328
; 	
;  if ((data & BIT3) == 0)	  // moving bit 3
	sbrc R16,3
	rjmp L20
X4:
	.dbline 329
;  	data1 &= ~BIT4;
	andi R20,239
	xjmp L21
L20:
	.dbline 331
;  else
;  	data1 |= BIT4;
	ori R20,16
L21:
	.dbline 333
; 
;  if ((data & BIT4) == 0)	  // moving bit 4
	sbrc R16,4
	rjmp L22
X5:
	.dbline 334
;  	data1 &= ~BIT3;
	andi R20,247
	xjmp L23
L22:
	.dbline 336
;  else
;  	data1 |= BIT3;
	ori R20,8
L23:
	.dbline 338
; 	
;  if ((data & BIT5) == 0)	  // moving bit 5
	sbrc R16,5
	rjmp L24
X6:
	.dbline 339
;  	data1 &= ~BIT2;
	andi R20,251
	xjmp L25
L24:
	.dbline 341
;  else
;  	data1 |= BIT2;
	ori R20,4
L25:
	.dbline 343
; 
; if ((data & BIT6) == 0)	  	  // moving bit 6
	sbrc R16,6
	rjmp L26
X7:
	.dbline 344
;  	data1 &= ~BIT1;
	andi R20,253
	xjmp L27
L26:
	.dbline 346
;  else
;  	data1 |= BIT1;
	ori R20,2
L27:
	.dbline 348
; 
;  if ((data & BIT7) == 0)	  // moving bit 7
	sbrc R16,7
	rjmp L28
X8:
	.dbline 349
;  	data1 &= ~BIT0;
	andi R20,254
	xjmp L29
L28:
	.dbline 351
;  else
;  	data1 |= BIT0;
	ori R20,1
L29:
	.dbline 353
; 	
;  return data1;
	mov R16,R20
	.dbline -2
L13:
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
	.dbline 421
; }
; /**************************************************************
; void REFRESH_LEDS(void)
; {
;  if (sdi_format == SD_FORMAT){
;  	HD_LED_OFF;
; 	ERROR_LED_OFF;
; 	SD_LED_ON;
; 	}
;  else if (sdi_format == HD_FORMAT){
;  	HD_LED_ON;
; 	SD_LED_ON;
; 	ERROR_LED_OFF;
; 	}
;  else{
;  	HD_LED_OFF;
; 	SD_LED_OFF;
; 	ERROR_LED_ON;
; 	}
;  
;  if (aes1_lock)
;  	AES1_LED_ON;
;  else
;  	AES1_LED_OFF;
; 	
;  if (aes2_lock)
;  	AES2_LED_ON;
;  else
;  	AES2_LED_OFF;
; 	
;  if (aes3_lock)
;  	AES3_LED_ON;
;  else
;  	AES3_LED_OFF;
; 	
;  if (aes4_lock)
;  	AES4_LED_ON;
;  else
;  	AES4_LED_OFF;
; 	
;  if (aes5_lock)
;  	AES5_LED_ON;
;  else
;  	AES5_LED_OFF;
; 	
;  if (aes6_lock)
;  	AES6_LED_ON;
;  else
;  	AES6_LED_OFF;
; 	
;  if (aes7_lock)
;  	AES7_LED_ON;
;  else
;  	AES7_LED_OFF;
; 	
;  if (aes8_lock)
;  	AES8_LED_ON;
;  else
;  	AES8_LED_OFF;
; 	
; 
; 	
;  CASCADE_LED_OFF;
;  
; }
; /*************************************************************************/
; void REFRESH_LEDS(void)
; {
	.dbline 422
;  if (sdi_format == SD_FORMAT){
	lds R24,_sdi_format
	cpi R24,1
	brne L31
X9:
	.dbline 422
	.dbline 423
;  	HD_LED_OFF;
	cbi 0x2,6
	.dbline 424
; 	ERROR_LED_OFF;
	cbi 0x2,5
	.dbline 425
; 	SD_LED_ON;
	sbi 0x2,7
	.dbline 426
; 	}
	xjmp L32
L31:
	.dbline 427
;  else if (sdi_format == HD_FORMAT){
	lds R24,_sdi_format
	cpi R24,2
	brne L33
X10:
	.dbline 427
	.dbline 428
;  	HD_LED_ON;
	sbi 0x2,6
	.dbline 429
; 	SD_LED_ON;
	sbi 0x2,7
	.dbline 430
; 	ERROR_LED_OFF;
	cbi 0x2,5
	.dbline 431
; 	}
	xjmp L34
L33:
	.dbline 432
;  else if (smpte){
	lds R2,_smpte
	tst R2
	breq L35
X11:
	.dbline 432
	.dbline 433
;  	HD_LED_OFF;
	cbi 0x2,6
	.dbline 434
; 	ERROR_LED_OFF;
	cbi 0x2,5
	.dbline 435
; 	SD_LED_ON;
	sbi 0x2,7
	.dbline 436
; 	}
	xjmp L36
L35:
	.dbline 437
;  else{
	.dbline 438
;  	HD_LED_OFF;
	cbi 0x2,6
	.dbline 439
; 	SD_LED_OFF;
	cbi 0x2,7
	.dbline 440
; 	ERROR_LED_ON;
	sbi 0x2,5
	.dbline 441
; 	}
L36:
L34:
L32:
	.dbline 454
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
; 
;   if (aes1_lock)
	lds R2,_aes1_lock
	tst R2
	breq L37
X12:
	.dbline 455
;  	AES1_LED_ON;
	sbi 0x2,4
	xjmp L38
L37:
	.dbline 457
;  else
;  	AES1_LED_OFF;
	cbi 0x2,4
L38:
	.dbline 459
; 	
;  if (aes2_lock)
	lds R2,_aes2_lock
	tst R2
	breq L39
X13:
	.dbline 460
;  	AES2_LED_ON;
	sbi 0x2,3
	xjmp L40
L39:
	.dbline 462
;  else
;  	AES2_LED_OFF;
	cbi 0x2,3
L40:
	.dbline 464
; 	
;  if (aes3_lock)
	lds R2,_aes3_lock
	tst R2
	breq L41
X14:
	.dbline 465
;  	AES3_LED_ON;
	sbi 0x2,2
	xjmp L42
L41:
	.dbline 467
;  else
;  	AES3_LED_OFF;
	cbi 0x2,2
L42:
	.dbline 469
; 	
;  if (aes4_lock)
	lds R2,_aes4_lock
	tst R2
	breq L43
X15:
	.dbline 470
;  	AES4_LED_ON;
	sbi 0x2,1
	xjmp L44
L43:
	.dbline 472
;  else
;  	AES4_LED_OFF;
	cbi 0x2,1
L44:
	.dbline 474
; 	
;  if (aes5_lock)
	lds R2,_aes5_lock
	tst R2
	breq L45
X16:
	.dbline 475
;  	AES5_LED_ON;
	sbi 0x2,0
	xjmp L46
L45:
	.dbline 477
;  else
;  	AES5_LED_OFF;
	cbi 0x2,0
L46:
	.dbline 479
; 	
;  if (aes6_lock)
	lds R2,_aes6_lock
	tst R2
	breq L47
X17:
	.dbline 480
;  	AES6_LED_ON;
	sbi 0xe,4
	xjmp L48
L47:
	.dbline 482
;  else
;  	AES6_LED_OFF;
	cbi 0xe,4
L48:
	.dbline 484
; 	
;  if (aes7_lock)
	lds R2,_aes7_lock
	tst R2
	breq L49
X18:
	.dbline 485
;  	AES7_LED_ON;
	sbi 0xe,5
	xjmp L50
L49:
	.dbline 487
;  else
;  	AES7_LED_OFF;
	cbi 0xe,5
L50:
	.dbline 489
; 	
;  if (aes8_lock)
	lds R2,_aes8_lock
	tst R2
	breq L51
X19:
	.dbline 490
;  	AES8_LED_ON;
	sbi 0xe,6
	xjmp L52
L51:
	.dbline 492
;  else
;  	AES8_LED_OFF;
	cbi 0xe,6
L52:
	.dbline 494
; 		
;  if ((emb_aes1_cha == EMB_AUDIO)||(emb_aes2_cha == EMB_AUDIO)||(emb_aes3_cha == EMB_AUDIO)||(emb_aes4_cha == EMB_AUDIO)||(emb_aes5_cha == EMB_AUDIO)||(emb_aes6_cha == EMB_AUDIO)||(emb_aes7_cha == EMB_AUDIO)||(emb_aes8_cha == EMB_AUDIO))
	lds R2,_emb_aes1_cha
	tst R2
	breq L61
X20:
	lds R2,_emb_aes2_cha
	tst R2
	breq L61
X21:
	lds R2,_emb_aes3_cha
	tst R2
	breq L61
X22:
	lds R2,_emb_aes4_cha
	tst R2
	breq L61
X23:
	lds R2,_emb_aes5_cha
	tst R2
	breq L61
X24:
	lds R2,_emb_aes6_cha
	tst R2
	breq L61
X25:
	lds R2,_emb_aes7_cha
	tst R2
	breq L61
X26:
	lds R2,_emb_aes8_cha
	tst R2
	brne L53
X27:
L61:
	.dbline 495
;  	CASCADE_LED_ON;
	sbi 0xe,7
	xjmp L54
L53:
	.dbline 497
;  else
;  	 CASCADE_LED_OFF;
	cbi 0xe,7
L54:
	.dbline 499
;  
; if (sdi_format == HD_FORMAT){ 
	lds R24,_sdi_format
	cpi R24,2
	breq X89
	xjmp L62
X89:
X28:
	.dbline 499
	.dbline 500
;  if ((audio_group_detect & BIT0) != 0){
	lds R2,_audio_group_detect
	sbrs R2,0
	rjmp L64
X29:
	.dbline 500
	.dbline 501
;  	if (emb_aes1_compressed){
	lds R2,_emb_aes1_compressed
	tst R2
	breq L66
X30:
	.dbline 501
	.dbline 502
; 	   if (emb_aes1_format == PC_DOLBY_AC3)
	lds R24,_emb_aes1_format
	cpi R24,1
	brne L68
X31:
	.dbline 503
; 	   	  aes_lock1 = DOLBY_AC3;
	ldi R24,2
	sts _aes_lock1,R24
	xjmp L67
L68:
	.dbline 504
; 	   else if (emb_aes1_format == PC_DOLBY_E)
	lds R24,_emb_aes1_format
	cpi R24,2
	brne L70
X32:
	.dbline 505
; 	   	  aes_lock1 = DOLBY_E;
	ldi R24,3
	sts _aes_lock1,R24
	xjmp L67
L70:
	.dbline 507
; 	   else
; 	   	  aes_lock1 = COMPRESSED;
	ldi R24,4
	sts _aes_lock1,R24
	.dbline 508
; 	   }
	xjmp L67
L66:
	.dbline 510
; 	else
; 		aes_lock1 = PCM;
	ldi R24,1
	sts _aes_lock1,R24
L67:
	.dbline 512
; 	
; 	if (emb_aes2_compressed){
	lds R2,_emb_aes2_compressed
	tst R2
	breq L72
X33:
	.dbline 512
	.dbline 513
; 	   if (emb_aes2_format == PC_DOLBY_AC3)
	lds R24,_emb_aes2_format
	cpi R24,1
	brne L74
X34:
	.dbline 514
; 	   	  aes_lock2 = DOLBY_AC3;
	ldi R24,2
	sts _aes_lock2,R24
	xjmp L65
L74:
	.dbline 515
; 	   else if (emb_aes2_format == PC_DOLBY_E)
	lds R24,_emb_aes2_format
	cpi R24,2
	brne L76
X35:
	.dbline 516
; 	   		aes_lock2 = DOLBY_E;
	ldi R24,3
	sts _aes_lock2,R24
	xjmp L65
L76:
	.dbline 518
; 	   else
; 	   	   aes_lock2 = COMPRESSED;
	ldi R24,4
	sts _aes_lock2,R24
	.dbline 519
; 	   }
	xjmp L65
L72:
	.dbline 521
; 	else
; 		aes_lock2 = PCM;
	ldi R24,1
	sts _aes_lock2,R24
	.dbline 524
; 	
; 	//AES1_LED_ON;
; 	}
	xjmp L65
L64:
	.dbline 525
;  else{
	.dbline 526
;     aes_lock1 = NO_LOCK;
	clr R2
	sts _aes_lock1,R2
	.dbline 527
; 	aes_lock2 = NO_LOCK;
	sts _aes_lock2,R2
	.dbline 529
; 	//AES1_LED_OFF;
; 	}
L65:
	.dbline 531
;  
;  if ((audio_group_detect & BIT1) != 0){
	lds R2,_audio_group_detect
	sbrs R2,1
	rjmp L78
X36:
	.dbline 531
	.dbline 532
;  	if (emb_aes3_compressed){
	lds R2,_emb_aes3_compressed
	tst R2
	breq L80
X37:
	.dbline 532
	.dbline 533
; 	   if (emb_aes3_format == PC_DOLBY_AC3)
	lds R24,_emb_aes3_format
	cpi R24,1
	brne L82
X38:
	.dbline 534
; 	   	  aes_lock3 = DOLBY_AC3;
	ldi R24,2
	sts _aes_lock3,R24
	xjmp L81
L82:
	.dbline 535
; 	   else if (emb_aes3_format == PC_DOLBY_E)
	lds R24,_emb_aes3_format
	cpi R24,2
	brne L84
X39:
	.dbline 536
; 	   	  aes_lock3 = DOLBY_E;
	ldi R24,3
	sts _aes_lock3,R24
	xjmp L81
L84:
	.dbline 538
; 	   else
; 	   	  aes_lock3 = COMPRESSED;
	ldi R24,4
	sts _aes_lock3,R24
	.dbline 539
; 	   }
	xjmp L81
L80:
	.dbline 541
; 	else
; 	   aes_lock3 = PCM;
	ldi R24,1
	sts _aes_lock3,R24
L81:
	.dbline 544
; 	   
; 	
; 	if (emb_aes4_compressed){
	lds R2,_emb_aes4_compressed
	tst R2
	breq L86
X40:
	.dbline 544
	.dbline 545
; 	   if (emb_aes4_format == PC_DOLBY_AC3)
	lds R24,_emb_aes4_format
	cpi R24,1
	brne L88
X41:
	.dbline 546
; 	   	  aes_lock4 = DOLBY_AC3;
	ldi R24,2
	sts _aes_lock4,R24
	xjmp L79
L88:
	.dbline 547
; 	   else if (emb_aes4_format == PC_DOLBY_E)
	lds R24,_emb_aes4_format
	cpi R24,2
	brne L90
X42:
	.dbline 548
; 	   		aes_lock4 = DOLBY_E;
	ldi R24,3
	sts _aes_lock4,R24
	xjmp L79
L90:
	.dbline 550
; 	   else
; 	   	   aes_lock4 = COMPRESSED;
	ldi R24,4
	sts _aes_lock4,R24
	.dbline 551
; 	   }
	xjmp L79
L86:
	.dbline 553
; 	else
; 		aes_lock4 = PCM;
	ldi R24,1
	sts _aes_lock4,R24
	.dbline 556
; 	
; 	//AES2_LED_ON;
; 	}
	xjmp L79
L78:
	.dbline 557
;  else{
	.dbline 558
;     aes_lock3 = NO_LOCK;
	clr R2
	sts _aes_lock3,R2
	.dbline 559
; 	aes_lock4 = NO_LOCK;
	sts _aes_lock4,R2
	.dbline 561
; 	//AES2_LED_OFF;
; 	}
L79:
	.dbline 563
;  
;  if ((audio_group_detect & BIT2) != 0){
	lds R2,_audio_group_detect
	sbrs R2,2
	rjmp L92
X43:
	.dbline 563
	.dbline 564
;  	if (emb_aes5_compressed){
	lds R2,_emb_aes5_compressed
	tst R2
	breq L94
X44:
	.dbline 564
	.dbline 565
; 	   if (emb_aes5_format == PC_DOLBY_AC3)
	lds R24,_emb_aes5_format
	cpi R24,1
	brne L96
X45:
	.dbline 566
; 	   	  aes_lock5 = DOLBY_AC3;
	ldi R24,2
	sts _aes_lock5,R24
	xjmp L95
L96:
	.dbline 567
; 	   else if (emb_aes5_format == PC_DOLBY_E)
	lds R24,_emb_aes5_format
	cpi R24,2
	brne L98
X46:
	.dbline 568
; 	   		aes_lock5 = DOLBY_E;
	ldi R24,3
	sts _aes_lock5,R24
	xjmp L95
L98:
	.dbline 570
; 	   else
; 	   	   aes_lock5 = COMPRESSED;
	ldi R24,4
	sts _aes_lock5,R24
	.dbline 571
; 	   }
	xjmp L95
L94:
	.dbline 573
; 	else
; 		aes_lock5 = PCM;
	ldi R24,1
	sts _aes_lock5,R24
L95:
	.dbline 575
; 		
; 	if (emb_aes6_compressed){
	lds R2,_emb_aes6_compressed
	tst R2
	breq L100
X47:
	.dbline 575
	.dbline 576
; 	   if (emb_aes6_format == PC_DOLBY_AC3)
	lds R24,_emb_aes6_format
	cpi R24,1
	brne L102
X48:
	.dbline 577
; 	   	  aes_lock6 = DOLBY_AC3;
	ldi R24,2
	sts _aes_lock6,R24
	xjmp L93
L102:
	.dbline 578
; 	   else if (emb_aes6_format == PC_DOLBY_E)
	lds R24,_emb_aes6_format
	cpi R24,2
	brne L104
X49:
	.dbline 579
; 	   		aes_lock6 = DOLBY_E;
	ldi R24,3
	sts _aes_lock6,R24
	xjmp L93
L104:
	.dbline 581
; 	   else
; 	   	   aes_lock6 = COMPRESSED;
	ldi R24,4
	sts _aes_lock6,R24
	.dbline 582
; 	   }
	xjmp L93
L100:
	.dbline 584
; 	else
; 	   aes_lock6 = PCM;
	ldi R24,1
	sts _aes_lock6,R24
	.dbline 587
; 	   
; 	//AES3_LED_ON;
; 	}
	xjmp L93
L92:
	.dbline 588
;  else{
	.dbline 589
;     aes_lock5 = NO_LOCK;
	clr R2
	sts _aes_lock5,R2
	.dbline 590
; 	aes_lock6 = NO_LOCK;
	sts _aes_lock6,R2
	.dbline 592
; 	//AES3_LED_OFF;
; 	}
L93:
	.dbline 594
; 
;  if ((audio_group_detect & BIT3) != 0){
	lds R2,_audio_group_detect
	sbrs R2,3
	rjmp L106
X50:
	.dbline 594
	.dbline 595
;  	if (emb_aes7_compressed){
	lds R2,_emb_aes7_compressed
	tst R2
	breq L108
X51:
	.dbline 595
	.dbline 596
; 	   if (emb_aes7_format == PC_DOLBY_AC3)
	lds R24,_emb_aes7_format
	cpi R24,1
	brne L110
X52:
	.dbline 597
; 	   	  aes_lock7 = DOLBY_AC3;
	ldi R24,2
	sts _aes_lock7,R24
	xjmp L109
L110:
	.dbline 598
; 	   else if (emb_aes7_format == PC_DOLBY_E)
	lds R24,_emb_aes7_format
	cpi R24,2
	brne L112
X53:
	.dbline 599
; 	   		aes_lock7 = DOLBY_E;
	ldi R24,3
	sts _aes_lock7,R24
	xjmp L109
L112:
	.dbline 601
; 	   else
; 	   	   aes_lock7 = COMPRESSED;
	ldi R24,4
	sts _aes_lock7,R24
	.dbline 602
; 	   }
	xjmp L109
L108:
	.dbline 604
; 	else
; 		aes_lock7 = PCM;
	ldi R24,1
	sts _aes_lock7,R24
L109:
	.dbline 606
; 		
; 	if (emb_aes8_compressed){
	lds R2,_emb_aes8_compressed
	tst R2
	breq L114
X54:
	.dbline 606
	.dbline 607
; 	   if (emb_aes8_format == PC_DOLBY_AC3)
	lds R24,_emb_aes8_format
	cpi R24,1
	brne L116
X55:
	.dbline 608
; 	   	  aes_lock8 = DOLBY_AC3;
	ldi R24,2
	sts _aes_lock8,R24
	xjmp L63
L116:
	.dbline 609
; 	   else if (emb_aes8_format == PC_DOLBY_E)
	lds R24,_emb_aes8_format
	cpi R24,2
	brne L118
X56:
	.dbline 610
; 	   		aes_lock8 = DOLBY_E;
	ldi R24,3
	sts _aes_lock8,R24
	xjmp L63
L118:
	.dbline 612
; 	   else
; 	   	   aes_lock8 = COMPRESSED;
	ldi R24,4
	sts _aes_lock8,R24
	.dbline 613
; 	   }
	xjmp L63
L114:
	.dbline 615
; 	else
; 	   aes_lock8 = PCM;
	ldi R24,1
	sts _aes_lock8,R24
	.dbline 618
; 	   
; 	//AES4_LED_ON;
; 	}
	xjmp L63
L106:
	.dbline 619
;  else{
	.dbline 620
;     aes_lock7 = NO_LOCK;
	clr R2
	sts _aes_lock7,R2
	.dbline 621
; 	aes_lock8 = NO_LOCK;
	sts _aes_lock8,R2
	.dbline 623
; 	//AES4_LED_OFF;
; 	}
	.dbline 624
;  }
	xjmp L63
L62:
	.dbline 625
; else{
	.dbline 766
; /*
;   if ((INVERT_INT_DATA(Emb_Astatus) & (0x0003)) != 0){
;   	 if (emb_aes1_compressed){
; 	   if (emb_aes1_format == PC_DOLBY_AC3)
; 	   	  aes_lock1 = DOLBY_AC3;
; 	   else if (emb_aes1_format == PC_DOLBY_E)
; 	   	  aes_lock1 = DOLBY_E;
; 	   else
; 	   	  aes_lock1 = COMPRESSED;
; 	   }
; 	else
; 		aes_lock1 = PCM;
; 	
; 	 aes1_chact = AES1_ACTIVE;
; 	 }
;   else{
;   	 aes_lock1 = NO;
; 	 aes1_chact = NO;
; 	 }
;   
;   if ((INVERT_INT_DATA(Emb_Astatus) & (0x000C)) != 0){
;   	 if (emb_aes2_compressed){
; 	   if (emb_aes2_format == PC_DOLBY_AC3)
; 	   	  aes_lock2 = DOLBY_AC3;
; 	   else if (emb_aes1_format == PC_DOLBY_E)
; 	   	  aes_lock2 = DOLBY_E;
; 	   else
; 	   	  aes_lock2 = COMPRESSED;
; 	   }
; 	else
; 		aes_lock2 = PCM;
; 	
; 	aes2_chact = AES2_ACTIVE;
; 	 
; 	}
;   else{
;   	 aes_lock2 = NO;
; 	 aes2_chact = NO;
; 	 }
;   
;   if ((INVERT_INT_DATA(Emb_Astatus) & (0x0030)) != 0){
;   	 if (emb_aes3_compressed){
; 	   if (emb_aes3_format == PC_DOLBY_AC3)
; 	   	  aes_lock3 = DOLBY_AC3;
; 	   else if (emb_aes3_format == PC_DOLBY_E)
; 	   	  aes_lock3 = DOLBY_E;
; 	   else
; 	   	  aes_lock3 = COMPRESSED;
; 	   }
; 	else
; 		aes_lock3 = PCM;
; 	
; 	aes3_chact = AES3_ACTIVE;
; 	}
;   else{
;   	 aes_lock3 = NO;
; 	 aes3_chact = NO;
; 	 }
;   
;   if ((INVERT_INT_DATA(Emb_Astatus) & (0x00C0)) != 0){
;   	 if (emb_aes4_compressed){
; 	   if (emb_aes4_format == PC_DOLBY_AC3)
; 	   	  aes_lock4 = DOLBY_AC3;
; 	   else if (emb_aes4_format == PC_DOLBY_E)
; 	   	  aes_lock4 = DOLBY_E;
; 	   else
; 	   	  aes_lock4 = COMPRESSED;
; 	   }
; 	else
; 		aes_lock4 = PCM;
; 	
; 	aes4_chact = AES4_ACTIVE;
; 		
; 	}
;   else{
;   	 aes_lock4 = NO;
; 	 aes4_chact = NO;
; 	 }
;   
;   if ((INVERT_INT_DATA(Emb_Astatus) & (0x0300)) != 0){
;   	 if (emb_aes5_compressed){
; 	   if (emb_aes5_format == PC_DOLBY_AC3)
; 	   	  aes_lock5 = DOLBY_AC3;
; 	   else if (emb_aes5_format == PC_DOLBY_E)
; 	   	  aes_lock5 = DOLBY_E;
; 	   else
; 	   	  aes_lock5 = COMPRESSED;
; 	   }
; 	else
; 		aes_lock5 = PCM;
; 	}
;   else
;   	 aes_lock5 = NO;
;   
;   if ((INVERT_INT_DATA(Emb_Astatus) & (0x0C00)) != 0){
;   	 if (emb_aes6_compressed){
; 	   if (emb_aes6_format == PC_DOLBY_AC3)
; 	   	  aes_lock6 = DOLBY_AC3;
; 	   else if (emb_aes6_format == PC_DOLBY_E)
; 	   	  aes_lock6 = DOLBY_E;
; 	   else
; 	   	  aes_lock6 = COMPRESSED;
; 	   }
; 	else
; 		aes_lock6 = PCM;
; 	}
;   else
;   	 aes_lock6 = NO;
;   
;   if ((INVERT_INT_DATA(Emb_Astatus) & (0x3000)) != 0){
;     if (emb_aes7_compressed){
; 	   if (emb_aes7_format == PC_DOLBY_AC3)
; 	   	  aes_lock7 = DOLBY_AC3;
; 	   else if (emb_aes7_format == PC_DOLBY_E)
; 	   	  aes_lock7 = DOLBY_E;
; 	   else
; 	   	  aes_lock7 = COMPRESSED;
; 	   }
; 	else
; 		aes_lock7 = PCM;
; 	}
;   else
;   	 aes_lock7 = NO;
;   
;   if ((INVERT_INT_DATA(Emb_Astatus) & (0xC000)) != 0){
;   	if (emb_aes8_compressed){
; 	   if (emb_aes8_format == PC_DOLBY_AC3)
; 	   	  aes_lock8 = DOLBY_AC3;
; 	   else if (emb_aes8_format == PC_DOLBY_E)
; 	   	  aes_lock8 = DOLBY_E;
; 	   else
; 	   	  aes_lock8 = COMPRESSED;
; 	   }
; 	else
; 		aes_lock8 = PCM;
; 	}
;   else
;   	 aes_lock8 = NO;
;   */
;   
;  if ((INVERT_INT_DATA(Emb_Astatus) & (0x0003)) == 0){
	lds R16,_Emb_Astatus
	lds R17,_Emb_Astatus+1
	xcall _INVERT_INT_DATA
	movw R24,R16
	andi R24,3
	andi R25,0
	cpi R24,0
	cpc R24,R25
	brne L120
X57:
	.dbline 766
	.dbline 767
;   	 if (emb_aes1_compressed){
	lds R2,_emb_aes1_compressed
	tst R2
	breq L122
X58:
	.dbline 767
	.dbline 768
; 	   if (emb_aes1_format == PC_DOLBY_AC3)
	lds R24,_emb_aes1_format
	cpi R24,1
	brne L124
X59:
	.dbline 769
; 	   	  aes_lock1 = DOLBY_AC3;
	ldi R24,2
	sts _aes_lock1,R24
	xjmp L123
L124:
	.dbline 770
; 	   else if (emb_aes1_format == PC_DOLBY_E)
	lds R24,_emb_aes1_format
	cpi R24,2
	brne L126
X60:
	.dbline 771
; 	   	  aes_lock1 = DOLBY_E;
	ldi R24,3
	sts _aes_lock1,R24
	xjmp L123
L126:
	.dbline 773
; 	   else
; 	   	  aes_lock1 = COMPRESSED;
	ldi R24,4
	sts _aes_lock1,R24
	.dbline 774
; 	   }
	xjmp L123
L122:
	.dbline 776
; 	else
; 		aes_lock1 = PCM;
	ldi R24,1
	sts _aes_lock1,R24
L123:
	.dbline 778
; 	
; 	 aes1_chact = AES1_ACTIVE;
	ldi R24,1
	sts _aes1_chact,R24
	.dbline 779
; 	 }
	xjmp L121
L120:
	.dbline 780
;   else{
	.dbline 781
;   	 aes_lock1 = NO;
	clr R2
	sts _aes_lock1,R2
	.dbline 782
; 	 aes1_chact = NO;
	sts _aes1_chact,R2
	.dbline 783
; 	 }
L121:
	.dbline 785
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
	brne L128
X61:
	.dbline 785
	.dbline 786
;   	 if (emb_aes2_compressed){
	lds R2,_emb_aes2_compressed
	tst R2
	breq L130
X62:
	.dbline 786
	.dbline 787
; 	   if (emb_aes2_format == PC_DOLBY_AC3)
	lds R24,_emb_aes2_format
	cpi R24,1
	brne L132
X63:
	.dbline 788
; 	   	  aes_lock2 = DOLBY_AC3;
	ldi R24,2
	sts _aes_lock2,R24
	xjmp L131
L132:
	.dbline 789
; 	   else if (emb_aes2_format == PC_DOLBY_E)
	lds R24,_emb_aes2_format
	cpi R24,2
	brne L134
X64:
	.dbline 790
; 	   	  aes_lock2 = DOLBY_E;
	ldi R24,3
	sts _aes_lock2,R24
	xjmp L131
L134:
	.dbline 792
; 	   else
; 	   	  aes_lock2 = COMPRESSED;
	ldi R24,4
	sts _aes_lock2,R24
	.dbline 793
; 	   }
	xjmp L131
L130:
	.dbline 795
; 	else
; 		aes_lock2 = PCM;
	ldi R24,1
	sts _aes_lock2,R24
L131:
	.dbline 797
; 	
; 	aes2_chact = AES2_ACTIVE;
	ldi R24,2
	sts _aes2_chact,R24
	.dbline 799
; 	 
; 	}
	xjmp L129
L128:
	.dbline 800
;   else{
	.dbline 801
;   	 aes_lock2 = NO;
	clr R2
	sts _aes_lock2,R2
	.dbline 802
; 	 aes2_chact = NO;
	sts _aes2_chact,R2
	.dbline 803
; 	 }
L129:
	.dbline 805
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
	brne L136
X65:
	.dbline 805
	.dbline 806
;   	 if (emb_aes3_compressed){
	lds R2,_emb_aes3_compressed
	tst R2
	breq L138
X66:
	.dbline 806
	.dbline 807
; 	   if (emb_aes3_format == PC_DOLBY_AC3)
	lds R24,_emb_aes3_format
	cpi R24,1
	brne L140
X67:
	.dbline 808
; 	   	  aes_lock3 = DOLBY_AC3;
	ldi R24,2
	sts _aes_lock3,R24
	xjmp L139
L140:
	.dbline 809
; 	   else if (emb_aes3_format == PC_DOLBY_E)
	lds R24,_emb_aes3_format
	cpi R24,2
	brne L142
X68:
	.dbline 810
; 	   	  aes_lock3 = DOLBY_E;
	ldi R24,3
	sts _aes_lock3,R24
	xjmp L139
L142:
	.dbline 812
; 	   else
; 	   	  aes_lock3 = COMPRESSED;
	ldi R24,4
	sts _aes_lock3,R24
	.dbline 813
; 	   }
	xjmp L139
L138:
	.dbline 815
; 	else
; 		aes_lock3 = PCM;
	ldi R24,1
	sts _aes_lock3,R24
L139:
	.dbline 817
; 	
; 	aes3_chact = AES3_ACTIVE;
	ldi R24,4
	sts _aes3_chact,R24
	.dbline 818
; 	}
	xjmp L137
L136:
	.dbline 819
;   else{
	.dbline 820
;   	 aes_lock3 = NO;
	clr R2
	sts _aes_lock3,R2
	.dbline 821
; 	 aes3_chact = NO;
	sts _aes3_chact,R2
	.dbline 822
; 	 }
L137:
	.dbline 824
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
	brne L144
X69:
	.dbline 824
	.dbline 825
;   	 if (emb_aes4_compressed){
	lds R2,_emb_aes4_compressed
	tst R2
	breq L146
X70:
	.dbline 825
	.dbline 826
; 	   if (emb_aes4_format == PC_DOLBY_AC3)
	lds R24,_emb_aes4_format
	cpi R24,1
	brne L148
X71:
	.dbline 827
; 	   	  aes_lock4 = DOLBY_AC3;
	ldi R24,2
	sts _aes_lock4,R24
	xjmp L147
L148:
	.dbline 828
; 	   else if (emb_aes4_format == PC_DOLBY_E)
	lds R24,_emb_aes4_format
	cpi R24,2
	brne L150
X72:
	.dbline 829
; 	   	  aes_lock4 = DOLBY_E;
	ldi R24,3
	sts _aes_lock4,R24
	xjmp L147
L150:
	.dbline 831
; 	   else
; 	   	  aes_lock4 = COMPRESSED;
	ldi R24,4
	sts _aes_lock4,R24
	.dbline 832
; 	   }
	xjmp L147
L146:
	.dbline 834
; 	else
; 		aes_lock4 = PCM;
	ldi R24,1
	sts _aes_lock4,R24
L147:
	.dbline 836
; 	
; 	aes4_chact = AES4_ACTIVE;
	ldi R24,8
	sts _aes4_chact,R24
	.dbline 838
; 		
; 	}
	xjmp L145
L144:
	.dbline 839
;   else{
	.dbline 840
;   	 aes_lock4 = NO;
	clr R2
	sts _aes_lock4,R2
	.dbline 841
; 	 aes4_chact = NO;
	sts _aes4_chact,R2
	.dbline 842
; 	 }
L145:
	.dbline 844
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
	brne L152
X73:
	.dbline 844
	.dbline 845
;   	 if (emb_aes5_compressed){
	lds R2,_emb_aes5_compressed
	tst R2
	breq L154
X74:
	.dbline 845
	.dbline 846
; 	   if (emb_aes5_format == PC_DOLBY_AC3)
	lds R24,_emb_aes5_format
	cpi R24,1
	brne L156
X75:
	.dbline 847
; 	   	  aes_lock5 = DOLBY_AC3;
	ldi R24,2
	sts _aes_lock5,R24
	xjmp L155
L156:
	.dbline 848
; 	   else if (emb_aes5_format == PC_DOLBY_E)
	lds R24,_emb_aes5_format
	cpi R24,2
	brne L158
X76:
	.dbline 849
; 	   	  aes_lock5 = DOLBY_E;
	ldi R24,3
	sts _aes_lock5,R24
	xjmp L155
L158:
	.dbline 851
; 	   else
; 	   	  aes_lock5 = COMPRESSED;
	ldi R24,4
	sts _aes_lock5,R24
	.dbline 852
; 	   }
	xjmp L155
L154:
	.dbline 854
; 	else
; 		aes_lock5 = PCM;
	ldi R24,1
	sts _aes_lock5,R24
L155:
	.dbline 856
; 	
; 	aes5_chact = AES5_ACTIVE;
	ldi R24,16
	sts _aes5_chact,R24
	.dbline 857
; 	}
	xjmp L153
L152:
	.dbline 858
;   else{
	.dbline 859
;   	 aes_lock5 = NO;
	clr R2
	sts _aes_lock5,R2
	.dbline 860
; 	 aes5_chact = NO;
	sts _aes5_chact,R2
	.dbline 861
; 	 }
L153:
	.dbline 863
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
	brne L160
X77:
	.dbline 863
	.dbline 864
;   	 if (emb_aes6_compressed){
	lds R2,_emb_aes6_compressed
	tst R2
	breq L162
X78:
	.dbline 864
	.dbline 865
; 	   if (emb_aes6_format == PC_DOLBY_AC3)
	lds R24,_emb_aes6_format
	cpi R24,1
	brne L164
X79:
	.dbline 866
; 	   	  aes_lock6 = DOLBY_AC3;
	ldi R24,2
	sts _aes_lock6,R24
	xjmp L163
L164:
	.dbline 867
; 	   else if (emb_aes6_format == PC_DOLBY_E)
	lds R24,_emb_aes6_format
	cpi R24,2
	brne L166
X80:
	.dbline 868
; 	   	  aes_lock6 = DOLBY_E;
	ldi R24,3
	sts _aes_lock6,R24
	xjmp L163
L166:
	.dbline 870
; 	   else
; 	   	  aes_lock6 = COMPRESSED;
	ldi R24,4
	sts _aes_lock6,R24
	.dbline 871
; 	   }
	xjmp L163
L162:
	.dbline 873
; 	else
; 		aes_lock6 = PCM;
	ldi R24,1
	sts _aes_lock6,R24
L163:
	.dbline 875
; 	
; 	aes6_chact = AES6_ACTIVE;
	ldi R24,32
	sts _aes6_chact,R24
	.dbline 877
; 	
; 	}
	xjmp L161
L160:
	.dbline 878
;   else{
	.dbline 879
;   	 aes_lock6 = NO;
	clr R2
	sts _aes_lock6,R2
	.dbline 880
; 	 aes6_chact = NO;
	sts _aes6_chact,R2
	.dbline 881
; 	 }
L161:
	.dbline 883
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
	brne L168
X81:
	.dbline 883
	.dbline 884
;     if (emb_aes7_compressed){
	lds R2,_emb_aes7_compressed
	tst R2
	breq L170
X82:
	.dbline 884
	.dbline 885
; 	   if (emb_aes7_format == PC_DOLBY_AC3)
	lds R24,_emb_aes7_format
	cpi R24,1
	brne L172
X83:
	.dbline 886
; 	   	  aes_lock7 = DOLBY_AC3;
	ldi R24,2
	sts _aes_lock7,R24
	xjmp L171
L172:
	.dbline 887
; 	   else if (emb_aes7_format == PC_DOLBY_E)
	lds R24,_emb_aes7_format
	cpi R24,2
	brne L174
X84:
	.dbline 888
; 	   	  aes_lock7 = DOLBY_E;
	ldi R24,3
	sts _aes_lock7,R24
	xjmp L171
L174:
	.dbline 890
; 	   else
; 	   	  aes_lock7 = COMPRESSED;
	ldi R24,4
	sts _aes_lock7,R24
	.dbline 891
; 	   }
	xjmp L171
L170:
	.dbline 893
; 	else
; 		aes_lock7 = PCM;
	ldi R24,1
	sts _aes_lock7,R24
L171:
	.dbline 895
; 	
; 	aes7_chact = AES7_ACTIVE;
	ldi R24,64
	sts _aes7_chact,R24
	.dbline 897
; 	
; 	}
	xjmp L169
L168:
	.dbline 898
;   else{
	.dbline 899
;   	 aes_lock7 = NO;
	clr R2
	sts _aes_lock7,R2
	.dbline 900
; 	 aes7_chact = NO;
	sts _aes7_chact,R2
	.dbline 901
; 	 }
L169:
	.dbline 903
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
	brne L176
X85:
	.dbline 903
	.dbline 904
;   	if (emb_aes8_compressed){
	lds R2,_emb_aes8_compressed
	tst R2
	breq L178
X86:
	.dbline 904
	.dbline 905
; 	   if (emb_aes8_format == PC_DOLBY_AC3)
	lds R24,_emb_aes8_format
	cpi R24,1
	brne L180
X87:
	.dbline 906
; 	   	  aes_lock8 = DOLBY_AC3;
	ldi R24,2
	sts _aes_lock8,R24
	xjmp L179
L180:
	.dbline 907
; 	   else if (emb_aes8_format == PC_DOLBY_E)
	lds R24,_emb_aes8_format
	cpi R24,2
	brne L182
X88:
	.dbline 908
; 	   	  aes_lock8 = DOLBY_E;
	ldi R24,3
	sts _aes_lock8,R24
	xjmp L179
L182:
	.dbline 910
; 	   else
; 	   	  aes_lock8 = COMPRESSED;
	ldi R24,4
	sts _aes_lock8,R24
	.dbline 911
; 	   }
	xjmp L179
L178:
	.dbline 913
; 	else
; 		aes_lock8 = PCM;
	ldi R24,1
	sts _aes_lock8,R24
L179:
	.dbline 915
; 	
; 	aes8_chact = AES8_ACTIVE;
	ldi R24,128
	sts _aes8_chact,R24
	.dbline 917
; 	
; 	}
	xjmp L177
L176:
	.dbline 918
;   else{
	.dbline 919
;   	 aes_lock8 = NO;
	clr R2
	sts _aes_lock8,R2
	.dbline 920
; 	 aes8_chact = NO;
	sts _aes8_chact,R2
	.dbline 921
; 	 }
L177:
	.dbline 923
;   
;   }
L63:
	.dbline -2
L30:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbend
	.dbfunc e PROCESS_AUDIO_INFORMATION _PROCESS_AUDIO_INFORMATION fV
	.even
_PROCESS_AUDIO_INFORMATION::
	.dbline -1
	.dbline 936
;  
; 
; // if (vanc_detected)
; // 	METADATA_LED_ON;
; // else
; //  	METADATA_LED_OFF;
; 
;   
;  
; }
; /*************************************************************************/
; void PROCESS_AUDIO_INFORMATION(void)
; {
	.dbline 937
;  if ((Astatus & BIT0) != 0){  //AES 1 LOCKED
	lds R2,_Astatus
	sbrs R2,0
	rjmp L185
X90:
	.dbline 937
	.dbline 939
;  	//aes1_lock = YES;
; 	if (aes1_compressed){
	lds R2,_aes1_compressed
	tst R2
	breq L187
X91:
	.dbline 939
	.dbline 940
; 	   if (aes1_format == PC_DOLBY_AC3)
	lds R24,_aes1_format
	cpi R24,1
	brne L189
X92:
	.dbline 941
; 	   	  aes1_lock = DOLBY_AC3;
	ldi R24,2
	sts _aes1_lock,R24
	xjmp L186
L189:
	.dbline 942
; 	   else if (aes1_format == PC_DOLBY_E)
	lds R24,_aes1_format
	cpi R24,2
	brne L191
X93:
	.dbline 943
; 	   	  aes1_lock = DOLBY_E;
	ldi R24,3
	sts _aes1_lock,R24
	xjmp L186
L191:
	.dbline 945
; 	   else
; 	   	  aes1_lock = COMPRESSED;
	ldi R24,4
	sts _aes1_lock,R24
	.dbline 946
; 	   }
	xjmp L186
L187:
	.dbline 948
; 	else
; 		aes1_lock = PCM;
	ldi R24,1
	sts _aes1_lock,R24
	.dbline 949
; 	}
	xjmp L186
L185:
	.dbline 951
;  else
;     aes1_lock = NO;
	clr R2
	sts _aes1_lock,R2
L186:
	.dbline 953
;  
;  if ((Astatus & BIT1) != 0){  //AES 2 LOCKED
	lds R2,_Astatus
	sbrs R2,1
	rjmp L193
X94:
	.dbline 953
	.dbline 954
;  	if (aes2_compressed){
	lds R2,_aes2_compressed
	tst R2
	breq L195
X95:
	.dbline 954
	.dbline 955
; 	   if (aes2_format == PC_DOLBY_AC3)
	lds R24,_aes2_format
	cpi R24,1
	brne L197
X96:
	.dbline 956
; 	   	  aes2_lock = DOLBY_AC3;
	ldi R24,2
	sts _aes2_lock,R24
	xjmp L194
L197:
	.dbline 957
; 	   else if (aes2_format == PC_DOLBY_E)
	lds R24,_aes2_format
	cpi R24,2
	brne L199
X97:
	.dbline 958
; 	   	  aes2_lock = DOLBY_E;
	ldi R24,3
	sts _aes2_lock,R24
	xjmp L194
L199:
	.dbline 960
; 	   else
; 	   	  aes2_lock = COMPRESSED;
	ldi R24,4
	sts _aes2_lock,R24
	.dbline 961
; 	   }
	xjmp L194
L195:
	.dbline 963
; 	else
; 		aes2_lock = PCM;
	ldi R24,1
	sts _aes2_lock,R24
	.dbline 964
; 	}
	xjmp L194
L193:
	.dbline 966
;  else
;     aes2_lock = NO;
	clr R2
	sts _aes2_lock,R2
L194:
	.dbline 968
;  
;  if ((Astatus & BIT2) != 0){  //AES 3 LOCKED
	lds R2,_Astatus
	sbrs R2,2
	rjmp L201
X98:
	.dbline 968
	.dbline 969
;  	if (aes3_compressed){
	lds R2,_aes3_compressed
	tst R2
	breq L203
X99:
	.dbline 969
	.dbline 970
; 	   if (aes3_format == PC_DOLBY_AC3)
	lds R24,_aes3_format
	cpi R24,1
	brne L205
X100:
	.dbline 971
; 	   	  aes3_lock = DOLBY_AC3;
	ldi R24,2
	sts _aes3_lock,R24
	xjmp L202
L205:
	.dbline 972
; 	   else if (aes3_format == PC_DOLBY_E)
	lds R24,_aes3_format
	cpi R24,2
	brne L207
X101:
	.dbline 973
; 	   	  aes3_lock = DOLBY_E;
	ldi R24,3
	sts _aes3_lock,R24
	xjmp L202
L207:
	.dbline 975
; 	   else
; 	   	  aes3_lock = COMPRESSED;
	ldi R24,4
	sts _aes3_lock,R24
	.dbline 976
; 	   }
	xjmp L202
L203:
	.dbline 978
; 	else
; 		aes3_lock = PCM;
	ldi R24,1
	sts _aes3_lock,R24
	.dbline 979
; 	}
	xjmp L202
L201:
	.dbline 981
;  else
;     aes3_lock = NO;
	clr R2
	sts _aes3_lock,R2
L202:
	.dbline 983
; 
;  if ((Astatus & BIT3) != 0){  //AES 4 LOCKED
	lds R2,_Astatus
	sbrs R2,3
	rjmp L209
X102:
	.dbline 983
	.dbline 984
;  	if (aes4_compressed){
	lds R2,_aes4_compressed
	tst R2
	breq L211
X103:
	.dbline 984
	.dbline 985
; 	   if (aes4_format == PC_DOLBY_AC3)
	lds R24,_aes4_format
	cpi R24,1
	brne L213
X104:
	.dbline 986
; 	   	  aes4_lock = DOLBY_AC3;
	ldi R24,2
	sts _aes4_lock,R24
	xjmp L210
L213:
	.dbline 987
; 	   else if (aes4_format == PC_DOLBY_E)
	lds R24,_aes4_format
	cpi R24,2
	brne L215
X105:
	.dbline 988
; 	   	  aes4_lock = DOLBY_E;
	ldi R24,3
	sts _aes4_lock,R24
	xjmp L210
L215:
	.dbline 990
; 	   else
; 	   	  aes4_lock = COMPRESSED;
	ldi R24,4
	sts _aes4_lock,R24
	.dbline 991
; 	   }
	xjmp L210
L211:
	.dbline 993
; 	else
; 		aes4_lock = PCM;
	ldi R24,1
	sts _aes4_lock,R24
	.dbline 994
; 	}
	xjmp L210
L209:
	.dbline 996
;  else
;     aes4_lock = NO;
	clr R2
	sts _aes4_lock,R2
L210:
	.dbline 998
; 
;  if ((Astatus & BIT4) != 0){  //AES 5 LOCKED
	lds R2,_Astatus
	sbrs R2,4
	rjmp L217
X106:
	.dbline 998
	.dbline 999
;  	if (aes5_compressed){
	lds R2,_aes5_compressed
	tst R2
	breq L219
X107:
	.dbline 999
	.dbline 1000
; 	   if (aes5_format == PC_DOLBY_AC3)
	lds R24,_aes5_format
	cpi R24,1
	brne L221
X108:
	.dbline 1001
; 	   	  aes5_lock = DOLBY_AC3;
	ldi R24,2
	sts _aes5_lock,R24
	xjmp L218
L221:
	.dbline 1002
; 	   else if (aes5_format == PC_DOLBY_E)
	lds R24,_aes5_format
	cpi R24,2
	brne L223
X109:
	.dbline 1003
; 	   	  aes5_lock = DOLBY_E;
	ldi R24,3
	sts _aes5_lock,R24
	xjmp L218
L223:
	.dbline 1005
; 	   else
; 	   	  aes5_lock = COMPRESSED;
	ldi R24,4
	sts _aes5_lock,R24
	.dbline 1006
; 	   }
	xjmp L218
L219:
	.dbline 1008
; 	else
; 		aes5_lock = PCM;
	ldi R24,1
	sts _aes5_lock,R24
	.dbline 1009
; 	}
	xjmp L218
L217:
	.dbline 1011
;  else
;     aes5_lock = NO;
	clr R2
	sts _aes5_lock,R2
L218:
	.dbline 1013
; 
;  if ((Astatus & BIT5) != 0){  //AES 6 LOCKED
	lds R2,_Astatus
	sbrs R2,5
	rjmp L225
X110:
	.dbline 1013
	.dbline 1014
;  	if (aes6_compressed){
	lds R2,_aes6_compressed
	tst R2
	breq L227
X111:
	.dbline 1014
	.dbline 1015
; 	   if (aes6_format == PC_DOLBY_AC3)
	lds R24,_aes6_format
	cpi R24,1
	brne L229
X112:
	.dbline 1016
; 	   	  aes6_lock = DOLBY_AC3;
	ldi R24,2
	sts _aes6_lock,R24
	xjmp L226
L229:
	.dbline 1017
; 	   else if (aes6_format == PC_DOLBY_E)
	lds R24,_aes6_format
	cpi R24,2
	brne L231
X113:
	.dbline 1018
; 	   	  aes6_lock = DOLBY_E;
	ldi R24,3
	sts _aes6_lock,R24
	xjmp L226
L231:
	.dbline 1020
; 	   else
; 	   	  aes6_lock = COMPRESSED;
	ldi R24,4
	sts _aes6_lock,R24
	.dbline 1021
; 	   }
	xjmp L226
L227:
	.dbline 1023
; 	else
; 		aes6_lock = PCM;
	ldi R24,1
	sts _aes6_lock,R24
	.dbline 1024
; 	}
	xjmp L226
L225:
	.dbline 1026
;  else
;     aes6_lock = NO;
	clr R2
	sts _aes6_lock,R2
L226:
	.dbline 1028
; 
;  if ((Astatus & BIT6) != 0){  //AES 7 LOCKED
	lds R2,_Astatus
	sbrs R2,6
	rjmp L233
X114:
	.dbline 1028
	.dbline 1029
;  	if (aes7_compressed){
	lds R2,_aes7_compressed
	tst R2
	breq L235
X115:
	.dbline 1029
	.dbline 1030
; 	   if (aes7_format == PC_DOLBY_AC3)
	lds R24,_aes7_format
	cpi R24,1
	brne L237
X116:
	.dbline 1031
; 	   	  aes7_lock = DOLBY_AC3;
	ldi R24,2
	sts _aes7_lock,R24
	xjmp L234
L237:
	.dbline 1032
; 	   else if (aes7_format == PC_DOLBY_E)
	lds R24,_aes7_format
	cpi R24,2
	brne L239
X117:
	.dbline 1033
; 	   	  aes7_lock = DOLBY_E;
	ldi R24,3
	sts _aes7_lock,R24
	xjmp L234
L239:
	.dbline 1035
; 	   else
; 	   	  aes7_lock = COMPRESSED;
	ldi R24,4
	sts _aes7_lock,R24
	.dbline 1036
; 	   }
	xjmp L234
L235:
	.dbline 1038
; 	else
; 		aes7_lock = PCM;
	ldi R24,1
	sts _aes7_lock,R24
	.dbline 1039
; 	}
	xjmp L234
L233:
	.dbline 1041
;  else
;     aes7_lock = NO;
	clr R2
	sts _aes7_lock,R2
L234:
	.dbline 1043
; 
;  if ((Astatus & BIT7) != 0){  //AES 8 LOCKED
	lds R2,_Astatus
	sbrs R2,7
	rjmp L241
X118:
	.dbline 1043
	.dbline 1044
;  	if (aes8_compressed){
	lds R2,_aes8_compressed
	tst R2
	breq L243
X119:
	.dbline 1044
	.dbline 1045
; 	   if (aes8_format == PC_DOLBY_AC3)
	lds R24,_aes8_format
	cpi R24,1
	brne L245
X120:
	.dbline 1046
; 	   	  aes8_lock = DOLBY_AC3;
	ldi R24,2
	sts _aes8_lock,R24
	xjmp L242
L245:
	.dbline 1047
; 	   else if (aes8_format == PC_DOLBY_E)
	lds R24,_aes8_format
	cpi R24,2
	brne L247
X121:
	.dbline 1048
; 	   	  aes8_lock = DOLBY_E;
	ldi R24,3
	sts _aes8_lock,R24
	xjmp L242
L247:
	.dbline 1050
; 	   else
; 	   	  aes8_lock = COMPRESSED;
	ldi R24,4
	sts _aes8_lock,R24
	.dbline 1051
; 	   }
	xjmp L242
L243:
	.dbline 1053
; 	else
; 		aes8_lock = PCM;
	ldi R24,1
	sts _aes8_lock,R24
	.dbline 1054
; 	}
	xjmp L242
L241:
	.dbline 1056
;  else
;     aes8_lock = NO;
	clr R2
	sts _aes8_lock,R2
L242:
	.dbline -2
L184:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e AUDIO_SYNC_CHECK _AUDIO_SYNC_CHECK fc
;              i -> R20
	.even
_AUDIO_SYNC_CHECK::
	st -y,R20
	.dbline -1
	.dbline 1066
;  
;  
; }
; /*********************************************************************/
; // data = the current status of the REGISTER that contains the ALIGNMENT DATA
; // returns the 1 if data is correct, 0 if incorrect
; // e.g. ERROR=ALIGNMENT_CHECK();
; 
; unsigned char AUDIO_SYNC_CHECK(void)
; {
	.dbline 1067
;  unsigned char i = 0;
	clr R20
	.dbline 1069
;  
;  if (INVERT_DATA(Audio_sync_flag) == 0){
	lds R16,_Audio_sync_flag
	xcall _INVERT_DATA
	tst R16
	brne L250
X122:
	.dbline 1069
	.dbline 1070
;  	i = 0;
	.dbline 1071
; 	audio_sync_error_checker = 0;
	clr R2
	clr R3
	sts _audio_sync_error_checker+1,R3
	sts _audio_sync_error_checker,R2
	.dbline 1072
; 	audio_sync_error_counter_constant = AUDIO_SYNC_ERROR_COUNTER;
	ldi R24,40
	ldi R25,0
	sts _audio_sync_error_counter_constant+1,R25
	sts _audio_sync_error_counter_constant,R24
	.dbline 1073
; 	} 	 				 
	xjmp L251
L250:
	.dbline 1074
;  else if (audio_sync_error_checker <= audio_sync_error_counter_constant)
	lds R2,_audio_sync_error_counter_constant
	lds R3,_audio_sync_error_counter_constant+1
	lds R4,_audio_sync_error_checker
	lds R5,_audio_sync_error_checker+1
	cp R2,R4
	cpc R3,R5
	brlo L252
X123:
	.dbline 1075
;  	audio_sync_error_checker++;
	movw R24,R4
	adiw R24,1
	sts _audio_sync_error_checker+1,R25
	sts _audio_sync_error_checker,R24
	xjmp L253
L252:
	.dbline 1076
;  else{
	.dbline 1077
;  	i = 1;					 // an error has occurred
	ldi R20,1
	.dbline 1078
; 	audio_sync_error_checker = 0;
	clr R2
	clr R3
	sts _audio_sync_error_checker+1,R3
	sts _audio_sync_error_checker,R2
	.dbline 1079
; 	audio_sync_error_counter_constant = AUDIO_SYNC_ERROR_COUNTER;
	ldi R24,40
	ldi R25,0
	sts _audio_sync_error_counter_constant+1,R25
	sts _audio_sync_error_counter_constant,R24
	.dbline 1080
; 	}
L253:
L251:
	.dbline 1083
; 	
; 	
;  return i;
	mov R16,R20
	.dbline -2
L249:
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
	.dbline 1091
; }
; /*********************************************************************/
; // data = the current status of the REGISTER that contains the ALIGNMENT DATA
; // returns the 1 if data is correct, 0 if incorrect
; // e.g. ERROR=ALIGNMENT_CHECK();
; 
; unsigned char SD_CLOCK_PHASE_CHECK(void)
; {
	.dbline 1092
;  unsigned char i = 0;
	clr R16
	.dbline 1093
;  unsigned char temp=1;
	ldi R18,1
	.dbline 1095
;  
;  if (((Emb_Astatus & BIT0) != 0) && ((SD_Astatus_clock_phase & BIT0) == 0))
	lds R2,_Emb_Astatus
	lds R3,_Emb_Astatus+1
	sbrs R2,0
	rjmp L255
X124:
	lds R2,_SD_Astatus_clock_phase
	sbrc R2,0
	rjmp L255
X125:
	.dbline 1096
;  	temp = 0;
	clr R18
L255:
	.dbline 1097
;  if (((Emb_Astatus & BIT1) != 0) && ((SD_Astatus_clock_phase & BIT1) == 0))
	lds R2,_Emb_Astatus
	lds R3,_Emb_Astatus+1
	sbrs R2,1
	rjmp L257
X126:
	lds R2,_SD_Astatus_clock_phase
	sbrc R2,1
	rjmp L257
X127:
	.dbline 1098
;  	temp = 0;
	clr R18
L257:
	.dbline 1099
;  if (((Emb_Astatus & BIT2) != 0) && ((SD_Astatus_clock_phase & BIT2) == 0))
	lds R2,_Emb_Astatus
	lds R3,_Emb_Astatus+1
	sbrs R2,2
	rjmp L259
X128:
	lds R2,_SD_Astatus_clock_phase
	sbrc R2,2
	rjmp L259
X129:
	.dbline 1100
;  	temp = 0;
	clr R18
L259:
	.dbline 1101
;  if (((Emb_Astatus & BIT3) != 0) && ((SD_Astatus_clock_phase & BIT3) == 0))
	lds R2,_Emb_Astatus
	lds R3,_Emb_Astatus+1
	sbrs R2,3
	rjmp L261
X130:
	lds R2,_SD_Astatus_clock_phase
	sbrc R2,3
	rjmp L261
X131:
	.dbline 1102
;  	temp = 0;
	clr R18
L261:
	.dbline 1103
;  if (((Emb_Astatus & BIT4) != 0) && ((SD_Astatus_clock_phase & BIT4) == 0))
	lds R2,_Emb_Astatus
	lds R3,_Emb_Astatus+1
	sbrs R2,4
	rjmp L263
X132:
	lds R2,_SD_Astatus_clock_phase
	sbrc R2,4
	rjmp L263
X133:
	.dbline 1104
;  	temp = 0;
	clr R18
L263:
	.dbline 1105
;  if (((Emb_Astatus & BIT5) != 0) && ((SD_Astatus_clock_phase & BIT5) == 0))
	lds R2,_Emb_Astatus
	lds R3,_Emb_Astatus+1
	sbrs R2,5
	rjmp L265
X134:
	lds R2,_SD_Astatus_clock_phase
	sbrc R2,5
	rjmp L265
X135:
	.dbline 1106
;  	temp = 0;
	clr R18
L265:
	.dbline 1107
;  if (((Emb_Astatus & BIT6) != 0) && ((SD_Astatus_clock_phase & BIT6) == 0))
	lds R2,_Emb_Astatus
	lds R3,_Emb_Astatus+1
	sbrs R2,6
	rjmp L267
X136:
	lds R2,_SD_Astatus_clock_phase
	sbrc R2,6
	rjmp L267
X137:
	.dbline 1108
;  	temp = 0;
	clr R18
L267:
	.dbline 1109
;  if (((Emb_Astatus & BIT7) != 0) && ((SD_Astatus_clock_phase & BIT7) == 0))
	lds R2,_Emb_Astatus
	lds R3,_Emb_Astatus+1
	sbrs R2,7
	rjmp L269
X138:
	lds R2,_SD_Astatus_clock_phase
	sbrc R2,7
	rjmp L269
X139:
	.dbline 1110
;  	temp = 0;
	clr R18
L269:
	.dbline 1114
;  
;  	
;  
;  if (temp == 1){
	cpi R18,1
	brne L271
X140:
	.dbline 1114
	.dbline 1115
;  	i = 0;
	clr R16
	.dbline 1116
; 	sd_clock_phase_error_checker = 0;
	clr R2
	clr R3
	sts _sd_clock_phase_error_checker+1,R3
	sts _sd_clock_phase_error_checker,R2
	.dbline 1117
; 	sd_clock_phase_error_counter_constant = SD_CLOCK_PHASE_ERROR_COUNTER;
	ldi R24,2
	ldi R25,0
	sts _sd_clock_phase_error_counter_constant+1,R25
	sts _sd_clock_phase_error_counter_constant,R24
	.dbline 1118
; 	} 	 				 
	xjmp L272
L271:
	.dbline 1119
;  else if (sd_clock_phase_error_checker <= sd_clock_phase_error_counter_constant)
	lds R2,_sd_clock_phase_error_counter_constant
	lds R3,_sd_clock_phase_error_counter_constant+1
	lds R4,_sd_clock_phase_error_checker
	lds R5,_sd_clock_phase_error_checker+1
	cp R2,R4
	cpc R3,R5
	brlo L273
X141:
	.dbline 1120
;  	sd_clock_phase_error_checker++;
	movw R24,R4
	adiw R24,1
	sts _sd_clock_phase_error_checker+1,R25
	sts _sd_clock_phase_error_checker,R24
	xjmp L274
L273:
	.dbline 1121
;  else{
	.dbline 1122
;  	i = 1;					 // an error has occurred
	ldi R16,1
	.dbline 1123
; 	sd_clock_phase_error_checker = 0;
	clr R2
	clr R3
	sts _sd_clock_phase_error_checker+1,R3
	sts _sd_clock_phase_error_checker,R2
	.dbline 1124
; 	sd_clock_phase_error_counter_constant = SD_CLOCK_PHASE_ERROR_COUNTER;
	ldi R24,2
	ldi R25,0
	sts _sd_clock_phase_error_counter_constant+1,R25
	sts _sd_clock_phase_error_counter_constant,R24
	.dbline 1125
; 	}
L274:
L272:
	.dbline 1128
; 	
; 	
;  return i;
	.dbline -2
L254:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbsym r temp 18 c
	.dbend
	.dbfunc e ALTERA_SORT _ALTERA_SORT fV
;          temp1 -> R10
;           temp -> R10
;              j -> R10
;              i -> R10
	.even
_ALTERA_SORT::
	st -y,R10
	.dbline -1
	.dbline 1336
; }
; /*****************************************************************
; void ALTERA_SORT(void)
; {
;  unsigned char i = 0, j = 0, temp = 0, temp1 =0;
; // int shift;
;  
;  // 32 BITS (REG 1)	  		RESERVED
;  // Fitting 6 bit 'aes#_output' into 8 bit array ALTERA_BUFFER_out[#]
;  ALTERA_BUFFER_out[0] = ((emb_aes1_chb & 0x03) << 6) | (emb_aes1_cha & 0x3F);
;  ALTERA_BUFFER_out[1] = ((emb_aes2_cha & 0x0F) << 4) | ((emb_aes1_chb & 0x3C) >> 2);
;  ALTERA_BUFFER_out[2] = ((emb_aes2_chb & 0x3F) << 2) | ((emb_aes2_cha & 0x30) >> 4);
;  ALTERA_BUFFER_out[3] = ((emb_aes3_chb & 0x03) << 6) | (emb_aes3_cha & 0x3F);
;  
;  // 32 BITS (REG 2)	  	  	RESERVED
;  ALTERA_BUFFER_out[4] = ((emb_aes4_cha & 0x0F) << 4) | ((emb_aes3_chb & 0x3C) >> 2);
;  ALTERA_BUFFER_out[5] = ((emb_aes4_chb & 0x3F) << 2) | ((emb_aes4_cha & 0x30) >> 4);
;  ALTERA_BUFFER_out[6] = ((emb_aes5_chb & 0x03) << 6) | (emb_aes5_cha & 0x3F);
;  ALTERA_BUFFER_out[7] = ((emb_aes6_cha & 0x0F) << 4) | ((emb_aes5_chb & 0x3C) >> 2);
; 
;  // 32 BITS (REG 3)	  		RESERVED
;  ALTERA_BUFFER_out[8] = ((emb_aes6_chb & 0x3F) << 2) | ((emb_aes6_cha & 0x30) >> 4);
;  ALTERA_BUFFER_out[9] = ((emb_aes7_chb & 0x03) << 6) | (emb_aes7_cha & 0x3F);
;  ALTERA_BUFFER_out[10] = ((emb_aes8_cha & 0x0F) << 4) | ((emb_aes7_chb & 0x3C) >> 2);
;  ALTERA_BUFFER_out[11] = ((emb_aes8_chb & 0x3F) << 2) | ((emb_aes8_cha & 0x30) >> 4);
;  
;  // 32 BITS (REG 4)	  	  	RESERVED
;  ALTERA_BUFFER_out[12] = number_of_groups;
;  ALTERA_BUFFER_out[13] = 0;
;  ALTERA_BUFFER_out[14] = 0;
;  ALTERA_BUFFER_out[15] = ALIGNED_DATA;
;  
;  if (ALTERA_BUFFER_in[0] == ALIGNED_DATA){
; 
; 	smpte = (ALTERA_BUFFER_in[1] & BIT7) >> 7;
;  	if (smpte != NO_LOCK){
; 	   sd = (ALTERA_BUFFER_in[1] & BIT6) >> 6;
;  	   hd = (ALTERA_BUFFER_in[1] & BIT5) >> 5;
;  	   frame_rate_50 = (ALTERA_BUFFER_in[1] & BIT4) >> 4;
; 	   frame_rate_60 = (ALTERA_BUFFER_in[1] & BIT3) >> 3;
; 	   lock1080 = (ALTERA_BUFFER_in[1] & BIT2) >> 2;
; 	   lock720 = (ALTERA_BUFFER_in[1] & BIT1) >> 1;
; 	   lock525 = (ALTERA_BUFFER_in[1] & BIT0) >> 0;
; 	   lock625 = (ALTERA_BUFFER_in[0] & BIT7) >> 7;
; 	   lock60_5994 = (ALTERA_BUFFER_in[0] & BIT6) >> 6;
; 
;  	   audio_group_detect = (ALTERA_BUFFER_in[10] & (BIT3|BIT2|BIT1|BIT0));
; 	   group1_mux_detect = (ALTERA_BUFFER_in[10] & BIT7) >> 7;
; 	   
; 	   Emb_Astatus = ALTERA_BUFFER_in[11];
; 	   Emb_Astatus = Emb_Astatus << 8;
; 	   Emb_Astatus = Emb_Astatus | ALTERA_BUFFER_in[12];
; 
; 	   SD_Astatus_clock_phase = ALTERA_BUFFER_in[13];
; 	   dip_switches = ALTERA_BUFFER_in[14];
; 	   
; 	   aes1_format = ALTERA_BUFFER_in[2] & (BIT2|BIT1|BIT0);
; 	   aes1_compressed = (ALTERA_BUFFER_in[2] & BIT3) >> 3;
; 	   aes2_format = (ALTERA_BUFFER_in[2] & (BIT6|BIT5|BIT4)) >> 4;
; 	   aes2_compressed = (ALTERA_BUFFER_in[2] & BIT7) >> 7;
; 	   aes3_format = ALTERA_BUFFER_in[3] & (BIT2|BIT1|BIT0);
; 	   aes3_compressed = (ALTERA_BUFFER_in[3] & BIT3) >> 3;
; 	   aes4_format = (ALTERA_BUFFER_in[3] & (BIT6|BIT5|BIT4)) >> 4;
; 	   aes4_compressed = (ALTERA_BUFFER_in[3] & BIT7) >> 7;
; 	   aes5_format = ALTERA_BUFFER_in[4] & (BIT2|BIT1|BIT0);
; 	   aes5_compressed = (ALTERA_BUFFER_in[4] & BIT3) >> 3;
; 	   aes6_format = (ALTERA_BUFFER_in[4] & (BIT6|BIT5|BIT4)) >> 4;
; 	   aes6_compressed = (ALTERA_BUFFER_in[4] & BIT7) >> 7;
; 	   aes7_format = ALTERA_BUFFER_in[5] & (BIT2|BIT1|BIT0);
; 	   aes7_compressed = (ALTERA_BUFFER_in[5] & BIT3) >> 3;
; 	   aes8_format = (ALTERA_BUFFER_in[5] & (BIT6|BIT5|BIT4)) >> 4;
; 	   aes8_compressed = (ALTERA_BUFFER_in[5] & BIT7) >> 7;
; 	   
; 	   emb_aes1_format = ALTERA_BUFFER_in[6] & (BIT2|BIT1|BIT0);
; 	   emb_aes1_compressed = (ALTERA_BUFFER_in[6] & BIT3) >> 3;
; 	   emb_aes2_format = (ALTERA_BUFFER_in[6] & (BIT6|BIT5|BIT4)) >> 4;
; 	   emb_aes2_compressed = (ALTERA_BUFFER_in[6] & BIT7) >> 7;
; 	   emb_aes3_format = ALTERA_BUFFER_in[7] & (BIT2|BIT1|BIT0);
; 	   emb_aes3_compressed = (ALTERA_BUFFER_in[7] & BIT3) >> 3;
; 	   emb_aes4_format = (ALTERA_BUFFER_in[7] & (BIT6|BIT5|BIT4)) >> 4;
; 	   emb_aes4_compressed = (ALTERA_BUFFER_in[7] & BIT7) >> 7;
; 	   emb_aes5_format = ALTERA_BUFFER_in[8] & (BIT2|BIT1|BIT0);
; 	   emb_aes5_compressed = (ALTERA_BUFFER_in[8] & BIT3) >> 3;
; 	   emb_aes6_format = (ALTERA_BUFFER_in[8] & (BIT6|BIT5|BIT4)) >> 4;
; 	   emb_aes6_compressed = (ALTERA_BUFFER_in[8] & BIT7) >> 7;
; 	   emb_aes7_format = ALTERA_BUFFER_in[9] & (BIT2|BIT1|BIT0);
; 	   emb_aes7_compressed = (ALTERA_BUFFER_in[9] & BIT3) >> 3;
; 	   emb_aes8_format = (ALTERA_BUFFER_in[9] & (BIT6|BIT5|BIT4)) >> 4;
; 	   emb_aes8_compressed = (ALTERA_BUFFER_in[9] & BIT7) >> 7;
; 
; #ifdef DEBUG	     
; 	   //sd_reset_only = YES;
; 	   if ((sd_audio_stable) && (INVERT_DATA(ALTERA_BUFFER_in[13]) & (aes1_chact|aes2_chact|aes3_chact|aes4_chact)) != 0){  
; 	   	  if ((reset_enable == NO) && (smpte) && (sdi_format == SD_FORMAT)){
; 	   	  	 reset_enable = YES;
; 		  	 sd_reset_only = NO;
; 		  	 }
; 	   	  }
; #endif		  
; #ifdef M6205CE
; 	   error1 = AUDIO_SYNC_CHECK();
; 	   if ((sd_audio_stable) && (error1 == YES)){  //TDM Sync error
; 	   	  reset_enable = YES;
; 	  	  error1 = NO;
; 	  	  sd_reset_only = NO;
; 		  }
; 
; 	   if (dolby_card_active == 2){
; 	   	  DOLBY_DECODER_STATUS();
; 	   	  DOLBY_CAT552_AUDIO_ERROR_CHECK();
; 		  }
; #endif
; #ifdef DEBUG	   
; 	   if ((sd_audio_stable) && (sd_fifo_full)){
; 	   	  if ((reset_enable == NO) && (sdi_format == SD_FORMAT))
; 	   	  	 reset_enable = YES;
; 	   	  }
; 	   if ((sd_audio_stable) && (group1_mux_detect == 0)){
;      	  if ((reset_enable == NO) && (sdi_format == SD_FORMAT))
; 	   	  	 reset_enable = YES;
; 	   	  }
; 	
; 	   if (sdi_change){
; 	   	  if (reset_enable == NO)
; 	   	  	 reset_enable = YES;
; 	   	  sdi_change = NO;
; 		  }
; #endif	
; #ifndef  DEBUG
; 		 SD_RESET_INACTIVE;
; #endif		 
; 	   }
; 	else{
; #ifdef GPI_ENABLED
;    	   gpi = (ALTERA_BUFFER_in[28] & (BIT1|BIT0));
; #endif
; 	   
; //	   dolby_card_active = 0;
; 	   sd = 0;
;  	   hd = 0;
;  	   frame_rate_50 = 0;
; 	   frame_rate_60 = 0;
; 	   lock1080 = 0;
; 	   lock720 = 0;
; 	   lock525 = 0;
; 	   lock625 = 0;
; 	   lock60_5994 = 0;
; 	   vanc_detected = 0;
; 	   line_number_MSB = 0;
; 	   line_number_LSB = 0;
; 	   audio_group_detect = 0;
; 	   aes1_format = 0;
; 	   aes2_format = 0;
; 	   aes1_compressed = 0;
; 	   aes2_compressed = 0;
; 	   aes3_format = 0;
; 	   aes4_format = 0;
; 	   aes3_compressed = 0;
; 	   aes4_compressed = 0;
; 	   aes5_format = 0;
; 	   aes6_format = 0;
; 	   aes5_compressed = 0;
; 	   aes6_compressed = 0;
; 	   aes7_format = 0;
; 	   aes8_format = 0;
; 	   aes7_compressed = 0;
; 	   aes8_compressed = 0;
; 	   Audio_sync_flag = 0;
;  	   SD_Astatus_clock_phase = 0; 
; 	   Emb_Astatus = 0;
; 	   //psmpte = NO_LOCK;
; #ifdef DEBUG
; 	   SD_RESET_ACTIVE;	  //while no sdi input keep sd in reset
; #endif
; #ifndef DEBUG
; 	   SD_RESET_INACTIVE;	  //while no sdi input keep sd in reset
; #endif
; 	   
; 	   sd_audio_stable_counter = SD_AUDIO_STABLE_COUNTER_CONSTANT;
; 	   sd_audio_stable = NO;
; 	   
; 	   emb_aes1_format = 0;
; 	   emb_aes1_compressed = 0;
; 	   emb_aes2_format = 0;
; 	   emb_aes2_compressed = 0;
; 	   emb_aes3_format = 0;
; 	   emb_aes3_compressed = 0;
; 	   emb_aes4_format = 0;
; 	   emb_aes4_compressed = 0;
; 	   emb_aes5_format = 0;
; 	   emb_aes5_compressed = 0;
; 	   emb_aes6_format = 0;
; 	   emb_aes6_compressed = 0;
; 	   emb_aes7_format = 0;
; 	   emb_aes7_compressed = 0;
; 	   emb_aes8_format = 0;
; 	   emb_aes8_compressed = 0;
; 	  
; 	   }
; 	}
;   else
;   	 NOP();
; 	 
; }
; */
; /*****************************************************************/
; void ALTERA_SORT(void)
; {
	.dbline 1337
;  unsigned char i = 0, j = 0, temp = 0, temp1 =0;
	.dbline 1337
	.dbline 1337
	.dbline 1337
	clr R10
	.dbline 1339
; // int shift;
;  number_of_groups = 3;
	ldi R24,3
	sts _number_of_groups,R24
	.dbline 1341
;  
;  if (emb_aes1_cha == AES_AUDIO){
	lds R24,_emb_aes1_cha
	cpi R24,1
	brne L276
X142:
	.dbline 1341
	.dbline 1342
;  	if (auto_src[0] == YES){
	lds R24,_auto_src
	cpi R24,1
	brne L278
X143:
	.dbline 1342
	.dbline 1343
; 	   if (aes1_lock > PCM)
	ldi R24,1
	lds R2,_aes1_lock
	cp R24,R2
	brsh L280
X144:
	.dbline 1344
; 	   	  emb_aes1 = AES_AUDIO;
	sts _emb_aes1,R24
	xjmp L277
L280:
	.dbline 1346
; 	   else
; 	   	   emb_aes1 = SRC_AUDIO;
	ldi R24,2
	sts _emb_aes1,R24
	.dbline 1347
; 	   }
	xjmp L277
L278:
	.dbline 1348
; 	else{
	.dbline 1349
; 	   emb_aes1 = AES_AUDIO;
	ldi R24,1
	sts _emb_aes1,R24
	.dbline 1350
; 	   } 
	.dbline 1351
; 	}
	xjmp L277
L276:
	.dbline 1353
;  else
; 	emb_aes1 = emb_aes1_cha;
	lds R2,_emb_aes1_cha
	sts _emb_aes1,R2
L277:
	.dbline 1355
; 
;  if (emb_aes2_cha == AES_AUDIO){
	lds R24,_emb_aes2_cha
	cpi R24,1
	brne L282
X145:
	.dbline 1355
	.dbline 1356
;  	if (auto_src[1] == YES){
	lds R24,_auto_src+1
	cpi R24,1
	brne L284
X146:
	.dbline 1356
	.dbline 1357
; 	   if (aes2_lock > PCM)
	ldi R24,1
	lds R2,_aes2_lock
	cp R24,R2
	brsh L287
X147:
	.dbline 1358
; 	   	  emb_aes2 = AES_AUDIO;
	sts _emb_aes2,R24
	xjmp L283
L287:
	.dbline 1360
; 	   else
; 	   	   emb_aes2 = SRC_AUDIO;
	ldi R24,2
	sts _emb_aes2,R24
	.dbline 1361
; 	   }
	xjmp L283
L284:
	.dbline 1362
; 	else{
	.dbline 1363
; 	   emb_aes2 = AES_AUDIO;
	ldi R24,1
	sts _emb_aes2,R24
	.dbline 1364
; 	   }
	.dbline 1365
; 	}
	xjmp L283
L282:
	.dbline 1367
; else
; 	emb_aes2 = emb_aes2_cha;
	lds R2,_emb_aes2_cha
	sts _emb_aes2,R2
L283:
	.dbline 1369
; 
;  if (emb_aes3_cha == AES_AUDIO){
	lds R24,_emb_aes3_cha
	cpi R24,1
	brne L289
X148:
	.dbline 1369
	.dbline 1370
;  	if (auto_src[2] == YES){
	lds R24,_auto_src+2
	cpi R24,1
	brne L291
X149:
	.dbline 1370
	.dbline 1371
; 	   if (aes3_lock > PCM)
	ldi R24,1
	lds R2,_aes3_lock
	cp R24,R2
	brsh L294
X150:
	.dbline 1372
; 	   	  emb_aes3 = AES_AUDIO;
	sts _emb_aes3,R24
	xjmp L290
L294:
	.dbline 1374
; 	   else
; 	   	   emb_aes3 = SRC_AUDIO;
	ldi R24,2
	sts _emb_aes3,R24
	.dbline 1375
; 	   }
	xjmp L290
L291:
	.dbline 1376
; 	else{
	.dbline 1377
; 	   emb_aes3 = AES_AUDIO;
	ldi R24,1
	sts _emb_aes3,R24
	.dbline 1378
; 	   }
	.dbline 1379
; 	}
	xjmp L290
L289:
	.dbline 1381
;  else
; 	emb_aes3 = emb_aes3_cha;
	lds R2,_emb_aes3_cha
	sts _emb_aes3,R2
L290:
	.dbline 1383
; 
;  if (emb_aes4_cha == AES_AUDIO){
	lds R24,_emb_aes4_cha
	cpi R24,1
	brne L296
X151:
	.dbline 1383
	.dbline 1384
;  	if (auto_src[3] == YES){
	lds R24,_auto_src+3
	cpi R24,1
	brne L298
X152:
	.dbline 1384
	.dbline 1385
; 	   if (aes4_lock > PCM)
	ldi R24,1
	lds R2,_aes4_lock
	cp R24,R2
	brsh L301
X153:
	.dbline 1386
; 	   	  emb_aes4 = AES_AUDIO;
	sts _emb_aes4,R24
	xjmp L297
L301:
	.dbline 1388
; 	   else
; 	   	   emb_aes4 = SRC_AUDIO;
	ldi R24,2
	sts _emb_aes4,R24
	.dbline 1389
; 	   }
	xjmp L297
L298:
	.dbline 1390
; 	else{
	.dbline 1391
; 	   emb_aes4 = AES_AUDIO;
	ldi R24,1
	sts _emb_aes4,R24
	.dbline 1392
; 	   } 
	.dbline 1393
; 	}
	xjmp L297
L296:
	.dbline 1395
; else
; 	emb_aes4 = emb_aes4_cha;
	lds R2,_emb_aes4_cha
	sts _emb_aes4,R2
L297:
	.dbline 1397
; 
;  if (emb_aes5_cha == AES_AUDIO){
	lds R24,_emb_aes5_cha
	cpi R24,1
	brne L303
X154:
	.dbline 1397
	.dbline 1398
;  	if (auto_src[4] == YES){
	lds R24,_auto_src+4
	cpi R24,1
	brne L305
X155:
	.dbline 1398
	.dbline 1399
; 	   if (aes5_lock > PCM)
	ldi R24,1
	lds R2,_aes5_lock
	cp R24,R2
	brsh L308
X156:
	.dbline 1400
; 	   	  emb_aes5 = AES_AUDIO;
	sts _emb_aes5,R24
	xjmp L304
L308:
	.dbline 1402
; 	   else
; 	   	   emb_aes5 = SRC_AUDIO;
	ldi R24,2
	sts _emb_aes5,R24
	.dbline 1403
; 	   }
	xjmp L304
L305:
	.dbline 1404
; 	else{
	.dbline 1405
; 	   emb_aes5 = AES_AUDIO;
	ldi R24,1
	sts _emb_aes5,R24
	.dbline 1406
; 	   } 
	.dbline 1407
; 	}
	xjmp L304
L303:
	.dbline 1409
;  else
; 	emb_aes5 = emb_aes5_cha;
	lds R2,_emb_aes5_cha
	sts _emb_aes5,R2
L304:
	.dbline 1411
; 
;  if (emb_aes6_cha == AES_AUDIO){
	lds R24,_emb_aes6_cha
	cpi R24,1
	brne L310
X157:
	.dbline 1411
	.dbline 1412
;  	if (auto_src[5] == YES){
	lds R24,_auto_src+5
	cpi R24,1
	brne L312
X158:
	.dbline 1412
	.dbline 1413
; 	   if (aes6_lock > PCM)
	ldi R24,1
	lds R2,_aes6_lock
	cp R24,R2
	brsh L315
X159:
	.dbline 1414
; 	   	  emb_aes6 = AES_AUDIO;
	sts _emb_aes6,R24
	xjmp L311
L315:
	.dbline 1416
; 	   else
; 	   	   emb_aes6 = SRC_AUDIO;
	ldi R24,2
	sts _emb_aes6,R24
	.dbline 1417
; 	   }
	xjmp L311
L312:
	.dbline 1418
; 	else{
	.dbline 1419
; 	   emb_aes6 = AES_AUDIO;
	ldi R24,1
	sts _emb_aes6,R24
	.dbline 1420
; 	   } 
	.dbline 1421
; 	}
	xjmp L311
L310:
	.dbline 1423
;  else
; 	emb_aes6 = emb_aes6_cha;
	lds R2,_emb_aes6_cha
	sts _emb_aes6,R2
L311:
	.dbline 1425
; 
;  if (emb_aes7_cha == AES_AUDIO){
	lds R24,_emb_aes7_cha
	cpi R24,1
	brne L317
X160:
	.dbline 1425
	.dbline 1426
;  	if (auto_src[6] == YES){
	lds R24,_auto_src+6
	cpi R24,1
	brne L319
X161:
	.dbline 1426
	.dbline 1427
; 	   if (aes7_lock > PCM)
	ldi R24,1
	lds R2,_aes7_lock
	cp R24,R2
	brsh L322
X162:
	.dbline 1428
; 	   	  emb_aes7 = AES_AUDIO;
	sts _emb_aes7,R24
	xjmp L318
L322:
	.dbline 1430
; 	   else
; 	   	   emb_aes7 = SRC_AUDIO;
	ldi R24,2
	sts _emb_aes7,R24
	.dbline 1431
; 	   }
	xjmp L318
L319:
	.dbline 1432
; 	else{
	.dbline 1433
; 	   emb_aes7 = AES_AUDIO;
	ldi R24,1
	sts _emb_aes7,R24
	.dbline 1434
; 	   }
	.dbline 1435
; 	}
	xjmp L318
L317:
	.dbline 1437
;  else
; 	emb_aes7 = emb_aes7_cha;
	lds R2,_emb_aes7_cha
	sts _emb_aes7,R2
L318:
	.dbline 1439
; 
;  if (emb_aes8_cha == AES_AUDIO){
	lds R24,_emb_aes8_cha
	cpi R24,1
	brne L324
X163:
	.dbline 1439
	.dbline 1440
;  	if (auto_src[7] == YES){
	lds R24,_auto_src+7
	cpi R24,1
	brne L326
X164:
	.dbline 1440
	.dbline 1441
; 	   if (aes8_lock > PCM)
	ldi R24,1
	lds R2,_aes8_lock
	cp R24,R2
	brsh L329
X165:
	.dbline 1442
; 	   	  emb_aes8 = AES_AUDIO;
	sts _emb_aes8,R24
	xjmp L325
L329:
	.dbline 1444
; 	   else
; 	   	   emb_aes8 = SRC_AUDIO;
	ldi R24,2
	sts _emb_aes8,R24
	.dbline 1445
; 	   }
	xjmp L325
L326:
	.dbline 1446
; 	else{
	.dbline 1447
; 	  emb_aes8 = AES_AUDIO;
	ldi R24,1
	sts _emb_aes8,R24
	.dbline 1448
; 	  } 
	.dbline 1449
; 	}
	xjmp L325
L324:
	.dbline 1451
;  else
; 	emb_aes8 = emb_aes8_cha;
	lds R2,_emb_aes8_cha
	sts _emb_aes8,R2
L325:
	.dbline 1456
; 
; 	
;  // 32 BITS (REG 1)	  		RESERVED
;  // Fitting 6 bit 'aes#_output' into 8 bit array ALTERA_BUFFER_out[#]
;  ALTERA_BUFFER_out[0] = ((emb_aes4 & 0x03) << 6) | ((emb_aes3 & 0x3) << 4) |((emb_aes2 & 0x03) << 2) | (emb_aes1 & 0x03);
	lds R24,_emb_aes3
	andi R24,3
	andi R24,#0x0F
	swap R24
	lds R25,_emb_aes4
	andi R25,3
	lsl R25
	lsl R25
	lsl R25
	lsl R25
	lsl R25
	lsl R25
	or R25,R24
	lds R24,_emb_aes2
	andi R24,3
	lsl R24
	lsl R24
	or R25,R24
	lds R24,_emb_aes1
	andi R24,3
	or R25,R24
	sts _ALTERA_BUFFER_out,R25
	.dbline 1457
;  ALTERA_BUFFER_out[1] = ((emb_aes8 & 0x03) << 6) | ((emb_aes7 & 0x3) << 4) |((emb_aes6 & 0x03) << 2) | (emb_aes5 & 0x03);
	lds R24,_emb_aes7
	andi R24,3
	andi R24,#0x0F
	swap R24
	lds R25,_emb_aes8
	andi R25,3
	lsl R25
	lsl R25
	lsl R25
	lsl R25
	lsl R25
	lsl R25
	or R25,R24
	lds R24,_emb_aes6
	andi R24,3
	lsl R24
	lsl R24
	or R25,R24
	lds R24,_emb_aes5
	andi R24,3
	or R25,R24
	sts _ALTERA_BUFFER_out+1,R25
	.dbline 1458
;  ALTERA_BUFFER_out[2] = 0;
	clr R2
	sts _ALTERA_BUFFER_out+2,R2
	.dbline 1459
;  ALTERA_BUFFER_out[3] = 0;
	sts _ALTERA_BUFFER_out+3,R2
	.dbline 1462
;  
;  // 32 BITS (REG 2)	  	  	RESERVED
;  ALTERA_BUFFER_out[4] = 0;
	sts _ALTERA_BUFFER_out+4,R2
	.dbline 1463
;  ALTERA_BUFFER_out[5] = 0;
	sts _ALTERA_BUFFER_out+5,R2
	.dbline 1464
;  ALTERA_BUFFER_out[6] = 0;
	sts _ALTERA_BUFFER_out+6,R2
	.dbline 1465
;  ALTERA_BUFFER_out[7] = 0;
	sts _ALTERA_BUFFER_out+7,R2
	.dbline 1468
; 
;  // 32 BITS (REG 3)	  		RESERVED
;  ALTERA_BUFFER_out[8] = 0;
	sts _ALTERA_BUFFER_out+8,R2
	.dbline 1469
;  ALTERA_BUFFER_out[9] = 0;
	sts _ALTERA_BUFFER_out+9,R2
	.dbline 1470
;  ALTERA_BUFFER_out[10] = 0;
	sts _ALTERA_BUFFER_out+10,R2
	.dbline 1471
;  ALTERA_BUFFER_out[11] = 0;
	sts _ALTERA_BUFFER_out+11,R2
	.dbline 1474
;  
;  // 32 BITS (REG 4)	  	  	RESERVED
;  ALTERA_BUFFER_out[12] = number_of_groups;
	lds R2,_number_of_groups
	sts _ALTERA_BUFFER_out+12,R2
	.dbline 1475
;  ALTERA_BUFFER_out[13] = 0;
	clr R2
	sts _ALTERA_BUFFER_out+13,R2
	.dbline 1476
;  ALTERA_BUFFER_out[14] = (swap << 7)|(1<<6);
	lds R24,_swap
	lsl R24
	lsl R24
	lsl R24
	lsl R24
	lsl R24
	lsl R24
	lsl R24
	ori R24,64
	sts _ALTERA_BUFFER_out+14,R24
	.dbline 1477
;  ALTERA_BUFFER_out[15] = ALIGNED_DATA;
	ldi R24,170
	sts _ALTERA_BUFFER_out+15,R24
	.dbline 1479
;  
;  if (ALTERA_BUFFER_in[15] == ALIGNED_DATA){
	lds R24,_ALTERA_BUFFER_in+15
	cpi R24,170
	breq X198
	xjmp L346
X198:
X166:
	.dbline 1479
	.dbline 1480
;  	count = 0;
	sts _count,R2
	.dbline 1481
; 	smpte = (ALTERA_BUFFER_in[1] & BIT7) >> 7;
	lds R24,_ALTERA_BUFFER_in+1
	andi R24,128
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	sts _smpte,R24
	.dbline 1482
;  	if (smpte != NO_LOCK){
	tst R24
	brne X199
	xjmp L350
X199:
X167:
	.dbline 1482
	.dbline 1483
; 	   sd = (ALTERA_BUFFER_in[1] & BIT6) >> 6;
	lds R24,_ALTERA_BUFFER_in+1
	andi R24,64
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	sts _sd,R24
	.dbline 1484
;  	   hd = (ALTERA_BUFFER_in[1] & BIT5) >> 5;
	lds R24,_ALTERA_BUFFER_in+1
	andi R24,32
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	sts _hd,R24
	.dbline 1485
;  	   frame_rate_50 = (ALTERA_BUFFER_in[1] & BIT4) >> 4;
	lds R24,_ALTERA_BUFFER_in+1
	andi R24,16
	swap R24
	andi R24,#0x0F
	sts _frame_rate_50,R24
	.dbline 1486
; 	   frame_rate_60 = (ALTERA_BUFFER_in[1] & BIT3) >> 3;
	lds R24,_ALTERA_BUFFER_in+1
	andi R24,8
	lsr R24
	lsr R24
	lsr R24
	sts _frame_rate_60,R24
	.dbline 1487
; 	   lock1080 = (ALTERA_BUFFER_in[1] & BIT2) >> 2;
	lds R24,_ALTERA_BUFFER_in+1
	andi R24,4
	lsr R24
	lsr R24
	sts _lock1080,R24
	.dbline 1488
; 	   lock720 = (ALTERA_BUFFER_in[1] & BIT1) >> 1;
	lds R24,_ALTERA_BUFFER_in+1
	andi R24,2
	lsr R24
	sts _lock720,R24
	.dbline 1489
; 	   lock525 = (ALTERA_BUFFER_in[1] & BIT0) >> 0;
	lds R24,_ALTERA_BUFFER_in+1
	andi R24,1
	sts _lock525,R24
	.dbline 1490
; 	   lock625 = (ALTERA_BUFFER_in[0] & BIT7) >> 7;
	lds R24,_ALTERA_BUFFER_in
	andi R24,128
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	sts _lock625,R24
	.dbline 1491
; 	   lock60_5994 = (ALTERA_BUFFER_in[0] & BIT6) >> 6;
	lds R24,_ALTERA_BUFFER_in
	andi R24,64
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	sts _lock60_5994,R24
	.dbline 1493
; 
;  	   audio_group_detect = (ALTERA_BUFFER_in[10] & (BIT3|BIT2|BIT1|BIT0));
	lds R24,_ALTERA_BUFFER_in+10
	andi R24,15
	sts _audio_group_detect,R24
	.dbline 1494
; 	   group1_mux_detect = (ALTERA_BUFFER_in[10] & BIT7) >> 7;
	lds R24,_ALTERA_BUFFER_in+10
	andi R24,128
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	sts _group1_mux_detect,R24
	.dbline 1495
; 	   hd_group1_mux_detect = (ALTERA_BUFFER_in[10] & BIT6) >> 6;
	lds R24,_ALTERA_BUFFER_in+10
	andi R24,64
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	sts _hd_group1_mux_detect,R24
	.dbline 1497
; 	   //hd_audio_stable_flag = (ALTERA_BUFFER_in[10] & BIT5) >> 5;
; 	   hd_audio_stable_flag = 1;
	ldi R24,1
	sts _hd_audio_stable_flag,R24
	.dbline 1499
; 	   
; 	   Emb_Astatus = ALTERA_BUFFER_in[12];
	lds R2,_ALTERA_BUFFER_in+12
	clr R3
	sts _Emb_Astatus+1,R3
	sts _Emb_Astatus,R2
	.dbline 1500
; 	   Emb_Astatus = Emb_Astatus << 8;
	lds R2,_Emb_Astatus
	lds R3,_Emb_Astatus+1
	mov R3,R2
	clr R2
	sts _Emb_Astatus+1,R3
	sts _Emb_Astatus,R2
	.dbline 1501
; 	   Emb_Astatus = Emb_Astatus | ALTERA_BUFFER_in[11];
	lds R2,_ALTERA_BUFFER_in+11
	clr R3
	lds R4,_Emb_Astatus
	lds R5,_Emb_Astatus+1
	or R4,R2
	or R5,R3
	sts _Emb_Astatus+1,R5
	sts _Emb_Astatus,R4
	.dbline 1503
; 
; 	   SD_Astatus_clock_phase = ALTERA_BUFFER_in[13];
	lds R2,_ALTERA_BUFFER_in+13
	sts _SD_Astatus_clock_phase,R2
	.dbline 1506
; 	   //dip_switches = ALTERA_BUFFER_in[14];
; 	   
; 	   aes1_format = ALTERA_BUFFER_in[2] & (BIT2|BIT1|BIT0);
	lds R24,_ALTERA_BUFFER_in+2
	andi R24,7
	sts _aes1_format,R24
	.dbline 1507
; 	   aes1_compressed = (ALTERA_BUFFER_in[2] & BIT3) >> 3;
	lds R24,_ALTERA_BUFFER_in+2
	andi R24,8
	lsr R24
	lsr R24
	lsr R24
	sts _aes1_compressed,R24
	.dbline 1508
; 	   aes2_format = (ALTERA_BUFFER_in[2] & (BIT6|BIT5|BIT4)) >> 4;
	lds R24,_ALTERA_BUFFER_in+2
	andi R24,112
	swap R24
	andi R24,#0x0F
	sts _aes2_format,R24
	.dbline 1509
; 	   aes2_compressed = (ALTERA_BUFFER_in[2] & BIT7) >> 7;
	lds R24,_ALTERA_BUFFER_in+2
	andi R24,128
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	sts _aes2_compressed,R24
	.dbline 1510
; 	   aes3_format = ALTERA_BUFFER_in[3] & (BIT2|BIT1|BIT0);
	lds R24,_ALTERA_BUFFER_in+3
	andi R24,7
	sts _aes3_format,R24
	.dbline 1511
; 	   aes3_compressed = (ALTERA_BUFFER_in[3] & BIT3) >> 3;
	lds R24,_ALTERA_BUFFER_in+3
	andi R24,8
	lsr R24
	lsr R24
	lsr R24
	sts _aes3_compressed,R24
	.dbline 1512
; 	   aes4_format = (ALTERA_BUFFER_in[3] & (BIT6|BIT5|BIT4)) >> 4;
	lds R24,_ALTERA_BUFFER_in+3
	andi R24,112
	swap R24
	andi R24,#0x0F
	sts _aes4_format,R24
	.dbline 1513
; 	   aes4_compressed = (ALTERA_BUFFER_in[3] & BIT7) >> 7;
	lds R24,_ALTERA_BUFFER_in+3
	andi R24,128
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	sts _aes4_compressed,R24
	.dbline 1514
; 	   aes5_format = ALTERA_BUFFER_in[4] & (BIT2|BIT1|BIT0);
	lds R24,_ALTERA_BUFFER_in+4
	andi R24,7
	sts _aes5_format,R24
	.dbline 1515
; 	   aes5_compressed = (ALTERA_BUFFER_in[4] & BIT3) >> 3;
	lds R24,_ALTERA_BUFFER_in+4
	andi R24,8
	lsr R24
	lsr R24
	lsr R24
	sts _aes5_compressed,R24
	.dbline 1516
; 	   aes6_format = (ALTERA_BUFFER_in[4] & (BIT6|BIT5|BIT4)) >> 4;
	lds R24,_ALTERA_BUFFER_in+4
	andi R24,112
	swap R24
	andi R24,#0x0F
	sts _aes6_format,R24
	.dbline 1517
; 	   aes6_compressed = (ALTERA_BUFFER_in[4] & BIT7) >> 7;
	lds R24,_ALTERA_BUFFER_in+4
	andi R24,128
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	sts _aes6_compressed,R24
	.dbline 1518
; 	   aes7_format = ALTERA_BUFFER_in[5] & (BIT2|BIT1|BIT0);
	lds R24,_ALTERA_BUFFER_in+5
	andi R24,7
	sts _aes7_format,R24
	.dbline 1519
; 	   aes7_compressed = (ALTERA_BUFFER_in[5] & BIT3) >> 3;
	lds R24,_ALTERA_BUFFER_in+5
	andi R24,8
	lsr R24
	lsr R24
	lsr R24
	sts _aes7_compressed,R24
	.dbline 1520
; 	   aes8_format = (ALTERA_BUFFER_in[5] & (BIT6|BIT5|BIT4)) >> 4;
	lds R24,_ALTERA_BUFFER_in+5
	andi R24,112
	swap R24
	andi R24,#0x0F
	sts _aes8_format,R24
	.dbline 1521
; 	   aes8_compressed = (ALTERA_BUFFER_in[5] & BIT7) >> 7;
	lds R24,_ALTERA_BUFFER_in+5
	andi R24,128
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	sts _aes8_compressed,R24
	.dbline 1523
; 	   
; 	   emb_aes1_format = ALTERA_BUFFER_in[6] & (BIT2|BIT1|BIT0);
	lds R24,_ALTERA_BUFFER_in+6
	andi R24,7
	sts _emb_aes1_format,R24
	.dbline 1524
; 	   emb_aes1_compressed = (ALTERA_BUFFER_in[6] & BIT3) >> 3;
	lds R24,_ALTERA_BUFFER_in+6
	andi R24,8
	lsr R24
	lsr R24
	lsr R24
	sts _emb_aes1_compressed,R24
	.dbline 1525
; 	   emb_aes2_format = (ALTERA_BUFFER_in[6] & (BIT6|BIT5|BIT4)) >> 4;
	lds R24,_ALTERA_BUFFER_in+6
	andi R24,112
	swap R24
	andi R24,#0x0F
	sts _emb_aes2_format,R24
	.dbline 1526
; 	   emb_aes2_compressed = (ALTERA_BUFFER_in[6] & BIT7) >> 7;
	lds R24,_ALTERA_BUFFER_in+6
	andi R24,128
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	sts _emb_aes2_compressed,R24
	.dbline 1527
; 	   emb_aes3_format = ALTERA_BUFFER_in[7] & (BIT2|BIT1|BIT0);
	lds R24,_ALTERA_BUFFER_in+7
	andi R24,7
	sts _emb_aes3_format,R24
	.dbline 1528
; 	   emb_aes3_compressed = (ALTERA_BUFFER_in[7] & BIT3) >> 3;
	lds R24,_ALTERA_BUFFER_in+7
	andi R24,8
	lsr R24
	lsr R24
	lsr R24
	sts _emb_aes3_compressed,R24
	.dbline 1529
; 	   emb_aes4_format = (ALTERA_BUFFER_in[7] & (BIT6|BIT5|BIT4)) >> 4;
	lds R24,_ALTERA_BUFFER_in+7
	andi R24,112
	swap R24
	andi R24,#0x0F
	sts _emb_aes4_format,R24
	.dbline 1530
; 	   emb_aes4_compressed = (ALTERA_BUFFER_in[7] & BIT7) >> 7;
	lds R24,_ALTERA_BUFFER_in+7
	andi R24,128
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	sts _emb_aes4_compressed,R24
	.dbline 1531
; 	   emb_aes5_format = ALTERA_BUFFER_in[8] & (BIT2|BIT1|BIT0);
	lds R24,_ALTERA_BUFFER_in+8
	andi R24,7
	sts _emb_aes5_format,R24
	.dbline 1532
; 	   emb_aes5_compressed = (ALTERA_BUFFER_in[8] & BIT3) >> 3;
	lds R24,_ALTERA_BUFFER_in+8
	andi R24,8
	lsr R24
	lsr R24
	lsr R24
	sts _emb_aes5_compressed,R24
	.dbline 1533
; 	   emb_aes6_format = (ALTERA_BUFFER_in[8] & (BIT6|BIT5|BIT4)) >> 4;
	lds R24,_ALTERA_BUFFER_in+8
	andi R24,112
	swap R24
	andi R24,#0x0F
	sts _emb_aes6_format,R24
	.dbline 1534
; 	   emb_aes6_compressed = (ALTERA_BUFFER_in[8] & BIT7) >> 7;
	lds R24,_ALTERA_BUFFER_in+8
	andi R24,128
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	sts _emb_aes6_compressed,R24
	.dbline 1535
; 	   emb_aes7_format = ALTERA_BUFFER_in[9] & (BIT2|BIT1|BIT0);
	lds R24,_ALTERA_BUFFER_in+9
	andi R24,7
	sts _emb_aes7_format,R24
	.dbline 1536
; 	   emb_aes7_compressed = (ALTERA_BUFFER_in[9] & BIT3) >> 3;
	lds R24,_ALTERA_BUFFER_in+9
	andi R24,8
	lsr R24
	lsr R24
	lsr R24
	sts _emb_aes7_compressed,R24
	.dbline 1537
; 	   emb_aes8_format = (ALTERA_BUFFER_in[9] & (BIT6|BIT5|BIT4)) >> 4;
	lds R24,_ALTERA_BUFFER_in+9
	andi R24,112
	swap R24
	andi R24,#0x0F
	sts _emb_aes8_format,R24
	.dbline 1538
; 	   emb_aes8_compressed = (ALTERA_BUFFER_in[9] & BIT7) >> 7;
	lds R24,_ALTERA_BUFFER_in+9
	andi R24,128
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	sts _emb_aes8_compressed,R24
	.dbline 1540
; 
; 	   if ((reset_active == NO) && (sdi_format == SD_FORMAT) && (sd_audio_stable)){
	lds R2,_reset_active
	tst R2
	brne L397
X168:
	lds R24,_sdi_format
	cpi R24,1
	brne L397
X169:
	lds R2,_sd_audio_stable
	tst R2
	breq L397
X170:
	.dbline 1540
	.dbline 1541
; 	   	  reset_enable = NO;
	clr R2
	sts _reset_enable,R2
	.dbline 1542
; 		  reset_counter = RESET_VECTOR_CONSTANT;
	ldi R24,10
	ldi R25,0
	sts _reset_counter+1,R25
	sts _reset_counter,R24
	.dbline 1543
; 	  	  }
L397:
	.dbline 1547
; 		  
; //#ifdef DEBUG	     
; 	   //sd_reset_only = YES;
; 	   if ((sd_audio_stable) && (INVERT_DATA(ALTERA_BUFFER_in[13]) & (aes1_chact|aes2_chact|aes3_chact|aes4_chact|aes5_chact|aes6_chact|aes7_chact|aes8_chact)) != 0){  
	lds R2,_sd_audio_stable
	tst R2
	breq L399
X171:
	lds R16,_ALTERA_BUFFER_in+13
	xcall _INVERT_DATA
	lds R2,_aes2_chact
	lds R3,_aes1_chact
	or R3,R2
	lds R2,_aes3_chact
	or R3,R2
	lds R2,_aes4_chact
	or R3,R2
	lds R2,_aes5_chact
	or R3,R2
	lds R2,_aes6_chact
	or R3,R2
	lds R2,_aes7_chact
	or R3,R2
	lds R2,_aes8_chact
	or R3,R2
	mov R2,R16
	and R2,R3
	breq L399
X172:
	.dbline 1547
	.dbline 1548
; 	   	  if ((reset_enable == NO) && (smpte) && (sdi_format == SD_FORMAT)){
	lds R2,_reset_enable
	tst R2
	brne L402
X173:
	lds R2,_smpte
	tst R2
	breq L402
X174:
	lds R24,_sdi_format
	cpi R24,1
	brne L402
X175:
	.dbline 1548
	.dbline 1549
; 	   	  	 reset_enable = YES;
	ldi R24,1
	sts _reset_enable,R24
	.dbline 1550
; 		  	 sd_reset_only = NO;
	clr R2
	sts _sd_reset_only,R2
	.dbline 1551
; 		  	 }
L402:
	.dbline 1552
; 	   	  }
L399:
	.dbline 1577
; //#endif		  
; #ifdef M6205CE
; 	   error1 = AUDIO_SYNC_CHECK();
; 	   if ((sd_audio_stable) && (error1 == YES)){  //TDM Sync error
; 	   	  reset_enable = YES;
; 	  	  error1 = NO;
; 	  	  sd_reset_only = NO;
; 		  }
; 
; 	   if (dolby_card_active == 2){
; 	   	  DOLBY_DECODER_STATUS();
; 	   	  DOLBY_CAT552_AUDIO_ERROR_CHECK();
; 		  }
; #endif
; #ifdef DEBUG	   
; 	   if ((sd_audio_stable) && (sd_fifo_full)){
; 	   	  if ((reset_enable == NO) && (sdi_format == SD_FORMAT))
; 	   	  	 reset_enable = YES;
; 	   	  }
; 	   
; #endif	
; //#ifndef  DEBUG
; //		 SD_RESET_INACTIVE;
; //#endif		
; 	   if ((sd_audio_stable) && (group1_mux_detect == 0)){
	lds R2,_sd_audio_stable
	tst R2
	breq L404
X176:
	lds R2,_group1_mux_detect
	tst R2
	brne L404
X177:
	.dbline 1577
	.dbline 1578
;      	  if ((reset_enable == NO) && (sdi_format == SD_FORMAT))
	lds R2,_reset_enable
	tst R2
	brne L406
X178:
	lds R24,_sdi_format
	cpi R24,1
	brne L406
X179:
	.dbline 1579
; 	   	  	 reset_enable = YES;
	ldi R24,1
	sts _reset_enable,R24
L406:
	.dbline 1580
; 	   	  }
L404:
	.dbline 1582
; 	   
; 	   if ((sd_audio_stable) && (hd_group1_mux_detect == 0)){
	lds R2,_sd_audio_stable
	tst R2
	breq L408
X180:
	lds R2,_hd_group1_mux_detect
	tst R2
	brne L408
X181:
	.dbline 1582
	.dbline 1583
;      	  if ((reset_enable == NO) && (sdi_format == HD_FORMAT))
	lds R2,_reset_enable
	tst R2
	brne L410
X182:
	lds R24,_sdi_format
	cpi R24,2
	brne L410
X183:
	.dbline 1584
; 	   	  	 reset_enable = YES;
	ldi R24,1
	sts _reset_enable,R24
L410:
	.dbline 1585
; 	   	  }
L408:
	.dbline 1587
; 	
; 	   if (sdi_change){
	lds R2,_sdi_change
	tst R2
	breq L412
X184:
	.dbline 1587
	.dbline 1588
; 	   	  if (reset_enable == NO)
	lds R2,_reset_enable
	tst R2
	brne L414
X185:
	.dbline 1589
; 	   	  	 reset_enable = YES;
	ldi R24,1
	sts _reset_enable,R24
L414:
	.dbline 1590
; 	   	  sdi_change = NO;
	clr R2
	sts _sdi_change,R2
	.dbline 1591
; 		  }
L412:
	.dbline 1594
;        
; 	     
; 	    if ((reset_enable == YES) && (reset_active == NO) && (swap == YES) && (sd_audio_stable) && (hd_group1_mux_detect == 1) && (sdi_format == HD_FORMAT)){
	lds R24,_reset_enable
	cpi R24,1
	breq X200
	xjmp L347
X200:
X186:
	lds R2,_reset_active
	tst R2
	breq X201
	xjmp L347
X201:
X187:
	lds R24,_swap
	cpi R24,1
	breq X202
	xjmp L347
X202:
X188:
	lds R2,_sd_audio_stable
	tst R2
	brne X203
	xjmp L347
X203:
X189:
	lds R24,_hd_group1_mux_detect
	cpi R24,1
	breq X204
	xjmp L347
X204:
X190:
	lds R24,_sdi_format
	cpi R24,2
	breq X205
	xjmp L347
X205:
X191:
	.dbline 1594
	.dbline 1595
; 	  	 if ((hd_audio_stable == NO) && (hd_audio_counter != 0)){
	lds R2,_hd_audio_stable
	tst R2
	brne L418
X192:
	lds R2,_hd_audio_counter
	tst R2
	breq L418
X193:
	.dbline 1595
	.dbline 1596
;    	  	 	if (hd_audio_stable_flag == YES){
	lds R24,_hd_audio_stable_flag
	cpi R24,1
	brne L420
X194:
	.dbline 1596
	.dbline 1597
; 		 	   if (hd_audio_stable_count <= (RESET_VECTOR_CONSTANT*20))
	ldi R24,200
	lds R2,_hd_audio_stable_count
	cp R24,R2
	brlo L422
X195:
	.dbline 1598
; 			   	  hd_audio_stable_count++;
	mov R24,R2
	subi R24,255    ; addi 1
	sts _hd_audio_stable_count,R24
	xjmp L347
L422:
	.dbline 1599
; 			   else{
	.dbline 1600
; 			      hd_audio_counter = 0;
	clr R2
	sts _hd_audio_counter,R2
	.dbline 1601
; 				  hd_audio_stable = YES;
	ldi R24,1
	sts _hd_audio_stable,R24
	.dbline 1602
; 				  reset_enable = NO;
	sts _reset_enable,R2
	.dbline 1603
; 				  swap = NO;
	sts _swap,R2
	.dbline 1604
; 				  }
	.dbline 1605
; 			   }			      
	xjmp L347
L420:
	.dbline 1606
; 		 	else{
	.dbline 1607
; 		 	 	 if (hd_audio_unstable_count <= (1)){
	ldi R24,1
	lds R2,_hd_audio_unstable_count
	cp R24,R2
	brlo L424
X196:
	.dbline 1607
	.dbline 1608
; 			   	 	hd_audio_unstable_count++;
	mov R24,R2
	subi R24,255    ; addi 1
	sts _hd_audio_unstable_count,R24
	.dbline 1609
; 					hd_audio_stable_count = 0;
	clr R2
	sts _hd_audio_stable_count,R2
	.dbline 1610
; 					}
	xjmp L347
L424:
	.dbline 1611
; 		 		 else{
	.dbline 1612
; 				 	  hd_audio_counter = 0;
	clr R2
	sts _hd_audio_counter,R2
	.dbline 1613
; 			 	 	  reset_enable = YES;
	ldi R24,1
	sts _reset_enable,R24
	.dbline 1614
; 					  reset_counter = RESET_VECTOR_CONSTANT;
	ldi R24,10
	ldi R25,0
	sts _reset_counter+1,R25
	sts _reset_counter,R24
	.dbline 1615
; 			  		  }
	.dbline 1616
; 	  		 	 }
	.dbline 1617
; 		 	 }
	xjmp L347
L418:
	.dbline 1618
; 	  	  else{
	.dbline 1619
; 	  	 	  swap = NO;
	clr R2
	sts _swap,R2
	.dbline 1620
; 		 	  hd_audio_counter = RESET_VECTOR_CONSTANT;
	ldi R24,10
	sts _hd_audio_counter,R24
	.dbline 1621
; 		 	  hd_audio_stable = YES;
	ldi R24,1
	sts _hd_audio_stable,R24
	.dbline 1622
; 			  reset_enable = NO;
	sts _reset_enable,R2
	.dbline 1623
; 			  reset_counter = RESET_VECTOR_CONSTANT;
	ldi R24,10
	ldi R25,0
	sts _reset_counter+1,R25
	sts _reset_counter,R24
	.dbline 1624
; 			  hd_audio_stable_count = 0;
	sts _hd_audio_stable_count,R2
	.dbline 1625
; 			  hd_audio_unstable_count = 0;
	sts _hd_audio_unstable_count,R2
	.dbline 1626
; 		 	  }
	.dbline 1627
; 		  }
	.dbline 1628
; 	   }
	xjmp L347
L350:
	.dbline 1629
; 	else{
	.dbline 1635
; #ifdef GPI_ENABLED
;    	   gpi = (ALTERA_BUFFER_in[28] & (BIT1|BIT0));
; #endif
; 	   
; //	   dolby_card_active = 0;
; 	   sd = 0;
	clr R2
	sts _sd,R2
	.dbline 1636
;  	   hd = 0;
	sts _hd,R2
	.dbline 1637
;  	   frame_rate_50 = 0;
	sts _frame_rate_50,R2
	.dbline 1638
; 	   frame_rate_60 = 0;
	sts _frame_rate_60,R2
	.dbline 1639
; 	   lock1080 = 0;
	sts _lock1080,R2
	.dbline 1640
; 	   lock720 = 0;
	sts _lock720,R2
	.dbline 1641
; 	   lock525 = 0;
	sts _lock525,R2
	.dbline 1642
; 	   lock625 = 0;
	sts _lock625,R2
	.dbline 1643
; 	   lock60_5994 = 0;
	sts _lock60_5994,R2
	.dbline 1644
; 	   vanc_detected = 0;
	sts _vanc_detected,R2
	.dbline 1645
; 	   line_number_MSB = 0;
	sts _line_number_MSB,R2
	.dbline 1646
; 	   line_number_LSB = 0;
	sts _line_number_LSB,R2
	.dbline 1647
; 	   audio_group_detect = 0;
	sts _audio_group_detect,R2
	.dbline 1665
; /*	   aes1_format = 0;
; 	   aes2_format = 0;
; 	   aes1_compressed = 0;
; 	   aes2_compressed = 0;
; 	   aes3_format = 0;
; 	   aes4_format = 0;
; 	   aes3_compressed = 0;
; 	   aes4_compressed = 0;
; 	   aes5_format = 0;
; 	   aes6_format = 0;
; 	   aes5_compressed = 0;
; 	   aes6_compressed = 0;
; 	   aes7_format = 0;
; 	   aes8_format = 0;
; 	   aes7_compressed = 0;
; 	   aes8_compressed = 0;
; */	   
; 	   aes1_format = ALTERA_BUFFER_in[2] & (BIT2|BIT1|BIT0);
	lds R24,_ALTERA_BUFFER_in+2
	andi R24,7
	sts _aes1_format,R24
	.dbline 1666
; 	   aes1_compressed = (ALTERA_BUFFER_in[2] & BIT3) >> 3;
	lds R24,_ALTERA_BUFFER_in+2
	andi R24,8
	lsr R24
	lsr R24
	lsr R24
	sts _aes1_compressed,R24
	.dbline 1667
; 	   aes2_format = (ALTERA_BUFFER_in[2] & (BIT6|BIT5|BIT4)) >> 4;
	lds R24,_ALTERA_BUFFER_in+2
	andi R24,112
	swap R24
	andi R24,#0x0F
	sts _aes2_format,R24
	.dbline 1668
; 	   aes2_compressed = (ALTERA_BUFFER_in[2] & BIT7) >> 7;
	lds R24,_ALTERA_BUFFER_in+2
	andi R24,128
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	sts _aes2_compressed,R24
	.dbline 1669
; 	   aes3_format = ALTERA_BUFFER_in[3] & (BIT2|BIT1|BIT0);
	lds R24,_ALTERA_BUFFER_in+3
	andi R24,7
	sts _aes3_format,R24
	.dbline 1670
; 	   aes3_compressed = (ALTERA_BUFFER_in[3] & BIT3) >> 3;
	lds R24,_ALTERA_BUFFER_in+3
	andi R24,8
	lsr R24
	lsr R24
	lsr R24
	sts _aes3_compressed,R24
	.dbline 1671
; 	   aes4_format = (ALTERA_BUFFER_in[3] & (BIT6|BIT5|BIT4)) >> 4;
	lds R24,_ALTERA_BUFFER_in+3
	andi R24,112
	swap R24
	andi R24,#0x0F
	sts _aes4_format,R24
	.dbline 1672
; 	   aes4_compressed = (ALTERA_BUFFER_in[3] & BIT7) >> 7;
	lds R24,_ALTERA_BUFFER_in+3
	andi R24,128
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	sts _aes4_compressed,R24
	.dbline 1673
; 	   aes5_format = ALTERA_BUFFER_in[4] & (BIT2|BIT1|BIT0);
	lds R24,_ALTERA_BUFFER_in+4
	andi R24,7
	sts _aes5_format,R24
	.dbline 1674
; 	   aes5_compressed = (ALTERA_BUFFER_in[4] & BIT3) >> 3;
	lds R24,_ALTERA_BUFFER_in+4
	andi R24,8
	lsr R24
	lsr R24
	lsr R24
	sts _aes5_compressed,R24
	.dbline 1675
; 	   aes6_format = (ALTERA_BUFFER_in[4] & (BIT6|BIT5|BIT4)) >> 4;
	lds R24,_ALTERA_BUFFER_in+4
	andi R24,112
	swap R24
	andi R24,#0x0F
	sts _aes6_format,R24
	.dbline 1676
; 	   aes6_compressed = (ALTERA_BUFFER_in[4] & BIT7) >> 7;
	lds R24,_ALTERA_BUFFER_in+4
	andi R24,128
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	sts _aes6_compressed,R24
	.dbline 1677
; 	   aes7_format = ALTERA_BUFFER_in[5] & (BIT2|BIT1|BIT0);
	lds R24,_ALTERA_BUFFER_in+5
	andi R24,7
	sts _aes7_format,R24
	.dbline 1678
; 	   aes7_compressed = (ALTERA_BUFFER_in[5] & BIT3) >> 3;
	lds R24,_ALTERA_BUFFER_in+5
	andi R24,8
	lsr R24
	lsr R24
	lsr R24
	sts _aes7_compressed,R24
	.dbline 1679
; 	   aes8_format = (ALTERA_BUFFER_in[5] & (BIT6|BIT5|BIT4)) >> 4;
	lds R24,_ALTERA_BUFFER_in+5
	andi R24,112
	swap R24
	andi R24,#0x0F
	sts _aes8_format,R24
	.dbline 1680
; 	   aes8_compressed = (ALTERA_BUFFER_in[5] & BIT7) >> 7;
	lds R24,_ALTERA_BUFFER_in+5
	andi R24,128
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	sts _aes8_compressed,R24
	.dbline 1683
; 	   
; 	   
; 	   Audio_sync_flag = 0;
	sts _Audio_sync_flag,R2
	.dbline 1684
;  	   SD_Astatus_clock_phase = 0; 
	sts _SD_Astatus_clock_phase,R2
	.dbline 1685
; 	   Emb_Astatus = 0;
	clr R3
	sts _Emb_Astatus+1,R3
	sts _Emb_Astatus,R2
	.dbline 1688
; 	   //psmpte = NO_LOCK;
; #ifndef DEBUG
; 	   SD_RESET_ACTIVE;	  //while no sdi input keep sd in reset
	cbi 0x11,3
	.dbline 1694
; #endif
; #ifdef DEBUG
; 	   SD_RESET_INACTIVE;	  //while no sdi input keep sd in reset
; #endif
; 	   
; 	   sd_audio_stable_counter = SD_AUDIO_STABLE_COUNTER_CONSTANT;
	ldi R24,35
	sts _sd_audio_stable_counter,R24
	.dbline 1695
; 	   sd_audio_stable = NO;
	sts _sd_audio_stable,R2
	.dbline 1697
; 	   
; 	   emb_aes1_format = 0;
	sts _emb_aes1_format,R2
	.dbline 1698
; 	   emb_aes1_compressed = 0;
	sts _emb_aes1_compressed,R2
	.dbline 1699
; 	   emb_aes2_format = 0;
	sts _emb_aes2_format,R2
	.dbline 1700
; 	   emb_aes2_compressed = 0;
	sts _emb_aes2_compressed,R2
	.dbline 1701
; 	   emb_aes3_format = 0;
	sts _emb_aes3_format,R2
	.dbline 1702
; 	   emb_aes3_compressed = 0;
	sts _emb_aes3_compressed,R2
	.dbline 1703
; 	   emb_aes4_format = 0;
	sts _emb_aes4_format,R2
	.dbline 1704
; 	   emb_aes4_compressed = 0;
	sts _emb_aes4_compressed,R2
	.dbline 1705
; 	   emb_aes5_format = 0;
	sts _emb_aes5_format,R2
	.dbline 1706
; 	   emb_aes5_compressed = 0;
	sts _emb_aes5_compressed,R2
	.dbline 1707
; 	   emb_aes6_format = 0;
	sts _emb_aes6_format,R2
	.dbline 1708
; 	   emb_aes6_compressed = 0;
	sts _emb_aes6_compressed,R2
	.dbline 1709
; 	   emb_aes7_format = 0;
	sts _emb_aes7_format,R2
	.dbline 1710
; 	   emb_aes7_compressed = 0;
	sts _emb_aes7_compressed,R2
	.dbline 1711
; 	   emb_aes8_format = 0;
	sts _emb_aes8_format,R2
	.dbline 1712
; 	   emb_aes8_compressed = 0;
	sts _emb_aes8_compressed,R2
	.dbline 1714
; 	   
; 	   hd_audio_counter = RESET_VECTOR_CONSTANT;
	ldi R24,10
	sts _hd_audio_counter,R24
	.dbline 1715
; 	   swap = NO;
	sts _swap,R2
	.dbline 1716
; 	   hd_audio_stable = NO;
	sts _hd_audio_stable,R2
	.dbline 1717
; 	   reset_counter = RESET_VECTOR_CONSTANT;
	clr R25
	sts _reset_counter+1,R25
	sts _reset_counter,R24
	.dbline 1719
; 	  
; 	   }
	.dbline 1720
; 	}
	xjmp L347
L346:
	.dbline 1721
;   else{
	.dbline 1722
;   	 if (count >= COUNT_MAX)
	lds R24,_count
	cpi R24,200
	brlo L442
X197:
	.dbline 1723
; 		CLI();
	cli
	xjmp L443
L442:
	.dbline 1725
; 	 else
; 		count++;
	lds R24,_count
	subi R24,255    ; addi 1
	sts _count,R24
L443:
	.dbline 1726
; 	 }
L347:
	.dbline -2
L275:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r temp1 10 c
	.dbsym r temp 10 c
	.dbsym r j 10 c
	.dbsym r i 10 c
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
	.dbline 1735
; 		 	
; 	 
; }
; 
; /****************************************************/
; // MAIN
; /****************************************************/
; void main()
; {
	.dbline 1736
;  long ad_result_sum = 0;
	ldi R20,0
	ldi R21,0
	ldi R22,0
	ldi R23,0
	std y+0,R20
	std y+1,R21
	std y+2,R22
	std y+3,R23
	.dbline 1737
;  int samples=0, ad_result_high = 0, ad_result_low = 1023;
	clr R10
	clr R11
	.dbline 1737
	clr R12
	clr R13
	.dbline 1737
	ldi R24,1023
	ldi R25,3
	movw R14,R24
	.dbline 1739
;  
;  initialization();
	xcall _initialization
	.dbline 1740
;  DATA_INITIALIZATION();
	xcall _DATA_INITIALIZATION
	.dbline 1742
;  
;  CAN_RX;
	sbi 0xb,7
	.dbline 1744
;  
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 1745
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 1746
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 1747
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 1748
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 1749
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	xjmp L446
L445:
	.dbline 1778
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
	.dbline 1779
;   	   WDR();
	wdr
	.dbline 1780
; 	   AD_CONVERTER_SETUP();
	xcall _AD_CONVERTER_SETUP
	.dbline 1781
; 	   if (ad_flag == WAIT){
	lds R2,_ad_flag
	tst R2
	brne L448
X206:
	.dbline 1781
	.dbline 1782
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
	.dbline 1783
; 	   	  samples++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 1784
; 	   	  if (ad_result > ad_result_high)
	cp R12,R2
	cpc R13,R3
	brsh L450
X207:
	.dbline 1785
; 	   	  	 ad_result_high = ad_result;
	movw R12,R2
L450:
	.dbline 1786
; 	   	  if (ad_result < ad_result_low)
	lds R2,_ad_result
	lds R3,_ad_result+1
	cp R2,R14
	cpc R3,R15
	brsh L452
X208:
	.dbline 1787
; 	   	  	 ad_result_low = ad_result;
	movw R14,R2
L452:
	.dbline 1788
; 		  }
L448:
	.dbline 1789
; 	   }
L446:
	.dbline 1778
	ldi R24,99
	ldi R25,0
	cp R24,R10
	cpc R25,R11
	brge L445
X209:
	.dbline 1791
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
	.dbline 1792
;    slot_address = ADDRESS_TABLE(ad_result);
	xcall _ADDRESS_TABLE
	sts _slot_address,R16
	.dbline 1794
;    
;    wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 1795
;    wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 1796
;    wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 1797
;    wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 1798
;    wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 1799
;    wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 1801
;    
;    samples = 0;
	clr R10
	clr R11
	.dbline 1802
;    ad_result_sum = 0;
	ldi R20,0
	ldi R21,0
	ldi R22,0
	ldi R23,0
	std y+0,R20
	std y+1,R21
	std y+2,R22
	std y+3,R23
	xjmp L455
L454:
	.dbline 1804
;    
;    while (samples <= (COUNTER_CONSTANT-1)){
	.dbline 1805
;   	   WDR();
	wdr
	.dbline 1806
; 	   AD_CONVERTER_SETUP();
	xcall _AD_CONVERTER_SETUP
	.dbline 1807
; 	   if (ad_flag == WAIT){
	lds R2,_ad_flag
	tst R2
	brne L457
X210:
	.dbline 1807
	.dbline 1808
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
	.dbline 1809
; 	   	  samples++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 1810
; 	   	  if (ad_result > ad_result_high)
	cp R12,R2
	cpc R13,R3
	brsh L459
X211:
	.dbline 1811
; 	   	  	 ad_result_high = ad_result;
	movw R12,R2
L459:
	.dbline 1812
; 	   	  if (ad_result < ad_result_low)
	lds R2,_ad_result
	lds R3,_ad_result+1
	cp R2,R14
	cpc R3,R15
	brsh L461
X212:
	.dbline 1813
; 	   	  	 ad_result_low = ad_result;
	movw R14,R2
L461:
	.dbline 1814
; 		  }
L457:
	.dbline 1815
; 	   }
L455:
	.dbline 1804
	ldi R24,99
	ldi R25,0
	cp R24,R10
	cpc R25,R11
	brge L454
X213:
	.dbline 1817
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
	.dbline 1818
;    slot_address = ADDRESS_TABLE(ad_result);
	xcall _ADDRESS_TABLE
	sts _slot_address,R16
	.dbline 1820
;    
;    wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 1821
;    wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 1822
;    wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 1823
;    wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 1824
;    wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 1825
;    wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 1827
;  
;    ALTERA_RESET(1000);
	ldi R16,1000
	ldi R17,3
	xcall _ALTERA_RESET
	.dbline 1828
;    init_CS8416();
	xcall _init_CS8416
	.dbline 1829
;    ALTERA_SORT();
	xcall _ALTERA_SORT
	.dbline 1830
;    WDR();
	wdr
	.dbline 1832
; 	
;    ALTERA_read_write();
	xcall _ALTERA_read_write
	xjmp L464
L463:
	.dbline 1837
; 
; 
; //#ifdef DEBUG
;   
;    while (ALTERA_BUFFER_in[15] != ALIGNED_DATA){
	.dbline 1838
;    		 if (count >= COUNT_MAX)
	lds R24,_count
	cpi R24,200
	brlo L467
X214:
	.dbline 1839
; 		 	CLI();
	cli
	xjmp L468
L467:
	.dbline 1840
; 		 else{
	.dbline 1841
; 		 	count++;
	lds R24,_count
	subi R24,255    ; addi 1
	sts _count,R24
	.dbline 1843
; 		 	//WDR();
;    		 	wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 1844
;    			wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 1845
;    			wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 1846
;    			wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 1847
;    			wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 1848
;    			wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 1849
;  			ALTERA_SORT();
	xcall _ALTERA_SORT
	.dbline 1850
; 		 	ALTERA_read_write();
	xcall _ALTERA_read_write
	.dbline 1851
; 			}
L468:
	.dbline 1852
; 		 }
L464:
	.dbline 1837
	lds R24,_ALTERA_BUFFER_in+15
	cpi R24,170
	brne L463
X215:
	.dbline 1853
;    count = 0;
	clr R2
	sts _count,R2
	.dbline 1856
; //#endif
;    
;    WDR();
	wdr
	.dbline 1857
;    READ_DIP_SWITCHES();
	xcall _READ_DIP_SWITCHES
	.dbline 1859
;    
;    if ((dip_switches & BIT6) != 0){ // OFF =1 
	lds R2,_dip_switches
	sbrs R2,6
	rjmp L469
X216:
	.dbline 1859
	.dbline 1860
;  	  dip_switch_enabled = YES;
	ldi R24,1
	sts _dip_switch_enabled,R24
	.dbline 1861
; 	  }
	xjmp L470
L469:
	.dbline 1863
;    else
;  	  dip_switch_enabled = NO;
	clr R2
	sts _dip_switch_enabled,R2
L470:
	.dbline 1865
; 	 
;    if ((dip_switches & BIT7) != 0){
	lds R2,_dip_switches
	sbrs R2,7
	rjmp L471
X217:
	.dbline 1865
	.dbline 1866
;  	  dashboard_enabled = YES;
	ldi R24,1
	sts _dashboard_enabled,R24
	.dbline 1867
; 	  }
	xjmp L472
L471:
	.dbline 1869
;    else
;   	  dashboard_enabled = NO;
	clr R2
	sts _dashboard_enabled,R2
L472:
	.dbline 1871
;    
;    audio_groups_enabled = 0;
	clr R2
	sts _audio_groups_enabled,R2
	.dbline 1872
;    if ((dip_switches & BIT1) == 0)
	lds R2,_dip_switches
	sbrc R2,1
	rjmp L473
X218:
	.dbline 1873
;    	  audio_groups_enabled += 1;
	lds R24,_audio_groups_enabled
	subi R24,255    ; addi 1
	sts _audio_groups_enabled,R24
L473:
	.dbline 1874
;    if ((dip_switches & BIT0) == 0)
	lds R2,_dip_switches
	sbrc R2,0
	rjmp L475
X219:
	.dbline 1875
;    	  audio_groups_enabled += 2;
	lds R24,_audio_groups_enabled
	subi R24,254    ; addi 2
	sts _audio_groups_enabled,R24
L475:
	.dbline 1876
;    if (audio_groups_enabled >= 3)
	lds R24,_audio_groups_enabled
	cpi R24,3
	brlo L477
X220:
	.dbline 1877
;    	  audio_groups_enabled = 3;
	ldi R24,3
	sts _audio_groups_enabled,R24
L477:
	.dbline 1881
;     
; 	
;    //PROCESS_DIP_SWITCHES();
;    if (dip_switch_enabled == NO)
	lds R2,_dip_switch_enabled
	tst R2
	brne L479
X221:
	.dbline 1882
;  	RESTORE_INFORMATION_EEPROM();
	xcall _RESTORE_INFORMATION_EEPROM
	xjmp L480
L479:
	.dbline 1883
;    else{
	.dbline 1884
;     if ((dip_switches & BIT2) != 0){  //cascade gr1 disable
	lds R2,_dip_switches
	sbrs R2,2
	rjmp L481
X222:
	.dbline 1884
	.dbline 1885
; 	  emb_aes1_cha = AES_AUDIO;
	ldi R24,1
	sts _emb_aes1_cha,R24
	.dbline 1886
; 	  emb_aes2_cha = AES_AUDIO;
	sts _emb_aes2_cha,R24
	.dbline 1887
; 	  }
	xjmp L482
L481:
	.dbline 1888
; 	else{
	.dbline 1889
; 	  emb_aes1_cha = EMB_AUDIO;
	clr R2
	sts _emb_aes1_cha,R2
	.dbline 1890
; 	  emb_aes2_cha = EMB_AUDIO;
	sts _emb_aes2_cha,R2
	.dbline 1891
; 	  }
L482:
	.dbline 1893
; 	  
;    	if ((dip_switches & BIT3) != 0){  //cascade gr2 disable
	lds R2,_dip_switches
	sbrs R2,3
	rjmp L483
X223:
	.dbline 1893
	.dbline 1894
; 	  emb_aes3_cha = AES_AUDIO;
	ldi R24,1
	sts _emb_aes3_cha,R24
	.dbline 1895
; 	  emb_aes4_cha = AES_AUDIO;
	sts _emb_aes4_cha,R24
	.dbline 1896
; 	  }
	xjmp L484
L483:
	.dbline 1897
; 	else{
	.dbline 1898
; 	  emb_aes3_cha = EMB_AUDIO;
	clr R2
	sts _emb_aes3_cha,R2
	.dbline 1899
; 	  emb_aes4_cha = EMB_AUDIO;
	sts _emb_aes4_cha,R2
	.dbline 1900
; 	  }
L484:
	.dbline 1902
; 	  
;    	if ((dip_switches & BIT4) != 0){  //cascade gr3 disable
	lds R2,_dip_switches
	sbrs R2,4
	rjmp L485
X224:
	.dbline 1902
	.dbline 1903
; 	  emb_aes5_cha = AES_AUDIO;
	ldi R24,1
	sts _emb_aes5_cha,R24
	.dbline 1904
; 	  emb_aes6_cha = AES_AUDIO;
	sts _emb_aes6_cha,R24
	.dbline 1905
; 	  }
	xjmp L486
L485:
	.dbline 1906
; 	else{
	.dbline 1907
; 	  emb_aes5_cha = EMB_AUDIO;
	clr R2
	sts _emb_aes5_cha,R2
	.dbline 1908
; 	  emb_aes6_cha = EMB_AUDIO;
	sts _emb_aes6_cha,R2
	.dbline 1909
; 	  }
L486:
	.dbline 1911
; 	  
;    	if ((dip_switches & BIT5) != 0){  //cascade gr4 disable
	lds R2,_dip_switches
	sbrs R2,5
	rjmp L487
X225:
	.dbline 1911
	.dbline 1912
; 	  emb_aes7_cha = AES_AUDIO;
	ldi R24,1
	sts _emb_aes7_cha,R24
	.dbline 1913
; 	  emb_aes8_cha = AES_AUDIO;
	sts _emb_aes8_cha,R24
	.dbline 1914
; 	  }
	xjmp L488
L487:
	.dbline 1915
; 	else{
	.dbline 1916
; 	  emb_aes7_cha = EMB_AUDIO;
	clr R2
	sts _emb_aes7_cha,R2
	.dbline 1917
; 	  emb_aes8_cha = EMB_AUDIO;
	sts _emb_aes8_cha,R2
	.dbline 1918
; 	  }
L488:
	.dbline 1920
;    	
;    	auto_src[0] = YES;
	ldi R24,1
	sts _auto_src,R24
	.dbline 1921
;    	auto_src[1] = YES;
	sts _auto_src+1,R24
	.dbline 1922
;    	auto_src[2] = YES;
	sts _auto_src+2,R24
	.dbline 1923
;    	auto_src[3] = YES;
	sts _auto_src+3,R24
	.dbline 1924
;    	auto_src[4] = YES;
	sts _auto_src+4,R24
	.dbline 1925
;    	auto_src[5] = YES;
	sts _auto_src+5,R24
	.dbline 1926
;    	auto_src[6] = YES;
	sts _auto_src+6,R24
	.dbline 1927
;    	auto_src[7] = YES;
	sts _auto_src+7,R24
	.dbline 1928
;    	}
L480:
	.dbline 1931
; 	
;    //slot_address = 10;
;    mod_address = moduleAddress(slot_address);
	lds R24,_slot_address
	subi R24,240    ; addi 16
	sts _mod_address,R24
	.dbline 1932
;    DATA_SETUP();
	xcall _DATA_SETUP
	.dbline 1933
;    CANinit();
	xcall _CANinit
	.dbline 1935
;    
;    CAN_TX;
	cbi 0xb,7
	xjmp L497
L496:
	.dbline 1937
;    
;  while(1){
	.dbline 1940
; 
;     //wait(300);
; 	READ_DIP_SWITCHES();
	xcall _READ_DIP_SWITCHES
	.dbline 1941
; 	PROCESS_DIP_SWITCHES();
	xcall _PROCESS_DIP_SWITCHES
	.dbline 1943
; 	
; 	WDR();
	wdr
	.dbline 1945
; 	
; 	Astatus = CS8416_READ_LOCK_ALL();
	xcall _CS8416_READ_LOCK_ALL
	mov R10,R16
	sts _Astatus,R10
	.dbline 1946
; 	Astatus = INVERT_DATA(Astatus);
	xcall _INVERT_DATA
	mov R10,R16
	sts _Astatus,R10
	.dbline 1952
; 	
; //	Emb_Astatus = ALTERA_BUFFER_in[34];
; //	Emb_Astatus = Emb_Astatus << 8;
; //	Emb_Astatus = Emb_Astatus | ALTERA_BUFFER_in[35];
; 	
; 	WDR();
	wdr
	.dbline 1954
; 	
; 	ALTERA_read_write();
	xcall _ALTERA_read_write
	.dbline 1956
; 	
; 	WDR();
	wdr
	.dbline 1959
; 	
; //	READ_GS1559_STATUS();
; 	PROCESS_SDI_LOCK_STATUS();
	xcall _PROCESS_SDI_LOCK_STATUS
	.dbline 1961
; 	
; 	if (psmpte != smpte){
	lds R2,_smpte
	lds R3,_psmpte
	cp R3,R2
	breq L499
X226:
	.dbline 1961
	.dbline 1962
; 	   if (smpte == NO_LOCK)
	tst R2
	brne L501
X227:
	.dbline 1963
; 	   	  sdi_no_lock_occurred = YES;
	ldi R24,1
	sts _sdi_no_lock_occurred,R24
L501:
	.dbline 1964
; 	   psmpte = smpte;
	lds R2,_smpte
	sts _psmpte,R2
	.dbline 1965
; 	   }
L499:
	.dbline 1969
; 	
; //	lock31 = (ALTERA_BUFFER_in[0] & BIT5) >> 5;
; 	
; 	WDR();
	wdr
	.dbline 1971
; 	
; 	PROCESS_AUDIO_INFORMATION();
	xcall _PROCESS_AUDIO_INFORMATION
	.dbline 1972
; 	REFRESH_LEDS();							       // refresh the front panel leds
	xcall _REFRESH_LEDS
	.dbline 1974
; 	
; 	WDR();
	wdr
	.dbline 1976
; 	
; 	CAN_FUNCTIONS();
	xcall _CAN_FUNCTIONS
	.dbline 1978
; 	
; 	WDR();
	wdr
	.dbline 1979
; 	ALTERA_SORT();
	xcall _ALTERA_SORT
	.dbline 1981
; 	
; 	if (save_settings){
	lds R2,_save_settings
	tst R2
	breq L503
X228:
	.dbline 1981
	.dbline 1982
; 	   SAVE_INFORMATION_EEPROM();
	xcall _SAVE_INFORMATION_EEPROM
	.dbline 1983
; 	   save_settings = NO;
	clr R2
	sts _save_settings,R2
	.dbline 1984
; 	   }
L503:
	.dbline 1985
; 	}
L497:
	.dbline 1937
	xjmp L496
X229:
	.dbline -2
L444:
	.dbline 0 ; func end
	adiw R28,4
	ret
	.dbsym r ad_result_low 14 I
	.dbsym r ad_result_high 12 I
	.dbsym l ad_result_sum 0 L
	.dbsym r samples 10 I
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6204\M6204A\Software\atmel\v101-working\v100w.c
_hd_group1_mux_detect::
	.blkb 1
	.dbsym e hd_group1_mux_detect _hd_group1_mux_detect c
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
_gpi2_active::
	.blkb 1
	.dbsym e gpi2_active _gpi2_active c
_gpi1_active::
	.blkb 1
	.dbsym e gpi1_active _gpi1_active c
_sd_fifo_full::
	.blkb 1
	.dbsym e sd_fifo_full _sd_fifo_full c
_group1_mux_detect::
	.blkb 1
	.dbsym e group1_mux_detect _group1_mux_detect c
; }
; 
