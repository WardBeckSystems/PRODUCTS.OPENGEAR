/*******************************************************************************
 * FILENAME:
 *    cs8416.h
 *
 * PROJECT:
 *    M6205
 *
 * FILE DESCRIPTION:
 *    Serial Peripheral Interface to CS8416 audio receivers.
 *    This is based on the description provided in the CS8416 datasheet,
 *    Cirrus document DS578F3, section 12.1 SPI mode, page 33.
 *
 *    The interface supports control of any number of devices.
 *
 * REVISION HISTORY:
 *    Glenn Greig (12 August 2010)
 *       Created.
 ******************************************************************************/

#ifndef _CS8416_H
#define _CS8416_H

#include "common/types.h"

/** write an 8-bit register on the selected cs8416 device */
void cs8416Write(uint8 device, uint8 addr, uint8 data);

/** read an 8-bit register on the selected cs8416 device */
uint8 cs8416Read(uint8 device, uint8 addr);

/** enable the cs8416 devices */
void cs8416Enable(void);

/** disable the cs8416 devices */
void cs8416Disable(void);

/** reset the cs8416 devices */
void cs8416Reset(void);

/** Set up the registers on the specified device */
void cs8416Init(uint8 device);

#endif
