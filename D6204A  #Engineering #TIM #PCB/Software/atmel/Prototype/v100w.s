	.module v100w.c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\v100w.c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\v100w.c
_eq1_active::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\v100w.c
	.dbsym e eq1_active _eq1_active c
_eq2_active::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\v100w.c
	.dbsym e eq2_active _eq2_active c
_eq_pushbuttons::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\v100w.c
	.dbsym e eq_pushbuttons _eq_pushbuttons c
_aes1_lock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\v100w.c
	.dbsym e aes1_lock _aes1_lock c
_aes2_lock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\v100w.c
	.dbsym e aes2_lock _aes2_lock c
_pb::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\v100w.c
	.dbsym e pb _pb c
_eq_refresh::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\v100w.c
	.dbsym e eq_refresh _eq_refresh c
_select1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\v100w.c
	.dbsym e select1 _select1 c
_select2::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\v100w.c
	.dbsym e select2 _select2 c
_pselect1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\v100w.c
	.dbsym e pselect1 _pselect1 c
_pselect2::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\v100w.c
	.dbsym e pselect2 _pselect2 c
_output_switch1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\v100w.c
	.dbsym e output_switch1 _output_switch1 c
_output_switch2::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\v100w.c
	.dbsym e output_switch2 _output_switch2 c
_slot_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\v100w.c
	.dbsym e slot_address _slot_address c
_pslot_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\v100w.c
	.dbsym e pslot_address _pslot_address c
_mod_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\v100w.c
	.dbsym e mod_address _mod_address c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\v100w.c
	.dbfunc e wait _wait fV
;           time -> R16,R17
	.even
_wait::
	.dbline -1
	.dbline 72
; //ICC-AVR V7 
; // Target : AT90CAN128 VIA ATMEGA128 WIZARD
; // Crystal: 8.0000Mhz
; // PRODUCT: OPEN GEAR (D6204A) ISSUE 1
; // DATE: OCTOBER 4, 2007
; // VERSION: PROTOTYPE
; 
; //#include <iom128v.h>
; #include <ioCAN128v.h>
; #include <macros.h>
; #include <eeprom.h>		//The EEPROM read and write functions
; #include "common.h"
; #include "D6204A.h"
; #include "OpenGear.h"
; #include "ADC.h"
; #include "CAN.h"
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
; unsigned char eq1_active = NO, eq2_active = NO;
; unsigned char eq_pushbuttons = 0;
; unsigned char aes1_lock = NO, aes2_lock = NO;
; 
; unsigned char pb_release, pb_counter;
; unsigned char pushbuttons, pb=NO, eq_refresh = NO;
; 
; unsigned char select1 = OUTPUT1, select2 = OUTPUT2;
; unsigned char pselect1 = OUTPUT1, pselect2 = OUTPUT2;
; unsigned char output_switch1 = OUTPUT1, output_switch2 = OUTPUT2;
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
; void wait(int time);
; unsigned char INVERT_DATA(unsigned char data);
; void REFRESH_LEDS(void);
; void DATA_INITIALIZATION(void);
; void PROCESS_AUDIO_INFORMATION(void);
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
	.dbline 73
; 	while(time){
	.dbline 74
; 		WDR();
	wdr
	.dbline 75
; 		time--;
	subi R16,1
	sbci R17,0
	.dbline 76
; 		}
L5:
	.dbline 73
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
	.dbline 82
