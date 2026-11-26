/*******************************************************************************
 * FILENAME:
 *    gs2962.h
 *
 * PROJECT:
 *    M6205
 *
 * FILE DESCRIPTION:
 *    Gennum Serial Peripheral Interface to GS2962 Serializer.
 *
 * REVISION HISTORY:
 *    Glenn Greig (19 August 2010)
 *       Created.
 ******************************************************************************/

#ifndef _GS2962_H
#define _GS2962_H

#include "common/types.h"
#include "vidinfo.h"

/** write a 16-bit word to the gs2962 */
void gs2962Write(uint16 addr, uint16 data);

/** read a 16-bit word from the gs2962 */
uint16 gs2962Read(uint16 addr);

/** Initialize the GS2962 registers on startup */
void gs2962Init(void);

/** Set the 3G output level and export the correct SMPTE 352M packet */
void gs2962Set3GLevel(VidInfo *info, boolean levelB);

#endif