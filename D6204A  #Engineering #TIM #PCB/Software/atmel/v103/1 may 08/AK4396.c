#include <ioCAN128v.h>
#include <macros.h>
#include "common.h"
#include "AK4396.h"

unsigned char AK4396_left_ch_attenuation = 127;
unsigned char AK4396_right_ch_attenuation = 127;

void init_AK4396(void);
void AK4396_write(unsigned char address, unsigned char data);
void AK4396_write_data(unsigned char data_out);
void REFRESH_AK4396(void);
void AK4396_RESET(unsigned int time);
unsigned char AK4396_attenuation_table(unsigned char raw_data_decibels);
void AK4396_POWER_DOWN(void);

/****************************************************/
//  AK4396 SUBROUTINES
/****************************************************/
void AK4396_RESET(unsigned int time)
{
 AK4396_RS_LOW;		  	  // reset the AK4396
 wait(time);
 AK4396_RS_HIGH;		  // take AK4396 out of reset
 wait(time);
}
/***************************************************/
void AK4396_POWER_DOWN(void)
{
 AK4396_RS_LOW;		  	  // reset the AK4396
}
/***************************************************/
void REFRESH_AK4396(void)
{
 AK4396_left_ch_attenuation = AK4396_attenuation_table(0);
 AK4396_right_ch_attenuation = AK4396_attenuation_table(0);
  
 AK4396_write(0x00,0x07); // send to address 0
 //AK4396_write(0x01,0x1A); // send to address 1
 //AK4396_write(0x01,0x02); // send to address 1
 if (fs == DOUBLE_SPEED)
   AK4396_write(0x01,0x0A); // send to address 1
 else if (fs == QUAD_SPEED)
   AK4396_write(0x01,0x12); // send to address 1
 else
   AK4396_write(0x01,0x02); // send to address 1
   
  
 AK4396_write(0x02,0x00); // send to address 2
 AK4396_write(0x03,AK4396_left_ch_attenuation); // send to address 3
 AK4396_write(0x04,AK4396_right_ch_attenuation); // send to address 4
}
/******************************************************/
// call this routine to write to the audio reciever
void AK4396_write(unsigned char address, unsigned char data)
{
 unsigned char header = 0;
 
 AK4396_CS_LOW;		  			//CS LOW
 
 // this (CAD0)(CAD1)(1)A4 A3A2A1A0 to write data
 header = (CAD1 << 7) | (CAD0 << 6) | (BIT5) | address;	
 
 AK4396_write_data(header);
 AK4396_write_data(data);
 
 AK4396_CS_HIGH;				// CS HIGH
}
/*****************************************************************/
// call this routine to write data  lsb first
void AK4396_write_data(unsigned char data_out)
{
 unsigned char i;
 
 AK4396_CLK_LOW;		  		// HAVE CLOCK LOW
 
 for (i=0;i<BIT_COUNTER;i++){
  
  if ((data_out & BIT7) == 0) 
	 AK4396_DATA_LOW;		   	// SEND 0 FOR DATA
  else
	 AK4396_DATA_HIGH;		   	// SEND 1 FOR DATA
  
  data_out = data_out << 1;	 	// left shift 1 place

  AK4396_CLK_HIGH;				// CLOCK HIGH
  AK4396_CLK_LOW;		    	// CLOCK LOW
  }
}
/*****************************************************************/
unsigned char AK4396_attenuation_table(unsigned char raw_data_decibels)
{
 unsigned char result = 0;
 
 switch(raw_data_decibels){
  case 0:
  	   result = 255;
	   break;
  case 3:
  	   result = 180;
	   break;
  case 4:
  	   result = 160;
	   break;
  case 6:
  	   result = 127;
	   break;
  case 10:
  	   result = 80;
	   break;
  case 20:
  	   result = 25;
	   break;
  default:	 //off
  	   result = 0;
	   }

  return result;
}

	   
	   
