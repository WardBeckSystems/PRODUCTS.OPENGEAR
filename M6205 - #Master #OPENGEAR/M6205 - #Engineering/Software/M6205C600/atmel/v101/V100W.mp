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
                             lit   011A   0B98 =   2968. bytes (rel,con,rom)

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
       08AC  _crcTable
       0BB1  __ctype
       0CB2  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   0CB2   0108 =    264. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0CB2  __idata_start
       0DBA  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0DBA   15A86 =  88710. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       06DD  __start
       06DD  __text_start
       06FF  _exit
       0700  _wait
       0708  _port_init
       0721  _watchdog_init
       0726  _initialization
       073D  _DATA_INITIALIZATION
       075A  _HEX2STRING
       07BE  _INVERT_DATA
       07CA  _INVERT_INT_DATA
       07D5  _MIRROR
       0801  _REFRESH_LEDS
       0B6F  _SHIFT_OUT_LEDS
       0B9F  _AUDIO_SYNC_CHECK
       0BD5  _SD_CLOCK_PHASE_CHECK
       0C5F  _PROCESS_AUDIO_INFORMATION
       0C76  _ALTERA_SORT
       1831  _main
       1AA6  _READ_GPI
       1B05  _DEBOUNCE_GPI1
       1B24  _DEBOUNCE_GPI2
       1B43  _READ_DIP_SWITCHES
       1B47  _PROCESS_DIP_SWITCHES
       1B8B  _SD_RESET
       1BC5  _VOLUME_Table
       1BEA  _ALTERA_ALIGNMENT_CHECK
       1C2D  _SHIFT_OUT
       1C40  _adc_init
       1C4B  _AD_CONVERTER_RESULT
       1C7E  _AD_CONVERTER_SETUP
       1CAB  _ADDRESS_TABLE
       1D8F  _ALTERA_RESET
       1D99  _write_data
       1DAA  _read_data
       1DBA  _read_data1
       1DCA  _read_data2
       1DDA  _ALTERA_read_write
       1DFF  _ALTERA_read_write_data
       1E1A  _init_SHARC
       1E1C  _SHARC_RESET
       1E27  _READ_GS1559_STATUS
       1E33  _PROCESS_SDI_LOCK_STATUS
       1E50  _PROCESS_HD_SD_CONTROL
       1E58  _init_CS8416
       1E70  _CS8416_write_ALL
       1E81  _CS8416_write1
       1E90  _CS8416_write2
       1E9F  _CS8416_write_data
       1EB0  _CS8416_read1
       1EC4  _CS8416_read2
       1ED8  _CS8416_read_data
       1EE8  _CS8416_READ_LOCK_ALL
       1EFF  _RESET_CS8416
       1F5F  _PARAMETER_UPDATE
       2306  _DATA_SETUP
       2421  _CAN_TX_TIMER
       2B6B  _DASHBOARD_RESPONSE_SETUP
       5757  _MESSAGE_CREATOR_WEBSITE_RESPONSE
       579E  _MESSAGE_CREATOR_WEBSITE
       5803  _MESSAGE_CREATOR_SUPPLIER_RESPONSE
       584A  _MESSAGE_CREATOR_SUPPLIER
       58AF  _MESSAGE_CREATOR_PRODUCT_RESPONSE
       58F6  _MESSAGE_CREATOR_PRODUCT
       595B  _MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE
       59AE  _MESSAGE_CREATOR_SOFTWARE_REVISION
       5A13  _MESSAGE_CREATOR_NAME_RESPONSE
       5A5A  _MESSAGE_CREATOR_NAME
       5ABF  _MESSAGE_CREATOR_PARAMETER_24
       5C76  _MESSAGE_CREATOR_PARAMETER_22
       5DE0  _MESSAGE_CREATOR_PARAMETER_23
       5F4C  _MESSAGE_CREATOR_PARAMETER_2D
       5FB1  _MESSAGE_CREATOR_PARAMETER_2D_RESPONSE
       612F  _MESSAGE_CREATOR_PARAMETER_2E
       61EA  _MESSAGE_CREATOR_PARAMETER_2F
       624F  _MESSAGE_CREATOR_PARAMETER_2F_RESPONSE
       63B6  _MESSAGE_CREATOR_PARAMETER_210
       652A  _MESSAGE_CREATOR_PARAMETER_214
       666C  _MESSAGE_CREATOR_PARAMETER_215
       6727  _MESSAGE_CREATOR_PARAMETER_51
       678D  _MESSAGE_CREATOR_PARAMETER_52
       67F3  _MESSAGE_CREATOR_PARAMETER_52_RESPONSE
       683A  _MESSAGE_CREATOR_PARAMETER_615_715_RESPONSE
       6881  _MESSAGE_CREATOR_PARAMETER_53
       68E7  _MESSAGE_CREATOR_PARAMETER_54
       694D  _MESSAGE_CREATOR_PARAMETER_55
       69B2  _MESSAGE_CREATOR_PARAMETER_56
       6A18  _MESSAGE_CREATOR_PARAMETER_57
       6A7D  _MESSAGE_CREATOR_PARAMETER_HEADER
       6BB7  _MESSAGE_CREATOR_PARAMETER_HEADER_RESPONSE
       6C4A  _MESSAGE_CREATOR_PARAMETER_ACMOD
       6D87  _MESSAGE_CREATOR_PARAMETER_ACMOD_RESPONSE
       6E2A  _MESSAGE_CREATOR_PARAMETER_AC3LFEON
       6F4F  _MESSAGE_CREATOR_PARAMETER_AC3LFEON_RESPONSE
       6FF2  _MESSAGE_CREATOR_PARAMETER_DATARATE
       7163  _MESSAGE_CREATOR_PARAMETER_DATARATE_RESPONSE
       7206  _MESSAGE_CREATOR_PARAMETER_AC3CLEV
       7333  _MESSAGE_CREATOR_PARAMETER_AC3CLEV_RESPONSE
       73D6  _MESSAGE_CREATOR_PARAMETER_AC3SLEV
       7503  _MESSAGE_CREATOR_PARAMETER_AC3SLEV_RESPONSE
       75A6  _MESSAGE_CREATOR_PARAMETER_AC3DIALNORM
       7775  _MESSAGE_CREATOR_PARAMETER_AC3DIALNORM_RESPONSE
       7818  _MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM
       793D  _MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM_RESPONSE
       79E0  _MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX
       7B0D  _MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX_RESPONSE
       7BB0  _MESSAGE_CREATOR_PARAMETER_615_715
       7C22  _MESSAGE_CREATOR_PARAMETER_LTRT_CLEV
       7D5F  _MESSAGE_CREATOR_PARAMETER_LTRT_CLEV_RESPONSE
       7E02  _MESSAGE_CREATOR_PARAMETER_LTRT_SLEV
       7F3F  _MESSAGE_CREATOR_PARAMETER_LTRT_SLEV_RESPONSE
       7FE2  _MESSAGE_CREATOR_PARAMETER_LORO_CLEV
       811F  _MESSAGE_CREATOR_PARAMETER_LORO_CLEV_RESPONSE
       81C2  _MESSAGE_CREATOR_PARAMETER_LORO_SLEV
       82FF  _MESSAGE_CREATOR_PARAMETER_LORO_SLEV_RESPONSE
       83A2  _MESSAGE_CREATOR_MENU_NAME1
       83E8  _MESSAGE_CREATOR_MENU_NAME2
       842E  _MESSAGE_CREATOR_MENU_NAME3
       8475  _MESSAGE_CREATOR_MENU_NAME4
       84BC  _MESSAGE_CREATOR_MENU_SET1
       8501  _MESSAGE_CREATOR_MENU_SET2
       8547  _MESSAGE_CREATOR_PARAMETER_41
       85B4  _MESSAGE_CREATOR_PARAMETER_42
       8621  _MESSAGE_CREATOR_PARAMETER_43
       868E  _MESSAGE_CREATOR_PARAMETER_71
       874F  _MESSAGE_CREATOR_PARAMETER_72
       8810  _MESSAGE_CREATOR_PARAMETER_73
       8946  _MESSAGE_CREATOR_PARAMETER_74
       8A7C  _MESSAGE_CREATOR_PARAMETER_75
       8AE5  _MESSAGE_CREATOR_PARAMETER_75_RESPONSE
       8B3D  _MESSAGE_CREATOR_PARAMETER_76
       8BA6  _MESSAGE_CREATOR_PARAMETER_76_RESPONSE
       8BFE  _MESSAGE_CREATOR_PARAMETER_77
       8C67  _MESSAGE_CREATOR_PARAMETER_77_RESPONSE
       8CBE  _MESSAGE_CREATOR_PARAMETER_7F
       8DD6  _MESSAGE_CREATOR_PARAMETER_78
       8E3F  _MESSAGE_CREATOR_PARAMETER_78_RESPONSE
       8E95  _MESSAGE_CREATOR_PARAMETER_7C
       8EFB  _MESSAGE_CREATOR_PARAMETER_7C_RESPONSE
       8F42  _MESSAGE_CREATOR_PARAMETER_7A
       8FA8  _MESSAGE_CREATOR_PARAMETER_7A_RESPONSE
       8FEF  _MESSAGE_CREATOR_PARAMETER_7B
       9055  _MESSAGE_CREATOR_PARAMETER_7B_RESPONSE
       909C  _MESSAGE_CREATOR_PARAMETER_31
       91B6  _SAVE_INFORMATION_EEPROM
       91BD  _SAVE_ALTERA_INFORMATION_EEPROM
       91CB  _RESTORE_INFORMATION_EEPROM
       9276  _MESSAGE_CREATOR_FPGA_SOFTWARE_REVISION_RESPONSE
       93DD  _MESSAGE_CREATOR_FPGA_SOFTWARE_REVISION
       9442  _MESSAGE_CREATOR_MAIN_SOFTWARE_REVISION
       94A7  _init_CAT552
       94A9  _CAT552_RESET
       94B4  _RESET_DOLBY
       94F7  _DOLBY_DECODER_STATUS
       9504  _DOLBY_CAT552_AUDIO_ERROR_CHECK
       955C  _getCANFileUploadType
       955F  _getFileUploadBufferFileType
       9562  _getFileUploadBufferPageNumberMSB
       9565  _getFileUploadBufferPageNumberLSB
       9568  _getFileUploadBufferPageNumber
       956D  _getCANFileUploadCompatibility
       9570  _setFileUploadBufferPageNumber
       958F  _checkCANUploadFileCRCOK
       959E  _compareBuffers
       95B8  _setFPGASoftwareRevision
       95D3  _getFPGASoftwareRevisionMajor
       95D8  _getFPGASoftwareRevisionMinor
       95DD  _getFPGASoftwareRevisionLetter
       95E2  _getFPGASoftwareRevisionBuild
       95E7  _getCANUploadVerifyFailure
       95EA  _clearCANFileUploadHeader
       9627  _timer0_init
       9635  _timer0_ovf_isr
       96CF  _timer1_init
       96F0  _STARTUP_TIME
       979E  _HEARTBEAT_TIME
       97AC  _DASHBOARD_TIME
       97BA  _REFRESH_TIME
       986A  _timer1_ovf_isr
       9957  _can_rx_isr
       9C44  _CANRX
       A0EC  _getMessageCrc
       A119  _getMessageCrc1
       A146  _CAN_setup
       A14C  _CANreset
       A4CF  _CANinit
       A4ED  _MultiFrameMessageTransmission
       A73A  _MultiFrameMessageTransmission1
       A923  _CANTX
       AA16  _CANTX_BUFFER_CHECK
       AA70  _MOB_ERROR_CHECKER
       AA97  _STANDBY_MODE
       AA9D  _ENABLE_MODE
       AABC  _CAN_FUNCTIONS
       AAF3  _readFlashBytes
       AB19  _readFlashString
       AB4E  _copyConstString
       AB73  _readSupplierName
       AB9A  _getSupplierName
       ABB3  _readHardwareType
       ABC8  _getHardwareType
       ABD9  _readProductType
       ABFE  _getProductType
       AC17  _readSerialNumber
       AC2C  _getSerialNumber
       AC43  _readMibBaseOid
       AC58  _getMibBaseOid
       AC78  _readProductName
       AC94  _getProductName
       ACAD  _getCardDescriptor
       ACBD  _isSupportedUpgrade
       ACD0  _setBaseProductInfo
       AD13  _eepromReadByte
       AD1A  __eepromWriteByte
       AD22  _eepromWriteByte
       AD30  _asMain
       AD35  _asPageProgramStart
       AD4F  _asInit
       ADC8  _asProgramStart
       ADE9  _asProgramDone
       AE33  _asProg
       AFAF  _asBulkErase
       B00D  _asVerify
       B0CB  _asProgramByteLsb
       B101  _asProgramByteMsb
       B119  _asReadByteLsb
       B15C  _asReadByteMsb
       B16E  _asLsbToMsb
       B197  _atmelReadPin
       B1DB  _atmelWrite
       B1F9  _atmelIOPortInit
       B242  push_arg4
       B244  push_arg2
       B247  asr16
       B24E  asr32
       B25A  div32u
       B25C  mod32u
       B260  div32s
       B262  mod32s
       B28E  long_div_prolog
       B2A1  long_div_epilog
       B2B1  tst_R16_R19
       B2B6  tst_R24_R27
       B2BB  neg_R24_R27
       B2C4  empy16s
       B2D4  empy32s
       B2D4  empy32u
       B308  pop_xgset003C
       B30D  pop_xgsetF0FC
       B318  push_xgsetF0FC
       B31A  push_xgset30FC
       B31C  push_xgset00FC
       B31E  push_xgset003C
       B323  push_xgset300C
       B328  pop_xgset300C
       B32D  push_xgsetF000
       B332  pop_xgsetF000
       B337  push_xgsetF00C
       B33E  pop_xgsetF00C
       B345  push_xgset303C
       B34C  pop_xgset303C
       B353  push_xgsetF03C
       B35C  pop_xgsetF03C
       B365  neg32
       B36E  long_prolog
       B37C  long_epilog
       B387  tstzero1
       B38D  tstzero2
       B393  lsl16
       B39A  lsl32
       B3A6  lsl8
       B3AC  lsr32
       B3B8  asgncblkx
       B3D1  asgnblk
       B3E9  _cmemcpyx
       B3F5  _cstrlen
       B402  _cstrncpy
       B416  _isprint
       B420  __text_end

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
                             bss   0208   0946 =   2374. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0208  __bss_start
       0208  _Asmpte
       0209  _vertical_sync_counter
       020A  _vertical_sync_received
       020B  _Emb_Astatus
       020D  _SD_Astatus_clock_phase
       020E  _Dolby_Astatus
       020F  _Audio_sync_flag
       0210  _aes4_chact
       0211  _aes3_chact
       0212  _aes2_chact
       0213  _aes1_chact
       0214  _calibration_data
       0215  _input_selected
       0216  _audio_status
       0217  _input
       0218  _sd_fifo_full
       0219  _group1_mux_detect
       021A  _gpi2_counter
       021C  _gpi1_counter
       021E  _gpi2_release
       021F  _gpi2_pressed
       0220  _gpi1_release
       0221  _gpi1_pressed
       0222  _gpi2_status
       0223  _gpi1_status
       0224  _gpo2_active
       0225  _gpo1_active
       0226  _sd_audio_stable
       0227  _dip_switches
       0228  _reset_counter
       022A  _pgpi
       022B  _ad_result_lower
       022C  _ad_result_upper
       022D  _altera_buffer_constant
       022F  _ALTERA_BUFFER_in
       03E7  _ALTERA_BUFFER_out
       059F  _dvb_asi
       05A0  _gs1559_locked
       05A1  _lock59
       05A2  _sdi_format
       05A3  _psmpte
       05A4  _sd_hd
       05A5  _smpte
       05A6  _rc_byp
       05A7  _Adata
       05A8  _Aformat
       05A9  _Astatus
       05AA  _Response57
       05AE  _Response56
       05B2  _Response55
       05B6  _Response54
       05BA  _Response53
       05BE  _Response52
       05C2  _Response51
       05C6  _Current_Message_Parameter
       05CA  _MenuSet2
       05CE  _MenuSet1
       05D2  _MenuSet
       05D6  _Menu5OID
       05DA  _Menu4OID
       05DE  _Menu3OID
       05E2  _Menu2OID
       05E6  _Menu1OID
       05EA  _Menu0OID
       05EE  _ParamOIDS
       05F2  _Current_Message
       06F6  _pframerate
       06F7  _pdolbye_config
       06F8  _plock625
       06F9  _plock525
       06FA  _plock60_5994
       06FB  _plock720
       06FC  _plock1080
       06FD  _pframe_rate_60
       06FE  _pframe_rate_50
       06FF  _phd
       0700  _psd
       0701  _pvanc_detected
       0702  _ploro_slev
       070A  _ploro_clev
       0712  _pltrt_slev
       071A  _pltrt_clev
       0722  _pdmixmod
       072A  _pxbsi1e
       0732  _pdialnorm
       073A  _plfeon
       0742  _pdsurmod
       074A  _pslev
       0752  _pclev
       075A  _pacmod
       0762  _dolby_card_active4_change
       0763  _dolby_card_active3_change
       0764  _dolby_card_active2_change
       0765  _pdolby_card_active
       0766  _FPGAMajor
       0767  _FPGAMinor
       0768  _FPGABuild
       0769  _FPGALetter
       076A  _dashboard_communications
       076B  _productName
       077B  _raw_dolby_card_active
       077C  _dolby_card_active
       077D  _pcm_delay
       077E  _dialnorm_change
       077F  _audio_group_detect
       0780  _loro_slev
       0788  _loro_clev
       0790  _ltrt_slev
       0798  _ltrt_clev
       07A0  _dmixmod
       07A8  _xbsi1e
       07B0  _dialnorm
       07B8  _lfeon
       07C0  _dsurmod
       07C8  _slev
       07D0  _clev
       07D8  _bsmod
       07E0  _acmod
       07E8  _program_id
       07F0  _segment_id
       07F8  _pdatarate
       0800  _datarate
       0808  _framerate
       0809  _dolbye_config
       080A  _aes_volume_lower
       080B  _aes_volume_upper
       080C  _volume_lower
       080D  _volume_upper
       080E  _phd_audio_clock
       080F  _hd_audio_clock
       0810  _aes8_compressed
       0811  _aes7_compressed
       0812  _aes6_compressed
       0813  _aes5_compressed
       0814  _aes4_compressed
       0815  _aes3_compressed
       0816  _aes2_compressed
       0817  _aes1_compressed
       0818  _aes8_format
       0819  _aes7_format
       081A  _aes6_format
       081B  _aes5_format
       081C  _aes4_format
       081D  _aes3_format
       081E  _aes2_format
       081F  _aes1_format
       0820  _pline_number_LSB
       0821  _pline_number_MSB
       0822  _vanc_detected
       0823  _lock60_5994
       0824  _lock625
       0825  _lock525
       0826  _lock720
       0827  _lock1080
       0828  _frame_rate_60
       0829  _frame_rate_50
       082A  _hd
       082B  _sd
       082C  _dialnorm_settings
       082D  _CANPAGE_temp
       082E  _dashboard_counter_buffer
       08F6  _canbus_status_buffer
       0905  _message_test_buffer
       0937  _CANFileUploadPage
       0A5D  _MOb_buffer
       0B3E  product.c:ptabHeader
       0B4E  __bss_end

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

