/*******************************************************************************
 * FILENAME:
 *    settings.h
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
#ifndef __SETTINGS_H
#define __SETTINGS_H

#include "common/types.h"

// choices for 3G output selection
#define SDO_3G_A   0   // force level A
#define SDO_3G_B   1   // force level B
#define SDO_3G_IN  2   // follow input

/** initialize the settings on bootup */
void initSettings(void);
/** update the settings if the dip switches change */
void updateSettings(void);
/** save all settings to the EEPROM */
void saveAllSettings(void);

/** return true if remote control is turned on */
boolean isDashboardControlEnabled(void);
/** return the dip switch setting  */
uint8 getDipSwitch(void);

/** return the audio group setting */
int getAudioGroups(void);
/** set the audio group setting */
void setAudioGroups(int group);

/** return the dolby selector setting */
int getDolbySelector(void);
/** return the dolby selector setting */
void setDolbySelector(int group);

/** return the dialnorm setting */
int getDialnormSetting(void);
/** set the dialnorm setting */
void setDialnormSetting(int group);

/** return the PCM delay setting */
int getPcmDelaySetting(void);
/** set the PCM delay setting */
void setPcmDelaySetting(int group);

/** return the sdo audio source for the specified group */
int getSdoAudioSource(int group);
/** set the sdo audio source for the specified group */
void setSdoAudioSource(int group, int val);

/** return the AES audio source for the specified group */
int getAesAudioSource(int group);
/** set the AES audio source for the specified group */
void setAesAudioSource(int group, int val);

/** return the sdo level */
int getSdoLevelSetting(void);
/** set the sdo level */
void setSdoLevelSetting(int group);

/** return the AES audio source encoded into a single register */
uint8 getAesAudioSourceBits(void);
/** return the SDO audio source encoded into a single register */
uint8 getSdoAudioSourceBits(void);

/** saves audio routing settings */
void setAudioRoutSave(int s);

/** saves dolby settings */
void setDolbySave(int s);

/** return the upmix dts lfe mode */
int getDtsUmLfeFunc(void);
/** set the dts upmix lfe mode */
void setDtsUmLfeFunc(int lfefunc);

/** return the dts upmix output mode */
int getDtsUmOutMode(void);
/** set the dts upmix output mode */
void setDtsUmOutMode(int outmode);

/** save dts settings */
void setDtsUpmixSave(int s);

/** returns value of dip switch 2 */
uint8 getSW2(void);

/** returns the dts upmix input selector */
int getDtsSelector(void);
/** saves the dts upmix input selector */
void setDtsSelector(int group);

uint8 getDtsUpmixMenuState(void);
uint8 getDtsUpmixMenu2State(void);
uint8 getDtsUpmixMenu3State(void);
uint8 getAudioRoutingMenuState(void);
uint8 getAudioRoutingMenu2State(void);

/** initialization of dts board */
void initDtsBoard(void);

/** return the dts multimerge output mode */
int getDtsMmOutMode(void);
/** set the dts multimerge output mode */
void setDtsMmOutMode(int outmode);

uint8 getDtsMmMenuState(void);

/** return the dts multimerge upmix lfe cut */
int getDtsMmUmLfeCut(void);
/** set the dts multimerge upmix lfe cut */
void setDtsMmUmLfeCut(int lfecut);

/** return the dts multimerge downmix lfe cut */
int getDtsMmDmLfeCut(void);
/** set the dts multimerge downmix lfe cut */
void setDtsMmDmLfeCut(int lfecut);

/** saves multimerge settings to eeprom */
void setDtsMmSave(int s);

/** return multimerge mode */
int getDtsMmMode(void);

/** return multimerge latency */
int getDtsMmLatency(void);

/** return the menu state of (dashboard disabled) menu */
uint8 getDtsMmMenu2State(void);

/**  return the C/LFE swap status */
int getSwapCLfe(void);
/** Set C/LFE Swap Status */
void setSwapCLfe(int clfe);

/** return dts multimerge input source */
int getDtsMmInSource(void);
/** set dts multimerge input mode */
void setDtsMmInSource(int insource);


#endif