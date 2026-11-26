//ICC-AVR V7 
// Target : AT90CAN128 VIA ATMEGA128 WIZARD
// Crystal: 8.0000Mhz
// PRODUCT: OPEN GEAR (M6204A)
// DATE: AUGUST 21, 2007
// VERSION: PROTOTYPE

//#include <iom128v.h>
#include <ioCAN128v.h>
#include <macros.h>
#include "common.h"
#include "M6204.h"
#include "CANmsg.h"
#include "paramdef.h"
#include "OpenGear.h"
#include "ADC.h"
#include "CAN.h"
#include "gennum.h"
#include "altera.h"
#include "Dashboard.h"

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
unsigned char emb_aes1=AES_AUDIO, emb_aes2=AES_AUDIO, emb_aes3=AES_AUDIO, emb_aes4=AES_AUDIO, emb_aes5=AES_AUDIO, emb_aes6=AES_AUDIO, emb_aes7=AES_AUDIO, emb_aes8=AES_AUDIO;

unsigned char mod_address = 0;

unsigned char slot_address = 0, pslot_address = 0;
extern unsigned char sdi_format, aes1_lock, aes2_lock, aes3_lock, aes4_lock;
unsigned char Dolby_card_installed = NO;

#define COUNT_MAX 	200
unsigned char count = 0;

unsigned char gpi1_active, gpi2_active;
unsigned char gpi2_pressed, gpi2_release;
unsigned char gpi2_counter;
unsigned char gpi1_status, pgpi1_status;
unsigned char gpi2_status, pgpi2_status;
unsigned char default_option = NO;

extern unsigned char Astatus;
//unsigned int Emb_Astatus;

extern unsigned char board_revision;
extern unsigned char save_settings;
 
