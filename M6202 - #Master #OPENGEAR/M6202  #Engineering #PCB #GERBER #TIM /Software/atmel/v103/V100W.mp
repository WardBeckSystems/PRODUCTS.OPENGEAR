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
                           idata   0871   0222 =    546. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0871  __idata_start
       0A93  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0A94   793E =  31038. bytes (rel,con,rom)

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
       0A94  _adc_init
       0A9F  _AD_CONVERTER_RESULT
       0AC8  _AD_CONVERTER_SETUP
       0AFC  _ADDRESS_TABLE
       0BE0  _ALTERA_RESET
       0BEA  _write_data
       0BFB  _read_data
       0C0B  _read_data1
       0C1B  _read_data2
       0C2B  _ALTERA_read_write
       0C43  _ALTERA_read
       0C95  _ALTERA_read_write_data
       0CB1  _EEPROM_initialization
       0CB5  _SAVE_DATA
       0CC6  _READ_BOARD_ISSUE
       0CD9  _RESET_DOLBY
       0CFC  _DOLBY_DECODER_STATUS
       0D06  _DOLBY_INITIALIZATION
       0D19  _ALTERA_write
       0D96  _READ_GS1560_STATUS
       0DA7  _PROCESS_SDI_LOCK_STATUS
       0DCE  _PROCESS_HD_SD_CONTROL
       0DD8  _ALTERA_IN_NORMAL_OPERATION
       0DDA  _ALTERA_IN_RESET
       0DDC  _CD_DETECTED_ALTERA_IN_NORMAL_OPERATION
       0DDE  _CD_NOT_DETECTED_ALTERA_IN_RESET
       0DE0  _RESET_VECTOR_init
       0DE4  _TRANSLATE_RESET_VECTOR
       0E1A  _TRANSLATE_RESET_VECTOR1
       0E50  _CONFIGURE_ALTERA
       0E57  _PROCESS_RESET_VECTOR
       0E5E  _ALIGNMENT_CHECK
       0E68  _PROCESS_ALIGNMENT_CHECK
       0EA4  _PROCESS_ALIGNMENT_CHECK2
       0EE0  _PROCESS_SAMPLE12_COMPARE
       0F21  _PROCESS_SAMPLE34_COMPARE
       0F62  _PROCESS_SAMPLE56_COMPARE
       0FA3  _PROCESS_SAMPLE78_COMPARE
       0FE4  _PROCESS_GROUP_COMPARE1
       0FF4  _PROCESS_GROUP_COMPARE2
       1004  _PROCESS_HD_SD_COMPARE
       101A  _Audio1_Detect
       103C  _PROCESS_AUDIO1_DETECT
       1041  _Audio2_Detect
       1063  _PROCESS_AUDIO2_DETECT
       1068  _Audio3_Detect
       108A  _PROCESS_AUDIO3_DETECT
       108F  _Audio4_Detect
       10B1  _PROCESS_AUDIO4_DETECT
       10B6  _COMPARE_AUDIO1_AUDIO2
       10D5  _COMPARE_AUDIO3_AUDIO4
       10F4  _COMPARE_AUDIO5_AUDIO6
       1113  _COMPARE_AUDIO7_AUDIO8
       1132  _PROCESS_AUDIO_INFORMATION
       11A6  _SAMPLE_COUNT
       11AF  _SAMPLE_COMPARE
       11C4  _TRANSLATE_INPUT
       11DA  _DEBOUNCE_INPUT
       11F7  _TRANSLATE_ERROR2
       1214  _DEBOUNCE_ERROR2
       1231  _TRANSLATE_ERROR3
       124E  _DEBOUNCE_ERROR3
       126B  _TRANSLATE_ERROR4
       1288  _DEBOUNCE_ERROR4
       12A5  _TRANSLATE_ERROR2_2
       12C2  _DEBOUNCE_ERROR2_2
       12DF  _TRANSLATE_ERROR2_3
       12FC  _DEBOUNCE_ERROR2_3
       1319  _TRANSLATE_ERROR2_4
       1336  _DEBOUNCE_ERROR2_4
       1353  _PROCESS_DIP_SWITCHES
       13A4  _PROCESS_AUDIO_FORMAT
       142B  _timer0_init
       1439  _timer0_ovf_isr
       14A5  _timer1_init
       14C6  _STARTUP_TIME
       1574  _REFRESH_TIME
       1624  _timer1_ovf_isr
       1736  _can_rx_isr
       19D1  _CANRX
       1ACA  _getMessageCrc
       1AF7  _getMessageCrc1
       1B24  _CANreset
       1CAB  _CANinit
       1CCD  _MultiFrameMessageTransmission
       1F1B  _MultiFrameMessageTransmission1
       2105  _CANTX
       220B  _CANTX_BUFFER_CHECK
       2265  _MOB_ERROR_CHECKER
       228C  _STANDBY_MODE
       2292  _ENABLE_MODE
       22B1  _CAN_FUNCTIONS
       22CC  _PARAMETER_UPDATE
       239E  _DATA_SETUP
       2680  _CAN_TX_TIMER
       2B9D  _DASHBOARD_RESPONSE_SETUP
       3E01  _SAVE_INFORMATION_EEPROM
       3E25  _RESTORE_INFORMATION_EEPROM
       3E52  _MESSAGE_CREATOR_PARAMETER_40
       3F9B  _MESSAGE_CREATOR_PARAMETER_23
       402E  _MESSAGE_CREATOR_PARAMETER_23_RESPONSE
       4099  _wait
       40A1  _INVERT_DATA
       40AD  _MIRROR
       40D9  _strlen
       40E5  push_arg4
       40E7  push_arg2
       40EA  div32u
       40EC  mod32u
       40F0  div32s
       40F2  mod32s
       411E  long_div_prolog
       4131  long_div_epilog
       4141  tst_R16_R19
       4146  tst_R24_R27
       414B  neg_R24_R27
       4154  pop_xgset30FC
       415D  pop_xgsetF0FC
       4168  push_xgsetF0FC
       416A  push_xgset30FC
       416C  push_xgset00FC
       416E  push_xgset003C
       4173  push_xgset300C
       4178  pop_xgset300C
       417D  push_xgsetF00C
       4184  pop_xgsetF00C
       418B  push_xgset303C
       4192  pop_xgset303C
       4199  push_xgsetF03C
       41A2  pop_xgsetF03C
       41AB  neg32
       41B4  lsl16
       41BB  asgnblk
       41D3  _EEPROMread_extIO
       41DA  _EEPROMwrite_extIO
       41E9  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0222 =    546. bytes (rel,con,ram)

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
       0251  _signal_status_change
       0252  _save_settings
       0253  _psdi_format
       0254  _paes1_lock
       0255  _paes2_lock
       0256  _paes3_lock
       0257  _paes4_lock
       0258  _pod31_mode
       0259  _auto_swap
       0322  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0322   04AA =   1194. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0322  _ALTERA18
       0322  __bss_start
       0323  _ALTERA17
       0324  _ALTERA16
       0325  _ALTERA15
       0326  _ALTERA14
       0327  _ALTERA13
       0328  _ALTERA12
       0329  _ALTERA11
       032A  _ALTERA10
       032B  _ALTERA9
       032C  _ALTERA8
       032D  _ALTERA7
       032E  _ALTERA6
       032F  _ALTERA5
       0330  _ALTERA4
       0331  _ALTERA3
       0332  _ALTERA2
       0333  _ALTERA1
       0334  _ALTERA_BUFFER_in
       0384  _ALTERA_BUFFER_out
       03D4  _aes4_led
       03D5  _aes3_led
       03D6  _aes2_led
       03D7  _aes1_led
       03D8  _reset_counter1
       03D9  _reset_counter
       03DA  _previous_sd_hd
       03DB  _error2_4_counter
       03DD  _error2_3_counter
       03DF  _error2_2_counter
       03E1  _error4_counter
       03E3  _error3_counter
       03E5  _error2_counter
       03E7  _switch2_4_counter
       03E9  _switch2_3_counter
       03EB  _switch2_2_counter
       03ED  _switch2_1_counter
       03EF  _switch4_counter
       03F1  _switch3_counter
       03F3  _switch2_counter
       03F5  _switch1_counter
       03F7  _switch2_4
       03F8  _switch2_3
       03F9  _switch2_2
       03FA  _switch2_1
       03FB  _release2_4
       03FC  _release2_3
       03FD  _release2_2
       03FE  _release2_1
       03FF  _switch4
       0400  _switch3
       0401  _switch2
       0402  _switch1
       0403  _release4
       0404  _release3
       0405  _release2
       0406  _release1
       0407  _RESET_VECTOR1
       0408  _RESET_VECTOR
       0409  _uart0_rx
       0413  _audio2
       0414  _audio1
       0415  _os
       0416  _CANPAGE_temp
       0417  _dashboard_counter_buffer
       04DF  _canbus_status_buffer
       04EE  _message_test_buffer
       0552  _MOb_buffer
       0633  _pauto_swap
       0634  _ppod31_mode
       0635  _pgroup_sel2
       0636  _pgroup_sel1
       0637  _ParamWebsite
       063B  _ParamName
       063F  _ParameterWebsite
       0643  _ParameterName
       0647  _ParamManuName
       064B  _ParamSoftwareRev
       064F  _ParamBoardRev
       0653  _ParamProductName
       0657  _ParameterManu
       065B  _ParameterSoftware
       065F  _ParameterBoard
       0663  _ParameterProduct
       0667  _MenuName1
       066B  _MenuName0
       066F  _MenuName
       0673  _MenuSet1
       0677  _MenuSet
       067B  _Menu3OID
       067F  _Menu2OID
       0683  _Menu1OID
       0687  _Menu0OID
       068B  _ParamOIDS
       068F  _Parameter35
       0693  _Parameter34
       0697  _Parameter33
       069B  _Parameter32
       069F  _Parameter31
       06A3  _Parameter27
       06A7  _Parameter26
       06AB  _Parameter25
       06AF  _Parameter24
       06B3  _Parameter23
       06B7  _Parameter22
       06BB  _Parameter21
       06BF  _Current_Message_Parameter
       06C3  _Current_Message
       07C7  _aes4_lock
       07C8  _aes3_lock
       07C9  _aes2_lock
       07CA  _aes1_lock
       07CB  _sdi_format
       07CC  __bss_end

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

