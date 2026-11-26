	.module v100w.c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\v100w.c
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\v100w.c
_eq_pushbuttons::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\v100w.c
	.dbsym e eq_pushbuttons _eq_pushbuttons c
_pb::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\v100w.c
	.dbsym e pb _pb c
_eq_refresh::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\v100w.c
	.dbsym e eq_refresh _eq_refresh c
_slot_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\v100w.c
	.dbsym e slot_address _slot_address c
_pslot_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\v100w.c
	.dbsym e pslot_address _pslot_address c
_mod_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\v100w.c
	.dbsym e mod_address _mod_address c
_fs_flag::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\v100w.c
	.dbsym e fs_flag _fs_flag c
_fs_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\v100w.c
	.dbsym e fs_counter _fs_counter i
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\v100w.c
	.dbfunc e wait _wait fV
;           time -> R16,R17
	.even
_wait::
	.dbline -1
	.dbline 74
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
; void setBaseProductInfo(const char* supplier,
;                         const char* product,
;                         const char* descriptor,
;                         const char* mibBase,
;                         uint8 upgradeTypes);
; 
; /**************************************************/
; //  SUBROUTINES
; /**************************************************/
; /****************************************************************/
; /*	This section for initialization and useful subroutines  	*/
; /****************************************************************/
; void wait(int time)
; {
	xjmp L6
L5:
	.dbline 75
; 	while(time){
	.dbline 76
; 		WDR();
	wdr
	.dbline 77
; 		time--;
	subi R16,1
	sbci R17,0
	.dbline 78
; 		}
L6:
	.dbline 75
	cpi R16,0
	cpc R16,R17
	brne L5
X0:
	.dbline -2
L4:
	.dbline 0 ; func end
	ret
	.dbsym r time 16 I
	.dbend
	.dbfunc e port_init _port_init fV
	.even
_port_init::
	.dbline -1
	.dbline 83
; 			  
; }	 
; /**************************************************/
; void port_init(void)
; {
	.dbline 84
;  PORTA = 0xFF;
	ldi R24,255
	out 0x2,R24
	.dbline 85
;  DDRA  = 0x00;
	clr R2
	out 0x1,R2
	.dbline 87
;  
;  PORTB = 0x00;
	out 0x5,R2
	.dbline 88
;  DDRB  = 0xFF;
	out 0x4,R24
	.dbline 90
;  
;  PORTC = 0x3F; //m103 output only
	ldi R24,63
	out 0x8,R24
	.dbline 91
;  DDRC  = 0xFD;
	ldi R24,253
	out 0x7,R24
	.dbline 93
;  
;  PORTD = 0x0F;
	ldi R24,15
	out 0xb,R24
	.dbline 94
;  DDRD  = 0x90;
	ldi R24,144
	out 0xa,R24
	.dbline 96
;  
;  PORTE = 0xFF;
	ldi R24,255
	out 0xe,R24
	.dbline 97
;  DDRE  = 0xFB;
	ldi R24,251
	out 0xd,R24
	.dbline 99
;  
;  PORTF = 0xFF;
	ldi R24,255
	out 0x11,R24
	.dbline 100
;  DDRF  = 0x00;
	out 0x10,R2
	.dbline 102
;  
;  PORTG = 0xFF;
	out 0x14,R24
	.dbline 103
;  DDRG  = 0x11;
	ldi R24,17
	out 0x13,R24
	.dbline -2
L8:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e watchdog_init _watchdog_init fV
	.even
_watchdog_init::
	.dbline -1
	.dbline 109
; }
; /***********************************************************/
; //Watchdog initialize
; // prescale: 16K 
; void watchdog_init(void)
; {
	.dbline 110
;  WDR(); //this prevents a timout on enabling
	wdr
	.dbline 111
;  WDTCR = 0x08; //WATCHDOG ENABLED - dont forget to issue WDRs
	ldi R24,8
	sts 96,R24
	.dbline -2
L9:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e initialization _initialization fV
	.even
_initialization::
	.dbline -1
	.dbline 116
; }
; /************************************************************/
; //call this routine to initialize all peripherals
; void initialization(void)
; {
	.dbline 118
;  //stop errant interrupts until set up
;  CLI(); //disable all interrupts
	cli
	.dbline 120
;  //XDIV  = 0x00; //xtal divider
;  XMCRA = 0x00; //external memory
	clr R2
	sts 116,R2
	.dbline 121
;  port_init();
	xcall _port_init
	.dbline 122
;  watchdog_init();
	xcall _watchdog_init
	.dbline 123
;  adc_init();
	xcall _adc_init
	.dbline 125
; 
;  MCUCR = 0x00;
	clr R2
	out 0x35,R2
	.dbline 126
;  EICRA = 0x00; //extended ext ints
	sts 105,R2
	.dbline 127
;  EICRB = 0x00; //extended ext ints
	sts 106,R2
	.dbline 128
;  EIMSK = 0x00;
	out 0x1d,R2
	.dbline 132
; 
; // TIMSK = 0x00; //timer interrupt sources
; // ETIMSK = 0x00; //extended timer interrupt sources
;  TIMSK0 = 0x00;  //the TIMSK and ETIMSK in M128 equivalents
	sts 110,R2
	.dbline 133
;  TIMSK1 = 0x00;
	sts 111,R2
	.dbline 134
;  TIMSK2 = 0x00;
	sts 112,R2
	.dbline 135
;  TIMSK3 = 0x00;
	sts 113,R2
	.dbline 137
;   
;  SEI(); //re-enable interrupts
	sei
	.dbline 140
;  //all peripherals are now initialized
;  
;  EEPROM_initialization();
	xcall _EEPROM_initialization
	.dbline -2
L10:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e DATA_INITIALIZATION _DATA_INITIALIZATION fV
	.even
_DATA_INITIALIZATION::
	.dbline -1
	.dbline 145
; 
; }
; /******************************************************/
; void DATA_INITIALIZATION(void)
; {
	.dbline 149
; // CS8416_RS1_LOW;		  // take CS8416-1 into of reset
; // CS8416_RS2_LOW;		  // take CS8416-2 into of reset
; 
;  LOCK_LED_ON;
	sbi 0xe,0
	.dbline 150
;  NO_LOCK_LED_OFF;
	cbi 0xe,1
	.dbline 151
;  EQ_LED_OFF;
	cbi 0xe,3
	.dbline 152
;  COM_ACTIVITY_LED_OFF;
	cbi 0xe,4
	.dbline 153
;  COM_ERROR_LED_OFF;
	cbi 0xe,5
	.dbline -2
L11:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e READ_DIP_SWITCHES _READ_DIP_SWITCHES fV
	.even
_READ_DIP_SWITCHES::
	.dbline -1
	.dbline 159
; }
; /********************************************************/
; void READ_DIP_SWITCHES(void)
; //Because Dashboard can override these settings only acknowledge
; //a state change in jumpers.
; {
	.dbline 160
;  dip_switches = MIRROR(DIP_SWITCHES_PIN);
	in R16,0x0
	xcall _MIRROR
	sts _dip_switches,R16
	.dbline -2
L12:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e REFRESH_LEDS _REFRESH_LEDS fV
	.even
_REFRESH_LEDS::
	.dbline -1
	.dbline 164
; }
; /********************************************************/
; void REFRESH_LEDS(void)
; {
	.dbline 165
;  if ((Astatus & BIT0) != 0){
	lds R2,_Astatus
	sbrs R2,0
	rjmp L14
X1:
	.dbline 165
	.dbline 166
;  	LOCK_LED_ON;
	sbi 0xe,0
	.dbline 167
; 	NO_LOCK_LED_OFF;
	cbi 0xe,1
	.dbline 168
; 	if (aes1_lock == NO){
	lds R2,_aes1_lock
	tst R2
	brne L16
X2:
	.dbline 168
	.dbline 169
; 	   AK4396_RESET(1000);
	ldi R16,1000
	ldi R17,3
	xcall _AK4396_RESET
	.dbline 170
;  	   REFRESH_AK4396();
	xcall _REFRESH_AK4396
	.dbline 171
; 	   }
L16:
	.dbline 172
; 	aes1_lock = YES;
	ldi R24,1
	sts _aes1_lock,R24
	.dbline 173
; 	}
	xjmp L15
L14:
	.dbline 174
;  else{
	.dbline 175
;  	  LOCK_LED_OFF;
	cbi 0xe,0
	.dbline 176
;    	  NO_LOCK_LED_ON;
	sbi 0xe,1
	.dbline 177
; 	  aes1_lock = NO;
	clr R2
	sts _aes1_lock,R2
	.dbline 178
; 	  AK4396_POWER_DOWN();		  	  // reset the AK4396
	xcall _AK4396_POWER_DOWN
	.dbline 179
;  	  }
L15:
	.dbline 181
;    
;  if (eq1_active == YES)
	lds R24,_eq1_active
	cpi R24,1
	brne L18
X3:
	.dbline 182
;   	EQ_LED_ON;
	sbi 0xe,3
	xjmp L19
L18:
	.dbline 184
;  else
;   	 EQ_LED_OFF;
	cbi 0xe,3
L19:
	.dbline -2
L13:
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
	.dbline 200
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
	.dbline 203
;  unsigned char i;
;  
;  i = data ^ 0xFF;				   //invert data
	ldi R24,255
	ldi R25,0
	mov R10,R16
	clr R11
	eor R10,R24
	eor R11,R25
	.dbline 205
; 
;  return i;
	mov R16,R10
	.dbline -2
L20:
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
	.dbline 209
; }  
; /*****************************************************************/
; unsigned char MIRROR(unsigned char data)
; {
	.dbline 212
;  unsigned char data1;
;  
;  if ((data & BIT0) == 0)	  // moving bit 0
	sbrc R16,0
	rjmp L22
X4:
	.dbline 213
;  	data1 &= ~BIT7;
	andi R20,127
	xjmp L23
L22:
	.dbline 215
;  else
;  	data1 |= BIT7;
	ori R20,128
L23:
	.dbline 217
; 
;  if ((data & BIT1) == 0)	  // moving bit 1
	sbrc R16,1
	rjmp L24
X5:
	.dbline 218
;  	data1 &= ~BIT6;
	andi R20,191
	xjmp L25
L24:
	.dbline 220
;  else
;  	data1 |= BIT6;
	ori R20,64
L25:
	.dbline 222
; 	
;  if ((data & BIT2) == 0)	  // moving bit 2
	sbrc R16,2
	rjmp L26
X6:
	.dbline 223
;  	data1 &= ~BIT5;
	andi R20,223
	xjmp L27
L26:
	.dbline 225
;  else
;  	data1 |= BIT5;
	ori R20,32
L27:
	.dbline 227
; 	
;  if ((data & BIT3) == 0)	  // moving bit 3
	sbrc R16,3
	rjmp L28
X7:
	.dbline 228
;  	data1 &= ~BIT4;
	andi R20,239
	xjmp L29
L28:
	.dbline 230
;  else
;  	data1 |= BIT4;
	ori R20,16
L29:
	.dbline 232
; 
;  if ((data & BIT4) == 0)	  // moving bit 4
	sbrc R16,4
	rjmp L30
X8:
	.dbline 233
;  	data1 &= ~BIT3;
	andi R20,247
	xjmp L31
L30:
	.dbline 235
;  else
;  	data1 |= BIT3;
	ori R20,8
L31:
	.dbline 237
; 	
;  if ((data & BIT5) == 0)	  // moving bit 5
	sbrc R16,5
	rjmp L32
X9:
	.dbline 238
;  	data1 &= ~BIT2;
	andi R20,251
	xjmp L33
L32:
	.dbline 240
;  else
;  	data1 |= BIT2;
	ori R20,4
L33:
	.dbline 242
; 
; if ((data & BIT6) == 0)	  	  // moving bit 6
	sbrc R16,6
	rjmp L34
X10:
	.dbline 243
;  	data1 &= ~BIT1;
	andi R20,253
	xjmp L35
L34:
	.dbline 245
;  else
;  	data1 |= BIT1;
	ori R20,2
L35:
	.dbline 247
; 
;  if ((data & BIT7) == 0)	  // moving bit 7
	sbrc R16,7
	rjmp L36
X11:
	.dbline 248
;  	data1 &= ~BIT0;
	andi R20,254
	xjmp L37
L36:
	.dbline 250
;  else
;  	data1 |= BIT0;
	ori R20,1
L37:
	.dbline 252
; 	
;  return data1;
	mov R16,R20
	.dbline -2
L21:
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
	.dbline 256
; }
; /**************************************************************/
; void DEBOUNCE_fs(void)
; {
	.dbline 257
;  if (fs_flag != pfs_flag){
	lds R2,_pfs_flag
	lds R3,_fs_flag
	cp R3,R2
	brne X20
	xjmp L39
X20:
X12:
	.dbline 257
	.dbline 258
; 	if (fs_counter < EQ_PUSHBUTTON_DEBOUNCE)
	lds R24,_fs_counter
	lds R25,_fs_counter+1
	cpi R24,255
	ldi R30,0
	cpc R25,R30
	brsh L41
X13:
	.dbline 259
; 	   fs_counter++;
	adiw R24,1
	sts _fs_counter+1,R25
	sts _fs_counter,R24
	xjmp L40
L41:
	.dbline 260
; 	else{
	.dbline 261
; 		fs_counter = 0;
	clr R2
	clr R3
	sts _fs_counter+1,R3
	sts _fs_counter,R2
	.dbline 262
; 		pfs_flag = fs_flag;
	lds R2,_fs_flag
	sts _pfs_flag,R2
	.dbline 265
; 		
; 		//if (CS8416_READ_SAMPLE_RATE() == 0)
; 		if (fs_flag & BIT2)
	sbrs R2,2
	rjmp L43
X14:
	.dbline 266
; 		   fs = NORMAL_SPEED;
	clr R2
	sts _fs,R2
	xjmp L44
L43:
	.dbline 267
; 		else if (((fs_flag & BIT0) != 0) && ((fs_flag & BIT1) == 0)){
	lds R2,_fs_flag
	sbrs R2,0
	rjmp L45
X15:
	sbrc R2,1
	rjmp L45
X16:
	.dbline 267
	.dbline 268
; 		   fs = DOUBLE_SPEED;
	ldi R24,1
	sts _fs,R24
	.dbline 269
; 		   PORTG &= ~BIT4;
	cbi 0x14,4
	.dbline 270
; 		   }
	xjmp L46
L45:
	.dbline 271
; 		else if (((fs_flag & BIT0) != 0) && ((fs_flag & BIT1) != 0)){
	lds R2,_fs_flag
	sbrs R2,0
	rjmp L47
X17:
	sbrs R2,1
	rjmp L47
X18:
	.dbline 271
	.dbline 272
; 		   fs = QUAD_SPEED;
	ldi R24,2
	sts _fs,R24
	.dbline 273
; 		   PORTG |= BIT4;
	sbi 0x14,4
	.dbline 274
; 		   }
	xjmp L48
L47:
	.dbline 276
; 		else
; 		   fs = NORMAL_SPEED;
	clr R2
	sts _fs,R2
L48:
L46:
L44:
	.dbline 278
; 		
; 		if (fs != pfs){
	lds R2,_pfs
	lds R3,_fs
	cp R3,R2
	breq L49
X19:
	.dbline 278
	.dbline 279
; 		   AK4396_RESET(1000);
	ldi R16,1000
	ldi R17,3
	xcall _AK4396_RESET
	.dbline 280
;  	   	   REFRESH_AK4396();
	xcall _REFRESH_AK4396
	.dbline 281
; 	   	   }
L49:
	.dbline 282
; 		pfs = fs;
	lds R2,_fs
	sts _pfs,R2
	.dbline 284
; 		
; 		}
	.dbline 285
; 	}
	xjmp L40
L39:
	.dbline 286
;  else{
	.dbline 287
;  	fs_counter = 0;
	clr R2
	clr R3
	sts _fs_counter+1,R3
	sts _fs_counter,R2
	.dbline 288
; 	}
L40:
	.dbline -2
L38:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e main _main fV
	.even
_main::
	.dbline -1
	.dbline 296
; }
;                        
; 
; /****************************************************/
; // MAIN
; /****************************************************/
; void main()
; {
	.dbline 297
;  initialization();
	xcall _initialization
	.dbline 298
;  DATA_INITIALIZATION();
	xcall _DATA_INITIALIZATION
	.dbline 300
;  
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
	.dbline 306
;  
;  ALTERA_RESET(1000);
	ldi R16,1000
	ldi R17,3
	xcall _ALTERA_RESET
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
;  init_CS8416();
	xcall _init_CS8416
	.dbline 315
;  AK4396_RESET(1000);
	ldi R16,1000
	ldi R17,3
	xcall _AK4396_RESET
	.dbline 317
;  
;  READ_DIP_SWITCHES();
	xcall _READ_DIP_SWITCHES
	.dbline 319
;  
;  if ((dip_switches & BIT6) != 0){ // OFF =1 
	lds R2,_dip_switches
	sbrs R2,6
	rjmp L52
X21:
	.dbline 319
	.dbline 320
;  	dip_switch_enabled = YES;
	ldi R24,1
	sts _dip_switch_enabled,R24
	.dbline 321
; 	}
	xjmp L53
L52:
	.dbline 323
;  else
;  	 dip_switch_enabled = NO;
	clr R2
	sts _dip_switch_enabled,R2
L53:
	.dbline 325
; 	 
;  if ((dip_switches & BIT7) != 0){
	lds R2,_dip_switches
	sbrs R2,7
	rjmp L54
X22:
	.dbline 325
	.dbline 326
;  	dashboard_enabled = YES;
	ldi R24,1
	sts _dashboard_enabled,R24
	.dbline 328
; 	//dip_switch_enabled = NO;
; 	}
	xjmp L55
L54:
	.dbline 330
;  else
;   	 dashboard_enabled = NO;
	clr R2
	sts _dashboard_enabled,R2
L55:
	.dbline 332
; 	 
;  WDR();
	wdr
	xjmp L57
L56:
	.dbline 334
;   
;  while (counter != 0){
	.dbline 335
;  	WDR();
	wdr
	.dbline 336
; 	AD_CONVERTER_SETUP();
	xcall _AD_CONVERTER_SETUP
	.dbline 337
; 	slot_address = ADDRESS_TABLE(ad_result);
	lds R16,_ad_result
	lds R17,_ad_result+1
	xcall _ADDRESS_TABLE
	sts _slot_address,R16
	.dbline 339
; 		
; 	if (slot_address != pslot_address)
	lds R2,_pslot_address
	cp R16,R2
	breq L59
X23:
	.dbline 340
; 	   counter = COUNTER_CONSTANT;
	ldi R24,3
	sts _counter,R24
L59:
	.dbline 341
; 	pslot_address = slot_address;
	lds R2,_slot_address
	sts _pslot_address,R2
	.dbline 342
; 	}
L57:
	.dbline 334
	lds R2,_counter
	tst R2
	brne L56
X24:
	.dbline 344
; 
;  mod_address = moduleAddress(slot_address);
	lds R24,_slot_address
	subi R24,240    ; addi 16
	sts _mod_address,R24
	.dbline 345
;  CANinit();
	xcall _CANinit
	.dbline 346
;  DATA_SETUP();
	xcall _DATA_SETUP
	.dbline 348
; 
;  if (dip_switch_enabled == NO)
	lds R2,_dip_switch_enabled
	tst R2
	brne L61
X25:
	.dbline 349
;  	RESTORE_INFORMATION_EEPROM();
	xcall _RESTORE_INFORMATION_EEPROM
	xjmp L62
L61:
	.dbline 350
;  else{
	.dbline 351
;     dip_switches = INVERT_DATA(dip_switches);
	lds R16,_dip_switches
	xcall _INVERT_DATA
	sts _dip_switches,R16
	.dbline 352
;     if ((dip_switches & BIT2) != 0)
	sbrs R16,2
	rjmp L63
X26:
	.dbline 353
;    	  tone_generation = YES;
	ldi R24,1
	sts _tone_generation,R24
	xjmp L64
L63:
	.dbline 355
;     else
;    	   tone_generation = NO;
	clr R2
	sts _tone_generation,R2
L64:
	.dbline 357
;    
;     if ((dip_switches & (BIT0|BIT1)) == 0)
	lds R24,_dip_switches
	andi R24,3
	brne L65
X27:
	.dbline 358
;    	  calibration = CAL_20DBFS;
	ldi R24,1
	sts _calibration,R24
	xjmp L66
L65:
	.dbline 359
;     else if (((dip_switches & BIT1) == 0) && ((dip_switches & BIT0) != 0))
	lds R10,_dip_switches
	sbrc R10,1
	rjmp L67
X28:
	sbrs R10,0
	rjmp L67
X29:
	.dbline 360
;    	  calibration = CAL_18DBFS;
	ldi R24,2
	sts _calibration,R24
	xjmp L68
L67:
	.dbline 361
;     else if (((dip_switches & BIT0) == 0) && ((dip_switches & BIT1) != 0))
	lds R10,_dip_switches
	sbrc R10,0
	rjmp L69
X30:
	sbrs R10,1
	rjmp L69
X31:
	.dbline 362
;    	  calibration = CAL_12DBFS;
	ldi R24,3
	sts _calibration,R24
	xjmp L70
L69:
	.dbline 364
;     else
;    	  calibration = DISABLED;
	clr R2
	sts _calibration,R2
L70:
L68:
L66:
	.dbline 366
;     
; 	ALTERA_write();
	xcall _ALTERA_write
	.dbline 367
; 	}
L62:
	.dbline 369
; 	
;  wait(1000);
	ldi R16,1000
	ldi R17,3
	xcall _wait
	.dbline 371
;       
;  REFRESH_AK4396();
	xcall _REFRESH_AK4396
	xjmp L72
L71:
	.dbline 373
; 	
;  while(1){
	.dbline 377
;    	 	
; 		// These are routines that deal with the CS8416
; 		
; 		WDR();
	wdr
	.dbline 379
; 		
; 		Astatus = CS8416_READ_LOCK_ALL();
	xcall _CS8416_READ_LOCK_ALL
	mov R10,R16
	sts _Astatus,R10
	.dbline 380
; 		Astatus = INVERT_DATA(Astatus);
	xcall _INVERT_DATA
	mov R10,R16
	sts _Astatus,R10
	.dbline 383
; 		
; 		//fs_flag = (PING & BIT1) >> 1;
; 		if ((ALTERA2 == 0xAA))
	lds R24,_ALTERA2
	cpi R24,170
	brne L74
X32:
	.dbline 384
; 		   fs_flag = (ALTERA1 & 0x03);
	lds R24,_ALTERA1
	andi R24,3
	sts _fs_flag,R24
L74:
	.dbline 385
; 		if (CS8416_READ_SAMPLE_RATE() == 0)
	xcall _CS8416_READ_SAMPLE_RATE
	mov R10,R16
	tst R16
	brne L76
X33:
	.dbline 386
; 		   fs_flag &= ~BIT2;
	lds R24,_fs_flag
	andi R24,251
	sts _fs_flag,R24
	xjmp L77
L76:
	.dbline 388
; 		else
; 		   fs_flag |= BIT2;
	lds R24,_fs_flag
	ori R24,4
	sts _fs_flag,R24
L77:
	.dbline 390
; 		   
; 		DEBOUNCE_fs();
	xcall _DEBOUNCE_fs
	.dbline 412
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
	.dbline 414
; 		
; 		PROCESS_EQ_PUSHBUTTONS();
	xcall _PROCESS_EQ_PUSHBUTTONS
	.dbline 415
; 		PROCESS_MODES();
	xcall _PROCESS_MODES
	.dbline 416
; 		READ_DIP_SWITCHES();
	xcall _READ_DIP_SWITCHES
	.dbline 417
; 		REFRESH_LEDS();
	xcall _REFRESH_LEDS
	.dbline 419
; 		
; 		WDR();
	wdr
	.dbline 422
; 		
; 		// Write data to ALTERA
; 		ALTERA_write();  	 // write data to altera
	xcall _ALTERA_write
	.dbline 425
; 		//ALTERA_read_write();
; 		
; 		WDR();
	wdr
	.dbline 427
; 				
; 		CAN_FUNCTIONS();
	xcall _CAN_FUNCTIONS
	.dbline 429
; 		
; 		if (save_settings){
	lds R2,_save_settings
	tst R2
	breq L78
X34:
	.dbline 429
	.dbline 430
; 	   	   save_settings = NO;
	clr R2
	sts _save_settings,R2
	.dbline 431
; 	   	   SAVE_INFORMATION_EEPROM();
	xcall _SAVE_INFORMATION_EEPROM
	.dbline 432
; 	   	   }
L78:
	.dbline 433
; 		}
L72:
	.dbline 373
	xjmp L71
X35:
	.dbline -2
L51:
	.dbline 0 ; func end
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\v100w.c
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
