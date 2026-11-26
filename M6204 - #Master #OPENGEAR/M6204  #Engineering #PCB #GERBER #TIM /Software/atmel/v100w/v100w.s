	.module v100w.c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6204\Software\atmel\v100w\v100w.c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6204\Software\atmel\v100w\v100w.c
_no_lock_counter::
	.blkb 2
	.area idata
	.word 600
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6204\Software\atmel\v100w\v100w.c
	.dbsym e no_lock_counter _no_lock_counter i
_audio_leds_on::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6204\Software\atmel\v100w\v100w.c
	.dbsym e audio_leds_on _audio_leds_on c
_metadata_counter::
	.blkb 2
	.area idata
	.word 300
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6204\Software\atmel\v100w\v100w.c
	.dbsym e metadata_counter _metadata_counter i
_format_alternate::
	.blkb 1
	.area idata
	.byte 2
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6204\Software\atmel\v100w\v100w.c
	.dbsym e format_alternate _format_alternate c
_emb_aes1::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6204\Software\atmel\v100w\v100w.c
	.dbsym e emb_aes1 _emb_aes1 c
_emb_aes2::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6204\Software\atmel\v100w\v100w.c
	.dbsym e emb_aes2 _emb_aes2 c
_emb_aes3::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6204\Software\atmel\v100w\v100w.c
	.dbsym e emb_aes3 _emb_aes3 c
_emb_aes4::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6204\Software\atmel\v100w\v100w.c
	.dbsym e emb_aes4 _emb_aes4 c
_emb_aes5::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6204\Software\atmel\v100w\v100w.c
	.dbsym e emb_aes5 _emb_aes5 c
_emb_aes6::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6204\Software\atmel\v100w\v100w.c
	.dbsym e emb_aes6 _emb_aes6 c
_emb_aes7::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6204\Software\atmel\v100w\v100w.c
	.dbsym e emb_aes7 _emb_aes7 c
_emb_aes8::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6204\Software\atmel\v100w\v100w.c
	.dbsym e emb_aes8 _emb_aes8 c
_mod_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6204\Software\atmel\v100w\v100w.c
	.dbsym e mod_address _mod_address c
_slot_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6204\Software\atmel\v100w\v100w.c
	.dbsym e slot_address _slot_address c
_pslot_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6204\Software\atmel\v100w\v100w.c
	.dbsym e pslot_address _pslot_address c
_Dolby_card_installed::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6204\Software\atmel\v100w\v100w.c
	.dbsym e Dolby_card_installed _Dolby_card_installed c
_count::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6204\Software\atmel\v100w\v100w.c
	.dbsym e count _count c
_default_option::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6204\Software\atmel\v100w\v100w.c
	.dbsym e default_option _default_option c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6204\Software\atmel\v100w\v100w.c
	.dbfunc e wait _wait fV
;           time -> R16,R17
	.even
_wait::
	.dbline -1
	.dbline 92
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
	.dbline 93
; 	while(time){
	.dbline 94
; 		WDR();
	wdr
	.dbline 95
; 		time--;
	subi R16,1
	sbci R17,0
	.dbline 96
; 		}
L5:
	.dbline 93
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
	.dbline 101
