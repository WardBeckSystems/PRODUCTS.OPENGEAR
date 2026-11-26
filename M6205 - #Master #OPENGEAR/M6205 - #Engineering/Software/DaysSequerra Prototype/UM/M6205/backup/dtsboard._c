/*******************************************************************************
 * FILENAME:
 *    dtsboard.c
 *
 * PROJECT:
 *    M6205-3G w/ DTS
 *
 * FILE DESCRIPTION:
 *    This file edfines the functions to communicate
 *    with DTS board.    
 *
 * REVISION HISTORY:
 *    Ali Sharifan (13 January 2011)
 *       Created.
 ******************************************************************************/

#include <ioCAN128v.h>
#include <macros.h>

#include "dtsboard.h"

static DtsMessage dtsMsg;
static ushort dtsSndBuf[MAXMSGLEN]; // Send Data Buffer
static ushort dtsRecBuf[MAXMSGLEN]; // receive Data Buffer

static   uint dtsBoardModelNo = 0;
static  ulong dtsBoardSerialNo = 0;
static ushort dtsBoardHardRev = 0;
static  ulong dtsBoardFirmRev = 0;
static  ulong dtsBoardAlgRev = 0;

static ushort dtsBoardUpmixLfe = 0;
static ushort dtsBoardUpmixOutMode = 0;
static ushort dtsBoardUpmixInMode = 0;
//static ushort dtsBoardUpmixLatency = 0;

const ushort uniComResCom[] =
{ 
  CMD_RES_MODEL_NUMBER,
  CMD_RES_SERIAL_NUMBER,
  CMD_RES_HARDWARE_REV,
  CMD_RES_FIRMWARE_REV,
  CMD_RES_DTS_ALGORITHM_REV,
};

const ushort uniComResLen[] = 
{ 
  2, 
  4, 
  1, 
  3, 
  3 
};
#define UNI_COM_COUNT  (sizeof(uniComResLen) / sizeof(ushort))

const ushort upComSndLen [] = 
{
  4, //set lfe
  0, //get lfe
  4, //set out mode
  0, //get out mode
  4, //set in mode
  0, //get in mode
//  4, //set latency
//  0, //get latency
};

const ushort upComResCom[] = 
{
  CMD_RES_ACK, //set lfe
  CMD_RES_LFE, //get lfe
  CMD_RES_ACK, //set out mode
  CMD_RES_OUTPUT_MODE, //get out mode
  CMD_RES_ACK, //set in mode
  CMD_RES_INPUT_MODE, //get in mode
//  CMD_RES_ACK, //set latency
//  CMD_RES_LATENCY_MODE, //get latency
};
#define UP_COM_COUNT   (sizeof(upComResCom) / sizeof(ushort))

