	.module v100w.c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\v100w.c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\v100w.c
_eq1_active::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\v100w.c
	.dbsym e eq1_active _eq1_active c
_eq2_active::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\v100w.c
	.dbsym e eq2_active _eq2_active c
_eq_pushbuttons::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\v100w.c
	.dbsym e eq_pushbuttons _eq_pushbuttons c
_aes1_lock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\v100w.c
	.dbsym e aes1_lock _aes1_lock c
_aes2_lock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\v100w.c
	.dbsym e aes2_lock _aes2_lock c
_pb::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\v100w.c
	.dbsym e pb _pb c
_eq_refresh::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\v100w.c
	.dbsym e eq_refresh _eq_refresh c
_select1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\v100w.c
	.dbsym e select1 _select1 c
_select2::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\v100w.c
	.dbsym e select2 _select2 c
_pselect1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\v100w.c
	.dbsym e pselect1 _pselect1 c
_pselect2::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\v100w.c
	.dbsym e pselect2 _pselect2 c
_output_switch1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\v100w.c
	.dbsym e output_switch1 _output_switch1 c
_output_switch2::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\v100w.c
	.dbsym e output_switch2 _output_switch2 c
_calibration_mode::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\v100w.c
	.dbsym e calibration_mode _calibration_mode c
_slot_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\v100w.c
	.dbsym e slot_address _slot_address c
_pslot_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\v100w.c
	.dbsym e pslot_address _pslot_address c
_mod_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\v100w.c
	.dbsym e mod_address _mod_address c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\v100w.c
	.dbfunc e wait _wait fV
;           time -> R16,R17
	.even
_wait::
	.dbline -1
	.dbline 137
; //ICC-AVR V7 
; // Target : AT90CAN128 VIA ATMEGA128 WIZARD
; // Crystal: 8.0000Mhz
; // PRODUCT: OPEN GEAR (D6203A) ISSUE 1
; // DATE: APRIL 10, 2007
; // VERSION: PROTOTYPE
; 
; //#include <iom128v.h>
; #include <ioCAN128v.h>
; #include <macros.h>
; #include <eeprom.h>		//The EEPROM read and write functions
; #include "common.h"
; #include "D6203A.h"
; #include "OpenGear.h"
; #include "ADC.h"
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
; unsigned char calibration_mode = NO;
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
; 
; 
; /* CS8416 function declarations */
; 
; void CS8416_write_ALL(unsigned char address, unsigned char data);  //this routine writes data to the audio receiver
; void CS8416_write1(unsigned char address, unsigned char data);  //this routine writes data to the audio receiver
; void CS8416_write2(unsigned char address, unsigned char data);  //this routine writes data to the audio receiver
; void CS8416_write3(unsigned char address, unsigned char data);  //this routine writes data to the audio receiver
; void CS8416_write4(unsigned char address, unsigned char data);  //this routine writes data to the audio receiver
; void CS8416_write5(unsigned char address, unsigned char data);  //this routine writes data to the audio receiver
; unsigned char CS8416_read1(unsigned char address); // this routine reads data from the audio receiver
; unsigned char CS8416_read2(unsigned char address); // this routine reads data from the audio receiver
; unsigned char CS8416_read3(unsigned char address); // this routine reads data from the audio receiver
; unsigned char CS8416_read4(unsigned char address); // this routine reads data from the audio receiver
; unsigned char CS8416_read5(unsigned char address); // this routine reads data from the audio receiver
; void CS8416_write_data(unsigned char data_out);		  // this routine is within CS8416_write-does actual bit manipulation
; unsigned char CS8416_read_data(void);					  // this routine is within CS8416_read-does actual bit manipulation
; void RESET_CS8416(void);		  				  // this routine resets the CS8416 when it reacquires lock
; void RESET_CS8416_REF(void);
; unsigned char CS8416_READ_LOCK_ALL(void);			  // this routine processes all the CS8416 reads
; unsigned char CS8416_READ_AUDIO_ALL(void);			  // this routine processes all the CS8416 reads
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
; extern void DATA_SETUP(void);
; extern void CAN_TX_TIMER(void);
; 
; //from CAN.c
; 
; extern void CANinit(void);
; extern void CANRX(void);
; extern unsigned char parameter_change, parameter_refresh;
; extern unsigned char parameter_tx_complete;
; extern void CANTX_BUFFER_CHECK(void);
; extern void CAN_FUNCTIONS(void);
; 
; //from ADC.c
; 
; extern unsigned int ad_result;
; extern unsigned char ad_flag;
; extern unsigned int ad_counter;
; extern unsigned char counter;
; extern void AD_CONVERTER_RESULT(void);
; extern unsigned char ADDRESS_TABLE(unsigned int raw_data);
; extern void adc_init(void);
; extern void AD_CONVERTER_SETUP(void);
; 
; //from eeprom.c
; 
; extern void EEPROM_initialization(void);
; extern void SAVE_DATA(unsigned char address1, unsigned char data1);
; extern unsigned char READ_BOARD_ISSUE(unsigned char address);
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
	.dbline 138
