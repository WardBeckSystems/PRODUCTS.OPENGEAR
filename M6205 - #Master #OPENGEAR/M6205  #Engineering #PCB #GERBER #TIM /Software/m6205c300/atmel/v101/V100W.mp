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
                           idata   045C   07D8 =   2008. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       045C  __idata_start
       0C34  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0C34   1260C =  75276. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       061A  __text_start
       061A  __start
       063C  _exit
       063D  _wait
       0645  _port_init
       065F  _watchdog_init
       0664  _initialization
       067B  _DATA_INITIALIZATION
       0686  _HEX2STRING
       06EA  _INVERT_DATA
       06F6  _INVERT_INT_DATA
       0701  _MIRROR
       072D  _REFRESH_LEDS
       0A1A  _AUDIO_SYNC_CHECK
       0A50  _SD_CLOCK_PHASE_CHECK
       0ADA  _PROCESS_AUDIO_INFORMATION
       0AF1  _ALTERA_SORT
       16D2  _main
       194C  _READ_GPI
       19A5  _DEBOUNCE_GPI1
       19B9  _DEBOUNCE_GPI2
       19CD  _READ_DIP_SWITCHES
       19D1  _PROCESS_DIP_SWITCHES
       1A12  _SD_RESET
       1A4F  _VOLUME_Table
       1A74  _ALTERA_ALIGNMENT_CHECK
       1AB7  _adc_init
       1AC2  _AD_CONVERTER_RESULT
       1AF5  _AD_CONVERTER_SETUP
       1B22  _ADDRESS_TABLE
       1C06  _ALTERA_RESET
       1C10  _write_data
       1C21  _read_data
       1C31  _read_data1
       1C41  _read_data2
       1C51  _ALTERA_read_write
       1C76  _ALTERA_read_write_data
       1C91  _EEPROM_initialization
       1C95  _SAVE_DATA
       1CA6  _READ_BOARD_ISSUE
       1CB9  _init_SHARC
       1CBB  _SHARC_RESET
       1CC6  _READ_GS1559_STATUS
       1CD2  _PROCESS_SDI_LOCK_STATUS
       1CEF  _PROCESS_HD_SD_CONTROL
       1CF7  _init_CS8416
       1D0F  _CS8416_write_ALL
       1D20  _CS8416_write1
       1D2F  _CS8416_write2
       1D3E  _CS8416_write_data
       1D4F  _CS8416_read1
       1D63  _CS8416_read2
       1D77  _CS8416_read_data
       1D87  _CS8416_READ_LOCK_ALL
       1D9E  _RESET_CS8416
       1DFE  _PARAMETER_UPDATE
       1F5B  _DATA_SETUP
       2076  _CAN_TX_TIMER
       24EB  _DASHBOARD_RESPONSE_SETUP
       4DCB  _MESSAGE_CREATOR_WEBSITE_RESPONSE
       4E12  _MESSAGE_CREATOR_WEBSITE
       4E77  _MESSAGE_CREATOR_SUPPLIER_RESPONSE
       4EBE  _MESSAGE_CREATOR_SUPPLIER
       4F23  _MESSAGE_CREATOR_PRODUCT_RESPONSE
       4F6A  _MESSAGE_CREATOR_PRODUCT
       4FCF  _MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE
       5022  _MESSAGE_CREATOR_SOFTWARE_REVISION
       5087  _MESSAGE_CREATOR_NAME_RESPONSE
       50CE  _MESSAGE_CREATOR_NAME
       5133  _MESSAGE_CREATOR_PARAMETER_24
       52E5  _MESSAGE_CREATOR_PARAMETER_22
       544A  _MESSAGE_CREATOR_PARAMETER_23
       55B1  _MESSAGE_CREATOR_PARAMETER_2D
       5710  _MESSAGE_CREATOR_PARAMETER_2E
       57CB  _MESSAGE_CREATOR_PARAMETER_2F
       5830  _MESSAGE_CREATOR_PARAMETER_2F_RESPONSE
       59B7  _MESSAGE_CREATOR_PARAMETER_210
       5B26  _MESSAGE_CREATOR_PARAMETER_214
       5C63  _MESSAGE_CREATOR_PARAMETER_215
       5D1E  _MESSAGE_CREATOR_PARAMETER_51
       5D84  _MESSAGE_CREATOR_PARAMETER_52
       5DEA  _MESSAGE_CREATOR_PARAMETER_52_RESPONSE
       5E31  _MESSAGE_CREATOR_PARAMETER_615_715_RESPONSE
       5E78  _MESSAGE_CREATOR_PARAMETER_53
       5EDE  _MESSAGE_CREATOR_PARAMETER_54
       5F44  _MESSAGE_CREATOR_PARAMETER_55
       5FA9  _MESSAGE_CREATOR_PARAMETER_56
       600F  _MESSAGE_CREATOR_PARAMETER_57
       6074  _MESSAGE_CREATOR_PARAMETER_HEADER
       61A9  _MESSAGE_CREATOR_PARAMETER_HEADER_RESPONSE
       623C  _MESSAGE_CREATOR_PARAMETER_ACMOD
       6374  _MESSAGE_CREATOR_PARAMETER_ACMOD_RESPONSE
       6417  _MESSAGE_CREATOR_PARAMETER_AC3LFEON
       6537  _MESSAGE_CREATOR_PARAMETER_AC3LFEON_RESPONSE
       65DA  _MESSAGE_CREATOR_PARAMETER_DATARATE
       6746  _MESSAGE_CREATOR_PARAMETER_DATARATE_RESPONSE
       67E9  _MESSAGE_CREATOR_PARAMETER_AC3CLEV
       6911  _MESSAGE_CREATOR_PARAMETER_AC3CLEV_RESPONSE
       69B4  _MESSAGE_CREATOR_PARAMETER_AC3SLEV
       6ADC  _MESSAGE_CREATOR_PARAMETER_AC3SLEV_RESPONSE
       6B7F  _MESSAGE_CREATOR_PARAMETER_AC3DIALNORM
       6D4D  _MESSAGE_CREATOR_PARAMETER_AC3DIALNORM_RESPONSE
       6DF0  _MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM
       6F10  _MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM_RESPONSE
       6FB3  _MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX
       70DB  _MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX_RESPONSE
       717E  _MESSAGE_CREATOR_PARAMETER_615_715
       71F0  _MESSAGE_CREATOR_PARAMETER_LTRT_CLEV
       7328  _MESSAGE_CREATOR_PARAMETER_LTRT_CLEV_RESPONSE
       73CB  _MESSAGE_CREATOR_PARAMETER_LTRT_SLEV
       7503  _MESSAGE_CREATOR_PARAMETER_LTRT_SLEV_RESPONSE
       75A6  _MESSAGE_CREATOR_PARAMETER_LORO_CLEV
       76DE  _MESSAGE_CREATOR_PARAMETER_LORO_CLEV_RESPONSE
       7781  _MESSAGE_CREATOR_PARAMETER_LORO_SLEV
       78B9  _MESSAGE_CREATOR_PARAMETER_LORO_SLEV_RESPONSE
       795C  _MESSAGE_CREATOR_MENU_NAME1
       79A1  _MESSAGE_CREATOR_MENU_NAME2
       79E7  _MESSAGE_CREATOR_MENU_NAME3
       7A2D  _MESSAGE_CREATOR_MENU_NAME4
       7A73  _MESSAGE_CREATOR_MENU_SET1
       7AB8  _MESSAGE_CREATOR_MENU_SET2
       7AFE  _MESSAGE_CREATOR_PARAMETER_41
       7B6B  _MESSAGE_CREATOR_PARAMETER_42
       7BD8  _MESSAGE_CREATOR_PARAMETER_43
       7C45  _MESSAGE_CREATOR_PARAMETER_71
       7D06  _MESSAGE_CREATOR_PARAMETER_72
       7DC7  _MESSAGE_CREATOR_PARAMETER_73
       7EF8  _MESSAGE_CREATOR_PARAMETER_74
       8029  _MESSAGE_CREATOR_PARAMETER_75
       8092  _MESSAGE_CREATOR_PARAMETER_75_RESPONSE
       80EA  _MESSAGE_CREATOR_PARAMETER_76
       8153  _MESSAGE_CREATOR_PARAMETER_76_RESPONSE
       81AB  _MESSAGE_CREATOR_PARAMETER_77
       8214  _MESSAGE_CREATOR_PARAMETER_77_RESPONSE
       826B  _MESSAGE_CREATOR_PARAMETER_78
       82D4  _MESSAGE_CREATOR_PARAMETER_78_RESPONSE
       832A  _MESSAGE_CREATOR_PARAMETER_7C
       8390  _MESSAGE_CREATOR_PARAMETER_7C_RESPONSE
       83D7  _MESSAGE_CREATOR_PARAMETER_7A
       843D  _MESSAGE_CREATOR_PARAMETER_7A_RESPONSE
       8484  _MESSAGE_CREATOR_PARAMETER_7B
       84EA  _MESSAGE_CREATOR_PARAMETER_7B_RESPONSE
       8531  _MESSAGE_CREATOR_PARAMETER_31
       8646  _MESSAGE_CREATOR_PARAMETER_40
       878F  _SAVE_INFORMATION_EEPROM
       87A1  _RESTORE_INFORMATION_EEPROM
       87B9  _timer0_init
       87C7  _timer0_ovf_isr
       8861  _timer1_init
       8882  _STARTUP_TIME
       8930  _HEARTBEAT_TIME
       893E  _DASHBOARD_TIME
       894C  _REFRESH_TIME
       89FC  _timer1_ovf_isr
       8AE9  _can_rx_isr
       8D87  _CANRX
       8E9A  _getMessageCrc
       8EC7  _getMessageCrc1
       8EF4  _CANreset
       9156  _CAN_setup
       915C  _CANinit
       917A  _MultiFrameMessageTransmission
       93C7  _MultiFrameMessageTransmission1
       95B0  _CANTX
       96AC  _CANTX_BUFFER_CHECK
       9706  _MOB_ERROR_CHECKER
       972D  _STANDBY_MODE
       9733  _ENABLE_MODE
       9752  _CAN_FUNCTIONS
       976B  _init_CAT552
       976D  _CAT552_RESET
       9778  _RESET_DOLBY
       97BB  _DOLBY_DECODER_STATUS
       97C8  _DOLBY_CAT552_AUDIO_ERROR_CHECK
       9820  _strlen
       982C  push_arg4
       982E  push_arg2
       9831  div32u
       9833  mod32u
       9837  div32s
       9839  mod32s
       9865  long_div_prolog
       9878  long_div_epilog
       9888  tst_R16_R19
       988D  tst_R24_R27
       9892  neg_R24_R27
       989B  pop_xgsetF0FC
       98A6  push_xgsetF0FC
       98A8  push_xgset30FC
       98AA  push_xgset00FC
       98AC  push_xgset003C
       98B1  push_xgset300C
       98B6  pop_xgset300C
       98BB  push_xgsetF00C
       98C2  pop_xgsetF00C
       98C9  push_xgset303C
       98D0  pop_xgset303C
       98D7  push_xgsetF03C
       98E0  pop_xgsetF03C
       98E9  neg32
       98F2  asgnblk
       990A  _EEPROMread_extIO
       9911  _EEPROMwrite_extIO
       9920  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   07D8 =   2008. bytes (rel,con,ram)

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
       083E  _destination_address
       083F  _message_type
       0840  _message_type_response
       0841  _length
       0842  _flags
       0843  _frame_count
       0844  _mob_temp
       0845  _allow_tx
       0846  _completed_CAN_tx
       0847  _command_response
       0848  _start_parameter_dump
       0849  _time_elasped
       084D  _timer_constant
       0851  _message_index
       0852  _MOB_test_buffer
       0884  _MOB_test_index
       0885  _MOB_read_buffer
       08B7  _source_test_index
       08B8  _canbus_status
       08B9  _canbus_status_page_hold
       08BA  _reboot_device
       08BB  _pointer_index
       08BC  _interrupt_counter
       08BE  _dashboard_initializing
       08BF  _tx_interrupt_counter
       08C1  _can_data_rx
       08C3  _dashboard_index
       08C4  _MOB_error_counter
       08C6  _dashboard_count
       08C7  _MOB_buffer_free
       08C8  _MOB_error
       08C9  _Dolby_decoder_functioning
       08CA  _Dolby_card_status
       08CB  _dolby_counter
       08CD  _pDolby_decoder_functioning
       08CE  _cat_error_counter
       08CF  _cat552_map_error_flag
       08D0  _cat552_error_flag
       08D1  _Dolby_card_stable
       08D2  _dolby_audio_cat_error
       08D3  _dolby_audio_cat_error_counter
       08D5  _dolby_error_check_complete
       08D6  _dolby_audio_cat_not_error_counter
       08D8  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   08D8   07F9 =   2041. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       08D8  _vertical_sync_counter
       08D8  __bss_start
       08D9  _vertical_sync_received
       08DA  _Emb_Astatus
       08DC  _SD_Astatus_clock_phase
       08DD  _Dolby_Astatus
       08DE  _Audio_sync_flag
       08DF  _aes4_chact
       08E0  _aes3_chact
       08E1  _aes2_chact
       08E2  _aes1_chact
       08E3  _calibration_data
       08E4  _input_selected
       08E5  _audio_status
       08E6  _sd_fifo_full
       08E7  _group1_mux_detect
       08E8  _gpi2_counter
       08E9  _gpi1_counter
       08EA  _gpo2_active
       08EB  _gpo1_active
       08EC  _gpi2_release
       08ED  _gpi2_pressed
       08EE  _gpi1_release
       08EF  _gpi1_pressed
       08F0  _pgpi2_status
       08F1  _pgpi1_status
       08F2  _gpi2_status
       08F3  _gpi1_status
       08F4  _sd_audio_stable
       08F5  _dip_switches
       08F6  _reset_counter
       08F8  _pgpi
       08F9  _ad_result_lower
       08FA  _ad_result_upper
       08FB  _altera_buffer_constant
       08FD  _ALTERA_BUFFER_in
       0AB5  _ALTERA_BUFFER_out
       0C6D  _dvb_asi
       0C6E  _gs1559_locked
       0C6F  _lock59
       0C70  _sdi_format
       0C71  _psmpte
       0C72  _sd_hd
       0C73  _smpte
       0C74  _rc_byp
       0C75  _Adata
       0C76  _Aformat
       0C77  _Astatus
       0C78  _Response57
       0C7C  _Response56
       0C80  _Response55
       0C84  _Response54
       0C88  _Response53
       0C8C  _Response52
       0C90  _Response51
       0C94  _Current_Message_Parameter
       0C98  _MenuSet2
       0C9C  _MenuSet1
       0CA0  _MenuSet
       0CA4  _Menu5OID
       0CA8  _Menu4OID
       0CAC  _Menu3OID
       0CB0  _Menu2OID
       0CB4  _Menu1OID
       0CB8  _Menu0OID
       0CBC  _ParamOIDS
       0CC0  _Current_Message
       0DC4  _pframerate
       0DC5  _pdolbye_config
       0DC6  _plock625
       0DC7  _plock525
       0DC8  _plock60_5994
       0DC9  _plock720
       0DCA  _plock1080
       0DCB  _pframe_rate_60
       0DCC  _pframe_rate_50
       0DCD  _phd
       0DCE  _psd
       0DCF  _pvanc_detected
       0DD0  _ploro_slev
       0DD8  _ploro_clev
       0DE0  _pltrt_slev
       0DE8  _pltrt_clev
       0DF0  _pdmixmod
       0DF8  _pxbsi1e
       0E00  _pdialnorm
       0E08  _plfeon
       0E10  _pdsurmod
       0E18  _pslev
       0E20  _pclev
       0E28  _pacmod
       0E30  _dolby_card_active4_change
       0E31  _dolby_card_active3_change
       0E32  _dolby_card_active2_change
       0E33  _pdolby_card_active
       0E34  _raw_dolby_card_active
       0E35  _dolby_card_active
       0E36  _pcm_delay
       0E37  _dialnorm_change
       0E38  _audio_group_detect
       0E39  _loro_slev
       0E41  _loro_clev
       0E49  _ltrt_slev
       0E51  _ltrt_clev
       0E59  _dmixmod
       0E61  _xbsi1e
       0E69  _dialnorm
       0E71  _lfeon
       0E79  _dsurmod
       0E81  _slev
       0E89  _clev
       0E91  _bsmod
       0E99  _acmod
       0EA1  _program_id
       0EA9  _segment_id
       0EB1  _pdatarate
       0EB9  _datarate
       0EC1  _framerate
       0EC2  _dolbye_config
       0EC3  _aes_volume_lower
       0EC4  _aes_volume_upper
       0EC5  _volume_lower
       0EC6  _volume_upper
       0EC7  _phd_audio_clock
       0EC8  _hd_audio_clock
       0EC9  _aes8_compressed
       0ECA  _aes7_compressed
       0ECB  _aes6_compressed
       0ECC  _aes5_compressed
       0ECD  _aes4_compressed
       0ECE  _aes3_compressed
       0ECF  _aes2_compressed
       0ED0  _aes1_compressed
       0ED1  _aes8_format
       0ED2  _aes7_format
       0ED3  _aes6_format
       0ED4  _aes5_format
       0ED5  _aes4_format
       0ED6  _aes3_format
       0ED7  _aes2_format
       0ED8  _aes1_format
       0ED9  _pline_number_LSB
       0EDA  _pline_number_MSB
       0EDB  _vanc_detected
       0EDC  _lock60_5994
       0EDD  _lock625
       0EDE  _lock525
       0EDF  _lock720
       0EE0  _lock1080
       0EE1  _frame_rate_60
       0EE2  _frame_rate_50
       0EE3  _hd
       0EE4  _sd
       0EE5  _dialnorm_settings
       0EE6  _MOb_buffer
       0FC7  _CANPAGE_temp
       0FC8  _dashboard_counter_buffer
       1090  _canbus_status_buffer
       109F  _message_test_buffer
       10D1  __bss_end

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

