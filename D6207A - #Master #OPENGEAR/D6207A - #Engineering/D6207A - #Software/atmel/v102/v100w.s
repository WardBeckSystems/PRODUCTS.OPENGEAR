	.module v100w.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\D62XX\D6207\D6207A\Software\atmel\v102\v100w.c
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\D62XX\D6207\D6207A\Software\atmel\v102\v100w.c
_no_lock_counter::
	.blkb 2
	.area idata
	.word 600
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\D62XX\D6207\D6207A\Software\atmel\v102\v100w.c
	.dbsym e no_lock_counter _no_lock_counter i
_audio_leds_on::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\D62XX\D6207\D6207A\Software\atmel\v102\v100w.c
	.dbsym e audio_leds_on _audio_leds_on c
_metadata_counter::
	.blkb 2
	.area idata
	.word 300
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\D62XX\D6207\D6207A\Software\atmel\v102\v100w.c
	.dbsym e metadata_counter _metadata_counter i
_format_alternate::
	.blkb 1
	.area idata
	.byte 2
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\D62XX\D6207\D6207A\Software\atmel\v102\v100w.c
	.dbsym e format_alternate _format_alternate c
_mod_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\D62XX\D6207\D6207A\Software\atmel\v102\v100w.c
	.dbsym e mod_address _mod_address c
_slot_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\D62XX\D6207\D6207A\Software\atmel\v102\v100w.c
	.dbsym e slot_address _slot_address c
_pslot_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\D62XX\D6207\D6207A\Software\atmel\v102\v100w.c
	.dbsym e pslot_address _pslot_address c
_default_option::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\D62XX\D6207\D6207A\Software\atmel\v102\v100w.c
	.dbsym e default_option _default_option c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\D62XX\D6207\D6207A\Software\atmel\v102\v100w.c
	.dbfunc e wait _wait fV
;           time -> R16,R17
	.even
_wait::
	.dbline -1
	.dbline 79
; //ICC-AVR V7 
; // Target : AT90CAN128 VIA ATMEGA128 WIZARD
; // Crystal: 8.0000Mhz
; // PRODUCT: OPEN GEAR (D6027A)
; // DATE: JANUARY 29, 2008
; // VERSION: PROTOTYPE
; 
; //#include <iom128v.h>
; #include <ioCAN128v.h>
; #include <macros.h>
; #include <eeprom.h>		//The EEPROM read and write functions
; #include "common.h"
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
; //#define LOCK_COUNTER 	25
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
; unsigned char dip_switches;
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
	.dbline 80
; 	while(time){
	.dbline 81
; 		WDR();
	wdr
	.dbline 82
; 		time--;
	subi R16,1
	sbci R17,0
	.dbline 83
; 		}
L5:
	.dbline 80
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
	.dbline 88