; 			  
; }	 
; /*********************************************************************/
; void port_init(void)
; {
	.dbline 102
;  PORTA = 0xBF;		//Altera 0 through 7
	ldi R24,191
	out 0x2,R24
	.dbline 103
;  DDRA  = 0xFF;
	ldi R24,255
	out 0x1,R24
	.dbline 105
;  
;  PORTB = 0xFF; 		
	out 0x5,R24
	.dbline 106
;  DDRB  = 0x7F;
	ldi R24,127
	out 0x4,R24
	.dbline 108
;  
;  PORTC = 0xFF;		//Altera 8 through 15
	ldi R24,255
	out 0x8,R24
	.dbline 109
;  DDRC  = 0xFF;
	out 0x7,R24
	.dbline 111
;  
;  PORTD = 0x7F;
	ldi R24,127
	out 0xb,R24
	.dbline 112
;  DDRD  = 0x7E;
	ldi R24,126
	out 0xa,R24
	.dbline 114
; 
;  PORTE = 0xFF;
	ldi R24,255
	out 0xe,R24
	.dbline 115
;  DDRE  = 0xFF;		//bit 1 tx output
	out 0xd,R24
	.dbline 117
; 
;  PORTF = 0x00;
	clr R2
	out 0x11,R2
	.dbline 118
;  DDRF  = 0x08;
	ldi R24,8
	out 0x10,R24
	.dbline 120
; 
;  PORTG = 0x10;
	ldi R24,16
	out 0x14,R24
	.dbline 121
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
	.dbline 127
; }
; /***********************************************************/
; //Watchdog initialize
; // prescale: 16K 
; void watchdog_init(void)
; {
	.dbline 128
;  WDR(); //this prevents a timout on enabling
	wdr
	.dbline 129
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
	.dbline 134
; }
; /************************************************************/
; //call this routine to initialize all peripherals
; void initialization(void)
; {
	.dbline 136
;  //stop errant interrupts until set up
;  CLI(); //disable all interrupts
	cli
	.dbline 138
;  //XDIV  = 0x00; //xtal divider
;  XMCRA = 0x00; //external memory
	clr R2
	sts 116,R2
	.dbline 139
;  port_init();
	xcall _port_init
	.dbline 140
;  watchdog_init();
	xcall _watchdog_init
	.dbline 141
;  adc_init();
	xcall _adc_init
	.dbline 143
;  
;  MCUCR = 0x00;
	clr R2
	out 0x35,R2
	.dbline 144
;  EICRA = 0x00; //extended ext ints
	sts 105,R2
	.dbline 145
;  EICRB = 0x00; //extended ext ints
	sts 106,R2
	.dbline 146
;  EIMSK = 0x00;
	out 0x1d,R2
	.dbline 148
;  
;  TIMSK0 = 0x00;  //the TIMSK and ETIMSK in M128 equivalents
	sts 110,R2
	.dbline 149
;  TIMSK1 = 0x00; //timer interrupt sources
	sts 111,R2
	.dbline 150
;  TIMSK2 = 0x00; //timer interrupt sources
	sts 112,R2
	.dbline 151
;  TIMSK3 = 0x00; //timer interrupt sources
	sts 113,R2
	.dbline 153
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
	.dbline 174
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
	.dbline 175
;  AES1_LED_OFF;
	cbi 0x2,4
	.dbline 176
;  AES2_LED_OFF;
	cbi 0x2,3
	.dbline 177
;  AES3_LED_OFF;
	cbi 0x2,2
	.dbline 178
;  AES4_LED_OFF;
	cbi 0x2,1
	.dbline 179
;  AES5_LED_OFF;
	cbi 0x2,0
	.dbline 180
;  AES6_LED_OFF;
	cbi 0xe,4
	.dbline 181
;  AES7_LED_OFF;
	cbi 0xe,5
	.dbline 182
;  AES8_LED_OFF;
	cbi 0xe,6
	.dbline 183
;  SD_LED_OFF;
	cbi 0x2,7
	.dbline 184
;  HD_LED_OFF;
	cbi 0x2,6
	.dbline 185
;  COM_ACTIVITY_LED_OFF;
	cbi 0x14,3
	.dbline 186
;  ERROR_LED_ON;
	sbi 0x2,5
	.dbline 187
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
	.dbline 293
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
	.dbline 296
;  unsigned char i;
;  
;  i = data ^ 0xFF;				   //invert data
	ldi R24,255
	ldi R25,0
	mov R10,R16
	clr R11
	eor R10,R24
	eor R11,R25
	.dbline 298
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
	.dbline 302
; }  
; /*****************************************************************/
; unsigned int INVERT_INT_DATA(unsigned int data)
; {
	.dbline 305
;  unsigned int i;
;  
;  i = data ^ 0xFFFF;				   //invert data
	ldi R24,65535
	ldi R25,255
	movw R10,R16
	eor R10,R24
	eor R11,R25
	.dbline 307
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
	.dbline 312
; }  
; 
; /*****************************************************************/
; unsigned char MIRROR(unsigned char data)
; {
	.dbline 315
;  unsigned char data1;
;  
;  if ((data & BIT0) == 0)	  // moving bit 0
	sbrc R16,0
	rjmp L14
X1:
	.dbline 316
;  	data1 &= ~BIT7;
	andi R20,127
	xjmp L15
L14:
	.dbline 318
;  else
;  	data1 |= BIT7;
	ori R20,128
L15:
	.dbline 320
; 
;  if ((data & BIT1) == 0)	  // moving bit 1
	sbrc R16,1
	rjmp L16
X2:
	.dbline 321
;  	data1 &= ~BIT6;
	andi R20,191
	xjmp L17
L16:
	.dbline 323
;  else
;  	data1 |= BIT6;
	ori R20,64
L17:
	.dbline 325
; 	
;  if ((data & BIT2) == 0)	  // moving bit 2
	sbrc R16,2
	rjmp L18
X3:
	.dbline 326
;  	data1 &= ~BIT5;
	andi R20,223
	xjmp L19
L18:
	.dbline 328
;  else
;  	data1 |= BIT5;
	ori R20,32
L19:
	.dbline 330
; 	
;  if ((data & BIT3) == 0)	  // moving bit 3
	sbrc R16,3
	rjmp L20
X4:
	.dbline 331
;  	data1 &= ~BIT4;
	andi R20,239
	xjmp L21
L20:
	.dbline 333
;  else
;  	data1 |= BIT4;
	ori R20,16
L21:
	.dbline 335
; 
;  if ((data & BIT4) == 0)	  // moving bit 4
	sbrc R16,4
	rjmp L22
X5:
	.dbline 336
;  	data1 &= ~BIT3;
	andi R20,247
	xjmp L23
L22:
	.dbline 338
;  else
;  	data1 |= BIT3;
	ori R20,8
L23:
	.dbline 340
; 	
;  if ((data & BIT5) == 0)	  // moving bit 5
	sbrc R16,5
	rjmp L24
X6:
	.dbline 341
;  	data1 &= ~BIT2;
	andi R20,251
	xjmp L25
L24:
	.dbline 343
;  else
;  	data1 |= BIT2;
	ori R20,4
L25:
	.dbline 345
; 
; if ((data & BIT6) == 0)	  	  // moving bit 6
	sbrc R16,6
	rjmp L26
X7:
	.dbline 346
;  	data1 &= ~BIT1;
	andi R20,253
	xjmp L27
L26:
	.dbline 348
;  else
;  	data1 |= BIT1;
	ori R20,2
L27:
	.dbline 350
; 
;  if ((data & BIT7) == 0)	  // moving bit 7
	sbrc R16,7
	rjmp L28
X8:
	.dbline 351
;  	data1 &= ~BIT0;
	andi R20,254
	xjmp L29
L28:
	.dbline 353
;  else
;  	data1 |= BIT0;
	ori R20,1
L29:
	.dbline 355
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
	.dbline 423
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
	.dbline 424
;  if (sdi_format == SD_FORMAT){
	lds R24,_sdi_format
	cpi R24,1
	brne L31
X9:
	.dbline 424
	.dbline 425
;  	HD_LED_OFF;
	cbi 0x2,6
	.dbline 426
; 	ERROR_LED_OFF;
	cbi 0x2,5
	.dbline 427
; 	SD_LED_ON;
	sbi 0x2,7
	.dbline 428
; 	}
	xjmp L32
L31:
	.dbline 429
;  else if (sdi_format == HD_FORMAT){
	lds R24,_sdi_format
	cpi R24,2
	brne L33
X10:
	.dbline 429
	.dbline 430
;  	HD_LED_ON;
	sbi 0x2,6
	.dbline 431
; 	SD_LED_ON;
	sbi 0x2,7
	.dbline 432
; 	ERROR_LED_OFF;
	cbi 0x2,5
	.dbline 433
; 	}
	xjmp L34
L33:
	.dbline 434
;  else if (smpte){
	lds R2,_smpte
	tst R2
	breq L35
X11:
	.dbline 434
	.dbline 435
;  	HD_LED_OFF;
	cbi 0x2,6
	.dbline 436
; 	ERROR_LED_OFF;
	cbi 0x2,5
	.dbline 437
; 	SD_LED_ON;
	sbi 0x2,7
	.dbline 438
; 	}
	xjmp L36
L35:
	.dbline 439
;  else{
	.dbline 440
;  	HD_LED_OFF;
	cbi 0x2,6
	.dbline 441
; 	SD_LED_OFF;
	cbi 0x2,7
	.dbline 442
; 	ERROR_LED_ON;
	sbi 0x2,5
	.dbline 443
; 	}
L36:
L34:
L32:
	.dbline 456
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
	.dbline 457
;  	AES1_LED_ON;
	sbi 0x2,4
	xjmp L38
L37:
	.dbline 459
;  else
;  	AES1_LED_OFF;
	cbi 0x2,4
L38:
	.dbline 461
; 	
;  if (aes2_lock)
	lds R2,_aes2_lock
	tst R2
	breq L39
X13:
	.dbline 462
;  	AES2_LED_ON;
	sbi 0x2,3
	xjmp L40
L39:
	.dbline 464
;  else
;  	AES2_LED_OFF;
	cbi 0x2,3
L40:
	.dbline 466
; 	
;  if (aes3_lock)
	lds R2,_aes3_lock
	tst R2
	breq L41
X14:
	.dbline 467
;  	AES3_LED_ON;
	sbi 0x2,2
	xjmp L42
L41:
	.dbline 469
;  else
;  	AES3_LED_OFF;
	cbi 0x2,2
L42:
	.dbline 471
; 	
;  if (aes4_lock)
	lds R2,_aes4_lock
	tst R2
	breq L43
X15:
	.dbline 472
;  	AES4_LED_ON;
	sbi 0x2,1
	xjmp L44
L43:
	.dbline 474
;  else
;  	AES4_LED_OFF;
	cbi 0x2,1
L44:
	.dbline 476
; 	
;  if (aes5_lock)
	lds R2,_aes5_lock
	tst R2
	breq L45
X16:
	.dbline 477
;  	AES5_LED_ON;
	sbi 0x2,0
	xjmp L46
L45:
	.dbline 479
;  else
;  	AES5_LED_OFF;
	cbi 0x2,0
L46:
	.dbline 481
; 	
;  if (aes6_lock)
	lds R2,_aes6_lock
	tst R2
	breq L47
X17:
	.dbline 482
;  	AES6_LED_ON;
	sbi 0xe,4
	xjmp L48
L47:
	.dbline 484
;  else
;  	AES6_LED_OFF;
	cbi 0xe,4
L48:
	.dbline 486
; 	
;  if (aes7_lock)
	lds R2,_aes7_lock
	tst R2
	breq L49
X18:
	.dbline 487
;  	AES7_LED_ON;
	sbi 0xe,5
	xjmp L50
L49:
	.dbline 489
;  else
;  	AES7_LED_OFF;
	cbi 0xe,5
L50:
	.dbline 491
; 	
;  if (aes8_lock)
	lds R2,_aes8_lock
	tst R2
	breq L51
X19:
	.dbline 492
;  	AES8_LED_ON;
	sbi 0xe,6
	xjmp L52
L51:
	.dbline 494
;  else
;  	AES8_LED_OFF;
	cbi 0xe,6
L52:
	.dbline 498
; 	
;  
; 	
;  CASCADE_LED_OFF;
	cbi 0xe,7
	.dbline 500
;  
; if (sdi_format == HD_FORMAT){ 
	lds R24,_sdi_format
	cpi R24,2
	breq X81
	xjmp L53
X81:
X20:
	.dbline 500
	.dbline 501
;  if ((audio_group_detect & BIT0) != 0){
	lds R2,_audio_group_detect
	sbrs R2,0
	rjmp L55
X21:
	.dbline 501
	.dbline 502
;  	if (emb_aes1_compressed){
	lds R2,_emb_aes1_compressed
	tst R2
	breq L57
X22:
	.dbline 502
	.dbline 503
; 	   if (emb_aes1_format == PC_DOLBY_AC3)
	lds R24,_emb_aes1_format
	cpi R24,1
	brne L59
X23:
	.dbline 504
; 	   	  aes_lock1 = DOLBY_AC3;
	ldi R24,2
	sts _aes_lock1,R24
	xjmp L58
L59:
	.dbline 505
; 	   else if (emb_aes1_format == PC_DOLBY_E)
	lds R24,_emb_aes1_format
	cpi R24,2
	brne L61
X24:
	.dbline 506
; 	   	  aes_lock1 = DOLBY_E;
	ldi R24,3
	sts _aes_lock1,R24
	xjmp L58
L61:
	.dbline 508
; 	   else
; 	   	  aes_lock1 = COMPRESSED;
	ldi R24,4
	sts _aes_lock1,R24
	.dbline 509
; 	   }
	xjmp L58
L57:
	.dbline 511
; 	else
; 		aes_lock1 = PCM;
	ldi R24,1
	sts _aes_lock1,R24
L58:
	.dbline 513
; 	
; 	if (emb_aes2_compressed){
	lds R2,_emb_aes2_compressed
	tst R2
	breq L63
X25:
	.dbline 513
	.dbline 514
; 	   if (emb_aes2_format == PC_DOLBY_AC3)
	lds R24,_emb_aes2_format
	cpi R24,1
	brne L65
X26:
	.dbline 515
; 	   	  aes_lock2 = DOLBY_AC3;
	ldi R24,2
	sts _aes_lock2,R24
	xjmp L56
L65:
	.dbline 516
; 	   else if (emb_aes2_format == PC_DOLBY_E)
	lds R24,_emb_aes2_format
	cpi R24,2
	brne L67
X27:
	.dbline 517
; 	   		aes_lock2 = DOLBY_E;
	ldi R24,3
	sts _aes_lock2,R24
	xjmp L56
L67:
	.dbline 519
; 	   else
; 	   	   aes_lock2 = COMPRESSED;
	ldi R24,4
	sts _aes_lock2,R24
	.dbline 520
; 	   }
	xjmp L56
L63:
	.dbline 522
; 	else
; 		aes_lock2 = PCM;
	ldi R24,1
	sts _aes_lock2,R24
	.dbline 525
; 	
; 	//AES1_LED_ON;
; 	}
	xjmp L56
L55:
	.dbline 526
;  else{
	.dbline 527
;     aes_lock1 = NO_LOCK;
	clr R2
	sts _aes_lock1,R2
	.dbline 528
; 	aes_lock2 = NO_LOCK;
	sts _aes_lock2,R2
	.dbline 530
; 	//AES1_LED_OFF;
; 	}
L56:
	.dbline 532
;  
;  if ((audio_group_detect & BIT1) != 0){
	lds R2,_audio_group_detect
	sbrs R2,1
	rjmp L69
X28:
	.dbline 532
	.dbline 533
;  	if (emb_aes3_compressed){
	lds R2,_emb_aes3_compressed
	tst R2
	breq L71
X29:
	.dbline 533
	.dbline 534
; 	   if (emb_aes3_format == PC_DOLBY_AC3)
	lds R24,_emb_aes3_format
	cpi R24,1
	brne L73
X30:
	.dbline 535
; 	   	  aes_lock3 = DOLBY_AC3;
	ldi R24,2
	sts _aes_lock3,R24
	xjmp L72
L73:
	.dbline 536
; 	   else if (emb_aes3_format == PC_DOLBY_E)
	lds R24,_emb_aes3_format
	cpi R24,2
	brne L75
X31:
	.dbline 537
; 	   	  aes_lock3 = DOLBY_E;
	ldi R24,3
	sts _aes_lock3,R24
	xjmp L72
L75:
	.dbline 539
; 	   else
; 	   	  aes_lock3 = COMPRESSED;
	ldi R24,4
	sts _aes_lock3,R24
	.dbline 540
; 	   }
	xjmp L72
L71:
	.dbline 542
; 	else
; 	   aes_lock3 = PCM;
	ldi R24,1
	sts _aes_lock3,R24
L72:
	.dbline 545
; 	   
; 	
; 	if (emb_aes4_compressed){
	lds R2,_emb_aes4_compressed
	tst R2
	breq L77
X32:
	.dbline 545
	.dbline 546
; 	   if (emb_aes4_format == PC_DOLBY_AC3)
	lds R24,_emb_aes4_format
	cpi R24,1
	brne L79
X33:
	.dbline 547
; 	   	  aes_lock4 = DOLBY_AC3;
	ldi R24,2
	sts _aes_lock4,R24
	xjmp L70
L79:
	.dbline 548
; 	   else if (emb_aes4_format == PC_DOLBY_E)
	lds R24,_emb_aes4_format
	cpi R24,2
	brne L81
X34:
	.dbline 549
; 	   		aes_lock4 = DOLBY_E;
	ldi R24,3
	sts _aes_lock4,R24
	xjmp L70
L81:
	.dbline 551
; 	   else
; 	   	   aes_lock4 = COMPRESSED;
	ldi R24,4
	sts _aes_lock4,R24
	.dbline 552
; 	   }
	xjmp L70
L77:
	.dbline 554
; 	else
; 		aes_lock4 = PCM;
	ldi R24,1
	sts _aes_lock4,R24
	.dbline 557
; 	
; 	//AES2_LED_ON;
; 	}
	xjmp L70
L69:
	.dbline 558
;  else{
	.dbline 559
;     aes_lock3 = NO_LOCK;
	clr R2
	sts _aes_lock3,R2
	.dbline 560
; 	aes_lock4 = NO_LOCK;
	sts _aes_lock4,R2
	.dbline 562
; 	//AES2_LED_OFF;
; 	}
L70:
	.dbline 564
;  
;  if ((audio_group_detect & BIT2) != 0){
	lds R2,_audio_group_detect
	sbrs R2,2
	rjmp L83
X35:
	.dbline 564
	.dbline 565
;  	if (emb_aes5_compressed){
	lds R2,_emb_aes5_compressed
	tst R2
	breq L85
X36:
	.dbline 565
	.dbline 566
; 	   if (emb_aes5_format == PC_DOLBY_AC3)
	lds R24,_emb_aes5_format
	cpi R24,1
	brne L87
X37:
	.dbline 567
; 	   	  aes_lock5 = DOLBY_AC3;
	ldi R24,2
	sts _aes_lock5,R24
	xjmp L86
L87:
	.dbline 568
; 	   else if (emb_aes5_format == PC_DOLBY_E)
	lds R24,_emb_aes5_format
	cpi R24,2
	brne L89
X38:
	.dbline 569
; 	   		aes_lock5 = DOLBY_E;
	ldi R24,3
	sts _aes_lock5,R24
	xjmp L86
L89:
	.dbline 571
; 	   else
; 	   	   aes_lock5 = COMPRESSED;
	ldi R24,4
	sts _aes_lock5,R24
	.dbline 572
; 	   }
	xjmp L86
L85:
	.dbline 574
; 	else
; 		aes_lock5 = PCM;
	ldi R24,1
	sts _aes_lock5,R24
L86:
	.dbline 576
; 		
; 	if (emb_aes6_compressed){
	lds R2,_emb_aes6_compressed
	tst R2
	breq L91
X39:
	.dbline 576
	.dbline 577
; 	   if (emb_aes6_format == PC_DOLBY_AC3)
	lds R24,_emb_aes6_format
	cpi R24,1
	brne L93
X40:
	.dbline 578
; 	   	  aes_lock6 = DOLBY_AC3;
	ldi R24,2
	sts _aes_lock6,R24
	xjmp L84
L93:
	.dbline 579
; 	   else if (emb_aes6_format == PC_DOLBY_E)
	lds R24,_emb_aes6_format
	cpi R24,2
	brne L95
X41:
	.dbline 580
; 	   		aes_lock6 = DOLBY_E;
	ldi R24,3
	sts _aes_lock6,R24
	xjmp L84
L95:
	.dbline 582
; 	   else
; 	   	   aes_lock6 = COMPRESSED;
	ldi R24,4
	sts _aes_lock6,R24
	.dbline 583
; 	   }
	xjmp L84
L91:
	.dbline 585
; 	else
; 	   aes_lock6 = PCM;
	ldi R24,1
	sts _aes_lock6,R24
	.dbline 588
; 	   
; 	//AES3_LED_ON;
; 	}
	xjmp L84
L83:
	.dbline 589
;  else{
	.dbline 590
;     aes_lock5 = NO_LOCK;
	clr R2
	sts _aes_lock5,R2
	.dbline 591
; 	aes_lock6 = NO_LOCK;
	sts _aes_lock6,R2
	.dbline 593
; 	//AES3_LED_OFF;
; 	}
L84:
	.dbline 595
; 
;  if ((audio_group_detect & BIT3) != 0){
	lds R2,_audio_group_detect
	sbrs R2,3
	rjmp L97
X42:
	.dbline 595
	.dbline 596
;  	if (emb_aes7_compressed){
	lds R2,_emb_aes7_compressed
	tst R2
	breq L99
X43:
	.dbline 596
	.dbline 597
; 	   if (emb_aes7_format == PC_DOLBY_AC3)
	lds R24,_emb_aes7_format
	cpi R24,1
	brne L101
X44:
	.dbline 598
; 	   	  aes_lock7 = DOLBY_AC3;
	ldi R24,2
	sts _aes_lock7,R24
	xjmp L100
L101:
	.dbline 599
; 	   else if (emb_aes7_format == PC_DOLBY_E)
	lds R24,_emb_aes7_format
	cpi R24,2
	brne L103
X45:
	.dbline 600
; 	   		aes_lock7 = DOLBY_E;
	ldi R24,3
	sts _aes_lock7,R24
	xjmp L100
L103:
	.dbline 602
; 	   else
; 	   	   aes_lock7 = COMPRESSED;
	ldi R24,4
	sts _aes_lock7,R24
	.dbline 603
; 	   }
	xjmp L100
L99:
	.dbline 605
; 	else
; 		aes_lock7 = PCM;
	ldi R24,1
	sts _aes_lock7,R24
L100:
	.dbline 607
; 		
; 	if (emb_aes8_compressed){
	lds R2,_emb_aes8_compressed
	tst R2
	breq L105
X46:
	.dbline 607
	.dbline 608
; 	   if (emb_aes8_format == PC_DOLBY_AC3)
	lds R24,_emb_aes8_format
	cpi R24,1
	brne L107
X47:
	.dbline 609
; 	   	  aes_lock8 = DOLBY_AC3;
	ldi R24,2
	sts _aes_lock8,R24
	xjmp L54
L107:
	.dbline 610
; 	   else if (emb_aes8_format == PC_DOLBY_E)
	lds R24,_emb_aes8_format
	cpi R24,2
	brne L109
X48:
	.dbline 611
; 	   		aes_lock8 = DOLBY_E;
	ldi R24,3
	sts _aes_lock8,R24
	xjmp L54
L109:
	.dbline 613
; 	   else
; 	   	   aes_lock8 = COMPRESSED;
	ldi R24,4
	sts _aes_lock8,R24
	.dbline 614
; 	   }
	xjmp L54
L105:
	.dbline 616
; 	else
; 	   aes_lock8 = PCM;
	ldi R24,1
	sts _aes_lock8,R24
	.dbline 619
; 	   
; 	//AES4_LED_ON;
; 	}
	xjmp L54
L97:
	.dbline 620
;  else{
	.dbline 621
;     aes_lock7 = NO_LOCK;
	clr R2
	sts _aes_lock7,R2
	.dbline 622
; 	aes_lock8 = NO_LOCK;
	sts _aes_lock8,R2
	.dbline 624
; 	//AES4_LED_OFF;
; 	}
	.dbline 625
;  }
	xjmp L54
L53:
	.dbline 626
; else{
	.dbline 628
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
	brne L111
X49:
	.dbline 628
	.dbline 629
;   	 if (emb_aes1_compressed){
	lds R2,_emb_aes1_compressed
	tst R2
	breq L113
X50:
	.dbline 629
	.dbline 630
; 	   if (emb_aes1_format == PC_DOLBY_AC3)
	lds R24,_emb_aes1_format
	cpi R24,1
	brne L115
X51:
	.dbline 631
; 	   	  aes_lock1 = DOLBY_AC3;
	ldi R24,2
	sts _aes_lock1,R24
	xjmp L114
L115:
	.dbline 632
; 	   else if (emb_aes1_format == PC_DOLBY_E)
	lds R24,_emb_aes1_format
	cpi R24,2
	brne L117
X52:
	.dbline 633
; 	   	  aes_lock1 = DOLBY_E;
	ldi R24,3
	sts _aes_lock1,R24
	xjmp L114
L117:
	.dbline 635
; 	   else
; 	   	  aes_lock1 = COMPRESSED;
	ldi R24,4
	sts _aes_lock1,R24
	.dbline 636
; 	   }
	xjmp L114
L113:
	.dbline 638
; 	else
; 		aes_lock1 = PCM;
	ldi R24,1
	sts _aes_lock1,R24
L114:
	.dbline 640
; 	
; 	 aes1_chact = AES1_ACTIVE;
	ldi R24,1
	sts _aes1_chact,R24
	.dbline 641
; 	 }
	xjmp L112
L111:
	.dbline 642
;   else{
	.dbline 643
;   	 aes_lock1 = NO;
	clr R2
	sts _aes_lock1,R2
	.dbline 644
; 	 aes1_chact = NO;
	sts _aes1_chact,R2
	.dbline 645
; 	 }
L112:
	.dbline 647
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
	brne L119
X53:
	.dbline 647
	.dbline 648
;   	 if (emb_aes2_compressed){
	lds R2,_emb_aes2_compressed
	tst R2
	breq L121
X54:
	.dbline 648
	.dbline 649
; 	   if (emb_aes2_format == PC_DOLBY_AC3)
	lds R24,_emb_aes2_format
	cpi R24,1
	brne L123
X55:
	.dbline 650
; 	   	  aes_lock2 = DOLBY_AC3;
	ldi R24,2
	sts _aes_lock2,R24
	xjmp L122
L123:
	.dbline 651
; 	   else if (emb_aes1_format == PC_DOLBY_E)
	lds R24,_emb_aes1_format
	cpi R24,2
	brne L125
X56:
	.dbline 652
; 	   	  aes_lock2 = DOLBY_E;
	ldi R24,3
	sts _aes_lock2,R24
	xjmp L122
L125:
	.dbline 654
; 	   else
; 	   	  aes_lock2 = COMPRESSED;
	ldi R24,4
	sts _aes_lock2,R24
	.dbline 655
; 	   }
	xjmp L122
L121:
	.dbline 657
; 	else
; 		aes_lock2 = PCM;
	ldi R24,1
	sts _aes_lock2,R24
L122:
	.dbline 659
; 	
; 	aes2_chact = AES2_ACTIVE;
	ldi R24,2
	sts _aes2_chact,R24
	.dbline 661
; 	 
; 	}
	xjmp L120
