NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                        func_lit   0094   0036 =     54. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0094  __func_lit_start
       00CA  __func_lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             lit   00CA   08BD =   2237. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       00CA  _Menu0OID_Message
       00CA  __lit_start
       00DC  _Menu2OID_Message
       00E8  _Menu3OID_Message
       00F6  _Menu4OID_Message
       010C  _Menu5OID_Message
       0124  _Menu1OID_Message
       013E  _ParamOIDS_Message
       0681  _crcTable
       0886  __ctype
       0987  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   0987   0167 =    359. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0987  __idata_start
       0AEE  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0AEE   F648 =  63048. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0577  __start
       0577  __text_start
       0599  _exit
       059A  _wait
       05A2  _port_init
       05BC  _watchdog_init
       05C1  _initialization
       05D8  _DATA_INITIALIZATION
       05E3  _HEX2STRING
       0647  _INVERT_DATA
       0653  _INVERT_INT_DATA
       065E  _MIRROR
       068A  _REFRESH_LEDS
       098F  _AUDIO_SYNC_CHECK
       09C5  _SD_CLOCK_PHASE_CHECK
       0A4F  _PROCESS_AUDIO_INFORMATION
       0AA8  _ALTERA_SORT
       0D75  _main
       1036  _READ_DIP_SWITCHES
       103A  _PROCESS_DIP_SWITCHES
       1099  _SD_RESET
       10D6  _VOLUME_Table
       10FB  _ALTERA_ALIGNMENT_CHECK
       113E  _adc_init
       1149  _AD_CONVERTER_RESULT
       117C  _AD_CONVERTER_SETUP
       11A9  _ADDRESS_TABLE
       128D  _ALTERA_RESET
       1297  _write_data
       12A8  _read_data
       12B8  _read_data1
       12C8  _read_data2
       12D8  _ALTERA_read_write
       12FA  _ALTERA_read_write_data
       1315  _init_SHARC
       1317  _SHARC_RESET
       1322  _READ_GS1559_STATUS
       132E  _PROCESS_SDI_LOCK_STATUS
       134B  _PROCESS_HD_SD_CONTROL
       1353  _init_CS8416
       1381  _CS8416_write_ALL
       1392  _CS8416_write1
       13A1  _CS8416_write2
       13B0  _CS8416_write_data
       13C1  _CS8416_read1
       13D5  _CS8416_read2
       13E9  _CS8416_read_data
       13F9  _CS8416_READ_LOCK_ALL
       1410  _RESET_CS8416
       1470  _PARAMETER_UPDATE
       164C  _DATA_SETUP
       16F5  _CAN_TX_TIMER
       1FC5  _DASHBOARD_RESPONSE_SETUP
       467B  _SAVE_INFORMATION_EEPROM
       4697  _RESTORE_INFORMATION_EEPROM
       46B6  _MESSAGE_CREATOR_WEBSITE_RESPONSE
       46FD  _MESSAGE_CREATOR_WEBSITE
       4762  _MESSAGE_CREATOR_SUPPLIER_RESPONSE
       47A9  _MESSAGE_CREATOR_SUPPLIER
       480E  _MESSAGE_CREATOR_PRODUCT_RESPONSE
       4855  _MESSAGE_CREATOR_PRODUCT
       48BA  _MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE
       490D  _MESSAGE_CREATOR_SOFTWARE_REVISION
       4972  _MESSAGE_CREATOR_NAME_RESPONSE
       49B9  _MESSAGE_CREATOR_NAME
       4A1E  _MESSAGE_CREATOR_PARAMETER_24
       4CD4  _MESSAGE_CREATOR_PARAMETER_22
       4E3E  _MESSAGE_CREATOR_PARAMETER_23
       4FB9  _MESSAGE_CREATOR_PARAMETER_2D
       501E  _MESSAGE_CREATOR_PARAMETER_2F
       5083  _MESSAGE_CREATOR_PARAMETER_2F_RESPONSE
       51E8  _MESSAGE_CREATOR_PARAMETER_210
       535C  _MESSAGE_CREATOR_PARAMETER_214
       549E  _MESSAGE_CREATOR_PARAMETER_215
       5559  _MESSAGE_CREATOR_PARAMETER_51
       55BF  _MESSAGE_CREATOR_PARAMETER_52
       5625  _MESSAGE_CREATOR_PARAMETER_52_RESPONSE
       566C  _MESSAGE_CREATOR_PARAMETER_615_715_RESPONSE
       56B3  _MESSAGE_CREATOR_PARAMETER_53
       5719  _MESSAGE_CREATOR_PARAMETER_54
       577F  _MESSAGE_CREATOR_PARAMETER_55
       57E4  _MESSAGE_CREATOR_PARAMETER_56
       584A  _MESSAGE_CREATOR_PARAMETER_57
       58B4  _MESSAGE_CREATOR_PARAMETER_57_RESPONSE
       590E  _MESSAGE_CREATOR_MENU_NAME1
       5953  _MESSAGE_CREATOR_MENU_NAME2
       5999  _MESSAGE_CREATOR_MENU_NAME3
       59DF  _MESSAGE_CREATOR_MENU_NAME4
       5A25  _MESSAGE_CREATOR_MENU_SET1
       5A6A  _MESSAGE_CREATOR_MENU_SET2
       5AB0  _MESSAGE_CREATOR_PARAMETER_41
       5B1D  _MESSAGE_CREATOR_PARAMETER_42
       5B8A  _MESSAGE_CREATOR_PARAMETER_43
       5BF7  _MESSAGE_CREATOR_PARAMETER_71
       5CB8  _MESSAGE_CREATOR_PARAMETER_72
       5D79  _MESSAGE_CREATOR_PARAMETER_73
       5EAF  _MESSAGE_CREATOR_PARAMETER_74
       5FFD  _MESSAGE_CREATOR_PARAMETER_92
       6143  _MESSAGE_CREATOR_PARAMETER_75
       6289  _MESSAGE_CREATOR_PARAMETER_91
       63CF  _MESSAGE_CREATOR_PARAMETER_75_RESPONSE
       6427  _MESSAGE_CREATOR_PARAMETER_76
       6490  _MESSAGE_CREATOR_PARAMETER_76_RESPONSE
       64E8  _MESSAGE_CREATOR_PARAMETER_77
       6551  _MESSAGE_CREATOR_PARAMETER_77_RESPONSE
       65A8  _MESSAGE_CREATOR_PARAMETER_7F
       66C0  _MESSAGE_CREATOR_PARAMETER_710
       67D8  _MESSAGE_CREATOR_PARAMETER_78
       6841  _MESSAGE_CREATOR_PARAMETER_78_RESPONSE
       6897  _MESSAGE_CREATOR_PARAMETER_7C
       68FD  _MESSAGE_CREATOR_PARAMETER_7C_RESPONSE
       6944  _MESSAGE_CREATOR_PARAMETER_7A
       69AA  _MESSAGE_CREATOR_PARAMETER_7A_RESPONSE
       69F1  _MESSAGE_CREATOR_PARAMETER_7B
       6A57  _MESSAGE_CREATOR_PARAMETER_7B_RESPONSE
       6A9E  _MESSAGE_CREATOR_PARAMETER_31
       6BB8  _MESSAGE_CREATOR_PARAMETER_32
       6CDC  _MESSAGE_CREATOR_PARAMETER_89
       6D45  _MESSAGE_CREATOR_PARAMETER_89_RESPONSE
       6D94  _MESSAGE_CREATOR_PARAMETER_8A
       6DFD  _MESSAGE_CREATOR_PARAMETER_8A_RESPONSE
       6E4C  _init_CAT552
       6E4E  _CAT552_RESET
       6E59  _RESET_DOLBY
       6E9C  _DOLBY_DECODER_STATUS
       6EA9  _DOLBY_CAT552_AUDIO_ERROR_CHECK
       6F01  _timer0_init
       6F0F  _timer0_ovf_isr
       6FA9  _timer1_init
       6FCC  _timer1_ovf_isr
       70C5  _can_rx_isr
       7363  _CANRX
       745C  _getMessageCrc
       7489  _getMessageCrc1
       74B6  _CANreset
       76FE  _CANinit
       771F  _MultiFrameMessageTransmission
       796C  _MultiFrameMessageTransmission1
       7B55  _CANTX
       7C5B  _CANTX_BUFFER_CHECK
       7CB5  _MOB_ERROR_CHECKER
       7CDC  _STANDBY_MODE
       7CE2  _ENABLE_MODE
       7D01  _CAN_FUNCTIONS
       7D24  _readFlashBytes
       7D4A  _readFlashString
       7D7F  _copyConstString
       7DA4  _readSupplierName
       7DCB  _getSupplierName
       7DE4  _readHardwareType
       7DF9  _getHardwareType
       7E0A  _readProductType
       7E2F  _getProductType
       7E48  _readSerialNumber
       7E5D  _getSerialNumber
       7E74  _readMibBaseOid
       7E89  _getMibBaseOid
       7EA9  _readProductName
       7EC5  _getProductName
       7EDE  _getCardDescriptor
       7EEE  _isSupportedUpgrade
       7F01  _setBaseProductInfo
       7F44  _eepromReadByte
       7F4B  __eepromWriteByte
       7F53  _eepromWriteByte
       7F61  push_arg4
       7F63  push_arg2
       7F66  div32u
       7F68  mod32u
       7F6C  div32s
       7F6E  mod32s
       7F9A  long_div_prolog
       7FAD  long_div_epilog
       7FBD  tst_R16_R19
       7FC2  tst_R24_R27
       7FC7  neg_R24_R27
       7FD0  empy16s
       7FE0  pop_xgset003C
       7FE5  pop_xgsetF0FC
       7FF0  push_xgsetF0FC
       7FF2  push_xgset30FC
       7FF4  push_xgset00FC
       7FF6  push_xgset003C
       7FFB  push_xgset300C
       8000  pop_xgset300C
       8005  push_xgsetF000
       800A  pop_xgsetF000
       800F  push_xgsetF00C
       8016  pop_xgsetF00C
       801D  push_xgset303C
       8024  pop_xgset303C
       802B  push_xgsetF03C
       8034  pop_xgsetF03C
       803D  neg32
       8046  lsl8
       804C  asgnblk
       8064  _cmemcpyx
       8070  _cstrlen
       807D  _cstrncpy
       8091  _isprint
       809B  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0167 =    359. bytes (rel,con,ram)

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
       013D  _pdialnorm_settings
       013E  _ppcm_delay
       013F  _pdolby_selector
       0140  _save_settings
       0141  _line_number_MSB
       0142  _line_number_LSB
       0143  _max_programs
       0144  _parameter_change
       0145  _parameter_tx_complete
       0146  _parameter_refresh
       0147  _aes1_lock
       0148  _aes2_lock
       0149  _aes3_lock
       014A  _aes4_lock
       014B  _aes5_lock
       014C  _aes6_lock
       014D  _aes7_lock
       014E  _aes8_lock
       014F  _aes_lock1
       0150  _aes_lock2
       0151  _paes1_lock
       0152  _paes2_lock
       0153  _paes3_lock
       0154  _paes4_lock
       0155  _paes5_lock
       0156  _paes6_lock
       0157  _paes7_lock
       0158  _paes8_lock
       0159  _paes_lock1
       015A  _paes_lock2
       015B  _psdi_format
       015C  _frame_tx
       015D  _Dolby_decoder_functioning
       015E  _pDolby_decoder_functioning
       015F  _Dolby_card_status
       0160  _pDolby_card_status
       0161  _dolby_counter
       0163  _cat_error_counter
       0164  _cat552_map_error_flag
       0165  _cat552_error_flag
       0166  _Dolby_card_stable
       0167  _dolby_audio_cat_error
       0168  _dolby_audio_cat_error_counter
       016A  _dolby_error_check_complete
       016B  _dolby_audio_cat_not_error_counter
       016D  _destination_address
       016E  _message_type
       016F  _message_type_response
       0170  _length
       0171  _flags
       0172  _frame_count
       0173  _mob_temp
       0174  _allow_tx
       0175  _completed_CAN_tx
       0176  _command_response
       0177  _start_parameter_dump
       0178  _time_elasped
       017C  _timer_constant
       0180  _message_index
       0181  _MOB_test_buffer
       01E5  _MOB_test_index
       01E6  _MOB_read_buffer
       024A  _source_test_index
       024B  _canbus_status
       024C  _canbus_status_page_hold
       024D  _reboot_device
       024E  _upgrade_device
       024F  _pointer_index
       0250  _interrupt_counter
       0252  _dashboard_initializing
       0253  _tx_interrupt_counter
       0255  _can_data_rx
       0257  _dashboard_index
       0258  _MOB_error_counter
       025A  _dashboard_count
       025B  _MOB_buffer_free
       025C  _MOB_error
       025D  product.c:supplierName
       025F  product.c:productType
       0261  product.c:cardDescriptor
       0263  product.c:mibBaseOid
       0265  product.c:upgradesAllowed
       0266  product.c:ptabOk
       0267  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0267   07B9 =   1977. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0267  _vertical_sync_counter
       0267  __bss_start
       0268  _vertical_sync_received
       0269  _Emb_Astatus
       026B  _SD_Astatus_clock_phase
       026C  _Dolby_Astatus
       026D  _Audio_sync_flag
       026E  _aes4_chact
       026F  _aes3_chact
       0270  _aes2_chact
       0271  _aes1_chact
       0272  _calibration_data
       0273  _input_selected
       0274  _audio_status
       0275  _sd_fifo_full
       0276  _group1_mux_detect
       0277  _sd_audio_stable
       0278  _dip_switches
       0279  _reset_counter
       027B  _ad_result_lower
       027C  _ad_result_upper
       027D  _altera_buffer_constant
       027F  _ALTERA_BUFFER_in
       0437  _ALTERA_BUFFER_out
       05EF  _dvb_asi
       05F0  _gs1559_locked
       05F1  _lock59
       05F2  _sdi_format
       05F3  _psmpte
       05F4  _sd_hd
       05F5  _smpte
       05F6  _rc_byp
       05F7  _Adata
       05F8  _Aformat
       05F9  _Astatus
       05FA  _p24_value
       061A  _p24_string_length_entries
       063A  _message_counter
       063C  _p24_entries
       065C  _Response57
       0660  _Response56
       0664  _Response55
       0668  _Response54
       066C  _Response53
       0670  _Response52
       0674  _Response51
       0678  _Current_Message_Parameter
       067C  _MenuSet2
       0680  _MenuSet1
       0684  _MenuSet
       0688  _Menu5OID
       068C  _Menu4OID
       0690  _Menu3OID
       0694  _Menu2OID
       0698  _Menu1OID
       069C  _Menu0OID
       06A0  _ParamOIDS
       06A4  _Current_Message
       07A8  _pframerate
       07A9  _pdolbye_config
       07AA  _plock625
       07AB  _plock525
       07AC  _plock60_5994
       07AD  _plock720
       07AE  _plock1080
       07AF  _pframe_rate_60
       07B0  _pframe_rate_50
       07B1  _phd
       07B2  _psd
       07B3  _pvanc_detected
       07B4  _dolby_card_active4_change
       07B5  _dolby_card_active3_change
       07B6  _dolby_card_active2_change
       07B7  _pdolby_card_active
       07B8  _dashboard_communications
       07B9  _dolby_selector_changed
       07BA  _aes2_output_status_change
       07BB  _aes1_output_status_change
       07BC  _paes2_src_bypass
       07BD  _paes1_src_bypass
       07BE  _raw_dolby_card_active
       07BF  _dolby_selector
       07C0  _dolby_card_active
       07C1  _pcm_delay
       07C2  _dialnorm_change
       07C3  _audio_group_detect
       07C4  _framerate
       07C5  _dolbye_config
       07C6  _aes_volume_lower
       07C7  _aes_volume_upper
       07C8  _volume_lower
       07C9  _volume_upper
       07CA  _ext_aes1_compressed
       07CB  _ext_aes1_format
       07CC  _ext_aes2_compressed
       07CD  _ext_aes2_format
       07CE  _pframe_rate_25
       07CF  _frame_rate_25
       07D0  _pframe_rate_30
       07D1  _frame_rate_30
       07D2  _pframe_rate_24
       07D3  _frame_rate_24
       07D4  _phd_audio_clock
       07D5  _hd_audio_clock
       07D6  _aes8_compressed
       07D7  _aes7_compressed
       07D8  _aes6_compressed
       07D9  _aes5_compressed
       07DA  _aes4_compressed
       07DB  _aes3_compressed
       07DC  _aes2_compressed
       07DD  _aes1_compressed
       07DE  _aes8_format
       07DF  _aes7_format
       07E0  _aes6_format
       07E1  _aes5_format
       07E2  _aes4_format
       07E3  _aes3_format
       07E4  _aes2_format
       07E5  _aes1_format
       07E6  _pline_number_LSB
       07E7  _pline_number_MSB
       07E8  _vanc_detected
       07E9  _lock60_5994
       07EA  _lock625
       07EB  _lock525
       07EC  _lock720
       07ED  _lock1080
       07EE  _frame_rate_60
       07EF  _frame_rate_50
       07F0  _hd
       07F1  _sd
       07F2  _dialnorm_settings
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
hwstk_size = 0x3c

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

