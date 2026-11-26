NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                        func_lit   0094   007C =    124. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0094  __func_lit_start
       0110  __func_lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             lit   0110   0761 =   1889. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0110  __lit_start
       0110  _crcTable
       0310  _MenuName_Message
       031E  _MenuName1_Message
       0330  _MenuName0_Message
       0340  _Menu2OID_Message
       034E  _Menu1OID_Message
       0360  _Menu3OID_Message
       0370  _MenuSet_Message
       037B  _MenuSet1_Message
       0387  _ParamOIDS_Message
       03AF  _ParamManuName_Message
       03C5  _Menu0OID_Message
       03D3  _ParamProductName_Message
       03DE  _ParamName_Message
       0406  _ParamWebsite_Message
       041C  _ParameterWebsite_Message
       0431  _ParameterProduct_Message
       0446  _ParameterName_Message
       0458  _ParameterManu_Message
       0472  _ParameterSoftware_Message
       048C  _Parameter21_Message
       0502  _Parameter22_Message
       0532  _Parameter23_Message
       0590  _Parameter24_Message
       05EE  _Parameter25_Message
       064C  _Parameter26_Message
       06AA  _Parameter27_Message
       06DC  _Parameter31_Message
       06FB  _Parameter32_Message
       07D6  _Parameter33_Message
       0809  _Parameter34_Message
       083C  _Parameter35_Message
       0871  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   0871   0223 =    547. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0871  __idata_start
       0A94  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0A94   797C =  31100. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       054A  __text_start
       054A  __start
       056C  _exit
       056D  _port_init
       0585  _watchdog_init
       058A  _initialization
       05A3  _DATA_INITIALIZATION
       05B1  _NO_LOCK_CHIRP
       05DB  _METADATA_CHIRP
       05FF  _REFRESH_LEDS
       0786  _CANinit_temp
       07A3  _main
       0A8F  _adc_init
       0A9A  _AD_CONVERTER_RESULT
       0AC3  _AD_CONVERTER_SETUP
       0AF7  _ADDRESS_TABLE
       0BDB  _ALTERA_RESET
       0BE5  _write_data
       0BF6  _read_data
       0C06  _read_data1
       0C16  _read_data2
       0C26  _ALTERA_read_write
       0C3E  _ALTERA_read
       0C90  _ALTERA_read_write_data
       0CAC  _EEPROM_initialization
       0CB0  _SAVE_DATA
       0CC1  _READ_BOARD_ISSUE
       0CD4  _RESET_DOLBY
       0CF7  _DOLBY_DECODER_STATUS
       0D01  _DOLBY_INITIALIZATION
       0D14  _ALTERA_write
       0D91  _READ_GS1560_STATUS
       0DA2  _PROCESS_SDI_LOCK_STATUS
       0DC9  _PROCESS_HD_SD_CONTROL
       0DD3  _ALTERA_IN_NORMAL_OPERATION
       0DD5  _ALTERA_IN_RESET
       0DD7  _CD_DETECTED_ALTERA_IN_NORMAL_OPERATION
       0DD9  _CD_NOT_DETECTED_ALTERA_IN_RESET
       0DDB  _RESET_VECTOR_init
       0DDF  _TRANSLATE_RESET_VECTOR
       0E15  _TRANSLATE_RESET_VECTOR1
       0E4B  _CONFIGURE_ALTERA
       0E52  _PROCESS_RESET_VECTOR
       0E59  _ALIGNMENT_CHECK
       0E63  _PROCESS_ALIGNMENT_CHECK
       0E9F  _PROCESS_ALIGNMENT_CHECK2
       0EDB  _PROCESS_SAMPLE12_COMPARE
       0F1C  _PROCESS_SAMPLE34_COMPARE
       0F5D  _PROCESS_SAMPLE56_COMPARE
       0F9E  _PROCESS_SAMPLE78_COMPARE
       0FDF  _PROCESS_GROUP_COMPARE1
       0FEF  _PROCESS_GROUP_COMPARE2
       0FFF  _PROCESS_HD_SD_COMPARE
       1015  _Audio1_Detect
       103A  _PROCESS_AUDIO1_DETECT
       103F  _Audio2_Detect
       1064  _PROCESS_AUDIO2_DETECT
       1069  _Audio3_Detect
       108E  _PROCESS_AUDIO3_DETECT
       1093  _Audio4_Detect
       10B8  _PROCESS_AUDIO4_DETECT
       10BD  _COMPARE_AUDIO1_AUDIO2
       10E2  _COMPARE_AUDIO3_AUDIO4
       1107  _COMPARE_AUDIO5_AUDIO6
       112C  _COMPARE_AUDIO7_AUDIO8
       1151  _PROCESS_AUDIO_INFORMATION
       11C5  _SAMPLE_COUNT
       11CE  _SAMPLE_COMPARE
       11E3  _TRANSLATE_INPUT
       11F9  _DEBOUNCE_INPUT
       1216  _TRANSLATE_ERROR2
       1233  _DEBOUNCE_ERROR2
       1250  _TRANSLATE_ERROR3
       126D  _DEBOUNCE_ERROR3
       128A  _TRANSLATE_ERROR4
       12A7  _DEBOUNCE_ERROR4
       12C4  _TRANSLATE_ERROR2_2
       12E1  _DEBOUNCE_ERROR2_2
       12FE  _TRANSLATE_ERROR2_3
       131B  _DEBOUNCE_ERROR2_3
       1338  _TRANSLATE_ERROR2_4
       1355  _DEBOUNCE_ERROR2_4
       1372  _PROCESS_DIP_SWITCHES
       13C3  _PROCESS_AUDIO_FORMAT
       144A  _timer0_init
       1458  _timer0_ovf_isr
       14C4  _timer1_init
       14E5  _STARTUP_TIME
       1593  _REFRESH_TIME
       1643  _timer1_ovf_isr
       1755  _can_rx_isr
       19F0  _CANRX
       1AE9  _getMessageCrc
       1B16  _getMessageCrc1
       1B43  _CANreset
       1CCA  _CANinit
       1CEC  _MultiFrameMessageTransmission
       1F3A  _MultiFrameMessageTransmission1
       2124  _CANTX
       222A  _CANTX_BUFFER_CHECK
       2284  _MOB_ERROR_CHECKER
       22AB  _STANDBY_MODE
       22B1  _ENABLE_MODE
       22D0  _CAN_FUNCTIONS
       22EB  _PARAMETER_UPDATE
       23BD  _DATA_SETUP
       269F  _CAN_TX_TIMER
       2BBC  _DASHBOARD_RESPONSE_SETUP
       3E20  _SAVE_INFORMATION_EEPROM
       3E44  _RESTORE_INFORMATION_EEPROM
       3E71  _MESSAGE_CREATOR_PARAMETER_40
       3FBA  _MESSAGE_CREATOR_PARAMETER_23
       404D  _MESSAGE_CREATOR_PARAMETER_23_RESPONSE
       40B8  _wait
       40C0  _INVERT_DATA
       40CC  _MIRROR
       40F8  _strlen
       4104  push_arg4
       4106  push_arg2
       4109  div32u
       410B  mod32u
       410F  div32s
       4111  mod32s
       413D  long_div_prolog
       4150  long_div_epilog
       4160  tst_R16_R19
       4165  tst_R24_R27
       416A  neg_R24_R27
       4173  pop_xgset30FC
       417C  pop_xgsetF0FC
       4187  push_xgsetF0FC
       4189  push_xgset30FC
       418B  push_xgset00FC
       418D  push_xgset003C
       4192  push_xgset300C
       4197  pop_xgset300C
       419C  push_xgsetF00C
       41A3  pop_xgsetF00C
       41AA  push_xgset303C
       41B1  pop_xgset303C
       41B8  push_xgsetF03C
       41C1  pop_xgsetF03C
       41CA  neg32
       41D3  lsl16
       41DA  asgnblk
       41F2  _EEPROMread_extIO
       41F9  _EEPROMwrite_extIO
       4208  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0223 =    547. bytes (rel,con,ram)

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
       0245  _create_message
       0246  _smpte_alarm_enabled
       0247  _psmpte_alarm_enabled
       0248  _ParamSoftwareRev_Message
       0252  _signal_status_change
       0253  _save_settings
       0254  _psdi_format
       0255  _paes1_lock
       0256  _paes2_lock
       0257  _paes3_lock
       0258  _paes4_lock
       0259  _pod31_mode
       025A  _auto_swap
       0323  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0323   04AA =   1194. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0323  _ALTERA18
       0323  __bss_start
       0324  _ALTERA17
       0325  _ALTERA16
       0326  _ALTERA15
       0327  _ALTERA14
       0328  _ALTERA13
       0329  _ALTERA12
       032A  _ALTERA11
       032B  _ALTERA10
       032C  _ALTERA9
       032D  _ALTERA8
       032E  _ALTERA7
       032F  _ALTERA6
       0330  _ALTERA5
       0331  _ALTERA4
       0332  _ALTERA3
       0333  _ALTERA2
       0334  _ALTERA1
       0335  _ALTERA_BUFFER_in
       0385  _ALTERA_BUFFER_out
       03D5  _aes4_led
       03D6  _aes3_led
       03D7  _aes2_led
       03D8  _aes1_led
       03D9  _reset_counter1
       03DA  _reset_counter
       03DB  _previous_sd_hd
       03DC  _error2_4_counter
       03DE  _error2_3_counter
       03E0  _error2_2_counter
       03E2  _error4_counter
       03E4  _error3_counter
       03E6  _error2_counter
       03E8  _switch2_4_counter
       03EA  _switch2_3_counter
       03EC  _switch2_2_counter
       03EE  _switch2_1_counter
       03F0  _switch4_counter
       03F2  _switch3_counter
       03F4  _switch2_counter
       03F6  _switch1_counter
       03F8  _switch2_4
       03F9  _switch2_3
       03FA  _switch2_2
       03FB  _switch2_1
       03FC  _release2_4
       03FD  _release2_3
       03FE  _release2_2
       03FF  _release2_1
       0400  _switch4
       0401  _switch3
       0402  _switch2
       0403  _switch1
       0404  _release4
       0405  _release3
       0406  _release2
       0407  _release1
       0408  _RESET_VECTOR1
       0409  _RESET_VECTOR
       040A  _uart0_rx
       0414  _audio2
       0415  _audio1
       0416  _os
       0417  _CANPAGE_temp
       0418  _dashboard_counter_buffer
       04E0  _canbus_status_buffer
       04EF  _message_test_buffer
       0553  _MOb_buffer
       0634  _pauto_swap
       0635  _ppod31_mode
       0636  _pgroup_sel2
       0637  _pgroup_sel1
       0638  _ParamWebsite
       063C  _ParamName
       0640  _ParameterWebsite
       0644  _ParameterName
       0648  _ParamManuName
       064C  _ParamSoftwareRev
       0650  _ParamBoardRev
       0654  _ParamProductName
       0658  _ParameterManu
       065C  _ParameterSoftware
       0660  _ParameterBoard
       0664  _ParameterProduct
       0668  _MenuName1
       066C  _MenuName0
       0670  _MenuName
       0674  _MenuSet1
       0678  _MenuSet
       067C  _Menu3OID
       0680  _Menu2OID
       0684  _Menu1OID
       0688  _Menu0OID
       068C  _ParamOIDS
       0690  _Parameter35
       0694  _Parameter34
       0698  _Parameter33
       069C  _Parameter32
       06A0  _Parameter31
       06A4  _Parameter27
       06A8  _Parameter26
       06AC  _Parameter25
       06B0  _Parameter24
       06B4  _Parameter23
       06B8  _Parameter22
       06BC  _Parameter21
       06C0  _Current_Message_Parameter
       06C4  _Current_Message
       07C8  _aes4_lock
       07C9  _aes3_lock
       07CA  _aes2_lock
       07CB  _aes1_lock
       07CC  _sdi_format
       07CD  __bss_end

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

