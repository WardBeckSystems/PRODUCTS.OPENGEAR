#ifndef __M6203_H
#define __M6203_H

// CONSTANTS

#define BIT_COUNTER  	8
//#define LOCK_COUNTER 	200
#define LOCK_COUNTER 	25

#define MODE1				 1  // OUT1 = IN1, OUT2 = IN1
#define MODE2				 2	// OUT1 = IN2, OUT2 = IN2
#define MODE3				 3	// OUT1 = IN1, OUT2 = IN2
#define MODE4				 4	// OUT1 = REF1, OUT2 = REF1
#define MODE5				 5	// OUT1 = REF2, OUT2 = REF2
#define MODE6				 6	// INVALID ERROR

// APPLICATION SPECIFIC DEFINES

#define COM_ACTIVITY_LED_ON	   PORTG |= BIT0
#define COM_ACTIVITY_LED_OFF   PORTG &= ~BIT0
#define COM_ERROR_LED_ON   	   PORTB |= BIT7
#define COM_ERROR_LED_OFF  	   PORTB &= ~BIT7
#define ERROR_LED_ON	   	   PORTE |= BIT6
#define ERROR_LED_OFF      	   PORTE &= ~BIT6

#define NO_LOCK_LED_ON	   	   PORTB |= BIT4
#define NO_LOCK_LED_OFF	   	   PORTB &= ~BIT4

#define LOCK_LED_ON	   	   	   PORTB |= BIT0
#define LOCK_LED_OFF   	   	   PORTB &= ~BIT0

#define BYPASS_MODE_ON		   PORTA |= BIT0
#define BYPASS_MODE_OFF		   PORTA &= ~BIT0

#define DDO_MUTE_DISABLED	   PORTA |= BIT6
#define DDO_MUTE_ENABLED	   PORTA &= ~BIT6

#define DATA_NOT_CLOCK_ENABLED PORTA |= BIT7
#define CLOCK_NOT_DATA_ENABLED PORTA &= ~BIT7

#define SR_270_LED_ON		   PORTB |= BIT1
#define SR_270_LED_OFF 		   PORTB &= ~BIT1

#define SR_1G5_LED_ON 		   PORTB |= BIT2
#define SR_1G5_LED_OFF 		   PORTB &= ~BIT2

#define SR_3G0_LED_ON 		   PORTB |= BIT3
#define SR_3G0_LED_OFF 		   PORTB &= ~BIT3

#define SDI_OUTPUTS_ENABLED	   PORTD |= BIT4
#define SDI_OUTPUTS_DISABLED   PORTD &= ~BIT4

//Signal bit mask definitions
#define	lock60_mask			   BIT4	//PA2
#define	los_mask		   	   BIT3	//PA3
#define	SD_HD_mask			   BIT7	//PD7
#define	RC_BYP_mask			   BIT7	//PE7

#define SR_270				 2
#define SR_1G5				 5
#define SR_3G0				 6

#define DATA				 0
#define CLOCK				 1

#define SD					0x80
#define HD					0

#define DOLBY				2
#define SD_FORMAT			1
#define HD_FORMAT			2

//with respect to the AT90CAN128
#define STROBE_READ_LOW     PORTA &= ~BIT1	 	  
#define STROBE_READ_HIGH    PORTA |= BIT1		 
#define STROBE_WRITE_LOW    PORTA &= ~BIT0	 	  
#define STROBE_WRITE_HIGH   PORTA |= BIT0		 
#define ALTERA_CLOCK_LOW    PORTA &= ~BIT2	 	  
#define ALTERA_CLOCK_HIGH   PORTA |= BIT2		 
//#define DATA_READ			PINB & BIT2
#define DATA_READ			PINA & BIT6
#define DATA_READ1			PINC & BIT4
#define DATA_READ2			PINC & BIT3
//#define ALTERA_DATA_WRITE_LOW	 PORTB &= ~BIT1
//#define ALTERA_DATA_WRITE_HIGH   PORTB |= BIT1
#define ALTERA_DATA_WRITE_LOW  PORTA &= ~BIT7
#define ALTERA_DATA_WRITE_HIGH PORTA |= BIT7

#define DOLBY_INSTALLED	       		PINC & BIT2

#define NO_LOCK_CHIRP_CONSTANT_ON	100
#define NO_LOCK_CHIRP_CONSTANT_OFF	600
#define METADATA_CHIRP_CONSTANT		300

// CAN RX/TX

#define CAN_TX					PORTF &= ~BIT7
#define CAN_RX					PORTF |= BIT7

// CAN REFRESH PARAMETER CONSTANTS

#define SDI_FORMAT		 		  0
#define SAMPLE_RATE		 		  1
#define SIGNAL_STATUS			  2

#define OUTPUT1					  2
#define OUTPUT2					  3
#define PARAMETER_MAX			  SIGNAL_STATUS
#define PARAMETER_MIN			  SDI_FORMAT

// BOARD SPECIFIC CONSTANTS

#define BOARD_ISSUE	  		   		  1
#define SOFTWARE_VERSION			  1


#endif

