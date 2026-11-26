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
#include "applogvals.h"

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
#include "params/extintconst.h"
#include "params/extobj.h"
#include "params/intconstobj.h"
#include "params/stringarray.h"
#include "params/floatparam.h"

#include "framework/parman.h"
#include "framework/parcomm.h"
#include "framework/stdparam.h"
#include "framework/extobjcomm.h"


/*****************************************************************************/
/*****************************************************************************/
/*************************** General Parameters ******************************/   
/*****************************************************************************/
/*****************************************************************************/
//===========================================================================//
// product full name

#ifdef DOLBY_DECODER
   #define fullNameDval "SD/HD/3G SDI Embedded Audio Processor w/ Dolby Decoder" 
#endif
#ifdef DTS_UPMIX
   #define fullNameDval "SD/HD/3G SDI Embedded Audio Processor w/ DTS UpMix"
#endif
#ifdef DTS_MULTIMERGE
   #define fullNameDval "SD/HD/3G SDI Embedded Audio Processor w/ DTS MultiMerge"
#endif
#ifdef DTS_NLC
   #define fullNameDval "SD/HD/3G SDI Embedded Audio Processor w/ DTS NLC"
#endif					   
#ifdef M6205A
   #define fullNameDval "SD/HD/3G SDI Embedded Audio Processor"
#endif					   
static StringParam fullNameStringParam =
{
   fullNameDval,   		 // default value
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
   24,                   	  // maximum length
   getAudioStatusString, 	  // get function
   NULL,                 	  // set function
   NULL                  	  // constraint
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
   &eAudioStringParam  	 // type-specific content
};

//===========================================================================//
// External audio status
static StringParam xAudioStringParam =
{
   "----",  	   		  // default value
   6,                     // maximum length
   getXAudioStatusString, // get function
   NULL,                  // set function
   NULL                   // constraint
};