unsigned char group1_mux_detect;
unsigned char sd_fifo_full;
unsigned char hd_group1_mux_detect;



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
unsigned int INVERT_INT_DATA(unsigned int data);
unsigned char INVERT_DATA(unsigned char data);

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
 DDRB  = 0x7F;
 
 PORTC = 0xFF;		//Altera 8 through 15
 DDRC  = 0x00;
 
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
unsigned int INVERT_INT_DATA(unsigned int data)
{
 unsigned int i;
 
 i = data ^ 0xFFFF;				   //invert data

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
/**************************************************************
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
 else if (smpte){
 	HD_LED_OFF;
	ERROR_LED_OFF;
	SD_LED_ON;
	}
 else{
 	HD_LED_OFF;
	SD_LED_OFF;
	ERROR_LED_ON;
	}

/* if (aes_lock1 == YES)
 	AES_LED1_ON;
 else
    AES_LED1_OFF;
	
 if (aes_lock2 == YES)
 	AES_LED2_ON;
 else
    AES_LED2_OFF;
*/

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
		
 if ((emb_aes1_cha == EMB_AUDIO)||(emb_aes2_cha == EMB_AUDIO)||(emb_aes3_cha == EMB_AUDIO)||(emb_aes4_cha == EMB_AUDIO)||(emb_aes5_cha == EMB_AUDIO)||(emb_aes6_cha == EMB_AUDIO)||(emb_aes7_cha == EMB_AUDIO)||(emb_aes8_cha == EMB_AUDIO))
 	CASCADE_LED_ON;
 else
 	 CASCADE_LED_OFF;
 
if (sdi_format == HD_FORMAT){ 
 if ((audio_group_detect & BIT0) != 0){
 	if (emb_aes1_compressed){
	   if (emb_aes1_format == PC_DOLBY_AC3)
	   	  aes_lock1 = DOLBY_AC3;
	   else if (emb_aes1_format == PC_DOLBY_E)
	   	  aes_lock1 = DOLBY_E;
	   else
	   	  aes_lock1 = COMPRESSED;
	   }
	else
		aes_lock1 = PCM;
	
	if (emb_aes2_compressed){
	   if (emb_aes2_format == PC_DOLBY_AC3)
	   	  aes_lock2 = DOLBY_AC3;
	   else if (emb_aes2_format == PC_DOLBY_E)
	   		aes_lock2 = DOLBY_E;
	   else
	   	   aes_lock2 = COMPRESSED;
	   }
	else
		aes_lock2 = PCM;
	
	//AES1_LED_ON;
	}
 else{
    aes_lock1 = NO_LOCK;
	aes_lock2 = NO_LOCK;
	//AES1_LED_OFF;
	}
 
 if ((audio_group_detect & BIT1) != 0){
 	if (emb_aes3_compressed){
	   if (emb_aes3_format == PC_DOLBY_AC3)
	   	  aes_lock3 = DOLBY_AC3;
	   else if (emb_aes3_format == PC_DOLBY_E)
	   	  aes_lock3 = DOLBY_E;
	   else
	   	  aes_lock3 = COMPRESSED;
	   }
	else
	   aes_lock3 = PCM;
	   
	
	if (emb_aes4_compressed){
	   if (emb_aes4_format == PC_DOLBY_AC3)
	   	  aes_lock4 = DOLBY_AC3;
	   else if (emb_aes4_format == PC_DOLBY_E)
	   		aes_lock4 = DOLBY_E;
	   else
	   	   aes_lock4 = COMPRESSED;
	   }
	else
		aes_lock4 = PCM;
	
	//AES2_LED_ON;
	}
 else{
    aes_lock3 = NO_LOCK;
	aes_lock4 = NO_LOCK;
	//AES2_LED_OFF;
	}
 
 if ((audio_group_detect & BIT2) != 0){
 	if (emb_aes5_compressed){
	   if (emb_aes5_format == PC_DOLBY_AC3)
	   	  aes_lock5 = DOLBY_AC3;
	   else if (emb_aes5_format == PC_DOLBY_E)
	   		aes_lock5 = DOLBY_E;
	   else
	   	   aes_lock5 = COMPRESSED;
	   }
	else
		aes_lock5 = PCM;
		
	if (emb_aes6_compressed){
	   if (emb_aes6_format == PC_DOLBY_AC3)
	   	  aes_lock6 = DOLBY_AC3;
	   else if (emb_aes6_format == PC_DOLBY_E)
	   		aes_lock6 = DOLBY_E;
	   else
	   	   aes_lock6 = COMPRESSED;
	   }
	else
	   aes_lock6 = PCM;
	   
	//AES3_LED_ON;
	}
 else{
    aes_lock5 = NO_LOCK;
	aes_lock6 = NO_LOCK;
	//AES3_LED_OFF;
	}

 if ((audio_group_detect & BIT3) != 0){
 	if (emb_aes7_compressed){
	   if (emb_aes7_format == PC_DOLBY_AC3)
	   	  aes_lock7 = DOLBY_AC3;
	   else if (emb_aes7_format == PC_DOLBY_E)
	   		aes_lock7 = DOLBY_E;
	   else
	   	   aes_lock7 = COMPRESSED;
	   }
	else
		aes_lock7 = PCM;
		
	if (emb_aes8_compressed){
	   if (emb_aes8_format == PC_DOLBY_AC3)
	   	  aes_lock8 = DOLBY_AC3;
	   else if (emb_aes8_format == PC_DOLBY_E)
	   		aes_lock8 = DOLBY_E;
	   else
	   	   aes_lock8 = COMPRESSED;
	   }
	else
	   aes_lock8 = PCM;
	   
	//AES4_LED_ON;
	}
 else{
    aes_lock7 = NO_LOCK;
	aes_lock8 = NO_LOCK;
	//AES4_LED_OFF;
	}
 }
else{
/*
  if ((INVERT_INT_DATA(Emb_Astatus) & (0x0003)) != 0){
  	 if (emb_aes1_compressed){
	   if (emb_aes1_format == PC_DOLBY_AC3)
	   	  aes_lock1 = DOLBY_AC3;
	   else if (emb_aes1_format == PC_DOLBY_E)
	   	  aes_lock1 = DOLBY_E;
	   else
	   	  aes_lock1 = COMPRESSED;
	   }
	else
		aes_lock1 = PCM;
	
	 aes1_chact = AES1_ACTIVE;
	 }
  else{
  	 aes_lock1 = NO;
	 aes1_chact = NO;
	 }
  
  if ((INVERT_INT_DATA(Emb_Astatus) & (0x000C)) != 0){
  	 if (emb_aes2_compressed){
	   if (emb_aes2_format == PC_DOLBY_AC3)
	   	  aes_lock2 = DOLBY_AC3;
	   else if (emb_aes1_format == PC_DOLBY_E)
	   	  aes_lock2 = DOLBY_E;
	   else
	   	  aes_lock2 = COMPRESSED;
	   }
	else
		aes_lock2 = PCM;
	
	aes2_chact = AES2_ACTIVE;
	 
	}
  else{
  	 aes_lock2 = NO;
	 aes2_chact = NO;
	 }
  
  if ((INVERT_INT_DATA(Emb_Astatus) & (0x0030)) != 0){
  	 if (emb_aes3_compressed){
	   if (emb_aes3_format == PC_DOLBY_AC3)
	   	  aes_lock3 = DOLBY_AC3;
	   else if (emb_aes3_format == PC_DOLBY_E)
	   	  aes_lock3 = DOLBY_E;
	   else
	   	  aes_lock3 = COMPRESSED;
	   }
	else
		aes_lock3 = PCM;
	
	aes3_chact = AES3_ACTIVE;
	}
  else{
  	 aes_lock3 = NO;
	 aes3_chact = NO;
	 }
  
  if ((INVERT_INT_DATA(Emb_Astatus) & (0x00C0)) != 0){
  	 if (emb_aes4_compressed){
	   if (emb_aes4_format == PC_DOLBY_AC3)
	   	  aes_lock4 = DOLBY_AC3;
	   else if (emb_aes4_format == PC_DOLBY_E)
	   	  aes_lock4 = DOLBY_E;
	   else
	   	  aes_lock4 = COMPRESSED;
	   }
	else
		aes_lock4 = PCM;
	
	aes4_chact = AES4_ACTIVE;
		
	}
  else{
  	 aes_lock4 = NO;
	 aes4_chact = NO;
	 }
  
  if ((INVERT_INT_DATA(Emb_Astatus) & (0x0300)) != 0){
  	 if (emb_aes5_compressed){
	   if (emb_aes5_format == PC_DOLBY_AC3)
	   	  aes_lock5 = DOLBY_AC3;
	   else if (emb_aes5_format == PC_DOLBY_E)
	   	  aes_lock5 = DOLBY_E;
	   else
	   	  aes_lock5 = COMPRESSED;
	   }
	else
		aes_lock5 = PCM;
	}
  else
  	 aes_lock5 = NO;
  
  if ((INVERT_INT_DATA(Emb_Astatus) & (0x0C00)) != 0){
  	 if (emb_aes6_compressed){
	   if (emb_aes6_format == PC_DOLBY_AC3)
	   	  aes_lock6 = DOLBY_AC3;
	   else if (emb_aes6_format == PC_DOLBY_E)
	   	  aes_lock6 = DOLBY_E;
	   else
	   	  aes_lock6 = COMPRESSED;
	   }
	else
		aes_lock6 = PCM;
	}
  else
  	 aes_lock6 = NO;
  
  if ((INVERT_INT_DATA(Emb_Astatus) & (0x3000)) != 0){
    if (emb_aes7_compressed){
	   if (emb_aes7_format == PC_DOLBY_AC3)
	   	  aes_lock7 = DOLBY_AC3;
	   else if (emb_aes7_format == PC_DOLBY_E)
	   	  aes_lock7 = DOLBY_E;
	   else
	   	  aes_lock7 = COMPRESSED;
	   }
	else
		aes_lock7 = PCM;
	}
  else
  	 aes_lock7 = NO;
  
  if ((INVERT_INT_DATA(Emb_Astatus) & (0xC000)) != 0){
  	if (emb_aes8_compressed){
	   if (emb_aes8_format == PC_DOLBY_AC3)
	   	  aes_lock8 = DOLBY_AC3;
	   else if (emb_aes8_format == PC_DOLBY_E)
	   	  aes_lock8 = DOLBY_E;
	   else
	   	  aes_lock8 = COMPRESSED;
	   }
	else
		aes_lock8 = PCM;
	}
  else
  	 aes_lock8 = NO;
  */
  
 if ((INVERT_INT_DATA(Emb_Astatus) & (0x0003)) == 0){
  	 if (emb_aes1_compressed){
	   if (emb_aes1_format == PC_DOLBY_AC3)
	   	  aes_lock1 = DOLBY_AC3;
	   else if (emb_aes1_format == PC_DOLBY_E)
	   	  aes_lock1 = DOLBY_E;
	   else
	   	  aes_lock1 = COMPRESSED;
	   }
	else
		aes_lock1 = PCM;
	
	 aes1_chact = AES1_ACTIVE;
	 }
  else{
  	 aes_lock1 = NO;
	 aes1_chact = NO;
	 }
  
  if ((INVERT_INT_DATA(Emb_Astatus) & (0x000C)) == 0){
  	 if (emb_aes2_compressed){
	   if (emb_aes2_format == PC_DOLBY_AC3)
	   	  aes_lock2 = DOLBY_AC3;
	   else if (emb_aes2_format == PC_DOLBY_E)
	   	  aes_lock2 = DOLBY_E;
	   else
	   	  aes_lock2 = COMPRESSED;
	   }
	else
		aes_lock2 = PCM;
	
	aes2_chact = AES2_ACTIVE;
	 
	}
  else{
  	 aes_lock2 = NO;
	 aes2_chact = NO;
	 }
  
  if ((INVERT_INT_DATA(Emb_Astatus) & (0x0030)) == 0){
  	 if (emb_aes3_compressed){
	   if (emb_aes3_format == PC_DOLBY_AC3)
	   	  aes_lock3 = DOLBY_AC3;
	   else if (emb_aes3_format == PC_DOLBY_E)
	   	  aes_lock3 = DOLBY_E;
	   else
	   	  aes_lock3 = COMPRESSED;
	   }
	else
		aes_lock3 = PCM;
	
	aes3_chact = AES3_ACTIVE;
	}
  else{
  	 aes_lock3 = NO;
	 aes3_chact = NO;
	 }
  
  if ((INVERT_INT_DATA(Emb_Astatus) & (0x00C0)) == 0){
  	 if (emb_aes4_compressed){
	   if (emb_aes4_format == PC_DOLBY_AC3)
	   	  aes_lock4 = DOLBY_AC3;
	   else if (emb_aes4_format == PC_DOLBY_E)
	   	  aes_lock4 = DOLBY_E;
	   else
	   	  aes_lock4 = COMPRESSED;
	   }
	else
		aes_lock4 = PCM;
	
	aes4_chact = AES4_ACTIVE;
		
	}
  else{
  	 aes_lock4 = NO;
	 aes4_chact = NO;
	 }
  
  if ((INVERT_INT_DATA(Emb_Astatus) & (0x0300)) == 0){
  	 if (emb_aes5_compressed){
	   if (emb_aes5_format == PC_DOLBY_AC3)
	   	  aes_lock5 = DOLBY_AC3;
	   else if (emb_aes5_format == PC_DOLBY_E)
	   	  aes_lock5 = DOLBY_E;
	   else
	   	  aes_lock5 = COMPRESSED;
	   }
	else
		aes_lock5 = PCM;
	
	aes5_chact = AES5_ACTIVE;
	}
  else{
  	 aes_lock5 = NO;
	 aes5_chact = NO;
	 }
  
  if ((INVERT_INT_DATA(Emb_Astatus) & (0x0C00)) == 0){
  	 if (emb_aes6_compressed){
	   if (emb_aes6_format == PC_DOLBY_AC3)
	   	  aes_lock6 = DOLBY_AC3;
	   else if (emb_aes6_format == PC_DOLBY_E)
	   	  aes_lock6 = DOLBY_E;
	   else
	   	  aes_lock6 = COMPRESSED;
	   }
	else
		aes_lock6 = PCM;
	
	aes6_chact = AES6_ACTIVE;
	
	}
  else{
  	 aes_lock6 = NO;
	 aes6_chact = NO;
	 }
  
  if ((INVERT_INT_DATA(Emb_Astatus) & (0x3000)) == 0){
    if (emb_aes7_compressed){
	   if (emb_aes7_format == PC_DOLBY_AC3)
	   	  aes_lock7 = DOLBY_AC3;
	   else if (emb_aes7_format == PC_DOLBY_E)
	   	  aes_lock7 = DOLBY_E;
	   else
	   	  aes_lock7 = COMPRESSED;
	   }
	else
		aes_lock7 = PCM;
	
	aes7_chact = AES7_ACTIVE;
	
	}
  else{
  	 aes_lock7 = NO;
	 aes7_chact = NO;
	 }
  
  if ((INVERT_INT_DATA(Emb_Astatus) & (0xC000)) == 0){
  	if (emb_aes8_compressed){
	   if (emb_aes8_format == PC_DOLBY_AC3)
	   	  aes_lock8 = DOLBY_AC3;
	   else if (emb_aes8_format == PC_DOLBY_E)
	   	  aes_lock8 = DOLBY_E;
	   else
	   	  aes_lock8 = COMPRESSED;
	   }
	else
		aes_lock8 = PCM;
	
	aes8_chact = AES8_ACTIVE;
	
	}
  else{
  	 aes_lock8 = NO;
	 aes8_chact = NO;
	 }
  
  }
 

// if (vanc_detected)
// 	METADATA_LED_ON;
// else
//  	METADATA_LED_OFF;

  
 
}
/*************************************************************************/
void PROCESS_AUDIO_INFORMATION(void)
{
 if ((Astatus & BIT0) != 0){  //AES 1 LOCKED
 	//aes1_lock = YES;
	if (aes1_compressed){
	   if (aes1_format == PC_DOLBY_AC3)
	   	  aes1_lock = DOLBY_AC3;
	   else if (aes1_format == PC_DOLBY_E)
	   	  aes1_lock = DOLBY_E;
	   else
	   	  aes1_lock = COMPRESSED;
	   }
	else
		aes1_lock = PCM;
	}
 else
    aes1_lock = NO;
 
 if ((Astatus & BIT1) != 0){  //AES 2 LOCKED
 	if (aes2_compressed){
	   if (aes2_format == PC_DOLBY_AC3)
	   	  aes2_lock = DOLBY_AC3;
	   else if (aes2_format == PC_DOLBY_E)
	   	  aes2_lock = DOLBY_E;
	   else
	   	  aes2_lock = COMPRESSED;
	   }
	else
		aes2_lock = PCM;
	}
 else
    aes2_lock = NO;
 
 if ((Astatus & BIT2) != 0){  //AES 3 LOCKED
 	if (aes3_compressed){
	   if (aes3_format == PC_DOLBY_AC3)
	   	  aes3_lock = DOLBY_AC3;
	   else if (aes3_format == PC_DOLBY_E)
	   	  aes3_lock = DOLBY_E;
	   else
	   	  aes3_lock = COMPRESSED;
	   }
	else
		aes3_lock = PCM;
	}
 else
    aes3_lock = NO;

 if ((Astatus & BIT3) != 0){  //AES 4 LOCKED
 	if (aes4_compressed){
	   if (aes4_format == PC_DOLBY_AC3)
	   	  aes4_lock = DOLBY_AC3;
	   else if (aes4_format == PC_DOLBY_E)
	   	  aes4_lock = DOLBY_E;
	   else
	   	  aes4_lock = COMPRESSED;
	   }
	else
		aes4_lock = PCM;
	}
 else
    aes4_lock = NO;

 if ((Astatus & BIT4) != 0){  //AES 5 LOCKED
 	if (aes5_compressed){
	   if (aes5_format == PC_DOLBY_AC3)
	   	  aes5_lock = DOLBY_AC3;
	   else if (aes5_format == PC_DOLBY_E)
	   	  aes5_lock = DOLBY_E;
	   else
	   	  aes5_lock = COMPRESSED;
	   }
	else
		aes5_lock = PCM;
	}
 else
    aes5_lock = NO;

 if ((Astatus & BIT5) != 0){  //AES 6 LOCKED
 	if (aes6_compressed){
	   if (aes6_format == PC_DOLBY_AC3)
	   	  aes6_lock = DOLBY_AC3;
	   else if (aes6_format == PC_DOLBY_E)
	   	  aes6_lock = DOLBY_E;
	   else
	   	  aes6_lock = COMPRESSED;
	   }
	else
		aes6_lock = PCM;
	}
 else
    aes6_lock = NO;

 if ((Astatus & BIT6) != 0){  //AES 7 LOCKED
 	if (aes7_compressed){
	   if (aes7_format == PC_DOLBY_AC3)
	   	  aes7_lock = DOLBY_AC3;
	   else if (aes7_format == PC_DOLBY_E)
	   	  aes7_lock = DOLBY_E;
	   else
	   	  aes7_lock = COMPRESSED;
	   }
	else
		aes7_lock = PCM;
	}
 else
    aes7_lock = NO;

 if ((Astatus & BIT7) != 0){  //AES 8 LOCKED
 	if (aes8_compressed){
	   if (aes8_format == PC_DOLBY_AC3)
	   	  aes8_lock = DOLBY_AC3;
	   else if (aes8_format == PC_DOLBY_E)
	   	  aes8_lock = DOLBY_E;
	   else
	   	  aes8_lock = COMPRESSED;
	   }
	else
		aes8_lock = PCM;
	}
 else
    aes8_lock = NO;
 
 
}
/*********************************************************************/
// data = the current status of the REGISTER that contains the ALIGNMENT DATA
// returns the 1 if data is correct, 0 if incorrect
// e.g. ERROR=ALIGNMENT_CHECK();

