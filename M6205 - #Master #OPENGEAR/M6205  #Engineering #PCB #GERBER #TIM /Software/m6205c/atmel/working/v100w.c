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
#include "CANmsg.h"
#include "paramdef.h"
#include "OpenGear.h"
#include "ADC.h"
#include "CAN.h"
#include "Dashboard1.h"

// CONSTANTS

#define BIT_COUNTER  	8
//#define LOCK_COUNTER 	200
#define LOCK_COUNTER 	25
#define SWITCH2_DEBOUNCE 254

#define Transmit_Counter	  2
#define VOLUME_START_UP		  30
#define VOL_HUND_MAX		  1
#define VOL_TENS_MAX		  10
#define VOL_ONES_MAX		  10
#define FIXED_VOLUME		  61

#define LEFT						0
#define RIGHT						1
#define LEFT_AND_RIGHT				2
#define LEFT_PLUS_RIGHT				3
#define LEFT_AND_RIGHT_OFF			255

#define PRESETA						0
#define PRESETB						1
#define PRESETC						2
#define PRESETD						3
#define NO_PRESET					255

// DECLARATIONS

#ifndef CAN_ENABLED
extern void timer0_init(void);
#endif

unsigned char mod_address = 0;
unsigned char dialnorm_counter =0;
unsigned char group1_mux_detect;
unsigned char sd_fifo_full;

unsigned char slot_address = 0, pslot_address = 0;
unsigned char Dolby_card_installed = NO;

//unsigned char default_option = NO;
unsigned char audio_status, input_selected, calibration_data;
unsigned char aes1_chact, aes2_chact, aes3_chact, aes4_chact;
unsigned char speaker_mute = NO, volume_level = VOLUME_START_UP;
//unsigned char audio_monitor = 0;
//unsigned char volume1L, volume2L, volume3L, volume4L, volume5L;
//unsigned char volume6L, volume7L, volume8L, volume9L, volume10L;
//unsigned char volume1R, volume2R, volume3R, volume4R, volume5R;
//unsigned char volume6R, volume7R, volume8R, volume9R, volume10R;
//unsigned char output1, output2, output3, output4;
//unsigned char preset_index = NO_PRESET, current_preset = NO_PRESET, save_preset = NO_PRESET, preset_selector = LEFT_AND_RIGHT_OFF;
//unsigned char save_data = NO, setup_mode = NO, setup_temp_mode = MODE1;
//unsigned char PLEenable = YES, PLE = YES, pPLEenable = YES;
//unsigned char preset_gain_receive = NO;
//unsigned char monitor = ON, mode = MODE1, output = VARIABLE;
//unsigned char monitorON = 0x10;
//unsigned char ext_volume_level = VOLUME_START_UP;
//unsigned char ext_volume_level = FIXED_VOLUME;
//unsigned char summing_mode = NO;
//unsigned char volume_reset = YES;
//unsigned char input_stable_checker = 0;
//unsigned char channel_monitor = LEFT_AND_RIGHT;
unsigned char raw_data_tx = NO;

#define AUDIO_SYNC_ERROR_COUNTER	    40
#define SD_CLOCK_PHASE_ERROR_COUNTER 	2
#define GLOBAL_RESET_COUNTER		 	40

#define ERROR_COUNTER				2000
//#define ERROR_COUNTER1				4000

#define GLOBAL_RESET				PORTC &= ~BIT3
#define NORMAL_OPERATION			PORTC |= BIT3

unsigned char Audio_sync_flag, Dolby_Astatus, SD_Astatus_clock_phase;
unsigned char SD_ch1_sample_count=0, SD_ch2_sample_count=0, SD_ch3_sample_count=0, SD_ch4_sample_count=0;
unsigned int Emb_Astatus;

unsigned int audio_sync_error_checker = 0;
unsigned int audio_sync_error_counter_constant = AUDIO_SYNC_ERROR_COUNTER;
unsigned char error1 = 0;

unsigned int sd_clock_phase_error_checker = 0;
unsigned int sd_clock_phase_error_counter_constant = SD_CLOCK_PHASE_ERROR_COUNTER;
unsigned char error2 = 0;

unsigned int global_reset_error_checker = 0;

unsigned char vertical_sync_received;
unsigned char vertical_sync_counter;

unsigned char boundary_error_counter = 0;

// PROTOTYPES

void port_init(void);
void watchdog_init(void);
void initialization(void);
void wait(int time);
unsigned char INVERT_DATA(unsigned char data);
unsigned int INVERT_INT_DATA(unsigned int data);
void HEX2STRING(unsigned char hex_data, unsigned char *result_buffer);
void REFRESH_LEDS(void);
void DATA_INITIALIZATION(void);
unsigned char MIRROR(unsigned char data);
void NO_LOCK_CHIRP(void);
void METADATA_CHIRP(void);

unsigned char ALTERA_ALIGNMENT_CHECK(void);
unsigned char AUDIO_SYNC_CHECK(void);
unsigned char SD_CLOCK_PHASE_CHECK(void);
void ALTERA_SORT(void);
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
/**************************************************************/

