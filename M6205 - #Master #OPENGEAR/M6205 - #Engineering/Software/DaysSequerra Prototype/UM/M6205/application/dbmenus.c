/*******************************************************************************
 * FILENAME:
 *    dbmenus.c
 *
 * PROJECT:
 *    M6205
 *
 * FILE DESCRIPTION:
 *    Dashboard menu definition for the M6205CE.
 *
 * REVISION HISTORY:
 *    Glenn Greig (26 August 2010)
 *      Created based on the OGP-SDK-AVR openGear AVR Software Development Kit,
 *      as licensed by Ross Video Limited.
 *	  Ali Sharifan (23 December 2010)
 *	    modified menus for dolby
 ******************************************************************************/

#include "dbmenus.h"
#include "dboids.h"
#include "settings.h"
#include "boardtype.h"

#include "framework/osdmenu.h"
#include "framework/menucomm.h"
#include "common/ogp.h"

/**
 *  Define the status menus
 */
const ObjectID productOids[] =
{
   OID_PRODUCT_NAME,
   OID_FULLCARDNAME,
   OID_SUPPLIER,
   OID_SOFTWARE_REV,
   OID_WEBITE_URL
};

const ObjectID statusOids[] =
{
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_SDI_STATUS,
   OID_SDI_FORMAT,
   OID_EAUDIO_STATUS,
   OID_DTS_STATUS,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_WBS_LOGO,
};

const ObjectID dtsInfoOids[] =
{
   OID_DTS_MODEL_NO,
   OID_DTS_SERIAL_NO,
   OID_DTS_HARDWARE_REV,
   OID_DTS_FIRMWARE_REV,
   OID_DTS_ALGORITHM_REV,
};

ParamMenu statusMenu[] =
{
   CREATE_MENU("Card Info",   productOids),
   CREATE_MENU("Card Status", statusOids),
   CREATE_MENU("DTS Info", dtsInfoOids),
};

/**
 *  Define the configuration menus
 */
 
// regular setup menu
static const ObjectID audioRoutingOids[] =
{
   OID_SETTINGS_PAGE,
#ifdef AUDIO_SWAP
   OID_INPUT_HEADER,
   OID_C_LFE_SWAP,
#endif
#ifndef AUDIO_SWAP
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
#endif
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_SEPARATOR_LINE,
   OID_OUTPUT_HEADER,
   OID_AUDIO_GROUPS,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_SEPARATOR_LINE,
   OID_AUDIO_ROUT_SAVE,
   OID_HELP_PAGE,
   OID_HELP_AUDIO_GROUPS,
   OID_HELP_AUDIO_SAVE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
};

static const ObjectID audioRouting2Oids[] =
{
   OID_SETTINGS_PAGE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_SEPARATOR_LINE,
   OID_OUTPUT_HEADER,
   OID_AUDIO_GROUPS,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_SEPARATOR_LINE,
   OID_HELP_PAGE,
   OID_HELP_DASH_DISABLED,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
};

//dts upmix settings
#ifdef DTS_UPMIX
static const ObjectID dtsUpmixSettingsOids[] =
{
   OID_SETTINGS_PAGE,
   OID_INPUT_HEADER,
   OID_DTS_UM_AUDIO_SOURCE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_SEPARATOR_LINE,
   OID_OUTPUT_HEADER,
   OID_DTS_UM_OUT_MODE,
   OID_DTS_UM_LFE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_SEPARATOR_LINE,
   OID_DTS_UM_SAVE_SET,
   OID_HELP_PAGE,
   OID_HELP_DTS_SELECTOR,
   OID_HELP_OUTPUT_MODE,
   OID_HELP_OUTPUT_MODE_2,
   OID_HELP_LFE_MODE,
   OID_HELP_DTS_SAVE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
};
#endif

//dts upmix settings (dashboard Disabled)
#ifdef DTS_UPMIX
static const ObjectID dtsUpmixSettings2Oids[] =
{
   OID_SETTINGS_PAGE,
   OID_INPUT_HEADER,
   OID_DTS_UM_AUDIO_SOURCE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_SEPARATOR_LINE,
   OID_OUTPUT_HEADER,
   OID_DTS_UM_OUT_MODE,
   OID_DTS_UM_LFE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_SEPARATOR_LINE,
   OID_HELP_PAGE,
   OID_HELP_DASH_DISABLED,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
};
#endif

//dts multimerge settings - dashboard enabled
#ifdef DTS_MULTIMERGE
static const ObjectID dtsMmSettingsOids[] =
{
   OID_SETTINGS_PAGE,
   OID_INPUT_HEADER,
   OID_DTS_MM_IN_SOURCE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_SEPARATOR_LINE,
   OID_OUTPUT_HEADER,
   OID_DTS_MM_OUT_MODE,
   OID_DTS_MM_UM_LFE_CUT,
   OID_DTS_MM_DM_LFE_CUT,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_SEPARATOR_LINE,
   OID_DTS_MM_SAVE_SET,
   OID_HELP_PAGE,
   OID_HELP_MM_IN_SOURCE,
   OID_HELP_MM_OUTPUT_MODE,
   OID_HELP_MM_UM_LFE_CUT,
   OID_HELP_MM_DM_LFE_CUT,
   OID_HELP_DTS_MM_SAVE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
};
#endif

//dts multimerge settings - dashboard disabled
#ifdef DTS_MULTIMERGE
static const ObjectID dtsMmSettings2Oids[] =
{
   OID_SETTINGS_PAGE,
   OID_INPUT_HEADER,
   OID_DTS_MM_IN_SOURCE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_SEPARATOR_LINE,
   OID_OUTPUT_HEADER,
   OID_DTS_MM_OUT_MODE,
   OID_DTS_MM_UM_LFE_CUT,
   OID_DTS_MM_DM_LFE_CUT,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_SEPARATOR_LINE,
   OID_HIDDEN_LINE,
   OID_HELP_PAGE,
   OID_HELP_DASH_DISABLED,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
   OID_HIDDEN_LINE,
};
#endif

// regular configuration menu
ParamMenu configMenu[] =
{
   CREATE_HIDABLE_MENU("Audio Routing",    audioRoutingOids, getAudioRoutingMenuState),
   CREATE_HIDABLE_MENU("Audio Routing",    audioRouting2Oids, getAudioRoutingMenu2State),
#ifdef DTS_UPMIX
   CREATE_HIDABLE_MENU("DTS UpMix", dtsUpmixSettingsOids, getDtsUpmixMenuState),
   CREATE_HIDABLE_MENU("DTS UpMix", dtsUpmixSettings2Oids, getDtsUpmixMenu2State),
#endif   
#ifdef DTS_MULTIMERGE
   CREATE_HIDABLE_MENU("DTS Multi-Merge", dtsMmSettingsOids, getDtsMmMenuState),
   CREATE_HIDABLE_MENU("DTS Multi-Merge", dtsMmSettings2Oids, getDtsMmMenu2State),
#endif
};

/**
 *  Define the menu groups for the normal case
 */
static MenuGroup cardMenu[] =
{
   CREATE_MENU_GROUP("Status", statusMenu), 
   CREATE_MENU_GROUP("Config", configMenu)
};

#define MENUSIZE(menu) (sizeof(menu) / sizeof(MenuGroup))
#define INITMENU(menu) initMenuComm(menu, MENUSIZE(menu))

/**
 *  initialize the menus for both remote and local access
 */
void initMenus(void)
{
   INITMENU(cardMenu);
}

