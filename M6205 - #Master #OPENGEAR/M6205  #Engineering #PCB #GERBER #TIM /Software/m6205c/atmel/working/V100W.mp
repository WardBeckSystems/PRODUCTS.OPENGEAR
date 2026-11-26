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
                           idata   0979   0143 =    323. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0979  __idata_start
       0ABC  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0ABC   10050 =  65616. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       055E  __start
       055E  __text_start
       0580  _exit
       0581  _wait
       0589  _port_init
       05A3  _watchdog_init
       05A8  _initialization
       05BF  _DATA_INITIALIZATION
       05CA  _HEX2STRING
       062E  _INVERT_DATA
       063A  _INVERT_INT_DATA
       0645  _MIRROR
       0671  _REFRESH_LEDS
       0997  _AUDIO_SYNC_CHECK
       09CD  _SD_CLOCK_PHASE_CHECK
       0A57  _PROCESS_AUDIO_INFORMATION
       0AA2  _ALTERA_SORT
       0D95  _main
       1061  _clearSDIErrors
       106D  _setSDIEmbeddedAESAvailable
       1071  _clearSDIEmbeddedAESAvailable
       1075  _getSDIEmbeddedAESAvailable
       108F  _getSDIEmbeddedAES1
       1092  _setSDIEmbeddedAES1
       109C  _getSDIEmbeddedAES2
       109F  _setSDIEmbeddedAES2
       10A9  _getSDIEmbeddedAES3
       10AC  _setSDIEmbeddedAES3
       10B6  _getSDIEmbeddedAES4
       10B9  _setSDIEmbeddedAES4
       10C3  _getSDIEmbeddedAES5
       10C6  _setSDIEmbeddedAES5
       10D0  _getSDIEmbeddedAES6
       10D3  _setSDIEmbeddedAES6
       10DD  _getSDIEmbeddedAES7
       10E0  _setSDIEmbeddedAES7
       10EA  _getSDIEmbeddedAES8
       10ED  _setSDIEmbeddedAES8
       10F7  _clearSDIErrorSDOnlyReset
       10FB  _setSDIErrorSDOnlyReset
       10FF  _setSDIEmbeddedAESStable
       1102  _resetSDIEmbeddedAESStableCount
       1109  _clearSDIEmbeddedAESStableCount
       1110  _checkSDIEmbeddedAudioStability
       112C  _getSDIEmbeddedAESStable
       112F  _getSDIErrorResetStatus
       1132  _setSDIErrorResetStatus
       1136  _clearSDIErrorResetStatus
       1140  _getSDIErrorSDOnlyResetStatus
       1143  _getSDIstatus
       1146  _getSDIformat
       1149  _getSDIvideoFlags
       114C  _getSDIvideoFlagsFrameRate24
       114F  _getSDIvideoFlagsFrameRate25
       1152  _getSDIvideoFlagsFrameRate30
       1155  _getSDIvideoFlagsFrameRate60
       1158  _getSDIvideoFlagsFrameRate50
       115B  _getSDIvideoFlagsPullDown1001
       115E  _getSDIvideoFlagsLines625
       1161  _getSDIvideoFlagsLines525
       1164  _getSDIvideoFlagsLines720
       1167  _getSDIvideoFlagsLines1080
       116A  _getSDIvideoFlagsHD
       116D  _getSDIvideoFlagsSD
       1170  _getSDIEmbeddedAESStatusChange
       1173  _getSDIEmbeddedAES1format
       1176  _getSDIEmbeddedAES1compressed
       1179  _getSDIEmbeddedAES2format
       117C  _getSDIEmbeddedAES2compressed
       117F  _getSDIEmbeddedAES3format
       1182  _getSDIEmbeddedAES3compressed
       1185  _getSDIEmbeddedAES4format
       1188  _getSDIEmbeddedAES4compressed
       118B  _getSDIEmbeddedAES5format
       118E  _getSDIEmbeddedAES5compressed
       1191  _getSDIEmbeddedAES6format
       1194  _getSDIEmbeddedAES6compressed
       1197  _getSDIEmbeddedAES7format
       119A  _getSDIEmbeddedAES7compressed
       119D  _getSDIEmbeddedAES8format
       11A0  _getSDIEmbeddedAES8compressed
       11A3  _setSDIformat
       11A6  _setSDIstatus
       11A9  _getSDIvideoFlagsVideoStatusChange
       11AC  _setSDIvideoFlagsVideoStatusChange
       11B1  _clearSDIvideoFlagsVideoStatusChange
       11B5  _getSDIerrorsStatusChange
       11B8  _setSDIerrorsStatusChange
       11BC  _clearSDIerrorsStatusChange
       11C0  _getSDIerrorsSDFifoFullError
       11C3  _setSDIerrorsSDFifoFullError
       11CA  _clearSDIerrorsSDFifoFullError
       11CE  _getSDIerrorsSDMuxingError
       11D1  _setSDIerrorsSDMuxingError
       11D8  _clearSDIerrorsSDMuxingError
       11DC  _getSDIerrorsFormatChange
       11DF  _setSDIerrorsFormatChange
       11E4  _clearSDIerrorsFormatChange
       11E8  _setSDIvideoFlagsFrameRate24
       11FA  _setSDIvideoFlagsFrameRate25
       120C  _setSDIvideoFlagsFrameRate30
       121E  _setSDIvideoFlagsFrameRate60
       1230  _setSDIvideoFlagsFrameRate50
       1242  _setSDIvideoFlagsPullDown1001
       1254  _setSDIvideoFlagsLines625
       1266  _setSDIvideoFlagsLines525
       1278  _setSDIvideoFlagsLines720
       128A  _setSDIvideoFlagsLines1080
       129C  _setSDIvideoFlagsHD
       12AE  _setSDIvideoFlagsSD
       12C0  _setSDIEmbeddedAESStatusChange
       12C4  _clearSDIEmbeddedAESStatusChange
       12C8  _setSDIEmbeddedAES1format
       12D3  _setSDIEmbeddedAES1compressed
       12DE  _setSDIEmbeddedAES2format
       12E9  _setSDIEmbeddedAES2compressed
       12F4  _setSDIEmbeddedAES3format
       12FF  _setSDIEmbeddedAES3compressed
       130A  _setSDIEmbeddedAES4format
       1315  _setSDIEmbeddedAES4compressed
       1320  _setSDIEmbeddedAES5format
       132B  _setSDIEmbeddedAES5compressed
       1336  _setSDIEmbeddedAES6format
       1341  _setSDIEmbeddedAES6compressed
       134C  _setSDIEmbeddedAES7format
       1357  _setSDIEmbeddedAES7compressed
       1362  _setSDIEmbeddedAES8format
       136D  _setSDIEmbeddedAES8compressed
       1378  _checkSDIInReset
       138E  _getAES1Status
       1391  _getAES2Status
       1394  _setAES1Status
       1397  _setAES2Status
       139A  _getAES1SRCBypass
       139D  _getAES2SRCBypass
       13A0  _setAES1SRCBypass
       13A3  _setAES2SRCBypass
       13A6  _checkAES1SRCBypass
       13B4  _checkAES2SRCBypass
       13C2  _cat552wait
       13CA  _CAT552init
       13CC  _CAT552reset
       13D6  _setCAT552AudioStatus
       1425  _setCAT552MapErrorStatus
       1470  _getCAT552AudioStatus
       1473  _getCAT552MapErrorStatus
       1476  _ResetCAT552ErrorCheck
       147A  _getCAT552StatusChange
       147D  _clearCAT552StatusChange
       1481  _getCAT552CardStatus
       1484  _init_SHARC
       1486  _SHARC_RESET
       1491  _PARAMETER_UPDATE
       152F  _DATA_SETUP
       15D8  _CAN_TX_TIMER
       1F20  _DASHBOARD_RESPONSE_SETUP
       47F7  _SAVE_INFORMATION_EEPROM
       4813  _RESTORE_INFORMATION_EEPROM
       4832  _MESSAGE_CREATOR_WEBSITE_RESPONSE
       4879  _MESSAGE_CREATOR_WEBSITE
       48DE  _MESSAGE_CREATOR_SUPPLIER_RESPONSE
       4925  _MESSAGE_CREATOR_SUPPLIER
       498A  _MESSAGE_CREATOR_PRODUCT_RESPONSE
       49D1  _MESSAGE_CREATOR_PRODUCT
       4A36  _MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE
       4A89  _MESSAGE_CREATOR_SOFTWARE_REVISION
       4AEE  _MESSAGE_CREATOR_NAME_RESPONSE
       4B35  _MESSAGE_CREATOR_NAME
       4B9A  _MESSAGE_CREATOR_PARAMETER_24
       4E50  _MESSAGE_CREATOR_PARAMETER_22
       4FBA  _MESSAGE_CREATOR_PARAMETER_23
       5135  _MESSAGE_CREATOR_PARAMETER_2D
       519A  _MESSAGE_CREATOR_PARAMETER_2F
       51FF  _MESSAGE_CREATOR_PARAMETER_2F_RESPONSE
       5383  _MESSAGE_CREATOR_PARAMETER_210
       54F7  _MESSAGE_CREATOR_PARAMETER_214
       5639  _MESSAGE_CREATOR_PARAMETER_215
       56F4  _MESSAGE_CREATOR_PARAMETER_51
       575A  _MESSAGE_CREATOR_PARAMETER_52
       57C0  _MESSAGE_CREATOR_PARAMETER_52_RESPONSE
       5807  _MESSAGE_CREATOR_PARAMETER_615_715_RESPONSE
       584E  _MESSAGE_CREATOR_PARAMETER_53
       58B4  _MESSAGE_CREATOR_PARAMETER_54
       591A  _MESSAGE_CREATOR_PARAMETER_55
       597F  _MESSAGE_CREATOR_PARAMETER_56
       59E5  _MESSAGE_CREATOR_PARAMETER_57
       5A4F  _MESSAGE_CREATOR_PARAMETER_57_RESPONSE
       5AA9  _MESSAGE_CREATOR_MENU_NAME1
       5AEE  _MESSAGE_CREATOR_MENU_NAME2
       5B34  _MESSAGE_CREATOR_MENU_NAME3
       5B7A  _MESSAGE_CREATOR_MENU_NAME4
       5BC0  _MESSAGE_CREATOR_MENU_SET1
       5C05  _MESSAGE_CREATOR_MENU_SET2
       5C4B  _MESSAGE_CREATOR_PARAMETER_41
       5CB8  _MESSAGE_CREATOR_PARAMETER_42
       5D25  _MESSAGE_CREATOR_PARAMETER_43
       5D92  _MESSAGE_CREATOR_PARAMETER_71
       5E53  _MESSAGE_CREATOR_PARAMETER_72
       5F14  _MESSAGE_CREATOR_PARAMETER_73
       604A  _MESSAGE_CREATOR_PARAMETER_74
       6198  _MESSAGE_CREATOR_PARAMETER_92
       62DE  _MESSAGE_CREATOR_PARAMETER_75
       6424  _MESSAGE_CREATOR_PARAMETER_91
       656A  _MESSAGE_CREATOR_PARAMETER_75_RESPONSE
       65C2  _MESSAGE_CREATOR_PARAMETER_76
       662B  _MESSAGE_CREATOR_PARAMETER_76_RESPONSE
       6683  _MESSAGE_CREATOR_PARAMETER_77
       66EC  _MESSAGE_CREATOR_PARAMETER_77_RESPONSE
       6743  _MESSAGE_CREATOR_PARAMETER_7F
       685B  _MESSAGE_CREATOR_PARAMETER_710
       6973  _MESSAGE_CREATOR_PARAMETER_78
       69DC  _MESSAGE_CREATOR_PARAMETER_78_RESPONSE
       6A32  _MESSAGE_CREATOR_PARAMETER_7C
       6A98  _MESSAGE_CREATOR_PARAMETER_7C_RESPONSE
       6ADF  _MESSAGE_CREATOR_PARAMETER_7A
       6B45  _MESSAGE_CREATOR_PARAMETER_7A_RESPONSE
       6B8C  _MESSAGE_CREATOR_PARAMETER_7B
       6BF2  _MESSAGE_CREATOR_PARAMETER_7B_RESPONSE
       6C39  _MESSAGE_CREATOR_PARAMETER_31
       6D53  _MESSAGE_CREATOR_PARAMETER_32
       6E77  _MESSAGE_CREATOR_PARAMETER_89
       6EE0  _MESSAGE_CREATOR_PARAMETER_89_RESPONSE
       6F30  _MESSAGE_CREATOR_PARAMETER_8A
       6F99  _MESSAGE_CREATOR_PARAMETER_8A_RESPONSE
       6FE9  _READ_DIP_SWITCHES
       6FED  _PROCESS_DIP_SWITCHES
       704C  _SD_RESET
       7070  _VOLUME_Table
       7095  _ALTERA_ALIGNMENT_CHECK
       70D8  _timer0_init
       70E6  _timer0_ovf_isr
       716E  _timer1_init
       7191  _timer1_ovf_isr
       7294  _can_rx_isr
       7532  _CANRX
       762B  _getMessageCrc
       7658  _getMessageCrc1
       7685  _CANreset
       78CD  _CANinit
       78EE  _MultiFrameMessageTransmission
       7B3B  _MultiFrameMessageTransmission1
       7D24  _CANTX
       7E2A  _CANTX_BUFFER_CHECK
       7E84  _MOB_ERROR_CHECKER
       7EAB  _STANDBY_MODE
       7EB1  _ENABLE_MODE
       7ED0  _CAN_FUNCTIONS
       7EF3  _init_CS8416
       7F21  _CS8416_write_ALL
       7F32  _CS8416_write1
       7F41  _CS8416_write2
       7F50  _CS8416_write_data
       7F61  _CS8416_read1
       7F75  _CS8416_read2
       7F89  _CS8416_read_data
       7F99  _CS8416_READ_LOCK_ALL
       7FB0  _RESET_CS8416
       8010  _ALTERA_RESET
       801A  _write_data
       802B  _read_data
       803B  _read_data1
       804B  _read_data2
       805B  _ALTERA_read_write
       807D  _ALTERA_read_write_data
       8098  _READ_GS1559_STATUS
       80A4  _PROCESS_SDI_LOCK_STATUS
       80C2  _PROCESS_HD_SD_CONTROL
       80CA  _adc_init
       80D5  _AD_CONVERTER_RESULT
       8108  _AD_CONVERTER_SETUP
       8135  _ADDRESS_TABLE
       8219  _readFlashBytes
       823F  _readFlashString
       8274  _copyConstString
       8299  _readSupplierName
       82C0  _getSupplierName
       82D9  _readHardwareType
       82EE  _getHardwareType
       82FF  _readProductType
       8324  _getProductType
       833D  _readSerialNumber
       8352  _getSerialNumber
       8369  _readMibBaseOid
       837E  _getMibBaseOid
       839E  _readProductName
       83BA  _getProductName
       83D3  _getCardDescriptor
       83E3  _isSupportedUpgrade
       83F6  _setBaseProductInfo
       8439  _eepromReadByte
       8440  __eepromWriteByte
       8448  _eepromWriteByte
       8456  push_arg4
       8458  push_arg2
       845B  div32u
       845D  mod32u
       8461  div32s
       8463  mod32s
       848F  long_div_prolog
       84A2  long_div_epilog
       84B2  tst_R16_R19
       84B7  tst_R24_R27
       84BC  neg_R24_R27
       84C5  empy16s
       84D5  pop_xgset003C
       84DA  pop_xgsetF0FC
       84E5  push_xgsetF0FC
       84E7  push_xgset30FC
       84E9  push_xgset00FC
       84EB  push_xgset003C
       84F0  push_xgset300C
       84F5  pop_xgset300C
       84FA  push_xgsetF00C
       8501  pop_xgsetF00C
       8508  push_xgset303C
       850F  pop_xgset303C
       8516  push_xgsetF03C
       851F  pop_xgsetF03C
       8528  neg32
       8531  lsl8
       8537  asgnblk
       854F  _cmemcpyx
       855B  _cstrlen
       8568  _cstrncpy
       857C  _isprint
       8586  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0143 =    323. bytes (rel,con,ram)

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
       0119  _x
       011A  _dashboard_enabled
       011B  _create_message
       011C  _no_more_programs
       011D  _datarate_count
       011E  _program_count
       011F  _sdi_change
       0120  _aes1_src_bypass
       0121  _aes2_src_bypass
       0122  _restart_sent
       0123  _restore_start
       0124  _dolby_status_changed
       0125  _dialnorm_settings
       0126  _pdialnorm_settings
       0127  _ppcm_delay
       0128  _dolby_selector
       0129  _pdolby_selector
       012A  _save_settings
       012B  _line_number_MSB
       012C  _line_number_LSB
       012D  _max_programs
       012E  _parameter_change
       012F  _parameter_tx_complete
       0130  _parameter_refresh
       0131  _frame_tx
       0132  _reset_enable
       0133  _error_checker
       0135  _error_counter_constant
       0137  _error0
       0138  _sd_reset_only
       0139  _dip_switch_enabled
       013A  _audio_groups_enabled
       013B  _paudio_groups_enabled
       013C  _sdi_no_lock_occurred
       013D  _board_revision
       013E  _destination_address
       013F  _message_type
       0140  _message_type_response
       0141  _length
       0142  _flags
       0143  _frame_count
       0144  _mob_temp
       0145  _allow_tx
       0146  _completed_CAN_tx
       0147  _command_response
       0148  _start_parameter_dump
       0149  _time_elasped
       014D  _timer_constant
       0151  _message_index
       0152  _MOB_test_buffer
       01B6  _MOB_test_index
       01B7  _MOB_read_buffer
       021B  _source_test_index
       021C  _canbus_status
       021D  _canbus_status_page_hold
       021E  _reboot_device
       021F  _upgrade_device
       0220  _pointer_index
       0221  _interrupt_counter
       0223  _dashboard_initializing
       0224  _tx_interrupt_counter
       0226  _can_data_rx
       0228  _dashboard_index
       0229  _MOB_error_counter
       022B  _dashboard_count
       022C  _MOB_buffer_free
       022D  _MOB_error
       022E  _lock_status
       022F  _lock_counter
       0231  _data_sync_verified
       0232  _CD
       0233  _ad_result
       0235  _ad_flag
       0236  _ad_counter
       0238  _counter
       0239  product.c:supplierName
       023B  product.c:productType
       023D  product.c:cardDescriptor
       023F  product.c:mibBaseOid
       0241  product.c:upgradesAllowed
       0242  product.c:ptabOk
       0243  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0243   081D =   2077. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0243  __bss_start
       0243  _vertical_sync_counter
       0244  _vertical_sync_received
       0245  _Emb_Astatus
       0247  _SD_Astatus_clock_phase
       0248  _Dolby_Astatus
       0249  _Audio_sync_flag
       024A  _aes4_chact
       024B  _aes3_chact
       024C  _aes2_chact
       024D  _aes1_chact
       024E  _calibration_data
       024F  _input_selected
       0250  _audio_status
       0251  _sd_fifo_full
       0252  _group1_mux_detect
       0253  _sdiInput
       0288  _aesInput
       02D8  _CAT552
       02E3  _p24_value
       0303  _p24_string_length_entries
       0323  _message_counter
       0325  _p24_entries
       0345  _Response57
       0349  _Response56
       034D  _Response55
       0351  _Response54
       0355  _Response53
       0359  _Response52
       035D  _Response51
       0361  _Current_Message_Parameter
       0365  _MenuSet2
       0369  _MenuSet1
       036D  _MenuSet
       0371  _Menu5OID
       0375  _Menu4OID
       0379  _Menu3OID
       037D  _Menu2OID
       0381  _Menu1OID
       0385  _Menu0OID
       0389  _ParamOIDS
       038D  _Current_Message
       0491  _pframerate
       0492  _pdolbye_config
       0493  _pvanc_detected
       0494  _dolby_card_active4_change
       0495  _dolby_card_active3_change
       0496  _dolby_card_active2_change
       0497  _pdolby_card_active
       0498  _dashboard_communications
       0499  _dolby_selector_changed
       049A  _aes2_output_status_change
       049B  _aes1_output_status_change
       049C  _paes2_src_bypass
       049D  _paes1_src_bypass
       049E  _raw_dolby_card_active
       049F  _dolby_card_active
       04A0  _pcm_delay
       04A1  _dialnorm_change
       04A2  _audio_group_detect
       04A3  _framerate
       04A4  _dolbye_config
       04A5  _aes_volume_lower
       04A6  _aes_volume_upper
       04A7  _volume_lower
       04A8  _volume_upper
       04A9  _vanc_detected
       04AA  _ext_aes1_compressed
       04AB  _ext_aes1_format
       04AC  _ext_aes2_compressed
       04AD  _ext_aes2_format
       04AE  _phd_audio_clock
       04AF  _hd_audio_clock
       04B0  _pline_number_LSB
       04B1  _pline_number_MSB
       04B2  _dip_switches
       04B3  _reset_counter
       04B5  _MOb_buffer
       0596  _CANPAGE_temp
       0597  _dashboard_counter_buffer
       065F  _canbus_status_buffer
       066E  _message_test_buffer
       06D2  _Adata
       06D3  _Aformat
       06D4  _Astatus
       06D5  _altera_buffer_constant
       06D7  _ALTERA_BUFFER_in
       088F  _ALTERA_BUFFER_out
       0A47  _dvb_asi
       0A48  _gs1559_locked
       0A49  _lock59
       0A4A  _psmpte
       0A4B  _sd_hd
       0A4C  _smpte
       0A4D  _rc_byp
       0A4E  _ad_result_lower
       0A4F  _ad_result_upper
       0A50  product.c:ptabHeader
       0A60  __bss_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   004C =     76. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\iccv7avr\lib\crtatmega.o	[ crtatmega.s ]
v100w.o	[ v100w.c ]
SDI.o	[ SDI.c ]
AES.o	[ AES.c ]
CAT552.o	[ CAT552.c ]
sharc.o	[ sharc.c ]
Dashboard2.o	[ Dashboard2.c ]
M6205A.o	[ M6205A.c ]
CAN.o	[ CAN.c ]
cs84xx.o	[ cs84xx.c ]
altera.o	[ altera.c ]
gennum.o	[ gennum.c ]
ADC.o	[ ADC.c ]
product.o	[ product.c ]
eeprom.o	[ eeprom.c ]
<library>	[ asave.s, div32.s, emul16s.s, gpop2.s, gpop5.s, gpush.s, gpushx.s, gpushz.s, gpusha.s, gpushb.s, lneg.s ]
[ lsl8.s, struct.s, cmemcpyx.s, cstrlen.s, cstrncpy.s, isprint.s, ctype.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x3c

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

