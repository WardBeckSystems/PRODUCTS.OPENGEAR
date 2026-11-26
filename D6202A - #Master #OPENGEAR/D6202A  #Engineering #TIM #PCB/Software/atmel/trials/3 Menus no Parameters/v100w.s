	.module v100w.c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\v100w.c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\v100w.c
_lock_status::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\v100w.c
	.dbsym e lock_status _lock_status c
_lock_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\v100w.c
	.dbsym e lock_counter _lock_counter i
_eq1_active::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\v100w.c
	.dbsym e eq1_active _eq1_active c
_eq2_active::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\v100w.c
	.dbsym e eq2_active _eq2_active c
_eq_pushbuttons::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\v100w.c
	.dbsym e eq_pushbuttons _eq_pushbuttons c
_pb::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\v100w.c
	.dbsym e pb _pb c
_eq_refresh::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\v100w.c
	.dbsym e eq_refresh _eq_refresh c
_select1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\v100w.c
	.dbsym e select1 _select1 c
_select2::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\v100w.c
	.dbsym e select2 _select2 c
_ad_result::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\v100w.c
	.dbsym e ad_result _ad_result i
_slot_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\v100w.c
	.dbsym e slot_address _slot_address c
_pslot_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\v100w.c
	.dbsym e pslot_address _pslot_address c
_ad_flag::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\v100w.c
	.dbsym e ad_flag _ad_flag c
_ad_counter::
	.blkb 2
	.area idata
	.word 1000
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\v100w.c
	.dbsym e ad_counter _ad_counter i
_counter::
	.blkb 1
	.area idata
	.byte 3
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\v100w.c
	.dbsym e counter _counter c
_mod_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\v100w.c
	.dbsym e mod_address _mod_address c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\v100w.c
	.dbfunc e wait _wait fV
;           time -> R16,R17
	.even
_wait::
	.dbline -1
	.dbline 121
