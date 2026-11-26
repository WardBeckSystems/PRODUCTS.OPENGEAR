// Filename: ztcmenus.c
// Project: OGP-SDK-AVR openGear AVR Software Development Kit for the ZTC-8399
//                                                                          
// Copyright (c) 2009 Ross Video Limited. www.rossvideo.com                 
//                                                                          
// This file is distributed under the terms of the License Agreement made   
// between Ross Video Limited and you, as licensee, (the "License"). Use of 
// this file by you constitutes your agreement to be bound by the License.  
// If you do not intend to be bound by the License, then you must immediately
// cease to use this file and delete all copies of it from your system and/or
// equipment. In the event of any conflict or inconsistency between the      
// License and the statements made herein, the provisions of the License shall
// govern.                                                                  
//                                                                          
// This file is owned and controlled by and the property of Ross Video Ltd. 
// and may be reproduced by you solely for design, simulation, implementation
// and creation of design files limited to openGear devices or technologies. 
// Any unauthorized use, including use with non-openGear devices or          
// technologies is expressly prohibited and immediately terminates your     
// license. You are prohibited from reverse engineering this file and from  
// modifying it in any way without the express prior written consent of     
// Ross Video Ltd, which may be withheld for any reason. Any reproduction by
// you of this file must acknowledge in writing that it is the property of  
// Ross Video Ltd and used under license.                                   
//                                                                          
// This file is provided without any express or implied warranties, including,
// but not limited to, the implied warranties of merchantability and fitness
// for a particular purpose. It is not intended for use in life support     
// appliances, devices, or systems. Use in such applications is expressly   
// prohibited.                                                              
//                                                                          
// Ross Video Inc. makes no guarantee or representations regarding the use  
// of, or the results of the use of, the software and documentation in terms 
// of correctness, accuracy, reliability, currency, or otherwise; and you   
// rely on the software, documentation and results solely at your own risk. 
//                                                                          
// "openGear" is a trade-mark of Ross Video Limited.  All rights reserved. 
//                                                                          
// $Revision: 1.1 $ $Date: 2009/05/08 16:00:42 $                            
//                                                                          
// Description:
//      Definition of device-specific menu structures.


#include <stdio.h>
#include <string.h>

#include "ztcmenus.h"
#include "ztcalarm.h"

#include "framework/osdmenu.h"
#include "framework/menucomm.h"
#include "common/ogp.h"
#include "ztcoids.h"

// menu selection and visibility
static uint8 menuSelect  = MENU_SELECT_NORMAL;
static uint8 extraState  = OGP_MENU_HIDDEN;
static uint8 choiceState = OGP_MENU_NORMAL;
static uint8 arrayState  = OGP_MENU_NORMAL;

// menu selection and visibility accessors
int getMenuSelect(void)           { return menuSelect; }
static uint8 getExtraState(void)  { return extraState; }
static uint8 getChoiceState(void) { return choiceState; }
static uint8 getArrayState(void)  { return arrayState; }

boolean isExtraEnabled(void)      { return extraState == OGP_MENU_NORMAL; }

/**
 *  Define the status menus
 */
const ObjectID productOids[] =
{
   OID_CARDNAME,
   OID_SEPARATOR_LINE,
   OID_PRODUCT_NAME,
   OID_SUPPLIER,
   OID_BOARD_REV,
   OID_SERIAL_NUM,
   OID_SOFTWARE_REV
};

const ObjectID hardwareOids[] =
{
   OID_HWALARM,
   OID_SIGALARM,
   OID_VOLTAGE,
   OID_CURRENT,
   OID_REAR_MODULE,
   OID_FAN_DOOR,   
   OID_HEADROOM,
   OID_STACK_MARGIN,
   OID_BOOTCOUNT,
   OID_INT_VSLIDER,
   OID_EEBANK
};

