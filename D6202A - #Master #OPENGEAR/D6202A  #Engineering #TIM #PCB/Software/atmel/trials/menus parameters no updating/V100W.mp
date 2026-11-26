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
                           idata   0294   00C7 =    199. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0294  __idata_start
       035B  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   035C   27DE =  10206. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       01AE  __start
       01AE  __text_start
       01CE  _exit
       01CF  _wait
       01D7  _adc_init
       01E2  _port_init
       01F9  _watchdog_init
       01FE  _initialization
       0218  _init_CS8416
       0230  _CS8416_write_ALL
       0241  _CS8416_write1
       0250  _CS8416_write2
       025F  _CS8416_write_data
       0272  _CS8416_read1
       0285  _CS8416_read2
       0298  _CS8416_read_data
       02A8  _RESET_CS8416
       02FF  _CS8416_READ_LOCK_ALL
       0315  _AD_CONVERTER_RESULT
       033E  _AD_CONVERTER_SETUP
       0372  _ADDRESS_TABLE
       0458  _DATA_INITIALIZATION
       0465  _MODE_SELECTOR
       0478  _REFRESH_LEDS
       04B1  _INVERT_DATA
       04BD  _main
       0500  _PROCESS_MODES
       052B  _PROCESS_EQ_PUSHBUTTONS
       0532  _READ_SWITCHES
       053E  _TRANSLATE_SWITCHES
       0557  _DEBOUNCE_PUSHBUTTONS
       056B  _TRANSLATE_EQ_PUSHBUTTONS
       0587  _ALTERA_RESET
       0591  _ALTERA_write
       05A2  _write_data
       05B5  _ALTERA_read
       0609  _read_data
       0619  _read_data1
       0629  _read_data2
       0639  _can_rx_isr
       073A  _CANRX
       080F  _getMessageCrc
       0841  _CANreset
       0A47  _CANinit
       0A67  _DATA_SETUP
       0B1A  _CANTX
       0BE1  _CAN_TX_TIMER
       0C7D  _DASHBOARD_RESPONSE_SETUP
       1514  empy16s
       1524  pop_xgset003C
       1529  pop_xgsetF0FC
       1534  push_xgsetF0FC
       1536  push_xgset30FC
       1538  push_xgset00FC
       153A  push_xgset003C
       153F  push_xgset300C
       1544  pop_xgset300C
       1549  push_xgsetF000
       154E  pop_xgsetF000
       1553  push_xgsetF00C
       155A  pop_xgsetF00C
       1561  push_xgset303C
       1568  pop_xgset303C
       156F  push_lset
       1586  pop_lset
       159D  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   00C7 =    199. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  __data_start
       0100  _lock_status
       0101  _lock_counter
       0103  _eq1_active
       0104  _eq2_active
       0105  _eq_pushbuttons
       0106  _pb
       0107  _eq_refresh
       0108  _select1
       0109  _select2
       010A  _ad_result
       010C  _slot_address
       010D  _pslot_address
       010E  _ad_flag
       010F  _ad_counter
       0111  _counter
       0112  _mod_address
       0113  _CAN_FRAME_ID_LOW
       0115  _CAN_FRAME_ID_HIGH
       0117  _receptions
       0118  _allow_tx
       0119  _command_response
       011A  _initial_start
       011B  _time_elasped
       011F  _timer_constant
       0123  _message_index
       0124  _MenuName_Message
       0132  _MenuName1_Message
       0144  _MenuName0_Message
       0154  _MenuSet_Message
       015F  _MenuSet1_Message
       016B  _ParamOIDS_Message
       017B  _Parameter1_Message
       01A1  _Parameter2_Message
       01C7  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   01C7   0172 =    370. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       01C7  _pushbuttons
       01C7  __bss_start
       01C8  _pb_counter
       01C9  _pb_release
       01CA  _Astatus
       01CB  _ALTERA18
       01CC  _ALTERA17
       01CD  _ALTERA16
       01CE  _ALTERA15
       01CF  _ALTERA14
       01D0  _ALTERA13
       01D1  _ALTERA12
       01D2  _ALTERA11
       01D3  _ALTERA10
       01D4  _ALTERA9
       01D5  _ALTERA8
       01D6  _ALTERA7
       01D7  _ALTERA6
       01D8  _ALTERA5
       01D9  _ALTERA4
       01DA  _ALTERA3
       01DB  _ALTERA2
       01DC  _ALTERA1
       01DD  _MOb_buffer
       02AF  _MenuName1
       02B3  _MenuName0
       02B7  _MenuName
       02BB  _MenuSet1
       02BF  _MenuSet
       02C3  _ParamOIDS
       02C7  _Parameter2
       02CB  _Parameter1
       02CF  _message_test_buffer
       0333  _mob_temp
       0334  _frame_count
       0335  _flags
       0336  _length
       0337  _message_type
       0338  _destination_address
       0339  __bss_end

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

