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
                           idata   0464   05E0 =   1504. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0464  __idata_start
       0A44  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0A44   EC3C =  60476. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0522  __start
       0522  __text_start
       0544  _exit
       0545  _wait
       054D  _port_init
       0568  _watchdog_init
       056D  _initialization
       0584  _DATA_INITIALIZATION
       058F  _HEX2STRING
       05F3  _INVERT_DATA
       05FF  _INVERT_INT_DATA
       060A  _MIRROR
       0636  _REFRESH_LEDS
       0923  _AUDIO_SYNC_CHECK
       0959  _SD_CLOCK_PHASE_CHECK
       09E3  _PROCESS_AUDIO_INFORMATION
       09FA  _ALTERA_SORT
       15F4  _main
       186E  _READ_GPI
       18C7  _DEBOUNCE_GPI1
       18DB  _DEBOUNCE_GPI2
       18EF  _READ_DIP_SWITCHES
       18F8  _PROCESS_DIP_SWITCHES
       1993  _SD_RESET
       19D3  _VOLUME_Table
       19F8  _ALTERA_ALIGNMENT_CHECK
       1A3B  _adc_init
       1A46  _AD_CONVERTER_RESULT
       1A79  _AD_CONVERTER_SETUP
       1AA6  _ADDRESS_TABLE
       1B8A  _ALTERA_RESET
       1B94  _write_data
       1BA5  _read_data
       1BB5  _read_data1
       1BC5  _read_data2
       1BD5  _ALTERA_read_write
       1BFA  _ALTERA_read_write_data
       1C15  _EEPROM_initialization
       1C19  _SAVE_DATA
       1C2A  _READ_BOARD_ISSUE
       1C3D  _init_SHARC
       1C3F  _SHARC_RESET
       1C4A  _READ_GS1559_STATUS
       1C56  _PROCESS_SDI_LOCK_STATUS
       1C73  _PROCESS_HD_SD_CONTROL
       1C7B  _init_CS8416
       1C93  _CS8416_write_ALL
       1CA4  _CS8416_write1
       1CB3  _CS8416_write2
       1CC2  _CS8416_write_data
       1CD3  _CS8416_read1
       1CE7  _CS8416_read2
       1CFB  _CS8416_read_data
       1D0B  _CS8416_READ_LOCK_ALL
       1D22  _RESET_CS8416
       1D82  _PARAMETER_UPDATE
       1EF3  _DATA_SETUP
       200E  _CAN_TX_TIMER
       24D2  _DASHBOARD_RESPONSE_SETUP
       45E6  _MESSAGE_CREATOR_WEBSITE_RESPONSE
       462D  _MESSAGE_CREATOR_WEBSITE
       4692  _MESSAGE_CREATOR_SUPPLIER_RESPONSE
       46D9  _MESSAGE_CREATOR_SUPPLIER
       473E  _MESSAGE_CREATOR_PRODUCT_RESPONSE
       4785  _MESSAGE_CREATOR_PRODUCT
       47EA  _MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE
       483D  _MESSAGE_CREATOR_SOFTWARE_REVISION
       48A2  _MESSAGE_CREATOR_NAME_RESPONSE
       48E9  _MESSAGE_CREATOR_NAME
       494E  _MESSAGE_CREATOR_PARAMETER_24
       4B00  _MESSAGE_CREATOR_PARAMETER_22
       4C65  _MESSAGE_CREATOR_PARAMETER_23
       4DCC  _MESSAGE_CREATOR_PARAMETER_2D
       4F2B  _MESSAGE_CREATOR_PARAMETER_2E
       4FE6  _MESSAGE_CREATOR_PARAMETER_2F
       504B  _MESSAGE_CREATOR_PARAMETER_2F_RESPONSE
       51D2  _MESSAGE_CREATOR_PARAMETER_210
       5341  _MESSAGE_CREATOR_PARAMETER_214
       547E  _MESSAGE_CREATOR_PARAMETER_215
       5539  _MESSAGE_CREATOR_PARAMETER_51
       559F  _MESSAGE_CREATOR_PARAMETER_52
       5605  _MESSAGE_CREATOR_PARAMETER_52_RESPONSE
       564C  _MESSAGE_CREATOR_PARAMETER_615_715_RESPONSE
       5693  _MESSAGE_CREATOR_PARAMETER_53
       56F9  _MESSAGE_CREATOR_PARAMETER_54
       575F  _MESSAGE_CREATOR_PARAMETER_55
       57C4  _MESSAGE_CREATOR_PARAMETER_56
       582A  _MESSAGE_CREATOR_PARAMETER_57
       588F  _MESSAGE_CREATOR_PARAMETER_HEADER
       59C4  _MESSAGE_CREATOR_PARAMETER_HEADER_RESPONSE
       5A57  _MESSAGE_CREATOR_MENU_NAME1
       5A9C  _MESSAGE_CREATOR_MENU_NAME2
       5AE2  _MESSAGE_CREATOR_MENU_NAME3
       5B28  _MESSAGE_CREATOR_MENU_NAME4
       5B6E  _MESSAGE_CREATOR_MENU_SET1
       5BB3  _MESSAGE_CREATOR_MENU_SET2
       5BF9  _MESSAGE_CREATOR_PARAMETER_41
       5C66  _MESSAGE_CREATOR_PARAMETER_42
       5CD3  _MESSAGE_CREATOR_PARAMETER_43
       5D40  _MESSAGE_CREATOR_PARAMETER_71
       5E01  _MESSAGE_CREATOR_PARAMETER_72
       5EC2  _MESSAGE_CREATOR_PARAMETER_73
       5FF3  _MESSAGE_CREATOR_PARAMETER_74
       6124  _MESSAGE_CREATOR_PARAMETER_75
       618D  _MESSAGE_CREATOR_PARAMETER_75_RESPONSE
       61E5  _MESSAGE_CREATOR_PARAMETER_76
       624E  _MESSAGE_CREATOR_PARAMETER_76_RESPONSE
       62A6  _MESSAGE_CREATOR_PARAMETER_77
       630F  _MESSAGE_CREATOR_PARAMETER_77_RESPONSE
       6366  _MESSAGE_CREATOR_PARAMETER_78
       63CF  _MESSAGE_CREATOR_PARAMETER_78_RESPONSE
       6425  _MESSAGE_CREATOR_PARAMETER_7C
       648B  _MESSAGE_CREATOR_PARAMETER_7C_RESPONSE
       64D2  _MESSAGE_CREATOR_PARAMETER_7A
       6538  _MESSAGE_CREATOR_PARAMETER_7A_RESPONSE
       657F  _MESSAGE_CREATOR_PARAMETER_7B
       65E5  _MESSAGE_CREATOR_PARAMETER_7B_RESPONSE
       662C  _MESSAGE_CREATOR_PARAMETER_7D
       675B  _MESSAGE_CREATOR_PARAMETER_31
       6870  _MESSAGE_CREATOR_PARAMETER_40
       69B9  _SAVE_INFORMATION_EEPROM
       69CB  _RESTORE_INFORMATION_EEPROM
       69E3  _timer0_init
       69F1  _timer0_ovf_isr
       6A98  _timer1_init
       6AB9  _STARTUP_TIME
       6B67  _HEARTBEAT_TIME
       6B75  _DASHBOARD_TIME
       6B83  _REFRESH_TIME
       6C33  _timer1_ovf_isr
       6D12  _can_rx_isr
       6FB0  _CANRX
       70C3  _getMessageCrc
       70F0  _getMessageCrc1
       711D  _CANreset
       737F  _CAN_setup
       7385  _CANinit
       73A3  _MultiFrameMessageTransmission
       75F0  _MultiFrameMessageTransmission1
       77D9  _CANTX
       78D5  _CANTX_BUFFER_CHECK
       792F  _MOB_ERROR_CHECKER
       7956  _STANDBY_MODE
       795C  _ENABLE_MODE
       797B  _CAN_FUNCTIONS
       7994  _init_CAT552
       7996  _CAT552_RESET
       79A1  _RESET_DOLBY
       79E4  _DOLBY_DECODER_STATUS
       79F1  _DOLBY_CAT552_AUDIO_ERROR_CHECK
       7A40  _strlen
       7A4C  push_arg4
       7A4E  push_arg2
       7A51  div32u
       7A53  mod32u
       7A57  div32s
       7A59  mod32s
       7A85  long_div_prolog
       7A98  long_div_epilog
       7AA8  tst_R16_R19
       7AAD  tst_R24_R27
       7AB2  neg_R24_R27
       7ABB  pop_xgsetF0FC
       7AC6  push_xgsetF0FC
       7AC8  push_xgset30FC
       7ACA  push_xgset00FC
       7ACC  push_xgset003C
       7AD1  push_xgset300C
       7AD6  pop_xgset300C
       7ADB  push_xgsetF00C
       7AE2  pop_xgsetF00C
       7AE9  push_xgset303C
       7AF0  pop_xgset303C
       7AF7  push_xgsetF03C
       7B00  pop_xgsetF03C
       7B09  neg32
       7B12  asgnblk
       7B2A  _EEPROMread_extIO
       7B31  _EEPROMwrite_extIO
       7B40  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   05E0 =   1504. bytes (rel,con,ram)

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
       0646  _destination_address
       0647  _message_type
       0648  _message_type_response
       0649  _length
       064A  _flags
       064B  _frame_count
       064C  _mob_temp
       064D  _allow_tx
       064E  _completed_CAN_tx
       064F  _command_response
       0650  _start_parameter_dump
       0651  _time_elasped
       0655  _timer_constant
       0659  _message_index
       065A  _MOB_test_buffer
       068C  _MOB_test_index
       068D  _MOB_read_buffer
       06BF  _source_test_index
       06C0  _canbus_status
       06C1  _canbus_status_page_hold
       06C2  _reboot_device
       06C3  _pointer_index
       06C4  _interrupt_counter
       06C6  _dashboard_initializing
       06C7  _tx_interrupt_counter
       06C9  _can_data_rx
       06CB  _dashboard_index
       06CC  _MOB_error_counter
       06CE  _dashboard_count
       06CF  _MOB_buffer_free
       06D0  _MOB_error
       06D1  _Dolby_decoder_functioning
       06D2  _Dolby_card_status
       06D3  _dolby_counter
       06D5  _pDolby_decoder_functioning
       06D6  _cat_error_counter
       06D7  _cat552_map_error_flag
       06D8  _cat552_error_flag
       06D9  _Dolby_card_stable
       06DA  _dolby_audio_cat_error
       06DB  _dolby_audio_cat_error_counter
       06DD  _dolby_error_check_complete
       06DE  _dolby_audio_cat_not_error_counter
       06E0  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   06E0   07FB =   2043. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       06E0  _vertical_sync_counter
       06E0  __bss_start
       06E1  _vertical_sync_received
       06E2  _Emb_Astatus
       06E4  _SD_Astatus_clock_phase
       06E5  _Dolby_Astatus
       06E6  _Audio_sync_flag
       06E7  _aes4_chact
       06E8  _aes3_chact
       06E9  _aes2_chact
       06EA  _aes1_chact
       06EB  _calibration_data
       06EC  _input_selected
       06ED  _audio_status
       06EE  _sd_fifo_full
       06EF  _group1_mux_detect
       06F0  _gpi2_counter
       06F1  _gpi1_counter
       06F2  _gpo2_active
       06F3  _gpo1_active
       06F4  _gpi2_release
       06F5  _gpi2_pressed
       06F6  _gpi1_release
       06F7  _gpi1_pressed
       06F8  _pgpi2_status
       06F9  _pgpi1_status
       06FA  _gpi2_status
       06FB  _gpi1_status
       06FC  _sd_audio_stable
       06FD  _dip_switches2
       06FE  _dip_switches
       06FF  _reset_counter
       0701  _pgpi
       0702  _ad_result_lower
       0703  _ad_result_upper
       0704  _altera_buffer_constant
       0706  _ALTERA_BUFFER_in
       08BE  _ALTERA_BUFFER_out
       0A76  _dvb_asi
       0A77  _gs1559_locked
       0A78  _lock59
       0A79  _sdi_format
       0A7A  _psmpte
       0A7B  _sd_hd
       0A7C  _smpte
       0A7D  _rc_byp
       0A7E  _Adata
       0A7F  _Aformat
       0A80  _Astatus
       0A81  _Response57
       0A85  _Response56
       0A89  _Response55
       0A8D  _Response54
       0A91  _Response53
       0A95  _Response52
       0A99  _Response51
       0A9D  _Current_Message_Parameter
       0AA1  _MenuSet2
       0AA5  _MenuSet1
       0AA9  _MenuSet
       0AAD  _Menu5OID
       0AB1  _Menu4OID
       0AB5  _Menu3OID
       0AB9  _Menu2OID
       0ABD  _Menu1OID
       0AC1  _Menu0OID
       0AC5  _ParamOIDS
       0AC9  _Current_Message
       0BCD  _pframerate
       0BCE  _pdolbye_config
       0BCF  _plock625
       0BD0  _plock525
       0BD1  _plock60_5994
       0BD2  _plock720
       0BD3  _plock1080
       0BD4  _pframe_rate_60
       0BD5  _pframe_rate_50
       0BD6  _phd
       0BD7  _psd
       0BD8  _pvanc_detected
       0BD9  _ploro_slev
       0BE1  _ploro_clev
       0BE9  _pltrt_slev
       0BF1  _pltrt_clev
       0BF9  _pdmixmod
       0C01  _pxbsi1e
       0C09  _pdialnorm
       0C11  _plfeon
       0C19  _pdsurmod
       0C21  _pslev
       0C29  _pclev
       0C31  _pacmod
       0C39  _dolby_card_active4_change
       0C3A  _dolby_card_active3_change
       0C3B  _dolby_card_active2_change
       0C3C  _pdolby_card_active
       0C3D  _raw_dolby_card_active
       0C3E  _dolby_card_active
       0C3F  _pcm_delay
       0C40  _dialnorm_change
       0C41  _audio_group_detect
       0C42  _loro_slev
       0C4A  _loro_clev
       0C52  _ltrt_slev
       0C5A  _ltrt_clev
       0C62  _dmixmod
       0C6A  _xbsi1e
       0C72  _dialnorm
       0C7A  _lfeon
       0C82  _dsurmod
       0C8A  _slev
       0C92  _clev
       0C9A  _bsmod
       0CA2  _acmod
       0CAA  _program_id
       0CB2  _segment_id
       0CBA  _pdatarate
       0CC2  _datarate
       0CCA  _framerate
       0CCB  _dolbye_config
       0CCC  _aes_volume_lower
       0CCD  _aes_volume_upper
       0CCE  _volume_lower
       0CCF  _volume_upper
       0CD0  _metadata_delay
       0CD1  _phd_audio_clock
       0CD2  _hd_audio_clock
       0CD3  _aes8_compressed
       0CD4  _aes7_compressed
       0CD5  _aes6_compressed
       0CD6  _aes5_compressed
       0CD7  _aes4_compressed
       0CD8  _aes3_compressed
       0CD9  _aes2_compressed
       0CDA  _aes1_compressed
       0CDB  _aes8_format
       0CDC  _aes7_format
       0CDD  _aes6_format
       0CDE  _aes5_format
       0CDF  _aes4_format
       0CE0  _aes3_format
       0CE1  _aes2_format
       0CE2  _aes1_format
       0CE3  _pline_number_LSB
       0CE4  _pline_number_MSB
       0CE5  _vanc_detected
       0CE6  _lock60_5994
       0CE7  _lock625
       0CE8  _lock525
       0CE9  _lock720
       0CEA  _lock1080
       0CEB  _frame_rate_60
       0CEC  _frame_rate_50
       0CED  _hd
       0CEE  _sd
       0CEF  _dialnorm_settings
       0CF0  _MOb_buffer
       0DD1  _CANPAGE_temp
       0DD2  _dashboard_counter_buffer
       0E9A  _canbus_status_buffer
       0EA9  _message_test_buffer
       0EDB  __bss_end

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

