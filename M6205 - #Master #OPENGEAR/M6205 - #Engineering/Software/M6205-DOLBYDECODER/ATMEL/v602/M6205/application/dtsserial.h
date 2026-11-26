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

#define GET_NLC_STATUS_OPCODE				0x49
#define SET_NLC_PRESET_OPCODE				0x4A   //NLC
#define GET_NLC_PRESET_OPCODE				0x4B
#define SET_NLC_TARGET_LEVEL_OPCODE			0x4C
#define GET_NLC_TARGET_LEVEL_OPCODE			0x4D
#define SET_NLC_USER_PARAMS_OPCODE			0x4E
#define SET_NLC_OUT_MODE_OPCODE				0x4F
#define GET_NLC_OUT_MODE_OPCODE				0x50
#define SET_NLC_AUX_OUT_MODE_OPCODE			0x51
#define GET_NLC_IN_SHORT_AVG_OPCODE			0x53
#define GET_NLC_IN_TRUE_PEAK_OPCODE			0x54 
#define GET_NLC_OUT_SHORT_AVG_OPCODE		0x55
#define GET_NLC_OUT_TRUE_PEAK_OPCODE		0x56 
#define GET_NLC_OUT_CORRECTION_OPCODE		0x57 
#define GET_NLC_OUT_COMPRESSION_OPCODE		0x58 
#define GET_NLC_AUX_IN_SHORT_AVG_OPCODE		0x59
#define GET_NLC_AUX_IN_TRUE_PEAK_OPCODE		0x5A
#define GET_NLC_AUX_OUT_SHORT_AVG_OPCODE	0x5B
#define GET_NLC_AUX_OUT_TRUE_PEAK_OPCODE	0x5C
#define GET_NLC_AUX_OUT_CORRECTION_OPCODE   0x5D
#define GET_NLC_AUX_OUT_COMPRESSION_OPCODE  0x5E

#define SET_OUTPUT_LIMITER_ENABLE_OPCODE    0x5F

#define SET_MMR_MULTIFINALLIMITERS_OPCODE	0x61

#define GET_NLC_USERPRESET_PARAMS_OPCODE	0x63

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

BOOL Get_NLC_Preset (unsigned char boardtype, unsigned char *preset);
BOOL Set_NLC_Preset(unsigned char boardtype, unsigned long preset);
BOOL Get_NLC_OutMode (unsigned char boardtype, unsigned char *mode);
BOOL Set_NLC_OutMode(unsigned char boardtype, unsigned long mode);
BOOL Get_NLC_TargetLevel (unsigned char boardtype, unsigned char preset, unsigned long* target);
BOOL Set_NLC_TargetLevel(unsigned char boardtype, unsigned char preset, long target);
BOOL Set_NLC_UserParams(unsigned char boardtype, long target);
BOOL Get_NLC_InShortAvg (unsigned char boardtype, float *shrtavg);
BOOL Get_NLC_InTruePeak (unsigned char boardtype, float *truepeak);
BOOL Get_NLC_OutShortAvg (unsigned char boardtype, float *shrtavg);
BOOL Get_NLC_OutTruePeak (unsigned char boardtype, float *truepeak);
BOOL Get_NLC_OutCorrection (unsigned char boardtype, float *ratio);
BOOL Get_NLC_OutCompression (unsigned char boardtype, float *ratio);
BOOL Set_OutputLimiter(unsigned char boardtype, unsigned long limiter);
BOOL Set_MM_EnableMultiFinalLimiter(unsigned char boardtype, unsigned char b_enable);
BOOL NLC_GetUserPresetParams(unsigned char boardtype) ;
BOOL Set_NLC_AuxOutMode(unsigned char boardtype, unsigned long mode);
BOOL Get_NLC_AuxInShortAvg (unsigned char boardtype, float *shrtavg);
BOOL Get_NLC_AuxInTruePeak (unsigned char boardtype, float *truepeak);
BOOL Get_NLC_AuxOutShortAvg (unsigned char boardtype, float *shrtavg);
BOOL Get_NLC_AuxOutTruePeak (unsigned char boardtype, float *truepeak);
BOOL Get_NLC_AuxOutCorrection (unsigned char boardtype, float *ratio);
BOOL Get_NLC_AuxOutCompression (unsigned char boardtype, float *ratio);
BOOL Get_NLC_Status (unsigned char boardtype);

void initDtsSpi(void);
char isDtsSpiReady(void);

#endif