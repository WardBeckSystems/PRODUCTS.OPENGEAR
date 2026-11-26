// D6201A.C

#include <iom128v.h>
#include <macros.h>

// CONSTANTS

#define BIT_COUNTER  	8
//#define LOCK_COUNTER 	200
#define LOCK_COUNTER 	25

#define YES					1
#define NO					0

#define NO_LOCK				0
#define LOCK				1

#define MODE1				 1  // OUT1 = IN1, OUT2 = IN1
#define MODE2				 2	// OUT1 = IN2, OUT2 = IN2
#define MODE3				 3	// OUT1 = IN1, OUT2 = IN2
#define MODE4				 4	// OUT1 = REF1, OUT2 = REF1
#define MODE5				 5	// OUT1 = REF2, OUT2 = REF2
#define MODE6				 6	// INVALID ERROR


#define BIT15				0x8000
#define BIT14				0x4000
#define BIT13				0x2000
#define BIT12				0x1000
#define BIT11				0x0800
#define BIT10				0x0400
#define BIT9				0x0200
#define BIT8				0x0100

#define BIT7				0x80
#define BIT6				0x40
#define BIT5				0x20
#define BIT4				0x10
#define BIT3				0x08
#define BIT2				0x04
#define BIT1				0x02
#define BIT0				0x01

#define NO0					0x30
#define NO1					0x31
#define NO2					0x32
#define NO3					0x33
#define NO4					0x34
#define NO5					0x35
#define NO6					0x36
#define NO7					0x37
#define NO8					0x38
#define NO9					0x39

// APPLICATION SPECIFIC DEFINES

#define COM_ACTIVITY_LED_ON	   PORTB |= BIT0
#define COM_ACTIVITY_LED_OFF   PORTB &= ~BIT0
#define ERROR_LED_ON	   	   PORTB |= BIT1
#define ERROR_LED_OFF   	   PORTB &= ~BIT1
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

// CS8416 CONSTANTS

#define CS8416_CLK_LOW		   PORTC &= ~BIT3
#define CS8416_CLK_HIGH		   PORTC |= BIT3
#define CS8416_DATA_LOW		   PORTC &= ~BIT4
#define CS8416_DATA_HIGH	   PORTC |= BIT4
#define CS8416_READ_DATA	   PINC & BIT2

#define CS8416_CS1_LOW		   PORTC &= ~BIT6
#define CS8416_CS1_HIGH		   PORTC |= BIT6
#define CS8416_RS1_LOW		   PORTC &= ~BIT5
#define CS8416_RS1_HIGH		   PORTC |= BIT5

#define CS8416_CS2_LOW		   PORTC &= ~BIT0
#define CS8416_CS2_HIGH		   PORTC |= BIT0
#define CS8416_RS2_LOW		   PORTC &= ~BIT1
#define CS8416_RS2_HIGH		   PORTC |= BIT1

#define INPUT1_MASK				   0x01
#define INPUT2_MASK				   0x02
#define INPUT3_MASK				   0x04
#define INPUT4_MASK				   0x08
#define INPUT_MASK_MODE1		   0x03

#define EQ_PUSHBUTTON_MASK 	 	   0x03
#define EQ_PUSHBUTTON_DEBOUNCE	   255


void PROCESS_MODES(void);

// PUSHBUTTON SUBROUTINES

void PROCESS_EQ_PUSHBUTTONS(void);
void TRANSLATE_EQ_PUSHBUTTONS(void);
unsigned char READ_SWITCHES(void);
void TRANSLATE_SWITCHES(unsigned char data);
void DEBOUNCE_PUSHBUTTONS(void);


extern unsigned char mode;
extern unsigned char pb_release, pb_counter;
extern unsigned char pushbuttons, pb, eq_refresh;
extern unsigned char eq1_active, eq2_active;
extern unsigned char eq_pushbuttons;

extern void CS8416_write1(unsigned char address, unsigned char data);  //this routine writes data to the audio receiver
extern void CS8416_write2(unsigned char address, unsigned char data);  //this routine writes data to the audio receiver

