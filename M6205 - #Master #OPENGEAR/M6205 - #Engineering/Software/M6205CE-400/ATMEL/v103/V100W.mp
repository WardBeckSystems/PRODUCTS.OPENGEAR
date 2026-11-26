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
                            text   0AE2   FA6A =  64106. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0571  __start
       0571  __text_start
       0593  _exit
       0594  _wait
       059C  _port_init
       05B6  _watchdog_init
       05BB  _initialization
       05D2  _DATA_INITIALIZATION
       05DD  _HEX2STRING
       0641  _INVERT_DATA
       064D  _INVERT_INT_DATA
       0658  _MIRROR
       0684  _REFRESH_LEDS
       0989  _AUDIO_SYNC_CHECK
       09BF  _SD_CLOCK_PHASE_CHECK
       0A49  _PROCESS_AUDIO_INFORMATION
       0AA2  _ALTERA_SORT
       0D6B  _main
       10E8  _READ_DIP_SWITCHES
       10EC  _PROCESS_DIP_SWITCHES
       114B  _SD_RESET
       1188  _VOLUME_Table
       11AD  _ALTERA_ALIGNMENT_CHECK
       11F0  _adc_init
       11FB  _AD_CONVERTER_RESULT
       122E  _AD_CONVERTER_SETUP
       125B  _ADDRESS_TABLE
       133F  _ALTERA_RESET
       1349  _write_data
       135A  _read_data
       136A  _read_data1
       137A  _read_data2
       138A  _ALTERA_read_write
       13AC  _ALTERA_read_write_data
       13C7  _init_SHARC
       13C9  _SHARC_RESET
       13D4  _READ_GS1559_STATUS
       13E0  _PROCESS_SDI_LOCK_STATUS
       13FD  _PROCESS_HD_SD_CONTROL
       1405  _init_CS8416
       1433  _CS8416_write_ALL
       1444  _CS8416_write1
       1453  _CS8416_write2
       1462  _CS8416_write_data
       1473  _CS8416_read1
       1487  _CS8416_read2
       149B  _CS8416_read_data
       14AB  _CS8416_READ_LOCK_ALL
       14C2  _RESET_CS8416
       1522  _PARAMETER_UPDATE
       167B  _DATA_SETUP
       1724  _CAN_TX_TIMER
       1FF4  _DASHBOARD_RESPONSE_SETUP
       487C  _SAVE_INFORMATION_EEPROM
       4898  _RESTORE_INFORMATION_EEPROM
       48B7  _MESSAGE_CREATOR_WEBSITE_RESPONSE
       48FE  _MESSAGE_CREATOR_WEBSITE
       4963  _MESSAGE_CREATOR_SUPPLIER_RESPONSE
       49AA  _MESSAGE_CREATOR_SUPPLIER
       4A0F  _MESSAGE_CREATOR_PRODUCT_RESPONSE
       4A56  _MESSAGE_CREATOR_PRODUCT
       4ABB  _MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE
       4B0E  _MESSAGE_CREATOR_SOFTWARE_REVISION
       4B73  _MESSAGE_CREATOR_NAME_RESPONSE
       4BBA  _MESSAGE_CREATOR_NAME
       4C1F  _MESSAGE_CREATOR_PARAMETER_24
       4ED5  _MESSAGE_CREATOR_PARAMETER_22
       503F  _MESSAGE_CREATOR_PARAMETER_23
       51BA  _MESSAGE_CREATOR_PARAMETER_2D
       521F  _MESSAGE_CREATOR_PARAMETER_2F
       5284  _MESSAGE_CREATOR_PARAMETER_2F_RESPONSE
       53E9  _MESSAGE_CREATOR_PARAMETER_210
       555D  _MESSAGE_CREATOR_PARAMETER_214
       569F  _MESSAGE_CREATOR_PARAMETER_215
       575A  _MESSAGE_CREATOR_PARAMETER_51
       57C0  _MESSAGE_CREATOR_PARAMETER_52
       5826  _MESSAGE_CREATOR_PARAMETER_52_RESPONSE
       586D  _MESSAGE_CREATOR_PARAMETER_615_715_RESPONSE
       58B4  _MESSAGE_CREATOR_PARAMETER_53
       591A  _MESSAGE_CREATOR_PARAMETER_54
       5980  _MESSAGE_CREATOR_PARAMETER_55
       59E5  _MESSAGE_CREATOR_PARAMETER_56
       5A4B  _MESSAGE_CREATOR_PARAMETER_57
       5AB5  _MESSAGE_CREATOR_PARAMETER_57_RESPONSE
       5B0F  _MESSAGE_CREATOR_MENU_NAME1
       5B54  _MESSAGE_CREATOR_MENU_NAME2
       5B9A  _MESSAGE_CREATOR_MENU_NAME3
       5BE0  _MESSAGE_CREATOR_MENU_NAME4
       5C26  _MESSAGE_CREATOR_MENU_SET1
       5C6B  _MESSAGE_CREATOR_MENU_SET2
       5CB1  _MESSAGE_CREATOR_PARAMETER_41
       5D1E  _MESSAGE_CREATOR_PARAMETER_42
       5D8B  _MESSAGE_CREATOR_PARAMETER_43
       5DF8  _MESSAGE_CREATOR_PARAMETER_71
       5EB9  _MESSAGE_CREATOR_PARAMETER_72
       5F7A  _MESSAGE_CREATOR_PARAMETER_73
       60B0  _MESSAGE_CREATOR_PARAMETER_74
       61FE  _MESSAGE_CREATOR_PARAMETER_92
       6344  _MESSAGE_CREATOR_PARAMETER_75
       648A  _MESSAGE_CREATOR_PARAMETER_91
       65D0  _MESSAGE_CREATOR_PARAMETER_75_RESPONSE
       6628  _MESSAGE_CREATOR_PARAMETER_76
       6691  _MESSAGE_CREATOR_PARAMETER_76_RESPONSE
       66E9  _MESSAGE_CREATOR_PARAMETER_77
       6752  _MESSAGE_CREATOR_PARAMETER_77_RESPONSE
       67A9  _MESSAGE_CREATOR_PARAMETER_7F
       68C1  _MESSAGE_CREATOR_PARAMETER_710
       69D9  _MESSAGE_CREATOR_PARAMETER_78
       6A42  _MESSAGE_CREATOR_PARAMETER_78_RESPONSE
       6A98  _MESSAGE_CREATOR_PARAMETER_7C
       6AFE  _MESSAGE_CREATOR_PARAMETER_7C_RESPONSE
       6B45  _MESSAGE_CREATOR_PARAMETER_7A
       6BAB  _MESSAGE_CREATOR_PARAMETER_7A_RESPONSE
       6BF2  _MESSAGE_CREATOR_PARAMETER_7B
       6C58  _MESSAGE_CREATOR_PARAMETER_7B_RESPONSE
       6C9F  _MESSAGE_CREATOR_PARAMETER_31
       6DB9  _MESSAGE_CREATOR_PARAMETER_32
       6EDD  _MESSAGE_CREATOR_PARAMETER_89
       6F46  _MESSAGE_CREATOR_PARAMETER_89_RESPONSE
       6F95  _MESSAGE_CREATOR_PARAMETER_8A
       6FFE  _MESSAGE_CREATOR_PARAMETER_8A_RESPONSE
       704D  _init_CAT552
       704F  _CAT552_RESET
       705A  _RESET_DOLBY
       709D  _DOLBY_DECODER_STATUS
       70AA  _DOLBY_CAT552_AUDIO_ERROR_CHECK
       7102  _timer0_init
       7110  _timer0_ovf_isr
       71AA  _timer1_init
       71CD  _timer1_ovf_isr
       72D0  _can_rx_isr
       756E  _CANRX
       7667  _getMessageCrc
       7694  _getMessageCrc1
       76C1  _CANreset
       7909  _CANinit
       792A  _MultiFrameMessageTransmission
       7B77  _MultiFrameMessageTransmission1
       7D60  _CANTX
       7E66  _CANTX_BUFFER_CHECK
       7EC0  _MOB_ERROR_CHECKER
       7EE7  _STANDBY_MODE
       7EED  _ENABLE_MODE
       7F0C  _CAN_FUNCTIONS
       7F2F  _readFlashBytes
       7F55  _readFlashString
       7F8A  _copyConstString
       7FAF  _readSupplierName
       7FD6  _getSupplierName
       7FEF  _readHardwareType
       8004  _getHardwareType
       8015  _readProductType
       803A  _getProductType
       8053  _readSerialNumber
       8068  _getSerialNumber
       807F  _readMibBaseOid
       8094  _getMibBaseOid
       80B4  _readProductName
       80D0  _getProductName
       80E9  _getCardDescriptor
       80F9  _isSupportedUpgrade
       810C  _setBaseProductInfo
       814F  _eepromReadByte
       8156  __eepromWriteByte
       815E  _eepromWriteByte
       816C  push_arg4
       816E  push_arg2
       8171  div32u
       8173  mod32u
       8177  div32s
       8179  mod32s
       81A5  long_div_prolog
       81B8  long_div_epilog
       81C8  tst_R16_R19
       81CD  tst_R24_R27
       81D2  neg_R24_R27
       81DB  empy16s
       81EB  pop_xgset003C
       81F0  pop_xgsetF0FC
       81FB  push_xgsetF0FC
       81FD  push_xgset30FC
       81FF  push_xgset00FC
       8201  push_xgset003C
       8206  push_xgset300C
       820B  pop_xgset300C
       8210  push_xgsetF000
       8215  pop_xgsetF000
       821A  push_xgsetF00C
       8221  pop_xgsetF00C
       8228  push_xgset303C
       822F  pop_xgset303C
       8236  push_xgsetF03C
       823F  pop_xgsetF03C
       8248  neg32
       8251  lsl8
       8257  asgnblk
       826F  _cmemcpyx
       827B  _cstrlen
       8288  _cstrncpy
       829C  _isprint
       82A6  __text_end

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
                             bss   0269   07B7 =   1975. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0269  _vertical_sync_counter
       0269  __bss_start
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
       0277  _sd_fifo_full
       0278  _group1_mux_detect
       0279  _sd_audio_stable
       027A  _dip_switches
       027B  _reset_counter
       027D  _ad_result_lower
       027E  _ad_result_upper
       027F  _altera_buffer_constant
       0281  _ALTERA_BUFFER_in
       0439  _ALTERA_BUFFER_out
       05F1  _dvb_asi
       05F2  _gs1559_locked
       05F3  _lock59
       05F4  _sdi_format
       05F5  _psmpte
       05F6  _sd_hd
       05F7  _smpte
       05F8  _rc_byp
       05F9  _Adata
       05FA  _Aformat
       05FB  _Astatus
       05FC  _p24_value
       061C  _p24_string_length_entries
       063C  _message_counter
       063E  _p24_entries
       065E  _Response57
       0662  _Response56
       0666  _Response55
       066A  _Response54
       066E  _Response53
       0672  _Response52
       0676  _Response51
       067A  _Current_Message_Parameter
       067E  _MenuSet2
       0682  _MenuSet1
       0686  _MenuSet
       068A  _Menu5OID
       068E  _Menu4OID
       0692  _Menu3OID
       0696  _Menu2OID
       069A  _Menu1OID
       069E  _Menu0OID
       06A2  _ParamOIDS
       06A6  _Current_Message
       07AA  _pframerate
       07AB  _pdolbye_config
       07AC  _plock625
       07AD  _plock525
       07AE  _plock60_5994
       07AF  _plock720
       07B0  _plock1080
       07B1  _pframe_rate_60
       07B2  _pframe_rate_50
       07B3  _phd
       07B4  _psd
       07B5  _pvanc_detected
       07B6  _dolby_card_active4_change
       07B7  _dolby_card_active3_change
       07B8  _dolby_card_active2_change
       07B9  _pdolby_card_active
       07BA  _dashboard_communications
       07BB  _dolby_selector_changed
       07BC  _aes2_output_status_change
       07BD  _aes1_output_status_change
       07BE  _paes2_src_bypass
       07BF  _paes1_src_bypass
       07C0  _raw_dolby_card_active
       07C1  _dolby_card_active
       07C2  _pcm_delay
       07C3  _dialnorm_change
       07C4  _audio_group_detect
       07C5  _framerate
       07C6  _dolbye_config
       07C7  _aes_volume_lower
       07C8  _aes_volume_upper
       07C9  _volume_lower
       07CA  _volume_upper
       07CB  _ext_aes1_compressed
       07CC  _ext_aes1_format
       07CD  _ext_aes2_compressed
       07CE  _ext_aes2_format
       07CF  _pframe_rate_25
       07D0  _frame_rate_25
       07D1  _pframe_rate_30
       07D2  _frame_rate_30
       07D3  _pframe_rate_24
       07D4  _frame_rate_24
       07D5  _phd_audio_clock
       07D6  _hd_audio_clock
       07D7  _aes8_compressed
       07D8  _aes7_compressed
       07D9  _aes6_compressed
       07DA  _aes5_compressed
       07DB  _aes4_compressed
       07DC  _aes3_compressed
       07DD  _aes2_compressed
       07DE  _aes1_compressed
       07DF  _aes8_format
       07E0  _aes7_format
       07E1  _aes6_format
       07E2  _aes5_format
       07E3  _aes4_format
       07E4  _aes3_format
       07E5  _aes2_format
       07E6  _aes1_format
       07E7  _pline_number_LSB
       07E8  _pline_number_MSB
       07E9  _vanc_detected
       07EA  _lock60_5994
       07EB  _lock625
       07EC  _lock525
       07ED  _lock720
       07EE  _lock1080
       07EF  _frame_rate_60
       07F0  _frame_rate_50
       07F1  _hd
       07F2  _sd
       07F3  _MOb_buffer
       08D4  _CANPAGE_temp
       08D5  _dashboard_counter_buffer
       099D  _canbus_status_buffer
       09AC  _message_test_buffer
       0A10  product.c:ptabHeader
       0A20  __bss_end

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

