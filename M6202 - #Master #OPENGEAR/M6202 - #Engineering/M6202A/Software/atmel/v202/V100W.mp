NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                        func_lit   0094   0082 =    130. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0094  __func_lit_start
       0116  __func_lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             lit   0116   0F4C =   3916. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0116  __lit_start
       0116  _crcTable
       0316  _MenuName_Message
       0324  _MenuName1_Message
       0336  _MenuName0_Message
       0346  _Menu2OID_Message
       0366  _Menu1OID_Message
       0394  _Menu3OID_Message
       03B8  _MenuSet_Message
       03C3  _MenuSet1_Message
       03CF  _ParamOIDS_Message
       040F  _ParamManuName_Message
       0425  _Menu0OID_Message
       0433  _ParamProductName_Message
       043F  _ParamName_Message
       0479  _ParamWebsite_Message
       048F  _ParameterWebsite_Message
       04A4  _ParameterProduct_Message
       04B9  _ParameterName_Message
       04CB  _ParameterManu_Message
       04E5  _ParameterSoftware_Message
       04FF  _Parameter21_Message
       0575  _Parameter22_Message
       05A5  _Parameter23_Message
       0603  _Parameter24_Message
       0661  _Parameter25_Message
       06BF  _Parameter26_Message
       071D  _Parameter27_Message
       074F  _Parameter31_Message
       076E  _Parameter32_Message
       0849  _Parameter33_Message
       087C  _Parameter34_Message
       08AF  _Parameter35_Message
       0F61  __ctype
       1062  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   1062   01AD =    429. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       1062  __idata_start
       120F  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   1210   DAD0 =  56016. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0908  __start
       0908  __text_start
       092A  _exit
       092B  _port_init
       0944  _watchdog_init
       0949  _initialization
       0960  _DATA_INITIALIZATION
       096E  _INVERT_INT_DATA
       0979  _REFRESH_LEDS
       0C95  _AUDIO_SYNC_CHECK
       0CCC  _SD_CLOCK_PHASE_CHECK
       0D56  _ALTERA_SORT
       0FEC  _CANinit_temp
       1009  _main
       1240  _adc_init
       124B  _AD_CONVERTER_RESULT
       1274  _AD_CONVERTER_SETUP
       12A8  _ADDRESS_TABLE
       138C  _ALTERA_RESET
       1396  _write_data
       13A7  _read_data
       13B7  _read_data1
       13C7  _read_data2
       13D7  _ALTERA_read_write
       13F9  _ALTERA_read
       144B  _ALTERA_read_write_data
       1467  _timer0_init
       1475  _timer0_ovf_isr
       151C  _timer1_init
       153D  _STARTUP_TIME
       15EB  _REFRESH_TIME
       169B  _timer1_ovf_isr
       17FF  _can_rx_isr
       1A9A  _CANRX
       1B93  _getMessageCrc
       1BC0  _getMessageCrc1
       1BED  _CANreset
       1D74  _CANinit
       1D96  _MultiFrameMessageTransmission
       1FE4  _MultiFrameMessageTransmission1
       21CE  _CANTX
       22D4  _CANTX_BUFFER_CHECK
       232E  _MOB_ERROR_CHECKER
       2355  _STANDBY_MODE
       235B  _ENABLE_MODE
       237A  _CAN_FUNCTIONS
       239D  _init_CAT552
       23A5  _CAT552_RESET
       23BC  _RESET_DOLBY
       23FF  _DOLBY_DECODER_STATUS
       240C  _DOLBY_CAT552_AUDIO_ERROR_CHECK
       245B  _wait
       2463  _INVERT_DATA
       246F  _MIRROR
       249B  _PARAMETER_UPDATE
       26D1  _DATA_SETUP
       29B3  _CAN_TX_TIMER
       3193  _DASHBOARD_RESPONSE_SETUP
       5690  _SAVE_INFORMATION_EEPROM
       56B3  _RESTORE_INFORMATION_EEPROM
       56D9  _MESSAGE_CREATOR_PARAMETER_40
       5827  _MESSAGE_CREATOR_PARAMETER_23
       58BA  _MESSAGE_CREATOR_PARAMETER_23_RESPONSE
       5925  _MESSAGE_CREATOR_PARAMETER_2F
       598A  _MESSAGE_CREATOR_PARAMETER_2F_RESPONSE
       5AF1  _MESSAGE_CREATOR_PARAMETER_22
       5DA5  _MESSAGE_CREATOR_PARAMETER_27
       5F01  _MESSAGE_CREATOR_PARAMETER_71
       6036  _MESSAGE_CREATOR_PARAMETER_76
       616C  _MESSAGE_CREATOR_PARAMETER_77
       62A1  _MESSAGE_CREATOR_PARAMETER_73
       63D7  _MESSAGE_CREATOR_PARAMETER_74
       650D  _MESSAGE_CREATOR_PARAMETER_75
       6652  _MESSAGE_CREATOR_PARAMETER_78
       6788  _MESSAGE_CREATOR_PARAMETER_72
       68F5  _MESSAGE_CREATOR_PARAMETER_52
       695B  _MESSAGE_CREATOR_PARAMETER_52_RESPONSE
       69A2  _MESSAGE_CREATOR_PARAMETER_53
       6A08  _MESSAGE_CREATOR_PARAMETER_53_RESPONSE
       6A4F  _MESSAGE_CREATOR_PARAMETER_54
       6AB5  _MESSAGE_CREATOR_PARAMETER_54_RESPONSE
       6AFC  _MESSAGE_CREATOR_PARAMETER_55
       6B61  _MESSAGE_CREATOR_PARAMETER_55_RESPONSE
       6BA7  _MESSAGE_CREATOR_PARAMETER_85
       6C10  _MESSAGE_CREATOR_PARAMETER_85_RESPONSE
       6C80  _MESSAGE_CREATOR_PARAMETER_86
       6CE9  _MESSAGE_CREATOR_PARAMETER_86_RESPONSE
       6D59  _MESSAGE_CREATOR_PARAMETER_87
       6DC2  _MESSAGE_CREATOR_PARAMETER_87_RESPONSE
       6E32  _MESSAGE_CREATOR_PARAMETER_88
       6E9B  _MESSAGE_CREATOR_PARAMETER_88_RESPONSE
       6F21  _MESSAGE_CREATOR_PARAMETER_89
       6F8A  _MESSAGE_CREATOR_PARAMETER_89_RESPONSE
       7020  _MESSAGE_CREATOR_PARAMETER_8A
       7089  _MESSAGE_CREATOR_PARAMETER_8A_RESPONSE
       7119  _ALTERA_write
       71A0  _ALTERA_ALIGNMENT_CHECK
       71D7  _SD_RESET
       7221  _READ_GS1560_STATUS
       7232  _PROCESS_SDI_LOCK_STATUS
       7259  _PROCESS_HD_SD_CONTROL
       7263  _ALTERA_IN_NORMAL_OPERATION
       7265  _ALTERA_IN_RESET
       7267  _CD_DETECTED_ALTERA_IN_NORMAL_OPERATION
       7269  _CD_NOT_DETECTED_ALTERA_IN_RESET
       726B  _RESET_VECTOR_init
       726F  _CONFIGURE_ALTERA
       7276  _TRANSLATE_INPUT
       728C  _DEBOUNCE_INPUT
       72A9  _PROCESS_DIP_SWITCHES
       72F2  _readFlashBytes
       7318  _readFlashString
       734D  _copyConstString
       7372  _readSupplierName
       7399  _getSupplierName
       73B2  _readHardwareType
       73C7  _getHardwareType
       73D8  _readProductType
       73FD  _getProductType
       7416  _readSerialNumber
       742B  _getSerialNumber
       7442  _readMibBaseOid
       7457  _getMibBaseOid
       7477  _readProductName
       7493  _getProductName
       74AC  _getCardDescriptor
       74BC  _isSupportedUpgrade
       74CF  _setBaseProductInfo
       7512  _eepromReadByte
       7519  __eepromWriteByte
       7521  _eepromWriteByte
       752F  push_arg4
       7531  push_arg2
       7534  div32u
       7536  mod32u
       753A  div32s
       753C  mod32s
       7568  long_div_prolog
       757B  long_div_epilog
       758B  tst_R16_R19
       7590  tst_R24_R27
       7595  neg_R24_R27
       759E  empy16s
       75AE  pop_xgset003C
       75B3  pop_xgset00FC
       75BA  pop_xgsetF0FC
       75C5  push_xgsetF0FC
       75C7  push_xgset30FC
       75C9  push_xgset00FC
       75CB  push_xgset003C
       75D0  push_xgset300C
       75D5  pop_xgset300C
       75DA  push_xgsetF000
       75DF  pop_xgsetF000
       75E4  push_xgsetF00C
       75EB  pop_xgsetF00C
       75F2  push_xgset303C
       75F9  pop_xgset303C
       7600  push_xgsetF03C
       7609  pop_xgsetF03C
       7612  neg32
       761B  lsl8
       7621  asgnblk
       7639  _cmemcpyx
       7645  _cstrlen
       7652  _cstrncpy
       7666  _isprint
       7670  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   01AD =    429. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  __data_start
       0100  _no_lock_counter
       0102  _audio_leds_on
       0103  _metadata_counter
       0105  _format_alternate
       0106  _SD_ch1_sample_count
       0107  _SD_ch2_sample_count
       0108  _SD_ch3_sample_count
       0109  _SD_ch4_sample_count
       010A  _audio_sync_error_checker
       010C  _audio_sync_error_counter_constant
       010E  _error1
       010F  _sd_clock_phase_error_checker
       0111  _sd_clock_phase_error_counter_constant
       0113  _error2
       0114  _global_reset_error_checker
       0116  _dialnorm_counter
       0117  _mod_address
       0118  _slot_address
       0119  _pslot_address
       011A  _ad_result
       011C  _ad_flag
       011D  _ad_counter
       011F  _counter
       0120  _pALTERA13
       0121  _data_sync_verified
       0122  _destination_address
       0123  _message_type
       0124  _message_type_response
       0125  _length
       0126  _flags
       0127  _frame_count
       0128  _mob_temp
       0129  _allow_tx
       012A  _completed_CAN_tx
       012B  _command_response
       012C  _start_parameter_dump
       012D  _time_elasped
       0131  _timer_constant
       0135  _message_index
       0136  _MOB_test_buffer
       019A  _MOB_test_index
       019B  _MOB_read_buffer
       01FF  _source_test_index
       0200  _canbus_status
       0201  _canbus_status_page_hold
       0202  _reboot_device
       0203  _upgrade_device
       0204  _pointer_index
       0205  _interrupt_counter
       0207  _dashboard_initializing
       0208  _tx_interrupt_counter
       020A  _can_data_rx
       020C  _dashboard_index
       020D  _MOB_error_counter
       020F  _dashboard_count
       0210  _MOB_buffer_free
       0211  _MOB_error
       0212  _Dolby_decoder_functioning
       0213  _Dolby_card_status
       0214  _pDolby_card_status
       0215  _dolby_counter
       0217  _pDolby_decoder_functioning
       0218  _cat_error_counter
       0219  _cat552_map_error_flag
       021A  _cat552_error_flag
       021B  _Dolby_card_stable
       021C  _dolby_audio_cat_error
       021D  _dolby_audio_cat_error_counter
       021F  _dolby_error_check_complete
       0220  _dolby_audio_cat_not_error_counter
       0222  _x
       0223  _dashboard_enabled
       0224  _create_message
       0225  _smpte_alarm_enabled
       0226  _psmpte_alarm_enabled
       0227  _pdolby_selector
       0228  _pgroup3_sel
       0229  _pdolby_enabled
       022A  _pdolby_stereo_output
       022B  _restore_start
       022C  _restart_sent
       022D  _aes1_lock
       022E  _aes2_lock
       022F  _aes3_lock
       0230  _aes4_lock
       0231  _aes5_lock
       0232  _aes6_lock
       0233  _aes7_lock
       0234  _aes8_lock
       0235  _aes_lock1
       0236  _aes_lock2
       0237  _aes1_output_status_change
       0238  _aes2_output_status_change
       0239  _aes3_output_status_change
       023A  _aes4_output_status_change
       023B  _aes5_output_status_change
       023C  _aes6_output_status_change
       023D  _paes1_lock
       023E  _paes2_lock
       023F  _paes3_lock
       0240  _paes4_lock
       0241  _paes5_lock
       0242  _paes6_lock
       0243  _paes7_lock
       0244  _paes8_lock
       0245  _paes_lock1
       0246  _paes_lock2
       0247  _dialnorm_settings
       0248  _pdialnorm_settings
       0249  _downmix_settings
       024A  _pdownmix_settings
       024B  _downmix_change
       024C  _sdi_change
       024D  _pcm_metadata
       024E  _ppcm_metadata
       024F  _psdi_format
       0250  _frame_tx
       0251  _ParamSoftwareRev_Message
       025A  _signal_status_change
       025B  _save_settings
       025C  _parameter_change
       025D  _parameter_tx_complete
       025E  _parameter_refresh
       025F  _parameter_change_refresh
       0260  _pod31_mode
       0261  _auto_swap
       0262  _dip_switch_enabled
       0263  _rc_byp
       0264  _smpte
       0265  _sd_hd
       0266  _lock60
       0267  _group_sel1
       0268  _group_sel2
       0269  _uart0_pntr
       026B  _DIP_SWITCH
       026C  _AUDIO_INFORMATION
       026D  _ERROR_CHECK3
       026E  _ERROR_CHECK4
       026F  _ERROR_CHECK5
       0270  _ERROR_CHECK6
       0271  _ERROR1
       0272  _ERROR2
       0273  _ERROR3
       0274  _ERROR4
       0275  _ERROR5
       0276  _ERROR6
       0277  _ERROR_CHECK2_3
       0278  _ERROR_CHECK2_4
       0279  _ERROR_CHECK2_5
       027A  _ERROR_CHECK2_6
       027B  _ERROR2_1
       027C  _ERROR2_2
       027D  _ERROR2_3
       027E  _ERROR2_4
       027F  _ERROR2_5
       0280  _ERROR2_6
       0281  _RESET1
       0282  _RESET2
       0283  _RESET3
       0284  _RESET4
       0285  _RESET2_1
       0286  _RESET2_2
       0287  _RESET2_3
       0288  _RESET2_4
       0289  _CD
       028A  _AUDIO1
       028B  _AUDIO2
       028C  _AUDIO3
       028D  _AUDIO4
       028E  _dolby_upper
       028F  _dolby_lower
       0290  _cat_input1
       0291  _cat_input2
       0292  _DD_located
       0293  _E_located
       0294  _dolby_off_110
       0295  _compressed_set2
       0296  _reset_enable
       0297  _error_checker
       0299  _error_counter_constant
       029B  _error0
       029C  _sd_reset_only
       029D  _sd_audio_stable_counter
       029F  _audio_groups_enabled
       02A0  _gpi
       02A1  _sdi_no_lock_occurred
       02A2  _board_revision
       02A3  product.c:supplierName
       02A5  product.c:productType
       02A7  product.c:cardDescriptor
       02A9  product.c:mibBaseOid
       02AB  product.c:upgradesAllowed
       02AC  product.c:ptabOk
       02AD  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   02AD   04B8 =   1208. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       02AD  _sd_fifo_full
       02AD  __bss_start
       02AE  _group1_mux_detect
       02AF  _Emb_Astatus
       02B1  _SD_Astatus_clock_phase
       02B2  _Dolby_Astatus
       02B3  _Audio_sync_flag
       02B4  _aes8_chact
       02B5  _aes7_chact
       02B6  _aes6_chact
       02B7  _aes5_chact
       02B8  _aes4_chact
       02B9  _aes3_chact
       02BA  _aes2_chact
       02BB  _aes1_chact
       02BC  _ALTERA18
       02BD  _ALTERA17
       02BE  _ALTERA16
       02BF  _ALTERA15
       02C0  _ALTERA14
       02C1  _ALTERA13
       02C2  _ALTERA12
       02C3  _ALTERA11
       02C4  _ALTERA10
       02C5  _ALTERA9
       02C6  _ALTERA8
       02C7  _ALTERA7
       02C8  _ALTERA6
       02C9  _ALTERA5
       02CA  _ALTERA4
       02CB  _ALTERA3
       02CC  _ALTERA2
       02CD  _ALTERA1
       02CE  _ALTERA_BUFFER_in
       02D4  _ALTERA_BUFFER_out
       02DA  _MOb_buffer
       03BB  _CANPAGE_temp
       03BC  _dashboard_counter_buffer
       0484  _canbus_status_buffer
       0493  _message_test_buffer
       04F7  _Dolby_card_installed
       04F8  _pDolby_card_installed
       04F9  _p24_value
       0519  _p24_string_length_entries
       0539  _message_counter
       053B  _p24_entries
       055B  _pauto_swap
       055C  _ppod31_mode
       055D  _pgroup_sel2
       055E  _pgroup_sel1
       055F  _ParamWebsite
       0563  _ParamName
       0567  _ParameterWebsite
       056B  _ParameterName
       056F  _ParamManuName
       0573  _ParamSoftwareRev
       0577  _ParamBoardRev
       057B  _ParamProductName
       057F  _ParameterManu
       0583  _ParameterSoftware
       0587  _ParameterBoard
       058B  _ParameterProduct
       058F  _MenuName1
       0593  _MenuName0
       0597  _MenuName
       059B  _MenuSet1
       059F  _MenuSet
       05A3  _Menu3OID
       05A7  _Menu2OID
       05AB  _Menu1OID
       05AF  _Menu0OID
       05B3  _ParamOIDS
       05B7  _Parameter35
       05BB  _Parameter34
       05BF  _Parameter33
       05C3  _Parameter32
       05C7  _Parameter31
       05CB  _Parameter27
       05CF  _Parameter26
       05D3  _Parameter25
       05D7  _Parameter24
       05DB  _Parameter23
       05DF  _Parameter22
       05E3  _Parameter21
       05E7  _Current_Message_Parameter
       05EB  _Current_Message
       06EF  _pframerate
       06F0  _pdolbye_config
       06F1  _framerate
       06F2  _dolbye_config
       06F3  _dolby_card_active4_change
       06F4  _dolby_card_active3_change
       06F5  _dolby_card_active2_change
       06F6  _pdolby_card_active
       06F7  _pframe_rate_30
       06F8  _pframe_rate_24
       06F9  _plock625
       06FA  _plock525
       06FB  _plock60_5994
       06FC  _plock720
       06FD  _plock1080
       06FE  _pframe_rate_25
       06FF  _pframe_rate_60
       0700  _pframe_rate_50
       0701  _phd
       0702  _psd
       0703  _dolby_stereo_output
       0704  _dolby_enabled
       0705  _dolby_swap
       0706  _group3_sel
       0707  _dolby_selector
       0708  _raw_dolby_card_active
       0709  _dolby_card_active
       070A  _dialnorm_change
       070B  _audio_group_detect
       070C  _pcm_metadata_change
       070D  _phd_audio_clock
       070E  _hd_audio_clock
       070F  _aes8_compressed
       0710  _aes7_compressed
       0711  _aes6_compressed
       0712  _aes5_compressed
       0713  _aes4_compressed
       0714  _aes3_compressed
       0715  _aes2_compressed
       0716  _aes1_compressed
       0717  _aes8_format
       0718  _aes7_format
       0719  _aes6_format
       071A  _aes5_format
       071B  _aes4_format
       071C  _aes3_format
       071D  _aes2_format
       071E  _aes1_format
       071F  _frame_rate_30
       0720  _frame_rate_24
       0721  _lock60_5994
       0722  _lock625
       0723  _lock525
       0724  _lock720
       0725  _lock1080
       0726  _frame_rate_25
       0727  _frame_rate_60
       0728  _frame_rate_50
       0729  _hd
       072A  _sd
       072B  _sdi_format
       072C  _aes4_led
       072D  _aes3_led
       072E  _aes2_led
       072F  _aes1_led
       0730  _switch4_counter
       0732  _switch3_counter
       0734  _switch2_counter
       0736  _switch1_counter
       0738  _switch4
       0739  _switch3
       073A  _switch2
       073B  _switch1
       073C  _release4
       073D  _release3
       073E  _release2
       073F  _release1
       0740  _RESET_VECTOR1
       0741  _RESET_VECTOR
       0742  _uart0_rx
       074C  _audio2
       074D  _audio1
       074E  _pgpi
       074F  _sd_audio_stable
       0750  _dip_switches2
       0751  _dip_switches
       0752  _reset_counter
       0754  _os
       0755  product.c:ptabHeader
       0765  __bss_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   004C =     76. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\iccv7avr\lib\crtatmega.o	[ crtatmega.s ]
v100w.o	[ v100w.c ]
ADC.o	[ ADC.c ]
altera.o	[ altera.c ]
CAN.o	[ CAN.c ]
CAT552.o	[ CAT552.c ]
common.o	[ common.c ]
Dashboard.o	[ Dashboard.c ]
M6202A.o	[ M6202A.c ]
product.o	[ product.c ]
eeprom.o	[ eeprom.c ]
<library>	[ asave.s, div32.s, emul16s.s, gpop2.s, gpop3.s, gpop5.s, gpush.s, gpushx.s, gpushy.s, gpushz.s, gpusha.s ]
[ gpushb.s, lneg.s, lsl8.s, struct.s, cmemcpyx.s, cstrlen.s, cstrncpy.s, isprint.s, ctype.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x30

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

