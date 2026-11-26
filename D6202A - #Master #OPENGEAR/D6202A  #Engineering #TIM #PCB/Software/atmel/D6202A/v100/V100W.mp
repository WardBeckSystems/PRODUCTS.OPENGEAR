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
                             lit   00C0   04CC =   1228. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       00C0  _crcTable
       00C0  __lit_start
       02C0  _MenuName_Message
       02CE  _MenuName1_Message
       02E0  _MenuName0_Message
       02F0  _Menu1OID_Message
       02FA  _Menu3OID_Message
       0304  _Menu2OID_Message
       030C  _MenuSet_Message
       0317  _MenuSet1_Message
       0323  _ParamOIDS_Message
       0341  _ParamManuName_Message
       0357  _Menu0OID_Message
       0365  _ParamProductName_Message
       0370  _ParamWebsite_Message
       0386  _ParameterWebsite_Message
       039B  _ParameterProduct_Message
       03B0  _ParameterName_Message
       03C2  _ParameterManu_Message
       03D8  _ParameterSoftware_Message
       03F2  _ParamName_Message
       0420  _Parameter21_Message
       0499  _Parameter22_Message
       04ED  _Parameter31_Message
       050C  _Parameter32_Message
       053B  _Parameter35_Message
       056F  _Parameter36_Message
       058C  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   058C   011A =    282. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       058C  __idata_start
       06A6  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   06A6   4968 =  18792. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0353  __start
       0353  __text_start
       0375  _exit
       0376  _port_init
       038D  _watchdog_init
       0392  _initialization
       03AD  _DATA_INITIALIZATION
       03B8  _READ_DIP_SWITCHES
       03BE  _REFRESH_LEDS
       03DD  _main
       0471  _adc_init
       047C  _AD_CONVERTER_RESULT
       04AF  _AD_CONVERTER_SETUP
       04DC  _ADDRESS_TABLE
       05C0  _EEPROM_initialization
       05C4  _SAVE_DATA
       05D5  _READ_BOARD_ISSUE
       05E8  _ALTERA_RESET
       05F2  _write_data
       0603  _read_data
       0613  _read_data1
       0623  _read_data2
       0633  _ALTERA_read_write
       064B  _ALTERA_read
       069D  _ALTERA_read_write_data
       06B9  _timer0_init
       06C7  _timer0_ovf_isr
       0733  _timer1_init
       0756  _timer1_ovf_isr
       0820  _can_rx_isr
       0ABE  _CANRX
       0BB7  _getMessageCrc
       0BE4  _getMessageCrc1
       0C11  _CANreset
       0E59  _CANinit
       0E79  _MultiFrameMessageTransmission
       10C8  _MultiFrameMessageTransmission1
       12B3  _CANTX
       13B9  _CANTX_BUFFER_CHECK
       1413  _MOB_ERROR_CHECKER
       143A  _STANDBY_MODE
       1440  _ENABLE_MODE
       145F  _CAN_FUNCTIONS
       147A  _init_CS8416
       14A6  _CS8416_write_ALL
       14B5  _CS8416_write1
       14C4  _CS8416_write_data
       14D5  _CS8416_read1
       14E9  _CS8416_read_data
       14F9  _CS8416_READ_LOCK_ALL
       1508  _wait
       1510  _INVERT_DATA
       151C  _MIRROR
       1548  _DATA_SETUP
       17A4  _PARAMETER_UPDATE
       17FE  _CAN_TX_TIMER
       1A41  _DASHBOARD_RESPONSE_SETUP
       26FF  _SAVE_INFORMATION_EEPROM
       270B  _RESTORE_INFORMATION_EEPROM
       271A  _PROCESS_MODES
       272F  _PROCESS_EQ_PUSHBUTTONS
       2736  _READ_SWITCHES
       2742  _TRANSLATE_SWITCHES
       275B  _DEBOUNCE_PUSHBUTTONS
       276F  _TRANSLATE_EQ_PUSHBUTTONS
       2781  _ALTERA_write
       27A1  push_xgset300C
       27A6  pop_xgset300C
       27AB  push_xgsetF00C
       27B2  pop_xgsetF00C
       27B9  push_xgset303C
       27C0  pop_xgset303C
       27C7  push_xgsetF03C
       27D0  pop_xgsetF03C
       27D9  asgnblk
       27F1  _EEPROMread_extIO
       27F8  _EEPROMwrite_extIO
       2807  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   011A =    282. bytes (rel,con,ram)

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
       010F  _destination_address
       0110  _message_type
       0111  _message_type_response
       0112  _length
       0113  _flags
       0114  _frame_count
       0115  _mob_temp
       0116  _allow_tx
       0117  _completed_CAN_tx
       0118  _command_response
       0119  _start_parameter_dump
       011A  _time_elasped
       011E  _timer_constant
       0122  _message_index
       0123  _MOB_test_buffer
       0187  _MOB_test_index
       0188  _MOB_read_buffer
       01EC  _source_test_index
       01ED  _canbus_status
       01EE  _canbus_status_page_hold
       01EF  _reboot_device
       01F0  _pointer_index
       01F1  _interrupt_counter
       01F3  _dashboard_initializing
       01F4  _tx_interrupt_counter
       01F6  _can_data_rx
       01F8  _dashboard_index
       01F9  _MOB_error_counter
       01FB  _dashboard_count
       01FC  _MOB_buffer_free
       01FD  _MOB_error
       01FE  _lock_status
       01FF  _lock_counter
       0201  _dashboard_enabled
       0202  _ParamSoftwareRev_Message
       020B  _signal_status_change
       020C  _aes1_lock
       020D  _paes1_lock
       020E  _save_settings
       020F  _eq1_active
       0210  _peq1_active
       0211  _board_revision
       0212  _input1
       0213  _input2
       0214  _dip_switch_enabled
       0215  _parameter_change
       0216  _parameter_refresh
       0217  _parameter_tx_complete
       0218  _src_reset
       0219  _src_reset_count
       021A  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   021A   02E2 =    738. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       021A  _pushbuttons
       021A  __bss_start
       021B  _pb_counter
       021C  _pb_release
       021D  _dip_switches
       021E  _ad_result_lower
       021F  _ad_result_upper
       0220  _ALTERA18
       0221  _ALTERA17
       0222  _ALTERA16
       0223  _ALTERA15
       0224  _ALTERA14
       0225  _ALTERA13
       0226  _ALTERA12
       0227  _ALTERA11
       0228  _ALTERA10
       0229  _ALTERA9
       022A  _ALTERA8
       022B  _ALTERA7
       022C  _ALTERA6
       022D  _ALTERA5
       022E  _ALTERA4
       022F  _ALTERA3
       0230  _ALTERA2
       0231  _ALTERA1
       0232  _ALTERA_BUFFER_in
       024A  _ALTERA_BUFFER_out
       0262  _CANPAGE_temp
       0263  _dashboard_counter_buffer
       032B  _canbus_status_buffer
       033A  _message_test_buffer
       039E  _MOb_buffer
       047F  _Adata
       0480  _Astatus
       0481  _Aformat
       0482  _ParameterWebsite
       0486  _ParamWebsite
       048A  _ParameterName
       048E  _ParamName
       0492  _ParamManuName
       0496  _ParamSoftwareRev
       049A  _ParamBoardRev
       049E  _ParamProductName
       04A2  _ParameterManu
       04A6  _ParameterSoftware
       04AA  _ParameterBoard
       04AE  _ParameterProduct
       04B2  _MenuName1
       04B6  _MenuName0
       04BA  _MenuName
       04BE  _MenuSet1
       04C2  _MenuSet
       04C6  _Menu3OID
       04CA  _Menu2OID
       04CE  _Menu1OID
       04D2  _Menu0OID
       04D6  _ParamOIDS
       04DA  _Parameter36
       04DE  _Parameter31
       04E2  _Parameter35
       04E6  _Parameter33
       04EA  _Parameter32
       04EE  _Parameter23
       04F2  _Parameter22
       04F6  _Parameter21
       04FA  _ptone_generation
       04FB  _tone_generation
       04FC  __bss_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   004C =     76. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\iccv7avr\lib\crtatmega.o	[ crtatmega.s ]
v100w.o	[ v100w.c ]
ADC.o	[ ADC.c ]
eeprom.o	[ eeprom.c ]
altera.o	[ altera.c ]
CAN.o	[ CAN.c ]
cs84xx.o	[ cs84xx.c ]
common.o	[ common.c ]
Dashboard.o	[ Dashboard.c ]
D6202B.o	[ D6202B.c ]
<library>	[ gpushx.s, gpushz.s, gpusha.s, gpushb.s, struct.s, eepromrm169.s, eepromwm169.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