const ushort upComResLen[] =
{
  1, //set lfe
  4, //get lfe
  1, //set out mode
  4, //get out mode
  1, //set in mode
  4, //get in mode
//  1, //set latency
//  4, //get latency
};
/******************************************************************************/
unsigned char calc_sum(unsigned char *binary_buf, int size)
{
  int acc = 0xAA; /* Prime the accumulator */

  for( ; size > 0; size -= 1) /* Accumulate the sum */
    acc += *binary_buf++;
  while(acc > 255) /* Carry? */
    acc -= 255; /* Yes. Subtract 256 & add 1 */
  
  return ~(unsigned char)acc; /* Return the sum */
}
/******************************************************************************/
/*******************************************************************************
 * NAME:
 *    extractDtsMessage
 *
 * SYNOPSYS:
 *    char extractDtsMessage(ushort *inbuf, DtsMessage *msg)
 *
 * DESCRIPTION:
 *    Extracts The Received Message And Checks for Framing Errors,
 *    Check Sum Error and Data Error
 *
 * PARAMETERS:
 * 	  *inbuf - pointer to the received buffer
 *	  *msg - pointer to the message		     
 *
 * OUTPUTS:
 *    0 = No Error
 *	  1 = Error, SL was not received
 *	  2 = Error, CR was not received
 *	  3 = Error, Header is not correct
 *	  4 = Error, Check sum is not correct
 *	  5 = Error, Board type is not correct
 *	  6 = Error, Response Command is not correct
 *
*******************************************************************************/
char extractDtsMessage(ushort *inbuf, DtsMessage *msg)
{
  ushort i;
  ushort temp = 0;
  ushort *p;
  ushort s;

  if (*(inbuf + 0) != SL)
    return 1; //SL Was Not Received
  if (*(inbuf + msg->recLen - 1) != CR)
    return 2; //CR Was Not Received
  if (*(inbuf + 1) != COMMON_HEADER)
    return 3; // 0xF0 Was Not Received

  p = inbuf + 1;
  s = msg->recLen - 3;

  if (calc_sum(p,s) != 0)
    return 4; // CheckSum Is Not Correct

  if (*(inbuf + 2) != msg->type)
    return 5; // Board Type Is Not Correct

  if (*(inbuf + 3) != msg->response)
    return 6; //Response Is Not Correct

  msg->recLen -= 6;
  msg->sndLen -= 6;

  for (i = 0; i < msg->recLen; i++)
  {
    msg->dataIn[i] = *(inbuf + 4 + i);
  }
  
  return 0;
}
/******************************************************************************/
/*******************************************************************************
 * NAME:
 *    dtsSpi
 *
 * SYNOPSYS:
 *    char dtsSpi(ushort *outbuf, ushort *inbuf, ushort outlen, ushort inlen)
 *
 * DESCRIPTION:
 *    Sends One Message to DTS Board and Receives the Response Afterwrds 
 *
 * PARAMETERS:
 *	  *outbuf - pointer to the data buffer to be send
 *	  *inbuf - pointer to the data buffer to be received
 *	  outlen - Length of the data buffer to be send
 *	  inlen - Length of the data buffer to be received
 *
 * OUTPUTS:
 *    0 = No Error
 *
*******************************************************************************/
char dtsSpi(ushort *outbuf, ushort *inbuf, ushort outlen, ushort inlen)
{
  unsigned char i,j = 0;
  unsigned char temp = 0;
  
  DTS_CLK_L;
  DTS_CS_L;

  for (j = 0; j < outlen; j++)
  {
    temp = *(outbuf + j);
    for (i = 0; i < 8; i++)
    {
      if (temp & (1 << (7 - i)))
	    DTS_DATA_OUT_1;
	  else
	    DTS_DATA_OUT_0;

	  DTS_CLK_H;
	  NOP();
	  DTS_CLK_L;
  	}
  }	

  for (j = 0; j < inlen; j++)
  {	
    temp = 0;
	for (i = 0; i < 8; i++)
	{	
	  NOP();
	  DTS_CLK_H;

	  if (DTS_DATA_IN)
	    temp |= (1 << (7-i));

	  DTS_CLK_L;
	}
	*(inbuf + j) = temp;
  }
  	
  DTS_CS_H;

  return 0;  
}
/******************************************************************************/
/*******************************************************************************
 * NAME:
 *    prepareDtsMessage
 *
 * SYNOPSYS:
 *    char prepareDtsMessage(DtsMessage *msg, ushort *outbuf)
 *
 * DESCRIPTION:
 *    Prepares the Data Buffer for a Command Message 
 *
 * PARAMETERS:
 *	  *msg - pointer to the message		     
 *	  *outbuf - pointer to the data buffer to be prpared
 *
 * OUTPUTS:
 *    0 = No Error
 *
*******************************************************************************/
char prepareDtsMessage(DtsMessage *msg, ushort *outbuf)
{
  ushort i;
  ushort *p;
  ushort s;
  
  *(outbuf + 0) = SL;
  *(outbuf + 1) = COMMON_HEADER;
  *(outbuf + 2) = msg->type;
  *(outbuf + 3) = msg->command;
  
  for (i = 0; i < msg->sndLen; i++)
  {
    *(outbuf + 4 + i) = msg->dataOut[i];
  }
  
  p = outbuf + 1;
  s = msg->sndLen + 3;
  *(outbuf + 4 + msg->sndLen) = calc_sum(p, s);
  *(outbuf + 4 + msg->sndLen + 1) = CR;

  msg->sndLen += 6;
  msg->recLen += 6;
  
  return 0;
}
/******************************************************************************/

