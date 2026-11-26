/*******************************************************************************
 * FILENAME:
 *    settings.c
 *
 * PROJECT:
 *    M6205
 *
 * FILE DESCRIPTION:
 *    Provides access to user-configurable settings.
 *
 * REVISION HISTORY:
 *    Glenn Greig (26 August 2010)
 *       Created.
 ******************************************************************************/

#include <ioCAN128v.h>
#include <macros.h>

// system includes
#include <stdlib.h>
#include <stdio.h>
#include <string.h>

#include "settings.h"
#include "dboids.h"
#include "bits.h"

#include "common/eeprom.h"
#include "framework/parman.h"

// definition of DIP switch ports
#define DIP_PORT_SW1  PINA
#define DIP_PORT_SW2  PINC

// settings read from dip switch SW1
static boolean dashboardEnabled = FALSE;
static boolean dipsEnabled = FALSE;
static boolean settingsInit = FALSE;

static uint8 dipSwitch = 0;
static uint8 audioGroups = 0;
static uint8 dolbySelector = 0;
static uint8 dialnormSetting = 0;
static uint8 pcmDelaySetting = 0;
static uint8 sdoAudioSource[4];
static uint8 aesAudioSource[2];
static uint8 sdoLevelSetting = SDO_3G_A;

/*******************************************************************************
 * Functions to read settings from dip switches
 ******************************************************************************/
/**
 *  read the dip switch settings on SW1
 *  invert the pins so "ON" is high
 */
static uint8 readSW1()
{
   uint8 pin = DIP_PORT_SW1;
   return ~pin;
}

/**
 *  read the dip switch settings on SW2
 *  invert the pins so "ON" is high
 *  mask off bits[3:0] (not SW2)
 *  Note:  as of 2010-08-27, SW2 is unused.
 */
static uint8 readSW2()
{
   uint8 pin = DIP_PORT_SW2;
   return (~pin) & 0xF0;
}

/**
 *  read the audio group selection from the input on bits[1:0]
 */
static uint8 readAudioGroups(uint8 dips)
{
   uint8 groups = 0;
   if ((dips & BIT1) != 0)
      groups += 1;
   if ((dips & BIT0) != 0)
      groups += 2;
   return groups;
}

/**
 *  read the dolby selection from the input on bits[3:2]
 */
static uint8 readDolbySelector(uint8 dips)
{
   uint8 selector = 0;
   if ((dips & BIT3) != 0)
      selector += 1;
   if ((dips & BIT2) != 0)
      selector += 2;
   return selector;
}

/**
 *  read the dialnorm setting from the input on bit 5
 */
static uint8 readDialnorm(uint8 dips)
{
   return ((dips & BIT5) != 0 ? TRUE : FALSE);
}

/**
 *  read the pcm delay setting from the input on bit 4
 */
static uint8 readPcmDelay(uint8 dips)
{
   return ((dips & BIT4) != 0 ? TRUE : FALSE);
}

/*******************************************************************************
 * Functions to read and write settings to EEProm
 ******************************************************************************/

/**
 *  read the settings from EEProm
 */
static void loadSettingsFromEE(void)
{
   if (eepromReadByte(10) == 0xAA)
   {
      dialnormSetting = eepromReadByte(12) & 0x01;  // legal values 0-1
      audioGroups = eepromReadByte(13) & 0x03;      // legal values 0-3
      dolbySelector = eepromReadByte(14) & 0x03;    // legal values 0-3
      cprintf("restored settings\n");
   }
}

/**
 *  read the settings from EEProm
 */
static boolean settingsChanged(void)
{
   return eepromReadByte(10) != 0xAA ||
          dialnormSetting != eepromReadByte(12) & 0x01 ||
          audioGroups     != eepromReadByte(13) & 0x03 ||
          dolbySelector   != eepromReadByte(14) & 0x03;
}

/**
 *  write the settings to EEProm
 */
static void saveSettingsToEE(void)
{
   if (settingsChanged())
   {
      eepromWriteByte(10, 0xAA);
      eepromWriteByte(12, dialnormSetting);
      eepromWriteByte(13, audioGroups);
      eepromWriteByte(14, dolbySelector);
      cprintf("saved settings\n");
   }
}

/*******************************************************************************
 * Basic functions to manage the settings
 ******************************************************************************/
/**
 *  initialize the settings on bootup
 */
void initSettings(void)
{
   dipSwitch = readSW1();

   // switch in OFF position to enable controls
   dashboardEnabled = ((dipSwitch & BIT7) == 0 ? TRUE : FALSE);
   dipsEnabled      = ((dipSwitch & BIT6) == 0 ? TRUE : FALSE);
   
   if (dipsEnabled)
   {
      audioGroups     = readAudioGroups(dipSwitch);
      dolbySelector   = readDolbySelector(dipSwitch);
      dialnormSetting = readDialnorm(dipSwitch);
      pcmDelaySetting = readPcmDelay(dipSwitch);
   }
   else
   {
//      loadSettingsFromEE();
   }

   settingsInit = TRUE;
}

