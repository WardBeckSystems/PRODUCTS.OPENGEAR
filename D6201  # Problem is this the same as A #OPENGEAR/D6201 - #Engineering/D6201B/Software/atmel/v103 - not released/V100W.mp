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
                             lit   00C6   0810 =   2064. bytes (rel,con,rom)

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
       03B0  _ParamProductName_Message
       03BB  _ParamManuName_Message
       03D1  _Menu0OID_Message
       03DF  _ParamWebsite_Message
       03F5  _ParameterWebsite_Message
       040A  _ParameterProduct_Message
       041F  _ParameterName_Message
       0431  _ParameterManu_Message
       044B  _ParameterSoftware_Message
       0465  _Parameter22_Message
       0495  _Parameter23_Message
       04C5  _Parameter21_Message
       053E  _Parameter31_Message
       055D  _Parameter310_Message
       058C  _Parameter311_Message
       05BB  _Parameter32_Message
       05EA  _Parameter33_Message
       0619  _Parameter34_Message
       064A  _Parameter35_Message
       067E  _Parameter36_Message
       06B2  _Parameter38_Message
       07D5  __ctype
       08D6  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   08D6   0133 =    307. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       08D6  __idata_start
       0A09  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0A0A   845A =  33882. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0505  __start
       0505  __text_start
       0527  _exit
       0528  _port_init
       053F  _watchdog_init
       0544  _initialization
       055D  _DATA_INITIALIZATION
       0568  _READ_DIP_SWITCHES
       056E  _REFRESH_LEDS
       05AB  _main
       0720  _adc_init
       072B  _AD_CONVERTER_RESULT
       075E  _AD_CONVERTER_SETUP
       078B  _ADDRESS_TABLE
       086F  _ALTERA_RESET
       0879  _write_data
       088A  _read_data
       089A  _read_data1
       08AA  _read_data2
       08BA  _ALTERA_read_write
       08D2  _ALTERA_read
       0924  _ALTERA_read_write_data
       0940  _PROCESS_MODES
       0981  _PROCESS_EQ_PUSHBUTTONS
       0988  _READ_SWITCHES
       0994  _TRANSLATE_SWITCHES
       09AD  _DEBOUNCE_PUSHBUTTONS
       09C1  _TRANSLATE_EQ_PUSHBUTTONS
       09DD  _ALTERA_write
       0A8D  _timer0_init
       0A9B  _timer0_ovf_isr
       0B07  _timer1_init
       0B2A  _timer1_ovf_isr
       0C23  _can_rx_isr
       0EC1  _CANRX
       0FBA  _getMessageCrc
       0FE7  _getMessageCrc1
       1014  _CANreset
       125C  _CANinit
       127C  _MultiFrameMessageTransmission
       14CB  _MultiFrameMessageTransmission1
       16B6  _CANTX
       17BC  _CANTX_BUFFER_CHECK
       1816  _MOB_ERROR_CHECKER
       183D  _STANDBY_MODE
       1843  _ENABLE_MODE
       1862  _CAN_FUNCTIONS
       1887  _init_CS8416
       18B5  _CS8416_write_ALL
       18C6  _CS8416_write1
       18D5  _CS8416_write2
       18E4  _CS8416_write_data
       18F5  _CS8416_read1
       1909  _CS8416_read2
       191D  _CS8416_read_data
       192D  _CS8416_READ_LOCK_ALL
       1944  _wait
       194C  _INVERT_DATA
       1958  _MIRROR
       1984  _PARAMETER_UPDATE
       1A2F  _DATA_SETUP
       1D0F  _CAN_TX_TIMER
       21AB  _DASHBOARD_RESPONSE_SETUP
       3D11  _SAVE_INFORMATION_EEPROM
       3D2D  _RESTORE_INFORMATION_EEPROM
       3D4C  _MESSAGE_CREATOR_PARAMETER_7B
       3DB2  _MESSAGE_CREATOR_PARAMETER_7B_RESPONSE
       3DF9  _MESSAGE_CREATOR_PARAMETER_7C
       3E5F  _MESSAGE_CREATOR_PARAMETER_7C_RESPONSE
       3EA6  _MESSAGE_CREATOR_PARAMETER_7D
       3F0C  _MESSAGE_CREATOR_PARAMETER_7D_RESPONSE
       3F53  _MESSAGE_CREATOR_PARAMETER_22
       40BB  _MESSAGE_CREATOR_PARAMETER_22_RESPONSE
       410C  _MESSAGE_CREATOR_PARAMETER_21
       4277  _MESSAGE_CREATOR_PARAMETER_40
       43C5  _eepromReadByte
       43CC  __eepromWriteByte
       43D4  _eepromWriteByte
       43E2  _readFlashBytes
       4408  _readFlashString
       443D  _copyConstString
       4462  _readSupplierName
       4489  _getSupplierName
       44A2  _readHardwareType
       44B7  _getHardwareType
       44C8  _readProductType
       44ED  _getProductType
       4506  _readSerialNumber
       451B  _getSerialNumber
       4532  _readMibBaseOid
       4547  _getMibBaseOid
       4567  _readProductName
       4583  _getProductName
       459C  _getCardDescriptor
       45AC  _isSupportedUpgrade
       45BF  _setBaseProductInfo
       4602  push_arg4
       4604  push_arg2
       4607  div32u
       4609  mod32u
       460D  div32s
       460F  mod32s
       463B  long_div_prolog
       464E  long_div_epilog
       465E  tst_R16_R19
       4663  tst_R24_R27
       4668  neg_R24_R27
       4671  empy16s
       4681  pop_xgset003C
       4686  pop_xgsetF0FC
       4691  push_xgsetF0FC
       4693  push_xgset30FC
       4695  push_xgset00FC
       4697  push_xgset003C
       469C  push_xgset300C
       46A1  pop_xgset300C
       46A6  push_xgsetF00C
       46AD  pop_xgsetF00C
       46B4  push_xgset303C
       46BB  pop_xgset303C
       46C2  push_xgsetF03C
       46CB  pop_xgsetF03C
       46D4  neg32
       46DD  lsl8
       46E3  asgnblk
       46FB  _cmemcpyx
       4707  _cstrlen
       4714  _cstrncpy
       4728  _isprint
       4732  __text_end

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
D6201B.o	[ D6201B.c ]
CAN.o	[ CAN.c ]
cs84xx.o	[ cs84xx.c ]
common.o	[ common.c ]
Dashboard.o	[ Dashboard.c ]
eeprom.o	[ eeprom.c ]
product.o	[ product.c ]
<library>	[ asave.s, div32.s, emul16s.s, gpop2.s, gpop5.s, gpush.s, gpushx.s, gpushz.s, gpusha.s, gpushb.s, lneg.s ]
[ lsl8.s, struct.s, cmemcpyx.s, cstrlen.s, cstrncpy.s, isprint.s, ctype.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

