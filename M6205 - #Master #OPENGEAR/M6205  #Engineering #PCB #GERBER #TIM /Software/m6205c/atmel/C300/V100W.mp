NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                        func_lit   0094   007C =    124. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0094  __func_lit_start
       0110  __func_lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             lit   0110   0316 =    790. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0110  _Menu0OID_Message
       0110  __lit_start
       0122  _Menu1OID_Message
       0136  _Menu2OID_Message
       017C  _Menu4OID_Message
       0188  _ParamOIDS_Message
       01D4  _Response51_Message
       01E1  _Response52_Message
       01F0  _Response53_Message
       01FC  _Response54_Message
       0206  _Response55_Message
       0210  _Response56_Message
       021C  _Response57_Message
       0226  _crcTable
       0426  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   0426   076A =   1898. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0426  __idata_start
       0B90  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0B90   10F8C =  69516. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       05C8  __start
       05C8  __text_start
       05EA  _exit
       05EB  _wait
       05F3  _port_init
       060D  _watchdog_init
       0612  _initialization
       0629  _DATA_INITIALIZATION
       0634  _HEX2STRING
       0698  _INVERT_DATA
       06A4  _MIRROR
       06D0  _REFRESH_LEDS
       07FB  _AUDIO_SYNC_CHECK
       0831  _SD_CLOCK_PHASE_CHECK
       08BB  _PROCESS_AUDIO_INFORMATION
       08D2  _ALTERA_SORT
       1373  _main
       1448  _READ_DIP_SWITCHES
       144C  _PROCESS_DIP_SWITCHES
       145C  _SD_RESET
       1494  _VOLUME_Table
       14B9  _ALTERA_ALIGNMENT_CHECK
       14FC  _adc_init
       1507  _AD_CONVERTER_RESULT
       153A  _AD_CONVERTER_SETUP
       1567  _ADDRESS_TABLE
       164B  _ALTERA_RESET
       1655  _write_data
       1666  _read_data
       1676  _read_data1
       1686  _read_data2
       1696  _ALTERA_read_write
       16BB  _ALTERA_read_write_data
       16D6  _EEPROM_initialization
       16DA  _SAVE_DATA
       16EB  _READ_BOARD_ISSUE
       16FE  _init_SHARC
       1700  _SHARC_RESET
       170B  _READ_GS1559_STATUS
       1717  _PROCESS_SDI_LOCK_STATUS
       1734  _PROCESS_HD_SD_CONTROL
       173C  _init_CS8416
       1754  _CS8416_write_ALL
       1765  _CS8416_write1
       1774  _CS8416_write2
       1783  _CS8416_write_data
       1794  _CS8416_read1
       17A8  _CS8416_read2
       17BC  _CS8416_read_data
       17CC  _CS8416_READ_LOCK_ALL
       17E3  _RESET_CS8416
       1843  _PARAMETER_UPDATE
       1BBB  _DATA_SETUP
       1CBF  _CAN_TX_TIMER
       25D5  _DASHBOARD_RESPONSE_SETUP
       4C2D  _MESSAGE_CREATOR_WEBSITE_RESPONSE
       4C74  _MESSAGE_CREATOR_WEBSITE
       4CDA  _MESSAGE_CREATOR_SUPPLIER_RESPONSE
       4D21  _MESSAGE_CREATOR_SUPPLIER
       4D87  _MESSAGE_CREATOR_PRODUCT_RESPONSE
       4DCE  _MESSAGE_CREATOR_PRODUCT
       4E33  _MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE
       4E86  _MESSAGE_CREATOR_SOFTWARE_REVISION
       4EEB  _MESSAGE_CREATOR_NAME_RESPONSE
       4F32  _MESSAGE_CREATOR_NAME
       4F98  _MESSAGE_CREATOR_PARAMETER_21
       514A  _MESSAGE_CREATOR_PARAMETER_22
       52AF  _MESSAGE_CREATOR_PARAMETER_23
       5416  _MESSAGE_CREATOR_PARAMETER_2D
       5575  _MESSAGE_CREATOR_PARAMETER_2E
       5630  _MESSAGE_CREATOR_PARAMETER_2F
       5695  _MESSAGE_CREATOR_PARAMETER_2F_RESPONSE
       5744  _MESSAGE_CREATOR_PARAMETER_210
       58B3  _MESSAGE_CREATOR_PARAMETER_214
       59F0  _MESSAGE_CREATOR_PARAMETER_215
       5AAB  _MESSAGE_CREATOR_PARAMETER_51
       5B11  _MESSAGE_CREATOR_PARAMETER_52
       5B77  _MESSAGE_CREATOR_PARAMETER_52_RESPONSE
       5BBE  _MESSAGE_CREATOR_PARAMETER_615_715_RESPONSE
       5C05  _MESSAGE_CREATOR_PARAMETER_53
       5C6B  _MESSAGE_CREATOR_PARAMETER_54
       5CD1  _MESSAGE_CREATOR_PARAMETER_55
       5D36  _MESSAGE_CREATOR_PARAMETER_56
       5D9C  _MESSAGE_CREATOR_PARAMETER_57
       5E01  _MESSAGE_CREATOR_PARAMETER_HEADER
       5F36  _MESSAGE_CREATOR_PARAMETER_HEADER_RESPONSE
       5FC9  _MESSAGE_CREATOR_PARAMETER_ACMOD
       6101  _MESSAGE_CREATOR_PARAMETER_ACMOD_RESPONSE
       61A4  _MESSAGE_CREATOR_PARAMETER_AC3LFEON
       62C4  _MESSAGE_CREATOR_PARAMETER_AC3LFEON_RESPONSE
       6367  _MESSAGE_CREATOR_PARAMETER_DATARATE
       64D3  _MESSAGE_CREATOR_PARAMETER_DATARATE_RESPONSE
       6576  _MESSAGE_CREATOR_PARAMETER_AC3CLEV
       669E  _MESSAGE_CREATOR_PARAMETER_AC3CLEV_RESPONSE
       6741  _MESSAGE_CREATOR_PARAMETER_AC3SLEV
       6869  _MESSAGE_CREATOR_PARAMETER_AC3SLEV_RESPONSE
       690C  _MESSAGE_CREATOR_PARAMETER_AC3DIALNORM
       6ADA  _MESSAGE_CREATOR_PARAMETER_AC3DIALNORM_RESPONSE
       6B7D  _MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM
       6C9D  _MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM_RESPONSE
       6D40  _MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX
       6E68  _MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX_RESPONSE
       6F0B  _MESSAGE_CREATOR_PARAMETER_615_715
       6F7D  _MESSAGE_CREATOR_PARAMETER_LTRT_CLEV
       70B5  _MESSAGE_CREATOR_PARAMETER_LTRT_CLEV_RESPONSE
       7158  _MESSAGE_CREATOR_PARAMETER_LTRT_SLEV
       7290  _MESSAGE_CREATOR_PARAMETER_LTRT_SLEV_RESPONSE
       7333  _MESSAGE_CREATOR_PARAMETER_LORO_CLEV
       746B  _MESSAGE_CREATOR_PARAMETER_LORO_CLEV_RESPONSE
       750E  _MESSAGE_CREATOR_PARAMETER_LORO_SLEV
       7646  _MESSAGE_CREATOR_PARAMETER_LORO_SLEV_RESPONSE
       76E9  _MESSAGE_CREATOR_MENU_NAME1
       772E  _MESSAGE_CREATOR_MENU_NAME2
       7774  _MESSAGE_CREATOR_MENU_NAME3
       77BA  _MESSAGE_CREATOR_MENU_NAME4
       7801  _MESSAGE_CREATOR_MENU_SET1
       7846  _MESSAGE_CREATOR_MENU_SET2
       788C  _MESSAGE_CREATOR_PARAMETER_41
       78F9  _MESSAGE_CREATOR_PARAMETER_42
       7966  _MESSAGE_CREATOR_PARAMETER_43
       79D3  _MESSAGE_CREATOR_PARAMETER_71
       7A94  _MESSAGE_CREATOR_PARAMETER_72
       7B55  _MESSAGE_CREATOR_PARAMETER_73
       7C6E  _MESSAGE_CREATOR_PARAMETER_74
       7D87  _timer0_init
       7D95  _timer0_ovf_isr
       7E1B  _timer1_init
       7E3C  _STARTUP_TIME
       7EEA  _HEARTBEAT_TIME
       7EF8  _DASHBOARD_TIME
       7F06  _REFRESH_TIME
       7FB6  _timer1_ovf_isr
       80A3  _can_rx_isr
       8341  _CANRX
       8453  _getMessageCrc
       8480  _getMessageCrc1
       84AD  _CANreset
       86F5  _CAN_setup
       86FB  _CANinit
       8719  _MultiFrameMessageTransmission
       8966  _MultiFrameMessageTransmission1
       8B4F  _CANTX
       8C42  _CANTX_BUFFER_CHECK
       8C9C  _MOB_ERROR_CHECKER
       8CC3  _STANDBY_MODE
       8CC9  _ENABLE_MODE
       8CE8  _CAN_FUNCTIONS
       8D01  _strlen
       8D0D  push_arg4
       8D0F  push_arg2
       8D12  pop_xgsetF0FC
       8D1D  push_xgsetF0FC
       8D1F  push_xgset30FC
       8D21  push_xgset00FC
       8D23  push_xgset003C
       8D28  push_xgset300C
       8D2D  pop_xgset300C
       8D32  push_xgsetF00C
       8D39  pop_xgsetF00C
       8D40  push_xgset303C
       8D47  pop_xgset303C
       8D4E  push_xgsetF03C
       8D57  pop_xgsetF03C
       8D60  asgnblk
       8D78  _EEPROMread_extIO
       8D7F  _EEPROMwrite_extIO
       8D8E  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   076A =   1898. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  __data_start
       0100  _mod_address
       0101  _slot_address
       0102  _pslot_address
       0103  _Dolby_card_installed
       0104  _speaker_mute
       0105  _volume_level
       0106  _raw_data_tx
       0107  _SD_ch1_sample_count
       0108  _SD_ch2_sample_count
       0109  _SD_ch3_sample_count
       010A  _SD_ch4_sample_count
       010B  _audio_sync_error_checker
       010D  _audio_sync_error_counter_constant
       010F  _error1
       0110  _sd_clock_phase_error_checker
       0112  _sd_clock_phase_error_counter_constant
       0114  _error2
       0115  _global_reset_error_checker
       0117  _reset_enable
       0118  _error_checker
       011A  _error_counter_constant
       011C  _error0
       011D  _sd_reset_only
       011E  _board_revision
       011F  _ad_result
       0121  _ad_flag
       0122  _ad_counter
       0124  _counter
       0125  _data_sync_verified
       0126  _CD
       0127  _lock_status
       0128  _lock_counter
       012A  _dashboard_enabled
       012B  _create_message
       012C  _no_more_programs
       012D  _datarate_count
       012E  _program_count
       012F  _line_number_MSB
       0130  _line_number_LSB
       0131  _max_programs
       0132  _parameter_change
       0133  _parameter_tx_complete
       0134  _parameter_refresh
       0135  _aes1_lock
       0136  _aes2_lock
       0137  _aes3_lock
       0138  _aes4_lock
       0139  _aes5_lock
       013A  _aes6_lock
       013B  _aes7_lock
       013C  _aes8_lock
       013D  _aes_lock1
       013E  _aes_lock2
       013F  _paes1_lock
       0140  _paes2_lock
       0141  _paes3_lock
       0142  _paes4_lock
       0143  _paes5_lock
       0144  _paes6_lock
       0145  _paes7_lock
       0146  _paes8_lock
       0147  _paes_lock1
       0148  _paes_lock2
       0149  _psdi_format
       014A  _frame_tx
       077B  _destination_address
       077C  _message_type
       077D  _message_type_response
       077E  _length
       077F  _flags
       0780  _frame_count
       0781  _mob_temp
       0782  _allow_tx
       0783  _completed_CAN_tx
       0784  _command_response
       0785  _start_parameter_dump
       0786  _time_elasped
       078A  _timer_constant
       078E  _message_index
       078F  _MOB_test_buffer
       07F3  _MOB_test_index
       07F4  _MOB_read_buffer
       0858  _source_test_index
       0859  _canbus_status
       085A  _canbus_status_page_hold
       085B  _reboot_device
       085C  _pointer_index
       085D  _interrupt_counter
       085F  _dashboard_initializing
       0860  _tx_interrupt_counter
       0862  _can_data_rx
       0864  _dashboard_index
       0865  _MOB_error_counter
       0867  _dashboard_count
       0868  _MOB_buffer_free
       0869  _MOB_error
       086A  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   086A   0800 =   2048. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       086A  _vertical_sync_counter
       086A  __bss_start
       086B  _vertical_sync_received
       086C  _Emb_Astatus
       086E  _SD_Astatus_clock_phase
       086F  _Dolby_Astatus
       0870  _Audio_sync_flag
       0871  _calibration_data
       0872  _input_selected
       0873  _audio_status
       0874  _dip_switches
       0875  _reset_counter
       0877  _ad_result_lower
       0878  _ad_result_upper
       0879  _altera_buffer_constant
       087B  _ALTERA_BUFFER_in
       0A33  _ALTERA_BUFFER_out
       0BEB  _dvb_asi
       0BEC  _gs1559_locked
       0BED  _lock59
       0BEE  _sdi_format
       0BEF  _psmpte
       0BF0  _sd_hd
       0BF1  _smpte
       0BF2  _rc_byp
       0BF3  _Adata
       0BF4  _Aformat
       0BF5  _Astatus
       0BF6  _Current_Message_Parameter
       0BFA  _Response55
       0BFE  _Response54
       0C02  _Response53
       0C06  _Response52
       0C0A  _Response51
       0C0E  _Response57
       0C12  _Response56
       0C16  _Menu6OID
       0C1A  _MenuName5
       0C1E  _MenuSet2
       0C22  _MenuSet1
       0C26  _MenuSet
       0C2A  _Menu4OID
       0C2E  _Menu3OID
       0C32  _Menu2OID
       0C36  _Menu1OID
       0C3A  _Menu0OID
       0C3E  _ParamOIDS
       0C42  _Current_Message
       0D46  _pframerate
       0D47  _pdolbye_config
       0D48  _plock60_5994
       0D49  _plock720
       0D4A  _plock1080
       0D4B  _pframe_rate_60
       0D4C  _pframe_rate_50
       0D4D  _phd
       0D4E  _psd
       0D4F  _pvanc_detected
       0D50  _ploro_slev
       0D58  _ploro_clev
       0D60  _pltrt_slev
       0D68  _pltrt_clev
       0D70  _pdmixmod
       0D78  _pxbsi1e
       0D80  _pdialnorm
       0D88  _plfeon
       0D90  _pdsurmod
       0D98  _pslev
       0DA0  _pclev
       0DA8  _pacmod
       0DB0  _downmix_settings
       0DB1  _dialnorm_settings
       0DB2  _audio_group_detect
       0DB3  _loro_slev
       0DBB  _loro_clev
       0DC3  _ltrt_slev
       0DCB  _ltrt_clev
       0DD3  _dmixmod
       0DDB  _xbsi1e
       0DE3  _dialnorm
       0DEB  _lfeon
       0DF3  _dsurmod
       0DFB  _slev
       0E03  _clev
       0E0B  _bsmod
       0E13  _acmod
       0E1B  _program_id
       0E23  _segment_id
       0E2B  _pdatarate
       0E33  _datarate
       0E3B  _framerate
       0E3C  _dolbye_config
       0E3D  _aes_volume_lower
       0E3E  _aes_volume_upper
       0E3F  _volume_lower
       0E40  _volume_upper
       0E41  _pline_number_LSB
       0E42  _pline_number_MSB
       0E43  _vanc_detected
       0E44  _lock60_5994
       0E45  _lock625
       0E46  _lock525
       0E47  _lock720
       0E48  _lock1080
       0E49  _frame_rate_60
       0E4A  _frame_rate_50
       0E4B  _hd
       0E4C  _sd
       0E4D  _MOb_buffer
       0F2E  _CANPAGE_temp
       0F2F  _dashboard_counter_buffer
       0FF7  _canbus_status_buffer
       1006  _message_test_buffer
       106A  __bss_end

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
<library>	[ strlen.s, asave.s, gpop5.s, gpush.s, gpushx.s, gpushz.s, gpusha.s, gpushb.s, struct.s, eepromrm169.s ]
[ eepromwm169.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x3c

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

