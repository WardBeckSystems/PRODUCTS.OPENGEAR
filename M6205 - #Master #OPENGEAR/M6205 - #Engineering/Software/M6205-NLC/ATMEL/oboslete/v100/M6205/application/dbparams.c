/*******************************************************************************
 * FILENAME:
 *    dbparams.c
 *
 * PROJECT:
 *    M6205
 *
 * FILE DESCRIPTION:
 *    Dashboard status and control parameters for the M6205CE.
 *
 * REVISION HISTORY:
 *    Glenn Greig (26 August 2010)
 *      Created based on the OGP-SDK-AVR openGear AVR Software Development Kit,
 *      as licensed by Ross Video Limited.
 ******************************************************************************/

#include <stdio.h>
#include <string.h>

#include "dboids.h"
#include "dbparams.h"
#include "settings.h"
#include "sigstat.h"
#include "helptext.h"
#include "boardtype.h"

#include "common/checkarg.h"
#include "common/clock.h"
#include "common/product.h"
#include "common/ogpdef.h"
#include "common/types.h"

#include "params/intarray.h"
#include "params/intparam.h"
#include "params/intrange.h"
#include "params/intrangestep.h"
#include "params/intchoice.h"
#include "params/stringparam.h"
#include "params/stringchoice.h"
#include "params/paramdef.h"
#include "params/alarmtable.h"
#include "params/int32param.h"

#include "framework/parman.h"
#include "framework/parcomm.h"
#include "framework/stdparam.h"

//===========================================================================//
// Enable/disable choice used by several params
static const NamedChoice enableValues[] =
{
   {   1, "Enabled" },
   {   0, "Disabled" },
};

static IntConstraint enableChoice = MAKE_INT_CHOICE(enableValues);

//===========================================================================//
// product full name
static StringParam fullNameStringParam =
{
#ifdef DOLBY_DECODER
   "SD/HD/3G SDI Embedded Audio Processor w/ Dolby Decoder", 
#endif
#ifdef DTS_UPMIX
   "SD/HD/3G SDI Embedded Audio Processor w/ DTS UpMix",  // default value
#endif
#ifdef DTS_MULTIMERGE
   "SD/HD/3G SDI Embedded Audio Processor w/ DTS Multi-Merge",  // default value
#endif
#ifdef DTS_NLC
   "SD/HD/3G SDI Embedded Audio Processor w/ DTS NLC",
#endif					   

   64,                   // maximum length
   NULL,                 // get function
   NULL,                 // set function
   NULL                  // constraint
};

Param productFullNameParam =
{
   "Name",               // name
   OID_FULLCARDNAME,     // oid
   EETAG_NONE,           // read only
   ACCESS_READONLY,      // access
   PRECISION_NONE,       // precision
   WIDGET_TEXT_DISPLAY,  // widget
   &stringParamType,     // type
   &fullNameStringParam  // type-specific content
};

//===========================================================================//
// support web site
static StringParam websiteStringParam =
{
   "www.ward-beck.com",  // default value
   64,                   // maximum length
   NULL,                 // get function
   NULL,                 // set function
   NULL                  // constraint
};

Param supportWebsiteParam =
{
   "Website",            // name
   OID_WEBITE_URL,       // oid
   EETAG_NONE,           // read only
   ACCESS_READONLY,      // access
   PRECISION_NONE,       // precision
   WIDGET_TEXT_DISPLAY,  // widget
   &stringParamType,     // type
   &websiteStringParam   // type-specific content
};

//===========================================================================//
// SDI Format Name
static StringParam formatStringParam =
{
   "Unlocked",           // default value
   16,                   // maximum length
   getSdiFormatName,     // get function
   NULL,                 // set function
   NULL                  // constraint
};

Param sdiFormatParam =
{
   "SDI Format",         // name
   OID_SDI_FORMAT,       // oid
   EETAG_NONE,           // read only
   ACCESS_READONLY,      // access
   PRECISION_NONE,       // precision
   WIDGET_TEXT_DISPLAY,  // widget
   &stringParamType,     // type
   &formatStringParam    // type-specific content
};

//===========================================================================//
// Embedded audio status
static StringParam eAudioStringParam =
{
   "----  ----  ----  ----",  // default value
   24,                   // maximum length
   getAudioStatusString, // get function
   NULL,                 // set function
   NULL                  // constraint
};

Param eAudioStatusParam =
{
   "Embedded Audio",     // name
   OID_EAUDIO_STATUS,    // oid
   EETAG_NONE,           // read only
   ACCESS_READONLY,      // access
   PRECISION_NONE,       // precision
   WIDGET_TEXT_DISPLAY,  // widget
   &stringParamType,     // type
   &eAudioStringParam  // type-specific content
};

//===========================================================================//
/* Ali-Rem Start // Audio Status from DSP - DEBUG
static StringParam dspAudioStringParam =
{
   "----  ----  ----  ----",  // default value
   24,                   // maximum length
   getDspAudioStatus,    // get function
   NULL,                 // set function
   NULL                  // constraint
};

Param dspAudioStatusParam =
{
   "DSP Audio",          // name
   OID_DSP_AUDIO,        // oid
   EETAG_NONE,           // read only
   ACCESS_READONLY,      // access
   PRECISION_NONE,       // precision
   WIDGET_TEXT_DISPLAY,  // widget
   &stringParamType,     // type
   &dspAudioStringParam  // type-specific content
}; //Ali-Rem End */

//===========================================================================//
// SDI input status - Green if locked, otherwise red
static int getSdiStandardAlarm(void)
{
   return 1 << getSdiStandard();
}

const NamedAlarm stdAlarms[] =
{
   {  LOCK_NONE, ALARM_RED,    "Unlocked" },
   {  LOCK_SD,   ALARM_GREEN,  "Locked (SD)" },
   {  LOCK_HD,   ALARM_GREEN,  "Locked (HD)" },
   {  LOCK_3GA,  ALARM_GREEN,  "Locked (3G A)" },
   {  LOCK_3GB,  ALARM_RED,  "3GB Not Supported" },
};

static IntConstraint stdAlarmTable = MAKE_ALARM_TABLE(stdAlarms);

IntParam sdiStandardIntParam =
{
   0,                   // default value
   getSdiStandardAlarm, // get function
   NULL,                // set function
   &stdAlarmTable       // constraint
};

Param sdiStandardParam = 
{
   "SDI",                // name
   OID_SDI_STANDARD,     // oid
   EETAG_NONE,           // tag
   ACCESS_READONLY,      // access
   PRECISION_NONE,       // precision
   WIDGET_RADIO_HORIZONTAL,         // widget
   &intParamType,        // type
   &sdiStandardIntParam  // type-specific content
};

//===========================================================================//
// Dolby status
#ifdef DOLBY_DECODER
const NamedAlarm dolbyAlarms[] =
{
   { 0, ALARM_RED,   "Error" },
   { 1, ALARM_GREEN, "PCM" },
   { 2, ALARM_GREEN, "Dolby-AC3" },
   { 3, ALARM_GREEN, "Dolby-E" },
   { 4, ALARM_GREEN, "Compressed" },
   { 5, ALARM_GREEN, "OK" },
};
 
static IntConstraint dolbyAlarmTable = MAKE_ALARM_TABLE(dolbyAlarms);

IntParam dolbyStatusIntParam =
{
   0x01,                // default value
   getDolbyStatus,      // get function
   NULL,                // set function
   &dolbyAlarmTable     // constraint
};

Param dolbyStatusParam = 
{
   "Dolby Decoding",    // name
   OID_DOLBY_STATUS,    // oid
   EETAG_NONE,          // tag
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_NONE,         // widget
   &intParamType,       // type
   &dolbyStatusIntParam // type-specific content
};
#endif

//===========================================================================//
/* Ali-Rem Start // Audio group selection
static const NamedChoice sdoLevelValues[] =
{
   {  SDO_3G_A,  "Level A" },
   {  SDO_3G_B,  "Level B" },
   {  SDO_3G_IN, "Follow input" },
};

static IntConstraint sdoLevelChoice = MAKE_INT_CHOICE(sdoLevelValues);

static IntParam sdoLevelIntParam =
{
   SDO_3G_A,            // default value
   getSdoLevelSetting,  // get function
   setSdoLevelSetting,  // set function
   &sdoLevelChoice      // constraint
};

Param sdoLevelParam =
{
   "3G Output",             // name
   OID_SDO_3GLEVEL,         // oid
   OID_SDO_3GLEVEL,         // EE tag 
   ACCESS_READWRITE,        // access
   PRECISION_NONE,          // precision
   WIDGET_RADIO_HORIZONTAL, // widget
   &intParamType,           // type
   &sdoLevelIntParam        // type-specific content
}; //Ali-Rem End */

//===========================================================================//
// Audio group selection
static const NamedChoice audioGroupValues[] =
{
   {   0, "1" },
   {   1, "2" },
   {   2, "3" },
   {   3, "4" },
};

static IntConstraint audioGroupChoice = MAKE_INT_CHOICE(audioGroupValues);

static IntParam audioGroupIntParam =
{
   0,                   // default value
   getAudioGroups,      // get function
   setAudioGroups,      // set function
   &audioGroupChoice    // constraint
};

Param audioGroupParam =
{
   "Audio Groups Enabled",  // name
   OID_AUDIO_GROUPS,        // oid
   OID_AUDIO_GROUPS,        // EE tag 
   ACCESS_READWRITE,        // access
   PRECISION_NONE,          // precision
   WIDGET_RADIO_HORIZONTAL, // widget
   &intParamType,           // type
   &audioGroupIntParam      // type-specific content
};

//===========================================================================//
// Dolby decoder selection
#ifdef DOLBY_DECODER
static const NamedChoice dolbyValues[] =
{
   {   0, "AES 1" },
   {   1, "AES 2" },
   {   2, "AES 3" },
   {   3, "AES 4" },
};

static IntConstraint dolbyChoice = MAKE_INT_CHOICE(dolbyValues);

