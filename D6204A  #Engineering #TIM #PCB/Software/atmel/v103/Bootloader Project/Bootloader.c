//ICC-AVR V7 
// Target : AT90CAN128 VIA ATMEGA128 WIZARD
// Crystal: 8.0000Mhz
// PRODUCT: OPEN GEAR (D6204A) ISSUE 1
// DATE: OCTOBER 4, 2007
// VERSION: PROTOTYPE

#include "common.h"
#include "D6204A.h"
#include "OpenGear.h"
#include "CAN.h"
#include "Dashboard.h"

// CONSTANTS

#define BIT_COUNTER  	8
//#define LOCK_COUNTER 	200
#define LOCK_COUNTER 	25

//#define DEBUG

#define MODE1				 1  // OUT1 = IN1, OUT2 = IN1
#define MODE2				 2	// OUT1 = IN2, OUT2 = IN2
#define MODE3				 3	// OUT1 = IN1, OUT2 = IN2
#define MODE4				 4	// OUT1 = REF1, OUT2 = REF1
#define MODE5				 5	// OUT1 = REF2, OUT2 = REF2
#define MODE6				 6	// INVALID ERROR

#define COM_ACTIVITY_LED_ON	   PORTE |= BIT4
#define COM_ACTIVITY_LED_OFF   PORTE &= ~BIT4
#define COM_ERROR_LED_ON	   PORTE |= BIT5
#define COM_ERROR_LED_OFF  	   PORTE &= ~BIT5
#define LOCK_LED_ON	   	   	   PORTE |= BIT0
#define LOCK_LED_OFF   	   	   PORTE &= ~BIT0
#define NO_LOCK_LED_ON	   	   PORTE |= BIT1
#define NO_LOCK_LED_OFF    	   PORTE &= ~BIT1
#define EQ_LED_ON			   PORTE |= BIT3
#define EQ_LED_OFF   	   	   PORTE &= ~BIT3

// DECLARATIONS
#pragma data:mydata
/*unsigned char eq_pushbuttons = 0;

unsigned char pb_release, pb_counter;
unsigned char pushbuttons, pb=NO, eq_refresh = NO;

unsigned char dip_switches;
*/
unsigned char slot_address, pslot_address;

unsigned char mod_address;
//unsigned char fs_flag = 0, pfs_flag;

//extern unsigned char board_revision;
//unsigned char cal_switch1, cal_switch2, cal_switch3;
//extern unsigned char save_settings;
//unsigned int fs_counter = 0;
//#pragma data:data

// PROTOTYPES

void port_init(void);
void watchdog_init(void);
void initialization(void);
void wait(int time);
//void REFRESH_LEDS(void);
//void DATA_INITIALIZATION(void);
//void PROCESS_AUDIO_INFORMATION(void);
//unsigned char MIRROR(unsigned char data);
//unsigned char INVERT_DATA(unsigned char data);


