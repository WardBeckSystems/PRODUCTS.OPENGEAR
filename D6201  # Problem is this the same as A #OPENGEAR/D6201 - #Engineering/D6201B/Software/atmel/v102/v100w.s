	.module v100w.c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\D6201B\atmel\V102-N~1\v100w.c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\D6201B\atmel\V102-N~1\v100w.c
_eq_pushbuttons::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\D6201B\atmel\V102-N~1\v100w.c
	.dbsym e eq_pushbuttons _eq_pushbuttons c
_pb::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\D6201B\atmel\V102-N~1\v100w.c
	.dbsym e pb _pb c
_eq_refresh::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\D6201B\atmel\V102-N~1\v100w.c
	.dbsym e eq_refresh _eq_refresh c
_output_switch1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\D6201B\atmel\V102-N~1\v100w.c
	.dbsym e output_switch1 _output_switch1 c
_output_switch2::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\D6201B\atmel\V102-N~1\v100w.c
	.dbsym e output_switch2 _output_switch2 c
_slot_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\D6201B\atmel\V102-N~1\v100w.c
	.dbsym e slot_address _slot_address c
_pslot_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\D6201B\atmel\V102-N~1\v100w.c
	.dbsym e pslot_address _pslot_address c
_mod_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\D6201B\atmel\V102-N~1\v100w.c
	.dbsym e mod_address _mod_address c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\D6201B\atmel\V102-N~1\v100w.c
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
;  //all peripherals are now initialized
;  
;  //EEPROM_initialization();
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
;  ad_result_low -> R14,R15
; ad_result_high -> R12,R13
;  ad_result_sum -> y+0
;        samples -> R10,R11
	.even
_main::
	sbiw R28,4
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
;  long ad_result_sum = 0;
	ldi R20,0
	ldi R21,0
	ldi R22,0
	ldi R23,0
	std y+0,R20
	std y+1,R21
	std y+2,R22
	std y+3,R23
	.dbline 213
;  int samples=0, ad_result_high = 0, ad_result_low = 1023;
	clr R10
	clr R11
	.dbline 213
	clr R12
	clr R13
	.dbline 213
	ldi R24,1023
	ldi R25,3
	movw R14,R24
	.dbline 215
; 
;  initialization();
	xcall _initialization
	.dbline 216
;  DATA_INITIALIZATION();
	xcall _DATA_INITIALIZATION
	.dbline 218
;  
;  CAN_RX;
	sbi 0xb,7
	.dbline 220
;  
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 221
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 222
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
	xjmp L23
L22:
	.dbline 226
;  
;  while (samples <= (COUNTER_CONSTANT-1)){
	.dbline 227
;   	   WDR();
	wdr
	.dbline 228
; 	   AD_CONVERTER_SETUP();
	xcall _AD_CONVERTER_SETUP
	.dbline 229
; 	   if (ad_flag == WAIT){
	lds R2,_ad_flag
	tst R2
	brne L25
X6:
	.dbline 229
	.dbline 230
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
	.dbline 231
; 	   	  samples++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 232
; 	   	  if (ad_result > ad_result_high)
	cp R12,R2
	cpc R13,R3
	brsh L27
X7:
	.dbline 233
; 	   	  	 ad_result_high = ad_result;
	movw R12,R2
L27:
	.dbline 234
; 	   	  if (ad_result < ad_result_low)
	lds R2,_ad_result
	lds R3,_ad_result+1
	cp R2,R14
	cpc R3,R15
	brsh L29
X8:
	.dbline 235
; 	   	  	 ad_result_low = ad_result;
	movw R14,R2
L29:
	.dbline 236
; 		  }
L25:
	.dbline 237
; 	   }
L23:
	.dbline 226
	ldi R24,99
	ldi R25,0
	cp R24,R10
	cpc R25,R11
	brge L22
X9:
	.dbline 239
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
	.dbline 240
;    slot_address = ADDRESS_TABLE(ad_result);
	xcall _ADDRESS_TABLE
	sts _slot_address,R16
	.dbline 242
; 
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 243
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 244
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 245
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 246
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 248
;  
;  ad_result_sum = 0;
	ldi R20,0
	ldi R21,0
	ldi R22,0
	ldi R23,0
	std y+0,R20
	std y+1,R21
	std y+2,R22
	std y+3,R23
	.dbline 249
