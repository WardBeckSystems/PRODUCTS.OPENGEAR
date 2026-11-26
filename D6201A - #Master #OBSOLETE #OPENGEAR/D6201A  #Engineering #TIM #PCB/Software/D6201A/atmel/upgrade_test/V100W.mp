NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                        func_lit   0094   0032 =     50. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0094  __func_lit_start
       00C6  __func_lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             lit   00C6   056E =   1390. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       00C6  _crcTable
       00C6  __lit_start
       02C6  _MenuName_Message
       02D4  _MenuName1_Message
       02E6  _MenuName0_Message
       02F6  _Menu1OID_Message
       0302  _Menu3OID_Message
       030E  _Menu2OID_Message
       0316  _MenuSet_Message
       0321  _MenuSet1_Message
       032D  _ParamOIDS_Message
       034D  _ParamManuName_Message
       0360  _Menu0OID_Message
       036C  _ParamProductName_Message
       0375  _ParamWebsite_Message
       038B  _ParameterWebsite_Message
       03A0  _ParameterProduct_Message
       03B5  _ParameterName_Message
       03C7  _ParameterManu_Message
       03DD  _ParameterSoftware_Message
       03F7  _ParamName_Message
       0427  _Parameter21_Message
       049E  _Parameter24_Message
       0517  _Parameter22_Message
       056B  _Parameter31_Message
       058A  _Parameter40_Message
       05B4  _Parameter32_Message
       05E3  _Parameter35_Message
       0617  _Parameter36_Message
       0634  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   0634   01B1 =    433. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0634  __idata_start
       07E5  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   07E6   5B92 =  23442. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       03F3  __text_start
       03F3  __start
       0415  _exit
       0416  _port_init
       042D  _watchdog_init
       0432  _initialization
       044D  _DATA_INITIALIZATION
       0458  _READ_DIP_SWITCHES
       045E  _REFRESH_LEDS
       047D  _main
       05A2  _adc_init
       05AD  _AD_CONVERTER_RESULT
       05E0  _AD_CONVERTER_SETUP
       060D  _ADDRESS_TABLE
       06F1  _EEPROM_initialization
       06F5  _SAVE_DATA
       0706  _READ_BOARD_ISSUE
       0719  _ALTERA_RESET
       0723  _write_data
       0734  _read_data
       0744  _read_data1
       0754  _read_data2
       0764  _ALTERA_read_write
       077C  _ALTERA_read
       07CE  _ALTERA_read_write_data
       07EA  _PROCESS_MODES
       07FC  _PROCESS_EQ_PUSHBUTTONS
       0803  _READ_SWITCHES
       080A  _TRANSLATE_SWITCHES
       0823  _DEBOUNCE_PUSHBUTTONS
       0837  _TRANSLATE_EQ_PUSHBUTTONS
       0849  _ALTERA_write
       0866  _timer0_init
       0874  _timer0_ovf_isr
       08E0  _timer1_init
       0903  _timer1_ovf_isr
       09CD  _can_rx_isr
       0C6B  _CANRX
       0D64  _getMessageCrc
       0D91  _getMessageCrc1
       0DBE  _CANreset
       10BB  _CANinit
       10DC  _MultiFrameMessageTransmission
       132B  _MultiFrameMessageTransmission1
       1516  _CANTX
       161C  _CANTX_BUFFER_CHECK
       1676  _MOB_ERROR_CHECKER
       169D  _STANDBY_MODE
       16A3  _ENABLE_MODE
       16C2  _CAN_FUNCTIONS
       16DD  _init_CS8416
       1709  _CS8416_write_ALL
       1718  _CS8416_write1
       1727  _CS8416_write_data
       1738  _CS8416_read1
       174C  _CS8416_read_data
       175C  _CS8416_READ_LOCK_ALL
       176B  _wait
       1773  _INVERT_DATA
       177F  _MIRROR
       17AB  _DATA_SETUP
       1A33  _PARAMETER_UPDATE
       1A8D  _CAN_TX_TIMER
       1CF7  _DASHBOARD_RESPONSE_SETUP
       2C64  _SAVE_INFORMATION_EEPROM
       2C70  _RESTORE_INFORMATION_EEPROM
       2C7F  _MESSAGE_CREATOR_PARAMETER_22
       2DDA  _MESSAGE_CREATOR_PARAMETER_22_RESPONSE
       2E2B  _MESSAGE_CREATOR_PARAMETER_21
       2F73  _MESSAGE_CREATOR_PARAMETER_40
       30BC  _strlen
       30C8  push_arg4
       30CA  push_arg2
       30CD  div32u
       30CF  mod32u
       30D3  div32s
       30D5  mod32s
       3101  long_div_prolog
       3114  long_div_epilog
       3124  tst_R16_R19
       3129  tst_R24_R27
       312E  neg_R24_R27
       3137  pop_xgsetF0FC
       3142  push_xgsetF0FC
       3144  push_xgset30FC
       3146  push_xgset00FC
       3148  push_xgset003C
       314D  push_xgset300C
       3152  pop_xgset300C
       3157  push_xgsetF00C
       315E  pop_xgsetF00C
       3165  push_xgset303C
       316C  pop_xgset303C
       3173  push_xgsetF03C
       317C  pop_xgsetF03C
       3185  neg32
       318E  asgnblk
       31A6  _EEPROMread_extIO
       31AD  _EEPROMwrite_extIO
       31BC  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   01B1 =    433. bytes (rel,con,ram)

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
       02B1  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   02B1   03F2 =   1010. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       02B1  __bss_start
       02B1  _pushbuttons
       02B2  _pb_counter
       02B3  _pb_release
       02B4  _dip_switches
       02B5  _ad_result_lower
       02B6  _ad_result_upper
       02B7  _ALTERA18
       02B8  _ALTERA17
       02B9  _ALTERA16
       02BA  _ALTERA15
       02BB  _ALTERA14
       02BC  _ALTERA13
       02BD  _ALTERA12
       02BE  _ALTERA11
       02BF  _ALTERA10
       02C0  _ALTERA9
       02C1  _ALTERA8
       02C2  _ALTERA7
       02C3  _ALTERA6
       02C4  _ALTERA5
       02C5  _ALTERA4
       02C6  _ALTERA3
       02C7  _ALTERA2
       02C8  _ALTERA1
       02C9  _ALTERA_BUFFER_in
       02E1  _ALTERA_BUFFER_out
       02F9  _CANPAGE_temp
       02FA  _dashboard_counter_buffer
       03C2  _canbus_status_buffer
       03D1  _message_test_buffer
       0435  _MOb_buffer
       0516  _Adata
       0517  _Astatus
       0518  _Aformat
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
       0549  _MenuName1
       054D  _MenuName0
       0551  _MenuName
       0555  _MenuSet1
       0559  _MenuSet
       055D  _Menu3OID
       0561  _Menu2OID
       0565  _Menu1OID
       0569  _Menu0OID
       056D  _Parameter40
       0571  _ParamOIDS
       0575  _Parameter36
       0579  _Parameter31
       057D  _Parameter35
       0581  _Parameter33
       0585  _Parameter32
       0589  _Parameter24
       058D  _Parameter23
       0591  _Parameter22
       0595  _Parameter21
       0599  _ptone_generation
       059A  _Current_Message_Parameter
       059E  _Current_Message
       06A2  _tone_generation
       06A3  __bss_end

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

