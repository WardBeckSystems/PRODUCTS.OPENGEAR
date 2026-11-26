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
                             lit   00C0   0761 =   1889. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       00C0  __lit_start
       00C0  _crcTable
       02C0  _MenuName_Message
       02CE  _MenuName1_Message
       02E0  _MenuName0_Message
       02F0  _Menu2OID_Message
       02FE  _Menu1OID_Message
       0310  _Menu3OID_Message
       0320  _MenuSet_Message
       032B  _MenuSet1_Message
       0337  _ParamOIDS_Message
       035F  _ParamManuName_Message
       0375  _Menu0OID_Message
       0383  _ParamProductName_Message
       038E  _ParamName_Message
       03B6  _ParamWebsite_Message
       03CC  _ParameterWebsite_Message
       03E1  _ParameterProduct_Message
       03F6  _ParameterName_Message
       0408  _ParameterManu_Message
       0422  _ParameterSoftware_Message
       043C  _Parameter21_Message
       04B2  _Parameter22_Message
       04E2  _Parameter23_Message
       0540  _Parameter24_Message
       059E  _Parameter25_Message
       05FC  _Parameter26_Message
       065A  _Parameter27_Message
       068C  _Parameter31_Message
       06AB  _Parameter32_Message
       0786  _Parameter33_Message
       07B9  _Parameter34_Message
       07EC  _Parameter35_Message
       0821  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   0821   0221 =    545. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0821  __idata_start
       0A42  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0A42   75CA =  30154. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0521  __text_start
       0521  __start
       0543  _exit
       0544  _port_init
       055C  _watchdog_init
       0561  _initialization
       057A  _DATA_INITIALIZATION
       0588  _NO_LOCK_CHIRP
       05B2  _METADATA_CHIRP
       05D6  _REFRESH_LEDS
       075D  _main
       0A1C  _adc_init
       0A27  _AD_CONVERTER_RESULT
       0A50  _AD_CONVERTER_SETUP
       0A84  _ADDRESS_TABLE
       0B68  _ALTERA_RESET
       0B72  _write_data
       0B83  _read_data
       0B93  _read_data1
       0BA3  _read_data2
       0BB3  _ALTERA_read_write
       0BCB  _ALTERA_read
       0C1D  _ALTERA_read_write_data
       0C39  _EEPROM_initialization
       0C3D  _SAVE_DATA
       0C4E  _READ_BOARD_ISSUE
       0C61  _RESET_DOLBY
       0C84  _DOLBY_DECODER_STATUS
       0C8E  _DOLBY_INITIALIZATION
       0CA1  _ALTERA_write
       0D1E  _READ_GS1560_STATUS
       0D2F  _PROCESS_SDI_LOCK_STATUS
       0D56  _PROCESS_HD_SD_CONTROL
       0D60  _ALTERA_IN_NORMAL_OPERATION
       0D62  _ALTERA_IN_RESET
       0D64  _CD_DETECTED_ALTERA_IN_NORMAL_OPERATION
       0D66  _CD_NOT_DETECTED_ALTERA_IN_RESET
       0D68  _RESET_VECTOR_init
       0D6C  _TRANSLATE_RESET_VECTOR
       0DA2  _TRANSLATE_RESET_VECTOR1
       0DD8  _CONFIGURE_ALTERA
       0DDF  _PROCESS_RESET_VECTOR
       0DE6  _ALIGNMENT_CHECK
       0DF0  _PROCESS_ALIGNMENT_CHECK
       0E2C  _PROCESS_ALIGNMENT_CHECK2
       0E68  _PROCESS_SAMPLE12_COMPARE
       0EA9  _PROCESS_SAMPLE34_COMPARE
       0EEA  _PROCESS_SAMPLE56_COMPARE
       0F2B  _PROCESS_SAMPLE78_COMPARE
       0F6C  _PROCESS_GROUP_COMPARE1
       0F7C  _PROCESS_GROUP_COMPARE2
       0F8C  _PROCESS_HD_SD_COMPARE
       0FA2  _Audio1_Detect
       0FC4  _PROCESS_AUDIO1_DETECT
       0FC9  _Audio2_Detect
       0FEB  _PROCESS_AUDIO2_DETECT
       0FF0  _Audio3_Detect
       1012  _PROCESS_AUDIO3_DETECT
       1017  _Audio4_Detect
       1039  _PROCESS_AUDIO4_DETECT
       103E  _COMPARE_AUDIO1_AUDIO2
       105D  _COMPARE_AUDIO3_AUDIO4
       107C  _COMPARE_AUDIO5_AUDIO6
       109B  _COMPARE_AUDIO7_AUDIO8
       10BA  _PROCESS_AUDIO_INFORMATION
       112E  _SAMPLE_COUNT
       1137  _SAMPLE_COMPARE
       114C  _TRANSLATE_INPUT
       1162  _DEBOUNCE_INPUT
       117F  _TRANSLATE_ERROR2
       119C  _DEBOUNCE_ERROR2
       11B9  _TRANSLATE_ERROR3
       11D6  _DEBOUNCE_ERROR3
       11F3  _TRANSLATE_ERROR4
       1210  _DEBOUNCE_ERROR4
       122D  _TRANSLATE_ERROR2_2
       124A  _DEBOUNCE_ERROR2_2
       1267  _TRANSLATE_ERROR2_3
       1284  _DEBOUNCE_ERROR2_3
       12A1  _TRANSLATE_ERROR2_4
       12BE  _DEBOUNCE_ERROR2_4
       12DB  _PROCESS_DIP_SWITCHES
       132C  _PROCESS_AUDIO_FORMAT
       13B3  _timer0_init
       13C1  _timer0_ovf_isr
       142D  _timer1_init
       1450  _timer1_ovf_isr
       1565  _can_rx_isr
       1800  _CANRX
       18F9  _getMessageCrc
       1926  _getMessageCrc1
       1953  _CANreset
       1ADA  _CANinit
       1AFA  _MultiFrameMessageTransmission
       1D48  _MultiFrameMessageTransmission1
       1F32  _CANTX
       2038  _CANTX_BUFFER_CHECK
       2092  _MOB_ERROR_CHECKER
       20B9  _STANDBY_MODE
       20BF  _ENABLE_MODE
       20DE  _CAN_FUNCTIONS
       20F9  _PARAMETER_UPDATE
       21BB  _DATA_SETUP
       249D  _CAN_TX_TIMER
       29BA  _DASHBOARD_RESPONSE_SETUP
       3C1E  _SAVE_INFORMATION_EEPROM
       3C42  _RESTORE_INFORMATION_EEPROM
       3C6F  _MESSAGE_CREATOR_PARAMETER_40
       3DB8  _MESSAGE_CREATOR_PARAMETER_23
       3E4B  _MESSAGE_CREATOR_PARAMETER_23_RESPONSE
       3EB6  _wait
       3EBE  _INVERT_DATA
       3ECA  _MIRROR
       3EF6  _strlen
       3F02  push_arg4
       3F04  push_arg2
       3F07  div32u
       3F09  mod32u
       3F0D  div32s
       3F0F  mod32s
       3F3B  long_div_prolog
       3F4E  long_div_epilog
       3F5E  tst_R16_R19
       3F63  tst_R24_R27
       3F68  neg_R24_R27
       3F71  pop_xgset30FC
       3F7A  pop_xgsetF0FC
       3F85  push_xgsetF0FC
       3F87  push_xgset30FC
       3F89  push_xgset00FC
       3F8B  push_xgset003C
       3F90  push_xgset300C
       3F95  pop_xgset300C
       3F9A  push_xgsetF00C
       3FA1  pop_xgsetF00C
       3FA8  push_xgset303C
       3FAF  pop_xgset303C
       3FB6  push_xgsetF03C
       3FBF  pop_xgsetF03C
       3FC8  neg32
       3FD1  lsl16
       3FD8  asgnblk
       3FF0  _EEPROMread_extIO
       3FF7  _EEPROMwrite_extIO
       4006  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0221 =    545. bytes (rel,con,ram)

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
       0245  _create_message
       0246  _smpte_alarm_enabled
       0247  _ParamSoftwareRev_Message
       0250  _signal_status_change
       0251  _save_settings
       0252  _psdi_format
       0253  _paes1_lock
       0254  _paes2_lock
       0255  _paes3_lock
       0256  _paes4_lock
       0257  _pod31_mode
       0258  _auto_swap
       0321  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0321   04AA =   1194. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0321  _ALTERA18
       0321  __bss_start
       0322  _ALTERA17
       0323  _ALTERA16
       0324  _ALTERA15
       0325  _ALTERA14
       0326  _ALTERA13
       0327  _ALTERA12
       0328  _ALTERA11
       0329  _ALTERA10
       032A  _ALTERA9
       032B  _ALTERA8
       032C  _ALTERA7
       032D  _ALTERA6
       032E  _ALTERA5
       032F  _ALTERA4
       0330  _ALTERA3
       0331  _ALTERA2
       0332  _ALTERA1
       0333  _ALTERA_BUFFER_in
       0383  _ALTERA_BUFFER_out
       03D3  _aes4_led
       03D4  _aes3_led
       03D5  _aes2_led
       03D6  _aes1_led
       03D7  _reset_counter1
       03D8  _reset_counter
       03D9  _previous_sd_hd
       03DA  _error2_4_counter
       03DC  _error2_3_counter
       03DE  _error2_2_counter
       03E0  _error4_counter
       03E2  _error3_counter
       03E4  _error2_counter
       03E6  _switch2_4_counter
       03E8  _switch2_3_counter
       03EA  _switch2_2_counter
       03EC  _switch2_1_counter
       03EE  _switch4_counter
       03F0  _switch3_counter
       03F2  _switch2_counter
       03F4  _switch1_counter
       03F6  _switch2_4
       03F7  _switch2_3
       03F8  _switch2_2
       03F9  _switch2_1
       03FA  _release2_4
       03FB  _release2_3
       03FC  _release2_2
       03FD  _release2_1
       03FE  _switch4
       03FF  _switch3
       0400  _switch2
       0401  _switch1
       0402  _release4
       0403  _release3
       0404  _release2
       0405  _release1
       0406  _RESET_VECTOR1
       0407  _RESET_VECTOR
       0408  _uart0_rx
       0412  _audio2
       0413  _audio1
       0414  _os
       0415  _CANPAGE_temp
       0416  _dashboard_counter_buffer
       04DE  _canbus_status_buffer
       04ED  _message_test_buffer
       0551  _MOb_buffer
       0632  _pauto_swap
       0633  _ppod31_mode
       0634  _pgroup_sel2
       0635  _pgroup_sel1
       0636  _ParamWebsite
       063A  _ParamName
       063E  _ParameterWebsite
       0642  _ParameterName
       0646  _ParamManuName
       064A  _ParamSoftwareRev
       064E  _ParamBoardRev
       0652  _ParamProductName
       0656  _ParameterManu
       065A  _ParameterSoftware
       065E  _ParameterBoard
       0662  _ParameterProduct
       0666  _MenuName1
       066A  _MenuName0
       066E  _MenuName
       0672  _MenuSet1
       0676  _MenuSet
       067A  _Menu3OID
       067E  _Menu2OID
       0682  _Menu1OID
       0686  _Menu0OID
       068A  _ParamOIDS
       068E  _Parameter35
       0692  _Parameter34
       0696  _Parameter33
       069A  _Parameter32
       069E  _Parameter31
       06A2  _Parameter27
       06A6  _Parameter26
       06AA  _Parameter25
       06AE  _Parameter24
       06B2  _Parameter23
       06B6  _Parameter22
       06BA  _Parameter21
       06BE  _Current_Message_Parameter
       06C2  _Current_Message
       07C6  _aes4_lock
       07C7  _aes3_lock
       07C8  _aes2_lock
       07C9  _aes1_lock
       07CA  _sdi_format
       07CB  __bss_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   004C =     76. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\iccv7avr\lib\crtatmega.o	[ crtatmega.s ]
v100w.o	[ v100w.c ]
ADC.o	[ ADC.c ]
altera.o	[ altera.c ]
eeprom.o	[ eeprom.c ]
dolby.o	[ dolby.c ]
M6202A.o	[ M6202A.c ]
CAN.o	[ CAN.c ]
Dashboard.o	[ Dashboard.c ]
common.o	[ common.c ]
<library>	[ strlen.s, asave.s, div32.s, gpop4.s, gpop5.s, gpush.s, gpushx.s, gpushz.s, gpusha.s, gpushb.s, lneg.s ]
[ lsl16.s, struct.s, eepromrm169.s, eepromwm169.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

