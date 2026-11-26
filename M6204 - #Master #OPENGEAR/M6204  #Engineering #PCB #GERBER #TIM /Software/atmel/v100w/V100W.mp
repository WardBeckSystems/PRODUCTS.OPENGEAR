NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             lit   0094   0DB9 =   3513. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0094  _crcTable
       0094  __lit_start
       0294  _MenuName_Message
       02A2  _MenuName1_Message
       02B4  _MenuName0_Message
       02C4  _MenuName2_Message
       02D9  _MenuName3_Message
       02F0  _Menu0OID_Message
       02FE  _Menu1OID_Message
       0318  _Menu2OID_Message
       0344  _Menu4OID_Message
       034E  _Menu3OID_Message
       0356  _MenuSet_Message
       0361  _MenuSet1_Message
       036D  _ParamOIDS_Message
       0399  _ParamProductName_Message
       03A4  _ParamName_Message
       03CA  _ParamManuName_Message
       03E0  _ParamWebsite_Message
       03F6  _ParameterWebsite_Message
       040B  _ParameterProduct_Message
       0420  _ParameterName_Message
       0432  _ParameterManu_Message
       044C  _ParameterBoard_Message
       0463  _ParameterSoftware_Message
       047D  _Parameter24_Message
       04AE  _Parameter21_Message
       0502  _Parameter22_Message
       055B  _Parameter23_Message
       05B4  _Parameter25_Message
       060D  _Parameter26_Message
       0666  _Parameter27_Message
       06BF  _Parameter28_Message
       0718  _Parameter29_Message
       0771  _Parameter2A_Message
       07CA  _Parameter31_Message
       07FF  _Parameter32_Message
       0834  _Parameter33_Message
       08F5  _Parameter34_Message
       09B4  _Parameter35_Message
       0A73  _Parameter36_Message
       0B32  _Parameter37_Message
       0BF1  _Parameter38_Message
       0CB0  _Parameter39_Message
       0D6F  _Parameter3A_Message
       0E2E  _Parameter3C_Message
       0E4D  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   0E4D   0272 =    626. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0E4D  __idata_start
       10BF  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   10C0   AC18 =  44056. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0860  __start
       0860  __text_start
       0882  _exit
       0883  _wait
       088B  _port_init
       08A5  _watchdog_init
       08AA  _initialization
       08C3  _DATA_INITIALIZATION
       08D1  _INVERT_DATA
       08DD  _INVERT_INT_DATA
       08E8  _MIRROR
       0914  _REFRESH_LEDS
       0BDD  _PROCESS_AUDIO_INFORMATION
       0CDE  _AUDIO_SYNC_CHECK
       0D14  _SD_CLOCK_PHASE_CHECK
       0D9E  _ALTERA_SORT
       10D8  _main
       1232  _SD_RESET
       1266  _adc_init
       1271  _AD_CONVERTER_RESULT
       12A4  _AD_CONVERTER_SETUP
       12D1  _ADDRESS_TABLE
       13B5  _EEPROM_initialization
       13B9  _SAVE_DATA
       13CA  _READ_BOARD_ISSUE
       13DD  _ALTERA_RESET
       13E7  _write_data
       13F8  _ALTERA_read_write
       141E  _ALTERA_read_write_data
       143A  _init_CS8416
       1466  _CS8416_write_ALL
       1483  _CS8416_write1
       1492  _CS8416_write2
       14A1  _CS8416_write3
       14B0  _CS8416_write4
       14BF  _CS8416_write5
       14CE  _CS8416_write6
       14DD  _CS8416_write7
       14EC  _CS8416_write8
       14FB  _CS8416_write_data
       150C  _CS8416_read1
       1520  _CS8416_read2
       1534  _CS8416_read3
       1548  _CS8416_read4
       155C  _CS8416_read5
       1570  _CS8416_read6
       1584  _CS8416_read7
       1598  _CS8416_read8
       15AC  _CS8416_read_data
       15BC  _CS8416_READ_LOCK_ALL
       1608  _RESET_CS8416
       1668  _READ_GS1559_STATUS
       1696  _PROCESS_SDI_LOCK_STATUS
       16AE  _PROCESS_HD_SD_CONTROL
       16B6  _GS1559_WRITE
       16D6  _GS1559_READ
       16FA  _GS1559_READ_REGISTER
       1726  _GS1559_WRITE_REGISTER
       172E  _GS1531_WRITE
       174E  _GS1531_READ
       1772  _GS1531_READ_REGISTER
       1783  _timer0_init
       1791  _timer0_ovf_isr
       182B  _timer1_init
       184E  _timer1_ovf_isr
       1963  _can_rx_isr
       1C01  _CANRX
       1CFA  _getMessageCrc
       1D27  _getMessageCrc1
       1D54  _CANreset
       1F9C  _CANinit
       1FBD  _MultiFrameMessageTransmission
       220B  _MultiFrameMessageTransmission1
       23F5  _CANTX
       24FB  _CANTX_BUFFER_CHECK
       2555  _MOB_ERROR_CHECKER
       257C  _STANDBY_MODE
       2582  _ENABLE_MODE
       25A1  _CAN_FUNCTIONS
       25BC  _PARAMETER_UPDATE
       270B  _DATA_SETUP
       2AFD  _CAN_TX_TIMER
       2E37  _DASHBOARD_RESPONSE_SETUP
       545B  _MESSAGE_CREATOR_PARAMETER_24
       560D  _MESSAGE_CREATOR_PARAMETER_2F
       5672  _MESSAGE_CREATOR_PARAMETER_2F_RESPONSE
       57F9  _MESSAGE_CREATOR_PARAMETER_22
       585D  _MESSAGE_CREATOR_PARAMETER_22_RESPONSE
       59E3  _MESSAGE_CREATOR_PARAMETER_33
       5C86  _MESSAGE_CREATOR_PARAMETER_52
       5CF0  _MESSAGE_CREATOR_PARAMETER_52_RESPONSE
       5D5E  _strlen
       5D6A  push_arg4
       5D6C  push_arg2
       5D6F  asr16
       5D76  div32u
       5D78  mod32u
       5D7C  div32s
       5D7E  mod32s
       5DAA  long_div_prolog
       5DBD  long_div_epilog
       5DCD  tst_R16_R19
       5DD2  tst_R24_R27
       5DD7  neg_R24_R27
       5DE0  pop_xgsetF0FC
       5DEB  push_xgsetF0FC
       5DED  push_xgset30FC
       5DEF  push_xgset00FC
       5DF1  push_xgset003C
       5DF6  push_xgset300C
       5DFB  pop_xgset300C
       5E00  push_xgsetF00C
       5E07  pop_xgsetF00C
       5E0E  push_xgset303C
       5E15  pop_xgset303C
       5E1C  push_xgsetF03C
       5E25  pop_xgsetF03C
       5E2E  neg32
       5E37  lsr16
       5E3E  asgnblk
       5E56  _EEPROMread_extIO
       5E5D  _EEPROMwrite_extIO
       5E6C  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0272 =    626. bytes (rel,con,ram)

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
       0139  _board_revision
       013A  _ad_result
       013C  _ad_flag
       013D  _ad_counter
       013F  _counter
       0140  _data_sync_verified
       0141  _lock_status
       0142  _lock_counter
       0144  _destination_address
       0145  _message_type
       0146  _message_type_response
       0147  _length
       0148  _flags
       0149  _frame_count
       014A  _mob_temp
       014B  _allow_tx
       014C  _completed_CAN_tx
       014D  _command_response
       014E  _start_parameter_dump
       014F  _time_elasped
       0153  _timer_constant
       0157  _message_index
       0158  _MOB_test_buffer
       01BC  _MOB_test_index
       01BD  _MOB_read_buffer
       0221  _source_test_index
       0222  _canbus_status
       0223  _canbus_status_page_hold
       0224  _reboot_device
       0225  _pointer_index
       0226  _interrupt_counter
       0228  _dashboard_initializing
       0229  _tx_interrupt_counter
       022B  _can_data_rx
       022D  _dashboard_index
       022E  _MOB_error_counter
       0230  _dashboard_count
       0231  _MOB_buffer_free
       0232  _MOB_error
       0233  _create_message
       0234  _sdi_change
       0235  _emb_aes1_cha
       0236  _emb_aes2_cha
       0237  _emb_aes3_cha
       0238  _emb_aes4_cha
       0239  _emb_aes5_cha
       023A  _emb_aes6_cha
       023B  _emb_aes7_cha
       023C  _emb_aes8_cha
       023D  _emb_aes1_chb
       023E  _emb_aes2_chb
       023F  _emb_aes3_chb
       0240  _emb_aes4_chb
       0241  _emb_aes5_chb
       0242  _emb_aes6_chb
       0243  _emb_aes7_chb
       0244  _emb_aes8_chb
       0245  _number_of_groups
       0246  _parameter_change
       0247  _parameter_tx_complete
       0248  _parameter_refresh
       0249  _aes1_lock
       024A  _aes2_lock
       024B  _aes3_lock
       024C  _aes4_lock
       024D  _aes5_lock
       024E  _aes6_lock
       024F  _aes7_lock
       0250  _aes8_lock
       0251  _aes_lock1
       0252  _aes_lock2
       0253  _aes_lock3
       0254  _aes_lock4
       0255  _aes_lock5
       0256  _aes_lock6
       0257  _aes_lock7
       0258  _aes_lock8
       0259  _paes_lock1
       025A  _paes_lock2
       025B  _paes_lock3
       025C  _paes_lock4
       025D  _paes_lock5
       025E  _paes_lock6
       025F  _paes_lock7
       0260  _paes_lock8
       0261  _paes1_lock
       0262  _paes2_lock
       0263  _paes3_lock
       0264  _paes4_lock
       0265  _paes5_lock
       0266  _paes6_lock
       0267  _paes7_lock
       0268  _paes8_lock
       0269  _psdi_format
       026A  _pgroup_sel1
       026B  _pgroup_sel2
       026C  _signal_status_change
       026D  _line_number_MSB
       026E  _line_number_LSB
       026F  _ParamBoardRev_Message
       0279  _ParamSoftwareRev_Message
       0372  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0372   04C0 =   1216. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0372  _hd_group1_mux_detect
       0372  __bss_start
       0373  _pgpi2_status
       0374  _gpi2_status
       0375  _pgpi1_status
       0376  _gpi1_status
       0377  _gpi2_counter
       0378  _gpi2_release
       0379  _gpi2_pressed
       037A  _gpi2_active
       037B  _gpi1_active
       037C  _sd_fifo_full
       037D  _group1_mux_detect
       037E  _pgpi
       037F  _sd_audio_stable
       0380  _dip_switches
       0381  _reset_counter
       0383  _Emb_Astatus
       0385  _SD_Astatus_clock_phase
       0386  _Dolby_Astatus
       0387  _Audio_sync_flag
       0388  _aes4_chact
       0389  _aes3_chact
       038A  _aes2_chact
       038B  _aes1_chact
       038C  _ad_result_lower
       038D  _ad_result_upper
       038E  _altera_buffer_constant
       0390  _ALTERA_BUFFER_in
       03A0  _ALTERA_BUFFER_out
       03B0  _Adata
       03B1  _Astatus
       03B2  _Aformat
       03B3  _dvb_asi
       03B4  _lock31
       03B5  _gs1559_locked
       03B6  _gs1559_interlace_progressive
       03B7  _gs1559_video_standard
       03B8  _gs1531_video_standard
       03BA  _sdi_format
       03BB  _lock59
       03BC  _sd_hd
       03BD  _smpte
       03BE  _rc_byp
       03BF  _CANPAGE_temp
       03C0  _dashboard_counter_buffer
       0488  _canbus_status_buffer
       0497  _message_test_buffer
       04FB  _MOb_buffer
       05DC  _ParameterWebsite
       05E0  _ParamWebsite
       05E4  _ParameterName
       05E8  _ParamName
       05EC  _ParamManuName
       05F0  _ParamSoftwareRev
       05F4  _ParamBoardRev
       05F8  _ParamProductName
       05FC  _ParameterManu
       0600  _ParameterSoftware
       0604  _ParameterBoard
       0608  _ParameterProduct
       060C  _MenuName3
       0610  _MenuName2
       0614  _MenuName1
       0618  _MenuName0
       061C  _MenuName
       0620  _MenuSet2
       0624  _MenuSet1
       0628  _MenuSet
       062C  _Menu4OID
       0630  _Menu3OID
       0634  _Menu2OID
       0638  _Menu1OID
       063C  _Menu0OID
       0640  _ParamOIDS
       0644  _Parameter319
       0648  _Parameter318
       064C  _Parameter317
       0650  _Parameter316
       0654  _Parameter315
       0658  _Parameter314
       065C  _Parameter313
       0660  _Parameter312
       0664  _Parameter311
       0668  _Parameter310
       066C  _Parameter3C
       0670  _Parameter3B
       0674  _Parameter3A
       0678  _Parameter38
       067C  _Parameter39
       0680  _Parameter37
       0684  _Parameter36
       0688  _Parameter35
       068C  _Parameter34
       0690  _Parameter33
       0694  _Parameter32
       0698  _Parameter31
       069C  _Parameter214
       06A0  _Parameter213
       06A4  _Parameter212
       06A8  _Parameter211
       06AC  _Parameter210
       06B0  _Parameter2F
       06B4  _Parameter2E
       06B8  _Parameter2D
       06BC  _Parameter2C
       06C0  _Parameter2B
       06C4  _Parameter2A
       06C8  _Parameter29
       06CC  _Parameter28
       06D0  _Parameter27
       06D4  _Parameter26
       06D8  _Parameter25
       06DC  _Parameter24
       06E0  _Parameter23
       06E4  _Parameter22
       06E8  _Parameter21
       06EC  _Current_Message_Parameter
       06F0  _Current_Message
       07F4  _pframerate
       07F5  _pdolbye_config
       07F6  _framerate
       07F7  _dolbye_config
       07F8  _plock625
       07F9  _plock525
       07FA  _plock60_5994
       07FB  _plock720
       07FC  _plock1080
       07FD  _pframe_rate_60
       07FE  _pframe_rate_50
       07FF  _phd
       0800  _psd
       0801  _pvanc_detected
       0802  _vanc_detected
       0803  _lock60_5994
       0804  _lock625
       0805  _lock525
       0806  _lock720
       0807  _lock1080
       0808  _frame_rate_60
       0809  _frame_rate_50
       080A  _hd
       080B  _sd
       080C  _audio_group_detect
       080D  _pline_number_LSB
       080E  _pline_number_MSB
       080F  _emb_aes8_compressed
       0810  _emb_aes7_compressed
       0811  _emb_aes6_compressed
       0812  _emb_aes5_compressed
       0813  _emb_aes4_compressed
       0814  _emb_aes3_compressed
       0815  _emb_aes2_compressed
       0816  _emb_aes1_compressed
       0817  _emb_aes8_format
       0818  _emb_aes7_format
       0819  _emb_aes6_format
       081A  _emb_aes5_format
       081B  _emb_aes4_format
       081C  _emb_aes3_format
       081D  _emb_aes2_format
       081E  _emb_aes1_format
       081F  _aes8_format
       0820  _aes7_format
       0821  _aes6_format
       0822  _aes5_format
       0823  _aes4_format
       0824  _aes3_format
       0825  _aes2_format
       0826  _aes1_format
       0827  _save_settings
       0828  _audio2
       0829  _audio1
       082A  _aes8_compressed
       082B  _aes7_compressed
       082C  _aes6_compressed
       082D  _aes5_compressed
       082E  _aes4_compressed
       082F  _aes3_compressed
       0830  _aes2_compressed
       0831  _aes1_compressed
       0832  __bss_end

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

