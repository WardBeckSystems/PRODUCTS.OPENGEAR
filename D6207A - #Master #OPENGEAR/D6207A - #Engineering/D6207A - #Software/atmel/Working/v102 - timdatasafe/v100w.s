	.module v100w.c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6207A\Software\atmel\V102-N~1\v100w.c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6207A\Software\atmel\V102-N~1\v100w.c
_no_lock_counter::
	.blkb 2
	.area idata
	.word 600
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6207A\Software\atmel\V102-N~1\v100w.c
	.dbsym e no_lock_counter _no_lock_counter i
_audio_leds_on::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6207A\Software\atmel\V102-N~1\v100w.c
	.dbsym e audio_leds_on _audio_leds_on c
_metadata_counter::
	.blkb 2
	.area idata
	.word 300
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6207A\Software\atmel\V102-N~1\v100w.c
	.dbsym e metadata_counter _metadata_counter i
_format_alternate::
	.blkb 1
	.area idata
	.byte 2
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6207A\Software\atmel\V102-N~1\v100w.c
	.dbsym e format_alternate _format_alternate c
_mod_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6207A\Software\atmel\V102-N~1\v100w.c
	.dbsym e mod_address _mod_address c
_slot_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6207A\Software\atmel\V102-N~1\v100w.c
	.dbsym e slot_address _slot_address c
_pslot_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6207A\Software\atmel\V102-N~1\v100w.c
	.dbsym e pslot_address _pslot_address c
_default_option::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6207A\Software\atmel\V102-N~1\v100w.c
	.dbsym e default_option _default_option c
_fs_flag::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6207A\Software\atmel\V102-N~1\v100w.c
	.dbsym e fs_flag _fs_flag c
_fs_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6207A\Software\atmel\V102-N~1\v100w.c
	.dbsym e fs_counter _fs_counter i
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6207A\Software\atmel\V102-N~1\v100w.c
	.dbfunc e wait _wait fV
;           time -> R16,R17
	.even
_wait::
	.dbline -1
	.dbline 84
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
; unsigned char fs_flag = 0, pfs_flag;
; unsigned int fs_counter = 0;
; unsigned char fs, pfs;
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
; void DEBOUNCE_fs(void);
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
	.dbline 85
; 	while(time){
	.dbline 86
; 		WDR();
	wdr
	.dbline 87
; 		time--;
	subi R16,1
	sbci R17,0
	.dbline 88
; 		}
L5:
	.dbline 85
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
	.dbline 93
