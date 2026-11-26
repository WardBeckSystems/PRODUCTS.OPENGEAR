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
                             lit   00C0   0572 =   1394. bytes (rel,con,rom)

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
       0425  _Parameter21_Message
       049C  _Parameter24_Message
       0515  _Parameter22_Message
       0569  _Parameter31_Message
       0588  _Parameter40_Message
       05B2  _Parameter32_Message
       05E1  _Parameter35_Message
       0615  _Parameter36_Message
       0632  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   0632   01B3 =    435. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0632  __idata_start
       07E5  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   07E6   5AA8 =  23208. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       03F3  __start
       03F3  __text_start
       0415  _exit
       0416  _port_init
       042D  _watchdog_init
       0432  _initialization
       044D  _DATA_INITIALIZATION
       0458  _READ_DIP_SWITCHES
       045E  _REFRESH_LEDS
       047D  _main
       05DE  _adc_init
       05E9  _AD_CONVERTER_RESULT
       061C  _AD_CONVERTER_SETUP
       0649  _ADDRESS_TABLE
       072D  _EEPROM_initialization
       0731  _SAVE_DATA
       0742  _READ_BOARD_ISSUE
       0755  _ALTERA_RESET
       075F  _write_data
       0770  _read_data
       0780  _read_data1
       0790  _read_data2
       07A0  _ALTERA_read_write
       07B8  _ALTERA_read
       080A  _ALTERA_read_write_data
       0826  _timer0_init
       0834  _timer0_ovf_isr
       08A0  _timer1_init
       08C3  _timer1_ovf_isr
       098D  _can_rx_isr
       0C2B  _CANRX
       0D24  _getMessageCrc
       0D51  _getMessageCrc1
       0D7E  _CANreset
       0FC6  _CANinit
       0FE6  _MultiFrameMessageTransmission
       1235  _MultiFrameMessageTransmission1
       1420  _CANTX
       1526  _CANTX_BUFFER_CHECK
       1580  _MOB_ERROR_CHECKER
       15A7  _STANDBY_MODE
       15AD  _ENABLE_MODE
       15CC  _CAN_FUNCTIONS
       15E7  _init_CS8416
       1613  _CS8416_write_ALL
       1622  _CS8416_write1
       1631  _CS8416_write_data
       1642  _CS8416_read1
       1656  _CS8416_read_data
       1666  _CS8416_READ_LOCK_ALL
       1675  _wait
       167D  _INVERT_DATA
       1689  _MIRROR
       16B5  _DATA_SETUP
       193D  _PARAMETER_UPDATE
       1997  _CAN_TX_TIMER
       1C01  _DASHBOARD_RESPONSE_SETUP
       2B68  _SAVE_INFORMATION_EEPROM
       2B74  _RESTORE_INFORMATION_EEPROM
       2B83  _MESSAGE_CREATOR_PARAMETER_22
       2CDE  _MESSAGE_CREATOR_PARAMETER_22_RESPONSE
       2D2F  _MESSAGE_CREATOR_PARAMETER_21
       2E77  _MESSAGE_CREATOR_PARAMETER_40
       2FC0  _PROCESS_MODES
       2FD5  _PROCESS_EQ_PUSHBUTTONS
       2FDC  _READ_SWITCHES
       2FE8  _TRANSLATE_SWITCHES
       3001  _DEBOUNCE_PUSHBUTTONS
       3015  _TRANSLATE_EQ_PUSHBUTTONS
       3027  _ALTERA_write
       3047  _strlen
       3053  push_arg4
       3055  push_arg2
       3058  div32u
       305A  mod32u
       305E  div32s
       3060  mod32s
       308C  long_div_prolog
       309F  long_div_epilog
       30AF  tst_R16_R19
       30B4  tst_R24_R27
       30B9  neg_R24_R27
       30C2  pop_xgsetF0FC
       30CD  push_xgsetF0FC
       30CF  push_xgset30FC
       30D1  push_xgset00FC
       30D3  push_xgset003C
       30D8  push_xgset300C
       30DD  pop_xgset300C
       30E2  push_xgsetF00C
       30E9  pop_xgsetF00C
       30F0  push_xgset303C
       30F7  pop_xgset303C
       30FE  push_xgsetF03C
       3107  pop_xgsetF03C
       3110  neg32
       3119  asgnblk
       3131  _EEPROMread_extIO
       3138  _EEPROMwrite_extIO
       3147  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   01B3 =    435. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  _eq_pushbuttons
       0100  __data_start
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
       0113  _destination_address
       0114  _message_type
       0115  _message_type_response
       0116  _length
       0117  _flags
       0118  _frame_count
       0119  _mob_temp
       011A  _allow_tx
       011B  _completed_CAN_tx
       011C  _command_response
       011D  _start_parameter_dump
       011E  _time_elasped
       0122  _timer_constant
       0126  _message_index
       0127  _MOB_test_buffer
       018B  _MOB_test_index
       018C  _MOB_read_buffer
       01F0  _source_test_index
       01F1  _canbus_status
       01F2  _canbus_status_page_hold
       01F3  _reboot_device
       01F4  _pointer_index
       01F5  _interrupt_counter
       01F7  _dashboard_initializing
       01F8  _tx_interrupt_counter
       01FA  _can_data_rx
       01FC  _dashboard_index
       01FD  _MOB_error_counter
       01FF  _dashboard_count
       0200  _MOB_buffer_free
       0201  _MOB_error
       0202  _lock_status
       0203  _lock_counter
       0205  _dashboard_enabled
       0206  _create_message
       0207  _ParamSoftwareRev_Message
       0210  _signal_status_change
       0211  _aes1_lock
       0212  _paes1_lock
       0213  _save_settings
       0214  _smpte_alarm_enabled
       0215  _eq1_active
       0216  _peq1_active
       02AA  _board_revision
       02AB  _input1
       02AC  _input2
       02AD  _dip_switch_enabled
       02AE  _parameter_change
       02AF  _parameter_refresh
       02B0  _parameter_tx_complete
       02B1  _src_reset
       02B2  _src_reset_count
       02B3  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   02B3   03F2 =   1010. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       02B3  __bss_start
       02B3  _pushbuttons
       02B4  _pb_counter
       02B5  _pb_release
       02B6  _dip_switches
       02B7  _ad_result_lower
       02B8  _ad_result_upper
       02B9  _ALTERA18
       02BA  _ALTERA17
       02BB  _ALTERA16
       02BC  _ALTERA15
       02BD  _ALTERA14
       02BE  _ALTERA13
       02BF  _ALTERA12
       02C0  _ALTERA11
       02C1  _ALTERA10
       02C2  _ALTERA9
       02C3  _ALTERA8
       02C4  _ALTERA7
       02C5  _ALTERA6
       02C6  _ALTERA5
       02C7  _ALTERA4
       02C8  _ALTERA3
       02C9  _ALTERA2
       02CA  _ALTERA1
       02CB  _ALTERA_BUFFER_in
       02E3  _ALTERA_BUFFER_out
       02FB  _CANPAGE_temp
       02FC  _dashboard_counter_buffer
       03C4  _canbus_status_buffer
       03D3  _message_test_buffer
       0437  _MOb_buffer
       0518  _Adata
       0519  _Astatus
       051A  _Aformat
       051B  _ParameterWebsite
       051F  _ParamWebsite
       0523  _ParameterName
       0527  _ParamName
       052B  _ParamManuName
       052F  _ParamSoftwareRev
       0533  _ParamBoardRev
       0537  _ParamProductName
       053B  _ParameterManu
       053F  _ParameterSoftware
       0543  _ParameterBoard
       0547  _ParameterProduct
       054B  _MenuName1
       054F  _MenuName0
       0553  _MenuName
       0557  _MenuSet1
       055B  _MenuSet
       055F  _Menu3OID
       0563  _Menu2OID
       0567  _Menu1OID
       056B  _Menu0OID
       056F  _Parameter40
       0573  _ParamOIDS
       0577  _Parameter36
       057B  _Parameter31
       057F  _Parameter35
       0583  _Parameter33
       0587  _Parameter32
       058B  _Parameter24
       058F  _Parameter23
       0593  _Parameter22
       0597  _Parameter21
       059B  _ptone_generation
       059C  _Current_Message_Parameter
       05A0  _Current_Message
       06A4  _tone_generation
       06A5  __bss_end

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
<library>	[ strlen.s, asave.s, div32.s, gpop5.s, gpush.s, gpushx.s, gpushz.s, gpusha.s, gpushb.s, lneg.s, struct.s ]
[ eepromrm169.s, eepromwm169.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