L119:
	.dbline 662
;   else{
	.dbline 663
;   	 aes_lock2 = NO;
	clr R2
	sts _aes_lock2,R2
	.dbline 664
; 	 aes2_chact = NO;
	sts _aes2_chact,R2
	.dbline 665
; 	 }
L120:
	.dbline 667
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
	brne L127
X57:
	.dbline 667
	.dbline 668
;   	 if (emb_aes3_compressed){
	lds R2,_emb_aes3_compressed
	tst R2
	breq L129
X58:
	.dbline 668
	.dbline 669
; 	   if (emb_aes3_format == PC_DOLBY_AC3)
	lds R24,_emb_aes3_format
	cpi R24,1
	brne L131
X59:
	.dbline 670
; 	   	  aes_lock3 = DOLBY_AC3;
	ldi R24,2
	sts _aes_lock3,R24
	xjmp L130
L131:
	.dbline 671
; 	   else if (emb_aes3_format == PC_DOLBY_E)
	lds R24,_emb_aes3_format
	cpi R24,2
	brne L133
X60:
	.dbline 672
; 	   	  aes_lock3 = DOLBY_E;
	ldi R24,3
	sts _aes_lock3,R24
	xjmp L130
L133:
	.dbline 674
; 	   else
; 	   	  aes_lock3 = COMPRESSED;
	ldi R24,4
	sts _aes_lock3,R24
	.dbline 675
; 	   }
	xjmp L130
L129:
	.dbline 677
; 	else
; 		aes_lock3 = PCM;
	ldi R24,1
	sts _aes_lock3,R24
L130:
	.dbline 679
; 	
; 	aes3_chact = AES3_ACTIVE;
	ldi R24,4
	sts _aes3_chact,R24
	.dbline 680
; 	}
	xjmp L128
L127:
	.dbline 681
;   else{
	.dbline 682
;   	 aes_lock3 = NO;
	clr R2
	sts _aes_lock3,R2
	.dbline 683
; 	 aes3_chact = NO;
	sts _aes3_chact,R2
	.dbline 684
; 	 }
L128:
	.dbline 686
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
	brne L135
X61:
	.dbline 686
	.dbline 687
;   	 if (emb_aes4_compressed){
	lds R2,_emb_aes4_compressed
	tst R2
	breq L137
X62:
	.dbline 687
	.dbline 688
; 	   if (emb_aes4_format == PC_DOLBY_AC3)
	lds R24,_emb_aes4_format
	cpi R24,1
	brne L139
X63:
	.dbline 689
; 	   	  aes_lock4 = DOLBY_AC3;
	ldi R24,2
	sts _aes_lock4,R24
	xjmp L138
L139:
	.dbline 690
; 	   else if (emb_aes4_format == PC_DOLBY_E)
	lds R24,_emb_aes4_format
	cpi R24,2
	brne L141
X64:
	.dbline 691
; 	   	  aes_lock4 = DOLBY_E;
	ldi R24,3
	sts _aes_lock4,R24
	xjmp L138
L141:
	.dbline 693
; 	   else
; 	   	  aes_lock4 = COMPRESSED;
	ldi R24,4
	sts _aes_lock4,R24
	.dbline 694
; 	   }
	xjmp L138
L137:
	.dbline 696
; 	else
; 		aes_lock4 = PCM;
	ldi R24,1
	sts _aes_lock4,R24
L138:
	.dbline 698
; 	
; 	aes4_chact = AES4_ACTIVE;
	ldi R24,8
	sts _aes4_chact,R24
	.dbline 700
; 		
; 	}
	xjmp L136
L135:
	.dbline 701
;   else{
	.dbline 702
;   	 aes_lock4 = NO;
	clr R2
	sts _aes_lock4,R2
	.dbline 703
; 	 aes4_chact = NO;
	sts _aes4_chact,R2
	.dbline 704
; 	 }
L136:
	.dbline 706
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
	brne L143
X65:
	.dbline 706
	.dbline 707
;   	 if (emb_aes5_compressed){
	lds R2,_emb_aes5_compressed
	tst R2
	breq L145
X66:
	.dbline 707
	.dbline 708
; 	   if (emb_aes5_format == PC_DOLBY_AC3)
	lds R24,_emb_aes5_format
	cpi R24,1
	brne L147
X67:
	.dbline 709
; 	   	  aes_lock5 = DOLBY_AC3;
	ldi R24,2
	sts _aes_lock5,R24
	xjmp L144
L147:
	.dbline 710
; 	   else if (emb_aes5_format == PC_DOLBY_E)
	lds R24,_emb_aes5_format
	cpi R24,2
	brne L149
X68:
	.dbline 711
; 	   	  aes_lock5 = DOLBY_E;
	ldi R24,3
	sts _aes_lock5,R24
	xjmp L144
L149:
	.dbline 713
; 	   else
; 	   	  aes_lock5 = COMPRESSED;
	ldi R24,4
	sts _aes_lock5,R24
	.dbline 714
; 	   }
	xjmp L144
L145:
	.dbline 716
; 	else
; 		aes_lock5 = PCM;
	ldi R24,1
	sts _aes_lock5,R24
	.dbline 717
; 	}
	xjmp L144
L143:
	.dbline 719
;   else
;   	 aes_lock5 = NO;
	clr R2
	sts _aes_lock5,R2
L144:
	.dbline 721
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
	brne L151
X69:
	.dbline 721
	.dbline 722
;   	 if (emb_aes6_compressed){
	lds R2,_emb_aes6_compressed
	tst R2
	breq L153
X70:
	.dbline 722
	.dbline 723
; 	   if (emb_aes6_format == PC_DOLBY_AC3)
	lds R24,_emb_aes6_format
	cpi R24,1
	brne L155
X71:
	.dbline 724
; 	   	  aes_lock6 = DOLBY_AC3;
	ldi R24,2
	sts _aes_lock6,R24
	xjmp L152
L155:
	.dbline 725
; 	   else if (emb_aes6_format == PC_DOLBY_E)
	lds R24,_emb_aes6_format
	cpi R24,2
	brne L157
X72:
	.dbline 726
; 	   	  aes_lock6 = DOLBY_E;
	ldi R24,3
	sts _aes_lock6,R24
	xjmp L152
L157:
	.dbline 728
; 	   else
; 	   	  aes_lock6 = COMPRESSED;
	ldi R24,4
	sts _aes_lock6,R24
	.dbline 729
; 	   }
	xjmp L152
