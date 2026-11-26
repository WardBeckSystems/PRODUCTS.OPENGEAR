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
#include "wbseeadd.h"
#include "dtsserial.h"
#include "util.h"
#include "boardtype.h"

#include "common/eeprom.h"
#include "framework/parman.h"
#include "common/ogpdef.h"
#include "framework/menucomm.h"

// definition of DIP switch ports
#define DIP_PORT_SW1  PINA
#define DIP_PORT_SW2  PINC

// settings read from dip switch SW1
static boolean dashboardEnabled = FALSE;
static boolean dipsEnabled = FALSE;
static boolean settingsInit = FALSE;

static uint8 dipSwitch = 0;
static uint8 dipSwitch2 = 0;

static uint8 audioGroups = 0;

#ifdef DOLBY_DECODER
static uint8 dolbySelector = 0;
static uint8 dialnormSetting = 0;

static uint8 dolbyMenuState = 0;
#endif

#ifdef DTS_UPMIX
static uint8 dtsUmLfeFunc = 0;
static uint8 dtsUmInMode = 0;
static uint8 dtsUmOutMode = 0;
static uint8 dtsSelector = 0;

static uint8 dtsUpmixMenuState = 0;
static uint8 dtsUpmixMenuState2 = 0;
#endif

static uint8 audioRoutingMenuState = 0; 

#ifdef DTS_MULTIMERGE
static uint8 dtsMmOutMode = 0;
static uint8 dtsMmUmLfeCut = 2;
static uint8 dtsMmDmLfeCut = 2;
static uint8 dtsMmMode = 0;
static uint8 dtsMmLatency = 0;
static uint8 dtsMmInSource = 0;

static uint8 dtsMmMenuState = 0;
#endif

#ifdef AUDIO_SWAP
static uint8 swapCLfe = 0;
#endif

#ifdef DTS_NLC
static uint8 dtsNlcMenuState = 0;
static uint8 dtsNlcPreset = 0;
static uint8 nlcTargetLevel = 21;
static uint8 nlcOutputMode = 0;
static uint8 nlcAuxOutputMode = 0;
static uint8 nlcInShortAvg = 0;
static uint8 nlcInTruePeak = 0;
static uint8 nlcOutShortAvg = 0;
static uint8 nlcOutTruePeak = 0;
static uint8 nlcOutCorrection = 0;
static uint8 nlcOutCompression = 0;

static  uint8 nlcUserCorrectionRatio = 80;
static  uint8 nlcUserUpperThreshold = 0;
static  uint8 nlcUserLowerThreshold = 0;
static  uint8 nlcUserDeadBand = 12;
static  uint8 nlcUserNoiseFloor = 30;
static  uint8 nlcUserAttackRise = 50;
static uint16 nlcUserReleaseFall = 220;
static  uint8 nlcUserFrequencyShaping = 0;
static  uint8 nlcUserCompressorThreshold = 5;
static  uint8 nlcUserCompressorRatio = 50;    
#endif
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
#ifdef DOLBY_DECODER
static uint8 readDolbySelector(uint8 dips)
{
   uint8 selector = 0;
   if ((dips & BIT3) != 0)
      selector += 1;
   if ((dips & BIT2) != 0)
      selector += 2;
   return selector;
}
#endif

/**
 *  read the dialnorm setting from the input on bit 5
 */
#ifdef DOLBY_DECODER
static uint8 readDialnorm(uint8 dips)
{
   return ((dips & BIT5) != 0 ? TRUE : FALSE);
}
#endif

/**
 *  read the DTS Multimerge Output Mode from the dip switch on bit[2]
 */
#ifdef DTS_MULTIMERGE
static uint8 readMmOutMode(uint8 dips)
{
   return ((dips & BIT2) != 0 ? TRUE : FALSE);
}
#endif

/**
 *  read the DTS Multimerge Upmix LFE Cutoff from the dip switch on bit[3:5]
 */
#ifdef DTS_MULTIMERGE
static uint8 readMmUmLfeCut(uint8 dips)
{
   uint8 selector = 0;
   if ((dips & BIT5) != 0)
      selector += 1;
   if ((dips & BIT4) != 0)
      selector += 2;
   if ((dips & BIT3) != 0)
      selector += 4;
   
   if (selector > 5)
      selector = 5;
	  	  
   return selector;
}
#endif

/**
 *  read the DTS Multimerge Downmix LFE Cutoff from the dip switch 2 on bit[0:2]
 */
#ifdef DTS_MULTIMERGE
static uint8 readMmDmLfeCut(uint8 dips)
{
   uint8 selector = 0;
   if ((dips & BIT5) != 0)
      selector += 1;
   if ((dips & BIT6) != 0)
      selector += 2;
   if ((dips & BIT7) != 0)
      selector += 4;
   
   if (selector > 5)
      selector = 5;
	  	  
   return selector;
}
#endif

/**
 *  read the DTS Multimerge Input Source from the dip switch 2 on bit[4]
 */
#ifdef DTS_MULTIMERGE
static uint8 readMmInSource(uint8 dips)
{
   return ((dips & BIT4) != 0 ? TRUE : FALSE);
}
#endif

