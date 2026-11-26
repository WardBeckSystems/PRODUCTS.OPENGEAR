//ICC-AVR V7 
// Target : AT90CAN128 VIA ATMEGA128 WIZARD
// Crystal: 8.0000Mhz
// PRODUCT: OPEN GEAR (D6201A) ISSUE 2
// DATE: NOVEMBER 8, 2006
// VERSION: PROTOTYPE

//#include <iom128v.h>
#include <ioCAN128v.h>
#include <macros.h>
#include <eeprom.h>		//The EEPROM read and write functions
#include "common.h"
#include "D6201A.h"
#include "OpenGear.h"
#include "ADC.h"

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


// DECLARATIONS

unsigned char Astatus, lock_status = 0;
unsigned int lock_counter = 0;
//unsigned char mode = MODE3;
unsigned char eq1_active = NO, eq2_active = NO;
unsigned char eq_pushbuttons = 0;
unsigned char aes1_lock = NO, aes2_lock = NO;

unsigned char paes1_lock = NO, paes2_lock = NO;
unsigned char peq1_active = NO, peq2_active = NO;

unsigned char pb_release, pb_counter;
unsigned char pushbuttons, pb=NO, eq_refresh = NO;

unsigned char select1 = OUTPUT1, select2 = OUTPUT2;
unsigned char pselect1 = OUTPUT1, pselect2 = OUTPUT2;
unsigned char output_switch1 = OUTPUT1, output_switch2 = OUTPUT2;

unsigned char slot_address = 0, pslot_address = 0;

unsigned char mod_address = 0;

unsigned char reboot_device = NO;

int raw_voltage = 0;
int raw_temperature = 0;
int raw_ad_voltage = 0;
int raw_offset = 0;
char temperature[] = {0xFF, 0xFF, 0xFF, 0xFF};
char current[] = {0xFF, 0xFF, 0xFF, 0xFF};
char voltage[] = {0xFF, 0xFF, 0xFF, 0xFF, 0xFF};
char fan_voltage[] = {0xFF, 0xFF, 0xFF, 0xFF, 0xFF};

// PROTOTYPES

void port_init(void);
void watchdog_init(void);
void initialization(void);
void wait(int time);
unsigned char INVERT_DATA(unsigned char data);
void REFRESH_LEDS(void);
void DATA_INITIALIZATION(void);
void PARAMETER_UPDATE(void);


/* CS8416 function declarations */

void CS8416_write_ALL(unsigned char address, unsigned char data);  //this routine writes data to the audio receiver
void CS8416_write1(unsigned char address, unsigned char data);  //this routine writes data to the audio receiver
void CS8416_write2(unsigned char address, unsigned char data);  //this routine writes data to the audio receiver
void CS8416_write3(unsigned char address, unsigned char data);  //this routine writes data to the audio receiver
void CS8416_write4(unsigned char address, unsigned char data);  //this routine writes data to the audio receiver
void CS8416_write5(unsigned char address, unsigned char data);  //this routine writes data to the audio receiver
unsigned char CS8416_read1(unsigned char address); // this routine reads data from the audio receiver
unsigned char CS8416_read2(unsigned char address); // this routine reads data from the audio receiver
unsigned char CS8416_read3(unsigned char address); // this routine reads data from the audio receiver
unsigned char CS8416_read4(unsigned char address); // this routine reads data from the audio receiver
unsigned char CS8416_read5(unsigned char address); // this routine reads data from the audio receiver
void CS8416_write_data(unsigned char data_out);		  // this routine is within CS8416_write-does actual bit manipulation
unsigned char CS8416_read_data(void);					  // this routine is within CS8416_read-does actual bit manipulation
void RESET_CS8416(void);		  				  // this routine resets the CS8416 when it reacquires lock
void RESET_CS8416_REF(void);
unsigned char CS8416_READ_LOCK_ALL(void);			  // this routine processes all the CS8416 reads
unsigned char CS8416_READ_AUDIO_ALL(void);			  // this routine processes all the CS8416 reads

