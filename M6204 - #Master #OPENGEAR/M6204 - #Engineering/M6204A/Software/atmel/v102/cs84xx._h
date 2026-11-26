#ifndef __CS84xx_H
#define __CS84xx_H

extern unsigned char Aformat, Astatus, Adata, lock_status;
extern unsigned int lock_counter;

extern void init_CS8416(void);
extern void CS8416_write_ALL(unsigned char address, unsigned char data);
extern void CS8416_write1(unsigned char address, unsigned char data);
extern void CS8416_write2(unsigned char address, unsigned char data);
extern void CS8416_write3(unsigned char address, unsigned char data);
extern void CS8416_write4(unsigned char address, unsigned char data);
extern void CS8416_write5(unsigned char address, unsigned char data);
extern void CS8416_write6(unsigned char address, unsigned char data);
extern void CS8416_write7(unsigned char address, unsigned char data);
extern void CS8416_write8(unsigned char address, unsigned char data);
extern void CS8416_write_data(unsigned char data_out);
extern unsigned char CS8416_read_data(void);
extern unsigned char CS8416_read1(unsigned char address);
extern unsigned char CS8416_read2(unsigned char address);
extern unsigned char CS8416_read3(unsigned char address);
extern unsigned char CS8416_read4(unsigned char address);
extern unsigned char CS8416_read5(unsigned char address);
extern unsigned char CS8416_read6(unsigned char address);
extern unsigned char CS8416_read7(unsigned char address);
extern unsigned char CS8416_read8(unsigned char address);
extern unsigned char CS8416_READ_LOCK_ALL(void);
extern void RESET_CS8416(void);

// CS8416 CONSTANTS

#define CS8416_CLK_LOW		   PORTG &= ~BIT0
#define CS8416_CLK_HIGH		   PORTG |= BIT0
#define CS8416_DATA_LOW		   PORTG &= ~BIT1
#define CS8416_DATA_HIGH	   PORTG |= BIT1
#define CS8416_READ_DATA	   PIND & BIT0

#define CS8416_CS1_LOW		   PORTD &= ~BIT1
#define CS8416_CS1_HIGH		   PORTD |= BIT1
#define CS8416_CS2_LOW		   PORTD &= ~BIT2
#define CS8416_CS2_HIGH		   PORTD |= BIT2
#define CS8416_CS3_LOW		   PORTD &= ~BIT3
#define CS8416_CS3_HIGH		   PORTD |= BIT3
#define CS8416_CS4_LOW		   PORTD &= ~BIT4
#define CS8416_CS4_HIGH		   PORTD |= BIT4
#define CS8416_CS5_LOW		   PORTE &= ~BIT0
#define CS8416_CS5_HIGH		   PORTE |= BIT0
#define CS8416_CS6_LOW		   PORTE &= ~BIT1
#define CS8416_CS6_HIGH		   PORTE |= BIT1
#define CS8416_CS7_LOW		   PORTE &= ~BIT2
#define CS8416_CS7_HIGH		   PORTE |= BIT2
#define CS8416_CS8_LOW		   PORTE &= ~BIT3
#define CS8416_CS8_HIGH		   PORTE |= BIT3

#define CS8416_RS1_LOW		   PORTF &= ~BIT3
#define CS8416_RS1_HIGH		   PORTF |= BIT3


#define BIT_COUNTER			   8
#define LOCKED				   1
#define NO_LOCK				   0
#define LOCK_COUNTER 		   25

#define INPUT1_MASK			   BIT0
#define INPUT2_MASK			   BIT1
#define INPUT3_MASK			   BIT2
#define INPUT4_MASK			   BIT3
#define INPUT_MASK	   		   (BIT3|BIT2|BIT1|BIT0)

#endif
