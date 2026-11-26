#ifndef __DTSSERIAL_H
#define __DTSSERIAL_H

/**
 * Daughter Board Constants
 */ 
#define CMD_BUFFER_SIZE 		256
#define MAX_BUFF_SIZE           CMD_BUFFER_SIZE

/**
 * Message Framing
 */ 
#define MSG_HDR                 0xF0
#define SLASH_CHAR              0x2F
#define CARRIAGE_RETURN         0x0D

/**
 * Command Upcodes
 */ 
#define GET_MODEL_NUMBER_OPCODE				0x01   //Any Board
#define GET_SERIAL_NUMBER_OPCODE			0x02   //Any Board
#define GET_HARDWARE_REVISION_OPCODE		0x03   //Any Board
#define GET_FIRMWARE_REVISION_OPCODE		0x04   //Any Board
#define GET_DTS_ALGORITHM_REVISION_OPCODE	0x05   //Any Board
#define SET_LFE_MODE_OPCODE					0x06   //Upmix - Downmix
#define GET_LFE_MODE_OPCODE					0x07   
#define SET_OUTPUT_MODE_OPCODE				0x08   //Upmix - Multimerge
#define GET_OUTPUT_MODE_OPCODE				0x09   
#define SET_MMR_UM_LFE_CUT_OPCODE			0x37   //Multimerge
#define SET_MMR_DM_LFE_CUT_OPCODE			0x39   //Multimerge
#define SET_MMR_INPUT_SOURCE_OPCODE			0x47   //Multimerge
#define GET_MMR_MODE_OPCODE					0x3B   //Multimerge

/**
 * Board Types
 */ 
#define ANY   0
#define UPMIX 1

/**
 * Data Types
 */ 
typedef int BOOL;

#define TRUE	1
#define FALSE	0

/**
 * Function Prototypes
 */
BOOL Get_ModelNumber (unsigned char boardtype, unsigned short* modnum);
BOOL Get_SerialNumber (unsigned char boardtype, unsigned long* sernum);
BOOL Get_HardwareREV (unsigned char boardtype, unsigned int* hardrev);
BOOL Get_FirmwareREV (unsigned char boardtype, unsigned long* firmrev);
BOOL Get_DTSAlgorithmREV (unsigned char boardtype, unsigned long* dtsalg);
BOOL Get_InputMode (unsigned char boardtype, unsigned long* input);
BOOL Set_InputMode(unsigned char boardtype, unsigned long input);
BOOL Set_OutputMode (unsigned char boardtype, unsigned long output);
BOOL Get_OutputMode (unsigned char boardtype, unsigned long* output);
BOOL Set_LfeMode(unsigned char boardtype, unsigned long lfe);

BOOL Set_MMR_UM_OutputLFECutoff(unsigned char boardtype, unsigned long lfe_cuttoff);
BOOL Set_MMR_DM_OutputLFECutoff(unsigned char boardtype, unsigned long lfe_cuttoff);
BOOL Set_InputSource(unsigned char boardtype, unsigned long input_source);
BOOL Get_MMR_Mode(unsigned char baordtype, unsigned long* mode);

void initDtsSpi(void);
char isDtsSpiReady(void);

#endif