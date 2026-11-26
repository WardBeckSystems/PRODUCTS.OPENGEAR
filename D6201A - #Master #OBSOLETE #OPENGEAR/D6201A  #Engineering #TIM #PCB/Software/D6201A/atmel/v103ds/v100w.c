//ICC-AVR V7 
// Target : AT90CAN128 VIA ATMEGA128 WIZARD
// Crystal: 8.0000Mhz
// PRODUCT: OPEN GEAR (D6201A) ISSUE 4
// DATE: JUNE 2, 2008
// VERSION: 1.01

#include "common.h"
#include "Dashboard.h"
#include "Ross Video/product.h"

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

unsigned char eq_pushbuttons = 0;

unsigned char pb_release, pb_counter;
unsigned char pushbuttons, pb=NO, eq_refresh = NO;

unsigned char select1 = OUTPUT1, select2 = OUTPUT2;
unsigned char pselect1 = OUTPUT1, pselect2 = OUTPUT2;
unsigned char output_switch1 = OUTPUT1, output_switch2 = OUTPUT2;
unsigned char dip_switches;

unsigned char slot_address = 0, pslot_address = 0;

unsigned char mod_address = 0;

extern unsigned char board_revision;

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
 DDRB  = 0xFF;
 
 PORTC = 0xFF; //m103 output only
 DDRC  = 0xFD;
 
 PORTD = 0x7F;
 DDRD  = 0x80;
 
 PORTE = 0xFF;
 DDRE  = 0xBB;
 
 PORTF = 0xFF;
 DDRF  = 0x08;
 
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
 
// EEPROM_initialization();

}
/******************************************************/
void DATA_INITIALIZATION(void)
{
 //CS8416_RS1_LOW;		  // take CS8416-1 into of reset
 //CS8416_RS2_LOW;		  // take CS8416-2 into of reset

 LOCK1_LED_OFF;
 NO_LOCK1_LED_OFF;
 LOCK2_LED_OFF;
 NO_LOCK2_LED_OFF;
 REF1_LED_OFF;
 REF2_LED_OFF;
 EQ1_LED_OFF;
 EQ2_LED_OFF;
 COM_ACTIVITY_LED_OFF;
 COM_ERROR_LED_OFF;
}
/********************************************************/
void READ_DIP_SWITCHES(void)
//Because Dashboard can override these settings only acknowledge
//a state change in jumpers.
{
 dip_switches = MIRROR(DIP_SWITCHES_PIN);
}
/********************************************************/
void REFRESH_LEDS(void)
{
 if (input1 == ACTIVE){
  if ((Astatus & BIT0) != 0){
 	LOCK1_LED_ON;
	NO_LOCK1_LED_OFF;
	aes1_lock = YES;
	}
  else{
 	  LOCK1_LED_OFF;
   	  NO_LOCK1_LED_ON;
	  aes1_lock = NO;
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
  }  
  
#ifdef AES2_AVAILABLE
 if (input2 == ACTIVE){
  if ((Astatus & BIT1) != 0){
 	LOCK2_LED_ON;
	NO_LOCK2_LED_OFF;
	aes2_lock = YES;
	}
  else{
 	  LOCK2_LED_OFF;
   	  NO_LOCK2_LED_ON;
	  aes2_lock = NO;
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
  }  
#endif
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
 
 //PORTB |= BIT0;
 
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
 
 ALTERA_RESET(1000);
 
 wait(3000);
 wait(3000);
 wait(3000);
 wait(3000);
 wait(3000);
 
 init_CS8416();
 
 WDR();
 
 READ_DIP_SWITCHES();
 
 //if ((dip_switches & BIT6) != 0){ // OFF =1 
 //	dip_switch_enabled = YES;
//	}
 //else
 	 dip_switch_enabled = NO;
	 
 //if ((dip_switches & BIT7) != 0){
 //	dashboard_enabled = YES;
//	//dip_switch_enabled = NO;
//	}
 //else
  	 dashboard_enabled = YES;
 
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
 wait(3000);
 wait(3000);
 wait(3000);
 
 wait(3000);
 wait(3000);
 wait(3000);
 wait(3000);
 wait(3000);
 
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
   mod_address = moduleAddress(slot_address);
   //RESTORE_INFORMATION_EEPROM();
   DATA_SETUP();
   CANinit();
   CAN_TX;
   
/*   if (dip_switch_enabled == NO)
 	RESTORE_INFORMATION_EEPROM();
   else{
    if ((dip_switches & BIT2) == 0)
   	  tone_generation = YES;
    else
   	   tone_generation = NO;
 */   
	ALTERA_write();
	//}
	// set up the product info
#ifdef WARD_BECK
   setBaseProductInfo("Ward-Beck Systems",
                      "D6201A",
                      "AES DA",
                      "27399.1.1.15",
                      MAIN_SOFTWARE);
#endif
#ifdef ROSS_VIDEO
   setBaseProductInfo("Ross-Video",
                      "ADA-8401-A",
                      "AES DA",
                      "27399.1.1.15",
                      MAIN_SOFTWARE);
#endif
#ifdef COBALT
   setBaseProductInfo("Cobalt Digital",
                      "9251",
                      "AES DA",
                      "27399.1.1.15",
                      MAIN_SOFTWARE);
#endif

 while(1){
   	 	
		// These are routines that deal with the CS8416
		
		WDR();
		
		Astatus = CS8416_READ_LOCK_ALL();
		Astatus = INVERT_DATA(Astatus);
		
		// These board specific routines
		
		WDR();
		
		PROCESS_EQ_PUSHBUTTONS();
		PROCESS_MODES();
		READ_DIP_SWITCHES();
		REFRESH_LEDS();
		
		WDR();
		
		// Write data to ALTERA
		ALTERA_write();  	 // write data to altera
		// Read data from ALTERA
		//ALTERA_read();	 // read data from altera (6 bytes)
		
		WDR();
				
		CAN_FUNCTIONS();
        
		if (save_settings){
	   	   save_settings = NO;
	   	   SAVE_INFORMATION_EEPROM();
	   	   }
		}
}

