	.module v100w.c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\V107-N~1\v100w.c
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\V107-N~1\v100w.c
_eq_pushbuttons::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\V107-N~1\v100w.c
	.dbsym e eq_pushbuttons _eq_pushbuttons c
_pb::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\V107-N~1\v100w.c
	.dbsym e pb _pb c
_eq_refresh::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\V107-N~1\v100w.c
	.dbsym e eq_refresh _eq_refresh c
_slot_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\V107-N~1\v100w.c
	.dbsym e slot_address _slot_address c
_pslot_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\V107-N~1\v100w.c
	.dbsym e pslot_address _pslot_address c
_mod_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\V107-N~1\v100w.c
	.dbsym e mod_address _mod_address c
_fs_flag::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\V107-N~1\v100w.c
	.dbsym e fs_flag _fs_flag c
_fs_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\V107-N~1\v100w.c
	.dbsym e fs_counter _fs_counter i
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\V107-N~1\v100w.c
	.dbfunc e wait _wait fV
;           time -> R16,R17
	.even
_wait::
	.dbline -1
	.dbline 69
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
; unsigned char fs_flag = 0, pfs_flag;
; 
; extern unsigned char board_revision;
; unsigned char cal_switch1, cal_switch2, cal_switch3;
; extern unsigned char save_settings;
; unsigned int fs_counter = 0;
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
	.dbline 70
; 	while(time){
	.dbline 71
; 		WDR();
	wdr
	.dbline 72
; 		time--;
	subi R16,1
	sbci R17,0
	.dbline 73
; 		}
L5:
	.dbline 70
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
	.dbline 78
