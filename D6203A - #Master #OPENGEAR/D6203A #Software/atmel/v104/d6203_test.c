//ICC-AVR application builder : 3/4/2008 1:49:44 PM
// Target : M128
// Crystal: 8.0000Mhz

#include <ioCAN128v.h>
#include <macros.h>
#include "common.h"
#include "cs84xx.h"
#include "CAN.h"
#include "Dashboard.h"


void wait(int time);
void REFRESH_LEDS(void);
void port_init(void);
void watchdog_init(void);
void init_devices(void);
unsigned char INVERT_DATA(unsigned char data);
void NO_LOCK_CHIRP(void);
void READ_DIP_SWITCHES(void);
unsigned char MIRROR(unsigned char data);

unsigned char select1 = 0, pselect1 = 0;
unsigned char slot_address = 0, pslot_address = 0;
unsigned char dip_switches;

unsigned char mod_address = 0;

unsigned char chirp_on;
unsigned int no_lock_counter;
unsigned char Astatus_temp;


#define MULTIPLIER		   1
#define ADC_RESET_CONSTANT 5714   //1 cycle = 175us or 5714 cycles = 1 sec
#define RESET_MAX 		  2
unsigned char no_of_adc_resets = 0;

/***********************************************************/
void port_init(void)
{
 PORTA = 0xFF;
 DDRA  = 0x00;
 
 PORTB = 0x00;
 DDRB  = 0xEC;
 
 PORTC = 0x00; //m103 output only
 DDRC  = 0x37;
 
 PORTD = 0x00;
 DDRD  = 0x80;
 
 PORTE = 0x00;
 DDRE  = 0xFF;
 
 PORTF = 0xFF;
 DDRF  = 0x00;
 
 PORTG = 0x00;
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

/**********************************************************************/
//call this routine to initialize all peripherals
void init_devices(void)
{
 //stop errant interrupts until set up
 CLI(); //disable all interrupts
// XDIV  = 0x00; //xtal divider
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
}
/************************************************************/
unsigned char INVERT_DATA(unsigned char data)
{
 unsigned char i;
 
 i = data ^ 0xFF;				   //invert data

 return i;
}  
/********************************************************/
void READ_DIP_SWITCHES(void)
//Because Dashboard can override these settings only acknowledge
//a state change in jumpers.
{
 //dip_switches = MIRROR(DIP_SWITCHES_PIN);
 dip_switches = DIP_SWITCHES_PIN;
 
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
/*****************************************************/
#define LOCK_CONSTANT	25
void main(void)
{
 unsigned char i = 0;
 long ad_result_sum = 0;
 int samples=0, ad_result_high = 0, ad_result_low = 1023;

 init_devices();
 CAN_RX;
 RESET_LOW;
 PORTE &= ~BIT0;
 da_disabled = YES;
 
 while (i<15){
 	wait(50000);  //50ms of delay
	i++;
	}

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
 
 wait(30000);
 wait(30000);
 wait(30000);
 wait(30000);
 wait(30000);  //150 ms delay
  
 init_CS8416();
 
 reference_sel = INTERNAL_REF;
 reference = INTERNAL_REF;
 sample_rate = SR_48;
 ALTERA_write();
 initial_write = NO;
 
 RESET_HIGH;
 PORTE |= BIT0;
 
 while (i<15){
 	wait(50000);  //50ms of delay
	i++;
	}

 RESET_LOW;
 PORTE &= ~BIT0;
 
 READ_DIP_SWITCHES();
 dip_switches = MIRROR(dip_switches);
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
 
 
 
/* wait(3000);
 wait(3000);
 wait(3000);
 wait(3000);
 wait(3000);  //45 ms of delay thus far
 */
 RESET_HIGH;
 
/* while (counter != 0){
 	WDR();
	AD_CONVERTER_SETUP();
	slot_address = ADDRESS_TABLE(ad_result);
		
	if (slot_address != pslot_address)
	   counter = COUNTER_CONSTANT;
	pslot_address = slot_address;
	}

 mod_address = moduleAddress(slot_address);*/
 
 //PORTB |= BIT7;   // turn on bit 7 reset
 //PORTB |= BIT6;   // turn on bit 6 vcal
 DATA_SETUP();
 CAN_setup();
 
 if (dip_switch_enabled == NO)
 	RESTORE_INFORMATION_EEPROM();
 else{
  	READ_DIP_SWITCHES();
	dip_switches = INVERT_DATA(dip_switches);
 
    reference = 0;
    if ((dip_switches & BIT6) != 0)
 	   reference += 1;
    if ((dip_switches & BIT7) != 0)
       reference += 2;
	
    sample_rate = 0;
    if ((dip_switches & BIT3) != 0)
 	   sample_rate += 1;
    if ((dip_switches & BIT4) != 0)
 	   sample_rate += 2;
    if ((dip_switches & BIT5) != 0)
       sample_rate += 4;
 
    if (sample_rate > 4)
 	   sample_rate = 4;
    }
   
 //RESET_HIGH;
 da_disabled = NO;
 
 CAN_TX;
 
 while(1){
 	//PORTA |= 0x80;   // turn on bit 7 
 	WDR();
	
	READ_DIP_SWITCHES();
 	
	Astatus_temp = CS8416_READ_LOCK_ALL();
	Astatus = INVERT_DATA(Astatus_temp) & BIT0;
	
	ALTERA_write();
	
	if (reference_sel != preference_sel){
 	   preference_sel = reference_sel;
	   reset_adc = YES;
	   no_of_adc_resets = 0;
	   }
 	
	if ((ALTERA1 & (BIT1|BIT0)) != pALTERA1){
	   pALTERA1 = ALTERA1 & (BIT1|BIT0);
	   reset_adc = YES;
	   no_of_adc_resets = 0;
	   }

	if (reset_adc == YES){
	   if ((reference_sel == preference_sel) && (sample_rate == psample_rate)){// && ((ALTERA1 & (BIT1|BIT0)) == pALTERA1)){
	      if (reset_count >= ADC_RESET_CONSTANT){
		  	 reset_adc = NO;
			 reset_count = 0;
			 no_of_adc_resets++;
			 }
		  else{
		     reset_count++;
			 reset_adc = YES;
	   		 }
		  }
	   }
    
		   
	NO_LOCK_CHIRP();
	REFRESH_LEDS();
  	
	WDR();
				
	CAN_FUNCTIONS();
	
	if (save_settings){
	    save_settings = NO;
	    SAVE_INFORMATION_EEPROM();
	    }
		
    if (sample_rate != psample_rate){
 	   sample_rate_change = YES;
	   psample_rate = sample_rate;
	   if (reference_sel == INTERNAL_REF){
	   	  reset_adc = YES;
		  no_of_adc_resets = 0;
	   	  }
	   }
	
	if (Astatus != pAstatus){
 	   Astatus_change = YES;
	   pAstatus = Astatus;
	   lock_status_changed = YES;
	   }
	
	if (lock_status_changed == YES){
	   if (Astatus != NO_LOCK){
	   	  if (clocks_stable_count >= LOCK_CONSTANT){
		   	 clocks_stable = YES;
			 lock_status_changed = NO;
			 }
		  else{
		     clocks_stable_count++;
			 clocks_stable = NO;
	   		 }
		  }
	   else{
	      clocks_stable = NO;
		  clocks_stable_count = NO;
		  }
	   }
	else{
	   clocks_stable_count = 0;
	   }
	
	//clocks_stable = YES;
	  
	if (reset_adc == YES)
	   RESET_LOW;
	else
	   RESET_HIGH;
	 
	if ((reset_adc == NO) && (no_of_adc_resets < RESET_MAX)){
	   // wait 100 ms
	   i = 0;
	   while (i<2){
 	   	  wait(50000);  //50ms of delay
	   	  i++;
	   	  }
       
	   //lock_status_changed = YES;
	   reset_adc = YES;
	   }
 
	}
}
/*********************************************************/
void wait(int time)
{
	while(time){
		WDR();
		time--;
		}
			  
}	 
/******************************************************************/
void REFRESH_LEDS(void)
{
 if (reference == INTERNAL_REF){
 	REF1_LED_OFF;
	REF2_LED_OFF;
	INTERNAL_LED_ON;
	EXTERNAL_LED_OFF;
	}
 else if (reference == EXTERNAL_REF){
 	REF1_LED_OFF;
	REF2_LED_OFF;
	if (Astatus != 0){
	   EXTERNAL_LED_ON;
	   INTERNAL_LED_OFF;
	   }
    else{ 
	   INTERNAL_LED_ON;
	   if (chirp_on)
	   	  EXTERNAL_LED_ON;
	   else
	      EXTERNAL_LED_OFF;
	   } 	   
	}
 else if (reference == REFERENCE_1){
 	REF2_LED_OFF;
	EXTERNAL_LED_OFF;
	
	if (Astatus != 0){
	   REF1_LED_ON;
	   INTERNAL_LED_OFF;
	   }
    else{ 
	   INTERNAL_LED_ON;
	   if (chirp_on)
	   	  REF1_LED_ON;
	   else
	      REF1_LED_OFF;
	   } 	   
	}
 else if (reference == REFERENCE_2){
 	REF1_LED_OFF;
	EXTERNAL_LED_OFF;
	if (Astatus != 0){
	   REF2_LED_ON;
	   INTERNAL_LED_OFF;
	   }
    else{ 
	   INTERNAL_LED_ON;
	   if (chirp_on)
	   	  REF2_LED_ON;
	   else
	      REF2_LED_OFF;
	   } 	   
	}
 
 //if ((ALTERA1 & BIT4) != 0)
 if (reset_adc == YES)
 	CAL_LED_ON;
 else
    CAL_LED_OFF;
	
}
/*************************************************************************/
void NO_LOCK_CHIRP(void)
{
 if (!no_lock_counter){
  	if (chirp_on){
	   no_lock_counter = NO_LOCK_CHIRP_CONSTANT_OFF;
	   chirp_on = NO;
	   }
	else{
	   no_lock_counter = NO_LOCK_CHIRP_CONSTANT_ON;
	   chirp_on = YES;
	   }
	}
 else
 	no_lock_counter--;
}