/**
 *  read the DTS Upmix Output Mode from the dip switch on bits[2:4]
 */
#ifdef DTS_UPMIX
static uint8 readUpmixOutMode(uint8 dips)
{
   uint8 selector = 0;
   if ((dips & BIT4) != 0)
      selector += 1;
   if ((dips & BIT3) != 0)
      selector += 2;
   if ((dips & BIT2) != 0)
      selector += 4;
	  
   return selector;
}
#endif

/**
 *  read the DTS Upmix LFE setting from the dip switch on bit 5
 */
#ifdef DTS_UPMIX
static uint8 readUpmixLfe(uint8 dips)
{
   return ((dips & BIT5) != 0 ? TRUE : FALSE);
}
#endif

/**
 *  read the DTS Upmix Input AES stream from the dip switch 2 on bits[0:1]
 */
#ifdef DTS_UPMIX
static uint8 readDtsSelector(uint8 dips)
{
   uint8 selector = 0;
   if ((dips & BIT6) != 0)
      selector += 1;
   if ((dips & BIT7) != 0)
      selector += 2;
   
   return selector;
}
#endif

/**
 * read the DTS NLC Preset from dipswitch bit[2:3]
 */
#ifdef DTS_NLC
static uint8 readDtsNlcPreset(uint8 dips)
{
   uint8 selector = 0;
   if ((dips & BIT3) != 0)
      selector += 1;
   if ((dips & BIT2) != 0)
      selector += 2;
   return selector;
}
#endif
 
/**
 * read the DTS NLC 5.1 output mode from dipswitch bit[4]
 */
#ifdef DTS_NLC
static uint8 readNlcOutputMode(uint8 dips)
{
   return ((dips & BIT4) != 0 ? TRUE : FALSE);
}
#endif

/**
 * read the DTS NLC Aux output mode from dipswitch bit[5]
 */
#ifdef DTS_NLC
static uint8 readNlcAuxOutputMode(uint8 dips)
{
   return ((dips & BIT5) != 0 ? TRUE : FALSE);
}
#endif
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
      audioGroups = eepromReadByte(AUDIO_GRP_ADD) & 0x03;    //legal values 0-3
#ifdef DOLBY_DECODER
      dialnormSetting = eepromReadByte(DIAL_NORM_ADD) & 0x01;  // legal values 0-1
      dolbySelector = eepromReadByte(DOLBY_SEL_ADD) & 0x03;    // legal values 0-3
#endif	  
#ifdef DTS_UPMIX
   	  dtsUmLfeFunc = eepromReadByte(DTS_UM_LFE_ADD) & 0x01;  //legal values 0-1
   	  dtsUmOutMode = eepromReadByte(DTS_UM_OUT_ADD) & 0x07;  //legal values 0-7
      dtsSelector = eepromReadByte(DTS_SELECT_ADD) & 0x03;   //legal values 0-3
#endif
#ifdef DTS_MULTIMERGE
      dtsMmOutMode = eepromReadByte(DTS_MM_OUT_ADD) & 0x01;  //legal values 0-1
      dtsMmUmLfeCut = eepromReadByte(DTS_MM_UM_LFE_ADD) & 0x07;
	  if (dtsMmUmLfeCut > 5)
	     dtsMmUmLfeCut = 5;							  	     //legal values 0-5
      dtsMmDmLfeCut = eepromReadByte(DTS_MM_DM_LFE_ADD) & 0x07;
	  if (dtsMmDmLfeCut > 5)
	     dtsMmDmLfeCut = 5;							  	     //legal values 0-5
	  dtsMmInSource = eepromReadByte(DTS_MM_IN_SRC_ADD) & 0x01; //legal values 0-1
#endif
#ifdef DTS_NLC
	  dtsNlcPreset = eepromReadByte(DTS_NLC_PRESET_ADD) & 0x03; //legal values 0-3
	  nlcTargetLevel = eepromReadByte(NLC_TARGET_LEVEL_ADD);
	  if (nlcTargetLevel > 40)       //legal values 0-40
	     nlcTargetLevel = 0;
	  nlcOutputMode = eepromReadByte(NLC_OUTPUT_LEVEL_ADD) & 0x01; //legal values 0-1
	  nlcAuxOutputMode = eepromReadByte(NLC_AUX_OUT_LEVEL_ADD) & 0x01; //legal values 0-1	 

   	  nlcUserCorrectionRatio = eepromReadByte(NLC_USER_COR_RATE_ADD);
   	  nlcUserUpperThreshold = eepromReadByte(NLC_USER_UP_THRSH_ADD);
   	  nlcUserLowerThreshold = eepromReadByte(NLC_USER_LO_THRSH_ADD);
   	  nlcUserDeadBand = eepromReadByte(NLC_USER_DEAD_BND_ADD);
   	  nlcUserNoiseFloor = eepromReadByte(NLC_USER_NOISE_FL_ADD);
   	  nlcUserAttackRise = eepromReadByte(NLC_USER_ATTACK_ADD);
   	  nlcUserReleaseFall = eepromReadByte(NLC_USER_RELEASE1_ADD) << 8 | eepromReadByte(NLC_USER_RELEASE2_ADD);
   	  nlcUserFrequencyShaping = eepromReadByte(NLC_USER_FREQ_SHP_ADD);
   	  nlcUserCompressorThreshold = eepromReadByte(NLC_USER_COMP_THR_ADD);
   	  nlcUserCompressorRatio = eepromReadByte(NLC_USER_COMP_RAT_ADD);

