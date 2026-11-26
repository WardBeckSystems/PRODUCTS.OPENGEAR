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
                             lit   0114   02A6 =    678. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0114  _Menu0OID_Message
       0114  __lit_start
       0126  _Menu2OID_Message
       012E  _Menu4OID_Message
       0136  _Menu5OID_Message
       0140  _Menu1OID_Message
       014E  _ParamOIDS_Message
       0188  _Response51_Message
       0195  _Response52_Message
       01A4  _Response53_Message
       01B0  _Response54_Message
       01BA  _crcTable
       03BA  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   03BA   0680 =   1664. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       03BA  __idata_start
       0A3A  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0A3A   E802 =  59394. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       051D  __start
       051D  __text_start
       053F  _exit
       0540  _wait
       0548  _port_init
       0562  _watchdog_init
       0567  _initialization
       057E  _DATA_INITIALIZATION
       0589  _HEX2STRING
       05ED  _INVERT_DATA
       05F9  _INVERT_INT_DATA
       0604  _MIRROR
       0630  _REFRESH_LEDS
       0935  _AUDIO_SYNC_CHECK
       096B  _SD_CLOCK_PHASE_CHECK
       09F5  _PROCESS_AUDIO_INFORMATION
       0A4E  _ALTERA_SORT
       0D05  _main
       0F36  _READ_DIP_SWITCHES
       0F3A  _PROCESS_DIP_SWITCHES
       0F89  _SD_RESET
       0FC3  _VOLUME_Table
       0FE8  _ALTERA_ALIGNMENT_CHECK
       102B  _adc_init
       1036  _AD_CONVERTER_RESULT
       1069  _AD_CONVERTER_SETUP
       1096  _ADDRESS_TABLE
       117A  _ALTERA_RESET
       1184  _write_data
       1195  _read_data
       11A5  _read_data1
       11B5  _read_data2
       11C5  _ALTERA_read_write
       11E7  _ALTERA_read_write_data
       1202  _EEPROM_initialization
       1206  _SAVE_DATA
       1217  _READ_BOARD_ISSUE
       122A  _init_SHARC
       122C  _SHARC_RESET
       1237  _READ_GS1559_STATUS
       1243  _PROCESS_SDI_LOCK_STATUS
       1260  _PROCESS_HD_SD_CONTROL
       1268  _init_CS8416
       1296  _CS8416_write_ALL
       12A7  _CS8416_write1
       12B6  _CS8416_write2
       12C5  _CS8416_write_data
       12D6  _CS8416_read1
       12EA  _CS8416_read2
       12FE  _CS8416_read_data
       130E  _CS8416_READ_LOCK_ALL
       1325  _RESET_CS8416
       1385  _PARAMETER_UPDATE
       153F  _DATA_SETUP
       15FE  _CAN_TX_TIMER
       1C3D  _DASHBOARD_RESPONSE_SETUP
       409C  _MESSAGE_CREATOR_WEBSITE_RESPONSE
       40E3  _MESSAGE_CREATOR_WEBSITE
       4148  _MESSAGE_CREATOR_SUPPLIER_RESPONSE
       418F  _MESSAGE_CREATOR_SUPPLIER
       41F4  _MESSAGE_CREATOR_PRODUCT_RESPONSE
       423B  _MESSAGE_CREATOR_PRODUCT
       42A0  _MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE
       42F3  _MESSAGE_CREATOR_SOFTWARE_REVISION
       4358  _MESSAGE_CREATOR_NAME_RESPONSE
       439F  _MESSAGE_CREATOR_NAME
       4404  _MESSAGE_CREATOR_PARAMETER_24
       46AF  _MESSAGE_CREATOR_PARAMETER_22
       4814  _MESSAGE_CREATOR_PARAMETER_23
       498A  _MESSAGE_CREATOR_PARAMETER_2D
       49EF  _MESSAGE_CREATOR_PARAMETER_2D_RESPONSE
       4B0D  _MESSAGE_CREATOR_PARAMETER_2E
       4BC8  _MESSAGE_CREATOR_PARAMETER_2F
       4C2D  _MESSAGE_CREATOR_PARAMETER_2F_RESPONSE
       4DB4  _MESSAGE_CREATOR_PARAMETER_210
       4F23  _MESSAGE_CREATOR_PARAMETER_214
       5060  _MESSAGE_CREATOR_PARAMETER_215
       511B  _MESSAGE_CREATOR_PARAMETER_51
       5181  _MESSAGE_CREATOR_PARAMETER_52
       51E7  _MESSAGE_CREATOR_PARAMETER_52_RESPONSE
       522E  _MESSAGE_CREATOR_PARAMETER_615_715_RESPONSE
       5275  _MESSAGE_CREATOR_PARAMETER_53
       52DB  _MESSAGE_CREATOR_PARAMETER_54
       5341  _MESSAGE_CREATOR_PARAMETER_55
       53A6  _MESSAGE_CREATOR_PARAMETER_56
       540C  _MESSAGE_CREATOR_PARAMETER_57
       5476  _MESSAGE_CREATOR_PARAMETER_57_RESPONSE
       54D0  _MESSAGE_CREATOR_MENU_NAME1
       5515  _MESSAGE_CREATOR_MENU_NAME2
       555B  _MESSAGE_CREATOR_MENU_NAME3
       55A1  _MESSAGE_CREATOR_MENU_NAME4
       55E7  _MESSAGE_CREATOR_MENU_SET1
       562C  _MESSAGE_CREATOR_MENU_SET2
       5672  _MESSAGE_CREATOR_PARAMETER_41
       56DF  _MESSAGE_CREATOR_PARAMETER_42
       574C  _MESSAGE_CREATOR_PARAMETER_43
       57B9  _MESSAGE_CREATOR_PARAMETER_71
       587A  _MESSAGE_CREATOR_PARAMETER_72
       593B  _MESSAGE_CREATOR_PARAMETER_73
       5A6C  _MESSAGE_CREATOR_PARAMETER_74
       5B9D  _MESSAGE_CREATOR_PARAMETER_75
       5D63  _MESSAGE_CREATOR_PARAMETER_75_RESPONSE
       5DBB  _MESSAGE_CREATOR_PARAMETER_76
       5E24  _MESSAGE_CREATOR_PARAMETER_76_RESPONSE
       5E7C  _MESSAGE_CREATOR_PARAMETER_77
       5EE5  _MESSAGE_CREATOR_PARAMETER_77_RESPONSE
       5F3C  _MESSAGE_CREATOR_PARAMETER_7F
       604F  _MESSAGE_CREATOR_PARAMETER_710
       6162  _MESSAGE_CREATOR_PARAMETER_78
       61CB  _MESSAGE_CREATOR_PARAMETER_78_RESPONSE
       6221  _MESSAGE_CREATOR_PARAMETER_7C
       6287  _MESSAGE_CREATOR_PARAMETER_7C_RESPONSE
       62CE  _MESSAGE_CREATOR_PARAMETER_7A
       6334  _MESSAGE_CREATOR_PARAMETER_7A_RESPONSE
       637B  _MESSAGE_CREATOR_PARAMETER_7B
       63E1  _MESSAGE_CREATOR_PARAMETER_7B_RESPONSE
       6428  _MESSAGE_CREATOR_PARAMETER_31
       653D  _MESSAGE_CREATOR_PARAMETER_32
       665C  _SAVE_INFORMATION_EEPROM
       6662  _RESTORE_INFORMATION_EEPROM
       666B  _MESSAGE_CREATOR_PARAMETER_89
       66D4  _MESSAGE_CREATOR_PARAMETER_89_RESPONSE
       6723  _MESSAGE_CREATOR_PARAMETER_8A
       678C  _MESSAGE_CREATOR_PARAMETER_8A_RESPONSE
       67DB  _timer0_init
       67E9  _timer0_ovf_isr
       6883  _timer1_init
       68A4  _STARTUP_TIME
       6952  _HEARTBEAT_TIME
       6960  _DASHBOARD_TIME
       696E  _REFRESH_TIME
       6A1E  _timer1_ovf_isr
       6B0B  _can_rx_isr
       6DA9  _CANRX
       6EBB  _getMessageCrc
       6EE8  _getMessageCrc1
       6F15  _CANreset
       715D  _CAN_setup
       7163  _CANinit
       7181  _MultiFrameMessageTransmission
       73CE  _MultiFrameMessageTransmission1
       75B7  _CANTX
       76AA  _CANTX_BUFFER_CHECK
       7704  _MOB_ERROR_CHECKER
       772B  _STANDBY_MODE
       7731  _ENABLE_MODE
       7750  _CAN_FUNCTIONS
       7769  _init_CAT552
       776B  _CAT552_RESET
       7776  _RESET_DOLBY
       77B9  _DOLBY_DECODER_STATUS
       77C6  _DOLBY_CAT552_AUDIO_ERROR_CHECK
       781E  _strlen
       782A  push_arg4
       782C  push_arg2
       782F  div32u
       7831  mod32u
       7835  div32s
       7837  mod32s
       7863  long_div_prolog
       7876  long_div_epilog
       7886  tst_R16_R19
       788B  tst_R24_R27
       7890  neg_R24_R27
       7899  pop_xgsetF0FC
       78A4  push_xgsetF0FC
       78A6  push_xgset30FC
       78A8  push_xgset00FC
       78AA  push_xgset003C
       78AF  push_xgset300C
       78B4  pop_xgset300C
       78B9  push_xgsetF00C
       78C0  pop_xgsetF00C
       78C7  push_xgset303C
       78CE  pop_xgset303C
       78D5  push_xgsetF03C
       78DE  pop_xgsetF03C
       78E7  neg32
       78F0  asgnblk
       7908  _EEPROMread_extIO
       790F  _EEPROMwrite_extIO
       791E  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0680 =   1664. bytes (rel,con,ram)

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
       0123  _sdi_no_lock_occurred
       0124  _board_revision
       0125  _ad_result
       0127  _ad_flag
       0128  _ad_counter
       012A  _counter
       012B  _data_sync_verified
       012C  _CD
       012D  _lock_status
       012E  _lock_counter
       0130  _x
       0131  _dashboard_enabled
       0132  _create_message
       0133  _no_more_programs
       0134  _datarate_count
       0135  _program_count
       0136  _sdi_change
       0137  _aes1_src_bypass
       0138  _aes2_src_bypass
       0139  _pdialnorm_settings
       013A  _ppcm_delay
       013B  _save_settings
       013C  _line_number_MSB
       013D  _line_number_LSB
       013E  _max_programs
       013F  _parameter_change
       0140  _parameter_tx_complete
       0141  _parameter_refresh
       0142  _aes1_lock
       0143  _aes2_lock
       0144  _aes3_lock
       0145  _aes4_lock
       0146  _aes5_lock
       0147  _aes6_lock
       0148  _aes7_lock
       0149  _aes8_lock
       014A  _aes_lock1
       014B  _aes_lock2
       014C  _paes1_lock
       014D  _paes2_lock
       014E  _paes3_lock
       014F  _paes4_lock
       0150  _paes5_lock
       0151  _paes6_lock
       0152  _paes7_lock
       0153  _paes8_lock
       0154  _paes_lock1
       0155  _paes_lock2
       0156  _psdi_format
       0157  _frame_tx
       06E6  _destination_address
       06E7  _message_type
       06E8  _message_type_response
       06E9  _length
       06EA  _flags
       06EB  _frame_count
       06EC  _mob_temp
       06ED  _allow_tx
       06EE  _completed_CAN_tx
       06EF  _command_response
       06F0  _start_parameter_dump
       06F1  _time_elasped
       06F5  _timer_constant
       06F9  _message_index
       06FA  _MOB_test_buffer
       072C  _MOB_test_index
       072D  _MOB_read_buffer
       075F  _source_test_index
       0760  _canbus_status
       0761  _canbus_status_page_hold
       0762  _reboot_device
       0763  _pointer_index
       0764  _interrupt_counter
       0766  _dashboard_initializing
       0767  _tx_interrupt_counter
       0769  _can_data_rx
       076B  _dashboard_index
       076C  _MOB_error_counter
       076E  _dashboard_count
       076F  _MOB_buffer_free
       0770  _MOB_error
       0771  _Dolby_decoder_functioning
       0772  _Dolby_card_status
       0773  _dolby_counter
       0775  _pDolby_decoder_functioning
       0776  _cat_error_counter
       0777  _cat552_map_error_flag
       0778  _cat552_error_flag
       0779  _Dolby_card_stable
       077A  _dolby_audio_cat_error
       077B  _dolby_audio_cat_error_counter
       077D  _dolby_error_check_complete
       077E  _dolby_audio_cat_not_error_counter
       0780  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0780   0713 =   1811. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0780  __bss_start
       0780  _vertical_sync_counter
       0781  _vertical_sync_received
       0782  _Emb_Astatus
       0784  _SD_Astatus_clock_phase
       0785  _Dolby_Astatus
       0786  _Audio_sync_flag
       0787  _aes4_chact
       0788  _aes3_chact
       0789  _aes2_chact
       078A  _aes1_chact
       078B  _calibration_data
       078C  _input_selected
       078D  _audio_status
       078E  _sd_fifo_full
       078F  _group1_mux_detect
       0790  _sd_audio_stable
       0791  _dip_switches
       0792  _reset_counter
       0794  _ad_result_lower
       0795  _ad_result_upper
       0796  _altera_buffer_constant
       0798  _ALTERA_BUFFER_in
       0950  _ALTERA_BUFFER_out
       0B08  _dvb_asi
       0B09  _gs1559_locked
       0B0A  _lock59
       0B0B  _sdi_format
       0B0C  _psmpte
       0B0D  _sd_hd
       0B0E  _smpte
       0B0F  _rc_byp
       0B10  _Adata
       0B11  _Aformat
       0B12  _Astatus
       0B13  _Response57
       0B17  _Response56
       0B1B  _Response55
       0B1F  _Response54
       0B23  _Response53
       0B27  _Response52
       0B2B  _Response51
       0B2F  _Current_Message_Parameter
       0B33  _MenuSet2
       0B37  _MenuSet1
       0B3B  _MenuSet
       0B3F  _Menu5OID
       0B43  _Menu4OID
       0B47  _Menu3OID
       0B4B  _Menu2OID
       0B4F  _Menu1OID
       0B53  _Menu0OID
       0B57  _ParamOIDS
       0B5B  _Current_Message
       0C5F  _pframerate
       0C60  _pdolbye_config
       0C61  _plock625
       0C62  _plock525
       0C63  _plock60_5994
       0C64  _plock720
       0C65  _plock1080
       0C66  _pframe_rate_60
       0C67  _pframe_rate_50
       0C68  _phd
       0C69  _psd
       0C6A  _pvanc_detected
       0C6B  _dolby_card_active4_change
       0C6C  _dolby_card_active3_change
       0C6D  _dolby_card_active2_change
       0C6E  _pdolby_card_active
       0C6F  _dashboard_communications
       0C70  _aes2_output_status_change
       0C71  _aes1_output_status_change
       0C72  _paes2_src_bypass
       0C73  _paes1_src_bypass
       0C74  _raw_dolby_card_active
       0C75  _dolby_card_active
       0C76  _pcm_delay
       0C77  _dialnorm_change
       0C78  _audio_group_detect
       0C79  _framerate
       0C7A  _dolbye_config
       0C7B  _aes_volume_lower
       0C7C  _aes_volume_upper
       0C7D  _volume_lower
       0C7E  _volume_upper
       0C7F  _ext_aes1_compressed
       0C80  _ext_aes1_format
       0C81  _ext_aes2_compressed
       0C82  _ext_aes2_format
       0C83  _pframe_rate_25
       0C84  _frame_rate_25
       0C85  _pframe_rate_30
       0C86  _frame_rate_30
       0C87  _pframe_rate_24
       0C88  _frame_rate_24
       0C89  _phd_audio_clock
       0C8A  _hd_audio_clock
       0C8B  _aes8_compressed
       0C8C  _aes7_compressed
       0C8D  _aes6_compressed
       0C8E  _aes5_compressed
       0C8F  _aes4_compressed
       0C90  _aes3_compressed
       0C91  _aes2_compressed
       0C92  _aes1_compressed
       0C93  _aes8_format
       0C94  _aes7_format
       0C95  _aes6_format
       0C96  _aes5_format
       0C97  _aes4_format
       0C98  _aes3_format
       0C99  _aes2_format
       0C9A  _aes1_format
       0C9B  _pline_number_LSB
       0C9C  _pline_number_MSB
       0C9D  _vanc_detected
       0C9E  _lock60_5994
       0C9F  _lock625
       0CA0  _lock525
       0CA1  _lock720
       0CA2  _lock1080
       0CA3  _frame_rate_60
       0CA4  _frame_rate_50
       0CA5  _hd
       0CA6  _sd
       0CA7  _dialnorm_settings
       0CA8  _MOb_buffer
       0D89  _CANPAGE_temp
       0D8A  _dashboard_counter_buffer
       0E52  _canbus_status_buffer
       0E61  _message_test_buffer
       0E93  __bss_end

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