; 			  
; }	 
; /*********************************************************************/
; void port_init(void)
; {
	.dbline 94
;  PORTA = 0xBF;		//Altera 0 through 7
	ldi R24,191
	out 0x2,R24
	.dbline 95
;  DDRA  = 0x9F;
	ldi R24,159
	out 0x1,R24
	.dbline 97
;  
;  PORTB = 0xFF; 		
	ldi R24,255
	out 0x5,R24
	.dbline 98
;  DDRB  = 0xFF;
	out 0x4,R24
	.dbline 100
;  
;  PORTC = 0xFF;		//Altera 8 through 15
	out 0x8,R24
	.dbline 101
;  DDRC  = 0xFF;
	out 0x7,R24
	.dbline 103
;  
;  PORTD = 0x7F;
	ldi R24,127
	out 0xb,R24
	.dbline 104
;  DDRD  = 0xFE;
	ldi R24,254
	out 0xa,R24
	.dbline 106
; 
;  PORTE = 0xFF;
	ldi R24,255
	out 0xe,R24
	.dbline 107
;  DDRE  = 0x00;		//bit 1 tx output
	clr R2
	out 0xd,R2
	.dbline 109
; 
;  PORTF = 0x08;
	ldi R24,8
	out 0x11,R24
	.dbline 110
;  DDRF  = 0x00;
	out 0x10,R2
	.dbline 112
; 
;  PORTG = 0x10;
	ldi R24,16
	out 0x14,R24
	.dbline 113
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
	.dbline 119
; }
; /***********************************************************/
; //Watchdog initialize
; // prescale: 16K 
; void watchdog_init(void)
; {
	.dbline 120
;  WDR(); //this prevents a timout on enabling
	wdr
	.dbline 121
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
	.dbline 126
; }
; /************************************************************/
; //call this routine to initialize all peripherals
; void initialization(void)
; {
	.dbline 128
;  //stop errant interrupts until set up
;  CLI(); //disable all interrupts
	cli
	.dbline 130
;  //XDIV  = 0x00; //xtal divider
;  XMCRA = 0x00; //external memory
	clr R2
	sts 116,R2
	.dbline 131
;  port_init();
	xcall _port_init
	.dbline 132
;  watchdog_init();
	xcall _watchdog_init
	.dbline 133
;  adc_init();
	xcall _adc_init
	.dbline 135
;  
;  MCUCR = 0x00;
	clr R2
	out 0x35,R2
	.dbline 136
;  EICRA = 0x00; //extended ext ints
	sts 105,R2
	.dbline 137
;  EICRB = 0x00; //extended ext ints
	sts 106,R2
	.dbline 138
;  EIMSK = 0x00;
	out 0x1d,R2
	.dbline 140
;  
;  TIMSK0 = 0x00;  //the TIMSK and ETIMSK in M128 equivalents
	sts 110,R2
	.dbline 141
;  TIMSK1 = 0x00; //timer interrupt sources
	sts 111,R2
	.dbline 142
;  TIMSK2 = 0x00; //timer interrupt sources
	sts 112,R2
	.dbline 143
;  TIMSK3 = 0x00; //timer interrupt sources
	sts 113,R2
	.dbline 145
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
	.dbline 166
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
	.dbline 167
;  AES1_LED_OFF;
	cbi 0x5,0
	.dbline 168
;  AES2_LED_OFF;
	cbi 0x5,3
	.dbline 169
;  DOLBY1_LED_OFF;
	cbi 0x5,1
	.dbline 170
;  DOLBY2_LED_OFF;
	cbi 0x5,4
	.dbline 171
;  ERROR2_LED_ON;
	sbi 0x5,5
	.dbline 172
;  COM_ACTIVITY_LED_OFF;
	cbi 0x5,6
	.dbline 173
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
	.dbline 179
; }
; /*****************************************************/
; // USEFUL SUBROUTINES
; /*****************************************************/
; unsigned char INVERT_DATA(unsigned char data)
; {
	.dbline 182
;  unsigned char i;
;  
;  i = data ^ 0xFF;				   //invert data
	ldi R24,255
	ldi R25,0
	mov R10,R16
	clr R11
	eor R10,R24
	eor R11,R25
	.dbline 184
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
	.dbline 188
; }  
; /*****************************************************************/
; unsigned char MIRROR(unsigned char data)
; {
	.dbline 191
;  unsigned char data1;
;  
;  if ((data & BIT0) == 0)	  // moving bit 0
	sbrc R16,0
	rjmp L13
X1:
	.dbline 192
;  	data1 &= ~BIT7;
	andi R20,127
	xjmp L14
L13:
	.dbline 194
;  else
;  	data1 |= BIT7;
	ori R20,128
L14:
	.dbline 196
; 
;  if ((data & BIT1) == 0)	  // moving bit 1
	sbrc R16,1
	rjmp L15
X2:
	.dbline 197
;  	data1 &= ~BIT6;
	andi R20,191
	xjmp L16
L15:
	.dbline 199
;  else
;  	data1 |= BIT6;
	ori R20,64
L16:
	.dbline 201
; 	
;  if ((data & BIT2) == 0)	  // moving bit 2
	sbrc R16,2
	rjmp L17
X3:
	.dbline 202
;  	data1 &= ~BIT5;
	andi R20,223
	xjmp L18
L17:
	.dbline 204
;  else
;  	data1 |= BIT5;
	ori R20,32
L18:
	.dbline 206
; 	
;  if ((data & BIT3) == 0)	  // moving bit 3
	sbrc R16,3
	rjmp L19
X4:
	.dbline 207
;  	data1 &= ~BIT4;
	andi R20,239
	xjmp L20
L19:
	.dbline 209
;  else
;  	data1 |= BIT4;
	ori R20,16
L20:
	.dbline 211
; 
;  if ((data & BIT4) == 0)	  // moving bit 4
	sbrc R16,4
	rjmp L21
X5:
	.dbline 212
;  	data1 &= ~BIT3;
	andi R20,247
	xjmp L22
L21:
	.dbline 214
;  else
;  	data1 |= BIT3;
	ori R20,8
L22:
	.dbline 216
; 	
;  if ((data & BIT5) == 0)	  // moving bit 5
	sbrc R16,5
	rjmp L23
X6:
	.dbline 217
;  	data1 &= ~BIT2;
	andi R20,251
	xjmp L24
L23:
	.dbline 219
;  else
;  	data1 |= BIT2;
	ori R20,4
L24:
	.dbline 221
; 
; if ((data & BIT6) == 0)	  	  // moving bit 6
	sbrc R16,6
	rjmp L25
X7:
	.dbline 222
;  	data1 &= ~BIT1;
	andi R20,253
	xjmp L26
L25:
	.dbline 224
;  else
;  	data1 |= BIT1;
	ori R20,2
L26:
	.dbline 226
; 
;  if ((data & BIT7) == 0)	  // moving bit 7
	sbrc R16,7
	rjmp L27
X8:
	.dbline 227
;  	data1 &= ~BIT0;
	andi R20,254
	xjmp L28
L27:
	.dbline 229
;  else
;  	data1 |= BIT0;
	ori R20,1
L28:
	.dbline 231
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
	.dbline 235
; }
; /**************************************************************/
; void REFRESH_LEDS(void)
; {
	.dbline 236
;   unsigned char no1_set = NO;
	clr R16
	.dbline 238
;  
;  DD_located = NO;
	clr R2
	sts _DD_located,R2
	.dbline 239
;  E_located = NO;
	sts _E_located,R2
	.dbline 242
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
	.dbline 244
;  	//DD_LED_ON;
; 	DD_located = YES;
	ldi R24,1
	sts _DD_located,R24
	xjmp L31
L30:
	.dbline 247
;  else
; // 	DD_LED_OFF;
; 	NOP();
	nop
L31:
	.dbline 250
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
	.dbline 252
;  	//E_LED_ON;
; 	E_located = YES;
	ldi R24,1
	sts _E_located,R24
	xjmp L34
L33:
	.dbline 255
;  else
; // 	E_LED_OFF;
; 	NOP();
	nop
L34:
	.dbline 259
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
	.dbline 259
	.dbline 260
;   if (aes1_led != PCM){
	lds R2,_aes1_led
	tst R2
	brne X40
	xjmp L38
X40:
X14:
	.dbline 260
	.dbline 261
;  	if ((E_located == NO) && (DD_located == NO)){
	lds R2,_E_located
	tst R2
	brne L40
X15:
	lds R2,_DD_located
	tst R2
	brne L40
X16:
	.dbline 261
	.dbline 262
; 	   AES1_LED_ON;
	sbi 0x5,0
	.dbline 263
; 	   DOLBY1_LED_OFF;
	cbi 0x5,1
	.dbline 264
; 	   aes1_lock = LOCK;
	ldi R24,1
	sts _aes1_lock,R24
	.dbline 265
; 	   if (Dolby_card_installed == YES)
	lds R24,_Dolby_card_installed
	cpi R24,1
	brne L42
X17:
	.dbline 266
; 	   	  ERROR_LED_OFF;
	cbi 0x5,2
	xjmp L37
L42:
	.dbline 268
; 	   else
; 	   	   ERROR_LED_ON;
	sbi 0x5,2
	.dbline 269
; 	   }
	xjmp L37
L40:
	.dbline 270
; 	else if (aes1_led == DOLBY_AC3){
	lds R24,_aes1_led
	cpi R24,2
	brne L44
X18:
	.dbline 270
	.dbline 271
; 	   	  AES1_LED_ON;
	sbi 0x5,0
	.dbline 272
; 		  aes1_lock = DOLBY_AC3;
	ldi R24,2
	sts _aes1_lock,R24
	.dbline 273
; 		  if (Dolby_card_installed == YES)
	lds R24,_Dolby_card_installed
	cpi R24,1
	brne L46
X19:
	.dbline 274
; 	   	  	 ERROR_LED_OFF;
	cbi 0x5,2
	xjmp L47
L46:
	.dbline 276
; 		  else
; 	   	  	  ERROR_LED_ON;
	sbi 0x5,2
L47:
	.dbline 277
; 		  if (format_alternate == DOLBY_AC3){
	lds R24,_format_alternate
	cpi R24,2
	brne L48
X20:
	.dbline 277
	.dbline 279
; 		  	 //AES1_LED_ON;
; 			 DOLBY1_LED_ON;
	sbi 0x5,1
	.dbline 281
; 			 //DD_LED_ON;
; 			 }
	xjmp L37
L48:
	.dbline 282
; 		  else if (format_alternate == DOLBY_E){
	lds R24,_format_alternate
	cpi R24,3
	brne L37
X21:
	.dbline 282
	.dbline 284
; 		  	 //AES1_LED_OFF;
; 			 DOLBY1_LED_ON;
	sbi 0x5,1
	.dbline 286
; 			 //DD_LED_OFF;
; 			 }
	.dbline 287
; 		  }
	xjmp L37
L44:
	.dbline 288
; 	else if (aes1_led == DOLBY_E){
	lds R24,_aes1_led
	cpi R24,3
	brne L37
X22:
	.dbline 288
	.dbline 289
; 	   	  AES1_LED_ON;
	sbi 0x5,0
	.dbline 290
; 		  aes1_lock = DOLBY_E;
	ldi R24,3
	sts _aes1_lock,R24
	.dbline 291
; 		  if (Dolby_card_installed == YES)
	lds R24,_Dolby_card_installed
	cpi R24,1
	brne L54
X23:
	.dbline 292
; 	   	  	 ERROR_LED_OFF;
	cbi 0x5,2
	xjmp L55
L54:
	.dbline 294
; 		  else
; 	   	  	  ERROR_LED_ON;
	sbi 0x5,2
L55:
	.dbline 296
; 		  //no1_set = YES;
; 		  if (format_alternate == DOLBY_E){
	lds R24,_format_alternate
	cpi R24,3
	brne L56
X24:
	.dbline 296
	.dbline 298
; 		  	 //AES1_LED_ON;
; 			 DOLBY1_LED_ON;
	sbi 0x5,1
	.dbline 300
; 			 //E_LED_ON;
; 			 }
	xjmp L37
L56:
	.dbline 301
; 		  else if (format_alternate == DOLBY_AC3){
	lds R24,_format_alternate
	cpi R24,2
	brne L37
X25:
	.dbline 301
	.dbline 303
; 		  	 //AES1_LED_OFF;
; 			 DOLBY1_LED_ON;
	sbi 0x5,1
	.dbline 305
; 			 //E_LED_OFF;
; 			 }
	.dbline 306
; 		  }
	.dbline 307
; 	 }
	xjmp L37
L38:
	.dbline 308
;   else{
	.dbline 310
;  	//AES1_LED_OFF;
; 	aes1_lock = LOCK;
	ldi R24,1
	sts _aes1_lock,R24
	.dbline 311
; 	AES1_LED_ON;
	sbi 0x5,0
	.dbline 312
; 	DOLBY1_LED_OFF;
	cbi 0x5,1
	.dbline 313
; 	if (Dolby_card_installed == YES)
	lds R24,_Dolby_card_installed
	cpi R24,1
	brne L60
X26:
	.dbline 314
; 	   ERROR_LED_OFF;
	cbi 0x5,2
	xjmp L37
L60:
	.dbline 316
; 	else
; 	   ERROR_LED_ON;
	sbi 0x5,2
	.dbline 317
; 	}
	.dbline 318
;    }
	xjmp L37
