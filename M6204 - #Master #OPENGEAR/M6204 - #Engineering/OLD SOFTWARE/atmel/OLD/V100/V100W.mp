NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             lit   0094   0DA1 =   3489. bytes (rel,con,rom)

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
       0118  _Menu2OID_Message
       012E  _Menu4OID_Message
       0138  _Menu3OID_Message
       0140  _MenuSet_Message
       014B  _MenuSet1_Message
       0157  _ParamOIDS_Message
       0181  _ParamProductName_Message
       018C  _ParamName_Message
       01B2  _ParamManuName_Message
       01C8  _ParamWebsite_Message
       01DE  _ParameterWebsite_Message
       01F3  _ParameterProduct_Message
       0208  _ParameterName_Message
       021A  _ParameterManu_Message
       0234  _ParameterBoard_Message
       024B  _ParameterSoftware_Message
       0265  _Parameter24_Message
       0296  _Parameter21_Message
       02EA  _Parameter22_Message
       0343  _Parameter23_Message
       039C  _Parameter25_Message
       03F5  _Parameter26_Message
       044E  _Parameter27_Message
       04A7  _Parameter28_Message
       0500  _Parameter29_Message
       0559  _Parameter2A_Message
       05B2  _Parameter31_Message
       05E7  _Parameter32_Message
       061C  _Parameter33_Message
       06DD  _Parameter34_Message
       079C  _Parameter35_Message
       085B  _Parameter36_Message
       091A  _Parameter37_Message
       09D9  _Parameter38_Message
       0A98  _Parameter39_Message
       0B57  _Parameter3A_Message
       0C16  _Parameter3C_Message
       0C35  _crcTable
       0E35  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   0E35   01DA =    474. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0E35  __idata_start
       100F  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   1010   7FB0 =  32688. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0808  __start
       0808  __text_start
       082A  _exit
       082B  _wait
       0833  _port_init
       084D  _watchdog_init
       0852  _initialization
       086B  _DATA_INITIALIZATION
       0879  _INVERT_DATA
       0885  _MIRROR
       08B1  _REFRESH_LEDS
       08FE  _PROCESS_AUDIO_INFORMATION
       0957  _main
       0A34  _adc_init
       0A3F  _AD_CONVERTER_RESULT
       0A72  _AD_CONVERTER_SETUP
       0A9F  _ADDRESS_TABLE
       0B83  _PARAMETER_UPDATE
       0C61  _DATA_SETUP
       1053  _CAN_TX_TIMER
       1282  _DASHBOARD_RESPONSE_SETUP
       2F50  _MESSAGE_CREATOR_PARAMETER_24
       3102  _MESSAGE_CREATOR_PARAMETER_2F
       3167  _MESSAGE_CREATOR_PARAMETER_2F_RESPONSE
       32EE  _MESSAGE_CREATOR_PARAMETER_22
       3352  _MESSAGE_CREATOR_PARAMETER_22_RESPONSE
       34D8  _EEPROM_initialization
       34DC  _SAVE_DATA
       34ED  _READ_BOARD_ISSUE
       3500  _ALTERA_RESET
       350A  _write_data
       351B  _read_data
       352B  _read_data1
       353B  _read_data2
       354B  _ALTERA_read_write
       3563  _ALTERA_read_write_data
       357F  _init_CS8416
       35AB  _CS8416_write_ALL
       35C8  _CS8416_write1
       35D7  _CS8416_write2
       35E6  _CS8416_write3
       35F5  _CS8416_write4
       3604  _CS8416_write5
       3613  _CS8416_write6
       3622  _CS8416_write7
       3631  _CS8416_write8
       3640  _CS8416_write_data
       3651  _CS8416_read1
       3665  _CS8416_read2
       3679  _CS8416_read3
       368D  _CS8416_read4
       36A1  _CS8416_read5
       36B5  _CS8416_read6
       36C9  _CS8416_read7
       36DD  _CS8416_read8
       36F1  _CS8416_read_data
       3701  _CS8416_READ_LOCK_ALL
       374D  _RESET_CS8416
       37AD  _READ_GS1559_STATUS
       37DB  _PROCESS_SDI_LOCK_STATUS
       37F7  _PROCESS_HD_SD_CONTROL
       37FF  _GS1559_WRITE
       381F  _GS1559_READ
       3843  _GS1559_READ_REGISTER
       386F  _GS1559_WRITE_REGISTER
       3877  _GS1531_WRITE
       3897  _GS1531_READ
       38BB  _GS1531_READ_REGISTER
       38CC  _timer0_init
       38DA  _timer0_ovf_isr
       3946  _timer1_init
       3969  _timer1_ovf_isr
       3A7E  _can_rx_isr
       3D1C  _CANRX
       3E15  _getMessageCrc
       3E42  _getMessageCrc1
       3E6F  _CANreset
       40B7  _CANinit
       40D8  _MultiFrameMessageTransmission
       4326  _MultiFrameMessageTransmission1
       4510  _CANTX
       4616  _CANTX_BUFFER_CHECK
       4670  _MOB_ERROR_CHECKER
       4697  _STANDBY_MODE
       469D  _ENABLE_MODE
       46BC  _CAN_FUNCTIONS
       46D7  _strlen
       46E3  asr16
       46EA  div32u
       46EC  mod32u
       46F0  div32s
       46F2  mod32s
       471E  long_div_prolog
       4731  long_div_epilog
       4741  tst_R16_R19
       4746  tst_R24_R27
       474B  neg_R24_R27
       4754  pop_xgsetF0FC
       475F  push_xgsetF0FC
       4761  push_xgset30FC
       4763  push_xgset00FC
       4765  push_xgset003C
       476A  push_xgset300C
       476F  pop_xgset300C
       4774  push_xgsetF00C
       477B  pop_xgsetF00C
       4782  push_xgset303C
       4789  pop_xgset303C
       4790  push_xgsetF03C
       4799  pop_xgsetF03C
       47A2  neg32
       47AB  lsr16
       47B2  asgnblk
       47CA  _EEPROMread_extIO
       47D1  _EEPROMwrite_extIO
       47E0  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   01DA =    474. bytes (rel,con,ram)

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
       0109  _Dolby_card_installed
       010A  _default_option
       010B  _group_sel1
       010C  _group_sel2
       010D  _cascade
       010E  _aes1_output
       010F  _aes2_output
       0110  _aes3_output
       0111  _aes4_output
       0112  _aes5_output
       0113  _aes6_output
       0114  _aes7_output
       0115  _aes8_output
       0116  _board_revision
       0117  _ad_result
       0119  _ad_flag
       011A  _ad_counter
       011C  _counter
       011D  _create_message
       011E  _parameter_change
       011F  _parameter_tx_complete
       0120  _parameter_refresh
       0121  _aes1_lock
       0122  _aes2_lock
       0123  _aes3_lock
       0124  _aes4_lock
       0125  _aes5_lock
       0126  _aes6_lock
       0127  _aes7_lock
       0128  _aes8_lock
       0129  _aes_lock1
       012A  _aes_lock2
       012B  _aes_lock3
       012C  _aes_lock4
       012D  _aes_lock5
       012E  _aes_lock6
       012F  _aes_lock7
       0130  _aes_lock8
       0131  _paes_lock1
       0132  _paes_lock2
       0133  _paes_lock3
       0134  _paes_lock4
       0135  _paes_lock5
       0136  _paes_lock6
       0137  _paes_lock7
       0138  _paes_lock8
       0139  _paes1_lock
       013A  _paes2_lock
       013B  _paes3_lock
       013C  _paes4_lock
       013D  _paes5_lock
       013E  _paes6_lock
       013F  _paes7_lock
       0140  _paes8_lock
       0141  _psdi_format
       0142  _pgroup_sel1
       0143  _pgroup_sel2
       0144  _signal_status_change
       0145  _ParamBoardRev_Message
       014F  _ParamSoftwareRev_Message
       01E8  _lock_status
       01E9  _lock_counter
       01EB  _destination_address
       01EC  _message_type
       01ED  _message_type_response
       01EE  _length
       01EF  _flags
       01F0  _frame_count
       01F1  _mob_temp
       01F2  _allow_tx
       01F3  _completed_CAN_tx
       01F4  _command_response
       01F5  _start_parameter_dump
       01F6  _time_elasped
       01FA  _timer_constant
       01FE  _message_index
       01FF  _MOB_test_buffer
       0263  _MOB_test_index
       0264  _MOB_read_buffer
       02C8  _source_test_index
       02C9  _canbus_status
       02CA  _canbus_status_page_hold
       02CB  _reboot_device
       02CC  _pointer_index
       02CD  _interrupt_counter
       02CF  _dashboard_initializing
       02D0  _tx_interrupt_counter
       02D2  _can_data_rx
       02D4  _dashboard_index
       02D5  _MOB_error_counter
       02D7  _dashboard_count
       02D8  _MOB_buffer_free
       02D9  _MOB_error
       02DA  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   02DA   0469 =   1129. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       02DA  _Emb_Astatus
       02DA  __bss_start
       02DC  _pgpi2_status
       02DD  _gpi2_status
       02DE  _pgpi1_status
       02DF  _gpi1_status
       02E0  _gpi2_counter
       02E1  _gpi2_release
       02E2  _gpi2_pressed
       02E3  _error0
       02E4  _gpi2_active
       02E5  _gpi1_active
       02E6  _ad_result_lower
       02E7  _ad_result_upper
       02E8  _ParameterWebsite
       02EC  _ParamWebsite
       02F0  _ParameterName
       02F4  _ParamName
       02F8  _ParamManuName
       02FC  _ParamSoftwareRev
       0300  _ParamBoardRev
       0304  _ParamProductName
       0308  _ParameterManu
       030C  _ParameterSoftware
       0310  _ParameterBoard
       0314  _ParameterProduct
       0318  _MenuName3
       031C  _MenuName2
       0320  _MenuName1
       0324  _MenuName0
       0328  _MenuName
       032C  _MenuSet2
       0330  _MenuSet1
       0334  _MenuSet
       0338  _Menu4OID
       033C  _Menu3OID
       0340  _Menu2OID
       0344  _Menu1OID
       0348  _Menu0OID
       034C  _ParamOIDS
       0350  _Parameter319
       0354  _Parameter318
       0358  _Parameter317
       035C  _Parameter316
       0360  _Parameter315
       0364  _Parameter314
       0368  _Parameter313
       036C  _Parameter312
       0370  _Parameter311
       0374  _Parameter310
       0378  _Parameter3C
       037C  _Parameter3B
       0380  _Parameter3A
       0384  _Parameter38
       0388  _Parameter39
       038C  _Parameter37
       0390  _Parameter36
       0394  _Parameter35
       0398  _Parameter34
       039C  _Parameter33
       03A0  _Parameter32
       03A4  _Parameter31
       03A8  _Parameter214
       03AC  _Parameter213
       03B0  _Parameter212
       03B4  _Parameter211
       03B8  _Parameter210
       03BC  _Parameter2F
       03C0  _Parameter2E
       03C4  _Parameter2D
       03C8  _Parameter2C
       03CC  _Parameter2B
       03D0  _Parameter2A
       03D4  _Parameter29
       03D8  _Parameter28
       03DC  _Parameter27
       03E0  _Parameter26
       03E4  _Parameter25
       03E8  _Parameter24
       03EC  _Parameter23
       03F0  _Parameter22
       03F4  _Parameter21
       03F8  _Current_Message_Parameter
       03FC  _Current_Message
       0500  _save_settings
       0501  _audio2
       0502  _audio1
       0503  _aes8_compressed
       0504  _aes7_compressed
       0505  _aes6_compressed
       0506  _aes5_compressed
       0507  _aes4_compressed
       0508  _aes3_compressed
       0509  _aes2_compressed
       050A  _aes1_compressed
       050B  _ALTERA_BUFFER_in
       0511  _ALTERA_BUFFER_out
       0517  _Adata
       0518  _Astatus
       0519  _Aformat
       051A  _dvb_asi
       051B  _lock31
       051C  _gs1559_locked
       051D  _gs1559_interlace_progressive
       051E  _gs1559_video_standard
       051F  _gs1531_video_standard
       0521  _sdi_format
       0522  _lock59
       0523  _sd_hd
       0524  _smpte
       0525  _rc_byp
       0526  _CANPAGE_temp
       0527  _dashboard_counter_buffer
       05EF  _canbus_status_buffer
       05FE  _message_test_buffer
       0662  _MOb_buffer
       0743  __bss_end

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
<library>	[ strlen.s, asr16.s, div32.s, gpop5.s, gpush.s, gpushx.s, gpushz.s, gpusha.s, gpushb.s, lneg.s, lsr16.s ]
[ struct.s, eepromrm169.s, eepromwm169.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

