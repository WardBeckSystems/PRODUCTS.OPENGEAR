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
#include "altspi.h"

#include "common/eeprom.h"
#include "framework/parman.h"
#include "common/ogpdef.h"
#include "framework/menucomm.h"
#include "framework/parcomm.h"

// definition of DIP switch ports
#define DIP_PORT_SW1  PINA
#define DIP_PORT_SW2  PINC

// settings read from dip switch SW1
static boolean dashboardEnabled = FALSE;
static boolean dipsEnabled = FALSE;
static boolean settingsInit = FALSE;

static uint8 dipSwitch = 0;
static uint8 dipSwitch2 = 0;

// audio routing variables
static uint8 audioGroups = 0;
#ifdef AUDIO_SWAP
static uint8 swapCLfe = 0;
#endif
#ifdef COMP_ROUT

#define muxAes10Def 0x18
#define muxAes11Def 0x19
#define muxAes20Def 0x1A
#define muxAes21Def 0x1B
#define muxAes30Def 0x1C
#define muxAes31Def 0x1D
#define muxAes40Def 0x1E
#define muxAes41Def 0x1F
#define muxAes50Def 0x08
#define muxAes51Def 0x09
#define muxAes60Def 0x0A
#define muxAes61Def 0x0B
#define muxAes70Def 0x0C
#define muxAes71Def 0x0D
#define muxAes80Def 0x0E
#define muxAes81Def 0x0F

static uint8 muxAes1[2] = {0x18, 0x19};
static uint8 muxAes2[2] = {0x1A, 0x1B};
static uint8 muxAes3[2] = {0x1C, 0x1D};
static uint8 muxAes4[2] = {0x1E, 0x1F};
static uint8 muxAes5[2] = {0x08, 0x09};
static uint8 muxAes6[2] = {0x0A, 0x0B};
static uint8 muxAes7[2] = {0x0C, 0x0D};
static uint8 muxAes8[2] = {0x0E, 0x0F};

static uint8 muxAes1User[2] = {0x18, 0x19};
static uint8 muxAes2User[2] = {0x1A, 0x1B};
static uint8 muxAes3User[2] = {0x1C, 0x1D};
static uint8 muxAes4User[2] = {0x1E, 0x1F};
static uint8 muxAes5User[2] = {0x08, 0x09};
static uint8 muxAes6User[2] = {0x0A, 0x0B};
static uint8 muxAes7User[2] = {0x0C, 0x0D};
static uint8 muxAes8User[2] = {0x0E, 0x0F};

static uint8 defaultRoutingButton = 1;
static uint8 dboardDefaultInputs = 1;

#define dboardIn10Def 0x00
#define dboardIn11Def 0x01
#define dboardIn20Def 0x02
#define dboardIn21Def 0x03
#define dboardIn30Def 0x04
#define dboardIn31Def 0x05
#define dboardIn40Def 0x06
#define dboardIn41Def 0x07

static uint8 dboardIn1[2] = {0x00, 0x01};
static uint8 dboardIn2[2] = {0x02, 0x03};
static uint8 dboardIn3[2] = {0x04, 0x05};
static uint8 dboardIn4[2] = {0x06, 0x07};

static uint8 dboardIn1User[2] = {0x00, 0x01};
static uint8 dboardIn2User[2] = {0x02, 0x03};
static uint8 dboardIn3User[2] = {0x04, 0x05};
static uint8 dboardIn4User[2] = {0x06, 0x07};
#endif

static uint8 audioRoutingMenuState = 0; 

// dolby variables
#ifdef DOLBY_DECODER
static uint8 dolbySelector = 0;
static uint8 dialnormSetting = 0;

static uint8 dolbyMenuState = 0;
#endif

// upmix variables
#ifdef DTS_UPMIX
static uint8 dtsUmLfeFunc = 0;
static uint8 dtsUmInMode = 0;
static uint8 dtsUmOutMode = 0;
static uint8 dtsSelector = 0;
static uint8 dtsUmOutLimiter = 1;

static uint8 dtsUpmixMenuState = 0;
static uint8 dtsUpmixMenuState2 = 0;
#endif

// multimerge variables
#ifdef DTS_MULTIMERGE
static uint8 dtsMmOutMode = 0;
static uint8 dtsMmUmLfeCut = 2;
static uint8 dtsMmDmLfeCut = 2;
static uint8 dtsMmMode = 0;
static uint8 dtsMmLatency = 0;
static uint8 dtsMmInSource = 0;
static uint8 dtsMmOutLimiter = 1;

static uint8 dtsMmMenuState = 0;
#endif

//nlc variables
#ifdef DTS_NLC
static uint8 dtsNlcMenuState = 0;
static uint8 dtsNlcPreset = 0;
static uint8 nlcTargetLevel = 16;
static uint8 nlcOutputMode = 0;
static uint8 nlcAuxOutputMode = 0;
static float nlcInShortAvg = 0;
static float nlcInTruePeak = 0;
static float nlcOutShortAvg = 0;
static float nlcOutTruePeak = 0;
static float nlcOutCorrection = 0;
static float nlcOutCompression = 0;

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

static  uint8 nlcCorrectionRatio = 80;
static  uint8 nlcUpperThreshold = 0;
static  uint8 nlcLowerThreshold = 0;
static  uint8 nlcDeadBand = 12;
static  uint8 nlcNoiseFloor = 30;
static  uint8 nlcAttackRise = 50;
static uint16 nlcReleaseFall = 220;
static  uint8 nlcFrequencyShaping = 0;
static  uint8 nlcCompressorThreshold = 5;
static  uint8 nlcCompressorRatio = 50;    

#define nlcLightCorrectionRatio 	   		  80
#define nlcLightUpperThreshold 				  0
#define nlcLightLowerThreshold 				  0
#define nlcLightDeadBand 					  12
#define nlcLightNoiseFloor 					  30
#define nlcLightAttackRise 					  50
#define nlcLightReleaseFall 				  220
#define nlcLightFrequencyShaping 			  0
#define nlcLightCompressorThreshold 		  5
#define nlcLightCompressorRatio 			  50
    
#define nlcMediumCorrectionRatio  	   		  95
#define nlcMediumUpperThreshold 			  0
#define nlcMediumLowerThreshold 			  0
#define nlcMediumDeadBand 					  8
#define nlcMediumNoiseFloor 				  30
#define nlcMediumAttackRise 				  30
#define nlcMediumReleaseFall 				  120
#define nlcMediumFrequencyShaping 			  0
#define nlcMediumCompressorThreshold 		  5
#define nlcMediumCompressorRatio 			  50

#define nlcAggressiveCorrectionRatio   		  100
#define nlcAggressiveUpperThreshold 		  0
#define nlcAggressiveLowerThreshold 		  0
#define nlcAggressiveDeadBand 				  2
#define nlcAggressiveNoiseFloor 			  30
#define nlcAggressiveAttackRise 			  15
#define nlcAggressiveReleaseFall 			  60
#define nlcAggressiveFrequencyShaping 		  0
#define nlcAggressiveCompressorThreshold 	  3
#define nlcAggressiveCompressorRatio 	  	  80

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
 * read the DTS NLC Preset from dipswitch bit[3:4]
 */
#ifdef DTS_NLC
static uint8 readDtsNlcPreset(uint8 dips)
{
   uint8 selector = 0;
   if ((dips & BIT4) != 0)
      selector += 1;
   if ((dips & BIT3) != 0)
      selector += 2;
 
//only add for demo start
//   if ((selector == 0)|| (selector == 3))
//      selector = 2;
//only add for demo end
  
   return selector;
}
#endif
 
/**
 * read the DTS NLC 5.1 output mode from dipswitch bit[2]
 */
#ifdef DTS_NLC
static uint8 readNlcOutputMode(uint8 dips)
{
   return ((dips & BIT2) != 0 ? TRUE : FALSE);
}
#endif

/**
 *  read the DTS NLC Target level from the dip switch 2 on bit[0:3]
 */
#ifdef DTS_NLC
static uint8 readNlcTargetLevel(uint8 dips)
{
   uint8 selector = 0;
   if ((dips & BIT4) != 0)
      selector += 1;
   if ((dips & BIT5) != 0)
      selector += 2;
   if ((dips & BIT6) != 0)
      selector += 4;
   if ((dips & BIT7) != 0)
      selector += 8;
   
   selector += 5;   
	  	  
   return selector;
}
#endif
/*******************************************************************************
 * Functions to read and write settings to EEProm
 ******************************************************************************/

/**
 * read audio routing, dboard input routing and user parameters from EEProm
 */
