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
 ******************************************************************************/

#include "dbmenus.h"
#include "dboids.h"
#include "settings.h"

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
   OID_SDI_STATUS,
   OID_SDI_FORMAT,
   OID_EAUDIO_STATUS,
   OID_DSP_AUDIO,
   OID_DOLBY_STATUS,
};

const ObjectID debugOids[] =
{
   // just here for debug
   OID_SDO_FORMAT,
   OID_RUN_STATUS,
   OID_HEADROOM,
   OID_STACK_MARGIN
};

ParamMenu statusMenu[] =
{
   CREATE_MENU("Card Info",   productOids),
   CREATE_MENU("Card Status", statusOids),
   CREATE_MENU("Internal",    debugOids),
};

/**
 *  Define the configuration menus
 */
 
// regular setup menu
static const ObjectID setupOids[] =
{
   OID_AUDIO_GROUPS,
   OID_DOLBY_AUDIO_SOURCE,
   OID_DIALNORM_SELECT,
   OID_SDO_3GLEVEL,
};

// parameters to select audio for each output
static const ObjectID routingOids[] =
{
   OID_SDO_AUDIO_HEADER,
   OID_SDO_AUDIO_SOURCE,
   
   OID_AES_AUDIO_HEADER,
   OID_AES_AUDIO_SOURCE,
};

// regular configuration menu
ParamMenu configMenu[] =
{
   CREATE_MENU("Card Settings",    setupOids),
   CREATE_MENU("Audio Routing",    routingOids),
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
