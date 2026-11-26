NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             lit   0094   041D =   1053. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0094  __lit_start
       0094  _crcTable
       0294  _MenuName_Message
       02A2  _MenuName1_Message
       02B4  _MenuName0_Message
       02C4  _Menu1OID_Message
       02CA  _Menu2OID_Message
       02D2  _MenuSet_Message
       02DD  _MenuSet1_Message
       02E9  _ParamOIDS_Message
       02FD  _ParamManuName_Message
       0313  _Menu0OID_Message
       0321  _ParamWebsite_Message
       0337  _ParameterWebsite_Message
       034C  _ParameterProduct_Message
       0361  _ParameterName_Message
       0373  _ParameterManu_Message
       038D  _ParameterSoftware_Message
       03A7  _ParamProductName_Message
       03B2  _ParamName_Message
       03E2  _Parameter21_Message
       045B  _Parameter22_Message
       0489  _Parameter32_Message
       04B1  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   04B1   0117 =    279. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       04B1  __idata_start
       05C8  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   05C8   3E58 =  15960. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       02E4  __start
       02E4  __text_start
       0306  _exit
       0307  _port_init
       031D  _watchdog_init
       0322  _initialization
       033D  _DATA_INITIALIZATION
       0348  _READ_DIP_SWITCHES
       034E  _REFRESH_LEDS
       036D  _main
       03DD  _adc_init
       03E8  _AD_CONVERTER_RESULT
       0411  _AD_CONVERTER_SETUP
       0445  _ADDRESS_TABLE
       0529  _EEPROM_initialization
       052D  _SAVE_DATA
       053E  _READ_BOARD_ISSUE
       0551  _ALTERA_RESET
       055B  _write_data
       056C  _read_data
       057C  _read_data1
       058C  _read_data2
       059C  _ALTERA_read_write
       05B4  _ALTERA_read
       0606  _ALTERA_read_write_data
       0622  _PROCESS_MODES
       0634  _PROCESS_EQ_PUSHBUTTONS
       063B  _READ_SWITCHES
       0642  _TRANSLATE_SWITCHES
       065B  _DEBOUNCE_PUSHBUTTONS
       066F  _TRANSLATE_EQ_PUSHBUTTONS
       0681  _ALTERA_write
       069D  _timer0_init
       06AB  _timer0_ovf_isr
       0717  _timer1_init
       073A  _timer1_ovf_isr
       0804  _can_rx_isr
       0AA3  _CANRX
       0B9C  _getMessageCrc
       0BC9  _getMessageCrc1
       0BF6  _CANreset
       0E3E  _CANinit
       0E5E  _MultiFrameMessageTransmission
       10AD  _MultiFrameMessageTransmission1
       1298  _CANTX
       139E  _CANTX_BUFFER_CHECK
       13F8  _MOB_ERROR_CHECKER
       1420  _STANDBY_MODE
       1426  _ENABLE_MODE
       1445  _CAN_FUNCTIONS
       1460  _init_CS8416
       1477  _CS8416_write_ALL
       1486  _CS8416_write1
       1495  _CS8416_write_data
       14A6  _CS8416_read1
       14BA  _CS8416_read_data
       14CA  _CS8416_READ_LOCK_ALL
       14D9  _wait
       14E1  _INVERT_DATA
       14ED  _MIRROR
       1519  _DATA_SETUP
       1718  _PARAMETER_UPDATE
       1762  _CAN_TX_TIMER
       193E  _DASHBOARD_RESPONSE_SETUP
       21AA  push_xgset300C
       21AF  pop_xgset300C
       21B4  push_xgsetF00C
       21BB  pop_xgsetF00C
       21C2  push_xgset303C
       21C9  pop_xgset303C
       21D0  push_xgsetF03C
       21D9  pop_xgsetF03C
       21E2  asgnblk
       21FA  _EEPROMread_extIO
       2201  _EEPROMwrite_extIO
       2210  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0117 =    279. bytes (rel,con,ram)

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
       0114  _parameter_change
       0115  _parameter_refresh
       0116  _parameter_tx_complete
       0117  _destination_address
       0118  _message_type
       0119  _message_type_response
       011A  _length
       011B  _flags
       011C  _frame_count
       011D  _mob_temp
       011E  _allow_tx
       011F  _completed_CAN_tx
       0120  _command_response
       0121  _start_parameter_dump
       0122  _time_elasped
       0126  _timer_constant
       012A  _message_index
       012B  _MOB_test_buffer
       018F  _MOB_test_index
       0190  _MOB_read_buffer
       01F4  _source_test_index
       01F5  _canbus_status
       01F6  _canbus_status_page_hold
       01F7  _reboot_device
       01F8  _pointer_index
       01F9  _interrupt_counter
       01FB  _dashboard_initializing
       01FC  _tx_interrupt_counter
       01FE  _can_data_rx
       0200  _dashboard_index
       0201  _MOB_error_counter
       0203  _dashboard_count
       0204  _MOB_buffer_free
       0205  _MOB_error
       0206  _lock_status
       0207  _lock_counter
       0209  _ParamSoftwareRev_Message
       0212  _signal_status_change
       0213  _aes1_lock
       0214  _paes1_lock
       0215  _eq1_active
       0216  _peq1_active
       0217  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0217   02C6 =    710. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0217  __bss_start
       0217  _pushbuttons
       0218  _pb_counter
       0219  _pb_release
       021A  _dip_switches
       021B  _ALTERA18
       021C  _ALTERA17
       021D  _ALTERA16
       021E  _ALTERA15
       021F  _ALTERA14
       0220  _ALTERA13
       0221  _ALTERA12
       0222  _ALTERA11
       0223  _ALTERA10
       0224  _ALTERA9
       0225  _ALTERA8
       0226  _ALTERA7
       0227  _ALTERA6
       0228  _ALTERA5
       0229  _ALTERA4
       022A  _ALTERA3
       022B  _ALTERA2
       022C  _ALTERA1
       022D  _ALTERA_BUFFER_in
       0245  _ALTERA_BUFFER_out
       025D  _CANPAGE_temp
       025E  _dashboard_counter_buffer
       0326  _canbus_status_buffer
       0335  _message_test_buffer
       0399  _MOb_buffer
       047A  _Adata
       047B  _Astatus
       047C  _Aformat
       047D  _ParameterWebsite
       0481  _ParamWebsite
       0485  _ParameterName
       0489  _ParamName
       048D  _ParamManuName
       0491  _ParamSoftwareRev
       0495  _ParamBoardRev
       0499  _ParamProductName
       049D  _ParameterManu
       04A1  _ParameterSoftware
       04A5  _ParameterBoard
       04A9  _ParameterProduct
       04AD  _MenuName1
       04B1  _MenuName0
       04B5  _MenuName
       04B9  _MenuSet1
       04BD  _MenuSet
       04C1  _Menu2OID
       04C5  _Menu1OID
       04C9  _Menu0OID
       04CD  _ParamOIDS
       04D1  _Parameter32
       04D5  _Parameter22
       04D9  _Parameter21
       04DD  __bss_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   004C =     76. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\iccv7avr715\lib\crtatmega.o	[ crtatmega.s ]
v100w.o	[ v100w.c ]
ADC.o	[ ADC.c ]
eeprom.o	[ eeprom.c ]
altera.o	[ altera.c ]
D6201A.o	[ D6201A.c ]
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

