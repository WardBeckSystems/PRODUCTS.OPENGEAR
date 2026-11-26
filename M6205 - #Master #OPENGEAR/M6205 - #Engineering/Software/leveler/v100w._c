//ICC-AVR V7 
// Target : AT90CAN128 VIA ATMEGA128 WIZARD
// Crystal: 8.0000Mhz
// PRODUCT: OPEN GEAR (M6205A)
// DATE: AUGUST 28, 2007
// VERSION: PROTOTYPE

//#include <iom128v.h>
#include <ioCAN128v.h>
#include <macros.h>
#include <eeprom.h>		//The EEPROM read and write functions
#include "common.h"
#include "M6205.h"
#include "CANmsg.h"
#include "common.h"
#include "paramdef.h"
#include "OpenGear.h"
#include "ADC.h"
#include "CAN.h"
#include "sharc.h"

// CONSTANTS

#define BIT_COUNTER  	8
//#define LOCK_COUNTER 	200
#define LOCK_COUNTER 	25
#define SWITCH2_DEBOUNCE 254
// DECLARATIONS

unsigned char mod_address = 0;

unsigned char slot_address = 0, pslot_address = 0;
unsigned char Dolby_card_installed = NO;

unsigned char error0 = 0;

unsigned char default_option = NO;

// PROTOTYPES

void port_init(void);
void watchdog_init(void);
void initialization(void);
void wait(int time);
unsigned char INVERT_DATA(unsigned char data);
void REFRESH_LEDS(void);
void DATA_INITIALIZATION(void);
unsigned char MIRROR(unsigned char data);
void NO_LOCK_CHIRP(void);
void METADATA_CHIRP(void);

//from ADC.c

extern unsigned int ad_result;
extern unsigned char ad_flag;
extern unsigned int ad_counter;
extern unsigned char counter;
extern void AD_CONVERTER_RESULT(void);
extern unsigned char ADDRESS_TABLE(unsigned int raw_data);
extern void adc_init(void);
extern void AD_CONVERTER_SETUP(void);

//from eeprom.c

extern void EEPROM_initialization(void);
extern void SAVE_DATA(unsigned char address1, unsigned char data1);
extern unsigned char READ_BOARD_ISSUE(unsigned char address);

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
/**************************************************************/

