NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             lit   0094   0498 =   1176. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0094  _MenuName_Message
       0094  __lit_start
       00A2  _MenuName1_Message
       00B4  _MenuName0_Message
       00C4  _Menu1OID_Message
       00CA  _Menu0OID_Message
       00DA  _MenuSet_Message
       00E5  _MenuSet1_Message
       00F1  _ParamOIDS_Message
       0107  _ParamProductName_Message
       0112  _ParamManuName_Message
       0128  _ParamWebsite_Message
       013E  _ParamName_Message
       015E  _ParameterWebsite_Message
       0173  _ParameterName_Message
       0185  _ParameterProduct_Message
       019A  _ParameterManu_Message
       01B4  _ParameterBoard_Message
       01CB  _ParameterSoftware_Message
       01E5  _Parameter21_Message
       022C  _Parameter22_Message
       0255  _Parameter31_Message
       02A0  _Parameter32_Message
       02DA  _Parameter33_Message
       0303  _Parameter34_Message
       032C  _crcTable
       052C  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   052C   0129 =    297. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       052C  __idata_start
       0655  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0656   473C =  18236. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       032B  __start
       032B  __text_start
       034B  _exit
       034C  _wait
       0354  _port_init
       036C  _watchdog_init
       0371  _initialization
       038E  _DATA_INITIALIZATION
       0396  _MODE_SELECTOR
       03C1  _REFRESH_LEDS
       040A  _INVERT_DATA
       0416  _main
       0495  _ALTERA_translate
       0517  _PARAMETER_UPDATE
       0593  _DATA_SETUP
       07F0  _CAN_TX_TIMER
       0A2F  _DASHBOARD_RESPONSE_SETUP
       16DD  _adc_init
       16E8  _AD_CONVERTER_RESULT
       1711  _AD_CONVERTER_SETUP
       1745  _ADDRESS_TABLE
       182B  _ALTERA_RESET
       1835  _write_data
       1848  _read_data
       1858  _read_data1
       1868  _read_data2
       1878  _ALTERA_read_write
       1892  _ALTERA_read
       18E6  _ALTERA_read_write_data
       1901  _EEPROM_initialization
       1905  _SAVE_DATA
       1915  _READ_BOARD_ISSUE
       1927  _timer0_init
       1935  _timer0_ovf_isr
       1993  _timer1_init
       19B6  _timer1_ovf_isr
       1A3C  _can_rx_isr
       1C7C  _CANRX
       1D74  _getMessageCrc
       1DA6  _getMessageCrc1
       1DD8  _CANreset
       1F5F  _CANinit
       1F7F  _MultiFrameMessageTransmission
       21C9  _MultiFrameMessageTransmission1
       23AF  _CANTX
       24AD  _CANTX_BUFFER_CHECK
       2502  _MOB_ERROR_CHECKER
       2529  _CAN_FUNCTIONS
       253F  _init_CS8416
       2556  _CS8416_write_ALL
       2565  _CS8416_write1
       2574  _CS8416_write_data
       2587  _CS8416_read1
       259A  _CS8416_read_data
       25AA  _CS8416_READ_LOCK_ALL
       25B8  _RESET_CS8416
       2612  empy16s
       2622  pop_xgset003C
       2627  pop_xgsetF0FC
       2632  push_xgsetF0FC
       2634  push_xgset30FC
       2636  push_xgset00FC
       2638  push_xgset003C
       263D  push_xgset300C
       2642  pop_xgset300C
       2647  push_xgsetF000
       264C  pop_xgsetF000
       2651  push_xgsetF00C
       2658  pop_xgsetF00C
       265F  push_xgset303C
       2666  pop_xgset303C
       266D  push_lset
       2684  pop_lset
       269B  asgnblk
       26B3  _EEPROMread_extIO
       26B8  _EEPROMwrite_extIO
       26C9  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0129 =    297. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  _eq1_active
       0100  __data_start
       0101  _eq2_active
       0102  _eq_pushbuttons
       0103  _aes1_lock
       0104  _aes2_lock
       0105  _pb
       0106  _eq_refresh
       0107  _select1
       0108  _select2
       0109  _pselect1
       010A  _pselect2
       010B  _output_switch1
       010C  _output_switch2
       010D  _calibration_mode
       010E  _slot_address
       010F  _pslot_address
       0110  _mod_address
       0111  _board_revision
       0112  _paes1_lock
       0113  _paes2_lock
       0114  _peq1_active
       0115  _peq2_active
       0116  _adc_reset
       0117  _ParamBoardRev_Message
       0121  _ParamSoftwareRev_Message
       012A  _adc_reset_complete
       012B  _count
       012D  _ad_master_mode
       012E  _ad_zcal
       012F  _parameter_change
       0130  _parameter_refresh
       0131  _parameter_tx_complete
       0132  _ad_result
       0134  _ad_flag
       0135  _ad_counter
       0137  _counter
       0138  _pALTERA13
       0139  _destination_address
       013A  _message_type
       013B  _message_type_response
       013C  _length
       013D  _flags
       013E  _frame_count
       013F  _mob_temp
       0140  _allow_tx
       0141  _command_response
       0142  _initial_start
       0143  _time_elasped
       0147  _timer_constant
       014B  _message_index
       014C  _MOB_test_buffer
       01B0  _MOB_test_index
       01B1  _MOB_read_buffer
       0215  _source_test_index
       0216  _canbus_status
       0217  _canbus_status_page_hold
       0218  _reboot_device
       0219  _pointer_index
       021A  _interrupt_counter
       021C  _dashboard_initializing
       021D  _tx_interrupt_counter
       021F  _can_data_rx
       0221  _dashboard_index
       0222  _MOB_error_counter
       0224  _MOB_buffer_free
       0225  _MOB_error
       0226  _lock_status
       0227  _lock_counter
       0229  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0229   02A9 =    681. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0229  _pushbuttons
       0229  __bss_start
       022A  _pb_counter
       022B  _pb_release
       022C  _ParameterName
       0230  _ParamName
       0234  _ParameterWebsite
       0238  _ParamWebsite
       023C  _ParamManuName
       0240  _ParamSoftwareRev
       0244  _ParamBoardRev
       0248  _ParamProductName
       024C  _ParameterManu
       0250  _ParameterSoftware
       0254  _ParameterBoard
       0258  _ParameterProduct
       025C  _MenuName1
       0260  _MenuName0
       0264  _MenuName
       0268  _MenuSet1
       026C  _MenuSet
       0270  _Menu1OID
       0274  _Menu0OID
       0278  _ParamOIDS
       027C  _Parameter34
       0280  _Parameter33
       0284  _Parameter32
       0288  _Parameter31
       028C  _Parameter22
       0290  _Parameter21
       0294  _ALTERA18
       0295  _ALTERA17
       0296  _ALTERA16
       0297  _ALTERA15
       0298  _ALTERA14
       0299  _ALTERA13
       029A  _ALTERA12
       029B  _ALTERA11
       029C  _ALTERA10
       029D  _ALTERA9
       029E  _ALTERA8
       029F  _ALTERA7
       02A0  _ALTERA6
       02A1  _ALTERA5
       02A2  _ALTERA4
       02A3  _ALTERA3
       02A4  _ALTERA2
       02A5  _ALTERA1
       02A6  _ALTERA_BUFFER_in
       02AC  _ALTERA_BUFFER_out
       02B2  _MOb_buffer
       0393  _CANPAGE_temp
       0394  _dashboard_counter_buffer
       045C  _canbus_status_buffer
       046B  _message_test_buffer
       04CF  _Adata
       04D0  _Astatus
       04D1  _Aformat
       04D2  __bss_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   004C =     76. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\iccv7avr\lib\crtatmega.o	[ crtatmega.s ]
v100w.o	[ v100w.c ]
D6203A.o	[ D6203A.c ]
ADC.o	[ ADC.c ]
altera.o	[ altera.c ]
eeprom.o	[ eeprom.c ]
CAN_mod.o	[ CAN_mod.c ]
cs84xx.o	[ cs84xx.c ]
<library>	[ emul16s.s, gpop2.s, gpop5.s, gpush.s, gpushx.s, gpushy.s, gpushz.s, gpusha.s, lpush.s, struct.s, eepromrm169.s ]
[ eepromwm169.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

