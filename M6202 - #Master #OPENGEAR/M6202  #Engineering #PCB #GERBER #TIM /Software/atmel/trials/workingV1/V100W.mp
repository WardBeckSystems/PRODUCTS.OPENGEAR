NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             lit   0094   0200 =    512. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0094  __lit_start
       0094  _crcTable
       0294  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   0294   036C =    876. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0294  __idata_start
       0600  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0600   57B6 =  22454. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0300  __start
       0300  __text_start
       0320  _exit
       0321  _wait
       0329  _port_init
       0341  _watchdog_init
       0346  _initialization
       035F  _DATA_INITIALIZATION
       036D  _INVERT_DATA
       0379  _MIRROR
       03A7  _NO_LOCK_CHIRP
       03D1  _METADATA_CHIRP
       03F5  _REFRESH_LEDS
       057C  _main
       0689  _adc_init
       0694  _AD_CONVERTER_RESULT
       06BD  _AD_CONVERTER_SETUP
       06F1  _ADDRESS_TABLE
       07D7  _write_data
       07EA  _read_data
       07FA  _read_data1
       080A  _read_data2
       081A  _EEPROM_initialization
       081E  _SAVE_DATA
       082E  _READ_BOARD_ISSUE
       0840  _DOLBY_INITIALIZATION
       0853  _ALTERA_RESET
       0860  _ALTERA_write
       08DD  _ALTERA_read
       0943  _READ_GS1560_STATUS
       0954  _PROCESS_SDI_LOCK_STATUS
       097B  _PROCESS_HD_SD_CONTROL
       0985  _ALTERA_IN_NORMAL_OPERATION
       0987  _ALTERA_IN_RESET
       0989  _CD_DETECTED_ALTERA_IN_NORMAL_OPERATION
       098B  _CD_NOT_DETECTED_ALTERA_IN_RESET
       098D  _RESET_VECTOR_init
       0991  _TRANSLATE_RESET_VECTOR
       09C5  _TRANSLATE_RESET_VECTOR1
       09F9  _CONFIGURE_ALTERA
       0A00  _PROCESS_RESET_VECTOR
       0A07  _ALIGNMENT_CHECK
       0A13  _PROCESS_ALIGNMENT_CHECK
       0A4F  _PROCESS_ALIGNMENT_CHECK2
       0A8B  _PROCESS_SAMPLE12_COMPARE
       0ACC  _PROCESS_SAMPLE34_COMPARE
       0B0D  _PROCESS_SAMPLE56_COMPARE
       0B4E  _PROCESS_SAMPLE78_COMPARE
       0B8F  _PROCESS_GROUP_COMPARE1
       0B9F  _PROCESS_GROUP_COMPARE2
       0BAF  _PROCESS_HD_SD_COMPARE
       0BC5  _Audio1_Detect
       0BE6  _PROCESS_AUDIO1_DETECT
       0BEB  _Audio2_Detect
       0C0C  _PROCESS_AUDIO2_DETECT
       0C11  _Audio3_Detect
       0C32  _PROCESS_AUDIO3_DETECT
       0C37  _Audio4_Detect
       0C58  _PROCESS_AUDIO4_DETECT
       0C5D  _COMPARE_AUDIO1_AUDIO2
       0C7C  _COMPARE_AUDIO3_AUDIO4
       0C9B  _COMPARE_AUDIO5_AUDIO6
       0CBA  _COMPARE_AUDIO7_AUDIO8
       0CD9  _PROCESS_AUDIO_INFORMATION
       0D4D  _SAMPLE_COUNT
       0D58  _SAMPLE_COMPARE
       0D6C  _TRANSLATE_INPUT
       0D82  _DEBOUNCE_INPUT
       0D9F  _TRANSLATE_ERROR2
       0DBE  _DEBOUNCE_ERROR2
       0DDB  _TRANSLATE_ERROR3
       0DFA  _DEBOUNCE_ERROR3
       0E17  _TRANSLATE_ERROR4
       0E36  _DEBOUNCE_ERROR4
       0E53  _TRANSLATE_ERROR2_2
       0E72  _DEBOUNCE_ERROR2_2
       0E8F  _TRANSLATE_ERROR2_3
       0EAE  _DEBOUNCE_ERROR2_3
       0ECB  _TRANSLATE_ERROR2_4
       0EEA  _DEBOUNCE_ERROR2_4
       0F07  _PROCESS_DIP_SWITCHES
       0F78  _PROCESS_AUDIO_FORMAT
       1001  _PARAMETER_UPDATE
       10BC  _DATA_SETUP
       132B  _CAN_TX_TIMER
       184E  _DASHBOARD_RESPONSE_SETUP
       26A6  _can_rx_isr
       27AF  _CANRX
       2885  _getMessageCrc
       28B7  _CANreset
       2ADD  _CANinit
       2AFC  _MultiFrameMessageTransmission
       2CE0  _CANTX
       2DCC  _CANTX_BUFFER_CHECK
       2E07  _CAN_FUNCTIONS
       2E14  empy16s
       2E24  pop_xgset003C
       2E29  pop_xgset30FC
       2E32  pop_xgsetF0FC
       2E3D  push_xgsetF0FC
       2E3F  push_xgset30FC
       2E41  push_xgset00FC
       2E43  push_xgset003C
       2E48  push_xgset300C
       2E4D  pop_xgset300C
       2E52  push_xgsetF000
       2E57  pop_xgsetF000
       2E5C  push_xgsetF00C
       2E63  pop_xgsetF00C
       2E6A  push_xgset303C
       2E71  pop_xgset303C
       2E78  push_lset
       2E8F  pop_lset
       2EA6  lsl16
       2EAD  asgnblk
       2EC5  _EEPROMread_extIO
       2ECA  _EEPROMwrite_extIO
       2EDB  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   036C =    876. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  __data_start
       0100  _no_lock_counter
       0102  _audio_leds_on
       0103  _metadata_counter
       0105  _format_alternate
       0106  _mod_address
       0107  _slot_address
       0108  _pslot_address
       0109  _ad_result
       010B  _ad_flag
       010C  _ad_counter
       010E  _counter
       010F  _pALTERA13
       0110  _rc_byp
       0111  _smpte
       0112  _sd_hd
       0113  _lock60
       0114  _group_sel1
       0115  _group_sel2
       0116  _uart0_pntr
       0118  _DIP_SWITCH
       0119  _AUDIO_INFORMATION
       011A  _ERROR_CHECK3
       011B  _ERROR_CHECK4
       011C  _ERROR_CHECK5
       011D  _ERROR_CHECK6
       011E  _ERROR1
       011F  _ERROR2
       0120  _ERROR3
       0121  _ERROR4
       0122  _ERROR5
       0123  _ERROR6
       0124  _ERROR_CHECK2_3
       0125  _ERROR_CHECK2_4
       0126  _ERROR_CHECK2_5
       0127  _ERROR_CHECK2_6
       0128  _ERROR2_1
       0129  _ERROR2_2
       012A  _ERROR2_3
       012B  _ERROR2_4
       012C  _ERROR2_5
       012D  _ERROR2_6
       012E  _RESET1
       012F  _RESET2
       0130  _RESET3
       0131  _RESET4
       0132  _RESET2_1
       0133  _RESET2_2
       0134  _RESET2_3
       0135  _RESET2_4
       0136  _CD
       0137  _AUDIO1
       0138  _AUDIO2
       0139  _AUDIO3
       013A  _AUDIO4
       013B  _previous_group_sel1
       013C  _reset_enable
       013D  _previous_group_sel2
       013E  _reset_enable1
       013F  _dolby_upper
       0140  _dolby_lower
       0141  _cat_input1
       0142  _cat_input2
       0143  _DD_located
       0144  _E_located
       0145  _pod31_mode
       0146  _auto_swap
       0147  _dolby_off_110
       0148  _compressed_set2
       0149  _Dolby_card_installed
       014A  _psdi_format
       014B  _paes1_lock
       014C  _paes2_lock
       014D  _paes3_lock
       014E  _paes4_lock
       014F  _board_revision
       0150  _MenuName_Message
       015E  _MenuName1_Message
       0170  _MenuName0_Message
       0180  _Menu2OID_Message
       018C  _Menu1OID_Message
       019C  _Menu0OID_Message
       01A8  _MenuSet_Message
       01B3  _MenuSet1_Message
       01BF  _ParamOIDS_Message
       01DF  _ParamProductName_Message
       01EA  _ParamManuName_Message
       0200  _ParamBoardRev_Message
       020A  _ParamSoftwareRev_Message
       0213  _ParameterProduct_Message
       0228  _ParameterManu_Message
       0242  _ParameterBoard_Message
       0259  _ParameterSoftware_Message
       0273  _Parameter1_Message
       02A3  _Parameter2_Message
       02D5  _Parameter3_Message
       0307  _Parameter4_Message
       0339  _Parameter5_Message
       036B  _Parameter10_Message
       039E  _Parameter6_Message
       03C5  _Parameter7_Message
       03F7  _Parameter8_Message
       0429  _Parameter9_Message
       0458  _parameter_change
       0459  _parameter_refresh
       045A  _parameter_tx_complete
       045B  _allow_tx
       045C  _command_response
       045D  _initial_start
       045E  _time_elasped
       0462  _timer_constant
       0466  _message_index
       0467  _MOB_test_index
       0468  _canbus_status
       0469  _reboot_device
       046A  _pointer_index
       046B  _MOB_buffer_free
       046C  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   046C   027B =    635. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       046C  __bss_start
       046C  _aes4_lock
       046D  _aes3_lock
       046E  _aes2_lock
       046F  _aes1_lock
       0470  _sdi_format
       0471  _ParamManuName
       0475  _ParamSoftwareRev
       0479  _ParamBoardRev
       047D  _ParamProductName
       0481  _ParameterManu
       0485  _ParameterSoftware
       0489  _ParameterBoard
       048D  _ParameterProduct
       0491  _MenuName1
       0495  _MenuName0
       0499  _MenuName
       049D  _MenuSet1
       04A1  _MenuSet
       04A5  _Menu2OID
       04A9  _Menu1OID
       04AD  _Menu0OID
       04B1  _ParamOIDS
       04B5  _Parameter10
       04B9  _Parameter9
       04BD  _Parameter8
       04C1  _Parameter7
       04C5  _Parameter6
       04C9  _Parameter5
       04CD  _Parameter4
       04D1  _Parameter3
       04D5  _Parameter2
       04D9  _Parameter1
       04DD  _pauto_swap
       04DE  _ppod31_mode
       04DF  _pgroup_sel2
       04E0  _pgroup_sel1
       04E1  _pDolby_card_installed
       04E2  _aes4_led
       04E3  _aes3_led
       04E4  _aes2_led
       04E5  _aes1_led
       04E6  _os
       04E7  _audio2
       04E8  _audio1
       04E9  _reset_counter1
       04EA  _reset_counter
       04EB  _previous_sd_hd
       04EC  _error2_4_counter
       04EE  _error2_3_counter
       04F0  _error2_2_counter
       04F2  _error4_counter
       04F4  _error3_counter
       04F6  _error2_counter
       04F8  _switch2_4_counter
       04FA  _switch2_3_counter
       04FC  _switch2_2_counter
       04FE  _switch2_1_counter
       0500  _switch4_counter
       0502  _switch3_counter
       0504  _switch2_counter
       0506  _switch1_counter
       0508  _switch2_4
       0509  _switch2_3
       050A  _switch2_2
       050B  _switch2_1
       050C  _release2_4
       050D  _release2_3
       050E  _release2_2
       050F  _release2_1
       0510  _switch4
       0511  _switch3
       0512  _switch2
       0513  _switch1
       0514  _release4
       0515  _release3
       0516  _release2
       0517  _release1
       0518  _RESET_VECTOR1
       0519  _RESET_VECTOR
       051A  _uart0_rx
       0524  _ALTERA18
       0525  _ALTERA17
       0526  _ALTERA16
       0527  _ALTERA15
       0528  _ALTERA14
       0529  _ALTERA13
       052A  _ALTERA12
       052B  _ALTERA11
       052C  _ALTERA10
       052D  _ALTERA9
       052E  _ALTERA8
       052F  _ALTERA7
       0530  _ALTERA6
       0531  _ALTERA5
       0532  _ALTERA4
       0533  _ALTERA3
       0534  _ALTERA2
       0535  _ALTERA1
       0536  _MOb_buffer
       0617  _canbus_status_page_hold
       0618  _MOB_test_buffer
       067C  _message_test_buffer
       06E0  _mob_temp
       06E1  _frame_count
       06E2  _flags
       06E3  _length
       06E4  _message_type_response
       06E5  _message_type
       06E6  _destination_address
       06E7  __bss_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   004C =     76. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\iccv7avr\lib\crtatmega.o	[ crtatmega.s ]
v100w.o	[ v100w.c ]
ADC.o	[ ADC.c ]
altera.o	[ altera.c ]
eeprom.o	[ eeprom.c ]
M6202A.o	[ M6202A.c ]
CAN_mod.o	[ CAN_mod.c ]
<library>	[ emul16s.s, gpop2.s, gpop4.s, gpop5.s, gpush.s, gpushx.s, gpushy.s, gpushz.s, gpusha.s, lpush.s, lsl16.s ]
[ struct.s, eepromrm169.s, eepromwm169.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

