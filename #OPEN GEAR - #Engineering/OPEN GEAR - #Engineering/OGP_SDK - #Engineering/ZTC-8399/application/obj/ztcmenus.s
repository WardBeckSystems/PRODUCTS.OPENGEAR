	.module ztcmenus.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztcmenus.c
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztcmenus.c
_menuSelect:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztcmenus.c
	.dbsym s menuSelect _menuSelect c
_extraState:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztcmenus.c
	.dbsym s extraState _extraState c
_choiceState:
	.blkb 1
	.area idata
	.byte 2
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztcmenus.c
	.dbsym s choiceState _choiceState c
_arrayState:
	.blkb 1
	.area idata
	.byte 2
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztcmenus.c
	.dbsym s arrayState _arrayState c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztcmenus.c
	.dbfunc e getMenuSelect _getMenuSelect fI
	.even
_getMenuSelect::
	.dbline -1
	.dbline 63
; // Filename: ztcmenus.c
; // Project: OGP-SDK-AVR openGear AVR Software Development Kit for the ZTC-8399
; //                                                                          
; // Copyright (c) 2009 Ross Video Limited. www.rossvideo.com                 
; //                                                                          
; // This file is distributed under the terms of the License Agreement made   
; // between Ross Video Limited and you, as licensee, (the "License"). Use of 
; // this file by you constitutes your agreement to be bound by the License.  
; // If you do not intend to be bound by the License, then you must immediately
; // cease to use this file and delete all copies of it from your system and/or
; // equipment. In the event of any conflict or inconsistency between the      
; // License and the statements made herein, the provisions of the License shall
; // govern.                                                                  
; //                                                                          
; // This file is owned and controlled by and the property of Ross Video Ltd. 
; // and may be reproduced by you solely for design, simulation, implementation
; // and creation of design files limited to openGear devices or technologies. 
; // Any unauthorized use, including use with non-openGear devices or          
; // technologies is expressly prohibited and immediately terminates your     
; // license. You are prohibited from reverse engineering this file and from  
; // modifying it in any way without the express prior written consent of     
; // Ross Video Ltd, which may be withheld for any reason. Any reproduction by
; // you of this file must acknowledge in writing that it is the property of  
; // Ross Video Ltd and used under license.                                   
; //                                                                          
; // This file is provided without any express or implied warranties, including,
; // but not limited to, the implied warranties of merchantability and fitness
; // for a particular purpose. It is not intended for use in life support     
; // appliances, devices, or systems. Use in such applications is expressly   
; // prohibited.                                                              
; //                                                                          
; // Ross Video Inc. makes no guarantee or representations regarding the use  
; // of, or the results of the use of, the software and documentation in terms 
; // of correctness, accuracy, reliability, currency, or otherwise; and you   
; // rely on the software, documentation and results solely at your own risk. 
; //                                                                          
; // "openGear" is a trade-mark of Ross Video Limited.  All rights reserved. 
; //                                                                          
; // $Revision: 1.1 $ $Date: 2009/05/08 16:00:42 $                            
; //                                                                          
; // Description:
; //      Definition of device-specific menu structures.
; 
; 
; #include <stdio.h>
; #include <string.h>
; 
; #include "ztcmenus.h"
; #include "ztcalarm.h"
; 
; #include "framework/osdmenu.h"
; #include "framework/menucomm.h"
; #include "common/ogp.h"
; #include "ztcoids.h"
; 
; // menu selection and visibility
; static uint8 menuSelect  = MENU_SELECT_NORMAL;
; static uint8 extraState  = OGP_MENU_HIDDEN;
; static uint8 choiceState = OGP_MENU_NORMAL;
; static uint8 arrayState  = OGP_MENU_NORMAL;
; 
; // menu selection and visibility accessors
; int getMenuSelect(void)           { return menuSelect; }
	.dbline 63
	lds R16,_menuSelect
	clr R17
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc s getExtraState _getExtraState fc
	.even
_getExtraState:
	.dbline -1
	.dbline 64
; static uint8 getExtraState(void)  { return extraState; }
	.dbline 64
	lds R16,_extraState
	.dbline -2
L2:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc s getChoiceState _getChoiceState fc
	.even
_getChoiceState:
	.dbline -1
	.dbline 65
