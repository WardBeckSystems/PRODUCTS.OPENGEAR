NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             lit   0094   0F6B =   3947. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0094  __lit_start
       0094  _MenuName_Message
       00A2  _MenuName1_Message
       00B4  _MenuName0_Message
       00C4  _MenuName2_Message
       00D9  _MenuName3_Message
       00F0  _Menu0OID_Message
       00FE  _Menu1OID_Message
       0116  _Menu2OID_Message
       012C  _Menu4OID_Message
       0136  _Menu3OID_Message
       013E  _MenuSet_Message
       0149  _MenuSet1_Message
       0155  _ParamOIDS_Message
       018B  _ParamProductName_Message
       0196  _ParamName_Message
       01BC  _ParamManuName_Message
       01D2  _ParamWebsite_Message
       01E8  _ParameterWebsite_Message
       01FD  _ParameterProduct_Message
       0212  _ParameterName_Message
       0224  _ParameterManu_Message
       023E  _ParameterBoard_Message
       0255  _ParameterSoftware_Message
       026F  _Parameter21_Message
       02A0  _Parameter24_Message
       02F4  _Parameter22_Message
       034D  _Parameter23_Message
       03A6  _Parameter25_Message
       03FF  _Parameter26_Message
       0458  _Parameter27_Message
       04B1  _Parameter28_Message
       050A  _Parameter29_Message
       0563  _Parameter2A_Message
       05BC  _Parameter31_Message
       05F1  _Parameter32_Message
       0626  _Parameter33_Message
       071F  _Parameter34_Message
       0816  _Parameter35_Message
       090D  _Parameter36_Message
       0A04  _Parameter37_Message
       0AFB  _Parameter38_Message
       0BF2  _Parameter39_Message
       0CE9  _Parameter3A_Message
       0DE0  _Parameter3C_Message
       0DFF  _crcTable
       0FFF  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   0FFF   0139 =    313. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0FFF  __idata_start
       1138  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   1138   7E0C =  32268. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       089C  __text_start
       089C  __start
       08BE  _exit
       08BF  _wait
       08C7  _port_init
       08E1  _watchdog_init
       08E6  _initialization
       08FF  _DATA_INITIALIZATION
       090D  _INVERT_DATA
       0919  _MIRROR
       0945  _REFRESH_LEDS
       0992  _PROCESS_AUDIO_INFORMATION
       09EB  _main
       0AAA  _PARAMETER_UPDATE
       0B62  _DATA_SETUP
       0F59  _CAN_TX_TIMER
       160F  _DASHBOARD_RESPONSE_SETUP
       33B7  _adc_init
       33C2  _AD_CONVERTER_RESULT
       33F5  _AD_CONVERTER_SETUP
       3422  _ADDRESS_TABLE
       3506  _EEPROM_initialization
       350A  _SAVE_DATA
       351B  _READ_BOARD_ISSUE
       352E  _ALTERA_RESET
       3538  _write_data
       3549  _read_data
       3559  _read_data1
       3569  _read_data2
       3579  _ALTERA_read_write
       3591  _ALTERA_read_write_data
       35AD  _init_CS8416
       35D9  _CS8416_write_ALL
       35F6  _CS8416_write1
       3605  _CS8416_write2
       3614  _CS8416_write3
       3623  _CS8416_write4
       3632  _CS8416_write5
       3641  _CS8416_write6
       3650  _CS8416_write7
       365F  _CS8416_write8
       366E  _CS8416_write_data
       367F  _CS8416_read1
       3693  _CS8416_read2
       36A7  _CS8416_read3
       36BB  _CS8416_read4
       36CF  _CS8416_read5
       36E3  _CS8416_read6
       36F7  _CS8416_read7
       370B  _CS8416_read8
       371F  _CS8416_read_data
       372F  _CS8416_READ_LOCK_ALL
       377B  _RESET_CS8416
       37DB  _READ_GS1559_STATUS
       3809  _PROCESS_SDI_LOCK_STATUS
       3825  _PROCESS_HD_SD_CONTROL
       382D  _GS1559_WRITE
       384D  _GS1559_READ
       3871  _GS1559_READ_REGISTER
       389D  _GS1559_WRITE_REGISTER
       38A5  _GS1531_WRITE
       38C5  _GS1531_READ
       38E9  _GS1531_READ_REGISTER
       38FA  _timer0_init
       3908  _timer0_ovf_isr
       3974  _timer1_init
       3997  _timer1_ovf_isr
       3A61  _can_rx_isr
       3CFF  _CANRX
       3DF8  _getMessageCrc
       3E25  _getMessageCrc1
       3E52  _CANreset
       409A  _CANinit
       40BA  _MultiFrameMessageTransmission
       4309  _MultiFrameMessageTransmission1
       44F4  _CANTX
       45FA  _CANTX_BUFFER_CHECK
       4654  _MOB_ERROR_CHECKER
       467B  _STANDBY_MODE
       4681  _ENABLE_MODE
       46A0  _CAN_FUNCTIONS
       46BB  asr16
       46C2  div32u
       46C4  mod32u
       46C8  div32s
       46CA  mod32s
       46F6  long_div_prolog
       4709  long_div_epilog
       4719  tst_R16_R19
       471E  tst_R24_R27
       4723  neg_R24_R27
       472C  push_xgset300C
       4731  pop_xgset300C
       4736  push_xgsetF00C
       473D  pop_xgsetF00C
       4744  push_xgset303C
       474B  pop_xgset303C
       4752  push_xgsetF03C
       475B  pop_xgsetF03C
       4764  neg32
       476D  lsr16
       4774  asgnblk
       478C  _EEPROMread_extIO
       4793  _EEPROMwrite_extIO
       47A2  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0139 =    313. bytes (rel,con,ram)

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
       0109  _Dolby_card_installed
       010A  _default_option
       010B  _ParamBoardRev_Message
       0115  _ParamSoftwareRev_Message
       011E  _group_sel1
       011F  _group_sel2
       0120  _cascade
       0121  _aes1_output
       0122  _aes2_output
       0123  _aes3_output
       0124  _aes4_output
       0125  _aes5_output
       0126  _aes6_output
       0127  _aes7_output
       0128  _aes8_output
       0129  _parameter_change
       012A  _parameter_tx_complete
       012B  _parameter_refresh
       012C  _aes1_lock
       012D  _aes2_lock
       012E  _aes3_lock
       012F  _aes4_lock
       0130  _aes5_lock
       0131  _aes6_lock
       0132  _aes7_lock
       0133  _aes8_lock
       0134  _paes1_lock
       0135  _paes2_lock
       0136  _paes3_lock
       0137  _paes4_lock
       0138  _paes5_lock
       0139  _paes6_lock
       013A  _paes7_lock
       013B  _paes8_lock
       013C  _psdi_format
       013D  _pgroup_sel1
       013E  _pgroup_sel2
       013F  _signal_status_change
       0140  _board_revision
       0141  _ad_result
       0143  _ad_flag
       0144  _ad_counter
       0146  _counter
       0147  _lock_status
       0148  _lock_counter
       014A  _destination_address
       014B  _message_type
       014C  _message_type_response
       014D  _length
       014E  _flags
       014F  _frame_count
       0150  _mob_temp
       0151  _allow_tx
       0152  _completed_CAN_tx
       0153  _command_response
       0154  _start_parameter_dump
       0155  _time_elasped
       0159  _timer_constant
       015D  _message_index
       015E  _MOB_test_buffer
       01C2  _MOB_test_index
       01C3  _MOB_read_buffer
       0227  _source_test_index
       0228  _canbus_status
       0229  _canbus_status_page_hold
       022A  _reboot_device
       022B  _pointer_index
       022C  _interrupt_counter
       022E  _dashboard_initializing
       022F  _tx_interrupt_counter
       0231  _can_data_rx
       0233  _dashboard_index
       0234  _MOB_error_counter
       0236  _dashboard_count
       0237  _MOB_buffer_free
       0238  _MOB_error
       0239  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0239   0357 =    855. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0239  _pgpi2_status
       0239  __bss_start
       023A  _gpi2_status
       023B  _pgpi1_status
       023C  _gpi1_status
       023D  _gpi2_counter
       023E  _gpi2_release
       023F  _gpi2_pressed
       0240  _error0
       0241  _gpi2_active
       0242  _gpi1_active
       0243  _ParameterWebsite
       0247  _ParamWebsite
       024B  _ParameterName
       024F  _ParamName
       0253  _ParamManuName
       0257  _ParamSoftwareRev
       025B  _ParamBoardRev
       025F  _ParamProductName
       0263  _ParameterManu
       0267  _ParameterSoftware
       026B  _ParameterBoard
       026F  _ParameterProduct
       0273  _MenuName3
       0277  _MenuName2
       027B  _MenuName1
       027F  _MenuName0
       0283  _MenuName
       0287  _MenuSet2
       028B  _MenuSet1
       028F  _MenuSet
       0293  _Menu4OID
       0297  _Menu3OID
       029B  _Menu2OID
       029F  _Menu1OID
       02A3  _Menu0OID
       02A7  _ParamOIDS
       02AB  _Parameter319
       02AF  _Parameter318
       02B3  _Parameter317
       02B7  _Parameter316
       02BB  _Parameter315
       02BF  _Parameter314
       02C3  _Parameter313
       02C7  _Parameter312
       02CB  _Parameter311
       02CF  _Parameter310
       02D3  _Parameter3C
       02D7  _Parameter3B
       02DB  _Parameter3A
       02DF  _Parameter38
       02E3  _Parameter39
       02E7  _Parameter37
       02EB  _Parameter36
       02EF  _Parameter35
       02F3  _Parameter34
       02F7  _Parameter33
       02FB  _Parameter32
       02FF  _Parameter31
       0303  _Parameter214
       0307  _Parameter213
       030B  _Parameter212
       030F  _Parameter211
       0313  _Parameter210
       0317  _Parameter2F
       031B  _Parameter2E
       031F  _Parameter2D
       0323  _Parameter2C
       0327  _Parameter2B
       032B  _Parameter2A
       032F  _Parameter29
       0333  _Parameter28
       0337  _Parameter27
       033B  _Parameter26
       033F  _Parameter25
       0343  _Parameter24
       0347  _Parameter23
       034B  _Parameter22
       034F  _Parameter21
       0353  _save_settings
       0354  _audio2
       0355  _audio1
       0356  _ad_result_lower
       0357  _ad_result_upper
       0358  _ALTERA_BUFFER_in
       035E  _ALTERA_BUFFER_out
       0364  _Adata
       0365  _Astatus
       0366  _Aformat
       0367  _dvb_asi
       0368  _lock31
       0369  _gs1559_locked
       036A  _gs1559_interlace_progressive
       036B  _gs1559_video_standard
       036C  _gs1531_video_standard
       036E  _lock59
       036F  _sdi_format
       0370  _sd_hd
       0371  _smpte
       0372  _rc_byp
       0373  _CANPAGE_temp
       0374  _dashboard_counter_buffer
       043C  _canbus_status_buffer
       044B  _message_test_buffer
       04AF  _MOb_buffer
       0590  __bss_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   004C =     76. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\iccv7avr\lib\crtatmega.o	[ crtatmega.s ]
v100w.o	[ v100w.c ]
M6204A.o	[ M6204A.c ]
ADC.o	[ ADC.c ]
Dashboard.o	[ Dashboard.c ]
eeprom.o	[ eeprom.c ]
altera.o	[ altera.c ]
cs84xx.o	[ cs84xx.c ]
gennum.o	[ gennum.c ]
CAN.o	[ CAN.c ]
<library>	[ asr16.s, div32.s, gpushx.s, gpushz.s, gpusha.s, gpushb.s, lneg.s, lsr16.s, struct.s, eepromrm169.s ]
[ eepromwm169.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

