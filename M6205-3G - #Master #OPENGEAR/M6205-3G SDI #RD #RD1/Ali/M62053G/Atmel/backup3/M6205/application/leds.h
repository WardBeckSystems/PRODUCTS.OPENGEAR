/*******************************************************************************
 * FILENAME:
 *    leds.h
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
 
#ifndef __LEDS_H
#define __LEDS_H

#include "common/types.h"
 
#define LED_ON    1
#define LED_OFF   0

#define LED_ERR   0
#define LED_SD    1
#define LED_HD    2
#define LED_3G    3

/** initialize the led register  */ 
void initLeds(void);
/** turn all the leds off */ 
void setAllLeds(boolean turnOn);
/** turn the SD led on or off */ 
void setSDLed(boolean turnOn);
/** turn the HD led on or off */ 
void setHDLed(boolean turnOn);
/** turn the 3G led on or off */ 
void set3GLed(boolean turnOn);
/** turn the ERR led on or off */ 
void setErrLed(boolean turnOn);
/** set the SD, HD and ERR leds to indicate video standard */ 
void setVidLed(uint8 vidStandard); 
/** turn the specified audio led on or off */ 
void setAudioLed(uint8 channel, boolean turnOn);
/** turn the specified aes led on or off */ 
void setAesLed(uint8 channel, boolean turnOn);
/** turn the metadata led on or off */ 
void setMetaLed(boolean turnOn);
/** write the LED settings to the fpga */ 
void writeLedReg(void);

#endif