; 			  
; }	 
; /*********************************************************************/
; void port_init(void)
; {
	.dbline 89
;  PORTA = 0xBF;		//Altera 0 through 7
	ldi R24,191
	out 0x2,R24
	.dbline 90
;  DDRA  = 0x87;
	ldi R24,135
	out 0x1,R24
	.dbline 92
;  
;  PORTB = 0xFF; 		
	ldi R24,255
	out 0x5,R24
	.dbline 93
;  DDRB  = 0xFF;
	out 0x4,R24
	.dbline 95
;  
;  PORTC = 0xFF;		//Altera 8 through 15
	out 0x8,R24
	.dbline 96
;  DDRC  = 0xFF;
	out 0x7,R24
	.dbline 98
;  
;  PORTD = 0x7F;
	ldi R24,127
	out 0xb,R24
	.dbline 99
;  DDRD  = 0x7E;
	ldi R24,126
	out 0xa,R24
	.dbline 101
; 
;  PORTE = 0xFF;
	ldi R24,255
	out 0xe,R24
	.dbline 102
;  DDRE  = 0x00;		//bit 1 tx output
	clr R2
	out 0xd,R2
	.dbline 104
; 
;  PORTF = 0x08;
	ldi R24,8
	out 0x11,R24
	.dbline 105
;  DDRF  = 0x00;
	out 0x10,R2
	.dbline 107
; 
;  PORTG = 0x10;
	ldi R24,16
	out 0x14,R24
	.dbline 108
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
	.dbline 114
; }
; /***********************************************************/
; //Watchdog initialize
; // prescale: 16K 
; void watchdog_init(void)
; {
	.dbline 115
;  WDR(); //this prevents a timout on enabling
	wdr
	.dbline 116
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
	.dbline 121
; }
; /************************************************************/
; //call this routine to initialize all peripherals
; void initialization(void)
; {
	.dbline 123
;  //stop errant interrupts until set up
;  CLI(); //disable all interrupts
	cli
	.dbline 125
;  //XDIV  = 0x00; //xtal divider
;  XMCRA = 0x00; //external memory
	clr R2
	sts 116,R2
	.dbline 126
;  port_init();
	xcall _port_init
	.dbline 127
;  watchdog_init();
	xcall _watchdog_init
	.dbline 128
;  adc_init();
	xcall _adc_init
	.dbline 130
;  
;  MCUCR = 0x00;
	clr R2
	out 0x35,R2
	.dbline 131
;  EICRA = 0x00; //extended ext ints
	sts 105,R2
	.dbline 132
;  EICRB = 0x00; //extended ext ints
	sts 106,R2
	.dbline 133
;  EIMSK = 0x00;
	out 0x1d,R2
	.dbline 135
;  
;  TIMSK0 = 0x00;  //the TIMSK and ETIMSK in M128 equivalents
	sts 110,R2
	.dbline 136
;  TIMSK1 = 0x00; //timer interrupt sources
	sts 111,R2
	.dbline 137
;  TIMSK2 = 0x00; //timer interrupt sources
	sts 112,R2
	.dbline 138
;  TIMSK3 = 0x00; //timer interrupt sources
	sts 113,R2
	.dbline 140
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
	.dbline 161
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
	.dbline 162
;  AES1_LED_OFF;
	cbi 0x5,0
	.dbline 163
;  AES2_LED_OFF;
	cbi 0x5,3
	.dbline 164
;  DOLBY1_LED_OFF;
	cbi 0x5,1
	.dbline 165
;  DOLBY2_LED_OFF;
	cbi 0x5,4
	.dbline 166
;  ERROR2_LED_ON;
	sbi 0x5,5
	.dbline 167
;  COM_ACTIVITY_LED_OFF;
	cbi 0x5,6
	.dbline 168
;  ERROR_LED_ON;
	sbi 0x5,2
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
	.dbline 174
; }
; /*****************************************************/
; // USEFUL SUBROUTINES
; /*****************************************************/
; unsigned char INVERT_DATA(unsigned char data)
; {
	.dbline 177
;  unsigned char i;
;  
;  i = data ^ 0xFF;				   //invert data
	ldi R24,255
	ldi R25,0
	mov R10,R16
	clr R11
	eor R10,R24
	eor R11,R25
	.dbline 179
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
	.dbline 183
; }  
; /*****************************************************************/
; unsigned char MIRROR(unsigned char data)
; {
	.dbline 186
;  unsigned char data1;
;  
;  if ((data & BIT0) == 0)	  // moving bit 0
	sbrc R16,0
	rjmp L13
X1:
	.dbline 187
;  	data1 &= ~BIT7;
	andi R20,127
	xjmp L14
L13:
	.dbline 189
;  else
;  	data1 |= BIT7;
	ori R20,128
L14:
	.dbline 191
; 
;  if ((data & BIT1) == 0)	  // moving bit 1
	sbrc R16,1
	rjmp L15
X2:
	.dbline 192
;  	data1 &= ~BIT6;
	andi R20,191
	xjmp L16
L15:
	.dbline 194
;  else
;  	data1 |= BIT6;
	ori R20,64
L16:
	.dbline 196
; 	
;  if ((data & BIT2) == 0)	  // moving bit 2
	sbrc R16,2
	rjmp L17
X3:
	.dbline 197
;  	data1 &= ~BIT5;
	andi R20,223
	xjmp L18
L17:
	.dbline 199
;  else
;  	data1 |= BIT5;
	ori R20,32
L18:
	.dbline 201
; 	
;  if ((data & BIT3) == 0)	  // moving bit 3
	sbrc R16,3
	rjmp L19
X4:
	.dbline 202
;  	data1 &= ~BIT4;
	andi R20,239
	xjmp L20
L19:
	.dbline 204
;  else
;  	data1 |= BIT4;
	ori R20,16
L20:
	.dbline 206
; 
;  if ((data & BIT4) == 0)	  // moving bit 4
	sbrc R16,4
	rjmp L21
X5:
	.dbline 207
;  	data1 &= ~BIT3;
	andi R20,247
	xjmp L22
L21:
	.dbline 209
;  else
;  	data1 |= BIT3;
	ori R20,8
L22:
	.dbline 211
; 	
;  if ((data & BIT5) == 0)	  // moving bit 5
	sbrc R16,5
	rjmp L23
X6:
	.dbline 212
;  	data1 &= ~BIT2;
	andi R20,251
	xjmp L24
L23:
	.dbline 214
;  else
;  	data1 |= BIT2;
	ori R20,4
L24:
	.dbline 216
; 
; if ((data & BIT6) == 0)	  	  // moving bit 6
	sbrc R16,6
	rjmp L25
X7:
	.dbline 217
;  	data1 &= ~BIT1;
	andi R20,253
	xjmp L26
L25:
	.dbline 219
;  else
;  	data1 |= BIT1;
	ori R20,2
L26:
	.dbline 221
; 
;  if ((data & BIT7) == 0)	  // moving bit 7
	sbrc R16,7
	rjmp L27
X8:
	.dbline 222
;  	data1 &= ~BIT0;
	andi R20,254
	xjmp L28
L27:
	.dbline 224
;  else
;  	data1 |= BIT0;
	ori R20,1
L28:
	.dbline 226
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
;        no1_set -> R16
	.even
_REFRESH_LEDS::
	.dbline -1
	.dbline 230
; }
; /**************************************************************/
; void REFRESH_LEDS(void)
; {
	.dbline 231
;   unsigned char no1_set = NO;
	clr R16
	.dbline 233
;  
;  DD_located = NO;
	clr R2
	sts _DD_located,R2
	.dbline 234
;  E_located = NO;
	sts _E_located,R2
	.dbline 237
;  // if both Dolby AC3 and Dolby E are present than alternate leds to reflect where
;  // the compressed audio is located.
;  if ((aes1_led == DOLBY_AC3) || (aes2_led == DOLBY_AC3))
	lds R24,_aes1_led
	cpi R24,2
	breq L32
X9:
	lds R24,_aes2_led
	cpi R24,2
	brne L30
X10:
L32:
	.dbline 239
;  	//DD_LED_ON;
; 	DD_located = YES;
	ldi R24,1
	sts _DD_located,R24
	xjmp L31
L30:
	.dbline 242
;  else
; // 	DD_LED_OFF;
; 	NOP();
	nop
L31:
	.dbline 245
; 	
; 
;  if ((aes1_led == DOLBY_E) || (aes2_led == DOLBY_E))
	lds R24,_aes1_led
	cpi R24,3
	breq L35
X11:
	lds R24,_aes2_led
	cpi R24,3
	brne L33
X12:
L35:
	.dbline 247
;  	//E_LED_ON;
; 	E_located = YES;
	ldi R24,1
	sts _E_located,R24
	xjmp L34
L33:
	.dbline 250
;  else
; // 	E_LED_OFF;
; 	NOP();
	nop
L34:
	.dbline 254
; 	
; 
;  // PROCESS AES 1 LED
;  if (AUDIO1 != NO){
	lds R2,_AUDIO1
	tst R2
	brne X39
	xjmp L36
X39:
X13:
	.dbline 254
	.dbline 255
;   if (aes1_led != PCM){
	lds R2,_aes1_led
	tst R2
	brne X40
	xjmp L38
X40:
X14:
	.dbline 255
	.dbline 256
;  	if ((E_located == NO) && (DD_located == NO)){
	lds R2,_E_located
	tst R2
	brne L40
X15:
	lds R2,_DD_located
	tst R2
	brne L40
X16:
	.dbline 256
	.dbline 257
; 	   AES1_LED_ON;
	sbi 0x5,0
	.dbline 258
; 	   DOLBY1_LED_OFF;
	cbi 0x5,1
	.dbline 259
; 	   aes1_lock = LOCK;
	ldi R24,1
	sts _aes1_lock,R24
	.dbline 260
; 	   if (Dolby_card_installed == YES)
	lds R24,_Dolby_card_installed
	cpi R24,1
	brne L42
X17:
	.dbline 261
; 	   	  ERROR_LED_OFF;
	cbi 0x5,2
	xjmp L37
L42:
	.dbline 263
; 	   else
; 	   	   ERROR_LED_ON;
	sbi 0x5,2
	.dbline 264
; 	   }
	xjmp L37
L40:
	.dbline 265
; 	else if (aes1_led == DOLBY_AC3){
	lds R24,_aes1_led
	cpi R24,2
	brne L44
X18:
	.dbline 265
	.dbline 266
; 	   	  AES1_LED_ON;
	sbi 0x5,0
	.dbline 267
; 		  aes1_lock = DOLBY_AC3;
	ldi R24,2
	sts _aes1_lock,R24
	.dbline 268
; 		  if (Dolby_card_installed == YES)
	lds R24,_Dolby_card_installed
	cpi R24,1
	brne L46
X19:
	.dbline 269
; 	   	  	 ERROR_LED_OFF;
	cbi 0x5,2
	xjmp L47
L46:
	.dbline 271
; 		  else
; 	   	  	  ERROR_LED_ON;
	sbi 0x5,2
L47:
	.dbline 272
; 		  if (format_alternate == DOLBY_AC3){
	lds R24,_format_alternate
	cpi R24,2
	brne L48
X20:
	.dbline 272
	.dbline 274
; 		  	 //AES1_LED_ON;
; 			 DOLBY1_LED_ON;
	sbi 0x5,1
	.dbline 276
; 			 //DD_LED_ON;
; 			 }
	xjmp L37
L48:
	.dbline 277
; 		  else if (format_alternate == DOLBY_E){
	lds R24,_format_alternate
	cpi R24,3
	brne L37
X21:
	.dbline 277
	.dbline 279
; 		  	 //AES1_LED_OFF;
; 			 DOLBY1_LED_ON;
	sbi 0x5,1
	.dbline 281
; 			 //DD_LED_OFF;
; 			 }
	.dbline 282
; 		  }
	xjmp L37
L44:
	.dbline 283
; 	else if (aes1_led == DOLBY_E){
	lds R24,_aes1_led
	cpi R24,3
	brne L37
X22:
	.dbline 283
	.dbline 284
; 	   	  AES1_LED_ON;
	sbi 0x5,0
	.dbline 285
; 		  aes1_lock = DOLBY_E;
	ldi R24,3
	sts _aes1_lock,R24
	.dbline 286
; 		  if (Dolby_card_installed == YES)
	lds R24,_Dolby_card_installed
	cpi R24,1
	brne L54
X23:
	.dbline 287
; 	   	  	 ERROR_LED_OFF;
	cbi 0x5,2
	xjmp L55
L54:
	.dbline 289
; 		  else
; 	   	  	  ERROR_LED_ON;
	sbi 0x5,2
L55:
	.dbline 291
; 		  //no1_set = YES;
; 		  if (format_alternate == DOLBY_E){
	lds R24,_format_alternate
	cpi R24,3
	brne L56
X24:
	.dbline 291
	.dbline 293
; 		  	 //AES1_LED_ON;
; 			 DOLBY1_LED_ON;
	sbi 0x5,1
	.dbline 295
; 			 //E_LED_ON;
; 			 }
	xjmp L37
L56:
	.dbline 296
; 		  else if (format_alternate == DOLBY_AC3){
	lds R24,_format_alternate
	cpi R24,2
	brne L37
X25:
	.dbline 296
	.dbline 298
; 		  	 //AES1_LED_OFF;
; 			 DOLBY1_LED_ON;
	sbi 0x5,1
	.dbline 300
; 			 //E_LED_OFF;
; 			 }
	.dbline 301
; 		  }
	.dbline 302
; 	 }
	xjmp L37
L38:
	.dbline 303
;   else{
	.dbline 305
;  	//AES1_LED_OFF;
; 	aes1_lock = LOCK;
	ldi R24,1
	sts _aes1_lock,R24
	.dbline 306
; 	AES1_LED_ON;
	sbi 0x5,0
	.dbline 307
; 	DOLBY1_LED_OFF;
	cbi 0x5,1
	.dbline 308
; 	if (Dolby_card_installed == YES)
	lds R24,_Dolby_card_installed
	cpi R24,1
	brne L60
X26:
	.dbline 309
; 	   ERROR_LED_OFF;
	cbi 0x5,2
	xjmp L37
L60:
	.dbline 311
; 	else
; 	   ERROR_LED_ON;
	sbi 0x5,2
	.dbline 312
; 	}
	.dbline 313
;    }
	xjmp L37
L36:
	.dbline 314
;  else{
	.dbline 315
;   aes1_lock = NO_LOCK;
	clr R2
	sts _aes1_lock,R2
	.dbline 316
;   AES1_LED_OFF;
	cbi 0x5,0
	.dbline 317
;   DOLBY1_LED_OFF;
	cbi 0x5,1
	.dbline 318
;   ERROR_LED_ON;
	sbi 0x5,2
	.dbline 319
;   }
L37:
	.dbline 323
;     
; #ifdef AES2_AVAILABLE
;  // PROCESS AES 2 LED
;  if (mode == MODE3){
	lds R24,_mode
	cpi R24,2
	brne L62
X27:
	.dbline 323
	.dbline 324
;   	 AES2_LED_OFF;
	cbi 0x5,3
	.dbline 325
; 	 DOLBY2_LED_OFF;
	cbi 0x5,4
	.dbline 326
; 	 ERROR2_LED_OFF;
	cbi 0x5,5
	.dbline 327
; 	 }  
	xjmp L63
L62:
	.dbline 328
;  else if (AUDIO2 != NO){
	lds R2,_AUDIO2
	tst R2
	brne X41
	xjmp L64
X41:
X28:
	.dbline 328
	.dbline 329
;   if (mode == MODE3){
	lds R24,_mode
	cpi R24,2
	brne L66
X29:
	.dbline 329
	.dbline 330
;   	 AES2_LED_OFF;
	cbi 0x5,3
	.dbline 331
; 	 DOLBY2_LED_OFF;
	cbi 0x5,4
	.dbline 332
; 	 ERROR2_LED_OFF;
	cbi 0x5,5
	.dbline 333
; 	 }  
	xjmp L65
L66:
	.dbline 334
;   else if (aes2_led != PCM){
	lds R2,_aes2_led
	tst R2
	breq L68
X30:
	.dbline 334
	.dbline 335
;  	if ((E_located == NO) && (DD_located == NO)){
	lds R2,_E_located
	tst R2
	brne L70
X31:
	lds R2,_DD_located
	tst R2
	brne L70
X32:
	.dbline 335
	.dbline 336
; 	   aes2_lock = LOCK;
	ldi R24,1
	sts _aes2_lock,R24
	.dbline 337
;   	   AES2_LED_ON;
	sbi 0x5,3
	.dbline 338
; 	   DOLBY2_LED_OFF;
	cbi 0x5,4
	.dbline 339
; 	   ERROR2_LED_OFF;
	cbi 0x5,5
	.dbline 340
; 	   }
	xjmp L65
L70:
	.dbline 341
; 	else if (aes2_led == DOLBY_AC3){
	lds R24,_aes2_led
	cpi R24,2
	brne L72
X33:
	.dbline 341
	.dbline 342
; 	   	  aes2_lock = DOLBY_AC3;
	ldi R24,2
	sts _aes2_lock,R24
	.dbline 343
;   		  AES2_LED_ON;
	sbi 0x5,3
	.dbline 344
; 		  ERROR2_LED_OFF;
	cbi 0x5,5
	.dbline 346
; 		  //if (no1_set == YES)
; 		  	 if (format_alternate == DOLBY_AC3){
	lds R24,_format_alternate
	cpi R24,2
	brne L74
X34:
	.dbline 346
	.dbline 348
; 		  	 	//AES2_LED_ON;
; 				DOLBY2_LED_ON;
	sbi 0x5,4
	.dbline 350
; 			 	//DD_LED_ON;
; 			 	}
	xjmp L65
L74:
	.dbline 351
; 		     else if (format_alternate == DOLBY_E){
	lds R24,_format_alternate
	cpi R24,3
	brne L65
X35:
	.dbline 351
	.dbline 353
; 		  	 	//AES2_LED_OFF;
; 				DOLBY2_LED_ON;
	sbi 0x5,4
	.dbline 355
; 			 	//DD_LED_OFF;
; 			 	}
	.dbline 356
; 		  	}
	xjmp L65
L72:
	.dbline 357
; 	else if (aes2_led == DOLBY_E){
	lds R24,_aes2_led
	cpi R24,3
	brne L65
X36:
	.dbline 357
	.dbline 358
; 	   	  aes2_lock = DOLBY_E;
	ldi R24,3
	sts _aes2_lock,R24
	.dbline 359
;   		  AES2_LED_ON;
	sbi 0x5,3
	.dbline 360
; 		  ERROR2_LED_OFF;
	cbi 0x5,5
	.dbline 362
; 		  //if (no1_set == YES)
; 		  	 if (format_alternate == DOLBY_E){
	lds R24,_format_alternate
	cpi R24,3
	brne L80
X37:
	.dbline 362
	.dbline 364
; 		  	 	//AES2_LED_ON;
; 				DOLBY2_LED_ON;
	sbi 0x5,4
	.dbline 366
; 			 	//E_LED_ON;
; 			 	}
	xjmp L65
L80:
	.dbline 367
; 		     else if (format_alternate == DOLBY_AC3){
	lds R24,_format_alternate
	cpi R24,2
	brne L65
X38:
	.dbline 367
	.dbline 369
; 		  	 	//AES2_LED_OFF;
; 				DOLBY2_LED_ON;
	sbi 0x5,4
	.dbline 371
; 			 	//E_LED_OFF;
; 			 	}
	.dbline 372
; 		  	}
	.dbline 373
; 	}
	xjmp L65
L68:
	.dbline 374
;   else{
	.dbline 376
;  	//AES2_LED_OFF;
; 	aes2_lock = LOCK;
	ldi R24,1
	sts _aes2_lock,R24
	.dbline 377
;   	AES2_LED_ON;
	sbi 0x5,3
	.dbline 378
; 	DOLBY2_LED_OFF;
	cbi 0x5,4
	.dbline 379
; 	ERROR2_LED_OFF;
	cbi 0x5,5
	.dbline 380
; 	}
	.dbline 381
;    }
	xjmp L65
L64:
	.dbline 382
;  else{
	.dbline 383
;   aes2_lock = NO_LOCK;
	clr R2
	sts _aes2_lock,R2
	.dbline 384
;   AES2_LED_OFF;
	cbi 0x5,3
	.dbline 385
;   DOLBY2_LED_OFF;
	cbi 0x5,4
	.dbline 386
;   ERROR2_LED_ON;
	sbi 0x5,5
	.dbline 387
;   }  
L65:
L63:
	.dbline -2
L29:
	.dbline 0 ; func end
	ret
	.dbsym r no1_set 16 c
	.dbend
	.dbfunc e PROCESS_AUDIO_INFORMATION _PROCESS_AUDIO_INFORMATION fV
	.even
_PROCESS_AUDIO_INFORMATION::
	.dbline -1
	.dbline 398
; #endif
; #ifndef AES2_AVAILABLE
;   AES2_LED_OFF;
;   DOLBY2_LED_OFF;
;   ERROR2_LED_OFF;
; #endif
; 
; }
; /*************************************************************************/
; void PROCESS_AUDIO_INFORMATION(void)
; {
	.dbline 399
;  if ((Astatus & BIT0) != 0)  //AES 1 LOCKED
	lds R2,_Astatus
	sbrs R2,0
	rjmp L85
X42:
	.dbline 400
;  	AUDIO1 = YES;
	ldi R24,1
	sts _AUDIO1,R24
	xjmp L86
L85:
	.dbline 402
;  else
;     AUDIO1 = NO;
	clr R2
	sts _AUDIO1,R2
L86:
	.dbline 404
;  
;  if ((Astatus & BIT1) != 0)  //AES 2 LOCKED
	lds R2,_Astatus
	sbrs R2,1
	rjmp L87
X43:
	.dbline 405
;  	AUDIO2 = YES;
	ldi R24,1
	sts _AUDIO2,R24
	xjmp L88
L87:
	.dbline 407
;  else
;     AUDIO2 = NO;
	clr R2
	sts _AUDIO2,R2
L88:
	.dbline -2
L84:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e READ_DIP_SWITCHES _READ_DIP_SWITCHES fV
	.even
_READ_DIP_SWITCHES::
	.dbline -1
	.dbline 413
; }
; /********************************************************/
; void READ_DIP_SWITCHES(void)
; //Because Dashboard can override these settings only acknowledge
; //a state change in jumpers.
; {
	.dbline 414
;  dip_switches = MIRROR(DIP_SWITCHES_PIN);
	lds R16,_ALTERA1
	xcall _MIRROR
	sts _dip_switches,R16
	.dbline -2
L89:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e main _main fV
;           temp -> <dead>
	.even
_main::
	.dbline -1
	.dbline 421
; }
; 
; /****************************************************/
; // MAIN
; /****************************************************/
; void main()
; {
	.dbline 424
;  unsigned char temp;
;  
;  initialization();
	xcall _initialization
	.dbline 425
;  DATA_INITIALIZATION();
	xcall _DATA_INITIALIZATION
	.dbline 427
;    
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 429
;  
;  ALTERA_RESET(1000);
	ldi R16,1000
	ldi R17,3
	xcall _ALTERA_RESET
	.dbline 430
;  init_CS8416();
	xcall _init_CS8416
	.dbline 432
;  
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 433
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 434
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 435
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 436
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 437
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 438
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 439
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 441
;  
;  ALTERA_read();
	xcall _ALTERA_read
	.dbline 442
;  READ_DIP_SWITCHES();
	xcall _READ_DIP_SWITCHES
	.dbline 444
;  
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 445
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 446
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 447
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 448
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 449
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 450
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 451
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 452
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 453
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 454
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 455
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 457
; 
;  ALTERA_read();
	xcall _ALTERA_read
	.dbline 458
;  READ_DIP_SWITCHES();
	xcall _READ_DIP_SWITCHES
	.dbline 460
;  
;  if ((dip_switches & BIT6) != 0){ // OFF =1 
	lds R2,_dip_switches
	sbrs R2,6
	rjmp L91
X44:
	.dbline 460
	.dbline 461
;  	dip_switch_enabled = YES;
	ldi R24,1
	sts _dip_switch_enabled,R24
	.dbline 462
; 	}
	xjmp L92
L91:
	.dbline 464
;  else
;  	 dip_switch_enabled = NO;
	clr R2
	sts _dip_switch_enabled,R2
L92:
	.dbline 466
; 	 
;  if ((dip_switches & BIT7) != 0){
	lds R2,_dip_switches
	sbrs R2,7
	rjmp L93
X45:
	.dbline 466
	.dbline 467
;  	dashboard_enabled = YES;
	ldi R24,1
	sts _dashboard_enabled,R24
	.dbline 469
; 	//dip_switch_enabled = NO;
; 	}
	xjmp L94
L93:
	.dbline 471
;  else
;   	 dashboard_enabled = NO;
	clr R2
	sts _dashboard_enabled,R2
L94:
	.dbline 473
; 
;  WDR();
	wdr
	xjmp L96
L95:
	.dbline 475
;       
;  while (counter != 0){
	.dbline 476
;  	   WDR();
	wdr
	.dbline 477
; 	   AD_CONVERTER_SETUP();
	xcall _AD_CONVERTER_SETUP
	.dbline 478
; 	   slot_address = ADDRESS_TABLE(ad_result);
	lds R16,_ad_result
	lds R17,_ad_result+1
	xcall _ADDRESS_TABLE
	sts _slot_address,R16
	.dbline 480
; 		
; 	   if (slot_address != pslot_address)
	lds R2,_pslot_address
	cp R16,R2
	breq L98
X46:
	.dbline 481
; 		   counter = COUNTER_CONSTANT;
	ldi R24,100
	sts _counter,R24
L98:
	.dbline 482
; 	   pslot_address = slot_address;
	lds R2,_slot_address
	sts _pslot_address,R2
	.dbline 483
; 	   }
L96:
	.dbline 475
	lds R2,_counter
	tst R2
	brne L95
X47:
	.dbline 486
; 
;    
;    WDR();
	wdr
	.dbline 488
;   
;    DOLBY_DECODER_STATUS();
	xcall _DOLBY_DECODER_STATUS
	.dbline 490
;    
;    mod_address = moduleAddress(slot_address);
	lds R24,_slot_address
	subi R24,240    ; addi 16
	sts _mod_address,R24
	.dbline 491
;    ad_result_upper_dashboard = ad_result_upper;
	lds R2,_ad_result_upper
	sts _ad_result_upper_dashboard,R2
	.dbline 492
;    ad_result_lower_dashboard = ad_result_lower;
	lds R2,_ad_result_lower
	sts _ad_result_lower_dashboard,R2
	.dbline 494
;   
;    DATA_SETUP();
	xcall _DATA_SETUP
	.dbline 496
;    //CANinit();
;    CAN_setup();
	xcall _CAN_setup
	.dbline 498
;       
;    if (dip_switch_enabled == NO)
	lds R2,_dip_switch_enabled
	tst R2
	brne L100
X48:
	.dbline 499
;  	RESTORE_INFORMATION_EEPROM();
	xcall _RESTORE_INFORMATION_EEPROM
	xjmp L101
L100:
	.dbline 500
;    else{
	.dbline 502
;    	
;     mode = 0;
	clr R2
	sts _mode,R2
	.dbline 503
; 	if ((dip_switches & BIT0) == 0)
	lds R2,_dip_switches
	sbrc R2,0
	rjmp L102
X49:
	.dbline 504
; 	 	mode += 1;
	lds R24,_mode
	subi R24,255    ; addi 1
	sts _mode,R24
L102:
	.dbline 505
; 	if ((dip_switches & BIT1) == 0)
	lds R2,_dip_switches
	sbrc R2,1
	rjmp L104
X50:
	.dbline 506
; 	 	mode += 2;
	lds R24,_mode
	subi R24,254    ; addi 2
	sts _mode,R24
L104:
	.dbline 508
; 		
; 	if ((dip_switches & BIT3) == 0)
	lds R2,_dip_switches
	sbrc R2,3
	rjmp L106
X51:
	.dbline 509
; 		dialnorm_enable = YES;
	ldi R24,1
	sts _dialnorm_enable,R24
	xjmp L107
L106:
	.dbline 511
; 	else
; 	 	dialnorm_enable = NO;
	clr R2
	sts _dialnorm_enable,R2
L107:
	.dbline 513
; 	
; 	if ((dip_switches & BIT2) == 0)
	lds R2,_dip_switches
	sbrc R2,2
	rjmp L108
X52:
	.dbline 514
; 	 	downmix_type = LTRT;
	clr R2
	sts _downmix_type,R2
	xjmp L109
L108:
	.dbline 516
; 	else
; 	 	downmix_type = LORO;
	ldi R24,1
	sts _downmix_type,R24
L109:
	.dbline 518
; 	 
; 	reference_sel = 1;
	ldi R24,1
	sts _reference_sel,R24
	.dbline 519
; 	if ((dip_switches & BIT4) == 0)
	lds R2,_dip_switches
	sbrc R2,4
	rjmp L110
X53:
	.dbline 520
; 	   reference_sel += 2;
	subi R24,254    ; addi 2
	sts _reference_sel,R24
L110:
	.dbline 521
; 	if ((dip_switches & BIT5) == 0)
	lds R2,_dip_switches
	sbrc R2,5
	rjmp L112
X54:
	.dbline 522
; 	   reference_sel += 1;
	lds R24,_reference_sel
	subi R24,255    ; addi 1
	sts _reference_sel,R24
L112:
	.dbline 523
; 	if (reference_sel > REF2)
	ldi R24,3
	lds R2,_reference_sel
	cp R24,R2
	brsh L114
X55:
	.dbline 524
; 	   reference_sel = REF2;
	sts _reference_sel,R24
L114:
	.dbline 527
; 	   
; 	 
; 	}
L101:
	.dbline 529
; 	    
;    wait(1000);
	ldi R16,1000
	ldi R17,3
	xcall _wait
	xjmp L117
L116:
	.dbline 531
; 	  
;  while(1){
	.dbline 533
; 
;  	WDR();
	wdr
	.dbline 535
; 	
;     DOLBY_CAT552_AUDIO_ERROR_CHECK();
	xcall _DOLBY_CAT552_AUDIO_ERROR_CHECK
	.dbline 537
; 	
; 	if (dolby_audio_cat_error == YES){
	lds R24,_dolby_audio_cat_error
	cpi R24,1
	brne L119
X56:
	.dbline 537
	.dbline 538
; 	   dolby_audio_cat_error = NO;
	clr R2
	sts _dolby_audio_cat_error,R2
	.dbline 539
; 	   reset_enable = YES;
	ldi R24,1
	sts _reset_enable,R24
	.dbline 540
; 	   reset_counter = RESET_VECTOR_CONSTANT;
	ldi R24,100
	sts _reset_counter,R24
	.dbline 541
; 	   reset_552 = 0x00;
	sts _reset_552,R2
	.dbline 542
; 	   ALTERA_read_write();
	xcall _ALTERA_read_write
	.dbline 543
; 	   }
L119:
	.dbline 545
; 	
;     DOLBY_DECODER_STATUS();
	xcall _DOLBY_DECODER_STATUS
	.dbline 546
; 	RESET_COUNTER();
	xcall _RESET_COUNTER
	.dbline 548
; 	
; 	WDR();
	wdr
	.dbline 550
; 	
; 	Astatus = CS8416_READ_LOCK_ALL();
	xcall _CS8416_READ_LOCK_ALL
	sts _Astatus,R16
	.dbline 551
; 	Astatus = INVERT_DATA(Astatus);
	xcall _INVERT_DATA
	mov R10,R16
	sts _Astatus,R10
	.dbline 553
; 	
; 	WDR();
	wdr
	.dbline 555
; 	
; 	ALTERA_TRANSLATE_UART0();
	xcall _ALTERA_TRANSLATE_UART0
	.dbline 556
; 	ALTERA_SORT();
	xcall _ALTERA_SORT
	.dbline 557
; 	ALTERA_read_write();	 			   		 // read data from sharc via ALTERA
	xcall _ALTERA_read_write
	.dbline 558
; 	ALTERA_read();
	xcall _ALTERA_read
	.dbline 560
; 	
; 	WDR();
	wdr
	.dbline 562
; 	
; 	PROCESS_AUDIO_INFORMATION();
	xcall _PROCESS_AUDIO_INFORMATION
	.dbline 563
; 	PROCESS_AUDIO_FORMAT();
	xcall _PROCESS_AUDIO_FORMAT
	.dbline 564
; 	READ_DIP_SWITCHES();
	xcall _READ_DIP_SWITCHES
	.dbline 565
; 	REFRESH_LEDS();							       // refresh the front panel leds
	xcall _REFRESH_LEDS
	.dbline 567
; 	
; 	WDR();
	wdr
	.dbline 569
; 	
; 	CAN_FUNCTIONS();
	xcall _CAN_FUNCTIONS
	.dbline 571
; 	
; 	WDR();
	wdr
	.dbline 573
; 	
; 	if (save_settings){
	lds R2,_save_settings
	tst R2
	breq L121
X57:
	.dbline 573
	.dbline 574
; 	   save_settings = NO;
	clr R2
	sts _save_settings,R2
	.dbline 575
; 	   SAVE_INFORMATION_EEPROM();
	xcall _SAVE_INFORMATION_EEPROM
	.dbline 576
; 	   }
L121:
	.dbline 577
; 	}
L117:
	.dbline 531
	xjmp L116
X58:
	.dbline -2
L90:
	.dbline 0 ; func end
	ret
	.dbsym l temp 1 c
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\D62XX\D6207\D6207A\Software\atmel\v102\v100w.c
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
_dip_switches::
	.blkb 1
	.dbsym e dip_switches _dip_switches c
; }
; 
