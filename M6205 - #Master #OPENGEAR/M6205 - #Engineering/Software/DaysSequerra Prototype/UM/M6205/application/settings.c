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
//#include "dtsboard.h"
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
static uint8 dolbySelector = 0;
static uint8 dialnormSetting = 0;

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
#ifdef DTS_UPMIX
      dtsUpmixMenuState = 0;
#endif   
#ifdef DTS_MULTIMERGE
	  dtsMmMenuState = 0;
#endif   
      audioRoutingMenuState = 0;
   }
   else 
   {
#ifdef DTS_UPMIX
      dtsUpmixMenuState = 1;
#endif   
#ifdef DTS_MULTIMERGE
	  dtsMmMenuState = 1;
#endif   
	  audioRoutingMenuState = 1;	  
   }

   if (dipsEnabled)
   {
      audioGroups     = readAudioGroups(dipSwitch);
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
 * return the dialnorm setting
 */
int getDialnormSetting(void)
{
   return dialnormSetting;
} 

void setAudioRoutSave(int s)
{
   if (dashboardEnabled)
   {
      if (s == 1)
         saveRoutSettingsToEE();
   }
}   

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