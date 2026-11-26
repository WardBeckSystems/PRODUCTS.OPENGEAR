#include <ioCAN128v.h>
#include <macros.h>
#include <stdio.h>
#include <string.h>

#include "dtsserial.h"
#include "bits.h"

/**
 * Interface Pins
 */ 
#define SER_CS_H  		  PORTB |=  BIT0
#define SER_CS_L  		  PORTB &= ~BIT0	  	

#define SER_CLK_L_FIRST	  PORTB &=  0xF9	
#define SER_CLK_H		  PORTB |=  BIT1
#define SER_CLK_L		  PORTB &= ~BIT1	

#define SER_DATA_OUT_1    PORTB |=  BIT2
#define SER_DATA_OUT_0    PORTB &= ~BIT2

#define SER_DATA_IN		  PINC & BIT2 

static unsigned char spi_data[CMD_BUFFER_SIZE];
static unsigned char spi_tx_len = 0;
#define RETURN_DATA &spi_data[4]

//#defien FAST_COM
#define SLOW_COM

void wait2(int time)
{
   while(time)
   {
      WDR();
	  time--;
   }
}	 
/******************************************************************************/ 
/** make sure all the lines are high */
void initDtsSpi(void)
{
   SER_CS_H;
   SER_CLK_H;
   SER_DATA_OUT_1;
}
/******************************************************************************/
/** check if dts board is ready for communication */
char isDtsSpiReady(void)
{
   if (SER_DATA_IN)
      return 1;
   else
      return 0; 
}
/******************************************************************************/ 
static unsigned long Bytes_to_Integer(unsigned char * p, short bytecnt)
{
	unsigned long returnval = 0,i;

	for(i=0; i<bytecnt; i++)
	{
		returnval |= (unsigned long)(*(p + i)) << (i*8);
	}

	return returnval;
}
/******************************************************************************/ 
static float Bytes_to_Float(unsigned char * p, short bytecnt)
{
	float returnval;

	memcpy(&returnval, p, bytecnt);

	return returnval;
}
/******************************************************************************/ 
void spi_selectChip(void)
{
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   //SER_CS_L; //Moved to read and write routines
   SER_CLK_H;
}
/******************************************************************************/ 
void spi_selectChip_fast(void)
{

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   //SER_CS_L; //Moved to read and write routines
   SER_CLK_H;
}
/******************************************************************************/ 
void spi_unselectChip(void)
{

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   
   NOP();
   NOP();
   NOP();

   SER_CLK_H;
   SER_CS_H;
}
/******************************************************************************/ 
void spi_unselectChip_fast(void)
{
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   SER_CLK_H;
   SER_CS_H;
}
/******************************************************************************/ 
void spi_write(unsigned char b)
{
   unsigned char p;
   
   p = PINB & 0x07;

   if (b & BIT7)   //Data 7
       p |= BIT2;
   else 
       p &= ~BIT2;
   p &= ~BIT1;	  //CLK LOW 

   p &= ~BIT0; //CS LOW
   
   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   SER_CS_L;

   PORTB = p;

   p = PINB & 0x07;
   
   if (b & BIT7)
       p |= BIT2;
   else 
       p &= ~BIT2;
   p |= BIT1; //CLK HIGH


   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();


   PORTB = p;

/////////////////////////////////////////////   	   
   p = PINB & 0x07;

   if (b & BIT6)   //Data 6
       p |= BIT2;
   else 
       p &= ~BIT2;
   p &= ~BIT1;	  //CLK LOW 

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   PORTB = p;

   p = PINB & 0x07;

   if (b & BIT6)
       p |= BIT2;
   else 
       p &= ~BIT2;
   p |= BIT1; //CLK HIGH

   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   
   
   PORTB = p;
/////////////////////////////////////////////   
   p = PINB & 0x07;

   if (b & BIT5)   //Data 5
       p |= BIT2;
   else 
       p &= ~BIT2;
   p &= ~BIT1;	  //CLK LOW 

   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();


   PORTB = p;

   p = PINB & 0x07;

   if (b & BIT5)
       p |= BIT2;
   else 
       p &= ~BIT2;
   p |= BIT1; //CLK HIGH

   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   PORTB = p;
/////////////////////////////////////////////   
   p = PINB & 0x07;

   if (b & BIT4)   //Data 4
       p |= BIT2;
   else 
       p &= ~BIT2;
   p &= ~BIT1;	  //CLK LOW 

   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();


   PORTB = p;

   p = PINB & 0x07;

   if (b & BIT4)
       p |= BIT2;
   else 
       p &= ~BIT2;
   p |= BIT1; //CLK HIGH

   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();


   PORTB = p;
/////////////////////////////////////////////   
   p = PINB & 0x07;

   if (b & BIT3)   //Data 3
       p |= BIT2;
   else 
       p &= ~BIT2;
   p &= ~BIT1;	  //CLK LOW
   
   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();


   PORTB = p;

   p = PINB & 0x07;

   if (b & BIT3)
       p |= BIT2;
   else 
       p &= ~BIT2;
   p |= BIT1; //CLK HIGH

   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   
   PORTB = p;
/////////////////////////////////////////////   
   p = PINB & 0x07;

   if (b & BIT2)   //Data 2
       p |= BIT2;
   else 
       p &= ~BIT2;
   p &= ~BIT1;	  //CLK LOW 

   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   
   PORTB = p;

   p = PINB & 0x07;

   if (b & BIT2)
       p |= BIT2;
   else 
       p &= ~BIT2;
   p |= BIT1; //CLK HIGH

   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   
   PORTB = p;
/////////////////////////////////////////////   
   p = PINB & 0x07;

   if (b & BIT1)   //Data 1
       p |= BIT2;
   else 
       p &= ~BIT2;
   p &= ~BIT1;	  //CLK LOW 

   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   
   PORTB = p;

   p = PINB & 0x07;

   if (b & BIT1)
       p |= BIT2;
   else 
       p &= ~BIT2;
   p |= BIT1; //CLK HIGH

   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

  
   PORTB = p;
/////////////////////////////////////////////   
   p = PINB & 0x07;

   if (b & BIT0)   //Data 0
       p |= BIT2;
   else 
       p &= ~BIT2;
   p &= ~BIT1;	  //CLK LOW 

   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   
   PORTB = p;

   p = PINB & 0x07;

   if (b & BIT0)
       p |= BIT2;
   else 
       p &= ~BIT2;
   p |= BIT1; //CLK HIGH
 
   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   PORTB = p;

   p = PINB & 0x07;

   if (b & BIT0)
       p |= BIT2;
   else 
       p |= BIT2;
   p |= BIT1; //CLK HIGH
   
   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   PORTB = p;
/////////////////////////////////////////////   
}
/******************************************************************************/ 
void spi_write_fast(unsigned char b)
{
   unsigned char p;
   
   p = PINB & 0x07;

   if (b & BIT7)   //Data 7
       p |= BIT2;
   else 
       p &= ~BIT2;
   p &= ~BIT1;	  //CLK LOW 

   p &= ~BIT0; //CS LOW
   
   SER_CS_L;

   PORTB = p;

   p = PINB & 0x07;
   
   if (b & BIT7)
       p |= BIT2;
   else 
       p &= ~BIT2;
   p |= BIT1; //CLK HIGH

   PORTB = p;

/////////////////////////////////////////////   	   
   p = PINB & 0x07;

   if (b & BIT6)   //Data 6
       p |= BIT2;
   else 
       p &= ~BIT2;
   p &= ~BIT1;	  //CLK LOW 

   PORTB = p;

   p = PINB & 0x07;

   if (b & BIT6)
       p |= BIT2;
   else 
       p &= ~BIT2;
   p |= BIT1; //CLK HIGH
   
   PORTB = p;
/////////////////////////////////////////////   
   p = PINB & 0x07;

   if (b & BIT5)   //Data 5
       p |= BIT2;
   else 
       p &= ~BIT2;
   p &= ~BIT1;	  //CLK LOW 

   PORTB = p;

   p = PINB & 0x07;

   if (b & BIT5)
       p |= BIT2;
   else 
       p &= ~BIT2;
   p |= BIT1; //CLK HIGH

   PORTB = p;
/////////////////////////////////////////////   
   p = PINB & 0x07;

   if (b & BIT4)   //Data 4
       p |= BIT2;
   else 
       p &= ~BIT2;
   p &= ~BIT1;	  //CLK LOW 

   PORTB = p;

   p = PINB & 0x07;

   if (b & BIT4)
       p |= BIT2;
   else 
       p &= ~BIT2;
   p |= BIT1; //CLK HIGH

   PORTB = p;
/////////////////////////////////////////////   
   p = PINB & 0x07;

   if (b & BIT3)   //Data 3
       p |= BIT2;
   else 
       p &= ~BIT2;
   p &= ~BIT1;	  //CLK LOW
   
   PORTB = p;

   p = PINB & 0x07;

   if (b & BIT3)
       p |= BIT2;
   else 
       p &= ~BIT2;
   p |= BIT1; //CLK HIGH

   PORTB = p;
/////////////////////////////////////////////   
   p = PINB & 0x07;

   if (b & BIT2)   //Data 2
       p |= BIT2;
   else 
       p &= ~BIT2;
   p &= ~BIT1;	  //CLK LOW 

   PORTB = p;

   p = PINB & 0x07;

   if (b & BIT2)
       p |= BIT2;
   else 
       p &= ~BIT2;
   p |= BIT1; //CLK HIGH

   PORTB = p;
/////////////////////////////////////////////   
   p = PINB & 0x07;

   if (b & BIT1)   //Data 1
       p |= BIT2;
   else 
       p &= ~BIT2;
   p &= ~BIT1;	  //CLK LOW 

   PORTB = p;

   p = PINB & 0x07;

   if (b & BIT1)
       p |= BIT2;
   else 
       p &= ~BIT2;
   p |= BIT1; //CLK HIGH

   PORTB = p;
/////////////////////////////////////////////   
   p = PINB & 0x07;

   if (b & BIT0)   //Data 0
       p |= BIT2;
   else 
       p &= ~BIT2;
   p &= ~BIT1;	  //CLK LOW 

   PORTB = p;

   p = PINB & 0x07;

   if (b & BIT0)
       p |= BIT2;
   else 
       p &= ~BIT2;
   p |= BIT1; //CLK HIGH
 
   PORTB = p;

   p = PINB & 0x07;

   if (b & BIT0)
       p |= BIT2;
   else 
       p |= BIT2;
   p |= BIT1; //CLK HIGH
   
   PORTB = p;

   p = PINB & 0x07;

   if (b & BIT0)
       p |= BIT2;
   else 
       p |= BIT2;
   p |= BIT1; //CLK HIGH
   
   PORTB = p;
/////////////////////////////////////////////   
}
/******************************************************************************/ 
void spi_read(unsigned short *b)
{
   unsigned short t = 0;

   SER_CS_L;

   SER_CLK_L_FIRST;

   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();


   SER_CLK_H;

   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();


   if (SER_DATA_IN)
      t |= BIT7;
	  
   SER_CLK_L;
   
   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();


   SER_CLK_H;

   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();



   if (SER_DATA_IN)
      t |= BIT6;

   SER_CLK_L;
   
   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();


   SER_CLK_H;

   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();


   if (SER_DATA_IN)
      t |= BIT5;

   SER_CLK_L;
   
   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();


   SER_CLK_H;

   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();


   if (SER_DATA_IN)
      t |= BIT4;

   SER_CLK_L;
   
   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();


   SER_CLK_H;

   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();


   if (SER_DATA_IN)
      t |= BIT3;

   SER_CLK_L;
   
   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();


   SER_CLK_H;

   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();


   if (SER_DATA_IN)
      t |= BIT2;

   SER_CLK_L;
   
   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();


   SER_CLK_H;

   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();


   if (SER_DATA_IN)
      t |= BIT1;

   SER_CLK_L;
   
   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();


   SER_CLK_H;

   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();


   if (SER_DATA_IN)
      t |= BIT0;
   
   SER_DATA_OUT_1;

	*b = t;
}
/******************************************************************************/ 
void spi_read_fast(unsigned short *b)
{
   unsigned short t = 0;

   SER_CS_L;

   SER_CLK_L_FIRST;

   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();


   SER_CLK_H;

   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();

   SER_CLK_L;

   if (SER_DATA_IN) //data7
      t |= BIT7;
	  
   
   NOP();
   NOP();
   NOP();

   SER_CLK_H;

   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();

   SER_CLK_L;
   
   if (SER_DATA_IN) //Data 6
      t |= BIT6;

   NOP();
   NOP();
   NOP();

   SER_CLK_H;

   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();

   SER_CLK_L;
   
   if (SER_DATA_IN) //Data 5
      t |= BIT5;

   NOP();
   NOP();
   NOP();

   SER_CLK_H;

   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();

   SER_CLK_L;
   
   if (SER_DATA_IN) //Data 4
      t |= BIT4;

   NOP();
   NOP();
   NOP();

   SER_CLK_H;

   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();

   SER_CLK_L;
   
   if (SER_DATA_IN) //Data 3
      t |= BIT3;

   NOP();
   NOP();
   NOP();

   SER_CLK_H;

   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();

   SER_CLK_L;
   
   if (SER_DATA_IN) //Data 2
      t |= BIT2;

   NOP();
   NOP();
   NOP();

   SER_CLK_H;

   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();

   SER_CLK_L;
   
   if (SER_DATA_IN) //Data 1
      t |= BIT1;

   NOP();
   NOP();
   NOP();

   SER_CLK_H;

   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();

   SER_DATA_OUT_1;

   if (SER_DATA_IN) //Data 0
      t |= BIT0;

	*b = t;
}
/******************************************************************************/ 
void spi_drv_writebytes(unsigned char *buff, unsigned short len)
{
	unsigned short i, d=0;

	for(i=0;i<len;i++)
	{
		WDR();
#ifdef SLOW_COM		
		spi_selectChip();
		spi_write(buff[i]);
		spi_unselectChip();
#endif

#ifdef FAST_COM
		spi_selectChip_fast();
		spi_write_fast(buff[i]);
		spi_unselectChip_fast();
#endif		
		buff[i] = d;
	}
	i=0;
}
/******************************************************************************/ 
void spi_drv_readbytes(unsigned char *buff, unsigned short len)
{
	unsigned short i, d;
	unsigned short dummy_data = 0x00;
	
	for(i=0;i<len;i++)
	{
		WDR();
#ifdef SLOW_COM
		spi_selectChip();
		spi_read(&d);
		spi_unselectChip();
#endif
#ifdef FAST_COM
		spi_selectChip_fast();
		spi_read_fast(&d);
		spi_unselectChip_fast();
#endif
		buff[i] = d;
	}
    i = i++;
}
/******************************************************************************/ 
static BOOL Master_Transfer (void)
{
    BOOL valid = FALSE;
    unsigned char boardtype;
	int i=0;
#ifdef FAST_COM
	int timeout = 256;
#endif

#ifdef SLOW_COM
    int timeout = 1024;
#endif		

    spi_drv_writebytes(spi_data, CMD_BUFFER_SIZE);
    boardtype = spi_data[2];
    
#ifdef FAST_COM
	wait2(5000);
#endif
#ifdef SLOW_COM	
	wait2(5000);
	wait2(5000);
	wait2(5000);
#endif
	
	while(1)
	{
	 	spi_drv_readbytes(&spi_data[0], 1);
		if(spi_data[0] == SLASH_CHAR)
			break;
			
		if(spi_data[0] == CARRIAGE_RETURN)
			return FALSE;
			
		if(--timeout == 0)
			return FALSE;
			
		WDR();
	}
	
	spi_drv_readbytes(&spi_data[1], CMD_BUFFER_SIZE-1);

	valid = TRUE;

    return valid;
}
/******************************************************************************/ 
unsigned char CalcCheckSum(unsigned char *binary_buf, int size)
{
	long acc = 0xAA;			/* Prime the accumulator */
	for( ; size>0; size -= 1)		/* Accumulate the sum */
		acc += *binary_buf++;

	while(acc > 255)			/* Carry? */
		acc -= 255;		/* Yes. Subtract 256 & add 1 */

	return  ~(unsigned char)acc;	/* Return the sum */
}
/******************************************************************************/ 
void Build_Master_write_message (unsigned char opcode, //opcode for the command
							  unsigned char n_boardtype,	//board type
                              unsigned char msg_length,	//length of the completed packet.
                              unsigned char data_length,	//length of the cmd_data buffer
                              unsigned char *cmd_data)		//command specific data
{

    int i;

    for (i=0; i<CMD_BUFFER_SIZE; i++)
	   spi_data[i] = 0x00;
	    
	spi_data[0] = SLASH_CHAR;
    spi_data[1] = MSG_HDR;
    spi_data[2] = n_boardtype;
		
	spi_data[3] = opcode;

	for (i=0;i<data_length; i++)
    {
        spi_data[i+4] = cmd_data[i];
    }
	spi_data[msg_length-2] = CalcCheckSum(&spi_data[0], msg_length-2);
	spi_data[msg_length-1] = CARRIAGE_RETURN;
	spi_tx_len = msg_length;
}

