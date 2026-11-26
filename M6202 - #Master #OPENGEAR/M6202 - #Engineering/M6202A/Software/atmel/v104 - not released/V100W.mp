NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                        func_lit   0094   007C =    124. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0094  __func_lit_start
       0110  __func_lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             lit   0110   092F =   2351. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0110  __lit_start
       0110  _crcTable
       0310  _MenuName_Message
       031E  _MenuName1_Message
       0330  _MenuName0_Message
       0340  _Menu2OID_Message
       034E  _Menu1OID_Message
       0360  _Menu3OID_Message
       0370  _MenuSet_Message
       037B  _MenuSet1_Message
       0387  _ParamOIDS_Message
       03AF  _ParamManuName_Message
       03C5  _Menu0OID_Message
       03D3  _ParamProductName_Message
       03DE  _ParamName_Message
       0406  _ParamWebsite_Message
       041C  _ParameterWebsite_Message
       0431  _ParameterProduct_Message
       0446  _ParameterName_Message
       0458  _ParameterManu_Message
       0472  _ParameterSoftware_Message
       048C  _Parameter21_Message
       0502  _Parameter22_Message
       0532  _Parameter23_Message
       0590  _Parameter24_Message
       05EE  _Parameter25_Message
       064C  _Parameter26_Message
       06AA  _Parameter27_Message
       06DC  _Parameter31_Message
       06FB  _Parameter32_Message
       07D6  _Parameter33_Message
       0809  _Parameter34_Message
       083C  _Parameter35_Message
       093E  __ctype
       0A3F  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   0A3F   0166 =    358. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0A3F  __idata_start
       0BA5  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0BA6   7FF0 =  32752. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       05D3  __text_start
       05D3  __start
       05F5  _exit
       05F6  _port_init
       060E  _watchdog_init
       0613  _initialization
       062A  _DATA_INITIALIZATION
       0638  _NO_LOCK_CHIRP
       0662  _METADATA_CHIRP
       0686  _REFRESH_LEDS
       080D  _CANinit_temp
       082A  _main
       0B1B  _adc_init
       0B26  _AD_CONVERTER_RESULT
       0B4F  _AD_CONVERTER_SETUP
       0B83  _ADDRESS_TABLE
       0C67  _ALTERA_RESET
       0C71  _write_data
       0C82  _read_data
       0C92  _read_data1
       0CA2  _read_data2
       0CB2  _ALTERA_read_write
       0CCA  _ALTERA_read
       0D1C  _ALTERA_read_write_data
       0D38  _RESET_DOLBY
       0D5B  _DOLBY_DECODER_STATUS
       0D65  _DOLBY_INITIALIZATION
       0D78  _ALTERA_write
       0DF5  _READ_GS1560_STATUS
       0E06  _PROCESS_SDI_LOCK_STATUS
       0E2D  _PROCESS_HD_SD_CONTROL
       0E37  _ALTERA_IN_NORMAL_OPERATION
       0E39  _ALTERA_IN_RESET
       0E3B  _CD_DETECTED_ALTERA_IN_NORMAL_OPERATION
       0E3D  _CD_NOT_DETECTED_ALTERA_IN_RESET
       0E3F  _RESET_VECTOR_init
       0E43  _TRANSLATE_RESET_VECTOR
       0E79  _TRANSLATE_RESET_VECTOR1
       0EAF  _CONFIGURE_ALTERA
       0EB6  _PROCESS_RESET_VECTOR
       0EBD  _ALIGNMENT_CHECK
       0EC7  _PROCESS_ALIGNMENT_CHECK
       0F03  _PROCESS_ALIGNMENT_CHECK2
       0F3F  _PROCESS_SAMPLE12_COMPARE
       0F80  _PROCESS_SAMPLE34_COMPARE
       0FC1  _PROCESS_SAMPLE56_COMPARE
       1002  _PROCESS_SAMPLE78_COMPARE
       1043  _PROCESS_GROUP_COMPARE1
       1053  _PROCESS_GROUP_COMPARE2
       1063  _PROCESS_HD_SD_COMPARE
       1079  _Audio1_Detect
       109B  _PROCESS_AUDIO1_DETECT
       10A0  _Audio2_Detect
       10C2  _PROCESS_AUDIO2_DETECT
       10C7  _Audio3_Detect
       10E9  _PROCESS_AUDIO3_DETECT
       10EE  _Audio4_Detect
       1110  _PROCESS_AUDIO4_DETECT
       1115  _COMPARE_AUDIO1_AUDIO2
       1134  _COMPARE_AUDIO3_AUDIO4
       1153  _COMPARE_AUDIO5_AUDIO6
       1172  _COMPARE_AUDIO7_AUDIO8
       1191  _PROCESS_AUDIO_INFORMATION
       1205  _SAMPLE_COUNT
       120E  _SAMPLE_COMPARE
       1223  _TRANSLATE_INPUT
       1239  _DEBOUNCE_INPUT
       1256  _TRANSLATE_ERROR2
       1273  _DEBOUNCE_ERROR2
       1290  _TRANSLATE_ERROR3
       12AD  _DEBOUNCE_ERROR3
       12CA  _TRANSLATE_ERROR4
       12E7  _DEBOUNCE_ERROR4
       1304  _TRANSLATE_ERROR2_2
       1321  _DEBOUNCE_ERROR2_2
       133E  _TRANSLATE_ERROR2_3
       135B  _DEBOUNCE_ERROR2_3
       1378  _TRANSLATE_ERROR2_4
       1395  _DEBOUNCE_ERROR2_4
       13B2  _PROCESS_DIP_SWITCHES
       1403  _PROCESS_AUDIO_FORMAT
       148A  _timer0_init
       1498  _timer0_ovf_isr
       1504  _timer1_init
       1525  _STARTUP_TIME
       15D3  _REFRESH_TIME
       1683  _timer1_ovf_isr
       177C  _can_rx_isr
       1A17  _CANRX
       1B10  _getMessageCrc
       1B3D  _getMessageCrc1
       1B6A  _CANreset
       1CF1  _CANinit
       1D13  _MultiFrameMessageTransmission
       1F61  _MultiFrameMessageTransmission1
       214B  _CANTX
       2251  _CANTX_BUFFER_CHECK
       22AB  _MOB_ERROR_CHECKER
       22D2  _STANDBY_MODE
       22D8  _ENABLE_MODE
       22F7  _CAN_FUNCTIONS
       2312  _PARAMETER_UPDATE
       23E4  _DATA_SETUP
       26C6  _CAN_TX_TIMER
       2BEC  _DASHBOARD_RESPONSE_SETUP
       3F6B  _SAVE_INFORMATION_EEPROM
       3F95  _RESTORE_INFORMATION_EEPROM
       3FC2  _MESSAGE_CREATOR_PARAMETER_40
       4110  _MESSAGE_CREATOR_PARAMETER_23
       41A3  _MESSAGE_CREATOR_PARAMETER_23_RESPONSE
       420E  _wait
       4216  _INVERT_DATA
       4222  _MIRROR
       424E  _readFlashBytes
       4274  _readFlashString
       42A9  _copyConstString
       42CE  _readSupplierName
       42F5  _getSupplierName
       430E  _readHardwareType
       4323  _getHardwareType
       4334  _readProductType
       4359  _getProductType
       4372  _readSerialNumber
       4387  _getSerialNumber
       439E  _readMibBaseOid
       43B3  _getMibBaseOid
       43D3  _readProductName
       43EF  _getProductName
       4408  _getCardDescriptor
       4418  _isSupportedUpgrade
       442B  _setBaseProductInfo
       446E  _eepromReadByte
       4475  __eepromWriteByte
       447D  _eepromWriteByte
       448B  push_arg4
       448D  push_arg2
       4490  div32u
       4492  mod32u
       4496  div32s
       4498  mod32s
       44C4  long_div_prolog
       44D7  long_div_epilog
       44E7  tst_R16_R19
       44EC  tst_R24_R27
       44F1  neg_R24_R27
       44FA  empy16s
       450A  pop_xgset003C
       450F  pop_xgset30FC
       4518  pop_xgsetF0FC
       4523  push_xgsetF0FC
       4525  push_xgset30FC
       4527  push_xgset00FC
       4529  push_xgset003C
       452E  push_xgset300C
       4533  pop_xgset300C
       4538  push_xgsetF00C
       453F  pop_xgsetF00C
       4546  push_xgset303C
       454D  pop_xgset303C
       4554  push_xgsetF03C
       455D  pop_xgsetF03C
       4566  neg32
       456F  lsl16
       4576  lsl8
       457C  asgnblk
       4594  _cmemcpyx
       45A0  _cstrlen
       45AD  _cstrncpy
       45C1  _isprint
       45CB  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0166 =    358. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  _no_lock_counter
       0100  __data_start
       0102  _audio_leds_on
       0103  _metadata_counter
       0105  _format_alternate
       0106  _mod_address
       0107  _slot_address
       0108  _pslot_address
       0109  _ad_result
       010B  _ad_flag
       010C  _ad_counter
       010E  _counter
       010F  _pALTERA13
       0110  _reset_552
       0111  _Dolby_card_installed
       0112  _Dolby_card_status
       0113  _dolby_counter
       0114  _pDolby_card_installed
       0115  _dialnorm_enable
       0116  _pdialnorm_enable
       0117  _dialnorm_settings
       0118  _prologic_disable
       0119  _dip_switch_enabled
       011A  _rc_byp
       011B  _smpte
       011C  _sd_hd
       011D  _lock60
       011E  _group_sel1
       011F  _group_sel2
       0120  _uart0_pntr
       0122  _DIP_SWITCH
       0123  _AUDIO_INFORMATION
       0124  _ERROR_CHECK3
       0125  _ERROR_CHECK4
       0126  _ERROR_CHECK5
       0127  _ERROR_CHECK6
       0128  _ERROR1
       0129  _ERROR2
       012A  _ERROR3
       012B  _ERROR4
       012C  _ERROR5
       012D  _ERROR6
       012E  _ERROR_CHECK2_3
       012F  _ERROR_CHECK2_4
       0130  _ERROR_CHECK2_5
       0131  _ERROR_CHECK2_6
       0132  _ERROR2_1
       0133  _ERROR2_2
       0134  _ERROR2_3
       0135  _ERROR2_4
       0136  _ERROR2_5
       0137  _ERROR2_6
       0138  _RESET1
       0139  _RESET2
       013A  _RESET3
       013B  _RESET4
       013C  _RESET2_1
       013D  _RESET2_2
       013E  _RESET2_3
       013F  _RESET2_4
       0140  _CD
       0141  _AUDIO1
       0142  _AUDIO2
       0143  _AUDIO3
       0144  _AUDIO4
       0145  _previous_group_sel1
       0146  _reset_enable
       0147  _previous_group_sel2
       0148  _reset_enable1
       0149  _dolby_upper
       014A  _dolby_lower
       014B  _cat_input1
       014C  _cat_input2
       014D  _DD_located
       014E  _E_located
       014F  _dolby_off_110
       0150  _compressed_set2
       0151  _board_revision
       0152  _parameter_change
       0153  _parameter_refresh
       0154  _parameter_tx_complete
       0155  _destination_address
       0156  _message_type
       0157  _message_type_response
       0158  _length
       0159  _flags
       015A  _frame_count
       015B  _mob_temp
       015C  _allow_tx
       015D  _completed_CAN_tx
       015E  _command_response
       015F  _start_parameter_dump
       0160  _time_elasped
       0164  _timer_constant
       0168  _message_index
       0169  _MOB_test_buffer
       01CD  _MOB_test_index
       01CE  _MOB_read_buffer
       0232  _source_test_index
       0233  _canbus_status
       0234  _canbus_status_page_hold
       0235  _reboot_device
       0236  _pointer_index
       0237  _interrupt_counter
       0239  _dashboard_initializing
       023A  _tx_interrupt_counter
       023C  _can_data_rx
       023E  _dashboard_index
       023F  _MOB_error_counter
       0241  _dashboard_count
       0242  _MOB_buffer_free
       0243  _MOB_error
       0244  _dashboard_enabled
       0245  _create_message
       0246  _smpte_alarm_enabled
       0247  _psmpte_alarm_enabled
       0248  _restore_start
       0249  _restart_sent
       024A  _ParamSoftwareRev_Message
       0253  _signal_status_change
       0254  _save_settings
       0255  _psdi_format
       0256  _paes1_lock
       0257  _paes2_lock
       0258  _paes3_lock
       0259  _paes4_lock
       025A  _pod31_mode
       025B  _auto_swap
       025C  product.c:supplierName
       025E  product.c:productType
       0260  product.c:cardDescriptor
       0262  product.c:mibBaseOid
       0264  product.c:upgradesAllowed
       0265  product.c:ptabOk
       0266  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0266   04BA =   1210. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0266  __bss_start
       0266  _ALTERA18
       0267  _ALTERA17
       0268  _ALTERA16
       0269  _ALTERA15
       026A  _ALTERA14
       026B  _ALTERA13
       026C  _ALTERA12
       026D  _ALTERA11
       026E  _ALTERA10
       026F  _ALTERA9
       0270  _ALTERA8
       0271  _ALTERA7
       0272  _ALTERA6
       0273  _ALTERA5
       0274  _ALTERA4
       0275  _ALTERA3
       0276  _ALTERA2
       0277  _ALTERA1
       0278  _ALTERA_BUFFER_in
       02C8  _ALTERA_BUFFER_out
       0318  _aes4_led
       0319  _aes3_led
       031A  _aes2_led
       031B  _aes1_led
       031C  _reset_counter1
       031D  _reset_counter
       031E  _previous_sd_hd
       031F  _error2_4_counter
       0321  _error2_3_counter
       0323  _error2_2_counter
       0325  _error4_counter
       0327  _error3_counter
       0329  _error2_counter
       032B  _switch2_4_counter
       032D  _switch2_3_counter
       032F  _switch2_2_counter
       0331  _switch2_1_counter
       0333  _switch4_counter
       0335  _switch3_counter
       0337  _switch2_counter
       0339  _switch1_counter
       033B  _switch2_4
       033C  _switch2_3
       033D  _switch2_2
       033E  _switch2_1
       033F  _release2_4
       0340  _release2_3
       0341  _release2_2
       0342  _release2_1
       0343  _switch4
       0344  _switch3
       0345  _switch2
       0346  _switch1
       0347  _release4
       0348  _release3
       0349  _release2
       034A  _release1
       034B  _RESET_VECTOR1
       034C  _RESET_VECTOR
       034D  _uart0_rx
       0357  _audio2
       0358  _audio1
       0359  _os
       035A  _MOb_buffer
       043B  _CANPAGE_temp
       043C  _dashboard_counter_buffer
       0504  _canbus_status_buffer
       0513  _message_test_buffer
       0577  _pauto_swap
       0578  _ppod31_mode
       0579  _pgroup_sel2
       057A  _pgroup_sel1
       057B  _ParamWebsite
       057F  _ParamName
       0583  _ParameterWebsite
       0587  _ParameterName
       058B  _ParamManuName
       058F  _ParamSoftwareRev
       0593  _ParamBoardRev
       0597  _ParamProductName
       059B  _ParameterManu
       059F  _ParameterSoftware
       05A3  _ParameterBoard
       05A7  _ParameterProduct
       05AB  _MenuName1
       05AF  _MenuName0
       05B3  _MenuName
       05B7  _MenuSet1
       05BB  _MenuSet
       05BF  _Menu3OID
       05C3  _Menu2OID
       05C7  _Menu1OID
       05CB  _Menu0OID
       05CF  _ParamOIDS
       05D3  _Parameter35
       05D7  _Parameter34
       05DB  _Parameter33
       05DF  _Parameter32
       05E3  _Parameter31
       05E7  _Parameter27
       05EB  _Parameter26
       05EF  _Parameter25
       05F3  _Parameter24
       05F7  _Parameter23
       05FB  _Parameter22
       05FF  _Parameter21
       0603  _Current_Message_Parameter
       0607  _Current_Message
       070B  _aes4_lock
       070C  _aes3_lock
       070D  _aes2_lock
       070E  _aes1_lock
       070F  _sdi_format
       0710  product.c:ptabHeader
       0720  __bss_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   004C =     76. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\iccv7avr\lib\crtatmega.o	[ crtatmega.s ]
v100w.o	[ v100w.c ]
ADC.o	[ ADC.c ]
altera.o	[ altera.c ]
dolby.o	[ dolby.c ]
M6202A.o	[ M6202A.c ]
CAN.o	[ CAN.c ]
Dashboard.o	[ Dashboard.c ]
common.o	[ common.c ]
product.o	[ product.c ]
eeprom.o	[ eeprom.c ]
<library>	[ asave.s, div32.s, emul16s.s, gpop2.s, gpop4.s, gpop5.s, gpush.s, gpushx.s, gpushz.s, gpusha.s, gpushb.s ]
[ lneg.s, lsl16.s, lsl8.s, struct.s, cmemcpyx.s, cstrlen.s, cstrncpy.s, isprint.s, ctype.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x30

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

