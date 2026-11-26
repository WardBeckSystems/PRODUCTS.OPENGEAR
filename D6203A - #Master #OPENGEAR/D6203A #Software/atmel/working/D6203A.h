#ifndef __D6203A_H
#define __D6203A_H

// APPLICATION SPECIFIC DEFINES

#define COM_ACTIVITY_LED_ON	   PORTE |= BIT7
#define COM_ACTIVITY_LED_OFF   PORTE &= ~BIT7
#define COM_ERROR_LED_ON	   PORTB |= BIT0
#define COM_ERROR_LED_OFF  	   PORTB &= ~BIT0
#define REF1_LED_ON	   	   	   PORTE |= BIT2
#define REF1_LED_OFF   	   	   PORTE &= ~BIT2
#define REF2_LED_ON	   	   	   PORTE |= BIT3
#define REF2_LED_OFF   	   	   PORTE &= ~BIT3
#define EXTERNAL_LED_ON	   	   PORTE |= BIT4
#define EXTERNAL_LED_OFF   	   PORTE &= ~BIT4
#define INTERNAL_LED_ON	   	   PORTE |= BIT5
#define INTERNAL_LED_OFF   	   PORTE &= ~BIT5
#define CAL_LED_ON	   	   	   PORTE |= BIT6
#define CAL_LED_OFF   	   	   PORTE &= ~BIT6

#define EQ1_SWITCH			   PINE & BIT2
#define EQ2_SWITCH			   PINE & BIT6
#define REF2_SWITCH		   	   PINA & BIT0
#define REF1_SWITCH		   	   PINA & BIT1
#define OUT2_SWITCH		  	   PINA & BIT2
#define OUT1_SWITCH		   	   PINA & BIT3
#define OUT2_SWITCH1	  	   PINA & BIT6
#define OUT1_SWITCH1	   	   PINA & BIT7

#define INPUT_MASK_MODE1		   0x03

#define EQ_PUSHBUTTON_MASK 	 	   0x03
#define EQ_PUSHBUTTON_DEBOUNCE	   255

#define OUTPUT1					   0
#define OUTPUT2					   1

#define INTERNAL_REF			   0
#define EXTERNAL_REF			   1
#define REFERENCE_1				   2
#define REFERENCE_2				   3

// CAN RX/TX

#define CAN_TX					PORTD &= ~BIT7
#define CAN_RX					PORTD |= BIT7

// CAN REFRESH PARAMETER CONSTANTS

#define AES1_LOCK		 		  0
#define AES2_LOCK		 		  1
#define EQ1_ENABLE		 		  2
#define EQ2_ENABLE		 		  3
#define AES1_OUTPUT		 		  4
#define AES2_OUTPUT		 		  5
#define PARAMETER_MAX			  AES2_OUTPUT
#define PARAMETER_MIN			  AES1_LOCK

// BOARD SPECIFIC CONSTANTS

#define BOARD_ISSUE	  		   		  1
#define SOFTWARE_VERSION			  0

extern void ALTERA_translate(void);

#endif
