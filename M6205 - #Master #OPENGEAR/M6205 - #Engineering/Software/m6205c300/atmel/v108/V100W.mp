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
                             lit   0110   0354 =    852. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0110  _Menu0OID_Message
       0110  __lit_start
       0122  _Menu2OID_Message
       0168  _Menu4OID_Message
       017E  _Menu5OID_Message
       0196  _Menu1OID_Message
       01B2  _ParamOIDS_Message
       0212  _Response51_Message
       021F  _Response52_Message
       022E  _Response53_Message
       023A  _Response54_Message
       0244  _Response55_Message
       024E  _Response56_Message
       025A  _Response57_Message
       0264  _crcTable
       0464  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   0464   05E3 =   1507. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0464  __idata_start
       0A47  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0A48   EC6E =  60526. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0524  __start
       0524  __text_start
       0546  _exit
       0547  _wait
       054F  _port_init
       056A  _watchdog_init
       056F  _initialization
       0586  _DATA_INITIALIZATION
       0591  _HEX2STRING
       05F5  _INVERT_DATA
       0601  _INVERT_INT_DATA
       060C  _MIRROR
       0638  _REFRESH_LEDS
       0925  _AUDIO_SYNC_CHECK
       095B  _SD_CLOCK_PHASE_CHECK
       09E5  _PROCESS_AUDIO_INFORMATION
       09FC  _ALTERA_SORT
       15FA  _main
       187D  _READ_GPI
       18D6  _DEBOUNCE_GPI1
       18EA  _DEBOUNCE_GPI2
       18FE  _READ_DIP_SWITCHES
       1907  _PROCESS_DIP_SWITCHES
       19A2  _SD_RESET
       19EE  _VOLUME_Table
       1A13  _ALTERA_ALIGNMENT_CHECK
       1A56  _adc_init
       1A61  _AD_CONVERTER_RESULT
       1A94  _AD_CONVERTER_SETUP
       1AC1  _ADDRESS_TABLE
       1BA5  _ALTERA_RESET
       1BAF  _write_data
       1BC0  _read_data
       1BD0  _read_data1
       1BE0  _read_data2
       1BF0  _ALTERA_read_write
       1C15  _ALTERA_read_write_data
       1C30  _EEPROM_initialization
       1C34  _SAVE_DATA
       1C45  _READ_BOARD_ISSUE
       1C58  _init_SHARC
       1C5A  _SHARC_RESET
       1C65  _READ_GS1559_STATUS
       1C71  _PROCESS_SDI_LOCK_STATUS
       1C8E  _PROCESS_HD_SD_CONTROL
       1C96  _init_CS8416
       1CAE  _CS8416_write_ALL
       1CBF  _CS8416_write1
       1CCE  _CS8416_write2
       1CDD  _CS8416_write_data
       1CEE  _CS8416_read1
       1D02  _CS8416_read2
       1D16  _CS8416_read_data
       1D26  _CS8416_READ_LOCK_ALL
       1D3D  _RESET_CS8416
       1D9D  _PARAMETER_UPDATE
       1F0E  _DATA_SETUP
       2029  _CAN_TX_TIMER
       24ED  _DASHBOARD_RESPONSE_SETUP
       4601  _MESSAGE_CREATOR_WEBSITE_RESPONSE
       4648  _MESSAGE_CREATOR_WEBSITE
       46AD  _MESSAGE_CREATOR_SUPPLIER_RESPONSE
       46F4  _MESSAGE_CREATOR_SUPPLIER
       4759  _MESSAGE_CREATOR_PRODUCT_RESPONSE
       47A0  _MESSAGE_CREATOR_PRODUCT
       4805  _MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE
       4858  _MESSAGE_CREATOR_SOFTWARE_REVISION
       48BD  _MESSAGE_CREATOR_NAME_RESPONSE
       4904  _MESSAGE_CREATOR_NAME
       4969  _MESSAGE_CREATOR_PARAMETER_24
       4B1B  _MESSAGE_CREATOR_PARAMETER_22
       4C80  _MESSAGE_CREATOR_PARAMETER_23
       4DE7  _MESSAGE_CREATOR_PARAMETER_2D
       4F46  _MESSAGE_CREATOR_PARAMETER_2E
       5001  _MESSAGE_CREATOR_PARAMETER_2F
       5066  _MESSAGE_CREATOR_PARAMETER_2F_RESPONSE
       51ED  _MESSAGE_CREATOR_PARAMETER_210
       535C  _MESSAGE_CREATOR_PARAMETER_214
       5499  _MESSAGE_CREATOR_PARAMETER_215
       5554  _MESSAGE_CREATOR_PARAMETER_51
       55BA  _MESSAGE_CREATOR_PARAMETER_52
       5620  _MESSAGE_CREATOR_PARAMETER_52_RESPONSE
       5667  _MESSAGE_CREATOR_PARAMETER_615_715_RESPONSE
       56AE  _MESSAGE_CREATOR_PARAMETER_53
       5714  _MESSAGE_CREATOR_PARAMETER_54
       577A  _MESSAGE_CREATOR_PARAMETER_55
       57DF  _MESSAGE_CREATOR_PARAMETER_56
       5845  _MESSAGE_CREATOR_PARAMETER_57
       58AA  _MESSAGE_CREATOR_PARAMETER_HEADER
       59DF  _MESSAGE_CREATOR_PARAMETER_HEADER_RESPONSE
       5A72  _MESSAGE_CREATOR_MENU_NAME1
       5AB7  _MESSAGE_CREATOR_MENU_NAME2
       5AFD  _MESSAGE_CREATOR_MENU_NAME3
       5B43  _MESSAGE_CREATOR_MENU_NAME4
       5B89  _MESSAGE_CREATOR_MENU_SET1
       5BCE  _MESSAGE_CREATOR_MENU_SET2
       5C14  _MESSAGE_CREATOR_PARAMETER_41
       5C81  _MESSAGE_CREATOR_PARAMETER_42
       5CEE  _MESSAGE_CREATOR_PARAMETER_43
       5D5B  _MESSAGE_CREATOR_PARAMETER_71
       5E1C  _MESSAGE_CREATOR_PARAMETER_72
       5EDD  _MESSAGE_CREATOR_PARAMETER_73
       600E  _MESSAGE_CREATOR_PARAMETER_74
       613F  _MESSAGE_CREATOR_PARAMETER_75
       61A8  _MESSAGE_CREATOR_PARAMETER_75_RESPONSE
       6200  _MESSAGE_CREATOR_PARAMETER_76
       6269  _MESSAGE_CREATOR_PARAMETER_76_RESPONSE
       62C1  _MESSAGE_CREATOR_PARAMETER_77
       632A  _MESSAGE_CREATOR_PARAMETER_77_RESPONSE
       6381  _MESSAGE_CREATOR_PARAMETER_78
       63EA  _MESSAGE_CREATOR_PARAMETER_78_RESPONSE
       6440  _MESSAGE_CREATOR_PARAMETER_7C
       64A6  _MESSAGE_CREATOR_PARAMETER_7C_RESPONSE
       64ED  _MESSAGE_CREATOR_PARAMETER_7A
       6553  _MESSAGE_CREATOR_PARAMETER_7A_RESPONSE
       659A  _MESSAGE_CREATOR_PARAMETER_7B
       6600  _MESSAGE_CREATOR_PARAMETER_7B_RESPONSE
       6647  _MESSAGE_CREATOR_PARAMETER_7D
       6776  _MESSAGE_CREATOR_PARAMETER_31
       688B  _MESSAGE_CREATOR_PARAMETER_40
       69D4  _SAVE_INFORMATION_EEPROM
       69E6  _RESTORE_INFORMATION_EEPROM
       69FE  _timer0_init
       6A0C  _timer0_ovf_isr
       6AB3  _timer1_init
       6AD4  _STARTUP_TIME
       6B82  _HEARTBEAT_TIME
       6B90  _DASHBOARD_TIME
       6B9E  _REFRESH_TIME
       6C4E  _timer1_ovf_isr
       6D2D  _can_rx_isr
       6FCB  _CANRX
       70DE  _getMessageCrc
       710B  _getMessageCrc1
       7138  _CANreset
       739A  _CAN_setup
       73A0  _CANinit
       73BE  _MultiFrameMessageTransmission
       760B  _MultiFrameMessageTransmission1
       77F4  _CANTX
       78F0  _CANTX_BUFFER_CHECK
       794A  _MOB_ERROR_CHECKER
       7971  _STANDBY_MODE
       7977  _ENABLE_MODE
       7996  _CAN_FUNCTIONS
       79AF  _init_CAT552
       79B1  _CAT552_RESET
       79BC  _RESET_DOLBY
       79FF  _DOLBY_DECODER_STATUS
       7A0C  _DOLBY_CAT552_AUDIO_ERROR_CHECK
       7A5B  _strlen
       7A67  push_arg4
       7A69  push_arg2
       7A6C  div32u
       7A6E  mod32u
       7A72  div32s
       7A74  mod32s
       7AA0  long_div_prolog
       7AB3  long_div_epilog
       7AC3  tst_R16_R19
       7AC8  tst_R24_R27
       7ACD  neg_R24_R27
       7AD6  pop_xgsetF0FC
       7AE1  push_xgsetF0FC
       7AE3  push_xgset30FC
       7AE5  push_xgset00FC
       7AE7  push_xgset003C
       7AEC  push_xgset300C
       7AF1  pop_xgset300C
       7AF6  push_xgsetF00C
       7AFD  pop_xgsetF00C
       7B04  push_xgset303C
       7B0B  pop_xgset303C
       7B12  push_xgsetF03C
       7B1B  pop_xgsetF03C
       7B24  neg32
       7B2D  asgnblk
       7B45  _EEPROMread_extIO
       7B4C  _EEPROMwrite_extIO
       7B5B  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   05E3 =   1507. bytes (rel,con,ram)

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
       0122  _audio_groups_enabled
       0123  _gpi
       0124  _sdi_no_lock_occurred
       0125  _board_revision
       0126  _ad_result
       0128  _ad_flag
       0129  _ad_counter
       012B  _counter
       012C  _data_sync_verified
       012D  _CD
       012E  _lock_status
       012F  _lock_counter
       0131  _dashboard_enabled
       0132  _create_message
       0133  _no_more_programs
       0134  _datarate_count
       0135  _program_count
       0136  _sdi_change
       0137  _pdialnorm_settings
       0138  _ppcm_delay
       0139  _save_settings
       013A  _pmetadata_delay
       013B  _line_number_MSB
       013C  _line_number_LSB
       013D  _max_programs
       013E  _parameter_change
       013F  _parameter_tx_complete
       0140  _parameter_refresh
       0141  _aes1_lock
       0142  _aes2_lock
       0143  _aes3_lock
       0144  _aes4_lock
       0145  _aes5_lock
       0146  _aes6_lock
       0147  _aes7_lock
       0148  _aes8_lock
       0149  _aes_lock1
       014A  _aes_lock2
       014B  _paes1_lock
       014C  _paes2_lock
       014D  _paes3_lock
       014E  _paes4_lock
       014F  _paes5_lock
       0150  _paes6_lock
       0151  _paes7_lock
       0152  _paes8_lock
       0153  _paes_lock1
       0154  _paes_lock2
       0155  _psdi_format
       0156  _frame_tx
       0649  _destination_address
       064A  _message_type
       064B  _message_type_response
       064C  _length
       064D  _flags
       064E  _frame_count
       064F  _mob_temp
       0650  _allow_tx
       0651  _completed_CAN_tx
       0652  _command_response
       0653  _start_parameter_dump
       0654  _time_elasped
       0658  _timer_constant
       065C  _message_index
       065D  _MOB_test_buffer
       068F  _MOB_test_index
       0690  _MOB_read_buffer
       06C2  _source_test_index
       06C3  _canbus_status
       06C4  _canbus_status_page_hold
       06C5  _reboot_device
       06C6  _pointer_index
       06C7  _interrupt_counter
       06C9  _dashboard_initializing
       06CA  _tx_interrupt_counter
       06CC  _can_data_rx
       06CE  _dashboard_index
       06CF  _MOB_error_counter
       06D1  _dashboard_count
       06D2  _MOB_buffer_free
       06D3  _MOB_error
       06D4  _Dolby_decoder_functioning
       06D5  _Dolby_card_status
       06D6  _dolby_counter
       06D8  _pDolby_decoder_functioning
       06D9  _cat_error_counter
       06DA  _cat552_map_error_flag
       06DB  _cat552_error_flag
       06DC  _Dolby_card_stable
       06DD  _dolby_audio_cat_error
       06DE  _dolby_audio_cat_error_counter
       06E0  _dolby_error_check_complete
       06E1  _dolby_audio_cat_not_error_counter
       06E3  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   06E3   07FB =   2043. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       06E3  _vertical_sync_counter
       06E3  __bss_start
       06E4  _vertical_sync_received
       06E5  _Emb_Astatus
       06E7  _SD_Astatus_clock_phase
       06E8  _Dolby_Astatus
       06E9  _Audio_sync_flag
       06EA  _aes4_chact
       06EB  _aes3_chact
       06EC  _aes2_chact
       06ED  _aes1_chact
       06EE  _calibration_data
       06EF  _input_selected
       06F0  _audio_status
       06F1  _sd_fifo_full
       06F2  _group1_mux_detect
       06F3  _gpi2_counter
       06F4  _gpi1_counter
       06F5  _gpo2_active
       06F6  _gpo1_active
       06F7  _gpi2_release
       06F8  _gpi2_pressed
       06F9  _gpi1_release
       06FA  _gpi1_pressed
       06FB  _pgpi2_status
       06FC  _pgpi1_status
       06FD  _gpi2_status
       06FE  _gpi1_status
       06FF  _sd_audio_stable
       0700  _dip_switches2
       0701  _dip_switches
       0702  _reset_counter
       0704  _pgpi
       0705  _ad_result_lower
       0706  _ad_result_upper
       0707  _altera_buffer_constant
       0709  _ALTERA_BUFFER_in
       08C1  _ALTERA_BUFFER_out
       0A79  _dvb_asi
       0A7A  _gs1559_locked
       0A7B  _lock59
       0A7C  _sdi_format
       0A7D  _psmpte
       0A7E  _sd_hd
       0A7F  _smpte
       0A80  _rc_byp
       0A81  _Adata
       0A82  _Aformat
       0A83  _Astatus
       0A84  _Response57
       0A88  _Response56
       0A8C  _Response55
       0A90  _Response54
       0A94  _Response53
       0A98  _Response52
       0A9C  _Response51
       0AA0  _Current_Message_Parameter
       0AA4  _MenuSet2
       0AA8  _MenuSet1
       0AAC  _MenuSet
       0AB0  _Menu5OID
       0AB4  _Menu4OID
       0AB8  _Menu3OID
       0ABC  _Menu2OID
       0AC0  _Menu1OID
       0AC4  _Menu0OID
       0AC8  _ParamOIDS
       0ACC  _Current_Message
       0BD0  _pframerate
       0BD1  _pdolbye_config
       0BD2  _plock625
       0BD3  _plock525
       0BD4  _plock60_5994
       0BD5  _plock720
       0BD6  _plock1080
       0BD7  _pframe_rate_60
       0BD8  _pframe_rate_50
       0BD9  _phd
       0BDA  _psd
       0BDB  _pvanc_detected
       0BDC  _ploro_slev
       0BE4  _ploro_clev
       0BEC  _pltrt_slev
       0BF4  _pltrt_clev
       0BFC  _pdmixmod
       0C04  _pxbsi1e
       0C0C  _pdialnorm
       0C14  _plfeon
       0C1C  _pdsurmod
       0C24  _pslev
       0C2C  _pclev
       0C34  _pacmod
       0C3C  _dolby_card_active4_change
       0C3D  _dolby_card_active3_change
       0C3E  _dolby_card_active2_change
       0C3F  _pdolby_card_active
       0C40  _raw_dolby_card_active
       0C41  _dolby_card_active
       0C42  _pcm_delay
       0C43  _dialnorm_change
       0C44  _audio_group_detect
       0C45  _loro_slev
       0C4D  _loro_clev
       0C55  _ltrt_slev
       0C5D  _ltrt_clev
       0C65  _dmixmod
       0C6D  _xbsi1e
       0C75  _dialnorm
       0C7D  _lfeon
       0C85  _dsurmod
       0C8D  _slev
       0C95  _clev
       0C9D  _bsmod
       0CA5  _acmod
       0CAD  _program_id
       0CB5  _segment_id
       0CBD  _pdatarate
       0CC5  _datarate
       0CCD  _framerate
       0CCE  _dolbye_config
       0CCF  _aes_volume_lower
       0CD0  _aes_volume_upper
       0CD1  _volume_lower
       0CD2  _volume_upper
       0CD3  _metadata_delay
       0CD4  _phd_audio_clock
       0CD5  _hd_audio_clock
       0CD6  _aes8_compressed
       0CD7  _aes7_compressed
       0CD8  _aes6_compressed
       0CD9  _aes5_compressed
       0CDA  _aes4_compressed
       0CDB  _aes3_compressed
       0CDC  _aes2_compressed
       0CDD  _aes1_compressed
       0CDE  _aes8_format
       0CDF  _aes7_format
       0CE0  _aes6_format
       0CE1  _aes5_format
       0CE2  _aes4_format
       0CE3  _aes3_format
       0CE4  _aes2_format
       0CE5  _aes1_format
       0CE6  _pline_number_LSB
       0CE7  _pline_number_MSB
       0CE8  _vanc_detected
       0CE9  _lock60_5994
       0CEA  _lock625
       0CEB  _lock525
       0CEC  _lock720
       0CED  _lock1080
       0CEE  _frame_rate_60
       0CEF  _frame_rate_50
       0CF0  _hd
       0CF1  _sd
       0CF2  _dialnorm_settings
       0CF3  _MOb_buffer
       0DD4  _CANPAGE_temp
       0DD5  _dashboard_counter_buffer
       0E9D  _canbus_status_buffer
       0EAC  _message_test_buffer
       0EDE  __bss_end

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

