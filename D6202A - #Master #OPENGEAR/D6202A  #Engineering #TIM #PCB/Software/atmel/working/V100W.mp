NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             lit   0094   04FE =   1278. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0094  _MenuName_Message
       0094  __lit_start
       00A2  _MenuName1_Message
       00B4  _MenuName0_Message
       00C4  _Menu1OID_Message
       00D0  _Menu0OID_Message
       00E0  _Menu2OID_Message
       00EA  _MenuSet_Message
       00F5  _MenuSet1_Message
       0101  _ParamOIDS_Message
       011F  _ParamProductName_Message
       012A  _ParamName_Message
       0158  _ParamManuName_Message
       016E  _ParamWebsite_Message
       0184  _ParameterWebsite_Message
       0199  _ParameterProduct_Message
       01AE  _ParameterName_Message
       01C0  _ParameterManu_Message
       01DA  _ParameterBoard_Message
       01F1  _ParameterSoftware_Message
       020B  _Parameter21_Message
       0234  _Parameter22_Message
       025D  _Parameter24_Message
       02CC  _Parameter31_Message
       0306  _Parameter32_Message
       0340  _Parameter33_Message
       0369  _Parameter34_Message
       0392  _crcTable
       0592  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   0592   0122 =    290. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0592  __idata_start
       06B4  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   06B4   4CB0 =  19632. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       035A  __start
       035A  __text_start
       037A  _exit
       037B  _wait
       0383  _port_init
       0399  _watchdog_init
       039E  _initialization
       03BB  _init_CS8416
       03D3  _CS8416_write_ALL
       03E4  _CS8416_write1
       03F3  _CS8416_write2
       0402  _CS8416_write_data
       0415  _CS8416_read1
       0428  _CS8416_read2
       043B  _CS8416_read_data
       044B  _RESET_CS8416
       04A2  _CS8416_READ_LOCK_ALL
       04B8  _DATA_INITIALIZATION
       04C5  _MODE_SELECTOR
       04F0  _REFRESH_LEDS
       0539  _INVERT_DATA
       0545  _main
       05A9  _adc_init
       05B4  _AD_CONVERTER_RESULT
       05DD  _AD_CONVERTER_SETUP
       0611  _ADDRESS_TABLE
       06F7  _PROCESS_MODES
       0722  _PROCESS_EQ_PUSHBUTTONS
       0729  _READ_SWITCHES
       0735  _TRANSLATE_SWITCHES
       074E  _DEBOUNCE_PUSHBUTTONS
       0762  _TRANSLATE_EQ_PUSHBUTTONS
       077E  _ALTERA_write
       0791  _PARAMETER_UPDATE
       081D  _DATA_SETUP
       0AA7  _CAN_TX_TIMER
       0D8B  _DASHBOARD_RESPONSE_SETUP
       1B79  _EEPROM_initialization
       1B7D  _SAVE_DATA
       1B8D  _READ_BOARD_ISSUE
       1B9F  _timer0_init
       1BAD  _timer0_ovf_isr
       1C0A  _timer1_init
       1C2D  _timer1_ovf_isr
       1CB2  _can_rx_isr
       1EF4  _CANRX
       1FED  _getMessageCrc
       201F  _getMessageCrc1
       2051  _CANreset
       2299  _CANinit
       22B9  _MultiFrameMessageTransmission
       2503  _MultiFrameMessageTransmission1
       26E9  _CANTX
       27E7  _CANTX_BUFFER_CHECK
       283C  _MOB_ERROR_CHECKER
       2863  _CAN_FUNCTIONS
       2879  _ALTERA_RESET
       2883  _write_data
       2896  _read_data
       28A6  _read_data1
       28B6  _read_data2
       28C6  _ALTERA_read_write
       28E0  _ALTERA_read_write_data
       28FB  empy16s
       290B  pop_xgset003C
       2910  pop_xgsetF0FC
       291B  push_xgsetF0FC
       291D  push_xgset30FC
       291F  push_xgset00FC
       2921  push_xgset003C
       2926  push_xgset300C
       292B  pop_xgset300C
       2930  push_xgsetF000
       2935  pop_xgsetF000
       293A  push_xgsetF00C
       2941  pop_xgsetF00C
       2948  push_xgset303C
       294F  pop_xgset303C
       2956  push_lset
       296D  pop_lset
       2984  asgnblk
       299C  _EEPROMread_extIO
       29A1  _EEPROMwrite_extIO
       29B2  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0122 =    290. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  __data_start
       0100  _lock_status
       0101  _lock_counter
       0103  _eq1_active
       0104  _eq2_active
       0105  _eq_pushbuttons
       0106  _aes1_lock
       0107  _aes2_lock
       0108  _pb
       0109  _eq_refresh
       010A  _select1
       010B  _select2
       010C  _pselect1
       010D  _pselect2
       010E  _output_switch1
       010F  _output_switch2
       0110  _slot_address
       0111  _pslot_address
       0112  _mod_address
       0113  _ad_result
       0115  _ad_flag
       0116  _ad_counter
       0118  _counter
       0119  _board_revision
       011A  _paes1_lock
       011B  _paes2_lock
       011C  _peq1_active
       011D  _peq2_active
       011E  _signal_status_change
       011F  _ParamBoardRev_Message
       0129  _ParamSoftwareRev_Message
       0132  _parameter_change
       0133  _parameter_refresh
       0134  _parameter_tx_complete
       0135  _destination_address
       0136  _message_type
       0137  _message_type_response
       0138  _length
       0139  _flags
       013A  _frame_count
       013B  _mob_temp
       013C  _allow_tx
       013D  _command_response
       013E  _initial_start
       013F  _time_elasped
       0143  _timer_constant
       0147  _message_index
       0148  _MOB_test_buffer
       01AC  _MOB_test_index
       01AD  _MOB_read_buffer
       0211  _source_test_index
       0212  _canbus_status
       0213  _canbus_status_page_hold
       0214  _reboot_device
       0215  _pointer_index
       0216  _interrupt_counter
       0218  _dashboard_initializing
       0219  _tx_interrupt_counter
       021B  _can_data_rx
       021D  _dashboard_index
       021E  _MOB_error_counter
       0220  _MOB_buffer_free
       0221  _MOB_error
       0222  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0222   0343 =    835. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0222  __bss_start
       0222  _pushbuttons
       0223  _pb_counter
       0224  _pb_release
       0225  _Astatus
       0226  _ParameterWebsite
       022A  _ParamWebsite
       022E  _ParameterName
       0232  _ParamName
       0236  _ParamManuName
       023A  _ParamSoftwareRev
       023E  _ParamBoardRev
       0242  _ParamProductName
       0246  _ParameterManu
       024A  _ParameterSoftware
       024E  _ParameterBoard
       0252  _ParameterProduct
       0256  _MenuName1
       025A  _MenuName0
       025E  _MenuName
       0262  _MenuSet1
       0266  _MenuSet
       026A  _Menu2OID
       026E  _Menu1OID
       0272  _Menu0OID
       0276  _ParamOIDS
       027A  _Parameter34
       027E  _Parameter33
       0282  _Parameter32
       0286  _Parameter31
       028A  _Parameter24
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
       02A8  _MOb_buffer
       0389  _CANPAGE_temp
       038A  _dashboard_counter_buffer
       0452  _canbus_status_buffer
       0461  _message_test_buffer
       04C5  _ALTERA_BUFFER_in
       0515  _ALTERA_BUFFER_out
       0565  __bss_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   004C =     76. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\iccv7avr\lib\crtatmega.o	[ crtatmega.s ]
v100w.o	[ v100w.c ]
ADC.o	[ ADC.c ]
D6202A.o	[ D6202A.c ]
eeprom.o	[ eeprom.c ]
CAN_mod.o	[ CAN_mod.c ]
altera.o	[ altera.c ]
<library>	[ emul16s.s, gpop2.s, gpop5.s, gpush.s, gpushx.s, gpushy.s, gpushz.s, gpusha.s, lpush.s, struct.s, eepromrm169.s ]
[ eepromwm169.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

