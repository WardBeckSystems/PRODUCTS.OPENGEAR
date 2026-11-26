#ifndef __D6201A_H
#define __D6201A_H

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

// CS8416 CONSTANTS

#define CS8416_CLK_LOW		   PORTC &= ~BIT2
#define CS8416_CLK_HIGH		   PORTC |= BIT2
#define CS8416_DATA_LOW		   PORTC &= ~BIT3
#define CS8416_DATA_HIGH	   PORTC |= BIT3
#define CS8416_READ_DATA	   PINC & BIT1

#define CS8416_CS1_LOW		   PORTC &= ~BIT6
#define CS8416_CS1_HIGH		   PORTC |= BIT6
#define CS8416_RS1_LOW		   PORTC &= ~BIT7
#define CS8416_RS1_HIGH		   PORTC |= BIT7

#define CS8416_CS2_LOW		   PORTC &= ~BIT4
#define CS8416_CS2_HIGH		   PORTC |= BIT4
#define CS8416_RS2_LOW		   PORTC &= ~BIT5
#define CS8416_RS2_HIGH		   PORTC |= BIT5

#define INPUT1_MASK				   0x01
#define INPUT2_MASK				   0x02
#define INPUT3_MASK				   0x04
#define INPUT4_MASK				   0x08
#define INPUT_MASK_MODE1		   0x03

#define EQ_PUSHBUTTON_MASK 	 	   0x03
#define EQ_PUSHBUTTON_DEBOUNCE	   255

#define OUTPUT1					   0
#define OUTPUT2					   1

//with respect to the AT90CAN128
#define STROBE_READ_LOW     PORTA &= ~BIT1	 	  
#define STROBE_READ_HIGH    PORTA |= BIT1		 
#define STROBE_WRITE_LOW    PORTB &= ~BIT6	 	  
#define STROBE_WRITE_HIGH   PORTB |= BIT6		 
#define ALTERA_CLOCK_LOW    PORTB &= ~BIT7	 	  
#define ALTERA_CLOCK_HIGH   PORTB |= BIT7		 
#define DATA_READ			PINA & BIT6
#define DATA_READ1			PINC & BIT4
#define DATA_READ2			PINC & BIT3
#define ALTERA_DATA_WRITE_LOW  PORTB &= ~BIT5
#define ALTERA_DATA_WRITE_HIGH PORTB |= BIT5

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
#define SIGNAL_STATUS			  6
#define PARAMETER_MAX			  SIGNAL_STATUS
#define PARAMETER_MIN			  AES1_LOCK

// BOARD SPECIFIC CONSTANTS

#define BOARD_ISSUE	  		   		  3
#define SOFTWARE_VERSION			  0

#endif
