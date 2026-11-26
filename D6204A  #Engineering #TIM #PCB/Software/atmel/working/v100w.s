	.module v100w.c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\working\v100w.c
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\working\v100w.c
_eq_pushbuttons::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\working\v100w.c
	.dbsym e eq_pushbuttons _eq_pushbuttons c
_pb::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\working\v100w.c
	.dbsym e pb _pb c
_eq_refresh::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\working\v100w.c
	.dbsym e eq_refresh _eq_refresh c
_slot_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\working\v100w.c
	.dbsym e slot_address _slot_address c
_pslot_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\working\v100w.c
	.dbsym e pslot_address _pslot_address c
_mod_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\working\v100w.c
	.dbsym e mod_address _mod_address c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\working\v100w.c
	.dbfunc e wait _wait fV
;           time -> R16,R17
	.even
_wait::
	.dbline -1
	.dbline 67
; //ICC-AVR V7 
; // Target : AT90CAN128 VIA ATMEGA128 WIZARD
; // Crystal: 8.0000Mhz
; // PRODUCT: OPEN GEAR (D6204A) ISSUE 1
; // DATE: OCTOBER 4, 2007
; // VERSION: PROTOTYPE
; 
; #include "common.h"
; #include "D6204A.h"
; #include "OpenGear.h"
; #include "CAN.h"
; #include "Dashboard.h"
; 
; // CONSTANTS
; 
; #define BIT_COUNTER  	8
; //#define LOCK_COUNTER 	200
; #define LOCK_COUNTER 	25
; 
; //#define DEBUG
; 
; #define MODE1				 1  // OUT1 = IN1, OUT2 = IN1
; #define MODE2				 2	// OUT1 = IN2, OUT2 = IN2
; #define MODE3				 3	// OUT1 = IN1, OUT2 = IN2
; #define MODE4				 4	// OUT1 = REF1, OUT2 = REF1
; #define MODE5				 5	// OUT1 = REF2, OUT2 = REF2
; #define MODE6				 6	// INVALID ERROR
; 
; 
; // DECLARATIONS
; 
; unsigned char eq_pushbuttons = 0;
; 
; unsigned char pb_release, pb_counter;
; unsigned char pushbuttons, pb=NO, eq_refresh = NO;
; 
; unsigned char dip_switches;
; 
; unsigned char slot_address = 0, pslot_address = 0;
; 
; unsigned char mod_address = 0;
; 
; extern unsigned char board_revision;
; unsigned char cal_switch1, cal_switch2, cal_switch3;
; extern unsigned char save_settings;
; 
; // PROTOTYPES
; 
; void port_init(void);
; void watchdog_init(void);
; void initialization(void);
; void wait(int time);
; void REFRESH_LEDS(void);
; void DATA_INITIALIZATION(void);
; void PROCESS_AUDIO_INFORMATION(void);
; unsigned char MIRROR(unsigned char data);
; unsigned char INVERT_DATA(unsigned char data);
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
	xjmp L5
L4:
	.dbline 68
; 	while(time){
	.dbline 69
; 		WDR();
	wdr
	.dbline 70
; 		time--;
	subi R16,1
	sbci R17,0
	.dbline 71
; 		}
L5:
	.dbline 68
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
	.dbline 76
