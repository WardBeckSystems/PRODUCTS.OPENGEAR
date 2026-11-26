NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             lit   0094   0414 =   1044. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0094  __lit_start
       0094  _crcTable
       0294  _OWcrcTable
       04A8  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   04A8   0266 =    614. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       04A8  __idata_start
       070E  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   070E   4166 =  16742. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0387  __text_start
       0387  __start
       03A7  _exit
       03A8  _wait
       03B0  _port_init
       03C9  _watchdog_init
       03CE  _initialization
       03ED  _init_CS8416
       0405  _CS8416_write_ALL
       0416  _CS8416_write1
       0425  _CS8416_write2
       0434  _CS8416_write_data
       0447  _CS8416_read1
       045A  _CS8416_read2
       046D  _CS8416_read_data
       047D  _RESET_CS8416
       04D4  _CS8416_READ_LOCK_ALL
       04EA  _DATA_INITIALIZATION
       04F7  _MODE_SELECTOR
       0522  _REFRESH_LEDS
       056B  _INVERT_DATA
       0577  _PARAMETER_UPDATE
       05F1  _main
       0680  _PROCESS_MODES
       06AB  _PROCESS_EQ_PUSHBUTTONS
       06B2  _READ_SWITCHES
       06BE  _TRANSLATE_SWITCHES
       06D7  _DEBOUNCE_PUSHBUTTONS
       06EB  _TRANSLATE_EQ_PUSHBUTTONS
       0707  _ALTERA_RESET
       0711  _ALTERA_write
       0724  _ALTERA_read
       078A  _DATA_SETUP
       0982  _CAN_TX_TIMER
       0AEC  _DASHBOARD_RESPONSE_SETUP
       1345  _can_rx_isr
       1446  _CANRX
       151C  _getMessageCrc
       154E  _CANreset
       1754  _CANinit
       1773  _MultiFrameMessageTransmission
       187E  _CANTX
       1944  _adc_init
       194F  _AD_CONVERTER_RESULT
       1978  _AD_CONVERTER_SETUP
       19AC  _ADDRESS_TABLE
       1A92  _write_data
       1AA5  _read_data
       1AB5  _read_data1
       1AC5  _read_data2
       1AD5  _EEPROM_initialization
       1AD9  _SAVE_DATA
       1AE9  _getOWMessageCrc
       1B1D  _psu_serial_init
       1B22  _output_pin_init
       1B24  _input_pin_init
       1B26  _tickDelay
       1B2E  _tickDelayL
       1B38  _tickDelayC
       1B3E  _output
       1B4C  _input
       1B5A  _SetSpeed
       1C76  _OWTouchReset
       1C91  _OWWriteBit
       1CB4  _OWReadBit
       1CD4  _OWWriteByte
       1CE7  _OWReadByte
       1CFD  _OWTouchByte
       1D1C  _OWBlock
       1D36  _ConvertVoltageInit
       1D46  _ROMInit
       1D81  _ConvertVoltageAD
       1E15  _ConvertVoltageVD
       1EA9  _ConvertTemperature
       1F1A  _ConvertCurrent
       1F87  _ConvertOffset
       1FF4  _ConvertTemperature2Ascii
       2021  _ConvertVoltage2Ascii
       2055  _ConvertCurrent2Ascii
       20D9  _ISOLATE_ONES_DIGIT
       2103  _ISOLATE_TENS_DIGIT
       211C  _ISOLATE_HUNDREDS_DIGIT
       2128  mod16s
       212C  div16s
       2146  mod16u
       2148  div16u
       2149  xdiv16u
       2162  div32u
       2164  mod32u
       2168  div32s
       216A  mod32s
       2196  long_div_prolog
       21A9  long_div_epilog
       21B9  tst_R16_R19
       21BE  tst_R24_R27
       21C3  neg_R24_R27
       21CC  empy16s
       21DC  empy32u
       21DC  empy32s
       2210  pop_xgset003C
       2215  pop_xgset00FC
       221C  pop_xgsetF0FC
       2227  push_xgsetF0FC
       2229  push_xgset30FC
       222B  push_xgset00FC
       222D  push_xgset003C
       2232  push_xgset300C
       2237  pop_xgset300C
       223C  push_xgsetF000
       2241  pop_xgsetF000
       2246  push_xgsetF00C
       224D  pop_xgsetF00C
       2254  push_xgset303C
       225B  pop_xgset303C
       2262  push_xgsetF03C
       226B  pop_xgsetF03C
       2274  neg32
       227D  long_prolog
       228B  long_epilog
       2296  tstzero1
       229C  tstzero2
       22A2  lpm32
       22B6  push_lset
       22CD  pop_lset
       22E4  asgnblk
       22FC  _EEPROMwrite_extIO
       230D  fpint
       2339  uint2fp
       233B  int2fp
       2344  ulong2fp
       2346  long2fp
       2359  unpacks
       2361  tstR16_R19
       2369  unpacku
       237E  normalize_and_pack
       23AA  pack
       23B4  fpneg
       23BB  fpneg2
       23C1  saveR8toR25
       23D0  restoreR8toR25
       23DF  fpmule
       242F  fpmule2
       243A  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0266 =    614. bytes (rel,con,ram)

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
       0114  _slot_address
       0115  _pslot_address
       0116  _mod_address
       0117  _reboot_device
       0118  _raw_voltage
       011A  _raw_temperature
       011C  _raw_ad_voltage
       011E  _raw_offset
       0120  _temperature
       0124  _current
       0128  _voltage
       012D  _fan_voltage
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
       034F  _parameter_change
       0350  _parameter_refresh
       0351  _parameter_tx_complete
       0352  _allow_tx
       0353  _command_response
       0354  _initial_start
       0355  _time_elasped
       0359  _timer_constant
       035D  _message_index
       035E  _pointer_index
       035F  _ad_result
       0361  _ad_flag
       0362  _ad_counter
       0364  _counter
       0365  _offset
       0366  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0366   01BF =    447. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0366  _pushbuttons
       0366  __bss_start
       0367  _pb_counter
       0368  _pb_release
       0369  _Astatus
       036A  _ParamManuName
       036E  _ParamSoftwareRev
       0372  _ParamBoardRev
       0376  _ParamProductName
       037A  _ParameterManu
       037E  _ParameterSoftware
       0382  _ParameterBoard
       0386  _ParameterProduct
       038A  _MenuName1
       038E  _MenuName0
       0392  _MenuName
       0396  _MenuSet1
       039A  _MenuSet
       039E  _Menu1OID
       03A2  _Menu0OID
       03A6  _ParamOIDS
       03AA  _Parameter6
       03AE  _Parameter5
       03B2  _Parameter4
       03B6  _Parameter3
       03BA  _Parameter2
       03BE  _Parameter1
       03C2  _ALTERA18
       03C3  _ALTERA17
       03C4  _ALTERA16
       03C5  _ALTERA15
       03C6  _ALTERA14
       03C7  _ALTERA13
       03C8  _ALTERA12
       03C9  _ALTERA11
       03CA  _ALTERA10
       03CB  _ALTERA9
       03CC  _ALTERA8
       03CD  _ALTERA7
       03CE  _ALTERA6
       03CF  _ALTERA5
       03D0  _ALTERA4
       03D1  _ALTERA3
       03D2  _ALTERA2
       03D3  _ALTERA1
       03D4  _MOb_buffer
       04A6  _message_test_buffer
       050A  _mob_temp
       050B  _frame_count
       050C  _flags
       050D  _length
       050E  _message_type_response
       050F  _message_type
       0510  _destination_address
       0511  _J
       0513  _I
       0515  _H
       0517  _G
       0519  _F
       051B  _E
       051D  _D
       051F  _C
       0521  _B
       0523  _A
       0525  __bss_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   004C =     76. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\iccv7avr\lib\crtatmega.o	[ crtatmega.s ]
v100w.o	[ v100w.c ]
D6201A.o	[ D6201A.c ]
CAN.o	[ CAN.c ]
ADC.o	[ ADC.c ]
altera.o	[ altera.c ]
eeprom.o	[ eeprom.c ]
owserial.o	[ owserial.c ]
common.o	[ common.c ]
<library>	[ div16s.s, div16u.s, div32.s, emul16s.s, emul32.s, gpop2.s, gpop3.s, gpop5.s, gpush.s, gpushx.s, gpushy.s ]
[ gpushz.s, gpusha.s, gpushb.s, lneg.s, longutil.s, lpm32.s, lpush.s, struct.s, eepromwm169.s, fpint.s ]
[ int2fp.s, fputil.s, fpmule.s, fpmule2.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

