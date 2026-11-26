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
                           idata   08D6   0131 =    305. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       08D6  __idata_start
       0A07  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0A08   822A =  33322. bytes (rel,con,rom)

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
       21A1  _DASHBOARD_RESPONSE_SETUP
       3BF8  _SAVE_INFORMATION_EEPROM
       3C14  _RESTORE_INFORMATION_EEPROM
       3C33  _MESSAGE_CREATOR_PARAMETER_7B
       3C99  _MESSAGE_CREATOR_PARAMETER_7B_RESPONSE
       3CE0  _MESSAGE_CREATOR_PARAMETER_7C
       3D46  _MESSAGE_CREATOR_PARAMETER_7C_RESPONSE
       3D8D  _MESSAGE_CREATOR_PARAMETER_7D
       3DF3  _MESSAGE_CREATOR_PARAMETER_7D_RESPONSE
       3E3A  _MESSAGE_CREATOR_PARAMETER_22
       3FA2  _MESSAGE_CREATOR_PARAMETER_22_RESPONSE
       3FF3  _MESSAGE_CREATOR_PARAMETER_21
       415E  _MESSAGE_CREATOR_PARAMETER_40
       42AC  _eepromReadByte
       42B3  __eepromWriteByte
       42BB  _eepromWriteByte
       42C9  _readFlashBytes
       42EF  _readFlashString
       4324  _copyConstString
       4349  _readSupplierName
       4370  _getSupplierName
       4389  _readHardwareType
       439E  _getHardwareType
       43AF  _readProductType
       43D4  _getProductType
       43ED  _readSerialNumber
       4402  _getSerialNumber
       4419  _readMibBaseOid
       442E  _getMibBaseOid
       444E  _readProductName
       446A  _getProductName
       4483  _getCardDescriptor
       4493  _isSupportedUpgrade
       44A6  _setBaseProductInfo
       44E9  push_arg4
       44EB  push_arg2
       44EE  div32u
       44F0  mod32u
       44F4  div32s
       44F6  mod32s
       4522  long_div_prolog
       4535  long_div_epilog
       4545  tst_R16_R19
       454A  tst_R24_R27
       454F  neg_R24_R27
       4558  empy16s
       4568  pop_xgset003C
       456D  pop_xgsetF0FC
       4578  push_xgsetF0FC
       457A  push_xgset30FC
       457C  push_xgset00FC
       457E  push_xgset003C
       4583  push_xgset300C
       4588  pop_xgset300C
       458D  push_xgsetF00C
       4594  pop_xgsetF00C
       459B  push_xgset303C
       45A2  pop_xgset303C
       45A9  push_xgsetF03C
       45B2  pop_xgsetF03C
       45BB  neg32
       45C4  lsl8
       45CA  asgnblk
       45E2  _cmemcpyx
       45EE  _cstrlen
       45FB  _cstrncpy
       460F  _isprint
       4619  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0131 =    305. bytes (rel,con,ram)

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
       021C  _ParamSoftwareRev_Message
       0225  _save_settings
       0226  _create_message
       0227  product.c:supplierName
       0229  product.c:productType
       022B  product.c:cardDescriptor
       022D  product.c:mibBaseOid
       022F  product.c:upgradesAllowed
       0230  product.c:ptabOk
       0231  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0231   040E =   1038. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0231  _pushbuttons
       0231  __bss_start
       0232  _pb_counter
       0233  _pb_release
       0234  _dip_switches
       0235  _ad_result_lower
       0236  _ad_result_upper
       0237  _ALTERA18
       0238  _ALTERA17
       0239  _ALTERA16
       023A  _ALTERA15
       023B  _ALTERA14
       023C  _ALTERA13
       023D  _ALTERA12
       023E  _ALTERA11
       023F  _ALTERA10
       0240  _ALTERA9
       0241  _ALTERA8
       0242  _ALTERA7
       0243  _ALTERA6
       0244  _ALTERA5
       0245  _ALTERA4
       0246  _ALTERA3
       0247  _ALTERA2
       0248  _ALTERA1
       0249  _ALTERA_BUFFER_in
       0261  _ALTERA_BUFFER_out
       0279  _CANPAGE_temp
       027A  _dashboard_counter_buffer
       0342  _canbus_status_buffer
       0351  _message_test_buffer
       03B5  _MOb_buffer
       0496  _Adata
       0497  _Astatus
       0498  _Aformat
       0499  _Current_Message_Parameter
       049D  _ParameterWebsite
       04A1  _ParamWebsite
       04A5  _ParameterName
       04A9  _ParamName
       04AD  _ParamManuName
       04B1  _ParamSoftwareRev
       04B5  _ParamBoardRev
       04B9  _ParamProductName
       04BD  _ParameterManu
       04C1  _ParameterSoftware
       04C5  _ParameterBoard
       04C9  _ParameterProduct
       04CD  _MenuName1
       04D1  _MenuName0
       04D5  _MenuName
       04D9  _MenuSet1
       04DD  _MenuSet
       04E1  _Menu3OID
       04E5  _Menu2OID
       04E9  _Menu1OID
       04ED  _Menu0OID
       04F1  _Parameter38
       04F5  _ParamOIDS
       04F9  _Parameter36
       04FD  _Parameter34
       0501  _Parameter33
       0505  _Parameter32
       0509  _Parameter311
       050D  _Parameter310
       0511  _Parameter31
       0515  _Parameter35
       0519  _Parameter23
       051D  _Parameter22
       0521  _Parameter21
       0525  _ptone_generation2
       0526  _ptone_generation1
       0527  _Current_Message
       062B  _pmode
       062C  _mode
       062D  _tone_generation2
       062E  _tone_generation1
       062F  product.c:ptabHeader
       063F  __bss_end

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

