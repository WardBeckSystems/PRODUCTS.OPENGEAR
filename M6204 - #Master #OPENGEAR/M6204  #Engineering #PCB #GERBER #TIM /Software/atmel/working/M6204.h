#ifndef __M6204_H
#define __M6204_H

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

#define COM_ACTIVITY_LED_ON	   PORTG |= BIT3
#define COM_ACTIVITY_LED_OFF   PORTG &= ~BIT3
//#define COM_ERROR_LED_ON   	   PORTB |= BIT7
//#define COM_ERROR_LED_OFF  	   PORTB &= ~BIT7
#define ERROR_LED_ON	   	   PORTA |= BIT5
#define ERROR_LED_OFF      	   PORTA &= ~BIT5

#define DOLBY1_LED_ON	   	   PORTB |= BIT4
#define DOLBY1_LED_OFF   	   PORTB &= ~BIT4
#define DOLBY2_LED_ON	   	   PORTB |= BIT5
#define DOLBY2_LED_OFF   	   PORTB &= ~BIT5
#define DOLBY3_LED_ON	   	   PORTB |= BIT6
#define DOLBY3_LED_OFF   	   PORTB &= ~BIT6
#define DOLBY4_LED_ON	   	   PORTG |= BIT1
#define DOLBY4_LED_OFF   	   PORTG &= ~BIT1

#define HD_LED_ON	   	   	   PORTA |= BIT6
#define HD_LED_OFF   	   	   PORTA &= ~BIT6
#define SD_LED_ON	   	   	   PORTA |= BIT7
#define SD_LED_OFF   	   	   PORTA &= ~BIT7

#define AES1_LED_ON	   	   	   PORTA |= BIT4
#define AES1_LED_OFF   	   	   PORTA &= ~BIT4
#define AES2_LED_ON	   	   	   PORTA |= BIT3
#define AES2_LED_OFF   	   	   PORTA &= ~BIT3
#define AES3_LED_ON	   	   	   PORTA |= BIT2
#define AES3_LED_OFF   	   	   PORTA &= ~BIT2
#define AES4_LED_ON	   	   	   PORTA |= BIT1
#define AES4_LED_OFF   	   	   PORTA &= ~BIT1

#define AES5_LED_ON	   	   	   PORTA |= BIT0
#define AES5_LED_OFF   	   	   PORTA &= ~BIT0
#define AES6_LED_ON	   	   	   PORTE |= BIT4
#define AES6_LED_OFF   	   	   PORTE &= ~BIT4
#define AES7_LED_ON	   	   	   PORTE |= BIT5
#define AES7_LED_OFF   	   	   PORTE &= ~BIT5
#define AES8_LED_ON	   	   	   PORTE |= BIT6
#define AES8_LED_OFF   	   	   PORTE &= ~BIT6

#define CASCADE_LED_ON		   PORTE |= BIT7
#define CASCADE_LED_OFF		   PORTE &= ~BIT7

//Signal bit mask definitions
#define	LED_R_mask 			   BIT2	//PA2
#define	LED_Y_mask			   BIT3 //PA3
#define	lock60_mask			   BIT2	//PD2
#define	CS_60_mask			   BIT1	//PD1
#define	SD_HD_mask			   BIT7	//PD7
//#define	CD_MUTE				   BIT4	//PE4
#define	RC_BYP_mask			   BIT7	//PE7
#define	altera_reset 		   BIT2	//PG2
#define	SMPTE_mask			   BIT3	//PG3
#define	BIT20_10_mask		   BIT4	//PG4
#define HD_AUDIO_LOCK_PIN1	   ALTERA14 & BIT7
#define HD_AUDIO_LOCK_PIN2	   ALTERA14 & BIT6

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

#define AES1				 0
#define AES2				 1
#define AES3				 2
#define AES4				 3

#define PCM					 0
#define COMPRESSED			 1
#define DOLBY_AC3			 2
#define DOLBY_E				 3

#define PC_DOLBY_AC3		 1
#define PC_DOLBY_E			 28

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
#define DATA_READ1			PINA & BIT4
#define DATA_READ2			PINA & BIT3
//#define ALTERA_DATA_WRITE_LOW	 PORTB &= ~BIT1
//#define ALTERA_DATA_WRITE_HIGH   PORTB |= BIT1
#define ALTERA_DATA_WRITE_LOW  PORTA &= ~BIT7
#define ALTERA_DATA_WRITE_HIGH PORTA |= BIT7

#define DOLBY_INSTALLED	       		PINA & BIT5

#define NO_LOCK_CHIRP_CONSTANT_ON	100
#define NO_LOCK_CHIRP_CONSTANT_OFF	600
#define METADATA_CHIRP_CONSTANT		300

