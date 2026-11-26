//one-wire_serial.c
//portg,2 to do the serial comm

#include <ioCAN128v.h>
#include <macros.h>
#include "common.h"
#include "paramdef.h"
#include "OpenGear.h"
#include "owserial.h"

//#define OUTPORTADDRESS	 PORTG
#define OUTPORTADDRESS	 DDRG
#define INPORTADDRESS	 PING
#define BITADDRESS	 	 BIT2
#define PIN_LOCATION	 2

#define DELAY_OFFSET	  DELAY_8MHZ_OFFSET
#define ONE_WIRE_BUFFER   9
#define RSENSE			  174	
#define RSENSE_MULTIPLIER 10000

// 'tick' values
int A,B,C,D,E,F,G,H,I,J;
unsigned char offset = DELAY_OFFSET;


void psu_serial_init(void);
// send 'databyte' to 'port'
int output(unsigned char port, unsigned char pin, int databyte);
// read byte from 'port'
int input(unsigned char port, unsigned char pin);
// Pause for exactly 'tick' number of ticks = 0.125us
//int OWOverdriveSkip(unsigned char *data, int data_len);
void SetSpeed(int standard);

void OWWriteBit(int bit);
void OWWriteByte(int data);

int OWReadBit(void);
int OWReadByte(void);

int OWTouchReset(void);
int OWTouchByte(int data);

void OWBlock(unsigned char *data, int data_len);

int getOWMessageCrc(int* data, int length, int crc);

int ConvertVoltageAD(void);
int ConvertVoltageVD(void);
int ConvertVoltageInit(void);
int ConvertTemperature(void);
int ConvertCurrent(void);
int ConvertOffset(void);

void tickDelayL(int tick); // Implementation is platform specific
void tickDelay(int tick); // Implementation is platform specific
void tickDelayC(char tick); // Implementation is platform specific

int ConvertTemperature2Ascii(int raw_data, char* result);
int ConvertVoltage2Ascii(int raw_data, char* result);
int ConvertCurrent2Ascii(int raw_data, char* result);


// from common.c

extern unsigned char ISOLATE_ONES_DIGIT(int raw_data);
extern unsigned char ISOLATE_TENS_DIGIT(int raw_data);
extern unsigned char ISOLATE_HUNDREDS_DIGIT(int raw_data);

/** Compute the CRC for a byte - private inline version */
#define OWupdateCrc(data, crc) (OWcrcTable [(crc ^ data) & 0xff])

