// M6202A.C

//#include <iom128v.h>
#include <ioCAN128v.h>
#include <macros.h>
#include "common.h"
#include "M62xx.h"


unsigned char ALTERA1, ALTERA2, ALTERA3, ALTERA4, ALTERA5, ALTERA6;
unsigned char ALTERA7, ALTERA8, ALTERA9, ALTERA10, ALTERA11, ALTERA12;
unsigned char ALTERA13, ALTERA14, ALTERA15, ALTERA16, ALTERA17, ALTERA18;

unsigned char rc_byp=0, smpte=0, sd_hd=0, lock60=0;
unsigned char group_sel1 = GROUP1, group_sel2 = GROUP1;
unsigned char uart0_rx[10];
unsigned char *uart0_pntr = &uart0_rx[0];

unsigned char DIP_SWITCH=0, AUDIO_INFORMATION=0;
unsigned char RESET_VECTOR, RESET_VECTOR1;
unsigned char ERROR_CHECK3=1, ERROR_CHECK4=1, ERROR_CHECK5=1, ERROR_CHECK6=1;
unsigned char ERROR1=1, ERROR2=1, ERROR3=1, ERROR4=1, ERROR5=1, ERROR6=1;
unsigned char ERROR_CHECK2_3=1, ERROR_CHECK2_4=1, ERROR_CHECK2_5=1, ERROR_CHECK2_6=1;
unsigned char ERROR2_1=1, ERROR2_2=1, ERROR2_3=1, ERROR2_4=1, ERROR2_5=1, ERROR2_6=1;

unsigned char RESET1=0, RESET2=0, RESET3=0, RESET4=0;
unsigned char RESET2_1=0, RESET2_2=0, RESET2_3=0, RESET2_4=0;

unsigned char release1, release2, release3, release4;
unsigned char switch1, switch2, switch3, switch4;
unsigned char release2_1, release2_2, release2_3, release2_4;
unsigned char switch2_1, switch2_2, switch2_3, switch2_4;
unsigned int switch1_counter, switch2_counter, switch3_counter, switch4_counter;
unsigned int switch2_1_counter, switch2_2_counter, switch2_3_counter, switch2_4_counter;
unsigned int error2_counter, error3_counter, error4_counter;
unsigned int error2_2_counter, error2_3_counter, error2_4_counter;
unsigned char CD=0, AUDIO1=0, AUDIO2=0, AUDIO3=0, AUDIO4=0;

unsigned char previous_group_sel1 = 0xFF, previous_sd_hd;
unsigned char reset_enable = NO, reset_counter;
unsigned char previous_group_sel2 = 0xFF;
unsigned char reset_enable1 = NO, reset_counter1;

unsigned char audio1, audio2;
unsigned char dolby_upper = 0, dolby_lower = 0;
unsigned char os;
unsigned char cat_input1;
unsigned char cat_input2;
unsigned char DD_located = NO;
unsigned char E_located = NO;
unsigned char pod31_mode = 0;
unsigned char auto_swap = NO;
unsigned char dolby_off_110 = NO;
unsigned char compressed_set2 = NO;

unsigned char aes1_led, aes2_led, aes3_led, aes4_led;

//proto's
void ALTERA_RESET(unsigned int delay);//proto power up reset
void ALTERA_write(void);//shift bits into altera
void ALTERA_read(void);//shift 120 bits out store in altera1-18
unsigned char read_data(void);//read byte from altera , used by altera read
unsigned char read_data1(void);//read byte from altera , used by altera read
unsigned char read_data2(void);//read byte from altera , used by altera read
void write_data(unsigned char data_out);

// these are the subroutines pertaining to SDI processing

unsigned char SDI_Carrier_Detect(unsigned char data);
void TRANSLATE_INPUT(unsigned char data);
void DEBOUNCE_INPUT(void);
void TRANSLATE_ERROR2(unsigned char data);
void DEBOUNCE_ERROR2(void);
void TRANSLATE_ERROR3(unsigned char data);
void DEBOUNCE_ERROR3(void);
void TRANSLATE_ERROR4(unsigned char data);
void DEBOUNCE_ERROR4(void);
void PROCESS_CARRIER_DETECT(void);
unsigned char Audio1_Detect(unsigned char data1, unsigned char data2, unsigned char format);
unsigned char Audio2_Detect(unsigned char data3, unsigned char data4, unsigned char format);
void PROCESS_AUDIO1_DETECT(void);
void PROCESS_AUDIO2_DETECT(void);
void PROCESS_AUDIO_INFORMATION(void);

// these are the subroutines pertaining to data manipulation

unsigned char READ_SWITCHES(unsigned char data);
unsigned char OUTPUT_LEDS(unsigned char data, unsigned char mask);
unsigned char COMPARE_AUDIO1_AUDIO2(void);
unsigned char COMPARE_AUDIO3_AUDIO4(void);
unsigned char SAMPLE_COUNT(unsigned char data1, unsigned char data2);
unsigned char SAMPLE_COMPARE(unsigned char condition, unsigned char data1, unsigned char data2);
unsigned char ISOLATE_VECTOR(unsigned char mask, unsigned char data);
unsigned char ISOLATE_DATA(unsigned char input, unsigned char mask, unsigned char yes_or_no);

void NO_LOCK_CHIRP(void);
void METADATA_CHIRP(void);
unsigned char TRANSLATE_RESET_VECTOR(unsigned char error1, unsigned char error2, unsigned char error3, unsigned char error4, unsigned char error5, unsigned char error6);
unsigned char TRANSLATE_RESET_VECTOR1(unsigned char error1, unsigned char error2, unsigned char error3, unsigned char error4, unsigned char error5, unsigned char error6);

void DOLBY_INITIALIZATION(void);

void PROCESS_HD_SD_CONTROL(void);
void READ_GS1560_STATUS(void);
void PROCESS_SDI_LOCK_STATUS(void);
void PROCESS_DIP_SWITCHES(void);
void PROCESS_AUDIO_FORMAT(void);


extern void wait(int time);
extern unsigned char INVERT_DATA(unsigned char data);

/**********************************************************************/
//With respect to the ALTERA
//Altera 0 = SD data in (atmel output) (C,0)
//Altera 1 = SD data out (atmel input) (C,1)
//Altera 2 through 3 = SD res 3 through 4 (C,2 - C,3)
//Altera 4 = SD reset global (C,4)
//Altera 5 = SD sclk (C,5)
//Altera 6 = SD strobe for shift in (C,6)
//Altera 7 = SD strobe for shift out (C,7)
//Altera 8 = SD reserved (B,0)
//Altera 9 = previously SD data in (atmel output) now metadata from CAT552 (B,1)
//Altera 10 = previously SD data out (atmel input) now metadata from CAT552 (B,2)
//Altera 11 = HD/SD bit 0 - previously HD group sel0 (B,3)
//Altera 12 = HD/SD bit 1 - previously HD group sel1 (B,4)
//Altera 13 = HD/SD bit 2 - previously HD group swap (B,5)
//Altera 14 = HD (B,6)
//Altera 15 is sd/hd demux select (B,7)

