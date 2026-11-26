#ifndef __DTSBOARD_H
#define __DTSBOARD_H

#include <ioCAN128v.h>

/**
 * Interface Pins
 */ 
#define DTS_CLK_H_LAST	  PORTB |=  (0x06)
#define DTS_CLK_L_FIRST	  PORTB &= 0xF9	

#define DTS_CS_H  		    PORTB |=  (1 << 0)
#define DTS_CS_L  		    PORTB &= ~(1 << 0)	  	

#define DTS_CLK_H			PORTB |=  (1 << 1)
#define DTS_CLK_L			PORTB &= ~(1 << 1)	

#define DTS_DATA_OUT_1      PORTB |=  (1 << 2)
#define DTS_DATA_OUT_0      PORTB &= ~(1 << 2)

#define DTS_DATA_IN		  	PINC & (1 << 2)  //FPGA in AB18 DOLBY_META_IN // FPGA out T8 AT90_FPGA2
 
/**
 * Commands
 */ 
// Universal Commands
#define CMD_REQ_GET_MODEL_NUMBER	  	  0x01 //Query the module's Model Number
#define CMD_REQ_GET_SERIAL_NUMBER	  	  0x02 //Query the module's Serial Number
#define CMD_REQ_GET_HARDWARE_REV	  	  0x03 //Query the module's Hardware Revision
#define CMD_REQ_GET_FIRMWARE_REV	  	  0x04 //Query the module's Firmware Revision
#define CMD_REQ_GET_DTS_ALGORITHM_REV 	  0x05 //Query the module's DTS Algorithm Revision

// Upmix Commands
#define CMD_REQ_SET_LFE					  0x01 //Set the LFE Mode 
#define CMD_REQ_GET_LFE					  0x02 //Query the LFE Mode 
#define CMD_REQ_SET_OUTPUT_MODE			  0x03 //Set the Upmix Output Mode
#define CMD_REQ_GET_OUTPUT_MODE			  0x04 //Query the Upmix Output Mode
#define CMD_REQ_SET_INPUT_MODE			  0x05 //Set the Upmix Input Mode
#define CMD_REQ_GET_INPUT_MODE			  0x06 //Query the Upmix Input Mode
#define CMD_REQ_SET_LATENCY_MODE		  0x07 //Set the Latency Mode 
#define CMD_REQ_GET_LATENCY_MODE		  0x08 //Query the Latency Mode 

//Responses
#define CMD_RES_ACK						  0xFE //Acknowledgement of a Command
#define CMD_RES_NACK					  0xFE //Negative Acknowledgement Return to a Command

#define CMD_RES_MODEL_NUMBER			  0x01 //Returns the Module's Model Number
#define CMD_RES_SERIAL_NUMBER			  0x02 //Returns the Module's Serial Number
#define CMD_RES_HARDWARE_REV			  0x03 //Returns the Module's Hardware Revision
#define CMD_RES_FIRMWARE_REV			  0x04 //Returns the Module's Firmware Revision
#define CMD_RES_DTS_ALGORITHM_REV		  0x05 //Returns the Module's DTS Algorithm Revision

#define CMD_RES_LFE						  0x02 //Returns the LFE Mode
#define CMD_RES_OUTPUT_MODE				  0x04 //Returns the Upmix Output Mode
#define CMD_RES_INPUT_MODE				  0x06 //Returns the Upmix input Mode
#define CMD_RES_LATENCY_MODE			  0x08 //Returns the Latency Mode

/**
 * Parameters
 */ 
#define DTS_ACK						      0xAA
#define DTS_NACK						  0xFF

#define DTS_LFE_NORMAL					  0x00
#define DTS_LFE_MUTE					  0x01
#define DTS_OUTPUT_MODE_BYPASS			  0x00
#define DTS_OUTPUT_MODE_51				  0x01
#define DTS_OUTPUT_MODE_71				  0x02
#define DTS_INPUT_MODE_20				  0x00
#define DTS_INPUT_MODE_51				  0x01

/**
 * Board Types
 */ 
#define ANYBOARD			  		  0x00
#define UPMIX_BOARD				  	  0x01

/**
 * Message Framing
 */ 
#define CR 		  					  0x0D
#define SL 							  0x2F
#define COMMON_HEADER				  0xF0

/**
 * Daughter Board Constants
 */ 
#define MAXMSGLEN			  10
#define MAXDATALEN			  4

/**
 * Data Types
 */ 
 
typedef unsigned char ushort;
typedef unsigned int  uint;
typedef unsigned long ulong;
 
typedef struct sDtsMessage
{
  ushort type;
  ushort command;
  ushort response;
  ushort dataOut[MAXDATALEN];
  ushort dataIn[MAXDATALEN];
  ushort sndLen;
  ushort recLen;
} DtsMessage;

/**
 * Function Prototypes
 */

uint getDtsBoardModelNo(void);
ulong getDtsBoardSerialNo(void);
ushort getDtsBoardHardRev(void);
ulong getDtsBoardFirmRev(void);
ulong getDtsBoardAlgRev(void);
ushort setDtsBoardUpmixLfe(ushort lfe);
ushort getDtsBoardUpmixLfe(void);
ushort setDtsBoardUpmixOutMode(ushort mode);
ushort getDtsBoardUpmixOutMode(void);
ushort setDtsBoardUpmixInMode(ushort mode);
ushort getDtsBoardUpmixInMode(void);

#endif