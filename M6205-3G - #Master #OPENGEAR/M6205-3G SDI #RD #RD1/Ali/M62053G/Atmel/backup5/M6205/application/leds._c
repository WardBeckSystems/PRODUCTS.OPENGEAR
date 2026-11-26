/*******************************************************************************
 * FILENAME:
 *    leds.c
 *
 * PROJECT:
 *    M6205
 *
 * FILE DESCRIPTION:
 *    LED interface for M6205 v3.0.
 *    LEDs are controlled through the fpga registers 0x0e and 0x0f.
 *
 * REVISION HISTORY:
 *    Glenn Greig (23 August 2010)
 *       Created.
 ******************************************************************************/

#include "leds.h"
#include "altspi.h"
#include "bits.h"

static uint8 ledReg1 = 0;
static uint8 ledReg2 = 0;

// these define the bit position of each LED register
#define SDI_LED_SD   0
#define SDI_LED_HD   1
#define SDI_LED_ERR  2
#define SDI_LED_3G  10

#define AUDIO1_LED   3
#define AES1_LED     7
#define META_LED     9

#define REG2_START   8
#define LED_COUNT   12 

// these define the number of audio, AES, or spare leds
#define NUM_AUDIO_LEDS  4
#define NUM_AES_LEDS    2
#define NUM_SPARE_LEDS  2
 
/**
 *  turn the specified led register on or off
 */
static void setLedReg(uint8 index, boolean turnOn)
{
   if (index < REG2_START)
   {
      uint8 bitmask = 1 << index;
      if (turnOn)
         ledReg1 &= ~bitmask;
      else
         ledReg1 |= bitmask;
   }
   else if (index < LED_COUNT)
   {
      uint8 bitmask = 1 << (index - REG2_START);
      if (turnOn)
         ledReg2 &= ~bitmask;
      else
         ledReg2 |= bitmask;
   }
}  
 
/** initialize the led register  */ 
void initLeds(void)
{
//   ledReg1 = alteraRead(ALTERA_REG_LED_1);
//   ledReg2 = alteraRead(ALTERA_REG_LED_2);
   setAllLeds(0);
}

/** turn all the leds off or on */ 
void setAllLeds(boolean turnOn)
{
   if (turnOn)
   {
      ledReg1 = 0x00;
      ledReg2 = 0x00;
   }
   else
   {
      ledReg1 = 0xff;
      ledReg2 = 0x0f;
   }
}

/** turn the SD led on or off */ 
void setSDLed(boolean turnOn)
{
   setLedReg(SDI_LED_SD, turnOn);
}

/** turn the HD led on or off */ 
void setHDLed(boolean turnOn)
{
   setLedReg(SDI_LED_HD, turnOn);
}

/** turn the 3G led on or off */ 
void set3GLed(boolean turnOn)
{
   setLedReg(SDI_LED_3G, turnOn);
}

/** turn the ERR led on or off */ 
void setErrLed(boolean turnOn)
{
   setLedReg(SDI_LED_ERR, turnOn);
}

/** set the SD, HD and ERR leds to indicate video standard */ 
void setVidLed(uint8 vidStandard)
{
}
 
/** turn the specified audio led on or off */ 
void setAudioLed(uint8 channel, boolean turnOn)
{
   if (channel < NUM_AUDIO_LEDS)
      setLedReg(AUDIO1_LED + channel, turnOn);
}

/** turn the specified aes led on or off */ 
void setAesLed(uint8 channel, boolean turnOn)
{
   if (channel < NUM_AES_LEDS)
      setLedReg(AES1_LED + channel, turnOn);
}

/** turn the metadata led on or off */ 
void setMetaLed(boolean turnOn)
{
   setLedReg(META_LED, turnOn);
}

/** write the LED settings to the fpga */ 
void writeLedReg(void)
{
   alteraWrite(ALTERA_REG_LED_1, ledReg1);
   alteraWrite(ALTERA_REG_LED_2, ledReg2);
}


