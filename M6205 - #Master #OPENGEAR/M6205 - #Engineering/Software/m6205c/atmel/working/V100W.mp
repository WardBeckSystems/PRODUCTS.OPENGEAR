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
                             lit   0110   031A =    794. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0110  _Menu0OID_Message
       0110  __lit_start
       0122  _Menu2OID_Message
       0168  _Menu4OID_Message
       0170  _Menu5OID_Message
       017A  _Menu1OID_Message
       018E  _ParamOIDS_Message
       01D8  _Response51_Message
       01E5  _Response52_Message
       01F4  _Response53_Message
       0200  _Response54_Message
       020A  _Response55_Message
       0214  _Response56_Message
       0220  _Response57_Message
       022A  _crcTable
       042A  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   042A   07C7 =   1991. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       042A  __idata_start
       0BF1  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0BF2   12CA4 =  76964. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       05F9  __text_start
       05F9  __start
       061B  _exit
       061C  _wait
       0624  _port_init
       063E  _watchdog_init
       0643  _initialization
       065A  _DATA_INITIALIZATION
       0665  _HEX2STRING
       06C9  _INVERT_DATA
       06D5  _INVERT_INT_DATA
       06E0  _MIRROR
       070C  _REFRESH_LEDS
       0A11  _AUDIO_SYNC_CHECK
       0A47  _SD_CLOCK_PHASE_CHECK
       0AD1  _PROCESS_AUDIO_INFORMATION
       0AE8  _ALTERA_SORT
       165B  _main
       17C1  _READ_GPI
       181A  _DEBOUNCE_GPI1
       182E  _DEBOUNCE_GPI2
       1842  _READ_DIP_SWITCHES
       1846  _PROCESS_DIP_SWITCHES
       185A  _SD_RESET
       1897  _VOLUME_Table
       18BC  _ALTERA_ALIGNMENT_CHECK
       18FF  _adc_init
       190A  _AD_CONVERTER_RESULT
       193D  _AD_CONVERTER_SETUP
       196A  _ADDRESS_TABLE
       1A4E  _ALTERA_RESET
       1A58  _write_data
       1A69  _read_data
       1A79  _read_data1
       1A89  _read_data2
       1A99  _ALTERA_read_write
       1ABE  _ALTERA_read_write_data
       1AD9  _EEPROM_initialization
       1ADD  _SAVE_DATA
       1AEE  _READ_BOARD_ISSUE
       1B01  _init_SHARC
       1B03  _SHARC_RESET
       1B0E  _READ_GS1559_STATUS
       1B1A  _PROCESS_SDI_LOCK_STATUS
       1B37  _PROCESS_HD_SD_CONTROL
       1B3F  _init_CS8416
       1B57  _CS8416_write_ALL
       1B68  _CS8416_write1
       1B77  _CS8416_write2
       1B86  _CS8416_write_data
       1B97  _CS8416_read1
       1BAB  _CS8416_read2
       1BBF  _CS8416_read_data
       1BCF  _CS8416_READ_LOCK_ALL
       1BE6  _RESET_CS8416
       1C46  _PARAMETER_UPDATE
       1FD4  _DATA_SETUP
       20EF  _CAN_TX_TIMER
       2A32  _DASHBOARD_RESPONSE_SETUP
       52F2  _MESSAGE_CREATOR_WEBSITE_RESPONSE
       5339  _MESSAGE_CREATOR_WEBSITE
       539E  _MESSAGE_CREATOR_SUPPLIER_RESPONSE
       53E5  _MESSAGE_CREATOR_SUPPLIER
       544A  _MESSAGE_CREATOR_PRODUCT_RESPONSE
       5491  _MESSAGE_CREATOR_PRODUCT
       54F6  _MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE
       5549  _MESSAGE_CREATOR_SOFTWARE_REVISION
       55AE  _MESSAGE_CREATOR_NAME_RESPONSE
       55F5  _MESSAGE_CREATOR_NAME
       565A  _MESSAGE_CREATOR_PARAMETER_21
       580C  _MESSAGE_CREATOR_PARAMETER_22
       5971  _MESSAGE_CREATOR_PARAMETER_23
       5AD8  _MESSAGE_CREATOR_PARAMETER_2D
       5C37  _MESSAGE_CREATOR_PARAMETER_2E
       5CF2  _MESSAGE_CREATOR_PARAMETER_2F
       5D57  _MESSAGE_CREATOR_PARAMETER_2F_RESPONSE
       5EDE  _MESSAGE_CREATOR_PARAMETER_210
       604D  _MESSAGE_CREATOR_PARAMETER_214
       618A  _MESSAGE_CREATOR_PARAMETER_215
       6245  _MESSAGE_CREATOR_PARAMETER_51
       62AB  _MESSAGE_CREATOR_PARAMETER_52
       6311  _MESSAGE_CREATOR_PARAMETER_52_RESPONSE
       6358  _MESSAGE_CREATOR_PARAMETER_615_715_RESPONSE
       639F  _MESSAGE_CREATOR_PARAMETER_53
       6405  _MESSAGE_CREATOR_PARAMETER_54
       646B  _MESSAGE_CREATOR_PARAMETER_55
       64D0  _MESSAGE_CREATOR_PARAMETER_56
       6536  _MESSAGE_CREATOR_PARAMETER_57
       659B  _MESSAGE_CREATOR_PARAMETER_HEADER
       66D0  _MESSAGE_CREATOR_PARAMETER_HEADER_RESPONSE
       6763  _MESSAGE_CREATOR_PARAMETER_ACMOD
       689B  _MESSAGE_CREATOR_PARAMETER_ACMOD_RESPONSE
       693E  _MESSAGE_CREATOR_PARAMETER_AC3LFEON
       6A5E  _MESSAGE_CREATOR_PARAMETER_AC3LFEON_RESPONSE
       6B01  _MESSAGE_CREATOR_PARAMETER_DATARATE
       6C6D  _MESSAGE_CREATOR_PARAMETER_DATARATE_RESPONSE
       6D10  _MESSAGE_CREATOR_PARAMETER_AC3CLEV
       6E38  _MESSAGE_CREATOR_PARAMETER_AC3CLEV_RESPONSE
       6EDB  _MESSAGE_CREATOR_PARAMETER_AC3SLEV
       7003  _MESSAGE_CREATOR_PARAMETER_AC3SLEV_RESPONSE
       70A6  _MESSAGE_CREATOR_PARAMETER_AC3DIALNORM
       7274  _MESSAGE_CREATOR_PARAMETER_AC3DIALNORM_RESPONSE
       7317  _MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM
       7437  _MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM_RESPONSE
       74DA  _MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX
       7602  _MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX_RESPONSE
       76A5  _MESSAGE_CREATOR_PARAMETER_615_715
       7717  _MESSAGE_CREATOR_PARAMETER_LTRT_CLEV
       784F  _MESSAGE_CREATOR_PARAMETER_LTRT_CLEV_RESPONSE
       78F2  _MESSAGE_CREATOR_PARAMETER_LTRT_SLEV
       7A2A  _MESSAGE_CREATOR_PARAMETER_LTRT_SLEV_RESPONSE
       7ACD  _MESSAGE_CREATOR_PARAMETER_LORO_CLEV
       7C05  _MESSAGE_CREATOR_PARAMETER_LORO_CLEV_RESPONSE
       7CA8  _MESSAGE_CREATOR_PARAMETER_LORO_SLEV
       7DE0  _MESSAGE_CREATOR_PARAMETER_LORO_SLEV_RESPONSE
       7E83  _MESSAGE_CREATOR_MENU_NAME1
       7EC9  _MESSAGE_CREATOR_MENU_NAME2
       7F0F  _MESSAGE_CREATOR_MENU_NAME3
       7F56  _MESSAGE_CREATOR_MENU_NAME4
       7F9D  _MESSAGE_CREATOR_MENU_SET1
       7FE2  _MESSAGE_CREATOR_MENU_SET2
       8028  _MESSAGE_CREATOR_PARAMETER_41
       8095  _MESSAGE_CREATOR_PARAMETER_42
       8102  _MESSAGE_CREATOR_PARAMETER_43
       816F  _MESSAGE_CREATOR_PARAMETER_71
       8230  _MESSAGE_CREATOR_PARAMETER_72
       82F1  _MESSAGE_CREATOR_PARAMETER_73
       8422  _MESSAGE_CREATOR_PARAMETER_74
       8553  _MESSAGE_CREATOR_PARAMETER_75
       85BC  _MESSAGE_CREATOR_PARAMETER_75_RESPONSE
       8614  _MESSAGE_CREATOR_PARAMETER_76
       867D  _MESSAGE_CREATOR_PARAMETER_76_RESPONSE
       86D5  _MESSAGE_CREATOR_PARAMETER_77
       873E  _MESSAGE_CREATOR_PARAMETER_77_RESPONSE
       8795  _MESSAGE_CREATOR_PARAMETER_78
       87FE  _MESSAGE_CREATOR_PARAMETER_78_RESPONSE
       8854  _MESSAGE_CREATOR_PARAMETER_7C
       88BA  _MESSAGE_CREATOR_PARAMETER_7C_RESPONSE
       8901  _MESSAGE_CREATOR_PARAMETER_7A
       8967  _MESSAGE_CREATOR_PARAMETER_7A_RESPONSE
       89AE  _MESSAGE_CREATOR_PARAMETER_7B
       8A14  _MESSAGE_CREATOR_PARAMETER_7B_RESPONSE
       8A5B  _MESSAGE_CREATOR_PARAMETER_31
       8B70  _SAVE_INFORMATION_EEPROM
       8B76  _RESTORE_INFORMATION_EEPROM
       8B7F  _timer0_init
       8B8D  _timer0_ovf_isr
       8C23  _timer1_init
       8C44  _STARTUP_TIME
       8CF2  _HEARTBEAT_TIME
       8D00  _DASHBOARD_TIME
       8D0E  _REFRESH_TIME
       8DBE  _timer1_ovf_isr
       8EAB  _can_rx_isr
       9149  _CANRX
       925B  _getMessageCrc
       9288  _getMessageCrc1
       92B5  _CANreset
       94FD  _CAN_setup
       9503  _CANinit
       9521  _MultiFrameMessageTransmission
       976E  _MultiFrameMessageTransmission1
       9957  _CANTX
       9A4A  _CANTX_BUFFER_CHECK
       9AA4  _MOB_ERROR_CHECKER
       9ACB  _STANDBY_MODE
       9AD1  _ENABLE_MODE
       9AF0  _CAN_FUNCTIONS
       9B09  _init_CAT552
       9B0B  _CAT552_RESET
       9B16  _RESET_DOLBY
       9B59  _DOLBY_DECODER_STATUS
       9B66  _DOLBY_CAT552_AUDIO_ERROR_CHECK
       9BBE  _strlen
       9BCA  push_arg4
       9BCC  push_arg2
       9BCF  pop_xgsetF0FC
       9BDA  push_xgsetF0FC
       9BDC  push_xgset30FC
       9BDE  push_xgset00FC
       9BE0  push_xgset003C
       9BE5  push_xgset300C
       9BEA  pop_xgset300C
       9BEF  push_xgsetF00C
       9BF6  pop_xgsetF00C
       9BFD  push_xgset303C
       9C04  pop_xgset303C
       9C0B  push_xgsetF03C
       9C14  pop_xgsetF03C
       9C1D  asgnblk
       9C35  _EEPROMread_extIO
       9C3C  _EEPROMwrite_extIO
       9C4B  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   07C7 =   1991. bytes (rel,con,ram)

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
       0123  _board_revision
       0124  _ad_result
       0126  _ad_flag
       0127  _ad_counter
       0129  _counter
       012A  _data_sync_verified
       012B  _CD
       012C  _lock_status
       012D  _lock_counter
       012F  _dashboard_enabled
       0130  _create_message
       0131  _no_more_programs
       0132  _datarate_count
       0133  _program_count
       0134  _sdi_change
       0135  _pdialnorm_settings
       0136  _ppcm_delay
       0137  _save_settings
       0138  _line_number_MSB
       0139  _line_number_LSB
       013A  _max_programs
       013B  _parameter_change
       013C  _parameter_tx_complete
       013D  _parameter_refresh
       013E  _aes1_lock
       013F  _aes2_lock
       0140  _aes3_lock
       0141  _aes4_lock
       0142  _aes5_lock
       0143  _aes6_lock
       0144  _aes7_lock
       0145  _aes8_lock
       0146  _aes_lock1
       0147  _aes_lock2
       0148  _paes1_lock
       0149  _paes2_lock
       014A  _paes3_lock
       014B  _paes4_lock
       014C  _paes5_lock
       014D  _paes6_lock
       014E  _paes7_lock
       014F  _paes8_lock
       0150  _paes_lock1
       0151  _paes_lock2
       0152  _psdi_format
       0153  _frame_tx
       082D  _destination_address
       082E  _message_type
       082F  _message_type_response
       0830  _length
       0831  _flags
       0832  _frame_count
       0833  _mob_temp
       0834  _allow_tx
       0835  _completed_CAN_tx
       0836  _command_response
       0837  _start_parameter_dump
       0838  _time_elasped
       083C  _timer_constant
       0840  _message_index
       0841  _MOB_test_buffer
       0873  _MOB_test_index
       0874  _MOB_read_buffer
       08A6  _source_test_index
       08A7  _canbus_status
       08A8  _canbus_status_page_hold
       08A9  _reboot_device
       08AA  _pointer_index
       08AB  _interrupt_counter
       08AD  _dashboard_initializing
       08AE  _tx_interrupt_counter
       08B0  _can_data_rx
       08B2  _dashboard_index
       08B3  _MOB_error_counter
       08B5  _dashboard_count
       08B6  _MOB_buffer_free
       08B7  _MOB_error
       08B8  _Dolby_decoder_functioning
       08B9  _Dolby_card_status
       08BA  _dolby_counter
       08BC  _pDolby_decoder_functioning
       08BD  _cat_error_counter
       08BE  _cat552_map_error_flag
       08BF  _cat552_error_flag
       08C0  _Dolby_card_stable
       08C1  _dolby_audio_cat_error
       08C2  _dolby_audio_cat_error_counter
       08C4  _dolby_error_check_complete
       08C5  _dolby_audio_cat_not_error_counter
       08C7  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   08C7   07F9 =   2041. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       08C7  _vertical_sync_counter
       08C7  __bss_start
       08C8  _vertical_sync_received
       08C9  _Emb_Astatus
       08CB  _SD_Astatus_clock_phase
       08CC  _Dolby_Astatus
       08CD  _Audio_sync_flag
       08CE  _aes4_chact
       08CF  _aes3_chact
       08D0  _aes2_chact
       08D1  _aes1_chact
       08D2  _calibration_data
       08D3  _input_selected
       08D4  _audio_status
       08D5  _sd_fifo_full
       08D6  _group1_mux_detect
       08D7  _gpi2_counter
       08D8  _gpi1_counter
       08D9  _gpo2_active
       08DA  _gpo1_active
       08DB  _gpi2_release
       08DC  _gpi2_pressed
       08DD  _gpi1_release
       08DE  _gpi1_pressed
       08DF  _pgpi2_status
       08E0  _pgpi1_status
       08E1  _gpi2_status
       08E2  _gpi1_status
       08E3  _sd_audio_stable
       08E4  _dip_switches
       08E5  _reset_counter
       08E7  _pgpi
       08E8  _ad_result_lower
       08E9  _ad_result_upper
       08EA  _altera_buffer_constant
       08EC  _ALTERA_BUFFER_in
       0AA4  _ALTERA_BUFFER_out
       0C5C  _dvb_asi
       0C5D  _gs1559_locked
       0C5E  _lock59
       0C5F  _sdi_format
       0C60  _psmpte
       0C61  _sd_hd
       0C62  _smpte
       0C63  _rc_byp
       0C64  _Adata
       0C65  _Aformat
       0C66  _Astatus
       0C67  _Response57
       0C6B  _Response56
       0C6F  _Response55
       0C73  _Response54
       0C77  _Response53
       0C7B  _Response52
       0C7F  _Response51
       0C83  _Current_Message_Parameter
       0C87  _MenuSet2
       0C8B  _MenuSet1
       0C8F  _MenuSet
       0C93  _Menu5OID
       0C97  _Menu4OID
       0C9B  _Menu3OID
       0C9F  _Menu2OID
       0CA3  _Menu1OID
       0CA7  _Menu0OID
       0CAB  _ParamOIDS
       0CAF  _Current_Message
       0DB3  _pframerate
       0DB4  _pdolbye_config
       0DB5  _plock625
       0DB6  _plock525
       0DB7  _plock60_5994
       0DB8  _plock720
       0DB9  _plock1080
       0DBA  _pframe_rate_60
       0DBB  _pframe_rate_50
       0DBC  _phd
       0DBD  _psd
       0DBE  _pvanc_detected
       0DBF  _ploro_slev
       0DC7  _ploro_clev
       0DCF  _pltrt_slev
       0DD7  _pltrt_clev
       0DDF  _pdmixmod
       0DE7  _pxbsi1e
       0DEF  _pdialnorm
       0DF7  _plfeon
       0DFF  _pdsurmod
       0E07  _pslev
       0E0F  _pclev
       0E17  _pacmod
       0E1F  _dolby_card_active4_change
       0E20  _dolby_card_active3_change
       0E21  _dolby_card_active2_change
       0E22  _pdolby_card_active
       0E23  _raw_dolby_card_active
       0E24  _dolby_card_active
       0E25  _pcm_delay
       0E26  _dialnorm_change
       0E27  _audio_group_detect
       0E28  _loro_slev
       0E30  _loro_clev
       0E38  _ltrt_slev
       0E40  _ltrt_clev
       0E48  _dmixmod
       0E50  _xbsi1e
       0E58  _dialnorm
       0E60  _lfeon
       0E68  _dsurmod
       0E70  _slev
       0E78  _clev
       0E80  _bsmod
       0E88  _acmod
       0E90  _program_id
       0E98  _segment_id
       0EA0  _pdatarate
       0EA8  _datarate
       0EB0  _framerate
       0EB1  _dolbye_config
       0EB2  _aes_volume_lower
       0EB3  _aes_volume_upper
       0EB4  _volume_lower
       0EB5  _volume_upper
       0EB6  _phd_audio_clock
       0EB7  _hd_audio_clock
       0EB8  _aes8_compressed
       0EB9  _aes7_compressed
       0EBA  _aes6_compressed
       0EBB  _aes5_compressed
       0EBC  _aes4_compressed
       0EBD  _aes3_compressed
       0EBE  _aes2_compressed
       0EBF  _aes1_compressed
       0EC0  _aes8_format
       0EC1  _aes7_format
       0EC2  _aes6_format
       0EC3  _aes5_format
       0EC4  _aes4_format
       0EC5  _aes3_format
       0EC6  _aes2_format
       0EC7  _aes1_format
       0EC8  _pline_number_LSB
       0EC9  _pline_number_MSB
       0ECA  _vanc_detected
       0ECB  _lock60_5994
       0ECC  _lock625
       0ECD  _lock525
       0ECE  _lock720
       0ECF  _lock1080
       0ED0  _frame_rate_60
       0ED1  _frame_rate_50
       0ED2  _hd
       0ED3  _sd
       0ED4  _dialnorm_settings
       0ED5  _MOb_buffer
       0FB6  _CANPAGE_temp
       0FB7  _dashboard_counter_buffer
       107F  _canbus_status_buffer
       108E  _message_test_buffer
       10C0  __bss_end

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

