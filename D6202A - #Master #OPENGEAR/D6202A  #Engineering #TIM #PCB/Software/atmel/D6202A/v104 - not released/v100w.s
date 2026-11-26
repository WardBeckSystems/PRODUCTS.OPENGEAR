	.module v100w.c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\v100w.c
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\v100w.c
_eq_pushbuttons::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\v100w.c
	.dbsym e eq_pushbuttons _eq_pushbuttons c
_pb::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\v100w.c
	.dbsym e pb _pb c
_eq_refresh::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\v100w.c
	.dbsym e eq_refresh _eq_refresh c
_select1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\v100w.c
	.dbsym e select1 _select1 c
_select2::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\v100w.c
	.dbsym e select2 _select2 c
_pselect1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\v100w.c
	.dbsym e pselect1 _pselect1 c
_pselect2::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\v100w.c
	.dbsym e pselect2 _pselect2 c
_output_switch1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\v100w.c
	.dbsym e output_switch1 _output_switch1 c
_output_switch2::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\v100w.c
	.dbsym e output_switch2 _output_switch2 c
_slot_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\v100w.c
	.dbsym e slot_address _slot_address c
_pslot_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\v100w.c
	.dbsym e pslot_address _pslot_address c
_mod_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\v100w.c
	.dbsym e mod_address _mod_address c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\v100w.c
	.dbfunc e port_init _port_init fV
	.even
_port_init::
	.dbline -1
	.dbline 74