L153:
	.dbline 731
; 	else
; 		aes_lock6 = PCM;
	ldi R24,1
	sts _aes_lock6,R24
	.dbline 732
; 	}
	xjmp L152
L151:
	.dbline 734
;   else
;   	 aes_lock6 = NO;
	clr R2
	sts _aes_lock6,R2
L152:
	.dbline 736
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
	brne L159
X73:
	.dbline 736
	.dbline 737
;     if (emb_aes7_compressed){
	lds R2,_emb_aes7_compressed
	tst R2
	breq L161
X74:
	.dbline 737
	.dbline 738
; 	   if (emb_aes7_format == PC_DOLBY_AC3)
	lds R24,_emb_aes7_format
	cpi R24,1
	brne L163
X75:
	.dbline 739
; 	   	  aes_lock7 = DOLBY_AC3;
	ldi R24,2
	sts _aes_lock7,R24
	xjmp L160
L163:
	.dbline 740
; 	   else if (emb_aes7_format == PC_DOLBY_E)
	lds R24,_emb_aes7_format
	cpi R24,2
	brne L165
X76:
	.dbline 741
; 	   	  aes_lock7 = DOLBY_E;
	ldi R24,3
	sts _aes_lock7,R24
	xjmp L160
L165:
	.dbline 743
; 	   else
; 	   	  aes_lock7 = COMPRESSED;
	ldi R24,4
	sts _aes_lock7,R24
	.dbline 744
; 	   }
	xjmp L160
L161:
	.dbline 746
; 	else
; 		aes_lock7 = PCM;
	ldi R24,1
	sts _aes_lock7,R24
	.dbline 747
; 	}
	xjmp L160
L159:
	.dbline 749
;   else
;   	 aes_lock7 = NO;
	clr R2
	sts _aes_lock7,R2
L160:
	.dbline 751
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
	brne L167
X77:
	.dbline 751
	.dbline 752
;   	if (emb_aes8_compressed){
	lds R2,_emb_aes8_compressed
	tst R2
	breq L169
X78:
	.dbline 752
	.dbline 753
; 	   if (emb_aes8_format == PC_DOLBY_AC3)
	lds R24,_emb_aes8_format
	cpi R24,1
	brne L171
X79:
	.dbline 754
; 	   	  aes_lock8 = DOLBY_AC3;
	ldi R24,2
	sts _aes_lock8,R24
	xjmp L168
L171:
	.dbline 755
; 	   else if (emb_aes8_format == PC_DOLBY_E)
	lds R24,_emb_aes8_format
	cpi R24,2
	brne L173
X80:
	.dbline 756
; 	   	  aes_lock8 = DOLBY_E;
	ldi R24,3
	sts _aes_lock8,R24
	xjmp L168
L173:
	.dbline 758
; 	   else
; 	   	  aes_lock8 = COMPRESSED;
	ldi R24,4
	sts _aes_lock8,R24
	.dbline 759
; 	   }
	xjmp L168
L169:
	.dbline 761
; 	else
; 		aes_lock8 = PCM;
	ldi R24,1
	sts _aes_lock8,R24
	.dbline 762
; 	}
	xjmp L168
L167:
	.dbline 764
;   else
;   	 aes_lock8 = NO;
	clr R2
	sts _aes_lock8,R2
L168:
	.dbline 766
;   
;   }
L54:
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
	.dbline 779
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
	.dbline 780
;  if ((Astatus & BIT0) != 0){  //AES 1 LOCKED
	lds R2,_Astatus
	sbrs R2,0
	rjmp L176
X82:
	.dbline 780
	.dbline 782
;  	//aes1_lock = YES;
; 	if (aes1_compressed){
	lds R2,_aes1_compressed
	tst R2
	breq L178
X83:
	.dbline 782
	.dbline 783
; 	   if (aes1_format == PC_DOLBY_AC3)
	lds R24,_aes1_format
	cpi R24,1
	brne L180
X84:
	.dbline 784
; 	   	  aes1_lock = DOLBY_AC3;
	ldi R24,2
	sts _aes1_lock,R24
	xjmp L177
L180:
	.dbline 785
; 	   else if (aes1_format == PC_DOLBY_E)
	lds R24,_aes1_format
	cpi R24,2
	brne L182
X85:
	.dbline 786
; 	   	  aes1_lock = DOLBY_E;
	ldi R24,3
	sts _aes1_lock,R24
	xjmp L177
L182:
	.dbline 788
; 	   else
; 	   	  aes1_lock = COMPRESSED;
	ldi R24,4
	sts _aes1_lock,R24
	.dbline 789
; 	   }
	xjmp L177
L178:
	.dbline 791
; 	else
; 		aes1_lock = PCM;
	ldi R24,1
	sts _aes1_lock,R24
	.dbline 792
; 	}
	xjmp L177
L176:
	.dbline 794
;  else
;     aes1_lock = NO;
	clr R2
	sts _aes1_lock,R2
L177:
	.dbline 796
;  
;  if ((Astatus & BIT1) != 0){  //AES 2 LOCKED
	lds R2,_Astatus
	sbrs R2,1
	rjmp L184
X86:
	.dbline 796
	.dbline 797
;  	if (aes2_compressed){
	lds R2,_aes2_compressed
	tst R2
	breq L186
X87:
	.dbline 797
	.dbline 798
; 	   if (aes2_format == PC_DOLBY_AC3)
	lds R24,_aes2_format
	cpi R24,1
	brne L188
X88:
	.dbline 799
; 	   	  aes2_lock = DOLBY_AC3;
	ldi R24,2
	sts _aes2_lock,R24
	xjmp L185
L188:
	.dbline 800
; 	   else if (aes2_format == PC_DOLBY_E)
	lds R24,_aes2_format
	cpi R24,2
	brne L190
X89:
	.dbline 801
; 	   	  aes2_lock = DOLBY_E;
	ldi R24,3
	sts _aes2_lock,R24
	xjmp L185
L190:
	.dbline 803
; 	   else
; 	   	  aes2_lock = COMPRESSED;
	ldi R24,4
	sts _aes2_lock,R24
	.dbline 804
; 	   }
	xjmp L185
L186:
	.dbline 806
; 	else
; 		aes2_lock = PCM;
	ldi R24,1
	sts _aes2_lock,R24
	.dbline 807
; 	}
	xjmp L185
L184:
	.dbline 809
;  else
;     aes2_lock = NO;
	clr R2
	sts _aes2_lock,R2
L185:
	.dbline 811
;  
;  if ((Astatus & BIT2) != 0){  //AES 3 LOCKED
	lds R2,_Astatus
	sbrs R2,2
	rjmp L192
X90:
	.dbline 811
	.dbline 812
;  	if (aes3_compressed){
	lds R2,_aes3_compressed
	tst R2
	breq L194
X91:
	.dbline 812
	.dbline 813
; 	   if (aes3_format == PC_DOLBY_AC3)
	lds R24,_aes3_format
	cpi R24,1
	brne L196
X92:
	.dbline 814
; 	   	  aes3_lock = DOLBY_AC3;
	ldi R24,2
	sts _aes3_lock,R24
	xjmp L193
L196:
	.dbline 815
; 	   else if (aes3_format == PC_DOLBY_E)
	lds R24,_aes3_format
	cpi R24,2
	brne L198
X93:
	.dbline 816
; 	   	  aes3_lock = DOLBY_E;
	ldi R24,3
	sts _aes3_lock,R24
	xjmp L193
L198:
	.dbline 818
; 	   else
; 	   	  aes3_lock = COMPRESSED;
	ldi R24,4
	sts _aes3_lock,R24
	.dbline 819
; 	   }
	xjmp L193
L194:
	.dbline 821
; 	else
; 		aes3_lock = PCM;
	ldi R24,1
	sts _aes3_lock,R24
	.dbline 822
; 	}
	xjmp L193
L192:
	.dbline 824
;  else
;     aes3_lock = NO;
	clr R2
	sts _aes3_lock,R2
L193:
	.dbline 826
; 
;  if ((Astatus & BIT3) != 0)  //AES 4 LOCKED
	lds R2,_Astatus
	sbrs R2,3
	rjmp L200
X94:
	.dbline 827
;  	aes4_lock = YES;
	ldi R24,1
	sts _aes4_lock,R24
	xjmp L201
L200:
	.dbline 829
;  else
;     aes4_lock = NO;
	clr R2
	sts _aes4_lock,R2
L201:
	.dbline 831
; 
;  if ((Astatus & BIT4) != 0){  //AES 5 LOCKED
	lds R2,_Astatus
	sbrs R2,4
	rjmp L202
X95:
	.dbline 831
	.dbline 832
;  	if (aes5_compressed){
	lds R2,_aes5_compressed
	tst R2
	breq L204
X96:
	.dbline 832
	.dbline 833
; 	   if (aes5_format == PC_DOLBY_AC3)
	lds R24,_aes5_format
	cpi R24,1
	brne L206
X97:
	.dbline 834
; 	   	  aes5_lock = DOLBY_AC3;
	ldi R24,2
	sts _aes5_lock,R24
	xjmp L203
L206:
	.dbline 835
; 	   else if (aes5_format == PC_DOLBY_E)
	lds R24,_aes5_format
	cpi R24,2
	brne L208
X98:
	.dbline 836
; 	   	  aes5_lock = DOLBY_E;
	ldi R24,3
	sts _aes5_lock,R24
	xjmp L203
L208:
	.dbline 838
; 	   else
; 	   	  aes5_lock = COMPRESSED;
	ldi R24,4
	sts _aes5_lock,R24
	.dbline 839
; 	   }
	xjmp L203
L204:
	.dbline 841
; 	else
; 		aes5_lock = PCM;
	ldi R24,1
	sts _aes5_lock,R24
	.dbline 842
; 	}
	xjmp L203
L202:
	.dbline 844
;  else
;     aes5_lock = NO;
	clr R2
	sts _aes5_lock,R2
L203:
	.dbline 846
; 
;  if ((Astatus & BIT5) != 0){  //AES 6 LOCKED
	lds R2,_Astatus
	sbrs R2,5
	rjmp L210
X99:
	.dbline 846
	.dbline 847
;  	if (aes6_compressed){
	lds R2,_aes6_compressed
	tst R2
	breq L212
X100:
	.dbline 847
	.dbline 848
; 	   if (aes6_format == PC_DOLBY_AC3)
	lds R24,_aes6_format
	cpi R24,1
	brne L214
X101:
	.dbline 849
; 	   	  aes6_lock = DOLBY_AC3;
	ldi R24,2
	sts _aes6_lock,R24
	xjmp L211
L214:
	.dbline 850
; 	   else if (aes6_format == PC_DOLBY_E)
	lds R24,_aes6_format
	cpi R24,2
	brne L216
X102:
	.dbline 851
; 	   	  aes6_lock = DOLBY_E;
	ldi R24,3
	sts _aes6_lock,R24
	xjmp L211
L216:
	.dbline 853
; 	   else
; 	   	  aes6_lock = COMPRESSED;
	ldi R24,4
	sts _aes6_lock,R24
	.dbline 854
; 	   }
	xjmp L211
L212:
	.dbline 856
; 	else
; 		aes6_lock = PCM;
	ldi R24,1
	sts _aes6_lock,R24
	.dbline 857
; 	}
	xjmp L211
L210:
	.dbline 859
;  else
;     aes6_lock = NO;
	clr R2
	sts _aes6_lock,R2
L211:
	.dbline 861
; 
;  if ((Astatus & BIT6) != 0){  //AES 7 LOCKED
	lds R2,_Astatus
	sbrs R2,6
	rjmp L218
X103:
	.dbline 861
	.dbline 862
;  	if (aes7_compressed){
	lds R2,_aes7_compressed
	tst R2
	breq L220
X104:
	.dbline 862
	.dbline 863
; 	   if (aes7_format == PC_DOLBY_AC3)
	lds R24,_aes7_format
	cpi R24,1
	brne L222
X105:
	.dbline 864
; 	   	  aes7_lock = DOLBY_AC3;
	ldi R24,2
	sts _aes7_lock,R24
	xjmp L219
L222:
	.dbline 865
; 	   else if (aes7_format == PC_DOLBY_E)
	lds R24,_aes7_format
	cpi R24,2
	brne L224
X106:
	.dbline 866
; 	   	  aes7_lock = DOLBY_E;
	ldi R24,3
	sts _aes7_lock,R24
	xjmp L219
L224:
	.dbline 868
; 	   else
; 	   	  aes7_lock = COMPRESSED;
	ldi R24,4
	sts _aes7_lock,R24
	.dbline 869
; 	   }
	xjmp L219
L220:
	.dbline 871
; 	else
; 		aes7_lock = PCM;
	ldi R24,1
	sts _aes7_lock,R24
	.dbline 872
; 	}
	xjmp L219