Param xAudioStatusParam =
{
   "External Audio",     // name
   OID_XAUDIO_STATUS,    // oid
   EETAG_NONE,           // read only
   ACCESS_READONLY,      // access
   PRECISION_NONE,       // precision
   WIDGET_TEXT_DISPLAY,  // widget
   &stringParamType,     // type
   &xAudioStringParam  	 // type-specific content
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
// Help Text - Dashboard Disabled
static StringParam helpDashDisabledStringParam =
{
   "",  		   		  // default value
   240,                   // maximum length
   getHelpDashDisabled,   // get function
   NULL,                  // set function
   NULL                   // constraint
};

Param helpDashDisabledParam =
{
   "",               		      // name
   OID_HELP_DASH_DISABLED,     	  // oid
   EETAG_NONE,           		  // read only
   ACCESS_READONLY,      		  // access
   PRECISION_NONE,       		  // precision
   WIDGET_RICH_LABEL,  			  // widget
   &stringParamType,     		  // type
   &helpDashDisabledStringParam   // type-specific content
};

/************************* General Parameters END ****************************/   
/*****************************************************************************/
/*****************************************************************************/

/*****************************************************************************/
/*****************************************************************************/
/************************ Audio Routing Parameters ***************************/   
/*****************************************************************************/
/*****************************************************************************/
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
// Save Audio Routing Settings
static const NamedChoice saveValues[] =
{
   {  0,   "Save" },
   {  1,   "Save" },
};

static IntConstraint saveChoice = MAKE_INT_CHOICE(saveValues);

static IntParam audioRoutSaveIntParam =
{
   0,        	      // default value
   NULL,         	  // get function
   setAudioRoutSave,  // set function
   &saveChoice        // constraint
};

Param audioRoutSaveParam =
{
   "Audio Embedder Settings",     // name
   OID_SAVE_AUDIO_BUT,    		  // oid
   EETAG_NONE,          		  // tag
   ACCESS_READWRITE,    		  // access
   PRECISION_NONE,      		  // precision
   WIDGET_BUTTON_PROMPT,		  // widget
   &intParamType,       		  // type
   &audioRoutSaveIntParam 		  // type-specific content
};

//===========================================================================//
// Muxed Signal for AES1 
#ifdef COMP_ROUT
static const NamedChoice muxAes1Values[] =
{
#ifdef DOLBY_DECODER
   {   0x18, "DOLBY L" },
   {   0x19, "DOLBY R" },
   {   0x1A, "DOLBY C" },
   {   0x1B, "DOLBY LFE" },
   {   0x1C, "DOLBY Ls" },
   {   0x1D, "DOLBY Rs" },
   {   0x1E, "DOLBY L2" },
   {   0x1F, "DOLBY R2" },
#else 
#ifndef M6205A  
   {   0x18, "DTS L" },
   {   0x19, "DTS R" },
   {   0x1A, "DTS C" },
   {   0x1B, "DTS LFE" },
   {   0x1C, "DTS Ls" },
   {   0x1D, "DTS Rs" },
#ifdef DTS_NLC
   {   0x1E, "DTS Aux L" },
   {   0x1F, "DTS Aux R" },
#endif
#ifdef DTS_MULTIMERGE
   {   0x1E, "DTS Lt" },
   {   0x1F, "DTS Rt" },
#endif   
#endif
#endif
   {   0x10, "Ext AES1 L /SRC OFF" },
   {   0x11, "Ext AES1 R /SRC OFF" },
   {   0x12, "Ext AES2 L /SRC OFF" },
   {   0x13, "Ext AES2 R /SRC OFF" },
   {   0x14, "Ext AES1 L /SRC ON" },
   {   0x15, "Ext AES1 R /SRC ON" },
   {   0x16, "Ext AES2 L /SRC ON" },
   {   0x17, "Ext AES2 R /SRC ON" },
   {   0x00, "Emb AES1 L" },
   {   0x01, "Emb AES1 R" },
   {   0x02, "Emb AES2 L" },
   {   0x03 ,"Emb AES2 R" },
   {   0x04, "Emb AES3 L" },
   {   0x05, "Emb AES3 R" },
   {   0x06, "Emb AES4 L" },
   {   0x07, "Emb AES4 R" },
   {   0x08, "Emb AES5 L" },
   {   0x09, "Emb AES5 R" },
   {   0x0A, "Emb AES6 L" },
   {   0x0B, "Emb AES6 R" },
   {   0x0C, "Emb AES7 L" },
   {   0x0D, "Emb AES7 R" },
   {   0x0E, "Emb AES8 L" },
   {   0x0F, "Emb AES8 R" },
};

static IntConstraint muxAes1Choice = MAKE_INT_CHOICE(muxAes1Values);

static IntConstraint extMuxAes1Choice = MAKE_EXT_INT_CONSTRAINT(OID_MUX_AES_1, muxAes1Choice);

ExternalObj muxAes1ChoiceObj = MAKE_INT_CONSTRAINT_OBJECT(OID_MUX_AES_1, muxAes1Choice);

static IntArray muxAes1IntParam = 
{
   0,                   // default value
   2,					// number of elements
   NULL, 				// get current index
   getMuxAes1,    		// get function
   setMuxAes1,    		// set function
   &extMuxAes1Choice    // constraint
};

//Custom mode
Param muxAes1Param =
{
   "Group1, AES1",       // name
   OID_MUX_AES_1,   	 // oid
   OID_MUX_AES_1,   	 // EE tag 
   ACCESS_READWRITE,     // access
   PRECISION_NONE,       // precision
   WIDGET_COMBO_BOX,  	 // widget
   &intArrayType,        // type
   &muxAes1IntParam      // type-specific content
};

//Default mode
Param muxAes1AltParam =
{
   "Group1, AES1",       // name
   OID_MUX_AES_1,    	 // oid
   OID_MUX_AES_1,    	 // EE tag 
   ACCESS_READONLY,      // access
   PRECISION_NONE,       // precision
   WIDGET_COMBO_BOX,  	 // widget
   &intArrayType,        // type
   &muxAes1IntParam      // type-specific content
};
#endif

//===========================================================================//
// Muxed Signal for AES2 
#ifdef COMP_ROUT
static IntArray muxAes2IntParam = 
{
   0,                   // default value
   2,					// number of elements
   NULL, 				// get current index
   getMuxAes2,    		// get function
   setMuxAes2,    		// set function
   &extMuxAes1Choice    // constraint
};

Param muxAes2Param =
{
   "Group1, AES2",      // name
   OID_MUX_AES_2,   	// oid
   OID_MUX_AES_2,   	// EE tag 
   ACCESS_READWRITE,    // access
   PRECISION_NONE,      // precision
   WIDGET_COMBO_BOX,  	// widget
   &intArrayType,       // type
   &muxAes2IntParam     // type-specific content
};

Param muxAes2AltParam =
{
   "Group1, AES2",      // name
   OID_MUX_AES_2, 		// oid
   OID_MUX_AES_2,  		// EE tag 
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_COMBO_BOX, 	// widget
   &intArrayType,       // type
   &muxAes2IntParam     // type-specific content
};
#endif

//===========================================================================//
// Muxed Signal for AES3 
#ifdef COMP_ROUT
static IntArray muxAes3IntParam = 
{
   0,                   // default value
   2,					// number of elements
   NULL, 				// get current index
   getMuxAes3,    		// get function
   setMuxAes3,    		// set function
   &extMuxAes1Choice    // constraint
};

Param muxAes3Param =
{
   "Group2, AES3", 	    // name
   OID_MUX_AES_3,   	// oid
   OID_MUX_AES_3,   	// EE tag 
   ACCESS_READWRITE,    // access
   PRECISION_NONE,      // precision
   WIDGET_COMBO_BOX,  	// widget
   &intArrayType,       // type
   &muxAes3IntParam     // type-specific content
};

Param muxAes3AltParam =
{
   "Group2, AES3",      // name
   OID_MUX_AES_3, 		// oid
   OID_MUX_AES_3,  		// EE tag 
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_COMBO_BOX,  	// widget
   &intArrayType,       // type
   &muxAes3IntParam     // type-specific content
};
#endif

//===========================================================================//
// Muxed Signal for AES4 
#ifdef COMP_ROUT
static IntArray muxAes4IntParam = 
{
   0,                   // default value
   2,					// number of elements
   NULL, 				// get current index
   getMuxAes4,    		// get function
   setMuxAes4,    		// set function
   &extMuxAes1Choice    // constraint
};

Param muxAes4Param =
{
   "Group2, AES4", 		// name
   OID_MUX_AES_4,   	// oid
   OID_MUX_AES_4,   	// EE tag 
   ACCESS_READWRITE,    // access
   PRECISION_NONE,      // precision
   WIDGET_COMBO_BOX,  	// widget
   &intArrayType,       // type
   &muxAes4IntParam     // type-specific content
};

Param muxAes4AltParam =
{
   "Group2, AES4", 	    // name
   OID_MUX_AES_4, 		// oid
   OID_MUX_AES_4,  		// EE tag 
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_COMBO_BOX,  	// widget
   &intArrayType,       // type
   &muxAes4IntParam     // type-specific content
};
#endif

//===========================================================================//
// Muxed Signal for AES5 
#ifdef COMP_ROUT
static IntArray muxAes5IntParam = 
{
   0,                   // default value
   2,					// number of elements
   NULL, 				// get current index
   getMuxAes5,    		// get function
   setMuxAes5,    		// set function
   &extMuxAes1Choice    // constraint
};

Param muxAes5Param =
{
   "Group3, AES5", 		// name
   OID_MUX_AES_5,   	// oid
   OID_MUX_AES_5,   	// EE tag 
   ACCESS_READWRITE,    // access
   PRECISION_NONE,      // precision
   WIDGET_COMBO_BOX,  	// widget
   &intArrayType,       // type
   &muxAes5IntParam     // type-specific content
};

Param muxAes5AltParam =
{
   "Group3, AES5", 	   	// name
   OID_MUX_AES_5,   	// oid
   OID_MUX_AES_5,   	// EE tag 
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_COMBO_BOX,  	// widget
   &intArrayType,       // type
   &muxAes5IntParam     // type-specific content
};
#endif

//===========================================================================//
// Muxed Signal for AES6 
#ifdef COMP_ROUT
static IntArray muxAes6IntParam = 
{
   0,                   // default value
   2,					// number of elements
   NULL, 				// get current index
   getMuxAes6,    		// get function
   setMuxAes6,    		// set function
   &extMuxAes1Choice    // constraint
};

Param muxAes6Param =
{
   "Group3, AES6", 		// name
   OID_MUX_AES_6,   	// oid
   OID_MUX_AES_6,   	// EE tag 
   ACCESS_READWRITE,    // access
   PRECISION_NONE,      // precision
   WIDGET_COMBO_BOX,  	// widget
   &intArrayType,       // type
   &muxAes6IntParam     // type-specific content
};

Param muxAes6AltParam =
{
   "Group3, AES6", 	    // name
   OID_MUX_AES_6,   // oid
   OID_MUX_AES_6,   // EE tag 
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_COMBO_BOX,	// widget
   &intArrayType,       // type
   &muxAes6IntParam     // type-specific content
};
#endif

//===========================================================================//
// Muxed Signal for AES7 
#ifdef COMP_ROUT
static IntArray muxAes7IntParam = 
{
   0,                   // default value
   2,					// number of elements
   NULL, 				// get current index
   getMuxAes7,    		// get function
   setMuxAes7,    		// set function
   &extMuxAes1Choice    // constraint
};

Param muxAes7Param =
{
   "Group4, AES7", 		// name
   OID_MUX_AES_7,   	// oid
   OID_MUX_AES_7,   	// EE tag 
   ACCESS_READWRITE,    // access
   PRECISION_NONE,      // precision
   WIDGET_COMBO_BOX,  	// widget
   &intArrayType,       // type
   &muxAes7IntParam     // type-specific content
};

Param muxAes7AltParam =
{
   "Group4, AES7", 	   	// name
   OID_MUX_AES_7,   	// oid
   OID_MUX_AES_7,   	// EE tag 
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_COMBO_BOX,  	// widget
   &intArrayType,       // type
   &muxAes7IntParam     // type-specific content
};
#endif

//===========================================================================//
// Muxed Signal for AES8 
#ifdef COMP_ROUT
static IntArray muxAes8IntParam = 
{
   0,                   // default value
   2,					// number of elements
   NULL, 				// get current index
   getMuxAes8,    		// get function
   setMuxAes8,    		// set function
   &extMuxAes1Choice    // constraint
};

Param muxAes8Param =
{
   "Group4, AES8", 		// name
   OID_MUX_AES_8,   	// oid
   OID_MUX_AES_8,   	// EE tag 
   ACCESS_READWRITE,    // access
   PRECISION_NONE,      // precision
   WIDGET_COMBO_BOX,  	// widget
   &intArrayType,       // type
   &muxAes8IntParam     // type-specific content
};

Param muxAes8AltParam =
{
   "Group4, AES8", 	   	// name
   OID_MUX_AES_8,   	// oid
   OID_MUX_AES_8,   	// EE tag 
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_COMBO_BOX,  	// widget
   &intArrayType,       // type
   &muxAes8IntParam     // type-specific content
};
#endif

//===========================================================================//
// Input Signal for Daughter board AES1 
#ifndef M6205A
#ifdef COMP_ROUT
static const NamedChoice dboardIn1Values[] =
{
   {   0x00, "Embedded AES1 L" },
   {   0x01, "Embedded AES1 R" },
   {   0x02, "Embedded AES2 L" },
   {   0x03 ,"Embedded AES2 R" },
   {   0x04, "Embedded AES3 L" },
   {   0x05, "Embedded AES3 R" },
   {   0x06, "Embedded AES4 L" },
   {   0x07, "Embedded AES4 R" },
   {   0x08, "Embedded AES5 L" },
   {   0x09, "Embedded AES5 R" },
   {   0x0A, "Embedded AES6 L" },
   {   0x0B, "Embedded AES6 R" },
   {   0x0C, "Embedded AES7 L" },
   {   0x0D, "Embedded AES7 R" },
   {   0x0E, "Embedded AES8 L" },
   {   0x0F, "Embedded AES8 R" },
   {   0x10, "Ext AES1 L /SRC OFF" },
   {   0x11, "Ext AES1 R /SRC OFF" },
   {   0x12, "Ext AES2 L /SRC OFF" },
   {   0x13, "Ext AES2 R /SRC OFF" },
   {   0x14, "Ext AES1 L /SRC ON" },
   {   0x15, "Ext AES1 R /SRC ON" },
   {   0x16, "Ext AES2 L /SRC ON" },
   {   0x17, "Ext AES2 R /SRC ON" },
};

static IntConstraint dboardIn1Choice = MAKE_INT_CHOICE(dboardIn1Values);

static IntConstraint extDboardIn1Choice = MAKE_EXT_INT_CONSTRAINT(OID_DBOARD_IN_1, dboardIn1Choice);

ExternalObj dboardIn1ChoiceObj = MAKE_INT_CONSTRAINT_OBJECT(OID_DBOARD_IN_1, dboardIn1Choice);

static IntArray dboardIn1IntParam = 
{
   0,                   // default value
   2,					// number of elements
   NULL, 				// get current index
   getDboardIn1,        // get function
   setDboardIn1,        // set function
   &extDboardIn1Choice  // constraint
};

//Custom Mode
Param dboardIn1Param =
{
#ifdef DOLBY_DECODER
   "Dolby Encoded Pair", 	     // name
#else
   "AES1 (L / R)", 	     // name
#endif
   OID_DBOARD_IN_1,   	 // oid
   OID_DBOARD_IN_1,   	 // EE tag 
   ACCESS_READWRITE,     // access
   PRECISION_NONE,       // precision
   WIDGET_COMBO_BOX,  	 // widget
   &intArrayType,        // type
   &dboardIn1IntParam    // type-specific content
};

//Default Mode
Param dboardIn1AltParam =
{
#ifdef DOLBY_DECODER
   "Dolby Encoded Pair", 	     // name
#else
   "AES1 (L / R)",       // name
#endif
   OID_DBOARD_IN_1,  	 // oid
   OID_DBOARD_IN_1,  	 // EE tag 
   ACCESS_READONLY,      // access
   PRECISION_NONE,       // precision
   WIDGET_COMBO_BOX,  	 // widget
   &intArrayType,        // type
   &dboardIn1IntParam    // type-specific content
};
#endif
#endif

//===========================================================================//
// Input Signal for Daughter board AES2 
#ifndef M6205A
#ifdef COMP_ROUT
static IntArray dboardIn2IntParam = 
{
   0,                   // default value
   2,					// number of elements
   NULL, 				// get current index
   getDboardIn2,    	// get function
   setDboardIn2,    	// set function
   &extDboardIn1Choice  // constraint
};

Param dboardIn2Param =
{
   "AES2 (C / LFE)",     // name
   OID_DBOARD_IN_2,   	 // oid
   OID_DBOARD_IN_2,   	 // EE tag 
   ACCESS_READWRITE,     // access
   PRECISION_NONE,       // precision
   WIDGET_COMBO_BOX,  	 // widget
   &intArrayType,        // type
   &dboardIn2IntParam    // type-specific content
};

Param dboardIn2AltParam =
{
   "AES2 (C / LFE)", 	 // name
   OID_DBOARD_IN_2,  	 // oid
   OID_DBOARD_IN_2,  	 // EE tag 
   ACCESS_READONLY,      // access
   PRECISION_NONE,       // precision
   WIDGET_COMBO_BOX,  	 // widget
   &intArrayType,        // type
   &dboardIn2IntParam    // type-specific content
};
#endif
#endif

//===========================================================================//
// Input Signal for Daughter board AES3 
#ifndef M6205A
#ifdef COMP_ROUT
static IntArray dboardIn3IntParam = 
{
   0,                   // default value
   2,					// number of elements
   NULL, 				// get current index
   getDboardIn3,    	// get function
   setDboardIn3,    	// set function
   &extDboardIn1Choice  // constraint
};

Param dboardIn3Param =
{
   "AES3 (Ls / Rs)",    // name
   OID_DBOARD_IN_3,   	// oid
   OID_DBOARD_IN_3,   	// EE tag 
   ACCESS_READWRITE,    // access
   PRECISION_NONE,      // precision
   WIDGET_COMBO_BOX,  	// widget
   &intArrayType,       // type
   &dboardIn3IntParam   // type-specific content
};

Param dboardIn3AltParam =
{
   "AES3 (Ls / Rs)",    // name
   OID_DBOARD_IN_3, 	// oid
   OID_DBOARD_IN_3, 	// EE tag 
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_COMBO_BOX,  	// widget
   &intArrayType,       // type
   &dboardIn3IntParam   // type-specific content
};
#endif
#endif

//===========================================================================//
// Input Signal for Daughter board AES4 
#ifndef M6205A
#ifdef COMP_ROUT
static IntArray dboardIn4IntParam = 
{
   0,                   // default value
   2,					// number of elements
   NULL, 				// get current index
   getDboardIn4,    	// get function
   setDboardIn4,    	// set function
   &extDboardIn1Choice  // constraint
};

Param dboardIn4Param =
{
   "AES4 (Aux L / R)", // name
   OID_DBOARD_IN_4,    // oid
   OID_DBOARD_IN_4,    // EE tag 
   ACCESS_READWRITE,   // access
   PRECISION_NONE,     // precision
   WIDGET_COMBO_BOX,   // widget
   &intArrayType,      // type
   &dboardIn4IntParam  // type-specific content
};

Param dboardIn4AltParam =
{
   "AES4 (Aux L / R)",  // name
   OID_DBOARD_IN_4, 	// oid
   OID_DBOARD_IN_4, 	// EE tag 
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_COMBO_BOX,  	// widget
   &intArrayType,       // type
   &dboardIn4IntParam   // type-specific content
};
#endif
#endif

//===========================================================================//
// Set Default Audio Routing Settings
#ifdef COMP_ROUT

void setDefaultRouting(int s);

static const NamedChoice defaultValues[] =
{
   {  0,   "Go to Default Settings" },
   {  1,   "Set" },
};

static const NamedChoice customValues[] =
{
   {  0,   "Go to Custom Settings" },
   {  1,   "Set" },
};

static IntConstraint defaultChoice = MAKE_INT_CHOICE(defaultValues);
static IntConstraint customChoice = MAKE_INT_CHOICE(customValues);

static IntParam defaultRoutingIntParam =
{
   0,                   // default value
   NULL,         		// get function
   setDefaultRouting,   // set function
   &defaultChoice       // constraint
};

static IntParam customRoutingIntParam =
{
   0,        		    // default value
   NULL,         		// get function
   setDefaultRouting,   // set function
   &customChoice        // constraint
};

Param defaultRoutingParam =
{
   "",        			     // name
   OID_DEF_CUSTM_AUD_BUT,    // oid
   EETAG_NONE,          	 // tag
   ACCESS_READWRITE,    	 // access
   PRECISION_NONE,      	 // precision
   WIDGET_BUTTON_NO_PROMPT,	 // widget
   &intParamType,       	 // type
   &defaultRoutingIntParam 	 // type-specific content
};

Param customRoutingParam =
{
   "",        			  	 // name
   OID_DEF_CUSTM_AUD_BUT,    // oid
   EETAG_NONE,          	 // tag
   ACCESS_READWRITE,    	 // access
   PRECISION_NONE,      	 // precision
   WIDGET_BUTTON_NO_PROMPT,	 // widget
   &intParamType,       	 // type
   &customRoutingIntParam 	 // type-specific content
};
#endif

//===========================================================================//
// Set Default Inputs for Daughter board
#ifndef M6205A
#ifdef COMP_ROUT
void setDboardDefaultInput(int s);

static IntParam dboardDefaultInputIntParam =
{
   0,        				 // default value
   NULL,         			 // get function
   setDboardDefaultInput,    // set function
   &defaultChoice         	 // constraint
};

static IntParam dboardCustomInputIntParam =
{
   0,        				 // default value
   NULL,         			 // get function
   setDboardDefaultInput,    // set function
   &customChoice         	 // constraint
};

Param dboardDefaultInputParam =
{
   "",        				     // name
   OID_DEF_CUSTM_DB_BUT,     	 // oid
   EETAG_NONE,          		 // tag
   ACCESS_READWRITE,    		 // access
   PRECISION_NONE,      		 // precision
   WIDGET_BUTTON_NO_PROMPT,		 // widget
   &intParamType,       		 // type
   &dboardDefaultInputIntParam 	 // type-specific content
};

Param dboardCustomInputParam =
{
   "",        				  	 // name
   OID_DEF_CUSTM_DB_BUT,    	 // oid
   EETAG_NONE,          		 // tag
   ACCESS_READWRITE,    		 // access
   PRECISION_NONE,      		 // precision
   WIDGET_BUTTON_NO_PROMPT,		 // widget
   &intParamType,       		 // type
   &dboardCustomInputIntParam 	 // type-specific content
};
#endif
#endif

//===========================================================================//
// Audio Routing Help Text - Audio Groups
static StringParam helpAudioGroupsStringParam =
{
   "",  		   		  // default value
   240,                   // maximum length
   getHelpAudioGroups,    // get function
   NULL,                  // set function
   NULL                   // constraint
};

Param helpAudioGroupsParam =
{
   "",               	   	    // name
   OID_HELP_AUDIO_GROUPS,     	// oid
   EETAG_NONE,           		// read only
   ACCESS_READONLY,      		// access
   PRECISION_NONE,      		// precision
   WIDGET_RICH_LABEL,  			// widget
   &stringParamType,     		// type
   &helpAudioGroupsStringParam  // type-specific content
};

//===========================================================================//
// Audio Help Text - Save
static StringParam helpAudioSaveStringParam =
{
   "",  		   		// default value
   240,                 // maximum length
   getHelpAudioSave,    // get function
   NULL,                // set function
   NULL                 // constraint
};

Param helpAudioSaveParam =
{
   "",               	   		// name
   OID_HELP_SAVE_AUDIO,     	// oid
   EETAG_NONE,           		// read only
   ACCESS_READONLY,      		// access
   PRECISION_NONE,       		// precision
   WIDGET_RICH_LABEL,  			// widget
   &stringParamType,     		// type
   &helpAudioSaveStringParam  	// type-specific content
};

//===========================================================================//
// Audio Help Text - Sdi Audio Embedder
#ifdef COMP_ROUT
static StringParam helpSdiAudioEmbedderStringParam =
{
   "",  		   				// default value
   240,                   	    // maximum length
   getHelpSdiAudioEmbedder,     // get function
   NULL,                 		// set function
   NULL                  		// constraint
};

Param helpSdiAudioEmbedderParam =
{
   "",               			// name
   OID_HELP_SDI_EMBEDDER,     	// oid
   EETAG_NONE,           		// read only
   ACCESS_READONLY,      		// access
   PRECISION_NONE,       		// precision
   WIDGET_RICH_LABEL,  			// widget
   &stringParamType,     		// type
   &helpSdiAudioEmbedderStringParam  // type-specific content
};
#endif

//===========================================================================//
// Audio Help Text - Default Button
#ifdef COMP_ROUT
static StringParam helpSetDefaultAudioStringParam =
{
   "",  		   				// default value
   240,                   		// maximum length
   getHelpSetDefaultAudio,      // get function
   NULL,                 		// set function
   NULL                  		// constraint
};

Param helpSetDefaultAudioParam =
{
   "",               		    // name
   OID_HELP_DEFAULT_AUDIO,      // oid
   EETAG_NONE,           		// read only
   ACCESS_READONLY,      		// access
   PRECISION_NONE,       		// precision
   WIDGET_RICH_LABEL,  			// widget
   &stringParamType,     		// type
   &helpSetDefaultAudioStringParam  // type-specific content
};
#endif

//===========================================================================//
// DTS Help Text - DTS Input
#ifndef M6205A
#ifdef COMP_ROUT
//#ifndef DOLBY_DECODER
static StringParam helpDtsInputAudioStringParam =
{
   "",  		   		  		   // default value
   240,                   		   // maximum length
   getHelpDtsInputAudio,  		   // get function
   NULL,                  		   // set function
   NULL                   		   // constraint
};

Param helpDtsInputAudioParam =
{
   "",                    	       // name
   OID_HELP_DTS_IN_AUDIO,     	   // oid
   EETAG_NONE,           		   // read only
   ACCESS_READONLY,      		   // access
   PRECISION_NONE,       		   // precision
   WIDGET_RICH_LABEL,  			   // widget
   &stringParamType,     		   // type
   &helpDtsInputAudioStringParam   // type-specific content
};
//#endif
#endif
#endif

//===========================================================================//
// DTS Help Text - Default Button
#ifndef M6205A
//#ifndef DOLBY_DECODER
#ifdef COMP_ROUT
static StringParam helpDtsSetDefaultAudioStringParam =
{
   "",  		   				   // default value
   240,                   		   // maximum length
   getHelpDtsSetDefaultAudio,      // get function
   NULL,                 		   // set function
   NULL                  		   // constraint
};

Param helpDtsSetDefaultAudioParam =
{
   "",               			   // name
   OID_HELP_DTS_DEF_AUD,     	   // oid
   EETAG_NONE,           		   // read only
   ACCESS_READONLY,      		   // access
   PRECISION_NONE,       		   // precision
   WIDGET_RICH_LABEL,  			   // widget
   &stringParamType,     		   // type
   &helpDtsSetDefaultAudioStringParam  // type-specific content
};
//#endif
#endif
#endif

//===========================================================================//
// Audio Help Text - External Audio
#ifdef COMP_ROUT
static StringParam helpExternalAudioStringParam =
{
   "",  		   						// default value
   240,                   				// maximum length
   getHelpExternalAudio,                // get function
   NULL,                 				// set function
   NULL                  				// constraint
};

Param helpExternalAudioParam =
{
   "",               		  			// name
   OID_HELP_EXTERNAL_AUDIO,     		// oid
   EETAG_NONE,           				// read only
   ACCESS_READONLY,      				// access
   PRECISION_NONE,       				// precision
   WIDGET_RICH_LABEL,  					// widget
   &stringParamType,     				// type
   &helpExternalAudioStringParam  		// type-specific content
};
#endif

/********************** Audio Routing Parameters END *************************/   
/*****************************************************************************/
/*****************************************************************************/

/*****************************************************************************/
/*****************************************************************************/
/**************************** Dolby Parameters *******************************/   
/*****************************************************************************/
/*****************************************************************************/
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
   &dolbyChoice    		// constraint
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
static const NamedChoice enableValues[] =
{
   {   0, "Enable" },
   {   1, "Disable" },
};

static IntConstraint enableChoice = MAKE_INT_CHOICE(enableValues);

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
// Save Dolby Settings
#ifdef DOLBY_DECODER
static IntParam dolbySaveIntParam =
{
   0,               // default value
   NULL,         	// get function
   setDolbySave,    // set function
   &saveChoice      // constraint
};

Param dolbySaveParam =
{
   "Dolby Settings",        // name
   OID_DOLBY_SAVE,    		// oid
   EETAG_NONE,          	// tag
   ACCESS_READWRITE,    	// access
   PRECISION_NONE,      	// precision
   WIDGET_BUTTON_PROMPT,	// widget
   &intParamType,       	// type
   &dolbySaveIntParam 		// type-specific content
}; 
#endif

//===========================================================================//
// Dolby Help Text - Dialnorm
#ifdef DOLBY_DECODER
static StringParam helpDolbyDialnormStringParam =
{
   "",  		   				   // default value
   240,                   		   // maximum length
   getHelpDolbyDialnorm,      	   // get function
   NULL,                 		   // set function
   NULL                  		   // constraint
};

Param helpDolbyDialnormParam =
{
   "",               			   // name
   OID_HELP_DOLBY_DIALNORM,    	   // oid
   EETAG_NONE,           		   // read only
   ACCESS_READONLY,      		   // access
   PRECISION_NONE,       		   // precision
   WIDGET_RICH_LABEL,  			   // widget
   &stringParamType,     		   // type
   &helpDolbyDialnormStringParam   // type-specific content
};
#endif

/************************** Dolby Parameters END *****************************/   
/*****************************************************************************/
/*****************************************************************************/

/*****************************************************************************/
/*****************************************************************************/
/************************ Page Formating Parameters **************************/   
/*****************************************************************************/
/*****************************************************************************/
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
   OID_LINE_ONLY,  		// oid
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
   "Hidden Line",       // default value
   20,                  // maximum length
   NULL,                // get function
   NULL,                // set function
   NULL                 // constraint
};