// Table used for computing the CRC
// Generator Polynomial is x(8)+x(5)+x(4)+1
const int OWcrcTable[] =
{0x00, 0x5E, 0xBC, 0xE2, 0x61, 0x3F, 0xDD, 0x83,
 0xC2, 0x9C, 0x7E, 0x20, 0xA3, 0xFD, 0x1F, 0x41,
 0x9D, 0xC3, 0x21, 0x7F, 0xFC, 0xA2, 0x40, 0x1E, 
 0x5F, 0x01, 0xE3, 0xBD, 0x3E, 0x60, 0x82, 0xDC,
 0x23, 0x7D, 0x9F, 0xC1, 0x42, 0x1C, 0xFE, 0xA0, 
 0xE1, 0xBF, 0x5D, 0x03, 0x80, 0xDE, 0x3C, 0x62,
 0xBE, 0xE0, 0x02, 0x5C, 0xDF, 0x81, 0x63, 0x3D,
 0x7C, 0x22, 0xC0, 0x9E, 0x1D, 0x43, 0xA1, 0xFF,
 0x46, 0x18, 0xFA, 0xA4, 0x27, 0x79, 0x9B, 0xC5, 
 0x84, 0xDA, 0x38, 0x66, 0xE5, 0xBB, 0x59, 0x07,
 0xDB, 0x85, 0x67, 0x39, 0xBA, 0xE4, 0x06, 0x58, 
 0x19, 0x47, 0xA5, 0xFB, 0x78, 0x26, 0xC4, 0x9A,
 0x65, 0x3B, 0xD9, 0x87, 0x04, 0x5A, 0xB8, 0xE6, 
 0xA7, 0xF9, 0x1B, 0x45, 0xC6, 0x98, 0x7A, 0x24,
 0xF8, 0xA6, 0x44, 0x1A, 0x99, 0xC7, 0x25, 0x7B,
 0x3A, 0x64, 0x86, 0xD8, 0x5B, 0x05, 0xE7, 0xB9,
 0x8C, 0xD2, 0x30, 0x6E, 0xED, 0xB3, 0x51, 0x0F,
 0x4E, 0x10, 0xF2, 0xAC, 0x2F, 0x71, 0x93, 0xCD,
 0x11, 0x4F, 0xAD, 0xF3, 0x70, 0x2E, 0xCC, 0x92,
 0xD3, 0x8D, 0x6F, 0x31, 0xB2, 0xEC, 0x0E, 0x50,
 0xAF, 0xF1, 0x13, 0x4D, 0xCE, 0x90, 0x72, 0x2C,
 0x6D, 0x33, 0xD1, 0x8F, 0x0C, 0x52, 0xB0, 0xEE,
 0x32, 0x6C, 0x8E, 0xD0, 0x53, 0x0D, 0xEF, 0xB1,
 0xF0, 0xAE, 0x4C, 0x12, 0x91, 0xCF, 0x2D, 0x73,
 0xCA, 0x94, 0x76, 0x28, 0xAB, 0xF5, 0x17, 0x49,
 0x08, 0x56, 0xB4, 0xEA, 0x69, 0x37, 0xD5, 0x8B,
 0x57, 0x09, 0xEB, 0xB5, 0x36, 0x68, 0x8A, 0xD4,
 0x95, 0xCB, 0x29, 0x77, 0xF4, 0xAA, 0x48, 0x16,
 0xE9, 0xB7, 0x55, 0x0B, 0x88, 0xD6, 0x34, 0x6A,
 0x2B, 0x75, 0x97, 0xC9, 0x4A, 0x14, 0xF6, 0xA8,
 0x74, 0x2A, 0xC8, 0x96, 0x15, 0x4B, 0xA9, 0xF7,
 0xB6, 0xE8, 0x0A, 0x54, 0xD7, 0x89, 0x6B, 0x35};

/************************************************************
* Compute the CRC for a message (array of bytes).
* @param data - byte array to process
* @param length - number of bytes to process
* @param crc - the starting crc value
* @return - the updated crc value
*/
int getOWMessageCrc(int* data, int length, int crc)
{
 int ix;
 int temp;
 
 for (ix = 0; ix < length; ix++){
 	 crc = OWupdateCrc(data[ix], crc);
	 temp = data[ix];
	 }
	  
 return crc;
}

/**************************************************************
				SUBROUTINES
/**************************************************************/
void psu_serial_init(void)
{
 DDRG |= BIT2;  // make it an output
 // set the speed to 'standard'
 SetSpeed(1);
}
void output_pin_init(void)
{
 DDRG |= BIT2;  // make it an output
}
void input_pin_init(void)
{
 DDRG &= ~BIT2;  // make it an input
}
/***********************************/
void tickDelay(int tick)
{
 	while(tick){
		WDR();
		//NOP();
		//NOP();
		tick--;
		}
}
/***********************************/
void tickDelayL(int tick)
{
 	while(tick){
		WDR();
		NOP();
		NOP();
		tick--;
		}
}
/***********************************/
void tickDelayC(char tick)
{
 	while(tick){
		WDR();
		//NOP();
		//NOP();
		tick--;
		}
}
/***********************************/
int output(unsigned char port, unsigned char pin, int databyte)
{
 unsigned char i;
  
 if (databyte != 0)
 	port &= ~pin;  //the pin is an input - releases the bus
 else
 	port |= pin;   //the pin is an output - drives the DQ low
	  
 return 0;
}
/***********************************/
int input(unsigned char port, unsigned char pin)
{
 unsigned char i;
 unsigned int result = 0;
  
 //PORTG &= ~BIT0;
 
 if ((port & pin) == 0)
 	result &= ~BIT0;
 else
 	result |= BIT0;
  
 return result;
}
	 
