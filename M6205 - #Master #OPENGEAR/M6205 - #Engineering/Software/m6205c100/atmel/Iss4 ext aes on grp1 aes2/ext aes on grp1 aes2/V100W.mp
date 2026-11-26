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
       0174  _Menu5OID_Message
       017E  _Menu1OID_Message
       0192  _ParamOIDS_Message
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
                           idata   0432   077C =   1916. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0432  __idata_start
       0BAE  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0BAE   135BC =  79292. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       05D7  __start
       05D7  __text_start
       05F9  _exit
       05FA  _wait
       0602  _port_init
       067D  _watchdog_init
       0682  _initialization
       0699  _DATA_INITIALIZATION
       069F  _HEX2STRING
       0703  _INVERT_DATA
       070F  _INVERT_INT_DATA
       071A  _MIRROR
       0746  _REFRESH_LEDS
       0A34  _AUDIO_SYNC_CHECK
       0A6A  _SD_CLOCK_PHASE_CHECK
       0AF4  _PROCESS_AUDIO_INFORMATION
       0B0B  _ALTERA_SORT
       16CD  _main
       188B  _READ_GPI
       18EA  _DEBOUNCE_GPI1
       1909  _DEBOUNCE_GPI2
       1928  _READ_DIP_SWITCHES
       192C  _PROCESS_DIP_SWITCHES
       1970  _SD_RESET
       19AA  _VOLUME_Table
       19CF  _ALTERA_ALIGNMENT_CHECK
       1A12  _adc_init
       1A1D  _AD_CONVERTER_RESULT
       1A50  _AD_CONVERTER_SETUP
       1A7D  _ADDRESS_TABLE
       1B61  _ALTERA_RESET
       1B6B  _write_data
       1B7C  _read_data
       1B8C  _read_data1
       1B9C  _read_data2
       1BAC  _ALTERA_read_write
       1BD1  _ALTERA_read_write_data
       1BEC  _EEPROM_initialization
       1BF0  _SAVE_DATA
       1C02  _READ_BOARD_ISSUE
       1C17  _init_SHARC
       1C19  _SHARC_RESET
       1C24  _READ_GS1559_STATUS
       1C30  _PROCESS_SDI_LOCK_STATUS
       1C4D  _PROCESS_HD_SD_CONTROL
       1C55  _init_CS8416
       1C83  _CS8416_write_ALL
       1C94  _CS8416_write1
       1CA3  _CS8416_write2
       1CB2  _CS8416_write_data
       1CC3  _CS8416_read1
       1CD7  _CS8416_read2
       1CEB  _CS8416_read_data
       1CFB  _CS8416_READ_LOCK_ALL
       1D12  _RESET_CS8416
       1D72  _PARAMETER_UPDATE
       210B  _DATA_SETUP
       2226  _CAN_TX_TIMER
       2A5D  _DASHBOARD_RESPONSE_SETUP
       53EE  _MESSAGE_CREATOR_WEBSITE_RESPONSE
       5435  _MESSAGE_CREATOR_WEBSITE
       549A  _MESSAGE_CREATOR_SUPPLIER_RESPONSE
       54E1  _MESSAGE_CREATOR_SUPPLIER
       5546  _MESSAGE_CREATOR_PRODUCT_RESPONSE
       558D  _MESSAGE_CREATOR_PRODUCT
       55F2  _MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE
       5645  _MESSAGE_CREATOR_SOFTWARE_REVISION
       56AA  _MESSAGE_CREATOR_NAME_RESPONSE
       56F1  _MESSAGE_CREATOR_NAME
       5756  _MESSAGE_CREATOR_PARAMETER_24
       5908  _MESSAGE_CREATOR_PARAMETER_22
       5A6D  _MESSAGE_CREATOR_PARAMETER_23
       5BD4  _MESSAGE_CREATOR_PARAMETER_2D
       5C39  _MESSAGE_CREATOR_PARAMETER_2D_RESPONSE
       5D57  _MESSAGE_CREATOR_PARAMETER_2E
       5E12  _MESSAGE_CREATOR_PARAMETER_2F
       5E77  _MESSAGE_CREATOR_PARAMETER_2F_RESPONSE
       5FFE  _MESSAGE_CREATOR_PARAMETER_210
       616D  _MESSAGE_CREATOR_PARAMETER_214
       62AA  _MESSAGE_CREATOR_PARAMETER_215
       6365  _MESSAGE_CREATOR_PARAMETER_51
       63CB  _MESSAGE_CREATOR_PARAMETER_52
       6431  _MESSAGE_CREATOR_PARAMETER_52_RESPONSE
       6478  _MESSAGE_CREATOR_PARAMETER_615_715_RESPONSE
       64BF  _MESSAGE_CREATOR_PARAMETER_53
       6525  _MESSAGE_CREATOR_PARAMETER_54
       658B  _MESSAGE_CREATOR_PARAMETER_55
       65F0  _MESSAGE_CREATOR_PARAMETER_56
       6656  _MESSAGE_CREATOR_PARAMETER_57
       66BB  _MESSAGE_CREATOR_PARAMETER_HEADER
       67F0  _MESSAGE_CREATOR_PARAMETER_HEADER_RESPONSE
       6883  _MESSAGE_CREATOR_PARAMETER_ACMOD
       69BB  _MESSAGE_CREATOR_PARAMETER_ACMOD_RESPONSE
       6A5E  _MESSAGE_CREATOR_PARAMETER_AC3LFEON
       6B7E  _MESSAGE_CREATOR_PARAMETER_AC3LFEON_RESPONSE
       6C21  _MESSAGE_CREATOR_PARAMETER_DATARATE
       6D8D  _MESSAGE_CREATOR_PARAMETER_DATARATE_RESPONSE
       6E30  _MESSAGE_CREATOR_PARAMETER_AC3CLEV
       6F58  _MESSAGE_CREATOR_PARAMETER_AC3CLEV_RESPONSE
       6FFB  _MESSAGE_CREATOR_PARAMETER_AC3SLEV
       7123  _MESSAGE_CREATOR_PARAMETER_AC3SLEV_RESPONSE
       71C6  _MESSAGE_CREATOR_PARAMETER_AC3DIALNORM
       7394  _MESSAGE_CREATOR_PARAMETER_AC3DIALNORM_RESPONSE
       7437  _MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM
       7557  _MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM_RESPONSE
       75FA  _MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX
       7722  _MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX_RESPONSE
       77C5  _MESSAGE_CREATOR_PARAMETER_615_715
       7837  _MESSAGE_CREATOR_PARAMETER_LTRT_CLEV
       796F  _MESSAGE_CREATOR_PARAMETER_LTRT_CLEV_RESPONSE
       7A12  _MESSAGE_CREATOR_PARAMETER_LTRT_SLEV
       7B4A  _MESSAGE_CREATOR_PARAMETER_LTRT_SLEV_RESPONSE
       7BED  _MESSAGE_CREATOR_PARAMETER_LORO_CLEV
       7D25  _MESSAGE_CREATOR_PARAMETER_LORO_CLEV_RESPONSE
       7DC8  _MESSAGE_CREATOR_PARAMETER_LORO_SLEV
       7F00  _MESSAGE_CREATOR_PARAMETER_LORO_SLEV_RESPONSE
       7FA3  _MESSAGE_CREATOR_MENU_NAME1
       7FE9  _MESSAGE_CREATOR_MENU_NAME2
       802F  _MESSAGE_CREATOR_MENU_NAME3
       8076  _MESSAGE_CREATOR_MENU_NAME4
       80BD  _MESSAGE_CREATOR_MENU_SET1
       8102  _MESSAGE_CREATOR_MENU_SET2
       8148  _MESSAGE_CREATOR_PARAMETER_41
       81B5  _MESSAGE_CREATOR_PARAMETER_42
       8222  _MESSAGE_CREATOR_PARAMETER_43
       828F  _MESSAGE_CREATOR_PARAMETER_71
       8350  _MESSAGE_CREATOR_PARAMETER_72
       8411  _MESSAGE_CREATOR_PARAMETER_73
       8542  _MESSAGE_CREATOR_PARAMETER_74
       8673  _MESSAGE_CREATOR_PARAMETER_75
       86DC  _MESSAGE_CREATOR_PARAMETER_75_RESPONSE
       8734  _MESSAGE_CREATOR_PARAMETER_76
       879D  _MESSAGE_CREATOR_PARAMETER_76_RESPONSE
       87F5  _MESSAGE_CREATOR_PARAMETER_77
       885E  _MESSAGE_CREATOR_PARAMETER_77_RESPONSE
       88B5  _MESSAGE_CREATOR_PARAMETER_7F
       89C8  _MESSAGE_CREATOR_PARAMETER_710
       8ADB  _MESSAGE_CREATOR_PARAMETER_78
       8B44  _MESSAGE_CREATOR_PARAMETER_78_RESPONSE
       8B9A  _MESSAGE_CREATOR_PARAMETER_7C
       8C00  _MESSAGE_CREATOR_PARAMETER_7C_RESPONSE
       8C47  _MESSAGE_CREATOR_PARAMETER_7A
       8CAD  _MESSAGE_CREATOR_PARAMETER_7A_RESPONSE
       8CF4  _MESSAGE_CREATOR_PARAMETER_7B
       8D5A  _MESSAGE_CREATOR_PARAMETER_7B_RESPONSE
       8DA1  _MESSAGE_CREATOR_PARAMETER_31
       8EB6  _SAVE_INFORMATION_EEPROM
       8EBC  _RESTORE_INFORMATION_EEPROM
       8EC7  _timer0_init
       8ED5  _timer0_ovf_isr
       8F6F  _timer1_init
       8F90  _STARTUP_TIME
       903E  _HEARTBEAT_TIME
       904C  _DASHBOARD_TIME
       905A  _REFRESH_TIME
       910A  _timer1_ovf_isr
       91F7  _can_rx_isr
       9495  _CANRX
       95A7  _getMessageCrc
       95D4  _getMessageCrc1
       9601  _CANreset
       9849  _CAN_setup
       984F  _CANinit
       986D  _MultiFrameMessageTransmission
       9ABA  _MultiFrameMessageTransmission1
       9CA3  _CANTX
       9D96  _CANTX_BUFFER_CHECK
       9DF0  _MOB_ERROR_CHECKER
       9E17  _STANDBY_MODE
       9E1D  _ENABLE_MODE
       9E3C  _CAN_FUNCTIONS
       9E55  _init_CAT552
       9E57  _CAT552_RESET
       9E62  _RESET_DOLBY
       9EA5  _DOLBY_DECODER_STATUS
       9EB2  _DOLBY_CAT552_AUDIO_ERROR_CHECK
       9F0A  _atmelReadPin
       9F4E  _atmelWrite
       9F6C  _atmelIOPortInit
       9FB5  _strlen
       9FC1  push_arg4
       9FC3  push_arg2
       9FC6  div32u
       9FC8  mod32u
       9FCC  div32s
       9FCE  mod32s
       9FFA  long_div_prolog
       A00D  long_div_epilog
       A01D  tst_R16_R19
       A022  tst_R24_R27
       A027  neg_R24_R27
       A030  pop_xgsetF0FC
       A03B  push_xgsetF0FC
       A03D  push_xgset30FC
       A03F  push_xgset00FC
       A041  push_xgset003C
       A046  push_xgset300C
       A04B  pop_xgset300C
       A050  push_xgsetF00C
       A057  pop_xgsetF00C
       A05E  push_xgset303C
       A065  pop_xgset303C
       A06C  push_xgsetF03C
       A075  pop_xgsetF03C
       A07E  neg32
       A087  asgnblk
       A09F  _EEPROMread
       A0A6  _EEPROMwrite
       A0B5  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   077C =   1916. bytes (rel,con,ram)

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
       0118  _boundary_error_counter
       0119  _reset_enable
       011A  _error_checker
       011C  _error_counter_constant
       011E  _error0
       011F  _sd_reset_only
       0120  _dip_switch_enabled
       0121  _sd_audio_stable_counter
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
       013A  _line_number_MSB
       013B  _line_number_LSB
       013C  _max_programs
       013D  _parameter_change
       013E  _parameter_tx_complete
       013F  _parameter_refresh
       0140  _aes1_lock
       0141  _aes2_lock
       0142  _aes3_lock
       0143  _aes4_lock
       0144  _aes5_lock
       0145  _aes6_lock
       0146  _aes7_lock
       0147  _aes8_lock
       0148  _aes_lock1
       0149  _aes_lock2
       014A  _paes1_lock
       014B  _paes2_lock
       014C  _paes3_lock
       014D  _paes4_lock
       014E  _paes5_lock
       014F  _paes6_lock
       0150  _paes7_lock
       0151  _paes8_lock
       0152  _paes_lock1
       0153  _paes_lock2
       0154  _psdi_format
       0155  _frame_tx
       07E2  _destination_address
       07E3  _message_type
       07E4  _message_type_response
       07E5  _length
       07E6  _flags
       07E7  _frame_count
       07E8  _mob_temp
       07E9  _allow_tx
       07EA  _completed_CAN_tx
       07EB  _command_response
       07EC  _start_parameter_dump
       07ED  _time_elasped
       07F1  _timer_constant
       07F5  _message_index
       07F6  _MOB_test_buffer
       0828  _MOB_test_index
       0829  _MOB_read_buffer
       085B  _source_test_index
       085C  _canbus_status
       085D  _canbus_status_page_hold
       085E  _reboot_device
       085F  _pointer_index
       0860  _interrupt_counter
       0862  _dashboard_initializing
       0863  _tx_interrupt_counter
       0865  _can_data_rx
       0867  _dashboard_index
       0868  _MOB_error_counter
       086A  _dashboard_count
       086B  _MOB_buffer_free
       086C  _MOB_error
       086D  _Dolby_decoder_functioning
       086E  _Dolby_card_status
       086F  _dolby_counter
       0871  _pDolby_decoder_functioning
       0872  _cat_error_counter
       0873  _cat552_map_error_flag
       0874  _cat552_error_flag
       0875  _Dolby_card_stable
       0876  _dolby_audio_cat_error
       0877  _dolby_audio_cat_error_counter
       0879  _dolby_error_check_complete
       087A  _dolby_audio_cat_not_error_counter
       087C  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   087C   07FD =   2045. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       087C  _vertical_sync_counter
       087C  __bss_start
       087D  _vertical_sync_received
       087E  _Emb_Astatus
       0880  _SD_Astatus_clock_phase
       0881  _Dolby_Astatus
       0882  _Audio_sync_flag
       0883  _aes4_chact
       0884  _aes3_chact
       0885  _aes2_chact
       0886  _aes1_chact
       0887  _calibration_data
       0888  _input_selected
       0889  _audio_status
       088A  _sd_fifo_full
       088B  _group1_mux_detect
       088C  _gpi2_counter
       088E  _gpi1_counter
       0890  _gpi2_release
       0891  _gpi2_pressed
       0892  _gpi1_release
       0893  _gpi1_pressed
       0894  _pgpi2_status
       0895  _pgpi1_status
       0896  _gpi2_status
       0897  _gpi1_status
       0898  _pgpo2_active
       0899  _pgpo1_active
       089A  _gpo2_active
       089B  _gpo1_active
       089C  _sd_audio_stable
       089D  _dip_switches
       089E  _reset_counter
       08A0  _pgpi
       08A1  _ad_result_lower
       08A2  _ad_result_upper
       08A3  _altera_buffer_constant
       08A5  _ALTERA_BUFFER_in
       0A5D  _ALTERA_BUFFER_out
       0C15  _dvb_asi
       0C16  _gs1559_locked
       0C17  _lock59
       0C18  _sdi_format
       0C19  _psmpte
       0C1A  _sd_hd
       0C1B  _smpte
       0C1C  _rc_byp
       0C1D  _Adata
       0C1E  _Aformat
       0C1F  _Astatus
       0C20  _Response57
       0C24  _Response56
       0C28  _Response55
       0C2C  _Response54
       0C30  _Response53
       0C34  _Response52
       0C38  _Response51
       0C3C  _Current_Message_Parameter
       0C40  _MenuSet2
       0C44  _MenuSet1
       0C48  _MenuSet
       0C4C  _Menu5OID
       0C50  _Menu4OID
       0C54  _Menu3OID
       0C58  _Menu2OID
       0C5C  _Menu1OID
       0C60  _Menu0OID
       0C64  _ParamOIDS
       0C68  _Current_Message
       0D6C  _pframerate
       0D6D  _pdolbye_config
       0D6E  _plock625
       0D6F  _plock525
       0D70  _plock60_5994
       0D71  _plock720
       0D72  _plock1080
       0D73  _pframe_rate_60
       0D74  _pframe_rate_50
       0D75  _phd
       0D76  _psd
       0D77  _pvanc_detected
       0D78  _ploro_slev
       0D80  _ploro_clev
       0D88  _pltrt_slev
       0D90  _pltrt_clev
       0D98  _pdmixmod
       0DA0  _pxbsi1e
       0DA8  _pdialnorm
       0DB0  _plfeon
       0DB8  _pdsurmod
       0DC0  _pslev
       0DC8  _pclev
       0DD0  _pacmod
       0DD8  _dolby_card_active4_change
       0DD9  _dolby_card_active3_change
       0DDA  _dolby_card_active2_change
       0DDB  _pdolby_card_active
       0DDC  _raw_dolby_card_active
       0DDD  _dolby_card_active
       0DDE  _pcm_delay
       0DDF  _dialnorm_change
       0DE0  _audio_group_detect
       0DE1  _loro_slev
       0DE9  _loro_clev
       0DF1  _ltrt_slev
       0DF9  _ltrt_clev
       0E01  _dmixmod
       0E09  _xbsi1e
       0E11  _dialnorm
       0E19  _lfeon
       0E21  _dsurmod
       0E29  _slev
       0E31  _clev
       0E39  _bsmod
       0E41  _acmod
       0E49  _program_id
       0E51  _segment_id
       0E59  _pdatarate
       0E61  _datarate
       0E69  _framerate
       0E6A  _dolbye_config
       0E6B  _aes_volume_lower
       0E6C  _aes_volume_upper
       0E6D  _volume_lower
       0E6E  _volume_upper
       0E6F  _phd_audio_clock
       0E70  _hd_audio_clock
       0E71  _aes8_compressed
       0E72  _aes7_compressed
       0E73  _aes6_compressed
       0E74  _aes5_compressed
       0E75  _aes4_compressed
       0E76  _aes3_compressed
       0E77  _aes2_compressed
       0E78  _aes1_compressed
       0E79  _aes8_format
       0E7A  _aes7_format
       0E7B  _aes6_format
       0E7C  _aes5_format
       0E7D  _aes4_format
       0E7E  _aes3_format
       0E7F  _aes2_format
       0E80  _aes1_format
       0E81  _pline_number_LSB
       0E82  _pline_number_MSB
       0E83  _vanc_detected
       0E84  _lock60_5994
       0E85  _lock625
       0E86  _lock525
       0E87  _lock720
       0E88  _lock1080
       0E89  _frame_rate_60
       0E8A  _frame_rate_50
       0E8B  _hd
       0E8C  _sd
       0E8D  _dialnorm_settings
       0E8E  _MOb_buffer
       0F6F  _CANPAGE_temp
       0F70  _dashboard_counter_buffer
       1038  _canbus_status_buffer
       1047  _message_test_buffer
       1079  __bss_end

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
AT90CAN128Driver.o	[ AT90CAN128Driver.c ]
<library>	[ strlen.s, asave.s, div32.s, gpop5.s, gpush.s, gpushx.s, gpushz.s, gpusha.s, gpushb.s, lneg.s, struct.s ]
[ eepromr.s, eepromw.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x3c

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

