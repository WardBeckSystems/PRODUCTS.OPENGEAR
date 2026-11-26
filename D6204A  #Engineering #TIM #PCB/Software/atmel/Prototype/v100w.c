//ICC-AVR V7 
// Target : AT90CAN128 VIA ATMEGA128 WIZARD
// Crystal: 8.0000Mhz
// PRODUCT: OPEN GEAR (D6204A) ISSUE 1
// DATE: OCTOBER 4, 2007
// VERSION: PROTOTYPE

//#include <iom128v.h>
#include <ioCAN128v.h>
#include <macros.h>
#include <eeprom.h>		//The EEPROM read and write functions
#include "common.h"
#include "D6204A.h"
#include "OpenGear.h"
#include "ADC.h"
#include "CAN.h"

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


// DECLARATIONS

unsigned char eq1_active = NO, eq2_active = NO;
unsigned char eq_pushbuttons = 0;
unsigned char aes1_lock = NO, aes2_lock = NO;

unsigned char pb_release, pb_counter;
unsigned char pushbuttons, pb=NO, eq_refresh = NO;

unsigned char select1 = OUTPUT1, select2 = OUTPUT2;
unsigned char pselect1 = OUTPUT1, pselect2 = OUTPUT2;
unsigned char output_switch1 = OUTPUT1, output_switch2 = OUTPUT2;

unsigned char slot_address = 0, pslot_address = 0;

unsigned char mod_address = 0;

extern unsigned char board_revision;

// PROTOTYPES

void port_init(void);
void watchdog_init(void);
void initialization(void);
void wait(int time);
unsigned char INVERT_DATA(unsigned char data);
void REFRESH_LEDS(void);
void DATA_INITIALIZATION(void);
void PROCESS_AUDIO_INFORMATION(void);


/**************************************************/
//  SUBROUTINES
/**************************************************/
/****************************************************************/
/*	This section for initialization and useful subroutines  	*/
/****************************************************************/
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
 PORTA = 0xFF;
 DDRA  = 0x00;
 
 PORTB = 0x00;
 DDRB  = 0xFF;
 
 PORTC = 0xFF; //m103 output only
 DDRC  = 0xFD;
 
 PORTD = 0x0F;
 DDRD  = 0x90;
 
 PORTE = 0xFF;
 DDRE  = 0xFB;
 
 PORTF = 0xFF;
 DDRF  = 0x00;
 
 PORTG = 0xFF;
 DDRG  = 0x00;
}
/***********************************************************/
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
 watchdog_init();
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
 
 EEPROM_initialization();

}
/******************************************************/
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
/********************************************************/
void MODE_SELECTOR(void)
//Because Dashboard can override these settings only acknowledge
//a state change in jumpers.
{
 
 if ((OUT1_SWITCH1) == 0){
 	if (output_switch1 != OUTPUT2){
	   select1 = OUTPUT2;
	   output_switch1 = OUTPUT2;
	   }
	}
 else{
 	if (output_switch1 != OUTPUT1){
	   select1 = OUTPUT1;
	   output_switch1 = OUTPUT1;
	   }
	}
}
/********************************************************/
void REFRESH_LEDS(void)
{
 if ((Astatus & BIT0) != 0){
 	LOCK_LED_ON;
	NO_LOCK_LED_OFF;
	aes1_lock = YES;
	}
 else{
 	  LOCK_LED_OFF;
   	  NO_LOCK_LED_ON;
	  aes1_lock = NO;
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
/*****************************************************/
unsigned char INVERT_DATA(unsigned char data)
{
 unsigned char i;
 
 i = data ^ 0xFF;				   //invert data

 return i;
}  
/*****************************************************/

/****************************************************/
// MAIN
/****************************************************/
void main()
{
 initialization();
 DATA_INITIALIZATION();
 
 wait(3000);
 
 ALTERA_RESET(1000);
 init_CS8416();
 AK4396_RESET(1000);
 
 WDR();
 
 #ifdef DEBUG
 WDR();
 SAVE_DATA(0x01, 0xAA);
 WDR();
 SAVE_DATA(BOARD_ISSUE_ADDRESS, BOARD_ISSUE);
 #endif
 
 if (READ_BOARD_ISSUE(BOARD_ISSUE_ADDRESS) == 0)
 	board_revision = SPACE;
 else
 	board_revision = 0x30 + READ_BOARD_ISSUE(BOARD_ISSUE_ADDRESS);

 
 while (counter != 0){
 	   WDR();
	   AD_CONVERTER_SETUP();
	   slot_address = ADDRESS_TABLE(ad_result);
		
	   if (slot_address != pslot_address)
		   counter = COUNTER_CONSTANT;
	   pslot_address = slot_address;
	   }
	   
	   //slot_address = 20;
	   mod_address = moduleAddress(slot_address);
	   CANinit();
 	   DATA_SETUP();

	   wait(1000);
	      
   	   REFRESH_AK4396();
		
 while(1){
   	 	
		// These are routines that deal with the CS8416
		
		WDR();
		
		Astatus = CS8416_READ_LOCK_ALL();
		Astatus = INVERT_DATA(Astatus);
		
		WDR();
	
//		ALTERA_TRANSLATE_UART0();
//		ALTERA_SORT();
//		ALTERA_read_write();	 			   		 // read data from sharc via ALTERA
//		ALTERA_read();
	
		WDR();
	
//		PROCESS_AUDIO_INFORMATION();
//		PROCESS_AUDIO_FORMAT();
		
		WDR();
		
		PROCESS_EQ_PUSHBUTTONS();
//		MODE_SELECTOR();
		PROCESS_MODES();
		REFRESH_LEDS();
		
		WDR();
		
		// Write data to ALTERA
		ALTERA_write();  	 // write data to altera
		// Read data from ALTERA
		//ALTERA_read();	 // read data from altera (6 bytes)
		
//		REFRESH_AK4396();
		
		WDR();
		
		//wait(500);
		
		#ifndef INTERRUPT
		CANRX();
		#endif
		
		CAN_FUNCTIONS();
			 
		}
}

