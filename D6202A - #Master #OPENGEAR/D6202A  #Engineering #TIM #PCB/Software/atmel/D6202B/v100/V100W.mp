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
                             lit   00C0   0601 =   1537. bytes (rel,con,rom)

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
       03A2  _ParamProductName_Message
       03AD  _ParamManuName_Message
       03C3  _Menu0OID_Message
       03D1  _ParamWebsite_Message
       03E7  _ParameterWebsite_Message
       03FC  _ParameterProduct_Message
       0411  _ParameterName_Message
       0423  _ParameterManu_Message
       043D  _ParameterSoftware_Message
       0457  _Parameter22_Message
       0487  _Parameter23_Message
       04B7  _Parameter21_Message
       0530  _Parameter31_Message
       054F  _Parameter310_Message
       057E  _Parameter311_Message
       05AD  _Parameter32_Message
       05DC  _Parameter33_Message
       060B  _Parameter34_Message
       063C  _Parameter35_Message
       0670  _Parameter36_Message
       06A4  _Parameter38_Message
       06C1  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   06C1   014E =    334. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       06C1  __idata_start
       080F  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0810   6D52 =  27986. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0408  __start
       0408  __text_start
       042A  _exit
       042B  _port_init
       0442  _watchdog_init
       0447  _initialization
       0462  _DATA_INITIALIZATION
       046D  _READ_DIP_SWITCHES
       0473  _REFRESH_LEDS
       04B0  _main
       057D  _adc_init
       0588  _AD_CONVERTER_RESULT
       05BB  _AD_CONVERTER_SETUP
       05E8  _ADDRESS_TABLE
       06CC  _EEPROM_initialization
       06D0  _SAVE_DATA
       06E1  _READ_BOARD_ISSUE
       06F4  _ALTERA_RESET
       06FE  _write_data
       070F  _read_data
       071F  _read_data1
       072F  _read_data2
       073F  _ALTERA_read_write
       0757  _ALTERA_read
       07A9  _ALTERA_read_write_data
       07C5  _timer0_init
       07D3  _timer0_ovf_isr
       083F  _timer1_init
       0862  _timer1_ovf_isr
       092C  _can_rx_isr
       0BCA  _CANRX
       0CC3  _getMessageCrc
       0CF0  _getMessageCrc1
       0D1D  _CANreset
       0F65  _CANinit
       0F85  _MultiFrameMessageTransmission
       11D4  _MultiFrameMessageTransmission1
       13BF  _CANTX
       14C5  _CANTX_BUFFER_CHECK
       151F  _MOB_ERROR_CHECKER
       1546  _STANDBY_MODE
       154C  _ENABLE_MODE
       156B  _CAN_FUNCTIONS
       1586  _init_CS8416
       15B4  _CS8416_write_ALL
       15C5  _CS8416_write1
       15D4  _CS8416_write2
       15E3  _CS8416_write_data
       15F4  _CS8416_read1
       1608  _CS8416_read2
       161C  _CS8416_read_data
       162C  _CS8416_READ_LOCK_ALL
       1643  _wait
       164B  _INVERT_DATA
       1657  _MIRROR
       1683  _PARAMETER_UPDATE
       172E  _DATA_SETUP
       1A0E  _CAN_TX_TIMER
       1E57  _DASHBOARD_RESPONSE_SETUP
       36B4  _SAVE_INFORMATION_EEPROM
       36CC  _RESTORE_INFORMATION_EEPROM
       36EB  _MESSAGE_CREATOR_PARAMETER_7B
       3751  _MESSAGE_CREATOR_PARAMETER_7B_RESPONSE
       3798  _MESSAGE_CREATOR_PARAMETER_7C
       37FE  _MESSAGE_CREATOR_PARAMETER_7C_RESPONSE
       3845  _MESSAGE_CREATOR_PARAMETER_7D
       38AB  _MESSAGE_CREATOR_PARAMETER_7D_RESPONSE
       38F2  _PROCESS_MODES
       3933  _PROCESS_EQ_PUSHBUTTONS
       393A  _READ_SWITCHES
       3946  _TRANSLATE_SWITCHES
       395F  _DEBOUNCE_PUSHBUTTONS
       3973  _TRANSLATE_EQ_PUSHBUTTONS
       398F  _ALTERA_write
       3A3F  _strlen
       3A4B  push_xgset300C
       3A50  pop_xgset300C
       3A55  push_xgsetF00C
       3A5C  pop_xgsetF00C
       3A63  push_xgset303C
       3A6A  pop_xgset303C
       3A71  push_xgsetF03C
       3A7A  pop_xgsetF03C
       3A83  asgnblk
       3A9B  _EEPROMread_extIO
       3AA2  _EEPROMwrite_extIO
       3AB1  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   014E =    334. bytes (rel,con,ram)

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
       0201  _paes1_lock
       0202  _paes2_lock
       0203  _peq1_active
       0204  _peq2_active
       0205  _signal_status_change
       0206  _eq1_active
       0207  _eq2_active
       0208  _aes1_lock
       0209  _aes2_lock
       020A  _select1
       020B  _select2
       020C  _pselect1
       020D  _pselect2
       020E  _dashboard_enabled
       020F  _src_select
       0210  _psrc_select
       0211  _ParamSoftwareRev_Message
       021A  _save_settings
       021B  _create_message
       0245  _board_revision
       0246  _input1
       0247  _input2
       0248  _dip_switch_enabled
       0249  _parameter_change
       024A  _parameter_refresh
       024B  _parameter_tx_complete
       024C  _src_reset
       024D  _src_reset_count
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
CAN.o	[ CAN.c ]
cs84xx.o	[ cs84xx.c ]
common.o	[ common.c ]
Dashboard.o	[ Dashboard.c ]
D6202B.o	[ D6202B.c ]
<library>	[ strlen.s, gpushx.s, gpushz.s, gpusha.s, gpushb.s, struct.s, eepromrm169.s, eepromwm169.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