// from D6201A.c

extern void PROCESS_MODES(void);
extern void PROCESS_EQ_PUSHBUTTONS(void);
extern void TRANSLATE_EQ_PUSHBUTTONS(void);
extern unsigned char READ_SWITCHES(void);
extern void TRANSLATE_SWITCHES(unsigned char data);
extern void DEBOUNCE_PUSHBUTTONS(void);

extern void ALTERA_RESET(unsigned int delay);//proto power up reset
extern void ALTERA_write(void);	  	  		 //shift bits into altera
extern void ALTERA_read(void);				 //shift 120 bits out store in altera1-18
extern unsigned char read_data(void);		 //read byte from altera , used by altera read
extern unsigned char read_data1(void);		 //read byte from altera , used by altera read
extern unsigned char read_data2(void);		 //read byte from altera , used by altera read
extern void write_data(unsigned char data_out);

extern void DATA_SETUP(void);
extern void CAN_TX_TIMER(void);

//from CAN.c

extern void CANinit(void);
extern void CANRX(void);
extern unsigned char parameter_change, parameter_refresh;
extern unsigned char parameter_tx_complete;

//from ADC.c

extern unsigned int ad_result;
extern unsigned char ad_flag;
extern unsigned int ad_counter;
extern unsigned char counter;
extern void AD_CONVERTER_RESULT(void);
extern unsigned char ADDRESS_TABLE(unsigned int raw_data);
extern void adc_init(void);
extern void AD_CONVERTER_SETUP(void);

//from eeprom.c

extern void EEPROM_initialization(void);
extern void SAVE_DATA(unsigned char address1, unsigned char data1);

//from psu_serial.c

extern void psu_serial_init(void);
extern int ConvertVoltageAD(void);
extern int ConvertVoltageVD(void);
extern int ConvertTemperature(void);
extern int ConvertVoltageInit(void);
extern int ROMInit(void);
extern int ConvertTemperature2Ascii(int raw_data, char* result);
extern int ConvertVoltage2Ascii(int raw_data, char* result);

extern int ConvertCurrent(void);
extern int ConvertOffset(void);
extern int ConvertCurrent2Ascii(int raw_data, char* result);

/**************************************************/
//  SUBROUTINES
/**************************************************/
/****************************************************************/
/*	This section for initialization and useful subroutines  	*/
/****************************************************************/
void wait(int time)
{
	while(time){
		WDR();
		time--;
		}
			  
}	 

