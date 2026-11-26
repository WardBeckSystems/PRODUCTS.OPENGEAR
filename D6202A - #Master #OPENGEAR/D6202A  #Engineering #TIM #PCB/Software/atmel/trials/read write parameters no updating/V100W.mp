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
                           idata   0294   0199 =    409. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0294  __idata_start
       042D  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   042E   3B96 =  15254. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0217  __start
       0217  __text_start
       0237  _exit
       0238  _wait
       0240  _adc_init
       024B  _port_init
       0262  _watchdog_init
       0267  _initialization
       0281  _init_CS8416
       0299  _CS8416_write_ALL
       02AA  _CS8416_write1
       02B9  _CS8416_write2
       02C8  _CS8416_write_data
       02DB  _CS8416_read1
       02EE  _CS8416_read2
       0301  _CS8416_read_data
       0311  _RESET_CS8416
       0368  _CS8416_READ_LOCK_ALL
       037E  _AD_CONVERTER_RESULT
       03A7  _AD_CONVERTER_SETUP
       03DB  _ADDRESS_TABLE
       04C1  _DATA_INITIALIZATION
       04CE  _MODE_SELECTOR
       04E1  _REFRESH_LEDS
       051A  _INVERT_DATA
       0526  _main
       0569  _PROCESS_MODES
       0594  _PROCESS_EQ_PUSHBUTTONS
       059B  _READ_SWITCHES
       05A7  _TRANSLATE_SWITCHES
       05C0  _DEBOUNCE_PUSHBUTTONS
       05D4  _TRANSLATE_EQ_PUSHBUTTONS
       05F0  _ALTERA_RESET
       05FA  _ALTERA_write
       060B  _write_data
       061E  _ALTERA_read
       0672  _read_data
       0682  _read_data1
       0692  _read_data2
       06A2  _can_rx_isr
       07A3  _CANRX
       0878  _getMessageCrc
       08AA  _CANreset
       0AB0  _CANinit
       0AD0  _DATA_SETUP
       0BEE  _CANTX
       0CB5  _CAN_TX_TIMER
       0D51  _DASHBOARD_RESPONSE_SETUP
       1F59  empy16s
       1F69  pop_xgset003C
       1F6E  pop_xgsetF0FC
       1F79  push_xgsetF0FC
       1F7B  push_xgset30FC
       1F7D  push_xgset00FC
       1F7F  push_xgset003C
       1F84  push_xgset300C
       1F89  pop_xgset300C
       1F8E  push_xgsetF000
       1F93  pop_xgsetF000
       1F98  push_xgsetF00C
       1F9F  pop_xgsetF00C
       1FA6  push_xgset303C
       1FAD  pop_xgset303C
       1FB4  push_lset
       1FCB  pop_lset
       1FE2  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0199 =    409. bytes (rel,con,ram)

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
       0154  _Menu1OID_Message
       0160  _MenuSet_Message
       016B  _MenuSet1_Message
       0177  _ParamOIDS_Message
       0187  _Parameter1_Message
       01AD  _Parameter2_Message
       01D3  _Parameter3_Message
       020D  _Parameter4_Message
       0247  _Parameter5_Message
       0270  _Parameter6_Message
       0299  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0299   0186 =    390. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0299  _pushbuttons
       0299  __bss_start
       029A  _pb_counter
       029B  _pb_release
       029C  _Astatus
       029D  _ALTERA18
       029E  _ALTERA17
       029F  _ALTERA16
       02A0  _ALTERA15
       02A1  _ALTERA14
       02A2  _ALTERA13
       02A3  _ALTERA12
       02A4  _ALTERA11
       02A5  _ALTERA10
       02A6  _ALTERA9
       02A7  _ALTERA8
       02A8  _ALTERA7
       02A9  _ALTERA6
       02AA  _ALTERA5
       02AB  _ALTERA4
       02AC  _ALTERA3
       02AD  _ALTERA2
       02AE  _ALTERA1
       02AF  _MOb_buffer
       0381  _MenuName1
       0385  _MenuName0
       0389  _MenuName
       038D  _MenuSet1
       0391  _MenuSet
       0395  _Menu1OID
       0399  _ParamOIDS
       039D  _Parameter6
       03A1  _Parameter5
       03A5  _Parameter4
       03A9  _Parameter3
       03AD  _Parameter2
       03B1  _Parameter1
       03B5  _message_test_buffer
       0419  _mob_temp
       041A  _frame_count
       041B  _flags
       041C  _length
       041D  _message_type
       041E  _destination_address
       041F  __bss_end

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

