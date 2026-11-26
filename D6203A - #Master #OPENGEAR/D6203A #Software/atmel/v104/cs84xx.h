#ifndef __CS84xx_H
#define __CS84xx_H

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

extern unsigned char Aformat, Astatus, pAstatus, Adata, lock_status;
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

#define CS8416_CLK_LOW		   PORTC &= ~BIT2
#define CS8416_CLK_HIGH		   PORTC |= BIT2
#define CS8416_DATA_LOW		   PORTC &= ~BIT1
#define CS8416_DATA_HIGH	   PORTC |= BIT1
#define CS8416_READ_DATA	   PINC & BIT3

#define CS8416_CS1_LOW		   PORTC &= ~BIT4
#define CS8416_CS1_HIGH		   PORTC |= BIT4
#define CS8416_RS1_LOW		   PORTC &= ~BIT5
#define CS8416_RS1_HIGH		   PORTC |= BIT5

#ifdef AES2_AVAILABLE
	#define CS8416_CS2_LOW		   PORTD &= ~BIT3
	#define CS8416_CS2_HIGH		   PORTD |= BIT3
	#define CS8416_RS2_LOW		   PORTD &= ~BIT4
	#define CS8416_RS2_HIGH		   PORTD |= BIT4
#endif
#ifdef AES3_AVAILABLE
	#define CS8416_CS3_LOW		   PORTD &= ~BIT3
	#define CS8416_CS3_HIGH		   PORTD |= BIT3
#endif
#ifdef AES4_AVAILABLE
	   #define CS8416_CS4_LOW		   PORTD &= ~BIT4
	   #define CS8416_CS4_HIGH		   PORTD |= BIT4
#endif
#ifdef AES5_AVAILABLE
	   #define CS8416_CS5_LOW		   PORTE &= ~BIT0
	   #define CS8416_CS5_HIGH		   PORTE |= BIT0
#endif
#ifdef AES6_AVAILABLE
	   #define CS8416_CS6_LOW		   PORTE &= ~BIT1
	   #define CS8416_CS6_HIGH		   PORTE |= BIT1
#endif
#ifdef AES7_AVAIABLE
	   #define CS8416_CS7_LOW		   PORTE &= ~BIT2
	   #define CS8416_CS7_HIGH		   PORTE |= BIT2
#endif
#ifdef AES8_AVAILABLE
	   #define CS8416_CS8_LOW		   PORTE &= ~BIT3
	   #define CS8416_CS8_HIGH		   PORTE |= BIT3
#endif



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