L218:
	.dbline 874
;  else
;     aes7_lock = NO;
	clr R2
	sts _aes7_lock,R2
L219:
	.dbline 876
; 
;  if ((Astatus & BIT7) != 0){  //AES 8 LOCKED
	lds R2,_Astatus
	sbrs R2,7
	rjmp L226
X107:
	.dbline 876
	.dbline 877
;  	if (aes8_compressed){
	lds R2,_aes8_compressed
	tst R2
	breq L228
X108:
	.dbline 877
	.dbline 878
; 	   if (aes8_format == PC_DOLBY_AC3)
	lds R24,_aes8_format
	cpi R24,1
	brne L230
X109:
	.dbline 879
; 	   	  aes8_lock = DOLBY_AC3;
	ldi R24,2
	sts _aes8_lock,R24
	xjmp L227
L230:
	.dbline 880
; 	   else if (aes8_format == PC_DOLBY_E)
	lds R24,_aes8_format
	cpi R24,2
	brne L232
X110:
	.dbline 881
; 	   	  aes8_lock = DOLBY_E;
	ldi R24,3
	sts _aes8_lock,R24
	xjmp L227
L232:
	.dbline 883
; 	   else
; 	   	  aes8_lock = COMPRESSED;
	ldi R24,4
	sts _aes8_lock,R24
	.dbline 884
; 	   }
	xjmp L227
L228:
	.dbline 886
; 	else
; 		aes8_lock = PCM;
	ldi R24,1
	sts _aes8_lock,R24
	.dbline 887
; 	}
	xjmp L227
L226:
	.dbline 889
;  else
;     aes8_lock = NO;
	clr R2
	sts _aes8_lock,R2
L227:
	.dbline -2
L175:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e AUDIO_SYNC_CHECK _AUDIO_SYNC_CHECK fc
;              i -> R20
	.even
_AUDIO_SYNC_CHECK::
	st -y,R20
	.dbline -1
	.dbline 899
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
	.dbline 900
;  unsigned char i = 0;
	clr R20
	.dbline 902
;  
;  if (INVERT_DATA(Audio_sync_flag) == 0){
	lds R16,_Audio_sync_flag
	xcall _INVERT_DATA
	tst R16
	brne L235
X111:
	.dbline 902
	.dbline 903
;  	i = 0;
	.dbline 904
; 	audio_sync_error_checker = 0;
	clr R2
	clr R3
	sts _audio_sync_error_checker+1,R3
	sts _audio_sync_error_checker,R2
	.dbline 905
; 	audio_sync_error_counter_constant = AUDIO_SYNC_ERROR_COUNTER;
	ldi R24,40
	ldi R25,0
	sts _audio_sync_error_counter_constant+1,R25
	sts _audio_sync_error_counter_constant,R24
	.dbline 906
; 	} 	 				 
	xjmp L236
L235:
	.dbline 907
;  else if (audio_sync_error_checker <= audio_sync_error_counter_constant)
	lds R2,_audio_sync_error_counter_constant
	lds R3,_audio_sync_error_counter_constant+1
	lds R4,_audio_sync_error_checker
	lds R5,_audio_sync_error_checker+1
	cp R2,R4
	cpc R3,R5
	brlo L237
X112:
	.dbline 908
;  	audio_sync_error_checker++;
	movw R24,R4
	adiw R24,1
	sts _audio_sync_error_checker+1,R25
	sts _audio_sync_error_checker,R24
	xjmp L238
L237:
	.dbline 909
;  else{
	.dbline 910
;  	i = 1;					 // an error has occurred
	ldi R20,1
	.dbline 911
; 	audio_sync_error_checker = 0;
	clr R2
	clr R3
	sts _audio_sync_error_checker+1,R3
	sts _audio_sync_error_checker,R2
	.dbline 912
; 	audio_sync_error_counter_constant = AUDIO_SYNC_ERROR_COUNTER;
	ldi R24,40
	ldi R25,0
	sts _audio_sync_error_counter_constant+1,R25
	sts _audio_sync_error_counter_constant,R24
	.dbline 913
; 	}
L238:
L236:
	.dbline 916
; 	
; 	
;  return i;
	mov R16,R20
	.dbline -2
L234:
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
	.dbline 924
