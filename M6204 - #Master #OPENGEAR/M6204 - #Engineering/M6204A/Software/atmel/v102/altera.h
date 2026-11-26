#ifndef __ALTERA_H
#define __ALTERA_H

#define ALTERA_RESET_PORT	PORTG
#define	altera_reset 		BIT2

//with respect to the ATMEL
#define	ALTERA_FSYNCH_LOW		PORTB &= ~BIT4
#define	ALTERA_FSYNCH_HIGH		PORTB |= BIT4
#define ALTERA_CLOCK_LOW    	PORTB &= ~BIT5	 	  
#define ALTERA_CLOCK_HIGH   	PORTB |= BIT5	
#define ALTERA_DATA_READ		PINB & BIT7
#define ALTERA_WRITE_LOW  		PORTB &= ~BIT6
#define ALTERA_WRITE_HIGH 		PORTB |= BIT6

#define STROBE_READ_LOW     	PORTF &= ~BIT3	 	  
#define STROBE_READ_HIGH    	PORTF |= BIT3		 
#define STROBE_WRITE_LOW    	PORTB &= ~BIT5	 	  
#define STROBE_WRITE_HIGH   	PORTB |= BIT5		 
#define DATA_READ				PINB & BIT6
#define DATA_READ1				PINA & BIT4
#define DATA_READ2				PINA & BIT3
#define ALTERA_DATA_WRITE_LOW 	PORTA &= ~BIT6
#define ALTERA_DATA_WRITE_HIGH	PORTA |= BIT6

#define ALTERA_BUFFER			16

#define ALIGNED_DATA0		   chS
#define ALIGNED_DATA1		   chY
#define ALIGNED_DATA2		   chN
#define ALIGNED_DATA3		   chC

#define ALIGNED_DATA		   0xAA
#define ALIGNMENT_MASK		   0xF0
#define RESET_MASK			   0xF0

extern unsigned char read_data(void);//read byte from altera , used by altera read
extern unsigned char read_data1(void);//read byte from altera , used by altera read
extern unsigned char read_data2(void);//read byte from altera , used by altera read
extern void write_data(unsigned char data_out);
extern void ALTERA_RESET(unsigned int delay);
extern void ALTERA_read_write(void);
extern unsigned char ALTERA_BUFFER_out[ALTERA_BUFFER], ALTERA_BUFFER_in[ALTERA_BUFFER];

#endif

