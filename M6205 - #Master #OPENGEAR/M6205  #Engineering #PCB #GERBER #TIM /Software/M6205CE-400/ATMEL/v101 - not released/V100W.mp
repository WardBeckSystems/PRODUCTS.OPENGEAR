NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                        func_lit   0094   0080 =    128. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0094  __func_lit_start
       0114  __func_lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             lit   0114   030C =    780. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0114  _Menu0OID_Message
       0114  __lit_start
       0126  _Menu2OID_Message
       0132  _Menu3OID_Message
       0140  _Menu4OID_Message
       0156  _Menu5OID_Message
       016E  _Menu1OID_Message
       0188  _ParamOIDS_Message
       01EE  _Response51_Message
       01FB  _Response52_Message
       020A  _Response53_Message
       0216  _Response54_Message
       0220  _crcTable
       0420  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   0420   065A =   1626. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0420  __idata_start
       0A7A  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0A7A   FA80 =  64128. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       053D  __text_start
       053D  __start
       055F  _exit
       0560  _wait
       0568  _port_init
       0582  _watchdog_init
       0587  _initialization
       059E  _DATA_INITIALIZATION
       05A9  _HEX2STRING
       060D  _INVERT_DATA
       0619  _INVERT_INT_DATA
       0624  _MIRROR
       0650  _REFRESH_LEDS
       0955  _AUDIO_SYNC_CHECK
       098B  _SD_CLOCK_PHASE_CHECK
       0A15  _PROCESS_AUDIO_INFORMATION
       0A6E  _ALTERA_SORT
       0D3B  _main
       0FD6  _READ_DIP_SWITCHES
       0FDA  _PROCESS_DIP_SWITCHES
       1034  _SD_RESET
       1071  _VOLUME_Table
       1096  _ALTERA_ALIGNMENT_CHECK
       10D9  _adc_init
       10E4  _AD_CONVERTER_RESULT
       1117  _AD_CONVERTER_SETUP
       1144  _ADDRESS_TABLE
       1228  _ALTERA_RESET
       1232  _write_data
       1243  _read_data
       1253  _read_data1
       1263  _read_data2
       1273  _ALTERA_read_write
       1295  _ALTERA_read_write_data
       12B0  _EEPROM_initialization
       12B4  _SAVE_DATA
       12C5  _READ_BOARD_ISSUE
       12D8  _init_SHARC
       12DA  _SHARC_RESET
       12E5  _READ_GS1559_STATUS
       12F1  _PROCESS_SDI_LOCK_STATUS
       130E  _PROCESS_HD_SD_CONTROL
       1316  _init_CS8416
       1344  _CS8416_write_ALL
       1355  _CS8416_write1
       1364  _CS8416_write2
       1373  _CS8416_write_data
       1384  _CS8416_read1
       1398  _CS8416_read2
       13AC  _CS8416_read_data
       13BC  _CS8416_READ_LOCK_ALL
       13D3  _RESET_CS8416
       1433  _PARAMETER_UPDATE
       162E  _DATA_SETUP
       1705  _CAN_TX_TIMER
       1FCE  _DASHBOARD_RESPONSE_SETUP
       47BE  _SAVE_INFORMATION_EEPROM
       47D6  _RESTORE_INFORMATION_EEPROM
       47F5  _MESSAGE_CREATOR_WEBSITE_RESPONSE
       483C  _MESSAGE_CREATOR_WEBSITE
       48A1  _MESSAGE_CREATOR_SUPPLIER_RESPONSE
       48E8  _MESSAGE_CREATOR_SUPPLIER
       494D  _MESSAGE_CREATOR_PRODUCT_RESPONSE
       4994  _MESSAGE_CREATOR_PRODUCT
       49F9  _MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE
       4A4C  _MESSAGE_CREATOR_SOFTWARE_REVISION
       4AB1  _MESSAGE_CREATOR_NAME_RESPONSE
       4AF8  _MESSAGE_CREATOR_NAME
       4B5D  _MESSAGE_CREATOR_PARAMETER_24
       4E08  _MESSAGE_CREATOR_PARAMETER_22
       4F6D  _MESSAGE_CREATOR_PARAMETER_23
       50E3  _MESSAGE_CREATOR_PARAMETER_2D
       5148  _MESSAGE_CREATOR_PARAMETER_2D_RESPONSE
       5266  _MESSAGE_CREATOR_PARAMETER_2E
       5321  _MESSAGE_CREATOR_PARAMETER_2F
       5386  _MESSAGE_CREATOR_PARAMETER_2F_RESPONSE
       550D  _MESSAGE_CREATOR_PARAMETER_210
       567C  _MESSAGE_CREATOR_PARAMETER_214
       57B9  _MESSAGE_CREATOR_PARAMETER_215
       5874  _MESSAGE_CREATOR_PARAMETER_51
       58DA  _MESSAGE_CREATOR_PARAMETER_52
       5940  _MESSAGE_CREATOR_PARAMETER_52_RESPONSE
       5987  _MESSAGE_CREATOR_PARAMETER_615_715_RESPONSE
       59CE  _MESSAGE_CREATOR_PARAMETER_53
       5A34  _MESSAGE_CREATOR_PARAMETER_54
       5A9A  _MESSAGE_CREATOR_PARAMETER_55
       5AFF  _MESSAGE_CREATOR_PARAMETER_56
       5B65  _MESSAGE_CREATOR_PARAMETER_57
       5BCF  _MESSAGE_CREATOR_PARAMETER_57_RESPONSE
       5C29  _MESSAGE_CREATOR_MENU_NAME1
       5C6E  _MESSAGE_CREATOR_MENU_NAME2
       5CB4  _MESSAGE_CREATOR_MENU_NAME3
       5CFA  _MESSAGE_CREATOR_MENU_NAME4
       5D40  _MESSAGE_CREATOR_MENU_SET1
       5D85  _MESSAGE_CREATOR_MENU_SET2
       5DCB  _MESSAGE_CREATOR_PARAMETER_41
       5E38  _MESSAGE_CREATOR_PARAMETER_42
       5EA5  _MESSAGE_CREATOR_PARAMETER_43
       5F12  _MESSAGE_CREATOR_PARAMETER_71
       5FD3  _MESSAGE_CREATOR_PARAMETER_72
       6094  _MESSAGE_CREATOR_PARAMETER_73
       61C5  _MESSAGE_CREATOR_PARAMETER_74
       630E  _MESSAGE_CREATOR_PARAMETER_92
       644F  _MESSAGE_CREATOR_PARAMETER_75
       6590  _MESSAGE_CREATOR_PARAMETER_91
       66D1  _MESSAGE_CREATOR_PARAMETER_75_RESPONSE
       6729  _MESSAGE_CREATOR_PARAMETER_76
       6792  _MESSAGE_CREATOR_PARAMETER_76_RESPONSE
       67EA  _MESSAGE_CREATOR_PARAMETER_77
       6853  _MESSAGE_CREATOR_PARAMETER_77_RESPONSE
       68AA  _MESSAGE_CREATOR_PARAMETER_7F
       69BD  _MESSAGE_CREATOR_PARAMETER_710
       6AD0  _MESSAGE_CREATOR_PARAMETER_78
       6B39  _MESSAGE_CREATOR_PARAMETER_78_RESPONSE
       6B8F  _MESSAGE_CREATOR_PARAMETER_7C
       6BF5  _MESSAGE_CREATOR_PARAMETER_7C_RESPONSE
       6C3C  _MESSAGE_CREATOR_PARAMETER_7A
       6CA2  _MESSAGE_CREATOR_PARAMETER_7A_RESPONSE
       6CE9  _MESSAGE_CREATOR_PARAMETER_7B
       6D4F  _MESSAGE_CREATOR_PARAMETER_7B_RESPONSE
       6D96  _MESSAGE_CREATOR_PARAMETER_31
       6EAB  _MESSAGE_CREATOR_PARAMETER_32
       6FCA  _MESSAGE_CREATOR_PARAMETER_89
       7033  _MESSAGE_CREATOR_PARAMETER_89_RESPONSE
       7082  _MESSAGE_CREATOR_PARAMETER_8A
       70EB  _MESSAGE_CREATOR_PARAMETER_8A_RESPONSE
       713A  _timer0_init
       7148  _timer0_ovf_isr
       71E2  _timer1_init
       7203  _STARTUP_TIME
       72B1  _HEARTBEAT_TIME
       72BF  _DASHBOARD_TIME
       72CD  _REFRESH_TIME
       737D  _timer1_ovf_isr
       746A  _can_rx_isr
       7708  _CANRX
       781A  _getMessageCrc
       7847  _getMessageCrc1
       7874  _CANreset
       7ABC  _CAN_setup
       7AC2  _CANinit
       7AE0  _MultiFrameMessageTransmission
       7D2D  _MultiFrameMessageTransmission1
       7F16  _CANTX
       8009  _CANTX_BUFFER_CHECK
       8063  _MOB_ERROR_CHECKER
       808A  _STANDBY_MODE
       8090  _ENABLE_MODE
       80AF  _CAN_FUNCTIONS
       80C8  _init_CAT552
       80CA  _CAT552_RESET
       80D5  _RESET_DOLBY
       8118  _DOLBY_DECODER_STATUS
       8125  _DOLBY_CAT552_AUDIO_ERROR_CHECK
       817D  _strlen
       8189  push_arg4
       818B  push_arg2
       818E  div32u
       8190  mod32u
       8194  div32s
       8196  mod32s
       81C2  long_div_prolog
       81D5  long_div_epilog
       81E5  tst_R16_R19
       81EA  tst_R24_R27
       81EF  neg_R24_R27
       81F8  pop_xgsetF0FC
       8203  push_xgsetF0FC
       8205  push_xgset30FC
       8207  push_xgset00FC
       8209  push_xgset003C
       820E  push_xgset300C
       8213  pop_xgset300C
       8218  push_xgsetF00C
       821F  pop_xgsetF00C
       8226  push_xgset303C
       822D  pop_xgset303C
       8234  push_xgsetF03C
       823D  pop_xgsetF03C
       8246  neg32
       824F  asgnblk
       8267  _EEPROMread_extIO
       826E  _EEPROMwrite_extIO
       827D  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   065A =   1626. bytes (rel,con,ram)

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
       013B  _dolby_status_changed
       013C  _pdialnorm_settings
       013D  _ppcm_delay
       013E  _pdolby_selector
       013F  _save_settings
       0140  _line_number_MSB
       0141  _line_number_LSB
       0142  _max_programs
       0143  _parameter_change
       0144  _parameter_tx_complete
       0145  _parameter_refresh
       0146  _aes1_lock
       0147  _aes2_lock
       0148  _aes3_lock
       0149  _aes4_lock
       014A  _aes5_lock
       014B  _aes6_lock
       014C  _aes7_lock
       014D  _aes8_lock
       014E  _aes_lock1
       014F  _aes_lock2
       0150  _paes1_lock
       0151  _paes2_lock
       0152  _paes3_lock
       0153  _paes4_lock
       0154  _paes5_lock
       0155  _paes6_lock
       0156  _paes7_lock
       0157  _paes8_lock
       0158  _paes_lock1
       0159  _paes_lock2
       015A  _psdi_format
       015B  _frame_tx
       06BF  _destination_address
       06C0  _message_type
       06C1  _message_type_response
       06C2  _length
       06C3  _flags
       06C4  _frame_count
       06C5  _mob_temp
       06C6  _allow_tx
       06C7  _completed_CAN_tx
       06C8  _command_response
       06C9  _start_parameter_dump
       06CA  _time_elasped
       06CE  _timer_constant
       06D2  _message_index
       06D3  _MOB_test_buffer
       0705  _MOB_test_index
       0706  _MOB_read_buffer
       0738  _source_test_index
       0739  _canbus_status
       073A  _canbus_status_page_hold
       073B  _reboot_device
       073C  _pointer_index
       073D  _interrupt_counter
       073F  _dashboard_initializing
       0740  _tx_interrupt_counter
       0742  _can_data_rx
       0744  _dashboard_index
       0745  _MOB_error_counter
       0747  _dashboard_count
       0748  _MOB_buffer_free
       0749  _MOB_error
       074A  _Dolby_decoder_functioning
       074B  _pDolby_decoder_functioning
       074C  _Dolby_card_status
       074D  _pDolby_card_status
       074E  _dolby_counter
       0750  _cat_error_counter
       0751  _cat552_map_error_flag
       0752  _cat552_error_flag
       0753  _Dolby_card_stable
       0754  _dolby_audio_cat_error
       0755  _dolby_audio_cat_error_counter
       0757  _dolby_error_check_complete
       0758  _dolby_audio_cat_not_error_counter
       075A  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   075A   0715 =   1813. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       075A  _vertical_sync_counter
       075A  __bss_start
       075B  _vertical_sync_received
       075C  _Emb_Astatus
       075E  _SD_Astatus_clock_phase
       075F  _Dolby_Astatus
       0760  _Audio_sync_flag
       0761  _aes4_chact
       0762  _aes3_chact
       0763  _aes2_chact
       0764  _aes1_chact
       0765  _calibration_data
       0766  _input_selected
       0767  _audio_status
       0768  _sd_fifo_full
       0769  _group1_mux_detect
       076A  _sd_audio_stable
       076B  _dip_switches
       076C  _reset_counter
       076E  _ad_result_lower
       076F  _ad_result_upper
       0770  _altera_buffer_constant
       0772  _ALTERA_BUFFER_in
       092A  _ALTERA_BUFFER_out
       0AE2  _dvb_asi
       0AE3  _gs1559_locked
       0AE4  _lock59
       0AE5  _sdi_format
       0AE6  _psmpte
       0AE7  _sd_hd
       0AE8  _smpte
       0AE9  _rc_byp
       0AEA  _Adata
       0AEB  _Aformat
       0AEC  _Astatus
       0AED  _Response57
       0AF1  _Response56
       0AF5  _Response55
       0AF9  _Response54
       0AFD  _Response53
       0B01  _Response52
       0B05  _Response51
       0B09  _Current_Message_Parameter
       0B0D  _MenuSet2
       0B11  _MenuSet1
       0B15  _MenuSet
       0B19  _Menu5OID
       0B1D  _Menu4OID
       0B21  _Menu3OID
       0B25  _Menu2OID
       0B29  _Menu1OID
       0B2D  _Menu0OID
       0B31  _ParamOIDS
       0B35  _Current_Message
       0C39  _pframerate
       0C3A  _pdolbye_config
       0C3B  _plock625
       0C3C  _plock525
       0C3D  _plock60_5994
       0C3E  _plock720
       0C3F  _plock1080
       0C40  _pframe_rate_60
       0C41  _pframe_rate_50
       0C42  _phd
       0C43  _psd
       0C44  _pvanc_detected
       0C45  _dolby_card_active4_change
       0C46  _dolby_card_active3_change
       0C47  _dolby_card_active2_change
       0C48  _pdolby_card_active
       0C49  _dashboard_communications
       0C4A  _dolby_selector_changed
       0C4B  _aes2_output_status_change
       0C4C  _aes1_output_status_change
       0C4D  _paes2_src_bypass
       0C4E  _paes1_src_bypass
       0C4F  _raw_dolby_card_active
       0C50  _dolby_selector
       0C51  _dolby_card_active
       0C52  _pcm_delay
       0C53  _dialnorm_change
       0C54  _audio_group_detect
       0C55  _framerate
       0C56  _dolbye_config
       0C57  _aes_volume_lower
       0C58  _aes_volume_upper
       0C59  _volume_lower
       0C5A  _volume_upper
       0C5B  _ext_aes1_compressed
       0C5C  _ext_aes1_format
       0C5D  _ext_aes2_compressed
       0C5E  _ext_aes2_format
       0C5F  _pframe_rate_25
       0C60  _frame_rate_25
       0C61  _pframe_rate_30
       0C62  _frame_rate_30
       0C63  _pframe_rate_24
       0C64  _frame_rate_24
       0C65  _phd_audio_clock
       0C66  _hd_audio_clock
       0C67  _aes8_compressed
       0C68  _aes7_compressed
       0C69  _aes6_compressed
       0C6A  _aes5_compressed
       0C6B  _aes4_compressed
       0C6C  _aes3_compressed
       0C6D  _aes2_compressed
       0C6E  _aes1_compressed
       0C6F  _aes8_format
       0C70  _aes7_format
       0C71  _aes6_format
       0C72  _aes5_format
       0C73  _aes4_format
       0C74  _aes3_format
       0C75  _aes2_format
       0C76  _aes1_format
       0C77  _pline_number_LSB
       0C78  _pline_number_MSB
       0C79  _vanc_detected
       0C7A  _lock60_5994
       0C7B  _lock625
       0C7C  _lock525
       0C7D  _lock720
       0C7E  _lock1080
       0C7F  _frame_rate_60
       0C80  _frame_rate_50
       0C81  _hd
       0C82  _sd
       0C83  _dialnorm_settings
       0C84  _MOb_buffer
       0D65  _CANPAGE_temp
       0D66  _dashboard_counter_buffer
       0E2E  _canbus_status_buffer
       0E3D  _message_test_buffer
       0E6F  __bss_end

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
cs84xx.o	[ cs84xx.c ]
Dashboard2.o	[ Dashboard2.c ]
CAN-05.o	[ CAN ]
CAT552.o	[ CAT552.c ]
<library>	[ strlen.s, asave.s, div32.s, gpop5.s, gpush.s, gpushx.s, gpushz.s, gpusha.s, gpushb.s, lneg.s, struct.s ]
[ eepromrm169.s, eepromwm169.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x3c

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

