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
                             lit   00C6   0535 =   1333. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       00C6  _Menu0OID_Message
       00C6  __lit_start
       00D8  _Menu1OID_Message
       00DE  _Menu2OID_Message
       0124  _Menu4OID_Message
       012C  _ParamOIDS_Message
       013C  _Response51_Message
       0149  _Response52_Message
       0158  _Response53_Message
       0164  _Response54_Message
       016E  _Response55_Message
       0178  _Response56_Message
       0184  _Response57_Message
       02F5  _crcTable
       04FA  __ctype
       05FB  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   05FB   0129 =    297. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       05FB  __idata_start
       0724  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0724   5D1E =  23838. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0392  __text_start
       0392  __start
       03B4  _exit
       03B5  _port_init
       03CE  _watchdog_init
       03D3  _initialization
       03EC  _wait
       03F4  _DATA_INITIALIZATION
       03F7  _READ_DIP_SWITCHES
       03FC  _REFRESH_LEDS
       0406  _INVERT_DATA
       0412  _MIRROR
       043E  _main
       04C2  _adc_init
       04CD  _AD_CONVERTER_RESULT
       0500  _AD_CONVERTER_SETUP
       052D  _ADDRESS_TABLE
       0611  _PARAMETER_UPDATE
       063B  _DATA_SETUP
       06B4  _CAN_TX_TIMER
       07E7  _DASHBOARD_RESPONSE_SETUP
       149A  _MESSAGE_CREATOR_WEBSITE_RESPONSE
       14E1  _MESSAGE_CREATOR_WEBSITE
       1547  _MESSAGE_CREATOR_SUPPLIER_RESPONSE
       158E  _MESSAGE_CREATOR_SUPPLIER
       15F4  _MESSAGE_CREATOR_PRODUCT_RESPONSE
       163B  _MESSAGE_CREATOR_PRODUCT
       16A0  _MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE
       16F3  _MESSAGE_CREATOR_SOFTWARE_REVISION
       1758  _MESSAGE_CREATOR_NAME_RESPONSE
       179F  _MESSAGE_CREATOR_NAME
       1804  _MESSAGE_CREATOR_PARAMETER_24
       19FE  _MESSAGE_CREATOR_PARAMETER_2E
       1AB9  _MESSAGE_CREATOR_PARAMETER_2F
       1B1E  _MESSAGE_CREATOR_MENU_NAME1
       1B63  _MESSAGE_CREATOR_MENU_NAME2
       1BA9  _MESSAGE_CREATOR_MENU_NAME3
       1BEF  _MESSAGE_CREATOR_MENU_NAME4
       1C36  _MESSAGE_CREATOR_MENU_SET1
       1C7B  _MESSAGE_CREATOR_MENU_SET2
       1CC1  _MESSAGE_CREATOR_GET_SNMP_BASE_RESPONSE
       1D02  _MESSAGE_CREATOR_GET_SNMP_OID_02_04_RESPONSE
       1D49  _MESSAGE_CREATOR_GET_SNMP_TRAP_02_04_RESPONSE
       1D90  _MESSAGE_CREATOR_GET_SNMP_OID_01_06_RESPONSE
       1DD7  _MESSAGE_CREATOR_GET_SNMP_OID_01_04_RESPONSE
       1E1E  _MESSAGE_CREATOR_GET_SNMP_OID_01_02_RESPONSE
       1E65  _MESSAGE_CREATOR_GET_SNMP_OID_01_05_RESPONSE
       1EAC  _MESSAGE_CREATOR_GET_SNMP_OID_01_0B_RESPONSE
       1EF3  _MESSAGE_CREATOR_GET_SNMP_TRAP_01_05_RESPONSE
       1F3A  _timer0_init
       1F48  _timer0_ovf_isr
       1FB4  _timer1_init
       1FD7  _timer1_ovf_isr
       20D0  _can_rx_isr
       236E  _CANRX
       2467  _getMessageCrc
       2494  _getMessageCrc1
       24C1  _CANreset
       2709  _CAN_setup
       270D  _CANinit
       272D  _MultiFrameMessageTransmission
       297A  _MultiFrameMessageTransmission1
       2B63  _CANTX
       2C69  _CANTX_BUFFER_CHECK
       2CC3  _MOB_ERROR_CHECKER
       2CEA  _STANDBY_MODE
       2CF0  _ENABLE_MODE
       2D0F  _CAN_FUNCTIONS
       2D34  _LMH1981_VIDEO_DETECT
       2E5F  _LMH1981_SYNCH_DETECT
       2EB8  _PROCESS_MODES
       2EB9  _eepromReadByte
       2EC0  __eepromWriteByte
       2EC8  _eepromWriteByte
       2ED6  _readFlashBytes
       2EFC  _readFlashString
       2F31  _copyConstString
       2F56  _readSupplierName
       2F7D  _getSupplierName
       2F96  _readHardwareType
       2FAB  _getHardwareType
       2FBC  _readProductType
       2FE1  _getProductType
       2FFA  _readSerialNumber
       300F  _getSerialNumber
       3026  _readMibBaseOid
       303B  _getMibBaseOid
       305B  _readProductName
       3077  _getProductName
       3090  _getCardDescriptor
       30A0  _isSupportedUpgrade
       30B3  _setBaseProductInfo
       30F6  div32u
       30F8  mod32u
       30FC  div32s
       30FE  mod32s
       312A  long_div_prolog
       313D  long_div_epilog
       314D  tst_R16_R19
       3152  tst_R24_R27
       3157  neg_R24_R27
       3160  empy16s
       3170  pop_xgset003C
       3175  pop_xgsetF0FC
       3180  push_xgsetF0FC
       3182  push_xgset30FC
       3184  push_xgset00FC
       3186  push_xgset003C
       318B  push_xgset300C
       3190  pop_xgset300C
       3195  push_xgsetF00C
       319C  pop_xgsetF00C
       31A3  push_xgset303C
       31AA  pop_xgset303C
       31B1  push_xgsetF03C
       31BA  pop_xgsetF03C
       31C3  neg32
       31CC  lsl8
       31D2  asgnblk
       31EA  _cmemcpyx
       31F6  _cstrlen
       3203  _cstrncpy
       3217  _isprint
       3221  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0129 =    297. bytes (rel,con,ram)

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
       0117  _restore_start
       0118  _restart_sent
       0119  _pformat
       011A  _parameter_change
       011B  _parameter_tx_complete
       011C  _parameter_refresh
       011D  _frame_tx
       011E  _destination_address
       011F  _message_type
       0120  _message_type_response
       0121  _length
       0122  _flags
       0123  _frame_count
       0124  _mob_temp
       0125  _allow_tx
       0126  _completed_CAN_tx
       0127  _command_response
       0128  _start_parameter_dump
       0129  _time_elasped
       012D  _timer_constant
       0131  _message_index
       0132  _MOB_test_buffer
       0196  _MOB_test_index
       0197  _MOB_read_buffer
       01FB  _source_test_index
       01FC  _canbus_status
       01FD  _canbus_status_page_hold
       01FE  _reboot_device
       01FF  _upgrade_device
       0200  _pointer_index
       0201  _interrupt_counter
       0203  _dashboard_initializing
       0204  _tx_interrupt_counter
       0206  _can_data_rx
       0208  _dashboard_index
       0209  _MOB_error_counter
       020B  _dashboard_count
       020C  _MOB_buffer_free
       020D  _MOB_error
       020E  _hsynch_detect_counter
       0212  _video_detect_counter
       0214  _video_format
       0216  _pvideo_format
       0218  _detected_vsynch
       0219  _format
       021A  _hsynch_video_detect_counter
       021C  _input1
       021D  _input2
       021E  _dip_switch_enabled
       021F  product.c:supplierName
       0221  product.c:productType
       0223  product.c:cardDescriptor
       0225  product.c:mibBaseOid
       0227  product.c:upgradesAllowed
       0228  product.c:ptabOk
       0229  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0229   0393 =    915. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0229  __bss_start
       0229  _pushbuttons
       022A  _pb_counter
       022B  _pb_release
       022C  _dip_switches
       022D  _ad_result_lower
       022E  _ad_result_upper
       022F  _Message_counter
       0231  _p21_entries
       0241  _p21_value
       0251  _p21_string_length_entries
       0261  _Current_Message_Parameter
       0265  _MenuSet2
       0269  _MenuSet1
       026D  _MenuSet
       0271  _Menu4OID
       0275  _Menu3OID
       0279  _Menu2OID
       027D  _Menu1OID
       0281  _Menu0OID
       0285  _ParamOIDS
       0289  _Current_Message
       038D  _phsynch_detected
       038E  _hsynch_detected
       038F  _CANPAGE_temp
       0390  _dashboard_counter_buffer
       0458  _canbus_status_buffer
       0467  _message_test_buffer
       04CB  _MOb_buffer
       05AC  product.c:ptabHeader
       05BC  __bss_end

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
AV6202A.o	[ AV6202A.c ]
eeprom.o	[ eeprom.c ]
product.o	[ product.c ]
<library>	[ div32.s, emul16s.s, gpop2.s, gpop5.s, gpush.s, gpushx.s, gpushz.s, gpusha.s, gpushb.s, lneg.s, lsl8.s ]
[ struct.s, cmemcpyx.s, cstrlen.s, cstrncpy.s, isprint.s, ctype.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x30

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

