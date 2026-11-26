#ifndef __DSTEST_H
#define __DSTEST_H

#define CMD_BUFFER_SIZE 		256
#define MAX_BUFF_SIZE           CMD_BUFFER_SIZE

#define GET_MODEL_NUMBER_OPCODE				0x01
#define GET_SERIAL_NUMBER_OPCODE			0x02
#define GET_HARDWARE_REVISION_OPCODE		0x03
#define GET_FIRMWARE_REVISION_OPCODE		0x04
#define GET_DTS_ALGORITHM_REVISION_OPCODE	0x05
#define SET_LFE_MODE_OPCODE					0x06
#define GET_LFE_MODE_OPCODE					0x07
#define SET_UPMIX_OUTPUT_MODE_OPCODE		0x08
#define GET_UPMIX_OUTPUT_MODE_OPCODE		0x09
#define SET_UPMIX_INPUT_MODE_OPCODE			0x0A
#define GET_UPMIX_INPUT_MODE_OPCODE			0x0B

typedef int BOOL;

#define TRUE	1
#define FALSE	0

/*typedef enum
{
    ANY,
    UPMIX,
} BOARD_TYPE;*/

BOOL Get_ModelNumber(unsigned char boardtype, unsigned short* modnum);
BOOL Get_SerialNumber (unsigned char boardtype, unsigned long* sernum);
BOOL Get_HardwareREV (unsigned char boardtype, unsigned char* hardrev);
BOOL Get_FirmwareREV (unsigned char boardtype, unsigned long* firmrev);
BOOL Get_DTSAlgorithmREV (unsigned char boardtype, unsigned long* dtsalg);
BOOL Get_InputMode(unsigned char boardtype, unsigned long* input);
BOOL Set_InputMode(unsigned char boardtype, unsigned long input);
BOOL Get_OutputMode(unsigned char boardtype, unsigned long* output);
BOOL Set_OutputMode(unsigned char boardtype, unsigned long output);
BOOL Get_LfeMode(unsigned char boardtype, unsigned long* lfe);
BOOL Set_LfeMode(unsigned char boardtype, unsigned long lfe);

#endif