//-----------------------------------------------------------------------------
// Set the 1-Wire timing to 'standard' (standard=1) or 'overdrive' (standard=0).
//
void SetSpeed(int standard)
{
 // Adjust tick values depending on speed
 // 8 MHz clock
 if (standard){
 	// Standard Speed
 	A = 4 * offset;    //6 us
	B = 68 * offset;   //64
	C = 76 * offset;   //70
	D = 8 * offset;    //10
	E = 3 * offset;    //10
	F = 48 * offset;   //55
	G = 0;
 	H = 425 * offset;  //480
	I = 75 * offset;   //70
	J = 360 * offset;  //410
	}
 else{
	// Overdrive Speed
	A = 1.5 * offset;
	B = 7.5 * offset;
	C = 7.5 * offset;
	D = 2.5 * offset;
	E = 0.75 * offset;
	F = 7 * offset;
	G = 2.5 * offset;
	H = 70 * offset;
	I = 8.5 * offset;
	J = 40 * offset;
	}
}
//-----------------------------------------------------------------------------
// Generate a 1-Wire reset, return 1 if no presence detect was found,
// return 0 otherwise.
// (NOTE: Does not handle alarm presence from DS2404/DS1994)
//
int OWTouchReset(void)
{
 
 int result;
 
 //output_pin_init();
 
 //tickDelay(G);  // 0us
 //output(OUTPORTADDRESS, BITADDRESS, 0x00); // Drives DQ low
 OUTPORTADDRESS |= BITADDRESS;
 tickDelayL(H); // 480us
 //output(OUTPORTADDRESS, BITADDRESS, 0x01); // Releases the bus
 OUTPORTADDRESS &= ~BITADDRESS;
 
 //input_pin_init();
  
 tickDelay(I); // 70us
 result = input(INPORTADDRESS, BITADDRESS); // Sample for presence pulse from slave
 tickDelayL(J); // 410us Complete the reset sequence recovery
 
 return result; // Return sample presence pulse result
}
//-----------------------------------------------------------------------------
// Send a 1-Wire write bit. Provide 10us recovery time.
//
void OWWriteBit(int bit)
{
 if (bit){
   //output_pin_init();
   
   // Write '1' bit - make the pin an input
   //output(OUTPORTADDRESS, BITADDRESS, 0x00); // Drives DQ low
   OUTPORTADDRESS |= BITADDRESS;
   tickDelay(A); // 6us
   //output(OUTPORTADDRESS, BITADDRESS, 0x01); // Releases the bus
   OUTPORTADDRESS &= ~BITADDRESS;
   tickDelay(B); // 64us - Complete the time slot and 10us recovery
   
   }
 
 else{
   //output_pin_init();
 
   // Write '0' bit - make the pin an output
   //output(OUTPORTADDRESS, BITADDRESS, 0x00); // Drives DQ low
   OUTPORTADDRESS |= BITADDRESS;
   tickDelay(C); // 70us
   //output(OUTPORTADDRESS, BITADDRESS, 0x01); // Releases the bus
   OUTPORTADDRESS &= ~BITADDRESS;
   tickDelay(D); // 10us
   
   }
}
//-----------------------------------------------------------------------------
// Read a bit from the 1-Wire bus and return it. Provide 10us recovery time.
//
int OWReadBit(void)
{

 int result;

 //output_pin_init();	 //1.4us

 //output(OUTPORTADDRESS, BITADDRESS, 0x00); // Drives DQ low
 OUTPORTADDRESS |= BITADDRESS;
 //tickDelayC(A); // 5us
 NOP();
 NOP();
 NOP();
 NOP();
 NOP();
 NOP();
 NOP();
 NOP();
 NOP();
 NOP();
 NOP();
 NOP();
 
 //output(OUTPORTADDRESS, BITADDRESS, 0x01); // Releases the bus
 OUTPORTADDRESS &= ~BITADDRESS;
 tickDelayC(E); // 10us
 
 //input_pin_init();	 //1.4us
 result = input(INPORTADDRESS, BITADDRESS); // 
 tickDelay(F); // 60us - Complete the time slot and 10us recovery
 
 return result;
}
//-----------------------------------------------------------------------------
// Write 1-Wire data byte
//
void OWWriteByte(int data)
{
 int loop;
 
 // Loop to write each bit in the byte, LS-bit first
 for (loop = 0; loop < 8; loop++){
 	OWWriteBit(data & 0x01);
	
	// shift the data byte for the next bit
	data >>= 1;
	}
}
//-----------------------------------------------------------------------------
// Read 1-Wire data byte and return it
//
int OWReadByte(void)
{

 int loop, result=0;
 
 for (loop = 0; loop < 8; loop++){
 	 // shift the result to get it ready for the next bit
 	 result >>= 1;
 	 
	 // if result is one, then set MS bit
 	 if (OWReadBit())
 	 	result |= 0x80;
     }
	 
 return result;
}
//-----------------------------------------------------------------------------
// Write a 1-Wire data byte and return the sampled result.
//
int OWTouchByte(int data)
{

 int loop, result=0;

 for (loop = 0; loop < 8; loop++){
 	 // shift the result to get it ready for the next bit
	 result >>= 1;
	 
	 // If sending a '1' then read a bit else write a '0'
	 if (data & 0x01){
	 	if (OWReadBit())
		   result |= 0x80;
        }
     else
	   OWWriteBit(0);

     // shift the data byte for the next bit
	 data >>= 1;
	 }

	 
return result;
}
//-----------------------------------------------------------------------------
// Write a block 1-Wire data bytes and return the sampled result in the same
// buffer.
//
void OWBlock(unsigned char *data, int data_len)
{

 int loop;
 for (loop = 0; loop < data_len; loop++){
 	 data[loop] = OWTouchByte(data[loop]);
	 }
}
//-----------------------------------------------------------------------------
// Set all devices on 1-Wire to overdrive speed. Return '1' if at least one
// overdrive capable device is detected.
/*
int OWOverdriveSkip(unsigned char *data, int data_len)
{
 // set the speed to 'standard'
 SetSpeed(1);

 // reset all devices
 if (OWTouchReset()) // Reset the 1-Wire bus
 	return 0; // Return if no devices found

 // overdrive skip command
 OWWriteByte(0x3C);

 // set the speed to 'overdrive'
 SetSpeed(0);
 
 // do a 1-Wire reset in 'overdrive' and return presence result
 return OWTouchReset();
}
*/
//-----------------------------------------------------------------------------
int ConvertVoltageInit(void)
{
 // select the device
 if (OWTouchReset()) // Reset the 1-Wire bus
 	return 0; // Return if no devices found
 
 OWWriteByte(0xCC); // Send Skip ROM command to select single device
 //tickDelay(6);
 
 OWWriteByte(0xB4); // convert voltage
 
 //if (OWTouchReset()) // Reset the 1-Wire bus
 //	return 0; // Return if no devices found
 
 return 0;
 
}
/*-----------------------------------------------------------------------------
int ROMInit(void)
{
 int result = 0, temp1 =0, temp2=0;
 char i = 0;
 int one_wire_buffer[10];

   
 //while ((one_wire_buffer[0] & BIT6) != 0){

 if (OWTouchReset()) // Reset the 1-Wire bus
 	return 0; // Return if no devices found
 
 OWWriteByte(0x55); // Match ROM command to select single device
 i = 0;
 while (i<64){
   	 WDR();
   	 temp1 = OWReadBit();
   	 i++;
   	 }
 
 // select the device
 if (OWTouchReset()) // Reset the 1-Wire bus
 	return 0; // Return if no devices found

 

 return result;
}
/*******************************************************************/
int ROMInit(void)
{
 int result = 0, temp =0;
 char i = 0;
 int one_wire_buffer[ONE_WIRE_BUFFER];

   
 //while ((one_wire_buffer[0] & BIT6) != 0){

 if (OWTouchReset()) // Reset the 1-Wire bus
 	return 0; // Return if no devices found
 
 //OWWriteByte(0xF0); // Search ROM command to select single device
 OWWriteByte(0x33); // Read ROM command to select single device
 
  while (i<ONE_WIRE_BUFFER){
 	one_wire_buffer[i] = BIT6;
	i++;
	}
  
  i = 0;
  while (i<ONE_WIRE_BUFFER){
   	 WDR();
   	 one_wire_buffer[i] = OWReadByte();
   	 i++;
   	 }
 
 // select the device
 if (OWTouchReset()) // Reset the 1-Wire bus
 	return 0; // Return if no devices found

 

 return result;
}
//-----------------------------------------------------------------------------
int ConvertVoltageAD(void)
{
 int result = 0, temp =0;
 char i = 0;
 int one_wire_buffer[ONE_WIRE_BUFFER];

   
 //while ((one_wire_buffer[0] & BIT6) != 0){

  // select the device
 if (OWTouchReset()) // Reset the 1-Wire bus
 	return 0; // Return if no devices found
 
 OWWriteByte(0xCC); // Send Skip ROM command to select single device
 
 OWWriteByte(0x4E); // Write Memory
 OWWriteByte(0x00); // page 0 for configuration and status

 OWWriteByte(0x01); // A/D for configuration for AD input
  
 
 if (OWTouchReset()) // Reset the 1-Wire bus
 	return 0; // Return if no devices found
 
 OWWriteByte(0xCC); // Send Skip ROM command to select single device
 //tickDelay(1);
 
 OWWriteByte(0xB4); // convert voltage

 // select the device
 if (OWTouchReset()) // Reset the 1-Wire bus
 	return 0; // Return if no devices found
 
 OWWriteByte(0xCC); // Send Skip ROM command to select single device
 
 OWWriteByte(0xB8); // Recall Memory
 OWWriteByte(0x00); // page 0 for configuration and status
 
 // select the device
 if (OWTouchReset()) // Reset the 1-Wire bus
 	return 0; // Return if no devices found
 
 OWWriteByte(0xCC); // Send Skip ROM command to select single device
 
 OWWriteByte(0xBE); // Read Scratchpad
 OWWriteByte(0x00); // 

 while (i<ONE_WIRE_BUFFER){
 	one_wire_buffer[i] = BIT6;
	i++;
	}
  
 i = 0;
 while (i<ONE_WIRE_BUFFER){
   	 WDR();
	 one_wire_buffer[i] = OWReadByte();
 	 i++;
	 }
 
 if ((getOWMessageCrc(&one_wire_buffer[0], ONE_WIRE_BUFFER-1, 0)) == one_wire_buffer[ONE_WIRE_BUFFER-1]){
 	if ((one_wire_buffer[0] & BIT6) == 0){ //if A/D bit is 0 voltage is good
 	   result = one_wire_buffer[4];
	   result = (result << 8) | one_wire_buffer[3];
	   }
    }
	
 // select the device
 if (OWTouchReset()) // Reset the 1-Wire bus
 	return 0; // Return if no devices found

 

 return result;
}
//-----------------------------------------------------------------------------
int ConvertVoltageVD(void)
{
 int result = 0, temp =0;
 char i = 0;
 int one_wire_buffer[ONE_WIRE_BUFFER];

   
 //while ((one_wire_buffer[0] & BIT6) != 0){

  // select the device
 if (OWTouchReset()) // Reset the 1-Wire bus
 	return 0; // Return if no devices found
 
 OWWriteByte(0xCC); // Send Skip ROM command to select single device
 
 OWWriteByte(0x4E); // Write Memory
 OWWriteByte(0x00); // page 0 for configuration and status

 OWWriteByte(0x09); // A/D for configuration for AD input
  
 
 if (OWTouchReset()) // Reset the 1-Wire bus
 	return 0; // Return if no devices found
 
 OWWriteByte(0xCC); // Send Skip ROM command to select single device
 //tickDelay(1);
 
 OWWriteByte(0xB4); // convert voltage

 // select the device
 if (OWTouchReset()) // Reset the 1-Wire bus
 	return 0; // Return if no devices found
 
 OWWriteByte(0xCC); // Send Skip ROM command to select single device
 
 OWWriteByte(0xB8); // Recall Memory
 OWWriteByte(0x00); // page 0 for configuration and status
 
 // select the device
 if (OWTouchReset()) // Reset the 1-Wire bus
 	return 0; // Return if no devices found
 
 OWWriteByte(0xCC); // Send Skip ROM command to select single device
 
 OWWriteByte(0xBE); // Read Scratchpad
 OWWriteByte(0x00); // 

 while (i<ONE_WIRE_BUFFER){
 	one_wire_buffer[i] = BIT6;
	i++;
	}
  
 i = 0;
 while (i<ONE_WIRE_BUFFER){
   	 WDR();
	 one_wire_buffer[i] = OWReadByte();
 	 i++;
	 }
 
 if ((getOWMessageCrc(&one_wire_buffer[0], ONE_WIRE_BUFFER-1, 0)) == one_wire_buffer[ONE_WIRE_BUFFER-1]){
 	if ((one_wire_buffer[0] & BIT6) == 0){ //if A/D bit is 0 voltage is good
 	   result = one_wire_buffer[4];
	   result = (result << 8) | one_wire_buffer[3];
	   }
    }
	
 // select the device
 if (OWTouchReset()) // Reset the 1-Wire bus
 	return 0; // Return if no devices found

 

 return result;
}