; }
; /*********************************************************************/
; // data = the current status of the REGISTER that contains the ALIGNMENT DATA
; // returns the 1 if data is correct, 0 if incorrect
; // e.g. ERROR=ALIGNMENT_CHECK();
; 
; unsigned char SD_CLOCK_PHASE_CHECK(void)
; {
	.dbline 925
;  unsigned char i = 0;
	clr R16
	.dbline 926
;  unsigned char temp=1;
	ldi R18,1
	.dbline 928
;  
;  if (((Emb_Astatus & BIT0) != 0) && ((SD_Astatus_clock_phase & BIT0) == 0))
	lds R2,_Emb_Astatus
	lds R3,_Emb_Astatus+1
	sbrs R2,0
	rjmp L240
X113:
	lds R2,_SD_Astatus_clock_phase
	sbrc R2,0
	rjmp L240
X114:
	.dbline 929
;  	temp = 0;
	clr R18
L240:
	.dbline 930
;  if (((Emb_Astatus & BIT1) != 0) && ((SD_Astatus_clock_phase & BIT1) == 0))
	lds R2,_Emb_Astatus
	lds R3,_Emb_Astatus+1
	sbrs R2,1
	rjmp L242
X115:
	lds R2,_SD_Astatus_clock_phase
	sbrc R2,1
	rjmp L242
X116:
	.dbline 931
;  	temp = 0;
	clr R18
L242:
	.dbline 932
;  if (((Emb_Astatus & BIT2) != 0) && ((SD_Astatus_clock_phase & BIT2) == 0))
	lds R2,_Emb_Astatus
	lds R3,_Emb_Astatus+1
	sbrs R2,2
	rjmp L244
X117:
	lds R2,_SD_Astatus_clock_phase
	sbrc R2,2
	rjmp L244
X118:
	.dbline 933
;  	temp = 0;
	clr R18
L244:
	.dbline 934
;  if (((Emb_Astatus & BIT3) != 0) && ((SD_Astatus_clock_phase & BIT3) == 0))
	lds R2,_Emb_Astatus
	lds R3,_Emb_Astatus+1
	sbrs R2,3
	rjmp L246
X119:
	lds R2,_SD_Astatus_clock_phase
	sbrc R2,3
	rjmp L246
X120:
	.dbline 935
;  	temp = 0;
	clr R18
L246:
	.dbline 936
;  if (((Emb_Astatus & BIT4) != 0) && ((SD_Astatus_clock_phase & BIT4) == 0))
	lds R2,_Emb_Astatus
	lds R3,_Emb_Astatus+1
	sbrs R2,4
	rjmp L248
X121:
	lds R2,_SD_Astatus_clock_phase
	sbrc R2,4
	rjmp L248
X122:
	.dbline 937
;  	temp = 0;
	clr R18
L248:
	.dbline 938
;  if (((Emb_Astatus & BIT5) != 0) && ((SD_Astatus_clock_phase & BIT5) == 0))
	lds R2,_Emb_Astatus
	lds R3,_Emb_Astatus+1
	sbrs R2,5
	rjmp L250
X123:
	lds R2,_SD_Astatus_clock_phase
	sbrc R2,5
	rjmp L250
X124:
	.dbline 939
;  	temp = 0;
	clr R18
L250:
	.dbline 940
;  if (((Emb_Astatus & BIT6) != 0) && ((SD_Astatus_clock_phase & BIT6) == 0))
	lds R2,_Emb_Astatus
	lds R3,_Emb_Astatus+1
	sbrs R2,6
	rjmp L252
X125:
	lds R2,_SD_Astatus_clock_phase
	sbrc R2,6
	rjmp L252
X126:
	.dbline 941
;  	temp = 0;
	clr R18
L252:
	.dbline 942
;  if (((Emb_Astatus & BIT7) != 0) && ((SD_Astatus_clock_phase & BIT7) == 0))
	lds R2,_Emb_Astatus
	lds R3,_Emb_Astatus+1
	sbrs R2,7
	rjmp L254
X127:
	lds R2,_SD_Astatus_clock_phase
	sbrc R2,7
	rjmp L254
X128:
	.dbline 943
;  	temp = 0;
	clr R18
L254:
	.dbline 947
;  
;  	
;  
;  if (temp == 1){
	cpi R18,1
	brne L256
X129:
	.dbline 947
	.dbline 948
;  	i = 0;
	clr R16
	.dbline 949
; 	sd_clock_phase_error_checker = 0;
	clr R2
	clr R3
	sts _sd_clock_phase_error_checker+1,R3
	sts _sd_clock_phase_error_checker,R2
	.dbline 950
; 	sd_clock_phase_error_counter_constant = SD_CLOCK_PHASE_ERROR_COUNTER;
	ldi R24,2
	ldi R25,0
	sts _sd_clock_phase_error_counter_constant+1,R25
	sts _sd_clock_phase_error_counter_constant,R24
	.dbline 951
; 	} 	 				 
	xjmp L257
L256:
	.dbline 952
;  else if (sd_clock_phase_error_checker <= sd_clock_phase_error_counter_constant)
	lds R2,_sd_clock_phase_error_counter_constant
	lds R3,_sd_clock_phase_error_counter_constant+1
	lds R4,_sd_clock_phase_error_checker
	lds R5,_sd_clock_phase_error_checker+1
	cp R2,R4
	cpc R3,R5
	brlo L258
X130:
	.dbline 953
;  	sd_clock_phase_error_checker++;
	movw R24,R4
	adiw R24,1
	sts _sd_clock_phase_error_checker+1,R25
	sts _sd_clock_phase_error_checker,R24
	xjmp L259
L258:
	.dbline 954
;  else{
	.dbline 955
;  	i = 1;					 // an error has occurred
	ldi R16,1
	.dbline 956
; 	sd_clock_phase_error_checker = 0;
	clr R2
	clr R3
	sts _sd_clock_phase_error_checker+1,R3
	sts _sd_clock_phase_error_checker,R2
	.dbline 957
; 	sd_clock_phase_error_counter_constant = SD_CLOCK_PHASE_ERROR_COUNTER;
	ldi R24,2
	ldi R25,0
	sts _sd_clock_phase_error_counter_constant+1,R25
	sts _sd_clock_phase_error_counter_constant,R24
	.dbline 958
; 	}
L259:
L257:
	.dbline 961
; 	
; 	
;  return i;
	.dbline -2
L239:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbsym r temp 18 c
	.dbend
	.dbfunc e ALTERA_SORT _ALTERA_SORT fV
;          temp1 -> R16
;           temp -> R16
;              j -> R16
;              i -> R16
	.even
_ALTERA_SORT::
	.dbline -1
	.dbline 1169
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
	.dbline 1170
;  unsigned char i = 0, j = 0, temp = 0, temp1 =0;
	.dbline 1170
	.dbline 1170
	.dbline 1170
	clr R16
	.dbline 1172
; // int shift;
;  number_of_groups = 3;
	ldi R24,3
	sts _number_of_groups,R24
	.dbline 1174
;  
;  if (emb_aes1_cha == AES_AUDIO){
	lds R24,_emb_aes1_cha
	cpi R24,1
	brne L261
X131:
	.dbline 1174
	.dbline 1175
;  	if (aes1_lock > PCM)
	ldi R24,1
	lds R2,_aes1_lock
	cp R24,R2
	brsh L263
X132:
	.dbline 1176
; 	   emb_aes1 = AES_AUDIO;
	sts _emb_aes1,R24
	xjmp L262
L263:
	.dbline 1178
; 	else
; 	   emb_aes1 = SRC_AUDIO;
	ldi R24,2
	sts _emb_aes1,R24
	.dbline 1179
; 	}
	xjmp L262
L261:
	.dbline 1181
;  else
; 	emb_aes1 = emb_aes1_cha;
	lds R2,_emb_aes1_cha
	sts _emb_aes1,R2
L262:
	.dbline 1183
; 
;  if (emb_aes2_cha == AES_AUDIO){
	lds R24,_emb_aes2_cha
	cpi R24,1
	brne L265
X133:
	.dbline 1183
	.dbline 1184
;  	if (aes2_lock > PCM)
	ldi R24,1
	lds R2,_aes2_lock
	cp R24,R2
	brsh L267
X134:
	.dbline 1185
; 	   emb_aes2 = AES_AUDIO;
	sts _emb_aes2,R24
	xjmp L266
L267:
	.dbline 1187
; 	else
; 	   emb_aes2 = SRC_AUDIO;
	ldi R24,2
	sts _emb_aes2,R24
	.dbline 1188
; 	}
	xjmp L266
L265:
	.dbline 1190
; else
; 	emb_aes2 = emb_aes2_cha;
	lds R2,_emb_aes2_cha
	sts _emb_aes2,R2
L266:
	.dbline 1192
; 
;  if (emb_aes3_cha == AES_AUDIO){
	lds R24,_emb_aes3_cha
	cpi R24,1
	brne L269
X135:
	.dbline 1192
	.dbline 1193
;  	if (aes3_lock > PCM)
	ldi R24,1
	lds R2,_aes3_lock
	cp R24,R2
	brsh L271
X136:
	.dbline 1194
; 	   emb_aes3 = AES_AUDIO;
	sts _emb_aes3,R24
	xjmp L270
L271:
	.dbline 1196
; 	else
; 	   emb_aes3 = SRC_AUDIO;
	ldi R24,2
	sts _emb_aes3,R24
	.dbline 1197
; 	}
	xjmp L270
L269:
	.dbline 1199
;  else
; 		emb_aes3 = emb_aes3_cha;
	lds R2,_emb_aes3_cha
	sts _emb_aes3,R2
L270:
	.dbline 1201
; 
;  if (emb_aes4_cha == AES_AUDIO){
	lds R24,_emb_aes4_cha
	cpi R24,1
	brne L273
X137:
	.dbline 1201
	.dbline 1202
;  	if (aes4_lock > PCM)
	ldi R24,1
	lds R2,_aes4_lock
	cp R24,R2
	brsh L275
X138:
	.dbline 1203
; 	   emb_aes4 = AES_AUDIO;
	sts _emb_aes4,R24
	xjmp L274
L275:
	.dbline 1205
; 	else
; 	   emb_aes4 = SRC_AUDIO;
	ldi R24,2
	sts _emb_aes4,R24
	.dbline 1206
; 	}
	xjmp L274
L273:
	.dbline 1208
; else
; 		emb_aes4 = emb_aes4_cha;
	lds R2,_emb_aes4_cha
	sts _emb_aes4,R2
L274:
	.dbline 1210
; 
;  if (emb_aes5_cha == AES_AUDIO){
	lds R24,_emb_aes5_cha
	cpi R24,1
	brne L277
X139:
	.dbline 1210
	.dbline 1211
;  	if (aes5_lock > PCM)
	ldi R24,1
	lds R2,_aes5_lock
	cp R24,R2
	brsh L279
X140:
	.dbline 1212
; 	   emb_aes5 = AES_AUDIO;
	sts _emb_aes5,R24
	xjmp L278
L279:
	.dbline 1214
; 	else
; 	   emb_aes5 = SRC_AUDIO;
	ldi R24,2
	sts _emb_aes5,R24
	.dbline 1215
; 	}
	xjmp L278
L277:
	.dbline 1217
;  else
; 		emb_aes5 = emb_aes5_cha;
	lds R2,_emb_aes5_cha
	sts _emb_aes5,R2
L278:
	.dbline 1219
; 
;  if (emb_aes6_cha == AES_AUDIO){
	lds R24,_emb_aes6_cha
	cpi R24,1
	brne L281
X141:
	.dbline 1219
	.dbline 1220
;  	if (aes6_lock > PCM)
	ldi R24,1
	lds R2,_aes6_lock
	cp R24,R2
	brsh L283
X142:
	.dbline 1221
; 	   emb_aes6 = AES_AUDIO;
	sts _emb_aes6,R24
	xjmp L282
L283:
	.dbline 1223
; 	else
; 	   emb_aes6 = SRC_AUDIO;
	ldi R24,2
	sts _emb_aes6,R24
	.dbline 1224
; 	}
	xjmp L282
L281:
	.dbline 1226
;  else
; 		emb_aes6 = emb_aes6_cha;
	lds R2,_emb_aes6_cha
	sts _emb_aes6,R2
L282:
	.dbline 1228
; 
;  if (emb_aes7_cha == AES_AUDIO){
	lds R24,_emb_aes7_cha
	cpi R24,1
	brne L285
X143:
	.dbline 1228
	.dbline 1229
;  	if (aes7_lock > PCM)
	ldi R24,1
	lds R2,_aes7_lock
	cp R24,R2
	brsh L287
X144:
	.dbline 1230
; 	   emb_aes7 = AES_AUDIO;
	sts _emb_aes7,R24
	xjmp L286
L287:
	.dbline 1232
; 	else
; 	   emb_aes7 = SRC_AUDIO;
	ldi R24,2
	sts _emb_aes7,R24
	.dbline 1233
; 	}
	xjmp L286
L285:
	.dbline 1235
;  else
; 		emb_aes7 = emb_aes7_cha;
	lds R2,_emb_aes7_cha
	sts _emb_aes7,R2
L286:
	.dbline 1237
; 
;  if (emb_aes8_cha == AES_AUDIO){
	lds R24,_emb_aes8_cha
	cpi R24,1
	brne L289
X145:
	.dbline 1237
	.dbline 1238
;  	if (aes8_lock > PCM)
	ldi R24,1
	lds R2,_aes8_lock
	cp R24,R2
	brsh L291
X146:
	.dbline 1239
; 	   emb_aes8 = AES_AUDIO;
	sts _emb_aes8,R24
	xjmp L290
L291:
	.dbline 1241
; 	else
; 	   emb_aes8 = SRC_AUDIO;
	ldi R24,2
	sts _emb_aes8,R24
	.dbline 1242
; 	}
	xjmp L290
L289:
	.dbline 1244
;  else
; 		emb_aes8 = emb_aes8_cha;
	lds R2,_emb_aes8_cha
	sts _emb_aes8,R2
L290:
	.dbline 1249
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
	.dbline 1250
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
	.dbline 1251
;  ALTERA_BUFFER_out[2] = 0;
	clr R2
	sts _ALTERA_BUFFER_out+2,R2
	.dbline 1252
;  ALTERA_BUFFER_out[3] = 0;
	sts _ALTERA_BUFFER_out+3,R2
	.dbline 1255
;  
;  // 32 BITS (REG 2)	  	  	RESERVED
;  ALTERA_BUFFER_out[4] = 0;
	sts _ALTERA_BUFFER_out+4,R2
	.dbline 1256
;  ALTERA_BUFFER_out[5] = 0;
	sts _ALTERA_BUFFER_out+5,R2
	.dbline 1257
;  ALTERA_BUFFER_out[6] = 0;
	sts _ALTERA_BUFFER_out+6,R2
	.dbline 1258
;  ALTERA_BUFFER_out[7] = 0;
	sts _ALTERA_BUFFER_out+7,R2
	.dbline 1261
; 
;  // 32 BITS (REG 3)	  		RESERVED
;  ALTERA_BUFFER_out[8] = 0;
	sts _ALTERA_BUFFER_out+8,R2
	.dbline 1262
;  ALTERA_BUFFER_out[9] = 0;
	sts _ALTERA_BUFFER_out+9,R2
	.dbline 1263
;  ALTERA_BUFFER_out[10] = 0;
	sts _ALTERA_BUFFER_out+10,R2
	.dbline 1264
;  ALTERA_BUFFER_out[11] = 0;
	sts _ALTERA_BUFFER_out+11,R2
	.dbline 1267
;  
;  // 32 BITS (REG 4)	  	  	RESERVED
;  ALTERA_BUFFER_out[12] = number_of_groups;
	lds R2,_number_of_groups
	sts _ALTERA_BUFFER_out+12,R2
	.dbline 1268
;  ALTERA_BUFFER_out[13] = 0;
	clr R2
	sts _ALTERA_BUFFER_out+13,R2
	.dbline 1269
;  ALTERA_BUFFER_out[14] = 0;
	sts _ALTERA_BUFFER_out+14,R2
	.dbline 1270
;  ALTERA_BUFFER_out[15] = ALIGNED_DATA;
	ldi R24,170
	sts _ALTERA_BUFFER_out+15,R24
	.dbline 1272
;  
;  if (ALTERA_BUFFER_in[15] == ALIGNED_DATA){
	lds R24,_ALTERA_BUFFER_in+15
	cpi R24,170
	breq X156
	xjmp L308
X156:
X147:
	.dbline 1272
	.dbline 1273
;  	count = 0;
	sts _count,R2
	.dbline 1274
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
	.dbline 1275
;  	if (smpte != NO_LOCK){
	tst R24
	brne X157
	xjmp L312
X157:
X148:
	.dbline 1275
	.dbline 1276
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
	.dbline 1277
;  	   hd = (ALTERA_BUFFER_in[1] & BIT5) >> 5;
	lds R24,_ALTERA_BUFFER_in+1
	andi R24,32
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	sts _hd,R24
	.dbline 1278
;  	   frame_rate_50 = (ALTERA_BUFFER_in[1] & BIT4) >> 4;
	lds R24,_ALTERA_BUFFER_in+1
	andi R24,16
	swap R24
	andi R24,#0x0F
	sts _frame_rate_50,R24
	.dbline 1279
; 	   frame_rate_60 = (ALTERA_BUFFER_in[1] & BIT3) >> 3;
	lds R24,_ALTERA_BUFFER_in+1
	andi R24,8
	lsr R24
	lsr R24
	lsr R24
	sts _frame_rate_60,R24
	.dbline 1280
; 	   lock1080 = (ALTERA_BUFFER_in[1] & BIT2) >> 2;
	lds R24,_ALTERA_BUFFER_in+1
	andi R24,4
	lsr R24
	lsr R24
	sts _lock1080,R24
	.dbline 1281
; 	   lock720 = (ALTERA_BUFFER_in[1] & BIT1) >> 1;
	lds R24,_ALTERA_BUFFER_in+1
	andi R24,2
	lsr R24
	sts _lock720,R24
	.dbline 1282
; 	   lock525 = (ALTERA_BUFFER_in[1] & BIT0) >> 0;
	lds R24,_ALTERA_BUFFER_in+1
	andi R24,1
	sts _lock525,R24
	.dbline 1283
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
	.dbline 1284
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
	.dbline 1286
; 
;  	   audio_group_detect = (ALTERA_BUFFER_in[10] & (BIT3|BIT2|BIT1|BIT0));
	lds R24,_ALTERA_BUFFER_in+10
	andi R24,15
	sts _audio_group_detect,R24
	.dbline 1287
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
	.dbline 1288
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
	.dbline 1290
; 	   
; 	   Emb_Astatus = ALTERA_BUFFER_in[11];
	lds R2,_ALTERA_BUFFER_in+11
	clr R3
	sts _Emb_Astatus+1,R3
	sts _Emb_Astatus,R2
	.dbline 1291
; 	   Emb_Astatus = Emb_Astatus << 8;
	lds R2,_Emb_Astatus
	lds R3,_Emb_Astatus+1
	mov R3,R2
	clr R2
	sts _Emb_Astatus+1,R3
	sts _Emb_Astatus,R2
	.dbline 1292
; 	   Emb_Astatus = Emb_Astatus | ALTERA_BUFFER_in[12];
	lds R2,_ALTERA_BUFFER_in+12
	clr R3
	lds R4,_Emb_Astatus
	lds R5,_Emb_Astatus+1
	or R4,R2
	or R5,R3
	sts _Emb_Astatus+1,R5
	sts _Emb_Astatus,R4
	.dbline 1294
; 
; 	   SD_Astatus_clock_phase = ALTERA_BUFFER_in[13];
	lds R2,_ALTERA_BUFFER_in+13
	sts _SD_Astatus_clock_phase,R2
	.dbline 1295
; 	   dip_switches = ALTERA_BUFFER_in[14];
	lds R2,_ALTERA_BUFFER_in+14
	sts _dip_switches,R2
	.dbline 1297
; 	   
; 	   aes1_format = ALTERA_BUFFER_in[2] & (BIT2|BIT1|BIT0);
	lds R24,_ALTERA_BUFFER_in+2
	andi R24,7
	sts _aes1_format,R24
	.dbline 1298
; 	   aes1_compressed = (ALTERA_BUFFER_in[2] & BIT3) >> 3;
	lds R24,_ALTERA_BUFFER_in+2
	andi R24,8
	lsr R24
	lsr R24
	lsr R24
	sts _aes1_compressed,R24
	.dbline 1299
; 	   aes2_format = (ALTERA_BUFFER_in[2] & (BIT6|BIT5|BIT4)) >> 4;
	lds R24,_ALTERA_BUFFER_in+2
	andi R24,112
	swap R24
	andi R24,#0x0F
	sts _aes2_format,R24
	.dbline 1300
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
	.dbline 1301
; 	   aes3_format = ALTERA_BUFFER_in[3] & (BIT2|BIT1|BIT0);
	lds R24,_ALTERA_BUFFER_in+3
	andi R24,7
	sts _aes3_format,R24
	.dbline 1302
; 	   aes3_compressed = (ALTERA_BUFFER_in[3] & BIT3) >> 3;
	lds R24,_ALTERA_BUFFER_in+3
	andi R24,8
	lsr R24
	lsr R24
	lsr R24
	sts _aes3_compressed,R24
	.dbline 1303
; 	   aes4_format = (ALTERA_BUFFER_in[3] & (BIT6|BIT5|BIT4)) >> 4;
	lds R24,_ALTERA_BUFFER_in+3
	andi R24,112
	swap R24
	andi R24,#0x0F
	sts _aes4_format,R24
	.dbline 1304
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
	.dbline 1305
; 	   aes5_format = ALTERA_BUFFER_in[4] & (BIT2|BIT1|BIT0);
	lds R24,_ALTERA_BUFFER_in+4
	andi R24,7
	sts _aes5_format,R24
	.dbline 1306
; 	   aes5_compressed = (ALTERA_BUFFER_in[4] & BIT3) >> 3;
	lds R24,_ALTERA_BUFFER_in+4
	andi R24,8
	lsr R24
	lsr R24
	lsr R24
	sts _aes5_compressed,R24
	.dbline 1307
; 	   aes6_format = (ALTERA_BUFFER_in[4] & (BIT6|BIT5|BIT4)) >> 4;
	lds R24,_ALTERA_BUFFER_in+4
	andi R24,112
	swap R24
	andi R24,#0x0F
	sts _aes6_format,R24
	.dbline 1308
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
	.dbline 1309
; 	   aes7_format = ALTERA_BUFFER_in[5] & (BIT2|BIT1|BIT0);
	lds R24,_ALTERA_BUFFER_in+5
	andi R24,7
	sts _aes7_format,R24
	.dbline 1310
; 	   aes7_compressed = (ALTERA_BUFFER_in[5] & BIT3) >> 3;
	lds R24,_ALTERA_BUFFER_in+5
	andi R24,8
	lsr R24
	lsr R24
	lsr R24
	sts _aes7_compressed,R24
	.dbline 1311
; 	   aes8_format = (ALTERA_BUFFER_in[5] & (BIT6|BIT5|BIT4)) >> 4;
	lds R24,_ALTERA_BUFFER_in+5
	andi R24,112
	swap R24
	andi R24,#0x0F
	sts _aes8_format,R24
	.dbline 1312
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
	.dbline 1314
; 	   
; 	   emb_aes1_format = ALTERA_BUFFER_in[6] & (BIT2|BIT1|BIT0);
	lds R24,_ALTERA_BUFFER_in+6
	andi R24,7
	sts _emb_aes1_format,R24
	.dbline 1315
; 	   emb_aes1_compressed = (ALTERA_BUFFER_in[6] & BIT3) >> 3;
	lds R24,_ALTERA_BUFFER_in+6
	andi R24,8
	lsr R24
	lsr R24
	lsr R24
	sts _emb_aes1_compressed,R24
	.dbline 1316
; 	   emb_aes2_format = (ALTERA_BUFFER_in[6] & (BIT6|BIT5|BIT4)) >> 4;
	lds R24,_ALTERA_BUFFER_in+6
	andi R24,112
	swap R24
	andi R24,#0x0F
	sts _emb_aes2_format,R24
	.dbline 1317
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
	.dbline 1318
; 	   emb_aes3_format = ALTERA_BUFFER_in[7] & (BIT2|BIT1|BIT0);
	lds R24,_ALTERA_BUFFER_in+7
	andi R24,7
	sts _emb_aes3_format,R24
	.dbline 1319
; 	   emb_aes3_compressed = (ALTERA_BUFFER_in[7] & BIT3) >> 3;
	lds R24,_ALTERA_BUFFER_in+7
	andi R24,8
	lsr R24
	lsr R24
	lsr R24
	sts _emb_aes3_compressed,R24
	.dbline 1320
; 	   emb_aes4_format = (ALTERA_BUFFER_in[7] & (BIT6|BIT5|BIT4)) >> 4;
	lds R24,_ALTERA_BUFFER_in+7
	andi R24,112
	swap R24
	andi R24,#0x0F
	sts _emb_aes4_format,R24
	.dbline 1321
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
	.dbline 1322
; 	   emb_aes5_format = ALTERA_BUFFER_in[8] & (BIT2|BIT1|BIT0);
	lds R24,_ALTERA_BUFFER_in+8
	andi R24,7
	sts _emb_aes5_format,R24
	.dbline 1323
; 	   emb_aes5_compressed = (ALTERA_BUFFER_in[8] & BIT3) >> 3;
	lds R24,_ALTERA_BUFFER_in+8
	andi R24,8
	lsr R24
	lsr R24
	lsr R24
	sts _emb_aes5_compressed,R24
	.dbline 1324
; 	   emb_aes6_format = (ALTERA_BUFFER_in[8] & (BIT6|BIT5|BIT4)) >> 4;
	lds R24,_ALTERA_BUFFER_in+8
	andi R24,112
	swap R24
	andi R24,#0x0F
	sts _emb_aes6_format,R24
	.dbline 1325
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
	.dbline 1326
; 	   emb_aes7_format = ALTERA_BUFFER_in[9] & (BIT2|BIT1|BIT0);
	lds R24,_ALTERA_BUFFER_in+9
	andi R24,7
	sts _emb_aes7_format,R24
	.dbline 1327
; 	   emb_aes7_compressed = (ALTERA_BUFFER_in[9] & BIT3) >> 3;
	lds R24,_ALTERA_BUFFER_in+9
	andi R24,8
	lsr R24
	lsr R24
	lsr R24
	sts _emb_aes7_compressed,R24
	.dbline 1328
; 	   emb_aes8_format = (ALTERA_BUFFER_in[9] & (BIT6|BIT5|BIT4)) >> 4;
	lds R24,_ALTERA_BUFFER_in+9
	andi R24,112
	swap R24
	andi R24,#0x0F
	sts _emb_aes8_format,R24
	.dbline 1329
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
	.dbline 1363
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
; 	   
; #endif	
; //#ifndef  DEBUG
; //		 SD_RESET_INACTIVE;
; //#endif		
; 	   if ((sd_audio_stable) && (group1_mux_detect == 0)){
	lds R2,_sd_audio_stable
	tst R2
	breq L360
X149:
	lds R2,_group1_mux_detect
	tst R2
	brne L360
X150:
	.dbline 1363
	.dbline 1364
;      	  if ((reset_enable == NO) && (sdi_format == SD_FORMAT))
	lds R2,_reset_enable
	tst R2
	brne L362
X151:
	lds R24,_sdi_format
	cpi R24,1
	brne L362
X152:
	.dbline 1365
; 	   	  	 reset_enable = YES;
	ldi R24,1
	sts _reset_enable,R24
L362:
	.dbline 1366
; 	   	  }
L360:
	.dbline 1373
; 	   
; /*	   if ((sd_audio_stable) && (hd_group1_mux_detect == 0)){
;      	  if ((reset_enable == NO) && (sdi_format == HD_FORMAT))
; 	   	  	 reset_enable = YES;
; 	   	  }
; */	
; 	   if (sdi_change){
	lds R2,_sdi_change
	tst R2
	brne X158
	xjmp L309
X158:
X153:
	.dbline 1373
	.dbline 1374
; 	   	  if (reset_enable == NO)
	lds R2,_reset_enable
	tst R2
	brne L366
X154:
	.dbline 1375
; 	   	  	 reset_enable = YES;
	ldi R24,1
	sts _reset_enable,R24
L366:
	.dbline 1376
; 	   	  sdi_change = NO;
	clr R2
	sts _sdi_change,R2
	.dbline 1377
; 		  }
	.dbline 1379
;  
; 	   }
	xjmp L309
L312:
	.dbline 1380
; 	else{
	.dbline 1386
; #ifdef GPI_ENABLED
;    	   gpi = (ALTERA_BUFFER_in[28] & (BIT1|BIT0));
; #endif
; 	   
; //	   dolby_card_active = 0;
; 	   sd = 0;
	clr R2
	sts _sd,R2
	.dbline 1387
;  	   hd = 0;
	sts _hd,R2
	.dbline 1388
;  	   frame_rate_50 = 0;
	sts _frame_rate_50,R2
	.dbline 1389
; 	   frame_rate_60 = 0;
	sts _frame_rate_60,R2
	.dbline 1390
; 	   lock1080 = 0;
	sts _lock1080,R2
	.dbline 1391
; 	   lock720 = 0;
	sts _lock720,R2
	.dbline 1392
; 	   lock525 = 0;
	sts _lock525,R2
	.dbline 1393
; 	   lock625 = 0;
	sts _lock625,R2
	.dbline 1394
; 	   lock60_5994 = 0;
	sts _lock60_5994,R2
	.dbline 1395
; 	   vanc_detected = 0;
	sts _vanc_detected,R2
	.dbline 1396
; 	   line_number_MSB = 0;
	sts _line_number_MSB,R2
	.dbline 1397
; 	   line_number_LSB = 0;
	sts _line_number_LSB,R2
	.dbline 1398
; 	   audio_group_detect = 0;
	sts _audio_group_detect,R2
	.dbline 1399
; 	   aes1_format = 0;
	sts _aes1_format,R2
	.dbline 1400
; 	   aes2_format = 0;
	sts _aes2_format,R2
	.dbline 1401
; 	   aes1_compressed = 0;
	sts _aes1_compressed,R2
	.dbline 1402
; 	   aes2_compressed = 0;
	sts _aes2_compressed,R2
	.dbline 1403
; 	   aes3_format = 0;
	sts _aes3_format,R2
	.dbline 1404
; 	   aes4_format = 0;
	sts _aes4_format,R2
	.dbline 1405
; 	   aes3_compressed = 0;
	sts _aes3_compressed,R2
	.dbline 1406
; 	   aes4_compressed = 0;
	sts _aes4_compressed,R2
	.dbline 1407
; 	   aes5_format = 0;
	sts _aes5_format,R2
	.dbline 1408
; 	   aes6_format = 0;
	sts _aes6_format,R2
	.dbline 1409
; 	   aes5_compressed = 0;
	sts _aes5_compressed,R2
	.dbline 1410
; 	   aes6_compressed = 0;
	sts _aes6_compressed,R2
	.dbline 1411
; 	   aes7_format = 0;
	sts _aes7_format,R2
	.dbline 1412
; 	   aes8_format = 0;
	sts _aes8_format,R2
	.dbline 1413
; 	   aes7_compressed = 0;
	sts _aes7_compressed,R2
	.dbline 1414
; 	   aes8_compressed = 0;
	sts _aes8_compressed,R2
	.dbline 1415
; 	   Audio_sync_flag = 0;
	sts _Audio_sync_flag,R2
	.dbline 1416
;  	   SD_Astatus_clock_phase = 0; 
	sts _SD_Astatus_clock_phase,R2
	.dbline 1417
; 	   Emb_Astatus = 0;
	clr R3
	sts _Emb_Astatus+1,R3
	sts _Emb_Astatus,R2
	.dbline 1423
; 	   //psmpte = NO_LOCK;
; #ifdef DEBUG
; 	   SD_RESET_ACTIVE;	  //while no sdi input keep sd in reset
; #endif
; #ifndef DEBUG
; 	   SD_RESET_INACTIVE;	  //while no sdi input keep sd in reset
	sbi 0x11,3
	.dbline 1426
; #endif
; 	   
; 	   sd_audio_stable_counter = SD_AUDIO_STABLE_COUNTER_CONSTANT;
	ldi R24,35
	sts _sd_audio_stable_counter,R24
	.dbline 1427
; 	   sd_audio_stable = NO;
	sts _sd_audio_stable,R2
	.dbline 1429
; 	   
; 	   emb_aes1_format = 0;
	sts _emb_aes1_format,R2
	.dbline 1430
; 	   emb_aes1_compressed = 0;
	sts _emb_aes1_compressed,R2
	.dbline 1431
; 	   emb_aes2_format = 0;
	sts _emb_aes2_format,R2
	.dbline 1432
; 	   emb_aes2_compressed = 0;
	sts _emb_aes2_compressed,R2
	.dbline 1433
; 	   emb_aes3_format = 0;
	sts _emb_aes3_format,R2
	.dbline 1434
; 	   emb_aes3_compressed = 0;
	sts _emb_aes3_compressed,R2
	.dbline 1435
; 	   emb_aes4_format = 0;
	sts _emb_aes4_format,R2
	.dbline 1436
; 	   emb_aes4_compressed = 0;
	sts _emb_aes4_compressed,R2
	.dbline 1437
; 	   emb_aes5_format = 0;
	sts _emb_aes5_format,R2
	.dbline 1438
; 	   emb_aes5_compressed = 0;
	sts _emb_aes5_compressed,R2
	.dbline 1439
; 	   emb_aes6_format = 0;
	sts _emb_aes6_format,R2
	.dbline 1440
; 	   emb_aes6_compressed = 0;
	sts _emb_aes6_compressed,R2
	.dbline 1441
; 	   emb_aes7_format = 0;
	sts _emb_aes7_format,R2
	.dbline 1442
; 	   emb_aes7_compressed = 0;
	sts _emb_aes7_compressed,R2
	.dbline 1443
; 	   emb_aes8_format = 0;
	sts _emb_aes8_format,R2
	.dbline 1444
; 	   emb_aes8_compressed = 0;
	sts _emb_aes8_compressed,R2
	.dbline 1446
; 	  
; 	   }
	.dbline 1447
; 	}
	xjmp L309
L308:
	.dbline 1448
;   else{
	.dbline 1449
;   	 if (count >= COUNT_MAX)
	lds R24,_count
	cpi R24,200
	brlo L368
X155:
	.dbline 1450
; 		CLI();
	cli
	xjmp L369
L368:
	.dbline 1452
; 	 else
; 		count++;
	lds R24,_count
	subi R24,255    ; addi 1
	sts _count,R24
L369:
	.dbline 1453
; 	 }
L309:
	.dbline -2
L260:
	.dbline 0 ; func end
	ret
	.dbsym r temp1 16 c
	.dbsym r temp 16 c
	.dbsym r j 16 c
	.dbsym r i 16 c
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
	.dbline 1462
; 		 	
; 	 
; }
; 
; /****************************************************/
; // MAIN
; /****************************************************/
; void main()
; {
	.dbline 1463
;  long ad_result_sum = 0;
	ldi R20,0
	ldi R21,0
	ldi R22,0
	ldi R23,0
	std y+0,R20
	std y+1,R21
	std y+2,R22
	std y+3,R23
	.dbline 1464
;  int samples=0, ad_result_high = 0, ad_result_low = 1023;
	clr R10
	clr R11
	.dbline 1464
	clr R12
	clr R13
	.dbline 1464
	ldi R24,1023
	ldi R25,3
	movw R14,R24
	.dbline 1466
;  
;  initialization();
	xcall _initialization
	.dbline 1467
;  DATA_INITIALIZATION();
	xcall _DATA_INITIALIZATION
	.dbline 1469
;  
;  CAN_RX;
	sbi 0xb,7
	.dbline 1471
;  
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 1472
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 1473
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 1474
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 1475
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 1476
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	xjmp L372
L371:
	.dbline 1505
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
	.dbline 1506
;   	   WDR();
	wdr
	.dbline 1507
; 	   AD_CONVERTER_SETUP();
	xcall _AD_CONVERTER_SETUP
	.dbline 1508
; 	   if (ad_flag == WAIT){
	lds R2,_ad_flag
	tst R2
	brne L374
X159:
	.dbline 1508
	.dbline 1509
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
	.dbline 1510
; 	   	  samples++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 1511
; 	   	  if (ad_result > ad_result_high)
	cp R12,R2
	cpc R13,R3
	brsh L376
X160:
	.dbline 1512
; 	   	  	 ad_result_high = ad_result;
	movw R12,R2
L376:
	.dbline 1513
; 	   	  if (ad_result < ad_result_low)
	lds R2,_ad_result
	lds R3,_ad_result+1
	cp R2,R14
	cpc R3,R15
	brsh L378
X161:
	.dbline 1514
; 	   	  	 ad_result_low = ad_result;
	movw R14,R2
L378:
	.dbline 1515
; 		  }
L374:
	.dbline 1516
; 	   }
L372:
	.dbline 1505
	ldi R24,99
	ldi R25,0
	cp R24,R10
	cpc R25,R11
	brge L371