static void loadUserSettingsFromEE(void)
{
   if (eepromReadByte(10) == 0xAA)
   {
#ifdef COMP_ROUT
      muxAes1User[0] = eepromReadByte(MUX_AES_1_L_ADD);
      if (muxAes1User[0] > 0x1F)
//      if ((muxAes1User[0] > 0x1F) || ((muxAes1User[0] < 0x1F) && (muxAes1User[0] > 0x0F))) 
	     muxAes1User[0] = 0x18;   
   	  muxAes1User[1] = eepromReadByte(MUX_AES_1_R_ADD); 
	  if (muxAes1User[1] > 0x1F)
//      if ((muxAes1User[1] > 0x1F) || ((muxAes1User[1] < 0x1F) && (muxAes1User[1] > 0x0F))) 
	     muxAes1User[1] = 0x19;   
   	  muxAes2User[0] = eepromReadByte(MUX_AES_2_L_ADD); 
	  if (muxAes2User[0] > 0x1F)
//      if ((muxAes2User[0] > 0x1F) || ((muxAes2User[0] < 0x1F) && (muxAes2User[0] > 0x0F))) 
	     muxAes2User[0] = 0x1A;   
   	  muxAes2User[1] = eepromReadByte(MUX_AES_2_R_ADD); 
	  if (muxAes2User[1] > 0x1F)
//      if ((muxAes2User[1] > 0x1F) || ((muxAes2User[1] < 0x1F) && (muxAes2User[1] > 0x0F))) 
	     muxAes2User[1] = 0x1B;   
   	  muxAes3User[0] = eepromReadByte(MUX_AES_3_L_ADD); 
	  if (muxAes3User[0] > 0x1F)
//      if ((muxAes3User[0] > 0x1F) || ((muxAes3User[0] < 0x1F) && (muxAes3User[0] > 0x0F))) 
	     muxAes3User[0] = 0x1C;   
   	  muxAes3User[1] = eepromReadByte(MUX_AES_3_R_ADD); 
	  if (muxAes3User[1] > 0x1F)
//      if ((muxAes3User[1] > 0x1F) || ((muxAes3User[1] < 0x1F) && (muxAes3User[1] > 0x0F))) 
	     muxAes3User[1] = 0x1D;   
   	  muxAes4User[0] = eepromReadByte(MUX_AES_4_L_ADD); 
	  if (muxAes4User[0] > 0x1F)
//      if ((muxAes4User[0] > 0x1F) || ((muxAes4User[0] < 0x1F) && (muxAes4User[0] > 0x0F))) 
	     muxAes4User[0] = 0x1E;
#ifdef DTS_NLC		 
	  if (muxAes4User[0] == 0x1E)
		 muxAes4User[0] = 0x06;
#endif		 
   	  muxAes4User[1] = eepromReadByte(MUX_AES_4_R_ADD); 
	  if (muxAes4User[1] > 0x1F)
//      if ((muxAes4User[1] > 0x1F) || ((muxAes4User[1] < 0x1F) && (muxAes4User[1] > 0x0F))) 
	     muxAes4User[1] = 0x1F;   
#ifdef DTS_NLC		 
	  if (muxAes4User[1] == 0x1F)
		 muxAes4User[1] = 0x07;
#endif		 
   	  muxAes5User[0] = eepromReadByte(MUX_AES_5_L_ADD); 
	  if (muxAes5User[0] > 0x1F)
//      if ((muxAes5User[0] > 0x1F) || ((muxAes5User[0] < 0x1F) && (muxAes5User[0] > 0x0F))) 
	     muxAes5User[0] = 0x08;   
   	  muxAes5User[1] = eepromReadByte(MUX_AES_5_R_ADD); 
	  if (muxAes5User[1] > 0x1F)
//      if ((muxAes5User[1] > 0x1F) || ((muxAes5User[1] < 0x1F) && (muxAes5User[1] > 0x0F))) 
	     muxAes5User[1] = 0x09;   
   	  muxAes6User[0] = eepromReadByte(MUX_AES_6_L_ADD); 
	  if (muxAes6User[0] > 0x1F)
//      if ((muxAes6User[0] > 0x1F) || ((muxAes6User[0] < 0x1F) && (muxAes6User[0] > 0x0F))) 
	     muxAes6User[0] = 0x0A;   
   	  muxAes6User[1] = eepromReadByte(MUX_AES_6_R_ADD); 
	  if (muxAes6User[1] > 0x1F)
//      if ((muxAes6User[1] > 0x1F) || ((muxAes6User[1] < 0x1F) && (muxAes6User[1] > 0x0F))) 
	     muxAes6User[1] = 0x0B;   
   	  muxAes7User[0] = eepromReadByte(MUX_AES_7_L_ADD); 
	  if (muxAes7User[0] > 0x1F)
//      if ((muxAes7User[0] > 0x1F) || ((muxAes7User[0] < 0x1F) && (muxAes7User[0] > 0x0F))) 
	     muxAes7User[0] = 0x0C;   
   	  muxAes7User[1] = eepromReadByte(MUX_AES_7_R_ADD); 
	  if (muxAes7User[1] > 0x1F)
//      if ((muxAes7User[1] > 0x1F) || ((muxAes7User[1] < 0x1F) && (muxAes7User[1] > 0x0F))) 
	     muxAes7User[1] = 0x0D;   
   	  muxAes8User[0] = eepromReadByte(MUX_AES_8_L_ADD); 
	  if (muxAes8User[0] > 0x1F)
//      if ((muxAes8User[0] > 0x1F) || ((muxAes8User[0] < 0x1F) && (muxAes8User[0] > 0x0F))) 
	     muxAes8User[0] = 0x0E;   
   	  muxAes8User[1] = eepromReadByte(MUX_AES_8_R_ADD); 
	  if (muxAes8User[1] > 0x1F)
//      if ((muxAes8User[1] > 0x1F) || ((muxAes8User[1] < 0x1F) && (muxAes8User[1] > 0x0F))) 
	     muxAes8User[1] = 0x0F; 

	  dboardIn1User[0] = eepromReadByte(DB_IN_1_L_ADD);
//	  if (((dboardIn1User[0] > 0x13) && (dboardIn1User[0] < 0x28)) || (dboardIn1User[0] > 0x2B))  
	  if (dboardIn1User[0] > 0x17)  
//	  if (dboardIn1User[0] > 0x0F)  
	     dboardIn1User[0] = 0x00;
   	  dboardIn1User[1] = eepromReadByte(DB_IN_1_R_ADD);
//	  if (((dboardIn1User[1] > 0x13) && (dboardIn1User[1] < 0x28)) || (dboardIn1User[1] > 0x2B))  
	  if (dboardIn1User[1] > 0x17)  
//	  if (dboardIn1User[1] > 0x0F)  
	     dboardIn1User[1] = 0x01;
  	  dboardIn2User[0] = eepromReadByte(DB_IN_2_L_ADD);
//	  if (((dboardIn2User[0] > 0x13) && (dboardIn2User[0] < 0x28)) || (dboardIn2User[0] > 0x2B))  
	  if (dboardIn2User[0] > 0x17)  
//	  if (dboardIn2User[0] > 0x0F)  
	     dboardIn2User[0] = 0x02;
   	  dboardIn2User[1] = eepromReadByte(DB_IN_2_R_ADD);
//	  if (((dboardIn2User[1] > 0x13) && (dboardIn2User[1] < 0x28)) || (dboardIn2User[1] > 0x2B))  
	  if (dboardIn2User[1] > 0x17)  
//	  if (dboardIn2User[1] > 0x0F)  
	     dboardIn2User[1] = 0x03;
   	  dboardIn3User[0] = eepromReadByte(DB_IN_3_L_ADD);
//	  if (((dboardIn3User[0] > 0x13) && (dboardIn3User[0] < 0x28)) || (dboardIn3User[0] > 0x2B))  
	  if (dboardIn3User[0] > 0x17)  
//	  if (dboardIn3User[0] > 0x0F)  
	     dboardIn3User[0] = 0x04;
   	  dboardIn3User[1] = eepromReadByte(DB_IN_3_R_ADD);
//	  if (((dboardIn3User[1] > 0x13) && (dboardIn3User[1] < 0x28)) || (dboardIn3User[1] > 0x2B))  
	  if (dboardIn3User[1] > 0x17)  
//	  if (dboardIn3User[1] > 0x0F)  
	     dboardIn3User[1] = 0x05;
	  dboardIn4User[0] = eepromReadByte(DB_IN_4_L_ADD);
//	  if (((dboardIn4User[0] > 0x13) && (dboardIn4User[0] < 0x28)) || (dboardIn4User[0] > 0x2B))  
	  if (dboardIn4User[0] > 0x17)  
//	  if (dboardIn4User[0] > 0x0F)  
	     dboardIn4User[0] = 0x06;
   	  dboardIn4User[1] = eepromReadByte(DB_IN_4_R_ADD);
//	  if (((dboardIn4User[1] > 0x13) && (dboardIn4User[1] < 0x28)) || (dboardIn4User[1] > 0x2B))  
	  if (dboardIn4User[1] > 0x17)  
//	  if (dboardIn4User[1] > 0x0F)  
	     dboardIn4User[1] = 0x07;
#endif
#ifdef DTS_NLC
   	  nlcUserCorrectionRatio = eepromReadByte(NLC_USER_COR_RATE_ADD);
   	  if (nlcUserCorrectionRatio > 100)
	     nlcUserCorrectionRatio = 80;
	  nlcUserUpperThreshold = eepromReadByte(NLC_USER_UP_THRSH_ADD);
	  if (nlcUserUpperThreshold > 20)
	     nlcUserUpperThreshold = 0;
   	  nlcUserLowerThreshold = eepromReadByte(NLC_USER_LO_THRSH_ADD);
	  if (nlcUserLowerThreshold > 20)
	     nlcUserLowerThreshold = 0;
   	  nlcUserDeadBand = eepromReadByte(NLC_USER_DEAD_BND_ADD);
	  if (nlcUserDeadBand > 20)
	     nlcUserDeadBand = 12;
   	  nlcUserNoiseFloor = eepromReadByte(NLC_USER_NOISE_FL_ADD);
	  if (nlcUserNoiseFloor > 60)
	     nlcUserNoiseFloor = 30;
   	  nlcUserAttackRise = eepromReadByte(NLC_USER_ATTACK_ADD);
   	  if ((nlcUserAttackRise > 150) || (nlcUserAttackRise < 5))
	     nlcUserAttackRise = 50;
	  nlcUserReleaseFall = eepromReadByte(NLC_USER_RELEASE1_ADD) << 8 | eepromReadByte(NLC_USER_RELEASE2_ADD);
   	  if ((nlcUserReleaseFall > 500) || (nlcUserReleaseFall < 20))
	     nlcUserReleaseFall = 220;
	  nlcUserFrequencyShaping = eepromReadByte(NLC_USER_FREQ_SHP_ADD);
	  if (nlcUserFrequencyShaping > 100)
	     nlcUserFrequencyShaping = 0;
   	  nlcUserCompressorThreshold = eepromReadByte(NLC_USER_COMP_THR_ADD);
	  if (nlcUserCompressorThreshold > 16)
	     nlcUserCompressorThreshold = 5;
   	  nlcUserCompressorRatio = eepromReadByte(NLC_USER_COMP_RAT_ADD);
	  if (nlcUserCompressorRatio > 100)
	     nlcUserCompressorRatio = 50;
#endif
   }
   else //Set everything to default
   {
#ifdef COMP_ROUT
	  muxAes1User[0] = 0x18;   
      muxAes1User[1] = 0x19;   
	  muxAes2User[0] = 0x1A;   
	  muxAes2User[1] = 0x1B;   
	  muxAes3User[0] = 0x1C;   
	  muxAes3User[1] = 0x1D;   
	  muxAes4User[0] = 0x1E;
#ifdef DTS_NLC		 
	  muxAes4User[0] = 0x06;
#endif		 
	  muxAes4User[1] = 0x1F;   
#ifdef DTS_NLC		 
	  muxAes4User[1] = 0x07;
#endif		 
	  muxAes5User[0] = 0x08;   
	  muxAes5User[1] = 0x09;   
	  muxAes6User[0] = 0x0A;   
	  muxAes6User[1] = 0x0B;   
	  muxAes7User[0] = 0x0C;   
	  muxAes7User[1] = 0x0D;   
	  muxAes8User[0] = 0x0E;   
	  muxAes8User[1] = 0x0F; 

	  dboardIn1User[0] = 0x00;
	  dboardIn1User[1] = 0x01;
	  dboardIn2User[0] = 0x02;
	  dboardIn2User[1] = 0x03;
	  dboardIn3User[0] = 0x04;
	  dboardIn3User[1] = 0x05;
	  dboardIn4User[0] = 0x06;
	  dboardIn4User[1] = 0x07;
#endif
#ifdef DTS_NLC
	  nlcUserCorrectionRatio = 80;
	  nlcUserUpperThreshold = 0;
	  nlcUserLowerThreshold = 0;
	  nlcUserDeadBand = 12;
	  nlcUserNoiseFloor = 30;
	  nlcUserAttackRise = 50;
	  nlcUserReleaseFall = 220;
	  nlcUserFrequencyShaping = 0;
	  nlcUserCompressorThreshold = 5;
	  nlcUserCompressorRatio = 50;
#endif
   }
}   
/**
 *  read the settings from EEProm
 */