/********************************************************/
void PROCESS_MODES(void)
{
// MODE1	 OUT1 = IN1, OUT2 = IN1
// MODE2	 OUT1 = IN2, OUT2 = IN2
// MODE3	 OUT1 = IN1, OUT2 = IN2
// MODE4	 OUT1 = REF1, OUT2 = REF1
// MODE5	 OUT1 = REF2, OUT2 = REF2
// MODE6	 INVALID ERROR

   if (mode == MODE1){
   	  if (eq1_active == NO)
	  	 CS8416_write1(0x04,0x80); // GPO = IN1, OUT1 = IN1
	  else if (eq1_active == YES)
	  	 CS8416_write1(0x04,0x89); // GPO = IN1_EQ, OUT1 = IN1_EQ
		 
	  CS8416_write2(0x04,0xBF); // GPO = IN7, OUT1 = IN7
	  }
   else if (mode == MODE2){
   	  CS8416_write1(0x04,0xBF); // GPO = IN7, OUT1 = IN7
	  
	  if (eq2_active == NO)
	  	 CS8416_write2(0x04,0x80); // GPO = IN2, OUT1 = IN2
	  else if (eq2_active == YES)
	  	 CS8416_write2(0x04,0x89); // GPO = IN2_EQ, OUT1 = IN2_EQ
	  }
   else if (mode == MODE3){
   	  if (eq1_active == NO)
	  	 CS8416_write1(0x04,0x80); // GPO = IN1, OUT1 = IN1
	  else if (eq1_active == YES)
	  	 CS8416_write1(0x04,0x89); // GPO = IN1_EQ, OUT1 = IN1_EQ
	  
	  if (eq2_active == NO)
	  	 CS8416_write2(0x04,0x80); // GPO = IN2, OUT1 = IN2
	  else if (eq2_active == YES)
	  	 CS8416_write2(0x04,0x89); // GPO = IN2_EQ, OUT1 = IN2_EQ
	  }
   else if (mode == MODE4){
   	  CS8416_write1(0x04,0x9B); // GPO = REF1, OUT1 = REF1
	  CS8416_write2(0x04,0xBF); // GPO = IN7, OUT1 = IN7
	  }
   else if (mode == MODE5){
   	  CS8416_write1(0x04,0xBF); // GPO = IN7, OUT1 = IN7
	  CS8416_write2(0x04,0x9B); // GPO = REF2, OUT1 = REF2
	  }
}
/*************************************************************/
void PROCESS_EQ_PUSHBUTTONS(void)
{
 eq_pushbuttons = READ_SWITCHES();
 TRANSLATE_SWITCHES(eq_pushbuttons);
 DEBOUNCE_PUSHBUTTONS();
 TRANSLATE_EQ_PUSHBUTTONS();
}
/**************************************************************/
unsigned char READ_SWITCHES(void)
{
 unsigned char data_out = 0;
 
 if ((EQ1_SWITCH) == 0)
 	data_out |= BIT0;
 else 
 	data_out &= ~BIT0;
	
 if ((EQ2_SWITCH) == 0)
 	data_out |= BIT1;
 else 
 	data_out &= ~BIT1;

 return data_out;
}
/**************************************************************/
void TRANSLATE_SWITCHES(unsigned char data)
{
	//if (pb_release == NO && pb == NO){	   // if pb has been released and pb acknowledged than allow for new push
  if ((data & EQ_PUSHBUTTON_MASK) != 0){
	if ((pb_release == NO) && (pb == NO)){
		   pb = YES;	   	  // pb is pressed
		   eq_refresh = YES;
		   }
	}
		
	else{
		if (pb == YES){
		   pb_release = YES;
		   }
	}
}	
/**************************************************************/
void DEBOUNCE_PUSHBUTTONS(void)
{
 if (pb_release == YES){
 	if (pb_counter < EQ_PUSHBUTTON_DEBOUNCE)
	   pb_counter++;
	else{
		pb_counter = 0;
		pb_release = NO;
		pb = NO;
		}
	}
}
/***************************************************************/
void TRANSLATE_EQ_PUSHBUTTONS(void)
{
 if (eq_refresh == YES){
 	eq_refresh = NO;
	
	if ((eq_pushbuttons & BIT0) != NO)
	   eq1_active = eq1_active ^ BIT0;
	if ((eq_pushbuttons & BIT1) != NO)
	   eq2_active = eq2_active ^ BIT0;
	}
}	