; static uint8 getChoiceState(void) { return choiceState; }
	.dbline 65
	lds R16,_choiceState
	.dbline -2
L3:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc s getArrayState _getArrayState fc
	.even
_getArrayState:
	.dbline -1
	.dbline 66
; static uint8 getArrayState(void)  { return arrayState; }
	.dbline 66
	lds R16,_arrayState
	.dbline -2
L4:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e isExtraEnabled _isExtraEnabled fc
	.even
_isExtraEnabled::
	.dbline -1
	.dbline 68
; 
; boolean isExtraEnabled(void)      { return extraState == OGP_MENU_NORMAL; }
	.dbline 68
	lds R24,_extraState
	cpi R24,2
	brne L6
X0:
	ldi R16,1
	ldi R17,0
	xjmp L7
L6:
	clr R16
	clr R17
L7:
	.dbline -2
L5:
	.dbline 0 ; func end
	ret
	.dbend
	.area lit(rom, con, rel)
_productOids::
	.word 1287
	.word 1292
	.word 261
	.word 258
	.word 264
	.word 262
	.word 267
	.dbsym e productOids _productOids A[14:7]ki
_hardwareOids::
	.word 514
	.word 515
	.word 516
	.word 517
	.word 519
	.word 1358
	.word 521
	.word 522
	.word 524
	.word 1337
	.word 523
	.dbsym e hardwareOids _hardwareOids A[22:11]ki
_testOids::
	.word 769
	.word 770
	.word 771
	.word 772
	.word 773
	.word 774
	.word 775
	.word 776
	.word 777
	.word 1366
	.dbsym e testOids _testOids A[20:10]ki
_statusMenu::
	.word L8
	.word 0
	.word _productOids
	.byte 7
	.word L9
	.word 0
	.word _hardwareOids
	.byte 11
	.word L10
	.word 0
	.word _testOids
	.byte 10
	.dbstruct 0 7 sParamMenu
	.dbfield 0 name pkc
	.dbfield 2 getState pfc
	.dbfield 4 items pki
	.dbfield 6 numItems kc
	.dbend
	.dbsym e statusMenu _statusMenu A[21:3]kS[sParamMenu]
_setupOids:
	.word 1287
	.word 1537
	.word 524
	.word 1292
	.word 1321
	.word 1342
	.word 1343
	.word 1292
	.word 65285
	.word 65286
	.dbsym s setupOids _setupOids A[20:10]ki
_setupAdvOids:
	.word 1287
	.word 1537
	.word 524
	.word 1292
	.word 1321
	.word 1342
	.word 1343
	.word 1295
	.word 1315
	.word 1317
	.word 1316
	.word 1318
	.word 1292
	.word 65285
	.word 65286
	.dbsym s setupAdvOids _setupAdvOids A[30:15]ki
_alarmOids:
	.word 1286
	.word 1325
	.word 1793
	.word 1794
	.word 1795
	.word 1796
	.word 1292
	.word 1323
	.dbsym s alarmOids _alarmOids A[16:8]ki
_stringOids:
	.word 1324
	.word 1291
	.word 1326
	.word 1327
	.word 1287
	.word 1292
	.word 1321
	.word 1287
	.word 1351
	.word 1332
	.word 1293
	.word 524
	.word 1287
	.word 1292
	.word 1317
	.word 1318
	.word 1353
	.word 1355
	.word 1354
	.dbsym s stringOids _stringOids A[38:19]ki
_choiceOids:
	.word 1294
	.word 1312
	.word 1303
	.word 1313
	.word 1314
	.word 1365
	.word 1295
	.word 1315
	.word 1317
	.word 1316
	.word 1318
	.dbsym s choiceOids _choiceOids A[22:11]ki
_numericOids:
	.word 1328
	.word 1331
	.word 1332
	.word 1286
	.word 1333
	.word 1352
	.word 1334
	.word 1329
	.word 1335
	.word 1336
	.word 1337
	.word 1351
	.word 1338
	.word 1330
	.word 1339
	.word 1364
	.dbsym s numericOids _numericOids A[32:16]ki