X162:
	.dbline 1518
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
	.dbline 1519
;    slot_address = ADDRESS_TABLE(ad_result);
	xcall _ADDRESS_TABLE
	sts _slot_address,R16
	.dbline 1521
;    
;    wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 1522
;    wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 1523
;    wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 1524
;    wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 1525
;    wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 1526
;    wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 1528
;    
;    samples = 0;
	clr R10
	clr R11
	.dbline 1529
;    ad_result_sum = 0;
	ldi R20,0
	ldi R21,0
	ldi R22,0
	ldi R23,0
	std y+0,R20
	std y+1,R21
	std y+2,R22
	std y+3,R23
	xjmp L381
L380:
	.dbline 1531
;    
;    while (samples <= (COUNTER_CONSTANT-1)){
	.dbline 1532
;   	   WDR();
	wdr
	.dbline 1533
; 	   AD_CONVERTER_SETUP();
	xcall _AD_CONVERTER_SETUP
	.dbline 1534
; 	   if (ad_flag == WAIT){
	lds R2,_ad_flag
	tst R2
	brne L383
X163:
	.dbline 1534
	.dbline 1535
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
	.dbline 1536
; 	   	  samples++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 1537
; 	   	  if (ad_result > ad_result_high)
	cp R12,R2
	cpc R13,R3
	brsh L385
X164:
	.dbline 1538
; 	   	  	 ad_result_high = ad_result;
	movw R12,R2
L385:
	.dbline 1539
; 	   	  if (ad_result < ad_result_low)
	lds R2,_ad_result
	lds R3,_ad_result+1
	cp R2,R14
	cpc R3,R15
	brsh L387
X165:
	.dbline 1540
; 	   	  	 ad_result_low = ad_result;
	movw R14,R2
L387:
	.dbline 1541
; 		  }
L383:
	.dbline 1542
; 	   }
L381:
	.dbline 1531
	ldi R24,99
	ldi R25,0
	cp R24,R10
	cpc R25,R11
	brge L380
