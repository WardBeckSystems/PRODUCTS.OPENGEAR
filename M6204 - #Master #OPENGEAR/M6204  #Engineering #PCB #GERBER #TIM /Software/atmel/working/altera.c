//#include <iom128v.h>
#include <ioCAN128v.h>
#include <macros.h>
#include "common.h"
#include "M6204.h"
#include "CANmsg.h"
#include "common.h"
#include "paramdef.h"
#include "OpenGear.h"
#include "altera.h"

unsigned char read_data(void);//read byte from altera , used by altera read
unsigned char read_data1(void);//read byte from altera , used by altera read
unsigned char read_data2(void);//read byte from altera , used by altera read
void write_data(unsigned char data_out);
void ALTERA_RESET(unsigned int delay);
void ALTERA_read_write(void);
unsigned char ALTERA_read_write_data(unsigned char data_out);

unsigned char ALTERA_BUFFER_out[ALTERA_BUFFER], ALTERA_BUFFER_in[ALTERA_BUFFER];
//unsigned int error_checker = 0;
//unsigned char error0 = 1;

/**************************************************************/
void ALTERA_RESET(unsigned int delay)
{
 
 ALTERA_RESET_PORT |= altera_reset;	   	 // altera in reset
 
 while (delay != 0){
  WDR();
  delay--;
  }
 
  ALTERA_RESET_PORT &= ~altera_reset;	// altera out of reset
}

/*****************************************************************/
// call this routine to write data  
void write_data(unsigned char data_out)
{
 unsigned char i;
 
 ALTERA_CLOCK_LOW;		  	  	  // have clock low
 
 for (i=0;i<BIT_COUNTER;i++) 	  			  //BIT COUNTER = 8
 {
  if ((data_out & BIT7) == 0)
  	 ALTERA_DATA_WRITE_LOW;		   	      // send 0 for data
  else
  	 ALTERA_DATA_WRITE_HIGH;			  // send 1 for data
  
  data_out = data_out << 1;	 	  // left shift 1 place

  ALTERA_CLOCK_HIGH;
  ALTERA_CLOCK_LOW;
 }
}
/*****************************************************************/
// call this routine to read data  
unsigned char read_data(void)
{
 unsigned char i,data_in;

 ALTERA_CLOCK_LOW;		  	 // have clock low
 data_in = 0;			  	 // reset the data register
 
 for (i=0;i<BIT_COUNTER;i++) 			 // BIT_COUNTER = 8 
 {
  ALTERA_CLOCK_HIGH; 		// CLOCK HIGH
  ALTERA_CLOCK_LOW;	 		// CLOCK LOW
  
  data_in = data_in << 1;	 // left shift 1 place
  
  if ((DATA_READ) == 0) 
  	 data_in &= ~BIT0;	  	 // read 0 for data
  else
  	 data_in |= BIT0;	  	 // read 1 for data
 }
 return data_in;
}
/*****************************************************************/
// call this routine to read data  
unsigned char read_data1(void)
{
 unsigned char i,data_in;

 ALTERA_CLOCK_LOW;		  	 // have clock low
 data_in = 0;			  	 // reset the data register
 
 for (i=0;i<BIT_COUNTER;i++) 			 // BIT_COUNTER = 8 
 {
  ALTERA_CLOCK_HIGH; 		// CLOCK HIGH
  ALTERA_CLOCK_LOW;	 		// CLOCK LOW
  
  data_in = data_in << 1;	 // left shift 1 place
  
  if ((DATA_READ1) == 0) 
  	 data_in &= ~BIT0;	  	 // read 0 for data
  else
  	 data_in |= BIT0;	  	 // read 1 for data
 }
 return data_in;
}
/*****************************************************************/
// call this routine to read data  
unsigned char read_data2(void)
{
 unsigned char i,data_in;

 ALTERA_CLOCK_LOW;		  	 // have clock low
 data_in = 0;			  	 // reset the data register
 
 for (i=0;i<BIT_COUNTER;i++) 			 // BIT_COUNTER = 8 
 {
  ALTERA_CLOCK_HIGH; 		// CLOCK HIGH
  ALTERA_CLOCK_LOW;	 		// CLOCK LOW
  
  data_in = data_in << 1;	 // left shift 1 place
  
  if ((DATA_READ2) == 0) 
  	 data_in &= ~BIT0;	  	 // read 0 for data
  else
  	 data_in |= BIT0;	  	 // read 1 for data
 }
 return data_in;
}
/*****************************************************************/
// This is a multi byte write routine to the ALTERA that also reads
// data at the same time from the ALTERA.

void ALTERA_read_write(void)
{
 unsigned char index = 0;
 
 //ALTERA_CLOCK_HIGH;		  	  	  // have clock high
 //ALTERA_FSYNCH_LOW;
 //ALTERA_CLOCK_LOW;		  	  	  // have clock high
 //ALTERA_CLOCK_HIGH;		  	  	  // have clock high
 
 while (index < ALTERA_BUFFER){
 	   ALTERA_BUFFER_in[index] = ALTERA_read_write_data(ALTERA_BUFFER_out[index]);
 	   index++;
	   }
 
 ALTERA_FSYNCH_HIGH;
 
}
/*****************************************************************/
// Call this routine to write data to the ALTERA one bit at a time.
// The number of bit shifted in are limited by constant BIT_COUNTER.
// MSB is shifted out first.
// e.g. write_data(DIP_SWITCHES);
 
unsigned char ALTERA_read_write_data(unsigned char data_out)
{
 unsigned char i, data_in = 0;
 
 ALTERA_FSYNCH_LOW;
 ALTERA_CLOCK_LOW;		  	  	  // have clock low
  
 for (i = 0; i < BIT_COUNTER; i++) 	  //BIT COUNTER = 8
 {
  if ((data_out & BIT7) == 0)
  	 ALTERA_WRITE_LOW;		   	  // send 0 for data
  else
  	 ALTERA_WRITE_HIGH;			  // send 1 for data
  
  data_out = data_out << 1;	 	  // left shift 1 place
  
  ALTERA_CLOCK_HIGH;
   
  data_in = data_in << 1;	 	  // left shift 1 place
  
  if ((ALTERA_DATA_READ) != 0)
  	 data_in |= BIT0;  	 		  // received 1 for data
  else
  	 data_in &= ~BIT0;			  // received 0 for data
  
  ALTERA_CLOCK_LOW;
  
  
   }

 return data_in;
}

