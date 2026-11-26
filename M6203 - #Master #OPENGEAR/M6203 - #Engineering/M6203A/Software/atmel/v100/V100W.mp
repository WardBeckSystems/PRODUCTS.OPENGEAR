NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             lit   0094   07B3 =   1971. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0094  _crcTable
       0094  __lit_start
       0294  _MenuName_Message
       02A2  _MenuName1_Message
       02B4  _MenuName0_Message
       02C4  _Menu2OID_Message
       02CA  _Menu1OID_Message
       02D4  _Menu0OID_Message
       02E4  _MenuName2_Message
       02F9  _MenuName3_Message
       0310  _Menu3OID_Message
       0318  _Menu4OID_Message
       0322  _MenuSet_Message
       032D  _MenuSet1_Message
       0339  _ParamOIDS_Message
       0351  _ParamProductName_Message
       035C  _ParamName_Message
       038A  _ParamManuName_Message
       03A0  _ParamWebsite_Message
       03B6  _ParameterWebsite_Message
       03CB  _ParameterProduct_Message
       03E0  _ParameterName_Message
       03F2  _ParameterManu_Message
       040C  _Parameter24_Message
       043C  _Parameter22_Message
       0486  _Parameter21_Message
       04B6  _Parameter23_Message
       0518  _Parameter25_Message
       057A  _Parameter26_Message
       05AD  _Parameter2A_Message
       05E7  _Parameter27_Message
       0628  _Parameter28_Message
       0656  _Parameter29_Message
       0681  _Parameter31_Message
       06A9  _Parameter32_Message
       06DE  _Parcameter33_Message
       0718  _Parameter34_Message
       073F  _Parameter35_Message
       075E  _Parameter36_Message
       07AA  _Parameter37_Message
       07E4  _Parameter38_Message
       0812  _Parameter39_Message
       0847  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   0847   01D0 =    464. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0847  __idata_start
       0A17  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0A18   4DE0 =  19936. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       050C  __start
       050C  __text_start
       052E  _exit
       052F  _wait
       0537  _port_init
       0553  _watchdog_init
       0558  _initialization
       0573  _DATA_INITIALIZATION
       057F  _INVERT_DATA
       058B  _MIRROR
       05B7  _NO_LOCK_CHIRP
       05E1  _main
       0663  _READ_GS2975_STATUS
       0671  _PROCESS_SDI_LOCK_STATUS_UPDATE
       0711  _PROCESS_SDI_LOCK_STATUS
       075E  _adc_init
       0769  _AD_CONVERTER_RESULT
       079C  _AD_CONVERTER_SETUP
       07C9  _ADDRESS_TABLE
       08AD  _EEPROM_initialization
       08B1  _SAVE_DATA
       08C2  _READ_BOARD_ISSUE
       08D5  _timer0_init
       08E3  _timer0_ovf_isr
       094F  _timer1_init
       0972  _timer1_ovf_isr
       0A3C  _can_rx_isr
       0CDA  _CANRX
       0DD3  _getMessageCrc
       0E00  _getMessageCrc1
       0E2D  _CANreset
       1075  _CANinit
       1095  _MultiFrameMessageTransmission
       12E4  _MultiFrameMessageTransmission1
       14CF  _CANTX
       15D5  _CANTX_BUFFER_CHECK
       162F  _MOB_ERROR_CHECKER
       1656  _STANDBY_MODE
       165C  _ENABLE_MODE
       167B  _CAN_FUNCTIONS
       1696  _PARAMETER_UPDATE
       16E2  _DATA_SETUP
       1A97  _CAN_TX_TIMER
       1CD1  _DASHBOARD_RESPONSE_SETUP
       2849  _MESSAGE_CREATOR_PARAMETER_40
       2992  _MESSAGE_CREATOR_PARAMETER_24
       2AFC  _strlen
       2B08  push_arg4
       2B0A  push_arg2
       2B0D  div32u
       2B0F  mod32u
       2B13  div32s
       2B15  mod32s
       2B41  long_div_prolog
       2B54  long_div_epilog
       2B64  tst_R16_R19
       2B69  tst_R24_R27
       2B6E  neg_R24_R27
       2B77  pop_xgsetF0FC
       2B82  push_xgsetF0FC
       2B84  push_xgset30FC
       2B86  push_xgset00FC
       2B88  push_xgset003C
       2B8D  push_xgset300C
       2B92  pop_xgset300C
       2B97  push_xgsetF00C
       2B9E  pop_xgsetF00C
       2BA5  push_xgset303C
       2BAC  pop_xgset303C
       2BB3  push_xgsetF03C
       2BBC  pop_xgsetF03C
       2BC5  neg32
       2BCE  asgnblk
       2BE6  _EEPROMread_extIO
       2BED  _EEPROMwrite_extIO
       2BFC  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   01D0 =    464. bytes (rel,con,ram)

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
       010E  _lock60_dynamic
       010F  _uart0_pntr
       0111  _DIP_SWITCH
       0112  _AUDIO_INFORMATION
       0113  _ERROR_CHECK3
       0114  _ERROR_CHECK4
       0115  _ERROR_CHECK5
       0116  _ERROR_CHECK6
       0117  _ERROR1
       0118  _ERROR2
       0119  _ERROR3
       011A  _ERROR4
       011B  _ERROR5
       011C  _ERROR6
       011D  _ERROR_CHECK2_3
       011E  _ERROR_CHECK2_4
       011F  _ERROR_CHECK2_5
       0120  _ERROR_CHECK2_6
       0121  _ERROR2_1
       0122  _ERROR2_2
       0123  _ERROR2_3
       0124  _ERROR2_4
       0125  _ERROR2_5
       0126  _ERROR2_6
       0127  _RESET1
       0128  _RESET2
       0129  _RESET3
       012A  _RESET4
       012B  _RESET2_1
       012C  _RESET2_2
       012D  _RESET2_3
       012E  _RESET2_4
       012F  _CD
       0130  _AUDIO1
       0131  _AUDIO2
       0132  _AUDIO3
       0133  _AUDIO4
       0134  _previous_group_sel1
       0135  _reset_enable
       0136  _previous_group_sel2
       0137  _reset_enable1
       0138  _dolby_upper
       0139  _dolby_lower
       013A  _DD_located
       013B  _E_located
       013C  _pod31_mode
       013D  _auto_swap
       013E  _dolby_off_110
       013F  _compressed_set2
       0140  _Dolby_card_installed
       0141  _psdi_format
       0142  _paes1_lock
       0143  _paes2_lock
       0144  _paes3_lock
       0145  _paes4_lock
       0146  _poutput1
       0147  _poutput2
       0148  _board_revision
       0149  _ad_result
       014B  _ad_flag
       014C  _ad_counter
       014E  _counter
       014F  _destination_address
       0150  _message_type
       0151  _message_type_response
       0152  _length
       0153  _flags
       0154  _frame_count
       0155  _mob_temp
       0156  _allow_tx
       0157  _completed_CAN_tx
       0158  _command_response
       0159  _start_parameter_dump
       015A  _time_elasped
       015E  _timer_constant
       0162  _message_index
       0163  _MOB_test_buffer
       01C7  _MOB_test_index
       01C8  _MOB_read_buffer
       022C  _source_test_index
       022D  _canbus_status
       022E  _canbus_status_page_hold
       022F  _reboot_device
       0230  _pointer_index
       0231  _interrupt_counter
       0233  _dashboard_initializing
       0234  _tx_interrupt_counter
       0236  _can_data_rx
       0238  _dashboard_index
       0239  _MOB_error_counter
       023B  _dashboard_count
       023C  _MOB_buffer_free
       023D  _MOB_error
       023E  _create_message
       023F  _ParamBoardRev_Message
       0249  _ParamSoftwareRev_Message
       0252  _ParameterBoard_Message
       0269  _ParameterSoftware_Message
       0283  _ss
       0284  _los
       0285  _signal_status_change
       0286  _smpte_alarm_enabled
       0287  _parameter_change
       0288  _parameter_refresh
       0289  _parameter_tx_complete
       02D0  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   02D0   0434 =   1076. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       02D0  _sdi_format
       02D0  __bss_start
       02D1  _aes4_lock
       02D2  _aes3_lock
       02D3  _aes2_lock
       02D4  _aes1_lock
       02D5  _pauto_swap
       02D6  _ppod31_mode
       02D7  _pgroup_sel2
       02D8  _pgroup_sel1
       02D9  _pDolby_card_installed
       02DA  _aes4_led
       02DB  _aes3_led
       02DC  _aes2_led
       02DD  _aes1_led
       02DE  _cat_input2
       02DF  _cat_input1
       02E0  _os
       02E1  _audio2
       02E2  _audio1
       02E3  _reset_counter1
       02E4  _reset_counter
       02E5  _previous_sd_hd
       02E6  _error2_4_counter
       02E8  _error2_3_counter
       02EA  _error2_2_counter
       02EC  _error4_counter
       02EE  _error3_counter
       02F0  _error2_counter
       02F2  _switch2_4_counter
       02F4  _switch2_3_counter
       02F6  _switch2_2_counter
       02F8  _switch2_1_counter
       02FA  _switch4_counter
       02FC  _switch3_counter
       02FE  _switch2_counter
       0300  _switch1_counter
       0302  _switch2_4
       0303  _switch2_3
       0304  _switch2_2
       0305  _switch2_1
       0306  _release2_4
       0307  _release2_3
       0308  _release2_2
       0309  _release2_1
       030A  _switch4
       030B  _switch3
       030C  _switch2
       030D  _switch1
       030E  _release4
       030F  _release3
       0310  _release2
       0311  _release1
       0312  _RESET_VECTOR1
       0313  _RESET_VECTOR
       0314  _uart0_rx
       031E  _lock60_lock_limit
       0320  _lock60_nolock_limit
       0322  _lock60_loop
       0324  _lock60_counter
       0326  _i
       0328  _ad_result_lower
       0329  _ad_result_upper
       032A  _CANPAGE_temp
       032B  _dashboard_counter_buffer
       03F3  _canbus_status_buffer
       0402  _message_test_buffer
       0466  _MOb_buffer
       0547  _ParameterWebsite
       054B  _ParamWebsite
       054F  _ParameterName
       0553  _ParamName
       0557  _ParamManuName
       055B  _ParamSoftwareRev
       055F  _ParamBoardRev
       0563  _ParamProductName
       0567  _ParameterManu
       056B  _ParameterSoftware
       056F  _ParameterBoard
       0573  _ParameterProduct
       0577  _MenuName3
       057B  _MenuName2
       057F  _MenuName1
       0583  _MenuName0
       0587  _MenuName
       058B  _MenuSet2
       058F  _MenuSet1
       0593  _MenuSet
       0597  _Menu4OID
       059B  _Menu3OID
       059F  _Menu2OID
       05A3  _Menu1OID
       05A7  _Menu0OID
       05AB  _ParamOIDS
       05AF  _Parameter38
       05B3  _Parameter39
       05B7  _Parameter37
       05BB  _Parameter36
       05BF  _Parameter35
       05C3  _Parameter34
       05C7  _Parameter33
       05CB  _Parameter32
       05CF  _Parameter31
       05D3  _Parameter2A
       05D7  _Parameter29
       05DB  _Parameter28
       05DF  _Parameter27
       05E3  _Parameter26
       05E7  _Parameter25
       05EB  _Parameter24
       05EF  _Parameter23
       05F3  _Parameter22
       05F7  _Parameter21
       05FB  _Current_Message_Parameter
       05FF  _Current_Message
       0703  _pss
       0704  __bss_end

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

