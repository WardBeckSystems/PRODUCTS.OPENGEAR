	.module v100w.c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6202A\Software\atmel\working\v100w.c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6202A\Software\atmel\working\v100w.c
_lock_status::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6202A\Software\atmel\working\v100w.c
	.dbsym e lock_status _lock_status c
_lock_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6202A\Software\atmel\working\v100w.c
	.dbsym e lock_counter _lock_counter i
_eq1_active::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6202A\Software\atmel\working\v100w.c
	.dbsym e eq1_active _eq1_active c
_eq2_active::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6202A\Software\atmel\working\v100w.c
	.dbsym e eq2_active _eq2_active c
_eq_pushbuttons::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6202A\Software\atmel\working\v100w.c
	.dbsym e eq_pushbuttons _eq_pushbuttons c
_aes1_lock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6202A\Software\atmel\working\v100w.c
	.dbsym e aes1_lock _aes1_lock c
_aes2_lock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6202A\Software\atmel\working\v100w.c
	.dbsym e aes2_lock _aes2_lock c
_pb::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6202A\Software\atmel\working\v100w.c
	.dbsym e pb _pb c
_eq_refresh::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6202A\Software\atmel\working\v100w.c
	.dbsym e eq_refresh _eq_refresh c
_select1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6202A\Software\atmel\working\v100w.c
	.dbsym e select1 _select1 c
_select2::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6202A\Software\atmel\working\v100w.c
	.dbsym e select2 _select2 c
_pselect1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6202A\Software\atmel\working\v100w.c
	.dbsym e pselect1 _pselect1 c
_pselect2::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6202A\Software\atmel\working\v100w.c
	.dbsym e pselect2 _pselect2 c
_output_switch1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6202A\Software\atmel\working\v100w.c
	.dbsym e output_switch1 _output_switch1 c
_output_switch2::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6202A\Software\atmel\working\v100w.c
	.dbsym e output_switch2 _output_switch2 c
_slot_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6202A\Software\atmel\working\v100w.c
	.dbsym e slot_address _slot_address c
_pslot_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6202A\Software\atmel\working\v100w.c
	.dbsym e pslot_address _pslot_address c
_mod_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6202A\Software\atmel\working\v100w.c
	.dbsym e mod_address _mod_address c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6202A\Software\atmel\working\v100w.c
	.dbfunc e wait _wait fV
;           time -> R16,R17
	.even
_wait::
	.dbline -1
	.dbline 139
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
; #include <eeprom.h>		//The EEPROM read and write functions
; #include "common.h"
; #include "D6202A.h"
; #include "OpenGear.h"
; #include "ADC.h"
; #include "altera.h"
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
; unsigned char Astatus, lock_status = 0;
; unsigned int lock_counter = 0;
; //unsigned char mode = MODE3;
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
	.dbline 140
; 	while(time){
	.dbline 141
; 		WDR();
	wdr
	.dbline 142
; 		time--;
	subi R16,1
	sbci R17,0
	.dbline 143
; 		}
L5:
	.dbline 140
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
	.dbline 149
