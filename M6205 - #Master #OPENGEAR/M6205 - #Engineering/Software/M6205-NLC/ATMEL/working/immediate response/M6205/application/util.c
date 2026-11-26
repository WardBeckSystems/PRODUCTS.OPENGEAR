/*******************************************************************************
 * FILENAME:
 *    util.c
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

#include <ioCAN128v.h>
#include <macros.h>
#include <stdio.h>
#include "util.h"
#include "common/clock.h"

/** wait for a little while */
void wait(unsigned int delay)
{
   while(delay)
   {
      WDR();
      delay--;
   }
}

/**
 * wait for the specified number of milliseconds
  */
void waitMillis(unsigned int delay)
{
   uint16 start = getTickCount();
   while (getTickCount() - start < delay)
      WDR();
}

   

/**
 *  return the bitwise inverse of the data
 */
/*Ali-Rem Start unsigned char INVERT_DATA(unsigned char data)
{
   return data ^ 0xFF;
}  //Ali-Rem End */

/**
 *  return the bitwise inverse of the data
 */
/* Ali-Rem Start unsigned int INVERT_INT_DATA(unsigned int data)
{
   return data ^ 0xFFFF;
}  //Ali-Rem End */

/**
 *  reverse the bits of a byte
 */
/*Ali-Rem Start unsigned char MIRROR(unsigned char data)
{
   unsigned char odata = 0;
   unsigned char ix;
   
   for (ix = 0; ix < 8; ix++)
   {
      odata <<= 1;
      if ((data & 0x01) != 0)
         odata |= 0x01;
      data >>= 1;
   }
   return odata;
} //Ali-Rem End */

/**********************************************/
/* static helper functions                    */
/**********************************************/

/** display an array of 8-bit register values in standard form */
void displayByteReg(uint8 *data, uint16 count, uint16 addr)
{
   uint16 ix = 0;
   uint16 last;
   while (ix < count)
   {
      // print 16 bytes per line
      last = ix + 16;
      if (last > count)
         last = count;
         
      cprintf("%04x  ", addr + ix);
      while (ix < last)
      {
         if (ix % 4 == 0)
            cprintf("  ");
         cprintf(" %02x", data[ix]);
         ix++;
      }
      cprintf("\n");
   }
}

/** display an array of 16-bit register values in standard form */
void displayWordReg(uint16 *data, uint16 count, uint16 addr)
{
   uint16 ix = 0;
   uint16 last;
   while (ix < count)
   {
      // print 8 words per line
      last = ix + 8;
      if (last > count)
         last = count;
         
      cprintf("%04x  ", addr + ix);
      while (ix < last)
      {
         if (ix % 2 == 0)
            cprintf(" ");
         cprintf(" %04x", data[ix]);
         ix++;
      }
      cprintf("\n");
   }
}