L36:
	.dbline 319
;  else{
	.dbline 320
;   aes1_lock = NO_LOCK;
	clr R2
	sts _aes1_lock,R2
	.dbline 321
;   AES1_LED_OFF;
	cbi 0x5,0
	.dbline 322
;   DOLBY1_LED_OFF;
	cbi 0x5,1
	.dbline 323
;   ERROR_LED_ON;
	sbi 0x5,2
	.dbline 324
;   }
L37:
	.dbline 328
;     
; #ifdef AES2_AVAILABLE
;  // PROCESS AES 2 LED
;  if (mode == MODE3){
	lds R24,_mode
	cpi R24,2
	brne L62
X27:
	.dbline 328
	.dbline 329
;   	 AES2_LED_OFF;
	cbi 0x5,3
	.dbline 330
; 	 DOLBY2_LED_OFF;
	cbi 0x5,4
	.dbline 331
; 	 ERROR2_LED_OFF;
	cbi 0x5,5
	.dbline 332
; 	 }  
	xjmp L63
L62:
	.dbline 333
;  else if (AUDIO2 != NO){
	lds R2,_AUDIO2
	tst R2
	brne X41
	xjmp L64
X41:
X28:
	.dbline 333
	.dbline 334
;   if (mode == MODE3){
	lds R24,_mode
	cpi R24,2
	brne L66
X29:
	.dbline 334
	.dbline 335
;   	 AES2_LED_OFF;
	cbi 0x5,3
	.dbline 336
; 	 DOLBY2_LED_OFF;
	cbi 0x5,4
	.dbline 337
; 	 ERROR2_LED_OFF;
	cbi 0x5,5
	.dbline 338
; 	 }  
	xjmp L65
L66:
	.dbline 339
;   else if (aes2_led != PCM){
	lds R2,_aes2_led
	tst R2
	breq L68
X30:
	.dbline 339
	.dbline 340
;  	if ((E_located == NO) && (DD_located == NO)){
	lds R2,_E_located
	tst R2
	brne L70
X31:
	lds R2,_DD_located
	tst R2
	brne L70
X32:
	.dbline 340
	.dbline 341
; 	   aes2_lock = LOCK;
	ldi R24,1
	sts _aes2_lock,R24
	.dbline 342
;   	   AES2_LED_ON;
	sbi 0x5,3
	.dbline 343
; 	   DOLBY2_LED_OFF;
	cbi 0x5,4
	.dbline 344
; 	   ERROR2_LED_OFF;
	cbi 0x5,5
	.dbline 345
; 	   }
	xjmp L65
L70:
	.dbline 346
; 	else if (aes2_led == DOLBY_AC3){
	lds R24,_aes2_led
	cpi R24,2
	brne L72
X33:
	.dbline 346
	.dbline 347
; 	   	  aes2_lock = DOLBY_AC3;
	ldi R24,2
	sts _aes2_lock,R24
	.dbline 348
;   		  AES2_LED_ON;
	sbi 0x5,3
	.dbline 349
; 		  ERROR2_LED_OFF;
	cbi 0x5,5
	.dbline 351
; 		  //if (no1_set == YES)
; 		  	 if (format_alternate == DOLBY_AC3){
	lds R24,_format_alternate
	cpi R24,2
	brne L74
X34:
	.dbline 351
	.dbline 353
; 		  	 	//AES2_LED_ON;
; 				DOLBY2_LED_ON;
	sbi 0x5,4
	.dbline 355
; 			 	//DD_LED_ON;
; 			 	}
	xjmp L65
L74:
	.dbline 356
; 		     else if (format_alternate == DOLBY_E){
	lds R24,_format_alternate
	cpi R24,3
	brne L65
X35:
	.dbline 356
	.dbline 358
; 		  	 	//AES2_LED_OFF;
; 				DOLBY2_LED_ON;
	sbi 0x5,4
	.dbline 360
; 			 	//DD_LED_OFF;
; 			 	}
	.dbline 361
; 		  	}
	xjmp L65
L72:
	.dbline 362
; 	else if (aes2_led == DOLBY_E){
	lds R24,_aes2_led
	cpi R24,3
	brne L65
X36:
	.dbline 362
	.dbline 363
; 	   	  aes2_lock = DOLBY_E;
	ldi R24,3
	sts _aes2_lock,R24
	.dbline 364
;   		  AES2_LED_ON;
	sbi 0x5,3
	.dbline 365
; 		  ERROR2_LED_OFF;
	cbi 0x5,5
	.dbline 367
; 		  //if (no1_set == YES)
; 		  	 if (format_alternate == DOLBY_E){
	lds R24,_format_alternate
	cpi R24,3
	brne L80
X37:
	.dbline 367
	.dbline 369
; 		  	 	//AES2_LED_ON;
; 				DOLBY2_LED_ON;
	sbi 0x5,4
	.dbline 371
; 			 	//E_LED_ON;
; 			 	}
	xjmp L65
L80:
	.dbline 372
; 		     else if (format_alternate == DOLBY_AC3){
	lds R24,_format_alternate
	cpi R24,2
	brne L65
X38:
	.dbline 372
	.dbline 374
; 		  	 	//AES2_LED_OFF;
; 				DOLBY2_LED_ON;
	sbi 0x5,4
	.dbline 376
; 			 	//E_LED_OFF;
; 			 	}
	.dbline 377
; 		  	}
	.dbline 378
; 	}
	xjmp L65
L68:
	.dbline 379
;   else{
	.dbline 381
;  	//AES2_LED_OFF;
; 	aes2_lock = LOCK;
	ldi R24,1
	sts _aes2_lock,R24
	.dbline 382
;   	AES2_LED_ON;
	sbi 0x5,3
	.dbline 383
; 	DOLBY2_LED_OFF;
	cbi 0x5,4
	.dbline 384
; 	ERROR2_LED_OFF;
	cbi 0x5,5
	.dbline 385
; 	}
	.dbline 386
;    }
	xjmp L65
