	.module v100w.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\D62XX\D6201\D6201A\Software\atmel\v104\v100w.c
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\D62XX\D6201\D6201A\Software\atmel\v104\v100w.c
_eq_pushbuttons::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\D62XX\D6201\D6201A\Software\atmel\v104\v100w.c
	.dbsym e eq_pushbuttons _eq_pushbuttons c
_pb::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\D62XX\D6201\D6201A\Software\atmel\v104\v100w.c
	.dbsym e pb _pb c
_eq_refresh::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\D62XX\D6201\D6201A\Software\atmel\v104\v100w.c
	.dbsym e eq_refresh _eq_refresh c
_select1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\D62XX\D6201\D6201A\Software\atmel\v104\v100w.c
	.dbsym e select1 _select1 c
_select2::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\D62XX\D6201\D6201A\Software\atmel\v104\v100w.c
	.dbsym e select2 _select2 c
_pselect1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\D62XX\D6201\D6201A\Software\atmel\v104\v100w.c
	.dbsym e pselect1 _pselect1 c
_pselect2::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\D62XX\D6201\D6201A\Software\atmel\v104\v100w.c
	.dbsym e pselect2 _pselect2 c
_output_switch1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\D62XX\D6201\D6201A\Software\atmel\v104\v100w.c
	.dbsym e output_switch1 _output_switch1 c
_output_switch2::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\D62XX\D6201\D6201A\Software\atmel\v104\v100w.c
	.dbsym e output_switch2 _output_switch2 c
_slot_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\D62XX\D6201\D6201A\Software\atmel\v104\v100w.c
	.dbsym e slot_address _slot_address c
_pslot_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\D62XX\D6201\D6201A\Software\atmel\v104\v100w.c
	.dbsym e pslot_address _pslot_address c
_mod_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\D62XX\D6201\D6201A\Software\atmel\v104\v100w.c
	.dbsym e mod_address _mod_address c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\D62XX\D6201\D6201A\Software\atmel\v104\v100w.c
	.dbfunc e port_init _port_init fV
	.even
_port_init::
	.dbline -1
	.dbline 75
; //ICC-AVR V7 
; // Target : AT90CAN128 VIA ATMEGA128 WIZARD
; // Crystal: 8.0000Mhz
; // PRODUCT: OPEN GEAR (D6201A) ISSUE 4
; // DATE: JUNE 2, 2008
; // VERSION: 1.01
; 
; #include "common.h"
; #include "Dashboard.h"
; #include "Ross Video/product.h"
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
; unsigned char select1 = OUTPUT1, select2 = OUTPUT2;
; unsigned char pselect1 = OUTPUT1, pselect2 = OUTPUT2;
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
	.dbline 76
;  PORTA = 0xFF;
	ldi R24,255
	out 0x2,R24
	.dbline 77
;  DDRA  = 0x00;
	clr R2
	out 0x1,R2
	.dbline 79
;  
;  PORTB = 0xFF;
	out 0x5,R24
	.dbline 80
;  DDRB  = 0xFF;
	out 0x4,R24
	.dbline 82
;  
;  PORTC = 0xFF; //m103 output only
	out 0x8,R24
	.dbline 83
;  DDRC  = 0xFD;
	ldi R24,253
	out 0x7,R24
	.dbline 85
;  
;  PORTD = 0x7F;
	ldi R24,127
	out 0xb,R24
	.dbline 86
;  DDRD  = 0x80;
	ldi R24,128
	out 0xa,R24
	.dbline 88
;  
;  PORTE = 0xFF;
	ldi R24,255
	out 0xe,R24
	.dbline 89
;  DDRE  = 0xBB;
	ldi R24,187
	out 0xd,R24
	.dbline 91
;  
;  PORTF = 0xFF;
	ldi R24,255
	out 0x11,R24
	.dbline 92
;  DDRF  = 0x08;
	ldi R24,8
	out 0x10,R24
	.dbline 94
;  
;  PORTG = 0xFF;
	ldi R24,255
	out 0x14,R24
	.dbline 95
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
	.dbline 101
