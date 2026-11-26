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
                             lit   00C0   03CE =    974. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       00C0  __lit_start
       00C0  _crcTable
       02C0  _Menu0OID_Message
       02D2  _Menu1OID_Message
       02E6  _Menu2OID_Message
       039C  _ParamOIDS_Message
       0426  _Response615_Message
       042F  _Response51_Message
       043C  _Response52_Message
       0446  _Response53_Message
       0452  _Response54_Message
       045C  _Response55_Message
       0466  _Response56_Message
       0470  _Response57_Message
       047A  _Response58_Message
       0484  _Response59_Message
       048E  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   048E   0668 =   1640. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       048E  __idata_start
       0AF6  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0AF6   12616 =  75286. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       057B  __start
       057B  __text_start
       059D  _exit
       059E  _wait
       05A6  _port_init
       05C0  _watchdog_init
       05C5  _initialization
       05DC  _DATA_INITIALIZATION
       05E7  _HEX2STRING
       064B  _INVERT_DATA
       0657  _MIRROR
       0683  _REFRESH_LEDS
       06A5  _ALTERA_ALIGNMENT_CHECK
       06E8  _AUDIO_SYNC_CHECK
       071A  _SD_CLOCK_PHASE_CHECK
       0794  _PROCESS_AUDIO_INFORMATION
       07AB  _ALTERA_SORT
       0875  _main
       0919  _adc_init
       0924  _AD_CONVERTER_RESULT
       0957  _AD_CONVERTER_SETUP
       0984  _ADDRESS_TABLE
       0A68  _ALTERA_RESET
       0A72  _write_data
       0A83  _read_data
       0A93  _read_data1
       0AA3  _read_data2
       0AB3  _ALTERA_read_write
       0AD6  _ALTERA_read
       0B28  _ALTERA_read_write_data
       0B43  _EEPROM_initialization
       0B47  _SAVE_DATA
       0B58  _READ_BOARD_ISSUE
       0B6B  _init_SHARC
       0B6D  _SHARC_RESET
       0B78  _READ_GS1559_STATUS
       0B84  _PROCESS_SDI_LOCK_STATUS
       0BA1  _PROCESS_HD_SD_CONTROL
       0BA9  _GS1559_WRITE
       0BC9  _GS1559_READ
       0BED  _GS1559_READ_REGISTER
       0C19  _GS1559_WRITE_REGISTER
       0C21  _GS1531_WRITE
       0C41  _GS1531_READ
       0C65  _GS1531_READ_REGISTER
       0C76  _timer0_init
       0C84  _timer0_ovf_isr
       0CF0  _timer1_init
       0D13  _timer1_ovf_isr
       0DDD  _can_rx_isr
       107B  _CANRX
       1174  _getMessageCrc
       11A1  _getMessageCrc1
       11CE  _CANreset
       1416  _CAN_setup
       141A  _CANinit
       1438  _MultiFrameMessageTransmission
       1687  _MultiFrameMessageTransmission1
       1872  _CANTX
       1978  _CANTX_BUFFER_CHECK
       19D2  _MOB_ERROR_CHECKER
       19F9  _STANDBY_MODE
       19FF  _ENABLE_MODE
       1A1E  _CAN_FUNCTIONS
       1A39  _init_CS8416
       1A51  _CS8416_write_ALL
       1A62  _CS8416_write1
       1A71  _CS8416_write2
       1A80  _CS8416_write_data
       1A91  _CS8416_read1
       1AA5  _CS8416_read2
       1AB9  _CS8416_read_data
       1AC9  _CS8416_READ_LOCK_ALL
       1AE0  _RESET_CS8416
       1B40  _PARAMETER_UPDATE
       1BF1  _DATA_SETUP
       1D1F  _CAN_TX_TIMER
       217B  _DASHBOARD_RESPONSE_SETUP
       70A3  _MESSAGE_CREATOR_WEBSITE_RESPONSE
       70EB  _MESSAGE_CREATOR_WEBSITE
       7152  _MESSAGE_CREATOR_SUPPLIER_RESPONSE
       719A  _MESSAGE_CREATOR_SUPPLIER
       7201  _MESSAGE_CREATOR_PRODUCT_RESPONSE
       7249  _MESSAGE_CREATOR_PRODUCT
       72B0  _MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE
       7304  _MESSAGE_CREATOR_SOFTWARE_REVISION
       736B  _MESSAGE_CREATOR_NAME_RESPONSE
       73B3  _MESSAGE_CREATOR_NAME
       741A  _MESSAGE_CREATOR_PARAMETER_21
       75CD  _MESSAGE_CREATOR_PARAMETER_22
       7732  _MESSAGE_CREATOR_PARAMETER_23
       7899  _MESSAGE_CREATOR_PARAMETER_2D
       79E2  _MESSAGE_CREATOR_PARAMETER_2E
       7A9D  _MESSAGE_CREATOR_PARAMETER_2F
       7B03  _MESSAGE_CREATOR_PARAMETER_2F_RESPONSE
       7B4A  _MESSAGE_CREATOR_PARAMETER_210
       7EB6  _MESSAGE_CREATOR_PARAMETER_214
       7FFE  _MESSAGE_CREATOR_PARAMETER_215
       80B9  _MESSAGE_CREATOR_PARAMETER_216
       8174  _MESSAGE_CREATOR_PARAMETER_51
       81DA  _MESSAGE_CREATOR_PARAMETER_52
       8240  _MESSAGE_CREATOR_PARAMETER_53
       82A6  _MESSAGE_CREATOR_PARAMETER_54
       830C  _MESSAGE_CREATOR_PARAMETER_55
       8371  _MESSAGE_CREATOR_PARAMETER_56
       83D7  _MESSAGE_CREATOR_PARAMETER_57
       843C  _MESSAGE_CREATOR_PARAMETER_58
       84A2  _MESSAGE_CREATOR_PARAMETER_59
       8508  _MESSAGE_CREATOR_PARAMETER_62_72
       8664  _MESSAGE_CREATOR_PARAMETER_63_73
       8794  _MESSAGE_CREATOR_PARAMETER_65_75
       88AC  _MESSAGE_CREATOR_PARAMETER_66_76
       896B  _MESSAGE_CREATOR_PARAMETER_67_77
       8A2A  _MESSAGE_CREATOR_PARAMETER_611_711
       8AE9  _MESSAGE_CREATOR_PARAMETER_612_712
       8C08  _MESSAGE_CREATOR_PARAMETER_613_713
       8D27  _MESSAGE_CREATOR_PARAMETER_614_714
       8DE6  _MESSAGE_CREATOR_PARAMETER_615_715
       8E55  _MESSAGE_CREATOR_PARAMETER_616_716
       8F6D  _MESSAGE_CREATOR_PARAMETER_617_717
       908C  _MESSAGE_CREATOR_PARAMETER_618_718
       91BB  _MESSAGE_CREATOR_PARAMETER_619_719
       92EA  _MESSAGE_CREATOR_PARAMETER_61A_71A
       9419  _MESSAGE_CREATOR_PARAMETER_61B_71B
       9548  _MESSAGE_CREATOR_MENU_NAME1
       958D  _MESSAGE_CREATOR_MENU_NAME2
       95D3  _MESSAGE_CREATOR_MENU_NAME3
       9619  _MESSAGE_CREATOR_MENU_SET1
       965E  _MESSAGE_CREATOR_MENU_SET2
       96A4  _MESSAGE_CREATOR_PARAMETER_41
       9711  _MESSAGE_CREATOR_PARAMETER_42
       977E  _MESSAGE_CREATOR_PARAMETER_43
       97EB  _strlen
       97F7  push_arg4
       97F9  push_arg2
       97FC  asr16
       9803  pop_xgsetF0FC
       980E  push_xgsetF0FC
       9810  push_xgset30FC
       9812  push_xgset00FC
       9814  push_xgset003C
       9819  push_xgset300C
       981E  pop_xgset300C
       9823  push_xgsetF00C
       982A  pop_xgsetF00C
       9831  push_xgset303C
       9838  pop_xgset303C
       983F  push_xgsetF03C
       9848  pop_xgsetF03C
       9851  lsr16
       9858  asgnblk
       9870  _EEPROMread_extIO
       9877  _EEPROMwrite_extIO
       9886  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0668 =   1640. bytes (rel,con,ram)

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
       0229  _lock_status
       022A  _lock_counter
       022C  _dashboard_enabled
       022D  _create_message
       022E  _line_number_MSB
       022F  _line_number_LSB
       0230  _pline_number_MSB
       0231  _pline_number_LSB
       0232  _parameter_change
       0233  _parameter_tx_complete
       0234  _parameter_refresh
       0235  _aes1_lock
       0236  _aes2_lock
       0237  _aes3_lock
       0238  _aes4_lock
       0239  _aes5_lock
       023A  _aes6_lock
       023B  _aes7_lock
       023C  _aes8_lock
       023D  _aes_lock1
       023E  _aes_lock2
       023F  _paes1_lock
       0240  _paes2_lock
       0241  _paes3_lock
       0242  _paes4_lock
       0243  _paes5_lock
       0244  _paes6_lock
       0245  _paes7_lock
       0246  _paes8_lock
       0247  _paes_lock1
       0248  _paes_lock2
       0249  _psdi_format
       024A  _audio1
       024B  _audio2
       024C  _OID_check1
       024D  _OID_check0
       024E  _frame_tx
       0768  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0768   07A7 =   1959. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0768  _vertical_sync_counter
       0768  __bss_start
       0769  _vertical_sync_received
       076A  _SD_Astatus_clock_phase
       076B  _Dolby_Astatus
       076C  _Emb_Astatus
       076D  _Audio_sync_flag
       076E  _output4
       076F  _output3
       0770  _output2
       0771  _output1
       0772  _volume10R
       0773  _volume9R
       0774  _volume8R
       0775  _volume7R
       0776  _volume6R
       0777  _volume5R
       0778  _volume4R
       0779  _volume3R
       077A  _volume2R
       077B  _volume1R
       077C  _volume10L
       077D  _volume9L
       077E  _volume8L
       077F  _volume7L
       0780  _volume6L
       0781  _volume5L
       0782  _volume4L
       0783  _volume3L
       0784  _volume2L
       0785  _volume1L
       0786  _calibration_data
       0787  _input_selected
       0788  _audio_status
       0789  _ad_result_lower
       078A  _ad_result_upper
       078B  _altera_buffer_constant
       078D  _ALTERA_BUFFER_in
       0945  _ALTERA_BUFFER_out
       0AFD  _ALTERA18
       0AFE  _ALTERA17
       0AFF  _ALTERA16
       0B00  _ALTERA15
       0B01  _ALTERA14
       0B02  _ALTERA13
       0B03  _ALTERA12
       0B04  _ALTERA11
       0B05  _ALTERA10
       0B06  _ALTERA9
       0B07  _ALTERA8
       0B08  _ALTERA7
       0B09  _ALTERA6
       0B0A  _ALTERA5
       0B0B  _ALTERA4
       0B0C  _ALTERA3
       0B0D  _ALTERA2
       0B0E  _ALTERA1
       0B0F  _dvb_asi
       0B10  _gs1559_locked
       0B11  _gs1559_interlace_progressive
       0B12  _gs1559_video_standard
       0B13  _gs1531_video_standard
       0B15  _lock59
       0B16  _sdi_format
       0B17  _sd_hd
       0B18  _smpte
       0B19  _rc_byp
       0B1A  _MOb_buffer
       0BFB  _CANPAGE_temp
       0BFC  _dashboard_counter_buffer
       0CC4  _canbus_status_buffer
       0CD3  _message_test_buffer
       0D37  _Adata
       0D38  _Aformat
       0D39  _Astatus
       0D3A  _plock60_5994
       0D3B  _plock720
       0D3C  _plock1080
       0D3D  _pframe_rate_60
       0D3E  _pframe_rate_50
       0D3F  _phd
       0D40  _psd
       0D41  _metadata_removal
       0D42  _pvanc_detected
       0D43  _Current_Message_Parameter
       0D47  _Response55
       0D4B  _Response54
       0D4F  _Response53
       0D53  _Response52
       0D57  _Response51
       0D5B  _Response47
       0D5F  _Response46
       0D63  _Response45
       0D67  _Response59
       0D6B  _Response58
       0D6F  _Response57
       0D73  _Response56
       0D77  _Response44
       0D7B  _Response43
       0D7F  _Response42
       0D83  _Response41
       0D87  _Menu6OID
       0D8B  _MenuName5
       0D8F  _Receive35
       0D93  _Receive34
       0D97  _Receive33
       0D9B  _Receive32
       0D9F  _Receive31
       0DA3  _Response35
       0DA7  _Response34
       0DAB  _Response33
       0DAF  _Response32
       0DB3  _Response31
       0DB7  _MenuSet2
       0DBB  _MenuSet1
       0DBF  _MenuSet
       0DC3  _Menu5OID
       0DC7  _Menu4OID
       0DCB  _Menu3OID
       0DCF  _Menu2OID
       0DD3  _Menu1OID
       0DD7  _Menu0OID
       0DDB  _ParamOIDS
       0DDF  _Current_Message
       0EE3  _AC3_program
       0F05  _vanc_detected
       0F06  _lock60_5994
       0F07  _lock625
       0F08  _lock525
       0F09  _lock720
       0F0A  _lock1080
       0F0B  _frame_rate_60
       0F0C  _frame_rate_50
       0F0D  _hd
       0F0E  _sd
       0F0F  __bss_end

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
<library>	[ strlen.s, asave.s, asr16.s, gpop5.s, gpush.s, gpushx.s, gpushz.s, gpusha.s, gpushb.s, lsr16.s, struct.s ]
[ eepromrm169.s, eepromwm169.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

