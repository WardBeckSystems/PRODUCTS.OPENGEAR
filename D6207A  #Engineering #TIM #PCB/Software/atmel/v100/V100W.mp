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
                             lit   00C0   05C9 =   1481. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       00C0  _crcTable
       00C0  __lit_start
       02C0  _MenuName_Message
       02CE  _MenuName1_Message
       02E0  _MenuName0_Message
       02F0  _Menu1OID_Message
       030A  _Menu2OID_Message
       0318  _Menu3OID_Message
       0324  _Menu4OID_Message
       032E  _MenuSet_Message
       0339  _MenuSet1_Message
       0345  _ParamOIDS_Message
       0365  _ParamName_Message
       0377  _ParamManuName_Message
       038D  _Menu0OID_Message
       039B  _ParamProductName_Message
       03A6  _ParamWebsite_Message
       03BC  _ParameterWebsite_Message
       03D1  _ParameterProduct_Message
       03E6  _ParameterName_Message
       03F8  _ParameterManu_Message
       040E  _ParameterSoftware_Message
       0428  _Parameter24_Message
       0498  _Parameter22_Message
       04F7  _Parameter23_Message
       053F  _Parameter2B_Message
       056A  _Parameter32_Message
       05AB  _Parameter33_Message
       0611  _Parameter3C_Message
       0630  _Parameter3D_Message
       065E  _Parameter3E_Message
       0689  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   0689   015E =    350. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0689  __idata_start
       07E7  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   07E8   5DBA =  23994. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       03F4  __text_start
       03F4  __start
       0416  _exit
       0417  _wait
       041F  _port_init
       0438  _watchdog_init
       043D  _initialization
       0456  _DATA_INITIALIZATION
       045E  _INVERT_DATA
       046A  _MIRROR
       0496  _REFRESH_LEDS
       056E  _PROCESS_AUDIO_INFORMATION
       0585  _READ_DIP_SWITCHES
       058B  _main
       068E  _timer0_init
       069C  _timer0_ovf_isr
       0708  _timer1_init
       072B  _timer1_ovf_isr
       07F5  _can_rx_isr
       0A93  _CANRX
       0B8C  _getMessageCrc
       0BB9  _getMessageCrc1
       0BE6  _CANreset
       0E2E  _CANinit
       0E4E  _MultiFrameMessageTransmission
       109D  _MultiFrameMessageTransmission1
       1288  _CANTX
       138E  _CANTX_BUFFER_CHECK
       13E8  _MOB_ERROR_CHECKER
       140F  _STANDBY_MODE
       1415  _ENABLE_MODE
       1434  _CAN_FUNCTIONS
       144F  _adc_init
       145A  _AD_CONVERTER_RESULT
       1483  _AD_CONVERTER_SETUP
       14B7  _ADDRESS_TABLE
       159B  _EEPROM_initialization
       159F  _SAVE_DATA
       15B0  _READ_BOARD_ISSUE
       15C3  _ALTERA_RESET
       15CD  _write_data
       15DE  _read_data
       15EE  _read_data1
       15FE  _read_data2
       160E  _ALTERA_read_write
       1626  _ALTERA_read
       1642  _ALTERA_read_write_data
       165E  _init_CS8416
       1676  _CS8416_write_ALL
       1687  _CS8416_write1
       1696  _CS8416_write2
       16A5  _CS8416_write_data
       16B6  _CS8416_read1
       16CA  _CS8416_read2
       16DE  _CS8416_read_data
       16EE  _CS8416_READ_LOCK_ALL
       1705  _RESET_CS8416
       1765  _ALTERA_SORT
       182F  _ALTERA_TRANSLATE_UART0
       192B  _PROCESS_AUDIO_FORMAT
       196B  _PARAMETER_UPDATE
       1A0B  _DATA_SETUP
       1CC6  _CAN_TX_TIMER
       215C  _DASHBOARD_RESPONSE_SETUP
       3179  _SAVE_INFORMATION_EEPROM
       3197  _RESTORE_INFORMATION_EEPROM
       31BD  _RESET_DOLBY
       31F9  _DOLBY_DECODER_STATUS
       3204  _RESET_COUNTER
       321C  _DOLBY_CAT552_AUDIO_ERROR_CHECK
       326B  push_xgset300C
       3270  pop_xgset300C
       3275  push_xgsetF00C
       327C  pop_xgsetF00C
       3283  push_xgset303C
       328A  pop_xgset303C
       3291  push_xgsetF03C
       329A  pop_xgsetF03C
       32A3  asgnblk
       32BB  _EEPROMread_extIO
       32C2  _EEPROMwrite_extIO
       32D1  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   015E =    350. bytes (rel,con,ram)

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
       0249  _reset_552
       024A  _Dolby_card_installed
       024B  _Dolby_card_status
       024C  _dolby_counter
       024E  _pDolby_card_installed
       024F  _dialnorm_enable
       0250  _pdialnorm_enable
       0251  _dialnorm_settings
       0252  _prologic_disable
       0253  _downmix_type
       0254  _pdownmix_type
       0255  _reset_enable
       0256  _reset_counter
       0257  _cat_error_counter
       0258  _dolby_audio_cat_error
       0259  _dolby_audio_cat_error_counter
       025B  _dolby_error_check_complete
       025C  _dolby_audio_cat_not_error_counter
       025E  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   025E   0372 =    882. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       025E  __bss_start
       025E  _pgpi2_status
       025F  _gpi2_status
       0260  _pgpi1_status
       0261  _gpi1_status
       0262  _gpi2_counter
       0263  _gpi2_release
       0264  _gpi2_pressed
       0265  _error0
       0266  _gpi2_active
       0267  _gpi1_active
       0268  _dip_switches
       0269  _MOb_buffer
       034A  _CANPAGE_temp
       034B  _dashboard_counter_buffer
       0413  _canbus_status_buffer
       0422  _message_test_buffer
       0486  _ALTERA_BUFFER_in
       04D6  _ALTERA_BUFFER_out
       0526  _ALTERA18
       0527  _ALTERA17
       0528  _ALTERA16
       0529  _ALTERA15
       052A  _ALTERA14
       052B  _ALTERA13
       052C  _ALTERA12
       052D  _ALTERA11
       052E  _ALTERA10
       052F  _ALTERA9
       0530  _ALTERA8
       0531  _ALTERA7
       0532  _ALTERA6
       0533  _ALTERA5
       0534  _ALTERA4
       0535  _ALTERA3
       0536  _ALTERA2
       0537  _ALTERA1
       0538  _Adata
       0539  _Astatus
       053A  _Aformat
       053B  _save_settings
       053C  _audio2
       053D  _audio1
       053E  _aes4_led
       053F  _aes3_led
       0540  _aes2_led
       0541  _aes1_led
       0542  _ParameterWebsite
       0546  _ParamWebsite
       054A  _ParameterName
       054E  _ParamName
       0552  _ParamManuName
       0556  _ParamSoftwareRev
       055A  _ParamBoardRev
       055E  _ParamProductName
       0562  _ParameterManu
       0566  _ParameterSoftware
       056A  _ParameterBoard
       056E  _ParameterProduct
       0572  _MenuName3
       0576  _MenuName2
       057A  _MenuName1
       057E  _MenuName0
       0582  _MenuName
       0586  _MenuSet2
       058A  _MenuSet1
       058E  _MenuSet
       0592  _Menu4OID
       0596  _Menu3OID
       059A  _Menu2OID
       059E  _Menu1OID
       05A2  _Menu0OID
       05A6  _ParamOIDS
       05AA  _Parameter3E
       05AE  _Parameter3D
       05B2  _Parameter3C
       05B6  _Parameter33
       05BA  _Parameter32
       05BE  _Parameter2B
       05C2  _Parameter24
       05C6  _Parameter23
       05CA  _Parameter22
       05CE  _preference_sel
       05CF  _pmode
       05D0  __bss_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   004C =     76. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\iccv7avr715\lib\crtatmega.o	[ crtatmega.s ]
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

