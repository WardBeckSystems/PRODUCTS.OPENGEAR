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

#include "common/checkarg.h"
#include "common/clock.h"
#include "common/product.h"
#include "common/ogpdef.h"

#include "params/intarray.h"
#include "params/intparam.h"
#include "params/intrange.h"
#include "params/intrangestep.h"
#include "params/intchoice.h"
#include "params/stringparam.h"
#include "params/stringchoice.h"
#include "params/paramdef.h"
#include "params/alarmtable.h"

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
   "MD-SDI Embedded Audio Processor w/ Dolby Decoding",  // default value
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
// Audio Status from DSP - DEBUG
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
};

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
   {  LOCK_3GB,  ALARM_GREEN,  "Locked (3G B)" },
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

//===========================================================================//
// Audio group selection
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
};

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

//===========================================================================//
// Dialnorm selection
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

//===========================================================================//
// PCM Delay selection - unused??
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
};

//===========================================================================//
// Selection of audio source for outputs
static const NamedChoice audioSourceValues[] =
{
   {   0, "Dolby" },
   {   1, "SDI" },
};

static IntConstraint audioSourceChoice = MAKE_INT_CHOICE(audioSourceValues);

//===========================================================================//
// Array headers providing element names
static const NamedChoice groupValues[] =
{
   {  0, "Group 1" },
   {  1, "Group 2" },
   {  2, "Group 3" },
   {  3, "Group 4" },
};

static IntConstraint groupChoice = MAKE_INT_CHOICE(groupValues);

//===========================================================================//
// array of group names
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
};

//===========================================================================//
// Selection of audio source for SDI outputs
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
};

//===========================================================================//
// array of AES output names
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
};

//===========================================================================//
// Selection of audio source for AES outputs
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
};

//===========================================================================//
// DEBUG:  run state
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
};

//===========================================================================//
// DEBUG: SDO format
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
};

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
   &sdoFormatParam,
   &eAudioStatusParam,
   &dspAudioStatusParam,
   &dolbyStatusParam,

   &runStateParam,
   &headroomParam,
   &ramParam,

   // settings menu
   &audioGroupParam,
   &dialnormParam,
   &sdoLevelParam,
   
   // routing menu
   &dolbySelectParam,
   &groupHeaderParam,
   &sdoAudioSourceParam,
   &aesHeaderParam,
   &aesAudioSourceParam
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