static IntParam dolbySelectIntParam =
{
   0,                   // default value
   getDolbySelector,    // get function
   setDolbySelector,    // set function
   &dolbyChoice    // constraint
};

Param dolbySelectParam =
{
   "Dolby Decoder Selector", // name
   OID_DOLBY_AUDIO_SOURCE,   // oid
   OID_DOLBY_AUDIO_SOURCE,   // EE tag 
   ACCESS_READWRITE,         // access
   PRECISION_NONE,           // precision
   WIDGET_RADIO_HORIZONTAL,  // widget
   &intParamType,            // type
   &dolbySelectIntParam      // type-specific content
};
#endif

//===========================================================================//
// Dialnorm selection
#ifdef DOLBY_DECODER
static IntParam dialnormIntParam =
{
   0,                   // default value
   getDialnormSetting,  // get function
   setDialnormSetting,  // set function
   &enableChoice        // constraint
};

Param dialnormParam =
{
   "Dialnorm",              // name
   OID_DIALNORM_SELECT,     // oid
   OID_DIALNORM_SELECT,     // EE tag 
   ACCESS_READWRITE,        // access
   PRECISION_NONE,          // precision
   WIDGET_RADIO_HORIZONTAL, // widget
   &intParamType,           // type
   &dialnormIntParam        // type-specific content
}; 
#endif

//===========================================================================//
/* Ali-Rem Start // PCM Delay selection - unused??
static IntParam pcmDelayIntParam =
{
   0,                   // default value
   getPcmDelaySetting,  // get function
   setPcmDelaySetting,  // set function
   &enableChoice        // constraint
};

Param pcmDelayParam =
{
   "Dialnorm",              // name
   OID_PCM_SELECTOR,        // oid
   OID_PCM_SELECTOR,        // EE tag 
   ACCESS_READWRITE,        // access
   PRECISION_NONE,          // precision
   WIDGET_RADIO_HORIZONTAL, // widget
   &intParamType,           // type
   &pcmDelayIntParam        // type-specific content
}; //Ali-Rem End */

//===========================================================================//
// Selection of audio source for outputs
/*Ali-Rem Start static const NamedChoice audioSourceValues[] =
{
   {   0, "Dolby" },
   {   1, "SDI" },
};

static IntConstraint audioSourceChoice = MAKE_INT_CHOICE(audioSourceValues); //Ali-Rem End */

//===========================================================================//
// Array headers providing element names
/* ALi-Rem Start static const NamedChoice groupValues[] =
{
   {  0, "Group 1" },
   {  1, "Group 2" },
   {  2, "Group 3" },
   {  3, "Group 4" },
};

static IntConstraint groupChoice = MAKE_INT_CHOICE(groupValues); // Ali-Rem End */

//===========================================================================//
/* Ali-Rem Start // array of group names
static uint8 groupName[4] = { 0, 1, 2, 3 };
static int getGroupName(int ix) { return groupName[ix]; }

IntArray groupNameIntArray =
{
   0,                   // default value
   4,                   // number of elements
   NULL,                // get current index
   getGroupName,        // get function
   NULL,                // set function
   &groupChoice         // constraint
};

Param groupHeaderParam =
{
   "SDO Group",          // name 
   OID_SDO_AUDIO_HEADER, // oid
   EETAG_NONE,           // tag
   ACCESS_READONLY,      // access
   PRECISION_NONE,       // precision
   WIDGET_ARRAY_HEADER_VERTICAL, // widget
   &intArrayType,        // type
   &groupNameIntArray    // type-specific content
}; //Ali-Rem End */

//===========================================================================//
/* Ali-Rem Start // Selection of audio source for SDI outputs
IntArray sdoAudioSourceIntArray =
{
   0,                     // default value
   4,                     // number of elements
   NULL,                  // get current index
   getSdoAudioSource,     // get function
   setSdoAudioSource,     // set function
   &audioSourceChoice     // constraint
};

Param sdoAudioSourceParam =
{
   "SDO Audio Source",      // name
   OID_SDO_AUDIO_SOURCE,    // oid
   OID_SDO_AUDIO_SOURCE,    // EE tag 
   ACCESS_READWRITE,        // access
   PRECISION_NONE,          // precision
   WIDGET_RADIO_HORIZONTAL, // widget
   &intArrayType,           // type
   &sdoAudioSourceIntArray  // type-specific content
}; //Ali-Rem End */

//===========================================================================//
/* Ali-Rem Start // array of AES output names
static uint8 aesName[4] = { 0, 1 };
static int getAesName(int ix) { return aesName[ix]; }

IntArray aesNameIntArray =
{
   0,                   // default value
   2,                   // number of elements
   NULL,                // get current index
   getAesName,          // get function
   NULL,                // set function
   &groupChoice         // constraint
};

Param aesHeaderParam =
{
   "AES Group",          // name 
   OID_AES_AUDIO_HEADER, // oid
   EETAG_NONE,           // tag
   ACCESS_READONLY,      // access
   PRECISION_NONE,       // precision
   WIDGET_ARRAY_HEADER_VERTICAL, // widget
   &intArrayType,        // type
   &aesNameIntArray      // type-specific content
}; //Ali-Rem End */

//===========================================================================//
/* Ali-Rem Start // Selection of audio source for AES outputs
IntArray aesAudioSourceIntArray =
{
   0,                   // default value
   2,                   // number of elements
   NULL,                // get current index
   getAesAudioSource,   // get function
   setAesAudioSource,   // set function
   &audioSourceChoice   // constraint
};

Param aesAudioSourceParam =
{
   "AES Audio Source",      // name
   OID_AES_AUDIO_SOURCE,    // oid
   OID_AES_AUDIO_SOURCE,    // EE tag 
   ACCESS_READWRITE,        // access
   PRECISION_NONE,          // precision
   WIDGET_RADIO_HORIZONTAL, // widget
   &intArrayType,           // type
   &aesAudioSourceIntArray  // type-specific content
}; //Ali-Rem End */

//===========================================================================//
/* Ali-Rem Start // DEBUG:  run state
static const NamedChoice runValues[] =
{
   {   0, "Paused"  },
   {   2, "Running" },
};

static IntConstraint runChoice = MAKE_INT_CHOICE(runValues);
static IntParam runStateIntParam =
{
   0,                   // default value
   getRunStatus,        // get function
   NULL,                // set function
   &runChoice           // constraint
};

Param runStateParam =
{
   "M6205 app",             // name
   OID_RUN_STATUS,          // oid
   EETAG_NONE,              // EE tag 
   ACCESS_READONLY,         // access
   PRECISION_NONE,          // precision
   WIDGET_DEFAULT,          // widget
   &intParamType,           // type
   &runStateIntParam        // type-specific content
}; //Ali-Rem End */

//===========================================================================//
/* Ali-Rem Start // DEBUG: SDO format
static const NamedChoice sdoValues[] =
{
   {   0x0B, "1080p60 or 1080p30" },
   {   0x0D, "1080p50 or 1080p25" },
   {   0x15, "1035i60" },
   {   0x14, "1080i50" },
   {   0x0A, "1080i60" },
   {   0x0C, "1080i50" },
   {   0x10, "1080p24" },
   {   0x11, "1080p24psF" },
   {   0x00, "720p60" },
   {   0x02, "720p30" },
   {   0x04, "720p50" },
   {   0x06, "720p25" },
   {   0x08, "720p24" },
   {   0x16, "SD 525" },
   {   0x17, "SD 525" },
   {   0x18, "SD 625" },
   {   0x19, "SD 525" },
   {   0x1A, "SD 625" },
   {   0x1B, "SD 525" },
   {   0x1D, "Unknown HD" },
   {   0x1E, "Unknown SD" },
   {   0x1F, "Unknown 3G" },
};
#define SDO_COUNT (sizeof(sdoValues)/sizeof(NamedChoice))

static char* getSdoFormatName(char* buffer)
{
   uint16 format = getSdoFormat();
   uint8 locked = format & 0x07;
   const char* lockstr = (locked == 0x07 ? "locked" : "unlocked"); 
   uint8 ix;

   format = (format >> 5) & 0x1F;
   
   for (ix = 0; ix < SDO_COUNT; ix++)
   {
      if (format == sdoValues[ix].value)
         break;
   }

   if (ix < SDO_COUNT)
   {
      csprintf(buffer, "%S (%02x) - %S", sdoValues[ix].name, format, lockstr);
   }
   else
   {
      csprintf(buffer, "Unknown format %02x (%S)", format, lockstr);
   }
   return buffer;
}

static StringParam sdoFormatStringParam =
{
   "Unlocked",           // default value
   64,                   // maximum length
   getSdoFormatName,     // get function
   NULL,                 // set function
   NULL                  // constraint
};

Param sdoFormatParam =
{
   "SDO Format",         // name
   OID_SDO_FORMAT,       // oid
   EETAG_NONE,           // read only
   ACCESS_READONLY,      // access
   PRECISION_NONE,       // precision
   WIDGET_TEXT_DISPLAY,  // widget
   &stringParamType,     // type
   &sdoFormatStringParam // type-specific content
}; //Ali-Rem End */

//===========================================================================//
// Save Audio Routing Settings
static const NamedChoice audioRoutSaveValues[] =
{
   {  0,   "Save" },
   {  1,   "Save" },
};

static IntConstraint audioRoutSaveChoice = MAKE_INT_CHOICE(audioRoutSaveValues);

static IntParam audioRoutSaveIntParam =
{
   0,        // default value
   NULL,         // get function
   setAudioRoutSave,         // set function
   &audioRoutSaveChoice         // constraint
};

Param audioRoutSaveParam =
{
   "Audio Routing Settings",        // name
   OID_AUDIO_ROUT_SAVE,    // oid
   EETAG_NONE,          // tag
   ACCESS_READWRITE,    // access
   PRECISION_NONE,      // precision
   WIDGET_BUTTON_PROMPT,// widget
   &intParamType,       // type
   &audioRoutSaveIntParam // type-specific content
};