; 			  
; }	 
; 
; /**************************************************/
; void port_init(void)
; {
	.dbline 83
;  PORTA = 0xFF;
	ldi R24,255
	out 0x2,R24
	.dbline 84
;  DDRA  = 0x00;
	clr R2
	out 0x1,R2
	.dbline 86
;  
;  PORTB = 0x00;
	out 0x5,R2
	.dbline 87
;  DDRB  = 0xFF;
	out 0x4,R24
	.dbline 89
;  
;  PORTC = 0xFF; //m103 output only
	out 0x8,R24
	.dbline 90
;  DDRC  = 0xFD;
	ldi R24,253
	out 0x7,R24
	.dbline 92
;  
;  PORTD = 0x0F;
	ldi R24,15
	out 0xb,R24
	.dbline 93
;  DDRD  = 0x90;
	ldi R24,144
	out 0xa,R24
	.dbline 95
;  
;  PORTE = 0xFF;
	ldi R24,255
	out 0xe,R24
	.dbline 96
;  DDRE  = 0xFB;
	ldi R24,251
	out 0xd,R24
	.dbline 98
;  
;  PORTF = 0xFF;
	ldi R24,255
	out 0x11,R24
	.dbline 99
;  DDRF  = 0x00;
	out 0x10,R2
	.dbline 101
;  
;  PORTG = 0xFF;
	out 0x14,R24
	.dbline 102
;  DDRG  = 0x00;
	out 0x13,R2
	.dbline -2
L7:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e watchdog_init _watchdog_init fV
	.even
_watchdog_init::
	.dbline -1
	.dbline 108
; }
; /***********************************************************/
; //Watchdog initialize
; // prescale: 16K 
; void watchdog_init(void)
; {
	.dbline 109
;  WDR(); //this prevents a timout on enabling
	wdr
	.dbline 110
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
	.dbline 115
; }
; /************************************************************/
; //call this routine to initialize all peripherals
; void initialization(void)
; {
	.dbline 117
;  //stop errant interrupts until set up
;  CLI(); //disable all interrupts
	cli
	.dbline 119
;  //XDIV  = 0x00; //xtal divider
;  XMCRA = 0x00; //external memory
	clr R2
	sts 116,R2
	.dbline 120
;  port_init();
	xcall _port_init
	.dbline 121
;  watchdog_init();
	xcall _watchdog_init
	.dbline 122
;  adc_init();
	xcall _adc_init
	.dbline 124
; 
;  MCUCR = 0x00;
	clr R2
	out 0x35,R2
	.dbline 125
;  EICRA = 0x00; //extended ext ints
	sts 105,R2
	.dbline 126
;  EICRB = 0x00; //extended ext ints
	sts 106,R2
	.dbline 127
;  EIMSK = 0x00;
	out 0x1d,R2
	.dbline 131
; 
; // TIMSK = 0x00; //timer interrupt sources
; // ETIMSK = 0x00; //extended timer interrupt sources
;  TIMSK0 = 0x00;  //the TIMSK and ETIMSK in M128 equivalents
	sts 110,R2
	.dbline 132
;  TIMSK1 = 0x00;
	sts 111,R2
	.dbline 133
;  TIMSK2 = 0x00;
	sts 112,R2
	.dbline 134
;  TIMSK3 = 0x00;
	sts 113,R2
	.dbline 136
;   
;  SEI(); //re-enable interrupts
	sei
	.dbline 139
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
	.dbline 144
; 
; }
; /******************************************************/
; void DATA_INITIALIZATION(void)
; {
	.dbline 148
; // CS8416_RS1_LOW;		  // take CS8416-1 into of reset
; // CS8416_RS2_LOW;		  // take CS8416-2 into of reset
; 
;  LOCK_LED_ON;
	sbi 0xe,0
	.dbline 149
;  NO_LOCK_LED_OFF;
	cbi 0xe,1
	.dbline 150
;  EQ_LED_OFF;
	cbi 0xe,3
	.dbline 151
;  COM_ACTIVITY_LED_OFF;
	cbi 0xe,4
	.dbline 152
;  COM_ERROR_LED_OFF;
	cbi 0xe,5
	.dbline -2
L10:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e MODE_SELECTOR _MODE_SELECTOR fV
	.even
_MODE_SELECTOR::
	.dbline -1
	.dbline 158
; }
; /********************************************************/
; void MODE_SELECTOR(void)
; //Because Dashboard can override these settings only acknowledge
; //a state change in jumpers.
; {
	.dbline 160
;  
;  if ((OUT1_SWITCH1) == 0){
	sbic 0x0,7
	rjmp L12
X1:
	.dbline 160
	.dbline 161
;  	if (output_switch1 != OUTPUT2){
	lds R24,_output_switch1
	cpi R24,1
	breq L13
X2:
	.dbline 161
	.dbline 162
; 	   select1 = OUTPUT2;
	ldi R24,1
	sts _select1,R24
	.dbline 163
; 	   output_switch1 = OUTPUT2;
	sts _output_switch1,R24
	.dbline 164
; 	   }
	.dbline 165
; 	}
	xjmp L13
L12:
	.dbline 166
;  else{
	.dbline 167
;  	if (output_switch1 != OUTPUT1){
	lds R2,_output_switch1
	tst R2
	breq L16
X3:
	.dbline 167
	.dbline 168
; 	   select1 = OUTPUT1;
	clr R2
	sts _select1,R2
	.dbline 169
; 	   output_switch1 = OUTPUT1;
	sts _output_switch1,R2
	.dbline 170
; 	   }
L16:
	.dbline 171
; 	}
L13:
	.dbline -2
L11:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e REFRESH_LEDS _REFRESH_LEDS fV
	.even
_REFRESH_LEDS::
	.dbline -1
	.dbline 175
; }
; /********************************************************/
; void REFRESH_LEDS(void)
; {
	.dbline 176
;  if ((Astatus & BIT0) != 0){
	lds R2,_Astatus
	sbrs R2,0
	rjmp L19
X4:
	.dbline 176
	.dbline 177
;  	LOCK_LED_ON;
	sbi 0xe,0
	.dbline 178
; 	NO_LOCK_LED_OFF;
	cbi 0xe,1
	.dbline 179
; 	aes1_lock = YES;
	ldi R24,1
	sts _aes1_lock,R24
	.dbline 180
; 	}
	xjmp L20
L19:
	.dbline 181
;  else{
	.dbline 182
;  	  LOCK_LED_OFF;
	cbi 0xe,0
	.dbline 183
;    	  NO_LOCK_LED_ON;
	sbi 0xe,1
	.dbline 184
; 	  aes1_lock = NO;
	clr R2
	sts _aes1_lock,R2
	.dbline 185
; 	  }
L20:
	.dbline 187
;    
;  if (eq1_active == YES)
	lds R24,_eq1_active
	cpi R24,1
	brne L21
X5:
	.dbline 188
;   	EQ_LED_ON;
	sbi 0xe,3
	xjmp L22
L21:
	.dbline 190
;  else
;   	 EQ_LED_OFF;
	cbi 0xe,3
L22:
	.dbline -2
L18:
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
	.dbline 206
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
	.dbline 209
;  unsigned char i;
;  
;  i = data ^ 0xFF;				   //invert data
	ldi R24,255
	ldi R25,0
	mov R10,R16
	clr R11
	eor R10,R24
	eor R11,R25
	.dbline 211
; 
;  return i;
	mov R16,R10
	.dbline -2
L23:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r i 10 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e main _main fV
	.even
_main::
	.dbline -1
	.dbline 219
; }  
; /*****************************************************/
; 
; /****************************************************/
; // MAIN
; /****************************************************/
; void main()
; {
	.dbline 220
;  initialization();
	xcall _initialization
	.dbline 221
;  DATA_INITIALIZATION();
	xcall _DATA_INITIALIZATION
	.dbline 223
;  
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 225
;  
;  ALTERA_RESET(1000);
	ldi R16,1000
	ldi R17,3
	xcall _ALTERA_RESET
	.dbline 226
;  init_CS8416();
	xcall _init_CS8416
	.dbline 227
;  AK4396_RESET(1000);
	ldi R16,1000
	ldi R17,3
	xcall _AK4396_RESET
	.dbline 229
;  
;  WDR();
	wdr
	.dbline 232
;  
;  #ifdef DEBUG
;  WDR();
	wdr
	.dbline 233
;  SAVE_DATA(0x01, 0xAA);
	ldi R18,170
	ldi R16,1
	xcall _SAVE_DATA
	.dbline 234
;  WDR();
	wdr
	.dbline 235
;  SAVE_DATA(BOARD_ISSUE_ADDRESS, BOARD_ISSUE);
	ldi R18,1
	ldi R16,2
	xcall _SAVE_DATA
	.dbline 238
;  #endif
;  
;  if (READ_BOARD_ISSUE(BOARD_ISSUE_ADDRESS) == 0)
	ldi R16,2
	xcall _READ_BOARD_ISSUE
	tst R16
	brne L25
X6:
	.dbline 239
;  	board_revision = SPACE;
	ldi R24,32
	sts _board_revision,R24
	xjmp L28
L25:
	.dbline 241
;  else
;  	board_revision = 0x30 + READ_BOARD_ISSUE(BOARD_ISSUE_ADDRESS);
	ldi R16,2
	xcall _READ_BOARD_ISSUE
	mov R24,R16
	subi R24,208    ; addi 48
	sts _board_revision,R24
	xjmp L28
L27:
	.dbline 244
; 
;  
;  while (counter != 0){
	.dbline 245
;  	   WDR();
	wdr
	.dbline 246
; 	   AD_CONVERTER_SETUP();
	xcall _AD_CONVERTER_SETUP
	.dbline 247
; 	   slot_address = ADDRESS_TABLE(ad_result);
	lds R16,_ad_result
	lds R17,_ad_result+1
	xcall _ADDRESS_TABLE
	mov R10,R16
	sts _slot_address,R10
	.dbline 249
; 		
; 	   if (slot_address != pslot_address)
	lds R2,_pslot_address
	cp R16,R2
	breq L30
X7:
	.dbline 250
; 		   counter = COUNTER_CONSTANT;
	ldi R24,3
	sts _counter,R24
L30:
	.dbline 251
; 	   pslot_address = slot_address;
	lds R2,_slot_address
	sts _pslot_address,R2
	.dbline 252
; 	   }
L28:
	.dbline 244
	lds R2,_counter
	tst R2
	brne L27
X8:
	.dbline 255
; 	   
; 	   //slot_address = 20;
; 	   mod_address = moduleAddress(slot_address);
	lds R24,_slot_address
	subi R24,240    ; addi 16
	sts _mod_address,R24
	.dbline 256
; 	   CANinit();
	xcall _CANinit
	.dbline 257
;  	   DATA_SETUP();
	xcall _DATA_SETUP
	.dbline 259
; 
; 	   wait(1000);
	ldi R16,1000
	ldi R17,3
	xcall _wait
	.dbline 261
; 	      
;    	   REFRESH_AK4396();
	xcall _REFRESH_AK4396
	xjmp L33
L32:
	.dbline 263
; 		
;  while(1){
	.dbline 267
;    	 	
; 		// These are routines that deal with the CS8416
; 		
; 		WDR();
	wdr
	.dbline 269
; 		
; 		Astatus = CS8416_READ_LOCK_ALL();
	xcall _CS8416_READ_LOCK_ALL
	mov R10,R16
	sts _Astatus,R10
	.dbline 270
; 		Astatus = INVERT_DATA(Astatus);
	xcall _INVERT_DATA
	mov R10,R16
	sts _Astatus,R10
	.dbline 272
; 		
; 		WDR();
	wdr
	.dbline 279
; 	
; //		ALTERA_TRANSLATE_UART0();
; //		ALTERA_SORT();
; //		ALTERA_read_write();	 			   		 // read data from sharc via ALTERA
; //		ALTERA_read();
; 	
; 		WDR();
	wdr
	.dbline 284
; 	
; //		PROCESS_AUDIO_INFORMATION();
; //		PROCESS_AUDIO_FORMAT();
; 		
; 		WDR();
	wdr
	.dbline 286
; 		
; 		PROCESS_EQ_PUSHBUTTONS();
	xcall _PROCESS_EQ_PUSHBUTTONS
	.dbline 288
; //		MODE_SELECTOR();
; 		PROCESS_MODES();
	xcall _PROCESS_MODES
	.dbline 289
; 		REFRESH_LEDS();
	xcall _REFRESH_LEDS
	.dbline 291
; 		
; 		WDR();
	wdr
	.dbline 294
; 		
; 		// Write data to ALTERA
; 		ALTERA_write();  	 // write data to altera
	xcall _ALTERA_write
	.dbline 300
; 		// Read data from ALTERA
; 		//ALTERA_read();	 // read data from altera (6 bytes)
; 		
; //		REFRESH_AK4396();
; 		
; 		WDR();
	wdr
	.dbline 308
; 		
; 		//wait(500);
; 		
; 		#ifndef INTERRUPT
; 		CANRX();
; 		#endif
; 		
; 		CAN_FUNCTIONS();
	xcall _CAN_FUNCTIONS
	.dbline 310
; 			 
; 		}
L33:
	.dbline 263
	xjmp L32
X9:
	.dbline -2
L24:
	.dbline 0 ; func end
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\v100w.c
_pushbuttons::
	.blkb 1
	.dbsym e pushbuttons _pushbuttons c
_pb_counter::
	.blkb 1
	.dbsym e pb_counter _pb_counter c
_pb_release::
	.blkb 1
	.dbsym e pb_release _pb_release c
; }
; 
