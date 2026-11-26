NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                        func_lit   0094   0032 =     50. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0094  __func_lit_start
       00C6  __func_lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             lit   00C6   08B3 =   2227. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       00C6  _Menu0OID_Message
       00C6  __lit_start
       00D8  _Menu2OID_Message
       00E4  _Menu3OID_Message
       00F2  _Menu4OID_Message
       0108  _Menu5OID_Message
       0120  _Menu1OID_Message
       013A  _ParamOIDS_Message
       0673  _crcTable
       0878  __ctype
       0979  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   0979   0169 =    361. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0979  __idata_start
       0AE2  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0AE2   FA8E =  64142. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0571  __text_start
       0571  __start
       0593  _exit
       0594  _wait
       059C  _port_init
       05B6  _watchdog_init
       05BB  _initialization
       05D2  _DATA_INITIALIZATION
       05EF  _HEX2STRING
       0653  _INVERT_DATA
       065F  _INVERT_INT_DATA
       066A  _MIRROR
       0696  _REFRESH_LEDS
       0A04  _AUDIO_SYNC_CHECK
       0A3A  _SD_CLOCK_PHASE_CHECK
       0AC4  _PROCESS_AUDIO_INFORMATION
       0B1D  _ALTERA_SORT
       0DEA  _main
       10B8  _SHIFT_OUT
       10CB  _SHIFT_OUT_LEDS
       10FA  _READ_DIP_SWITCHES
       10FE  _PROCESS_DIP_SWITCHES
       115D  _SD_RESET
       119A  _VOLUME_Table
       11BF  _ALTERA_ALIGNMENT_CHECK
       1202  _adc_init
       120D  _AD_CONVERTER_RESULT
       1240  _AD_CONVERTER_SETUP
       126D  _ADDRESS_TABLE
       1351  _ALTERA_RESET
       135B  _write_data
       136C  _read_data
       137C  _read_data1
       138C  _read_data2
       139C  _ALTERA_read_write
       13BE  _ALTERA_read_write_data
       13D9  _init_SHARC
       13DB  _SHARC_RESET
       13E6  _READ_GS1559_STATUS
       13F2  _PROCESS_SDI_LOCK_STATUS
       140F  _PROCESS_HD_SD_CONTROL
       1417  _init_CS8416
       1445  _CS8416_write_ALL
       1456  _CS8416_write1
       1465  _CS8416_write2
       1474  _CS8416_write_data
       1485  _CS8416_read1
       1499  _CS8416_read2
       14AD  _CS8416_read_data
       14BD  _CS8416_READ_LOCK_ALL
       14D4  _RESET_CS8416
       1534  _PARAMETER_UPDATE
       168D  _DATA_SETUP
       1736  _CAN_TX_TIMER
       2006  _DASHBOARD_RESPONSE_SETUP
       488E  _SAVE_INFORMATION_EEPROM
       48AA  _RESTORE_INFORMATION_EEPROM
       48C9  _MESSAGE_CREATOR_WEBSITE_RESPONSE
       4910  _MESSAGE_CREATOR_WEBSITE
       4975  _MESSAGE_CREATOR_SUPPLIER_RESPONSE
       49BC  _MESSAGE_CREATOR_SUPPLIER
       4A21  _MESSAGE_CREATOR_PRODUCT_RESPONSE
       4A68  _MESSAGE_CREATOR_PRODUCT
       4ACD  _MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE
       4B20  _MESSAGE_CREATOR_SOFTWARE_REVISION
       4B85  _MESSAGE_CREATOR_NAME_RESPONSE
       4BCC  _MESSAGE_CREATOR_NAME
       4C31  _MESSAGE_CREATOR_PARAMETER_24
       4EE7  _MESSAGE_CREATOR_PARAMETER_22
       5051  _MESSAGE_CREATOR_PARAMETER_23
       51CC  _MESSAGE_CREATOR_PARAMETER_2D
       5231  _MESSAGE_CREATOR_PARAMETER_2F
       5296  _MESSAGE_CREATOR_PARAMETER_2F_RESPONSE
       53FB  _MESSAGE_CREATOR_PARAMETER_210
       556F  _MESSAGE_CREATOR_PARAMETER_214
       56B1  _MESSAGE_CREATOR_PARAMETER_215
       576C  _MESSAGE_CREATOR_PARAMETER_51
       57D2  _MESSAGE_CREATOR_PARAMETER_52
       5838  _MESSAGE_CREATOR_PARAMETER_52_RESPONSE
       587F  _MESSAGE_CREATOR_PARAMETER_615_715_RESPONSE
       58C6  _MESSAGE_CREATOR_PARAMETER_53
       592C  _MESSAGE_CREATOR_PARAMETER_54
       5992  _MESSAGE_CREATOR_PARAMETER_55
       59F7  _MESSAGE_CREATOR_PARAMETER_56
       5A5D  _MESSAGE_CREATOR_PARAMETER_57
       5AC7  _MESSAGE_CREATOR_PARAMETER_57_RESPONSE
       5B21  _MESSAGE_CREATOR_MENU_NAME1
       5B66  _MESSAGE_CREATOR_MENU_NAME2
       5BAC  _MESSAGE_CREATOR_MENU_NAME3
       5BF2  _MESSAGE_CREATOR_MENU_NAME4
       5C38  _MESSAGE_CREATOR_MENU_SET1
       5C7D  _MESSAGE_CREATOR_MENU_SET2
       5CC3  _MESSAGE_CREATOR_PARAMETER_41
       5D30  _MESSAGE_CREATOR_PARAMETER_42
       5D9D  _MESSAGE_CREATOR_PARAMETER_43
       5E0A  _MESSAGE_CREATOR_PARAMETER_71
       5ECB  _MESSAGE_CREATOR_PARAMETER_72
       5F8C  _MESSAGE_CREATOR_PARAMETER_73
       60C2  _MESSAGE_CREATOR_PARAMETER_74
       6210  _MESSAGE_CREATOR_PARAMETER_92
       6356  _MESSAGE_CREATOR_PARAMETER_75
       649C  _MESSAGE_CREATOR_PARAMETER_91
       65E2  _MESSAGE_CREATOR_PARAMETER_75_RESPONSE
       663A  _MESSAGE_CREATOR_PARAMETER_76
       66A3  _MESSAGE_CREATOR_PARAMETER_76_RESPONSE
       66FB  _MESSAGE_CREATOR_PARAMETER_77
       6764  _MESSAGE_CREATOR_PARAMETER_77_RESPONSE
       67BB  _MESSAGE_CREATOR_PARAMETER_7F
       68D3  _MESSAGE_CREATOR_PARAMETER_710
       69EB  _MESSAGE_CREATOR_PARAMETER_78
       6A54  _MESSAGE_CREATOR_PARAMETER_78_RESPONSE
       6AAA  _MESSAGE_CREATOR_PARAMETER_7C
       6B10  _MESSAGE_CREATOR_PARAMETER_7C_RESPONSE
       6B57  _MESSAGE_CREATOR_PARAMETER_7A
       6BBD  _MESSAGE_CREATOR_PARAMETER_7A_RESPONSE
       6C04  _MESSAGE_CREATOR_PARAMETER_7B
       6C6A  _MESSAGE_CREATOR_PARAMETER_7B_RESPONSE
       6CB1  _MESSAGE_CREATOR_PARAMETER_31
       6DCB  _MESSAGE_CREATOR_PARAMETER_32
       6EEF  _MESSAGE_CREATOR_PARAMETER_89
       6F58  _MESSAGE_CREATOR_PARAMETER_89_RESPONSE
       6FA7  _MESSAGE_CREATOR_PARAMETER_8A
       7010  _MESSAGE_CREATOR_PARAMETER_8A_RESPONSE
       705F  _init_CAT552
       7061  _CAT552_RESET
       706C  _RESET_DOLBY
       70AF  _DOLBY_DECODER_STATUS
       70BC  _DOLBY_CAT552_AUDIO_ERROR_CHECK
       7114  _timer0_init
       7122  _timer0_ovf_isr
       71BC  _timer1_init
       71DF  _timer1_ovf_isr
       72E2  _can_rx_isr
       7580  _CANRX
       7679  _getMessageCrc
       76A6  _getMessageCrc1
       76D3  _CANreset
       791B  _CANinit
       793C  _MultiFrameMessageTransmission
       7B89  _MultiFrameMessageTransmission1
       7D72  _CANTX
       7E78  _CANTX_BUFFER_CHECK
       7ED2  _MOB_ERROR_CHECKER
       7EF9  _STANDBY_MODE
       7EFF  _ENABLE_MODE
       7F1E  _CAN_FUNCTIONS
       7F41  _readFlashBytes
       7F67  _readFlashString
       7F9C  _copyConstString
       7FC1  _readSupplierName
       7FE8  _getSupplierName
       8001  _readHardwareType
       8016  _getHardwareType
       8027  _readProductType
       804C  _getProductType
       8065  _readSerialNumber
       807A  _getSerialNumber
       8091  _readMibBaseOid
       80A6  _getMibBaseOid
       80C6  _readProductName
       80E2  _getProductName
       80FB  _getCardDescriptor
       810B  _isSupportedUpgrade
       811E  _setBaseProductInfo
       8161  _eepromReadByte
       8168  __eepromWriteByte
       8170  _eepromWriteByte
       817E  push_arg4
       8180  push_arg2
       8183  div32u
       8185  mod32u
       8189  div32s
       818B  mod32s
       81B7  long_div_prolog
       81CA  long_div_epilog
       81DA  tst_R16_R19
       81DF  tst_R24_R27
       81E4  neg_R24_R27
       81ED  empy16s
       81FD  pop_xgset003C
       8202  pop_xgsetF0FC
       820D  push_xgsetF0FC
       820F  push_xgset30FC
       8211  push_xgset00FC
       8213  push_xgset003C
       8218  push_xgset300C
       821D  pop_xgset300C
       8222  push_xgsetF000
       8227  pop_xgsetF000
       822C  push_xgsetF00C
       8233  pop_xgsetF00C
       823A  push_xgset303C
       8241  pop_xgset303C
       8248  push_xgsetF03C
       8251  pop_xgsetF03C
       825A  neg32
       8263  lsl8
       8269  asgnblk
       8281  _cmemcpyx
       828D  _cstrlen
       829A  _cstrncpy
       82AE  _isprint
       82B8  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0169 =    361. bytes (rel,con,ram)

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
       0123  _paudio_groups_enabled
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
       0138  _aes1_src_bypass
       0139  _aes2_src_bypass
       013A  _restart_sent
       013B  _restore_start
       013C  _dolby_status_changed
       013D  _dialnorm_settings
       013E  _pdialnorm_settings
       013F  _ppcm_delay
       0140  _dolby_selector
       0141  _pdolby_selector
       0142  _save_settings
       0143  _line_number_MSB
       0144  _line_number_LSB
       0145  _max_programs
       0146  _parameter_change
       0147  _parameter_tx_complete
       0148  _parameter_refresh
       0149  _aes1_lock
       014A  _aes2_lock
       014B  _aes3_lock
       014C  _aes4_lock
       014D  _aes5_lock
       014E  _aes6_lock
       014F  _aes7_lock
       0150  _aes8_lock
       0151  _aes_lock1
       0152  _aes_lock2
       0153  _paes1_lock
       0154  _paes2_lock
       0155  _paes3_lock
       0156  _paes4_lock
       0157  _paes5_lock
       0158  _paes6_lock
       0159  _paes7_lock
       015A  _paes8_lock
       015B  _paes_lock1
       015C  _paes_lock2
       015D  _psdi_format
       015E  _frame_tx
       015F  _Dolby_decoder_functioning
       0160  _pDolby_decoder_functioning
       0161  _Dolby_card_status
       0162  _pDolby_card_status
       0163  _dolby_counter
       0165  _cat_error_counter
       0166  _cat552_map_error_flag
       0167  _cat552_error_flag
       0168  _Dolby_card_stable
       0169  _dolby_audio_cat_error
       016A  _dolby_audio_cat_error_counter
       016C  _dolby_error_check_complete
       016D  _dolby_audio_cat_not_error_counter
       016F  _destination_address
       0170  _message_type
       0171  _message_type_response
       0172  _length
       0173  _flags
       0174  _frame_count
       0175  _mob_temp
       0176  _allow_tx
       0177  _completed_CAN_tx
       0178  _command_response
       0179  _start_parameter_dump
       017A  _time_elasped
       017E  _timer_constant
       0182  _message_index
       0183  _MOB_test_buffer
       01E7  _MOB_test_index
       01E8  _MOB_read_buffer
       024C  _source_test_index
       024D  _canbus_status
       024E  _canbus_status_page_hold
       024F  _reboot_device
       0250  _upgrade_device
       0251  _pointer_index
       0252  _interrupt_counter
       0254  _dashboard_initializing
       0255  _tx_interrupt_counter
       0257  _can_data_rx
       0259  _dashboard_index
       025A  _MOB_error_counter
       025C  _dashboard_count
       025D  _MOB_buffer_free
       025E  _MOB_error
       025F  product.c:supplierName
       0261  product.c:productType
       0263  product.c:cardDescriptor
       0265  product.c:mibBaseOid
       0267  product.c:upgradesAllowed
       0268  product.c:ptabOk
       0269  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0269   07B8 =   1976. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0269  __bss_start
       0269  _vertical_sync_counter
       026A  _vertical_sync_received
       026B  _Emb_Astatus
       026D  _SD_Astatus_clock_phase
       026E  _Dolby_Astatus
       026F  _Audio_sync_flag
       0270  _aes4_chact
       0271  _aes3_chact
       0272  _aes2_chact
       0273  _aes1_chact
       0274  _calibration_data
       0275  _input_selected
       0276  _audio_status
       0277  _input
       0278  _sd_fifo_full
       0279  _group1_mux_detect
       027A  _sd_audio_stable
       027B  _dip_switches
       027C  _reset_counter
       027E  _ad_result_lower
       027F  _ad_result_upper
       0280  _altera_buffer_constant
       0282  _ALTERA_BUFFER_in
       043A  _ALTERA_BUFFER_out
       05F2  _dvb_asi
       05F3  _gs1559_locked
       05F4  _lock59
       05F5  _sdi_format
       05F6  _psmpte
       05F7  _sd_hd
       05F8  _smpte
       05F9  _rc_byp
       05FA  _Adata
       05FB  _Aformat
       05FC  _Astatus
       05FD  _p24_value
       061D  _p24_string_length_entries
       063D  _message_counter
       063F  _p24_entries
       065F  _Response57
       0663  _Response56
       0667  _Response55
       066B  _Response54
       066F  _Response53
       0673  _Response52
       0677  _Response51
       067B  _Current_Message_Parameter
       067F  _MenuSet2
       0683  _MenuSet1
       0687  _MenuSet
       068B  _Menu5OID
       068F  _Menu4OID
       0693  _Menu3OID
       0697  _Menu2OID
       069B  _Menu1OID
       069F  _Menu0OID
       06A3  _ParamOIDS
       06A7  _Current_Message
       07AB  _pframerate
       07AC  _pdolbye_config
       07AD  _plock625
       07AE  _plock525
       07AF  _plock60_5994
       07B0  _plock720
       07B1  _plock1080
       07B2  _pframe_rate_60
       07B3  _pframe_rate_50
       07B4  _phd
       07B5  _psd
       07B6  _pvanc_detected
       07B7  _dolby_card_active4_change
       07B8  _dolby_card_active3_change
       07B9  _dolby_card_active2_change
       07BA  _pdolby_card_active
       07BB  _dashboard_communications
       07BC  _dolby_selector_changed
       07BD  _aes2_output_status_change
       07BE  _aes1_output_status_change
       07BF  _paes2_src_bypass
       07C0  _paes1_src_bypass
       07C1  _raw_dolby_card_active
       07C2  _dolby_card_active
       07C3  _pcm_delay
       07C4  _dialnorm_change
       07C5  _audio_group_detect
       07C6  _framerate
       07C7  _dolbye_config
       07C8  _aes_volume_lower
       07C9  _aes_volume_upper
       07CA  _volume_lower
       07CB  _volume_upper
       07CC  _ext_aes1_compressed
       07CD  _ext_aes1_format
       07CE  _ext_aes2_compressed
       07CF  _ext_aes2_format
       07D0  _pframe_rate_25
       07D1  _frame_rate_25
       07D2  _pframe_rate_30
       07D3  _frame_rate_30
       07D4  _pframe_rate_24
       07D5  _frame_rate_24
       07D6  _phd_audio_clock
       07D7  _hd_audio_clock
       07D8  _aes8_compressed
       07D9  _aes7_compressed
       07DA  _aes6_compressed
       07DB  _aes5_compressed
       07DC  _aes4_compressed
       07DD  _aes3_compressed
       07DE  _aes2_compressed
       07DF  _aes1_compressed
       07E0  _aes8_format
       07E1  _aes7_format
       07E2  _aes6_format
       07E3  _aes5_format
       07E4  _aes4_format
       07E5  _aes3_format
       07E6  _aes2_format
       07E7  _aes1_format
       07E8  _pline_number_LSB
       07E9  _pline_number_MSB
       07EA  _vanc_detected
       07EB  _lock60_5994
       07EC  _lock625
       07ED  _lock525
       07EE  _lock720
       07EF  _lock1080
       07F0  _frame_rate_60
       07F1  _frame_rate_50
       07F2  _hd
       07F3  _sd
       07F4  _MOb_buffer
       08D5  _CANPAGE_temp
       08D6  _dashboard_counter_buffer
       099E  _canbus_status_buffer
       09AD  _message_test_buffer
       0A11  product.c:ptabHeader
       0A21  __bss_end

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
CAT552.o	[ CAT552.c ]
CAN.o	[ CAN.c ]
product.o	[ product.c ]
eeprom.o	[ eeprom.c ]
<library>	[ asave.s, div32.s, emul16s.s, gpop2.s, gpop5.s, gpush.s, gpushx.s, gpushy.s, gpushz.s, gpusha.s, gpushb.s ]
[ lneg.s, lsl8.s, struct.s, cmemcpyx.s, cstrlen.s, cstrncpy.s, isprint.s, ctype.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x30

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