/*********************************************************************/
void port_init(void)
{
 PORTA = 0xFF;		//Altera 0 through 7
 DDRA  = 0x00;
 
 PORTB = 0xFF; 		
 DDRB  = 0x38;
 
 PORTC = 0x00;		//Altera 8 through 15
 DDRC  = 0xCA;
 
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
 METADATA_LED_OFF;
 ERROR_LED_ON;
}
/*****************************************************/
// USEFUL SUBROUTINES
/*****************************************************/
void HEX2STRING(unsigned char hex_data, unsigned char *result_buffer)
{
 unsigned char temp_MSB, temp_LSB;
 
 if (hex_data < 10){
 	*(result_buffer + 0) = 0x30;
	*(result_buffer + 1) = 0x30 + hex_data;
	}
 else{
 	temp_MSB = (hex_data & (BIT7|BIT6|BIT5|BIT4)) >> 4;
	temp_LSB = (hex_data & (BIT3|BIT2|BIT1|BIT0));
	
	if (temp_MSB < 10)
	   *(result_buffer + 0) = 0x30 + temp_MSB;
	else if (temp_MSB == 0x0A)
	   *(result_buffer + 0) = chA;
	else if (temp_MSB == 0x0B)
	   *(result_buffer + 0) = chB;
	else if (temp_MSB == 0x0C)
	   *(result_buffer + 0) = chC;
	else if (temp_MSB == 0x0D)
	   *(result_buffer + 0) = chD;
	else if (temp_MSB == 0x0E)
	   *(result_buffer + 0) = chE;
	else// if (temp_LSB == 0x0F)
	   *(result_buffer + 0) = chF;
	
	if (temp_LSB < 10)
	   *(result_buffer + 1) = 0x30 + temp_LSB;
	else if (temp_LSB == 0x0A)
	   *(result_buffer + 1) = chA;
	else if (temp_LSB == 0x0B)
	   *(result_buffer + 1) = chB;
	else if (temp_LSB == 0x0C)
	   *(result_buffer + 1) = chC;
	else if (temp_LSB == 0x0D)
	   *(result_buffer + 1) = chD;
	else if (temp_LSB == 0x0E)
	   *(result_buffer + 1) = chE;
	else// if (temp_LSB == 0x0F)
	   *(result_buffer + 1) = chF;
	
	}
}	
/*****************************************************************/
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
/*************************************************************************/
void REFRESH_LEDS(void)
{
 //if (sdi_format == SD_FORMAT){
 if (getSDIstatus() == SD_FORMAT){
 	HD_LED_OFF;
	ERROR_LED_OFF;
	SD_LED_ON;
	}
 //else if (sdi_format == HD_FORMAT){
 else if (getSDIstatus() == HD_FORMAT){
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

 if (getAES1Status() == NO_LOCK)
 	AES_LED1_OFF;
 else
    AES_LED1_ON;
	
 if (getAES2Status() == NO_LOCK)
 	AES_LED2_OFF;
 else
    AES_LED2_ON;

if (getSDIstatus() == HD_FORMAT){
 if ((audio_group_detect & BIT0) != 0){
 	if (getSDIEmbeddedAES1compressed()){
	   if (getSDIEmbeddedAES1format() == PC_DOLBY_AC3)
	   	  setSDIEmbeddedAES1(DOLBY_AC3);
	   else if (getSDIEmbeddedAES1format() == PC_DOLBY_E)
	   	  setSDIEmbeddedAES1(DOLBY_E);
	   else
	   	  setSDIEmbeddedAES1(COMPRESSED);
	   }
	else
		setSDIEmbeddedAES1(PCM);
	
	if (getSDIEmbeddedAES2compressed()){
	   if (getSDIEmbeddedAES2format() == PC_DOLBY_AC3)
	   	  setSDIEmbeddedAES2(DOLBY_AC3);
	   else if (getSDIEmbeddedAES2format() == PC_DOLBY_E)
	   	  setSDIEmbeddedAES2(DOLBY_E);
	   else
	   	  setSDIEmbeddedAES2(COMPRESSED);
	   }
	else
		setSDIEmbeddedAES2(PCM);
	
	AES1_LED_ON;
	}
 else{
    setSDIEmbeddedAES1(NO_LOCK);
	setSDIEmbeddedAES2(NO_LOCK);
	AES1_LED_OFF;
	}
 
 if ((audio_group_detect & BIT1) != 0){
 	if (getSDIEmbeddedAES3compressed()){
	   if (getSDIEmbeddedAES3format() == PC_DOLBY_AC3)
	   	  setSDIEmbeddedAES3(DOLBY_AC3);
	   else if (getSDIEmbeddedAES3format() == PC_DOLBY_E)
	   	  setSDIEmbeddedAES3(DOLBY_E);
	   else
	   	  setSDIEmbeddedAES3(COMPRESSED);
	   }
	else
	   setSDIEmbeddedAES3(PCM);
	   
	
	if (getSDIEmbeddedAES4compressed()){
	   if (getSDIEmbeddedAES4format() == PC_DOLBY_AC3)
	   	  setSDIEmbeddedAES4(DOLBY_AC3);
	   else if (getSDIEmbeddedAES4format() == PC_DOLBY_E)
	   	  setSDIEmbeddedAES4(DOLBY_E);
	   else
	   	  setSDIEmbeddedAES4(COMPRESSED);
	   }
	else
		setSDIEmbeddedAES4(PCM);
	
	AES2_LED_ON;
	}
 else{
    setSDIEmbeddedAES3(NO_LOCK);
	setSDIEmbeddedAES4(NO_LOCK);
	AES2_LED_OFF;
	}
 
 if ((audio_group_detect & BIT2) != 0){
 	if (getSDIEmbeddedAES5compressed()){
	   if (getSDIEmbeddedAES5format() == PC_DOLBY_AC3)
	   	  setSDIEmbeddedAES5(DOLBY_AC3);
	   else if (getSDIEmbeddedAES5format() == PC_DOLBY_E)
	   	  setSDIEmbeddedAES5(DOLBY_E);
	   else
	   	  setSDIEmbeddedAES5(COMPRESSED);
	   }
	else
		setSDIEmbeddedAES5(PCM);
		
	if (getSDIEmbeddedAES6compressed()){
	   if (getSDIEmbeddedAES6format() == PC_DOLBY_AC3)
	   	  setSDIEmbeddedAES6(DOLBY_AC3);
	   else if (getSDIEmbeddedAES6format() == PC_DOLBY_E)
	   	  setSDIEmbeddedAES6(DOLBY_E);
	   else
	   	  setSDIEmbeddedAES6(COMPRESSED);
	   }
	else
	   setSDIEmbeddedAES6(PCM);
	   
	AES3_LED_ON;
	}
 else{
    setSDIEmbeddedAES5(NO_LOCK);
	setSDIEmbeddedAES6(NO_LOCK);
	AES3_LED_OFF;
	}

 if ((audio_group_detect & BIT3) != 0){
 	if (getSDIEmbeddedAES7compressed()){
	   if (getSDIEmbeddedAES7format() == PC_DOLBY_AC3)
	   	  setSDIEmbeddedAES7(DOLBY_AC3);
	   else if (getSDIEmbeddedAES7format() == PC_DOLBY_E)
	   	  setSDIEmbeddedAES7(DOLBY_E);
	   else
	   	  setSDIEmbeddedAES7(COMPRESSED);
	   }
	else
		setSDIEmbeddedAES7(PCM);
		
	if (getSDIEmbeddedAES8compressed()){
	   if (getSDIEmbeddedAES8format() == PC_DOLBY_AC3)
	   	  setSDIEmbeddedAES8(DOLBY_AC3);
	   else if (getSDIEmbeddedAES8format() == PC_DOLBY_E)
	   	  setSDIEmbeddedAES8(DOLBY_E);
	   else
	   	  setSDIEmbeddedAES8(COMPRESSED);
	   }
	else
	   setSDIEmbeddedAES8(PCM);
	   
	AES4_LED_ON;
	}
 else{
    setSDIEmbeddedAES7(NO_LOCK);
	setSDIEmbeddedAES8(NO_LOCK);
	AES4_LED_OFF;
	}
 }
else{
  if ((Emb_Astatus & (0x000F)) != 0)
  	 AES1_LED_ON;
  else
  	 AES1_LED_OFF;
  
  if ((Emb_Astatus & (0x00F0)) != 0)
  	 AES2_LED_ON;
  else
  	 AES2_LED_OFF;
  
  if ((Emb_Astatus & (0x0F00)) != 0)
  	 AES3_LED_ON;
  else
  	 AES3_LED_OFF;
  
  if ((Emb_Astatus & (0xF000)) != 0)
  	 AES4_LED_ON;
  else
  	 AES4_LED_OFF;
  
  if ((INVERT_INT_DATA(Emb_Astatus) & (0x0003)) == 0){
  	 if (getSDIEmbeddedAES1compressed()){
	 	if (getSDIEmbeddedAES1format() == PC_DOLBY_AC3)
	   	   setSDIEmbeddedAES1(DOLBY_AC3);
	 	else if (getSDIEmbeddedAES1format() == PC_DOLBY_E)
	   	   setSDIEmbeddedAES1(DOLBY_E);
	    else
	   	   setSDIEmbeddedAES1(COMPRESSED);
		}
	 else
	 	setSDIEmbeddedAES1(PCM);

	 aes1_chact = AES1_ACTIVE;
	 }
  else{
  	 setSDIEmbeddedAES1(NO_LOCK);
	 aes1_chact = NO;
	 }
  
  if ((INVERT_INT_DATA(Emb_Astatus) & (0x000C)) == 0){
  	 if (getSDIEmbeddedAES2compressed()){
	 	if (getSDIEmbeddedAES2format() == PC_DOLBY_AC3)
	   	   setSDIEmbeddedAES2(DOLBY_AC3);
		else if (getSDIEmbeddedAES2format() == PC_DOLBY_E)
	   	   setSDIEmbeddedAES2(DOLBY_E);
		else
	   	   setSDIEmbeddedAES2(COMPRESSED);
		}
	else
		setSDIEmbeddedAES2(PCM);
	
	aes2_chact = AES2_ACTIVE;
	 
	}
  else{
  	  setSDIEmbeddedAES2(NO);
	 aes2_chact = NO;
	 }
  
  if ((INVERT_INT_DATA(Emb_Astatus) & (0x0030)) == 0){
  	 if (getSDIEmbeddedAES3compressed()){
	 	if (getSDIEmbeddedAES3format() == PC_DOLBY_AC3)
	       setSDIEmbeddedAES3(DOLBY_AC3);
		else if (getSDIEmbeddedAES3format() == PC_DOLBY_E)
	       setSDIEmbeddedAES3(DOLBY_E);
		else
	   	   setSDIEmbeddedAES3(COMPRESSED);
		}
	 else
	 	setSDIEmbeddedAES3(PCM);
	
	aes3_chact = AES3_ACTIVE;
	}
  else{
  	 setSDIEmbeddedAES3(NO_LOCK);
	 aes3_chact = NO;
	 }
  
  if ((INVERT_INT_DATA(Emb_Astatus) & (0x00C0)) == 0){
  	 if (getSDIEmbeddedAES4compressed()){
	 	if (getSDIEmbeddedAES4format() == PC_DOLBY_AC3)
	       setSDIEmbeddedAES4(DOLBY_AC3);
		else if (getSDIEmbeddedAES4format() == PC_DOLBY_E)
	   	   setSDIEmbeddedAES4(DOLBY_E);
		else
	   	   setSDIEmbeddedAES4(COMPRESSED);
		}
	 else
	 	setSDIEmbeddedAES4(PCM);
	
	aes4_chact = AES4_ACTIVE;
		
	}
  else{
  	 setSDIEmbeddedAES4(NO);
	 aes4_chact = NO;
	 }
  
  if ((INVERT_INT_DATA(Emb_Astatus) & (0x0300)) == 0){
  	 if (getSDIEmbeddedAES5compressed()){
	 	if (getSDIEmbeddedAES5format() == PC_DOLBY_AC3)
	       setSDIEmbeddedAES5(DOLBY_AC3);
		else if (getSDIEmbeddedAES5format() == PC_DOLBY_E)
	       setSDIEmbeddedAES5(DOLBY_E);
		else
	       setSDIEmbeddedAES5(COMPRESSED);
		}
	 else
	 	setSDIEmbeddedAES5(PCM);
	}
  else
  	 setSDIEmbeddedAES5(NO);
  
  if ((INVERT_INT_DATA(Emb_Astatus) & (0x0C00)) == 0){
  	 if (getSDIEmbeddedAES6compressed()){
	 	if (getSDIEmbeddedAES6format() == PC_DOLBY_AC3)
	       setSDIEmbeddedAES6(DOLBY_AC3);
		else if (getSDIEmbeddedAES6format() == PC_DOLBY_E)
	   		setSDIEmbeddedAES6(DOLBY_E);
		else
	    	setSDIEmbeddedAES6(COMPRESSED);
		}
	 else
	 	 setSDIEmbeddedAES6(PCM);
	}
  else
  	 setSDIEmbeddedAES6(NO_LOCK);
  
  if ((INVERT_INT_DATA(Emb_Astatus) & (0x3000)) == 0){
    if (getSDIEmbeddedAES7compressed()){
	   if (getSDIEmbeddedAES7format() == PC_DOLBY_AC3)
	   	  setSDIEmbeddedAES7(DOLBY_AC3);
	   else if (getSDIEmbeddedAES7format() == PC_DOLBY_E)
	   		setSDIEmbeddedAES7(DOLBY_E);
	   else
	   	  setSDIEmbeddedAES7(COMPRESSED);
	   }
	else
		setSDIEmbeddedAES7(PCM);
	}
  else
  	 setSDIEmbeddedAES7(NO);
  
  if ((INVERT_INT_DATA(Emb_Astatus) & (0xC000)) == 0){
  	if (getSDIEmbeddedAES8compressed()){
	   if (getSDIEmbeddedAES8format() == PC_DOLBY_AC3)
	   	  setSDIEmbeddedAES8(DOLBY_AC3);
	   else if (getSDIEmbeddedAES8format() == PC_DOLBY_E)
	   		setSDIEmbeddedAES8(DOLBY_E);
	   else
	   	   setSDIEmbeddedAES8(COMPRESSED);
	   }
	else
		setSDIEmbeddedAES8(PCM);
	}
  else
  	 setSDIEmbeddedAES8(NO_LOCK);
  
  }
 

 if (vanc_detected)
 	METADATA_LED_ON;
 else
  	METADATA_LED_OFF;

 if (getSDIEmbeddedAESAvailable())
  	 dolby_card_active = raw_dolby_card_active;
 else
  	 dolby_card_active = NO;
  
 
}
/*********************************************************************
// data = the current status of the REGISTER that contains the ALIGNMENT DATA
// returns the 1 if data is correct, 0 if incorrect
// e.g. ERROR=ALIGNMENT_CHECK();

unsigned char ALTERA_ALIGNMENT_CHECK(void)
{
 unsigned char i = 0;
 
 if ((ALTERA_BUFFER_in[0] == ALIGNED_DATA0) && (ALTERA_BUFFER_in[1] == ALIGNED_DATA1) && (ALTERA_BUFFER_in[2] == ALIGNED_DATA2) && (ALTERA_BUFFER_in[3] == ALIGNED_DATA3)){
 	i = 0;
	error_checker = 0;
	error_counter_constant = ERROR_COUNTER1;
	data_sync_verified = YES;
	} 	 				 
 else if (error_checker <= error_counter_constant)
 	error_checker++;
 else{
 	i = 1;					 // an error has occurred
	error_checker = 0;
	error_counter_constant = ERROR_COUNTER1;
	data_sync_verified = NO;
	}
	
	
 return i;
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
/*************************************************************************/
void PROCESS_AUDIO_INFORMATION(void)
{
 if ((Astatus & BIT0) != 0){  //AES 1 LOCKED
 	if (ext_aes1_compressed){
	   if (ext_aes1_format == PC_DOLBY_AC3)
	   	  setAES1Status(DOLBY_AC3);
	   else if (ext_aes1_format == PC_DOLBY_E)
	   	  setAES1Status(DOLBY_E);
	   else
	   	  setAES1Status(COMPRESSED);
	   }
	else
		setAES1Status(PCM);
	
	checkAES1SRCBypass();
	   
	}
 else
    setAES1Status(NO_LOCK);
 
 if ((Astatus & BIT1) != 0){  //AES 2 LOCKED
 	if (ext_aes2_compressed){
	   if (ext_aes2_format == PC_DOLBY_AC3)
	   	  setAES2Status(DOLBY_AC3);
	   else if (ext_aes2_format == PC_DOLBY_E)
	   	  setAES2Status(DOLBY_E);
	   else
	   	  setAES2Status(COMPRESSED);
	   }
	else
		setAES2Status(PCM);
	
	checkAES2SRCBypass();
	
	}
 else
    setAES2Status(NO_LOCK);
}
/*****************************************************************/
void ALTERA_SORT(void)
{
 unsigned char i = 0, j = 0, temp = 0;
 
 // 32 BITS (REG 1)	  		RESERVED
 ALTERA_BUFFER_out[0] = ALIGNED_DATA0;
 ALTERA_BUFFER_out[1] = ALIGNED_DATA1;
 ALTERA_BUFFER_out[2] = ALIGNED_DATA2;
 ALTERA_BUFFER_out[3] = ALIGNED_DATA3;
 
//#ifdef M6205CE
 // 32 BITS (REG 2)	  	  	RESERVED
 //ALTERA_BUFFER_out[4] = (audio_groups_enabled << 6) | (aes1_src_bypass << 4) | (aes2_src_bypass << 3);
 //ALTERA_BUFFER_out[4] = (audio_groups_enabled << 6) | (MIRROR(dolby_selector) >> 3);
 ALTERA_BUFFER_out[4] = (audio_groups_enabled << 6) | (dolby_selector << 3);
 ALTERA_BUFFER_out[5] = (hd_audio_clock << 3)|(pcm_delay << 2)|(dialnorm_settings << 0);
 ALTERA_BUFFER_out[6] = 0;//VOLUME_Table(aes_volume_upper,aes_volume_lower);
 ALTERA_BUFFER_out[7] = 0;//VOLUME_Table(volume_upper,volume_lower);
/*#endif
#ifdef M6205C
 // 32 BITS (REG 2)	  	  	RESERVED
 ALTERA_BUFFER_out[4] = 0;
 ALTERA_BUFFER_out[5] = (hd_audio_clock << 3)|(pcm_delay << 2)|(dialnorm_settings << 0);
 ALTERA_BUFFER_out[6] = VOLUME_Table(aes_volume_upper,aes_volume_lower);
 ALTERA_BUFFER_out[7] = VOLUME_Table(volume_upper,volume_lower);
#endif
 */
 // 32 BITS (REG 3)	  		RESERVED
 ALTERA_BUFFER_out[8] = 0;
 ALTERA_BUFFER_out[9] = 0;
 ALTERA_BUFFER_out[10] = 0;
 ALTERA_BUFFER_out[11] = dip_switches;
 
 // 32 BITS (REG 4)	  	  	RESERVED
 ALTERA_BUFFER_out[12] = ALIGNED_DATA0;
 ALTERA_BUFFER_out[13] = ALIGNED_DATA1;
 ALTERA_BUFFER_out[14] = ALIGNED_DATA2;
 ALTERA_BUFFER_out[15] = ALIGNED_DATA3;
 
 // 32 BITS (REG 5)	  		RESERVED
 ALTERA_BUFFER_out[16] = 0;
 ALTERA_BUFFER_out[17] = 0;
 ALTERA_BUFFER_out[18] = 0;
 ALTERA_BUFFER_out[19] = 0;
 
 // 32 BITS (REG 6)	  	  	RESERVED
 ALTERA_BUFFER_out[20] = ALIGNED_DATA0;
 ALTERA_BUFFER_out[21] = ALIGNED_DATA1;
 ALTERA_BUFFER_out[22] = ALIGNED_DATA2;
 ALTERA_BUFFER_out[23] = ALIGNED_DATA3;
 
 // 32 BITS (REG 7)	  	  	RESERVED
 ALTERA_BUFFER_out[24] = 0;
 ALTERA_BUFFER_out[25] = 0;
 ALTERA_BUFFER_out[26] = 0;
 ALTERA_BUFFER_out[27] = 0;
 
 // 32 BITS (REG 8)	  		RESERVED
 ALTERA_BUFFER_out[28] = 0;
 ALTERA_BUFFER_out[29] = 0;
 ALTERA_BUFFER_out[30] = 0;
 ALTERA_BUFFER_out[31] = 0;
 
 // 32 BITS (REG 9)	  	  	RESERVED
 ALTERA_BUFFER_out[32] = 0;
 ALTERA_BUFFER_out[33] = 0;
 ALTERA_BUFFER_out[34] = 0;
 ALTERA_BUFFER_out[35] = 0;
 
 // 32 BITS (REG 10)	  	  	RESERVED
 ALTERA_BUFFER_out[36] = 0;
 ALTERA_BUFFER_out[37] = 0;
 ALTERA_BUFFER_out[38] = 0;
 ALTERA_BUFFER_out[39] = 0;
 
 //if (data_sync_verified == YES){
 if ((ALTERA_BUFFER_in[0] == ALIGNED_DATA0) && (ALTERA_BUFFER_in[1] == ALIGNED_DATA1) && (ALTERA_BUFFER_in[2] == ALIGNED_DATA2) && (ALTERA_BUFFER_in[3] == ALIGNED_DATA3)){
 	no_more_programs = NO;
	program_count = 1;
#ifdef METADATA_DETECTION 	
	// REG 11  	
	temp = ALTERA_BUFFER_in[40];
	//if (ALTERA_BUFFER_in[48] != 0){
	if (smpte == NO_LOCK)
	   vanc_detected = NO;
	   
	   temp = ALTERA_BUFFER_in[41];
	   if (vanc_detected == YES){
	   	  framerate = ALTERA_BUFFER_in[42]+1;
	   	  dolbye_config = ALTERA_BUFFER_in[43]+1;
		  }
	   else{
	      framerate = 0;
	   	  dolbye_config = 0;
		  }
	   //Program 1
	   	   
	   if ((smpte != NO_LOCK) && (ALTERA_BUFFER_in[48] != 0) && (vanc_detected != NO)){
	   	  //REG 13
	   	  temp = 0;
	   	  segment_id[temp] = ALTERA_BUFFER_in[48];
	   	  program_id[temp] = 0;
	   	  datarate[temp] = ALTERA_BUFFER_in[50]+1;
	   	  bsmod[temp] = ALTERA_BUFFER_in[51]+1;
	
	   	  //REG 14
	   	  acmod[temp] = ALTERA_BUFFER_in[52]+1;
	   	  clev[temp] = ALTERA_BUFFER_in[53]+1;
	   	  slev[temp] = ALTERA_BUFFER_in[54]+1;
	   	  dsurmod[temp] = ALTERA_BUFFER_in[55]+1;
	
	   	  //REG 15
	   	  lfeon[temp] = ALTERA_BUFFER_in[56]+1;
	   	  dialnorm[temp] = ALTERA_BUFFER_in[57];
	   	  xbsi1e[temp] = ALTERA_BUFFER_in[58]+1;
	   	  dmixmod[temp] = ALTERA_BUFFER_in[59]+1;
	
	   	  //REG 16
	   	  ltrt_clev[temp] = ALTERA_BUFFER_in[60]+1;
	   	  ltrt_slev[temp] = ALTERA_BUFFER_in[61]+1;
	   	  loro_clev[temp] = ALTERA_BUFFER_in[62]+1;
	   	  loro_slev[temp] = ALTERA_BUFFER_in[63]+1;
	   	  }
	   else{
	      temp = 0;
	   	  segment_id[temp] = 0;
	   	  program_id[temp] = 0;
	   	  datarate[temp] = 0;
	   	  bsmod[temp] = 0;
	
	   	  //REG 14
	   	  acmod[temp] = 0;
	   	  clev[temp] = 0;
	   	  slev[temp] = 0;
	   	  dsurmod[temp] = 0;
	
	   	  //REG 15
	   	  lfeon[temp] = 0;
	   	  dialnorm[temp] = 0;
	   	  xbsi1e[temp] = 0;
	   	  dmixmod[temp] = 0;
	
	   	  //REG 16
	   	  ltrt_clev[temp] = 0;
	   	  ltrt_slev[temp] = 0;
	   	  loro_clev[temp] = 0;
	   	  loro_slev[temp] = 0;
	   	  ALTERA_BUFFER_in[83] = 8;
		  }
	   
	   //Program 2
	   temp = 1;
	
	   if ((ALTERA_BUFFER_in[83] != 8) && (smpte != NO_LOCK) && (vanc_detected != NO)){
	   	  program_count++;
	   	  segment_id[temp] = ALTERA_BUFFER_in[80];
	   	  program_id[temp] = 1;
	   	  datarate[temp] = ALTERA_BUFFER_in[82]+1;
	   	  bsmod[temp] = ALTERA_BUFFER_in[83]+1;
	
	   	  acmod[temp] = ALTERA_BUFFER_in[84]+1;
	   	  clev[temp] = ALTERA_BUFFER_in[85]+1;
	   	  slev[temp] = ALTERA_BUFFER_in[86]+1;
	   	  dsurmod[temp] = ALTERA_BUFFER_in[87]+1;
	
	   	  lfeon[temp] = ALTERA_BUFFER_in[88]+1;
	   	  dialnorm[temp] = ALTERA_BUFFER_in[89];
	   	  xbsi1e[temp] = ALTERA_BUFFER_in[90]+1;
	   	  dmixmod[temp] = ALTERA_BUFFER_in[91]+1;
	
	   	  ltrt_clev[temp] = ALTERA_BUFFER_in[92]+1;
	   	  ltrt_slev[temp] = ALTERA_BUFFER_in[93]+1;
	   	  loro_clev[temp] = ALTERA_BUFFER_in[94]+1;
	 	  loro_slev[temp] = ALTERA_BUFFER_in[95]+1;
		  }
	   else{
	   	  no_more_programs = YES;
	   	  segment_id[temp] = ALTERA_BUFFER_in[80];
	 	  program_id[temp] = 1;
	 	  datarate[temp] = 0;
	 	  bsmod[temp] = 0;
	
	 	  acmod[temp] = 0;
	 	  clev[temp] = 0;
	 	  slev[temp] = 0;
	 	  dsurmod[temp] = 0;
	
	 	  lfeon[temp] = 0;
	 	  dialnorm[temp] = 0;
	 	  xbsi1e[temp] = 0;
	 	  dmixmod[temp] = 0;
	
	 	  ltrt_clev[temp] = 0;
	 	  ltrt_slev[temp] = 0;
	 	  loro_clev[temp] = 0;
	 	  loro_slev[temp] = 0;
		  }
	
		//Program 3
		temp = 2;
		if ((no_more_programs == YES) || (ALTERA_BUFFER_in[115] == 8)){
		   no_more_programs = YES;
	 	   segment_id[temp] = ALTERA_BUFFER_in[112];
	 	   program_id[temp] = 2;
	 	   datarate[temp] = 0;
	 	   bsmod[temp] = 0;
	
	 	   acmod[temp] = 0;
	 	   clev[temp] = 0;
	 	   slev[temp] = 0;
	 	   dsurmod[temp] = 0;
	
	 	   lfeon[temp] = 0;
	 	   dialnorm[temp] = 0;
	 	   xbsi1e[temp] = 0;
	 	   dmixmod[temp] = 0;
	
	 	   ltrt_clev[temp] = 0;
	 	   ltrt_slev[temp] = 0;
	 	   loro_clev[temp] = 0;
	 	   loro_slev[temp] = 0;
		   }
		 else{
		   program_count++;
	 	   segment_id[temp] = ALTERA_BUFFER_in[112];
	 	   program_id[temp] = 2;
	 	   datarate[temp] = ALTERA_BUFFER_in[114]+1;
	 	   bsmod[temp] = ALTERA_BUFFER_in[115]+1;
	
	 	   acmod[temp] = ALTERA_BUFFER_in[116]+1;
	 	   clev[temp] = ALTERA_BUFFER_in[117]+1;
	 	   slev[temp] = ALTERA_BUFFER_in[118]+1;
	 	   dsurmod[temp] = ALTERA_BUFFER_in[119]+1;
	
	 	   lfeon[temp] = ALTERA_BUFFER_in[120]+1;
	 	   dialnorm[temp] = ALTERA_BUFFER_in[121];
	 	   xbsi1e[temp] = ALTERA_BUFFER_in[122]+1;
	 	   dmixmod[temp] = ALTERA_BUFFER_in[123]+1;
	
	 	   ltrt_clev[temp] = ALTERA_BUFFER_in[124]+1;
	 	   ltrt_slev[temp] = ALTERA_BUFFER_in[125]+1;
	 	   loro_clev[temp] = ALTERA_BUFFER_in[126]+1;
	 	   loro_slev[temp] = ALTERA_BUFFER_in[127]+1;
		   }
	
		 //Program 4
		 temp = 3;
	
		 if ((ALTERA_BUFFER_in[147] == 8) || (no_more_programs == YES)){
		 	no_more_programs = YES;
	 		segment_id[temp] = ALTERA_BUFFER_in[144];
	 		program_id[temp] = 3;
	 		datarate[temp] = 0;
	 		bsmod[temp] = 0;
	
	 		acmod[temp] = 0;
	 		clev[temp] = 0;
	 		slev[temp] = 0;
	 		dsurmod[temp] = 0;
	
	 		lfeon[temp] = 0;
	 		dialnorm[temp] = 0;
	 		xbsi1e[temp] = 0;
	 		dmixmod[temp] = 0;
	
	 		ltrt_clev[temp] = 0;
	 		ltrt_slev[temp] = 0;
	 		loro_clev[temp] = 0;
	 		loro_slev[temp] = 0;
			}
	     else{
		 	program_count++;
	 		segment_id[temp] = ALTERA_BUFFER_in[144];
	 		program_id[temp] = 3;
	 		datarate[temp] = ALTERA_BUFFER_in[146]+1;
	 		bsmod[temp] = ALTERA_BUFFER_in[147]+1;
	
	 		acmod[temp] = ALTERA_BUFFER_in[148]+1;
	 		clev[temp] = ALTERA_BUFFER_in[149]+1;
	 		slev[temp] = ALTERA_BUFFER_in[150]+1;
	 		dsurmod[temp] = ALTERA_BUFFER_in[151]+1;
	
	 		lfeon[temp] = ALTERA_BUFFER_in[152]+1;
	 		dialnorm[temp] = ALTERA_BUFFER_in[153];
	 		xbsi1e[temp] = ALTERA_BUFFER_in[154]+1;
	 		dmixmod[temp] = ALTERA_BUFFER_in[155]+1;
	
	 		ltrt_clev[temp] = ALTERA_BUFFER_in[156]+1;
	 		ltrt_slev[temp] = ALTERA_BUFFER_in[157]+1;
	 		loro_clev[temp] = ALTERA_BUFFER_in[158]+1;
	 		loro_slev[temp] = ALTERA_BUFFER_in[159]+1;
			}
	
		//Program 5
		temp = 4;
		if ((ALTERA_BUFFER_in[179] == 8) || (no_more_programs == YES)){
		   no_more_programs = YES;
	 	   segment_id[temp] = ALTERA_BUFFER_in[176];
	 	   program_id[temp] = 4;
	 	   datarate[temp] = 0;
	 	   bsmod[temp] = 0;
	
	 	   acmod[temp] = 0;
	 	   clev[temp] = 0;
	 	   slev[temp] = 0;
	 	   dsurmod[temp] = 0;
	
	 	   lfeon[temp] = 0;
	 	   dialnorm[temp] = 0;
	 	   xbsi1e[temp] = 0;
	 	   dmixmod[temp] = 0;
	
	 	   ltrt_clev[temp] = 0;
	 	   ltrt_slev[temp] = 0;
	 	   loro_clev[temp] = 0;
	 	   loro_slev[temp] = 0;
		   }
		 else{
		   program_count++;
	 	   segment_id[temp] = ALTERA_BUFFER_in[176];
	 	   program_id[temp] = 4;
	 	   datarate[temp] = ALTERA_BUFFER_in[178]+1;
	 	   bsmod[temp] = ALTERA_BUFFER_in[179]+1;
	
	 	   acmod[temp] = ALTERA_BUFFER_in[180]+1;
	 	   clev[temp] = ALTERA_BUFFER_in[181]+1;
	 	   slev[temp] = ALTERA_BUFFER_in[182]+1;
	 	   dsurmod[temp] = ALTERA_BUFFER_in[183]+1;
	
	 	   lfeon[temp] = ALTERA_BUFFER_in[184]+1;
	 	   dialnorm[temp] = ALTERA_BUFFER_in[185];
	 	   xbsi1e[temp] = ALTERA_BUFFER_in[186]+1;
	 	   dmixmod[temp] = ALTERA_BUFFER_in[187]+1;
	
	 	   ltrt_clev[temp] = ALTERA_BUFFER_in[188]+1;
	 	   ltrt_slev[temp] = ALTERA_BUFFER_in[189]+1;
	 	   loro_clev[temp] = ALTERA_BUFFER_in[190]+1;
	 	   loro_slev[temp] = ALTERA_BUFFER_in[191]+1;
		   }
	
		//Program 6
		temp = 5;
		if ((ALTERA_BUFFER_in[211] == 8) || (no_more_programs == YES)){
		   no_more_programs = YES;
	 	   segment_id[temp] = ALTERA_BUFFER_in[176];
	 	   program_id[temp] = 5;
	 	   datarate[temp] = 0;
	 	   bsmod[temp] = 0;
	
	 	   acmod[temp] = 0;
	 	   clev[temp] = 0;
	 	   slev[temp] = 0;
	 	   dsurmod[temp] = 0;
	
	 	   lfeon[temp] = 0;
	 	   dialnorm[temp] = 0;
	 	   xbsi1e[temp] = 0;
	 	   dmixmod[temp] = 0;
	
	 	   ltrt_clev[temp] = 0;
	 	   ltrt_slev[temp] = 0;
	 	   loro_clev[temp] = 0;
	 	   loro_slev[temp] = 0;
		   }
		 else{
		   program_count++;
	 	   segment_id[temp] = ALTERA_BUFFER_in[208];
	 	   program_id[temp] = 5;
	 	   datarate[temp] = ALTERA_BUFFER_in[210]+1;
	 	   bsmod[temp] = ALTERA_BUFFER_in[211]+1;
	
	 	   acmod[temp] = ALTERA_BUFFER_in[212]+1;
	 	   clev[temp] = ALTERA_BUFFER_in[213]+1;
	 	   slev[temp] = ALTERA_BUFFER_in[214]+1;
	 	   dsurmod[temp] = ALTERA_BUFFER_in[215]+1;
	
	 	   lfeon[temp] = ALTERA_BUFFER_in[216]+1;
	 	   dialnorm[temp] = ALTERA_BUFFER_in[217];
	 	   xbsi1e[temp] = ALTERA_BUFFER_in[218]+1;
	 	   dmixmod[temp] = ALTERA_BUFFER_in[219]+1;
	
	 	   ltrt_clev[temp] = ALTERA_BUFFER_in[220]+1;
	 	   ltrt_slev[temp] = ALTERA_BUFFER_in[221]+1;
	 	   loro_clev[temp] = ALTERA_BUFFER_in[222]+1;
	 	   loro_slev[temp]= ALTERA_BUFFER_in[223]+1;
		   }
	
		 //Program 7
		 temp = 6;
	
		 if ((ALTERA_BUFFER_in[243] == 8) || (no_more_programs == YES)){
		 	no_more_programs = YES;
	 	 	segment_id[temp] = ALTERA_BUFFER_in[240];
	 	 	program_id[temp] = 6;
		 	datarate[temp] = 0;
	 		bsmod[temp] = 0;
	
	 		acmod[temp] = 0;
	 		clev[temp] = 0;
	 		slev[temp] = 0;
	 		dsurmod[temp] = 0;
	
	 		lfeon[temp] = 0;
	 		dialnorm[temp] = 0;
	 		xbsi1e[temp] = 0;
	 		dmixmod[temp] = 0;
	
	 		ltrt_clev[temp] = 0;
	 		ltrt_slev[temp] = 0;
	 		loro_clev[temp] = 0;
	 		loro_slev[temp] = 0;
			}
		  else{
		  	program_count++;
	 	  	segment_id[temp] = ALTERA_BUFFER_in[240];
	 	  	program_id[temp] = 6;
	 	  	datarate[temp] = ALTERA_BUFFER_in[242]+1;
	 	  	bsmod[temp] = ALTERA_BUFFER_in[243]+1;
	
	 		acmod[temp] = ALTERA_BUFFER_in[244]+1;
	 		clev[temp] = ALTERA_BUFFER_in[245]+1;
	 		slev[temp] = ALTERA_BUFFER_in[246]+1;
	 		dsurmod[temp] = ALTERA_BUFFER_in[247]+1;
	
	 		lfeon[temp] = ALTERA_BUFFER_in[248]+1;
	 		dialnorm[temp] = ALTERA_BUFFER_in[249];
	 		xbsi1e[temp] = ALTERA_BUFFER_in[250]+1;
	 		dmixmod[temp] = ALTERA_BUFFER_in[251]+1;
	
	 		ltrt_clev[temp] = ALTERA_BUFFER_in[252]+1;
	 		ltrt_slev[temp] = ALTERA_BUFFER_in[253]+1;
	 		loro_clev[temp] = ALTERA_BUFFER_in[254]+1;
	 		loro_slev[temp] = ALTERA_BUFFER_in[255]+1;
			}
	
		//Program 8
		temp = 7;
	
		if ((ALTERA_BUFFER_in[275] == 8) || (no_more_programs == YES)){
		   no_more_programs = YES;
	 	   segment_id[temp] = ALTERA_BUFFER_in[272];
	 	   program_id[temp] = 7;
	 	   datarate[temp] = 0;
	 	   bsmod[temp] = 0;
	
	 	   acmod[temp] = 0;
	 	   clev[temp] = 0;
	 	   slev[temp] = 0;
	 	   dsurmod[temp] = 0;
	
	 	   lfeon[temp] = 0;
	 	   dialnorm[temp] = 0;
	 	   xbsi1e[temp] = 0;
	 	   dmixmod[temp] = 0;
	
	 	   ltrt_clev[temp] = 0;
	 	   ltrt_slev[temp] = 0;
	 	   loro_clev[temp] = 0;
	 	   loro_slev[temp] = 0;
		   }
		 else{
		   program_count++;
	 	   segment_id[temp] = ALTERA_BUFFER_in[272];
		   program_id[temp] = 7;
	 	   datarate[temp] = ALTERA_BUFFER_in[274]+1;
	 	   bsmod[temp] = ALTERA_BUFFER_in[275]+1;
	
	 	   acmod[temp] = ALTERA_BUFFER_in[276]+1;
	 	   clev[temp] = ALTERA_BUFFER_in[277]+1;
	 	   slev[temp] = ALTERA_BUFFER_in[278]+1;
	 	   dsurmod[temp] = ALTERA_BUFFER_in[279]+1;
	
	 	   lfeon[temp] = ALTERA_BUFFER_in[280]+1;
	 	   dialnorm[temp] = ALTERA_BUFFER_in[281];
	 	   xbsi1e[temp] = ALTERA_BUFFER_in[282]+1;
	 	   dmixmod[temp] = ALTERA_BUFFER_in[283]+1;
	
	 	   ltrt_clev[temp] = ALTERA_BUFFER_in[284]+1;
	 	   ltrt_slev[temp] = ALTERA_BUFFER_in[285]+1;
	 	   loro_clev[temp] = ALTERA_BUFFER_in[286]+1;
	 	   loro_slev[temp] = ALTERA_BUFFER_in[287]+1; 
		   }
		//}
#endif	
	//smpte = (ALTERA_BUFFER_in[24] & BIT7) >> 7;
 	if (smpte != NO_LOCK){
	   setSDIvideoFlagsSD((ALTERA_BUFFER_in[24] & BIT6) >> 6);
	   setSDIvideoFlagsHD((ALTERA_BUFFER_in[24] & BIT5) >> 5);
	   setSDIvideoFlagsFrameRate50((ALTERA_BUFFER_in[24] & BIT4) >> 4);
	   setSDIvideoFlagsFrameRate60((ALTERA_BUFFER_in[24] & BIT3) >> 3);
	   setSDIvideoFlagsLines1080((ALTERA_BUFFER_in[24] & BIT2) >> 2);
	   setSDIvideoFlagsLines720((ALTERA_BUFFER_in[24] & BIT1) >> 1);
	   setSDIvideoFlagsLines525((ALTERA_BUFFER_in[24] & BIT0) >> 0);
	   setSDIvideoFlagsLines625((ALTERA_BUFFER_in[25] & BIT7) >> 7);
	   setSDIvideoFlagsFrameRate24((ALTERA_BUFFER_in[25] & BIT3) >> 3);
	   setSDIvideoFlagsFrameRate24((ALTERA_BUFFER_in[25] & BIT3) >> 3);
	   setSDIvideoFlagsFrameRate25((ALTERA_BUFFER_in[25] & BIT4) >> 4);
	   setSDIvideoFlagsFrameRate30((ALTERA_BUFFER_in[25] & BIT5) >> 5);
	   setSDIvideoFlagsPullDown1001(((INVERT_DATA(ALTERA_BUFFER_in[25]) & BIT6) >> 6));
	     
	   vanc_detected = (ALTERA_BUFFER_in[26] & BIT7) >> 7;
	   line_number_MSB = (ALTERA_BUFFER_in[26] & (BIT0|BIT1));
	   line_number_LSB = (ALTERA_BUFFER_in[27]);
	   	   
	   Audio_sync_flag = ((ALTERA_BUFFER_in[28] & (BIT7|BIT6)) >> 6) | (0xFC);
//#ifdef M6205CE
//#ifdef CAT552_MAP_ERROR_ENABLED
	   setCAT552MapErrorStatus((ALTERA_BUFFER_in[28] & BIT5) >> 5);
	   setCAT552AudioStatus((ALTERA_BUFFER_in[28] & BIT4) >> 4);
//#endif	   
//#endif
	   setSDIerrorsSDMuxingError((INVERT_DATA(ALTERA_BUFFER_in[28]) & BIT3) >> 3);
	   setSDIerrorsSDFifoFullError((ALTERA_BUFFER_in[28] & BIT2) >> 2);

#ifdef GPI_ENABLED
   	   gpi = (ALTERA_BUFFER_in[28] & (BIT1|BIT0));
#endif

 	   ext_aes1_format = (ALTERA_BUFFER_in[30] & (BIT6|BIT5|BIT4)) >> 4;
	   ext_aes1_compressed = (ALTERA_BUFFER_in[30] & BIT7) >> 7;
	   ext_aes2_format = ALTERA_BUFFER_in[30] & (BIT2|BIT1|BIT0);
	   ext_aes2_compressed = (ALTERA_BUFFER_in[30] & BIT3) >> 3;
	   
	   audio_group_detect = (ALTERA_BUFFER_in[31] & (BIT3|BIT2|BIT1|BIT0));
	   
	   Emb_Astatus = ALTERA_BUFFER_in[34];
	   Emb_Astatus = Emb_Astatus << 8;
	   Emb_Astatus = Emb_Astatus | ALTERA_BUFFER_in[35];

//#ifdef M6205CE
	   raw_dolby_card_active = (ALTERA_BUFFER_in[439] & BIT0)+ 1;
//#endif
	   
	   setSDIEmbeddedAES1format(ALTERA_BUFFER_in[39] & (BIT2|BIT1|BIT0));
	   setSDIEmbeddedAES1compressed((ALTERA_BUFFER_in[39] & BIT3) >> 3);
	   setSDIEmbeddedAES2format((ALTERA_BUFFER_in[39] & (BIT6|BIT5|BIT4)) >> 4);
	   setSDIEmbeddedAES2compressed((ALTERA_BUFFER_in[39] & BIT7) >> 7);
	   setSDIEmbeddedAES3format(ALTERA_BUFFER_in[38] & (BIT2|BIT1|BIT0));
	   setSDIEmbeddedAES3compressed((ALTERA_BUFFER_in[38] & BIT3) >> 3);
	   setSDIEmbeddedAES4format((ALTERA_BUFFER_in[38] & (BIT6|BIT5|BIT4)) >> 4);
	   setSDIEmbeddedAES4compressed((ALTERA_BUFFER_in[38] & BIT7) >> 7);
	   setSDIEmbeddedAES5format(ALTERA_BUFFER_in[37] & (BIT2|BIT1|BIT0));
	   setSDIEmbeddedAES5compressed((ALTERA_BUFFER_in[37] & BIT3) >> 3);
	   setSDIEmbeddedAES6format((ALTERA_BUFFER_in[37] & (BIT6|BIT5|BIT4)) >> 4);
	   setSDIEmbeddedAES6compressed((ALTERA_BUFFER_in[37] & BIT7) >> 7);
	   setSDIEmbeddedAES7format(ALTERA_BUFFER_in[36] & (BIT2|BIT1|BIT0));
	   setSDIEmbeddedAES7compressed((ALTERA_BUFFER_in[36] & BIT3) >> 3);
	   setSDIEmbeddedAES8format((ALTERA_BUFFER_in[36] & (BIT6|BIT5|BIT4)) >> 4);
	   setSDIEmbeddedAES8compressed((ALTERA_BUFFER_in[36] & BIT7) >> 7);
	   
	   	      
	   //sd_reset_only = YES;
	   if ((getSDIEmbeddedAESStable()) && (INVERT_DATA(ALTERA_BUFFER_in[32]) & (aes1_chact|aes2_chact|aes3_chact|aes4_chact)) != 0){  
	   	  //if ((reset_enable == NO) && (smpte) && (sdi_format == SD_FORMAT)){
		  if ((getSDIErrorResetStatus() == NO) && (smpte) && (getSDIstatus() == SD_FORMAT)){
	   	  	 setSDIErrorResetStatus();
		  	 clearSDIErrorSDOnlyReset();
		  	 }
	   	  }
	   
	   error1 = AUDIO_SYNC_CHECK();
	   if ((getSDIEmbeddedAESStable()) && (error1 == YES)){  //TDM Sync error
	   	  setSDIErrorResetStatus();
	  	  error1 = NO;
	  	  clearSDIErrorSDOnlyReset();
		  }

//#ifdef M6205CE
	   //if (dolby_card_active == 2){
	   	  //DOLBY_DECODER_STATUS();
	   	  //DOLBY_CAT552_AUDIO_ERROR_CHECK();
		//  }
//#endif
	   
	   if ((getSDIEmbeddedAESStable()) && (getSDIerrorsSDFifoFullError() || getSDIerrorsSDMuxingError())){
	   	  if ((getSDIErrorResetStatus() == NO) && (getSDIstatus() == SD_FORMAT))
	   	  	 setSDIErrorResetStatus();
		  	 
	   	  }

	   if (getSDIerrorsFormatChange()){
	   	  if (getSDIErrorResetStatus() == NO)
	   	  	 setSDIErrorResetStatus();
	   	  //clearSDIerrorsFormatChange();
		  clearSDIErrors();
		  }
	
	   }
	else{
#ifdef GPI_ENABLED
   	   gpi = (ALTERA_BUFFER_in[28] & (BIT1|BIT0));
#endif
	   
	   dolby_card_active = 0;
	   setSDIvideoFlagsSD(0);
 	   setSDIvideoFlagsHD(0);
 	   setSDIvideoFlagsFrameRate50(0);
	   setSDIvideoFlagsFrameRate60(0);
	   setSDIvideoFlagsLines1080(0);
	   setSDIvideoFlagsLines720(0);
	   setSDIvideoFlagsLines525(0);
	   setSDIvideoFlagsLines625(0);
	   setSDIvideoFlagsPullDown1001(0);
	   setSDIvideoFlagsFrameRate30(0);
	   setSDIvideoFlagsFrameRate25(0);
	   setSDIvideoFlagsFrameRate24(0);
	   vanc_detected = 0;
	   line_number_MSB = 0;
	   line_number_LSB = 0;
	   audio_group_detect = 0;
	   
	   setSDIEmbeddedAES1format(0);
	   setSDIEmbeddedAES1compressed(0);
	   
	   setSDIEmbeddedAES2format(0);
	   setSDIEmbeddedAES2compressed(0);
	   
	   setSDIEmbeddedAES3format(0);
	   setSDIEmbeddedAES3compressed(0);
	   
	   setSDIEmbeddedAES4format(0);
	   setSDIEmbeddedAES4compressed(0);
	   
	   setSDIEmbeddedAES5format(0);
	   setSDIEmbeddedAES5compressed(0);
	   
	   setSDIEmbeddedAES6format(0);
	   setSDIEmbeddedAES6compressed(0);
	   
	   setSDIEmbeddedAES7format(0);
	   setSDIEmbeddedAES7compressed(0);
	   
	   setSDIEmbeddedAES8format(0);
	   setSDIEmbeddedAES8compressed(0);
	   Audio_sync_flag = 0;
 	   SD_Astatus_clock_phase = 0; 
	   Emb_Astatus = 0;
	   //psmpte = NO_LOCK;
	   
	   SD_RESET_ACTIVE;	  //while no sdi input keep sd in reset
	   //sd_audio_stable_counter = SD_AUDIO_STABLE_COUNTER_CONSTANT;
	   //sd_audio_stable = NO;
	   
	   setSDIEmbeddedAESStable(NO);
	   clearSDIEmbeddedAESStableCount();
	   }
	}
  else
  	 NOP();
	 
}
/*****************************************************/
/****************************************************/
// MAIN
/****************************************************/
void main()
{
 long ad_result_sum = 0;
 int samples=0, ad_result_high = 0, ad_result_low = 1023;
 
 initialization();
 DATA_INITIALIZATION();
 //ALTERA_RESET_PORT |= altera_reset;	   	 // altera in reset
 
 CAN_RX;
 
 wait(3000);
 wait(63000);
 wait(63000);
 wait(63000);
 wait(63000);
 
/* while (counter != 0){
 	   WDR();
	   AD_CONVERTER_SETUP();
	   slot_address = ADDRESS_TABLE(ad_result);
		
	   if (slot_address != pslot_address){
		   counter = COUNTER_CONSTANT;
		   boundary_error_counter++;
		   }
	   pslot_address = slot_address;
	   if (boundary_error_counter == COUNTER_CONSTANT){
	   	  slot_address = 21;
	   	  break;
		  }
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
 
 wait(63000);
 wait(63000);
 wait(63000);
 wait(63000);
 
 ad_result_sum = 0;
 samples=0; ad_result_high = 0; ad_result_low = 1023;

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
 

 ALTERA_RESET(1000);
 
 wait(63000);
 wait(63000);
 wait(63000);
 wait(63000);
  wait(63000);
 wait(63000);
  wait(63000);
 wait(63000);
   
 //(CAT552_RESET_PORT) &= ~(cat552_reset_pin);
#ifdef EXTERNAL_AES_INPUTS
 init_CS8416();
#endif
#ifndef EXTERNAL_AES_INPUTS
 CS8416_RS1_LOW;
 CS8416_RS2_LOW;
#endif

 SHARC_RESET(1000);
 
 wait(63000);
 wait(63000);
 wait(63000);
 wait(63000);
  wait(63000);
 wait(63000);
  wait(63000);
 wait(63000);

/* while (counter != 0){
 	   WDR();
	   AD_CONVERTER_SETUP();
	   slot_address = ADDRESS_TABLE(ad_result);
		
	   if (slot_address != pslot_address)
		   counter = COUNTER_CONSTANT;
	   pslot_address = slot_address;
	   }*/

   
   WDR();
   
   //slot_address = 10;
   mod_address = moduleAddress(slot_address);
//   ALTERA_RESET(1000);
   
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
	
	if (dip_switch_enabled){
	 	dip_switches = INVERT_DATA(dip_switches);
	  	max_programs = 4;
		audio_groups_enabled = 0;
   		if ((dip_switches & BIT1) != 0)
   	  	   audio_groups_enabled += 1;
   		if ((dip_switches & BIT0) != 0)
   	  	   audio_groups_enabled += 2;
   		if (audio_groups_enabled > 4)
   	  	   audio_groups_enabled = 4;
	
		if ((dip_switches & BIT5) == 0)
   	 	   dialnorm_settings = NO;
   		else
   	 	 	dialnorm_settings = YES;
  		
		if ((dip_switches & BIT4) == 0)
   	 	   pcm_delay = NO;
   		else
   	 	 	pcm_delay = YES;
		
		dolby_selector = 0;
   		if ((dip_switches & BIT3) == 0)
   	  	   dolby_selector += 1;
   		if ((dip_switches & BIT2) == 0)
   	  	   dolby_selector += 2;
   		if (dolby_selector >= 3)
   	  	   dolby_selector = 3;
	//#endif			
  
	}
   else
	 RESTORE_INFORMATION_EEPROM();

/*   if (dip_switch_enabled == NO)
 	RESTORE_INFORMATION_EEPROM();
   else{*/
   
   //dialnorm_settings = YES;
   
   //CAT552_RESET(5000);
   ALTERA_SORT();
   
   ALTERA_read_write();
   
   wait(3000);
   wait(3000);
   
   ALTERA_read_write();
   //CAT552_RESET(55000);
   //ALTERA_read_write();
   
   wait(3000);
   wait(3000);

   CAT552reset(55000);

   
#ifdef CAN_ENABLED
   DATA_SETUP();
   //CAN_setup();
   CANinit();
   CAN_TX;
#endif   
#ifndef CAN_ENABLED
   timer0_init();
#endif
      
//   paes1_alarm = aes1_alarm;
 //  paes2_alarm = aes2_alarm;
   
 while(1){
 	
	WDR();

	READ_DIP_SWITCHES();
	PROCESS_DIP_SWITCHES();
		
	ALTERA_SORT();
	//SD_RESET();
	
	//if (((PINC & BIT0) != 0) || (smpte == NO_LOCK)){		// is everything ok?
	if (smpte == NO_LOCK){		// is everything ok?
	   reset_enable = NO;
	   reset_counter = RESET_VECTOR_CONSTANT;
		
	   if (vertical_sync_counter >= 1500){
	   	  //dialnorm_settings ^= BIT0;
	   
	   	  //CLI(); //disable all interrupts
 		  ALTERA_read_write();
//#ifdef M6205CE
		  ALTERA_read_write();
		  if (pdialnorm_settings != dialnorm_settings){
		  	 CAT552reset(55000);
			 pdialnorm_settings = dialnorm_settings;
			 dialnorm_change = YES;
			 }
//#endif
			 
	   	  //SEI(); //re-enable interrupts
 		  error0 = ALTERA_ALIGNMENT_CHECK();
	   	  altera_buffer_constant = ALTERA_BUFFER_METADATA;
		  vertical_sync_counter = 0;
		  vertical_sync_received = NO;
		  }
	   else
	      vertical_sync_counter++;
	   }
	else if ((PINC & BIT0) != 0){		// is everything ok?
	   //reset_enable = YES;
	  // dialnorm_settings ^= BIT0;
	   
	   //raw_data_tx = NO;
	   //CLI(); //disable all interrupts
 	   ALTERA_read_write();
//#ifdef M6205CE
		  ALTERA_read_write();
	   if (pdialnorm_settings != dialnorm_settings){
		  	 CAT552reset(55000);
			 pdialnorm_settings = dialnorm_settings;
			 dialnorm_change = YES;
			 }
//#endif
	   	  
	   //SEI(); //re-enable interrupts
 	   error0 = ALTERA_ALIGNMENT_CHECK();
	   altera_buffer_constant = ALTERA_BUFFER_METADATA;
	   vertical_sync_received = YES;
	   vertical_sync_counter = 0;
	   }
	else {		// is everything ok?
	   if (vertical_sync_counter >= 1500){
	   	  //dialnorm_settings ^= BIT0;
	   	  //CLI(); //disable all interrupts
 		  ALTERA_read_write();
//#ifdef M6205CE
		  ALTERA_read_write();
		  if (pdialnorm_settings != dialnorm_settings){
		  	 CAT552reset(55000);
			 pdialnorm_settings = dialnorm_settings;
			 dialnorm_change = YES;
			 }
//#endif
	   	  
	   	  //SEI(); //re-enable interrupts
 		  error0 = ALTERA_ALIGNMENT_CHECK();
	   	  altera_buffer_constant = ALTERA_BUFFER_METADATA;
		  vertical_sync_counter = 0;
		  vertical_sync_received = NO;
		  }
	   else
	      vertical_sync_counter++;
	   }
	
#ifdef ALTERA_CHECK	
	while(error0){  //SYNC has not been received
		  CLI();
		  }
#endif
   						   
	WDR();
	
	READ_GS1559_STATUS();
	PROCESS_SDI_LOCK_STATUS();
	
	if (psmpte != smpte){
	   if (smpte == NO_LOCK)
	   	  sdi_no_lock_occurred = YES;
	   psmpte = smpte;
	   }
	
	   
	vertical_sync_received = NO;
	
	WDR();
	
#ifdef GPI_ENABLED
	READ_GPI();
	DEBOUNCE_GPI1();
	DEBOUNCE_GPI2();
#endif
#ifdef EXTERNAL_AES_INPUTS	
	Astatus = CS8416_READ_LOCK_ALL();
	Astatus = INVERT_DATA(Astatus);
#endif	
//	PROCESS_AUDIO_INFORMATION();
	
	//DOLBY_DECODER_STATUS()

	WDR();
	    	 
	REFRESH_LEDS();							       // refresh the front panel leds
	
	WDR();
	
#ifdef CAN_ENABLED
	CAN_FUNCTIONS();
#endif
		if (save_settings){
	   	  save_settings = NO;
	   	  SAVE_INFORMATION_EEPROM();
	   	  }

//	if (line_number_LSB != 0)
//	   NOP();
	}
}

