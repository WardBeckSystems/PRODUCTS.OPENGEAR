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
                           idata   0962   01C8 =    456. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0962  __idata_start
       0B2A  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0B2A   82FA =  33530. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0595  __start
       0595  __text_start
       05B7  _exit
       05B8  _wait
       05C0  _port_init
       05D9  _watchdog_init
       05DE  _initialization
       05F7  _DATA_INITIALIZATION
       05FF  _INVERT_DATA
       060B  _MIRROR
       0637  _REFRESH_LEDS
       071F  _PROCESS_AUDIO_INFORMATION
       0736  _READ_DIP_SWITCHES
       073C  _DEBOUNCE_fs
       0796  _main
       08FD  _timer0_init
       090B  _timer0_ovf_isr
       097B  _timer1_init
       099E  _timer1_ovf_isr
       0A68  _can_rx_isr
       0D06  _CANRX
       0DFF  _getMessageCrc
       0E2C  _getMessageCrc1
       0E59  _CANreset
       10A1  _CAN_setup
       10A5  _CANinit
       10C3  _MultiFrameMessageTransmission
       1310  _MultiFrameMessageTransmission1
       14F9  _CANTX
       15FF  _CANTX_BUFFER_CHECK
       1659  _MOB_ERROR_CHECKER
       1680  _STANDBY_MODE
       1686  _ENABLE_MODE
       16A5  _CAN_FUNCTIONS
       16C0  _adc_init
       16CB  _AD_CONVERTER_RESULT
       16FE  _AD_CONVERTER_SETUP
       172B  _ADDRESS_TABLE
       180F  _EEPROM_initialization
       1813  _SAVE_DATA
       1824  _READ_BOARD_ISSUE
       1837  _ALTERA_RESET
       1841  _write_data
       1852  _read_data
       1862  _read_data1
       1872  _read_data2
       1882  _ALTERA_read
       189E  _ALTERA_read_write
       18B6  _ALTERA_read_write_data
       18D2  _init_CS8416
       1900  _CS8416_write_ALL
       1911  _CS8416_write1
       1920  _CS8416_write2
       192F  _CS8416_write_data
       1940  _CS8416_read1
       1954  _CS8416_read2
       1968  _CS8416_read_data
       1978  _CS8416_READ_LOCK_ALL
       198F  _RESET_CS8416
       19EF  _ALTERA_SORT
       1A25  _ALTERA_TRANSLATE_UART0
       1BBE  _PROCESS_AUDIO_FORMAT
       1BFE  _PARAMETER_UPDATE
       1D1D  _DATA_SETUP
       204B  _CAN_TX_TIMER
       2807  _DASHBOARD_RESPONSE_SETUP
       4141  _SAVE_INFORMATION_EEPROM
       415F  _RESTORE_INFORMATION_EEPROM
       4185  _MESSAGE_CREATOR_SNMP_BASE_RESPONSE
       41C6  _MESSAGE_CREATOR_PARAMETER_22_SNMP_RESPONSE
       420D  _MESSAGE_CREATOR_PARAMETER_24_SNMP_RESPONSE
       4254  _MESSAGE_CREATOR_PARAMETER_23_SNMP_RESPONSE
       429B  _MESSAGE_CREATOR_PARAMETER_2B_SNMP_RESPONSE
       42E2  _MESSAGE_CREATOR_PARAMETER_24_SNMP_TRAP_RESPONSE
       4329  _MESSAGE_CREATOR_PARAMETER_2B_SNMP_TRAP_RESPONSE
       4370  _MESSAGE_CREATOR_PARAMETER_14_SNMP_RESPONSE
       43B7  _MESSAGE_CREATOR_PARAMETER_3D_SNMP_RESPONSE
       43FE  _MESSAGE_CREATOR_PARAMETER_3E_SNMP_RESPONSE
       4445  _MESSAGE_CREATOR_PARAMETER_31_SNMP_RESPONSE
       448C  _MESSAGE_CREATOR_PARAMETER_32_SNMP_RESPONSE
       44D3  _MESSAGE_CREATOR_PARAMETER_33_SNMP_RESPONSE
       451A  _MESSAGE_CREATOR_SNMP_OID_RESPONSE
       4561  _RESET_DOLBY
       45A3  _DOLBY_DECODER_STATUS
       45AE  _RESET_COUNTER
       45C8  _DOLBY_CAT552_AUDIO_ERROR_CHECK
       4617  _strlen
       4623  div32u
       4625  mod32u
       4629  div32s
       462B  mod32s
       4657  long_div_prolog
       466A  long_div_epilog
       467A  tst_R16_R19
       467F  tst_R24_R27
       4684  neg_R24_R27
       468D  pop_xgsetF0FC
       4698  push_xgsetF0FC
       469A  push_xgset30FC
       469C  push_xgset00FC
       469E  push_xgset003C
       46A3  push_xgset300C
       46A8  pop_xgset300C
       46AD  push_xgsetF00C
       46B4  pop_xgsetF00C
       46BB  push_xgset303C
       46C2  pop_xgset303C
       46C9  push_xgsetF03C
       46D2  pop_xgsetF03C
       46DB  neg32
       46E4  asgnblk
       46FC  _EEPROMread_extIO
       4703  _EEPROMwrite_extIO
       4712  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   01C8 =    456. bytes (rel,con,ram)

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
       0243  _create_message
       0244  _dashboard_enabled
       0245  _ParamSoftwareRev_Message
       024F  _mode
       0250  _main_audio_sel
       0251  _reference_sel
       02B3  _reset_552
       02B4  _Dolby_card_installed
       02B5  _Dolby_card_status
       02B6  _dolby_counter
       02B8  _pDolby_card_installed
       02B9  _dialnorm_enable
       02BA  _pdialnorm_enable
       02BB  _dialnorm_settings
       02BC  _prologic_disable
       02BD  _downmix_type
       02BE  _pdownmix_type
       02BF  _reset_enable
       02C0  _reset_counter
       02C1  _cat_error_counter
       02C2  _dolby_audio_cat_error
       02C3  _dolby_audio_cat_error_counter
       02C5  _dolby_error_check_complete
       02C6  _dolby_audio_cat_not_error_counter
       02C8  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   02C8   0404 =   1028. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       02C8  __bss_start
       02C8  _pfs
       02C9  _fs
       02CA  _pfs_flag
       02CB  _pgpi2_status
       02CC  _gpi2_status
       02CD  _pgpi1_status
       02CE  _gpi1_status
       02CF  _gpi2_counter
       02D0  _gpi2_release
       02D1  _gpi2_pressed
       02D2  _error0
       02D3  _gpi2_active
       02D4  _gpi1_active
       02D5  _dip_switches
       02D6  _MOb_buffer
       03B7  _CANPAGE_temp
       03B8  _dashboard_counter_buffer
       0480  _canbus_status_buffer
       048F  _message_test_buffer
       04F3  _ad_result_lower
       04F4  _ad_result_upper
       04F5  _ALTERA_BUFFER_in
       04F9  _ALTERA_BUFFER_out
       04FD  _ALTERA18
       04FE  _ALTERA17
       04FF  _ALTERA16
       0500  _ALTERA15
       0501  _ALTERA14
       0502  _ALTERA13
       0503  _ALTERA12
       0504  _ALTERA11
       0505  _ALTERA10
       0506  _ALTERA9
       0507  _ALTERA8
       0508  _ALTERA7
       0509  _ALTERA6
       050A  _ALTERA5
       050B  _ALTERA4
       050C  _ALTERA3
       050D  _ALTERA2
       050E  _ALTERA1
       050F  _Adata
       0510  _Astatus
       0511  _Aformat
       0512  _save_settings
       0513  _audio2
       0514  _audio1
       0515  _aes4_led
       0516  _aes3_led
       0517  _aes2_led
       0518  _aes1_led
       0519  _ParameterWebsite
       051D  _ParamWebsite
       0521  _ParameterName
       0525  _ParamName
       0529  _ParamManuName
       052D  _ParamSoftwareRev
       0531  _ParamBoardRev
       0535  _ParamProductName
       0539  _ParameterManu
       053D  _ParameterSoftware
       0541  _ParameterBoard
       0545  _ParameterProduct
       0549  _MenuName3
       054D  _MenuName2
       0551  _MenuName1
       0555  _MenuName0
       0559  _MenuName
       055D  _MenuSet2
       0561  _MenuSet1
       0565  _MenuSet
       0569  _Menu3OID
       056D  _Menu2OID
       0571  _Menu1OID
       0575  _Menu0OID
       0579  _ParamOIDS
       057D  _Parameter3E
       0581  _Parameter3D
       0585  _Parameter3C
       0589  _Parameter33B
       058D  _Parameter33A
       0591  _Parameter32
       0595  _Parameter31
       0599  _Parameter23B
       059D  _Parameter36
       05A1  _Parameter2B
       05A5  _Parameter24B
       05A9  _Parameter24A
       05AD  _Parameter23A
       05B1  _Parameter22B
       05B5  _Parameter22A
       05B9  _descriptor_change2
       05BA  _descriptor_change
       05BB  _descriptor_change3
       05BC  _menu_change
       05BD  _Current_Message_Parameter
       05C1  _Current_Message
       06C5  _ad_result_lower_dashboard
       06C6  _ad_result_upper_dashboard
       06C7  _pmain_audio_sel
       06C8  _pauto_swap
       06C9  _auto_swap
       06CA  _preference_sel
       06CB  _pmode
       06CC  __bss_end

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
<library>	[ strlen.s, div32.s, gpop5.s, gpush.s, gpushx.s, gpushz.s, gpusha.s, gpushb.s, lneg.s, struct.s, eepromrm169.s ]
[ eepromwm169.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

