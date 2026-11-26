NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                        func_lit   0094   0030 =     48. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0094  __func_lit_start
       00C4  __func_lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             lit   00C4   030E =    782. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       00C4  __lit_start
       00C4  _crcTable
       02C4  _Menu0OID_Message
       02D6  _Menu1OID_Message
       02EA  _Menu2OID_Message
       0330  _Menu4OID_Message
       0338  _ParamOIDS_Message
       0380  _Response51_Message
       038D  _Response52_Message
       039C  _Response53_Message
       03A8  _Response54_Message
       03B2  _Response55_Message
       03BC  _Response56_Message
       03C8  _Response57_Message
       03D2  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   03D2   0741 =   1857. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       03D2  __idata_start
       0B13  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0B14   10E24 =  69156. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       058A  __start
       058A  __text_start
       05AC  _exit
       05AD  _wait
       05B5  _port_init
       05CF  _watchdog_init
       05D4  _initialization
       05EB  _DATA_INITIALIZATION
       05F6  _HEX2STRING
       065A  _INVERT_DATA
       0666  _MIRROR
       0692  _REFRESH_LEDS
       06B4  _ALTERA_ALIGNMENT_CHECK
       06F7  _AUDIO_SYNC_CHECK
       0729  _SD_CLOCK_PHASE_CHECK
       07A3  _PROCESS_AUDIO_INFORMATION
       07BA  _ALTERA_SORT
       1270  _main
       1349  _READ_DIP_SWITCHES
       134D  _PROCESS_DIP_SWITCHES
       135D  _SD_RESET
       1385  _VOLUME_Table
       13AA  _adc_init
       13B5  _AD_CONVERTER_RESULT
       13E8  _AD_CONVERTER_SETUP
       1415  _ADDRESS_TABLE
       14F9  _ALTERA_RESET
       1503  _write_data
       1514  _read_data
       1524  _read_data1
       1534  _read_data2
       1544  _ALTERA_read_write
       1567  _ALTERA_read_write_data
       1582  _EEPROM_initialization
       1586  _SAVE_DATA
       1597  _READ_BOARD_ISSUE
       15AA  _init_SHARC
       15AC  _SHARC_RESET
       15B7  _READ_GS1559_STATUS
       15B8  _PROCESS_SDI_LOCK_STATUS
       15D5  _PROCESS_HD_SD_CONTROL
       15DD  _timer0_init
       15EB  _timer0_ovf_isr
       1657  _timer1_init
       167A  _timer1_ovf_isr
       1750  _can_rx_isr
       19EE  _CANRX
       1AE7  _getMessageCrc
       1B14  _getMessageCrc1
       1B41  _CANreset
       1D89  _CAN_setup
       1D8D  _CANinit
       1DAB  _MultiFrameMessageTransmission
       1FFA  _MultiFrameMessageTransmission1
       21E5  _CANTX
       22EB  _CANTX_BUFFER_CHECK
       2345  _MOB_ERROR_CHECKER
       236C  _STANDBY_MODE
       2372  _ENABLE_MODE
       2391  _CAN_FUNCTIONS
       23AC  _init_CS8416
       23C4  _CS8416_write_ALL
       23D5  _CS8416_write1
       23E4  _CS8416_write2
       23F3  _CS8416_write_data
       2404  _CS8416_read1
       2418  _CS8416_read2
       242C  _CS8416_read_data
       243C  _CS8416_READ_LOCK_ALL
       2453  _RESET_CS8416
       24B3  _PARAMETER_UPDATE
       27E4  _DATA_SETUP
       28E8  _CAN_TX_TIMER
       316A  _DASHBOARD_RESPONSE_SETUP
       5D53  _MESSAGE_CREATOR_WEBSITE_RESPONSE
       5D9A  _MESSAGE_CREATOR_WEBSITE
       5E00  _MESSAGE_CREATOR_SUPPLIER_RESPONSE
       5E47  _MESSAGE_CREATOR_SUPPLIER
       5EAD  _MESSAGE_CREATOR_PRODUCT_RESPONSE
       5EF4  _MESSAGE_CREATOR_PRODUCT
       5F5A  _MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE
       5FAE  _MESSAGE_CREATOR_SOFTWARE_REVISION
       6014  _MESSAGE_CREATOR_NAME_RESPONSE
       605C  _MESSAGE_CREATOR_NAME
       60C2  _MESSAGE_CREATOR_PARAMETER_21
       6274  _MESSAGE_CREATOR_PARAMETER_22
       63D9  _MESSAGE_CREATOR_PARAMETER_23
       6540  _MESSAGE_CREATOR_PARAMETER_2D
       669F  _MESSAGE_CREATOR_PARAMETER_2E
       675A  _MESSAGE_CREATOR_PARAMETER_2F
       67BF  _MESSAGE_CREATOR_PARAMETER_2F_RESPONSE
       6806  _MESSAGE_CREATOR_PARAMETER_210
       6971  _MESSAGE_CREATOR_PARAMETER_214
       6AAA  _MESSAGE_CREATOR_PARAMETER_215
       6B65  _MESSAGE_CREATOR_PARAMETER_51
       6BCB  _MESSAGE_CREATOR_PARAMETER_52
       6C31  _MESSAGE_CREATOR_PARAMETER_52_RESPONSE
       6C78  _MESSAGE_CREATOR_PARAMETER_615_715_RESPONSE
       6CBF  _MESSAGE_CREATOR_PARAMETER_53
       6D25  _MESSAGE_CREATOR_PARAMETER_54
       6D8B  _MESSAGE_CREATOR_PARAMETER_55
       6DF0  _MESSAGE_CREATOR_PARAMETER_56
       6E56  _MESSAGE_CREATOR_PARAMETER_57
       6EBB  _MESSAGE_CREATOR_PARAMETER_HEADER
       6FF0  _MESSAGE_CREATOR_PARAMETER_HEADER_RESPONSE
       7083  _MESSAGE_CREATOR_PARAMETER_ACMOD
       71BB  _MESSAGE_CREATOR_PARAMETER_ACMOD_RESPONSE
       725E  _MESSAGE_CREATOR_PARAMETER_AC3LFEON
       737E  _MESSAGE_CREATOR_PARAMETER_AC3LFEON_RESPONSE
       7421  _MESSAGE_CREATOR_PARAMETER_DATARATE
       758D  _MESSAGE_CREATOR_PARAMETER_DATARATE_RESPONSE
       7630  _MESSAGE_CREATOR_PARAMETER_AC3CLEV
       7758  _MESSAGE_CREATOR_PARAMETER_AC3CLEV_RESPONSE
       77FB  _MESSAGE_CREATOR_PARAMETER_AC3SLEV
       7923  _MESSAGE_CREATOR_PARAMETER_AC3SLEV_RESPONSE
       79C6  _MESSAGE_CREATOR_PARAMETER_AC3DIALNORM
       7B94  _MESSAGE_CREATOR_PARAMETER_AC3DIALNORM_RESPONSE
       7C37  _MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM
       7D57  _MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM_RESPONSE
       7DFA  _MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX
       7F22  _MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX_RESPONSE
       7FC5  _MESSAGE_CREATOR_PARAMETER_615_715
       8037  _MESSAGE_CREATOR_PARAMETER_LTRT_CLEV
       816F  _MESSAGE_CREATOR_PARAMETER_LTRT_CLEV_RESPONSE
       8212  _MESSAGE_CREATOR_PARAMETER_LTRT_SLEV
       834A  _MESSAGE_CREATOR_PARAMETER_LTRT_SLEV_RESPONSE
       83ED  _MESSAGE_CREATOR_PARAMETER_LORO_CLEV
       8525  _MESSAGE_CREATOR_PARAMETER_LORO_CLEV_RESPONSE
       85C8  _MESSAGE_CREATOR_PARAMETER_LORO_SLEV
       8700  _MESSAGE_CREATOR_PARAMETER_LORO_SLEV_RESPONSE
       87A3  _MESSAGE_CREATOR_MENU_NAME1
       87E8  _MESSAGE_CREATOR_MENU_NAME2
       882E  _MESSAGE_CREATOR_MENU_NAME3
       8874  _MESSAGE_CREATOR_MENU_NAME4
       88BB  _MESSAGE_CREATOR_MENU_SET1
       8900  _MESSAGE_CREATOR_MENU_SET2
       8946  _MESSAGE_CREATOR_PARAMETER_41
       89B3  _MESSAGE_CREATOR_PARAMETER_42
       8A20  _MESSAGE_CREATOR_PARAMETER_43
       8A8D  _MESSAGE_CREATOR_PARAMETER_71
       8B4E  _MESSAGE_CREATOR_PARAMETER_72
       8C0F  _strlen
       8C1B  push_arg4
       8C1D  push_arg2
       8C20  pop_xgsetF0FC
       8C2B  push_xgsetF0FC
       8C2D  push_xgset30FC
       8C2F  push_xgset00FC
       8C31  push_xgset003C
       8C36  push_xgset300C
       8C3B  pop_xgset300C
       8C40  push_xgsetF00C
       8C47  pop_xgsetF00C
       8C4E  push_xgset303C
       8C55  pop_xgset303C
       8C5C  push_xgsetF03C
       8C65  pop_xgsetF03C
       8C6E  asgnblk
       8C86  _EEPROMread_extIO
       8C8D  _EEPROMwrite_extIO
       8C9C  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0741 =   1857. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  _mod_address
       0100  __data_start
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
       010B  _error_checker
       010D  _error_counter_constant
       010F  _error0
       0110  _audio_sync_error_checker
       0112  _audio_sync_error_counter_constant
       0114  _error1
       0115  _sd_clock_phase_error_checker
       0117  _sd_clock_phase_error_counter_constant
       0119  _error2
       011A  _reset_enable
       011B  _board_revision
       011C  _ad_result
       011E  _ad_flag
       011F  _ad_counter
       0121  _counter
       0122  _data_sync_verified
       0123  _CD
       0124  _destination_address
       0125  _message_type
       0126  _message_type_response
       0127  _length
       0128  _flags
       0129  _frame_count
       012A  _mob_temp
       012B  _allow_tx
       012C  _completed_CAN_tx
       012D  _command_response
       012E  _start_parameter_dump
       012F  _time_elasped
       0133  _timer_constant
       0137  _message_index
       0138  _MOB_test_buffer
       019C  _MOB_test_index
       019D  _MOB_read_buffer
       0201  _source_test_index
       0202  _canbus_status
       0203  _canbus_status_page_hold
       0204  _reboot_device
       0205  _pointer_index
       0206  _interrupt_counter
       0208  _dashboard_initializing
       0209  _tx_interrupt_counter
       020B  _can_data_rx
       020D  _dashboard_index
       020E  _MOB_error_counter
       0210  _dashboard_count
       0211  _MOB_buffer_free
       0212  _MOB_error
       0213  _lock_status
       0214  _lock_counter
       0216  _dashboard_enabled
       0217  _create_message
       0218  _no_more_programs
       0219  _datarate_count
       021A  _program_count
       021B  _line_number_MSB
       021C  _line_number_LSB
       021D  _max_programs
       021E  _parameter_change
       021F  _parameter_tx_complete
       0220  _parameter_refresh
       0221  _aes1_lock
       0222  _aes2_lock
       0223  _aes3_lock
       0224  _aes4_lock
       0225  _aes5_lock
       0226  _aes6_lock
       0227  _aes7_lock
       0228  _aes8_lock
       0229  _aes_lock1
       022A  _aes_lock2
       022B  _paes1_lock
       022C  _paes2_lock
       022D  _paes3_lock
       022E  _paes4_lock
       022F  _paes5_lock
       0230  _paes6_lock
       0231  _paes7_lock
       0232  _paes8_lock
       0233  _paes_lock1
       0234  _paes_lock2
       0235  _psdi_format
       0236  _frame_tx
       0841  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0841   07FB =   2043. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0841  _vertical_sync_counter
       0841  __bss_start
       0842  _vertical_sync_received
       0843  _SD_Astatus_clock_phase
       0844  _Dolby_Astatus
       0845  _Emb_Astatus
       0846  _Audio_sync_flag
       0847  _calibration_data
       0848  _input_selected
       0849  _audio_status
       084A  _dip_switches
       084B  _reset_counter
       084D  _ad_result_lower
       084E  _ad_result_upper
       084F  _altera_buffer_constant
       0851  _ALTERA_BUFFER_in
       0A09  _ALTERA_BUFFER_out
       0BC1  _dvb_asi
       0BC2  _gs1559_locked
       0BC3  _lock59
       0BC4  _sdi_format
       0BC5  _sd_hd
       0BC6  _smpte
       0BC7  _rc_byp
       0BC8  _MOb_buffer
       0CA9  _CANPAGE_temp
       0CAA  _dashboard_counter_buffer
       0D72  _canbus_status_buffer
       0D81  _message_test_buffer
       0DE5  _Adata
       0DE6  _Aformat
       0DE7  _Astatus
       0DE8  _Current_Message_Parameter
       0DEC  _Response55
       0DF0  _Response54
       0DF4  _Response53
       0DF8  _Response52
       0DFC  _Response51
       0E00  _Response57
       0E04  _Response56
       0E08  _Menu6OID
       0E0C  _MenuName5
       0E10  _MenuSet2
       0E14  _MenuSet1
       0E18  _MenuSet
       0E1C  _Menu4OID
       0E20  _Menu3OID
       0E24  _Menu2OID
       0E28  _Menu1OID
       0E2C  _Menu0OID
       0E30  _ParamOIDS
       0E34  _Current_Message
       0F38  _pframerate
       0F39  _pdolbye_config
       0F3A  _plock60_5994
       0F3B  _plock720
       0F3C  _plock1080
       0F3D  _pframe_rate_60
       0F3E  _pframe_rate_50
       0F3F  _phd
       0F40  _psd
       0F41  _pvanc_detected
       0F42  _ploro_slev
       0F4A  _ploro_clev
       0F52  _pltrt_slev
       0F5A  _pltrt_clev
       0F62  _pdmixmod
       0F6A  _pxbsi1e
       0F72  _pdialnorm
       0F7A  _plfeon
       0F82  _pdsurmod
       0F8A  _pslev
       0F92  _pclev
       0F9A  _pacmod
       0FA2  _loro_slev
       0FAA  _loro_clev
       0FB2  _ltrt_slev
       0FBA  _ltrt_clev
       0FC2  _dmixmod
       0FCA  _xbsi1e
       0FD2  _dialnorm
       0FDA  _lfeon
       0FE2  _dsurmod
       0FEA  _slev
       0FF2  _clev
       0FFA  _bsmod
       1002  _acmod
       100A  _program_id
       1012  _segment_id
       101A  _pdatarate
       1022  _datarate
       102A  _framerate
       102B  _dolbye_config
       102C  _aes_volume_lower
       102D  _aes_volume_upper
       102E  _volume_lower
       102F  _volume_upper
       1030  _pline_number_LSB
       1031  _pline_number_MSB
       1032  _vanc_detected
       1033  _lock60_5994
       1034  _lock625
       1035  _lock525
       1036  _lock720
       1037  _lock1080
       1038  _frame_rate_60
       1039  _frame_rate_50
       103A  _hd
       103B  _sd
       103C  __bss_end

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
cs84xx.o	[ cs84xx.c ]
Dashboard2.o	[ Dashboard2.c ]
<library>	[ strlen.s, asave.s, gpop5.s, gpush.s, gpushx.s, gpushz.s, gpusha.s, gpushb.s, struct.s, eepromrm169.s ]
[ eepromwm169.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x3c

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

