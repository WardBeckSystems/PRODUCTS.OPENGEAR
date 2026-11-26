#ifndef __ALTERA_H
#define __ALTERA_H

#define ALTERA_RESET_PORT	PORTC
#define	altera_reset 		BIT0

//with respect to the ATMEL (FROM D6201A)
#define ALTERA_DATA_READ		PINA & BIT5
#define	ALTERA_FSYNCH_LOW		PORTA &= ~BIT0
#define	ALTERA_FSYNCH_HIGH		PORTA |= BIT0
#define ALTERA_WRITE_LOW  		PORTA &= ~BIT7
#define ALTERA_WRITE_HIGH 		PORTA |= BIT7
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

#define ALTERA_BUFFER			80
#define BIT_COUNTER  	8

extern unsigned char read_data(void);//read byte from altera , used by altera read
extern unsigned char read_data1(void);//read byte from altera , used by altera read
extern unsigned char read_data2(void);//read byte from altera , used by altera read
extern void write_data(unsigned char data_out);
extern void ALTERA_RESET(unsigned int delay);
extern void ALTERA_read_write(void);
extern unsigned char ALTERA_BUFFER_out[ALTERA_BUFFER], ALTERA_BUFFER_in[ALTERA_BUFFER];

#endif

