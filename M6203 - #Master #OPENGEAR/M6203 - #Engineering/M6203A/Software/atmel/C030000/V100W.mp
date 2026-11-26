NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             lit   0094   08DA =   2266. bytes (rel,con,rom)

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
       0357  _ParamName_Message
       0385  _ParamManuName_Message
       038B  _ParamWebsite_Message
       0391  _ParameterWebsite_Message
       03A6  _ParameterProduct_Message
       03BB  _ParameterName_Message
       03CD  _ParameterManu_Message
       03E7  _Parameter24_Message
       0417  _Parameter22_Message
       0461  _Parameter21_Message
       0491  _Parameter23_Message
       04F3  _Parameter25_Message
       0555  _Parameter26_Message
       0588  _Parameter2A_Message
       05C2  _Parameter27_Message
       0603  _Parameter28_Message
       0631  _Parameter29_Message
       065C  _Parameter31_Message
       0684  _Parameter32_Message
       06B9  _Parcameter33_Message
       06F3  _Parameter34_Message
       071A  _Parameter35_Message
       0739  _Parameter36_Message
       0785  _Parameter37_Message
       07BF  _Parameter38_Message
       07ED  _Parameter39_Message
       086D  __ctype
       096E  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   096E   0194 =    404. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       096E  __idata_start
       0B02  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0B02   55A0 =  21920. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0581  __start
       0581  __text_start
       05A3  _exit
       05A4  _wait
       05AC  _port_init
       05C8  _watchdog_init
       05CD  _initialization
       05E6  _DATA_INITIALIZATION
       05F2  _INVERT_DATA
       05FE  _MIRROR
       062A  _NO_LOCK_CHIRP
       0654  _main
       06D6  _READ_GS2975_STATUS
       06E4  _PROCESS_SDI_LOCK_STATUS_UPDATE
       0784  _PROCESS_SDI_LOCK_STATUS
       07D1  _adc_init
       07DC  _AD_CONVERTER_RESULT
       080F  _AD_CONVERTER_SETUP
       083C  _ADDRESS_TABLE
       0920  _timer0_init
       092E  _timer0_ovf_isr
       099A  _timer1_init
       09BD  _timer1_ovf_isr
       0AB6  _can_rx_isr
       0D54  _CANRX
       0E4D  _getMessageCrc
       0E7A  _getMessageCrc1
       0EA7  _CANreset
       10EF  _CANinit
       110F  _MultiFrameMessageTransmission
       135E  _MultiFrameMessageTransmission1
       1549  _CANTX
       164F  _CANTX_BUFFER_CHECK
       16A9  _MOB_ERROR_CHECKER
       16D0  _STANDBY_MODE
       16D6  _ENABLE_MODE
       16F5  _CAN_FUNCTIONS
       171A  _PARAMETER_UPDATE
       1766  _DATA_SETUP
       1B19  _CAN_TX_TIMER
       1D5C  _DASHBOARD_RESPONSE_SETUP
       2A27  _MESSAGE_CREATOR_PARAMETER_40
       2B75  _MESSAGE_CREATOR_PARAMETER_24
       2CE4  _readFlashBytes
       2D0A  _readFlashString
       2D3F  _copyConstString
       2D64  _readSupplierName
       2D8B  _getSupplierName
       2DA4  _readHardwareType
       2DB9  _getHardwareType
       2DCA  _readProductType
       2DEF  _getProductType
       2E08  _readSerialNumber
       2E1D  _getSerialNumber
       2E34  _readMibBaseOid
       2E49  _getMibBaseOid
       2E69  _readProductName
       2E85  _getProductName
       2E9E  _getCardDescriptor
       2EAE  _isSupportedUpgrade
       2EC1  _setBaseProductInfo
       2F04  _eepromReadByte
       2F0B  __eepromWriteByte
       2F13  _eepromWriteByte
       2F21  push_arg4
       2F23  push_arg2
       2F26  div32u
       2F28  mod32u
       2F2C  div32s
       2F2E  mod32s
       2F5A  long_div_prolog
       2F6D  long_div_epilog
       2F7D  tst_R16_R19
       2F82  tst_R24_R27
       2F87  neg_R24_R27
       2F90  empy16s
       2FA0  pop_xgset003C
       2FA5  pop_xgsetF0FC
       2FB0  push_xgsetF0FC
       2FB2  push_xgset30FC
       2FB4  push_xgset00FC
       2FB6  push_xgset003C
       2FBB  push_xgset300C
       2FC0  pop_xgset300C
       2FC5  push_xgsetF00C
       2FCC  pop_xgsetF00C
       2FD3  push_xgset303C
       2FDA  pop_xgset303C
       2FE1  push_xgsetF03C
       2FEA  pop_xgsetF03C
       2FF3  neg32
       2FFC  lsl8
       3002  asgnblk
       301A  _cmemcpyx
       3026  _cstrlen
       3033  _cstrncpy
       3047  _isprint
       3051  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0194 =    404. bytes (rel,con,ram)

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
       0252  _ParameterBoard_Message
       0269  _ParameterSoftware_Message
       0283  _ss
       0284  _los
       0285  _signal_status_change
       0286  _smpte_alarm_enabled
       0287  _parameter_change
       0288  _parameter_refresh
       0289  _parameter_tx_complete
       028A  product.c:supplierName
       028C  product.c:productType
       028E  product.c:cardDescriptor
       0290  product.c:mibBaseOid
       0292  product.c:upgradesAllowed
       0293  product.c:ptabOk
       0294  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0294   0444 =   1092. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0294  _sdi_format
       0294  __bss_start
       0295  _aes4_lock
       0296  _aes3_lock
       0297  _aes2_lock
       0298  _aes1_lock
       0299  _pauto_swap
       029A  _ppod31_mode
       029B  _pgroup_sel2
       029C  _pgroup_sel1
       029D  _pDolby_card_installed
       029E  _aes4_led
       029F  _aes3_led
       02A0  _aes2_led
       02A1  _aes1_led
       02A2  _cat_input2
       02A3  _cat_input1
       02A4  _os
       02A5  _audio2
       02A6  _audio1
       02A7  _reset_counter1
       02A8  _reset_counter
       02A9  _previous_sd_hd
       02AA  _error2_4_counter
       02AC  _error2_3_counter
       02AE  _error2_2_counter
       02B0  _error4_counter
       02B2  _error3_counter
       02B4  _error2_counter
       02B6  _switch2_4_counter
       02B8  _switch2_3_counter
       02BA  _switch2_2_counter
       02BC  _switch2_1_counter
       02BE  _switch4_counter
       02C0  _switch3_counter
       02C2  _switch2_counter
       02C4  _switch1_counter
       02C6  _switch2_4
       02C7  _switch2_3
       02C8  _switch2_2
       02C9  _switch2_1
       02CA  _release2_4
       02CB  _release2_3
       02CC  _release2_2
       02CD  _release2_1
       02CE  _switch4
       02CF  _switch3
       02D0  _switch2
       02D1  _switch1
       02D2  _release4
       02D3  _release3
       02D4  _release2
       02D5  _release1
       02D6  _RESET_VECTOR1
       02D7  _RESET_VECTOR
       02D8  _uart0_rx
       02E2  _lock60_lock_limit
       02E4  _lock60_nolock_limit
       02E6  _lock60_loop
       02E8  _lock60_counter
       02EA  _i
       02EC  _ad_result_lower
       02ED  _ad_result_upper
       02EE  _CANPAGE_temp
       02EF  _dashboard_counter_buffer
       03B7  _canbus_status_buffer
       03C6  _message_test_buffer
       042A  _MOb_buffer
       050B  _ParameterWebsite
       050F  _ParamWebsite
       0513  _ParameterName
       0517  _ParamName
       051B  _ParamManuName
       051F  _ParamSoftwareRev
       0523  _ParamBoardRev
       0527  _ParamProductName
       052B  _ParameterManu
       052F  _ParameterSoftware
       0533  _ParameterBoard
       0537  _ParameterProduct
       053B  _MenuName3
       053F  _MenuName2
       0543  _MenuName1
       0547  _MenuName0
       054B  _MenuName
       054F  _MenuSet2
       0553  _MenuSet1
       0557  _MenuSet
       055B  _Menu4OID
       055F  _Menu3OID
       0563  _Menu2OID
       0567  _Menu1OID
       056B  _Menu0OID
       056F  _ParamOIDS
       0573  _Parameter38
       0577  _Parameter39
       057B  _Parameter37
       057F  _Parameter36
       0583  _Parameter35
       0587  _Parameter34
       058B  _Parameter33
       058F  _Parameter32
       0593  _Parameter31
       0597  _Parameter2A
       059B  _Parameter29
       059F  _Parameter28
       05A3  _Parameter27
       05A7  _Parameter26
       05AB  _Parameter25
       05AF  _Parameter24
       05B3  _Parameter23
       05B7  _Parameter22
       05BB  _Parameter21
       05BF  _Current_Message_Parameter
       05C3  _Current_Message
       06C7  _pss
       06C8  product.c:ptabHeader
       06D8  __bss_end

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

