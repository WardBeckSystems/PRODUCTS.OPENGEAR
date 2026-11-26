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
                            text   0AE2   F91C =  63772. bytes (rel,con,rom)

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
       0D6F  _main
       1041  _READ_DIP_SWITCHES
       1045  _PROCESS_DIP_SWITCHES
       10A4  _SD_RESET
       10E1  _VOLUME_Table
       1106  _ALTERA_ALIGNMENT_CHECK
       1149  _adc_init
       1154  _AD_CONVERTER_RESULT
       1187  _AD_CONVERTER_SETUP
       11B4  _ADDRESS_TABLE
       1298  _ALTERA_RESET
       12A2  _write_data
       12B3  _read_data
       12C3  _read_data1
       12D3  _read_data2
       12E3  _ALTERA_read_write
       1305  _ALTERA_read_write_data
       1320  _init_SHARC
       1322  _SHARC_RESET
       132D  _READ_GS1559_STATUS
       1339  _PROCESS_SDI_LOCK_STATUS
       1356  _PROCESS_HD_SD_CONTROL
       135E  _init_CS8416
       138C  _CS8416_write_ALL
       139D  _CS8416_write1
       13AC  _CS8416_write2
       13BB  _CS8416_write_data
       13CC  _CS8416_read1
       13E0  _CS8416_read2
       13F4  _CS8416_read_data
       1404  _CS8416_READ_LOCK_ALL
       141B  _RESET_CS8416
       147B  _PARAMETER_UPDATE
       15D4  _DATA_SETUP
       167D  _CAN_TX_TIMER
       1F4D  _DASHBOARD_RESPONSE_SETUP
       47D5  _SAVE_INFORMATION_EEPROM
       47F1  _RESTORE_INFORMATION_EEPROM
       4810  _MESSAGE_CREATOR_WEBSITE_RESPONSE
       4857  _MESSAGE_CREATOR_WEBSITE
       48BC  _MESSAGE_CREATOR_SUPPLIER_RESPONSE
       4903  _MESSAGE_CREATOR_SUPPLIER
       4968  _MESSAGE_CREATOR_PRODUCT_RESPONSE
       49AF  _MESSAGE_CREATOR_PRODUCT
       4A14  _MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE
       4A67  _MESSAGE_CREATOR_SOFTWARE_REVISION
       4ACC  _MESSAGE_CREATOR_NAME_RESPONSE
       4B13  _MESSAGE_CREATOR_NAME
       4B78  _MESSAGE_CREATOR_PARAMETER_24
       4E2E  _MESSAGE_CREATOR_PARAMETER_22
       4F98  _MESSAGE_CREATOR_PARAMETER_23
       5113  _MESSAGE_CREATOR_PARAMETER_2D
       5178  _MESSAGE_CREATOR_PARAMETER_2F
       51DD  _MESSAGE_CREATOR_PARAMETER_2F_RESPONSE
       5342  _MESSAGE_CREATOR_PARAMETER_210
       54B6  _MESSAGE_CREATOR_PARAMETER_214
       55F8  _MESSAGE_CREATOR_PARAMETER_215
       56B3  _MESSAGE_CREATOR_PARAMETER_51
       5719  _MESSAGE_CREATOR_PARAMETER_52
       577F  _MESSAGE_CREATOR_PARAMETER_52_RESPONSE
       57C6  _MESSAGE_CREATOR_PARAMETER_615_715_RESPONSE
       580D  _MESSAGE_CREATOR_PARAMETER_53
       5873  _MESSAGE_CREATOR_PARAMETER_54
       58D9  _MESSAGE_CREATOR_PARAMETER_55
       593E  _MESSAGE_CREATOR_PARAMETER_56
       59A4  _MESSAGE_CREATOR_PARAMETER_57
       5A0E  _MESSAGE_CREATOR_PARAMETER_57_RESPONSE
       5A68  _MESSAGE_CREATOR_MENU_NAME1
       5AAD  _MESSAGE_CREATOR_MENU_NAME2
       5AF3  _MESSAGE_CREATOR_MENU_NAME3
       5B39  _MESSAGE_CREATOR_MENU_NAME4
       5B7F  _MESSAGE_CREATOR_MENU_SET1
       5BC4  _MESSAGE_CREATOR_MENU_SET2
       5C0A  _MESSAGE_CREATOR_PARAMETER_41
       5C77  _MESSAGE_CREATOR_PARAMETER_42
       5CE4  _MESSAGE_CREATOR_PARAMETER_43
       5D51  _MESSAGE_CREATOR_PARAMETER_71
       5E12  _MESSAGE_CREATOR_PARAMETER_72
       5ED3  _MESSAGE_CREATOR_PARAMETER_73
       6009  _MESSAGE_CREATOR_PARAMETER_74
       6157  _MESSAGE_CREATOR_PARAMETER_92
       629D  _MESSAGE_CREATOR_PARAMETER_75
       63E3  _MESSAGE_CREATOR_PARAMETER_91
       6529  _MESSAGE_CREATOR_PARAMETER_75_RESPONSE
       6581  _MESSAGE_CREATOR_PARAMETER_76
       65EA  _MESSAGE_CREATOR_PARAMETER_76_RESPONSE
       6642  _MESSAGE_CREATOR_PARAMETER_77
       66AB  _MESSAGE_CREATOR_PARAMETER_77_RESPONSE
       6702  _MESSAGE_CREATOR_PARAMETER_7F
       681A  _MESSAGE_CREATOR_PARAMETER_710
       6932  _MESSAGE_CREATOR_PARAMETER_78
       699B  _MESSAGE_CREATOR_PARAMETER_78_RESPONSE
       69F1  _MESSAGE_CREATOR_PARAMETER_7C
       6A57  _MESSAGE_CREATOR_PARAMETER_7C_RESPONSE
       6A9E  _MESSAGE_CREATOR_PARAMETER_7A
       6B04  _MESSAGE_CREATOR_PARAMETER_7A_RESPONSE
       6B4B  _MESSAGE_CREATOR_PARAMETER_7B
       6BB1  _MESSAGE_CREATOR_PARAMETER_7B_RESPONSE
       6BF8  _MESSAGE_CREATOR_PARAMETER_31
       6D12  _MESSAGE_CREATOR_PARAMETER_32
       6E36  _MESSAGE_CREATOR_PARAMETER_89
       6E9F  _MESSAGE_CREATOR_PARAMETER_89_RESPONSE
       6EEE  _MESSAGE_CREATOR_PARAMETER_8A
       6F57  _MESSAGE_CREATOR_PARAMETER_8A_RESPONSE
       6FA6  _init_CAT552
       6FA8  _CAT552_RESET
       6FB3  _RESET_DOLBY
       6FF6  _DOLBY_DECODER_STATUS
       7003  _DOLBY_CAT552_AUDIO_ERROR_CHECK
       705B  _timer0_init
       7069  _timer0_ovf_isr
       7103  _timer1_init
       7126  _timer1_ovf_isr
       7229  _can_rx_isr
       74C7  _CANRX
       75C0  _getMessageCrc
       75ED  _getMessageCrc1
       761A  _CANreset
       7862  _CANinit
       7883  _MultiFrameMessageTransmission
       7AD0  _MultiFrameMessageTransmission1
       7CB9  _CANTX
       7DBF  _CANTX_BUFFER_CHECK
       7E19  _MOB_ERROR_CHECKER
       7E40  _STANDBY_MODE
       7E46  _ENABLE_MODE
       7E65  _CAN_FUNCTIONS
       7E88  _readFlashBytes
       7EAE  _readFlashString
       7EE3  _copyConstString
       7F08  _readSupplierName
       7F2F  _getSupplierName
       7F48  _readHardwareType
       7F5D  _getHardwareType
       7F6E  _readProductType
       7F93  _getProductType
       7FAC  _readSerialNumber
       7FC1  _getSerialNumber
       7FD8  _readMibBaseOid
       7FED  _getMibBaseOid
       800D  _readProductName
       8029  _getProductName
       8042  _getCardDescriptor
       8052  _isSupportedUpgrade
       8065  _setBaseProductInfo
       80A8  _eepromReadByte
       80AF  __eepromWriteByte
       80B7  _eepromWriteByte
       80C5  push_arg4
       80C7  push_arg2
       80CA  div32u
       80CC  mod32u
       80D0  div32s
       80D2  mod32s
       80FE  long_div_prolog
       8111  long_div_epilog
       8121  tst_R16_R19
       8126  tst_R24_R27
       812B  neg_R24_R27
       8134  empy16s
       8144  pop_xgset003C
       8149  pop_xgsetF0FC
       8154  push_xgsetF0FC
       8156  push_xgset30FC
       8158  push_xgset00FC
       815A  push_xgset003C
       815F  push_xgset300C
       8164  pop_xgset300C
       8169  push_xgsetF000
       816E  pop_xgsetF000
       8173  push_xgsetF00C
       817A  pop_xgsetF00C
       8181  push_xgset303C
       8188  pop_xgset303C
       818F  push_xgsetF03C
       8198  pop_xgsetF03C
       81A1  neg32
       81AA  lsl8
       81B0  asgnblk
       81C8  _cmemcpyx
       81D4  _cstrlen
       81E1  _cstrncpy
       81F5  _isprint
       81FF  __text_end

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

