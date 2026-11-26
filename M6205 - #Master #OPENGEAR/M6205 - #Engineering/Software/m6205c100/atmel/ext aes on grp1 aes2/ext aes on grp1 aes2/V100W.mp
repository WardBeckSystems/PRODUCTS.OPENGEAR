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
                            text   0BAE   133B0 =  78768. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       05D7  __text_start
       05D7  __start
       05F9  _exit
       05FA  _wait
       0602  _port_init
       061C  _watchdog_init
       0621  _initialization
       0638  _DATA_INITIALIZATION
       0643  _HEX2STRING
       06A7  _INVERT_DATA
       06B3  _INVERT_INT_DATA
       06BE  _MIRROR
       06EA  _REFRESH_LEDS
       09EF  _AUDIO_SYNC_CHECK
       0A25  _SD_CLOCK_PHASE_CHECK
       0AAF  _PROCESS_AUDIO_INFORMATION
       0AC6  _ALTERA_SORT
       1688  _main
       1846  _READ_GPI
       18A5  _DEBOUNCE_GPI1
       18C4  _DEBOUNCE_GPI2
       18E3  _READ_DIP_SWITCHES
       18E7  _PROCESS_DIP_SWITCHES
       192B  _SD_RESET
       1965  _VOLUME_Table
       198A  _ALTERA_ALIGNMENT_CHECK
       19CD  _adc_init
       19D8  _AD_CONVERTER_RESULT
       1A0B  _AD_CONVERTER_SETUP
       1A38  _ADDRESS_TABLE
       1B1C  _ALTERA_RESET
       1B26  _write_data
       1B37  _read_data
       1B47  _read_data1
       1B57  _read_data2
       1B67  _ALTERA_read_write
       1B8C  _ALTERA_read_write_data
       1BA7  _EEPROM_initialization
       1BAB  _SAVE_DATA
       1BBC  _READ_BOARD_ISSUE
       1BCF  _init_SHARC
       1BD1  _SHARC_RESET
       1BDC  _READ_GS1559_STATUS
       1BE8  _PROCESS_SDI_LOCK_STATUS
       1C05  _PROCESS_HD_SD_CONTROL
       1C0D  _init_CS8416
       1C3B  _CS8416_write_ALL
       1C4C  _CS8416_write1
       1C5B  _CS8416_write2
       1C6A  _CS8416_write_data
       1C7B  _CS8416_read1
       1C8F  _CS8416_read2
       1CA3  _CS8416_read_data
       1CB3  _CS8416_READ_LOCK_ALL
       1CCA  _RESET_CS8416
       1D2A  _PARAMETER_UPDATE
       20C3  _DATA_SETUP
       21DE  _CAN_TX_TIMER
       2A15  _DASHBOARD_RESPONSE_SETUP
       53A6  _MESSAGE_CREATOR_WEBSITE_RESPONSE
       53ED  _MESSAGE_CREATOR_WEBSITE
       5452  _MESSAGE_CREATOR_SUPPLIER_RESPONSE
       5499  _MESSAGE_CREATOR_SUPPLIER
       54FE  _MESSAGE_CREATOR_PRODUCT_RESPONSE
       5545  _MESSAGE_CREATOR_PRODUCT
       55AA  _MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE
       55FD  _MESSAGE_CREATOR_SOFTWARE_REVISION
       5662  _MESSAGE_CREATOR_NAME_RESPONSE
       56A9  _MESSAGE_CREATOR_NAME
       570E  _MESSAGE_CREATOR_PARAMETER_24
       58C0  _MESSAGE_CREATOR_PARAMETER_22
       5A25  _MESSAGE_CREATOR_PARAMETER_23
       5B8C  _MESSAGE_CREATOR_PARAMETER_2D
       5BF1  _MESSAGE_CREATOR_PARAMETER_2D_RESPONSE
       5D0F  _MESSAGE_CREATOR_PARAMETER_2E
       5DCA  _MESSAGE_CREATOR_PARAMETER_2F
       5E2F  _MESSAGE_CREATOR_PARAMETER_2F_RESPONSE
       5FB6  _MESSAGE_CREATOR_PARAMETER_210
       6125  _MESSAGE_CREATOR_PARAMETER_214
       6262  _MESSAGE_CREATOR_PARAMETER_215
       631D  _MESSAGE_CREATOR_PARAMETER_51
       6383  _MESSAGE_CREATOR_PARAMETER_52
       63E9  _MESSAGE_CREATOR_PARAMETER_52_RESPONSE
       6430  _MESSAGE_CREATOR_PARAMETER_615_715_RESPONSE
       6477  _MESSAGE_CREATOR_PARAMETER_53
       64DD  _MESSAGE_CREATOR_PARAMETER_54
       6543  _MESSAGE_CREATOR_PARAMETER_55
       65A8  _MESSAGE_CREATOR_PARAMETER_56
       660E  _MESSAGE_CREATOR_PARAMETER_57
       6673  _MESSAGE_CREATOR_PARAMETER_HEADER
       67A8  _MESSAGE_CREATOR_PARAMETER_HEADER_RESPONSE
       683A  _MESSAGE_CREATOR_PARAMETER_ACMOD
       6972  _MESSAGE_CREATOR_PARAMETER_ACMOD_RESPONSE
       6A14  _MESSAGE_CREATOR_PARAMETER_AC3LFEON
       6B34  _MESSAGE_CREATOR_PARAMETER_AC3LFEON_RESPONSE
       6BD6  _MESSAGE_CREATOR_PARAMETER_DATARATE
       6D42  _MESSAGE_CREATOR_PARAMETER_DATARATE_RESPONSE
       6DE4  _MESSAGE_CREATOR_PARAMETER_AC3CLEV
       6F0C  _MESSAGE_CREATOR_PARAMETER_AC3CLEV_RESPONSE
       6FAE  _MESSAGE_CREATOR_PARAMETER_AC3SLEV
       70D6  _MESSAGE_CREATOR_PARAMETER_AC3SLEV_RESPONSE
       7178  _MESSAGE_CREATOR_PARAMETER_AC3DIALNORM
       7346  _MESSAGE_CREATOR_PARAMETER_AC3DIALNORM_RESPONSE
       73E8  _MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM
       7508  _MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM_RESPONSE
       75AA  _MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX
       76D2  _MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX_RESPONSE
       7774  _MESSAGE_CREATOR_PARAMETER_615_715
       77E5  _MESSAGE_CREATOR_PARAMETER_LTRT_CLEV
       791D  _MESSAGE_CREATOR_PARAMETER_LTRT_CLEV_RESPONSE
       79BF  _MESSAGE_CREATOR_PARAMETER_LTRT_SLEV
       7AF7  _MESSAGE_CREATOR_PARAMETER_LTRT_SLEV_RESPONSE
       7B99  _MESSAGE_CREATOR_PARAMETER_LORO_CLEV
       7CD1  _MESSAGE_CREATOR_PARAMETER_LORO_CLEV_RESPONSE
       7D73  _MESSAGE_CREATOR_PARAMETER_LORO_SLEV
       7EAB  _MESSAGE_CREATOR_PARAMETER_LORO_SLEV_RESPONSE
       7F4D  _MESSAGE_CREATOR_MENU_NAME1
       7F93  _MESSAGE_CREATOR_MENU_NAME2
       7FD9  _MESSAGE_CREATOR_MENU_NAME3
       8020  _MESSAGE_CREATOR_MENU_NAME4
       8067  _MESSAGE_CREATOR_MENU_SET1
       80AC  _MESSAGE_CREATOR_MENU_SET2
       80F2  _MESSAGE_CREATOR_PARAMETER_41
       815E  _MESSAGE_CREATOR_PARAMETER_42
       81CA  _MESSAGE_CREATOR_PARAMETER_43
       8236  _MESSAGE_CREATOR_PARAMETER_71
       82F7  _MESSAGE_CREATOR_PARAMETER_72
       83B8  _MESSAGE_CREATOR_PARAMETER_73
       84E9  _MESSAGE_CREATOR_PARAMETER_74
       861A  _MESSAGE_CREATOR_PARAMETER_75
       8683  _MESSAGE_CREATOR_PARAMETER_75_RESPONSE
       86DB  _MESSAGE_CREATOR_PARAMETER_76
       8744  _MESSAGE_CREATOR_PARAMETER_76_RESPONSE
       879C  _MESSAGE_CREATOR_PARAMETER_77
       8805  _MESSAGE_CREATOR_PARAMETER_77_RESPONSE
       885C  _MESSAGE_CREATOR_PARAMETER_7F
       896F  _MESSAGE_CREATOR_PARAMETER_710
       8A82  _MESSAGE_CREATOR_PARAMETER_78
       8AEB  _MESSAGE_CREATOR_PARAMETER_78_RESPONSE
       8B41  _MESSAGE_CREATOR_PARAMETER_7C
       8BA7  _MESSAGE_CREATOR_PARAMETER_7C_RESPONSE
       8BEE  _MESSAGE_CREATOR_PARAMETER_7A
       8C54  _MESSAGE_CREATOR_PARAMETER_7A_RESPONSE
       8C9B  _MESSAGE_CREATOR_PARAMETER_7B
       8D01  _MESSAGE_CREATOR_PARAMETER_7B_RESPONSE
       8D48  _MESSAGE_CREATOR_PARAMETER_31
       8E5D  _SAVE_INFORMATION_EEPROM
       8E63  _RESTORE_INFORMATION_EEPROM
       8E6C  _timer0_init
       8E7A  _timer0_ovf_isr
       8F14  _timer1_init
       8F35  _STARTUP_TIME
       8FE3  _HEARTBEAT_TIME
       8FF1  _DASHBOARD_TIME
       8FFF  _REFRESH_TIME
       90AF  _timer1_ovf_isr
       919C  _can_rx_isr
       943A  _CANRX
       954C  _getMessageCrc
       9579  _getMessageCrc1
       95A6  _CANreset
       97EE  _CAN_setup
       97F4  _CANinit
       9812  _MultiFrameMessageTransmission
       9A5F  _MultiFrameMessageTransmission1
       9C48  _CANTX
       9D3B  _CANTX_BUFFER_CHECK
       9D95  _MOB_ERROR_CHECKER
       9DBC  _STANDBY_MODE
       9DC2  _ENABLE_MODE
       9DE1  _CAN_FUNCTIONS
       9DFA  _init_CAT552
       9DFC  _CAT552_RESET
       9E07  _RESET_DOLBY
       9E4A  _DOLBY_DECODER_STATUS
       9E57  _DOLBY_CAT552_AUDIO_ERROR_CHECK
       9EAF  _strlen
       9EBB  push_arg4
       9EBD  push_arg2
       9EC0  div32u
       9EC2  mod32u
       9EC6  div32s
       9EC8  mod32s
       9EF4  long_div_prolog
       9F07  long_div_epilog
       9F17  tst_R16_R19
       9F1C  tst_R24_R27
       9F21  neg_R24_R27
       9F2A  pop_xgsetF0FC
       9F35  push_xgsetF0FC
       9F37  push_xgset30FC
       9F39  push_xgset00FC
       9F3B  push_xgset003C
       9F40  push_xgset300C
       9F45  pop_xgset300C
       9F4A  push_xgsetF00C
       9F51  pop_xgsetF00C
       9F58  push_xgset303C
       9F5F  pop_xgset303C
       9F66  push_xgsetF03C
       9F6F  pop_xgsetF03C
       9F78  neg32
       9F81  asgnblk
       9F99  _EEPROMread_extIO
       9FA0  _EEPROMwrite_extIO
       9FAF  __text_end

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
<library>	[ strlen.s, asave.s, div32.s, gpop5.s, gpush.s, gpushx.s, gpushz.s, gpusha.s, gpushb.s, lneg.s, struct.s ]
[ eepromrm169.s, eepromwm169.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x3c

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

