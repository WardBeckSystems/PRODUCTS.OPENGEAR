NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             lit   0094   08FF =   2303. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0094  _crcTable
       0094  __lit_start
       0294  _MenuName_Message
       02A2  _MenuName1_Message
       02B4  _MenuName0_Message
       02C4  _Menu2OID_Message
       02CA  _Menu1OID_Message
       02D4  _Menu0OID_Message
       02E4  _MenuName2_Message
       02F9  _MenuName3_Message
       0310  _Menu3OID_Message
       0318  _Menu4OID_Message
       0322  _MenuSet_Message
       032D  _MenuSet1_Message
       0339  _ParamOIDS_Message
       0351  _ParamProductName_Message
       035C  _ParamName_Message
       038A  _ParamManuName_Message
       03A0  _ParamWebsite_Message
       03B6  _ParameterWebsite_Message
       03CB  _ParameterProduct_Message
       03E0  _ParameterName_Message
       03F2  _ParameterManu_Message
       040C  _Parameter24_Message
       043C  _Parameter22_Message
       0486  _Parameter21_Message
       04B6  _Parameter23_Message
       0518  _Parameter25_Message
       057A  _Parameter26_Message
       05AD  _Parameter2A_Message
       05E7  _Parameter27_Message
       0628  _Parameter28_Message
       0656  _Parameter29_Message
       0681  _Parameter31_Message
       06A9  _Parameter32_Message
       06DE  _Parcameter33_Message
       0718  _Parameter34_Message
       073F  _Parameter35_Message
       075E  _Parameter36_Message
       07AA  _Parameter37_Message
       07E4  _Parameter38_Message
       0812  _Parameter39_Message
       0892  __ctype
       0993  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   0993   0197 =    407. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0993  __idata_start
       0B2A  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0B2A   55A4 =  21924. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0595  __start
       0595  __text_start
       05B7  _exit
       05B8  _wait
       05C0  _port_init
       05DC  _watchdog_init
       05E1  _initialization
       05FA  _DATA_INITIALIZATION
       0606  _INVERT_DATA
       0612  _MIRROR
       063E  _NO_LOCK_CHIRP
       0668  _main
       06EA  _READ_GS2975_STATUS
       06F8  _PROCESS_SDI_LOCK_STATUS_UPDATE
       0798  _PROCESS_SDI_LOCK_STATUS
       07E5  _adc_init
       07F0  _AD_CONVERTER_RESULT
       0823  _AD_CONVERTER_SETUP
       0850  _ADDRESS_TABLE
       0934  _timer0_init
       0942  _timer0_ovf_isr
       09AE  _timer1_init
       09D1  _timer1_ovf_isr
       0ACA  _can_rx_isr
       0D68  _CANRX
       0E61  _getMessageCrc
       0E8E  _getMessageCrc1
       0EBB  _CANreset
       1103  _CANinit
       1123  _MultiFrameMessageTransmission
       1372  _MultiFrameMessageTransmission1
       155D  _CANTX
       1663  _CANTX_BUFFER_CHECK
       16BD  _MOB_ERROR_CHECKER
       16E4  _STANDBY_MODE
       16EA  _ENABLE_MODE
       1709  _CAN_FUNCTIONS
       172E  _PARAMETER_UPDATE
       177A  _DATA_SETUP
       1B2F  _CAN_TX_TIMER
       1D72  _DASHBOARD_RESPONSE_SETUP
       2A3D  _MESSAGE_CREATOR_PARAMETER_40
       2B8B  _MESSAGE_CREATOR_PARAMETER_24
       2CFA  _readFlashBytes
       2D20  _readFlashString
       2D55  _copyConstString
       2D7A  _readSupplierName
       2DA1  _getSupplierName
       2DBA  _readHardwareType
       2DCF  _getHardwareType
       2DE0  _readProductType
       2E05  _getProductType
       2E1E  _readSerialNumber
       2E33  _getSerialNumber
       2E4A  _readMibBaseOid
       2E5F  _getMibBaseOid
       2E7F  _readProductName
       2E9B  _getProductName
       2EB4  _getCardDescriptor
       2EC4  _isSupportedUpgrade
       2ED7  _setBaseProductInfo
       2F1A  _eepromReadByte
       2F21  __eepromWriteByte
       2F29  _eepromWriteByte
       2F37  push_arg4
       2F39  push_arg2
       2F3C  div32u
       2F3E  mod32u
       2F42  div32s
       2F44  mod32s
       2F70  long_div_prolog
       2F83  long_div_epilog
       2F93  tst_R16_R19
       2F98  tst_R24_R27
       2F9D  neg_R24_R27
       2FA6  empy16s
       2FB6  pop_xgset003C
       2FBB  pop_xgsetF0FC
       2FC6  push_xgsetF0FC
       2FC8  push_xgset30FC
       2FCA  push_xgset00FC
       2FCC  push_xgset003C
       2FD1  push_xgset300C
       2FD6  pop_xgset300C
       2FDB  push_xgsetF00C
       2FE2  pop_xgsetF00C
       2FE9  push_xgset303C
       2FF0  pop_xgset303C
       2FF7  push_xgsetF03C
       3000  pop_xgsetF03C
       3009  neg32
       3012  lsl8
       3018  asgnblk
       3030  _cmemcpyx
       303C  _cstrlen
       3049  _cstrncpy
       305D  _isprint
       3067  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0197 =    407. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  __data_start
       0100  _no_lock_counter
       0102  _audio_leds_on
       0103  _metadata_counter
       0105  _mod_address
       0106  _slot_address
       0107  _pslot_address
       0108  _output1
       0109  _output2
       010A  _rc_byp
       010B  _smpte
       010C  _sd_hd
       010D  _lock60
       010E  _lock60_dynamic
       010F  _uart0_pntr
       0111  _DIP_SWITCH
       0112  _AUDIO_INFORMATION
       0113  _ERROR_CHECK3
       0114  _ERROR_CHECK4
       0115  _ERROR_CHECK5
       0116  _ERROR_CHECK6
       0117  _ERROR1
       0118  _ERROR2
       0119  _ERROR3
       011A  _ERROR4
       011B  _ERROR5
       011C  _ERROR6
       011D  _ERROR_CHECK2_3
       011E  _ERROR_CHECK2_4
       011F  _ERROR_CHECK2_5
       0120  _ERROR_CHECK2_6
       0121  _ERROR2_1
       0122  _ERROR2_2
       0123  _ERROR2_3
       0124  _ERROR2_4
       0125  _ERROR2_5
       0126  _ERROR2_6
       0127  _RESET1
       0128  _RESET2
       0129  _RESET3
       012A  _RESET4
       012B  _RESET2_1
       012C  _RESET2_2
       012D  _RESET2_3
       012E  _RESET2_4
       012F  _CD
       0130  _AUDIO1
       0131  _AUDIO2
       0132  _AUDIO3
       0133  _AUDIO4
       0134  _previous_group_sel1
       0135  _reset_enable
       0136  _previous_group_sel2
       0137  _reset_enable1
       0138  _dolby_upper
       0139  _dolby_lower
       013A  _DD_located
       013B  _E_located
       013C  _pod31_mode
       013D  _auto_swap
       013E  _dolby_off_110
       013F  _compressed_set2
       0140  _Dolby_card_installed
       0141  _psdi_format
       0142  _paes1_lock
       0143  _paes2_lock
       0144  _paes3_lock
       0145  _paes4_lock
       0146  _poutput1
       0147  _poutput2
       0148  _board_revision
       0149  _ad_result
       014B  _ad_flag
       014C  _ad_counter
       014E  _counter
       014F  _destination_address
       0150  _message_type
       0151  _message_type_response
       0152  _length
       0153  _flags
       0154  _frame_count
       0155  _mob_temp
       0156  _allow_tx
       0157  _completed_CAN_tx
       0158  _command_response
       0159  _start_parameter_dump
       015A  _time_elasped
       015E  _timer_constant
       0162  _message_index
       0163  _MOB_test_buffer
       01C7  _MOB_test_index
       01C8  _MOB_read_buffer
       022C  _source_test_index
       022D  _canbus_status
       022E  _canbus_status_page_hold
       022F  _reboot_device
       0230  _upgrade_device
       0231  _pointer_index
       0232  _interrupt_counter
       0234  _dashboard_initializing
       0235  _tx_interrupt_counter
       0237  _can_data_rx
       0239  _dashboard_index
       023A  _MOB_error_counter
       023C  _dashboard_count
       023D  _MOB_buffer_free
       023E  _MOB_error
       023F  _create_message
       0240  _restore_start
       0241  _restart_sent
       0242  _ParamBoardRev_Message
       024C  _ParamSoftwareRev_Message
       0255  _ParameterBoard_Message
       026C  _ParameterSoftware_Message
       0286  _ss
       0287  _los
       0288  _signal_status_change
       0289  _smpte_alarm_enabled
       028A  _parameter_change
       028B  _parameter_refresh
       028C  _parameter_tx_complete
       028D  product.c:supplierName
       028F  product.c:productType
       0291  product.c:cardDescriptor
       0293  product.c:mibBaseOid
       0295  product.c:upgradesAllowed
       0296  product.c:ptabOk
       0297  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0297   0444 =   1092. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0297  _sdi_format
       0297  __bss_start
       0298  _aes4_lock
       0299  _aes3_lock
       029A  _aes2_lock
       029B  _aes1_lock
       029C  _pauto_swap
       029D  _ppod31_mode
       029E  _pgroup_sel2
       029F  _pgroup_sel1
       02A0  _pDolby_card_installed
       02A1  _aes4_led
       02A2  _aes3_led
       02A3  _aes2_led
       02A4  _aes1_led
       02A5  _cat_input2
       02A6  _cat_input1
       02A7  _os
       02A8  _audio2
       02A9  _audio1
       02AA  _reset_counter1
       02AB  _reset_counter
       02AC  _previous_sd_hd
       02AD  _error2_4_counter
       02AF  _error2_3_counter
       02B1  _error2_2_counter
       02B3  _error4_counter
       02B5  _error3_counter
       02B7  _error2_counter
       02B9  _switch2_4_counter
       02BB  _switch2_3_counter
       02BD  _switch2_2_counter
       02BF  _switch2_1_counter
       02C1  _switch4_counter
       02C3  _switch3_counter
       02C5  _switch2_counter
       02C7  _switch1_counter
       02C9  _switch2_4
       02CA  _switch2_3
       02CB  _switch2_2
       02CC  _switch2_1
       02CD  _release2_4
       02CE  _release2_3
       02CF  _release2_2
       02D0  _release2_1
       02D1  _switch4
       02D2  _switch3
       02D3  _switch2
       02D4  _switch1
       02D5  _release4
       02D6  _release3
       02D7  _release2
       02D8  _release1
       02D9  _RESET_VECTOR1
       02DA  _RESET_VECTOR
       02DB  _uart0_rx
       02E5  _lock60_lock_limit
       02E7  _lock60_nolock_limit
       02E9  _lock60_loop
       02EB  _lock60_counter
       02ED  _i
       02EF  _ad_result_lower
       02F0  _ad_result_upper
       02F1  _CANPAGE_temp
       02F2  _dashboard_counter_buffer
       03BA  _canbus_status_buffer
       03C9  _message_test_buffer
       042D  _MOb_buffer
       050E  _ParameterWebsite
       0512  _ParamWebsite
       0516  _ParameterName
       051A  _ParamName
       051E  _ParamManuName
       0522  _ParamSoftwareRev
       0526  _ParamBoardRev
       052A  _ParamProductName
       052E  _ParameterManu
       0532  _ParameterSoftware
       0536  _ParameterBoard
       053A  _ParameterProduct
       053E  _MenuName3
       0542  _MenuName2
       0546  _MenuName1
       054A  _MenuName0
       054E  _MenuName
       0552  _MenuSet2
       0556  _MenuSet1
       055A  _MenuSet
       055E  _Menu4OID
       0562  _Menu3OID
       0566  _Menu2OID
       056A  _Menu1OID
       056E  _Menu0OID
       0572  _ParamOIDS
       0576  _Parameter38
       057A  _Parameter39
       057E  _Parameter37
       0582  _Parameter36
       0586  _Parameter35
       058A  _Parameter34
       058E  _Parameter33
       0592  _Parameter32
       0596  _Parameter31
       059A  _Parameter2A
       059E  _Parameter29
       05A2  _Parameter28
       05A6  _Parameter27
       05AA  _Parameter26
       05AE  _Parameter25
       05B2  _Parameter24
       05B6  _Parameter23
       05BA  _Parameter22
       05BE  _Parameter21
       05C2  _Current_Message_Parameter
       05C6  _Current_Message
       06CA  _pss
       06CB  product.c:ptabHeader
       06DB  __bss_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   004C =     76. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\iccv7avr\lib\crtatmega.o	[ crtatmega.s ]
v100w.o	[ v100w.c ]
M6203A.o	[ M6203A.c ]
ADC.o	[ ADC.c ]
CAN.o	[ CAN.c ]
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

