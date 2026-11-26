/*******************************************************************************
 * FILENAME:
 *    sigstat.c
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

#include <ioCAN128v.h>
#include <macros.h>

// system includes
#include <stdlib.h>
#include <stdio.h>
#include <string.h>

#include "sigstat.h"
#include "dboids.h"
#include "bits.h"
#include "vidinfo.h"
#include "dtsserial.h"
#include "boardtype.h"

#include "framework/parman.h"
#include "common/types.h"

#define UNLOCKED      0

#define SD_525        1
#define SD_625        2
#define SD_UNKNOWN    3

#define HD_720P_60    4
#define HD_720P_59    5
#define HD_720P_50    6
#define HD_720P_30    7
#define HD_720P_29    8
#define HD_720P_25    9
#define HD_720P_24   10
#define HD_720P_23   11

#define HD_1080I_60  12
#define HD_1080I_59  13
#define HD_1080I_50  14
#define HD_1080P_30  15
#define HD_1080P_29  16
#define HD_1080P_25  17
#define HD_1080P_24  18
#define HD_1080P_23  19
#define HD_UNKNOWN   20

#define G3_1080P_59  21
#define G3_1080P_60  22
#define G3_1080P_50  23
#define G3_UNKNOWN   24

#define AUDIO_FORMAT_NONE     0x00
#define AUDIO_FORMAT_PCM      0x80
#define AUDIO_FORMAT_COMP     0x88
#define AUDIO_FORMAT_DOLBY_E  0x8A
#define AUDIO_FORMAT_DOLBY_D  0x89

// structure for indexing format names 
typedef struct _NamedVal
{
   uint8 value;
   const char* name;
} NamedVal;

// the list of format names 
const NamedVal formatTable[] =
{
   { UNLOCKED,    "Unlocked" },
   { SD_525,      "SD 525" },
   { SD_625,      "SD 625" },
   { SD_UNKNOWN,  "Unknown SD" },

   { HD_720P_60,  "HD 720p/60" },
   { HD_720P_59,  "HD 720p/59.94" },
   { HD_720P_50,  "HD 720p/50" },
   { HD_720P_30,  "HD 720p/30" },
   { HD_720P_29,  "HD 720p/29.97" },
   { HD_720P_25,  "HD 720p/25" },
   { HD_720P_24,  "HD 720p/24" },
   { HD_720P_23,  "HD 720p/23.98" },

   { HD_1080I_60, "HD 1080i/60" },
   { HD_1080I_59, "HD 1080i/59.94" },
   { HD_1080I_50, "HD 1080i/50" },

   { HD_1080P_30, "HD 1080p/30" },
   { HD_1080P_29, "HD 1080p/29.97" },
   { HD_1080P_25, "HD 1080p/25" },
   { HD_1080P_24, "HD 1080p/24" },
   { HD_1080P_23, "HD 1080p/23.98" },
   { HD_UNKNOWN, "Unknown HD" },

   { G3_1080P_60, "3G 1080p/60" },
   { G3_1080P_59, "3G 1080p/59.94" },
   { G3_1080P_50, "3G 1080p/50" },
   { G3_UNKNOWN,  "Unknown 3G" },
};
#define NUM_FMT (sizeof(formatTable)/sizeof(NamedVal))

// the list of format names 
const NamedVal audioTable[] =
{
   { AUDIO_FORMAT_NONE,     "--" },
   { AUDIO_FORMAT_PCM,      "PP" },
   { AUDIO_FORMAT_COMP,     "CC" },
   { AUDIO_FORMAT_DOLBY_E,  "EE" },
   { AUDIO_FORMAT_DOLBY_D,  "DD" },
};
#define NUM_AUDIO (sizeof(audioTable)/sizeof(NamedVal))

// local storage of most recent signal status
static int sdiFormat = UNLOCKED;
static int sdiStandard = LOCK_NONE;
static int sdiStatus = 1;
static int embFormat = 0;

static uint32 embAudioFormat = 0;
static uint8  embAudioGroups = 0;
static uint8  extAudioFormat = 0;
static uint8  extAudioPairs = 0;

#ifdef DOLBY_DECODER
static int dolbyStatus = 1;
#endif

#ifndef DOLBY_DECODER
static int dtsStatus = 1;
static int dtsModelNo = 32767 ;
static int32 dtsSerialNo = 99999999;
static uint8 dtsHardRevMaj = 1;
static uint8 dtsHardRevMin = 2;
static uint8 dtsFirmRevMaj = 1;
static uint8 dtsFirmRevMin = 2;
static uint8 dtsFirmRevRel = 3;
static uint8 dtsAlgRevMaj = 1;
static uint8 dtsAlgRevMin = 2;
static uint8 dtsAlgRevRel = 3;
#endif

/*******************************************************************************
 * External get functions (used by Dashboard params)
 ******************************************************************************/

