//ICC-AVR V7 
// Target : AT90CAN128 VIA ATMEGA128 WIZARD
// Crystal: 8.0000Mhz
// PRODUCT: OPEN GEAR (D6203A) ISSUE 1
// DATE: APRIL 10, 2007
// VERSION: PROTOTYPE

//#include <iom128v.h>
#include <ioCAN128v.h>
#include <macros.h>
#include <eeprom.h>		//The EEPROM read and write functions
#include "common.h"
#include "D6203A.h"
#include "OpenGear.h"
#include "ADC.h"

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
unsigned char calibration_mode = NO;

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


/* CS8416 function declarations */

void CS8416_write_ALL(unsigned char address, unsigned char data);  //this routine writes data to the audio receiver
void CS8416_write1(unsigned char address, unsigned char data);  //this routine writes data to the audio receiver
void CS8416_write2(unsigned char address, unsigned char data);  //this routine writes data to the audio receiver
void CS8416_write3(unsigned char address, unsigned char data);  //this routine writes data to the audio receiver
void CS8416_write4(unsigned char address, unsigned char data);  //this routine writes data to the audio receiver
void CS8416_write5(unsigned char address, unsigned char data);  //this routine writes data to the audio receiver
unsigned char CS8416_read1(unsigned char address); // this routine reads data from the audio receiver
unsigned char CS8416_read2(unsigned char address); // this routine reads data from the audio receiver
unsigned char CS8416_read3(unsigned char address); // this routine reads data from the audio receiver
unsigned char CS8416_read4(unsigned char address); // this routine reads data from the audio receiver
unsigned char CS8416_read5(unsigned char address); // this routine reads data from the audio receiver
void CS8416_write_data(unsigned char data_out);		  // this routine is within CS8416_write-does actual bit manipulation
unsigned char CS8416_read_data(void);					  // this routine is within CS8416_read-does actual bit manipulation
void RESET_CS8416(void);		  				  // this routine resets the CS8416 when it reacquires lock
void RESET_CS8416_REF(void);
unsigned char CS8416_READ_LOCK_ALL(void);			  // this routine processes all the CS8416 reads
unsigned char CS8416_READ_AUDIO_ALL(void);			  // this routine processes all the CS8416 reads

// from D6201A.c

extern void PROCESS_MODES(void);
extern void PROCESS_EQ_PUSHBUTTONS(void);
extern void TRANSLATE_EQ_PUSHBUTTONS(void);
extern unsigned char READ_SWITCHES(void);
extern void TRANSLATE_SWITCHES(unsigned char data);
extern void DEBOUNCE_PUSHBUTTONS(void);

extern void ALTERA_RESET(unsigned int delay);//proto power up reset
extern void ALTERA_write(void);	  	  		 //shift bits into altera
extern void ALTERA_read(void);				 //shift 120 bits out store in altera1-18
extern unsigned char read_data(void);		 //read byte from altera , used by altera read
extern unsigned char read_data1(void);		 //read byte from altera , used by altera read
extern unsigned char read_data2(void);		 //read byte from altera , used by altera read
extern void write_data(unsigned char data_out);

extern void DATA_SETUP(void);
extern void CAN_TX_TIMER(void);

//from CAN.c

extern void CANinit(void);
extern void CANRX(void);
extern unsigned char parameter_change, parameter_refresh;
extern unsigned char parameter_tx_complete;
extern void CANTX_BUFFER_CHECK(void);
extern void CAN_FUNCTIONS(void);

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

/**************************************************/
void port_init(void)
{
 PORTA = 0xFF;
 DDRA  = 0x00;
 
 PORTB = 0x00;
 DDRB  = 0xEF;
 
 PORTC = 0x00; //m103 output only
 DDRC  = 0xF7;
 
 PORTD = 0x7F;
 DDRD  = 0x80;
 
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

// XDIV  = 0x00; //xtal divider
 CLKPR = 0x00;  // the XDIV in M128 equivalent
  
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
 INTERNAL_LED_ON;
 EXTERNAL_LED_OFF;
 CAL_LED_OFF;
 REF1_LED_OFF;
 REF2_LED_OFF;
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
	 
 if ((OUT2_SWITCH1) == 0){
 	if (output_switch2 != OUTPUT2){
	   select2 = OUTPUT2;
	   output_switch2 = OUTPUT2;
	   }
	}
 else{
 	 if (output_switch2 != OUTPUT2){
	   select2 = OUTPUT2;
	   output_switch2 = OUTPUT2;
	   }
	}
		
}