; }
; /***********************************************************/
; //Watchdog initialize
; // prescale: 16K 
; void watchdog_init(void)
; {
	.dbline 102
;  WDR(); //this prevents a timout on enabling
	wdr
	.dbline 103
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
	.dbline 108
; }
; /************************************************************/
; //call this routine to initialize all peripherals
; void initialization(void)
; {
	.dbline 110
;  //stop errant interrupts until set up
;  CLI(); //disable all interrupts
	cli
	.dbline 112
;  //XDIV  = 0x00; //xtal divider
;  XMCRA = 0x00; //external memory
	clr R2
	sts 116,R2
	.dbline 113
;  port_init();
	xcall _port_init
	.dbline 114
;  watchdog_init();
	xcall _watchdog_init
	.dbline 115
;  adc_init();
	xcall _adc_init
	.dbline 117
; 
;  MCUCR = 0x00;
	clr R2
	out 0x35,R2
	.dbline 118
;  EICRA = 0x00; //extended ext ints
	sts 105,R2
	.dbline 119
;  EICRB = 0x00; //extended ext ints
	sts 106,R2
	.dbline 120
;  EIMSK = 0x00;
	out 0x1d,R2
	.dbline 124
; 
; // TIMSK = 0x00; //timer interrupt sources
; // ETIMSK = 0x00; //extended timer interrupt sources
;  TIMSK0 = 0x00;  //the TIMSK and ETIMSK in M128 equivalents
	sts 110,R2
	.dbline 125
;  TIMSK1 = 0x00;
	sts 111,R2
	.dbline 126
;  TIMSK2 = 0x00;
	sts 112,R2
	.dbline 127
;  TIMSK3 = 0x00;
	sts 113,R2
	.dbline 129
;   
;  SEI(); //re-enable interrupts
	sei
	.dbline -2
L5:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e DATA_INITIALIZATION _DATA_INITIALIZATION fV
	.even
_DATA_INITIALIZATION::
	.dbline -1
	.dbline 137
;  //all peripherals are now initialized
;  
; // EEPROM_initialization();
; 
; }
; /******************************************************/
; void DATA_INITIALIZATION(void)
; {
	.dbline 141
;  //CS8416_RS1_LOW;		  // take CS8416-1 into of reset
;  //CS8416_RS2_LOW;		  // take CS8416-2 into of reset
; 
;  LOCK1_LED_OFF;
	cbi 0xe,0
	.dbline 142
;  NO_LOCK1_LED_OFF;
	cbi 0xe,1
	.dbline 143
;  LOCK2_LED_OFF;
	cbi 0xe,4
	.dbline 144
;  NO_LOCK2_LED_OFF;
	cbi 0xe,5
	.dbline 145
;  REF1_LED_OFF;
	cbi 0x5,2
	.dbline 146
;  REF2_LED_OFF;
	cbi 0x5,3
	.dbline 147
;  EQ1_LED_OFF;
	cbi 0xe,3
	.dbline 148
;  EQ2_LED_OFF;
	cbi 0xe,7
	.dbline 149
;  COM_ACTIVITY_LED_OFF;
	cbi 0x5,0
	.dbline 150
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
	.dbline 156
; }
; /********************************************************/
; void READ_DIP_SWITCHES(void)
; //Because Dashboard can override these settings only acknowledge
; //a state change in jumpers.
; {
	.dbline 157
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
	.dbline 161
; }
; /********************************************************/
; void REFRESH_LEDS(void)
; {
	.dbline 162
;  if (input1 == ACTIVE){
	lds R24,_input1
	cpi R24,1
	brne L9
X0:
	.dbline 162
	.dbline 163
;   if ((Astatus & BIT0) != 0){
	lds R2,_Astatus
	sbrs R2,0
	rjmp L11
X1:
	.dbline 163
	.dbline 164
;  	LOCK1_LED_ON;
	sbi 0xe,0
	.dbline 165
; 	NO_LOCK1_LED_OFF;
	cbi 0xe,1
	.dbline 166
; 	aes1_lock = YES;
	ldi R24,1
	sts _aes1_lock,R24
	.dbline 167
; 	}
	xjmp L12
L11:
	.dbline 168
;   else{
	.dbline 169
;  	  LOCK1_LED_OFF;
	cbi 0xe,0
	.dbline 170
;    	  NO_LOCK1_LED_ON;
	sbi 0xe,1
	.dbline 171
; 	  aes1_lock = NO;
	clr R2
	sts _aes1_lock,R2
	.dbline 172
; 	  }
L12:
	.dbline 174
;    
;   if (eq1_active == YES)
	lds R24,_eq1_active
	cpi R24,1
	brne L13
X2:
	.dbline 175
;   	EQ1_LED_ON;
	sbi 0xe,3
	xjmp L10
L13:
	.dbline 177
;   else
;   	 EQ1_LED_OFF;
	cbi 0xe,3
	.dbline 178
;   }
	xjmp L10
L9:
	.dbline 179
;  else{
	.dbline 180
;   LOCK1_LED_OFF;
	cbi 0xe,0
	.dbline 181
;   NO_LOCK1_LED_OFF;
	cbi 0xe,1
	.dbline 182
;   EQ1_LED_OFF;
	cbi 0xe,3
	.dbline 183
;   }  
L10:
	.dbline -2
L8:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e main _main fV
;  ad_result_low -> R14,R15
; ad_result_high -> R12,R13
;  ad_result_sum -> y+5
;        samples -> R10,R11
	.even
_main::
	sbiw R28,9
	.dbline -1
	.dbline 214
;   
; #ifdef AES2_AVAILABLE
;  if (input2 == ACTIVE){
;   if ((Astatus & BIT1) != 0){
;  	LOCK2_LED_ON;
; 	NO_LOCK2_LED_OFF;
; 	aes2_lock = YES;
; 	}
;   else{
;  	  LOCK2_LED_OFF;
;    	  NO_LOCK2_LED_ON;
; 	  aes2_lock = NO;
; 	  }
;    
;   if (eq2_active == YES)
;   	EQ2_LED_ON;
;   else
;   	 EQ2_LED_OFF;
;   }
;  else{
;   LOCK2_LED_OFF;
;   NO_LOCK2_LED_OFF;
;   EQ2_LED_OFF;
;   }  
; #endif
; }
; /****************************************************/
; // MAIN
; /****************************************************/
; void main()
; {
	.dbline 215
;  long ad_result_sum = 0;
	ldi R20,0
	ldi R21,0
	ldi R22,0
	ldi R23,0
	std y+5,R20
	std y+6,R21
	std y+7,R22
	std y+8,R23
	.dbline 216
;  int samples=0, ad_result_high = 0, ad_result_low = 1023;
	clr R10
	clr R11
	.dbline 216
	clr R12
	clr R13
	.dbline 216
	ldi R24,1023
	ldi R25,3
	movw R14,R24
	.dbline 218
;  
;  initialization();
	xcall _initialization
	.dbline 219
;  DATA_INITIALIZATION();
	xcall _DATA_INITIALIZATION
	.dbline 223
;  
;  //PORTB |= BIT0;
;  
;  CAN_RX;
	sbi 0xb,7
	.dbline 225
;  
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 226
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
	.dbline 231
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 232
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 233
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 234
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 235
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 236
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 237
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 238
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 239
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	xjmp L17
L16:
	.dbline 241
;  
;  while (samples <= (COUNTER_CONSTANT-1)){
	.dbline 242
;   	   WDR();
	wdr
	.dbline 243
; 	   AD_CONVERTER_SETUP();
	xcall _AD_CONVERTER_SETUP
	.dbline 244
; 	   if (ad_flag == WAIT){
	lds R2,_ad_flag
	tst R2
	brne L19
X3:
	.dbline 244
	.dbline 245
; 	   	  ad_result_sum = ad_result_sum + ad_result;
	lds R2,_ad_result
	lds R3,_ad_result+1
	clr R4
	clr R5
	ldd R6,y+5
	ldd R7,y+6
	ldd R8,y+7
	ldd R9,y+8
	add R6,R2
	adc R7,R3
	adc R8,R4
	adc R9,R5
	std y+5,R6
	std y+6,R7
	std y+7,R8
	std y+8,R9
	.dbline 246
; 	   	  samples++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 247
; 	   	  if (ad_result > ad_result_high)
	cp R12,R2
	cpc R13,R3
	brsh L21
X4:
	.dbline 248
; 	   	  	 ad_result_high = ad_result;
	movw R12,R2
L21:
	.dbline 249
; 	   	  if (ad_result < ad_result_low)
	lds R2,_ad_result
	lds R3,_ad_result+1
	cp R2,R14
	cpc R3,R15
	brsh L23
X5:
	.dbline 250
; 	   	  	 ad_result_low = ad_result;
	movw R14,R2
L23:
	.dbline 251
; 		  }
L19:
	.dbline 252
; 	   }
L17:
	.dbline 241
	ldi R24,99
	ldi R25,0
	cp R24,R10
	cpc R25,R11
	brge L16
X6:
	.dbline 254
;  
;    ad_result = ad_result_sum / samples;
	movw R2,R10
	clr R4
	sbrc R3,7
	com R4
	clr R5
	sbrc R4,7
	com R5
	ldd R16,y+5
	ldd R17,y+6
	ldd R18,y+7
	ldd R19,y+8
	st -y,R5
	st -y,R4
	st -y,R3
	st -y,R2
	xcall div32s
	sts _ad_result+1,R17
	sts _ad_result,R16
	.dbline 255
;    slot_address = ADDRESS_TABLE(ad_result);
	xcall _ADDRESS_TABLE
	sts _slot_address,R16
	.dbline 257
; 
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 258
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
	.dbline 263
;  
;  ALTERA_RESET(1000);
	ldi R16,1000
	ldi R17,3
	xcall _ALTERA_RESET
	.dbline 265
;  
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 266
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 267
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 268
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 269
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 271
;  
;  init_CS8416();
	xcall _init_CS8416
	.dbline 273
;  
;  WDR();
	wdr
	.dbline 275
;  
;  READ_DIP_SWITCHES();
	xcall _READ_DIP_SWITCHES
	.dbline 281
;  
;  //if ((dip_switches & BIT6) != 0){ // OFF =1 
;  //	dip_switch_enabled = YES;
; //	}
;  //else
;  	 dip_switch_enabled = NO;
	clr R2
	sts _dip_switch_enabled,R2
	.dbline 288
; 	 
;  //if ((dip_switches & BIT7) != 0){
;  //	dashboard_enabled = YES;
; //	//dip_switch_enabled = NO;
; //	}
;  //else
;   	 dashboard_enabled = YES;
	ldi R24,1
	sts _dashboard_enabled,R24
	.dbline 290
;  
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 291
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 292
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 293
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 294
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 296
;  
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 297
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 298
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 299
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 300
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 302
;  
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 303
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 304
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 305
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 306
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 308
;  
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 309
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 310
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 311
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 312
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 314
;  
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 315
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 316
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 317
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 318
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 332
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
;    WDR();
	wdr
	.dbline 335
;    
;    //slot_address = 10;
;    mod_address = moduleAddress(slot_address);
	lds R24,_slot_address
	subi R24,240    ; addi 16
	sts _mod_address,R24
	.dbline 337
;    //RESTORE_INFORMATION_EEPROM();
;    DATA_SETUP();
	xcall _DATA_SETUP
	.dbline 338
;    CANinit();
	xcall _CANinit
	.dbline 339
;    CAN_TX;
	cbi 0xb,7
	.dbline 349
;    
; /*   if (dip_switch_enabled == NO)
;  	RESTORE_INFORMATION_EEPROM();
;    else{
;     if ((dip_switches & BIT2) == 0)
;    	  tone_generation = YES;
;     else
;    	   tone_generation = NO;
;  */   
; 	ALTERA_write();
	xcall _ALTERA_write
	.dbline 367
; 	//}
; 	// set up the product info
; #ifdef WARD_BECK
;    setBaseProductInfo("Ward-Beck Systems",
;                       "D6201A",
;                       "AES DA",
;                       "27399.1.1.15",
;                       MAIN_SOFTWARE);
; #endif
; #ifdef ROSS_VIDEO
;    setBaseProductInfo("Ross-Video",
;                       "ADA-8401-A",
;                       "AES DA",
;                       "27399.1.1.15",
;                       MAIN_SOFTWARE);
; #endif
; #ifdef COBALT
;    setBaseProductInfo("Cobalt Digital",
	ldi R24,1
	std y+4,R24
	ldi R24,<L28
	ldi R25,>L28
	std y+3,R25
	std y+2,R24
	ldi R24,<L27
	ldi R25,>L27
	std y+1,R25
	std y+0,R24
	ldi R18,<L26
	ldi R19,>L26
	ldi R16,<L25
	ldi R17,>L25
	xcall _setBaseProductInfo
	xjmp L30
L29:
	.dbline 374
;                       "9251",
;                       "AES DA",
;                       "27399.1.1.15",
;                       MAIN_SOFTWARE);
; #endif
; 
;  while(1){
	.dbline 378
;    	 	
; 		// These are routines that deal with the CS8416
; 		
; 		WDR();
	wdr
	.dbline 380
; 		
; 		Astatus = CS8416_READ_LOCK_ALL();
	xcall _CS8416_READ_LOCK_ALL
	sts _Astatus,R16
	.dbline 381
; 		Astatus = INVERT_DATA(Astatus);
	xcall _INVERT_DATA
	mov R10,R16
	sts _Astatus,R10
	.dbline 385
; 		
; 		// These board specific routines
; 		
; 		WDR();
	wdr
	.dbline 387
; 		
; 		PROCESS_EQ_PUSHBUTTONS();
	xcall _PROCESS_EQ_PUSHBUTTONS
	.dbline 388
; 		PROCESS_MODES();
	xcall _PROCESS_MODES
	.dbline 389
; 		READ_DIP_SWITCHES();
	xcall _READ_DIP_SWITCHES
	.dbline 390
; 		REFRESH_LEDS();
	xcall _REFRESH_LEDS
	.dbline 392
; 		
; 		WDR();
	wdr
	.dbline 395
; 		
; 		// Write data to ALTERA
; 		ALTERA_write();  	 // write data to altera
	xcall _ALTERA_write
	.dbline 399
; 		// Read data from ALTERA
; 		//ALTERA_read();	 // read data from altera (6 bytes)
; 		
; 		WDR();
	wdr
	.dbline 401
; 				
; 		CAN_FUNCTIONS();
	xcall _CAN_FUNCTIONS
	.dbline 403
;         
; 		if (save_settings){
	lds R2,_save_settings
	tst R2
	breq L32
X7:
	.dbline 403
	.dbline 404
; 	   	   save_settings = NO;
	clr R2
	sts _save_settings,R2
	.dbline 405
; 	   	   SAVE_INFORMATION_EEPROM();
	xcall _SAVE_INFORMATION_EEPROM
	.dbline 406
; 	   	   }
L32:
	.dbline 407
; 		}
L30:
	.dbline 374
	xjmp L29
X8:
	.dbline -2
L15:
	.dbline 0 ; func end
	adiw R28,9
	ret
	.dbsym r ad_result_low 14 I
	.dbsym r ad_result_high 12 I
	.dbsym l ad_result_sum 5 L
	.dbsym r samples 10 I
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\D62XX\D6201\D6201A\Software\atmel\v104\v100w.c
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
	.area lit(rom, con, rel)
L28:
	.byte 50,55,51,57,57,46,49,46,49,46,49,53,0
L27:
	.byte 'A,'E,'S,32,'D,'A,0
L26:
	.byte 57,50,53,49,0
L25:
	.byte 'C,'o,'b,'a,'l,'t,32,'D,'i,'g,'i,'t,'a,'l,0
; }
; 