/**************************************************/
void port_init(void)
{
 PORTA = 0xFF;
 DDRA  = 0x00;
 
 PORTB = 0xFF;
 DDRB  = 0xFF;
 
 PORTC = 0xFF; //m103 output only
 DDRC  = 0xFD;
 
 PORTD = 0x7F;
 DDRD  = 0x80;
 
 PORTE = 0xFF;
 DDRE  = 0xBB;
 
 PORTF = 0xFF;
 DDRF  = 0x00;
 
 PORTG = 0xF0;
 DDRG  = 0xFF;
}
/***********************************************************/
//Watchdog initialize
// prescale: 16K 
void watchdog_init(void)
{
 WDR(); //this prevents a timout on enabling
 WDTCR = 0x08; //WATCHDOG ENABLED - dont forget to issue WDRs
}
/************************************************************/
//call this routine to initialize all peripherals
void initialization(void)
{
 //stop errant interrupts until set up
 CLI(); //disable all interrupts

// XDIV  = 0x00; //xtal divider
 CLKPR = 0x00;  // the XDIV in M128 equivalent
  
 XMCRA = 0x00; //external memory
 port_init();
 watchdog_init();
 adc_init();
 psu_serial_init();
 
 MCUCR = 0x00;
 EICRA = 0x00; //extended ext ints
 EICRB = 0x00; //extended ext ints
 EIMSK = 0x00;

// TIMSK = 0x00; //timer interrupt sources
// ETIMSK = 0x00; //extended timer interrupt sources
 TIMSK0 = 0x00;  //the TIMSK and ETIMSK in M128 equivalents
 TIMSK1 = 0x00;
 TIMSK2 = 0x00;
 TIMSK3 = 0x00;
  
 SEI(); //re-enable interrupts
 //all peripherals are now initialized
 
 EEPROM_initialization();

}
/****************************************************/
//  CS8416 SUBROUTINES
/****************************************************/
/*****************************************************************/
// call this routine to initialise the audio receiver
void init_CS8416(void)
{
 CS8416_RS1_HIGH;		  // take CS8416 out of reset
 CS8416_RS2_HIGH;		  // take CS8416 out of reset

 CS8416_write_ALL(0x00,0x00); // send to address 0
 CS8416_write_ALL(0x01,0x04); // send to address 1
 CS8416_write_ALL(0x02,0x0B); // send to address 2
 CS8416_write_ALL(0x03,0xBB); // send to address 3 - GPO2/1 AES PASS THROUGHS
 CS8416_write_ALL(0x04,0x80); // send to address 4
 CS8416_write_ALL(0x05,0x85); // send to address 5 - I2S output
 CS8416_write_ALL(0x06,0x10); // send to address 6
 //CS8416_write_ALL(0x18,0xC0); // send to address 18
 
}
/*****************************************************************/
// call this routine to write to the audio reciever
void CS8416_write_ALL(unsigned char address, unsigned char data)
{
 unsigned char header;
 
 CS8416_CS1_LOW;		  //CS LOW
 CS8416_CS2_LOW;		  //CS LOW
 
 header = 0x20;	 	  	// this 0010 000(0) for write
 CS8416_write_data(header);	
 CS8416_write_data(address);
 CS8416_write_data(data);

 CS8416_CS1_HIGH;			// CS HIGH
 CS8416_CS2_HIGH;			// CS HIGH
}
/*****************************************************************/
// call this routine to write to the audio reciever
void CS8416_write1(unsigned char address, unsigned char data)
{
 unsigned char header;
 
 CS8416_CS1_LOW;		  //CS LOW
 header = 0x20;	 	  	// this 0010 000(0) for write
 CS8416_write_data(header);	
 CS8416_write_data(address);
 CS8416_write_data(data);
 CS8416_CS1_HIGH;			// CS HIGH
}
/*****************************************************************/
// call this routine to write to the audio reciever
void CS8416_write2(unsigned char address, unsigned char data)
{
 unsigned char header;
 
 CS8416_CS2_LOW;		  //CS LOW
 header = 0x20;	 	  	// this 0010 000(0) for write
 CS8416_write_data(header);	
 CS8416_write_data(address);
 CS8416_write_data(data);
 CS8416_CS2_HIGH;		  //CS HIGH
 
}
/*****************************************************************
// call this routine to write to the audio reciever
void CS8416_write3(unsigned char address, unsigned char data)
{
 unsigned char header;
 
 CS8416_CS3_LOW;		  //CS LOW
 header = 0x20;	 	  	// this 0010 000(0) for write
 CS8416_write_data(header);	
 CS8416_write_data(address);
 CS8416_write_data(data);
 CS8416_CS3_HIGH;		  //CS HIGH
}
/*****************************************************************
// call this routine to write to the audio reciever
void CS8416_write4(unsigned char address, unsigned char data)
{
 unsigned char header;
 
 CS8416_CS4_LOW;		  //CS LOW
 header = 0x20;	 	  	// this 0010 000(0) for write
 CS8416_write_data(header);	
 CS8416_write_data(address);
 CS8416_write_data(data);
 CS8416_CS4_HIGH;		  //CS LOW
}
/*****************************************************************
// call this routine to write to the audio reciever
void CS8416_write5(unsigned char address, unsigned char data)
{
 unsigned char header;
 
 CS8416_CS5_LOW;		  //CS LOW
 header = 0x20;	 	  	// this 0010 000(0) for write
 CS8416_write_data(header);	
 CS8416_write_data(address);
 CS8416_write_data(data);
 CS8416_CS5_HIGH;		  //CS HIGH
}
/*****************************************************************/
// call this routine to write data  
void CS8416_write_data(unsigned char data_out)
{
 unsigned char i;
 
 CS8416_CLK_LOW;		  // HAVE CLOCK LOW
 for (i=0;i<BIT_COUNTER;i++)
 {
  if ((data_out & 0x80) == 0) 
	 CS8416_DATA_LOW;		   // SEND 0 FOR DATA
  else
	 CS8416_DATA_HIGH;		   // SEND 1 FOR DATA
  
  data_out = data_out << 1;	 // left shift 1 place

  CS8416_CLK_HIGH;			// CLOCK HIGH
  CS8416_CLK_LOW;		    // CLOCK LOW
 }
}
/******************************************************************/
 // call this routine to read the audio reciever
