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
                           idata   0294   065C =   1628. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0294  __idata_start
       08F0  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   08F0   2E9A =  11930. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0478  __start
       0478  __text_start
       0498  _exit
       0499  _adc_init
       04A4  _AD_CONVERTER_RESULT
       04CD  _AD_CONVERTER_SETUP
       0501  _ADDRESS_TABLE
       05E7  _can_rx_isr
       06E8  _CANRX
       07BE  _getMessageCrc
       07F0  _CANreset
       09F6  _CANinit
       0A15  _MultiFrameMessageTransmission
       0B20  _CANTX
       0BF3  _CANTX_BUFFER_CHECK
       0C06  _CAN_FUNCTIONS
       0C13  _EEPROM_initialization
       0C17  _SAVE_DATA
       0C27  _READ_BOARD_ISSUE
       0C39  _READ_GS2975_STATUS
       0C4B  _PROCESS_SDI_LOCK_STATUS
       0C98  _PARAMETER_UPDATE
       0CE4  _DATA_SETUP
       10E1  _CAN_TX_TIMER
       123A  _DASHBOARD_RESPONSE_SETUP
       1A17  _wait
       1A1F  _port_init
       1A39  _watchdog_init
       1A3E  _initialization
       1A57  _DATA_INITIALIZATION
       1A63  _INVERT_DATA
       1A6F  _MIRROR
       1A9D  _NO_LOCK_CHIRP
       1AC7  _main
       1B0E  empy16s
       1B1E  pop_xgset003C
       1B23  pop_xgsetF0FC
       1B2E  push_xgsetF0FC
       1B30  push_xgset30FC
       1B32  push_xgset00FC
       1B34  push_xgset003C
       1B39  push_xgset300C
       1B3E  pop_xgset300C
       1B43  push_xgsetF000
       1B48  pop_xgsetF000
       1B4D  push_xgsetF00C
       1B54  pop_xgsetF00C
       1B5B  push_xgset303C
       1B62  pop_xgset303C
       1B69  push_lset
       1B80  pop_lset
       1B97  asgnblk
       1BAF  _EEPROMread_extIO
       1BB4  _EEPROMwrite_extIO
       1BC5  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   065C =   1628. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  __data_start
       0100  _ad_result
       0102  _ad_flag
       0103  _ad_counter
       0105  _counter
       0106  _allow_tx
       0107  _command_response
       0108  _initial_start
       0109  _time_elasped
       010D  _timer_constant
       0111  _message_index
       0112  _canbus_status
       0113  _reboot_device
       0114  _pointer_index
       0115  _rc_byp
       0116  _smpte
       0117  _sd_hd
       0118  _lock60
       0119  _uart0_pntr
       011B  _DIP_SWITCH
       011C  _AUDIO_INFORMATION
       011D  _ERROR_CHECK3
       011E  _ERROR_CHECK4
       011F  _ERROR_CHECK5
       0120  _ERROR_CHECK6
       0121  _ERROR1
       0122  _ERROR2
       0123  _ERROR3
       0124  _ERROR4
       0125  _ERROR5
       0126  _ERROR6
       0127  _ERROR_CHECK2_3
       0128  _ERROR_CHECK2_4
       0129  _ERROR_CHECK2_5
       012A  _ERROR_CHECK2_6
       012B  _ERROR2_1
       012C  _ERROR2_2
       012D  _ERROR2_3
       012E  _ERROR2_4
       012F  _ERROR2_5
       0130  _ERROR2_6
       0131  _RESET1
       0132  _RESET2
       0133  _RESET3
       0134  _RESET4
       0135  _RESET2_1
       0136  _RESET2_2
       0137  _RESET2_3
       0138  _RESET2_4
       0139  _CD
       013A  _AUDIO1
       013B  _AUDIO2
       013C  _AUDIO3
       013D  _AUDIO4
       013E  _previous_group_sel1
       013F  _reset_enable
       0140  _previous_group_sel2
       0141  _reset_enable1
       0142  _dolby_upper
       0143  _dolby_lower
       0144  _DD_located
       0145  _E_located
       0146  _pod31_mode
       0147  _auto_swap
       0148  _dolby_off_110
       0149  _compressed_set2
       014A  _Dolby_card_installed
       014B  _psdi_format
       014C  _paes1_lock
       014D  _paes2_lock
       014E  _paes3_lock
       014F  _paes4_lock
       0150  _poutput1
       0151  _poutput2
       0152  _ss
       0153  _los
       0154  _signal_status_change
       0155  _board_revision
       0156  _MenuName_Message
       0164  _MenuName1_Message
       0176  _MenuName0_Message
       0186  _Menu2OID_Message
       018E  _Menu1OID_Message
       0198  _Menu0OID_Message
       01A8  _MenuName2_Message
       01BD  _MenuName3_Message
       01D4  _Menu3OID_Message
       01DC  _Menu4OID_Message
       01E6  _MenuSet_Message
       01F1  _MenuSet1_Message
       01FD  _ParamOIDS_Message
       0213  _ParamProductName_Message
       021E  _ParamName_Message
       024C  _ParamManuName_Message
       0262  _ParamBoardRev_Message
       026C  _ParamSoftwareRev_Message
       0275  _ParamWebsite_Message
       028B  _ParameterWebsite_Message
       02A0  _ParameterProduct_Message
       02B5  _ParameterName_Message
       02C7  _ParameterManu_Message
       02E1  _ParameterBoard_Message
       02F8  _ParameterSoftware_Message
       0312  _Parameter21_Message
       0342  _Parameter22_Message
       038C  _Parameter24_Message
       03BE  _Parameter23_Message
       0420  _Parameter25_Message
       0482  _Parameter26_Message
       04B5  _Parameter2A_Message
       04EF  _Parameter27_Message
       0530  _Parameter28_Message
       055E  _Parameter29_Message
       0589  _Parameter31_Message
       05B1  _Parameter32_Message
       05E6  _Parameter33_Message
       0620  _Parameter34_Message
       0647  _Parameter35_Message
       0666  _Parameter36_Message
       06B2  _Parameter37_Message
       06EC  _Parameter38_Message
       071A  _Parameter39_Message
       074F  _parameter_change
       0750  _parameter_refresh
       0751  _parameter_tx_complete
       0752  _no_lock_counter
       0754  _audio_leds_on
       0755  _metadata_counter
       0757  _mod_address
       0758  _slot_address
       0759  _pslot_address
       075A  _output1
       075B  _output2
       075C  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   075C   0241 =    577. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       075C  __bss_start
       075C  _MOb_buffer
       082E  _canbus_status_page_hold
       082F  _message_test_buffer
       0893  _mob_temp
       0894  _frame_count
       0895  _flags
       0896  _length
       0897  _message_type_response
       0898  _message_type
       0899  _destination_address
       089A  _ParameterWebsite
       089E  _ParamWebsite
       08A2  _ParameterName
       08A6  _ParamName
       08AA  _ParamManuName
       08AE  _ParamSoftwareRev
       08B2  _ParamBoardRev
       08B6  _ParamProductName
       08BA  _ParameterManu
       08BE  _ParameterSoftware
       08C2  _ParameterBoard
       08C6  _ParameterProduct
       08CA  _MenuName3
       08CE  _MenuName2
       08D2  _MenuName1
       08D6  _MenuName0
       08DA  _MenuName
       08DE  _MenuSet2
       08E2  _MenuSet1
       08E6  _MenuSet
       08EA  _Menu4OID
       08EE  _Menu3OID
       08F2  _Menu2OID
       08F6  _Menu1OID
       08FA  _Menu0OID
       08FE  _ParamOIDS
       0902  _Parameter38
       0906  _Parameter39
       090A  _Parameter37
       090E  _Parameter36
       0912  _Parameter35
       0916  _Parameter34
       091A  _Parameter33
       091E  _Parameter32
       0922  _Parameter31
       0926  _Parameter2A
       092A  _Parameter29
       092E  _Parameter28
       0932  _Parameter27
       0936  _Parameter26
       093A  _Parameter25
       093E  _Parameter24
       0942  _Parameter23
       0946  _Parameter22
       094A  _Parameter21
       094E  _pss
       094F  _pauto_swap
       0950  _ppod31_mode
       0951  _pgroup_sel2
       0952  _pgroup_sel1
       0953  _pDolby_card_installed
       0954  _aes4_led
       0955  _aes3_led
       0956  _aes2_led
       0957  _aes1_led
       0958  _cat_input2
       0959  _cat_input1
       095A  _os
       095B  _audio2
       095C  _audio1
       095D  _reset_counter1
       095E  _reset_counter
       095F  _previous_sd_hd
       0960  _error2_4_counter
       0962  _error2_3_counter
       0964  _error2_2_counter
       0966  _error4_counter
       0968  _error3_counter
       096A  _error2_counter
       096C  _switch2_4_counter
       096E  _switch2_3_counter
       0970  _switch2_2_counter
       0972  _switch2_1_counter
       0974  _switch4_counter
       0976  _switch3_counter
       0978  _switch2_counter
       097A  _switch1_counter
       097C  _switch2_4
       097D  _switch2_3
       097E  _switch2_2
       097F  _switch2_1
       0980  _release2_4
       0981  _release2_3
       0982  _release2_2
       0983  _release2_1
       0984  _switch4
       0985  _switch3
       0986  _switch2
       0987  _switch1
       0988  _release4
       0989  _release3
       098A  _release2
       098B  _release1
       098C  _RESET_VECTOR1
       098D  _RESET_VECTOR
       098E  _uart0_rx
       0998  _aes4_lock
       0999  _aes3_lock
       099A  _aes2_lock
       099B  _aes1_lock
       099C  _sdi_format
       099D  __bss_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   004C =     76. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\iccv7avr\lib\crtatmega.o	[ crtatmega.s ]
ADC.o	[ ADC.c ]
CAN.o	[ CAN.c ]
eeprom.o	[ eeprom.c ]
M6203A.o	[ M6203A.c ]
v100w.o	[ v100w.c ]
<library>	[ emul16s.s, gpop2.s, gpop5.s, gpush.s, gpushx.s, gpushy.s, gpushz.s, gpusha.s, lpush.s, struct.s, eepromrm169.s ]
[ eepromwm169.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

