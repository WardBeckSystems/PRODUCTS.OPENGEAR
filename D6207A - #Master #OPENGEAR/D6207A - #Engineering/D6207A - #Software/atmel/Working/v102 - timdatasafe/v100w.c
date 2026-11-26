//ICC-AVR V7 
// Target : AT90CAN128 VIA ATMEGA128 WIZARD
// Crystal: 8.0000Mhz
// PRODUCT: OPEN GEAR (D6027A)
// DATE: JANUARY 29, 2008
// VERSION: PROTOTYPE

//#include <iom128v.h>
#include <ioCAN128v.h>
#include <macros.h>
#include <eeprom.h>		//The EEPROM read and write functions
#include "common.h"
#include "CANmsg.h"
#include "common.h"
#include "paramdef.h"
#include "OpenGear.h"
#include "ADC.h"
#include "CAN.h"

// CONSTANTS

#define BIT_COUNTER  	8
//#define LOCK_COUNTER 	200
//#define LOCK_COUNTER 	25
#define SWITCH2_DEBOUNCE 254
// DECLARATIONS

unsigned int no_lock_counter = NO_LOCK_CHIRP_CONSTANT_OFF;
unsigned char audio_leds_on = YES;
unsigned int metadata_counter = METADATA_CHIRP_CONSTANT;
unsigned char format_alternate = DOLBY_AC3;

unsigned char mod_address = 0;

unsigned char slot_address = 0, pslot_address = 0;
extern unsigned char sdi_format, aes1_lock, aes2_lock, aes3_lock, aes4_lock;

unsigned char error0;

unsigned char gpi1_active, gpi2_active;
unsigned char gpi2_pressed, gpi2_release;
unsigned char gpi2_counter;
unsigned char gpi1_status, pgpi1_status;
unsigned char gpi2_status, pgpi2_status;
unsigned char default_option = NO;

extern unsigned char Astatus;

extern unsigned char board_revision;
extern unsigned char save_settings;
unsigned char dip_switches;

unsigned char fs_flag = 0, pfs_flag;
unsigned int fs_counter = 0;
unsigned char fs, pfs;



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
void DEBOUNCE_fs(void);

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
 DDRA  = 0x9F;
 
 PORTB = 0xFF; 		
 DDRB  = 0xFF;
 
 PORTC = 0xFF;		//Altera 8 through 15
 DDRC  = 0xFF;
 
 PORTD = 0x7F;
 DDRD  = 0xFE;

 PORTE = 0xFF;
 DDRE  = 0x00;		//bit 1 tx output

 PORTF = 0x08;
 DDRF  = 0x00;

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
 DOLBY1_LED_OFF;
 DOLBY2_LED_OFF;
 ERROR2_LED_ON;
 COM_ACTIVITY_LED_OFF;
 ERROR_LED_ON;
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
  unsigned char no1_set = NO;
 
 DD_located = NO;
 E_located = NO;
 // if both Dolby AC3 and Dolby E are present than alternate leds to reflect where
 // the compressed audio is located.
 if ((aes1_led == DOLBY_AC3) || (aes2_led == DOLBY_AC3))
 	//DD_LED_ON;
	DD_located = YES;
 else
// 	DD_LED_OFF;
	NOP();
	

 if ((aes1_led == DOLBY_E) || (aes2_led == DOLBY_E))
 	//E_LED_ON;
	E_located = YES;
 else
// 	E_LED_OFF;
	NOP();
	

 // PROCESS AES 1 LED
 if (AUDIO1 != NO){
  if (aes1_led != PCM){
 	if ((E_located == NO) && (DD_located == NO)){
	   AES1_LED_ON;
	   DOLBY1_LED_OFF;
	   aes1_lock = LOCK;
	   if (Dolby_card_installed == YES)
	   	  ERROR_LED_OFF;
	   else
	   	   ERROR_LED_ON;
	   }
	else if (aes1_led == DOLBY_AC3){
	   	  AES1_LED_ON;
		  aes1_lock = DOLBY_AC3;
		  if (Dolby_card_installed == YES)
	   	  	 ERROR_LED_OFF;
		  else
	   	  	  ERROR_LED_ON;
		  if (format_alternate == DOLBY_AC3){
		  	 //AES1_LED_ON;
			 DOLBY1_LED_ON;
			 //DD_LED_ON;
			 }
		  else if (format_alternate == DOLBY_E){
		  	 //AES1_LED_OFF;
			 DOLBY1_LED_ON;
			 //DD_LED_OFF;
			 }
		  }
	else if (aes1_led == DOLBY_E){
	   	  AES1_LED_ON;
		  aes1_lock = DOLBY_E;
		  if (Dolby_card_installed == YES)
	   	  	 ERROR_LED_OFF;
		  else
	   	  	  ERROR_LED_ON;
		  //no1_set = YES;
		  if (format_alternate == DOLBY_E){
		  	 //AES1_LED_ON;
			 DOLBY1_LED_ON;
			 //E_LED_ON;
			 }
		  else if (format_alternate == DOLBY_AC3){
		  	 //AES1_LED_OFF;
			 DOLBY1_LED_ON;
			 //E_LED_OFF;
			 }
		  }
	 }
  else{
 	//AES1_LED_OFF;
	aes1_lock = LOCK;
	AES1_LED_ON;
	DOLBY1_LED_OFF;
	if (Dolby_card_installed == YES)
	   ERROR_LED_OFF;
	else
	   ERROR_LED_ON;
	}
   }
 else{
  aes1_lock = NO_LOCK;
  AES1_LED_OFF;
  DOLBY1_LED_OFF;
  ERROR_LED_ON;
  }
    
