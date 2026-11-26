//ICC-AVR V7 
// Target : AT90CAN128 VIA ATMEGA128 WIZARD
// Crystal: 8.0000Mhz
// PRODUCT: OPEN GEAR (M6202A)
// DATE: APRIL 1, 2008
// VERSION: V101

// Modified so the COM ERROR LED nevers turns on.


//#include <iom128v.h>
#include <ioCAN128v.h>
#include <macros.h>
#include <eeprom.h>		//The EEPROM read and write functions
#include "common.h"
#include "M6202.h"
#include "CANmsg.h"
#include "common.h"
#include "paramdef.h"
#include "OpenGear.h"
#include "ADC.h"
#include "Dashboard.h"
#include "CAN.h"

// CONSTANTS

#define BIT_COUNTER  	8
//#define LOCK_COUNTER 	200
#define LOCK_COUNTER 	25

#define AUDIO_SYNC_ERROR_COUNTER	    40
#define SD_CLOCK_PHASE_ERROR_COUNTER 	2
#define GLOBAL_RESET_COUNTER		 	40

#define ERROR_COUNTER				2000
//#define ERROR_COUNTER1				4000

#define GLOBAL_RESET				PORTA &= ~BIT5
#define NORMAL_OPERATION			PORTA |= BIT5

// DECLARATIONS

unsigned int no_lock_counter = NO_LOCK_CHIRP_CONSTANT_OFF;
unsigned char audio_leds_on = YES;
unsigned int metadata_counter = METADATA_CHIRP_CONSTANT;
unsigned char format_alternate = DOLBY_AC3;
unsigned char aes1_chact, aes2_chact, aes3_chact, aes4_chact, aes5_chact, aes6_chact, aes7_chact, aes8_chact;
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
unsigned char dialnorm_counter =0;
unsigned char group1_mux_detect;
unsigned char sd_fifo_full;


unsigned char mod_address = 0;

unsigned char slot_address = 0, pslot_address = 0;

extern unsigned char board_revision;
 
// from M6202A.c

extern unsigned char CD, AUDIO1, AUDIO2, AUDIO3, AUDIO4;
extern unsigned char aes1_led, aes2_led, aes3_led, aes4_led;
extern unsigned char ALTERA1, ALTERA2, ALTERA3, ALTERA4, ALTERA5, ALTERA6;
extern unsigned char ALTERA7, ALTERA8, ALTERA9, ALTERA10, ALTERA11, ALTERA12;
extern unsigned char ALTERA13, ALTERA14, ALTERA15, ALTERA16, ALTERA17, ALTERA18;
extern unsigned char rc_byp, smpte, sd_hd, lock60;
extern unsigned char ERROR1, ERROR2, ERROR3, ERROR4, ERROR5, ERROR6;
extern unsigned char ERROR_CHECK3, ERROR_CHECK4, ERROR_CHECK5, ERROR_CHECK6;
extern unsigned char ERROR_CHECK2_3, ERROR_CHECK2_4, ERROR_CHECK2_5, ERROR_CHECK2_6;
extern unsigned char RESET_VECTOR, RESET_VECTOR1;
extern unsigned char ERROR2_1, ERROR2_2, ERROR2_3, ERROR2_4, ERROR2_5, ERROR2_6;
extern unsigned char DD_located;
extern unsigned char E_located;

extern unsigned char pALTERA13;


// PROTOTYPES

void port_init(void);
void watchdog_init(void);
void initialization(void);
void wait(int time);
void REFRESH_LEDS(void);
void DATA_INITIALIZATION(void);
void NO_LOCK_CHIRP(void);
void METADATA_CHIRP(void);

// from M6202A.c

extern void ALTERA_RESET(unsigned int delay);//proto power up reset
extern void ALTERA_write(void);//shift bits into altera
extern void ALTERA_read(void);//shift 120 bits out store in altera1-18
extern unsigned char read_data(void);//read byte from altera , used by altera read
extern unsigned char read_data1(void);//read byte from altera , used by altera read
extern unsigned char read_data2(void);//read byte from altera , used by altera read
extern void write_data(unsigned char data_out);

// these are the subroutines pertaining to SDI processing