// CAN RX/TX

#define CAN_TX					PORTD &= ~BIT7
#define CAN_RX					PORTD |= BIT7

// CAN REFRESH PARAMETER CONSTANTS

#define SIGNAL_STATUS			  0
#define SDI_FORMAT		 		  1
#define AES1_LOCK		 		  2
#define AES2_LOCK		 		  3
#define AES3_LOCK		 		  4
#define AES4_LOCK		 		  5
#define AES5_LOCK		 		  6
#define AES6_LOCK		 		  7
#define AES7_LOCK		 		  8
#define AES8_LOCK		 		  9
#define GROUP_SEL1				  10
#define GROUP_SEL2				  11
#define AES1_OUTPUT		 		  12
#define AES2_OUTPUT		 		  13
#define AES3_OUTPUT		 		  14
#define AES4_OUTPUT		 		  15
#define AES5_OUTPUT		 		  16
#define AES6_OUTPUT		 		  17
#define AES7_OUTPUT		 		  18
#define AES8_OUTPUT		 		  19
#define PARAMETER_MAX			  AES8_LOCK
#define PARAMETER_MIN			  SIGNAL_STATUS

// BOARD SPECIFIC CONSTANTS

#define BOARD_ISSUE	  		   		  1
#define SOFTWARE_VERSION			  0


// from M6206A.c

extern void ALTERA_RESET(unsigned int delay);//proto power up reset
extern void ALTERA_write(void);//shift bits into altera
extern void ALTERA_read(void);//shift 120 bits out store in altera1-18
extern unsigned char read_data(void);//read byte from altera , used by altera read
extern unsigned char read_data1(void);//read byte from altera , used by altera read
extern unsigned char read_data2(void);//read byte from altera , used by altera read
extern void write_data(unsigned char data_out);

// these are the subroutines pertaining to SDI processing

extern unsigned char SDI_Carrier_Detect(unsigned char data);
extern void TRANSLATE_INPUT(unsigned char data);
extern void DEBOUNCE_INPUT(void);
extern void TRANSLATE_ERROR2(unsigned char data);
extern void DEBOUNCE_ERROR2(void);
extern void TRANSLATE_ERROR3(unsigned char data);
extern void DEBOUNCE_ERROR3(void);
extern void TRANSLATE_ERROR4(unsigned char data);
extern void DEBOUNCE_ERROR4(void);
extern void PROCESS_CARRIER_DETECT(void);
extern unsigned char Audio1_Detect(unsigned char data1, unsigned char data2, unsigned char format);
extern unsigned char Audio2_Detect(unsigned char data3, unsigned char data4, unsigned char format);
extern void PROCESS_AUDIO1_DETECT(void);
extern void PROCESS_AUDIO2_DETECT(void);
extern void PROCESS_AUDIO_INFORMATION(void);

// these are the subroutines pertaining to data manipulation

extern unsigned char READ_SWITCHES(unsigned char data);
extern unsigned char OUTPUT_LEDS(unsigned char data, unsigned char mask);
extern unsigned char COMPARE_AUDIO1_AUDIO2(void);
extern unsigned char COMPARE_AUDIO3_AUDIO4(void);
extern unsigned char SAMPLE_COUNT(unsigned char data1, unsigned char data2);
extern unsigned char SAMPLE_COMPARE(unsigned char condition, unsigned char data1, unsigned char data2);
extern unsigned char ISOLATE_VECTOR(unsigned char mask, unsigned char data);
extern unsigned char ISOLATE_DATA(unsigned char input, unsigned char mask, unsigned char yes_or_no);

extern unsigned char TRANSLATE_RESET_VECTOR(unsigned char error1, unsigned char error2, unsigned char error3, unsigned char error4, unsigned char error5, unsigned char error6);
extern unsigned char TRANSLATE_RESET_VECTOR1(unsigned char error1, unsigned char error2, unsigned char error3, unsigned char error4, unsigned char error5, unsigned char error6);

extern void DOLBY_INITIALIZATION(void);
extern void PROCESS_HD_SD_CONTROL(void);
extern void READ_GS1560_STATUS(void);
extern void PROCESS_SDI_LOCK_STATUS(void);

extern void PROCESS_DIP_SWITCHES(void);
extern void PROCESS_AUDIO_FORMAT(void);

extern unsigned char ALIGNMENT_CHECK(unsigned char data);
extern void PROCESS_ALIGNMENT_CHECK(void);
extern void PROCESS_SAMPLE12_COMPARE(void);
extern void PROCESS_SAMPLE34_COMPARE(void);
extern void PROCESS_SAMPLE56_COMPARE(void);
extern void PROCESS_SAMPLE78_COMPARE(void);