L64:
	.dbline 387
;  else{
	.dbline 388
;   aes2_lock = NO_LOCK;
	clr R2
	sts _aes2_lock,R2
	.dbline 389
;   AES2_LED_OFF;
	cbi 0x5,3
	.dbline 390
;   DOLBY2_LED_OFF;
	cbi 0x5,4
	.dbline 391
;   ERROR2_LED_ON;
	sbi 0x5,5
	.dbline 392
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
	.dbline 403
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
	.dbline 404
;  if ((Astatus & BIT0) != 0)  //AES 1 LOCKED
	lds R2,_Astatus
	sbrs R2,0
	rjmp L85
X42:
	.dbline 405
;  	AUDIO1 = YES;
	ldi R24,1
	sts _AUDIO1,R24
	xjmp L86
L85:
	.dbline 407
;  else
;     AUDIO1 = NO;
	clr R2
	sts _AUDIO1,R2
L86:
	.dbline 409
;  
;  if ((Astatus & BIT1) != 0)  //AES 2 LOCKED
	lds R2,_Astatus
	sbrs R2,1
	rjmp L87
X43:
	.dbline 410
;  	AUDIO2 = YES;
	ldi R24,1
	sts _AUDIO2,R24
	xjmp L88
L87:
	.dbline 412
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
	.dbline 418
; }
; /********************************************************/
; void READ_DIP_SWITCHES(void)
; //Because Dashboard can override these settings only acknowledge
; //a state change in jumpers.
; {
	.dbline 419
;  dip_switches = MIRROR(DIP_SWITCHES_PIN);
	lds R16,_ALTERA1
	xcall _MIRROR
	sts _dip_switches,R16
	.dbline -2
L89:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e DEBOUNCE_fs _DEBOUNCE_fs fV
	.even
_DEBOUNCE_fs::
	.dbline -1
	.dbline 423
; }
; /**************************************************************/
; void DEBOUNCE_fs(void)
; {
	.dbline 424
;  if ((ALTERA6 == 0xA8)){
	lds R24,_ALTERA6
	cpi R24,168
	breq X53
	xjmp L91
X53:
X44:
	.dbline 424
	.dbline 425
; 	   fs_flag = (ALTERA3 & 0x03);
	lds R24,_ALTERA3
	andi R24,3
	sts _fs_flag,R24
	.dbline 427
;  
;    if (fs_flag != pfs_flag){
	lds R2,_pfs_flag
	cp R24,R2
	brne X54
	xjmp L93
X54:
X45:
	.dbline 427
	.dbline 428
; 	if (fs_counter < FS_DEBOUNCE)
	lds R24,_fs_counter
	lds R25,_fs_counter+1
	cpi R24,255
	ldi R30,0
	cpc R25,R30
	brsh L95
X46:
	.dbline 429
; 	   fs_counter++;
	adiw R24,1
	sts _fs_counter+1,R25
	sts _fs_counter,R24
	xjmp L94
L95:
	.dbline 430
; 	else{
	.dbline 431
; 		fs_counter = 0;
	clr R2
	clr R3
	sts _fs_counter+1,R3
	sts _fs_counter,R2
	.dbline 432
; 		pfs_flag = fs_flag;
	lds R2,_fs_flag
	sts _pfs_flag,R2
	.dbline 434
; 		
; 		if (((fs_flag & BIT0) != 0) && ((fs_flag & BIT1) == 0)){  //96 kHz
	sbrs R2,0
	rjmp L97
X47:
	sbrc R2,1
	rjmp L97
X48:
	.dbline 434
	.dbline 435
; 		   fs = FS_96kHz;
	ldi R24,2
	sts _fs,R24
	.dbline 436
; 		   PORTG &= ~BIT0;
	cbi 0x14,0
	.dbline 437
; 		   }
	xjmp L98
L97:
	.dbline 438
; 		else if (((fs_flag & BIT0) != 0) && ((fs_flag & BIT1) != 0)){	   //192 kHz
	lds R2,_fs_flag
	sbrs R2,0
	rjmp L99
X49:
	sbrs R2,1
	rjmp L99
X50:
	.dbline 438
	.dbline 439
; 		   fs = FS_192kHz;
	ldi R24,3
	sts _fs,R24
	.dbline 440
; 		   PORTG |= BIT0;
	sbi 0x14,0
	.dbline 441
; 		   }
	xjmp L100
L99:
	.dbline 443
; 		else
; 		   fs = OK;
	ldi R24,1
	sts _fs,R24
L100:
L98:
	.dbline 445
; 		
; 		if (fs != pfs){
	lds R2,_pfs
	lds R3,_fs
	cp R3,R2
	breq L101
X51:
	.dbline 445
	.dbline 448
; 		   //AK4396_RESET(1000);
;  	   	   //REFRESH_AK4396();
; 		   if (fs != OK)
	mov R24,R3
	cpi R24,1
	breq L103
X52:
	.dbline 449
; 		   	  ref_error = YES;  //can not accept signals greater than 48kHz
	ldi R24,1
	sts _ref_error,R24
	xjmp L104
L103:
	.dbline 451
; 		   else
; 		   	   ref_error = NO;
	clr R2
	sts _ref_error,R2
L104:
	.dbline 452
; 	   	   }
L101:
	.dbline 453
; 		pfs = fs;
	lds R2,_fs
	sts _pfs,R2
	.dbline 455
; 		
; 		}
	.dbline 456
; 	}
	xjmp L94
L93:
	.dbline 457
;    else{
	.dbline 458
;  	fs_counter = 0;
	clr R2
	clr R3
	sts _fs_counter+1,R3
	sts _fs_counter,R2
	.dbline 459
; 	}
L94:
	.dbline 460
;  }
L91:
	.dbline -2
L90:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e main _main fV
;           temp -> <dead>
;  ad_result_low -> R14,R15
; ad_result_high -> R12,R13
;  ad_result_sum -> y+0
;        samples -> R10,R11
	.even
_main::
	sbiw R28,4
	.dbline -1
	.dbline 466
; }
; /****************************************************/
; // MAIN
; /****************************************************/
; void main()
; {
	.dbline 468
;  unsigned char temp;
;  long ad_result_sum = 0;
	ldi R20,0
	ldi R21,0
	ldi R22,0
	ldi R23,0
	std y+0,R20
	std y+1,R21
	std y+2,R22
	std y+3,R23
	.dbline 469
;  int samples=0, ad_result_high = 0, ad_result_low = 1023;
	clr R10
	clr R11
	.dbline 469
	clr R12
	clr R13
	.dbline 469
	ldi R24,1023
	ldi R25,3
	movw R14,R24
	.dbline 471
;  
;  initialization();
	xcall _initialization
	.dbline 472
;  DATA_INITIALIZATION();
	xcall _DATA_INITIALIZATION
	.dbline 474
;  
;  CAN_RX;
	sbi 0xb,7
	.dbline 476
;  
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 477
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 478
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 479
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 480
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 481
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 482
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 483
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 484
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 485
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 486
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 487
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 488
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 489
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 490
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 491
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 492
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	xjmp L107
L106:
	.dbline 495
;  
;  
;  while (samples <= (COUNTER_CONSTANT-1)){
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
	brne L109
X55:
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
	brsh L111
X56:
	.dbline 502
; 	   	  	 ad_result_high = ad_result;
	movw R12,R2
L111:
	.dbline 503
; 	   	  if (ad_result < ad_result_low)
	lds R2,_ad_result
	lds R3,_ad_result+1
	cp R2,R14
	cpc R3,R15
	brsh L113
X57:
	.dbline 504
; 	   	  	 ad_result_low = ad_result;
	movw R14,R2
L113:
	.dbline 505
; 		  }
L109:
	.dbline 506
; 	   }
L107:
	.dbline 495
	ldi R24,99
	ldi R25,0
	cp R24,R10
	cpc R25,R11
	brge L106
