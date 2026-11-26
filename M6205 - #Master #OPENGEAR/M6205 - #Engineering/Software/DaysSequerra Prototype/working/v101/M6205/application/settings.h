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
uint8 getAudioRoutingDeMenuState(void);
uint8 getAudioRoutingDdMenuState(void);

/** initialization of dts board */
uint8 initDtsBoard(void);

/** return the dts multimerge output mode */
int getDtsMmOutMode(void);
/** set the dts multimerge output mode */
void setDtsMmOutMode(int outmode);

uint8 getDtsMmDeMenuState(void);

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
uint8 getDtsMmDdMenuState(void);

/**  return the C/LFE swap status */
int getSwapCLfe(void);
/** Set C/LFE Swap Status */
void setSwapCLfe(int clfe);

/** return dts multimerge input source */
int getDtsMmInSource(void);
/** set dts multimerge input mode */
void setDtsMmInSource(int insource);

/** return the menu state of (dashboard enabled) menu */
uint8 getDolbyMenuState(void);
/** return the menu state of (dashboard disabled) menu */
uint8 getDolbyMenu2State(void);

/** saves nlc settings to eeprom */
void setDtsNlcSave(int s);

/** return the menu state of (dashboard enabled) menu */
uint8 getDtsNlcMenuState(void);
/** return the menu state of (dashboard disabled) menu */
uint8 getDtsNlcMenu2State(void);

/** return the nlc preset */
int getDtsNlcPreset(void);
/** set the nlc preset */
void setDtsNlcPreset(int preset);

/** return the nlc target level */
int getNlcTargetLevel(void);
/** set the nlc preset */
void setNlcTargetLevel(int level);

/** return the nlc 5.1 output mode */
int getNlcOutputMode(void);
/** set the nlc 5.1 output mode */
void setNlcOutputMode(int mode);

/** return the nlc aux output mode */
int getNlcAuxOutputMode(void);
/** set the nlc aux output mode */
void setNlcAuxOutputMode(int mode);

/** return the nlc in short average */
float getNlcInShortAvg(void);

/** return the nlc in true peak */
float getNlcInTruePeak(void);

/** return the nlc aux in short average */
int getNlcAuxInShortAvg(void);

/** return the nlc aux in true peak */
int getNlcAuxInTruePeak(void);

/** return the nlc out short average */
float getNlcOutShortAvg(void);

/** return the nlc out true peak */
float getNlcOutTruePeak(void);

/** return the nlc out correction */
float getNlcOutCorrection(void);

/** return the nlc out compression */
float getNlcOutCompression(void);

/** return the nlc aux out short average */
int getNlcAuxOutShortAvg(void);

/** return the nlc aux out true peak */
int getNlcAuxOutTruePeak(void);

/** return the nlc aux out correction */
int getNlcAuxOutCorrection(void);

/** return the nlc aux out compression */
int getNlcAuxOutCompression(void);

/** return the nlc user correction ratio */
int getNlcUserCorrectionRatio(void);
/** set the nlc User Correction ratio */
void setNlcUserCorrectionRatio(int ratio);

/** return the nlc user upper threshold */
int getNlcUserUpperThreshold(void);
/** set the nlc user upper threshold */
void setNlcUserUpperThreshold(int threshold);

/** return the nlc user lower threshold */
int getNlcUserLowerThreshold(void);
/** set the nlc user lower threshold */
void setNlcUserLowerThreshold(int threshold);

/** return the nlc user dead band */
int getNlcUserDeadBand(void);
/** set the nlc user dead band */
void setNlcUserDeadBand(int band);

/** return the nlc user noise floor */
int getNlcUserNoiseFloor(void);
/** set the nlc user noise floor */
void setNlcUserNoiseFloor(int floor);

/** return the nlc user attack/rise */
int getNlcUserAttackRise(void);
/** set the nlc user attack rise */
void setNlcUserAttackRise(int attack);

/** return the nlc user release/fall */
int getNlcUserReleaseFall(void);
/** set the nlc user release/fall */
void setNlcUserReleaseFall(int release);

/** return the nlc user frequency shaping */
int getNlcUserFrequencyShaping(void);
/** set the nlc user frequency shaping */
void setNlcUserFrequencyShaping(int shaping);

/** return the nlc user compressor threshold */
int getNlcUserCompressorThreshold(void);
/** set the nlc user compressor threshold */
void setNlcUserCompressorThreshold(int threshold);