const ObjectID testOids[] =
{
   OID_POWER_WATTS,
   OID_LOAD_CURRENT,
   OID_LOGIC_CURRENT,
   OID_TEMP_1,
   OID_TEMP_2,
   OID_TEMP_3,
   OID_TEMP_4,
   OID_REF1_STATUS,
   OID_REF2_STATUS,
   OID_PSB_TEST
};

ParamMenu statusMenu[] =
{
   CREATE_MENU("Product",  productOids),
   CREATE_MENU("Hardware", hardwareOids),
   CREATE_MENU("Test",     testOids)
};

/**
 *  Define the configuration menus
 */
// regular setup menu
static const ObjectID setupOids[] =
{
   OID_CARDNAME,
   OID_EDIT_PERMISSION,
   OID_BOOTCOUNT,
   OID_SEPARATOR_LINE,
   OID_EXTRA_ENABLE,
   OID_MENU_SELECT,
   OID_PARAM_SELECT,
   OID_SEPARATOR_LINE,
   OID_DATASAFE_SW_VER,
   OID_DATASAFE_SET_DELAY,
};

// advanced setup menu
static const ObjectID setupAdvOids[] =
{
   OID_CARDNAME,
   OID_EDIT_PERMISSION,
   OID_BOOTCOUNT,
   OID_SEPARATOR_LINE,
   OID_EXTRA_ENABLE,
   OID_MENU_SELECT,
   OID_PARAM_SELECT,
   OID_SEPARATOR5,
   OID_CHOICE_CHECK,
   OID_DISPLAY_CHECK,
   OID_CHOICE_TOGGLE,
   OID_DISPLAY_TOGGLE,
   OID_SEPARATOR_LINE,
   OID_DATASAFE_SW_VER,
   OID_DATASAFE_SET_DELAY,
};

/**
 *  Define the configuration menus
 */
static const ObjectID alarmOids[] =
{
   OID_FRAC,
   OID_FRAC_RESET,
   OID_HWTEST1,
   OID_HWENABLE,
   OID_SIGTEST1,
   OID_SIGENABLE,
   OID_SEPARATOR_LINE,
   OID_DEBUG_HIDE,
};

/**
 *  Test menu for string types
 */
static const ObjectID stringOids[] =
{
   OID_SEPARATOR6,
   OID_SEPARATOR1,
   OID_PRODUCT_VIEW,
   OID_SUPPLIER_VIEW,
   OID_CARDNAME,
   OID_SEPARATOR_LINE,
   OID_EXTRA_ENABLE,
   OID_CARDNAME,
   OID_INT_PROGRESS,
   OID_FLOAT_HSLIDER,
   OID_SEPARATOR3,
   OID_BOOTCOUNT,
   OID_CARDNAME,
   OID_SEPARATOR_LINE,
   OID_DISPLAY_CHECK,
   OID_DISPLAY_TOGGLE,
   OID_ICON_DISPLAY,
   OID_ICON_SOURCE,
   OID_RICH_LABEL,
};

/**
 *  Test menu for choice types
 */
static const ObjectID choiceOids[] =
{
   OID_SEPARATOR4,
   OID_CHOICE_COMBO,
   OID_OUT_SELECT,
   OID_CHOICE_RADIOH,
   OID_CHOICE_RADIOV,
   OID_FILE_DOWNLOAD,   
   OID_SEPARATOR5,
   OID_CHOICE_CHECK,
   OID_DISPLAY_CHECK,
   OID_CHOICE_TOGGLE,
   OID_DISPLAY_TOGGLE,
};

/**
 *  Test menu for string types
 */
static const ObjectID numericOids[] =
{
   OID_FLOAT_HEADER,
   OID_FLOAT_TEXTBOX,
   OID_FLOAT_HSLIDER,
   OID_FRAC,
   OID_FLOAT_VSLIDER,
   OID_FLOAT_PROGRESS,

   OID_FLOAT_SPINNER,

   OID_INT_HEADER,
   OID_INT_TEXTBOX,
   OID_INT_HSLIDER,
   OID_INT_VSLIDER,
   OID_INT_PROGRESS,
   OID_INT_SPINNER,

   OID_SPECIAL_HEADER,
   OID_INT_ADDRESS,
   OID_INT_ADDRESS_ARRAY
};

