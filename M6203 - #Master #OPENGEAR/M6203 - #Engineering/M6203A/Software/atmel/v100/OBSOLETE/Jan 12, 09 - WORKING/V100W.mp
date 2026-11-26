NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             lit   0094   0440 =   1088. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0094  _crcTable
       0094  __lit_start
       0294  _MenuName_Message
       02A2  _MenuName1_Message
       02B4  _MenuName0_Message
       02C4  _Menu2OID_Message
       02CC  _Menu1OID_Message
       02D6  _Menu0OID_Message
       02E6  _MenuName2_Message
       02FB  _MenuName3_Message
       0312  _Menu3OID_Message
       031A  _Menu4OID_Message
       0324  _MenuSet_Message
       032F  _MenuSet1_Message
       033B  _ParamOIDS_Message
       0355  _ParamProductName_Message
       0360  _ParamName_Message
       038E  _ParamManuName_Message
       03A4  _ParamWebsite_Message
       03BA  _ParameterWebsite_Message
       03CF  _ParameterProduct_Message
       03E4  _ParameterName_Message
       03F6  _ParameterManu_Message
       0410  _Parameter24_Message
       0440  _Parameter22_Message
       0485  _Parameter21_Message
       04B5  _Parameter31_Message
       04D4  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   04D4   020E =    526. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       04D4  __idata_start
       06E2  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   06E2   485A =  18522. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0371  __start
       0371  __text_start
       0393  _exit
       0394  _wait
       039C  _port_init
       03B6  _watchdog_init
       03BB  _initialization
       03D6  _DATA_INITIALIZATION
       03E2  _INVERT_DATA
       03EE  _MIRROR
       041A  _NO_LOCK_CHIRP
       0444  _main
       04CF  _READ_GS2975_STATUS
       04E1  _PROCESS_SDI_LOCK_STATUS
       052E  _adc_init
       0539  _AD_CONVERTER_RESULT
       056C  _AD_CONVERTER_SETUP
       0599  _ADDRESS_TABLE
       067D  _EEPROM_initialization
       0681  _SAVE_DATA
       0692  _READ_BOARD_ISSUE
       06A5  _timer0_init
       06B3  _timer0_ovf_isr
       071F  _timer1_init
       0742  _timer1_ovf_isr
       080C  _can_rx_isr
       0AAA  _CANRX
       0BA3  _getMessageCrc
       0BD0  _getMessageCrc1
       0BFD  _CANreset
       0E45  _CANinit
       0E65  _MultiFrameMessageTransmission
       10B4  _MultiFrameMessageTransmission1
       129F  _CANTX
       13A5  _CANTX_BUFFER_CHECK
       13FF  _MOB_ERROR_CHECKER
       1426  _STANDBY_MODE
       142C  _ENABLE_MODE
       144B  _CAN_FUNCTIONS
       1466  _PARAMETER_UPDATE
       14B2  _DATA_SETUP
       1723  _CAN_TX_TIMER
       1951  _DASHBOARD_RESPONSE_SETUP
       236F  _MESSAGE_CREATOR_PARAMETER_40
       24B8  _MESSAGE_CREATOR_PARAMETER_24
       2622  _MESSAGE_CREATOR_PARAMETER_24_RESPONSE
       2683  _SAVE_INFORMATION_EEPROM
       268F  _RESTORE_INFORMATION_EEPROM
       269E  _strlen
       26AA  push_arg4
       26AC  push_arg2
       26AF  div32u
       26B1  mod32u
       26B5  div32s
       26B7  mod32s
       26E3  long_div_prolog
       26F6  long_div_epilog
       2706  tst_R16_R19
       270B  tst_R24_R27
       2710  neg_R24_R27
       2719  pop_xgsetF0FC
       2724  push_xgsetF0FC
       2726  push_xgset30FC
       2728  push_xgset00FC
       272A  push_xgset003C
       272F  push_xgset300C
       2734  pop_xgset300C
       2739  push_xgsetF00C
       2740  pop_xgsetF00C
       2747  push_xgset303C
       274E  pop_xgset303C
       2755  push_xgsetF03C
       275E  pop_xgsetF03C
       2767  neg32
       2770  asgnblk
       2788  _EEPROMread_extIO
       278F  _EEPROMwrite_extIO
       279E  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   020E =    526. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  _no_lock_counter
       0100  __data_start
       0102  _audio_leds_on
       0103  _metadata_counter
       0105  _mod_address
       0106  _slot_address
       0107  _pslot_address
       0108  _output1
       0109  _output2
       010A  _rc_byp
       010B  _smpte
       010C  _sd_hd
       010D  _lock60
       010E  _uart0_pntr
       0110  _DIP_SWITCH
       0111  _AUDIO_INFORMATION
       0112  _ERROR_CHECK3
       0113  _ERROR_CHECK4
       0114  _ERROR_CHECK5
       0115  _ERROR_CHECK6
       0116  _ERROR1
       0117  _ERROR2
       0118  _ERROR3
       0119  _ERROR4
       011A  _ERROR5
       011B  _ERROR6
       011C  _ERROR_CHECK2_3
       011D  _ERROR_CHECK2_4
       011E  _ERROR_CHECK2_5
       011F  _ERROR_CHECK2_6
       0120  _ERROR2_1
       0121  _ERROR2_2
       0122  _ERROR2_3
       0123  _ERROR2_4
       0124  _ERROR2_5
       0125  _ERROR2_6
       0126  _RESET1
       0127  _RESET2
       0128  _RESET3
       0129  _RESET4
       012A  _RESET2_1
       012B  _RESET2_2
       012C  _RESET2_3
       012D  _RESET2_4
       012E  _CD
       012F  _AUDIO1
       0130  _AUDIO2
       0131  _AUDIO3
       0132  _AUDIO4
       0133  _previous_group_sel1
       0134  _reset_enable
       0135  _previous_group_sel2
       0136  _reset_enable1
       0137  _dolby_upper
       0138  _dolby_lower
       0139  _DD_located
       013A  _E_located
       013B  _pod31_mode
       013C  _auto_swap
       013D  _dolby_off_110
       013E  _compressed_set2
       013F  _Dolby_card_installed
       0140  _psdi_format
       0141  _paes1_lock
       0142  _paes2_lock
       0143  _paes3_lock
       0144  _paes4_lock
       0145  _poutput1
       0146  _poutput2
       0147  _board_revision
       0148  _ad_result
       014A  _ad_flag
       014B  _ad_counter
       014D  _counter
       014E  _destination_address
       014F  _message_type
       0150  _message_type_response
       0151  _length
       0152  _flags
       0153  _frame_count
       0154  _mob_temp
       0155  _allow_tx
       0156  _completed_CAN_tx
       0157  _command_response
       0158  _start_parameter_dump
       0159  _time_elasped
       015D  _timer_constant
       0161  _message_index
       0162  _MOB_test_buffer
       01C6  _MOB_test_index
       01C7  _MOB_read_buffer
       022B  _source_test_index
       022C  _canbus_status
       022D  _canbus_status_page_hold
       022E  _reboot_device
       022F  _pointer_index
       0230  _interrupt_counter
       0232  _dashboard_initializing
       0233  _tx_interrupt_counter
       0235  _can_data_rx
       0237  _dashboard_index
       0238  _MOB_error_counter
       023A  _dashboard_count
       023B  _MOB_buffer_free
       023C  _MOB_error
       023D  _create_message
       023E  _ParamBoardRev_Message
       0248  _ParamSoftwareRev_Message
       0251  _ParameterBoard_Message
       0268  _ParameterSoftware_Message
       0282  _save_settings
       0283  _ss
       0284  _los
       0285  _signal_status_change
       0286  _smpte_alarm_enabled
       0287  _parameter_change
       0288  _parameter_refresh
       0289  _parameter_tx_complete
       030E  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   030E   042A =   1066. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       030E  __bss_start
       030E  _sdi_format
       030F  _aes4_lock
       0310  _aes3_lock
       0311  _aes2_lock
       0312  _aes1_lock
       0313  _pauto_swap
       0314  _ppod31_mode
       0315  _pgroup_sel2
       0316  _pgroup_sel1
       0317  _pDolby_card_installed
       0318  _aes4_led
       0319  _aes3_led
       031A  _aes2_led
       031B  _aes1_led
       031C  _cat_input2
       031D  _cat_input1
       031E  _os
       031F  _audio2
       0320  _audio1
       0321  _reset_counter1
       0322  _reset_counter
       0323  _previous_sd_hd
       0324  _error2_4_counter
       0326  _error2_3_counter
       0328  _error2_2_counter
       032A  _error4_counter
       032C  _error3_counter
       032E  _error2_counter
       0330  _switch2_4_counter
       0332  _switch2_3_counter
       0334  _switch2_2_counter
       0336  _switch2_1_counter
       0338  _switch4_counter
       033A  _switch3_counter
       033C  _switch2_counter
       033E  _switch1_counter
       0340  _switch2_4
       0341  _switch2_3
       0342  _switch2_2
       0343  _switch2_1
       0344  _release2_4
       0345  _release2_3
       0346  _release2_2
       0347  _release2_1
       0348  _switch4
       0349  _switch3
       034A  _switch2
       034B  _switch1
       034C  _release4
       034D  _release3
       034E  _release2
       034F  _release1
       0350  _RESET_VECTOR1
       0351  _RESET_VECTOR
       0352  _uart0_rx
       035C  _ad_result_lower
       035D  _ad_result_upper
       035E  _CANPAGE_temp
       035F  _dashboard_counter_buffer
       0427  _canbus_status_buffer
       0436  _message_test_buffer
       049A  _MOb_buffer
       057B  _ParameterWebsite
       057F  _ParamWebsite
       0583  _ParameterName
       0587  _ParamName
       058B  _ParamManuName
       058F  _ParamSoftwareRev
       0593  _ParamBoardRev
       0597  _ParamProductName
       059B  _ParameterManu
       059F  _ParameterSoftware
       05A3  _ParameterBoard
       05A7  _ParameterProduct
       05AB  _MenuName3
       05AF  _MenuName2
       05B3  _MenuName1
       05B7  _MenuName0
       05BB  _MenuName
       05BF  _MenuSet2
       05C3  _MenuSet1
       05C7  _MenuSet
       05CB  _Menu4OID
       05CF  _Menu3OID
       05D3  _Menu2OID
       05D7  _Menu1OID
       05DB  _Menu0OID
       05DF  _ParamOIDS
       05E3  _Parameter38
       05E7  _Parameter39
       05EB  _Parameter37
       05EF  _Parameter36
       05F3  _Parameter35
       05F7  _Parameter34
       05FB  _Parameter33
       05FF  _Parameter32
       0603  _Parameter31
       0607  _Parameter2A
       060B  _Parameter29
       060F  _Parameter28
       0613  _Parameter27
       0617  _Parameter26
       061B  _Parameter25
       061F  _Parameter24
       0623  _Parameter23
       0627  _Parameter22
       062B  _Parameter21
       062F  _Current_Message_Parameter
       0633  _Current_Message
       0737  _pss
       0738  __bss_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   004C =     76. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\iccv7avr\lib\crtatmega.o	[ crtatmega.s ]
v100w.o	[ v100w.c ]
M6203A.o	[ M6203A.c ]
ADC.o	[ ADC.c ]
eeprom.o	[ eeprom.c ]
CAN.o	[ CAN.c ]
Dashboard.o	[ Dashboard.c ]
<library>	[ strlen.s, asave.s, div32.s, gpop5.s, gpush.s, gpushx.s, gpushz.s, gpusha.s, gpushb.s, lneg.s, struct.s ]
[ eepromrm169.s, eepromwm169.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

