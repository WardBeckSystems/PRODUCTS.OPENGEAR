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
                             lit   0110   02EE =    750. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0110  _Menu5OID_Message
       0110  __lit_start
       011A  _ParamOIDS_Message
       0160  _Menu0OID_Message
       016E  _Menu1OID_Message
       017C  _Menu2OID_Message
       019E  _Menu4OID_Message
       01AC  _Response51_Message
       01B9  _Response52_Message
       01C8  _Response53_Message
       01D4  _Response54_Message
       01DE  _Response55_Message
       01E8  _Response56_Message
       01F4  _Response57_Message
       01FE  _crcTable
       03FE  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   03FE   05D9 =   1497. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       03FE  __idata_start
       09D7  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   09D8   1199C =  72092. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       04EC  __text_start
       04EC  __start
       050E  _exit
       050F  _wait
       0517  _port_init
       0531  _watchdog_init
       0536  _initialization
       054D  _DATA_INITIALIZATION
       056A  _HEX2STRING
       05CE  _INVERT_DATA
       05DA  _INVERT_INT_DATA
       05E5  _MIRROR
       0611  _REFRESH_LEDS
       0980  _AUDIO_SYNC_CHECK
       09B6  _SD_CLOCK_PHASE_CHECK
       0A40  _PROCESS_AUDIO_INFORMATION
       0A57  _ALTERA_SORT
       162D  _main
       1860  _SHIFT_OUT_LEDS
       188F  _SHIFT_OUT
       18A2  _READ_GPI
       1901  _DEBOUNCE_GPI1
       1920  _DEBOUNCE_GPI2
       193F  _READ_DIP_SWITCHES
       1943  _PROCESS_DIP_SWITCHES
       1987  _SD_RESET
       19C1  _VOLUME_Table
       19E6  _ALTERA_ALIGNMENT_CHECK
       1A29  _adc_init
       1A34  _AD_CONVERTER_RESULT
       1A67  _AD_CONVERTER_SETUP
       1A94  _ADDRESS_TABLE
       1B78  _ALTERA_RESET
       1B82  _write_data
       1B93  _read_data
       1BA3  _read_data1
       1BB3  _read_data2
       1BC3  _ALTERA_read_write
       1BE8  _ALTERA_read_write_data
       1C03  _init_SHARC
       1C05  _SHARC_RESET
       1C10  _READ_GS1559_STATUS
       1C1C  _PROCESS_SDI_LOCK_STATUS
       1C39  _PROCESS_HD_SD_CONTROL
       1C41  _init_CS8416
       1C59  _CS8416_write_ALL
       1C6A  _CS8416_write1
       1C79  _CS8416_write2
       1C88  _CS8416_write_data
       1C99  _CS8416_read1
       1CAD  _CS8416_read2
       1CC1  _CS8416_read_data
       1CD1  _CS8416_READ_LOCK_ALL
       1CE8  _RESET_CS8416
       1D48  _SAVE_DATA
       1D59  _PARAMETER_UPDATE
       216A  _DATA_SETUP
       2284  _CAN_TX_TIMER
       2BD8  _DASHBOARD_RESPONSE_SETUP
       4DFE  _MESSAGE_CREATOR_WEBSITE_RESPONSE
       4E45  _MESSAGE_CREATOR_WEBSITE
       4EAB  _MESSAGE_CREATOR_SUPPLIER_RESPONSE
       4EF2  _MESSAGE_CREATOR_SUPPLIER
       4F58  _MESSAGE_CREATOR_PRODUCT_RESPONSE
       4F9F  _MESSAGE_CREATOR_PRODUCT
       5005  _MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE
       5058  _MESSAGE_CREATOR_SOFTWARE_REVISION
       50BE  _MESSAGE_CREATOR_NAME_RESPONSE
       5105  _MESSAGE_CREATOR_NAME
       516A  _MESSAGE_CREATOR_PARAMETER_24
       531B  _MESSAGE_CREATOR_PARAMETER_2D
       5381  _MESSAGE_CREATOR_PARAMETER_2D_RESPONSE
       549F  _MESSAGE_CREATOR_PARAMETER_2F
       5505  _MESSAGE_CREATOR_PARAMETER_2F_RESPONSE
       568C  _MESSAGE_CREATOR_PARAMETER_210
       57FB  _MESSAGE_CREATOR_PARAMETER_214
       5938  _MESSAGE_CREATOR_PARAMETER_52
       599E  _MESSAGE_CREATOR_PARAMETER_52_RESPONSE
       59E5  _MESSAGE_CREATOR_PARAMETER_53
       5A4B  _MESSAGE_CREATOR_PARAMETER_53_RESPONSE
       5A92  _MESSAGE_CREATOR_PARAMETER_56
       5AF8  _MESSAGE_CREATOR_PARAMETER_57
       5B5D  _MESSAGE_CREATOR_PARAMETER_HEADER
       5C92  _MESSAGE_CREATOR_PARAMETER_HEADER_RESPONSE
       5D25  _MESSAGE_CREATOR_PARAMETER_ACMOD
       5E5D  _MESSAGE_CREATOR_PARAMETER_ACMOD_RESPONSE
       5F00  _MESSAGE_CREATOR_PARAMETER_AC3LFEON
       6020  _MESSAGE_CREATOR_PARAMETER_AC3LFEON_RESPONSE
       60C3  _MESSAGE_CREATOR_PARAMETER_AC3CLEV
       61EB  _MESSAGE_CREATOR_PARAMETER_AC3CLEV_RESPONSE
       628E  _MESSAGE_CREATOR_PARAMETER_AC3SLEV
       63B6  _MESSAGE_CREATOR_PARAMETER_AC3SLEV_RESPONSE
       6459  _MESSAGE_CREATOR_PARAMETER_AC3DIALNORM
       6627  _MESSAGE_CREATOR_PARAMETER_AC3DIALNORM_RESPONSE
       66CA  _MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX
       67F2  _MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX_RESPONSE
       6895  _MESSAGE_CREATOR_PARAMETER_LTRT_CLEV
       69CD  _MESSAGE_CREATOR_PARAMETER_LTRT_CLEV_RESPONSE
       6A70  _MESSAGE_CREATOR_PARAMETER_LTRT_SLEV
       6BA8  _MESSAGE_CREATOR_PARAMETER_LTRT_SLEV_RESPONSE
       6C4B  _MESSAGE_CREATOR_PARAMETER_LORO_CLEV
       6D83  _MESSAGE_CREATOR_PARAMETER_LORO_CLEV_RESPONSE
       6E26  _MESSAGE_CREATOR_PARAMETER_LORO_SLEV
       6F5E  _MESSAGE_CREATOR_PARAMETER_LORO_SLEV_RESPONSE
       7001  _MESSAGE_CREATOR_MENU_NAME1
       7047  _MESSAGE_CREATOR_MENU_NAME2
       708D  _MESSAGE_CREATOR_MENU_NAME3
       70D4  _MESSAGE_CREATOR_MENU_NAME4
       711B  _MESSAGE_CREATOR_MENU_SET1
       7160  _MESSAGE_CREATOR_MENU_SET2
       71A6  _MESSAGE_CREATOR_PARAMETER_72
       72C3  _MESSAGE_CREATOR_PARAMETER_71
       7385  _MESSAGE_CREATOR_PARAMETER_72_RESPONSE
       7404  _MESSAGE_CREATOR_PARAMETER_73
       752E  _MESSAGE_CREATOR_PARAMETER_73_RESPONSE
       75B2  _MESSAGE_CREATOR_PARAMETER_73_RESPONSE_SET
       7605  _MESSAGE_CREATOR_PARAMETER_71_RESPONSE
       76B1  _MESSAGE_CREATOR_PARAMETER_7F
       77C4  _MESSAGE_CREATOR_PARAMETER_7D
       7929  _MESSAGE_CREATOR_PARAMETER_8F
       7A52  _SAVE_INFORMATION_EEPROM
       7A58  _RESTORE_INFORMATION_EEPROM
       7A61  _init_CAT552
       7A63  _CAT552_RESET
       7A6E  _RESET_DOLBY
       7AB1  _DOLBY_DECODER_STATUS
       7ABE  _DOLBY_CAT552_AUDIO_ERROR_CHECK
       7B16  _timer0_init
       7B24  _timer0_ovf_isr
       7BBD  _timer1_init
       7BDE  _STARTUP_TIME
       7C8C  _HEARTBEAT_TIME
       7C9A  _DASHBOARD_TIME
       7CA8  _REFRESH_TIME
       7D58  _timer1_ovf_isr
       7E45  _can_rx_isr
       8101  _CANRX
       81F7  _CANRX_buffer
       82E4  _getMessageCrc
       8312  _getMessageCrc1
       8340  _CANreset
       86E8  _CAN_setup
       86EE  _CANinit
       8711  _MultiFrameMessageTransmission
       895F  _MultiFrameMessageTransmission1
       8B49  _MultiFrameMessageReception
       8D7E  _CANTX
       8E72  _CANTX_BUFFER_CHECK
       8ECD  _MOB_ERROR_CHECKER
       8EF5  _STANDBY_MODE
       8EFB  _ENABLE_MODE
       8F1B  _CAN_FUNCTIONS
       8F36  _canReset
       9030  _canInit
       90A4  _strlen
       90B0  push_arg4
       90B2  push_arg2
       90B5  div32u
       90B7  mod32u
       90BB  div32s
       90BD  mod32s
       90E9  long_div_prolog
       90FC  long_div_epilog
       910C  tst_R16_R19
       9111  tst_R24_R27
       9116  neg_R24_R27
       911F  empy16s
       912F  pop_xgsetF0FC
       913A  push_xgsetF0FC
       913C  push_xgset30FC
       913E  push_xgset00FC
       9140  push_xgset003C
       9145  push_xgset300C
       914A  pop_xgset300C
       914F  push_xgsetF00C
       9156  pop_xgsetF00C
       915D  push_xgset303C
       9164  pop_xgset303C
       916B  push_xgsetF03C
       9174  pop_xgsetF03C
       917D  neg32
       9186  lsl8
       918C  asgnblk
       91A4  _EEPROMread_extIO
       91AB  _EEPROMwrite_extIO
       91BA  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   05D9 =   1497. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  __data_start
       0100  _mod_address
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
       0130  _msg71Sent
       0131  _myTestVar
       0132  _dashboard_enabled
       0133  _create_message
       0134  _no_more_programs
       0135  _datarate_count
       0136  _program_count
       0137  _sdi_change
       0138  _volume_status_change
       0139  _volume_status_change1
       013A  _volume_status_change2
       013B  _pdialnorm_settings
       013C  _ppcm_delay
       013D  _unity_gain
       0140  _unity_gain_all
       0141  _save_settings
       0142  _line_number_MSB
       0143  _line_number_LSB
       0144  _max_programs
       0145  _parameter_change
       0146  _parameter_tx_complete
       0147  _parameter_refresh
       0148  _aes1_lock
       0149  _aes2_lock
       014A  _aes3_lock
       014B  _aes4_lock
       014C  _aes5_lock
       014D  _aes6_lock
       014E  _aes7_lock
       014F  _aes8_lock
       0150  _aes_lock1
       0151  _aes_lock2
       0152  _paes1_lock
       0153  _paes2_lock
       0154  _paes3_lock
       0155  _paes4_lock
       0156  _paes5_lock
       0157  _paes6_lock
       0158  _paes7_lock
       0159  _paes8_lock
       015A  _paes_lock1
       015B  _paes_lock2
       015C  _psdi_format
       015D  _frame_tx
       06A1  _Dolby_decoder_functioning
       06A2  _Dolby_card_status
       06A3  _dolby_counter
       06A5  _pDolby_decoder_functioning
       06A6  _cat_error_counter
       06A7  _cat552_map_error_flag
       06A8  _cat552_error_flag
       06A9  _Dolby_card_stable
       06AA  _dolby_audio_cat_error
       06AB  _dolby_audio_cat_error_counter
       06AD  _dolby_error_check_complete
       06AE  _dolby_audio_cat_not_error_counter
       06B0  _message_index
       06B1  _destination_address
       06B2  _message_type
       06B3  _message_type_response
       06B4  _length
       06B5  _flags
       06B6  _frame_count
       06B7  _mob_temp
       06B8  _allow_tx
       06B9  _completed_CAN_tx
       06BA  _command_response
       06BB  _start_parameter_dump
       06BC  _time_elasped
       06C0  _timer_constant
       06C4  _canbus_status
       06C5  _canbus_status_page_hold
       06C6  _reboot_device
       06C7  _pointer_index
       06C8  _interrupt_counter
       06CA  _dashboard_initializing
       06CB  _tx_interrupt_counter
       06CD  _can_data_rx
       06CF  _dashboard_index
       06D0  _MOB_error_counter
       06D2  _dashboard_count
       06D3  _rx_pointer_index
       06D5  _MOB_buffer_free
       06D6  _MOB_error
       06D7  _index_mob
       06D8  _mob_counter
       06D9  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   06D9   083B =   2107. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       06D9  __bss_start
       06D9  _input
       06DA  _vertical_sync_counter
       06DB  _vertical_sync_received
       06DC  _Emb_Astatus
       06DE  _SD_Astatus_clock_phase
       06DF  _Dolby_Astatus
       06E0  _Audio_sync_flag
       06E1  _aes4_chact
       06E2  _aes3_chact
       06E3  _aes2_chact
       06E4  _aes1_chact
       06E5  _calibration_data
       06E6  _input_selected
       06E7  _audio_status
       06E8  _sd_fifo_full
       06E9  _group1_mux_detect
       06EA  _gpi2_counter
       06EC  _gpi1_counter
       06EE  _gpi2_release
       06EF  _gpi2_pressed
       06F0  _gpi1_release
       06F1  _gpi1_pressed
       06F2  _pgpi2_status
       06F3  _pgpi1_status
       06F4  _gpi2_status
       06F5  _gpi1_status
       06F6  _pgpo2_active
       06F7  _pgpo1_active
       06F8  _gpo2_active
       06F9  _gpo1_active
       06FA  _sd_audio_stable
       06FB  _dip_switches
       06FC  _reset_counter
       06FE  _pgpi
       06FF  _ad_result_lower
       0700  _ad_result_upper
       0701  _altera_buffer_constant
       0703  _ALTERA_BUFFER_in
       08BB  _ALTERA_BUFFER_out
       0A73  _dvb_asi
       0A74  _gs1559_locked
       0A75  _lock59
       0A76  _sdi_format
       0A77  _psmpte
       0A78  _sd_hd
       0A79  _smpte
       0A7A  _rc_byp
       0A7B  _Adata
       0A7C  _Aformat
       0A7D  _Astatus
       0A7E  _Response73_Message
       0A88  _Response71_Message
       0A92  _Receive73_Message
       0A9C  _Receive71_Message
       0AA6  _Response73
       0AAC  _Response71
       0AB2  _Receive73
       0AB8  _Receive71
       0ABE  _Response57
       0AC4  _Response56
       0ACA  _Response55
       0AD0  _Response54
       0AD6  _Response53
       0ADC  _Response52
       0AE2  _Response51
       0AE8  _Current_Message_Parameter
       0AEE  _MenuSet2
       0AF4  _MenuSet1
       0AFA  _MenuSet
       0B00  _Menu6OID
       0B06  _Menu5OID
       0B0C  _Menu4OID
       0B12  _Menu3OID
       0B18  _Menu2OID
       0B1E  _Menu1OID
       0B24  _Menu0OID
       0B2A  _ParamOIDS
       0B30  _Current_Message
       0C34  _pframerate
       0C35  _pdolbye_config
       0C36  _plock625
       0C37  _plock525
       0C38  _plock60_5994
       0C39  _plock720
       0C3A  _plock1080
       0C3B  _pframe_rate_60
       0C3C  _pframe_rate_50
       0C3D  _phd
       0C3E  _psd
       0C3F  _pvanc_detected
       0C40  _ploro_slev
       0C48  _ploro_clev
       0C50  _pltrt_slev
       0C58  _pltrt_clev
       0C60  _pdmixmod
       0C68  _pxbsi1e
       0C70  _pdialnorm
       0C78  _plfeon
       0C80  _pdsurmod
       0C88  _pslev
       0C90  _pclev
       0C98  _pacmod
       0CA0  _dolby_card_active4_change
       0CA1  _dolby_card_active3_change
       0CA2  _dolby_card_active2_change
       0CA3  _pdolby_card_active
       0CA4  _punity_gain
       0CA7  _pvolume_lower
       0CAA  _pvolume_upper
       0CAD  _OID_check0
       0CAE  _OID_check1
       0CAF  _raw_dolby_card_active
       0CB0  _dolby_card_active
       0CB1  _pcm_delay
       0CB2  _dialnorm_change
       0CB3  _audio_group_detect
       0CB4  _loro_slev
       0CBC  _loro_clev
       0CC4  _ltrt_slev
       0CCC  _ltrt_clev
       0CD4  _dmixmod
       0CDC  _xbsi1e
       0CE4  _dialnorm
       0CEC  _lfeon
       0CF4  _dsurmod
       0CFC  _slev
       0D04  _clev
       0D0C  _bsmod
       0D14  _acmod
       0D1C  _program_id
       0D24  _segment_id
       0D2C  _pdatarate
       0D34  _datarate
       0D3C  _framerate
       0D3D  _dolbye_config
       0D3E  _aes_volume_lower
       0D3F  _aes_volume_upper
       0D40  _volume_lower
       0D43  _volume_upper
       0D46  _phd_audio_clock
       0D47  _hd_audio_clock
       0D48  _aes8_compressed
       0D49  _aes7_compressed
       0D4A  _aes6_compressed
       0D4B  _aes5_compressed
       0D4C  _aes4_compressed
       0D4D  _aes3_compressed
       0D4E  _aes2_compressed
       0D4F  _aes1_compressed
       0D50  _aes8_format
       0D51  _aes7_format
       0D52  _aes6_format
       0D53  _aes5_format
       0D54  _aes4_format
       0D55  _aes3_format
       0D56  _aes2_format
       0D57  _aes1_format
       0D58  _pline_number_LSB
       0D59  _pline_number_MSB
       0D5A  _vanc_detected
       0D5B  _lock60_5994
       0D5C  _lock625
       0D5D  _lock525
       0D5E  _lock720
       0D5F  _lock1080
       0D60  _frame_rate_60
       0D61  _frame_rate_50
       0D62  _hd
       0D63  _sd
       0D64  _dialnorm_settings
       0D65  _MOb_buffer
       0E46  _buffer_MOb
       0EDC  _CANPAGE_temp
       0EDD  _dashboard_counter_buffer
       0EF1  _canbus_status_buffer
       0F00  _message_test_buffer
       0F14  __bss_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   004C =     76. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\iccv7avr\lib\crtatmega.o	[ crtatmega.s ]
v100w.o	[ v100w.c ]
M6205A.o	[ M6205A.c ]
ADC.o	[ ADC.c ]
altera.o	[ altera.c ]
sharc.o	[ sharc.c ]
gennum.o	[ gennum.c ]
cs84xx.o	[ cs84xx.c ]
Dashboard2.o	[ Dashboard2.c ]
CAT552.o	[ CAT552.c ]
CAN-05.o	[ CAN ]
<library>	[ strlen.s, asave.s, div32.s, emul16s.s, gpop5.s, gpush.s, gpushx.s, gpushz.s, gpusha.s, gpushb.s, lneg.s ]
[ lsl8.s, struct.s, eepromrm169.s, eepromwm169.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x3c

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