Param hiddenParam =
{
   "Hid",               // name
   OID_LINE_HIDDEN,  	// oid
   EETAG_NONE,          // tag
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_HIDDEN,    	// widget
   &stringParamType,    // type
   &hidStringParam     	// type-specific content
};

//===========================================================================//
// input header
static StringParam inputHeaderStringParam =
{
   "INPUT",  	        // default value
   20,                  // maximum length
   NULL,                // get function
   NULL,                // set function
   NULL                 // constraint
};

Param inputHeaderParam =
{
   "Input",                 // name
   OID_HEADER_INPUT,  	    // oid
   EETAG_NONE,              // tag
   ACCESS_READONLY,         // access
   PRECISION_NONE,          // precision
   WIDGET_TITLE_HEADER,     // widget
   &stringParamType,        // type
   &inputHeaderStringParam  // type-specific content
};

//===========================================================================//
// output header
static StringParam outputHeaderStringParam =
{
   "OUTPUT",  	   		// default value
   20,                  // maximum length
   NULL,                // get function
   NULL,                // set function
   NULL                 // constraint
};

Param outputHeaderParam =
{
   "",               	     // name
   OID_HEADER_OUTPUT,  		 // oid
   EETAG_NONE,          	 // tag
   ACCESS_READONLY,     	 // access
   PRECISION_NONE,      	 // precision
   WIDGET_TITLE_HEADER, 	 // widget
   &stringParamType,    	 // type
   &outputHeaderStringParam  // type-specific content
};

//===========================================================================//
// WBS LOGO
static StringParam wbsLogoStringParam =
{
   "<h3>Ward-Beck Systems</h3>",  // default value
   30,                   		  // maximum length
   NULL,                 		  // get function
   NULL,                 		  // set function
   NULL                  		  // constraint
};

Param wbsLogoParam =
{
   "",               			  // name
   OID_LOGO_WBS,     			  // oid
   EETAG_NONE,           		  // read only
   ACCESS_READONLY,     		  // access
   PRECISION_NONE,       		  // precision
   WIDGET_RICH_LABEL,  			  // widget
   &stringParamType,     		  // type
   &wbsLogoStringParam  		  // type-specific content
};

//===========================================================================//
// Settings Page
static StringParam setPageStringParam =
{
   "SETTINGS",     		 // default value
   10,                   // maximum length
   NULL,                 // get function
   NULL,                 // set function
   NULL                  // constraint
};

Param setPageParam =
{
   "",               	  // name
   OID_PAGE_SETTINGS,     // oid
   EETAG_NONE,            // read only
   ACCESS_READONLY,       // access
   PRECISION_NONE,        // precision
   WIDGET_PAGE_TAB,  	  // widget
   &stringParamType,      // type
   &setPageStringParam    // type-specific content
};

//===========================================================================//
// Help Page
static StringParam helpPageStringParam =
{
   "HELP",  	   		 // default value
   10,                   // maximum length
   NULL,                 // get function
   NULL,                 // set function
   NULL                  // constraint
};

Param helpPageParam =
{
   "",               	 // name
   OID_PAGE_HELP,     	 // oid
   EETAG_NONE,           // read only
   ACCESS_READONLY,      // access
   PRECISION_NONE,       // precision
   WIDGET_PAGE_TAB,  	 // widget
   &stringParamType,     // type
   &helpPageStringParam  // type-specific content
};

//===========================================================================//
// embedded channels title
#ifdef COMP_ROUT 
static StringParam embChanLineStringParam =
{
   "SDI Embedded Audio(Custom):",    // default value
   30,                  			 // maximum length
   NULL,                			 // get function
   NULL,                			 // set function
   NULL                 			 // constraint
};

static StringParam embChanLineAltStringParam =
{
   "SDI Embedded Audio(Default):",   // default value
   30,                  			 // maximum length
   NULL,                			 // get function
   NULL,               				 // set function
   NULL                 			 // constraint
};

Param embChanLineParam =
{
   "sdi audio",                // name
   OID_TITLE_EMB_CHAN,  	   // oid
   EETAG_NONE,          	   // tag
   ACCESS_READONLY,     	   // access
   PRECISION_NONE,      	   // precision
   WIDGET_TITLE_ONLY,    	   // widget
   &stringParamType,    	   // type
   &embChanLineStringParam     // type-specific content
};

Param embChanLineAltParam =
{
   "sdi audio",                // name
   OID_TITLE_EMB_CHAN,  	   // oid
   EETAG_NONE,          	   // tag
   ACCESS_READONLY,     	   // access
   PRECISION_NONE,      	   // precision
   WIDGET_TITLE_ONLY,    	   // widget
   &stringParamType,    	   // type
   &embChanLineAltStringParam  // type-specific content
};
#endif

//===========================================================================//
// left channel / right channel label 
#ifdef COMP_ROUT
char* getLrLabel(int ix, char* buffer) 
{ 
   cstrcpy(buffer, "");
   
   if (ix)
      cstrcpy(buffer, "Right Channel:");
   else
      cstrcpy(buffer, "Left Channel:");
	     
   return buffer;
}

static StringArray lrLabelStringParam = 
{
   0,                   // default value
   30,					// max len // 30 = (14 + 1) * 2
   NULL, 				// get current index
   getLrLabel,    		// get function
   NULL,    			// set function
   NULL,    			// constraint
};

Param lrLabelParam =
{
   "", 			   		    // name
   OID_HEADER_LEFT_RIGHT,   // oid
   EETAG_NONE,   			// EE tag 
   ACCESS_READONLY,         // access
   13,           			// precision //13 = 14 - 1
   WIDGET_RICH_LABEL,  		// widget
   &stringArrayType,        // type
   &lrLabelStringParam      // type-specific content
};
#endif

//===========================================================================//
// dts input selector title
#ifdef COMP_ROUT 
static StringParam dboardInAudioStringParam =
{
#ifndef DOLBY_DECODER
   "DTS Audio In (Custom):",         // default value
#else
   "DOLBY Audio In (Custom):",         // default value
#endif
   30,                  // maximum length
   NULL,                // get function
   NULL,                // set function
   NULL                 // constraint
};

static StringParam dboardInAudioAltStringParam =
{
#ifndef DOLBY_DECODER
   "DTS Audio In (Default):",         // default value
#else
   "DOLBY Audio In (Default):",         // default value
#endif
   30,                  // maximum length
   NULL,                // get function
   NULL,                // set function
   NULL                 // constraint
};

Param dboardInAudioParam =
{
   "dts audio",             // name
   OID_TITLE_IN_AUDIO,  	// oid
   EETAG_NONE,          	// tag
   ACCESS_READONLY,     	// access
   PRECISION_NONE,      	// precision
   WIDGET_TITLE_ONLY,    	// widget
   &stringParamType,    	// type
   &dboardInAudioStringParam   // type-specific content
};

Param dboardInAudioAltParam =
{
   "dts audio",                // name
   OID_TITLE_IN_AUDIO,  	   // oid
   EETAG_NONE,          	   // tag
   ACCESS_READONLY,     	   // access
   PRECISION_NONE,      	   // precision
   WIDGET_TITLE_ONLY,    	   // widget
   &stringParamType,    	   // type
   &dboardInAudioAltStringParam   // type-specific content
};
#endif

/********************** Page Formating Parameters END ************************/   
/*****************************************************************************/
/*****************************************************************************/

/*****************************************************************************/
/*****************************************************************************/
/***************************** DTS Parameters ********************************/   
/*****************************************************************************/
/*****************************************************************************/
//===========================================================================//
// DTS status
#ifndef M6205A
#ifndef DOLBY_DECODER
const NamedAlarm dtsAlarms[] =
{
   { 0, ALARM_RED,   "Error" },
   { 1, ALARM_GREEN, "Auto" },
   { 2, ALARM_GREEN, "Pass-Through" },
   { 3, ALARM_GREEN, "Upmix" },
   { 4, ALARM_GREEN, "OK" },
   { 5, ALARM_RED, "Error-Incompatible DTS Board"},
};
 
static IntConstraint dtsAlarmTable = MAKE_ALARM_TABLE(dtsAlarms);

IntParam dtsStatusIntParam =
{
   0x01,                // default value
   getDtsStatus,      	// get function
   NULL,                // set function
   &dtsAlarmTable     	// constraint
};

Param dtsStatusParam = 
{
   "DTS Function",      // name
   OID_DTS_STATUS,    	// oid
   EETAG_NONE,          // tag
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_NONE,         // widget
   &intParamType,       // type
   &dtsStatusIntParam 	// type-specific content
};
#endif
#endif

//===========================================================================//
// DTS Model Number
#ifndef M6205A
#ifndef DOLBY_DECODER
static StringParam dtsModelNoStringParam =
{
   "0000",              // default value
   10,					//maximum length
   getDtsModelNo,  		// get function
   NULL,  				// set function
   NULL      			// constraint
};

Param dtsModelNoParam =
{
   "Model No.",             // name
   OID_DTS_MODEL_NO,        // oid
   EETAG_NONE,         		// EE tag 
   ACCESS_READONLY,         // access
   PRECISION_NONE,          // precision
   WIDGET_NONE, 			// widget
   &stringParamType,        // type
   &dtsModelNoStringParam   // type-specific content
};
#endif
#endif

//===========================================================================//
// DTS Serial Number
#ifndef M6205A
#ifndef DOLBY_DECODER
static Int32Param dtsSerialNoInt32Param =
{
   0,         	     // default value
   getDtsSerialNo,   // get function
   NULL,  			 // set function
   NULL      		 // constraint
};

Param dtsSerialNoParam =
{
   "Serial No.",             // name
   OID_DTS_SERIAL_NO,        // oid
   EETAG_NONE,         		 // EE tag 
   ACCESS_READONLY,        	 // access
   PRECISION_NONE,           // precision
   WIDGET_NONE, 			 // widget
   &int32ParamType,          // type
   &dtsSerialNoInt32Param    // type-specific content
};
#endif
#endif

//===========================================================================//
// DTS Hardware Revision
#ifndef M6205A
#ifndef DOLBY_DECODER
static StringParam dtsHardwareRevStringParam =
{
   "0.0",            		 // default value
   20, 				 		 //maximum length
   getDtsHardwareRevString,  // get function
   NULL,  					 // set function
   NULL      				 // constraint
};

