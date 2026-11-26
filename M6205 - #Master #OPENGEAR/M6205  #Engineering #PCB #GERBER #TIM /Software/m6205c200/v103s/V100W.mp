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
                           idata   0432   0860 =   2144. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0432  __idata_start
       0C92  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0C92   155AE =  87470. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0649  __start
       0649  __text_start
       066B  _exit
       066C  _wait
       0674  _port_init
       068E  _watchdog_init
       0693  _initialization
       06AA  _DATA_INITIALIZATION
       06B5  _HEX2STRING
       0719  _INVERT_DATA
       0725  _INVERT_INT_DATA
       0730  _MIRROR
       075C  _REFRESH_LEDS
       0A61  _AUDIO_SYNC_CHECK
       0A97  _SD_CLOCK_PHASE_CHECK
       0B21  _PROCESS_AUDIO_INFORMATION
       0B38  _ALTERA_SORT
       1702  _main
       1934  _READ_GPI
       1993  _DEBOUNCE_GPI1
       19B2  _DEBOUNCE_GPI2
       19D1  _READ_DIP_SWITCHES
       19D5  _PROCESS_DIP_SWITCHES
       1A19  _SD_RESET
       1A53  _VOLUME_Table
       1A78  _ALTERA_ALIGNMENT_CHECK
       1ABB  _adc_init
       1AC6  _AD_CONVERTER_RESULT
       1AF9  _AD_CONVERTER_SETUP
       1B26  _ADDRESS_TABLE
       1C0A  _ALTERA_RESET
       1C14  _write_data
       1C25  _read_data
       1C35  _read_data1
       1C45  _read_data2
       1C55  _ALTERA_read_write
       1C7A  _ALTERA_read_write_data
       1C95  _EEPROM_initialization
       1C99  _SAVE_DATA
       1CAA  _READ_BOARD_ISSUE
       1CBD  _init_SHARC
       1CBF  _SHARC_RESET
       1CCA  _READ_GS1559_STATUS
       1CD6  _PROCESS_SDI_LOCK_STATUS
       1CF3  _PROCESS_HD_SD_CONTROL
       1CFB  _init_CS8416
       1D13  _CS8416_write_ALL
       1D24  _CS8416_write1
       1D33  _CS8416_write2
       1D42  _CS8416_write_data
       1D53  _CS8416_read1
       1D67  _CS8416_read2
       1D7B  _CS8416_read_data
       1D8B  _CS8416_READ_LOCK_ALL
       1DA2  _RESET_CS8416
       1E02  _PARAMETER_UPDATE
       21CB  _DATA_SETUP
       22CE  _CAN_TX_TIMER
       2B66  _DASHBOARD_RESPONSE_SETUP
       5CCC  _MESSAGE_CREATOR_WEBSITE_RESPONSE
       5D13  _MESSAGE_CREATOR_WEBSITE
       5D78  _MESSAGE_CREATOR_SUPPLIER_RESPONSE
       5DBF  _MESSAGE_CREATOR_SUPPLIER
       5E24  _MESSAGE_CREATOR_PRODUCT_RESPONSE
       5E6B  _MESSAGE_CREATOR_PRODUCT
       5ED0  _MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE
       5F23  _MESSAGE_CREATOR_SOFTWARE_REVISION
       5F88  _MESSAGE_CREATOR_NAME_RESPONSE
       5FCF  _MESSAGE_CREATOR_NAME
       6034  _MESSAGE_CREATOR_PARAMETER_24
       61E6  _MESSAGE_CREATOR_PARAMETER_22
       634B  _MESSAGE_CREATOR_PARAMETER_23
       64B2  _MESSAGE_CREATOR_PARAMETER_2D
       6517  _MESSAGE_CREATOR_PARAMETER_2D_RESPONSE
       6635  _MESSAGE_CREATOR_PARAMETER_2E
       66F0  _MESSAGE_CREATOR_PARAMETER_2F
       6755  _MESSAGE_CREATOR_PARAMETER_2F_RESPONSE
       68DC  _MESSAGE_CREATOR_PARAMETER_210
       6A4B  _MESSAGE_CREATOR_PARAMETER_214
       6B88  _MESSAGE_CREATOR_PARAMETER_215
       6C43  _MESSAGE_CREATOR_PARAMETER_51
       6CA9  _MESSAGE_CREATOR_PARAMETER_52
       6D0F  _MESSAGE_CREATOR_PARAMETER_52_RESPONSE
       6D56  _MESSAGE_CREATOR_PARAMETER_615_715_RESPONSE
       6D9D  _MESSAGE_CREATOR_PARAMETER_53
       6E03  _MESSAGE_CREATOR_PARAMETER_53_RESPONSE
       6E4A  _MESSAGE_CREATOR_PARAMETER_54
       6EB0  _MESSAGE_CREATOR_PARAMETER_55
       6F15  _MESSAGE_CREATOR_PARAMETER_56
       6F7B  _MESSAGE_CREATOR_PARAMETER_57
       6FE0  _MESSAGE_CREATOR_PARAMETER_HEADER
       7115  _MESSAGE_CREATOR_PARAMETER_HEADER_RESPONSE
       71A8  _MESSAGE_CREATOR_PARAMETER_ACMOD
       72E0  _MESSAGE_CREATOR_PARAMETER_ACMOD_RESPONSE
       7383  _MESSAGE_CREATOR_PARAMETER_AC3LFEON
       74A3  _MESSAGE_CREATOR_PARAMETER_AC3LFEON_RESPONSE
       7546  _MESSAGE_CREATOR_PARAMETER_DATARATE
       76B2  _MESSAGE_CREATOR_PARAMETER_DATARATE_RESPONSE
       7755  _MESSAGE_CREATOR_PARAMETER_AC3CLEV
       787D  _MESSAGE_CREATOR_PARAMETER_AC3CLEV_RESPONSE
       7920  _MESSAGE_CREATOR_PARAMETER_AC3SLEV
       7A48  _MESSAGE_CREATOR_PARAMETER_AC3SLEV_RESPONSE
       7AEB  _MESSAGE_CREATOR_PARAMETER_AC3DIALNORM
       7CB9  _MESSAGE_CREATOR_PARAMETER_AC3DIALNORM_RESPONSE
       7D5C  _MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM
       7E7C  _MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM_RESPONSE
       7F1F  _MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX
       8047  _MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX_RESPONSE
       80EA  _MESSAGE_CREATOR_PARAMETER_615_715
       815C  _MESSAGE_CREATOR_PARAMETER_LTRT_CLEV
       8294  _MESSAGE_CREATOR_PARAMETER_LTRT_CLEV_RESPONSE
       8337  _MESSAGE_CREATOR_PARAMETER_LTRT_SLEV
       846F  _MESSAGE_CREATOR_PARAMETER_LTRT_SLEV_RESPONSE
       8512  _MESSAGE_CREATOR_PARAMETER_LORO_CLEV
       864A  _MESSAGE_CREATOR_PARAMETER_LORO_CLEV_RESPONSE
       86ED  _MESSAGE_CREATOR_PARAMETER_LORO_SLEV
       8825  _MESSAGE_CREATOR_PARAMETER_LORO_SLEV_RESPONSE
       88C8  _MESSAGE_CREATOR_MENU_NAME1
       890E  _MESSAGE_CREATOR_MENU_NAME2
       8954  _MESSAGE_CREATOR_MENU_NAME3
       899B  _MESSAGE_CREATOR_MENU_NAME4
       89E2  _MESSAGE_CREATOR_MENU_NAME5
       8A29  _MESSAGE_CREATOR_MENU_SET1
       8A6E  _MESSAGE_CREATOR_MENU_SET2
       8AB4  _MESSAGE_CREATOR_PARAMETER_41
       8B21  _MESSAGE_CREATOR_PARAMETER_42
       8B8E  _MESSAGE_CREATOR_PARAMETER_43
       8BFB  _MESSAGE_CREATOR_PARAMETER_71
       8CBC  _MESSAGE_CREATOR_PARAMETER_72
       8DD5  _MESSAGE_CREATOR_PARAMETER_72_RESPONSE
       8E55  _MESSAGE_CREATOR_PARAMETER_73
       8F7F  _MESSAGE_CREATOR_PARAMETER_74
       90B0  _MESSAGE_CREATOR_PARAMETER_75
       9119  _MESSAGE_CREATOR_PARAMETER_75_RESPONSE
       9171  _MESSAGE_CREATOR_PARAMETER_76
       91DA  _MESSAGE_CREATOR_PARAMETER_76_RESPONSE
       9232  _MESSAGE_CREATOR_PARAMETER_77
       929B  _MESSAGE_CREATOR_PARAMETER_77_RESPONSE
       92F2  _MESSAGE_CREATOR_PARAMETER_7F
       9405  _MESSAGE_CREATOR_PARAMETER_78
       946E  _MESSAGE_CREATOR_PARAMETER_78_RESPONSE
       94C4  _MESSAGE_CREATOR_PARAMETER_7C
       952A  _MESSAGE_CREATOR_PARAMETER_7C_RESPONSE
       9571  _MESSAGE_CREATOR_PARAMETER_7A
       95D7  _MESSAGE_CREATOR_PARAMETER_7A_RESPONSE
       961E  _MESSAGE_CREATOR_PARAMETER_7B
       9684  _MESSAGE_CREATOR_PARAMETER_7B_RESPONSE
       96CB  _MESSAGE_CREATOR_PARAMETER_7D
       9813  _MESSAGE_CREATOR_PARAMETER_31
       9928  _SAVE_INFORMATION_EEPROM
       992E  _RESTORE_INFORMATION_EEPROM
       9937  _timer0_init
       9945  _timer0_ovf_isr
       99DF  _timer1_init
       9A00  _STARTUP_TIME
       9AAE  _HEARTBEAT_TIME
       9ABC  _DASHBOARD_TIME
       9ACA  _REFRESH_TIME
       9B7A  _timer1_ovf_isr
       9C67  _can_rx_isr
       9F09  _CANRX
       A01B  _getMessageCrc
       A048  _getMessageCrc1
       A075  _CANreset
       A2BD  _CAN_setup
       A2C3  _CANinit
       A2E1  _MultiFrameMessageTransmission
       A52E  _MultiFrameMessageTransmission1
       A717  _CANTX
       A80A  _CANTX_BUFFER_CHECK
       A864  _MOB_ERROR_CHECKER
       A88B  _STANDBY_MODE
       A891  _ENABLE_MODE
       A8B0  _CAN_FUNCTIONS
       A8C9  _init_CAT552
       A8CB  _CAT552_RESET
       A8D6  _RESET_DOLBY
       A919  _DOLBY_DECODER_STATUS
       A926  _DOLBY_CAT552_AUDIO_ERROR_CHECK
       A97E  _MESSAGE_CREATOR_SNMP_BASE_RESPONSE
       A9BF  _MESSAGE_CREATOR_PARAMETER_14_SNMP_RESPONSE
       AA06  _MESSAGE_CREATOR_PARAMETER_24_SNMP_RESPONSE
       AA4D  _MESSAGE_CREATOR_PARAMETER_2D_SNMP_RESPONSE
       AA94  _MESSAGE_CREATOR_PARAMETER_2F_SNMP_RESPONSE
       AADB  _MESSAGE_CREATOR_PARAMETER_210_SNMP_RESPONSE
       AB22  _MESSAGE_CREATOR_PARAMETER_214_SNMP_RESPONSE
       AB69  _MESSAGE_CREATOR_PARAMETER_21F_SNMP_RESPONSE
       ABB0  _MESSAGE_CREATOR_PARAMETER_24_SNMP_TRAP_RESPONSE
       ABF7  _MESSAGE_CREATOR_PARAMETER_71_SNMP_RESPONSE
       AC3E  _MESSAGE_CREATOR_PARAMETER_72_SNMP_RESPONSE
       AC85  _MESSAGE_CREATOR_PARAMETER_7F_SNMP_RESPONSE
       ACCC  _MESSAGE_CREATOR_PARAMETER_62_SNMP_RESPONSE
       AD13  _MESSAGE_CREATOR_PARAMETER_63_SNMP_RESPONSE
       AD5A  _MESSAGE_CREATOR_PARAMETER_64_SNMP_RESPONSE
       ADA1  _MESSAGE_CREATOR_PARAMETER_65_SNMP_RESPONSE
       ADE8  _MESSAGE_CREATOR_PARAMETER_66_SNMP_RESPONSE
       AE2F  _MESSAGE_CREATOR_PARAMETER_67_SNMP_RESPONSE
       AE76  _MESSAGE_CREATOR_PARAMETER_612_SNMP_RESPONSE
       AEBD  _MESSAGE_CREATOR_PARAMETER_618_SNMP_RESPONSE
       AF04  _MESSAGE_CREATOR_PARAMETER_619_SNMP_RESPONSE
       AF4B  _MESSAGE_CREATOR_PARAMETER_61A_SNMP_RESPONSE
       AF92  _MESSAGE_CREATOR_PARAMETER_61B_SNMP_RESPONSE
       AFD9  _MESSAGE_CREATOR_SNMP_OID_RESPONSE
       B020  _strlen
       B02C  push_arg4
       B02E  push_arg2
       B031  div32u
       B033  mod32u
       B037  div32s
       B039  mod32s
       B065  long_div_prolog
       B078  long_div_epilog
       B088  tst_R16_R19
       B08D  tst_R24_R27
       B092  neg_R24_R27
       B09B  pop_xgsetF0FC
       B0A6  push_xgsetF0FC
       B0A8  push_xgset30FC
       B0AA  push_xgset00FC
       B0AC  push_xgset003C
       B0B1  push_xgset300C
       B0B6  pop_xgset300C
       B0BB  push_xgsetF00C
       B0C2  pop_xgsetF00C
       B0C9  push_xgset303C
       B0D0  pop_xgset303C
       B0D7  push_xgsetF03C
       B0E0  pop_xgsetF03C
       B0E9  neg32
       B0F2  asgnblk
       B10A  _EEPROMread_extIO
       B111  _EEPROMwrite_extIO
       B120  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0860 =   2144. bytes (rel,con,ram)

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
       0960  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0960   079F =   1951. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0960  __bss_start
       0960  _vertical_sync_counter
       0961  _vertical_sync_received
       0962  _Emb_Astatus
       0964  _SD_Astatus_clock_phase
       0965  _Dolby_Astatus
       0966  _Audio_sync_flag
       0967  _aes4_chact
       0968  _aes3_chact
       0969  _aes2_chact
       096A  _aes1_chact
       096B  _calibration_data
       096C  _input_selected
       096D  _audio_status
       096E  _sd_fifo_full
       096F  _group1_mux_detect
       0970  _gpi2_counter
       0972  _gpi1_counter
       0974  _gpi2_release
       0975  _gpi2_pressed
       0976  _gpi1_release
       0977  _gpi1_pressed
       0978  _pgpi2_status
       0979  _pgpi1_status
       097A  _gpi2_status
       097B  _gpi1_status
       097C  _pgpo2_active
       097D  _pgpo1_active
       097E  _gpo2_active
       097F  _gpo1_active
       0980  _sd_audio_stable
       0981  _dip_switches
       0982  _reset_counter
       0984  _pgpi
       0985  _ad_result_lower
       0986  _ad_result_upper
       0987  _altera_buffer_constant
       0989  _ALTERA_BUFFER_in
       0B41  _ALTERA_BUFFER_out
       0CF9  _dvb_asi
       0CFA  _gs1559_locked
       0CFB  _lock59
       0CFC  _sdi_format
       0CFD  _psmpte
       0CFE  _sd_hd
       0CFF  _smpte
       0D00  _rc_byp
       0D01  _Adata
       0D02  _Aformat
       0D03  _Astatus
       0D04  _Response57
       0D08  _Response56
       0D0C  _Response55
       0D10  _Response54
       0D14  _Response53
       0D18  _Response52
       0D1C  _Response51
       0D20  _Current_Message_Parameter
       0D24  _MenuSet2
       0D28  _MenuSet1
       0D2C  _MenuSet
       0D30  _Menu6OID
       0D34  _Menu5OID
       0D38  _Menu4OID
       0D3C  _Menu3OID
       0D40  _Menu2OID
       0D44  _Menu1OID
       0D48  _Menu0OID
       0D4C  _ParamOIDS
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
       0DC0  _pvolume_lower
       0DC1  _pvolume_upper
       0DC2  _Current_Message
       0EC6  _raw_dolby_card_active
       0EC7  _dolby_card_active
       0EC8  _pcm_delay
       0EC9  _dialnorm_change
       0ECA  _audio_group_detect
       0ECB  _loro_slev
       0ED3  _loro_clev
       0EDB  _ltrt_slev
       0EE3  _ltrt_clev
       0EEB  _dmixmod
       0EF3  _xbsi1e
       0EFB  _dialnorm
       0F03  _lfeon
       0F0B  _dsurmod
       0F13  _slev
       0F1B  _clev
       0F23  _bsmod
       0F2B  _acmod
       0F33  _program_id
       0F3B  _segment_id
       0F43  _pdatarate
       0F4B  _datarate
       0F53  _framerate
       0F54  _dolbye_config
       0F55  _aes_volume_lower
       0F56  _aes_volume_upper
       0F57  _volume_lower
       0F58  _volume_upper
       0F59  _phd_audio_clock
       0F5A  _hd_audio_clock
       0F5B  _aes8_compressed
       0F5C  _aes7_compressed
       0F5D  _aes6_compressed
       0F5E  _aes5_compressed
       0F5F  _aes4_compressed
       0F60  _aes3_compressed
       0F61  _aes2_compressed
       0F62  _aes1_compressed
       0F63  _aes8_format
       0F64  _aes7_format
       0F65  _aes6_format
       0F66  _aes5_format
       0F67  _aes4_format
       0F68  _aes3_format
       0F69  _aes2_format
       0F6A  _aes1_format
       0F6B  _pline_number_LSB
       0F6C  _pline_number_MSB
       0F6D  _vanc_detected
       0F6E  _lock60_5994
       0F6F  _lock625
       0F70  _lock525
       0F71  _lock720
       0F72  _lock1080
       0F73  _frame_rate_60
       0F74  _frame_rate_50
       0F75  _hd
       0F76  _sd
       0F77  _dialnorm_settings
       0F78  _MOb_buffer
       1059  _CANPAGE_temp
       105A  _dashboard_counter_buffer
       10BE  _canbus_status_buffer
       10CD  _message_test_buffer
       10FF  __bss_end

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
SNMP.o	[ SNMP.c ]
<library>	[ strlen.s, asave.s, div32.s, gpop5.s, gpush.s, gpushx.s, gpushz.s, gpusha.s, gpushb.s, lneg.s, struct.s ]
[ eepromrm169.s, eepromwm169.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x3c

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

