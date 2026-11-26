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
                             lit   0110   030E =    782. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0110  _Menu0OID_Message
       0110  __lit_start
       0122  _Menu1OID_Message
       0136  _Menu2OID_Message
       017C  _Menu4OID_Message
       0184  _ParamOIDS_Message
       01CC  _Response51_Message
       01D9  _Response52_Message
       01E8  _Response53_Message
       01F4  _Response54_Message
       01FE  _Response55_Message
       0208  _Response56_Message
       0214  _Response57_Message
       021E  _crcTable
       041E  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   041E   074F =   1871. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       041E  __idata_start
       0B6D  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0B6E   10516 =  66838. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       05B7  __start
       05B7  __text_start
       05D9  _exit
       05DA  _wait
       05E2  _port_init
       05FC  _watchdog_init
       0601  _initialization
       0618  _DATA_INITIALIZATION
       0623  _HEX2STRING
       0687  _INVERT_DATA
       0693  _MIRROR
       06BF  _REFRESH_LEDS
       072C  _AUDIO_SYNC_CHECK
       0762  _SD_CLOCK_PHASE_CHECK
       07DC  _PROCESS_AUDIO_INFORMATION
       07F3  _ALTERA_SORT
       1260  _main
       1343  _READ_DIP_SWITCHES
       1347  _PROCESS_DIP_SWITCHES
       1357  _SD_RESET
       1380  _VOLUME_Table
       13A5  _ALTERA_ALIGNMENT_CHECK
       13E8  _adc_init
       13F3  _AD_CONVERTER_RESULT
       1426  _AD_CONVERTER_SETUP
       1453  _ADDRESS_TABLE
       1537  _ALTERA_RESET
       1541  _write_data
       1552  _read_data
       1562  _read_data1
       1572  _read_data2
       1582  _ALTERA_read_write
       15A7  _ALTERA_read_write_data
       15C2  _EEPROM_initialization
       15C6  _SAVE_DATA
       15D7  _READ_BOARD_ISSUE
       15EA  _init_SHARC
       15EC  _SHARC_RESET
       15F7  _READ_GS1559_STATUS
       1603  _PROCESS_SDI_LOCK_STATUS
       1620  _PROCESS_HD_SD_CONTROL
       1628  _init_CS8416
       1640  _CS8416_write_ALL
       1651  _CS8416_write1
       1660  _CS8416_write2
       166F  _CS8416_write_data
       1680  _CS8416_read1
       1694  _CS8416_read2
       16A8  _CS8416_read_data
       16B8  _CS8416_READ_LOCK_ALL
       16CF  _RESET_CS8416
       172F  _PARAMETER_UPDATE
       1AA7  _DATA_SETUP
       1BAB  _CAN_TX_TIMER
       24C1  _DASHBOARD_RESPONSE_SETUP
       492A  _MESSAGE_CREATOR_WEBSITE_RESPONSE
       4971  _MESSAGE_CREATOR_WEBSITE
       49D7  _MESSAGE_CREATOR_SUPPLIER_RESPONSE
       4A1E  _MESSAGE_CREATOR_SUPPLIER
       4A84  _MESSAGE_CREATOR_PRODUCT_RESPONSE
       4ACB  _MESSAGE_CREATOR_PRODUCT
       4B31  _MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE
       4B85  _MESSAGE_CREATOR_SOFTWARE_REVISION
       4BEB  _MESSAGE_CREATOR_NAME_RESPONSE
       4C33  _MESSAGE_CREATOR_NAME
       4C99  _MESSAGE_CREATOR_PARAMETER_21
       4E4B  _MESSAGE_CREATOR_PARAMETER_22
       4FB0  _MESSAGE_CREATOR_PARAMETER_23
       5117  _MESSAGE_CREATOR_PARAMETER_2D
       5276  _MESSAGE_CREATOR_PARAMETER_2E
       5331  _MESSAGE_CREATOR_PARAMETER_2F
       5396  _MESSAGE_CREATOR_PARAMETER_2F_RESPONSE
       5445  _MESSAGE_CREATOR_PARAMETER_210
       55B4  _MESSAGE_CREATOR_PARAMETER_214
       56F1  _MESSAGE_CREATOR_PARAMETER_215
       57AC  _MESSAGE_CREATOR_PARAMETER_51
       5812  _MESSAGE_CREATOR_PARAMETER_52
       5878  _MESSAGE_CREATOR_PARAMETER_52_RESPONSE
       58BF  _MESSAGE_CREATOR_PARAMETER_615_715_RESPONSE
       5906  _MESSAGE_CREATOR_PARAMETER_53
       596C  _MESSAGE_CREATOR_PARAMETER_54
       59D2  _MESSAGE_CREATOR_PARAMETER_55
       5A37  _MESSAGE_CREATOR_PARAMETER_56
       5A9D  _MESSAGE_CREATOR_PARAMETER_57
       5B02  _MESSAGE_CREATOR_PARAMETER_HEADER
       5C37  _MESSAGE_CREATOR_PARAMETER_HEADER_RESPONSE
       5CCA  _MESSAGE_CREATOR_PARAMETER_ACMOD
       5E02  _MESSAGE_CREATOR_PARAMETER_ACMOD_RESPONSE
       5EA5  _MESSAGE_CREATOR_PARAMETER_AC3LFEON
       5FC5  _MESSAGE_CREATOR_PARAMETER_AC3LFEON_RESPONSE
       6068  _MESSAGE_CREATOR_PARAMETER_DATARATE
       61D4  _MESSAGE_CREATOR_PARAMETER_DATARATE_RESPONSE
       6277  _MESSAGE_CREATOR_PARAMETER_AC3CLEV
       639F  _MESSAGE_CREATOR_PARAMETER_AC3CLEV_RESPONSE
       6442  _MESSAGE_CREATOR_PARAMETER_AC3SLEV
       656A  _MESSAGE_CREATOR_PARAMETER_AC3SLEV_RESPONSE
       660D  _MESSAGE_CREATOR_PARAMETER_AC3DIALNORM
       67DB  _MESSAGE_CREATOR_PARAMETER_AC3DIALNORM_RESPONSE
       687E  _MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM
       699E  _MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM_RESPONSE
       6A41  _MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX
       6B69  _MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX_RESPONSE
       6C0C  _MESSAGE_CREATOR_PARAMETER_615_715
       6C7E  _MESSAGE_CREATOR_PARAMETER_LTRT_CLEV
       6DB6  _MESSAGE_CREATOR_PARAMETER_LTRT_CLEV_RESPONSE
       6E59  _MESSAGE_CREATOR_PARAMETER_LTRT_SLEV
       6F91  _MESSAGE_CREATOR_PARAMETER_LTRT_SLEV_RESPONSE
       7034  _MESSAGE_CREATOR_PARAMETER_LORO_CLEV
       716C  _MESSAGE_CREATOR_PARAMETER_LORO_CLEV_RESPONSE
       720F  _MESSAGE_CREATOR_PARAMETER_LORO_SLEV
       7347  _MESSAGE_CREATOR_PARAMETER_LORO_SLEV_RESPONSE
       73EA  _MESSAGE_CREATOR_MENU_NAME1
       742F  _MESSAGE_CREATOR_MENU_NAME2
       7475  _MESSAGE_CREATOR_MENU_NAME3
       74BB  _MESSAGE_CREATOR_MENU_NAME4
       7501  _MESSAGE_CREATOR_MENU_SET1
       7546  _MESSAGE_CREATOR_MENU_SET2
       758C  _MESSAGE_CREATOR_PARAMETER_41
       75F9  _MESSAGE_CREATOR_PARAMETER_42
       7666  _MESSAGE_CREATOR_PARAMETER_43
       76D3  _MESSAGE_CREATOR_PARAMETER_71
       7794  _MESSAGE_CREATOR_PARAMETER_72
       7855  _timer0_init
       7863  _timer0_ovf_isr
       78CF  _timer1_init
       78F0  _STARTUP_TIME
       799E  _HEARTBEAT_TIME
       79AC  _DASHBOARD_TIME
       79BA  _REFRESH_TIME
       7A6A  _timer1_ovf_isr
       7B57  _can_rx_isr
       7DF5  _CANRX
       7F07  _getMessageCrc
       7F34  _getMessageCrc1
       7F61  _CANreset
       81A9  _CAN_setup
       81AF  _CANinit
       81CD  _MultiFrameMessageTransmission
       841A  _MultiFrameMessageTransmission1
       8603  _CANTX
       86F6  _CANTX_BUFFER_CHECK
       8750  _MOB_ERROR_CHECKER
       8777  _STANDBY_MODE
       877D  _ENABLE_MODE
       879C  _CAN_FUNCTIONS
       87B5  _strlen
       87C1  push_arg4
       87C3  push_arg2
       87C6  pop_xgsetF0FC
       87D1  push_xgsetF0FC
       87D3  push_xgset30FC
       87D5  push_xgset00FC
       87D7  push_xgset003C
       87DC  push_xgset300C
       87E1  pop_xgset300C
       87E6  push_xgsetF00C
       87ED  pop_xgsetF00C
       87F4  push_xgset303C
       87FB  pop_xgset303C
       8802  push_xgsetF03C
       880B  pop_xgsetF03C
       8814  asgnblk
       882C  _EEPROMread_extIO
       8833  _EEPROMwrite_extIO
       8842  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   074F =   1871. bytes (rel,con,ram)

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
       011D  _board_revision
       011E  _ad_result
       0120  _ad_flag
       0121  _ad_counter
       0123  _counter
       0124  _data_sync_verified
       0125  _CD
       0126  _lock_status
       0127  _lock_counter
       0129  _dashboard_enabled
       012A  _create_message
       012B  _no_more_programs
       012C  _datarate_count
       012D  _program_count
       012E  _line_number_MSB
       012F  _line_number_LSB
       0130  _max_programs
       0131  _parameter_change
       0132  _parameter_tx_complete
       0133  _parameter_refresh
       0134  _aes1_lock
       0135  _aes2_lock
       0136  _aes3_lock
       0137  _aes4_lock
       0138  _aes5_lock
       0139  _aes6_lock
       013A  _aes7_lock
       013B  _aes8_lock
       013C  _aes_lock1
       013D  _aes_lock2
       013E  _paes1_lock
       013F  _paes2_lock
       0140  _paes3_lock
       0141  _paes4_lock
       0142  _paes5_lock
       0143  _paes6_lock
       0144  _paes7_lock
       0145  _paes8_lock
       0146  _paes_lock1
       0147  _paes_lock2
       0148  _psdi_format
       0149  _frame_tx
       0760  _destination_address
       0761  _message_type
       0762  _message_type_response
       0763  _length
       0764  _flags
       0765  _frame_count
       0766  _mob_temp
       0767  _allow_tx
       0768  _completed_CAN_tx
       0769  _command_response
       076A  _start_parameter_dump
       076B  _time_elasped
       076F  _timer_constant
       0773  _message_index
       0774  _MOB_test_buffer
       07D8  _MOB_test_index
       07D9  _MOB_read_buffer
       083D  _source_test_index
       083E  _canbus_status
       083F  _canbus_status_page_hold
       0840  _reboot_device
       0841  _pointer_index
       0842  _interrupt_counter
       0844  _dashboard_initializing
       0845  _tx_interrupt_counter
       0847  _can_data_rx
       0849  _dashboard_index
       084A  _MOB_error_counter
       084C  _dashboard_count
       084D  _MOB_buffer_free
       084E  _MOB_error
       084F  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   084F   07FD =   2045. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       084F  __bss_start
       084F  _vertical_sync_counter
       0850  _vertical_sync_received
       0851  _SD_Astatus_clock_phase
       0852  _Dolby_Astatus
       0853  _Emb_Astatus
       0854  _Audio_sync_flag
       0855  _calibration_data
       0856  _input_selected
       0857  _audio_status
       0858  _dip_switches
       0859  _reset_counter
       085B  _ad_result_lower
       085C  _ad_result_upper
       085D  _altera_buffer_constant
       085F  _ALTERA_BUFFER_in
       0A17  _ALTERA_BUFFER_out
       0BCF  _dvb_asi
       0BD0  _gs1559_locked
       0BD1  _lock59
       0BD2  _sdi_format
       0BD3  _psmpte
       0BD4  _sd_hd
       0BD5  _smpte
       0BD6  _rc_byp
       0BD7  _Adata
       0BD8  _Aformat
       0BD9  _Astatus
       0BDA  _Current_Message_Parameter
       0BDE  _Response55
       0BE2  _Response54
       0BE6  _Response53
       0BEA  _Response52
       0BEE  _Response51
       0BF2  _Response57
       0BF6  _Response56
       0BFA  _Menu6OID
       0BFE  _MenuName5
       0C02  _MenuSet2
       0C06  _MenuSet1
       0C0A  _MenuSet
       0C0E  _Menu4OID
       0C12  _Menu3OID
       0C16  _Menu2OID
       0C1A  _Menu1OID
       0C1E  _Menu0OID
       0C22  _ParamOIDS
       0C26  _Current_Message
       0D2A  _pframerate
       0D2B  _pdolbye_config
       0D2C  _plock60_5994
       0D2D  _plock720
       0D2E  _plock1080
       0D2F  _pframe_rate_60
       0D30  _pframe_rate_50
       0D31  _phd
       0D32  _psd
       0D33  _pvanc_detected
       0D34  _ploro_slev
       0D3C  _ploro_clev
       0D44  _pltrt_slev
       0D4C  _pltrt_clev
       0D54  _pdmixmod
       0D5C  _pxbsi1e
       0D64  _pdialnorm
       0D6C  _plfeon
       0D74  _pdsurmod
       0D7C  _pslev
       0D84  _pclev
       0D8C  _pacmod
       0D94  _audio_group_detect
       0D95  _loro_slev
       0D9D  _loro_clev
       0DA5  _ltrt_slev
       0DAD  _ltrt_clev
       0DB5  _dmixmod
       0DBD  _xbsi1e
       0DC5  _dialnorm
       0DCD  _lfeon
       0DD5  _dsurmod
       0DDD  _slev
       0DE5  _clev
       0DED  _bsmod
       0DF5  _acmod
       0DFD  _program_id
       0E05  _segment_id
       0E0D  _pdatarate
       0E15  _datarate
       0E1D  _framerate
       0E1E  _dolbye_config
       0E1F  _aes_volume_lower
       0E20  _aes_volume_upper
       0E21  _volume_lower
       0E22  _volume_upper
       0E23  _pline_number_LSB
       0E24  _pline_number_MSB
       0E25  _vanc_detected
       0E26  _lock60_5994
       0E27  _lock625
       0E28  _lock525
       0E29  _lock720
       0E2A  _lock1080
       0E2B  _frame_rate_60
       0E2C  _frame_rate_50
       0E2D  _hd
       0E2E  _sd
       0E2F  _MOb_buffer
       0F10  _CANPAGE_temp
       0F11  _dashboard_counter_buffer
       0FD9  _canbus_status_buffer
       0FE8  _message_test_buffer
       104C  __bss_end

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