//===========================================================================//
// Save Dolby Settings
#ifdef DOLBY_DECODER
static const NamedChoice dolbySaveValues[] =
{
   {  0,   "Save" },
   {  1,   "Save" },
};

static IntConstraint dolbySaveChoice = MAKE_INT_CHOICE(dolbySaveValues);

static IntParam dolbySaveIntParam =
{
   0,        // default value
   NULL,         // get function
   setDolbySave,         // set function
   &dolbySaveChoice         // constraint
};

Param dolbySaveParam =
{
   "Dolby Settings",        // name
   OID_DOLBY_SAVE,    // oid
   EETAG_NONE,          // tag
   ACCESS_READWRITE,    // access
   PRECISION_NONE,      // precision
   WIDGET_BUTTON_PROMPT,// widget
   &intParamType,       // type
   &dolbySaveIntParam // type-specific content
}; 
#endif

//===========================================================================//
// separator line 
static StringParam sep1StringParam =
{
   "Line Only",         // default value
   12,                  // maximum length
   NULL,                // get function
   NULL,                // set function
   NULL                 // constraint
};

Param separatorParam1 =
{
   "Sep-1",             // name
   OID_SEPARATOR_LINE,  // oid
   EETAG_NONE,          // tag
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_LINE_ONLY,    // widget
   &stringParamType,    // type
   &sep1StringParam     // type-specific content
};

//===========================================================================//
// hidden line 
static StringParam hidStringParam =
{
   "Hidden Line",         // default value
   20,                  // maximum length
   NULL,                // get function
   NULL,                // set function
   NULL                 // constraint
};

Param hiddenParam =
{
   "Hid",             // name
   OID_HIDDEN_LINE,  // oid
   EETAG_NONE,          // tag
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_HIDDEN,    // widget
   &stringParamType,    // type
   &hidStringParam     // type-specific content
};

//===========================================================================//
// DTS status
#ifndef DOLBY_DECODER
const NamedAlarm dtsAlarms[] =
{
   { 0, ALARM_RED,   "Error" },
   { 1, ALARM_GREEN, "Auto" },
   { 2, ALARM_GREEN, "Pass-Through" },
   { 3, ALARM_GREEN, "Upmix" },
   { 4, ALARM_GREEN, "OK" },
};
 
static IntConstraint dtsAlarmTable = MAKE_ALARM_TABLE(dtsAlarms);

IntParam dtsStatusIntParam =
{
   0x01,                // default value
   getDtsStatus,      // get function
   NULL,                // set function
   &dtsAlarmTable     // constraint
};

Param dtsStatusParam = 
{
   "DTS Function",    // name
   OID_DTS_STATUS,    // oid
   EETAG_NONE,          // tag
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_NONE,         // widget
   &intParamType,       // type
   &dtsStatusIntParam // type-specific content
};
#endif
//===========================================================================//
// DTS UpMix LFE Function
#ifdef DTS_UPMIX
static const NamedChoice dtsUmLfeFuncValues[] =
{
   {  0,  "Normal" },
   {  1,  "Mute" },
};

static IntConstraint dtsUmLfeFuncChoice = MAKE_INT_CHOICE(dtsUmLfeFuncValues);

static IntParam dtsUmLfeFuncIntParam =
{
   0,            // default value
   getDtsUmLfeFunc,  // get function
   setDtsUmLfeFunc,  // set function
   &dtsUmLfeFuncChoice      // constraint
};

Param dtsUmLfeFuncParam =
{
   "LFE Mode",             // name
   OID_DTS_UM_LFE,         // oid
   OID_DTS_UM_LFE,         // EE tag 
   ACCESS_READWRITE,        // access
   PRECISION_NONE,          // precision
   WIDGET_RADIO_HORIZONTAL, // widget
   &intParamType,           // type
   &dtsUmLfeFuncIntParam        // type-specific content
};
#endif
//===========================================================================//
// DTS UpMix Output Mode
#ifdef DTS_UPMIX
static const NamedChoice dtsUmOutModeValues[] =
{
   {  0,  "Bypass" },
   {  1,  "Stereo" },
   {  2,  "2.1"    },
   {  3,  "3.1"    },
   {  4,  "4.1"    },
   {  5,  "5.1"    },
   {  6,  "6.1"    },
   {  7,  "7.1"    },
};

static IntConstraint dtsUmOutModeChoice = MAKE_INT_CHOICE(dtsUmOutModeValues);

static IntParam dtsUmOutModeIntParam =
{
   0,            // default value
   getDtsUmOutMode,  // get function
   setDtsUmOutMode,  // set function
   &dtsUmOutModeChoice      // constraint
};

Param dtsUmOutModeParam =
{
   "Output Mode",             // name
   OID_DTS_UM_OUT_MODE,         // oid
   OID_DTS_UM_OUT_MODE,         // EE tag 
   ACCESS_READWRITE,        // access
   PRECISION_NONE,          // precision
   WIDGET_COMBO_BOX, // widget
   &intParamType,           // type
   &dtsUmOutModeIntParam        // type-specific content
};
#endif
//===========================================================================//
// Save DTS Upmix Settings
#ifdef DTS_UPMIX
static const NamedChoice dtsUpmixSaveValues[] =
{
   {  0,   "Save" },
   {  1,   "Save" },
};

static IntConstraint dtsUpmixSaveChoice = MAKE_INT_CHOICE(dtsUpmixSaveValues);

static IntParam dtsUpmixSaveIntParam =
{
   0,        // default value
   NULL,         // get function
   setDtsUpmixSave,         // set function
   &dtsUpmixSaveChoice         // constraint
};

Param dtsUpmixSaveParam =
{
   "UpMix Settings",        // name
   OID_DTS_UM_SAVE_SET,    // oid
   EETAG_NONE,          // tag
   ACCESS_READWRITE,    // access
   PRECISION_NONE,      // precision
   WIDGET_BUTTON_PROMPT,// widget
   &intParamType,       // type
   &dtsUpmixSaveIntParam // type-specific content
};
#endif
//===========================================================================//
// input header
static StringParam inputHeaderStringParam =
{
   "INPUT",  // default value
   20,                  // maximum length
   NULL,                // get function
   NULL,                // set function
   NULL                 // constraint
};

Param inputHeaderParam =
{
   "Input",               // name
   OID_INPUT_HEADER,  // oid
   EETAG_NONE,          // tag
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_TITLE_HEADER, // widget
   &stringParamType,    // type
   &inputHeaderStringParam  // type-specific content
};

//===========================================================================//
// output header
static StringParam outputHeaderStringParam =
{
   "OUTPUT",  // default value
   20,                  // maximum length
   NULL,                // get function
   NULL,                // set function
   NULL                 // constraint
};

Param outputHeaderParam =
{
   "",               // name
   OID_OUTPUT_HEADER,  // oid
   EETAG_NONE,          // tag
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_TITLE_HEADER, // widget
   &stringParamType,    // type
   &outputHeaderStringParam  // type-specific content
};

//===========================================================================//
// DTS Model Number
#ifndef DOLBY_DECODER
static IntParam dtsModelNoIntParam =
{
   32767,            // default value
   getDtsModelNo,  // get function
   NULL,  // set function
   NULL      // constraint
};

Param dtsModelNoParam =
{
   "Model No.",             // name
   OID_DTS_MODEL_NO,         // oid
   EETAG_NONE,         // EE tag 
   ACCESS_READONLY,        // access
   PRECISION_NONE,          // precision
   WIDGET_NONE, // widget
   &intParamType,           // type
   &dtsModelNoIntParam        // type-specific content
};
#endif
//===========================================================================//
// DTS Serial Number
#ifndef DOLBY_DECODER
static Int32Param dtsSerialNoInt32Param =
{
   99999999,            // default value
   getDtsSerialNo,  // get function
   NULL,  // set function
   NULL      // constraint
};

Param dtsSerialNoParam =
{
   "Serial No.",             // name
   OID_DTS_SERIAL_NO,         // oid
   EETAG_NONE,         // EE tag 
   ACCESS_READONLY,        // access
   PRECISION_NONE,          // precision
   WIDGET_NONE, // widget
   &int32ParamType,           // type
   &dtsSerialNoInt32Param        // type-specific content
};
#endif

//===========================================================================//
// DTS Hardware Revision
#ifndef DOLBY_DECODER
static StringParam dtsHardwareRevStringParam =
{
   "1.0",            // default value
   20, 				 //maximum length
   getDtsHardwareRevString,  // get function
   NULL,  // set function
   NULL      // constraint
};

Param dtsHardwareRevParam =
{
   "Hardware Revision",             // name
   OID_DTS_HARDWARE_REV,         // oid
   EETAG_NONE,         // EE tag 
   ACCESS_READONLY,        // access
   PRECISION_NONE,          // precision
   WIDGET_NONE, // widget
   &stringParamType,           // type
   &dtsHardwareRevStringParam        // type-specific content
};
#endif

//===========================================================================//
// DTS Firmware revision
#ifndef DOLBY_DECODER
static StringParam dtsFirmwareRevStringParam =
{
   "1.0",                // default value
   20,                   // maximum length
   getDtsFirmwareRevString, // get function
   NULL,                 // set function
   NULL                  // constraint
};

Param dtsFirmwareRevParam =
{
   "Firmware Revision",      // name
   OID_DTS_FIRMWARE_REV,    // oid
   EETAG_NONE,          // tag - store in RAM only
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_NONE,         // widget
   &stringParamType,    // type
   &dtsFirmwareRevStringParam // type-specific content
};
#endif

//===========================================================================//
// DTS Algorithm revision
#ifndef DOLBY_DECODER
static StringParam dtsAlgorithmRevStringParam =
{
   "1.0",                // default value
   20,                   // maximum length
   getDtsAlgorithmRevString, // get function
   NULL,                 // set function
   NULL                  // constraint
};

Param dtsAlgorithmRevParam =
{
   "DTS Algorithm Revision",      // name
   OID_DTS_ALGORITHM_REV,    // oid
   EETAG_NONE,          // tag - store in RAM only
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_NONE,         // widget
   &stringParamType,    // type
   &dtsAlgorithmRevStringParam // type-specific content
};
#endif