#ifdef AES2_AVAILABLE
 // PROCESS AES 2 LED
 if (mode == MODE3){
  	 AES2_LED_OFF;
	 DOLBY2_LED_OFF;
	 ERROR2_LED_OFF;
	 }  
 else if (AUDIO2 != NO){
  if (mode == MODE3){
  	 AES2_LED_OFF;
	 DOLBY2_LED_OFF;
	 ERROR2_LED_OFF;
	 }  
  else if (aes2_led != PCM){
 	if ((E_located == NO) && (DD_located == NO)){
	   aes2_lock = LOCK;
  	   AES2_LED_ON;
	   DOLBY2_LED_OFF;
	   ERROR2_LED_OFF;
	   }
	else if (aes2_led == DOLBY_AC3){
	   	  aes2_lock = DOLBY_AC3;
  		  AES2_LED_ON;
		  ERROR2_LED_OFF;
		  //if (no1_set == YES)
		  	 if (format_alternate == DOLBY_AC3){
		  	 	//AES2_LED_ON;
				DOLBY2_LED_ON;
			 	//DD_LED_ON;
			 	}
		     else if (format_alternate == DOLBY_E){
		  	 	//AES2_LED_OFF;
				DOLBY2_LED_ON;
			 	//DD_LED_OFF;
			 	}
		  	}
	else if (aes2_led == DOLBY_E){
	   	  aes2_lock = DOLBY_E;
  		  AES2_LED_ON;
		  ERROR2_LED_OFF;
		  //if (no1_set == YES)
		  	 if (format_alternate == DOLBY_E){
		  	 	//AES2_LED_ON;
				DOLBY2_LED_ON;
			 	//E_LED_ON;
			 	}
		     else if (format_alternate == DOLBY_AC3){
		  	 	//AES2_LED_OFF;
				DOLBY2_LED_ON;
			 	//E_LED_OFF;
			 	}
		  	}
	}
  else{
 	//AES2_LED_OFF;
	aes2_lock = LOCK;
  	AES2_LED_ON;
	DOLBY2_LED_OFF;
	ERROR2_LED_OFF;
	}
   }
 else{
  aes2_lock = NO_LOCK;
  AES2_LED_OFF;
  DOLBY2_LED_OFF;
  ERROR2_LED_ON;
  }  
#endif
#ifndef AES2_AVAILABLE
  AES2_LED_OFF;
  DOLBY2_LED_OFF;
  ERROR2_LED_OFF;