Param dtsHardwareRevParam =
{
   "Hardware Revision",      // name
   OID_DTS_HARDWARE_REV,     // oid
   EETAG_NONE,         		 // EE tag 
   ACCESS_READONLY,        	 // access
   PRECISION_NONE,           // precision
   WIDGET_NONE, 			 // widget
   &stringParamType,         // type
   &dtsHardwareRevStringParam    // type-specific content
};
#endif
#endif

//===========================================================================//
// DTS Firmware revision
#ifndef M6205A
#ifndef DOLBY_DECODER
static StringParam dtsFirmwareRevStringParam =
{
   "1.0",                   // default value
   20,                   	// maximum length
   getDtsFirmwareRevString, // get function
   NULL,                 	// set function
   NULL                  	// constraint
};

Param dtsFirmwareRevParam =
{
   "Firmware Revision",     // name
   OID_DTS_FIRMWARE_REV,    // oid
   EETAG_NONE,           	// tag - store in RAM only
   ACCESS_READONLY,    		// access
   PRECISION_NONE,      	// precision
   WIDGET_NONE,         	// widget
   &stringParamType,    	// type
   &dtsFirmwareRevStringParam  // type-specific content
};
#endif
#endif

//===========================================================================//
// DTS Algorithm revision
#ifndef M6205A
#ifndef DOLBY_DECODER
static StringParam dtsAlgorithmRevStringParam =
{
   "1.0",                    // default value
   20,                   	 // maximum length
   getDtsAlgorithmRevString, // get function
   NULL,                 	 // set function
   NULL                  	 // constraint
};

Param dtsAlgorithmRevParam =
{
   "DTS Algorithm Revision",   // name
   OID_DTS_ALGORITHM_REV,      // oid
   EETAG_NONE,          	   // tag - store in RAM only
   ACCESS_READONLY,     	   // access
   PRECISION_NONE,      	   // precision
   WIDGET_NONE,         	   // widget
   &stringParamType,    	   // type
   &dtsAlgorithmRevStringParam // type-specific content
};
#endif
#endif

/*************************** DTS Parameters END ******************************/   
/*****************************************************************************/
/*****************************************************************************/

/*****************************************************************************/
/*****************************************************************************/
/************************** DTS Upmix Parameters *****************************/   
/*****************************************************************************/
/*****************************************************************************/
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
   0,                    // default value
   getDtsUmLfeFunc,  	 // get function
   setDtsUmLfeFunc,  	 // set function
   &dtsUmLfeFuncChoice   // constraint
};

Param dtsUmLfeFuncParam =
{
   "LFE Mode",              // name
   OID_DTS_UM_LFE,         	// oid
   OID_DTS_UM_LFE,         	// EE tag 
   ACCESS_READWRITE,        // access
   PRECISION_NONE,          // precision
   WIDGET_RADIO_HORIZONTAL, // widget
   &intParamType,           // type
   &dtsUmLfeFuncIntParam    // type-specific content
};
#endif
//===========================================================================//
// DTS UpMix Output Mode
#ifdef DTS_UPMIX
static const NamedChoice dtsUmOutModeValues[] =
{
   {  0,  "Bypass" },
   {  1,  "Stereo" },
//   {  2,  "2.1"    },
//   {  3,  "3.1"    },
//   {  4,  "4.1"    },
   {  5,  "5.1"    },
//   {  6,  "6.1"    },
//   {  7,  "7.1"    },
};

static IntConstraint dtsUmOutModeChoice = MAKE_INT_CHOICE(dtsUmOutModeValues);

static IntParam dtsUmOutModeIntParam =
{
   0,            		    // default value
   getDtsUmOutMode,  		// get function
   setDtsUmOutMode,  		// set function
   &dtsUmOutModeChoice      // constraint
};

Param dtsUmOutModeParam =
{
   "Output Mode",             // name
   OID_DTS_UM_OUT_MODE,       // oid
   OID_DTS_UM_OUT_MODE,       // EE tag 
   ACCESS_READWRITE,          // access
   PRECISION_NONE,            // precision
   WIDGET_RADIO_HORIZONTAL,	  // widget
   &intParamType,             // type
   &dtsUmOutModeIntParam      // type-specific content
};
#endif
//===========================================================================//
// Save DTS Upmix Settings
#ifdef DTS_UPMIX
static IntParam dtsUpmixSaveIntParam =
{
   0,        		 // default value
   NULL,         	 // get function
   setDtsUpmixSave,  // set function
   &saveChoice       // constraint
};

Param dtsUpmixSaveParam =
{
   "UpMix Settings",        // name
   OID_DTS_UM_SAVE_SET,    	// oid
   EETAG_NONE,          	// tag
   ACCESS_READWRITE,    	// access
   PRECISION_NONE,      	// precision
   WIDGET_BUTTON_PROMPT,	// widget
   &intParamType,       	// type
   &dtsUpmixSaveIntParam 	// type-specific content
};
#endif

//===========================================================================//
// Dts input selection
#ifdef DTS_UPMIX
#ifndef COMP_ROUT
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
   getDtsSelector,    	// get function
   setDtsSelector,    	// set function
   &dtsChoice    		// constraint
};

Param dtsSelectParam =
{
   "Upmix Input Selector",    // name
   OID_DTS_UM_AUDIO_SOURCE,   // oid
   OID_DTS_UM_AUDIO_SOURCE,   // EE tag 
   ACCESS_READWRITE,          // access
   PRECISION_NONE,            // precision
   WIDGET_COMBO_BOX,  		  // widget
   &intParamType,             // type
   &dtsSelectIntParam      	  // type-specific content
}; 
#endif
#endif

//===========================================================================//
// DTS Help Text - Input Selector
#ifdef DTS_UPMIX
static StringParam helpDtsSelectorStringParam =
{
   "",  		   		  // default value
   240,                   // maximum length
   getHelpDtsSelector,    // get function
   NULL,                  // set function
   NULL                   // constraint
};

Param helpDtsSelectorParam =
{
   "",               	          // name
   OID_HELP_DTS_SELECTOR,     	  // oid
   EETAG_NONE,           		  // read only
   ACCESS_READONLY,      		  // access
   PRECISION_NONE,       		  // precision
   WIDGET_RICH_LABEL,  			  // widget
   &stringParamType,     		  // type
   &helpDtsSelectorStringParam    // type-specific content
};
#endif

//===========================================================================//
// DTS Help Text - Output Mode
#ifdef DTS_UPMIX
static StringParam helpOutputModeStringParam =
{
   "",  		   		  // default value
   240,                   // maximum length
   getHelpOutputMode,     // get function
   NULL,                  // set function
   NULL                   // constraint
};

Param helpOutputModeParam =
{
   "",               	       // name
   OID_HELP_OUTPUT_MODE,  	   // oid
   EETAG_NONE,           	   // read only
   ACCESS_READONLY,      	   // access
   PRECISION_NONE,       	   // precision
   WIDGET_RICH_LABEL,  		   // widget
   &stringParamType,     	   // type
   &helpOutputModeStringParam  // type-specific content
};
#endif

//===========================================================================//
// DTS Help Text - Output Mode 2
#ifdef DTS_UPMIX
static StringParam helpOutputMode2StringParam =
{
   "",  		   		  // default value
   240,                   // maximum length
   getHelpOutputMode2,    // get function
   NULL,                  // set function
   NULL                   // constraint
};

Param helpOutputMode2Param =
{
   "",               	       // name
   OID_HELP_OUTPUT_MODE_2,     // oid
   EETAG_NONE,           	   // read only
   ACCESS_READONLY,      	   // access
   PRECISION_NONE,       	   // precision
   WIDGET_RICH_LABEL,  		   // widget
   &stringParamType,     	   // type
   &helpOutputMode2StringParam // type-specific content
};
#endif

//===========================================================================//
// DTS Help Text - LFE Mode
#ifdef DTS_UPMIX
static StringParam helpLfeModeStringParam =
{
   "",  		   		  // default value
   240,                   // maximum length
   getHelpLfeMode,        // get function
   NULL,                  // set function
   NULL                   // constraint
};

Param helpLfeModeParam =
{
   "",                 	     // name
   OID_HELP_LFE_MODE,     	 // oid
   EETAG_NONE,           	 // read only
   ACCESS_READONLY,      	 // access
   PRECISION_NONE,      	 // precision
   WIDGET_RICH_LABEL,  		 // widget
   &stringParamType,     	 // type
   &helpLfeModeStringParam   // type-specific content
};
#endif

//===========================================================================//
// DTS Help Text - Save
#ifdef DTS_UPMIX
static StringParam helpDtsSaveStringParam =
{
   "",  		   		// default value
   240,                 // maximum length
   getHelpDtsSave,      // get function
   NULL,                // set function
   NULL                 // constraint
};

Param helpDtsSaveParam =
{
   "",                 	    // name
   OID_HELP_DTS_SAVE,     	// oid
   EETAG_NONE,            	// read only
   ACCESS_READONLY,         // access
   PRECISION_NONE,          // precision
   WIDGET_RICH_LABEL,  		// widget
   &stringParamType,     	// type
   &helpDtsSaveStringParam  // type-specific content
};
#endif

/************************ DTS Upmix Parameters END ***************************/   
/*****************************************************************************/
/*****************************************************************************/

/*****************************************************************************/
/*****************************************************************************/
/************************ DTS Multimerge Parameters **************************/   
/*****************************************************************************/
/*****************************************************************************/
//===========================================================================//
// DTS Multimerge Input Source
#ifdef DTS_MULTIMERGE
static const NamedChoice dtsMmInSourceValues[] =
{
   {  0,  "AES1~AES3 (5.1)" },
   {  1,  "AES4 (2.0)" },
};

static IntConstraint dtsMmInSourceChoice = MAKE_INT_CHOICE(dtsMmInSourceValues);

static IntParam dtsMmInSourceIntParam =
{
   0,            			// default value
   getDtsMmInSource,  		// get function
   setDtsMmInSource,  		// set function
   &dtsMmInSourceChoice     // constraint
};

Param dtsMmInSourceParam =
{
   "Input Source (Mode)",             // name
   OID_DTS_MM_IN_SOURCE,         	  // oid
   OID_DTS_MM_IN_SOURCE,         	  // EE tag 
   ACCESS_READWRITE,        		  // access
   PRECISION_NONE,          		  // precision
   WIDGET_RADIO_HORIZONTAL, 		  // widget
   &intParamType,           		  // type
   &dtsMmInSourceIntParam        	  // type-specific content
};
#endif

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
   0,            		    // default value
   getDtsMmOutMode,  		// get function
   setDtsMmOutMode,  		// set function
   &dtsMmOutModeChoice      // constraint
};

Param dtsMmOutModeParam =
{
   "Output Mode",               // name
   OID_DTS_MM_OUT_MODE,         // oid
   OID_DTS_MM_OUT_MODE,         // EE tag 
   ACCESS_READWRITE,        	// access
   PRECISION_NONE,          	// precision
   WIDGET_RADIO_HORIZONTAL, 	// widget
   &intParamType,           	// type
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
   0,            			// default value
   getDtsMmUmLfeCut,  		// get function
   setDtsMmUmLfeCut,  		// set function
   &dtsMmUmLfeCutChoice     // constraint
};

Param dtsMmUmLfeCutParam =
{
   "Upmix LFE Cutoff (Hz)",       // name
   OID_DTS_MM_UM_LFE_CUT,         // oid
   OID_DTS_MM_UM_LFE_CUT,         // EE tag 
   ACCESS_READWRITE,        	  // access
   PRECISION_NONE,          	  // precision
   WIDGET_COMBO_BOX, 			  // widget
   &intParamType,           	  // type
   &dtsMmUmLfeCutIntParam         // type-specific content
};
#endif

//===========================================================================//
// DTS Multimerge Downmix Lfe Cutoff
#ifdef DTS_MULTIMERGE
static const NamedChoice dtsMmDmLfeCutValues[] =
{
   {  0,  "Pass Through" },
   {  1,  "60" },
   {  2,  "80" },
   {  3,  "100" },
   {  4,  "120" },
   {  5,  "140" },
};

static IntConstraint dtsMmDmLfeCutChoice = MAKE_INT_CHOICE(dtsMmDmLfeCutValues);

static IntParam dtsMmDmLfeCutIntParam =
{
   0,                     // default value
   getDtsMmDmLfeCut,  	  // get function
   setDtsMmDmLfeCut,  	  // set function
   &dtsMmDmLfeCutChoice   // constraint
};

Param dtsMmDmLfeCutParam =
{
   "Downmix LFE Cutoff (Hz)",     // name
   OID_DTS_MM_DM_LFE_CUT,         // oid
   OID_DTS_MM_DM_LFE_CUT,         // EE tag 
   ACCESS_READWRITE,        	  // access
   PRECISION_NONE,          	  // precision
   WIDGET_COMBO_BOX, 			  // widget
   &intParamType,           	  // type
   &dtsMmDmLfeCutIntParam         // type-specific content
};
#endif

//===========================================================================//
// Save DTS Multimerge Settings
#ifdef DTS_MULTIMERGE
static IntParam dtsMmSaveIntParam =
{
   0,        	  // default value
   NULL,          // get function
   setDtsMmSave,  // set function
   &saveChoice    // constraint
};

Param dtsMmSaveParam =
{
   "MultiMerge Settings",        // name
   OID_DTS_MM_SAVE_SET,    		 // oid
   EETAG_NONE,          		 // tag
   ACCESS_READWRITE,    		 // access
   PRECISION_NONE,      		 // precision
   WIDGET_BUTTON_PROMPT,		 // widget
   &intParamType,       		 // type
   &dtsMmSaveIntParam 			 // type-specific content
};
#endif

//===========================================================================//
// DTS MM Help Text - Output Mode
#ifdef DTS_MULTIMERGE
static StringParam helpMmOutputModeStringParam =
{
   "",  		          // default value
   240,                   // maximum length
   getHelpMmOutputMode,   // get function
   NULL,                  // set function
   NULL                   // constraint
};

Param helpMmOutputModeParam =
{
   "",               		    // name
   OID_HELP_MM_OUTPUT_MODE,     // oid
   EETAG_NONE,           		// read only
   ACCESS_READONLY,      		// access
   PRECISION_NONE,       		// precision
   WIDGET_RICH_LABEL,  			// widget
   &stringParamType,     		// type
   &helpMmOutputModeStringParam // type-specific content
};
#endif

