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
                             lit   0114   0334 =    820. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0114  _Menu0OID_Message
       0114  __lit_start
       0126  _Menu2OID_Message
       016C  _Menu4OID_Message
       0182  _Menu5OID_Message
       019A  _Menu1OID_Message
       01B6  _ParamOIDS_Message
       0216  _Response51_Message
       0223  _Response52_Message
       0232  _Response53_Message
       023E  _Response54_Message
       0248  _crcTable
       0448  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   0448   0611 =   1553. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0448  __idata_start
       0A59  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0A5A   E984 =  59780. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       052D  __start
       052D  __text_start
       054F  _exit
       0550  _wait
       0558  _port_init
       0572  _watchdog_init
       0577  _initialization
       058E  _DATA_INITIALIZATION
       0599  _HEX2STRING
       05FD  _INVERT_DATA
       0609  _INVERT_INT_DATA
       0614  _MIRROR
       0640  _REFRESH_LEDS
       0945  _AUDIO_SYNC_CHECK
       097B  _SD_CLOCK_PHASE_CHECK
       0A05  _PROCESS_AUDIO_INFORMATION
       0A5E  _ALTERA_SORT
       0D2B  _main
       0FB6  _READ_DIP_SWITCHES
       0FBA  _PROCESS_DIP_SWITCHES
       100F  _SD_RESET
       104C  _VOLUME_Table
       1071  _ALTERA_ALIGNMENT_CHECK
       10B4  _adc_init
       10BF  _AD_CONVERTER_RESULT
       10F2  _AD_CONVERTER_SETUP
       111F  _ADDRESS_TABLE
       1203  _ALTERA_RESET
       120D  _write_data
       121E  _read_data
       122E  _read_data1
       123E  _read_data2
       124E  _ALTERA_read_write
       1270  _ALTERA_read_write_data
       128B  _EEPROM_initialization
       128F  _SAVE_DATA
       12A0  _READ_BOARD_ISSUE
       12B3  _init_SHARC
       12B5  _SHARC_RESET
       12C0  _READ_GS1559_STATUS
       12CC  _PROCESS_SDI_LOCK_STATUS
       12E9  _PROCESS_HD_SD_CONTROL
       12F1  _init_CS8416
       131F  _CS8416_write_ALL
       1330  _CS8416_write1
       133F  _CS8416_write2
       134E  _CS8416_write_data
       135F  _CS8416_read1
       1373  _CS8416_read2
       1387  _CS8416_read_data
       1397  _CS8416_READ_LOCK_ALL
       13AE  _RESET_CS8416
       140E  _PARAMETER_UPDATE
       15E5  _DATA_SETUP
       16A5  _CAN_TX_TIMER
       1DE1  _DASHBOARD_RESPONSE_SETUP
       41BF  _MESSAGE_CREATOR_WEBSITE_RESPONSE
       4206  _MESSAGE_CREATOR_WEBSITE
       426B  _MESSAGE_CREATOR_SUPPLIER_RESPONSE
       42B2  _MESSAGE_CREATOR_SUPPLIER
       4317  _MESSAGE_CREATOR_PRODUCT_RESPONSE
       435E  _MESSAGE_CREATOR_PRODUCT
       43C3  _MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE
       4416  _MESSAGE_CREATOR_SOFTWARE_REVISION
       447B  _MESSAGE_CREATOR_NAME_RESPONSE
       44C2  _MESSAGE_CREATOR_NAME
       4527  _MESSAGE_CREATOR_PARAMETER_24
       47D2  _MESSAGE_CREATOR_PARAMETER_22
       4937  _MESSAGE_CREATOR_PARAMETER_23
       4AAD  _MESSAGE_CREATOR_PARAMETER_2D
       4B12  _MESSAGE_CREATOR_PARAMETER_2D_RESPONSE
       4C30  _MESSAGE_CREATOR_PARAMETER_2E
       4CEB  _MESSAGE_CREATOR_PARAMETER_2F
       4D50  _MESSAGE_CREATOR_PARAMETER_2F_RESPONSE
       4ED7  _MESSAGE_CREATOR_PARAMETER_210
       5046  _MESSAGE_CREATOR_PARAMETER_214
       5183  _MESSAGE_CREATOR_PARAMETER_215
       523E  _MESSAGE_CREATOR_PARAMETER_51
       52A4  _MESSAGE_CREATOR_PARAMETER_52
       530A  _MESSAGE_CREATOR_PARAMETER_52_RESPONSE
       5351  _MESSAGE_CREATOR_PARAMETER_615_715_RESPONSE
       5398  _MESSAGE_CREATOR_PARAMETER_53
       53FE  _MESSAGE_CREATOR_PARAMETER_54
       5464  _MESSAGE_CREATOR_PARAMETER_55
       54C9  _MESSAGE_CREATOR_PARAMETER_56
       552F  _MESSAGE_CREATOR_PARAMETER_57
       5599  _MESSAGE_CREATOR_PARAMETER_57_RESPONSE
       55F3  _MESSAGE_CREATOR_MENU_NAME1
       5638  _MESSAGE_CREATOR_MENU_NAME2
       567E  _MESSAGE_CREATOR_MENU_NAME3
       56C4  _MESSAGE_CREATOR_MENU_NAME4
       570A  _MESSAGE_CREATOR_MENU_SET1
       574F  _MESSAGE_CREATOR_MENU_SET2
       5795  _MESSAGE_CREATOR_PARAMETER_41
       5802  _MESSAGE_CREATOR_PARAMETER_42
       586F  _MESSAGE_CREATOR_PARAMETER_43
       58DC  _MESSAGE_CREATOR_PARAMETER_71
       599D  _MESSAGE_CREATOR_PARAMETER_72
       5A5E  _MESSAGE_CREATOR_PARAMETER_73
       5B8F  _MESSAGE_CREATOR_PARAMETER_74
       5CD8  _MESSAGE_CREATOR_PARAMETER_75
       5E19  _MESSAGE_CREATOR_PARAMETER_75_RESPONSE
       5E71  _MESSAGE_CREATOR_PARAMETER_76
       5EDA  _MESSAGE_CREATOR_PARAMETER_76_RESPONSE
       5F32  _MESSAGE_CREATOR_PARAMETER_77
       5F9B  _MESSAGE_CREATOR_PARAMETER_77_RESPONSE
       5FF2  _MESSAGE_CREATOR_PARAMETER_7F
       6105  _MESSAGE_CREATOR_PARAMETER_710
       6218  _MESSAGE_CREATOR_PARAMETER_78
       6281  _MESSAGE_CREATOR_PARAMETER_78_RESPONSE
       62D7  _MESSAGE_CREATOR_PARAMETER_7C
       633D  _MESSAGE_CREATOR_PARAMETER_7C_RESPONSE
       6384  _MESSAGE_CREATOR_PARAMETER_7A
       63EA  _MESSAGE_CREATOR_PARAMETER_7A_RESPONSE
       6431  _MESSAGE_CREATOR_PARAMETER_7B
       6497  _MESSAGE_CREATOR_PARAMETER_7B_RESPONSE
       64DE  _MESSAGE_CREATOR_PARAMETER_31
       65F3  _MESSAGE_CREATOR_PARAMETER_32
       6712  _SAVE_INFORMATION_EEPROM
       6724  _RESTORE_INFORMATION_EEPROM
       673C  _MESSAGE_CREATOR_PARAMETER_89
       67A5  _MESSAGE_CREATOR_PARAMETER_89_RESPONSE
       67F4  _MESSAGE_CREATOR_PARAMETER_8A
       685D  _MESSAGE_CREATOR_PARAMETER_8A_RESPONSE
       68AC  _timer0_init
       68BA  _timer0_ovf_isr
       6954  _timer1_init
       6975  _STARTUP_TIME
       6A23  _HEARTBEAT_TIME
       6A31  _DASHBOARD_TIME
       6A3F  _REFRESH_TIME
       6AEF  _timer1_ovf_isr
       6BDC  _can_rx_isr
       6E7A  _CANRX
       6F8C  _getMessageCrc
       6FB9  _getMessageCrc1
       6FE6  _CANreset
       722E  _CAN_setup
       7234  _CANinit
       7252  _MultiFrameMessageTransmission
       749F  _MultiFrameMessageTransmission1
       7688  _CANTX
       777B  _CANTX_BUFFER_CHECK
       77D5  _MOB_ERROR_CHECKER
       77FC  _STANDBY_MODE
       7802  _ENABLE_MODE
       7821  _CAN_FUNCTIONS
       783A  _init_CAT552
       783C  _CAT552_RESET
       7847  _RESET_DOLBY
       788A  _DOLBY_DECODER_STATUS
       7897  _DOLBY_CAT552_AUDIO_ERROR_CHECK
       78EF  _strlen
       78FB  push_arg4
       78FD  push_arg2
       7900  div32u
       7902  mod32u
       7906  div32s
       7908  mod32s
       7934  long_div_prolog
       7947  long_div_epilog
       7957  tst_R16_R19
       795C  tst_R24_R27
       7961  neg_R24_R27
       796A  pop_xgsetF0FC
       7975  push_xgsetF0FC
       7977  push_xgset30FC
       7979  push_xgset00FC
       797B  push_xgset003C
       7980  push_xgset300C
       7985  pop_xgset300C
       798A  push_xgsetF00C
       7991  pop_xgsetF00C
       7998  push_xgset303C
       799F  pop_xgset303C
       79A6  push_xgsetF03C
       79AF  pop_xgsetF03C
       79B8  neg32
       79C1  asgnblk
       79D9  _EEPROMread_extIO
       79E0  _EEPROMwrite_extIO
       79EF  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0611 =   1553. bytes (rel,con,ram)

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
       013A  _pdialnorm_settings
       013B  _ppcm_delay
       013C  _pdolby_selector
       013D  _save_settings
       013E  _line_number_MSB
       013F  _line_number_LSB
       0140  _max_programs
       0141  _parameter_change
       0142  _parameter_tx_complete
       0143  _parameter_refresh
       0144  _aes1_lock
       0145  _aes2_lock
       0146  _aes3_lock
       0147  _aes4_lock
       0148  _aes5_lock
       0149  _aes6_lock
       014A  _aes7_lock
       014B  _aes8_lock
       014C  _aes_lock1
       014D  _aes_lock2
       014E  _paes1_lock
       014F  _paes2_lock
       0150  _paes3_lock
       0151  _paes4_lock
       0152  _paes5_lock
       0153  _paes6_lock
       0154  _paes7_lock
       0155  _paes8_lock
       0156  _paes_lock1
       0157  _paes_lock2
       0158  _psdi_format
       0159  _frame_tx
       0676  _destination_address
       0677  _message_type
       0678  _message_type_response
       0679  _length
       067A  _flags
       067B  _frame_count
       067C  _mob_temp
       067D  _allow_tx
       067E  _completed_CAN_tx
       067F  _command_response
       0680  _start_parameter_dump
       0681  _time_elasped
       0685  _timer_constant
       0689  _message_index
       068A  _MOB_test_buffer
       06BC  _MOB_test_index
       06BD  _MOB_read_buffer
       06EF  _source_test_index
       06F0  _canbus_status
       06F1  _canbus_status_page_hold
       06F2  _reboot_device
       06F3  _pointer_index
       06F4  _interrupt_counter
       06F6  _dashboard_initializing
       06F7  _tx_interrupt_counter
       06F9  _can_data_rx
       06FB  _dashboard_index
       06FC  _MOB_error_counter
       06FE  _dashboard_count
       06FF  _MOB_buffer_free
       0700  _MOB_error
       0701  _Dolby_decoder_functioning
       0702  _pDolby_decoder_functioning
       0703  _Dolby_card_status
       0704  _pDolby_card_status
       0705  _dolby_counter
       0707  _cat_error_counter
       0708  _cat552_map_error_flag
       0709  _cat552_error_flag
       070A  _Dolby_card_stable
       070B  _dolby_audio_cat_error
       070C  _dolby_audio_cat_error_counter
       070E  _dolby_error_check_complete
       070F  _dolby_audio_cat_not_error_counter
       0711  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0711   0714 =   1812. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0711  _vertical_sync_counter
       0711  __bss_start
       0712  _vertical_sync_received
       0713  _Emb_Astatus
       0715  _SD_Astatus_clock_phase
       0716  _Dolby_Astatus
       0717  _Audio_sync_flag
       0718  _aes4_chact
       0719  _aes3_chact
       071A  _aes2_chact
       071B  _aes1_chact
       071C  _calibration_data
       071D  _input_selected
       071E  _audio_status
       071F  _sd_fifo_full
       0720  _group1_mux_detect
       0721  _sd_audio_stable
       0722  _dip_switches
       0723  _reset_counter
       0725  _ad_result_lower
       0726  _ad_result_upper
       0727  _altera_buffer_constant
       0729  _ALTERA_BUFFER_in
       08E1  _ALTERA_BUFFER_out
       0A99  _dvb_asi
       0A9A  _gs1559_locked
       0A9B  _lock59
       0A9C  _sdi_format
       0A9D  _psmpte
       0A9E  _sd_hd
       0A9F  _smpte
       0AA0  _rc_byp
       0AA1  _Adata
       0AA2  _Aformat
       0AA3  _Astatus
       0AA4  _Response57
       0AA8  _Response56
       0AAC  _Response55
       0AB0  _Response54
       0AB4  _Response53
       0AB8  _Response52
       0ABC  _Response51
       0AC0  _Current_Message_Parameter
       0AC4  _MenuSet2
       0AC8  _MenuSet1
       0ACC  _MenuSet
       0AD0  _Menu5OID
       0AD4  _Menu4OID
       0AD8  _Menu3OID
       0ADC  _Menu2OID
       0AE0  _Menu1OID
       0AE4  _Menu0OID
       0AE8  _ParamOIDS
       0AEC  _Current_Message
       0BF0  _pframerate
       0BF1  _pdolbye_config
       0BF2  _plock625
       0BF3  _plock525
       0BF4  _plock60_5994
       0BF5  _plock720
       0BF6  _plock1080
       0BF7  _pframe_rate_60
       0BF8  _pframe_rate_50
       0BF9  _phd
       0BFA  _psd
       0BFB  _pvanc_detected
       0BFC  _dolby_card_active4_change
       0BFD  _dolby_card_active3_change
       0BFE  _dolby_card_active2_change
       0BFF  _pdolby_card_active
       0C00  _dashboard_communications
       0C01  _aes2_output_status_change
       0C02  _aes1_output_status_change
       0C03  _paes2_src_bypass
       0C04  _paes1_src_bypass
       0C05  _raw_dolby_card_active
       0C06  _dolby_selector
       0C07  _dolby_card_active
       0C08  _pcm_delay
       0C09  _dialnorm_change
       0C0A  _audio_group_detect
       0C0B  _framerate
       0C0C  _dolbye_config
       0C0D  _aes_volume_lower
       0C0E  _aes_volume_upper
       0C0F  _volume_lower
       0C10  _volume_upper
       0C11  _ext_aes1_compressed
       0C12  _ext_aes1_format
       0C13  _ext_aes2_compressed
       0C14  _ext_aes2_format
       0C15  _pframe_rate_25
       0C16  _frame_rate_25
       0C17  _pframe_rate_30
       0C18  _frame_rate_30
       0C19  _pframe_rate_24
       0C1A  _frame_rate_24
       0C1B  _phd_audio_clock
       0C1C  _hd_audio_clock
       0C1D  _aes8_compressed
       0C1E  _aes7_compressed
       0C1F  _aes6_compressed
       0C20  _aes5_compressed
       0C21  _aes4_compressed
       0C22  _aes3_compressed
       0C23  _aes2_compressed
       0C24  _aes1_compressed
       0C25  _aes8_format
       0C26  _aes7_format
       0C27  _aes6_format
       0C28  _aes5_format
       0C29  _aes4_format
       0C2A  _aes3_format
       0C2B  _aes2_format
       0C2C  _aes1_format
       0C2D  _pline_number_LSB
       0C2E  _pline_number_MSB
       0C2F  _vanc_detected
       0C30  _lock60_5994
       0C31  _lock625
       0C32  _lock525
       0C33  _lock720
       0C34  _lock1080
       0C35  _frame_rate_60
       0C36  _frame_rate_50
       0C37  _hd
       0C38  _sd
       0C39  _dialnorm_settings
       0C3A  _MOb_buffer
       0D1B  _CANPAGE_temp
       0D1C  _dashboard_counter_buffer
       0DE4  _canbus_status_buffer
       0DF3  _message_test_buffer
       0E25  __bss_end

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

