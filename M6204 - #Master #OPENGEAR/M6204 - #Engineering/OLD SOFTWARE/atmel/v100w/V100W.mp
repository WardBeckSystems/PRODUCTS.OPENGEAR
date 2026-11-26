NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             lit   0094   0E35 =   3637. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0094  __lit_start
       0094  _crcTable
       0294  _MenuName_Message
       02A2  _MenuName1_Message
       02B4  _MenuName0_Message
       02C4  _MenuName2_Message
       02D9  _MenuName3_Message
       02F0  _Menu0OID_Message
       02FE  _Menu1OID_Message
       0318  _Menu2OID_Message
       0374  _Menu4OID_Message
       037E  _Menu3OID_Message
       0386  _MenuSet_Message
       0391  _MenuSet1_Message
       039D  _ParamOIDS_Message
       03EB  _ParamProductName_Message
       03F6  _ParamName_Message
       041C  _ParamManuName_Message
       0432  _ParamWebsite_Message
       0448  _ParameterWebsite_Message
       045D  _ParameterProduct_Message
       0472  _ParameterName_Message
       0484  _ParameterManu_Message
       049E  _ParameterBoard_Message
       04B5  _ParameterSoftware_Message
       04CF  _Parameter24_Message
       0500  _Parameter21_Message
       0554  _Parameter22_Message
       05AD  _Parameter23_Message
       0606  _Parameter25_Message
       065F  _Parameter26_Message
       06B8  _Parameter27_Message
       0711  _Parameter28_Message
       076A  _Parameter29_Message
       07C3  _Parameter2A_Message
       081C  _Parameter31_Message
       0851  _Parameter32_Message
       0886  _Parameter33_Message
       0947  _Parameter34_Message
       0A06  _Parameter35_Message
       0AC5  _Parameter36_Message
       0B84  _Parameter37_Message
       0C43  _Parameter38_Message
       0D02  _Parameter39_Message
       0DC1  _Parameter3A_Message
       0E80  _Parameter9C_Message
       0E9F  _Parameter9D_Message
       0EC9  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   0EC9   0377 =    887. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0EC9  __idata_start
       1240  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   1240   EC9A =  60570. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0920  __text_start
       0920  __start
       0942  _exit
       0943  _wait
       094B  _port_init
       0965  _watchdog_init
       096A  _initialization
       0983  _DATA_INITIALIZATION
       0991  _INVERT_DATA
       099D  _INVERT_INT_DATA
       09A8  _MIRROR
       09D4  _REFRESH_LEDS
       0CD3  _PROCESS_AUDIO_INFORMATION
       0DEC  _AUDIO_SYNC_CHECK
       0E22  _SD_CLOCK_PHASE_CHECK
       0EAC  _ALTERA_SORT
       1342  _main
       1543  _SD_RESET
       1596  _READ_DIP_SWITCHES
       159C  _PROCESS_DIP_SWITCHES
       1610  _adc_init
       161B  _AD_CONVERTER_RESULT
       164E  _AD_CONVERTER_SETUP
       167B  _ADDRESS_TABLE
       175F  _EEPROM_initialization
       1763  _SAVE_DATA
       1774  _READ_BOARD_ISSUE
       1787  _ALTERA_RESET
       1791  _write_data
       17A2  _ALTERA_read_write
       17C8  _ALTERA_read_write_data
       17E4  _init_CS8416
       1810  _CS8416_write_ALL
       182D  _CS8416_write1
       183C  _CS8416_write2
       184B  _CS8416_write3
       185A  _CS8416_write4
       1869  _CS8416_write5
       1878  _CS8416_write6
       1887  _CS8416_write7
       1896  _CS8416_write8
       18A5  _CS8416_write_data
       18B6  _CS8416_read1
       18CA  _CS8416_read2
       18DE  _CS8416_read3
       18F2  _CS8416_read4
       1906  _CS8416_read5
       191A  _CS8416_read6
       192E  _CS8416_read7
       1942  _CS8416_read8
       1956  _CS8416_read_data
       1966  _CS8416_READ_LOCK_ALL
       19B2  _RESET_CS8416
       1A12  _READ_GS1559_STATUS
       1A40  _PROCESS_SDI_LOCK_STATUS
       1A58  _PROCESS_HD_SD_CONTROL
       1A60  _GS1559_WRITE
       1A80  _GS1559_READ
       1AA4  _GS1559_READ_REGISTER
       1AD0  _GS1559_WRITE_REGISTER
       1AD8  _GS1531_WRITE
       1AF8  _GS1531_READ
       1B1C  _GS1531_READ_REGISTER
       1B2D  _timer0_init
       1B3B  _timer0_ovf_isr
       1BD5  _timer1_init
       1BF8  _timer1_ovf_isr
       1D0D  _can_rx_isr
       1FAB  _CANRX
       20A4  _getMessageCrc
       20D1  _getMessageCrc1
       20FE  _CANreset
       2346  _CANinit
       2367  _MultiFrameMessageTransmission
       25B5  _MultiFrameMessageTransmission1
       279F  _CANTX
       28A5  _CANTX_BUFFER_CHECK
       28FF  _MOB_ERROR_CHECKER
       2926  _STANDBY_MODE
       292C  _ENABLE_MODE
       294B  _CAN_FUNCTIONS
       2966  _PARAMETER_UPDATE
       2ABD  _DATA_SETUP
       2EB0  _CAN_TX_TIMER
       31D0  _DASHBOARD_RESPONSE_SETUP
       700B  _MESSAGE_CREATOR_PARAMETER_24
       71BD  _MESSAGE_CREATOR_PARAMETER_25
       7323  _MESSAGE_CREATOR_PARAMETER_2F
       7388  _MESSAGE_CREATOR_PARAMETER_2F_RESPONSE
       750F  _MESSAGE_CREATOR_PARAMETER_22
       7573  _MESSAGE_CREATOR_PARAMETER_22_RESPONSE
       76F9  _MESSAGE_CREATOR_PARAMETER_33
       799C  _MESSAGE_CREATOR_PARAMETER_43
       7B92  _MESSAGE_CREATOR_PARAMETER_52
       7BFC  _MESSAGE_CREATOR_PARAMETER_52_RESPONSE
       7C9E  _SAVE_INFORMATION_EEPROM
       7D04  _RESTORE_INFORMATION_EEPROM
       7D81  _MESSAGE_CREATOR_PARAMETER_54
       7DEB  _MESSAGE_CREATOR_PARAMETER_54_RESPONSE
       7E41  _strlen
       7E4D  push_arg4
       7E4F  push_arg2
       7E52  asr16
       7E59  div32u
       7E5B  mod32u
       7E5F  div32s
       7E61  mod32s
       7E8D  long_div_prolog
       7EA0  long_div_epilog
       7EB0  tst_R16_R19
       7EB5  tst_R24_R27
       7EBA  neg_R24_R27
       7EC3  pop_xgsetF0FC
       7ECE  push_xgsetF0FC
       7ED0  push_xgset30FC
       7ED2  push_xgset00FC
       7ED4  push_xgset003C
       7ED9  push_xgset300C
       7EDE  pop_xgset300C
       7EE3  push_xgsetF00C
       7EEA  pop_xgsetF00C
       7EF1  push_xgset303C
       7EF8  pop_xgset303C
       7EFF  push_xgsetF03C
       7F08  pop_xgsetF03C
       7F11  neg32
       7F1A  lsr16
       7F21  asgnblk
       7F39  __HWStackBottom
       7F3E  __StackCheck
       7F54  __StackOverflowed
       7F57  _EEPROMread_extIO
       7F5E  _EEPROMwrite_extIO
       7F6D  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0377 =    887. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  _no_lock_counter
       0100  __data_start
       0102  _audio_leds_on
       0103  _metadata_counter
       0105  _format_alternate
       0106  _emb_aes1
       0107  _emb_aes2
       0108  _emb_aes3
       0109  _emb_aes4
       010A  _emb_aes5
       010B  _emb_aes6
       010C  _emb_aes7
       010D  _emb_aes8
       010E  _mod_address
       010F  _slot_address
       0110  _pslot_address
       0111  _Dolby_card_installed
       0112  _count
       0113  _default_option
       0114  _group_sel1
       0115  _group_sel2
       0116  _cascade
       0117  _aes1_output
       0118  _aes2_output
       0119  _aes3_output
       011A  _aes4_output
       011B  _aes5_output
       011C  _aes6_output
       011D  _aes7_output
       011E  _aes8_output
       011F  _SD_ch1_sample_count
       0120  _SD_ch2_sample_count
       0121  _SD_ch3_sample_count
       0122  _SD_ch4_sample_count
       0123  _audio_sync_error_checker
       0125  _audio_sync_error_counter_constant
       0127  _error1
       0128  _sd_clock_phase_error_checker
       012A  _sd_clock_phase_error_counter_constant
       012C  _error2
       012D  _reset_enable
       012E  _error_checker
       0130  _error_counter_constant
       0132  _error0
       0133  _sd_reset_only
       0134  _dip_switch_enabled
       0135  _sd_audio_stable_counter
       0136  _audio_groups_enabled
       0137  _gpi
       0138  _sdi_no_lock_occurred
       0139  _hd_audio_counter
       013B  _hd_audio_stable
       013C  _hd_audio_stable_flag
       013D  _reset_active
       013E  _board_revision
       013F  _ad_result
       0141  _ad_flag
       0142  _ad_counter
       0144  _counter
       0145  _data_sync_verified
       0146  _lock_status
       0147  _lock_counter
       0149  _destination_address
       014A  _message_type
       014B  _message_type_response
       014C  _length
       014D  _flags
       014E  _frame_count
       014F  _mob_temp
       0150  _allow_tx
       0151  _completed_CAN_tx
       0152  _command_response
       0153  _start_parameter_dump
       0154  _time_elasped
       0158  _timer_constant
       015C  _message_index
       015D  _MOB_test_buffer
       01C1  _MOB_test_index
       01C2  _MOB_read_buffer
       0226  _source_test_index
       0227  _canbus_status
       0228  _canbus_status_page_hold
       0229  _reboot_device
       022A  _pointer_index
       022B  _interrupt_counter
       022D  _dashboard_initializing
       022E  _tx_interrupt_counter
       0230  _can_data_rx
       0232  _dashboard_index
       0233  _MOB_error_counter
       0235  _dashboard_count
       0236  _MOB_buffer_free
       0237  _MOB_error
       0238  _dashboard_enabled
       0239  _create_message
       023A  _swap
       023B  _sdi_change
       023C  _auto_src
       0244  _emb_aes1_cha
       0245  _emb_aes2_cha
       0246  _emb_aes3_cha
       0247  _emb_aes4_cha
       0248  _emb_aes5_cha
       0249  _emb_aes6_cha
       024A  _emb_aes7_cha
       024B  _emb_aes8_cha
       024C  _emb_aes1_chb
       024D  _emb_aes2_chb
       024E  _emb_aes3_chb
       024F  _emb_aes4_chb
       0250  _emb_aes5_chb
       0251  _emb_aes6_chb
       0252  _emb_aes7_chb
       0253  _emb_aes8_chb
       0254  _number_of_groups
       0255  _parameter_change
       0256  _parameter_tx_complete
       0257  _parameter_refresh
       0258  _aes1_lock
       0259  _aes2_lock
       025A  _aes3_lock
       025B  _aes4_lock
       025C  _aes5_lock
       025D  _aes6_lock
       025E  _aes7_lock
       025F  _aes8_lock
       0260  _aes_lock1
       0261  _aes_lock2
       0262  _aes_lock3
       0263  _aes_lock4
       0264  _aes_lock5
       0265  _aes_lock6
       0266  _aes_lock7
       0267  _aes_lock8
       0268  _paes_lock1
       0269  _paes_lock2
       026A  _paes_lock3
       026B  _paes_lock4
       026C  _paes_lock5
       026D  _paes_lock6
       026E  _paes_lock7
       026F  _paes_lock8
       0270  _paes1_lock
       0271  _paes2_lock
       0272  _paes3_lock
       0273  _paes4_lock
       0274  _paes5_lock
       0275  _paes6_lock
       0276  _paes7_lock
       0277  _paes8_lock
       0278  _psdi_format
       0279  _pgroup_sel1
       027A  _pgroup_sel2
       027B  _signal_status_change
       027C  _line_number_MSB
       027D  _line_number_LSB
       027E  _ParamBoardRev_Message
       0288  _ParamSoftwareRev_Message
       0477  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0477   04CA =   1226. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0477  __bss_start
       0477  _hd_group1_mux_detect
       0478  _pgpi2_status
       0479  _gpi2_status
       047A  _pgpi1_status
       047B  _gpi1_status
       047C  _gpi2_counter
       047D  _gpi2_release
       047E  _gpi2_pressed
       047F  _gpi2_active
       0480  _gpi1_active
       0481  _sd_fifo_full
       0482  _group1_mux_detect
       0483  _hd_audio_unstable_count
       0485  _hd_audio_stable_count
       0487  _pgpi
       0488  _paudio_groups_enabled
       0489  _sd_audio_stable
       048A  _dip_switches
       048B  _reset_counter
       048D  _Emb_Astatus
       048F  _SD_Astatus_clock_phase
       0490  _Dolby_Astatus
       0491  _Audio_sync_flag
       0492  _aes8_chact
       0493  _aes7_chact
       0494  _aes6_chact
       0495  _aes5_chact
       0496  _aes4_chact
       0497  _aes3_chact
       0498  _aes2_chact
       0499  _aes1_chact
       049A  _ad_result_lower
       049B  _ad_result_upper
       049C  _altera_buffer_constant
       049E  _ALTERA_BUFFER_in
       04AE  _ALTERA_BUFFER_out
       04BE  _Adata
       04BF  _Astatus
       04C0  _Aformat
       04C1  _dvb_asi
       04C2  _psmpte
       04C3  _lock31
       04C4  _gs1559_locked
       04C5  _gs1559_interlace_progressive
       04C6  _gs1559_video_standard
       04C7  _gs1531_video_standard
       04C9  _sdi_format
       04CA  _lock59
       04CB  _sd_hd
       04CC  _smpte
       04CD  _rc_byp
       04CE  _CANPAGE_temp
       04CF  _dashboard_counter_buffer
       0597  _canbus_status_buffer
       05A6  _message_test_buffer
       060A  _MOb_buffer
       06EB  _ParameterWebsite
       06EF  _ParamWebsite
       06F3  _ParameterName
       06F7  _ParamName
       06FB  _ParamManuName
       06FF  _ParamSoftwareRev
       0703  _ParamBoardRev
       0707  _ParamProductName
       070B  _ParameterManu
       070F  _ParameterSoftware
       0713  _ParameterBoard
       0717  _ParameterProduct
       071B  _MenuName3
       071F  _MenuName2
       0723  _MenuName1
       0727  _MenuName0
       072B  _MenuName
       072F  _MenuSet2
       0733  _MenuSet1
       0737  _MenuSet
       073B  _Menu4OID
       073F  _Menu3OID
       0743  _Menu2OID
       0747  _Menu1OID
       074B  _Menu0OID
       074F  _ParamOIDS
       0753  _Parameter319
       0757  _Parameter318
       075B  _Parameter317
       075F  _Parameter316
       0763  _Parameter315
       0767  _Parameter314
       076B  _Parameter313
       076F  _Parameter312
       0773  _Parameter311
       0777  _Parameter310
       077B  _Parameter9C
       077F  _Parameter9D
       0783  _Parameter3A
       0787  _Parameter38
       078B  _Parameter39
       078F  _Parameter37
       0793  _Parameter36
       0797  _Parameter35
       079B  _Parameter34
       079F  _Parameter33
       07A3  _Parameter32
       07A7  _Parameter31
       07AB  _Parameter214
       07AF  _Parameter213
       07B3  _Parameter212
       07B7  _Parameter211
       07BB  _Parameter210
       07BF  _Parameter2F
       07C3  _Parameter2E
       07C7  _Parameter2D
       07CB  _Parameter2C
       07CF  _Parameter2B
       07D3  _Parameter2A
       07D7  _Parameter29
       07DB  _Parameter28
       07DF  _Parameter27
       07E3  _Parameter26
       07E7  _Parameter25
       07EB  _Parameter24
       07EF  _Parameter23
       07F3  _Parameter22
       07F7  _Parameter21
       07FB  _Current_Message_Parameter
       07FF  _Current_Message
       0903  _pframerate
       0904  _pdolbye_config
       0905  _framerate
       0906  _dolbye_config
       0907  _plock625
       0908  _plock525
       0909  _plock60_5994
       090A  _plock720
       090B  _plock1080
       090C  _pframe_rate_60
       090D  _pframe_rate_50
       090E  _phd
       090F  _psd
       0910  _pvanc_detected
       0911  _vanc_detected
       0912  _lock60_5994
       0913  _lock625
       0914  _lock525
       0915  _lock720
       0916  _lock1080
       0917  _frame_rate_60
       0918  _frame_rate_50
       0919  _hd
       091A  _sd
       091B  _audio_group_detect
       091C  _pline_number_LSB
       091D  _pline_number_MSB
       091E  _emb_aes8_compressed
       091F  _emb_aes7_compressed
       0920  _emb_aes6_compressed
       0921  _emb_aes5_compressed
       0922  _emb_aes4_compressed
       0923  _emb_aes3_compressed
       0924  _emb_aes2_compressed
       0925  _emb_aes1_compressed
       0926  _emb_aes8_format
       0927  _emb_aes7_format
       0928  _emb_aes6_format
       0929  _emb_aes5_format
       092A  _emb_aes4_format
       092B  _emb_aes3_format
       092C  _emb_aes2_format
       092D  _emb_aes1_format
       092E  _aes8_format
       092F  _aes7_format
       0930  _aes6_format
       0931  _aes5_format
       0932  _aes4_format
       0933  _aes3_format
       0934  _aes2_format
       0935  _aes1_format
       0936  _save_settings
       0937  _audio2
       0938  _audio1
       0939  _aes8_compressed
       093A  _aes7_compressed
       093B  _aes6_compressed
       093C  _aes5_compressed
       093D  _aes4_compressed
       093E  _aes3_compressed
       093F  _aes2_compressed
       0940  _aes1_compressed
       0941  __bss_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   004C =     76. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\iccv7avr\lib\crtatmega.o	[ crtatmega.s ]
v100w.o	[ v100w.c ]
M6204A.o	[ M6204A.c ]
ADC.o	[ ADC.c ]
eeprom.o	[ eeprom.c ]
altera.o	[ altera.c ]
cs84xx.o	[ cs84xx.c ]
gennum.o	[ gennum.c ]
CAN.o	[ CAN.c ]
Dashboard_b.o	[ Dashboard_b.c ]
<library>	[ strlen.s, asave.s, asr16.s, div32.s, gpop5.s, gpush.s, gpushx.s, gpushz.s, gpusha.s, gpushb.s, lneg.s ]
[ lsr16.s, struct.s, hwstack.s, stackcheck.s, stackovf.s, eepromrm169.s, eepromwm169.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

