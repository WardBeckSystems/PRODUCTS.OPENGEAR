	.module dbmenus.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSMULTIMERGE\ATMEL\v601\M6205\application\dbmenus.c
	.area lit(rom, con, rel)
_productOids::
	.word 261
	.word 263
	.word 258
	.word 267
	.word 260
	.dbsym e productOids _productOids A[10:5]ki
_statusOids::
	.word 2562
	.word 2562
	.word 2562
	.word 2562
	.word 3073
	.word 3074
	.word 3328
	.word 3329
	.word 3840
	.word 2562
	.word 2562
	.word 2562
	.word 2562
	.word 2562
	.word 2562
	.word 2560
	.dbsym e statusOids _statusOids A[32:16]ki
_dtsInfoOids::
	.word 3841
	.word 3842
	.word 3843
	.word 3844
	.word 3845
	.dbsym e dtsInfoOids _dtsInfoOids A[10:5]ki
_statusMenu::
	.word L4
	.word 0
	.word _productOids
	.byte 5
	.word L5
	.word 0
	.word _statusOids
	.byte 16
	.word L6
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
_audioRoutingDeOids:
	.word 2566
	.word 2564
	.word 3344
	.word 2576
	.word 2565
	.word 3345
	.word 3346
	.word 3347
	.word 3348
	.word 3349
	.word 3350
	.word 3351
	.word 3352
	.word 2562
	.word 3353
	.word 2561
	.word 3330
	.word 2567
	.word 3456
	.word 3458
	.word 3460
	.word 3459
	.word 3457
	.word 2562
	.word 2562
	.word 2562
	.word 2562
	.word 2562
	.word 2562
	.dbsym s audioRoutingDeOids _audioRoutingDeOids A[58:29]ki
_audioRoutingDdOids:
	.word 2566
	.word 2564
	.word 3344
	.word 2576
	.word 2565
	.word 3345
	.word 3346
	.word 3347
	.word 3348
	.word 3349
	.word 3350
	.word 3351
	.word 3352
	.word 2562
	.word 3353
	.word 2561
	.word 2562
	.word 2567
	.word 2688
	.word 2562
	.word 2562
	.word 2562
	.word 2562
	.word 2562
	.word 2562
	.word 2562
	.word 2562
	.word 2562
	.word 2562
	.word 2562
	.word 2562
	.word 2562
	.word 2562
	.word 2562
	.word 2562
	.word 2562
	.word 2562
	.word 2562
	.dbsym s audioRoutingDdOids _audioRoutingDdOids A[76:38]ki
_dtsMmSettingsDeOids:
	.word 2566
	.word 2563
	.word 3878
	.word 2577
	.word 2565
	.word 3360
	.word 3361
	.word 3362
	.word 3363
	.word 2562
	.word 3364
	.word 2561
	.word 2564
	.word 3872
	.word 3873
	.word 3874
	.word 2561
	.word 3875
	.word 2567
	.word 3997
	.word 3998
	.word 3999
	.word 3993
	.word 3994
	.word 3995
	.word 3996
	.dbsym s dtsMmSettingsDeOids _dtsMmSettingsDeOids A[52:26]ki
_dtsMmSettingsDdOids:
	.word 2566
	.word 2563
	.word 3878
	.word 2577
	.word 2565
	.word 3360
	.word 3361
	.word 3362
	.word 3363
	.word 2562
	.word 3364
	.word 2561
	.word 2564
	.word 3872
	.word 3873
	.word 3874
	.word 2561
	.word 2562
	.word 2567
	.word 2688
	.word 2562
	.word 2562
	.word 2562
	.word 2562
	.word 2562
	.word 2562
	.word 2562
	.word 2562
	.word 2562
	.word 2562
	.word 2562
	.word 2562
	.word 2562
	.word 2562
	.word 2562
	.word 2562
	.word 2562
	.word 2562
	.word 2562
	.dbsym s dtsMmSettingsDdOids _dtsMmSettingsDdOids A[78:39]ki
