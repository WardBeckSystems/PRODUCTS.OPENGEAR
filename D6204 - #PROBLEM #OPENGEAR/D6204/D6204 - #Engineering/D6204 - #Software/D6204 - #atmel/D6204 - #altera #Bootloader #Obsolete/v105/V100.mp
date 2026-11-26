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
                             lit   00C0   04DB =   1243. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       00C0  _crcTable
       00C0  __lit_start
       02C0  _MenuName_Message
       02CE  _MenuName1_Message
       02E0  _MenuName0_Message
       02F0  _Menu1OID_Message
       02F8  _Menu2OID_Message
       0306  _Menu3OID_Message
       0312  _MenuSet_Message
       031D  _MenuSet1_Message
       0329  _ParamOIDS_Message
       034B  _ParamName_Message
       0371  _ParamManuName_Message
       0384  _Menu0OID_Message
       0390  _ParamProductName_Message
       0399  _ParamWebsite_Message
       03AF  _ParameterWebsite_Message
       03C4  _ParameterProduct_Message
       03D9  _ParameterName_Message
       03EB  _ParameterManu_Message
       0401  _ParameterSoftware_Message
       041B  _Parameter21_Message
       0480  _Parameter22_Message
       04AE  _Parameter31_Message
       04CD  _Parameter32_Message
       04FC  _Parameter34_Message
       054A  _Parameter35_Message
       057E  _Parameter36_Message
       059B  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   059B   0172 =    370. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       059B  __idata_start
       070D  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   070E   6040 =  24640. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0387  __text_start
       0387  __start
       03A9  _exit
       03AA  _wait
       03B2  _port_init
       03CB  _watchdog_init
       03D0  _initialization
       03EB  _DATA_INITIALIZATION
       03F1  _READ_DIP_SWITCHES
       03F6  _REFRESH_LEDS
       0419  _INVERT_DATA
       0425  _MIRROR
       0451  _DEBOUNCE_fs
       04A7  _main
       06F0  _adc_init
       06FB  _AD_CONVERTER_RESULT
       072E  _AD_CONVERTER_SETUP
       075B  _ADDRESS_TABLE
       083F  _ALTERA_RESET
       0849  _write_data
       0864  _read_data
       0874  _read_data1
       0884  _read_data2
       0894  _ALTERA_read_write
       08AC  _ALTERA_read
       08C8  _ALTERA_read_write_data
       08E4  _EEPROM_initialization
       08E8  _SAVE_DATA
       08F9  _READ_BOARD_ISSUE
       090C  _init_CS8416
       0923  _CS8416_write_ALL
       0932  _CS8416_write1
       0941  _CS8416_write_data
       0952  _CS8416_read1
       0966  _CS8416_read_data
       0976  _CS8416_READ_LOCK_ALL
       0985  _CS8416_READ_SAMPLE_RATE
       0994  _RESET_CS8416
       09EE  _PROCESS_MODES
       0A00  _PROCESS_EQ_PUSHBUTTONS
       0A07  _READ_SWITCHES
       0A13  _TRANSLATE_SWITCHES
       0A2B  _DEBOUNCE_PUSHBUTTONS
       0A3F  _TRANSLATE_EQ_PUSHBUTTONS
       0A5B  _ALTERA_write
       0AD2  _ALTERA_SORT
       0B0C  _AK4396_RESET
       0B1A  _AK4396_POWER_DOWN
       0B1C  _REFRESH_AK4396
       0B46  _AK4396_write
       0B54  _AK4396_write_data
       0B65  _AK4396_attenuation_table
       0B98  _timer0_init
       0BA6  _timer0_ovf_isr
       0C16  _timer1_init
       0C39  _timer1_ovf_isr
       0D03  _can_rx_isr
       0F9E  _CANRX
       1097  _getMessageCrc
       10C4  _getMessageCrc1
       10F1  _CANreset
       1278  _CANinit
       1298  _MultiFrameMessageTransmission
       14E7  _MultiFrameMessageTransmission1
       16D2  _CANTX
       17D8  _CANTX_BUFFER_CHECK
       1832  _MOB_ERROR_CHECKER
       1859  _STANDBY_MODE
       185F  _ENABLE_MODE
       187E  _CAN_FUNCTIONS
       1899  _PARAMETER_UPDATE
       1902  _DATA_SETUP
       1B74  _CAN_TX_TIMER
       1E5A  _DASHBOARD_RESPONSE_SETUP
       2FC8  _SAVE_INFORMATION_EEPROM
       2FE0  _RESTORE_INFORMATION_EEPROM
       2FFF  _MESSAGE_CREATOR_PARAMETER_40
       3148  _MESSAGE_CREATOR_PARAMETER_7B
       31AE  _MESSAGE_CREATOR_PARAMETER_7B_RESPONSE
       31F5  _MESSAGE_CREATOR_PARAMETER_7C
       325B  _MESSAGE_CREATOR_PARAMETER_7C_RESPONSE
       32A2  _strlen
       32AE  div32u
       32B0  mod32u
       32B4  div32s
       32B6  mod32s
       32E2  long_div_prolog
       32F5  long_div_epilog
       3305  tst_R16_R19
       330A  tst_R24_R27
       330F  neg_R24_R27
       3318  pop_xgsetF0FC
       3323  push_xgsetF0FC
       3325  push_xgset30FC
       3327  push_xgset00FC
       3329  push_xgset003C
       332E  push_xgset300C
       3333  pop_xgset300C
       3338  push_xgsetF000
       333D  pop_xgsetF000
       3342  push_xgsetF00C
       3349  pop_xgsetF00C
       3350  push_xgset303C
       3357  pop_xgset303C
       335E  push_xgsetF03C
       3367  pop_xgsetF03C
       3370  neg32
       3379  asgnblk
       3391  _EEPROMread_extIO
       3398  _EEPROMwrite_extIO
       33A7  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0172 =    370. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  __data_start
       0100  _eq_pushbuttons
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
       020B  _smpte_alarm_enabled
       020C  _create_message
       020D  _ParamSoftwareRev_Message
       0216  _signal_status_change
       0217  _aes1_lock
       0218  _aes2_lock
       0219  _paes1_lock
       021A  _paes2_lock
       021B  _save_settings
       021C  _eq1_active
       021D  _eq2_active
       021E  _peq1_active
       021F  _peq2_active
       0220  _calibration
       0221  _pcalibration
       0272  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0272   03C2 =    962. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0272  _cal_switch3
       0272  __bss_start
       0273  _cal_switch2
       0274  _cal_switch1
       0275  _pfs_flag
       0276  _pushbuttons
       0277  _pb_counter
       0278  _pb_release
       0279  _dip_switches
       027A  _ad_result_lower
       027B  _ad_result_upper
       027C  _ALTERA18
       027D  _ALTERA17
       027E  _ALTERA16
       027F  _ALTERA15
       0280  _ALTERA14
       0281  _ALTERA13
       0282  _ALTERA12
       0283  _ALTERA11
       0284  _ALTERA10
       0285  _ALTERA9
       0286  _ALTERA8
       0287  _ALTERA7
       0288  _ALTERA6
       0289  _ALTERA5
       028A  _ALTERA4
       028B  _ALTERA3
       028C  _ALTERA2
       028D  _ALTERA1
       028E  _ALTERA_BUFFER_in
       0290  _ALTERA_BUFFER_out
       0292  _Adata
       0293  _Astatus
       0294  _Aformat
       0295  _MOb_buffer
       0376  _CANPAGE_temp
       0377  _dashboard_counter_buffer
       043F  _canbus_status_buffer
       044E  _message_test_buffer
       04B2  _ptone_generation
       04B3  _ParameterWebsite
       04B7  _ParamWebsite
       04BB  _ParameterName
       04BF  _ParamName
       04C3  _ParamManuName
       04C7  _ParamSoftwareRev
       04CB  _ParamBoardRev
       04CF  _ParamProductName
       04D3  _ParameterManu
       04D7  _ParameterSoftware
       04DB  _ParameterBoard
       04DF  _ParameterProduct
       04E3  _MenuName1
       04E7  _MenuName0
       04EB  _MenuName
       04EF  _MenuSet1
       04F3  _MenuSet
       04F7  _Menu3OID
       04FB  _Menu2OID
       04FF  _Menu1OID
       0503  _Menu0OID
       0507  _ParamOIDS
       050B  _Parameter24
       050F  _Parameter36
       0513  _Parameter35
       0517  _Parameter34
       051B  _Parameter32
       051F  _Parameter31
       0523  _Parameter22
       0527  _Parameter21
       052B  _Current_Message_Parameter
       052F  _Current_Message
       0633  _tone_generation
       0634  __bss_end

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
<library>	[ strlen.s, div32.s, gpop5.s, gpush.s, gpushx.s, gpushy.s, gpushz.s, gpusha.s, gpushb.s, lneg.s, struct.s ]
[ eepromrm169.s, eepromwm169.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

