#ifndef __D6202B_H
#define __D6202B_H

#define AES1_AVAILABLE
//#define AES2_AVAILABLE

// APPLICATION SPECIFIC DEFINES

#define COM_ACTIVITY_LED_ON	   PORTB |= BIT0
#define COM_ACTIVITY_LED_OFF   PORTB &= ~BIT0
#define COM_ERROR_LED_ON   	   PORTB |= BIT1
#define COM_ERROR_LED_OFF  	   PORTB &= ~BIT1
#define REF1_LED_ON	   	   	   PORTB |= BIT2
#define REF1_LED_OFF   	   	   PORTB &= ~BIT2
#define REF2_LED_ON	   	   	   PORTB |= BIT3
#define REF2_LED_OFF   	   	   PORTB &= ~BIT3

#define LOCK1_LED_ON	   	   PORTE |= BIT0
#define LOCK1_LED_OFF   	   PORTE &= ~BIT0
#define NO_LOCK1_LED_ON	   	   PORTE |= BIT1
#define NO_LOCK1_LED_OFF   	   PORTE &= ~BIT1
#define EQ1_LED_ON	   	   	   PORTE |= BIT3
#define EQ1_LED_OFF   	   	   PORTE &= ~BIT3
#define LOCK2_LED_ON	   	   PORTE |= BIT4
#define LOCK2_LED_OFF   	   PORTE &= ~BIT4
#define NO_LOCK2_LED_ON	   	   PORTE |= BIT5
#define NO_LOCK2_LED_OFF   	   PORTE &= ~BIT5
#define EQ2_LED_ON	   	   	   PORTE |= BIT7
#define EQ2_LED_OFF   	   	   PORTE &= ~BIT7

#define EQ1_SWITCH			   PINE & BIT2
#define EQ2_SWITCH			   PINE & BIT6
#define REF2_SWITCH		   	   PINA & BIT0
#define REF1_SWITCH		   	   PINA & BIT1
#define OUT2_SWITCH		  	   PINA & BIT2
#define OUT1_SWITCH		   	   PINA & BIT3
#define OUT2_SWITCH1	  	   PINA & BIT3
#define OUT1_SWITCH1	   	   PINA & BIT7

//#define	altera_reset 		   BIT0	//PC0

//#define INPUT1_MASK				   0x01
//#define INPUT2_MASK				   0x02
//#define INPUT3_MASK				   0x04
//#define INPUT4_MASK				   0x08
//#define INPUT_MASK_MODE1		   0x03

#define EQ_PUSHBUTTON_MASK 	 	   0x03
#define EQ_PUSHBUTTON_DEBOUNCE	   255

#define OUTPUT1					   0
#define OUTPUT2					   1
#define OUTPUT_1x8				   0
#define OUTPUT_2x4				   1
#define OUTPUT_1x8_SRC			   2

#define INACTIVE				   0
#define ACTIVE					   1

#define DISABLED				   0
#define ENABLED					   1

#define AES1					   0
#define AES2					   1

#define DIP_SWITCHES_PIN		   PINA

// CAN RX/TX

#define CAN_TX					PORTD &= ~BIT7
#define CAN_RX					PORTD |= BIT7

// BOARD SPECIFIC CONSTANTS

#define BOARD_ISSUE	  		   		  3
#define SOFTWARE_VERSION			  3

#define SMPTE_ALARM

extern unsigned char dip_switches;
extern unsigned char input1, input2;
extern unsigned char dip_switch_enabled;
extern unsigned char src_reset, src_reset_count;

#endif