_configMenu::
	.word L7
	.word PL_getAudioRoutingDeMenuState
	.word _audioRoutingDeOids
	.byte 29
	.word L7
	.word PL_getAudioRoutingDdMenuState
	.word _audioRoutingDdOids
	.byte 38
	.word L8
	.word PL_getDtsMmDeMenuState
	.word _dtsMmSettingsDeOids
	.byte 26
	.word L8
	.word PL_getDtsMmDdMenuState
	.word _dtsMmSettingsDdOids
	.byte 39
	.dbsym e configMenu _configMenu A[28:4]kS[sParamMenu]
_cardMenu:
	.word L9
	.word _statusMenu
	.byte 3
	.word L10
	.word _configMenu
	.byte 4
	.dbstruct 0 5 sMenuGroup
	.dbfield 0 name pkc
	.dbfield 2 menu pkS[sParamMenu]
	.dbfield 4 numMenus kc
	.dbend
	.dbsym s cardMenu _cardMenu A[10:2]kS[sMenuGroup]
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSMULTIMERGE\ATMEL\v601\M6205\application\dbmenus.c
	.dbfunc e initMenus _initMenus fV
	.even
_initMenus::
	.dbline -1
	.dbline 815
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
; #include "test.h"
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
; //#ifndef DTS_NLC
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
; //#endif   
;    OID_SDI_STATUS,
;    OID_SDI_FORMAT,
;    OID_EAUDIO_STATUS,
;    OID_XAUDIO_STATUS,
; #ifdef DOLBY_DECODER
;    OID_DOLBY_STATUS,
; #endif
; #ifndef DOLBY_DECODER
;    OID_DTS_STATUS,
; #endif   
; #ifdef DTS_NLC
; //   OID_TITLE_NLC_INFO,
; //   OID_NLC_IN_SHORT_AVG,
; //   OID_NLC_IN_TRUE_PEAK,
; //   OID_NLC_OUT_SHORT_AVG,
; //   OID_NLC_OUT_TRUE_PEAK,
; //   OID_NLC_OUT_CORRECTION,
; //   OID_NLC_OUT_COMPRESSION,*/
; #endif
; //#ifndef DTS_NLC   
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
; //#endif   
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LOGO_WBS,
; };
; 
; #ifndef DOLBY_DECODER
; const ObjectID dtsInfoOids[] =
; {
;    OID_DTS_MODEL_NO,
;    OID_DTS_SERIAL_NO,
;    OID_DTS_HARDWARE_REV,
;    OID_DTS_FIRMWARE_REV,
;    OID_DTS_ALGORITHM_REV,
; };
; #endif
; 
; ParamMenu statusMenu[] =
; {
;    CREATE_MENU("Card Info",   productOids),
;    CREATE_MENU("Card Status", statusOids),
; #ifndef DOLBY_DECODER
;    CREATE_MENU("DTS Info", dtsInfoOids),
; #endif   
; };
; 
; /**
;  *  Define the configuration menus
;  */
;  
; // audio routing menu Dashboard Enabled
; static const ObjectID audioRoutingDeOids[] =
; {
;    OID_PAGE_SETTINGS,
; #ifndef COMP_ROUT
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_ONLY,
; #endif
;    OID_HEADER_OUTPUT,
;    OID_AUDIO_GROUPS,
; #ifndef COMP_ROUT
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
; #endif   
; #ifdef COMP_ROUT
;    OID_TITLE_EMB_CHAN,
;    OID_HEADER_LEFT_RIGHT,
;    OID_MUX_AES_1,
;    OID_MUX_AES_2,
;    OID_MUX_AES_3,
;    OID_MUX_AES_4,
;    OID_MUX_AES_5,
;    OID_MUX_AES_6,
;    OID_MUX_AES_7,
;    OID_MUX_AES_8,
;    OID_LINE_HIDDEN,
;    OID_DEF_CUSTM_AUD_BUT,
; #endif
;    OID_LINE_ONLY,
;    OID_SAVE_AUDIO_BUT,
;    OID_PAGE_HELP,
;    OID_HELP_AUDIO_GROUPS,
; #ifdef COMP_ROUT
;    OID_HELP_SDI_EMBEDDER,
;    OID_HELP_EXTERNAL_AUDIO,
;    OID_HELP_DEFAULT_AUDIO,
; #endif      
;    OID_HELP_SAVE_AUDIO,
; #ifndef COMP_ROUT
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
; #endif   
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
; };
; 
; //audio routing menu - dashboard disabled
; static const ObjectID audioRoutingDdOids[] =
; {
;    OID_PAGE_SETTINGS,
; #ifndef COMP_ROUT
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_ONLY,
; #endif
;    OID_HEADER_OUTPUT,
;    OID_AUDIO_GROUPS,
; #ifndef COMP_ROUT
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
; #endif   
; #ifdef COMP_ROUT
;    OID_TITLE_EMB_CHAN,
;    OID_HEADER_LEFT_RIGHT,
;    OID_MUX_AES_1,
;    OID_MUX_AES_2,
;    OID_MUX_AES_3,
;    OID_MUX_AES_4,
;    OID_MUX_AES_5,
;    OID_MUX_AES_6,
;    OID_MUX_AES_7,
;    OID_MUX_AES_8,
;    OID_LINE_HIDDEN,
;    OID_DEF_CUSTM_AUD_BUT,
; #endif
;    OID_LINE_ONLY,
;    OID_LINE_HIDDEN,
;    OID_PAGE_HELP,
;    OID_HELP_DASH_DISABLED,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
; };
; 
; //dolby menu
; #ifdef DOLBY_DECODER
; static const ObjectID dolbySettingsOids[] =
; {
;    OID_SETTINGS_PAGE,
;    OID_HEADER_INPUT,
;    OID_DOLBY_AUDIO_SOURCE,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_ONLY,
;    OID_HEADER_OUTPUT,
;    OID_DIALNORM_SELECT,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_ONLY,
;    OID_DOLBY_SAVE,
;    OID_PAGE_HELP,
; };
; #endif
; 
; //dolby menu (dashboard disabled)
; #ifdef DOLBY_DECODER
; static const ObjectID dolbySettings2Oids[] =
; {
;    OID_SETTINGS_PAGE,
;    OID_HEADER_INPUT,
;    OID_DOLBY_AUDIO_SOURCE,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_ONLY,
;    OID_HEADER_OUTPUT,
;    OID_DIALNORM_SELECT,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_ONLY,
;    OID_LINE_HIDDEN,
;    OID_PAGE_HELP,
; };
; #endif
; //dts upmix settings
; #ifdef DTS_UPMIX
; static const ObjectID dtsUpmixSettingsOids[] =
; {
;    OID_PAGE_SETTINGS,
;    OID_HEADER_INPUT,
; #ifdef COMP_ROUT
;    OID_TITLE_IN_AUDIO,
;    OID_HEADER_LEFT_RIGHT,
;    OID_DBOARD_IN_1,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_DEF_CUSTM_DB_BUT,
; #endif
; #ifndef COMP_ROUT
;    OID_DTS_UM_AUDIO_SOURCE,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
; #endif
;    OID_LINE_ONLY,
;    OID_HEADER_OUTPUT,
;    OID_DTS_UM_OUT_MODE,
;    OID_DTS_UM_LFE,
; //   OID_DTS_UM_OUT_LIMITER,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_ONLY,
;    OID_DTS_UM_SAVE_SET,
;    OID_PAGE_HELP,
; #ifdef COMP_ROUT
;    OID_HELP_DTS_IN_AUDIO,
;    OID_HELP_DTS_DEF_AUD,
; #endif   
; #ifndef COMP_ROUT
;    OID_HELP_DTS_SELECTOR,
; #endif   
;    OID_HELP_OUTPUT_MODE,
;    OID_HELP_OUTPUT_MODE_2,
;    OID_HELP_LFE_MODE,
;    OID_HELP_DTS_SAVE,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
; };
; #endif
; 
; //dts upmix settings (dashboard Disabled)
; #ifdef DTS_UPMIX
; static const ObjectID dtsUpmixSettings2Oids[] =
; {
;    OID_PAGE_SETTINGS,
;    OID_HEADER_INPUT,
; #ifdef COMP_ROUT
;    OID_TITLE_IN_AUDIO,
;    OID_HEADER_LEFT_RIGHT,
;    OID_DBOARD_IN_1,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_DEF_CUSTM_DB_BUT,
; #endif
; #ifndef COMP_ROUT
;    OID_DTS_UM_AUDIO_SOURCE,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
; #endif
;    OID_LINE_ONLY,
;    OID_HEADER_OUTPUT,
;    OID_DTS_UM_OUT_MODE,
;    OID_DTS_UM_LFE,
; //   OID_DTS_UM_OUT_LIMITER,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_ONLY,
;    OID_LINE_HIDDEN,
;    OID_PAGE_HELP,
;    OID_HELP_DASH_DISABLED,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
; };
; #endif
; 
; //dts multimerge settings - dashboard enabled
; #ifdef DTS_MULTIMERGE
; static const ObjectID dtsMmSettingsDeOids[] =
; {
;    OID_PAGE_SETTINGS,
;    OID_HEADER_INPUT,
;    OID_DTS_MM_IN_SOURCE,
; #ifndef COMP_ROUT
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
; #endif
; #ifdef COMP_ROUT
;    OID_TITLE_IN_AUDIO,
;    OID_HEADER_LEFT_RIGHT,
;    OID_DBOARD_IN_1,
;    OID_DBOARD_IN_2,
;    OID_DBOARD_IN_3,
;    OID_DBOARD_IN_4,
;    OID_LINE_HIDDEN,
;    OID_DEF_CUSTM_DB_BUT,
; #endif
;    OID_LINE_ONLY,
;    OID_HEADER_OUTPUT,
;    OID_DTS_MM_OUT_MODE,
;    OID_DTS_MM_UM_LFE_CUT,
;    OID_DTS_MM_DM_LFE_CUT,
; //   OID_MM_OUT_LIMITER,
; #ifndef COMP_ROUT
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
; #endif   
;    OID_LINE_ONLY,
;    OID_DTS_MM_SAVE_SET,
;    OID_PAGE_HELP,
;    OID_HELP_MM_IN_SOURCE,
; #ifdef COMP_ROUT
;    OID_HELP_DTS_IN_AUDIO,
;    OID_HELP_DTS_DEF_AUD,
; #endif   
;    OID_HELP_MM_OUTPUT_MODE,
;    OID_HELP_MM_UM_LFE_CUT,
;    OID_HELP_MM_DM_LFE_CUT,
;    OID_HELP_DTS_MM_SAVE,
; #ifndef COMP_ROUT
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
; #endif   
; };
; #endif
; 
; //dts multimerge settings - dashboard disabled
; #ifdef DTS_MULTIMERGE
; static const ObjectID dtsMmSettingsDdOids[] =
; {
;    OID_PAGE_SETTINGS,
;    OID_HEADER_INPUT,
;    OID_DTS_MM_IN_SOURCE,
; #ifndef COMP_ROUT
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
; #endif
; #ifdef COMP_ROUT
;    OID_TITLE_IN_AUDIO,
;    OID_HEADER_LEFT_RIGHT,
;    OID_DBOARD_IN_1,
;    OID_DBOARD_IN_2,
;    OID_DBOARD_IN_3,
;    OID_DBOARD_IN_4,
;    OID_LINE_HIDDEN,
;    OID_DEF_CUSTM_DB_BUT,
; #endif
;    OID_LINE_ONLY,
;    OID_HEADER_OUTPUT,
;    OID_DTS_MM_OUT_MODE,
;    OID_DTS_MM_UM_LFE_CUT,
;    OID_DTS_MM_DM_LFE_CUT,
; //   OID_MM_OUT_LIMITER,
; #ifndef COMP_ROUT
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
; #endif   
;    OID_LINE_ONLY,
;    OID_LINE_HIDDEN,
;    OID_PAGE_HELP,
;    OID_HELP_DASH_DISABLED,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
; };
; #endif
; 
; //dts nlc settings - dashboard enabled
; #ifdef DTS_NLC
; static const ObjectID dtsNlcSettingsOids[] =
; {
;    OID_PAGE_SETTINGS,
;    OID_HEADER_INPUT,
; #ifndef COMP_ROUT
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
; #endif
; #ifdef COMP_ROUT
;    OID_TITLE_IN_AUDIO,
;    OID_HEADER_LEFT_RIGHT,
;    OID_DBOARD_IN_1,
;    OID_DBOARD_IN_2,
;    OID_DBOARD_IN_3,
; //   OID_DBOARD_IN_4,
;    OID_LINE_HIDDEN,
;    OID_DEF_CUSTM_DB_BUT,
; #endif
;    OID_LINE_ONLY,
;    OID_HEADER_OUTPUT,
;    OID_NLC_OUTPUT_MODE,
;    OID_NLC_TARGET_LEVEL,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_ONLY,
;    OID_DTS_NLC_SAVE_SET,
;    OID_PAGE_HELP,
;    OID_HELP_MM_IN_SOURCE,
; #ifdef COMP_ROUT
;    OID_HELP_DTS_IN_AUDIO,
;    OID_HELP_DTS_DEF_AUD,
; #endif   
;    OID_HELP_NLC_OUT_MODE,
;    OID_HELP_NLC_TRGT_LVL,
;    OID_HELP_NLC_SAVE,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
; };
; #endif
; 
; //dts nlc settings - dashboard disabled
; #ifdef DTS_NLC
; static const ObjectID dtsNlcSettings2Oids[] =
; {
;    OID_PAGE_SETTINGS,
;    OID_HEADER_INPUT,
; #ifndef COMP_ROUT
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
; #endif
; #ifdef COMP_ROUT
;    OID_TITLE_IN_AUDIO,
;    OID_HEADER_LEFT_RIGHT,
;    OID_DBOARD_IN_1,
;    OID_DBOARD_IN_2,
;    OID_DBOARD_IN_3,
; //   OID_DBOARD_IN_4,
;    OID_LINE_HIDDEN,
;    OID_DEF_CUSTM_DB_BUT,
; #endif
;    OID_LINE_ONLY,
;    OID_HEADER_OUTPUT,
;    OID_NLC_OUTPUT_MODE,
;    OID_NLC_TARGET_LEVEL,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_ONLY,
;    OID_LINE_HIDDEN,
;    OID_PAGE_HELP,
;    OID_HELP_DASH_DISABLED,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
; };
; #endif
; 
; //dts nlc information 
; #ifdef DTS_NLC
; static const ObjectID dtsNlcInfoOids[] =
; {
;    OID_HEADER_INPUT,
;    OID_NLC_IN_SHORT_AVG,
;    OID_NLC_IN_TRUE_PEAK,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_ONLY,
;    OID_HEADER_OUTPUT,
;    OID_NLC_OUT_SHORT_AVG,
;    OID_NLC_OUT_TRUE_PEAK,
;    OID_NLC_OUT_CORRECTION,
;    OID_NLC_OUT_COMPRESSION,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
; };
; #endif
; 
; //dts nlc presets dashboard enabled/ user preset
; #ifdef DTS_NLC
; static const ObjectID dtsNlcPresetOids[] =
; {
;    OID_PAGE_SETTINGS,
;    OID_DTS_NLC_PRESET,
;    OID_LINE_ONLY,
;    OID_NLC_USER_CORRECTION,
;    OID_NLC_USER_UPPER_TH,
;    OID_NLC_USER_LOWER_TH,
;    OID_NLC_USER_DEAD_BAND,
;    OID_NLC_USER_NOISE_FLOOR,
;    OID_NLC_USER_ATTACK_RISE,
;    OID_NLC_USER_RELEASE_FALL,
;    OID_NLC_USER_FREQ_SHAPING,
;    OID_NLC_USER_COMP_THRESH,
;    OID_NLC_USER_COMP_RATIO,
;    OID_LINE_ONLY,
;    OID_NLC_USER_SAVE,
;    OID_PAGE_HELP,
;    OID_LINE_HIDDEN,
;    OID_HELP_NLC_PRESET,
;    OID_HELP_NLC_CORR_RATIO,
;    OID_HELP_NLC_UPPER_THRESH,
;    OID_HELP_NLC_LOWER_THRESH,
;    OID_HELP_NLC_DEAD_BAND,
;    OID_HELP_NLC_NOISE_FLOOR,
;    OID_HELP_NLC_ATTACK_RISE,
;    OID_HELP_NLC_RELEASE_FALL,
;    OID_HELP_NLC_COMP_THRESH,
;    OID_HELP_NLC_COMP_RATIO,
;    OID_HELP_NLC_PRESET_SAVE,
; };
; #endif
; 
; //dts nlc presets dashboard disabled
; #ifdef DTS_NLC
; static const ObjectID dtsNlcPreset2Oids[] =
; {
;    OID_PAGE_SETTINGS,
;    OID_DTS_NLC_PRESET,
;    OID_LINE_ONLY,
;    OID_NLC_USER_CORRECTION_ALT,
;    OID_NLC_USER_UPPER_TH_ALT,
;    OID_NLC_USER_LOWER_TH_ALT,
;    OID_NLC_USER_DEAD_BAND_ALT,
;    OID_NLC_USER_NOISE_FLOOR_ALT,
;    OID_NLC_USER_ATTACK_RISE_ALT,
;    OID_NLC_USER_RELEASE_FALL_ALT,
;    OID_NLC_USER_FREQ_SHAPING_ALT,
;    OID_NLC_USER_COMP_THRESH_ALT,
;    OID_NLC_USER_COMP_RATIO_ALT,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_ONLY,
;    OID_LINE_HIDDEN,
;    OID_PAGE_HELP,
;    OID_HELP_DASH_DISABLED,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
; };
; #endif
; 
; //dts nlc presets dashboard enabled/ light-Medium-aggressive preset
; #ifdef DTS_NLC
; static const ObjectID dtsNlcPreset3Oids[] =
; {
;    OID_PAGE_SETTINGS,
;    OID_DTS_NLC_PRESET,
;    OID_LINE_ONLY,
;    OID_NLC_USER_CORRECTION_ALT,
;    OID_NLC_USER_UPPER_TH_ALT,
;    OID_NLC_USER_LOWER_TH_ALT,
;    OID_NLC_USER_DEAD_BAND_ALT,
;    OID_NLC_USER_NOISE_FLOOR_ALT,
;    OID_NLC_USER_ATTACK_RISE_ALT,
;    OID_NLC_USER_RELEASE_FALL_ALT,
;    OID_NLC_USER_FREQ_SHAPING_ALT,
;    OID_NLC_USER_COMP_THRESH_ALT,
;    OID_NLC_USER_COMP_RATIO_ALT,
;    OID_LINE_HIDDEN,
;    OID_LINE_HIDDEN,
;    OID_LINE_ONLY,
;    OID_NLC_USER_SAVE,
;    OID_PAGE_HELP,
;    OID_LINE_HIDDEN,
;    OID_HELP_NLC_PRESET,
;    OID_HELP_NLC_CORR_RATIO,
;    OID_HELP_NLC_UPPER_THRESH,
;    OID_HELP_NLC_LOWER_THRESH,
;    OID_HELP_NLC_DEAD_BAND,
;    OID_HELP_NLC_NOISE_FLOOR,
;    OID_HELP_NLC_ATTACK_RISE,
;    OID_HELP_NLC_RELEASE_FALL,
;    OID_HELP_NLC_COMP_THRESH,
;    OID_HELP_NLC_COMP_RATIO,
;    OID_HELP_NLC_PRESET_SAVE,
; };
; #endif
; 
; // regular configuration menu
; ParamMenu configMenu[] =
; {
;    CREATE_HIDABLE_MENU("Audio Embedder",    audioRoutingDeOids, getAudioRoutingDeMenuState),
;    CREATE_HIDABLE_MENU("Audio Embedder",    audioRoutingDdOids, getAudioRoutingDdMenuState),
; #ifdef DOLBY_DECODER
;    CREATE_HIDABLE_MENU("Dolby Decoder",    dolbySettingsOids, getDolbyMenuState),
;    CREATE_HIDABLE_MENU("Dolby Decoder",    dolbySettings2Oids, getDolbyMenu2State),
; #endif   
; #ifdef DTS_UPMIX
;    CREATE_HIDABLE_MENU("DTS UpMix", dtsUpmixSettingsOids, getDtsUpmixMenuState),
;    CREATE_HIDABLE_MENU("DTS UpMix", dtsUpmixSettings2Oids, getDtsUpmixMenu2State),
; #endif   
; #ifdef DTS_MULTIMERGE
;    CREATE_HIDABLE_MENU("DTS MultiMerge Settings", dtsMmSettingsDeOids, getDtsMmDeMenuState),
;    CREATE_HIDABLE_MENU("DTS MultiMerge Settings", dtsMmSettingsDdOids, getDtsMmDdMenuState),
; #endif
; #ifdef DTS_NLC
;    CREATE_HIDABLE_MENU("NLC Settings", dtsNlcSettingsOids, getDtsNlcMenuState),
;    CREATE_HIDABLE_MENU("NLC Settings", dtsNlcSettings2Oids, getDtsNlcMenu2State),
;    CREATE_HIDABLE_MENU("NLC Preset", dtsNlcPresetOids, getDtsNlcPresetMenuState),
;    CREATE_HIDABLE_MENU("NLC Preset", dtsNlcPreset2Oids, getDtsNlcPresetMenu2State),
;    CREATE_HIDABLE_MENU("NLC Preset", dtsNlcPreset3Oids, getDtsNlcPresetMenu3State),
; //   CREATE_MENU("NLC Audio Info", dtsNlcInfoOids),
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
	.dbline 816
;    INITMENU(cardMenu);
	ldi R18,2
	ldi R16,<_cardMenu
	ldi R17,>_cardMenu
	xcall _initMenuComm
	.dbline -2
L11:
	.dbline 0 ; func end
	ret
	.dbend
	.area lit(rom, con, rel)
L10:
	.byte 'C,'o,'n,'f,'i,'g,0
L9:
	.byte 'S,'t,'a,'t,'u,'s,0
L8:
	.byte 'D,'T,'S,32,'M,'u,'l,'t,'i,'M,'e,'r,'g,'e,32,'S
	.byte 'e,'t,'t,'i,'n,'g,'s,0
L7:
	.byte 'A,'u,'d,'i,'o,32,'E,'m,'b,'e,'d,'d,'e,'r,0
L6:
	.byte 'D,'T,'S,32,'I,'n,'f,'o,0
L5:
	.byte 'C,'a,'r,'d,32,'S,'t,'a,'t,'u,'s,0
L4:
	.byte 'C,'a,'r,'d,32,'I,'n,'f,'o,0
; }
; 
	.area  func_lit
PL_getDtsMmDdMenuState:	.word `_getDtsMmDdMenuState
PL_getDtsMmDeMenuState:	.word `_getDtsMmDeMenuState
PL_getAudioRoutingDdMenuState:	.word `_getAudioRoutingDdMenuState
PL_getAudioRoutingDeMenuState:	.word `_getAudioRoutingDeMenuState
