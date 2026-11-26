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
                           idata   0294   00B9 =    185. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0294  __idata_start
       034D  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   034E   29D4 =  10708. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       01A7  __start
       01A7  __text_start
       01C7  _exit
       01C8  _wait
       01D0  _adc_init
       01DB  _port_init
       01F2  _watchdog_init
       01F7  _initialization
       0211  _init_CS8416
       0229  _CS8416_write_ALL
       023A  _CS8416_write1
       0249  _CS8416_write2
       0258  _CS8416_write_data
       026B  _CS8416_read1
       027E  _CS8416_read2
       0291  _CS8416_read_data
       02A1  _RESET_CS8416
       02F8  _CS8416_READ_LOCK_ALL
       030E  _AD_CONVERTER_RESULT
       0337  _AD_CONVERTER_SETUP
       036B  _ADDRESS_TABLE
       0451  _DATA_INITIALIZATION
       045E  _MODE_SELECTOR
       0471  _REFRESH_LEDS
       04AA  _INVERT_DATA
       04B6  _main
       04F9  _PROCESS_MODES
       0524  _PROCESS_EQ_PUSHBUTTONS
       052B  _READ_SWITCHES
       0537  _TRANSLATE_SWITCHES
       0550  _DEBOUNCE_PUSHBUTTONS
       0564  _TRANSLATE_EQ_PUSHBUTTONS
       0580  _ALTERA_RESET
       058A  _ALTERA_write
       059B  _write_data
       05AE  _ALTERA_read
       0602  _read_data
       0612  _read_data1
       0622  _read_data2
       0632  _can_rx_isr
       0733  _CANRX
       0808  _getMessageCrc
       083A  _CANreset
       0A40  _CANinit
       0A60  _DATA_SETUP
       0AFC  _CANTX
       0BC3  _CAN_TX_TIMER
       0C84  _DASHBOARD_RESPONSE_SETUP
       1608  empy16s
       1618  pop_xgset003C
       161D  pop_xgsetF0FC
       1628  push_xgsetF0FC
       162A  push_xgset30FC
       162C  push_xgset00FC
       162E  push_xgset003C
       1633  push_xgset300C
       1638  pop_xgset300C
       163D  push_xgsetF000
       1642  pop_xgsetF000
       1647  push_xgsetF00C
       164E  pop_xgsetF00C
       1655  push_xgset303C
       165C  pop_xgset303C
       1663  push_lset
       167A  pop_lset
       1691  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   00B9 =    185. bytes (rel,con,ram)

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
       0162  _MenuSet1_Message
       016D  _Parameter1_Message
       0193  _Parameter2_Message
       01B9  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   01B9   016E =    366. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       01B9  _pushbuttons
       01B9  __bss_start
       01BA  _pb_counter
       01BB  _pb_release
       01BC  _Astatus
       01BD  _ALTERA18
       01BE  _ALTERA17
       01BF  _ALTERA16
       01C0  _ALTERA15
       01C1  _ALTERA14
       01C2  _ALTERA13
       01C3  _ALTERA12
       01C4  _ALTERA11
       01C5  _ALTERA10
       01C6  _ALTERA9
       01C7  _ALTERA8
       01C8  _ALTERA7
       01C9  _ALTERA6
       01CA  _ALTERA5
       01CB  _ALTERA4
       01CC  _ALTERA3
       01CD  _ALTERA2
       01CE  _ALTERA1
       01CF  _MOb_buffer
       02A1  _MenuName1
       02A5  _MenuName0
       02A9  _MenuName
       02AD  _MenuSet1
       02B1  _MenuSet
       02B5  _Parameter2
       02B9  _Parameter1
       02BD  _message_test_buffer
       0321  _mob_temp
       0322  _frame_count
       0323  _flags
       0324  _length
       0325  _message_type
       0326  _destination_address
       0327  __bss_end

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