//===========================================================================//
// WBS LOGO
static StringParam wbsLogoStringParam =
{
   "<h3>Ward-Beck Systems</h3>",  // default value
   30,                   // maximum length
   NULL,                 // get function
   NULL,                 // set function
   NULL                  // constraint
};

Param wbsLogoParam =
{
   "",               // name
   OID_WBS_LOGO,     // oid
   EETAG_NONE,           // read only
   ACCESS_READONLY,      // access
   PRECISION_NONE,       // precision
   WIDGET_RICH_LABEL,  // widget
   &stringParamType,     // type
   &wbsLogoStringParam  // type-specific content
};

//===========================================================================//
// Settings Page
static StringParam setPageStringParam =
{
   "SETTINGS",  // default value
   10,                   // maximum length
   NULL,                 // get function
   NULL,                 // set function
   NULL                  // constraint
};

Param setPageParam =
{
   "",               // name
   OID_SETTINGS_PAGE,     // oid
   EETAG_NONE,           // read only
   ACCESS_READONLY,      // access
   PRECISION_NONE,       // precision
   WIDGET_PAGE_TAB,  // widget
   &stringParamType,     // type
   &setPageStringParam  // type-specific content
};

//===========================================================================//
// Help Page
static StringParam helpPageStringParam =
{
   "HELP",  // default value
   10,                   // maximum length
   NULL,                 // get function
   NULL,                 // set function
   NULL                  // constraint
};

Param helpPageParam =
{
   "",               // name
   OID_HELP_PAGE,     // oid
   EETAG_NONE,           // read only
   ACCESS_READONLY,      // access
   PRECISION_NONE,       // precision
   WIDGET_PAGE_TAB,  // widget
   &stringParamType,     // type
   &helpPageStringParam  // type-specific content
};

//===========================================================================//
// Dts input selection
#ifdef DTS_UPMIX
static const NamedChoice dtsValues[] =
{
   {   0, "Embedded AES 1" },
   {   1, "Embedded AES 2" },
   {   2, "Embedded AES 3" },
   {   3, "Embedded AES 4" },
};

static IntConstraint dtsChoice = MAKE_INT_CHOICE(dtsValues);

static IntParam dtsSelectIntParam =
{
   0,                   // default value
   getDtsSelector,    // get function
   setDtsSelector,    // set function
   &dtsChoice    // constraint
};

Param dtsSelectParam =
{
   "Upmix Input Selector", // name
   OID_DTS_UM_AUDIO_SOURCE,   // oid
   OID_DTS_UM_AUDIO_SOURCE,   // EE tag 
   ACCESS_READWRITE,         // access
   PRECISION_NONE,           // precision
   WIDGET_COMBO_BOX,  // widget
   &intParamType,            // type
   &dtsSelectIntParam      // type-specific content
}; 
#endif
//===========================================================================//
// DTS Help Text - Input Selector
#ifdef DTS_UPMIX
static StringParam helpDtsSelectorStringParam =
{
   "",  // default value
   240,                   // maximum length
   getHelpDtsSelector,                 // get function
   NULL,                 // set function
   NULL                  // constraint
};

Param helpDtsSelectorParam =
{
   "",               // name
   OID_HELP_DTS_SELECTOR,     // oid
   EETAG_NONE,           // read only
   ACCESS_READONLY,      // access
   PRECISION_NONE,       // precision
   WIDGET_RICH_LABEL,  // widget
   &stringParamType,     // type
   &helpDtsSelectorStringParam  // type-specific content
};
#endif

//===========================================================================//
// DTS Help Text - Output Mode
#ifdef DTS_UPMIX
static StringParam helpOutputModeStringParam =
{
   "",  // default value
   240,                   // maximum length
   getHelpOutputMode,                 // get function
   NULL,                 // set function
   NULL                  // constraint
};

Param helpOutputModeParam =
{
   "",               // name
   OID_HELP_OUTPUT_MODE,     // oid
   EETAG_NONE,           // read only
   ACCESS_READONLY,      // access
   PRECISION_NONE,       // precision
   WIDGET_RICH_LABEL,  // widget
   &stringParamType,     // type
   &helpOutputModeStringParam  // type-specific content
};
#endif

//===========================================================================//
// DTS Help Text - Output Mode 2
#ifdef DTS_UPMIX
static StringParam helpOutputMode2StringParam =
{
   "",  // default value
   240,                   // maximum length
   getHelpOutputMode2,                 // get function
   NULL,                 // set function
   NULL                  // constraint
};

Param helpOutputMode2Param =
{
   "",               // name
   OID_HELP_OUTPUT_MODE_2,     // oid
   EETAG_NONE,           // read only
   ACCESS_READONLY,      // access
   PRECISION_NONE,       // precision
   WIDGET_RICH_LABEL,  // widget
   &stringParamType,     // type
   &helpOutputMode2StringParam  // type-specific content
};
#endif

//===========================================================================//
// DTS Help Text - LFE Mode
#ifdef DTS_UPMIX
static StringParam helpLfeModeStringParam =
{
   "",  // default value
   240,                   // maximum length
   getHelpLfeMode,                 // get function
   NULL,                 // set function
   NULL                  // constraint
};

Param helpLfeModeParam =
{
   "",               // name
   OID_HELP_LFE_MODE,     // oid
   EETAG_NONE,           // read only
   ACCESS_READONLY,      // access
   PRECISION_NONE,       // precision
   WIDGET_RICH_LABEL,  // widget
   &stringParamType,     // type
   &helpLfeModeStringParam  // type-specific content
};
#endif
//===========================================================================//
// DTS Help Text - Save
#ifdef DTS_UPMIX
static StringParam helpDtsSaveStringParam =
{
   "",  // default value
   240,                   // maximum length
   getHelpDtsSave,                 // get function
   NULL,                 // set function
   NULL                  // constraint
};

Param helpDtsSaveParam =
{
   "",               // name
   OID_HELP_DTS_SAVE,     // oid
   EETAG_NONE,           // read only
   ACCESS_READONLY,      // access
   PRECISION_NONE,       // precision
   WIDGET_RICH_LABEL,  // widget
   &stringParamType,     // type
   &helpDtsSaveStringParam  // type-specific content
};
#endif

//===========================================================================//
// Audio Routing Help Text - Audio Groups
static StringParam helpAudioGroupsStringParam =
{
   "",  // default value
   240,                   // maximum length
   getHelpAudioGroups,                 // get function
   NULL,                 // set function
   NULL                  // constraint
};

Param helpAudioGroupsParam =
{
   "",               // name
   OID_HELP_AUDIO_GROUPS,     // oid
   EETAG_NONE,           // read only
   ACCESS_READONLY,      // access
   PRECISION_NONE,       // precision
   WIDGET_RICH_LABEL,  // widget
   &stringParamType,     // type
   &helpAudioGroupsStringParam  // type-specific content
};

//===========================================================================//
// Help Text - Dashboard Disabled
static StringParam helpDashDisabledStringParam =
{
   "",  // default value
   240,                   // maximum length
   getHelpDashDisabled,                 // get function
   NULL,                 // set function
   NULL                  // constraint
};

Param helpDashDisabledParam =
{
   "",               // name
   OID_HELP_DASH_DISABLED,     // oid
   EETAG_NONE,           // read only
   ACCESS_READONLY,      // access
   PRECISION_NONE,       // precision
   WIDGET_RICH_LABEL,  // widget
   &stringParamType,     // type
   &helpDashDisabledStringParam  // type-specific content
};

//===========================================================================//
// Audio Help Text - Save
static StringParam helpAudioSaveStringParam =
{
   "",  // default value
   240,                   // maximum length
   getHelpAudioSave,                 // get function
   NULL,                 // set function
   NULL                  // constraint
};

Param helpAudioSaveParam =
{
   "",               // name
   OID_HELP_AUDIO_SAVE,     // oid
   EETAG_NONE,           // read only
   ACCESS_READONLY,      // access
   PRECISION_NONE,       // precision
   WIDGET_RICH_LABEL,  // widget
   &stringParamType,     // type
   &helpAudioSaveStringParam  // type-specific content
};

//===========================================================================//
// DTS Multimerge Output Mode
#ifdef DTS_MULTIMERGE
static const NamedChoice dtsMmOutModeValues[] =
{
   {  0,  "In-Line" },
   {  1,  "Bypass" },
};

static IntConstraint dtsMmOutModeChoice = MAKE_INT_CHOICE(dtsMmOutModeValues);

static IntParam dtsMmOutModeIntParam =
{
   0,            // default value
   getDtsMmOutMode,  // get function
   setDtsMmOutMode,  // set function
   &dtsMmOutModeChoice      // constraint
};

Param dtsMmOutModeParam =
{
   "Output Mode",             // name
   OID_DTS_MM_OUT_MODE,         // oid
   OID_DTS_MM_OUT_MODE,         // EE tag 
   ACCESS_READWRITE,        // access
   PRECISION_NONE,          // precision
   WIDGET_RADIO_HORIZONTAL, // widget
   &intParamType,           // type
   &dtsMmOutModeIntParam        // type-specific content
};
#endif

//===========================================================================//
// DTS Multimerge Upmix Lfe Cutoff
#ifdef DTS_MULTIMERGE
static const NamedChoice dtsMmUmLfeCutValues[] =
{
   {  0,  "0" },
   {  1,  "60" },
   {  2,  "80" },
   {  3,  "100" },
   {  4,  "120" },
   {  5,  "140" },
};

static IntConstraint dtsMmUmLfeCutChoice = MAKE_INT_CHOICE(dtsMmUmLfeCutValues);

static IntParam dtsMmUmLfeCutIntParam =
{
   0,            // default value
   getDtsMmUmLfeCut,  // get function
   setDtsMmUmLfeCut,  // set function
   &dtsMmUmLfeCutChoice      // constraint
};

