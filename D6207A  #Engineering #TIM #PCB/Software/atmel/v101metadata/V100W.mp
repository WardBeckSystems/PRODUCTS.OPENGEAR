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
                             lit   00C4   079D =   1949. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       00C4  __lit_start
       00C4  _crcTable
       02C4  _MenuName_Message
       02D2  _MenuName1_Message
       02E4  _MenuName0_Message
       02F4  _MenuNameDolbyE_Message
       0309  _MenuNameDolbyAC3_Message
       0320  _Menu1OID_Message
       032C  _Menu4OID_Message
       0336  _Menu2OID_Message
       0346  _Menu3OID_Message
       0354  _MenuDolbyEOID_Message
       0366  _MenuDolbyAC3OID_Message
       037A  _MenuSet_Message
       0385  _MenuSet1_Message
       0391  _ParamOIDS_Message
       03C3  _ParamName_Message
       03D5  _ParamManuName_Message
       03EB  _Menu0OID_Message
       03F9  _ParamProductName_Message
       0404  _ParamWebsite_Message
       041A  _ParameterWebsite_Message
       042F  _ParameterProduct_Message
       0444  _ParameterName_Message
       0456  _ParameterManu_Message
       046C  _ParameterSoftware_Message
       0486  _Parameter24_Message
       04F6  _Parameter22_Message
       0555  _Parameter23_Message
       059D  _Parameter25_Message
       05C7  _Parameter26_Message
       05E3  _Parameter27_Message
       0622  _Parameter28_Message
       0651  _Parameter29_Message
       067E  _Parameter2A_Message
       069E  _Parameter2B_Message
       06C9  _Parameter2C_Message
       06F6  _Parameter2D_Message
       0725  _Parameter32_Message
       0766  _Parameter33_Message
       07CC  _Parameter3C_Message
       07EB  _Parameter3D_Message
       0819  _Parameter3E_Message
       0844  _Parameter36_Message
       0861  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   0861   0160 =    352. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0861  __idata_start
       09C1  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   09C2   7148 =  29000. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       04E1  __text_start
       04E1  __start
       0503  _exit
       0504  _wait
       050C  _port_init
       0525  _watchdog_init
       052A  _initialization
       0543  _DATA_INITIALIZATION
       054B  _INVERT_DATA
       0557  _MIRROR
       0583  _REFRESH_LEDS
       065B  _PROCESS_AUDIO_INFORMATION
       0672  _READ_DIP_SWITCHES
       0678  _main
       0783  _timer0_init
       0791  _timer0_ovf_isr
       07FD  _timer1_init
       0820  _timer1_ovf_isr
       08EA  _can_rx_isr
       0B88  _CANRX
       0C81  _getMessageCrc
       0CAE  _getMessageCrc1
       0CDB  _CANreset
       0F23  _CAN_setup
       0F27  _CANinit
       0F45  _MultiFrameMessageTransmission
       1194  _MultiFrameMessageTransmission1
       137F  _CANTX
       1485  _CANTX_BUFFER_CHECK
       14DF  _MOB_ERROR_CHECKER
       1506  _STANDBY_MODE
       150C  _ENABLE_MODE
       152B  _CAN_FUNCTIONS
       1546  _adc_init
       1551  _AD_CONVERTER_RESULT
       1584  _AD_CONVERTER_SETUP
       15B1  _ADDRESS_TABLE
       1695  _EEPROM_initialization
       1699  _SAVE_DATA
       16AA  _READ_BOARD_ISSUE
       16BD  _ALTERA_RESET
       16C7  _write_data
       16D8  _read_data
       16E8  _read_data1
       16F8  _read_data2
       1708  _ALTERA_read_write
       1720  _ALTERA_read
       173C  _ALTERA_read_write_data
       1758  _init_CS8416
       1770  _CS8416_write_ALL
       1781  _CS8416_write1
       1790  _CS8416_write2
       179F  _CS8416_write_data
       17B0  _CS8416_read1
       17C4  _CS8416_read2
       17D8  _CS8416_read_data
       17E8  _CS8416_READ_LOCK_ALL
       17FF  _RESET_CS8416
       185F  _ALTERA_SORT
       1929  _ALTERA_TRANSLATE_UART0
       1A25  _PROCESS_AUDIO_FORMAT
       1A65  _PARAMETER_UPDATE
       1B37  _DATA_SETUP
       1F1D  _CAN_TX_TIMER
       2466  _DASHBOARD_RESPONSE_SETUP
       3C2D  _SAVE_INFORMATION_EEPROM
       3C4B  _RESTORE_INFORMATION_EEPROM
       3C71  _RESET_DOLBY
       3CAD  _DOLBY_DECODER_STATUS
       3CB8  _RESET_COUNTER
       3CD0  _DOLBY_CAT552_AUDIO_ERROR_CHECK
       3D1F  push_xgset300C
       3D24  pop_xgset300C
       3D29  push_xgsetF00C
       3D30  pop_xgsetF00C
       3D37  push_xgset303C
       3D3E  pop_xgset303C
       3D45  push_xgsetF03C
       3D4E  pop_xgsetF03C
       3D57  asgnblk
       3D6F  _EEPROMread_extIO
       3D76  _EEPROMwrite_extIO
       3D85  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0160 =    352. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  __data_start
       0100  _no_lock_counter
       0102  _audio_leds_on
       0103  _metadata_counter
       0105  _format_alternate
       0106  _mod_address
       0107  _slot_address
       0108  _pslot_address
       0109  _default_option
       010A  _destination_address
       010B  _message_type
       010C  _message_type_response
       010D  _length
       010E  _flags
       010F  _frame_count
       0110  _mob_temp
       0111  _allow_tx
       0112  _completed_CAN_tx
       0113  _command_response
       0114  _start_parameter_dump
       0115  _time_elasped
       0119  _timer_constant
       011D  _message_index
       011E  _MOB_test_buffer
       0182  _MOB_test_index
       0183  _MOB_read_buffer
       01E7  _source_test_index
       01E8  _canbus_status
       01E9  _canbus_status_page_hold
       01EA  _reboot_device
       01EB  _pointer_index
       01EC  _interrupt_counter
       01EE  _dashboard_initializing
       01EF  _tx_interrupt_counter
       01F1  _can_data_rx
       01F3  _dashboard_index
       01F4  _MOB_error_counter
       01F6  _dashboard_count
       01F7  _MOB_buffer_free
       01F8  _MOB_error
       01F9  _ad_result
       01FB  _ad_flag
       01FC  _ad_counter
       01FE  _counter
       01FF  _pALTERA13
       0200  _lock_status
       0201  _lock_counter
       0203  _dip_switch_enabled
       0204  _group_sel1
       0205  _group_sel2
       0206  _cascade
       0207  _aes1_output
       0208  _aes2_output
       0209  _aes3_output
       020A  _aes4_output
       020B  _aes5_output
       020C  _aes6_output
       020D  _aes7_output
       020E  _aes8_output
       020F  _parameter_change
       0210  _parameter_tx_complete
       0211  _parameter_refresh
       0212  _sdi_format
       0213  _aes1_lock
       0214  _aes2_lock
       0215  _aes3_lock
       0216  _aes4_lock
       0217  _aes5_lock
       0218  _aes6_lock
       0219  _aes7_lock
       021A  _aes8_lock
       021B  _paes1_lock
       021C  _paes2_lock
       021D  _paes3_lock
       021E  _paes4_lock
       021F  _paes5_lock
       0220  _paes6_lock
       0221  _paes7_lock
       0222  _paes8_lock
       0223  _psdi_format
       0224  _pgroup_sel1
       0225  _pgroup_sel2
       0226  _signal_status_change
       0227  _bypass4
       0228  _bypass3
       0229  _bypass2
       022A  _bypass1
       022B  _altera_aes4_input
       022C  _altera_aes3_input_MSB
       022D  _altera_aes3_input_LSB
       022E  _altera_aes2_input
       022F  _altera_aes1_input
       0230  _altera_audio_input
       0231  _altera_reference_input
       0232  _error_checker
       0234  _error_counter_constant
       0236  _AUDIO1
       0237  _AUDIO2
       0238  _compressed_set
       0239  _compressed_set2
       023A  _DD_located
       023B  _E_located
       023C  _board_revision
       023D  _dashboard_enabled
       023E  _ParamSoftwareRev_Message
       0247  _mode
       0248  _reference_sel
       0249  _send_dolby_e_menu_change
       024A  _send_dolby_ac3_menu_change
       024B  _reset_552
       024C  _Dolby_card_installed
       024D  _Dolby_card_status
       024E  _dolby_counter
       0250  _pDolby_card_installed
       0251  _dialnorm_enable
       0252  _pdialnorm_enable
       0253  _dialnorm_settings
       0254  _prologic_disable
       0255  _downmix_type
       0256  _pdownmix_type
       0257  _reset_enable
       0258  _reset_counter
       0259  _cat_error_counter
       025A  _dolby_audio_cat_error
       025B  _dolby_audio_cat_error_counter
       025D  _dolby_error_check_complete
       025E  _dolby_audio_cat_not_error_counter
       0260  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0260   03AA =    938. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0260  _pgpi2_status
       0260  __bss_start
       0261  _gpi2_status
       0262  _pgpi1_status
       0263  _gpi1_status
       0264  _gpi2_counter
       0265  _gpi2_release
       0266  _gpi2_pressed
       0267  _error0
       0268  _gpi2_active
       0269  _gpi1_active
       026A  _dip_switches
       026B  _MOb_buffer
       034C  _CANPAGE_temp
       034D  _dashboard_counter_buffer
       0415  _canbus_status_buffer
       0424  _message_test_buffer
       0488  _ad_result_lower
       0489  _ad_result_upper
       048A  _ALTERA_BUFFER_in
       04DA  _ALTERA_BUFFER_out
       052A  _ALTERA18
       052B  _ALTERA17
       052C  _ALTERA16
       052D  _ALTERA15
       052E  _ALTERA14
       052F  _ALTERA13
       0530  _ALTERA12
       0531  _ALTERA11
       0532  _ALTERA10
       0533  _ALTERA9
       0534  _ALTERA8
       0535  _ALTERA7
       0536  _ALTERA6
       0537  _ALTERA5
       0538  _ALTERA4
       0539  _ALTERA3
       053A  _ALTERA2
       053B  _ALTERA1
       053C  _Adata
       053D  _Astatus
       053E  _Aformat
       053F  _save_settings
       0540  _audio2
       0541  _audio1
       0542  _aes4_led
       0543  _aes3_led
       0544  _aes2_led
       0545  _aes1_led
       0546  _ParameterWebsite
       054A  _ParamWebsite
       054E  _ParameterName
       0552  _ParamName
       0556  _ParamManuName
       055A  _ParamSoftwareRev
       055E  _ParamBoardRev
       0562  _ParamProductName
       0566  _ParameterManu
       056A  _ParameterSoftware
       056E  _ParameterBoard
       0572  _ParameterProduct
       0576  _MenuNameDolbyAC3
       057A  _MenuNameDolbyE
       057E  _MenuName3
       0582  _MenuName2
       0586  _MenuName1
       058A  _MenuName0
       058E  _MenuName
       0592  _MenuSet2
       0596  _MenuSet1
       059A  _MenuSet
       059E  _MenuDolbyAC3OID
       05A2  _MenuDolbyEOID
       05A6  _Menu4OID
       05AA  _Menu3OID
       05AE  _Menu2OID
       05B2  _Menu1OID
       05B6  _Menu0OID
       05BA  _ParamOIDS
       05BE  _Parameter3E
       05C2  _Parameter3D
       05C6  _Parameter3C
       05CA  _Parameter33
       05CE  _Parameter32
       05D2  _Parameter36
       05D6  _Parameter2D
       05DA  _Parameter2C
       05DE  _Parameter2A
       05E2  _Parameter29
       05E6  _Parameter2B
       05EA  _Parameter28
       05EE  _Parameter27
       05F2  _Parameter26
       05F6  _Parameter25
       05FA  _Parameter24
       05FE  _Parameter23
       0602  _Parameter22
       0606  _ad_result_lower_dashboard
       0607  _ad_result_upper_dashboard
       0608  _preference_sel
       0609  _pmode
       060A  __bss_end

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