//-----------------------------------------------------------------------------
int ConvertTemperature(void)
{
 int result = 0, temp = 0;
 char i = 0;
 int one_wire_buffer[ONE_WIRE_BUFFER];

 // select the device
 if (OWTouchReset()) // Reset the 1-Wire bus
 	return 0; // Return if no devices found
 
 OWWriteByte(0xCC); // Send Skip ROM command to select single device

 OWWriteByte(0x44); // convert temperature
  
 // select the device
 if (OWTouchReset()) // Reset the 1-Wire bus
 	return 0; // Return if no devices found
 
 OWWriteByte(0xCC); // Send Skip ROM command to select single device
 
 OWWriteByte(0xB8); // Recall Memory
 OWWriteByte(0x00); // page 0 for configuration and status
 
 // select the device
 if (OWTouchReset()) // Reset the 1-Wire bus
 	return 0; // Return if no devices found
 
 OWWriteByte(0xCC); // Send Skip ROM command to select single device
 
 OWWriteByte(0xBE); // Read Scratchpad
 OWWriteByte(0x00); // 

 i = 0;
 while (i<ONE_WIRE_BUFFER){
 	WDR();
	one_wire_buffer[i] = OWReadByte();
 	i++;
	}
 
 if ((getOWMessageCrc(&one_wire_buffer[0], ONE_WIRE_BUFFER-1, 0)) == one_wire_buffer[ONE_WIRE_BUFFER-1]){
 	if ((one_wire_buffer[0] & BIT4) == 0){ //if TB bit is 0 temperature is good
 	   result = one_wire_buffer[2];
	   result = (result << 8) | one_wire_buffer[1];
	   }
 	}
	
 // select the device
 if (OWTouchReset()) // Reset the 1-Wire bus
 	return 0; // Return if no devices found

 

 return result;
}

