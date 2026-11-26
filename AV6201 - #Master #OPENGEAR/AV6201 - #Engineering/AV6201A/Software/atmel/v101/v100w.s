	.module v100w.c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\AV62XX\AV6201\Software\atmel\V101-N~1\v100w.c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AV62XX\AV6201\Software\atmel\V101-N~1\v100w.c
_eq_pushbuttons::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AV62XX\AV6201\Software\atmel\V101-N~1\v100w.c
	.dbsym e eq_pushbuttons _eq_pushbuttons c
_pb::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AV62XX\AV6201\Software\atmel\V101-N~1\v100w.c
	.dbsym e pb _pb c
_eq_refresh::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AV62XX\AV6201\Software\atmel\V101-N~1\v100w.c
	.dbsym e eq_refresh _eq_refresh c
_select1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AV62XX\AV6201\Software\atmel\V101-N~1\v100w.c
	.dbsym e select1 _select1 c
_select2::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AV62XX\AV6201\Software\atmel\V101-N~1\v100w.c
	.dbsym e select2 _select2 c
_pselect1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AV62XX\AV6201\Software\atmel\V101-N~1\v100w.c
	.dbsym e pselect1 _pselect1 c
_pselect2::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AV62XX\AV6201\Software\atmel\V101-N~1\v100w.c
	.dbsym e pselect2 _pselect2 c
_output_switch1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AV62XX\AV6201\Software\atmel\V101-N~1\v100w.c
	.dbsym e output_switch1 _output_switch1 c
_output_switch2::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AV62XX\AV6201\Software\atmel\V101-N~1\v100w.c
	.dbsym e output_switch2 _output_switch2 c
_slot_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AV62XX\AV6201\Software\atmel\V101-N~1\v100w.c
	.dbsym e slot_address _slot_address c
_pslot_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AV62XX\AV6201\Software\atmel\V101-N~1\v100w.c
	.dbsym e pslot_address _pslot_address c
_mod_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AV62XX\AV6201\Software\atmel\V101-N~1\v100w.c
	.dbsym e mod_address _mod_address c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\AV62XX\AV6201\Software\atmel\V101-N~1\v100w.c
	.dbfunc e port_init _port_init fV
	.even
_port_init::
	.dbline -1
	.dbline 74
; //ICC-AVR V7 
; // Target : AT90CAN128 VIA ATMEGA128 WIZARD
; // Crystal: 8.0000Mhz
; // PRODUCT: OPEN GEAR (AV6201A) ISSUE 3
; // DATE: DECEMBER 12, 2008
; // VERSION: 1.01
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
;  PORTB = 0x08;
	ldi R24,8
	out 0x5,R24
	.dbline 79
;  DDRB  = 0xFF;
	ldi R24,255
	out 0x4,R24
	.dbline 81
;  
;  PORTC = 0xFF; //m103 output only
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
	.dbfunc e wait _wait fV
;           time -> R16,R17
	.even
_wait::
	.dbline -1
	.dbline 138