unsigned char CS8416_read1(unsigned char address)
{
 unsigned char header;
 unsigned char data;
 
 CS8416_CS1_LOW;		  // CS LOW
 header = 0x20;	 	  	// this 0010 000(0) for write
 CS8416_write_data(header);	
 CS8416_write_data(address);
 CS8416_CS1_HIGH;		  // CS HIGH
 
 CS8416_CS1_LOW;		// CS LOW
 header = 0x21;		 	// this 0010 000(1) for read
 CS8416_write_data(header);
 data = CS8416_read_data();
 CS8416_CS1_HIGH;		  // CS HIGH
 
 return data;
}
/******************************************************************/
 // call this routine to read the audio reciever
unsigned char CS8416_read2(unsigned char address)
{
 unsigned char header;
 unsigned char data;
 
 CS8416_CS2_LOW;		// CS LOW
 header = 0x20;	 	  	// this 0010 000(0) for write
 CS8416_write_data(header);	
 CS8416_write_data(address);
 CS8416_CS2_HIGH;		// CS HIGH
 
 CS8416_CS2_LOW;		// CS LOW
 header = 0x21;		 	// this 0010 000(1) for read
 CS8416_write_data(header);
 data = CS8416_read_data();
 CS8416_CS2_HIGH;		// CS HIGH
  
 return data;
}
/******************************************************************
 // call this routine to read the audio reciever
unsigned char CS8416_read3(unsigned char address)
{
 unsigned char header;
 unsigned char data;
 
 PORTA &= ~0x40;	 	  // CS low 
 header = 0x20;	 	  	// this 0010 000(0) for write
 CS8416_write_data(header);	
 CS8416_write_data(address);
 PORTA |= 0x40;		 	// CS high
 
 PORTA &= ~0x40;	 	  // CS low 
 header = 0x21;		 	// this 0010 000(1) for read
 CS8416_write_data(header);
 data = CS8416_read_data();
 PORTA |= 0x40;		 	// CS high
 
 return data;
}
/******************************************************************
 // call this routine to read the audio reciever
unsigned char CS8416_read4(unsigned char address)
{
 unsigned char header;
 unsigned char data;
 
 PORTA &= ~0x80;	 	  // CS low 
 header = 0x20;	 	  	// this 0010 000(0) for write
 CS8416_write_data(header);	
 CS8416_write_data(address);
 PORTA |= 0x80;		 	// CS high
 
 PORTA &= ~0x80;	 	  // CS low 
 header = 0x21;		 	// this 0010 000(1) for read
 CS8416_write_data(header);
 data = CS8416_read_data();
 PORTA |= 0x80;		 	// CS high
 
 return data;
}
/******************************************************************
 // call this routine to read the audio reciever
unsigned char CS8416_read5(unsigned char address)
{
 unsigned char header;
 unsigned char data;
 
 PORTD &= ~0x80;	 	  // CS low 
 header = 0x20;	 	  	// this 0010 000(0) for write
 CS8416_write_data(header);	
 CS8416_write_data(address);
 PORTD |= 0x80;		 	// CS high
 
 PORTD &= ~0x80;	 	  // CS low 
 header = 0x21;		 	// this 0010 000(1) for read
 CS8416_write_data(header);
 data = CS8416_read_data();
 PORTD |= 0x80;		 	// CS high
 
 return data;
}
/*****************************************************************/
// call this routine to write data  
unsigned char CS8416_read_data(void)
{
 unsigned char i,data_in;

 CS8416_CLK_LOW;		  // HAVE CLOCK LOW
 data_in = 0;			  // reset the data register
 
 for (i=0;i<BIT_COUNTER;i++)
 {
 
  data_in = data_in << 1;	 // left shift 1 place

  if ((CS8416_READ_DATA) == 0)
  	 data_in &= ~0x01;	  // read 0 for data
  else
  	 data_in |= 0x01;	  // read 1 for data
  
  CS8416_CLK_HIGH;	// CLOCK HIGH
  CS8416_CLK_LOW;	// CLOCK LOW
 }
 return data_in;
}
/*****************************************************************/
void RESET_CS8416(void)
{
 if ((Astatus == 0) && lock_status != LOCK){ 
    //system is not locked and was previously not locked
    lock_status = NO_LOCK;	  	  // system is not locked
	
	if (lock_counter <= (3*LOCK_COUNTER))  //increment counter, the value that is important is that it is greater than LOCK_COUNTER
	   lock_counter++;			  // increment counter
	}
 
 else if ((Astatus == 0) && (lock_status == LOCK)){ 
    //system is not locked and was previously locked
    lock_status = NO_LOCK;	  	  // system is not locked
	}
 
 else if ((Astatus != 0) && (lock_status != LOCK) && (lock_counter >= LOCK_COUNTER)){ 
 	//system is locked and was previously not locked
    //CS8416_write1(0x04,0x00); // stop operation of CS8416 RUN=0 
 	//CS8416_write2(0x04,0x00); // stop operation of CS8416 RUN=0 
 	//CS8416_write3(0x04,0x00); // stop operation of CS8416 RUN=0 
 	//CS8416_write4(0x04,0x00); // stop operation of CS8416 RUN=0 
 	CS8416_write_ALL(0x04,0x00); // stop operation of CS8416 RUN=0
	wait(500);
	
	//CS8416_write1(0x04,0x80); // normal operation of CS8416 RUN=1
 	//CS8416_write2(0x04,0x80); // normal operation of CS8416 RUN=1
 	//CS8416_write3(0x04,0x80); // normal operation of CS8416 RUN=1
 	//CS8416_write4(0x04,0x80); // normal operation of CS8416 RUN=1
 	CS8416_write_ALL(0x04,0x80); // stop operation of CS8416 RUN=1
	
//	PORTE &= ~0x04;		 		 // reset the DOLBY card (RST)
// 	wait_us(500);
	lock_status = LOCK;	  	 	 //system is locked
	lock_counter = 0;	  		 //restart counter
//	PORTE |= 0x04;		 		 // take the DOLBY card out of reset (RST)

	//reset METADATA buffer
//	frame_sync = NO;	 
//	buffer_full = NO;	 
 	}

  else { 
  	//system is locked and was already locked
  	//PORTE |= 0x10;		  		// take CS8416 out of reset
	CS8416_RS1_HIGH;			// TAKE CS8416-1 OUT OF RESET
	CS8416_RS2_HIGH;			// TAKE CS8416-2 OUT OF RESET
	lock_status = LOCK;	  		// system is locked
	lock_counter = 0;	  		//restart counter
	}	
}
/*****************************************************************
void RESET_CS8416_REF(void)
{
 if (((Astatus & 0x10) != 0) && (ref_lock_status != LOCKED)){ 
    //system is not locked and was previously not locked
    ref_lock_status = NO_LOCK;	  	  // system is not locked
	if (ref_lock_counter <= (3*LOCK_COUNTER))  //increment counter, the value that is important is that it is greater than LOCK_COUNTER
	   ref_lock_counter++;			  // increment counter
	}
 
 else if (((Astatus & 0x10) != 0) && (ref_lock_status == LOCKED)){ 
    //system is not locked and was previously locked
    ref_lock_status = NO_LOCK;	  	  // system is not locked
 	}
 
 else if (((Astatus & 0x10) == 0) && (ref_lock_status != LOCKED) && (ref_lock_counter >= LOCK_COUNTER)){ 
 	//system is locked and was previously not locked
    //CS8416_write_ALL(0x04,0x00); // stop operation of CS8416 RUN=0 
 	//wait_ms(500);
	//CS8416_write_ALL(0x04,0x80); // normal operation of CS8416 RUN=1
 	
	PORTE &= ~0x04;		 		 // reset the DOLBY card (RST)
 	wait_us(500);
	ref_lock_status = LOCKED;	 // system is locked
	ref_lock_counter = 0;	  	 // restart counter
	PORTE |= 0x04;		 		 // take the DOLBY card out of reset (RST)

	//reset METADATA buffer
	frame_sync = NO;	 
	buffer_full = NO;	 
 	}

  else { 
  	//system is locked and was already locked
  	PORTE |= 0x10;		  		// take CS8416 out of reset
	ref_lock_status = LOCKED;	  	// system is locked
	ref_lock_counter = 0;	  		//restart counter
	}	
}
/*****************************************************************/
unsigned char CS8416_READ_LOCK_ALL(void)
{
 unsigned char status=0;
 unsigned char i=0;
 
 i = CS8416_read1(0x0C);	   		// read the lock bit
 if (i == 0)
 	status &= ~0x01;				// signal is locked
 else
 	status |= 0x01;					// signal is not locked

 i = CS8416_read2(0x0C);	   		// read the lock bit
 if (i == 0)
 	status &= ~0x02;				// signal is locked
 else
 	status |= 0x02;					// signal is not locked
	
/* i = CS8416_read3(0x0C);	   		// read the lock bit
 if (i == 0)
 	status &= ~0x04;				// signal is locked
 else
 	status |= 0x04;					// signal is not locked
	
 i = CS8416_read4(0x0C);	   		// read the lock bit
 if (i == 0)
 	status &= ~0x08;				// signal is locked
 else
 	status |= 0x08;					// signal is not locked
	
 i = CS8416_read5(0x0C);	   		// read the lock bit
 if (i == 0)
 	status &= ~0x10;				// signal is locked
 else
 	status |= 0x10;					// signal is not locked*/
 
 return status;
}
/*****************************************************************
unsigned char CS8416_READ_AUDIO_ALL(void)
{
 unsigned char status=0;
 unsigned char i=0;
 
 i = CS8416_read1(0x0B);	   		// read the pcm bit
 if ((i & PCM_MASK) == 0)
 	status |= 0x01;					// signal is not PCM audio
 else
 	status &= ~0x01;				// signal is PCM audio

 i = CS8416_read2(0x0B);	   		// read the pcm bit
 if ((i & PCM_MASK) == 0)
 	status |= 0x02;					// signal is not PCM audio
 else
 	status &= ~0x02;				// signal is PCM audio
	
 i = CS8416_read3(0x0B);	   		// read the pcm bit
 if ((i & PCM_MASK) == 0)
 	status |= 0x04;					// signal is not PCM audio
 else
 	status &= ~0x04;				// signal is PCM audio
	
 i = CS8416_read4(0x0B);	   		// read the pcm bit
 if ((i & PCM_MASK) == 0)
  	status |= 0x08;					// signal is not PCM audio
 else
 	status &= ~0x08;				// signal is PCM audio

 return status;
}
/*****************************************************
unsigned char ISOLATE_INPUT_STATUS(unsigned char data)
{
 data = INVERT_DATA(data);			// from the CS8416 locked = 0, no lock = 1
  
 if (mode == MODE1){
 	data = data & INPUT_MASK_MODE1;
	}
 else{
 	if (input == NO1)
 	   data = data & INPUT1_MASK;		// need to isolate for input1
    if (input == NO2)
 	   data = data & INPUT2_MASK;		// need to isolate for input2
    if (input == NO3)
 	   data = data & INPUT3_MASK;		// need to isolate for input3
    if (input == NO4)
 	   data = data & INPUT4_MASK;		// need to isolate for input4
	}
	
 return data;
}
/******************************************************/
void DATA_INITIALIZATION(void)
{
 CS8416_RS1_LOW;		  // take CS8416-1 into of reset
 CS8416_RS2_LOW;		  // take CS8416-2 into of reset

 LOCK1_LED_OFF;
 NO_LOCK1_LED_ON;
 LOCK2_LED_OFF;
 NO_LOCK2_LED_ON;
 REF1_LED_OFF;
 REF2_LED_OFF;
 EQ1_LED_OFF;
 EQ2_LED_OFF;
 COM_ACTIVITY_LED_OFF;
 ERROR_LED_OFF;
}
/********************************************************/
void MODE_SELECTOR(void)
//Because Dashboard can override these settings only acknowledge
//a state change in jumpers.
{
 
 if ((OUT1_SWITCH1) == 0){
 	if (output_switch1 != OUTPUT2){
	   select1 = OUTPUT2;
	   output_switch1 = OUTPUT2;
	   }
	}
 else{
 	if (output_switch1 != OUTPUT1){
	   select1 = OUTPUT1;
	   output_switch1 = OUTPUT1;
	   }
	}
	 
 if ((OUT2_SWITCH1) == 0){
 	if (output_switch2 != OUTPUT2){
	   select2 = OUTPUT2;
	   output_switch2 = OUTPUT2;
	   }
	}
 else{
 	 if (output_switch2 != OUTPUT2){
	   select2 = OUTPUT2;
	   output_switch2 = OUTPUT2;
	   }
	}
		
}
/********************************************************/
void REFRESH_LEDS(void)
{
 	REF1_LED_OFF;
	REF2_LED_OFF;
	   
 	if (select1 == OUTPUT1){
	   if ((Astatus & BIT0) == NO_LOCK){
	   	  LOCK1_LED_OFF;
	   	  NO_LOCK1_LED_ON;
		  aes1_lock = NO;
		  }
	   else{
	   	  LOCK1_LED_ON;
	   	  NO_LOCK1_LED_OFF;
		  aes1_lock = YES;
		  }
	   
	   if (eq1_active == YES)
		  EQ1_LED_ON;
	   else
		  EQ1_LED_OFF;
	   }
	else{
	   LOCK1_LED_OFF;
	   NO_LOCK1_LED_OFF;
	   EQ1_LED_OFF;
	   eq1_active = NO;
	   aes1_lock = NO;
	   }
	   
	if (select2 == OUTPUT2){
	   if ((Astatus & BIT1) == NO_LOCK){
	   	  LOCK2_LED_OFF;
	   	  NO_LOCK2_LED_ON;
		  aes2_lock = NO;
		  }
	   else{
	   	  LOCK2_LED_ON;
	   	  NO_LOCK2_LED_OFF;
		  aes2_lock = YES;
		  }

   	   if (eq2_active == YES)
	  	  EQ2_LED_ON;
   	   else
	  	  EQ2_LED_OFF;
	   }
	else{
	   LOCK2_LED_OFF;
	   NO_LOCK2_LED_OFF;
	   EQ2_LED_OFF;
	   eq2_active = NO;
	   aes2_lock = NO;
	   }
	
}
/*****************************************************/
// USEFUL SUBROUTINES
/*****************************************************/
unsigned char INVERT_DATA(unsigned char data)
{
 unsigned char i;
 
 i = data ^ 0xFF;				   //invert data

 return i;
}  
/*****************************************************/
void PARAMETER_UPDATE(void)
{
 if (parameter_change == NO){
 	if (aes1_lock != paes1_lock){
 	   parameter_refresh = AES1_LOCK;
	   parameter_change = YES;
	   paes1_lock = aes1_lock;
	   }
 	else if (aes2_lock != paes2_lock){
 	   parameter_refresh = AES2_LOCK;
	   parameter_change = YES;
	   paes2_lock = aes2_lock;
	   }
 	else if (eq1_active != peq1_active){
 	   parameter_refresh = EQ1_ENABLE;
	   parameter_change = YES;
	   peq1_active = eq1_active;
	   }
 	else if (eq2_active != peq2_active){
 	   parameter_refresh = EQ2_ENABLE;
	   parameter_change = YES;
	   peq2_active = eq2_active;
	   }
	else if (select1 != pselect1){
 	   parameter_refresh = AES1_OUTPUT;
	   parameter_change = YES;
	   pselect1 = select1;
	   }
 	else if (select2 != pselect2){
 	   parameter_refresh = AES2_OUTPUT;
	   parameter_change = YES;
	   pselect2 = select2;
	   }
	
	else if ((parameter_change == NO) && (parameter_tx_complete == YES)){
	   if (parameter_refresh == PARAMETER_MAX)
	   	  parameter_refresh = PARAMETER_MIN;
	   else
	      parameter_refresh++;
	   }
 	}
}
 