unsigned char AUDIO_SYNC_CHECK(void)
{
 unsigned char i = 0;
 
 if (INVERT_DATA(Audio_sync_flag) == 0){
 	i = 0;
	audio_sync_error_checker = 0;
	audio_sync_error_counter_constant = AUDIO_SYNC_ERROR_COUNTER;
	} 	 				 
 else if (audio_sync_error_checker <= audio_sync_error_counter_constant)
 	audio_sync_error_checker++;
 else{
 	i = 1;					 // an error has occurred
	audio_sync_error_checker = 0;
	audio_sync_error_counter_constant = AUDIO_SYNC_ERROR_COUNTER;
	}
	
	
 return i;
}
/*********************************************************************/
// data = the current status of the REGISTER that contains the ALIGNMENT DATA
// returns the 1 if data is correct, 0 if incorrect
// e.g. ERROR=ALIGNMENT_CHECK();

unsigned char SD_CLOCK_PHASE_CHECK(void)
{
 unsigned char i = 0;
 unsigned char temp=1;
 
 if (((Emb_Astatus & BIT0) != 0) && ((SD_Astatus_clock_phase & BIT0) == 0))
 	temp = 0;
 if (((Emb_Astatus & BIT1) != 0) && ((SD_Astatus_clock_phase & BIT1) == 0))
 	temp = 0;
 if (((Emb_Astatus & BIT2) != 0) && ((SD_Astatus_clock_phase & BIT2) == 0))
 	temp = 0;
 if (((Emb_Astatus & BIT3) != 0) && ((SD_Astatus_clock_phase & BIT3) == 0))
 	temp = 0;
 if (((Emb_Astatus & BIT4) != 0) && ((SD_Astatus_clock_phase & BIT4) == 0))
 	temp = 0;
 if (((Emb_Astatus & BIT5) != 0) && ((SD_Astatus_clock_phase & BIT5) == 0))
 	temp = 0;
 if (((Emb_Astatus & BIT6) != 0) && ((SD_Astatus_clock_phase & BIT6) == 0))
 	temp = 0;
 if (((Emb_Astatus & BIT7) != 0) && ((SD_Astatus_clock_phase & BIT7) == 0))
 	temp = 0;
 
 	
 
 if (temp == 1){
 	i = 0;
	sd_clock_phase_error_checker = 0;
	sd_clock_phase_error_counter_constant = SD_CLOCK_PHASE_ERROR_COUNTER;
	} 	 				 
 else if (sd_clock_phase_error_checker <= sd_clock_phase_error_counter_constant)
 	sd_clock_phase_error_checker++;
 else{
 	i = 1;					 // an error has occurred
	sd_clock_phase_error_checker = 0;
	sd_clock_phase_error_counter_constant = SD_CLOCK_PHASE_ERROR_COUNTER;
	}
	
	
 return i;
}
/*****************************************************************
void ALTERA_SORT(void)
{
 unsigned char i = 0, j = 0, temp = 0, temp1 =0;
// int shift;
 
 // 32 BITS (REG 1)	  		RESERVED
 // Fitting 6 bit 'aes#_output' into 8 bit array ALTERA_BUFFER_out[#]
 ALTERA_BUFFER_out[0] = ((emb_aes1_chb & 0x03) << 6) | (emb_aes1_cha & 0x3F);
 ALTERA_BUFFER_out[1] = ((emb_aes2_cha & 0x0F) << 4) | ((emb_aes1_chb & 0x3C) >> 2);
 ALTERA_BUFFER_out[2] = ((emb_aes2_chb & 0x3F) << 2) | ((emb_aes2_cha & 0x30) >> 4);
 ALTERA_BUFFER_out[3] = ((emb_aes3_chb & 0x03) << 6) | (emb_aes3_cha & 0x3F);
 
 // 32 BITS (REG 2)	  	  	RESERVED
 ALTERA_BUFFER_out[4] = ((emb_aes4_cha & 0x0F) << 4) | ((emb_aes3_chb & 0x3C) >> 2);
 ALTERA_BUFFER_out[5] = ((emb_aes4_chb & 0x3F) << 2) | ((emb_aes4_cha & 0x30) >> 4);
 ALTERA_BUFFER_out[6] = ((emb_aes5_chb & 0x03) << 6) | (emb_aes5_cha & 0x3F);
 ALTERA_BUFFER_out[7] = ((emb_aes6_cha & 0x0F) << 4) | ((emb_aes5_chb & 0x3C) >> 2);

 // 32 BITS (REG 3)	  		RESERVED
 ALTERA_BUFFER_out[8] = ((emb_aes6_chb & 0x3F) << 2) | ((emb_aes6_cha & 0x30) >> 4);
 ALTERA_BUFFER_out[9] = ((emb_aes7_chb & 0x03) << 6) | (emb_aes7_cha & 0x3F);
 ALTERA_BUFFER_out[10] = ((emb_aes8_cha & 0x0F) << 4) | ((emb_aes7_chb & 0x3C) >> 2);
 ALTERA_BUFFER_out[11] = ((emb_aes8_chb & 0x3F) << 2) | ((emb_aes8_cha & 0x30) >> 4);
 
 // 32 BITS (REG 4)	  	  	RESERVED
 ALTERA_BUFFER_out[12] = number_of_groups;
 ALTERA_BUFFER_out[13] = 0;
 ALTERA_BUFFER_out[14] = 0;
 ALTERA_BUFFER_out[15] = ALIGNED_DATA;
 
 if (ALTERA_BUFFER_in[0] == ALIGNED_DATA){

	smpte = (ALTERA_BUFFER_in[1] & BIT7) >> 7;
 	if (smpte != NO_LOCK){
	   sd = (ALTERA_BUFFER_in[1] & BIT6) >> 6;
 	   hd = (ALTERA_BUFFER_in[1] & BIT5) >> 5;
 	   frame_rate_50 = (ALTERA_BUFFER_in[1] & BIT4) >> 4;
	   frame_rate_60 = (ALTERA_BUFFER_in[1] & BIT3) >> 3;
	   lock1080 = (ALTERA_BUFFER_in[1] & BIT2) >> 2;
	   lock720 = (ALTERA_BUFFER_in[1] & BIT1) >> 1;
	   lock525 = (ALTERA_BUFFER_in[1] & BIT0) >> 0;
	   lock625 = (ALTERA_BUFFER_in[0] & BIT7) >> 7;
	   lock60_5994 = (ALTERA_BUFFER_in[0] & BIT6) >> 6;

 	   audio_group_detect = (ALTERA_BUFFER_in[10] & (BIT3|BIT2|BIT1|BIT0));
	   group1_mux_detect = (ALTERA_BUFFER_in[10] & BIT7) >> 7;
	   
	   Emb_Astatus = ALTERA_BUFFER_in[11];
	   Emb_Astatus = Emb_Astatus << 8;
	   Emb_Astatus = Emb_Astatus | ALTERA_BUFFER_in[12];

	   SD_Astatus_clock_phase = ALTERA_BUFFER_in[13];
	   dip_switches = ALTERA_BUFFER_in[14];
	   
	   aes1_format = ALTERA_BUFFER_in[2] & (BIT2|BIT1|BIT0);
	   aes1_compressed = (ALTERA_BUFFER_in[2] & BIT3) >> 3;
	   aes2_format = (ALTERA_BUFFER_in[2] & (BIT6|BIT5|BIT4)) >> 4;
	   aes2_compressed = (ALTERA_BUFFER_in[2] & BIT7) >> 7;
	   aes3_format = ALTERA_BUFFER_in[3] & (BIT2|BIT1|BIT0);
	   aes3_compressed = (ALTERA_BUFFER_in[3] & BIT3) >> 3;
	   aes4_format = (ALTERA_BUFFER_in[3] & (BIT6|BIT5|BIT4)) >> 4;
	   aes4_compressed = (ALTERA_BUFFER_in[3] & BIT7) >> 7;
	   aes5_format = ALTERA_BUFFER_in[4] & (BIT2|BIT1|BIT0);
	   aes5_compressed = (ALTERA_BUFFER_in[4] & BIT3) >> 3;
	   aes6_format = (ALTERA_BUFFER_in[4] & (BIT6|BIT5|BIT4)) >> 4;
	   aes6_compressed = (ALTERA_BUFFER_in[4] & BIT7) >> 7;
	   aes7_format = ALTERA_BUFFER_in[5] & (BIT2|BIT1|BIT0);
	   aes7_compressed = (ALTERA_BUFFER_in[5] & BIT3) >> 3;
	   aes8_format = (ALTERA_BUFFER_in[5] & (BIT6|BIT5|BIT4)) >> 4;
	   aes8_compressed = (ALTERA_BUFFER_in[5] & BIT7) >> 7;
	   
	   emb_aes1_format = ALTERA_BUFFER_in[6] & (BIT2|BIT1|BIT0);
	   emb_aes1_compressed = (ALTERA_BUFFER_in[6] & BIT3) >> 3;
	   emb_aes2_format = (ALTERA_BUFFER_in[6] & (BIT6|BIT5|BIT4)) >> 4;
	   emb_aes2_compressed = (ALTERA_BUFFER_in[6] & BIT7) >> 7;
	   emb_aes3_format = ALTERA_BUFFER_in[7] & (BIT2|BIT1|BIT0);
	   emb_aes3_compressed = (ALTERA_BUFFER_in[7] & BIT3) >> 3;
	   emb_aes4_format = (ALTERA_BUFFER_in[7] & (BIT6|BIT5|BIT4)) >> 4;
	   emb_aes4_compressed = (ALTERA_BUFFER_in[7] & BIT7) >> 7;
	   emb_aes5_format = ALTERA_BUFFER_in[8] & (BIT2|BIT1|BIT0);
	   emb_aes5_compressed = (ALTERA_BUFFER_in[8] & BIT3) >> 3;
	   emb_aes6_format = (ALTERA_BUFFER_in[8] & (BIT6|BIT5|BIT4)) >> 4;
	   emb_aes6_compressed = (ALTERA_BUFFER_in[8] & BIT7) >> 7;
	   emb_aes7_format = ALTERA_BUFFER_in[9] & (BIT2|BIT1|BIT0);
	   emb_aes7_compressed = (ALTERA_BUFFER_in[9] & BIT3) >> 3;
	   emb_aes8_format = (ALTERA_BUFFER_in[9] & (BIT6|BIT5|BIT4)) >> 4;
	   emb_aes8_compressed = (ALTERA_BUFFER_in[9] & BIT7) >> 7;

#ifdef DEBUG	     
	   //sd_reset_only = YES;
	   if ((sd_audio_stable) && (INVERT_DATA(ALTERA_BUFFER_in[13]) & (aes1_chact|aes2_chact|aes3_chact|aes4_chact)) != 0){  
	   	  if ((reset_enable == NO) && (smpte) && (sdi_format == SD_FORMAT)){
	   	  	 reset_enable = YES;
		  	 sd_reset_only = NO;
		  	 }
	   	  }
#endif		  
#ifdef M6205CE
	   error1 = AUDIO_SYNC_CHECK();
	   if ((sd_audio_stable) && (error1 == YES)){  //TDM Sync error
	   	  reset_enable = YES;
	  	  error1 = NO;
	  	  sd_reset_only = NO;
		  }

	   if (dolby_card_active == 2){
	   	  DOLBY_DECODER_STATUS();
	   	  DOLBY_CAT552_AUDIO_ERROR_CHECK();
		  }
#endif
#ifdef DEBUG	   
	   if ((sd_audio_stable) && (sd_fifo_full)){
	   	  if ((reset_enable == NO) && (sdi_format == SD_FORMAT))
	   	  	 reset_enable = YES;
	   	  }
	   if ((sd_audio_stable) && (group1_mux_detect == 0)){
     	  if ((reset_enable == NO) && (sdi_format == SD_FORMAT))
	   	  	 reset_enable = YES;
	   	  }
	
	   if (sdi_change){
	   	  if (reset_enable == NO)
	   	  	 reset_enable = YES;
	   	  sdi_change = NO;
		  }
#endif	
#ifndef  DEBUG
		 SD_RESET_INACTIVE;
#endif		 
	   }
	else{
#ifdef GPI_ENABLED
   	   gpi = (ALTERA_BUFFER_in[28] & (BIT1|BIT0));
#endif
	   
//	   dolby_card_active = 0;
	   sd = 0;
 	   hd = 0;
 	   frame_rate_50 = 0;
	   frame_rate_60 = 0;
	   lock1080 = 0;
	   lock720 = 0;
	   lock525 = 0;
	   lock625 = 0;
	   lock60_5994 = 0;
	   vanc_detected = 0;
	   line_number_MSB = 0;
	   line_number_LSB = 0;
	   audio_group_detect = 0;
	   aes1_format = 0;
	   aes2_format = 0;
	   aes1_compressed = 0;
	   aes2_compressed = 0;
	   aes3_format = 0;
	   aes4_format = 0;
	   aes3_compressed = 0;
	   aes4_compressed = 0;
	   aes5_format = 0;
	   aes6_format = 0;
	   aes5_compressed = 0;
	   aes6_compressed = 0;
	   aes7_format = 0;
	   aes8_format = 0;
	   aes7_compressed = 0;
	   aes8_compressed = 0;
	   Audio_sync_flag = 0;
 	   SD_Astatus_clock_phase = 0; 
	   Emb_Astatus = 0;
	   //psmpte = NO_LOCK;
#ifdef DEBUG
	   SD_RESET_ACTIVE;	  //while no sdi input keep sd in reset
#endif
#ifndef DEBUG
	   SD_RESET_INACTIVE;	  //while no sdi input keep sd in reset
#endif
	   
	   sd_audio_stable_counter = SD_AUDIO_STABLE_COUNTER_CONSTANT;
	   sd_audio_stable = NO;
	   
	   emb_aes1_format = 0;
	   emb_aes1_compressed = 0;
	   emb_aes2_format = 0;
	   emb_aes2_compressed = 0;
	   emb_aes3_format = 0;
	   emb_aes3_compressed = 0;
	   emb_aes4_format = 0;
	   emb_aes4_compressed = 0;
	   emb_aes5_format = 0;
	   emb_aes5_compressed = 0;
	   emb_aes6_format = 0;
	   emb_aes6_compressed = 0;
	   emb_aes7_format = 0;
	   emb_aes7_compressed = 0;
	   emb_aes8_format = 0;
	   emb_aes8_compressed = 0;
	  
	   }
	}
  else
  	 NOP();
	 
}
*/
/*****************************************************************/
void ALTERA_SORT(void)
{
 unsigned char i = 0, j = 0, temp = 0, temp1 =0;
// int shift;
 number_of_groups = 3;
 
 if (emb_aes1_cha == AES_AUDIO){
 	if (auto_src[0] == YES){
	   if (aes1_lock > PCM)
	   	  emb_aes1 = AES_AUDIO;
	   else
	   	   emb_aes1 = SRC_AUDIO;
	   }
	else{
	   emb_aes1 = AES_AUDIO;
	   } 
	}
 else
	emb_aes1 = emb_aes1_cha;

 if (emb_aes2_cha == AES_AUDIO){
 	if (auto_src[1] == YES){
	   if (aes2_lock > PCM)
	   	  emb_aes2 = AES_AUDIO;
	   else
	   	   emb_aes2 = SRC_AUDIO;
	   }
	else{
	   emb_aes2 = AES_AUDIO;
	   }
	}
else
	emb_aes2 = emb_aes2_cha;

 if (emb_aes3_cha == AES_AUDIO){
 	if (auto_src[2] == YES){
	   if (aes3_lock > PCM)
	   	  emb_aes3 = AES_AUDIO;
	   else
	   	   emb_aes3 = SRC_AUDIO;
	   }
	else{
	   emb_aes3 = AES_AUDIO;
	   }
	}
 else
	emb_aes3 = emb_aes3_cha;

 if (emb_aes4_cha == AES_AUDIO){
 	if (auto_src[3] == YES){
	   if (aes4_lock > PCM)
	   	  emb_aes4 = AES_AUDIO;
	   else
	   	   emb_aes4 = SRC_AUDIO;
	   }
	else{
	   emb_aes4 = AES_AUDIO;
	   } 
	}
else
	emb_aes4 = emb_aes4_cha;

 if (emb_aes5_cha == AES_AUDIO){
 	if (auto_src[4] == YES){
	   if (aes5_lock > PCM)
	   	  emb_aes5 = AES_AUDIO;
	   else
	   	   emb_aes5 = SRC_AUDIO;
	   }
	else{
	   emb_aes5 = AES_AUDIO;
	   } 
	}
 else
	emb_aes5 = emb_aes5_cha;

 if (emb_aes6_cha == AES_AUDIO){
 	if (auto_src[5] == YES){
	   if (aes6_lock > PCM)
	   	  emb_aes6 = AES_AUDIO;
	   else
	   	   emb_aes6 = SRC_AUDIO;
	   }
	else{
	   emb_aes6 = AES_AUDIO;
	   } 
	}
 else
	emb_aes6 = emb_aes6_cha;

 if (emb_aes7_cha == AES_AUDIO){
 	if (auto_src[6] == YES){
	   if (aes7_lock > PCM)
	   	  emb_aes7 = AES_AUDIO;
	   else
	   	   emb_aes7 = SRC_AUDIO;
	   }
	else{
	   emb_aes7 = AES_AUDIO;
	   }
	}
 else
	emb_aes7 = emb_aes7_cha;

 if (emb_aes8_cha == AES_AUDIO){
 	if (auto_src[7] == YES){
	   if (aes8_lock > PCM)
	   	  emb_aes8 = AES_AUDIO;
	   else
	   	   emb_aes8 = SRC_AUDIO;
	   }
	else{
	  emb_aes8 = AES_AUDIO;
	  } 
	}
 else
	emb_aes8 = emb_aes8_cha;

	
 // 32 BITS (REG 1)	  		RESERVED
 // Fitting 6 bit 'aes#_output' into 8 bit array ALTERA_BUFFER_out[#]
 ALTERA_BUFFER_out[0] = ((emb_aes4 & 0x03) << 6) | ((emb_aes3 & 0x3) << 4) |((emb_aes2 & 0x03) << 2) | (emb_aes1 & 0x03);
 ALTERA_BUFFER_out[1] = ((emb_aes8 & 0x03) << 6) | ((emb_aes7 & 0x3) << 4) |((emb_aes6 & 0x03) << 2) | (emb_aes5 & 0x03);
 ALTERA_BUFFER_out[2] = 0;
 ALTERA_BUFFER_out[3] = 0;
 
 // 32 BITS (REG 2)	  	  	RESERVED
 ALTERA_BUFFER_out[4] = 0;
 ALTERA_BUFFER_out[5] = 0;
 ALTERA_BUFFER_out[6] = 0;
 ALTERA_BUFFER_out[7] = 0;

 // 32 BITS (REG 3)	  		RESERVED
 ALTERA_BUFFER_out[8] = 0;
 ALTERA_BUFFER_out[9] = 0;
 ALTERA_BUFFER_out[10] = 0;
 ALTERA_BUFFER_out[11] = 0;
 
 // 32 BITS (REG 4)	  	  	RESERVED
 ALTERA_BUFFER_out[12] = number_of_groups;
 ALTERA_BUFFER_out[13] = 0;
 ALTERA_BUFFER_out[14] = (swap << 7)|(1<<6);
 ALTERA_BUFFER_out[15] = ALIGNED_DATA;
 
 if (ALTERA_BUFFER_in[15] == ALIGNED_DATA){
 	count = 0;
	smpte = (ALTERA_BUFFER_in[1] & BIT7) >> 7;
 	if (smpte != NO_LOCK){
	   sd = (ALTERA_BUFFER_in[1] & BIT6) >> 6;
 	   hd = (ALTERA_BUFFER_in[1] & BIT5) >> 5;
 	   frame_rate_50 = (ALTERA_BUFFER_in[1] & BIT4) >> 4;
	   frame_rate_60 = (ALTERA_BUFFER_in[1] & BIT3) >> 3;
	   lock1080 = (ALTERA_BUFFER_in[1] & BIT2) >> 2;
	   lock720 = (ALTERA_BUFFER_in[1] & BIT1) >> 1;
	   lock525 = (ALTERA_BUFFER_in[1] & BIT0) >> 0;
	   lock625 = (ALTERA_BUFFER_in[0] & BIT7) >> 7;
	   lock60_5994 = (ALTERA_BUFFER_in[0] & BIT6) >> 6;

 	   audio_group_detect = (ALTERA_BUFFER_in[10] & (BIT3|BIT2|BIT1|BIT0));
	   group1_mux_detect = (ALTERA_BUFFER_in[10] & BIT7) >> 7;
	   hd_group1_mux_detect = (ALTERA_BUFFER_in[10] & BIT6) >> 6;
	   //hd_audio_stable_flag = (ALTERA_BUFFER_in[10] & BIT5) >> 5;
	   hd_audio_stable_flag = 1;
	   
	   Emb_Astatus = ALTERA_BUFFER_in[12];
	   Emb_Astatus = Emb_Astatus << 8;
	   Emb_Astatus = Emb_Astatus | ALTERA_BUFFER_in[11];

	   SD_Astatus_clock_phase = ALTERA_BUFFER_in[13];
	   //dip_switches = ALTERA_BUFFER_in[14];
	   
	   aes1_format = ALTERA_BUFFER_in[2] & (BIT2|BIT1|BIT0);
	   aes1_compressed = (ALTERA_BUFFER_in[2] & BIT3) >> 3;
	   aes2_format = (ALTERA_BUFFER_in[2] & (BIT6|BIT5|BIT4)) >> 4;
	   aes2_compressed = (ALTERA_BUFFER_in[2] & BIT7) >> 7;
	   aes3_format = ALTERA_BUFFER_in[3] & (BIT2|BIT1|BIT0);
	   aes3_compressed = (ALTERA_BUFFER_in[3] & BIT3) >> 3;
	   aes4_format = (ALTERA_BUFFER_in[3] & (BIT6|BIT5|BIT4)) >> 4;
	   aes4_compressed = (ALTERA_BUFFER_in[3] & BIT7) >> 7;
	   aes5_format = ALTERA_BUFFER_in[4] & (BIT2|BIT1|BIT0);
	   aes5_compressed = (ALTERA_BUFFER_in[4] & BIT3) >> 3;
	   aes6_format = (ALTERA_BUFFER_in[4] & (BIT6|BIT5|BIT4)) >> 4;
	   aes6_compressed = (ALTERA_BUFFER_in[4] & BIT7) >> 7;
	   aes7_format = ALTERA_BUFFER_in[5] & (BIT2|BIT1|BIT0);
	   aes7_compressed = (ALTERA_BUFFER_in[5] & BIT3) >> 3;
	   aes8_format = (ALTERA_BUFFER_in[5] & (BIT6|BIT5|BIT4)) >> 4;
	   aes8_compressed = (ALTERA_BUFFER_in[5] & BIT7) >> 7;
	   
	   emb_aes1_format = ALTERA_BUFFER_in[6] & (BIT2|BIT1|BIT0);
	   emb_aes1_compressed = (ALTERA_BUFFER_in[6] & BIT3) >> 3;
	   emb_aes2_format = (ALTERA_BUFFER_in[6] & (BIT6|BIT5|BIT4)) >> 4;
	   emb_aes2_compressed = (ALTERA_BUFFER_in[6] & BIT7) >> 7;
	   emb_aes3_format = ALTERA_BUFFER_in[7] & (BIT2|BIT1|BIT0);
	   emb_aes3_compressed = (ALTERA_BUFFER_in[7] & BIT3) >> 3;
	   emb_aes4_format = (ALTERA_BUFFER_in[7] & (BIT6|BIT5|BIT4)) >> 4;
	   emb_aes4_compressed = (ALTERA_BUFFER_in[7] & BIT7) >> 7;
	   emb_aes5_format = ALTERA_BUFFER_in[8] & (BIT2|BIT1|BIT0);
	   emb_aes5_compressed = (ALTERA_BUFFER_in[8] & BIT3) >> 3;
	   emb_aes6_format = (ALTERA_BUFFER_in[8] & (BIT6|BIT5|BIT4)) >> 4;
	   emb_aes6_compressed = (ALTERA_BUFFER_in[8] & BIT7) >> 7;
	   emb_aes7_format = ALTERA_BUFFER_in[9] & (BIT2|BIT1|BIT0);
	   emb_aes7_compressed = (ALTERA_BUFFER_in[9] & BIT3) >> 3;
	   emb_aes8_format = (ALTERA_BUFFER_in[9] & (BIT6|BIT5|BIT4)) >> 4;
	   emb_aes8_compressed = (ALTERA_BUFFER_in[9] & BIT7) >> 7;

	   if ((reset_active == NO) && (sdi_format == SD_FORMAT) && (sd_audio_stable)){
	   	  reset_enable = NO;
		  reset_counter = RESET_VECTOR_CONSTANT;
	  	  }
		  
//#ifdef DEBUG	     
	   //sd_reset_only = YES;
	   if ((sd_audio_stable) && (INVERT_DATA(ALTERA_BUFFER_in[13]) & (aes1_chact|aes2_chact|aes3_chact|aes4_chact|aes5_chact|aes6_chact|aes7_chact|aes8_chact)) != 0){  
	   	  if ((reset_enable == NO) && (smpte) && (sdi_format == SD_FORMAT)){
	   	  	 reset_enable = YES;
		  	 sd_reset_only = NO;
		  	 }
	   	  }
//#endif		  
#ifdef M6205CE
	   error1 = AUDIO_SYNC_CHECK();
	   if ((sd_audio_stable) && (error1 == YES)){  //TDM Sync error
	   	  reset_enable = YES;
	  	  error1 = NO;
	  	  sd_reset_only = NO;
		  }

	   if (dolby_card_active == 2){
	   	  DOLBY_DECODER_STATUS();
	   	  DOLBY_CAT552_AUDIO_ERROR_CHECK();
		  }
#endif
#ifdef DEBUG	   
	   if ((sd_audio_stable) && (sd_fifo_full)){
	   	  if ((reset_enable == NO) && (sdi_format == SD_FORMAT))
	   	  	 reset_enable = YES;
	   	  }
	   
#endif	
//#ifndef  DEBUG
//		 SD_RESET_INACTIVE;
//#endif		
	   if ((sd_audio_stable) && (group1_mux_detect == 0)){
     	  if ((reset_enable == NO) && (sdi_format == SD_FORMAT))
	   	  	 reset_enable = YES;
	   	  }
	   
	   if ((sd_audio_stable) && (hd_group1_mux_detect == 0)){
     	  if ((reset_enable == NO) && (sdi_format == HD_FORMAT))
	   	  	 reset_enable = YES;
	   	  }
	
	   if (sdi_change){
	   	  if (reset_enable == NO)
	   	  	 reset_enable = YES;
	   	  sdi_change = NO;
		  }
       
	     
	    if ((reset_enable == YES) && (reset_active == NO) && (swap == YES) && (sd_audio_stable) && (hd_group1_mux_detect == 1) && (sdi_format == HD_FORMAT)){
	  	 if ((hd_audio_stable == NO) && (hd_audio_counter != 0)){
   	  	 	if (hd_audio_stable_flag == YES){
		 	   if (hd_audio_stable_count <= (RESET_VECTOR_CONSTANT*20))
			   	  hd_audio_stable_count++;
			   else{
			      hd_audio_counter = 0;
				  hd_audio_stable = YES;
				  reset_enable = NO;
				  swap = NO;
				  }
			   }			      
		 	else{
		 	 	 if (hd_audio_unstable_count <= (1)){
			   	 	hd_audio_unstable_count++;
					hd_audio_stable_count = 0;
					}
		 		 else{
				 	  hd_audio_counter = 0;
			 	 	  reset_enable = YES;
					  reset_counter = RESET_VECTOR_CONSTANT;
			  		  }
	  		 	 }
		 	 }
	  	  else{
	  	 	  swap = NO;
		 	  hd_audio_counter = RESET_VECTOR_CONSTANT;
		 	  hd_audio_stable = YES;
			  reset_enable = NO;
			  reset_counter = RESET_VECTOR_CONSTANT;
			  hd_audio_stable_count = 0;
			  hd_audio_unstable_count = 0;
		 	  }
		  }
	   }
	else{
#ifdef GPI_ENABLED
   	   gpi = (ALTERA_BUFFER_in[28] & (BIT1|BIT0));
#endif
	   
//	   dolby_card_active = 0;
	   sd = 0;
 	   hd = 0;
 	   frame_rate_50 = 0;
	   frame_rate_60 = 0;
	   lock1080 = 0;
	   lock720 = 0;
	   lock525 = 0;
	   lock625 = 0;
	   lock60_5994 = 0;
	   vanc_detected = 0;
	   line_number_MSB = 0;
	   line_number_LSB = 0;
	   audio_group_detect = 0;
/*	   aes1_format = 0;
	   aes2_format = 0;
	   aes1_compressed = 0;
	   aes2_compressed = 0;
	   aes3_format = 0;
	   aes4_format = 0;
	   aes3_compressed = 0;
	   aes4_compressed = 0;
	   aes5_format = 0;
	   aes6_format = 0;
	   aes5_compressed = 0;
	   aes6_compressed = 0;
	   aes7_format = 0;
	   aes8_format = 0;
	   aes7_compressed = 0;
	   aes8_compressed = 0;
*/	   
	   aes1_format = ALTERA_BUFFER_in[2] & (BIT2|BIT1|BIT0);
	   aes1_compressed = (ALTERA_BUFFER_in[2] & BIT3) >> 3;
	   aes2_format = (ALTERA_BUFFER_in[2] & (BIT6|BIT5|BIT4)) >> 4;
	   aes2_compressed = (ALTERA_BUFFER_in[2] & BIT7) >> 7;
	   aes3_format = ALTERA_BUFFER_in[3] & (BIT2|BIT1|BIT0);
	   aes3_compressed = (ALTERA_BUFFER_in[3] & BIT3) >> 3;
	   aes4_format = (ALTERA_BUFFER_in[3] & (BIT6|BIT5|BIT4)) >> 4;
	   aes4_compressed = (ALTERA_BUFFER_in[3] & BIT7) >> 7;
	   aes5_format = ALTERA_BUFFER_in[4] & (BIT2|BIT1|BIT0);
	   aes5_compressed = (ALTERA_BUFFER_in[4] & BIT3) >> 3;
	   aes6_format = (ALTERA_BUFFER_in[4] & (BIT6|BIT5|BIT4)) >> 4;
	   aes6_compressed = (ALTERA_BUFFER_in[4] & BIT7) >> 7;
	   aes7_format = ALTERA_BUFFER_in[5] & (BIT2|BIT1|BIT0);
	   aes7_compressed = (ALTERA_BUFFER_in[5] & BIT3) >> 3;
	   aes8_format = (ALTERA_BUFFER_in[5] & (BIT6|BIT5|BIT4)) >> 4;
	   aes8_compressed = (ALTERA_BUFFER_in[5] & BIT7) >> 7;
	   
	   
	   Audio_sync_flag = 0;
 	   SD_Astatus_clock_phase = 0; 
	   Emb_Astatus = 0;
	   //psmpte = NO_LOCK;
#ifndef DEBUG
	   SD_RESET_ACTIVE;	  //while no sdi input keep sd in reset
#endif
#ifdef DEBUG
	   SD_RESET_INACTIVE;	  //while no sdi input keep sd in reset
#endif
	   
	   sd_audio_stable_counter = SD_AUDIO_STABLE_COUNTER_CONSTANT;
	   sd_audio_stable = NO;
	   
	   emb_aes1_format = 0;
	   emb_aes1_compressed = 0;
	   emb_aes2_format = 0;
	   emb_aes2_compressed = 0;
	   emb_aes3_format = 0;
	   emb_aes3_compressed = 0;
	   emb_aes4_format = 0;
	   emb_aes4_compressed = 0;
	   emb_aes5_format = 0;
	   emb_aes5_compressed = 0;
	   emb_aes6_format = 0;
	   emb_aes6_compressed = 0;
	   emb_aes7_format = 0;
	   emb_aes7_compressed = 0;
	   emb_aes8_format = 0;
	   emb_aes8_compressed = 0;
	   
	   hd_audio_counter = RESET_VECTOR_CONSTANT;
	   swap = NO;
	   hd_audio_stable = NO;
	   reset_counter = RESET_VECTOR_CONSTANT;
	  
	   }
	}
  else{
  	 if (count >= COUNT_MAX)
		CLI();
	 else
		count++;
	 }
		 	
	 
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
   
   samples = 0;
   ad_result_sum = 0;
   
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
   ALTERA_SORT();
   WDR();
	
   ALTERA_read_write();


//#ifdef DEBUG
  
   while (ALTERA_BUFFER_in[15] != ALIGNED_DATA){
   		 if (count >= COUNT_MAX)
		 	CLI();
		 else{
		 	count++;
		 	//WDR();
   		 	wait(3000);
   			wait(3000);
   			wait(3000);
   			wait(3000);
   			wait(3000);
   			wait(3000);
 			ALTERA_SORT();
		 	ALTERA_read_write();
			}
		 }
   count = 0;
//#endif
   
   WDR();
   READ_DIP_SWITCHES();
   
   if ((dip_switches & BIT6) != 0){ // OFF =1 
 	  dip_switch_enabled = YES;
	  }
   else
 	  dip_switch_enabled = NO;
	 
   if ((dip_switches & BIT7) != 0){
 	  dashboard_enabled = YES;
	  }
   else
  	  dashboard_enabled = NO;
   
   audio_groups_enabled = 0;
   if ((dip_switches & BIT1) == 0)
   	  audio_groups_enabled += 1;
   if ((dip_switches & BIT0) == 0)
   	  audio_groups_enabled += 2;
   if (audio_groups_enabled >= 3)
   	  audio_groups_enabled = 3;
    
	
   //PROCESS_DIP_SWITCHES();
   if (dip_switch_enabled == NO)
 	RESTORE_INFORMATION_EEPROM();
   else{
    if ((dip_switches & BIT2) != 0){  //cascade gr1 disable
	  emb_aes1_cha = AES_AUDIO;
	  emb_aes2_cha = AES_AUDIO;
	  }
	else{
	  emb_aes1_cha = EMB_AUDIO;
	  emb_aes2_cha = EMB_AUDIO;
	  }
	  
   	if ((dip_switches & BIT3) != 0){  //cascade gr2 disable
	  emb_aes3_cha = AES_AUDIO;
	  emb_aes4_cha = AES_AUDIO;
	  }
	else{
	  emb_aes3_cha = EMB_AUDIO;
	  emb_aes4_cha = EMB_AUDIO;
	  }
	  
   	if ((dip_switches & BIT4) != 0){  //cascade gr3 disable
	  emb_aes5_cha = AES_AUDIO;
	  emb_aes6_cha = AES_AUDIO;
	  }
	else{
	  emb_aes5_cha = EMB_AUDIO;
	  emb_aes6_cha = EMB_AUDIO;
	  }
	  
   	if ((dip_switches & BIT5) != 0){  //cascade gr4 disable
	  emb_aes7_cha = AES_AUDIO;
	  emb_aes8_cha = AES_AUDIO;
	  }
	else{
	  emb_aes7_cha = EMB_AUDIO;
	  emb_aes8_cha = EMB_AUDIO;
	  }
   	
   	auto_src[0] = YES;
   	auto_src[1] = YES;
   	auto_src[2] = YES;
   	auto_src[3] = YES;
   	auto_src[4] = YES;
   	auto_src[5] = YES;
   	auto_src[6] = YES;
   	auto_src[7] = YES;
   	}
	
   //slot_address = 10;
   mod_address = moduleAddress(slot_address);
   DATA_SETUP();
   CANinit();
   
   CAN_TX;
   
 while(1){

    //wait(300);
	READ_DIP_SWITCHES();
	PROCESS_DIP_SWITCHES();
	
	WDR();
	
	Astatus = CS8416_READ_LOCK_ALL();
	Astatus = INVERT_DATA(Astatus);
	
//	Emb_Astatus = ALTERA_BUFFER_in[34];
//	Emb_Astatus = Emb_Astatus << 8;
//	Emb_Astatus = Emb_Astatus | ALTERA_BUFFER_in[35];
	
	WDR();
	
	ALTERA_read_write();
	
	WDR();
	
//	READ_GS1559_STATUS();
	PROCESS_SDI_LOCK_STATUS();
	
	if (psmpte != smpte){
	   if (smpte == NO_LOCK)
	   	  sdi_no_lock_occurred = YES;
	   psmpte = smpte;
	   }
	
//	lock31 = (ALTERA_BUFFER_in[0] & BIT5) >> 5;
	
	WDR();
	
	PROCESS_AUDIO_INFORMATION();
	REFRESH_LEDS();							       // refresh the front panel leds
	
	WDR();
	
	CAN_FUNCTIONS();
	
	WDR();
	ALTERA_SORT();
	
	if (save_settings){
	   SAVE_INFORMATION_EEPROM();
	   save_settings = NO;
	   }
	}
}

