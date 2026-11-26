#ifndef __D6204A_H
#define __D6204A_H

#define AES1_AVAILABLE

// APPLICATION SPECIFIC DEFINES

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

#define EQ1_SWITCH			   PINE & BIT2
#define EQ2_SWITCH			   PINE & BIT6

#define OUT1_SWITCH1		   PINA & BIT7
#define OUT1_SWITCH2		   PINA & BIT6
#define OUT1_SWITCH3		   PINA & BIT5
#define OUT1_SWITCH4		   PINA & BIT4
#define OUT2_SWITCH1		   PINA & BIT3
#define OUT2_SWITCH2		   PINA & BIT2
#define OUT2_SWITCH3		   PINA & BIT1
#define OUT2_SWITCH4		   PINA & BIT0

#define DIP_SWITCHES_PIN		   PINA

#define EQ_PUSHBUTTON_MASK 	 	   0x01
#define EQ_PUSHBUTTON_DEBOUNCE	   255

#define ML1						   BIT0
#define ML2						   BIT1
#define ML3						   BIT2
#define MR1						   BIT3
#define MR2						   BIT4
#define MR3						   BIT5

// CAN RX/TX

#define CAN_TX					PORTD &= ~BIT4
#define CAN_RX					PORTD |= BIT4

// CAN REFRESH PARAMETER CONSTANTS

#define SIGNAL_STATUS			  0
#define AES1_LOCK		 		  1
#define EQ1_ENABLE		 		  2
#define PARAMETER_MAX			  EQ1_ENABLE
#define PARAMETER_MIN			  SIGNAL_STATUS

// BOARD SPECIFIC CONSTANTS

#define BOARD_ISSUE	  		   		  1
#define SOFTWARE_VERSION			  1

// from D6204A.c

extern unsigned char dip_switches;
extern unsigned char dip_switch_enabled;

extern void PROCESS_MODES(void);
extern void PROCESS_EQ_PUSHBUTTONS(void);
extern void TRANSLATE_EQ_PUSHBUTTONS(void);
extern unsigned char READ_SWITCHES(void);
extern void TRANSLATE_SWITCHES(unsigned char data);
extern void DEBOUNCE_PUSHBUTTONS(void);

extern unsigned char MIRROR(unsigned char data);
extern unsigned char INVERT_DATA(unsigned char data);

#endif