/********************************************************/
void REFRESH_LEDS(void)
{
 if (select1 == INTERNAL_REF){
 	REF1_LED_OFF;
	REF2_LED_OFF;
	INTERNAL_LED_ON;
	EXTERNAL_LED_OFF;
	aes1_lock = INTERNAL_REF;
	}
 else if (select1 == EXTERNAL_REF){
 	REF1_LED_OFF;
	REF2_LED_OFF;
	EXTERNAL_LED_ON;
	aes1_lock = EXTERNAL_REF;
	INTERNAL_LED_OFF;
	
/*	if ((Astatus & BIT0) != NO_LOCK){
	   aes1_lock = EXTERNAL_REF;
	   INTERNAL_LED_OFF;
	   }
	else{
	   aes1_lock = INTERNAL_REF;
	   INTERNAL_LED_ON;
	   }*/
	}
 else if (select1 == REFERENCE_1){
 	REF1_LED_ON;
	REF2_LED_OFF;
	EXTERNAL_LED_OFF;
	if ((Astatus & BIT0) != NO_LOCK){
	   aes1_lock = REFERENCE_1;
	   INTERNAL_LED_OFF;
	   }
	else{
	   aes1_lock = INTERNAL_REF;
	   INTERNAL_LED_ON;
	   }
	}
 else if (select1 == REFERENCE_2){
 	REF1_LED_OFF;
	REF2_LED_ON;
	EXTERNAL_LED_OFF;
	if ((Astatus & BIT0) != NO_LOCK){
	   aes1_lock = REFERENCE_2;
	   INTERNAL_LED_OFF;
	   }
	else{
	   aes1_lock = INTERNAL_REF;
	   INTERNAL_LED_ON;
	   }
	}

// if (calibration_mode != NO)
// 	CAL_LED_ON;
// else
 	CAL_LED_OFF;
		   
/* 	if (select1 == OUTPUT1){
	   if ((Astatus & BIT0) == NO_LOCK){
	   	  LOCK1_LED_OFF;
	   	  NO_LOCK1_LED_ON;
		  aes1_lock = NO;
		  }
	   else{
	   	  LOCK1_LED_ON;
	   	  NO_LOCK1_LED_OFF;
		  aes1_lock = YES;
		  }
	   
	   if (eq1_active == YES)
		  EQ1_LED_ON;
	   else
		  EQ1_LED_OFF;
	   }
	else{
	   LOCK1_LED_OFF;
	   NO_LOCK1_LED_OFF;
	   EQ1_LED_OFF;
	   eq1_active = NO;
	   aes1_lock = NO;
	   }
	   
	if (select2 == OUTPUT2){
	   if ((Astatus & BIT1) == NO_LOCK){
	   	  LOCK2_LED_OFF;
	   	  NO_LOCK2_LED_ON;
		  aes2_lock = NO;
		  }
	   else{
	   	  LOCK2_LED_ON;
	   	  NO_LOCK2_LED_OFF;
		  aes2_lock = YES;
		  }

   	   if (eq2_active == YES)
	  	  EQ2_LED_ON;
   	   else
	  	  EQ2_LED_OFF;
	   }
	else{
	   LOCK2_LED_OFF;
	   NO_LOCK2_LED_OFF;
	   EQ2_LED_OFF;
	   eq2_active = NO;
	   aes2_lock = NO;
	   }*/
	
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
 
 ALTERA_translate();  	 // write data to altera
	
 wait(3000);
 wait(3000);
 wait(3000);
 wait(3000);
 wait(3000);
 wait(3000);
 wait(3000);
 wait(3000);
     
 WDR();
 
/* #ifdef DEBUG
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
   	   
	   ALTERA_translate();  	 // write data to altera
	   
	   wait(500);
	   	   
 while(1){
   	 	
		// These are routines that deal with the CS8416
		
		WDR();
		
		Astatus = CS8416_READ_LOCK_ALL();
		Astatus = INVERT_DATA(Astatus);
		
		// These board specific routines
		
		WDR();
		
//		PROCESS_EQ_PUSHBUTTONS();
//		MODE_SELECTOR();
//		PROCESS_MODES();
		
		WDR();
		
		ALTERA_translate();  	 // read/write data to altera
		
		WDR();
		
		REFRESH_LEDS();
		
		//wait(500);
		
		#ifndef INTERRUPT
		CANRX();
		#endif
		
		CAN_FUNCTIONS();
			 
		}
}

