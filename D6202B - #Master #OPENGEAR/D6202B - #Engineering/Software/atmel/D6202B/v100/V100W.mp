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
                             lit   00C6   080E =   2062. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       00C6  __lit_start
       00C6  _crcTable
       02C6  _MenuName_Message
       02D4  _MenuName1_Message
       02E6  _MenuName0_Message
       02F6  _Menu1OID_Message
       0312  _Menu2OID_Message
       031C  _Menu3OID_Message
       0336  _MenuSet_Message
       0341  _MenuSet1_Message
       034D  _ParamOIDS_Message
       037B  _ParamName_Message
       03AE  _ParamProductName_Message
       03B9  _ParamManuName_Message
       03CF  _Menu0OID_Message
       03DD  _ParamWebsite_Message
       03F3  _ParameterWebsite_Message
       0408  _ParameterProduct_Message
       041D  _ParameterName_Message
       042F  _ParameterManu_Message
       0449  _ParameterSoftware_Message
       0463  _Parameter22_Message
       0493  _Parameter23_Message
       04C3  _Parameter21_Message
       053C  _Parameter31_Message
       055B  _Parameter310_Message
       058A  _Parameter311_Message
       05B9  _Parameter32_Message
       05E8  _Parameter33_Message
       0617  _Parameter34_Message
       0648  _Parameter35_Message
       067C  _Parameter36_Message
       06B0  _Parameter38_Message
       07D3  __ctype
       08D4  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   08D4   0133 =    307. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       08D4  __idata_start
       0A07  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0A08   8460 =  33888. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0504  __start
       0504  __text_start
       0526  _exit
       0527  _port_init
       053E  _watchdog_init
       0543  _initialization
       055C  _DATA_INITIALIZATION
       0567  _READ_DIP_SWITCHES
       056D  _REFRESH_LEDS
       05AA  _main
       071F  _adc_init
       072A  _AD_CONVERTER_RESULT
       075D  _AD_CONVERTER_SETUP
       078A  _ADDRESS_TABLE
       086E  _ALTERA_RESET
       0878  _write_data
       0889  _read_data
       0899  _read_data1
       08A9  _read_data2
       08B9  _ALTERA_read_write
       08D1  _ALTERA_read
       0923  _ALTERA_read_write_data
       093F  _PROCESS_MODES
       0980  _PROCESS_EQ_PUSHBUTTONS
       0987  _READ_SWITCHES
       0993  _TRANSLATE_SWITCHES
       09AC  _DEBOUNCE_PUSHBUTTONS
       09C0  _TRANSLATE_EQ_PUSHBUTTONS
       09DC  _ALTERA_write
       0A8C  _timer0_init
       0A9A  _timer0_ovf_isr
       0B06  _timer1_init
       0B29  _timer1_ovf_isr
       0C22  _can_rx_isr
       0EC0  _CANRX
       0FB9  _getMessageCrc
       0FE6  _getMessageCrc1
       1013  _CANreset
       125B  _CANinit
       127B  _MultiFrameMessageTransmission
       14CA  _MultiFrameMessageTransmission1
       16B5  _CANTX
       17BB  _CANTX_BUFFER_CHECK
       1815  _MOB_ERROR_CHECKER
       183C  _STANDBY_MODE
       1842  _ENABLE_MODE
       1861  _CAN_FUNCTIONS
       1886  _init_CS8416
       18B4  _CS8416_write_ALL
       18C5  _CS8416_write1
       18D4  _CS8416_write2
       18E3  _CS8416_write_data
       18F4  _CS8416_read1
       1908  _CS8416_read2
       191C  _CS8416_read_data
       192C  _CS8416_READ_LOCK_ALL
       1943  _wait
       194B  _INVERT_DATA
       1957  _MIRROR
       1983  _PARAMETER_UPDATE
       1A2E  _DATA_SETUP
       1D0E  _CAN_TX_TIMER
       21A9  _DASHBOARD_RESPONSE_SETUP
       3D13  _SAVE_INFORMATION_EEPROM
       3D2F  _RESTORE_INFORMATION_EEPROM
       3D4E  _MESSAGE_CREATOR_PARAMETER_7B
       3DB4  _MESSAGE_CREATOR_PARAMETER_7B_RESPONSE
       3DFB  _MESSAGE_CREATOR_PARAMETER_7C
       3E61  _MESSAGE_CREATOR_PARAMETER_7C_RESPONSE
       3EA8  _MESSAGE_CREATOR_PARAMETER_7D
       3F0E  _MESSAGE_CREATOR_PARAMETER_7D_RESPONSE
       3F55  _MESSAGE_CREATOR_PARAMETER_22
       40BD  _MESSAGE_CREATOR_PARAMETER_22_RESPONSE
       410E  _MESSAGE_CREATOR_PARAMETER_21
       4279  _MESSAGE_CREATOR_PARAMETER_40
       43C7  _readFlashBytes
       43ED  _readFlashString
       4422  _copyConstString
       4447  _readSupplierName
       446E  _getSupplierName
       4487  _readHardwareType
       449C  _getHardwareType
       44AD  _readProductType
       44D2  _getProductType
       44EB  _readSerialNumber
       4500  _getSerialNumber
       4517  _readMibBaseOid
       452C  _getMibBaseOid
       454C  _readProductName
       4568  _getProductName
       4581  _getCardDescriptor
       4591  _isSupportedUpgrade
       45A4  _setBaseProductInfo
       45E7  _eepromReadByte
       45EE  __eepromWriteByte
       45F6  _eepromWriteByte
       4604  push_arg4
       4606  push_arg2
       4609  div32u
       460B  mod32u
       460F  div32s
       4611  mod32s
       463D  long_div_prolog
       4650  long_div_epilog
       4660  tst_R16_R19
       4665  tst_R24_R27
       466A  neg_R24_R27
       4673  empy16s
       4683  pop_xgset003C
       4688  pop_xgsetF0FC
       4693  push_xgsetF0FC
       4695  push_xgset30FC
       4697  push_xgset00FC
       4699  push_xgset003C
       469E  push_xgset300C
       46A3  pop_xgset300C
       46A8  push_xgsetF00C
       46AF  pop_xgsetF00C
       46B6  push_xgset303C
       46BD  pop_xgset303C
       46C4  push_xgsetF03C
       46CD  pop_xgsetF03C
       46D6  neg32
       46DF  lsl8
       46E5  asgnblk
       46FD  _cmemcpyx
       4709  _cstrlen
       4716  _cstrncpy
       472A  _isprint
       4734  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0133 =    307. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  __data_start
       0100  _eq_pushbuttons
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
       010F  _board_revision
       0110  _input1
       0111  _input2
       0112  _dip_switch_enabled
       0113  _parameter_change
       0114  _parameter_refresh
       0115  _parameter_tx_complete
       0116  _src_reset
       0117  _src_reset_count
       0118  _destination_address
       0119  _message_type
       011A  _message_type_response
       011B  _length
       011C  _flags
       011D  _frame_count
       011E  _mob_temp
       011F  _allow_tx
       0120  _completed_CAN_tx
       0121  _command_response
       0122  _start_parameter_dump
       0123  _time_elasped
       0127  _timer_constant
       012B  _message_index
       012C  _MOB_test_buffer
       0190  _MOB_test_index
       0191  _MOB_read_buffer
       01F5  _source_test_index
       01F6  _canbus_status
       01F7  _canbus_status_page_hold
       01F8  _reboot_device
       01F9  _upgrade_device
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
       020B  _smpte_alarm_enabled
       020C  _paes1_lock
       020D  _paes2_lock
       020E  _peq1_active
       020F  _peq2_active
       0210  _signal_status_change
       0211  _eq1_active
       0212  _eq2_active
       0213  _aes1_lock
       0214  _aes2_lock
       0215  _select1
       0216  _select2
       0217  _pselect1
       0218  _pselect2
       0219  _dashboard_enabled
       021A  _src_select
       021B  _psrc_select
       021C  _restore_start
       021D  _restart_sent
       021E  _ParamSoftwareRev_Message
       0227  _save_settings
       0228  _create_message
       0229  product.c:supplierName
       022B  product.c:productType
       022D  product.c:cardDescriptor
       022F  product.c:mibBaseOid
       0231  product.c:upgradesAllowed
       0232  product.c:ptabOk
       0233  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0233   040E =   1038. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0233  _pushbuttons
       0233  __bss_start
       0234  _pb_counter
       0235  _pb_release
       0236  _dip_switches
       0237  _ad_result_lower
       0238  _ad_result_upper
       0239  _ALTERA18
       023A  _ALTERA17
       023B  _ALTERA16
       023C  _ALTERA15
       023D  _ALTERA14
       023E  _ALTERA13
       023F  _ALTERA12
       0240  _ALTERA11
       0241  _ALTERA10
       0242  _ALTERA9
       0243  _ALTERA8
       0244  _ALTERA7
       0245  _ALTERA6
       0246  _ALTERA5
       0247  _ALTERA4
       0248  _ALTERA3
       0249  _ALTERA2
       024A  _ALTERA1
       024B  _ALTERA_BUFFER_in
       0263  _ALTERA_BUFFER_out
       027B  _CANPAGE_temp
       027C  _dashboard_counter_buffer
       0344  _canbus_status_buffer
       0353  _message_test_buffer
       03B7  _MOb_buffer
       0498  _Adata
       0499  _Astatus
       049A  _Aformat
       049B  _Current_Message_Parameter
       049F  _ParameterWebsite
       04A3  _ParamWebsite
       04A7  _ParameterName
       04AB  _ParamName
       04AF  _ParamManuName
       04B3  _ParamSoftwareRev
       04B7  _ParamBoardRev
       04BB  _ParamProductName
       04BF  _ParameterManu
       04C3  _ParameterSoftware
       04C7  _ParameterBoard
       04CB  _ParameterProduct
       04CF  _MenuName1
       04D3  _MenuName0
       04D7  _MenuName
       04DB  _MenuSet1
       04DF  _MenuSet
       04E3  _Menu3OID
       04E7  _Menu2OID
       04EB  _Menu1OID
       04EF  _Menu0OID
       04F3  _Parameter38
       04F7  _ParamOIDS
       04FB  _Parameter36
       04FF  _Parameter34
       0503  _Parameter33
       0507  _Parameter32
       050B  _Parameter311
       050F  _Parameter310
       0513  _Parameter31
       0517  _Parameter35
       051B  _Parameter23
       051F  _Parameter22
       0523  _Parameter21
       0527  _ptone_generation2
       0528  _ptone_generation1
       0529  _Current_Message
       062D  _pmode
       062E  _mode
       062F  _tone_generation2
       0630  _tone_generation1
       0631  product.c:ptabHeader
       0641  __bss_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   004C =     76. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\iccv7avr\lib\crtatmega.o	[ crtatmega.s ]
v100w.o	[ v100w.c ]
ADC.o	[ ADC.c ]
altera.o	[ altera.c ]
D6202B.o	[ D6202B.c ]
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
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

