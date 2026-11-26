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
                             lit   00C0   04CD =   1229. bytes (rel,con,rom)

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
       0354  _Menu0OID_Message
       0360  _ParamProductName_Message
       036F  _ParamWebsite_Message
       0385  _ParameterWebsite_Message
       039A  _ParameterProduct_Message
       03AF  _ParameterName_Message
       03C1  _ParameterManu_Message
       03D7  _ParameterSoftware_Message
       03F1  _ParamName_Message
       0421  _Parameter21_Message
       049A  _Parameter22_Message
       04EE  _Parameter31_Message
       050D  _Parameter32_Message
       053C  _Parameter35_Message
       0570  _Parameter36_Message
       058D  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   058D   011B =    283. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       058D  __idata_start
       06A8  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   06A8   4B58 =  19288. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0354  __start
       0354  __text_start
       0376  _exit
       0377  _port_init
       038E  _watchdog_init
       0393  _initialization
       03AE  _DATA_INITIALIZATION
       03B9  _READ_DIP_SWITCHES
       03BF  _REFRESH_LEDS
       03DE  _main
       0503  _adc_init
       050E  _AD_CONVERTER_RESULT
       0541  _AD_CONVERTER_SETUP
       056E  _ADDRESS_TABLE
       0652  _EEPROM_initialization
       0656  _SAVE_DATA
       0667  _READ_BOARD_ISSUE
       067A  _ALTERA_RESET
       0684  _write_data
       0695  _read_data
       06A5  _read_data1
       06B5  _read_data2
       06C5  _ALTERA_read_write
       06DD  _ALTERA_read
       072F  _ALTERA_read_write_data
       074B  _PROCESS_MODES
       075D  _PROCESS_EQ_PUSHBUTTONS
       0764  _READ_SWITCHES
       076B  _TRANSLATE_SWITCHES
       0784  _DEBOUNCE_PUSHBUTTONS
       0798  _TRANSLATE_EQ_PUSHBUTTONS
       07AA  _ALTERA_write
       07C7  _timer0_init
       07D5  _timer0_ovf_isr
       0841  _timer1_init
       0864  _timer1_ovf_isr
       092E  _can_rx_isr
       0BCC  _CANRX
       0CC5  _getMessageCrc
       0CF2  _getMessageCrc1
       0D1F  _CANreset
       0F67  _CANinit
       0F87  _MultiFrameMessageTransmission
       11D6  _MultiFrameMessageTransmission1
       13C1  _CANTX
       14C7  _CANTX_BUFFER_CHECK
       1521  _MOB_ERROR_CHECKER
       1548  _STANDBY_MODE
       154E  _ENABLE_MODE
       156D  _CAN_FUNCTIONS
       1588  _init_CS8416
       15B4  _CS8416_write_ALL
       15C3  _CS8416_write1
       15D2  _CS8416_write_data
       15E3  _CS8416_read1
       15F7  _CS8416_read_data
       1607  _CS8416_READ_LOCK_ALL
       1616  _wait
       161E  _INVERT_DATA
       162A  _MIRROR
       1656  _DATA_SETUP
       18B1  _PARAMETER_UPDATE
       190B  _CAN_TX_TIMER
       1B4E  _DASHBOARD_RESPONSE_SETUP
       280C  _SAVE_INFORMATION_EEPROM
       2818  _RESTORE_INFORMATION_EEPROM
       2827  div32u
       2829  mod32u
       282D  div32s
       282F  mod32s
       285B  long_div_prolog
       286E  long_div_epilog
       287E  tst_R16_R19
       2883  tst_R24_R27
       2888  neg_R24_R27
       2891  push_xgset300C
       2896  pop_xgset300C
       289B  push_xgsetF00C
       28A2  pop_xgsetF00C
       28A9  push_xgset303C
       28B0  pop_xgset303C
       28B7  push_xgsetF03C
       28C0  pop_xgsetF03C
       28C9  neg32
       28D2  asgnblk
       28EA  _EEPROMread_extIO
       28F1  _EEPROMwrite_extIO
       2900  __text_end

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
                             bss   021B   02E2 =    738. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       021B  _pushbuttons
       021B  __bss_start
       021C  _pb_counter
       021D  _pb_release
       021E  _dip_switches
       021F  _ad_result_lower
       0220  _ad_result_upper
       0221  _ALTERA18
       0222  _ALTERA17
       0223  _ALTERA16
       0224  _ALTERA15
       0225  _ALTERA14
       0226  _ALTERA13
       0227  _ALTERA12
       0228  _ALTERA11
       0229  _ALTERA10
       022A  _ALTERA9
       022B  _ALTERA8
       022C  _ALTERA7
       022D  _ALTERA6
       022E  _ALTERA5
       022F  _ALTERA4
       0230  _ALTERA3
       0231  _ALTERA2
       0232  _ALTERA1
       0233  _ALTERA_BUFFER_in
       024B  _ALTERA_BUFFER_out
       0263  _CANPAGE_temp
       0264  _dashboard_counter_buffer
       032C  _canbus_status_buffer
       033B  _message_test_buffer
       039F  _MOb_buffer
       0480  _Adata
       0481  _Astatus
       0482  _Aformat
       0483  _ParameterWebsite
       0487  _ParamWebsite
       048B  _ParameterName
       048F  _ParamName
       0493  _ParamManuName
       0497  _ParamSoftwareRev
       049B  _ParamBoardRev
       049F  _ParamProductName
       04A3  _ParameterManu
       04A7  _ParameterSoftware
       04AB  _ParameterBoard
       04AF  _ParameterProduct
       04B3  _MenuName1
       04B7  _MenuName0
       04BB  _MenuName
       04BF  _MenuSet1
       04C3  _MenuSet
       04C7  _Menu3OID
       04CB  _Menu2OID
       04CF  _Menu1OID
       04D3  _Menu0OID
       04D7  _ParamOIDS
       04DB  _Parameter36
       04DF  _Parameter31
       04E3  _Parameter35
       04E7  _Parameter33
       04EB  _Parameter32
       04EF  _Parameter23
       04F3  _Parameter22
       04F7  _Parameter21
       04FB  _ptone_generation
       04FC  _tone_generation
       04FD  __bss_end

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
<library>	[ div32.s, gpushx.s, gpushz.s, gpusha.s, gpushb.s, lneg.s, struct.s, eepromrm169.s, eepromwm169.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

