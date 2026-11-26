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
                             lit   0114   032E =    814. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0114  _Menu0OID_Message
       0114  __lit_start
       0126  _Menu2OID_Message
       016C  _Menu4OID_Message
       017A  _Menu5OID_Message
       0184  _Menu1OID_Message
       0196  _ParamOIDS_Message
       01F0  _Response51_Message
       01FD  _Response52_Message
       020C  _Response53_Message
       0218  _Response54_Message
       0222  _Response55_Message
       022C  _Response56_Message
       0238  _Response57_Message
       0242  _crcTable
       0442  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   0442   0796 =   1942. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0442  __idata_start
       0BD8  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0BD8   15AAA =  88746. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       05EC  __start
       05EC  __text_start
       060E  _exit
       060F  _wait
       0617  _port_init
       0631  _watchdog_init
       0636  _initialization
       064D  _DATA_INITIALIZATION
       0658  _HEX2STRING
       06BC  _INVERT_DATA
       06C8  _INVERT_INT_DATA
       06D3  _MIRROR
       06FF  _REFRESH_LEDS
       0A04  _AUDIO_SYNC_CHECK
       0A3A  _SD_CLOCK_PHASE_CHECK
       0AC4  _PROCESS_AUDIO_INFORMATION
       0ADB  _ALTERA_SORT
       16B1  _main
       18E3  _READ_GPI
       1942  _DEBOUNCE_GPI1
       1961  _DEBOUNCE_GPI2
       1980  _READ_DIP_SWITCHES
       1984  _PROCESS_DIP_SWITCHES
       19C8  _SD_RESET
       1A02  _VOLUME_Table
       1A27  _ALTERA_ALIGNMENT_CHECK
       1A6A  _adc_init
       1A75  _AD_CONVERTER_RESULT
       1AA8  _AD_CONVERTER_SETUP
       1AD5  _ADDRESS_TABLE
       1BB9  _ALTERA_RESET
       1BC3  _write_data
       1BD4  _read_data
       1BE4  _read_data1
       1BF4  _read_data2
       1C04  _ALTERA_read_write
       1C29  _ALTERA_read_write_data
       1C44  _EEPROM_initialization
       1C48  _SAVE_DATA
       1C59  _READ_BOARD_ISSUE
       1C6C  _init_SHARC
       1C6E  _SHARC_RESET
       1C79  _READ_GS1559_STATUS
       1C85  _PROCESS_SDI_LOCK_STATUS
       1CA2  _PROCESS_HD_SD_CONTROL
       1CAA  _init_CS8416
       1CC2  _CS8416_write_ALL
       1CD3  _CS8416_write1
       1CE2  _CS8416_write2
       1CF1  _CS8416_write_data
       1D02  _CS8416_read1
       1D16  _CS8416_read2
       1D2A  _CS8416_read_data
       1D3A  _CS8416_READ_LOCK_ALL
       1D51  _RESET_CS8416
       1DB1  _PARAMETER_UPDATE
       21B9  _DATA_SETUP
       22D3  _CAN_TX_TIMER
       2CDC  _DASHBOARD_RESPONSE_SETUP
       5E9B  _MESSAGE_CREATOR_WEBSITE_RESPONSE
       5EE2  _MESSAGE_CREATOR_WEBSITE
       5F47  _MESSAGE_CREATOR_SUPPLIER_RESPONSE
       5F8E  _MESSAGE_CREATOR_SUPPLIER
       5FF3  _MESSAGE_CREATOR_PRODUCT_RESPONSE
       603A  _MESSAGE_CREATOR_PRODUCT
       609F  _MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE
       60F2  _MESSAGE_CREATOR_SOFTWARE_REVISION
       6157  _MESSAGE_CREATOR_NAME_RESPONSE
       619E  _MESSAGE_CREATOR_NAME
       6203  _MESSAGE_CREATOR_PARAMETER_24
       63B5  _MESSAGE_CREATOR_PARAMETER_22
       651A  _MESSAGE_CREATOR_PARAMETER_23
       6681  _MESSAGE_CREATOR_PARAMETER_2D
       66E6  _MESSAGE_CREATOR_PARAMETER_2D_RESPONSE
       6804  _MESSAGE_CREATOR_PARAMETER_2E
       68BF  _MESSAGE_CREATOR_PARAMETER_2F
       6924  _MESSAGE_CREATOR_PARAMETER_2F_RESPONSE
       6AAB  _MESSAGE_CREATOR_PARAMETER_210
       6C1A  _MESSAGE_CREATOR_PARAMETER_214
       6D57  _MESSAGE_CREATOR_PARAMETER_215
       6E12  _MESSAGE_CREATOR_PARAMETER_51
       6E78  _MESSAGE_CREATOR_PARAMETER_52
       6EDE  _MESSAGE_CREATOR_PARAMETER_52_RESPONSE
       6F25  _MESSAGE_CREATOR_PARAMETER_615_715_RESPONSE
       6F6C  _MESSAGE_CREATOR_PARAMETER_53
       6FD2  _MESSAGE_CREATOR_PARAMETER_53_RESPONSE
       7019  _MESSAGE_CREATOR_PARAMETER_54
       707F  _MESSAGE_CREATOR_PARAMETER_55
       70E4  _MESSAGE_CREATOR_PARAMETER_56
       714A  _MESSAGE_CREATOR_PARAMETER_57
       71AF  _MESSAGE_CREATOR_PARAMETER_HEADER
       72E4  _MESSAGE_CREATOR_PARAMETER_HEADER_RESPONSE
       7377  _MESSAGE_CREATOR_PARAMETER_ACMOD
       74AF  _MESSAGE_CREATOR_PARAMETER_ACMOD_RESPONSE
       7552  _MESSAGE_CREATOR_PARAMETER_AC3LFEON
       7672  _MESSAGE_CREATOR_PARAMETER_AC3LFEON_RESPONSE
       7715  _MESSAGE_CREATOR_PARAMETER_DATARATE
       7881  _MESSAGE_CREATOR_PARAMETER_DATARATE_RESPONSE
       7924  _MESSAGE_CREATOR_PARAMETER_AC3CLEV
       7A4C  _MESSAGE_CREATOR_PARAMETER_AC3CLEV_RESPONSE
       7AEF  _MESSAGE_CREATOR_PARAMETER_AC3SLEV
       7C17  _MESSAGE_CREATOR_PARAMETER_AC3SLEV_RESPONSE
       7CBA  _MESSAGE_CREATOR_PARAMETER_AC3DIALNORM
       7E88  _MESSAGE_CREATOR_PARAMETER_AC3DIALNORM_RESPONSE
       7F2B  _MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM
       804B  _MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM_RESPONSE
       80EE  _MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX
       8216  _MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX_RESPONSE
       82B9  _MESSAGE_CREATOR_PARAMETER_615_715
       832B  _MESSAGE_CREATOR_PARAMETER_LTRT_CLEV
       8463  _MESSAGE_CREATOR_PARAMETER_LTRT_CLEV_RESPONSE
       8506  _MESSAGE_CREATOR_PARAMETER_LTRT_SLEV
       863E  _MESSAGE_CREATOR_PARAMETER_LTRT_SLEV_RESPONSE
       86E1  _MESSAGE_CREATOR_PARAMETER_LORO_CLEV
       8819  _MESSAGE_CREATOR_PARAMETER_LORO_CLEV_RESPONSE
       88BC  _MESSAGE_CREATOR_PARAMETER_LORO_SLEV
       89F4  _MESSAGE_CREATOR_PARAMETER_LORO_SLEV_RESPONSE
       8A97  _MESSAGE_CREATOR_MENU_NAME1
       8ADD  _MESSAGE_CREATOR_MENU_NAME2
       8B23  _MESSAGE_CREATOR_MENU_NAME3
       8B6A  _MESSAGE_CREATOR_MENU_NAME4
       8BB1  _MESSAGE_CREATOR_MENU_NAME5
       8BF8  _MESSAGE_CREATOR_MENU_SET1
       8C3D  _MESSAGE_CREATOR_MENU_SET2
       8C83  _MESSAGE_CREATOR_PARAMETER_41
       8CF0  _MESSAGE_CREATOR_PARAMETER_42
       8D5D  _MESSAGE_CREATOR_PARAMETER_43
       8DCA  _MESSAGE_CREATOR_PARAMETER_72
       8EE7  _MESSAGE_CREATOR_PARAMETER_71
       8FA9  _MESSAGE_CREATOR_PARAMETER_72_RESPONSE
       9028  _MESSAGE_CREATOR_PARAMETER_73
       9152  _MESSAGE_CREATOR_PARAMETER_73_RESPONSE
       91D6  _MESSAGE_CREATOR_PARAMETER_71_RESPONSE
       9281  _MESSAGE_CREATOR_PARAMETER_74
       93B2  _MESSAGE_CREATOR_PARAMETER_75
       941B  _MESSAGE_CREATOR_PARAMETER_75_RESPONSE
       9473  _MESSAGE_CREATOR_PARAMETER_76
       94DC  _MESSAGE_CREATOR_PARAMETER_76_RESPONSE
       9534  _MESSAGE_CREATOR_PARAMETER_77
       959D  _MESSAGE_CREATOR_PARAMETER_77_RESPONSE
       95F4  _MESSAGE_CREATOR_PARAMETER_7F
       9707  _MESSAGE_CREATOR_PARAMETER_78
       9770  _MESSAGE_CREATOR_PARAMETER_78_RESPONSE
       97C6  _MESSAGE_CREATOR_PARAMETER_7C
       982C  _MESSAGE_CREATOR_PARAMETER_7C_RESPONSE
       9873  _MESSAGE_CREATOR_PARAMETER_7A
       98D9  _MESSAGE_CREATOR_PARAMETER_7A_RESPONSE
       9920  _MESSAGE_CREATOR_PARAMETER_7B
       9986  _MESSAGE_CREATOR_PARAMETER_7B_RESPONSE
       99CD  _MESSAGE_CREATOR_PARAMETER_7D
       9B32  _MESSAGE_CREATOR_PARAMETER_8F
       9C5B  _MESSAGE_CREATOR_PARAMETER_31
       9D70  _SAVE_INFORMATION_EEPROM
       9D76  _RESTORE_INFORMATION_EEPROM
       9D7F  _timer0_init
       9D8D  _timer0_ovf_isr
       9E26  _timer1_init
       9E47  _STARTUP_TIME
       9EF5  _HEARTBEAT_TIME
       9F03  _DASHBOARD_TIME
       9F11  _REFRESH_TIME
       9FC1  _timer1_ovf_isr
       A0AE  _can_rx_isr
       A36A  _CANRX
       A45F  _CANRX_buffer
       A54B  _getMessageCrc
       A578  _getMessageCrc1
       A5A5  _CANreset
       A93B  _CAN_setup
       A941  _CANinit
       A95F  _MultiFrameMessageTransmission
       ABAC  _MultiFrameMessageTransmission1
       AD95  _MultiFrameMessageReception
       AFC9  _CANTX
       B0BC  _CANTX_BUFFER_CHECK
       B116  _MOB_ERROR_CHECKER
       B13D  _STANDBY_MODE
       B143  _ENABLE_MODE
       B162  _CAN_FUNCTIONS
       B17C  _init_CAT552
       B17E  _CAT552_RESET
       B189  _RESET_DOLBY
       B1CC  _DOLBY_DECODER_STATUS
       B1D9  _DOLBY_CAT552_AUDIO_ERROR_CHECK
       B231  _strlen
       B23D  push_arg4
       B23F  push_arg2
       B242  div32u
       B244  mod32u
       B248  div32s
       B24A  mod32s
       B276  long_div_prolog
       B289  long_div_epilog
       B299  tst_R16_R19
       B29E  tst_R24_R27
       B2A3  neg_R24_R27
       B2AC  empy16s
       B2BC  pop_xgsetF0FC
       B2C7  push_xgsetF0FC
       B2C9  push_xgset30FC
       B2CB  push_xgset00FC
       B2CD  push_xgset003C
       B2D2  push_xgset300C
       B2D7  pop_xgset300C
       B2DC  push_xgsetF00C
       B2E3  pop_xgsetF00C
       B2EA  push_xgset303C
       B2F1  pop_xgset303C
       B2F8  push_xgsetF03C
       B301  pop_xgsetF03C
       B30A  neg32
       B313  asgnblk
       B32B  _EEPROMread_extIO
       B332  _EEPROMwrite_extIO
       B341  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0796 =   1942. bytes (rel,con,ram)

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
       0118  _reset_enable
       0119  _error_checker
       011B  _error_counter_constant
       011D  _error0
       011E  _sd_reset_only
       011F  _dip_switch_enabled
       0120  _sd_audio_stable_counter
       0121  _audio_groups_enabled
       0122  _gpi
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
       0130  _dashboard_enabled
       0131  _create_message
       0132  _no_more_programs
       0133  _datarate_count
       0134  _program_count
       0135  _sdi_change
       0136  _volume_status_change
       0137  _volume_status_change1
       0138  _volume_status_change2
       0139  _pdialnorm_settings
       013A  _ppcm_delay
       013B  _unity_gain
       013E  _unity_gain_all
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
       085E  _message_index
       085F  _destination_address
       0860  _message_type
       0861  _message_type_response
       0862  _length
       0863  _flags
       0864  _frame_count
       0865  _mob_temp
       0866  _allow_tx
       0867  _completed_CAN_tx
       0868  _command_response
       0869  _start_parameter_dump
       086A  _time_elasped
       086E  _timer_constant
       0872  _canbus_status
       0873  _canbus_status_page_hold
       0874  _reboot_device
       0875  _pointer_index
       0876  _interrupt_counter
       0878  _dashboard_initializing
       0879  _tx_interrupt_counter
       087B  _can_data_rx
       087D  _dashboard_index
       087E  _MOB_error_counter
       0880  _dashboard_count
       0881  _rx_pointer_index
       0883  _MOB_buffer_free
       0884  _MOB_error
       0885  _index_mob
       0886  _mob_counter
       0887  _Dolby_decoder_functioning
       0888  _Dolby_card_status
       0889  _dolby_counter
       088B  _pDolby_decoder_functioning
       088C  _cat_error_counter
       088D  _cat552_map_error_flag
       088E  _cat552_error_flag
       088F  _Dolby_card_stable
       0890  _dolby_audio_cat_error
       0891  _dolby_audio_cat_error_counter
       0893  _dolby_error_check_complete
       0894  _dolby_audio_cat_not_error_counter
       0896  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0896   083A =   2106. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0896  _vertical_sync_counter
       0896  __bss_start
       0897  _vertical_sync_received
       0898  _Emb_Astatus
       089A  _SD_Astatus_clock_phase
       089B  _Dolby_Astatus
       089C  _Audio_sync_flag
       089D  _aes4_chact
       089E  _aes3_chact
       089F  _aes2_chact
       08A0  _aes1_chact
       08A1  _calibration_data
       08A2  _input_selected
       08A3  _audio_status
       08A4  _sd_fifo_full
       08A5  _group1_mux_detect
       08A6  _gpi2_counter
       08A8  _gpi1_counter
       08AA  _gpi2_release
       08AB  _gpi2_pressed
       08AC  _gpi1_release
       08AD  _gpi1_pressed
       08AE  _pgpi2_status
       08AF  _pgpi1_status
       08B0  _gpi2_status
       08B1  _gpi1_status
       08B2  _pgpo2_active
       08B3  _pgpo1_active
       08B4  _gpo2_active
       08B5  _gpo1_active
       08B6  _sd_audio_stable
       08B7  _dip_switches
       08B8  _reset_counter
       08BA  _pgpi
       08BB  _ad_result_lower
       08BC  _ad_result_upper
       08BD  _altera_buffer_constant
       08BF  _ALTERA_BUFFER_in
       0A77  _ALTERA_BUFFER_out
       0C2F  _dvb_asi
       0C30  _gs1559_locked
       0C31  _lock59
       0C32  _sdi_format
       0C33  _psmpte
       0C34  _sd_hd
       0C35  _smpte
       0C36  _rc_byp
       0C37  _Adata
       0C38  _Aformat
       0C39  _Astatus
       0C3A  _Response73_Message
       0C44  _Response71_Message
       0C4E  _Receive73_Message
       0C58  _Receive71_Message
       0C62  _Response73
       0C68  _Response71
       0C6E  _Receive73
       0C74  _Receive71
       0C7A  _Response57
       0C80  _Response56
       0C86  _Response55
       0C8C  _Response54
       0C92  _Response53
       0C98  _Response52
       0C9E  _Response51
       0CA4  _Current_Message_Parameter
       0CAA  _MenuSet2
       0CB0  _MenuSet1
       0CB6  _MenuSet
       0CBC  _Menu6OID
       0CC2  _Menu5OID
       0CC8  _Menu4OID
       0CCE  _Menu3OID
       0CD4  _Menu2OID
       0CDA  _Menu1OID
       0CE0  _Menu0OID
       0CE6  _ParamOIDS
       0CEC  _Current_Message
       0DF0  _pframerate
       0DF1  _pdolbye_config
       0DF2  _plock625
       0DF3  _plock525
       0DF4  _plock60_5994
       0DF5  _plock720
       0DF6  _plock1080
       0DF7  _pframe_rate_60
       0DF8  _pframe_rate_50
       0DF9  _phd
       0DFA  _psd
       0DFB  _pvanc_detected
       0DFC  _ploro_slev
       0E04  _ploro_clev
       0E0C  _pltrt_slev
       0E14  _pltrt_clev
       0E1C  _pdmixmod
       0E24  _pxbsi1e
       0E2C  _pdialnorm
       0E34  _plfeon
       0E3C  _pdsurmod
       0E44  _pslev
       0E4C  _pclev
       0E54  _pacmod
       0E5C  _dolby_card_active4_change
       0E5D  _dolby_card_active3_change
       0E5E  _dolby_card_active2_change
       0E5F  _pdolby_card_active
       0E60  _punity_gain
       0E63  _pvolume_lower
       0E66  _pvolume_upper
       0E69  _OID_check0
       0E6A  _OID_check1
       0E6B  _raw_dolby_card_active
       0E6C  _dolby_card_active
       0E6D  _pcm_delay
       0E6E  _dialnorm_change
       0E6F  _audio_group_detect
       0E70  _loro_slev
       0E78  _loro_clev
       0E80  _ltrt_slev
       0E88  _ltrt_clev
       0E90  _dmixmod
       0E98  _xbsi1e
       0EA0  _dialnorm
       0EA8  _lfeon
       0EB0  _dsurmod
       0EB8  _slev
       0EC0  _clev
       0EC8  _bsmod
       0ED0  _acmod
       0ED8  _program_id
       0EE0  _segment_id
       0EE8  _pdatarate
       0EF0  _datarate
       0EF8  _framerate
       0EF9  _dolbye_config
       0EFA  _aes_volume_lower
       0EFB  _aes_volume_upper
       0EFC  _volume_lower
       0EFF  _volume_upper
       0F02  _phd_audio_clock
       0F03  _hd_audio_clock
       0F04  _aes8_compressed
       0F05  _aes7_compressed
       0F06  _aes6_compressed
       0F07  _aes5_compressed
       0F08  _aes4_compressed
       0F09  _aes3_compressed
       0F0A  _aes2_compressed
       0F0B  _aes1_compressed
       0F0C  _aes8_format
       0F0D  _aes7_format
       0F0E  _aes6_format
       0F0F  _aes5_format
       0F10  _aes4_format
       0F11  _aes3_format
       0F12  _aes2_format
       0F13  _aes1_format
       0F14  _pline_number_LSB
       0F15  _pline_number_MSB
       0F16  _vanc_detected
       0F17  _lock60_5994
       0F18  _lock625
       0F19  _lock525
       0F1A  _lock720
       0F1B  _lock1080
       0F1C  _frame_rate_60
       0F1D  _frame_rate_50
       0F1E  _hd
       0F1F  _sd
       0F20  _dialnorm_settings
       0F21  _MOb_buffer
       1002  _buffer_MOb
       1098  _CANPAGE_temp
       1099  _dashboard_counter_buffer
       10AD  _canbus_status_buffer
       10BC  _message_test_buffer
       10D0  __bss_end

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
<library>	[ strlen.s, asave.s, div32.s, emul16s.s, gpop5.s, gpush.s, gpushx.s, gpushz.s, gpusha.s, gpushb.s, lneg.s ]
[ struct.s, eepromrm169.s, eepromwm169.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x3c

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