extern unsigned char SDI_Carrier_Detect(unsigned char data);
extern void TRANSLATE_INPUT(unsigned char data);
extern void DEBOUNCE_INPUT(void);
extern void TRANSLATE_ERROR2(unsigned char data);
extern void DEBOUNCE_ERROR2(void);
extern void TRANSLATE_ERROR3(unsigned char data);
extern void DEBOUNCE_ERROR3(void);
extern void TRANSLATE_ERROR4(unsigned char data);
extern void DEBOUNCE_ERROR4(void);
extern void PROCESS_CARRIER_DETECT(void);
extern unsigned char Audio1_Detect(unsigned char data1, unsigned char data2, unsigned char format);
extern unsigned char Audio2_Detect(unsigned char data3, unsigned char data4, unsigned char format);
extern void PROCESS_AUDIO1_DETECT(void);
extern void PROCESS_AUDIO2_DETECT(void);
extern void PROCESS_AUDIO_INFORMATION(void);

// these are the subroutines pertaining to data manipulation

extern unsigned char READ_SWITCHES(unsigned char data);
extern unsigned char OUTPUT_LEDS(unsigned char data, unsigned char mask);
extern unsigned char COMPARE_AUDIO1_AUDIO2(void);
extern unsigned char COMPARE_AUDIO3_AUDIO4(void);
extern unsigned char SAMPLE_COUNT(unsigned char data1, unsigned char data2);
extern unsigned char SAMPLE_COMPARE(unsigned char condition, unsigned char data1, unsigned char data2);
extern unsigned char ISOLATE_VECTOR(unsigned char mask, unsigned char data);
extern unsigned char ISOLATE_DATA(unsigned char input, unsigned char mask, unsigned char yes_or_no);

extern unsigned char TRANSLATE_RESET_VECTOR(unsigned char error1, unsigned char error2, unsigned char error3, unsigned char error4, unsigned char error5, unsigned char error6);
extern unsigned char TRANSLATE_RESET_VECTOR1(unsigned char error1, unsigned char error2, unsigned char error3, unsigned char error4, unsigned char error5, unsigned char error6);

extern void DOLBY_INITIALIZATION(void);
extern void PROCESS_HD_SD_CONTROL(void);
extern void READ_GS1560_STATUS(void);
extern void PROCESS_SDI_LOCK_STATUS(void);

extern void PROCESS_DIP_SWITCHES(void);
extern void PROCESS_AUDIO_FORMAT(void);

extern unsigned char ALIGNMENT_CHECK(unsigned char data);
extern void PROCESS_ALIGNMENT_CHECK(void);
extern void PROCESS_SAMPLE12_COMPARE(void);
extern void PROCESS_SAMPLE34_COMPARE(void);
extern void PROCESS_SAMPLE56_COMPARE(void);
extern void PROCESS_SAMPLE78_COMPARE(void);

extern unsigned char Audio1_Detect(unsigned char data1, unsigned char data2, unsigned char format);
extern unsigned char Audio2_Detect(unsigned char data1, unsigned char data2, unsigned char format);
extern unsigned char Audio3_Detect(unsigned char data1, unsigned char data2, unsigned char format);
extern unsigned char Audio4_Detect(unsigned char data1, unsigned char data2, unsigned char format);

extern void PROCESS_AUDIO1_DETECT(void);
extern void PROCESS_AUDIO2_DETECT(void);
extern void PROCESS_AUDIO3_DETECT(void);
extern void PROCESS_AUDIO4_DETECT(void);

extern unsigned char COMPARE_AUDIO1_AUDIO2(void);
extern unsigned char COMPARE_AUDIO3_AUDIO4(void);
extern unsigned char COMPARE_AUDIO5_AUDIO6(void);
extern unsigned char COMPARE_AUDIO7_AUDIO8(void);

extern void TRANSLATE_ERROR2_3(unsigned char data);
extern void TRANSLATE_ERROR2_4(unsigned char data);

extern void TRANSLATE_ERROR2(unsigned char data);
extern void DEBOUNCE_ERROR2(void);
extern void TRANSLATE_ERROR3(unsigned char data);
extern void DEBOUNCE_ERROR3(void);
extern void TRANSLATE_ERROR4(unsigned char data);
extern void DEBOUNCE_ERROR4(void);

