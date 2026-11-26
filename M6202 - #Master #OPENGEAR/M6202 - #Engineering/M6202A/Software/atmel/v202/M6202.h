#ifndef __M6202_H
#define __M6202_H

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

#define DIP_SWITCHES		 ALTERA17

// APPLICATION SPECIFIC DEFINES

#define COM_ACTIVITY_LED_ON	   PORTG |= BIT0
#define COM_ACTIVITY_LED_OFF   PORTG &= ~BIT0
#define COM_ERROR_LED_ON   	   PORTB |= BIT7
#define COM_ERROR_LED_OFF  	   PORTB &= ~BIT7
#define ERROR_LED_ON	   	   PORTE |= BIT6
#define ERROR_LED_OFF      	   PORTE &= ~BIT6

#define DOLBY1_LED_ON	   	   PORTB |= BIT4
#define DOLBY1_LED_OFF   	   PORTB &= ~BIT4
#define DOLBY2_LED_ON	   	   PORTB |= BIT5
#define DOLBY2_LED_OFF   	   PORTB &= ~BIT5
#define DOLBY3_LED_ON	   	   PORTB |= BIT6
#define DOLBY3_LED_OFF   	   PORTB &= ~BIT6
#define DOLBY4_LED_ON	   	   PORTG |= BIT1
#define DOLBY4_LED_OFF   	   PORTG &= ~BIT1

#define HD_LED_ON	   	   	   PORTE |= BIT5
#define HD_LED_OFF   	   	   PORTE &= ~BIT5
#define SD_LED_ON	   	   	   PORTE |= BIT2
#define SD_LED_OFF   	   	   PORTE &= ~BIT2

#define AES1_LED_ON	   	   	   PORTB |= BIT0
#define AES1_LED_OFF   	   	   PORTB &= ~BIT0
#define AES2_LED_ON	   	   	   PORTB |= BIT1
#define AES2_LED_OFF   	   	   PORTB &= ~BIT1
#define AES3_LED_ON	   	   	   PORTB |= BIT2
#define AES3_LED_OFF   	   	   PORTB &= ~BIT2
#define AES4_LED_ON	   	   	   PORTB |= BIT3
#define AES4_LED_OFF   	   	   PORTB &= ~BIT3

#define NO_GLOBAL_RESET		   PORTA |= BIT5
#define GLOBAL_RESET		   PORTA &= ~BIT5

#define EQ1_SWITCH			   PINE & BIT2
#define EQ2_SWITCH			   PINE & BIT6
#define REF2_SWITCH		   	   PINA & BIT0
#define REF1_SWITCH		   	   PINA & BIT1
#define OUT2_SWITCH		  	   PINA & BIT2
#define OUT1_SWITCH		   	   PINA & BIT3

//Signal bit mask definitions
#define	LED_R_mask 			   BIT2	//PA2
#define	LED_Y_mask			   BIT3 //PA3
#define	lock60_mask			   BIT2	//PD2
#define	CS_60_mask			   BIT1	//PD1
#define	SD_HD_mask			   BIT4	//PE4
#define	CD_MUTE				   BIT4	//PE4
#define	RC_BYP_mask			   BIT7	//PE7
#define	altera_reset 		   BIT2	//PG2
#define	SMPTE_mask			   BIT3	//PG3
#define	BIT20_10_mask		   BIT4	//PG4
#define HD_AUDIO_LOCK_PIN1	   ALTERA14 & BIT7
#define HD_AUDIO_LOCK_PIN2	   ALTERA14 & BIT6

#define AUDIO_EQ1			   ALTERA15 & BIT6
#define AUDIO_EQ2			   ALTERA15 & BIT5
#define AUDIO_EQ3			   ALTERA17 & BIT6
#define AUDIO_EQ4			   ALTERA17 & BIT5

