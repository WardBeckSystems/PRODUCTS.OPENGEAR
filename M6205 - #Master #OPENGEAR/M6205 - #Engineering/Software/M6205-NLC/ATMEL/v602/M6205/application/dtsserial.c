#include <ioCAN128v.h>
#include <macros.h>
#include <stdio.h>
#include <string.h>

#include "dtsserial.h"
#include "bits.h"
#include "settings.h"
#include "boardtype.h"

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

#ifndef M6205A
#ifndef DOLBY_DECODER

static unsigned char spi_data[CMD_BUFFER_SIZE];
static unsigned char spi_tx_len = 0;
#define RETURN_DATA &spi_data[4]

//#define FAST_COM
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
   return (SER_DATA_IN);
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
#ifdef SLOW_COM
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
#endif
/******************************************************************************/ 
#ifdef FAST_COM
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

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   NOP();
   NOP();
   NOP();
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
#endif
/******************************************************************************/ 
#ifdef SLOW_COM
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
#endif
/******************************************************************************/ 
#ifdef FAST_COM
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

   NOP();
   NOP();
   NOP();
   NOP();
   NOP();
   NOP();

   SER_CLK_H;
   SER_CS_H;
}
#endif
/******************************************************************************/ 
#ifdef SLOW_COM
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
#endif
/******************************************************************************/ 
#ifdef FAST_COM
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

   PORTB = p;
