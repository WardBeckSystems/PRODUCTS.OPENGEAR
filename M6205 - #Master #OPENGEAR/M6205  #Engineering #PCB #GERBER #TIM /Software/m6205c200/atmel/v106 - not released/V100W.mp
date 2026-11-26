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
                             lit   011A   0A98 =   2712. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       011A  _Menu0OID_Message
       011A  __lit_start
       012C  _Menu2OID_Message
       0172  _Menu4OID_Message
       0180  _Menu5OID_Message
       018A  _Menu1OID_Message
       019C  _ParamOIDS_Message
       01EA  _Response51_Message
       01F7  _Response52_Message
       0206  _Response53_Message
       0212  _Response54_Message
       021C  _Response55_Message
       0226  _Response56_Message
       0232  _Response57_Message
       08AC  _crcTable
       0AB1  __ctype
       0BB2  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   0BB2   00E9 =    233. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0BB2  __idata_start
       0C9B  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0C9C   14328 =  82728. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       064E  __start
       064E  __text_start
       0670  _exit
       0671  _wait
       0679  _port_init
       0693  _watchdog_init
       0698  _initialization
       06AF  _DATA_INITIALIZATION
       06BA  _HEX2STRING
       071E  _INVERT_DATA
       072A  _INVERT_INT_DATA
       0735  _MIRROR
       0761  _REFRESH_LEDS
       0A30  _AUDIO_SYNC_CHECK
       0A66  _SD_CLOCK_PHASE_CHECK
       0AF0  _PROCESS_AUDIO_INFORMATION
       0AF1  _ALTERA_SORT
       16C5  _main
       18F7  _READ_GPI
       1956  _DEBOUNCE_GPI1
       1975  _DEBOUNCE_GPI2
       1994  _READ_DIP_SWITCHES
       1998  _PROCESS_DIP_SWITCHES
       19DC  _SD_RESET
       1A16  _VOLUME_Table
       1A3B  _ALTERA_ALIGNMENT_CHECK
       1A7E  _adc_init
       1A89  _AD_CONVERTER_RESULT
       1ABC  _AD_CONVERTER_SETUP
       1AE9  _ADDRESS_TABLE
       1BCD  _ALTERA_RESET
       1BD7  _write_data
       1BE8  _read_data
       1BF8  _read_data1
       1C08  _read_data2
       1C18  _ALTERA_read_write
       1C3D  _ALTERA_read_write_data
       1C58  _init_SHARC
       1C5A  _SHARC_RESET
       1C65  _READ_GS1559_STATUS
       1C71  _PROCESS_SDI_LOCK_STATUS
       1C89  _PARAMETER_UPDATE
       20C7  _DATA_SETUP
       21E1  _CAN_TX_TIMER
       2BEA  _DASHBOARD_RESPONSE_SETUP
       57DD  _MESSAGE_CREATOR_WEBSITE_RESPONSE
       5824  _MESSAGE_CREATOR_WEBSITE
       5889  _MESSAGE_CREATOR_SUPPLIER_RESPONSE
       58D0  _MESSAGE_CREATOR_SUPPLIER
       5935  _MESSAGE_CREATOR_PRODUCT_RESPONSE
       597C  _MESSAGE_CREATOR_PRODUCT
       59E1  _MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE
       5A34  _MESSAGE_CREATOR_SOFTWARE_REVISION
       5A99  _MESSAGE_CREATOR_NAME_RESPONSE
       5AE0  _MESSAGE_CREATOR_NAME
       5B45  _MESSAGE_CREATOR_PARAMETER_24
       5CFC  _MESSAGE_CREATOR_PARAMETER_22
       5E66  _MESSAGE_CREATOR_PARAMETER_23
       5FD2  _MESSAGE_CREATOR_PARAMETER_2D
       6037  _MESSAGE_CREATOR_PARAMETER_2D_RESPONSE
       61B5  _MESSAGE_CREATOR_PARAMETER_2E
       6270  _MESSAGE_CREATOR_PARAMETER_2F
       62D5  _MESSAGE_CREATOR_PARAMETER_2F_RESPONSE
       643C  _MESSAGE_CREATOR_PARAMETER_210
       65B0  _MESSAGE_CREATOR_PARAMETER_214
       66F2  _MESSAGE_CREATOR_PARAMETER_215
       67AD  _MESSAGE_CREATOR_PARAMETER_51
       6813  _MESSAGE_CREATOR_PARAMETER_52
       6879  _MESSAGE_CREATOR_PARAMETER_52_RESPONSE
       68C0  _MESSAGE_CREATOR_PARAMETER_615_715_RESPONSE
       6907  _MESSAGE_CREATOR_PARAMETER_53
       696D  _MESSAGE_CREATOR_PARAMETER_53_RESPONSE
       69B4  _MESSAGE_CREATOR_PARAMETER_54
       6A1A  _MESSAGE_CREATOR_PARAMETER_55
       6A7F  _MESSAGE_CREATOR_PARAMETER_56
       6AE5  _MESSAGE_CREATOR_PARAMETER_57
       6B4A  _MESSAGE_CREATOR_PARAMETER_HEADER
       6C84  _MESSAGE_CREATOR_PARAMETER_HEADER_RESPONSE
       6D17  _MESSAGE_CREATOR_PARAMETER_ACMOD
       6E54  _MESSAGE_CREATOR_PARAMETER_ACMOD_RESPONSE
       6EF7  _MESSAGE_CREATOR_PARAMETER_AC3LFEON
       701C  _MESSAGE_CREATOR_PARAMETER_AC3LFEON_RESPONSE
       70BF  _MESSAGE_CREATOR_PARAMETER_DATARATE
       7230  _MESSAGE_CREATOR_PARAMETER_DATARATE_RESPONSE
       72D3  _MESSAGE_CREATOR_PARAMETER_AC3CLEV
       7400  _MESSAGE_CREATOR_PARAMETER_AC3CLEV_RESPONSE
       74A3  _MESSAGE_CREATOR_PARAMETER_AC3SLEV
       75D0  _MESSAGE_CREATOR_PARAMETER_AC3SLEV_RESPONSE
       7673  _MESSAGE_CREATOR_PARAMETER_AC3DIALNORM
       7842  _MESSAGE_CREATOR_PARAMETER_AC3DIALNORM_RESPONSE
       78E5  _MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM
       7A0A  _MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM_RESPONSE
       7AAD  _MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX
       7BDA  _MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX_RESPONSE
       7C7D  _MESSAGE_CREATOR_PARAMETER_615_715
       7CEF  _MESSAGE_CREATOR_PARAMETER_LTRT_CLEV
       7E2C  _MESSAGE_CREATOR_PARAMETER_LTRT_CLEV_RESPONSE
       7ECF  _MESSAGE_CREATOR_PARAMETER_LTRT_SLEV
       800C  _MESSAGE_CREATOR_PARAMETER_LTRT_SLEV_RESPONSE
       80AF  _MESSAGE_CREATOR_PARAMETER_LORO_CLEV
       81EC  _MESSAGE_CREATOR_PARAMETER_LORO_CLEV_RESPONSE
       828F  _MESSAGE_CREATOR_PARAMETER_LORO_SLEV
       83CC  _MESSAGE_CREATOR_PARAMETER_LORO_SLEV_RESPONSE
       846F  _MESSAGE_CREATOR_MENU_NAME1
       84B5  _MESSAGE_CREATOR_MENU_NAME2
       84FB  _MESSAGE_CREATOR_MENU_NAME3
       8542  _MESSAGE_CREATOR_MENU_NAME4
       8589  _MESSAGE_CREATOR_MENU_NAME5
       85D0  _MESSAGE_CREATOR_MENU_SET1
       8615  _MESSAGE_CREATOR_MENU_SET2
       865B  _MESSAGE_CREATOR_PARAMETER_41
       86C8  _MESSAGE_CREATOR_PARAMETER_42
       8735  _MESSAGE_CREATOR_PARAMETER_43
       87A2  _MESSAGE_CREATOR_PARAMETER_72
       88C4  _MESSAGE_CREATOR_PARAMETER_71
       8986  _MESSAGE_CREATOR_PARAMETER_72_RESPONSE
       8A05  _MESSAGE_CREATOR_PARAMETER_73
       8B34  _MESSAGE_CREATOR_PARAMETER_73_RESPONSE
       8BB8  _MESSAGE_CREATOR_PARAMETER_71_RESPONSE
       8C63  _MESSAGE_CREATOR_PARAMETER_74
       8D99  _MESSAGE_CREATOR_PARAMETER_75
       8E02  _MESSAGE_CREATOR_PARAMETER_7F
       8F1A  _MESSAGE_CREATOR_PARAMETER_7C
       8F80  _MESSAGE_CREATOR_PARAMETER_7C_RESPONSE
       8FC7  _MESSAGE_CREATOR_PARAMETER_7A
       902D  _MESSAGE_CREATOR_PARAMETER_7A_RESPONSE
       9074  _MESSAGE_CREATOR_PARAMETER_7B
       90DA  _MESSAGE_CREATOR_PARAMETER_7B_RESPONSE
       9121  _MESSAGE_CREATOR_PARAMETER_7D
       928B  _MESSAGE_CREATOR_PARAMETER_8F
       93B9  _MESSAGE_CREATOR_PARAMETER_31
       94D3  _SAVE_INFORMATION_EEPROM
       94DA  _RESTORE_INFORMATION_EEPROM
       94E3  _timer0_init
       94F1  _timer0_ovf_isr
       958B  _timer1_init
       95AC  _STARTUP_TIME
       965A  _HEARTBEAT_TIME
       9668  _DASHBOARD_TIME
       9676  _REFRESH_TIME
       9726  _timer1_ovf_isr
       9813  _can_rx_isr
       9AB1  _CANRX
       9BC3  _getMessageCrc
       9BF0  _getMessageCrc1
       9C1D  _CANreset
       9E65  _CAN_setup
       9E6B  _CANinit
       9E89  _MultiFrameMessageTransmission
       A0D6  _MultiFrameMessageTransmission1
       A2BF  _CANTX
       A3B2  _CANTX_BUFFER_CHECK
       A40C  _MOB_ERROR_CHECKER
       A433  _STANDBY_MODE
       A439  _ENABLE_MODE
       A458  _CAN_FUNCTIONS
       A47B  _readFlashBytes
       A4A1  _readFlashString
       A4D6  _copyConstString
       A4FB  _readSupplierName
       A522  _getSupplierName
       A53B  _readHardwareType
       A550  _getHardwareType
       A561  _readProductType
       A586  _getProductType
       A59F  _readSerialNumber
       A5B4  _getSerialNumber
       A5CB  _readMibBaseOid
       A5E0  _getMibBaseOid
       A600  _readProductName
       A61C  _getProductName
       A635  _getCardDescriptor
       A645  _isSupportedUpgrade
       A658  _setBaseProductInfo
       A69B  _eepromReadByte
       A6A2  __eepromWriteByte
       A6AA  _eepromWriteByte
       A6B8  push_arg4
       A6BA  push_arg2
       A6BD  div32u
       A6BF  mod32u
       A6C3  div32s
       A6C5  mod32s
       A6F1  long_div_prolog
       A704  long_div_epilog
       A714  tst_R16_R19
       A719  tst_R24_R27
       A71E  neg_R24_R27
       A727  pop_xgset003C
       A72C  pop_xgsetF0FC
       A737  push_xgsetF0FC
       A739  push_xgset30FC
       A73B  push_xgset00FC
       A73D  push_xgset003C
       A742  push_xgset300C
       A747  pop_xgset300C
       A74C  push_xgsetF000
       A751  pop_xgsetF000
       A756  push_xgsetF00C
       A75D  pop_xgsetF00C
       A764  push_xgset303C
       A76B  pop_xgset303C
       A772  push_xgsetF03C
       A77B  pop_xgsetF03C
       A784  neg32
       A78D  lsl8
       A793  asgnblk
       A7AB  _cmemcpyx
       A7B7  _cstrlen
       A7C4  _cstrncpy
       A7D8  _isprint
       A7E2  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   00E9 =    233. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  __data_start
       0100  _mod_address
       0101  _dialnorm_counter
       0102  _slot_address
       0103  _pslot_address
       0104  _speaker_mute
       0105  _volume_level
       0106  _SD_ch1_sample_count
       0107  _SD_ch2_sample_count
       0108  _SD_ch3_sample_count
       0109  _SD_ch4_sample_count
       010A  _audio_sync_error_checker
       010C  _audio_sync_error_counter_constant
       010E  _error1
       010F  _sd_clock_phase_error_checker
       0111  _sd_clock_phase_error_counter_constant
       0113  _error2
       0114  _global_reset_error_checker
       0116  _reset_enable
       0117  _error_checker
       0119  _error_counter_constant
       011B  _error0
       011C  _sd_reset_only
       011D  _dip_switch_enabled
       011E  _sd_audio_stable_counter
       011F  _audio_groups_enabled
       0120  _gpi
       0121  _sdi_no_lock_occurred
       0122  _pgpi1_status
       0123  _pgpi2_status
       0124  _pgpo1_active
       0125  _pgpo2_active
       0126  _ad_result
       0128  _ad_flag
       0129  _ad_counter
       012B  _counter
       012C  _data_sync_verified
       012D  _x
       012E  _dashboard_enabled
       012F  _create_message
       0130  _no_more_programs
       0131  _datarate_count
       0132  _program_count
       0133  _sdi_change
       0134  _volume_status_change
       0135  _volume_status_change1
       0136  _volume_status_change2
       0137  _pdialnorm_settings
       0138  _ppcm_delay
       0139  _unity_gain
       013C  _unity_gain_all
       013D  _line_number_MSB
       013E  _line_number_LSB
       013F  _max_programs
       0140  _parameter_change
       0141  _parameter_tx_complete
       0142  _parameter_refresh
       0143  _aes1_lock
       0144  _aes2_lock
       0145  _aes3_lock
       0146  _aes4_lock
       0147  _aes5_lock
       0148  _aes6_lock
       0149  _aes7_lock
       014A  _aes8_lock
       014B  _paes1_lock
       014C  _paes2_lock
       014D  _paes3_lock
       014E  _paes4_lock
       014F  _paes5_lock
       0150  _paes6_lock
       0151  _paes7_lock
       0152  _paes8_lock
       0153  _destination_address
       0154  _message_type
       0155  _message_type_response
       0156  _length
       0157  _flags
       0158  _frame_count
       0159  _mob_temp
       015A  _allow_tx
       015B  _completed_CAN_tx
       015C  _command_response
       015D  _start_parameter_dump
       015E  _time_elasped
       0162  _timer_constant
       0166  _message_index
       0167  _MOB_test_buffer
       0199  _MOB_test_index
       019A  _MOB_read_buffer
       01CC  _source_test_index
       01CD  _canbus_status
       01CE  _canbus_status_page_hold
       01CF  _reboot_device
       01D0  _upgrade_device
       01D1  _pointer_index
       01D2  _interrupt_counter
       01D4  _dashboard_initializing
       01D5  _tx_interrupt_counter
       01D7  _can_data_rx
       01D9  _dashboard_index
       01DA  _MOB_error_counter
       01DC  _dashboard_count
       01DD  _MOB_buffer_free
       01DE  _MOB_error
       01DF  product.c:supplierName
       01E1  product.c:productType
       01E3  product.c:cardDescriptor
       01E5  product.c:mibBaseOid
       01E7  product.c:upgradesAllowed
       01E8  product.c:ptabOk
       01E9  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   01E9   0870 =   2160. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       01E9  __bss_start
       01E9  _vertical_sync_counter
       01EA  _vertical_sync_received
       01EB  _Emb_Astatus
       01ED  _SD_Astatus_clock_phase
       01EE  _Dolby_Astatus
       01EF  _Audio_sync_flag
       01F0  _aes4_chact
       01F1  _aes3_chact
       01F2  _aes2_chact
       01F3  _aes1_chact
       01F4  _sd_fifo_full
       01F5  _group1_mux_detect
       01F6  _gpi2_counter
       01F8  _gpi1_counter
       01FA  _gpi2_release
       01FB  _gpi2_pressed
       01FC  _gpi1_release
       01FD  _gpi1_pressed
       01FE  _gpi2_status
       01FF  _gpi1_status
       0200  _gpo2_active
       0201  _gpo1_active
       0202  _sd_audio_stable
       0203  _dip_switches
       0204  _reset_counter
       0206  _pgpi
       0207  _ad_result_lower
       0208  _ad_result_upper
       0209  _altera_buffer_constant
       020B  _ALTERA_BUFFER_in
       03C3  _ALTERA_BUFFER_out
       057B  _sdi_format
       057C  _psmpte
       057D  _smpte
       057E  _Response73_Message
       0588  _Response71_Message
       0592  _Receive73_Message
       059C  _Receive71_Message
       05A6  _Response73
       05AC  _Response71
       05B2  _Receive73
       05B8  _Receive71
       05BE  _Response57
       05C4  _Response56
       05CA  _Response55
       05D0  _Response54
       05D6  _Response53
       05DC  _Response52
       05E2  _Response51
       05E8  _Current_Message_Parameter
       05EE  _MenuSet2
       05F4  _MenuSet1
       05FA  _MenuSet
       0600  _Menu6OID
       0606  _Menu5OID
       060C  _Menu4OID
       0612  _Menu3OID
       0618  _Menu2OID
       061E  _Menu1OID
       0624  _Menu0OID
       062A  _ParamOIDS
       0630  _Current_Message
       0734  _pframerate
       0735  _pdolbye_config
       0736  _plock625
       0737  _plock525
       0738  _plock60_5994
       0739  _plock720
       073A  _plock1080
       073B  _pframe_rate_60
       073C  _pframe_rate_50
       073D  _phd
       073E  _psd
       073F  _pvanc_detected
       0740  _ploro_slev
       0748  _ploro_clev
       0750  _pltrt_slev
       0758  _pltrt_clev
       0760  _pdmixmod
       0768  _pxbsi1e
       0770  _pdialnorm
       0778  _plfeon
       0780  _pdsurmod
       0788  _pslev
       0790  _pclev
       0798  _pacmod
       07A0  _punity_gain
       07A3  _pvolume_lower
       07A6  _pvolume_upper
       07A9  _dashboard_communications
       07AA  _pcm_delay
       07AB  _dialnorm_change
       07AC  _audio_group_detect
       07AD  _loro_slev
       07B5  _loro_clev
       07BD  _ltrt_slev
       07C5  _ltrt_clev
       07CD  _dmixmod
       07D5  _xbsi1e
       07DD  _dialnorm
       07E5  _lfeon
       07ED  _dsurmod
       07F5  _slev
       07FD  _clev
       0805  _bsmod
       080D  _acmod
       0815  _program_id
       081D  _segment_id
       0825  _pdatarate
       082D  _datarate
       0835  _framerate
       0836  _dolbye_config
       0837  _aes_volume_lower
       0838  _aes_volume_upper
       0839  _volume_lower
       083C  _volume_upper
       083F  _phd_audio_clock
       0840  _hd_audio_clock
       0841  _aes8_compressed
       0842  _aes7_compressed
       0843  _aes6_compressed
       0844  _aes5_compressed
       0845  _aes4_compressed
       0846  _aes3_compressed
       0847  _aes2_compressed
       0848  _aes1_compressed
       0849  _aes8_format
       084A  _aes7_format
       084B  _aes6_format
       084C  _aes5_format
       084D  _aes4_format
       084E  _aes3_format
       084F  _aes2_format
       0850  _aes1_format
       0851  _pline_number_LSB
       0852  _pline_number_MSB
       0853  _vanc_detected
       0854  _lock60_5994
       0855  _lock625
       0856  _lock525
       0857  _lock720
       0858  _lock1080
       0859  _frame_rate_60
       085A  _frame_rate_50
       085B  _hd
       085C  _sd
       085D  _dialnorm_settings
       085E  _MOb_buffer
       093F  _CANPAGE_temp
       0940  _dashboard_counter_buffer
       0A08  _canbus_status_buffer
       0A17  _message_test_buffer
       0A49  product.c:ptabHeader
       0A59  __bss_end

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
Dashboard2.o	[ Dashboard2.c ]
CAN-05.o	[ CAN ]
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

