	.module v100w.c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\D6201B\atmel\v100\v100w.c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\D6201B\atmel\v100\v100w.c
_eq_pushbuttons::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\D6201B\atmel\v100\v100w.c
	.dbsym e eq_pushbuttons _eq_pushbuttons c
_pb::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\D6201B\atmel\v100\v100w.c
	.dbsym e pb _pb c
_eq_refresh::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\D6201B\atmel\v100\v100w.c
	.dbsym e eq_refresh _eq_refresh c
_output_switch1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\D6201B\atmel\v100\v100w.c
	.dbsym e output_switch1 _output_switch1 c
_output_switch2::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\D6201B\atmel\v100\v100w.c
	.dbsym e output_switch2 _output_switch2 c
_slot_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\D6201B\atmel\v100\v100w.c
	.dbsym e slot_address _slot_address c
_pslot_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\D6201B\atmel\v100\v100w.c
	.dbsym e pslot_address _pslot_address c
_mod_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\D6201B\atmel\v100\v100w.c
	.dbsym e mod_address _mod_address c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\D6201B\atmel\v100\v100w.c
	.dbfunc e port_init _port_init fV
	.even
_port_init::
	.dbline -1
	.dbline 72
; //ICC-AVR V7 
; // Target : AT90CAN128 VIA ATMEGA128 WIZARD
; // Crystal: 8.0000Mhz
; // PRODUCT: OPEN GEAR (D6201B)
; // DATE: FEBRUARY 13, 2008
; // VERSION: PROTOTYPE
; 
; #include "common.h"
; #include "Dashboard.h"
; 
; // CONSTANTS
; 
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
; unsigned char output_switch1 = OUTPUT1, output_switch2 = OUTPUT2;
; unsigned char dip_switches;
; 
; unsigned char slot_address = 0, pslot_address = 0;
; 
; unsigned char mod_address = 0;
; 
; extern unsigned char board_revision;
; 
; // PROTOTYPES
; 
; void port_init(void);
; void watchdog_init(void);
; void initialization(void);
; void REFRESH_LEDS(void);
; void DATA_INITIALIZATION(void);
; void READ_DIP_SWITCHES(void);
; 
; // from D6201A.c
; 
; extern void PROCESS_MODES(void);
; extern void PROCESS_EQ_PUSHBUTTONS(void);
; extern void TRANSLATE_EQ_PUSHBUTTONS(void);
; extern unsigned char READ_SWITCHES(void);
; extern void TRANSLATE_SWITCHES(unsigned char data);
; extern void DEBOUNCE_PUSHBUTTONS(void);
; 
; extern void ALTERA_RESET(unsigned int delay);//proto power up reset
; extern void ALTERA_write(void);	  	  		 //shift bits into altera
; extern void ALTERA_read(void);				 //shift 120 bits out store in altera1-18
; extern unsigned char read_data(void);		 //read byte from altera , used by altera read
; extern unsigned char read_data1(void);		 //read byte from altera , used by altera read
; extern unsigned char read_data2(void);		 //read byte from altera , used by altera read
; extern void write_data(unsigned char data_out);
; 
; /**************************************************/
; //  SUBROUTINES
; /**************************************************/
; void port_init(void)
; {
	.dbline 73
;  PORTA = 0xFF;
	ldi R24,255
	out 0x2,R24
	.dbline 74
;  DDRA  = 0x00;
	clr R2
	out 0x1,R2
	.dbline 76
;  
;  PORTB = 0xFF;
	out 0x5,R24
	.dbline 77
;  DDRB  = 0xFF;
	out 0x4,R24
	.dbline 79
;  
;  PORTC = 0xFF; //m103 output only
	out 0x8,R24
	.dbline 80
;  DDRC  = 0xFD;
	ldi R24,253
	out 0x7,R24
	.dbline 82
;  
;  PORTD = 0x7F;
	ldi R24,127
	out 0xb,R24
	.dbline 83
;  DDRD  = 0x80;
	ldi R24,128
	out 0xa,R24
	.dbline 85
;  
;  PORTE = 0xFF;
	ldi R24,255
	out 0xe,R24
	.dbline 86
;  DDRE  = 0xBB;
	ldi R24,187
	out 0xd,R24
	.dbline 88
;  
;  PORTF = 0xFF;
	ldi R24,255
	out 0x11,R24
	.dbline 89
;  DDRF  = 0x00;
	out 0x10,R2
	.dbline 91
;  
;  PORTG = 0xFF;
	out 0x14,R24
	.dbline 92
;  DDRG  = 0x00;
	out 0x13,R2
	.dbline -2
L3:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e watchdog_init _watchdog_init fV
	.even
_watchdog_init::
	.dbline -1
	.dbline 98
; }
; /***********************************************************/
; //Watchdog initialize
; // prescale: 16K 
; void watchdog_init(void)
; {
	.dbline 99
;  WDR(); //this prevents a timout on enabling
	wdr
	.dbline 100
;  WDTCR = 0x08; //WATCHDOG ENABLED - dont forget to issue WDRs
	ldi R24,8
	sts 96,R24
	.dbline -2
L4:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e initialization _initialization fV
	.even
_initialization::
	.dbline -1
	.dbline 105
; }
; /************************************************************/
; //call this routine to initialize all peripherals
; void initialization(void)
; {
	.dbline 107
;  //stop errant interrupts until set up
;  CLI(); //disable all interrupts
	cli
	.dbline 109
;  //XDIV  = 0x00; //xtal divider
;  XMCRA = 0x00; //external memory
	clr R2
	sts 116,R2
	.dbline 110
;  port_init();
	xcall _port_init
	.dbline 111
;  watchdog_init();
	xcall _watchdog_init
	.dbline 112
;  adc_init();
	xcall _adc_init
	.dbline 114
; 
;  MCUCR = 0x00;
	clr R2
	out 0x35,R2
	.dbline 115
;  EICRA = 0x00; //extended ext ints
	sts 105,R2
	.dbline 116
;  EICRB = 0x00; //extended ext ints
	sts 106,R2
	.dbline 117
;  EIMSK = 0x00;
	out 0x1d,R2
	.dbline 121
; 
; // TIMSK = 0x00; //timer interrupt sources
; // ETIMSK = 0x00; //extended timer interrupt sources
;  TIMSK0 = 0x00;  //the TIMSK and ETIMSK in M128 equivalents
	sts 110,R2
	.dbline 122
;  TIMSK1 = 0x00;
	sts 111,R2
	.dbline 123
;  TIMSK2 = 0x00;
	sts 112,R2
	.dbline 124
;  TIMSK3 = 0x00;
	sts 113,R2
	.dbline 126
;   
;  SEI(); //re-enable interrupts
	sei
	.dbline 129
;  //all peripherals are now initialized
;  
;  EEPROM_initialization();
	xcall _EEPROM_initialization
	.dbline -2
L5:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e DATA_INITIALIZATION _DATA_INITIALIZATION fV
	.even
_DATA_INITIALIZATION::
	.dbline -1
	.dbline 134
; 
; }
; /******************************************************/
; void DATA_INITIALIZATION(void)
; {
	.dbline 138
;  //CS8416_RS1_LOW;		  // take CS8416-1 into of reset
;  //CS8416_RS2_LOW;		  // take CS8416-2 into of reset
; 
;  LOCK1_LED_OFF;
	cbi 0xe,0
	.dbline 139
;  NO_LOCK1_LED_OFF;
	cbi 0xe,1
	.dbline 140
;  LOCK2_LED_OFF;
	cbi 0xe,4
	.dbline 141
;  NO_LOCK2_LED_OFF;
	cbi 0xe,5
	.dbline 142
;  REF1_LED_OFF;
	cbi 0x5,2
	.dbline 143
;  REF2_LED_OFF;
	cbi 0x5,3
	.dbline 144
;  EQ1_LED_OFF;
	cbi 0xe,3
	.dbline 145
;  EQ2_LED_OFF;
	cbi 0xe,7
	.dbline 146
;  COM_ACTIVITY_LED_OFF;
	cbi 0x5,0
	.dbline 147
;  COM_ERROR_LED_OFF;
	cbi 0x5,1
	.dbline -2
L6:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e READ_DIP_SWITCHES _READ_DIP_SWITCHES fV
	.even
_READ_DIP_SWITCHES::
	.dbline -1
	.dbline 153
; }
; /********************************************************/
; void READ_DIP_SWITCHES(void)
; //Because Dashboard can override these settings only acknowledge
; //a state change in jumpers.
; {
	.dbline 154
;  dip_switches = MIRROR(DIP_SWITCHES_PIN);
	in R16,0x0
	xcall _MIRROR
	sts _dip_switches,R16
	.dbline -2
L7:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e REFRESH_LEDS _REFRESH_LEDS fV
	.even
_REFRESH_LEDS::
	.dbline -1
	.dbline 158
; }
; /********************************************************/
; void REFRESH_LEDS(void)
; {
	.dbline 159
;  if (input1 == ACTIVE){
	lds R24,_input1
	cpi R24,1
	brne L9
X0:
	.dbline 159
	.dbline 160
;   if ((Astatus & BIT0) != 0){
	lds R2,_Astatus
	sbrs R2,0
	rjmp L11
X1:
	.dbline 160
	.dbline 161
;  	LOCK1_LED_ON;
	sbi 0xe,0
	.dbline 162
; 	NO_LOCK1_LED_OFF;
	cbi 0xe,1
	.dbline 163
; 	aes1_lock = YES;
	ldi R24,1
	sts _aes1_lock,R24
	.dbline 164
; 	}
	xjmp L12
L11:
	.dbline 165
;   else{
	.dbline 166
;  	  LOCK1_LED_OFF;
	cbi 0xe,0
	.dbline 167
;    	  NO_LOCK1_LED_ON;
	sbi 0xe,1
	.dbline 168
; 	  aes1_lock = NO;
	clr R2
	sts _aes1_lock,R2
	.dbline 169
; 	  }
L12:
	.dbline 171
;    
;   if (eq1_active == YES)
	lds R24,_eq1_active
	cpi R24,1
	brne L13
X2:
	.dbline 172
;   	EQ1_LED_ON;
	sbi 0xe,3
	xjmp L10
L13:
	.dbline 174
;   else
;   	 EQ1_LED_OFF;
	cbi 0xe,3
	.dbline 175
;   }
	xjmp L10
L9:
	.dbline 176
;  else{
	.dbline 177
;   LOCK1_LED_OFF;
	cbi 0xe,0
	.dbline 178
;   NO_LOCK1_LED_OFF;
	cbi 0xe,1
	.dbline 179
;   EQ1_LED_OFF;
	cbi 0xe,3
	.dbline 180
;   }  
L10:
	.dbline 183
;   
; #ifdef AES2_AVAILABLE
;  if (input2 == ACTIVE){
	lds R24,_input2
	cpi R24,1
	brne L15
X3:
	.dbline 183
	.dbline 184
;   if ((Astatus & BIT1) != 0){
	lds R2,_Astatus
	sbrs R2,1
	rjmp L17
X4:
	.dbline 184
	.dbline 185
;  	LOCK2_LED_ON;
	sbi 0xe,4
	.dbline 186
; 	NO_LOCK2_LED_OFF;
	cbi 0xe,5
	.dbline 187
; 	aes2_lock = YES;
	ldi R24,1
	sts _aes2_lock,R24
	.dbline 188
; 	}
	xjmp L18
L17:
	.dbline 189
;   else{
	.dbline 190
;  	  LOCK2_LED_OFF;
	cbi 0xe,4
	.dbline 191
;    	  NO_LOCK2_LED_ON;
	sbi 0xe,5
	.dbline 192
; 	  aes2_lock = NO;
	clr R2
	sts _aes2_lock,R2
	.dbline 193
; 	  }
L18:
	.dbline 195
;    
;   if (eq2_active == YES)
	lds R24,_eq2_active
	cpi R24,1
	brne L19
X5:
	.dbline 196
;   	EQ2_LED_ON;
	sbi 0xe,7
	xjmp L16
L19:
	.dbline 198
;   else
;   	 EQ2_LED_OFF;
	cbi 0xe,7
	.dbline 199
;   }
	xjmp L16
L15:
	.dbline 200
;  else{
	.dbline 201
;   LOCK2_LED_OFF;
	cbi 0xe,4
	.dbline 202
;   NO_LOCK2_LED_OFF;
	cbi 0xe,5
	.dbline 203
;   EQ2_LED_OFF;
	cbi 0xe,7
	.dbline 204
;   }  
L16:
	.dbline -2
L8:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e main _main fV
	.even
_main::
	.dbline -1
	.dbline 211
; #endif
; }
; /****************************************************/
; // MAIN
; /****************************************************/
; void main()
; {
	.dbline 212
;  initialization();
	xcall _initialization
	.dbline 213
;  DATA_INITIALIZATION();
	xcall _DATA_INITIALIZATION
	.dbline 215
;  
;  CAN_RX;
	sbi 0xb,7
	.dbline 217
;  
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 218
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 219
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 220
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 221
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 223
;  
;  ALTERA_RESET(1000);
	ldi R16,1000
	ldi R17,3
	xcall _ALTERA_RESET
	.dbline 226
;  //ALTERA_RESET_PORT |= altera_reset;	   	 // altera in reset
;   
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 227
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 228
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 229
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 230
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 232
;  
;  init_CS8416();
	xcall _init_CS8416
	.dbline 237
;  
;  
;  //ALTERA_RESET_PORT &= ~altera_reset;	// altera out of reset
; 
;  WDR();
	wdr
	.dbline 238
;  READ_DIP_SWITCHES();
	xcall _READ_DIP_SWITCHES
	.dbline 240
;  
;  if ((dip_switches & BIT6) != 0){ // OFF =1 
	lds R2,_dip_switches
	sbrs R2,6
	rjmp L22
X6:
	.dbline 240
	.dbline 241
;  	dip_switch_enabled = YES;
	ldi R24,1
	sts _dip_switch_enabled,R24
	.dbline 242
; 	}
	xjmp L23
L22:
	.dbline 244
;  else
;  	 dip_switch_enabled = NO;
	clr R2
	sts _dip_switch_enabled,R2
L23:
	.dbline 246
; 	 
;  if ((dip_switches & BIT7) != 0){
	lds R2,_dip_switches
	sbrs R2,7
	rjmp L24
X7:
	.dbline 246
	.dbline 247
;  	dashboard_enabled = YES;
	ldi R24,1
	sts _dashboard_enabled,R24
	.dbline 249
; 	//dip_switch_enabled = NO;
; 	}
	xjmp L27
L24:
	.dbline 251
;  else
;   	 dashboard_enabled = NO;
	clr R2
	sts _dashboard_enabled,R2
	xjmp L27
L26:
	.dbline 253
;   
;  while (counter != 0){
	.dbline 254
;  	   WDR();
	wdr
	.dbline 255
; 	   AD_CONVERTER_SETUP();
	xcall _AD_CONVERTER_SETUP
	.dbline 256
; 	   slot_address = ADDRESS_TABLE(ad_result);
	lds R16,_ad_result
	lds R17,_ad_result+1
	xcall _ADDRESS_TABLE
	sts _slot_address,R16
	.dbline 258
; 		
; 	   if (slot_address != pslot_address)
	lds R2,_pslot_address
	cp R16,R2
	breq L29
X8:
	.dbline 259
; 		   counter = COUNTER_CONSTANT;
	ldi R24,100
	sts _counter,R24
L29:
	.dbline 260
; 	   pslot_address = slot_address;
	lds R2,_slot_address
	sts _pslot_address,R2
	.dbline 261
; 	   }
L27:
	.dbline 253
	lds R2,_counter
	tst R2
	brne L26
X9:
	.dbline 264
; 
;    
;    WDR();
	wdr
	.dbline 267
;    
;    //slot_address = 10;
;    mod_address = moduleAddress(slot_address);
	lds R24,_slot_address
	subi R24,240    ; addi 16
	sts _mod_address,R24
	.dbline 268
;    DATA_SETUP();
	xcall _DATA_SETUP
	.dbline 269
;    CANinit();
	xcall _CANinit
	.dbline 270
;    CAN_TX;
	cbi 0xb,7
	.dbline 272
;    
;    if (dip_switch_enabled == NO)
	lds R2,_dip_switch_enabled
	tst R2
	brne L31
X10:
	.dbline 273
;  	  RESTORE_INFORMATION_EEPROM();
	xcall _RESTORE_INFORMATION_EEPROM
	xjmp L32
L31:
	.dbline 274
;    else{
	.dbline 275
;       mode = 0;
	clr R2
	sts _mode,R2
	.dbline 277
; 	  
;    if ((dip_switches & BIT0) == 0)
	lds R2,_dip_switches
	sbrc R2,0
	rjmp L33
X11:
	.dbline 278
;    	  mode += 2;
	lds R24,_mode
	subi R24,254    ; addi 2
	sts _mode,R24
L33:
	.dbline 280
;    
;    if ((dip_switches & BIT1) == 0)
	lds R2,_dip_switches
	sbrc R2,1
	rjmp L35
X12:
	.dbline 281
;    	  mode += 1;
	lds R24,_mode
	subi R24,255    ; addi 1
	sts _mode,R24
L35:
	.dbline 283
;    
;    if (mode >= 2)
	lds R24,_mode
	cpi R24,2
	brlo L37
X13:
	.dbline 284
;    	  mode = 2;
	ldi R24,2
	sts _mode,R24
L37:
	.dbline 286
; 	  
;    if ((dip_switches & BIT2) == 0)
	lds R2,_dip_switches
	sbrc R2,2
	rjmp L39
X14:
	.dbline 287
;    	  tone_generation1 = YES;
	ldi R24,1
	sts _tone_generation1,R24
	xjmp L40
L39:
	.dbline 289
;    else
;    	   tone_generation1 = NO;
	clr R2
	sts _tone_generation1,R2
L40:
	.dbline 291
;    
;    if ((dip_switches & BIT3) == 0)
	lds R2,_dip_switches
	sbrc R2,3
	rjmp L41
X15:
	.dbline 292
;    	  tone_generation2 = YES;
	ldi R24,1
	sts _tone_generation2,R24
	xjmp L42
L41:
	.dbline 294
;    else
;    	   tone_generation2 = NO;
	clr R2
	sts _tone_generation2,R2
L42:
	.dbline 296
;       
;    }
L32:
	.dbline 298
; 
;   ALTERA_write();
	xcall _ALTERA_write
	xjmp L44
L43:
	.dbline 300
; 	  
;  while(1){
	.dbline 304
;    	 	
; 		// These are routines that deal with the CS8416
; 		
; 		WDR();
	wdr
	.dbline 306
; 		
; 		Astatus = CS8416_READ_LOCK_ALL();
	xcall _CS8416_READ_LOCK_ALL
	sts _Astatus,R16
	.dbline 307
; 		Astatus = INVERT_DATA(Astatus);
	xcall _INVERT_DATA
	mov R10,R16
	sts _Astatus,R10
	.dbline 311
; 		
; 		// These board specific routines
; 		
; 		WDR();
	wdr
	.dbline 313
; 		
; 		PROCESS_EQ_PUSHBUTTONS();
	xcall _PROCESS_EQ_PUSHBUTTONS
	.dbline 314
; 		PROCESS_MODES();
	xcall _PROCESS_MODES
	.dbline 315
; 		READ_DIP_SWITCHES();
	xcall _READ_DIP_SWITCHES
	.dbline 316
; 		REFRESH_LEDS();
	xcall _REFRESH_LEDS
	.dbline 318
; 		
; 		WDR();
	wdr
	.dbline 321
; 		
; 		// Write data to ALTERA
; 		ALTERA_write();  	 // write data to altera
	xcall _ALTERA_write
	.dbline 325
; 		// Read data from ALTERA
; 		//ALTERA_read();	 // read data from altera (6 bytes)
; 		
; 		WDR();
	wdr
	.dbline 327
; 				
; 		CAN_FUNCTIONS();
	xcall _CAN_FUNCTIONS
	.dbline 329
; 		
; 		if (save_settings){
	lds R2,_save_settings
	tst R2
	breq L46
X16:
	.dbline 329
	.dbline 330
; 	   	   save_settings = NO;
	clr R2
	sts _save_settings,R2
	.dbline 331
; 	   	   SAVE_INFORMATION_EEPROM();
	xcall _SAVE_INFORMATION_EEPROM
	.dbline 332
; 	   	   }
L46:
	.dbline 334
; 		 
; 		}
L44:
	.dbline 300
	xjmp L43
X17:
	.dbline -2
L21:
	.dbline 0 ; func end
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\D6201B\atmel\v100\v100w.c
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