/**
 *  Test menu for horizontal array layouts
 */
static const ObjectID arrayOids[] =
{
   // horizontal layout on sub-tab
   OID_TAB_HORZ,
   OID_ARRAY_HORZ,
   OID_ARRAY_CHAN_STR_HOR,    
   OID_ARRAY_SOURCE,
   OID_ARRAY_DELAY,
   OID_ARRAY_GAIN,
   OID_ARRAY_INVERT,
   OID_ARRAY_DEST,
   OID_TRANS_SELECT,
   OID_TRANS_VIEW,
   OID_BOOTCOUNT,
   // vertical layout on sub-tab
   OID_TAB_VERT,
   OID_ARRAY_VERT,
   OID_ARRAY_VERT_UPDATE,   
   OID_ARRAY_SOURCE,
   OID_ARRAY_CHAN_STR_VER,
   OID_ARRAY_CHAN_STR_VER_HIDDEN,
   OID_ARRAY_DELAY,
   OID_ARRAY_GAIN,
   OID_ARRAY_INVERT,
   OID_ARRAY_DEST,
   OID_BOOTCOUNT,
   OID_TAB_VERT_UDDATE,   
   // matrix layout on sub-tab
   OID_TAB_RADIO,
   OID_RADIO_HEADER,
   OID_ARRAY_RADSRC,

   // extra pics
   OID_ARRAY_TAB_H,
   OID_ARRAY_LAB_H,
   OID_ARRAY_ONE,
   OID_ARRAY_TWO,
   OID_ARRAY_THREE,
   OID_ARRAY_TAB_V,
   OID_ARRAY_LAB_V,
   OID_ARRAY_ONE,
   OID_ARRAY_TWO,
   OID_ARRAY_THREE,
};

/**
 *  Test menu for progress bar
 */
static const ObjectID progressOids[] =
{
   OID_INT_PROGRESS,
   OID_FLOAT_PROGRESS,
   OID_RICH_LABEL,
   OID_BOOTCOUNT,
};

// rich text entry
static const ObjectID richTextOids[] =
{
   OID_RICH_SOURCE,
   OID_TEXT_AREA_SOURCE
};

// this defines the index of the menus in the following arrays
#define MENU_CONFIG    1
#define MENU_SETUP     0
#define MENU_STRING    1
#define MENU_CHOICE    2
#define MENU_NUMERIC   3
#define MENU_ARRAYS    4
#define MENU_EXTRA     5
#define MENU_PROGRESS  6
#define MENU_TEXT      7
#define MENU_BILLY	   8

ParamMenu configMenu[] =
{
   CREATE_MENU("Setup",    setupOids),
   CREATE_MENU("String",   stringOids),
   CREATE_HIDABLE_MENU("Choice",  choiceOids,  &getChoiceState),
   CREATE_HIDABLE_MENU("Numeric", numericOids, &getChoiceState),
   CREATE_HIDABLE_MENU("Arrays",  arrayOids,   &getArrayState),
   CREATE_HIDABLE_MENU("Extra",   alarmOids,   &getExtraState),
   CREATE_MENU("Progress",   progressOids),
   CREATE_MENU("Text",       richTextOids),
};

ParamMenu configMenuAdv[] =
{
   CREATE_MENU("Advanced", setupAdvOids),
   CREATE_MENU("String",   stringOids),
   CREATE_HIDABLE_MENU("Choice",  choiceOids,  &getChoiceState),
   CREATE_HIDABLE_MENU("Numeric", numericOids, &getChoiceState),
   CREATE_HIDABLE_MENU("Arrays",  arrayOids,   &getArrayState),
   CREATE_HIDABLE_MENU("Extra",   alarmOids,   &getExtraState),
   CREATE_MENU("Progress",   progressOids),
   CREATE_MENU("Text",       richTextOids),
};

