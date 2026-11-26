/*******************************************************************************
 * FILENAME:
 *    altera.h
 *
 * PROJECT:
 *    M6205
 *
 * FILE DESCRIPTION:
 *    Altera FPGA - Signal Registry Interface.
 *
 * REVISION HISTORY:
 *    Glenn Greig (24 August 2010)
 *       Created.
 *
 * TODO: this should probably be merged with altspi.c 
 ******************************************************************************/

#ifndef __ALTERA_H
#define __ALTERA_H

#include "bits.h"
#include "common/types.h"

/** simultaneous read/write of the entire signal registry */
void alteraReadWriteReg(uint8 *outbuffer, uint8* inbuffer, uint16 size);
void alteraSwapSignalReg(char *outbuff, int outsize, char* inbuff, int insize);
void alteraSwapFullReg(char *outbuff, int outsize, char* inbuff, int insize);
void alteraInitRegIO(void);

/** see if the fpga is readt to go */
uint8 isAlteraReady(void);
/** take the fpga out of reset */
void enableAltera(void);
/** put the Altera fpga in reset */
void disableAltera(void);
/** put the Altera fpga in reset for the specified delay */
void resetAltera(unsigned int delay);

#endif

