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
                             lit   00C0   08A2 =   2210. bytes (rel,con,rom)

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
       0519  _Parameter24B_Message
       0550  _Parameter22A_Message
       05AF  _Parameter22B_Message
       0609  _Parameter23A_Message
       064D  _Parameter23B_Message
       06AE  _Parameter2B_Message
       0705  _Parameter31_Message
       0734  _Parameter32_Message
       080E  _Parameter33A_Message
       0873  _Parameter33B_Message
       08CD  _Parameter3C_Message
       08EC  _Parameter3D_Message
       091A  _Parameter3E_Message
       0945  _Parameter36_Message
       0962  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   0962   0165 =    357. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0962  __idata_start
       0AC7  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0AC8   7334 =  29492. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0564  __start
       0564  __text_start
       0586  _exit
       0587  _wait
       058F  _port_init
       05A8  _watchdog_init
       05AD  _initialization
       05C6  _DATA_INITIALIZATION
       05CE  _INVERT_DATA
       05DA  _MIRROR
       0606  _REFRESH_LEDS
       06EE  _PROCESS_AUDIO_INFORMATION
       0705  _READ_DIP_SWITCHES
       070B  _DEBOUNCE_fs
       0765  _main
       08CC  _timer0_init
       08DA  _timer0_ovf_isr
       094A  _timer1_init
       096D  _timer1_ovf_isr
       0A37  _can_rx_isr
       0CD5  _CANRX
       0DCE  _getMessageCrc
       0DFB  _getMessageCrc1
       0E28  _CANreset
       1070  _CAN_setup
       1074  _CANinit
       1092  _MultiFrameMessageTransmission
       12DF  _MultiFrameMessageTransmission1
       14C8  _CANTX
       15CE  _CANTX_BUFFER_CHECK
       1628  _MOB_ERROR_CHECKER
       164F  _STANDBY_MODE
       1655  _ENABLE_MODE
       1674  _CAN_FUNCTIONS
       168F  _adc_init
       169A  _AD_CONVERTER_RESULT
       16CD  _AD_CONVERTER_SETUP
       16FA  _ADDRESS_TABLE
       17DE  _EEPROM_initialization
       17E2  _SAVE_DATA
       17F3  _READ_BOARD_ISSUE
       1806  _ALTERA_RESET
       1810  _write_data
       1821  _read_data
       1831  _read_data1
       1841  _read_data2
       1851  _ALTERA_read
       186D  _ALTERA_read_write
       1885  _ALTERA_read_write_data
       18A1  _init_CS8416
       18CF  _CS8416_write_ALL
       18E0  _CS8416_write1
       18EF  _CS8416_write2
       18FE  _CS8416_write_data
       190F  _CS8416_read1
       1923  _CS8416_read2
       1937  _CS8416_read_data
       1947  _CS8416_READ_LOCK_ALL
       195E  _RESET_CS8416
       19BE  _ALTERA_SORT
       19F4  _ALTERA_TRANSLATE_UART0
       1B8D  _PROCESS_AUDIO_FORMAT
       1BCD  _PARAMETER_UPDATE
       1CEC  _DATA_SETUP
       201A  _CAN_TX_TIMER
       27D6  _DASHBOARD_RESPONSE_SETUP
       3D2B  _SAVE_INFORMATION_EEPROM
       3D49  _RESTORE_INFORMATION_EEPROM
       3D6F  _RESET_DOLBY
       3DB1  _DOLBY_DECODER_STATUS
       3DBC  _RESET_COUNTER
       3DD6  _DOLBY_CAT552_AUDIO_ERROR_CHECK
       3E25  div32u
       3E27  mod32u
       3E2B  div32s
       3E2D  mod32s
       3E59  long_div_prolog
       3E6C  long_div_epilog
       3E7C  tst_R16_R19
       3E81  tst_R24_R27
       3E86  neg_R24_R27
       3E8F  push_xgset300C
       3E94  pop_xgset300C
       3E99  push_xgsetF00C
       3EA0  pop_xgsetF00C
       3EA7  push_xgset303C
       3EAE  pop_xgset303C
       3EB5  push_xgsetF03C
       3EBE  pop_xgsetF03C
       3EC7  neg32
       3ED0  asgnblk
       3EE8  _EEPROMread_extIO
       3EEF  _EEPROMwrite_extIO
       3EFE  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0165 =    357. bytes (rel,con,ram)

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
       010A  _fs_flag
       010B  _fs_counter
       010D  _destination_address
       010E  _message_type
       010F  _message_type_response
       0110  _length
       0111  _flags
       0112  _frame_count
       0113  _mob_temp
       0114  _allow_tx
       0115  _completed_CAN_tx
       0116  _command_response
       0117  _start_parameter_dump
       0118  _time_elasped
       011C  _timer_constant
       0120  _message_index
       0121  _MOB_test_buffer
       0185  _MOB_test_index
       0186  _MOB_read_buffer
       01EA  _source_test_index
       01EB  _canbus_status
       01EC  _canbus_status_page_hold
       01ED  _reboot_device
       01EE  _pointer_index
       01EF  _interrupt_counter
       01F1  _dashboard_initializing
       01F2  _tx_interrupt_counter
       01F4  _can_data_rx
       01F6  _dashboard_index
       01F7  _MOB_error_counter
       01F9  _dashboard_count
       01FA  _MOB_buffer_free
       01FB  _MOB_error
       01FC  _ad_result
       01FE  _ad_flag
       01FF  _ad_counter
       0201  _counter
       0202  _pALTERA13
       0203  _lock_status
       0204  _lock_counter
       0206  _dip_switch_enabled
       0207  _group_sel1
       0208  _group_sel2
       0209  _cascade
       020A  _aes1_output
       020B  _aes2_output
       020C  _aes3_output
       020D  _aes4_output
       020E  _aes5_output
       020F  _aes6_output
       0210  _aes7_output
       0211  _aes8_output
       0212  _active
       0213  _external_secondary_audio
       0214  _ref_error
       0215  _parameter_change
       0216  _parameter_tx_complete
       0217  _parameter_refresh
       0218  _sdi_format
       0219  _aes1_lock
       021A  _aes2_lock
       021B  _aes3_lock
       021C  _aes4_lock
       021D  _aes5_lock
       021E  _aes6_lock
       021F  _aes7_lock
       0220  _aes8_lock
       0221  _paes1_lock
       0222  _paes2_lock
       0223  _paes3_lock
       0224  _paes4_lock
       0225  _paes5_lock
       0226  _paes6_lock
       0227  _paes7_lock
       0228  _paes8_lock
       0229  _psdi_format
       022A  _pgroup_sel1
       022B  _pgroup_sel2
       022C  _signal_status_change
       022D  _bypass4
       022E  _bypass3
       022F  _bypass2
       0230  _bypass1
       0231  _altera_aes4_input
       0232  _altera_aes3_input_MSB
       0233  _altera_aes3_input_LSB
       0234  _altera_aes2_input
       0235  _altera_aes1_input
       0236  _altera_audio_input
       0237  _altera_reference_input
       0238  _error_checker
       023A  _error_counter_constant
       023C  _AUDIO1
       023D  _AUDIO2
       023E  _compressed_set
       023F  _compressed_set2
       0240  _DD_located
       0241  _E_located
       0242  _board_revision
       0243  _dashboard_enabled
       0244  _ParamSoftwareRev_Message
       024D  _mode
       024E  _main_audio_sel
       024F  _reference_sel
       0250  _reset_552
       0251  _Dolby_card_installed
       0252  _Dolby_card_status
       0253  _dolby_counter
       0255  _pDolby_card_installed
       0256  _dialnorm_enable
       0257  _pdialnorm_enable
       0258  _dialnorm_settings
       0259  _prologic_disable
       025A  _downmix_type
       025B  _pdownmix_type
       025C  _reset_enable
       025D  _reset_counter
       025E  _cat_error_counter
       025F  _dolby_audio_cat_error
       0260  _dolby_audio_cat_error_counter
       0262  _dolby_error_check_complete
       0263  _dolby_audio_cat_not_error_counter
       0265  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0265   02FC =    764. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0265  _pfs
       0265  __bss_start
       0266  _fs
       0267  _pfs_flag
       0268  _pgpi2_status
       0269  _gpi2_status
       026A  _pgpi1_status
       026B  _gpi1_status
       026C  _gpi2_counter
       026D  _gpi2_release
       026E  _gpi2_pressed
       026F  _error0
       0270  _gpi2_active
       0271  _gpi1_active
       0272  _dip_switches
       0273  _MOb_buffer
       0354  _CANPAGE_temp
       0355  _dashboard_counter_buffer
       041D  _canbus_status_buffer
       042C  _message_test_buffer
       0490  _ad_result_lower
       0491  _ad_result_upper
       0492  _ALTERA_BUFFER_in
       0496  _ALTERA_BUFFER_out
       049A  _ALTERA18
       049B  _ALTERA17
       049C  _ALTERA16
       049D  _ALTERA15
       049E  _ALTERA14
       049F  _ALTERA13
       04A0  _ALTERA12
       04A1  _ALTERA11
       04A2  _ALTERA10
       04A3  _ALTERA9
       04A4  _ALTERA8
       04A5  _ALTERA7
       04A6  _ALTERA6
       04A7  _ALTERA5
       04A8  _ALTERA4
       04A9  _ALTERA3
       04AA  _ALTERA2
       04AB  _ALTERA1
       04AC  _Adata
       04AD  _Astatus
       04AE  _Aformat
       04AF  _save_settings
       04B0  _audio2
       04B1  _audio1
       04B2  _aes4_led
       04B3  _aes3_led
       04B4  _aes2_led
       04B5  _aes1_led
       04B6  _ParameterWebsite
       04BA  _ParamWebsite
       04BE  _ParameterName
       04C2  _ParamName
       04C6  _ParamManuName
       04CA  _ParamSoftwareRev
       04CE  _ParamBoardRev
       04D2  _ParamProductName
       04D6  _ParameterManu
       04DA  _ParameterSoftware
       04DE  _ParameterBoard
       04E2  _ParameterProduct
       04E6  _MenuName3
       04EA  _MenuName2
       04EE  _MenuName1
       04F2  _MenuName0
       04F6  _MenuName
       04FA  _MenuSet2
       04FE  _MenuSet1
       0502  _MenuSet
       0506  _Menu3OID
       050A  _Menu2OID
       050E  _Menu1OID
       0512  _Menu0OID
       0516  _ParamOIDS
       051A  _Parameter3E
       051E  _Parameter3D
       0522  _Parameter3C
       0526  _Parameter33B
       052A  _Parameter33A
       052E  _Parameter32
       0532  _Parameter31
       0536  _Parameter23B
       053A  _Parameter36
       053E  _Parameter2B
       0542  _Parameter24B
       0546  _Parameter24A
       054A  _Parameter23A
       054E  _Parameter22B
       0552  _Parameter22A
       0556  _descriptor_change2
       0557  _descriptor_change
       0558  _descriptor_change3
       0559  _menu_change
       055A  _ad_result_lower_dashboard
       055B  _ad_result_upper_dashboard
       055C  _pmain_audio_sel
       055D  _pauto_swap
       055E  _auto_swap
       055F  _preference_sel
       0560  _pmode
       0561  __bss_end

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
<library>	[ div32.s, gpushx.s, gpushz.s, gpusha.s, gpushb.s, lneg.s, struct.s, eepromrm169.s, eepromwm169.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

