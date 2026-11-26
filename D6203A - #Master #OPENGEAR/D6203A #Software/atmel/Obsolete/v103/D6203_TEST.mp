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
                             lit   00C6   064F =   1615. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       00C6  _crcTable
       00C6  __lit_start
       02C6  _MenuName_Message
       02D4  _MenuName1_Message
       02E6  _MenuName0_Message
       02F6  _ParamManuName_Message
       0309  _Menu0OID_Message
       0315  _ParamProductName_Message
       0322  _Menu1OID_Message
       032A  _Menu2OID_Message
       0338  _Menu3OID_Message
       0344  _MenuSet_Message
       034F  _MenuSet1_Message
       035B  _ParamOIDS_Message
       0377  _ParamName_Message
       039D  _ParamWebsite_Message
       03B3  _ParameterWebsite_Message
       03C8  _ParameterProduct_Message
       03DD  _ParameterName_Message
       03EF  _ParameterManu_Message
       0405  _ParameterSoftware_Message
       041F  _Parameter21_Message
       0484  _Parameter22_Message
       04B2  _Parameter31_Message
       04D1  _Parameter33_Message
       051F  _Parameter32_Message
       0576  _Parameter36_Message
       0614  __ctype
       0715  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   0715   013D =    317. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0715  __idata_start
       0852  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0852   5BD2 =  23506. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0429  __start
       0429  __text_start
       044B  _exit
       044C  _port_init
       0461  _watchdog_init
       0466  _init_devices
       047F  _INVERT_DATA
       048B  _READ_DIP_SWITCHES
       048F  _MIRROR
       04BB  _main
       06B3  _wait
       06BB  _REFRESH_LEDS
       070D  _NO_LOCK_CHIRP
       0737  _init_CS8416
       074E  _CS8416_write_ALL
       075D  _CS8416_write1
       076C  _CS8416_write_data
       077D  _CS8416_read1
       0791  _CS8416_read_data
       07A1  _CS8416_READ_LOCK_ALL
       07B0  _RESET_CS8416
       080A  _ALTERA_RESET
       0814  _write_data
       082F  _read_data
       083F  _read_data1
       084F  _read_data2
       085F  _ALTERA_read_write
       0877  _ALTERA_read
       0893  _ALTERA_read_write_data
       08AF  _timer0_init
       08BD  _timer0_ovf_isr
       092D  _timer1_init
       0950  _timer1_ovf_isr
       0A49  _can_rx_isr
       0CE4  _CANRX
       0DDD  _getMessageCrc
       0E0A  _getMessageCrc1
       0E37  _CANreset
       0FBE  _CAN_setup
       0FC2  _CANinit
       0FE2  _MultiFrameMessageTransmission
       1231  _MultiFrameMessageTransmission1
       141C  _CANTX
       1522  _CANTX_BUFFER_CHECK
       157C  _MOB_ERROR_CHECKER
       15A3  _STANDBY_MODE
       15A9  _ENABLE_MODE
       15C8  _CAN_FUNCTIONS
       15ED  _ALTERA_write
       1671  _adc_init
       167C  _AD_CONVERTER_RESULT
       16AF  _AD_CONVERTER_SETUP
       16DC  _ADDRESS_TABLE
       17C0  _PARAMETER_UPDATE
       1815  _DATA_SETUP
       1A70  _CAN_TX_TIMER
       1CAE  _DASHBOARD_RESPONSE_SETUP
       2A2B  _SAVE_INFORMATION_EEPROM
       2A40  _RESTORE_INFORMATION_EEPROM
       2A58  _MESSAGE_CREATOR_PARAMETER_22
       2BB8  _MESSAGE_CREATOR_PARAMETER_22_RESPONSE
       2C0A  _MESSAGE_CREATOR_PARAMETER_21
       2D57  _MESSAGE_CREATOR_PARAMETER_40
       2EA5  _readFlashBytes
       2ECB  _readFlashString
       2F00  _copyConstString
       2F25  _readSupplierName
       2F4C  _getSupplierName
       2F65  _readHardwareType
       2F7A  _getHardwareType
       2F8B  _readProductType
       2FB0  _getProductType
       2FC9  _readSerialNumber
       2FDE  _getSerialNumber
       2FF5  _readMibBaseOid
       300A  _getMibBaseOid
       302A  _readProductName
       3046  _getProductName
       305F  _getCardDescriptor
       306F  _isSupportedUpgrade
       3082  _setBaseProductInfo
       30C5  _eepromReadByte
       30CC  __eepromWriteByte
       30D4  _eepromWriteByte
       30E2  push_arg4
       30E4  push_arg2
       30E7  div32u
       30E9  mod32u
       30ED  div32s
       30EF  mod32s
       311B  long_div_prolog
       312E  long_div_epilog
       313E  tst_R16_R19
       3143  tst_R24_R27
       3148  neg_R24_R27
       3151  empy16s
       3161  pop_xgset003C
       3166  pop_xgsetF0FC
       3171  push_xgsetF0FC
       3173  push_xgset30FC
       3175  push_xgset00FC
       3177  push_xgset003C
       317C  push_xgset300C
       3181  pop_xgset300C
       3186  push_xgsetF00C
       318D  pop_xgsetF00C
       3194  push_xgset303C
       319B  pop_xgset303C
       31A2  push_xgsetF03C
       31AB  pop_xgsetF03C
       31B4  neg32
       31BD  lsl8
       31C3  asgnblk
       31DB  _cmemcpyx
       31E7  _cstrlen
       31F4  _cstrncpy
       3208  _isprint
       3212  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   013D =    317. bytes (rel,con,ram)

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
       021E  _dashboard_enabled
       021F  _parameter_change
       0220  _parameter_refresh
       0221  _parameter_tx_complete
       0222  _smpte_alarm_enabled
       0223  _ParamSoftwareRev_Message
       022C  _signal_status_change
       022D  _save_settings
       022E  _reference
       022F  _preference
       0230  _sample_rate
       0231  _psample_rate
       0232  _send_parameter_change
       0233  product.c:supplierName
       0235  product.c:productType
       0237  product.c:cardDescriptor
       0239  product.c:mibBaseOid
       023B  product.c:upgradesAllowed
       023C  product.c:ptabOk
       023D  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   023D   03C5 =    965. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       023D  __bss_start
       023D  _Astatus_temp
       023E  _no_lock_counter
       0240  _chirp_on
       0241  _dip_switches
       0242  _Adata
       0243  _Astatus
       0244  _Aformat
       0245  _ALTERA18
       0246  _ALTERA17
       0247  _ALTERA16
       0248  _ALTERA15
       0249  _ALTERA14
       024A  _ALTERA13
       024B  _ALTERA12
       024C  _ALTERA11
       024D  _ALTERA10
       024E  _ALTERA9
       024F  _ALTERA8
       0250  _ALTERA7
       0251  _ALTERA6
       0252  _ALTERA5
       0253  _ALTERA4
       0254  _ALTERA3
       0255  _ALTERA2
       0256  _ALTERA1
       0257  _ALTERA_BUFFER_in
       0259  _ALTERA_BUFFER_out
       025B  _MOb_buffer
       033C  _CANPAGE_temp
       033D  _dashboard_counter_buffer
       0405  _canbus_status_buffer
       0414  _message_test_buffer
       0478  _ad_result_lower
       0479  _ad_result_upper
       047A  _ParameterName
       047E  _ParamName
       0482  _ParameterWebsite
       0486  _ParamWebsite
       048A  _ParamManuName
       048E  _ParamSoftwareRev
       0492  _ParamBoardRev
       0496  _ParamProductName
       049A  _ParameterManu
       049E  _ParameterSoftware
       04A2  _ParameterBoard
       04A6  _ParameterProduct
       04AA  _MenuName1
       04AE  _MenuName0
       04B2  _MenuName
       04B6  _MenuSet1
       04BA  _MenuSet
       04BE  _Menu3OID
       04C2  _Menu2OID
       04C6  _Menu1OID
       04CA  _Menu0OID
       04CE  _ParamOIDS
       04D2  _Parameter33
       04D6  _Parameter36
       04DA  _Parameter32
       04DE  _Parameter31
       04E2  _Parameter22
       04E6  _Parameter21
       04EA  _Current_Message_Parameter
       04EE  _Current_Message
       05F2  product.c:ptabHeader
       0602  __bss_end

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

