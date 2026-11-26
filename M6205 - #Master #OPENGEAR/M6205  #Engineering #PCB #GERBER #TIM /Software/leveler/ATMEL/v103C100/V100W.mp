NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                        func_lit   0094   0050 =     80. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0094  __func_lit_start
       00E4  __func_lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             lit   00E4   0D8A =   3466. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       00E4  _crcTable
       00E4  __lit_start
       02E4  _MenuName_Message
       02F2  _MenuName0_Message
       0302  _MenuName1_Message
       0317  _MenuName2_Message
       0326  _MenuName3_Message
       0332  _Menu0OID_Message
       0344  _Menu1OID_Message
       0350  _Menu2OID_Message
       036C  _Menu3OID_Message
       0386  _Menu4OID_Message
       0394  _MenuSet_Message
       039F  _MenuSet1_Message
       03AB  _ParamOIDS_Message
       03EB  _ParamProductName_Message
       03F6  _ParamName_Message
       041A  _ParamManuName_Message
       0430  _ParamBoardRev_Message
       043A  _ParamWebsite_Message
       0450  _ParameterWebsite_Message
       0465  _ParameterProduct_Message
       047A  _ParameterName_Message
       048C  _ParameterManu_Message
       04A6  _ParameterBoard_Message
       04BD  _ParameterSoftware_Message
       04D7  _Parameter24_Message
       0508  _Parameter21_Message
       055C  _Parameter22_Message
       05BF  _Parameter23_Message
       0622  _Parameter25_Message
       0681  _Parameter26_Message
       06E0  _Parameter27_Message
       073F  _Parameter28_Message
       079E  _Parameter29_Message
       07FD  _Parameter2A_Message
       085C  _Parameter2B_Message
       08BB  _Parameter2C_Message
       091A  _Parameter31_Message
       09A0  _Response31_Message
       09B4  _Parameter32_Message
       09C7  _Response32_Message
       0A06  _Parameter33_Message
       0AF9  _Parameter34_Message
       0B16  _Parameter35_Message
       0B41  _Parameter3C_Message
       0B42  _Parameter3D_Message
       0B43  _Parameter3E_Message
       0B44  _Parameter31A_Message
       0C38  _Parameter41_Message
       0C4D  _Response41_Message
       0C53  _Parameter31B_Message
       0C7A  _Parameter31C_Message
       0C99  _Parameter31D_Message
       0CB7  _Parameter31E_Message
       0D07  _Parameter31F_Message
       0D26  _Parameter323_Message
       0D6D  __ctype
       0E6E  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   0E6E   01BE =    446. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0E6E  __idata_start
       102C  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   102C   BDD8 =  48600. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0816  __start
       0816  __text_start
       0838  _exit
       0839  _wait
       0841  _port_init
       085B  _watchdog_init
       0860  _initialization
       0877  _DATA_INITIALIZATION
       0882  _HEX2STRING
       08E6  _INVERT_DATA
       08F2  _INVERT_INT_DATA
       08FD  _MIRROR
       0929  _REFRESH_LEDS
       0C2E  _AUDIO_SYNC_CHECK
       0C64  _SD_CLOCK_PHASE_CHECK
       0CEE  _PROCESS_AUDIO_INFORMATION
       0D05  _ALTERA_SORT
       18CB  _main
       1AF6  _READ_GPI
       1B55  _DEBOUNCE_GPI1
       1B74  _DEBOUNCE_GPI2
       1B93  _READ_DIP_SWITCHES
       1B97  _PROCESS_DIP_SWITCHES
       1BDB  _SD_RESET
       1C15  _VOLUME_Table
       1C3A  _ALTERA_ALIGNMENT_CHECK
       1C7D  _adc_init
       1C88  _AD_CONVERTER_RESULT
       1CBB  _AD_CONVERTER_SETUP
       1CE8  _ADDRESS_TABLE
       1DCC  _ALTERA_RESET
       1DD6  _write_data
       1DE7  _read_data
       1DF7  _read_data1
       1E07  _read_data2
       1E17  _ALTERA_read_write
       1E3C  _ALTERA_read_write_data
       1E57  _init_SHARC
       1E59  _SHARC_RESET
       1E64  _READ_GS1559_STATUS
       1E70  _PROCESS_SDI_LOCK_STATUS
       1E8D  _PROCESS_HD_SD_CONTROL
       1E95  _init_CS8416
       1EAD  _CS8416_write_ALL
       1EBE  _CS8416_write1
       1ECD  _CS8416_write2
       1EDC  _CS8416_write_data
       1EED  _CS8416_read1
       1F01  _CS8416_read2
       1F15  _CS8416_read_data
       1F25  _CS8416_READ_LOCK_ALL
       1F3C  _RESET_CS8416
       1F9C  _MultiFrameMessageReception
       2175  _timer0_init
       2183  _timer0_ovf_isr
       221D  _timer1_init
       223E  _STARTUP_TIME
       22EC  _HEARTBEAT_TIME
       22FA  _DASHBOARD_TIME
       2308  _REFRESH_TIME
       23B8  _timer1_ovf_isr
       24A5  _can_rx_isr
       2743  _CANRX
       2855  _getMessageCrc
       2882  _getMessageCrc1
       28AF  _CANreset
       2AF7  _CAN_setup
       2AFD  _CANinit
       2B1B  _MultiFrameMessageTransmission
       2D68  _MultiFrameMessageTransmission1
       2F51  _CANTX
       3044  _CANTX_BUFFER_CHECK
       309E  _MOB_ERROR_CHECKER
       30C5  _STANDBY_MODE
       30CB  _ENABLE_MODE
       30EA  _CAN_FUNCTIONS
       310D  _init_CAT552
       310F  _CAT552_RESET
       311A  _RESET_DOLBY
       315D  _DOLBY_DECODER_STATUS
       316A  _DOLBY_CAT552_AUDIO_ERROR_CHECK
       31C2  _PARAMETER_UPDATE
       31DA  _DATA_SETUP
       36F5  _CAN_TX_TIMER
       3D63  _DASHBOARD_RESPONSE_SETUP
       61C9  _MESSAGE_CREATOR_PARAMETER_2F
       622E  _MESSAGE_CREATOR_PARAMETER_2F_RESPONSE
       6395  _readFlashBytes
       63BB  _readFlashString
       63F0  _copyConstString
       6415  _readSupplierName
       643C  _getSupplierName
       6455  _readHardwareType
       646A  _getHardwareType
       647B  _readProductType
       64A0  _getProductType
       64B9  _readSerialNumber
       64CE  _getSerialNumber
       64E5  _readMibBaseOid
       64FA  _getMibBaseOid
       651A  _readProductName
       6536  _getProductName
       654F  _getCardDescriptor
       655F  _isSupportedUpgrade
       6572  _setBaseProductInfo
       65B5  _eepromReadByte
       65BC  __eepromWriteByte
       65C4  _eepromWriteByte
       65D2  div32u
       65D4  mod32u
       65D8  div32s
       65DA  mod32s
       6606  long_div_prolog
       6619  long_div_epilog
       6629  tst_R16_R19
       662E  tst_R24_R27
       6633  neg_R24_R27
       663C  empy16s
       664C  pop_xgset003C
       6651  pop_xgset30FC
       665A  pop_xgsetF0FC
       6665  push_xgsetF0FC
       6667  push_xgset30FC
       6669  push_xgset00FC
       666B  push_xgset003C
       6670  push_xgset300C
       6675  pop_xgset300C
       667A  push_xgsetF000
       667F  pop_xgsetF000
       6684  push_xgset303C
       668B  pop_xgset303C
       6692  push_xgsetF03C
       669B  pop_xgsetF03C
       66A4  neg32
       66AD  lsl8
       66B3  asgnblk
       66CB  _cmemcpyx
       66D7  _cstrlen
       66E4  _cstrncpy
       66F8  _isprint
       6702  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   01BE =    446. bytes (rel,con,ram)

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
       0130  _data_sync_verified
       0131  _CD
       0132  _lock_status
       0133  _lock_counter
       0135  _destination_address
       0136  _message_type
       0137  _message_type_response
       0138  _length
       0139  _flags
       013A  _frame_count
       013B  _mob_temp
       013C  _allow_tx
       013D  _completed_CAN_tx
       013E  _command_response
       013F  _start_parameter_dump
       0140  _time_elasped
       0144  _timer_constant
       0148  _message_index
       0149  _MOB_test_buffer
       017B  _MOB_test_index
       017C  _MOB_read_buffer
       01AE  _source_test_index
       01AF  _canbus_status
       01B0  _canbus_status_page_hold
       01B1  _reboot_device
       01B2  _upgrade_device
       01B3  _rx_pointer_index
       01B4  _pointer_index
       01B5  _interrupt_counter
       01B7  _dashboard_initializing
       01B8  _tx_interrupt_counter
       01BA  _can_data_rx
       01BC  _dashboard_index
       01BD  _MOB_error_counter
       01BF  _dashboard_count
       01C0  _MOB_buffer_free
       01C1  _MOB_error
       01C2  _Dolby_decoder_functioning
       01C3  _Dolby_card_status
       01C4  _dolby_counter
       01C6  _pDolby_decoder_functioning
       01C7  _cat_error_counter
       01C8  _cat552_map_error_flag
       01C9  _cat552_error_flag
       01CA  _Dolby_card_stable
       01CB  _dolby_audio_cat_error
       01CC  _dolby_audio_cat_error_counter
       01CE  _dolby_error_check_complete
       01CF  _dolby_audio_cat_not_error_counter
       01D1  _pdialnorm_settings
       01D2  _ppcm_delay
       01D3  _save_settings
       01D4  _line_number_MSB
       01D5  _line_number_LSB
       01D6  _max_programs
       01D7  _parameter_tx_complete
       01D8  _parameter_refresh
       01D9  _aes1_lock
       01DA  _aes2_lock
       01DB  _aes3_lock
       01DC  _aes4_lock
       01DD  _aes5_lock
       01DE  _aes6_lock
       01DF  _aes7_lock
       01E0  _aes8_lock
       01E1  _aes_lock1
       01E2  _aes_lock2
       01E3  _frame_tx
       01E4  _x
       01E5  _dashboard_enabled
       01E6  _create_message
       01E7  _no_more_programs
       01E8  _datarate_count
       01E9  _program_count
       01EA  _sdi_change
       01EB  _alteraProgReady
       01EC  _alteraEraseComplete
       01ED  _alteraProgStart
       01EE  _fpga_firmware_check
       01EF  _pfpga_firmware_check
       01F0  _paes1_lock
       01F1  _paes2_lock
       01F2  _paes3_lock
       01F3  _paes4_lock
       01F4  _paes5_lock
       01F5  _paes6_lock
       01F6  _paes7_lock
       01F7  _paes8_lock
       01F8  _paes_lock1
       01F9  _paes_lock2
       01FA  _psdi_format
       01FB  _pgroup_sel1
       01FC  _pgroup_sel2
       01FD  _audio1
       01FE  _audio2
       01FF  _save_settings_output
       0200  _save_settings_input
       0201  _save_settings_audio
       0202  _signal_status_change
       0203  _group_sel1
       0204  _group_sel2
       0205  _cascade
       0206  _aes1_output
       0207  _aes2_output
       0208  _aes3_output
       0209  _aes4_output
       020A  _aes5_output
       020B  _aes6_output
       020C  _aes7_output
       020D  _aes8_output
       020E  _parameter_change
       020F  _aes1_output_trimH
       0210  _aes2_output_trimH
       0211  _aes3_output_trimH
       0212  _aes4_output_trimH
       0213  _aes5_output_trimH
       0214  _aes6_output_trimH
       0215  _aes7_output_trimH
       0216  _aes8_output_trimH
       0217  _aes1_output_trimL
       0218  _aes2_output_trimL
       0219  _aes3_output_trimL
       021A  _aes4_output_trimL
       021B  _aes5_output_trimL
       021C  _aes6_output_trimL
       021D  _aes7_output_trimL
       021E  _aes8_output_trimL
       021F  _aes1_output_agc_enabled
       0220  _aes2_output_agc_enabled
       0221  _aes3_output_agc_enabled
       0222  _aes4_output_agc_enabled
       0223  _aes5_output_agc_enabled
       0224  _aes6_output_agc_enabled
       0225  _aes7_output_agc_enabled
       0226  _aes8_output_agc_enabled
       0227  _target1
       0228  _target2
       0229  _ratio1
       022A  _ratio2
       022B  _range1
       022C  _range2
       022D  _peak1
       022E  _peak2
       022F  _threshold
       0230  _OID_check1
       0231  _OID_check0
       0232  _ParamSoftwareRev_Message
       023B  _Response33_Message
       024F  _Receive33_Message
       0263  _Response34_Message
       0277  _Receive34_Message
       028B  _Response35_Message
       029F  _Receive35_Message
       02B3  _agc_input_count
       02B4  product.c:supplierName
       02B6  product.c:productType
       02B8  product.c:cardDescriptor
       02BA  product.c:mibBaseOid
       02BC  product.c:upgradesAllowed
       02BD  product.c:ptabOk
       02BE  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   02BE   08D6 =   2262. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       02BE  __bss_start
       02BE  _vertical_sync_counter
       02BF  _vertical_sync_received
       02C0  _Emb_Astatus
       02C2  _SD_Astatus_clock_phase
       02C3  _Dolby_Astatus
       02C4  _Audio_sync_flag
       02C5  _aes4_chact
       02C6  _aes3_chact
       02C7  _aes2_chact
       02C8  _aes1_chact
       02C9  _calibration_data
       02CA  _input_selected
       02CB  _audio_status
       02CC  _sd_fifo_full
       02CD  _group1_mux_detect
       02CE  _gpi2_counter
       02D0  _gpi1_counter
       02D2  _gpi2_release
       02D3  _gpi2_pressed
       02D4  _gpi1_release
       02D5  _gpi1_pressed
       02D6  _gpi2_status
       02D7  _gpi1_status
       02D8  _gpo2_active
       02D9  _gpo1_active
       02DA  _sd_audio_stable
       02DB  _dip_switches
       02DC  _reset_counter
       02DE  _pgpi
       02DF  _ad_result_lower
       02E0  _ad_result_upper
       02E1  _altera_buffer_constant
       02E3  _ALTERA_BUFFER_in
       049B  _ALTERA_BUFFER_out
       0653  _dvb_asi
       0654  _gs1559_locked
       0655  _lock59
       0656  _sdi_format
       0657  _psmpte
       0658  _sd_hd
       0659  _smpte
       065A  _rc_byp
       065B  _Adata
       065C  _Aformat
       065D  _Astatus
       065E  _MOb_buffer
       073F  _CANPAGE_temp
       0740  _dashboard_counter_buffer
       0808  _canbus_status_buffer
       0817  _message_test_buffer
       0849  _Current_Message
       094D  _Current_Message_Parameter
       0951  _Receive35
       0955  _Receive34
       0959  _Receive33
       095D  _Receive32
       0961  _Receive31
       0965  _Response35
       0969  _Response34
       096D  _Response33
       0971  _Response32
       0975  _Response31
       0979  _ParameterWebsite
       097D  _ParamWebsite
       0981  _ParameterName
       0985  _ParamName
       0989  _ParamManuName
       098D  _ParamSoftwareRev
       0991  _ParamProductName
       0995  _ParameterManu
       0999  _ParameterSoftware
       099D  _ParameterProduct
       09A1  _MenuName3
       09A5  _MenuName2
       09A9  _MenuName1
       09AD  _MenuName0
       09B1  _MenuName
       09B5  _MenuSet2
       09B9  _MenuSet1
       09BD  _MenuSet
       09C1  _Menu4OID
       09C5  _Menu3OID
       09C9  _Menu2OID
       09CD  _Menu1OID
       09D1  _Menu0OID
       09D5  _ParamOIDS
       09D9  _Parameter323
       09DD  _Parameter31F
       09E1  _Parameter31E
       09E5  _Parameter31D
       09E9  _Parameter31C
       09ED  _Parameter31B
       09F1  _Parameter31A
       09F5  _Parameter3E
       09F9  _Parameter3D
       09FD  _Parameter3C
       0A01  _Parameter35
       0A05  _Parameter34
       0A09  _Parameter33
       0A0D  _Parameter32
       0A11  _Parameter31
       0A15  _Response41
       0A19  _Parameter41
       0A1D  _Parameter2C
       0A21  _Parameter2B
       0A25  _Parameter2A
       0A29  _Parameter29
       0A2D  _Parameter28
       0A31  _Parameter27
       0A35  _Parameter26
       0A39  _Parameter25
       0A3D  _Parameter24
       0A41  _Parameter23
       0A45  _Parameter22
       0A49  _Parameter21
       0A4D  _agc_or_leveler
       0A4E  _productName
       0A5E  _FPGAMajor
       0A5F  _FPGAMinor
       0A60  _FPGABuild
       0A61  _FPGALetter
       0A62  _pframerate
       0A63  _pdolbye_config
       0A64  _plock625
       0A65  _plock525
       0A66  _plock60_5994
       0A67  _plock720
       0A68  _plock1080
       0A69  _pframe_rate_60
       0A6A  _pframe_rate_50
       0A6B  _phd
       0A6C  _psd
       0A6D  _pvanc_detected
       0A6E  _ploro_slev
       0A76  _ploro_clev
       0A7E  _pltrt_slev
       0A86  _pltrt_clev
       0A8E  _pdmixmod
       0A96  _pxbsi1e
       0A9E  _pdialnorm
       0AA6  _plfeon
       0AAE  _pdsurmod
       0AB6  _pslev
       0ABE  _pclev
       0AC6  _pacmod
       0ACE  _dolby_card_active4_change
       0ACF  _dolby_card_active3_change
       0AD0  _dolby_card_active2_change
       0AD1  _pdolby_card_active
       0AD2  _loro_slev
       0ADA  _loro_clev
       0AE2  _ltrt_slev
       0AEA  _ltrt_clev
       0AF2  _dmixmod
       0AFA  _xbsi1e
       0B02  _dialnorm
       0B0A  _lfeon
       0B12  _dsurmod
       0B1A  _slev
       0B22  _clev
       0B2A  _bsmod
       0B32  _acmod
       0B3A  _program_id
       0B42  _segment_id
       0B4A  _pdatarate
       0B52  _datarate
       0B5A  _framerate
       0B5B  _dolbye_config
       0B5C  _aes_volume_lower
       0B5D  _aes_volume_upper
       0B5E  _volume_lower
       0B5F  _volume_upper
       0B60  _raw_dolby_card_active
       0B61  _dolby_card_active
       0B62  _pcm_delay
       0B63  _dialnorm_change
       0B64  _audio_group_detect
       0B65  _phd_audio_clock
       0B66  _hd_audio_clock
       0B67  _aes8_compressed
       0B68  _aes7_compressed
       0B69  _aes6_compressed
       0B6A  _aes5_compressed
       0B6B  _aes4_compressed
       0B6C  _aes3_compressed
       0B6D  _aes2_compressed
       0B6E  _aes1_compressed
       0B6F  _aes8_format
       0B70  _aes7_format
       0B71  _aes6_format
       0B72  _aes5_format
       0B73  _aes4_format
       0B74  _aes3_format
       0B75  _aes2_format
       0B76  _aes1_format
       0B77  _pline_number_LSB
       0B78  _pline_number_MSB
       0B79  _vanc_detected
       0B7A  _lock60_5994
       0B7B  _lock625
       0B7C  _lock525
       0B7D  _lock720
       0B7E  _lock1080
       0B7F  _frame_rate_60
       0B80  _frame_rate_50
       0B81  _hd
       0B82  _sd
       0B83  _dialnorm_settings
       0B84  product.c:ptabHeader
       0B94  __bss_end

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
CAN-05.o	[ CAN ]
CAT552.o	[ CAT552.c ]
Dashboardleveler.o	[ Dashboardleveler.c ]
product.o	[ product.c ]
eeprom.o	[ eeprom.c ]
<library>	[ div32.s, emul16s.s, gpop2.s, gpop4.s, gpop5.s, gpush.s, gpushx.s, gpushy.s, gpusha.s, gpushb.s, lneg.s ]
[ lsl8.s, struct.s, cmemcpyx.s, cstrlen.s, cstrncpy.s, isprint.s, ctype.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x3c

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

