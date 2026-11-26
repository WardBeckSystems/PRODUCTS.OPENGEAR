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
                             lit   00C0   0609 =   1545. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       00C0  __lit_start
       00C0  _crcTable
       02C0  _MenuName_Message
       02CE  _MenuName1_Message
       02E0  _MenuName0_Message
       02F0  _Menu1OID_Message
       030C  _Menu2OID_Message
       0316  _Menu3OID_Message
       0330  _MenuSet_Message
       033B  _MenuSet1_Message
       0347  _ParamOIDS_Message
       0375  _ParamName_Message
       03AA  _ParamProductName_Message
       03B5  _ParamManuName_Message
       03CB  _Menu0OID_Message
       03D9  _ParamWebsite_Message
       03EF  _ParameterWebsite_Message
       0404  _ParameterProduct_Message
       0419  _ParameterName_Message
       042B  _ParameterManu_Message
       0445  _ParameterSoftware_Message
       045F  _Parameter22_Message
       048F  _Parameter23_Message
       04BF  _Parameter21_Message
       0538  _Parameter31_Message
       0557  _Parameter310_Message
       0586  _Parameter311_Message
       05B5  _Parameter32_Message
       05E4  _Parameter33_Message
       0613  _Parameter34_Message
       0644  _Parameter35_Message
       0678  _Parameter36_Message
       06AC  _Parameter38_Message
       06C9  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   06C9   0294 =    660. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       06C9  __idata_start
       095D  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   095E   8CCC =  36044. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       04AF  __start
       04AF  __text_start
       04D1  _exit
       04D2  _port_init
       04E9  _watchdog_init
       04EE  _initialization
       0509  _DATA_INITIALIZATION
       0514  _READ_DIP_SWITCHES
       051A  _REFRESH_LEDS
       0557  _main
       06CC  _adc_init
       06D7  _AD_CONVERTER_RESULT
       070A  _AD_CONVERTER_SETUP
       0737  _ADDRESS_TABLE
       081B  _EEPROM_initialization
       081F  _SAVE_DATA
       0830  _READ_BOARD_ISSUE
       0843  _ALTERA_RESET
       084D  _write_data
       085E  _read_data
       086E  _read_data1
       087E  _read_data2
       088E  _ALTERA_read_write
       08A6  _ALTERA_read
       08F8  _ALTERA_read_write_data
       0914  _PROCESS_MODES
       0955  _PROCESS_EQ_PUSHBUTTONS
       095C  _READ_SWITCHES
       0968  _TRANSLATE_SWITCHES
       0981  _DEBOUNCE_PUSHBUTTONS
       0995  _TRANSLATE_EQ_PUSHBUTTONS
       09B1  _ALTERA_write
       0A61  _timer0_init
       0A6F  _timer0_ovf_isr
       0ADB  _timer1_init
       0AFE  _timer1_ovf_isr
       0BC8  _can_rx_isr
       0E66  _CANRX
       0F5F  _getMessageCrc
       0F8C  _getMessageCrc1
       0FB9  _CANreset
       1201  _CANinit
       1221  _MultiFrameMessageTransmission
       1470  _MultiFrameMessageTransmission1
       165B  _CANTX
       1761  _CANTX_BUFFER_CHECK
       17BB  _MOB_ERROR_CHECKER
       17E2  _STANDBY_MODE
       17E8  _ENABLE_MODE
       1807  _CAN_FUNCTIONS
       1822  _init_CS8416
       1850  _CS8416_write_ALL
       1861  _CS8416_write1
       1870  _CS8416_write2
       187F  _CS8416_write_data
       1890  _CS8416_read1
       18A4  _CS8416_read2
       18B8  _CS8416_read_data
       18C8  _CS8416_READ_LOCK_ALL
       18DF  _wait
       18E7  _INVERT_DATA
       18F3  _MIRROR
       191F  _PARAMETER_UPDATE
       19CA  _DATA_SETUP
       1CAA  _CAN_TX_TIMER
       213D  _DASHBOARD_RESPONSE_SETUP
       3F51  _SAVE_INFORMATION_EEPROM
       3F69  _RESTORE_INFORMATION_EEPROM
       3F88  _MESSAGE_CREATOR_PARAMETER_7B
       3FEE  _MESSAGE_CREATOR_PARAMETER_7B_RESPONSE
       4035  _MESSAGE_CREATOR_PARAMETER_7C
       409B  _MESSAGE_CREATOR_PARAMETER_7C_RESPONSE
       40E2  _MESSAGE_CREATOR_PARAMETER_7D
       4148  _MESSAGE_CREATOR_PARAMETER_7D_RESPONSE
       418F  _MESSAGE_CREATOR_PARAMETER_22
       42F2  _MESSAGE_CREATOR_PARAMETER_22_RESPONSE
       4343  _MESSAGE_CREATOR_PARAMETER_21
       44A9  _MESSAGE_CREATOR_PARAMETER_40
       45F2  _MESSAGE_CREATOR_SNMP_BASE_RESPONSE
       4633  _MESSAGE_CREATOR_PARAMETER_22_SNMP_RESPONSE
       467A  _MESSAGE_CREATOR_PARAMETER_21_SNMP_RESPONSE
       46C1  _MESSAGE_CREATOR_PARAMETER_23_SNMP_RESPONSE
       4708  _MESSAGE_CREATOR_PARAMETER_2B_SNMP_RESPONSE
       474F  _MESSAGE_CREATOR_PARAMETER_21_SNMP_TRAP_RESPONSE
       4796  _MESSAGE_CREATOR_PARAMETER_22_SNMP_TRAP_RESPONSE
       47DD  _MESSAGE_CREATOR_PARAMETER_23_SNMP_TRAP_RESPONSE
       4824  _MESSAGE_CREATOR_PARAMETER_14_SNMP_RESPONSE
       486B  _MESSAGE_CREATOR_PARAMETER_36_SNMP_RESPONSE
       48B2  _MESSAGE_CREATOR_PARAMETER_35_SNMP_RESPONSE
       48F9  _MESSAGE_CREATOR_PARAMETER_310_SNMP_RESPONSE
       4940  _MESSAGE_CREATOR_PARAMETER_32_SNMP_RESPONSE
       4987  _MESSAGE_CREATOR_PARAMETER_33_SNMP_RESPONSE
       49CE  _MESSAGE_CREATOR_SNMP_OID_RESPONSE
       4A15  _strlen
       4A21  push_arg4
       4A23  push_arg2
       4A26  div32u
       4A28  mod32u
       4A2C  div32s
       4A2E  mod32s
       4A5A  long_div_prolog
       4A6D  long_div_epilog
       4A7D  tst_R16_R19
       4A82  tst_R24_R27
       4A87  neg_R24_R27
       4A90  pop_xgsetF0FC
       4A9B  push_xgsetF0FC
       4A9D  push_xgset30FC
       4A9F  push_xgset00FC
       4AA1  push_xgset003C
       4AA6  push_xgset300C
       4AAB  pop_xgset300C
       4AB0  push_xgsetF00C
       4AB7  pop_xgsetF00C
       4ABE  push_xgset303C
       4AC5  pop_xgset303C
       4ACC  push_xgsetF03C
       4AD5  pop_xgsetF03C
       4ADE  neg32
       4AE7  asgnblk
       4AFF  _EEPROMread_extIO
       4B06  _EEPROMwrite_extIO
       4B15  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0294 =    660. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  __data_start
       0100  _eq_pushbuttons
       0101  _pb
       0102  _eq_refresh
       0103  _output_switch1
       0104  _output_switch2
       0105  _slot_address
       0106  _pslot_address
       0107  _mod_address
       0108  _ad_result
       010A  _ad_flag
       010B  _ad_counter
       010D  _counter
       010E  _pALTERA13
       010F  _board_revision
       0110  _input1
       0111  _input2
       0112  _dip_switch_enabled
       0113  _parameter_change
       0114  _parameter_refresh
       0115  _parameter_tx_complete
       0116  _src_reset
       0117  _src_reset_count
       0118  _destination_address
       0119  _message_type
       011A  _message_type_response
       011B  _length
       011C  _flags
       011D  _frame_count
       011E  _mob_temp
       011F  _allow_tx
       0120  _completed_CAN_tx
       0121  _command_response
       0122  _start_parameter_dump
       0123  _time_elasped
       0127  _timer_constant
       012B  _message_index
       012C  _MOB_test_buffer
       0190  _MOB_test_index
       0191  _MOB_read_buffer
       01F5  _source_test_index
       01F6  _canbus_status
       01F7  _canbus_status_page_hold
       01F8  _reboot_device
       01F9  _pointer_index
       01FA  _interrupt_counter
       01FC  _dashboard_initializing
       01FD  _tx_interrupt_counter
       01FF  _can_data_rx
       0201  _dashboard_index
       0202  _MOB_error_counter
       0204  _dashboard_count
       0205  _MOB_buffer_free
       0206  _MOB_error
       0207  _lock_status
       0208  _lock_counter
       020A  _smpte_alarm_enabled
       020B  _paes1_lock
       020C  _paes2_lock
       020D  _peq1_active
       020E  _peq2_active
       020F  _signal_status_change
       0210  _eq1_active
       0211  _eq2_active
       0212  _aes1_lock
       0213  _aes2_lock
       0214  _select1
       0215  _select2
       0216  _pselect1
       0217  _pselect2
       0218  _dashboard_enabled
       0219  _src_select
       021A  _psrc_select
       021B  _ParamSoftwareRev_Message
       0225  _save_settings
       0226  _create_message
       0394  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0394   03FE =   1022. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0394  __bss_start
       0394  _pushbuttons
       0395  _pb_counter
       0396  _pb_release
       0397  _dip_switches
       0398  _ad_result_lower
       0399  _ad_result_upper
       039A  _ALTERA18
       039B  _ALTERA17
       039C  _ALTERA16
       039D  _ALTERA15
       039E  _ALTERA14
       039F  _ALTERA13
       03A0  _ALTERA12
       03A1  _ALTERA11
       03A2  _ALTERA10
       03A3  _ALTERA9
       03A4  _ALTERA8
       03A5  _ALTERA7
       03A6  _ALTERA6
       03A7  _ALTERA5
       03A8  _ALTERA4
       03A9  _ALTERA3
       03AA  _ALTERA2
       03AB  _ALTERA1
       03AC  _ALTERA_BUFFER_in
       03C4  _ALTERA_BUFFER_out
       03DC  _CANPAGE_temp
       03DD  _dashboard_counter_buffer
       04A5  _canbus_status_buffer
       04B4  _message_test_buffer
       0518  _MOb_buffer
       05F9  _Adata
       05FA  _Astatus
       05FB  _Aformat
       05FC  _Current_Message_Parameter
       0600  _ParameterWebsite
       0604  _ParamWebsite
       0608  _ParameterName
       060C  _ParamName
       0610  _ParamManuName
       0614  _ParamSoftwareRev
       0618  _ParamBoardRev
       061C  _ParamProductName
       0620  _ParameterManu
       0624  _ParameterSoftware
       0628  _ParameterBoard
       062C  _ParameterProduct
       0630  _MenuName1
       0634  _MenuName0
       0638  _MenuName
       063C  _MenuSet1
       0640  _MenuSet
       0644  _Menu3OID
       0648  _Menu2OID
       064C  _Menu1OID
       0650  _Menu0OID
       0654  _Parameter38
       0658  _ParamOIDS
       065C  _Parameter36
       0660  _Parameter34
       0664  _Parameter33
       0668  _Parameter32
       066C  _Parameter311
       0670  _Parameter310
       0674  _Parameter31
       0678  _Parameter35
       067C  _Parameter23
       0680  _Parameter22
       0684  _Parameter21
       0688  _ptone_generation2
       0689  _ptone_generation1
       068A  _Current_Message
       078E  _pmode
       078F  _mode
       0790  _tone_generation2
       0791  _tone_generation1
       0792  __bss_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   004C =     76. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\iccv7avr\lib\crtatmega.o	[ crtatmega.s ]
v100w.o	[ v100w.c ]
ADC.o	[ ADC.c ]
eeprom.o	[ eeprom.c ]
altera.o	[ altera.c ]
D6201B.o	[ D6201B.c ]
CAN.o	[ CAN.c ]
cs84xx.o	[ cs84xx.c ]
common.o	[ common.c ]
Dashboard.o	[ Dashboard.c ]
<library>	[ strlen.s, asave.s, div32.s, gpop5.s, gpush.s, gpushx.s, gpushz.s, gpusha.s, gpushb.s, lneg.s, struct.s ]
[ eepromrm169.s, eepromwm169.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

