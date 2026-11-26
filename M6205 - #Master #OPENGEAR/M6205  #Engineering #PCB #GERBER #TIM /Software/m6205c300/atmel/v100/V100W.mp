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
                             lit   0110   034C =    844. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0110  _Menu0OID_Message
       0110  __lit_start
       0122  _Menu2OID_Message
       0168  _Menu4OID_Message
       017C  _Menu5OID_Message
       0192  _Menu1OID_Message
       01AC  _ParamOIDS_Message
       020A  _Response51_Message
       0217  _Response52_Message
       0226  _Response53_Message
       0232  _Response54_Message
       023C  _Response55_Message
       0246  _Response56_Message
       0252  _Response57_Message
       025C  _crcTable
       045C  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   045C   07C3 =   1987. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       045C  __idata_start
       0C1F  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0C20   1212E =  74030. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0610  __text_start
       0610  __start
       0632  _exit
       0633  _wait
       063B  _port_init
       0655  _watchdog_init
       065A  _initialization
       0671  _DATA_INITIALIZATION
       067C  _HEX2STRING
       06E0  _INVERT_DATA
       06EC  _INVERT_INT_DATA
       06F7  _MIRROR
       0723  _REFRESH_LEDS
       0A10  _AUDIO_SYNC_CHECK
       0A46  _SD_CLOCK_PHASE_CHECK
       0AD0  _PROCESS_AUDIO_INFORMATION
       0AE7  _ALTERA_SORT
       16C8  _main
       188F  _READ_GPI
       18E8  _DEBOUNCE_GPI1
       18FC  _DEBOUNCE_GPI2
       1910  _READ_DIP_SWITCHES
       1914  _PROCESS_DIP_SWITCHES
       1955  _SD_RESET
       1992  _VOLUME_Table
       19B7  _ALTERA_ALIGNMENT_CHECK
       19FA  _adc_init
       1A05  _AD_CONVERTER_RESULT
       1A38  _AD_CONVERTER_SETUP
       1A65  _ADDRESS_TABLE
       1B49  _ALTERA_RESET
       1B53  _write_data
       1B64  _read_data
       1B74  _read_data1
       1B84  _read_data2
       1B94  _ALTERA_read_write
       1BB9  _ALTERA_read_write_data
       1BD4  _EEPROM_initialization
       1BD8  _SAVE_DATA
       1BE9  _READ_BOARD_ISSUE
       1BFC  _init_SHARC
       1BFE  _SHARC_RESET
       1C09  _READ_GS1559_STATUS
       1C15  _PROCESS_SDI_LOCK_STATUS
       1C32  _PROCESS_HD_SD_CONTROL
       1C3A  _init_CS8416
       1C52  _CS8416_write_ALL
       1C63  _CS8416_write1
       1C72  _CS8416_write2
       1C81  _CS8416_write_data
       1C92  _CS8416_read1
       1CA6  _CS8416_read2
       1CBA  _CS8416_read_data
       1CCA  _CS8416_READ_LOCK_ALL
       1CE1  _RESET_CS8416
       1D41  _PARAMETER_UPDATE
       1E9E  _DATA_SETUP
       1FB9  _CAN_TX_TIMER
       242E  _DASHBOARD_RESPONSE_SETUP
       4D0E  _MESSAGE_CREATOR_WEBSITE_RESPONSE
       4D55  _MESSAGE_CREATOR_WEBSITE
       4DBA  _MESSAGE_CREATOR_SUPPLIER_RESPONSE
       4E01  _MESSAGE_CREATOR_SUPPLIER
       4E66  _MESSAGE_CREATOR_PRODUCT_RESPONSE
       4EAD  _MESSAGE_CREATOR_PRODUCT
       4F12  _MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE
       4F65  _MESSAGE_CREATOR_SOFTWARE_REVISION
       4FCA  _MESSAGE_CREATOR_NAME_RESPONSE
       5011  _MESSAGE_CREATOR_NAME
       5076  _MESSAGE_CREATOR_PARAMETER_21
       5228  _MESSAGE_CREATOR_PARAMETER_22
       538D  _MESSAGE_CREATOR_PARAMETER_23
       54F4  _MESSAGE_CREATOR_PARAMETER_2D
       5653  _MESSAGE_CREATOR_PARAMETER_2E
       570E  _MESSAGE_CREATOR_PARAMETER_2F
       5773  _MESSAGE_CREATOR_PARAMETER_2F_RESPONSE
       58FA  _MESSAGE_CREATOR_PARAMETER_210
       5A69  _MESSAGE_CREATOR_PARAMETER_214
       5BA6  _MESSAGE_CREATOR_PARAMETER_215
       5C61  _MESSAGE_CREATOR_PARAMETER_51
       5CC7  _MESSAGE_CREATOR_PARAMETER_52
       5D2D  _MESSAGE_CREATOR_PARAMETER_52_RESPONSE
       5D74  _MESSAGE_CREATOR_PARAMETER_615_715_RESPONSE
       5DBB  _MESSAGE_CREATOR_PARAMETER_53
       5E21  _MESSAGE_CREATOR_PARAMETER_54
       5E87  _MESSAGE_CREATOR_PARAMETER_55
       5EEC  _MESSAGE_CREATOR_PARAMETER_56
       5F52  _MESSAGE_CREATOR_PARAMETER_57
       5FB7  _MESSAGE_CREATOR_PARAMETER_HEADER
       60EC  _MESSAGE_CREATOR_PARAMETER_HEADER_RESPONSE
       617F  _MESSAGE_CREATOR_PARAMETER_ACMOD
       62B7  _MESSAGE_CREATOR_PARAMETER_ACMOD_RESPONSE
       635A  _MESSAGE_CREATOR_PARAMETER_AC3LFEON
       647A  _MESSAGE_CREATOR_PARAMETER_AC3LFEON_RESPONSE
       651D  _MESSAGE_CREATOR_PARAMETER_DATARATE
       6689  _MESSAGE_CREATOR_PARAMETER_DATARATE_RESPONSE
       672C  _MESSAGE_CREATOR_PARAMETER_AC3CLEV
       6854  _MESSAGE_CREATOR_PARAMETER_AC3CLEV_RESPONSE
       68F7  _MESSAGE_CREATOR_PARAMETER_AC3SLEV
       6A1F  _MESSAGE_CREATOR_PARAMETER_AC3SLEV_RESPONSE
       6AC2  _MESSAGE_CREATOR_PARAMETER_AC3DIALNORM
       6C90  _MESSAGE_CREATOR_PARAMETER_AC3DIALNORM_RESPONSE
       6D33  _MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM
       6E53  _MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM_RESPONSE
       6EF6  _MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX
       701E  _MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX_RESPONSE
       70C1  _MESSAGE_CREATOR_PARAMETER_615_715
       7133  _MESSAGE_CREATOR_PARAMETER_LTRT_CLEV
       726B  _MESSAGE_CREATOR_PARAMETER_LTRT_CLEV_RESPONSE
       730E  _MESSAGE_CREATOR_PARAMETER_LTRT_SLEV
       7446  _MESSAGE_CREATOR_PARAMETER_LTRT_SLEV_RESPONSE
       74E9  _MESSAGE_CREATOR_PARAMETER_LORO_CLEV
       7621  _MESSAGE_CREATOR_PARAMETER_LORO_CLEV_RESPONSE
       76C4  _MESSAGE_CREATOR_PARAMETER_LORO_SLEV
       77FC  _MESSAGE_CREATOR_PARAMETER_LORO_SLEV_RESPONSE
       789F  _MESSAGE_CREATOR_MENU_NAME1
       78E4  _MESSAGE_CREATOR_MENU_NAME2
       792A  _MESSAGE_CREATOR_MENU_NAME3
       7970  _MESSAGE_CREATOR_MENU_NAME4
       79B6  _MESSAGE_CREATOR_MENU_SET1
       79FB  _MESSAGE_CREATOR_MENU_SET2
       7A41  _MESSAGE_CREATOR_PARAMETER_41
       7AAE  _MESSAGE_CREATOR_PARAMETER_42
       7B1B  _MESSAGE_CREATOR_PARAMETER_43
       7B88  _MESSAGE_CREATOR_PARAMETER_71
       7C49  _MESSAGE_CREATOR_PARAMETER_72
       7D0A  _MESSAGE_CREATOR_PARAMETER_73
       7E3B  _MESSAGE_CREATOR_PARAMETER_74
       7F6C  _MESSAGE_CREATOR_PARAMETER_75
       7FD5  _MESSAGE_CREATOR_PARAMETER_75_RESPONSE
       802D  _MESSAGE_CREATOR_PARAMETER_76
       8096  _MESSAGE_CREATOR_PARAMETER_76_RESPONSE
       80EE  _MESSAGE_CREATOR_PARAMETER_77
       8157  _MESSAGE_CREATOR_PARAMETER_77_RESPONSE
       81AE  _MESSAGE_CREATOR_PARAMETER_78
       8217  _MESSAGE_CREATOR_PARAMETER_78_RESPONSE
       826D  _MESSAGE_CREATOR_PARAMETER_7C
       82D3  _MESSAGE_CREATOR_PARAMETER_7C_RESPONSE
       831A  _MESSAGE_CREATOR_PARAMETER_7A
       8380  _MESSAGE_CREATOR_PARAMETER_7A_RESPONSE
       83C7  _MESSAGE_CREATOR_PARAMETER_7B
       842D  _MESSAGE_CREATOR_PARAMETER_7B_RESPONSE
       8474  _MESSAGE_CREATOR_PARAMETER_31
       8589  _SAVE_INFORMATION_EEPROM
       859B  _RESTORE_INFORMATION_EEPROM
       85B3  _timer0_init
       85C1  _timer0_ovf_isr
       865B  _timer1_init
       867C  _STARTUP_TIME
       872A  _HEARTBEAT_TIME
       8738  _DASHBOARD_TIME
       8746  _REFRESH_TIME
       87F6  _timer1_ovf_isr
       88E3  _can_rx_isr
       8B81  _CANRX
       8C94  _getMessageCrc
       8CC1  _getMessageCrc1
       8CEE  _CANreset
       8F50  _CAN_setup
       8F56  _CANinit
       8F74  _MultiFrameMessageTransmission
       91C1  _MultiFrameMessageTransmission1
       93AA  _CANTX
       94A6  _CANTX_BUFFER_CHECK
       9500  _MOB_ERROR_CHECKER
       9527  _STANDBY_MODE
       952D  _ENABLE_MODE
       954C  _CAN_FUNCTIONS
       9565  _init_CAT552
       9567  _CAT552_RESET
       9572  _RESET_DOLBY
       95B5  _DOLBY_DECODER_STATUS
       95C2  _DOLBY_CAT552_AUDIO_ERROR_CHECK
       961A  _strlen
       9626  push_arg4
       9628  push_arg2
       962B  pop_xgsetF0FC
       9636  push_xgsetF0FC
       9638  push_xgset30FC
       963A  push_xgset00FC
       963C  push_xgset003C
       9641  push_xgset300C
       9646  pop_xgset300C
       964B  push_xgsetF00C
       9652  pop_xgsetF00C
       9659  push_xgset303C
       9660  pop_xgset303C
       9667  push_xgsetF03C
       9670  pop_xgsetF03C
       9679  asgnblk
       9691  _EEPROMread_extIO
       9698  _EEPROMwrite_extIO
       96A7  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   07C3 =   1987. bytes (rel,con,ram)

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
       0829  _destination_address
       082A  _message_type
       082B  _message_type_response
       082C  _length
       082D  _flags
       082E  _frame_count
       082F  _mob_temp
       0830  _allow_tx
       0831  _completed_CAN_tx
       0832  _command_response
       0833  _start_parameter_dump
       0834  _time_elasped
       0838  _timer_constant
       083C  _message_index
       083D  _MOB_test_buffer
       086F  _MOB_test_index
       0870  _MOB_read_buffer
       08A2  _source_test_index
       08A3  _canbus_status
       08A4  _canbus_status_page_hold
       08A5  _reboot_device
       08A6  _pointer_index
       08A7  _interrupt_counter
       08A9  _dashboard_initializing
       08AA  _tx_interrupt_counter
       08AC  _can_data_rx
       08AE  _dashboard_index
       08AF  _MOB_error_counter
       08B1  _dashboard_count
       08B2  _MOB_buffer_free
       08B3  _MOB_error
       08B4  _Dolby_decoder_functioning
       08B5  _Dolby_card_status
       08B6  _dolby_counter
       08B8  _pDolby_decoder_functioning
       08B9  _cat_error_counter
       08BA  _cat552_map_error_flag
       08BB  _cat552_error_flag
       08BC  _Dolby_card_stable
       08BD  _dolby_audio_cat_error
       08BE  _dolby_audio_cat_error_counter
       08C0  _dolby_error_check_complete
       08C1  _dolby_audio_cat_not_error_counter
       08C3  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   08C3   07F9 =   2041. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       08C3  _vertical_sync_counter
       08C3  __bss_start
       08C4  _vertical_sync_received
       08C5  _Emb_Astatus
       08C7  _SD_Astatus_clock_phase
       08C8  _Dolby_Astatus
       08C9  _Audio_sync_flag
       08CA  _aes4_chact
       08CB  _aes3_chact
       08CC  _aes2_chact
       08CD  _aes1_chact
       08CE  _calibration_data
       08CF  _input_selected
       08D0  _audio_status
       08D1  _sd_fifo_full
       08D2  _group1_mux_detect
       08D3  _gpi2_counter
       08D4  _gpi1_counter
       08D5  _gpo2_active
       08D6  _gpo1_active
       08D7  _gpi2_release
       08D8  _gpi2_pressed
       08D9  _gpi1_release
       08DA  _gpi1_pressed
       08DB  _pgpi2_status
       08DC  _pgpi1_status
       08DD  _gpi2_status
       08DE  _gpi1_status
       08DF  _sd_audio_stable
       08E0  _dip_switches
       08E1  _reset_counter
       08E3  _pgpi
       08E4  _ad_result_lower
       08E5  _ad_result_upper
       08E6  _altera_buffer_constant
       08E8  _ALTERA_BUFFER_in
       0AA0  _ALTERA_BUFFER_out
       0C58  _dvb_asi
       0C59  _gs1559_locked
       0C5A  _lock59
       0C5B  _sdi_format
       0C5C  _psmpte
       0C5D  _sd_hd
       0C5E  _smpte
       0C5F  _rc_byp
       0C60  _Adata
       0C61  _Aformat
       0C62  _Astatus
       0C63  _Response57
       0C67  _Response56
       0C6B  _Response55
       0C6F  _Response54
       0C73  _Response53
       0C77  _Response52
       0C7B  _Response51
       0C7F  _Current_Message_Parameter
       0C83  _MenuSet2
       0C87  _MenuSet1
       0C8B  _MenuSet
       0C8F  _Menu5OID
       0C93  _Menu4OID
       0C97  _Menu3OID
       0C9B  _Menu2OID
       0C9F  _Menu1OID
       0CA3  _Menu0OID
       0CA7  _ParamOIDS
       0CAB  _Current_Message
       0DAF  _pframerate
       0DB0  _pdolbye_config
       0DB1  _plock625
       0DB2  _plock525
       0DB3  _plock60_5994
       0DB4  _plock720
       0DB5  _plock1080
       0DB6  _pframe_rate_60
       0DB7  _pframe_rate_50
       0DB8  _phd
       0DB9  _psd
       0DBA  _pvanc_detected
       0DBB  _ploro_slev
       0DC3  _ploro_clev
       0DCB  _pltrt_slev
       0DD3  _pltrt_clev
       0DDB  _pdmixmod
       0DE3  _pxbsi1e
       0DEB  _pdialnorm
       0DF3  _plfeon
       0DFB  _pdsurmod
       0E03  _pslev
       0E0B  _pclev
       0E13  _pacmod
       0E1B  _dolby_card_active4_change
       0E1C  _dolby_card_active3_change
       0E1D  _dolby_card_active2_change
       0E1E  _pdolby_card_active
       0E1F  _raw_dolby_card_active
       0E20  _dolby_card_active
       0E21  _pcm_delay
       0E22  _dialnorm_change
       0E23  _audio_group_detect
       0E24  _loro_slev
       0E2C  _loro_clev
       0E34  _ltrt_slev
       0E3C  _ltrt_clev
       0E44  _dmixmod
       0E4C  _xbsi1e
       0E54  _dialnorm
       0E5C  _lfeon
       0E64  _dsurmod
       0E6C  _slev
       0E74  _clev
       0E7C  _bsmod
       0E84  _acmod
       0E8C  _program_id
       0E94  _segment_id
       0E9C  _pdatarate
       0EA4  _datarate
       0EAC  _framerate
       0EAD  _dolbye_config
       0EAE  _aes_volume_lower
       0EAF  _aes_volume_upper
       0EB0  _volume_lower
       0EB1  _volume_upper
       0EB2  _phd_audio_clock
       0EB3  _hd_audio_clock
       0EB4  _aes8_compressed
       0EB5  _aes7_compressed
       0EB6  _aes6_compressed
       0EB7  _aes5_compressed
       0EB8  _aes4_compressed
       0EB9  _aes3_compressed
       0EBA  _aes2_compressed
       0EBB  _aes1_compressed
       0EBC  _aes8_format
       0EBD  _aes7_format
       0EBE  _aes6_format
       0EBF  _aes5_format
       0EC0  _aes4_format
       0EC1  _aes3_format
       0EC2  _aes2_format
       0EC3  _aes1_format
       0EC4  _pline_number_LSB
       0EC5  _pline_number_MSB
       0EC6  _vanc_detected
       0EC7  _lock60_5994
       0EC8  _lock625
       0EC9  _lock525
       0ECA  _lock720
       0ECB  _lock1080
       0ECC  _frame_rate_60
       0ECD  _frame_rate_50
       0ECE  _hd
       0ECF  _sd
       0ED0  _dialnorm_settings
       0ED1  _MOb_buffer
       0FB2  _CANPAGE_temp
       0FB3  _dashboard_counter_buffer
       107B  _canbus_status_buffer
       108A  _message_test_buffer
       10BC  __bss_end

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

