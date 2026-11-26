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
                             lit   00C6   0652 =   1618. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       00C6  _crcTable
       00C6  __lit_start
       02C6  _MenuName_Message
       02D4  _MenuName1_Message
       02E6  _MenuName0_Message
       02F6  _ParamManuName_Message
       030C  _Menu0OID_Message
       031A  _ParamProductName_Message
       0325  _Menu1OID_Message
       032D  _Menu2OID_Message
       033B  _Menu3OID_Message
       0347  _MenuSet_Message
       0352  _MenuSet1_Message
       035E  _ParamOIDS_Message
       037A  _ParamName_Message
       03A0  _ParamWebsite_Message
       03B6  _ParameterWebsite_Message
       03CB  _ParameterProduct_Message
       03E0  _ParameterName_Message
       03F2  _ParameterManu_Message
       0408  _ParameterSoftware_Message
       0422  _Parameter21_Message
       0487  _Parameter22_Message
       04B5  _Parameter31_Message
       04D4  _Parameter33_Message
       0522  _Parameter32_Message
       0579  _Parameter36_Message
       0617  __ctype
       0718  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   0718   013F =    319. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0718  __idata_start
       0857  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0858   5E04 =  24068. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       042C  __start
       042C  __text_start
       044E  _exit
       044F  _port_init
       0464  _watchdog_init
       0469  _init_devices
       0482  _INVERT_DATA
       048E  _READ_DIP_SWITCHES
       0492  _MIRROR
       04BE  _main
       06B6  _wait
       06BE  _REFRESH_LEDS
       0710  _NO_LOCK_CHIRP
       073A  _init_CS8416
       0751  _CS8416_write_ALL
       0760  _CS8416_write1
       076F  _CS8416_write_data
       0780  _CS8416_read1
       0794  _CS8416_read_data
       07A4  _CS8416_READ_LOCK_ALL
       07B3  _RESET_CS8416
       080D  _ALTERA_RESET
       0817  _write_data
       0832  _read_data
       0842  _read_data1
       0852  _read_data2
       0862  _ALTERA_read_write
       087A  _ALTERA_read
       0896  _ALTERA_read_write_data
       08B2  _timer0_init
       08C0  _timer0_ovf_isr
       0930  _timer1_init
       0953  _timer1_ovf_isr
       0A4C  _can_rx_isr
       0CE7  _CANRX
       0DE0  _getMessageCrc
       0E0D  _getMessageCrc1
       0E3A  _CANreset
       0FC1  _CAN_setup
       0FC5  _CANinit
       0FE5  _MultiFrameMessageTransmission
       1234  _MultiFrameMessageTransmission1
       141F  _CANTX
       1525  _CANTX_BUFFER_CHECK
       157F  _MOB_ERROR_CHECKER
       15A6  _STANDBY_MODE
       15AC  _ENABLE_MODE
       15CB  _CAN_FUNCTIONS
       15F0  _ALTERA_write
       1674  _adc_init
       167F  _AD_CONVERTER_RESULT
       16B2  _AD_CONVERTER_SETUP
       16DF  _ADDRESS_TABLE
       17C3  _PARAMETER_UPDATE
       1818  _DATA_SETUP
       1A74  _CAN_TX_TIMER
       1CBB  _DASHBOARD_RESPONSE_SETUP
       2B47  _SAVE_INFORMATION_EEPROM
       2B5C  _RESTORE_INFORMATION_EEPROM
       2B74  _MESSAGE_CREATOR_PARAMETER_22
       2CD4  _MESSAGE_CREATOR_PARAMETER_22_RESPONSE
       2D26  _MESSAGE_CREATOR_PARAMETER_21
       2E73  _MESSAGE_CREATOR_PARAMETER_40
       2FC1  _readFlashBytes
       2FE7  _readFlashString
       301C  _copyConstString
       3041  _readSupplierName
       3068  _getSupplierName
       3081  _readHardwareType
       3096  _getHardwareType
       30A7  _readProductType
       30CC  _getProductType
       30E5  _readSerialNumber
       30FA  _getSerialNumber
       3111  _readMibBaseOid
       3126  _getMibBaseOid
       3146  _readProductName
       3162  _getProductName
       317B  _getCardDescriptor
       318B  _isSupportedUpgrade
       319E  _setBaseProductInfo
       31E1  _eepromReadByte
       31E8  __eepromWriteByte
       31F0  _eepromWriteByte
       31FE  push_arg4
       3200  push_arg2
       3203  div32u
       3205  mod32u
       3209  div32s
       320B  mod32s
       3237  long_div_prolog
       324A  long_div_epilog
       325A  tst_R16_R19
       325F  tst_R24_R27
       3264  neg_R24_R27
       326D  empy16s
       327D  pop_xgset003C
       3282  pop_xgsetF0FC
       328D  push_xgsetF0FC
       328F  push_xgset30FC
       3291  push_xgset00FC
       3293  push_xgset003C
       3298  push_xgset300C
       329D  pop_xgset300C
       32A2  push_xgsetF00C
       32A9  pop_xgsetF00C
       32B0  push_xgset303C
       32B7  pop_xgset303C
       32BE  push_xgsetF03C
       32C7  pop_xgsetF03C
       32D0  neg32
       32D9  lsl8
       32DF  asgnblk
       32F7  _cmemcpyx
       3303  _cstrlen
       3310  _cstrncpy
       3324  _isprint
       332E  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   013F =    319. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  _select1
       0100  __data_start
       0101  _pselect1
       0102  _slot_address
       0103  _pslot_address
       0104  _mod_address
       0105  _no_of_adc_resets
       0106  _pAstatus
       0107  _lock_status
       0108  _lock_counter
       010A  _pALTERA13
       010B  _pALTERA1
       010C  _pALTERA2
       010D  _destination_address
       010E  _message_type
       010F  _message_type_response
       0110  _length
       0111  _flags
       0112  _frame_count
       0113  _mob_temp
       0114  _allow_tx
       0115  _completed_CAN_tx
       0116  _command_response
       0117  _start_parameter_dump
       0118  _time_elasped
       011C  _timer_constant
       0120  _message_index
       0121  _MOB_test_buffer
       0185  _MOB_test_index
       0186  _MOB_read_buffer
       01EA  _source_test_index
       01EB  _canbus_status
       01EC  _canbus_status_page_hold
       01ED  _reboot_device
       01EE  _upgrade_device
       01EF  _pointer_index
       01F0  _interrupt_counter
       01F2  _dashboard_initializing
       01F3  _tx_interrupt_counter
       01F5  _can_data_rx
       01F7  _dashboard_index
       01F8  _MOB_error_counter
       01FA  _dashboard_count
       01FB  _MOB_buffer_free
       01FC  _MOB_error
       01FD  _board_revision
       01FE  _paes1_lock
       01FF  _paes2_lock
       0200  _peq1_active
       0201  _peq2_active
       0202  _adc_reset
       0203  _dip_switch_enabled
       0204  _reset_adc
       0205  _aes1_lock
       0206  _reference_sel
       0207  _preference_sel
       0208  _clocks_stable_count
       020A  _reset_count
       020C  _clocks_stable
       020D  _Astatus_change
       020E  _sample_rate_change
       020F  _adc_reset_complete
       0210  _count
       0212  _ad_master_mode
       0213  _ad_zcal
       0214  _lock_status_changed
       0215  _da_disabled
       0216  _initial_write
       0217  _ad_result
       0219  _ad_flag
       021A  _ad_counter
       021C  _counter
       021D  _create_message
       021E  _restore_start
       021F  _restart_sent
       0220  _dashboard_enabled
       0221  _parameter_change
       0222  _parameter_refresh
       0223  _parameter_tx_complete
       0224  _smpte_alarm_enabled
       0225  _ParamSoftwareRev_Message
       022E  _signal_status_change
       022F  _save_settings
       0230  _reference
       0231  _preference
       0232  _sample_rate
       0233  _psample_rate
       0234  _send_parameter_change
       0235  product.c:supplierName
       0237  product.c:productType
       0239  product.c:cardDescriptor
       023B  product.c:mibBaseOid
       023D  product.c:upgradesAllowed
       023E  product.c:ptabOk
       023F  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   023F   03C5 =    965. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       023F  __bss_start
       023F  _Astatus_temp
       0240  _no_lock_counter
       0242  _chirp_on
       0243  _dip_switches
       0244  _Adata
       0245  _Astatus
       0246  _Aformat
       0247  _ALTERA18
       0248  _ALTERA17
       0249  _ALTERA16
       024A  _ALTERA15
       024B  _ALTERA14
       024C  _ALTERA13
       024D  _ALTERA12
       024E  _ALTERA11
       024F  _ALTERA10
       0250  _ALTERA9
       0251  _ALTERA8
       0252  _ALTERA7
       0253  _ALTERA6
       0254  _ALTERA5
       0255  _ALTERA4
       0256  _ALTERA3
       0257  _ALTERA2
       0258  _ALTERA1
       0259  _ALTERA_BUFFER_in
       025B  _ALTERA_BUFFER_out
       025D  _MOb_buffer
       033E  _CANPAGE_temp
       033F  _dashboard_counter_buffer
       0407  _canbus_status_buffer
       0416  _message_test_buffer
       047A  _ad_result_lower
       047B  _ad_result_upper
       047C  _ParameterName
       0480  _ParamName
       0484  _ParameterWebsite
       0488  _ParamWebsite
       048C  _ParamManuName
       0490  _ParamSoftwareRev
       0494  _ParamBoardRev
       0498  _ParamProductName
       049C  _ParameterManu
       04A0  _ParameterSoftware
       04A4  _ParameterBoard
       04A8  _ParameterProduct
       04AC  _MenuName1
       04B0  _MenuName0
       04B4  _MenuName
       04B8  _MenuSet1
       04BC  _MenuSet
       04C0  _Menu3OID
       04C4  _Menu2OID
       04C8  _Menu1OID
       04CC  _Menu0OID
       04D0  _ParamOIDS
       04D4  _Parameter33
       04D8  _Parameter36
       04DC  _Parameter32
       04E0  _Parameter31
       04E4  _Parameter22
       04E8  _Parameter21
       04EC  _Current_Message_Parameter
       04F0  _Current_Message
       05F4  product.c:ptabHeader
       0604  __bss_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   004C =     76. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\iccv7avr\lib\crtatmega.o	[ crtatmega.s ]
d6203_test.o	[ d6203_test.c ]
cs84xx.o	[ cs84xx.c ]
altera.o	[ altera.c ]
CAN.o	[ CAN.c ]
D6203A.o	[ D6203A.c ]
ADC.o	[ ADC.c ]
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

