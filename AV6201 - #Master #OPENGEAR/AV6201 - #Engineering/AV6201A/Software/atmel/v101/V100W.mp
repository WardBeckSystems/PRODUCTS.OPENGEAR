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
                             lit   00C6   04FB =   1275. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       00C6  _Menu0OID_Message
       00C6  __lit_start
       00D8  _Menu1OID_Message
       00E0  _Menu2OID_Message
       0126  _Menu4OID_Message
       012C  _ParamOIDS_Message
       013E  _Response51_Message
       014B  _Response52_Message
       015A  _Response53_Message
       0166  _Response54_Message
       0170  _Response55_Message
       017A  _Response56_Message
       0186  _Response57_Message
       02BB  _crcTable
       04C0  __ctype
       05C1  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   05C1   0128 =    296. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       05C1  __idata_start
       06E9  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   06EA   5A32 =  23090. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0375  __text_start
       0375  __start
       0397  _exit
       0398  _port_init
       03B1  _watchdog_init
       03B6  _initialization
       03CF  _wait
       03D7  _DATA_INITIALIZATION
       03DA  _READ_DIP_SWITCHES
       03DF  _REFRESH_LEDS
       03E9  _INVERT_DATA
       03F5  _MIRROR
       0421  _main
       04B4  _adc_init
       04BF  _AD_CONVERTER_RESULT
       04F2  _AD_CONVERTER_SETUP
       051F  _ADDRESS_TABLE
       0603  _PARAMETER_UPDATE
       063B  _DATA_SETUP
       06B4  _CAN_TX_TIMER
       083A  _DASHBOARD_RESPONSE_SETUP
       144C  _MESSAGE_CREATOR_WEBSITE_RESPONSE
       1493  _MESSAGE_CREATOR_WEBSITE
       14F9  _MESSAGE_CREATOR_SUPPLIER_RESPONSE
       1540  _MESSAGE_CREATOR_SUPPLIER
       15A6  _MESSAGE_CREATOR_PRODUCT_RESPONSE
       15ED  _MESSAGE_CREATOR_PRODUCT
       1652  _MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE
       16A5  _MESSAGE_CREATOR_SOFTWARE_REVISION
       170A  _MESSAGE_CREATOR_NAME_RESPONSE
       1751  _MESSAGE_CREATOR_NAME
       17B6  _MESSAGE_CREATOR_PARAMETER_21
       1912  _MESSAGE_CREATOR_PARAMETER_22
       1AB7  _MESSAGE_CREATOR_MENU_NAME1
       1AFC  _MESSAGE_CREATOR_MENU_NAME2
       1B42  _MESSAGE_CREATOR_MENU_NAME3
       1B88  _MESSAGE_CREATOR_MENU_NAME4
       1BCE  _MESSAGE_CREATOR_MENU_SET1
       1C13  _MESSAGE_CREATOR_MENU_SET2
       1C59  _MESSAGE_CREATOR_PARAMETER_40
       1DA7  _timer0_init
       1DB5  _timer0_ovf_isr
       1E21  _timer1_init
       1E44  _timer1_ovf_isr
       1F3D  _can_rx_isr
       21DB  _CANRX
       22D4  _getMessageCrc
       2301  _getMessageCrc1
       232E  _CANreset
       2576  _CAN_setup
       257A  _CANinit
       259A  _MultiFrameMessageTransmission
       27E7  _MultiFrameMessageTransmission1
       29D0  _CANTX
       2AD6  _CANTX_BUFFER_CHECK
       2B30  _MOB_ERROR_CHECKER
       2B57  _STANDBY_MODE
       2B5D  _ENABLE_MODE
       2B7C  _CAN_FUNCTIONS
       2BA1  _LMH1981_VIDEO_DETECT
       2CCC  _LMH1981_SYNCH_DETECT
       2D25  _PROCESS_MODES
       2D26  _readFlashBytes
       2D4C  _readFlashString
       2D81  _copyConstString
       2DA6  _readSupplierName
       2DCD  _getSupplierName
       2DE6  _readHardwareType
       2DFB  _getHardwareType
       2E0C  _readProductType
       2E31  _getProductType
       2E4A  _readSerialNumber
       2E5F  _getSerialNumber
       2E76  _readMibBaseOid
       2E8B  _getMibBaseOid
       2EAB  _readProductName
       2EC7  _getProductName
       2EE0  _getCardDescriptor
       2EF0  _isSupportedUpgrade
       2F03  _setBaseProductInfo
       2F46  _eepromReadByte
       2F4D  __eepromWriteByte
       2F55  _eepromWriteByte
       2F63  div32u
       2F65  mod32u
       2F69  div32s
       2F6B  mod32s
       2F97  long_div_prolog
       2FAA  long_div_epilog
       2FBA  tst_R16_R19
       2FBF  tst_R24_R27
       2FC4  neg_R24_R27
       2FCD  empy16s
       2FDD  pop_xgset003C
       2FE2  pop_xgsetF0FC
       2FED  push_xgsetF0FC
       2FEF  push_xgset30FC
       2FF1  push_xgset00FC
       2FF3  push_xgset003C
       2FF8  push_xgset300C
       2FFD  pop_xgset300C
       3002  push_xgsetF00C
       3009  pop_xgsetF00C
       3010  push_xgset303C
       3017  pop_xgset303C
       301E  push_xgsetF03C
       3027  pop_xgsetF03C
       3030  neg32
       3039  lsl8
       303F  asgnblk
       3057  _cmemcpyx
       3063  _cstrlen
       3070  _cstrncpy
       3084  _isprint
       308E  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0128 =    296. bytes (rel,con,ram)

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
       0112  _dashboard_enabled
       0113  _create_message
       0114  _no_more_programs
       0115  _datarate_count
       0116  _program_count
       0117  _smpte_alarm_enabled
       0118  _signal_status_change
       0119  _restore_start
       011A  _restart_sent
       011B  _parameter_change
       011C  _parameter_tx_complete
       011D  _parameter_refresh
       011E  _frame_tx
       011F  _destination_address
       0120  _message_type
       0121  _message_type_response
       0122  _length
       0123  _flags
       0124  _frame_count
       0125  _mob_temp
       0126  _allow_tx
       0127  _completed_CAN_tx
       0128  _command_response
       0129  _start_parameter_dump
       012A  _time_elasped
       012E  _timer_constant
       0132  _message_index
       0133  _MOB_test_buffer
       0197  _MOB_test_index
       0198  _MOB_read_buffer
       01FC  _source_test_index
       01FD  _canbus_status
       01FE  _canbus_status_page_hold
       01FF  _reboot_device
       0200  _upgrade_device
       0201  _pointer_index
       0202  _interrupt_counter
       0204  _dashboard_initializing
       0205  _tx_interrupt_counter
       0207  _can_data_rx
       0209  _dashboard_index
       020A  _MOB_error_counter
       020C  _dashboard_count
       020D  _MOB_buffer_free
       020E  _MOB_error
       020F  _hsynch_detect_counter
       0213  _video_detect_counter
       0215  _video_format
       0217  _detected_vsynch
       0218  _format
       0219  _hsynch_video_detect_counter
       021B  _input1
       021C  _input2
       021D  _dip_switch_enabled
       021E  product.c:supplierName
       0220  product.c:productType
       0222  product.c:cardDescriptor
       0224  product.c:mibBaseOid
       0226  product.c:upgradesAllowed
       0227  product.c:ptabOk
       0228  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0228   0361 =    865. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0228  _pushbuttons
       0228  __bss_start
       0229  _pb_counter
       022A  _pb_release
       022B  _dip_switches
       022C  _ad_result_lower
       022D  _ad_result_upper
       022E  _Current_Message_Parameter
       0232  _MenuSet2
       0236  _MenuSet1
       023A  _MenuSet
       023E  _Menu4OID
       0242  _Menu3OID
       0246  _Menu2OID
       024A  _Menu1OID
       024E  _Menu0OID
       0252  _ParamOIDS
       0256  _Current_Message
       035A  _phsynch_detected
       035B  _hsynch_detected
       035C  _CANPAGE_temp
       035D  _dashboard_counter_buffer
       0425  _canbus_status_buffer
       0434  _message_test_buffer
       0498  _MOb_buffer
       0579  product.c:ptabHeader
       0589  __bss_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   004C =     76. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\iccv7avr\lib\crtatmega.o	[ crtatmega.s ]
v100w.o	[ v100w.c ]
ADC.o	[ ADC.c ]
Dashboard.o	[ Dashboard.c ]
CAN.o	[ CAN.c ]
LMH1981.o	[ LMH1981.c ]
AV6201A.o	[ AV6201A.c ]
product.o	[ product.c ]
eeprom.o	[ eeprom.c ]
<library>	[ div32.s, emul16s.s, gpop2.s, gpop5.s, gpush.s, gpushx.s, gpushz.s, gpusha.s, gpushb.s, lneg.s, lsl8.s ]
[ struct.s, cmemcpyx.s, cstrlen.s, cstrncpy.s, isprint.s, ctype.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x30

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

