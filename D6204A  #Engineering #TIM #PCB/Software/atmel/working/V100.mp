NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             lit   0094   04D7 =   1239. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0094  _crcTable
       0094  __lit_start
       0294  _MenuName_Message
       02A2  _MenuName1_Message
       02B4  _MenuName0_Message
       02C4  _Menu1OID_Message
       02CC  _Menu2OID_Message
       02D8  _Menu0OID_Message
       02E6  _Menu3OID_Message
       02F0  _MenuSet_Message
       02FB  _MenuSet1_Message
       0307  _ParamOIDS_Message
       0321  _ParamProductName_Message
       032C  _ParamName_Message
       0352  _ParamManuName_Message
       0368  _ParamWebsite_Message
       037E  _ParameterWebsite_Message
       0393  _ParameterProduct_Message
       03A8  _ParameterName_Message
       03BA  _ParameterManu_Message
       03D4  _ParameterBoard_Message
       03EB  _ParameterSoftware_Message
       0405  _Parameter21_Message
       046A  _Parameter22_Message
       0498  _Parameter31_Message
       04B7  _Parameter32_Message
       04DF  _Parameter34_Message
       0537  _Parameter35_Message
       056B  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   056B   0124 =    292. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       056B  __idata_start
       068F  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0690   4CC0 =  19648. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0348  __text_start
       0348  __start
       0368  _exit
       0369  _wait
       0371  _port_init
       038A  _watchdog_init
       038F  _initialization
       03AA  _DATA_INITIALIZATION
       03B0  _READ_DIP_SWITCHES
       03B5  _REFRESH_LEDS
       03CC  _INVERT_DATA
       03D8  _MIRROR
       0406  _main
       0498  _adc_init
       04A3  _AD_CONVERTER_RESULT
       04CC  _AD_CONVERTER_SETUP
       0500  _ADDRESS_TABLE
       05E6  _ALTERA_RESET
       05F0  _write_data
       0603  _read_data
       0613  _read_data1
       0623  _read_data2
       0633  _ALTERA_read_write
       064D  _ALTERA_read
       066B  _ALTERA_read_write_data
       0686  _EEPROM_initialization
       068A  _SAVE_DATA
       069A  _READ_BOARD_ISSUE
       06AC  _init_CS8416
       06C3  _CS8416_write_ALL
       06D2  _CS8416_write1
       06E1  _CS8416_write_data
       06F4  _CS8416_read1
       0707  _CS8416_read_data
       0717  _CS8416_READ_LOCK_ALL
       0725  _RESET_CS8416
       077F  _PROCESS_MODES
       0791  _PROCESS_EQ_PUSHBUTTONS
       0798  _READ_SWITCHES
       07A4  _TRANSLATE_SWITCHES
       07BC  _DEBOUNCE_PUSHBUTTONS
       07D0  _TRANSLATE_EQ_PUSHBUTTONS
       07EC  _ALTERA_write
       0856  _ALTERA_SORT
       0890  _AK4396_RESET
       089E  _REFRESH_AK4396
       08B8  _AK4396_write
       08C6  _AK4396_write_data
       08D9  _AK4396_attenuation_table
       090C  _timer0_init
       091A  _timer0_ovf_isr
       0986  _timer1_init
       09A9  _timer1_ovf_isr
       0A4B  _can_rx_isr
       0CC1  _CANRX
       0DBA  _getMessageCrc
       0DEC  _getMessageCrc1
       0E1E  _CANreset
       0FA5  _CANinit
       0FC5  _MultiFrameMessageTransmission
       120F  _MultiFrameMessageTransmission1
       13F5  _CANTX
       14FB  _CANTX_BUFFER_CHECK
       1557  _MOB_ERROR_CHECKER
       157F  _STANDBY_MODE
       1585  _ENABLE_MODE
       15A4  _CAN_FUNCTIONS
       15BF  _PARAMETER_UPDATE
       1608  _DATA_SETUP
       1891  _CAN_TX_TIMER
       1A6C  _DASHBOARD_RESPONSE_SETUP
       28B3  _SAVE_INFORMATION_EEPROM
       28C5  _RESTORE_INFORMATION_EEPROM
       28DF  empy16s
       28EF  pop_xgset003C
       28F4  pop_xgsetF0FC
       28FF  push_xgsetF0FC
       2901  push_xgset30FC
       2903  push_xgset00FC
       2905  push_xgset003C
       290A  push_xgset300C
       290F  pop_xgset300C
       2914  push_xgsetF000
       2919  pop_xgsetF000
       291E  push_xgsetF00C
       2925  pop_xgsetF00C
       292C  push_xgset303C
       2933  pop_xgset303C
       293A  push_xgsetF03C
       2943  pop_xgsetF03C
       294C  push_lset
       2963  pop_lset
       297A  asgnblk
       2992  _EEPROMread_extIO
       2997  _EEPROMwrite_extIO
       29A8  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0124 =    292. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  _eq_pushbuttons
       0100  __data_start
       0101  _pb
       0102  _eq_refresh
       0103  _slot_address
       0104  _pslot_address
       0105  _mod_address
       0106  _ad_result
       0108  _ad_flag
       0109  _ad_counter
       010B  _counter
       010C  _pALTERA13
       010D  _lock_status
       010E  _lock_counter
       0110  _dip_switch_enabled
       0111  _parameter_change
       0112  _parameter_refresh
       0113  _parameter_tx_complete
       0114  _AK4396_left_ch_attenuation
       0115  _AK4396_right_ch_attenuation
       0116  _destination_address
       0117  _message_type
       0118  _message_type_response
       0119  _length
       011A  _flags
       011B  _frame_count
       011C  _mob_temp
       011D  _allow_tx
       011E  _completed_CAN_tx
       011F  _command_response
       0120  _start_parameter_dump
       0121  _time_elasped
       0125  _timer_constant
       0129  _message_index
       012A  _MOB_test_buffer
       018E  _MOB_test_index
       018F  _MOB_read_buffer
       01F3  _source_test_index
       01F4  _canbus_status
       01F5  _canbus_status_page_hold
       01F6  _reboot_device
       01F7  _pointer_index
       01F8  _interrupt_counter
       01FA  _dashboard_initializing
       01FB  _tx_interrupt_counter
       01FD  _can_data_rx
       01FF  _dashboard_index
       0200  _MOB_error_counter
       0202  _dashboard_count
       0203  _MOB_buffer_free
       0204  _MOB_error
       0205  _dashboard_enabled
       0206  _ParamBoardRev_Message
       0210  _ParamSoftwareRev_Message
       0219  _signal_status_change
       021A  _aes1_lock
       021B  _aes2_lock
       021C  _paes1_lock
       021D  _paes2_lock
       021E  _save_settings
       021F  _eq1_active
       0220  _eq2_active
       0221  _peq1_active
       0222  _peq2_active
       0223  _calibration
       0224  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0224   02DE =    734. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0224  __bss_start
       0224  _cal_switch3
       0225  _cal_switch2
       0226  _cal_switch1
       0227  _pushbuttons
       0228  _pb_counter
       0229  _pb_release
       022A  _dip_switches
       022B  _ALTERA18
       022C  _ALTERA17
       022D  _ALTERA16
       022E  _ALTERA15
       022F  _ALTERA14
       0230  _ALTERA13
       0231  _ALTERA12
       0232  _ALTERA11
       0233  _ALTERA10
       0234  _ALTERA9
       0235  _ALTERA8
       0236  _ALTERA7
       0237  _ALTERA6
       0238  _ALTERA5
       0239  _ALTERA4
       023A  _ALTERA3
       023B  _ALTERA2
       023C  _ALTERA1
       023D  _ALTERA_BUFFER_in
       0255  _ALTERA_BUFFER_out
       026D  _Adata
       026E  _Astatus
       026F  _Aformat
       0270  _MOb_buffer
       0351  _CANPAGE_temp
       0352  _dashboard_counter_buffer
       041A  _canbus_status_buffer
       0429  _message_test_buffer
       048D  _ParameterWebsite
       0491  _ParamWebsite
       0495  _ParameterName
       0499  _ParamName
       049D  _ParamManuName
       04A1  _ParamSoftwareRev
       04A5  _ParamBoardRev
       04A9  _ParamProductName
       04AD  _ParameterManu
       04B1  _ParameterSoftware
       04B5  _ParameterBoard
       04B9  _ParameterProduct
       04BD  _MenuName1
       04C1  _MenuName0
       04C5  _MenuName
       04C9  _MenuSet1
       04CD  _MenuSet
       04D1  _Menu3OID
       04D5  _Menu2OID
       04D9  _Menu1OID
       04DD  _Menu0OID
       04E1  _ParamOIDS
       04E5  _Parameter24
       04E9  _Parameter35
       04ED  _Parameter34
       04F1  _Parameter32
       04F5  _Parameter31
       04F9  _Parameter22
       04FD  _Parameter21
       0501  _tone_generation
       0502  __bss_end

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
<library>	[ emul16s.s, gpop2.s, gpop5.s, gpush.s, gpushx.s, gpushy.s, gpushz.s, gpusha.s, gpushb.s, lpush.s, struct.s ]
[ eepromrm169.s, eepromwm169.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

