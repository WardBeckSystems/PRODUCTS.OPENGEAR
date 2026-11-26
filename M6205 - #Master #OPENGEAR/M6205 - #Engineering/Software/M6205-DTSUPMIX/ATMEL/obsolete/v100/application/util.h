/*******************************************************************************
 * FILENAME:
 *    util.h
 *
 * PROJECT:
 *    M6205 3G
 *
 * FILE DESCRIPTION:
 *    This is a collection of utility functions.
 *
 * REVISION HISTORY:
 *    Glenn Greig (24 August 2010)
 *       Adapted from WBS source.
 ******************************************************************************/

#ifndef __UTIL_H
#define __UTIL_H

#include "common/types.h"

/** wait for a little while */
void wait(unsigned int delay);
/** wait for the specified number of milliseconds */
void waitMillis(unsigned int delay);
/** returns bitwise inverse of data */
unsigned char INVERT_DATA(unsigned char data);
/** returns bitwise inverse of data */
unsigned int INVERT_INT_DATA(unsigned int data);
/** display an array of 8-bit register values in standard form */
void displayByteReg(uint8 *data, uint16 count, uint16 addr);
/** display an array of 16-bit register values in standard form */
void displayWordReg(uint16 *data, uint16 count, uint16 addr);

#endif