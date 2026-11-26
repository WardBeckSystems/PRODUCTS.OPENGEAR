NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                        func_lit   0094   0082 =    130. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0094  __func_lit_start
       0116  __func_lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             lit   0116   0935 =   2357. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0116  _Menu0OID_Message
       0116  __lit_start
       0128  _Menu2OID_Message
       016E  _Menu4OID_Message
       0184  _Menu5OID_Message
       019C  _Menu1OID_Message
       01B8  _ParamOIDS_Message
       0218  _Response51_Message
       0225  _Response52_Message
       0234  _Response53_Message
       0240  _Response54_Message
       024A  _Response55_Message
       0254  _Response56_Message
       0260  _Response57_Message
       0745  _crcTable
       094A  __ctype
       0A4B  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   0A4B   00FD =    253. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0A4B  __idata_start
       0B48  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0B48   F15A =  61786. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       05A4  __text_start
       05A4  __start
       05C6  _exit
       05C7  _wait
       05CF  _port_init
       05EA  _watchdog_init
       05EF  _initialization
       0606  _DATA_INITIALIZATION
       0611  _HEX2STRING
       0675  _INVERT_DATA
       0681  _INVERT_INT_DATA
       068C  _MIRROR
       06B8  _REFRESH_LEDS
       09A5  _AUDIO_SYNC_CHECK
       09DB  _SD_CLOCK_PHASE_CHECK
       0A65  _PROCESS_AUDIO_INFORMATION
       0A7C  _ALTERA_SORT
       167A  _main
       18F4  _READ_GPI
       194D  _DEBOUNCE_GPI1
       1961  _DEBOUNCE_GPI2
       1975  _READ_DIP_SWITCHES
       197E  _PROCESS_DIP_SWITCHES
       1A19  _SD_RESET
       1A65  _VOLUME_Table
       1A8A  _ALTERA_ALIGNMENT_CHECK
       1ACD  _adc_init
       1AD8  _AD_CONVERTER_RESULT
       1B0B  _AD_CONVERTER_SETUP
       1B38  _ADDRESS_TABLE
       1C1C  _ALTERA_RESET
       1C26  _write_data
       1C37  _read_data
       1C47  _read_data1
       1C57  _read_data2
       1C67  _ALTERA_read_write
       1C8C  _ALTERA_read_write_data
       1CA7  _init_SHARC
       1CA9  _SHARC_RESET
       1CB4  _READ_GS1559_STATUS
       1CC0  _PROCESS_SDI_LOCK_STATUS
       1CDD  _PROCESS_HD_SD_CONTROL
       1CE5  _init_CS8416
       1CFD  _CS8416_write_ALL
       1D0E  _CS8416_write1
       1D1D  _CS8416_write2
       1D2C  _CS8416_write_data
       1D3D  _CS8416_read1
       1D51  _CS8416_read2
       1D65  _CS8416_read_data
       1D75  _CS8416_READ_LOCK_ALL
       1D8C  _RESET_CS8416
       1DEC  _PARAMETER_UPDATE
       1F5D  _DATA_SETUP
       2078  _CAN_TX_TIMER
       253C  _DASHBOARD_RESPONSE_SETUP
       4682  _MESSAGE_CREATOR_WEBSITE_RESPONSE
       46C9  _MESSAGE_CREATOR_WEBSITE
       472E  _MESSAGE_CREATOR_SUPPLIER_RESPONSE
       4775  _MESSAGE_CREATOR_SUPPLIER
       47DA  _MESSAGE_CREATOR_PRODUCT_RESPONSE
       4821  _MESSAGE_CREATOR_PRODUCT
       4886  _MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE
       48D9  _MESSAGE_CREATOR_SOFTWARE_REVISION
       493E  _MESSAGE_CREATOR_NAME_RESPONSE
       4985  _MESSAGE_CREATOR_NAME
       49EA  _MESSAGE_CREATOR_PARAMETER_24
       4BA1  _MESSAGE_CREATOR_PARAMETER_22
       4D0B  _MESSAGE_CREATOR_PARAMETER_23
       4E77  _MESSAGE_CREATOR_PARAMETER_2D
       4FDB  _MESSAGE_CREATOR_PARAMETER_2E
       5096  _MESSAGE_CREATOR_PARAMETER_2F
       50FB  _MESSAGE_CREATOR_PARAMETER_2F_RESPONSE
       5262  _MESSAGE_CREATOR_PARAMETER_210
       53D6  _MESSAGE_CREATOR_PARAMETER_214
       5518  _MESSAGE_CREATOR_PARAMETER_215
       55D3  _MESSAGE_CREATOR_PARAMETER_51
       5639  _MESSAGE_CREATOR_PARAMETER_52
       569F  _MESSAGE_CREATOR_PARAMETER_52_RESPONSE
       56E6  _MESSAGE_CREATOR_PARAMETER_615_715_RESPONSE
       572D  _MESSAGE_CREATOR_PARAMETER_53
       5793  _MESSAGE_CREATOR_PARAMETER_54
       57F9  _MESSAGE_CREATOR_PARAMETER_55
       585E  _MESSAGE_CREATOR_PARAMETER_56
       58C4  _MESSAGE_CREATOR_PARAMETER_57
       5929  _MESSAGE_CREATOR_PARAMETER_HEADER
       5A63  _MESSAGE_CREATOR_PARAMETER_HEADER_RESPONSE
       5AF6  _MESSAGE_CREATOR_MENU_NAME1
       5B3B  _MESSAGE_CREATOR_MENU_NAME2
       5B81  _MESSAGE_CREATOR_MENU_NAME3
       5BC7  _MESSAGE_CREATOR_MENU_NAME4
       5C0D  _MESSAGE_CREATOR_MENU_SET1
       5C52  _MESSAGE_CREATOR_MENU_SET2
       5C98  _MESSAGE_CREATOR_PARAMETER_41
       5D05  _MESSAGE_CREATOR_PARAMETER_42
       5D72  _MESSAGE_CREATOR_PARAMETER_43
       5DDF  _MESSAGE_CREATOR_PARAMETER_71
       5EA0  _MESSAGE_CREATOR_PARAMETER_72
       5F61  _MESSAGE_CREATOR_PARAMETER_73
       6097  _MESSAGE_CREATOR_PARAMETER_74
       61CD  _MESSAGE_CREATOR_PARAMETER_75
       6236  _MESSAGE_CREATOR_PARAMETER_75_RESPONSE
       628E  _MESSAGE_CREATOR_PARAMETER_76
       62F7  _MESSAGE_CREATOR_PARAMETER_76_RESPONSE
       634F  _MESSAGE_CREATOR_PARAMETER_77
       63B8  _MESSAGE_CREATOR_PARAMETER_77_RESPONSE
       640F  _MESSAGE_CREATOR_PARAMETER_78
       6478  _MESSAGE_CREATOR_PARAMETER_78_RESPONSE
       64CE  _MESSAGE_CREATOR_PARAMETER_7C
       6534  _MESSAGE_CREATOR_PARAMETER_7C_RESPONSE
       657B  _MESSAGE_CREATOR_PARAMETER_7A
       65E1  _MESSAGE_CREATOR_PARAMETER_7A_RESPONSE
       6628  _MESSAGE_CREATOR_PARAMETER_7B
       668E  _MESSAGE_CREATOR_PARAMETER_7B_RESPONSE
       66D5  _MESSAGE_CREATOR_PARAMETER_7D
       6809  _MESSAGE_CREATOR_PARAMETER_31
       6923  _MESSAGE_CREATOR_PARAMETER_40
       6A71  _SAVE_INFORMATION_EEPROM
       6A86  _RESTORE_INFORMATION_EEPROM
       6A9E  _timer0_init
       6AAC  _timer0_ovf_isr
       6B4E  _timer1_init
       6B6F  _STARTUP_TIME
       6C1D  _HEARTBEAT_TIME
       6C2B  _DASHBOARD_TIME
       6C39  _REFRESH_TIME
       6CE9  _timer1_ovf_isr
       6DD6  _can_rx_isr
       7074  _CANRX
       7186  _getMessageCrc
       71B3  _getMessageCrc1
       71E0  _CANreset
       7428  _CAN_setup
       742E  _CANinit
       744C  _MultiFrameMessageTransmission
       7699  _MultiFrameMessageTransmission1
       7882  _CANTX
       7975  _CANTX_BUFFER_CHECK
       79CF  _MOB_ERROR_CHECKER
       79F6  _STANDBY_MODE
       79FC  _ENABLE_MODE
       7A1B  _CAN_FUNCTIONS
       7A3E  _init_CAT552
       7A40  _CAT552_RESET
       7A4B  _RESET_DOLBY
       7A8E  _DOLBY_DECODER_STATUS
       7A9B  _DOLBY_CAT552_AUDIO_ERROR_CHECK
       7AEA  _readFlashBytes
       7B10  _readFlashString
       7B45  _copyConstString
       7B6A  _readSupplierName
       7B91  _getSupplierName
       7BAA  _readHardwareType
       7BBF  _getHardwareType
       7BD0  _readProductType
       7BF5  _getProductType
       7C0E  _readSerialNumber
       7C23  _getSerialNumber
       7C3A  _readMibBaseOid
       7C4F  _getMibBaseOid
       7C6F  _readProductName
       7C8B  _getProductName
       7CA4  _getCardDescriptor
       7CB4  _isSupportedUpgrade
       7CC7  _setBaseProductInfo
       7D0A  _eepromReadByte
       7D11  __eepromWriteByte
       7D19  _eepromWriteByte
       7D27  push_arg4
       7D29  push_arg2
       7D2C  div32u
       7D2E  mod32u
       7D32  div32s
       7D34  mod32s
       7D60  long_div_prolog
       7D73  long_div_epilog
       7D83  tst_R16_R19
       7D88  tst_R24_R27
       7D8D  neg_R24_R27
       7D96  pop_xgset003C
       7D9B  pop_xgsetF0FC
       7DA6  push_xgsetF0FC
       7DA8  push_xgset30FC
       7DAA  push_xgset00FC
       7DAC  push_xgset003C
       7DB1  push_xgset300C
       7DB6  pop_xgset300C
       7DBB  push_xgsetF000
       7DC0  pop_xgsetF000
       7DC5  push_xgsetF00C
       7DCC  pop_xgsetF00C
       7DD3  push_xgset303C
       7DDA  pop_xgset303C
       7DE1  push_xgsetF03C
       7DEA  pop_xgsetF03C
       7DF3  neg32
       7DFC  lsl8
       7E02  asgnblk
       7E1A  _cmemcpyx
       7E26  _cstrlen
       7E33  _cstrncpy
       7E47  _isprint
       7E51  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   00FD =    253. bytes (rel,con,ram)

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
       0158  _destination_address
       0159  _message_type
       015A  _message_type_response
       015B  _length
       015C  _flags
       015D  _frame_count
       015E  _mob_temp
       015F  _allow_tx
       0160  _completed_CAN_tx
       0161  _command_response
       0162  _start_parameter_dump
       0163  _time_elasped
       0167  _timer_constant
       016B  _message_index
       016C  _MOB_test_buffer
       019E  _MOB_test_index
       019F  _MOB_read_buffer
       01D1  _source_test_index
       01D2  _canbus_status
       01D3  _canbus_status_page_hold
       01D4  _reboot_device
       01D5  _upgrade_device
       01D6  _pointer_index
       01D7  _interrupt_counter
       01D9  _dashboard_initializing
       01DA  _tx_interrupt_counter
       01DC  _can_data_rx
       01DE  _dashboard_index
       01DF  _MOB_error_counter
       01E1  _dashboard_count
       01E2  _MOB_buffer_free
       01E3  _MOB_error
       01E4  _Dolby_decoder_functioning
       01E5  _Dolby_card_status
       01E6  _dolby_counter
       01E8  _pDolby_decoder_functioning
       01E9  _cat_error_counter
       01EA  _cat552_map_error_flag
       01EB  _cat552_error_flag
       01EC  _Dolby_card_stable
       01ED  _dolby_audio_cat_error
       01EE  _dolby_audio_cat_error_counter
       01F0  _dolby_error_check_complete
       01F1  _dolby_audio_cat_not_error_counter
       01F3  product.c:supplierName
       01F5  product.c:productType
       01F7  product.c:cardDescriptor
       01F9  product.c:mibBaseOid
       01FB  product.c:upgradesAllowed
       01FC  product.c:ptabOk
       01FD  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   01FD   080B =   2059. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       01FD  _vertical_sync_counter
       01FD  __bss_start
       01FE  _vertical_sync_received
       01FF  _Emb_Astatus
       0201  _SD_Astatus_clock_phase
       0202  _Dolby_Astatus
       0203  _Audio_sync_flag
       0204  _aes4_chact
       0205  _aes3_chact
       0206  _aes2_chact
       0207  _aes1_chact
       0208  _calibration_data
       0209  _input_selected
       020A  _audio_status
       020B  _sd_fifo_full
       020C  _group1_mux_detect
       020D  _gpi2_counter
       020E  _gpi1_counter
       020F  _gpo2_active
       0210  _gpo1_active
       0211  _gpi2_release
       0212  _gpi2_pressed
       0213  _gpi1_release
       0214  _gpi1_pressed
       0215  _pgpi2_status
       0216  _pgpi1_status
       0217  _gpi2_status
       0218  _gpi1_status
       0219  _sd_audio_stable
       021A  _dip_switches2
       021B  _dip_switches
       021C  _reset_counter
       021E  _pgpi
       021F  _ad_result_lower
       0220  _ad_result_upper
       0221  _altera_buffer_constant
       0223  _ALTERA_BUFFER_in
       03DB  _ALTERA_BUFFER_out
       0593  _dvb_asi
       0594  _gs1559_locked
       0595  _lock59
       0596  _sdi_format
       0597  _psmpte
       0598  _sd_hd
       0599  _smpte
       059A  _rc_byp
       059B  _Adata
       059C  _Aformat
       059D  _Astatus
       059E  _Response57
       05A2  _Response56
       05A6  _Response55
       05AA  _Response54
       05AE  _Response53
       05B2  _Response52
       05B6  _Response51
       05BA  _Current_Message_Parameter
       05BE  _MenuSet2
       05C2  _MenuSet1
       05C6  _MenuSet
       05CA  _Menu5OID
       05CE  _Menu4OID
       05D2  _Menu3OID
       05D6  _Menu2OID
       05DA  _Menu1OID
       05DE  _Menu0OID
       05E2  _ParamOIDS
       05E6  _Current_Message
       06EA  _pframerate
       06EB  _pdolbye_config
       06EC  _plock625
       06ED  _plock525
       06EE  _plock60_5994
       06EF  _plock720
       06F0  _plock1080
       06F1  _pframe_rate_60
       06F2  _pframe_rate_50
       06F3  _phd
       06F4  _psd
       06F5  _pvanc_detected
       06F6  _ploro_slev
       06FE  _ploro_clev
       0706  _pltrt_slev
       070E  _pltrt_clev
       0716  _pdmixmod
       071E  _pxbsi1e
       0726  _pdialnorm
       072E  _plfeon
       0736  _pdsurmod
       073E  _pslev
       0746  _pclev
       074E  _pacmod
       0756  _dolby_card_active4_change
       0757  _dolby_card_active3_change
       0758  _dolby_card_active2_change
       0759  _pdolby_card_active
       075A  _raw_dolby_card_active
       075B  _dolby_card_active
       075C  _pcm_delay
       075D  _dialnorm_change
       075E  _audio_group_detect
       075F  _loro_slev
       0767  _loro_clev
       076F  _ltrt_slev
       0777  _ltrt_clev
       077F  _dmixmod
       0787  _xbsi1e
       078F  _dialnorm
       0797  _lfeon
       079F  _dsurmod
       07A7  _slev
       07AF  _clev
       07B7  _bsmod
       07BF  _acmod
       07C7  _program_id
       07CF  _segment_id
       07D7  _pdatarate
       07DF  _datarate
       07E7  _framerate
       07E8  _dolbye_config
       07E9  _aes_volume_lower
       07EA  _aes_volume_upper
       07EB  _volume_lower
       07EC  _volume_upper
       07ED  _metadata_delay
       07EE  _phd_audio_clock
       07EF  _hd_audio_clock
       07F0  _aes8_compressed
       07F1  _aes7_compressed
       07F2  _aes6_compressed
       07F3  _aes5_compressed
       07F4  _aes4_compressed
       07F5  _aes3_compressed
       07F6  _aes2_compressed
       07F7  _aes1_compressed
       07F8  _aes8_format
       07F9  _aes7_format
       07FA  _aes6_format
       07FB  _aes5_format
       07FC  _aes4_format
       07FD  _aes3_format
       07FE  _aes2_format
       07FF  _aes1_format
       0800  _pline_number_LSB
       0801  _pline_number_MSB
       0802  _vanc_detected
       0803  _lock60_5994
       0804  _lock625
       0805  _lock525
       0806  _lock720
       0807  _lock1080
       0808  _frame_rate_60
       0809  _frame_rate_50
       080A  _hd
       080B  _sd
       080C  _dialnorm_settings
       080D  _MOb_buffer
       08EE  _CANPAGE_temp
       08EF  _dashboard_counter_buffer
       09B7  _canbus_status_buffer
       09C6  _message_test_buffer
       09F8  product.c:ptabHeader
       0A08  __bss_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   004C =     76. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\iccv7avr\lib\crtatmega.o	[ crtatmega.s ]
v100w.o	[ v100w.c ]
M6205A.o	[ M6205A.c ]
ADC.o	[ ADC.c ]
altera.o	[ altera.c ]
sharc.o	[ sharc.c ]
gennum.o	[ gennum.c ]
cs84xx.o	[ cs84xx.c ]
Dashboard2.o	[ Dashboard2.c ]
CAN-05.o	[ CAN ]
CAT552.o	[ CAT552.c ]
product.o	[ product.c ]
eeprom.o	[ eeprom.c ]
<library>	[ asave.s, div32.s, gpop2.s, gpop5.s, gpush.s, gpushx.s, gpushy.s, gpushz.s, gpusha.s, gpushb.s, lneg.s ]
[ lsl8.s, struct.s, cmemcpyx.s, cstrlen.s, cstrncpy.s, isprint.s, ctype.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x3c

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