extern void DEBOUNCE_ERROR2_2(void);
extern void DEBOUNCE_ERROR2_3(void);
extern void DEBOUNCE_ERROR2_4(void);

extern void PROCESS_GROUP_COMPARE1(void);
extern void PROCESS_GROUP_COMPARE2(void);

extern void PROCESS_HD_SD_COMPARE(void);

// CAN SUBROUTINES

extern void DATA_SETUP(void);

//from CAN.c

extern void CANinit(void);
//extern void CANRX(void);
extern unsigned char parameter_change, parameter_refresh;
extern unsigned char parameter_tx_complete;
extern void CANTX_BUFFER_CHECK(void);
extern void CAN_FUNCTIONS(void);

void CANinit_temp(void);

/**************************************************/
//  SUBROUTINES
/**************************************************/
void port_init(void)
{
 PORTA = 0xBF;		//Altera 0 through 7
 DDRA  = 0xBF;

 PORTB = 0xFF; 		
 DDRB  = 0xFF;
 
 PORTC = 0x01;		//Altera 8 through 15
 DDRC = 0x01;
 
 PORTD = 0x01;
 DDRD  = 0x81;

 PORTE = 0x02;
 DDRE  = 0x66;		//bit 1 tx output

 PORTF = 0x08;
 DDRF  = 0x0C;

 PORTG = 0x10;
 DDRG  = 0x17;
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
 DOLBY1_LED_OFF;
 DOLBY2_LED_OFF;
 DOLBY3_LED_OFF;
 DOLBY4_LED_OFF;
 AES1_LED_OFF;
 AES2_LED_OFF;
 AES3_LED_OFF;
 AES4_LED_OFF;
 SD_LED_OFF;
 HD_LED_OFF;
 COM_ACTIVITY_LED_OFF;
 ERROR_LED_OFF;
 COM_ERROR_LED_OFF;
}
/*****************************************************************/
unsigned int INVERT_INT_DATA(unsigned int data)
{
 unsigned int i;
 
 i = data ^ 0xFFFF;				   //invert data

 return i;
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
 else if (CD){
 	HD_LED_OFF;
	ERROR_LED_OFF;
	SD_LED_ON;
	}
 else{
 	HD_LED_OFF;
	SD_LED_OFF;
	ERROR_LED_ON;
	}

#ifdef EXTERNAL_AES
 if (aes_lock1 == YES)
 	AES_LED1_ON;
 else
    AES_LED1_OFF;
	
 if (aes_lock2 == YES)
 	AES_LED2_ON;
 else
    AES_LED2_OFF;
#endif

if (sdi_format == HD_FORMAT){ 
 if ((audio_group_detect & BIT0) != 0){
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
	
	AES1_LED_ON;
	}
 else{
    aes1_lock = NO_LOCK;
	aes2_lock = NO_LOCK;
	AES1_LED_OFF;
	}
 
 if ((audio_group_detect & BIT1) != 0){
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
	
	AES2_LED_ON;
	}
 else{
    aes3_lock = NO_LOCK;
	aes4_lock = NO_LOCK;
	AES2_LED_OFF;
	}
 
 if ((audio_group_detect & BIT2) != 0){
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
	   
	AES3_LED_ON;
	}
 else{
    aes5_lock = NO_LOCK;
	aes6_lock = NO_LOCK;
	AES3_LED_OFF;
	}

 if ((audio_group_detect & BIT3) != 0){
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
	   
	AES4_LED_ON;
	}
 else{
    aes7_lock = NO_LOCK;
	aes8_lock = NO_LOCK;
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

	 aes1_chact = AES1_ACTIVE;
	 }
  else{
  	 aes1_lock = NO;
	 aes1_chact = NO;
	 }
  
  if ((INVERT_INT_DATA(Emb_Astatus) & (0x000C)) == 0){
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
	
	aes2_chact = AES2_ACTIVE;
	 
	}
  else{
  	 aes2_lock = NO;
	 aes2_chact = NO;
	 }
  
  if ((INVERT_INT_DATA(Emb_Astatus) & (0x0030)) == 0){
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
	
	aes3_chact = AES3_ACTIVE;
	}
  else{
  	 aes3_lock = NO;
	 aes3_chact = NO;
	 }
  
  if ((INVERT_INT_DATA(Emb_Astatus) & (0x00C0)) == 0){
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
	
	aes4_chact = AES4_ACTIVE;
		
	}
  else{
  	 aes4_lock = NO;
	 aes4_chact = NO;
	 }
  
  if ((INVERT_INT_DATA(Emb_Astatus) & (0x0300)) == 0){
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
	 
	 aes5_chact = AES5_ACTIVE;
	 
	}
  else{
  	 aes5_lock = NO;
	 aes5_chact = NO;
	 }
  
  if ((INVERT_INT_DATA(Emb_Astatus) & (0x0C00)) == 0){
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
	 
	 aes6_chact = AES6_ACTIVE;
	 
	}
  else{
  	 aes6_lock = NO;
	 aes6_chact = NO;
	 }
  
  if ((INVERT_INT_DATA(Emb_Astatus) & (0x3000)) == 0){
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
	
	aes7_chact = AES7_ACTIVE;
	}
  else{
  	 aes7_lock = NO;
  	 aes7_chact = NO;
	 }
	 
  if ((INVERT_INT_DATA(Emb_Astatus) & (0xC000)) == 0){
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
	
	aes8_chact = AES8_ACTIVE;
	}
  else{
  	 aes8_lock = NO;
	 aes8_chact = NO;
	 }
  
  }

#ifdef VANC_DETECTION  
 if (vanc_detected)
 	METADATA_LED_ON;
 else
  	METADATA_LED_OFF;
#endif

 //if ((aes1_lock)|| (aes2_lock)||(aes3_lock)||(aes4_lock)||(aes5_lock)||(aes6_lock)||(aes7_lock)||(aes8_lock))
 if ((aes1_lock)|| (aes2_lock))
  	 dolby_card_active = raw_dolby_card_active;
 else
  	 dolby_card_active = NO;
  
 if ((aes1_lock > COMPRESSED) || (aes2_lock > COMPRESSED))
 	DOLBY1_LED_ON; 
 else
 	DOLBY1_LED_OFF;

 if ((aes3_lock > COMPRESSED) || (aes4_lock > COMPRESSED))
 	DOLBY2_LED_ON; 
 else
 	DOLBY2_LED_OFF;
	
 if ((aes5_lock > COMPRESSED) || (aes6_lock > COMPRESSED))
 	DOLBY3_LED_ON; 
 else
 	DOLBY3_LED_OFF;
	
 if ((aes7_lock > COMPRESSED) || (aes8_lock > COMPRESSED))
 	DOLBY4_LED_ON; 
 else
 	DOLBY4_LED_OFF;
	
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
#ifdef EXTERNAL_AES
/*************************************************************************/
void PROCESS_AUDIO_INFORMATION(void)
{
 if ((Astatus & BIT0) != 0)  //AES 1 LOCKED
 	aes_lock1 = YES;
 else
    aes_lock1 = NO;
 
 if ((Astatus & BIT1) != 0)  //AES 2 LOCKED
 	aes_lock2 = YES;
 else
    aes_lock2 = NO;
}
/*****************************************************************/
#endif

void ALTERA_SORT(void)
{
 unsigned char i = 0, j = 0, temp = 0;
 
/* // 32 BITS (REG 1)	  		RESERVED
 ALTERA_BUFFER_out[0] = ALIGNED_DATA0;
 ALTERA_BUFFER_out[1] = ALIGNED_DATA1;
 ALTERA_BUFFER_out[2] = ALIGNED_DATA2;
 ALTERA_BUFFER_out[3] = ALIGNED_DATA3;
 
 // 32 BITS (REG 2)	  	  	RESERVED
 ALTERA_BUFFER_out[4] = (audio_groups_enabled << 6);
 ALTERA_BUFFER_out[5] = (hd_audio_clock << 3)|(pcm_delay << 2)|(dialnorm_settings << 0);
 ALTERA_BUFFER_out[6] = 0;//VOLUME_Table(aes_volume_upper,aes_volume_lower);
 ALTERA_BUFFER_out[7] = 0;//VOLUME_Table(volume_upper,volume_lower);
 
 // 32 BITS (REG 3)	  		RESERVED
 ALTERA_BUFFER_out[8] = 0;
 ALTERA_BUFFER_out[9] = 0;
 ALTERA_BUFFER_out[10] = dip_switches2;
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
 ALTERA_BUFFER_out[39] = 0;*/
 
 ALTERA1 = MIRROR(ALTERA1);
 ALTERA2 = MIRROR(ALTERA2);
 ALTERA3 = MIRROR(ALTERA3);
 ALTERA4 = MIRROR(ALTERA4);
 ALTERA5 = MIRROR(ALTERA5);
 
 ALTERA13 = MIRROR(ALTERA13);
 ALTERA14 = MIRROR(ALTERA14);
 ALTERA15 = MIRROR(ALTERA15);
 ALTERA16 = MIRROR(ALTERA16);
 
 //if (data_sync_verified == YES){
 if ((ALTERA6 == 0xA8) && (ALTERA18 == 0xA8)){
/* 	no_more_programs = NO;
	program_count = 1;
 	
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
		//}*/
	
	//smpte = (ALTERA_BUFFER_in[24] & BIT7) >> 7;
 	if (CD != NO_LOCK){
	   //sd = (ALTERA_BUFFER_in[24] & BIT6) >> 6;
 	   //hd = (ALTERA_BUFFER_in[24] & BIT5) >> 5;
	   sd = (sd_hd & BIT4) >> 4;
	   hd = INVERT_DATA(sd_hd & BIT4) >> 4;
 	   frame_rate_50 = (ALTERA1 & BIT0) >> 0;
	   frame_rate_60 = (ALTERA1 & BIT1) >> 1;
	   lock1080 = (ALTERA1 & BIT2) >> 2;
	   lock720 = (ALTERA1 & BIT3) >> 3;
	   lock525 = (ALTERA3 & BIT1) >> 1;
	   lock625 = (ALTERA3 & BIT0) >> 0;
	   lock60_5994 = (ALTERA3 & BIT3) >> 3;
	   frame_rate_24 = (ALTERA3 & BIT4) >> 4;
	   frame_rate_30 = (ALTERA3 & BIT5) >> 5;
	   frame_rate_25 = (ALTERA3 & BIT6) >> 6;
	   
#ifdef VANC_DETECTION	   
	   vanc_detected = (ALTERA_BUFFER_in[26] & BIT7) >> 7;
	   line_number_MSB = (ALTERA_BUFFER_in[26] & (BIT0|BIT1));
	   line_number_LSB = (ALTERA_BUFFER_in[27]);
#endif	   	   
	   Audio_sync_flag = ((ALTERA_BUFFER_in[28] & (BIT7|BIT6)) >> 6) | (0xFC);

	   cat552_map_error_flag = (ALTERA3 & BIT2) >> 2;
	   cat552_error_flag = DOLBY_DECODER_ERROR_PIN;
	   group1_mux_detect = (ALTERA_BUFFER_in[28] & BIT3) >> 3;
	   sd_fifo_full = (ALTERA_BUFFER_in[28] & BIT2) >> 2;

#ifdef GPI_ENABLED
   	   gpi = (ALTERA_BUFFER_in[28] & (BIT1|BIT0));
#endif

 	   //aes2_format = ALTERA_BUFFER_in[29] & (BIT4|BIT3|BIT2|BIT1|BIT0);
	   //aes2_compressed = (ALTERA_BUFFER_in[29] & BIT7) >> 7;
	   //aes1_format = ALTERA_BUFFER_in[30] & (BIT4|BIT3|BIT2|BIT1|BIT0);
	   //aes1_compressed = (ALTERA_BUFFER_in[30] & BIT7) >> 7;
	   audio_group_detect = (ALTERA1 & (BIT7|BIT6|BIT5|BIT4)) >> 4;
	   
	   Emb_Astatus = ALTERA5;
	   Emb_Astatus = Emb_Astatus << 8;
	   Emb_Astatus = Emb_Astatus | ALTERA4;

#ifdef DOLBY_ENABLED
	   raw_dolby_card_active = (ALTERA_BUFFER_in[439] & BIT0)+ 1;
#endif
	   
	   aes1_format = ALTERA13 & (BIT2|BIT1|BIT0);
	   aes1_compressed = (ALTERA13 & BIT3) >> 3;
	   aes2_format = (ALTERA13 & (BIT6|BIT5|BIT4)) >> 4;
	   aes2_compressed = (ALTERA13 & BIT7) >> 7;
	   aes3_format = ALTERA14 & (BIT2|BIT1|BIT0);
	   aes3_compressed = (ALTERA14 & BIT3) >> 3;
	   aes4_format = (ALTERA14 & (BIT6|BIT5|BIT4)) >> 4;
	   aes4_compressed = (ALTERA14 & BIT7) >> 7;
	   aes5_format = ALTERA15 & (BIT2|BIT1|BIT0);
	   aes5_compressed = (ALTERA15 & BIT3) >> 3;
	   aes6_format = (ALTERA15 & (BIT6|BIT5|BIT4)) >> 4;
	   aes6_compressed = (ALTERA15 & BIT7) >> 7;
	   aes7_format = ALTERA16 & (BIT2|BIT1|BIT0);
	   aes7_compressed = (ALTERA16 & BIT3) >> 3;
	   aes8_format = (ALTERA16 & (BIT6|BIT5|BIT4)) >> 4;
	   aes8_compressed = (ALTERA16 & BIT7) >> 7;
	   
	   //sd_reset_only = YES;
	   if ((sd_audio_stable) && (INVERT_DATA(ALTERA2) & (aes1_chact|aes2_chact|aes3_chact|aes4_chact|aes5_chact|aes6_chact|aes7_chact|aes8_chact)) != 0){  
	   	  if ((reset_enable == NO) && (CD) && (sdi_format == SD_FORMAT)){
	   	  	 reset_enable = YES;
		  	 sd_reset_only = NO;
		  	 }
	   	  }
/*	   put back
	   error1 = AUDIO_SYNC_CHECK();
	   if ((sd_audio_stable) && (error1 == YES)){  //TDM Sync error
	   	  reset_enable = YES;
	  	  error1 = NO;
	  	  sd_reset_only = NO;
		  }
*/
//#ifdef M6205CE
	   if ((dolby_enabled) && (sd_audio_stable)){
	   	  DOLBY_DECODER_STATUS();
	   	  DOLBY_CAT552_AUDIO_ERROR_CHECK(); 
		  
		  if (dolby_audio_cat_error == YES){
	   	  	 dolby_audio_cat_error = NO;
	   	  	 reset_enable = YES;
	   	  	 reset_counter = RESET_VECTOR_CONSTANT;
	   	  	 CAT552_RESET(1000);
		  	 }
	
		  }
//#endif
/*	   put back
	   if ((sd_audio_stable) && (sd_fifo_full)){
	   	  if ((reset_enable == NO) && (sdi_format == SD_FORMAT))
	   	  	 reset_enable = YES;
	   	  }
	   if ((sd_audio_stable) && (group1_mux_detect == 0)){
     	  if ((reset_enable == NO) && (sdi_format == SD_FORMAT))
	   	  	 reset_enable = YES;
//			 NOP();
			 
	   	  }
*/	
	   //if (sdi_change){
	   if (((psd != sd) || (phd != hd) || (plock525 != lock525) || (plock625 != lock625) || (pframe_rate_30 != frame_rate_30) || (pframe_rate_24 != frame_rate_24) || (pframe_rate_50 != frame_rate_50) || (pframe_rate_60 != frame_rate_60) || (plock1080 != lock1080) || (plock720 != lock720) || (plock60_5994 != lock60_5994))){
	   	  sdi_change = YES;
		  if (reset_enable == NO)
	   	  	 reset_enable = YES;
	   	  //sdi_change = NO;
		  psd = sd;
	   	  phd = hd;
	   	  pframe_rate_50 = frame_rate_50;
	   	  pframe_rate_60 = frame_rate_60;
	   	  pframe_rate_30 = frame_rate_30;
	   	  pframe_rate_24 = frame_rate_24;
	   	  plock1080 = lock1080;
	   	  plock720 = lock720;
	   	  plock60_5994 = lock60_5994;
	   	  plock625 = lock625;
	   	  plock525 = lock525;
		  }
		  //SD_RESET_INACTIVE;
	   }
	else{
#ifdef GPI_ENABLED
   	   gpi = (ALTERA_BUFFER_in[28] & (BIT1|BIT0));
#endif
	   
	   dolby_card_active = 0;
	   sd = 0;
 	   hd = 0;
 	   frame_rate_50 = 0;
	   frame_rate_60 = 0;
	   lock1080 = 0;
	   lock720 = 0;
	   lock525 = 0;
	   lock625 = 0;
	   lock60_5994 = 0;
#ifdef VANC_DETECTION	   
	   vanc_detected = 0;
	   line_number_MSB = 0;
	   line_number_LSB = 0;
#endif	   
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
	   
	   SD_RESET_ACTIVE;	  //while no sdi input keep sd in reset
	   sd_audio_stable_counter = SD_AUDIO_STABLE_COUNTER_CONSTANT;
	   sd_audio_stable = NO;
	   sdi_format = NO_LOCK;
	   }
	}
  else
  	 NOP();
	 
}
/******************************************************/
void CANinit_temp(void)
{
 unsigned char temp;
 
 // CAN Time Stamp Registers
 CANSTMH = 0x00;
 CANSTML = 0x00;
 // CAN Highest Priority MOb Register
 CANHPMOB = 0x00;
 // CAN General Control Register
 //CANGCON = 0x0A;  // LISTENING MODE
 CANGCON = 0x02;  // NON-LISTENING MODE
 // CAN General Status Register
 CANGSTA = 0x04;
 // CAN General Interrupt Table
 CANGIT = 0x00;	//pg 253
 // CAN General Interrupt Enable Register
 //CANGIE = 0xA0; 	//pg 253
 //CANGIE = 0xA0 | BIT3;
 CANGIE = BIT7 | BIT6 | BIT5 | BIT3 | BIT2 | BIT1;
 //CANGIE = BIT7 | BIT6 | BIT5 | BIT3;
 // CAN bitrate = 1 Mbps for a 8.000 MHz clock
 CANBT1 = 0x00;
 CANBT2 = 0x04;
 //CANBT3 = 0x13;
 CANBT3 = 0x12;
 
 STANDBY_MODE();
}

/****************************************************/
// MAIN
/****************************************************/
void main()
{
 unsigned char data = 0;
 long ad_result_sum = 0;
 int samples=0, ad_result_high = 0, ad_result_low = 1023;

 initialization();
 DATA_INITIALIZATION();
 CAN_RX;
 
 CANinit_temp();
 
 wait(3000);
 wait(3000);
 wait(3000);
 wait(3000);
 wait(3000);
 
 wait(63000);
 wait(63000);
 wait(63000);
 wait(63000);
 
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
   mod_address = moduleAddress(slot_address);
 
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
   mod_address = moduleAddress(slot_address);
 
 ALTERA_RESET(1000);
 
 wait(3000);
 wait(3000);
 wait(3000);
 wait(3000);
 wait(3000);
 
 //DOLBY_INITIALIZATION();
 
/* while (counter != 0){
 	   WDR();
	   AD_CONVERTER_SETUP();
	   slot_address = ADDRESS_TABLE(ad_result);
		
	   if (slot_address != pslot_address)
		   counter = COUNTER_CONSTANT;
	   pslot_address = slot_address;
	   }
	   */
   WDR();
   
   // Write data to ALTERA
   ALTERA_write();  // write data to altera
   // Read data from ALTERA
   ALTERA_read();	   		 			   		 // read data from altera (6 bytes)
   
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
 
   // Write data to ALTERA
   ALTERA_write();  // write data to altera
   // Read data from ALTERA
   ALTERA_read();	   		 			   		 // read data from altera (6 bytes)
   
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
 
   // Write data to ALTERA
   ALTERA_write();  // write data to altera
   // Read data from ALTERA
   ALTERA_read();	   		 			   		 // read data from altera (6 bytes)
   //	
/*  I WILL NEED IT BACK IN   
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
 
   		// Write data to ALTERA
   		ALTERA_write();  // write data to altera
   		// Read data from ALTERA
   		ALTERA_read();	   		 			   		 // read data from altera (6 bytes)
   		}
		
   DOLBY_DECODER_STATUS();
*/   
   //DIP_SWITCHES = MIRROR(DIP_SWITCHES);
   //DIP_SWITCHES = INVERT_DATA(DIP_SWITCHES);
   
//   dip_switch_enabled = YES;
//   dashboard_enabled = YES;
   
  if ((DIP_SWITCHES & BIT6) != 0){ // OFF =1 
 	dip_switch_enabled = YES;
	}
   else
 	 dip_switch_enabled = NO;
	 
   if ((DIP_SWITCHES & BIT7) != 0){
 	dashboard_enabled = YES;
	}
   else
  	 dashboard_enabled = NO;
	 

   if (dip_switch_enabled == NO){
 	RESTORE_INFORMATION_EEPROM();
	}
   else{

	dolby_selector = 0;
	group3_sel = GROUP3;
	downmix_settings = LTRT;
	dolby_swap = NO;
	dolby_enabled = YES;
	dialnorm_settings = DISABLED;
	pcm_metadata = ENABLED;
	
//	if ((DIP_SWITCHES & BIT0) == 0)
//	  dolby_selector += 4;
//	if ((DIP_SWITCHES & BIT1) == 0)
//	  dolby_selector += 2;
	if ((DIP_SWITCHES & BIT2) != 0)
	  dolby_enabled = NO;
	
	//if (dolby_enabled == NO)
	//  	 dolby_selector = 4;
	//  else{
	  if ((DIP_SWITCHES & BIT4) == 0)
	  	 dolby_selector += 4;
	  if ((DIP_SWITCHES & BIT5) == 0)
	  	 dolby_selector += 2;
	  if ((DIP_SWITCHES & BIT3) == 0)
	   	 dolby_selector += 1;
	//  }
	 
	
		 if ((DIP_SWITCHES & BIT4) == 0)
	  	 	group3_sel += 2;
		 if ((DIP_SWITCHES & BIT5) == 0)
	  	 	group3_sel += 1;
	
	}
	    
	// Write data to ALTERA
    ALTERA_write();
	
	
   //	
   //DOLBY_DECODER_STATUS();
   
   //mod_address = moduleAddress(slot_address);
   DATA_SETUP();
   CANinit();
   
   CAN_TX;
   
 while(1){
    
	//DOLBY_DECODER_STATUS();
		 
	WDR();
	
 	//read GS1560 status bits  
 	READ_GS1560_STATUS();
	//LOCK STATUS 
 	PROCESS_SDI_LOCK_STATUS();
	//Is it SD(1) or HD(0) from GS1560    
 	PROCESS_HD_SD_CONTROL();
	
	// add CD debounce here
	TRANSLATE_INPUT(CD);				   	   // read CD
	DEBOUNCE_INPUT();					   	   // if the CD is locked for 255 good SDI
		 
	// Read group from PortA and relay information to ALTERA
	//PROCESS_AUDIO_INFORMATION();				// translate the audio information for the REST_VECTOR
	
	// Process Dip Switches from ALTERA
	PROCESS_DIP_SWITCHES();  				    // read the rear panel dip switches
		 		 
	// Write data to ALTERA
	ALTERA_write();  // write data to altera
	// Read data from ALTERA
	ALTERA_read();	   		 			   		 // read data from altera (6 bytes)
	ALTERA_SORT();
	//ALTERA_read_write();
  	//ALTERA_read_write();
	if ((pdialnorm_settings != dialnorm_settings) || (pdownmix_settings != downmix_settings) || (ppcm_metadata != pcm_metadata)){
	  	 CAT552_RESET(55000);
		 pdialnorm_settings = dialnorm_settings;
		 pdownmix_settings = downmix_settings;
		 ppcm_metadata = pcm_metadata;
		 dialnorm_change = YES;
		 downmix_change = YES;
		 pcm_metadata_change = YES;
		 }
	  
   	  //SEI(); //re-enable interrupts
	  error0 = ALTERA_ALIGNMENT_CHECK();
 //  	  altera_buffer_constant = ALTERA_BUFFER_METADATA;
		  
	// Process Audio format form ALTERA
	//PROCESS_AUDIO_FORMAT();		 	   			// read the SMPTE337M data
		 	
	REFRESH_LEDS();							       // refresh the front panel leds
	
	//SPI_translation();							   //this routine translates the data for the SPI
	//Metadata_translation();						   //this routine translates the metadata
    
	WDR();
	
	CAN_FUNCTIONS();
	
	if (save_settings){
   	   save_settings = NO;
   	   SAVE_INFORMATION_EEPROM();
   	   }
	}
}