; //ICC-AVR V7 
; // Target : AT90CAN128 VIA ATMEGA128 WIZARD
; // Crystal: 8.0000Mhz
; // PRODUCT: OPEN GEAR (D6201A) ISSUE 2
; // DATE: NOVEMBER 8, 2006
; // VERSION: PROTOTYPE
; 
; //#include <iom128v.h>
; #include <ioCAN128v.h>
; #include <macros.h>
; #include "common.h"
; #include "D6201A.h"
; #include "OpenGear.h"
; 
; // CONSTANTS
; 
; #define BIT_COUNTER  	8
; //#define LOCK_COUNTER 	200
; #define LOCK_COUNTER 	25
; 
; #define MODE1				 1  // OUT1 = IN1, OUT2 = IN1
; #define MODE2				 2	// OUT1 = IN2, OUT2 = IN2
; #define MODE3				 3	// OUT1 = IN1, OUT2 = IN2
; #define MODE4				 4	// OUT1 = REF1, OUT2 = REF1
; #define MODE5				 5	// OUT1 = REF2, OUT2 = REF2
; #define MODE6				 6	// INVALID ERROR
; 
; #define WAIT					   0
; #define READ					   1
; #define RESET					   2
; #define AD_CONVERTER_CONSTANT	   1000
; #define COUNTER_CONSTANT		   3
; 
; // DECLARATIONS
; 
; unsigned char Astatus, lock_status = 0;
; unsigned int lock_counter = 0;
; //unsigned char mode = MODE3;
; unsigned char eq1_active = NO, eq2_active = NO;
; unsigned char eq_pushbuttons = 0;
; 
; unsigned char pb_release, pb_counter;
; unsigned char pushbuttons, pb=NO, eq_refresh = NO;
; 
; unsigned char select1 = OUTPUT1, select2 = OUTPUT2;
; 
; unsigned int ad_result = 0;
; unsigned char slot_address = 0, pslot_address = 0;
; unsigned char ad_flag = READ;
; unsigned int ad_counter = AD_CONVERTER_CONSTANT;
; unsigned char counter = COUNTER_CONSTANT;
; 
; unsigned char mod_address = 0;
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
; void adc_init(void);
; 
; /* AD CONVERTER */
; 
; void AD_CONVERTER_RESULT(void);
; unsigned char ADDRESS_TABLE(unsigned int raw_data);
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
; //from CAN.c
; 
; extern void CANinit(void);
; extern void CANRX(void);
; extern void CAN_TX_TIMER(void);
; 
; /**************************************************/
; //  SUBROUTINES
; /**************************************************/
; /****************************************************************/
; /*	This section for initialization and useful subroutines  	*/
; /****************************************************************/
; void wait(int time)
; {
	xjmp L3
L2:
	.dbline 122
; 	while(time){
	.dbline 123
; 		WDR();
	wdr
	.dbline 124
; 		time--;
	subi R16,1
	sbci R17,0
	.dbline 125
; 		}
L3:
	.dbline 122
	cpi R16,0
	cpc R16,R17
	brne L2
X0:
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbsym r time 16 I
	.dbend
	.dbfunc e adc_init _adc_init fV
	.even
_adc_init::
	.dbline -1
	.dbline 132
; 			  
; }	 
; /**************************************************************/
; //ADC initialize
; // Conversion time: 104uS
; void adc_init(void)
; {
	.dbline 133
;  ADCSRA = 0x00; //disable adc
	clr R2
	sts 122,R2
	.dbline 134
;  ADMUX = 0x00; //select adc input 0
	sts 124,R2
	.dbline 135
;  ACSR  = 0x80;
	ldi R24,128
	out 0x30,R24
	.dbline 136
;  ADCSRA = 0xC6;
	ldi R24,198
	sts 122,R24
	.dbline -2
L5:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e port_init _port_init fV
	.even
_port_init::
	.dbline -1
	.dbline 150
; }
; /*//ADC initialize
; // Conversion time: 52uS
; void adc_init(void)
; {
;  ADCSRA = 0x00; //disable adc
;  ADMUX = 0x00; //select adc input 0
;  ACSR  = 0x80;
;  ADCSRA = 0xE5;
; }*/
; 
; /**************************************************/
; void port_init(void)
; {
	.dbline 151
;  PORTA = 0xFF;
	ldi R24,255
	out 0x2,R24
	.dbline 152
;  DDRA  = 0x00;
	clr R2
	out 0x1,R2
	.dbline 154
;  
;  PORTB = 0xFF;
	out 0x5,R24
	.dbline 155
;  DDRB  = 0xFF;
	out 0x4,R24
	.dbline 157
;  
;  PORTC = 0xFF; //m103 output only
	out 0x8,R24
	.dbline 158
;  DDRC  = 0xFD;
	ldi R24,253
	out 0x7,R24
	.dbline 160
;  
;  PORTD = 0x7F;
	ldi R24,127
	out 0xb,R24
	.dbline 161
;  DDRD  = 0x80;
	ldi R24,128
	out 0xa,R24
	.dbline 163
;  
;  PORTE = 0xFF;
	ldi R24,255
	out 0xe,R24
	.dbline 164
;  DDRE  = 0xBB;
	ldi R24,187
	out 0xd,R24
	.dbline 166
;  
;  PORTF = 0xFF;
	ldi R24,255
	out 0x11,R24
	.dbline 167
;  DDRF  = 0x00;
	out 0x10,R2
	.dbline 169
;  
;  PORTG = 0xFF;
	out 0x14,R24
	.dbline 170
;  DDRG  = 0x00;
	out 0x13,R2
	.dbline -2
L6:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e watchdog_init _watchdog_init fV
	.even
_watchdog_init::
	.dbline -1
	.dbline 176
; }
; /***********************************************************/
; //Watchdog initialize
; // prescale: 16K 
; void watchdog_init(void)
; {
	.dbline 177
;  WDR(); //this prevents a timout on enabling
	wdr
	.dbline 178
;  WDTCR = 0x08; //WATCHDOG ENABLED - dont forget to issue WDRs
	ldi R24,8
	sts 96,R24
	.dbline -2
L7:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e initialization _initialization fV
	.even
_initialization::
	.dbline -1
	.dbline 183
; }
; /************************************************************/
; //call this routine to initialize all peripherals
; void initialization(void)
; {
	.dbline 185
;  //stop errant interrupts until set up
;  CLI(); //disable all interrupts
	cli
	.dbline 188
; 
; // XDIV  = 0x00; //xtal divider
;  CLKPR = 0x00;  // the XDIV in M128 equivalent
	clr R2
	sts 97,R2
	.dbline 190
;   
;  XMCRA = 0x00; //external memory
	sts 116,R2
	.dbline 191
;  port_init();
	xcall _port_init
	.dbline 192
;  watchdog_init();
	xcall _watchdog_init
	.dbline 193
;  adc_init();
	xcall _adc_init
	.dbline 195
;  
;  MCUCR = 0x00;
	clr R2
	out 0x35,R2
	.dbline 196
;  EICRA = 0x00; //extended ext ints
	sts 105,R2
	.dbline 197
;  EICRB = 0x00; //extended ext ints
	sts 106,R2
	.dbline 198
;  EIMSK = 0x00;
	out 0x1d,R2
	.dbline 202
; 
; // TIMSK = 0x00; //timer interrupt sources
; // ETIMSK = 0x00; //extended timer interrupt sources
;  TIMSK0 = 0x00;  //the TIMSK and ETIMSK in M128 equivalents
	sts 110,R2
	.dbline 203
;  TIMSK1 = 0x00;
	sts 111,R2
	.dbline 204
;  TIMSK2 = 0x00;
	sts 112,R2
	.dbline 205
;  TIMSK3 = 0x00;
	sts 113,R2
	.dbline 207
;   
;  SEI(); //re-enable interrupts
	sei
	.dbline -2
L8:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e init_CS8416 _init_CS8416 fV
	.even
_init_CS8416::
	.dbline -1
	.dbline 216
;  //all peripherals are now initialized
; }
; /****************************************************/
; //  CS8416 SUBROUTINES
; /****************************************************/
; /*****************************************************************/
; // call this routine to initialise the audio receiver
; void init_CS8416(void)
; {
	.dbline 217
;  CS8416_RS1_HIGH;		  // take CS8416 out of reset
	sbi 0x8,7
	.dbline 218
;  CS8416_RS2_HIGH;		  // take CS8416 out of reset
	sbi 0x8,5
	.dbline 220
; 
;  CS8416_write_ALL(0x00,0x00); // send to address 0
	clr R18
	clr R16
	xcall _CS8416_write_ALL
	.dbline 221
;  CS8416_write_ALL(0x01,0x04); // send to address 1
	ldi R18,4
	ldi R16,1
	xcall _CS8416_write_ALL
	.dbline 222
;  CS8416_write_ALL(0x02,0x0B); // send to address 2
	ldi R18,11
	ldi R16,2
	xcall _CS8416_write_ALL
	.dbline 223
;  CS8416_write_ALL(0x03,0xBB); // send to address 3 - GPO2/1 AES PASS THROUGHS
	ldi R18,187
	ldi R16,3
	xcall _CS8416_write_ALL
	.dbline 224
;  CS8416_write_ALL(0x04,0x80); // send to address 4
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write_ALL
	.dbline 225
;  CS8416_write_ALL(0x05,0x85); // send to address 5 - I2S output
	ldi R18,133
	ldi R16,5
	xcall _CS8416_write_ALL
	.dbline 226
;  CS8416_write_ALL(0x06,0x10); // send to address 6
	ldi R18,16
	ldi R16,6
	xcall _CS8416_write_ALL
	.dbline -2
L9:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e CS8416_write_ALL _CS8416_write_ALL fV
;         header -> R20
;           data -> R10
;        address -> R12
	.even
_CS8416_write_ALL::
	xcall push_xgset303C
	mov R10,R18
	mov R12,R16
	.dbline -1
	.dbline 233
;  //CS8416_write_ALL(0x18,0xC0); // send to address 18
;  
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write_ALL(unsigned char address, unsigned char data)
; {
	.dbline 236
;  unsigned char header;
;  
;  CS8416_CS1_LOW;		  //CS LOW
	cbi 0x8,6
	.dbline 237
;  CS8416_CS2_LOW;		  //CS LOW
	cbi 0x8,4
	.dbline 239
;  
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 240
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 241
;  CS8416_write_data(address);
	mov R16,R12
	xcall _CS8416_write_data
	.dbline 242
;  CS8416_write_data(data);
	mov R16,R10
	xcall _CS8416_write_data
	.dbline 244
; 
;  CS8416_CS1_HIGH;			// CS HIGH
	sbi 0x8,6
	.dbline 245
;  CS8416_CS2_HIGH;			// CS HIGH
	sbi 0x8,4
	.dbline -2
L10:
	.dbline 0 ; func end
	xjmp pop_xgset303C
	.dbsym r header 20 c
	.dbsym r data 10 c
	.dbsym r address 12 c
	.dbend
	.dbfunc e CS8416_write1 _CS8416_write1 fV
;         header -> R20
;           data -> R10
;        address -> R12
	.even
_CS8416_write1::
	xcall push_xgset303C
	mov R10,R18
	mov R12,R16
	.dbline -1
	.dbline 250
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write1(unsigned char address, unsigned char data)
; {
	.dbline 253
;  unsigned char header;
;  
;  CS8416_CS1_LOW;		  //CS LOW
	cbi 0x8,6
	.dbline 254
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 255
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 256
;  CS8416_write_data(address);
	mov R16,R12
	xcall _CS8416_write_data
	.dbline 257
;  CS8416_write_data(data);
	mov R16,R10
	xcall _CS8416_write_data
	.dbline 258
;  CS8416_CS1_HIGH;			// CS HIGH
	sbi 0x8,6
	.dbline -2
L11:
	.dbline 0 ; func end
	xjmp pop_xgset303C
	.dbsym r header 20 c
	.dbsym r data 10 c
	.dbsym r address 12 c
	.dbend
	.dbfunc e CS8416_write2 _CS8416_write2 fV
;         header -> R20
;           data -> R10
;        address -> R12
	.even
_CS8416_write2::
	xcall push_xgset303C
	mov R10,R18
	mov R12,R16
	.dbline -1
	.dbline 263
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write2(unsigned char address, unsigned char data)
; {
	.dbline 266
;  unsigned char header;
;  
;  CS8416_CS2_LOW;		  //CS LOW
	cbi 0x8,4
	.dbline 267
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 268
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 269
;  CS8416_write_data(address);
	mov R16,R12
	xcall _CS8416_write_data
	.dbline 270
;  CS8416_write_data(data);
	mov R16,R10
	xcall _CS8416_write_data
	.dbline 271
;  CS8416_CS2_HIGH;		  //CS HIGH
	sbi 0x8,4
	.dbline -2
L12:
	.dbline 0 ; func end
	xjmp pop_xgset303C
	.dbsym r header 20 c
	.dbsym r data 10 c
	.dbsym r address 12 c
	.dbend
	.dbfunc e CS8416_write_data _CS8416_write_data fV
;              i -> R20
;       data_out -> R16
	.even
_CS8416_write_data::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 316
;  
; }
; /*****************************************************************
; // call this routine to write to the audio reciever
; void CS8416_write3(unsigned char address, unsigned char data)
; {
;  unsigned char header;
;  
;  CS8416_CS3_LOW;		  //CS LOW
;  header = 0x20;	 	  	// this 0010 000(0) for write
;  CS8416_write_data(header);	
;  CS8416_write_data(address);
;  CS8416_write_data(data);
;  CS8416_CS3_HIGH;		  //CS HIGH
; }
; /*****************************************************************
; // call this routine to write to the audio reciever
; void CS8416_write4(unsigned char address, unsigned char data)
; {
;  unsigned char header;
;  
;  CS8416_CS4_LOW;		  //CS LOW
;  header = 0x20;	 	  	// this 0010 000(0) for write
;  CS8416_write_data(header);	
;  CS8416_write_data(address);
;  CS8416_write_data(data);
;  CS8416_CS4_HIGH;		  //CS LOW
; }
; /*****************************************************************
; // call this routine to write to the audio reciever
; void CS8416_write5(unsigned char address, unsigned char data)
; {
;  unsigned char header;
;  
;  CS8416_CS5_LOW;		  //CS LOW
;  header = 0x20;	 	  	// this 0010 000(0) for write
;  CS8416_write_data(header);	
;  CS8416_write_data(address);
;  CS8416_write_data(data);
;  CS8416_CS5_HIGH;		  //CS HIGH
; }
; /*****************************************************************/
; // call this routine to write data  
; void CS8416_write_data(unsigned char data_out)
; {
	.dbline 319
;  unsigned char i;
;  
;  CS8416_CLK_LOW;		  // HAVE CLOCK LOW
	cbi 0x8,2
	.dbline 320
;  for (i=0;i<BIT_COUNTER;i++)
	clr R20
	xjmp L17
L14:
	.dbline 321
;  {
	.dbline 322
;   if ((data_out & 0x80) == 0) 
	sbrc R16,7
	rjmp L18
X1:
	.dbline 323
; 	 CS8416_DATA_LOW;		   // SEND 0 FOR DATA
	cbi 0x8,3
	xjmp L19
L18:
	.dbline 325
;   else
; 	 CS8416_DATA_HIGH;		   // SEND 1 FOR DATA
	sbi 0x8,3
L19:
	.dbline 327
;   
;   data_out = data_out << 1;	 // left shift 1 place
	lsl R16
	.dbline 329
; 
;   CS8416_CLK_HIGH;			// CLOCK HIGH
	sbi 0x8,2
	.dbline 330
;   CS8416_CLK_LOW;		    // CLOCK LOW
	cbi 0x8,2
	.dbline 331
;  }
L15:
	.dbline 320
	inc R20
L17:
	.dbline 320
	cpi R20,8
	brlo L14
X2:
	.dbline -2
L13:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r i 20 c
	.dbsym r data_out 16 c
	.dbend
	.dbfunc e CS8416_read1 _CS8416_read1 fc
;           data -> R10
;         header -> R20
;        address -> R10
	.even
_CS8416_read1::
	xcall push_xgset300C
	mov R10,R16
	.dbline -1
	.dbline 336
; }
; /******************************************************************/
;  // call this routine to read the audio reciever
; unsigned char CS8416_read1(unsigned char address)
; {
	.dbline 340
;  unsigned char header;
;  unsigned char data;
;  
;  CS8416_CS1_LOW;		  // CS LOW
	cbi 0x8,6
	.dbline 341
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 342
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 343
;  CS8416_write_data(address);
	mov R16,R10
	xcall _CS8416_write_data
	.dbline 344
;  CS8416_CS1_HIGH;		  // CS HIGH
	sbi 0x8,6
	.dbline 346
;  
;  CS8416_CS1_LOW;		// CS LOW
	cbi 0x8,6
	.dbline 347
;  header = 0x21;		 	// this 0010 000(1) for read
	ldi R20,33
	.dbline 348
;  CS8416_write_data(header);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 349
;  data = CS8416_read_data();
	xcall _CS8416_read_data
	mov R10,R16
	.dbline 350
;  CS8416_CS1_HIGH;		  // CS HIGH
	sbi 0x8,6
	.dbline 352
;  
;  return data;
	.dbline -2
L20:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r data 10 c
	.dbsym r header 20 c
	.dbsym r address 10 c
	.dbend
	.dbfunc e CS8416_read2 _CS8416_read2 fc
;           data -> R10
;         header -> R20
;        address -> R10
	.even
_CS8416_read2::
	xcall push_xgset300C
	mov R10,R16
	.dbline -1
	.dbline 357
; }
; /******************************************************************/
;  // call this routine to read the audio reciever
; unsigned char CS8416_read2(unsigned char address)
; {
	.dbline 361
;  unsigned char header;
;  unsigned char data;
;  
;  CS8416_CS2_LOW;		// CS LOW
	cbi 0x8,4
	.dbline 362
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 363
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 364
;  CS8416_write_data(address);
	mov R16,R10
	xcall _CS8416_write_data
	.dbline 365
;  CS8416_CS2_HIGH;		// CS HIGH
	sbi 0x8,4
	.dbline 367
;  
;  CS8416_CS2_LOW;		// CS LOW
	cbi 0x8,4
	.dbline 368
;  header = 0x21;		 	// this 0010 000(1) for read
	ldi R20,33
	.dbline 369
;  CS8416_write_data(header);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 370
;  data = CS8416_read_data();
	xcall _CS8416_read_data
	mov R10,R16
	.dbline 371
;  CS8416_CS2_HIGH;		// CS HIGH
	sbi 0x8,4
	.dbline 373
;   
;  return data;
	.dbline -2
L21:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r data 10 c
	.dbsym r header 20 c
	.dbsym r address 10 c
	.dbend
	.dbfunc e CS8416_read_data _CS8416_read_data fc
;              i -> R18
;        data_in -> R16
	.even
_CS8416_read_data::
	.dbline -1
	.dbline 441
; }
; /******************************************************************
;  // call this routine to read the audio reciever
; unsigned char CS8416_read3(unsigned char address)
; {
;  unsigned char header;
;  unsigned char data;
;  
;  PORTA &= ~0x40;	 	  // CS low 
;  header = 0x20;	 	  	// this 0010 000(0) for write
;  CS8416_write_data(header);	
;  CS8416_write_data(address);
;  PORTA |= 0x40;		 	// CS high
;  
;  PORTA &= ~0x40;	 	  // CS low 
;  header = 0x21;		 	// this 0010 000(1) for read
;  CS8416_write_data(header);
;  data = CS8416_read_data();
;  PORTA |= 0x40;		 	// CS high
;  
;  return data;
; }
; /******************************************************************
;  // call this routine to read the audio reciever
; unsigned char CS8416_read4(unsigned char address)
; {
;  unsigned char header;
;  unsigned char data;
;  
;  PORTA &= ~0x80;	 	  // CS low 
;  header = 0x20;	 	  	// this 0010 000(0) for write
;  CS8416_write_data(header);	
;  CS8416_write_data(address);
;  PORTA |= 0x80;		 	// CS high
;  
;  PORTA &= ~0x80;	 	  // CS low 
;  header = 0x21;		 	// this 0010 000(1) for read
;  CS8416_write_data(header);
;  data = CS8416_read_data();
;  PORTA |= 0x80;		 	// CS high
;  
;  return data;
; }
; /******************************************************************
;  // call this routine to read the audio reciever
; unsigned char CS8416_read5(unsigned char address)
; {
;  unsigned char header;
;  unsigned char data;
;  
;  PORTD &= ~0x80;	 	  // CS low 
;  header = 0x20;	 	  	// this 0010 000(0) for write
;  CS8416_write_data(header);	
;  CS8416_write_data(address);
;  PORTD |= 0x80;		 	// CS high
;  
;  PORTD &= ~0x80;	 	  // CS low 
;  header = 0x21;		 	// this 0010 000(1) for read
;  CS8416_write_data(header);
;  data = CS8416_read_data();
;  PORTD |= 0x80;		 	// CS high
;  
;  return data;
; }
; /*****************************************************************/
; // call this routine to write data  
; unsigned char CS8416_read_data(void)
; {
	.dbline 444
;  unsigned char i,data_in;
; 
;  CS8416_CLK_LOW;		  // HAVE CLOCK LOW
	cbi 0x8,2
	.dbline 445
;  data_in = 0;			  // reset the data register
	clr R16
	.dbline 447
;  
;  for (i=0;i<BIT_COUNTER;i++)
	clr R18
	xjmp L26
L23:
	.dbline 448
;  {
	.dbline 450
;  
;   data_in = data_in << 1;	 // left shift 1 place
	lsl R16
	.dbline 452
; 
;   if ((CS8416_READ_DATA) == 0)
	sbic 0x6,1
	rjmp L27
X3:
	.dbline 453
;   	 data_in &= ~0x01;	  // read 0 for data
	andi R16,254
	xjmp L28
L27:
	.dbline 455
;   else
;   	 data_in |= 0x01;	  // read 1 for data
	ori R16,1
L28:
	.dbline 457
;   
;   CS8416_CLK_HIGH;	// CLOCK HIGH
	sbi 0x8,2
	.dbline 458
;   CS8416_CLK_LOW;	// CLOCK LOW
	cbi 0x8,2
	.dbline 459
;  }
L24:
	.dbline 447
	inc R18
L26:
	.dbline 447
	cpi R18,8
	brlo L23
X4:
	.dbline 460
;  return data_in;
	.dbline -2
L22:
	.dbline 0 ; func end
	ret
	.dbsym r i 18 c
	.dbsym r data_in 16 c
	.dbend
	.dbfunc e RESET_CS8416 _RESET_CS8416 fV
	.even
_RESET_CS8416::
	.dbline -1
	.dbline 464
; }
; /*****************************************************************/
; void RESET_CS8416(void)
; {
	.dbline 465
;  if ((Astatus == 0) && lock_status != LOCK){ 
	lds R2,_Astatus
	tst R2
	brne L30
X5:
	lds R24,_lock_status
	cpi R24,1
	breq L30
X6:
	.dbline 465
	.dbline 467
;     //system is not locked and was previously not locked
;     lock_status = NO_LOCK;	  	  // system is not locked
	clr R2
	sts _lock_status,R2
	.dbline 469
; 	
; 	if (lock_counter <= (3*LOCK_COUNTER))  //increment counter, the value that is important is that it is greater than LOCK_COUNTER
	ldi R24,75
	ldi R25,0
	lds R2,_lock_counter
	lds R3,_lock_counter+1
	cp R24,R2
	cpc R25,R3
	brsh X13
	xjmp L31
X13:
X7:
	.dbline 470
; 	   lock_counter++;			  // increment counter
	movw R24,R2
	adiw R24,1
	sts _lock_counter+1,R25
	sts _lock_counter,R24
	.dbline 471
; 	}
	xjmp L31
L30:
	.dbline 473
;  
;  else if ((Astatus == 0) && (lock_status == LOCK)){ 
	lds R2,_Astatus
	tst R2
	brne L34
X8:
	lds R24,_lock_status
	cpi R24,1
	brne L34
X9:
	.dbline 473
	.dbline 475
;     //system is not locked and was previously locked
;     lock_status = NO_LOCK;	  	  // system is not locked
	clr R2
	sts _lock_status,R2
	.dbline 476
; 	}
	xjmp L35
L34:
	.dbline 478
;  
;  else if ((Astatus != 0) && (lock_status != LOCK) && (lock_counter >= LOCK_COUNTER)){ 
	lds R2,_Astatus
	tst R2
	breq L36
X10:
	lds R24,_lock_status
	cpi R24,1
	breq L36
X11:
	lds R24,_lock_counter
	lds R25,_lock_counter+1
	cpi R24,25
	ldi R30,0
	cpc R25,R30
	brlo L36
X12:
	.dbline 478
	.dbline 484
;  	//system is locked and was previously not locked
;     //CS8416_write1(0x04,0x00); // stop operation of CS8416 RUN=0 
;  	//CS8416_write2(0x04,0x00); // stop operation of CS8416 RUN=0 
;  	//CS8416_write3(0x04,0x00); // stop operation of CS8416 RUN=0 
;  	//CS8416_write4(0x04,0x00); // stop operation of CS8416 RUN=0 
;  	CS8416_write_ALL(0x04,0x00); // stop operation of CS8416 RUN=0
	clr R18
	ldi R16,4
	xcall _CS8416_write_ALL
	.dbline 485
; 	wait(500);
	ldi R16,500
	ldi R17,1
	xcall _wait
	.dbline 491
; 	
; 	//CS8416_write1(0x04,0x80); // normal operation of CS8416 RUN=1
;  	//CS8416_write2(0x04,0x80); // normal operation of CS8416 RUN=1
;  	//CS8416_write3(0x04,0x80); // normal operation of CS8416 RUN=1
;  	//CS8416_write4(0x04,0x80); // normal operation of CS8416 RUN=1
;  	CS8416_write_ALL(0x04,0x80); // stop operation of CS8416 RUN=1
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write_ALL
	.dbline 495
; 	
; //	PORTE &= ~0x04;		 		 // reset the DOLBY card (RST)
; // 	wait_us(500);
; 	lock_status = LOCK;	  	 	 //system is locked
	ldi R24,1
	sts _lock_status,R24
	.dbline 496
; 	lock_counter = 0;	  		 //restart counter
	clr R2
	clr R3
	sts _lock_counter+1,R3
	sts _lock_counter,R2
	.dbline 502
; //	PORTE |= 0x04;		 		 // take the DOLBY card out of reset (RST)
; 
; 	//reset METADATA buffer
; //	frame_sync = NO;	 
; //	buffer_full = NO;	 
;  	}
	xjmp L37
L36:
	.dbline 504
; 
;   else { 
	.dbline 507
;   	//system is locked and was already locked
;   	//PORTE |= 0x10;		  		// take CS8416 out of reset
; 	CS8416_RS1_HIGH;			// TAKE CS8416-1 OUT OF RESET
	sbi 0x8,7
	.dbline 508
; 	CS8416_RS2_HIGH;			// TAKE CS8416-2 OUT OF RESET
	sbi 0x8,5
	.dbline 509
; 	lock_status = LOCK;	  		// system is locked
	ldi R24,1
	sts _lock_status,R24
	.dbline 510
; 	lock_counter = 0;	  		//restart counter
	clr R2
	clr R3
	sts _lock_counter+1,R3
	sts _lock_counter,R2
	.dbline 511
; 	}	
L37:
L35:
L31:
	.dbline -2
L29:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e CS8416_READ_LOCK_ALL _CS8416_READ_LOCK_ALL fc
;         status -> R20
;              i -> R10
	.even
_CS8416_READ_LOCK_ALL::
	xcall push_xgset300C
	.dbline -1
	.dbline 554
; }
; /*****************************************************************
; void RESET_CS8416_REF(void)
; {
;  if (((Astatus & 0x10) != 0) && (ref_lock_status != LOCKED)){ 
;     //system is not locked and was previously not locked
;     ref_lock_status = NO_LOCK;	  	  // system is not locked
; 	if (ref_lock_counter <= (3*LOCK_COUNTER))  //increment counter, the value that is important is that it is greater than LOCK_COUNTER
; 	   ref_lock_counter++;			  // increment counter
; 	}
;  
;  else if (((Astatus & 0x10) != 0) && (ref_lock_status == LOCKED)){ 
;     //system is not locked and was previously locked
;     ref_lock_status = NO_LOCK;	  	  // system is not locked
;  	}
;  
;  else if (((Astatus & 0x10) == 0) && (ref_lock_status != LOCKED) && (ref_lock_counter >= LOCK_COUNTER)){ 
;  	//system is locked and was previously not locked
;     //CS8416_write_ALL(0x04,0x00); // stop operation of CS8416 RUN=0 
;  	//wait_ms(500);
; 	//CS8416_write_ALL(0x04,0x80); // normal operation of CS8416 RUN=1
;  	
; 	PORTE &= ~0x04;		 		 // reset the DOLBY card (RST)
;  	wait_us(500);
; 	ref_lock_status = LOCKED;	 // system is locked
; 	ref_lock_counter = 0;	  	 // restart counter
; 	PORTE |= 0x04;		 		 // take the DOLBY card out of reset (RST)
; 
; 	//reset METADATA buffer
; 	frame_sync = NO;	 
; 	buffer_full = NO;	 
;  	}
; 
;   else { 
;   	//system is locked and was already locked
;   	PORTE |= 0x10;		  		// take CS8416 out of reset
; 	ref_lock_status = LOCKED;	  	// system is locked
; 	ref_lock_counter = 0;	  		//restart counter
; 	}	
; }
; /*****************************************************************/
; unsigned char CS8416_READ_LOCK_ALL(void)
; {
	.dbline 555
;  unsigned char status=0;
	clr R20
	.dbline 556
;  unsigned char i=0;
	.dbline 558
;  
;  i = CS8416_read1(0x0C);	   		// read the lock bit
	ldi R16,12
	xcall _CS8416_read1
	mov R10,R16
	.dbline 559
;  if (i == 0)
	tst R16
	brne L39
X14:
	.dbline 560
;  	status &= ~0x01;				// signal is locked
	andi R20,254
	xjmp L40
L39:
	.dbline 562
;  else
;  	status |= 0x01;					// signal is not locked
	ori R20,1
L40:
	.dbline 564
; 
;  i = CS8416_read2(0x0C);	   		// read the lock bit
	ldi R16,12
	xcall _CS8416_read2
	mov R10,R16
	.dbline 565
;  if (i == 0)
	tst R16
	brne L41
X15:
	.dbline 566
;  	status &= ~0x02;				// signal is locked
	andi R20,253
	xjmp L42
L41:
	.dbline 568
;  else
;  	status |= 0x02;					// signal is not locked
	ori R20,2
L42:
	.dbline 588
; 	
; /* i = CS8416_read3(0x0C);	   		// read the lock bit
;  if (i == 0)
;  	status &= ~0x04;				// signal is locked
;  else
;  	status |= 0x04;					// signal is not locked
; 	
;  i = CS8416_read4(0x0C);	   		// read the lock bit
;  if (i == 0)
;  	status &= ~0x08;				// signal is locked
;  else
;  	status |= 0x08;					// signal is not locked
; 	
;  i = CS8416_read5(0x0C);	   		// read the lock bit
;  if (i == 0)
;  	status &= ~0x10;				// signal is locked
;  else
;  	status |= 0x10;					// signal is not locked*/
;  
;  return status;
	mov R16,R20
	.dbline -2
L38:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r status 20 c
	.dbsym r i 10 c
	.dbend
	.dbfunc e AD_CONVERTER_RESULT _AD_CONVERTER_RESULT fV
; ad_result_lower -> R16
; ad_result_upper -> R18
	.even
_AD_CONVERTER_RESULT::
	.dbline -1
	.dbline 647
; }
; /*****************************************************************
; unsigned char CS8416_READ_AUDIO_ALL(void)
; {
;  unsigned char status=0;
;  unsigned char i=0;
;  
;  i = CS8416_read1(0x0B);	   		// read the pcm bit
;  if ((i & PCM_MASK) == 0)
;  	status |= 0x01;					// signal is not PCM audio
;  else
;  	status &= ~0x01;				// signal is PCM audio
; 
;  i = CS8416_read2(0x0B);	   		// read the pcm bit
;  if ((i & PCM_MASK) == 0)
;  	status |= 0x02;					// signal is not PCM audio
;  else
;  	status &= ~0x02;				// signal is PCM audio
; 	
;  i = CS8416_read3(0x0B);	   		// read the pcm bit
;  if ((i & PCM_MASK) == 0)
;  	status |= 0x04;					// signal is not PCM audio
;  else
;  	status &= ~0x04;				// signal is PCM audio
; 	
;  i = CS8416_read4(0x0B);	   		// read the pcm bit
;  if ((i & PCM_MASK) == 0)
;   	status |= 0x08;					// signal is not PCM audio
;  else
;  	status &= ~0x08;				// signal is PCM audio
; 
;  return status;
; }
; /*****************************************************
; unsigned char ISOLATE_INPUT_STATUS(unsigned char data)
; {
;  data = INVERT_DATA(data);			// from the CS8416 locked = 0, no lock = 1
;   
;  if (mode == MODE1){
;  	data = data & INPUT_MASK_MODE1;
; 	}
;  else{
;  	if (input == NO1)
;  	   data = data & INPUT1_MASK;		// need to isolate for input1
;     if (input == NO2)
;  	   data = data & INPUT2_MASK;		// need to isolate for input2
;     if (input == NO3)
;  	   data = data & INPUT3_MASK;		// need to isolate for input3
;     if (input == NO4)
;  	   data = data & INPUT4_MASK;		// need to isolate for input4
; 	}
; 	
;  return data;
; }
; /*****************************************************/
; //   A-to-D CONVERTER SUBROUTINES
; /*****************************************************/
; void AD_CONVERTER_RESULT(void)
; {
	.dbline 650
;  unsigned char ad_result_upper, ad_result_lower;
;  
;  if ((ADCSRA & BIT6) == 0){	   // IS CONVERSION IS COMPLETE
	lds R2,122
	sbrc R2,6
	rjmp L44
X16:
	.dbline 650
	.dbline 651
;  	ad_result_lower = ADCL;
	lds R16,120
	.dbline 652
; 	ad_result_upper = ADCH;
	lds R18,121
	.dbline 654
; 	
; 	ad_result = ad_result_upper;
	mov R2,R18
	clr R3
	sts _ad_result+1,R3
	sts _ad_result,R2
	.dbline 655
; 	ad_result = ad_result << 8;
	mov R3,R2
	clr R2
	sts _ad_result+1,R3
	sts _ad_result,R2
	.dbline 656
; 	ad_result = ad_result | ad_result_lower;
	mov R2,R16
	clr R3
	lds R4,_ad_result
	lds R5,_ad_result+1
	or R4,R2
	or R5,R3
	sts _ad_result+1,R5
	sts _ad_result,R4
	.dbline 657
; 	ad_flag = WAIT;
	clr R2
	sts _ad_flag,R2
	.dbline 658
; 	counter--;
	lds R24,_counter
	subi R24,1
	sts _counter,R24
	.dbline 659
; 	}
L44:
	.dbline -2
L43:
	.dbline 0 ; func end
	ret
	.dbsym r ad_result_lower 16 c
	.dbsym r ad_result_upper 18 c
	.dbend
	.dbfunc e AD_CONVERTER_SETUP _AD_CONVERTER_SETUP fV
	.even
_AD_CONVERTER_SETUP::
	.dbline -1
	.dbline 663
; }
; /*****************************************************/
; void AD_CONVERTER_SETUP(void)
; {
	.dbline 664
;  if (ad_flag == READ){
	lds R24,_ad_flag
	cpi R24,1
	brne L47
X17:
	.dbline 664
	.dbline 665
;  	AD_CONVERTER_RESULT();
	xcall _AD_CONVERTER_RESULT
	.dbline 666
; 	}
	xjmp L48
L47:
	.dbline 667
;  else if (ad_flag == WAIT){
	lds R2,_ad_flag
	tst R2
	brne L49
X18:
	.dbline 667
	.dbline 668
;  	if (ad_counter != 0){
	lds R2,_ad_counter
	lds R3,_ad_counter+1
	tst R2
	brne X19
	tst R3
	breq L51
X19:
	.dbline 668
	.dbline 669
; 	   ad_counter--;
	movw R24,R2
	sbiw R24,1
	sts _ad_counter+1,R25
	sts _ad_counter,R24
	.dbline 670
; 	   }
	xjmp L50
L51:
	.dbline 671
; 	else{
	.dbline 672
; 	   ad_flag = RESET;
	ldi R24,2
	sts _ad_flag,R24
	.dbline 673
; 	   ad_counter = AD_CONVERTER_CONSTANT;
	ldi R24,1000
	ldi R25,3
	sts _ad_counter+1,R25
	sts _ad_counter,R24
	.dbline 674
; 	   }
	.dbline 675
; 	}
	xjmp L50
L49:
	.dbline 676
;  else if (ad_flag == RESET){
	lds R24,_ad_flag
	cpi R24,2
	brne L53
X20:
	.dbline 676
	.dbline 681
;  	//ADCSRA = 0x00; 	 //disable adc
;  	//ADMUX = 0x00; 	 //select adc input 0
;  	//ACSR  = 0x80;
;  	//ADCSRA = 0xC6;
; 	ADCSRA |= BIT6;
	lds R24,122
	ori R24,64
	sts 122,R24
	.dbline 682
; 	ad_flag = READ;
	ldi R24,1
	sts _ad_flag,R24
	.dbline 683
; 	}
	xjmp L54
L53:
	.dbline 684
;  else{
	.dbline 685
;  	  ad_flag = WAIT;
	clr R2
	sts _ad_flag,R2
	.dbline 686
; 	  }
L54:
L50:
L48:
	.dbline -2
L46:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e ADDRESS_TABLE _ADDRESS_TABLE fc
;         result -> R20
;       raw_data -> R16,R17
	.even
_ADDRESS_TABLE::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 693
; }
; /*****************************************************/
; // COMMON SUBROUTINES
; /*****************************************************/
; #ifndef MF6220
; unsigned char ADDRESS_TABLE(unsigned int raw_data)
; {
	.dbline 694
;  unsigned char result = 0;
	clr R20
	.dbline 696
;  
;  if ((raw_data > 1012) && (raw_data <= 1023)){
	ldi R24,1012
	ldi R25,3
	cp R24,R16
	cpc R25,R17
	brsh L56
X21:
	ldi R24,255
	cp R24,R16
	cpc R25,R17
	brlo L56
X22:
	.dbline 696
	.dbline 697
;  	result = 1;
	ldi R20,1
	.dbline 698
; 	}
	xjmp L57
L56:
	.dbline 699
;  else if ((raw_data > 975) && (raw_data <= 1012)){
	ldi R24,975
	ldi R25,3
	cp R24,R16
	cpc R25,R17
	brsh L58
X23:
	ldi R24,244
	cp R24,R16
	cpc R25,R17
	brlo L58
X24:
	.dbline 699
	.dbline 700
;  	result = 2;
	ldi R20,2
	.dbline 701
; 	}
	xjmp L59
L58:
	.dbline 702
;  else if ((raw_data > 943) && (raw_data <= 975)){
	ldi R24,943
	ldi R25,3
	cp R24,R16
	cpc R25,R17
	brsh L60
X25:
	ldi R24,207
	cp R24,R16
	cpc R25,R17
	brlo L60
X26:
	.dbline 702
	.dbline 703
;  	result = 3;
	ldi R20,3
	.dbline 704
; 	}
	xjmp L61
L60:
	.dbline 705
;  else if ((raw_data > 911) && (raw_data <= 943)){
	ldi R24,911
	ldi R25,3
	cp R24,R16
	cpc R25,R17
	brsh L62
X27:
	ldi R24,175
	cp R24,R16
	cpc R25,R17
	brlo L62
X28:
	.dbline 705
	.dbline 706
;  	result = 4;
	ldi R20,4
	.dbline 707
; 	}
	xjmp L63
L62:
	.dbline 708
;  else if ((raw_data > 879) && (raw_data <= 911)){
	ldi R24,879
	ldi R25,3
	cp R24,R16
	cpc R25,R17
	brsh L64
X29:
	ldi R24,143
	cp R24,R16
	cpc R25,R17
	brlo L64
X30:
	.dbline 708
	.dbline 709
;  	result = 5;
	ldi R20,5
	.dbline 710
; 	}
	xjmp L65
L64:
	.dbline 711
;  else if ((raw_data > 847) && (raw_data <= 879)){
	ldi R24,847
	ldi R25,3
	cp R24,R16
	cpc R25,R17
	brsh L66
X31:
	ldi R24,111
	cp R24,R16
	cpc R25,R17
	brlo L66
X32:
	.dbline 711
	.dbline 712
;  	result = 6;
	ldi R20,6
	.dbline 713
; 	}
	xjmp L67
L66:
	.dbline 714
;  else if ((raw_data > 815) && (raw_data <= 847)){
	ldi R24,815
	ldi R25,3
	cp R24,R16
	cpc R25,R17
	brsh L68
X33:
	ldi R24,79
	cp R24,R16
	cpc R25,R17
	brlo L68
X34:
	.dbline 714
	.dbline 715
;  	result = 7;
	ldi R20,7
	.dbline 716
; 	}
	xjmp L69
L68:
	.dbline 717
;  else if ((raw_data > 783) && (raw_data <= 815)){
	ldi R24,783
	ldi R25,3
	cp R24,R16
	cpc R25,R17
	brsh L70
X35:
	ldi R24,47
	cp R24,R16
	cpc R25,R17
	brlo L70
X36:
	.dbline 717
	.dbline 718
;  	result = 8;
	ldi R20,8
	.dbline 719
; 	}
	xjmp L71
L70:
	.dbline 720
;  else if ((raw_data > 751) && (raw_data <= 783)){
	ldi R24,751
	ldi R25,2
	cp R24,R16
	cpc R25,R17
	brsh L72
X37:
	ldi R24,783
	ldi R25,3
	cp R24,R16
	cpc R25,R17
	brlo L72
X38:
	.dbline 720
	.dbline 721
;  	result = 9;
	ldi R20,9
	.dbline 722
; 	}
	xjmp L73
L72:
	.dbline 723
;  else if ((raw_data > 719) && (raw_data <= 751)){
	ldi R24,719
	ldi R25,2
	cp R24,R16
	cpc R25,R17
	brsh L74
X39:
	ldi R24,239
	cp R24,R16
	cpc R25,R17
	brlo L74
X40:
	.dbline 723
	.dbline 724
;  	result = 10;
	ldi R20,10
	.dbline 725
; 	}
	xjmp L75
L74:
	.dbline 726
;  else if ((raw_data > 687) && (raw_data <= 719)){
	ldi R24,687
	ldi R25,2
	cp R24,R16
	cpc R25,R17
	brsh L76
X41:
	ldi R24,207
	cp R24,R16
	cpc R25,R17
	brlo L76
X42:
	.dbline 726
	.dbline 727
;  	result = 11;
	ldi R20,11
	.dbline 728
; 	}
	xjmp L77
L76:
	.dbline 729
;  else if ((raw_data > 655) && (raw_data <= 687)){
	ldi R24,655
	ldi R25,2
	cp R24,R16
	cpc R25,R17
	brsh L78
X43:
	ldi R24,175
	cp R24,R16
	cpc R25,R17
	brlo L78
X44:
	.dbline 729
	.dbline 730
;  	result = 12;
	ldi R20,12
	.dbline 731
; 	}
	xjmp L79
L78:
	.dbline 732
;  else if ((raw_data > 623) && (raw_data <= 655)){
	ldi R24,623
	ldi R25,2
	cp R24,R16
	cpc R25,R17
	brsh L80
X45:
	ldi R24,143
	cp R24,R16
	cpc R25,R17
	brlo L80
X46:
	.dbline 732
	.dbline 733
;  	result = 13;
	ldi R20,13
	.dbline 734
; 	}
	xjmp L81
L80:
	.dbline 735
;  else if ((raw_data > 591) && (raw_data <= 623)){
	ldi R24,591
	ldi R25,2
	cp R24,R16
	cpc R25,R17
	brsh L82
X47:
	ldi R24,111
	cp R24,R16
	cpc R25,R17
	brlo L82
X48:
	.dbline 735
	.dbline 736
;  	result = 14;
	ldi R20,14
	.dbline 737
; 	}
	xjmp L83
L82:
	.dbline 738
;  else if ((raw_data > 559) && (raw_data <= 591)){
	ldi R24,559
	ldi R25,2
	cp R24,R16
	cpc R25,R17
	brsh L84
X49:
	ldi R24,79
	cp R24,R16
	cpc R25,R17
	brlo L84
X50:
	.dbline 738
	.dbline 739
;  	result = 15;
	ldi R20,15
	.dbline 740
; 	}
	xjmp L85
L84:
	.dbline 741
;  else if ((raw_data > 527) && (raw_data <= 559)){
	ldi R24,527
	ldi R25,2
	cp R24,R16
	cpc R25,R17
	brsh L86
X51:
	ldi R24,47
	cp R24,R16
	cpc R25,R17
	brlo L86
X52:
	.dbline 741
	.dbline 742
;  	result = 16;
	ldi R20,16
	.dbline 743
; 	}
	xjmp L87
L86:
	.dbline 744
;  else if ((raw_data > 495) && (raw_data <= 527)){
	ldi R24,495
	ldi R25,1
	cp R24,R16
	cpc R25,R17
	brsh L88
X53:
	ldi R24,527
	ldi R25,2
	cp R24,R16
	cpc R25,R17
	brlo L88
X54:
	.dbline 744
	.dbline 745
;  	result = 17;
	ldi R20,17
	.dbline 746
; 	}
	xjmp L89
L88:
	.dbline 747
;  else if ((raw_data > 463) && (raw_data <= 495)){
	ldi R24,463
	ldi R25,1
	cp R24,R16
	cpc R25,R17
	brsh L90
X55:
	ldi R24,239
	cp R24,R16
	cpc R25,R17
	brlo L90
X56:
	.dbline 747
	.dbline 748
;  	result = 18;
	ldi R20,18
	.dbline 749
; 	}
	xjmp L91
L90:
	.dbline 750
;  else if ((raw_data > 431) && (raw_data <= 463)){
	ldi R24,431
	ldi R25,1
	cp R24,R16
	cpc R25,R17
	brsh L92
X57:
	ldi R24,207
	cp R24,R16
	cpc R25,R17
	brlo L92
X58:
	.dbline 750
	.dbline 751
;  	result = 19;
	ldi R20,19
	.dbline 752
; 	}
	xjmp L93
L92:
	.dbline 753
;  else if ((raw_data > 399) && (raw_data <= 431)){
	ldi R24,399
	ldi R25,1
	cp R24,R16
	cpc R25,R17
	brsh L94
X59:
	ldi R24,175
	cp R24,R16
	cpc R25,R17
	brlo L94
X60:
	.dbline 753
	.dbline 754
;  	result = 20;
	ldi R20,20
	.dbline 755
; 	}
	xjmp L95
L94:
	.dbline 757
;  else
;  	 result = 0;
	clr R20
L95:
L93:
L91:
L89:
L87:
L85:
L83:
L81:
L79:
L77:
L75:
L73:
L71:
L69:
L67:
L65:
L63:
L61:
L59:
L57:
	.dbline 759
; 	 
;  return result;
	mov R16,R20
	.dbline -2
L55:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r result 20 c
	.dbsym r raw_data 16 i
	.dbend
	.dbfunc e DATA_INITIALIZATION _DATA_INITIALIZATION fV
	.even
_DATA_INITIALIZATION::
	.dbline -1
	.dbline 835
; }
; #endif
; #ifdef MF6220
; unsigned char ADDRESS_TABLE(unsigned int raw_data)
; {
;  unsigned char result = 0;
;  
;  if ((raw_data > 672) && (raw_data <= 705)){
;  	result = 1;
; 	}
;  else if ((raw_data > 992) && (raw_data <= 1024)){
;  	result = 2;
; 	}
;  else if ((raw_data > 637) && (raw_data <= 672)){
;  	result = 3;
; 	}
;  else if ((raw_data > 960) && (raw_data <= 992)){
;  	result = 4;
; 	}
;  else if ((raw_data > 609) && (raw_data <= 637)){
;  	result = 5;
; 	}
;  else if ((raw_data > 928) && (raw_data <= 960)){
;  	result = 6;
; 	}
;  else if ((raw_data > 572) && (raw_data <= 609)){
;  	result = 7;
; 	}
;  else if ((raw_data > 896) && (raw_data <= 928)){
;  	result = 8;
; 	}
;  else if ((raw_data > 543) && (raw_data <= 572)){
;  	result = 9;
; 	}
;  else if ((raw_data > 862) && (raw_data <= 896)){
;  	result = 10;
; 	}
;  else if ((raw_data > 512) && (raw_data <= 543)){
;  	result = 11;
; 	}
;  else if ((raw_data > 831) && (raw_data <= 862)){
;  	result = 12;
; 	}
;  else if ((raw_data > 481) && (raw_data <= 512)){
;  	result = 13;
; 	}
;  else if ((raw_data > 799) && (raw_data <= 831)){
;  	result = 14;
; 	}
;  else if ((raw_data > 450) && (raw_data <= 481)){
;  	result = 15;
; 	}
;  else if ((raw_data > 768) && (raw_data <= 799)){
;  	result = 16;
; 	}
;  else if ((raw_data > 414) && (raw_data <= 450)){
;  	result = 17;
; 	}
;  else if ((raw_data > 735) && (raw_data <= 768)){
;  	result = 18;
; 	}
;  else if ((raw_data > 705) && (raw_data <= 735)){
;  	result = 19;
; 	}
;  else if ((raw_data > 385) && (raw_data <= 414)){
;  	result = 20;
; 	}
;  else
;  	 result = 0;
; 
;  return result;
; }
; #endif
; /******************************************************/
; void DATA_INITIALIZATION(void)
; {
	.dbline 836
;  CS8416_RS1_LOW;		  // take CS8416-1 into of reset
	cbi 0x8,7
	.dbline 837
;  CS8416_RS2_LOW;		  // take CS8416-2 into of reset
	cbi 0x8,5
	.dbline 839
; 
;  LOCK1_LED_OFF;
	cbi 0xe,0
	.dbline 840
;  NO_LOCK1_LED_ON;
	sbi 0xe,1
	.dbline 841
;  LOCK2_LED_OFF;
	cbi 0xe,4
	.dbline 842
;  NO_LOCK2_LED_ON;
	sbi 0xe,5
	.dbline 843
;  REF1_LED_OFF;
	cbi 0x5,2
	.dbline 844
;  REF2_LED_OFF;
	cbi 0x5,3
	.dbline 845
;  EQ1_LED_OFF;
	cbi 0xe,3
	.dbline 846
;  EQ2_LED_OFF;
	cbi 0xe,7
	.dbline 847
;  COM_ACTIVITY_LED_OFF;
	cbi 0x5,0
	.dbline 848
;  ERROR_LED_OFF;
	cbi 0x5,1
	.dbline -2
L96:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e MODE_SELECTOR _MODE_SELECTOR fV
	.even
_MODE_SELECTOR::
	.dbline -1
	.dbline 852
; }
; /********************************************************/
; void MODE_SELECTOR(void)
; {
	.dbline 853
;  if ((OUT1_SWITCH1) == 0)
	sbic 0x0,7
	rjmp L98
X61:
	.dbline 854
;  	select1 = OUTPUT2;
	ldi R24,1
	sts _select1,R24
	xjmp L99
L98:
	.dbline 856
;  else
;  	 select1 = OUTPUT1;
	clr R2
	sts _select1,R2
L99:
	.dbline 858
; 	 
;  if ((OUT2_SWITCH1) == 0)
	sbic 0x0,3
	rjmp L100
X62:
	.dbline 859
;  	select2 = OUTPUT2;
	ldi R24,1
	sts _select2,R24
	xjmp L101
L100:
	.dbline 861
;  else
;  	 select2 = OUTPUT1;
	clr R2
	sts _select2,R2
L101:
	.dbline -2
L97:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e REFRESH_LEDS _REFRESH_LEDS fV
	.even
_REFRESH_LEDS::
	.dbline -1
	.dbline 866
;      	
; }
; /********************************************************/
; void REFRESH_LEDS(void)
; {
	.dbline 867
;  	REF1_LED_OFF;
	cbi 0x5,2
	.dbline 868
; 	REF2_LED_OFF;
	cbi 0x5,3
	.dbline 870
; 	   
;  	if (select1 == OUTPUT1){
	lds R2,_select1
	tst R2
	brne L103
X63:
	.dbline 870
	.dbline 871
; 	   if ((Astatus & BIT0) == NO_LOCK){
	lds R2,_Astatus
	sbrc R2,0
	rjmp L105
X64:
	.dbline 871
	.dbline 872
; 	   	  LOCK1_LED_OFF;
	cbi 0xe,0
	.dbline 873
; 	   	  NO_LOCK1_LED_ON;
	sbi 0xe,1
	.dbline 874
; 		  }
	xjmp L106
L105:
	.dbline 875
; 	   else{
	.dbline 876
; 	   	  LOCK1_LED_ON;
	sbi 0xe,0
	.dbline 877
; 	   	  NO_LOCK1_LED_OFF;
	cbi 0xe,1
	.dbline 878
; 	   	  }
L106:
	.dbline 880
; 	   
; 	   if (eq1_active == YES)
	lds R24,_eq1_active
	cpi R24,1
	brne L107
X65:
	.dbline 881
; 		  EQ1_LED_ON;
	sbi 0xe,3
	xjmp L104
L107:
	.dbline 883
; 	   else
; 		  EQ1_LED_OFF;
	cbi 0xe,3
	.dbline 884
; 	   }
	xjmp L104
L103:
	.dbline 885
; 	else{
	.dbline 886
; 	   LOCK1_LED_OFF;
	cbi 0xe,0
	.dbline 887
; 	   NO_LOCK1_LED_OFF;
	cbi 0xe,1
	.dbline 888
; 	   EQ1_LED_OFF;
	cbi 0xe,3
	.dbline 889
; 	   eq1_active = NO;
	clr R2
	sts _eq1_active,R2
	.dbline 890
; 	   }
L104:
	.dbline 892
; 	   
; 	if (select2 == OUTPUT2){
	lds R24,_select2
	cpi R24,1
	brne L109
X66:
	.dbline 892
	.dbline 893
; 	   if ((Astatus & BIT1) == NO_LOCK){
	lds R2,_Astatus
	sbrc R2,1
	rjmp L111
X67:
	.dbline 893
	.dbline 894
; 	   	  LOCK2_LED_OFF;
	cbi 0xe,4
	.dbline 895
; 	   	  NO_LOCK2_LED_ON;
	sbi 0xe,5
	.dbline 896
; 	   	  }
	xjmp L112
L111:
	.dbline 897
; 	   else{
	.dbline 898
; 	   	  LOCK2_LED_ON;
	sbi 0xe,4
	.dbline 899
; 	   	  NO_LOCK2_LED_OFF;
	cbi 0xe,5
	.dbline 900
; 	   	  }
L112:
	.dbline 902
; 
;    	   if (eq2_active == YES)
	lds R24,_eq2_active
	cpi R24,1
	brne L113
X68:
	.dbline 903
; 	  	  EQ2_LED_ON;
	sbi 0xe,7
	xjmp L110
L113:
	.dbline 905
;    	   else
; 	  	  EQ2_LED_OFF;
	cbi 0xe,7
	.dbline 906
; 	   }
	xjmp L110
L109:
	.dbline 907
; 	else{
	.dbline 908
; 	   LOCK2_LED_OFF;
	cbi 0xe,4
	.dbline 909
; 	   NO_LOCK2_LED_OFF;
	cbi 0xe,5
	.dbline 910
; 	   EQ2_LED_OFF;
	cbi 0xe,7
	.dbline 911
; 	   eq2_active = NO;
	clr R2
	sts _eq2_active,R2
	.dbline 912
; 	   }
L110:
	.dbline -2
L102:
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
	.dbline 919
; 	
; }
; /*****************************************************/
; // USEFUL SUBROUTINES
; /*****************************************************/
; unsigned char INVERT_DATA(unsigned char data)
; {
	.dbline 922
;  unsigned char i;
;  
;  i = data ^ 0xFF;				   //invert data
	ldi R24,255
	ldi R25,0
	mov R10,R16
	clr R11
	eor R10,R24
	eor R11,R25
	.dbline 924
; 
;  return i;
	mov R16,R10
	.dbline -2
L115:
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
	.dbline 932
; }  
; /**************************************************************/
; 
; /****************************************************/
; // MAIN
; /****************************************************/
; void main()
; {
	.dbline 933
;  initialization();
	xcall _initialization
	.dbline 934
;  DATA_INITIALIZATION();
	xcall _DATA_INITIALIZATION
	.dbline 936
;  
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 938
;  
;  ALTERA_RESET(1000);
	ldi R16,1000
	ldi R17,3
	xcall _ALTERA_RESET
	.dbline 939
;  init_CS8416();
	xcall _init_CS8416
	.dbline 941
;  
;  WDR();
	wdr
	xjmp L118
L117:
	.dbline 944
;  
;  
;  while (counter != 0){
	.dbline 945
;  	   WDR();
	wdr
	.dbline 946
; 	   AD_CONVERTER_SETUP();
	xcall _AD_CONVERTER_SETUP
	.dbline 947
; 	   slot_address = ADDRESS_TABLE(ad_result);
	lds R16,_ad_result
	lds R17,_ad_result+1
	xcall _ADDRESS_TABLE
	sts _slot_address,R16
	.dbline 949
; 		
; 	   if (slot_address != pslot_address)
	lds R2,_pslot_address
	cp R16,R2
	breq L120
X69:
	.dbline 950
; 		   counter = COUNTER_CONSTANT;
	ldi R24,3
	sts _counter,R24
L120:
	.dbline 951
; 	   pslot_address = slot_address;
	lds R2,_slot_address
	sts _pslot_address,R2
	.dbline 952
; 	   }
L118:
	.dbline 944
	lds R2,_counter
	tst R2
	brne L117
X70:
	.dbline 954
; 	   
; 	   mod_address = moduleAddress(slot_address);
	lds R24,_slot_address
	subi R24,240    ; addi 16
	sts _mod_address,R24
	.dbline 955
; 	   CANinit();
	xcall _CANinit
	xjmp L123
L122:
	.dbline 957
;  	   
;  while(1){
	.dbline 961
;    	 	
; 		// These are routines that deal with the CS8416
; 		
; 		WDR();
	wdr
	.dbline 963
; 		
; 		Astatus = CS8416_READ_LOCK_ALL();
	xcall _CS8416_READ_LOCK_ALL
	sts _Astatus,R16
	.dbline 964
; 		Astatus = INVERT_DATA(Astatus);
	xcall _INVERT_DATA
	mov R10,R16
	sts _Astatus,R10
	.dbline 968
; 		
; 		// These board specific routines
; 		
; 		WDR();
	wdr
	.dbline 970
; 		
; 		PROCESS_EQ_PUSHBUTTONS();
	xcall _PROCESS_EQ_PUSHBUTTONS
	.dbline 971
; 		MODE_SELECTOR();
	xcall _MODE_SELECTOR
	.dbline 972
; 		PROCESS_MODES();
	xcall _PROCESS_MODES
	.dbline 973
; 		REFRESH_LEDS();
	xcall _REFRESH_LEDS
	.dbline 975
; 		
; 		WDR();
	wdr
	.dbline 978
; 		
; 		// Write data to ALTERA
; 		ALTERA_write();  	 // write data to altera
	xcall _ALTERA_write
	.dbline 982
; 		// Read data from ALTERA
; 		//ALTERA_read();	 // read data from altera (6 bytes)
; 		
; 		WDR();
	wdr
	.dbline 988
; 		
; 		#ifndef INTERRUPT
; 		CANRX();
; 		#endif
; 		
; 		CAN_TX_TIMER();
	xcall _CAN_TX_TIMER
	.dbline 990
; 			
; 		}
L123:
	.dbline 957
	xjmp L122
X71:
	.dbline -2
L116:
	.dbline 0 ; func end
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\v100w.c
_pushbuttons::
	.blkb 1
	.dbsym e pushbuttons _pushbuttons c
_pb_counter::
	.blkb 1
	.dbsym e pb_counter _pb_counter c
_pb_release::
	.blkb 1
	.dbsym e pb_release _pb_release c
_Astatus::
	.blkb 1
	.dbsym e Astatus _Astatus c
; }
; 
