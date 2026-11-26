//#include <iom128v.h>
#include <ioCAN128v.h>
#include <macros.h>
#include "common.h"
#include "M62xx.h"
#include "CANmsg.h"
#include "common.h"
#include "paramdef.h"
#include "OpenGear.h"

unsigned char read_data(void);//read byte from altera , used by altera read
unsigned char read_data1(void);//read byte from altera , used by altera read
unsigned char read_data2(void);//read byte from altera , used by altera read
void write_data(unsigned char data_out);


/*****************************************************************/
// call this routine to write data  
void write_data(unsigned char data_out)
{
 unsigned char i;
 
 ALTERA_CLOCK_LOW;		  	  	  // have clock low
 
 for (i=0;i<8;i++) 	  			  //BIT COUNTER = 8
 {
  if ((data_out & 0x80) == 0)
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
 
 for (i=0;i<8;i++) 			 // BIT_COUNTER = 8 
 {
  ALTERA_CLOCK_HIGH; 		// CLOCK HIGH
  ALTERA_CLOCK_LOW;	 		// CLOCK LOW
  
  data_in = data_in << 1;	 // left shift 1 place
  
  if ((DATA_READ) == 0) 
  	 data_in &= ~0x01;	  	 // read 0 for data
  else
  	 data_in |= 0x01;	  	 // read 1 for data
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
 
 for (i=0;i<8;i++) 			 // BIT_COUNTER = 8 
 {
  ALTERA_CLOCK_HIGH; 		// CLOCK HIGH
  ALTERA_CLOCK_LOW;	 		// CLOCK LOW
  
  data_in = data_in << 1;	 // left shift 1 place
  
  if ((DATA_READ1) == 0) 
  	 data_in &= ~0x01;	  	 // read 0 for data
  else
  	 data_in |= 0x01;	  	 // read 1 for data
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
 
 for (i=0;i<8;i++) 			 // BIT_COUNTER = 8 
 {
  ALTERA_CLOCK_HIGH; 		// CLOCK HIGH
  ALTERA_CLOCK_LOW;	 		// CLOCK LOW
  
  data_in = data_in << 1;	 // left shift 1 place
  
  if ((DATA_READ2) == 0) 
  	 data_in &= ~0x01;	  	 // read 0 for data
  else
  	 data_in |= 0x01;	  	 // read 1 for data
 }
 return data_in;
}

