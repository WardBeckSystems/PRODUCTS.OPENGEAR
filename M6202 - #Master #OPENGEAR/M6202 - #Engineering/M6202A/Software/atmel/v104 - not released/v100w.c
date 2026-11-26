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

// DECLARATIONS

unsigned int no_lock_counter = NO_LOCK_CHIRP_CONSTANT_OFF;
unsigned char audio_leds_on = YES;
unsigned int metadata_counter = METADATA_CHIRP_CONSTANT;
unsigned char format_alternate = DOLBY_AC3;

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
unsigned char INVERT_DATA(unsigned char data);
void REFRESH_LEDS(void);
void DATA_INITIALIZATION(void);
unsigned char MIRROR(unsigned char data);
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
 DDRD  = 0x01;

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
void NO_LOCK_CHIRP(void)
{
 if (!no_lock_counter){
  	if (audio_leds_on){
	   audio_leds_on = NO;
	   no_lock_counter = NO_LOCK_CHIRP_CONSTANT_OFF;
	   }
	else{
	   audio_leds_on = YES;
	   no_lock_counter = NO_LOCK_CHIRP_CONSTANT_ON;
	   }
	}
 else
 	no_lock_counter--;
}
/*************************************************************************/
void METADATA_CHIRP(void)
{
 if (!metadata_counter){
  	metadata_counter = METADATA_CHIRP_CONSTANT;
	if (format_alternate == DOLBY_AC3){
	   format_alternate = DOLBY_E;
	   }
	else{
	   format_alternate = DOLBY_AC3;
	   }
	}
 else
 	metadata_counter--;
}
/*************************************************************************/
void REFRESH_LEDS(void)
{
 unsigned char no1_set = NO;
 
 DD_located = NO;
 E_located = NO;
 /*
 if (CD){
 	// check the first group audio status
	GR1_LED_OFF;
	GR2_LED_OFF;
	GR3_LED_OFF;
	GR4_LED_OFF;
		
	switch(group_sel1){
			
		case GROUP1:
			if ((AUDIO1 != NO) || (AUDIO2 != NO))
			   GR1_LED_ON;
        	else{
 	 	   	   if (audio_leds_on)
		   		  GR1_LED_ON;
	           else
		   		  GR1_LED_OFF;
               }
			break;
	 
	 	case GROUP2:
			if ((AUDIO1 != NO) || (AUDIO2 != NO))
			   GR2_LED_ON;
        	else{
 	 	   	   if (audio_leds_on)
		   		  GR2_LED_ON;
	           else
		   		  GR2_LED_OFF;
               }
	        
			break;
	 
	    case GROUP3:
			if ((AUDIO1 != NO) || (AUDIO2 != NO))
			   GR3_LED_ON;
        	else{
 	 	   	   if (audio_leds_on)
		   		  GR3_LED_ON;
	           else
		   		  GR3_LED_OFF;
               }
	        
			break;
	 
	 	case GROUP4:
			if ((AUDIO1 != NO) || (AUDIO2 != NO))
			   GR4_LED_ON;
        	else{
 	 	   	   if (audio_leds_on)
		   		  GR4_LED_ON;
	           else
		   		  GR4_LED_OFF;
               }
	        
			break;
	 
	 	default:
	   		GR1_LED_OFF;
       		GR2_LED_OFF;
       		GR3_LED_OFF;
       		GR4_LED_OFF;
       		}
		
	switch(group_sel2){
		case GROUP1:
			if ((AUDIO3 != NO) || (AUDIO4 != NO))
			   GR1_LED_ON;
        	else{
 	 	   	   if (audio_leds_on)
		   		  GR1_LED_ON;
	           else
		   		  GR1_LED_OFF;
               }
	        
			break;
	 
	 	case GROUP2:
			if ((AUDIO3 != NO) || (AUDIO4 != NO))
 			   GR2_LED_ON;
        	else{
 	 	   	   if (audio_leds_on)
		   		  GR2_LED_ON;
	           else
		   		  GR2_LED_OFF;
               }
	        
			break;
	 
	    case GROUP3:
			if ((AUDIO3 != NO) || (AUDIO4 != NO))
			   GR3_LED_ON;
        	else{
 	 	   	   if (audio_leds_on)
		   		  GR3_LED_ON;
	           else
		   		  GR3_LED_OFF;
               }
	        
			break;
	 
	 	case GROUP4:
			if ((AUDIO3 != NO) || (AUDIO4 != NO))
			   GR4_LED_ON;
        	else{
 	 	   	   if (audio_leds_on)
		   		  GR4_LED_ON;
	           else
		   		  GR4_LED_OFF;
               }
	        
			break;
	 
	 	default:
	   		GR1_LED_OFF;
       		GR2_LED_OFF;
       		GR3_LED_OFF;
       		GR4_LED_OFF;
       		}
		}
	 
 else{
 	GR1_LED_OFF;
    GR2_LED_OFF;
    GR3_LED_OFF;
    GR4_LED_OFF;
    }
 
 */
 // if both Dolby AC3 and Dolby E are present than alternate leds to reflect where
 // the compressed audio is located.
 if ((aes1_led == DOLBY_AC3) || (aes2_led == DOLBY_AC3) || (aes3_led == DOLBY_AC3) || (aes4_led == DOLBY_AC3))
 	//DD_LED_ON;
	DD_located = YES;
 else
// 	DD_LED_OFF;
	NOP();
	

 if ((aes1_led == DOLBY_E) || (aes2_led == DOLBY_E) || (aes3_led == DOLBY_E) || (aes4_led == DOLBY_E))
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
	   }
	else if (aes1_led == DOLBY_AC3){
	   	  AES1_LED_ON;
		  aes1_lock = DOLBY_AC3;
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
    }
   }
 else{
  aes1_lock = NO_LOCK;
  AES1_LED_OFF;
  DOLBY1_LED_OFF;
  }
    
	
 // PROCESS AES 2 LED
 if (AUDIO2 != NO){
  if (aes2_led != PCM){
 	if ((E_located == NO) && (DD_located == NO)){
	   aes2_lock = LOCK;
  	   AES2_LED_ON;
	   DOLBY2_LED_OFF;
	   }
	else if (aes2_led == DOLBY_AC3){
	   	  aes2_lock = DOLBY_AC3;
  		  AES2_LED_ON;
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
    }
   }
 else{
  aes2_lock = NO_LOCK;
  AES2_LED_OFF;
  DOLBY2_LED_OFF;
  }  
	
  // PROCESS AES 3 LED
 if (AUDIO3 != NO){
  if (aes3_led != PCM){
 	if ((E_located == NO) && (DD_located == NO)){
	   aes3_lock = LOCK;
  	   AES3_LED_ON;
	   DOLBY3_LED_OFF;
	   }
	else if (aes3_led == DOLBY_AC3){
	   	  aes3_lock = DOLBY_AC3;
  		  AES3_LED_ON;
		  //if (no1_set == YES)
		  	 if (format_alternate == DOLBY_AC3){
		  	 	//AES3_LED_ON;
				DOLBY3_LED_ON;
			 	//DD_LED_ON;
			 	}
		     else if (format_alternate == DOLBY_E){
		  	 	//AES3_LED_OFF;
				DOLBY3_LED_ON;
			 	//DD_LED_OFF;
			 	}
		  	}
	else if (aes3_led == DOLBY_E){
	   	  aes3_lock = DOLBY_E;
  		  AES3_LED_ON;
		  //if (no1_set == YES)
		  	 if (format_alternate == DOLBY_E){
		  	 	//AES3_LED_ON;
				DOLBY3_LED_ON;
			 	//E_LED_ON;
			 	}
		     else if (format_alternate == DOLBY_AC3){
		  	 	//AES3_LED_OFF;
				DOLBY3_LED_ON;
			 	//E_LED_OFF;
			 	}
		  	}
	}
  else{
 	//AES3_LED_OFF;
	aes3_lock = LOCK;
  	AES3_LED_ON;
	DOLBY3_LED_OFF;
    }
   }
 else{
  aes3_lock = NO_LOCK;
  AES3_LED_OFF;
  DOLBY3_LED_OFF;
  }  
	
 // PROCESS AES 4 LED
 if (AUDIO4 != NO){
  if (aes4_led != PCM){
 	if ((E_located == NO) && (DD_located == NO)){
	   aes4_lock = LOCK;
  	   AES4_LED_ON;
	   DOLBY4_LED_OFF;
	   }
	else if (aes4_led == DOLBY_AC3){
	   	  aes4_lock = DOLBY_AC3;
  		  AES4_LED_ON;
		  //if (no1_set == YES)
		  	 if (format_alternate == DOLBY_AC3){
		  	 	//AES4_LED_ON;
				DOLBY4_LED_ON;
			 	//DD_LED_ON;
			 	}
		     else if (format_alternate == DOLBY_E){
		  	 	//AES4_LED_OFF;
				DOLBY4_LED_ON;
			 	//DD_LED_OFF;
			 	}
		  	}
	else if (aes4_led == DOLBY_E){
	   	  aes4_lock = DOLBY_E;
  		  AES4_LED_ON;
		  //if (no1_set == YES)
		  	 if (format_alternate == DOLBY_E){
		  	 	//AES4_LED_ON;
				DOLBY4_LED_ON;
			 	//E_LED_ON;
			 	}
		     else if (format_alternate == DOLBY_AC3){
		  	 	//AES4_LED_OFF;
				DOLBY4_LED_ON;
			 	//E_LED_OFF;
			 	}
		  	}
	}
  else{
 	//AES4_LED_OFF;
	aes4_lock = LOCK;
  	AES4_LED_ON;
	DOLBY4_LED_OFF;
    }
   }
 else{
  aes4_lock = NO_LOCK;
  AES4_LED_OFF;
  DOLBY4_LED_OFF;
  }
    	
 
 // if both Dolby AC3 and Dolby E are present than alternate leds to reflect where
 // the compressed audio is located.
 if (!(E_located && DD_located)){
 	if ((aes1_led == DOLBY_AC3) || (aes2_led == DOLBY_AC3) || (aes3_led == DOLBY_AC3) || (aes4_led == DOLBY_AC3))
 	   //DD_LED_ON;
	   NOP();
    else
 	   //DD_LED_OFF;
	   NOP();
	   
 	if ((aes1_led == DOLBY_E) || (aes2_led == DOLBY_E) || (aes3_led == DOLBY_E) || (aes4_led == DOLBY_E))
 	   //E_LED_ON;
	   NOP();
 	else
 	   //E_LED_OFF;
	   NOP();
	}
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
 
 DOLBY_INITIALIZATION();
 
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
   
   ALTERA13 = MIRROR(ALTERA13);
   //ALTERA13 = INVERT_DATA(ALTERA13);
   
//   dip_switch_enabled = YES;
//   dashboard_enabled = YES;
   
  if ((ALTERA13 & BIT6) != 0){ // OFF =1 
 	dip_switch_enabled = YES;
	}
   else
 	 dip_switch_enabled = NO;
	 
   if ((ALTERA13 & BIT7) != 0){
 	dashboard_enabled = YES;
	}
   else
  	 dashboard_enabled = NO;
	 

   if (dip_switch_enabled == NO){
 	RESTORE_INFORMATION_EEPROM();
	audio1 = group_sel1 << 1;
	audio2 = group_sel2 << 1;
	}
   else{
    group_sel1 = 0;
	group_sel2 = 0;
	audio1 = 0;
	audio2 = 0;
	pod31_mode = 0;
	//auto_swap = NO;
	auto_swap = YES;
	os = 0;
	//cat_input = 0;
	dolby_off_110 = NO;
	
	
/*	if (Dolby_card_installed == YES){
	   data = (ALTERA13 & BIT5);
	   if (data == 0)
	   	 pod31_mode += 1;
	
	   data = (ALTERA13 & BIT4);
	   if (data == 0)
	   	 pod31_mode += 2;
	   }
	else*/
	   pod31_mode = 0;
		   
			
/*	// auto swap enable, looks for compressed audio in any channel other input 1
	data = (ALTERA13 & BIT3);
	if (data != 0)
	  auto_swap = YES;
	   
	// balanced output with discrete dolby outputs otherwise, raw demuxed outputs
	data = (ALTERA13 & BIT2);
	if (data != 0)
	  dolby_off_110 = YES;*/
	
	// demux 1st group selector
	if ((ALTERA13 & BIT1) == 0)
	  audio1 += 2;
	if ((ALTERA13 & BIT0) == 0)
	  audio1 += 4;
	
	group_sel1 = audio1 >> 1;
	
	  
	// demux 2nd group selector
	if ((ALTERA13 & BIT3) == 0)
	  audio2 += 2;
	if ((ALTERA13 & BIT2) == 0)
	  audio2 += 4;
	
	group_sel2 = audio2 >> 1;
	
	
	}
	    
	// Write data to ALTERA
    ALTERA_write();
	
	
   //	
   //DOLBY_DECODER_STATUS();
   
   //mod_address = moduleAddress(slot_address);
   DATA_SETUP();
   CANinit();
     
 while(1){
    
	DOLBY_DECODER_STATUS();
		 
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
	PROCESS_AUDIO_INFORMATION();				// translate the audio information for the REST_VECTOR
	
//	RESET_VECTOR = 0xFF;
//	RESET_VECTOR1 = 0xFF;
			 		 
	// Write data to ALTERA
	ALTERA_write();  // write data to altera
	// Read data from ALTERA
	ALTERA_read();	   		 			   		 // read data from altera (6 bytes)
	// Process Dip Switches from ALTERA
	PROCESS_DIP_SWITCHES();  				    // read the rear panel dip switches
	// Process Audio format form ALTERA
	PROCESS_AUDIO_FORMAT();		 	   			// read the SMPTE337M data
		 	
	WDR();
			 
	/**********************************************************/
	//FOR PROCESSING THE FIRST GROUP OF AUDIO
	//OR altera1,7 and altera2,7 for audio1 led
	AUDIO1 = Audio1_Detect(ALTERA1, ALTERA2, sd_hd);   // READ ALTERA1,7 OR ALTERA2,7 pin
	PROCESS_AUDIO1_DETECT();		   	   		 // process the audio1 information
	 
	//OR altera3,7 and altera4,7 for audio2 led
	AUDIO2 = Audio2_Detect(ALTERA3, ALTERA4, sd_hd);	 // READ ALTERA3,7 OR ALTERA4,7 pin
	PROCESS_AUDIO2_DETECT();		   	   		 // process the audio2 information
	
	WDR();
	 		
	// ALTERA Error Checking
	ERROR2 = ALIGNMENT_CHECK(ALTERA6);			   // check if data from altera is aligned
	TRANSLATE_ERROR2(ERROR2);				   	   // read ERROR2
	DEBOUNCE_ERROR2();					   	   	   // if the ERROR2 is ALIGNED for 255 good DATA
	PROCESS_ALIGNMENT_CHECK();					   // if ERROR2 occurs than re-configure
	 
	ERROR_CHECK3 = COMPARE_AUDIO1_AUDIO2();	   // check if audio1 and audio2 count are similar
	TRANSLATE_ERROR3(ERROR_CHECK3);			   // read ERROR3
	DEBOUNCE_ERROR3();					   	   	   // if the ERROR3 is DIFFERENCE IS GOOD for 255 good DATA
	PROCESS_SAMPLE12_COMPARE();				   // if ERROR3 occurs than adjust RESET_VECTOR
		 
	ERROR_CHECK4 = COMPARE_AUDIO3_AUDIO4();	   // check if audio3 and audio4 count are similar
	TRANSLATE_ERROR4(ERROR_CHECK4);			   // read ERROR4
	DEBOUNCE_ERROR4();					   	   	   // if the ERROR4 is DIFFERENCE IS GOOD for 255 good DATA
	PROCESS_SAMPLE34_COMPARE();				   // if ERROR4 occurs than adjust RESET_VECTOR
	
	WDR();
	
	/**********************************************************/
	//FOR PROCESSING THE SECOND GROUP OF AUDIO
	//OR altera1,7 and altera2,7 for audio3 led
	AUDIO3 = Audio3_Detect(ALTERA7, ALTERA8, sd_hd);   // READ ALTERA1,7 OR ALTERA2,7 pin
	PROCESS_AUDIO3_DETECT();		   	   		   // process the audio1 information
	 
	//OR altera3,7 and altera4,7 for audio4 led
	AUDIO4 = Audio4_Detect(ALTERA9, ALTERA10, sd_hd);	 // READ ALTERA3,7 OR ALTERA4,7 pin
	PROCESS_AUDIO4_DETECT();		   	   		   // process the audio2 information
	
	WDR();
	
	ERROR_CHECK2_3 = COMPARE_AUDIO5_AUDIO6();	   // check if audio1 and audio2 count are similar
	TRANSLATE_ERROR2_3(ERROR_CHECK2_3);			   // read ERROR3
	DEBOUNCE_ERROR2_3();					   	   	   // if the ERROR3 is DIFFERENCE IS GOOD for 255 good DATA
	PROCESS_SAMPLE56_COMPARE();				   // if ERROR3 occurs than adjust RESET_VECTOR
		 
	ERROR_CHECK2_4 = COMPARE_AUDIO7_AUDIO8();	   // check if audio3 and audio4 count are similar
	TRANSLATE_ERROR2_4(ERROR_CHECK2_4);			   // read ERROR4
	DEBOUNCE_ERROR2_4();					   	   	   // if the ERROR4 is DIFFERENCE IS GOOD for 255 good DATA
	PROCESS_SAMPLE78_COMPARE();				   // if ERROR4 occurs than adjust RESET_VECTOR
	
	PROCESS_GROUP_COMPARE1();					   // check if group select has changed
	
	PROCESS_HD_SD_COMPARE();					   // check if HD or SD has changed
	
	RESET_VECTOR = TRANSLATE_RESET_VECTOR(ERROR3, ERROR4, ERROR2_3, ERROR2_4, ERROR5, ERROR6); // bring error information to the RESET_VECTOR
	//RESET_VECTOR = TRANSLATE_RESET_VECTOR(ERROR3, ERROR4, ERROR5, ERROR6); // bring error information to the RESET_VECTOR
	//PORTC = PROCESS_RESET_VECTOR(PORTC, RESET_MASK); // send AES RESET VECTOR INFORMATION
	
	/**********************************************************
	//FOR PROCESSING THE SECOND GROUP OF AUDIO
	//OR altera1,7 and altera2,7 for audio3 led
	AUDIO3 = Audio3_Detect(ALTERA7, ALTERA8, sd_hd);   // READ ALTERA1,7 OR ALTERA2,7 pin
	PROCESS_AUDIO3_DETECT();		   	   		   // process the audio1 information
	 
	//OR altera3,7 and altera4,7 for audio4 led
	AUDIO4 = Audio4_Detect(ALTERA9, ALTERA10, sd_hd);	 // READ ALTERA3,7 OR ALTERA4,7 pin
	PROCESS_AUDIO4_DETECT();		   	   		   // process the audio2 information
	
	WDR();
	 		
	// ALTERA Error Checking
	ERROR2_1 = ALIGNMENT_CHECK(ALTERA12);			   // check if data from altera is aligned
	TRANSLATE_ERROR2_2(ERROR2_1);				   	   // read ERROR2
	DEBOUNCE_ERROR2_2();					   	   	   // if the ERROR2 is ALIGNED for 255 good DATA
	PROCESS_ALIGNMENT_CHECK2();					   // if ERROR2 occurs than re-configure
	 
	
	ERROR_CHECK2_3 = COMPARE_AUDIO5_AUDIO6();	   // check if audio1 and audio2 count are similar
	TRANSLATE_ERROR2_3(ERROR_CHECK2_3);			   // read ERROR3
	DEBOUNCE_ERROR2_3();					   	   	   // if the ERROR3 is DIFFERENCE IS GOOD for 255 good DATA
	PROCESS_SAMPLE56_COMPARE();				   // if ERROR3 occurs than adjust RESET_VECTOR
		 
	ERROR_CHECK2_4 = COMPARE_AUDIO7_AUDIO8();	   // check if audio3 and audio4 count are similar
	TRANSLATE_ERROR2_4(ERROR_CHECK2_4);			   // read ERROR4
	DEBOUNCE_ERROR2_4();					   	   	   // if the ERROR4 is DIFFERENCE IS GOOD for 255 good DATA
	PROCESS_SAMPLE78_COMPARE();				   // if ERROR4 occurs than adjust RESET_VECTOR
	*/
	
	PROCESS_GROUP_COMPARE2();					   // check if group select has changed
	
	PROCESS_HD_SD_COMPARE();					   // check if HD or SD has changed

	RESET_VECTOR1 = TRANSLATE_RESET_VECTOR1(ERROR2_3, ERROR2_3, ERROR2_3, ERROR2_3, ERROR2_5, ERROR2_6); // bring error information to the RESET_VECTOR
	
	/*************************************************************/
	
	// UPDATE THE LEDS ON THE FRONT DISPLAY
	NO_LOCK_CHIRP();						       // for chirping audio leds for no lock
	METADATA_CHIRP();							   // for chirping metadata leds for E and DD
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

