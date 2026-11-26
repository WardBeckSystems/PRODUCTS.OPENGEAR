// D6201A.C

//#include <iom128v.h>
#include <ioCAN128v.h>
#include <macros.h>
#include "D6201A.h"
#include "common.h"

// CONSTANTS

#define BIT_COUNTER  	8
//#define LOCK_COUNTER 	200
#define LOCK_COUNTER 	25

#define MODE1				 1  // OUT1 = IN1, OUT2 = IN1
#define MODE2				 2	// OUT1 = IN2, OUT2 = IN2
#define MODE3				 3	// OUT1 = IN1, OUT2 = IN2
#define MODE4				 4	// OUT1 = REF1, OUT2 = REF1
#define MODE5				 5	// OUT1 = REF2, OUT2 = REF2
#define MODE6				 6	// INVALID ERROR


unsigned char ALTERA1, ALTERA2, ALTERA3, ALTERA4, ALTERA5, ALTERA6;
unsigned char ALTERA7, ALTERA8, ALTERA9, ALTERA10, ALTERA11, ALTERA12;
unsigned char ALTERA13, ALTERA14, ALTERA15, ALTERA16, ALTERA17, ALTERA18;

void PROCESS_MODES(void);

// PUSHBUTTON SUBROUTINES

void PROCESS_EQ_PUSHBUTTONS(void);
void TRANSLATE_EQ_PUSHBUTTONS(void);
unsigned char READ_SWITCHES(void);
void TRANSLATE_SWITCHES(unsigned char data);
void DEBOUNCE_PUSHBUTTONS(void);


//extern unsigned char mode;
extern unsigned char pb_release, pb_counter;
extern unsigned char pushbuttons, pb, eq_refresh;
extern unsigned char eq1_active, eq2_active;
extern unsigned char eq_pushbuttons;
extern unsigned char select1, select2;

extern void CS8416_write1(unsigned char address, unsigned char data);  //this routine writes data to the audio receiver
extern void CS8416_write2(unsigned char address, unsigned char data);  //this routine writes data to the audio receiver


void ALTERA_RESET(unsigned int delay);//proto power up reset
void ALTERA_write(void);//shift bits into altera
void ALTERA_read(void);//shift 120 bits out store in altera1-18
unsigned char read_data(void);//read byte from altera , used by altera read
unsigned char read_data1(void);//read byte from altera , used by altera read
unsigned char read_data2(void);//read byte from altera , used by altera read
void write_data(unsigned char data_out);

/********************************************************/
void PROCESS_MODES(void)
{
   if (select1 == OUTPUT1){
   	  if (eq1_active == NO)
	  	 CS8416_write1(0x04,0x80); // GPO = IN1, OUT1 = IN1
	  else if (eq1_active == YES)
	  	 CS8416_write1(0x04,0x89); // GPO = IN1_EQ, OUT1 = IN1_EQ
	  }
   if (select1 == OUTPUT2){
	  if (eq2_active == NO)
	  	 CS8416_write2(0x04,0x80); // GPO = IN2, OUT1 = IN2
	  else if (eq2_active == YES)
	  	 CS8416_write2(0x04,0x89); // GPO = IN2_EQ, OUT1 = IN2_EQ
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
/*************************************************************************/
void ALTERA_RESET(unsigned int delay)
{
 
 PORTC |= altera_reset;	   	 // altera in reset
 
 while (delay != 0){
  WDR();
  delay--;
  }
 
  PORTC &= ~altera_reset;	// altera out of reset
}
/*****************************************************************/
// call this routine to write to the audio reciever
void ALTERA_write(void)
{
 unsigned char data_upper, data_lower;
 
 data_lower = select1 | (select2 << 1);
 
 
 write_data(data_upper);
 write_data(data_lower);
 
 STROBE_WRITE_LOW;
 STROBE_WRITE_HIGH;
 STROBE_WRITE_LOW;
}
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
/******************************************************************/
 // call this routine to reads the ALTERA data
 // 18 BYTES of data
 // ALTERA 1-6 are for the first group of audio
 
 // ALTERA 1-4 are audio sample counts
 // ALTERA 5 
 // ALTERA 6 is alignment check
 
 // ALTERA 7-12 are for the second group of audio
 
 // ALTERA 7-10 are audio sample counts
 // ALTERA 11 
 // ALTERA 12 is alignment check
 
 // ALTERA 13-18 aux
 
 // ALTERA 13 is the DIP SWITCH settings
 // ALTERA 14-16 
 // ALTERA 17 
 // ALTERA 18 is alignment check
 
 
void ALTERA_read(void)
{
 STROBE_READ_LOW;
 STROBE_READ_HIGH;
 STROBE_READ_LOW;
 
 ALTERA1 = read_data();
 ALTERA2 = read_data();
 ALTERA3 = read_data();
 ALTERA4 = read_data();
 ALTERA5 = read_data();
 ALTERA6 = read_data();
 
 STROBE_READ_LOW;
 STROBE_READ_HIGH;
 STROBE_READ_LOW;
 
 ALTERA7 = read_data1();
 ALTERA8 = read_data1();
 ALTERA9 = read_data1();
 ALTERA10 = read_data1();
 ALTERA11 = read_data1();
 ALTERA12 = read_data1();
 
 STROBE_READ_LOW;
 STROBE_READ_HIGH;
 STROBE_READ_LOW;
 
 ALTERA13 = read_data2();
 ALTERA14 = read_data2();
 ALTERA15 = read_data2();
 ALTERA16 = read_data2();
 ALTERA17 = read_data2();
 ALTERA18 = read_data2();
 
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

/******** THIS IS THE END OF THE ALTERA SUBROUTINES ***************/
