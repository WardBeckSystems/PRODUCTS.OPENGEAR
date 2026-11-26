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
                             lit   011A   0910 =   2320. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       011A  _Menu0OID_Message
       011A  __lit_start
       012C  _Menu2OID_Message
       0134  _Menu4OID_Message
       013C  _Menu5OID_Message
       0146  _Menu1OID_Message
       0154  _ParamOIDS_Message
       018E  _Response51_Message
       019B  _Response52_Message
       01AA  _Response53_Message
       01B6  _Response54_Message
       0724  _crcTable
       0929  __ctype
       0A2A  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   0A2A   00FD =    253. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0A2A  __idata_start
       0B27  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0B28   EE00 =  60928. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0594  __start
       0594  __text_start
       05B6  _exit
       05B7  _wait
       05BF  _port_init
       05D9  _watchdog_init
       05DE  _initialization
       05F5  _DATA_INITIALIZATION
       0600  _HEX2STRING
       0664  _INVERT_DATA
       0670  _INVERT_INT_DATA
       067B  _MIRROR
       06A7  _REFRESH_LEDS
       09AC  _AUDIO_SYNC_CHECK
       09E2  _SD_CLOCK_PHASE_CHECK
       0A6C  _PROCESS_AUDIO_INFORMATION
       0AC5  _ALTERA_SORT
       0D7C  _main
       0FAD  _READ_DIP_SWITCHES
       0FB1  _PROCESS_DIP_SWITCHES
       1000  _SD_RESET
       103A  _VOLUME_Table
       105F  _ALTERA_ALIGNMENT_CHECK
       10A2  _adc_init
       10AD  _AD_CONVERTER_RESULT
       10E0  _AD_CONVERTER_SETUP
       110D  _ADDRESS_TABLE
       11F1  _ALTERA_RESET
       11FB  _write_data
       120C  _read_data
       121C  _read_data1
       122C  _read_data2
       123C  _ALTERA_read_write
       125E  _ALTERA_read_write_data
       1279  _init_SHARC
       127B  _SHARC_RESET
       1286  _READ_GS1559_STATUS
       1292  _PROCESS_SDI_LOCK_STATUS
       12AF  _PROCESS_HD_SD_CONTROL
       12B7  _init_CS8416
       12E5  _CS8416_write_ALL
       12F6  _CS8416_write1
       1305  _CS8416_write2
       1314  _CS8416_write_data
       1325  _CS8416_read1
       1339  _CS8416_read2
       134D  _CS8416_read_data
       135D  _CS8416_READ_LOCK_ALL
       1374  _RESET_CS8416
       13D4  _PARAMETER_UPDATE
       158E  _DATA_SETUP
       164D  _CAN_TX_TIMER
       1C8C  _DASHBOARD_RESPONSE_SETUP
       411E  _MESSAGE_CREATOR_WEBSITE_RESPONSE
       4165  _MESSAGE_CREATOR_WEBSITE
       41CA  _MESSAGE_CREATOR_SUPPLIER_RESPONSE
       4211  _MESSAGE_CREATOR_SUPPLIER
       4276  _MESSAGE_CREATOR_PRODUCT_RESPONSE
       42BD  _MESSAGE_CREATOR_PRODUCT
       4322  _MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE
       4375  _MESSAGE_CREATOR_SOFTWARE_REVISION
       43DA  _MESSAGE_CREATOR_NAME_RESPONSE
       4421  _MESSAGE_CREATOR_NAME
       4486  _MESSAGE_CREATOR_PARAMETER_24
       473C  _MESSAGE_CREATOR_PARAMETER_22
       48A6  _MESSAGE_CREATOR_PARAMETER_23
       4A21  _MESSAGE_CREATOR_PARAMETER_2D
       4A86  _MESSAGE_CREATOR_PARAMETER_2D_RESPONSE
       4C04  _MESSAGE_CREATOR_PARAMETER_2E
       4CBF  _MESSAGE_CREATOR_PARAMETER_2F
       4D24  _MESSAGE_CREATOR_PARAMETER_2F_RESPONSE
       4E8B  _MESSAGE_CREATOR_PARAMETER_210
       4FFF  _MESSAGE_CREATOR_PARAMETER_214
       5141  _MESSAGE_CREATOR_PARAMETER_215
       51FC  _MESSAGE_CREATOR_PARAMETER_51
       5262  _MESSAGE_CREATOR_PARAMETER_52
       52C8  _MESSAGE_CREATOR_PARAMETER_52_RESPONSE
       530F  _MESSAGE_CREATOR_PARAMETER_615_715_RESPONSE
       5356  _MESSAGE_CREATOR_PARAMETER_53
       53BC  _MESSAGE_CREATOR_PARAMETER_54
       5422  _MESSAGE_CREATOR_PARAMETER_55
       5487  _MESSAGE_CREATOR_PARAMETER_56
       54ED  _MESSAGE_CREATOR_PARAMETER_57
       5557  _MESSAGE_CREATOR_PARAMETER_57_RESPONSE
       55B1  _MESSAGE_CREATOR_MENU_NAME1
       55F6  _MESSAGE_CREATOR_MENU_NAME2
       563C  _MESSAGE_CREATOR_MENU_NAME3
       5682  _MESSAGE_CREATOR_MENU_NAME4
       56C8  _MESSAGE_CREATOR_MENU_SET1
       570D  _MESSAGE_CREATOR_MENU_SET2
       5753  _MESSAGE_CREATOR_PARAMETER_41
       57C0  _MESSAGE_CREATOR_PARAMETER_42
       582D  _MESSAGE_CREATOR_PARAMETER_43
       589A  _MESSAGE_CREATOR_PARAMETER_71
       595B  _MESSAGE_CREATOR_PARAMETER_72
       5A1C  _MESSAGE_CREATOR_PARAMETER_73
       5B52  _MESSAGE_CREATOR_PARAMETER_74
       5C88  _MESSAGE_CREATOR_PARAMETER_75
       5E53  _MESSAGE_CREATOR_PARAMETER_75_RESPONSE
       5EAB  _MESSAGE_CREATOR_PARAMETER_76
       5F14  _MESSAGE_CREATOR_PARAMETER_76_RESPONSE
       5F6C  _MESSAGE_CREATOR_PARAMETER_77
       5FD5  _MESSAGE_CREATOR_PARAMETER_77_RESPONSE
       602C  _MESSAGE_CREATOR_PARAMETER_7F
       6144  _MESSAGE_CREATOR_PARAMETER_710
       625C  _MESSAGE_CREATOR_PARAMETER_78
       62C5  _MESSAGE_CREATOR_PARAMETER_78_RESPONSE
       631B  _MESSAGE_CREATOR_PARAMETER_7C
       6381  _MESSAGE_CREATOR_PARAMETER_7C_RESPONSE
       63C8  _MESSAGE_CREATOR_PARAMETER_7A
       642E  _MESSAGE_CREATOR_PARAMETER_7A_RESPONSE
       6475  _MESSAGE_CREATOR_PARAMETER_7B
       64DB  _MESSAGE_CREATOR_PARAMETER_7B_RESPONSE
       6522  _MESSAGE_CREATOR_PARAMETER_31
       663C  _MESSAGE_CREATOR_PARAMETER_32
       6760  _SAVE_INFORMATION_EEPROM
       6767  _RESTORE_INFORMATION_EEPROM
       6770  _MESSAGE_CREATOR_PARAMETER_89
       67D9  _MESSAGE_CREATOR_PARAMETER_89_RESPONSE
       6828  _MESSAGE_CREATOR_PARAMETER_8A
       6891  _MESSAGE_CREATOR_PARAMETER_8A_RESPONSE
       68E0  _timer0_init
       68EE  _timer0_ovf_isr
       6988  _timer1_init
       69A9  _STARTUP_TIME
       6A57  _HEARTBEAT_TIME
       6A65  _DASHBOARD_TIME
       6A73  _REFRESH_TIME
       6B23  _timer1_ovf_isr
       6C10  _can_rx_isr
       6EAE  _CANRX
       6FC0  _getMessageCrc
       6FED  _getMessageCrc1
       701A  _CANreset
       7262  _CAN_setup
       7268  _CANinit
       7286  _MultiFrameMessageTransmission
       74D3  _MultiFrameMessageTransmission1
       76BC  _CANTX
       77AF  _CANTX_BUFFER_CHECK
       7809  _MOB_ERROR_CHECKER
       7830  _STANDBY_MODE
       7836  _ENABLE_MODE
       7855  _CAN_FUNCTIONS
       7878  _init_CAT552
       787A  _CAT552_RESET
       7885  _RESET_DOLBY
       78C8  _DOLBY_DECODER_STATUS
       78D5  _DOLBY_CAT552_AUDIO_ERROR_CHECK
       792D  _readFlashBytes
       7953  _readFlashString
       7988  _copyConstString
       79AD  _readSupplierName
       79D4  _getSupplierName
       79ED  _readHardwareType
       7A02  _getHardwareType
       7A13  _readProductType
       7A38  _getProductType
       7A51  _readSerialNumber
       7A66  _getSerialNumber
       7A7D  _readMibBaseOid
       7A92  _getMibBaseOid
       7AB2  _readProductName
       7ACE  _getProductName
       7AE7  _getCardDescriptor
       7AF7  _isSupportedUpgrade
       7B0A  _setBaseProductInfo
       7B4D  _eepromReadByte
       7B54  __eepromWriteByte
       7B5C  _eepromWriteByte
       7B6A  push_arg4
       7B6C  push_arg2
       7B6F  div32u
       7B71  mod32u
       7B75  div32s
       7B77  mod32s
       7BA3  long_div_prolog
       7BB6  long_div_epilog
       7BC6  tst_R16_R19
       7BCB  tst_R24_R27
       7BD0  neg_R24_R27
       7BD9  pop_xgset003C
       7BDE  pop_xgsetF0FC
       7BE9  push_xgsetF0FC
       7BEB  push_xgset30FC
       7BED  push_xgset00FC
       7BEF  push_xgset003C
       7BF4  push_xgset300C
       7BF9  pop_xgset300C
       7BFE  push_xgsetF000
       7C03  pop_xgsetF000
       7C08  push_xgsetF00C
       7C0F  pop_xgsetF00C
       7C16  push_xgset303C
       7C1D  pop_xgset303C
       7C24  push_xgsetF03C
       7C2D  pop_xgsetF03C
       7C36  neg32
       7C3F  lsl8
       7C45  asgnblk
       7C5D  _cmemcpyx
       7C69  _cstrlen
       7C76  _cstrncpy
       7C8A  _isprint
       7C94  __text_end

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
       0118  _boundary_error_counter
       0119  _reset_enable
       011A  _error_checker
       011C  _error_counter_constant
       011E  _error0
       011F  _sd_reset_only
       0120  _dip_switch_enabled
       0121  _sd_audio_stable_counter
       0122  _audio_groups_enabled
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
       0130  _x
       0131  _dashboard_enabled
       0132  _create_message
       0133  _no_more_programs
       0134  _datarate_count
       0135  _program_count
       0136  _sdi_change
       0137  _aes1_src_bypass
       0138  _aes2_src_bypass
       0139  _pdialnorm_settings
       013A  _ppcm_delay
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
                             bss   01FD   0785 =   1925. bytes (rel,con,ram)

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
       020D  _sd_audio_stable
       020E  _dip_switches
       020F  _reset_counter
       0211  _ad_result_lower
       0212  _ad_result_upper
       0213  _altera_buffer_constant
       0215  _ALTERA_BUFFER_in
       03CD  _ALTERA_BUFFER_out
       0585  _dvb_asi
       0586  _gs1559_locked
       0587  _lock59
       0588  _sdi_format
       0589  _psmpte
       058A  _sd_hd
       058B  _smpte
       058C  _rc_byp
       058D  _Adata
       058E  _Aformat
       058F  _Astatus
       0590  _p24_value
       05B0  _p24_string_length_entries
       05D0  _message_counter
       05D2  _p24_entries
       05F2  _Response57
       05F6  _Response56
       05FA  _Response55
       05FE  _Response54
       0602  _Response53
       0606  _Response52
       060A  _Response51
       060E  _Current_Message_Parameter
       0612  _MenuSet2
       0616  _MenuSet1
       061A  _MenuSet
       061E  _Menu5OID
       0622  _Menu4OID
       0626  _Menu3OID
       062A  _Menu2OID
       062E  _Menu1OID
       0632  _Menu0OID
       0636  _ParamOIDS
       063A  _Current_Message
       073E  _pframerate
       073F  _pdolbye_config
       0740  _plock625
       0741  _plock525
       0742  _plock60_5994
       0743  _plock720
       0744  _plock1080
       0745  _pframe_rate_60
       0746  _pframe_rate_50
       0747  _phd
       0748  _psd
       0749  _pvanc_detected
       074A  _dolby_card_active4_change
       074B  _dolby_card_active3_change
       074C  _dolby_card_active2_change
       074D  _pdolby_card_active
       074E  _dashboard_communications
       074F  _aes2_output_status_change
       0750  _aes1_output_status_change
       0751  _paes2_src_bypass
       0752  _paes1_src_bypass
       0753  _raw_dolby_card_active
       0754  _dolby_card_active
       0755  _pcm_delay
       0756  _dialnorm_change
       0757  _audio_group_detect
       0758  _framerate
       0759  _dolbye_config
       075A  _aes_volume_lower
       075B  _aes_volume_upper
       075C  _volume_lower
       075D  _volume_upper
       075E  _ext_aes1_compressed
       075F  _ext_aes1_format
       0760  _ext_aes2_compressed
       0761  _ext_aes2_format
       0762  _pframe_rate_25
       0763  _frame_rate_25
       0764  _pframe_rate_30
       0765  _frame_rate_30
       0766  _pframe_rate_24
       0767  _frame_rate_24
       0768  _phd_audio_clock
       0769  _hd_audio_clock
       076A  _aes8_compressed
       076B  _aes7_compressed
       076C  _aes6_compressed
       076D  _aes5_compressed
       076E  _aes4_compressed
       076F  _aes3_compressed
       0770  _aes2_compressed
       0771  _aes1_compressed
       0772  _aes8_format
       0773  _aes7_format
       0774  _aes6_format
       0775  _aes5_format
       0776  _aes4_format
       0777  _aes3_format
       0778  _aes2_format
       0779  _aes1_format
       077A  _pline_number_LSB
       077B  _pline_number_MSB
       077C  _vanc_detected
       077D  _lock60_5994
       077E  _lock625
       077F  _lock525
       0780  _lock720
       0781  _lock1080
       0782  _frame_rate_60
       0783  _frame_rate_50
       0784  _hd
       0785  _sd
       0786  _dialnorm_settings
       0787  _MOb_buffer
       0868  _CANPAGE_temp
       0869  _dashboard_counter_buffer
       0931  _canbus_status_buffer
       0940  _message_test_buffer
       0972  product.c:ptabHeader
       0982  __bss_end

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

