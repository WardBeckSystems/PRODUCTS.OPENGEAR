	.module Bootloader.c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\BOOTLO~2\Bootloader.c
	.area mydata(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\BOOTLO~2\Bootloader.c
_slot_address::
	.blkb 1
	.dbsym e slot_address _slot_address c
_pslot_address::
	.blkb 1
	.dbsym e pslot_address _pslot_address c
_mod_address::
	.blkb 1
	.dbsym e mod_address _mod_address c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\BOOTLO~2\Bootloader.c
	.dbfunc e port_init _port_init fV
	.even
_port_init::
	.dbline -1
	.dbline 89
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
; #define COM_ACTIVITY_LED_ON	   PORTE |= BIT4
; #define COM_ACTIVITY_LED_OFF   PORTE &= ~BIT4
; #define COM_ERROR_LED_ON	   PORTE |= BIT5
; #define COM_ERROR_LED_OFF  	   PORTE &= ~BIT5
; #define LOCK_LED_ON	   	   	   PORTE |= BIT0
; #define LOCK_LED_OFF   	   	   PORTE &= ~BIT0
; #define NO_LOCK_LED_ON	   	   PORTE |= BIT1
; #define NO_LOCK_LED_OFF    	   PORTE &= ~BIT1
; #define EQ_LED_ON			   PORTE |= BIT3
; #define EQ_LED_OFF   	   	   PORTE &= ~BIT3
; 
; // DECLARATIONS
; #pragma data:mydata
; /*unsigned char eq_pushbuttons = 0;
; 
; unsigned char pb_release, pb_counter;
; unsigned char pushbuttons, pb=NO, eq_refresh = NO;
; 
; unsigned char dip_switches;
; */
; unsigned char slot_address, pslot_address;
; 
; unsigned char mod_address;
; //unsigned char fs_flag = 0, pfs_flag;
; 
; //extern unsigned char board_revision;
; //unsigned char cal_switch1, cal_switch2, cal_switch3;
; //extern unsigned char save_settings;
; //unsigned int fs_counter = 0;
; //#pragma data:data
; 
; // PROTOTYPES
; 
; void port_init(void);
; void watchdog_init(void);
; void initialization(void);
; void wait(int time);
; //void REFRESH_LEDS(void);
; //void DATA_INITIALIZATION(void);
; //void PROCESS_AUDIO_INFORMATION(void);
; //unsigned char MIRROR(unsigned char data);
; //unsigned char INVERT_DATA(unsigned char data);
; 
; 
; /**************************************************/
; //  SUBROUTINES
; /**************************************************/
; /****************************************************************/
; /*	This section for initialization and useful subroutines  	*/
; /****************************************************************
; void wait(int time)
; {
; 	while(time){
; 		WDR();
; 		time--;
; 		}
; 			  
; }	 
; /**************************************************/
; void port_init(void)
; {
	.dbline 102
;  //PORTA = 0xFF;
;  //DDRA  = 0x00;
;  
;  //PORTB = 0x00;
;  //DDRB  = 0xFF;
;  
;  //PORTC = 0x3F; //m103 output only
;  //DDRC  = 0xFD;
;  
;  //PORTD = 0x0F;
;  //DDRD  = 0x90;
;  
;  PORTE = 0xC4;
	ldi R24,196
	out 0xe,R24
	.dbline 103
;  DDRE  = 0xFB;
	ldi R24,251
	out 0xd,R24
	.dbline -2
L4:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e initialization _initialization fV
	.even
_initialization::
	.dbline -1
	.dbline 122
;  
;  //PORTF = 0xFF;
;  //DDRF  = 0x00;
;  
;  //PORTG = 0xFF;
;  //DDRG  = 0x11;
; }
; /***********************************************************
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
	.dbline 124
;  //stop errant interrupts until set up
;  CLI(); //disable all interrupts
	cli
	.dbline 126
;  //XDIV  = 0x00; //xtal divider
;  XMCRA = 0x00; //external memory
	clr R2
	sts 116,R2
	.dbline 127
;  port_init();
	xcall _port_init
	.dbline 129
;  //watchdog_init();
;  adc_init();
	xcall _adc_init
	.dbline 131
; 
;  MCUCR = 0x00;
	clr R2
	out 0x35,R2
	.dbline 132
;  EICRA = 0x00; //extended ext ints
	sts 105,R2
	.dbline 133
;  EICRB = 0x00; //extended ext ints
	sts 106,R2
	.dbline 134
;  EIMSK = 0x00;
	out 0x1d,R2
	.dbline 138
; 
; // TIMSK = 0x00; //timer interrupt sources
; // ETIMSK = 0x00; //extended timer interrupt sources
;  TIMSK0 = 0x00;  //the TIMSK and ETIMSK in M128 equivalents
	sts 110,R2
	.dbline 139
;  TIMSK1 = 0x00;
	sts 111,R2
	.dbline 140
;  TIMSK2 = 0x00;
	sts 112,R2
	.dbline 141
;  TIMSK3 = 0x00;
	sts 113,R2
	.dbline 143
;   
;  SEI(); //re-enable interrupts
	sei
	.dbline -2
L5:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e main _main fV
	.even
_main::
	.dbline -1
	.dbline 300
;  //all peripherals are now initialized
;  
;  //EEPROM_initialization();
; 
; }
; /******************************************************
; void DATA_INITIALIZATION(void)
; {
; // CS8416_RS1_LOW;		  // take CS8416-1 into of reset
; // CS8416_RS2_LOW;		  // take CS8416-2 into of reset
; 
;  LOCK_LED_ON;
;  NO_LOCK_LED_OFF;
;  EQ_LED_OFF;
;  COM_ACTIVITY_LED_OFF;
;  COM_ERROR_LED_OFF;
; }
; /********************************************************
; void READ_DIP_SWITCHES(void)
; //Because Dashboard can override these settings only acknowledge
; //a state change in jumpers.
; {
;  dip_switches = MIRROR(DIP_SWITCHES_PIN);
; }
; /********************************************************
; void REFRESH_LEDS(void)
; {
;  if ((Astatus & BIT0) != 0){
;  	LOCK_LED_ON;
; 	NO_LOCK_LED_OFF;
; 	if (aes1_lock == NO){
; 	   AK4396_RESET(1000);
;  	   REFRESH_AK4396();
; 	   }
; 	aes1_lock = YES;
; 	}
;  else{
;  	  LOCK_LED_OFF;
;    	  NO_LOCK_LED_ON;
; 	  aes1_lock = NO;
; 	  AK4396_POWER_DOWN();		  	  // reset the AK4396
;  	  }
;    
;  if (eq1_active == YES)
;   	EQ_LED_ON;
;  else
;   	 EQ_LED_OFF;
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
; /*****************************************************
; unsigned char INVERT_DATA(unsigned char data)
; {
;  unsigned char i;
;  
;  i = data ^ 0xFF;				   //invert data
; 
;  return i;
; }  
; /*****************************************************************
; unsigned char MIRROR(unsigned char data)
; {
;  unsigned char data1;
;  
;  if ((data & BIT0) == 0)	  // moving bit 0
;  	data1 &= ~BIT7;
;  else
;  	data1 |= BIT7;
; 
;  if ((data & BIT1) == 0)	  // moving bit 1
;  	data1 &= ~BIT6;
;  else
;  	data1 |= BIT6;
; 	
;  if ((data & BIT2) == 0)	  // moving bit 2
;  	data1 &= ~BIT5;
;  else
;  	data1 |= BIT5;
; 	
;  if ((data & BIT3) == 0)	  // moving bit 3
;  	data1 &= ~BIT4;
;  else
;  	data1 |= BIT4;
; 
;  if ((data & BIT4) == 0)	  // moving bit 4
;  	data1 &= ~BIT3;
;  else
;  	data1 |= BIT3;
; 	
;  if ((data & BIT5) == 0)	  // moving bit 5
;  	data1 &= ~BIT2;
;  else
;  	data1 |= BIT2;
; 
; if ((data & BIT6) == 0)	  	  // moving bit 6
;  	data1 &= ~BIT1;
;  else
;  	data1 |= BIT1;
; 
;  if ((data & BIT7) == 0)	  // moving bit 7
;  	data1 &= ~BIT0;
;  else
;  	data1 |= BIT0;
; 	
;  return data1;
; }
; /**************************************************************
; void DEBOUNCE_fs(void)
; {
;  if (fs_flag != pfs_flag){
; 	if (fs_counter < EQ_PUSHBUTTON_DEBOUNCE)
; 	   fs_counter++;
; 	else{
; 		fs_counter = 0;
; 		pfs_flag = fs_flag;
; 		
; 		//if (CS8416_READ_SAMPLE_RATE() == 0)
; 		if (fs_flag & BIT2)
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
; 		}
; 	}
;  else{
;  	fs_counter = 0;
; 	}
; }
; /****************************************************/
; // MAIN
; /****************************************************/
; void main()
; {
	.dbline 301
;  initialization();
	xcall _initialization
	.dbline 310
;  //adc_init();
;  
;  //wait(3000);
;  //wait(3000);
;  //wait(3000);
;  //wait(3000);
;  //wait(3000);
;  
;  LOCK_LED_OFF;
	cbi 0xe,0
	.dbline 311
;  NO_LOCK_LED_OFF;
	cbi 0xe,1
	.dbline 312
;  EQ_LED_OFF;
	cbi 0xe,3
	.dbline 313
;  COM_ACTIVITY_LED_OFF;
	cbi 0xe,4
	.dbline 316
;  //COM_ERROR_LED_OFF;
; 
;   WDR();
	wdr
	xjmp L8
L7:
	.dbline 318
;   
;  while (counter != 0){
	.dbline 319
;  	WDR();
	wdr
	.dbline 320
; 	AD_CONVERTER_SETUP();
	xcall _AD_CONVERTER_SETUP
	.dbline 321
; 	slot_address = ADDRESS_TABLE(ad_result);
	lds R16,_ad_result
	lds R17,_ad_result+1
	xcall _ADDRESS_TABLE
	sts _slot_address,R16
	.dbline 323
; 		
; 	if (slot_address != pslot_address)
	lds R2,_pslot_address
	cp R16,R2
	breq L10
X0:
	.dbline 324
; 	   counter = COUNTER_CONSTANT;
	ldi R24,3
	sts _counter,R24
L10:
	.dbline 325
; 	pslot_address = slot_address;
	lds R2,_slot_address
	sts _pslot_address,R2
	.dbline 326
; 	}
L8:
	.dbline 318
	lds R2,_counter
	tst R2
	brne L7
X1:
	.dbline 330
; 
;  //EQ_LED_ON;
;  
;  mod_address = moduleAddress(slot_address);
	lds R24,_slot_address
	subi R24,240    ; addi 16
	sts _mod_address,R24
	.dbline 331
;  CANinit();
	xcall _CANinit
	.dbline 333
;  
;  SEI();
	sei
	xjmp L13
L12:
	.dbline 335
;  
;  while(1){
	.dbline 337
; 		
; 		LOCK_LED_ON;
	sbi 0xe,0
	.dbline 339
; 		
; 		WDR();
	wdr
	.dbline 341
; 		
; 		CAN_FUNCTIONS();
	xcall _CAN_FUNCTIONS
	.dbline 343
; 		
; 		}
L13:
	.dbline 335
	xjmp L12
X2:
	.dbline -2
L6:
	.dbline 0 ; func end
	ret
	.dbend
; }
; 
