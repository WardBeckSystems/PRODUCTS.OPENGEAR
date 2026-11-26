/*******************************************************************************
 * FILENAME:
 *    gspi.c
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

#include "gspi.h"

#include "altspi.h"
#include "bits.h"

#define GSPI_ADDR_MASK  0x0FFF         // 12 bit address
#define GSPI_READ_FLAG  0x8000         // set MSB high to read
#define GSPI_AUTO_FLAG  0x1000         // set to autoincrement addresses

// IO pins are same as ALTERA
#define GSPI_SCLK_HIGH     ALTERA_SCLK_HIGH
#define GSPI_SCLK_LOW      ALTERA_SCLK_LOW

#define GSPI_MOSI_HIGH     ALTERA_MOSI_HIGH
#define GSPI_MOSI_LOW      ALTERA_MOSI_LOW

#define GSPI_MISO_READ     ALTERA_MISO_READ

/**
 *  chip select is done by setting a register in the Altera FPGA
 */
static void gspiSelect(uint8 device)
{
   alteraWrite(ALTERA_REG_EXT_CS, device);
}

/**
 *  write a byte to the selected gspi device.
 */
static uint8 gspiWriteByte(uint8 data)
{
   uint8 ix;
   uint8 in_data = 0;
   // clock in data on rising edge, MSB first
   for (ix = 0; ix < 8; ix++)
   {
      if ((data & BIT7) != 0)
         GSPI_MOSI_HIGH;
      else
         GSPI_MOSI_LOW;

      data <<= 1;

      GSPI_SCLK_HIGH;
//      _NOP();
//      _NOP();
//      _NOP();
      GSPI_SCLK_LOW;

      in_data <<= 1;
      if (GSPI_MISO_READ != 0)
         in_data |= 0x01;
      else
         in_data |= 0x00;
   }

   return in_data;
}

/**
 *  write a 16-bit word to the selected gspi device.
 */
#include <stdio.h>
static void gspiWriteWord(uint16 data)
{
   uint8 msb = (uint8) (data >> 8);
   uint8 lsb = (uint8) data;
   uint8 msbin = gspiWriteByte(msb);
   uint8 lsbin = gspiWriteByte(lsb);
//   cprintf("wmsb = %02x, wlsb = %02x\n", msb, lsb);
}

/**
 *  read a byte from the selected gspi device.
 */
static uint8 gspiReadByte(void)
{
   uint8 ix;
   uint8 data = 0;

   // MSB of output is ready following trailing edge of last write cycle
   // Therefore, we should read before cycling the clock
   for (ix = 0; ix < 8; ix++)
   {
      data <<= 1;

      if (GSPI_MISO_READ != 0)
         data |= 0x01;
      else
         data |= 0x00;

      GSPI_SCLK_HIGH;
//      _NOP();
//      _NOP();
//      _NOP();
      GSPI_SCLK_LOW;
   }
   return data;
}

/**
 *  write a 16-bit word to the selected gspi device.
 */
static uint16 gspiReadWord(void)
{
   uint8 msb = gspiReadByte();
   uint8 lsb = gspiReadByte();
//   cprintf("msb = %02x, lsb = %02x\n", msb, lsb);
   return lsb | (((uint16) msb) << 8);
}

/**
 *  write a 16-bit word to the selected gspi device.
 *
 *  Params:
 *     device - device to be selected
 *     addr   - address on device
 *     data   - value to be written
 */
void gspiWrite(uint8 device, uint16 addr, uint16 data)
{
   // clear all control bits out of the command word
   addr = addr & GSPI_ADDR_MASK;

   gspiSelect(device);

   // clock idles low
   GSPI_SCLK_LOW;

   gspiWriteWord(addr);
   gspiWriteWord(data);

   // deselect the device
   gspiSelect(ALTERA_CS_NONE);
}

/**
 *  read a 16-bit word from the selected gspi device.
 *
 *  Params:
 *     device - device to be selected
 *     addr   - address on device
 *
 *  Return:
 *     value read from the specified device and address
 *
 *  Comment:
 *     Gennum datasheet says we must read at least 2 words
 *     using autoincrement in order to reliably read the LSB.
 *     So, we read 2 words and discard the second.
 */
uint16 gspiRead(uint8 device, uint16 addr)
{
   uint16 data;

   // clear all control bits out of the command word
   addr = addr & GSPI_ADDR_MASK;

   gspiSelect(device);

   // clock idles low
   GSPI_SCLK_LOW;

//   gspiWriteWord(addr | GSPI_READ_FLAG);
   gspiWriteWord(addr | GSPI_READ_FLAG | GSPI_AUTO_FLAG);
   data = gspiReadWord();

   // read a second work to work around Gennum bug
   gspiReadWord();

   // deselect the device
   gspiSelect(ALTERA_CS_NONE);

   return data;
}


