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
                             lit   0114   0322 =    802. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0114  _Menu0OID_Message
       0114  __lit_start
       0126  _Menu2OID_Message
       016C  _Menu4OID_Message
       017A  _Menu5OID_Message
       0184  _Menu1OID_Message
       0196  _ParamOIDS_Message
       01E4  _Response51_Message
       01F1  _Response52_Message
       0200  _Response53_Message
       020C  _Response54_Message
       0216  _Response55_Message
       0220  _Response56_Message
       022C  _Response57_Message
       0236  _crcTable
       0436  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   0436   0712 =   1810. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0436  __idata_start
       0B48  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0B48   1454C =  83276. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       05A4  __start
       05A4  __text_start
       05C6  _exit
       05C7  _wait
       05CF  _port_init
       05E9  _watchdog_init
       05EE  _initialization
       0605  _DATA_INITIALIZATION
       0610  _HEX2STRING
       0674  _INVERT_DATA
       0680  _INVERT_INT_DATA
       068B  _MIRROR
       06B7  _REFRESH_LEDS
       0986  _AUDIO_SYNC_CHECK
       09BC  _SD_CLOCK_PHASE_CHECK
       0A46  _PROCESS_AUDIO_INFORMATION
       0A47  _ALTERA_SORT
       161B  _main
       184D  _READ_GPI
       18AC  _DEBOUNCE_GPI1
       18CB  _DEBOUNCE_GPI2
       18EA  _READ_DIP_SWITCHES
       18EE  _PROCESS_DIP_SWITCHES
       1932  _SD_RESET
       196C  _VOLUME_Table
       1991  _ALTERA_ALIGNMENT_CHECK
       19D4  _adc_init
       19DF  _AD_CONVERTER_RESULT
       1A12  _AD_CONVERTER_SETUP
       1A3F  _ADDRESS_TABLE
       1B23  _ALTERA_RESET
       1B2D  _write_data
       1B3E  _read_data
       1B4E  _read_data1
       1B5E  _read_data2
       1B6E  _ALTERA_read_write
       1B93  _ALTERA_read_write_data
       1BAE  _EEPROM_initialization
       1BB2  _SAVE_DATA
       1BC3  _READ_BOARD_ISSUE
       1BD6  _init_SHARC
       1BD8  _SHARC_RESET
       1BE3  _READ_GS1559_STATUS
       1BEF  _PROCESS_SDI_LOCK_STATUS
       1C07  _PARAMETER_UPDATE
       2045  _DATA_SETUP
       215F  _CAN_TX_TIMER
       2B68  _DASHBOARD_RESPONSE_SETUP
       5729  _MESSAGE_CREATOR_WEBSITE_RESPONSE
       5770  _MESSAGE_CREATOR_WEBSITE
       57D5  _MESSAGE_CREATOR_SUPPLIER_RESPONSE
       581C  _MESSAGE_CREATOR_SUPPLIER
       5881  _MESSAGE_CREATOR_PRODUCT_RESPONSE
       58C8  _MESSAGE_CREATOR_PRODUCT
       592D  _MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE
       5980  _MESSAGE_CREATOR_SOFTWARE_REVISION
       59E5  _MESSAGE_CREATOR_NAME_RESPONSE
       5A2C  _MESSAGE_CREATOR_NAME
       5A91  _MESSAGE_CREATOR_PARAMETER_24
       5C43  _MESSAGE_CREATOR_PARAMETER_22
       5DA8  _MESSAGE_CREATOR_PARAMETER_23
       5F0F  _MESSAGE_CREATOR_PARAMETER_2D
       5F74  _MESSAGE_CREATOR_PARAMETER_2D_RESPONSE
       6092  _MESSAGE_CREATOR_PARAMETER_2E
       614D  _MESSAGE_CREATOR_PARAMETER_2F
       61B2  _MESSAGE_CREATOR_PARAMETER_2F_RESPONSE
       6339  _MESSAGE_CREATOR_PARAMETER_210
       64A8  _MESSAGE_CREATOR_PARAMETER_214
       65E5  _MESSAGE_CREATOR_PARAMETER_215
       66A0  _MESSAGE_CREATOR_PARAMETER_51
       6706  _MESSAGE_CREATOR_PARAMETER_52
       676C  _MESSAGE_CREATOR_PARAMETER_52_RESPONSE
       67B3  _MESSAGE_CREATOR_PARAMETER_615_715_RESPONSE
       67FA  _MESSAGE_CREATOR_PARAMETER_53
       6860  _MESSAGE_CREATOR_PARAMETER_53_RESPONSE
       68A7  _MESSAGE_CREATOR_PARAMETER_54
       690D  _MESSAGE_CREATOR_PARAMETER_55
       6972  _MESSAGE_CREATOR_PARAMETER_56
       69D8  _MESSAGE_CREATOR_PARAMETER_57
       6A3D  _MESSAGE_CREATOR_PARAMETER_HEADER
       6B72  _MESSAGE_CREATOR_PARAMETER_HEADER_RESPONSE
       6C04  _MESSAGE_CREATOR_PARAMETER_ACMOD
       6D3C  _MESSAGE_CREATOR_PARAMETER_ACMOD_RESPONSE
       6DDE  _MESSAGE_CREATOR_PARAMETER_AC3LFEON
       6EFE  _MESSAGE_CREATOR_PARAMETER_AC3LFEON_RESPONSE
       6FA0  _MESSAGE_CREATOR_PARAMETER_DATARATE
       710C  _MESSAGE_CREATOR_PARAMETER_DATARATE_RESPONSE
       71AE  _MESSAGE_CREATOR_PARAMETER_AC3CLEV
       72D6  _MESSAGE_CREATOR_PARAMETER_AC3CLEV_RESPONSE
       7378  _MESSAGE_CREATOR_PARAMETER_AC3SLEV
       74A0  _MESSAGE_CREATOR_PARAMETER_AC3SLEV_RESPONSE
       7542  _MESSAGE_CREATOR_PARAMETER_AC3DIALNORM
       7710  _MESSAGE_CREATOR_PARAMETER_AC3DIALNORM_RESPONSE
       77B2  _MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM
       78D2  _MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM_RESPONSE
       7974  _MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX
       7A9C  _MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX_RESPONSE
       7B3E  _MESSAGE_CREATOR_PARAMETER_615_715
       7BAF  _MESSAGE_CREATOR_PARAMETER_LTRT_CLEV
       7CE7  _MESSAGE_CREATOR_PARAMETER_LTRT_CLEV_RESPONSE
       7D89  _MESSAGE_CREATOR_PARAMETER_LTRT_SLEV
       7EC1  _MESSAGE_CREATOR_PARAMETER_LTRT_SLEV_RESPONSE
       7F63  _MESSAGE_CREATOR_PARAMETER_LORO_CLEV
       809B  _MESSAGE_CREATOR_PARAMETER_LORO_CLEV_RESPONSE
       813D  _MESSAGE_CREATOR_PARAMETER_LORO_SLEV
       8275  _MESSAGE_CREATOR_PARAMETER_LORO_SLEV_RESPONSE
       8317  _MESSAGE_CREATOR_MENU_NAME1
       835D  _MESSAGE_CREATOR_MENU_NAME2
       83A3  _MESSAGE_CREATOR_MENU_NAME3
       83EA  _MESSAGE_CREATOR_MENU_NAME4
       8431  _MESSAGE_CREATOR_MENU_NAME5
       8478  _MESSAGE_CREATOR_MENU_SET1
       84BD  _MESSAGE_CREATOR_MENU_SET2
       8503  _MESSAGE_CREATOR_PARAMETER_41
       856F  _MESSAGE_CREATOR_PARAMETER_42
       85DB  _MESSAGE_CREATOR_PARAMETER_43
       8647  _MESSAGE_CREATOR_PARAMETER_72
       8764  _MESSAGE_CREATOR_PARAMETER_71
       8826  _MESSAGE_CREATOR_PARAMETER_72_RESPONSE
       88A4  _MESSAGE_CREATOR_PARAMETER_73
       89CE  _MESSAGE_CREATOR_PARAMETER_73_RESPONSE
       8A51  _MESSAGE_CREATOR_PARAMETER_71_RESPONSE
       8AFB  _MESSAGE_CREATOR_PARAMETER_74
       8C2C  _MESSAGE_CREATOR_PARAMETER_75
       8C95  _MESSAGE_CREATOR_PARAMETER_7F
       8DA8  _MESSAGE_CREATOR_PARAMETER_7C
       8E0E  _MESSAGE_CREATOR_PARAMETER_7C_RESPONSE
       8E55  _MESSAGE_CREATOR_PARAMETER_7A
       8EBB  _MESSAGE_CREATOR_PARAMETER_7A_RESPONSE
       8F02  _MESSAGE_CREATOR_PARAMETER_7B
       8F68  _MESSAGE_CREATOR_PARAMETER_7B_RESPONSE
       8FAF  _MESSAGE_CREATOR_PARAMETER_7D
       9114  _MESSAGE_CREATOR_PARAMETER_8F
       923D  _MESSAGE_CREATOR_PARAMETER_31
       9352  _SAVE_INFORMATION_EEPROM
       9358  _RESTORE_INFORMATION_EEPROM
       9361  _timer0_init
       936F  _timer0_ovf_isr
       9408  _timer1_init
       9429  _STARTUP_TIME
       94D7  _HEARTBEAT_TIME
       94E5  _DASHBOARD_TIME
       94F3  _REFRESH_TIME
       95A3  _timer1_ovf_isr
       9690  _can_rx_isr
       994C  _CANRX
       9A1D  _CANRX_buffer
       9B09  _getMessageCrc
       9B36  _getMessageCrc1
       9B63  _CANreset
       9EF9  _CAN_setup
       9EFF  _CANinit
       9F1D  _MultiFrameMessageTransmission
       A16A  _MultiFrameMessageTransmission1
       A353  _MultiFrameMessageReception
       A587  _CANTX
       A67A  _CANTX_BUFFER_CHECK
       A6D4  _MOB_ERROR_CHECKER
       A6FB  _STANDBY_MODE
       A701  _ENABLE_MODE
       A720  _CAN_FUNCTIONS
       A73A  _strlen
       A746  push_arg4
       A748  push_arg2
       A74B  div32u
       A74D  mod32u
       A751  div32s
       A753  mod32s
       A77F  long_div_prolog
       A792  long_div_epilog
       A7A2  tst_R16_R19
       A7A7  tst_R24_R27
       A7AC  neg_R24_R27
       A7B5  empy16s
       A7C5  pop_xgsetF0FC
       A7D0  push_xgsetF0FC
       A7D2  push_xgset30FC
       A7D4  push_xgset00FC
       A7D6  push_xgset003C
       A7DB  push_xgset300C
       A7E0  pop_xgset300C
       A7E5  push_xgsetF00C
       A7EC  pop_xgsetF00C
       A7F3  push_xgset303C
       A7FA  pop_xgset303C
       A801  push_xgsetF03C
       A80A  pop_xgsetF03C
       A813  neg32
       A81C  asgnblk
       A834  _EEPROMread_extIO
       A83B  _EEPROMwrite_extIO
       A84A  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0712 =   1810. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  _mod_address
       0100  __data_start
       0101  _dialnorm_counter
       0102  _slot_address
       0103  _pslot_address
       0104  _speaker_mute
       0105  _volume_level
       0106  _SD_ch1_sample_count
       0107  _SD_ch2_sample_count
       0108  _SD_ch3_sample_count
       0109  _SD_ch4_sample_count
       010A  _audio_sync_error_checker
       010C  _audio_sync_error_counter_constant
       010E  _error1
       010F  _sd_clock_phase_error_checker
       0111  _sd_clock_phase_error_counter_constant
       0113  _error2
       0114  _global_reset_error_checker
       0116  _reset_enable
       0117  _error_checker
       0119  _error_counter_constant
       011B  _error0
       011C  _sd_reset_only
       011D  _dip_switch_enabled
       011E  _sd_audio_stable_counter
       011F  _audio_groups_enabled
       0120  _gpi
       0121  _sdi_no_lock_occurred
       0122  _pgpi1_status
       0123  _pgpi2_status
       0124  _pgpo1_active
       0125  _pgpo2_active
       0126  _ad_result
       0128  _ad_flag
       0129  _ad_counter
       012B  _counter
       012C  _data_sync_verified
       012D  _x
       012E  _dashboard_enabled
       012F  _create_message
       0130  _no_more_programs
       0131  _datarate_count
       0132  _program_count
       0133  _sdi_change
       0134  _volume_status_change
       0135  _volume_status_change1
       0136  _volume_status_change2
       0137  _pdialnorm_settings
       0138  _ppcm_delay
       0139  _unity_gain
       013C  _unity_gain_all
       013D  _line_number_MSB
       013E  _line_number_LSB
       013F  _max_programs
       0140  _parameter_change
       0141  _parameter_tx_complete
       0142  _parameter_refresh
       0143  _aes1_lock
       0144  _aes2_lock
       0145  _aes3_lock
       0146  _aes4_lock
       0147  _aes5_lock
       0148  _aes6_lock
       0149  _aes7_lock
       014A  _aes8_lock
       014B  _paes1_lock
       014C  _paes2_lock
       014D  _paes3_lock
       014E  _paes4_lock
       014F  _paes5_lock
       0150  _paes6_lock
       0151  _paes7_lock
       0152  _paes8_lock
       07EA  _destination_address
       07EB  _message_type
       07EC  _message_type_response
       07ED  _length
       07EE  _flags
       07EF  _frame_count
       07F0  _mob_temp
       07F1  _allow_tx
       07F2  _completed_CAN_tx
       07F3  _command_response
       07F4  _start_parameter_dump
       07F5  _time_elasped
       07F9  _timer_constant
       07FD  _canbus_status
       07FE  _canbus_status_page_hold
       07FF  _reboot_device
       0800  _pointer_index
       0801  _interrupt_counter
       0803  _dashboard_initializing
       0804  _tx_interrupt_counter
       0806  _can_data_rx
       0808  _dashboard_index
       0809  _MOB_error_counter
       080B  _dashboard_count
       080C  _rx_pointer_index
       080E  _MOB_buffer_free
       080F  _MOB_error
       0810  _index_mob
       0811  _mob_counter
       0812  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0812   0810 =   2064. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0812  _vertical_sync_counter
       0812  __bss_start
       0813  _vertical_sync_received
       0814  _Emb_Astatus
       0816  _SD_Astatus_clock_phase
       0817  _Dolby_Astatus
       0818  _Audio_sync_flag
       0819  _aes4_chact
       081A  _aes3_chact
       081B  _aes2_chact
       081C  _aes1_chact
       081D  _sd_fifo_full
       081E  _group1_mux_detect
       081F  _gpi2_counter
       0821  _gpi1_counter
       0823  _gpi2_release
       0824  _gpi2_pressed
       0825  _gpi1_release
       0826  _gpi1_pressed
       0827  _gpi2_status
       0828  _gpi1_status
       0829  _gpo2_active
       082A  _gpo1_active
       082B  _sd_audio_stable
       082C  _dip_switches
       082D  _reset_counter
       082F  _pgpi
       0830  _ad_result_lower
       0831  _ad_result_upper
       0832  _altera_buffer_constant
       0834  _ALTERA_BUFFER_in
       09EC  _ALTERA_BUFFER_out
       0BA4  _sdi_format
       0BA5  _psmpte
       0BA6  _smpte
       0BA7  _Response73_Message
       0BB1  _Response71_Message
       0BBB  _Receive73_Message
       0BC5  _Receive71_Message
       0BCF  _Response73
       0BD5  _Response71
       0BDB  _Receive73
       0BE1  _Receive71
       0BE7  _Response57
       0BED  _Response56
       0BF3  _Response55
       0BF9  _Response54
       0BFF  _Response53
       0C05  _Response52
       0C0B  _Response51
       0C11  _Current_Message_Parameter
       0C17  _MenuSet2
       0C1D  _MenuSet1
       0C23  _MenuSet
       0C29  _Menu6OID
       0C2F  _Menu5OID
       0C35  _Menu4OID
       0C3B  _Menu3OID
       0C41  _Menu2OID
       0C47  _Menu1OID
       0C4D  _Menu0OID
       0C53  _ParamOIDS
       0C59  _Current_Message
       0D5D  _pframerate
       0D5E  _pdolbye_config
       0D5F  _plock625
       0D60  _plock525
       0D61  _plock60_5994
       0D62  _plock720
       0D63  _plock1080
       0D64  _pframe_rate_60
       0D65  _pframe_rate_50
       0D66  _phd
       0D67  _psd
       0D68  _pvanc_detected
       0D69  _ploro_slev
       0D71  _ploro_clev
       0D79  _pltrt_slev
       0D81  _pltrt_clev
       0D89  _pdmixmod
       0D91  _pxbsi1e
       0D99  _pdialnorm
       0DA1  _plfeon
       0DA9  _pdsurmod
       0DB1  _pslev
       0DB9  _pclev
       0DC1  _pacmod
       0DC9  _punity_gain
       0DCC  _pvolume_lower
       0DCF  _pvolume_upper
       0DD2  _dashboard_communications
       0DD3  _pcm_delay
       0DD4  _dialnorm_change
       0DD5  _audio_group_detect
       0DD6  _loro_slev
       0DDE  _loro_clev
       0DE6  _ltrt_slev
       0DEE  _ltrt_clev
       0DF6  _dmixmod
       0DFE  _xbsi1e
       0E06  _dialnorm
       0E0E  _lfeon
       0E16  _dsurmod
       0E1E  _slev
       0E26  _clev
       0E2E  _bsmod
       0E36  _acmod
       0E3E  _program_id
       0E46  _segment_id
       0E4E  _pdatarate
       0E56  _datarate
       0E5E  _framerate
       0E5F  _dolbye_config
       0E60  _aes_volume_lower
       0E61  _aes_volume_upper
       0E62  _volume_lower
       0E65  _volume_upper
       0E68  _phd_audio_clock
       0E69  _hd_audio_clock
       0E6A  _aes8_compressed
       0E6B  _aes7_compressed
       0E6C  _aes6_compressed
       0E6D  _aes5_compressed
       0E6E  _aes4_compressed
       0E6F  _aes3_compressed
       0E70  _aes2_compressed
       0E71  _aes1_compressed
       0E72  _aes8_format
       0E73  _aes7_format
       0E74  _aes6_format
       0E75  _aes5_format
       0E76  _aes4_format
       0E77  _aes3_format
       0E78  _aes2_format
       0E79  _aes1_format
       0E7A  _pline_number_LSB
       0E7B  _pline_number_MSB
       0E7C  _vanc_detected
       0E7D  _lock60_5994
       0E7E  _lock625
       0E7F  _lock525
       0E80  _lock720
       0E81  _lock1080
       0E82  _frame_rate_60
       0E83  _frame_rate_50
       0E84  _hd
       0E85  _sd
       0E86  _dialnorm_settings
       0E87  _MOb_buffer
       0F68  _buffer_MOb
       0FFE  _CANPAGE_temp
       0FFF  _dashboard_counter_buffer
       1013  _canbus_status_buffer
       1022  __bss_end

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
Dashboard2.o	[ Dashboard2.c ]
CAN-05.o	[ CAN ]
<library>	[ strlen.s, asave.s, div32.s, emul16s.s, gpop5.s, gpush.s, gpushx.s, gpushz.s, gpusha.s, gpushb.s, lneg.s ]
[ struct.s, eepromrm169.s, eepromwm169.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x3c

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

