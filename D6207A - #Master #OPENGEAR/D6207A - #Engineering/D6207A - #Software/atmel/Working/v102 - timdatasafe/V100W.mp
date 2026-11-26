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
                             lit   00C6   0977 =   2423. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       00C6  __lit_start
       00C6  _crcTable
       02C6  _MenuName_Message
       02D4  _MenuName1_Message
       02E6  _MenuName0_Message
       02F6  _Menu1OID_Message
       0310  _Menu2OID_Message
       0320  _Menu3OID_Message
       032E  _MenuSet_Message
       0339  _MenuSet1_Message
       0345  _ParamOIDS_Message
       0369  _ParamName_Message
       037B  _ParamManuName_Message
       0391  _Menu0OID_Message
       039F  _ParamProductName_Message
       03AA  _ParamWebsite_Message
       03C0  _ParameterWebsite_Message
       03D5  _ParameterProduct_Message
       03EA  _ParameterName_Message
       03FC  _ParameterManu_Message
       0412  _ParameterSoftware_Message
       042C  _Parameter2B_Message
       0483  _Parameter31_Message
       04B2  _Parameter32_Message
       058C  _Parameter33A_Message
       05F1  _Parameter33B_Message
       064B  _Parameter3C_Message
       066A  _Parameter3D_Message
       0698  _Parameter3E_Message
       06C3  _Parameter36_Message
       093C  __ctype
       0A3D  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   0A3D   0175 =    373. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0A3D  __idata_start
       0BB2  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0BB2   84E0 =  34016. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       05D9  __text_start
       05D9  __start
       05FB  _exit
       05FC  _wait
       0604  _port_init
       061D  _watchdog_init
       0622  _initialization
       063B  _DATA_INITIALIZATION
       0643  _INVERT_DATA
       064F  _MIRROR
       067B  _REFRESH_LEDS
       0763  _PROCESS_AUDIO_INFORMATION
       077A  _READ_DIP_SWITCHES
       0780  _DEBOUNCE_fs
       07DA  _main
       0992  _timer0_init
       09A0  _timer0_ovf_isr
       0A10  _timer1_init
       0A33  _timer1_ovf_isr
       0B2C  _can_rx_isr
       0DCA  _CANRX
       0EC3  _getMessageCrc
       0EF0  _getMessageCrc1
       0F1D  _CANreset
       1165  _CAN_setup
       1169  _CANinit
       1189  _MultiFrameMessageTransmission
       13D8  _MultiFrameMessageTransmission1
       15C3  _CANTX
       16C9  _CANTX_BUFFER_CHECK
       1723  _MOB_ERROR_CHECKER
       174A  _STANDBY_MODE
       1750  _ENABLE_MODE
       176F  _CAN_FUNCTIONS
       1794  _adc_init
       179F  _AD_CONVERTER_RESULT
       17D2  _AD_CONVERTER_SETUP
       17FF  _ADDRESS_TABLE
       18E3  _ALTERA_RESET
       18ED  _write_data
       18FE  _read_data
       190E  _read_data1
       191E  _read_data2
       192E  _ALTERA_read
       194A  _ALTERA_read_write
       1962  _ALTERA_read_write_data
       197E  _init_CS8416
       19AC  _CS8416_write_ALL
       19BD  _CS8416_write1
       19CC  _CS8416_write2
       19DB  _CS8416_write_data
       19EC  _CS8416_read1
       1A00  _CS8416_read2
       1A14  _CS8416_read_data
       1A24  _CS8416_READ_LOCK_ALL
       1A3B  _RESET_CS8416
       1A9B  _ALTERA_SORT
       1ACD  _ALTERA_write
       1B0E  _ALTERA_TRANSLATE_UART0
       1C9F  _PROCESS_AUDIO_FORMAT
       1CDF  _PARAMETER_UPDATE
       1E01  _DATA_SETUP
       20A5  _CAN_TX_TIMER
       2892  _DASHBOARD_RESPONSE_SETUP
       3EA7  _SAVE_INFORMATION_EEPROM
       3ECA  _RESTORE_INFORMATION_EEPROM
       3EF0  _MESSAGE_CREATOR_PARAMETER_24A
       4097  _MESSAGE_CREATOR_PARAMETER_22A
       4107  _MESSAGE_CREATOR_PARAMETER_22_RESPONSE
       4172  _MESSAGE_CREATOR_PARAMETER_2B
       42DD  _MESSAGE_CREATOR_PARAMETER_32
       4423  _RESET_DOLBY
       4468  _DOLBY_DECODER_STATUS
       4473  _RESET_COUNTER
       448D  _DOLBY_CAT552_AUDIO_ERROR_CHECK
       44DC  _readFlashBytes
       4502  _readFlashString
       4537  _copyConstString
       455C  _readSupplierName
       4583  _getSupplierName
       459C  _readHardwareType
       45B1  _getHardwareType
       45C2  _readProductType
       45E7  _getProductType
       4600  _readSerialNumber
       4615  _getSerialNumber
       462C  _readMibBaseOid
       4641  _getMibBaseOid
       4661  _readProductName
       467D  _getProductName
       4696  _getCardDescriptor
       46A6  _isSupportedUpgrade
       46B9  _setBaseProductInfo
       46FC  _eepromReadByte
       4703  __eepromWriteByte
       470B  _eepromWriteByte
       4719  push_arg4
       471B  push_arg2
       471E  div32u
       4720  mod32u
       4724  div32s
       4726  mod32s
       4752  long_div_prolog
       4765  long_div_epilog
       4775  tst_R16_R19
       477A  tst_R24_R27
       477F  neg_R24_R27
       4788  empy16s
       4798  pop_xgset003C
       479D  pop_xgsetF0FC
       47A8  push_xgsetF0FC
       47AA  push_xgset30FC
       47AC  push_xgset00FC
       47AE  push_xgset003C
       47B3  push_xgset300C
       47B8  pop_xgset300C
       47BD  push_xgsetF00C
       47C4  pop_xgsetF00C
       47CB  push_xgset303C
       47D2  pop_xgset303C
       47D9  push_xgsetF03C
       47E2  pop_xgsetF03C
       47EB  neg32
       47F4  lsl8
       47FA  asgnblk
       4812  _cmemcpyx
       481E  _cstrlen
       482B  _cstrncpy
       483F  _isprint
       4849  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0175 =    373. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  __data_start
       0100  _no_lock_counter
       0102  _audio_leds_on
       0103  _metadata_counter
       0105  _format_alternate
       0106  _mod_address
       0107  _slot_address
       0108  _pslot_address
       0109  _default_option
       010A  _fs_flag
       010B  _fs_counter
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
       01FD  _ad_result
       01FF  _ad_flag
       0200  _ad_counter
       0202  _counter
       0203  _pALTERA13
       0204  _lock_status
       0205  _lock_counter
       0207  _dip_switch_enabled
       0208  _reset_dialnorm
       0209  _reset_downmix
       020A  _group_sel1
       020B  _group_sel2
       020C  _cascade
       020D  _aes1_output
       020E  _aes2_output
       020F  _aes3_output
       0210  _aes4_output
       0211  _aes5_output
       0212  _aes6_output
       0213  _aes7_output
       0214  _aes8_output
       0215  _active
       0216  _external_secondary_audio
       0217  _ref_error
       0218  _parameter_change
       0219  _parameter_tx_complete
       021A  _parameter_refresh
       021B  _sdi_format
       021C  _aes1_lock
       021D  _aes2_lock
       021E  _aes3_lock
       021F  _aes4_lock
       0220  _aes5_lock
       0221  _aes6_lock
       0222  _aes7_lock
       0223  _aes8_lock
       0224  _paes1_lock
       0225  _paes2_lock
       0226  _paes3_lock
       0227  _paes4_lock
       0228  _paes5_lock
       0229  _paes6_lock
       022A  _paes7_lock
       022B  _paes8_lock
       022C  _psdi_format
       022D  _pgroup_sel1
       022E  _pgroup_sel2
       022F  _signal_status_change
       0230  _bypass4
       0231  _bypass3
       0232  _bypass2
       0233  _bypass1
       0234  _altera_aes4_input
       0235  _altera_aes3_input_MSB
       0236  _altera_aes3_input_LSB
       0237  _altera_aes2_input
       0238  _altera_aes1_input
       0239  _altera_audio_input
       023A  _altera_reference_input
       023B  _error_checker
       023D  _error_counter_constant
       023F  _AUDIO1
       0240  _AUDIO2
       0241  _compressed_set
       0242  _compressed_set2
       0243  _DD_located
       0244  _E_located
       0245  _board_revision
       0246  _create_message
       0247  _restore_start
       0248  _restart_sent
       0249  _dashboard_enabled
       024A  _ParamSoftwareRev_Message
       0253  _mode
       0254  _main_audio_sel
       0255  _reference_sel
       0256  _reset_552
       0257  _Dolby_card_installed
       0258  _Dolby_card_status
       0259  _dolby_counter
       025B  _pDolby_card_installed
       025C  _dialnorm_enable
       025D  _pdialnorm_enable
       025E  _dialnorm_settings
       025F  _prologic_disable
       0260  _downmix_type
       0261  _pdownmix_type
       0262  _reset_enable
       0263  _reset_counter
       0264  _cat_error_counter
       0265  _dolby_audio_cat_error
       0266  _dolby_audio_cat_error_counter
       0268  _dolby_error_check_complete
       0269  _dolby_audio_cat_not_error_counter
       026B  product.c:supplierName
       026D  product.c:productType
       026F  product.c:cardDescriptor
       0271  product.c:mibBaseOid
       0273  product.c:upgradesAllowed
       0274  product.c:ptabOk
       0275  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0275   0404 =   1028. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0275  __bss_start
       0275  _pfs
       0276  _fs
       0277  _pfs_flag
       0278  _pgpi2_status
       0279  _gpi2_status
       027A  _pgpi1_status
       027B  _gpi1_status
       027C  _gpi2_counter
       027D  _gpi2_release
       027E  _gpi2_pressed
       027F  _error0
       0280  _gpi2_active
       0281  _gpi1_active
       0282  _dip_switches
       0283  _MOb_buffer
       0364  _CANPAGE_temp
       0365  _dashboard_counter_buffer
       042D  _canbus_status_buffer
       043C  _message_test_buffer
       04A0  _ad_result_lower
       04A1  _ad_result_upper
       04A2  _ALTERA_BUFFER_in
       04A6  _ALTERA_BUFFER_out
       04AA  _ALTERA18
       04AB  _ALTERA17
       04AC  _ALTERA16
       04AD  _ALTERA15
       04AE  _ALTERA14
       04AF  _ALTERA13
       04B0  _ALTERA12
       04B1  _ALTERA11
       04B2  _ALTERA10
       04B3  _ALTERA9
       04B4  _ALTERA8
       04B5  _ALTERA7
       04B6  _ALTERA6
       04B7  _ALTERA5
       04B8  _ALTERA4
       04B9  _ALTERA3
       04BA  _ALTERA2
       04BB  _ALTERA1
       04BC  _Adata
       04BD  _Astatus
       04BE  _Aformat
       04BF  _save_settings
       04C0  _audio2
       04C1  _audio1
       04C2  _aes4_led
       04C3  _aes3_led
       04C4  _aes2_led
       04C5  _aes1_led
       04C6  _ParameterWebsite
       04CA  _ParamWebsite
       04CE  _ParameterName
       04D2  _ParamName
       04D6  _ParamManuName
       04DA  _ParamSoftwareRev
       04DE  _ParamBoardRev
       04E2  _ParamProductName
       04E6  _ParameterManu
       04EA  _ParameterSoftware
       04EE  _ParameterBoard
       04F2  _ParameterProduct
       04F6  _MenuName3
       04FA  _MenuName2
       04FE  _MenuName1
       0502  _MenuName0
       0506  _MenuName
       050A  _MenuSet2
       050E  _MenuSet1
       0512  _MenuSet
       0516  _Menu3OID
       051A  _Menu2OID
       051E  _Menu1OID
       0522  _Menu0OID
       0526  _ParamOIDS
       052A  _Parameter3E
       052E  _Parameter3D
       0532  _Parameter3C
       0536  _Parameter33B
       053A  _Parameter33A
       053E  _Parameter32
       0542  _Parameter31
       0546  _Parameter23B
       054A  _Parameter23A
       054E  _Parameter36
       0552  _Parameter2B
       0556  _descriptor_change2
       0557  _descriptor_change
       0558  _descriptor_change3
       0559  _menu_change
       055A  _Current_Message_Parameter
       055E  _Current_Message
       0662  _ad_result_lower_dashboard
       0663  _ad_result_upper_dashboard
       0664  _pmain_audio_sel
       0665  _pauto_swap
       0666  _auto_swap
       0667  _preference_sel
       0668  _pmode
       0669  product.c:ptabHeader
       0679  __bss_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   004C =     76. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\iccv7avr\lib\crtatmega.o	[ crtatmega.s ]
v100w.o	[ v100w.c ]
CAN.o	[ CAN.c ]
ADC.o	[ ADC.c ]
altera.o	[ altera.c ]
cs84xx.o	[ cs84xx.c ]
D6207A.o	[ D6207A.c ]
Dashboard.o	[ Dashboard.c ]
dolby.o	[ dolby.c ]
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

