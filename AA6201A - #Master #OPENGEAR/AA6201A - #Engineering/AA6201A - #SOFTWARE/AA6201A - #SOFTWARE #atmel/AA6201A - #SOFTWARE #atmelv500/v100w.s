	.module v100w.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\AA6201\v500\v100w.c
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\AA6201\v500\v100w.c
_init_delay::
	.blkb 4
	.area idata
	.word 0,0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\AA6201\v500\v100w.c
	.dbsym e init_delay _init_delay L
_slot_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\AA6201\v500\v100w.c
	.dbsym e slot_address _slot_address c
_pslot_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\AA6201\v500\v100w.c
	.dbsym e pslot_address _pslot_address c
_mod_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\AA6201\v500\v100w.c
	.dbsym e mod_address _mod_address c
_boundary_error_counter::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\AA6201\v500\v100w.c
	.dbsym e boundary_error_counter _boundary_error_counter c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\AA6201\v500\v100w.c
	.dbfunc e port_init _port_init fV
	.even
_port_init::
	.dbline -1
	.dbline 70
; //ICC-AVR V7 
; // Target : AT90CAN128 VIA ATMEGA128 WIZARD
; // Crystal: 8.0000Mhz
; // PRODUCT: OPEN GEAR (AA6201A) ISSUE 1
; // DATE: JANUARY 17, 2008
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
; long init_delay = 0; //Ali-Add
; 
; unsigned char dip_switches;
; unsigned int ad_input1, ad_input2;
; 
; unsigned char slot_address = 0, pslot_address = 0;
; 
; unsigned char mod_address = 0;
; 
; extern unsigned char board_revision;
; 
; unsigned char boundary_error_counter = 0;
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
	.dbline 71
;  PORTA = 0xFF;
	ldi R24,255
	out 0x2,R24
	.dbline 72
;  DDRA  = 0x00;
	clr R2
	out 0x1,R2
	.dbline 74
;  
;  PORTB = 0xFF;
	out 0x5,R24
	.dbline 75
;  DDRB  = 0x07;
	ldi R24,7
	out 0x4,R24
	.dbline 77
;  
;  PORTC = 0xFF; //m103 output only
	ldi R24,255
	out 0x8,R24
	.dbline 78
;  DDRC  = 0x00;
	out 0x7,R2
	.dbline 80
;  
;  PORTD = 0x7F;
	ldi R24,127
	out 0xb,R24
	.dbline 81
;  DDRD  = 0x80;
	ldi R24,128
	out 0xa,R24
	.dbline 83
;  
;  PORTE = 0xFF;
	ldi R24,255
	out 0xe,R24
	.dbline 84
;  DDRE  = 0xFF;
	out 0xd,R24
	.dbline 86
;  
;  PORTF = 0xFC;
	ldi R24,252
	out 0x11,R24
	.dbline 87
;  DDRF  = 0x00;
	out 0x10,R2
	.dbline 89
;  
;  PORTG = 0xFF;
	ldi R24,255
	out 0x14,R24
	.dbline 90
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
	.dbline 96
