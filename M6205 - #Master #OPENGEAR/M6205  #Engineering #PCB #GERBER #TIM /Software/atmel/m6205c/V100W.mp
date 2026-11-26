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
                             lit   00C0   0D37 =   3383. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       00C0  _crcTable
       00C0  __lit_start
       02C0  _MenuName_Message
       02CE  _MenuName0_Message
       02E0  _MenuName1_Message
       02E9  _MenuName2_Message
       02F4  _MenuName3_Message
       0307  _Menu0OID_Message
       0319  _Menu1OID_Message
       0325  _Menu2OID_Message
       0337  _Menu3OID_Message
       0355  _Menu4OID_Message
       0373  _MenuSet_Message
       037E  _MenuSet1_Message
       038A  _ParamOIDS_Message
       03B8  _ParamProductName_Message
       03C3  _ParamName_Message
       03F9  _ParamManuName_Message
       040F  _ParamWebsite_Message
       0425  _ParameterWebsite_Message
       043A  _ParameterProduct_Message
       044F  _ParameterName_Message
       0461  _ParameterManu_Message
       0477  _ParameterBoard_Message
       048E  _ParameterSoftware_Message
       04A8  _Parameter21_Message
       04D2  _Parameter24_Message
       0526  _Parameter22A_Message
       0589  _Parameter22B_Message
       05EC  _Parameter23A_Message
       064F  _Parameter23B_Message
       06B2  _Parameter25_Message
       0711  _Parameter26_Message
       0770  _Parameter27_Message
       07CF  _Parameter28_Message
       082E  _Parameter29_Message
       088D  _Parameter2A_Message
       08EC  _Parameter2B_Message
       094B  _Parameter2C_Message
       09AA  _Parameter2E_Message
       09C8  _Response31_Message
       09DC  _Parameter32_Message
       09EF  _Response32_Message
       0A2E  _Parameter33_Message
       0B21  _Parameter34_Message
       0B3E  _Parameter35_Message
       0B69  _Parameter31A_Message
       0C5D  _Parameter31B_Message
       0C84  _Parameter31C_Message
       0CA3  _Parameter31D_Message
       0CC1  _Parameter31E_Message
       0D11  _Parameter31F_Message
       0D30  _Parameter323_Message
       0D63  _Parameter330_Message
       0D8F  _Parameter331_Message
       0DC3  _Parameter332_Message
       0DF7  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   0DF7   018A =    394. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0DF7  __idata_start
       0F81  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0F82   B5D0 =  46544. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       07C1  __text_start
       07C1  __start
       07E3  _exit
       07E4  _wait
       07EC  _port_init
       0806  _watchdog_init
       080B  _initialization
       0822  _DATA_INITIALIZATION
       082D  _INVERT_DATA
       0839  _MIRROR
       0865  _REFRESH_LEDS
       0879  _ALTERA_ALIGNMENT_CHECK
       08BC  _AUDIO_SYNC_CHECK
       08EE  _SD_CLOCK_PHASE_CHECK
       0968  _ALTERA_SORT
       0A3F  _main
       0A8F  _adc_init
       0A9A  _AD_CONVERTER_RESULT
       0ACD  _AD_CONVERTER_SETUP
       0AFA  _ADDRESS_TABLE
       0BDE  _ALTERA_RESET
       0BE8  _write_data
       0BF9  _read_data
       0C09  _read_data1
       0C19  _read_data2
       0C29  _ALTERA_read_write
       0C42  _ALTERA_read
       0C94  _ALTERA_read_write_data
       0CB0  _EEPROM_initialization
       0CB4  _SAVE_DATA
       0CC5  _READ_BOARD_ISSUE
       0CD8  _init_SHARC
       0CDA  _SHARC_RESET
       0CE5  _READ_GS1559_STATUS
       0CFD  _PROCESS_SDI_LOCK_STATUS
       0D15  _PROCESS_HD_SD_CONTROL
       0D1D  _GS1559_WRITE
       0D3D  _GS1559_READ
       0D61  _GS1559_READ_REGISTER
       0D8D  _GS1559_WRITE_REGISTER
       0D95  _GS1531_WRITE
       0DB5  _GS1531_READ
       0DD9  _GS1531_READ_REGISTER
       0DEA  _timer0_init
       0DF8  _timer0_ovf_isr
       0E68  _timer1_init
       0E8B  _timer1_ovf_isr
       0F55  _can_rx_isr
       11EF  _CANRX
       12EF  _CANRX_buffer
       1409  _getMessageCrc
       1436  _getMessageCrc1
       1463  _CANreset
       1935  _Upgrade_CANreset
       1E11  _CANinit
       1E34  _MultiFrameMessageTransmission
       2083  _MultiFrameMessageTransmission1
       226E  _MultiFrameMessageReception
       24A5  _CANTX
       2598  _CANTX_BUFFER_CHECK
       25F2  _MOB_ERROR_CHECKER
       2619  _STANDBY_MODE
       261F  _ENABLE_MODE
       263E  _CAN_FUNCTIONS
       265A  _PROCESS_METADATA_FRAME
       27BF  _Sync_Segment
       27CD  _Dolby_E_Complete_Metadata_Data_Segment
       2810  _Dolby_E_Essential_Metadata_Data_Segment
       2847  _Dolby_Digital_Complete_Program_Metadata_XBSI
       2A05  _Dolby_Digital_Complete_Program_Metadata_BSI
       2B82  _Dolby_Digital_Essential_Program_Metadata
       2C9E  _Data_Segment_Checksum
       2CB7  _PARAMETER_UPDATE
       2DAD  _DATA_SETUP
       32F6  _CAN_TX_TIMER
       3AA5  _DASHBOARD_RESPONSE_SETUP
       61EE  _SAVE_INFORMATION_EEPROM
       6200  _RESTORE_INFORMATION_EEPROM
       6218  push_arg4
       621A  push_arg2
       621D  asr16
       6224  empy16s
       6234  pop_xgsetF0FC
       623F  push_xgsetF0FC
       6241  push_xgset30FC
       6243  push_xgset00FC
       6245  push_xgset003C
       624A  push_xgset300C
       624F  pop_xgset300C
       6254  push_xgset303C
       625B  pop_xgset303C
       6262  push_xgsetF03C
       626B  pop_xgsetF03C
       6274  lsr16
       627B  asgnblk
       6293  _EEPROMread_extIO
       629A  _EEPROMwrite_extIO
       62A9  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   018A =    394. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  __data_start
       0100  _mod_address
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
       011C  _SD_ch1_sample_count
       011D  _SD_ch2_sample_count
       011E  _SD_ch3_sample_count
       011F  _SD_ch4_sample_count
       0120  _error_checker
       0122  _error_counter_constant
       0124  _error0
       0125  _audio_sync_error_checker
       0127  _audio_sync_error_counter_constant
       0129  _error1
       012A  _sd_clock_phase_error_checker
       012C  _sd_clock_phase_error_counter_constant
       012E  _error2
       012F  _board_revision
       0130  _ad_result
       0132  _ad_flag
       0133  _ad_counter
       0135  _counter
       0136  _pALTERA13
       0137  _data_sync_verified
       0138  _CD
       0139  _destination_address
       013A  _message_type
       013B  _message_type_response
       013C  _length
       013D  _flags
       013E  _frame_count
       013F  _mob_temp
       0140  _allow_tx
       0141  _completed_CAN_tx
       0142  _command_response
       0143  _start_parameter_dump
       0144  _time_elasped
       0148  _timer_constant
       014C  _message_index
       014D  _flag_index
       014E  _canbus_status
       014F  _canbus_status_page_hold
       0150  _reboot_device
       0151  _pointer_index
       0152  _interrupt_counter
       0154  _dashboard_initializing
       0155  _tx_interrupt_counter
       0157  _can_data_rx
       0159  _dashboard_index
       015A  _MOB_error_counter
       015C  _dashboard_count
       015D  _index_mob
       015E  _mob_counter
       015F  _MOB_buffer_free
       0160  _MOB_error
       0161  _Last_Fragmented_Frame_MOB_Number
       0162  _rx_pointer_index
       0164  _permit_last_frame
       0165  _frame_sync1_received
       0166  _frame_sync2_received
       0167  _data_segment_size
       0168  _data_segments
       0169  _ParamBoardRev_Message
       0173  _ParamSoftwareRev_Message
       017C  _aes1_alarm
       017D  _aes2_alarm
       017E  _Parameter2D_Message
       01AD  _line_number_MSB
       01AE  _line_number_LSB
       01AF  _Response2E_Message
       01C2  _Response33_Message
       01D6  _Receive33_Message
       01EA  _Response34_Message
       01FE  _Receive34_Message
       0212  _Response35_Message
       0226  _Receive35_Message
       023A  _agc_input_count
       023B  _group_sel1
       023C  _group_sel2
       023D  _cascade
       023E  _aes1_output
       023F  _aes2_output
       0240  _aes3_output
       0241  _aes4_output
       0242  _aes5_output
       0243  _aes6_output
       0244  _aes7_output
       0245  _aes8_output
       0246  _parameter_change
       0247  _parameter_tx_complete
       0248  _parameter_refresh
       0249  _aes1_lock
       024A  _aes2_lock
       024B  _aes3_lock
       024C  _aes4_lock
       024D  _aes5_lock
       024E  _aes6_lock
       024F  _aes7_lock
       0250  _aes8_lock
       0251  _aes_lock1
       0252  _aes_lock2
       0253  _aes1_output_trimH
       0254  _aes2_output_trimH
       0255  _aes3_output_trimH
       0256  _aes4_output_trimH
       0257  _aes5_output_trimH
       0258  _aes6_output_trimH
       0259  _aes7_output_trimH
       025A  _aes8_output_trimH
       025B  _aes1_output_trimL
       025C  _aes2_output_trimL
       025D  _aes3_output_trimL
       025E  _aes4_output_trimL
       025F  _aes5_output_trimL
       0260  _aes6_output_trimL
       0261  _aes7_output_trimL
       0262  _aes8_output_trimL
       0263  _paes1_lock
       0264  _paes2_lock
       0265  _paes3_lock
       0266  _paes4_lock
       0267  _paes5_lock
       0268  _paes6_lock
       0269  _paes7_lock
       026A  _paes8_lock
       026B  _paes_lock1
       026C  _paes_lock2
       026D  _psdi_format
       026E  _pgroup_sel1
       026F  _pgroup_sel2
       0270  _audio1
       0271  _audio2
       0272  _save_settings_output
       0273  _save_settings_input
       0274  _save_settings_audio
       0275  _signal_status_change
       0276  _aes1_output_agc_enabled
       0277  _aes2_output_agc_enabled
       0278  _aes3_output_agc_enabled
       0279  _aes4_output_agc_enabled
       027A  _aes5_output_agc_enabled
       027B  _aes6_output_agc_enabled
       027C  _aes7_output_agc_enabled
       027D  _aes8_output_agc_enabled
       027E  _target1
       027F  _target2
       0280  _ratio1
       0281  _ratio2
       0282  _range1
       0283  _range2
       0284  _peak1
       0285  _peak2
       0286  _threshold
       0287  _OID_check1
       0288  _OID_check0
       0289  _frame_tx
       028A  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   028A   0E16 =   3606. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       028A  __bss_start
       028A  _SD_Astatus_clock_phase
       028B  _Dolby_Astatus
       028C  _Audio_sync_flag
       028D  _output4
       028E  _output3
       028F  _output2
       0290  _output1
       0291  _volume10R
       0292  _volume9R
       0293  _volume8R
       0294  _volume7R
       0295  _volume6R
       0296  _volume5R
       0297  _volume4R
       0298  _volume3R
       0299  _volume2R
       029A  _volume1R
       029B  _volume10L
       029C  _volume9L
       029D  _volume8L
       029E  _volume7L
       029F  _volume6L
       02A0  _volume5L
       02A1  _volume4L
       02A2  _volume3L
       02A3  _volume2L
       02A4  _volume1L
       02A5  _calibration_data
       02A6  _input_selected
       02A7  _audio_status
       02A8  _Astatus
       02A9  _ad_result_lower
       02AA  _ad_result_upper
       02AB  _ALTERA_BUFFER_in
       02FF  _ALTERA_BUFFER_out
       0353  _ALTERA18
       0354  _ALTERA17
       0355  _ALTERA16
       0356  _ALTERA15
       0357  _ALTERA14
       0358  _ALTERA13
       0359  _ALTERA12
       035A  _ALTERA11
       035B  _ALTERA10
       035C  _ALTERA9
       035D  _ALTERA8
       035E  _ALTERA7
       035F  _ALTERA6
       0360  _ALTERA5
       0361  _ALTERA4
       0362  _ALTERA3
       0363  _ALTERA2
       0364  _ALTERA1
       0365  _dvb_asi
       0366  _gs1559_locked
       0367  _gs1559_interlace_progressive
       0368  _gs1559_video_standard
       0369  _gs1531_video_standard
       036B  _lock59
       036C  _sdi_format
       036D  _sd_hd
       036E  _smpte
       036F  _rc_byp
       0370  _Data
       0377  _MOb_buffer
       0458  _CANPAGE_temp
       0459  _dashboard_counter_buffer
       0521  _canbus_status_buffer
       0530  _buffer_MOb
       0B0C  _message_test_buffer
       0C9C  _dolby_ac3_segments2
       0D80  _dolby_ac3_segments1
       0E64  _dolby_e_segments2
       0E82  _dolby_e_segments1
       0EA0  _data_segment_id
       0EA6  _revision_id
       0EA7  _receive_in2
       0EA9  _receive_in1
       0EAB  _buffer2_full
       0EAC  _buffer1_full
       0EAD  _frame_sync2
       0EAE  _frame_sync1
       0EAF  _metadata_removal
       0EB0  _agc_or_leveler
       0EB1  _Receive35
       0EB8  _Receive34
       0EBF  _Receive33
       0EC6  _Receive32
       0ECD  _Receive31
       0ED4  _Response35
       0EDB  _Response34
       0EE2  _Response33
       0EE9  _Response32
       0EF0  _Response31
       0EF7  _ParameterWebsite
       0EFE  _ParamWebsite
       0F05  _ParameterName
       0F0C  _ParamName
       0F13  _ParamManuName
       0F1A  _ParamSoftwareRev
       0F21  _ParamProductName
       0F28  _ParameterManu
       0F2F  _ParameterSoftware
       0F36  _ParameterProduct
       0F3D  _MenuName3
       0F44  _MenuName2
       0F4B  _MenuName1
       0F52  _MenuName0
       0F59  _MenuName
       0F60  _MenuSet2
       0F67  _MenuSet1
       0F6E  _MenuSet
       0F75  _Menu4OID
       0F7C  _Menu3OID
       0F83  _Menu2OID
       0F8A  _Menu1OID
       0F91  _Menu0OID
       0F98  _ParamOIDS
       0F9F  _Response2E
       0FA6  _Parameter2E
       0FAD  _Parameter332
       0FB4  _Parameter331
       0FBB  _Parameter330
       0FC2  _Parameter2D
       0FC9  _Parameter323
       0FD0  _Parameter31F
       0FD7  _Parameter31E
       0FDE  _Parameter31D
       0FE5  _Parameter31C
       0FEC  _Parameter31B
       0FF3  _Parameter31A
       0FFA  _Parameter3E
       1001  _Parameter3D
       1008  _Parameter3C
       100F  _Parameter35
       1016  _Parameter34
       101D  _Parameter33
       1024  _Parameter32
       102B  _Parameter31
       1032  _Parameter2C
       1039  _Parameter2B
       1040  _Parameter2A
       1047  _Parameter29
       104E  _Parameter28
       1055  _Parameter27
       105C  _Parameter26
       1063  _Parameter25
       106A  _Parameter24
       1071  _Parameter23B
       1078  _Parameter22B
       107F  _Parameter23A
       1086  _Parameter22A
       108D  _Parameter21
       1094  _paes2_alarm
       1095  _paes1_alarm
       1096  _vanc_detected
       1097  _lock50_5994
       1098  _lock625
       1099  _lock525
       109A  _lock720
       109B  _lock1080
       109C  _frame_rate_60
       109D  _frame_rate_50
       109E  _hd
       109F  _sd
       10A0  __bss_end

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
<library>	[ asave.s, asr16.s, emul16s.s, gpop5.s, gpush.s, gpushx.s, gpusha.s, gpushb.s, lsr16.s, struct.s, eepromrm169.s ]
[ eepromwm169.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

