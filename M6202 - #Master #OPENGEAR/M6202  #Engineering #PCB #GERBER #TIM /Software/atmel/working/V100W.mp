NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             lit   0094   055A =   1370. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0094  _crcTable
       0094  __lit_start
       0294  _MenuName_Message
       02A2  _MenuName1_Message
       02B4  _MenuName0_Message
       02C4  _Menu2OID_Message
       02D0  _Menu1OID_Message
       02E0  _Menu0OID_Message
       02F0  _MenuSet_Message
       02FB  _MenuSet1_Message
       0307  _ParamOIDS_Message
       032B  _ParamProductName_Message
       0336  _ParamName_Message
       035E  _ParamManuName_Message
       0374  _ParamWebsite_Message
       038A  _ParameterWebsite_Message
       039F  _ParameterProduct_Message
       03B4  _ParameterName_Message
       03C6  _ParameterManu_Message
       03E0  _ParameterBoard_Message
       03F7  _ParameterSoftware_Message
       0411  _Parameter21_Message
       0441  _Parameter22_Message
       0473  _Parameter23_Message
       04A5  _Parameter24_Message
       04D7  _Parameter25_Message
       0509  _Parameter26_Message
       0534  _Parameter31_Message
       055B  _Parameter32_Message
       058D  _Parameter33_Message
       05BF  _Parameter34_Message
       05EE  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   05EE   015B =    347. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       05EE  __idata_start
       0749  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   074A   6526 =  25894. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       03A5  __text_start
       03A5  __start
       03C5  _exit
       03C6  _wait
       03CE  _port_init
       03E6  _watchdog_init
       03EB  _initialization
       0404  _DATA_INITIALIZATION
       0412  _INVERT_DATA
       041E  _MIRROR
       044C  _NO_LOCK_CHIRP
       0476  _METADATA_CHIRP
       049A  _REFRESH_LEDS
       0621  _main
       073B  _timer0_init
       0749  _timer0_ovf_isr
       07A6  _timer1_init
       07C9  _timer1_ovf_isr
       084E  _can_rx_isr
       0A8D  _CANRX
       0B86  _getMessageCrc
       0BB8  _getMessageCrc1
       0BEA  _CANreset
       0D71  _CANinit
       0D91  _MultiFrameMessageTransmission
       0FDB  _MultiFrameMessageTransmission1
       11C1  _CANTX
       12BF  _CANTX_BUFFER_CHECK
       1314  _MOB_ERROR_CHECKER
       133B  _CAN_FUNCTIONS
       1351  _adc_init
       135C  _AD_CONVERTER_RESULT
       1385  _AD_CONVERTER_SETUP
       13B9  _ADDRESS_TABLE
       149F  _ALTERA_RESET
       14A9  _write_data
       14BC  _read_data
       14CC  _read_data1
       14DC  _read_data2
       14EC  _ALTERA_read_write
       1506  _ALTERA_read
       155A  _ALTERA_read_write_data
       1575  _EEPROM_initialization
       1579  _SAVE_DATA
       1589  _READ_BOARD_ISSUE
       159B  _RESET_DOLBY
       15BE  _DOLBY_DECODER_STATUS
       15C8  _DOLBY_INITIALIZATION
       15DB  _ALTERA_write
       1658  _READ_GS1560_STATUS
       1669  _PROCESS_SDI_LOCK_STATUS
       1690  _PROCESS_HD_SD_CONTROL
       169A  _ALTERA_IN_NORMAL_OPERATION
       169C  _ALTERA_IN_RESET
       169E  _CD_DETECTED_ALTERA_IN_NORMAL_OPERATION
       16A0  _CD_NOT_DETECTED_ALTERA_IN_RESET
       16A2  _RESET_VECTOR_init
       16A6  _TRANSLATE_RESET_VECTOR
       16DA  _TRANSLATE_RESET_VECTOR1
       170E  _CONFIGURE_ALTERA
       1715  _PROCESS_RESET_VECTOR
       171C  _ALIGNMENT_CHECK
       1728  _PROCESS_ALIGNMENT_CHECK
       1764  _PROCESS_ALIGNMENT_CHECK2
       17A0  _PROCESS_SAMPLE12_COMPARE
       17E1  _PROCESS_SAMPLE34_COMPARE
       1822  _PROCESS_SAMPLE56_COMPARE
       1863  _PROCESS_SAMPLE78_COMPARE
       18A4  _PROCESS_GROUP_COMPARE1
       18B4  _PROCESS_GROUP_COMPARE2
       18C4  _PROCESS_HD_SD_COMPARE
       18DA  _Audio1_Detect
       18FB  _PROCESS_AUDIO1_DETECT
       1900  _Audio2_Detect
       1921  _PROCESS_AUDIO2_DETECT
       1926  _Audio3_Detect
       1947  _PROCESS_AUDIO3_DETECT
       194C  _Audio4_Detect
       196D  _PROCESS_AUDIO4_DETECT
       1972  _COMPARE_AUDIO1_AUDIO2
       1991  _COMPARE_AUDIO3_AUDIO4
       19B0  _COMPARE_AUDIO5_AUDIO6
       19CF  _COMPARE_AUDIO7_AUDIO8
       19EE  _PROCESS_AUDIO_INFORMATION
       1A62  _SAMPLE_COUNT
       1A6D  _SAMPLE_COMPARE
       1A81  _TRANSLATE_INPUT
       1A97  _DEBOUNCE_INPUT
       1AB4  _TRANSLATE_ERROR2
       1AD3  _DEBOUNCE_ERROR2
       1AF0  _TRANSLATE_ERROR3
       1B0F  _DEBOUNCE_ERROR3
       1B2C  _TRANSLATE_ERROR4
       1B4B  _DEBOUNCE_ERROR4
       1B68  _TRANSLATE_ERROR2_2
       1B87  _DEBOUNCE_ERROR2_2
       1BA4  _TRANSLATE_ERROR2_3
       1BC3  _DEBOUNCE_ERROR2_3
       1BE0  _TRANSLATE_ERROR2_4
       1BFF  _DEBOUNCE_ERROR2_4
       1C1C  _PROCESS_DIP_SWITCHES
       1C8D  _PROCESS_AUDIO_FORMAT
       1D16  _PARAMETER_UPDATE
       1DD1  _DATA_SETUP
       209F  _CAN_TX_TIMER
       258D  _DASHBOARD_RESPONSE_SETUP
       3571  empy16s
       3581  pop_xgset003C
       3586  pop_xgset30FC
       358F  pop_xgsetF0FC
       359A  push_xgsetF0FC
       359C  push_xgset30FC
       359E  push_xgset00FC
       35A0  push_xgset003C
       35A5  push_xgset300C
       35AA  pop_xgset300C
       35AF  push_xgsetF000
       35B4  pop_xgsetF000
       35B9  push_xgsetF00C
       35C0  pop_xgsetF00C
       35C7  push_xgset303C
       35CE  pop_xgset303C
       35D5  push_lset
       35EC  pop_lset
       3603  lsl16
       360A  asgnblk
       3622  _EEPROMread_extIO
       3627  _EEPROMwrite_extIO
       3638  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   015B =    347. bytes (rel,con,ram)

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
       0109  _destination_address
       010A  _message_type
       010B  _message_type_response
       010C  _length
       010D  _flags
       010E  _frame_count
       010F  _mob_temp
       0110  _allow_tx
       0111  _command_response
       0112  _initial_start
       0113  _time_elasped
       0117  _timer_constant
       011B  _message_index
       011C  _MOB_test_buffer
       0180  _MOB_test_index
       0181  _MOB_read_buffer
       01E5  _source_test_index
       01E6  _canbus_status
       01E7  _canbus_status_page_hold
       01E8  _reboot_device
       01E9  _pointer_index
       01EA  _interrupt_counter
       01EC  _dashboard_initializing
       01ED  _tx_interrupt_counter
       01EF  _can_data_rx
       01F1  _dashboard_index
       01F2  _MOB_error_counter
       01F4  _MOB_buffer_free
       01F5  _MOB_error
       01F6  _ad_result
       01F8  _ad_flag
       01F9  _ad_counter
       01FB  _counter
       01FC  _pALTERA13
       01FD  _reset_552
       01FE  _Dolby_card_installed
       01FF  _Dolby_card_status
       0200  _dolby_counter
       0201  _pDolby_card_installed
       0202  _dialnorm_enable
       0203  _pdialnorm_enable
       0204  _dialnorm_settings
       0205  _prologic_disable
       0206  _rc_byp
       0207  _smpte
       0208  _sd_hd
       0209  _lock60
       020A  _group_sel1
       020B  _group_sel2
       020C  _uart0_pntr
       020E  _DIP_SWITCH
       020F  _AUDIO_INFORMATION
       0210  _ERROR_CHECK3
       0211  _ERROR_CHECK4
       0212  _ERROR_CHECK5
       0213  _ERROR_CHECK6
       0214  _ERROR1
       0215  _ERROR2
       0216  _ERROR3
       0217  _ERROR4
       0218  _ERROR5
       0219  _ERROR6
       021A  _ERROR_CHECK2_3
       021B  _ERROR_CHECK2_4
       021C  _ERROR_CHECK2_5
       021D  _ERROR_CHECK2_6
       021E  _ERROR2_1
       021F  _ERROR2_2
       0220  _ERROR2_3
       0221  _ERROR2_4
       0222  _ERROR2_5
       0223  _ERROR2_6
       0224  _RESET1
       0225  _RESET2
       0226  _RESET3
       0227  _RESET4
       0228  _RESET2_1
       0229  _RESET2_2
       022A  _RESET2_3
       022B  _RESET2_4
       022C  _CD
       022D  _AUDIO1
       022E  _AUDIO2
       022F  _AUDIO3
       0230  _AUDIO4
       0231  _previous_group_sel1
       0232  _reset_enable
       0233  _previous_group_sel2
       0234  _reset_enable1
       0235  _dolby_upper
       0236  _dolby_lower
       0237  _cat_input1
       0238  _cat_input2
       0239  _DD_located
       023A  _E_located
       023B  _pod31_mode
       023C  _auto_swap
       023D  _dolby_off_110
       023E  _compressed_set2
       023F  _psdi_format
       0240  _paes1_lock
       0241  _paes2_lock
       0242  _paes3_lock
       0243  _paes4_lock
       0244  _board_revision
       0245  _ParamBoardRev_Message
       024F  _ParamSoftwareRev_Message
       0258  _parameter_change
       0259  _parameter_refresh
       025A  _parameter_tx_complete
       025B  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   025B   0396 =    918. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       025B  _aes4_lock
       025B  __bss_start
       025C  _aes3_lock
       025D  _aes2_lock
       025E  _aes1_lock
       025F  _sdi_format
       0260  _MOb_buffer
       0341  _CANPAGE_temp
       0342  _dashboard_counter_buffer
       040A  _canbus_status_buffer
       0419  _message_test_buffer
       047D  _ALTERA18
       047E  _ALTERA17
       047F  _ALTERA16
       0480  _ALTERA15
       0481  _ALTERA14
       0482  _ALTERA13
       0483  _ALTERA12
       0484  _ALTERA11
       0485  _ALTERA10
       0486  _ALTERA9
       0487  _ALTERA8
       0488  _ALTERA7
       0489  _ALTERA6
       048A  _ALTERA5
       048B  _ALTERA4
       048C  _ALTERA3
       048D  _ALTERA2
       048E  _ALTERA1
       048F  _ALTERA_BUFFER_in
       04DF  _ALTERA_BUFFER_out
       052F  _ParamWebsite
       0533  _ParamName
       0537  _ParameterWebsite
       053B  _ParameterName
       053F  _ParamManuName
       0543  _ParamSoftwareRev
       0547  _ParamBoardRev
       054B  _ParamProductName
       054F  _ParameterManu
       0553  _ParameterSoftware
       0557  _ParameterBoard
       055B  _ParameterProduct
       055F  _MenuName1
       0563  _MenuName0
       0567  _MenuName
       056B  _MenuSet1
       056F  _MenuSet
       0573  _Menu2OID
       0577  _Menu1OID
       057B  _Menu0OID
       057F  _ParamOIDS
       0583  _Parameter34
       0587  _Parameter33
       058B  _Parameter32
       058F  _Parameter31
       0593  _Parameter26
       0597  _Parameter25
       059B  _Parameter24
       059F  _Parameter23
       05A3  _Parameter22
       05A7  _Parameter21
       05AB  _pauto_swap
       05AC  _ppod31_mode
       05AD  _pgroup_sel2
       05AE  _pgroup_sel1
       05AF  _aes4_led
       05B0  _aes3_led
       05B1  _aes2_led
       05B2  _aes1_led
       05B3  _os
       05B4  _audio2
       05B5  _audio1
       05B6  _reset_counter1
       05B7  _reset_counter
       05B8  _previous_sd_hd
       05B9  _error2_4_counter
       05BB  _error2_3_counter
       05BD  _error2_2_counter
       05BF  _error4_counter
       05C1  _error3_counter
       05C3  _error2_counter
       05C5  _switch2_4_counter
       05C7  _switch2_3_counter
       05C9  _switch2_2_counter
       05CB  _switch2_1_counter
       05CD  _switch4_counter
       05CF  _switch3_counter
       05D1  _switch2_counter
       05D3  _switch1_counter
       05D5  _switch2_4
       05D6  _switch2_3
       05D7  _switch2_2
       05D8  _switch2_1
       05D9  _release2_4
       05DA  _release2_3
       05DB  _release2_2
       05DC  _release2_1
       05DD  _switch4
       05DE  _switch3
       05DF  _switch2
       05E0  _switch1
       05E1  _release4
       05E2  _release3
       05E3  _release2
       05E4  _release1
       05E5  _RESET_VECTOR1
       05E6  _RESET_VECTOR
       05E7  _uart0_rx
       05F1  __bss_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   004C =     76. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\iccv7avr\lib\crtatmega.o	[ crtatmega.s ]
v100w.o	[ v100w.c ]
CAN_mod.o	[ CAN_mod.c ]
ADC.o	[ ADC.c ]
altera.o	[ altera.c ]
eeprom.o	[ eeprom.c ]
dolby.o	[ dolby.c ]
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

