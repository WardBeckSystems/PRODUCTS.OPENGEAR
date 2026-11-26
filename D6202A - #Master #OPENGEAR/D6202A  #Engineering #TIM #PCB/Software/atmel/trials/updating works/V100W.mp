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
                           idata   0294   025F =    607. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0294  __idata_start
       04F3  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   04F4   4F9C =  20380. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       027A  __start
       027A  __text_start
       029A  _exit
       029B  _wait
       02A3  _adc_init
       02AE  _port_init
       02C5  _watchdog_init
       02CA  _initialization
       02E4  _init_CS8416
       02FC  _CS8416_write_ALL
       030D  _CS8416_write1
       031C  _CS8416_write2
       032B  _CS8416_write_data
       033E  _CS8416_read1
       0351  _CS8416_read2
       0364  _CS8416_read_data
       0374  _RESET_CS8416
       03CB  _CS8416_READ_LOCK_ALL
       03E1  _AD_CONVERTER_RESULT
       040A  _AD_CONVERTER_SETUP
       043E  _ADDRESS_TABLE
       0524  _DATA_INITIALIZATION
       0531  _MODE_SELECTOR
       0544  _REFRESH_LEDS
       058D  _INVERT_DATA
       0599  _PARAMETER_UPDATE
       05F3  _main
       0637  _PROCESS_MODES
       0662  _PROCESS_EQ_PUSHBUTTONS
       0669  _READ_SWITCHES
       0675  _TRANSLATE_SWITCHES
       068E  _DEBOUNCE_PUSHBUTTONS
       06A2  _TRANSLATE_EQ_PUSHBUTTONS
       06BE  _ALTERA_RESET
       06C8  _ALTERA_write
       06D9  _write_data
       06EC  _ALTERA_read
       0740  _read_data
       0750  _read_data1
       0760  _read_data2
       0770  _can_rx_isr
       0871  _CANRX
       0946  _getMessageCrc
       0978  _CANreset
       0B7E  _CANinit
       0B9E  _DATA_SETUP
       0D6C  _CANTX
       0E32  _CAN_TX_TIMER
       0FA1  _DASHBOARD_RESPONSE_SETUP
       29BF  empy16s
       29CF  pop_xgset003C
       29D4  pop_xgsetF0FC
       29DF  push_xgsetF0FC
       29E1  push_xgset30FC
       29E3  push_xgset00FC
       29E5  push_xgset003C
       29EA  push_xgset300C
       29EF  pop_xgset300C
       29F4  push_xgsetF000
       29F9  pop_xgsetF000
       29FE  push_xgsetF00C
       2A05  pop_xgsetF00C
       2A0C  push_xgset303C
       2A13  pop_xgset303C
       2A1A  push_lset
       2A31  pop_lset
       2A48  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   025F =    607. bytes (rel,con,ram)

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
       0110  _ad_result
       0112  _slot_address
       0113  _pslot_address
       0114  _ad_flag
       0115  _ad_counter
       0117  _counter
       0118  _mod_address
       0119  _CAN_FRAME_ID_LOW
       011B  _CAN_FRAME_ID_HIGH
       011D  _receptions
       011E  _allow_tx
       011F  _command_response
       0120  _initial_start
       0121  _time_elasped
       0125  _timer_constant
       0129  _message_index
       012A  _parameter_change
       012B  _parameter_refresh
       012C  _parameter_tx_complete
       012D  _MenuName_Message
       013B  _MenuName1_Message
       014D  _MenuName0_Message
       015D  _Menu1OID_Message
       0169  _MenuSet_Message
       0174  _MenuSet1_Message
       0180  _ParamOIDS_Message
       0190  _ParamProductName_Message
       019B  _ParamManuName_Message
       01A7  _ParamBoardRev_Message
       01B1  _ParamSoftwareRev_Message
       01BA  _ParameterProduct_Message
       01DA  _ParameterManu_Message
       0209  _ParameterBoard_Message
       022A  _ParameterSoftware_Message
       024D  _Parameter1_Message
       0273  _Parameter2_Message
       0299  _Parameter3_Message
       02D3  _Parameter4_Message
       030D  _Parameter5_Message
       0336  _Parameter6_Message
       035F  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   035F   01A7 =    423. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       035F  _pushbuttons
       035F  __bss_start
       0360  _pb_counter
       0361  _pb_release
       0362  _Astatus
       0363  _ALTERA18
       0364  _ALTERA17
       0365  _ALTERA16
       0366  _ALTERA15
       0367  _ALTERA14
       0368  _ALTERA13
       0369  _ALTERA12
       036A  _ALTERA11
       036B  _ALTERA10
       036C  _ALTERA9
       036D  _ALTERA8
       036E  _ALTERA7
       036F  _ALTERA6
       0370  _ALTERA5
       0371  _ALTERA4
       0372  _ALTERA3
       0373  _ALTERA2
       0374  _ALTERA1
       0375  _MOb_buffer
       0447  _ParamManuName
       044B  _ParamSoftwareRev
       044F  _ParamBoardRev
       0453  _ParamProductName
       0457  _ParameterManu
       045B  _ParameterSoftware
       045F  _ParameterBoard
       0463  _ParameterProduct
       0467  _MenuName1
       046B  _MenuName0
       046F  _MenuName
       0473  _MenuSet1
       0477  _MenuSet
       047B  _Menu1OID
       047F  _ParamOIDS
       0483  _Parameter6
       0487  _Parameter5
       048B  _Parameter4
       048F  _Parameter3
       0493  _Parameter2
       0497  _Parameter1
       049B  _message_test_buffer
       04FF  _mob_temp
       0500  _frame_count
       0501  _flags
       0502  _length
       0503  _message_type_response
       0504  _message_type
       0505  _destination_address
       0506  __bss_end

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

