NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                        func_lit   0094   0086 =    134. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0094  __func_lit_start
       011A  __func_lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             lit   011A   0A7D =   2685. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       011A  _Menu0OID_Message
       011A  __lit_start
       012C  _Menu2OID_Message
       0172  _Menu4OID_Message
       017A  _Menu5OID_Message
       0184  _Menu1OID_Message
       0198  _ParamOIDS_Message
       01E6  _Response51_Message
       01F3  _Response52_Message
       0202  _Response53_Message
       020E  _Response54_Message
       0218  _Response55_Message
       0222  _Response56_Message
       022E  _Response57_Message
       0891  _crcTable
       0A96  __ctype
       0B97  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   0B97   0100 =    256. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0B97  __idata_start
       0C97  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0C98   13A9A =  80538. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       064C  __text_start
       064C  __start
       066E  _exit
       066F  _wait
       0677  _port_init
       0691  _watchdog_init
       0696  _initialization
       06AD  _DATA_INITIALIZATION
       06B8  _HEX2STRING
       071C  _INVERT_DATA
       0728  _INVERT_INT_DATA
       0733  _MIRROR
       075F  _REFRESH_LEDS
       0A64  _AUDIO_SYNC_CHECK
       0A9A  _SD_CLOCK_PHASE_CHECK
       0B24  _PROCESS_AUDIO_INFORMATION
       0B3B  _ALTERA_SORT
       1701  _main
       192C  _READ_GPI
       198B  _DEBOUNCE_GPI1
       19AA  _DEBOUNCE_GPI2
       19C9  _READ_DIP_SWITCHES
       19CD  _PROCESS_DIP_SWITCHES
       1A11  _SD_RESET
       1A4B  _VOLUME_Table
       1A70  _ALTERA_ALIGNMENT_CHECK
       1AB3  _adc_init
       1ABE  _AD_CONVERTER_RESULT
       1AF1  _AD_CONVERTER_SETUP
       1B1E  _ADDRESS_TABLE
       1C02  _ALTERA_RESET
       1C0C  _write_data
       1C1D  _read_data
       1C2D  _read_data1
       1C3D  _read_data2
       1C4D  _ALTERA_read_write
       1C72  _ALTERA_read_write_data
       1C8D  _init_SHARC
       1C8F  _SHARC_RESET
       1C9A  _READ_GS1559_STATUS
       1CA6  _PROCESS_SDI_LOCK_STATUS
       1CC3  _PROCESS_HD_SD_CONTROL
       1CCB  _init_CS8416
       1CE3  _CS8416_write_ALL
       1CF4  _CS8416_write1
       1D03  _CS8416_write2
       1D12  _CS8416_write_data
       1D23  _CS8416_read1
       1D37  _CS8416_read2
       1D4B  _CS8416_read_data
       1D5B  _CS8416_READ_LOCK_ALL
       1D72  _RESET_CS8416
       1DD2  _PARAMETER_UPDATE
       21A1  _DATA_SETUP
       22BC  _CAN_TX_TIMER
       2A9A  _DASHBOARD_RESPONSE_SETUP
       545E  _MESSAGE_CREATOR_WEBSITE_RESPONSE
       54A5  _MESSAGE_CREATOR_WEBSITE
       550A  _MESSAGE_CREATOR_SUPPLIER_RESPONSE
       5551  _MESSAGE_CREATOR_SUPPLIER
       55B6  _MESSAGE_CREATOR_PRODUCT_RESPONSE
       55FD  _MESSAGE_CREATOR_PRODUCT
       5662  _MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE
       56B5  _MESSAGE_CREATOR_SOFTWARE_REVISION
       571A  _MESSAGE_CREATOR_NAME_RESPONSE
       5761  _MESSAGE_CREATOR_NAME
       57C6  _MESSAGE_CREATOR_PARAMETER_24
       597D  _MESSAGE_CREATOR_PARAMETER_22
       5AE7  _MESSAGE_CREATOR_PARAMETER_23
       5C53  _MESSAGE_CREATOR_PARAMETER_2D
       5CB8  _MESSAGE_CREATOR_PARAMETER_2D_RESPONSE
       5E36  _MESSAGE_CREATOR_PARAMETER_2E
       5EF1  _MESSAGE_CREATOR_PARAMETER_2F
       5F56  _MESSAGE_CREATOR_PARAMETER_2F_RESPONSE
       60BD  _MESSAGE_CREATOR_PARAMETER_210
       6231  _MESSAGE_CREATOR_PARAMETER_214
       6373  _MESSAGE_CREATOR_PARAMETER_215
       642E  _MESSAGE_CREATOR_PARAMETER_51
       6494  _MESSAGE_CREATOR_PARAMETER_52
       64FA  _MESSAGE_CREATOR_PARAMETER_52_RESPONSE
       6541  _MESSAGE_CREATOR_PARAMETER_615_715_RESPONSE
       6588  _MESSAGE_CREATOR_PARAMETER_53
       65EE  _MESSAGE_CREATOR_PARAMETER_54
       6654  _MESSAGE_CREATOR_PARAMETER_55
       66B9  _MESSAGE_CREATOR_PARAMETER_56
       671F  _MESSAGE_CREATOR_PARAMETER_57
       6784  _MESSAGE_CREATOR_PARAMETER_HEADER
       68BE  _MESSAGE_CREATOR_PARAMETER_HEADER_RESPONSE
       6951  _MESSAGE_CREATOR_PARAMETER_ACMOD
       6A8E  _MESSAGE_CREATOR_PARAMETER_ACMOD_RESPONSE
       6B31  _MESSAGE_CREATOR_PARAMETER_AC3LFEON
       6C56  _MESSAGE_CREATOR_PARAMETER_AC3LFEON_RESPONSE
       6CF9  _MESSAGE_CREATOR_PARAMETER_DATARATE
       6E6A  _MESSAGE_CREATOR_PARAMETER_DATARATE_RESPONSE
       6F0D  _MESSAGE_CREATOR_PARAMETER_AC3CLEV
       703A  _MESSAGE_CREATOR_PARAMETER_AC3CLEV_RESPONSE
       70DD  _MESSAGE_CREATOR_PARAMETER_AC3SLEV
       720A  _MESSAGE_CREATOR_PARAMETER_AC3SLEV_RESPONSE
       72AD  _MESSAGE_CREATOR_PARAMETER_AC3DIALNORM
       747C  _MESSAGE_CREATOR_PARAMETER_AC3DIALNORM_RESPONSE
       751F  _MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM
       7644  _MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM_RESPONSE
       76E7  _MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX
       7814  _MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX_RESPONSE
       78B7  _MESSAGE_CREATOR_PARAMETER_615_715
       7929  _MESSAGE_CREATOR_PARAMETER_LTRT_CLEV
       7A66  _MESSAGE_CREATOR_PARAMETER_LTRT_CLEV_RESPONSE
       7B09  _MESSAGE_CREATOR_PARAMETER_LTRT_SLEV
       7C46  _MESSAGE_CREATOR_PARAMETER_LTRT_SLEV_RESPONSE
       7CE9  _MESSAGE_CREATOR_PARAMETER_LORO_CLEV
       7E26  _MESSAGE_CREATOR_PARAMETER_LORO_CLEV_RESPONSE
       7EC9  _MESSAGE_CREATOR_PARAMETER_LORO_SLEV
       8006  _MESSAGE_CREATOR_PARAMETER_LORO_SLEV_RESPONSE
       80A9  _MESSAGE_CREATOR_MENU_NAME1
       80EF  _MESSAGE_CREATOR_MENU_NAME2
       8135  _MESSAGE_CREATOR_MENU_NAME3
       817C  _MESSAGE_CREATOR_MENU_NAME4
       81C3  _MESSAGE_CREATOR_MENU_SET1
       8208  _MESSAGE_CREATOR_MENU_SET2
       824E  _MESSAGE_CREATOR_PARAMETER_41
       82BB  _MESSAGE_CREATOR_PARAMETER_42
       8328  _MESSAGE_CREATOR_PARAMETER_43
       8395  _MESSAGE_CREATOR_PARAMETER_71
       8456  _MESSAGE_CREATOR_PARAMETER_72
       8517  _MESSAGE_CREATOR_PARAMETER_73
       864D  _MESSAGE_CREATOR_PARAMETER_74
       8783  _MESSAGE_CREATOR_PARAMETER_75
       87EC  _MESSAGE_CREATOR_PARAMETER_75_RESPONSE
       8844  _MESSAGE_CREATOR_PARAMETER_76
       88AD  _MESSAGE_CREATOR_PARAMETER_76_RESPONSE
       8905  _MESSAGE_CREATOR_PARAMETER_77
       896E  _MESSAGE_CREATOR_PARAMETER_77_RESPONSE
       89C5  _MESSAGE_CREATOR_PARAMETER_7F
       8ADD  _MESSAGE_CREATOR_PARAMETER_710
       8BF5  _MESSAGE_CREATOR_PARAMETER_78
       8C5E  _MESSAGE_CREATOR_PARAMETER_78_RESPONSE
       8CB4  _MESSAGE_CREATOR_PARAMETER_7C
       8D1A  _MESSAGE_CREATOR_PARAMETER_7C_RESPONSE
       8D61  _MESSAGE_CREATOR_PARAMETER_7A
       8DC7  _MESSAGE_CREATOR_PARAMETER_7A_RESPONSE
       8E0E  _MESSAGE_CREATOR_PARAMETER_7B
       8E74  _MESSAGE_CREATOR_PARAMETER_7B_RESPONSE
       8EBB  _MESSAGE_CREATOR_PARAMETER_31
       8FD5  _SAVE_INFORMATION_EEPROM
       8FDC  _RESTORE_INFORMATION_EEPROM
       8FE5  _timer0_init
       8FF3  _timer0_ovf_isr
       908D  _timer1_init
       90AE  _STARTUP_TIME
       915C  _HEARTBEAT_TIME
       916A  _DASHBOARD_TIME
       9178  _REFRESH_TIME
       9228  _timer1_ovf_isr
       9315  _can_rx_isr
       95B3  _CANRX
       96C5  _getMessageCrc
       96F2  _getMessageCrc1
       971F  _CANreset
       9967  _CAN_setup
       996D  _CANinit
       998B  _MultiFrameMessageTransmission
       9BD8  _MultiFrameMessageTransmission1
       9DC1  _CANTX
       9EB4  _CANTX_BUFFER_CHECK
       9F0E  _MOB_ERROR_CHECKER
       9F35  _STANDBY_MODE
       9F3B  _ENABLE_MODE
       9F5A  _CAN_FUNCTIONS
       9F7D  _init_CAT552
       9F7F  _CAT552_RESET
       9F8A  _RESET_DOLBY
       9FCD  _DOLBY_DECODER_STATUS
       9FDA  _DOLBY_CAT552_AUDIO_ERROR_CHECK
       A032  _readFlashBytes
       A058  _readFlashString
       A08D  _copyConstString
       A0B2  _readSupplierName
       A0D9  _getSupplierName
       A0F2  _readHardwareType
       A107  _getHardwareType
       A118  _readProductType
       A13D  _getProductType
       A156  _readSerialNumber
       A16B  _getSerialNumber
       A182  _readMibBaseOid
       A197  _getMibBaseOid
       A1B7  _readProductName
       A1D3  _getProductName
       A1EC  _getCardDescriptor
       A1FC  _isSupportedUpgrade
       A20F  _setBaseProductInfo
       A252  _eepromReadByte
       A259  __eepromWriteByte
       A261  _eepromWriteByte
       A26F  push_arg4
       A271  push_arg2
       A274  div32u
       A276  mod32u
       A27A  div32s
       A27C  mod32s
       A2A8  long_div_prolog
       A2BB  long_div_epilog
       A2CB  tst_R16_R19
       A2D0  tst_R24_R27
       A2D5  neg_R24_R27
       A2DE  pop_xgset003C
       A2E3  pop_xgsetF0FC
       A2EE  push_xgsetF0FC
       A2F0  push_xgset30FC
       A2F2  push_xgset00FC
       A2F4  push_xgset003C
       A2F9  push_xgset300C
       A2FE  pop_xgset300C
       A303  push_xgsetF000
       A308  pop_xgsetF000
       A30D  push_xgsetF00C
       A314  pop_xgsetF00C
       A31B  push_xgset303C
       A322  pop_xgset303C
       A329  push_xgsetF03C
       A332  pop_xgsetF03C
       A33B  neg32
       A344  lsl8
       A34A  asgnblk
       A362  _cmemcpyx
       A36E  _cstrlen
       A37B  _cstrncpy
       A38F  _isprint
       A399  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0100 =    256. bytes (rel,con,ram)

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
       0126  _pgpi1_status
       0127  _pgpi2_status
       0128  _pgpo1_active
       0129  _pgpo2_active
       012A  _ad_result
       012C  _ad_flag
       012D  _ad_counter
       012F  _counter
       0130  _data_sync_verified
       0131  _CD
       0132  _lock_status
       0133  _lock_counter
       0135  _x
       0136  _dashboard_enabled
       0137  _create_message
       0138  _no_more_programs
       0139  _datarate_count
       013A  _program_count
       013B  _sdi_change
       013C  _pdialnorm_settings
       013D  _ppcm_delay
       013E  _save_settings
       013F  _line_number_MSB
       0140  _line_number_LSB
       0141  _max_programs
       0142  _parameter_change
       0143  _parameter_tx_complete
       0144  _parameter_refresh
       0145  _aes1_lock
       0146  _aes2_lock
       0147  _aes3_lock
       0148  _aes4_lock
       0149  _aes5_lock
       014A  _aes6_lock
       014B  _aes7_lock
       014C  _aes8_lock
       014D  _aes_lock1
       014E  _aes_lock2
       014F  _paes1_lock
       0150  _paes2_lock
       0151  _paes3_lock
       0152  _paes4_lock
       0153  _paes5_lock
       0154  _paes6_lock
       0155  _paes7_lock
       0156  _paes8_lock
       0157  _paes_lock1
       0158  _paes_lock2
       0159  _psdi_format
       015A  _frame_tx
       015B  _destination_address
       015C  _message_type
       015D  _message_type_response
       015E  _length
       015F  _flags
       0160  _frame_count
       0161  _mob_temp
       0162  _allow_tx
       0163  _completed_CAN_tx
       0164  _command_response
       0165  _start_parameter_dump
       0166  _time_elasped
       016A  _timer_constant
       016E  _message_index
       016F  _MOB_test_buffer
       01A1  _MOB_test_index
       01A2  _MOB_read_buffer
       01D4  _source_test_index
       01D5  _canbus_status
       01D6  _canbus_status_page_hold
       01D7  _reboot_device
       01D8  _upgrade_device
       01D9  _pointer_index
       01DA  _interrupt_counter
       01DC  _dashboard_initializing
       01DD  _tx_interrupt_counter
       01DF  _can_data_rx
       01E1  _dashboard_index
       01E2  _MOB_error_counter
       01E4  _dashboard_count
       01E5  _MOB_buffer_free
       01E6  _MOB_error
       01E7  _Dolby_decoder_functioning
       01E8  _Dolby_card_status
       01E9  _dolby_counter
       01EB  _pDolby_decoder_functioning
       01EC  _cat_error_counter
       01ED  _cat552_map_error_flag
       01EE  _cat552_error_flag
       01EF  _Dolby_card_stable
       01F0  _dolby_audio_cat_error
       01F1  _dolby_audio_cat_error_counter
       01F3  _dolby_error_check_complete
       01F4  _dolby_audio_cat_not_error_counter
       01F6  product.c:supplierName
       01F8  product.c:productType
       01FA  product.c:cardDescriptor
       01FC  product.c:mibBaseOid
       01FE  product.c:upgradesAllowed
       01FF  product.c:ptabOk
       0200  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0200   080A =   2058. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0200  __bss_start
       0200  _vertical_sync_counter
       0201  _vertical_sync_received
       0202  _Emb_Astatus
       0204  _SD_Astatus_clock_phase
       0205  _Dolby_Astatus
       0206  _Audio_sync_flag
       0207  _aes4_chact
       0208  _aes3_chact
       0209  _aes2_chact
       020A  _aes1_chact
       020B  _calibration_data
       020C  _input_selected
       020D  _audio_status
       020E  _sd_fifo_full
       020F  _group1_mux_detect
       0210  _gpi2_counter
       0212  _gpi1_counter
       0214  _gpi2_release
       0215  _gpi2_pressed
       0216  _gpi1_release
       0217  _gpi1_pressed
       0218  _gpi2_status
       0219  _gpi1_status
       021A  _gpo2_active
       021B  _gpo1_active
       021C  _sd_audio_stable
       021D  _dip_switches
       021E  _reset_counter
       0220  _pgpi
       0221  _ad_result_lower
       0222  _ad_result_upper
       0223  _altera_buffer_constant
       0225  _ALTERA_BUFFER_in
       03DD  _ALTERA_BUFFER_out
       0595  _dvb_asi
       0596  _gs1559_locked
       0597  _lock59
       0598  _sdi_format
       0599  _psmpte
       059A  _sd_hd
       059B  _smpte
       059C  _rc_byp
       059D  _Adata
       059E  _Aformat
       059F  _Astatus
       05A0  _Response57
       05A4  _Response56
       05A8  _Response55
       05AC  _Response54
       05B0  _Response53
       05B4  _Response52
       05B8  _Response51
       05BC  _Current_Message_Parameter
       05C0  _MenuSet2
       05C4  _MenuSet1
       05C8  _MenuSet
       05CC  _Menu5OID
       05D0  _Menu4OID
       05D4  _Menu3OID
       05D8  _Menu2OID
       05DC  _Menu1OID
       05E0  _Menu0OID
       05E4  _ParamOIDS
       05E8  _Current_Message
       06EC  _pframerate
       06ED  _pdolbye_config
       06EE  _plock625
       06EF  _plock525
       06F0  _plock60_5994
       06F1  _plock720
       06F2  _plock1080
       06F3  _pframe_rate_60
       06F4  _pframe_rate_50
       06F5  _phd
       06F6  _psd
       06F7  _pvanc_detected
       06F8  _ploro_slev
       0700  _ploro_clev
       0708  _pltrt_slev
       0710  _pltrt_clev
       0718  _pdmixmod
       0720  _pxbsi1e
       0728  _pdialnorm
       0730  _plfeon
       0738  _pdsurmod
       0740  _pslev
       0748  _pclev
       0750  _pacmod
       0758  _dolby_card_active4_change
       0759  _dolby_card_active3_change
       075A  _dolby_card_active2_change
       075B  _pdolby_card_active
       075C  _dashboard_communications
       075D  _raw_dolby_card_active
       075E  _dolby_card_active
       075F  _pcm_delay
       0760  _dialnorm_change
       0761  _audio_group_detect
       0762  _loro_slev
       076A  _loro_clev
       0772  _ltrt_slev
       077A  _ltrt_clev
       0782  _dmixmod
       078A  _xbsi1e
       0792  _dialnorm
       079A  _lfeon
       07A2  _dsurmod
       07AA  _slev
       07B2  _clev
       07BA  _bsmod
       07C2  _acmod
       07CA  _program_id
       07D2  _segment_id
       07DA  _pdatarate
       07E2  _datarate
       07EA  _framerate
       07EB  _dolbye_config
       07EC  _aes_volume_lower
       07ED  _aes_volume_upper
       07EE  _volume_lower
       07EF  _volume_upper
       07F0  _phd_audio_clock
       07F1  _hd_audio_clock
       07F2  _aes8_compressed
       07F3  _aes7_compressed
       07F4  _aes6_compressed
       07F5  _aes5_compressed
       07F6  _aes4_compressed
       07F7  _aes3_compressed
       07F8  _aes2_compressed
       07F9  _aes1_compressed
       07FA  _aes8_format
       07FB  _aes7_format
       07FC  _aes6_format
       07FD  _aes5_format
       07FE  _aes4_format
       07FF  _aes3_format
       0800  _aes2_format
       0801  _aes1_format
       0802  _pline_number_LSB
       0803  _pline_number_MSB
       0804  _vanc_detected
       0805  _lock60_5994
       0806  _lock625
       0807  _lock525
       0808  _lock720
       0809  _lock1080
       080A  _frame_rate_60
       080B  _frame_rate_50
       080C  _hd
       080D  _sd
       080E  _dialnorm_settings
       080F  _MOb_buffer
       08F0  _CANPAGE_temp
       08F1  _dashboard_counter_buffer
       09B9  _canbus_status_buffer
       09C8  _message_test_buffer
       09FA  product.c:ptabHeader
       0A0A  __bss_end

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

