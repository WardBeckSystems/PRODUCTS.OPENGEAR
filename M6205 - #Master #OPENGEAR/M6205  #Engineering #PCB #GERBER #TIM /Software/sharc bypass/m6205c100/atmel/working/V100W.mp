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
                             lit   0114   031A =    794. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0114  _Menu0OID_Message
       0114  __lit_start
       0126  _Menu2OID_Message
       016C  _Menu4OID_Message
       0174  _Menu5OID_Message
       017E  _Menu1OID_Message
       0190  _ParamOIDS_Message
       01DC  _Response51_Message
       01E9  _Response52_Message
       01F8  _Response53_Message
       0204  _Response54_Message
       020E  _Response55_Message
       0218  _Response56_Message
       0224  _Response57_Message
       022E  _crcTable
       042E  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   042E   0760 =   1888. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       042E  __idata_start
       0B8E  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0B8E   12DD4 =  77268. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       05C7  __start
       05C7  __text_start
       05E9  _exit
       05EA  _wait
       05F2  _port_init
       060C  _watchdog_init
       0611  _initialization
       0628  _DATA_INITIALIZATION
       0633  _HEX2STRING
       0697  _INVERT_DATA
       06A3  _INVERT_INT_DATA
       06AE  _MIRROR
       06DA  _REFRESH_LEDS
       09DF  _AUDIO_SYNC_CHECK
       0A15  _SD_CLOCK_PHASE_CHECK
       0A9F  _PROCESS_AUDIO_INFORMATION
       0AB6  _ALTERA_SORT
       1678  _main
       17F0  _READ_GPI
       184F  _DEBOUNCE_GPI1
       186E  _DEBOUNCE_GPI2
       188D  _READ_DIP_SWITCHES
       1891  _PROCESS_DIP_SWITCHES
       18D5  _SD_RESET
       190F  _VOLUME_Table
       1934  _ALTERA_ALIGNMENT_CHECK
       1977  _adc_init
       1982  _AD_CONVERTER_RESULT
       19B5  _AD_CONVERTER_SETUP
       19E2  _ADDRESS_TABLE
       1AC6  _ALTERA_RESET
       1AD0  _write_data
       1AE1  _read_data
       1AF1  _read_data1
       1B01  _read_data2
       1B11  _ALTERA_read_write
       1B36  _ALTERA_read_write_data
       1B51  _EEPROM_initialization
       1B55  _SAVE_DATA
       1B66  _READ_BOARD_ISSUE
       1B79  _init_SHARC
       1B7B  _SHARC_RESET
       1B86  _READ_GS1559_STATUS
       1B92  _PROCESS_SDI_LOCK_STATUS
       1BAF  _PROCESS_HD_SD_CONTROL
       1BB7  _init_CS8416
       1BCF  _CS8416_write_ALL
       1BE0  _CS8416_write1
       1BEF  _CS8416_write2
       1BFE  _CS8416_write_data
       1C0F  _CS8416_read1
       1C23  _CS8416_read2
       1C37  _CS8416_read_data
       1C47  _CS8416_READ_LOCK_ALL
       1C5E  _RESET_CS8416
       1CBE  _PARAMETER_UPDATE
       2043  _DATA_SETUP
       215D  _CAN_TX_TIMER
       2944  _DASHBOARD_RESPONSE_SETUP
       521D  _MESSAGE_CREATOR_WEBSITE_RESPONSE
       5264  _MESSAGE_CREATOR_WEBSITE
       52C9  _MESSAGE_CREATOR_SUPPLIER_RESPONSE
       5310  _MESSAGE_CREATOR_SUPPLIER
       5375  _MESSAGE_CREATOR_PRODUCT_RESPONSE
       53BC  _MESSAGE_CREATOR_PRODUCT
       5421  _MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE
       5474  _MESSAGE_CREATOR_SOFTWARE_REVISION
       54D9  _MESSAGE_CREATOR_NAME_RESPONSE
       5520  _MESSAGE_CREATOR_NAME
       5585  _MESSAGE_CREATOR_PARAMETER_21
       5737  _MESSAGE_CREATOR_PARAMETER_22
       589C  _MESSAGE_CREATOR_PARAMETER_23
       5A03  _MESSAGE_CREATOR_PARAMETER_2D
       5A68  _MESSAGE_CREATOR_PARAMETER_2D_RESPONSE
       5B86  _MESSAGE_CREATOR_PARAMETER_2E
       5C41  _MESSAGE_CREATOR_PARAMETER_2F
       5CA6  _MESSAGE_CREATOR_PARAMETER_2F_RESPONSE
       5E2D  _MESSAGE_CREATOR_PARAMETER_210
       5F9C  _MESSAGE_CREATOR_PARAMETER_214
       60D9  _MESSAGE_CREATOR_PARAMETER_215
       6194  _MESSAGE_CREATOR_PARAMETER_51
       61FA  _MESSAGE_CREATOR_PARAMETER_52
       6260  _MESSAGE_CREATOR_PARAMETER_52_RESPONSE
       62A7  _MESSAGE_CREATOR_PARAMETER_615_715_RESPONSE
       62EE  _MESSAGE_CREATOR_PARAMETER_53
       6354  _MESSAGE_CREATOR_PARAMETER_54
       63BA  _MESSAGE_CREATOR_PARAMETER_55
       641F  _MESSAGE_CREATOR_PARAMETER_56
       6485  _MESSAGE_CREATOR_PARAMETER_57
       64EA  _MESSAGE_CREATOR_PARAMETER_HEADER
       661F  _MESSAGE_CREATOR_PARAMETER_HEADER_RESPONSE
       66B2  _MESSAGE_CREATOR_PARAMETER_ACMOD
       67EA  _MESSAGE_CREATOR_PARAMETER_ACMOD_RESPONSE
       688D  _MESSAGE_CREATOR_PARAMETER_AC3LFEON
       69AD  _MESSAGE_CREATOR_PARAMETER_AC3LFEON_RESPONSE
       6A50  _MESSAGE_CREATOR_PARAMETER_DATARATE
       6BBC  _MESSAGE_CREATOR_PARAMETER_DATARATE_RESPONSE
       6C5F  _MESSAGE_CREATOR_PARAMETER_AC3CLEV
       6D87  _MESSAGE_CREATOR_PARAMETER_AC3CLEV_RESPONSE
       6E2A  _MESSAGE_CREATOR_PARAMETER_AC3SLEV
       6F52  _MESSAGE_CREATOR_PARAMETER_AC3SLEV_RESPONSE
       6FF5  _MESSAGE_CREATOR_PARAMETER_AC3DIALNORM
       71C3  _MESSAGE_CREATOR_PARAMETER_AC3DIALNORM_RESPONSE
       7266  _MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM
       7386  _MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM_RESPONSE
       7429  _MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX
       7551  _MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX_RESPONSE
       75F4  _MESSAGE_CREATOR_PARAMETER_615_715
       7666  _MESSAGE_CREATOR_PARAMETER_LTRT_CLEV
       779E  _MESSAGE_CREATOR_PARAMETER_LTRT_CLEV_RESPONSE
       7841  _MESSAGE_CREATOR_PARAMETER_LTRT_SLEV
       7979  _MESSAGE_CREATOR_PARAMETER_LTRT_SLEV_RESPONSE
       7A1C  _MESSAGE_CREATOR_PARAMETER_LORO_CLEV
       7B54  _MESSAGE_CREATOR_PARAMETER_LORO_CLEV_RESPONSE
       7BF7  _MESSAGE_CREATOR_PARAMETER_LORO_SLEV
       7D2F  _MESSAGE_CREATOR_PARAMETER_LORO_SLEV_RESPONSE
       7DD2  _MESSAGE_CREATOR_MENU_NAME1
       7E18  _MESSAGE_CREATOR_MENU_NAME2
       7E5E  _MESSAGE_CREATOR_MENU_NAME3
       7EA5  _MESSAGE_CREATOR_MENU_NAME4
       7EEC  _MESSAGE_CREATOR_MENU_SET1
       7F31  _MESSAGE_CREATOR_MENU_SET2
       7F77  _MESSAGE_CREATOR_PARAMETER_41
       7FE4  _MESSAGE_CREATOR_PARAMETER_42
       8051  _MESSAGE_CREATOR_PARAMETER_43
       80BE  _MESSAGE_CREATOR_PARAMETER_71
       817F  _MESSAGE_CREATOR_PARAMETER_72
       8240  _MESSAGE_CREATOR_PARAMETER_73
       8371  _MESSAGE_CREATOR_PARAMETER_74
       84A2  _MESSAGE_CREATOR_PARAMETER_75
       850B  _MESSAGE_CREATOR_PARAMETER_75_RESPONSE
       8563  _MESSAGE_CREATOR_PARAMETER_76
       85CC  _MESSAGE_CREATOR_PARAMETER_76_RESPONSE
       8624  _MESSAGE_CREATOR_PARAMETER_77
       868D  _MESSAGE_CREATOR_PARAMETER_77_RESPONSE
       86E4  _MESSAGE_CREATOR_PARAMETER_7F
       87F7  _MESSAGE_CREATOR_PARAMETER_78
       8860  _MESSAGE_CREATOR_PARAMETER_78_RESPONSE
       88B6  _MESSAGE_CREATOR_PARAMETER_7C
       891C  _MESSAGE_CREATOR_PARAMETER_7C_RESPONSE
       8963  _MESSAGE_CREATOR_PARAMETER_7A
       89C9  _MESSAGE_CREATOR_PARAMETER_7A_RESPONSE
       8A10  _MESSAGE_CREATOR_PARAMETER_7B
       8A76  _MESSAGE_CREATOR_PARAMETER_7B_RESPONSE
       8ABD  _MESSAGE_CREATOR_PARAMETER_31
       8BD2  _SAVE_INFORMATION_EEPROM
       8BD8  _RESTORE_INFORMATION_EEPROM
       8BE1  _timer0_init
       8BEF  _timer0_ovf_isr
       8C89  _timer1_init
       8CAA  _STARTUP_TIME
       8D58  _HEARTBEAT_TIME
       8D66  _DASHBOARD_TIME
       8D74  _REFRESH_TIME
       8E24  _timer1_ovf_isr
       8F11  _can_rx_isr
       91AF  _CANRX
       92C1  _getMessageCrc
       92EE  _getMessageCrc1
       931B  _CANreset
       9563  _CAN_setup
       9569  _CANinit
       9587  _MultiFrameMessageTransmission
       97D4  _MultiFrameMessageTransmission1
       99BD  _CANTX
       9AB0  _CANTX_BUFFER_CHECK
       9B0A  _MOB_ERROR_CHECKER
       9B31  _STANDBY_MODE
       9B37  _ENABLE_MODE
       9B56  _CAN_FUNCTIONS
       9B6F  _init_CAT552
       9B71  _CAT552_RESET
       9B7C  _RESET_DOLBY
       9BBF  _DOLBY_DECODER_STATUS
       9BCC  _DOLBY_CAT552_AUDIO_ERROR_CHECK
       9C24  _strlen
       9C30  push_arg4
       9C32  push_arg2
       9C35  pop_xgsetF0FC
       9C40  push_xgsetF0FC
       9C42  push_xgset30FC
       9C44  push_xgset00FC
       9C46  push_xgset003C
       9C4B  push_xgset300C
       9C50  pop_xgset300C
       9C55  push_xgsetF00C
       9C5C  pop_xgsetF00C
       9C63  push_xgset303C
       9C6A  pop_xgset303C
       9C71  push_xgsetF03C
       9C7A  pop_xgsetF03C
       9C83  asgnblk
       9C9B  _EEPROMread_extIO
       9CA2  _EEPROMwrite_extIO
       9CB1  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0760 =   1888. bytes (rel,con,ram)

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
       0130  _dashboard_enabled
       0131  _create_message
       0132  _no_more_programs
       0133  _datarate_count
       0134  _program_count
       0135  _sdi_change
       0136  _pdialnorm_settings
       0137  _ppcm_delay
       0138  _save_settings
       0139  _line_number_MSB
       013A  _line_number_LSB
       013B  _max_programs
       013C  _parameter_change
       013D  _parameter_tx_complete
       013E  _parameter_refresh
       013F  _aes1_lock
       0140  _aes2_lock
       0141  _aes3_lock
       0142  _aes4_lock
       0143  _aes5_lock
       0144  _aes6_lock
       0145  _aes7_lock
       0146  _aes8_lock
       0147  _aes_lock1
       0148  _aes_lock2
       0149  _paes1_lock
       014A  _paes2_lock
       014B  _paes3_lock
       014C  _paes4_lock
       014D  _paes5_lock
       014E  _paes6_lock
       014F  _paes7_lock
       0150  _paes8_lock
       0151  _paes_lock1
       0152  _paes_lock2
       0153  _psdi_format
       0154  _frame_tx
       07C6  _destination_address
       07C7  _message_type
       07C8  _message_type_response
       07C9  _length
       07CA  _flags
       07CB  _frame_count
       07CC  _mob_temp
       07CD  _allow_tx
       07CE  _completed_CAN_tx
       07CF  _command_response
       07D0  _start_parameter_dump
       07D1  _time_elasped
       07D5  _timer_constant
       07D9  _message_index
       07DA  _MOB_test_buffer
       080C  _MOB_test_index
       080D  _MOB_read_buffer
       083F  _source_test_index
       0840  _canbus_status
       0841  _canbus_status_page_hold
       0842  _reboot_device
       0843  _pointer_index
       0844  _interrupt_counter
       0846  _dashboard_initializing
       0847  _tx_interrupt_counter
       0849  _can_data_rx
       084B  _dashboard_index
       084C  _MOB_error_counter
       084E  _dashboard_count
       084F  _MOB_buffer_free
       0850  _MOB_error
       0851  _Dolby_decoder_functioning
       0852  _Dolby_card_status
       0853  _dolby_counter
       0855  _pDolby_decoder_functioning
       0856  _cat_error_counter
       0857  _cat552_map_error_flag
       0858  _cat552_error_flag
       0859  _Dolby_card_stable
       085A  _dolby_audio_cat_error
       085B  _dolby_audio_cat_error_counter
       085D  _dolby_error_check_complete
       085E  _dolby_audio_cat_not_error_counter
       0860  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0860   07FD =   2045. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0860  _vertical_sync_counter
       0860  __bss_start
       0861  _vertical_sync_received
       0862  _Emb_Astatus
       0864  _SD_Astatus_clock_phase
       0865  _Dolby_Astatus
       0866  _Audio_sync_flag
       0867  _aes4_chact
       0868  _aes3_chact
       0869  _aes2_chact
       086A  _aes1_chact
       086B  _calibration_data
       086C  _input_selected
       086D  _audio_status
       086E  _sd_fifo_full
       086F  _group1_mux_detect
       0870  _gpi2_counter
       0872  _gpi1_counter
       0874  _gpi2_release
       0875  _gpi2_pressed
       0876  _gpi1_release
       0877  _gpi1_pressed
       0878  _pgpi2_status
       0879  _pgpi1_status
       087A  _gpi2_status
       087B  _gpi1_status
       087C  _pgpo2_active
       087D  _pgpo1_active
       087E  _gpo2_active
       087F  _gpo1_active
       0880  _sd_audio_stable
       0881  _dip_switches
       0882  _reset_counter
       0884  _pgpi
       0885  _ad_result_lower
       0886  _ad_result_upper
       0887  _altera_buffer_constant
       0889  _ALTERA_BUFFER_in
       0A41  _ALTERA_BUFFER_out
       0BF9  _dvb_asi
       0BFA  _gs1559_locked
       0BFB  _lock59
       0BFC  _sdi_format
       0BFD  _psmpte
       0BFE  _sd_hd
       0BFF  _smpte
       0C00  _rc_byp
       0C01  _Adata
       0C02  _Aformat
       0C03  _Astatus
       0C04  _Response57
       0C08  _Response56
       0C0C  _Response55
       0C10  _Response54
       0C14  _Response53
       0C18  _Response52
       0C1C  _Response51
       0C20  _Current_Message_Parameter
       0C24  _MenuSet2
       0C28  _MenuSet1
       0C2C  _MenuSet
       0C30  _Menu5OID
       0C34  _Menu4OID
       0C38  _Menu3OID
       0C3C  _Menu2OID
       0C40  _Menu1OID
       0C44  _Menu0OID
       0C48  _ParamOIDS
       0C4C  _Current_Message
       0D50  _pframerate
       0D51  _pdolbye_config
       0D52  _plock625
       0D53  _plock525
       0D54  _plock60_5994
       0D55  _plock720
       0D56  _plock1080
       0D57  _pframe_rate_60
       0D58  _pframe_rate_50
       0D59  _phd
       0D5A  _psd
       0D5B  _pvanc_detected
       0D5C  _ploro_slev
       0D64  _ploro_clev
       0D6C  _pltrt_slev
       0D74  _pltrt_clev
       0D7C  _pdmixmod
       0D84  _pxbsi1e
       0D8C  _pdialnorm
       0D94  _plfeon
       0D9C  _pdsurmod
       0DA4  _pslev
       0DAC  _pclev
       0DB4  _pacmod
       0DBC  _dolby_card_active4_change
       0DBD  _dolby_card_active3_change
       0DBE  _dolby_card_active2_change
       0DBF  _pdolby_card_active
       0DC0  _raw_dolby_card_active
       0DC1  _dolby_card_active
       0DC2  _pcm_delay
       0DC3  _dialnorm_change
       0DC4  _audio_group_detect
       0DC5  _loro_slev
       0DCD  _loro_clev
       0DD5  _ltrt_slev
       0DDD  _ltrt_clev
       0DE5  _dmixmod
       0DED  _xbsi1e
       0DF5  _dialnorm
       0DFD  _lfeon
       0E05  _dsurmod
       0E0D  _slev
       0E15  _clev
       0E1D  _bsmod
       0E25  _acmod
       0E2D  _program_id
       0E35  _segment_id
       0E3D  _pdatarate
       0E45  _datarate
       0E4D  _framerate
       0E4E  _dolbye_config
       0E4F  _aes_volume_lower
       0E50  _aes_volume_upper
       0E51  _volume_lower
       0E52  _volume_upper
       0E53  _phd_audio_clock
       0E54  _hd_audio_clock
       0E55  _aes8_compressed
       0E56  _aes7_compressed
       0E57  _aes6_compressed
       0E58  _aes5_compressed
       0E59  _aes4_compressed
       0E5A  _aes3_compressed
       0E5B  _aes2_compressed
       0E5C  _aes1_compressed
       0E5D  _aes8_format
       0E5E  _aes7_format
       0E5F  _aes6_format
       0E60  _aes5_format
       0E61  _aes4_format
       0E62  _aes3_format
       0E63  _aes2_format
       0E64  _aes1_format
       0E65  _pline_number_LSB
       0E66  _pline_number_MSB
       0E67  _vanc_detected
       0E68  _lock60_5994
       0E69  _lock625
       0E6A  _lock525
       0E6B  _lock720
       0E6C  _lock1080
       0E6D  _frame_rate_60
       0E6E  _frame_rate_50
       0E6F  _hd
       0E70  _sd
       0E71  _dialnorm_settings
       0E72  _MOb_buffer
       0F53  _CANPAGE_temp
       0F54  _dashboard_counter_buffer
       101C  _canbus_status_buffer
       102B  _message_test_buffer
       105D  __bss_end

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
<library>	[ strlen.s, asave.s, gpop5.s, gpush.s, gpushx.s, gpushz.s, gpusha.s, gpushb.s, struct.s, eepromrm169.s ]
[ eepromwm169.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x3c

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

