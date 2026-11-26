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
                             lit   00C4   0339 =    825. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       00C4  _crcTable
       00C4  __lit_start
       02C4  _Menu0OID_Message
       02D6  _Menu1OID_Message
       02EA  _Menu2OID_Message
       0330  _Menu4OID_Message
       0338  _ParamOIDS_Message
       03A2  _Response615_Message
       03AB  _Response51_Message
       03B8  _Response52_Message
       03C7  _Response53_Message
       03D3  _Response54_Message
       03DD  _Response55_Message
       03E7  _Response56_Message
       03F3  _Response57_Message
       03FD  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   03FD   0740 =   1856. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       03FD  __idata_start
       0B3D  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0B3E   1030C =  66316. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       059F  __start
       059F  __text_start
       05C1  _exit
       05C2  _wait
       05CA  _port_init
       05E5  _watchdog_init
       05EA  _initialization
       0601  _DATA_INITIALIZATION
       060C  _HEX2STRING
       0670  _INVERT_DATA
       067C  _MIRROR
       06A8  _REFRESH_LEDS
       06CA  _ALTERA_ALIGNMENT_CHECK
       070D  _AUDIO_SYNC_CHECK
       073F  _SD_CLOCK_PHASE_CHECK
       07B9  _PROCESS_AUDIO_INFORMATION
       07D0  _ALTERA_SORT
       0D61  _main
       0E0E  _SD_RESET
       0E36  _VOLUME_Table
       0E5B  _adc_init
       0E66  _AD_CONVERTER_RESULT
       0E99  _AD_CONVERTER_SETUP
       0EC6  _ADDRESS_TABLE
       0FAA  _ALTERA_RESET
       0FB4  _write_data
       0FC5  _read_data
       0FD5  _read_data1
       0FE5  _read_data2
       0FF5  _ALTERA_read_write
       1018  _ALTERA_read
       106A  _ALTERA_read_write_data
       1085  _EEPROM_initialization
       1089  _SAVE_DATA
       1099  _READ_BOARD_ISSUE
       10AB  _init_SHARC
       10AD  _SHARC_RESET
       10B8  _READ_GS1559_STATUS
       10C4  _PROCESS_SDI_LOCK_STATUS
       10E1  _PROCESS_HD_SD_CONTROL
       10E9  _GS1559_WRITE
       1109  _GS1559_READ
       112D  _GS1559_READ_REGISTER
       1159  _GS1559_WRITE_REGISTER
       1161  _GS1531_WRITE
       1181  _GS1531_READ
       11A5  _GS1531_READ_REGISTER
       11B6  _timer0_init
       11C4  _timer0_ovf_isr
       1230  _timer1_init
       1253  _timer1_ovf_isr
       1328  _can_rx_isr
       15C6  _CANRX
       16BF  _getMessageCrc
       16EC  _getMessageCrc1
       1719  _CANreset
       1961  _CAN_setup
       1965  _CANinit
       1983  _MultiFrameMessageTransmission
       1BD2  _MultiFrameMessageTransmission1
       1DBD  _CANTX
       1EC3  _CANTX_BUFFER_CHECK
       1F1D  _MOB_ERROR_CHECKER
       1F44  _STANDBY_MODE
       1F4A  _ENABLE_MODE
       1F69  _CAN_FUNCTIONS
       1F84  _init_CS8416
       1F9C  _CS8416_write_ALL
       1FAD  _CS8416_write1
       1FBC  _CS8416_write2
       1FCB  _CS8416_write_data
       1FDC  _CS8416_read1
       1FF0  _CS8416_read2
       2004  _CS8416_read_data
       2014  _CS8416_READ_LOCK_ALL
       202B  _RESET_CS8416
       208B  _PARAMETER_UPDATE
       2160  _CHECK_METADATA_PARAMETERS_CHANGED
       240E  _DATA_SETUP
       2512  _CAN_TX_TIMER
       2D09  _DASHBOARD_RESPONSE_SETUP
       58E9  _MESSAGE_CREATOR_WEBSITE_RESPONSE
       5930  _MESSAGE_CREATOR_WEBSITE
       5996  _MESSAGE_CREATOR_SUPPLIER_RESPONSE
       59DD  _MESSAGE_CREATOR_SUPPLIER
       5A43  _MESSAGE_CREATOR_PRODUCT_RESPONSE
       5A8A  _MESSAGE_CREATOR_PRODUCT
       5AF0  _MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE
       5B44  _MESSAGE_CREATOR_SOFTWARE_REVISION
       5BAA  _MESSAGE_CREATOR_NAME_RESPONSE
       5BF2  _MESSAGE_CREATOR_NAME
       5C58  _MESSAGE_CREATOR_PARAMETER_21
       5E0A  _MESSAGE_CREATOR_PARAMETER_22
       5F6F  _MESSAGE_CREATOR_PARAMETER_23
       60D6  _MESSAGE_CREATOR_PARAMETER_2D
       6235  _MESSAGE_CREATOR_PARAMETER_2E
       62F0  _MESSAGE_CREATOR_PARAMETER_2F
       6355  _MESSAGE_CREATOR_PARAMETER_2F_RESPONSE
       639C  _MESSAGE_CREATOR_PARAMETER_210
       6507  _MESSAGE_CREATOR_PARAMETER_214
       6640  _MESSAGE_CREATOR_PARAMETER_215
       66FB  _MESSAGE_CREATOR_PARAMETER_51
       6761  _MESSAGE_CREATOR_PARAMETER_52
       67C7  _MESSAGE_CREATOR_PARAMETER_52_RESPONSE
       680E  _MESSAGE_CREATOR_PARAMETER_615_715_RESPONSE
       6855  _MESSAGE_CREATOR_PARAMETER_53
       68BB  _MESSAGE_CREATOR_PARAMETER_54
       6921  _MESSAGE_CREATOR_PARAMETER_55
       6986  _MESSAGE_CREATOR_PARAMETER_56
       69EC  _MESSAGE_CREATOR_PARAMETER_57
       6A51  _MESSAGE_CREATOR_PARAMETER_HEADER
       6B81  _MESSAGE_CREATOR_PARAMETER_HEADER_RESPONSE
       6C05  _MESSAGE_CREATOR_PARAMETER_ACMOD
       6D36  _MESSAGE_CREATOR_PARAMETER_ACMOD_RESPONSE
       6DCA  _MESSAGE_CREATOR_PARAMETER_AC3LFEON
       6EE3  _MESSAGE_CREATOR_PARAMETER_AC3LFEON_RESPONSE
       6F77  _MESSAGE_CREATOR_PARAMETER_DATARATE
       70DC  _MESSAGE_CREATOR_PARAMETER_DATARATE_RESPONSE
       7170  _MESSAGE_CREATOR_PARAMETER_AC3CLEV
       7291  _MESSAGE_CREATOR_PARAMETER_AC3CLEV_RESPONSE
       7324  _MESSAGE_CREATOR_PARAMETER_AC3SLEV
       7445  _MESSAGE_CREATOR_PARAMETER_AC3SLEV_RESPONSE
       74D9  _MESSAGE_CREATOR_PARAMETER_AC3DIALNORM
       769D  _MESSAGE_CREATOR_PARAMETER_AC3DIALNORM_RESPONSE
       7731  _MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM
       784A  _MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM_RESPONSE
       78DE  _MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX
       79FF  _MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX_RESPONSE
       7A93  _MESSAGE_CREATOR_PARAMETER_615_715
       7B05  _MESSAGE_CREATOR_PARAMETER_LTRT_CLEV
       7C36  _MESSAGE_CREATOR_PARAMETER_LTRT_CLEV_RESPONSE
       7CCA  _MESSAGE_CREATOR_PARAMETER_LTRT_SLEV
       7DFB  _MESSAGE_CREATOR_PARAMETER_LTRT_SLEV_RESPONSE
       7E8F  _MESSAGE_CREATOR_PARAMETER_LORO_CLEV
       7FC0  _MESSAGE_CREATOR_PARAMETER_LORO_CLEV_RESPONSE
       8054  _MESSAGE_CREATOR_PARAMETER_LORO_SLEV
       8185  _MESSAGE_CREATOR_PARAMETER_LORO_SLEV_RESPONSE
       8219  _MESSAGE_CREATOR_MENU_NAME1
       825E  _MESSAGE_CREATOR_MENU_NAME2
       82A4  _MESSAGE_CREATOR_MENU_NAME3
       82EA  _MESSAGE_CREATOR_MENU_NAME4
       8331  _MESSAGE_CREATOR_MENU_SET1
       8376  _MESSAGE_CREATOR_MENU_SET2
       83BC  _MESSAGE_CREATOR_PARAMETER_41
       8429  _MESSAGE_CREATOR_PARAMETER_42
       8496  _MESSAGE_CREATOR_PARAMETER_43
       8503  _MESSAGE_CREATOR_PARAMETER_71
       85C4  _MESSAGE_CREATOR_PARAMETER_72
       8685  _strlen
       8691  push_arg4
       8693  push_arg2
       8696  asr16
       869D  pop_xgset003C
       86A2  pop_xgsetF0FC
       86AD  push_xgsetF0FC
       86AF  push_xgset30FC
       86B1  push_xgset00FC
       86B3  push_xgset003C
       86B8  push_xgset300C
       86BD  pop_xgset300C
       86C2  push_xgsetF00C
       86C9  pop_xgsetF00C
       86D0  push_xgset303C
       86D7  pop_xgset303C
       86DE  push_xgsetF03C
       86E7  pop_xgsetF03C
       86F0  lsr16
       86F7  asgnblk
       870F  _EEPROMread_extIO
       8716  _EEPROMwrite_extIO
       8725  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0740 =   1856. bytes (rel,con,ram)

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
       0130  _reset_enable
       0131  _board_revision
       0132  _ad_result
       0134  _ad_flag
       0135  _ad_counter
       0137  _counter
       0138  _pALTERA13
       0139  _data_sync_verified
       013A  _CD
       013B  _destination_address
       013C  _message_type
       013D  _message_type_response
       013E  _length
       013F  _flags
       0140  _frame_count
       0141  _mob_temp
       0142  _allow_tx
       0143  _completed_CAN_tx
       0144  _command_response
       0145  _start_parameter_dump
       0146  _time_elasped
       014A  _timer_constant
       014E  _message_index
       014F  _MOB_test_buffer
       01B3  _MOB_test_index
       01B4  _MOB_read_buffer
       0218  _source_test_index
       0219  _canbus_status
       021A  _canbus_status_page_hold
       021B  _reboot_device
       021C  _pointer_index
       021D  _interrupt_counter
       021F  _dashboard_initializing
       0220  _tx_interrupt_counter
       0222  _can_data_rx
       0224  _dashboard_index
       0225  _MOB_error_counter
       0227  _dashboard_count
       0228  _MOB_buffer_free
       0229  _MOB_error
       022A  _lock_status
       022B  _lock_counter
       022D  _dashboard_enabled
       022E  _create_message
       022F  _line_number_MSB
       0230  _line_number_LSB
       0231  _parameter_change
       0232  _parameter_tx_complete
       0233  _parameter_refresh
       0234  _aes1_lock
       0235  _aes2_lock
       0236  _aes3_lock
       0237  _aes4_lock
       0238  _aes5_lock
       0239  _aes6_lock
       023A  _aes7_lock
       023B  _aes8_lock
       023C  _aes_lock1
       023D  _aes_lock2
       023E  _paes1_lock
       023F  _paes2_lock
       0240  _paes3_lock
       0241  _paes4_lock
       0242  _paes5_lock
       0243  _paes6_lock
       0244  _paes7_lock
       0245  _paes8_lock
       0246  _paes_lock1
       0247  _paes_lock2
       0248  _psdi_format
       0249  _audio1
       024A  _audio2
       024B  _OID_check1
       024C  _OID_check0
       024D  _frame_tx
       024E  _metadata_change
       024F  _check_metadata_change
       0840  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0840   08BD =   2237. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0840  _vertical_sync_counter
       0840  __bss_start
       0841  _vertical_sync_received
       0842  _SD_Astatus_clock_phase
       0843  _Dolby_Astatus
       0844  _Emb_Astatus
       0845  _Audio_sync_flag
       0846  _output4
       0847  _output3
       0848  _output2
       0849  _output1
       084A  _volume10R
       084B  _volume9R
       084C  _volume8R
       084D  _volume7R
       084E  _volume6R
       084F  _volume5R
       0850  _volume4R
       0851  _volume3R
       0852  _volume2R
       0853  _volume1R
       0854  _volume10L
       0855  _volume9L
       0856  _volume8L
       0857  _volume7L
       0858  _volume6L
       0859  _volume5L
       085A  _volume4L
       085B  _volume3L
       085C  _volume2L
       085D  _volume1L
       085E  _calibration_data
       085F  _input_selected
       0860  _audio_status
       0861  _reset_counter
       0863  _ad_result_lower
       0864  _ad_result_upper
       0865  _altera_buffer_constant
       0867  _ALTERA_BUFFER_in
       0A1F  _ALTERA_BUFFER_out
       0BD7  _ALTERA18
       0BD8  _ALTERA17
       0BD9  _ALTERA16
       0BDA  _ALTERA15
       0BDB  _ALTERA14
       0BDC  _ALTERA13
       0BDD  _ALTERA12
       0BDE  _ALTERA11
       0BDF  _ALTERA10
       0BE0  _ALTERA9
       0BE1  _ALTERA8
       0BE2  _ALTERA7
       0BE3  _ALTERA6
       0BE4  _ALTERA5
       0BE5  _ALTERA4
       0BE6  _ALTERA3
       0BE7  _ALTERA2
       0BE8  _ALTERA1
       0BE9  _dvb_asi
       0BEA  _gs1559_locked
       0BEB  _gs1559_interlace_progressive
       0BEC  _gs1559_video_standard
       0BED  _gs1531_video_standard
       0BEF  _lock59
       0BF0  _sdi_format
       0BF1  _sd_hd
       0BF2  _smpte
       0BF3  _rc_byp
       0BF4  _MOb_buffer
       0CD5  _CANPAGE_temp
       0CD6  _dashboard_counter_buffer
       0D9E  _canbus_status_buffer
       0DAD  _message_test_buffer
       0E11  _Adata
       0E12  _Aformat
       0E13  _Astatus
       0E14  _pframerate
       0E15  _prevision_id
       0E16  _poriginator_id
       0E17  _pdolbye_config
       0E18  _table
       0E28  _plock60_5994
       0E29  _plock720
       0E2A  _plock1080
       0E2B  _pframe_rate_60
       0E2C  _pframe_rate_50
       0E2D  _phd
       0E2E  _psd
       0E2F  _metadata_removal
       0E30  _pvanc_detected
       0E31  _Current_Message_Parameter
       0E35  _Response55
       0E39  _Response54
       0E3D  _Response53
       0E41  _Response52
       0E45  _Response51
       0E49  _Response47
       0E4D  _Response46
       0E51  _Response45
       0E55  _Response57
       0E59  _Response56
       0E5D  _Response44
       0E61  _Response43
       0E65  _Response42
       0E69  _Response41
       0E6D  _Menu6OID
       0E71  _MenuName5
       0E75  _Receive35
       0E79  _Receive34
       0E7D  _Receive33
       0E81  _Receive32
       0E85  _Receive31
       0E89  _Response35
       0E8D  _Response34
       0E91  _Response33
       0E95  _Response32
       0E99  _Response31
       0E9D  _MenuSet2
       0EA1  _MenuSet1
       0EA5  _MenuSet
       0EA9  _Menu5OID
       0EAD  _Menu4OID
       0EB1  _Menu3OID
       0EB5  _Menu2OID
       0EB9  _Menu1OID
       0EBD  _Menu0OID
       0EC1  _ParamOIDS
       0EC5  _Current_Message
       0FC9  _pAC3_Program
       1059  _AC3_Program
       10E9  _framerate
       10EA  _dolbye_config
       10EB  _aes_volume_lower
       10EC  _aes_volume_upper
       10ED  _volume_lower
       10EE  _volume_upper
       10EF  _pline_number_LSB
       10F0  _pline_number_MSB
       10F1  _vanc_detected
       10F2  _lock60_5994
       10F3  _lock625
       10F4  _lock525
       10F5  _lock720
       10F6  _lock1080
       10F7  _frame_rate_60
       10F8  _frame_rate_50
       10F9  _hd
       10FA  _sd
       10FB  _originator_id
       10FC  _revision_id
       10FD  __bss_end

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
Dashboard1.o	[ Dashboard1.c ]
<library>	[ strlen.s, asave.s, asr16.s, gpop2.s, gpop5.s, gpush.s, gpushx.s, gpushz.s, gpusha.s, gpushb.s, lsr16.s ]
[ struct.s, eepromrm169.s, eepromwm169.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

