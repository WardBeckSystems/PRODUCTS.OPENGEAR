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
                           idata   0294   0263 =    611. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0294  __idata_start
       04F7  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   04F8   5168 =  20840. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       027C  __start
       027C  __text_start
       029C  _exit
       029D  _wait
       02A5  _adc_init
       02B0  _port_init
       02C7  _watchdog_init
       02CC  _initialization
       02E6  _init_CS8416
       02FE  _CS8416_write_ALL
       030F  _CS8416_write1
       031E  _CS8416_write2
       032D  _CS8416_write_data
       0340  _CS8416_read1
       0353  _CS8416_read2
       0366  _CS8416_read_data
       0376  _RESET_CS8416
       03CD  _CS8416_READ_LOCK_ALL
       03E3  _AD_CONVERTER_RESULT
       040C  _AD_CONVERTER_SETUP
       0440  _ADDRESS_TABLE
       0526  _DATA_INITIALIZATION
       0533  _MODE_SELECTOR
       055E  _REFRESH_LEDS
       05A7  _INVERT_DATA
       05B3  _PARAMETER_UPDATE
       062D  _main
       0671  _PROCESS_MODES
       069C  _PROCESS_EQ_PUSHBUTTONS
       06A3  _READ_SWITCHES
       06AF  _TRANSLATE_SWITCHES
       06C8  _DEBOUNCE_PUSHBUTTONS
       06DC  _TRANSLATE_EQ_PUSHBUTTONS
       06F8  _ALTERA_RESET
       0702  _ALTERA_write
       0713  _write_data
       0726  _ALTERA_read
       077A  _read_data
       078A  _read_data1
       079A  _read_data2
       07AA  _can_rx_isr
       08AB  _CANRX
       0980  _getMessageCrc
       09B2  _CANreset
       0BB8  _CANinit
       0BD8  _DATA_SETUP
       0DA6  _CANTX
       0E6C  _CAN_TX_TIMER
       0FDB  _DASHBOARD_RESPONSE_SETUP
       2AA7  empy16s
       2AB7  pop_xgset003C
       2ABC  pop_xgsetF0FC
       2AC7  push_xgsetF0FC
       2AC9  push_xgset30FC
       2ACB  push_xgset00FC
       2ACD  push_xgset003C
       2AD2  push_xgset300C
       2AD7  pop_xgset300C
       2ADC  push_xgsetF000
       2AE1  pop_xgsetF000
       2AE6  push_xgsetF00C
       2AED  pop_xgsetF00C
       2AF4  push_xgset303C
       2AFB  pop_xgset303C
       2B02  push_lset
       2B19  pop_lset
       2B30  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0263 =    611. bytes (rel,con,ram)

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
       0108  _paes1_lock
       0109  _paes2_lock
       010A  _peq1_active
       010B  _peq2_active
       010C  _pb
       010D  _eq_refresh
       010E  _select1
       010F  _select2
       0110  _pselect1
       0111  _pselect2
       0112  _output_switch1
       0113  _output_switch2
       0114  _ad_result
       0116  _slot_address
       0117  _pslot_address
       0118  _ad_flag
       0119  _ad_counter
       011B  _counter
       011C  _mod_address
       011D  _CAN_FRAME_ID_LOW
       011F  _CAN_FRAME_ID_HIGH
       0121  _receptions
       0122  _allow_tx
       0123  _command_response
       0124  _initial_start
       0125  _time_elasped
       0129  _timer_constant
       012D  _message_index
       012E  _parameter_change
       012F  _parameter_refresh
       0130  _parameter_tx_complete
       0131  _MenuName_Message
       013F  _MenuName1_Message
       0151  _MenuName0_Message
       0161  _Menu1OID_Message
       016D  _MenuSet_Message
       0178  _MenuSet1_Message
       0184  _ParamOIDS_Message
       0194  _ParamProductName_Message
       019F  _ParamManuName_Message
       01AB  _ParamBoardRev_Message
       01B5  _ParamSoftwareRev_Message
       01BE  _ParameterProduct_Message
       01DE  _ParameterManu_Message
       020D  _ParameterBoard_Message
       022E  _ParameterSoftware_Message
       0251  _Parameter1_Message
       0277  _Parameter2_Message
       029D  _Parameter3_Message
       02D7  _Parameter4_Message
       0311  _Parameter5_Message
       033A  _Parameter6_Message
       0363  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0363   01A7 =    423. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0363  _pushbuttons
       0363  __bss_start
       0364  _pb_counter
       0365  _pb_release
       0366  _Astatus
       0367  _ALTERA18
       0368  _ALTERA17
       0369  _ALTERA16
       036A  _ALTERA15
       036B  _ALTERA14
       036C  _ALTERA13
       036D  _ALTERA12
       036E  _ALTERA11
       036F  _ALTERA10
       0370  _ALTERA9
       0371  _ALTERA8
       0372  _ALTERA7
       0373  _ALTERA6
       0374  _ALTERA5
       0375  _ALTERA4
       0376  _ALTERA3
       0377  _ALTERA2
       0378  _ALTERA1
       0379  _MOb_buffer
       044B  _ParamManuName
       044F  _ParamSoftwareRev
       0453  _ParamBoardRev
       0457  _ParamProductName
       045B  _ParameterManu
       045F  _ParameterSoftware
       0463  _ParameterBoard
       0467  _ParameterProduct
       046B  _MenuName1
       046F  _MenuName0
       0473  _MenuName
       0477  _MenuSet1
       047B  _MenuSet
       047F  _Menu1OID
       0483  _ParamOIDS
       0487  _Parameter6
       048B  _Parameter5
       048F  _Parameter4
       0493  _Parameter3
       0497  _Parameter2
       049B  _Parameter1
       049F  _message_test_buffer
       0503  _mob_temp
       0504  _frame_count
       0505  _flags
       0506  _length
       0507  _message_type_response
       0508  _message_type
       0509  _destination_address
       050A  __bss_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   004C =     76. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\iccv7avr\lib\crtatmega.o	[ crtatmega.s ]
v100w.o	[ v100w.c ]
D6201A.o	[ D6201A.c ]
CAN.o	[ CAN.c ]
<library>	[ emul16s.s, gpop2.s, gpop5.s, gpush.s, gpushx.s, gpushy.s, gpushz.s, gpusha.s, lpush.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