//
#define ALIGNED_DATA			   0xA0
#define ALIGNMENT_MASK			   0xF0
#define RESET_MASK				   0xF0
#define COUNT_MASK				   0x7F
#define COUNT_DIFFERENCE_MAX	   2
#define MIN_SAMPLE_COUNT		   30
#define ERROR2_DEBOUNCE			   255
#define ERROR2_MASK				   0x01
#define ERROR3_DEBOUNCE			   500
#define ERROR3_MASK				   0x01
#define ERROR4_DEBOUNCE			   500
#define ERROR4_MASK				   0x01

//
#define Audio1_MASK	  			   0x80
#define Audio2_MASK	  			   0x80
#define Audio3_MASK	  			   0x80
#define Audio4_MASK	  			   0x80
#define SWITCH1_DEBOUNCE 		   255

#define GROUP1				 0
#define GROUP2				 1
#define GROUP3				 2
#define GROUP4				 3

#define LTRT				 0
#define LORO				 1

#define AES1				 0
#define AES2				 1
#define AES3				 2
#define AES4				 3

#define AES1_ACTIVE			 BIT0
#define AES2_ACTIVE			 BIT1
#define AES3_ACTIVE			 BIT2
#define AES4_ACTIVE			 BIT3
#define AES5_ACTIVE			 BIT4
#define AES6_ACTIVE			 BIT5
#define AES7_ACTIVE			 BIT6
#define AES8_ACTIVE			 BIT7

#define PCM					 1
#define COMPRESSED			 2
#define DOLBY_AC3			 3
#define DOLBY_E				 4

#define PC_DOLBY_AC3		 1
#define PC_DOLBY_E			 2

#define SD					BIT4 //0x80
#define HD					0

#define DOLBY				2
#define SD_FORMAT			1
#define HD_FORMAT			2

#define NO_LOCK_CHIRP_CONSTANT_ON	100
#define NO_LOCK_CHIRP_CONSTANT_OFF	600
#define METADATA_CHIRP_CONSTANT		300

// CAN RX/TX

#define CAN_TX					PORTD &= ~BIT7
#define CAN_RX					PORTD |= BIT7

// BOARD SPECIFIC CONSTANTS

#define BOARD_ISSUE	  		   		  2
#define SOFTWARE_VERSION			  2

#define M6202AE
#define CAT552_MAP_ERROR_ENABLED

extern unsigned char dip_switch_enabled;
extern unsigned char os;
extern unsigned char dolby_off_110;

extern unsigned int reset_counter;

extern unsigned char dip_switches, dip_switches2;
extern unsigned char sd_reset_only;
extern unsigned char dip_switch_enabled;
extern unsigned int sd_audio_stable_counter;
extern unsigned char sd_audio_stable;
extern unsigned char sdi_no_lock_occurred;
extern unsigned char Astatus;

extern unsigned int error_checker;
extern unsigned int error_counter_constant;
extern unsigned char error0;
extern unsigned char audio_groups_enabled;
extern unsigned char gpi;
extern unsigned char pgpi;
extern unsigned char dolby_upper, dolby_lower;

extern void SD_RESET(void);
extern unsigned char reset_enable;
#define SDI_RESET_ENABLED
#define  SD_RESET_INACTIVE  		PORTA |= BIT5
#define  SD_RESET_ACTIVE			PORTA &= ~BIT5
#define  RESET_VECTOR_CONSTANT		2
#define  SD_AUDIO_STABLE_COUNTER_CONSTANT   165
extern unsigned char aes1_lock, aes2_lock, aes3_lock, aes4_lock, sdi_format;
extern unsigned char paes1_lock, paes2_lock, paes3_lock, paes4_lock, psdi_format;

extern unsigned int reset_counter;
extern unsigned char ALIGNMENT_CHECK(unsigned char data);
extern void PROCESS_ALIGNMENT_CHECK(void);
extern unsigned char ALTERA_ALIGNMENT_CHECK(void);

#endif