; }
; /***********************************************************/
; //Watchdog initialize
; // prescale: 16K 
; void watchdog_init(void)
; {
	.dbline 97
;  WDR(); //this prevents a timout on enabling
	wdr
	.dbline 99
; 
; WDTCR = 0x08; //WATCHDOG ENABLED - dont forget to issue WDRs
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
	.dbline 109
; 
; //Ali-Add Start
; //   WDTCR = (BIT4 | BIT3); //beginning of the timed sequence
; //   WDTCR = (BIT3 | BIT2 | BIT1);
; //Ali-Add End    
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
	.dbline -2
L5:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e DATA_INITIALIZATION _DATA_INITIALIZATION fV
	.even
_DATA_INITIALIZATION::
	.dbline -1
	.dbline 138
;  //all peripherals are now initialized
;  
;  //EEPROM_initialization();
; 
; }
; /******************************************************/
; void DATA_INITIALIZATION(void)
; {
	.dbline 139
;  COM_ACTIVITY_LED_OFF;
	cbi 0x5,0
	.dbline 140
;  CHA_LED_ON;
	sbi 0x5,2
	.dbline 141
;  CHB_LED_ON;
	sbi 0x5,1
	.dbline -2
L6:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e READ_DIP_SWITCHES _READ_DIP_SWITCHES fV
	.even
_READ_DIP_SWITCHES::
	.dbline -1
	.dbline 147
; }
; /********************************************************/
; void READ_DIP_SWITCHES(void)
; //Because Dashboard can override these settings only acknowledge
; //a state change in jumpers.
; {
	.dbline 148
;  dip_switches = (DIP_SWITCHES_PIN & (BIT6|BIT5|BIT4|BIT3)) << 1;
	in R24,0x3
	andi R24,120
	lsl R24
	sts _dip_switches,R24
	.dbline -2
L7:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e REFRESH_LEDS _REFRESH_LEDS fV
	.even
_REFRESH_LEDS::
	.dbline -1
	.dbline 153
;  //dip_switches = MIRROR(dip_switches);
; }
; /********************************************************/
; void REFRESH_LEDS(void)
; {
	.dbline 154
;  if (audio1 == YES)
	lds R24,_audio1
	cpi R24,1
	brne L9
X0:
	.dbline 155
;   CHA_LED_ON;
	sbi 0x5,2
	xjmp L10
L9:
	.dbline 156
;  else{
	.dbline 157
;   CHA_LED_OFF;
	cbi 0x5,2
	.dbline 158
;   }
L10:
	.dbline 160
;  
;  if (audio2 == YES)
	lds R24,_audio2
	cpi R24,1
	brne L11
X1:
	.dbline 161
;   CHB_LED_ON;
	sbi 0x5,1
	xjmp L12
L11:
	.dbline 162
;  else{
	.dbline 163
;   CHB_LED_OFF;
	cbi 0x5,1
	.dbline 164
;   }
L12:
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
	.dbline 170
; }
; /****************************************************/
; // MAIN
; /****************************************************/
; void main()
; {
	.dbline 171
;  long ad_result_sum = 0;
	ldi R20,0
	ldi R21,0
	ldi R22,0
	ldi R23,0
	std y+0,R20
	std y+1,R21
	std y+2,R22
	std y+3,R23
	.dbline 172
;  int samples=0, ad_result_high = 0, ad_result_low = 1023;
	clr R10
	clr R11
	.dbline 172
	clr R12
	clr R13
	.dbline 172
	ldi R24,1023
	ldi R25,3
	movw R14,R24
	.dbline 174
;  
;  initialization();
	xcall _initialization
	.dbline 175
;  DATA_INITIALIZATION();
	xcall _DATA_INITIALIZATION
	.dbline 177
;  
;  CAN_RX;
	sbi 0xb,7
	.dbline 205
;  
; /*Ali-Rem Start
;  wait(3000);
;  wait(3000);
;  wait(3000);
;  wait(3000);
;  wait(3000);
;  
;  wait(3000);
;  wait(3000);
;  wait(3000);
;  wait(3000);
;  wait(3000);
;  
;  wait(3000);
;  wait(3000);
;  wait(3000);
;  wait(3000);
;  wait(3000);
;  
;  //ALTERA_RESET(1000);
;  wait(1000);
; //Ali-Rem End */
;  
; //Ali-Add Start
;  //wait(3000);
; 
;  wait(63000);
	ldi R20,24
	ldi R21,246
	ldi R22,0
	ldi R23,0
	movw R16,R20
	xcall _wait
	xjmp L15
L14:
	.dbline 228
;  //wait(63000);
;  //wait(63000);
;  //wait(63000);
; //Ali-Add End 
;  
; /* while (counter != 0){
;  	   WDR();
; 	   AD_CONVERTER_SETUP();
; 	   slot_address = ADDRESS_TABLE(ad_result);
; 		
; 	   if (slot_address != pslot_address){
; 		   counter = COUNTER_CONSTANT;
; 		   boundary_error_counter++;
; 		   }
; 	   pslot_address = slot_address;
; 	   if (boundary_error_counter == COUNTER_CONSTANT){
; 	   	  slot_address = 21;
; 	   	  break;
; 		  }
; 	   }
; */
; 
;  while (samples <= (COUNTER_CONSTANT-1)){
	.dbline 229
;   	   WDR();
	wdr
	.dbline 230
; 	   AD_CONVERTER_SETUP();
	xcall _AD_CONVERTER_SETUP
	.dbline 231
; 	   if (ad_flag == WAIT){
	lds R2,_ad_flag
	tst R2
	brne L17
X2:
	.dbline 231
	.dbline 232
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
	.dbline 233
; 	   	  samples++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 234
; 	   	  if (ad_result > ad_result_high)
	cp R12,R2
	cpc R13,R3
	brsh L19
X3:
	.dbline 235
; 	   	  	 ad_result_high = ad_result;
	movw R12,R2
L19:
	.dbline 236
; 	   	  if (ad_result < ad_result_low)
	lds R2,_ad_result
	lds R3,_ad_result+1
	cp R2,R14
	cpc R3,R15
	brsh L21
X4:
	.dbline 237
; 	   	  	 ad_result_low = ad_result;
	movw R14,R2
L21:
	.dbline 238
; 		  }
L17:
	.dbline 239
; 	   }
L15:
	.dbline 228
	ldi R24,99
	ldi R25,0
	cp R24,R10
	cpc R25,R11
	brge L14
X5:
	.dbline 241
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
	.dbline 242
;    slot_address = ADDRESS_TABLE(ad_result);
	xcall _ADDRESS_TABLE
	sts _slot_address,R16
	.dbline 243
;    mod_address = moduleAddress(slot_address);
	mov R24,R16
	subi R24,240    ; addi 16
	sts _mod_address,R24
	.dbline 254
;    
; /*Ali-Rem Start
;  wait(3000);
;  wait(3000);
;  wait(3000);
;  wait(3000);
;  wait(3000);
; //Ali-Rem End */
;  
; //Ali-Add Start
;  wait(63000);
	ldi R20,24
	ldi R21,246
	ldi R22,0
	ldi R23,0
	movw R16,R20
	xcall _wait
	.dbline 260
;  //wait(63000);
;  //wait(63000);
;  //wait(63000);
; //Ali-Add End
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
	.dbline 261
;  samples=0; ad_result_high = 0; ad_result_low = 1023;
	clr R10
	clr R11
	.dbline 261
	clr R12
	clr R13
	.dbline 261
	ldi R24,1023
	ldi R25,3
	movw R14,R24
	xjmp L24
L23:
	.dbline 263
;  
;  while (samples <= (COUNTER_CONSTANT-1)){
	.dbline 264
;   	   WDR();
	wdr
	.dbline 265
; 	   AD_CONVERTER_SETUP();
	xcall _AD_CONVERTER_SETUP
	.dbline 266
; 	   if (ad_flag == WAIT){
	lds R2,_ad_flag
	tst R2
	brne L26
X6:
	.dbline 266
	.dbline 267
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
	.dbline 268
; 	   	  samples++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 269
; 	   	  if (ad_result > ad_result_high)
	cp R12,R2
	cpc R13,R3
	brsh L28
X7:
	.dbline 270
; 	   	  	 ad_result_high = ad_result;
	movw R12,R2
L28:
	.dbline 271
; 	   	  if (ad_result < ad_result_low)
	lds R2,_ad_result
	lds R3,_ad_result+1
	cp R2,R14
	cpc R3,R15
	brsh L30
X8:
	.dbline 272
; 	   	  	 ad_result_low = ad_result;
	movw R14,R2
L30:
	.dbline 273
; 		  }
L26:
	.dbline 274
; 	   }
L24:
	.dbline 263
	ldi R24,99
	ldi R25,0
	cp R24,R10
	cpc R25,R11
	brge L23
X9:
	.dbline 276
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
	.dbline 277
;    slot_address = ADDRESS_TABLE(ad_result);
	xcall _ADDRESS_TABLE
	sts _slot_address,R16
	.dbline 278
;    mod_address = moduleAddress(slot_address);
	mov R24,R16
	subi R24,240    ; addi 16
	sts _mod_address,R24
	.dbline 280
;  
;    TX_INITIALIZE_VAR = (10000*slot_address); //Ali-Add 
	mov R18,R16
	clr R19
	ldi R16,10000
	ldi R17,39
	xcall empy16s
	movw R2,R16
	clr R4
	sbrc R3,7
	com R4
	clr R5
	sbrc R4,7
	com R5
	sts _TX_INITIALIZE_VAR+1,R3
	sts _TX_INITIALIZE_VAR,R2
	sts _TX_INITIALIZE_VAR+2+1,R5
	sts _TX_INITIALIZE_VAR+2,R4
	.dbline 282
; //Ali-Add Start
;    init_delay = 10000 * slot_address;
	lds R18,_slot_address
	clr R19
	ldi R16,10000
	ldi R17,39
	xcall empy16s
	movw R2,R16
	clr R4
	sbrc R3,7
	com R4
	clr R5
	sbrc R4,7
	com R5
	sts _init_delay+1,R3
	sts _init_delay,R2
	sts _init_delay+2+1,R5
	sts _init_delay+2,R4
	xjmp L33
L32:
	.dbline 284
;    while (init_delay)
;    {
	.dbline 285
;       WDR();
	wdr
	.dbline 286
; 	  init_delay--;
	ldi R20,1
	ldi R21,0
	ldi R22,0
	ldi R23,0
	lds R4,_init_delay+2
	lds R5,_init_delay+2+1
	lds R2,_init_delay
	lds R3,_init_delay+1
	sub R2,R20
	sbc R3,R21
	sbc R4,R22
	sbc R5,R23
	sts _init_delay+1,R3
	sts _init_delay,R2
	sts _init_delay+2+1,R5
	sts _init_delay+2,R4
	.dbline 287
;    }	  
L33:
	.dbline 283
	lds R4,_init_delay+2
	lds R5,_init_delay+2+1
	lds R2,_init_delay
	lds R3,_init_delay+1
	clc
	tst R2
	cpc R3,R2
	cpc R4,R2
	cpc R5,R2
	brne L32
X10:
	.dbline 299
; //Ali-Add End   
;  //init_CS8416();
;  
;  //Ali-Add Start
; // wait(63000);
;  //wait(63000);
;  //wait(63000);
;  //wait(63000);
;  // wait(63000);
;  //wait(63000);
;   //wait(63000);
;  wait(63000);
	ldi R20,24
	ldi R21,246
	ldi R22,0
	ldi R23,0
	movw R16,R20
	xcall _wait
	.dbline 302
; //Ali-Add End 
; 
; WDR();
	wdr
	.dbline 304
;  
;  READ_DIP_SWITCHES();
	xcall _READ_DIP_SWITCHES
	.dbline 306
;  
;  if ((dip_switches & BIT6) != 0){ // OFF =1 
	lds R2,_dip_switches
	sbrs R2,6
	rjmp L35
X11:
	.dbline 306
	.dbline 307
;  	dip_switch_enabled = YES;
	ldi R24,1
	sts _dip_switch_enabled,R24
	.dbline 308
; 	}
	xjmp L36
L35:
	.dbline 310
;  else
;  	 dip_switch_enabled = NO;
	clr R2
	sts _dip_switch_enabled,R2
L36:
	.dbline 312
; 	 
;  if ((dip_switches & BIT7) != 0){
	lds R2,_dip_switches
	sbrs R2,7
	rjmp L37
X12:
	.dbline 312
	.dbline 313
;  	dashboard_enabled = YES;
	ldi R24,1
	sts _dashboard_enabled,R24
	.dbline 315
; 	//dip_switch_enabled = NO;
; 	}
	xjmp L38
L37:
	.dbline 317
;  else
;   	 dashboard_enabled = NO;
	clr R2
	sts _dashboard_enabled,R2
L38:
	.dbline 330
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
	.dbline 334
;    
;    //slot_address = 10;
;    //mod_address = moduleAddress(slot_address);
;    ad_result_upper_dashboard = ad_result_upper;
	lds R2,_ad_result_upper
	sts _ad_result_upper_dashboard,R2
	.dbline 335
;    ad_result_lower_dashboard = ad_result_lower;
	lds R2,_ad_result_lower
	sts _ad_result_lower_dashboard,R2
	.dbline 338
;    
;      
;    RESTORE_CALIBRATION_EEPROM();
	xcall _RESTORE_CALIBRATION_EEPROM
	.dbline 340
;    
;    if (dip_switch_enabled == NO)
	lds R2,_dip_switch_enabled
	tst R2
	brne L39
X13:
	.dbline 341
;  	  RESTORE_INFORMATION_EEPROM();
	xcall _RESTORE_INFORMATION_EEPROM
	xjmp L40
L39:
	.dbline 342
;    else{
	.dbline 343
;   	  dip_switches = INVERT_DATA(dip_switches);
	lds R16,_dip_switches
	xcall _INVERT_DATA
	mov R10,R16
	sts _dip_switches,R10
	.dbline 345
; 	  //mode = (dip_switches & (BIT5|BIT4)) >> 4;
; 	  mode = 0;
	clr R2
	sts _mode,R2
	.dbline 346
; 	  if ((dip_switches & BIT5) != 0)
	sbrs R16,5
	rjmp L41
X14:
	.dbline 347
; 	  	 mode += 1;
	mov R24,R2
	subi R24,255    ; addi 1
	sts _mode,R24
L41:
	.dbline 348
; 	  if ((dip_switches & BIT4) != 0)
	lds R2,_dip_switches
	sbrs R2,4
	rjmp L43
X15:
	.dbline 349
; 	     mode += 2;
	lds R24,_mode
	subi R24,254    ; addi 2
	sts _mode,R24
L43:
	.dbline 351
; 		 
; 	  if (mode > MONO_CHA)
	ldi R24,2
	lds R2,_mode
	cp R24,R2
	brsh L45
X16:
	.dbline 352
; 	   	 mode = MONO_CHA;
	sts _mode,R24
L45:
	.dbline 353
; 	  }
L40:
	.dbline 356
; 	   
; 	   
;    DATA_SETUP();
	xcall _DATA_SETUP
	.dbline 359
;    #ifdef CAN_ENABLED
;    //CANinit();
;    CAN_setup();
	xcall _CAN_setup
	.dbline 360
;    CAN_TX;
	cbi 0xb,7
	xjmp L48
L47:
	.dbline 363
;    #endif
;   
;  while(1){
	.dbline 365
;    	 	
; 		WDR();
	wdr
	.dbline 367
; 		
; 		AD_CONVERTER_AA6201A_SETUP();
	xcall _AD_CONVERTER_AA6201A_SETUP
	.dbline 373
; 	   	// }
; 
; 
; 		// These board specific routines
; 		
; 		WDR();
	wdr
	.dbline 376
; 		
; 		//PROCESS_EQ_PUSHBUTTONS();
; 		PROCESS_MODES();
	xcall _PROCESS_MODES
	.dbline 377
; 		READ_DIP_SWITCHES();
	xcall _READ_DIP_SWITCHES
	.dbline 378
; 		REFRESH_LEDS();
	xcall _REFRESH_LEDS
	.dbline 380
; 		
; 		WDR();
	wdr
	.dbline 383
; 		
; 		#ifdef CAN_ENABLED
; 		CAN_FUNCTIONS();
	xcall _CAN_FUNCTIONS
	.dbline 386
;         #endif
; 		
; 		if (save_settings){
	lds R2,_save_settings
	tst R2
	breq L50
X17:
	.dbline 386
	.dbline 387
; 	   	   save_settings = NO;
	clr R2
	sts _save_settings,R2
	.dbline 388
; 	   	   SAVE_INFORMATION_EEPROM();
	xcall _SAVE_INFORMATION_EEPROM
	.dbline 389
; 		   SAVE_CALIBRATION_EEPROM();
	xcall _SAVE_CALIBRATION_EEPROM
	.dbline 390
; 	   	   }
L50:
	.dbline 391
; 		}
L48:
	.dbline 363
	xjmp L47
X18:
	.dbline -2
L13:
	.dbline 0 ; func end
	adiw R28,4
	ret
	.dbsym r ad_result_low 14 I
	.dbsym r ad_result_high 12 I
	.dbsym l ad_result_sum 0 L
	.dbsym r samples 10 I
	.dbend
	.area bss(ram, con, rel)
	.dbfile C:\Ali\Projects\AA6201\v500\v100w.c
_ad_input2::
	.blkb 2
	.dbsym e ad_input2 _ad_input2 i
_ad_input1::
	.blkb 2
	.dbsym e ad_input1 _ad_input1 i
_dip_switches::
	.blkb 1
	.dbsym e dip_switches _dip_switches c
; }
; 
