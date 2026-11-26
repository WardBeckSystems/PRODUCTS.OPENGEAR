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
                             lit   00C6   04E9 =   1257. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       00C6  _Menu0OID_Message
       00C6  __lit_start
       00D8  _Menu1OID_Message
       00DE  _Menu2OID_Message
       0124  _Menu4OID_Message
       012C  _ParamOIDS_Message
       013A  _Response51_Message
       0147  _Response52_Message
       0156  _Response53_Message
       0162  _Response54_Message
       016C  _Response55_Message
       0176  _Response56_Message
       0182  _Response57_Message
       02A9  _crcTable
       04AE  __ctype
       05AF  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   05AF   0126 =    294. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       05AF  __idata_start
       06D5  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   06D6   52B6 =  21174. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       036B  __text_start
       036B  __start
       038D  _exit
       038E  _port_init
       03A7  _watchdog_init
       03AC  _initialization
       03C5  _wait
       03CD  _DATA_INITIALIZATION
       03D0  _READ_DIP_SWITCHES
       03D5  _REFRESH_LEDS
       03DF  _INVERT_DATA
       03EB  _MIRROR
       0417  _main
       049B  _adc_init
       04A6  _AD_CONVERTER_RESULT
       04D9  _AD_CONVERTER_SETUP
       0506  _ADDRESS_TABLE
       05EA  _PARAMETER_UPDATE
       0614  _DATA_SETUP
       068D  _CAN_TX_TIMER
       07A3  _DASHBOARD_RESPONSE_SETUP
       11B8  _MESSAGE_CREATOR_WEBSITE_RESPONSE
       11FF  _MESSAGE_CREATOR_WEBSITE
       1265  _MESSAGE_CREATOR_SUPPLIER_RESPONSE
       12AC  _MESSAGE_CREATOR_SUPPLIER
       1312  _MESSAGE_CREATOR_PRODUCT_RESPONSE
       1359  _MESSAGE_CREATOR_PRODUCT
       13BE  _MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE
       1411  _MESSAGE_CREATOR_SOFTWARE_REVISION
       1476  _MESSAGE_CREATOR_NAME_RESPONSE
       14BD  _MESSAGE_CREATOR_NAME
       1522  _MESSAGE_CREATOR_PARAMETER_24
       171C  _MESSAGE_CREATOR_PARAMETER_2E
       17D7  _MESSAGE_CREATOR_PARAMETER_2F
       183C  _MESSAGE_CREATOR_MENU_NAME1
       1881  _MESSAGE_CREATOR_MENU_NAME2
       18C7  _MESSAGE_CREATOR_MENU_NAME3
       190D  _MESSAGE_CREATOR_MENU_NAME4
       1954  _MESSAGE_CREATOR_MENU_SET1
       1999  _MESSAGE_CREATOR_MENU_SET2
       19DF  _timer0_init
       19ED  _timer0_ovf_isr
       1A59  _timer1_init
       1A7C  _timer1_ovf_isr
       1B75  _can_rx_isr
       1E13  _CANRX
       1F0C  _getMessageCrc
       1F39  _getMessageCrc1
       1F66  _CANreset
       21AE  _CAN_setup
       21B2  _CANinit
       21D2  _MultiFrameMessageTransmission
       241F  _MultiFrameMessageTransmission1
       2608  _CANTX
       270E  _CANTX_BUFFER_CHECK
       2768  _MOB_ERROR_CHECKER
       278F  _STANDBY_MODE
       2795  _ENABLE_MODE
       27B4  _CAN_FUNCTIONS
       27D9  _LMH1981_VIDEO_DETECT
       2904  _LMH1981_SYNCH_DETECT
       295D  _PROCESS_MODES
       295E  _eepromReadByte
       2965  __eepromWriteByte
       296D  _eepromWriteByte
       297B  _readFlashBytes
       29A1  _readFlashString
       29D6  _copyConstString
       29FB  _readSupplierName
       2A22  _getSupplierName
       2A3B  _readHardwareType
       2A50  _getHardwareType
       2A61  _readProductType
       2A86  _getProductType
       2A9F  _readSerialNumber
       2AB4  _getSerialNumber
       2ACB  _readMibBaseOid
       2AE0  _getMibBaseOid
       2B00  _readProductName
       2B1C  _getProductName
       2B35  _getCardDescriptor
       2B45  _isSupportedUpgrade
       2B58  _setBaseProductInfo
       2B9B  div32u
       2B9D  mod32u
       2BA1  div32s
       2BA3  mod32s
       2BCF  long_div_prolog
       2BE2  long_div_epilog
       2BF2  tst_R16_R19
       2BF7  tst_R24_R27
       2BFC  neg_R24_R27
       2C05  empy16s
       2C15  pop_xgset003C
       2C1A  pop_xgsetF0FC
       2C25  push_xgsetF0FC
       2C27  push_xgset30FC
       2C29  push_xgset00FC
       2C2B  push_xgset003C
       2C30  push_xgset300C
       2C35  pop_xgset300C
       2C3A  push_xgsetF00C
       2C41  pop_xgsetF00C
       2C48  push_xgset303C
       2C4F  pop_xgset303C
       2C56  push_xgsetF03C
       2C5F  pop_xgsetF03C
       2C68  neg32
       2C71  lsl8
       2C77  asgnblk
       2C8F  _cmemcpyx
       2C9B  _cstrlen
       2CA8  _cstrncpy
       2CBC  _isprint
       2CC6  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0126 =    294. bytes (rel,con,ram)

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
       0119  _parameter_change
       011A  _parameter_tx_complete
       011B  _parameter_refresh
       011C  _frame_tx
       011D  _destination_address
       011E  _message_type
       011F  _message_type_response
       0120  _length
       0121  _flags
       0122  _frame_count
       0123  _mob_temp
       0124  _allow_tx
       0125  _completed_CAN_tx
       0126  _command_response
       0127  _start_parameter_dump
       0128  _time_elasped
       012C  _timer_constant
       0130  _message_index
       0131  _MOB_test_buffer
       0195  _MOB_test_index
       0196  _MOB_read_buffer
       01FA  _source_test_index
       01FB  _canbus_status
       01FC  _canbus_status_page_hold
       01FD  _reboot_device
       01FE  _upgrade_device
       01FF  _pointer_index
       0200  _interrupt_counter
       0202  _dashboard_initializing
       0203  _tx_interrupt_counter
       0205  _can_data_rx
       0207  _dashboard_index
       0208  _MOB_error_counter
       020A  _dashboard_count
       020B  _MOB_buffer_free
       020C  _MOB_error
       020D  _hsynch_detect_counter
       0211  _video_detect_counter
       0213  _video_format
       0215  _detected_vsynch
       0216  _format
       0217  _hsynch_video_detect_counter
       0219  _input1
       021A  _input2
       021B  _dip_switch_enabled
       021C  product.c:supplierName
       021E  product.c:productType
       0220  product.c:cardDescriptor
       0222  product.c:mibBaseOid
       0224  product.c:upgradesAllowed
       0225  product.c:ptabOk
       0226  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0226   0393 =    915. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0226  __bss_start
       0226  _pushbuttons
       0227  _pb_counter
       0228  _pb_release
       0229  _dip_switches
       022A  _ad_result_lower
       022B  _ad_result_upper
       022C  _Message_counter
       022E  _p21_entries
       023E  _p21_value
       024E  _p21_string_length_entries
       025E  _Current_Message_Parameter
       0262  _MenuSet2
       0266  _MenuSet1
       026A  _MenuSet
       026E  _Menu4OID
       0272  _Menu3OID
       0276  _Menu2OID
       027A  _Menu1OID
       027E  _Menu0OID
       0282  _ParamOIDS
       0286  _Current_Message
       038A  _phsynch_detected
       038B  _hsynch_detected
       038C  _CANPAGE_temp
       038D  _dashboard_counter_buffer
       0455  _canbus_status_buffer
       0464  _message_test_buffer
       04C8  _MOb_buffer
       05A9  product.c:ptabHeader
       05B9  __bss_end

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

