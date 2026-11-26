//ICC-AVR V7 
// Target : AT90CAN128 VIA ATMEGA128 WIZARD
// Crystal: 8.0000Mhz
// PRODUCT: OPEN GEAR (M6204A)
// DATE: AUGUST 21, 2007
// VERSION: PROTOTYPE

//#include <iom128v.h>
#include <ioCAN128v.h>
#include <macros.h>
#include <eeprom.h>		//The EEPROM read and write functions
#include "common.h"
#include "M6204.h"
#include "CANmsg.h"
#include "common.h"
#include "paramdef.h"
#include "OpenGear.h"
#include "ADC.h"
#include "CAN.h"
#include "gennum.h"
#include "altera.h"

// CONSTANTS

#define BIT_COUNTER  	8
//#define LOCK_COUNTER 	200
#define LOCK_COUNTER 	25
#define SWITCH2_DEBOUNCE 254
// DECLARATIONS

unsigned int no_lock_counter = NO_LOCK_CHIRP_CONSTANT_OFF;
unsigned char audio_leds_on = YES;
unsigned int metadata_counter = METADATA_CHIRP_CONSTANT;
unsigned char format_alternate = DOLBY_AC3;

unsigned char mod_address = 0;

unsigned char slot_address = 0, pslot_address = 0;
extern unsigned char sdi_format, aes1_lock, aes2_lock, aes3_lock, aes4_lock;
unsigned char Dolby_card_installed = NO;

unsigned char error0;

unsigned char gpi1_active, gpi2_active;
unsigned char gpi2_pressed, gpi2_release;
unsigned char gpi2_counter;
unsigned char gpi1_status, pgpi1_status;
unsigned char gpi2_status, pgpi2_status;
unsigned char default_option = NO;

extern unsigned char Astatus;
unsigned int Emb_Astatus;

extern unsigned char board_revision;
extern unsigned char save_settings;
 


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
void READ_GPI(void);
void DEBOUNCE_GPI2(void);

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
/*********************************************************************/
void port_init(void)
{
 PORTA = 0xBF;		//Altera 0 through 7
 DDRA  = 0xFF;
 
 PORTB = 0xFF; 		
 DDRB  = 0xBF;
 
 PORTC = 0xFF;		//Altera 8 through 15
 DDRC  = 0xFF;
 
 PORTD = 0x7F;
 DDRD  = 0x7E;

 PORTE = 0xFF;
 DDRE  = 0xFF;		//bit 1 tx output

 PORTF = 0x00;
 DDRF  = 0x08;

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
 
 TIMSK0 = 0x00;  //the TIMSK and ETIMSK in M128 equivalents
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
 AES5_LED_OFF;
 AES6_LED_OFF;
 AES7_LED_OFF;
 AES8_LED_OFF;
 SD_LED_OFF;
 HD_LED_OFF;
 COM_ACTIVITY_LED_OFF;
 ERROR_LED_ON;
 CASCADE_LED_OFF;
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
/**************************************************************/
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
 
 if (aes1_lock)
 	AES1_LED_ON;
 else
 	AES1_LED_OFF;
	
 if (aes2_lock)
 	AES2_LED_ON;
 else
 	AES2_LED_OFF;
	
 if (aes3_lock)
 	AES3_LED_ON;
 else
 	AES3_LED_OFF;
	
 if (aes4_lock)
 	AES4_LED_ON;
 else
 	AES4_LED_OFF;
	
 if (aes5_lock)
 	AES5_LED_ON;
 else
 	AES5_LED_OFF;
	
 if (aes6_lock)
 	AES6_LED_ON;
 else
 	AES6_LED_OFF;
	
 if (aes7_lock)
 	AES7_LED_ON;
 else
 	AES7_LED_OFF;
	
 if (aes8_lock)
 	AES8_LED_ON;
 else
 	AES8_LED_OFF;
	

	
 CASCADE_LED_OFF;
 
}
/*************************************************************************/
void PROCESS_AUDIO_INFORMATION(void)
{
 if ((Astatus & BIT0) != 0)  //AES 1 LOCKED
 	aes1_lock = YES;
 else
    aes1_lock = NO;
 
 if ((Astatus & BIT1) != 0)  //AES 2 LOCKED
 	aes2_lock = YES;
 else
    aes2_lock = NO;
 
 if ((Astatus & BIT2) != 0)  //AES 3 LOCKED
 	aes3_lock = YES;
 else
    aes3_lock = NO;

 if ((Astatus & BIT3) != 0)  //AES 4 LOCKED
 	aes4_lock = YES;
 else
    aes4_lock = NO;

 if ((Astatus & BIT4) != 0)  //AES 5 LOCKED
 	aes5_lock = YES;
 else
    aes5_lock = NO;

 if ((Astatus & BIT5) != 0)  //AES 6 LOCKED
 	aes6_lock = YES;
 else
    aes6_lock = NO;

 if ((Astatus & BIT6) != 0)  //AES 7 LOCKED
 	aes7_lock = YES;
 else
    aes7_lock = NO;

 if ((Astatus & BIT7) != 0)  //AES 8 LOCKED
 	aes8_lock = YES;
 else
    aes8_lock = NO;

}