#endif

}
/*************************************************************************/
void PROCESS_AUDIO_INFORMATION(void)
{
 if ((Astatus & BIT0) != 0)  //AES 1 LOCKED
 	AUDIO1 = YES;
 else
    AUDIO1 = NO;
 
 if ((Astatus & BIT1) != 0)  //AES 2 LOCKED
 	AUDIO2 = YES;
 else
    AUDIO2 = NO;
}
/********************************************************/
void READ_DIP_SWITCHES(void)
//Because Dashboard can override these settings only acknowledge
//a state change in jumpers.
{
 dip_switches = MIRROR(DIP_SWITCHES_PIN);
}
/**************************************************************/
void DEBOUNCE_fs(void)
{
 if ((ALTERA6 == 0xA8)){
	   fs_flag = (ALTERA3 & 0x03);
 
   if (fs_flag != pfs_flag){
	if (fs_counter < FS_DEBOUNCE)
	   fs_counter++;
	else{
		fs_counter = 0;
		pfs_flag = fs_flag;
		
		if (((fs_flag & BIT0) != 0) && ((fs_flag & BIT1) == 0)){  //96 kHz
		   fs = FS_96kHz;
		   PORTG &= ~BIT0;
		   }
		else if (((fs_flag & BIT0) != 0) && ((fs_flag & BIT1) != 0)){	   //192 kHz
		   fs = FS_192kHz;
		   PORTG |= BIT0;
		   }
		else
		   fs = OK;
		
		if (fs != pfs){
		   //AK4396_RESET(1000);
 	   	   //REFRESH_AK4396();
		   if (fs != OK)
		   	  ref_error = YES;  //can not accept signals greater than 48kHz
		   else
		   	   ref_error = NO;
	   	   }
		pfs = fs;
		
		}
	}
   else{
 	fs_counter = 0;
	}
 }
}
/****************************************************/
// MAIN
/****************************************************/
void main()
{
 unsigned char temp;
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
 wait(3000);
 wait(3000);
 wait(3000);
 wait(3000);
 wait(3000);
 wait(3000);
 wait(3000);
 wait(3000);
 wait(3000);
 wait(3000);
 wait(3000);
 
 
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

   
   WDR();
  
   
   mod_address = moduleAddress(slot_address);
   ad_result_upper_dashboard = ad_result_upper;
   ad_result_lower_dashboard = ad_result_lower;
  
 ALTERA_RESET(1000);
 init_CS8416();
 
 wait(3000);
 wait(3000);
 wait(3000);
 wait(3000);
 wait(3000);
 wait(3000);
 wait(3000);
 wait(3000);
 
 ALTERA_read();
 READ_DIP_SWITCHES();
 
 wait(3000);
 wait(3000);
 wait(3000);
 wait(3000);
 wait(3000);
 wait(3000);
 wait(3000);
 wait(3000);
 wait(3000);
 wait(3000);
 wait(3000);
 wait(3000);

 ALTERA_read();
 READ_DIP_SWITCHES();
 
 while(ALTERA6 != 0xA8){
   		wait(3000);
   		wait(3000);
   		wait(3000);
   		wait(3000);
   		wait(3000);
 
   		wait(3000);
   		wait(3000);
   		wait(3000);
   		wait(3000);
   		wait(3000);
 
   		ALTERA_read();
 		READ_DIP_SWITCHES();
 		}

 if ((dip_switches & BIT6) != 0){ // OFF =1 
 	dip_switch_enabled = YES;
	}
 else
 	 dip_switch_enabled = NO;
	 
 if ((dip_switches & BIT7) != 0){
 	dashboard_enabled = YES;
	//dip_switch_enabled = NO;
	}
 else
  	 dashboard_enabled = NO;

 WDR();
      
/* while (counter != 0){
 	   WDR();
	   AD_CONVERTER_SETUP();
	   slot_address = ADDRESS_TABLE(ad_result);
		
	   if (slot_address != pslot_address)
		   counter = COUNTER_CONSTANT;
	   pslot_address = slot_address;
	   }
*/
   
   DOLBY_DECODER_STATUS();
   
   DATA_SETUP();
   //CANinit();
   CAN_setup();
      
   if (dip_switch_enabled == NO)
 	RESTORE_INFORMATION_EEPROM();
   else{
   	
    mode = 0;
	if ((dip_switches & BIT0) == 0)
	 	mode += 1;
	if ((dip_switches & BIT1) == 0)
	 	mode += 2;
		
	if ((dip_switches & BIT3) == 0)
		dialnorm_enable = YES;
	else
	 	dialnorm_enable = NO;
	
	if ((dip_switches & BIT2) == 0)
	 	downmix_type = LTRT;
	else
	 	downmix_type = LORO;
	 
	reference_sel = 1;
	if ((dip_switches & BIT4) == 0)
	   reference_sel += 2;
	if ((dip_switches & BIT5) == 0)
	   reference_sel += 1;
	if (reference_sel > REF2)
	   reference_sel = REF2;
	   
	 
	}
	    
   wait(1000);
   init_CS8416();
 
   CAN_TX;
   
 while(1){

 	WDR();
	
    DOLBY_CAT552_AUDIO_ERROR_CHECK();
	
	if (dolby_audio_cat_error == YES){
	   dolby_audio_cat_error = NO;
	   reset_enable = YES;
	   reset_counter = RESET_VECTOR_CONSTANT;
	   reset_552 = 0x00;
	   //ALTERA_SORT();
	   ALTERA_write();
	   //ALTERA_read_write();
	   COM_ACTIVITY_LED_ON;
	   }
		
	DEBOUNCE_fs();
	DOLBY_DECODER_STATUS();
	RESET_COUNTER();
	
	WDR();
	
	Astatus = CS8416_READ_LOCK_ALL();
	Astatus = INVERT_DATA(Astatus);
	
	WDR();
	
	ALTERA_TRANSLATE_UART0();
	//ALTERA_SORT();
	ALTERA_write();
	//ALTERA_read_write();	 			   		 // read data from sharc via ALTERA
	ALTERA_read();
	
	WDR();
	
	PROCESS_AUDIO_INFORMATION();
	PROCESS_AUDIO_FORMAT();
	READ_DIP_SWITCHES();
	REFRESH_LEDS();							       // refresh the front panel leds
	
	WDR();
	
	CAN_FUNCTIONS();
	
	WDR();
	
	if (save_settings){
	   save_settings = NO;
	   SAVE_INFORMATION_EEPROM();
	   }
	}
}

