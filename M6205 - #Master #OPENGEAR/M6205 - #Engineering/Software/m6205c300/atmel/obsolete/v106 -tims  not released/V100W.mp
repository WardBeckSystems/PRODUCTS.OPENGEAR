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
                             lit   0116   0A64 =   2660. bytes (rel,con,rom)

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
       0774  _crcTable
       0A79  __ctype
       0B7A  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   0B7A   0104 =    260. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0B7A  __idata_start
       0C7E  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0C7E   113DC =  70620. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       063F  __text_start
       063F  __start
       0661  _exit
       0662  _wait
       066A  _port_init
       0683  _watchdog_init
       0688  _initialization
       069F  _DATA_INITIALIZATION
       06BC  _HEX2STRING
       0720  _INVERT_DATA
       072C  _INVERT_INT_DATA
       0737  _MIRROR
       0763  _REFRESH_LEDS
       0AB9  _SHIFT_OUT_LEDS
       0AE9  _AUDIO_SYNC_CHECK
       0B1F  _SD_CLOCK_PHASE_CHECK
       0BA9  _PROCESS_AUDIO_INFORMATION
       0BC0  _ALTERA_SORT
       17BE  _main
       1A65  _READ_GPI
       1ABE  _DEBOUNCE_GPI1
       1AD2  _DEBOUNCE_GPI2
       1AE6  _READ_DIP_SWITCHES
       1AEF  _PROCESS_DIP_SWITCHES
       1B8A  _SD_RESET
       1BD6  _VOLUME_Table
       1BFB  _ALTERA_ALIGNMENT_CHECK
       1C3E  _SHIFT_OUT
       1C51  _adc_init
       1C5C  _AD_CONVERTER_RESULT
       1C8F  _AD_CONVERTER_SETUP
       1CBC  _ADDRESS_TABLE
       1DA0  _ALTERA_RESET
       1DAA  _write_data
       1DBB  _read_data
       1DCB  _read_data1
       1DDB  _read_data2
       1DEB  _ALTERA_read_write
       1E10  _ALTERA_read_write_data
       1E2B  _init_SHARC
       1E2D  _SHARC_RESET
       1E38  _READ_GS1559_STATUS
       1E44  _PROCESS_SDI_LOCK_STATUS
       1E61  _PROCESS_HD_SD_CONTROL
       1E69  _init_CS8416
       1E81  _CS8416_write_ALL
       1E92  _CS8416_write1
       1EA1  _CS8416_write2
       1EB0  _CS8416_write_data
       1EC1  _CS8416_read1
       1ED5  _CS8416_read2
       1EE9  _CS8416_read_data
       1EF9  _CS8416_READ_LOCK_ALL
       1F10  _RESET_CS8416
       1F70  _PARAMETER_UPDATE
       20E1  _DATA_SETUP
       21FC  _CAN_TX_TIMER
       26C0  _DASHBOARD_RESPONSE_SETUP
       49A5  _MESSAGE_CREATOR_WEBSITE_RESPONSE
       49EC  _MESSAGE_CREATOR_WEBSITE
       4A51  _MESSAGE_CREATOR_SUPPLIER_RESPONSE
       4A98  _MESSAGE_CREATOR_SUPPLIER
       4AFD  _MESSAGE_CREATOR_PRODUCT_RESPONSE
       4B44  _MESSAGE_CREATOR_PRODUCT
       4BA9  _MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE
       4BFC  _MESSAGE_CREATOR_SOFTWARE_REVISION
       4C61  _MESSAGE_CREATOR_NAME_RESPONSE
       4CA8  _MESSAGE_CREATOR_NAME
       4D0D  _MESSAGE_CREATOR_PARAMETER_24
       4EC4  _MESSAGE_CREATOR_PARAMETER_22
       502E  _MESSAGE_CREATOR_PARAMETER_23
       519A  _MESSAGE_CREATOR_PARAMETER_2D
       52FE  _MESSAGE_CREATOR_PARAMETER_2E
       53B9  _MESSAGE_CREATOR_PARAMETER_2F
       541E  _MESSAGE_CREATOR_PARAMETER_2F_RESPONSE
       5585  _MESSAGE_CREATOR_PARAMETER_210
       56F9  _MESSAGE_CREATOR_PARAMETER_214
       583B  _MESSAGE_CREATOR_PARAMETER_215
       58F6  _MESSAGE_CREATOR_PARAMETER_51
       595C  _MESSAGE_CREATOR_PARAMETER_52
       59C2  _MESSAGE_CREATOR_PARAMETER_52_RESPONSE
       5A09  _MESSAGE_CREATOR_PARAMETER_615_715_RESPONSE
       5A50  _MESSAGE_CREATOR_PARAMETER_53
       5AB6  _MESSAGE_CREATOR_PARAMETER_54
       5B1C  _MESSAGE_CREATOR_PARAMETER_55
       5B81  _MESSAGE_CREATOR_PARAMETER_56
       5BE7  _MESSAGE_CREATOR_PARAMETER_57
       5C4C  _MESSAGE_CREATOR_PARAMETER_HEADER
       5D86  _MESSAGE_CREATOR_PARAMETER_HEADER_RESPONSE
       5E19  _MESSAGE_CREATOR_MENU_NAME1
       5E5E  _MESSAGE_CREATOR_MENU_NAME2
       5EA4  _MESSAGE_CREATOR_MENU_NAME3
       5EEA  _MESSAGE_CREATOR_MENU_NAME4
       5F30  _MESSAGE_CREATOR_MENU_SET1
       5F75  _MESSAGE_CREATOR_MENU_SET2
       5FBB  _MESSAGE_CREATOR_PARAMETER_41
       6028  _MESSAGE_CREATOR_PARAMETER_42
       6095  _MESSAGE_CREATOR_PARAMETER_43
       6102  _MESSAGE_CREATOR_PARAMETER_71
       61C3  _MESSAGE_CREATOR_PARAMETER_72
       6284  _MESSAGE_CREATOR_PARAMETER_73
       63BA  _MESSAGE_CREATOR_PARAMETER_74
       64F0  _MESSAGE_CREATOR_PARAMETER_75
       6559  _MESSAGE_CREATOR_PARAMETER_75_RESPONSE
       65B1  _MESSAGE_CREATOR_PARAMETER_76
       661A  _MESSAGE_CREATOR_PARAMETER_76_RESPONSE
       6672  _MESSAGE_CREATOR_PARAMETER_77
       66DB  _MESSAGE_CREATOR_PARAMETER_77_RESPONSE
       6732  _MESSAGE_CREATOR_PARAMETER_78
       679B  _MESSAGE_CREATOR_PARAMETER_78_RESPONSE
       67F1  _MESSAGE_CREATOR_PARAMETER_7C
       6857  _MESSAGE_CREATOR_PARAMETER_7C_RESPONSE
       689E  _MESSAGE_CREATOR_PARAMETER_7A
       6904  _MESSAGE_CREATOR_PARAMETER_7A_RESPONSE
       694B  _MESSAGE_CREATOR_PARAMETER_7B
       69B1  _MESSAGE_CREATOR_PARAMETER_7B_RESPONSE
       69F8  _MESSAGE_CREATOR_PARAMETER_7D
       6B2C  _MESSAGE_CREATOR_PARAMETER_31
       6C46  _MESSAGE_CREATOR_PARAMETER_40
       6D94  _SAVE_INFORMATION_EEPROM
       6DA9  _RESTORE_INFORMATION_EEPROM
       6E42  _SAVE_ALTERA_INFORMATION_EEPROM
       6E50  _MESSAGE_CREATOR_FPGA_SOFTWARE_REVISION_RESPONSE
       6FB7  _MESSAGE_CREATOR_FPGA_SOFTWARE_REVISION
       701C  _MESSAGE_CREATOR_MAIN_SOFTWARE_REVISION
       7081  _getCANFileUploadType
       7084  _getFileUploadBufferFileType
       7087  _getFileUploadBufferPageNumberMSB
       708A  _getFileUploadBufferPageNumberLSB
       708D  _getFileUploadBufferPageNumber
       7092  _getCANFileUploadCompatibility
       7095  _setFileUploadBufferPageNumber
       70B4  _checkCANUploadFileCRCOK
       70C3  _compareBuffers
       70DD  _setFPGASoftwareRevision
       70F8  _getFPGASoftwareRevisionMajor
       70FD  _getFPGASoftwareRevisionMinor
       7102  _getFPGASoftwareRevisionLetter
       7107  _getFPGASoftwareRevisionBuild
       710C  _getCANUploadVerifyFailure
       710F  _clearCANFileUploadHeader
       714A  _timer0_init
       7158  _timer0_ovf_isr
       71FA  _timer1_init
       721B  _STARTUP_TIME
       72C9  _HEARTBEAT_TIME
       72D7  _DASHBOARD_TIME
       72E5  _REFRESH_TIME
       7395  _timer1_ovf_isr
       7482  _can_rx_isr
       776F  _CANRX
       7C26  _getMessageCrc
       7C53  _getMessageCrc1
       7C80  _CAN_setup
       7C86  _CANreset
       8009  _CANinit
       8027  _MultiFrameMessageTransmission
       8274  _MultiFrameMessageTransmission1
       845D  _CANTX
       8550  _CANTX_BUFFER_CHECK
       85AA  _MOB_ERROR_CHECKER
       85D1  _STANDBY_MODE
       85D7  _ENABLE_MODE
       85F6  _CAN_FUNCTIONS
       862F  _init_CAT552
       8631  _CAT552_RESET
       863C  _RESET_DOLBY
       867F  _DOLBY_DECODER_STATUS
       868C  _DOLBY_CAT552_AUDIO_ERROR_CHECK
       86DB  _readFlashBytes
       8701  _readFlashString
       8736  _copyConstString
       875B  _readSupplierName
       8782  _getSupplierName
       879B  _readHardwareType
       87B0  _getHardwareType
       87C1  _readProductType
       87E6  _getProductType
       87FF  _readSerialNumber
       8814  _getSerialNumber
       882B  _readMibBaseOid
       8840  _getMibBaseOid
       8860  _readProductName
       887C  _getProductName
       8895  _getCardDescriptor
       88A5  _isSupportedUpgrade
       88B8  _setBaseProductInfo
       88FB  _eepromReadByte
       8902  __eepromWriteByte
       890A  _eepromWriteByte
       8918  _atmelReadPin
       895C  _atmelWrite
       897A  _atmelIOPortInit
       89C3  _asMain
       89C8  _asPageProgramStart
       89E2  _asInit
       8A7D  _asProgramStart
       8A9E  _asProgramDone
       8AE8  _asProg
       8C68  _asBulkErase
       8CC6  _asVerify
       8D83  _asProgramByteLsb
       8DB9  _asProgramByteMsb
       8DD1  _asReadByteLsb
       8E14  _asReadByteMsb
       8E26  _asLsbToMsb
       8E4F  push_arg4
       8E51  push_arg2
       8E54  asr16
       8E5B  asr32
       8E67  div32u
       8E69  mod32u
       8E6D  div32s
       8E6F  mod32s
       8E9B  long_div_prolog
       8EAE  long_div_epilog
       8EBE  tst_R16_R19
       8EC3  tst_R24_R27
       8EC8  neg_R24_R27
       8ED1  empy16s
       8EE1  empy32s
       8EE1  empy32u
       8F15  pop_xgset003C
       8F1A  pop_xgsetF0FC
       8F25  push_xgsetF0FC
       8F27  push_xgset30FC
       8F29  push_xgset00FC
       8F2B  push_xgset003C
       8F30  push_xgset300C
       8F35  pop_xgset300C
       8F3A  push_xgsetF000
       8F3F  pop_xgsetF000
       8F44  push_xgsetF00C
       8F4B  pop_xgsetF00C
       8F52  push_xgset303C
       8F59  pop_xgset303C
       8F60  push_xgsetF03C
       8F69  pop_xgsetF03C
       8F72  neg32
       8F7B  long_prolog
       8F89  long_epilog
       8F94  tstzero1
       8F9A  tstzero2
       8FA0  lsl16
       8FA7  lsl32
       8FB3  lsl8
       8FB9  lsr32
       8FC5  asgncblkx
       8FDE  asgnblk
       8FF6  _cmemcpyx
       9002  _cstrlen
       900F  _cstrncpy
       9023  _isprint
       902D  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0104 =    260. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  _mod_address
       0100  __data_start
       0101  _dialnorm_counter
       0102  _input
       0103  _slot_address
       0104  _pslot_address
       0105  _Dolby_card_installed
       0106  _speaker_mute
       0107  _volume_level
       0108  _raw_data_tx
       0109  _SD_ch1_sample_count
       010A  _SD_ch2_sample_count
       010B  _SD_ch3_sample_count
       010C  _SD_ch4_sample_count
       010D  _audio_sync_error_checker
       010F  _audio_sync_error_counter_constant
       0111  _error1
       0112  _sd_clock_phase_error_checker
       0114  _sd_clock_phase_error_counter_constant
       0116  _error2
       0117  _global_reset_error_checker
       0119  _reset_enable
       011A  _error_checker
       011C  _error_counter_constant
       011E  _error0
       011F  _sd_reset_only
       0120  _dip_switch_enabled
       0121  _sd_audio_stable_counter
       0123  _audio_groups_enabled
       0124  _gpi
       0125  _sdi_no_lock_occurred
       0126  _board_revision
       0127  _ad_result
       0129  _ad_flag
       012A  _ad_counter
       012C  _counter
       012D  _alteraMemoryProgrammed
       012E  _data_sync_verified
       012F  _CD
       0130  _lock_status
       0131  _lock_counter
       0133  _x
       0134  _dashboard_enabled
       0135  _create_message
       0136  _no_more_programs
       0137  _datarate_count
       0138  _program_count
       0139  _sdi_change
       013A  _alteraProgReady
       013B  _alteraEraseComplete
       013C  _alteraProgStart
       013D  _fpga_firmware_check
       013E  _pfpga_firmware_check
       013F  _pdialnorm_settings
       0140  _ppcm_delay
       0141  _save_settings
       0142  _pmetadata_delay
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
       015F  _destination_address
       0160  _message_type
       0161  _message_type_response
       0162  _length
       0163  _flags
       0164  _frame_count
       0165  _mob_temp
       0166  _allow_tx
       0167  _completed_CAN_tx
       0168  _command_response
       0169  _start_parameter_dump
       016A  _time_elasped
       016E  _timer_constant
       0172  _message_index
       0173  _MOB_test_buffer
       01A5  _MOB_test_index
       01A6  _MOB_read_buffer
       01D8  _source_test_index
       01D9  _canbus_status
       01DA  _canbus_status_page_hold
       01DB  _reboot_device
       01DC  _upgrade_device
       01DD  _pointer_index
       01DE  _interrupt_counter
       01E0  _dashboard_initializing
       01E1  _tx_interrupt_counter
       01E3  _can_data_rx
       01E5  _dashboard_index
       01E6  _MOB_error_counter
       01E8  _dashboard_count
       01E9  _MOB_buffer_free
       01EA  _MOB_error
       01EB  _Dolby_decoder_functioning
       01EC  _Dolby_card_status
       01ED  _dolby_counter
       01EF  _pDolby_decoder_functioning
       01F0  _cat_error_counter
       01F1  _cat552_map_error_flag
       01F2  _cat552_error_flag
       01F3  _Dolby_card_stable
       01F4  _dolby_audio_cat_error
       01F5  _dolby_audio_cat_error_counter
       01F7  _dolby_error_check_complete
       01F8  _dolby_audio_cat_not_error_counter
       01FA  product.c:supplierName
       01FC  product.c:productType
       01FE  product.c:cardDescriptor
       0200  product.c:mibBaseOid
       0202  product.c:upgradesAllowed
       0203  product.c:ptabOk
       0204  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0204   0944 =   2372. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0204  __bss_start
       0204  _vertical_sync_counter
       0205  _vertical_sync_received
       0206  _Emb_Astatus
       0208  _SD_Astatus_clock_phase
       0209  _Dolby_Astatus
       020A  _Audio_sync_flag
       020B  _aes4_chact
       020C  _aes3_chact
       020D  _aes2_chact
       020E  _aes1_chact
       020F  _calibration_data
       0210  _input_selected
       0211  _audio_status
       0212  _sd_fifo_full
       0213  _group1_mux_detect
       0214  _gpi2_counter
       0215  _gpi1_counter
       0216  _gpi2_release
       0217  _gpi2_pressed
       0218  _gpi1_release
       0219  _gpi1_pressed
       021A  _pgpi2_status
       021B  _pgpi1_status
       021C  _gpi2_status
       021D  _gpi1_status
       021E  _gpo2_active
       021F  _gpo1_active
       0220  _sd_audio_stable
       0221  _dip_switches2
       0222  _dip_switches
       0223  _reset_counter
       0225  _pgpi
       0226  _ad_result_lower
       0227  _ad_result_upper
       0228  _altera_buffer_constant
       022A  _ALTERA_BUFFER_in
       03E2  _ALTERA_BUFFER_out
       059A  _dvb_asi
       059B  _gs1559_locked
       059C  _lock59
       059D  _sdi_format
       059E  _psmpte
       059F  _sd_hd
       05A0  _smpte
       05A1  _rc_byp
       05A2  _Adata
       05A3  _Aformat
       05A4  _Astatus
       05A5  _Response57
       05A9  _Response56
       05AD  _Response55
       05B1  _Response54
       05B5  _Response53
       05B9  _Response52
       05BD  _Response51
       05C1  _Current_Message_Parameter
       05C5  _MenuSet2
       05C9  _MenuSet1
       05CD  _MenuSet
       05D1  _Menu5OID
       05D5  _Menu4OID
       05D9  _Menu3OID
       05DD  _Menu2OID
       05E1  _Menu1OID
       05E5  _Menu0OID
       05E9  _ParamOIDS
       05ED  _Current_Message
       06F1  _pframerate
       06F2  _pdolbye_config
       06F3  _plock625
       06F4  _plock525
       06F5  _plock60_5994
       06F6  _plock720
       06F7  _plock1080
       06F8  _pframe_rate_60
       06F9  _pframe_rate_50
       06FA  _phd
       06FB  _psd
       06FC  _pvanc_detected
       06FD  _ploro_slev
       0705  _ploro_clev
       070D  _pltrt_slev
       0715  _pltrt_clev
       071D  _pdmixmod
       0725  _pxbsi1e
       072D  _pdialnorm
       0735  _plfeon
       073D  _pdsurmod
       0745  _pslev
       074D  _pclev
       0755  _pacmod
       075D  _dolby_card_active4_change
       075E  _dolby_card_active3_change
       075F  _dolby_card_active2_change
       0760  _pdolby_card_active
       0761  _FPGAMajor
       0762  _FPGAMinor
       0763  _FPGABuild
       0764  _FPGALetter
       0765  _productName
       0775  _raw_dolby_card_active
       0776  _dolby_card_active
       0777  _pcm_delay
       0778  _dialnorm_change
       0779  _audio_group_detect
       077A  _loro_slev
       0782  _loro_clev
       078A  _ltrt_slev
       0792  _ltrt_clev
       079A  _dmixmod
       07A2  _xbsi1e
       07AA  _dialnorm
       07B2  _lfeon
       07BA  _dsurmod
       07C2  _slev
       07CA  _clev
       07D2  _bsmod
       07DA  _acmod
       07E2  _program_id
       07EA  _segment_id
       07F2  _pdatarate
       07FA  _datarate
       0802  _framerate
       0803  _dolbye_config
       0804  _aes_volume_lower
       0805  _aes_volume_upper
       0806  _volume_lower
       0807  _volume_upper
       0808  _metadata_delay
       0809  _phd_audio_clock
       080A  _hd_audio_clock
       080B  _aes8_compressed
       080C  _aes7_compressed
       080D  _aes6_compressed
       080E  _aes5_compressed
       080F  _aes4_compressed
       0810  _aes3_compressed
       0811  _aes2_compressed
       0812  _aes1_compressed
       0813  _aes8_format
       0814  _aes7_format
       0815  _aes6_format
       0816  _aes5_format
       0817  _aes4_format
       0818  _aes3_format
       0819  _aes2_format
       081A  _aes1_format
       081B  _pline_number_LSB
       081C  _pline_number_MSB
       081D  _vanc_detected
       081E  _lock60_5994
       081F  _lock625
       0820  _lock525
       0821  _lock720
       0822  _lock1080
       0823  _frame_rate_60
       0824  _frame_rate_50
       0825  _hd
       0826  _sd
       0827  _dialnorm_settings
       0828  _CANPAGE_temp
       0829  _dashboard_counter_buffer
       08F1  _canbus_status_buffer
       0900  _message_test_buffer
       0932  _CANFileUploadPage
       0A57  _MOb_buffer
       0B38  product.c:ptabHeader
       0B48  __bss_end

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
AT90CAN128Driver.o	[ AT90CAN128Driver.c ]
as.o	[ as.c ]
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