/**
 * return the SDI input standard
 */
int getSdiStandard(void)
{
   return sdiStandard;
}

/**
 * set the SDI input standard
 */
void setSdiStandard(int newStandard)
{
   if (newStandard != sdiStandard)
   {
      sdiStandard = newStandard;
      reportParamValue(OID_SDI_STANDARD);
   }
}

/**
 * return the SDI input format
 */
int getSdiFormat(void)
{
   return sdiFormat;
}

/**
 * return the SDI input format
 */
uint8 parseSdiFormat(VidInfo *info)
{
   uint8 m1001 = (info->mValue == M_1001);

   // SD cases
   if (info->standard == LOCK_SD)
   {
      if (info->totalLines == 525)
         return SD_525;
      else if (info->totalLines == 625)
         return SD_625;
      else
         return SD_UNKNOWN;
   }
   // HD cases
   else if (info->standard == LOCK_HD)
   {
      switch (info->format)
      {
         case 0x00:
            return (m1001 ? HD_720P_59 : HD_720P_60);
         case 0x02:
            return (m1001 ? HD_720P_29 : HD_720P_30);
         case 0x04:
            return HD_720P_50;
         case 0x06:
            return HD_720P_25;
         case 0x08:
            return (m1001 ? HD_720P_23 : HD_720P_24);
         case 0x0A:
            return (m1001 ? HD_1080I_59 : HD_1080I_60);
         case 0x0B:
            return (m1001 ? HD_1080P_29 : HD_1080P_30);
         case 0x0C:
            return HD_1080I_50;
         case 0x0D:
            return HD_1080P_25;
         case 0x10:
            return (m1001 ? HD_1080P_23 : HD_1080P_24);
      }
      return HD_UNKNOWN;
   }
   // 3G cases
   else if (info->standard == LOCK_3GA ||
            info->standard == LOCK_3GB)
   {
      if (info->format == 0x2B)
         return (m1001 ? G3_1080P_59 : G3_1080P_60);
      else if (info->format == 0x2D)
         return G3_1080P_50;
      else
         return G3_UNKNOWN;
   }
   else
      return UNLOCKED;
}

/**
 * return the SDI input format
 */
void setSdiFormat(VidInfo *info)
{
   uint8 newFormat = parseSdiFormat(info);
   if (newFormat != sdiFormat)
   {
      sdiFormat = newFormat;
      reportParamValue(OID_SDI_FORMAT);
   }
}

/**
 * return the SDI input format name
 */
char* getSdiFormatName(char* buffer)
{
   uint8 ix;
   for (ix = 0; ix < NUM_FMT; ix++)
   {
      if (sdiFormat == formatTable[ix].value)
         break;
   }
   if (ix >= NUM_FMT)
      ix = 0;
   
   cstrcpy(buffer, formatTable[ix].name);
   if (sdiStandard == LOCK_3GB)
       cstrcpy(buffer, "3GB Not Supported");
   return buffer;
}

/**
 * return the status of the Dolby decoder
 */
#ifdef DOLBY_DECODER
int getDolbyStatus(void)
{
   return dolbyStatus;
}
#endif

/**
 * return the embedded audio status
 */
char* getAudioStatusString(char* buffer)
{
   const char* pcm = "PP";
   const char* cmp = "CC";
   const char* none = "--";
   const char* dolbyd = "DD"; 
   const char* dolbye = "EE"; 
   const char* space = "  ";
   uint8 group;
   uint8 pair;

   cstrcpy(buffer, "");
   
   for (group = 0; group < 4; group++)
   {
      uint32 temp;
	  
	  pair = 2 * group;
	  temp = 0x0F;
	  temp <<= (4 * pair);
	  temp &= embAudioFormat;
	  temp >>= (4 * pair);
//	  cprintf("group %d pair %d = %02X\n", group,pair,temp);   
	       
      if (pair > 0)
         cstrcat(buffer, space);

      if (embAudioGroups & (1 << group))
	  {
	     if (temp & BIT3)
		 {
		    if (temp == 9)
			   cstrcat(buffer, dolbyd);
			else if (temp == 10)
			   cstrcat(buffer, dolbye);
			else
			   cstrcat(buffer, cmp);
		 }	               
         else
		 {   
		    cstrcat(buffer, pcm);
		 }
	  }     
	  else
	  {
	     cstrcat(buffer, none);
	  }
	  pair++;
	  temp = 0x0F;
	  temp <<= (4 * pair);
	  temp &= embAudioFormat;
	  temp >>= (4 * pair);
//	  cprintf("group %d pair %d = %02X\n", group,pair,temp);   
	       
      if (embAudioGroups & (1 << group))
	  {
	     if (temp & BIT3)
		 {
		    if (temp == 9)
			   cstrcat(buffer, dolbyd);
			else if (temp == 10)
			   cstrcat(buffer, dolbye);
			else
			   cstrcat(buffer, cmp);
		 }	               
         else
		 {   
		    cstrcat(buffer, pcm);
		 }
	  }     
	  else
	  {
	     cstrcat(buffer, none);
	  }
   }

   return buffer;
}