; 			  
; }	 
; /**************************************************/
; void port_init(void)
; {
	.dbline 79
;  PORTA = 0xFF;
	ldi R24,255
	out 0x2,R24
	.dbline 80
;  DDRA  = 0x00;
	clr R2
	out 0x1,R2
	.dbline 82
;  
;  PORTB = 0x00;
	out 0x5,R2
	.dbline 83
;  DDRB  = 0xFF;
	out 0x4,R24
	.dbline 85
;  
;  PORTC = 0x3F; //m103 output only
	ldi R24,63
	out 0x8,R24
	.dbline 86
;  DDRC  = 0xDD;
	ldi R24,221
	out 0x7,R24
	.dbline 88
;  
;  PORTD = 0x0F;
	ldi R24,15
	out 0xb,R24
	.dbline 89
;  DDRD  = 0x90;
	ldi R24,144
	out 0xa,R24
	.dbline 91
;  
;  PORTE = 0xFF;
	ldi R24,255
	out 0xe,R24
	.dbline 92
;  DDRE  = 0x3B;
	ldi R24,59
	out 0xd,R24
	.dbline 94
;  
;  PORTF = 0xFF;
	ldi R24,255
	out 0x11,R24
	.dbline 95
;  DDRF  = 0x00;
	out 0x10,R2
	.dbline 97
;  
;  PORTG = 0xFF;
	out 0x14,R24
	.dbline 98
;  DDRG  = 0x10;
	ldi R24,16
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
	.dbline 104
; }
; /***********************************************************/
; //Watchdog initialize
; // prescale: 16K 
; void watchdog_init(void)
; {
	.dbline 105
;  WDR(); //this prevents a timout on enabling
	wdr
	.dbline 106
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
	.dbline 111
; }
; /************************************************************/
; //call this routine to initialize all peripherals
; void initialization(void)
; {
	.dbline 113
;  //stop errant interrupts until set up
;  CLI(); //disable all interrupts
	cli
	.dbline 115
;  //XDIV  = 0x00; //xtal divider
;  XMCRA = 0x00; //external memory
	clr R2
	sts 116,R2
	.dbline 116
;  port_init();
	xcall _port_init
	.dbline 117
;  watchdog_init();
	xcall _watchdog_init
	.dbline 118
;  adc_init();
	xcall _adc_init
	.dbline 120
; 
;  MCUCR = 0x00;
	clr R2
	out 0x35,R2
	.dbline 121
;  EICRA = 0x00; //extended ext ints
	sts 105,R2
	.dbline 122
;  EICRB = 0x00; //extended ext ints
	sts 106,R2
	.dbline 123
;  EIMSK = 0x00;
	out 0x1d,R2
	.dbline 127
; 
; // TIMSK = 0x00; //timer interrupt sources
; // ETIMSK = 0x00; //extended timer interrupt sources
;  TIMSK0 = 0x00;  //the TIMSK and ETIMSK in M128 equivalents
	sts 110,R2
	.dbline 128
;  TIMSK1 = 0x00;
	sts 111,R2
	.dbline 129
;  TIMSK2 = 0x00;
	sts 112,R2
	.dbline 130
;  TIMSK3 = 0x00;
	sts 113,R2
	.dbline 132
;   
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
	.dbline 140
;  //all peripherals are now initialized
;  
;  //EEPROM_initialization();
; 
; }
; /******************************************************/
; void DATA_INITIALIZATION(void)
; {
	.dbline 144
; // CS8416_RS1_LOW;		  // take CS8416-1 into of reset
; // CS8416_RS2_LOW;		  // take CS8416-2 into of reset
; 
;  LOCK_LED_ON;
	sbi 0xe,0
	.dbline 145
;  NO_LOCK_LED_OFF;
	cbi 0xe,1
	.dbline 146
;  EQ_LED_OFF;
	cbi 0xe,3
	.dbline 147
;  COM_ACTIVITY_LED_OFF;
	cbi 0xe,4
	.dbline 148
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
	.dbline 154
; }
; /********************************************************/
; void READ_DIP_SWITCHES(void)
; //Because Dashboard can override these settings only acknowledge
; //a state change in jumpers.
; {
	.dbline 155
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
	.dbline 159
; }
; /********************************************************/
; void REFRESH_LEDS(void)
; {
	.dbline 160
;  if ((Astatus & BIT0) != 0){
	lds R2,_Astatus
	sbrs R2,0
	rjmp L13
X1:
	.dbline 160
	.dbline 161
;  	LOCK_LED_ON;
	sbi 0xe,0
	.dbline 162
; 	NO_LOCK_LED_OFF;
	cbi 0xe,1
	.dbline 163
; 	if (aes1_lock == NO){
	lds R2,_aes1_lock
	tst R2
	brne L15
X2:
	.dbline 163
	.dbline 164
; 	   AK4396_RESET(1000);
	ldi R16,1000
	ldi R17,3
	xcall _AK4396_RESET
	.dbline 165
;  	   REFRESH_AK4396();
	xcall _REFRESH_AK4396
	.dbline 166
; 	   }
L15:
	.dbline 167
; 	aes1_lock = YES;
	ldi R24,1
	sts _aes1_lock,R24
	.dbline 168
; 	}
	xjmp L14
L13:
	.dbline 169
;  else{
	.dbline 170
;  	  LOCK_LED_OFF;
	cbi 0xe,0
	.dbline 171
;    	  NO_LOCK_LED_ON;
	sbi 0xe,1
	.dbline 172
; 	  aes1_lock = NO;
	clr R2
	sts _aes1_lock,R2
	.dbline 173
; 	  AK4396_POWER_DOWN();		  	  // reset the AK4396
	xcall _AK4396_POWER_DOWN
	.dbline 174
;  	  }
L14:
	.dbline 176
;    
;  if (eq1_active == YES)
	lds R24,_eq1_active
	cpi R24,1
	brne L17
X3:
	.dbline 177
;   	EQ_LED_ON;
	sbi 0xe,3
	xjmp L18
L17:
	.dbline 179
;  else
;   	 EQ_LED_OFF;
	cbi 0xe,3
L18:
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
	.dbline 195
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
	.dbline 198
;  unsigned char i;
;  
;  i = data ^ 0xFF;				   //invert data
	ldi R24,255
	ldi R25,0
	mov R10,R16
	clr R11
	eor R10,R24
	eor R11,R25
	.dbline 200
; 
;  return i;
	mov R16,R10
	.dbline -2
L19:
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
	.dbline 204
; }  
; /*****************************************************************/
; unsigned char MIRROR(unsigned char data)
; {
	.dbline 207
;  unsigned char data1;
;  
;  if ((data & BIT0) == 0)	  // moving bit 0
	sbrc R16,0
	rjmp L21
X4:
	.dbline 208
;  	data1 &= ~BIT7;
	andi R20,127
	xjmp L22
L21:
	.dbline 210
;  else
;  	data1 |= BIT7;
	ori R20,128
L22:
	.dbline 212
; 
;  if ((data & BIT1) == 0)	  // moving bit 1
	sbrc R16,1
	rjmp L23
X5:
	.dbline 213
;  	data1 &= ~BIT6;
	andi R20,191
	xjmp L24
L23:
	.dbline 215
;  else
;  	data1 |= BIT6;
	ori R20,64
L24:
	.dbline 217
; 	
;  if ((data & BIT2) == 0)	  // moving bit 2
	sbrc R16,2
	rjmp L25
X6:
	.dbline 218
;  	data1 &= ~BIT5;
	andi R20,223
	xjmp L26
L25:
	.dbline 220
;  else
;  	data1 |= BIT5;
	ori R20,32
L26:
	.dbline 222
; 	
;  if ((data & BIT3) == 0)	  // moving bit 3
	sbrc R16,3
	rjmp L27
X7:
	.dbline 223
;  	data1 &= ~BIT4;
	andi R20,239
	xjmp L28
L27:
	.dbline 225
;  else
;  	data1 |= BIT4;
	ori R20,16
L28:
	.dbline 227
; 
;  if ((data & BIT4) == 0)	  // moving bit 4
	sbrc R16,4
	rjmp L29
X8:
	.dbline 228
;  	data1 &= ~BIT3;
	andi R20,247
	xjmp L30
L29:
	.dbline 230
;  else
;  	data1 |= BIT3;
	ori R20,8
L30:
	.dbline 232
; 	
;  if ((data & BIT5) == 0)	  // moving bit 5
	sbrc R16,5
	rjmp L31
X9:
	.dbline 233
;  	data1 &= ~BIT2;
	andi R20,251
	xjmp L32
L31:
	.dbline 235
;  else
;  	data1 |= BIT2;
	ori R20,4
L32:
	.dbline 237
; 
; if ((data & BIT6) == 0)	  	  // moving bit 6
	sbrc R16,6
	rjmp L33
X10:
	.dbline 238
;  	data1 &= ~BIT1;
	andi R20,253
	xjmp L34
L33:
	.dbline 240
;  else
;  	data1 |= BIT1;
	ori R20,2
L34:
	.dbline 242
; 
;  if ((data & BIT7) == 0)	  // moving bit 7
	sbrc R16,7
	rjmp L35
X11:
	.dbline 243
;  	data1 &= ~BIT0;
	andi R20,254
	xjmp L36
L35:
	.dbline 245
;  else
;  	data1 |= BIT0;
	ori R20,1
L36:
	.dbline 247
; 	
;  return data1;
	mov R16,R20
	.dbline -2
L20:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r data1 20 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e DEBOUNCE_fs _DEBOUNCE_fs fV
	.even
_DEBOUNCE_fs::
	.dbline -1
	.dbline 251
; }
; /**************************************************************/
; void DEBOUNCE_fs(void)
; {
	.dbline 252
;  if (fs_flag != pfs_flag){
	lds R2,_pfs_flag
	lds R3,_fs_flag
	cp R3,R2
	brne X20
	xjmp L38
X20:
X12:
	.dbline 252
	.dbline 253
; 	if (fs_counter < EQ_PUSHBUTTON_DEBOUNCE)
	lds R24,_fs_counter
	lds R25,_fs_counter+1
	cpi R24,255
	ldi R30,0
	cpc R25,R30
	brsh L40
X13:
	.dbline 254
; 	   fs_counter++;
	adiw R24,1
	sts _fs_counter+1,R25
	sts _fs_counter,R24
	xjmp L39
L40:
	.dbline 255
; 	else{
	.dbline 256
; 		fs_counter = 0;
	clr R2
	clr R3
	sts _fs_counter+1,R3
	sts _fs_counter,R2
	.dbline 257
; 		pfs_flag = fs_flag;
	lds R2,_fs_flag
	sts _pfs_flag,R2
	.dbline 260
; 		
; 		//if (CS8416_READ_SAMPLE_RATE() == 0)
; 		if (fs_flag & BIT2)
	sbrs R2,2
	rjmp L42
X14:
	.dbline 261
; 		   fs = NORMAL_SPEED;
	clr R2
	sts _fs,R2
	xjmp L43
L42:
	.dbline 262
; 		else if (((fs_flag & BIT0) != 0) && ((fs_flag & BIT1) == 0)){
	lds R2,_fs_flag
	sbrs R2,0
	rjmp L44
X15:
	sbrc R2,1
	rjmp L44
X16:
	.dbline 262
	.dbline 263
; 		   fs = DOUBLE_SPEED;
	ldi R24,1
	sts _fs,R24
	.dbline 264
; 		   PORTG &= ~BIT4;
	cbi 0x14,4
	.dbline 265
; 		   }
	xjmp L45
L44:
	.dbline 266
; 		else if (((fs_flag & BIT0) != 0) && ((fs_flag & BIT1) != 0)){
	lds R2,_fs_flag
	sbrs R2,0
	rjmp L46
X17:
	sbrs R2,1
	rjmp L46
X18:
	.dbline 266
	.dbline 267
; 		   fs = QUAD_SPEED;
	ldi R24,2
	sts _fs,R24
	.dbline 268
; 		   PORTG |= BIT4;
	sbi 0x14,4
	.dbline 269
; 		   }
	xjmp L47
L46:
	.dbline 271
; 		else
; 		   fs = NORMAL_SPEED;
	clr R2
	sts _fs,R2
L47:
L45:
L43:
	.dbline 273
; 		
; 		if (fs != pfs){
	lds R2,_pfs
	lds R3,_fs
	cp R3,R2
	breq L48
X19:
	.dbline 273
	.dbline 274
; 		   AK4396_RESET(1000);
	ldi R16,1000
	ldi R17,3
	xcall _AK4396_RESET
	.dbline 275
;  	   	   REFRESH_AK4396();
	xcall _REFRESH_AK4396
	.dbline 276
; 	   	   }
L48:
	.dbline 277
; 		pfs = fs;
	lds R2,_fs
	sts _pfs,R2
	.dbline 279
; 		
; 		}
	.dbline 280
; 	}
	xjmp L39
L38:
	.dbline 281
;  else{
	.dbline 282
;  	fs_counter = 0;
	clr R2
	clr R3
	sts _fs_counter+1,R3
	sts _fs_counter,R2
	.dbline 283
; 	}
L39:
	.dbline -2
L37:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e main _main fV
;  ad_result_low -> R14,R15
; ad_result_high -> R12,R13
;  ad_result_sum -> y+3
;        samples -> R10,R11
	.even
_main::
	sbiw R28,7
	.dbline -1
	.dbline 289
; }
; /****************************************************/
; // MAIN
; /****************************************************/
; void main()
; {
	.dbline 290
;  long ad_result_sum = 0;
	ldi R20,0
	ldi R21,0
	ldi R22,0
	ldi R23,0
	std y+3,R20
	std y+4,R21
	std y+5,R22
	std y+6,R23
	.dbline 291
;  int samples=0, ad_result_high = 0, ad_result_low = 1023;
	clr R10
	clr R11
	.dbline 291
	clr R12
	clr R13
	.dbline 291
	ldi R24,1023
	ldi R25,3
	movw R14,R24
	.dbline 293
; 
;  initialization();
	xcall _initialization
	.dbline 294
;  DATA_INITIALIZATION();
	xcall _DATA_INITIALIZATION
	.dbline 296
;  
;  CAN_RX;
	sbi 0xb,4
	.dbline 298
;   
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
	.dbline 307
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 309
;  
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
	.dbline 320
;  
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 321
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 322
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 323
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 324
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 325
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 326
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 327
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 328
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 329
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	xjmp L52
L51:
	.dbline 331
;  
;  while (samples <= (COUNTER_CONSTANT-1)){
	.dbline 332
;   	   WDR();
	wdr
	.dbline 333
; 	   AD_CONVERTER_SETUP();
	xcall _AD_CONVERTER_SETUP
	.dbline 334
; 	   if (ad_flag == WAIT){
	lds R2,_ad_flag
	tst R2
	brne L54
X21:
	.dbline 334
	.dbline 335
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
	.dbline 336
; 	   	  samples++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 337
; 	   	  if (ad_result > ad_result_high)
	cp R12,R2
	cpc R13,R3
	brsh L56
X22:
	.dbline 338
; 	   	  	 ad_result_high = ad_result;
	movw R12,R2
L56:
	.dbline 339
; 	   	  if (ad_result < ad_result_low)
	lds R2,_ad_result
	lds R3,_ad_result+1
	cp R2,R14
	cpc R3,R15
	brsh L58
X23:
	.dbline 340
; 	   	  	 ad_result_low = ad_result;
	movw R14,R2
L58:
	.dbline 341
; 		  }
L54:
	.dbline 342
; 	   }
L52:
	.dbline 331
	ldi R24,99
	ldi R25,0
	cp R24,R10
	cpc R25,R11
	brge L51
X24:
	.dbline 344
;  
;  ad_result = ad_result_sum / samples;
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
	.dbline 345
;  slot_address = ADDRESS_TABLE(ad_result);
	xcall _ADDRESS_TABLE
	sts _slot_address,R16
	.dbline 346
;  mod_address = moduleAddress(slot_address);
	mov R24,R16
	subi R24,240    ; addi 16
	sts _mod_address,R24
	.dbline 348
;  
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 349
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 350
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 351
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 352
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 353
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 354
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 355
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 356
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 357
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 359
;  
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 360
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 361
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 362
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 363
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 364
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 365
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 366
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 367
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 368
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 370
;  
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 371
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 372
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 373
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 374
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 375
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 376
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 377
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 378
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 379
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 381
;  
;  ad_result_sum = 0;
	ldi R20,0
	ldi R21,0
	ldi R22,0
	ldi R23,0
	std y+3,R20
	std y+4,R21
	std y+5,R22
	std y+6,R23
	.dbline 382
;  samples=0; ad_result_high = 0; ad_result_low = 1023;
	clr R10
	clr R11
	.dbline 382
	clr R12
	clr R13
	.dbline 382
	ldi R24,1023
	ldi R25,3
	movw R14,R24
	xjmp L61
L60:
	.dbline 384
; 
;  while (samples <= (COUNTER_CONSTANT-1)){
	.dbline 385
;   	   WDR();
	wdr
	.dbline 386
; 	   AD_CONVERTER_SETUP();
	xcall _AD_CONVERTER_SETUP
	.dbline 387
; 	   if (ad_flag == WAIT){
	lds R2,_ad_flag
	tst R2
	brne L63
X25:
	.dbline 387
	.dbline 388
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
	.dbline 389
; 	   	  samples++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 390
; 	   	  if (ad_result > ad_result_high)
	cp R12,R2
	cpc R13,R3
	brsh L65
X26:
	.dbline 391
; 	   	  	 ad_result_high = ad_result;
	movw R12,R2
L65:
	.dbline 392
; 	   	  if (ad_result < ad_result_low)
	lds R2,_ad_result
	lds R3,_ad_result+1
	cp R2,R14
	cpc R3,R15
	brsh L67
X27:
	.dbline 393
; 	   	  	 ad_result_low = ad_result;
	movw R14,R2
L67:
	.dbline 394
; 		  }
L63:
	.dbline 395
; 	   }
L61:
	.dbline 384
	ldi R24,99
	ldi R25,0
	cp R24,R10
	cpc R25,R11
	brge L60
X28:
	.dbline 397
;  
;  ad_result = ad_result_sum / samples;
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
	.dbline 398
;  slot_address = ADDRESS_TABLE(ad_result);
	xcall _ADDRESS_TABLE
	sts _slot_address,R16
	.dbline 399
;  mod_address = moduleAddress(slot_address);
	mov R24,R16
	subi R24,240    ; addi 16
	sts _mod_address,R24
	.dbline 401
;    
;  ALTERA_RESET(1000);
	ldi R16,1000
	ldi R17,3
	xcall _ALTERA_RESET
	.dbline 403
;  
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 404
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 405
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 406
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 407
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 408
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 409
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 410
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 411
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 412
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 413
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 414
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 415
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 416
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 417
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 419
; 
;  	ALTERA_write();
	xcall _ALTERA_write
	.dbline 420
; 	ALTERA_write();
	xcall _ALTERA_write
	.dbline 421
; 	ALTERA_write();
	xcall _ALTERA_write
	.dbline 422
; 	if (ALTERA3 == 0xFF)
	lds R24,_ALTERA3
	cpi R24,255
	brne L69
X29:
	.dbline 423
; 	   ALTERA3 = 0;
	clr R2
	sts _ALTERA3,R2
L69:
	.dbline 424
; 	if (ALTERA4 == 0xFF)
	lds R24,_ALTERA4
	cpi R24,255
	brne L71
X30:
	.dbline 425
; 	   ALTERA4 = 0;
	clr R2
	sts _ALTERA4,R2
L71:
	.dbline 426
; 	if ((ALTERA3 == 0) && (ALTERA4 == 0))
	lds R2,_ALTERA3
	tst R2
	brne L73
X31:
	lds R2,_ALTERA4
	tst R2
	brne L73
X32:
	.dbline 427
; 	   fpga_firmware_check = 0;
	clr R2
	sts _fpga_firmware_check,R2
L73:
	.dbline 429
; 	   
; 	setFPGASoftwareRevision(((ALTERA3 & 0xF0) >> 4), (ALTERA3 & 0x0F), ((ALTERA4 & 0xF0) >> 4), (ALTERA4 & 0x0F));
	lds R10,_ALTERA4
	mov R24,R10
	andi R24,15
	std y+2,R24
	mov R24,R10
	andi R24,240
	swap R24
	andi R24,#0x0F
	std y+0,R24
	lds R10,_ALTERA3
	mov R18,R10
	andi R18,15
	mov R16,R10
	andi R16,240
	swap R16
	andi R16,#0x0F
	xcall _setFPGASoftwareRevision
	.dbline 431
; 
;  init_CS8416();
	xcall _init_CS8416
	.dbline 432
;  AK4396_RESET(1000);
	ldi R16,1000
	ldi R17,3
	xcall _AK4396_RESET
	.dbline 434
;  
;  READ_DIP_SWITCHES();
	xcall _READ_DIP_SWITCHES
	.dbline 436
;  
;  if ((dip_switches & BIT6) != 0){ // OFF =1 
	lds R2,_dip_switches
	sbrs R2,6
	rjmp L75
X33:
	.dbline 436
	.dbline 437
;  	dip_switch_enabled = YES;
	ldi R24,1
	sts _dip_switch_enabled,R24
	.dbline 438
; 	}
	xjmp L76
L75:
	.dbline 440
;  else
;  	 dip_switch_enabled = NO;
	clr R2
	sts _dip_switch_enabled,R2
L76:
	.dbline 442
; 	 
;  if ((dip_switches & BIT7) != 0){
	lds R2,_dip_switches
	sbrs R2,7
	rjmp L77
X34:
	.dbline 442
	.dbline 443
;  	dashboard_enabled = YES;
	ldi R24,1
	sts _dashboard_enabled,R24
	.dbline 445
; 	//dip_switch_enabled = NO;
; 	}
	xjmp L78
L77:
	.dbline 447
;  else
;   	 dashboard_enabled = NO;
	clr R2
	sts _dashboard_enabled,R2
L78:
	.dbline 449
; 	 
;  WDR();
	wdr
	.dbline 451
;  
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
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 458
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 459
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 460
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 461
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 463
;  
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 464
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 465
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 466
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 467
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 492
;  
; /* wait(3000);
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
; /* while (counter != 0){
;  	WDR();
; 	AD_CONVERTER_SETUP();
; 	slot_address = ADDRESS_TABLE(ad_result);
; 		
; 	if (slot_address != pslot_address)
; 	   counter = COUNTER_CONSTANT;
; 	pslot_address = slot_address;
; 	}
; */
;  //mod_address = moduleAddress(slot_address);
;  RESTORE_INFORMATION_EEPROM();
	xcall _RESTORE_INFORMATION_EEPROM
	.dbline 494
;    
;  DATA_SETUP();
	xcall _DATA_SETUP
	.dbline 495
;  CANinit();
	xcall _CANinit
	.dbline 497
;  
;  if (dip_switch_enabled == NO)
	lds R2,_dip_switch_enabled
	tst R2
	brne L79
X35:
	.dbline 498
;  	RESTORE_INFORMATION_EEPROM();
	xcall _RESTORE_INFORMATION_EEPROM
	xjmp L80
L79:
	.dbline 499
;  else{
	.dbline 500
;     dip_switches = INVERT_DATA(dip_switches);
	lds R16,_dip_switches
	xcall _INVERT_DATA
	mov R10,R16
	sts _dip_switches,R10
	.dbline 501
;     if ((dip_switches & BIT2) != 0)
	sbrs R16,2
	rjmp L81
X36:
	.dbline 502
;    	  tone_generation = YES;
	ldi R24,1
	sts _tone_generation,R24
	xjmp L82
L81:
	.dbline 504
;     else
;    	   tone_generation = NO;
	clr R2
	sts _tone_generation,R2
L82:
	.dbline 506
;    
;     if ((dip_switches & (BIT0|BIT1)) == 0)
	lds R24,_dip_switches
	andi R24,3
	brne L83
X37:
	.dbline 507
;    	  calibration = CAL_20DBFS;
	ldi R24,1
	sts _calibration,R24
	xjmp L84
L83:
	.dbline 508
;     else if (((dip_switches & BIT1) == 0) && ((dip_switches & BIT0) != 0))
	lds R10,_dip_switches
	sbrc R10,1
	rjmp L85
X38:
	sbrs R10,0
	rjmp L85
X39:
	.dbline 509
;    	  calibration = CAL_18DBFS;
	ldi R24,2
	sts _calibration,R24
	xjmp L86
L85:
	.dbline 510
;     else if (((dip_switches & BIT0) == 0) && ((dip_switches & BIT1) != 0))
	lds R10,_dip_switches
	sbrc R10,0
	rjmp L87
X40:
	sbrs R10,1
	rjmp L87
X41:
	.dbline 511
;    	  calibration = CAL_12DBFS;
	ldi R24,3
	sts _calibration,R24
	xjmp L88
L87:
	.dbline 513
;     else
;    	  calibration = DISABLED;
	clr R2
	sts _calibration,R2
L88:
L86:
L84:
	.dbline 515
;     
; 	ALTERA_write();
	xcall _ALTERA_write
	.dbline 516
; 	}
L80:
	.dbline 518
; 	
;  wait(1000);
	ldi R16,1000
	ldi R17,3
	xcall _wait
	.dbline 520
;       
;  REFRESH_AK4396();
	xcall _REFRESH_AK4396
	.dbline 521
;  CAN_TX;
	cbi 0xb,4
	xjmp L90
L89:
	.dbline 523
;  
;  while(1){
	.dbline 526
;    	 	
; 		// These are routines that deal with the CS8416
; 	if (alteraProgStart == NO){
	lds R2,_alteraProgStart
	tst R2
	brne L92
X42:
	.dbline 526
	.dbline 528
; 		
; 		WDR();
	wdr
	.dbline 530
; 		
; 		Astatus = CS8416_READ_LOCK_ALL();
	xcall _CS8416_READ_LOCK_ALL
	mov R10,R16
	sts _Astatus,R10
	.dbline 531
; 		Astatus = INVERT_DATA(Astatus);
	xcall _INVERT_DATA
	mov R10,R16
	sts _Astatus,R10
	.dbline 534
; 		
; 		//fs_flag = (PING & BIT1) >> 1;
; 		if ((ALTERA2 == 0xAA))
	lds R24,_ALTERA2
	cpi R24,170
	brne L94
X43:
	.dbline 535
; 		   fs_flag = (ALTERA1 & 0x03);
	lds R24,_ALTERA1
	andi R24,3
	sts _fs_flag,R24
L94:
	.dbline 536
; 		if (CS8416_READ_SAMPLE_RATE() == 0)
	xcall _CS8416_READ_SAMPLE_RATE
	mov R10,R16
	tst R16
	brne L96
X44:
	.dbline 537
; 		   fs_flag &= ~BIT2;
	lds R24,_fs_flag
	andi R24,251
	sts _fs_flag,R24
	xjmp L97
L96:
	.dbline 539
; 		else
; 		   fs_flag |= BIT2;
	lds R24,_fs_flag
	ori R24,4
	sts _fs_flag,R24
L97:
	.dbline 541
; 		   
; 		DEBOUNCE_fs();
	xcall _DEBOUNCE_fs
	.dbline 563
; 		  
; /*		if (CS8416_READ_SAMPLE_RATE() == 0)
; 		   fs = NORMAL_SPEED;
; 		else if (((fs_flag & BIT0) != 0) && ((fs_flag & BIT1) == 0)){
; 		   fs = DOUBLE_SPEED;
; 		   PORTG &= ~BIT4;
; 		   }
; 		else if (((fs_flag & BIT0) != 0) && ((fs_flag & BIT1) != 0)){
; 		   fs = QUAD_SPEED;
; 		   PORTG |= BIT4;
; 		   }
; 		else
; 		   fs = NORMAL_SPEED;
; 		
; 		if (fs != pfs){
; 		   AK4396_RESET(1000);
;  	   	   REFRESH_AK4396();
; 	   	   }
; 		pfs = fs;
; 			
; 		*/
; 		WDR();
	wdr
	.dbline 565
; 		
; 		PROCESS_EQ_PUSHBUTTONS();
	xcall _PROCESS_EQ_PUSHBUTTONS
	.dbline 566
; 		PROCESS_MODES();
	xcall _PROCESS_MODES
	.dbline 567
; 		READ_DIP_SWITCHES();
	xcall _READ_DIP_SWITCHES
	.dbline 568
; 		REFRESH_LEDS();
	xcall _REFRESH_LEDS
	.dbline 570
; 		
; 		WDR();
	wdr
	.dbline 573
; 		
; 		// Write data to ALTERA
; 		ALTERA_write();  	 // write data to altera
	xcall _ALTERA_write
	.dbline 582
; 		//ALTERA_read_write();
; /*		if (ALTERA3 == 0xFF)
; 	   	   ALTERA3 = 0;
; 		if (ALTERA4 == 0xFF)
; 	   	   ALTERA4 = 0;
; 	
; 		setFPGASoftwareRevision(((ALTERA3 & 0xF0) >> 4), (ALTERA3 & 0x0F), ((ALTERA4 & 0xF0) >> 4), (ALTERA4 & 0x0F));
; */
; 	} else {
	xjmp L93
L92:
	.dbline 582
	.dbline 583
; 	   if (alteraProgStart == YES){
	lds R24,_alteraProgStart
	cpi R24,1
	brne L98
X45:
	.dbline 583
	.dbline 584
; 	      LOCK_LED_ON;
	sbi 0xe,0
	.dbline 585
; 		  NO_LOCK_LED_ON;
	sbi 0xe,1
	.dbline 586
; 	   } else {
	xjmp L99
L98:
	.dbline 586
	.dbline 587
; 	   	  LOCK_LED_OFF;
	cbi 0xe,0
	.dbline 588
; 	   	  NO_LOCK_LED_OFF;
	cbi 0xe,1
	.dbline 589
; 	   }
L99:
	.dbline 590
; 	}
L93:
	.dbline 592
; 	
; 	   WDR();
	wdr
	.dbline 594
; 	
; 		CAN_FUNCTIONS();
	xcall _CAN_FUNCTIONS
	.dbline 596
; 		
; 		if (save_settings){
	lds R2,_save_settings
	tst R2
	breq L100
X46:
	.dbline 596
	.dbline 597
; 	   	   save_settings = NO;
	clr R2
	sts _save_settings,R2
	.dbline 598
; 	   	   SAVE_INFORMATION_EEPROM();
	xcall _SAVE_INFORMATION_EEPROM
	.dbline 599
; 	   	   }
L100:
	.dbline 600
; 		}
L90:
	.dbline 523
	xjmp L89
X47:
	.dbline -2
L50:
	.dbline 0 ; func end
	adiw R28,7
	ret
	.dbsym r ad_result_low 14 I
	.dbsym r ad_result_high 12 I
	.dbsym l ad_result_sum 3 L
	.dbsym r samples 10 I
	.dbend
	.area bss(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\V107-N~1\v100w.c
_cal_switch3::
	.blkb 1
	.dbsym e cal_switch3 _cal_switch3 c
_cal_switch2::
	.blkb 1
	.dbsym e cal_switch2 _cal_switch2 c
_cal_switch1::
	.blkb 1
	.dbsym e cal_switch1 _cal_switch1 c
_pfs_flag::
	.blkb 1
	.dbsym e pfs_flag _pfs_flag c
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
