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
                             lit   00C6   076F =   1903. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       00C6  __lit_start
       00F3  _crcTable
       02F3  _MenuName_Message
       0301  _MenuName1_Message
       0313  _MenuName0_Message
       0323  _Menu1OID_Message
       032F  _Menu3OID_Message
       033B  _Menu2OID_Message
       0345  _MenuSet_Message
       0350  _MenuSet1_Message
       035C  _ParamOIDS_Message
       0384  _ParamManuName_Message
       039A  _Menu0OID_Message
       03A8  _ParamProductName_Message
       03B3  _ParamWebsite_Message
       03C9  _ParameterWebsite_Message
       03DE  _ParameterProduct_Message
       03F3  _ParameterName_Message
       0405  _ParameterManu_Message
       041B  _ParameterSoftware_Message
       0435  _ParamName_Message
       0465  _Parameter21_Message
       04DC  _Parameter24_Message
       0555  _Parameter22_Message
       05A9  _Parameter31_Message
       05C8  _Parameter40_Message
       05F2  _Parameter32_Message
       0621  _Parameter35_Message
       0655  _Parameter36_Message
       0734  __ctype
       0835  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   0835   012B =    299. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0835  __idata_start
       0960  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0960   6EAE =  28334. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       04B0  __start
       04B0  __text_start
       04D2  _exit
       04D3  _port_init
       04EC  _watchdog_init
       04F1  _initialization
       050A  _DATA_INITIALIZATION
       0515  _READ_DIP_SWITCHES
       051B  _REFRESH_LEDS
       053A  _main
       06AB  _adc_init
       06B6  _AD_CONVERTER_RESULT
       06E9  _AD_CONVERTER_SETUP
       0716  _ADDRESS_TABLE
       07FA  _ALTERA_RESET
       0804  _write_data
       0815  _read_data
       0825  _read_data1
       0835  _read_data2
       0845  _ALTERA_read_write
       085D  _ALTERA_read
       08AF  _ALTERA_read_write_data
       08CB  _PROCESS_MODES
       08DD  _PROCESS_EQ_PUSHBUTTONS
       08E4  _READ_SWITCHES
       08EB  _TRANSLATE_SWITCHES
       0904  _DEBOUNCE_PUSHBUTTONS
       0918  _TRANSLATE_EQ_PUSHBUTTONS
       092A  _ALTERA_write
       0947  _timer0_init
       0955  _timer0_ovf_isr
       09C1  _timer1_init
       09E4  _timer1_ovf_isr
       0AED  _can_rx_isr
       0D8B  _CANRX
       0E84  _getMessageCrc
       0EB1  _getMessageCrc1
       0EDE  _CANreset
       1126  _CANinit
       1146  _MultiFrameMessageTransmission
       1395  _MultiFrameMessageTransmission1
       1580  _CANTX
       1686  _CANTX_BUFFER_CHECK
       16E0  _MOB_ERROR_CHECKER
       1707  _STANDBY_MODE
       170D  _ENABLE_MODE
       172C  _CAN_FUNCTIONS
       1751  _init_CS8416
       177D  _CS8416_write_ALL
       178C  _CS8416_write1
       179B  _CS8416_write_data
       17AC  _CS8416_read1
       17C0  _CS8416_read_data
       17D0  _CS8416_READ_LOCK_ALL
       17DF  _wait
       17E7  _INVERT_DATA
       17F3  _MIRROR
       181F  _DATA_SETUP
       1AA9  _PARAMETER_UPDATE
       1B03  _CAN_TX_TIMER
       1D72  _DASHBOARD_RESPONSE_SETUP
       3106  _SAVE_INFORMATION_EEPROM
       3114  _RESTORE_INFORMATION_EEPROM
       3123  _MESSAGE_CREATOR_PARAMETER_22
       3283  _MESSAGE_CREATOR_PARAMETER_22_RESPONSE
       32D4  _MESSAGE_CREATOR_PARAMETER_21
       3421  _MESSAGE_CREATOR_PARAMETER_40
       356F  _MESSAGE_CREATOR_PARAMETER_61
       36BE  _MESSAGE_CREATOR_PARAMETER_FF09
       3705  _MESSAGE_CREATOR_PARAMETER_FF05
       374C  _MESSAGE_CREATOR_PARAMETER_62
       389A  _readFlashBytes
       38C0  _readFlashString
       38F5  _copyConstString
       391A  _readSupplierName
       3941  _getSupplierName
       395A  _readHardwareType
       396F  _getHardwareType
       3980  _readProductType
       39A5  _getProductType
       39BE  _readSerialNumber
       39D3  _getSerialNumber
       39EA  _readMibBaseOid
       39FF  _getMibBaseOid
       3A1F  _readProductName
       3A3B  _getProductName
       3A54  _getCardDescriptor
       3A64  _isSupportedUpgrade
       3A77  _setBaseProductInfo
       3ABA  _eepromReadByte
       3AC1  __eepromWriteByte
       3AC9  _eepromWriteByte
       3AD7  push_arg4
       3AD9  push_arg2
       3ADC  div32u
       3ADE  mod32u
       3AE2  div32s
       3AE4  mod32s
       3B10  long_div_prolog
       3B23  long_div_epilog
       3B33  tst_R16_R19
       3B38  tst_R24_R27
       3B3D  neg_R24_R27
       3B46  empy16s
       3B56  pop_xgset003C
       3B5B  pop_xgsetF0FC
       3B66  push_xgsetF0FC
       3B68  push_xgset30FC
       3B6A  push_xgset00FC
       3B6C  push_xgset003C
       3B71  push_xgset300C
       3B76  pop_xgset300C
       3B7B  push_xgsetF00C
       3B82  pop_xgsetF00C
       3B89  push_xgset303C
       3B90  pop_xgset303C
       3B97  push_xgsetF03C
       3BA0  pop_xgsetF03C
       3BA9  neg32
       3BB2  lsl8
       3BB8  asgnblk
       3BD0  _cmemcpyx
       3BDC  _cstrlen
       3BE9  _cstrncpy
       3BFD  _isprint
       3C07  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   012B =    299. bytes (rel,con,ram)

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
       020D  _restore_occurred
       020E  _create_message
       020F  _ParamSoftwareRev_Message
       021A  _signal_status_change
       021B  _aes1_lock
       021C  _paes1_lock
       021D  _save_settings
       021E  _smpte_alarm_enabled
       021F  _eq1_active
       0220  _peq1_active
       0221  product.c:supplierName
       0223  product.c:productType
       0225  product.c:cardDescriptor
       0227  product.c:mibBaseOid
       0229  product.c:upgradesAllowed
       022A  product.c:ptabOk
       022B  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   022B   0404 =   1028. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       022B  __bss_start
       022B  _pushbuttons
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
       0514  _restore_stop
       0515  _restore_start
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

