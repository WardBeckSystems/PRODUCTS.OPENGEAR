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
                             lit   00C0   0603 =   1539. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       00C0  __lit_start
       00C0  _crcTable
       02C0  _MenuName_Message
       02CE  _MenuName1_Message
       02E0  _MenuName0_Message
       02F0  _Menu1OID_Message
       030A  _Menu2OID_Message
       0314  _Menu3OID_Message
       032C  _MenuSet_Message
       0337  _MenuSet1_Message
       0343  _ParamOIDS_Message
       036F  _ParamName_Message
       03A4  _ParamProductName_Message
       03AF  _ParamManuName_Message
       03C5  _Menu0OID_Message
       03D3  _ParamWebsite_Message
       03E9  _ParameterWebsite_Message
       03FE  _ParameterProduct_Message
       0413  _ParameterName_Message
       0425  _ParameterManu_Message
       043F  _ParameterSoftware_Message
       0459  _Parameter22_Message
       0489  _Parameter23_Message
       04B9  _Parameter21_Message
       0532  _Parameter31_Message
       0551  _Parameter310_Message
       0580  _Parameter311_Message
       05AF  _Parameter32_Message
       05DE  _Parameter33_Message
       060D  _Parameter34_Message
       063E  _Parameter35_Message
       0672  _Parameter36_Message
       06A6  _Parameter38_Message
       06C3  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   06C3   014E =    334. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       06C3  __idata_start
       0811  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0812   6D52 =  27986. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0409  __start
       0409  __text_start
       042B  _exit
       042C  _port_init
       0443  _watchdog_init
       0448  _initialization
       0463  _DATA_INITIALIZATION
       046E  _READ_DIP_SWITCHES
       0474  _REFRESH_LEDS
       04B1  _main
       057E  _adc_init
       0589  _AD_CONVERTER_RESULT
       05BC  _AD_CONVERTER_SETUP
       05E9  _ADDRESS_TABLE
       06CD  _EEPROM_initialization
       06D1  _SAVE_DATA
       06E2  _READ_BOARD_ISSUE
       06F5  _ALTERA_RESET
       06FF  _write_data
       0710  _read_data
       0720  _read_data1
       0730  _read_data2
       0740  _ALTERA_read_write
       0758  _ALTERA_read
       07AA  _ALTERA_read_write_data
       07C6  _PROCESS_MODES
       0807  _PROCESS_EQ_PUSHBUTTONS
       080E  _READ_SWITCHES
       081A  _TRANSLATE_SWITCHES
       0833  _DEBOUNCE_PUSHBUTTONS
       0847  _TRANSLATE_EQ_PUSHBUTTONS
       0863  _ALTERA_write
       0913  _timer0_init
       0921  _timer0_ovf_isr
       098D  _timer1_init
       09B0  _timer1_ovf_isr
       0A7A  _can_rx_isr
       0D18  _CANRX
       0E11  _getMessageCrc
       0E3E  _getMessageCrc1
       0E6B  _CANreset
       10B3  _CANinit
       10D3  _MultiFrameMessageTransmission
       1322  _MultiFrameMessageTransmission1
       150D  _CANTX
       1613  _CANTX_BUFFER_CHECK
       166D  _MOB_ERROR_CHECKER
       1694  _STANDBY_MODE
       169A  _ENABLE_MODE
       16B9  _CAN_FUNCTIONS
       16D4  _init_CS8416
       1702  _CS8416_write_ALL
       1713  _CS8416_write1
       1722  _CS8416_write2
       1731  _CS8416_write_data
       1742  _CS8416_read1
       1756  _CS8416_read2
       176A  _CS8416_read_data
       177A  _CS8416_READ_LOCK_ALL
       1791  _wait
       1799  _INVERT_DATA
       17A5  _MIRROR
       17D1  _PARAMETER_UPDATE
       187C  _DATA_SETUP
       1B5C  _CAN_TX_TIMER
       1FA5  _DASHBOARD_RESPONSE_SETUP
       3802  _SAVE_INFORMATION_EEPROM
       381A  _RESTORE_INFORMATION_EEPROM
       3839  _MESSAGE_CREATOR_PARAMETER_7B
       389F  _MESSAGE_CREATOR_PARAMETER_7B_RESPONSE
       38E6  _MESSAGE_CREATOR_PARAMETER_7C
       394C  _MESSAGE_CREATOR_PARAMETER_7C_RESPONSE
       3993  _MESSAGE_CREATOR_PARAMETER_7D
       39F9  _MESSAGE_CREATOR_PARAMETER_7D_RESPONSE
       3A40  _strlen
       3A4C  push_xgset300C
       3A51  pop_xgset300C
       3A56  push_xgsetF00C
       3A5D  pop_xgsetF00C
       3A64  push_xgset303C
       3A6B  pop_xgset303C
       3A72  push_xgsetF03C
       3A7B  pop_xgsetF03C
       3A84  asgnblk
       3A9C  _EEPROMread_extIO
       3AA3  _EEPROMwrite_extIO
       3AB2  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   014E =    334. bytes (rel,con,ram)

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
       020A  _paes1_lock
       020B  _paes2_lock
       020C  _peq1_active
       020D  _peq2_active
       020E  _signal_status_change
       020F  _eq1_active
       0210  _eq2_active
       0211  _aes1_lock
       0212  _aes2_lock
       0213  _select1
       0214  _select2
       0215  _pselect1
       0216  _pselect2
       0217  _dashboard_enabled
       0218  _src_select
       0219  _psrc_select
       021A  _ParamSoftwareRev_Message
       0223  _save_settings
       0224  _create_message
       024E  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   024E   03FE =   1022. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       024E  __bss_start
       024E  _pushbuttons
       024F  _pb_counter
       0250  _pb_release
       0251  _dip_switches
       0252  _ad_result_lower
       0253  _ad_result_upper
       0254  _ALTERA18
       0255  _ALTERA17
       0256  _ALTERA16
       0257  _ALTERA15
       0258  _ALTERA14
       0259  _ALTERA13
       025A  _ALTERA12
       025B  _ALTERA11
       025C  _ALTERA10
       025D  _ALTERA9
       025E  _ALTERA8
       025F  _ALTERA7
       0260  _ALTERA6
       0261  _ALTERA5
       0262  _ALTERA4
       0263  _ALTERA3
       0264  _ALTERA2
       0265  _ALTERA1
       0266  _ALTERA_BUFFER_in
       027E  _ALTERA_BUFFER_out
       0296  _CANPAGE_temp
       0297  _dashboard_counter_buffer
       035F  _canbus_status_buffer
       036E  _message_test_buffer
       03D2  _MOb_buffer
       04B3  _Adata
       04B4  _Astatus
       04B5  _Aformat
       04B6  _Current_Message_Parameter
       04BA  _ParameterWebsite
       04BE  _ParamWebsite
       04C2  _ParameterName
       04C6  _ParamName
       04CA  _ParamManuName
       04CE  _ParamSoftwareRev
       04D2  _ParamBoardRev
       04D6  _ParamProductName
       04DA  _ParameterManu
       04DE  _ParameterSoftware
       04E2  _ParameterBoard
       04E6  _ParameterProduct
       04EA  _MenuName1
       04EE  _MenuName0
       04F2  _MenuName
       04F6  _MenuSet1
       04FA  _MenuSet
       04FE  _Menu3OID
       0502  _Menu2OID
       0506  _Menu1OID
       050A  _Menu0OID
       050E  _Parameter38
       0512  _ParamOIDS
       0516  _Parameter36
       051A  _Parameter34
       051E  _Parameter33
       0522  _Parameter32
       0526  _Parameter311
       052A  _Parameter310
       052E  _Parameter31
       0532  _Parameter35
       0536  _Parameter23
       053A  _Parameter22
       053E  _Parameter21
       0542  _ptone_generation2
       0543  _ptone_generation1
       0544  _Current_Message
       0648  _pmode
       0649  _mode
       064A  _tone_generation2
       064B  _tone_generation1
       064C  __bss_end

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
<library>	[ strlen.s, gpushx.s, gpushz.s, gpusha.s, gpushb.s, struct.s, eepromrm169.s, eepromwm169.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

