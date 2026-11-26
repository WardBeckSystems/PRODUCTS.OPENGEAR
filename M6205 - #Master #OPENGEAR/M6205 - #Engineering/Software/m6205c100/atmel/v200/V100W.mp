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
                             lit   011A   0BAC =   2988. bytes (rel,con,rom)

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
       08C0  _crcTable
       0BC5  __ctype
       0CC6  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   0CC6   0108 =    264. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0CC6  __idata_start
       0DCE  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0DCE   15F2C =  89900. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       06E7  __start
       06E7  __text_start
       0709  _exit
       070A  _wait
       0712  _port_init
       072B  _watchdog_init
       0730  _initialization
       0747  _DATA_INITIALIZATION
       0764  _HEX2STRING
       07C8  _INVERT_DATA
       07D4  _INVERT_INT_DATA
       07DF  _MIRROR
       080B  _REFRESH_LEDS
       0B79  _SHIFT_OUT_LEDS
       0BA9  _AUDIO_SYNC_CHECK
       0BDF  _SD_CLOCK_PHASE_CHECK
       0C69  _PROCESS_AUDIO_INFORMATION
       0C80  _ALTERA_SORT
       1846  _main
       1AA0  _READ_GPI
       1AFF  _DEBOUNCE_GPI1
       1B1E  _DEBOUNCE_GPI2
       1B3D  _READ_DIP_SWITCHES
       1B41  _PROCESS_DIP_SWITCHES
       1B85  _SD_RESET
       1BBF  _VOLUME_Table
       1BE4  _ALTERA_ALIGNMENT_CHECK
       1C27  _SHIFT_OUT
       1C3A  _adc_init
       1C45  _AD_CONVERTER_RESULT
       1C78  _AD_CONVERTER_SETUP
       1CA5  _ADDRESS_TABLE
       1D89  _ALTERA_RESET
       1D93  _write_data
       1DA4  _read_data
       1DB4  _read_data1
       1DC4  _read_data2
       1DD4  _ALTERA_read_write
       1DF9  _ALTERA_read_write_data
       1E14  _init_SHARC
       1E16  _SHARC_RESET
       1E21  _READ_GS1559_STATUS
       1E2D  _PROCESS_SDI_LOCK_STATUS
       1E4A  _PROCESS_HD_SD_CONTROL
       1E52  _init_CS8416
       1E6A  _CS8416_write_ALL
       1E7B  _CS8416_write1
       1E8A  _CS8416_write2
       1E99  _CS8416_write_data
       1EAA  _CS8416_read1
       1EBE  _CS8416_read2
       1ED2  _CS8416_read_data
       1EE2  _CS8416_READ_LOCK_ALL
       1EF9  _RESET_CS8416
       1F59  _PARAMETER_UPDATE
       2328  _DATA_SETUP
       2443  _CAN_TX_TIMER
       2C2A  _DASHBOARD_RESPONSE_SETUP
       589C  _MESSAGE_CREATOR_WEBSITE_RESPONSE
       58E3  _MESSAGE_CREATOR_WEBSITE
       5948  _MESSAGE_CREATOR_SUPPLIER_RESPONSE
       598F  _MESSAGE_CREATOR_SUPPLIER
       59F4  _MESSAGE_CREATOR_PRODUCT_RESPONSE
       5A3B  _MESSAGE_CREATOR_PRODUCT
       5AA0  _MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE
       5AF3  _MESSAGE_CREATOR_SOFTWARE_REVISION
       5B58  _MESSAGE_CREATOR_NAME_RESPONSE
       5B9F  _MESSAGE_CREATOR_NAME
       5C04  _MESSAGE_CREATOR_PARAMETER_24
       5DBB  _MESSAGE_CREATOR_PARAMETER_22
       5F25  _MESSAGE_CREATOR_PARAMETER_23
       6091  _MESSAGE_CREATOR_PARAMETER_2D
       60F6  _MESSAGE_CREATOR_PARAMETER_2D_RESPONSE
       6274  _MESSAGE_CREATOR_PARAMETER_2E
       632F  _MESSAGE_CREATOR_PARAMETER_2F
       6394  _MESSAGE_CREATOR_PARAMETER_2F_RESPONSE
       64FB  _MESSAGE_CREATOR_PARAMETER_210
       666F  _MESSAGE_CREATOR_PARAMETER_214
       67B1  _MESSAGE_CREATOR_PARAMETER_215
       686C  _MESSAGE_CREATOR_PARAMETER_51
       68D2  _MESSAGE_CREATOR_PARAMETER_52
       6938  _MESSAGE_CREATOR_PARAMETER_52_RESPONSE
       697F  _MESSAGE_CREATOR_PARAMETER_615_715_RESPONSE
       69C6  _MESSAGE_CREATOR_PARAMETER_53
       6A2C  _MESSAGE_CREATOR_PARAMETER_54
       6A92  _MESSAGE_CREATOR_PARAMETER_55
       6AF7  _MESSAGE_CREATOR_PARAMETER_56
       6B5D  _MESSAGE_CREATOR_PARAMETER_57
       6BC2  _MESSAGE_CREATOR_PARAMETER_HEADER
       6CFC  _MESSAGE_CREATOR_PARAMETER_HEADER_RESPONSE
       6D8F  _MESSAGE_CREATOR_PARAMETER_ACMOD
       6ECC  _MESSAGE_CREATOR_PARAMETER_ACMOD_RESPONSE
       6F6F  _MESSAGE_CREATOR_PARAMETER_AC3LFEON
       7094  _MESSAGE_CREATOR_PARAMETER_AC3LFEON_RESPONSE
       7137  _MESSAGE_CREATOR_PARAMETER_DATARATE
       72A8  _MESSAGE_CREATOR_PARAMETER_DATARATE_RESPONSE
       734B  _MESSAGE_CREATOR_PARAMETER_AC3CLEV
       7478  _MESSAGE_CREATOR_PARAMETER_AC3CLEV_RESPONSE
       751B  _MESSAGE_CREATOR_PARAMETER_AC3SLEV
       7648  _MESSAGE_CREATOR_PARAMETER_AC3SLEV_RESPONSE
       76EB  _MESSAGE_CREATOR_PARAMETER_AC3DIALNORM
       78BA  _MESSAGE_CREATOR_PARAMETER_AC3DIALNORM_RESPONSE
       795D  _MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM
       7A82  _MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM_RESPONSE
       7B25  _MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX
       7C52  _MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX_RESPONSE
       7CF5  _MESSAGE_CREATOR_PARAMETER_615_715
       7D67  _MESSAGE_CREATOR_PARAMETER_LTRT_CLEV
       7EA4  _MESSAGE_CREATOR_PARAMETER_LTRT_CLEV_RESPONSE
       7F47  _MESSAGE_CREATOR_PARAMETER_LTRT_SLEV
       8084  _MESSAGE_CREATOR_PARAMETER_LTRT_SLEV_RESPONSE
       8127  _MESSAGE_CREATOR_PARAMETER_LORO_CLEV
       8264  _MESSAGE_CREATOR_PARAMETER_LORO_CLEV_RESPONSE
       8307  _MESSAGE_CREATOR_PARAMETER_LORO_SLEV
       8444  _MESSAGE_CREATOR_PARAMETER_LORO_SLEV_RESPONSE
       84E7  _MESSAGE_CREATOR_MENU_NAME1
       852D  _MESSAGE_CREATOR_MENU_NAME2
       8573  _MESSAGE_CREATOR_MENU_NAME3
       85BA  _MESSAGE_CREATOR_MENU_NAME4
       8601  _MESSAGE_CREATOR_MENU_SET1
       8646  _MESSAGE_CREATOR_MENU_SET2
       868C  _MESSAGE_CREATOR_PARAMETER_41
       86F9  _MESSAGE_CREATOR_PARAMETER_42
       8766  _MESSAGE_CREATOR_PARAMETER_43
       87D3  _MESSAGE_CREATOR_PARAMETER_71
       8894  _MESSAGE_CREATOR_PARAMETER_72
       8955  _MESSAGE_CREATOR_PARAMETER_73
       8A8B  _MESSAGE_CREATOR_PARAMETER_74
       8BC1  _MESSAGE_CREATOR_PARAMETER_75
       8C2A  _MESSAGE_CREATOR_PARAMETER_75_RESPONSE
       8C82  _MESSAGE_CREATOR_PARAMETER_76
       8CEB  _MESSAGE_CREATOR_PARAMETER_76_RESPONSE
       8D43  _MESSAGE_CREATOR_PARAMETER_77
       8DAC  _MESSAGE_CREATOR_PARAMETER_77_RESPONSE
       8E03  _MESSAGE_CREATOR_PARAMETER_7F
       8F1B  _MESSAGE_CREATOR_PARAMETER_710
       9033  _MESSAGE_CREATOR_PARAMETER_78
       909C  _MESSAGE_CREATOR_PARAMETER_78_RESPONSE
       90F2  _MESSAGE_CREATOR_PARAMETER_7C
       9158  _MESSAGE_CREATOR_PARAMETER_7C_RESPONSE
       919F  _MESSAGE_CREATOR_PARAMETER_7A
       9205  _MESSAGE_CREATOR_PARAMETER_7A_RESPONSE
       924C  _MESSAGE_CREATOR_PARAMETER_7B
       92B2  _MESSAGE_CREATOR_PARAMETER_7B_RESPONSE
       92F9  _MESSAGE_CREATOR_PARAMETER_31
       9413  _SAVE_INFORMATION_EEPROM
       941A  _SAVE_ALTERA_INFORMATION_EEPROM
       9428  _RESTORE_INFORMATION_EEPROM
       94D3  _MESSAGE_CREATOR_FPGA_SOFTWARE_REVISION_RESPONSE
       963A  _MESSAGE_CREATOR_FPGA_SOFTWARE_REVISION
       969F  _MESSAGE_CREATOR_MAIN_SOFTWARE_REVISION
       9704  _init_CAT552
       9706  _CAT552_RESET
       9711  _RESET_DOLBY
       9754  _DOLBY_DECODER_STATUS
       9761  _DOLBY_CAT552_AUDIO_ERROR_CHECK
       97B9  _getCANFileUploadType
       97BC  _getFileUploadBufferFileType
       97BF  _getFileUploadBufferPageNumberMSB
       97C2  _getFileUploadBufferPageNumberLSB
       97C5  _getFileUploadBufferPageNumber
       97CA  _getCANFileUploadCompatibility
       97CD  _setFileUploadBufferPageNumber
       97EC  _checkCANUploadFileCRCOK
       97FB  _compareBuffers
       9815  _setFPGASoftwareRevision
       9830  _getFPGASoftwareRevisionMajor
       9835  _getFPGASoftwareRevisionMinor
       983A  _getFPGASoftwareRevisionLetter
       983F  _getFPGASoftwareRevisionBuild
       9844  _getCANUploadVerifyFailure
       9847  _clearCANFileUploadHeader
       9884  _timer0_init
       9892  _timer0_ovf_isr
       992C  _timer1_init
       994D  _STARTUP_TIME
       99FB  _HEARTBEAT_TIME
       9A09  _DASHBOARD_TIME
       9A17  _REFRESH_TIME
       9AC7  _timer1_ovf_isr
       9BB4  _can_rx_isr
       9EA1  _CANRX
       A349  _getMessageCrc
       A376  _getMessageCrc1
       A3A3  _CAN_setup
       A3A9  _CANreset
       A72C  _CANinit
       A74A  _MultiFrameMessageTransmission
       A997  _MultiFrameMessageTransmission1
       AB80  _CANTX
       AC73  _CANTX_BUFFER_CHECK
       ACCD  _MOB_ERROR_CHECKER
       ACF4  _STANDBY_MODE
       ACFA  _ENABLE_MODE
       AD19  _CAN_FUNCTIONS
       AD50  _readFlashBytes
       AD76  _readFlashString
       ADAB  _copyConstString
       ADD0  _readSupplierName
       ADF7  _getSupplierName
       AE10  _readHardwareType
       AE25  _getHardwareType
       AE36  _readProductType
       AE5B  _getProductType
       AE74  _readSerialNumber
       AE89  _getSerialNumber
       AEA0  _readMibBaseOid
       AEB5  _getMibBaseOid
       AED5  _readProductName
       AEF1  _getProductName
       AF0A  _getCardDescriptor
       AF1A  _isSupportedUpgrade
       AF2D  _setBaseProductInfo
       AF70  _eepromReadByte
       AF77  __eepromWriteByte
       AF7F  _eepromWriteByte
       AF8D  _asMain
       AF92  _asPageProgramStart
       AFAC  _asInit
       B025  _asProgramStart
       B046  _asProgramDone
       B090  _asProg
       B20C  _asBulkErase
       B26A  _asVerify
       B328  _asProgramByteLsb
       B35E  _asProgramByteMsb
       B376  _asReadByteLsb
       B3B9  _asReadByteMsb
       B3CB  _asLsbToMsb
       B3F4  _atmelReadPin
       B438  _atmelWrite
       B456  _atmelIOPortInit
       B49F  push_arg4
       B4A1  push_arg2
       B4A4  asr16
       B4AB  asr32
       B4B7  div32u
       B4B9  mod32u
       B4BD  div32s
       B4BF  mod32s
       B4EB  long_div_prolog
       B4FE  long_div_epilog
       B50E  tst_R16_R19
       B513  tst_R24_R27
       B518  neg_R24_R27
       B521  empy16s
       B531  empy32u
       B531  empy32s
       B565  pop_xgset003C
       B56A  pop_xgsetF0FC
       B575  push_xgsetF0FC
       B577  push_xgset30FC
       B579  push_xgset00FC
       B57B  push_xgset003C
       B580  push_xgset300C
       B585  pop_xgset300C
       B58A  push_xgsetF000
       B58F  pop_xgsetF000
       B594  push_xgsetF00C
       B59B  pop_xgsetF00C
       B5A2  push_xgset303C
       B5A9  pop_xgset303C
       B5B0  push_xgsetF03C
       B5B9  pop_xgsetF03C
       B5C2  neg32
       B5CB  long_prolog
       B5D9  long_epilog
       B5E4  tstzero1
       B5EA  tstzero2
       B5F0  lsl16
       B5F7  lsl32
       B603  lsl8
       B609  lsr32
       B615  asgncblkx
       B62E  asgnblk
       B646  _cmemcpyx
       B652  _cstrlen
       B65F  _cstrncpy
       B673  _isprint
       B67D  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0108 =    264. bytes (rel,con,ram)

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
       0130  _alteraMemoryProgrammed
       0131  _data_sync_verified
       0132  _CD
       0133  _lock_status
       0134  _lock_counter
       0136  _x
       0137  _dashboard_enabled
       0138  _create_message
       0139  _no_more_programs
       013A  _datarate_count
       013B  _program_count
       013C  _sdi_change
       013D  _alteraProgReady
       013E  _alteraEraseComplete
       013F  _alteraProgStart
       0140  _fpga_firmware_check
       0141  _pfpga_firmware_check
       0142  _restore_start
       0143  _restart_sent
       0144  _pdialnorm_settings
       0145  _ppcm_delay
       0146  _save_settings
       0147  _line_number_MSB
       0148  _line_number_LSB
       0149  _max_programs
       014A  _parameter_change
       014B  _parameter_tx_complete
       014C  _parameter_refresh
       014D  _aes1_lock
       014E  _aes2_lock
       014F  _aes3_lock
       0150  _aes4_lock
       0151  _aes5_lock
       0152  _aes6_lock
       0153  _aes7_lock
       0154  _aes8_lock
       0155  _aes_lock1
       0156  _aes_lock2
       0157  _paes1_lock
       0158  _paes2_lock
       0159  _paes3_lock
       015A  _paes4_lock
       015B  _paes5_lock
       015C  _paes6_lock
       015D  _paes7_lock
       015E  _paes8_lock
       015F  _paes_lock1
       0160  _paes_lock2
       0161  _psdi_format
       0162  _frame_tx
       0163  _Dolby_decoder_functioning
       0164  _Dolby_card_status
       0165  _dolby_counter
       0167  _pDolby_decoder_functioning
       0168  _cat_error_counter
       0169  _cat552_map_error_flag
       016A  _cat552_error_flag
       016B  _Dolby_card_stable
       016C  _dolby_audio_cat_error
       016D  _dolby_audio_cat_error_counter
       016F  _dolby_error_check_complete
       0170  _dolby_audio_cat_not_error_counter
       0172  _destination_address
       0173  _message_type
       0174  _message_type_response
       0175  _length
       0176  _flags
       0177  _frame_count
       0178  _mob_temp
       0179  _allow_tx
       017A  _completed_CAN_tx
       017B  _command_response
       017C  _start_parameter_dump
       017D  _time_elasped
       0181  _timer_constant
       0185  _message_index
       0186  _MOB_test_buffer
       01B8  _MOB_test_index
       01B9  _MOB_read_buffer
       01EB  _source_test_index
       01EC  _canbus_status
       01ED  _canbus_status_page_hold
       01EE  _reboot_device
       01EF  _upgrade_device
       01F0  _pointer_index
       01F1  _interrupt_counter
       01F3  _dashboard_initializing
       01F4  _tx_interrupt_counter
       01F6  _can_data_rx
       01F8  _dashboard_index
       01F9  _MOB_error_counter
       01FB  _dashboard_count
       01FC  _MOB_buffer_free
       01FD  _MOB_error
       01FE  product.c:supplierName
       0200  product.c:productType
       0202  product.c:cardDescriptor
       0204  product.c:mibBaseOid
       0206  product.c:upgradesAllowed
       0207  product.c:ptabOk
       0208  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0208   0945 =   2373. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0208  _vertical_sync_counter
       0208  __bss_start
       0209  _vertical_sync_received
       020A  _Emb_Astatus
       020C  _SD_Astatus_clock_phase
       020D  _Dolby_Astatus
       020E  _Audio_sync_flag
       020F  _aes4_chact
       0210  _aes3_chact
       0211  _aes2_chact
       0212  _aes1_chact
       0213  _calibration_data
       0214  _input_selected
       0215  _audio_status
       0216  _input
       0217  _sd_fifo_full
       0218  _group1_mux_detect
       0219  _gpi2_counter
       021B  _gpi1_counter
       021D  _gpi2_release
       021E  _gpi2_pressed
       021F  _gpi1_release
       0220  _gpi1_pressed
       0221  _gpi2_status
       0222  _gpi1_status
       0223  _gpo2_active
       0224  _gpo1_active
       0225  _sd_audio_stable
       0226  _dip_switches
       0227  _reset_counter
       0229  _pgpi
       022A  _ad_result_lower
       022B  _ad_result_upper
       022C  _altera_buffer_constant
       022E  _ALTERA_BUFFER_in
       03E6  _ALTERA_BUFFER_out
       059E  _dvb_asi
       059F  _gs1559_locked
       05A0  _lock59
       05A1  _sdi_format
       05A2  _psmpte
       05A3  _sd_hd
       05A4  _smpte
       05A5  _rc_byp
       05A6  _Adata
       05A7  _Aformat
       05A8  _Astatus
       05A9  _Response57
       05AD  _Response56
       05B1  _Response55
       05B5  _Response54
       05B9  _Response53
       05BD  _Response52
       05C1  _Response51
       05C5  _Current_Message_Parameter
       05C9  _MenuSet2
       05CD  _MenuSet1
       05D1  _MenuSet
       05D5  _Menu5OID
       05D9  _Menu4OID
       05DD  _Menu3OID
       05E1  _Menu2OID
       05E5  _Menu1OID
       05E9  _Menu0OID
       05ED  _ParamOIDS
       05F1  _Current_Message
       06F5  _pframerate
       06F6  _pdolbye_config
       06F7  _plock625
       06F8  _plock525
       06F9  _plock60_5994
       06FA  _plock720
       06FB  _plock1080
       06FC  _pframe_rate_60
       06FD  _pframe_rate_50
       06FE  _phd
       06FF  _psd
       0700  _pvanc_detected
       0701  _ploro_slev
       0709  _ploro_clev
       0711  _pltrt_slev
       0719  _pltrt_clev
       0721  _pdmixmod
       0729  _pxbsi1e
       0731  _pdialnorm
       0739  _plfeon
       0741  _pdsurmod
       0749  _pslev
       0751  _pclev
       0759  _pacmod
       0761  _dolby_card_active4_change
       0762  _dolby_card_active3_change
       0763  _dolby_card_active2_change
       0764  _pdolby_card_active
       0765  _FPGAMajor
       0766  _FPGAMinor
       0767  _FPGABuild
       0768  _FPGALetter
       0769  _dashboard_communications
       076A  _productName
       077A  _raw_dolby_card_active
       077B  _dolby_card_active
       077C  _pcm_delay
       077D  _dialnorm_change
       077E  _audio_group_detect
       077F  _loro_slev
       0787  _loro_clev
       078F  _ltrt_slev
       0797  _ltrt_clev
       079F  _dmixmod
       07A7  _xbsi1e
       07AF  _dialnorm
       07B7  _lfeon
       07BF  _dsurmod
       07C7  _slev
       07CF  _clev
       07D7  _bsmod
       07DF  _acmod
       07E7  _program_id
       07EF  _segment_id
       07F7  _pdatarate
       07FF  _datarate
       0807  _framerate
       0808  _dolbye_config
       0809  _aes_volume_lower
       080A  _aes_volume_upper
       080B  _volume_lower
       080C  _volume_upper
       080D  _phd_audio_clock
       080E  _hd_audio_clock
       080F  _aes8_compressed
       0810  _aes7_compressed
       0811  _aes6_compressed
       0812  _aes5_compressed
       0813  _aes4_compressed
       0814  _aes3_compressed
       0815  _aes2_compressed
       0816  _aes1_compressed
       0817  _aes8_format
       0818  _aes7_format
       0819  _aes6_format
       081A  _aes5_format
       081B  _aes4_format
       081C  _aes3_format
       081D  _aes2_format
       081E  _aes1_format
       081F  _pline_number_LSB
       0820  _pline_number_MSB
       0821  _vanc_detected
       0822  _lock60_5994
       0823  _lock625
       0824  _lock525
       0825  _lock720
       0826  _lock1080
       0827  _frame_rate_60
       0828  _frame_rate_50
       0829  _hd
       082A  _sd
       082B  _dialnorm_settings
       082C  _CANPAGE_temp
       082D  _dashboard_counter_buffer
       08F5  _canbus_status_buffer
       0904  _message_test_buffer
       0936  _CANFileUploadPage
       0A5C  _MOb_buffer
       0B3D  product.c:ptabHeader
       0B4D  __bss_end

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
CAN-05.o	[ CAN ]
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