X58:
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
	.dbline 512
; 
;    
;    WDR();
	wdr
	.dbline 515
;   
;    
;    mod_address = moduleAddress(slot_address);
	mov R24,R16
	subi R24,240    ; addi 16
	sts _mod_address,R24
	.dbline 516
;    ad_result_upper_dashboard = ad_result_upper;
	lds R2,_ad_result_upper
	sts _ad_result_upper_dashboard,R2
	.dbline 517
;    ad_result_lower_dashboard = ad_result_lower;
	lds R2,_ad_result_lower
	sts _ad_result_lower_dashboard,R2
	.dbline 519
;   
;  ALTERA_RESET(1000);
	ldi R16,1000
	ldi R17,3
	xcall _ALTERA_RESET
	.dbline 520
;  init_CS8416();
	xcall _init_CS8416
	.dbline 522
;  
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 523
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 524
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 525
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 526
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 527
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 528
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 529
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 531
;  
;  ALTERA_read();
	xcall _ALTERA_read
	.dbline 532
;  READ_DIP_SWITCHES();
	xcall _READ_DIP_SWITCHES
	.dbline 534
;  
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 535
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 536
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 537
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 538
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 539
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 540
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 541
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 542
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 543
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 544
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 545
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 547
; 
;  ALTERA_read();
	xcall _ALTERA_read
	.dbline 548