/*******************************************************************************
 * NAME:
 *    dtsUniCommand
 *
 * SYNOPSYS:
 *    char dtsUniCommand(ushort com)
 *
 * DESCRIPTION:
 *    Sends a Universal Command and Gets the Response 
 *
 * PARAMETERS:
 * 	  com - Desired Command
 *
 * OUTPUTS:
 *    0 = No Error
 *    1 = Ivalid Command
 *    3 = Communication Error
 *    4 = Response is not Correct
 *
*******************************************************************************/
char dtsUniCommand(ushort com)
{ 
  DtsMessage *msg = &dtsMsg;
  char errorCode;
  
  if (com > UNI_COM_COUNT)
    return 1; //Command not found

  msg->type = ANYBOARD;
  msg->command = com;
  msg->response = uniComResCom[com - 1];
  msg->sndLen = 0;
  msg->recLen = uniComResLen[com - 1];
  	

  errorCode = prepareDtsMessage(msg, dtsSndBuf);
  errorCode = dtsSpi(dtsSndBuf, dtsRecBuf, msg->sndLen, msg->recLen);
  errorCode = extractDtsMessage(dtsRecBuf, msg);

  if ((errorCode >= 1) && (errorCode <= 4))
	return 3; //Communication Error

  if ((errorCode == 5) || (errorCode == 6))
    return 4; //Response Error

  if (errorCode == 0)
  {
    switch (com)
    {
      case CMD_REQ_GET_MODEL_NUMBER:
	    dtsBoardModelNo = msg->dataIn[0] * 256 + msg->dataIn[1];
	  break;
	  
	  case CMD_REQ_GET_SERIAL_NUMBER:
	    dtsBoardSerialNo = msg->dataIn[0] * 1000000 +  
						   msg->dataIn[1] * 10000 +
						   msg->dataIn[2] * 100 +
						   msg->dataIn[3];
	  break;
	  
	  case CMD_REQ_GET_HARDWARE_REV:
	    dtsBoardHardRev = msg->dataIn[0];
	  break;
	  
	  case CMD_REQ_GET_FIRMWARE_REV:
		dtsBoardFirmRev = msg->dataIn[0];
		dtsBoardFirmRev <<= 8;
		dtsBoardFirmRev |= msg->dataIn[1];
		dtsBoardFirmRev <<= 8;
		dtsBoardFirmRev |= msg->dataIn[2];
	  break;
	  
	  case CMD_REQ_GET_DTS_ALGORITHM_REV:
		dtsBoardAlgRev = msg->dataIn[0];
		dtsBoardAlgRev <<= 8;
		dtsBoardAlgRev |= msg->dataIn[1];
		dtsBoardAlgRev <<= 8;
		dtsBoardAlgRev |= msg->dataIn[2];
	  break;
	  
	  default:
		return 1; //Command  not found		
	  break;
    }
  }   
  return 0;
}
/******************************************************************************/
/**
 * Checks the Validity of the value sent for a specific command
 */