#endif	  
//	  cprintf("restored settings\n");
   }
}

/**
 *  write the audio routing settings to EEProm
 */
static void saveRoutSettingsToEE(void)
{
   eepromWriteByte(SYNC_WORD_ADD, 0xAA);
   eepromWriteByte(AUDIO_GRP_ADD, audioGroups);
//   cprintf("audio routing settings saved\n");
}

/**
 * write dolby settings to EEProm 
 */
#ifdef DOLBY_DECODER 
static void saveDolbySettingsToEE(void)
{
   eepromWriteByte(SYNC_WORD_ADD, 0xAA);
   eepromWriteByte(DIAL_NORM_ADD, dialnormSetting);
   eepromWriteByte(DOLBY_SEL_ADD, dolbySelector);
//   cprintf("dolby settings saved\n");
}
#endif

/**
 *  write the dts upmix settings to EEProm
 */
#ifdef DTS_UPMIX
static void saveDtsUpmixSettingsToEE(void)
{
   eepromWriteByte(SYNC_WORD_ADD, 0xAA);
   eepromWriteByte(DTS_UM_LFE_ADD, dtsUmLfeFunc);
   eepromWriteByte(DTS_UM_OUT_ADD, dtsUmOutMode);
   eepromWriteByte(DTS_SELECT_ADD, dtsSelector);

//   cprintf("dts upmix settings saved\n");
}
#endif

/**
 *  write the dts multimerge settings to EEProm
 */
#ifdef DTS_MULTIMERGE
static void saveDtsMmSettingsToEE(void)
{
   eepromWriteByte(SYNC_WORD_ADD, 0xAA);
   eepromWriteByte(DTS_MM_OUT_ADD, dtsMmOutMode);
   eepromWriteByte(DTS_MM_UM_LFE_ADD, dtsMmUmLfeCut);
   eepromWriteByte(DTS_MM_DM_LFE_ADD, dtsMmDmLfeCut);
   eepromWriteByte(DTS_MM_IN_SRC_ADD, dtsMmInSource);

//   cprintf("dts multimerge settings saved\n");
}
#endif

/**
 *  write the dts nlc settings to EEProm
 */
#ifdef DTS_NLC 
static void saveDtsNlcSettingsToEE(void)
{
   eepromWriteByte(SYNC_WORD_ADD, 0xAA);
   eepromWriteByte(DTS_NLC_PRESET_ADD, dtsNlcPreset);
   eepromWriteByte(NLC_TARGET_LEVEL_ADD, nlcTargetLevel);
   eepromWriteByte(NLC_OUTPUT_LEVEL_ADD, nlcOutputMode);
//   cprintf("dts nlc settings saved\n");
}
#endif

/**
 *  write the dts nlc user parameters to EEProm
 */
#ifdef DTS_NLC 
static void saveNlcUserParametersToEE(void)
{
   unsigned char temp;
   
   eepromWriteByte(SYNC_WORD_ADD, 0xAA);
   eepromWriteByte(NLC_USER_COR_RATE_ADD, nlcUserCorrectionRatio);
   eepromWriteByte(NLC_USER_UP_THRSH_ADD, nlcUserUpperThreshold);
   eepromWriteByte(NLC_USER_LO_THRSH_ADD, nlcUserLowerThreshold);
   eepromWriteByte(NLC_USER_DEAD_BND_ADD, nlcUserDeadBand);
   eepromWriteByte(NLC_USER_NOISE_FL_ADD, nlcUserNoiseFloor);
   eepromWriteByte(NLC_USER_ATTACK_ADD, nlcUserAttackRise);
   temp = nlcUserReleaseFall >> 8;
   eepromWriteByte(NLC_USER_RELEASE1_ADD, temp);
   temp = nlcUserReleaseFall & 0xFF;
   eepromWriteByte(NLC_USER_RELEASE2_ADD, temp);
   eepromWriteByte(NLC_USER_FREQ_SHP_ADD, nlcUserFrequencyShaping);
   eepromWriteByte(NLC_USER_COMP_THR_ADD, nlcUserCompressorThreshold);
   eepromWriteByte(NLC_USER_COMP_RAT_ADD, nlcUserCompressorRatio);
//   cprintf("dts nlc settings saved\n");
}
#endif
/*******************************************************************************
 * Basic functions to manage the settings
 ******************************************************************************/
/**
 *  initialize the settings on bootup
 */