; 	while(time){
	.dbline 139
; 		WDR();
	wdr
	.dbline 140
; 		time--;
	subi R16,1
	sbci R17,0
	.dbline 141
; 		}
L5:
	.dbline 138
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
	.dbline 147
; 			  
; }	 
; 
; /**************************************************/
; void port_init(void)
; {
	.dbline 148
;  PORTA = 0xFF;
	ldi R24,255
	out 0x2,R24
	.dbline 149
;  DDRA  = 0x00;
	clr R2
	out 0x1,R2
	.dbline 151
;  
;  PORTB = 0x00;
	out 0x5,R2
	.dbline 152
;  DDRB  = 0xEF;
	ldi R24,239
	out 0x4,R24
	.dbline 154
;  
;  PORTC = 0x00; //m103 output only
	out 0x8,R2
	.dbline 155
;  DDRC  = 0xF7;
	ldi R24,247
	out 0x7,R24
	.dbline 157
;  
;  PORTD = 0x7F;
	ldi R24,127
	out 0xb,R24
	.dbline 158
;  DDRD  = 0x80;
	ldi R24,128
	out 0xa,R24
	.dbline 160
;  
;  PORTE = 0xFF;
	ldi R24,255
	out 0xe,R24
	.dbline 161
;  DDRE  = 0xBB;
	ldi R24,187
	out 0xd,R24
	.dbline 163
;  
;  PORTF = 0xFF;
	ldi R24,255
	out 0x11,R24
	.dbline 164
;  DDRF  = 0x00;
	out 0x10,R2
	.dbline 166
;  
;  PORTG = 0xFF;
	out 0x14,R24
	.dbline 167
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
	.dbline 173
; }
; /***********************************************************/
; //Watchdog initialize
; // prescale: 16K 
; void watchdog_init(void)
; {
	.dbline 174
;  WDR(); //this prevents a timout on enabling
	wdr
	.dbline 175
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
	.dbline 180
; }
; /************************************************************/
; //call this routine to initialize all peripherals
; void initialization(void)
; {
	.dbline 182
;  //stop errant interrupts until set up
;  CLI(); //disable all interrupts
	cli
	.dbline 185
; 
; // XDIV  = 0x00; //xtal divider
;  CLKPR = 0x00;  // the XDIV in M128 equivalent
	clr R2
	sts 97,R2
	.dbline 187
;   
;  XMCRA = 0x00; //external memory
	sts 116,R2
	.dbline 188
;  port_init();
	xcall _port_init
	.dbline 189
;  watchdog_init();
	xcall _watchdog_init
	.dbline 190
;  adc_init();
	xcall _adc_init
	.dbline 192
;  
;  MCUCR = 0x00;
	clr R2
	out 0x35,R2
	.dbline 193
;  EICRA = 0x00; //extended ext ints
	sts 105,R2
	.dbline 194
;  EICRB = 0x00; //extended ext ints
	sts 106,R2
	.dbline 195
;  EIMSK = 0x00;
	out 0x1d,R2
	.dbline 199
; 
; // TIMSK = 0x00; //timer interrupt sources
; // ETIMSK = 0x00; //extended timer interrupt sources
;  TIMSK0 = 0x00;  //the TIMSK and ETIMSK in M128 equivalents
	sts 110,R2
	.dbline 200
;  TIMSK1 = 0x00;
	sts 111,R2
	.dbline 201
;  TIMSK2 = 0x00;
	sts 112,R2
	.dbline 202
;  TIMSK3 = 0x00;
	sts 113,R2
	.dbline 204
;   
;  SEI(); //re-enable interrupts
	sei
	.dbline 207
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
	.dbline 212
; 
; }
; /******************************************************/
; void DATA_INITIALIZATION(void)
; {
	.dbline 213
;  INTERNAL_LED_ON;
	sbi 0xe,5
	.dbline 214
;  EXTERNAL_LED_OFF;
	cbi 0xe,4
	.dbline 215
;  CAL_LED_OFF;
	cbi 0xe,6
	.dbline 216
;  REF1_LED_OFF;
	cbi 0xe,2
	.dbline 217
;  REF2_LED_OFF;
	cbi 0xe,3
	.dbline 218
;  COM_ACTIVITY_LED_OFF;
	cbi 0xe,7
	.dbline 219
;  COM_ERROR_LED_OFF;
	cbi 0x5,0
	.dbline -2
L10:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e MODE_SELECTOR _MODE_SELECTOR fV
	.even
_MODE_SELECTOR::
	.dbline -1
	.dbline 225
; }
; /********************************************************/
; void MODE_SELECTOR(void)
; //Because Dashboard can override these settings only acknowledge
; //a state change in jumpers.
; {
	.dbline 227
;  
;  if ((OUT1_SWITCH1) == 0){
	sbic 0x0,7
	rjmp L12
X1:
	.dbline 227
	.dbline 228
;  	if (output_switch1 != OUTPUT2){
	lds R24,_output_switch1
	cpi R24,1
	breq L13
X2:
	.dbline 228
	.dbline 229
; 	   select1 = OUTPUT2;
	ldi R24,1
	sts _select1,R24
	.dbline 230
; 	   output_switch1 = OUTPUT2;
	sts _output_switch1,R24
	.dbline 231
; 	   }
	.dbline 232
; 	}
	xjmp L13
L12:
	.dbline 233
;  else{
	.dbline 234
;  	if (output_switch1 != OUTPUT1){
	lds R2,_output_switch1
	tst R2
	breq L16
X3:
	.dbline 234
	.dbline 235
; 	   select1 = OUTPUT1;
	clr R2
	sts _select1,R2
	.dbline 236
; 	   output_switch1 = OUTPUT1;
	sts _output_switch1,R2
	.dbline 237
; 	   }
L16:
	.dbline 238
; 	}
L13:
	.dbline 240
; 	 
;  if ((OUT2_SWITCH1) == 0){
	sbic 0x0,6
	rjmp L18
X4:
	.dbline 240
	.dbline 241
;  	if (output_switch2 != OUTPUT2){
	lds R24,_output_switch2
	cpi R24,1
	breq L19
X5:
	.dbline 241
	.dbline 242
; 	   select2 = OUTPUT2;
	ldi R24,1
	sts _select2,R24
	.dbline 243
; 	   output_switch2 = OUTPUT2;
	sts _output_switch2,R24
	.dbline 244
; 	   }
	.dbline 245
; 	}
	xjmp L19
L18:
	.dbline 246
;  else{
	.dbline 247
;  	 if (output_switch2 != OUTPUT2){
	lds R24,_output_switch2
	cpi R24,1
	breq L22
X6:
	.dbline 247
	.dbline 248
; 	   select2 = OUTPUT2;
	ldi R24,1
	sts _select2,R24
	.dbline 249
; 	   output_switch2 = OUTPUT2;
	sts _output_switch2,R24
	.dbline 250
; 	   }
L22:
	.dbline 251
; 	}
L19:
	.dbline -2
L11:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e REFRESH_LEDS _REFRESH_LEDS fV
	.even
_REFRESH_LEDS::
	.dbline -1
	.dbline 257
; 		
; }
; 
; /********************************************************/
; void REFRESH_LEDS(void)
; {
	.dbline 258
;  if (select1 == INTERNAL_REF){
	lds R2,_select1
	tst R2
	brne L25
X7:
	.dbline 258
	.dbline 259
;  	REF1_LED_OFF;
	cbi 0xe,2
	.dbline 260
; 	REF2_LED_OFF;
	cbi 0xe,3
	.dbline 261
; 	INTERNAL_LED_ON;
	sbi 0xe,5
	.dbline 262
; 	EXTERNAL_LED_OFF;
	cbi 0xe,4
	.dbline 263
; 	aes1_lock = INTERNAL_REF;
	clr R2
	sts _aes1_lock,R2
	.dbline 264
; 	}
	xjmp L26
L25:
	.dbline 265
;  else if (select1 == EXTERNAL_REF){
	lds R24,_select1
	cpi R24,1
	brne L27
X8:
	.dbline 265
	.dbline 266
;  	REF1_LED_OFF;
	cbi 0xe,2
	.dbline 267
; 	REF2_LED_OFF;
	cbi 0xe,3
	.dbline 268
; 	EXTERNAL_LED_ON;
	sbi 0xe,4
	.dbline 269
; 	aes1_lock = EXTERNAL_REF;
	ldi R24,1
	sts _aes1_lock,R24
	.dbline 270
; 	INTERNAL_LED_OFF;
	cbi 0xe,5
	.dbline 280
; 	
; /*	if ((Astatus & BIT0) != NO_LOCK){
; 	   aes1_lock = EXTERNAL_REF;
; 	   INTERNAL_LED_OFF;
; 	   }
; 	else{
; 	   aes1_lock = INTERNAL_REF;
; 	   INTERNAL_LED_ON;
; 	   }*/
; 	}
	xjmp L28
L27:
	.dbline 281
;  else if (select1 == REFERENCE_1){
	lds R24,_select1
	cpi R24,2
	brne L29
X9:
	.dbline 281
	.dbline 282
;  	REF1_LED_ON;
	sbi 0xe,2
	.dbline 283
; 	REF2_LED_OFF;
	cbi 0xe,3
	.dbline 284
; 	EXTERNAL_LED_OFF;
	cbi 0xe,4
	.dbline 285
; 	if ((Astatus & BIT0) != NO_LOCK){
	lds R2,_Astatus
	sbrs R2,0
	rjmp L31
X10:
	.dbline 285
	.dbline 286
; 	   aes1_lock = REFERENCE_1;
	ldi R24,2
	sts _aes1_lock,R24
	.dbline 287
; 	   INTERNAL_LED_OFF;
	cbi 0xe,5
	.dbline 288
; 	   }
	xjmp L30
L31:
	.dbline 289
; 	else{
	.dbline 290
; 	   aes1_lock = INTERNAL_REF;
	clr R2
	sts _aes1_lock,R2
	.dbline 291
; 	   INTERNAL_LED_ON;
	sbi 0xe,5
	.dbline 292
; 	   }
	.dbline 293
; 	}
	xjmp L30
L29:
	.dbline 294
;  else if (select1 == REFERENCE_2){
	lds R24,_select1
	cpi R24,3
	brne L33
X11:
	.dbline 294
	.dbline 295
;  	REF1_LED_OFF;
	cbi 0xe,2
	.dbline 296
; 	REF2_LED_ON;
	sbi 0xe,3
	.dbline 297
; 	EXTERNAL_LED_OFF;
	cbi 0xe,4
	.dbline 298
; 	if ((Astatus & BIT0) != NO_LOCK){
	lds R2,_Astatus
	sbrs R2,0
	rjmp L35
X12:
	.dbline 298
	.dbline 299
; 	   aes1_lock = REFERENCE_2;
	ldi R24,3
	sts _aes1_lock,R24
	.dbline 300
; 	   INTERNAL_LED_OFF;
	cbi 0xe,5
	.dbline 301
; 	   }
	xjmp L36
L35:
	.dbline 302
; 	else{
	.dbline 303
; 	   aes1_lock = INTERNAL_REF;
	clr R2
	sts _aes1_lock,R2
	.dbline 304
; 	   INTERNAL_LED_ON;
	sbi 0xe,5
	.dbline 305
; 	   }
L36:
	.dbline 306
; 	}
L33:
L30:
L28:
L26:
	.dbline 308
; 
;  if (calibration_mode != NO)
	lds R2,_calibration_mode
	tst R2
	breq L37
X13:
	.dbline 309
;  	CAL_LED_ON;
	sbi 0xe,6
	xjmp L38
L37:
	.dbline 311
;  else
;  	CAL_LED_OFF;
	cbi 0xe,6
L38:
	.dbline -2
L24:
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
	.dbline 368
; 		   
; /* 	if (select1 == OUTPUT1){
; 	   if ((Astatus & BIT0) == NO_LOCK){
; 	   	  LOCK1_LED_OFF;
; 	   	  NO_LOCK1_LED_ON;
; 		  aes1_lock = NO;
; 		  }
; 	   else{
; 	   	  LOCK1_LED_ON;
; 	   	  NO_LOCK1_LED_OFF;
; 		  aes1_lock = YES;
; 		  }
; 	   
; 	   if (eq1_active == YES)
; 		  EQ1_LED_ON;
; 	   else
; 		  EQ1_LED_OFF;
; 	   }
; 	else{
; 	   LOCK1_LED_OFF;
; 	   NO_LOCK1_LED_OFF;
; 	   EQ1_LED_OFF;
; 	   eq1_active = NO;
; 	   aes1_lock = NO;
; 	   }
; 	   
; 	if (select2 == OUTPUT2){
; 	   if ((Astatus & BIT1) == NO_LOCK){
; 	   	  LOCK2_LED_OFF;
; 	   	  NO_LOCK2_LED_ON;
; 		  aes2_lock = NO;
; 		  }
; 	   else{
; 	   	  LOCK2_LED_ON;
; 	   	  NO_LOCK2_LED_OFF;
; 		  aes2_lock = YES;
; 		  }
; 
;    	   if (eq2_active == YES)
; 	  	  EQ2_LED_ON;
;    	   else
; 	  	  EQ2_LED_OFF;
; 	   }
; 	else{
; 	   LOCK2_LED_OFF;
; 	   NO_LOCK2_LED_OFF;
; 	   EQ2_LED_OFF;
; 	   eq2_active = NO;
; 	   aes2_lock = NO;
; 	   }*/
; 	
; }
; /*****************************************************/
; // USEFUL SUBROUTINES
; /*****************************************************/
; unsigned char INVERT_DATA(unsigned char data)
; {
	.dbline 371
;  unsigned char i;
;  
;  i = data ^ 0xFF;				   //invert data
	ldi R24,255
	ldi R25,0
	mov R10,R16
	clr R11
	eor R10,R24
	eor R11,R25
	.dbline 373
; 
;  return i;
	mov R16,R10
	.dbline -2
L39:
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
	.dbline 381
; }  
; /*****************************************************/
; 
; /****************************************************/
; // MAIN
; /****************************************************/
; void main()
; {
	.dbline 382
;  initialization();
	xcall _initialization
	.dbline 383
;  DATA_INITIALIZATION();
	xcall _DATA_INITIALIZATION
	.dbline 385
;  
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 387
;  
;  ALTERA_RESET(1000);
	ldi R16,1000
	ldi R17,3
	xcall _ALTERA_RESET
	.dbline 388
;  init_CS8416();
	xcall _init_CS8416
	.dbline 390
;  
;  ALTERA_translate();  	 // write data to altera
	xcall _ALTERA_translate
	.dbline 392
; 	
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 393
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 394
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 395
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 396
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 397
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 398
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 399
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 401
;      
;  WDR();
	wdr
	.dbline 404
;  
;  #ifdef DEBUG
;  WDR();
	wdr
	.dbline 405
;  SAVE_DATA(0x01, 0xAA);
	ldi R18,170
	ldi R16,1
	xcall _SAVE_DATA
	.dbline 406
;  WDR();
	wdr
	.dbline 407
;  SAVE_DATA(BOARD_ISSUE_ADDRESS, BOARD_ISSUE);
	ldi R18,1
	ldi R16,2
	xcall _SAVE_DATA
	.dbline 410
;  #endif
;  
;  if (READ_BOARD_ISSUE(BOARD_ISSUE_ADDRESS) == 0)
	ldi R16,2
	xcall _READ_BOARD_ISSUE
	tst R16
	brne L41
X14:
	.dbline 411
;  	board_revision = SPACE;
	ldi R24,32
	sts _board_revision,R24
	xjmp L44
L41:
	.dbline 413
;  else
;  	board_revision = 0x30 + READ_BOARD_ISSUE(BOARD_ISSUE_ADDRESS);
	ldi R16,2
	xcall _READ_BOARD_ISSUE
	mov R24,R16
	subi R24,208    ; addi 48
	sts _board_revision,R24
	xjmp L44
L43:
	.dbline 416
; 
;  
;  while (counter != 0){
	.dbline 417
;  	   WDR();
	wdr
	.dbline 418
; 	   AD_CONVERTER_SETUP();
	xcall _AD_CONVERTER_SETUP
	.dbline 419
; 	   slot_address = ADDRESS_TABLE(ad_result);
	lds R16,_ad_result
	lds R17,_ad_result+1
	xcall _ADDRESS_TABLE
	mov R10,R16
	sts _slot_address,R10
	.dbline 421
; 		
; 	   if (slot_address != pslot_address)
	lds R2,_pslot_address
	cp R16,R2
	breq L46
X15:
	.dbline 422
; 		   counter = COUNTER_CONSTANT;
	ldi R24,3
	sts _counter,R24
L46:
	.dbline 423
; 	   pslot_address = slot_address;
	lds R2,_slot_address
	sts _pslot_address,R2
	.dbline 424
; 	   }
L44:
	.dbline 416
	lds R2,_counter
	tst R2
	brne L43
X16:
	.dbline 427
; 	   
; 	   //slot_address = 20;
; 	   mod_address = moduleAddress(slot_address);
	lds R24,_slot_address
	subi R24,240    ; addi 16
	sts _mod_address,R24
	.dbline 428
; 	   CANinit();
	xcall _CANinit
	.dbline 429
;  	   DATA_SETUP();
	xcall _DATA_SETUP
	.dbline 431
;    	   
; 	   ALTERA_translate();  	 // write data to altera
	xcall _ALTERA_translate
	.dbline 433
; 	   
; 	   wait(500);
	ldi R16,500
	ldi R17,1
	xcall _wait
	xjmp L49
L48:
	.dbline 435
; 	   	   
;  while(1){
	.dbline 439
;    	 	
; 		// These are routines that deal with the CS8416
; 		
; 		WDR();
	wdr
	.dbline 441
; 		
; 		Astatus = CS8416_READ_LOCK_ALL();
	xcall _CS8416_READ_LOCK_ALL
	mov R10,R16
	sts _Astatus,R10
	.dbline 442
; 		Astatus = INVERT_DATA(Astatus);
	xcall _INVERT_DATA
	mov R10,R16
	sts _Astatus,R10
	.dbline 446
; 		
; 		// These board specific routines
; 		
; 		WDR();
	wdr
	.dbline 452
; 		
; //		PROCESS_EQ_PUSHBUTTONS();
; //		MODE_SELECTOR();
; //		PROCESS_MODES();
; 		
; 		WDR();
	wdr
	.dbline 454
; 		
; 		ALTERA_translate();  	 // read/write data to altera
	xcall _ALTERA_translate
	.dbline 456
; 		
; 		WDR();
	wdr
	.dbline 458
; 		
; 		REFRESH_LEDS();
	xcall _REFRESH_LEDS
	.dbline 466
; 		
; 		//wait(500);
; 		
; 		#ifndef INTERRUPT
; 		CANRX();
; 		#endif
; 		
; 		CAN_FUNCTIONS();
	xcall _CAN_FUNCTIONS
	.dbline 468
; 			 
; 		}
L49:
	.dbline 435
	xjmp L48
X17:
	.dbline -2
L40:
	.dbline 0 ; func end
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\v100w.c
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
