NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             lit   0094   106B =   4203. bytes (rel,con,rom)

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
       10FF  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   10FF   0193 =    403. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       10FF  __idata_start
       1292  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   1292   F0CE =  61646. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0949  __start
       0949  __text_start
       096B  _exit
       096C  _wait
       0974  _port_init
       098E  _watchdog_init
       0993  _initialization
       09AC  _DATA_INITIALIZATION
       09BA  _INVERT_DATA
       09C6  _INVERT_INT_DATA
       09D1  _MIRROR
       09FD  _REFRESH_LEDS
       0CFC  _PROCESS_AUDIO_INFORMATION
       0E15  _AUDIO_SYNC_CHECK
       0E4B  _SD_CLOCK_PHASE_CHECK
       0ED5  _ALTERA_SORT
       138F  _main
       158A  _SD_RESET
       15CE  _READ_DIP_SWITCHES
       15D4  _PROCESS_DIP_SWITCHES
       1648  _adc_init
       1653  _AD_CONVERTER_RESULT
       1686  _AD_CONVERTER_SETUP
       16B3  _ADDRESS_TABLE
       1797  _ALTERA_RESET
       17A1  _write_data
       17B2  _ALTERA_read_write
       17D8  _ALTERA_read_write_data
       17F4  _init_CS8416
       1820  _CS8416_write_ALL
       183D  _CS8416_write1
       184C  _CS8416_write2
       185B  _CS8416_write3
       186A  _CS8416_write4
       1879  _CS8416_write5
       1888  _CS8416_write6
       1897  _CS8416_write7
       18A6  _CS8416_write8
       18B5  _CS8416_write_data
       18C6  _CS8416_read1
       18DA  _CS8416_read2
       18EE  _CS8416_read3
       1902  _CS8416_read4
       1916  _CS8416_read5
       192A  _CS8416_read6
       193E  _CS8416_read7
       1952  _CS8416_read8
       1966  _CS8416_read_data
       1976  _CS8416_READ_LOCK_ALL
       19C2  _RESET_CS8416
       1A22  _READ_GS1559_STATUS
       1A50  _PROCESS_SDI_LOCK_STATUS
       1A68  _PROCESS_HD_SD_CONTROL
       1A70  _GS1559_WRITE
       1A90  _GS1559_READ
       1AB4  _GS1559_READ_REGISTER
       1AE0  _GS1559_WRITE_REGISTER
       1AE8  _GS1531_WRITE
       1B08  _GS1531_READ
       1B2C  _GS1531_READ_REGISTER
       1B3D  _timer0_init
       1B4B  _timer0_ovf_isr
       1BE5  _timer1_init
       1C08  _timer1_ovf_isr
       1D0B  _can_rx_isr
       1FA9  _CANRX
       20A2  _getMessageCrc
       20CF  _getMessageCrc1
       20FC  _CANreset
       2344  _CANinit
       2365  _MultiFrameMessageTransmission
       25B2  _MultiFrameMessageTransmission1
       279B  _CANTX
       28A1  _CANTX_BUFFER_CHECK
       28FB  _MOB_ERROR_CHECKER
       2922  _STANDBY_MODE
       2928  _ENABLE_MODE
       2947  _CAN_FUNCTIONS
       296A  _PARAMETER_UPDATE
       2ABF  _DATA_SETUP
       2EB2  _CAN_TX_TIMER
       31DC  _DASHBOARD_RESPONSE_SETUP
       7165  _MESSAGE_CREATOR_PARAMETER_24
       741B  _MESSAGE_CREATOR_PARAMETER_25
       7586  _MESSAGE_CREATOR_PARAMETER_2F
       75EB  _MESSAGE_CREATOR_PARAMETER_2F_RESPONSE
       7750  _MESSAGE_CREATOR_PARAMETER_22
       77B4  _MESSAGE_CREATOR_PARAMETER_22_RESPONSE
       7918  _MESSAGE_CREATOR_PARAMETER_33
       7BC0  _MESSAGE_CREATOR_PARAMETER_43
       7DBB  _MESSAGE_CREATOR_PARAMETER_52
       7E25  _MESSAGE_CREATOR_PARAMETER_52_RESPONSE
       7EC7  _SAVE_INFORMATION_EEPROM
       7F3E  _RESTORE_INFORMATION_EEPROM
       7FBB  _MESSAGE_CREATOR_PARAMETER_54
       8025  _MESSAGE_CREATOR_PARAMETER_54_RESPONSE
       807B  _eepromReadByte
       8082  __eepromWriteByte
       808A  _eepromWriteByte
       8098  push_arg4
       809A  push_arg2
       809D  asr16
       80A4  div32u
       80A6  mod32u
       80AA  div32s
       80AC  mod32s
       80D8  long_div_prolog
       80EB  long_div_epilog
       80FB  tst_R16_R19
       8100  tst_R24_R27
       8105  neg_R24_R27
       810E  empy16s
       811E  pop_xgset003C
       8123  pop_xgsetF0FC
       812E  push_xgsetF0FC
       8130  push_xgset30FC
       8132  push_xgset00FC
       8134  push_xgset003C
       8139  push_xgset300C
       813E  pop_xgset300C
       8143  push_xgsetF000
       8148  pop_xgsetF000
       814D  push_xgsetF00C
       8154  pop_xgsetF00C
       815B  push_xgset303C
       8162  pop_xgset303C
       8169  push_xgsetF03C
       8172  pop_xgsetF03C
       817B  neg32
       8184  lsr16
       818B  asgnblk
       81A3  _cstrlen
       81B0  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0193 =    403. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  __data_start
       0100  _no_lock_counter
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
       0229  _upgrade_device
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
       023B  _restart_sent
       023C  _restore_start
       023D  _sdi_change
       023E  _auto_src
       0246  _emb_aes1_cha
       0247  _emb_aes2_cha
       0248  _emb_aes3_cha
       0249  _emb_aes4_cha
       024A  _emb_aes5_cha
       024B  _emb_aes6_cha
       024C  _emb_aes7_cha
       024D  _emb_aes8_cha
       024E  _emb_aes1_chb
       024F  _emb_aes2_chb
       0250  _emb_aes3_chb
       0251  _emb_aes4_chb
       0252  _emb_aes5_chb
       0253  _emb_aes6_chb
       0254  _emb_aes7_chb
       0255  _emb_aes8_chb
       0256  _number_of_groups
       0257  _parameter_change
       0258  _parameter_tx_complete
       0259  _parameter_refresh
       025A  _aes1_lock
       025B  _aes2_lock
       025C  _aes3_lock
       025D  _aes4_lock
       025E  _aes5_lock
       025F  _aes6_lock
       0260  _aes7_lock
       0261  _aes8_lock
       0262  _aes_lock1
       0263  _aes_lock2
       0264  _aes_lock3
       0265  _aes_lock4
       0266  _aes_lock5
       0267  _aes_lock6
       0268  _aes_lock7
       0269  _aes_lock8
       026A  _paes_lock1
       026B  _paes_lock2
       026C  _paes_lock3
       026D  _paes_lock4
       026E  _paes_lock5
       026F  _paes_lock6
       0270  _paes_lock7
       0271  _paes_lock8
       0272  _paes1_lock
       0273  _paes2_lock
       0274  _paes3_lock
       0275  _paes4_lock
       0276  _paes5_lock
       0277  _paes6_lock
       0278  _paes7_lock
       0279  _paes8_lock
       027A  _psdi_format
       027B  _pgroup_sel1
       027C  _pgroup_sel2
       027D  _signal_status_change
       027E  _line_number_MSB
       027F  _line_number_LSB
       0280  _ParamBoardRev_Message
       028A  _ParamSoftwareRev_Message
       0293  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0293   052A =   1322. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0293  __bss_start
       0293  _hd_group1_mux_detect
       0294  _pgpi2_status
       0295  _gpi2_status
       0296  _pgpi1_status
       0297  _gpi1_status
       0298  _gpi2_counter
       0299  _gpi2_release
       029A  _gpi2_pressed
       029B  _gpi2_active
       029C  _gpi1_active
       029D  _sd_fifo_full
       029E  _group1_mux_detect
       029F  _hd_audio_unstable_count
       02A0  _hd_audio_stable_count
       02A1  _pgpi
       02A2  _paudio_groups_enabled
       02A3  _sd_audio_stable
       02A4  _dip_switches
       02A5  _reset_counter
       02A7  _Emb_Astatus
       02A9  _SD_Astatus_clock_phase
       02AA  _Dolby_Astatus
       02AB  _Audio_sync_flag
       02AC  _aes8_chact
       02AD  _aes7_chact
       02AE  _aes6_chact
       02AF  _aes5_chact
       02B0  _aes4_chact
       02B1  _aes3_chact
       02B2  _aes2_chact
       02B3  _aes1_chact
       02B4  _ad_result_lower
       02B5  _ad_result_upper
       02B6  _altera_buffer_constant
       02B8  _ALTERA_BUFFER_in
       02C8  _ALTERA_BUFFER_out
       02D8  _Adata
       02D9  _Astatus
       02DA  _Aformat
       02DB  _dvb_asi
       02DC  _psmpte
       02DD  _lock31
       02DE  _gs1559_locked
       02DF  _gs1559_interlace_progressive
       02E0  _gs1559_video_standard
       02E1  _gs1531_video_standard
       02E3  _sdi_format
       02E4  _lock59
       02E5  _sd_hd
       02E6  _smpte
       02E7  _rc_byp
       02E8  _MOb_buffer
       03C9  _CANPAGE_temp
       03CA  _dashboard_counter_buffer
       0492  _canbus_status_buffer
       04A1  _message_test_buffer
       0505  _p24_value
       0525  _p24_string_length_entries
       0545  _message_counter
       0547  _p24_entries
       0567  _ParameterWebsite
       056B  _ParamWebsite
       056F  _ParameterName
       0573  _ParamName
       0577  _ParamManuName
       057B  _ParamSoftwareRev
       057F  _ParamBoardRev
       0583  _ParamProductName
       0587  _ParameterManu
       058B  _ParameterSoftware
       058F  _ParameterBoard
       0593  _ParameterProduct
       0597  _MenuName3
       059B  _MenuName2
       059F  _MenuName1
       05A3  _MenuName0
       05A7  _MenuName
       05AB  _MenuSet2
       05AF  _MenuSet1
       05B3  _MenuSet
       05B7  _Menu4OID
       05BB  _Menu3OID
       05BF  _Menu2OID
       05C3  _Menu1OID
       05C7  _Menu0OID
       05CB  _ParamOIDS
       05CF  _Parameter319
       05D3  _Parameter318
       05D7  _Parameter317
       05DB  _Parameter316
       05DF  _Parameter315
       05E3  _Parameter314
       05E7  _Parameter313
       05EB  _Parameter312
       05EF  _Parameter311
       05F3  _Parameter310
       05F7  _Parameter9C
       05FB  _Parameter9D
       05FF  _Parameter3A
       0603  _Parameter38
       0607  _Parameter39
       060B  _Parameter37
       060F  _Parameter36
       0613  _Parameter35
       0617  _Parameter34
       061B  _Parameter33
       061F  _Parameter32
       0623  _Parameter31
       0627  _Parameter214
       062B  _Parameter213
       062F  _Parameter212
       0633  _Parameter211
       0637  _Parameter210
       063B  _Parameter2F
       063F  _Parameter2E
       0643  _Parameter2D
       0647  _Parameter2C
       064B  _Parameter2B
       064F  _Parameter2A
       0653  _Parameter29
       0657  _Parameter28
       065B  _Parameter27
       065F  _Parameter26
       0663  _Parameter25
       0667  _Parameter24
       066B  _Parameter23
       066F  _Parameter22
       0673  _Parameter21
       0677  _Current_Message_Parameter
       067B  _Current_Message
       077F  _pframerate
       0780  _pdolbye_config
       0781  _framerate
       0782  _dolbye_config
       0783  _plock625
       0784  _plock525
       0785  _plock60_5994
       0786  _plock720
       0787  _plock1080
       0788  _pframe_rate_60
       0789  _pframe_rate_50
       078A  _phd
       078B  _psd
       078C  _pvanc_detected
       078D  _vanc_detected
       078E  _lock60_5994
       078F  _lock625
       0790  _lock525
       0791  _lock720
       0792  _lock1080
       0793  _frame_rate_60
       0794  _frame_rate_50
       0795  _hd
       0796  _sd
       0797  _audio_group_detect
       0798  _pline_number_LSB
       0799  _pline_number_MSB
       079A  _emb_aes8_compressed
       079B  _emb_aes7_compressed
       079C  _emb_aes6_compressed
       079D  _emb_aes5_compressed
       079E  _emb_aes4_compressed
       079F  _emb_aes3_compressed
       07A0  _emb_aes2_compressed
       07A1  _emb_aes1_compressed
       07A2  _emb_aes8_format
       07A3  _emb_aes7_format
       07A4  _emb_aes6_format
       07A5  _emb_aes5_format
       07A6  _emb_aes4_format
       07A7  _emb_aes3_format
       07A8  _emb_aes2_format
       07A9  _emb_aes1_format
       07AA  _aes8_format
       07AB  _aes7_format
       07AC  _aes6_format
       07AD  _aes5_format
       07AE  _aes4_format
       07AF  _aes3_format
       07B0  _aes2_format
       07B1  _aes1_format
       07B2  _save_settings
       07B3  _audio2
       07B4  _audio1
       07B5  _aes8_compressed
       07B6  _aes7_compressed
       07B7  _aes6_compressed
       07B8  _aes5_compressed
       07B9  _aes4_compressed
       07BA  _aes3_compressed
       07BB  _aes2_compressed
       07BC  _aes1_compressed
       07BD  __bss_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   004C =     76. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\iccv7avr\lib\crtatmega.o	[ crtatmega.s ]
v100w.o	[ v100w.c ]
M6204A.o	[ M6204A.c ]
ADC.o	[ ADC.c ]
altera.o	[ altera.c ]
cs84xx.o	[ cs84xx.c ]
gennum.o	[ gennum.c ]
CAN.o	[ CAN.c ]
Dashboard_b.o	[ Dashboard_b.c ]
eeprom.o	[ eeprom.c ]
<library>	[ asave.s, asr16.s, div32.s, emul16s.s, gpop2.s, gpop5.s, gpush.s, gpushx.s, gpushy.s, gpushz.s, gpusha.s ]
[ gpushb.s, lneg.s, lsr16.s, struct.s, cstrlen.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x30

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

