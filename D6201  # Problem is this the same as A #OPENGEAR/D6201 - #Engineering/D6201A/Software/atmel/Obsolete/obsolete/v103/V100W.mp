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
                             lit   00C0   0574 =   1396. bytes (rel,con,rom)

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
       035A  _Menu0OID_Message
       0366  _ParamProductName_Message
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
                           idata   0634   01B0 =    432. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0634  __idata_start
       07E4  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   07E4   5A92 =  23186. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       03F2  __text_start
       03F2  __start
       0414  _exit
       0415  _port_init
       042C  _watchdog_init
       0431  _initialization
       044C  _DATA_INITIALIZATION
       0457  _READ_DIP_SWITCHES
       045D  _REFRESH_LEDS
       047C  _main
       05DD  _adc_init
       05E8  _AD_CONVERTER_RESULT
       061B  _AD_CONVERTER_SETUP
       0648  _ADDRESS_TABLE
       072C  _EEPROM_initialization
       0730  _SAVE_DATA
       0741  _READ_BOARD_ISSUE
       0754  _ALTERA_RESET
       075E  _write_data
       076F  _read_data
       077F  _read_data1
       078F  _read_data2
       079F  _ALTERA_read_write
       07B7  _ALTERA_read
       0809  _ALTERA_read_write_data
       0825  _PROCESS_MODES
       0837  _PROCESS_EQ_PUSHBUTTONS
       083E  _READ_SWITCHES
       0845  _TRANSLATE_SWITCHES
       085E  _DEBOUNCE_PUSHBUTTONS
       0872  _TRANSLATE_EQ_PUSHBUTTONS
       0884  _ALTERA_write
       08A1  _timer0_init
       08AF  _timer0_ovf_isr
       091B  _timer1_init
       093E  _timer1_ovf_isr
       0A08  _can_rx_isr
       0CA6  _CANRX
       0D9F  _getMessageCrc
       0DCC  _getMessageCrc1
       0DF9  _CANreset
       1041  _CANinit
       1061  _MultiFrameMessageTransmission
       12B0  _MultiFrameMessageTransmission1
       149B  _CANTX
       15A1  _CANTX_BUFFER_CHECK
       15FB  _MOB_ERROR_CHECKER
       1622  _STANDBY_MODE
       1628  _ENABLE_MODE
       1647  _CAN_FUNCTIONS
       1662  _init_CS8416
       168E  _CS8416_write_ALL
       169D  _CS8416_write1
       16AC  _CS8416_write_data
       16BD  _CS8416_read1
       16D1  _CS8416_read_data
       16E1  _CS8416_READ_LOCK_ALL
       16F0  _wait
       16F8  _INVERT_DATA
       1704  _MIRROR
       1730  _DATA_SETUP
       19B8  _PARAMETER_UPDATE
       1A12  _CAN_TX_TIMER
       1C7C  _DASHBOARD_RESPONSE_SETUP
       2BE3  _SAVE_INFORMATION_EEPROM
       2BEF  _RESTORE_INFORMATION_EEPROM
       2BFE  _MESSAGE_CREATOR_PARAMETER_22
       2D59  _MESSAGE_CREATOR_PARAMETER_22_RESPONSE
       2DAA  _MESSAGE_CREATOR_PARAMETER_21
       2EF2  _MESSAGE_CREATOR_PARAMETER_40
       303B  _strlen
       3047  push_arg4
       3049  push_arg2
       304C  div32u
       304E  mod32u
       3052  div32s
       3054  mod32s
       3080  long_div_prolog
       3093  long_div_epilog
       30A3  tst_R16_R19
       30A8  tst_R24_R27
       30AD  neg_R24_R27
       30B6  pop_xgsetF0FC
       30C1  push_xgsetF0FC
       30C3  push_xgset30FC
       30C5  push_xgset00FC
       30C7  push_xgset003C
       30CC  push_xgset300C
       30D1  pop_xgset300C
       30D6  push_xgsetF00C
       30DD  pop_xgsetF00C
       30E4  push_xgset303C
       30EB  pop_xgset303C
       30F2  push_xgsetF03C
       30FB  pop_xgsetF03C
       3104  neg32
       310D  asgnblk
       3125  _EEPROMread_extIO
       312C  _EEPROMwrite_extIO
       313B  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   01B0 =    432. bytes (rel,con,ram)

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
       0216  _signal_status_change
       0217  _aes1_lock
       0218  _paes1_lock
       0219  _save_settings
       021A  _smpte_alarm_enabled
       021B  _eq1_active
       021C  _peq1_active
       02B0  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   02B0   03F2 =   1010. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       02B0  __bss_start
       02B0  _pushbuttons
       02B1  _pb_counter
       02B2  _pb_release
       02B3  _dip_switches
       02B4  _ad_result_lower
       02B5  _ad_result_upper
       02B6  _ALTERA18
       02B7  _ALTERA17
       02B8  _ALTERA16
       02B9  _ALTERA15
       02BA  _ALTERA14
       02BB  _ALTERA13
       02BC  _ALTERA12
       02BD  _ALTERA11
       02BE  _ALTERA10
       02BF  _ALTERA9
       02C0  _ALTERA8
       02C1  _ALTERA7
       02C2  _ALTERA6
       02C3  _ALTERA5
       02C4  _ALTERA4
       02C5  _ALTERA3
       02C6  _ALTERA2
       02C7  _ALTERA1
       02C8  _ALTERA_BUFFER_in
       02E0  _ALTERA_BUFFER_out
       02F8  _CANPAGE_temp
       02F9  _dashboard_counter_buffer
       03C1  _canbus_status_buffer
       03D0  _message_test_buffer
       0434  _MOb_buffer
       0515  _Adata
       0516  _Astatus
       0517  _Aformat
       0518  _ParameterWebsite
       051C  _ParamWebsite
       0520  _ParameterName
       0524  _ParamName
       0528  _ParamManuName
       052C  _ParamSoftwareRev
       0530  _ParamBoardRev
       0534  _ParamProductName
       0538  _ParameterManu
       053C  _ParameterSoftware
       0540  _ParameterBoard
       0544  _ParameterProduct
       0548  _MenuName1
       054C  _MenuName0
       0550  _MenuName
       0554  _MenuSet1
       0558  _MenuSet
       055C  _Menu3OID
       0560  _Menu2OID
       0564  _Menu1OID
       0568  _Menu0OID
       056C  _Parameter40
       0570  _ParamOIDS
       0574  _Parameter36
       0578  _Parameter31
       057C  _Parameter35
       0580  _Parameter33
       0584  _Parameter32
       0588  _Parameter24
       058C  _Parameter23
       0590  _Parameter22
       0594  _Parameter21
       0598  _ptone_generation
       0599  _Current_Message_Parameter
       059D  _Current_Message
       06A1  _tone_generation
       06A2  __bss_end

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

