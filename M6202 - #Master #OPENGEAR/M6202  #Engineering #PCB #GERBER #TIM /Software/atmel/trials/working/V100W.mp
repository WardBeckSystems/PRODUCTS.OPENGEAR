NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             lit   0094   0200 =    512. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0094  __lit_start
       0094  _crcTable
       0294  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   0294   036A =    874. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0294  __idata_start
       05FE  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   05FE   4762 =  18274. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       02FF  __start
       02FF  __text_start
       031F  _exit
       0320  _wait
       0328  _port_init
       0340  _watchdog_init
       0345  _initialization
       035E  _DATA_INITIALIZATION
       036C  _INVERT_DATA
       0378  _MIRROR
       03A6  _NO_LOCK_CHIRP
       03D0  _METADATA_CHIRP
       03F4  _REFRESH_LEDS
       057B  _main
       0688  _adc_init
       0693  _AD_CONVERTER_RESULT
       06BC  _AD_CONVERTER_SETUP
       06F0  _ADDRESS_TABLE
       07D6  _write_data
       07E9  _read_data
       07F9  _read_data1
       0809  _read_data2
       0819  _EEPROM_initialization
       081D  _SAVE_DATA
       082D  _READ_BOARD_ISSUE
       083F  _can_rx_isr
       0940  _CANRX
       0A16  _getMessageCrc
       0A48  _CANreset
       0C4E  _CANinit
       0C6D  _MultiFrameMessageTransmission
       0D78  _CANTX
       0E4B  _CANTX_BUFFER_CHECK
       0E5E  _CAN_FUNCTIONS
       0E6B  _DOLBY_INITIALIZATION
       0E7E  _ALTERA_RESET
       0E8B  _ALTERA_write
       0F08  _ALTERA_read
       0F6E  _READ_GS1560_STATUS
       0F7F  _PROCESS_SDI_LOCK_STATUS
       0FA6  _PROCESS_HD_SD_CONTROL
       0FB0  _ALTERA_IN_NORMAL_OPERATION
       0FB2  _ALTERA_IN_RESET
       0FB4  _CD_DETECTED_ALTERA_IN_NORMAL_OPERATION
       0FB6  _CD_NOT_DETECTED_ALTERA_IN_RESET
       0FB8  _RESET_VECTOR_init
       0FBC  _TRANSLATE_RESET_VECTOR
       0FF0  _TRANSLATE_RESET_VECTOR1
       1024  _CONFIGURE_ALTERA
       102B  _PROCESS_RESET_VECTOR
       1032  _ALIGNMENT_CHECK
       103E  _PROCESS_ALIGNMENT_CHECK
       107A  _PROCESS_ALIGNMENT_CHECK2
       10B6  _PROCESS_SAMPLE12_COMPARE
       10F7  _PROCESS_SAMPLE34_COMPARE
       1138  _PROCESS_SAMPLE56_COMPARE
       1179  _PROCESS_SAMPLE78_COMPARE
       11BA  _PROCESS_GROUP_COMPARE1
       11CA  _PROCESS_GROUP_COMPARE2
       11DA  _PROCESS_HD_SD_COMPARE
       11F0  _Audio1_Detect
       1211  _PROCESS_AUDIO1_DETECT
       1216  _Audio2_Detect
       1237  _PROCESS_AUDIO2_DETECT
       123C  _Audio3_Detect
       125D  _PROCESS_AUDIO3_DETECT
       1262  _Audio4_Detect
       1283  _PROCESS_AUDIO4_DETECT
       1288  _COMPARE_AUDIO1_AUDIO2
       12A7  _COMPARE_AUDIO3_AUDIO4
       12C6  _COMPARE_AUDIO5_AUDIO6
       12E5  _COMPARE_AUDIO7_AUDIO8
       1304  _PROCESS_AUDIO_INFORMATION
       1378  _SAMPLE_COUNT
       1383  _SAMPLE_COMPARE
       1397  _TRANSLATE_INPUT
       13AD  _DEBOUNCE_INPUT
       13CA  _TRANSLATE_ERROR2
       13E9  _DEBOUNCE_ERROR2
       1406  _TRANSLATE_ERROR3
       1425  _DEBOUNCE_ERROR3
       1442  _TRANSLATE_ERROR4
       1461  _DEBOUNCE_ERROR4
       147E  _TRANSLATE_ERROR2_2
       149D  _DEBOUNCE_ERROR2_2
       14BA  _TRANSLATE_ERROR2_3
       14D9  _DEBOUNCE_ERROR2_3
       14F6  _TRANSLATE_ERROR2_4
       1515  _DEBOUNCE_ERROR2_4
       1532  _PROCESS_DIP_SWITCHES
       15A3  _PROCESS_AUDIO_FORMAT
       162C  _PARAMETER_UPDATE
       16E7  _DATA_SETUP
       1956  _CAN_TX_TIMER
       1BBD  _DASHBOARD_RESPONSE_SETUP
       25E9  empy16s
       25F9  pop_xgset003C
       25FE  pop_xgset30FC
       2607  pop_xgsetF0FC
       2612  push_xgsetF0FC
       2614  push_xgset30FC
       2616  push_xgset00FC
       2618  push_xgset003C
       261D  push_xgset300C
       2622  pop_xgset300C
       2627  push_xgsetF000
       262C  pop_xgsetF000
       2631  push_xgsetF00C
       2638  pop_xgsetF00C
       263F  push_xgset303C
       2646  pop_xgset303C
       264D  push_lset
       2664  pop_lset
       267B  lsl16
       2682  asgnblk
       269A  _EEPROMread_extIO
       269F  _EEPROMwrite_extIO
       26B0  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   036A =    874. bytes (rel,con,ram)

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
       0109  _ad_result
       010B  _ad_flag
       010C  _ad_counter
       010E  _counter
       010F  _allow_tx
       0110  _command_response
       0111  _initial_start
       0112  _time_elasped
       0116  _timer_constant
       011A  _message_index
       011B  _canbus_status
       011C  _reboot_device
       011D  _pointer_index
       011E  _pALTERA13
       011F  _rc_byp
       0120  _smpte
       0121  _sd_hd
       0122  _lock60
       0123  _group_sel1
       0124  _group_sel2
       0125  _uart0_pntr
       0127  _DIP_SWITCH
       0128  _AUDIO_INFORMATION
       0129  _ERROR_CHECK3
       012A  _ERROR_CHECK4
       012B  _ERROR_CHECK5
       012C  _ERROR_CHECK6
       012D  _ERROR1
       012E  _ERROR2
       012F  _ERROR3
       0130  _ERROR4
       0131  _ERROR5
       0132  _ERROR6
       0133  _ERROR_CHECK2_3
       0134  _ERROR_CHECK2_4
       0135  _ERROR_CHECK2_5
       0136  _ERROR_CHECK2_6
       0137  _ERROR2_1
       0138  _ERROR2_2
       0139  _ERROR2_3
       013A  _ERROR2_4
       013B  _ERROR2_5
       013C  _ERROR2_6
       013D  _RESET1
       013E  _RESET2
       013F  _RESET3
       0140  _RESET4
       0141  _RESET2_1
       0142  _RESET2_2
       0143  _RESET2_3
       0144  _RESET2_4
       0145  _CD
       0146  _AUDIO1
       0147  _AUDIO2
       0148  _AUDIO3
       0149  _AUDIO4
       014A  _previous_group_sel1
       014B  _reset_enable
       014C  _previous_group_sel2
       014D  _reset_enable1
       014E  _dolby_upper
       014F  _dolby_lower
       0150  _cat_input1
       0151  _cat_input2
       0152  _DD_located
       0153  _E_located
       0154  _pod31_mode
       0155  _auto_swap
       0156  _dolby_off_110
       0157  _compressed_set2
       0158  _Dolby_card_installed
       0159  _psdi_format
       015A  _paes1_lock
       015B  _paes2_lock
       015C  _paes3_lock
       015D  _paes4_lock
       015E  _board_revision
       015F  _MenuName_Message
       016D  _MenuName1_Message
       017F  _MenuName0_Message
       018F  _Menu2OID_Message
       019B  _Menu1OID_Message
       01AB  _Menu0OID_Message
       01B7  _MenuSet_Message
       01C2  _MenuSet1_Message
       01CE  _ParamOIDS_Message
       01EE  _ParamProductName_Message
       01F9  _ParamManuName_Message
       020F  _ParamBoardRev_Message
       0219  _ParamSoftwareRev_Message
       0222  _ParameterProduct_Message
       0237  _ParameterManu_Message
       0251  _ParameterBoard_Message
       0268  _ParameterSoftware_Message
       0282  _Parameter1_Message
       02B2  _Parameter2_Message
       02E4  _Parameter3_Message
       0316  _Parameter4_Message
       0348  _Parameter5_Message
       037A  _Parameter10_Message
       03AD  _Parameter6_Message
       03D4  _Parameter7_Message
       0406  _Parameter8_Message
       0438  _Parameter9_Message
       0467  _parameter_change
       0468  _parameter_refresh
       0469  _parameter_tx_complete
       046A  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   046A   0217 =    535. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       046A  _aes4_lock
       046A  __bss_start
       046B  _aes3_lock
       046C  _aes2_lock
       046D  _aes1_lock
       046E  _sdi_format
       046F  _MOb_buffer
       0550  _canbus_status_page_hold
       0551  _message_test_buffer
       05B5  _mob_temp
       05B6  _frame_count
       05B7  _flags
       05B8  _length
       05B9  _message_type_response
       05BA  _message_type
       05BB  _destination_address
       05BC  _ParamManuName
       05C0  _ParamSoftwareRev
       05C4  _ParamBoardRev
       05C8  _ParamProductName
       05CC  _ParameterManu
       05D0  _ParameterSoftware
       05D4  _ParameterBoard
       05D8  _ParameterProduct
       05DC  _MenuName1
       05E0  _MenuName0
       05E4  _MenuName
       05E8  _MenuSet1
       05EC  _MenuSet
       05F0  _Menu2OID
       05F4  _Menu1OID
       05F8  _Menu0OID
       05FC  _ParamOIDS
       0600  _Parameter10
       0604  _Parameter9
       0608  _Parameter8
       060C  _Parameter7
       0610  _Parameter6
       0614  _Parameter5
       0618  _Parameter4
       061C  _Parameter3
       0620  _Parameter2
       0624  _Parameter1
       0628  _pauto_swap
       0629  _ppod31_mode
       062A  _pgroup_sel2
       062B  _pgroup_sel1
       062C  _pDolby_card_installed
       062D  _aes4_led
       062E  _aes3_led
       062F  _aes2_led
       0630  _aes1_led
       0631  _os
       0632  _audio2
       0633  _audio1
       0634  _reset_counter1
       0635  _reset_counter
       0636  _previous_sd_hd
       0637  _error2_4_counter
       0639  _error2_3_counter
       063B  _error2_2_counter
       063D  _error4_counter
       063F  _error3_counter
       0641  _error2_counter
       0643  _switch2_4_counter
       0645  _switch2_3_counter
       0647  _switch2_2_counter
       0649  _switch2_1_counter
       064B  _switch4_counter
       064D  _switch3_counter
       064F  _switch2_counter
       0651  _switch1_counter
       0653  _switch2_4
       0654  _switch2_3
       0655  _switch2_2
       0656  _switch2_1
       0657  _release2_4
       0658  _release2_3
       0659  _release2_2
       065A  _release2_1
       065B  _switch4
       065C  _switch3
       065D  _switch2
       065E  _switch1
       065F  _release4
       0660  _release3
       0661  _release2
       0662  _release1
       0663  _RESET_VECTOR1
       0664  _RESET_VECTOR
       0665  _uart0_rx
       066F  _ALTERA18
       0670  _ALTERA17
       0671  _ALTERA16
       0672  _ALTERA15
       0673  _ALTERA14
       0674  _ALTERA13
       0675  _ALTERA12
       0676  _ALTERA11
       0677  _ALTERA10
       0678  _ALTERA9
       0679  _ALTERA8
       067A  _ALTERA7
       067B  _ALTERA6
       067C  _ALTERA5
       067D  _ALTERA4
       067E  _ALTERA3
       067F  _ALTERA2
       0680  _ALTERA1
       0681  __bss_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   004C =     76. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\iccv7avr\lib\crtatmega.o	[ crtatmega.s ]
v100w.o	[ v100w.c ]
ADC.o	[ ADC.c ]
altera.o	[ altera.c ]
eeprom.o	[ eeprom.c ]
CAN.o	[ CAN.c ]
M6202A.o	[ M6202A.c ]
<library>	[ emul16s.s, gpop2.s, gpop4.s, gpop5.s, gpush.s, gpushx.s, gpushy.s, gpushz.s, gpusha.s, lpush.s, lsl16.s ]
[ struct.s, eepromrm169.s, eepromwm169.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

