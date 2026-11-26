/*******************************************************************************
 * FILENAME:
 *    gs2970.h
 *
 * PROJECT:
 *    M6205
 *
 * FILE DESCRIPTION:
 *    Gennum Serial Peripheral Interface to GS2970 Deserializer.
 *
 * REVISION HISTORY:
 *    Glenn Greig (19 August 2010)
 *       Created.
 ******************************************************************************/

#ifndef _GS2970_H
#define _GS2970_H

#include "common/types.h"
#include "vidinfo.h"

/** write a 16-bit word to the gs2970 */
void gs2970Write(uint16 addr, uint16 data);

/** read a 16-bit word from the gs2970 */
uint16 gs2970Read(uint16 addr);

/** Initialize the GS2970 registers on startup */
void gs2970Init(void);

/** read the video info into the structure provided */
void gs2970ReadVidInfo(VidInfo *info);

/** read the HD audio detect register */
uint8 gs2970ReadHDAudioDetect(void);

/** read the SD audio detect register */
uint8 gs2970ReadSDAudioDetect(void);

/** Set the 352m payload identifier to be written on conversion from B to A */
void gs2970SetPayloadID(VidInfo *info, boolean outputB);

#endif