char isValueValid(ushort com, ushort val)
{
  switch (com)
  {
    case CMD_RES_ACK:
	  if ((val != DTS_ACK) || (val != DTS_NACK))
	    return 0;
	break;	 
    
	case CMD_REQ_SET_LFE:
	  if ((val != DTS_LFE_NORMAL) || (val != DTS_LFE_MUTE))
		return 0; 
	break;

	case CMD_RES_LFE:
	  if ((val != DTS_LFE_NORMAL) || (val != DTS_LFE_MUTE))
	    return 0;
	break;
	
	case CMD_REQ_SET_OUTPUT_MODE:
	  if ((val != DTS_OUTPUT_MODE_BYPASS) || (val != DTS_OUTPUT_MODE_51) || (val != DTS_OUTPUT_MODE_71))
	    return 0;
	break;	
		
	case CMD_RES_OUTPUT_MODE:
	  if ((val != DTS_OUTPUT_MODE_BYPASS) || (val != DTS_OUTPUT_MODE_51) || (val != DTS_OUTPUT_MODE_71))
	    return 0;
	break;	

	case CMD_REQ_SET_INPUT_MODE:
	  if ((val != DTS_INPUT_MODE_20) || (val != DTS_INPUT_MODE_51))
	    return 0;
	break;
		
	case CMD_RES_INPUT_MODE:
	  if ((val != DTS_INPUT_MODE_20) || (val != DTS_INPUT_MODE_51))
	    return 0;
	break;

	default:
	  return 1;
	break;
  } 
  return 1;
}
/*******************************************************************************
 * NAME:
 *   dtsUpmixCommand
 *
 * SYNOPSYS:
 *    char dtsUpmixCommand(ushort com, ushort val)
 *
 * DESCRIPTION:
 *    Sends an UpMix Command and Gets the Response
 *
 * PARAMETERS:
 * 	  com - Desired Command
 *	  val - Desired Value to be Set; for Get Commands this is ignored
 *
 * OUTPUTS:
 *    0 = No Error
 *    1 = Invalid Command
 *    2 = Invalid Value
 *    3 = Communication Error
 *    4 = Response command is not Correct
 *    5 = Card Function Error (invalid value from card)
 *    6 = Command is not acknowledged by the card
 *
*******************************************************************************/
char dtsUpmixCommand(ushort com, ushort val)
{
  DtsMessage *msg = &dtsMsg;
  char errorCode;
  
  if (com > UP_COM_COUNT)
    return 1; //Invalid Command
	
  if (!isValueValid(com, val))
    return 2; //Invalid Value

  msg->type = UPMIX_BOARD;
  msg->command = com;
  msg->response = upComResCom[com - 1];
  msg->sndLen = upComSndLen[com - 1];
  msg->recLen = upComResLen[com - 1];

  errorCode = prepareDtsMessage(msg, dtsSndBuf);
  errorCode = dtsSpi(dtsSndBuf, dtsRecBuf, msg->sndLen, msg->recLen);
  errorCode = extractDtsMessage(dtsRecBuf, msg);

  if ((errorCode >= 1) && (errorCode <= 4))
	return 3; //Communication Error
  
  if ((errorCode == 5) || (errorCode == 6))
	return 4; //Response Error

  if (!isValueValid(msg->response, msg->dataIn[msg->recLen - 1]))
    return 5; //Card Function Error 

  if (errorCode == 0)
  {
    switch (com)
    {
      case CMD_REQ_SET_LFE:
		if (msg->dataIn[0] == DTS_NACK)
		   return 6; //Not Acknowledged
	    else if (msg->dataIn[0] == DTS_ACK)
		  dtsBoardUpmixLfe = msg->dataOut[3];
	  break;

	  case CMD_REQ_GET_LFE:
	    dtsBoardUpmixLfe = msg->dataIn[3];
	  break;	
	   
	  case CMD_REQ_SET_OUTPUT_MODE:
	    if (msg->dataIn[0] == DTS_NACK)
		  return 6;
		else if (msg->dataIn[0] == DTS_ACK)
		  dtsBoardUpmixOutMode = msg->dataOut[3];
	  break;
	  	   
	  case CMD_REQ_GET_OUTPUT_MODE:
	    dtsBoardUpmixOutMode = msg->dataIn[3];
	  break;
	  	
	  case CMD_REQ_SET_INPUT_MODE:
	    if (msg->dataIn[0] == DTS_NACK)
		  return 6;
		else if (msg->dataIn[0] == DTS_ACK)
		  dtsBoardUpmixInMode = msg->dataOut[3];
	  break;
	  	   
	  case CMD_REQ_GET_INPUT_MODE:
	    dtsBoardUpmixInMode = msg->dataIn[3];
	  break;

	  default:
	    return 1; //Invalid Command
	  break;
	}
  }   
  return 0;
}
/******************************************************************************/

/**
 * Returns the Model Number of the DTS Board
 * as a 16 BIT value
 */
