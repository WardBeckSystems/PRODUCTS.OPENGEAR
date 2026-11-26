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
                           idata   0294   01A2 =    418. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0294  __idata_start
       0436  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0436   3DF6 =  15862. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       021B  __start
       021B  __text_start
       023B  _exit
       023C  _wait
       0244  _adc_init
       024F  _port_init
       0266  _watchdog_init
       026B  _initialization
       0285  _init_CS8416
       029D  _CS8416_write_ALL
       02AE  _CS8416_write1
       02BD  _CS8416_write2
       02CC  _CS8416_write_data
       02DF  _CS8416_read1
       02F2  _CS8416_read2
       0305  _CS8416_read_data
       0315  _RESET_CS8416
       036C  _CS8416_READ_LOCK_ALL
       0382  _AD_CONVERTER_RESULT
       03AB  _AD_CONVERTER_SETUP
       03DF  _ADDRESS_TABLE
       04C5  _DATA_INITIALIZATION
       04D2  _MODE_SELECTOR
       04E5  _REFRESH_LEDS
       052E  _INVERT_DATA
       053A  _PARAMETER_UPDATE
       0594  _main
       05D8  _PROCESS_MODES
       0603  _PROCESS_EQ_PUSHBUTTONS
       060A  _READ_SWITCHES
       0616  _TRANSLATE_SWITCHES
       062F  _DEBOUNCE_PUSHBUTTONS
       0643  _TRANSLATE_EQ_PUSHBUTTONS
       065F  _ALTERA_RESET
       0669  _ALTERA_write
       067A  _write_data
       068D  _ALTERA_read
       06E1  _read_data
       06F1  _read_data1
       0701  _read_data2
       0711  _can_rx_isr
       0812  _CANRX
       08E7  _getMessageCrc
       0919  _CANreset
       0B1F  _CANinit
       0B3F  _DATA_SETUP
       0C5D  _CANTX
       0D23  _CAN_TX_TIMER
       0E46  _DASHBOARD_RESPONSE_SETUP
       208D  empy16s
       209D  pop_xgset003C
       20A2  pop_xgsetF0FC
       20AD  push_xgsetF0FC
       20AF  push_xgset30FC
       20B1  push_xgset00FC
       20B3  push_xgset003C
       20B8  push_xgset300C
       20BD  pop_xgset300C
       20C2  push_xgsetF000
       20C7  pop_xgsetF000
       20CC  push_xgsetF00C
       20D3  pop_xgsetF00C
       20DA  push_xgset303C
       20E1  pop_xgset303C
       20E8  push_lset
       20FF  pop_lset
       2116  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   01A2 =    418. bytes (rel,con,ram)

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
       0190  _Parameter1_Message
       01B6  _Parameter2_Message
       01DC  _Parameter3_Message
       0216  _Parameter4_Message
       0250  _Parameter5_Message
       0279  _Parameter6_Message
       02A2  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   02A2   0187 =    391. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       02A2  _pushbuttons
       02A2  __bss_start
       02A3  _pb_counter
       02A4  _pb_release
       02A5  _Astatus
       02A6  _ALTERA18
       02A7  _ALTERA17
       02A8  _ALTERA16
       02A9  _ALTERA15
       02AA  _ALTERA14
       02AB  _ALTERA13
       02AC  _ALTERA12
       02AD  _ALTERA11
       02AE  _ALTERA10
       02AF  _ALTERA9
       02B0  _ALTERA8
       02B1  _ALTERA7
       02B2  _ALTERA6
       02B3  _ALTERA5
       02B4  _ALTERA4
       02B5  _ALTERA3
       02B6  _ALTERA2
       02B7  _ALTERA1
       02B8  _MOb_buffer
       038A  _MenuName1
       038E  _MenuName0
       0392  _MenuName
       0396  _MenuSet1
       039A  _MenuSet
       039E  _Menu1OID
       03A2  _ParamOIDS
       03A6  _Parameter6
       03AA  _Parameter5
       03AE  _Parameter4
       03B2  _Parameter3
       03B6  _Parameter2
       03BA  _Parameter1
       03BE  _message_test_buffer
       0422  _mob_temp
       0423  _frame_count
       0424  _flags
       0425  _length
       0426  _message_type_response
       0427  _message_type
       0428  _destination_address
       0429  __bss_end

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