void initSettings(void)
{
   dipSwitch = readSW1();
   dipSwitch2 = readSW2();

   // switch in OFF position to enable controls
   dashboardEnabled = ((dipSwitch & BIT7) == 0 ? TRUE : FALSE);
   dipsEnabled      = ((dipSwitch & BIT6) == 0 ? TRUE : FALSE);
   
   if (dashboardEnabled)
   {
#ifdef DOLBY_DECODER
      dolbyMenuState = 0;
#endif   
#ifdef DTS_UPMIX
      dtsUpmixMenuState = 0;
#endif   
#ifdef DTS_MULTIMERGE
	  dtsMmMenuState = 0;
#endif
#ifdef DTS_NLC
      dtsNlcMenuState = 0;
#endif   
      audioRoutingMenuState = 0;
   }
   else 
   {
#ifdef DOLBY_DECODER
      dolbyMenuState = 1;
#endif	  
#ifdef DTS_UPMIX
      dtsUpmixMenuState = 1;
#endif   
#ifdef DTS_MULTIMERGE
	  dtsMmMenuState = 1;
#endif 
#ifdef DTS_NLC
      dtsNlcMenuState = 1;
#endif  
	  audioRoutingMenuState = 1;	  
   }

   if (dipsEnabled)
   {
      audioGroups     = readAudioGroups(dipSwitch);
#ifdef DOLBY_DECODER
      dolbySelector   = readDolbySelector(dipSwitch);
      dialnormSetting = readDialnorm(dipSwitch);
#endif
#ifdef DTS_UPMIX
	  dtsUmOutMode	  = readUpmixOutMode(dipSwitch);
	  dtsUmLfeFunc	  = readUpmixLfe(dipSwitch); 
	  dtsSelector     = readDtsSelector(dipSwitch2);
#endif	  
#ifdef DTS_MULTIMERGE
      dtsMmOutMode    = readMmOutMode(dipSwitch);
	  dtsMmUmLfeCut   = readMmUmLfeCut(dipSwitch);
	  dtsMmDmLfeCut   = readMmDmLfeCut(dipSwitch2);
	  dtsMmInSource	  = readMmInSource(dipSwitch2);
#endif
#ifdef DTS_NLC
	  dtsNlcPreset    = readDtsNlcPreset(dipSwitch);
	  nlcOutputMode   = readNlcOutputMode(dipSwitch);
	  nlcAuxOutputMode= readNlcAuxOutputMode(dipSwitch);
#endif	  	  
   }
   else
   {
      loadSettingsFromEE(); 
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
	  dipSwitch2 = readSW2();
      
      newval = readAudioGroups(dipSwitch);
      if (newval != audioGroups)
      {
         audioGroups = newval;
         reportParamValue(OID_AUDIO_GROUPS);
//         cprintf("audioGroups = %02x\n", audioGroups);
      }

#ifdef DOLBY_DECODER
      newval = readDolbySelector(dipSwitch);
      if (newval != dolbySelector)
      {
         dolbySelector = newval;
         reportParamValue(OID_DOLBY_AUDIO_SOURCE);
//         cprintf("dolbySelector = %02x\n", dolbySelector);
      }
#endif

#ifdef DOLBY_DECODER
      newval = readDialnorm(dipSwitch);
      if (newval != dialnormSetting)
      {
         dialnormSetting = newval;
         reportParamValue(OID_DIALNORM_SELECT);
//         cprintf("dialnormSetting = %02x\n", dialnormSetting);
      }
#endif
	  
#ifdef DTS_UPMIX
      newval = readUpmixOutMode(dipSwitch);
      if (newval != dtsUmOutMode)
      {
         if (Set_OutputMode (0x01, newval))
 	     {
		    dtsUmOutMode = newval;
            reportParamValue(OID_DTS_UM_OUT_MODE);
//            cprintf("DTS Upmix Output Mode = %02x\n", dtsUmOutMode);
		 }	
      }
#endif

#ifdef DTS_UPMIX
      newval = readUpmixLfe(dipSwitch);
      if (newval != dtsUmLfeFunc)
      {
         if (Set_LfeMode (0x01, newval))
 	     {
		    dtsUmLfeFunc = newval;
            reportParamValue(OID_DTS_UM_LFE);
//            cprintf("DTS Upmix LFE = %02x\n", dtsUmLfeFunc);
		 }	
      }
#endif

#ifdef DTS_UPMIX
	  newval = readDtsSelector(dipSwitch2);
      if (newval != dtsSelector)
      {
	     dtsSelector = newval;
         reportParamValue(OID_DTS_UM_AUDIO_SOURCE);
      }
#endif

#ifdef DTS_MULTIMERGE
      newval = readMmOutMode(dipSwitch);
	  if (newval != dtsMmOutMode)
	  {
         if (Set_OutputMode (0x04, newval))
	     {
		    dtsMmOutMode = newval;
		    reportParamValue(OID_DTS_MM_OUT_MODE);
	     }		
	  }
#endif

#ifdef DTS_MULTIMERGE
      newval = readMmUmLfeCut(dipSwitch);
	  if (newval != dtsMmUmLfeCut)
	  {
         if (Set_MMR_UM_OutputLFECutoff(0x04,newval))
	     {
		    dtsMmUmLfeCut = newval;
		    reportParamValue(OID_DTS_MM_UM_LFE_CUT);
		 }	
	  }
#endif

#ifdef DTS_MULTIMERGE
      newval = readMmDmLfeCut(dipSwitch2);
	  if (newval != dtsMmDmLfeCut)
	  {
         if (Set_MMR_DM_OutputLFECutoff(0x04,newval))
	     {
		    dtsMmDmLfeCut = newval;
		    reportParamValue(OID_DTS_MM_DM_LFE_CUT);
		 }
	  }
#endif 

#ifdef DTS_MULTIMERGE
	  newval = readMmInSource(dipSwitch2);
	  if (newval != dtsMmInSource)
	  {
         if (Set_InputSource(0x04, newval))
	     {   
			dtsMmInSource = newval;
		    reportParamValue(OID_DTS_MM_IN_SOURCE);
	     }
      }		 
#endif

#ifdef DTS_NLC
      newval = readDtsNlcPreset(dipSwitch);
	  if (newval != dtsNlcPreset)
	  {
	     dtsNlcPreset = newval;
		 reportParamValue(OID_DTS_NLC_PRESET);
	  }
#endif

#ifdef DTS_NLC
      newval = readNlcOutputMode(dipSwitch);
	  if (newval != nlcOutputMode)
	  {
	     nlcOutputMode = newval;
		 reportParamValue(OID_NLC_OUTPUT_MODE);
	  }
#endif

#ifdef DTS_NLC
      newval = readNlcAuxOutputMode(dipSwitch);
	  if (newval != nlcAuxOutputMode)
	  {
	     nlcAuxOutputMode = newval;
		 reportParamValue(OID_NLC_AUX_OUT_MODE);
	  }
#endif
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
#ifdef DOLBY_DECODER
int getDolbySelector(void)
{
   return dolbySelector;
} 
#endif

/**
 * set the dolby selector setting
 */
#ifdef DOLBY_DECODER
void setDolbySelector(int group)
{
   if (dashboardEnabled)
   {
      dolbySelector = group;
   }
}
#endif

/**
 * return the dialnorm setting
 */
#ifdef DOLBY_DECODER
int getDialnormSetting(void)
{
   return dialnormSetting;
} 
#endif

/**
 * set the dialnorm setting
 */
#ifdef DOLBY_DECODER
void setDialnormSetting(int group)
{
   if (dashboardEnabled)
   {
      dialnormSetting = group;
   }
}
#endif

/*
 * saves the audio routing settings 
 */
void setAudioRoutSave(int s)
{
   if (dashboardEnabled)
   {
      if (s == 1)
         saveRoutSettingsToEE();
   }
}   

/*
 * saves dolby settings
 */
#ifdef DOLBY_DECODER 
void setDolbySave(int s)
{
   if (s == 1)
      saveDolbySettingsToEE();
}
#endif

/**
 *  return the dts lfe mode
 */
#ifdef DTS_UPMIX
int getDtsUmLfeFunc(void)
{
   return dtsUmLfeFunc;
}
#endif

/** set the dts lfe mode */
#ifdef DTS_UPMIX
void setDtsUmLfeFunc(int lfefunc)
{
   if (dashboardEnabled)
   {
      if (Set_LfeMode (0x01, lfefunc))
	     dtsUmLfeFunc = lfefunc;
   }
}
#endif

/**
 *  return the dts upmix output mode
 */
#ifdef DTS_UPMIX
int getDtsUmOutMode(void)
{
   return dtsUmOutMode;
}
#endif

/** set the dts upmix output mode */
#ifdef DTS_UPMIX
void setDtsUmOutMode(int outmode)
{
   if (dashboardEnabled)
   {
      if (Set_OutputMode (0x01, outmode))
         dtsUmOutMode = outmode;
   }
}   
#endif

/** saves upmix settings to eeprom */
#ifdef DTS_UPMIX
void setDtsUpmixSave(int s)
{
   if (dashboardEnabled)
   {
      if (s == 1)
         saveDtsUpmixSettingsToEE();
   }
}
#endif

/**
 * return the valure of dipswitch 2
 */
uint8 getSW2(void)
{
   return readSW2();
}   

/**
 * return the dts selector setting
 */
#ifdef DTS_UPMIX
int getDtsSelector(void)
{
   return dtsSelector;
} 
#endif

/**
 * set the dts selector setting
 */
#ifdef DTS_UPMIX
void setDtsSelector(int group)
{
   if (dashboardEnabled)
   {
	  dtsSelector = group;
   }
}
#endif

/**
 * return the menu state of (dashboard enabled + dts selector enabled) menu
 */
#ifdef DTS_UPMIX
uint8 getDtsUpmixMenuState(void)
{
    if ((dtsUpmixMenuState == 1) || (dtsUpmixMenuState2 == 1))
	   return OGP_MENU_HIDDEN;
	else  
	   return OGP_MENU_NORMAL;
}
#endif

/**
 * return the menu state of (dashboard disabled) menu
 */
#ifdef DTS_UPMIX
uint8 getDtsUpmixMenu2State(void)
{
    if (dtsUpmixMenuState == 0)
	   return OGP_MENU_HIDDEN;
	else 
	   return OGP_MENU_READONLY;
}
#endif

/**
 * return the menu state of (dashboard enabled + dts selector disabled) menu
 */
#ifdef DTS_UPMIX
uint8 getDtsUpmixMenu3State(void)
{
    if ((dtsUpmixMenuState == 1) || (dtsUpmixMenuState2 == 0))
	   return OGP_MENU_HIDDEN;
	else  
	   return OGP_MENU_NORMAL;
}
#endif

/**
 * return the menu state of (dashboard enabled) menu
 */
uint8 getAudioRoutingMenuState(void)
{
    if (audioRoutingMenuState == 1)
	   return OGP_MENU_HIDDEN;
	else 
	   return OGP_MENU_NORMAL;
}

/**
 * return the menu state of (dashboard disabled) menu
 */
uint8 getAudioRoutingMenu2State(void)
{
    if (audioRoutingMenuState == 0)
	   return OGP_MENU_HIDDEN;
	else 
	   return OGP_MENU_READONLY;
}

/**
 * give dts board necessary time to boot up
 * and initialize the settings of the dts board
 */
void initDtsBoard(void)
{

   wait(60000);
   wait(60000);
   wait(60000);
   wait(60000);
   wait(60000);
   wait(60000);
   wait(60000);
   wait(60000);
   wait(60000);
   wait(60000);
   wait(60000);
   wait(60000);

#ifdef DTS_UPMIX   
   Set_OutputMode (0x01, dtsUmOutMode);

   wait(60000);

   Set_LfeMode (0x01, dtsUmLfeFunc);
#endif

#ifdef DTS_MULTIMERGE
   if (!Set_OutputMode (0x04, dtsMmOutMode))
   {
      wait(60000);
      if (!Set_OutputMode (0x04, dtsMmOutMode))
         dtsMmOutMode = 0;
   }
   wait(60000);

   if (!Set_MMR_UM_OutputLFECutoff (0x04, dtsMmUmLfeCut))
      dtsMmUmLfeCut = 2;
	  
   wait(60000);
   
   if (!Set_MMR_DM_OutputLFECutoff (0x04, dtsMmDmLfeCut))
      dtsMmDmLfeCut = 2;   

   wait(60000);

   if (!Set_InputSource(0x04, dtsMmInSource))
      dtsMmInSource = 0;
#endif   
}

/**
 *  return the dts multimerge output mode
 */
#ifdef DTS_MULTIMERGE
int getDtsMmOutMode(void)
{
   return dtsMmOutMode;
}
#endif

/** set the dts multimerge output mode */
#ifdef DTS_MULTIMERGE
void setDtsMmOutMode(int outmode)
{
   if (dashboardEnabled)
   {
      if (Set_OutputMode (0x04, outmode))
         dtsMmOutMode = outmode;
   }
}   
#endif

/**
 * return the menu state of (dashboard enabled) menu
 */
#ifdef DTS_MULTIMERGE
uint8 getDtsMmMenuState(void)
{
    if (dtsMmMenuState == 1) 
	   return OGP_MENU_HIDDEN;
	else  
	   return OGP_MENU_NORMAL;
}
#endif

/**
 *  return the dts multimerge upmix lfe cut
 */
#ifdef DTS_MULTIMERGE
int getDtsMmUmLfeCut(void)
{
   return dtsMmUmLfeCut;
}
#endif

/** set the dts multimerge upmix lfe cut */
#ifdef DTS_MULTIMERGE
void setDtsMmUmLfeCut(int lfecut)
{
   if (dashboardEnabled)
   {
      if (Set_MMR_UM_OutputLFECutoff(0x04,lfecut))
	     dtsMmUmLfeCut = lfecut;
   }
}   
#endif

/**
 *  return the dts multimerge downmix lfe cut
 */
#ifdef DTS_MULTIMERGE
int getDtsMmDmLfeCut(void)
{
   return dtsMmDmLfeCut;
}
#endif

/** set the dts multimerge downmix lfe cut */
#ifdef DTS_MULTIMERGE
void setDtsMmDmLfeCut(int lfecut)
{
   if (dashboardEnabled)
   {
      if (Set_MMR_DM_OutputLFECutoff(0x04,lfecut))
         dtsMmDmLfeCut = lfecut;
   }
}   
#endif

/** saves multimerge settings to eeprom */
#ifdef DTS_MULTIMERGE
void setDtsMmSave(int s)
{
   if (dashboardEnabled)
   {
      if (s == 1)
         saveDtsMmSettingsToEE();
   }
}
#endif

/** return multimerge mode */
#ifdef DTS_MULTIMERGE
int getDtsMmMode(void)
{
   return dtsMmMode;
}
#endif

/** return multimerge latency */
#ifdef DTS_MULTIMERGE
int getDtsMmLatency(void)
{
   return dtsMmLatency;
}
#endif

/**
 * return the menu state of (dashboard disabled) menu
 */
#ifdef DTS_MULTIMERGE
uint8 getDtsMmMenu2State(void)
{
    if (dtsMmMenuState == 0)
	   return OGP_MENU_HIDDEN;
	else 
	   return OGP_MENU_READONLY;
}
#endif
/**
 * Set C/LFE Swap Status
 */
#ifdef AUDIO_SWAP
void setSwapCLfe(int clfe)
{
   if (dashboardEnabled)
   {
      swapCLfe = clfe;
   }
}   
#endif

/**
 *  return the C/LFE swap status
 */
#ifdef AUDIO_SWAP
int getSwapCLfe(void)
{
   return swapCLfe;
}
#endif

/** return dts multimerge input source */
#ifdef DTS_MULTIMERGE
int getDtsMmInSource(void)
{
   return dtsMmInSource;
}
#endif

/** set dts multimerge input mode */
#ifdef DTS_MULTIMERGE
void setDtsMmInSource(int insource)
{
   if (dashboardEnabled)
   {
      if (Set_InputSource(0x04, insource))
         dtsMmInSource = insource;
   }
}
#endif

/**
 * return the menu state of (dashboard enabled) menu
 */
#ifdef DOLBY_DECODER
uint8 getDolbyMenuState(void)
{
    if (dolbyMenuState == 1) 
	   return OGP_MENU_HIDDEN;
	else  
	   return OGP_MENU_NORMAL;
}
#endif

/**
 * return the menu state of (dashboard disabled) menu
 */
#ifdef DOLBY_DECODER
uint8 getDolbyMenu2State(void)
{
    if (dolbyMenuState == 0)
	   return OGP_MENU_HIDDEN;
	else 
	   return OGP_MENU_READONLY;
}
#endif

/** saves nlc settings to eeprom */
#ifdef DTS_NLC
void setDtsNlcSave(int s)
{
   if (dashboardEnabled)
   {
      if (s == 1)
         saveDtsNlcSettingsToEE();
   }
}
#endif

/**
 * return the menu state of (dashboard enabled) menu
 */
#ifdef DTS_NLC
uint8 getDtsNlcMenuState(void)
{
    if (dtsNlcMenuState == 1) 
	   return OGP_MENU_HIDDEN;
	else  
	   return OGP_MENU_NORMAL;
}
#endif

/**
 * return the menu state of (dashboard disabled) menu
 */
#ifdef DTS_NLC
uint8 getDtsNlcMenu2State(void)
{
   if (dtsNlcMenuState == 0)
      return OGP_MENU_HIDDEN;
   else 
	  return OGP_MENU_READONLY;
}
#endif

/**
 * return the nlc preset
 */
#ifdef DTS_NLC
int getDtsNlcPreset(void)
{
   return dtsNlcPreset;
}   
#endif

/**
 * set the nlc preset
 */
#ifdef DTS_NLC
void setDtsNlcPreset(int preset)
{
   dtsNlcPreset = preset;
}
#endif

/**
 * return the nlc target level
 */
#ifdef DTS_NLC
int getNlcTargetLevel(void)
{
   return nlcTargetLevel;
}   
#endif

/**
 * set the nlc preset
 */
#ifdef DTS_NLC
void setNlcTargetLevel(int level)
{
   nlcTargetLevel = level;
}
#endif

/**
 * return the nlc 5.1 output mode
 */
#ifdef DTS_NLC
int getNlcOutputMode(void)
{
   return nlcOutputMode;
}   
#endif

/**
 * set the nlc 5.1 output mode
 */
#ifdef DTS_NLC
void setNlcOutputMode(int mode)
{
   nlcOutputMode = mode;
}
#endif

/**
 * return the nlc aux output mode
 */
#ifdef DTS_NLC
int getNlcAuxOutputMode(void)
{
   return nlcAuxOutputMode;
}   
#endif

/**
 * set the nlc Aux output mode
 */
#ifdef DTS_NLC
void setNlcAuxOutputMode(int mode)
{
   nlcAuxOutputMode = mode;
}
#endif

/**
 * return the nlc in short average
 */
#ifdef DTS_NLC
int getNlcInShortAvg(void)
{
   return nlcInShortAvg;
}   
#endif

/**
 * return the nlc in true peak
 */
#ifdef DTS_NLC
int getNlcInTruePeak(void)
{
   return nlcInTruePeak;
}   
#endif

/**
 * return the nlc aux in short average
 */
/*#ifdef DTS_NLC
int getNlcAuxInShortAvg(void)
{
   return nlcAuxInShortAvg;
}   
#endif*/

/**
 * return the nlc aux in true peak
 */
/*#ifdef DTS_NLC
int getNlcAuxInTruePeak(void)
{
   return nlcAuxInTruePeak;
}   
#endif*/

/**
 * return the nlc out short average
 */
#ifdef DTS_NLC
int getNlcOutShortAvg(void)
{
   return nlcOutShortAvg;
}   
#endif

/**
 * return the nlc out true peak
 */
#ifdef DTS_NLC
int getNlcOutTruePeak(void)
{
   return nlcOutTruePeak;
}   
#endif

/**
 * return the nlc out correction
 */
#ifdef DTS_NLC
int getNlcOutCorrection(void)
{
   return nlcOutCorrection;
}   
#endif

/**
 * return the nlc out compression
 */
#ifdef DTS_NLC
int getNlcOutCompression(void)
{
   return nlcOutCompression;
}   
#endif

/**
 * return the nlc aux out short average
 */
/*#ifdef DTS_NLC
int getNlcAuxOutShortAvg(void)
{
   return nlcAuxOutShortAvg;
}   
#endif*/

/**
 * return the nlc aux out true peak
 */
/*#ifdef DTS_NLC
int getNlcAuxOutTruePeak(void)
{
   return nlcAuxOutTruePeak;
}   
#endif*/

/**
 * return the nlc aux out correction
 */
/*#ifdef DTS_NLC
int getNlcAuxOutCorrection(void)
{
   return nlcAuxOutCorrection;
}   
#endif*/

/**
 * return the nlc aux out compression
 */
/*#ifdef DTS_NLC
int getNlcAuxOutCompression(void)
{
   return nlcAuxOutCompression;
}   
#endif*/

/**
 * return the nlc user correction ratio
 */
#ifdef DTS_NLC
int getNlcUserCorrectionRatio(void)
{
   return nlcUserCorrectionRatio;
}   
#endif

/**
 * set the nlc User Correction ratio
 */
#ifdef DTS_NLC
void setNlcUserCorrectionRatio(int ratio)
{
   if (dashboardEnabled)
      nlcUserCorrectionRatio = ratio;
}
#endif

/**
 * return the nlc user upper threshold
 */
#ifdef DTS_NLC
int getNlcUserUpperThreshold(void)
{
   return nlcUserUpperThreshold;
}   
#endif

/**
 * set the nlc User upper threshold
 */
#ifdef DTS_NLC
void setNlcUserUpperThreshold(int threshold)
{
   if (dashboardEnabled)
      nlcUserUpperThreshold = threshold;
}
#endif

/**
 * return the nlc user lower threshold
 */
#ifdef DTS_NLC
int getNlcUserLowerThreshold(void)
{
   return nlcUserLowerThreshold;
}   
#endif

/**
 * set the nlc user lower threshold
 */
#ifdef DTS_NLC
void setNlcUserLowerThreshold(int threshold)
{
   if (dashboardEnabled)
      nlcUserLowerThreshold = threshold;
}
#endif

/**
 * return the nlc user dead band
 */
#ifdef DTS_NLC
int getNlcUserDeadBand(void)
{
   return nlcUserDeadBand;
}   
#endif

/**
 * set the nlc user dead band
 */
#ifdef DTS_NLC
void setNlcUserDeadBand(int band)
{
   if (dashboardEnabled)
      nlcUserDeadBand = band;
}
#endif

/**
 * return the nlc user noise floor
 */
#ifdef DTS_NLC
int getNlcUserNoiseFloor(void)
{
   return nlcUserNoiseFloor;
}   
#endif

/**
 * set the nlc user noise floor
 */
#ifdef DTS_NLC
void setNlcUserNoiseFloor(int floor)
{
   if (dashboardEnabled)
      nlcUserNoiseFloor = floor;
}
#endif

/**
 * return the nlc user attack/rise
 */
#ifdef DTS_NLC
int getNlcUserAttackRise(void)
{
   return nlcUserAttackRise;
}   
#endif

/**
 * set the nlc user attack rise
 */
#ifdef DTS_NLC
void setNlcUserAttackRise(int attack)
{
   if (dashboardEnabled)
      nlcUserAttackRise = attack;
}
#endif

/**
 * return the nlc user release/fall
 */
#ifdef DTS_NLC
int getNlcUserReleaseFall(void)
{
   return nlcUserReleaseFall;
}   
#endif

/**
 * set the nlc user release/fall
 */
#ifdef DTS_NLC
void setNlcUserReleaseFall(int release)
{
   if (dashboardEnabled)
      nlcUserReleaseFall = release;
}
#endif

/**
 * return the nlc user frequency shaping
 */
#ifdef DTS_NLC
int getNlcUserFrequencyShaping(void)
{
   return nlcUserFrequencyShaping;
}   
#endif

/**
 * set the nlc user frequency shaping
 */
#ifdef DTS_NLC
void setNlcUserFrequencyShaping(int shaping)
{
   if (dashboardEnabled)
      nlcUserFrequencyShaping = shaping;
}
#endif

/**
 * return the nlc user compressor threshold
 */
#ifdef DTS_NLC
int getNlcUserCompressorThreshold(void)
{
   return nlcUserCompressorThreshold;
}   
#endif

/**
 * set the nlc user compressor threshold
 */
#ifdef DTS_NLC
void setNlcUserCompressorThreshold(int threshold)
{
   if (dashboardEnabled)
      nlcUserCompressorThreshold = threshold;
}
#endif

/**
 * return the nlc user compressor ratio
 */
#ifdef DTS_NLC
int getNlcUserCompressorRatio(void)
{
   return nlcUserCompressorRatio;
}   
#endif

/**
 * set the nlc user compressor ratio
 */
#ifdef DTS_NLC
void setNlcUserCompressorRatio(int ratio)
{
   if (dashboardEnabled)
      nlcUserCompressorRatio = ratio;
}
#endif

/** saves nlc user parameters to eeprom */
#ifdef DTS_NLC
void setNlcUserSave(int s)
{
   if (dashboardEnabled)
   {
      if (s == 1)
         saveNlcUserParametersToEE();
   }
}
#endif
