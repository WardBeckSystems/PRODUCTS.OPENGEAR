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
                             lit   00C6   0705 =   1797. bytes (rel,con,rom)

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
       0425  _Parameter21_Message
       049C  _Parameter24_Message
       0515  _Parameter22_Message
       0569  _Parameter31_Message
       0588  _Parameter40_Message
       05B2  _Parameter32_Message
       05E1  _Parameter35_Message
       0615  _Parameter36_Message
       06CA  __ctype
       07CB  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   07CB   012D =    301. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       07CB  __idata_start
       08F8  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   08F8   626C =  25196. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       047C  __start
       047C  __text_start
       049E  _exit
       049F  _port_init
       04B6  _watchdog_init
       04BB  _initialization
       04D4  _DATA_INITIALIZATION
       04DF  _READ_DIP_SWITCHES
       04E5  _REFRESH_LEDS
       0504  _main
       0665  _adc_init
       0670  _AD_CONVERTER_RESULT
       06A3  _AD_CONVERTER_SETUP
       06D0  _ADDRESS_TABLE
       07B4  _ALTERA_RESET
       07BE  _write_data
       07CF  _read_data
       07DF  _read_data1
       07EF  _read_data2
       07FF  _ALTERA_read_write
       0817  _ALTERA_read
       0869  _ALTERA_read_write_data
       0885  _timer0_init
       0893  _timer0_ovf_isr
       08FF  _timer1_init
       0922  _timer1_ovf_isr
       0A1B  _can_rx_isr
       0CB9  _CANRX
       0DB2  _getMessageCrc
       0DDF  _getMessageCrc1
       0E0C  _CANreset
       1054  _CANinit
       1074  _MultiFrameMessageTransmission
       12C3  _MultiFrameMessageTransmission1
       14AE  _CANTX
       15B4  _CANTX_BUFFER_CHECK
       160E  _MOB_ERROR_CHECKER
       1635  _STANDBY_MODE
       163B  _ENABLE_MODE
       165A  _CAN_FUNCTIONS
       167F  _init_CS8416
       16AB  _CS8416_write_ALL
       16BA  _CS8416_write1
       16C9  _CS8416_write_data
       16DA  _CS8416_read1
       16EE  _CS8416_read_data
       16FE  _CS8416_READ_LOCK_ALL
       170D  _wait
       1715  _INVERT_DATA
       1721  _MIRROR
       174D  _DATA_SETUP
       19D5  _PARAMETER_UPDATE
       1A2F  _CAN_TX_TIMER
       1CA1  _DASHBOARD_RESPONSE_SETUP
       2D55  _SAVE_INFORMATION_EEPROM
       2D63  _RESTORE_INFORMATION_EEPROM
       2D72  _MESSAGE_CREATOR_PARAMETER_22
       2ED2  _MESSAGE_CREATOR_PARAMETER_22_RESPONSE
       2F23  _MESSAGE_CREATOR_PARAMETER_21
       3070  _MESSAGE_CREATOR_PARAMETER_40
       31BE  _PROCESS_MODES
       31D3  _PROCESS_EQ_PUSHBUTTONS
       31DA  _READ_SWITCHES
       31E6  _TRANSLATE_SWITCHES
       31FF  _DEBOUNCE_PUSHBUTTONS
       3213  _TRANSLATE_EQ_PUSHBUTTONS
       3225  _ALTERA_write
       3245  _readFlashBytes
       326B  _readFlashString
       32A0  _copyConstString
       32C5  _readSupplierName
       32EC  _getSupplierName
       3305  _readHardwareType
       331A  _getHardwareType
       332B  _readProductType
       3350  _getProductType
       3369  _readSerialNumber
       337E  _getSerialNumber
       3395  _readMibBaseOid
       33AA  _getMibBaseOid
       33CA  _readProductName
       33E6  _getProductName
       33FF  _getCardDescriptor
       340F  _isSupportedUpgrade
       3422  _setBaseProductInfo
       3465  _eepromReadByte
       346C  __eepromWriteByte
       3474  _eepromWriteByte
       3482  push_arg4
       3484  push_arg2
       3487  div32u
       3489  mod32u
       348D  div32s
       348F  mod32s
       34BB  long_div_prolog
       34CE  long_div_epilog
       34DE  tst_R16_R19
       34E3  tst_R24_R27
       34E8  neg_R24_R27
       34F1  empy16s
       3501  pop_xgset003C
       3506  pop_xgsetF0FC
       3511  push_xgsetF0FC
       3513  push_xgset30FC
       3515  push_xgset00FC
       3517  push_xgset003C
       351C  push_xgset300C
       3521  pop_xgset300C
       3526  push_xgsetF00C
       352D  pop_xgsetF00C
       3534  push_xgset303C
       353B  pop_xgset303C
       3542  push_xgsetF03C
       354B  pop_xgsetF03C
       3554  neg32
       355D  lsl8
       3563  asgnblk
       357B  _cmemcpyx
       3587  _cstrlen
       3594  _cstrncpy
       35A8  _isprint
       35B2  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   012D =    301. bytes (rel,con,ram)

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
       01F4  _upgrade_device
       01F5  _pointer_index
       01F6  _interrupt_counter
       01F8  _dashboard_initializing
       01F9  _tx_interrupt_counter
       01FB  _can_data_rx
       01FD  _dashboard_index
       01FE  _MOB_error_counter
       0200  _dashboard_count
       0201  _MOB_buffer_free
       0202  _MOB_error
       0203  _lock_status
       0204  _lock_counter
       0206  _dashboard_enabled
       0207  _create_message
       0208  _restore_start
       0209  _restart_sent
       020A  _ParamSoftwareRev_Message
       0213  _signal_status_change
       0214  _aes1_lock
       0215  _paes1_lock
       0216  _save_settings
       0217  _smpte_alarm_enabled
       0218  _eq1_active
       0219  _peq1_active
       021A  _board_revision
       021B  _input1
       021C  _input2
       021D  _dip_switch_enabled
       021E  _parameter_change
       021F  _parameter_refresh
       0220  _parameter_tx_complete
       0221  _src_reset
       0222  _src_reset_count
       0223  product.c:supplierName
       0225  product.c:productType
       0227  product.c:cardDescriptor
       0229  product.c:mibBaseOid
       022B  product.c:upgradesAllowed
       022C  product.c:ptabOk
       022D  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   022D   0402 =   1026. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       022D  _pushbuttons
       022D  __bss_start
       022E  _pb_counter
       022F  _pb_release
       0230  _dip_switches
       0231  _ad_result_lower
       0232  _ad_result_upper
       0233  _ALTERA18
       0234  _ALTERA17
       0235  _ALTERA16
       0236  _ALTERA15
       0237  _ALTERA14
       0238  _ALTERA13
       0239  _ALTERA12
       023A  _ALTERA11
       023B  _ALTERA10
       023C  _ALTERA9
       023D  _ALTERA8
       023E  _ALTERA7
       023F  _ALTERA6
       0240  _ALTERA5
       0241  _ALTERA4
       0242  _ALTERA3
       0243  _ALTERA2
       0244  _ALTERA1
       0245  _ALTERA_BUFFER_in
       025D  _ALTERA_BUFFER_out
       0275  _CANPAGE_temp
       0276  _dashboard_counter_buffer
       033E  _canbus_status_buffer
       034D  _message_test_buffer
       03B1  _MOb_buffer
       0492  _Adata
       0493  _Astatus
       0494  _Aformat
       0495  _ParameterWebsite
       0499  _ParamWebsite
       049D  _ParameterName
       04A1  _ParamName
       04A5  _ParamManuName
       04A9  _ParamSoftwareRev
       04AD  _ParamBoardRev
       04B1  _ParamProductName
       04B5  _ParameterManu
       04B9  _ParameterSoftware
       04BD  _ParameterBoard
       04C1  _ParameterProduct
       04C5  _MenuName1
       04C9  _MenuName0
       04CD  _MenuName
       04D1  _MenuSet1
       04D5  _MenuSet
       04D9  _Menu3OID
       04DD  _Menu2OID
       04E1  _Menu1OID
       04E5  _Menu0OID
       04E9  _Parameter40
       04ED  _ParamOIDS
       04F1  _Parameter36
       04F5  _Parameter31
       04F9  _Parameter35
       04FD  _Parameter33
       0501  _Parameter32
       0505  _Parameter24
       0509  _Parameter23
       050D  _Parameter22
       0511  _Parameter21
       0515  _ptone_generation
       0516  _Current_Message_Parameter
       051A  _Current_Message
       061E  _tone_generation
       061F  product.c:ptabHeader
       062F  __bss_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   004C =     76. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\iccv7avr\lib\crtatmega.o	[ crtatmega.s ]
v100w.o	[ v100w.c ]
ADC.o	[ ADC.c ]
altera.o	[ altera.c ]
CAN.o	[ CAN.c ]
cs84xx.o	[ cs84xx.c ]
common.o	[ common.c ]
Dashboard.o	[ Dashboard.c ]
D6202B.o	[ D6202B.c ]
product.o	[ product.c ]
eeprom.o	[ eeprom.c ]
<library>	[ asave.s, div32.s, emul16s.s, gpop2.s, gpop5.s, gpush.s, gpushx.s, gpushz.s, gpusha.s, gpushb.s, lneg.s ]
[ lsl8.s, struct.s, cmemcpyx.s, cstrlen.s, cstrncpy.s, isprint.s, ctype.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x30

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

