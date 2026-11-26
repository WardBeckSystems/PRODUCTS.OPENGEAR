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
                           idata   0294   024F =    591. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0294  __idata_start
       04E3  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   04E4   54B4 =  21684. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0272  __start
       0272  __text_start
       0292  _exit
       0293  _wait
       029B  _adc_init
       02A6  _port_init
       02BD  _watchdog_init
       02C2  _initialization
       02DC  _init_CS8416
       02F4  _CS8416_write_ALL
       0305  _CS8416_write1
       0314  _CS8416_write2
       0323  _CS8416_write_data
       0336  _CS8416_read1
       0349  _CS8416_read2
       035C  _CS8416_read_data
       036C  _RESET_CS8416
       03C3  _CS8416_READ_LOCK_ALL
       03D9  _AD_CONVERTER_RESULT
       0402  _AD_CONVERTER_SETUP
       0436  _ADDRESS_TABLE
       051C  _DATA_INITIALIZATION
       0529  _MODE_SELECTOR
       0554  _REFRESH_LEDS
       059D  _INVERT_DATA
       05A9  _PARAMETER_UPDATE
       0623  _main
       066E  _PROCESS_MODES
       0699  _PROCESS_EQ_PUSHBUTTONS
       06A0  _READ_SWITCHES
       06AC  _TRANSLATE_SWITCHES
       06C5  _DEBOUNCE_PUSHBUTTONS
       06D9  _TRANSLATE_EQ_PUSHBUTTONS
       06F5  _ALTERA_RESET
       06FF  _ALTERA_write
       0710  _write_data
       0723  _ALTERA_read
       0777  _read_data
       0787  _read_data1
       0797  _read_data2
       07A7  _can_rx_isr
       08A8  _CANRX
       097D  _getMessageCrc
       09AF  _CANreset
       0BB5  _CANinit
       0BD5  _DATA_SETUP
       0DB7  _CANTX
       0E7D  _CAN_TX_TIMER
       0FE4  _DASHBOARD_RESPONSE_SETUP
       2C43  empy16s
       2C53  pop_xgset003C
       2C58  pop_xgsetF0FC
       2C63  push_xgsetF0FC
       2C65  push_xgset30FC
       2C67  push_xgset00FC
       2C69  push_xgset003C
       2C6E  push_xgset300C
       2C73  pop_xgset300C
       2C78  push_xgsetF000
       2C7D  pop_xgsetF000
       2C82  push_xgsetF00C
       2C89  pop_xgsetF00C
       2C90  push_xgset303C
       2C97  pop_xgset303C
       2C9E  push_lset
       2CB5  pop_lset
       2CCC  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   024F =    591. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  _lock_status
       0100  __data_start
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
       011D  _reboot_device
       011E  _CAN_FRAME_ID_LOW
       0120  _CAN_FRAME_ID_HIGH
       0122  _receptions
       0123  _allow_tx
       0124  _command_response
       0125  _initial_start
       0126  _time_elasped
       012A  _timer_constant
       012E  _message_index
       012F  _parameter_change
       0130  _parameter_refresh
       0131  _parameter_tx_complete
       0132  _MenuName_Message
       0140  _MenuName1_Message
       0152  _MenuName0_Message
       0162  _Menu1OID_Message
       016E  _Menu0OID_Message
       017A  _MenuSet_Message
       0185  _MenuSet1_Message
       0191  _ParamOIDS_Message
       01A9  _ParamProductName_Message
       01B4  _ParamManuName_Message
       01CA  _ParamBoardRev_Message
       01D4  _ParamSoftwareRev_Message
       01DD  _ParameterProduct_Message
       01F2  _ParameterManu_Message
       020C  _ParameterBoard_Message
       0223  _ParameterSoftware_Message
       023D  _Parameter1_Message
       0263  _Parameter2_Message
       0289  _Parameter3_Message
       02C3  _Parameter4_Message
       02FD  _Parameter5_Message
       0326  _Parameter6_Message
       034F  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   034F   01AB =    427. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       034F  _pushbuttons
       034F  __bss_start
       0350  _pb_counter
       0351  _pb_release
       0352  _Astatus
       0353  _ALTERA18
       0354  _ALTERA17
       0355  _ALTERA16
       0356  _ALTERA15
       0357  _ALTERA14
       0358  _ALTERA13
       0359  _ALTERA12
       035A  _ALTERA11
       035B  _ALTERA10
       035C  _ALTERA9
       035D  _ALTERA8
       035E  _ALTERA7
       035F  _ALTERA6
       0360  _ALTERA5
       0361  _ALTERA4
       0362  _ALTERA3
       0363  _ALTERA2
       0364  _ALTERA1
       0365  _MOb_buffer
       0437  _ParamManuName
       043B  _ParamSoftwareRev
       043F  _ParamBoardRev
       0443  _ParamProductName
       0447  _ParameterManu
       044B  _ParameterSoftware
       044F  _ParameterBoard
       0453  _ParameterProduct
       0457  _MenuName1
       045B  _MenuName0
       045F  _MenuName
       0463  _MenuSet1
       0467  _MenuSet
       046B  _Menu1OID
       046F  _Menu0OID
       0473  _ParamOIDS
       0477  _Parameter6
       047B  _Parameter5
       047F  _Parameter4
       0483  _Parameter3
       0487  _Parameter2
       048B  _Parameter1
       048F  _message_test_buffer
       04F3  _mob_temp
       04F4  _frame_count
       04F5  _flags
       04F6  _length
       04F7  _message_type_response
       04F8  _message_type
       04F9  _destination_address
       04FA  __bss_end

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