uint getDtsBoardModelNo(void)
{
   char errorCode = 0;
   
   errorCode = dtsUniCommand(CMD_REQ_GET_MODEL_NUMBER);
 
   if (errorCode == 0)
     return dtsBoardModelNo;
   else 
     return 0;
}

/**
 * Returns the Serial Number of the DTS Board
 * as a 32 BIT value
 */
ulong getDtsBoardSerialNo(void)
{
   char errorCode = 0;
   
   errorCode = dtsUniCommand(CMD_REQ_GET_SERIAL_NUMBER);
 
   if (errorCode == 0)
     return dtsBoardSerialNo;
   else 
     return 0;
}

/**
 * Returns the Hardware Revision of the DTS Board
 * as a 8 BIT value
 */
ushort getDtsBoardHardRev(void)
{
   char errorCode = 0;
   
   errorCode = dtsUniCommand(CMD_REQ_GET_HARDWARE_REV);
 
   if (errorCode == 0)
     return dtsBoardHardRev;
   else 
     return 0;
}

/**
 * Returns the Firmware Revision of the DTS Board
 * as a 32 BIT value :
 * dtsBoardFirmRev = 0xXXJJNNRR
 * Firmware Revision = (Major)JJ.(Minor)NN.(Release)RR
 */
ulong getDtsBoardFirmRev(void)
{
   char errorCode = 0;
   
   errorCode = dtsUniCommand(CMD_REQ_GET_FIRMWARE_REV);
 
   if (errorCode == 0)
     return dtsBoardFirmRev;
   else 
     return 0;
}

/**
 * Returns the Algorithm Revision of the DTS Board
 * as a 32 BIT value :
 * dtsBoardAlgRev = 0xXXJJNNRR
 * Algorithm Revision = (Major)JJ.(Minor)NN.(Release)RR
 */
ulong getDtsBoardAlgRev(void)
{
   char errorCode = 0;
   
   errorCode = dtsUniCommand(CMD_REQ_GET_DTS_ALGORITHM_REV);
 
   if (errorCode == 0)
     return dtsBoardAlgRev;
   else 
     return 0;
}

/**
 * Sets the Upmix LFE of the DTS Board
 */
ushort setDtsBoardUpmixLfe(ushort lfe)
{
   char errorCode = 0;
   
   errorCode = dtsUpmixCommand(CMD_REQ_SET_LFE, lfe);
 
   return errorCode;
}

/**
 * Returns the Upmix LFE of the DTS Board
 */
ushort getDtsBoardUpmixLfe(void)
{
   char errorCode = 0;
   
   errorCode = dtsUpmixCommand(CMD_REQ_GET_LFE, 0);
 
   if (errorCode == 0)
     return dtsBoardUpmixLfe;
   else 
     return 0xFF;
}

/**
 * Sets the Upmix Output Mode of the DTS Board
 */
ushort setDtsBoardUpmixOutMode(ushort mode)
{
   char errorCode = 0;
   
   errorCode = dtsUpmixCommand(CMD_REQ_SET_OUTPUT_MODE, mode);
 
   return errorCode;
}

/**
 * Returns the Upmix Output Mode of the DTS Board
 */
ushort getDtsBoardUpmixOutMode(void)
{
   char errorCode = 0;
   
   errorCode = dtsUpmixCommand(CMD_REQ_GET_OUTPUT_MODE, 0);
 
   if (errorCode == 0)
     return dtsBoardUpmixOutMode;
   else 
     return 0xFF;
}

/**
 * Sets the Upmix Input Mode of the DTS Board
 */
ushort setDtsBoardUpmixInMode(ushort mode)
{
   char errorCode = 0;
   
   errorCode = dtsUpmixCommand(CMD_REQ_SET_INPUT_MODE, mode);
 
   return errorCode;
}

/**
 * Returns the Upmix Input Mode of the DTS Board
 */
ushort getDtsBoardUpmixInMode(void)
{
   char errorCode = 0;
   
   errorCode = dtsUpmixCommand(CMD_REQ_GET_INPUT_MODE, 0);
 
   if (errorCode == 0)
     return dtsBoardUpmixOutMode;
   else 
     return 0xFF;
}