//-----------------------------------------------------------------------------
int ConvertCurrent(void)
{
 int result = 0, temp = 0;
 char i = 0;
 int one_wire_buffer[ONE_WIRE_BUFFER];

 // select the device
 if (OWTouchReset()) // Reset the 1-Wire bus
 	return 0; // Return if no devices found
 
 OWWriteByte(0xCC); // Send Skip ROM command to select single device

 OWWriteByte(0x44); // convert temperature
  
 // select the device
 if (OWTouchReset()) // Reset the 1-Wire bus
 	return 0; // Return if no devices found
 
 OWWriteByte(0xCC); // Send Skip ROM command to select single device
 
 OWWriteByte(0xB8); // Recall Memory
 OWWriteByte(0x00); // page 0 for configuration and status
 
 // select the device
 if (OWTouchReset()) // Reset the 1-Wire bus
 	return 0; // Return if no devices found
 
 OWWriteByte(0xCC); // Send Skip ROM command to select single device
 
 OWWriteByte(0xBE); // Read Scratchpad
 OWWriteByte(0x00); // 

 i = 0;
 while (i<ONE_WIRE_BUFFER){
 	WDR();
	one_wire_buffer[i] = OWReadByte();
 	i++;
	}
 
 if ((getOWMessageCrc(&one_wire_buffer[0], ONE_WIRE_BUFFER-1, 0)) == one_wire_buffer[ONE_WIRE_BUFFER-1]){
 	result = one_wire_buffer[6];
 	result = (result << 8) | one_wire_buffer[5];
 	}
  
 // select the device
 if (OWTouchReset()) // Reset the 1-Wire bus
 	return 0; // Return if no devices found

 

 return result;
}
//-----------------------------------------------------------------------------
int ConvertOffset(void)
{
 int result = 0, temp = 0;
 char i = 0;
 int one_wire_buffer[ONE_WIRE_BUFFER];

 // select the device
 if (OWTouchReset()) // Reset the 1-Wire bus
 	return 0; // Return if no devices found
 
 OWWriteByte(0xCC); // Send Skip ROM command to select single device

 OWWriteByte(0x44); // convert temperature
  
 // select the device
 if (OWTouchReset()) // Reset the 1-Wire bus
 	return 0; // Return if no devices found
 
 OWWriteByte(0xCC); // Send Skip ROM command to select single device
 
 OWWriteByte(0xB8); // Recall Memory
 OWWriteByte(0x01); // page 1 for configuration and status
 
 // select the device
 if (OWTouchReset()) // Reset the 1-Wire bus
 	return 0; // Return if no devices found
 
 OWWriteByte(0xCC); // Send Skip ROM command to select single device
 
 OWWriteByte(0xBE); // Read Scratchpad
 OWWriteByte(0x01); // 

 i = 0;
 while (i<ONE_WIRE_BUFFER){
 	WDR();
	one_wire_buffer[i] = OWReadByte();
 	i++;
	}
 
 if ((getOWMessageCrc(&one_wire_buffer[0], ONE_WIRE_BUFFER-1, 0)) == one_wire_buffer[ONE_WIRE_BUFFER-1]){
 	result = one_wire_buffer[6];
 	result = (result << 8) | one_wire_buffer[5];
 	}
 
  // select the device
 if (OWTouchReset()) // Reset the 1-Wire bus
 	return 0; // Return if no devices found

 return result;
}


