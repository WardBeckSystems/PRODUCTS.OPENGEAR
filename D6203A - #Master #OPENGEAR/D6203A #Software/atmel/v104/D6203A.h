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

#define RESET_HIGH			   PORTB |= BIT2
#define RESET_LOW			   PORTB &= ~BIT2

#define OUT1_SWITCH1	   	   PINA & BIT7
#define OUT1_SWITCH2	   	   PINA & BIT6

#define FPGA4				   PINB & BIT4

#define INTERNAL_REF			   3
#define EXTERNAL_REF			   2
#define REFERENCE_1				   0
#define REFERENCE_2				   1

#define SR_32					   0
#define SR_44					   1
#define SR_48					   2
#define SR_96					   3
#define SR_192					   4

#define TIMER0_GENERATE_500HZ
#define TOGGLE_500HZ_PIN		   PORTB ^= BIT3
#define DIP_SWITCHES_PIN		   PINA

// CAN RX/TX

#define CAN_TX					PORTD &= ~BIT7
#define CAN_RX					PORTD |= BIT7

// CAN REFRESH PARAMETER CONSTANTS

#define SIGNAL_STATUS			  0
#define AES1_LOCK		 		  1
#define SAMPLE_RATE		 		  2
#define REFERENCE		 		  3
#define PARAMETER_MAX			  REFERENCE
#define PARAMETER_MIN			  SIGNAL_STATUS

#define EQ2_ENABLE		 		  3
#define AES1_OUTPUT		 		  4
#define AES2_OUTPUT		 		  5
#define PARAMETER_CHANGE		  10

// BOARD SPECIFIC CONSTANTS

#define BOARD_ISSUE	  		   		  1
#define SOFTWARE_VERSION			  4

#define INTERRUPT

extern void ALTERA_translate(void);
extern void SAVE_INFORMATION_EEPROM(void);
extern void RESTORE_INFORMATION_EEPROM(void);

extern unsigned char dashboard_enabled, dip_switch_enabled;
extern unsigned char INVERT_DATA(unsigned char data);

extern unsigned char reset_adc;
extern unsigned char lock_status_changed;
 
extern unsigned char reference_sel;
extern unsigned char preference_sel;
extern unsigned int clocks_stable_count, reset_count;
extern unsigned char clocks_stable;

extern unsigned char Astatus_change, sample_rate_change;
extern unsigned char dip_switches;
extern unsigned char da_disabled, initial_write;

#endif
