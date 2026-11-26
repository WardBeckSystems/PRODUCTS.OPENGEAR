NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             lit   0094   0C5A =   3162. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0094  __lit_start
       0094  _MenuName_Message
       00A2  _MenuName0_Message
       00B2  _MenuName1_Message
       00C7  _MenuName2_Message
       00D6  _MenuName3_Message
       00E2  _Menu0OID_Message
       00F4  _Menu1OID_Message
       0110  _Menu2OID_Message
       012A  _Menu3OID_Message
       0144  _Menu4OID_Message
       0152  _MenuSet_Message
       015D  _MenuSet1_Message
       0169  _ParamOIDS_Message
       01A5  _ParamProductName_Message
       01B0  _ParamName_Message
       01D4  _ParamManuName_Message
       01EA  _ParamWebsite_Message
       0200  _ParameterWebsite_Message
       0215  _ParameterProduct_Message
       022A  _ParameterName_Message
       023C  _ParameterManu_Message
       0256  _ParameterBoard_Message
       026D  _ParameterSoftware_Message
       0287  _Parameter21_Message
       02B8  _Parameter24_Message
       030C  _Parameter22_Message
       036F  _Parameter23_Message
       03D2  _Parameter25_Message
       0431  _Parameter26_Message
       0490  _Parameter27_Message
       04EF  _Parameter28_Message
       054E  _Parameter29_Message
       05AD  _Parameter2A_Message
       060C  _Parameter2B_Message
       066B  _Parameter2C_Message
       06CA  _Parameter31_Message
       0750  _Response31_Message
       0764  _Parameter32_Message
       0777  _Response32_Message
       07B6  _Parameter33_Message
       08A9  _Parameter34_Message
       08C6  _Parameter35_Message
       08F1  _Parameter3C_Message
       08F2  _Parameter3D_Message
       08F3  _Parameter3E_Message
       08F4  _Parameter31A_Message
       09E8  _Parameter31B_Message
       0A0F  _Parameter31C_Message
       0A2E  _Parameter31D_Message
       0A4C  _Parameter31E_Message
       0A9C  _Parameter31F_Message
       0ABB  _Parameter323_Message
       0AEE  _crcTable
       0CEE  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   0CEE   01DA =    474. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0CEE  __idata_start
       0EC8  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0EC8   896C =  35180. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0764  __start
       0764  __text_start
       0786  _exit
       0787  _wait
       078F  _port_init
       07A9  _watchdog_init
       07AE  _initialization
       07C5  _DATA_INITIALIZATION
       07D0  _INVERT_DATA
       07DC  _MIRROR
       0808  _REFRESH_LEDS
       081C  _main
       0877  _PARAMETER_UPDATE
       094F  _DATA_SETUP
       0E3B  _CAN_TX_TIMER
       14F8  _DASHBOARD_RESPONSE_SETUP
       3871  _adc_init
       387C  _AD_CONVERTER_RESULT
       38A5  _AD_CONVERTER_SETUP
       38D9  _ADDRESS_TABLE
       39BD  _ALTERA_RESET
       39C7  _write_data
       39D8  _read_data
       39E8  _read_data1
       39F8  _read_data2
       3A08  _ALTERA_read_write
       3A35  _ALTERA_read
       3A8B  _ALTERA_read_write_data
       3AA6  _EEPROM_initialization
       3AAA  _SAVE_DATA
       3ABB  _READ_BOARD_ISSUE
       3ACE  _init_SHARC
       3AD0  _SHARC_RESET
       3ADB  _READ_GS1559_STATUS
       3AEC  _PROCESS_SDI_LOCK_STATUS
       3B04  _PROCESS_HD_SD_CONTROL
       3B0C  _GS1559_WRITE
       3B2C  _GS1559_READ
       3B50  _GS1559_READ_REGISTER
       3B7C  _GS1559_WRITE_REGISTER
       3B84  _GS1531_WRITE
       3BA4  _GS1531_READ
       3BC8  _GS1531_READ_REGISTER
       3BD9  _timer0_init
       3BE7  _timer0_ovf_isr
       3C53  _timer1_init
       3C76  _timer1_ovf_isr
       3D40  _can_rx_isr
       3FDF  _CANRX
       40D8  _getMessageCrc
       4105  _getMessageCrc1
       4132  _CANreset
       437A  _CANinit
       439A  _MultiFrameMessageTransmission
       45E9  _MultiFrameMessageTransmission1
       47D4  _MultiFrameMessageReception
       49AF  _CANTX
       4AB5  _CANTX_BUFFER_CHECK
       4B0F  _MOB_ERROR_CHECKER
       4B37  _STANDBY_MODE
       4B3D  _ENABLE_MODE
       4B5C  _CAN_FUNCTIONS
       4B77  asr16
       4B7E  empy16s
       4B8E  pop_xgset30FC
       4B97  pop_xgsetF0FC
       4BA2  push_xgsetF0FC
       4BA4  push_xgset30FC
       4BA6  push_xgset00FC
       4BA8  push_xgset003C
       4BAD  push_xgset300C
       4BB2  pop_xgset300C
       4BB7  push_xgsetF00C
       4BBE  pop_xgsetF00C
       4BC5  push_xgset303C
       4BCC  pop_xgset303C
       4BD3  push_xgsetF03C
       4BDC  pop_xgsetF03C
       4BE5  lsr16
       4BEC  asgnblk
       4C04  _EEPROMread_extIO
       4C0B  _EEPROMwrite_extIO
       4C1A  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   01DA =    474. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  __data_start
       0100  _mod_address
       0101  _slot_address
       0102  _pslot_address
       0103  _Dolby_card_installed
       0104  _error0
       0105  _default_option
       0106  _ParamBoardRev_Message
       0110  _ParamSoftwareRev_Message
       0119  _Response33_Message
       012D  _Receive33_Message
       0141  _Response34_Message
       0155  _Receive34_Message
       0169  _Response35_Message
       017D  _Receive35_Message
       0191  _agc_input_count
       0192  _group_sel1
       0193  _group_sel2
       0194  _cascade
       0195  _aes1_output
       0196  _aes2_output
       0197  _aes3_output
       0198  _aes4_output
       0199  _aes5_output
       019A  _aes6_output
       019B  _aes7_output
       019C  _aes8_output
       019D  _parameter_change
       019E  _parameter_tx_complete
       019F  _parameter_refresh
       01A0  _aes1_lock
       01A1  _aes2_lock
       01A2  _aes3_lock
       01A3  _aes4_lock
       01A4  _aes5_lock
       01A5  _aes6_lock
       01A6  _aes7_lock
       01A7  _aes8_lock
       01A8  _aes_lock1
       01A9  _aes_lock2
       01AA  _aes1_output_trimH
       01AB  _aes2_output_trimH
       01AC  _aes3_output_trimH
       01AD  _aes4_output_trimH
       01AE  _aes5_output_trimH
       01AF  _aes6_output_trimH
       01B0  _aes7_output_trimH
       01B1  _aes8_output_trimH
       01B2  _aes1_output_trimL
       01B3  _aes2_output_trimL
       01B4  _aes3_output_trimL
       01B5  _aes4_output_trimL
       01B6  _aes5_output_trimL
       01B7  _aes6_output_trimL
       01B8  _aes7_output_trimL
       01B9  _aes8_output_trimL
       01BA  _paes1_lock
       01BB  _paes2_lock
       01BC  _paes3_lock
       01BD  _paes4_lock
       01BE  _paes5_lock
       01BF  _paes6_lock
       01C0  _paes7_lock
       01C1  _paes8_lock
       01C2  _paes_lock1
       01C3  _paes_lock2
       01C4  _psdi_format
       01C5  _pgroup_sel1
       01C6  _pgroup_sel2
       01C7  _audio1
       01C8  _audio2
       01C9  _save_settings_output
       01CA  _save_settings_input
       01CB  _save_settings_audio
       01CC  _signal_status_change
       01CD  _aes1_output_agc_enabled
       01CE  _aes2_output_agc_enabled
       01CF  _aes3_output_agc_enabled
       01D0  _aes4_output_agc_enabled
       01D1  _aes5_output_agc_enabled
       01D2  _aes6_output_agc_enabled
       01D3  _aes7_output_agc_enabled
       01D4  _aes8_output_agc_enabled
       01D5  _target1
       01D6  _target2
       01D7  _ratio1
       01D8  _ratio2
       01D9  _range1
       01DA  _range2
       01DB  _peak1
       01DC  _peak2
       01DD  _threshold
       01DE  _OID_check1
       01DF  _OID_check0
       01E0  _frame_tx
       01E1  _board_revision
       01E2  _ad_result
       01E4  _ad_flag
       01E5  _ad_counter
       01E7  _counter
       01E8  _pALTERA13
       01E9  _CD
       01EA  _destination_address
       01EB  _message_type
       01EC  _message_type_response
       01ED  _length
       01EE  _flags
       01EF  _frame_count
       01F0  _mob_temp
       01F1  _allow_tx
       01F2  _completed_CAN_tx
       01F3  _command_response
       01F4  _start_parameter_dump
       01F5  _time_elasped
       01F9  _timer_constant
       01FD  _message_index
       01FE  _MOB_test_buffer
       0262  _MOB_test_index
       0263  _MOB_read_buffer
       02C7  _source_test_index
       02C8  _canbus_status
       02C9  _canbus_status_page_hold
       02CA  _reboot_device
       02CB  _pointer_index
       02CC  _interrupt_counter
       02CE  _dashboard_initializing
       02CF  _tx_interrupt_counter
       02D1  _can_data_rx
       02D3  _dashboard_index
       02D4  _MOB_error_counter
       02D6  _dashboard_count
       02D7  _MOB_buffer_free
       02D8  _MOB_error
       02D9  _rx_pointer_index
       02DA  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   02DA   03D0 =    976. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       02DA  __bss_start
       02DA  _agc_or_leveler
       02DB  _Receive35
       02DF  _Receive34
       02E3  _Receive33
       02E7  _Receive32
       02EB  _Receive31
       02EF  _Response35
       02F3  _Response34
       02F7  _Response33
       02FB  _Response32
       02FF  _Response31
       0303  _ParameterWebsite
       0307  _ParamWebsite
       030B  _ParameterName
       030F  _ParamName
       0313  _ParamManuName
       0317  _ParamSoftwareRev
       031B  _ParamProductName
       031F  _ParameterManu
       0323  _ParameterSoftware
       0327  _ParameterProduct
       032B  _MenuName3
       032F  _MenuName2
       0333  _MenuName1
       0337  _MenuName0
       033B  _MenuName
       033F  _MenuSet2
       0343  _MenuSet1
       0347  _MenuSet
       034B  _Menu4OID
       034F  _Menu3OID
       0353  _Menu2OID
       0357  _Menu1OID
       035B  _Menu0OID
       035F  _ParamOIDS
       0363  _Parameter323
       0367  _Parameter31F
       036B  _Parameter31E
       036F  _Parameter31D
       0373  _Parameter31C
       0377  _Parameter31B
       037B  _Parameter31A
       037F  _Parameter3E
       0383  _Parameter3D
       0387  _Parameter3C
       038B  _Parameter35
       038F  _Parameter34
       0393  _Parameter33
       0397  _Parameter32
       039B  _Parameter31
       039F  _Parameter2C
       03A3  _Parameter2B
       03A7  _Parameter2A
       03AB  _Parameter29
       03AF  _Parameter28
       03B3  _Parameter27
       03B7  _Parameter26
       03BB  _Parameter25
       03BF  _Parameter24
       03C3  _Parameter23
       03C7  _Parameter22
       03CB  _Parameter21
       03CF  _ALTERA19
       03D0  _ALTERA_BUFFER_in
       0420  _ALTERA_BUFFER_out
       0470  _ALTERA18
       0471  _ALTERA17
       0472  _ALTERA16
       0473  _ALTERA15
       0474  _ALTERA14
       0475  _ALTERA13
       0476  _ALTERA12
       0477  _ALTERA11
       0478  _ALTERA10
       0479  _ALTERA9
       047A  _ALTERA8
       047B  _ALTERA7
       047C  _ALTERA6
       047D  _ALTERA5
       047E  _ALTERA4
       047F  _ALTERA3
       0480  _ALTERA2
       0481  _ALTERA1
       0482  _dvb_asi
       0483  _gs1559_locked
       0484  _gs1559_interlace_progressive
       0485  _gs1559_video_standard
       0486  _gs1531_video_standard
       0488  _lock59
       0489  _sdi_format
       048A  _sd_hd
       048B  _smpte
       048C  _rc_byp
       048D  _MOb_buffer
       056E  _CANPAGE_temp
       056F  _dashboard_counter_buffer
       0637  _canbus_status_buffer
       0646  _message_test_buffer
       06AA  __bss_end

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
<library>	[ asr16.s, emul16s.s, gpop4.s, gpop5.s, gpush.s, gpushx.s, gpushz.s, gpusha.s, gpushb.s, lsr16.s, struct.s ]
[ eepromrm169.s, eepromwm169.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

