NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                        func_lit   0094   002C =     44. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0094  __func_lit_start
       00C0  __func_lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             lit   00C0   0B30 =   2864. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       00C0  _crcTable
       00C0  __lit_start
       02C0  _MenuName_Message
       02CE  _MenuName0_Message
       02E0  _MenuName1_Message
       02ED  _MenuName5_Message
       02FA  _Menu0OID_Message
       030C  _Menu1OID_Message
       0320  _Menu2OID_Message
       0354  _Menu6OID_Message
       0366  _MenuSet_Message
       0371  _MenuSet1_Message
       037D  _ParamOIDS_Message
       03F6  _ParamProductName_Message
       0402  _ParamName_Message
       0438  _ParamManuName_Message
       044E  _ParamWebsite_Message
       0464  _ParameterWebsite_Message
       0479  _ParameterProduct_Message
       048E  _ParameterName_Message
       04A0  _ParameterManu_Message
       04B6  _ParameterBoard_Message
       04CD  _ParameterSoftware_Message
       04E7  _Parameter24_Message
       053B  _Parameter21A_Message
       05C6  _Parameter21B_Message
       0651  _Parameter22A_Message
       06B4  _Parameter22B_Message
       0717  _Parameter23A_Message
       077A  _Parameter23B_Message
       07DD  _Parameter2E_Message
       0801  _Parameter2F_Message
       081D  _Parameter210_Message
       0847  _Parameter214_Message
       086F  _Parameter215_Message
       088E  _Parameter216_Message
       08AF  _Parameter61_Message
       08CD  _Parameter62_Message
       08E9  _Parameter63_Message
       0907  _Parameter64_Message
       0926  _Parameter65_Message
       0943  _Parameter66_Message
       0963  _Parameter67_Message
       0983  _Parameter611_Message
       099F  _Parameter612_Message
       09CC  _Parameter613_Message
       09FB  _Parameter711_Message
       0A17  _Parameter712_Message
       0A44  _Parameter713_Message
       0A73  _Parameter41_Message
       0A8B  _Parameter42_Message
       0AA3  _Parameter43_Message
       0ABB  _Parameter44_Message
       0AD3  _Parameter45_Message
       0AEB  _Parameter46_Message
       0B03  _Parameter47_Message
       0B1B  _Parameter51_Message
       0B31  _Response51_Message
       0B3E  _Parameter52_Message
       0B51  _Response52_Message
       0B5B  _Parameter53_Message
       0B70  _Response53_Message
       0B7C  _Parameter54_Message
       0B8F  _Response54_Message
       0B99  _Parameter55_Message
       0BAC  _Response55_Message
       0BB6  _Parameter56_Message
       0BC9  _Response56_Message
       0BD3  _Parameter57_Message
       0BE6  _Response57_Message
       0BF0  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   0BF0   01E2 =    482. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0BF0  __idata_start
       0DD2  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0DD2   BFA8 =  49064. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       06E9  __text_start
       06E9  __start
       070B  _exit
       070C  _wait
       0714  _port_init
       072E  _watchdog_init
       0733  _initialization
       074A  _DATA_INITIALIZATION
       0755  _HEX2STRING
       07B9  _INVERT_DATA
       07C5  _MIRROR
       07F1  _REFRESH_LEDS
       0813  _ALTERA_ALIGNMENT_CHECK
       0856  _AUDIO_SYNC_CHECK
       0888  _SD_CLOCK_PHASE_CHECK
       0902  _PROCESS_AUDIO_INFORMATION
       0919  _ALTERA_SORT
       0B02  _main
       0BAF  _adc_init
       0BBA  _AD_CONVERTER_RESULT
       0BED  _AD_CONVERTER_SETUP
       0C1A  _ADDRESS_TABLE
       0CFE  _ALTERA_RESET
       0D08  _write_data
       0D19  _read_data
       0D29  _read_data1
       0D39  _read_data2
       0D49  _ALTERA_read_write
       0D6C  _ALTERA_read
       0DBE  _ALTERA_read_write_data
       0DD9  _EEPROM_initialization
       0DDD  _SAVE_DATA
       0DEE  _READ_BOARD_ISSUE
       0E01  _init_SHARC
       0E03  _SHARC_RESET
       0E0E  _READ_GS1559_STATUS
       0E1A  _PROCESS_SDI_LOCK_STATUS
       0E37  _PROCESS_HD_SD_CONTROL
       0E3F  _GS1559_WRITE
       0E5F  _GS1559_READ
       0E83  _GS1559_READ_REGISTER
       0EAF  _GS1559_WRITE_REGISTER
       0EB7  _GS1531_WRITE
       0ED7  _GS1531_READ
       0EFB  _GS1531_READ_REGISTER
       0F0C  _timer0_init
       0F1A  _timer0_ovf_isr
       0F86  _timer1_init
       0FA9  _timer1_ovf_isr
       1073  _can_rx_isr
       1311  _CANRX
       140A  _getMessageCrc
       1437  _getMessageCrc1
       1464  _CANreset
       16AC  _CAN_setup
       16B0  _CANinit
       16CE  _MultiFrameMessageTransmission
       191D  _MultiFrameMessageTransmission1
       1B08  _CANTX
       1C0E  _CANTX_BUFFER_CHECK
       1C68  _MOB_ERROR_CHECKER
       1C8F  _STANDBY_MODE
       1C95  _ENABLE_MODE
       1CB4  _CAN_FUNCTIONS
       1CCF  _PROCESS_METADATA_FRAME
       1E34  _Sync_Segment
       1E42  _Dolby_E_Complete_Metadata_Data_Segment
       1E85  _Dolby_E_Essential_Metadata_Data_Segment
       1EBC  _Dolby_Digital_Complete_Program_Metadata_XBSI
       207A  _Dolby_Digital_Complete_Program_Metadata_BSI
       21F7  _Dolby_Digital_Essential_Program_Metadata
       2313  _Data_Segment_Checksum
       232C  _PARAMETER_UPDATE
       23DD  _DATA_SETUP
       2B0D  _CAN_TX_TIMER
       3095  _DASHBOARD_RESPONSE_SETUP
       652C  _init_CS8416
       6544  _CS8416_write_ALL
       6555  _CS8416_write1
       6564  _CS8416_write2
       6573  _CS8416_write_data
       6584  _CS8416_read1
       6598  _CS8416_read2
       65AC  _CS8416_read_data
       65BC  _CS8416_READ_LOCK_ALL
       65D3  _RESET_CS8416
       6633  asr16
       663A  pop_xgsetF0FC
       6645  push_xgsetF0FC
       6647  push_xgset30FC
       6649  push_xgset00FC
       664B  push_xgset003C
       6650  push_xgset300C
       6655  pop_xgset300C
       665A  push_xgsetF00C
       6661  pop_xgsetF00C
       6668  push_xgset303C
       666F  pop_xgset303C
       6676  push_xgsetF03C
       667F  pop_xgsetF03C
       6688  lsr16
       668F  asgnblk
       66A7  _EEPROMread_extIO
       66AE  _EEPROMwrite_extIO
       66BD  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   01E2 =    482. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  _mod_address
       0100  __data_start
       0101  _slot_address
       0102  _pslot_address
       0103  _Dolby_card_installed
       0104  _default_option
       0105  _speaker_mute
       0106  _volume_level
       0107  _audio_monitor
       0108  _preset_index
       0109  _current_preset
       010A  _save_preset
       010B  _preset_selector
       010C  _save_data
       010D  _setup_mode
       010E  _setup_temp_mode
       010F  _PLEenable
       0110  _PLE
       0111  _pPLEenable
       0112  _preset_gain_receive
       0113  _monitor
       0114  _mode
       0115  _output
       0116  _monitorON
       0117  _ext_volume_level
       0118  _summing_mode
       0119  _volume_reset
       011A  _input_stable_checker
       011B  _channel_monitor
       011C  _raw_data_tx
       011D  _SD_ch1_sample_count
       011E  _SD_ch2_sample_count
       011F  _SD_ch3_sample_count
       0120  _SD_ch4_sample_count
       0121  _error_checker
       0123  _error_counter_constant
       0125  _error0
       0126  _audio_sync_error_checker
       0128  _audio_sync_error_counter_constant
       012A  _error1
       012B  _sd_clock_phase_error_checker
       012D  _sd_clock_phase_error_counter_constant
       012F  _error2
       0130  _board_revision
       0131  _ad_result
       0133  _ad_flag
       0134  _ad_counter
       0136  _counter
       0137  _pALTERA13
       0138  _data_sync_verified
       0139  _CD
       013A  _destination_address
       013B  _message_type
       013C  _message_type_response
       013D  _length
       013E  _flags
       013F  _frame_count
       0140  _mob_temp
       0141  _allow_tx
       0142  _completed_CAN_tx
       0143  _command_response
       0144  _start_parameter_dump
       0145  _time_elasped
       0149  _timer_constant
       014D  _message_index
       014E  _MOB_test_buffer
       01B2  _MOB_test_index
       01B3  _MOB_read_buffer
       0217  _source_test_index
       0218  _canbus_status
       0219  _canbus_status_page_hold
       021A  _reboot_device
       021B  _pointer_index
       021C  _interrupt_counter
       021E  _dashboard_initializing
       021F  _tx_interrupt_counter
       0221  _can_data_rx
       0223  _dashboard_index
       0224  _MOB_error_counter
       0226  _dashboard_count
       0227  _MOB_buffer_free
       0228  _MOB_error
       0229  _frame_sync1_received
       022A  _frame_sync2_received
       022B  _data_segment_size
       022C  _data_segments
       022D  _dashboard_enabled
       022E  _ParamBoardRev_Message
       0238  _ParamSoftwareRev_Message
       0241  _sdi_alarm
       0242  _aes1_alarm
       0243  _aes2_alarm
       0244  _Parameter2D_Message
       0273  _line_number_MSB
       0274  _line_number_LSB
       0275  _Response2F_Message
       0290  _group_sel1
       0291  _group_sel2
       0292  _cascade
       0293  _aes1_output
       0294  _aes2_output
       0295  _aes3_output
       0296  _aes4_output
       0297  _aes5_output
       0298  _aes6_output
       0299  _aes7_output
       029A  _aes8_output
       029B  _parameter_change
       029C  _parameter_tx_complete
       029D  _parameter_refresh
       029E  _aes1_lock
       029F  _aes2_lock
       02A0  _aes3_lock
       02A1  _aes4_lock
       02A2  _aes5_lock
       02A3  _aes6_lock
       02A4  _aes7_lock
       02A5  _aes8_lock
       02A6  _aes_lock1
       02A7  _aes_lock2
       02A8  _aes1_output_trimH
       02A9  _aes2_output_trimH
       02AA  _aes3_output_trimH
       02AB  _aes4_output_trimH
       02AC  _aes5_output_trimH
       02AD  _aes6_output_trimH
       02AE  _aes7_output_trimH
       02AF  _aes8_output_trimH
       02B0  _aes1_output_trimL
       02B1  _aes2_output_trimL
       02B2  _aes3_output_trimL
       02B3  _aes4_output_trimL
       02B4  _aes5_output_trimL
       02B5  _aes6_output_trimL
       02B6  _aes7_output_trimL
       02B7  _aes8_output_trimL
       02B8  _paes1_lock
       02B9  _paes2_lock
       02BA  _paes3_lock
       02BB  _paes4_lock
       02BC  _paes5_lock
       02BD  _paes6_lock
       02BE  _paes7_lock
       02BF  _paes8_lock
       02C0  _paes_lock1
       02C1  _paes_lock2
       02C2  _psdi_format
       02C3  _pgroup_sel1
       02C4  _pgroup_sel2
       02C5  _audio1
       02C6  _audio2
       02C7  _save_settings_output
       02C8  _save_settings_input
       02C9  _save_settings_audio
       02CA  _signal_status_change
       02CB  _aes1_output_agc_enabled
       02CC  _aes2_output_agc_enabled
       02CD  _aes3_output_agc_enabled
       02CE  _aes4_output_agc_enabled
       02CF  _aes5_output_agc_enabled
       02D0  _aes6_output_agc_enabled
       02D1  _aes7_output_agc_enabled
       02D2  _aes8_output_agc_enabled
       02D3  _target1
       02D4  _target2
       02D5  _ratio1
       02D6  _ratio2
       02D7  _range1
       02D8  _range2
       02D9  _peak1
       02DA  _peak2
       02DB  _threshold
       02DC  _OID_check1
       02DD  _OID_check0
       02DE  _frame_tx
       02DF  _lock_status
       02E0  _lock_counter
       02E2  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   02E2   0E1A =   3610. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       02E2  __bss_start
       02E2  _vertical_sync_counter
       02E3  _vertical_sync_received
       02E4  _SD_Astatus_clock_phase
       02E5  _Dolby_Astatus
       02E6  _Emb_Astatus
       02E7  _Audio_sync_flag
       02E8  _output4
       02E9  _output3
       02EA  _output2
       02EB  _output1
       02EC  _volume10R
       02ED  _volume9R
       02EE  _volume8R
       02EF  _volume7R
       02F0  _volume6R
       02F1  _volume5R
       02F2  _volume4R
       02F3  _volume3R
       02F4  _volume2R
       02F5  _volume1R
       02F6  _volume10L
       02F7  _volume9L
       02F8  _volume8L
       02F9  _volume7L
       02FA  _volume6L
       02FB  _volume5L
       02FC  _volume4L
       02FD  _volume3L
       02FE  _volume2L
       02FF  _volume1L
       0300  _calibration_data
       0301  _input_selected
       0302  _audio_status
       0303  _ad_result_lower
       0304  _ad_result_upper
       0305  _altera_buffer_constant
       0307  _ALTERA_BUFFER_in
       04BF  _ALTERA_BUFFER_out
       0677  _ALTERA18
       0678  _ALTERA17
       0679  _ALTERA16
       067A  _ALTERA15
       067B  _ALTERA14
       067C  _ALTERA13
       067D  _ALTERA12
       067E  _ALTERA11
       067F  _ALTERA10
       0680  _ALTERA9
       0681  _ALTERA8
       0682  _ALTERA7
       0683  _ALTERA6
       0684  _ALTERA5
       0685  _ALTERA4
       0686  _ALTERA3
       0687  _ALTERA2
       0688  _ALTERA1
       0689  _dvb_asi
       068A  _gs1559_locked
       068B  _gs1559_interlace_progressive
       068C  _gs1559_video_standard
       068D  _gs1531_video_standard
       068F  _lock59
       0690  _sdi_format
       0691  _sd_hd
       0692  _smpte
       0693  _rc_byp
       0694  _MOb_buffer
       0775  _CANPAGE_temp
       0776  _dashboard_counter_buffer
       083E  _canbus_status_buffer
       084D  _message_test_buffer
       08B1  _dolby_ac3_segments2
       0A07  _dolby_ac3_segments1
       0B5D  _dolby_e_segments2
       0B8A  _dolby_e_segments1
       0BB7  _data_segment_id
       0BC0  _revision_id
       0BC1  _receive_in2
       0BC3  _receive_in1
       0BC5  _buffer2_full
       0BC6  _buffer1_full
       0BC7  _frame_sync2
       0BC8  _frame_sync1
       0BC9  _plock60_5994
       0BCA  _plock720
       0BCB  _plock1080
       0BCC  _pframe_rate_60
       0BCD  _pframe_rate_50
       0BCE  _phd
       0BCF  _psd
       0BD0  _metadata_removal
       0BD1  _pvanc_detected
       0BD2  _agc_or_leveler
       0BD3  _Response55
       0BD7  _Parameter55
       0BDB  _Response54
       0BDF  _Parameter54
       0BE3  _Response53
       0BE7  _Parameter53
       0BEB  _Response52
       0BEF  _Parameter52
       0BF3  _Response51
       0BF7  _Parameter51
       0BFB  _Response47
       0BFF  _Response46
       0C03  _Response45
       0C07  _Parameter47
       0C0B  _Parameter46
       0C0F  _Parameter45
       0C13  _Response57
       0C17  _Parameter57
       0C1B  _Response56
       0C1F  _Parameter56
       0C23  _Response44
       0C27  _Response43
       0C2B  _Response42
       0C2F  _Response41
       0C33  _Parameter44
       0C37  _Parameter43
       0C3B  _Parameter42
       0C3F  _Parameter41
       0C43  _Menu6OID
       0C47  _MenuName5
       0C4B  _Receive35
       0C4F  _Receive34
       0C53  _Receive33
       0C57  _Receive32
       0C5B  _Receive31
       0C5F  _Response35
       0C63  _Response34
       0C67  _Response33
       0C6B  _Response32
       0C6F  _Response31
       0C73  _ParameterWebsite
       0C77  _ParamWebsite
       0C7B  _ParameterName
       0C7F  _ParamName
       0C83  _ParamManuName
       0C87  _ParamSoftwareRev
       0C8B  _ParamProductName
       0C8F  _ParameterManu
       0C93  _ParameterSoftware
       0C97  _ParameterProduct
       0C9B  _MenuName4
       0C9F  _MenuName3
       0CA3  _MenuName2
       0CA7  _MenuName1
       0CAB  _MenuName0
       0CAF  _MenuName
       0CB3  _MenuSet2
       0CB7  _MenuSet1
       0CBB  _MenuSet
       0CBF  _Menu5OID
       0CC3  _Menu4OID
       0CC7  _Menu3OID
       0CCB  _Menu2OID
       0CCF  _Menu1OID
       0CD3  _Menu0OID
       0CD7  _ParamOIDS
       0CDB  _Parameter713
       0CDF  _Parameter712
       0CE3  _Parameter711
       0CE7  _Parameter613
       0CEB  _Parameter612
       0CEF  _Parameter611
       0CF3  _Parameter67
       0CF7  _Parameter66
       0CFB  _Parameter65
       0CFF  _Parameter64
       0D03  _Parameter63
       0D07  _Parameter62
       0D0B  _Parameter61
       0D0F  _Parameter216
       0D13  _Parameter215
       0D17  _Parameter214
       0D1B  _Parameter210
       0D1F  _Response2F
       0D23  _Parameter2F
       0D27  _Parameter2C
       0D2B  _Parameter2B
       0D2F  _Parameter2D
       0D33  _Parameter2A
       0D37  _Parameter29
       0D3B  _Parameter27
       0D3F  _Parameter26
       0D43  _Parameter25
       0D47  _Parameter21B
       0D4B  _Parameter21A
       0D4F  _Parameter2E
       0D53  _Parameter23B
       0D57  _Parameter22B
       0D5B  _Parameter23A
       0D5F  _Parameter22A
       0D63  _Parameter24
       0D67  _Parameter28
       0D6B  _Response47_Message
       0DEB  _Response46_Message
       0E6B  _Response45_Message
       0EEB  _Response44_Message
       0F6B  _Response43_Message
       0FEB  _Response42_Message
       106B  _Response41_Message
       10EB  _pline_number_LSB
       10EC  _pline_number_MSB
       10ED  _paes2_alarm
       10EE  _paes1_alarm
       10EF  _vanc_detected
       10F0  _lock60_5994
       10F1  _lock625
       10F2  _lock525
       10F3  _lock720
       10F4  _lock1080
       10F5  _frame_rate_60
       10F6  _frame_rate_50
       10F7  _hd
       10F8  _sd
       10F9  _Adata
       10FA  _Aformat
       10FB  _Astatus
       10FC  __bss_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   004C =     76. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\iccv7avr\lib\crtatmega.o	[ crtatmega.s ]
v100w.o	[ v100w.c ]
M6205A.o	[ M6205A.c ]
ADC.o	[ ADC.c ]
altera.o	[ altera.c ]
eeprom.o	[ eeprom.c ]
sharc.o	[ sharc.c ]
gennum.o	[ gennum.c ]
CAN.o	[ CAN.c ]
DolbyMetadataReader.o	[ DolbyMetadataReader.c ]
Dashboard.o	[ Dashboard.c ]
cs84xx.o	[ cs84xx.c ]
<library>	[ asr16.s, gpop5.s, gpush.s, gpushx.s, gpushz.s, gpusha.s, gpushb.s, lsr16.s, struct.s, eepromrm169.s ]
[ eepromwm169.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