_arrayOids:
	.word 1289
	.word 1296
	.word 1357
	.word 1298
	.word 1299
	.word 1300
	.word 1301
	.word 1302
	.word 1340
	.word 1341
	.word 524
	.word 1290
	.word 1297
	.word 1361
	.word 1298
	.word 1359
	.word 1360
	.word 1299
	.word 1300
	.word 1301
	.word 1302
	.word 524
	.word 1362
	.word 1319
	.word 1305
	.word 1320
	.word 1344
	.word 1346
	.word 1348
	.word 1349
	.word 1350
	.word 1345
	.word 1347
	.word 1348
	.word 1349
	.word 1350
	.dbsym s arrayOids _arrayOids A[72:36]ki
_progressOids:
	.word 1351
	.word 1352
	.word 1354
	.word 524
	.dbsym s progressOids _progressOids A[8:4]ki
_richTextOids:
	.word 1356
	.word 1363
	.dbsym s richTextOids _richTextOids A[4:2]ki
_configMenu::
	.word L11
	.word 0
	.word _setupOids
	.byte 10
	.word L12
	.word 0
	.word _stringOids
	.byte 19
	.word L13
	.word PL_getChoiceState
	.word _choiceOids
	.byte 11
	.word L14
	.word PL_getChoiceState
	.word _numericOids
	.byte 16
	.word L15
	.word PL_getArrayState
	.word _arrayOids
	.byte 36
	.word L16
	.word PL_getExtraState
	.word _alarmOids
	.byte 8
	.word L17
	.word 0
	.word _progressOids
	.byte 4
	.word L18
	.word 0
	.word _richTextOids
	.byte 2
	.dbsym e configMenu _configMenu A[56:8]kS[sParamMenu]
_configMenuAdv::
	.word L19
	.word 0
	.word _setupAdvOids
	.byte 15
	.word L12
	.word 0
	.word _stringOids
	.byte 19
	.word L13
	.word PL_getChoiceState
	.word _choiceOids
	.byte 11
	.word L14
	.word PL_getChoiceState
	.word _numericOids
	.byte 16
	.word L15
	.word PL_getArrayState
	.word _arrayOids
	.byte 36
	.word L16
	.word PL_getExtraState
	.word _alarmOids
	.byte 8
	.word L17
	.word 0
	.word _progressOids
	.byte 4
	.word L18
	.word 0
	.word _richTextOids
	.byte 2
	.dbsym e configMenuAdv _configMenuAdv A[56:8]kS[sParamMenu]
_basicMenu:
	.word L20
	.word _statusMenu
	.byte 3
	.word L21
	.word _configMenu
	.byte 8
	.dbstruct 0 5 sMenuGroup
	.dbfield 0 name pkc
	.dbfield 2 menu pkS[sParamMenu]
	.dbfield 4 numMenus kc
	.dbend
	.dbsym s basicMenu _basicMenu A[10:2]kS[sMenuGroup]
_advancedMenu:
	.word L20
	.word _statusMenu
	.byte 3
	.word L21
	.word _configMenuAdv
	.byte 8
	.dbsym s advancedMenu _advancedMenu A[10:2]kS[sMenuGroup]
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztcmenus.c
	.dbfunc e setExtraEnabled _setExtraEnabled fV
;          state -> R10
;        setting -> R10
	.even
_setExtraEnabled::
	xcall push_xgset300C
	mov R10,R16
	sbiw R28,1
	.dbline -1
	.dbline 370