Param dtsMmUmLfeCutParam =
{
   "Upmix LFE Cutoff (Hz)",             // name
   OID_DTS_MM_UM_LFE_CUT,         // oid
   OID_DTS_MM_UM_LFE_CUT,         // EE tag 
   ACCESS_READWRITE,        // access
   PRECISION_NONE,          // precision
   WIDGET_COMBO_BOX, // widget
   &intParamType,           // type
   &dtsMmUmLfeCutIntParam        // type-specific content
};
#endif

//===========================================================================//
// DTS Multimerge Downmix Lfe Cutoff
#ifdef DTS_MULTIMERGE
static const NamedChoice dtsMmDmLfeCutValues[] =
{
   {  0,  "0" },
   {  1,  "60" },
   {  2,  "80" },
   {  3,  "100" },
   {  4,  "120" },
   {  5,  "140" },
};

static IntConstraint dtsMmDmLfeCutChoice = MAKE_INT_CHOICE(dtsMmDmLfeCutValues);

static IntParam dtsMmDmLfeCutIntParam =
{
   0,            // default value
   getDtsMmDmLfeCut,  // get function
   setDtsMmDmLfeCut,  // set function
   &dtsMmDmLfeCutChoice      // constraint
};

Param dtsMmDmLfeCutParam =
{
   "Downmix LFE Cutoff (Hz)",             // name
   OID_DTS_MM_DM_LFE_CUT,         // oid
   OID_DTS_MM_DM_LFE_CUT,         // EE tag 
   ACCESS_READWRITE,        // access
   PRECISION_NONE,          // precision
   WIDGET_COMBO_BOX, // widget
   &intParamType,           // type
   &dtsMmDmLfeCutIntParam        // type-specific content
};
#endif

//===========================================================================//
// Save DTS Multimerge Settings
#ifdef DTS_MULTIMERGE
static const NamedChoice dtsMmSaveValues[] =
{
   {  0,   "Save" },
   {  1,   "Save" },
};

static IntConstraint dtsMmSaveChoice = MAKE_INT_CHOICE(dtsMmSaveValues);

static IntParam dtsMmSaveIntParam =
{
   0,        // default value
   NULL,         // get function
   setDtsMmSave,         // set function
   &dtsMmSaveChoice         // constraint
};

Param dtsMmSaveParam =
{
   "Multi-Merge Settings",        // name
   OID_DTS_MM_SAVE_SET,    // oid
   EETAG_NONE,          // tag
   ACCESS_READWRITE,    // access
   PRECISION_NONE,      // precision
   WIDGET_BUTTON_PROMPT,// widget
   &intParamType,       // type
   &dtsMmSaveIntParam // type-specific content
};
#endif

//===========================================================================//
// DTS MM Help Text - Output Mode
#ifdef DTS_MULTIMERGE
static StringParam helpMmOutputModeStringParam =
{
   "",  // default value
   240,                   // maximum length
   getHelpMmOutputMode,  // get function
   NULL,                 // set function
   NULL                  // constraint
};

Param helpMmOutputModeParam =
{
   "",               // name
   OID_HELP_MM_OUTPUT_MODE,     // oid
   EETAG_NONE,           // read only
   ACCESS_READONLY,      // access
   PRECISION_NONE,       // precision
   WIDGET_RICH_LABEL,  // widget
   &stringParamType,     // type
   &helpMmOutputModeStringParam  // type-specific content
};
#endif

//===========================================================================//
// DTS MM Help Text - Upmix Lfe Cutoff
#ifdef DTS_MULTIMERGE
static StringParam helpMmUmLfeCutStringParam =
{
   "",  // default value
   240,                   // maximum length
   getHelpMmUmLfeCut,  // get function
   NULL,                 // set function
   NULL                  // constraint
};

Param helpMmUmLfeCutParam =
{
   "",               // name
   OID_HELP_MM_UM_LFE_CUT,     // oid
   EETAG_NONE,           // read only
   ACCESS_READONLY,      // access
   PRECISION_NONE,       // precision
   WIDGET_RICH_LABEL,  // widget
   &stringParamType,     // type
   &helpMmUmLfeCutStringParam  // type-specific content
};
#endif

//===========================================================================//
// DTS MM Help Text - Downmix Lfe Cutoff
#ifdef DTS_MULTIMERGE
static StringParam helpMmDmLfeCutStringParam =
{
   "",  // default value
   240,                   // maximum length
   getHelpMmDmLfeCut,  // get function
   NULL,                 // set function
   NULL                  // constraint
};

Param helpMmDmLfeCutParam =
{
   "",               // name
   OID_HELP_MM_DM_LFE_CUT,     // oid
   EETAG_NONE,           // read only
   ACCESS_READONLY,      // access
   PRECISION_NONE,       // precision
   WIDGET_RICH_LABEL,  // widget
   &stringParamType,     // type
   &helpMmDmLfeCutStringParam  // type-specific content
};
#endif

//===========================================================================//
// DTS MM Help Text - Save Button
#ifdef DTS_MULTIMERGE
static StringParam helpDtsMmSaveStringParam =
{
   "",  // default value
   240,                   // maximum length
   getHelpDtsMmSave,  // get function
   NULL,                 // set function
   NULL                  // constraint
};

Param helpDtsMmSaveParam =
{
   "",               // name
   OID_HELP_DTS_MM_SAVE,     // oid
   EETAG_NONE,           // read only
   ACCESS_READONLY,      // access
   PRECISION_NONE,       // precision
   WIDGET_RICH_LABEL,  // widget
   &stringParamType,     // type
   &helpDtsMmSaveStringParam  // type-specific content
};
#endif

//===========================================================================//
// Swap C/LFE
#ifdef AUDIO_SWAP
static const NamedChoice swapCLfeValues[] =
{
   {  0,  "C/LFE" },
   {  1,  "LFE/C" },
};

static IntConstraint swapCLfeChoice = MAKE_INT_CHOICE(swapCLfeValues);

static IntParam swapCLfeIntParam =
{
   0,            // default value
   getSwapCLfe,  // get function
   setSwapCLfe,  // set function
   &swapCLfeChoice      // constraint
};

Param swapCLfeParam =
{
   "Swap C and LFE",             // name
   OID_C_LFE_SWAP,         // oid
   OID_C_LFE_SWAP,         // EE tag 
   ACCESS_READWRITE,        // access
   PRECISION_NONE,          // precision
   WIDGET_RADIO_HORIZONTAL, // widget
   &intParamType,           // type
   &swapCLfeIntParam        // type-specific content
};
#endif

//===========================================================================//
// DTS Multimerge Input Source
#ifdef DTS_MULTIMERGE
static const NamedChoice dtsMmInSourceValues[] =
{
   {  0,  "AES1~AES3 (Auto)" },
   {  1,  "AES4 (Upmix)" },
};

static IntConstraint dtsMmInSourceChoice = MAKE_INT_CHOICE(dtsMmInSourceValues);

static IntParam dtsMmInSourceIntParam =
{
   0,            // default value
   getDtsMmInSource,  // get function
   setDtsMmInSource,  // set function
   &dtsMmInSourceChoice      // constraint
};

Param dtsMmInSourceParam =
{
   "Input Source (Mode)",             // name
   OID_DTS_MM_IN_SOURCE,         // oid
   OID_DTS_MM_IN_SOURCE,         // EE tag 
   ACCESS_READWRITE,        // access
   PRECISION_NONE,          // precision
   WIDGET_RADIO_HORIZONTAL, // widget
   &intParamType,           // type
   &dtsMmInSourceIntParam        // type-specific content
};
#endif

//===========================================================================//
// DTS MM Help Text - Input Source
#ifdef DTS_MULTIMERGE
static StringParam helpMmInSourceStringParam =
{
   "",  // default value
   240,                   // maximum length
   getHelpMmInSource,  // get function
   NULL,                 // set function
   NULL                  // constraint
};

Param helpMmInSourceParam =
{
   "",               // name
   OID_HELP_MM_IN_SOURCE,     // oid
   EETAG_NONE,           // read only
   ACCESS_READONLY,      // access
   PRECISION_NONE,       // precision
   WIDGET_RICH_LABEL,  // widget
   &stringParamType,     // type
   &helpMmInSourceStringParam  // type-specific content
};
#endif

//===========================================================================//
// Save DTS NLC Settings
#ifdef DTS_NLC
static const NamedChoice dtsNlcSaveValues[] =
{
   {  0,   "Save" },
   {  1,   "Save" },
};

static IntConstraint dtsNlcSaveChoice = MAKE_INT_CHOICE(dtsNlcSaveValues);

static IntParam dtsNlcSaveIntParam =
{
   0,        // default value
   NULL,         // get function
   setDtsNlcSave,         // set function
   &dtsNlcSaveChoice         // constraint
};

Param dtsNlcSaveParam =
{
   "NLC Settings",        // name
   OID_DTS_NLC_SAVE_SET,    // oid
   EETAG_NONE,          // tag
   ACCESS_READWRITE,    // access
   PRECISION_NONE,      // precision
   WIDGET_BUTTON_PROMPT,// widget
   &intParamType,       // type
   &dtsNlcSaveIntParam // type-specific content
};
#endif


//===========================================================================//
// DTS NLC Preset
#ifdef DTS_NLC
static const NamedChoice dtsNlcPresetValues[] =
{
   {  0,  "Light"        },
   {  1,  "Medium"       },
   {  2,  "Aggressive"   },
   {  3,  "User"		 },
};

static IntConstraint dtsNlcPresetChoice = MAKE_INT_CHOICE(dtsNlcPresetValues);

static IntParam dtsNlcPresetIntParam =
{
   0,            // default value
   getDtsNlcPreset,  // get function
   setDtsNlcPreset,  // set function
   &dtsNlcPresetChoice      // constraint
};

Param dtsNlcPresetParam =
{
   "Preset",             // name
   OID_DTS_NLC_PRESET,         // oid
   OID_DTS_NLC_PRESET,         // EE tag 
   ACCESS_READWRITE,        // access
   PRECISION_NONE,          // precision
   WIDGET_COMBO_BOX, // widget
   &intParamType,           // type
   &dtsNlcPresetIntParam        // type-specific content
};
#endif

