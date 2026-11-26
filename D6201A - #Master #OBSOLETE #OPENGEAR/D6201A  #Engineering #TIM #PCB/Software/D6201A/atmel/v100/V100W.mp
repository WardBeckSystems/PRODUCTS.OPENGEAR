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
                             lit   00C0   049D =   1181. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       00C0  __lit_start
       00C0  _crcTable
       02C0  _MenuName_Message
       02CE  _MenuName1_Message
       02E0  _MenuName0_Message
       02F0  _Menu1OID_Message
       02F8  _Menu3OID_Message
       0300  _Menu2OID_Message
       0308  _MenuSet_Message
       0313  _MenuSet1_Message
       031F  _ParamOIDS_Message
       033B  _ParamManuName_Message
       034E  _Menu0OID_Message
       035A  _ParamProductName_Message
       0363  _ParamWebsite_Message
       0379  _ParameterWebsite_Message
       038E  _ParameterProduct_Message
       03A3  _ParameterName_Message
       03B5  _ParameterManu_Message
       03CB  _ParameterSoftware_Message
       03E5  _ParamName_Message
       0415  _Parameter21_Message
       048E  _Parameter22_Message
       04E2  _Parameter31_Message
       0501  _Parameter32_Message
       0529  _Parameter35_Message
       055D  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   055D   011B =    283. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       055D  __idata_start
       0678  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0678   4712 =  18194. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       033C  __text_start
       033C  __start
       035E  _exit
       035F  _port_init
       0375  _watchdog_init
       037A  _initialization
       0395  _DATA_INITIALIZATION
       03A0  _READ_DIP_SWITCHES
       03A6  _REFRESH_LEDS
       03C5  _main
       0459  _adc_init
       0464  _AD_CONVERTER_RESULT
       048D  _AD_CONVERTER_SETUP
       04C1  _ADDRESS_TABLE
       05A5  _EEPROM_initialization
       05A9  _SAVE_DATA
       05BA  _READ_BOARD_ISSUE
       05CD  _ALTERA_RESET
       05D7  _write_data
       05E8  _read_data
       05F8  _read_data1
       0608  _read_data2
       0618  _ALTERA_read_write
       0630  _ALTERA_read
       0682  _ALTERA_read_write_data
       069E  _PROCESS_MODES
       06B0  _PROCESS_EQ_PUSHBUTTONS
       06B7  _READ_SWITCHES
       06BE  _TRANSLATE_SWITCHES
       06D7  _DEBOUNCE_PUSHBUTTONS
       06EB  _TRANSLATE_EQ_PUSHBUTTONS
       06FD  _ALTERA_write
       073B  _timer0_init
       0749  _timer0_ovf_isr
       07B5  _timer1_init
       07D8  _timer1_ovf_isr
       08A2  _can_rx_isr
       0B40  _CANRX
       0C39  _getMessageCrc
       0C66  _getMessageCrc1
       0C93  _CANreset
       0EDB  _CANinit
       0EFB  _MultiFrameMessageTransmission
       114A  _MultiFrameMessageTransmission1
       1335  _CANTX
       143B  _CANTX_BUFFER_CHECK
       1495  _MOB_ERROR_CHECKER
       14BC  _STANDBY_MODE
       14C2  _ENABLE_MODE
       14E1  _CAN_FUNCTIONS
       14FC  _init_CS8416
       1513  _CS8416_write_ALL
       1522  _CS8416_write1
       1531  _CS8416_write_data
       1542  _CS8416_read1
       1556  _CS8416_read_data
       1566  _CS8416_READ_LOCK_ALL
       1575  _wait
       157D  _INVERT_DATA
       1589  _MIRROR
       15B5  _DATA_SETUP
       17F7  _PARAMETER_UPDATE
       1851  _CAN_TX_TIMER
       1A94  _DASHBOARD_RESPONSE_SETUP
       2644  _SAVE_INFORMATION_EEPROM
       2650  _RESTORE_INFORMATION_EEPROM
       265F  push_xgset300C
       2664  pop_xgset300C
       2669  push_xgsetF00C
       2670  pop_xgsetF00C
       2677  push_xgset303C
       267E  pop_xgset303C
       2685  push_xgsetF03C
       268E  pop_xgsetF03C
       2697  asgnblk
       26AF  _EEPROMread_extIO
       26B6  _EEPROMwrite_extIO
       26C5  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   011B =    283. bytes (rel,con,ram)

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
       020C  _ParamSoftwareRev_Message
       0215  _signal_status_change
       0216  _aes1_lock
       0217  _paes1_lock
       0218  _save_settings
       0219  _eq1_active
       021A  _peq1_active
       021B  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   021B   02DC =    732. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       021B  __bss_start
       021B  _pushbuttons
       021C  _pb_counter
       021D  _pb_release
       021E  _dip_switches
       021F  _ALTERA18
       0220  _ALTERA17
       0221  _ALTERA16
       0222  _ALTERA15
       0223  _ALTERA14
       0224  _ALTERA13
       0225  _ALTERA12
       0226  _ALTERA11
       0227  _ALTERA10
       0228  _ALTERA9
       0229  _ALTERA8
       022A  _ALTERA7
       022B  _ALTERA6
       022C  _ALTERA5
       022D  _ALTERA4
       022E  _ALTERA3
       022F  _ALTERA2
       0230  _ALTERA1
       0231  _ALTERA_BUFFER_in
       0249  _ALTERA_BUFFER_out
       0261  _CANPAGE_temp
       0262  _dashboard_counter_buffer
       032A  _canbus_status_buffer
       0339  _message_test_buffer
       039D  _MOb_buffer
       047E  _Adata
       047F  _Astatus
       0480  _Aformat
       0481  _ParameterWebsite
       0485  _ParamWebsite
       0489  _ParameterName
       048D  _ParamName
       0491  _ParamManuName
       0495  _ParamSoftwareRev
       0499  _ParamBoardRev
       049D  _ParamProductName
       04A1  _ParameterManu
       04A5  _ParameterSoftware
       04A9  _ParameterBoard
       04AD  _ParameterProduct
       04B1  _MenuName1
       04B5  _MenuName0
       04B9  _MenuName
       04BD  _MenuSet1
       04C1  _MenuSet
       04C5  _Menu3OID
       04C9  _Menu2OID
       04CD  _Menu1OID
       04D1  _Menu0OID
       04D5  _ParamOIDS
       04D9  _Parameter31
       04DD  _Parameter35
       04E1  _Parameter33
       04E5  _Parameter32
       04E9  _Parameter23
       04ED  _Parameter22
       04F1  _Parameter21
       04F5  _ptone_generation
       04F6  _tone_generation
       04F7  __bss_end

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
<library>	[ gpushx.s, gpushz.s, gpusha.s, gpushb.s, struct.s, eepromrm169.s, eepromwm169.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

