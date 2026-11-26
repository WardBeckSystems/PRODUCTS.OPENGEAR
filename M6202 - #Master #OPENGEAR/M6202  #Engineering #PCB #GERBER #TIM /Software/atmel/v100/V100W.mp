NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                        func_lit   0094   002C =     44. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0094  __func_lit_start
       00C0  __func_lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             lit   00C0   0747 =   1863. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       00C0  __lit_start
       00C0  _crcTable
       02C0  _MenuName_Message
       02CE  _MenuName1_Message
       02E0  _MenuName0_Message
       02F0  _Menu2OID_Message
       02FC  _Menu1OID_Message
       030E  _Menu3OID_Message
       031C  _MenuSet_Message
       0327  _MenuSet1_Message
       0333  _ParamOIDS_Message
       0359  _ParamManuName_Message
       036F  _Menu0OID_Message
       037D  _ParamProductName_Message
       0388  _ParamName_Message
       03B0  _ParamWebsite_Message
       03C6  _ParameterWebsite_Message
       03DB  _ParameterProduct_Message
       03F0  _ParameterName_Message
       0402  _ParameterManu_Message
       041C  _ParameterSoftware_Message
       0436  _Parameter21_Message
       04AC  _Parameter22_Message
       04DC  _Parameter23_Message
       0535  _Parameter24_Message
       058E  _Parameter25_Message
       05E7  _Parameter26_Message
       0640  _Parameter27_Message
       0672  _Parameter31_Message
       0691  _Parameter32_Message
       076C  _Parameter33_Message
       079F  _Parameter34_Message
       07D2  _Parameter35_Message
       0807  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   0807   0157 =    343. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0807  __idata_start
       095E  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   095E   72A6 =  29350. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       04AF  __start
       04AF  __text_start
       04D1  _exit
       04D2  _port_init
       04EA  _watchdog_init
       04EF  _initialization
       0508  _DATA_INITIALIZATION
       0516  _NO_LOCK_CHIRP
       0540  _METADATA_CHIRP
       0564  _REFRESH_LEDS
       06EB  _main
       08BE  _adc_init
       08C9  _AD_CONVERTER_RESULT
       08F2  _AD_CONVERTER_SETUP
       0926  _ADDRESS_TABLE
       0A0A  _ALTERA_RESET
       0A14  _write_data
       0A25  _read_data
       0A35  _read_data1
       0A45  _read_data2
       0A55  _ALTERA_read_write
       0A6D  _ALTERA_read
       0ABF  _ALTERA_read_write_data
       0ADB  _EEPROM_initialization
       0ADF  _SAVE_DATA
       0AF0  _READ_BOARD_ISSUE
       0B03  _RESET_DOLBY
       0B26  _DOLBY_DECODER_STATUS
       0B30  _DOLBY_INITIALIZATION
       0B43  _ALTERA_write
       0BC0  _READ_GS1560_STATUS
       0BD1  _PROCESS_SDI_LOCK_STATUS
       0BF8  _PROCESS_HD_SD_CONTROL
       0C02  _ALTERA_IN_NORMAL_OPERATION
       0C04  _ALTERA_IN_RESET
       0C06  _CD_DETECTED_ALTERA_IN_NORMAL_OPERATION
       0C08  _CD_NOT_DETECTED_ALTERA_IN_RESET
       0C0A  _RESET_VECTOR_init
       0C0E  _TRANSLATE_RESET_VECTOR
       0C44  _TRANSLATE_RESET_VECTOR1
       0C7A  _CONFIGURE_ALTERA
       0C81  _PROCESS_RESET_VECTOR
       0C88  _ALIGNMENT_CHECK
       0C92  _PROCESS_ALIGNMENT_CHECK
       0CCE  _PROCESS_ALIGNMENT_CHECK2
       0D0A  _PROCESS_SAMPLE12_COMPARE
       0D4B  _PROCESS_SAMPLE34_COMPARE
       0D8C  _PROCESS_SAMPLE56_COMPARE
       0DCD  _PROCESS_SAMPLE78_COMPARE
       0E0E  _PROCESS_GROUP_COMPARE1
       0E1E  _PROCESS_GROUP_COMPARE2
       0E2E  _PROCESS_HD_SD_COMPARE
       0E44  _Audio1_Detect
       0E66  _PROCESS_AUDIO1_DETECT
       0E6B  _Audio2_Detect
       0E8D  _PROCESS_AUDIO2_DETECT
       0E92  _Audio3_Detect
       0EB4  _PROCESS_AUDIO3_DETECT
       0EB9  _Audio4_Detect
       0EDB  _PROCESS_AUDIO4_DETECT
       0EE0  _COMPARE_AUDIO1_AUDIO2
       0EFF  _COMPARE_AUDIO3_AUDIO4
       0F1E  _COMPARE_AUDIO5_AUDIO6
       0F3D  _COMPARE_AUDIO7_AUDIO8
       0F5C  _PROCESS_AUDIO_INFORMATION
       0FD0  _SAMPLE_COUNT
       0FD9  _SAMPLE_COMPARE
       0FEE  _TRANSLATE_INPUT
       1004  _DEBOUNCE_INPUT
       1021  _TRANSLATE_ERROR2
       103E  _DEBOUNCE_ERROR2
       105B  _TRANSLATE_ERROR3
       1078  _DEBOUNCE_ERROR3
       1095  _TRANSLATE_ERROR4
       10B2  _DEBOUNCE_ERROR4
       10CF  _TRANSLATE_ERROR2_2
       10EC  _DEBOUNCE_ERROR2_2
       1109  _TRANSLATE_ERROR2_3
       1126  _DEBOUNCE_ERROR2_3
       1143  _TRANSLATE_ERROR2_4
       1160  _DEBOUNCE_ERROR2_4
       117D  _PROCESS_DIP_SWITCHES
       11E9  _PROCESS_AUDIO_FORMAT
       1270  _timer0_init
       127E  _timer0_ovf_isr
       12EA  _timer1_init
       130D  _timer1_ovf_isr
       13D7  _can_rx_isr
       1673  _CANRX
       176C  _getMessageCrc
       1799  _getMessageCrc1
       17C6  _CANreset
       194D  _CANinit
       196D  _MultiFrameMessageTransmission
       1BBC  _MultiFrameMessageTransmission1
       1DA7  _CANTX
       1EAD  _CANTX_BUFFER_CHECK
       1F07  _MOB_ERROR_CHECKER
       1F2F  _STANDBY_MODE
       1F35  _ENABLE_MODE
       1F54  _CAN_FUNCTIONS
       1F6F  _PARAMETER_UPDATE
       2041  _DATA_SETUP
       2323  _CAN_TX_TIMER
       292C  _DASHBOARD_RESPONSE_SETUP
       3CFD  _SAVE_INFORMATION_EEPROM
       3D1B  _RESTORE_INFORMATION_EEPROM
       3D41  _wait
       3D49  _INVERT_DATA
       3D55  _MIRROR
       3D81  pop_xgset30FC
       3D8A  push_xgsetF0FC
       3D8C  push_xgset30FC
       3D8E  push_xgset00FC
       3D90  push_xgset003C
       3D95  push_xgset300C
       3D9A  pop_xgset300C
       3D9F  push_xgsetF00C
       3DA6  pop_xgsetF00C
       3DAD  push_xgset303C
       3DB4  pop_xgset303C
       3DBB  push_xgsetF03C
       3DC4  pop_xgsetF03C
       3DCD  lsl16
       3DD4  asgnblk
       3DEC  _EEPROMread_extIO
       3DF3  _EEPROMwrite_extIO
       3E02  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0157 =    343. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  _no_lock_counter
       0100  __data_start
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
       0110  _reset_552
       0111  _Dolby_card_installed
       0112  _Dolby_card_status
       0113  _dolby_counter
       0114  _pDolby_card_installed
       0115  _dialnorm_enable
       0116  _pdialnorm_enable
       0117  _dialnorm_settings
       0118  _prologic_disable
       0119  _dip_switch_enabled
       011A  _rc_byp
       011B  _smpte
       011C  _sd_hd
       011D  _lock60
       011E  _group_sel1
       011F  _group_sel2
       0120  _uart0_pntr
       0122  _DIP_SWITCH
       0123  _AUDIO_INFORMATION
       0124  _ERROR_CHECK3
       0125  _ERROR_CHECK4
       0126  _ERROR_CHECK5
       0127  _ERROR_CHECK6
       0128  _ERROR1
       0129  _ERROR2
       012A  _ERROR3
       012B  _ERROR4
       012C  _ERROR5
       012D  _ERROR6
       012E  _ERROR_CHECK2_3
       012F  _ERROR_CHECK2_4
       0130  _ERROR_CHECK2_5
       0131  _ERROR_CHECK2_6
       0132  _ERROR2_1
       0133  _ERROR2_2
       0134  _ERROR2_3
       0135  _ERROR2_4
       0136  _ERROR2_5
       0137  _ERROR2_6
       0138  _RESET1
       0139  _RESET2
       013A  _RESET3
       013B  _RESET4
       013C  _RESET2_1
       013D  _RESET2_2
       013E  _RESET2_3
       013F  _RESET2_4
       0140  _CD
       0141  _AUDIO1
       0142  _AUDIO2
       0143  _AUDIO3
       0144  _AUDIO4
       0145  _previous_group_sel1
       0146  _reset_enable
       0147  _previous_group_sel2
       0148  _reset_enable1
       0149  _dolby_upper
       014A  _dolby_lower
       014B  _cat_input1
       014C  _cat_input2
       014D  _DD_located
       014E  _E_located
       014F  _dolby_off_110
       0150  _compressed_set2
       0151  _board_revision
       0152  _parameter_change
       0153  _parameter_refresh
       0154  _parameter_tx_complete
       0155  _destination_address
       0156  _message_type
       0157  _message_type_response
       0158  _length
       0159  _flags
       015A  _frame_count
       015B  _mob_temp
       015C  _allow_tx
       015D  _completed_CAN_tx
       015E  _command_response
       015F  _start_parameter_dump
       0160  _time_elasped
       0164  _timer_constant
       0168  _message_index
       0169  _MOB_test_buffer
       01CD  _MOB_test_index
       01CE  _MOB_read_buffer
       0232  _source_test_index
       0233  _canbus_status
       0234  _canbus_status_page_hold
       0235  _reboot_device
       0236  _pointer_index
       0237  _interrupt_counter
       0239  _dashboard_initializing
       023A  _tx_interrupt_counter
       023C  _can_data_rx
       023E  _dashboard_index
       023F  _MOB_error_counter
       0241  _dashboard_count
       0242  _MOB_buffer_free
       0243  _MOB_error
       0244  _dashboard_enabled
       0245  _ParamSoftwareRev_Message
       024E  _signal_status_change
       024F  _save_settings
       0250  _psdi_format
       0251  _paes1_lock
       0252  _paes2_lock
       0253  _paes3_lock
       0254  _paes4_lock
       0255  _pod31_mode
       0256  _auto_swap
       0257  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0257   03A2 =    930. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0257  __bss_start
       0257  _ALTERA18
       0258  _ALTERA17
       0259  _ALTERA16
       025A  _ALTERA15
       025B  _ALTERA14
       025C  _ALTERA13
       025D  _ALTERA12
       025E  _ALTERA11
       025F  _ALTERA10
       0260  _ALTERA9
       0261  _ALTERA8
       0262  _ALTERA7
       0263  _ALTERA6
       0264  _ALTERA5
       0265  _ALTERA4
       0266  _ALTERA3
       0267  _ALTERA2
       0268  _ALTERA1
       0269  _ALTERA_BUFFER_in
       02B9  _ALTERA_BUFFER_out
       0309  _aes4_led
       030A  _aes3_led
       030B  _aes2_led
       030C  _aes1_led
       030D  _reset_counter1
       030E  _reset_counter
       030F  _previous_sd_hd
       0310  _error2_4_counter
       0312  _error2_3_counter
       0314  _error2_2_counter
       0316  _error4_counter
       0318  _error3_counter
       031A  _error2_counter
       031C  _switch2_4_counter
       031E  _switch2_3_counter
       0320  _switch2_2_counter
       0322  _switch2_1_counter
       0324  _switch4_counter
       0326  _switch3_counter
       0328  _switch2_counter
       032A  _switch1_counter
       032C  _switch2_4
       032D  _switch2_3
       032E  _switch2_2
       032F  _switch2_1
       0330  _release2_4
       0331  _release2_3
       0332  _release2_2
       0333  _release2_1
       0334  _switch4
       0335  _switch3
       0336  _switch2
       0337  _switch1
       0338  _release4
       0339  _release3
       033A  _release2
       033B  _release1
       033C  _RESET_VECTOR1
       033D  _RESET_VECTOR
       033E  _uart0_rx
       0348  _audio2
       0349  _audio1
       034A  _os
       034B  _MOb_buffer
       042C  _CANPAGE_temp
       042D  _dashboard_counter_buffer
       04F5  _canbus_status_buffer
       0504  _message_test_buffer
       0568  _pauto_swap
       0569  _ppod31_mode
       056A  _pgroup_sel2
       056B  _pgroup_sel1
       056C  _ParamWebsite
       0570  _ParamName
       0574  _ParameterWebsite
       0578  _ParameterName
       057C  _ParamManuName
       0580  _ParamSoftwareRev
       0584  _ParamBoardRev
       0588  _ParamProductName
       058C  _ParameterManu
       0590  _ParameterSoftware
       0594  _ParameterBoard
       0598  _ParameterProduct
       059C  _MenuName1
       05A0  _MenuName0
       05A4  _MenuName
       05A8  _MenuSet1
       05AC  _MenuSet
       05B0  _Menu3OID
       05B4  _Menu2OID
       05B8  _Menu1OID
       05BC  _Menu0OID
       05C0  _ParamOIDS
       05C4  _Parameter35
       05C8  _Parameter34
       05CC  _Parameter33
       05D0  _Parameter32
       05D4  _Parameter31
       05D8  _Parameter27
       05DC  _Parameter26
       05E0  _Parameter25
       05E4  _Parameter24
       05E8  _Parameter23
       05EC  _Parameter22
       05F0  _Parameter21
       05F4  _aes4_lock
       05F5  _aes3_lock
       05F6  _aes2_lock
       05F7  _aes1_lock
       05F8  _sdi_format
       05F9  __bss_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   004C =     76. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\iccv7avr715\lib\crtatmega.o	[ crtatmega.s ]
v100w.o	[ v100w.c ]
ADC.o	[ ADC.c ]
altera.o	[ altera.c ]
eeprom.o	[ eeprom.c ]
dolby.o	[ dolby.c ]
M6202A.o	[ M6202A.c ]
CAN.o	[ CAN.c ]
Dashboard.o	[ Dashboard.c ]
common.o	[ common.c ]
<library>	[ gpop4.s, gpush.s, gpushx.s, gpushz.s, gpusha.s, gpushb.s, lsl16.s, struct.s, eepromrm169.s, eepromwm169.s ]


User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