;  samples=0; ad_result_high = 0; ad_result_low = 1023;
	clr R10
	clr R11
	.dbline 249
	clr R12
	clr R13
	.dbline 249
	ldi R24,1023
	ldi R25,3
	movw R14,R24
	xjmp L32
L31:
	.dbline 251
; 
;  while (samples <= (COUNTER_CONSTANT-1)){
	.dbline 252
;   	   WDR();
	wdr
	.dbline 253
; 	   AD_CONVERTER_SETUP();
	xcall _AD_CONVERTER_SETUP
	.dbline 254
; 	   if (ad_flag == WAIT){
	lds R2,_ad_flag
	tst R2
	brne L34
X10:
	.dbline 254
	.dbline 255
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
	.dbline 256
; 	   	  samples++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 257
; 	   	  if (ad_result > ad_result_high)
	cp R12,R2
	cpc R13,R3
	brsh L36
X11:
	.dbline 258
; 	   	  	 ad_result_high = ad_result;
	movw R12,R2
L36:
	.dbline 259
; 	   	  if (ad_result < ad_result_low)
	lds R2,_ad_result
	lds R3,_ad_result+1
	cp R2,R14
	cpc R3,R15
	brsh L38
X12:
	.dbline 260
; 	   	  	 ad_result_low = ad_result;
	movw R14,R2
L38:
	.dbline 261
; 		  }
L34:
	.dbline 262
; 	   }
L32:
	.dbline 251
	ldi R24,99
	ldi R25,0
	cp R24,R10
	cpc R25,R11
	brge L31
X13:
	.dbline 264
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
	.dbline 265
;    slot_address = ADDRESS_TABLE(ad_result);
	xcall _ADDRESS_TABLE
	sts _slot_address,R16
	.dbline 267
; 
;  ALTERA_RESET(1000);
	ldi R16,1000
	ldi R17,3
	xcall _ALTERA_RESET
	.dbline 270
;  //ALTERA_RESET_PORT |= altera_reset;	   	 // altera in reset
;   
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 271
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 272
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 273
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 274
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 276
;  
;  init_CS8416();
	xcall _init_CS8416
	.dbline 281
;  
;  
;  //ALTERA_RESET_PORT &= ~altera_reset;	// altera out of reset
; 
;  WDR();
	wdr
	.dbline 282
;  READ_DIP_SWITCHES();
	xcall _READ_DIP_SWITCHES
	.dbline 284
;  
;  if ((dip_switches & BIT6) != 0){ // OFF =1 
	lds R2,_dip_switches
	sbrs R2,6
	rjmp L40
X14:
	.dbline 284
	.dbline 285
;  	dip_switch_enabled = YES;
	ldi R24,1
	sts _dip_switch_enabled,R24
	.dbline 286
; 	}
	xjmp L41
L40:
	.dbline 288
;  else
;  	 dip_switch_enabled = NO;
	clr R2
	sts _dip_switch_enabled,R2
L41:
	.dbline 290
; 	 
;  if ((dip_switches & BIT7) != 0){
	lds R2,_dip_switches
	sbrs R2,7
	rjmp L42
X15:
	.dbline 290
	.dbline 291
;  	dashboard_enabled = YES;
	ldi R24,1
	sts _dashboard_enabled,R24
	.dbline 293
; 	//dip_switch_enabled = NO;
; 	}
	xjmp L43
L42:
	.dbline 295
;  else
;   	 dashboard_enabled = NO;
	clr R2
	sts _dashboard_enabled,R2
L43:
	.dbline 308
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
;    WDR();
	wdr
	.dbline 311
;    
;    //slot_address = 10;
;    mod_address = moduleAddress(slot_address);
	lds R24,_slot_address
	subi R24,240    ; addi 16
	sts _mod_address,R24
	.dbline 312
;    DATA_SETUP();
	xcall _DATA_SETUP
	.dbline 313
;    CANinit();
	xcall _CANinit
	.dbline 314
;    CAN_TX;
	cbi 0xb,7
	.dbline 316
;    
;    if (dip_switch_enabled == NO)
	lds R2,_dip_switch_enabled
	tst R2
	brne L44
X16:
	.dbline 317
;  	  RESTORE_INFORMATION_EEPROM();
	xcall _RESTORE_INFORMATION_EEPROM
	xjmp L45
L44:
	.dbline 318
