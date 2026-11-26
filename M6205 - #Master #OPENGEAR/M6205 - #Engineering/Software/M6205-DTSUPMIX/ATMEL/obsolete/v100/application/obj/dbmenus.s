	.module dbmenus.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\M62053Gdts\Atmel\M6205\application\dbmenus.c
	.area lit(rom, con, rel)
_productOids::
	.word 261
	.word 263
	.word 258
	.word 267
	.word 260
	.dbsym e productOids _productOids A[10:5]ki
_statusOids::
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 3073
	.word 3074
	.word 3329
	.word 3841
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2561
	.dbsym e statusOids _statusOids A[32:16]ki
_dtsInfoOids::
	.word 3842
	.word 3843
	.word 3844
	.word 3845
	.word 3846
	.dbsym e dtsInfoOids _dtsInfoOids A[10:5]ki
_statusMenu::
	.word L1
	.word 0
	.word _productOids
	.byte 5
	.word L2
	.word 0
	.word _statusOids
	.byte 16
	.word L3
	.word 0
	.word _dtsInfoOids
	.byte 5
	.dbstruct 0 7 sParamMenu
	.dbfield 0 name pkc
	.dbfield 2 getState pfc
	.dbfield 4 items pki
	.dbfield 6 numItems kc
	.dbend
	.dbsym e statusMenu _statusMenu A[21:3]kS[sParamMenu]
_audioRoutingOids:
	.word 2566
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2562
	.word 2565
	.word 3330
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2562
	.word 3331
	.word 2567
	.word 3345
	.word 3346
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.dbsym s audioRoutingOids _audioRoutingOids A[82:41]ki
_audioRouting2Oids:
	.word 2566
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2562
	.word 2565
	.word 3330
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2562
	.word 2567
	.word 2577
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.dbsym s audioRouting2Oids _audioRouting2Oids A[82:41]ki
_dtsUpmixSettingsOids:
	.word 2566
	.word 2564
	.word 3861
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2562
	.word 2565
	.word 3858
	.word 3857
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2562
	.word 3860
	.word 2567
	.word 3873
	.word 3875
	.word 3876
	.word 3879
	.word 3881
	.word 2563
	.word 2563
	.dbsym s dtsUpmixSettingsOids _dtsUpmixSettingsOids A[56:28]ki
_dtsUpmixSettings2Oids:
	.word 2566
	.word 2564
	.word 3861
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2562
	.word 2565
	.word 3858
	.word 3857
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2562
	.word 2567
	.word 2577
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.word 2563
	.dbsym s dtsUpmixSettings2Oids _dtsUpmixSettings2Oids A[78:39]ki
_configMenu::
	.word L4
	.word PL_getAudioRoutingMenuState
	.word _audioRoutingOids
	.byte 41
	.word L4
	.word PL_getAudioRoutingMenu2State
	.word _audioRouting2Oids
	.byte 41
	.word L5
	.word PL_getDtsUpmixMenuState
	.word _dtsUpmixSettingsOids
	.byte 28
	.word L5
	.word PL_getDtsUpmixMenu2State
	.word _dtsUpmixSettings2Oids
	.byte 39
	.dbsym e configMenu _configMenu A[28:4]kS[sParamMenu]
_cardMenu:
	.word L6
	.word _statusMenu
	.byte 3
	.word L7
	.word _configMenu
	.byte 4
	.dbstruct 0 5 sMenuGroup
	.dbfield 0 name pkc
	.dbfield 2 menu pkS[sParamMenu]
	.dbfield 4 numMenus kc
	.dbend
	.dbsym s cardMenu _cardMenu A[10:2]kS[sMenuGroup]
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\M62053Gdts\Atmel\M6205\application\dbmenus.c
	.dbfunc e initMenus _initMenus fV
	.even
_initMenus::
	.dbline -1
	.dbline 370
