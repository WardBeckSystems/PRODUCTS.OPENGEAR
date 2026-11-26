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
                           idata   0464   05E1 =   1505. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0464  __idata_start
       0A45  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0A46   EC5C =  60508. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0523  __start
       0523  __text_start
       0545  _exit
       0546  _wait
       054E  _port_init
       0569  _watchdog_init
       056E  _initialization
       0585  _DATA_INITIALIZATION
       0590  _HEX2STRING
       05F4  _INVERT_DATA
       0600  _INVERT_INT_DATA
       060B  _MIRROR
       0637  _REFRESH_LEDS
       0924  _AUDIO_SYNC_CHECK
       095A  _SD_CLOCK_PHASE_CHECK
       09E4  _PROCESS_AUDIO_INFORMATION
       09FB  _ALTERA_SORT
       15F9  _main
       1873  _READ_GPI
       18CC  _DEBOUNCE_GPI1
       18E0  _DEBOUNCE_GPI2
       18F4  _READ_DIP_SWITCHES
       18FD  _PROCESS_DIP_SWITCHES
       1998  _SD_RESET
       19E4  _VOLUME_Table
       1A09  _ALTERA_ALIGNMENT_CHECK
       1A4C  _adc_init
       1A57  _AD_CONVERTER_RESULT
       1A8A  _AD_CONVERTER_SETUP
       1AB7  _ADDRESS_TABLE
       1B9B  _ALTERA_RESET
       1BA5  _write_data
       1BB6  _read_data
       1BC6  _read_data1
       1BD6  _read_data2
       1BE6  _ALTERA_read_write
       1C0B  _ALTERA_read_write_data
       1C26  _EEPROM_initialization
       1C2A  _SAVE_DATA
       1C3B  _READ_BOARD_ISSUE
       1C4E  _init_SHARC
       1C50  _SHARC_RESET
       1C5B  _READ_GS1559_STATUS
       1C67  _PROCESS_SDI_LOCK_STATUS
       1C84  _PROCESS_HD_SD_CONTROL
       1C8C  _init_CS8416
       1CA4  _CS8416_write_ALL
       1CB5  _CS8416_write1
       1CC4  _CS8416_write2
       1CD3  _CS8416_write_data
       1CE4  _CS8416_read1
       1CF8  _CS8416_read2
       1D0C  _CS8416_read_data
       1D1C  _CS8416_READ_LOCK_ALL
       1D33  _RESET_CS8416
       1D93  _PARAMETER_UPDATE
       1F04  _DATA_SETUP
       201F  _CAN_TX_TIMER
       24E3  _DASHBOARD_RESPONSE_SETUP
       45F7  _MESSAGE_CREATOR_WEBSITE_RESPONSE
       463E  _MESSAGE_CREATOR_WEBSITE
       46A3  _MESSAGE_CREATOR_SUPPLIER_RESPONSE
       46EA  _MESSAGE_CREATOR_SUPPLIER
       474F  _MESSAGE_CREATOR_PRODUCT_RESPONSE
       4796  _MESSAGE_CREATOR_PRODUCT
       47FB  _MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE
       484E  _MESSAGE_CREATOR_SOFTWARE_REVISION
       48B3  _MESSAGE_CREATOR_NAME_RESPONSE
       48FA  _MESSAGE_CREATOR_NAME
       495F  _MESSAGE_CREATOR_PARAMETER_24
       4B11  _MESSAGE_CREATOR_PARAMETER_22
       4C76  _MESSAGE_CREATOR_PARAMETER_23
       4DDD  _MESSAGE_CREATOR_PARAMETER_2D
       4F3C  _MESSAGE_CREATOR_PARAMETER_2E
       4FF7  _MESSAGE_CREATOR_PARAMETER_2F
       505C  _MESSAGE_CREATOR_PARAMETER_2F_RESPONSE
       51E3  _MESSAGE_CREATOR_PARAMETER_210
       5352  _MESSAGE_CREATOR_PARAMETER_214
       548F  _MESSAGE_CREATOR_PARAMETER_215
       554A  _MESSAGE_CREATOR_PARAMETER_51
       55B0  _MESSAGE_CREATOR_PARAMETER_52
       5616  _MESSAGE_CREATOR_PARAMETER_52_RESPONSE
       565D  _MESSAGE_CREATOR_PARAMETER_615_715_RESPONSE
       56A4  _MESSAGE_CREATOR_PARAMETER_53
       570A  _MESSAGE_CREATOR_PARAMETER_54
       5770  _MESSAGE_CREATOR_PARAMETER_55
       57D5  _MESSAGE_CREATOR_PARAMETER_56
       583B  _MESSAGE_CREATOR_PARAMETER_57
       58A0  _MESSAGE_CREATOR_PARAMETER_HEADER
       59D5  _MESSAGE_CREATOR_PARAMETER_HEADER_RESPONSE
       5A68  _MESSAGE_CREATOR_MENU_NAME1
       5AAD  _MESSAGE_CREATOR_MENU_NAME2
       5AF3  _MESSAGE_CREATOR_MENU_NAME3
       5B39  _MESSAGE_CREATOR_MENU_NAME4
       5B7F  _MESSAGE_CREATOR_MENU_SET1
       5BC4  _MESSAGE_CREATOR_MENU_SET2
       5C0A  _MESSAGE_CREATOR_PARAMETER_41
       5C77  _MESSAGE_CREATOR_PARAMETER_42
       5CE4  _MESSAGE_CREATOR_PARAMETER_43
       5D51  _MESSAGE_CREATOR_PARAMETER_71
       5E12  _MESSAGE_CREATOR_PARAMETER_72
       5ED3  _MESSAGE_CREATOR_PARAMETER_73
       6004  _MESSAGE_CREATOR_PARAMETER_74
       6135  _MESSAGE_CREATOR_PARAMETER_75
       619E  _MESSAGE_CREATOR_PARAMETER_75_RESPONSE
       61F6  _MESSAGE_CREATOR_PARAMETER_76
       625F  _MESSAGE_CREATOR_PARAMETER_76_RESPONSE
       62B7  _MESSAGE_CREATOR_PARAMETER_77
       6320  _MESSAGE_CREATOR_PARAMETER_77_RESPONSE
       6377  _MESSAGE_CREATOR_PARAMETER_78
       63E0  _MESSAGE_CREATOR_PARAMETER_78_RESPONSE
       6436  _MESSAGE_CREATOR_PARAMETER_7C
       649C  _MESSAGE_CREATOR_PARAMETER_7C_RESPONSE
       64E3  _MESSAGE_CREATOR_PARAMETER_7A
       6549  _MESSAGE_CREATOR_PARAMETER_7A_RESPONSE
       6590  _MESSAGE_CREATOR_PARAMETER_7B
       65F6  _MESSAGE_CREATOR_PARAMETER_7B_RESPONSE
       663D  _MESSAGE_CREATOR_PARAMETER_7D
       676C  _MESSAGE_CREATOR_PARAMETER_31
       6881  _MESSAGE_CREATOR_PARAMETER_40
       69CA  _SAVE_INFORMATION_EEPROM
       69DC  _RESTORE_INFORMATION_EEPROM
       69F4  _timer0_init
       6A02  _timer0_ovf_isr
       6AA9  _timer1_init
       6ACA  _STARTUP_TIME
       6B78  _HEARTBEAT_TIME
       6B86  _DASHBOARD_TIME
       6B94  _REFRESH_TIME
       6C44  _timer1_ovf_isr
       6D23  _can_rx_isr
       6FC1  _CANRX
       70D4  _getMessageCrc
       7101  _getMessageCrc1
       712E  _CANreset
       7390  _CAN_setup
       7396  _CANinit
       73B4  _MultiFrameMessageTransmission
       7601  _MultiFrameMessageTransmission1
       77EA  _CANTX
       78E6  _CANTX_BUFFER_CHECK
       7940  _MOB_ERROR_CHECKER
       7967  _STANDBY_MODE
       796D  _ENABLE_MODE
       798C  _CAN_FUNCTIONS
       79A5  _init_CAT552
       79A7  _CAT552_RESET
       79B2  _RESET_DOLBY
       79F5  _DOLBY_DECODER_STATUS
       7A02  _DOLBY_CAT552_AUDIO_ERROR_CHECK
       7A51  _strlen
       7A5D  push_arg4
       7A5F  push_arg2
       7A62  div32u
       7A64  mod32u
       7A68  div32s
       7A6A  mod32s
       7A96  long_div_prolog
       7AA9  long_div_epilog
       7AB9  tst_R16_R19
       7ABE  tst_R24_R27
       7AC3  neg_R24_R27
       7ACC  pop_xgsetF0FC
       7AD7  push_xgsetF0FC
       7AD9  push_xgset30FC
       7ADB  push_xgset00FC
       7ADD  push_xgset003C
       7AE2  push_xgset300C
       7AE7  pop_xgset300C
       7AEC  push_xgsetF00C
       7AF3  pop_xgsetF00C
       7AFA  push_xgset303C
       7B01  pop_xgset303C
       7B08  push_xgsetF03C
       7B11  pop_xgsetF03C
       7B1A  neg32
       7B23  asgnblk
       7B3B  _EEPROMread_extIO
       7B42  _EEPROMwrite_extIO
       7B51  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   05E1 =   1505. bytes (rel,con,ram)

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
       0131  _x
       0132  _dashboard_enabled
       0133  _create_message
       0134  _no_more_programs
       0135  _datarate_count
       0136  _program_count
       0137  _sdi_change
       0138  _pdialnorm_settings
       0139  _ppcm_delay
       013A  _save_settings
       013B  _pmetadata_delay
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
       0647  _destination_address
       0648  _message_type
       0649  _message_type_response
       064A  _length
       064B  _flags
       064C  _frame_count
       064D  _mob_temp
       064E  _allow_tx
       064F  _completed_CAN_tx
       0650  _command_response
       0651  _start_parameter_dump
       0652  _time_elasped
       0656  _timer_constant
       065A  _message_index
       065B  _MOB_test_buffer
       068D  _MOB_test_index
       068E  _MOB_read_buffer
       06C0  _source_test_index
       06C1  _canbus_status
       06C2  _canbus_status_page_hold
       06C3  _reboot_device
       06C4  _pointer_index
       06C5  _interrupt_counter
       06C7  _dashboard_initializing
       06C8  _tx_interrupt_counter
       06CA  _can_data_rx
       06CC  _dashboard_index
       06CD  _MOB_error_counter
       06CF  _dashboard_count
       06D0  _MOB_buffer_free
       06D1  _MOB_error
       06D2  _Dolby_decoder_functioning
       06D3  _Dolby_card_status
       06D4  _dolby_counter
       06D6  _pDolby_decoder_functioning
       06D7  _cat_error_counter
       06D8  _cat552_map_error_flag
       06D9  _cat552_error_flag
       06DA  _Dolby_card_stable
       06DB  _dolby_audio_cat_error
       06DC  _dolby_audio_cat_error_counter
       06DE  _dolby_error_check_complete
       06DF  _dolby_audio_cat_not_error_counter
       06E1  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   06E1   07FB =   2043. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       06E1  _vertical_sync_counter
       06E1  __bss_start
       06E2  _vertical_sync_received
       06E3  _Emb_Astatus
       06E5  _SD_Astatus_clock_phase
       06E6  _Dolby_Astatus
       06E7  _Audio_sync_flag
       06E8  _aes4_chact
       06E9  _aes3_chact
       06EA  _aes2_chact
       06EB  _aes1_chact
       06EC  _calibration_data
       06ED  _input_selected
       06EE  _audio_status
       06EF  _sd_fifo_full
       06F0  _group1_mux_detect
       06F1  _gpi2_counter
       06F2  _gpi1_counter
       06F3  _gpo2_active
       06F4  _gpo1_active
       06F5  _gpi2_release
       06F6  _gpi2_pressed
       06F7  _gpi1_release
       06F8  _gpi1_pressed
       06F9  _pgpi2_status
       06FA  _pgpi1_status
       06FB  _gpi2_status
       06FC  _gpi1_status
       06FD  _sd_audio_stable
       06FE  _dip_switches2
       06FF  _dip_switches
       0700  _reset_counter
       0702  _pgpi
       0703  _ad_result_lower
       0704  _ad_result_upper
       0705  _altera_buffer_constant
       0707  _ALTERA_BUFFER_in
       08BF  _ALTERA_BUFFER_out
       0A77  _dvb_asi
       0A78  _gs1559_locked
       0A79  _lock59
       0A7A  _sdi_format
       0A7B  _psmpte
       0A7C  _sd_hd
       0A7D  _smpte
       0A7E  _rc_byp
       0A7F  _Adata
       0A80  _Aformat
       0A81  _Astatus
       0A82  _Response57
       0A86  _Response56
       0A8A  _Response55
       0A8E  _Response54
       0A92  _Response53
       0A96  _Response52
       0A9A  _Response51
       0A9E  _Current_Message_Parameter
       0AA2  _MenuSet2
       0AA6  _MenuSet1
       0AAA  _MenuSet
       0AAE  _Menu5OID
       0AB2  _Menu4OID
       0AB6  _Menu3OID
       0ABA  _Menu2OID
       0ABE  _Menu1OID
       0AC2  _Menu0OID
       0AC6  _ParamOIDS
       0ACA  _Current_Message
       0BCE  _pframerate
       0BCF  _pdolbye_config
       0BD0  _plock625
       0BD1  _plock525
       0BD2  _plock60_5994
       0BD3  _plock720
       0BD4  _plock1080
       0BD5  _pframe_rate_60
       0BD6  _pframe_rate_50
       0BD7  _phd
       0BD8  _psd
       0BD9  _pvanc_detected
       0BDA  _ploro_slev
       0BE2  _ploro_clev
       0BEA  _pltrt_slev
       0BF2  _pltrt_clev
       0BFA  _pdmixmod
       0C02  _pxbsi1e
       0C0A  _pdialnorm
       0C12  _plfeon
       0C1A  _pdsurmod
       0C22  _pslev
       0C2A  _pclev
       0C32  _pacmod
       0C3A  _dolby_card_active4_change
       0C3B  _dolby_card_active3_change
       0C3C  _dolby_card_active2_change
       0C3D  _pdolby_card_active
       0C3E  _raw_dolby_card_active
       0C3F  _dolby_card_active
       0C40  _pcm_delay
       0C41  _dialnorm_change
       0C42  _audio_group_detect
       0C43  _loro_slev
       0C4B  _loro_clev
       0C53  _ltrt_slev
       0C5B  _ltrt_clev
       0C63  _dmixmod
       0C6B  _xbsi1e
       0C73  _dialnorm
       0C7B  _lfeon
       0C83  _dsurmod
       0C8B  _slev
       0C93  _clev
       0C9B  _bsmod
       0CA3  _acmod
       0CAB  _program_id
       0CB3  _segment_id
       0CBB  _pdatarate
       0CC3  _datarate
       0CCB  _framerate
       0CCC  _dolbye_config
       0CCD  _aes_volume_lower
       0CCE  _aes_volume_upper
       0CCF  _volume_lower
       0CD0  _volume_upper
       0CD1  _metadata_delay
       0CD2  _phd_audio_clock
       0CD3  _hd_audio_clock
       0CD4  _aes8_compressed
       0CD5  _aes7_compressed
       0CD6  _aes6_compressed
       0CD7  _aes5_compressed
       0CD8  _aes4_compressed
       0CD9  _aes3_compressed
       0CDA  _aes2_compressed
       0CDB  _aes1_compressed
       0CDC  _aes8_format
       0CDD  _aes7_format
       0CDE  _aes6_format
       0CDF  _aes5_format
       0CE0  _aes4_format
       0CE1  _aes3_format
       0CE2  _aes2_format
       0CE3  _aes1_format
       0CE4  _pline_number_LSB
       0CE5  _pline_number_MSB
       0CE6  _vanc_detected
       0CE7  _lock60_5994
       0CE8  _lock625
       0CE9  _lock525
       0CEA  _lock720
       0CEB  _lock1080
       0CEC  _frame_rate_60
       0CED  _frame_rate_50
       0CEE  _hd
       0CEF  _sd
       0CF0  _dialnorm_settings
       0CF1  _MOb_buffer
       0DD2  _CANPAGE_temp
       0DD3  _dashboard_counter_buffer
       0E9B  _canbus_status_buffer
       0EAA  _message_test_buffer
       0EDC  __bss_end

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