/////////////////////////////////////////////   
}
#endif
/******************************************************************************/ 
#ifdef SLOW_COM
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
#endif
/******************************************************************************/ 
#ifdef FAST_COM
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


   if (SER_DATA_IN) //data7
      t |= BIT7;
	  
   SER_CLK_L;
   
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

   if (SER_DATA_IN) //Data 6
      t |= BIT6;

   SER_CLK_L;
   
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

   if (SER_DATA_IN) //Data 5
      t |= BIT5;

   SER_CLK_L;
   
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

   if (SER_DATA_IN) //Data 4
      t |= BIT4;

   SER_CLK_L;
   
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

   if (SER_DATA_IN) //Data 3
      t |= BIT3;

   SER_CLK_L;
   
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

   if (SER_DATA_IN) //Data 2
      t |= BIT2;

   SER_CLK_L;
   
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

   if (SER_DATA_IN) //Data 1
      t |= BIT1;

   SER_CLK_L;
   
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

   if (SER_DATA_IN) //Data 0
      t |= BIT0;

   SER_DATA_OUT_1;

   *b = t;
}
#endif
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
    //cprintf("master transfer in\n");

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

    //cprintf("master transfer out\n");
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
/******************************************************************************/
BOOL Set_NLC_Preset(unsigned char boardtype, unsigned long preset)
{
   unsigned char data_buffer[4];

   data_buffer[0] = preset & 0xFF;
   data_buffer[1] = 0;
   data_buffer[2] = 0;
   data_buffer[3] = 0;

   Build_Master_write_message(SET_NLC_PRESET_OPCODE,
							boardtype,
							10,
							4,
							&data_buffer[0]);

   return Master_Transfer();
}
/******************************************************************************/
BOOL Set_NLC_OutMode(unsigned char boardtype, unsigned long mode)
{
   unsigned char data_buffer[4];

   data_buffer[0] = mode & 0xFF;
   data_buffer[1] = 0;
   data_buffer[2] = 0;
   data_buffer[3] = 0;

   Build_Master_write_message(SET_NLC_OUT_MODE_OPCODE,
							boardtype,
							10,
							4,
							&data_buffer[0]);

   return Master_Transfer();
}
/******************************************************************************/
BOOL Get_NLC_TargetLevel (unsigned char boardtype, unsigned char preset, unsigned long* target)
{
   unsigned char data_buffer[4];
   
   data_buffer[0] = preset;
   data_buffer[1] = 0x00;
   data_buffer[2] = 0x00;
   data_buffer[3] = 0x00;
   
   Build_Master_write_message(GET_NLC_TARGET_LEVEL_OPCODE,
                	  		boardtype,
                            10,
                            4,
                            &data_buffer[0]);

    if (Master_Transfer())
    {
		*target =  Bytes_to_Integer(RETURN_DATA+4,4);
        *target += 40;
		return TRUE;
    }

    return FALSE;
}
/******************************************************************************/
BOOL Set_NLC_TargetLevel(unsigned char boardtype, unsigned char preset, long target)
{
   unsigned char data_buffer[8];
   
   data_buffer[0] = preset;
   data_buffer[1] = 0x00;
   data_buffer[2] = 0x00;
   data_buffer[3] = 0x00;
   
   target -= 40;
   
   data_buffer[4] = target & 0xFF;
   data_buffer[5] = (target >> 8) & 0xFF;
   data_buffer[6] = (target >> 16) & 0xFF;
   data_buffer[7] = (target >> 24) & 0xFF;
   
/*   if (target != 0)
   {
      data_buffer[4] = target;
      data_buffer[5] = 0xFF;
      data_buffer[6] = 0xFF;
      data_buffer[7] = 0xFF;
   }
   else
   {
      data_buffer[4] = target;
      data_buffer[5] = 0;
      data_buffer[6] = 0;
      data_buffer[7] = 0;
   }	*/  

   Build_Master_write_message(SET_NLC_TARGET_LEVEL_OPCODE,
							boardtype,
							14,
							8,
							&data_buffer[0]);

   return Master_Transfer();
}
/******************************************************************************/
BOOL Get_NLC_Preset (unsigned char boardtype, unsigned char *preset)
{
   Build_Master_write_message(GET_NLC_PRESET_OPCODE,
                	  		boardtype,
                            6,
                            0,
                            (void *)0);

    if (Master_Transfer())
    {
		*preset =  Bytes_to_Integer(RETURN_DATA,1);
        return TRUE;
    }

    return FALSE;
}
/******************************************************************************/
BOOL Get_NLC_OutMode (unsigned char boardtype, unsigned char *mode)
{
   Build_Master_write_message(GET_NLC_OUT_MODE_OPCODE,
                	  		boardtype,
                            6,
                            0,
                            (void *)0);

    if (Master_Transfer())
    {
		*mode =  Bytes_to_Integer(RETURN_DATA,1);
        return TRUE;
    }

    return FALSE;
}
/******************************************************************************/
/*#ifdef DTS_NLC
BOOL Set_NLC_UserParams(unsigned char boardtype, char target)
{
   unsigned char data_buffer[44];
   int tempInt;
   float tempFloat;
   int i;
   
   //1st 4 bytes - Correction Ratio
   tempFloat = getNlcUserCorrectionRatio();
   tempFloat /= 100;
//   cprintf("Correction Ratio = %f\n", tempFloat);
   memcpy(&data_buffer[0], &tempFloat, 4);
//   for (i = 0; i < 4; i++)
//      cprintf("data_buffer[%d] = %X \n", i, data_buffer[i]);
	  
   //2nd 4 bytes - Upper Threshold
   tempInt = getNlcUserUpperThreshold();
//   cprintf("Upper Threshold = %d\n", tempInt);
   data_buffer[4] = tempInt;
   data_buffer[5] = 0;
   data_buffer[6] = 0;
   data_buffer[7] = 0;
//   for (i = 4; i < 8; i++)
//      cprintf("data_buffer[%d] = %X \n", i, data_buffer[i]);
   
   //3rd 4 bytes - Lower Threshold
   tempInt = getNlcUserLowerThreshold();
//   cprintf("Lower Threshold = %d\n", tempInt);
   data_buffer[8] = tempInt;
   data_buffer[9] = 0;
   data_buffer[10] = 0;
   data_buffer[11] = 0;
//   for (i = 8; i < 12; i++)
//      cprintf("data_buffer[%d] = %X \n", i, data_buffer[i]);
   
   //4th 4 bytes - Dead Band
   tempFloat = getNlcUserDeadBand();
   tempFloat /= 2;
//   cprintf("Dead Band = %f\n", tempFloat);
   memcpy(&data_buffer[12], &tempFloat, 4);
//   for (i = 12; i < 16; i++)
//      cprintf("data_buffer[%d] = %X \n", i, data_buffer[i]);
   
   //5th 4 bytes - Noise Floor
   tempInt = getNlcUserNoiseFloor();
   tempInt -= 80;
//   cprintf("Noise Floor = %d\n", tempInt);
   data_buffer[16] = tempInt;
   data_buffer[17] = 0xFF;
   data_buffer[18] = 0xFF;
   data_buffer[19] = 0xFF;
//   for (i = 16; i < 20; i++)
//      cprintf("data_buffer[%d] = %X \n", i, data_buffer[i]);
   
   //6th 4 bytes - Attack/Rise
   tempInt = getNlcUserAttackRise();
//   cprintf("Attck/Rise = %d\n", tempInt);
   data_buffer[20] = tempInt;
   data_buffer[21] = 0;
   data_buffer[22] = 0;
   data_buffer[23] = 0;
//   for (i = 20; i < 24; i++)
//      cprintf("data_buffer[%d] = %X \n", i, data_buffer[i]);
   
   //7th 4 bytes - Release/Fall
   tempInt = getNlcUserReleaseFall();
//   cprintf("Release/Fall = %d\n", tempInt);
   data_buffer[24] = (tempInt & 0x00FF);
   data_buffer[25] = (tempInt & 0xFF00) >> 8;
   data_buffer[26] = 0;
   data_buffer[27] = 0;
//   for (i = 24; i < 28; i++)
//      cprintf("data_buffer[%d] = %X \n", i, data_buffer[i]);
   
   //8th 4 bytes - Frequency Shaping
   tempFloat = getNlcUserFrequencyShaping();
   tempFloat /= 100;
   //if (tempFloat == 0)
   tempFloat = 0.01;
//   cprintf("Frequency Shaping = %f\n", tempFloat);
   memcpy(&data_buffer[28], &tempFloat, 4);
//   for (i = 28; i < 32; i++)
//      cprintf("data_buffer[%d] = %X \n", i, data_buffer[i]);
   
   //9th 4 bytes - Compressor Threshold
   tempInt = getNlcUserCompressorThreshold();
//   cprintf("Compressor Threshold = %d\n", tempInt);
   data_buffer[32] = tempInt;
   data_buffer[33] = 0;
   data_buffer[34] = 0;
   data_buffer[35] = 0;
//   for (i = 32; i < 36; i++)
//      cprintf("data_buffer[%d] = %X \n", i, data_buffer[i]);
   
   //10th 4 bytes - Compressor Ratio
   tempFloat = getNlcUserCompressorRatio();
   tempFloat /= 100;
//   cprintf("FCompressor Ratio = %f\n", tempFloat);
   memcpy(&data_buffer[36], &tempFloat, 4);
//   for (i = 36; i < 40; i++)
//      cprintf("data_buffer[%d] = %X \n", i, data_buffer[i]);
   
   //11th 4 bytes - Target Level
   if (target != 0)
   {
      data_buffer[40] = target - 40;
      data_buffer[41] = 0xFF;
      data_buffer[42] = 0xFF;
      data_buffer[43] = 0xFF;
   }
   else
   {
      data_buffer[40] = 0;
      data_buffer[41] = 0;
      data_buffer[42] = 0;
      data_buffer[43] = 0;
   }	  
 

   Build_Master_write_message(SET_NLC_USER_PARAMS_OPCODE,
							boardtype,
							50,
							44,
							&data_buffer[0]);

   return Master_Transfer();
}
#endif*/
/******************************************************************************/
#ifdef DTS_NLC
BOOL Set_NLC_UserParams(unsigned char boardtype, long target)
{
   unsigned char data_buffer[44];
   int tempInt;
   float tempFloat;
   int i;
   unsigned char *pf;
   
//   cprintf("-=-=-=-=-=-=-=-=-=-=-\n");
//   cprintf("writing to card : \n");

   //1st 4 bytes - Correction Ratio
   tempFloat = getNlcUserCorrectionRatio();
   tempFloat /= 100;

//   cprintf("Correction Ratio = %f\n",tempFloat);
   
   pf = (unsigned char *)&tempFloat;
   data_buffer[0] = pf[0];
   data_buffer[1] = pf[1];
   data_buffer[2] = pf[2];
   data_buffer[3] = pf[3];
	  
   //2nd 4 bytes - Upper Threshold
   tempInt = getNlcUserUpperThreshold();
   
//   cprintf("Upper Threshold = %d\n",tempInt);

   data_buffer[4] = tempInt;
   data_buffer[5] = 0;
   data_buffer[6] = 0;
   data_buffer[7] = 0;
   
   //3rd 4 bytes - Lower Threshold
   tempInt = getNlcUserLowerThreshold();

//   cprintf("Lower Threshold = %d\n",tempInt);

   data_buffer[8] = tempInt;
   data_buffer[9] = 0;
   data_buffer[10] = 0;
   data_buffer[11] = 0;
   
   //4th 4 bytes - Dead Band
   tempFloat = getNlcUserDeadBand();
   tempFloat /= 2;

//   cprintf("Dead Band = %f\n",tempFloat);

   pf = (unsigned char *)&tempFloat;
   data_buffer[12] = pf[0];
   data_buffer[13] = pf[1];
   data_buffer[14] = pf[2];
   data_buffer[15] = pf[3];
   
   //5th 4 bytes - Noise Floor
   tempInt = getNlcUserNoiseFloor();
   tempInt -= 80;

//   cprintf("Noise Floor = %d\n",tempInt);

   data_buffer[16] = tempInt;
   data_buffer[17] = 0xFF;
   data_buffer[18] = 0xFF;
   data_buffer[19] = 0xFF;
   
   //6th 4 bytes - Attack/Rise
   tempInt = getNlcUserAttackRise();

//   cprintf("Attck/Rise = %d\n",tempInt);

   data_buffer[20] = tempInt;
   data_buffer[21] = 0;
   data_buffer[22] = 0;
   data_buffer[23] = 0;
   
   //7th 4 bytes - Release/Fall
   tempInt = getNlcUserReleaseFall();

//   cprintf("Release/Fall = %d\n",tempInt);

   data_buffer[24] = (tempInt & 0x00FF);
   data_buffer[25] = (tempInt & 0xFF00) >> 8;
   data_buffer[26] = 0;
   data_buffer[27] = 0;
   
   //8th 4 bytes - Frequency Shaping
   tempFloat = getNlcUserFrequencyShaping();
   tempFloat /= 100;

//   cprintf("Frequency Shaping = %f\n",tempFloat);

   pf = (unsigned char *)&tempFloat;
   data_buffer[28] = pf[0];
   data_buffer[29] = pf[1];
   data_buffer[30] = pf[2];
   data_buffer[31] = pf[3];
   
   //9th 4 bytes - Compressor Threshold
   tempInt = getNlcUserCompressorThreshold();

//   cprintf("Compressor Threshold = %d\n",tempInt);

   data_buffer[32] = tempInt;
   data_buffer[33] = 0;
   data_buffer[34] = 0;
   data_buffer[35] = 0;
   
   //10th 4 bytes - Compressor Ratio
   tempFloat = getNlcUserCompressorRatio();
   tempFloat /= 100;

//   cprintf("Compressor Ratio = %f\n",tempFloat);

   pf = (unsigned char *)&tempFloat;
   data_buffer[36] = pf[0];
   data_buffer[37] = pf[1];
   data_buffer[38] = pf[2];
   data_buffer[39] = pf[3];
   
   //11th 4 bytes - Target Level
   target -= 40;
//   cprintf("Target Level = %d\n",target);

   data_buffer[40] = target & 0xFF;
   data_buffer[41] = (target >> 8) & 0xFF;
   data_buffer[42] = (target >> 16) & 0xFF;
   data_buffer[43] = (target >> 24) & 0xFF;

//   cprintf("-=-=-=-=-=-=-=-=-=-=-\n");
/*   if (target != 0)
   {
      data_buffer[40] = target - 40;
      data_buffer[41] = 0xFF;
      data_buffer[42] = 0xFF;
      data_buffer[43] = 0xFF;
   }
   else
   {
      data_buffer[40] = 0;
      data_buffer[41] = 0;
      data_buffer[42] = 0;
      data_buffer[43] = 0;
   }*/	  

   Build_Master_write_message(SET_NLC_USER_PARAMS_OPCODE,
							boardtype,
							50,
							44,
							&data_buffer[0]);

   return Master_Transfer();
}
#endif
/******************************************************************************/
BOOL Set_EnableFinalLimitter(unsigned char boardtype, unsigned char b_enable)
{
   unsigned char data_buffer;

   data_buffer = b_enable;

   Build_Master_write_message(SET_OUTPUT_LIMITER_ENABLE_OPCODE,
							boardtype,
							7,
							1,
							&data_buffer);

   return Master_Transfer();
}
/******************************************************************************/
BOOL Get_NLC_InShortAvg (unsigned char boardtype, float *shrtavg)
{
   Build_Master_write_message(GET_NLC_IN_SHORT_AVG_OPCODE,
                	  		boardtype,
                            6,
                            0,
                            (void *)0);

    if (Master_Transfer())
    {
		*shrtavg =  Bytes_to_Float(RETURN_DATA,4);
        return TRUE;
    }

    return FALSE;
}
/******************************************************************************/
BOOL Get_NLC_InTruePeak (unsigned char boardtype, float *truepeak)
{
   Build_Master_write_message(GET_NLC_IN_TRUE_PEAK_OPCODE,
                	  		boardtype,
                            6,
                            0,
                            (void *)0);

    if (Master_Transfer())
    {
		*truepeak =  Bytes_to_Float(RETURN_DATA,4);
        return TRUE;
    }

    return FALSE;
}
/******************************************************************************/
BOOL Get_NLC_OutShortAvg (unsigned char boardtype, float *shrtavg)
{
   Build_Master_write_message(GET_NLC_OUT_SHORT_AVG_OPCODE,
                	  		boardtype,
                            6,
                            0,
                            (void *)0);

    if (Master_Transfer())
    {
		*shrtavg =  Bytes_to_Float(RETURN_DATA,4);
        return TRUE;
    }

    return FALSE;
}
/******************************************************************************/
BOOL Get_NLC_OutTruePeak (unsigned char boardtype, float *truepeak)
{
   Build_Master_write_message(GET_NLC_OUT_TRUE_PEAK_OPCODE,
                	  		boardtype,
                            6,
                            0,
                            (void *)0);

    if (Master_Transfer())
    {
		*truepeak =  Bytes_to_Float(RETURN_DATA,4);
        return TRUE;
    }

    return FALSE;
}
/******************************************************************************/
/******************************************************************************/
BOOL Get_NLC_OutCorrection (unsigned char boardtype, float *ratio)
{
   Build_Master_write_message(GET_NLC_OUT_CORRECTION_OPCODE,
                	  		boardtype,
                            6,
                            0,
                            (void *)0);

    if (Master_Transfer())
    {
		*ratio =  Bytes_to_Float(RETURN_DATA,4);
        return TRUE;
    }

    return FALSE;
}
/******************************************************************************/
BOOL Get_NLC_OutCompression (unsigned char boardtype, float *ratio)
{
   Build_Master_write_message(GET_NLC_OUT_COMPRESSION_OPCODE,
                	  		boardtype,
                            6,
                            0,
                            (void *)0);

    if (Master_Transfer())
    {
		*ratio =  Bytes_to_Float(RETURN_DATA,4);
        return TRUE;
    }

    return FALSE;
}
/******************************************************************************/
BOOL Set_OutputLimiter(unsigned char boardtype, unsigned long limiter)
{
	unsigned char data_buffer;

	data_buffer = limiter & 0xFF;

	Build_Master_write_message(SET_OUTPUT_LIMITER_ENABLE_OPCODE,
							boardtype,
							7,
							1,
							&data_buffer);

	return Master_Transfer();
}
/******************************************************************************/
BOOL Set_MM_EnableMultiFinalLimiter(unsigned char boardtype, unsigned char b_enable)
{
 	unsigned char data_buffer;

	data_buffer = b_enable;

	Build_Master_write_message(SET_MMR_MULTIFINALLIMITERS_OPCODE,
							boardtype,
							7,
							1,
							&data_buffer);

	return Master_Transfer();
}
/******************************************************************************/
BOOL NLC_GetUserPresetParams(unsigned char boardtype) 

