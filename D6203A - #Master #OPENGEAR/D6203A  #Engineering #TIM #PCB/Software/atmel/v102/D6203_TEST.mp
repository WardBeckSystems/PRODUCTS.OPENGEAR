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
                             lit   00C0   04CE =   1230. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       00C0  _crcTable
       00C0  __lit_start
       02C0  _MenuName_Message
       02CE  _MenuName1_Message
       02E0  _MenuName0_Message
       02F0  _ParamManuName_Message
       0306  _Menu0OID_Message
       0314  _ParamProductName_Message
       031F  _Menu1OID_Message
       0327  _Menu2OID_Message
       0335  _Menu3OID_Message
       0341  _MenuSet_Message
       034C  _MenuSet1_Message
       0358  _ParamOIDS_Message
       0372  _ParamName_Message
       0398  _ParamWebsite_Message
       03AE  _ParameterWebsite_Message
       03C3  _ParameterProduct_Message
       03D8  _ParameterName_Message
       03EA  _ParameterManu_Message
       0400  _ParameterSoftware_Message
       041A  _Parameter21_Message
       047F  _Parameter22_Message
       04AD  _Parameter31_Message
       04CC  _Parameter33_Message
       051A  _Parameter32_Message
       0571  _Parameter36_Message
       058E  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   058E   020C =    524. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       058E  __idata_start
       079A  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   079A   60DC =  24796. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       03CD  __start
       03CD  __text_start
       03EF  _exit
       03F0  _port_init
       0405  _watchdog_init
       040A  _init_devices
       0423  _INVERT_DATA
       042F  _READ_DIP_SWITCHES
       0433  _MIRROR
       045F  _main
       0657  _wait
       065F  _REFRESH_LEDS
       06B1  _NO_LOCK_CHIRP
       06DB  _init_CS8416
       06F2  _CS8416_write_ALL
       0701  _CS8416_write1
       0710  _CS8416_write_data
       0721  _CS8416_read1
       0735  _CS8416_read_data
       0745  _CS8416_READ_LOCK_ALL
       0754  _RESET_CS8416
       07AE  _ALTERA_RESET
       07B8  _write_data
       07D3  _read_data
       07E3  _read_data1
       07F3  _read_data2
       0803  _ALTERA_read_write
       081B  _ALTERA_read
       0837  _ALTERA_read_write_data
       0853  _timer0_init
       0861  _timer0_ovf_isr
       08D1  _timer1_init
       08F4  _timer1_ovf_isr
       09BE  _can_rx_isr
       0C59  _CANRX
       0D52  _getMessageCrc
       0D7F  _getMessageCrc1
       0DAC  _CANreset
       0F33  _CAN_setup
       0F37  _CANinit
       0F55  _MultiFrameMessageTransmission
       11A4  _MultiFrameMessageTransmission1
       138F  _CANTX
       1495  _CANTX_BUFFER_CHECK
       14EF  _MOB_ERROR_CHECKER
       1516  _STANDBY_MODE
       151C  _ENABLE_MODE
       153B  _CAN_FUNCTIONS
       1556  _ALTERA_write
       15DA  _adc_init
       15E5  _AD_CONVERTER_RESULT
       1618  _AD_CONVERTER_SETUP
       1645  _ADDRESS_TABLE
       1729  _EEPROM_initialization
       172D  _SAVE_DATA
       173E  _READ_BOARD_ISSUE
       1751  _PARAMETER_UPDATE
       17A6  _DATA_SETUP
       1A02  _CAN_TX_TIMER
       1C40  _DASHBOARD_RESPONSE_SETUP
       2B85  _SAVE_INFORMATION_EEPROM
       2B97  _RESTORE_INFORMATION_EEPROM
       2BAF  _MESSAGE_CREATOR_PARAMETER_22
       2D0A  _MESSAGE_CREATOR_PARAMETER_22_RESPONSE
       2D5C  _MESSAGE_CREATOR_PARAMETER_21
       2EA4  _MESSAGE_CREATOR_PARAMETER_40
       2FED  _MESSAGE_CREATOR_SNMP_BASE_RESPONSE
       302E  _MESSAGE_CREATOR_PARAMETER_22_SNMP_RESPONSE
       3075  _MESSAGE_CREATOR_PARAMETER_22_SNMP_TRAP_RESPONSE
       30BC  _MESSAGE_CREATOR_PARAMETER_14_SNMP_RESPONSE
       3103  _MESSAGE_CREATOR_PARAMETER_15_SNMP_RESPONSE
       314A  _MESSAGE_CREATOR_PARAMETER_12_SNMP_RESPONSE
       3191  _MESSAGE_CREATOR_PARAMETER_17_SNMP_RESPONSE
       31D8  _MESSAGE_CREATOR_PARAMETER_1B_SNMP_RESPONSE
       321F  _MESSAGE_CREATOR_PARAMETER_31_SNMP_RESPONSE
       3266  _MESSAGE_CREATOR_PARAMETER_32_SNMP_RESPONSE
       32AD  _MESSAGE_CREATOR_PARAMETER_33_SNMP_RESPONSE
       32F4  _MESSAGE_CREATOR_SNMP_OID_RESPONSE
       333B  _strlen
       3347  push_arg4
       3349  push_arg2
       334C  div32u
       334E  mod32u
       3352  div32s
       3354  mod32s
       3380  long_div_prolog
       3393  long_div_epilog
       33A3  tst_R16_R19
       33A8  tst_R24_R27
       33AD  neg_R24_R27
       33B6  pop_xgsetF0FC
       33C1  push_xgsetF0FC
       33C3  push_xgset30FC
       33C5  push_xgset00FC
       33C7  push_xgset003C
       33CC  push_xgset300C
       33D1  pop_xgset300C
       33D6  push_xgsetF00C
       33DD  pop_xgsetF00C
       33E4  push_xgset303C
       33EB  pop_xgset303C
       33F2  push_xgsetF03C
       33FB  pop_xgsetF03C
       3404  neg32
       340D  asgnblk
       3425  _EEPROMread_extIO
       342C  _EEPROMwrite_extIO
       343B  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   020C =    524. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  _select1
       0100  __data_start
       0101  _pselect1
       0102  _slot_address
       0103  _pslot_address
       0104  _mod_address
       0105  _no_of_adc_resets
       0106  _pAstatus
       0107  _lock_status
       0108  _lock_counter
       010A  _pALTERA13
       010B  _pALTERA1
       010C  _pALTERA2
       010D  _destination_address
       010E  _message_type
       010F  _message_type_response
       0110  _length
       0111  _flags
       0112  _frame_count
       0113  _mob_temp
       0114  _allow_tx
       0115  _completed_CAN_tx
       0116  _command_response
       0117  _start_parameter_dump
       0118  _time_elasped
       011C  _timer_constant
       0120  _message_index
       0121  _MOB_test_buffer
       0185  _MOB_test_index
       0186  _MOB_read_buffer
       01EA  _source_test_index
       01EB  _canbus_status
       01EC  _canbus_status_page_hold
       01ED  _reboot_device
       01EE  _pointer_index
       01EF  _interrupt_counter
       01F1  _dashboard_initializing
       01F2  _tx_interrupt_counter
       01F4  _can_data_rx
       01F6  _dashboard_index
       01F7  _MOB_error_counter
       01F9  _dashboard_count
       01FA  _MOB_buffer_free
       01FB  _MOB_error
       01FC  _board_revision
       01FD  _paes1_lock
       01FE  _paes2_lock
       01FF  _peq1_active
       0200  _peq2_active
       0201  _adc_reset
       0202  _dip_switch_enabled
       0203  _reset_adc
       0204  _aes1_lock
       0205  _reference_sel
       0206  _preference_sel
       0207  _clocks_stable_count
       0209  _reset_count
       020B  _clocks_stable
       020C  _Astatus_change
       020D  _sample_rate_change
       020E  _adc_reset_complete
       020F  _count
       0211  _ad_master_mode
       0212  _ad_zcal
       0213  _lock_status_changed
       0214  _da_disabled
       0215  _initial_write
       0216  _ad_result
       0218  _ad_flag
       0219  _ad_counter
       021B  _counter
       021C  _create_message
       021D  _dashboard_enabled
       021E  _parameter_change
       021F  _parameter_refresh
       0220  _parameter_tx_complete
       0221  _smpte_alarm_enabled
       0222  _ParamSoftwareRev_Message
       022C  _signal_status_change
       022D  _save_settings
       022E  _reference
       022F  _preference
       0230  _sample_rate
       0231  _psample_rate
       0232  _send_parameter_change
       030C  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   030C   03B5 =    949. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       030C  __bss_start
       030C  _Astatus_temp
       030D  _no_lock_counter
       030F  _chirp_on
       0310  _dip_switches
       0311  _Adata
       0312  _Astatus
       0313  _Aformat
       0314  _ALTERA18
       0315  _ALTERA17
       0316  _ALTERA16
       0317  _ALTERA15
       0318  _ALTERA14
       0319  _ALTERA13
       031A  _ALTERA12
       031B  _ALTERA11
       031C  _ALTERA10
       031D  _ALTERA9
       031E  _ALTERA8
       031F  _ALTERA7
       0320  _ALTERA6
       0321  _ALTERA5
       0322  _ALTERA4
       0323  _ALTERA3
       0324  _ALTERA2
       0325  _ALTERA1
       0326  _ALTERA_BUFFER_in
       0328  _ALTERA_BUFFER_out
       032A  _MOb_buffer
       040B  _CANPAGE_temp
       040C  _dashboard_counter_buffer
       04D4  _canbus_status_buffer
       04E3  _message_test_buffer
       0547  _ad_result_lower
       0548  _ad_result_upper
       0549  _ParameterName
       054D  _ParamName
       0551  _ParameterWebsite
       0555  _ParamWebsite
       0559  _ParamManuName
       055D  _ParamSoftwareRev
       0561  _ParamBoardRev
       0565  _ParamProductName
       0569  _ParameterManu
       056D  _ParameterSoftware
       0571  _ParameterBoard
       0575  _ParameterProduct
       0579  _MenuName1
       057D  _MenuName0
       0581  _MenuName
       0585  _MenuSet1
       0589  _MenuSet
       058D  _Menu3OID
       0591  _Menu2OID
       0595  _Menu1OID
       0599  _Menu0OID
       059D  _ParamOIDS
       05A1  _Parameter33
       05A5  _Parameter36
       05A9  _Parameter32
       05AD  _Parameter31
       05B1  _Parameter22
       05B5  _Parameter21
       05B9  _Current_Message_Parameter
       05BD  _Current_Message
       06C1  __bss_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   004C =     76. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\iccv7avr\lib\crtatmega.o	[ crtatmega.s ]
d6203_test.o	[ d6203_test.c ]
cs84xx.o	[ cs84xx.c ]
altera.o	[ altera.c ]
CAN.o	[ CAN.c ]
D6203A.o	[ D6203A.c ]
ADC.o	[ ADC.c ]
eeprom.o	[ eeprom.c ]
Dashboard.o	[ Dashboard.c ]
<library>	[ strlen.s, asave.s, div32.s, gpop5.s, gpush.s, gpushx.s, gpushz.s, gpusha.s, gpushb.s, lneg.s, struct.s ]
[ eepromrm169.s, eepromwm169.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096
bootloader:0x1F800.0x20000