/*********************************************************************/
void port_init(void)
{
 PORTA = 0xBF;		//Altera 0 through 7
 DDRA = 0x00;
 
 PORTB = 0xFF; 		
 DDRB  = 0x30;
 
 PORTC = 0x00;		//Altera 8 through 15
 DDRC  = 0x00;
 
 PORTD = 0x01;
 DDRD  = 0xEF;
 
 PORTE = 0x00;
 DDRE  = 0xFF;		//bit 1 tx output
 
 PORTF = 0x08;
 DDRF  = 0x0C;

 PORTG = 0x10;
 DDRG  = 0x1F;
 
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
 TIMSK1 = 0x00; //timer interrupt sources
 TIMSK2 = 0x00; //timer interrupt sources
 TIMSK3 = 0x00; //timer interrupt sources
// ETIMSK = 0x00; //extended timer interrupt sources
 SEI(); //re-enable interrupts
 //all peripherals are now initialized
 
 //EEPROM_initialization();

}
/****************************************************/
//  EEPROM SUBROUTINES
/****************************************************
void RECALL_BOARD_VERSION_FROM_EEPROM(void)
{
 board_issue = EEPROMread(BOARD_ISSUE_ADDRESS);		// check if valid data has been stored in EEPROM
}
void SAVE_BOARD_VERSION_IN_EEPROM(void)
{
 SAVE_DATA(BOARD_ISSUE_ADDRESS, board_issue);
}
/*****************************************************/
// COMMON SUBROUTINES
/*****************************************************/
void DATA_INITIALIZATION(void)
{
 AES1_LED_OFF;
 AES2_LED_OFF;
 AES3_LED_OFF;
 AES4_LED_OFF;
 AES_LED1_OFF;
 AES_LED2_OFF;
 SD_LED_OFF;
 HD_LED_OFF;
 COM_ACTIVITY_LED_OFF;
 ERROR_LED_ON;
// VOICEOVER_LED_OFF;
}
/********************************************************
void MODE_SELECTOR(void)
{
 if ((REF1_SWITCH) == 0)
 	mode = MODE4;
	
 else if ((REF2_SWITCH) == 0)
 	mode = MODE5;
	
 else{
 	if (((OUT1_SWITCH) == 0) && ((OUT2_SWITCH) == 0))
 	   mode = MODE2;
	else if (((OUT1_SWITCH) != 0) && ((OUT2_SWITCH) == 0))
 	   mode = MODE3;
	else if (((OUT1_SWITCH) != 0) && ((OUT2_SWITCH) != 0))
 	   mode = MODE1;
	else
	   mode = MODE6;
 	}
}
/********************************************************
void REFRESH_LEDS(void)
{
 	if (mode == MODE4){
	   REF1_LED_ON;
	   REF2_LED_OFF;
	   ERROR_LED_OFF;
	   }
	else if (mode == MODE5){
	   REF2_LED_ON;
	   REF1_LED_OFF;
	   ERROR_LED_OFF;
	   }
	else if (mode == MODE6){
	   ERROR_LED_ON;
	   }
	else{
	   REF1_LED_OFF;
	   REF2_LED_OFF;
	   ERROR_LED_OFF;
	   }
	
	   
 	if ((mode == MODE1) || (mode == MODE3) || (mode == MODE4)){
	   if ((Astatus & BIT0) == NO_LOCK){
	   	  LOCK1_LED_OFF;
	   	  NO_LOCK1_LED_ON;
		  }
	   else{
	   	  LOCK1_LED_ON;
	   	  NO_LOCK1_LED_OFF;
	   	  }
	   
	   if ((mode == MODE1) || (mode == MODE3)){
	   	  if (eq1_active == YES)
		  	 EQ1_LED_ON;
	   	  else
		  	 EQ1_LED_OFF;
		  }
	   else{
	   	   eq1_active = NO;
		   EQ1_LED_OFF;
		   }
	   }
	else{
	   LOCK1_LED_OFF;
	   NO_LOCK1_LED_OFF;
	   EQ1_LED_OFF;
	   eq1_active = NO;
	   }
	   
	if ((mode == MODE2) || (mode == MODE3) || (mode == MODE5)){
	   if ((Astatus & BIT1) == NO_LOCK){
	   	  LOCK2_LED_OFF;
	   	  NO_LOCK2_LED_ON;
	   	  }
	   else{
	   	  LOCK2_LED_ON;
	   	  NO_LOCK2_LED_OFF;
	   	  }

	   if ((mode == MODE2) || (mode == MODE3)){
	   	  if (eq2_active == YES)
		  	 EQ2_LED_ON;
	   	  else
		  	 EQ2_LED_OFF;
		  }
	   else{
	   	   eq2_active = NO;
		   EQ2_LED_OFF;
		   }
	   }
	else{
	   LOCK2_LED_OFF;
	   NO_LOCK2_LED_OFF;
	   EQ2_LED_OFF;
	   eq2_active = NO;
	   }
	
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
/*****************************************************************/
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
/*************************************************************************/
void REFRESH_LEDS(void)
{
 if (sdi_format == SD_FORMAT){
 	HD_LED_OFF;
	ERROR_LED_OFF;
	SD_LED_ON;
	}
 else if (sdi_format == HD_FORMAT){
 	HD_LED_ON;
	SD_LED_ON;
	ERROR_LED_OFF;
	}
 else{
 	HD_LED_OFF;
	SD_LED_OFF;
	ERROR_LED_ON;
	}
}
/****************************************************/
// MAIN
/****************************************************/
void main()
{
 //unsigned char temp;
 //temp = strlen("*The Audio Processor is limited to four inputs at one time")+1;
 
 initialization();
 DATA_INITIALIZATION();
 
 wait(3000);
 
 ALTERA_RESET(1000);
 //DOLBY_INITIALIZATION();
 //RESET_SHARC(1000);
 
 #ifdef DEBUG
 WDR();
 SAVE_DATA(0x01, 0xAA);
 WDR();
 SAVE_DATA(BOARD_ISSUE_ADDRESS, BOARD_ISSUE);
 #endif
 
/* if (READ_BOARD_ISSUE(BOARD_ISSUE_ADDRESS) == 0)
 	board_revision = SPACE;
 else
 	board_revision = 0x30 + READ_BOARD_ISSUE(BOARD_ISSUE_ADDRESS);
    
*/ while (counter != 0){
 	   WDR();
	   AD_CONVERTER_SETUP();
	   slot_address = ADDRESS_TABLE(ad_result);
		
	   if (slot_address != pslot_address)
		   counter = COUNTER_CONSTANT;
	   pslot_address = slot_address;
	   }

   
   WDR();
   
   //slot_address = 10;
   mod_address = moduleAddress(slot_address);
   CANinit();
   DATA_SETUP();
   

 while(1){

	//wait(300);
	
	//ALTERA_read_write();
	
	WDR();
	
	READ_GS1559_STATUS();
	PROCESS_SDI_LOCK_STATUS();
	
	WDR();
	//lock31 = (ALTERA_BUFFER_in[0] & BIT5) >> 5;
	    	 
	REFRESH_LEDS();							       // refresh the front panel leds
	
	WDR();
	
	CAN_FUNCTIONS();
	
	WDR();
	
	if (save_settings_output){
	   save_settings_output = NO;
	   }
	if (save_settings_input){
	   save_settings_input = NO;
	   }
	if (save_settings_audio){
	   save_settings_audio = NO;
	   }
	
	}
}