//===========================================================================//
// DTS NLC Target Level
#ifdef DTS_NLC
static const int nlcTargetLevelValues[] =
{
     0, 40, //value min, max
   -40,  0, //display min, max
};

static IntConstraint nlcTargetLevelRange = MAKE_INT_RANGE(nlcTargetLevelValues);

static IntParam nlcTargetLevelIntParam =
{
   0,            // default value
   getNlcTargetLevel,  // get function
   setNlcTargetLevel,  // set function
   &nlcTargetLevelRange      // constraint
};

Param nlcTargetLevelParam =
{
   "Target Level (db)",             // name
   OID_NLC_TARGET_LEVEL,         // oid
   OID_NLC_TARGET_LEVEL,         // EE tag 
   ACCESS_READWRITE,        // access
   PRECISION_NONE,          // precision
   WIDGET_SLIDER_HORIZONTAL, // widget
   &intParamType,           // type
   &nlcTargetLevelIntParam        // type-specific content
};
#endif

//===========================================================================//
// DTS NLC Output Mode
#ifdef DTS_NLC
static const NamedChoice nlcOutputModeValues[] =
{
   {  0,  "In-line"        },
   {  1,  "Bypass"        },
};

static IntConstraint nlcOutputModeChoice = MAKE_INT_CHOICE(nlcOutputModeValues);

static IntParam nlcOutputModeIntParam =
{
   0,            // default value
   getNlcOutputMode,  // get function
   setNlcOutputMode,  // set function
   &nlcOutputModeChoice      // constraint
};

Param nlcOutputModeParam =
{
   "Output Mode",             // name
   OID_NLC_OUTPUT_MODE,         // oid
   OID_NLC_OUTPUT_MODE,         // EE tag 
   ACCESS_READWRITE,        // access
   PRECISION_NONE,          // precision
   WIDGET_RADIO_HORIZONTAL, // widget
   &intParamType,           // type
   &nlcOutputModeIntParam        // type-specific content
};
#endif

//===========================================================================//
// DTS NLC Aux Output Mode
#ifdef DTS_NLC
static const NamedChoice nlcAuxOutputModeValues[] =
{
   {  0,  "In-line"        },
   {  1,  "Bypass"         },
};

static IntConstraint nlcAuxOutputModeChoice = MAKE_INT_CHOICE(nlcAuxOutputModeValues);

static IntParam nlcAuxOutputModeIntParam =
{
   0,            // default value
   getNlcAuxOutputMode,  // get function
   setNlcAuxOutputMode,  // set function
   &nlcAuxOutputModeChoice      // constraint
};

Param nlcAuxOutputModeParam =
{
   "Aux Output Mode",             // name
   OID_NLC_AUX_OUT_MODE,         // oid
   OID_NLC_AUX_OUT_MODE,         // EE tag 
   ACCESS_READWRITE,        // access
   PRECISION_NONE,          // precision
   WIDGET_RADIO_HORIZONTAL, // widget
   &intParamType,           // type
   &nlcAuxOutputModeIntParam        // type-specific content
};
#endif

//===========================================================================//
// Info Page
/*static StringParam infoPageStringParam =
{
   "INFO",  // default value
   10,                   // maximum length
   NULL,                 // get function
   NULL,                 // set function
   NULL                  // constraint
};

Param infoPageParam =
{
   "",               // name
   OID_INFO_PAGE,     // oid
   EETAG_NONE,           // read only
   ACCESS_READONLY,      // access
   PRECISION_NONE,       // precision
   WIDGET_PAGE_TAB,  // widget
   &stringParamType,     // type
   &infoPageStringParam  // type-specific content
};*/

//===========================================================================//
// DTS NLC In Short Average
#ifdef DTS_NLC

static IntParam nlcInShortAvgIntParam =
{
   0,            // default value
   getNlcInShortAvg,  // get function
   NULL,  // set function
   NULL      // constraint
};

Param nlcInShortAvgParam =
{
   "Short Average",             // name
   OID_NLC_IN_SHORT_AVG,         // oid
   EETAG_NONE,         // EE tag 
   ACCESS_READONLY,        // access
   PRECISION_NONE,          // precision
   WIDGET_DEFAULT, // widget
   &intParamType,           // type
   &nlcInShortAvgIntParam        // type-specific content
};
#endif

//===========================================================================//
// DTS NLC In True Peak
#ifdef DTS_NLC

static IntParam nlcInTruePeakIntParam =
{
   0,            // default value
   getNlcInTruePeak,  // get function
   NULL,  // set function
   NULL      // constraint
};

Param nlcInTruePeakParam =
{
   "True Peak",             // name
   OID_NLC_IN_TRUE_PEAK,         // oid
   EETAG_NONE,         // EE tag 
   ACCESS_READONLY,        // access
   PRECISION_NONE,          // precision
   WIDGET_DEFAULT, // widget
   &intParamType,           // type
   &nlcInTruePeakIntParam        // type-specific content
};
#endif

//===========================================================================//
// DTS NLC Aux In Short Average
/*#ifdef DTS_NLC

static IntParam nlcAuxInShortAvgIntParam =
{
   0,            // default value
   getNlcAuxInShortAvg,  // get function
   NULL,  // set function
   NULL      // constraint
};

Param nlcAuxInShortAvgParam =
{
   "Aux Input Short Average",             // name
   OID_NLC_AUX_IN_AVG,         // oid
   EETAG_NONE,         // EE tag 
   ACCESS_READONLY,        // access
   PRECISION_NONE,          // precision
   WIDGET_DEFAULT, // widget
   &intParamType,           // type
   &nlcAuxInShortAvgIntParam        // type-specific content
};
#endif*/

//===========================================================================//
// DTS NLC Aux In True Peak
/*#ifdef DTS_NLC

static IntParam nlcAuxInTruePeakIntParam =
{
   0,            // default value
   getNlcAuxInTruePeak,  // get function
   NULL,  // set function
   NULL      // constraint
};

Param nlcAuxInTruePeakParam =
{
   "Aux Input True Peak",             // name
   OID_NLC_AUX_IN_PEAK,         // oid
   EETAG_NONE,         // EE tag 
   ACCESS_READONLY,        // access
   PRECISION_NONE,          // precision
   WIDGET_DEFAULT, // widget
   &intParamType,           // type
   &nlcAuxInTruePeakIntParam        // type-specific content
};
#endif*/

//===========================================================================//
// DTS NLC Out Short Average
#ifdef DTS_NLC

static IntParam nlcOutShortAvgIntArrayParam =
{
   0,            // default value
   getNlcOutShortAvg,  // get function
   NULL,  // set function
   NULL      // constraint
};

Param nlcOutShortAvgParam =
{
   "Short Average",             // name
   OID_NLC_OUT_SHORT_AVG,         // oid
   EETAG_NONE,         // EE tag 
   ACCESS_READONLY,        // access
   PRECISION_NONE,          // precision
   WIDGET_DEFAULT, // widget
   &intParamType,           // type
   &nlcOutShortAvgIntArrayParam        // type-specific content
};
#endif

//===========================================================================//
// DTS NLC Out True Peak
#ifdef DTS_NLC

static IntParam nlcOutTruePeakIntParam =
{
   0,            // default value
   getNlcOutTruePeak,  // get function
   NULL,  // set function
   NULL      // constraint
};

Param nlcOutTruePeakParam =
{
   "True Peak",             // name
   OID_NLC_OUT_TRUE_PEAK,         // oid
   EETAG_NONE,         // EE tag 
   ACCESS_READONLY,        // access
   PRECISION_NONE,          // precision
   WIDGET_DEFAULT, // widget
   &intParamType,           // type
   &nlcOutTruePeakIntParam        // type-specific content
};
#endif

//===========================================================================//
// DTS NLC Out Correction
#ifdef DTS_NLC

static IntParam nlcOutCorrectionIntParam =
{
   0,            // default value
   getNlcOutCorrection,  // get function
   NULL,  // set function
   NULL      // constraint
};

Param nlcOutCorrectionParam =
{
   "Correction",             // name
   OID_NLC_OUT_CORRECTION,         // oid
   EETAG_NONE,         // EE tag 
   ACCESS_READONLY,        // access
   PRECISION_NONE,          // precision
   WIDGET_DEFAULT, // widget
   &intParamType,           // type
   &nlcOutCorrectionIntParam        // type-specific content
};
#endif

//===========================================================================//
// DTS NLC Out Compression
#ifdef DTS_NLC

static IntParam nlcOutCompressionIntParam =
{
   0,            // default value
   getNlcOutCompression,  // get function
   NULL,  // set function
   NULL      // constraint
};

Param nlcOutCompressionParam =
{
   "Compression",             // name
   OID_NLC_OUT_COMPRESSION,         // oid
   EETAG_NONE,         // EE tag 
   ACCESS_READONLY,        // access
   PRECISION_NONE,          // precision
   WIDGET_DEFAULT, // widget
   &intParamType,           // type
   &nlcOutCompressionIntParam        // type-specific content
};
#endif

//===========================================================================//
// DTS NLC Aux Out Short Average
/*#ifdef DTS_NLC

static IntParam nlcAuxOutShortAvgIntParam =
{
   0,            // default value
   getNlcAuxOutShortAvg,  // get function
   NULL,  // set function
   NULL      // constraint
};

Param nlcAuxOutShortAvgParam =
{
   "Aux Output Short Average",             // name
   OID_NLC_AUX_OUT_AVG,         // oid
   EETAG_NONE,         // EE tag 
   ACCESS_READONLY,        // access
   PRECISION_NONE,          // precision
   WIDGET_DEFAULT, // widget
   &intParamType,           // type
   &nlcAuxOutShortAvgIntParam        // type-specific content
};
#endif*/

