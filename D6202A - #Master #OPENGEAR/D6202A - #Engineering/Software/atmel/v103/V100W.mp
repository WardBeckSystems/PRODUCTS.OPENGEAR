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
                             lit   00C6   070C =   1804. bytes (rel,con,rom)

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
       0363  _Menu0OID_Message
       0371  _ParamProductName_Message
       037C  _ParamWebsite_Message
       0392  _ParameterWebsite_Message
       03A7  _ParameterProduct_Message
       03BC  _ParameterName_Message
       03CE  _ParameterManu_Message
       03E4  _ParameterSoftware_Message
       03FE  _ParamName_Message
       042C  _Parameter21_Message
       04A3  _Parameter24_Message
       051C  _Parameter22_Message
       0570  _Parameter31_Message
       058F  _Parameter40_Message
       05B9  _Parameter32_Message
       05E8  _Parameter35_Message
       061C  _Parameter36_Message
       06D1  __ctype
       07D2  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   07D2   012B =    299. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       07D2  __idata_start
       08FD  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   08FE   603A =  24634. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       047F  __start
       047F  __text_start
       04A1  _exit
       04A2  _port_init
       04B9  _watchdog_init
       04BE  _initialization
       04D7  _DATA_INITIALIZATION
       04E2  _READ_DIP_SWITCHES
       04E8  _REFRESH_LEDS
       0507  _main
       0668  _adc_init
       0673  _AD_CONVERTER_RESULT
       06A6  _AD_CONVERTER_SETUP
       06D3  _ADDRESS_TABLE
       07B7  _ALTERA_RESET
       07C1  _write_data
       07D2  _read_data
       07E2  _read_data1
       07F2  _read_data2
       0802  _ALTERA_read_write
       081A  _ALTERA_read
       086C  _ALTERA_read_write_data
       0888  _timer0_init
       0896  _timer0_ovf_isr
       0902  _timer1_init
       0925  _timer1_ovf_isr
       0A1E  _can_rx_isr
       0CBC  _CANRX
       0DB5  _getMessageCrc
       0DE2  _getMessageCrc1
       0E0F  _CANreset
       1057  _CANinit
       1077  _MultiFrameMessageTransmission
       12C6  _MultiFrameMessageTransmission1
       14B1  _CANTX
       15B7  _CANTX_BUFFER_CHECK
       1611  _MOB_ERROR_CHECKER
       1638  _STANDBY_MODE
       163E  _ENABLE_MODE
       165D  _CAN_FUNCTIONS
       1682  _init_CS8416
       16AE  _CS8416_write_ALL
       16BD  _CS8416_write1
       16CC  _CS8416_write_data
       16DD  _CS8416_read1
       16F1  _CS8416_read_data
       1701  _CS8416_READ_LOCK_ALL
       1710  _wait
       1718  _INVERT_DATA
       1724  _MIRROR
       1750  _DATA_SETUP
       19DA  _PARAMETER_UPDATE
       1A34  _CAN_TX_TIMER
       1C9E  _DASHBOARD_RESPONSE_SETUP
       2C3F  _SAVE_INFORMATION_EEPROM
       2C4D  _RESTORE_INFORMATION_EEPROM
       2C5C  _MESSAGE_CREATOR_PARAMETER_22
       2DBC  _MESSAGE_CREATOR_PARAMETER_22_RESPONSE
       2E0D  _MESSAGE_CREATOR_PARAMETER_21
       2F5A  _MESSAGE_CREATOR_PARAMETER_40
       30A8  _PROCESS_MODES
       30BD  _PROCESS_EQ_PUSHBUTTONS
       30C4  _READ_SWITCHES
       30D0  _TRANSLATE_SWITCHES
       30E9  _DEBOUNCE_PUSHBUTTONS
       30FD  _TRANSLATE_EQ_PUSHBUTTONS
       310F  _ALTERA_write
       312F  _readFlashBytes
       3155  _readFlashString
       318A  _copyConstString
       31AF  _readSupplierName
       31D6  _getSupplierName
       31EF  _readHardwareType
       3204  _getHardwareType
       3215  _readProductType
       323A  _getProductType
       3253  _readSerialNumber
       3268  _getSerialNumber
       327F  _readMibBaseOid
       3294  _getMibBaseOid
       32B4  _readProductName
       32D0  _getProductName
       32E9  _getCardDescriptor
       32F9  _isSupportedUpgrade
       330C  _setBaseProductInfo
       334F  _eepromReadByte
       3356  __eepromWriteByte
       335E  _eepromWriteByte
       336C  push_arg4
       336E  push_arg2
       3371  div32u
       3373  mod32u
       3377  div32s
       3379  mod32s
       33A5  long_div_prolog
       33B8  long_div_epilog
       33C8  tst_R16_R19
       33CD  tst_R24_R27
       33D2  neg_R24_R27
       33DB  empy16s
       33EB  pop_xgset003C
       33F0  pop_xgsetF0FC
       33FB  push_xgsetF0FC
       33FD  push_xgset30FC
       33FF  push_xgset00FC
       3401  push_xgset003C
       3406  push_xgset300C
       340B  pop_xgset300C
       3410  push_xgsetF00C
       3417  pop_xgsetF00C
       341E  push_xgset303C
       3425  pop_xgset303C
       342C  push_xgsetF03C
       3435  pop_xgsetF03C
       343E  neg32
       3447  lsl8
       344D  asgnblk
       3465  _cmemcpyx
       3471  _cstrlen
       347E  _cstrncpy
       3492  _isprint
       349C  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   012B =    299. bytes (rel,con,ram)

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
       0208  _ParamSoftwareRev_Message
       0211  _signal_status_change
       0212  _aes1_lock
       0213  _paes1_lock
       0214  _save_settings
       0215  _smpte_alarm_enabled
       0216  _eq1_active
       0217  _peq1_active
       0218  _board_revision
       0219  _input1
       021A  _input2
       021B  _dip_switch_enabled
       021C  _parameter_change
       021D  _parameter_refresh
       021E  _parameter_tx_complete
       021F  _src_reset
       0220  _src_reset_count
       0221  product.c:supplierName
       0223  product.c:productType
       0225  product.c:cardDescriptor
       0227  product.c:mibBaseOid
       0229  product.c:upgradesAllowed
       022A  product.c:ptabOk
       022B  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   022B   0402 =   1026. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       022B  _pushbuttons
       022B  __bss_start
       022C  _pb_counter
       022D  _pb_release
       022E  _dip_switches
       022F  _ad_result_lower
       0230  _ad_result_upper
       0231  _ALTERA18
       0232  _ALTERA17
       0233  _ALTERA16
       0234  _ALTERA15
       0235  _ALTERA14
       0236  _ALTERA13
       0237  _ALTERA12
       0238  _ALTERA11
       0239  _ALTERA10
       023A  _ALTERA9
       023B  _ALTERA8
       023C  _ALTERA7
       023D  _ALTERA6
       023E  _ALTERA5
       023F  _ALTERA4
       0240  _ALTERA3
       0241  _ALTERA2
       0242  _ALTERA1
       0243  _ALTERA_BUFFER_in
       025B  _ALTERA_BUFFER_out
       0273  _CANPAGE_temp
       0274  _dashboard_counter_buffer
       033C  _canbus_status_buffer
       034B  _message_test_buffer
       03AF  _MOb_buffer
       0490  _Adata
       0491  _Astatus
       0492  _Aformat
       0493  _ParameterWebsite
       0497  _ParamWebsite
       049B  _ParameterName
       049F  _ParamName
       04A3  _ParamManuName
       04A7  _ParamSoftwareRev
       04AB  _ParamBoardRev
       04AF  _ParamProductName
       04B3  _ParameterManu
       04B7  _ParameterSoftware
       04BB  _ParameterBoard
       04BF  _ParameterProduct
       04C3  _MenuName1
       04C7  _MenuName0
       04CB  _MenuName
       04CF  _MenuSet1
       04D3  _MenuSet
       04D7  _Menu3OID
       04DB  _Menu2OID
       04DF  _Menu1OID
       04E3  _Menu0OID
       04E7  _Parameter40
       04EB  _ParamOIDS
       04EF  _Parameter36
       04F3  _Parameter31
       04F7  _Parameter35
       04FB  _Parameter33
       04FF  _Parameter32
       0503  _Parameter24
       0507  _Parameter23
       050B  _Parameter22
       050F  _Parameter21
       0513  _ptone_generation
       0514  _Current_Message_Parameter
       0518  _Current_Message
       061C  _tone_generation
       061D  product.c:ptabHeader
       062D  __bss_end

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

