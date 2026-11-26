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
                             lit   00C0   0881 =   2177. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       00C0  __lit_start
       00C0  _crcTable
       02C0  _MenuName_Message
       02CE  _MenuName1_Message
       02E0  _MenuName0_Message
       02F0  _Menu1OID_Message
       030A  _Menu2OID_Message
       031A  _Menu3OID_Message
       0328  _MenuSet_Message
       0333  _MenuSet1_Message
       033F  _ParamOIDS_Message
       0363  _ParamName_Message
       0375  _ParamManuName_Message
       038B  _Menu0OID_Message
       0399  _ParamProductName_Message
       03A4  _ParamWebsite_Message
       03BA  _ParameterWebsite_Message
       03CF  _ParameterProduct_Message
       03E4  _ParameterName_Message
       03F6  _ParameterManu_Message
       040C  _ParameterSoftware_Message
       0426  _Parameter24A_Message
       04F8  _Parameter24B_Message
       052F  _Parameter22A_Message
       058E  _Parameter22B_Message
       05E8  _Parameter23A_Message
       062C  _Parameter23B_Message
       068D  _Parameter2B_Message
       06E4  _Parameter31_Message
       0713  _Parameter32_Message
       07ED  _Parameter33A_Message
       0852  _Parameter33B_Message
       08AC  _Parameter3C_Message
       08CB  _Parameter3D_Message
       08F9  _Parameter3E_Message
       0924  _Parameter36_Message
       0941  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   0941   0161 =    353. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0941  __idata_start
       0AA2  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0AA2   7030 =  28720. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0551  __start
       0551  __text_start
       0573  _exit
       0574  _wait
       057C  _port_init
       0595  _watchdog_init
       059A  _initialization
       05B3  _DATA_INITIALIZATION
       05BB  _INVERT_DATA
       05C7  _MIRROR
       05F3  _REFRESH_LEDS
       06DB  _PROCESS_AUDIO_INFORMATION
       06F2  _READ_DIP_SWITCHES
       06F8  _main
       081A  _timer0_init
       0828  _timer0_ovf_isr
       0894  _timer1_init
       08B7  _timer1_ovf_isr
       0981  _can_rx_isr
       0C1F  _CANRX
       0D18  _getMessageCrc
       0D45  _getMessageCrc1
       0D72  _CANreset
       0FBA  _CAN_setup
       0FBE  _CANinit
       0FDC  _MultiFrameMessageTransmission
       122B  _MultiFrameMessageTransmission1
       1416  _CANTX
       151C  _CANTX_BUFFER_CHECK
       1576  _MOB_ERROR_CHECKER
       159D  _STANDBY_MODE
       15A3  _ENABLE_MODE
       15C2  _CAN_FUNCTIONS
       15DD  _adc_init
       15E8  _AD_CONVERTER_RESULT
       161B  _AD_CONVERTER_SETUP
       1648  _ADDRESS_TABLE
       172C  _EEPROM_initialization
       1730  _SAVE_DATA
       1742  _READ_BOARD_ISSUE
       1757  _ALTERA_RESET
       1761  _write_data
       1772  _read_data
       1782  _read_data1
       1792  _read_data2
       17A2  _ALTERA_read_write
       17BA  _ALTERA_read
       17D6  _ALTERA_read_write_data
       17F2  _init_CS8416
       180A  _CS8416_write_ALL
       181B  _CS8416_write1
       182A  _CS8416_write2
       1839  _CS8416_write_data
       184A  _CS8416_read1
       185E  _CS8416_read2
       1872  _CS8416_read_data
       1882  _CS8416_READ_LOCK_ALL
       1899  _RESET_CS8416
       18F9  _ALTERA_SORT
       19C8  _ALTERA_TRANSLATE_UART0
       1B61  _PROCESS_AUDIO_FORMAT
       1BA1  _PARAMETER_UPDATE
       1CA8  _DATA_SETUP
       1FD6  _CAN_TX_TIMER
       2728  _DASHBOARD_RESPONSE_SETUP
       3C0D  _SAVE_INFORMATION_EEPROM
       3C2B  _RESTORE_INFORMATION_EEPROM
       3C55  _RESET_DOLBY
       3C91  _DOLBY_DECODER_STATUS
       3C9C  _RESET_COUNTER
       3CB4  _DOLBY_CAT552_AUDIO_ERROR_CHECK
       3D03  push_xgset300C
       3D08  pop_xgset300C
       3D0D  push_xgsetF00C
       3D14  pop_xgsetF00C
       3D1B  push_xgset303C
       3D22  pop_xgset303C
       3D29  push_xgsetF03C
       3D32  pop_xgsetF03C
       3D3B  asgnblk
       3D53  _EEPROMread
       3D5A  _EEPROMwrite
       3D69  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0161 =    353. bytes (rel,con,ram)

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
       020F  _active
       0210  _external_secondary_audio
       0211  _parameter_change
       0212  _parameter_tx_complete
       0213  _parameter_refresh
       0214  _sdi_format
       0215  _aes1_lock
       0216  _aes2_lock
       0217  _aes3_lock
       0218  _aes4_lock
       0219  _aes5_lock
       021A  _aes6_lock
       021B  _aes7_lock
       021C  _aes8_lock
       021D  _paes1_lock
       021E  _paes2_lock
       021F  _paes3_lock
       0220  _paes4_lock
       0221  _paes5_lock
       0222  _paes6_lock
       0223  _paes7_lock
       0224  _paes8_lock
       0225  _psdi_format
       0226  _pgroup_sel1
       0227  _pgroup_sel2
       0228  _signal_status_change
       0229  _bypass4
       022A  _bypass3
       022B  _bypass2
       022C  _bypass1
       022D  _altera_aes4_input
       022E  _altera_aes3_input_MSB
       022F  _altera_aes3_input_LSB
       0230  _altera_aes2_input
       0231  _altera_aes1_input
       0232  _altera_audio_input
       0233  _altera_reference_input
       0234  _error_checker
       0236  _error_counter_constant
       0238  _AUDIO1
       0239  _AUDIO2
       023A  _compressed_set
       023B  _compressed_set2
       023C  _DD_located
       023D  _E_located
       023E  _board_revision
       023F  _dashboard_enabled
       0240  _ParamSoftwareRev_Message
       0249  _mode
       024A  _main_audio_sel
       024B  _reference_sel
       024C  _reset_552
       024D  _Dolby_card_installed
       024E  _Dolby_card_status
       024F  _dolby_counter
       0251  _pDolby_card_installed
       0252  _dialnorm_enable
       0253  _pdialnorm_enable
       0254  _dialnorm_settings
       0255  _prologic_disable
       0256  _downmix_type
       0257  _pdownmix_type
       0258  _reset_enable
       0259  _reset_counter
       025A  _cat_error_counter
       025B  _dolby_audio_cat_error
       025C  _dolby_audio_cat_error_counter
       025E  _dolby_error_check_complete
       025F  _dolby_audio_cat_not_error_counter
       0261  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0261   0391 =    913. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0261  __bss_start
       0261  _pgpi2_status
       0262  _gpi2_status
       0263  _pgpi1_status
       0264  _gpi1_status
       0265  _gpi2_counter
       0266  _gpi2_release
       0267  _gpi2_pressed
       0268  _error0
       0269  _gpi2_active
       026A  _gpi1_active
       026B  _dip_switches
       026C  _MOb_buffer
       034D  _CANPAGE_temp
       034E  _dashboard_counter_buffer
       0416  _canbus_status_buffer
       0425  _message_test_buffer
       0489  _ad_result_lower
       048A  _ad_result_upper
       048B  _ALTERA_BUFFER_in
       04DB  _ALTERA_BUFFER_out
       052B  _ALTERA18
       052C  _ALTERA17
       052D  _ALTERA16
       052E  _ALTERA15
       052F  _ALTERA14
       0530  _ALTERA13
       0531  _ALTERA12
       0532  _ALTERA11
       0533  _ALTERA10
       0534  _ALTERA9
       0535  _ALTERA8
       0536  _ALTERA7
       0537  _ALTERA6
       0538  _ALTERA5
       0539  _ALTERA4
       053A  _ALTERA3
       053B  _ALTERA2
       053C  _ALTERA1
       053D  _Adata
       053E  _Astatus
       053F  _Aformat
       0540  _save_settings
       0541  _audio2
       0542  _audio1
       0543  _aes4_led
       0544  _aes3_led
       0545  _aes2_led
       0546  _aes1_led
       0547  _ParameterWebsite
       054B  _ParamWebsite
       054F  _ParameterName
       0553  _ParamName
       0557  _ParamManuName
       055B  _ParamSoftwareRev
       055F  _ParamBoardRev
       0563  _ParamProductName
       0567  _ParameterManu
       056B  _ParameterSoftware
       056F  _ParameterBoard
       0573  _ParameterProduct
       0577  _MenuName3
       057B  _MenuName2
       057F  _MenuName1
       0583  _MenuName0
       0587  _MenuName
       058B  _MenuSet2
       058F  _MenuSet1
       0593  _MenuSet
       0597  _Menu3OID
       059B  _Menu2OID
       059F  _Menu1OID
       05A3  _Menu0OID
       05A7  _ParamOIDS
       05AB  _Parameter3E
       05AF  _Parameter3D
       05B3  _Parameter3C
       05B7  _Parameter33B
       05BB  _Parameter33A
       05BF  _Parameter32
       05C3  _Parameter31
       05C7  _Parameter23B
       05CB  _Parameter36
       05CF  _Parameter2B
       05D3  _Parameter24B
       05D7  _Parameter24A
       05DB  _Parameter23A
       05DF  _Parameter22B
       05E3  _Parameter22A
       05E7  _descriptor_change2
       05E8  _descriptor_change
       05E9  _descriptor_change3
       05EA  _menu_change
       05EB  _ad_result_lower_dashboard
       05EC  _ad_result_upper_dashboard
       05ED  _pmain_audio_sel
       05EE  _pauto_swap
       05EF  _auto_swap
       05F0  _preference_sel
       05F1  _pmode
       05F2  __bss_end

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
<library>	[ gpushx.s, gpushz.s, gpusha.s, gpushb.s, struct.s, eepromr.s, eepromw.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