/**************************************************/
//  SUBROUTINES
/**************************************************/
/****************************************************************/
/*	This section for initialization and useful subroutines  	*/
/****************************************************************
void wait(int time)
{
	while(time){
		WDR();
		time--;
		}
			  
}	 
/**************************************************/
void port_init(void)
{
 //PORTA = 0xFF;
 //DDRA  = 0x00;
 
 //PORTB = 0x00;
 //DDRB  = 0xFF;
 
 //PORTC = 0x3F; //m103 output only
 //DDRC  = 0xFD;
 
 //PORTD = 0x0F;
 //DDRD  = 0x90;
 
 PORTE = 0xC4;
 DDRE  = 0xFB;
 
 //PORTF = 0xFF;
 //DDRF  = 0x00;
 
 //PORTG = 0xFF;
 //DDRG  = 0x11;
}
/***********************************************************
//Watchdog initialize
// prescale: 16K 
void watchdog_init(void)
{
 WDR(); //this prevents a timout on enabling
 WDTCR = 0x08; //WATCHDOG ENABLED - dont forget to issue WDRs
}
/************************************************************/
//call this routine to initialize all peripherals
void initialization(void)
{
 //stop errant interrupts until set up
 CLI(); //disable all interrupts
 //XDIV  = 0x00; //xtal divider
 XMCRA = 0x00; //external memory
 port_init();
 //watchdog_init();
 adc_init();

 MCUCR = 0x00;
 EICRA = 0x00; //extended ext ints
 EICRB = 0x00; //extended ext ints
 EIMSK = 0x00;

// TIMSK = 0x00; //timer interrupt sources
// ETIMSK = 0x00; //extended timer interrupt sources
 TIMSK0 = 0x00;  //the TIMSK and ETIMSK in M128 equivalents
 TIMSK1 = 0x00;
 TIMSK2 = 0x00;
 TIMSK3 = 0x00;
  
 SEI(); //re-enable interrupts
 //all peripherals are now initialized
 
 //EEPROM_initialization();

}
/******************************************************
void DATA_INITIALIZATION(void)
{
// CS8416_RS1_LOW;		  // take CS8416-1 into of reset
// CS8416_RS2_LOW;		  // take CS8416-2 into of reset

 LOCK_LED_ON;
 NO_LOCK_LED_OFF;
 EQ_LED_OFF;
 COM_ACTIVITY_LED_OFF;
 COM_ERROR_LED_OFF;
}
/********************************************************
void READ_DIP_SWITCHES(void)
//Because Dashboard can override these settings only acknowledge
//a state change in jumpers.
{
 dip_switches = MIRROR(DIP_SWITCHES_PIN);
}
/********************************************************
void REFRESH_LEDS(void)
{
 if ((Astatus & BIT0) != 0){
 	LOCK_LED_ON;
	NO_LOCK_LED_OFF;
	if (aes1_lock == NO){
	   AK4396_RESET(1000);
 	   REFRESH_AK4396();
	   }
	aes1_lock = YES;
	}
 else{
 	  LOCK_LED_OFF;
   	  NO_LOCK_LED_ON;
	  aes1_lock = NO;
	  AK4396_POWER_DOWN();		  	  // reset the AK4396
 	  }
   
 if (eq1_active == YES)
  	EQ_LED_ON;
 else
  	 EQ_LED_OFF;
	
}
/*************************************************************************
void PROCESS_AUDIO_INFORMATION(void)
{
 if ((Astatus & BIT0) != 0)  //AES 1 LOCKED
 	aes1_lock = YES;
 else
    aes1_lock = NO;
 
 }
/*****************************************************/
// USEFUL SUBROUTINES
/*****************************************************
unsigned char INVERT_DATA(unsigned char data)
{
 unsigned char i;
 
 i = data ^ 0xFF;				   //invert data

 return i;
}  
/*****************************************************************
unsigned char MIRROR(unsigned char data)
{
 unsigned char data1;
 
 if ((data & BIT0) == 0)	  // moving bit 0
 	data1 &= ~BIT7;
 else
 	data1 |= BIT7;

 if ((data & BIT1) == 0)	  // moving bit 1
 	data1 &= ~BIT6;
 else
 	data1 |= BIT6;
	
 if ((data & BIT2) == 0)	  // moving bit 2
 	data1 &= ~BIT5;
 else
 	data1 |= BIT5;
	
 if ((data & BIT3) == 0)	  // moving bit 3
 	data1 &= ~BIT4;
 else
 	data1 |= BIT4;

 if ((data & BIT4) == 0)	  // moving bit 4
 	data1 &= ~BIT3;
 else
 	data1 |= BIT3;
	
 if ((data & BIT5) == 0)	  // moving bit 5
 	data1 &= ~BIT2;
 else
 	data1 |= BIT2;

if ((data & BIT6) == 0)	  	  // moving bit 6
 	data1 &= ~BIT1;
 else
 	data1 |= BIT1;

 if ((data & BIT7) == 0)	  // moving bit 7
 	data1 &= ~BIT0;
 else
 	data1 |= BIT0;
	
 return data1;
}
/**************************************************************
void DEBOUNCE_fs(void)
{
 if (fs_flag != pfs_flag){
	if (fs_counter < EQ_PUSHBUTTON_DEBOUNCE)
	   fs_counter++;
	else{
		fs_counter = 0;
		pfs_flag = fs_flag;
		
		//if (CS8416_READ_SAMPLE_RATE() == 0)
		if (fs_flag & BIT2)
		   fs = NORMAL_SPEED;
		else if (((fs_flag & BIT0) != 0) && ((fs_flag & BIT1) == 0)){
		   fs = DOUBLE_SPEED;
		   PORTG &= ~BIT4;
		   }
		else if (((fs_flag & BIT0) != 0) && ((fs_flag & BIT1) != 0)){
		   fs = QUAD_SPEED;
		   PORTG |= BIT4;
		   }
		else
		   fs = NORMAL_SPEED;
		
		if (fs != pfs){
		   AK4396_RESET(1000);
 	   	   REFRESH_AK4396();
	   	   }
		pfs = fs;
		
		}
	}
 else{
 	fs_counter = 0;
	}
}
/****************************************************/
// MAIN
/****************************************************/
void main()
{
 initialization();
 //adc_init();
 
 //wait(3000);
 //wait(3000);
 //wait(3000);
 //wait(3000);
 //wait(3000);
 
 LOCK_LED_OFF;
 NO_LOCK_LED_OFF;
 EQ_LED_OFF;
 COM_ACTIVITY_LED_OFF;
 //COM_ERROR_LED_OFF;

  WDR();
  
 while (counter != 0){
 	WDR();
	AD_CONVERTER_SETUP();
	slot_address = ADDRESS_TABLE(ad_result);
		
	if (slot_address != pslot_address)
	   counter = COUNTER_CONSTANT;
	pslot_address = slot_address;
	}

 //EQ_LED_ON;
 
 mod_address = moduleAddress(slot_address);
 CANinit();
 
 SEI();
 
 while(1){
		
		LOCK_LED_ON;
		
		WDR();
		
		CAN_FUNCTIONS();
		
		}
}