; 
; /**
;  *  Define the status menus
;  */
; const ObjectID productOids[] =
; {
;    OID_CARDNAME,
;    OID_SEPARATOR_LINE,
;    OID_PRODUCT_NAME,
;    OID_SUPPLIER,
;    OID_BOARD_REV,
;    OID_SERIAL_NUM,
;    OID_SOFTWARE_REV
; };
; 
; const ObjectID hardwareOids[] =
; {
;    OID_HWALARM,
;    OID_SIGALARM,
;    OID_VOLTAGE,
;    OID_CURRENT,
;    OID_REAR_MODULE,
;    OID_FAN_DOOR,   
;    OID_HEADROOM,
;    OID_STACK_MARGIN,
;    OID_BOOTCOUNT,
;    OID_INT_VSLIDER,
;    OID_EEBANK
; };
; 
; const ObjectID testOids[] =
; {
;    OID_POWER_WATTS,
;    OID_LOAD_CURRENT,
;    OID_LOGIC_CURRENT,
;    OID_TEMP_1,
;    OID_TEMP_2,
;    OID_TEMP_3,
;    OID_TEMP_4,
;    OID_REF1_STATUS,
;    OID_REF2_STATUS,
;    OID_PSB_TEST
; };
; 
; ParamMenu statusMenu[] =
; {
;    CREATE_MENU("Product",  productOids),
;    CREATE_MENU("Hardware", hardwareOids),
;    CREATE_MENU("Test",     testOids)
; };
; 
; /**
;  *  Define the configuration menus
;  */
; // regular setup menu
; static const ObjectID setupOids[] =
; {
;    OID_CARDNAME,
;    OID_EDIT_PERMISSION,
;    OID_BOOTCOUNT,
;    OID_SEPARATOR_LINE,
;    OID_EXTRA_ENABLE,
;    OID_MENU_SELECT,
;    OID_PARAM_SELECT,
;    OID_SEPARATOR_LINE,
;    OID_DATASAFE_SW_VER,
;    OID_DATASAFE_SET_DELAY,
; };
; 
; // advanced setup menu
; static const ObjectID setupAdvOids[] =
; {
;    OID_CARDNAME,
;    OID_EDIT_PERMISSION,
;    OID_BOOTCOUNT,
;    OID_SEPARATOR_LINE,
;    OID_EXTRA_ENABLE,
;    OID_MENU_SELECT,
;    OID_PARAM_SELECT,
;    OID_SEPARATOR5,
;    OID_CHOICE_CHECK,
;    OID_DISPLAY_CHECK,
;    OID_CHOICE_TOGGLE,
;    OID_DISPLAY_TOGGLE,
;    OID_SEPARATOR_LINE,
;    OID_DATASAFE_SW_VER,
;    OID_DATASAFE_SET_DELAY,
; };
; 
; /**
;  *  Define the configuration menus
;  */
; static const ObjectID alarmOids[] =
; {
;    OID_FRAC,
;    OID_FRAC_RESET,
;    OID_HWTEST1,
;    OID_HWENABLE,
;    OID_SIGTEST1,
;    OID_SIGENABLE,
;    OID_SEPARATOR_LINE,
;    OID_DEBUG_HIDE,
; };
; 
; /**
;  *  Test menu for string types
;  */
; static const ObjectID stringOids[] =
; {
;    OID_SEPARATOR6,
;    OID_SEPARATOR1,
;    OID_PRODUCT_VIEW,
;    OID_SUPPLIER_VIEW,
;    OID_CARDNAME,
;    OID_SEPARATOR_LINE,
;    OID_EXTRA_ENABLE,
;    OID_CARDNAME,
;    OID_INT_PROGRESS,
;    OID_FLOAT_HSLIDER,
;    OID_SEPARATOR3,
;    OID_BOOTCOUNT,
;    OID_CARDNAME,
;    OID_SEPARATOR_LINE,
;    OID_DISPLAY_CHECK,
;    OID_DISPLAY_TOGGLE,
;    OID_ICON_DISPLAY,
;    OID_ICON_SOURCE,
;    OID_RICH_LABEL,
; };
; 
; /**
;  *  Test menu for choice types
;  */
; static const ObjectID choiceOids[] =
; {
;    OID_SEPARATOR4,
;    OID_CHOICE_COMBO,
;    OID_OUT_SELECT,
;    OID_CHOICE_RADIOH,
;    OID_CHOICE_RADIOV,
;    OID_FILE_DOWNLOAD,   
;    OID_SEPARATOR5,
;    OID_CHOICE_CHECK,
;    OID_DISPLAY_CHECK,
;    OID_CHOICE_TOGGLE,
;    OID_DISPLAY_TOGGLE,
; };
; 
; /**
;  *  Test menu for string types
;  */
; static const ObjectID numericOids[] =
; {
;    OID_FLOAT_HEADER,
;    OID_FLOAT_TEXTBOX,
;    OID_FLOAT_HSLIDER,
;    OID_FRAC,
;    OID_FLOAT_VSLIDER,
;    OID_FLOAT_PROGRESS,
; 
;    OID_FLOAT_SPINNER,
; 
;    OID_INT_HEADER,
;    OID_INT_TEXTBOX,
;    OID_INT_HSLIDER,
;    OID_INT_VSLIDER,
;    OID_INT_PROGRESS,
;    OID_INT_SPINNER,
; 
;    OID_SPECIAL_HEADER,
;    OID_INT_ADDRESS,
;    OID_INT_ADDRESS_ARRAY
; };
; 
; /**
;  *  Test menu for horizontal array layouts
;  */
; static const ObjectID arrayOids[] =
; {
;    // horizontal layout on sub-tab
;    OID_TAB_HORZ,
;    OID_ARRAY_HORZ,
;    OID_ARRAY_CHAN_STR_HOR,    
;    OID_ARRAY_SOURCE,
;    OID_ARRAY_DELAY,
;    OID_ARRAY_GAIN,
;    OID_ARRAY_INVERT,
;    OID_ARRAY_DEST,
;    OID_TRANS_SELECT,
;    OID_TRANS_VIEW,
;    OID_BOOTCOUNT,
;    // vertical layout on sub-tab
;    OID_TAB_VERT,
;    OID_ARRAY_VERT,
;    OID_ARRAY_VERT_UPDATE,   
;    OID_ARRAY_SOURCE,
;    OID_ARRAY_CHAN_STR_VER,
;    OID_ARRAY_CHAN_STR_VER_HIDDEN,
;    OID_ARRAY_DELAY,
;    OID_ARRAY_GAIN,
;    OID_ARRAY_INVERT,
;    OID_ARRAY_DEST,
;    OID_BOOTCOUNT,
;    OID_TAB_VERT_UDDATE,   
;    // matrix layout on sub-tab
;    OID_TAB_RADIO,
;    OID_RADIO_HEADER,
;    OID_ARRAY_RADSRC,
; 
;    // extra pics
;    OID_ARRAY_TAB_H,
;    OID_ARRAY_LAB_H,
;    OID_ARRAY_ONE,
;    OID_ARRAY_TWO,
;    OID_ARRAY_THREE,
;    OID_ARRAY_TAB_V,
;    OID_ARRAY_LAB_V,
;    OID_ARRAY_ONE,
;    OID_ARRAY_TWO,
;    OID_ARRAY_THREE,
; };
; 
; /**
;  *  Test menu for progress bar
;  */
; static const ObjectID progressOids[] =
; {
;    OID_INT_PROGRESS,
;    OID_FLOAT_PROGRESS,
;    OID_RICH_LABEL,
;    OID_BOOTCOUNT,
; };
; 
; // rich text entry
; static const ObjectID richTextOids[] =
; {
;    OID_RICH_SOURCE,
;    OID_TEXT_AREA_SOURCE
; };
; 
; // this defines the index of the menus in the following arrays
; #define MENU_CONFIG    1
; #define MENU_SETUP     0
; #define MENU_STRING    1
; #define MENU_CHOICE    2
; #define MENU_NUMERIC   3
; #define MENU_ARRAYS    4
; #define MENU_EXTRA     5
; #define MENU_PROGRESS  6
; #define MENU_TEXT      7
; #define MENU_BILLY	   8
; 
; ParamMenu configMenu[] =
; {
;    CREATE_MENU("Setup",    setupOids),
;    CREATE_MENU("String",   stringOids),
;    CREATE_HIDABLE_MENU("Choice",  choiceOids,  &getChoiceState),
;    CREATE_HIDABLE_MENU("Numeric", numericOids, &getChoiceState),
;    CREATE_HIDABLE_MENU("Arrays",  arrayOids,   &getArrayState),
;    CREATE_HIDABLE_MENU("Extra",   alarmOids,   &getExtraState),
;    CREATE_MENU("Progress",   progressOids),
;    CREATE_MENU("Text",       richTextOids),
; };
; 
; ParamMenu configMenuAdv[] =
; {
;    CREATE_MENU("Advanced", setupAdvOids),
;    CREATE_MENU("String",   stringOids),
;    CREATE_HIDABLE_MENU("Choice",  choiceOids,  &getChoiceState),
;    CREATE_HIDABLE_MENU("Numeric", numericOids, &getChoiceState),
;    CREATE_HIDABLE_MENU("Arrays",  arrayOids,   &getArrayState),
;    CREATE_HIDABLE_MENU("Extra",   alarmOids,   &getExtraState),
;    CREATE_MENU("Progress",   progressOids),
;    CREATE_MENU("Text",       richTextOids),
; };
; 
; /**
;  *  Define the menu groups
;  */
; static MenuGroup basicMenu[] =
; {
;    CREATE_MENU_GROUP("Status", statusMenu),
;    CREATE_MENU_GROUP("Config", configMenu)
; };
; 
; /**
;  *  Define the advanced menu groups
;  */
; static MenuGroup advancedMenu[] =
; {
;    CREATE_MENU_GROUP("Status", statusMenu),
;    CREATE_MENU_GROUP("Config", configMenuAdv)
; };
; 
; #define MENUSIZE(menu) (sizeof(menu) / sizeof(MenuGroup))
; #define INITMENU(menu) initMenuComm(menu, MENUSIZE(menu))
; 
; /**
;  *  set the debug flag and reinit the menus if required
;  */
; void setExtraEnabled(boolean setting)
; {
	.dbline 371
;    uint8 state = (setting ? OGP_MENU_NORMAL : OGP_MENU_HIDDEN);
	tst R10
	breq L23
X1:
	ldi R20,2
	ldi R21,0
	xjmp L24
L23:
	clr R20
	clr R21
L24:
	mov R10,R20
	.dbline 372
;    if (extraState != state)
	lds R2,_extraState
	cp R2,R20
	breq L25
X2:
	.dbline 373
;    {
	.dbline 374
;       extraState = state;
	sts _extraState,R10
	.dbline 375
;       sendMenuChangeTrap(MENU_CONFIG, MENU_EXTRA, extraState);
	mov R2,R10
	std y+0,R2
	ldi R18,5
	ldi R16,1
	xcall _sendMenuChangeTrap
	.dbline 376
;       cprintf("changed extraState to %d\n", extraState);
	lds R18,_extraState
	clr R19
	ldi R16,<L27
	ldi R17,>L27
	xcall _cprintf
	.dbline 377
;    }
L25:
	.dbline -2
L22:
	.dbline 0 ; func end
	adiw R28,1
	xjmp pop_xgset300C
	.dbsym r state 10 c
	.dbsym r setting 10 c
	.dbend
	.dbfunc e setMenuSelect _setMenuSelect fV
;        setting -> R20
;          value -> R10,R11
	.even
_setMenuSelect::
	st -y,R10
	st -y,R20
	movw R10,R16
	sbiw R28,4
	.dbline -1
	.dbline 385
; }
; 
; /**
;  *  set which menu option is selected,
;  *  and fire any necessary traps to inform DashBoard
;  */
; void setMenuSelect(int value)
; {
	.dbline 386
;    uint8 setting = (uint8) value;
	mov R20,R10
	.dbline 389
; 
;    // if it is different from the initial value, make the changes
;    if (setting < MENU_SELECT_COUNT && menuSelect != setting)
	cpi R20,4
	brlo X11
	xjmp L29
X11:
X3:
	lds R2,_menuSelect
	cp R2,R10
	brne X12
	xjmp L29
X12:
X4:
	.dbline 390
;    {
	.dbline 392
;       // revert everything from old setting to normal state
;       if (menuSelect == MENU_SELECT_NO_ARRAY)
	mov R24,R2
	cpi R24,1
	brne L31
X5:
	.dbline 393
;       {
	.dbline 394
;          arrayState = OGP_MENU_NORMAL;
	ldi R24,2
	sts _arrayState,R24
	.dbline 395
;          sendMenuChangeTrap(MENU_CONFIG, MENU_ARRAYS, arrayState);
	mov R2,R24
	std y+0,R2
	ldi R18,4
	ldi R16,1
	xcall _sendMenuChangeTrap
	.dbline 396
;          cprintf("changed arrayState to %d\n", arrayState);
	lds R18,_arrayState
	clr R19
	ldi R16,<L33
	ldi R17,>L33
	xcall _cprintf
	.dbline 397
;       }
	xjmp L32
L31:
	.dbline 398
;       else if (menuSelect == MENU_SELECT_ADVANCED)
	lds R24,_menuSelect
	cpi R24,2
	brne L34
X6:
	.dbline 399
;       {
	.dbline 400
;          INITMENU(basicMenu);
	ldi R18,2
	ldi R16,<_basicMenu
	ldi R17,>_basicMenu
	xcall _initMenuComm
	.dbline 401
;          sendMenuChangeTrap(MENU_CONFIG, MENU_SETUP, OGP_MENU_DESC_CHANGED);
	ldi R24,3
	std y+0,R24
	clr R18
	ldi R16,1
	xcall _sendMenuChangeTrap
	.dbline 402
;          cprintf("installed basic menu, trap %d %d %d\n", MENU_CONFIG, MENU_SETUP, OGP_MENU_DESC_CHANGED);
	ldi R24,3
	ldi R25,0
	std y+3,R25
	std y+2,R24
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	ldi R18,1
	ldi R19,0
	ldi R16,<L36
	ldi R17,>L36
	xcall _cprintf
	.dbline 403
;       }
	xjmp L35
L34:
	.dbline 404
;       else if (menuSelect == MENU_SELECT_READONLY)
	lds R24,_menuSelect
	cpi R24,3
	brne L37
X7:
	.dbline 405
;       {
	.dbline 406
;          choiceState = OGP_MENU_NORMAL;
	ldi R24,2
	sts _choiceState,R24
	.dbline 407
;          sendMenuChangeTrap(MENU_CONFIG, MENU_CHOICE, choiceState);
	mov R2,R24
	std y+0,R2
	ldi R18,2
	ldi R16,1
	xcall _sendMenuChangeTrap
	.dbline 408
;          sendMenuChangeTrap(MENU_CONFIG, MENU_NUMERIC, choiceState);
	lds R2,_choiceState
	std y+0,R2
	ldi R18,3
	ldi R16,1
	xcall _sendMenuChangeTrap
	.dbline 409
;          cprintf("changed choiceState to %d\n", choiceState);
	lds R18,_choiceState
	clr R19
	ldi R16,<L39
	ldi R17,>L39
	xcall _cprintf
	.dbline 410
;       }
L37:
L35:
L32:
	.dbline 412
; 
;       menuSelect = setting;
	sts _menuSelect,R20
	.dbline 415
; 
;       // fire out traps for the new settings
;       if (menuSelect == MENU_SELECT_NO_ARRAY)
	cpi R20,1
	brne L40
X8:
	.dbline 416
;       {
	.dbline 417
;          arrayState = OGP_MENU_HIDDEN;
	clr R2
	sts _arrayState,R2
	.dbline 418
;          sendMenuChangeTrap(MENU_CONFIG, MENU_ARRAYS, arrayState);
	std y+0,R2
	ldi R18,4
	ldi R16,1
	xcall _sendMenuChangeTrap
	.dbline 419
;          cprintf("changed arrayState to %d\n", arrayState);
	lds R18,_arrayState
	clr R19
	ldi R16,<L33
	ldi R17,>L33
	xcall _cprintf
	.dbline 420
;       }
	xjmp L41
L40:
	.dbline 421
;       else if (menuSelect == MENU_SELECT_ADVANCED)
	lds R24,_menuSelect
	cpi R24,2
	brne L42
X9:
	.dbline 422
;       {
	.dbline 423
;          INITMENU(advancedMenu);
	ldi R18,2
	ldi R16,<_advancedMenu
	ldi R17,>_advancedMenu
	xcall _initMenuComm
	.dbline 424
;          sendMenuChangeTrap(MENU_CONFIG, MENU_SETUP, OGP_MENU_DESC_CHANGED);
	ldi R24,3
	std y+0,R24
	clr R18
	ldi R16,1
	xcall _sendMenuChangeTrap
	.dbline 425
;          cprintf("installed advanced menu, trap %d %d %d\n", MENU_CONFIG, MENU_SETUP, OGP_MENU_DESC_CHANGED);
	ldi R24,3
	ldi R25,0
	std y+3,R25
	std y+2,R24
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	ldi R18,1
	ldi R19,0
	ldi R16,<L44
	ldi R17,>L44
	xcall _cprintf
	.dbline 426
;       }
	xjmp L43
L42:
	.dbline 427
;       else if (menuSelect == MENU_SELECT_READONLY)
	lds R24,_menuSelect
	cpi R24,3
	brne L45
X10:
	.dbline 428
;       {
	.dbline 429
;          choiceState = OGP_MENU_READONLY;
	ldi R24,1
	sts _choiceState,R24
	.dbline 430
;          sendMenuChangeTrap(MENU_CONFIG, MENU_CHOICE, choiceState);
	mov R2,R24
	std y+0,R2
	ldi R18,2
	ldi R16,1
	xcall _sendMenuChangeTrap
	.dbline 431
;          sendMenuChangeTrap(MENU_CONFIG, MENU_NUMERIC, choiceState);
	lds R2,_choiceState
	std y+0,R2
	ldi R18,3
	ldi R16,1
	xcall _sendMenuChangeTrap
	.dbline 432
;          cprintf("changed choiceState to %d\n", choiceState);
	lds R18,_choiceState
	clr R19
	ldi R16,<L39
	ldi R17,>L39
	xcall _cprintf
	.dbline 433
;       }
L45:
L43:
L41:
	.dbline 434
;    }
L29:
	.dbline -2
L28:
	.dbline 0 ; func end
	adiw R28,4
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r setting 20 c
	.dbsym r value 10 I
	.dbend
	.dbfunc e initMenus _initMenus fV
	.even
_initMenus::
	.dbline -1
	.dbline 441
; }
; 
; /**
;  *  initialize the menus for both remote and local access
;  */
; void initMenus(void)
; {
	.dbline 442
;    INITMENU(basicMenu);
	ldi R18,2
	ldi R16,<_basicMenu
	ldi R17,>_basicMenu
	xcall _initMenuComm
	.dbline -2
L47:
	.dbline 0 ; func end
	ret
	.dbend
	.area lit(rom, con, rel)
L44:
	.byte 'i,'n,'s,'t,'a,'l,'l,'e,'d,32,'a,'d,'v,'a,'n,'c
	.byte 'e,'d,32,'m,'e,'n,'u,44,32,'t,'r,'a,'p,32,37,'d
	.byte 32,37,'d,32,37,'d,10,0
L39:
	.byte 'c,'h,'a,'n,'g,'e,'d,32,'c,'h,'o,'i,'c,'e,'S,'t
	.byte 'a,'t,'e,32,'t,'o,32,37,'d,10,0
L36:
	.byte 'i,'n,'s,'t,'a,'l,'l,'e,'d,32,'b,'a,'s,'i,'c,32
	.byte 'm,'e,'n,'u,44,32,'t,'r,'a,'p,32,37,'d,32,37,'d
	.byte 32,37,'d,10,0
L33:
	.byte 'c,'h,'a,'n,'g,'e,'d,32,'a,'r,'r,'a,'y,'S,'t,'a
	.byte 't,'e,32,'t,'o,32,37,'d,10,0
L27:
	.byte 'c,'h,'a,'n,'g,'e,'d,32,'e,'x,'t,'r,'a,'S,'t,'a
	.byte 't,'e,32,'t,'o,32,37,'d,10,0
L21:
	.byte 'C,'o,'n,'f,'i,'g,0
L20:
	.byte 'S,'t,'a,'t,'u,'s,0
L19:
	.byte 'A,'d,'v,'a,'n,'c,'e,'d,0
L18:
	.byte 'T,'e,'x,'t,0
L17:
	.byte 'P,'r,'o,'g,'r,'e,'s,'s,0
L16:
	.byte 'E,'x,'t,'r,'a,0
L15:
	.byte 'A,'r,'r,'a,'y,'s,0
L14:
	.byte 'N,'u,'m,'e,'r,'i,'c,0
L13:
	.byte 'C,'h,'o,'i,'c,'e,0
L12:
	.byte 'S,'t,'r,'i,'n,'g,0
L11:
	.byte 'S,'e,'t,'u,'p,0
L10:
	.byte 'T,'e,'s,'t,0
L9:
	.byte 'H,'a,'r,'d,'w,'a,'r,'e,0
L8:
	.byte 'P,'r,'o,'d,'u,'c,'t,0
; }
	.area  func_lit
PL_getExtraState:	.word `_getExtraState
PL_getArrayState:	.word `_getArrayState
PL_getChoiceState:	.word `_getChoiceState
