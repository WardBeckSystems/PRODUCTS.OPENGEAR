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
                           idata   0CEE   0115 =    277. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0CEE  __idata_start
       0E03  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0E04   96C6 =  38598. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0702  __start
       0702  __text_start
       0724  _exit
       0725  _wait
       072D  _port_init
       0747  _watchdog_init
       074C  _initialization
       0763  _DATA_INITIALIZATION
       076E  _INVERT_DATA
       077A  _MIRROR
       07A6  _REFRESH_LEDS
       07BA  _main
       0815  _PARAMETER_UPDATE
       08ED  _DATA_SETUP
       0DD9  _CAN_TX_TIMER
       1496  _DASHBOARD_RESPONSE_SETUP
       380F  _adc_init
       381A  _AD_CONVERTER_RESULT
       3843  _AD_CONVERTER_SETUP
       3877  _ADDRESS_TABLE
       395B  _ALTERA_RESET
       3965  _write_data
       3976  _read_data
       3986  _read_data1
       3996  _read_data2
       39A6  _ALTERA_read_write
       39D3  _ALTERA_read
       3A29  _ALTERA_read_write_data
       3A44  _EEPROM_initialization
       3A48  _SAVE_DATA
       3A59  _READ_BOARD_ISSUE
       3A6C  _init_SHARC
       3A6E  _SHARC_RESET
       3A79  _READ_GS1559_STATUS
       3A8A  _PROCESS_SDI_LOCK_STATUS
       3AA2  _PROCESS_HD_SD_CONTROL
       3AAA  _GS1559_WRITE
       3ACA  _GS1559_READ
       3AEE  _GS1559_READ_REGISTER
       3B1A  _GS1559_WRITE_REGISTER
       3B22  _GS1531_WRITE
       3B42  _GS1531_READ
       3B66  _GS1531_READ_REGISTER
       3B77  _timer0_init
       3B85  _timer0_ovf_isr
       3BF5  _timer1_init
       3C18  _timer1_ovf_isr
       3CE2  _can_rx_isr
       3F25  _CANRX
       4025  _CANRX_buffer
       413F  _getMessageCrc
       416C  _getMessageCrc1
       4199  _CANreset
       45D5  _Upgrade_CANreset
       4981  _CANinit
       49A3  _MultiFrameMessageTransmission
       4BF2  _MultiFrameMessageTransmission1
       4DDD  _MultiFrameMessageReception
       5016  _CANTX
       5109  _CANTX_BUFFER_CHECK
       5163  _MOB_ERROR_CHECKER
       518A  _STANDBY_MODE
       5190  _ENABLE_MODE
       51AF  _CAN_FUNCTIONS
       51CB  push_arg4
       51CD  push_arg2
       51D0  asr16
       51D7  empy16s
       51E7  pop_xgset30FC
       51F0  pop_xgsetF0FC
       51FB  push_xgsetF0FC
       51FD  push_xgset30FC
       51FF  push_xgset00FC
       5201  push_xgset003C
       5206  push_xgset300C
       520B  pop_xgset300C
       5210  push_xgset303C
       5217  pop_xgset303C
       521E  push_xgsetF03C
       5227  pop_xgsetF03C
       5230  lsr16
       5237  asgnblk
       524F  _EEPROMread_extIO
       5256  _EEPROMwrite_extIO
       5265  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0115 =    277. bytes (rel,con,ram)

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
       01FE  _flag_index
       01FF  _canbus_status
       0200  _canbus_status_page_hold
       0201  _reboot_device
       0202  _pointer_index
       0203  _interrupt_counter
       0205  _dashboard_initializing
       0206  _tx_interrupt_counter
       0208  _can_data_rx
       020A  _dashboard_index
       020B  _MOB_error_counter
       020D  _dashboard_count
       020E  _index_mob
       020F  _mob_counter
       0210  _MOB_buffer_free
       0211  _MOB_error
       0212  _Last_Fragmented_Frame_MOB_Number
       0213  _rx_pointer_index
       0215  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0215   0B96 =   2966. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0215  __bss_start
       0215  _agc_or_leveler
       0216  _Receive35
       021D  _Receive34
       0224  _Receive33
       022B  _Receive32
       0232  _Receive31
       0239  _Response35
       0240  _Response34
       0247  _Response33
       024E  _Response32
       0255  _Response31
       025C  _ParameterWebsite
       0263  _ParamWebsite
       026A  _ParameterName
       0271  _ParamName
       0278  _ParamManuName
       027F  _ParamSoftwareRev
       0286  _ParamProductName
       028D  _ParameterManu
       0294  _ParameterSoftware
       029B  _ParameterProduct
       02A2  _MenuName3
       02A9  _MenuName2
       02B0  _MenuName1
       02B7  _MenuName0
       02BE  _MenuName
       02C5  _MenuSet2
       02CC  _MenuSet1
       02D3  _MenuSet
       02DA  _Menu4OID
       02E1  _Menu3OID
       02E8  _Menu2OID
       02EF  _Menu1OID
       02F6  _Menu0OID
       02FD  _ParamOIDS
       0304  _Parameter323
       030B  _Parameter31F
       0312  _Parameter31E
       0319  _Parameter31D
       0320  _Parameter31C
       0327  _Parameter31B
       032E  _Parameter31A
       0335  _Parameter3E
       033C  _Parameter3D
       0343  _Parameter3C
       034A  _Parameter35
       0351  _Parameter34
       0358  _Parameter33
       035F  _Parameter32
       0366  _Parameter31
       036D  _Parameter2C
       0374  _Parameter2B
       037B  _Parameter2A
       0382  _Parameter29
       0389  _Parameter28
       0390  _Parameter27
       0397  _Parameter26
       039E  _Parameter25
       03A5  _Parameter24
       03AC  _Parameter23
       03B3  _Parameter22
       03BA  _Parameter21
       03C1  _ALTERA19
       03C2  _ALTERA_BUFFER_in
       0412  _ALTERA_BUFFER_out
       0462  _ALTERA18
       0463  _ALTERA17
       0464  _ALTERA16
       0465  _ALTERA15
       0466  _ALTERA14
       0467  _ALTERA13
       0468  _ALTERA12
       0469  _ALTERA11
       046A  _ALTERA10
       046B  _ALTERA9
       046C  _ALTERA8
       046D  _ALTERA7
       046E  _ALTERA6
       046F  _ALTERA5
       0470  _ALTERA4
       0471  _ALTERA3
       0472  _ALTERA2
       0473  _ALTERA1
       0474  _dvb_asi
       0475  _gs1559_locked
       0476  _gs1559_interlace_progressive
       0477  _gs1559_video_standard
       0478  _gs1531_video_standard
       047A  _lock59
       047B  _sdi_format
       047C  _sd_hd
       047D  _smpte
       047E  _rc_byp
       047F  _Data
       0486  _MOb_buffer
       0567  _CANPAGE_temp
       0568  _dashboard_counter_buffer
       0630  _canbus_status_buffer
       063F  _buffer_MOb
       0C1B  _message_test_buffer
       0DAB  __bss_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   004C =     76. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\iccv7avr715\lib\crtatmega.o	[ crtatmega.s ]
v100w.o	[ v100w.c ]
M6205A.o	[ M6205A.c ]
ADC.o	[ ADC.c ]
altera.o	[ altera.c ]
eeprom.o	[ eeprom.c ]
sharc.o	[ sharc.c ]
gennum.o	[ gennum.c ]
CAN.o	[ CAN.c ]
<library>	[ asave.s, asr16.s, emul16s.s, gpop4.s, gpop5.s, gpush.s, gpushx.s, gpusha.s, gpushb.s, lsr16.s, struct.s ]
[ eepromrm169.s, eepromwm169.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

