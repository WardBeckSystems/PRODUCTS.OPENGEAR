	.module applogvals.c
	.area text(rom, con, rel)
	.dbfile C:\DOCUME~1\TIMCLA~1\Desktop\temp\M6205\application\applogvals.c
; /*******************************************************************************
;  * FILENAME:
;  *    sigstat.h
;  *
;  * PROJECT:
;  *    M6205
;  *
;  * FILE DESCRIPTION:
;  *    Signal status processing for the M6205.
;  *
;  * REVISION HISTORY:
;  *    Glenn Greig (26 August 2010)
;  *       Created.
;  ******************************************************************************/
; #ifndef __SIGSTAT_H
; #define __SIGSTAT_H
; 
; #include "common/types.h"
; #include "vidinfo.h"
; 
; /** return the status of the Dolby decoder */
; int getDolbyStatus(void);
; /** return the embedded audio status */
; char* getAudioStatusString(char* buffer);
; /** return the embedded audio status based on results from DSP */
; char* getDspAudioStatus(char* buffer);
; /** set the embedded audio status based on results from DSP */
; void setDspAudioStatus(char detect, char* groupFormat);
; 
; /** return the SDI input standard */
; int getSdiStandard(void);
; /** set the SDI input standard */
; void setSdiStandard(int value);
; 
; /** set the SDI input format */
; void setSdiFormat(VidInfo *info);
; /** return the SDI input format name */
; char* getSdiFormatName(char* buffer);
; 
; /** DEBUG:  set the status of the Dolby decoder */
; void setDolbyStatus(int value);
; /** DEBUG:  report the status of the embedded audio */
; //void setEmbFormat(int value);
; void setEmbFormat(uint32 value, uint8 groups);
; //void setEmbFormat(uint32 value, uint8 groups, uint8 val1, uint8 val2, uint8 val3, uint8 val4);
; 
; /** return the run status */
; int getRunStatus(void);
; /** set the run status */
; void setRunStatus(int value);
; 
; /** return the SDO format */
; int getSdoFormat(void);
; /** set the SDO format */
; void setSdoFormat(int value);
; 
; /** return the status of the DTS Card */
; int getDtsStatus(void);
; 
; /** return the DTS card model number */
; char* getDtsModelNo(char* buffer);
; 
; /** return the DTS card serial number */
; int32 getDtsSerialNo(void);
; 
; /** return the DTS card hardware revision */
; char* getDtsHardwareRevString(char* buffer);
; 
; /** return the DTS card firmware revision */
; char* getDtsFirmwareRevString(char* buffer);
; 
; /** return the DTS card algorithm revision */
; char* getDtsAlgorithmRevString(char* buffer);
; 
; /** updates the status of dts card */
; void setDtsStatus(int value);
; 
; /** return the embedded audio status */
; char* getXAudioStatusString(char* buffer);
; 
; /** set external audio format */
; void setExtFormat(uint8 value, uint8 groups);
; 
; /** returns the sring for live pulse parameter */
; char* getNlcLogLive(char* buffer);
; 
; /** reads the Model Number from Daughter board */
; uint8 readDtsModelNo(void);
; 
; /** read the DTS serial number from daughter board */
; uint8 readDtsSerialNo(void);
; 
; /** read the DTS hardware revision from daughter board */
; uint8 readDtsHardwareRev(void);
; 
; /** read the DTS firmware revision from daughter board */
; uint8 readDtsFirmwareRev(void);
; 
; /** read the DTS algorithm revision from daughter board */
; uint8 readDtsAlgorithmRev(void);
; 
; #endif
