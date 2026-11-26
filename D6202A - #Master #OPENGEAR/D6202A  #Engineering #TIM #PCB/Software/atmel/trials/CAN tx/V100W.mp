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
                           idata   0294   0018 =     24. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0294  __idata_start
       02AC  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   02AC   114C =   4428. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0156  __start
       0156  __text_start
       0176  _exit
       0177  _wait
       017F  _adc_init
       018A  _port_init
       01A1  _watchdog_init
       01A6  _initialization
       01C0  _init_CS8416
       01D8  _CS8416_write_ALL
       01E9  _CS8416_write1
       01F8  _CS8416_write2
       0207  _CS8416_write_data
       021A  _CS8416_read1
       022D  _CS8416_read2
       0240  _CS8416_read_data
       0250  _RESET_CS8416
       02A7  _CS8416_READ_LOCK_ALL
       02BD  _AD_CONVERTER_RESULT
       02E6  _AD_CONVERTER_SETUP
       031A  _ADDRESS_TABLE
       0400  _DATA_INITIALIZATION
       040D  _MODE_SELECTOR
       0420  _REFRESH_LEDS
       0459  _INVERT_DATA
       0465  _main
       04AD  _PROCESS_MODES
       04D8  _PROCESS_EQ_PUSHBUTTONS
       04DF  _READ_SWITCHES
       04EB  _TRANSLATE_SWITCHES
       0504  _DEBOUNCE_PUSHBUTTONS
       0518  _TRANSLATE_EQ_PUSHBUTTONS
       0534  _ALTERA_RESET
       053E  _ALTERA_write
       054F  _write_data
       0562  _ALTERA_read
       05B6  _read_data
       05C6  _read_data1
       05D6  _read_data2
       05E6  _can_rx_isr
       06E8  _CANRX
       0772  _getMessageCrc
       07A0  _CANreset
       0844  _CANinit
       0860  _CAN_FRAME_ID_SETUP
       08A2  _CANTX
       0963  _CANTX_check
       097C  empy16s
       098C  pop_xgset003C
       0991  pop_xgset30FC
       099A  push_xgsetF0FC
       099C  push_xgset30FC
       099E  push_xgset00FC
       09A0  push_xgset003C
       09A5  push_xgset300C
       09AA  pop_xgset300C
       09AF  push_xgsetF000
       09B4  pop_xgsetF000
       09B9  push_xgset303C
       09C0  pop_xgset303C
       09C7  push_lset
       09DE  pop_lset
       09F5  lsl16
       09FC  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0018 =     24. bytes (rel,con,ram)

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
       0117  _allow_tx
       0118  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0118   00E8 =    232. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0118  _pushbuttons
       0118  __bss_start
       0119  _pb_counter
       011A  _pb_release
       011B  _Astatus
       011C  _ALTERA18
       011D  _ALTERA17
       011E  _ALTERA16
       011F  _ALTERA15
       0120  _ALTERA14
       0121  _ALTERA13
       0122  _ALTERA12
       0123  _ALTERA11
       0124  _ALTERA10
       0125  _ALTERA9
       0126  _ALTERA8
       0127  _ALTERA7
       0128  _ALTERA6
       0129  _ALTERA5
       012A  _ALTERA4
       012B  _ALTERA3
       012C  _ALTERA2
       012D  _ALTERA1
       012E  _MOb_buffer
       0200  __bss_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   004C =     76. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\iccv7avr\lib\crtatmega.o	[ crtatmega.s ]
v100w.o	[ v100w.c ]
D6201A.o	[ D6201A.c ]
CAN.o	[ CAN.c ]
<library>	[ emul16s.s, gpop2.s, gpop4.s, gpush.s, gpushx.s, gpushy.s, gpusha.s, lpush.s, lsl16.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