;  //all peripherals are now initialized
;  
;  //EEPROM_initialization();
; 
; }
; /****************************************************************/
; /*	This section for initialization and useful subroutines  	*/
; /****************************************************************/
; void wait(int time)
; {
	xjmp L8
L7:
	.dbline 139
; 	while(time){
	.dbline 140
; 		WDR();
	wdr
	.dbline 141
; 		time--;
	subi R16,1
	sbci R17,0
	.dbline 142
; 		}
L8:
	.dbline 139
	cpi R16,0
	cpc R16,R17
	brne L7
X0:
	.dbline -2
L6:
	.dbline 0 ; func end
	ret
	.dbsym r time 16 I
	.dbend
	.dbfunc e DATA_INITIALIZATION _DATA_INITIALIZATION fV
	.even
_DATA_INITIALIZATION::
	.dbline -1
	.dbline 148
; 			  
; }	 
; 
; /******************************************************/
; void DATA_INITIALIZATION(void)
; {
	.dbline 152
;  //CS8416_RS1_LOW;		  // take CS8416-1 into of reset
;  //CS8416_RS2_LOW;		  // take CS8416-2 into of reset
; 
;  ERROR_LED_ON;
	sbi 0x5,2
	.dbline 153
;  SYNCH_LED_OFF;
	cbi 0x5,1
	.dbline -2
L10:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e READ_DIP_SWITCHES _READ_DIP_SWITCHES fV
	.even
_READ_DIP_SWITCHES::
	.dbline -1
	.dbline 161
; // COM_ACTIVITY_LED_OFF;
; // COM_ERROR_LED_OFF;
; }
; /********************************************************/
; void READ_DIP_SWITCHES(void)
; //Because Dashboard can override these settings only acknowledge
; //a state change in jumpers.
; {
	.dbline 162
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
	.dbline 166
; }
; /********************************************************/
; void REFRESH_LEDS(void)
; {
	.dbline 167
;   if (hsynch_detected){
	lds R2,_hsynch_detected
	tst R2
	breq L13
X1:
	.dbline 167
	.dbline 168
;  	SYNCH_LED_ON;
	sbi 0x5,1
	.dbline 169
; 	ERROR_LED_OFF;
	cbi 0x5,2
	.dbline 170
; 	}
	xjmp L14
L13:
	.dbline 171
;   else{
	.dbline 172
;  	SYNCH_LED_OFF;
	cbi 0x5,1
	.dbline 173
;    	ERROR_LED_ON;
	sbi 0x5,2
	.dbline 174
; 	}
L14:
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
	.dbline 178
; }
; /*****************************************************************/
; unsigned char INVERT_DATA(unsigned char data)
; {
	.dbline 181
;  unsigned char i;
;  
;  i = data ^ 0xFF;				   //invert data
	ldi R24,255
	ldi R25,0
	mov R10,R16
	clr R11
	eor R10,R24
	eor R11,R25
	.dbline 183
; 
;  return i;
	mov R16,R10
	.dbline -2
L15:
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
	.dbline 187
; }  
; /*****************************************************************/
; unsigned char MIRROR(unsigned char data)
; {
	.dbline 190
;  unsigned char data1;
;  
;  if ((data & BIT0) == 0)	  // moving bit 0
	sbrc R16,0
	rjmp L17
X2:
	.dbline 191
;  	data1 &= ~BIT7;
	andi R20,127
	xjmp L18
L17:
	.dbline 193
;  else
;  	data1 |= BIT7;
	ori R20,128
L18:
	.dbline 195
; 
;  if ((data & BIT1) == 0)	  // moving bit 1
	sbrc R16,1
	rjmp L19
X3:
	.dbline 196
;  	data1 &= ~BIT6;
	andi R20,191
	xjmp L20
L19:
	.dbline 198
;  else
;  	data1 |= BIT6;
	ori R20,64
L20:
	.dbline 200
; 	
;  if ((data & BIT2) == 0)	  // moving bit 2
	sbrc R16,2
	rjmp L21
X4:
	.dbline 201
;  	data1 &= ~BIT5;
	andi R20,223
	xjmp L22
L21:
	.dbline 203
;  else
;  	data1 |= BIT5;
	ori R20,32
L22:
	.dbline 205
; 	
;  if ((data & BIT3) == 0)	  // moving bit 3
	sbrc R16,3
	rjmp L23
X5:
	.dbline 206
;  	data1 &= ~BIT4;
	andi R20,239
	xjmp L24
L23:
	.dbline 208
;  else
;  	data1 |= BIT4;
	ori R20,16
L24:
	.dbline 210
; 
;  if ((data & BIT4) == 0)	  // moving bit 4
	sbrc R16,4
	rjmp L25
X6:
	.dbline 211
;  	data1 &= ~BIT3;
	andi R20,247
	xjmp L26
L25:
	.dbline 213
;  else
;  	data1 |= BIT3;
	ori R20,8
L26:
	.dbline 215
; 	
;  if ((data & BIT5) == 0)	  // moving bit 5
	sbrc R16,5
	rjmp L27
X7:
	.dbline 216
;  	data1 &= ~BIT2;
	andi R20,251
	xjmp L28
L27:
	.dbline 218
;  else
;  	data1 |= BIT2;
	ori R20,4
L28:
	.dbline 220
; 
; if ((data & BIT6) == 0)	  	  // moving bit 6
	sbrc R16,6
	rjmp L29
X8:
	.dbline 221
;  	data1 &= ~BIT1;
	andi R20,253
	xjmp L30
L29:
	.dbline 223
;  else
;  	data1 |= BIT1;
	ori R20,2
L30:
	.dbline 225
; 
;  if ((data & BIT7) == 0)	  // moving bit 7
	sbrc R16,7
	rjmp L31
X9:
	.dbline 226
;  	data1 &= ~BIT0;
	andi R20,254
	xjmp L32
L31:
	.dbline 228
;  else
;  	data1 |= BIT0;
	ori R20,1
L32:
	.dbline 230
; 	
;  return data1;
	mov R16,R20
	.dbline -2
L16:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r data1 20 c
	.dbsym r data 16 c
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
	.dbline 237
; }
; 
; /****************************************************/
; // MAIN
; /****************************************************/
; void main()
; {
	.dbline 238
;  long ad_result_sum = 0;
	ldi R20,0
	ldi R21,0
	ldi R22,0
	ldi R23,0
	std y+0,R20
	std y+1,R21
	std y+2,R22
	std y+3,R23
	.dbline 239
;  int samples=0, ad_result_high = 0, ad_result_low = 1023;
	clr R10
	clr R11
	.dbline 239
	clr R12
	clr R13
	.dbline 239
	ldi R24,1023
	ldi R25,3
	movw R14,R24
	.dbline 241
;  
;  initialization();
	xcall _initialization
	.dbline 242
;  DATA_INITIALIZATION();
	xcall _DATA_INITIALIZATION
	.dbline 244
;  
;  CAN_RX;
	sbi 0xb,7
	.dbline 246
;  
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 247
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 248
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 249
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 250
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
	.dbline 255
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	xjmp L35
L34:
	.dbline 268
;  
;  
; /* while (counter != 0){
;  	   WDR();
; 	   AD_CONVERTER_SETUP();
; 	   slot_address = ADDRESS_TABLE(ad_result);
; 		
; 	   if (slot_address != pslot_address)
; 		   counter = COUNTER_CONSTANT;
; 	   pslot_address = slot_address;
; 	   }*/
; 
;    while (samples <= (COUNTER_CONSTANT-1)){
	.dbline 269
;   	   WDR();
	wdr
	.dbline 270
; 	   AD_CONVERTER_SETUP();
	xcall _AD_CONVERTER_SETUP
	.dbline 271
; 	   if (ad_flag == WAIT){
	lds R2,_ad_flag
	tst R2
	brne L37
X10:
	.dbline 271
	.dbline 272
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
	.dbline 273
; 	   	  samples++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 274
; 	   	  if (ad_result > ad_result_high)
	cp R12,R2
	cpc R13,R3
	brsh L39
X11:
	.dbline 275
; 	   	  	 ad_result_high = ad_result;
	movw R12,R2
L39:
	.dbline 276
; 	   	  if (ad_result < ad_result_low)
	lds R2,_ad_result
	lds R3,_ad_result+1
	cp R2,R14
	cpc R3,R15
	brsh L41
X12:
	.dbline 277
; 	   	  	 ad_result_low = ad_result;
	movw R14,R2
L41:
	.dbline 278
; 		  }
L37:
	.dbline 279
; 	   }
L35:
	.dbline 268
	ldi R24,99
	ldi R25,0
	cp R24,R10
	cpc R25,R11
	brge L34
X13:
	.dbline 281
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
	.dbline 282
;    slot_address = ADDRESS_TABLE(ad_result);
	xcall _ADDRESS_TABLE
	sts _slot_address,R16
	.dbline 285
; 
;    
;    WDR();
	wdr
	.dbline 288
;       
;    //slot_address = 10;
;    mod_address = moduleAddress(slot_address);
	mov R24,R16
	subi R24,240    ; addi 16
	sts _mod_address,R24
	.dbline 289
;    DATA_SETUP();
	xcall _DATA_SETUP
	.dbline 290
;    CANinit();
	xcall _CANinit
	.dbline 292
;    
;    CAN_TX;
	cbi 0xb,7
	xjmp L44
L43:
	.dbline 294
;    
;   while(1){
	.dbline 298
;    	 	
; 		// These are routines that deal with the CS8416
; 		
; 		WDR();
	wdr
	.dbline 305
; 		
; 		//Astatus = CS8416_READ_LOCK_ALL();
; 		//Astatus = INVERT_DATA(Astatus);
; 		
; 		// These board specific routines
; 		
; 		WDR();
	wdr
	.dbline 311
; 		
; 		//PROCESS_EQ_PUSHBUTTONS();
; 		//PROCESS_MODES();
; 		//READ_DIP_SWITCHES();
; 		
; 		hsynch_detected = LMH1981_VIDEO_DETECT(hsynch_detected);
	lds R16,_hsynch_detected
	xcall _LMH1981_VIDEO_DETECT
	sts _hsynch_detected,R16
	.dbline 312
; 		REFRESH_LEDS();
	xcall _REFRESH_LEDS
	.dbline 314
; 		
; 		WDR();
	wdr
	.dbline 321
; 		
; 		// Write data to ALTERA
; 		//ALTERA_write();  	 // write data to altera
; 		// Read data from ALTERA
; 		//ALTERA_read();	 // read data from altera (6 bytes)
; 		
; 		WDR();
	wdr
	.dbline 323
; 				
; 		CAN_FUNCTIONS();
	xcall _CAN_FUNCTIONS
	.dbline 325
;         
; 		}
L44:
	.dbline 294
	xjmp L43
X14:
	.dbline -2
L33:
	.dbline 0 ; func end
	adiw R28,4
	ret
	.dbsym r ad_result_low 14 I
	.dbsym r ad_result_high 12 I
	.dbsym l ad_result_sum 0 L
	.dbsym r samples 10 I
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\OPENGE~1\AV62XX\AV6201\Software\atmel\V101-N~1\v100w.c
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
