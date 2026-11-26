/*******************************************************************************
 * FILENAME:
 *    sigstat.h
 *
 * PROJECT:
 *    M6205
 *
 * FILE DESCRIPTION:
 *    Signal status processing for the M6205.
 *
 * REVISION HISTORY:
 *    Glenn Greig (26 August 2010)
 *       Created.
 ******************************************************************************/
#ifndef __SIGSTAT_H
#define __SIGSTAT_H

#include "common/types.h"
#include "vidinfo.h"

/** return the status of the Dolby decoder */
int getDolbyStatus(void);
/** return the embedded audio status */
char* getAudioStatusString(char* buffer);
/** return the embedded audio status based on results from DSP */
char* getDspAudioStatus(char* buffer);
/** set the embedded audio status based on results from DSP */
void setDspAudioStatus(char detect, char* groupFormat);

/** return the SDI input standard */
int getSdiStandard(void);
/** set the SDI input standard */
void setSdiStandard(int value);

/** set the SDI input format */
void setSdiFormat(VidInfo *info);
/** return the SDI input format name */
char* getSdiFormatName(char* buffer);

/** DEBUG:  set the status of the Dolby decoder */
void setDolbyStatus(int value);
/** DEBUG:  report the status of the embedded audio */
//void setEmbFormat(int value);
void setEmbFormat(uint32 value, uint8 groups);
//void setEmbFormat(uint32 value, uint8 groups, uint8 val1, uint8 val2, uint8 val3, uint8 val4);

/** return the run status */
int getRunStatus(void);
/** set the run status */
void setRunStatus(int value);

/** return the SDO format */
int getSdoFormat(void);
/** set the SDO format */
void setSdoFormat(int value);

//Ali-Add Start
/** return the status of the DTS Card */
int getDtsStatus(void);

char* getDtsModelNo(char* buffer);

int32 getDtsSerialNo(void);

char* getDtsHardwareRevString(char* buffer);

char* getDtsFirmwareRevString(char* buffer);

char* getDtsAlgorithmRevString(char* buffer);

void setDtsStatus(int value);

/** return the embedded audio status */
char* getXAudioStatusString(char* buffer);

void setExtFormat(uint8 value, uint8 groups);


//Ali-Add End
#endif