NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             lit   0094   0500 =   1280. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0094  _crcTable
       0094  __lit_start
       0294  _MenuName_Message
       02A2  _MenuName1_Message
       02B4  _MenuName0_Message
       02C4  _Menu1OID_Message
       02D0  _Menu0OID_Message
       02E0  _Menu2OID_Message
       02EA  _MenuSet_Message
       02F5  _MenuSet1_Message
       0301  _ParamOIDS_Message
       031F  _ParamProductName_Message
       032A  _ParamName_Message
       035A  _ParamManuName_Message
       0370  _ParamWebsite_Message
       0386  _ParameterWebsite_Message
       039B  _ParameterProduct_Message
       03B0  _ParameterName_Message
       03C2  _ParameterManu_Message
       03DC  _ParameterBoard_Message
       03F3  _ParameterSoftware_Message
       040D  _Parameter21_Message
       0436  _Parameter22_Message
       045F  _Parameter24_Message
       04CE  _Parameter31_Message
       0508  _Parameter32_Message
       0542  _Parameter33_Message
       056B  _Parameter34_Message
       0594  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   0594   0122 =    290. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0594  __idata_start
       06B6  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   06B6   4DA8 =  19880. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       035B  __text_start
       035B  __start
       037B  _exit
       037C  _wait
       0384  _port_init
       039A  _watchdog_init
       039F  _initialization
       03BC  _init_CS8416
       03D4  _CS8416_write_ALL
       03E5  _CS8416_write1
       03F4  _CS8416_write2
       0403  _CS8416_write_data
       0416  _CS8416_read1
       0429  _CS8416_read2
       043C  _CS8416_read_data
       044C  _RESET_CS8416
       04A3  _CS8416_READ_LOCK_ALL
       04B9  _DATA_INITIALIZATION
       04C6  _MODE_SELECTOR
       04F1  _REFRESH_LEDS
       053A  _INVERT_DATA
       0546  _main
       05AA  _adc_init
       05B5  _AD_CONVERTER_RESULT
       05DE  _AD_CONVERTER_SETUP
       0612  _ADDRESS_TABLE
       06F8  _EEPROM_initialization
       06FC  _SAVE_DATA
       070C  _READ_BOARD_ISSUE
       071E  _timer0_init
       072C  _timer0_ovf_isr
       0789  _timer1_init
       07AC  _timer1_ovf_isr
       0831  _can_rx_isr
       0A73  _CANRX
       0B6C  _getMessageCrc
       0B9E  _getMessageCrc1
       0BD0  _CANreset
       0E18  _CANinit
       0E38  _MultiFrameMessageTransmission
       1082  _MultiFrameMessageTransmission1
       1268  _CANTX
       1366  _CANTX_BUFFER_CHECK
       13BB  _MOB_ERROR_CHECKER
       13E2  _CAN_FUNCTIONS
       13F8  _ALTERA_RESET
       1402  _write_data
       1415  _read_data
       1425  _read_data1
       1435  _read_data2
       1445  _ALTERA_read_write
       145F  _ALTERA_read_write_data
       147A  _PROCESS_MODES
       14A5  _PROCESS_EQ_PUSHBUTTONS
       14AC  _READ_SWITCHES
       14B8  _TRANSLATE_SWITCHES
       14D1  _DEBOUNCE_PUSHBUTTONS
       14E5  _TRANSLATE_EQ_PUSHBUTTONS
       1501  _ALTERA_write
       1514  _PARAMETER_UPDATE
       15A0  _DATA_SETUP
       182A  _CAN_TX_TIMER
       1B0E  _DASHBOARD_RESPONSE_SETUP
       2978  empy16s
       2988  pop_xgset003C
       298D  pop_xgsetF0FC
       2998  push_xgsetF0FC
       299A  push_xgset30FC
       299C  push_xgset00FC
       299E  push_xgset003C
       29A3  push_xgset300C
       29A8  pop_xgset300C
       29AD  push_xgsetF000
       29B2  pop_xgsetF000
       29B7  push_xgsetF00C
       29BE  pop_xgsetF00C
       29C5  push_xgset303C
       29CC  pop_xgset303C
       29D3  push_lset
       29EA  pop_lset
       2A01  asgnblk
       2A19  _EEPROMread_extIO
       2A1E  _EEPROMwrite_extIO
       2A2F  __text_end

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
       0119  _destination_address
       011A  _message_type
       011B  _message_type_response
       011C  _length
       011D  _flags
       011E  _frame_count
       011F  _mob_temp
       0120  _allow_tx
       0121  _command_response
       0122  _initial_start
       0123  _time_elasped
       0127  _timer_constant
       012B  _message_index
       012C  _MOB_test_buffer
       0190  _MOB_test_index
       0191  _MOB_read_buffer
       01F5  _source_test_index
       01F6  _canbus_status
       01F7  _canbus_status_page_hold
       01F8  _reboot_device
       01F9  _pointer_index
       01FA  _interrupt_counter
       01FC  _dashboard_initializing
       01FD  _tx_interrupt_counter
       01FF  _can_data_rx
       0201  _dashboard_index
       0202  _MOB_error_counter
       0204  _MOB_buffer_free
       0205  _MOB_error
       0206  _board_revision
       0207  _paes1_lock
       0208  _paes2_lock
       0209  _peq1_active
       020A  _peq2_active
       020B  _signal_status_change
       020C  _ParamBoardRev_Message
       0216  _ParamSoftwareRev_Message
       021F  _parameter_change
       0220  _parameter_refresh
       0221  _parameter_tx_complete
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
       0226  _MOb_buffer
       0307  _CANPAGE_temp
       0308  _dashboard_counter_buffer
       03D0  _canbus_status_buffer
       03DF  _message_test_buffer
       0443  _ALTERA_BUFFER_in
       0493  _ALTERA_BUFFER_out
       04E3  _ParameterWebsite
       04E7  _ParamWebsite
       04EB  _ParameterName
       04EF  _ParamName
       04F3  _ParamManuName
       04F7  _ParamSoftwareRev
       04FB  _ParamBoardRev
       04FF  _ParamProductName
       0503  _ParameterManu
       0507  _ParameterSoftware
       050B  _ParameterBoard
       050F  _ParameterProduct
       0513  _MenuName1
       0517  _MenuName0
       051B  _MenuName
       051F  _MenuSet1
       0523  _MenuSet
       0527  _Menu2OID
       052B  _Menu1OID
       052F  _Menu0OID
       0533  _ParamOIDS
       0537  _Parameter34
       053B  _Parameter33
       053F  _Parameter32
       0543  _Parameter31
       0547  _Parameter24
       054B  _Parameter22
       054F  _Parameter21
       0553  _ALTERA18
       0554  _ALTERA17
       0555  _ALTERA16
       0556  _ALTERA15
       0557  _ALTERA14
       0558  _ALTERA13
       0559  _ALTERA12
       055A  _ALTERA11
       055B  _ALTERA10
       055C  _ALTERA9
       055D  _ALTERA8
       055E  _ALTERA7
       055F  _ALTERA6
       0560  _ALTERA5
       0561  _ALTERA4
       0562  _ALTERA3
       0563  _ALTERA2
       0564  _ALTERA1
       0565  __bss_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   004C =     76. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\iccv7avr\lib\crtatmega.o	[ crtatmega.s ]
v100w.o	[ v100w.c ]
ADC.o	[ ADC.c ]
eeprom.o	[ eeprom.c ]
CAN_mod.o	[ CAN_mod.c ]
altera.o	[ altera.c ]
D6201A.o	[ D6201A.c ]
<library>	[ emul16s.s, gpop2.s, gpop5.s, gpush.s, gpushx.s, gpushy.s, gpushz.s, gpusha.s, lpush.s, struct.s, eepromrm169.s ]
[ eepromwm169.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