/** return the nlc user compressor ratio */
int getNlcUserCompressorRatio(void);
/** set the nlc user compressor ratio */
void setNlcUserCompressorRatio(int ratio);

/** saves nlc user parameters to eeprom */
void setNlcUserSave(int s);

/** return mux aes1 value */
int getMuxAes1(int ix);
/** set mux aes1 value */
void setMuxAes1(int ix, int mux);

/** return mux aes2 value */
int getMuxAes2(int ix);
/** set mux aes2 value */
void setMuxAes2(int ix, int mux);

/** return mux aes3 value */
int getMuxAes3(int ix);
/** set mux aes3 value */
void setMuxAes3(int ix, int mux);

/** return mux aes4 value */
int getMuxAes4(int ix);
/** set mux aes4 value */
void setMuxAes4(int ix, int mux);

/** return mux aes5 value */
int getMuxAes5(int ix);
/** set mux aes5 value */
void setMuxAes5(int ix, int mux);

/** return mux aes6 value */
int getMuxAes6(int ix);
/** set mux aes6 value */
void setMuxAes6(int ix, int mux);

/** return mux aes7 value */
int getMuxAes7(int ix);
/** set mux aes7 value */
void setMuxAes7(int ix, int mux);

/** return mux aes8 value */
int getMuxAes8(int ix);
/** set mux aes8 value */
void setMuxAes8(int ix, int mux);

/** return dts mm l/r input value */
int getDboardIn1(int ix);
/** set dts mm l/r input value */
void setDboardIn1(int ix, int val);

/** return dts mm c/lfe input value */
int getDboardIn2(int ix);
/** set dts mm c/lfe input value */
void setDboardIn2(int ix, int val);

/** return dts mm ls/rs input value */
int getDboardIn3(int ix);
/** set dts mm ls/rs input value */
void setDboardIn3(int ix, int mux);

/** return dts mm aux l/r input value */
int getDboardIn4(int ix);
/** set dts mm aux l/r input value */
void setDboardIn4(int ix, int mux);

/** returns src of aes1 value */
int getSrcAes1(void);
/** set src of aes1 vale */
void setSrcAes1(int src);

/** returns src of aes2 value */
int getSrcAes2(void);
/** set src of aes2 vale */
void setSrcAes2(int src);

/** returns src of aes3 value */
int getSrcAes3(void);
/** set src of aes3 vale */
void setSrcAes3(int src);

/** returns src of aes4 value */
int getSrcAes4(void);
/** set src of aes4 vale */
void setSrcAes4(int src);

/** returns src of aes5 value */
int getSrcAes5(void);
/** set src of aes5 vale */
void setSrcAes5(int src);

/** returns src of aes6 value */
int getSrcAes6(void);
/** set src of aes6 vale */
void setSrcAes6(int src);

/** returns src of aes7 value */
int getSrcAes7(void);
/** set src of aes7 vale */
void setSrcAes7(int src);

/** returns src of aes8 value */
int getSrcAes8(void);
/** set src of aes8 vale */
void setSrcAes8(int src);

void updateMuxAudio(void);

/** set to default routing values */
//void setDefaultRouting(int s);
//void setDefaultRouting(int ix, int s);

/** set default multimerge input values */
//void setDtsMmDefaultInput(int s);

void updateDboardInputs(void);

int getDefaultRouting(void);

void setDefaultRoutingVal(int val);

int getMmDefaultInputs(void);
void setMmDefaultInputs(int val);

/** update the nlc user parameters */
void updateNlcUserParams(void);

/** update the nlc parameters according to the preset */
void updateNlcPresetParams(uint8 preset);

void updateNlcPresetMenu(void);

uint8 getDtsNlcPresetMenuState(void);
uint8 getDtsNlcPresetMenu2State(void);
uint8 getDtsNlcPresetMenu3State(void);

void updateMuxAudioRouting(uint8 def);
void updateDboardAudio(uint8 def);

/** return the dts upmix output limiter */
int getDtsUmOutLimiter(void);
/** set the dts upmix output Limiter */
void setDtsUmOutLimiter(int outlimiter);

/** return the dts multimerge output limiter */
int getDtsMmOutLimiter(void);
/** set the dts multimerge output Limiter */
void setDtsMmOutLimiter(int outlimiter);

void setTargetLevel1770(int val);

#endif