;    else{
	.dbline 319
;       mode = 0;
	clr R2
	sts _mode,R2
	.dbline 321
; 	  
;    if ((dip_switches & BIT0) == 0)
	lds R2,_dip_switches
	sbrc R2,0
	rjmp L46
X17:
	.dbline 322
;    	  mode += 2;
	lds R24,_mode
	subi R24,254    ; addi 2
	sts _mode,R24
L46:
	.dbline 324
;    
;    if ((dip_switches & BIT1) == 0)
	lds R2,_dip_switches
	sbrc R2,1
	rjmp L48
X18:
	.dbline 325
;    	  mode += 1;
	lds R24,_mode
	subi R24,255    ; addi 1
	sts _mode,R24
L48:
	.dbline 327
;    
;    if (mode >= 2)
	lds R24,_mode
	cpi R24,2
	brlo L50
X19:
	.dbline 328
;    	  mode = 2;
	ldi R24,2
	sts _mode,R24
L50:
	.dbline 330
; 	  
;    if ((dip_switches & BIT2) == 0)
	lds R2,_dip_switches
	sbrc R2,2
	rjmp L52
X20:
	.dbline 331
;    	  tone_generation1 = YES;
	ldi R24,1
	sts _tone_generation1,R24
	xjmp L53
L52:
	.dbline 333
;    else
;    	   tone_generation1 = NO;
	clr R2
	sts _tone_generation1,R2
L53:
	.dbline 335
;    
;    if ((dip_switches & BIT3) == 0)
	lds R2,_dip_switches
	sbrc R2,3
	rjmp L54
X21:
	.dbline 336
;    	  tone_generation2 = YES;
	ldi R24,1
	sts _tone_generation2,R24
	xjmp L55
L54:
	.dbline 338
;    else
;    	   tone_generation2 = NO;
	clr R2
	sts _tone_generation2,R2
L55:
	.dbline 340
;       
;    }
L45:
	.dbline 342
; 
;   ALTERA_write();
	xcall _ALTERA_write
	xjmp L57
L56:
	.dbline 344
; 	  
;  while(1){
	.dbline 348
;    	 	
; 		// These are routines that deal with the CS8416
; 		
; 		WDR();
	wdr
	.dbline 350
; 		
; 		Astatus = CS8416_READ_LOCK_ALL();
	xcall _CS8416_READ_LOCK_ALL
	mov R10,R16
	sts _Astatus,R10
	.dbline 351
; 		Astatus = INVERT_DATA(Astatus);
	xcall _INVERT_DATA
	mov R10,R16
	sts _Astatus,R10
	.dbline 355
; 		
; 		// These board specific routines
; 		
; 		WDR();
	wdr
	.dbline 357
; 		
; 		PROCESS_EQ_PUSHBUTTONS();
	xcall _PROCESS_EQ_PUSHBUTTONS
	.dbline 358
; 		PROCESS_MODES();
	xcall _PROCESS_MODES
	.dbline 359
; 		READ_DIP_SWITCHES();
	xcall _READ_DIP_SWITCHES
	.dbline 360
; 		REFRESH_LEDS();
	xcall _REFRESH_LEDS
	.dbline 362
; 		
; 		WDR();
	wdr
	.dbline 365
; 		
; 		// Write data to ALTERA
; 		ALTERA_write();  	 // write data to altera
	xcall _ALTERA_write
	.dbline 369
; 		// Read data from ALTERA
; 		//ALTERA_read();	 // read data from altera (6 bytes)
; 		
; 		WDR();
	wdr
	.dbline 371
; 				
; 		CAN_FUNCTIONS();
	xcall _CAN_FUNCTIONS
	.dbline 373
; 		
; 		if (save_settings){
	lds R2,_save_settings
	tst R2
	breq L59
X22:
	.dbline 373
	.dbline 374
; 	   	   save_settings = NO;
	clr R2
	sts _save_settings,R2
	.dbline 375
; 	   	   SAVE_INFORMATION_EEPROM();
	xcall _SAVE_INFORMATION_EEPROM
	.dbline 376
; 	   	   }
L59:
	.dbline 378
; 		 
; 		}
L57:
	.dbline 344
	xjmp L56
X23:
	.dbline -2
L21:
	.dbline 0 ; func end
	adiw R28,4
	ret
	.dbsym r ad_result_low 14 I
	.dbsym r ad_result_high 12 I
	.dbsym l ad_result_sum 0 L
	.dbsym r samples 10 I
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\D6201B\atmel\V102-N~1\v100w.c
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