; //ICC-AVR V7 
; // Target : AT90CAN128 VIA ATMEGA128 WIZARD
; // Crystal: 8.0000Mhz
; // PRODUCT: OPEN GEAR (D6201A) ISSUE 4
; // DATE: JUNE 2, 2008
; // VERSION: 1.01
; 
; #include "common.h"
; #include "Dashboard.h"
; #include "CAN.h"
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
; 
; /**************************************************/
; //  SUBROUTINES
; /**************************************************/
; void port_init(void)
; {
	.dbline 75
;  PORTA = 0xFF;
	ldi R24,255
	out 0x2,R24
	.dbline 76
;  DDRA  = 0x00;
	clr R2
	out 0x1,R2
	.dbline 78
;  
;  PORTB = 0xFF;
	out 0x5,R24
	.dbline 79
;  DDRB  = 0x7F;
	ldi R24,127
	out 0x4,R24
	.dbline 81
;  
;  PORTC = 0xFF; //m103 output only
	ldi R24,255
	out 0x8,R24
	.dbline 82
;  DDRC  = 0xFD;
	ldi R24,253
	out 0x7,R24
	.dbline 84
;  
;  PORTD = 0x7F;
	ldi R24,127
	out 0xb,R24
	.dbline 85
;  DDRD  = 0x80;
	ldi R24,128
	out 0xa,R24
	.dbline 87
;  
;  PORTE = 0xFF;
	ldi R24,255
	out 0xe,R24
	.dbline 88
;  DDRE  = 0xBB;
	ldi R24,187
	out 0xd,R24
	.dbline 90
;  
;  PORTF = 0xFF;
	ldi R24,255
	out 0x11,R24
	.dbline 91
;  DDRF  = 0x00;
	out 0x10,R2
	.dbline 93
;  
;  PORTG = 0xFF;
	out 0x14,R24
	.dbline 94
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
	.dbline 100
; }
; /***********************************************************/
; //Watchdog initialize
; // prescale: 16K 
; void watchdog_init(void)
; {
	.dbline 101
;  WDR(); //this prevents a timout on enabling
	wdr
	.dbline 102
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
	.dbline 107
; }
; /************************************************************/
; //call this routine to initialize all peripherals
; void initialization(void)
; {
	.dbline 109
;  //stop errant interrupts until set up
;  CLI(); //disable all interrupts
	cli
	.dbline 111
;  //XDIV  = 0x00; //xtal divider
;  XMCRA = 0x00; //external memory
	clr R2
	sts 116,R2
	.dbline 112
;  port_init();
	xcall _port_init
	.dbline 113
;  watchdog_init();
	xcall _watchdog_init
	.dbline 114
;  adc_init();
	xcall _adc_init
	.dbline 116
; 
;  MCUCR = 0x00;
	clr R2
	out 0x35,R2
	.dbline 117
;  EICRA = 0x00; //extended ext ints
	sts 105,R2
	.dbline 118
;  EICRB = 0x00; //extended ext ints
	sts 106,R2
	.dbline 119
;  EIMSK = 0x00;
	out 0x1d,R2
	.dbline 123
; 
; // TIMSK = 0x00; //timer interrupt sources
; // ETIMSK = 0x00; //extended timer interrupt sources
;  TIMSK0 = 0x00;  //the TIMSK and ETIMSK in M128 equivalents
	sts 110,R2
	.dbline 124
;  TIMSK1 = 0x00;
	sts 111,R2
	.dbline 125
;  TIMSK2 = 0x00;
	sts 112,R2
	.dbline 126
;  TIMSK3 = 0x00;
	sts 113,R2
	.dbline 128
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
	.dbline 136
;  //all peripherals are now initialized
;  
;  //EEPROM_initialization();
; 
; }
; /******************************************************/
; void DATA_INITIALIZATION(void)
; {
	.dbline 140
;  //CS8416_RS1_LOW;		  // take CS8416-1 into of reset
;  //CS8416_RS2_LOW;		  // take CS8416-2 into of reset
; 
;  LOCK1_LED_OFF;
	cbi 0xe,0
	.dbline 141
;  NO_LOCK1_LED_OFF;
	cbi 0xe,1
	.dbline 142
;  LOCK2_LED_OFF;
	cbi 0xe,4
	.dbline 143
;  NO_LOCK2_LED_OFF;
	cbi 0xe,5
	.dbline 144
;  REF1_LED_OFF;
	cbi 0x5,2
	.dbline 145
;  REF2_LED_OFF;
	cbi 0x5,3
	.dbline 146
;  EQ1_LED_OFF;
	cbi 0xe,3
	.dbline 147
;  EQ2_LED_OFF;
	cbi 0xe,7
	.dbline 148
;  COM_ACTIVITY_LED_OFF;
	cbi 0x5,0
	.dbline 149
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
	.dbline 155
; }
; /********************************************************/
; void READ_DIP_SWITCHES(void)
; //Because Dashboard can override these settings only acknowledge
; //a state change in jumpers.
; {
	.dbline 156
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
	.dbline 160
; }
; /********************************************************/
; void REFRESH_LEDS(void)
; {
	.dbline 161
;  if (input1 == ACTIVE){
	lds R24,_input1
	cpi R24,1
	brne L9
X0:
	.dbline 161
	.dbline 162
;   if ((Astatus & BIT0) != 0){
	lds R2,_Astatus
	sbrs R2,0
	rjmp L11
X1:
	.dbline 162
	.dbline 163
;  	LOCK1_LED_ON;
	sbi 0xe,0
	.dbline 164
; 	NO_LOCK1_LED_OFF;
	cbi 0xe,1
	.dbline 165
; 	aes1_lock = YES;
	ldi R24,1
	sts _aes1_lock,R24
	.dbline 166
; 	}
	xjmp L12
L11:
	.dbline 167
;   else{
	.dbline 168
;  	  LOCK1_LED_OFF;
	cbi 0xe,0
	.dbline 169
;    	  NO_LOCK1_LED_ON;
	sbi 0xe,1
	.dbline 170
; 	  aes1_lock = NO;
	clr R2
	sts _aes1_lock,R2
	.dbline 171
; 	  }
L12:
	.dbline 173
;    
;   if (eq1_active == YES)
	lds R24,_eq1_active
	cpi R24,1
	brne L13
X2:
	.dbline 174
;   	EQ1_LED_ON;
	sbi 0xe,3
	xjmp L10
L13:
	.dbline 176
;   else
;   	 EQ1_LED_OFF;
	cbi 0xe,3
	.dbline 177
;   }
	xjmp L10
L9:
	.dbline 178
;  else{
	.dbline 179
;   LOCK1_LED_OFF;
	cbi 0xe,0
	.dbline 180
;   NO_LOCK1_LED_OFF;
	cbi 0xe,1
	.dbline 181
;   EQ1_LED_OFF;
	cbi 0xe,3
	.dbline 182
;   }  
L10:
	.dbline -2
L8:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e main _main fV
; processingTime -> y+7
;  ad_result_low -> R14,R15
; ad_result_high -> R12,R13
;  ad_result_sum -> y+3
;        samples -> R10,R11
	.even
_main::
	sbiw R28,11
	.dbline -1
	.dbline 213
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
	.dbline 214
;  long ad_result_sum = 0, processingTime;
	ldi R20,0
	ldi R21,0
	ldi R22,0
	ldi R23,0
	std y+3,R20
	std y+4,R21
	std y+5,R22
	std y+6,R23
	.dbline 215
;  int samples=0, ad_result_high = 0, ad_result_low = 1023;
	clr R10
	clr R11
	.dbline 215
	clr R12
	clr R13
	.dbline 215
	ldi R24,1023
	ldi R25,3
	movw R14,R24
	.dbline 217
;  
;  initialization();
	xcall _initialization
	.dbline 218
;  DATA_INITIALIZATION();
	xcall _DATA_INITIALIZATION
	.dbline 220
;  
;  CAN_RX;
	sbi 0xb,7
	.dbline 222
;  
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 223
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 224
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 225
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
	xjmp L17
L16:
	.dbline 238
;  
;  while (samples <= (COUNTER_CONSTANT-1)){
	.dbline 239
;   	   WDR();
	wdr
	.dbline 240
; 	   AD_CONVERTER_SETUP();
	xcall _AD_CONVERTER_SETUP
	.dbline 241
; 	   if (ad_flag == WAIT){
	lds R2,_ad_flag
	tst R2
	brne L19
X3:
	.dbline 241
	.dbline 242
; 	   	  ad_result_sum = ad_result_sum + ad_result;
	lds R2,_ad_result
	lds R3,_ad_result+1
	clr R4
	clr R5
	ldd R6,y+3
	ldd R7,y+4
	ldd R8,y+5
	ldd R9,y+6
	add R6,R2
	adc R7,R3
	adc R8,R4
	adc R9,R5
	std y+3,R6
	std y+4,R7
	std y+5,R8
	std y+6,R9
	.dbline 243
; 	   	  samples++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 244
; 	   	  if (ad_result > ad_result_high)
	cp R12,R2
	cpc R13,R3
	brsh L21
X4:
	.dbline 245
; 	   	  	 ad_result_high = ad_result;
	movw R12,R2
L21:
	.dbline 246
; 	   	  if (ad_result < ad_result_low)
	lds R2,_ad_result
	lds R3,_ad_result+1
	cp R2,R14
	cpc R3,R15
	brsh L23
X5:
	.dbline 247
; 	   	  	 ad_result_low = ad_result;
	movw R14,R2
L23:
	.dbline 248
; 		  }
L19:
	.dbline 249
; 	   }
L17:
	.dbline 238
	ldi R24,99
	ldi R25,0
	cp R24,R10
	cpc R25,R11
	brge L16
X6:
	.dbline 251
;  
;    ad_result = ad_result_sum / samples;
	movw R2,R10
	clr R4
	sbrc R3,7
	com R4
	clr R5
	sbrc R4,7
	com R5
	ldd R16,y+3
	ldd R17,y+4
	ldd R18,y+5
	ldd R19,y+6
	st -y,R5
	st -y,R4
	st -y,R3
	st -y,R2
	xcall div32s
	sts _ad_result+1,R17
	sts _ad_result,R16
	.dbline 252
;    slot_address = ADDRESS_TABLE(ad_result);
	xcall _ADDRESS_TABLE
	sts _slot_address,R16
	.dbline 254
; 
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 255
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 256
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 257
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 258
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 260
;  
;  ALTERA_RESET(1000);
	ldi R16,1000
	ldi R17,3
	xcall _ALTERA_RESET
	.dbline 262
;  
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 263
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 264
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 265
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 266
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 268
;  
;  init_CS8416();
	xcall _init_CS8416
	.dbline 270
;  
;  WDR();
	wdr
	.dbline 272
;  
;  READ_DIP_SWITCHES();
	xcall _READ_DIP_SWITCHES
	.dbline 278
;  
;  //if ((dip_switches & BIT6) != 0){ // OFF =1 
;  //	dip_switch_enabled = YES;
; //	}
;  //else
;  	 dip_switch_enabled = NO;
	clr R2
	sts _dip_switch_enabled,R2
	.dbline 285
; 	 
;  //if ((dip_switches & BIT7) != 0){
;  //	dashboard_enabled = YES;
; //	//dip_switch_enabled = NO;
; //	}
;  //else
;   	 dashboard_enabled = YES;
	ldi R24,1
	sts _dashboard_enabled,R24
	.dbline 287
;  
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 288
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 289
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 290
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 291
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 293
;  
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 294
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 295
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 296
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 297
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 299
;  
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 300
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 301
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 302
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 303
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 305
;  
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 306
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 307
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 308
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 309
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 311
;  
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 312
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 313
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 314
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 315
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 329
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
	.dbline 331
;    
;    	ALTERA_write();
	xcall _ALTERA_write
	.dbline 332
; 	ALTERA_write();
	xcall _ALTERA_write
	.dbline 333
; 	ALTERA_write();
	xcall _ALTERA_write
	.dbline 334
; 	setFPGASoftwareRevision(((ALTERA1 & 0xF0) >> 4), (ALTERA1 & 0x0F), ((ALTERA2 & 0xF0) >> 4), (ALTERA2 & 0x0F));
	lds R2,_ALTERA2
	mov R24,R2
	andi R24,15
	std y+2,R24
	mov R24,R2
	andi R24,240
	swap R24
	andi R24,#0x0F
	std y+0,R24
	lds R10,_ALTERA1
	mov R18,R10
	andi R18,15
	mov R16,R10
	andi R16,240
	swap R16
	andi R16,#0x0F
	xcall _setFPGASoftwareRevision
	.dbline 337
; 
;    //slot_address = 10;
;    mod_address = moduleAddress(slot_address);
	lds R24,_slot_address
	subi R24,240    ; addi 16
	sts _mod_address,R24
	.dbline 338
;    RESTORE_INFORMATION_EEPROM();
	xcall _RESTORE_INFORMATION_EEPROM
	.dbline 339
;    DATA_SETUP();
	xcall _DATA_SETUP
	.dbline 340
;    CANinit();
	xcall _CANinit
	.dbline 341
;    CAN_TX;
	cbi 0xb,7
	xjmp L26
L25:
	.dbline 353
;    
; /*   if (dip_switch_enabled == NO)
;  	RESTORE_INFORMATION_EEPROM();
;    else{
;     if ((dip_switches & BIT2) == 0)
;    	  tone_generation = YES;
;     else
;    	   tone_generation = NO;
;  */   
; 
; 	//}
;  while(1){
	.dbline 357
;    	 	
; 		// These are routines that deal with the CS8416
; 		
; 	if (alteraProgStart == NO){
	lds R2,_alteraProgStart
	tst R2
	brne L28
X7:
	.dbline 357
	.dbline 359
; 		
; 		WDR();
	wdr
	.dbline 361
; 		
; 		Astatus = CS8416_READ_LOCK_ALL();
	xcall _CS8416_READ_LOCK_ALL
	mov R10,R16
	sts _Astatus,R10
	.dbline 362
; 		Astatus = INVERT_DATA(Astatus);
	xcall _INVERT_DATA
	mov R10,R16
	sts _Astatus,R10
	.dbline 366
; 		
; 		// These board specific routines
; 		
; 		WDR();
	wdr
	.dbline 368
; 		
; 		PROCESS_EQ_PUSHBUTTONS();
	xcall _PROCESS_EQ_PUSHBUTTONS
	.dbline 369
; 		PROCESS_MODES();
	xcall _PROCESS_MODES
	.dbline 370
; 		READ_DIP_SWITCHES();
	xcall _READ_DIP_SWITCHES
	.dbline 371
; 		REFRESH_LEDS();
	xcall _REFRESH_LEDS
	.dbline 373
; 		
; 		WDR();
	wdr
	.dbline 378
; 		
; 		//processingTime = getProcessingTime(getOSTick());
; 
; 		// Write data to ALTERA
; 		ALTERA_write();  	 // write data to altera
	xcall _ALTERA_write
	.dbline 381
; 		// Read data from ALTERA
; 		//ALTERA_read();	 // read data from altera (6 bytes)
; 	} else {
	xjmp L29
L28:
	.dbline 381
	.dbline 382
; 	   if (alteraProgStart == YES)
	lds R24,_alteraProgStart
	cpi R24,1
	brne L30
X8:
	.dbline 383
; 	      LOCK1_LED_ON;
	sbi 0xe,0
	xjmp L31
L30:
	.dbline 385
; 	   else
; 	   	  LOCK1_LED_OFF;
	cbi 0xe,0
L31:
	.dbline 386
; 	   NO_LOCK1_LED_OFF;
	cbi 0xe,1
	.dbline 387
; 	}
L29:
	.dbline 388
; 		WDR();
	wdr
	.dbline 390
; 				
; 		CAN_FUNCTIONS();
	xcall _CAN_FUNCTIONS
	.dbline 394
;         
; 		//processingTime = getProcessingTime(getOSTick());
; 
; 		if (save_settings){
	lds R2,_save_settings
	tst R2
	breq L32
X9:
	.dbline 394
	.dbline 395
; 	   	   save_settings = NO;
	clr R2
	sts _save_settings,R2
	.dbline 396
; 	   	   SAVE_INFORMATION_EEPROM();
	xcall _SAVE_INFORMATION_EEPROM
	.dbline 397
; 	   	   }
L32:
	.dbline 398
; 		}
L26:
	.dbline 353
	xjmp L25
X10:
	.dbline -2
L15:
	.dbline 0 ; func end
	adiw R28,11
	ret
	.dbsym l processingTime 7 L
	.dbsym r ad_result_low 14 I
	.dbsym r ad_result_high 12 I
	.dbsym l ad_result_sum 3 L
	.dbsym r samples 10 I
	.dbend
	.area bss(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6202A\Software\atmel\D6202A\V104-N~1\v100w.c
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