/*float *target_Ratio, long *upperLoudnessThresh_dB, long *lowerLoudnessThresh_dB,
	 					float *freezeWindow_dB, long *quietThreshold_dBEq, long *attack_msec, long *release_msec, 
						float *loudnessShaping, long *compressorThresh_dB, float *compressor_Ratio, long *target_level)*/
{
   int tempInt;
   float tempFloat;

 	Build_Master_write_message(GET_NLC_USERPRESET_PARAMS_OPCODE,
							boardtype,
							6,
							0,
						    (void *)0);
    cprintf("-=-=-=-=-=-=-=-=-=-=-\n");
    cprintf("reading from card : \n");

 	if(Master_Transfer())
	{
		tempFloat = *(float *)RETURN_DATA;
//		tempFloat *= 100;
		cprintf("Correction Ratio = %f\n",tempFloat);
		
		tempInt = Bytes_to_Integer(RETURN_DATA+4,4);
		cprintf("Upper Threshold = %d\n",tempInt);
		
		tempInt = Bytes_to_Integer(RETURN_DATA+8,4);
		cprintf("Lower Threshold = %d\n",tempInt);

		tempFloat = *(float *)(RETURN_DATA+12);
        //tempFloat *= 2;
		cprintf("Dead Band = %f\n",tempFloat);
		
		tempInt = Bytes_to_Integer(RETURN_DATA+16,4);
		cprintf("Noise Floor = %d\n",tempInt);

		tempInt = Bytes_to_Integer(RETURN_DATA+20,4);
		cprintf("Attck/Rise = %d\n",tempInt);

		tempInt = Bytes_to_Integer(RETURN_DATA+24,4);
		cprintf("Release/Fall = %d\n",tempInt);

		tempFloat = *(float *)(RETURN_DATA+28);
// 		tempFloat *= 100;
		cprintf("Frequency Shaping = %f\n",tempFloat);
		
		tempInt = Bytes_to_Integer(RETURN_DATA+32,4);
		cprintf("Compressor Threshold = %d\n",tempInt);

		tempFloat = *(float *)(RETURN_DATA+36);
// 		tempFloat *= 100;
		cprintf("Frequency Shaping = %f\n",tempFloat);

	 	tempInt =  Bytes_to_Integer(RETURN_DATA+40,4);
		cprintf("Target Level = %d\n",tempInt);
        return TRUE;
	}
	
   cprintf("-=-=-=-=-=-=-=-=-=-=-\n");
	return FALSE;							
}
/******************************************************************************/
/******************************************************************************/
BOOL Get_NLC_AuxOutMode (unsigned char boardtype, unsigned char *mode)
{
   Build_Master_write_message(SET_NLC_AUX_OUT_MODE_OPCODE,
                	  		boardtype,
                            6,
                            0,
                            (void *)0);

    if (Master_Transfer())
    {
		*mode =  Bytes_to_Integer(RETURN_DATA,1);
        return TRUE;
    }

    return FALSE;
}
/******************************************************************************/
BOOL Set_NLC_AuxOutMode(unsigned char boardtype, unsigned long mode)
{
   unsigned char data_buffer[4];

   data_buffer[0] = mode & 0xFF;
   data_buffer[1] = 0;
   data_buffer[2] = 0;
   data_buffer[3] = 0;

   Build_Master_write_message(SET_NLC_AUX_OUT_MODE_OPCODE,
							boardtype,
							10,
							4,
							&data_buffer[0]);

   return Master_Transfer();
}
/******************************************************************************/
BOOL Get_NLC_AuxInShortAvg (unsigned char boardtype, float *shrtavg)
{
   Build_Master_write_message(GET_NLC_AUX_IN_SHORT_AVG_OPCODE,
                	  		boardtype,
                            6,
                            0,
                            (void *)0);

    if (Master_Transfer())
    {
		*shrtavg =  Bytes_to_Float(RETURN_DATA,4);
        return TRUE;
    }

    return FALSE;
}
/******************************************************************************/
BOOL Get_NLC_AuxInTruePeak (unsigned char boardtype, float *truepeak)
{
   Build_Master_write_message(GET_NLC_AUX_IN_TRUE_PEAK_OPCODE,
                	  		boardtype,
                            6,
                            0,
                            (void *)0);

    if (Master_Transfer())
    {
		*truepeak =  Bytes_to_Float(RETURN_DATA,4);
        return TRUE;
    }

    return FALSE;
}
/******************************************************************************/
BOOL Get_NLC_AuxOutShortAvg (unsigned char boardtype, float *shrtavg)
{
   Build_Master_write_message(GET_NLC_AUX_OUT_SHORT_AVG_OPCODE,
                	  		boardtype,
                            6,
                            0,
                            (void *)0);

    if (Master_Transfer())
    {
		*shrtavg =  Bytes_to_Float(RETURN_DATA,4);
        return TRUE;
    }

    return FALSE;
}
/******************************************************************************/
BOOL Get_NLC_AuxOutTruePeak (unsigned char boardtype, float *truepeak)
{
   Build_Master_write_message(GET_NLC_AUX_OUT_TRUE_PEAK_OPCODE,
                	  		boardtype,
                            6,
                            0,
                            (void *)0);

    if (Master_Transfer())
    {
		*truepeak =  Bytes_to_Float(RETURN_DATA,4);
        return TRUE;
    }

    return FALSE;
}
/******************************************************************************/
BOOL Get_NLC_AuxOutCorrection (unsigned char boardtype, float *ratio)
{
   Build_Master_write_message(GET_NLC_AUX_OUT_CORRECTION_OPCODE,
                	  		boardtype,
                            6,
                            0,
                            (void *)0);

    if (Master_Transfer())
    {
		*ratio =  Bytes_to_Float(RETURN_DATA,4);
        return TRUE;
    }

    return FALSE;
}
/******************************************************************************/
BOOL Get_NLC_AuxOutCompression (unsigned char boardtype, float *ratio)
{
   Build_Master_write_message(GET_NLC_AUX_OUT_COMPRESSION_OPCODE,
                	  		boardtype,
                            6,
                            0,
                            (void *)0);

    if (Master_Transfer())
    {
		*ratio =  Bytes_to_Float(RETURN_DATA,4);
        return TRUE;
    }

    return FALSE;
}
/******************************************************************************/
#ifdef DTS_NLC
BOOL Get_NLC_Status (unsigned char boardtype)
{
   float temp = 0;
   Build_Master_write_message(GET_NLC_STATUS_OPCODE,
                	  		boardtype,
                            6,
                            0,
                            (void *)0);

    if (Master_Transfer())
    {
       int i;
	   
	   // 5.1 Input Short Avg
	   temp = *(float *)(&spi_data[20]);	
	   //cprintf ("offset 20 = %f\n", temp);
	   setNlcInShortAvg(temp);
	   	
	   // 5.1 Input True Peak
	   temp = *(float *)(&spi_data[24]);	
//	   cprintf ("offset 24 = %f\n", temp);
	   setNlcInTruePeak(temp);
	   	
	   // 5.1 Output Short Avg
	   temp = *(float *)(&spi_data[28]);	
//	   cprintf ("offset 28 = %f\n", temp);
	   setNlcOutShortAvg(temp);
	   	
	   // 5.1 Output True Peak
	   temp = *(float *)(&spi_data[32]);	
//	   cprintf ("offset 32 = %f\n", temp);
	   setNlcOutTruePeak(temp);
	   	
	   // 5.1 Correction
	   temp = *(float *)(&spi_data[36]);	
//	   cprintf ("offset 36 = %f\n", temp);
	   setNlcOutCorrection(temp);
	   	
	   // 5.1 Compression
	   temp = *(float *)(&spi_data[40]);	
//	   cprintf ("offset 40 = %f\n", temp);
	   setNlcOutCompression(temp);
	   	
	   // 2.0 Input Short Avg
	   temp = *(float *)(&spi_data[44]);	
//	   cprintf ("offset 44 = %f\n", temp);
	   setNlcAuxInShortAvg(temp);
	   	
	   // 2.0 Input True Peak
	   temp = *(float *)(&spi_data[48]);	
//	   cprintf ("offset 48 = %f\n", temp);
	   setNlcAuxInTruePeak(temp);
	   	
	   // 2.0 Output Short Avg
	   temp = *(float *)(&spi_data[52]);	
//	   cprintf ("offset 52 = %f\n", temp);
	   setNlcAuxOutShortAvg(temp);
	   	
	   // 2.0 Output True Peak
	   temp = *(float *)(&spi_data[56]);	
//	   cprintf ("offset 56 = %f\n", temp);
	   setNlcAuxOutTruePeak(temp);
	   	
	   // 2.0 Correction
	   temp = *(float *)(&spi_data[60]);	
//	   cprintf ("offset 60 = %f\n", temp);
	   setNlcAuxOutCorrection(temp);
	   
	   // 2.0 Compression	
	   temp = *(float *)(&spi_data[64]);	
//	   cprintf ("offset 64 = %f\n", temp);
	   setNlcAuxOutCompression(temp);
	   	
	   //for (i = 0; i < CMD_BUFFER_SIZE; i++)
	      //cprintf ("DATA[%d] = %X\n", i, spi_data[i]);    
	   
		return TRUE;
    }

    return FALSE;
}
#endif
/******************************************************************************/

#endif
#endif