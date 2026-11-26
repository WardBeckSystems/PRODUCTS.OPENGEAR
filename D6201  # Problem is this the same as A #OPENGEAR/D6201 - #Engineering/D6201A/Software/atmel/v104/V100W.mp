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
                             lit   00C6   072F =   1839. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       00C6  __lit_start
       00EE  _crcTable
       02EE  _MenuName_Message
       02FC  _MenuName1_Message
       030E  _MenuName0_Message
       031E  _Menu1OID_Message
       032A  _Menu3OID_Message
       0336  _Menu2OID_Message
       033E  _MenuSet_Message
       0349  _MenuSet1_Message
       0355  _ParamOIDS_Message
       0375  _ParamManuName_Message
       0388  _Menu0OID_Message
       0394  _ParamProductName_Message
       039D  _ParamWebsite_Message
       03B3  _ParameterWebsite_Message
       03C8  _ParameterProduct_Message
       03DD  _ParameterName_Message
       03EF  _ParameterManu_Message
       0405  _ParameterSoftware_Message
       041F  _ParamName_Message
       044F  _Parameter21_Message
       04C6  _Parameter24_Message
       053F  _Parameter22_Message
       0593  _Parameter31_Message
       05B2  _Parameter40_Message
       05DC  _Parameter32_Message
       060B  _Parameter35_Message
       063F  _Parameter36_Message
       06F4  __ctype
       07F5  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   07F5   012A =    298. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       07F5  __idata_start
       091F  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0920   629C =  25244. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0490  __start
       0490  __text_start
       04B2  _exit
       04B3  _port_init
       04CC  _watchdog_init
       04D1  _initialization
       04EA  _DATA_INITIALIZATION
       04F5  _READ_DIP_SWITCHES
       04FB  _REFRESH_LEDS
       051A  _main
       068B  _adc_init
       0696  _AD_CONVERTER_RESULT
       06C9  _AD_CONVERTER_SETUP
       06F6  _ADDRESS_TABLE
       07DA  _ALTERA_RESET
       07E4  _write_data
       07F5  _read_data
       0805  _read_data1
       0815  _read_data2
       0825  _ALTERA_read_write
       083D  _ALTERA_read
       088F  _ALTERA_read_write_data
       08AB  _PROCESS_MODES
       08BD  _PROCESS_EQ_PUSHBUTTONS
       08C4  _READ_SWITCHES
       08CB  _TRANSLATE_SWITCHES
       08E4  _DEBOUNCE_PUSHBUTTONS
       08F8  _TRANSLATE_EQ_PUSHBUTTONS
       090A  _ALTERA_write
       0927  _timer0_init
       0935  _timer0_ovf_isr
       09A1  _timer1_init
       09C4  _timer1_ovf_isr
       0ACD  _can_rx_isr
       0D6B  _CANRX
       0E64  _getMessageCrc
       0E91  _getMessageCrc1
       0EBE  _CANreset
       1106  _CANinit
       1126  _MultiFrameMessageTransmission
       1375  _MultiFrameMessageTransmission1
       1560  _CANTX
       1666  _CANTX_BUFFER_CHECK
       16C0  _MOB_ERROR_CHECKER
       16E7  _STANDBY_MODE
       16ED  _ENABLE_MODE
       170C  _CAN_FUNCTIONS
       1731  _init_CS8416
       175D  _CS8416_write_ALL
       176C  _CS8416_write1
       177B  _CS8416_write_data
       178C  _CS8416_read1
       17A0  _CS8416_read_data
       17B0  _CS8416_READ_LOCK_ALL
       17BF  _wait
       17C7  _INVERT_DATA
       17D3  _MIRROR
       17FF  _DATA_SETUP
       1A87  _PARAMETER_UPDATE
       1AE1  _CAN_TX_TIMER
       1D54  _DASHBOARD_RESPONSE_SETUP
       2E08  _SAVE_INFORMATION_EEPROM
       2E16  _RESTORE_INFORMATION_EEPROM
       2E25  _MESSAGE_CREATOR_PARAMETER_22
       2F85  _MESSAGE_CREATOR_PARAMETER_22_RESPONSE
       2FD6  _MESSAGE_CREATOR_PARAMETER_21
       3123  _MESSAGE_CREATOR_PARAMETER_40
       3271  _readFlashBytes
       3297  _readFlashString
       32CC  _copyConstString
       32F1  _readSupplierName
       3318  _getSupplierName
       3331  _readHardwareType
       3346  _getHardwareType
       3357  _readProductType
       337C  _getProductType
       3395  _readSerialNumber
       33AA  _getSerialNumber
       33C1  _readMibBaseOid
       33D6  _getMibBaseOid
       33F6  _readProductName
       3412  _getProductName
       342B  _getCardDescriptor
       343B  _isSupportedUpgrade
       344E  _setBaseProductInfo
       3491  _eepromReadByte
       3498  __eepromWriteByte
       34A0  _eepromWriteByte
       34AE  push_arg4
       34B0  push_arg2
       34B3  div32u
       34B5  mod32u
       34B9  div32s
       34BB  mod32s
       34E7  long_div_prolog
       34FA  long_div_epilog
       350A  tst_R16_R19
       350F  tst_R24_R27
       3514  neg_R24_R27
       351D  empy16s
       352D  pop_xgset003C
       3532  pop_xgsetF0FC
       353D  push_xgsetF0FC
       353F  push_xgset30FC
       3541  push_xgset00FC
       3543  push_xgset003C
       3548  push_xgset300C
       354D  pop_xgset300C
       3552  push_xgsetF00C
       3559  pop_xgsetF00C
       3560  push_xgset303C
       3567  pop_xgset303C
       356E  push_xgsetF03C
       3577  pop_xgsetF03C
       3580  neg32
       3589  lsl8
       358F  asgnblk
       35A7  _cmemcpyx
       35B3  _cstrlen
       35C0  _cstrncpy
       35D4  _isprint
       35DE  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   012A =    298. bytes (rel,con,ram)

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
       01FA  _upgrade_device
       01FB  _pointer_index
       01FC  _interrupt_counter
       01FE  _dashboard_initializing
       01FF  _tx_interrupt_counter
       0201  _can_data_rx
       0203  _dashboard_index
       0204  _MOB_error_counter
       0206  _dashboard_count
       0207  _MOB_buffer_free
       0208  _MOB_error
       0209  _lock_status
       020A  _lock_counter
       020C  _dashboard_enabled
       020D  _create_message
       020E  _restore_start
       020F  _restart_sent
       0210  _ParamSoftwareRev_Message
       0219  _signal_status_change
       021A  _aes1_lock
       021B  _paes1_lock
       021C  _save_settings
       021D  _smpte_alarm_enabled
       021E  _eq1_active
       021F  _peq1_active
       0220  product.c:supplierName
       0222  product.c:productType
       0224  product.c:cardDescriptor
       0226  product.c:mibBaseOid
       0228  product.c:upgradesAllowed
       0229  product.c:ptabOk
       022A  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   022A   0402 =   1026. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       022A  _pushbuttons
       022A  __bss_start
       022B  _pb_counter
       022C  _pb_release
       022D  _dip_switches
       022E  _ad_result_lower
       022F  _ad_result_upper
       0230  _ALTERA18
       0231  _ALTERA17
       0232  _ALTERA16
       0233  _ALTERA15
       0234  _ALTERA14
       0235  _ALTERA13
       0236  _ALTERA12
       0237  _ALTERA11
       0238  _ALTERA10
       0239  _ALTERA9
       023A  _ALTERA8
       023B  _ALTERA7
       023C  _ALTERA6
       023D  _ALTERA5
       023E  _ALTERA4
       023F  _ALTERA3
       0240  _ALTERA2
       0241  _ALTERA1
       0242  _ALTERA_BUFFER_in
       025A  _ALTERA_BUFFER_out
       0272  _CANPAGE_temp
       0273  _dashboard_counter_buffer
       033B  _canbus_status_buffer
       034A  _message_test_buffer
       03AE  _MOb_buffer
       048F  _Adata
       0490  _Astatus
       0491  _Aformat
       0492  _ParameterWebsite
       0496  _ParamWebsite
       049A  _ParameterName
       049E  _ParamName
       04A2  _ParamManuName
       04A6  _ParamSoftwareRev
       04AA  _ParamBoardRev
       04AE  _ParamProductName
       04B2  _ParameterManu
       04B6  _ParameterSoftware
       04BA  _ParameterBoard
       04BE  _ParameterProduct
       04C2  _MenuName1
       04C6  _MenuName0
       04CA  _MenuName
       04CE  _MenuSet1
       04D2  _MenuSet
       04D6  _Menu3OID
       04DA  _Menu2OID
       04DE  _Menu1OID
       04E2  _Menu0OID
       04E6  _Parameter40
       04EA  _ParamOIDS
       04EE  _Parameter36
       04F2  _Parameter31
       04F6  _Parameter35
       04FA  _Parameter33
       04FE  _Parameter32
       0502  _Parameter24
       0506  _Parameter23
       050A  _Parameter22
       050E  _Parameter21
       0512  _ptone_generation
       0513  _Current_Message_Parameter
       0517  _Current_Message
       061B  _tone_generation
       061C  product.c:ptabHeader
       062C  __bss_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   004C =     76. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\iccv7avr\lib\crtatmega.o	[ crtatmega.s ]
v100w.o	[ v100w.c ]
ADC.o	[ ADC.c ]
altera.o	[ altera.c ]
D6201A.o	[ D6201A.c ]
CAN.o	[ CAN.c ]
cs84xx.o	[ cs84xx.c ]
common.o	[ common.c ]
Dashboard.o	[ Dashboard.c ]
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