/*****************************************************************/
// dolby_upper = (RESET_552, OS1, OS0, CAT1   CAT0, MAP1, MAP0, PRG2)
// dolby_lower = (PRG1, PRG0, DLM2, DLM1  DLM0, PLE, PLS, PGP)
// CAT1/0 - indicates which input is routed to the CAT552
// OS1/0 - indicates the output select mode
void DOLBY_INITIALIZATION(void)
{
  dolby_upper = 0xFF;		   //
  dolby_upper &= ~BIT6;		   //OS1
  dolby_upper &= ~BIT5;		   //OS0
  dolby_upper &= ~BIT4;		   //CAT1
  dolby_upper &= ~BIT3;		   //CAT0
    
  dolby_lower = 0xFF;		   //
  
}
/*******END OF DOLBY SUBROUTINES**********************************/
/*************************************************************************/
void ALTERA_RESET(unsigned int delay)
{
 
 PORTG |= altera_reset;	   	 // altera in reset
 
 while (delay != 0){
  WDR();
  delay--;
  }
 
  PORTG &= ~altera_reset;	// altera out of reset
  PORTA |= 0xF8; 			//SET SD RESETS
}
/*****************************************************************/
// call this routine to write to the audio reciever
void ALTERA_write(void)
{
 //STROBE_WRITE_LOW;
 //STROBE_WRITE_HIGH;
 //STROBE_WRITE_LOW;
 unsigned char group_data, reset_data_upper, reset_data_lower;
 unsigned int reset_data;
 
// group_data = group_sel1 | (group_sel2 << 3);
 group_data = audio1 | (audio2 <<3) | (dolby_off_110 << 6);
 
 //RESET_VECTOR1 = 0x1F;
 
 reset_data = RESET_VECTOR1;
 reset_data = reset_data << 5;
 reset_data = reset_data | RESET_VECTOR;
 
 reset_data_lower = reset_data & 0x00FF;
 reset_data_upper = (reset_data >> 8) & 0x00FF;

/* 
 if (!os)
 	dolby_upper &= ~BIT5;
 else
    dolby_upper |= BIT5;
	
 if (!cat_input)
 	dolby_upper &= ~BIT6;
 else
    dolby_upper |= BIT6;
*/	

 dolby_upper &= ~(BIT6 | BIT5 | BIT4 | BIT3);
 dolby_upper = dolby_upper | (pod31_mode << 5);
 
 if (auto_swap){  // if auto swap is selected use 2nd compressed signal else use 1st
 	if (compressed_set2)
	   dolby_upper = dolby_upper | ((cat_input2-0x31) << 3);
	else
	   dolby_upper = dolby_upper | ((cat_input1-0x31) << 3);
	}	
 else
 	dolby_upper = dolby_upper | ((cat_input1-0x31) << 3);
 
 write_data(dolby_upper);
 write_data(dolby_lower);
 write_data(reset_data_upper);
 write_data(reset_data_lower);
 write_data(AUDIO_INFORMATION);
 write_data(group_data);
 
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
/******************************************************************/
void READ_GS1560_STATUS(void)
{
 rc_byp = RC_BYP_mask & PINE;		
 lock60 = lock60_mask & PIND;		
 smpte =  SMPTE_mask & PING;		
 sd_hd =  SD_HD_mask & PIND;		
}
/******************************************************************/
void PROCESS_SDI_LOCK_STATUS(void)
{
 if ((rc_byp != 0) && (lock60 != 0) && (smpte != 0)){
	//PORTA |= LED_Y_mask;	 //the signal is valid yellow is on
	//PORTA &= ~LED_R_mask;	 //red is off
	ERROR_LED_OFF;
	CD = 1;
	SD_LED_ON;
	if (sd_hd != 0){
	 	HD_LED_OFF;
		}
	else{
	 	HD_LED_ON;
		}
	}	 	  	 	   	  	  
 else{
	//PORTA |= LED_R_mask;	 //the signal is not valid red is on
	//PORTA &= ~LED_Y_mask;	 //yellow is off
	ERROR_LED_ON;
	SD_LED_OFF;
	HD_LED_OFF;
	CD = 0;
	}	 
}
/******************************************************************/
void PROCESS_HD_SD_CONTROL(void)
{
 //Is it SD(1) or HD(0) from GS1559    
 if (sd_hd != HD){
	PORTC |= BIT0;					//SET ALTERA15 TO SELECT SD
	PORTG &= ~BIT20_10_mask;		//10 bit mode
	}
 else{
	PORTC &= ~BIT0;					//CLEAR ALTERA15 TO SELECT HD
	PORTG |= BIT20_10_mask;	    	//20 bit mode
	}	
}
/*************************************************************************/
// 		ERROR CHECKING FUNCTIONS
/*************************************************************************/
void ALTERA_IN_NORMAL_OPERATION(void)
{
 PORTG &= ~altera_reset;		  //ALTERA NOT IN CONFIG MODE (ALTERA_RESET = 0)
 }
void ALTERA_IN_RESET(void)
{
 PORTG |= altera_reset;		  	  //ALTERA IN CONFIG MODE (ALTERA_RESET = 1)
}
void CD_DETECTED_ALTERA_IN_NORMAL_OPERATION(void)
{
 PORTB |= 0x40;			  //ALTERA10 SWITCH CONTROLLED (ALTERA10 = 1)
}
void CD_NOT_DETECTED_ALTERA_IN_RESET(void)
{
 PORTB &= ~0x40;		  //ALTERA10 SWITCH CONTROLLED (ALTERA10 = 0)
}
void RESET_VECTOR_init(void)
{
// PORTC = PORTC & RESET_MASK;		// SET RESET VECTORS TO 0
   PORTA = PORTA & RESET_MASK;		// SET RESET VECTORS TO 0   
}
/***************************************************************************/
unsigned char TRANSLATE_RESET_VECTOR(unsigned char error1, unsigned char error2, unsigned char error3, unsigned char error4, unsigned char error5, unsigned char error6)
{
 unsigned char data;
 
 //RESET_VECTOR = 0x0F;			   //assume no errors
 data = 0x0F;
 
 if (error1 == 0)				   //error has occurred if error1=0
 	//RESET_VECTOR &= ~0x01;		   //altera0
	data &= ~BIT0;
 if (error2 == 0)				   //error has occurred if error2=0
 	//RESET_VECTOR &= ~0x02;		   //altera1
	data &= ~BIT1;
 if (error3 == 0)				   //error has occurred if error3=0
 	//RESET_VECTOR &= ~0x04;		   //altera2
	data &= ~BIT2;
 if (error4 == 0)				   //error has occurred if error4=0
 	//RESET_VECTOR &= ~0x08;		   //altera3
	data &= ~BIT3;

 //if ((data & 0x0F) != 0x0F){
 if ((error5 == 0) || (error6 == 0)){
	data &= ~BIT4;
	reset_enable = YES;
	reset_counter = 255;
	}
 else if ((reset_enable == YES) && (reset_counter != 0)){
 	reset_counter--;
	}
 else{
    data |= BIT4;
	reset_enable = NO;
	}
	
 return data;
}
/***************************************************************************/
unsigned char TRANSLATE_RESET_VECTOR1(unsigned char error1, unsigned char error2, unsigned char error3, unsigned char error4, unsigned char error5, unsigned char error6)
{
 unsigned char data;
 
 //RESET_VECTOR = 0x0F;			   //assume no errors
 data = 0x0F;
 
 if (error1 == 0)				   //error has occurred if error1=0
 	//RESET_VECTOR &= ~0x01;		   //altera0
	data &= ~BIT0;
 if (error2 == 0)				   //error has occurred if error2=0
 	//RESET_VECTOR &= ~0x02;		   //altera1
	data &= ~BIT1;
 if (error3 == 0)				   //error has occurred if error3=0
 	//RESET_VECTOR &= ~0x04;		   //altera2
	data &= ~BIT2;
 if (error4 == 0)				   //error has occurred if error4=0
 	//RESET_VECTOR &= ~0x08;		   //altera3
	data &= ~BIT3;

 if ((error5 == 0) || (error6 == 0)){
	data &= ~BIT4;
	reset_enable1 = YES;
	reset_counter1 = 255;
	}
 else if ((reset_enable1 == YES) && (reset_counter1 != 0)){
 	reset_counter1--;
	}
 else{
    data |= BIT4;
	reset_enable1 = NO;
	}
	
 return data;
}
/*********************************************************************/
void CONFIGURE_ALTERA(void)
{
 ALTERA_IN_RESET();
 //CD_NOT_DETECTED_ALTERA_IN_RESET();
 //RESET_VECTOR_init();
 wait(10);
 ALTERA_IN_NORMAL_OPERATION();
}
/********************************************************************/
//	data1 = the current status of the REGISTER to be modified
//  mask = the bits within the register not to be modified
//  returns the modified value of the REGISTER with RESET_VECTOR
//  e.g. PORTD=PROCESS_RESET_VECTOR(PORTD, MASK1);

unsigned char PROCESS_RESET_VECTOR(unsigned char data1, unsigned char mask)
{
 data1 = (data1 & mask) | RESET_VECTOR; 	 		// isolate bits with mask
 
 return data1;
}
/*********************************************************************/
// data = the current status of the REGISTER that contains the ALIGNMENT DATA
// ALIGNMENT_MASK = allows to isolate the data to be compared with ALIGNMENT DATA
// returns the 1 if data is correct, 0 if incorrect
// e.g. ERROR=ALIGNMENT_CHECK(ALTERA1);

unsigned char ALIGNMENT_CHECK(unsigned char data)
{
 unsigned char i = 1;
 
 if ((data & ALIGNMENT_MASK) != ALIGNED_DATA)
 	i = 0; 	 				 // an error has occurred
	
 return i;
}
/*********************************************************************/
// This routine debounces the ALIGNMENT CHECK reception 0xA0. If it
// do not receive the correct data on numerous occasions 
// thus becoming unstable than the altera is considered 
// not to be functioning and must be re_configured.

void PROCESS_ALIGNMENT_CHECK(void)
{
  	 
	if ((RESET2 == 0) && (switch2 == 0))
 		{
		 // Hold altera in RESET with altera10
		 // switch2 = 0, then 0xA0 has not been received in ALTERA6 byte
		 //CONFIGURE_ALTERA();
		 RESET2 = 1;			  	   	 //ALTERA HAS BEEN RESET
		 error2_counter = 0;			 //reset counter
		 }
	else if ((RESET2 == 1) && (switch2 == 0))
		 {
		 // if the altera never aligns re-configure
		 if (error2_counter == ERROR2_DEBOUNCE)
		 	RESET2 = 0;
		 else 
		 	error2_counter++;  //increment counter
		 }
	else if ((RESET2 == 1) && (switch2 == 1))
		 {
	 	 // Do not hold altera in RESET with altera10
		 // if switch2 = 1, then 0xA0 has been received in ALTERA6 byte
		 RESET2 = 0;			 //ALTERA HAS BEEN (RE-)ALIGNED
		 }
}	
/*********************************************************************/
// This routine debounces the ALIGNMENT CHECK reception 0xA0. If it
// do not receive the correct data on numerous occasions 
// thus becoming unstable than the altera is considered 
// not to be functioning and must be re_configured.

void PROCESS_ALIGNMENT_CHECK2(void)
{
  	 
	if ((RESET2_2 == 0) && (switch2_2 == 0))
 		{
		 // Hold altera in RESET with altera10
		 // switch2 = 0, then 0xA0 has not been received in ALTERA6 byte
		 //CONFIGURE_ALTERA();
		 RESET2_2 = 1;			  	   	 //ALTERA HAS BEEN RESET
		 error2_2_counter = 0;			 //reset counter
		 }
	else if ((RESET2_2 == 1) && (switch2_2 == 0))
		 {
		 // if the altera never aligns re-configure
		 if (error2_2_counter == ERROR2_DEBOUNCE)
		 	RESET2_2 = 0;
		 else 
		 	error2_2_counter++;  //increment counter
		 }
	else if ((RESET2_2 == 1) && (switch2_2 == 1))
		 {
	 	 // Do not hold altera in RESET with altera10
		 // if switch2 = 1, then 0xA0 has been received in ALTERA6 byte
		 RESET2_2 = 0;			 //ALTERA HAS BEEN (RE-)ALIGNED
		 }
}	
/*********************************************************************/
// This routine debounces the SAMPLE COUNT COMPARE. If the difference
// remains too great for many reads than send the data to the RESET_VECTOR

void PROCESS_SAMPLE12_COMPARE(void)
{
  	 
	if ((RESET3 == 0) && (switch3 == 0))
 		{
		 // Hold altera in RESET with altera10
		 // switch3 = 0, then sample compare is difference is
		 // too large
		 //CONFIGURE_ALTERA();
		 RESET3 = 1;			  	   	 //ALTERA HAS BEEN RESET
		 error3_counter = 0;			 //reset counter
		 ERROR3 = 0;		  				 //ERROR HAS OCCURRED
		 }
	else if ((RESET3 == 1) && (switch3 == 0))
		 {
		 // if the difference is still too large reset again
		 if (error3_counter == ERROR3_DEBOUNCE)
		 	RESET3 = 0;
		 else 
		 	error3_counter++;  //increment counter
		 }
	else if ((RESET3 == 1) && (switch3 == 1))
		 {
	 	 // Do not hold altera in RESET with altera10
		 // if switch3 = 1, and the difference is within tolerance
		 RESET3 = 0;			//ALTERA is within tolerance
		 ERROR3 = 1;			//ERROR HAS NOT OCCURRED
		 }
}
/*********************************************************************/
// This routine debounces the SAMPLE COUNT COMPARE. If the difference
// remains too great for many reads than send the data to the RESET_VECTOR

void PROCESS_SAMPLE34_COMPARE(void)
{
  	 
	if ((RESET4 == 0) && (switch4 == 0))
 		{
		 // Hold altera in RESET with altera10
		 // switch3 = 0, then sample compare is difference is
		 // too large
		 //CONFIGURE_ALTERA();
		 RESET4 = 1;			  	   	 //ALTERA HAS BEEN RESET
		 error4_counter = 0;			 //reset counter
		 ERROR4 = 0;		  				 // ERROR HAS OCCURRED
		 }
	else if ((RESET4 == 1) && (switch4 == 0))
		 {
		 // if the difference is still too large reset again
		 if (error4_counter == ERROR4_DEBOUNCE)
		 	RESET4 = 0;
		 else 
		 	error4_counter++;  //increment counter
		 }
	else if ((RESET4 == 1) && (switch4 == 1))
		 {
	 	 // Do not hold altera in RESET with altera10
		 // if switch4 = 1, and the difference is within tolerance
		 RESET4 = 0;			 //ALTERA is within tolerance
		 ERROR4 = 1;			 // ERROR HAS NOT OCCURRED
		 }
}		
/*********************************************************************/
// This routine debounces the SAMPLE COUNT COMPARE. If the difference
// remains too great for many reads than send the data to the RESET_VECTOR

void PROCESS_SAMPLE56_COMPARE(void)
{
  	 
	if ((RESET3 == 0) && (switch2_3 == 0))
 		{
		 // Hold altera in RESET with altera10
		 // switch3 = 0, then sample compare is difference is
		 // too large
		 //CONFIGURE_ALTERA();
		 RESET2_3 = 1;			  	   	 //ALTERA HAS BEEN RESET
		 error2_3_counter = 0;			 //reset counter
		 ERROR2_3 = 0;		  				 //ERROR HAS OCCURRED
		 }
	else if ((RESET2_3 == 1) && (switch2_3 == 0))
		 {
		 // if the difference is still too large reset again
		 if (error2_3_counter == ERROR3_DEBOUNCE)
		 	RESET2_3 = 0;
		 else 
		 	error2_3_counter++;  //increment counter
		 }
	else if ((RESET2_3 == 1) && (switch2_3 == 1))
		 {
	 	 // Do not hold altera in RESET with altera10
		 // if switch3 = 1, and the difference is within tolerance
		 RESET2_3 = 0;			//ALTERA is within tolerance
		 ERROR2_3 = 1;			//ERROR HAS NOT OCCURRED
		 }
}
/*********************************************************************/
// This routine debounces the SAMPLE COUNT COMPARE. If the difference
// remains too great for many reads than send the data to the RESET_VECTOR

void PROCESS_SAMPLE78_COMPARE(void)
{
  	 
	if ((RESET2_4 == 0) && (switch2_4 == 0))
 		{
		 // Hold altera in RESET with altera10
		 // switch3 = 0, then sample compare is difference is
		 // too large
		 //CONFIGURE_ALTERA();
		 RESET2_4 = 1;			  	   	 //ALTERA HAS BEEN RESET
		 error2_4_counter = 0;			 //reset counter
		 ERROR2_4 = 0;		  				 // ERROR HAS OCCURRED
		 }
	else if ((RESET2_4 == 1) && (switch2_4 == 0))
		 {
		 // if the difference is still too large reset again
		 if (error2_4_counter == ERROR4_DEBOUNCE)
		 	RESET2_4 = 0;
		 else 
		 	error2_4_counter++;  //increment counter
		 }
	else if ((RESET2_4 == 1) && (switch2_4 == 1))
		 {
	 	 // Do not hold altera in RESET with altera10
		 // if switch4 = 1, and the difference is within tolerance
		 RESET2_4 = 0;			 //ALTERA is within tolerance
		 ERROR2_4 = 1;			 // ERROR HAS NOT OCCURRED
		 }
}		

/*********************************************************************/
// This routine debounces the ALIGNMENT CHECK reception 0xA0. If it
// do not receive the correct data on numerous occasions 
// thus becoming unstable than the altera is considered 
// not to be functioning and must be re_configured.

void PROCESS_GROUP_COMPARE1(void)
{
  	unsigned char temp, temp1;
	
	temp = ((group_sel1 & (BIT2 | BIT1)) >> 1);
	
	if (temp != previous_group_sel1)
	    ERROR5 = 0;			  	   	 //ALTERA HAS BEEN RESET
	else
		ERROR5 = 1;			 		 //ALTERA HAS BEEN (RE-)ALIGNED

	previous_group_sel1 = temp;
			 
}

void PROCESS_GROUP_COMPARE2(void)
{
  	unsigned char temp1;
	
	temp1 = ((group_sel2 & (BIT2 | BIT1)) >> 1);

	if (temp1 != previous_group_sel2)
	    ERROR2_5 = 0;			  	   	 //ALTERA HAS BEEN RESET
		//ERROR5 = 0;
	else
		ERROR2_5 = 1;			 		 //ALTERA HAS BEEN (RE-)ALIGNED
		//ERROR5 = 1;
	
	previous_group_sel2 = temp1;
}	

/*********************************************************************/
// This routine debounces the ALIGNMENT CHECK reception 0xA0. If it
// do not receive the correct data on numerous occasions 
// thus becoming unstable than the altera is considered 
// not to be functioning and must be re_configured.

void PROCESS_HD_SD_COMPARE(void)
{
  	unsigned char temp;
	
	if (sd_hd != previous_sd_hd){
	    ERROR6 = 0;			  	   	 //ALTERA HAS BEEN RESET
		ERROR2_6 = 0;
		}
	else{
		ERROR6 = 1;			 		 //ALTERA HAS BEEN (RE-)ALIGNED
		ERROR2_6 = 1;
		}
		
		 
	previous_sd_hd = sd_hd;
}	

/*********************************************************************/
// This information is to turn on the Audio1 led.
// In one group demux mode - data1 = AES1 CHA, data2 = AES1 CHB.
// In two group demux mode - data1 = AES1, data2 = AES2.
// Audio1_MASK and Audio2_MASK are used to isolate the bits containing
// the audio lock information.
// if format is SD compare ALTERA1, ALTERA1.
// if format is HD check PORTB,6 ALTERA14
// e.g. AUDIO1 = Audio1_Detect(ALTERA1, ALTERA2, hd_sd);

unsigned char Audio1_Detect(unsigned char data1, unsigned char data2, unsigned char format)
{
 unsigned char i;
 	 
 if (format == SD){
 	if ((((data1 & Audio1_MASK) != 0) || ((data2 & Audio2_MASK) != 0)) && (CD != 0))
 	   i = 1;		   	  // a valid AES signal is available
 	else
       i = 0; 	 	   	  // audio1 is not present or invalid
	}
 
 else if (format == HD){
 	if (((HD_AUDIO_LOCK_PIN1) != NO) && (CD != 0))
	   i = 1;		   // a valid AES signal is available
	else
	   i = 0;		   // audio is not present or invalid
	}
	

 return i;
}  
/*********************************************************************/
// This routine is used to turn on the Audio1 led.  If the AUDIO1 is a
// non-zero byte than the audio is locked, otherwise the audio is not
// locked.

void PROCESS_AUDIO1_DETECT(void)
{
  	 // Turn on AUDIO1 led 
	if (AUDIO1 !=0){
 		 //AES1_LED_ON;	   		   //turn on AUDIO1 led
		 //RESET_VECTOR |= 0x01; 	   // no reset necessary
		 }		 
	else {
		 //AES1_LED_OFF;    		   //turn on AUDIO1 led
		 //RESET_VECTOR &= ~0x01;	   // reset is necessary
		 }
}
/*********************************************************************/
// This information is to turn on the Audio2 led.
// In one group demux mode - data1 = AES2 CHA, data2 = AES2 CHB.
// In two group demux mode - data1 = AES3, data2 = AES4.
// Audio3_MASK and Audio4_MASK are used to isolate the bits containing
// the audio lock information.
// if format is SD compare ALTERA1, ALTERA1.
// if format is HD check PORTB,6 ALTERA14
// e.g. AUDIO2 = Audio2_Detect(ALTERA3, ALTERA4, hd_sd);

unsigned char Audio2_Detect(unsigned char data3, unsigned char data4, unsigned char format)
{
 unsigned char i;
 	 
 if (format == SD){
 	if ((((data3 & Audio3_MASK) != 0) || ((data4 & Audio4_MASK) != 0)) && (CD != 0))
 	   i = 1;		   	  // a valid AES signal is available
    else
       i = 0; 	 	   	  // audio1 is not present or invalid
	}
 
 else if (format == HD){
 	if (((HD_AUDIO_LOCK_PIN1) != NO) && (CD != 0))
	   i = 1;		   // a valid AES signal is available
	else
	   i = 0;		   // audio is not present or invalid
	}

 return i;
}  	
/*********************************************************************/
// This routine is used to turn on the Audio2 led.  If the AUDIO2 is a
// non-zero byte than the audio is locked, otherwise the audio is not
// locked.

void PROCESS_AUDIO2_DETECT(void)
{
  	 // Turn on AUDIO2 led 
	if (AUDIO2 !=0){ 
 		 //AES2_LED_ON;	   		   //turn on AUDIO2 led
		 //RESET_VECTOR |= 0x02; 	   // reset is not necessary
		 }
	else {
		 //AES2_LED_OFF;    		   //turn on AUDIO2 led
		 //RESET_VECTOR &= ~0x02;	   // reset is necessary
		 }
}	
/*********************************************************************/
// This information is to turn on the Audio3 led.
// In one group demux mode - data1 = AES1 CHA, data2 = AES1 CHB.
// In two group demux mode - data1 = AES1, data2 = AES2.
// Audio1_MASK and Audio2_MASK are used to isolate the bits containing
// the audio lock information.
// if format is SD compare ALTERA1, ALTERA1.
// if format is HD check PORTB,6 ALTERA14
// e.g. AUDIO1 = Audio1_Detect(ALTERA1, ALTERA2, hd_sd);

unsigned char Audio3_Detect(unsigned char data1, unsigned char data2, unsigned char format)
{
 unsigned char i;
 	 
 if (format == SD){
 	if ((((data1 & Audio1_MASK) != 0) || ((data2 & Audio2_MASK) != 0)) && (CD != 0))
 	   i = 1;		   	  // a valid AES signal is available
 	else
       i = 0; 	 	   	  // audio1 is not present or invalid
	}
 
 else if (format == HD){
 	if (((HD_AUDIO_LOCK_PIN2) != NO) && (CD != 0))
	   i = 1;		   // a valid AES signal is available
	else
	   i = 0;		   // audio is not present or invalid
	}
	

 return i;
}  
/*********************************************************************/
// This routine is used to turn on the Audio3 led.  If the AUDIO3 is a
// non-zero byte than the audio is locked, otherwise the audio is not
// locked.

void PROCESS_AUDIO3_DETECT(void)
{
  	 // Turn on AUDIO1 led 
	if (AUDIO3 !=0){
 		 //AES1_LED_ON;	   		   //turn on AUDIO1 led
		 //RESET_VECTOR |= 0x01; 	   // no reset necessary
		 }		 
	else {
		 //AES1_LED_OFF;    		   //turn on AUDIO1 led
		 //RESET_VECTOR &= ~0x01;	   // reset is necessary
		 }
}
/*********************************************************************/
// This information is to turn on the Audio4 led.
// In one group demux mode - data1 = AES2 CHA, data2 = AES2 CHB.
// In two group demux mode - data1 = AES3, data2 = AES4.
// Audio3_MASK and Audio4_MASK are used to isolate the bits containing
// the audio lock information.
// if format is SD compare ALTERA1, ALTERA1.
// if format is HD check PORTB,6 ALTERA14
// e.g. AUDIO2 = Audio2_Detect(ALTERA3, ALTERA4, hd_sd);

unsigned char Audio4_Detect(unsigned char data3, unsigned char data4, unsigned char format)
{
 unsigned char i;
 	 
 if (format == SD){
 	if ((((data3 & Audio3_MASK) != 0) || ((data4 & Audio4_MASK) != 0)) && (CD != 0))
 	   i = 1;		   	  // a valid AES signal is available
    else
       i = 0; 	 	   	  // audio1 is not present or invalid
	}
 
 else if (format == HD){
 	if (((HD_AUDIO_LOCK_PIN2) != NO) && (CD != 0))
	   i = 1;		   // a valid AES signal is available
	else
	   i = 0;		   // audio is not present or invalid
	}

 return i;
}  	
/*********************************************************************/
// This routine is used to turn on the Audio2 led.  If the AUDIO2 is a
// non-zero byte than the audio is locked, otherwise the audio is not
// locked.

void PROCESS_AUDIO4_DETECT(void)
{
  	 // Turn on AUDIO2 led 
	if (AUDIO4 !=0){ 
 		 //AES2_LED_ON;	   		   //turn on AUDIO2 led
		 //RESET_VECTOR |= 0x02; 	   // reset is not necessary
		 }
	else {
		 //AES2_LED_OFF;    		   //turn on AUDIO2 led
		 //RESET_VECTOR &= ~0x02;	   // reset is necessary
		 }
}	

/*********************************************************************/
// This routine is used to compare the sample count of CHA and CHB from
// AES1.  If the difference between CHA and CHB are greater than the
// COUNT_DIFFERENCE_MAX than send the information to the RESET_VECTOR.

unsigned char COMPARE_AUDIO1_AUDIO2(void)
{
 unsigned char i, result;
 unsigned char sample_count1, sample_count2;
 
 sample_count1 = SAMPLE_COUNT(AUDIO1, ALTERA1);	//get the sample count for audio1
 sample_count2 = SAMPLE_COUNT(AUDIO1, ALTERA2); //get the sample count for audio2
 
 // if the result is 0xFF than no audio detected, else the result is the difference
 result = SAMPLE_COMPARE(CD, sample_count1, sample_count2);
 if (result > COUNT_DIFFERENCE_MAX)
 	i = 0;	  // if the result is greater than DIFFERENCE_MAX than error
 else
 	i = 1;	  // NO ERROR
	
 return i;
}
/*********************************************************************/
// This routine is used to compare the sample count of CHA and CHB from
// AES2.  If the difference between CHA and CHB are greater than the
// COUNT_DIFFERENCE_MAX than send the information to the RESET_VECTOR.

unsigned char COMPARE_AUDIO3_AUDIO4(void)
{
 unsigned char i, result;
 unsigned char sample_count3, sample_count4;
 
 sample_count3 = SAMPLE_COUNT(AUDIO2, ALTERA3);	//get the sample count for audio3
 sample_count4 = SAMPLE_COUNT(AUDIO2, ALTERA4); //get the sample count for audio4
 
 // if the result is 0xFF than no audio detected, else the result is the difference
 result = SAMPLE_COMPARE(CD, sample_count3, sample_count4);
 if (result > COUNT_DIFFERENCE_MAX)
 	i = 0;	  // if the result is greater than DIFFERENCE_MAX than error
 else
 	i = 1;	  // NO ERROR
	
 return i;
}
/*********************************************************************/
// This routine is used to compare the sample count of CHA and CHB from
// AES1.  If the difference between CHA and CHB are greater than the
// COUNT_DIFFERENCE_MAX than send the information to the RESET_VECTOR.

unsigned char COMPARE_AUDIO5_AUDIO6(void)
{
 unsigned char i, result;
 unsigned char sample_count1, sample_count2;
 
 sample_count1 = SAMPLE_COUNT(AUDIO3, ALTERA7);	//get the sample count for audio1
 sample_count2 = SAMPLE_COUNT(AUDIO3, ALTERA8); //get the sample count for audio2
 
 // if the result is 0xFF than no audio detected, else the result is the difference
 result = SAMPLE_COMPARE(CD, sample_count1, sample_count2);
 if (result > COUNT_DIFFERENCE_MAX)
 	i = 0;	  // if the result is greater than DIFFERENCE_MAX than error
 else
 	i = 1;	  // NO ERROR
	
 return i;
}
/*********************************************************************/
// This routine is used to compare the sample count of CHA and CHB from
// AES2.  If the difference between CHA and CHB are greater than the
// COUNT_DIFFERENCE_MAX than send the information to the RESET_VECTOR.

unsigned char COMPARE_AUDIO7_AUDIO8(void)
{
 unsigned char i, result;
 unsigned char sample_count3, sample_count4;
 
 sample_count3 = SAMPLE_COUNT(AUDIO4, ALTERA9);	//get the sample count for audio3
 sample_count4 = SAMPLE_COUNT(AUDIO4, ALTERA10); //get the sample count for audio4
 
 // if the result is 0xFF than no audio detected, else the result is the difference
 result = SAMPLE_COMPARE(CD, sample_count3, sample_count4);
 if (result > COUNT_DIFFERENCE_MAX)
 	i = 0;	  // if the result is greater than DIFFERENCE_MAX than error
 else
 	i = 1;	  // NO ERROR
	
 return i;
}
/**************************************************************/
// This routine prepares the information about the audio for
// the altera via the RESET_VECTOR. If the bit is a 1 that permits a reset.
 
void PROCESS_AUDIO_INFORMATION(void)
{
 //AUDIO_INFORMATION = 0;				//assume audio is available
 AUDIO_INFORMATION = 255;				//assume audio is available
 
 //BNC
 // if in dolby mode and DD or E is located open all outputs
 if ((pod31_mode > 0) && ((DD_located) || (E_located))){	 				// if in dolby modes do not shut off AES TX
 	AUDIO_INFORMATION = 0xFF;
 	}
 else{
 	if (AUDIO2 == NO_LOCK) 
 	   AUDIO_INFORMATION &= ~BIT7;		//no audio available in AES2, turn audio off
    if (AUDIO1 == NO_LOCK)
 	   AUDIO_INFORMATION &= ~BIT6;		//no audio available in AES1, turn audio off
 	if (AUDIO4 == NO_LOCK) 
 	   AUDIO_INFORMATION &= ~BIT5;		//no audio available in AES4, turn audio off
 	if (AUDIO3 == NO_LOCK)
 	   AUDIO_INFORMATION &= ~BIT4;		//no audio available in AES3, turn audio off
 	}
	
 //PHOENIX
 // if in dolby mode and 110 is in dolby mode and DD or E is located open all outputs
 if ((dolby_off_110 == NO) && ((DD_located) || (E_located)) && (pod31_mode > 0))  
    AUDIO_INFORMATION |= (BIT3 | BIT2 | BIT1 | BIT0);
	   
 else{
 	if (AUDIO2 == NO_LOCK) 
 	   AUDIO_INFORMATION &= ~BIT3;		//no audio available in AES2, turn audio off
 	if (AUDIO1 == NO_LOCK)
 	   AUDIO_INFORMATION &= ~BIT2;		//no audio available in AES1, turn audio off
 	if (AUDIO4 == NO_LOCK) 
 	   AUDIO_INFORMATION &= ~BIT1;		//no audio available in AES4, turn audio off
 	if (AUDIO3 == NO_LOCK)
 	   AUDIO_INFORMATION &= ~BIT0;		//no audio available in AES3, turn audio off
	}
}	
/*********************************************************************/
// This routine isolates the data thats has the number of samples counted
// data1 = audio lock information.
// data2 = register that contains the audio samples information
// COUNT_MASK = isolates the information with the audio samples
// Only count the samples if audio is locked otherwise it is 0.
// e.g. sample_count1 = SAMPLE_COUNT(AUDIO1, ALTERA1);

unsigned char SAMPLE_COUNT(unsigned char data1, unsigned char data2)
{
 unsigned char i = 0;
 
 if (data1 != 0){ 				// ONLY CHECK IF AUDIO IS DETECTED
 	i = data2 & COUNT_MASK;		// FIND THE SAMPLE COUNT - BIT 7 IS THE AUDIO DETECT
	}
	
 return i;
} 
/*********************************************************************/
// This routine compares the sample counts of audio1(CHA) and audio2(CHB).
// If the condition register is not 0, than calculate the difference between
// audio1 and audio2.  If condition = 1, than do calculation, otherwise the
// result is 0.
// e.g. result = SAMPLE_COMPARE(CD, sample_count1, sample_count2);
 
unsigned char SAMPLE_COMPARE(unsigned char condition, unsigned char data1, unsigned char data2)
{
 signed char i;
 
 i = data1 - data2;			// compare the two numbers

 if (condition != 0){
 	if (i < 0)	
	 i = data2 - data1;
	 }
 else if (condition == 0)
 	 i = 0;			//data in not applicable
 else
 	 i = 0xFF;
	 				
 return i;
}  
/**************************************************************/
void TRANSLATE_INPUT(unsigned char data)
{
	 if ((data) == 0){
	 	if (release1 == 0 && switch1 == 0)
		   switch1 = 1;	   // CD is not present
		}
	 	else{
		if (switch1 == 1)	// CD is present
		   release1 = 1;
		}
}
/**************************************************************/
void DEBOUNCE_INPUT(void)
{
 if (release1 == 1){
 	if (switch1_counter < SWITCH1_DEBOUNCE)
	   ++switch1_counter;
	else{
		switch1_counter = 0;
		release1 = 0;
		switch1 = 0;
		}
	}
}
/**************************************************************/
void TRANSLATE_ERROR2(unsigned char data)
{
	 data = INVERT_DATA(data);  // invert data to debounce it errors
	 data = ERROR2_MASK & data; // isolate error2,1
	 
	 if ((data) == 0){
	 	//if (release2 == 0 && switch2 == 0)
		   switch2 = 1;	   // ERROR is not present
		   switch2_counter = 0; // reset counter
		   release2 = 0;   // reset error status
		}
	 	else{
		if (switch2 == 1)	// ERROR is present
		   release2 = 1;
		}
}
/**************************************************************/
void DEBOUNCE_ERROR2(void)
{
 if (release2 == 1){
 	if (switch2_counter < SWITCH1_DEBOUNCE)
	   ++switch2_counter;
	else{
		switch2_counter = 0;
		release2 = 0;
		switch2 = 0;
		}
	}
}
/**************************************************************/
void TRANSLATE_ERROR3(unsigned char data)
{
     data = INVERT_DATA(data);  // invert data to debounce it errors
	 data = ERROR3_MASK & data; // isolate error3,1
	 
	 if ((data) == 0){
	 	//if (release3 == 0 && switch3 == 0)
		   switch3 = 1;	   // ERROR is not present
		   switch3_counter = 0; // reset counter
		   release3 = 0;   // reset error status
		}
	 	else{
		if (switch3 == 1)	// ERROR is present
		   release3 = 1;
		}
}
/**************************************************************/
void DEBOUNCE_ERROR3(void)
{
 if (release3 == 1){
 	if (switch3_counter < SWITCH1_DEBOUNCE)
	   ++switch3_counter;
	else{
		switch3_counter = 0;
		release3 = 0;
		switch3 = 0;
		}
	}
}
/**************************************************************/
void TRANSLATE_ERROR4(unsigned char data)
{
     data = INVERT_DATA(data);  // invert data to debounce it errors
	 data = ERROR4_MASK & data; // isolate error3,1
	 
	 if ((data) == 0){
	 	//if (release3 == 0 && switch3 == 0)
		   switch4 = 1;	   // ERROR is not present
		   switch4_counter = 0; // reset counter
		   release4 = 0;   // reset error status
		}
	 	else{
		if (switch4 == 1)	// ERROR is present
		   release4 = 1;
		}
}
/**************************************************************/
void DEBOUNCE_ERROR4(void)
{
 if (release4 == 1){
 	if (switch4_counter < SWITCH1_DEBOUNCE)
	   ++switch4_counter;
	else{
		switch4_counter = 0;
		release4 = 0;
		switch4 = 0;
		}
	}
}
/**************************************************************/
void TRANSLATE_ERROR2_2(unsigned char data)
{
	 data = INVERT_DATA(data);  // invert data to debounce it errors
	 data = ERROR2_MASK & data; // isolate error2,1
	 
	 if ((data) == 0){
	 	//if (release2 == 0 && switch2 == 0)
		   switch2_2 = 1;	   // ERROR is not present
		   switch2_2_counter = 0; // reset counter
		   release2_2 = 0;   // reset error status
		}
	 	else{
		if (switch2_2 == 1)	// ERROR is present
		   release2_2 = 1;
		}
}
/**************************************************************/
void DEBOUNCE_ERROR2_2(void)
{
 if (release2_2 == 1){
 	if (switch2_2_counter < SWITCH1_DEBOUNCE)
	   ++switch2_2_counter;
	else{
		switch2_2_counter = 0;
		release2_2 = 0;
		switch2_2 = 0;
		}
	}
}
/**************************************************************/
void TRANSLATE_ERROR2_3(unsigned char data)
{
     data = INVERT_DATA(data);  // invert data to debounce it errors
	 data = ERROR3_MASK & data; // isolate error3,1
	 
	 if ((data) == 0){
	 	//if (release3 == 0 && switch3 == 0)
		   switch2_3 = 1;	   // ERROR is not present
		   switch2_3_counter = 0; // reset counter
		   release2_3 = 0;   // reset error status
		}
	 	else{
		if (switch2_3 == 1)	// ERROR is present
		   release2_3 = 1;
		}
}
/**************************************************************/
void DEBOUNCE_ERROR2_3(void)
{
 if (release2_3 == 1){
 	if (switch2_3_counter < SWITCH1_DEBOUNCE)
	   ++switch2_3_counter;
	else{
		switch2_3_counter = 0;
		release2_3 = 0;
		switch2_3 = 0;
		}
	}
}
/**************************************************************/
void TRANSLATE_ERROR2_4(unsigned char data)
{
     data = INVERT_DATA(data);  // invert data to debounce it errors
	 data = ERROR4_MASK & data; // isolate error3,1
	 
	 if ((data) == 0){
	 	//if (release3 == 0 && switch3 == 0)
		   switch2_4 = 1;	   // ERROR is not present
		   switch2_4_counter = 0; // reset counter
		   release2_4 = 0;   // reset error status
		}
	 	else{
		if (switch2_4 == 1)	// ERROR is present
		   release2_4 = 1;
		}
}
/**************************************************************/
void DEBOUNCE_ERROR2_4(void)
{
 if (release2_4 == 1){
 	if (switch2_4_counter < SWITCH1_DEBOUNCE)
	   ++switch2_4_counter;
	else{
		switch2_4_counter = 0;
		release2_4 = 0;
		switch2_4 = 0;
		}
	}
}

/*************************************************************************/
//          READ DIP SWITCHES
/*************************************************************************/
void PROCESS_DIP_SWITCHES(void)
{
	unsigned char data;
	   
	group_sel1 = 0;
	group_sel2 = 0;
	audio1 = 0;
	audio2 = 0;
	pod31_mode = 0;
	auto_swap = NO;
	os = 0;
	//cat_input = 0;
	dolby_off_110 = NO;
	
	//ALTERA13 = INVERT_DATA(ALTERA13); 
	// SWITCH IS INSTALLED OPPOSITE TO POD31
	
	// mode selector for POD31
	data = (ALTERA13 & BIT1);
	if (data != 0)
	   pod31_mode += 2;
	
	data = (ALTERA13 & BIT0);
	if (data != 0)
	   pod31_mode += 1;
			
	// auto swap enable, looks for compressed audio in any channel other input 1
	data = (ALTERA13 & BIT3);
	if (data != 0)
	   auto_swap = YES;
	
	// balanced output with discrete dolby outputs otherwise, raw demuxed outputs
	data = (ALTERA13 & BIT2);
	if (data != 0)
	   dolby_off_110 = YES;
	      
	// demux 2nd group selector
	if ((ALTERA13 & BIT5) != 0)
	   audio2 += 4;
	if ((ALTERA13 & BIT4) != 0)
	   audio2 += 2;
	
	group_sel2 = audio2 >> 1;
	    
	// demux 1st group selector
	if ((ALTERA13 & BIT7) != 0)
	   audio1 += 4;
	if ((ALTERA13 & BIT6) != 0)
	   audio1 += 2;
	
	group_sel1 = audio1 >> 1;

	
//	group_sel1 = GROUP1;
//	audio1 = group_sel1 * 2;
//	group_sel2 = GROUP2;
//	audio2 = group_sel2 * 2;
	
	
}	
/*************************************************************************/
//          READ DIP SWITCHES
/*************************************************************************/
void PROCESS_AUDIO_FORMAT(void)
{
	unsigned char data, data1;
	unsigned char compressed_set = NO;
	
	aes1_led = PCM;
	aes2_led = PCM;
	aes3_led = PCM;
	aes4_led = PCM;
	
	compressed_set = NO;
	compressed_set2 = NO;
	
	data = (ALTERA14 & (BIT5));  // if bit is set compressed audio is received
	if (data != 0){
	   aes1_led = COMPRESSED;
	   compressed_set = YES;
	   cat_input1 = NO1;
	   data1 = (ALTERA14 & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0));
	   if (data1 == PC_DOLBY_AC3)  // looking for Dolby AC-3 Pc header SMPTE 337/8
	   	  aes1_led = DOLBY_AC3;
	   else if (data1 == PC_DOLBY_E) // looking for Dolby E Pc header SMPTE 337/8
	   	  aes1_led = DOLBY_E;
	   }
	 
	data = (ALTERA15 & (BIT7));	 // if bit is set compressed audio is received
	if (data != 0){
	   aes2_led = COMPRESSED;
	   //if aes1 is not compressed, then allow for aes2 to broken into discrete channels
	   if (!(compressed_set)){	  
	   	  cat_input1 = NO2;		  
		  compressed_set = YES;
		  }
	   else{
	   	  cat_input2 = NO2;	   //if NO1 is dolby then option 2 is NO2
		  compressed_set2 = YES;
		  }
		  
	   data1 = (ALTERA15 & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0));
	   if (data1 == PC_DOLBY_AC3)  // looking for Dolby AC-3 Pc header SMPTE 337/8
	   	  aes2_led = DOLBY_AC3;
	   else if (data1 == PC_DOLBY_E)  // looking for Dolby E Pc header SMPTE 337/8
	   	  aes2_led = DOLBY_E;
	   }  
	   
	data = (ALTERA16 & (BIT7));
	if (data != 0){
	   aes3_led = COMPRESSED;
	   //if aes1 is not compressed, then allow for aes3 to broken into discrete channels
	   if (!(compressed_set)){
	   	  cat_input1 = NO3;
		  compressed_set = YES;
		  }
	   data1 = (ALTERA16 & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0));
	   if (data1 == PC_DOLBY_AC3)  // looking for Dolby AC-3 Pc header SMPTE 337/8
	   	  aes3_led = DOLBY_AC3;
	   else if (data1 == PC_DOLBY_E)  // looking for Dolby E Pc header SMPTE 337/8
	   	  aes3_led = DOLBY_E;
	   }
	
	data = (ALTERA17 & (BIT7));
	if (data != 0){
	   aes4_led = COMPRESSED;
	   //if aes1 is not compressed, then allow for aes4 to broken into discrete channels
	   if (!(compressed_set)){
	   	  cat_input1 = NO4;
		  compressed_set = YES;
		  }
	   else{
	   	  cat_input2 = NO4;	   //if NO3 is dolby then option 2 is NO4
		  compressed_set2 = YES;
		  }
		
	   data1 = (ALTERA17 & (BIT4 | BIT3 | BIT2 | BIT1 | BIT0));
	   if (data1 == PC_DOLBY_AC3)  // looking for Dolby AC-3 Pc header SMPTE 337/8
	   	  aes4_led = DOLBY_AC3;
	   else if (data1 == PC_DOLBY_E)  // looking for Dolby E Pc header SMPTE 337/8
	   	  aes4_led = DOLBY_E;
	   }
}	
