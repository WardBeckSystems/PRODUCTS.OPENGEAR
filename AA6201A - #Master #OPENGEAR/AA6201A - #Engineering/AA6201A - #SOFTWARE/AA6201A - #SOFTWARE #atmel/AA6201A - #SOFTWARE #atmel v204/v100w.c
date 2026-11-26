//ICC-AVR V7 
// Target : AT90CAN128 VIA ATMEGA128 WIZARD
// Crystal: 8.0000Mhz
// PRODUCT: OPEN GEAR (AA6201A) ISSUE 1
// DATE: JANUARY 17, 2008
// VERSION: PROTOTYPE

#include "common.h"
#include "Dashboard.h"

// CONSTANTS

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

unsigned char dip_switches;
unsigned int ad_input1, ad_input2;

unsigned char slot_address = 0, pslot_address = 0;

unsigned char mod_address = 0;

extern unsigned char board_revision;

unsigned char boundary_error_counter = 0;

// PROTOTYPES

void port_init(void);
void watchdog_init(void);
void initialization(void);
void REFRESH_LEDS(void);
void DATA_INITIALIZATION(void);
void READ_DIP_SWITCHES(void);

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

/**************************************************/
//  SUBROUTINES
/**************************************************/
void port_init(void)
{
 PORTA = 0xFF;
 DDRA  = 0x00;
 
 PORTB = 0xFF;
 DDRB  = 0x07;
 
 PORTC = 0xFF; //m103 output only
 DDRC  = 0x00;
 
 PORTD = 0x7F;
 DDRD  = 0x80;
 
 PORTE = 0xFF;
 DDRE  = 0xFF;
 
 PORTF = 0xFC;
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
 
 //EEPROM_initialization();

}
/******************************************************/
void DATA_INITIALIZATION(void)
{
 COM_ACTIVITY_LED_OFF;
 CHA_LED_ON;
 CHB_LED_ON;
}
/********************************************************/
void READ_DIP_SWITCHES(void)
//Because Dashboard can override these settings only acknowledge
//a state change in jumpers.
{
 dip_switches = (DIP_SWITCHES_PIN & (BIT6|BIT5|BIT4|BIT3)) << 1;
 //dip_switches = MIRROR(dip_switches);
}
/********************************************************/
void REFRESH_LEDS(void)
{
 if (audio1 == YES)
  CHA_LED_ON;
 else{
  CHA_LED_OFF;
  }
 
 if (audio2 == YES)
  CHB_LED_ON;
 else{
  CHB_LED_OFF;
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
 wait(3000);
 wait(3000);
 wait(3000);
 wait(3000);
 
 wait(3000);
 wait(3000);
 wait(3000);
 wait(3000);
 wait(3000);
 
 //ALTERA_RESET(1000);
 wait(1000);
 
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
   mod_address = moduleAddress(slot_address);
   
 wait(3000);
 wait(3000);
 wait(3000);
 wait(3000);
 wait(3000);
 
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
 
 //init_CS8416();
 
 WDR();
 
 READ_DIP_SWITCHES();
 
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
   
   //slot_address = 10;
   //mod_address = moduleAddress(slot_address);
   ad_result_upper_dashboard = ad_result_upper;
   ad_result_lower_dashboard = ad_result_lower;
   
     
   RESTORE_CALIBRATION_EEPROM();
   
   if (dip_switch_enabled == NO)
 	  RESTORE_INFORMATION_EEPROM();
   else{
  	  dip_switches = INVERT_DATA(dip_switches);
	  //mode = (dip_switches & (BIT5|BIT4)) >> 4;
	  mode = 0;
	  if ((dip_switches & BIT5) != 0)
	  	 mode += 1;
	  if ((dip_switches & BIT4) != 0)
	     mode += 2;
		 
	  if (mode > MONO_CHA)
	   	 mode = MONO_CHA;
	  }
	   
	   
   DATA_SETUP();
   #ifdef CAN_ENABLED
   //CANinit();
   CAN_setup();
   CAN_TX;
   #endif
  
 while(1){
   	 	
		WDR();
		
		AD_CONVERTER_AA6201A_SETUP();
	   	// }


		// These board specific routines
		
		WDR();
		
		//PROCESS_EQ_PUSHBUTTONS();
		PROCESS_MODES();
		READ_DIP_SWITCHES();
		REFRESH_LEDS();
		
		WDR();
		
		#ifdef CAN_ENABLED
		CAN_FUNCTIONS();
        #endif
		
		if (save_settings){
	   	   save_settings = NO;
	   	   SAVE_INFORMATION_EEPROM();
		   SAVE_CALIBRATION_EEPROM();
	   	   }
		}
}

