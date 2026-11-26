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
                           idata   0EC9   0376 =    886. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0EC9  __idata_start
       123F  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   1240   EB8C =  60300. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0920  __start
       0920  __text_start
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
       12EE  _main
       14E9  _SD_RESET
       152D  _READ_DIP_SWITCHES
       1533  _PROCESS_DIP_SWITCHES
       15A7  _adc_init
       15B2  _AD_CONVERTER_RESULT
       15E5  _AD_CONVERTER_SETUP
       1612  _ADDRESS_TABLE
       16F6  _EEPROM_initialization
       16FA  _SAVE_DATA
       170B  _READ_BOARD_ISSUE
       171E  _ALTERA_RESET
       1728  _write_data
       1739  _ALTERA_read_write
       175F  _ALTERA_read_write_data
       177B  _init_CS8416
       17A7  _CS8416_write_ALL
       17C4  _CS8416_write1
       17D3  _CS8416_write2
       17E2  _CS8416_write3
       17F1  _CS8416_write4
       1800  _CS8416_write5
       180F  _CS8416_write6
       181E  _CS8416_write7
       182D  _CS8416_write8
       183C  _CS8416_write_data
       184D  _CS8416_read1
       1861  _CS8416_read2
       1875  _CS8416_read3
       1889  _CS8416_read4
       189D  _CS8416_read5
       18B1  _CS8416_read6
       18C5  _CS8416_read7
       18D9  _CS8416_read8
       18ED  _CS8416_read_data
       18FD  _CS8416_READ_LOCK_ALL
       1949  _RESET_CS8416
       19A9  _READ_GS1559_STATUS
       19D7  _PROCESS_SDI_LOCK_STATUS
       19EF  _PROCESS_HD_SD_CONTROL
       19F7  _GS1559_WRITE
       1A17  _GS1559_READ
       1A3B  _GS1559_READ_REGISTER
       1A67  _GS1559_WRITE_REGISTER
       1A6F  _GS1531_WRITE
       1A8F  _GS1531_READ
       1AB3  _GS1531_READ_REGISTER
       1AC4  _timer0_init
       1AD2  _timer0_ovf_isr
       1B6C  _timer1_init
       1B8F  _timer1_ovf_isr
       1CA4  _can_rx_isr
       1F42  _CANRX
       203B  _getMessageCrc
       2068  _getMessageCrc1
       2095  _CANreset
       22DD  _CANinit
       22FE  _MultiFrameMessageTransmission
       254C  _MultiFrameMessageTransmission1
       2736  _CANTX
       283C  _CANTX_BUFFER_CHECK
       2896  _MOB_ERROR_CHECKER
       28BD  _STANDBY_MODE
       28C3  _ENABLE_MODE
       28E2  _CAN_FUNCTIONS
       28FD  _PARAMETER_UPDATE
       2A54  _DATA_SETUP
       2E47  _CAN_TX_TIMER
       3167  _DASHBOARD_RESPONSE_SETUP
       6FA2  _MESSAGE_CREATOR_PARAMETER_24
       7154  _MESSAGE_CREATOR_PARAMETER_25
       72BA  _MESSAGE_CREATOR_PARAMETER_2F
       731F  _MESSAGE_CREATOR_PARAMETER_2F_RESPONSE
       74A6  _MESSAGE_CREATOR_PARAMETER_22
       750A  _MESSAGE_CREATOR_PARAMETER_22_RESPONSE
       7690  _MESSAGE_CREATOR_PARAMETER_33
       7933  _MESSAGE_CREATOR_PARAMETER_43
       7B29  _MESSAGE_CREATOR_PARAMETER_52
       7B93  _MESSAGE_CREATOR_PARAMETER_52_RESPONSE
       7C35  _SAVE_INFORMATION_EEPROM
       7C9B  _RESTORE_INFORMATION_EEPROM
       7D18  _MESSAGE_CREATOR_PARAMETER_54
       7D82  _MESSAGE_CREATOR_PARAMETER_54_RESPONSE
       7DD8  _strlen
       7DE4  push_arg4
       7DE6  push_arg2
       7DE9  asr16
       7DF0  div32u
       7DF2  mod32u
       7DF6  div32s
       7DF8  mod32s
       7E24  long_div_prolog
       7E37  long_div_epilog
       7E47  tst_R16_R19
       7E4C  tst_R24_R27
       7E51  neg_R24_R27
       7E5A  pop_xgsetF0FC
       7E65  push_xgsetF0FC
       7E67  push_xgset30FC
       7E69  push_xgset00FC
       7E6B  push_xgset003C
       7E70  push_xgset300C
       7E75  pop_xgset300C
       7E7A  push_xgsetF00C
       7E81  pop_xgsetF00C
       7E88  push_xgset303C
       7E8F  pop_xgset303C
       7E96  push_xgsetF03C
       7E9F  pop_xgsetF03C
       7EA8  neg32
       7EB1  lsr16
       7EB8  asgnblk
       7ED0  _EEPROMread_extIO
       7ED7  _EEPROMwrite_extIO
       7EE6  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0376 =    886. bytes (rel,con,ram)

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
       013A  _hd_audio_stable
       013B  _hd_audio_stable_flag
       013C  _reset_active
       013D  _board_revision
       013E  _ad_result
       0140  _ad_flag
       0141  _ad_counter
       0143  _counter
       0144  _data_sync_verified
       0145  _lock_status
       0146  _lock_counter
       0148  _destination_address
       0149  _message_type
       014A  _message_type_response
       014B  _length
       014C  _flags
       014D  _frame_count
       014E  _mob_temp
       014F  _allow_tx
       0150  _completed_CAN_tx
       0151  _command_response
       0152  _start_parameter_dump
       0153  _time_elasped
       0157  _timer_constant
       015B  _message_index
       015C  _MOB_test_buffer
       01C0  _MOB_test_index
       01C1  _MOB_read_buffer
       0225  _source_test_index
       0226  _canbus_status
       0227  _canbus_status_page_hold
       0228  _reboot_device
       0229  _pointer_index
       022A  _interrupt_counter
       022C  _dashboard_initializing
       022D  _tx_interrupt_counter
       022F  _can_data_rx
       0231  _dashboard_index
       0232  _MOB_error_counter
       0234  _dashboard_count
       0235  _MOB_buffer_free
       0236  _MOB_error
       0237  _dashboard_enabled
       0238  _create_message
       0239  _swap
       023A  _sdi_change
       023B  _auto_src
       0243  _emb_aes1_cha
       0244  _emb_aes2_cha
       0245  _emb_aes3_cha
       0246  _emb_aes4_cha
       0247  _emb_aes5_cha
       0248  _emb_aes6_cha
       0249  _emb_aes7_cha
       024A  _emb_aes8_cha
       024B  _emb_aes1_chb
       024C  _emb_aes2_chb
       024D  _emb_aes3_chb
       024E  _emb_aes4_chb
       024F  _emb_aes5_chb
       0250  _emb_aes6_chb
       0251  _emb_aes7_chb
       0252  _emb_aes8_chb
       0253  _number_of_groups
       0254  _parameter_change
       0255  _parameter_tx_complete
       0256  _parameter_refresh
       0257  _aes1_lock
       0258  _aes2_lock
       0259  _aes3_lock
       025A  _aes4_lock
       025B  _aes5_lock
       025C  _aes6_lock
       025D  _aes7_lock
       025E  _aes8_lock
       025F  _aes_lock1
       0260  _aes_lock2
       0261  _aes_lock3
       0262  _aes_lock4
       0263  _aes_lock5
       0264  _aes_lock6
       0265  _aes_lock7
       0266  _aes_lock8
       0267  _paes_lock1
       0268  _paes_lock2
       0269  _paes_lock3
       026A  _paes_lock4
       026B  _paes_lock5
       026C  _paes_lock6
       026D  _paes_lock7
       026E  _paes_lock8
       026F  _paes1_lock
       0270  _paes2_lock
       0271  _paes3_lock
       0272  _paes4_lock
       0273  _paes5_lock
       0274  _paes6_lock
       0275  _paes7_lock
       0276  _paes8_lock
       0277  _psdi_format
       0278  _pgroup_sel1
       0279  _pgroup_sel2
       027A  _signal_status_change
       027B  _line_number_MSB
       027C  _line_number_LSB
       027D  _ParamBoardRev_Message
       0287  _ParamSoftwareRev_Message
       0476  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0476   04C8 =   1224. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0476  __bss_start
       0476  _hd_group1_mux_detect
       0477  _pgpi2_status
       0478  _gpi2_status
       0479  _pgpi1_status
       047A  _gpi1_status
       047B  _gpi2_counter
       047C  _gpi2_release
       047D  _gpi2_pressed
       047E  _gpi2_active
       047F  _gpi1_active
       0480  _sd_fifo_full
       0481  _group1_mux_detect
       0482  _hd_audio_unstable_count
       0483  _hd_audio_stable_count
       0484  _pgpi
       0485  _paudio_groups_enabled
       0486  _sd_audio_stable
       0487  _dip_switches
       0488  _reset_counter
       048A  _Emb_Astatus
       048C  _SD_Astatus_clock_phase
       048D  _Dolby_Astatus
       048E  _Audio_sync_flag
       048F  _aes8_chact
       0490  _aes7_chact
       0491  _aes6_chact
       0492  _aes5_chact
       0493  _aes4_chact
       0494  _aes3_chact
       0495  _aes2_chact
       0496  _aes1_chact
       0497  _ad_result_lower
       0498  _ad_result_upper
       0499  _altera_buffer_constant
       049B  _ALTERA_BUFFER_in
       04AB  _ALTERA_BUFFER_out
       04BB  _Adata
       04BC  _Astatus
       04BD  _Aformat
       04BE  _dvb_asi
       04BF  _psmpte
       04C0  _lock31
       04C1  _gs1559_locked
       04C2  _gs1559_interlace_progressive
       04C3  _gs1559_video_standard
       04C4  _gs1531_video_standard
       04C6  _sdi_format
       04C7  _lock59
       04C8  _sd_hd
       04C9  _smpte
       04CA  _rc_byp
       04CB  _CANPAGE_temp
       04CC  _dashboard_counter_buffer
       0594  _canbus_status_buffer
       05A3  _message_test_buffer
       0607  _MOb_buffer
       06E8  _ParameterWebsite
       06EC  _ParamWebsite
       06F0  _ParameterName
       06F4  _ParamName
       06F8  _ParamManuName
       06FC  _ParamSoftwareRev
       0700  _ParamBoardRev
       0704  _ParamProductName
       0708  _ParameterManu
       070C  _ParameterSoftware
       0710  _ParameterBoard
       0714  _ParameterProduct
       0718  _MenuName3
       071C  _MenuName2
       0720  _MenuName1
       0724  _MenuName0
       0728  _MenuName
       072C  _MenuSet2
       0730  _MenuSet1
       0734  _MenuSet
       0738  _Menu4OID
       073C  _Menu3OID
       0740  _Menu2OID
       0744  _Menu1OID
       0748  _Menu0OID
       074C  _ParamOIDS
       0750  _Parameter319
       0754  _Parameter318
       0758  _Parameter317
       075C  _Parameter316
       0760  _Parameter315
       0764  _Parameter314
       0768  _Parameter313
       076C  _Parameter312
       0770  _Parameter311
       0774  _Parameter310
       0778  _Parameter9C
       077C  _Parameter9D
       0780  _Parameter3A
       0784  _Parameter38
       0788  _Parameter39
       078C  _Parameter37
       0790  _Parameter36
       0794  _Parameter35
       0798  _Parameter34
       079C  _Parameter33
       07A0  _Parameter32
       07A4  _Parameter31
       07A8  _Parameter214
       07AC  _Parameter213
       07B0  _Parameter212
       07B4  _Parameter211
       07B8  _Parameter210
       07BC  _Parameter2F
       07C0  _Parameter2E
       07C4  _Parameter2D
       07C8  _Parameter2C
       07CC  _Parameter2B
       07D0  _Parameter2A
       07D4  _Parameter29
       07D8  _Parameter28
       07DC  _Parameter27
       07E0  _Parameter26
       07E4  _Parameter25
       07E8  _Parameter24
       07EC  _Parameter23
       07F0  _Parameter22
       07F4  _Parameter21
       07F8  _Current_Message_Parameter
       07FC  _Current_Message
       0900  _pframerate
       0901  _pdolbye_config
       0902  _framerate
       0903  _dolbye_config
       0904  _plock625
       0905  _plock525
       0906  _plock60_5994
       0907  _plock720
       0908  _plock1080
       0909  _pframe_rate_60
       090A  _pframe_rate_50
       090B  _phd
       090C  _psd
       090D  _pvanc_detected
       090E  _vanc_detected
       090F  _lock60_5994
       0910  _lock625
       0911  _lock525
       0912  _lock720
       0913  _lock1080
       0914  _frame_rate_60
       0915  _frame_rate_50
       0916  _hd
       0917  _sd
       0918  _audio_group_detect
       0919  _pline_number_LSB
       091A  _pline_number_MSB
       091B  _emb_aes8_compressed
       091C  _emb_aes7_compressed
       091D  _emb_aes6_compressed
       091E  _emb_aes5_compressed
       091F  _emb_aes4_compressed
       0920  _emb_aes3_compressed
       0921  _emb_aes2_compressed
       0922  _emb_aes1_compressed
       0923  _emb_aes8_format
       0924  _emb_aes7_format
       0925  _emb_aes6_format
       0926  _emb_aes5_format
       0927  _emb_aes4_format
       0928  _emb_aes3_format
       0929  _emb_aes2_format
       092A  _emb_aes1_format
       092B  _aes8_format
       092C  _aes7_format
       092D  _aes6_format
       092E  _aes5_format
       092F  _aes4_format
       0930  _aes3_format
       0931  _aes2_format
       0932  _aes1_format
       0933  _save_settings
       0934  _audio2
       0935  _audio1
       0936  _aes8_compressed
       0937  _aes7_compressed
       0938  _aes6_compressed
       0939  _aes5_compressed
       093A  _aes4_compressed
       093B  _aes3_compressed
       093C  _aes2_compressed
       093D  _aes1_compressed
       093E  __bss_end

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
[ lsr16.s, struct.s, eepromrm169.s, eepromwm169.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