/**
 * return the external audio status
 */
char* getXAudioStatusString(char* buffer)
{
   const char* pcm = "PP";
   const char* cmp = "CC";
   const char* none = "--";
   const char* dolbyd = "DD"; 
   const char* dolbye = "EE"; 
   const char* space = "  ";
   uint8 group;
   uint8 pair;

   cstrcpy(buffer, "");
   
   for (group = 0; group < 1; group++)
   {
      uint32 temp;
	  
	  pair = 2 * group;
	  temp = 0x0F;
	  temp <<= (4 * pair);
	  temp &= extAudioFormat;
	  temp >>= (4 * pair);
//	  cprintf("group %d pair %d = %02X\n", group,pair,temp);   
	       
      if (pair > 0)
         cstrcat(buffer, space);

      if (extAudioPairs & (1 << pair))
	  {
	     if (temp & BIT3)
		 {
		    if (temp == 9)
			   cstrcat(buffer, dolbyd);
			else if (temp == 10)
			   cstrcat(buffer, dolbye);
			else
			   cstrcat(buffer, cmp);
		 }	               
         else
		 {   
		    cstrcat(buffer, pcm);
		 }
	  }     
	  else
	  {
	     cstrcat(buffer, none);
	  }
	  pair++;
	  temp = 0x0F;
	  temp <<= (4 * pair);
	  temp &= extAudioFormat;
	  temp >>= (4 * pair);
//	  cprintf("group %d pair %d = %02X\n", group,pair,temp);   
	       
      if (extAudioPairs & (1 << pair))
	  {
	     if (temp & BIT3)
		 {
		    if (temp == 9)
			   cstrcat(buffer, dolbyd);
			else if (temp == 10)
			   cstrcat(buffer, dolbye);
			else
			   cstrcat(buffer, cmp);
		 }	               
         else
		 {   
		    cstrcat(buffer, pcm);
		 }
	  }     
	  else
	  {
	     cstrcat(buffer, none);
	  }
   }

   return buffer;
}

/**
 * DEBUG:  set the status of the Dolby decoder
 */
#ifdef DOLBY_DECODER
void setDolbyStatus(int value)
{
   // low bit is 1 for OK, 0 for error
   uint8 status = ((value & BIT0) == 0 ? BIT0 : BIT5);
   
   if (dolbyStatus != status)
   {
      dolbyStatus = status;
      reportParamValue(OID_DOLBY_STATUS);
   }
}
#endif

void setEmbFormat(uint32 value, uint8 groups)
{
   if ((embAudioFormat != value)||(embAudioGroups != groups))
   {
      embAudioGroups = groups;
	  embAudioFormat = value;

      reportParamValue(OID_EAUDIO_STATUS);
   }
}

void setExtFormat(uint8 value, uint8 groups)
{
   if ((extAudioFormat != value)||(extAudioPairs != groups))
   {
      extAudioPairs = groups;
	  extAudioFormat = value;

      reportParamValue(OID_XAUDIO_STATUS);
   }
}

/**
 * return the run status 
 */
static uint8 runStatus = 2;
int getRunStatus(void)
{
   return runStatus;
}

/** set the run status */
/* Ali-Rem Start void setRunStatus(int value)
{
   if (value < 2)
      value = 0;
   else
      value = 2;
      
   if (value != runStatus)
   {
      runStatus = value;
      reportParamValue(OID_RUN_STATUS);
   }
} //Ali-Rem End */

/**
 * return the SDO format 
 */
static uint16 sdoFormat = 0;
int getSdoFormat(void)
{
   return sdoFormat;
}

/** 
 * set the SDO format 
 */
/* Ali-Rem Start void setSdoFormat(int value)
{
   if (value != sdoFormat)
   {
      sdoFormat = value;
      reportParamValue(OID_SDO_FORMAT);
   }
} //Ali-Rem End */

//Ali-Add Start
/**
 * return the status of the DTS Card
 */
#ifndef DOLBY_DECODER
int getDtsStatus(void)
{
   return dtsStatus;
}
#endif