/**
 *  Define the menu groups
 */
static MenuGroup basicMenu[] =
{
   CREATE_MENU_GROUP("Status", statusMenu),
   CREATE_MENU_GROUP("Config", configMenu)
};

/**
 *  Define the advanced menu groups
 */
static MenuGroup advancedMenu[] =
{
   CREATE_MENU_GROUP("Status", statusMenu),
   CREATE_MENU_GROUP("Config", configMenuAdv)
};

#define MENUSIZE(menu) (sizeof(menu) / sizeof(MenuGroup))
#define INITMENU(menu) initMenuComm(menu, MENUSIZE(menu))

/**
 *  set the debug flag and reinit the menus if required
 */
void setExtraEnabled(boolean setting)
{
   uint8 state = (setting ? OGP_MENU_NORMAL : OGP_MENU_HIDDEN);
   if (extraState != state)
   {
      extraState = state;
      sendMenuChangeTrap(MENU_CONFIG, MENU_EXTRA, extraState);
      cprintf("changed extraState to %d\n", extraState);
   }
}

/**
 *  set which menu option is selected,
 *  and fire any necessary traps to inform DashBoard
 */
void setMenuSelect(int value)
{
   uint8 setting = (uint8) value;

   // if it is different from the initial value, make the changes
   if (setting < MENU_SELECT_COUNT && menuSelect != setting)
   {
      // revert everything from old setting to normal state
      if (menuSelect == MENU_SELECT_NO_ARRAY)
      {
         arrayState = OGP_MENU_NORMAL;
         sendMenuChangeTrap(MENU_CONFIG, MENU_ARRAYS, arrayState);
         cprintf("changed arrayState to %d\n", arrayState);
      }
      else if (menuSelect == MENU_SELECT_ADVANCED)
      {
         INITMENU(basicMenu);
         sendMenuChangeTrap(MENU_CONFIG, MENU_SETUP, OGP_MENU_DESC_CHANGED);
         cprintf("installed basic menu, trap %d %d %d\n", MENU_CONFIG, MENU_SETUP, OGP_MENU_DESC_CHANGED);
      }
      else if (menuSelect == MENU_SELECT_READONLY)
      {
         choiceState = OGP_MENU_NORMAL;
         sendMenuChangeTrap(MENU_CONFIG, MENU_CHOICE, choiceState);
         sendMenuChangeTrap(MENU_CONFIG, MENU_NUMERIC, choiceState);
         cprintf("changed choiceState to %d\n", choiceState);
      }

      menuSelect = setting;

      // fire out traps for the new settings
      if (menuSelect == MENU_SELECT_NO_ARRAY)
      {
         arrayState = OGP_MENU_HIDDEN;
         sendMenuChangeTrap(MENU_CONFIG, MENU_ARRAYS, arrayState);
         cprintf("changed arrayState to %d\n", arrayState);
      }
      else if (menuSelect == MENU_SELECT_ADVANCED)
      {
         INITMENU(advancedMenu);
         sendMenuChangeTrap(MENU_CONFIG, MENU_SETUP, OGP_MENU_DESC_CHANGED);
         cprintf("installed advanced menu, trap %d %d %d\n", MENU_CONFIG, MENU_SETUP, OGP_MENU_DESC_CHANGED);
      }
      else if (menuSelect == MENU_SELECT_READONLY)
      {
         choiceState = OGP_MENU_READONLY;
         sendMenuChangeTrap(MENU_CONFIG, MENU_CHOICE, choiceState);
         sendMenuChangeTrap(MENU_CONFIG, MENU_NUMERIC, choiceState);
         cprintf("changed choiceState to %d\n", choiceState);
      }
   }
}

/**
 *  initialize the menus for both remote and local access
 */
void initMenus(void)
{
   INITMENU(basicMenu);
}
