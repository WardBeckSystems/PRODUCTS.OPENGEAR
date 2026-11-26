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
                           idata   052C   012B =    299. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       052C  __idata_start
       0657  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0658   48DA =  18650. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       032C  __start
       032C  __text_start
       034E  _exit
       034F  _wait
       0357  _port_init
       036F  _watchdog_init
       0374  _initialization
       0391  _DATA_INITIALIZATION
       0399  _MODE_SELECTOR
       03C4  _REFRESH_LEDS
       0407  _INVERT_DATA
       0413  _main
       0476  _ALTERA_translate
       04F9  _PARAMETER_UPDATE
       0575  _DATA_SETUP
       07A4  _CAN_TX_TIMER
       09DF  _DASHBOARD_RESPONSE_SETUP
       171E  _adc_init
       1729  _AD_CONVERTER_RESULT
       1752  _AD_CONVERTER_SETUP
       1786  _ADDRESS_TABLE
       186A  _ALTERA_RESET
       1874  _write_data
       1885  _read_data
       1895  _read_data1
       18A5  _read_data2
       18B5  _ALTERA_read_write
       18CD  _ALTERA_read
       191F  _ALTERA_read_write_data
       193B  _EEPROM_initialization
       193F  _SAVE_DATA
       1950  _READ_BOARD_ISSUE
       1963  _init_CS8416
       197A  _CS8416_write_ALL
       1989  _CS8416_write1
       1998  _CS8416_write_data
       19A9  _CS8416_read1
       19BD  _CS8416_read_data
       19CD  _CS8416_READ_LOCK_ALL
       19DC  _RESET_CS8416
       1A36  _timer0_init
       1A44  _timer0_ovf_isr
       1AB0  _timer1_init
       1AD3  _timer1_ovf_isr
       1B9D  _can_rx_isr
       1E38  _CANRX
       1F31  _getMessageCrc
       1F5E  _getMessageCrc1
       1F8B  _CANreset
       2112  _CANinit
       2132  _MultiFrameMessageTransmission
       2381  _MultiFrameMessageTransmission1
       256C  _CANTX
       2672  _CANTX_BUFFER_CHECK
       26CC  _MOB_ERROR_CHECKER
       26F3  _STANDBY_MODE
       26F9  _ENABLE_MODE
       2718  _CAN_FUNCTIONS
       2733  push_xgset300C
       2738  pop_xgset300C
       273D  push_xgsetF00C
       2744  pop_xgsetF00C
       274B  push_xgset303C
       2752  pop_xgset303C
       2759  push_xgsetF03C
       2762  pop_xgsetF03C
       276B  asgnblk
       2783  _EEPROMread_extIO
       278A  _EEPROMwrite_extIO
       2799  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   012B =    299. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  __data_start
       0100  _eq1_active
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
       0139  _lock_status
       013A  _lock_counter
       013C  _destination_address
       013D  _message_type
       013E  _message_type_response
       013F  _length
       0140  _flags
       0141  _frame_count
       0142  _mob_temp
       0143  _allow_tx
       0144  _completed_CAN_tx
       0145  _command_response
       0146  _start_parameter_dump
       0147  _time_elasped
       014B  _timer_constant
       014F  _message_index
       0150  _MOB_test_buffer
       01B4  _MOB_test_index
       01B5  _MOB_read_buffer
       0219  _source_test_index
       021A  _canbus_status
       021B  _canbus_status_page_hold
       021C  _reboot_device
       021D  _pointer_index
       021E  _interrupt_counter
       0220  _dashboard_initializing
       0221  _tx_interrupt_counter
       0223  _can_data_rx
       0225  _dashboard_index
       0226  _MOB_error_counter
       0228  _dashboard_count
       0229  _MOB_buffer_free
       022A  _MOB_error
       022B  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   022B   02A9 =    681. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       022B  _pushbuttons
       022B  __bss_start
       022C  _pb_counter
       022D  _pb_release
       022E  _ParameterName
       0232  _ParamName
       0236  _ParameterWebsite
       023A  _ParamWebsite
       023E  _ParamManuName
       0242  _ParamSoftwareRev
       0246  _ParamBoardRev
       024A  _ParamProductName
       024E  _ParameterManu
       0252  _ParameterSoftware
       0256  _ParameterBoard
       025A  _ParameterProduct
       025E  _MenuName1
       0262  _MenuName0
       0266  _MenuName
       026A  _MenuSet1
       026E  _MenuSet
       0272  _Menu1OID
       0276  _Menu0OID
       027A  _ParamOIDS
       027E  _Parameter34
       0282  _Parameter33
       0286  _Parameter32
       028A  _Parameter31
       028E  _Parameter22
       0292  _Parameter21
       0296  _ALTERA18
       0297  _ALTERA17
       0298  _ALTERA16
       0299  _ALTERA15
       029A  _ALTERA14
       029B  _ALTERA13
       029C  _ALTERA12
       029D  _ALTERA11
       029E  _ALTERA10
       029F  _ALTERA9
       02A0  _ALTERA8
       02A1  _ALTERA7
       02A2  _ALTERA6
       02A3  _ALTERA5
       02A4  _ALTERA4
       02A5  _ALTERA3
       02A6  _ALTERA2
       02A7  _ALTERA1
       02A8  _ALTERA_BUFFER_in
       02AE  _ALTERA_BUFFER_out
       02B4  _Adata
       02B5  _Astatus
       02B6  _Aformat
       02B7  _MOb_buffer
       0398  _CANPAGE_temp
       0399  _dashboard_counter_buffer
       0461  _canbus_status_buffer
       0470  _message_test_buffer
       04D4  __bss_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   004C =     76. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\iccv7avr715\lib\crtatmega.o	[ crtatmega.s ]
v100w.o	[ v100w.c ]
D6203A.o	[ D6203A.c ]
ADC.o	[ ADC.c ]
altera.o	[ altera.c ]
eeprom.o	[ eeprom.c ]
cs84xx.o	[ cs84xx.c ]
CAN.o	[ CAN.c ]
<library>	[ gpushx.s, gpushz.s, gpusha.s, gpushb.s, struct.s, eepromrm169.s, eepromwm169.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

