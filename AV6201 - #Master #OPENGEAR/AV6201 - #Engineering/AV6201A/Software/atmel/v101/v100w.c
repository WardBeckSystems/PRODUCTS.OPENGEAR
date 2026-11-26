//ICC-AVR V7 
// Target : AT90CAN128 VIA ATMEGA128 WIZARD
// Crystal: 8.0000Mhz
// PRODUCT: OPEN GEAR (AV6201A) ISSUE 3
// DATE: DECEMBER 12, 2008
// VERSION: 1.01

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
 
 PORTB = 0x08;
 DDRB  = 0xFF;
 
 PORTC = 0xFF; //m103 output only
 DDRC  = 0xFD;
 
 PORTD = 0x7F;
 DDRD  = 0x80;
 
 PORTE = 0xFF;
 DDRE  = 0xBB;
 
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

/******************************************************/
void DATA_INITIALIZATION(void)
{
 //CS8416_RS1_LOW;		  // take CS8416-1 into of reset
 //CS8416_RS2_LOW;		  // take CS8416-2 into of reset

 ERROR_LED_ON;
 SYNCH_LED_OFF;
// COM_ACTIVITY_LED_OFF;
// COM_ERROR_LED_OFF;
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
  if (hsynch_detected){
 	SYNCH_LED_ON;
	ERROR_LED_OFF;
	}
  else{
 	SYNCH_LED_OFF;
   	ERROR_LED_ON;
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
 
 
/* while (counter != 0){
 	   WDR();
	   AD_CONVERTER_SETUP();
	   slot_address = ADDRESS_TABLE(ad_result);
		
	   if (slot_address != pslot_address)
		   counter = COUNTER_CONSTANT;
	   pslot_address = slot_address;
	   }*/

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
      
   //slot_address = 10;
   mod_address = moduleAddress(slot_address);
   DATA_SETUP();
   CANinit();
   
   CAN_TX;
   
  while(1){
   	 	
		// These are routines that deal with the CS8416
		
		WDR();
		
		//Astatus = CS8416_READ_LOCK_ALL();
		//Astatus = INVERT_DATA(Astatus);
		
		// These board specific routines
		
		WDR();
		
		//PROCESS_EQ_PUSHBUTTONS();
		//PROCESS_MODES();
		//READ_DIP_SWITCHES();
		
		hsynch_detected = LMH1981_VIDEO_DETECT(hsynch_detected);
		REFRESH_LEDS();
		
		WDR();
		
		// Write data to ALTERA
		//ALTERA_write();  	 // write data to altera
		// Read data from ALTERA
		//ALTERA_read();	 // read data from altera (6 bytes)
		
		WDR();
				
		CAN_FUNCTIONS();
        
		}
}