; 			  
; }	 
; 
; /**************************************************/
; void port_init(void)
; {
	.dbline 150
;  PORTA = 0xFF;
	ldi R24,255
	out 0x2,R24
	.dbline 151
;  DDRA  = 0x00;
	clr R2
	out 0x1,R2
	.dbline 153
;  
;  PORTB = 0xFF;
	out 0x5,R24
	.dbline 154
;  DDRB  = 0xFF;
	out 0x4,R24
	.dbline 156
;  
;  PORTC = 0xFF; //m103 output only
	out 0x8,R24
	.dbline 157
;  DDRC  = 0xFD;
	ldi R24,253
	out 0x7,R24
	.dbline 159
;  
;  PORTD = 0x7F;
	ldi R24,127
	out 0xb,R24
	.dbline 160
;  DDRD  = 0x00;
	out 0xa,R2
	.dbline 162
;  
;  PORTE = 0xFF;
	ldi R24,255
	out 0xe,R24
	.dbline 163
;  DDRE  = 0xBB;
	ldi R24,187
	out 0xd,R24
	.dbline 165
;  
;  PORTF = 0xFF;
	ldi R24,255
	out 0x11,R24
	.dbline 166
;  DDRF  = 0x00;
	out 0x10,R2
	.dbline 168
;  
;  PORTG = 0xFF;
	out 0x14,R24
	.dbline 169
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
	.dbline 175
; }
; /***********************************************************/
; //Watchdog initialize
; // prescale: 16K 
; void watchdog_init(void)
; {
	.dbline 176
;  WDR(); //this prevents a timout on enabling
	wdr
	.dbline 177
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
	.dbline 182
; }
; /************************************************************/
; //call this routine to initialize all peripherals
; void initialization(void)
; {
	.dbline 184
;  //stop errant interrupts until set up
;  CLI(); //disable all interrupts
	cli
	.dbline 187
; 
; // XDIV  = 0x00; //xtal divider
;  CLKPR = 0x00;  // the XDIV in M128 equivalent
	clr R2
	sts 97,R2
	.dbline 189
;   
;  XMCRA = 0x00; //external memory
	sts 116,R2
	.dbline 190
;  port_init();
	xcall _port_init
	.dbline 191
;  watchdog_init();
	xcall _watchdog_init
	.dbline 192
;  adc_init();
	xcall _adc_init
	.dbline 194
;  
;  MCUCR = 0x00;
	clr R2
	out 0x35,R2
	.dbline 195
;  EICRA = 0x00; //extended ext ints
	sts 105,R2
	.dbline 196
;  EICRB = 0x00; //extended ext ints
	sts 106,R2
	.dbline 197
;  EIMSK = 0x00;
	out 0x1d,R2
	.dbline 201
; 
; // TIMSK = 0x00; //timer interrupt sources
; // ETIMSK = 0x00; //extended timer interrupt sources
;  TIMSK0 = 0x00;  //the TIMSK and ETIMSK in M128 equivalents
	sts 110,R2
	.dbline 202
;  TIMSK1 = 0x00;
	sts 111,R2
	.dbline 203
;  TIMSK2 = 0x00;
	sts 112,R2
	.dbline 204
;  TIMSK3 = 0x00;
	sts 113,R2
	.dbline 206
;   
;  SEI(); //re-enable interrupts
	sei
	.dbline 209
;  //all peripherals are now initialized
;  
;  EEPROM_initialization();
	xcall _EEPROM_initialization
	.dbline -2
L9:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e init_CS8416 _init_CS8416 fV
	.even
_init_CS8416::
	.dbline -1
	.dbline 218
; 
; }
; /****************************************************/
; //  CS8416 SUBROUTINES
; /****************************************************/
; /*****************************************************************/
; // call this routine to initialise the audio receiver
; void init_CS8416(void)
; {
	.dbline 219
;  CS8416_RS1_HIGH;		  // take CS8416 out of reset
	sbi 0x8,7
	.dbline 220
;  CS8416_RS2_HIGH;		  // take CS8416 out of reset
	sbi 0x8,5
	.dbline 222
; 
;  CS8416_write_ALL(0x00,0x00); // send to address 0
	clr R18
	clr R16
	xcall _CS8416_write_ALL
	.dbline 223
;  CS8416_write_ALL(0x01,0x04); // send to address 1
	ldi R18,4
	ldi R16,1
	xcall _CS8416_write_ALL
	.dbline 224
;  CS8416_write_ALL(0x02,0x0B); // send to address 2
	ldi R18,11
	ldi R16,2
	xcall _CS8416_write_ALL
	.dbline 225
;  CS8416_write_ALL(0x03,0xBB); // send to address 3 - GPO2/1 AES PASS THROUGHS
	ldi R18,187
	ldi R16,3
	xcall _CS8416_write_ALL
	.dbline 226
;  CS8416_write_ALL(0x04,0x80); // send to address 4
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write_ALL
	.dbline 227
;  CS8416_write_ALL(0x05,0x85); // send to address 5 - I2S output
	ldi R18,133
	ldi R16,5
	xcall _CS8416_write_ALL
	.dbline 228
;  CS8416_write_ALL(0x06,0x10); // send to address 6
	ldi R18,16
	ldi R16,6
	xcall _CS8416_write_ALL
	.dbline -2
L10:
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
	.dbline 235
;  //CS8416_write_ALL(0x18,0xC0); // send to address 18
;  
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write_ALL(unsigned char address, unsigned char data)
; {
	.dbline 238
;  unsigned char header;
;  
;  CS8416_CS1_LOW;		  //CS LOW
	cbi 0x8,6
	.dbline 239
;  CS8416_CS2_LOW;		  //CS LOW
	cbi 0x8,4
	.dbline 241
;  
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 242
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 243
;  CS8416_write_data(address);
	mov R16,R12
	xcall _CS8416_write_data
	.dbline 244
;  CS8416_write_data(data);
	mov R16,R10
	xcall _CS8416_write_data
	.dbline 246
; 
;  CS8416_CS1_HIGH;			// CS HIGH
	sbi 0x8,6
	.dbline 247
;  CS8416_CS2_HIGH;			// CS HIGH
	sbi 0x8,4
	.dbline -2
L11:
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
	.dbline 252
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write1(unsigned char address, unsigned char data)
; {
	.dbline 255
;  unsigned char header;
;  
;  CS8416_CS1_LOW;		  //CS LOW
	cbi 0x8,6
	.dbline 256
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 257
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 258
;  CS8416_write_data(address);
	mov R16,R12
	xcall _CS8416_write_data
	.dbline 259
;  CS8416_write_data(data);
	mov R16,R10
	xcall _CS8416_write_data
	.dbline 260
;  CS8416_CS1_HIGH;			// CS HIGH
	sbi 0x8,6
	.dbline -2
L12:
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
	.dbline 265
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write2(unsigned char address, unsigned char data)
; {
	.dbline 268
;  unsigned char header;
;  
;  CS8416_CS2_LOW;		  //CS LOW
	cbi 0x8,4
	.dbline 269
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 270
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 271
;  CS8416_write_data(address);
	mov R16,R12
	xcall _CS8416_write_data
	.dbline 272
;  CS8416_write_data(data);
	mov R16,R10
	xcall _CS8416_write_data
	.dbline 273
;  CS8416_CS2_HIGH;		  //CS HIGH
	sbi 0x8,4
	.dbline -2
L13:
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
	.dbline 318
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
	.dbline 321
;  unsigned char i;
;  
;  CS8416_CLK_LOW;		  // HAVE CLOCK LOW
	cbi 0x8,2
	.dbline 322
;  for (i=0;i<BIT_COUNTER;i++)
	clr R20
	xjmp L18
L15:
	.dbline 323
;  {
	.dbline 324
;   if ((data_out & 0x80) == 0) 
	sbrc R16,7
	rjmp L19
X1:
	.dbline 325
; 	 CS8416_DATA_LOW;		   // SEND 0 FOR DATA
	cbi 0x8,3
	xjmp L20
L19:
	.dbline 327
;   else
; 	 CS8416_DATA_HIGH;		   // SEND 1 FOR DATA
	sbi 0x8,3
L20:
	.dbline 329
;   
;   data_out = data_out << 1;	 // left shift 1 place
	lsl R16
	.dbline 331
; 
;   CS8416_CLK_HIGH;			// CLOCK HIGH
	sbi 0x8,2
	.dbline 332
;   CS8416_CLK_LOW;		    // CLOCK LOW
	cbi 0x8,2
	.dbline 333
;  }
L16:
	.dbline 322
	inc R20
L18:
	.dbline 322
	cpi R20,8
	brlo L15
X2:
	.dbline -2
L14:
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
	.dbline 338
; }
; /******************************************************************/
;  // call this routine to read the audio reciever
; unsigned char CS8416_read1(unsigned char address)
; {
	.dbline 342
;  unsigned char header;
;  unsigned char data;
;  
;  CS8416_CS1_LOW;		  // CS LOW
	cbi 0x8,6
	.dbline 343
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 344
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 345
;  CS8416_write_data(address);
	mov R16,R10
	xcall _CS8416_write_data
	.dbline 346
;  CS8416_CS1_HIGH;		  // CS HIGH
	sbi 0x8,6
	.dbline 348
;  
;  CS8416_CS1_LOW;		// CS LOW
	cbi 0x8,6
	.dbline 349
;  header = 0x21;		 	// this 0010 000(1) for read
	ldi R20,33
	.dbline 350
;  CS8416_write_data(header);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 351
;  data = CS8416_read_data();
	xcall _CS8416_read_data
	mov R10,R16
	.dbline 352
;  CS8416_CS1_HIGH;		  // CS HIGH
	sbi 0x8,6
	.dbline 354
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
	.dbfunc e CS8416_read2 _CS8416_read2 fc
;           data -> R10
;         header -> R20
;        address -> R10
	.even
_CS8416_read2::
	xcall push_xgset300C
	mov R10,R16
	.dbline -1
	.dbline 359
; }
; /******************************************************************/
;  // call this routine to read the audio reciever
; unsigned char CS8416_read2(unsigned char address)
; {
	.dbline 363
;  unsigned char header;
;  unsigned char data;
;  
;  CS8416_CS2_LOW;		// CS LOW
	cbi 0x8,4
	.dbline 364
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 365
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 366
;  CS8416_write_data(address);
	mov R16,R10
	xcall _CS8416_write_data
	.dbline 367
;  CS8416_CS2_HIGH;		// CS HIGH
	sbi 0x8,4
	.dbline 369
;  
;  CS8416_CS2_LOW;		// CS LOW
	cbi 0x8,4
	.dbline 370
;  header = 0x21;		 	// this 0010 000(1) for read
	ldi R20,33
	.dbline 371
;  CS8416_write_data(header);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 372
;  data = CS8416_read_data();
	xcall _CS8416_read_data
	mov R10,R16
	.dbline 373
;  CS8416_CS2_HIGH;		// CS HIGH
	sbi 0x8,4
	.dbline 375
;   
;  return data;
	.dbline -2
L22:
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
	.dbline 443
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
	.dbline 446
;  unsigned char i,data_in;
; 
;  CS8416_CLK_LOW;		  // HAVE CLOCK LOW
	cbi 0x8,2
	.dbline 447
;  data_in = 0;			  // reset the data register
	clr R16
	.dbline 449
;  
;  for (i=0;i<BIT_COUNTER;i++)
	clr R18
	xjmp L27
L24:
	.dbline 450
;  {
	.dbline 452
;  
;   data_in = data_in << 1;	 // left shift 1 place
	lsl R16
	.dbline 454
; 
;   if ((CS8416_READ_DATA) == 0)
	sbic 0x6,1
	rjmp L28
X3:
	.dbline 455
;   	 data_in &= ~0x01;	  // read 0 for data
	andi R16,254
	xjmp L29
L28:
	.dbline 457
;   else
;   	 data_in |= 0x01;	  // read 1 for data
	ori R16,1
L29:
	.dbline 459
;   
;   CS8416_CLK_HIGH;	// CLOCK HIGH
	sbi 0x8,2
	.dbline 460
;   CS8416_CLK_LOW;	// CLOCK LOW
	cbi 0x8,2
	.dbline 461
;  }
L25:
	.dbline 449
	inc R18
L27:
	.dbline 449
	cpi R18,8
	brlo L24
X4:
	.dbline 462
;  return data_in;
	.dbline -2
L23:
	.dbline 0 ; func end
	ret
	.dbsym r i 18 c
	.dbsym r data_in 16 c
	.dbend
	.dbfunc e RESET_CS8416 _RESET_CS8416 fV
	.even
_RESET_CS8416::
	.dbline -1
	.dbline 466
; }
; /*****************************************************************/
; void RESET_CS8416(void)
; {
	.dbline 467
;  if ((Astatus == 0) && lock_status != LOCK){ 
	lds R2,_Astatus
	tst R2
	brne L31
X5:
	lds R24,_lock_status
	cpi R24,1
	breq L31
X6:
	.dbline 467
	.dbline 469
;     //system is not locked and was previously not locked
;     lock_status = NO_LOCK;	  	  // system is not locked
	clr R2
	sts _lock_status,R2
	.dbline 471
; 	
; 	if (lock_counter <= (3*LOCK_COUNTER))  //increment counter, the value that is important is that it is greater than LOCK_COUNTER
	ldi R24,75
	ldi R25,0
	lds R2,_lock_counter
	lds R3,_lock_counter+1
	cp R24,R2
	cpc R25,R3
	brsh X13
	xjmp L32
X13:
X7:
	.dbline 472
; 	   lock_counter++;			  // increment counter
	movw R24,R2
	adiw R24,1
	sts _lock_counter+1,R25
	sts _lock_counter,R24
	.dbline 473
; 	}
	xjmp L32
L31:
	.dbline 475
;  
;  else if ((Astatus == 0) && (lock_status == LOCK)){ 
	lds R2,_Astatus
	tst R2
	brne L35
X8:
	lds R24,_lock_status
	cpi R24,1
	brne L35
X9:
	.dbline 475
	.dbline 477
;     //system is not locked and was previously locked
;     lock_status = NO_LOCK;	  	  // system is not locked
	clr R2
	sts _lock_status,R2
	.dbline 478
; 	}
	xjmp L36
L35:
	.dbline 480
;  
;  else if ((Astatus != 0) && (lock_status != LOCK) && (lock_counter >= LOCK_COUNTER)){ 
	lds R2,_Astatus
	tst R2
	breq L37
X10:
	lds R24,_lock_status
	cpi R24,1
	breq L37
X11:
	lds R24,_lock_counter
	lds R25,_lock_counter+1
	cpi R24,25
	ldi R30,0
	cpc R25,R30
	brlo L37
X12:
	.dbline 480
	.dbline 486
;  	//system is locked and was previously not locked
;     //CS8416_write1(0x04,0x00); // stop operation of CS8416 RUN=0 
;  	//CS8416_write2(0x04,0x00); // stop operation of CS8416 RUN=0 
;  	//CS8416_write3(0x04,0x00); // stop operation of CS8416 RUN=0 
;  	//CS8416_write4(0x04,0x00); // stop operation of CS8416 RUN=0 
;  	CS8416_write_ALL(0x04,0x00); // stop operation of CS8416 RUN=0
	clr R18
	ldi R16,4
	xcall _CS8416_write_ALL
	.dbline 487
; 	wait(500);
	ldi R16,500
	ldi R17,1
	xcall _wait
	.dbline 493
; 	
; 	//CS8416_write1(0x04,0x80); // normal operation of CS8416 RUN=1
;  	//CS8416_write2(0x04,0x80); // normal operation of CS8416 RUN=1
;  	//CS8416_write3(0x04,0x80); // normal operation of CS8416 RUN=1
;  	//CS8416_write4(0x04,0x80); // normal operation of CS8416 RUN=1
;  	CS8416_write_ALL(0x04,0x80); // stop operation of CS8416 RUN=1
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write_ALL
	.dbline 497
; 	
; //	PORTE &= ~0x04;		 		 // reset the DOLBY card (RST)
; // 	wait_us(500);
; 	lock_status = LOCK;	  	 	 //system is locked
	ldi R24,1
	sts _lock_status,R24
	.dbline 498
; 	lock_counter = 0;	  		 //restart counter
	clr R2
	clr R3
	sts _lock_counter+1,R3
	sts _lock_counter,R2
	.dbline 504
; //	PORTE |= 0x04;		 		 // take the DOLBY card out of reset (RST)
; 
; 	//reset METADATA buffer
; //	frame_sync = NO;	 
; //	buffer_full = NO;	 
;  	}
	xjmp L38
L37:
	.dbline 506
; 
;   else { 
	.dbline 509
;   	//system is locked and was already locked
;   	//PORTE |= 0x10;		  		// take CS8416 out of reset
; 	CS8416_RS1_HIGH;			// TAKE CS8416-1 OUT OF RESET
	sbi 0x8,7
	.dbline 510
; 	CS8416_RS2_HIGH;			// TAKE CS8416-2 OUT OF RESET
	sbi 0x8,5
	.dbline 511
; 	lock_status = LOCK;	  		// system is locked
	ldi R24,1
	sts _lock_status,R24
	.dbline 512
; 	lock_counter = 0;	  		//restart counter
	clr R2
	clr R3
	sts _lock_counter+1,R3
	sts _lock_counter,R2
	.dbline 513
; 	}	
L38:
L36:
L32:
	.dbline -2
L30:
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
	.dbline 556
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
	.dbline 557
;  unsigned char status=0;
	clr R20
	.dbline 558
;  unsigned char i=0;
	.dbline 560
;  
;  i = CS8416_read1(0x0C);	   		// read the lock bit
	ldi R16,12
	xcall _CS8416_read1
	mov R10,R16
	.dbline 561
;  if (i == 0)
	tst R16
	brne L40
X14:
	.dbline 562
;  	status &= ~0x01;				// signal is locked
	andi R20,254
	xjmp L41
L40:
	.dbline 564
;  else
;  	status |= 0x01;					// signal is not locked
	ori R20,1
L41:
	.dbline 566
; 
;  i = CS8416_read2(0x0C);	   		// read the lock bit
	ldi R16,12
	xcall _CS8416_read2
	mov R10,R16
	.dbline 567
;  if (i == 0)
	tst R16
	brne L42
X15:
	.dbline 568
;  	status &= ~0x02;				// signal is locked
	andi R20,253
	xjmp L43
L42:
	.dbline 570
;  else
;  	status |= 0x02;					// signal is not locked
	ori R20,2
L43:
	.dbline 590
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
L39:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r status 20 c
	.dbsym r i 10 c
	.dbend
	.dbfunc e DATA_INITIALIZATION _DATA_INITIALIZATION fV
	.even
_DATA_INITIALIZATION::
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
; /******************************************************/
; void DATA_INITIALIZATION(void)
; {
	.dbline 648
;  CS8416_RS1_LOW;		  // take CS8416-1 into of reset
	cbi 0x8,7
	.dbline 649
;  CS8416_RS2_LOW;		  // take CS8416-2 into of reset
	cbi 0x8,5
	.dbline 651
; 
;  LOCK1_LED_OFF;
	cbi 0xe,0
	.dbline 652
;  NO_LOCK1_LED_ON;
	sbi 0xe,1
	.dbline 653
;  LOCK2_LED_OFF;
	cbi 0xe,4
	.dbline 654
;  NO_LOCK2_LED_ON;
	sbi 0xe,5
	.dbline 655
;  REF1_LED_OFF;
	cbi 0x5,2
	.dbline 656
;  REF2_LED_OFF;
	cbi 0x5,3
	.dbline 657
;  EQ1_LED_OFF;
	cbi 0xe,3
	.dbline 658
;  EQ2_LED_OFF;
	cbi 0xe,7
	.dbline 659
;  COM_ACTIVITY_LED_OFF;
	cbi 0x5,0
	.dbline 660
;  COM_ERROR_LED_OFF;
	cbi 0x5,1
	.dbline -2
L44:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e MODE_SELECTOR _MODE_SELECTOR fV
	.even
_MODE_SELECTOR::
	.dbline -1
	.dbline 666
; }
; /********************************************************/
; void MODE_SELECTOR(void)
; //Because Dashboard can override these settings only acknowledge
; //a state change in jumpers.
; {
	.dbline 668
;  
;  if ((OUT1_SWITCH1) == 0){
	sbic 0x0,7
	rjmp L46
X16:
	.dbline 668
	.dbline 669
;  	if (output_switch1 != OUTPUT2){
	lds R24,_output_switch1
	cpi R24,1
	breq L47
X17:
	.dbline 669
	.dbline 670
; 	   select1 = OUTPUT2;
	ldi R24,1
	sts _select1,R24
	.dbline 671
; 	   output_switch1 = OUTPUT2;
	sts _output_switch1,R24
	.dbline 672
; 	   }
	.dbline 673
; 	}
	xjmp L47
L46:
	.dbline 674
;  else{
	.dbline 675
;  	if (output_switch1 != OUTPUT1){
	lds R2,_output_switch1
	tst R2
	breq L50
X18:
	.dbline 675
	.dbline 676
; 	   select1 = OUTPUT1;
	clr R2
	sts _select1,R2
	.dbline 677
; 	   output_switch1 = OUTPUT1;
	sts _output_switch1,R2
	.dbline 678
; 	   }
L50:
	.dbline 679
; 	}
L47:
	.dbline 681
; 	 
;  if ((OUT2_SWITCH1) == 0){
	sbic 0x0,3
	rjmp L52
X19:
	.dbline 681
	.dbline 682
;  	if (output_switch2 != OUTPUT2){
	lds R24,_output_switch2
	cpi R24,1
	breq L53
X20:
	.dbline 682
	.dbline 683
; 	   select2 = OUTPUT2;
	ldi R24,1
	sts _select2,R24
	.dbline 684
; 	   output_switch2 = OUTPUT2;
	sts _output_switch2,R24
	.dbline 685
; 	   }
	.dbline 686
; 	}
	xjmp L53
L52:
	.dbline 687
;  else{
	.dbline 688
;  	 if (output_switch2 != OUTPUT1){
	lds R2,_output_switch2
	tst R2
	breq L56
X21:
	.dbline 688
	.dbline 689
; 	   select2 = OUTPUT1;
	clr R2
	sts _select2,R2
	.dbline 690
; 	   output_switch2 = OUTPUT1;
	sts _output_switch2,R2
	.dbline 691
; 	   }
L56:
	.dbline 692
; 	}
L53:
	.dbline -2
L45:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e REFRESH_LEDS _REFRESH_LEDS fV
	.even
_REFRESH_LEDS::
	.dbline -1
	.dbline 697
; 		
; }
; /********************************************************/
; void REFRESH_LEDS(void)
; {
	.dbline 698
;  	REF1_LED_OFF;
	cbi 0x5,2
	.dbline 699
; 	REF2_LED_OFF;
	cbi 0x5,3
	.dbline 701
; 	   
;  	if (select1 == OUTPUT1){
	lds R2,_select1
	tst R2
	brne L59
X22:
	.dbline 701
	.dbline 702
; 	   if ((Astatus & BIT0) == NO_LOCK){
	lds R2,_Astatus
	sbrc R2,0
	rjmp L61
X23:
	.dbline 702
	.dbline 703
; 	   	  LOCK1_LED_OFF;
	cbi 0xe,0
	.dbline 704
; 	   	  NO_LOCK1_LED_ON;
	sbi 0xe,1
	.dbline 705
; 		  aes1_lock = NO;
	clr R2
	sts _aes1_lock,R2
	.dbline 706
; 		  }
	xjmp L62
L61:
	.dbline 707
; 	   else{
	.dbline 708
; 	   	  LOCK1_LED_ON;
	sbi 0xe,0
	.dbline 709
; 	   	  NO_LOCK1_LED_OFF;
	cbi 0xe,1
	.dbline 710
; 		  aes1_lock = YES;
	ldi R24,1
	sts _aes1_lock,R24
	.dbline 711
; 		  }
L62:
	.dbline 713
; 	   
; 	   if (eq1_active == YES)
	lds R24,_eq1_active
	cpi R24,1
	brne L63
X24:
	.dbline 714
; 		  EQ1_LED_ON;
	sbi 0xe,3
	xjmp L60
L63:
	.dbline 716
; 	   else
; 		  EQ1_LED_OFF;
	cbi 0xe,3
	.dbline 717
; 	   }
	xjmp L60
L59:
	.dbline 718
; 	else{
	.dbline 719
; 	   LOCK1_LED_OFF;
	cbi 0xe,0
	.dbline 720
; 	   NO_LOCK1_LED_OFF;
	cbi 0xe,1
	.dbline 721
; 	   EQ1_LED_OFF;
	cbi 0xe,3
	.dbline 722
; 	   eq1_active = NO;
	clr R2
	sts _eq1_active,R2
	.dbline 723
; 	   aes1_lock = NO;
	sts _aes1_lock,R2
	.dbline 724
; 	   }
L60:
	.dbline 726
; 	   
; 	if (select2 == OUTPUT2){
	lds R24,_select2
	cpi R24,1
	brne L65
X25:
	.dbline 726
	.dbline 727
; 	   if ((Astatus & BIT1) == NO_LOCK){
	lds R2,_Astatus
	sbrc R2,1
	rjmp L67
X26:
	.dbline 727
	.dbline 728
; 	   	  LOCK2_LED_OFF;
	cbi 0xe,4
	.dbline 729
; 	   	  NO_LOCK2_LED_ON;
	sbi 0xe,5
	.dbline 730
; 		  aes2_lock = NO;
	clr R2
	sts _aes2_lock,R2
	.dbline 731
; 		  }
	xjmp L68
L67:
	.dbline 732
; 	   else{
	.dbline 733
; 	   	  LOCK2_LED_ON;
	sbi 0xe,4
	.dbline 734
; 	   	  NO_LOCK2_LED_OFF;
	cbi 0xe,5
	.dbline 735
; 		  aes2_lock = YES;
	ldi R24,1
	sts _aes2_lock,R24
	.dbline 736
; 		  }
L68:
	.dbline 738
; 
;    	   if (eq2_active == YES)
	lds R24,_eq2_active
	cpi R24,1
	brne L69
X27:
	.dbline 739
; 	  	  EQ2_LED_ON;
	sbi 0xe,7
	xjmp L66
L69:
	.dbline 741
;    	   else
; 	  	  EQ2_LED_OFF;
	cbi 0xe,7
	.dbline 742
; 	   }
	xjmp L66
L65:
	.dbline 743
; 	else{
	.dbline 744
; 	   LOCK2_LED_OFF;
	cbi 0xe,4
	.dbline 745
; 	   NO_LOCK2_LED_OFF;
	cbi 0xe,5
	.dbline 746
; 	   EQ2_LED_OFF;
	cbi 0xe,7
	.dbline 747
; 	   eq2_active = NO;
	clr R2
	sts _eq2_active,R2
	.dbline 748
; 	   aes2_lock = NO;
	sts _aes2_lock,R2
	.dbline 749
; 	   }
L66:
	.dbline -2
L58:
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
	.dbline 756
; 	
; }
; /*****************************************************/
; // USEFUL SUBROUTINES
; /*****************************************************/
; unsigned char INVERT_DATA(unsigned char data)
; {
	.dbline 759
;  unsigned char i;
;  
;  i = data ^ 0xFF;				   //invert data
	ldi R24,255
	ldi R25,0
	mov R10,R16
	clr R11
	eor R10,R24
	eor R11,R25
	.dbline 761
; 
;  return i;
	mov R16,R10
	.dbline -2
L71:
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
	.dbline 769
; }  
; /*****************************************************/
; 
; /****************************************************/
; // MAIN
; /****************************************************/
; void main()
; {
	.dbline 770
;  initialization();
	xcall _initialization
	.dbline 771
;  DATA_INITIALIZATION();
	xcall _DATA_INITIALIZATION
	.dbline 773
;  
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 775
;  
;  ALTERA_RESET(1000);
	ldi R16,1000
	ldi R17,3
	xcall _ALTERA_RESET
	.dbline 776
;  init_CS8416();
	xcall _init_CS8416
	.dbline 778
;  
;  WDR();
	wdr
	.dbline 781
;  
;  #ifdef DEBUG
;  WDR();
	wdr
	.dbline 782
;  SAVE_DATA(0x01, 0xAA);
	ldi R18,170
	ldi R16,1
	xcall _SAVE_DATA
	.dbline 783
;  WDR();
	wdr
	.dbline 784
;  SAVE_DATA(BOARD_ISSUE_ADDRESS, BOARD_ISSUE);
	ldi R18,1
	ldi R16,2
	xcall _SAVE_DATA
	.dbline 787
;  #endif
;  
;  if (READ_BOARD_ISSUE(BOARD_ISSUE_ADDRESS) == 0)
	ldi R16,2
	xcall _READ_BOARD_ISSUE
	tst R16
	brne L73
X28:
	.dbline 788
;  	board_revision = SPACE;
	ldi R24,32
	sts _board_revision,R24
	xjmp L76
L73:
	.dbline 790
;  else
;  	board_revision = 0x30 + READ_BOARD_ISSUE(BOARD_ISSUE_ADDRESS);
	ldi R16,2
	xcall _READ_BOARD_ISSUE
	mov R24,R16
	subi R24,208    ; addi 48
	sts _board_revision,R24
	xjmp L76
L75:
	.dbline 793
; 
;  
;  while (counter != 0){
	.dbline 794
;  	   WDR();
	wdr
	.dbline 795
; 	   AD_CONVERTER_SETUP();
	xcall _AD_CONVERTER_SETUP
	.dbline 796
; 	   slot_address = ADDRESS_TABLE(ad_result);
	lds R16,_ad_result
	lds R17,_ad_result+1
	xcall _ADDRESS_TABLE
	mov R10,R16
	sts _slot_address,R10
	.dbline 798
; 		
; 	   if (slot_address != pslot_address)
	lds R2,_pslot_address
	cp R16,R2
	breq L78
X29:
	.dbline 799
; 		   counter = COUNTER_CONSTANT;
	ldi R24,3
	sts _counter,R24
L78:
	.dbline 800
; 	   pslot_address = slot_address;
	lds R2,_slot_address
	sts _pslot_address,R2
	.dbline 801
; 	   }
L76:
	.dbline 793
	lds R2,_counter
	tst R2
	brne L75
X30:
	.dbline 804
; 
;    
;    WDR();
	wdr
	.dbline 807
;    
;    //slot_address = 10;
;    mod_address = moduleAddress(slot_address);
	lds R24,_slot_address
	subi R24,240    ; addi 16
	sts _mod_address,R24
	.dbline 808
;    CANinit();
	xcall _CANinit
	.dbline 809
;    DATA_SETUP();
	xcall _DATA_SETUP
	xjmp L81
L80:
	.dbline 811
;    
;  while(1){
	.dbline 815
;    	 	
; 		// These are routines that deal with the CS8416
; 		
; 		WDR();
	wdr
	.dbline 817
; 		
; 		Astatus = CS8416_READ_LOCK_ALL();
	xcall _CS8416_READ_LOCK_ALL
	mov R10,R16
	sts _Astatus,R10
	.dbline 818
; 		Astatus = INVERT_DATA(Astatus);
	xcall _INVERT_DATA
	mov R10,R16
	sts _Astatus,R10
	.dbline 822
; 		
; 		// These board specific routines
; 		
; 		WDR();
	wdr
	.dbline 824
; 		
; 		PROCESS_EQ_PUSHBUTTONS();
	xcall _PROCESS_EQ_PUSHBUTTONS
	.dbline 825
; 		MODE_SELECTOR();
	xcall _MODE_SELECTOR
	.dbline 826
; 		PROCESS_MODES();
	xcall _PROCESS_MODES
	.dbline 827
; 		REFRESH_LEDS();
	xcall _REFRESH_LEDS
	.dbline 829
; 		
; 		WDR();
	wdr
	.dbline 832
; 		
; 		// Write data to ALTERA
; 		ALTERA_write();  	 // write data to altera
	xcall _ALTERA_write
	.dbline 836
; 		// Read data from ALTERA
; 		//ALTERA_read();	 // read data from altera (6 bytes)
; 		
; 		WDR();
	wdr
	.dbline 842
; 		
; 		#ifndef INTERRUPT
; 		CANRX();
; 		#endif
; 		
; 		CAN_FUNCTIONS();
	xcall _CAN_FUNCTIONS
	.dbline 844
; 			 
; 		}
L81:
	.dbline 811
	xjmp L80
X31:
	.dbline -2
L72:
	.dbline 0 ; func end
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6202A\Software\atmel\working\v100w.c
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