; 			  
; }	 
; /**************************************************/
; void port_init(void)
; {
	.dbline 77
;  PORTA = 0xFF;
	ldi R24,255
	out 0x2,R24
	.dbline 78
;  DDRA  = 0x00;
	clr R2
	out 0x1,R2
	.dbline 80
;  
;  PORTB = 0x00;
	out 0x5,R2
	.dbline 81
;  DDRB  = 0xFF;
	out 0x4,R24
	.dbline 83
;  
;  PORTC = 0x3F; //m103 output only
	ldi R24,63
	out 0x8,R24
	.dbline 84
;  DDRC  = 0xFD;
	ldi R24,253
	out 0x7,R24
	.dbline 86
;  
;  PORTD = 0x0F;
	ldi R24,15
	out 0xb,R24
	.dbline 87
;  DDRD  = 0x90;
	ldi R24,144
	out 0xa,R24
	.dbline 89
;  
;  PORTE = 0xFF;
	ldi R24,255
	out 0xe,R24
	.dbline 90
;  DDRE  = 0xFB;
	ldi R24,251
	out 0xd,R24
	.dbline 92
;  
;  PORTF = 0xFF;
	ldi R24,255
	out 0x11,R24
	.dbline 93
;  DDRF  = 0x00;
	out 0x10,R2
	.dbline 95
;  
;  PORTG = 0xFF;
	out 0x14,R24
	.dbline 96
;  DDRG  = 0x01;
	ldi R24,1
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
	.dbline 102
; }
; /***********************************************************/
; //Watchdog initialize
; // prescale: 16K 
; void watchdog_init(void)
; {
	.dbline 103
;  WDR(); //this prevents a timout on enabling
	wdr
	.dbline 104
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
	.dbline 109
; }
; /************************************************************/
; //call this routine to initialize all peripherals
; void initialization(void)
; {
	.dbline 111
;  //stop errant interrupts until set up
;  CLI(); //disable all interrupts
	cli
	.dbline 113
;  //XDIV  = 0x00; //xtal divider
;  XMCRA = 0x00; //external memory
	clr R2
	sts 116,R2
	.dbline 114
;  port_init();
	xcall _port_init
	.dbline 115
;  watchdog_init();
	xcall _watchdog_init
	.dbline 116
;  adc_init();
	xcall _adc_init
	.dbline 118
; 
;  MCUCR = 0x00;
	clr R2
	out 0x35,R2
	.dbline 119
;  EICRA = 0x00; //extended ext ints
	sts 105,R2
	.dbline 120
;  EICRB = 0x00; //extended ext ints
	sts 106,R2
	.dbline 121
;  EIMSK = 0x00;
	out 0x1d,R2
	.dbline 125
; 
; // TIMSK = 0x00; //timer interrupt sources
; // ETIMSK = 0x00; //extended timer interrupt sources
;  TIMSK0 = 0x00;  //the TIMSK and ETIMSK in M128 equivalents
	sts 110,R2
	.dbline 126
;  TIMSK1 = 0x00;
	sts 111,R2
	.dbline 127
;  TIMSK2 = 0x00;
	sts 112,R2
	.dbline 128
;  TIMSK3 = 0x00;
	sts 113,R2
	.dbline 130
;   
;  SEI(); //re-enable interrupts
	sei
	.dbline 133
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
	.dbline 138
; 
; }
; /******************************************************/
; void DATA_INITIALIZATION(void)
; {
	.dbline 142
; // CS8416_RS1_LOW;		  // take CS8416-1 into of reset
; // CS8416_RS2_LOW;		  // take CS8416-2 into of reset
; 
;  LOCK_LED_ON;
	sbi 0xe,0
	.dbline 143
;  NO_LOCK_LED_OFF;
	cbi 0xe,1
	.dbline 144
;  EQ_LED_OFF;
	cbi 0xe,3
	.dbline 145
;  COM_ACTIVITY_LED_OFF;
	cbi 0xe,4
	.dbline 146
;  COM_ERROR_LED_OFF;
	cbi 0xe,5
	.dbline -2
L10:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e READ_DIP_SWITCHES _READ_DIP_SWITCHES fV
	.even
_READ_DIP_SWITCHES::
	.dbline -1
	.dbline 152
; }
; /********************************************************/
; void READ_DIP_SWITCHES(void)
; //Because Dashboard can override these settings only acknowledge
; //a state change in jumpers.
; {
	.dbline 153
;  dip_switches = MIRROR(DIP_SWITCHES_PIN);
	in R16,0x0
	xcall _MIRROR
	sts _dip_switches,R16
	.dbline -2
L11:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e REFRESH_LEDS _REFRESH_LEDS fV
	.even
_REFRESH_LEDS::
	.dbline -1
	.dbline 157
; }
; /********************************************************/
; void REFRESH_LEDS(void)
; {
	.dbline 158
;  if ((Astatus & BIT0) != 0){
	lds R2,_Astatus
	sbrs R2,0
	rjmp L13
X1:
	.dbline 158
	.dbline 159
;  	LOCK_LED_ON;
	sbi 0xe,0
	.dbline 160
; 	NO_LOCK_LED_OFF;
	cbi 0xe,1
	.dbline 161
; 	aes1_lock = YES;
	ldi R24,1
	sts _aes1_lock,R24
	.dbline 162
; 	}
	xjmp L14
L13:
	.dbline 163
;  else{
	.dbline 164
;  	  LOCK_LED_OFF;
	cbi 0xe,0
	.dbline 165
;    	  NO_LOCK_LED_ON;
	sbi 0xe,1
	.dbline 166
; 	  aes1_lock = NO;
	clr R2
	sts _aes1_lock,R2
	.dbline 167
; 	  }
L14:
	.dbline 169
;    
;  if (eq1_active == YES)
	lds R24,_eq1_active
	cpi R24,1
	brne L15
X2:
	.dbline 170
;   	EQ_LED_ON;
	sbi 0xe,3
	xjmp L16
L15:
	.dbline 172
;  else
;   	 EQ_LED_OFF;
	cbi 0xe,3
L16:
	.dbline -2
L12:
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
	.dbline 188
; 	
; }
; /*************************************************************************
; void PROCESS_AUDIO_INFORMATION(void)
; {
;  if ((Astatus & BIT0) != 0)  //AES 1 LOCKED
;  	aes1_lock = YES;
;  else
;     aes1_lock = NO;
;  
;  }
; /*****************************************************/
; // USEFUL SUBROUTINES
; /*****************************************************/
; unsigned char INVERT_DATA(unsigned char data)
; {
	.dbline 191
;  unsigned char i;
;  
;  i = data ^ 0xFF;				   //invert data
	ldi R24,255
	ldi R25,0
	mov R10,R16
	clr R11
	eor R10,R24
	eor R11,R25
	.dbline 193
; 
;  return i;
	mov R16,R10
	.dbline -2
L17:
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
	.dbline 197
; }  
; /*****************************************************************/
; unsigned char MIRROR(unsigned char data)
; {
	.dbline 200
;  unsigned char data1;
;  
;  if ((data & BIT0) == 0)	  // moving bit 0
	sbrc R16,0
	rjmp L19
X3:
	.dbline 201
;  	data1 &= ~BIT7;
	andi R20,127
	xjmp L20
L19:
	.dbline 203
;  else
;  	data1 |= BIT7;
	ori R20,128
L20:
	.dbline 205
; 
;  if ((data & BIT1) == 0)	  // moving bit 1
	sbrc R16,1
	rjmp L21
X4:
	.dbline 206
;  	data1 &= ~BIT6;
	andi R20,191
	xjmp L22
L21:
	.dbline 208
;  else
;  	data1 |= BIT6;
	ori R20,64
L22:
	.dbline 210
; 	
;  if ((data & BIT2) == 0)	  // moving bit 2
	sbrc R16,2
	rjmp L23
X5:
	.dbline 211
;  	data1 &= ~BIT5;
	andi R20,223
	xjmp L24
L23:
	.dbline 213
;  else
;  	data1 |= BIT5;
	ori R20,32
L24:
	.dbline 215
; 	
;  if ((data & BIT3) == 0)	  // moving bit 3
	sbrc R16,3
	rjmp L25
X6:
	.dbline 216
;  	data1 &= ~BIT4;
	andi R20,239
	xjmp L26
L25:
	.dbline 218
;  else
;  	data1 |= BIT4;
	ori R20,16
L26:
	.dbline 220
; 
;  if ((data & BIT4) == 0)	  // moving bit 4
	sbrc R16,4
	rjmp L27
X7:
	.dbline 221
;  	data1 &= ~BIT3;
	andi R20,247
	xjmp L28
L27:
	.dbline 223
;  else
;  	data1 |= BIT3;
	ori R20,8
L28:
	.dbline 225
; 	
;  if ((data & BIT5) == 0)	  // moving bit 5
	sbrc R16,5
	rjmp L29
X8:
	.dbline 226
;  	data1 &= ~BIT2;
	andi R20,251
	xjmp L30
L29:
	.dbline 228
;  else
;  	data1 |= BIT2;
	ori R20,4
L30:
	.dbline 230
; 
; if ((data & BIT6) == 0)	  	  // moving bit 6
	sbrc R16,6
	rjmp L31
X9:
	.dbline 231
;  	data1 &= ~BIT1;
	andi R20,253
	xjmp L32
L31:
	.dbline 233
;  else
;  	data1 |= BIT1;
	ori R20,2
L32:
	.dbline 235
; 
;  if ((data & BIT7) == 0)	  // moving bit 7
	sbrc R16,7
	rjmp L33
X10:
	.dbline 236
;  	data1 &= ~BIT0;
	andi R20,254
	xjmp L34
L33:
	.dbline 238
;  else
;  	data1 |= BIT0;
	ori R20,1
L34:
	.dbline 240
; 	
;  return data1;
	mov R16,R20
	.dbline -2
L18:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r data1 20 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e main _main fV
	.even
_main::
	.dbline -1
	.dbline 246
; }
; /****************************************************/
; // MAIN
; /****************************************************/
; void main()
; {
	.dbline 247
;  initialization();
	xcall _initialization
	.dbline 248
;  DATA_INITIALIZATION();
	xcall _DATA_INITIALIZATION
	.dbline 250
;  
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 251
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 252
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 253
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 254
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 256
;  
;  ALTERA_RESET(1000);
	ldi R16,1000
	ldi R17,3
	xcall _ALTERA_RESET
	.dbline 258
;  
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 259
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 260
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 261
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 262
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 264
;  
;  init_CS8416();
	xcall _init_CS8416
	.dbline 265
;  AK4396_RESET(1000);
	ldi R16,1000
	ldi R17,3
	xcall _AK4396_RESET
	.dbline 267
;  
;  READ_DIP_SWITCHES();
	xcall _READ_DIP_SWITCHES
	.dbline 269
;  
;  if ((dip_switches & BIT6) == 0){ // OFF =1 
	lds R2,_dip_switches
	sbrc R2,6
	rjmp L36
X11:
	.dbline 269
	.dbline 270
;  	dip_switch_enabled = YES;
	ldi R24,1
	sts _dip_switch_enabled,R24
	.dbline 271
; 	}
	xjmp L37
L36:
	.dbline 273
;  else
;  	 dip_switch_enabled = NO;
	clr R2
	sts _dip_switch_enabled,R2
L37:
	.dbline 275
; 	 
;  if ((dip_switches & BIT7) != 0){
	lds R2,_dip_switches
	sbrs R2,7
	rjmp L38
X12:
	.dbline 275
	.dbline 276
;  	dashboard_enabled = YES;
	ldi R24,1
	sts _dashboard_enabled,R24
	.dbline 277
; 	dip_switch_enabled = NO;
	clr R2
	sts _dip_switch_enabled,R2
	.dbline 278
; 	}
	xjmp L39
L38:
	.dbline 280
;  else
;   	 dashboard_enabled = NO;
	clr R2
	sts _dashboard_enabled,R2
L39:
	.dbline 282
; 	 
;  WDR();
	wdr
	xjmp L41
L40:
	.dbline 284
;   
;  while (counter != 0){
	.dbline 285
;  	   WDR();
	wdr
	.dbline 286
; 	   AD_CONVERTER_SETUP();
	xcall _AD_CONVERTER_SETUP
	.dbline 287
; 	   slot_address = ADDRESS_TABLE(ad_result);
	lds R16,_ad_result
	lds R17,_ad_result+1
	xcall _ADDRESS_TABLE
	sts _slot_address,R16
	.dbline 289
; 		
; 	   if (slot_address != pslot_address)
	lds R2,_pslot_address
	cp R16,R2
	breq L43
X13:
	.dbline 290
; 		   counter = COUNTER_CONSTANT;
	ldi R24,3
	sts _counter,R24
L43:
	.dbline 291
; 	   pslot_address = slot_address;
	lds R2,_slot_address
	sts _pslot_address,R2
	.dbline 292
; 	   }
L41:
	.dbline 284
	lds R2,_counter
	tst R2
	brne L40
X14:
	.dbline 295
; 	   
; 	   //slot_address = 20;
; 	   mod_address = moduleAddress(slot_address);
	lds R24,_slot_address
	subi R24,240    ; addi 16
	sts _mod_address,R24
	.dbline 296
; 	   CANinit();
	xcall _CANinit
	.dbline 297
;  	   DATA_SETUP();
	xcall _DATA_SETUP
	.dbline 299
; 
; 	   RESTORE_INFORMATION_EEPROM();
	xcall _RESTORE_INFORMATION_EEPROM
	.dbline 301
; 	   
; 	   wait(1000);
	ldi R16,1000
	ldi R17,3
	xcall _wait
	.dbline 303
; 	      
;    	   REFRESH_AK4396();
	xcall _REFRESH_AK4396
	xjmp L46
L45:
	.dbline 305
; 	
;  while(1){
	.dbline 309
;    	 	
; 		// These are routines that deal with the CS8416
; 		
; 		WDR();
	wdr
	.dbline 311
; 		
; 		Astatus = CS8416_READ_LOCK_ALL();
	xcall _CS8416_READ_LOCK_ALL
	sts _Astatus,R16
	.dbline 312
; 		Astatus = INVERT_DATA(Astatus);
	xcall _INVERT_DATA
	mov R10,R16
	sts _Astatus,R10
	.dbline 314
; 		
; 		WDR();
	wdr
	.dbline 316
; 		
; 		PROCESS_EQ_PUSHBUTTONS();
	xcall _PROCESS_EQ_PUSHBUTTONS
	.dbline 317
; 		PROCESS_MODES();
	xcall _PROCESS_MODES
	.dbline 318
; 		READ_DIP_SWITCHES();
	xcall _READ_DIP_SWITCHES
	.dbline 319
; 		REFRESH_LEDS();
	xcall _REFRESH_LEDS
	.dbline 321
; 		
; 		WDR();
	wdr
	.dbline 324
; 		
; 		// Write data to ALTERA
; 		ALTERA_write();  	 // write data to altera
	xcall _ALTERA_write
	.dbline 326
; 		
; 		WDR();
	wdr
	.dbline 328
; 				
; 		CAN_FUNCTIONS();
	xcall _CAN_FUNCTIONS
	.dbline 330
; 		
; 		if (save_settings){
	lds R2,_save_settings
	tst R2
	breq L48
X15:
	.dbline 330
	.dbline 331
; 	   	   save_settings = NO;
	clr R2
	sts _save_settings,R2
	.dbline 332
; 	   	   SAVE_INFORMATION_EEPROM();
	xcall _SAVE_INFORMATION_EEPROM
	.dbline 333
; 	   	   }
L48:
	.dbline 334
; 		}
L46:
	.dbline 305
	xjmp L45
X16:
	.dbline -2
L35:
	.dbline 0 ; func end
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\working\v100w.c
_cal_switch3::
	.blkb 1
	.dbsym e cal_switch3 _cal_switch3 c
_cal_switch2::
	.blkb 1
	.dbsym e cal_switch2 _cal_switch2 c
_cal_switch1::
	.blkb 1
	.dbsym e cal_switch1 _cal_switch1 c
_pushbuttons::
	.blkb 1
	.dbsym e pushbuttons _pushbuttons c
_pb_counter::
	.blkb 1
	.dbsym e pb_counter _pb_counter c
_pb_release::
	.blkb 1
	.dbsym e pb_release _pb_release c
_dip_switches::
	.blkb 1
	.dbsym e dip_switches _dip_switches c
; }
; 