extern unsigned char Audio1_Detect(unsigned char data1, unsigned char data2, unsigned char format);
extern unsigned char Audio2_Detect(unsigned char data1, unsigned char data2, unsigned char format);
extern unsigned char Audio3_Detect(unsigned char data1, unsigned char data2, unsigned char format);
extern unsigned char Audio4_Detect(unsigned char data1, unsigned char data2, unsigned char format);

extern void PROCESS_AUDIO1_DETECT(void);
extern void PROCESS_AUDIO2_DETECT(void);
extern void PROCESS_AUDIO3_DETECT(void);
extern void PROCESS_AUDIO4_DETECT(void);

extern unsigned char COMPARE_AUDIO1_AUDIO2(void);
extern unsigned char COMPARE_AUDIO3_AUDIO4(void);
extern unsigned char COMPARE_AUDIO5_AUDIO6(void);
extern unsigned char COMPARE_AUDIO7_AUDIO8(void);

extern void TRANSLATE_ERROR2_3(unsigned char data);
extern void TRANSLATE_ERROR2_4(unsigned char data);

extern void TRANSLATE_ERROR2(unsigned char data);
extern void DEBOUNCE_ERROR2(void);
extern void TRANSLATE_ERROR3(unsigned char data);
extern void DEBOUNCE_ERROR3(void);
extern void TRANSLATE_ERROR4(unsigned char data);
extern void DEBOUNCE_ERROR4(void);

extern void DEBOUNCE_ERROR2_2(void);
extern void DEBOUNCE_ERROR2_3(void);
extern void DEBOUNCE_ERROR2_4(void);

extern void PROCESS_GROUP_COMPARE1(void);
extern void PROCESS_GROUP_COMPARE2(void);

extern void PROCESS_HD_SD_COMPARE(void);

extern void DATA_SETUP(void);
extern void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index);
extern void CAN_TX_TIMER(void);

// from M6206A.c

extern unsigned char CD, AUDIO1, AUDIO2, AUDIO3, AUDIO4;
extern unsigned char aes1_led, aes2_led, aes3_led, aes4_led;
extern unsigned char ALTERA1, ALTERA2, ALTERA3, ALTERA4, ALTERA5, ALTERA6;
extern unsigned char ALTERA7, ALTERA8, ALTERA9, ALTERA10, ALTERA11, ALTERA12;
extern unsigned char ALTERA13, ALTERA14, ALTERA15, ALTERA16, ALTERA17, ALTERA18;
extern unsigned char rc_byp, smpte, sd_hd, lock60;
extern unsigned char ERROR1, ERROR2, ERROR3, ERROR4, ERROR5, ERROR6;
extern unsigned char ERROR_CHECK3, ERROR_CHECK4, ERROR_CHECK5, ERROR_CHECK6;
extern unsigned char ERROR_CHECK2_3, ERROR_CHECK2_4, ERROR_CHECK2_5, ERROR_CHECK2_6;
extern unsigned char RESET_VECTOR, RESET_VECTOR1;
extern unsigned char ERROR2_1, ERROR2_2, ERROR2_3, ERROR2_4, ERROR2_5, ERROR2_6;
extern unsigned char DD_located;
extern unsigned char E_located;

extern unsigned char auto_swap, pod31_mode, group_sel1, group_sel2;
extern unsigned char pALTERA13;
extern unsigned char Dolby_card_installed, pDolby_card_installed;
extern unsigned char voiceover_active, pvoiceover_active;
extern unsigned char voiceover_override, pvoiceover_override;

extern unsigned char group_sel1, group_sel2;
extern unsigned char cascade, aes1_output, aes2_output, aes3_output, aes4_output;
extern unsigned char aes5_output, aes6_output, aes7_output, aes8_output;

extern unsigned char parameter_change;
extern unsigned char parameter_tx_complete;
extern unsigned char parameter_refresh;
extern unsigned char sdi_format, aes1_lock, aes2_lock, aes3_lock, aes4_lock;
extern unsigned char aes5_lock, aes6_lock, aes7_lock, aes8_lock;

extern unsigned char paes1_lock;
extern unsigned char paes2_lock;
extern unsigned char paes3_lock;
extern unsigned char paes4_lock;
extern unsigned char paes5_lock;
extern unsigned char paes6_lock;
extern unsigned char paes7_lock;
extern unsigned char paes8_lock;
extern unsigned char psdi_format;
extern unsigned char pgroup_sel1;
extern unsigned char pgroup_sel2;
extern unsigned char audio1, audio2;
extern unsigned char save_settings;
extern unsigned char signal_status_change;

#endif

