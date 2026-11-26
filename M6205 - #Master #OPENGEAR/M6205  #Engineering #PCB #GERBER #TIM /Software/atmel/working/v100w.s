	.module v100w.c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\atmel\working\v100w.c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\atmel\working\v100w.c
_mod_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\atmel\working\v100w.c
	.dbsym e mod_address _mod_address c
_slot_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\atmel\working\v100w.c
	.dbsym e slot_address _slot_address c
_pslot_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\atmel\working\v100w.c
	.dbsym e pslot_address _pslot_address c
_Dolby_card_installed::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\atmel\working\v100w.c
	.dbsym e Dolby_card_installed _Dolby_card_installed c
_error0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\atmel\working\v100w.c
	.dbsym e error0 _error0 c
_default_option::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\atmel\working\v100w.c
	.dbsym e default_option _default_option c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\atmel\working\v100w.c
	.dbfunc e wait _wait fV
;           time -> R16,R17
	.even
_wait::
	.dbline -1
	.dbline 76
; //ICC-AVR V7 
; // Target : AT90CAN128 VIA ATMEGA128 WIZARD
; // Crystal: 8.0000Mhz
; // PRODUCT: OPEN GEAR (M6205A)
; // DATE: AUGUST 28, 2007
; // VERSION: PROTOTYPE
; 
; //#include <iom128v.h>
; #include <ioCAN128v.h>
; #include <macros.h>
; #include <eeprom.h>		//The EEPROM read and write functions
; #include "common.h"
; #include "M6205.h"
; #include "CANmsg.h"
; #include "common.h"
; #include "paramdef.h"
; #include "OpenGear.h"
; #include "ADC.h"
; #include "CAN.h"
; #include "sharc.h"
; 
; // CONSTANTS
; 
; #define BIT_COUNTER  	8
; //#define LOCK_COUNTER 	200
; #define LOCK_COUNTER 	25
; #define SWITCH2_DEBOUNCE 254
; // DECLARATIONS
; 
; unsigned char mod_address = 0;
; 
; unsigned char slot_address = 0, pslot_address = 0;
; unsigned char Dolby_card_installed = NO;
; 
; unsigned char error0 = 0;
; 
; unsigned char default_option = NO;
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
; unsigned char MIRROR(unsigned char data);
; void NO_LOCK_CHIRP(void);
; void METADATA_CHIRP(void);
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
	.dbline 77
	.dbline 78
	wdr
	.dbline 79
	subi R16,1
	sbci R17,0
	.dbline 80
L5:
	.dbline 77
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
	.dbline 87
