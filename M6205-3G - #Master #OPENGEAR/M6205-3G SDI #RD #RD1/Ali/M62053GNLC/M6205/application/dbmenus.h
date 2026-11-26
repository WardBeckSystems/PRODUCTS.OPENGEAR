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
 
#ifndef __DBMENUS_H
#define __DBMENUS_H

#include "common/types.h"

// used for selection of menu state
#define MENU_SELECT_NORMAL    0
#define MENU_SELECT_NO_ARRAY  1
#define MENU_SELECT_ADVANCED  2
#define MENU_SELECT_READONLY  3
#define MENU_SELECT_COUNT     4

/** initialize the menus for both remote and local access. */
void initMenus(void);

/** enable or disable display of additional menus. */
void setExtraEnabled(boolean setting);

/** query whether debug menus are enabled. */
boolean isExtraEnabled(void);

/** get the menu selection option. */
int getMenuSelect(void);

/** set the menu selection option. */
void setMenuSelect(int value);

#endif
