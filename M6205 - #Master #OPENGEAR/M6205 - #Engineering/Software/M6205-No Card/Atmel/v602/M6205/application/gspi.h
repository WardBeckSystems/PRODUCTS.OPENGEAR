/*******************************************************************************
 * FILENAME:
 *    gspi.h
 *
 * PROJECT:
 *    M6205
 *
 * FILE DESCRIPTION:
 *    Gennum Serial Peripheral Interface.
 *    This is based on the description of the GSPI protocol for
 *       GS2970:  datasheet section 4.20 GSPI - HOST Interface
 *       GS2962:  datasheet section 4.11 GSPI Host Interface
 *
 * REVISION HISTORY:
 *    Glenn Greig (12 August 2010)
 *       Created.
 ******************************************************************************/

#ifndef _GSPI_C
#define _GSPI_C

#include "common/types.h"

/**
 *  write a 16-bit word to the selected gspi device.
 *
 *  Params:
 *     device - device to be selected
 *     addr   - address on device
 *     data   - value to be written
 */
void gspiWrite(uint8 device, uint16 addr, uint16 data);

/**
 *  read a 16-bit word from the selected gspi device.
 *
 *  Params:
 *     device - device to be selected
 *     addr   - address on device
 *
 *  Return:
 *     value read from the specified device and address
 */
uint16 gspiRead(uint8 device, uint16 addr);

#endif
