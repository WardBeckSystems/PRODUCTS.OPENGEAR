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
#include "framework/logman.h"
#include "common/types.h"
#include "common/candrv.h"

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

static uint32 embAudioFormat = 0;
static uint8  embAudioGroups = 0;
static uint8  extAudioFormat = 0;
static uint8  extAudioPairs = 0;

#ifndef M6205A
#ifdef DOLBY_DECODER
static int dolbyStatus = 1;
#else
static int dtsStatus = 1;
static int dtsModelNo;
static int32 dtsSerialNo;
static uint8 dtsHardRevMaj;
static uint8 dtsHardRevMin;
static uint8 dtsFirmRevMaj;
static uint8 dtsFirmRevMin;
static uint8 dtsFirmRevRel;
static uint8 dtsAlgRevMaj;
static uint8 dtsAlgRevMin;
static uint8 dtsAlgRevRel;
#endif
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

/**
 * set embedded audio format
 */
void setEmbFormat(uint32 value, uint8 groups)
{
   if ((embAudioFormat != value)||(embAudioGroups != groups))
   {
      embAudioGroups = groups;
	  embAudioFormat = value;

      reportParamValue(OID_EAUDIO_STATUS);
   }
}

/**
 * set external audio format
 */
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
 * return the status of the DTS Card
 */
#ifndef M6205A
#ifndef DOLBY_DECODER
int getDtsStatus(void)
{
   return dtsStatus;
}
#endif
#endif

/**
 * return the DTS card model number
 */
#ifndef M6205A
#ifndef DOLBY_DECODER
char* getDtsModelNo(char* buffer)
{
   if (buffer != NULL)
      csprintf(buffer, "%04X%S", dtsModelNo, "");

   return buffer;
}   
#endif
#endif

/**
 * reads the Model Number from Daughter board
 */
#ifndef M6205A
#ifndef DOLBY_DECODER
uint8 readDtsModelNo(void)
{
   unsigned short mod = 0;

   if (Get_ModelNumber(0x00, &mod))
   {
      dtsModelNo = mod;
	  return 1;
   }	  
   else
   {
      dtsModelNo = 0;
      return 0;
   }
}   
#endif
#endif

/**
 * return the DTS card serial number
 */
#ifndef M6205A
#ifndef DOLBY_DECODER
int32 getDtsSerialNo(void)
{
   return dtsSerialNo;
}   
#endif
#endif

/**
 * read the DTS serial number from daughter board
 */
#ifndef M6205A
#ifndef DOLBY_DECODER
uint8 readDtsSerialNo(void)
{
   unsigned long ser = 0;

   if (Get_SerialNumber (0x00, &ser))
   {
      dtsSerialNo = ser; 
   	  return 1;
   }
   else
   {
      dtsSerialNo = 0; 
      return 0;
   }	  
}   
#endif
#endif

/**
 * return the DTS card hardware revision
 */
#ifndef M6205A
#ifndef DOLBY_DECODER
char* getDtsHardwareRevString(char* buffer)
{
   if (buffer != NULL)
      csprintf(buffer, "%d.%02d%S", dtsHardRevMaj, dtsHardRevMin, "");

   return buffer;
}   
#endif
#endif

/**
 * read the DTS hardware revision from daughter board
 */
#ifndef M6205A
#ifndef DOLBY_DECODER
uint8 readDtsHardwareRev(void)
{
   unsigned int hard = 0;

   if (Get_HardwareREV (0x00, &hard))
   {
      dtsHardRevMaj = (hard & 0x00FF);
	  dtsHardRevMin = (hard & 0xFF00) >> 8;
   	  return 1;
   }
   else
   {
      dtsHardRevMaj = 0;
	  dtsHardRevMin = 0;
   	  return 0;
   }
}   
#endif
#endif

/**
 * return the DTS card firmware revision
 */
#ifndef M6205A
#ifndef DOLBY_DECODER
char* getDtsFirmwareRevString(char* buffer)
{
   if (buffer != NULL)
      csprintf(buffer, "%d.%02d.%02d%S", dtsFirmRevMaj, dtsFirmRevMin, dtsFirmRevRel,"");

   return buffer;
}
#endif
#endif
/**
 * read the DTS firmware revision from daughter board
 */