//===========================================================================//
// DTS NLC Aux Out True Peak
/*#ifdef DTS_NLC

static IntParam nlcAuxOutTruePeakIntParam =
{
   0,            // default value
   getNlcAuxOutTruePeak,  // get function
   NULL,  // set function
   NULL      // constraint
};

Param nlcAuxOutTruePeakParam =
{
   "Aux Output True Peak",             // name
   OID_NLC_AUX_OUT_PEAK,         // oid
   EETAG_NONE,         // EE tag 
   ACCESS_READONLY,        // access
   PRECISION_NONE,          // precision
   WIDGET_DEFAULT, // widget
   &intParamType,           // type
   &nlcAuxOutTruePeakIntParam        // type-specific content
};
#endif*/

//===========================================================================//
// DTS NLC Aux Out Correction
/*#ifdef DTS_NLC

static IntParam nlcAuxOutCorrectionIntParam =
{
   0,            // default value
   getNlcAuxOutCorrection,  // get function
   NULL,  // set function
   NULL      // constraint
};

Param nlcAuxOutCorrectionParam =
{
   "Aux Output Correction",             // name
   OID_NLC_AUX_OUT_CORR,         // oid
   EETAG_NONE,         // EE tag 
   ACCESS_READONLY,        // access
   PRECISION_NONE,          // precision
   WIDGET_DEFAULT, // widget
   &intParamType,           // type
   &nlcAuxOutCorrectionIntParam        // type-specific content
};
#endif*/

//===========================================================================//
// DTS NLC Aux Out Compression
/*#ifdef DTS_NLC

static IntParam nlcAuxOutCompressionIntParam =
{
   0,            // default value
   getNlcAuxOutCompression,  // get function
   NULL,  // set function
   NULL      // constraint
};

Param nlcAuxOutCompressionParam =
{
   "Aux Output Compression",             // name
   OID_NLC_AUX_OUT_COMP,         // oid
   EETAG_NONE,         // EE tag 
   ACCESS_READONLY,        // access
   PRECISION_NONE,          // precision
   WIDGET_DEFAULT, // widget
   &intParamType,           // type
   &nlcAuxOutCompressionIntParam        // type-specific content
};
#endif*/

//===========================================================================//
// nlc output array header horizontal
#ifdef DTS_NLC
static const NamedChoice nlcOutHeaderValues[] =
{
   {  0, "5.1 Output"  },
   {  1, "Aux Output"  },
};

static IntConstraint nlcOutHeaderChoice = MAKE_INT_CHOICE(nlcOutHeaderValues);

static int getNlcOutHeader(int ix) { return ix; }
static IntArray nlcOutHeaderIntArrayParam = 
{
   0,                   // default value
   2,                   // number of elements
   NULL,                // get current index
   getNlcOutHeader,      			// get function
   NULL,                // set function
   &nlcOutHeaderChoice     // constraint
};

Param nlcOutHeaderParam =
{
   "",           // name
   OID_NLC_OUT_HEADER,      // oid
   EETAG_NONE,          // tag
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_ARRAY_HEADER_HORIZONTAL, // widget
   &intArrayType,       // type
   &nlcOutHeaderIntArrayParam    // type-specific content
};
#endif

//===========================================================================//
// nlc input array header horizontal
#ifdef DTS_NLC
static const NamedChoice nlcInHeaderValues[] =
{
   {  0, "5.1 Input"  },
   {  1, "Aux Input"  },
};

static IntConstraint nlcInHeaderChoice = MAKE_INT_CHOICE(nlcInHeaderValues);

static int getNlcInHeader(int ix) { return ix; }
static IntArray nlcInHeaderIntArrayParam = 
{
   0,                   // default value
   2,                   // number of elements
   NULL,                // get current index
   getNlcInHeader,      			// get function
   NULL,                // set function
   &nlcInHeaderChoice     // constraint
};

Param nlcInHeaderParam =
{
   "",           // name
   OID_NLC_IN_HEADER,      // oid
   EETAG_NONE,          // tag
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_ARRAY_HEADER_HORIZONTAL, // widget
   &intArrayType,       // type
   &nlcInHeaderIntArrayParam    // type-specific content
};
#endif

//===========================================================================//
// DTS NLC USER Correction Ratio
#ifdef DTS_NLC
static const int nlcUserCorrectionRatioValues[] =
{
     0, 100, //value min, max
     0,   1, //display min, max
};

static IntConstraint nlcUserCorrectionRatioRange = MAKE_INT_RANGE(nlcUserCorrectionRatioValues);

static IntParam nlcUserCorrectionRatioIntParam =
{
   80,            // default value
   getNlcUserCorrectionRatio,  // get function
   setNlcUserCorrectionRatio,  // set function
   &nlcUserCorrectionRatioRange      // constraint
};

Param nlcUserCorrectionRatioParam =
{
   "Correction Ratio",             // name
   OID_NLC_USER_CORRECTION,         // oid
   OID_NLC_USER_CORRECTION,         // EE tag 
   ACCESS_READWRITE,        // access
   PRECISION_2,          // precision
   WIDGET_SLIDER_HORIZONTAL, // widget
   &intParamType,           // type
   &nlcUserCorrectionRatioIntParam        // type-specific content
};
#endif

//===========================================================================//
// DTS NLC USER Upper Threshold
#ifdef DTS_NLC
static const int nlcUserUpperThresholdValues[] =
{
     0, 20, //value min, max
     0, 20, //display min, max
};

static IntConstraint nlcUserUpperThresholdRange = MAKE_INT_RANGE(nlcUserUpperThresholdValues);

static IntParam nlcUserUpperThresholdIntParam =
{
   0,            // default value
   getNlcUserUpperThreshold,  // get function
   setNlcUserUpperThreshold,  // set function
   &nlcUserUpperThresholdRange      // constraint
};

Param nlcUserUpperThresholdParam =
{
   "Upper Threshold (db)",             // name
   OID_NLC_USER_UPPER_TH,         // oid
   OID_NLC_USER_UPPER_TH,         // EE tag 
   ACCESS_READWRITE,        // access
   PRECISION_NONE,          // precision
   WIDGET_SLIDER_HORIZONTAL, // widget
   &intParamType,           // type
   &nlcUserUpperThresholdIntParam        // type-specific content
};
#endif

//===========================================================================//
// DTS NLC USER Lower Threshold
#ifdef DTS_NLC
static const int nlcUserLowerThresholdValues[] =
{
     0, 20, //value min, max
     0, 20, //display min, max
};

static IntConstraint nlcUserLowerThresholdRange = MAKE_INT_RANGE(nlcUserLowerThresholdValues);

static IntParam nlcUserLowerThresholdIntParam =
{
   0,            // default value
   getNlcUserLowerThreshold,  // get function
   setNlcUserLowerThreshold,  // set function
   &nlcUserLowerThresholdRange      // constraint
};

Param nlcUserLowerThresholdParam =
{
   "Lower Threshold (db)",             // name
   OID_NLC_USER_LOWER_TH,         // oid
   OID_NLC_USER_LOWER_TH,         // EE tag 
   ACCESS_READWRITE,        // access
   PRECISION_NONE,          // precision
   WIDGET_SLIDER_HORIZONTAL, // widget
   &intParamType,           // type
   &nlcUserLowerThresholdIntParam        // type-specific content
};
#endif

//===========================================================================//
// DTS NLC USER Dead Band
#ifdef DTS_NLC
static const int nlcUserDeadBandValues[] =
{
     0, 20, //value min, max
     0, 10, //display min, max
};

static IntConstraint nlcUserDeadBandRange = MAKE_INT_RANGE(nlcUserDeadBandValues);

static IntParam nlcUserDeadBandIntParam =
{
   12,            // default value
   getNlcUserDeadBand,  // get function
   setNlcUserDeadBand,  // set function
   &nlcUserDeadBandRange      // constraint
};

Param nlcUserDeadBandParam =
{
   "Dead Band (db)",             // name
   OID_NLC_USER_DEAD_BAND,         // oid
   OID_NLC_USER_DEAD_BAND,         // EE tag 
   ACCESS_READWRITE,        // access
   PRECISION_1,          // precision
   WIDGET_SLIDER_HORIZONTAL, // widget
   &intParamType,           // type
   &nlcUserDeadBandIntParam        // type-specific content
};
#endif

//===========================================================================//
// DTS NLC USER Noise Floor
#ifdef DTS_NLC
static const int nlcUserNoiseFloorValues[] =
{
     0,  60, //value min, max
   -80, -20, //display min, max
};

static IntConstraint nlcUserNoiseFloorRange = MAKE_INT_RANGE(nlcUserNoiseFloorValues);

static IntParam nlcUserNoiseFloorIntParam =
{
   30,            // default value
   getNlcUserNoiseFloor,  // get function
   setNlcUserNoiseFloor,  // set function
   &nlcUserNoiseFloorRange      // constraint
};

Param nlcUserNoiseFloorParam =
{
   "Noise Floor (db)",             // name
   OID_NLC_USER_NOISE_FLOOR,         // oid
   OID_NLC_USER_NOISE_FLOOR,         // EE tag 
   ACCESS_READWRITE,        // access
   PRECISION_NONE,          // precision
   WIDGET_SLIDER_HORIZONTAL, // widget
   &intParamType,           // type
   &nlcUserNoiseFloorIntParam        // type-specific content
};
#endif

//===========================================================================//
// DTS NLC USER Attack/Rise
#ifdef DTS_NLC
static const int nlcUserAttackRiseValues[] =
{
     5, 150, //value min, max
     5, 150, //display min, max
};

static IntConstraint nlcUserAttackRiseRange = MAKE_INT_RANGE(nlcUserAttackRiseValues);

static IntParam nlcUserAttackRiseIntParam =
{
   50,            // default value
   getNlcUserAttackRise,  // get function
   setNlcUserAttackRise,  // set function
   &nlcUserAttackRiseRange      // constraint
};

Param nlcUserAttackRiseParam =
{
   "Attack/Rise (ms)",             // name
   OID_NLC_USER_ATTACK_RISE,         // oid
   OID_NLC_USER_ATTACK_RISE,         // EE tag 
   ACCESS_READWRITE,        // access
   PRECISION_NONE,          // precision
   WIDGET_SLIDER_HORIZONTAL, // widget
   &intParamType,           // type
   &nlcUserAttackRiseIntParam        // type-specific content
};
#endif

