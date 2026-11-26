NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                        func_lit   0094   0080 =    128. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0094  __func_lit_start
       0114  __func_lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             lit   0114   031E =    798. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0114  _Menu0OID_Message
       0114  __lit_start
       0126  _Menu2OID_Message
       016C  _Menu4OID_Message
       0176  _Menu5OID_Message
       017C  _Menu1OID_Message
       018E  _ParamOIDS_Message
       01E0  _Response51_Message
       01ED  _Response52_Message
       01FC  _Response53_Message
       0208  _Response54_Message
       0212  _Response55_Message
       021C  _Response56_Message
       0228  _Response57_Message
       0232  _crcTable
       0432  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   0432   0799 =   1945. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0432  __idata_start
       0BCB  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0BCC   13AEA =  80618. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       05E6  __text_start
       05E6  __start
       0608  _exit
       0609  _wait
       0611  _port_init
       062B  _watchdog_init
       0630  _initialization
       0647  _DATA_INITIALIZATION
       0652  _HEX2STRING
       06B6  _INVERT_DATA
       06C2  _INVERT_INT_DATA
       06CD  _MIRROR
       06F9  _REFRESH_LEDS
       09FE  _AUDIO_SYNC_CHECK
       0A34  _SD_CLOCK_PHASE_CHECK
       0ABE  _PROCESS_AUDIO_INFORMATION
       0AD5  _ALTERA_SORT
       169F  _main
       18D1  _READ_GPI
       1930  _DEBOUNCE_GPI1
       194F  _DEBOUNCE_GPI2
       196E  _READ_DIP_SWITCHES
       1972  _PROCESS_DIP_SWITCHES
       19B6  _SD_RESET
       19F0  _VOLUME_Table
       1A15  _ALTERA_ALIGNMENT_CHECK
       1A58  _adc_init
       1A63  _AD_CONVERTER_RESULT
       1A96  _AD_CONVERTER_SETUP
       1AC3  _ADDRESS_TABLE
       1BA7  _ALTERA_RESET
       1BB1  _write_data
       1BC2  _read_data
       1BD2  _read_data1
       1BE2  _read_data2
       1BF2  _ALTERA_read_write
       1C17  _ALTERA_read_write_data
       1C32  _EEPROM_initialization
       1C36  _SAVE_DATA
       1C47  _READ_BOARD_ISSUE
       1C5A  _init_SHARC
       1C5C  _SHARC_RESET
       1C67  _READ_GS1559_STATUS
       1C73  _PROCESS_SDI_LOCK_STATUS
       1C90  _PROCESS_HD_SD_CONTROL
       1C98  _init_CS8416
       1CB0  _CS8416_write_ALL
       1CC1  _CS8416_write1
       1CD0  _CS8416_write2
       1CDF  _CS8416_write_data
       1CF0  _CS8416_read1
       1D04  _CS8416_read2
       1D18  _CS8416_read_data
       1D28  _CS8416_READ_LOCK_ALL
       1D3F  _RESET_CS8416
       1D9F  _PARAMETER_UPDATE
       2168  _DATA_SETUP
       2282  _CAN_TX_TIMER
       2B1A  _DASHBOARD_RESPONSE_SETUP
       55A9  _MESSAGE_CREATOR_WEBSITE_RESPONSE
       55F0  _MESSAGE_CREATOR_WEBSITE
       5655  _MESSAGE_CREATOR_SUPPLIER_RESPONSE
       569C  _MESSAGE_CREATOR_SUPPLIER
       5701  _MESSAGE_CREATOR_PRODUCT_RESPONSE
       5748  _MESSAGE_CREATOR_PRODUCT
       57AD  _MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE
       5800  _MESSAGE_CREATOR_SOFTWARE_REVISION
       5865  _MESSAGE_CREATOR_NAME_RESPONSE
       58AC  _MESSAGE_CREATOR_NAME
       5911  _MESSAGE_CREATOR_PARAMETER_24
       5AC3  _MESSAGE_CREATOR_PARAMETER_22
       5C28  _MESSAGE_CREATOR_PARAMETER_23
       5D8F  _MESSAGE_CREATOR_PARAMETER_2D
       5DF4  _MESSAGE_CREATOR_PARAMETER_2D_RESPONSE
       5F12  _MESSAGE_CREATOR_PARAMETER_2E
       5FCD  _MESSAGE_CREATOR_PARAMETER_2F
       6032  _MESSAGE_CREATOR_PARAMETER_2F_RESPONSE
       61B9  _MESSAGE_CREATOR_PARAMETER_210
       6328  _MESSAGE_CREATOR_PARAMETER_214
       6465  _MESSAGE_CREATOR_PARAMETER_215
       6520  _MESSAGE_CREATOR_PARAMETER_51
       6586  _MESSAGE_CREATOR_PARAMETER_52
       65EC  _MESSAGE_CREATOR_PARAMETER_52_RESPONSE
       6633  _MESSAGE_CREATOR_PARAMETER_615_715_RESPONSE
       667A  _MESSAGE_CREATOR_PARAMETER_53
       66E0  _MESSAGE_CREATOR_PARAMETER_53_RESPONSE
       6727  _MESSAGE_CREATOR_PARAMETER_54
       678D  _MESSAGE_CREATOR_PARAMETER_55
       67F2  _MESSAGE_CREATOR_PARAMETER_56
       6858  _MESSAGE_CREATOR_PARAMETER_57
       68BD  _MESSAGE_CREATOR_PARAMETER_HEADER
       69F2  _MESSAGE_CREATOR_PARAMETER_HEADER_RESPONSE
       6A85  _MESSAGE_CREATOR_PARAMETER_ACMOD
       6BBD  _MESSAGE_CREATOR_PARAMETER_ACMOD_RESPONSE
       6C60  _MESSAGE_CREATOR_PARAMETER_AC3LFEON
       6D80  _MESSAGE_CREATOR_PARAMETER_AC3LFEON_RESPONSE
       6E23  _MESSAGE_CREATOR_PARAMETER_DATARATE
       6F8F  _MESSAGE_CREATOR_PARAMETER_DATARATE_RESPONSE
       7032  _MESSAGE_CREATOR_PARAMETER_AC3CLEV
       715A  _MESSAGE_CREATOR_PARAMETER_AC3CLEV_RESPONSE
       71FD  _MESSAGE_CREATOR_PARAMETER_AC3SLEV
       7325  _MESSAGE_CREATOR_PARAMETER_AC3SLEV_RESPONSE
       73C8  _MESSAGE_CREATOR_PARAMETER_AC3DIALNORM
       7596  _MESSAGE_CREATOR_PARAMETER_AC3DIALNORM_RESPONSE
       7639  _MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM
       7759  _MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM_RESPONSE
       77FC  _MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX
       7924  _MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX_RESPONSE
       79C7  _MESSAGE_CREATOR_PARAMETER_615_715
       7A39  _MESSAGE_CREATOR_PARAMETER_LTRT_CLEV
       7B71  _MESSAGE_CREATOR_PARAMETER_LTRT_CLEV_RESPONSE
       7C14  _MESSAGE_CREATOR_PARAMETER_LTRT_SLEV
       7D4C  _MESSAGE_CREATOR_PARAMETER_LTRT_SLEV_RESPONSE
       7DEF  _MESSAGE_CREATOR_PARAMETER_LORO_CLEV
       7F27  _MESSAGE_CREATOR_PARAMETER_LORO_CLEV_RESPONSE
       7FCA  _MESSAGE_CREATOR_PARAMETER_LORO_SLEV
       8102  _MESSAGE_CREATOR_PARAMETER_LORO_SLEV_RESPONSE
       81A5  _MESSAGE_CREATOR_MENU_NAME1
       81EB  _MESSAGE_CREATOR_MENU_NAME2
       8231  _MESSAGE_CREATOR_MENU_NAME3
       8278  _MESSAGE_CREATOR_MENU_NAME4
       82BF  _MESSAGE_CREATOR_MENU_NAME5
       8306  _MESSAGE_CREATOR_MENU_SET1
       834B  _MESSAGE_CREATOR_MENU_SET2
       8391  _MESSAGE_CREATOR_PARAMETER_41
       83FE  _MESSAGE_CREATOR_PARAMETER_42
       846B  _MESSAGE_CREATOR_PARAMETER_43
       84D8  _MESSAGE_CREATOR_PARAMETER_71
       8599  _MESSAGE_CREATOR_PARAMETER_72
       86B2  _MESSAGE_CREATOR_PARAMETER_72_RESPONSE
       8732  _MESSAGE_CREATOR_PARAMETER_73
       885C  _MESSAGE_CREATOR_PARAMETER_74
       898D  _MESSAGE_CREATOR_PARAMETER_75
       89F6  _MESSAGE_CREATOR_PARAMETER_75_RESPONSE
       8A4E  _MESSAGE_CREATOR_PARAMETER_76
       8AB7  _MESSAGE_CREATOR_PARAMETER_76_RESPONSE
       8B0F  _MESSAGE_CREATOR_PARAMETER_77
       8B78  _MESSAGE_CREATOR_PARAMETER_77_RESPONSE
       8BCF  _MESSAGE_CREATOR_PARAMETER_7F
       8CE2  _MESSAGE_CREATOR_PARAMETER_78
       8D4B  _MESSAGE_CREATOR_PARAMETER_78_RESPONSE
       8DA1  _MESSAGE_CREATOR_PARAMETER_7C
       8E07  _MESSAGE_CREATOR_PARAMETER_7C_RESPONSE
       8E4E  _MESSAGE_CREATOR_PARAMETER_7A
       8EB4  _MESSAGE_CREATOR_PARAMETER_7A_RESPONSE
       8EFB  _MESSAGE_CREATOR_PARAMETER_7B
       8F61  _MESSAGE_CREATOR_PARAMETER_7B_RESPONSE
       8FA8  _MESSAGE_CREATOR_PARAMETER_7D
       90F0  _MESSAGE_CREATOR_PARAMETER_31
       9205  _SAVE_INFORMATION_EEPROM
       920B  _RESTORE_INFORMATION_EEPROM
       9214  _timer0_init
       9222  _timer0_ovf_isr
       92BC  _timer1_init
       92DD  _STARTUP_TIME
       938B  _HEARTBEAT_TIME
       9399  _DASHBOARD_TIME
       93A7  _REFRESH_TIME
       9457  _timer1_ovf_isr
       9544  _can_rx_isr
       97E6  _CANRX
       98F8  _getMessageCrc
       9925  _getMessageCrc1
       9952  _CANreset
       9B9A  _CAN_setup
       9BA0  _CANinit
       9BBE  _MultiFrameMessageTransmission
       9E0B  _MultiFrameMessageTransmission1
       9FF4  _CANTX
       A0E7  _CANTX_BUFFER_CHECK
       A141  _MOB_ERROR_CHECKER
       A168  _STANDBY_MODE
       A16E  _ENABLE_MODE
       A18D  _CAN_FUNCTIONS
       A1A6  _init_CAT552
       A1A8  _CAT552_RESET
       A1B3  _RESET_DOLBY
       A1F6  _DOLBY_DECODER_STATUS
       A203  _DOLBY_CAT552_AUDIO_ERROR_CHECK
       A25B  _strlen
       A267  push_arg4
       A269  push_arg2
       A26C  div32u
       A26E  mod32u
       A272  div32s
       A274  mod32s
       A2A0  long_div_prolog
       A2B3  long_div_epilog
       A2C3  tst_R16_R19
       A2C8  tst_R24_R27
       A2CD  neg_R24_R27
       A2D6  pop_xgsetF0FC
       A2E1  push_xgsetF0FC
       A2E3  push_xgset30FC
       A2E5  push_xgset00FC
       A2E7  push_xgset003C
       A2EC  push_xgset300C
       A2F1  pop_xgset300C
       A2F6  push_xgsetF00C
       A2FD  pop_xgsetF00C
       A304  push_xgset303C
       A30B  pop_xgset303C
       A312  push_xgsetF03C
       A31B  pop_xgsetF03C
       A324  neg32
       A32D  asgnblk
       A345  _EEPROMread_extIO
       A34C  _EEPROMwrite_extIO
       A35B  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0799 =   1945. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  _mod_address
       0100  __data_start
       0101  _dialnorm_counter
       0102  _slot_address
       0103  _pslot_address
       0104  _Dolby_card_installed
       0105  _speaker_mute
       0106  _volume_level
       0107  _raw_data_tx
       0108  _SD_ch1_sample_count
       0109  _SD_ch2_sample_count
       010A  _SD_ch3_sample_count
       010B  _SD_ch4_sample_count
       010C  _audio_sync_error_checker
       010E  _audio_sync_error_counter_constant
       0110  _error1
       0111  _sd_clock_phase_error_checker
       0113  _sd_clock_phase_error_counter_constant
       0115  _error2
       0116  _global_reset_error_checker
       0118  _reset_enable
       0119  _error_checker
       011B  _error_counter_constant
       011D  _error0
       011E  _sd_reset_only
       011F  _dip_switch_enabled
       0120  _sd_audio_stable_counter
       0121  _audio_groups_enabled
       0122  _gpi
       0123  _sdi_no_lock_occurred
       0124  _board_revision
       0125  _ad_result
       0127  _ad_flag
       0128  _ad_counter
       012A  _counter
       012B  _data_sync_verified
       012C  _CD
       012D  _lock_status
       012E  _lock_counter
       0130  _dashboard_enabled
       0131  _create_message
       0132  _no_more_programs
       0133  _datarate_count
       0134  _program_count
       0135  _sdi_change
       0136  _volume_status_change
       0137  _pdialnorm_settings
       0138  _ppcm_delay
       0139  _unity_gain
       013A  _punity_gain
       013B  _save_settings
       013C  _line_number_MSB
       013D  _line_number_LSB
       013E  _max_programs
       013F  _parameter_change
       0140  _parameter_tx_complete
       0141  _parameter_refresh
       0142  _aes1_lock
       0143  _aes2_lock
       0144  _aes3_lock
       0145  _aes4_lock
       0146  _aes5_lock
       0147  _aes6_lock
       0148  _aes7_lock
       0149  _aes8_lock
       014A  _aes_lock1
       014B  _aes_lock2
       014C  _paes1_lock
       014D  _paes2_lock
       014E  _paes3_lock
       014F  _paes4_lock
       0150  _paes5_lock
       0151  _paes6_lock
       0152  _paes7_lock
       0153  _paes8_lock
       0154  _paes_lock1
       0155  _paes_lock2
       0156  _psdi_format
       0157  _frame_tx
       07FF  _destination_address
       0800  _message_type
       0801  _message_type_response
       0802  _length
       0803  _flags
       0804  _frame_count
       0805  _mob_temp
       0806  _allow_tx
       0807  _completed_CAN_tx
       0808  _command_response
       0809  _start_parameter_dump
       080A  _time_elasped
       080E  _timer_constant
       0812  _message_index
       0813  _MOB_test_buffer
       0845  _MOB_test_index
       0846  _MOB_read_buffer
       0878  _source_test_index
       0879  _canbus_status
       087A  _canbus_status_page_hold
       087B  _reboot_device
       087C  _pointer_index
       087D  _interrupt_counter
       087F  _dashboard_initializing
       0880  _tx_interrupt_counter
       0882  _can_data_rx
       0884  _dashboard_index
       0885  _MOB_error_counter
       0887  _dashboard_count
       0888  _MOB_buffer_free
       0889  _MOB_error
       088A  _Dolby_decoder_functioning
       088B  _Dolby_card_status
       088C  _dolby_counter
       088E  _pDolby_decoder_functioning
       088F  _cat_error_counter
       0890  _cat552_map_error_flag
       0891  _cat552_error_flag
       0892  _Dolby_card_stable
       0893  _dolby_audio_cat_error
       0894  _dolby_audio_cat_error_counter
       0896  _dolby_error_check_complete
       0897  _dolby_audio_cat_not_error_counter
       0899  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0899   0803 =   2051. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0899  __bss_start
       0899  _vertical_sync_counter
       089A  _vertical_sync_received
       089B  _Emb_Astatus
       089D  _SD_Astatus_clock_phase
       089E  _Dolby_Astatus
       089F  _Audio_sync_flag
       08A0  _aes4_chact
       08A1  _aes3_chact
       08A2  _aes2_chact
       08A3  _aes1_chact
       08A4  _calibration_data
       08A5  _input_selected
       08A6  _audio_status
       08A7  _sd_fifo_full
       08A8  _group1_mux_detect
       08A9  _gpi2_counter
       08AB  _gpi1_counter
       08AD  _gpi2_release
       08AE  _gpi2_pressed
       08AF  _gpi1_release
       08B0  _gpi1_pressed
       08B1  _pgpi2_status
       08B2  _pgpi1_status
       08B3  _gpi2_status
       08B4  _gpi1_status
       08B5  _pgpo2_active
       08B6  _pgpo1_active
       08B7  _gpo2_active
       08B8  _gpo1_active
       08B9  _sd_audio_stable
       08BA  _dip_switches
       08BB  _reset_counter
       08BD  _pgpi
       08BE  _ad_result_lower
       08BF  _ad_result_upper
       08C0  _altera_buffer_constant
       08C2  _ALTERA_BUFFER_in
       0A7A  _ALTERA_BUFFER_out
       0C32  _dvb_asi
       0C33  _gs1559_locked
       0C34  _lock59
       0C35  _sdi_format
       0C36  _psmpte
       0C37  _sd_hd
       0C38  _smpte
       0C39  _rc_byp
       0C3A  _Adata
       0C3B  _Aformat
       0C3C  _Astatus
       0C3D  _Response57
       0C41  _Response56
       0C45  _Response55
       0C49  _Response54
       0C4D  _Response53
       0C51  _Response52
       0C55  _Response51
       0C59  _Current_Message_Parameter
       0C5D  _MenuSet2
       0C61  _MenuSet1
       0C65  _MenuSet
       0C69  _Menu6OID
       0C6D  _Menu5OID
       0C71  _Menu4OID
       0C75  _Menu3OID
       0C79  _Menu2OID
       0C7D  _Menu1OID
       0C81  _Menu0OID
       0C85  _ParamOIDS
       0C89  _Current_Message
       0D8D  _pframerate
       0D8E  _pdolbye_config
       0D8F  _plock625
       0D90  _plock525
       0D91  _plock60_5994
       0D92  _plock720
       0D93  _plock1080
       0D94  _pframe_rate_60
       0D95  _pframe_rate_50
       0D96  _phd
       0D97  _psd
       0D98  _pvanc_detected
       0D99  _ploro_slev
       0DA1  _ploro_clev
       0DA9  _pltrt_slev
       0DB1  _pltrt_clev
       0DB9  _pdmixmod
       0DC1  _pxbsi1e
       0DC9  _pdialnorm
       0DD1  _plfeon
       0DD9  _pdsurmod
       0DE1  _pslev
       0DE9  _pclev
       0DF1  _pacmod
       0DF9  _dolby_card_active4_change
       0DFA  _dolby_card_active3_change
       0DFB  _dolby_card_active2_change
       0DFC  _pdolby_card_active
       0DFD  _pvolume_lower
       0DFE  _pvolume_upper
       0DFF  _raw_dolby_card_active
       0E00  _dolby_card_active
       0E01  _pcm_delay
       0E02  _dialnorm_change
       0E03  _audio_group_detect
       0E04  _loro_slev
       0E0C  _loro_clev
       0E14  _ltrt_slev
       0E1C  _ltrt_clev
       0E24  _dmixmod
       0E2C  _xbsi1e
       0E34  _dialnorm
       0E3C  _lfeon
       0E44  _dsurmod
       0E4C  _slev
       0E54  _clev
       0E5C  _bsmod
       0E64  _acmod
       0E6C  _program_id
       0E74  _segment_id
       0E7C  _pdatarate
       0E84  _datarate
       0E8C  _framerate
       0E8D  _dolbye_config
       0E8E  _aes_volume_lower
       0E8F  _aes_volume_upper
       0E90  _volume_lower
       0E91  _volume_upper
       0E92  _phd_audio_clock
       0E93  _hd_audio_clock
       0E94  _aes8_compressed
       0E95  _aes7_compressed
       0E96  _aes6_compressed
       0E97  _aes5_compressed
       0E98  _aes4_compressed
       0E99  _aes3_compressed
       0E9A  _aes2_compressed
       0E9B  _aes1_compressed
       0E9C  _aes8_format
       0E9D  _aes7_format
       0E9E  _aes6_format
       0E9F  _aes5_format
       0EA0  _aes4_format
       0EA1  _aes3_format
       0EA2  _aes2_format
       0EA3  _aes1_format
       0EA4  _pline_number_LSB
       0EA5  _pline_number_MSB
       0EA6  _vanc_detected
       0EA7  _lock60_5994
       0EA8  _lock625
       0EA9  _lock525
       0EAA  _lock720
       0EAB  _lock1080
       0EAC  _frame_rate_60
       0EAD  _frame_rate_50
       0EAE  _hd
       0EAF  _sd
       0EB0  _dialnorm_settings
       0EB1  _MOb_buffer
       0F92  _CANPAGE_temp
       0F93  _dashboard_counter_buffer
       105B  _canbus_status_buffer
       106A  _message_test_buffer
       109C  __bss_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   004C =     76. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\iccv7avr\lib\crtatmega.o	[ crtatmega.s ]
v100w.o	[ v100w.c ]
M6205A.o	[ M6205A.c ]
ADC.o	[ ADC.c ]
altera.o	[ altera.c ]
eeprom.o	[ eeprom.c ]
sharc.o	[ sharc.c ]
gennum.o	[ gennum.c ]
cs84xx.o	[ cs84xx.c ]
Dashboard2.o	[ Dashboard2.c ]
CAN-05.o	[ CAN ]
CAT552.o	[ CAT552.c ]
<library>	[ strlen.s, asave.s, div32.s, gpop5.s, gpush.s, gpushx.s, gpushz.s, gpusha.s, gpushb.s, lneg.s, struct.s ]
[ eepromrm169.s, eepromwm169.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x3c

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