X166:
	.dbline 1544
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
	.dbline 1545
;    slot_address = ADDRESS_TABLE(ad_result);
	xcall _ADDRESS_TABLE
	sts _slot_address,R16
	.dbline 1547
;    
;    wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 1548
;    wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 1549
;    wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 1550
;    wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 1551
;    wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 1552
;    wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 1554
;  
;    ALTERA_RESET(1000);
	ldi R16,1000
	ldi R17,3
	xcall _ALTERA_RESET
	.dbline 1555
;    init_CS8416();
	xcall _init_CS8416
	.dbline 1556
;    ALTERA_SORT();
	xcall _ALTERA_SORT
	.dbline 1557
;    WDR();
	wdr
	.dbline 1559
; 	
;    ALTERA_read_write();
	xcall _ALTERA_read_write
	xjmp L390
L389:
	.dbline 1564
; 
; 
; //#ifdef DEBUG
;   
;    while (ALTERA_BUFFER_in[15] != ALIGNED_DATA){
	.dbline 1565
;    		 if (count >= COUNT_MAX)
	lds R24,_count
	cpi R24,200
	brlo L393
X167:
	.dbline 1566
; 		 	CLI();
	cli
	xjmp L394
L393:
	.dbline 1567
; 		 else{
	.dbline 1568
; 		 	count++;
	lds R24,_count
	subi R24,255    ; addi 1
	sts _count,R24
	.dbline 1570
; 		 	//WDR();
;    		 	wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 1571
;    			wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 1572
;    			wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 1573
;    			wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 1574
;    			wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 1575
;    			wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 1576
;  			ALTERA_SORT();
	xcall _ALTERA_SORT
	.dbline 1577
; 		 	ALTERA_read_write();
	xcall _ALTERA_read_write
	.dbline 1578
; 			}
L394:
	.dbline 1579
; 		 }
L390:
	.dbline 1564
	lds R24,_ALTERA_BUFFER_in+15
	cpi R24,170
	brne L389
X168:
	.dbline 1580
;    count = 0;
	clr R2
	sts _count,R2
	.dbline 1583
; //#endif
;    
;    WDR();
	wdr
	.dbline 1586
;    
;    //slot_address = 10;
;    mod_address = moduleAddress(slot_address);
	lds R24,_slot_address
	subi R24,240    ; addi 16
	sts _mod_address,R24
	.dbline 1587
;    DATA_SETUP();
	xcall _DATA_SETUP
	.dbline 1588
;    CANinit();
	xcall _CANinit
	.dbline 1590
;    
;    CAN_TX;
	cbi 0xb,7
	xjmp L396
L395:
	.dbline 1592
;    
;  while(1){
	.dbline 1594
; 
;     wait(300);
	ldi R16,300
	ldi R17,1
	xcall _wait
	.dbline 1596
; 	
; 	WDR();
	wdr
	.dbline 1598
; 	
; 	Astatus = CS8416_READ_LOCK_ALL();
	xcall _CS8416_READ_LOCK_ALL
	mov R10,R16
	sts _Astatus,R10
	.dbline 1599
; 	Astatus = INVERT_DATA(Astatus);
	xcall _INVERT_DATA
	mov R10,R16
	sts _Astatus,R10
	.dbline 1605
; 	
; //	Emb_Astatus = ALTERA_BUFFER_in[34];
; //	Emb_Astatus = Emb_Astatus << 8;
; //	Emb_Astatus = Emb_Astatus | ALTERA_BUFFER_in[35];
; 	
; 	WDR();
	wdr
	.dbline 1607
; 	
; 	ALTERA_read_write();
	xcall _ALTERA_read_write
	.dbline 1609
; 	
; 	WDR();
	wdr
	.dbline 1612
; 	
; //	READ_GS1559_STATUS();
; 	PROCESS_SDI_LOCK_STATUS();
	xcall _PROCESS_SDI_LOCK_STATUS
	.dbline 1616
; 	
; //	lock31 = (ALTERA_BUFFER_in[0] & BIT5) >> 5;
; 	
; 	WDR();
	wdr
	.dbline 1618
; 	
; 	PROCESS_AUDIO_INFORMATION();
	xcall _PROCESS_AUDIO_INFORMATION
	.dbline 1619
; 	REFRESH_LEDS();							       // refresh the front panel leds
	xcall _REFRESH_LEDS
	.dbline 1621
; 	
; 	WDR();
	wdr
	.dbline 1623
; 	
; 	CAN_FUNCTIONS();
	xcall _CAN_FUNCTIONS
	.dbline 1625
; 	
; 	WDR();
	wdr
	.dbline 1626
; 	ALTERA_SORT();
	xcall _ALTERA_SORT
	.dbline 1631
; 	
; 	//if (save_settings){
; 	//   save_settings = NO;
; 	//   }
; 	}
L396:
	.dbline 1592
	xjmp L395
X169:
	.dbline -2
L370:
	.dbline 0 ; func end
	adiw R28,4
	ret
	.dbsym r ad_result_low 14 I
	.dbsym r ad_result_high 12 I
	.dbsym l ad_result_sum 0 L
	.dbsym r samples 10 I
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6204\Software\atmel\v100w\v100w.c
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