//===========================================================================//
// DTS MM Help Text - Upmix Lfe Cutoff
#ifdef DTS_MULTIMERGE
static StringParam helpMmUmLfeCutStringParam =
{
   "",  		   		  // default value
   240,                   // maximum length
   getHelpMmUmLfeCut,  	  // get function
   NULL,                  // set function
   NULL                   // constraint
};

Param helpMmUmLfeCutParam =
{
   "",               	   	   // name
   OID_HELP_MM_UM_LFE_CUT,     // oid
   EETAG_NONE,           	   // read only
   ACCESS_READONLY,      	   // access
   PRECISION_NONE,       	   // precision
   WIDGET_RICH_LABEL,  		   // widget
   &stringParamType,     	   // type
   &helpMmUmLfeCutStringParam  // type-specific content
};
#endif

//===========================================================================//
// DTS MM Help Text - Downmix Lfe Cutoff
#ifdef DTS_MULTIMERGE
static StringParam helpMmDmLfeCutStringParam =
{
   "",  		   		// default value
   240,                 // maximum length
   getHelpMmDmLfeCut,  	// get function
   NULL,                // set function
   NULL                 // constraint
};

Param helpMmDmLfeCutParam =
{
   "",               	      // name
   OID_HELP_MM_DM_LFE_CUT,    // oid
   EETAG_NONE,           	  // read only
   ACCESS_READONLY,      	  // access
   PRECISION_NONE,       	  // precision
   WIDGET_RICH_LABEL,  		  // widget
   &stringParamType,     	  // type
   &helpMmDmLfeCutStringParam // type-specific content
};
#endif

//===========================================================================//
// DTS MM Help Text - Save Button
#ifdef DTS_MULTIMERGE
static StringParam helpDtsMmSaveStringParam =
{
   "",  		   			 // default value
   240,                   	 // maximum length
   getHelpDtsMmSave,  		 // get function
   NULL,                 	 // set function
   NULL                  	 // constraint
};

