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
                             lit   00C6   0737 =   1847. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       00C6  __lit_start
       00F0  _crcTable
       02F0  _MenuName_Message
       02FE  _MenuName1_Message
       0310  _MenuName0_Message
       0320  _Menu1OID_Message
       032C  _Menu3OID_Message
       0338  _Menu2OID_Message
       0340  _MenuSet_Message
       034B  _MenuSet1_Message
       0357  _ParamOIDS_Message
       0377  _ParamManuName_Message
       038A  _Menu0OID_Message
       0396  _ParamProductName_Message
       03A5  _ParamWebsite_Message
       03BB  _ParameterWebsite_Message
       03D0  _ParameterProduct_Message
       03E5  _ParameterName_Message
       03F7  _ParameterManu_Message
       040D  _ParameterSoftware_Message
       0427  _ParamName_Message
       0457  _Parameter21_Message
       04CE  _Parameter24_Message
       0547  _Parameter22_Message
       059B  _Parameter31_Message
       05BA  _Parameter40_Message
       05E4  _Parameter32_Message
       0613  _Parameter35_Message
       0647  _Parameter36_Message
       06FC  __ctype
       07FD  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   07FD   0128 =    296. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       07FD  __idata_start
       0925  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0926   6064 =  24676. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0493  __start
       0493  __text_start
       04B5  _exit
       04B6  _port_init
       04CF  _watchdog_init
       04D4  _initialization
       04ED  _DATA_INITIALIZATION
       04F8  _READ_DIP_SWITCHES
       04FE  _REFRESH_LEDS
       051D  _main
       068E  _adc_init
       0699  _AD_CONVERTER_RESULT
       06CC  _AD_CONVERTER_SETUP
       06F9  _ADDRESS_TABLE
       07DD  _ALTERA_RESET
       07E7  _write_data
       07F8  _read_data
       0808  _read_data1
       0818  _read_data2
       0828  _ALTERA_read_write
       0840  _ALTERA_read
       0892  _ALTERA_read_write_data
       08AE  _PROCESS_MODES
       08C0  _PROCESS_EQ_PUSHBUTTONS
       08C7  _READ_SWITCHES
       08CE  _TRANSLATE_SWITCHES
       08E7  _DEBOUNCE_PUSHBUTTONS
       08FB  _TRANSLATE_EQ_PUSHBUTTONS
       090D  _ALTERA_write
       092A  _timer0_init
       0938  _timer0_ovf_isr
       09A4  _timer1_init
       09C7  _timer1_ovf_isr
       0AD0  _can_rx_isr
       0D6E  _CANRX
       0E67  _getMessageCrc
       0E94  _getMessageCrc1
       0EC1  _CANreset
       1109  _CANinit
       1129  _MultiFrameMessageTransmission
       1378  _MultiFrameMessageTransmission1
       1563  _CANTX
       1669  _CANTX_BUFFER_CHECK
       16C3  _MOB_ERROR_CHECKER
       16EA  _STANDBY_MODE
       16F0  _ENABLE_MODE
       170F  _CAN_FUNCTIONS
       1734  _init_CS8416
       1760  _CS8416_write_ALL
       176F  _CS8416_write1
       177E  _CS8416_write_data
       178F  _CS8416_read1
       17A3  _CS8416_read_data
       17B3  _CS8416_READ_LOCK_ALL
       17C2  _wait
       17CA  _INVERT_DATA
       17D6  _MIRROR
       1802  _DATA_SETUP
       1A8A  _PARAMETER_UPDATE
       1AE4  _CAN_TX_TIMER
       1D4E  _DASHBOARD_RESPONSE_SETUP
       2CEF  _SAVE_INFORMATION_EEPROM
       2CFD  _RESTORE_INFORMATION_EEPROM
       2D0C  _MESSAGE_CREATOR_PARAMETER_22
       2E6C  _MESSAGE_CREATOR_PARAMETER_22_RESPONSE
       2EBD  _MESSAGE_CREATOR_PARAMETER_21
       300A  _MESSAGE_CREATOR_PARAMETER_40
       3158  _readFlashBytes
       317E  _readFlashString
       31B3  _copyConstString
       31D8  _readSupplierName
       31FF  _getSupplierName
       3218  _readHardwareType
       322D  _getHardwareType
       323E  _readProductType
       3263  _getProductType
       327C  _readSerialNumber
       3291  _getSerialNumber
       32A8  _readMibBaseOid
       32BD  _getMibBaseOid
       32DD  _readProductName
       32F9  _getProductName
       3312  _getCardDescriptor
       3322  _isSupportedUpgrade
       3335  _setBaseProductInfo
       3378  _eepromReadByte
       337F  __eepromWriteByte
       3387  _eepromWriteByte
       3395  push_arg4
       3397  push_arg2
       339A  div32u
       339C  mod32u
       33A0  div32s
       33A2  mod32s
       33CE  long_div_prolog
       33E1  long_div_epilog
       33F1  tst_R16_R19
       33F6  tst_R24_R27
       33FB  neg_R24_R27
       3404  empy16s
       3414  pop_xgset003C
       3419  pop_xgsetF0FC
       3424  push_xgsetF0FC
       3426  push_xgset30FC
       3428  push_xgset00FC
       342A  push_xgset003C
       342F  push_xgset300C
       3434  pop_xgset300C
       3439  push_xgsetF00C
       3440  pop_xgsetF00C
       3447  push_xgset303C
       344E  pop_xgset303C
       3455  push_xgsetF03C
       345E  pop_xgsetF03C
       3467  neg32
       3470  lsl8
       3476  asgnblk
       348E  _cmemcpyx
       349A  _cstrlen
       34A7  _cstrncpy
       34BB  _isprint
       34C5  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0128 =    296. bytes (rel,con,ram)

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
       020E  _ParamSoftwareRev_Message
       0217  _signal_status_change
       0218  _aes1_lock
       0219  _paes1_lock
       021A  _save_settings
       021B  _smpte_alarm_enabled
       021C  _eq1_active
       021D  _peq1_active
       021E  product.c:supplierName
       0220  product.c:productType
       0222  product.c:cardDescriptor
       0224  product.c:mibBaseOid
       0226  product.c:upgradesAllowed
       0227  product.c:ptabOk
       0228  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0228   0402 =   1026. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0228  _pushbuttons
       0228  __bss_start
       0229  _pb_counter
       022A  _pb_release
       022B  _dip_switches
       022C  _ad_result_lower
       022D  _ad_result_upper
       022E  _ALTERA18
       022F  _ALTERA17
       0230  _ALTERA16
       0231  _ALTERA15
       0232  _ALTERA14
       0233  _ALTERA13
       0234  _ALTERA12
       0235  _ALTERA11
       0236  _ALTERA10
       0237  _ALTERA9
       0238  _ALTERA8
       0239  _ALTERA7
       023A  _ALTERA6
       023B  _ALTERA5
       023C  _ALTERA4
       023D  _ALTERA3
       023E  _ALTERA2
       023F  _ALTERA1
       0240  _ALTERA_BUFFER_in
       0258  _ALTERA_BUFFER_out
       0270  _CANPAGE_temp
       0271  _dashboard_counter_buffer
       0339  _canbus_status_buffer
       0348  _message_test_buffer
       03AC  _MOb_buffer
       048D  _Adata
       048E  _Astatus
       048F  _Aformat
       0490  _ParameterWebsite
       0494  _ParamWebsite
       0498  _ParameterName
       049C  _ParamName
       04A0  _ParamManuName
       04A4  _ParamSoftwareRev
       04A8  _ParamBoardRev
       04AC  _ParamProductName
       04B0  _ParameterManu
       04B4  _ParameterSoftware
       04B8  _ParameterBoard
       04BC  _ParameterProduct
       04C0  _MenuName1
       04C4  _MenuName0
       04C8  _MenuName
       04CC  _MenuSet1
       04D0  _MenuSet
       04D4  _Menu3OID
       04D8  _Menu2OID
       04DC  _Menu1OID
       04E0  _Menu0OID
       04E4  _Parameter40
       04E8  _ParamOIDS
       04EC  _Parameter36
       04F0  _Parameter31
       04F4  _Parameter35
       04F8  _Parameter33
       04FC  _Parameter32
       0500  _Parameter24
       0504  _Parameter23
       0508  _Parameter22
       050C  _Parameter21
       0510  _ptone_generation
       0511  _Current_Message_Parameter
       0515  _Current_Message
       0619  _tone_generation
       061A  product.c:ptabHeader
       062A  __bss_end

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

