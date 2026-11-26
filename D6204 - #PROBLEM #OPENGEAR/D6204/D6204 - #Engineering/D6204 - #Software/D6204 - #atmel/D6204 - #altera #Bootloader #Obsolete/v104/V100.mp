NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                        func_lit   0094   002C =     44. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0094  __func_lit_start
       00C0  __func_lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             lit   00C0   04CA =   1226. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       00C0  _crcTable
       00C0  __lit_start
       02C0  _MenuName_Message
       02CE  _MenuName1_Message
       02E0  _MenuName0_Message
       02F0  _Menu1OID_Message
       02F8  _Menu2OID_Message
       0304  _Menu3OID_Message
       030E  _MenuSet_Message
       0319  _MenuSet1_Message
       0325  _ParamOIDS_Message
       0341  _ParamName_Message
       0367  _ParamManuName_Message
       037A  _Menu0OID_Message
       0386  _ParamProductName_Message
       038F  _ParamWebsite_Message
       03A5  _ParameterWebsite_Message
       03BA  _ParameterProduct_Message
       03CF  _ParameterName_Message
       03E1  _ParameterManu_Message
       03F7  _ParameterSoftware_Message
       0411  _Parameter21_Message
       0476  _Parameter22_Message
       04A4  _Parameter31_Message
       04C3  _Parameter32_Message
       04EB  _Parameter34_Message
       0539  _Parameter35_Message
       056D  _Parameter36_Message
       058A  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   058A   0120 =    288. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       058A  __idata_start
       06AA  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   06AA   52E0 =  21216. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0355  __text_start
       0355  __start
       0377  _exit
       0378  _wait
       0380  _port_init
       0399  _watchdog_init
       039E  _initialization
       03B9  _DATA_INITIALIZATION
       03BF  _READ_DIP_SWITCHES
       03C4  _REFRESH_LEDS
       03E7  _INVERT_DATA
       03F3  _MIRROR
       041F  _DEBOUNCE_fs
       0475  _main
       059E  _adc_init
       05A9  _AD_CONVERTER_RESULT
       05DC  _AD_CONVERTER_SETUP
       0609  _ADDRESS_TABLE
       06ED  _ALTERA_RESET
       06F7  _write_data
       0712  _read_data
       0722  _read_data1
       0732  _read_data2
       0742  _ALTERA_read_write
       075A  _ALTERA_read
       0776  _ALTERA_read_write_data
       0792  _EEPROM_initialization
       0796  _SAVE_DATA
       07A7  _READ_BOARD_ISSUE
       07BA  _init_CS8416
       07D1  _CS8416_write_ALL
       07E0  _CS8416_write1
       07EF  _CS8416_write_data
       0800  _CS8416_read1
       0814  _CS8416_read_data
       0824  _CS8416_READ_LOCK_ALL
       0833  _CS8416_READ_SAMPLE_RATE
       0842  _RESET_CS8416
       089C  _PROCESS_MODES
       08AE  _PROCESS_EQ_PUSHBUTTONS
       08B5  _READ_SWITCHES
       08C1  _TRANSLATE_SWITCHES
       08D9  _DEBOUNCE_PUSHBUTTONS
       08ED  _TRANSLATE_EQ_PUSHBUTTONS
       0909  _ALTERA_write
       0980  _ALTERA_SORT
       09BA  _AK4396_RESET
       09C8  _AK4396_POWER_DOWN
       09CA  _REFRESH_AK4396
       09F4  _AK4396_write
       0A02  _AK4396_write_data
       0A13  _AK4396_attenuation_table
       0A46  _timer0_init
       0A54  _timer0_ovf_isr
       0AC4  _timer1_init
       0AE7  _timer1_ovf_isr
       0BB1  _can_rx_isr
       0E4C  _CANRX
       0F45  _getMessageCrc
       0F72  _getMessageCrc1
       0F9F  _CANreset
       1126  _CANinit
       1146  _MultiFrameMessageTransmission
       1395  _MultiFrameMessageTransmission1
       1580  _CANTX
       1686  _CANTX_BUFFER_CHECK
       16E0  _MOB_ERROR_CHECKER
       1707  _STANDBY_MODE
       170D  _ENABLE_MODE
       172C  _CAN_FUNCTIONS
       1747  _PARAMETER_UPDATE
       17B0  _DATA_SETUP
       1A22  _CAN_TX_TIMER
       1D04  _DASHBOARD_RESPONSE_SETUP
       2C2B  _SAVE_INFORMATION_EEPROM
       2C3D  _RESTORE_INFORMATION_EEPROM
       2C55  push_xgset300C
       2C5A  pop_xgset300C
       2C5F  push_xgsetF000
       2C64  pop_xgsetF000
       2C69  push_xgsetF00C
       2C70  pop_xgsetF00C
       2C77  push_xgset303C
       2C7E  pop_xgset303C
       2C85  push_xgsetF03C
       2C8E  pop_xgsetF03C
       2C97  asgnblk
       2CAF  _EEPROMread_extIO
       2CB6  _EEPROMwrite_extIO
       2CC5  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0120 =    288. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  _eq_pushbuttons
       0100  __data_start
       0101  _pb
       0102  _eq_refresh
       0103  _slot_address
       0104  _pslot_address
       0105  _mod_address
       0106  _fs_flag
       0107  _fs_counter
       0109  _ad_result
       010B  _ad_flag
       010C  _ad_counter
       010E  _counter
       010F  _pALTERA13
       0110  _lock_status
       0111  _lock_counter
       0113  _fs
       0114  _pfs
       0115  _dip_switch_enabled
       0116  _parameter_change
       0117  _parameter_refresh
       0118  _parameter_tx_complete
       0119  _AK4396_left_ch_attenuation
       011A  _AK4396_right_ch_attenuation
       011B  _destination_address
       011C  _message_type
       011D  _message_type_response
       011E  _length
       011F  _flags
       0120  _frame_count
       0121  _mob_temp
       0122  _allow_tx
       0123  _completed_CAN_tx
       0124  _command_response
       0125  _start_parameter_dump
       0126  _time_elasped
       012A  _timer_constant
       012E  _message_index
       012F  _MOB_test_buffer
       0193  _MOB_test_index
       0194  _MOB_read_buffer
       01F8  _source_test_index
       01F9  _canbus_status
       01FA  _canbus_status_page_hold
       01FB  _reboot_device
       01FC  _pointer_index
       01FD  _interrupt_counter
       01FF  _dashboard_initializing
       0200  _tx_interrupt_counter
       0202  _can_data_rx
       0204  _dashboard_index
       0205  _MOB_error_counter
       0207  _dashboard_count
       0208  _MOB_buffer_free
       0209  _MOB_error
       020A  _dashboard_enabled
       020B  _ParamSoftwareRev_Message
       0214  _signal_status_change
       0215  _aes1_lock
       0216  _aes2_lock
       0217  _paes1_lock
       0218  _paes2_lock
       0219  _save_settings
       021A  _eq1_active
       021B  _eq2_active
       021C  _peq1_active
       021D  _peq2_active
       021E  _calibration
       021F  _pcalibration
       0220  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0220   02BA =    698. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0220  _cal_switch3
       0220  __bss_start
       0221  _cal_switch2
       0222  _cal_switch1
       0223  _pfs_flag
       0224  _pushbuttons
       0225  _pb_counter
       0226  _pb_release
       0227  _dip_switches
       0228  _ad_result_lower
       0229  _ad_result_upper
       022A  _ALTERA18
       022B  _ALTERA17
       022C  _ALTERA16
       022D  _ALTERA15
       022E  _ALTERA14
       022F  _ALTERA13
       0230  _ALTERA12
       0231  _ALTERA11
       0232  _ALTERA10
       0233  _ALTERA9
       0234  _ALTERA8
       0235  _ALTERA7
       0236  _ALTERA6
       0237  _ALTERA5
       0238  _ALTERA4
       0239  _ALTERA3
       023A  _ALTERA2
       023B  _ALTERA1
       023C  _ALTERA_BUFFER_in
       023E  _ALTERA_BUFFER_out
       0240  _Adata
       0241  _Astatus
       0242  _Aformat
       0243  _MOb_buffer
       0324  _CANPAGE_temp
       0325  _dashboard_counter_buffer
       03ED  _canbus_status_buffer
       03FC  _message_test_buffer
       0460  _ptone_generation
       0461  _ParameterWebsite
       0465  _ParamWebsite
       0469  _ParameterName
       046D  _ParamName
       0471  _ParamManuName
       0475  _ParamSoftwareRev
       0479  _ParamBoardRev
       047D  _ParamProductName
       0481  _ParameterManu
       0485  _ParameterSoftware
       0489  _ParameterBoard
       048D  _ParameterProduct
       0491  _MenuName1
       0495  _MenuName0
       0499  _MenuName
       049D  _MenuSet1
       04A1  _MenuSet
       04A5  _Menu3OID
       04A9  _Menu2OID
       04AD  _Menu1OID
       04B1  _Menu0OID
       04B5  _ParamOIDS
       04B9  _Parameter24
       04BD  _Parameter36
       04C1  _Parameter35
       04C5  _Parameter34
       04C9  _Parameter32
       04CD  _Parameter31
       04D1  _Parameter22
       04D5  _Parameter21
       04D9  _tone_generation
       04DA  __bss_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   004C =     76. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\iccv7avr\lib\crtatmega.o	[ crtatmega.s ]
v100w.o	[ v100w.c ]
ADC.o	[ ADC.c ]
altera.o	[ altera.c ]
eeprom.o	[ eeprom.c ]
cs84xx.o	[ cs84xx.c ]
D6204A.o	[ D6204A.c ]
AK4396.o	[ AK4396.c ]
CAN.o	[ CAN.c ]
Dashboard.o	[ Dashboard.c ]
<library>	[ gpushx.s, gpushy.s, gpushz.s, gpusha.s, gpushb.s, struct.s, eepromrm169.s, eepromwm169.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

