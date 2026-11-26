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
                             lit   00C0   0575 =   1397. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       00C0  _crcTable
       00C0  __lit_start
       02C0  _MenuName_Message
       02CE  _MenuName1_Message
       02E0  _MenuName0_Message
       02F0  _Menu1OID_Message
       02FC  _Menu3OID_Message
       0308  _Menu2OID_Message
       0310  _MenuSet_Message
       031B  _MenuSet1_Message
       0327  _ParamOIDS_Message
       0347  _ParamManuName_Message
       035D  _Menu0OID_Message
       036B  _ParamProductName_Message
       0376  _ParamWebsite_Message
       038C  _ParameterWebsite_Message
       03A1  _ParameterProduct_Message
       03B6  _ParameterName_Message
       03C8  _ParameterManu_Message
       03DE  _ParameterSoftware_Message
       03F8  _ParamName_Message
       0428  _Parameter21_Message
       049F  _Parameter24_Message
       0518  _Parameter22_Message
       056C  _Parameter31_Message
       058B  _Parameter40_Message
       05B5  _Parameter32_Message
       05E4  _Parameter35_Message
       0618  _Parameter36_Message
       0635  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   0635   021D =    541. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0635  __idata_start
       0852  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0852   6A40 =  27200. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0429  __text_start
       0429  __start
       044B  _exit
       044C  _port_init
       0463  _watchdog_init
       0468  _initialization
       0483  _DATA_INITIALIZATION
       048E  _READ_DIP_SWITCHES
       0494  _REFRESH_LEDS
       04B3  _main
       05D8  _adc_init
       05E3  _AD_CONVERTER_RESULT
       0616  _AD_CONVERTER_SETUP
       0643  _ADDRESS_TABLE
       0727  _EEPROM_initialization
       072B  _SAVE_DATA
       073C  _READ_BOARD_ISSUE
       074F  _ALTERA_RESET
       0759  _write_data
       076A  _read_data
       077A  _read_data1
       078A  _read_data2
       079A  _ALTERA_read_write
       07B2  _ALTERA_read
       0804  _ALTERA_read_write_data
       0820  _PROCESS_MODES
       0832  _PROCESS_EQ_PUSHBUTTONS
       0839  _READ_SWITCHES
       0840  _TRANSLATE_SWITCHES
       0859  _DEBOUNCE_PUSHBUTTONS
       086D  _TRANSLATE_EQ_PUSHBUTTONS
       087F  _ALTERA_write
       089C  _timer0_init
       08AA  _timer0_ovf_isr
       0916  _timer1_init
       0939  _timer1_ovf_isr
       0A03  _can_rx_isr
       0CA1  _CANRX
       0D9A  _getMessageCrc
       0DC7  _getMessageCrc1
       0DF4  _CANreset
       103C  _CANinit
       105C  _MultiFrameMessageTransmission
       12AB  _MultiFrameMessageTransmission1
       1496  _CANTX
       159C  _CANTX_BUFFER_CHECK
       15F6  _MOB_ERROR_CHECKER
       161D  _STANDBY_MODE
       1623  _ENABLE_MODE
       1642  _CAN_FUNCTIONS
       165D  _init_CS8416
       1689  _CS8416_write_ALL
       1698  _CS8416_write1
       16A7  _CS8416_write_data
       16B8  _CS8416_read1
       16CC  _CS8416_read_data
       16DC  _CS8416_READ_LOCK_ALL
       16EB  _wait
       16F3  _INVERT_DATA
       16FF  _MIRROR
       172B  _DATA_SETUP
       19B5  _PARAMETER_UPDATE
       1A0F  _CAN_TX_TIMER
       1C79  _DASHBOARD_RESPONSE_SETUP
       2FCE  _SAVE_INFORMATION_EEPROM
       2FDA  _RESTORE_INFORMATION_EEPROM
       2FE9  _MESSAGE_CREATOR_PARAMETER_22
       3144  _MESSAGE_CREATOR_PARAMETER_22_RESPONSE
       3195  _MESSAGE_CREATOR_PARAMETER_21
       32DD  _MESSAGE_CREATOR_PARAMETER_40
       3426  _MESSAGE_CREATOR_SNMP_BASE_RESPONSE
       3467  _MESSAGE_CREATOR_PARAMETER_22_SNMP_RESPONSE
       34AE  _MESSAGE_CREATOR_PARAMETER_21_SNMP_RESPONSE
       34F5  _MESSAGE_CREATOR_PARAMETER_23_SNMP_RESPONSE
       353C  _MESSAGE_CREATOR_PARAMETER_2B_SNMP_RESPONSE
       3583  _MESSAGE_CREATOR_PARAMETER_21_SNMP_TRAP_RESPONSE
       35CA  _MESSAGE_CREATOR_PARAMETER_22_SNMP_TRAP_RESPONSE
       3611  _MESSAGE_CREATOR_PARAMETER_23_SNMP_TRAP_RESPONSE
       3658  _MESSAGE_CREATOR_PARAMETER_14_SNMP_RESPONSE
       369F  _MESSAGE_CREATOR_PARAMETER_36_SNMP_RESPONSE
       36E6  _MESSAGE_CREATOR_PARAMETER_35_SNMP_RESPONSE
       372D  _MESSAGE_CREATOR_PARAMETER_310_SNMP_RESPONSE
       3774  _MESSAGE_CREATOR_PARAMETER_32_SNMP_RESPONSE
       37BB  _MESSAGE_CREATOR_PARAMETER_33_SNMP_RESPONSE
       3802  _MESSAGE_CREATOR_SNMP_OID_RESPONSE
       3849  _strlen
       3855  push_arg4
       3857  push_arg2
       385A  div32u
       385C  mod32u
       3860  div32s
       3862  mod32s
       388E  long_div_prolog
       38A1  long_div_epilog
       38B1  tst_R16_R19
       38B6  tst_R24_R27
       38BB  neg_R24_R27
       38C4  pop_xgsetF0FC
       38CF  push_xgsetF0FC
       38D1  push_xgset30FC
       38D3  push_xgset00FC
       38D5  push_xgset003C
       38DA  push_xgset300C
       38DF  pop_xgset300C
       38E4  push_xgsetF00C
       38EB  pop_xgsetF00C
       38F2  push_xgset303C
       38F9  pop_xgset303C
       3900  push_xgsetF03C
       3909  pop_xgsetF03C
       3912  neg32
       391B  asgnblk
       3933  _EEPROMread_extIO
       393A  _EEPROMwrite_extIO
       3949  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   021D =    541. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  __data_start
       0100  _eq_pushbuttons
       0101  _pb
       0102  _eq_refresh
       0103  _select1
       0104  _select2
       0105  _pselect1
       0106  _pselect2
       0107  _output_switch1
       0108  _output_switch2
       0109  _slot_address
       010A  _pslot_address
       010B  _mod_address
       010C  _ad_result
       010E  _ad_flag
       010F  _ad_counter
       0111  _counter
       0112  _pALTERA13
       0113  _input1
       0114  _input2
       0115  _dip_switch_enabled
       0116  _parameter_change
       0117  _parameter_refresh
       0118  _parameter_tx_complete
       0119  _destination_address
       011A  _message_type
       011B  _message_type_response
       011C  _length
       011D  _flags
       011E  _frame_count
       011F  _mob_temp
       0120  _allow_tx
       0121  _completed_CAN_tx
       0122  _command_response
       0123  _start_parameter_dump
       0124  _time_elasped
       0128  _timer_constant
       012C  _message_index
       012D  _MOB_test_buffer
       0191  _MOB_test_index
       0192  _MOB_read_buffer
       01F6  _source_test_index
       01F7  _canbus_status
       01F8  _canbus_status_page_hold
       01F9  _reboot_device
       01FA  _pointer_index
       01FB  _interrupt_counter
       01FD  _dashboard_initializing
       01FE  _tx_interrupt_counter
       0200  _can_data_rx
       0202  _dashboard_index
       0203  _MOB_error_counter
       0205  _dashboard_count
       0206  _MOB_buffer_free
       0207  _MOB_error
       0208  _lock_status
       0209  _lock_counter
       020B  _dashboard_enabled
       020C  _create_message
       020D  _ParamSoftwareRev_Message
       0217  _signal_status_change
       0218  _aes1_lock
       0219  _paes1_lock
       021A  _save_settings
       021B  _smpte_alarm_enabled
       021C  _eq1_active
       021D  _peq1_active
       031D  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   031D   03F2 =   1010. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       031D  __bss_start
       031D  _pushbuttons
       031E  _pb_counter
       031F  _pb_release
       0320  _dip_switches
       0321  _ad_result_lower
       0322  _ad_result_upper
       0323  _ALTERA18
       0324  _ALTERA17
       0325  _ALTERA16
       0326  _ALTERA15
       0327  _ALTERA14
       0328  _ALTERA13
       0329  _ALTERA12
       032A  _ALTERA11
       032B  _ALTERA10
       032C  _ALTERA9
       032D  _ALTERA8
       032E  _ALTERA7
       032F  _ALTERA6
       0330  _ALTERA5
       0331  _ALTERA4
       0332  _ALTERA3
       0333  _ALTERA2
       0334  _ALTERA1
       0335  _ALTERA_BUFFER_in
       034D  _ALTERA_BUFFER_out
       0365  _CANPAGE_temp
       0366  _dashboard_counter_buffer
       042E  _canbus_status_buffer
       043D  _message_test_buffer
       04A1  _MOb_buffer
       0582  _Adata
       0583  _Astatus
       0584  _Aformat
       0585  _ParameterWebsite
       0589  _ParamWebsite
       058D  _ParameterName
       0591  _ParamName
       0595  _ParamManuName
       0599  _ParamSoftwareRev
       059D  _ParamBoardRev
       05A1  _ParamProductName
       05A5  _ParameterManu
       05A9  _ParameterSoftware
       05AD  _ParameterBoard
       05B1  _ParameterProduct
       05B5  _MenuName1
       05B9  _MenuName0
       05BD  _MenuName
       05C1  _MenuSet1
       05C5  _MenuSet
       05C9  _Menu3OID
       05CD  _Menu2OID
       05D1  _Menu1OID
       05D5  _Menu0OID
       05D9  _Parameter40
       05DD  _ParamOIDS
       05E1  _Parameter36
       05E5  _Parameter31
       05E9  _Parameter35
       05ED  _Parameter33
       05F1  _Parameter32
       05F5  _Parameter24
       05F9  _Parameter23
       05FD  _Parameter22
       0601  _Parameter21
       0605  _ptone_generation
       0606  _Current_Message_Parameter
       060A  _Current_Message
       070E  _tone_generation
       070F  __bss_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   004C =     76. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\iccv7avr\lib\crtatmega.o	[ crtatmega.s ]
v100w.o	[ v100w.c ]
ADC.o	[ ADC.c ]
eeprom.o	[ eeprom.c ]
altera.o	[ altera.c ]
D6201A.o	[ D6201A.c ]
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