;  READ_DIP_SWITCHES();
	xcall _READ_DIP_SWITCHES
	xjmp L116
L115:
	.dbline 550
;  
;  while(ALTERA6 != 0xA8){
	.dbline 551
;    		wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 552
;    		wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 553
;    		wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 554
;    		wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 555
;    		wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 557
;  
;    		wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 558
;    		wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 559
;    		wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 560
;    		wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 561
;    		wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 563
;  
;    		ALTERA_read();
	xcall _ALTERA_read
	.dbline 564
;  		READ_DIP_SWITCHES();
	xcall _READ_DIP_SWITCHES
	.dbline 565
;  		}
L116:
	.dbline 550
	lds R24,_ALTERA6
	cpi R24,168
	brne L115
X59:
	.dbline 567
; 
;  if ((dip_switches & BIT6) != 0){ // OFF =1 
	lds R2,_dip_switches
	sbrs R2,6
	rjmp L118
X60:
	.dbline 567
	.dbline 568
;  	dip_switch_enabled = YES;
	ldi R24,1
	sts _dip_switch_enabled,R24
	.dbline 569
; 	}
	xjmp L119
L118:
	.dbline 571
;  else
;  	 dip_switch_enabled = NO;
	clr R2
	sts _dip_switch_enabled,R2