//---------------------------------------------------------------------------
// The resulting data will be in (C).
int ConvertTemperature2Ascii(int raw_data, char* result)
{
 int temp, temp1, temp2;
 
 if ((raw_data & BIT15) == 0)
 	*result = PLUS;
 else
 	*result = DASH;
	
 temp = raw_data & 0xFF00;
 temp = temp >> 8;
 temp &= ~BIT7;
 
 *(result+1) = 0x30 + ISOLATE_HUNDREDS_DIGIT(temp);
 *(result+2) = 0x30 + ISOLATE_TENS_DIGIT(temp);
 *(result+3) = 0x30 + ISOLATE_ONES_DIGIT(temp);
 
 //temp = raw_data & (BIT7 | BIT6 | BIT5 | BIT4 | BIT3);
 //temp = temp >> 3;
 //*(result+4) = temp;
 
 return 0;
}
//---------------------------------------------------------------------------
// The resulting data will be in (mV).
int ConvertVoltage2Ascii(int raw_data, char* result)
{
  int temp;
  
 temp = ISOLATE_HUNDREDS_DIGIT(raw_data);
 *(result+3) = 0x30 + ISOLATE_TENS_DIGIT(raw_data);
 *(result+4) = 0x30 + ISOLATE_ONES_DIGIT(raw_data);
 *(result+0) = 0x30 + ISOLATE_HUNDREDS_DIGIT(temp);
 *(result+1) = 0x30 + ISOLATE_TENS_DIGIT(temp);
 *(result+2) = 0x30 + ISOLATE_ONES_DIGIT(temp);
 
 return 0;
}
//---------------------------------------------------------------------------
// The resulting data will be in (mA).
int ConvertCurrent2Ascii(int raw_data, char* result)
{
 unsigned long temp, temp1;
 unsigned long divisor;
 unsigned long product;
 unsigned int itemp;
 
 if (raw_data < 0)
 	raw_data = 0;
	
 itemp = (unsigned int)(raw_data);
 
 temp = 4096 * RSENSE;  
 divisor = temp/RSENSE_MULTIPLIER;
 //divisor = 4096;
  
 product = (itemp*100);
 //product = itemp;
  
 temp = product/divisor;
 temp = temp*10;
 
 raw_data = (int)(temp);
  
 itemp = ISOLATE_HUNDREDS_DIGIT(raw_data);
 *(result+2) = 0x30 + ISOLATE_TENS_DIGIT(raw_data);
 *(result+3) = 0x30 + ISOLATE_ONES_DIGIT(raw_data);
 *(result+0) = 0x30 + ISOLATE_TENS_DIGIT(itemp);  //thousands
 *(result+1) = 0x30 + ISOLATE_ONES_DIGIT(itemp);  //hundreds
 
 return 0;
}
	

 