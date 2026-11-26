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
                           idata   0294   0365 =    869. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0294  __idata_start
       05F9  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   05FA   2D8A =  11658. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       02FD  __start
       02FD  __text_start
       031D  _exit
       031E  _wait
       0326  _port_init
       033F  _watchdog_init
       0344  _initialization
       035D  _DATA_INITIALIZATION
       0369  _INVERT_DATA
       0375  _MIRROR
       03A3  _NO_LOCK_CHIRP
       03CD  _main
       0414  _EEPROM_initialization
       0418  _SAVE_DATA
       0428  _READ_BOARD_ISSUE
       043A  _adc_init
       0445  _AD_CONVERTER_RESULT
       046E  _AD_CONVERTER_SETUP
       04A2  _ADDRESS_TABLE
       0588  _can_rx_isr
       0689  _CANRX
       075F  _getMessageCrc
       0791  _CANreset
       0997  _CANinit
       09B6  _MultiFrameMessageTransmission
       0AC1  _CANTX
       0B94  _CANTX_BUFFER_CHECK
       0BA7  _CAN_FUNCTIONS
       0BB4  _READ_GS2975_STATUS
       0BC6  _PROCESS_SDI_LOCK_STATUS
       0C27  _PARAMETER_UPDATE
       0C84  _DATA_SETUP
       0EF3  _CAN_TX_TIMER
       107D  _DASHBOARD_RESPONSE_SETUP
       190B  empy16s
       191B  pop_xgset003C
       1920  pop_xgsetF0FC
       192B  push_xgsetF0FC
       192D  push_xgset30FC
       192F  push_xgset00FC
       1931  push_xgset003C
       1936  push_xgset300C
       193B  pop_xgset300C
       1940  push_xgsetF000
       1945  pop_xgsetF000
       194A  push_xgsetF00C
       1951  pop_xgsetF00C
       1958  push_xgset303C
       195F  pop_xgset303C
       1966  push_lset
       197D  pop_lset
       1994  asgnblk
       19AC  _EEPROMread_extIO
       19B1  _EEPROMwrite_extIO
       19C2  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0365 =    869. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  __data_start
       0100  _no_lock_counter
       0102  _audio_leds_on
       0103  _metadata_counter
       0105  _mod_address
       0106  _slot_address
       0107  _pslot_address
       0108  _output1
       0109  _output2
       010A  _ad_result
       010C  _ad_flag
       010D  _ad_counter
       010F  _counter
       0110  _allow_tx
       0111  _command_response
       0112  _initial_start
       0113  _time_elasped
       0117  _timer_constant
       011B  _message_index
       011C  _canbus_status
       011D  _reboot_device
       011E  _pointer_index
       011F  _rc_byp
       0120  _smpte
       0121  _sd_hd
       0122  _lock60
       0123  _uart0_pntr
       0125  _DIP_SWITCH
       0126  _AUDIO_INFORMATION
       0127  _ERROR_CHECK3
       0128  _ERROR_CHECK4
       0129  _ERROR_CHECK5
       012A  _ERROR_CHECK6
       012B  _ERROR1
       012C  _ERROR2
       012D  _ERROR3
       012E  _ERROR4
       012F  _ERROR5
       0130  _ERROR6
       0131  _ERROR_CHECK2_3
       0132  _ERROR_CHECK2_4
       0133  _ERROR_CHECK2_5
       0134  _ERROR_CHECK2_6
       0135  _ERROR2_1
       0136  _ERROR2_2
       0137  _ERROR2_3
       0138  _ERROR2_4
       0139  _ERROR2_5
       013A  _ERROR2_6
       013B  _RESET1
       013C  _RESET2
       013D  _RESET3
       013E  _RESET4
       013F  _RESET2_1
       0140  _RESET2_2
       0141  _RESET2_3
       0142  _RESET2_4
       0143  _CD
       0144  _AUDIO1
       0145  _AUDIO2
       0146  _AUDIO3
       0147  _AUDIO4
       0148  _previous_group_sel1
       0149  _reset_enable
       014A  _previous_group_sel2
       014B  _reset_enable1
       014C  _dolby_upper
       014D  _dolby_lower
       014E  _DD_located
       014F  _E_located
       0150  _pod31_mode
       0151  _auto_swap
       0152  _dolby_off_110
       0153  _compressed_set2
       0154  _Dolby_card_installed
       0155  _psdi_format
       0156  _paes1_lock
       0157  _paes2_lock
       0158  _paes3_lock
       0159  _paes4_lock
       015A  _poutput1
       015B  _poutput2
       015C  _ss
       015D  _los
       015E  _board_revision
       015F  _MenuName_Message
       016D  _MenuName1_Message
       017F  _MenuName0_Message
       018F  _Menu2OID_Message
       0197  _Menu1OID_Message
       019F  _Menu0OID_Message
       01AB  _MenuSet_Message
       01B6  _MenuSet1_Message
       01C2  _ParamOIDS_Message
       01DA  _ParamProductName_Message
       01E5  _ParamManuName_Message
       01FB  _ParamBoardRev_Message
       0205  _ParamSoftwareRev_Message
       020E  _ParameterProduct_Message
       0223  _ParameterManu_Message
       023D  _ParameterBoard_Message
       0254  _ParameterSoftware_Message
       026E  _Parameter1_Message
       029E  _Parameter2_Message
       02E8  _Parameter3_Message
       031A  _Parameter4_Message
       034C  _Parameter5_Message
       037E  _Parameter10_Message
       03B1  _Parameter6_Message
       03D9  _Parameter7_Message
       0401  _Parameter8_Message
       0433  _Parameter9_Message
       0462  _parameter_change
       0463  _parameter_refresh
       0464  _parameter_tx_complete
       0465  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0465   01F9 =    505. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0465  __bss_start
       0465  _aes4_lock
       0466  _aes3_lock
       0467  _aes2_lock
       0468  _aes1_lock
       0469  _sdi_format
       046A  _MOb_buffer
       053C  _canbus_status_page_hold
       053D  _message_test_buffer
       05A1  _mob_temp
       05A2  _frame_count
       05A3  _flags
       05A4  _length
       05A5  _message_type_response
       05A6  _message_type
       05A7  _destination_address
       05A8  _ParamManuName
       05AC  _ParamSoftwareRev
       05B0  _ParamBoardRev
       05B4  _ParamProductName
       05B8  _ParameterManu
       05BC  _ParameterSoftware
       05C0  _ParameterBoard
       05C4  _ParameterProduct
       05C8  _MenuName1
       05CC  _MenuName0
       05D0  _MenuName
       05D4  _MenuSet1
       05D8  _MenuSet
       05DC  _Menu2OID
       05E0  _Menu1OID
       05E4  _Menu0OID
       05E8  _ParamOIDS
       05EC  _Parameter10
       05F0  _Parameter9
       05F4  _Parameter8
       05F8  _Parameter7
       05FC  _Parameter6
       0600  _Parameter5
       0604  _Parameter4
       0608  _Parameter3
       060C  _Parameter2
       0610  _Parameter1
       0614  _pss
       0615  _pauto_swap
       0616  _ppod31_mode
       0617  _pgroup_sel2
       0618  _pgroup_sel1
       0619  _pDolby_card_installed
       061A  _aes4_led
       061B  _aes3_led
       061C  _aes2_led
       061D  _aes1_led
       061E  _cat_input2
       061F  _cat_input1
       0620  _os
       0621  _audio2
       0622  _audio1
       0623  _reset_counter1
       0624  _reset_counter
       0625  _previous_sd_hd
       0626  _error2_4_counter
       0628  _error2_3_counter
       062A  _error2_2_counter
       062C  _error4_counter
       062E  _error3_counter
       0630  _error2_counter
       0632  _switch2_4_counter
       0634  _switch2_3_counter
       0636  _switch2_2_counter
       0638  _switch2_1_counter
       063A  _switch4_counter
       063C  _switch3_counter
       063E  _switch2_counter
       0640  _switch1_counter
       0642  _switch2_4
       0643  _switch2_3
       0644  _switch2_2
       0645  _switch2_1
       0646  _release2_4
       0647  _release2_3
       0648  _release2_2
       0649  _release2_1
       064A  _switch4
       064B  _switch3
       064C  _switch2
       064D  _switch1
       064E  _release4
       064F  _release3
       0650  _release2
       0651  _release1
       0652  _RESET_VECTOR1
       0653  _RESET_VECTOR
       0654  _uart0_rx
       065E  __bss_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   004C =     76. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\iccv7avr\lib\crtatmega.o	[ crtatmega.s ]
v100w.o	[ v100w.c ]
eeprom.o	[ eeprom.c ]
ADC.o	[ ADC.c ]
CAN.o	[ CAN.c ]
M6203A.o	[ M6203A.c ]
<library>	[ emul16s.s, gpop2.s, gpop5.s, gpush.s, gpushx.s, gpushy.s, gpushz.s, gpusha.s, lpush.s, struct.s, eepromrm169.s ]
[ eepromwm169.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