L119:
	.dbline 573
; 	 
;  if ((dip_switches & BIT7) != 0){
	lds R2,_dip_switches
	sbrs R2,7
	rjmp L120
X61:
	.dbline 573
	.dbline 574
;  	dashboard_enabled = YES;
	ldi R24,1
	sts _dashboard_enabled,R24
	.dbline 576
; 	//dip_switch_enabled = NO;
; 	}
	xjmp L121
L120:
	.dbline 578
;  else
;   	 dashboard_enabled = NO;
	clr R2
	sts _dashboard_enabled,R2
L121:
	.dbline 580
; 
;  WDR();
	wdr
	.dbline 593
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
; */
;    
;    DOLBY_DECODER_STATUS();
	xcall _DOLBY_DECODER_STATUS
	.dbline 595
;    
;    DATA_SETUP();
	xcall _DATA_SETUP
	.dbline 597
;    //CANinit();
;    CAN_setup();
	xcall _CAN_setup
	.dbline 599
;       
;    if (dip_switch_enabled == NO)
	lds R2,_dip_switch_enabled
	tst R2
	brne L122
X62:
	.dbline 600
;  	RESTORE_INFORMATION_EEPROM();
	xcall _RESTORE_INFORMATION_EEPROM
	xjmp L123
L122:
	.dbline 601
;    else{
	.dbline 603
;    	
;     mode = 0;
	clr R2
	sts _mode,R2
	.dbline 604
; 	if ((dip_switches & BIT0) == 0)
	lds R2,_dip_switches
	sbrc R2,0
	rjmp L124
X63:
	.dbline 605
; 	 	mode += 1;
	lds R24,_mode
	subi R24,255    ; addi 1
	sts _mode,R24
L124:
	.dbline 606
; 	if ((dip_switches & BIT1) == 0)
	lds R2,_dip_switches
	sbrc R2,1
	rjmp L126
X64:
	.dbline 607
; 	 	mode += 2;
	lds R24,_mode
	subi R24,254    ; addi 2
	sts _mode,R24
L126:
	.dbline 609
; 		
; 	if ((dip_switches & BIT3) == 0)
	lds R2,_dip_switches
	sbrc R2,3
	rjmp L128
X65:
	.dbline 610
; 		dialnorm_enable = YES;
	ldi R24,1
	sts _dialnorm_enable,R24
	xjmp L129
L128:
	.dbline 612
; 	else
; 	 	dialnorm_enable = NO;
	clr R2
	sts _dialnorm_enable,R2
L129:
	.dbline 614
; 	
; 	if ((dip_switches & BIT2) == 0)
	lds R2,_dip_switches
	sbrc R2,2
	rjmp L130
X66:
	.dbline 615
; 	 	downmix_type = LTRT;
	clr R2
	sts _downmix_type,R2
	xjmp L131
L130:
	.dbline 617
; 	else
; 	 	downmix_type = LORO;
	ldi R24,1
	sts _downmix_type,R24
L131:
	.dbline 619
; 	 
; 	reference_sel = 1;
	ldi R24,1
	sts _reference_sel,R24
	.dbline 620
; 	if ((dip_switches & BIT4) == 0)
	lds R2,_dip_switches
	sbrc R2,4
	rjmp L132
X67:
	.dbline 621
; 	   reference_sel += 2;
	subi R24,254    ; addi 2
	sts _reference_sel,R24
L132:
	.dbline 622
; 	if ((dip_switches & BIT5) == 0)
	lds R2,_dip_switches
	sbrc R2,5
	rjmp L134
X68:
	.dbline 623
; 	   reference_sel += 1;
	lds R24,_reference_sel
	subi R24,255    ; addi 1
	sts _reference_sel,R24
L134:
	.dbline 624
; 	if (reference_sel > REF2)
	ldi R24,3
	lds R2,_reference_sel
	cp R24,R2
	brsh L136
X69:
	.dbline 625
; 	   reference_sel = REF2;
	sts _reference_sel,R24
L136:
	.dbline 628
; 	   
; 	 
; 	}
L123:
	.dbline 630
