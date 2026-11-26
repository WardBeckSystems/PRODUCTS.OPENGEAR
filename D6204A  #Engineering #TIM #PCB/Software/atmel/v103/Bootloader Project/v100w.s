	.module v100w.c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\BOOTLO~2\v100w.c
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\BOOTLO~2\v100w.c
_slot_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\BOOTLO~2\v100w.c
	.dbsym e slot_address _slot_address c
_pslot_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\BOOTLO~2\v100w.c
	.dbsym e pslot_address _pslot_address c
_mod_address::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\BOOTLO~2\v100w.c
	.dbsym e mod_address _mod_address c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\BOOTLO~2\v100w.c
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
; /*unsigned char eq_pushbuttons = 0;
; 
; unsigned char pb_release, pb_counter;
; unsigned char pushbuttons, pb=NO, eq_refresh = NO;
; 
; unsigned char dip_switches;
; */
; unsigned char slot_address = 0, pslot_address = 0;
; 
; unsigned char mod_address = 0;
; //unsigned char fs_flag = 0, pfs_flag;
; 
; //extern unsigned char board_revision;
; //unsigned char cal_switch1, cal_switch2, cal_switch3;
; //extern unsigned char save_settings;
; //unsigned int fs_counter = 0;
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
; /****************************************************************/
; void wait(int time)
; {
	xjmp L6
L5:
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
L6:
	.dbline 70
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
;  DDRC  = 0xFD;
	ldi R24,253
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
;  DDRE  = 0xFB;
	ldi R24,251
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
L9:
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
L10:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e main _main fV
	.even
_main::
	.dbline -1
	.dbline 289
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
	.dbline 290
;  initialization();
	xcall _initialization
	.dbline 293
;  //DATA_INITIALIZATION();
;  
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 294
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 295
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 296
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 297
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 325
;  
;  //ALTERA_RESET(1000);
;  
;  //wait(3000);
;  //wait(3000);
;  //wait(3000);
;  //wait(3000);
;  //wait(3000);
;  
;  /*init_CS8416();
;  //AK4396_RESET(1000);
;  
;  //READ_DIP_SWITCHES();
;  
;  if ((dip_switches & BIT6) != 0){ // OFF =1 
;  	dip_switch_enabled = YES;
; 	}
;  else
;  	 dip_switch_enabled = NO;
; 	 
;  if ((dip_switches & BIT7) != 0){
;  	dashboard_enabled = YES;
; 	//dip_switch_enabled = NO;
; 	}
;  else
;   	 dashboard_enabled = NO;
; 	 */
;  WDR();
	wdr
	xjmp L13
L12:
	.dbline 327
;   
;  while (counter != 0){
	.dbline 328
;  	WDR();
	wdr
	.dbline 329
; 	AD_CONVERTER_SETUP();
	xcall _AD_CONVERTER_SETUP
	.dbline 330
; 	slot_address = ADDRESS_TABLE(ad_result);
	lds R16,_ad_result
	lds R17,_ad_result+1
	xcall _ADDRESS_TABLE
	sts _slot_address,R16
	.dbline 332
; 		
; 	if (slot_address != pslot_address)
	lds R2,_pslot_address
	cp R16,R2
	breq L15
X1:
	.dbline 333
; 	   counter = COUNTER_CONSTANT;
	ldi R24,3
	sts _counter,R24
L15:
	.dbline 334
; 	pslot_address = slot_address;
	lds R2,_slot_address
	sts _pslot_address,R2
	.dbline 335
; 	}
L13:
	.dbline 327
	lds R2,_counter
	tst R2
	brne L12
X2:
	.dbline 337
; 
;  mod_address = moduleAddress(slot_address);
	lds R24,_slot_address
	subi R24,240    ; addi 16
	sts _mod_address,R24
	.dbline 338
;  CANinit();
	xcall _CANinit
	xjmp L18
L17:
	.dbline 366
;  //DATA_SETUP();
; /*
;  if (dip_switch_enabled == NO)
;  	RESTORE_INFORMATION_EEPROM();
;  else{
;     dip_switches = INVERT_DATA(dip_switches);
;     if ((dip_switches & BIT2) != 0)
;    	  tone_generation = YES;
;     else
;    	   tone_generation = NO;
;    
;     if ((dip_switches & (BIT0|BIT1)) == 0)
;    	  calibration = CAL_20DBFS;
;     else if (((dip_switches & BIT1) == 0) && ((dip_switches & BIT0) != 0))
;    	  calibration = CAL_18DBFS;
;     else if (((dip_switches & BIT0) == 0) && ((dip_switches & BIT1) != 0))
;    	  calibration = CAL_12DBFS;
;     else
;    	  calibration = DISABLED;
;     
; 	ALTERA_write();
; 	}
; 	
;  wait(1000);
;       
;  REFRESH_AK4396();
; 	*/
;  while(1){
	.dbline 370
;    	 	
; 		// These are routines that deal with the CS8416
; 		
; 		WDR();
	wdr
	.dbline 420
; 		
; /*		Astatus = CS8416_READ_LOCK_ALL();
; 		Astatus = INVERT_DATA(Astatus);
; 		
; 		//fs_flag = (PING & BIT1) >> 1;
; 		if ((ALTERA2 == 0xAA))
; 		   fs_flag = (ALTERA1 & 0x03);
; 		if (CS8416_READ_SAMPLE_RATE() == 0)
; 		   fs_flag &= ~BIT2;
; 		else
; 		   fs_flag |= BIT2;
; 		   
; 		DEBOUNCE_fs();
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
; 		
; 		WDR();
; 		
; 		PROCESS_EQ_PUSHBUTTONS();
; 		PROCESS_MODES();
; 		READ_DIP_SWITCHES();
; 		REFRESH_LEDS();
; 		
; 		WDR();
; 		
; 		// Write data to ALTERA
; 		ALTERA_write();  	 // write data to altera
; 		//ALTERA_read_write();
; 		
; 		WDR();
; 				*/
; 		CAN_FUNCTIONS();
	xcall _CAN_FUNCTIONS
	.dbline 426
; 		
; //		if (save_settings){
; //	   	   save_settings = NO;
; //	   	   SAVE_INFORMATION_EEPROM();
; //	   	   }
; 		}
L18:
	.dbline 366
	xjmp L17
X3:
	.dbline -2
L11:
	.dbline 0 ; func end
	ret
	.dbend
; }
; 
