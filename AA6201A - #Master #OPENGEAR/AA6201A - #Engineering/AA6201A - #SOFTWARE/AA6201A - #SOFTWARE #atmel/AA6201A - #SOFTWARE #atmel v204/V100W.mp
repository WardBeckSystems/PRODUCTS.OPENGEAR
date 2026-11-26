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
                             lit   00C6   083E =   2110. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       00C6  _crcTable
       00C6  __lit_start
       02C6  _MenuName_Message
       02D4  _MenuName1_Message
       02E6  _MenuName0_Message
       02F6  _Menu2OID_Message
       0300  _Menu1OID_Message
       0312  _Menu3OID_Message
       0322  _MenuSet_Message
       032D  _MenuSet1_Message
       0339  _ParamOIDS_Message
       0359  _ParamManuName_Message
       036C  _Menu0OID_Message
       0378  _ParamProductName_Message
       0381  _ParamWebsite_Message
       0397  _ParameterWebsite_Message
       03AC  _ParameterProduct_Message
       03C1  _ParameterName_Message
       03D3  _ParameterManu_Message
       03E9  _ParameterSoftware_Message
       0403  _ParamName_Message
       042B  _Parameter21_Message
       049B  _Parameter22_Message
       04E5  _Parameter23_Message
       052F  _Parameter31_Message
       054E  _Parameter32_Message
       05C0  _Parameter33_Message
       0657  _Parameter34_Message
       06A3  _Parameter35_Message
       06D7  _Parameter36_Message
       0803  __ctype
       0904  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   0904   0129 =    297. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0904  __idata_start
       0A2D  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0A2E   710E =  28942. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0517  __start
       0517  __text_start
       0539  _exit
       053A  _port_init
       0552  _watchdog_init
       0557  _initialization
       0570  _DATA_INITIALIZATION
       0574  _READ_DIP_SWITCHES
       057A  _REFRESH_LEDS
       0589  _main
       06FE  _PROCESS_MODES
       07A7  _AD_CONVERTER_AA6201A_SETUP
       08ED  _CALIBRATION_TABLE
       090D  _adc_init
       0919  _AD_CONVERTER_RESULT
       094C  _AD_CONVERTER_SETUP
       0979  _ADDRESS_TABLE
       0A5D  _timer0_init
       0A6B  _timer0_ovf_isr
       0AE6  _timer1_init
       0B09  _timer1_ovf_isr
       0C02  _can_rx_isr
       0EA0  _CANRX
       0F99  _getMessageCrc
       0FC6  _getMessageCrc1
       0FF3  _CANreset
       123B  _CAN_setup
       123F  _CANinit
       125D  _MultiFrameMessageTransmission
       14AA  _MultiFrameMessageTransmission1
       1693  _CANTX
       1799  _CANTX_BUFFER_CHECK
       17F3  _MOB_ERROR_CHECKER
       181A  _STANDBY_MODE
       1820  _ENABLE_MODE
       183F  _CAN_FUNCTIONS
       1864  _wait
       186C  _INVERT_DATA
       1878  _MIRROR
       18A4  _DATA_SETUP
       1B2D  _PARAMETER_UPDATE
       1B89  _CAN_TX_TIMER
       1E5C  _DASHBOARD_RESPONSE_SETUP
       3307  _SAVE_INFORMATION_EEPROM
       332A  _SAVE_CALIBRATION_EEPROM
       334D  _RESTORE_INFORMATION_EEPROM
       33A3  _RESTORE_CALIBRATION_EEPROM
       33D7  _MESSAGE_CREATOR_PARAMETER_40
       3525  _MESSAGE_CREATOR_PARAMETER_34
       3673  _MESSAGE_CREATOR_PARAMETER_21
       37F1  _MESSAGE_CREATOR_PARAMETER_22
       3967  _MESSAGE_CREATOR_PARAMETER_50
       3A31  _readFlashBytes
       3A57  _readFlashString
       3A8C  _copyConstString
       3AB1  _readSupplierName
       3AD8  _getSupplierName
       3AF1  _readHardwareType
       3B06  _getHardwareType
       3B17  _readProductType
       3B3C  _getProductType
       3B55  _readSerialNumber
       3B6A  _getSerialNumber
       3B81  _readMibBaseOid
       3B96  _getMibBaseOid
       3BB6  _readProductName
       3BD2  _getProductName
       3BEB  _getCardDescriptor
       3BFB  _isSupportedUpgrade
       3C0E  _setBaseProductInfo
       3C51  _eepromReadByte
       3C58  __eepromWriteByte
       3C60  _eepromWriteByte
       3C6E  push_arg4
       3C70  push_arg2
       3C73  div32u
       3C75  mod32u
       3C79  div32s
       3C7B  mod32s
       3CA7  long_div_prolog
       3CBA  long_div_epilog
       3CCA  tst_R16_R19
       3CCF  tst_R24_R27
       3CD4  neg_R24_R27
       3CDD  empy16s
       3CED  pop_xgset003C
       3CF2  pop_xgsetF0FC
       3CFD  push_xgsetF0FC
       3CFF  push_xgset30FC
       3D01  push_xgset00FC
       3D03  push_xgset003C
       3D08  push_xgset300C
       3D0D  pop_xgset300C
       3D12  push_xgsetF00C
       3D19  pop_xgsetF00C
       3D20  push_xgset303C
       3D27  pop_xgset303C
       3D2E  push_xgsetF03C
       3D37  pop_xgsetF03C
       3D40  neg32
       3D49  lsl8
       3D4F  asgnblk
       3D67  _cmemcpyx
       3D73  _cstrlen
       3D80  _cstrncpy
       3D94  _isprint
       3D9E  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0129 =    297. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  __data_start
       0100  _slot_address
       0101  _pslot_address
       0102  _mod_address
       0103  _boundary_error_counter
       0104  _input
       0105  _dip_switch_enabled
       0106  _parameter_change
       0107  _parameter_tx_complete
       0108  _parameter_refresh
       0109  _input2_count
       010B  _input1_count
       010D  _silence_threshold
       010F  _ad_result
       0111  _ad_flag
       0112  _ad_counter
       0114  _counter
       0115  _destination_address
       0116  _message_type
       0117  _message_type_response
       0118  _length
       0119  _flags
       011A  _frame_count
       011B  _mob_temp
       011C  _allow_tx
       011D  _completed_CAN_tx
       011E  _command_response
       011F  _start_parameter_dump
       0120  _time_elasped
       0124  _timer_constant
       0128  _message_index
       0129  _MOB_test_buffer
       018D  _MOB_test_index
       018E  _MOB_read_buffer
       01F2  _source_test_index
       01F3  _canbus_status
       01F4  _canbus_status_page_hold
       01F5  _reboot_device
       01F6  _upgrade_device
       01F7  _pointer_index
       01F8  _interrupt_counter
       01FA  _dashboard_initializing
       01FB  _tx_interrupt_counter
       01FD  _can_data_rx
       01FF  _dashboard_index
       0200  _MOB_error_counter
       0202  _dashboard_count
       0203  _MOB_buffer_free
       0204  _MOB_error
       0205  _dashboard_enabled
       0206  _smpte_alarm_enabled
       0207  _restore_start
       0208  _restart_sent
       0209  _create_message
       020A  _ParamSoftwareRev_Message
       0213  _signal_status_change
       0214  _audio1
       0215  _paudio1
       0216  _audio2
       0217  _paudio2
       0218  _save_settings
       0219  _mode
       021A  _pmode
       021B  _silence_detection_time_interval
       021C  _psilence_detection_time_interval
       021D  _silence_detection_threshold
       021E  _psilence_detection_threshold
       021F  product.c:supplierName
       0221  product.c:productType
       0223  product.c:cardDescriptor
       0225  product.c:mibBaseOid
       0227  product.c:upgradesAllowed
       0228  product.c:ptabOk
       0229  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0229   03BE =    958. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0229  _ad_input2
       0229  __bss_start
       022B  _ad_input1
       022D  _dip_switches
       022E  _ad_result_lower
       022F  _ad_result_upper
       0230  _CANPAGE_temp
       0231  _dashboard_counter_buffer
       02F9  _canbus_status_buffer
       0308  _message_test_buffer
       036C  _timer0_interrupt_occurred
       036E  _MOb_buffer
       044F  _ParameterWebsite
       0453  _ParamWebsite
       0457  _ParameterName
       045B  _ParamName
       045F  _ParamManuName
       0463  _ParamSoftwareRev
       0467  _ParamBoardRev
       046B  _ParamProductName
       046F  _ParameterManu
       0473  _ParameterSoftware
       0477  _ParameterBoard
       047B  _ParameterProduct
       047F  _MenuName1
       0483  _MenuName0
       0487  _MenuName
       048B  _MenuSet1
       048F  _MenuSet
       0493  _Menu3OID
       0497  _Menu2OID
       049B  _Menu1OID
       049F  _Menu0OID
       04A3  _ParamOIDS
       04A7  _Parameter34
       04AB  _Parameter33
       04AF  _Parameter36
       04B3  _Parameter31
       04B7  _Parameter23
       04BB  _Parameter32
       04BF  _Parameter22
       04C3  _Parameter21
       04C7  _ptone_generation
       04C8  _Current_Message_Parameter
       04CC  _Current_Message
       05D0  _ad_result_lower_dashboard
       05D1  _ad_result_upper_dashboard
       05D2  _tone_generation
       05D3  _calibration_right_lower
       05D4  _calibration_right_upper
       05D5  _calibration_left_lower
       05D6  _calibration_left_upper
       05D7  product.c:ptabHeader
       05E7  __bss_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   004C =     76. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\iccv7avr\lib\crtatmega.o	[ crtatmega.s ]
v100w.o	[ v100w.c ]
AA6201A.o	[ AA6201A.c ]
ADC.o	[ ADC.c ]
CAN.o	[ CAN.c ]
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

