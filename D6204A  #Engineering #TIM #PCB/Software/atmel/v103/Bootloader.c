#include "common.h"
#include "D6204A.h"
#include "OpenGear.h"
#include "CAN.h"
#include "Dashboard.h"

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

#define COM_ACTIVITY_LED_ON	   PORTE |= BIT4
#define COM_ACTIVITY_LED_OFF   PORTE &= ~BIT4
#define COM_ERROR_LED_ON	   PORTE |= BIT5
#define COM_ERROR_LED_OFF  	   PORTE &= ~BIT5
#define LOCK_LED_ON	   	   	   PORTE |= BIT0
#define LOCK_LED_OFF   	   	   PORTE &= ~BIT0
#define NO_LOCK_LED_ON	   	   PORTE |= BIT1
#define NO_LOCK_LED_OFF    	   PORTE &= ~BIT1
#define EQ_LED_ON			   PORTE |= BIT3
#define EQ_LED_OFF   	   	   PORTE &= ~BIT3

/**************************************************/
//  SUBROUTINES
/**************************************************/
extern void BOOTLOADER_CAN_FUNCTIONS(void);

/****************************************************/
// MAIN
/****************************************************/
//#pragma text:bootloader

void Bootloader_main(void)
{
 SEI();
 LOCK_LED_OFF;
 NO_LOCK_LED_OFF;
 EQ_LED_OFF;
 COM_ACTIVITY_LED_OFF;
 COM_ERROR_LED_OFF;

  WDR();
  while(1){
		
		LOCK_LED_ON;
		
		WDR();
		
		BOOTLOADER_CAN_FUNCTIONS();
		
		}
}
//#pragma text:text

