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
                             lit   00C0   0590 =   1424. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       00C0  __lit_start
       00C0  _crcTable
       02C0  _MenuName_Message
       02CE  _MenuName1_Message
       02E0  _MenuName0_Message
       02F0  _Menu1OID_Message
       0302  _Menu2OID_Message
       030C  _Menu3OID_Message
       031C  _MenuSet_Message
       0327  _MenuSet1_Message
       0333  _ParamOIDS_Message
       0355  _ParamName_Message
       038A  _ParamProductName_Message
       0395  _ParamManuName_Message
       03AB  _Menu0OID_Message
       03B9  _ParamWebsite_Message
       03CF  _ParameterWebsite_Message
       03E4  _ParameterProduct_Message
       03F9  _ParameterName_Message
       040B  _ParameterManu_Message
       0425  _ParameterSoftware_Message
       043F  _Parameter22_Message
       046F  _Parameter23_Message
       049F  _Parameter21_Message
       0518  _Parameter31_Message
       0537  _Parameter310_Message
       0558  _Parameter311_Message
       058A  _Parameter32_Message
       05B3  _Parameter33_Message
       05DC  _Parameter35_Message
       0616  _Parameter36_Message
       0650  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   0650   0120 =    288. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0650  __idata_start
       0770  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0770   5C36 =  23606. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       03B8  __text_start
       03B8  __start
       03DA  _exit
       03DB  _port_init
       03F1  _watchdog_init
       03F6  _initialization
       0411  _DATA_INITIALIZATION
       041C  _READ_DIP_SWITCHES
       0422  _REFRESH_LEDS
       045F  _main
       0519  _adc_init
       0524  _AD_CONVERTER_RESULT
       054D  _AD_CONVERTER_SETUP
       0581  _ADDRESS_TABLE
       0665  _EEPROM_initialization
       0669  _SAVE_DATA
       067A  _READ_BOARD_ISSUE
       068D  _ALTERA_RESET
       0697  _write_data
       06A8  _read_data
       06B8  _read_data1
       06C8  _read_data2
       06D8  _ALTERA_read_write
       06F0  _ALTERA_read
       0742  _ALTERA_read_write_data
       075E  _PROCESS_MODES
       078F  _PROCESS_EQ_PUSHBUTTONS
       0796  _READ_SWITCHES
       07A2  _TRANSLATE_SWITCHES
       07BB  _DEBOUNCE_PUSHBUTTONS
       07CF  _TRANSLATE_EQ_PUSHBUTTONS
       07EB  _ALTERA_write
       085B  _timer0_init
       0869  _timer0_ovf_isr
       08D5  _timer1_init
       08F8  _timer1_ovf_isr
       09C2  _can_rx_isr
       0C60  _CANRX
       0D59  _getMessageCrc
       0D86  _getMessageCrc1
       0DB3  _CANreset
       0FFB  _CANinit
       101B  _MultiFrameMessageTransmission
       126A  _MultiFrameMessageTransmission1
       1455  _CANTX
       155B  _CANTX_BUFFER_CHECK
       15B5  _MOB_ERROR_CHECKER
       15DC  _STANDBY_MODE
       15E2  _ENABLE_MODE
       1601  _CAN_FUNCTIONS
       161C  _init_CS8416
       1634  _CS8416_write_ALL
       1645  _CS8416_write1
       1654  _CS8416_write2
       1663  _CS8416_write_data
       1674  _CS8416_read1
       1688  _CS8416_read2
       169C  _CS8416_read_data
       16AC  _CS8416_READ_LOCK_ALL
       16C3  _wait
       16CB  _INVERT_DATA
       16D7  _MIRROR
       1703  _PARAMETER_UPDATE
       179F  _DATA_SETUP
       1A53  _CAN_TX_TIMER
       1E82  _DASHBOARD_RESPONSE_SETUP
       3129  _SAVE_INFORMATION_EEPROM
       3147  _RESTORE_INFORMATION_EEPROM
       316D  push_xgset300C
       3172  pop_xgset300C
       3177  push_xgsetF00C
       317E  pop_xgsetF00C
       3185  push_xgset303C
       318C  pop_xgset303C
       3193  push_xgsetF03C
       319C  pop_xgsetF03C
       31A5  asgnblk
       31BD  _EEPROMread_extIO
       31C4  _EEPROMwrite_extIO
       31D3  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0120 =    288. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  _eq_pushbuttons
       0100  __data_start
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
       0116  _destination_address
       0117  _message_type
       0118  _message_type_response
       0119  _length
       011A  _flags
       011B  _frame_count
       011C  _mob_temp
       011D  _allow_tx
       011E  _completed_CAN_tx
       011F  _command_response
       0120  _start_parameter_dump
       0121  _time_elasped
       0125  _timer_constant
       0129  _message_index
       012A  _MOB_test_buffer
       018E  _MOB_test_index
       018F  _MOB_read_buffer
       01F3  _source_test_index
       01F4  _canbus_status
       01F5  _canbus_status_page_hold
       01F6  _reboot_device
       01F7  _pointer_index
       01F8  _interrupt_counter
       01FA  _dashboard_initializing
       01FB  _tx_interrupt_counter
       01FD  _can_data_rx
       01FF  _dashboard_index
       0200  _MOB_error_counter
       0202  _dashboard_count
       0203  _MOB_buffer_free
       0204  _MOB_error
       0205  _lock_status
       0206  _lock_counter
       0208  _paes1_lock
       0209  _paes2_lock
       020A  _peq1_active
       020B  _peq2_active
       020C  _signal_status_change
       020D  _eq1_active
       020E  _eq2_active
       020F  _aes1_lock
       0210  _aes2_lock
       0211  _select1
       0212  _select2
       0213  _pselect1
       0214  _pselect2
       0215  _dashboard_enabled
       0216  _ParamSoftwareRev_Message
       021F  _save_settings
       0220  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0220   02EA =    746. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0220  _pushbuttons
       0220  __bss_start
       0221  _pb_counter
       0222  _pb_release
       0223  _dip_switches
       0224  _ALTERA18
       0225  _ALTERA17
       0226  _ALTERA16
       0227  _ALTERA15
       0228  _ALTERA14
       0229  _ALTERA13
       022A  _ALTERA12
       022B  _ALTERA11
       022C  _ALTERA10
       022D  _ALTERA9
       022E  _ALTERA8
       022F  _ALTERA7
       0230  _ALTERA6
       0231  _ALTERA5
       0232  _ALTERA4
       0233  _ALTERA3
       0234  _ALTERA2
       0235  _ALTERA1
       0236  _ALTERA_BUFFER_in
       024E  _ALTERA_BUFFER_out
       0266  _CANPAGE_temp
       0267  _dashboard_counter_buffer
       032F  _canbus_status_buffer
       033E  _message_test_buffer
       03A2  _MOb_buffer
       0483  _Adata
       0484  _Astatus
       0485  _Aformat
       0486  _ParameterWebsite
       048A  _ParamWebsite
       048E  _ParameterName
       0492  _ParamName
       0496  _ParamManuName
       049A  _ParamSoftwareRev
       049E  _ParamBoardRev
       04A2  _ParamProductName
       04A6  _ParameterManu
       04AA  _ParameterSoftware
       04AE  _ParameterBoard
       04B2  _ParameterProduct
       04B6  _MenuName1
       04BA  _MenuName0
       04BE  _MenuName
       04C2  _MenuSet1
       04C6  _MenuSet
       04CA  _Menu3OID
       04CE  _Menu2OID
       04D2  _Menu1OID
       04D6  _Menu0OID
       04DA  _ParamOIDS
       04DE  _Parameter36
       04E2  _Parameter33
       04E6  _Parameter32
       04EA  _Parameter311
       04EE  _Parameter310
       04F2  _Parameter31
       04F6  _Parameter35
       04FA  _Parameter23
       04FE  _Parameter22
       0502  _Parameter21
       0506  _ptone_generation2
       0507  _ptone_generation1
       0508  _tone_generation2
       0509  _tone_generation1
       050A  __bss_end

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
<library>	[ gpushx.s, gpushz.s, gpusha.s, gpushb.s, struct.s, eepromrm169.s, eepromwm169.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

