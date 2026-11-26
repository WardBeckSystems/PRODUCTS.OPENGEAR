#ifndef __AA6201A_H
#define __AA6201A_H

// APPLICATION SPECIFIC DEFINES

#define COM_ACTIVITY_LED_ON	   PORTB |= BIT0
#define COM_ACTIVITY_LED_OFF   PORTB &= ~BIT0
#define CHB_LED_ON   	   	   PORTB |= BIT1
#define CHB_LED_OFF  	   	   PORTB &= ~BIT1
#define CHA_LED_ON	   	   	   PORTB |= BIT2
#define CHA_LED_OFF   	   	   PORTB &= ~BIT2
#define COM_ERROR_LED_ON	   PORTC |= BIT3
#define COM_ERROR_LED_OFF      PORTC &= ~BIT3

#define U1_A_HIGH			   PORTE |= BIT5
#define U1_A_LOW		   	   PORTE &= ~BIT5
#define U1_B_HIGH		   	   PORTE |= BIT4
#define U1_B_LOW			   PORTE &= ~BIT4
#define U1_C_HIGH		   	   PORTE |= BIT3
#define U1_C_LOW			   PORTE &= ~BIT3
#define U5_A_HIGH		   	   PORTE |= BIT7
#define U5_A_LOW			   PORTE &= ~BIT7
#define U5_C_HIGH		   	   PORTE |= BIT6
#define U5_C_LOW			   PORTE &= ~BIT6

#define STEREO					   0
#define MONO					   1
#define MONO_CHA				   2
#define MONO_CHB				   3

#define INPUT1					   0
#define INPUT2					   1
#define INACTIVE				   250

#define ACTIVE					   1

#define CONSTANT_20dBu			   893   //0x37D
#define CONSTANT_25dBu			   499   //0x1F3
#define CONSTANT_30dBu			   273   //0x111
#define CONSTANT_35dBu			   147   //0x93
#define CONSTANT_40dBu			   78    //0x4E
#define CONSTANT_45dBu			   39	 //0x27
#define CONSTANT_50dBu			   23	 //0x17
#define CONSTANT_55dBu			   0x3
#define CONSTANT_60dBu			   0x3
#define CONSTANT_MAX			   50

#define SILENCE_20dBu	   		   0
#define SILENCE_25dBu			   1
#define SILENCE_30dBu			   2
#define SILENCE_35dBu			   3
#define SILENCE_40dBu			   4
#define SILENCE_45dBu			   5
#define SILENCE_50dBu			   6
#define SILENCE_55dBu			   7
#define SILENCE_60dBu			   8

#define DIP_SWITCHES_PIN		   PINB

// CAN RX/TX

#define CAN_TX					PORTD &= ~BIT7
#define CAN_RX					PORTD |= BIT7

// BOARD SPECIFIC CONSTANTS

#define BOARD_ISSUE	  		   		  3
#define SOFTWARE_VERSION			  4

extern unsigned char dip_switches;
extern unsigned char input1;
extern unsigned char dip_switch_enabled;
extern unsigned char input;
extern unsigned int input2_count;
extern unsigned int input1_count;

extern void AD_CONVERTER_AA6201A_SETUP(void);
extern void PROCESS_MODES(void);
extern unsigned char CALIBRATION_TABLE(unsigned char most_significant, unsigned char least_significant);

#endif
