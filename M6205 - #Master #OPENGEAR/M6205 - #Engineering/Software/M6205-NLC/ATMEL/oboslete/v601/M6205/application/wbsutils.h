/*******************************************************************************
 * FILENAME:
 *    wbsutils.h
 *
 * PROJECT:
 *    M6205
 *
 * FILE DESCRIPTION:
 *    These are the functions added in WBS to the Project
 *
 * REVISION HISTORY:
 *    Ali Sharifan (22 December 2010)
 *       Created.
 ******************************************************************************/

#ifndef __WBSUTILS_H
#define __WBSUTILS_H

#include "common/types.h"
#include "vidinfo.h"

/** Resets the Altera according to Lock Status */
void resetIfNewLock(uint8 lockstatus);

/** Resetting and Re-initializing Serializer and Deserializer */
void serDesReset(void);

/** Checks for B2A conversion in DES and A2B in SER */
void checkConversionModes(void);

void set1001Flag(void);

void set50Flag(VidInfo *info);

void aesGroupSelect(void);

void sdiFormatSelector(VidInfo *info);

void sendUpmixIputMode(void);

void resetSerDes(void);

void serDesConflict(void);

uint8 getResetHappened(void);

void setResetHappened(uint8 val);

void resInitSer(void);

#endif