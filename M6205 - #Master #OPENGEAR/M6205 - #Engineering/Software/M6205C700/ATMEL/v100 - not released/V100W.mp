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
                             lit   011A   09F6 =   2550. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       011A  _Menu0OID_Message
       011A  __lit_start
       012C  _Menu2OID_Message
       0134  _Menu4OID_Message
       013C  _Menu5OID_Message
       0146  _Menu1OID_Message
       0156  _ParamOIDS_Message
       017A  _Response51_Message
       0187  _Response52_Message
       0196  _Response53_Message
       01A2  _Response54_Message
       070A  _crcTable
       0A0F  __ctype
       0B10  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   0B10   0106 =    262. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0B10  __idata_start
       0C16  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0C16   10E28 =  69160. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       060B  __start
       060B  __text_start
       062D  _exit
       062E  _wait
       0636  _port_init
       064F  _watchdog_init
       0654  _initialization
       066B  _DATA_INITIALIZATION
       0688  _HEX2STRING
       06EC  _INVERT_DATA
       06F8  _INVERT_INT_DATA
       0703  _MIRROR
       072F  _REFRESH_LEDS
       0A9D  _SHIFT_OUT_LEDS
       0ACD  _AUDIO_SYNC_CHECK
       0B03  _SD_CLOCK_PHASE_CHECK
       0B8D  _PROCESS_AUDIO_INFORMATION
       0BE6  _ALTERA_SORT
       0F04  _main
       1145  _READ_DIP_SWITCHES
       1149  _PROCESS_DIP_SWITCHES
       1198  _SD_RESET
       11D2  _VOLUME_Table
       11F7  _ALTERA_ALIGNMENT_CHECK
       123A  _SHIFT_OUT
       124D  _adc_init
       1258  _AD_CONVERTER_RESULT
       128B  _AD_CONVERTER_SETUP
       12B8  _ADDRESS_TABLE
       139C  _ALTERA_RESET
       13A6  _write_data
       13B7  _read_data
       13C7  _read_data1
       13D7  _read_data2
       13E7  _ALTERA_read_write
       1409  _ALTERA_read_write_data
       1424  _init_SHARC
       1426  _SHARC_RESET
       1431  _READ_GS1559_STATUS
       143D  _PROCESS_SDI_LOCK_STATUS
       145A  _PROCESS_HD_SD_CONTROL
       1462  _init_CS8416
       1490  _CS8416_write_ALL
       14A1  _CS8416_write1
       14B0  _CS8416_write2
       14BF  _CS8416_write_data
       14D0  _CS8416_read1
       14E4  _CS8416_read2
       14F8  _CS8416_read_data
       1508  _CS8416_READ_LOCK_ALL
       151F  _RESET_CS8416
       157F  _PARAMETER_UPDATE
       16AD  _DATA_SETUP
       176C  _CAN_TX_TIMER
       1DAF  _DASHBOARD_RESPONSE_SETUP
       44EB  _MESSAGE_CREATOR_WEBSITE_RESPONSE
       4532  _MESSAGE_CREATOR_WEBSITE
       4597  _MESSAGE_CREATOR_SUPPLIER_RESPONSE
       45DE  _MESSAGE_CREATOR_SUPPLIER
       4643  _MESSAGE_CREATOR_PRODUCT_RESPONSE
       468A  _MESSAGE_CREATOR_PRODUCT
       46EF  _MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE
       4742  _MESSAGE_CREATOR_SOFTWARE_REVISION
       47A7  _MESSAGE_CREATOR_NAME_RESPONSE
       47EE  _MESSAGE_CREATOR_NAME
       4853  _MESSAGE_CREATOR_PARAMETER_24
       4B09  _MESSAGE_CREATOR_PARAMETER_22
       4C73  _MESSAGE_CREATOR_PARAMETER_23
       4DEE  _MESSAGE_CREATOR_PARAMETER_2D
       4E53  _MESSAGE_CREATOR_PARAMETER_2D_RESPONSE
       4FD1  _MESSAGE_CREATOR_PARAMETER_2E
       508C  _MESSAGE_CREATOR_PARAMETER_2F
       50F1  _MESSAGE_CREATOR_PARAMETER_2F_RESPONSE
       5258  _MESSAGE_CREATOR_PARAMETER_210
       53CC  _MESSAGE_CREATOR_PARAMETER_214
       550E  _MESSAGE_CREATOR_PARAMETER_215
       55C9  _MESSAGE_CREATOR_PARAMETER_51
       562F  _MESSAGE_CREATOR_PARAMETER_52
       5695  _MESSAGE_CREATOR_PARAMETER_52_RESPONSE
       56DC  _MESSAGE_CREATOR_PARAMETER_615_715_RESPONSE
       5723  _MESSAGE_CREATOR_PARAMETER_53
       5789  _MESSAGE_CREATOR_PARAMETER_54
       57EF  _MESSAGE_CREATOR_PARAMETER_54_RESPONSE
       5836  _MESSAGE_CREATOR_PARAMETER_55
       589B  _MESSAGE_CREATOR_PARAMETER_56
       5901  _MESSAGE_CREATOR_PARAMETER_57
       596B  _MESSAGE_CREATOR_PARAMETER_57_RESPONSE
       59C5  _MESSAGE_CREATOR_MENU_NAME1
       5A0A  _MESSAGE_CREATOR_MENU_NAME2
       5A50  _MESSAGE_CREATOR_MENU_NAME3
       5A96  _MESSAGE_CREATOR_MENU_NAME4
       5ADC  _MESSAGE_CREATOR_MENU_SET1
       5B21  _MESSAGE_CREATOR_MENU_SET2
       5B67  _MESSAGE_CREATOR_PARAMETER_41
       5BD4  _MESSAGE_CREATOR_PARAMETER_42
       5C41  _MESSAGE_CREATOR_PARAMETER_43
       5CAE  _MESSAGE_CREATOR_PARAMETER_71
       5D6F  _MESSAGE_CREATOR_PARAMETER_72
       5E30  _MESSAGE_CREATOR_PARAMETER_73
       5F66  _MESSAGE_CREATOR_PARAMETER_74
       609C  _MESSAGE_CREATOR_PARAMETER_75
       6267  _MESSAGE_CREATOR_PARAMETER_75_RESPONSE
       62BF  _MESSAGE_CREATOR_PARAMETER_76
       6328  _MESSAGE_CREATOR_PARAMETER_76_RESPONSE
       6380  _MESSAGE_CREATOR_PARAMETER_77
       63E9  _MESSAGE_CREATOR_PARAMETER_77_RESPONSE
       6440  _MESSAGE_CREATOR_PARAMETER_7F
       6558  _MESSAGE_CREATOR_PARAMETER_710
       6670  _MESSAGE_CREATOR_PARAMETER_78
       66D9  _MESSAGE_CREATOR_PARAMETER_78_RESPONSE
       672F  _MESSAGE_CREATOR_PARAMETER_7C
       6795  _MESSAGE_CREATOR_PARAMETER_7C_RESPONSE
       67DC  _MESSAGE_CREATOR_PARAMETER_7A
       6842  _MESSAGE_CREATOR_PARAMETER_7A_RESPONSE
       6889  _MESSAGE_CREATOR_PARAMETER_7B
       68EF  _MESSAGE_CREATOR_PARAMETER_7B_RESPONSE
       6936  _MESSAGE_CREATOR_PARAMETER_31
       6A50  _MESSAGE_CREATOR_PARAMETER_32
       6B74  _MESSAGE_CREATOR_PARAMETER_89
       6BDD  _MESSAGE_CREATOR_PARAMETER_89_RESPONSE
       6C2C  _MESSAGE_CREATOR_PARAMETER_8A
       6C95  _MESSAGE_CREATOR_PARAMETER_8A_RESPONSE
       6CE4  _SAVE_INFORMATION_EEPROM
       6CEB  _SAVE_ALTERA_INFORMATION_EEPROM
       6CF9  _RESTORE_INFORMATION_EEPROM
       6DA4  _getCANFileUploadType
       6DA7  _getFileUploadBufferFileType
       6DAA  _getFileUploadBufferPageNumberMSB
       6DAD  _getFileUploadBufferPageNumberLSB
       6DB0  _getFileUploadBufferPageNumber
       6DB5  _getCANFileUploadCompatibility
       6DB8  _setFileUploadBufferPageNumber
       6DD7  _checkCANUploadFileCRCOK
       6DE6  _compareBuffers
       6E00  _setFPGASoftwareRevision
       6E1B  _getFPGASoftwareRevisionMajor
       6E20  _getFPGASoftwareRevisionMinor
       6E25  _getFPGASoftwareRevisionLetter
       6E2A  _getFPGASoftwareRevisionBuild
       6E2F  _getCANUploadVerifyFailure
       6E32  _clearCANFileUploadHeader
       6E6F  _timer0_init
       6E7D  _timer0_ovf_isr
       6F17  _timer1_init
       6F38  _STARTUP_TIME
       6FE6  _HEARTBEAT_TIME
       6FF4  _DASHBOARD_TIME
       7002  _REFRESH_TIME
       70B2  _timer1_ovf_isr
       71A1  _can_rx_isr
       748E  _CANRX
       7936  _getMessageCrc
       7963  _getMessageCrc1
       7990  _CAN_setup
       7996  _CANreset
       7D19  _CANinit
       7D37  _MultiFrameMessageTransmission
       7F84  _MultiFrameMessageTransmission1
       816D  _CANTX
       8260  _CANTX_BUFFER_CHECK
       82BA  _MOB_ERROR_CHECKER
       82E1  _STANDBY_MODE
       82E7  _ENABLE_MODE
       8306  _CAN_FUNCTIONS
       833D  _init_CAT552
       833F  _CAT552_RESET
       834A  _RESET_DOLBY
       838D  _DOLBY_DECODER_STATUS
       839A  _DOLBY_CAT552_AUDIO_ERROR_CHECK
       83F2  _readFlashBytes
       8418  _readFlashString
       844D  _copyConstString
       8472  _readSupplierName
       8499  _getSupplierName
       84B2  _readHardwareType
       84C7  _getHardwareType
       84D8  _readProductType
       84FD  _getProductType
       8516  _readSerialNumber
       852B  _getSerialNumber
       8542  _readMibBaseOid
       8557  _getMibBaseOid
       8577  _readProductName
       8593  _getProductName
       85AC  _getCardDescriptor
       85BC  _isSupportedUpgrade
       85CF  _setBaseProductInfo
       8612  _eepromReadByte
       8619  __eepromWriteByte
       8621  _eepromWriteByte
       862F  _asMain
       8634  _asPageProgramStart
       864E  _asInit
       86C7  _asProgramStart
       86E8  _asProgramDone
       8732  _asProg
       88AE  _asBulkErase
       890C  _asVerify
       89CA  _asProgramByteLsb
       8A00  _asProgramByteMsb
       8A18  _asReadByteLsb
       8A5B  _asReadByteMsb
       8A6D  _asLsbToMsb
       8A96  _atmelReadPin
       8ADA  _atmelWrite
       8AF8  _atmelIOPortInit
       8B41  push_arg4
       8B43  push_arg2
       8B46  asr16
       8B4D  asr32
       8B59  div32u
       8B5B  mod32u
       8B5F  div32s
       8B61  mod32s
       8B8D  long_div_prolog
       8BA0  long_div_epilog
       8BB0  tst_R16_R19
       8BB5  tst_R24_R27
       8BBA  neg_R24_R27
       8BC3  empy16s
       8BD3  empy32u
       8BD3  empy32s
       8C07  pop_xgset003C
       8C0C  pop_xgsetF0FC
       8C17  push_xgsetF0FC
       8C19  push_xgset30FC
       8C1B  push_xgset00FC
       8C1D  push_xgset003C
       8C22  push_xgset300C
       8C27  pop_xgset300C
       8C2C  push_xgsetF000
       8C31  pop_xgsetF000
       8C36  push_xgsetF00C
       8C3D  pop_xgsetF00C
       8C44  push_xgset303C
       8C4B  pop_xgset303C
       8C52  push_xgsetF03C
       8C5B  pop_xgsetF03C
       8C64  neg32
       8C6D  long_prolog
       8C7B  long_epilog
       8C86  tstzero1
       8C8C  tstzero2
       8C92  lsl16
       8C99  lsl32
       8CA5  lsl8
       8CAB  lsr32
       8CB7  asgncblkx
       8CD0  asgnblk
       8CE8  _cmemcpyx
       8CF4  _cstrlen
       8D01  _cstrncpy
       8D15  _isprint
       8D1F  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0106 =    262. bytes (rel,con,ram)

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
       012B  _alteraMemoryProgrammed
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
       013A  _alteraProgReady
       013B  _alteraEraseComplete
       013C  _alteraProgStart
       013D  _fpga_firmware_check
       013E  _pfpga_firmware_check
       013F  _restore_start
       0140  _restart_sent
       0141  _pdialnorm_settings
       0142  _ppcm_delay
       0143  _save_settings
       0144  _line_number_MSB
       0145  _line_number_LSB
       0146  _max_programs
       0147  _parameter_change
       0148  _parameter_tx_complete
       0149  _parameter_refresh
       014A  _parameter_change_refresh
       014B  _aes1_lock
       014C  _aes2_lock
       014D  _aes3_lock
       014E  _aes4_lock
       014F  _aes5_lock
       0150  _aes6_lock
       0151  _aes7_lock
       0152  _aes8_lock
       0153  _aes_lock1
       0154  _aes_lock2
       0155  _paes1_lock
       0156  _paes2_lock
       0157  _paes3_lock
       0158  _paes4_lock
       0159  _paes5_lock
       015A  _paes6_lock
       015B  _paes7_lock
       015C  _paes8_lock
       015D  _paes_lock1
       015E  _paes_lock2
       015F  _psdi_format
       0160  _frame_tx
       0161  _destination_address
       0162  _message_type
       0163  _message_type_response
       0164  _length
       0165  _flags
       0166  _frame_count
       0167  _mob_temp
       0168  _allow_tx
       0169  _completed_CAN_tx
       016A  _command_response
       016B  _start_parameter_dump
       016C  _time_elasped
       0170  _timer_constant
       0174  _message_index
       0175  _MOB_test_buffer
       01A7  _MOB_test_index
       01A8  _MOB_read_buffer
       01DA  _source_test_index
       01DB  _canbus_status
       01DC  _canbus_status_page_hold
       01DD  _reboot_device
       01DE  _upgrade_device
       01DF  _pointer_index
       01E0  _interrupt_counter
       01E2  _dashboard_initializing
       01E3  _tx_interrupt_counter
       01E5  _can_data_rx
       01E7  _dashboard_index
       01E8  _MOB_error_counter
       01EA  _dashboard_count
       01EB  _MOB_buffer_free
       01EC  _MOB_error
       01ED  _Dolby_decoder_functioning
       01EE  _Dolby_card_status
       01EF  _dolby_counter
       01F1  _pDolby_decoder_functioning
       01F2  _cat_error_counter
       01F3  _cat552_map_error_flag
       01F4  _cat552_error_flag
       01F5  _Dolby_card_stable
       01F6  _dolby_audio_cat_error
       01F7  _dolby_audio_cat_error_counter
       01F9  _dolby_error_check_complete
       01FA  _dolby_audio_cat_not_error_counter
       01FC  product.c:supplierName
       01FE  product.c:productType
       0200  product.c:cardDescriptor
       0202  product.c:mibBaseOid
       0204  product.c:upgradesAllowed
       0205  product.c:ptabOk
       0206  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0206   08C0 =   2240. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0206  __bss_start
       0206  _vertical_sync_counter
       0207  _vertical_sync_received
       0208  _Emb_Astatus
       020A  _SD_Astatus_clock_phase
       020B  _Dolby_Astatus
       020C  _Audio_sync_flag
       020D  _aes4_chact
       020E  _aes3_chact
       020F  _aes2_chact
       0210  _aes1_chact
       0211  _calibration_data
       0212  _input_selected
       0213  _audio_status
       0214  _input
       0215  _sd_fifo_full
       0216  _group1_mux_detect
       0217  _sd_audio_stable
       0218  _dip_switches
       0219  _reset_counter
       021B  _ad_result_lower
       021C  _ad_result_upper
       021D  _altera_buffer_constant
       021F  _ALTERA_BUFFER_in
       03D7  _ALTERA_BUFFER_out
       058F  _dvb_asi
       0590  _gs1559_locked
       0591  _lock59
       0592  _sdi_format
       0593  _psmpte
       0594  _sd_hd
       0595  _smpte
       0596  _rc_byp
       0597  _Adata
       0598  _Aformat
       0599  _Astatus
       059A  _p24_value
       05BA  _p24_string_length_entries
       05DA  _message_counter
       05DC  _p24_entries
       05FC  _Response57
       0600  _Response56
       0604  _Response55
       0608  _Response54
       060C  _Response53
       0610  _Response52
       0614  _Response51
       0618  _Current_Message_Parameter
       061C  _MenuSet2
       0620  _MenuSet1
       0624  _MenuSet
       0628  _Menu5OID
       062C  _Menu4OID
       0630  _Menu3OID
       0634  _Menu2OID
       0638  _Menu1OID
       063C  _Menu0OID
       0640  _ParamOIDS
       0644  _Current_Message
       0748  _pframerate
       0749  _pdolbye_config
       074A  _pvanc_detected
       074B  _dolby_card_active4_change
       074C  _dolby_card_active3_change
       074D  _dolby_card_active2_change
       074E  _pdolby_card_active
       074F  _FPGAMajor
       0750  _FPGAMinor
       0751  _FPGABuild
       0752  _FPGALetter
       0753  _dashboard_communications
       0754  _aes2_output_status_change
       0755  _aes1_output_status_change
       0756  _plock625
       0757  _plock525
       0758  _plock60_5994
       0759  _plock720
       075A  _plock1080
       075B  _pframe_rate_60
       075C  _pframe_rate_50
       075D  _phd
       075E  _psd
       075F  _productName
       076F  _paes2_src_bypass
       0770  _paes1_src_bypass
       0771  _raw_dolby_card_active
       0772  _dolby_card_active
       0773  _pcm_delay
       0774  _dialnorm_change
       0775  _audio_group_detect
       0776  _framerate
       0777  _dolbye_config
       0778  _aes_volume_lower
       0779  _aes_volume_upper
       077A  _volume_lower
       077B  _volume_upper
       077C  _ext_aes1_compressed
       077D  _ext_aes1_format
       077E  _ext_aes2_compressed
       077F  _ext_aes2_format
       0780  _pframe_rate_25
       0781  _frame_rate_25
       0782  _pframe_rate_30
       0783  _frame_rate_30
       0784  _pframe_rate_24
       0785  _frame_rate_24
       0786  _phd_audio_clock
       0787  _hd_audio_clock
       0788  _aes8_compressed
       0789  _aes7_compressed
       078A  _aes6_compressed
       078B  _aes5_compressed
       078C  _aes4_compressed
       078D  _aes3_compressed
       078E  _aes2_compressed
       078F  _aes1_compressed
       0790  _aes8_format
       0791  _aes7_format
       0792  _aes6_format
       0793  _aes5_format
       0794  _aes4_format
       0795  _aes3_format
       0796  _aes2_format
       0797  _aes1_format
       0798  _pline_number_LSB
       0799  _pline_number_MSB
       079A  _vanc_detected
       079B  _lock60_5994
       079C  _lock625
       079D  _lock525
       079E  _lock720
       079F  _lock1080
       07A0  _frame_rate_60
       07A1  _frame_rate_50
       07A2  _hd
       07A3  _sd
       07A4  _dialnorm_settings
       07A5  _CANPAGE_temp
       07A6  _dashboard_counter_buffer
       086E  _canbus_status_buffer
       087D  _message_test_buffer
       08AF  _CANFileUploadPage
       09D5  _MOb_buffer
       0AB6  product.c:ptabHeader
       0AC6  __bss_end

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
as.o	[ as.c ]
AT90CAN128Driver.o	[ AT90CAN128Driver.c ]
<library>	[ asave.s, asr16.s, asr32.s, div32.s, emul16s.s, emul32.s, gpop2.s, gpop5.s, gpush.s, gpushx.s, gpushy.s ]
[ gpushz.s, gpusha.s, gpushb.s, lneg.s, longutil.s, lsl16.s, lsl32.s, lsl8.s, lsr32.s, pmstructx.s, struct.s ]
[ cmemcpyx.s, cstrlen.s, cstrncpy.s, isprint.s, ctype.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x3c

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

