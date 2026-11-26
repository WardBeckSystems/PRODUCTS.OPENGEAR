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
                             lit   00C4   0A36 =   2614. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       00C4  _crcTable
       00C4  __lit_start
       02C4  _MenuName_Message
       02D2  _MenuName1_Message
       02E4  _MenuName0_Message
       02F4  _MenuNameDolbyE_Message
       0309  _MenuNameDolbyAC3_Message
       0320  _Menu1OID_Message
       032C  _Menu2OID_Message
       033E  _Menu3OID_Message
       034E  _MenuDolbyEOID_Message
       0360  _MenuDolbyAC3OID_Message
       0374  _MenuSet_Message
       037F  _MenuSet1_Message
       038B  _ParamOIDS_Message
       03BF  _ParamName_Message
       03D1  _ParamManuName_Message
       03E7  _Menu0OID_Message
       03F5  _ParamProductName_Message
       0400  _ParamWebsite_Message
       0416  _ParameterWebsite_Message
       042B  _ParameterProduct_Message
       0440  _ParameterName_Message
       0452  _ParameterManu_Message
       0468  _ParameterSoftware_Message
       0482  _Parameter24A_Message
       0554  _Parameter24B_Message
       058B  _Parameter22A_Message
       05EA  _Parameter22B_Message
       0644  _Parameter23A_Message
       0688  _Parameter23B_Message
       06E9  _Parameter25_Message
       0713  _Parameter26_Message
       072F  _Parameter27_Message
       076E  _Parameter28_Message
       079D  _Parameter29_Message
       07CA  _Parameter2A_Message
       07EA  _Parameter2B_Message
       0841  _Parameter2C_Message
       086E  _Parameter2D_Message
       089D  _Parameter31_Message
       08CC  _Parameter32_Message
       09A6  _Parameter33A_Message
       0A0B  _Parameter33B_Message
       0A65  _Parameter3C_Message
       0A84  _Parameter3D_Message
       0AB2  _Parameter3E_Message
       0ADD  _Parameter36_Message
       0AFA  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   0AFA   019F =    415. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0AFA  __idata_start
       0C99  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0C9A   8228 =  33320. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       064D  __text_start
       064D  __start
       066F  _exit
       0670  _wait
       0678  _port_init
       0691  _watchdog_init
       0696  _initialization
       06AF  _DATA_INITIALIZATION
       06B7  _INVERT_DATA
       06C3  _MIRROR
       06EF  _REFRESH_LEDS
       07CF  _PROCESS_AUDIO_INFORMATION
       07E6  _READ_DIP_SWITCHES
       07EC  _main
       0909  _timer0_init
       0917  _timer0_ovf_isr
       0983  _timer1_init
       09A6  _timer1_ovf_isr
       0A70  _can_rx_isr
       0D0E  _CANRX
       0E07  _getMessageCrc
       0E34  _getMessageCrc1
       0E61  _CANreset
       10A9  _CAN_setup
       10AD  _CANinit
       10CB  _MultiFrameMessageTransmission
       131A  _MultiFrameMessageTransmission1
       1505  _CANTX
       160B  _CANTX_BUFFER_CHECK
       1665  _MOB_ERROR_CHECKER
       168C  _STANDBY_MODE
       1692  _ENABLE_MODE
       16B1  _CAN_FUNCTIONS
       16CC  _adc_init
       16D7  _AD_CONVERTER_RESULT
       170A  _AD_CONVERTER_SETUP
       1737  _ADDRESS_TABLE
       181B  _EEPROM_initialization
       181F  _SAVE_DATA
       1830  _READ_BOARD_ISSUE
       1843  _ALTERA_RESET
       184D  _write_data
       185E  _read_data
       186E  _read_data1
       187E  _read_data2
       188E  _ALTERA_read_write
       18A6  _ALTERA_read
       18C2  _ALTERA_read_write_data
       18DE  _init_CS8416
       18F6  _CS8416_write_ALL
       1907  _CS8416_write1
       1916  _CS8416_write2
       1925  _CS8416_write_data
       1936  _CS8416_read1
       194A  _CS8416_read2
       195E  _CS8416_read_data
       196E  _CS8416_READ_LOCK_ALL
       1985  _RESET_CS8416
       19E5  _ALTERA_SORT
       1AB4  _ALTERA_TRANSLATE_UART0
       1C3B  _PROCESS_AUDIO_FORMAT
       1C7B  _PARAMETER_UPDATE
       1DF7  _DATA_SETUP
       2238  _CAN_TX_TIMER
       2A3D  _DASHBOARD_RESPONSE_SETUP
       45FC  _SAVE_INFORMATION_EEPROM
       4620  _RESTORE_INFORMATION_EEPROM
       464D  _RESET_DOLBY
       4689  _DOLBY_DECODER_STATUS
       4694  _RESET_COUNTER
       46AC  _DOLBY_CAT552_AUDIO_ERROR_CHECK
       46FB  push_xgset300C
       4700  pop_xgset300C
       4705  push_xgsetF00C
       470C  pop_xgsetF00C
       4713  push_xgset303C
       471A  pop_xgset303C
       4721  push_xgsetF03C
       472A  pop_xgsetF03C
       4733  asgnblk
       474B  _EEPROMread_extIO
       4752  _EEPROMwrite_extIO
       4761  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   019F =    415. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  _no_lock_counter
       0100  __data_start
       0102  _audio_leds_on
       0103  _metadata_counter
       0105  _format_alternate
       0106  _mod_address
       0107  _slot_address
       0108  _pslot_address
       0109  _default_option
       0146  _destination_address
       0147  _message_type
       0148  _message_type_response
       0149  _length
       014A  _flags
       014B  _frame_count
       014C  _mob_temp
       014D  _allow_tx
       014E  _completed_CAN_tx
       014F  _command_response
       0150  _start_parameter_dump
       0151  _time_elasped
       0155  _timer_constant
       0159  _message_index
       015A  _MOB_test_buffer
       01BE  _MOB_test_index
       01BF  _MOB_read_buffer
       0223  _source_test_index
       0224  _canbus_status
       0225  _canbus_status_page_hold
       0226  _reboot_device
       0227  _pointer_index
       0228  _interrupt_counter
       022A  _dashboard_initializing
       022B  _tx_interrupt_counter
       022D  _can_data_rx
       022F  _dashboard_index
       0230  _MOB_error_counter
       0232  _dashboard_count
       0233  _MOB_buffer_free
       0234  _MOB_error
       0235  _ad_result
       0237  _ad_flag
       0238  _ad_counter
       023A  _counter
       023B  _pALTERA13
       023C  _lock_status
       023D  _lock_counter
       023F  _dip_switch_enabled
       0240  _group_sel1
       0241  _group_sel2
       0242  _cascade
       0243  _aes1_output
       0244  _aes2_output
       0245  _aes3_output
       0246  _aes4_output
       0247  _aes5_output
       0248  _aes6_output
       0249  _aes7_output
       024A  _aes8_output
       024B  _active
       024C  _external_secondary_audio
       024D  _parameter_change
       024E  _parameter_tx_complete
       024F  _parameter_refresh
       0250  _sdi_format
       0251  _aes1_lock
       0252  _aes2_lock
       0253  _aes3_lock
       0254  _aes4_lock
       0255  _aes5_lock
       0256  _aes6_lock
       0257  _aes7_lock
       0258  _aes8_lock
       0259  _paes1_lock
       025A  _paes2_lock
       025B  _paes3_lock
       025C  _paes4_lock
       025D  _paes5_lock
       025E  _paes6_lock
       025F  _paes7_lock
       0260  _paes8_lock
       0261  _psdi_format
       0262  _pgroup_sel1
       0263  _pgroup_sel2
       0264  _signal_status_change
       0265  _bypass4
       0266  _bypass3
       0267  _bypass2
       0268  _bypass1
       0269  _altera_aes4_input
       026A  _altera_aes3_input_MSB
       026B  _altera_aes3_input_LSB
       026C  _altera_aes2_input
       026D  _altera_aes1_input
       026E  _altera_audio_input
       026F  _altera_reference_input
       0270  _error_checker
       0272  _error_counter_constant
       0274  _AUDIO1
       0275  _AUDIO2
       0276  _compressed_set
       0277  _compressed_set2
       0278  _DD_located
       0279  _E_located
       027A  _board_revision
       027B  _dashboard_enabled
       027C  _ParamSoftwareRev_Message
       0285  _mode
       0286  _main_audio_sel
       0287  _reference_sel
       0288  _send_dolby_e_menu_change
       0289  _send_dolby_ac3_menu_change
       028A  _reset_552
       028B  _Dolby_card_installed
       028C  _Dolby_card_status
       028D  _dolby_counter
       028F  _pDolby_card_installed
       0290  _dialnorm_enable
       0291  _pdialnorm_enable
       0292  _dialnorm_settings
       0293  _prologic_disable
       0294  _downmix_type
       0295  _pdownmix_type
       0296  _reset_enable
       0297  _reset_counter
       0298  _cat_error_counter
       0299  _dolby_audio_cat_error
       029A  _dolby_audio_cat_error_counter
       029C  _dolby_error_check_complete
       029D  _dolby_audio_cat_not_error_counter
       029F  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   029F   03C2 =    962. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       029F  _pgpi2_status
       029F  __bss_start
       02A0  _gpi2_status
       02A1  _pgpi1_status
       02A2  _gpi1_status
       02A3  _gpi2_counter
       02A4  _gpi2_release
       02A5  _gpi2_pressed
       02A6  _error0
       02A7  _gpi2_active
       02A8  _gpi1_active
       02A9  _dip_switches
       02AA  _MOb_buffer
       038B  _CANPAGE_temp
       038C  _dashboard_counter_buffer
       0454  _canbus_status_buffer
       0463  _message_test_buffer
       04C7  _ad_result_lower
       04C8  _ad_result_upper
       04C9  _ALTERA_BUFFER_in
       0519  _ALTERA_BUFFER_out
       0569  _ALTERA18
       056A  _ALTERA17
       056B  _ALTERA16
       056C  _ALTERA15
       056D  _ALTERA14
       056E  _ALTERA13
       056F  _ALTERA12
       0570  _ALTERA11
       0571  _ALTERA10
       0572  _ALTERA9
       0573  _ALTERA8
       0574  _ALTERA7
       0575  _ALTERA6
       0576  _ALTERA5
       0577  _ALTERA4
       0578  _ALTERA3
       0579  _ALTERA2
       057A  _ALTERA1
       057B  _Adata
       057C  _Astatus
       057D  _Aformat
       057E  _pactive
       057F  _save_settings
       0580  _audio2
       0581  _audio1
       0582  _aes4_led
       0583  _aes3_led
       0584  _aes2_led
       0585  _aes1_led
       0586  _ParameterWebsite
       058A  _ParamWebsite
       058E  _ParameterName
       0592  _ParamName
       0596  _ParamManuName
       059A  _ParamSoftwareRev
       059E  _ParamBoardRev
       05A2  _ParamProductName
       05A6  _ParameterManu
       05AA  _ParameterSoftware
       05AE  _ParameterBoard
       05B2  _ParameterProduct
       05B6  _MenuNameDolbyAC3
       05BA  _MenuNameDolbyE
       05BE  _MenuName3
       05C2  _MenuName2
       05C6  _MenuName1
       05CA  _MenuName0
       05CE  _MenuName
       05D2  _MenuSet
       05D6  _MenuSet2
       05DA  _MenuSet1
       05DE  _MenuDolbyAC3OID
       05E2  _MenuDolbyEOID
       05E6  _Menu3OID
       05EA  _Menu2OID
       05EE  _Menu1OID
       05F2  _Menu0OID
       05F6  _ParamOIDS
       05FA  _Parameter3E
       05FE  _Parameter3D
       0602  _Parameter3C
       0606  _Parameter33B
       060A  _Parameter33A
       060E  _Parameter32
       0612  _Parameter31
       0616  _Parameter2D
       061A  _Parameter2C
       061E  _Parameter2A
       0622  _Parameter29
       0626  _Parameter27
       062A  _Parameter26
       062E  _Parameter25
       0632  _Parameter28
       0636  _Parameter23B
       063A  _Parameter36
       063E  _Parameter2B
       0642  _Parameter24B
       0646  _Parameter24A
       064A  _Parameter23A
       064E  _Parameter22B
       0652  _Parameter22A
       0656  _descriptor_change2
       0657  _descriptor_change
       0658  _descriptor_change3
       0659  _menu_change
       065A  _ad_result_lower_dashboard
       065B  _ad_result_upper_dashboard
       065C  _pmain_audio_sel
       065D  _pauto_swap
       065E  _auto_swap
       065F  _preference_sel
       0660  _pmode
       0661  __bss_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   004C =     76. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\iccv7avr\lib\crtatmega.o	[ crtatmega.s ]
v100w.o	[ v100w.c ]
CAN.o	[ CAN.c ]
ADC.o	[ ADC.c ]
eeprom.o	[ eeprom.c ]
altera.o	[ altera.c ]
cs84xx.o	[ cs84xx.c ]
D6207A.o	[ D6207A.c ]
Dashboard.o	[ Dashboard.c ]
dolby.o	[ dolby.c ]
<library>	[ gpushx.s, gpushz.s, gpusha.s, gpushb.s, struct.s, eepromrm169.s, eepromwm169.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