/**************************************************************/

/****************************************************/
// MAIN
/****************************************************/
void main()
{
 initialization();
 DATA_INITIALIZATION();
 
 wait(3000);
 
 ALTERA_RESET(1000);
 init_CS8416();
 
 WDR();
 
 
 while (counter != 0){
 	   WDR();
	   AD_CONVERTER_SETUP();
	   slot_address = ADDRESS_TABLE(ad_result);
		
	   if (slot_address != pslot_address)
		   counter = COUNTER_CONSTANT;
	   pslot_address = slot_address;
	   }
	   
	   //slot_address = 20;
	   mod_address = moduleAddress(slot_address);
//	   CANinit();
// 	   DATA_SETUP();
   	   
//	   ConvertVoltageInit();
	   
 while(1){
   	 	
		// These are routines that deal with the CS8416
		
		WDR();
		
		Astatus = CS8416_READ_LOCK_ALL();
		Astatus = INVERT_DATA(Astatus);
		
		// These board specific routines
		
		WDR();
		
		PROCESS_EQ_PUSHBUTTONS();
		MODE_SELECTOR();
		PROCESS_MODES();
		REFRESH_LEDS();
		
		WDR();
		
		// Write data to ALTERA
		ALTERA_write();  	 // write data to altera
		// Read data from ALTERA
		//ALTERA_read();	 // read data from altera (6 bytes)
		
//		while (1){
//			  wait(3000);
			  
			  WDR();
			  //ROMInit();
			  
			  raw_voltage = ConvertVoltageAD();
			  ConvertVoltage2Ascii(raw_voltage*10, fan_voltage);
			  
			  raw_voltage = ConvertVoltageVD();
			  ConvertVoltage2Ascii(raw_voltage*20, voltage);
			  
			  raw_temperature = ConvertTemperature();
			  ConvertTemperature2Ascii(raw_temperature, temperature);
			  
			  WDR();
			  
			  raw_offset = ConvertOffset();
			  raw_ad_voltage = ConvertCurrent();
			  ConvertCurrent2Ascii((raw_ad_voltage-raw_offset), current);
			  
//			  }
			  
		//raw_temperature = ConvertTemperature();
		
//		#ifndef INTERRUPT
//		CANRX();
//		#endif
		
//		CAN_TX_TIMER();
//		PARAMETER_UPDATE();
		
//		if (reboot_device){
//		   while(1)
//		   	 NOP();
//		   }
			 
		}
}

