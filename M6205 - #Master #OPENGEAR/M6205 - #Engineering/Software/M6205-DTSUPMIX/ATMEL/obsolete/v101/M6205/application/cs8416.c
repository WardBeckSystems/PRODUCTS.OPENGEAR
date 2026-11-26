/*******************************************************************************
 * FILENAME:
 *    cs8416.c
 *
 * PROJECT:
 *    M6205
 *
 * FILE DESCRIPTION:
 *    Serial Peripheral Interface to CS8416 audio receivers.
 *    This is based on the description provided in the CS8416 datasheet,
 *    Cirrus document DS578F3, section 12.1 SPI mode, page 33.
 *
 *    The interface is set up for two devices with separate CS on PORTG.
 *    It could be readily extended to multiple devices.
 *
 * REVISION HISTORY:
 *    Glenn Greig (12 August 2010)
 *       Created.
 ******************************************************************************/

#include <ioCAN128v.h>
#include <macros.h>
#include <stdio.h>

#include "cs8416.h"
#include "bits.h"
#include "util.h"
#include "common/types.h"

// reset for both chips is on PD1
#define AES_ENABLE           (PORTD |= BIT1)
#define AES_DISABLE          (PORTD &= ~BIT1)

// chip select on PORTG, active LOW
#define AES_SELECT(device)   (PORTG &= ~(selector[device]))
#define AES_DESELECT(device) (PORTG |= (selector[device]))

// device 1 on PG1, device 2 on PG0, default (device 0) does no CS
const uint8 selector[3] = { 0x00, 0x02, 0x01 };
const uint8 maxDevice = 2;

// Definition of IO pins
#define AES_SCLK_HIGH   (PORTD |= BIT3)   // SCLK on PD3
#define AES_SCLK_LOW    (PORTD &= ~BIT3)

#define AES_MOSI_HIGH   (PORTD |= BIT2)   // serial data out on PD2
#define AES_MOSI_LOW    (PORTD &= ~BIT2)

#define AES_MISO_READ_1   (PIND & BIT4)     // serial data in on PD4
#define AES_MISO_READ_2   (PINC & BIT0)

#define AES_READ_FLAG    0x21             // device tag, bit 0 high to read
#define AES_WRITE_FLAG   0x20             // device tag, bit 0 low to write

#define AES_ADDR_MASK    0x7F             // limit address to 7 bits

/**
 *  write an 8-bit value to the selected device.
 *  assumes device is selected, clock is low
 */
static void aesWriteByte(uint8 data)
{
   uint8 ix;

   // clock in data on rising edge, MSB first
   for (ix = 0; ix < 8; ix++)
   {
      if ((data & BIT7) != 0)
         AES_MOSI_HIGH;
      else
         AES_MOSI_LOW;

      data <<= 1;

      AES_SCLK_HIGH;
      AES_SCLK_LOW;
   }
}

/**
 *  read an 8-bit value from the selected device.
 *  assumes device is selected, clock is low, memory address already set
 */
static uint8 aesReadByte(uint8 device)
{
   uint8 ix;
   uint8 data = 0;

   // MSB of output is ready following trailing edge of last write cycle
   // Therefore, we should read before cycling the clock
   for (ix = 0; ix < 8; ix++)
   {
      data <<= 1;

      if (device == 1)
	  {
         if (AES_MISO_READ_1 != 0)
            data |= 0x01;
         else
            data |= 0x00;
      }
	  else if (device == 2)
	  {
         if (AES_MISO_READ_2 != 0)
            data |= 0x01;
         else
            data |= 0x00;
      }
	  
	   
      AES_SCLK_HIGH;
      AES_SCLK_LOW;
   }
   return data;
}

/**
 *  write an 8-bit register on the selected cs8416 device.
 *
 *  Params:
 *     device - device to be selected
 *     addr   - address on device
 *     data   - value to be written
 */
void cs8416Write(uint8 device, uint8 addr, uint8 data)
{
   if (device > maxDevice)
      device = 0;
      
   AES_SELECT(device);
   aesWriteByte(AES_WRITE_FLAG);
   aesWriteByte(addr & AES_ADDR_MASK);
   aesWriteByte(data);
   AES_DESELECT(device);
}

/**
 *  read an 8-bit register on the selected cs8416 device.
 *
 *  Params:
 *     device - device to be selected
 *     addr   - address on device
 *
 *  Return:
 *     value read from the specified device and address
 */
uint8 cs8416Read(uint8 device, uint8 addr)
{
   uint8 data;
   
   if (device > maxDevice)
      device = 0;

   // set the MAP (memory address pointer) using a partial write (no data)      
   AES_SELECT(device);
   aesWriteByte(AES_WRITE_FLAG);
   aesWriteByte(addr & AES_ADDR_MASK);
   AES_DESELECT(device);

   // set the read flag and start clocking in data      
   AES_SELECT(device);
   aesWriteByte(AES_READ_FLAG);
   data = aesReadByte(device);
   AES_DESELECT(device);

   return data;
}

/**
 *  enable the cs8416 devices.
 */
void cs8416Enable(void)
{
   AES_ENABLE;
}

/**
 *  disable the cs8416 devices.
 */
void cs8416Disable(void)
{
   AES_DISABLE;
}

/**
 *  reset the cs8416 devices.
 */
void cs8416Reset(void)
{
   AES_DISABLE;

 wait(3000);
 wait(3000);
 wait(3000);
 wait(3000);
 wait(3000);

   AES_ENABLE;
}

/**
 *  Set up the registers on the specified device.
 *  See datasheet starting on page 36.
 *  These values taken from original WBS code for M6205.
 */
void cs8416Init(uint8 device)
{
   cs8416Write(device, 0x00, 0x00); // reg 0 - default
   cs8416Write(device, 0x01, 0x04); // reg 1 - mute on receive error
   cs8416Write(device, 0x02, 0x0B); // reg 2 - GPO0 pass through
   cs8416Write(device, 0x03, 0xBB); // reg 3 - GPO2/1 AES PASS THROUGHS
   cs8416Write(device, 0x04, 0x80); // reg 4 - bit 7 high to run
   cs8416Write(device, 0x05, 0x80); // reg 5 - Master Mode - I2S output
   cs8416Write(device, 0x06, 0x10); // reg 6 - Error Mask
}