; /*******************************************************************************
;  * FILENAME:
;  *    dbmenus.c
;  *
;  * PROJECT:
;  *    M6205
;  *
;  * FILE DESCRIPTION:
;  *    Dashboard menu definition for the M6205CE.
;  *
;  * REVISION HISTORY:
;  *    Glenn Greig (26 August 2010)
;  *      Created based on the OGP-SDK-AVR openGear AVR Software Development Kit,
;  *      as licensed by Ross Video Limited.
;  *	  Ali Sharifan (23 December 2010)
;  *	    modified menus for dolby
;  ******************************************************************************/
; 
; #include "dbmenus.h"
; #include "dboids.h"
; #include "settings.h"
; #include "boardtype.h"
; 
; #include "framework/osdmenu.h"
; #include "framework/menucomm.h"
; #include "common/ogp.h"
; 
; /**
;  *  Define the status menus
;  */
; const ObjectID productOids[] =
; {
;    OID_PRODUCT_NAME,
;    OID_FULLCARDNAME,
;    OID_SUPPLIER,
;    OID_SOFTWARE_REV,
;    OID_WEBITE_URL
; };
; 
; const ObjectID statusOids[] =
; {
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_SDI_STATUS,
;    OID_SDI_FORMAT,
;    OID_EAUDIO_STATUS,
;    OID_DTS_STATUS,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_WBS_LOGO,
; };
; 
; const ObjectID dtsInfoOids[] =
; {
;    OID_DTS_MODEL_NO,
;    OID_DTS_SERIAL_NO,
;    OID_DTS_HARDWARE_REV,
;    OID_DTS_FIRMWARE_REV,
;    OID_DTS_ALGORITHM_REV,
; };
; 
; ParamMenu statusMenu[] =
; {
;    CREATE_MENU("Card Info",   productOids),
;    CREATE_MENU("Card Status", statusOids),
;    CREATE_MENU("DTS Info", dtsInfoOids),
; };
; 
; /**
;  *  Define the configuration menus
;  */
;  
; // regular setup menu
; static const ObjectID audioRoutingOids[] =
; {
;    OID_SETTINGS_PAGE,
; #ifdef AUDIO_SWAP
;    OID_INPUT_HEADER,
;    OID_C_LFE_SWAP,
; #endif
; #ifndef AUDIO_SWAP
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
; #endif
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_SEPARATOR_LINE,
;    OID_OUTPUT_HEADER,
;    OID_AUDIO_GROUPS,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_SEPARATOR_LINE,
;    OID_AUDIO_ROUT_SAVE,
;    OID_HELP_PAGE,
;    OID_HELP_AUDIO_GROUPS,
;    OID_HELP_AUDIO_SAVE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
; };
; 
; static const ObjectID audioRouting2Oids[] =
; {
;    OID_SETTINGS_PAGE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_SEPARATOR_LINE,
;    OID_OUTPUT_HEADER,
;    OID_AUDIO_GROUPS,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_SEPARATOR_LINE,
;    OID_HELP_PAGE,
;    OID_HELP_DASH_DISABLED,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
; };
; 
; //dts upmix settings
; #ifdef DTS_UPMIX
; static const ObjectID dtsUpmixSettingsOids[] =
; {
;    OID_SETTINGS_PAGE,
;    OID_INPUT_HEADER,
;    OID_DTS_UM_AUDIO_SOURCE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_SEPARATOR_LINE,
;    OID_OUTPUT_HEADER,
;    OID_DTS_UM_OUT_MODE,
;    OID_DTS_UM_LFE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_SEPARATOR_LINE,
;    OID_DTS_UM_SAVE_SET,
;    OID_HELP_PAGE,
;    OID_HELP_DTS_SELECTOR,
;    OID_HELP_OUTPUT_MODE,
;    OID_HELP_OUTPUT_MODE_2,
;    OID_HELP_LFE_MODE,
;    OID_HELP_DTS_SAVE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
; };
; #endif
; 
; //dts upmix settings (dashboard Disabled)
; #ifdef DTS_UPMIX
; static const ObjectID dtsUpmixSettings2Oids[] =
; {
;    OID_SETTINGS_PAGE,
;    OID_INPUT_HEADER,
;    OID_DTS_UM_AUDIO_SOURCE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_SEPARATOR_LINE,
;    OID_OUTPUT_HEADER,
;    OID_DTS_UM_OUT_MODE,
;    OID_DTS_UM_LFE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_SEPARATOR_LINE,
;    OID_HELP_PAGE,
;    OID_HELP_DASH_DISABLED,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
; };
; #endif
; 
; //dts multimerge settings - dashboard enabled
; #ifdef DTS_MULTIMERGE
; static const ObjectID dtsMmSettingsOids[] =
; {
;    OID_SETTINGS_PAGE,
;    OID_INPUT_HEADER,
;    OID_DTS_MM_IN_SOURCE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_SEPARATOR_LINE,
;    OID_OUTPUT_HEADER,
;    OID_DTS_MM_OUT_MODE,
;    OID_DTS_MM_UM_LFE_CUT,
;    OID_DTS_MM_DM_LFE_CUT,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_SEPARATOR_LINE,
;    OID_DTS_MM_SAVE_SET,
;    OID_HELP_PAGE,
;    OID_HELP_MM_IN_SOURCE,
;    OID_HELP_MM_OUTPUT_MODE,
;    OID_HELP_MM_UM_LFE_CUT,
;    OID_HELP_MM_DM_LFE_CUT,
;    OID_HELP_DTS_MM_SAVE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
; };
; #endif
; 
; //dts multimerge settings - dashboard disabled
; #ifdef DTS_MULTIMERGE
; static const ObjectID dtsMmSettings2Oids[] =
; {
;    OID_SETTINGS_PAGE,
;    OID_INPUT_HEADER,
;    OID_DTS_MM_IN_SOURCE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_SEPARATOR_LINE,
;    OID_OUTPUT_HEADER,
;    OID_DTS_MM_OUT_MODE,
;    OID_DTS_MM_UM_LFE_CUT,
;    OID_DTS_MM_DM_LFE_CUT,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_SEPARATOR_LINE,
;    OID_HIDDEN_LINE,
;    OID_HELP_PAGE,
;    OID_HELP_DASH_DISABLED,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
;    OID_HIDDEN_LINE,
; };
; #endif
; 
; // regular configuration menu
; ParamMenu configMenu[] =
; {
;    CREATE_HIDABLE_MENU("Audio Routing",    audioRoutingOids, getAudioRoutingMenuState),
;    CREATE_HIDABLE_MENU("Audio Routing",    audioRouting2Oids, getAudioRoutingMenu2State),
; #ifdef DTS_UPMIX
;    CREATE_HIDABLE_MENU("DTS UpMix", dtsUpmixSettingsOids, getDtsUpmixMenuState),
;    CREATE_HIDABLE_MENU("DTS UpMix", dtsUpmixSettings2Oids, getDtsUpmixMenu2State),
; #endif   
; #ifdef DTS_MULTIMERGE
;    CREATE_HIDABLE_MENU("DTS Multi-Merge", dtsMmSettingsOids, getDtsMmMenuState),
;    CREATE_HIDABLE_MENU("DTS Multi-Merge", dtsMmSettings2Oids, getDtsMmMenu2State),
; #endif
; };
; 
; /**
;  *  Define the menu groups for the normal case
;  */
; static MenuGroup cardMenu[] =
; {
;    CREATE_MENU_GROUP("Status", statusMenu), 
;    CREATE_MENU_GROUP("Config", configMenu)
; };
; 
; #define MENUSIZE(menu) (sizeof(menu) / sizeof(MenuGroup))
; #define INITMENU(menu) initMenuComm(menu, MENUSIZE(menu))
; 
; /**
;  *  initialize the menus for both remote and local access
;  */
; void initMenus(void)
; {
	.dbline 371
;    INITMENU(cardMenu);
	ldi R18,2
	ldi R16,<_cardMenu
	ldi R17,>_cardMenu
	xcall _initMenuComm
	.dbline -2
L8:
	.dbline 0 ; func end
	ret
	.dbend
	.area lit(rom, con, rel)
L7:
	.byte 'C,'o,'n,'f,'i,'g,0
L6:
	.byte 'S,'t,'a,'t,'u,'s,0
L5:
	.byte 'D,'T,'S,32,'U,'p,'M,'i,'x,0
L4:
	.byte 'A,'u,'d,'i,'o,32,'R,'o,'u,'t,'i,'n,'g,0
L3:
	.byte 'D,'T,'S,32,'I,'n,'f,'o,0
L2:
	.byte 'C,'a,'r,'d,32,'S,'t,'a,'t,'u,'s,0
L1:
	.byte 'C,'a,'r,'d,32,'I,'n,'f,'o,0
; }
; 
	.area  func_lit
PL_getDtsUpmixMenu2State:	.word `_getDtsUpmixMenu2State
PL_getDtsUpmixMenuState:	.word `_getDtsUpmixMenuState
PL_getAudioRoutingMenu2State:	.word `_getAudioRoutingMenu2State
PL_getAudioRoutingMenuState:	.word `_getAudioRoutingMenuState