/****************************************************/
// MAIN
/****************************************************/
void main()
{
 long ad_result_sum = 0;
 int samples=0, ad_result_high = 0, ad_result_low = 1023;
 
 initialization();
 DATA_INITIALIZATION();
 
 CAN_RX;
 
 wait(3000);
 wait(3000);
 wait(3000);
 wait(3000);
 wait(3000);
 wait(3000);
 
 /* 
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
*/
    
/* while (counter != 0){
 	   WDR();
	   AD_CONVERTER_SETUP();
	   slot_address = ADDRESS_TABLE(ad_result);
		
	   if (slot_address != pslot_address)
		   counter = COUNTER_CONSTANT;
	   pslot_address = slot_address;
	   }

   */
   
   
   while (samples <= (COUNTER_CONSTANT-1)){
  	   WDR();
	   AD_CONVERTER_SETUP();
	   if (ad_flag == WAIT){
	   	  ad_result_sum = ad_result_sum + ad_result;
	   	  samples++;
	   	  if (ad_result > ad_result_high)
	   	  	 ad_result_high = ad_result;
	   	  if (ad_result < ad_result_low)
	   	  	 ad_result_low = ad_result;
		  }
	   }
 
   ad_result = ad_result_sum / samples;
   slot_address = ADDRESS_TABLE(ad_result);
   
   wait(3000);
   wait(3000);
   wait(3000);
   wait(3000);
   wait(3000);
   wait(3000);
 
   ALTERA_RESET(1000);
   init_CS8416();
 
   
   WDR();
   
   //slot_address = 10;
   mod_address = moduleAddress(slot_address);
   DATA_SETUP();
   CANinit();
   
   CAN_TX;
   
 while(1){

    wait(300);
	
	WDR();
	
	Astatus = CS8416_READ_LOCK_ALL();
	Astatus = INVERT_DATA(Astatus);
	
	Emb_Astatus = ALTERA_BUFFER_in[34];
	Emb_Astatus = Emb_Astatus << 8;
	Emb_Astatus = Emb_Astatus | ALTERA_BUFFER_in[35];
	
	WDR();
	
	ALTERA_read_write();
	
	WDR();
	
	READ_GS1559_STATUS();
	PROCESS_SDI_LOCK_STATUS();
	
	lock31 = (ALTERA_BUFFER_in[0] & BIT5) >> 5;
	
	WDR();
	
	PROCESS_AUDIO_INFORMATION();
	REFRESH_LEDS();							       // refresh the front panel leds
	
	WDR();
	
	CAN_FUNCTIONS();
	
	WDR();
	
	if (save_settings){
	   save_settings = NO;
	   }
	}
}