/**
 *  update the settings if the dip switches change
 */
void updateSettings(void)
{
   // update dips only if enabled
   if (dipsEnabled && !dashboardEnabled)
   {
      uint8 newval;
      dipSwitch = readSW1();
      
      newval = readAudioGroups(dipSwitch);
      if (newval != audioGroups)
      {
         audioGroups = newval;
         reportParamValue(OID_AUDIO_GROUPS);
         cprintf("audioGroups = %02x\n", audioGroups);
      }

      newval = readDolbySelector(dipSwitch);
      if (newval != dolbySelector)
      {
         dolbySelector = newval;
         reportParamValue(OID_DOLBY_AUDIO_SOURCE);
         cprintf("dolbySelector = %02x\n", dolbySelector);
      }

      newval = readDialnorm(dipSwitch);
      if (newval != dialnormSetting)
      {
         dialnormSetting = newval;
         reportParamValue(OID_DIALNORM_SELECT);
         cprintf("dialnormSetting = %02x\n", dialnormSetting);
      }

      newval = readPcmDelay(dipSwitch);
      if (newval != pcmDelaySetting)
      {
         pcmDelaySetting = newval;
         reportParamValue(OID_PCM_SELECTOR);
         cprintf("pcmDelay = %02x\n", pcmDelaySetting);
      }
   }
}

/**
 * save the current settings
 * 
 */
void saveAllSettings(void)
{
//   if (settingsInit)
//      saveSettingsToEE();
}

/*******************************************************************************
 * External get and set functions (used by Dashboard params)
 ******************************************************************************/

/**
 * return true is remote control is turned on
 */
boolean isDashboardControlEnabled()
{
   return dashboardEnabled;
}

/**
 * return the dip switch setting
 */
uint8 getDipSwitch(void)
{
   return dipSwitch;
}

/**
 * return the audio group setting
 */
int getAudioGroups(void)
{
   return audioGroups;
}

/**
 * set the audio group setting
 */
void setAudioGroups(int group)
{
   if (dashboardEnabled)
   {
      audioGroups = group;
   }
}

/**
 * return the dolby selector setting
 */
int getDolbySelector(void)
{
   return dolbySelector;
}

/**
 * set the dolby selector setting
 */
void setDolbySelector(int group)
{
   if (dashboardEnabled)
   {
      dolbySelector = group;
   }
}

/**
 * return the dialnorm setting
 */
int getDialnormSetting(void)
{
   return dialnormSetting;
}

/**
 * set the dialnorm setting
 */
void setDialnormSetting(int group)
{
   if (dashboardEnabled)
   {
      dialnormSetting = group;
   }
}

/**
 * return the PCM delay setting
 */
int getPcmDelaySetting(void)
{
   return pcmDelaySetting;
}

/**
 * set the PCM delay setting
 */
void setPcmDelaySetting(int group)
{
   if (dashboardEnabled)
   {
      pcmDelaySetting = group;
   }
}

/**
 *  return the sdo audio source for the specified group
 */
int getSdoAudioSource(int group)
{
   return sdoAudioSource[group];
}

/**
 *  set the sdo audio source for the specified group
 */
void setSdoAudioSource(int group, int val)
{
   if (group < 4)
   { 
      sdoAudioSource[group] = val; 
   }
}

/**
 *  return the AES audio source for the specified group
 */
int getAesAudioSource(int group)
{
   return aesAudioSource[group];
}

/**
 *  set the AES audio source for the specified group
 */
void setAesAudioSource(int group, int val)
{
   if (group < 4)
   { 
      aesAudioSource[group] = val; 
   }
}

/**
 *  return the sdo level
 */
int getSdoLevelSetting(void)
{
   return sdoLevelSetting;
}

/** set the sdo level */
void setSdoLevelSetting(int level)
{
   if (dashboardEnabled)
   {
      sdoLevelSetting = level;
   }
}

/**
 *  return the AES audio source encoded into a single register 
 */
uint8 getAesAudioSourceBits(void)
{
   uint8 regval = 0;
   uint8 ix;
   for (ix = 0; ix < 2; ix++)
   {
      if (aesAudioSource[ix])
         regval |= (BIT0 << (2 * ix));
   }
   return regval;
}

/** return the SDO audio source encoded into a single register */
uint8 getSdoAudioSourceBits(void)
{
   uint8 regval = 0;
   uint8 ix;
   for (ix = 0; ix < 4; ix++)
   {
      if (sdoAudioSource[ix])
         regval |= (BIT0 << (2 * ix));
   }
   return regval;
}