//===========================================================================//
// DTS NLC USER Release/Fall
#ifdef DTS_NLC
static const int nlcUserReleaseFallValues[] =
{
     20, 500, //value min, max
     20, 500, //display min, max
};

static IntConstraint nlcUserReleaseFallRange = MAKE_INT_RANGE(nlcUserReleaseFallValues);

static IntParam nlcUserReleaseFallIntParam =
{
   220,            // default value
   getNlcUserReleaseFall,  // get function
   setNlcUserReleaseFall,  // set function
   &nlcUserReleaseFallRange      // constraint
};

Param nlcUserReleaseFallParam =
{
   "Release/Fall (ms)",             // name
   OID_NLC_USER_RELEASE_FALL,         // oid
   OID_NLC_USER_RELEASE_FALL,         // EE tag 
   ACCESS_READWRITE,        // access
   PRECISION_NONE,          // precision
   WIDGET_SLIDER_HORIZONTAL, // widget
   &intParamType,           // type
   &nlcUserReleaseFallIntParam        // type-specific content
};
#endif

//===========================================================================//
// DTS NLC USER Frequency Shaping
#ifdef DTS_NLC
static const int nlcUserFrequencyShapingValues[] =
{
     0, 100, //value min, max
     0,   1, //display min, max
};

static IntConstraint nlcUserFrequencyShapingRange = MAKE_INT_RANGE(nlcUserFrequencyShapingValues);

static IntParam nlcUserFrequencyShapingIntParam =
{
   0,            // default value
   getNlcUserFrequencyShaping,  // get function
   setNlcUserFrequencyShaping,  // set function
   &nlcUserFrequencyShapingRange      // constraint
};

Param nlcUserFrequencyShapingParam =
{
   "Frequency Shaping",             // name
   OID_NLC_USER_FREQ_SHAPING,         // oid
   OID_NLC_USER_FREQ_SHAPING,         // EE tag 
   ACCESS_READWRITE,        // access
   PRECISION_2,          // precision
   WIDGET_SLIDER_HORIZONTAL, // widget
   &intParamType,           // type
   &nlcUserFrequencyShapingIntParam        // type-specific content
};
#endif

//===========================================================================//
// DTS NLC USER Compressor Threshold
#ifdef DTS_NLC
static const int nlcUserCompressorThresholdValues[] =
{
     0, 16, //value min, max
     0, 16, //display min, max
};

static IntConstraint nlcUserCompressorThresholdRange = MAKE_INT_RANGE(nlcUserCompressorThresholdValues);

static IntParam nlcUserCompressorThresholdIntParam =
{
   5,            // default value
   getNlcUserCompressorThreshold,  // get function
   setNlcUserCompressorThreshold,  // set function
   &nlcUserCompressorThresholdRange      // constraint
};

Param nlcUserCompressorThresholdParam =
{
   "Compressor Threshold (db)",             // name
   OID_NLC_USER_COMP_THRESH,         // oid
   OID_NLC_USER_COMP_THRESH,         // EE tag 
   ACCESS_READWRITE,        // access
   PRECISION_NONE,          // precision
   WIDGET_SLIDER_HORIZONTAL, // widget
   &intParamType,           // type
   &nlcUserCompressorThresholdIntParam        // type-specific content
};
#endif

//===========================================================================//
// DTS NLC USER Compressor Ratio
#ifdef DTS_NLC
static const int nlcUserCompressorRatioValues[] =
{
     0, 100, //value min, max
     0, 1, //display min, max
};

static IntConstraint nlcUserCompressorRatioRange = MAKE_INT_RANGE(nlcUserCompressorRatioValues);

static IntParam nlcUserCompressorRatioIntParam =
{
   50,            // default value
   getNlcUserCompressorRatio,  // get function
   setNlcUserCompressorRatio,  // set function
   &nlcUserCompressorRatioRange      // constraint
};

Param nlcUserCompressorRatioParam =
{
   "Compressor Ratio",             // name
   OID_NLC_USER_COMP_RATIO,         // oid
   OID_NLC_USER_COMP_RATIO,         // EE tag 
   ACCESS_READWRITE,        // access
   PRECISION_2,          // precision
   WIDGET_SLIDER_HORIZONTAL, // widget
   &intParamType,           // type
   &nlcUserCompressorRatioIntParam        // type-specific content
};
#endif


//===========================================================================//
// Save DTS NLC User Settings
#ifdef DTS_NLC
static const NamedChoice nlcUserSaveValues[] =
{
   {  0,   "Save" },
   {  1,   "Save" },
};

static IntConstraint nlcUserSaveChoice = MAKE_INT_CHOICE(nlcUserSaveValues);

static IntParam nlcUserSaveIntParam =
{
   0,        // default value
   NULL,         // get function
   setNlcUserSave,         // set function
   &nlcUserSaveChoice         // constraint
};

Param nlcUserSaveParam =
{
   "User Parameters",        // name
   OID_NLC_USER_SAVE,    // oid
   EETAG_NONE,          // tag
   ACCESS_READWRITE,    // access
   PRECISION_NONE,      // precision
   WIDGET_BUTTON_PROMPT,// widget
   &intParamType,       // type
   &nlcUserSaveIntParam // type-specific content
}; 
#endif

//===========================================================================//
// NLC User Parameters Page
#ifdef DTS_NLC
static StringParam nlcUserPageStringParam =
{
   "USER PARAMETERS",  // default value
   20,                   // maximum length
   NULL,                 // get function
   NULL,                 // set function
   NULL                  // constraint
};

Param nlcUserPageParam =
{
   "",               // name
   OID_NLC_USER_PAGE,     // oid
   EETAG_NONE,           // read only
   ACCESS_READONLY,      // access
   PRECISION_NONE,       // precision
   WIDGET_PAGE_TAB,  // widget
   &stringParamType,     // type
   &nlcUserPageStringParam  // type-specific content
};
#endif

/*******************************************************************************
 * All parameters are defined above.
 * The following section defines the list of params to be sent to DashBoard.
 ******************************************************************************/

Param * const dbParams[] =
{
   // product menu
   &productParam,
   &productFullNameParam,
   &supplierParam,
   &softwareParam,
   &supportWebsiteParam,

   // status menu
   &sdiStandardParam,
   &sdiFormatParam,
   &eAudioStatusParam,
#ifdef DOLBY_DECODER
   &dolbyStatusParam,
#endif
#ifndef DOLBY_DECODER   
   &dtsStatusParam, 
#endif   
   &wbsLogoParam, 

   //formating params
   &inputHeaderParam,
   &outputHeaderParam,
   &hiddenParam,
   &separatorParam1,
   &setPageParam,
   &helpPageParam,
#ifdef DTS_NLC
//   &infoPageParam,
   &nlcOutHeaderParam,
   &nlcInHeaderParam,
   &nlcUserPageParam,
#endif

   // audio routing menu
   &audioGroupParam,
   &audioRoutSaveParam,
   &helpAudioGroupsParam,
   &helpAudioSaveParam,
   &helpDashDisabledParam,
#ifdef AUDIO_SWAP
   &swapCLfeParam,
#endif

#ifdef DOLBY_DECODER
   // dolby menu
   &dolbySelectParam,
   &dialnormParam,
   &dolbySaveParam,
#endif
   
#ifndef DOLBY_DECODER
   //dts info menu
   &dtsModelNoParam,
   &dtsSerialNoParam,
   &dtsHardwareRevParam,
   &dtsFirmwareRevParam,
   &dtsAlgorithmRevParam,
#endif

#ifdef DTS_UPMIX
   //upmix menu
   &dtsUmLfeFuncParam,
   &dtsUmOutModeParam,
   &dtsUpmixSaveParam,
   &dtsSelectParam,

   &helpDtsSelectorParam,
   &helpOutputModeParam,
   &helpOutputMode2Param,
   &helpLfeModeParam,
   &helpDtsSaveParam,
#endif

#ifdef DTS_MULTIMERGE
   //Multimerge menu
   &dtsMmOutModeParam,
   &dtsMmUmLfeCutParam,
   &dtsMmDmLfeCutParam,
   &dtsMmSaveParam,
   &dtsMmInSourceParam,

   &helpMmOutputModeParam,
   &helpMmUmLfeCutParam,
   &helpMmDmLfeCutParam,
   &helpDtsMmSaveParam,
   &helpMmInSourceParam,
#endif

#ifdef DTS_NLC
   //NLC menu
   &dtsNlcSaveParam,
   &dtsNlcPresetParam,
   &nlcTargetLevelParam,
   &nlcOutputModeParam,
   &nlcAuxOutputModeParam,
   
   //NLC Info menu
   &nlcInShortAvgParam,
   &nlcInTruePeakParam,
//   &nlcAuxInShortAvgParam,
//   &nlcAuxInTruePeakParam,
   &nlcOutShortAvgParam,
   &nlcOutTruePeakParam,
   &nlcOutCorrectionParam,
   &nlcOutCompressionParam,
//   &nlcAuxOutShortAvgParam,
//   &nlcAuxOutTruePeakParam,
//   &nlcAuxOutCorrectionParam,
//   &nlcAuxOutCompressionParam,
   &nlcUserCorrectionRatioParam,
   &nlcUserUpperThresholdParam,
   &nlcUserLowerThresholdParam,
   &nlcUserDeadBandParam,
   &nlcUserNoiseFloorParam,
   &nlcUserAttackRiseParam,
   &nlcUserReleaseFallParam,
   &nlcUserFrequencyShapingParam,
   &nlcUserCompressorThresholdParam,
   &nlcUserCompressorRatioParam,
   &nlcUserSaveParam,
#endif      
};

#define numParams (sizeof(dbParams) / sizeof(Param*))

/**
 *  initialize all the params on boot
 */
void initParams(void)
{
   initParamManager(dbParams, numParams);
   addParamListener(reportToCan);
}