static void loadSettingsFromEE(void)
{
   if (eepromReadByte(10) == 0xAA)
   {
   	  loadUserSettingsFromEE();
      audioGroups = eepromReadByte(AUDIO_GRP_ADD) & 0x03;    //legal values 0-3
#ifdef COMP_ROUT
	  defaultRoutingButton = eepromReadByte(DEFAULT_ROUT_ADD) & 0x01;
	  dboardDefaultInputs = eepromReadByte(DEFAULT_DB_IN_ADD) & 0x01;
      updateMuxAudioRouting(defaultRoutingButton);
      updateDboardAudio(dboardDefaultInputs);
#endif		    
#ifdef DOLBY_DECODER
      dialnormSetting = eepromReadByte(DIAL_NORM_ADD) & 0x01;  // legal values 0-1
      dolbySelector = eepromReadByte(DOLBY_SEL_ADD) & 0x03;    // legal values 0-3
#endif	  
#ifdef DTS_UPMIX
   	  dtsUmLfeFunc = eepromReadByte(DTS_UM_LFE_ADD) & 0x01;  //legal values 0-1
   	  dtsUmOutMode = eepromReadByte(DTS_UM_OUT_ADD) & 0x07;  //legal values 0-7
      dtsSelector = eepromReadByte(DTS_SELECT_ADD) & 0x03;   //legal values 0-3
	  dtsUmOutLimiter = eepromReadByte(DTS_UM_LIMITER_ADD) & 0x01;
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
	  dtsMmOutLimiter = eepromReadByte(DTS_MM_LIMITER_ADD) & 0x01;
#endif
#ifdef DTS_NLC
	  dtsNlcPreset = eepromReadByte(DTS_NLC_PRESET_ADD) & 0x03; //legal values 0-3
// only for demo start
//      if ((dtsNlcPreset == 0) || (dtsNlcPreset == 3))
//	     dtsNlcPreset = 2;
//only for demo end		 
	  nlcTargetLevel = eepromReadByte(NLC_TARGET_LEVEL_ADD);
	  if (nlcTargetLevel > 39)       //legal values 0-39
	     nlcTargetLevel = 0;
	  nlcOutputMode = eepromReadByte(NLC_OUTPUT_LEVEL_ADD) & 0x01; //legal values 0-1

      updateNlcPresetParams(dtsNlcPreset);		 
#endif	  
//	  cprintf("restored settings\n");
   }
   else
   {
   	  loadUserSettingsFromEE();
      audioGroups = 0x03;    //legal values 0-3
#ifdef COMP_ROUT
	  defaultRoutingButton = 0x01;
	  dboardDefaultInputs = 0x01;
      updateMuxAudioRouting(defaultRoutingButton);
      updateDboardAudio(dboardDefaultInputs);
#endif		    
#ifdef DOLBY_DECODER
      dialnormSetting = 0x01;  // legal values 0-1
      dolbySelector = 0x00;    // legal values 0-3
#endif	  
#ifdef DTS_UPMIX
   	  dtsUmLfeFunc = 0x00;  //legal values 0-1
   	  dtsUmOutMode = 0x05;  //legal values 0-7
      dtsSelector = 0x00;   //legal values 0-3
	  dtsUmOutLimiter = 0x01;
#endif
#ifdef DTS_MULTIMERGE
      dtsMmOutMode = 0x00;  //legal values 0-1
	  dtsMmUmLfeCut = 5;							  	     //legal values 0-5
	  dtsMmDmLfeCut = 5;							  	     //legal values 0-5
	  dtsMmInSource = 0x00; //legal values 0-1
	  dtsMmOutLimiter = 0x01;
#endif
#ifdef DTS_NLC
	  dtsNlcPreset = 0x00; //legal values 0-3
	  nlcTargetLevel = 16;
	  nlcOutputMode = 0x00; //legal values 0-1

      updateNlcPresetParams(dtsNlcPreset);		 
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
#ifdef COMP_ROUT
   eepromWriteByte(MUX_AES_1_L_ADD, muxAes1User[0]); 
   eepromWriteByte(MUX_AES_1_R_ADD, muxAes1User[1]); 
   eepromWriteByte(MUX_AES_2_L_ADD, muxAes2User[0]); 
   eepromWriteByte(MUX_AES_2_R_ADD, muxAes2User[1]); 
   eepromWriteByte(MUX_AES_3_L_ADD, muxAes3User[0]); 
   eepromWriteByte(MUX_AES_3_R_ADD, muxAes3User[1]); 
   eepromWriteByte(MUX_AES_4_L_ADD, muxAes4User[0]); 
   eepromWriteByte(MUX_AES_4_R_ADD, muxAes4User[1]); 
   eepromWriteByte(MUX_AES_5_L_ADD, muxAes5User[0]); 
   eepromWriteByte(MUX_AES_5_R_ADD, muxAes5User[1]); 
   eepromWriteByte(MUX_AES_6_L_ADD, muxAes6User[0]); 
   eepromWriteByte(MUX_AES_6_R_ADD, muxAes6User[1]); 
   eepromWriteByte(MUX_AES_7_L_ADD, muxAes7User[0]); 
   eepromWriteByte(MUX_AES_7_R_ADD, muxAes7User[1]); 
   eepromWriteByte(MUX_AES_8_L_ADD, muxAes8User[0]); 
   eepromWriteByte(MUX_AES_8_R_ADD, muxAes8User[1]);
   eepromWriteByte(DEFAULT_ROUT_ADD, defaultRoutingButton); 
#endif    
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
   eepromWriteByte(DTS_UM_LIMITER_ADD, dtsUmOutLimiter);
#ifdef COMP_ROUT   
   eepromWriteByte(DB_IN_1_L_ADD, dboardIn1User[0]);
   eepromWriteByte(DB_IN_1_R_ADD, dboardIn1User[1]);
   eepromWriteByte(DEFAULT_DB_IN_ADD, dboardDefaultInputs);
#endif
   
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
   eepromWriteByte(DTS_MM_LIMITER_ADD, dtsMmOutLimiter);
#ifdef COMP_ROUT   
   eepromWriteByte(DB_IN_1_L_ADD, dboardIn1User[0]);
   eepromWriteByte(DB_IN_1_R_ADD, dboardIn1User[1]);
   eepromWriteByte(DB_IN_2_L_ADD, dboardIn2User[0]);
   eepromWriteByte(DB_IN_2_R_ADD, dboardIn2User[1]);
   eepromWriteByte(DB_IN_3_L_ADD, dboardIn3User[0]);
   eepromWriteByte(DB_IN_3_R_ADD, dboardIn3User[1]);
   eepromWriteByte(DB_IN_4_L_ADD, dboardIn4User[0]);
   eepromWriteByte(DB_IN_4_R_ADD, dboardIn4User[1]);
   eepromWriteByte(DEFAULT_DB_IN_ADD, dboardDefaultInputs);
#endif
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
   eepromWriteByte(NLC_TARGET_LEVEL_ADD, nlcTargetLevel);
   eepromWriteByte(NLC_OUTPUT_LEVEL_ADD, nlcOutputMode);

#ifdef COMP_ROUT   
   eepromWriteByte(DB_IN_1_L_ADD, dboardIn1User[0]);
   eepromWriteByte(DB_IN_1_R_ADD, dboardIn1User[1]);
   eepromWriteByte(DB_IN_2_L_ADD, dboardIn2User[0]);
   eepromWriteByte(DB_IN_2_R_ADD, dboardIn2User[1]);
   eepromWriteByte(DB_IN_3_L_ADD, dboardIn3User[0]);
   eepromWriteByte(DB_IN_3_R_ADD, dboardIn3User[1]);
   eepromWriteByte(DB_IN_4_L_ADD, dboardIn4User[0]);
   eepromWriteByte(DB_IN_4_R_ADD, dboardIn4User[1]);
   eepromWriteByte(DEFAULT_DB_IN_ADD, dboardDefaultInputs);
#endif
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
   eepromWriteByte(DTS_NLC_PRESET_ADD, dtsNlcPreset);
   if (dtsNlcPreset == 3)
   {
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
   }	  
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
   	  loadUserSettingsFromEE();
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
	  nlcTargetLevel = readNlcTargetLevel(dipSwitch2);  

	  updateNlcPresetParams(dtsNlcPreset);
#endif	  	  
#ifdef COMP_ROUT
      muxAes1[0] = 0x18;   
      muxAes1[1] = 0x19;   
      muxAes2[0] = 0x1A;   
      muxAes2[1] = 0x1B;   
      muxAes3[0] = 0x1C;   
      muxAes3[1] = 0x1D;   
      muxAes4[0] = 0x1E;   
#ifdef DTS_NLC		 
      if (muxAes4[0] == 0x1E)
         muxAes4[0] = 0x06;
#endif		 
      muxAes4[1] = 0x1F;   
#ifdef DTS_NLC		 
	  if (muxAes4[1] == 0x1F)
	     muxAes4[1] = 0x07;
#endif		 
      muxAes5[0] = 0x08;   
      muxAes5[1] = 0x09;   
      muxAes6[0] = 0x0A;   
      muxAes6[1] = 0x0B;   
      muxAes7[0] = 0x0C;   
      muxAes7[1] = 0x0D;   
      muxAes8[0] = 0x0E;   
      muxAes8[1] = 0x0F;   

      dboardIn1[0] = 0x00;
	  dboardIn1[1] = 0x01;
	  dboardIn2[0] = 0x02;
	  dboardIn2[1] = 0x03;
	  dboardIn3[0] = 0x04;
	  dboardIn3[1] = 0x05;
	  dboardIn4[0] = 0x06;
	  dboardIn4[1] = 0x07;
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
         setDtsNlcPreset(newval);
		 reportParamValue(OID_DTS_NLC_PRESET);
	  }
#endif

#ifdef DTS_NLC
      newval = readNlcOutputMode(dipSwitch);
	  if (newval != nlcOutputMode)
	  {
	     setNlcOutputMode(newval);
		 reportParamValue(OID_NLC_OUTPUT_MODE);
	  }
#endif

#ifdef DTS_NLC
	  newval = readNlcTargetLevel(dipSwitch2);  
	  if (newval != nlcTargetLevel)
	  {
	     setNlcTargetLevel(newval);
		 reportParamValue(OID_NLC_TARGET_LEVEL);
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
uint8 getAudioRoutingDeMenuState(void)
{
    if (audioRoutingMenuState == 1)
	   return OGP_MENU_HIDDEN;
	else 
	   return OGP_MENU_NORMAL;
}

/**
 * return the menu state of (dashboard disabled) menu
 */
uint8 getAudioRoutingDdMenuState(void)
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
uint8 initDtsBoard(void)
{
   uint8 result = TRUE;
   unsigned char charTemp = 0;
   unsigned long longTemp = 0;
   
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
   if (!Set_OutputMode (0x01, dtsUmOutMode))
      result = FALSE;

   wait(60000);

   if (!Set_LfeMode (0x01, dtsUmLfeFunc))
      result = FALSE;

   wait(60000);

   if (!Set_OutputLimiter(0x01, dtsUmOutLimiter))
      result = FALSE;
	  
#endif

#ifdef DTS_MULTIMERGE
   if (!Set_OutputMode (0x04, dtsMmOutMode))
      result = FALSE;
   
   wait(60000);

   if (!Set_MMR_UM_OutputLFECutoff (0x04, dtsMmUmLfeCut))
      result = FALSE;
	  
   wait(60000);
   
   if (!Set_MMR_DM_OutputLFECutoff (0x04, dtsMmDmLfeCut))
      result = FALSE;

   wait(60000);

   if (!Set_InputSource(0x04, dtsMmInSource))
      result = FALSE;

   wait(60000);

//   if (!Set_MM_EnableMultiFinalLimiter(0x04, dtsMmOutLimiter))
   if (!Set_MM_EnableMultiFinalLimiter(0x04, 1))
      result = FALSE;
#endif   

#ifdef DTS_NLC

   Set_NLC_UserParams(0x05, nlcTargetLevel);

   wait(60000);

//   if (!Set_NLC_Preset(0x05, dtsNlcPreset))
   Set_NLC_Preset(0x05, dtsNlcPreset);
   Get_NLC_Preset(0x05, &charTemp);
   if (charTemp != dtsNlcPreset)
   {
      cprintf("preset\n");
	  result = FALSE;
   }	  
   
   wait(60000);
   
//   if (!Set_NLC_OutMode(0x05, nlcOutputMode))
   Set_NLC_OutMode(0x05, nlcOutputMode);
   Get_NLC_OutMode(0x05, &charTemp);
   if (charTemp != nlcOutputMode)
   {
      cprintf("outmode\n");
      result = FALSE;
   }	    
   wait(60000);

//   if (!Set_NLC_TargetLevel(0x05, dtsNlcPreset, nlcTargetLevel))
   Set_NLC_TargetLevel(0x05, dtsNlcPreset, nlcTargetLevel);
   Get_NLC_TargetLevel(0x05, dtsNlcPreset, &longTemp);
   if (longTemp != nlcTargetLevel)    
   {
      cprintf("target level\n");
      result = FALSE;
   }	  	  

#endif

   return result;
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
uint8 getDtsMmDeMenuState(void)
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
uint8 getDtsMmDdMenuState(void)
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
   if (dashboardEnabled)
   {
      unsigned char temp = 0;
	  
	  if (Set_NLC_Preset(0x05, preset))
      {
	     if (Set_NLC_TargetLevel(0x05, preset, nlcTargetLevel))
	     {
            dtsNlcPreset = preset;
		    updateNlcPresetParams(dtsNlcPreset);
		    if (dtsNlcPreset == 3) //user preset
		    {
			   sendMenuChangeTrap(1, 4, 2);
			   sendMenuChangeTrap(1, 6, 0);
		       reportParamValue(OID_NLC_USER_CORRECTION); 
		       reportParamValue(OID_NLC_USER_UPPER_TH);
		       reportParamValue(OID_NLC_USER_LOWER_TH);
		       reportParamValue(OID_NLC_USER_DEAD_BAND);
		       reportParamValue(OID_NLC_USER_NOISE_FLOOR);
		       reportParamValue(OID_NLC_USER_ATTACK_RISE);
		       reportParamValue(OID_NLC_USER_RELEASE_FALL);
		       reportParamValue(OID_NLC_USER_FREQ_SHAPING);
		       reportParamValue(OID_NLC_USER_COMP_THRESH);
		       reportParamValue(OID_NLC_USER_COMP_RATIO);
            }
		    else
		    {
			   sendMenuChangeTrap(1, 6, 2);
			   sendMenuChangeTrap(1, 4, 0);
		       reportParamValue(OID_NLC_USER_CORRECTION_ALT); 
		       reportParamValue(OID_NLC_USER_UPPER_TH_ALT);
		       reportParamValue(OID_NLC_USER_LOWER_TH_ALT);
		       reportParamValue(OID_NLC_USER_DEAD_BAND_ALT);
		       reportParamValue(OID_NLC_USER_NOISE_FLOOR_ALT);
		       reportParamValue(OID_NLC_USER_ATTACK_RISE_ALT);
		       reportParamValue(OID_NLC_USER_RELEASE_FALL_ALT);
		       reportParamValue(OID_NLC_USER_FREQ_SHAPING_ALT);
		       reportParamValue(OID_NLC_USER_COMP_THRESH_ALT);
		       reportParamValue(OID_NLC_USER_COMP_RATIO_ALT);
            }
	     }	 
      }
	  if (Get_NLC_Preset (0x05, &temp))
	     cprintf("preset = %d\n", temp);
   }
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
   if (dashboardEnabled)
   {
      unsigned long target = 0;

	  if (Set_NLC_TargetLevel(0x05, dtsNlcPreset, level))
         nlcTargetLevel = level;
	  	 
      if (Get_NLC_TargetLevel (0x05, dtsNlcPreset, &target))
	     cprintf("target = %d\n", target);
   }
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
   if (dashboardEnabled)
   {
      unsigned char temp = 0;
	     
      if (Set_NLC_OutMode(0x05, mode))
         nlcOutputMode = mode;
      if (Get_NLC_OutMode(0x05, &temp))
	     cprintf("outmode = %d\n", temp);
   }
}
#endif

/**
 * return the nlc in short average
 */
#ifdef DTS_NLC
float getNlcInShortAvg(void)
{
   Get_NLC_InShortAvg (0x05, &nlcInShortAvg);
   return nlcInShortAvg;
}   
#endif

/**
 * return the nlc in true peak
 */
#ifdef DTS_NLC
float getNlcInTruePeak(void)
{
   Get_NLC_InTruePeak (0x05, &nlcInTruePeak);
   return nlcInTruePeak;
}   
#endif

/**
 * return the nlc out short average
 */
#ifdef DTS_NLC
float getNlcOutShortAvg(void)
{
   Get_NLC_OutShortAvg (0x05, &nlcOutShortAvg);
   return nlcOutShortAvg;
}   
#endif

/**
 * return the nlc out true peak
 */
#ifdef DTS_NLC
float getNlcOutTruePeak(void)
{
   Get_NLC_OutTruePeak (0x05, &nlcOutTruePeak);
   return nlcOutTruePeak;
}   
#endif

/**
 * return the nlc out correction
 */
#ifdef DTS_NLC
float getNlcOutCorrection(void)
{
   Get_NLC_OutCorrection (0x05, &nlcOutCorrection);
   return nlcOutCorrection;
}   
#endif

/**
 * return the nlc out compression
 */
#ifdef DTS_NLC
float getNlcOutCompression(void)
{
   Get_NLC_OutCompression (0x05, &nlcOutCompression);
   return nlcOutCompression;
}   
#endif

/**
 * return the nlc user correction ratio
 */
#ifdef DTS_NLC
int getNlcUserCorrectionRatio(void)
{
   return nlcCorrectionRatio;
}   
#endif

/**
 * set the nlc User Correction ratio
 */
#ifdef DTS_NLC
void setNlcUserCorrectionRatio(int ratio)
{
   uint8 temp1 = 0;
   
   if (dashboardEnabled)
   {
      uint8 temp = nlcUserCorrectionRatio;
	  
	  nlcUserCorrectionRatio = ratio;
	  nlcCorrectionRatio = ratio;

///////////
/*		cprintf("-=-=-=-=-=-=-=-=-=-=-\n");
		cprintf("before : \n");
		cprintf("Correction Ratio = %d\n",temp);
		cprintf("Upper Threshold = %d\n",nlcUserUpperThreshold);
		cprintf("Lower Threshold = %d\n",nlcUserLowerThreshold);
		cprintf("Dead Band = %d\n",nlcUserDeadBand);
		cprintf("Noise Floor = %d\n",nlcUserNoiseFloor);
		cprintf("Attck/Rise = %d\n",nlcUserAttackRise);
		cprintf("Release/Fall = %d\n",nlcUserReleaseFall);
		cprintf("Frequency Shaping = %d\n",nlcUserFrequencyShaping);
		cprintf("Compressor Threshold = %d\n",nlcUserCompressorThreshold);
		cprintf("Frequency Shaping = %d\n",nlcUserCompressorRatio);
		cprintf("-=-=-=-=-=-=-=-=-=-=-\n");
		cprintf("After : \n");*/
/////////////////
	  if (!Set_NLC_UserParams(0x05, nlcTargetLevel))
	  {
	     nlcUserCorrectionRatio = temp;
	  }	 

/*      NLC_GetUserPresetParams(0x05);
	  Get_NLC_Preset (0x05, &temp1);
	  cprintf("-=-=-=-=-=-=-=-=-=-=-\n");
	  cprintf("Preset = %d\n",temp1);*/
      
	  Set_NLC_Preset(0x05, dtsNlcPreset);
      Set_NLC_TargetLevel(0x05, dtsNlcPreset, nlcTargetLevel);
      
      updateNlcPresetParams(dtsNlcPreset);
   }		 
}
#endif

/**
 * return the nlc user upper threshold
 */
#ifdef DTS_NLC
int getNlcUserUpperThreshold(void)
{
   return nlcUpperThreshold;
}   
#endif

/**
 * set the nlc User upper threshold
 */
#ifdef DTS_NLC
void setNlcUserUpperThreshold(int threshold)
{
   if (dashboardEnabled)
   {
      uint8 temp = nlcUserUpperThreshold;
	  
      nlcUserUpperThreshold = threshold;
      nlcUpperThreshold = threshold;
	  if (!Set_NLC_UserParams(0x05, nlcTargetLevel))
	     nlcUserUpperThreshold = temp;

      Set_NLC_Preset(0x05, dtsNlcPreset);
      Set_NLC_TargetLevel(0x05, dtsNlcPreset, nlcTargetLevel);

      updateNlcPresetParams(dtsNlcPreset);
   }	  
}
#endif

/**
 * return the nlc user lower threshold
 */
#ifdef DTS_NLC
int getNlcUserLowerThreshold(void)
{
   return nlcLowerThreshold;
}   
#endif

/**
 * set the nlc user lower threshold
 */
#ifdef DTS_NLC
void setNlcUserLowerThreshold(int threshold)
{
   if (dashboardEnabled)
   {
      uint8 temp = nlcUserLowerThreshold;
	  
      nlcUserLowerThreshold = threshold;
      nlcLowerThreshold = threshold;
	  if (!Set_NLC_UserParams(0x05, nlcTargetLevel))
	     nlcUserLowerThreshold = temp;
      
      Set_NLC_Preset(0x05, dtsNlcPreset);
      Set_NLC_TargetLevel(0x05, dtsNlcPreset, nlcTargetLevel);

	  updateNlcPresetParams(dtsNlcPreset);
   }
}
#endif

/**
 * return the nlc user dead band
 */
#ifdef DTS_NLC
int getNlcUserDeadBand(void)
{
   return nlcDeadBand;
}   
#endif

/**
 * set the nlc user dead band
 */
#ifdef DTS_NLC
void setNlcUserDeadBand(int band)
{
   if (dashboardEnabled)
   {
      uint8 temp = nlcUserDeadBand;
   
      nlcUserDeadBand = band;
      nlcDeadBand = band;
	  if (!Set_NLC_UserParams(0x05, nlcTargetLevel))
	     nlcUserDeadBand = temp;
      
      Set_NLC_Preset(0x05, dtsNlcPreset);
      Set_NLC_TargetLevel(0x05, dtsNlcPreset, nlcTargetLevel);

	  updateNlcPresetParams(dtsNlcPreset);
   }
}
#endif

/**
 * return the nlc user noise floor
 */
#ifdef DTS_NLC
int getNlcUserNoiseFloor(void)
{
   return nlcNoiseFloor;
}   
#endif

/**
 * set the nlc user noise floor
 */
#ifdef DTS_NLC
void setNlcUserNoiseFloor(int floor)
{
   if (dashboardEnabled)
   {
      uint8 temp = nlcUserNoiseFloor;
   
      nlcUserNoiseFloor = floor;
      nlcNoiseFloor = floor;
	  if (!Set_NLC_UserParams(0x05, nlcTargetLevel))
	     nlcUserNoiseFloor = temp;
      
      Set_NLC_Preset(0x05, dtsNlcPreset);
      Set_NLC_TargetLevel(0x05, dtsNlcPreset, nlcTargetLevel);

	  updateNlcPresetParams(dtsNlcPreset);
   }	  
}
#endif

/**
 * return the nlc user attack/rise
 */
#ifdef DTS_NLC
int getNlcUserAttackRise(void)
{
   return nlcAttackRise;
}   
#endif

/**
 * set the nlc user attack rise
 */
#ifdef DTS_NLC
void setNlcUserAttackRise(int attack)
{
   if (dashboardEnabled)
   {
      uint8 temp = nlcUserAttackRise;
   
      nlcUserAttackRise = attack;
      nlcAttackRise = attack;
	  if (!Set_NLC_UserParams(0x05, nlcTargetLevel))
	     nlcUserAttackRise = temp;
      
      Set_NLC_Preset(0x05, dtsNlcPreset);
      Set_NLC_TargetLevel(0x05, dtsNlcPreset, nlcTargetLevel);

	  updateNlcPresetParams(dtsNlcPreset);
   }
}   
#endif

/**
 * return the nlc user release/fall
 */
#ifdef DTS_NLC
int getNlcUserReleaseFall(void)
{
   return nlcReleaseFall;
}   
#endif

/**
 * set the nlc user release/fall
 */
#ifdef DTS_NLC
void setNlcUserReleaseFall(int release)
{
   if (dashboardEnabled)
   {
      uint16 temp = nlcUserReleaseFall;
   
      nlcUserReleaseFall = release;
      nlcReleaseFall = release;
	  if (!Set_NLC_UserParams(0x05, nlcTargetLevel))
	     nlcUserReleaseFall = temp;
      
      Set_NLC_Preset(0x05, dtsNlcPreset);
      Set_NLC_TargetLevel(0x05, dtsNlcPreset, nlcTargetLevel);

	  updateNlcPresetParams(dtsNlcPreset);
   }
}
#endif

/**
 * return the nlc user frequency shaping
 */
#ifdef DTS_NLC
int getNlcUserFrequencyShaping(void)
{
   return nlcFrequencyShaping;
}   
#endif

/**
 * set the nlc user frequency shaping
 */
#ifdef DTS_NLC
void setNlcUserFrequencyShaping(int shaping)
{
   if (dashboardEnabled)
   {
      uint8 temp = nlcUserFrequencyShaping;
   
      nlcUserFrequencyShaping = shaping;
      nlcFrequencyShaping = shaping;
	  if (!Set_NLC_UserParams(0x05, nlcTargetLevel))
	     nlcUserFrequencyShaping = temp;
      
      Set_NLC_Preset(0x05, dtsNlcPreset);
      Set_NLC_TargetLevel(0x05, dtsNlcPreset, nlcTargetLevel);

	  updateNlcPresetParams(dtsNlcPreset);
   }
}
#endif

/**
 * return the nlc user compressor threshold
 */
#ifdef DTS_NLC
int getNlcUserCompressorThreshold(void)
{
   return nlcCompressorThreshold;
}   
#endif

/**
 * set the nlc user compressor threshold
 */
#ifdef DTS_NLC
void setNlcUserCompressorThreshold(int threshold)
{
   if (dashboardEnabled)
   {
      uint8 temp = nlcUserCompressorThreshold;
   
      nlcUserCompressorThreshold = threshold;
      nlcCompressorThreshold = threshold;
	  if (!Set_NLC_UserParams(0x05, nlcTargetLevel))
	     nlcUserCompressorThreshold = temp;
      
      Set_NLC_Preset(0x05, dtsNlcPreset);
      Set_NLC_TargetLevel(0x05, dtsNlcPreset, nlcTargetLevel);

	  updateNlcPresetParams(dtsNlcPreset);
   }
}
#endif

/**
 * return the nlc user compressor ratio
 */
#ifdef DTS_NLC
int getNlcUserCompressorRatio(void)
{
   return nlcCompressorRatio;
}   
#endif

/**
 * set the nlc user compressor ratio
 */
#ifdef DTS_NLC
void setNlcUserCompressorRatio(int ratio)
{
   if (dashboardEnabled)
   {
      uint8 temp = nlcUserCompressorRatio;
   
      nlcUserCompressorRatio = ratio;
      nlcCompressorRatio = ratio;
	  if (!Set_NLC_UserParams(0x05, nlcTargetLevel))
	     nlcUserCompressorRatio = temp;
      
      Set_NLC_Preset(0x05, dtsNlcPreset);
      Set_NLC_TargetLevel(0x05, dtsNlcPreset, nlcTargetLevel);

	  updateNlcPresetParams(dtsNlcPreset);
   }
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

/**
 * return mux aes1 value
 */
#ifdef COMP_ROUT 
int getMuxAes1(int ix)
{
   return muxAes1[ix];
}
#endif

/**
 * set mux aes1 value
 */
#ifdef COMP_ROUT 
void setMuxAes1(int ix, int mux)
{
   if (dashboardEnabled)
   {
      muxAes1User[ix] = mux;
      muxAes1[ix] = mux;
   }	  
}
#endif

/**
 * return mux aes2 value
 */
#ifdef COMP_ROUT 
int getMuxAes2(int ix)
{
   return muxAes2[ix];
}
#endif

/**
 * set mux aes2 value
 */
#ifdef COMP_ROUT 
void setMuxAes2(int ix, int mux)
{
   if (dashboardEnabled)
   {
      muxAes2User[ix] = mux;
      muxAes2[ix] = mux;
   }
}
#endif

/**
 * return mux aes3 value
 */
#ifdef COMP_ROUT 
int getMuxAes3(int ix)
{
   return muxAes3[ix];
}
#endif

/**
 * set mux aes3 value
 */
#ifdef COMP_ROUT 
void setMuxAes3(int ix, int mux)
{
   if (dashboardEnabled)
   {
      muxAes3User[ix] = mux;
      muxAes3[ix] = mux;
   }
}
#endif

/**
 * return mux aes4 value
 */
#ifdef COMP_ROUT 
int getMuxAes4(int ix)
{
   return muxAes4[ix];
}
#endif

/**
 * set mux aes4 value
 */
#ifdef COMP_ROUT 
void setMuxAes4(int ix, int mux)
{
   if (dashboardEnabled)
   {
      muxAes4User[ix] = mux;
      muxAes4[ix] = mux;
   }
}   
#endif

/**
 * return mux aes5 value
 */
#ifdef COMP_ROUT 
int getMuxAes5(int ix)
{
   return muxAes5[ix];
}
#endif

/**
 * set mux aes5 value
 */
#ifdef COMP_ROUT 
void setMuxAes5(int ix, int mux)
{
   if (dashboardEnabled)
   {
      muxAes5User[ix] = mux;
      muxAes5[ix] = mux;
   }
}
#endif

/**
 * return mux aes6 value
 */
#ifdef COMP_ROUT 
int getMuxAes6(int ix)
{
   return muxAes6[ix];
}
#endif

/**
 * set mux aes6 value
 */
#ifdef COMP_ROUT 
void setMuxAes6(int ix, int mux)
{
   if (dashboardEnabled)
   {
      muxAes6User[ix] = mux;
      muxAes6[ix] = mux;
   }
}
#endif

/**
 * return mux aes7 value
 */
#ifdef COMP_ROUT 
int getMuxAes7(int ix)
{
   return muxAes7[ix];
}
#endif

/**
 * set mux aes7 value
 */
#ifdef COMP_ROUT 
void setMuxAes7(int ix, int mux)
{
   if (dashboardEnabled)
   {
      muxAes7User[ix] = mux;
      muxAes7[ix] = mux;
   }
}
#endif

/**
 * return mux aes8 value
 */
#ifdef COMP_ROUT 
int getMuxAes8(int ix)
{
   return muxAes8[ix];
}
#endif

/**
 * set mux aes8 value
 */
#ifdef COMP_ROUT 
void setMuxAes8(int ix, int mux)
{
   if (dashboardEnabled)
   {
      muxAes8User[ix] = mux;
      muxAes8[ix] = mux;
   }
}
#endif

/**
 * return dts mm l/r input value
 */
#ifdef COMP_ROUT 
int getDboardIn1(int ix)
{
   return dboardIn1[ix];
}
#endif

/**
 * set dts mm l/r input value
 */
#ifdef COMP_ROUT
void setDboardIn1(int ix, int val)
{
   if (dashboardEnabled)
   {
      dboardIn1User[ix] = val;
      dboardIn1[ix] = val;
   }
}
#endif

/**
 * return dts mm c/lfe input value
 */
#ifdef COMP_ROUT
int getDboardIn2(int ix)
{
   return dboardIn2[ix];
}
#endif

/**
 * set dts mm c/lfe input value
 */
#ifdef COMP_ROUT
void setDboardIn2(int ix, int val)
{
   if (dashboardEnabled)
   {
      dboardIn2User[ix] = val;
      dboardIn2[ix] = val;
   }
}
#endif

/**
 * return dts mm ls/rs input value
 */
#ifdef COMP_ROUT
int getDboardIn3(int ix)
{
   return dboardIn3[ix];
}
#endif

/**
 * set dts mm ls/rs input value
 */
#ifdef COMP_ROUT
void setDboardIn3(int ix, int mux)
{
   if (dashboardEnabled)
   {
      dboardIn3User[ix] = mux;
      dboardIn3[ix] = mux;
   }
}
#endif

/**
 * return dts mm aux l/r input value
 */
#ifdef COMP_ROUT
int getDboardIn4(int ix)
{
   return dboardIn4[ix];
}
#endif

/**
 * set dts mm aux l/r input value
 */
#ifdef COMP_ROUT
void setDboardIn4(int ix, int mux)
{
   if (dashboardEnabled)
   {
      dboardIn4User[ix] = mux;
      dboardIn4[ix] = mux;
   }
}
#endif


void updateMuxAudio(void)
{
#ifdef COMP_ROUT
   alteraWrite(0x50, muxAes1[0]);
   alteraWrite(0x51, muxAes1[1]);
    
   alteraWrite(0x52, muxAes2[0]);
//   cprintf("muxAes2 left = %X\n",muxAes2[0]);
   alteraWrite(0x53, muxAes2[1]);

   alteraWrite(0x54, muxAes3[0]);
   alteraWrite(0x55, muxAes3[1]);

   alteraWrite(0x56, muxAes4[0]);
   alteraWrite(0x57, muxAes4[1]);

   alteraWrite(0x58, muxAes5[0]);
   alteraWrite(0x59, muxAes5[1]);

   alteraWrite(0x5A, muxAes6[0]);
   alteraWrite(0x5B, muxAes6[1]);

   alteraWrite(0x5C, muxAes7[0]);
   alteraWrite(0x5D, muxAes7[1]);

   alteraWrite(0x5E, muxAes8[0]);
   alteraWrite(0x5F, muxAes8[1]);
#endif   
}

void updateDboardInputs(void)
{
#ifdef COMP_ROUT
   alteraWrite(0x60, dboardIn1[0]);
   alteraWrite(0x61, dboardIn1[1]);
   alteraWrite(0x62, dboardIn2[0]);
   alteraWrite(0x63, dboardIn2[1]);
   alteraWrite(0x64, dboardIn3[0]);
   alteraWrite(0x65, dboardIn3[1]);
   alteraWrite(0x66, dboardIn4[0]);
   alteraWrite(0x67, dboardIn4[1]);
#endif   
}

int getDefaultRouting(void)
{
   return defaultRoutingButton;
}

void setDefaultRoutingVal(int val)
{
   defaultRoutingButton = val;
}

int getMmDefaultInputs(void)
{
   return dboardDefaultInputs;
}

void setMmDefaultInputs(int val)
{
   dboardDefaultInputs = val;
}

/** update the nlc parameters according to the preset */
#ifdef DTS_NLC
void updateNlcPresetParams(uint8 preset)
{
   switch (preset)
   {
      case 0: //light
	     nlcCorrectionRatio = nlcLightCorrectionRatio;
		 nlcUpperThreshold = nlcLightUpperThreshold;
		 nlcLowerThreshold = nlcLightLowerThreshold;
		 nlcDeadBand = nlcLightDeadBand;
		 nlcNoiseFloor = nlcLightNoiseFloor;
		 nlcAttackRise = nlcLightAttackRise;
		 nlcReleaseFall = nlcLightReleaseFall;
		 nlcFrequencyShaping = nlcLightFrequencyShaping;
		 nlcCompressorThreshold = nlcLightCompressorThreshold;
		 nlcCompressorRatio = nlcLightCompressorRatio;    
//	     cprintf("5- nlcCorrectionRatio = %d\n", nlcCorrectionRatio);
	  break;

	  case 1: //medium
	     nlcCorrectionRatio = nlcMediumCorrectionRatio;
		 nlcUpperThreshold = nlcMediumUpperThreshold;
		 nlcLowerThreshold = nlcMediumLowerThreshold;
		 nlcDeadBand = nlcMediumDeadBand;
		 nlcNoiseFloor = nlcMediumNoiseFloor;
		 nlcAttackRise = nlcMediumAttackRise;
		 nlcReleaseFall = nlcMediumReleaseFall;
		 nlcFrequencyShaping = nlcMediumFrequencyShaping;
		 nlcCompressorThreshold = nlcMediumCompressorThreshold;
		 nlcCompressorRatio = nlcMediumCompressorRatio;    
//	     cprintf("6- nlcCorrectionRatio = %d\n", nlcCorrectionRatio);
      break;

	  case 2: //aggressive
	     nlcCorrectionRatio = nlcAggressiveCorrectionRatio;
		 nlcUpperThreshold = nlcAggressiveUpperThreshold;
		 nlcLowerThreshold = nlcAggressiveLowerThreshold;
		 nlcDeadBand = nlcAggressiveDeadBand;
		 nlcNoiseFloor = nlcAggressiveNoiseFloor;
		 nlcAttackRise = nlcAggressiveAttackRise;
		 nlcReleaseFall = nlcAggressiveReleaseFall;
		 nlcFrequencyShaping = nlcAggressiveFrequencyShaping;
		 nlcCompressorThreshold = nlcAggressiveCompressorThreshold;
		 nlcCompressorRatio = nlcAggressiveCompressorRatio;    
//	     cprintf("7- nlcCorrectionRatio = %d\n", nlcCorrectionRatio);
      break;
	  case 3: //user
	     nlcCorrectionRatio = nlcUserCorrectionRatio;
		 nlcUpperThreshold = nlcUserUpperThreshold;
		 nlcLowerThreshold = nlcUserLowerThreshold;
		 nlcDeadBand = nlcUserDeadBand;
		 nlcNoiseFloor = nlcUserNoiseFloor;
		 nlcAttackRise = nlcUserAttackRise;
		 nlcReleaseFall = nlcUserReleaseFall;
		 nlcFrequencyShaping = nlcUserFrequencyShaping;
		 nlcCompressorThreshold = nlcUserCompressorThreshold;
		 nlcCompressorRatio = nlcUserCompressorRatio;    
//	     cprintf("8- nlcCorrectionRatio = %d\n", nlcCorrectionRatio);
      break;
   }
}
#endif

/** update the nlc user parameters */
#ifdef DTS_NLC
void updateNlcUserParams(void)
{
   nlcUserCorrectionRatio = nlcCorrectionRatio;
   nlcUserUpperThreshold = nlcUpperThreshold;
   nlcUserLowerThreshold = nlcLowerThreshold;
   nlcUserDeadBand = nlcDeadBand;
   nlcUserNoiseFloor = nlcNoiseFloor;
   nlcUserAttackRise = nlcAttackRise;
   nlcUserReleaseFall = nlcReleaseFall;
   nlcUserFrequencyShaping = nlcFrequencyShaping;
   nlcUserCompressorThreshold = nlcCompressorThreshold;
   nlcUserCompressorRatio = nlcCompressorRatio;    
}
#endif

#ifdef DTS_NLC
void updateNlcPresetMenu(void)
{
   if (dtsNlcPreset == 3) //user preset
   {
      Set_NLC_UserParams(0x05, nlcTargetLevel);
		 	
      sendParamChangeTrap(OID_NLC_USER_CORRECTION, 0x01); 
	  sendParamChangeTrap(OID_NLC_USER_UPPER_TH, 0x01);
	  sendParamChangeTrap(OID_NLC_USER_LOWER_TH, 0x01);
	  sendParamChangeTrap(OID_NLC_USER_DEAD_BAND, 0x01);
	  sendParamChangeTrap(OID_NLC_USER_NOISE_FLOOR, 0x01);
	  sendParamChangeTrap(OID_NLC_USER_ATTACK_RISE, 0x01);
	  sendParamChangeTrap(OID_NLC_USER_RELEASE_FALL, 0x01);
	  sendParamChangeTrap(OID_NLC_USER_FREQ_SHAPING, 0x01);
	  sendParamChangeTrap(OID_NLC_USER_COMP_THRESH, 0x01);
	  sendParamChangeTrap(OID_NLC_USER_COMP_RATIO, 0x01);
   }
   else
   {
      sendParamChangeTrap(OID_NLC_USER_CORRECTION, 0x00); 
	  sendParamChangeTrap(OID_NLC_USER_UPPER_TH, 0x00);
	  sendParamChangeTrap(OID_NLC_USER_LOWER_TH, 0x00);
	  sendParamChangeTrap(OID_NLC_USER_DEAD_BAND, 0x00);
	  sendParamChangeTrap(OID_NLC_USER_NOISE_FLOOR, 0x00);
	  sendParamChangeTrap(OID_NLC_USER_ATTACK_RISE, 0x00);
	  sendParamChangeTrap(OID_NLC_USER_RELEASE_FALL, 0x00);
	  sendParamChangeTrap(OID_NLC_USER_FREQ_SHAPING, 0x00);
	  sendParamChangeTrap(OID_NLC_USER_COMP_THRESH, 0x00);
	  sendParamChangeTrap(OID_NLC_USER_COMP_RATIO, 0x00);
   }
}
#endif 

/**
 * return the menu state of (dashboard enabled) menu
 */
#ifdef DTS_NLC
uint8 getDtsNlcPresetMenuState(void)
{
   if (dtsNlcMenuState == 1) 
	  return OGP_MENU_HIDDEN;
   else if (dtsNlcPreset < 3)
	  return OGP_MENU_HIDDEN;
   else	  
	  return OGP_MENU_NORMAL;
}
#endif

/**
 * return the menu state of (dashboard disabled) menu
 */
#ifdef DTS_NLC
uint8 getDtsNlcPresetMenu2State(void)
{
   if (dtsNlcMenuState == 0)
      return OGP_MENU_HIDDEN;
   else 
	  return OGP_MENU_READONLY;
}
#endif

/**
 * return the menu state of (dashboard enabled) menu
 */
#ifdef DTS_NLC
uint8 getDtsNlcPresetMenu3State(void)
{
   if (dtsNlcMenuState == 1) 
	  return OGP_MENU_HIDDEN;
   else if (dtsNlcPreset == 3)
	  return OGP_MENU_HIDDEN;
   else	  
	  return OGP_MENU_NORMAL;
}
#endif

#ifdef COMP_ROUT
void updateMuxAudioRouting(uint8 def)
{
   if (def == 1)
   {
      muxAes1[0] = muxAes10Def;
      muxAes1[1] = muxAes11Def;
      muxAes2[0] = muxAes20Def;
      muxAes2[1] = muxAes21Def;
      muxAes3[0] = muxAes30Def;
      muxAes3[1] = muxAes31Def;
      muxAes4[0] = muxAes40Def;
      muxAes4[1] = muxAes41Def;
#ifdef DTS_NLC
      muxAes4[0] = 0x06;
      muxAes4[1] = 0x07;
#endif
      muxAes5[0] = muxAes50Def;
      muxAes5[1] = muxAes51Def;
      muxAes6[0] = muxAes60Def;
      muxAes6[1] = muxAes61Def;
      muxAes7[0] = muxAes70Def;
      muxAes7[1] = muxAes71Def;
      muxAes8[0] = muxAes80Def;
      muxAes8[1] = muxAes81Def;
   }
   else if (def == 0)
   {
      muxAes1[0] = muxAes1User[0];
      muxAes1[1] = muxAes1User[1];
      muxAes2[0] = muxAes2User[0];
      muxAes2[1] = muxAes2User[1];
      muxAes3[0] = muxAes3User[0];
      muxAes3[1] = muxAes3User[1];
      muxAes4[0] = muxAes4User[0];
      muxAes4[1] = muxAes4User[1];
      muxAes5[0] = muxAes5User[0];
      muxAes5[1] = muxAes5User[1];
      muxAes6[0] = muxAes6User[0];
      muxAes6[1] = muxAes6User[1];
      muxAes7[0] = muxAes7User[0];
      muxAes7[1] = muxAes7User[1];
      muxAes8[0] = muxAes8User[0];
      muxAes8[1] = muxAes8User[1];
   }
}
#endif

#ifdef COMP_ROUT
void updateDboardAudio(uint8 def)
{
   if (def == 1)
   {
      dboardIn1[0] = dboardIn10Def;
      dboardIn1[1] = dboardIn11Def;
      dboardIn2[0] = dboardIn20Def;
      dboardIn2[1] = dboardIn21Def;
      dboardIn3[0] = dboardIn30Def;
      dboardIn3[1] = dboardIn31Def;
      dboardIn4[0] = dboardIn40Def;
      dboardIn4[1] = dboardIn41Def;
   }
   else if (def == 0)
   {
      dboardIn1[0] = dboardIn1User[0];
      dboardIn1[1] = dboardIn1User[1];
      dboardIn2[0] = dboardIn2User[0];
      dboardIn2[1] = dboardIn2User[1];
      dboardIn3[0] = dboardIn3User[0];
      dboardIn3[1] = dboardIn3User[1];
      dboardIn4[0] = dboardIn4User[0];
      dboardIn4[1] = dboardIn4User[1];
   }
}
#endif

/**
 *  return the dts upmix output limiter
 */
#ifdef DTS_UPMIX
int getDtsUmOutLimiter(void)
{
   return dtsUmOutLimiter;
}
#endif

/** set the dts upmix output Limiter */
#ifdef DTS_UPMIX
void setDtsUmOutLimiter(int outlimiter)
{
   if (dashboardEnabled)
   {
      if (Set_OutputLimiter(0x01, outlimiter))
         dtsUmOutLimiter = outlimiter;
   }
}   
#endif

/**
 *  return the dts multimerge output limiter
 */
#ifdef DTS_MULTIMERGE
int getDtsMmOutLimiter(void)
{
   return dtsMmOutLimiter;
}
#endif

/** set the dts multimerge output Limiter */
#ifdef DTS_MULTIMERGE
void setDtsMmOutLimiter(int outlimiter)
{
   if (dashboardEnabled)
   {
	  if (Set_MM_EnableMultiFinalLimiter(0x04, outlimiter))
         dtsMmOutLimiter = outlimiter;
   }
}   
#endif

