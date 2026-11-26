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
                           idata   0294   0667 =   1639. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0294  __idata_start
       08FB  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   08FC   37F6 =  14326. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       047E  __text_start
       047E  __start
       049E  _exit
       049F  _wait
       04A7  _port_init
       04C1  _watchdog_init
       04C6  _initialization
       04E1  _DATA_INITIALIZATION
       04ED  _INVERT_DATA
       04F9  _MIRROR
       0527  _NO_LOCK_CHIRP
       0551  _main
       0598  _READ_GS2975_STATUS
       05AA  _PROCESS_SDI_LOCK_STATUS
       05F7  _PARAMETER_UPDATE
       0643  _DATA_SETUP
       0A40  _CAN_TX_TIMER
       0C6D  _DASHBOARD_RESPONSE_SETUP
       166F  _timer0_init
       167D  _timer0_ovf_isr
       16DA  _timer1_init
       16FD  _timer1_ovf_isr
       1771  _can_rx_isr
       187A  _CANRX
       1974  _getMessageCrc
       19A6  _CANreset
       1B14  _CANinit
       1B35  _MultiFrameMessageTransmission
       1D19  _CANTX
       1E16  _CANTX_BUFFER_CHECK
       1E4E  _CAN_FUNCTIONS
       1E58  _adc_init
       1E63  _AD_CONVERTER_RESULT
       1E8C  _AD_CONVERTER_SETUP
       1EC0  _ADDRESS_TABLE
       1FA6  _EEPROM_initialization
       1FAA  _SAVE_DATA
       1FBA  _READ_BOARD_ISSUE
       1FCC  empy16s
       1FDC  pop_xgset003C
       1FE1  pop_xgsetF0FC
       1FEC  push_xgsetF0FC
       1FEE  push_xgset30FC
       1FF0  push_xgset00FC
       1FF2  push_xgset003C
       1FF7  push_xgset300C
       1FFC  pop_xgset300C
       2001  push_xgsetF00C
       2008  pop_xgsetF00C
       200F  push_xgset303C
       2016  pop_xgset303C
       201D  push_lset
       2034  pop_lset
       204B  asgnblk
       2063  _EEPROMread_extIO
       2068  _EEPROMwrite_extIO
       2079  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0667 =   1639. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  _no_lock_counter
       0100  __data_start
       0102  _audio_leds_on
       0103  _metadata_counter
       0105  _mod_address
       0106  _slot_address
       0107  _pslot_address
       0108  _output1
       0109  _output2
       010A  _rc_byp
       010B  _smpte
       010C  _sd_hd
       010D  _lock60
       010E  _uart0_pntr
       0110  _DIP_SWITCH
       0111  _AUDIO_INFORMATION
       0112  _ERROR_CHECK3
       0113  _ERROR_CHECK4
       0114  _ERROR_CHECK5
       0115  _ERROR_CHECK6
       0116  _ERROR1
       0117  _ERROR2
       0118  _ERROR3
       0119  _ERROR4
       011A  _ERROR5
       011B  _ERROR6
       011C  _ERROR_CHECK2_3
       011D  _ERROR_CHECK2_4
       011E  _ERROR_CHECK2_5
       011F  _ERROR_CHECK2_6
       0120  _ERROR2_1
       0121  _ERROR2_2
       0122  _ERROR2_3
       0123  _ERROR2_4
       0124  _ERROR2_5
       0125  _ERROR2_6
       0126  _RESET1
       0127  _RESET2
       0128  _RESET3
       0129  _RESET4
       012A  _RESET2_1
       012B  _RESET2_2
       012C  _RESET2_3
       012D  _RESET2_4
       012E  _CD
       012F  _AUDIO1
       0130  _AUDIO2
       0131  _AUDIO3
       0132  _AUDIO4
       0133  _previous_group_sel1
       0134  _reset_enable
       0135  _previous_group_sel2
       0136  _reset_enable1
       0137  _dolby_upper
       0138  _dolby_lower
       0139  _DD_located
       013A  _E_located
       013B  _pod31_mode
       013C  _auto_swap
       013D  _dolby_off_110
       013E  _compressed_set2
       013F  _Dolby_card_installed
       0140  _psdi_format
       0141  _paes1_lock
       0142  _paes2_lock
       0143  _paes3_lock
       0144  _paes4_lock
       0145  _poutput1
       0146  _poutput2
       0147  _ss
       0148  _los
       0149  _signal_status_change
       014A  _board_revision
       014B  _MenuName_Message
       0159  _MenuName1_Message
       016B  _MenuName0_Message
       017B  _Menu2OID_Message
       0183  _Menu1OID_Message
       018D  _Menu0OID_Message
       019D  _MenuName2_Message
       01B2  _MenuName3_Message
       01C9  _Menu3OID_Message
       01D1  _Menu4OID_Message
       01DB  _MenuSet_Message
       01E6  _MenuSet1_Message
       01F2  _ParamOIDS_Message
       0208  _ParamProductName_Message
       0213  _ParamName_Message
       0241  _ParamManuName_Message
       0257  _ParamBoardRev_Message
       0261  _ParamSoftwareRev_Message
       026A  _ParamWebsite_Message
       0280  _ParameterWebsite_Message
       0295  _ParameterProduct_Message
       02AA  _ParameterName_Message
       02BC  _ParameterManu_Message
       02D6  _ParameterBoard_Message
       02ED  _ParameterSoftware_Message
       0307  _Parameter21_Message
       0337  _Parameter22_Message
       0381  _Parameter24_Message
       03B3  _Parameter23_Message
       0415  _Parameter25_Message
       0477  _Parameter26_Message
       04AA  _Parameter2A_Message
       04E4  _Parameter27_Message
       0525  _Parameter28_Message
       0553  _Parameter29_Message
       057E  _Parameter31_Message
       05A6  _Parameter32_Message
       05DB  _Parameter33_Message
       0615  _Parameter34_Message
       063C  _Parameter35_Message
       065B  _Parameter36_Message
       06A7  _Parameter37_Message
       06E1  _Parameter38_Message
       070F  _Parameter39_Message
       0744  _parameter_change
       0745  _parameter_refresh
       0746  _parameter_tx_complete
       0747  _allow_tx
       0748  _command_response
       0749  _initial_start
       074A  _time_elasped
       074E  _timer_constant
       0752  _message_index
       0753  _MOB_test_index
       0754  _source_test_index
       0755  _canbus_status
       0756  _reboot_device
       0757  _pointer_index
       0758  _interrupt_counter
       075A  _dashboard_initializing
       075B  _tx_interrupt_counter
       075D  _can_data_rx
       075F  _dashboard_index
       0760  _MOB_buffer_free
       0761  _ad_result
       0763  _ad_flag
       0764  _ad_counter
       0766  _counter
       0767  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0767   03E0 =    992. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0767  __bss_start
       0767  _aes4_lock
       0768  _aes3_lock
       0769  _aes2_lock
       076A  _aes1_lock
       076B  _sdi_format
       076C  _ParameterWebsite
       0770  _ParamWebsite
       0774  _ParameterName
       0778  _ParamName
       077C  _ParamManuName
       0780  _ParamSoftwareRev
       0784  _ParamBoardRev
       0788  _ParamProductName
       078C  _ParameterManu
       0790  _ParameterSoftware
       0794  _ParameterBoard
       0798  _ParameterProduct
       079C  _MenuName3
       07A0  _MenuName2
       07A4  _MenuName1
       07A8  _MenuName0
       07AC  _MenuName
       07B0  _MenuSet2
       07B4  _MenuSet1
       07B8  _MenuSet
       07BC  _Menu4OID
       07C0  _Menu3OID
       07C4  _Menu2OID
       07C8  _Menu1OID
       07CC  _Menu0OID
       07D0  _ParamOIDS
       07D4  _Parameter38
       07D8  _Parameter39
       07DC  _Parameter37
       07E0  _Parameter36
       07E4  _Parameter35
       07E8  _Parameter34
       07EC  _Parameter33
       07F0  _Parameter32
       07F4  _Parameter31
       07F8  _Parameter2A
       07FC  _Parameter29
       0800  _Parameter28
       0804  _Parameter27
       0808  _Parameter26
       080C  _Parameter25
       0810  _Parameter24
       0814  _Parameter23
       0818  _Parameter22
       081C  _Parameter21
       0820  _pss
       0821  _pauto_swap
       0822  _ppod31_mode
       0823  _pgroup_sel2
       0824  _pgroup_sel1
       0825  _pDolby_card_installed
       0826  _aes4_led
       0827  _aes3_led
       0828  _aes2_led
       0829  _aes1_led
       082A  _cat_input2
       082B  _cat_input1
       082C  _os
       082D  _audio2
       082E  _audio1
       082F  _reset_counter1
       0830  _reset_counter
       0831  _previous_sd_hd
       0832  _error2_4_counter
       0834  _error2_3_counter
       0836  _error2_2_counter
       0838  _error4_counter
       083A  _error3_counter
       083C  _error2_counter
       083E  _switch2_4_counter
       0840  _switch2_3_counter
       0842  _switch2_2_counter
       0844  _switch2_1_counter
       0846  _switch4_counter
       0848  _switch3_counter
       084A  _switch2_counter
       084C  _switch1_counter
       084E  _switch2_4
       084F  _switch2_3
       0850  _switch2_2
       0851  _switch2_1
       0852  _release2_4
       0853  _release2_3
       0854  _release2_2
       0855  _release2_1
       0856  _switch4
       0857  _switch3
       0858  _switch2
       0859  _switch1
       085A  _release4
       085B  _release3
       085C  _release2
       085D  _release1
       085E  _RESET_VECTOR1
       085F  _RESET_VECTOR
       0860  _uart0_rx
       086A  _MOb_buffer
       094B  _dashboard_counter_buffer
       0A13  _canbus_status_page_hold
       0A14  _source_test_buffer
       0A78  _MOB_test_buffer
       0ADC  _message_test_buffer
       0B40  _mob_temp
       0B41  _frame_count
       0B42  _flags
       0B43  _length
       0B44  _message_type_response
       0B45  _message_type
       0B46  _destination_address
       0B47  __bss_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   004C =     76. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\iccv7avr\lib\crtatmega.o	[ crtatmega.s ]
v100w.o	[ v100w.c ]
M6203A.o	[ M6203A.c ]
CAN_mod.o	[ CAN_mod.c ]
ADC.o	[ ADC.c ]
eeprom.o	[ eeprom.c ]
<library>	[ emul16s.s, gpop2.s, gpop5.s, gpush.s, gpushx.s, gpushz.s, gpusha.s, lpush.s, struct.s, eepromrm169.s ]
[ eepromwm169.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