; 	while(time){
; 		WDR();
; 		time--;
; 		}
; 			  
; }	 
; /**************************************************************/
; 
; /*********************************************************************/
; void port_init(void)
; {
	.dbline 88
;  PORTA = 0xBF;		//Altera 0 through 7
	ldi R24,191
	out 0x2,R24
	.dbline 89
;  DDRA = 0x00;
	clr R2
	out 0x1,R2
	.dbline 91
;  
;  PORTB = 0xFF; 		
	ldi R24,255
	out 0x5,R24
	.dbline 92
;  DDRB  = 0x30;
	ldi R24,48
	out 0x4,R24
	.dbline 94
;  
;  PORTC = 0x00;		//Altera 8 through 15
	out 0x8,R2
	.dbline 95
;  DDRC  = 0x00;
	out 0x7,R2
	.dbline 97
;  
;  PORTD = 0x01;
	ldi R24,1
	out 0xb,R24
	.dbline 98
;  DDRD  = 0xEF;
	ldi R24,239
	out 0xa,R24
	.dbline 100
;  
;  PORTE = 0x00;
	out 0xe,R2
	.dbline 101
;  DDRE  = 0xFF;		//bit 1 tx output
	ldi R24,255
	out 0xd,R24
	.dbline 103
;  
;  PORTF = 0x08;
	ldi R24,8
	out 0x11,R24
	.dbline 104
;  DDRF  = 0x0C;
	ldi R24,12
	out 0x10,R24
	.dbline 106
; 
;  PORTG = 0x10;
	ldi R24,16
	out 0x14,R24
	.dbline 107
;  DDRG  = 0x1F;
	ldi R24,31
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
	.dbline 114
;  
; }
; /***********************************************************/
; //Watchdog initialize
; // prescale: 16K 
; void watchdog_init(void)
; {
	.dbline 115
;  WDR(); //this prevents a timout on enabling
	wdr
	.dbline 116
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
	.dbline 121
; }
; /************************************************************/
; //call this routine to initialize all peripherals
; void initialization(void)
; {
	.dbline 123
;  //stop errant interrupts until set up
;  CLI(); //disable all interrupts
	cli
	.dbline 125
;  //XDIV  = 0x00; //xtal divider
;  XMCRA = 0x00; //external memory
	clr R2
	sts 116,R2
	.dbline 126
;  port_init();
	xcall _port_init
	.dbline 127
;  watchdog_init();
	xcall _watchdog_init
	.dbline 128
;  adc_init();
	xcall _adc_init
	.dbline 130
;  
;  MCUCR = 0x00;
	clr R2
	out 0x35,R2
	.dbline 131
;  EICRA = 0x00; //extended ext ints
	sts 105,R2
	.dbline 132
;  EICRB = 0x00; //extended ext ints
	sts 106,R2
	.dbline 133
;  EIMSK = 0x00;
	out 0x1d,R2
	.dbline 134
;  TIMSK1 = 0x00; //timer interrupt sources
	sts 111,R2
	.dbline 135
;  TIMSK2 = 0x00; //timer interrupt sources
	sts 112,R2
	.dbline 136
;  TIMSK3 = 0x00; //timer interrupt sources
	sts 113,R2
	.dbline 138
; // ETIMSK = 0x00; //extended timer interrupt sources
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
	.dbline 159
; //ICC-AVR V7 
; // Target : AT90CAN128 VIA ATMEGA128 WIZARD
; // Crystal: 8.0000Mhz
; // PRODUCT: OPEN GEAR (M6205A)
; // DATE: AUGUST 28, 2007
; // VERSION: PROTOTYPE
; 
; //#include <iom128v.h>
; #include <ioCAN128v.h>
; #include <macros.h>
; #include <eeprom.h>		//The EEPROM read and write functions
; #include "common.h"
; #include "M6205.h"
; #include "CANmsg.h"
; #include "common.h"
; #include "paramdef.h"
; #include "OpenGear.h"
; #include "ADC.h"
; #include "CAN.h"
; #include "sharc.h"
; 
; // CONSTANTS
; 
; #define BIT_COUNTER  	8
; //#define LOCK_COUNTER 	200
; #define LOCK_COUNTER 	25
; #define SWITCH2_DEBOUNCE 254
; // DECLARATIONS
; 
; unsigned char mod_address = 0;
; 
; unsigned char slot_address = 0, pslot_address = 0;
; unsigned char Dolby_card_installed = NO;
; 
; unsigned char error0 = 0;
; 
; unsigned char default_option = NO;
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
; unsigned char MIRROR(unsigned char data);
; void NO_LOCK_CHIRP(void);
; void METADATA_CHIRP(void);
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
; 	while(time){
; 		WDR();
; 		time--;
; 		}
; 			  
; }	 
; /**************************************************************/
; 
; /*********************************************************************/
; void port_init(void)
; {
;  PORTA = 0xBF;		//Altera 0 through 7
;  DDRA = 0x00;
;  
;  PORTB = 0xFF; 		
;  DDRB  = 0x30;
;  
;  PORTC = 0x00;		//Altera 8 through 15
;  DDRC  = 0x00;
;  
;  PORTD = 0x01;
;  DDRD  = 0xEF;
;  
;  PORTE = 0x00;
;  DDRE  = 0xFF;		//bit 1 tx output
;  
;  PORTF = 0x08;
;  DDRF  = 0x0C;
; 
;  PORTG = 0x10;
;  DDRG  = 0x1F;
;  
; }
; /***********************************************************/
; //Watchdog initialize
; // prescale: 16K 
; void watchdog_init(void)
; {
;  WDR(); //this prevents a timout on enabling
;  WDTCR = 0x08; //WATCHDOG ENABLED - dont forget to issue WDRs
; }
; /************************************************************/
; //call this routine to initialize all peripherals
; void initialization(void)
; {
;  //stop errant interrupts until set up
;  CLI(); //disable all interrupts
;  //XDIV  = 0x00; //xtal divider
;  XMCRA = 0x00; //external memory
;  port_init();
;  watchdog_init();
;  adc_init();
;  
;  MCUCR = 0x00;
;  EICRA = 0x00; //extended ext ints
;  EICRB = 0x00; //extended ext ints
;  EIMSK = 0x00;
;  TIMSK1 = 0x00; //timer interrupt sources
;  TIMSK2 = 0x00; //timer interrupt sources
;  TIMSK3 = 0x00; //timer interrupt sources
; // ETIMSK = 0x00; //extended timer interrupt sources
;  SEI(); //re-enable interrupts
;  //all peripherals are now initialized
;  
;  //EEPROM_initialization();
; 
; }
; /****************************************************/
; //  EEPROM SUBROUTINES
; /****************************************************
; void RECALL_BOARD_VERSION_FROM_EEPROM(void)
; {
;  board_issue = EEPROMread(BOARD_ISSUE_ADDRESS);		// check if valid data has been stored in EEPROM
; }
; void SAVE_BOARD_VERSION_IN_EEPROM(void)
; {
;  SAVE_DATA(BOARD_ISSUE_ADDRESS, board_issue);
; }
; /*****************************************************/
; // COMMON SUBROUTINES
; /*****************************************************/
; void DATA_INITIALIZATION(void)
; {
	.dbline 160
;  AES1_LED_OFF;
	cbi 0xe,2
	.dbline 161
;  AES2_LED_OFF;
	cbi 0xe,3
	.dbline 162
;  AES3_LED_OFF;
	cbi 0xe,4
	.dbline 163
;  AES4_LED_OFF;
	cbi 0xe,5
	.dbline 164
;  AES_LED1_OFF;
	cbi 0xe,6
	.dbline 165
;  AES_LED2_OFF;
	cbi 0xe,7
	.dbline 166
;  SD_LED_OFF;
	cbi 0xb,0
	.dbline 167
;  HD_LED_OFF;
	cbi 0xe,0
	.dbline 168
;  COM_ACTIVITY_LED_OFF;
	cbi 0x14,3
	.dbline 169
;  ERROR_LED_ON;
	sbi 0xe,1
	.dbline -2
L10:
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
	.dbline 276
; //ICC-AVR V7 
; // Target : AT90CAN128 VIA ATMEGA128 WIZARD
; // Crystal: 8.0000Mhz
; // PRODUCT: OPEN GEAR (M6205A)
; // DATE: AUGUST 28, 2007
; // VERSION: PROTOTYPE
; 
; //#include <iom128v.h>
; #include <ioCAN128v.h>
; #include <macros.h>
; #include <eeprom.h>		//The EEPROM read and write functions
; #include "common.h"
; #include "M6205.h"
; #include "CANmsg.h"
; #include "common.h"
; #include "paramdef.h"
; #include "OpenGear.h"
; #include "ADC.h"
; #include "CAN.h"
; #include "sharc.h"
; 
; // CONSTANTS
; 
; #define BIT_COUNTER  	8
; //#define LOCK_COUNTER 	200
; #define LOCK_COUNTER 	25
; #define SWITCH2_DEBOUNCE 254
; // DECLARATIONS
; 
; unsigned char mod_address = 0;
; 
; unsigned char slot_address = 0, pslot_address = 0;
; unsigned char Dolby_card_installed = NO;
; 
; unsigned char error0 = 0;
; 
; unsigned char default_option = NO;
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
; unsigned char MIRROR(unsigned char data);
; void NO_LOCK_CHIRP(void);
; void METADATA_CHIRP(void);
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
; 	while(time){
; 		WDR();
; 		time--;
; 		}
; 			  
; }	 
; /**************************************************************/
; 
; /*********************************************************************/
; void port_init(void)
; {
;  PORTA = 0xBF;		//Altera 0 through 7
;  DDRA = 0x00;
;  
;  PORTB = 0xFF; 		
;  DDRB  = 0x30;
;  
;  PORTC = 0x00;		//Altera 8 through 15
;  DDRC  = 0x00;
;  
;  PORTD = 0x01;
;  DDRD  = 0xEF;
;  
;  PORTE = 0x00;
;  DDRE  = 0xFF;		//bit 1 tx output
;  
;  PORTF = 0x08;
;  DDRF  = 0x0C;
; 
;  PORTG = 0x10;
;  DDRG  = 0x1F;
;  
; }
; /***********************************************************/
; //Watchdog initialize
; // prescale: 16K 
; void watchdog_init(void)
; {
;  WDR(); //this prevents a timout on enabling
;  WDTCR = 0x08; //WATCHDOG ENABLED - dont forget to issue WDRs
; }
; /************************************************************/
; //call this routine to initialize all peripherals
; void initialization(void)
; {
;  //stop errant interrupts until set up
;  CLI(); //disable all interrupts
;  //XDIV  = 0x00; //xtal divider
;  XMCRA = 0x00; //external memory
;  port_init();
;  watchdog_init();
;  adc_init();
;  
;  MCUCR = 0x00;
;  EICRA = 0x00; //extended ext ints
;  EICRB = 0x00; //extended ext ints
;  EIMSK = 0x00;
;  TIMSK1 = 0x00; //timer interrupt sources
;  TIMSK2 = 0x00; //timer interrupt sources
;  TIMSK3 = 0x00; //timer interrupt sources
; // ETIMSK = 0x00; //extended timer interrupt sources
;  SEI(); //re-enable interrupts
;  //all peripherals are now initialized
;  
;  //EEPROM_initialization();
; 
; }
; /****************************************************/
; //  EEPROM SUBROUTINES
; /****************************************************
; void RECALL_BOARD_VERSION_FROM_EEPROM(void)
; {
;  board_issue = EEPROMread(BOARD_ISSUE_ADDRESS);		// check if valid data has been stored in EEPROM
; }
; void SAVE_BOARD_VERSION_IN_EEPROM(void)
; {
;  SAVE_DATA(BOARD_ISSUE_ADDRESS, board_issue);
; }
; /*****************************************************/
; // COMMON SUBROUTINES
; /*****************************************************/
; void DATA_INITIALIZATION(void)
; {
;  AES1_LED_OFF;
;  AES2_LED_OFF;
;  AES3_LED_OFF;
;  AES4_LED_OFF;
;  AES_LED1_OFF;
;  AES_LED2_OFF;
;  SD_LED_OFF;
;  HD_LED_OFF;
;  COM_ACTIVITY_LED_OFF;
;  ERROR_LED_ON;
; // VOICEOVER_LED_OFF;
; }
; /********************************************************
; void MODE_SELECTOR(void)
; {
;  if ((REF1_SWITCH) == 0)
;  	mode = MODE4;
; 	
;  else if ((REF2_SWITCH) == 0)
;  	mode = MODE5;
; 	
;  else{
;  	if (((OUT1_SWITCH) == 0) && ((OUT2_SWITCH) == 0))
;  	   mode = MODE2;
; 	else if (((OUT1_SWITCH) != 0) && ((OUT2_SWITCH) == 0))
;  	   mode = MODE3;
; 	else if (((OUT1_SWITCH) != 0) && ((OUT2_SWITCH) != 0))
;  	   mode = MODE1;
; 	else
; 	   mode = MODE6;
;  	}
; }
; /********************************************************
; void REFRESH_LEDS(void)
; {
;  	if (mode == MODE4){
; 	   REF1_LED_ON;
; 	   REF2_LED_OFF;
; 	   ERROR_LED_OFF;
; 	   }
; 	else if (mode == MODE5){
; 	   REF2_LED_ON;
; 	   REF1_LED_OFF;
; 	   ERROR_LED_OFF;
; 	   }
; 	else if (mode == MODE6){
; 	   ERROR_LED_ON;
; 	   }
; 	else{
; 	   REF1_LED_OFF;
; 	   REF2_LED_OFF;
; 	   ERROR_LED_OFF;
; 	   }
; 	
; 	   
;  	if ((mode == MODE1) || (mode == MODE3) || (mode == MODE4)){
; 	   if ((Astatus & BIT0) == NO_LOCK){
; 	   	  LOCK1_LED_OFF;
; 	   	  NO_LOCK1_LED_ON;
; 		  }
; 	   else{
; 	   	  LOCK1_LED_ON;
; 	   	  NO_LOCK1_LED_OFF;
; 	   	  }
; 	   
; 	   if ((mode == MODE1) || (mode == MODE3)){
; 	   	  if (eq1_active == YES)
; 		  	 EQ1_LED_ON;
; 	   	  else
; 		  	 EQ1_LED_OFF;
; 		  }
; 	   else{
; 	   	   eq1_active = NO;
; 		   EQ1_LED_OFF;
; 		   }
; 	   }
; 	else{
; 	   LOCK1_LED_OFF;
; 	   NO_LOCK1_LED_OFF;
; 	   EQ1_LED_OFF;
; 	   eq1_active = NO;
; 	   }
; 	   
; 	if ((mode == MODE2) || (mode == MODE3) || (mode == MODE5)){
; 	   if ((Astatus & BIT1) == NO_LOCK){
; 	   	  LOCK2_LED_OFF;
; 	   	  NO_LOCK2_LED_ON;
; 	   	  }
; 	   else{
; 	   	  LOCK2_LED_ON;
; 	   	  NO_LOCK2_LED_OFF;
; 	   	  }
; 
; 	   if ((mode == MODE2) || (mode == MODE3)){
; 	   	  if (eq2_active == YES)
; 		  	 EQ2_LED_ON;
; 	   	  else
; 		  	 EQ2_LED_OFF;
; 		  }
; 	   else{
; 	   	   eq2_active = NO;
; 		   EQ2_LED_OFF;
; 		   }
; 	   }
; 	else{
; 	   LOCK2_LED_OFF;
; 	   NO_LOCK2_LED_OFF;
; 	   EQ2_LED_OFF;
; 	   eq2_active = NO;
; 	   }
; 	
; }
; /*****************************************************/
; // USEFUL SUBROUTINES
; /*****************************************************/
; unsigned char INVERT_DATA(unsigned char data)
; {
	.dbline 279
;  unsigned char i;
;  
;  i = data ^ 0xFF;				   //invert data
	ldi R24,255
	ldi R25,0
	mov R10,R16
	clr R11
	eor R10,R24
	eor R11,R25
	.dbline 281
; 
;  return i;
	mov R16,R10
	.dbline -2
L11:
	ld R11,y+
	ld R10,y+
	.dbline 0 ; func end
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
	st -y,R21
	.dbline -1
	.dbline 285
; }  
; /*****************************************************************/
; unsigned char MIRROR(unsigned char data)
; {
	.dbline 288
;  unsigned char data1;
;  
;  if ((data & BIT0) == 0)	  // moving bit 0
	mov R24,R16
	andi R24,1
	brne L13
X1:
	.dbline 289
;  	data1 &= ~BIT7;
	andi R20,127
	xjmp L14
L13:
	.dbline 291
;  else
;  	data1 |= BIT7;
	ori R20,128
L14:
	.dbline 293
; 
;  if ((data & BIT1) == 0)	  // moving bit 1
	mov R24,R16
	andi R24,2
	brne L15
X2:
	.dbline 294
;  	data1 &= ~BIT6;
	andi R20,191
	xjmp L16
L15:
	.dbline 296
;  else
;  	data1 |= BIT6;
	ori R20,64
L16:
	.dbline 298
; 	
;  if ((data & BIT2) == 0)	  // moving bit 2
	mov R24,R16
	andi R24,4
	brne L17
X3:
	.dbline 299
;  	data1 &= ~BIT5;
	andi R20,223
	xjmp L18
L17:
	.dbline 301
;  else
;  	data1 |= BIT5;
	ori R20,32
L18:
	.dbline 303
; 	
;  if ((data & BIT3) == 0)	  // moving bit 3
	mov R24,R16
	andi R24,8
	brne L19
X4:
	.dbline 304
;  	data1 &= ~BIT4;
	andi R20,239
	xjmp L20
L19:
	.dbline 306
;  else
;  	data1 |= BIT4;
	ori R20,16
L20:
	.dbline 308
; 
;  if ((data & BIT4) == 0)	  // moving bit 4
	mov R24,R16
	andi R24,16
	brne L21
X5:
	.dbline 309
;  	data1 &= ~BIT3;
	andi R20,247
	xjmp L22
L21:
	.dbline 311
;  else
;  	data1 |= BIT3;
	ori R20,8
L22:
	.dbline 313
; 	
;  if ((data & BIT5) == 0)	  // moving bit 5
	mov R24,R16
	andi R24,32
	brne L23
X6:
	.dbline 314
;  	data1 &= ~BIT2;
	andi R20,251
	xjmp L24
L23:
	.dbline 316
;  else
;  	data1 |= BIT2;
	ori R20,4
L24:
	.dbline 318
; 
; if ((data & BIT6) == 0)	  	  // moving bit 6
	mov R24,R16
	andi R24,64
	brne L25
X7:
	.dbline 319
;  	data1 &= ~BIT1;
	andi R20,253
	xjmp L26
L25:
	.dbline 321
;  else
;  	data1 |= BIT1;
	ori R20,2
L26:
	.dbline 323
; 
;  if ((data & BIT7) == 0)	  // moving bit 7
	mov R24,R16
	andi R24,128
	brne L27
X8:
	.dbline 324
;  	data1 &= ~BIT0;
	andi R20,254
	xjmp L28
L27:
	.dbline 326
;  else
;  	data1 |= BIT0;
	ori R20,1
L28:
	.dbline 328
; 	
;  return data1;
	mov R16,R20
	.dbline -2
L12:
	ld R21,y+
	ld R20,y+
	.dbline 0 ; func end
	ret
	.dbsym r data1 20 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e REFRESH_LEDS _REFRESH_LEDS fV
	.even
_REFRESH_LEDS::
	.dbline -1
	.dbline 332
; }
; /*************************************************************************/
; void REFRESH_LEDS(void)
; {
	.dbline 333
	lds R24,_sdi_format
	cpi R24,1
	brne L30
X9:
	.dbline 333
;  if (sdi_format == SD_FORMAT){
	.dbline 334
;  	HD_LED_OFF;
	cbi 0xe,0
	.dbline 335
; 	ERROR_LED_OFF;
	cbi 0xe,1
	.dbline 336
; 	SD_LED_ON;
	sbi 0xb,0
	.dbline 337
; 	}
	xjmp L31
L30:
	.dbline 338
	lds R24,_sdi_format
	cpi R24,2
	brne L32
X10:
	.dbline 338
;  else if (sdi_format == HD_FORMAT){
	.dbline 339
;  	HD_LED_ON;
	sbi 0xe,0
	.dbline 340
; 	SD_LED_ON;
	sbi 0xb,0
	.dbline 341
; 	ERROR_LED_OFF;
	cbi 0xe,1
	.dbline 342
; 	}
	xjmp L33
L32:
	.dbline 343
;  else{
	.dbline 344
;  	HD_LED_OFF;
	cbi 0xe,0
	.dbline 345
; 	SD_LED_OFF;
	cbi 0xb,0
	.dbline 346
; 	ERROR_LED_ON;
	sbi 0xe,1
	.dbline 347
; 	}
L33:
L31:
	.dbline -2
L29:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e main _main fV
	.even
_main::
	.dbline -1
	.dbline 353
; }
; /****************************************************/
; // MAIN
; /****************************************************/
; void main()
; {
	.dbline 354
;  initialization();
	xcall _initialization
	.dbline 355
;  DATA_INITIALIZATION();
	xcall _DATA_INITIALIZATION
	.dbline 357
;  
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 359
;  
;  ALTERA_RESET(1000);
	ldi R16,1000
	ldi R17,3
	xcall _ALTERA_RESET
	.dbline 364
;  //DOLBY_INITIALIZATION();
;  //RESET_SHARC(1000);
;  
;  #ifdef DEBUG
;  WDR();
	wdr
	.dbline 365
;  SAVE_DATA(0x01, 0xAA);
	ldi R18,170
	ldi R16,1
	xcall _SAVE_DATA
	.dbline 366
;  WDR();
	wdr
	.dbline 367
;  SAVE_DATA(BOARD_ISSUE_ADDRESS, BOARD_ISSUE);
	ldi R18,1
	ldi R16,2
	xcall _SAVE_DATA
	.dbline 370
;  #endif
;  
;  if (READ_BOARD_ISSUE(BOARD_ISSUE_ADDRESS) == 0)
	ldi R16,2
	xcall _READ_BOARD_ISSUE
	tst R16
	brne L35
X11:
	.dbline 371
;  	board_revision = SPACE;
	ldi R24,32
	sts _board_revision,R24
	xjmp L38
L35:
	.dbline 373
;  else
;  	board_revision = 0x30 + READ_BOARD_ISSUE(BOARD_ISSUE_ADDRESS);
	ldi R16,2
	xcall _READ_BOARD_ISSUE
	mov R24,R16
	subi R24,208    ; addi 48
	sts _board_revision,R24
	xjmp L38
L37:
	.dbline 375
;     
;  while (counter != 0){
	.dbline 376
;  	   WDR();
	wdr
	.dbline 377
; 	   AD_CONVERTER_SETUP();
	xcall _AD_CONVERTER_SETUP
	.dbline 378
; 	   slot_address = ADDRESS_TABLE(ad_result);
	lds R16,_ad_result
	lds R17,_ad_result+1
	xcall _ADDRESS_TABLE
	sts _slot_address,R16
	.dbline 380
; 		
; 	   if (slot_address != pslot_address)
	lds R2,_pslot_address
	cp R16,R2
	breq L40
X12:
	.dbline 381
; 		   counter = COUNTER_CONSTANT;
	ldi R24,3
	sts _counter,R24
L40:
	.dbline 382
	lds R2,_slot_address
	sts _pslot_address,R2
	.dbline 383
L38:
	.dbline 375
	lds R2,_counter
	tst R2
	brne L37
X13:
	.dbline 386
; 	   pslot_address = slot_address;
; 	   }
; 
;    
;    WDR();
	wdr
	.dbline 389
;    
;    //slot_address = 10;
;    mod_address = moduleAddress(slot_address);
	lds R24,_slot_address
	subi R24,240    ; addi 16
	sts _mod_address,R24
	.dbline 390
;    CANinit();
	xcall _CANinit
	.dbline 391
;    DATA_SETUP();
	xcall _DATA_SETUP
	xjmp L43
L42:
	.dbline 394
;    
; 
;  while(1){
	.dbline 400
; 
; 	//wait(300);
; 	
; 	//ALTERA_read_write();
; 	
; 	WDR();
	wdr
	.dbline 402
; 	
; 	READ_GS1559_STATUS();
	xcall _READ_GS1559_STATUS
	.dbline 403
; 	PROCESS_SDI_LOCK_STATUS();
	xcall _PROCESS_SDI_LOCK_STATUS
	.dbline 405
; 	
; 	WDR();
	wdr
	.dbline 408
; 	//lock31 = (ALTERA_BUFFER_in[0] & BIT5) >> 5;
; 	    	 
; 	REFRESH_LEDS();							       // refresh the front panel leds
	xcall _REFRESH_LEDS
	.dbline 410
; 	
; 	WDR();
	wdr
	.dbline 412
; 	
; 	CAN_FUNCTIONS();
	xcall _CAN_FUNCTIONS
	.dbline 414
; 	
; 	WDR();
	wdr
	.dbline 416
	lds R2,_save_settings_output
	tst R2
	breq L45
X14:
	.dbline 416
; 	
; 	if (save_settings_output){
	.dbline 417
; 	   save_settings_output = NO;
	clr R2
	sts _save_settings_output,R2
	.dbline 418
; 	   }
L45:
	.dbline 419
	lds R2,_save_settings_input
	tst R2
	breq L47
X15:
	.dbline 419
; 	if (save_settings_input){
	.dbline 420
; 	   save_settings_input = NO;
	clr R2
	sts _save_settings_input,R2
	.dbline 421
; 	   }
L47:
	.dbline 422
	lds R2,_save_settings_audio
	tst R2
	breq L49
X16:
	.dbline 422
; 	if (save_settings_audio){
	.dbline 423
; 	   save_settings_audio = NO;
	clr R2
	sts _save_settings_audio,R2
	.dbline 424
; 	   }
L49:
	.dbline 426
L43:
	.dbline 394
	xjmp L42
X17:
	.dbline -2
L34:
	.dbline 0 ; func end
	ret
	.dbend