#ifndef M6205A
#ifndef DOLBY_DECODER
uint8 readDtsFirmwareRev(void)
{
   unsigned long firm = 0;

   if (Get_FirmwareREV (0x00, &firm))
   {
      dtsFirmRevMaj = (firm & 0x000000FF);
      dtsFirmRevMin = (firm & 0x0000FF00) >> 8;
      dtsFirmRevRel = (firm & 0x00FF0000) >> 16; 
   	  return 1;
   }
   else
   {
      dtsFirmRevMaj = 0;
      dtsFirmRevMin = 0;
      dtsFirmRevRel = 0;
	  return 0; 
   }
}
#endif
#endif
/**
 * return the DTS card algorithm revision
 */
#ifndef M6205A
#ifndef DOLBY_DECODER
char* getDtsAlgorithmRevString(char* buffer)
{
   if (buffer != NULL)
      csprintf(buffer, "%d.%02d.%02d%S", dtsAlgRevMaj, dtsAlgRevMin, dtsAlgRevRel,"");

   return buffer;
}
#endif
#endif

/**
 * read the DTS algorithm revision from daughter board
 */
#ifndef M6205A
#ifndef DOLBY_DECODER
uint8 readDtsAlgorithmRev(void)
{
   unsigned long alg = 0;

   if (Get_DTSAlgorithmREV (0x00, &alg))
   {
      dtsAlgRevMaj = (alg & 0x00000FF);
      dtsAlgRevMin = (alg & 0x0000FF00) >> 8;
      dtsAlgRevRel = (alg & 0x00FF0000) >> 16;
	  return 1;
   }
   else
   {
      dtsAlgRevMaj = 0;
      dtsAlgRevMin = 0;
      dtsAlgRevRel = 0;
	  return 0;
   }
}
#endif
#endif

/**
 * updates the status of dts card
 */
#ifndef M6205A
#ifndef DOLBY_DECODER
void setDtsStatus(int value)
{
   // low bit is 1 for OK, 0 for error
//   uint8 status = ((value & BIT0) == 0 ? BIT0 : BIT5);
   uint8 status;
   if (value & BIT5)
   {
      status = BIT5;
   }
   else if (value & BIT0)
   {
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
#endif
/**
 * returns the sring for live pulse parameter
 */
char* getNlcLogLive(char* buffer)
{
/*   unsigned char dummytest[25];

   dummytest[0] = 0x00;
   dummytest[1] = 0x0F;
   dummytest[2] = 0x61;

   dummytest[3] = 19;

   dummytest[4] = 0xFE;
   dummytest[5] = 0xB5;
   dummytest[6] = 0xCA;
   dummytest[7] = 0xB4;

   dummytest[8] = 1;

   dummytest[9] = 0x01;
   dummytest[10] = 8;
   dummytest[11] = 0x00;
   dummytest[12] = 0x00;
   dummytest[13] = 0x10;
   dummytest[14] = 0x31;
   dummytest[15] = 0x9A;
   dummytest[16] = 0x52;
   dummytest[17] = 0x9E;
   dummytest[18] = 0xF3;
		 
   dummytest[19] = 0xFE;
   dummytest[20] = 0xB5;
   dummytest[21] = 0xCA;
   dummytest[22] = 0xB4;
	  
   // send a message via the CAN bus
   canSend(
             0x1E,         // source address
             0x00,         // destination address
             0xC9,         // message type
             23,           // message length
             dummytest     // message body
	      );  //*/

   buffer[ 0] = 0xFE;
   buffer[ 1] = 0xB5;
   buffer[ 2] = 0xCA;
   buffer[ 3] = 0xB4;

   buffer[ 4] = 0x01;

   buffer[ 5] = 0xE5;
   buffer[ 6] = 0x01;
   buffer[ 7] = 0x01;

   buffer[ 8] = 0xFE;
   buffer[ 9] = 0xB5;
   buffer[10] = 0xCA;
   buffer[11] = 0xB4;

   buffer[12] = 0x00; 
      
   return buffer;
}