/**
 * return the DTS card model number
 */
#ifndef DOLBY_DECODER
int getDtsModelNo(void)
{
   unsigned short mod = 0;

   if (Get_ModelNumber(0x00, &mod))
      dtsModelNo = mod;
   else
      dtsModelNo = 0;

   return dtsModelNo;
}   
#endif

/**
 * return the DTS card serial number
 */
#ifndef DOLBY_DECODER
int32 getDtsSerialNo(void)
{
   unsigned long ser = 0;

   if (Get_SerialNumber (0x00, &ser))
      dtsSerialNo = ser; 
   else
      dtsSerialNo = 0; 

   return dtsSerialNo;
}   
#endif

/**
 * return the DTS card hardware revision
 */
#ifndef DOLBY_DECODER
char* getDtsHardwareRevString(char* buffer)
{
   unsigned int hard = 0;

   if (Get_HardwareREV (0x00, &hard))
   {
      dtsHardRevMaj = (hard & 0x00FF);
	  dtsHardRevMin = (hard & 0xFF00) >> 8;
   }
   else
   {
      dtsHardRevMaj = 0;
	  dtsHardRevMin = 0;
   }
   
   if (buffer != NULL)
      csprintf(buffer, "%d.%02d%S", dtsHardRevMaj, dtsHardRevMin, "");

   return buffer;
}   
#endif

/**
 * return the DTS card firmware revision
 */
#ifndef DOLBY_DECODER
char* getDtsFirmwareRevString(char* buffer)
{
   unsigned long firm = 0;

   if (Get_FirmwareREV (0x00, &firm))
   {
      dtsFirmRevMaj = (firm & 0x000000FF);
      dtsFirmRevMin = (firm & 0x0000FF00) >> 8;
      dtsFirmRevRel = (firm & 0x00FF0000) >> 16; 
   }
   else
   {
      dtsFirmRevMaj = 0;
      dtsFirmRevMin = 0;
      dtsFirmRevRel = 0; 
   }

   if (buffer != NULL)
      csprintf(buffer, "%d.%02d.%02d%S", dtsFirmRevMaj, dtsFirmRevMin, dtsFirmRevRel,"");

   return buffer;
}
#endif

/**
 * return the DTS card algorithm revision
 */
#ifndef DOLBY_DECODER
char* getDtsAlgorithmRevString(char* buffer)
{
   unsigned long alg = 0;

   if (Get_DTSAlgorithmREV (0x00, &alg))
   {
      dtsAlgRevMaj = (alg & 0x00000FF);
      dtsAlgRevMin = (alg & 0x0000FF00) >> 8;
      dtsAlgRevRel = (alg & 0x00FF0000) >> 16;
   }
   else
   {
      dtsAlgRevMaj = 0;
      dtsAlgRevMin = 0;
      dtsAlgRevRel = 0;
   }
   
   if (buffer != NULL)
      csprintf(buffer, "%d.%02d.%02d%S", dtsAlgRevMaj, dtsAlgRevMin, dtsAlgRevRel,"");

   return buffer;
}
#endif

/**
 * updates the status of dts card
 */
#ifndef DOLBY_DECODER
void setDtsStatus(int value)
{
   // low bit is 1 for OK, 0 for error
//   uint8 status = ((value & BIT0) == 0 ? BIT0 : BIT5);
   uint8 status;
   if (value & BIT0)
   {
/*      unsigned long temp = 0;
	  
	  if (Get_MMR_Mode(0x04, &temp))
	  {
         cprintf("Mode = %d\n",temp);
	     if (temp == 0)
		    status = BIT1;
	     else if (temp == 1)
		    status = BIT2;
	     else if (temp == 2)
		    status = BIT3;
		 else
		    status = BIT0;
      }
	  else */
	     status = BIT4;
   }
   else
   {
      status = BIT0; 
   }
   
   if (dtsStatus != status)
   {
      dtsStatus = status;
      reportParamValue(OID_DTS_STATUS);
   }
}
#endif

/**
 * return the embedded audio status
 */
/*char* getXAudioStatusString(char* buffer)
{
   const char* pcm = "PP";
   const char* cmp = "CC";
   const char* none = "--";
   const char* dolbyd = "DD"; 
   const char* dolbye = "EE"; 
   const char* space = "  ";
   uint8 group;
   uint8 pair;

   cstrcpy(buffer, "");
   
   for (group = 0; group < 1; group++)
   {
	  pair = 2 * group;
      if (pair > 0)
         cstrcat(buffer, space);
      cstrcat(buffer, none);
	  pair++;
      cstrcat(buffer, none);
   }

   return buffer;
}*/