Param helpDtsMmSaveParam =
{
   "",               	     // name
   OID_HELP_DTS_MM_SAVE,     // oid
   EETAG_NONE,           	 // read only
   ACCESS_READONLY,      	 // access
   PRECISION_NONE,       	 // precision
   WIDGET_RICH_LABEL,  		 // widget
   &stringParamType,     	 // type
   &helpDtsMmSaveStringParam // type-specific content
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

/********************** DTS Multimerge Parameters END ************************/   
/*****************************************************************************/
/*****************************************************************************/

/*****************************************************************************/
/*****************************************************************************/
/**************************** DTS NLC Parameters *****************************/   
/*****************************************************************************/
/*****************************************************************************/
//===========================================================================//
// Save DTS NLC Settings
#ifdef DTS_NLC
static IntParam dtsNlcSaveIntParam =
{
   0,        	    // default value
   NULL,         	// get function
   setDtsNlcSave,   // set function
   &saveChoice      // constraint
};

Param dtsNlcSaveParam =
{
   "NLC Settings",          // name
   OID_DTS_NLC_SAVE_SET,    // oid
   EETAG_NONE,          	// tag
   ACCESS_READWRITE,    	// access
   PRECISION_NONE,      	// precision
   WIDGET_BUTTON_PROMPT,	// widget
   &intParamType,       	// type
   &dtsNlcSaveIntParam 		// type-specific content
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
   0,            	      // default value
   getDtsNlcPreset,  	  // get function
   setDtsNlcPreset,  	  // set function
   &dtsNlcPresetChoice    // constraint
};

Param dtsNlcPresetParam =
{
   "Preset",               // name
   OID_DTS_NLC_PRESET,     // oid
   OID_DTS_NLC_PRESET,     // EE tag 
   ACCESS_READWRITE,       // access
   PRECISION_NONE,         // precision
   WIDGET_COMBO_BOX, 	   // widget
   &intParamType,          // type
   &dtsNlcPresetIntParam   // type-specific content
};
#endif

//===========================================================================//
// DTS NLC Target Level
#ifdef DTS_NLC
static const int nlcTargetLevelValues[] =
{
     0,  39, //value min, max
   -40,  -1, //display min, max
};

static IntConstraint nlcTargetLevelRange = MAKE_INT_RANGE(nlcTargetLevelValues);

static IntParam nlcTargetLevelIntParam =
{
   0,            		// default value
   getNlcTargetLevel,   // get function
   setNlcTargetLevel,   // set function
   &nlcTargetLevelRange // constraint
};

Param nlcTargetLevelParam =
{
   "ITU-R BS.1770 Target Loudness (LKFS)",             // name
   OID_NLC_TARGET_LEVEL,     // oid
   OID_NLC_TARGET_LEVEL,     // EE tag 
   ACCESS_READWRITE,         // access
   PRECISION_NONE,           // precision
   WIDGET_SLIDER_HORIZONTAL, // widget
   &intParamType,            // type
   &nlcTargetLevelIntParam   // type-specific content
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
   0,            	      // default value
   getNlcOutputMode,  	  // get function
   setNlcOutputMode,  	  // set function
   &nlcOutputModeChoice   // constraint
};

Param nlcOutputModeParam =
{
   "Output Mode",           // name
   OID_NLC_OUTPUT_MODE,     // oid
   OID_NLC_OUTPUT_MODE,     // EE tag 
   ACCESS_READWRITE,        // access
   PRECISION_NONE,          // precision
   WIDGET_RADIO_HORIZONTAL, // widget
   &intParamType,           // type
   &nlcOutputModeIntParam   // type-specific content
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
   80,            				   // default value
   getNlcCorrectionRatio,  		   // get function
   setNlcUserCorrectionRatio,  	   // set function
   &nlcUserCorrectionRatioRange    // constraint
};

Param nlcUserCorrectionRatioParam =
{
   "Correction Ratio",              // name
   OID_NLC_USER_CORRECTION,         // oid
   OID_NLC_USER_CORRECTION,         // EE tag 
   ACCESS_READWRITE,        		// access
   PRECISION_2,          			// precision
   WIDGET_SLIDER_HORIZONTAL, 		// widget
   &intParamType,           		// type
   &nlcUserCorrectionRatioIntParam  // type-specific content
};

Param nlcUserCorrectionRatioAltParam =
{
   "Correction Ratio",               // name
   OID_NLC_USER_CORRECTION_ALT,      // oid
   OID_NLC_USER_CORRECTION_ALT,      // EE tag 
   ACCESS_READONLY,        			 // access
   PRECISION_2,          			 // precision
   WIDGET_TEXTBOX, 					 // widget
   &intParamType,           		 // type
   &nlcUserCorrectionRatioIntParam   // type-specific content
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
   0,            			     // default value
   getNlcUpperThreshold,  		 // get function
   setNlcUserUpperThreshold,  	 // set function
   &nlcUserUpperThresholdRange   // constraint
};

Param nlcUserUpperThresholdParam =
{
   "Upper Threshold (db)",        	 // name
   OID_NLC_USER_UPPER_TH,         	 // oid
   OID_NLC_USER_UPPER_TH,         	 // EE tag 
   ACCESS_READWRITE,        		 // access
   PRECISION_NONE,          		 // precision
   WIDGET_SLIDER_HORIZONTAL, 		 // widget
   &intParamType,           		 // type
   &nlcUserUpperThresholdIntParam    // type-specific content
};

Param nlcUserUpperThresholdAltParam =
{
   "Upper Threshold (db)",            // name
   OID_NLC_USER_UPPER_TH_ALT,         // oid
   OID_NLC_USER_UPPER_TH_ALT,         // EE tag 
   ACCESS_READONLY,        			  // access
   PRECISION_NONE,          		  // precision
   WIDGET_TEXTBOX, 					  // widget
   &intParamType,           		  // type
   &nlcUserUpperThresholdIntParam     // type-specific content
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
   0,            				 // default value
   getNlcLowerThreshold,  		 // get function
   setNlcUserLowerThreshold,  	 // set function
   &nlcUserLowerThresholdRange   // constraint
};

Param nlcUserLowerThresholdParam =
{
   "Lower Threshold (db)",             // name
   OID_NLC_USER_LOWER_TH,         	   // oid
   OID_NLC_USER_LOWER_TH,         	   // EE tag 
   ACCESS_READWRITE,        		   // access
   PRECISION_NONE,          		   // precision
   WIDGET_SLIDER_HORIZONTAL,		   // widget
   &intParamType,           		   // type
   &nlcUserLowerThresholdIntParam      // type-specific content
};

Param nlcUserLowerThresholdAltParam =
{
   "Lower Threshold (db)",            // name
   OID_NLC_USER_LOWER_TH_ALT,         // oid
   OID_NLC_USER_LOWER_TH_ALT,         // EE tag 
   ACCESS_READONLY,        			  // access
   PRECISION_NONE,          		  // precision
   WIDGET_TEXTBOX, 					  // widget
   &intParamType,           		  // type
   &nlcUserLowerThresholdIntParam     // type-specific content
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
   12,            			// default value
   getNlcDeadBand,  		// get function
   setNlcUserDeadBand,  	// set function
   &nlcUserDeadBandRange    // constraint
};

Param nlcUserDeadBandParam =
{
   "Dead Band (db)",             // name
   OID_NLC_USER_DEAD_BAND,       // oid
   OID_NLC_USER_DEAD_BAND,       // EE tag 
   ACCESS_READWRITE,        	 // access
   PRECISION_1,          		 // precision
   WIDGET_SLIDER_HORIZONTAL, 	 // widget
   &intParamType,           	 // type
   &nlcUserDeadBandIntParam      // type-specific content
};

Param nlcUserDeadBandAltParam =
{
   "Dead Band (db)",             // name
   OID_NLC_USER_DEAD_BAND_ALT,   // oid
   OID_NLC_USER_DEAD_BAND_ALT,   // EE tag 
   ACCESS_READONLY,       		 // access
   PRECISION_1,          		 // precision
   WIDGET_TEXTBOX, 				 // widget
   &intParamType,           	 // type
   &nlcUserDeadBandIntParam      // type-specific content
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
   30,           			  // default value
   getNlcNoiseFloor,  		  // get function
   setNlcUserNoiseFloor,  	  // set function
   &nlcUserNoiseFloorRange    // constraint
};

Param nlcUserNoiseFloorParam =
{
   "Noise Floor (db)",          // name
   OID_NLC_USER_NOISE_FLOOR,    // oid
   OID_NLC_USER_NOISE_FLOOR,    // EE tag 
   ACCESS_READWRITE,        	// access
   PRECISION_NONE,          	// precision
   WIDGET_SLIDER_HORIZONTAL, 	// widget
   &intParamType,           	// type
   &nlcUserNoiseFloorIntParam   // type-specific content
};

Param nlcUserNoiseFloorAltParam =
{
   "Noise Floor (db)",             // name
   OID_NLC_USER_NOISE_FLOOR_ALT,   // oid
   OID_NLC_USER_NOISE_FLOOR_ALT,   // EE tag 
   ACCESS_READONLY,        		   // access
   PRECISION_NONE,          	   // precision
   WIDGET_TEXTBOX, 				   // widget
   &intParamType,           	   // type
   &nlcUserNoiseFloorIntParam      // type-specific content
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
   50,            				 // default value
   getNlcAttackRise,  			 // get function
   setNlcUserAttackRise,  		 // set function
   &nlcUserAttackRiseRange       // constraint
};

Param nlcUserAttackRiseParam =
{
   "Attack/Rise (ms)",             // name
   OID_NLC_USER_ATTACK_RISE,       // oid
   OID_NLC_USER_ATTACK_RISE,       // EE tag 
   ACCESS_READWRITE,        	   // access
   PRECISION_NONE,          	   // precision
   WIDGET_SLIDER_HORIZONTAL, 	   // widget
   &intParamType,           	   // type
   &nlcUserAttackRiseIntParam      // type-specific content
};

Param nlcUserAttackRiseAltParam =
{
   "Attack/Rise (ms)",             // name
   OID_NLC_USER_ATTACK_RISE_ALT,   // oid
   OID_NLC_USER_ATTACK_RISE_ALT,   // EE tag 
   ACCESS_READONLY,        		   // access
   PRECISION_NONE,          	   // precision
   WIDGET_TEXTBOX, 				   // widget
   &intParamType,           	   // type
   &nlcUserAttackRiseIntParam      // type-specific content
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
   220,            		          // default value
   getNlcReleaseFall,  			  // get function
   setNlcUserReleaseFall,  		  // set function
   &nlcUserReleaseFallRange       // constraint
};

Param nlcUserReleaseFallParam =
{
   "Release/Fall (ms)",             // name
   OID_NLC_USER_RELEASE_FALL,       // oid
   OID_NLC_USER_RELEASE_FALL,       // EE tag 
   ACCESS_READWRITE,        		// access
   PRECISION_NONE,          		// precision
   WIDGET_SLIDER_HORIZONTAL, 		// widget
   &intParamType,           		// type
   &nlcUserReleaseFallIntParam      // type-specific content
};

Param nlcUserReleaseFallAltParam =
{
   "Release/Fall (ms)",             // name
   OID_NLC_USER_RELEASE_FALL_ALT,   // oid
   OID_NLC_USER_RELEASE_FALL_ALT,   // EE tag 
   ACCESS_READONLY,        			// access
   PRECISION_NONE,          		// precision
   WIDGET_TEXTBOX, 					// widget
   &intParamType,           		// type
   &nlcUserReleaseFallIntParam      // type-specific content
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
   0,            				     // default value
   getNlcFrequencyShaping,  		 // get function
   setNlcUserFrequencyShaping,  	 // set function
   &nlcUserFrequencyShapingRange     // constraint
};

Param nlcUserFrequencyShapingParam =
{
   "Frequency Shaping",               // name
   OID_NLC_USER_FREQ_SHAPING,         // oid
   OID_NLC_USER_FREQ_SHAPING,         // EE tag 
   ACCESS_READWRITE,        		  // access
   PRECISION_2,          			  // precision
   WIDGET_SLIDER_HORIZONTAL, 		  // widget
   &intParamType,           		  // type
   &nlcUserFrequencyShapingIntParam   // type-specific content
};

Param nlcUserFrequencyShapingAltParam =
{
   "Frequency Shaping",                	 // name
   OID_NLC_USER_FREQ_SHAPING_ALT,        // oid
   OID_NLC_USER_FREQ_SHAPING_ALT,        // EE tag 
   ACCESS_READONLY,        				 // access
   PRECISION_2,          				 // precision
   WIDGET_TEXTBOX, 						 // widget
   &intParamType,           			 // type
   &nlcUserFrequencyShapingIntParam      // type-specific content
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
   5,            					    // default value
   getNlcCompressorThreshold,  			// get function
   setNlcUserCompressorThreshold,  		// set function
   &nlcUserCompressorThresholdRange     // constraint
};

Param nlcUserCompressorThresholdParam =
{
   "Compressor Threshold (db)",             // name
   OID_NLC_USER_COMP_THRESH,         		// oid
   OID_NLC_USER_COMP_THRESH,        		// EE tag 
   ACCESS_READWRITE,        				// access
   PRECISION_NONE,          				// precision
   WIDGET_SLIDER_HORIZONTAL, 				// widget
   &intParamType,           				// type
   &nlcUserCompressorThresholdIntParam      // type-specific content
};

Param nlcUserCompressorThresholdAltParam =
{
   "Compressor Threshold (db)",             // name
   OID_NLC_USER_COMP_THRESH_ALT,         	// oid
   OID_NLC_USER_COMP_THRESH_ALT,         	// EE tag 
   ACCESS_READONLY,        					// access
   PRECISION_NONE,          				// precision
   WIDGET_TEXTBOX, 							// widget
   &intParamType,           				// type
   &nlcUserCompressorThresholdIntParam      // type-specific content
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
   50,            				   // default value
   getNlcCompressorRatio,  		   // get function
   setNlcUserCompressorRatio,  	   // set function
   &nlcUserCompressorRatioRange    // constraint
};

Param nlcUserCompressorRatioParam =
{
   "Compressor Ratio",              // name
   OID_NLC_USER_COMP_RATIO,         // oid
   OID_NLC_USER_COMP_RATIO,         // EE tag 
   ACCESS_READWRITE,        		// access
   PRECISION_2,          			// precision
   WIDGET_SLIDER_HORIZONTAL, 		// widget
   &intParamType,           		// type
   &nlcUserCompressorRatioIntParam  // type-specific content
};

Param nlcUserCompressorRatioAltParam =
{
   "Compressor Ratio",                 // name
   OID_NLC_USER_COMP_RATIO_ALT,        // oid
   OID_NLC_USER_COMP_RATIO_ALT,        // EE tag 
   ACCESS_READONLY,        			   // access
   PRECISION_2,          			   // precision
   WIDGET_TEXTBOX, 					   // widget
   &intParamType,           		   // type
   &nlcUserCompressorRatioIntParam     // type-specific content
};
#endif


//===========================================================================//
// Save DTS NLC User Settings
#ifdef DTS_NLC
static IntParam nlcUserSaveIntParam =
{
   0,        		   // default value
   NULL,         	   // get function
   setNlcUserSave,     // set function
   &saveChoice         // constraint
};

Param nlcUserSaveParam =
{
   "Preset",             // name
   OID_NLC_USER_SAVE,    // oid
   EETAG_NONE,           // tag
   ACCESS_READWRITE,     // access
   PRECISION_NONE,       // precision
   WIDGET_BUTTON_PROMPT, // widget
   &intParamType,        // type
   &nlcUserSaveIntParam  // type-specific content
}; 
#endif

//===========================================================================//
// Set Default Target Level for 1770
#ifdef DTS_NLC
static const NamedChoice targetLevel1770Values[] =
{
   {  0,   "Set" },
   {  1,   "Set" },
};

static IntConstraint targetLevel1770Choice = MAKE_INT_CHOICE(targetLevel1770Values);

static IntParam targetLevel1770IntParam =
{
   0,                      // default value
   NULL,        		   // get function
   setTargetLevel1770,     // set function
   &targetLevel1770Choice  // constraint
};

Param targetLevel1770Param =
{
   "ATSC Recommended Loudness(-24 LKFS)",    // name
   OID_DTS_NLC_1770_SET,    // oid
   EETAG_NONE,          	// tag
   ACCESS_READWRITE,    	// access
   PRECISION_NONE,      	// precision
   WIDGET_BUTTON_NO_PROMPT, // widget
   &intParamType,       	// type
   &targetLevel1770IntParam // type-specific content
};
#endif

//===========================================================================//
// DTS NLC Help Text - Output Mode
#ifdef DTS_NLC
static StringParam helpNlcOutputModeStringParam =
{
   "",  		   		  // default value
   240,                   // maximum length
   getHelpNlcOutputMode,  // get function
   NULL,                  // set function
   NULL                   // constraint
};

Param helpNlcOutputModeParam =
{
   "",               		  // name
   OID_HELP_NLC_OUT_MODE,     // oid
   EETAG_NONE,           	  // read only
   ACCESS_READONLY,      	  // access
   PRECISION_NONE,      	  // precision
   WIDGET_RICH_LABEL,  		  // widget
   &stringParamType,     	  // type
   &helpNlcOutputModeStringParam  // type-specific content
};
#endif

//===========================================================================//
// DTS NLC Help Text - Target Level
#ifdef DTS_NLC
static StringParam helpNlcTargetLevelStringParam =
{
   "",  		   			// default value
   240,                   	// maximum length
   getHelpNlcTargetLevel,  	// get function
   NULL,                 	// set function
   NULL                  	// constraint
};

Param helpNlcTargetLevelParam =
{
   "",               		  // name
   OID_HELP_NLC_TRGT_LVL,     // oid
   EETAG_NONE,           	  // read only
   ACCESS_READONLY,      	  // access
   PRECISION_NONE,       	  // precision
   WIDGET_RICH_LABEL,  		  // widget
   &stringParamType,     	  // type
   &helpNlcTargetLevelStringParam  // type-specific content
};
#endif

//===========================================================================//
// DTS NLC Help Text - Recommended Level
#ifdef DTS_NLC
static StringParam helpNlcRecommendedLevelStringParam =
{
   "",  		   			    // default value
   240,                      	// maximum length
   getHelpNlcRecommendedLevel,  // get function
   NULL,                 		// set function
   NULL                  		// constraint
};

Param helpNlcRecommendedLevelParam =
{
   "",               		   	        // name
   OID_HELP_NLC_RECOM_LEVEL,     		// oid
   EETAG_NONE,           	  			// read only
   ACCESS_READONLY,      	  			// access
   PRECISION_NONE,       	  			// precision
   WIDGET_RICH_LABEL,  		  			// widget
   &stringParamType,     	  	   	    // type
   &helpNlcRecommendedLevelStringParam  // type-specific content
};
#endif

//===========================================================================//
// DTS NLC Help Text - Correction Ratio
#ifdef DTS_NLC
static StringParam helpNlcCorrRatioStringParam =
{
   "",  		   		 // default value
   240,                  // maximum length
   getHelpNlcCorrRatio,  // get function
   NULL,                 // set function
   NULL                  // constraint
};

Param helpNlcCorrRatioParam =
{
   "",               		     // name
   OID_HELP_NLC_CORR_RATIO,      // oid
   EETAG_NONE,           		 // read only
   ACCESS_READONLY,      		 // access
   PRECISION_NONE,       		 // precision
   WIDGET_RICH_LABEL,  			 // widget
   &stringParamType,     		 // type
   &helpNlcCorrRatioStringParam  // type-specific content
};
#endif

//===========================================================================//
// DTS NLC Help Text - Upper Threshold
#ifdef DTS_NLC
static StringParam helpNlcUpperThreshStringParam =
{
   "",  		          // default value
   240,                   // maximum length
   getHelpNlcUpperThresh, // get function
   NULL,                  // set function
   NULL                   // constraint
};

Param helpNlcUpperThreshParam =
{
   "",                            // name
   OID_HELP_NLC_UPPER_THRESH,     // oid
   EETAG_NONE,           		  // read only
   ACCESS_READONLY,      		  // access
   PRECISION_NONE,       		  // precision
   WIDGET_RICH_LABEL,  			  // widget
   &stringParamType,     		  // type
   &helpNlcUpperThreshStringParam // type-specific content
};
#endif

//===========================================================================//
// DTS NLC Help Text - Lower Threshold
#ifdef DTS_NLC
static StringParam helpNlcLowerThreshStringParam =
{
   "",  		           // default value
   240,                    // maximum length
   getHelpNlcLowerThresh,  // get function
   NULL,                   // set function
   NULL                    // constraint
};

Param helpNlcLowerThreshParam =
{
   "",               		      // name
   OID_HELP_NLC_LOWER_THRESH,     // oid
   EETAG_NONE,           		  // read only
   ACCESS_READONLY,      		  // access
   PRECISION_NONE,       		  // precision
   WIDGET_RICH_LABEL,  			  // widget
   &stringParamType,     		  // type
   &helpNlcLowerThreshStringParam  // type-specific content
};
#endif

//===========================================================================//
// DTS NLC Help Text - Dead Band
#ifdef DTS_NLC
static StringParam helpNlcDeadBandStringParam =
{
   "",  		          // default value
   240,                   // maximum length
   getHelpNlcDeadBand,    // get function
   NULL,                  // set function
   NULL                   // constraint
};

Param helpNlcDeadBandParam =
{
   "",               	        // name
   OID_HELP_NLC_DEAD_BAND,      // oid
   EETAG_NONE,           		// read only
   ACCESS_READONLY,      		// access
   PRECISION_NONE,       		// precision
   WIDGET_RICH_LABEL,  			// widget
   &stringParamType,     		// type
   &helpNlcDeadBandStringParam  // type-specific content
};
#endif

//===========================================================================//
// DTS NLC Help Text - Noise Floor
#ifdef DTS_NLC
static StringParam helpNlcNoiseFloorStringParam =
{
   "",  		           // default value
   240,                    // maximum length
   getHelpNlcNoiseFloor,   // get function
   NULL,                   // set function
   NULL                    // constraint
};

Param helpNlcNoiseFloorParam =
{
   "",               		       // name
   OID_HELP_NLC_NOISE_FLOOR,       // oid
   EETAG_NONE,           		   // read only
   ACCESS_READONLY,      		   // access
   PRECISION_NONE,       		   // precision
   WIDGET_RICH_LABEL,  			   // widget
   &stringParamType,     		   // type
   &helpNlcNoiseFloorStringParam   // type-specific content
};
#endif

//===========================================================================//
// DTS NLC Help Text - Attack Rise
#ifdef DTS_NLC
static StringParam helpNlcAttackRiseStringParam =
{
   "",  		          // default value
   240,                   // maximum length
   getHelpNlcAttackRise,  // get function
   NULL,                  // set function
   NULL                   // constraint
};

Param helpNlcAttackRiseParam =
{
   "",               		     // name
   OID_HELP_NLC_ATTACK_RISE,     // oid
   EETAG_NONE,           		 // read only
   ACCESS_READONLY,      		 // access
   PRECISION_NONE,       		 // precision
   WIDGET_RICH_LABEL,  			 // widget
   &stringParamType,     		 // type
   &helpNlcAttackRiseStringParam  // type-specific content
};
#endif

//===========================================================================//
// DTS NLC Help Text - Release Fall
#ifdef DTS_NLC
static StringParam helpNlcReleaseFallStringParam =
{
   "",  		   			// default value
   240,                   	// maximum length
   getHelpNlcReleaseFall,   // get function
   NULL,                 	// set function
   NULL                  	// constraint
};

Param helpNlcReleaseFallParam =
{
   "",               		      // name
   OID_HELP_NLC_RELEASE_FALL,     // oid
   EETAG_NONE,           		  // read only
   ACCESS_READONLY,      		  // access
   PRECISION_NONE,       		  // precision
   WIDGET_RICH_LABEL,  			  // widget
   &stringParamType,     		  // type
   &helpNlcReleaseFallStringParam // type-specific content
};
#endif

//===========================================================================//
// DTS NLC Help Text - Compressor Threshold
#ifdef DTS_NLC
static StringParam helpNlcCompThreshStringParam =
{
   "",  		   			// default value
   240,                   	// maximum length
   getHelpNlcCompThresh,    // get function
   NULL,                 	// set function
   NULL                  	// constraint
};

Param helpNlcCompThreshParam =
{
   "",               		     // name
   OID_HELP_NLC_COMP_THRESH,     // oid
   EETAG_NONE,           		 // read only
   ACCESS_READONLY,      		 // access
   PRECISION_NONE,       		 // precision
   WIDGET_RICH_LABEL,  			 // widget
   &stringParamType,     		 // type
   &helpNlcCompThreshStringParam  // type-specific content
};
#endif

//===========================================================================//
// DTS NLC Help Text - Compressor Ratio
#ifdef DTS_NLC
static StringParam helpNlcCompRatioStringParam =
{
   "",  		          // default value
   240,                   // maximum length
   getHelpNlcCompRatio,   // get function
   NULL,                  // set function
   NULL                   // constraint
};

Param helpNlcCompRatioParam =
{
   "",               		    // name
   OID_HELP_NLC_COMP_RATIO,     // oid
   EETAG_NONE,           		// read only
   ACCESS_READONLY,      		// access
   PRECISION_NONE,       		// precision
   WIDGET_RICH_LABEL,  			// widget
   &stringParamType,     		// type
   &helpNlcCompRatioStringParam // type-specific content
};
#endif

//===========================================================================//
// DTS NLC Help Text - Preset Save
#ifdef DTS_NLC
static StringParam helpNlcPresetSaveStringParam =
{
   "",  		          // default value
   240,                   // maximum length
   getHelpNlcPresetSave,  // get function
   NULL,                  // set function
   NULL                   // constraint
};

Param helpNlcPresetSaveParam =
{
   "",               		     // name
   OID_HELP_NLC_PRESET_SAVE,     // oid
   EETAG_NONE,           		 // read only
   ACCESS_READONLY,      		 // access
   PRECISION_NONE,       		 // precision
   WIDGET_RICH_LABEL,  			 // widget
   &stringParamType,     		 // type
   &helpNlcPresetSaveStringParam  // type-specific content
};
#endif

//===========================================================================//
// DTS NLC Help Text - Save Settings
#ifdef DTS_NLC
static StringParam helpNlcSaveStringParam =
{
   "",  		          // default value
   240,                   // maximum length
   getHelpNlcSave,  	  // get function
   NULL,                  // set function
   NULL                   // constraint
};

Param helpNlcSaveParam =
{
   "",                      // name
   OID_HELP_NLC_SAVE,     	// oid
   EETAG_NONE,            	// read only
   ACCESS_READONLY,       	// access
   PRECISION_NONE,        	// precision
   WIDGET_RICH_LABEL,       // widget
   &stringParamType,        // type
   &helpNlcSaveStringParam  // type-specific content
};
#endif

//===========================================================================//
// DTS NLC Help Text - Preset
#ifdef DTS_NLC
static StringParam helpNlcPresetStringParam =
{
   "",  		       // default value
   240,                // maximum length
   getHelpNlcPreset,   // get function
   NULL,               // set function
   NULL                // constraint
};

Param helpNlcPresetParam =
{
   "",               	      // name
   OID_HELP_NLC_PRESET,       // oid
   EETAG_NONE,           	  // read only
   ACCESS_READONLY,      	  // access
   PRECISION_NONE,       	  // precision
   WIDGET_RICH_LABEL,  		  // widget
   &stringParamType,     	  // type
   &helpNlcPresetStringParam  // type-specific content
};
#endif

/************************** DTS NLC Parameters END ***************************/   
/*****************************************************************************/
/*****************************************************************************/

/*****************************************************************************/
/*****************************************************************************/
/************************ DTS NLC Logging Parameters *************************/   
/*****************************************************************************/
/*****************************************************************************/
//===========================================================================//
// NLC Logging live puls string
#ifdef NLC_LOG
static StringParam nlcLogLiveStringParam =
{
   "",                   // default value
   13,                   // maximum length
   getNlcLogLive,     	 // get function
   NULL,                 // set function
   NULL                  // constraint
};

Param nlcLogLiveParam =
{
   "nlcloglive",            // name
   OID_NLC_LOG_1,        	// oid
   EETAG_NONE,           	// read only
   ACCESS_READONLY,      	// access
   PRECISION_NONE,			// precision
   WIDGET_HIDDEN,  			// widget
   &stringParamType,     	// type
   &nlcLogLiveStringParam   // type-specific content
};
#endif

//===========================================================================//
// Card ID for Logging
#ifdef NLC_LOG
static StringParam cardIdStringParam =
{
   "-",            // default value
   16,			   //maximum length
   getCardId,  	   // get function
   NULL,  		   // set function
   NULL      	   // constraint
};

Param cardIdParam =
{
   "Logging ID",            // name
   OID_NLC_LOG_ID,        	// oid
   EETAG_NONE,         		// EE tag 
   ACCESS_READONLY,        	// access
   PRECISION_NONE,          // precision
   WIDGET_NONE, 			// widget
   &stringParamType,        // type
   &cardIdStringParam   	// type-specific content
};
#endif

/********************** DTS NLC Logging Parameters END ***********************/   
/*****************************************************************************/
/*****************************************************************************/

/*****************************************************************************/
/*****************************************************************************/
/*************************** Temporary Parameters ****************************/   
/*****************************************************************************/
/*****************************************************************************/

//===========================================================================//
// Card Alarm Parameter
static IntParam cardAlarmIntParam =
{
   0,        				 // default value
   getCardAlarm,             // get function
   NULL,    				 // set function
   NULL        	 			 // constraint
};

Param cardAlarmParam =
{
   "",        				     // name
   OID_CARD_ALARM_PARAM,  	 	 // oid
   EETAG_NONE,          		 // tag
   ACCESS_READONLY,    		 	 // access
   PRECISION_NONE,      		 // precision
   WIDGET_NONE,		 			 // widget
   &intParamType,       		 // type
   &cardAlarmIntParam 	 		 // type-specific content
};

/************************* Temporary Parameters END **************************/   
/*****************************************************************************/
/*****************************************************************************/


/*******************************************************************************
 * All parameters are defined above.
 * The following section defines the list of params to be sent to DashBoard.
 ******************************************************************************/
//Custom output routing - Custom input routing
Param * const dbParams00[] =
{
   // Temporary Parameters
   &cardAlarmParam,
   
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
   &xAudioStatusParam,
#ifndef M6205A
#ifdef DOLBY_DECODER
   &dolbyStatusParam,
#else
   &dtsStatusParam, 
#endif   
#endif
   &wbsLogoParam, 

   //formating params
   &inputHeaderParam,
   &outputHeaderParam,
   &hiddenParam,
   &separatorParam1,
   &setPageParam,
   &helpPageParam,
#ifdef COMP_ROUT
   &embChanLineParam,
   &lrLabelParam,
   &dboardInAudioParam,
#endif

   // audio routing menu
   &audioGroupParam,
   &audioRoutSaveParam,
#ifdef COMP_ROUT
   &muxAes1Param,
   &muxAes2Param,
   &muxAes3Param,
   &muxAes4Param,
   &muxAes5Param,
   &muxAes6Param,
   &muxAes7Param,
   &muxAes8Param,
   &defaultRoutingParam,
#endif
   
   &helpAudioGroupsParam,
   &helpAudioSaveParam,
   &helpDashDisabledParam,
#ifdef COMP_ROUT
   &helpSdiAudioEmbedderParam,
   &helpSetDefaultAudioParam,
   &helpExternalAudioParam,
#endif

   // audio routing in daughter board menu
#ifndef M6205A
#ifdef COMP_ROUT
   &dboardIn1Param,
   &dboardIn2Param,
   &dboardIn3Param,
   &dboardIn4Param,
   &dboardDefaultInputParam,
   
   &helpDtsInputAudioParam,
   &helpDtsSetDefaultAudioParam,
#endif
#endif

   // dolby menu
#ifdef DOLBY_DECODER
   &dolbySelectParam,
   &dialnormParam,
   &dolbySaveParam,

   &helpDolbyDialnormParam,
#endif
   
   //dts info menu
#ifndef M6205A
#ifndef DOLBY_DECODER
   &dtsModelNoParam,
   &dtsSerialNoParam,
   &dtsHardwareRevParam,
   &dtsFirmwareRevParam,
   &dtsAlgorithmRevParam,
#endif
#endif

   //upmix menu
#ifdef DTS_UPMIX
   &dtsUmLfeFuncParam,
   &dtsUmOutModeParam,
   &dtsUpmixSaveParam,
#ifndef COMP_ROUT
   &dtsSelectParam,
#endif

   &helpDtsSelectorParam,
   &helpOutputModeParam,
   &helpOutputMode2Param,
   &helpLfeModeParam,
   &helpDtsSaveParam,
#endif

   //Multimerge menu
#ifdef DTS_MULTIMERGE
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

   //NLC menu
#ifdef DTS_NLC
   &dtsNlcSaveParam,
   &dtsNlcPresetParam,
   &nlcTargetLevelParam,
   &nlcOutputModeParam,
   &targetLevel1770Param,

   &helpNlcOutputModeParam,
   &helpNlcTargetLevelParam,
   &helpNlcRecommendedLevelParam,
#endif
   
   //NLC User menu
#ifdef DTS_NLC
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

   &nlcUserCorrectionRatioAltParam,
   &nlcUserUpperThresholdAltParam,
   &nlcUserLowerThresholdAltParam,
   &nlcUserDeadBandAltParam,
   &nlcUserNoiseFloorAltParam,
   &nlcUserAttackRiseAltParam,
   &nlcUserReleaseFallAltParam,
   &nlcUserFrequencyShapingAltParam,
   &nlcUserCompressorThresholdAltParam,
   &nlcUserCompressorRatioAltParam,

   &nlcUserSaveParam,
   
   &helpNlcCorrRatioParam,
   &helpNlcUpperThreshParam,
   &helpNlcLowerThreshParam,
   &helpNlcDeadBandParam,
   &helpNlcNoiseFloorParam,
   &helpNlcAttackRiseParam,
   &helpNlcReleaseFallParam,
   &helpNlcCompThreshParam,
   &helpNlcCompRatioParam,
   &helpNlcPresetParam,
   &helpNlcPresetSaveParam,
   &helpNlcSaveParam,
#endif   

   //NLC Logging Params
#ifdef NLC_LOG
   &nlcLogLiveParam,
   &cardIdParam,
#endif      
};

#define numParams00 (sizeof(dbParams00) / sizeof(Param*))

#ifdef COMP_ROUT
// Default output routing - Custom input routing
Param * const dbParams01[] =
{
   // Temporary Parameters
   &cardAlarmParam,
   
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
   &xAudioStatusParam,
#ifndef M6205A
#ifdef DOLBY_DECODER
   &dolbyStatusParam,
#else
   &dtsStatusParam, 
#endif   
#endif
   &wbsLogoParam, 

   //formating params
   &inputHeaderParam,
   &outputHeaderParam,
   &hiddenParam,
   &separatorParam1,
   &setPageParam,
   &helpPageParam,
#ifdef COMP_ROUT
   &embChanLineAltParam,
   &lrLabelParam,
   &dboardInAudioParam,
#endif

   // audio routing menu
   &audioGroupParam,
   &audioRoutSaveParam,
#ifdef COMP_ROUT
   &muxAes1AltParam,
   &muxAes2AltParam,
   &muxAes3AltParam,
   &muxAes4AltParam,
   &muxAes5AltParam,
   &muxAes6AltParam,
   &muxAes7AltParam,
   &muxAes8AltParam,
   &customRoutingParam,
#endif
   
   &helpAudioGroupsParam,
   &helpAudioSaveParam,
   &helpDashDisabledParam,
#ifdef COMP_ROUT
   &helpSdiAudioEmbedderParam,
   &helpSetDefaultAudioParam,
   &helpExternalAudioParam,
#endif

   // audio routing in daughter board menu
#ifndef M6205A
#ifdef COMP_ROUT
   &dboardIn1Param,
   &dboardIn2Param,
   &dboardIn3Param,
   &dboardIn4Param,
   &dboardDefaultInputParam,
   
   &helpDtsInputAudioParam,
   &helpDtsSetDefaultAudioParam,
#endif
#endif

   // dolby menu
#ifdef DOLBY_DECODER
   &dolbySelectParam,
   &dialnormParam,
   &dolbySaveParam,

   &helpDolbyDialnormParam,
#endif
   
   //dts info menu
#ifndef M6205A
#ifndef DOLBY_DECODER
   &dtsModelNoParam,
   &dtsSerialNoParam,
   &dtsHardwareRevParam,
   &dtsFirmwareRevParam,
   &dtsAlgorithmRevParam,
#endif
#endif

   //upmix menu
#ifdef DTS_UPMIX
   &dtsUmLfeFuncParam,
   &dtsUmOutModeParam,
   &dtsUpmixSaveParam,
#ifndef COMP_ROUT
   &dtsSelectParam,
#endif

   &helpDtsSelectorParam,
   &helpOutputModeParam,
   &helpOutputMode2Param,
   &helpLfeModeParam,
   &helpDtsSaveParam,
#endif

   //Multimerge menu
#ifdef DTS_MULTIMERGE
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

   //NLC menu
#ifdef DTS_NLC
   &dtsNlcSaveParam,
   &dtsNlcPresetParam,
   &nlcTargetLevelParam,
   &nlcOutputModeParam,
   &targetLevel1770Param,

   &helpNlcOutputModeParam,
   &helpNlcTargetLevelParam,
   &helpNlcRecommendedLevelParam,
#endif
   
   //NLC User menu
#ifdef DTS_NLC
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

   &nlcUserCorrectionRatioAltParam,
   &nlcUserUpperThresholdAltParam,
   &nlcUserLowerThresholdAltParam,
   &nlcUserDeadBandAltParam,
   &nlcUserNoiseFloorAltParam,
   &nlcUserAttackRiseAltParam,
   &nlcUserReleaseFallAltParam,
   &nlcUserFrequencyShapingAltParam,
   &nlcUserCompressorThresholdAltParam,
   &nlcUserCompressorRatioAltParam,

   &nlcUserSaveParam,
   
   &helpNlcCorrRatioParam,
   &helpNlcUpperThreshParam,
   &helpNlcLowerThreshParam,
   &helpNlcDeadBandParam,
   &helpNlcNoiseFloorParam,
   &helpNlcAttackRiseParam,
   &helpNlcReleaseFallParam,
   &helpNlcCompThreshParam,
   &helpNlcCompRatioParam,
   &helpNlcPresetParam,
   &helpNlcPresetSaveParam,
   &helpNlcSaveParam,
#endif   

   //NLC Logging Params
#ifdef NLC_LOG
   &nlcLogLiveParam,
   &cardIdParam,
#endif      
};
#endif

#define numParams01 (sizeof(dbParams01) / sizeof(Param*))

#ifdef COMP_ROUT
//Custom output routing - Default input routing
Param * const dbParams10[] =
{
   // Temporary Parameters
   &cardAlarmParam,
   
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
   &xAudioStatusParam,
#ifndef M6205A
#ifdef DOLBY_DECODER
   &dolbyStatusParam,
#else
   &dtsStatusParam, 
#endif   
#endif
   &wbsLogoParam, 

   //formating params
   &inputHeaderParam,
   &outputHeaderParam,
   &hiddenParam,
   &separatorParam1,
   &setPageParam,
   &helpPageParam,
#ifdef COMP_ROUT
   &embChanLineParam,
   &lrLabelParam,
   &dboardInAudioAltParam,
#endif

   // audio routing menu
   &audioGroupParam,
   &audioRoutSaveParam,
#ifdef COMP_ROUT
   &muxAes1Param,
   &muxAes2Param,
   &muxAes3Param,
   &muxAes4Param,
   &muxAes5Param,
   &muxAes6Param,
   &muxAes7Param,
   &muxAes8Param,
   &defaultRoutingParam,
#endif
   
   &helpAudioGroupsParam,
   &helpAudioSaveParam,
   &helpDashDisabledParam,
#ifdef COMP_ROUT
   &helpSdiAudioEmbedderParam,
   &helpSetDefaultAudioParam,
   &helpExternalAudioParam,
#endif

   // audio routing in daughter board menu
#ifndef M6205A
#ifdef COMP_ROUT
   &dboardIn1AltParam,
   &dboardIn2AltParam,
   &dboardIn3AltParam,
   &dboardIn4AltParam,
   &dboardCustomInputParam,
   
   &helpDtsInputAudioParam,
   &helpDtsSetDefaultAudioParam,
#endif
#endif

   // dolby menu
#ifdef DOLBY_DECODER
   &dolbySelectParam,
   &dialnormParam,
   &dolbySaveParam,

   &helpDolbyDialnormParam,
#endif
   
   //dts info menu
#ifndef M6205A
#ifndef DOLBY_DECODER
   &dtsModelNoParam,
   &dtsSerialNoParam,
   &dtsHardwareRevParam,
   &dtsFirmwareRevParam,
   &dtsAlgorithmRevParam,
#endif
#endif

   //upmix menu
#ifdef DTS_UPMIX
   &dtsUmLfeFuncParam,
   &dtsUmOutModeParam,
   &dtsUpmixSaveParam,
#ifndef COMP_ROUT
   &dtsSelectParam,
#endif

   &helpDtsSelectorParam,
   &helpOutputModeParam,
   &helpOutputMode2Param,
   &helpLfeModeParam,
   &helpDtsSaveParam,
#endif

   //Multimerge menu
#ifdef DTS_MULTIMERGE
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

   //NLC menu
#ifdef DTS_NLC
   &dtsNlcSaveParam,
   &dtsNlcPresetParam,
   &nlcTargetLevelParam,
   &nlcOutputModeParam,
   &targetLevel1770Param,

   &helpNlcOutputModeParam,
   &helpNlcTargetLevelParam,
   &helpNlcRecommendedLevelParam,
#endif
   
   //NLC User menu
#ifdef DTS_NLC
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

   &nlcUserCorrectionRatioAltParam,
   &nlcUserUpperThresholdAltParam,
   &nlcUserLowerThresholdAltParam,
   &nlcUserDeadBandAltParam,
   &nlcUserNoiseFloorAltParam,
   &nlcUserAttackRiseAltParam,
   &nlcUserReleaseFallAltParam,
   &nlcUserFrequencyShapingAltParam,
   &nlcUserCompressorThresholdAltParam,
   &nlcUserCompressorRatioAltParam,

   &nlcUserSaveParam,
   
   &helpNlcCorrRatioParam,
   &helpNlcUpperThreshParam,
   &helpNlcLowerThreshParam,
   &helpNlcDeadBandParam,
   &helpNlcNoiseFloorParam,
   &helpNlcAttackRiseParam,
   &helpNlcReleaseFallParam,
   &helpNlcCompThreshParam,
   &helpNlcCompRatioParam,
   &helpNlcPresetParam,
   &helpNlcPresetSaveParam,
   &helpNlcSaveParam,
#endif   

   //NLC Logging Params
#ifdef NLC_LOG
   &nlcLogLiveParam,
   &cardIdParam,
#endif      
};
#endif

#define numParams10 (sizeof(dbParams10) / sizeof(Param*))

#ifdef COMP_ROUT
//Default output routing - Default input routing
Param * const dbParams11[] =
{
   // Temporary Parameters
   &cardAlarmParam,
   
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
   &xAudioStatusParam,
#ifndef M6205A
#ifdef DOLBY_DECODER
   &dolbyStatusParam,
#else
   &dtsStatusParam, 
#endif   
#endif
   &wbsLogoParam, 

   //formating params
   &inputHeaderParam,
   &outputHeaderParam,
   &hiddenParam,
   &separatorParam1,
   &setPageParam,
   &helpPageParam,
#ifdef COMP_ROUT
   &embChanLineAltParam,
   &lrLabelParam,
   &dboardInAudioAltParam,
#endif

   // audio routing menu
   &audioGroupParam,
   &audioRoutSaveParam,
#ifdef COMP_ROUT
   &muxAes1AltParam,
   &muxAes2AltParam,
   &muxAes3AltParam,
   &muxAes4AltParam,
   &muxAes5AltParam,
   &muxAes6AltParam,
   &muxAes7AltParam,
   &muxAes8AltParam,
   &customRoutingParam,
#endif
   
   &helpAudioGroupsParam,
   &helpAudioSaveParam,
   &helpDashDisabledParam,
#ifdef COMP_ROUT
   &helpSdiAudioEmbedderParam,
   &helpSetDefaultAudioParam,
   &helpExternalAudioParam,
#endif

   // audio routing in daughter board menu
#ifndef M6205A
#ifdef COMP_ROUT
   &dboardIn1AltParam,
   &dboardIn2AltParam,
   &dboardIn3AltParam,
   &dboardIn4AltParam,
   &dboardCustomInputParam,
   
   &helpDtsInputAudioParam,
   &helpDtsSetDefaultAudioParam,
#endif
#endif

   // dolby menu
#ifdef DOLBY_DECODER
   &dolbySelectParam,
   &dialnormParam,
   &dolbySaveParam,

   &helpDolbyDialnormParam,
#endif
   
   //dts info menu
#ifndef M6205A
#ifndef DOLBY_DECODER
   &dtsModelNoParam,
   &dtsSerialNoParam,
   &dtsHardwareRevParam,
   &dtsFirmwareRevParam,
   &dtsAlgorithmRevParam,
#endif
#endif

   //upmix menu
#ifdef DTS_UPMIX
   &dtsUmLfeFuncParam,
   &dtsUmOutModeParam,
   &dtsUpmixSaveParam,
#ifndef COMP_ROUT
   &dtsSelectParam,
#endif

   &helpDtsSelectorParam,
   &helpOutputModeParam,
   &helpOutputMode2Param,
   &helpLfeModeParam,
   &helpDtsSaveParam,
#endif

   //Multimerge menu
#ifdef DTS_MULTIMERGE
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

   //NLC menu
#ifdef DTS_NLC
   &dtsNlcSaveParam,
   &dtsNlcPresetParam,
   &nlcTargetLevelParam,
   &nlcOutputModeParam,
   &targetLevel1770Param,

   &helpNlcOutputModeParam,
   &helpNlcTargetLevelParam,
   &helpNlcRecommendedLevelParam,
#endif
   
   //NLC User menu
#ifdef DTS_NLC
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

   &nlcUserCorrectionRatioAltParam,
   &nlcUserUpperThresholdAltParam,
   &nlcUserLowerThresholdAltParam,
   &nlcUserDeadBandAltParam,
   &nlcUserNoiseFloorAltParam,
   &nlcUserAttackRiseAltParam,
   &nlcUserReleaseFallAltParam,
   &nlcUserFrequencyShapingAltParam,
   &nlcUserCompressorThresholdAltParam,
   &nlcUserCompressorRatioAltParam,

   &nlcUserSaveParam,
   
   &helpNlcCorrRatioParam,
   &helpNlcUpperThreshParam,
   &helpNlcLowerThreshParam,
   &helpNlcDeadBandParam,
   &helpNlcNoiseFloorParam,
   &helpNlcAttackRiseParam,
   &helpNlcReleaseFallParam,
   &helpNlcCompThreshParam,
   &helpNlcCompRatioParam,
   &helpNlcPresetParam,
   &helpNlcPresetSaveParam,
   &helpNlcSaveParam,
#endif   

   //NLC Logging Params
#ifdef NLC_LOG
   &nlcLogLiveParam,
   &cardIdParam,
#endif      
};
#endif

#define numParams11 (sizeof(dbParams11) / sizeof(Param*))

/**
 *  External objects encoding long choice constraints
 */
#ifdef COMP_ROUT
ExternalObj * const dbObjects[] =
{
   &muxAes1ChoiceObj,
#ifndef M6205A
   &dboardIn1ChoiceObj,
#endif   
};

#define numObjects (sizeof(dbObjects) / sizeof(ExternalObj*))
#endif

/**
 *  initialize all the params on boot
 */
void initParams(void)
{
#ifdef COMP_ROUT
   initExtObjTable(dbObjects, numObjects);
   if ((getDboardRoutingState() == 0) && (getOutputRoutingState() == 0))
      initParamManager(dbParams00, numParams00);
   else if ((getDboardRoutingState() == 0) && (getOutputRoutingState() == 1))
      initParamManager(dbParams01, numParams01);
   else if ((getDboardRoutingState() == 1) && (getOutputRoutingState() == 0))
      initParamManager(dbParams10, numParams10);
   else if ((getDboardRoutingState() == 1) && (getOutputRoutingState() == 1))
      initParamManager(dbParams11, numParams11);
#endif
#ifndef COMP_ROUT
   initParamManager(dbParams00, numParams00);
#endif
   addParamListener(reportToCan);
}

/** 
 * set default/custom output routing
 */
#ifdef COMP_ROUT
void setDefaultRouting(int s)
{
   if (isDashboardControlEnabled())
   {
      if (s == 1)
	  {
	     if (getOutputRoutingState() == 0)
		 {
		    setOutputRoutingState(1);
			if (getDboardRoutingState() == 0)
			   swapParams(dbParams01, numParams01);
			else if (getDboardRoutingState() == 1)
			   swapParams(dbParams11, numParams11);
			
            updateMuxAudioRouting(1);

		 	reportParamValue(OID_MUX_AES_1);
		 	reportParamValue(OID_MUX_AES_2);
		 	reportParamValue(OID_MUX_AES_3);
		 	reportParamValue(OID_MUX_AES_4);
		 	reportParamValue(OID_MUX_AES_5);
		 	reportParamValue(OID_MUX_AES_6);
		 	reportParamValue(OID_MUX_AES_7);
		 	reportParamValue(OID_MUX_AES_8);
		 
		 	sendParamChangeTrap(OID_MUX_AES_1, 0x02);
		 	sendParamChangeTrap(OID_MUX_AES_2, 0x02);
		 	sendParamChangeTrap(OID_MUX_AES_3, 0x02);
		 	sendParamChangeTrap(OID_MUX_AES_4, 0x02);
		 	sendParamChangeTrap(OID_MUX_AES_5, 0x02);
		 	sendParamChangeTrap(OID_MUX_AES_6, 0x02);
		 	sendParamChangeTrap(OID_MUX_AES_7, 0x02);
		 	sendParamChangeTrap(OID_MUX_AES_8, 0x02);
		 	sendParamChangeTrap(OID_DEF_CUSTM_AUD_BUT, 0x02);
			sendParamChangeTrap(OID_TITLE_EMB_CHAN, 0x02);
	  	 }	
		 else 
		 {
		    setOutputRoutingState(0);
			if (getDboardRoutingState() == 0)
			   swapParams(dbParams00, numParams00);
			else if (getDboardRoutingState() == 1)
			   swapParams(dbParams10, numParams10);

            updateMuxAudioRouting(0);

		 	reportParamValue(OID_MUX_AES_1);
		 	reportParamValue(OID_MUX_AES_2);
		 	reportParamValue(OID_MUX_AES_3);
		 	reportParamValue(OID_MUX_AES_4);
		 	reportParamValue(OID_MUX_AES_5);
		 	reportParamValue(OID_MUX_AES_6);
		 	reportParamValue(OID_MUX_AES_7);
		 	reportParamValue(OID_MUX_AES_8);

		 	sendParamChangeTrap(OID_MUX_AES_2, 0x02);
		 	sendParamChangeTrap(OID_MUX_AES_3, 0x02);
		 	sendParamChangeTrap(OID_MUX_AES_4, 0x02);
		 	sendParamChangeTrap(OID_MUX_AES_5, 0x02);
		 	sendParamChangeTrap(OID_MUX_AES_6, 0x02);
		 	sendParamChangeTrap(OID_MUX_AES_7, 0x02);
		 	sendParamChangeTrap(OID_MUX_AES_8, 0x02);
		 	sendParamChangeTrap(OID_MUX_AES_1, 0x02);
		 	sendParamChangeTrap(OID_DEF_CUSTM_AUD_BUT, 0x02);
			sendParamChangeTrap(OID_TITLE_EMB_CHAN, 0x02);
		 } 
	     writeMuxAudio2FPGA();
      } 
   }
}   
#endif

/** set default input for daughter board */
#ifndef M6205A
#ifdef COMP_ROUT
void setDboardDefaultInput(int s)
{
   if (isDashboardControlEnabled())
   {
	  if (s == 1)
	  {
	     if (getDboardRoutingState() == 0)
		 {
		    setDboardRoutingState(1);
			if (getOutputRoutingState() == 0)
			   swapParams(dbParams10, numParams10);
			else if (getOutputRoutingState() == 1)
			   swapParams(dbParams11, numParams11);
			      
            updateDboardAudio(1);

		    reportParamValue(OID_DBOARD_IN_1);
		    reportParamValue(OID_DBOARD_IN_2);
		    reportParamValue(OID_DBOARD_IN_3);
		    reportParamValue(OID_DBOARD_IN_4);

		 	sendParamChangeTrap(OID_DBOARD_IN_1, 0x02);
		 	sendParamChangeTrap(OID_DBOARD_IN_2, 0x02);
		 	sendParamChangeTrap(OID_DBOARD_IN_3, 0x02);
		 	sendParamChangeTrap(OID_DBOARD_IN_4, 0x02);

		 	sendParamChangeTrap(OID_DEF_CUSTM_DB_BUT, 0x02);

			sendParamChangeTrap(OID_TITLE_IN_AUDIO, 0x02);
	     }
		 else
		 {
		    setDboardRoutingState(0);
			if (getOutputRoutingState() == 0)
			   swapParams(dbParams00, numParams00);
			else if (getOutputRoutingState() == 1)
			   swapParams(dbParams01, numParams01);
		 
            updateDboardAudio(0);

		    reportParamValue(OID_DBOARD_IN_1);
		    reportParamValue(OID_DBOARD_IN_2);
		    reportParamValue(OID_DBOARD_IN_3);
		    reportParamValue(OID_DBOARD_IN_4);

		 	sendParamChangeTrap(OID_DBOARD_IN_1, 0x02);
		 	sendParamChangeTrap(OID_DBOARD_IN_2, 0x02);
		 	sendParamChangeTrap(OID_DBOARD_IN_3, 0x02);
		 	sendParamChangeTrap(OID_DBOARD_IN_4, 0x02);

		 	sendParamChangeTrap(OID_DEF_CUSTM_DB_BUT, 0x02);
			
			sendParamChangeTrap(OID_TITLE_IN_AUDIO, 0x02);
		 }
		 writeDboardInputs2FPGA();
	  }	 
   }
}
#endif
#endif