/******************************************************************************/
BOOL Get_ModelNumber (unsigned char boardtype, unsigned short* modnum)
{
   Build_Master_write_message(GET_MODEL_NUMBER_OPCODE,
                	  		boardtype,
                            6,
                            0,
                            (void *)0);

    if (Master_Transfer())
    {
		*modnum =  Bytes_to_Integer(RETURN_DATA,2);
        return TRUE;
    } 

    return FALSE;
}
/******************************************************************************/
BOOL Get_SerialNumber (unsigned char boardtype, unsigned long* sernum)
{
   Build_Master_write_message(GET_SERIAL_NUMBER_OPCODE,
                	  		boardtype,
                            6,
                            0,
                            (void *)0);

    if (Master_Transfer())
    {
		*sernum =  Bytes_to_Integer(RETURN_DATA,4);
        return TRUE;
    }

    return FALSE;
}
/******************************************************************************/
BOOL Get_HardwareREV (unsigned char boardtype, unsigned int* hardrev)
{
   Build_Master_write_message(GET_HARDWARE_REVISION_OPCODE,
                	  		boardtype,
                            6,
                            0,
                            (void *)0);

    if (Master_Transfer())
    {
		*hardrev =  Bytes_to_Integer(RETURN_DATA,2);
        return TRUE;
    }

    return FALSE;
}
/******************************************************************************/
BOOL Get_FirmwareREV (unsigned char boardtype, unsigned long* firmrev)
{
   Build_Master_write_message(GET_FIRMWARE_REVISION_OPCODE,
                	  		boardtype,
                            6,
                            0,
                            (void *)0);

    if (Master_Transfer())
    {
		*firmrev =  Bytes_to_Integer(RETURN_DATA,3);
        return TRUE;
    }

    return FALSE;
}
/******************************************************************************/
BOOL Get_DTSAlgorithmREV (unsigned char boardtype, unsigned long* dtsalg)
{
   Build_Master_write_message(GET_DTS_ALGORITHM_REVISION_OPCODE,
                	  		boardtype,
                            6,
                            0,
                            (void *)0);

    if (Master_Transfer())
    {
		*dtsalg =  Bytes_to_Integer(RETURN_DATA,3);
        return TRUE;
    }

    return FALSE;
}
/******************************************************************************/
BOOL Set_OutputMode (unsigned char boardtype, unsigned long output)
{
	unsigned char data_buffer[4];

	data_buffer[0] = output;      
	data_buffer[1] = 0;
	data_buffer[2] = 0;
	data_buffer[3] = 0;

	Build_Master_write_message(SET_OUTPUT_MODE_OPCODE,
							boardtype,
							10,
							4,
							&data_buffer[0]);

	return Master_Transfer();
}
/******************************************************************************/
BOOL Get_OutputMode (unsigned char boardtype, unsigned long* output)
{
   Build_Master_write_message(GET_OUTPUT_MODE_OPCODE,
                	  		boardtype,
                            6,
                            0,
                            (void *)0);

    if (Master_Transfer())
    {
		*output =  Bytes_to_Integer(RETURN_DATA,4);
        return TRUE;
    }

    return FALSE;
}
/******************************************************************************/
BOOL Set_LfeMode(unsigned char boardtype, unsigned long lfe)
{
	unsigned char data_buffer[4];

	data_buffer[0] = lfe & 0xFF;
	data_buffer[1] = 0;
	data_buffer[2] = 0;
	data_buffer[3] = 0;

	Build_Master_write_message(SET_LFE_MODE_OPCODE,
							boardtype,
							10,
							4,
							&data_buffer[0]);

	return Master_Transfer();
}
/******************************************************************************/
BOOL Get_LfeMode (unsigned char boardtype, float* lfe)
{
   Build_Master_write_message(GET_LFE_MODE_OPCODE,
                	  		boardtype,
                            6,
                            0,
                            (void *)0);

    if (Master_Transfer())
    {
		*lfe =  Bytes_to_Float(RETURN_DATA,4);
        return TRUE;
    }

    return FALSE;
}
/******************************************************************************/
BOOL Set_MMR_UM_OutputLFECutoff(unsigned char boardtype, unsigned long lfe_cuttoff)
{
	unsigned char data_buffer[4];

	if (lfe_cuttoff == 0)
	   data_buffer[0] = 0;
	else if (lfe_cuttoff == 1)
	   data_buffer[0] = 60;   
	else if (lfe_cuttoff == 2)
	   data_buffer[0] = 80;   
	else if (lfe_cuttoff == 3)
	   data_buffer[0] = 100;   
	else if (lfe_cuttoff == 4)
	   data_buffer[0] = 120;   
	else if (lfe_cuttoff == 5)
	   data_buffer[0] = 140;   
	data_buffer[1] = 0;
	data_buffer[2] = 0;
	data_buffer[3] = 0;

	Build_Master_write_message(SET_MMR_UM_LFE_CUT_OPCODE,
							boardtype,
							10,
							4,
							&data_buffer[0]);

	return Master_Transfer();
}
/******************************************************************************/
BOOL Set_MMR_DM_OutputLFECutoff(unsigned char boardtype, unsigned long lfe_cuttoff)
{
	unsigned char data_buffer[4];

	if (lfe_cuttoff == 0)
	   data_buffer[0] = 0;
	else if (lfe_cuttoff == 1)
	   data_buffer[0] = 60;   
	else if (lfe_cuttoff == 2)
	   data_buffer[0] = 80;   
	else if (lfe_cuttoff == 3)
	   data_buffer[0] = 100;   
	else if (lfe_cuttoff == 4)
	   data_buffer[0] = 120;   
	else if (lfe_cuttoff == 5)
	   data_buffer[0] = 140;   
	data_buffer[1] = 0;
	data_buffer[2] = 0;
	data_buffer[3] = 0;

	Build_Master_write_message(SET_MMR_DM_LFE_CUT_OPCODE,
							boardtype,
							10,
							4,
							&data_buffer[0]);

	return Master_Transfer();
}
/******************************************************************************/
BOOL Set_InputSource(unsigned char boardtype, unsigned long input_source)
{
   unsigned char data_buffer[4];

   data_buffer[0] = input_source & 0xFF;
   data_buffer[1] = 0;
   data_buffer[2] = 0;
   data_buffer[3] = 0;

   Build_Master_write_message(SET_MMR_INPUT_SOURCE_OPCODE,
							boardtype,
							10,
							4,
							&data_buffer[0]);

   return Master_Transfer();
}
/******************************************************************************/
BOOL Get_MMR_Mode(unsigned char boardtype, unsigned long* mode)
{
   Build_Master_write_message(GET_MMR_MODE_OPCODE,
                	  		boardtype,
                            6,
                            0,
                            (void *)0);

    if (Master_Transfer())
    {
		*mode =  Bytes_to_Integer(RETURN_DATA,4);
        return TRUE;
    }

    return FALSE;
}