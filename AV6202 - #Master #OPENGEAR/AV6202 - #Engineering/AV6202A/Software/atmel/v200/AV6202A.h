#ifndef __AV6202A_H
#define __AV6202A_H

//#define AES1_AVAILABLE
//#define AES2_AVAILABLE

// APPLICATION SPECIFIC DEFINES

//#define COM_ACTIVITY_LED_ON	   PORTB |= BIT0
//#define COM_ACTIVITY_LED_OFF   PORTB &= ~BIT0
//#define COM_ERROR_LED_ON   	   PORTB |= BIT1
//#define COM_ERROR_LED_OFF  	   PORTB &= ~BIT1
#define SYNCH_LED_ON  	   	   PORTB |= BIT1
#define SYNCH_LED_OFF  	   	   PORTB &= ~BIT1
#define ERROR_LED_ON	   	   PORTB |= BIT2
#define ERROR_LED_OFF  	   	   PORTB &= ~BIT2

#define HSYNCH			   	   PINC & BIT3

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

#define INACTIVE				   0
#define ACTIVE					   1

#define DIP_SWITCHES_PIN		   PINA

// CAN RX/TX

#define CAN_TX					PORTD &= ~BIT7
#define CAN_RX					PORTD |= BIT7

// BOARD SPECIFIC CONSTANTS

#define BOARD_ISSUE	  		   		  3
//Ali-Rem #define SOFTWARE_VERSION			  1
#define SOFTWARE_VERSION			  0 //Ali-Add

extern unsigned char dip_switches;
extern unsigned char input1, input2;
extern unsigned char dip_switch_enabled;

#endif