; 	    
;    wait(1000);
	ldi R16,1000
	ldi R17,3
	xcall _wait
	.dbline 631
;    init_CS8416();
	xcall _init_CS8416
	.dbline 633
;  
;    CAN_TX;
	cbi 0xb,7
	xjmp L139
L138:
	.dbline 635
;    
;  while(1){
	.dbline 637
; 
;  	WDR();
	wdr
	.dbline 639
; 	
;     DOLBY_CAT552_AUDIO_ERROR_CHECK();
	xcall _DOLBY_CAT552_AUDIO_ERROR_CHECK
	.dbline 641
; 	
; 	if (dolby_audio_cat_error == YES){
	lds R24,_dolby_audio_cat_error
	cpi R24,1
	brne L141
X70:
	.dbline 641
	.dbline 642
; 	   dolby_audio_cat_error = NO;
	clr R2
	sts _dolby_audio_cat_error,R2
	.dbline 643
; 	   reset_enable = YES;
	ldi R24,1
	sts _reset_enable,R24
	.dbline 644
; 	   reset_counter = RESET_VECTOR_CONSTANT;
	ldi R24,100
	sts _reset_counter,R24
	.dbline 645
; 	   reset_552 = 0x00;
	sts _reset_552,R2
	.dbline 647
; 	   //ALTERA_SORT();
; 	   ALTERA_write();
	xcall _ALTERA_write
	.dbline 649
; 	   //ALTERA_read_write();
; 	   COM_ACTIVITY_LED_ON;
	sbi 0x5,6
	.dbline 650
; 	   }
L141:
	.dbline 652
; 		
; 	DEBOUNCE_fs();
	xcall _DEBOUNCE_fs
	.dbline 653
; 	DOLBY_DECODER_STATUS();
	xcall _DOLBY_DECODER_STATUS
	.dbline 654
; 	RESET_COUNTER();
	xcall _RESET_COUNTER
	.dbline 656
; 	
; 	WDR();
	wdr
	.dbline 658
; 	
; 	Astatus = CS8416_READ_LOCK_ALL();
	xcall _CS8416_READ_LOCK_ALL
	sts _Astatus,R16
	.dbline 659
; 	Astatus = INVERT_DATA(Astatus);
	xcall _INVERT_DATA
	mov R10,R16
	sts _Astatus,R10
	.dbline 661
; 	
; 	WDR();
	wdr
	.dbline 663
; 	
; 	ALTERA_TRANSLATE_UART0();
	xcall _ALTERA_TRANSLATE_UART0
	.dbline 665
; 	//ALTERA_SORT();
; 	ALTERA_write();
	xcall _ALTERA_write
	.dbline 667
; 	//ALTERA_read_write();	 			   		 // read data from sharc via ALTERA
; 	ALTERA_read();
	xcall _ALTERA_read
	.dbline 669
; 	
; 	WDR();
	wdr
	.dbline 671
; 	
; 	PROCESS_AUDIO_INFORMATION();
	xcall _PROCESS_AUDIO_INFORMATION
	.dbline 672
; 	PROCESS_AUDIO_FORMAT();
	xcall _PROCESS_AUDIO_FORMAT
	.dbline 673
; 	READ_DIP_SWITCHES();
	xcall _READ_DIP_SWITCHES
	.dbline 674
; 	REFRESH_LEDS();							       // refresh the front panel leds
	xcall _REFRESH_LEDS
	.dbline 676
; 	
; 	WDR();
	wdr
	.dbline 678
; 	
; 	CAN_FUNCTIONS();
	xcall _CAN_FUNCTIONS
	.dbline 680
; 	
; 	WDR();
	wdr
	.dbline 682
; 	
; 	if (save_settings){
	lds R2,_save_settings
	tst R2
	breq L143
X71:
	.dbline 682
	.dbline 683
; 	   save_settings = NO;
	clr R2
	sts _save_settings,R2
	.dbline 684
; 	   SAVE_INFORMATION_EEPROM();
	xcall _SAVE_INFORMATION_EEPROM
	.dbline 685
; 	   }
L143:
	.dbline 686
; 	}
L139:
	.dbline 635
	xjmp L138
X72:
	.dbline -2
L105:
	.dbline 0 ; func end
	adiw R28,4
	ret
	.dbsym l temp 1 c
	.dbsym r ad_result_low 14 I
	.dbsym r ad_result_high 12 I
	.dbsym l ad_result_sum 0 L
	.dbsym r samples 10 I
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6207A\Software\atmel\V102-N~1\v100w.c
_pfs::
	.blkb 1
	.dbsym e pfs _pfs c
_fs::
	.blkb 1
	.dbsym e fs _fs c
_pfs_flag::
	.blkb 1
	.dbsym e pfs_flag _pfs_flag c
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
