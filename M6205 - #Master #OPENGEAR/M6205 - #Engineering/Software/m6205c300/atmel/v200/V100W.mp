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
                            text   0A48   EDF6 =  60918. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0524  __start
       0524  __text_start
       0546  _exit
       0547  _wait
       054F  _port_init
       0569  _watchdog_init
       056E  _initialization
       0585  _DATA_INITIALIZATION
       05A2  _HEX2STRING
       0606  _INVERT_DATA
       0612  _INVERT_INT_DATA
       061D  _MIRROR
       0649  _REFRESH_LEDS
       099F  _SHIFT_OUT_LEDS
       09CF  _AUDIO_SYNC_CHECK
       0A05  _SD_CLOCK_PHASE_CHECK
       0A8F  _PROCESS_AUDIO_INFORMATION
       0AA6  _ALTERA_SORT
       16A4  _main
       1927  _SHIFT_OUT
       193A  _READ_GPI
       1993  _DEBOUNCE_GPI1
       19A7  _DEBOUNCE_GPI2
       19BB  _READ_DIP_SWITCHES
       19C4  _PROCESS_DIP_SWITCHES
       1A5F  _SD_RESET
       1AAB  _VOLUME_Table
       1AD0  _ALTERA_ALIGNMENT_CHECK
       1B13  _adc_init
       1B1E  _AD_CONVERTER_RESULT
       1B51  _AD_CONVERTER_SETUP
       1B7E  _ADDRESS_TABLE
       1C62  _ALTERA_RESET
       1C6C  _write_data
       1C7D  _read_data
       1C8D  _read_data1
       1C9D  _read_data2
       1CAD  _ALTERA_read_write
       1CD2  _ALTERA_read_write_data
       1CED  _EEPROM_initialization
       1CF1  _SAVE_DATA
       1D03  _READ_BOARD_ISSUE
       1D18  _init_SHARC
       1D1A  _SHARC_RESET
       1D25  _READ_GS1559_STATUS
       1D31  _PROCESS_SDI_LOCK_STATUS
       1D4E  _PROCESS_HD_SD_CONTROL
       1D56  _init_CS8416
       1D6E  _CS8416_write_ALL
       1D7F  _CS8416_write1
       1D8E  _CS8416_write2
       1D9D  _CS8416_write_data
       1DAE  _CS8416_read1
       1DC2  _CS8416_read2
       1DD6  _CS8416_read_data
       1DE6  _CS8416_READ_LOCK_ALL
       1DFD  _RESET_CS8416
       1E5D  _PARAMETER_UPDATE
       1FCE  _DATA_SETUP
       20E9  _CAN_TX_TIMER
       25AD  _DASHBOARD_RESPONSE_SETUP
       46C1  _MESSAGE_CREATOR_WEBSITE_RESPONSE
       4708  _MESSAGE_CREATOR_WEBSITE
       476D  _MESSAGE_CREATOR_SUPPLIER_RESPONSE
       47B4  _MESSAGE_CREATOR_SUPPLIER
       4819  _MESSAGE_CREATOR_PRODUCT_RESPONSE
       4860  _MESSAGE_CREATOR_PRODUCT
       48C5  _MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE
       4918  _MESSAGE_CREATOR_SOFTWARE_REVISION
       497D  _MESSAGE_CREATOR_NAME_RESPONSE
       49C4  _MESSAGE_CREATOR_NAME
       4A29  _MESSAGE_CREATOR_PARAMETER_24
       4BDB  _MESSAGE_CREATOR_PARAMETER_22
       4D40  _MESSAGE_CREATOR_PARAMETER_23
       4EA7  _MESSAGE_CREATOR_PARAMETER_2D
       5006  _MESSAGE_CREATOR_PARAMETER_2E
       50C1  _MESSAGE_CREATOR_PARAMETER_2F
       5126  _MESSAGE_CREATOR_PARAMETER_2F_RESPONSE
       52AD  _MESSAGE_CREATOR_PARAMETER_210
       541C  _MESSAGE_CREATOR_PARAMETER_214
       5559  _MESSAGE_CREATOR_PARAMETER_215
       5614  _MESSAGE_CREATOR_PARAMETER_51
       567A  _MESSAGE_CREATOR_PARAMETER_52
       56E0  _MESSAGE_CREATOR_PARAMETER_52_RESPONSE
       5727  _MESSAGE_CREATOR_PARAMETER_615_715_RESPONSE
       576E  _MESSAGE_CREATOR_PARAMETER_53
       57D4  _MESSAGE_CREATOR_PARAMETER_54
       583A  _MESSAGE_CREATOR_PARAMETER_55
       589F  _MESSAGE_CREATOR_PARAMETER_56
       5905  _MESSAGE_CREATOR_PARAMETER_57
       596A  _MESSAGE_CREATOR_PARAMETER_HEADER
       5A9F  _MESSAGE_CREATOR_PARAMETER_HEADER_RESPONSE
       5B32  _MESSAGE_CREATOR_MENU_NAME1
       5B77  _MESSAGE_CREATOR_MENU_NAME2
       5BBD  _MESSAGE_CREATOR_MENU_NAME3
       5C03  _MESSAGE_CREATOR_MENU_NAME4
       5C49  _MESSAGE_CREATOR_MENU_SET1
       5C8E  _MESSAGE_CREATOR_MENU_SET2
       5CD4  _MESSAGE_CREATOR_PARAMETER_41
       5D41  _MESSAGE_CREATOR_PARAMETER_42
       5DAE  _MESSAGE_CREATOR_PARAMETER_43
       5E1B  _MESSAGE_CREATOR_PARAMETER_71
       5EDC  _MESSAGE_CREATOR_PARAMETER_72
       5F9D  _MESSAGE_CREATOR_PARAMETER_73
       60CE  _MESSAGE_CREATOR_PARAMETER_74
       61FF  _MESSAGE_CREATOR_PARAMETER_75
       6268  _MESSAGE_CREATOR_PARAMETER_75_RESPONSE
       62C0  _MESSAGE_CREATOR_PARAMETER_76
       6329  _MESSAGE_CREATOR_PARAMETER_76_RESPONSE
       6381  _MESSAGE_CREATOR_PARAMETER_77
       63EA  _MESSAGE_CREATOR_PARAMETER_77_RESPONSE
       6441  _MESSAGE_CREATOR_PARAMETER_78
       64AA  _MESSAGE_CREATOR_PARAMETER_78_RESPONSE
       6500  _MESSAGE_CREATOR_PARAMETER_7C
       6566  _MESSAGE_CREATOR_PARAMETER_7C_RESPONSE
       65AD  _MESSAGE_CREATOR_PARAMETER_7A
       6613  _MESSAGE_CREATOR_PARAMETER_7A_RESPONSE
       665A  _MESSAGE_CREATOR_PARAMETER_7B
       66C0  _MESSAGE_CREATOR_PARAMETER_7B_RESPONSE
       6707  _MESSAGE_CREATOR_PARAMETER_7D
       6836  _MESSAGE_CREATOR_PARAMETER_31
       694B  _MESSAGE_CREATOR_PARAMETER_40
       6A94  _SAVE_INFORMATION_EEPROM
       6AA6  _RESTORE_INFORMATION_EEPROM
       6AC2  _timer0_init
       6AD0  _timer0_ovf_isr
       6B77  _timer1_init
       6B98  _STARTUP_TIME
       6C46  _HEARTBEAT_TIME
       6C54  _DASHBOARD_TIME
       6C62  _REFRESH_TIME
       6D12  _timer1_ovf_isr
       6DF1  _can_rx_isr
       708F  _CANRX
       71A2  _getMessageCrc
       71CF  _getMessageCrc1
       71FC  _CANreset
       745E  _CAN_setup
       7464  _CANinit
       7482  _MultiFrameMessageTransmission
       76CF  _MultiFrameMessageTransmission1
       78B8  _CANTX
       79B4  _CANTX_BUFFER_CHECK
       7A0E  _MOB_ERROR_CHECKER
       7A35  _STANDBY_MODE
       7A3B  _ENABLE_MODE
       7A5A  _CAN_FUNCTIONS
       7A73  _init_CAT552
       7A75  _CAT552_RESET
       7A80  _RESET_DOLBY
       7AC3  _DOLBY_DECODER_STATUS
       7AD0  _DOLBY_CAT552_AUDIO_ERROR_CHECK
       7B1F  _strlen
       7B2B  push_arg4
       7B2D  push_arg2
       7B30  div32u
       7B32  mod32u
       7B36  div32s
       7B38  mod32s
       7B64  long_div_prolog
       7B77  long_div_epilog
       7B87  tst_R16_R19
       7B8C  tst_R24_R27
       7B91  neg_R24_R27
       7B9A  pop_xgsetF0FC
       7BA5  push_xgsetF0FC
       7BA7  push_xgset30FC
       7BA9  push_xgset00FC
       7BAB  push_xgset003C
       7BB0  push_xgset300C
       7BB5  pop_xgset300C
       7BBA  push_xgsetF00C
       7BC1  pop_xgsetF00C
       7BC8  push_xgset303C
       7BCF  pop_xgset303C
       7BD6  push_xgsetF03C
       7BDF  pop_xgsetF03C
       7BE8  neg32
       7BF1  asgnblk
       7C09  _EEPROMread
       7C10  _EEPROMwrite
       7C1F  __text_end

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
                             bss   06E3   07FC =   2044. bytes (rel,con,ram)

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
       06F1  _input
       06F2  _sd_fifo_full
       06F3  _group1_mux_detect
       06F4  _gpi2_counter
       06F5  _gpi1_counter
       06F6  _gpo2_active
       06F7  _gpo1_active
       06F8  _gpi2_release
       06F9  _gpi2_pressed
       06FA  _gpi1_release
       06FB  _gpi1_pressed
       06FC  _pgpi2_status
       06FD  _pgpi1_status
       06FE  _gpi2_status
       06FF  _gpi1_status
       0700  _sd_audio_stable
       0701  _dip_switches2
       0702  _dip_switches
       0703  _reset_counter
       0705  _pgpi
       0706  _ad_result_lower
       0707  _ad_result_upper
       0708  _altera_buffer_constant
       070A  _ALTERA_BUFFER_in
       08C2  _ALTERA_BUFFER_out
       0A7A  _dvb_asi
       0A7B  _gs1559_locked
       0A7C  _lock59
       0A7D  _sdi_format
       0A7E  _psmpte
       0A7F  _sd_hd
       0A80  _smpte
       0A81  _rc_byp
       0A82  _Adata
       0A83  _Aformat
       0A84  _Astatus
       0A85  _Response57
       0A89  _Response56
       0A8D  _Response55
       0A91  _Response54
       0A95  _Response53
       0A99  _Response52
       0A9D  _Response51
       0AA1  _Current_Message_Parameter
       0AA5  _MenuSet2
       0AA9  _MenuSet1
       0AAD  _MenuSet
       0AB1  _Menu5OID
       0AB5  _Menu4OID
       0AB9  _Menu3OID
       0ABD  _Menu2OID
       0AC1  _Menu1OID
       0AC5  _Menu0OID
       0AC9  _ParamOIDS
       0ACD  _Current_Message
       0BD1  _pframerate
       0BD2  _pdolbye_config
       0BD3  _plock625
       0BD4  _plock525
       0BD5  _plock60_5994
       0BD6  _plock720
       0BD7  _plock1080
       0BD8  _pframe_rate_60
       0BD9  _pframe_rate_50
       0BDA  _phd
       0BDB  _psd
       0BDC  _pvanc_detected
       0BDD  _ploro_slev
       0BE5  _ploro_clev
       0BED  _pltrt_slev
       0BF5  _pltrt_clev
       0BFD  _pdmixmod
       0C05  _pxbsi1e
       0C0D  _pdialnorm
       0C15  _plfeon
       0C1D  _pdsurmod
       0C25  _pslev
       0C2D  _pclev
       0C35  _pacmod
       0C3D  _dolby_card_active4_change
       0C3E  _dolby_card_active3_change
       0C3F  _dolby_card_active2_change
       0C40  _pdolby_card_active
       0C41  _raw_dolby_card_active
       0C42  _dolby_card_active
       0C43  _pcm_delay
       0C44  _dialnorm_change
       0C45  _audio_group_detect
       0C46  _loro_slev
       0C4E  _loro_clev
       0C56  _ltrt_slev
       0C5E  _ltrt_clev
       0C66  _dmixmod
       0C6E  _xbsi1e
       0C76  _dialnorm
       0C7E  _lfeon
       0C86  _dsurmod
       0C8E  _slev
       0C96  _clev
       0C9E  _bsmod
       0CA6  _acmod
       0CAE  _program_id
       0CB6  _segment_id
       0CBE  _pdatarate
       0CC6  _datarate
       0CCE  _framerate
       0CCF  _dolbye_config
       0CD0  _aes_volume_lower
       0CD1  _aes_volume_upper
       0CD2  _volume_lower
       0CD3  _volume_upper
       0CD4  _metadata_delay
       0CD5  _phd_audio_clock
       0CD6  _hd_audio_clock
       0CD7  _aes8_compressed
       0CD8  _aes7_compressed
       0CD9  _aes6_compressed
       0CDA  _aes5_compressed
       0CDB  _aes4_compressed
       0CDC  _aes3_compressed
       0CDD  _aes2_compressed
       0CDE  _aes1_compressed
       0CDF  _aes8_format
       0CE0  _aes7_format
       0CE1  _aes6_format
       0CE2  _aes5_format
       0CE3  _aes4_format
       0CE4  _aes3_format
       0CE5  _aes2_format
       0CE6  _aes1_format
       0CE7  _pline_number_LSB
       0CE8  _pline_number_MSB
       0CE9  _vanc_detected
       0CEA  _lock60_5994
       0CEB  _lock625
       0CEC  _lock525
       0CED  _lock720
       0CEE  _lock1080
       0CEF  _frame_rate_60
       0CF0  _frame_rate_50
       0CF1  _hd
       0CF2  _sd
       0CF3  _dialnorm_settings
       0CF4  _MOb_buffer
       0DD5  _CANPAGE_temp
       0DD6  _dashboard_counter_buffer
       0E9E  _canbus_status_buffer
       0EAD  _message_test_buffer
       0EDF  __bss_end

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
[ eepromr.s, eepromw.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x3c

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

