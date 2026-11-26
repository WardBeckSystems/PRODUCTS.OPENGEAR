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
                             lit   00C0   063B =   1595. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       00C0  _crcTable
       00C0  __lit_start
       02C0  _MenuName_Message
       02CE  _MenuName1_Message
       02E0  _MenuName0_Message
       02F0  _Menu2OID_Message
       02FA  _Menu1OID_Message
       0308  _Menu3OID_Message
       0314  _MenuSet_Message
       031F  _MenuSet1_Message
       032B  _ParamOIDS_Message
       034B  _ParamManuName_Message
       035E  _Menu0OID_Message
       036A  _ParamProductName_Message
       0373  _ParamWebsite_Message
       0389  _ParameterWebsite_Message
       039E  _ParameterProduct_Message
       03B3  _ParameterName_Message
       03C5  _ParameterManu_Message
       03DB  _ParameterSoftware_Message
       03F5  _ParamName_Message
       041D  _Parameter21_Message
       048D  _Parameter22_Message
       04D7  _Parameter23_Message
       0521  _Parameter31_Message
       0540  _Parameter32_Message
       05B2  _Parameter33_Message
       0649  _Parameter34_Message
       06AA  _Parameter35_Message
       06DE  _Parameter36_Message
       06FB  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   06FB   0217 =    535. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       06FB  __idata_start
       0912  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0912   639C =  25500. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0489  __text_start
       0489  __start
       04AB  _exit
       04AC  _port_init
       04C4  _watchdog_init
       04C9  _initialization
       04E4  _DATA_INITIALIZATION
       04E8  _READ_DIP_SWITCHES
       04EE  _REFRESH_LEDS
       04FD  _main
       066E  _PROCESS_MODES
       0717  _AD_CONVERTER_AA6201A_SETUP
       07F3  _adc_init
       07FF  _AD_CONVERTER_RESULT
       0832  _AD_CONVERTER_SETUP
       085F  _ADDRESS_TABLE
       0943  _EEPROM_initialization
       0947  _SAVE_DATA
       0958  _READ_BOARD_ISSUE
       096B  _timer0_init
       0979  _timer0_ovf_isr
       09F4  _timer1_init
       0A17  _timer1_ovf_isr
       0AE1  _can_rx_isr
       0D7F  _CANRX
       0E78  _getMessageCrc
       0EA5  _getMessageCrc1
       0ED2  _CANreset
       111A  _CAN_setup
       111E  _CANinit
       113C  _MultiFrameMessageTransmission
       1389  _MultiFrameMessageTransmission1
       1572  _CANTX
       1678  _CANTX_BUFFER_CHECK
       16D2  _MOB_ERROR_CHECKER
       16F9  _STANDBY_MODE
       16FF  _ENABLE_MODE
       171E  _CAN_FUNCTIONS
       1739  _wait
       1741  _INVERT_DATA
       174D  _MIRROR
       1779  _DATA_SETUP
       1A02  _PARAMETER_UPDATE
       1A5E  _CAN_TX_TIMER
       1D28  _DASHBOARD_RESPONSE_SETUP
       2E01  _SAVE_INFORMATION_EEPROM
       2E1F  _RESTORE_INFORMATION_EEPROM
       2E48  _MESSAGE_CREATOR_PARAMETER_40
       2F91  _MESSAGE_CREATOR_PARAMETER_34
       30FA  _MESSAGE_CREATOR_PARAMETER_21
       3273  _MESSAGE_CREATOR_PARAMETER_22
       33DD  _MESSAGE_CREATOR_PARAMETER_23
       3547  _strlen
       3553  push_arg4
       3555  push_arg2
       3558  div32u
       355A  mod32u
       355E  div32s
       3560  mod32s
       358C  long_div_prolog
       359F  long_div_epilog
       35AF  tst_R16_R19
       35B4  tst_R24_R27
       35B9  neg_R24_R27
       35C2  empy16s
       35D2  pop_xgsetF0FC
       35DD  push_xgsetF0FC
       35DF  push_xgset30FC
       35E1  push_xgset00FC
       35E3  push_xgset003C
       35E8  push_xgset300C
       35ED  pop_xgset300C
       35F2  push_xgsetF00C
       35F9  pop_xgsetF00C
       3600  push_xgset303C
       3607  pop_xgset303C
       360E  push_xgsetF03C
       3617  pop_xgsetF03C
       3620  neg32
       3629  asgnblk
       3641  _EEPROMread_extIO
       3648  _EEPROMwrite_extIO
       3657  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0217 =    535. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  __data_start
       0100  _slot_address
       0101  _pslot_address
       0102  _mod_address
       0103  _boundary_error_counter
       0104  _input
       0105  _dip_switch_enabled
       0106  _parameter_change
       0107  _parameter_tx_complete
       0108  _parameter_refresh
       0109  _input2_count
       010B  _input1_count
       010D  _silence_threshold
       010F  _ad_result
       0111  _ad_flag
       0112  _ad_counter
       0114  _counter
       0115  _destination_address
       0116  _message_type
       0117  _message_type_response
       0118  _length
       0119  _flags
       011A  _frame_count
       011B  _mob_temp
       011C  _allow_tx
       011D  _completed_CAN_tx
       011E  _command_response
       011F  _start_parameter_dump
       0120  _time_elasped
       0124  _timer_constant
       0128  _message_index
       0129  _MOB_test_buffer
       018D  _MOB_test_index
       018E  _MOB_read_buffer
       01F2  _source_test_index
       01F3  _canbus_status
       01F4  _canbus_status_page_hold
       01F5  _reboot_device
       01F6  _pointer_index
       01F7  _interrupt_counter
       01F9  _dashboard_initializing
       01FA  _tx_interrupt_counter
       01FC  _can_data_rx
       01FE  _dashboard_index
       01FF  _MOB_error_counter
       0201  _dashboard_count
       0202  _MOB_buffer_free
       0203  _MOB_error
       0204  _dashboard_enabled
       0205  _smpte_alarm_enabled
       0206  _create_message
       0207  _ParamSoftwareRev_Message
       0210  _signal_status_change
       0211  _audio1
       0212  _paudio1
       0213  _audio2
       0214  _paudio2
       0215  _save_settings
       0216  _mode
       0217  _pmode
       0218  _silence_detection_time_interval
       0219  _psilence_detection_time_interval
       021A  _silence_detection_threshold
       021B  _psilence_detection_threshold
       0317  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0317   03AA =    938. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0317  _ad_input2
       0317  __bss_start
       0319  _ad_input1
       031B  _dip_switches
       031C  _ad_result_lower
       031D  _ad_result_upper
       031E  _CANPAGE_temp
       031F  _dashboard_counter_buffer
       03E7  _canbus_status_buffer
       03F6  _message_test_buffer
       045A  _timer0_interrupt_occurred
       045C  _MOb_buffer
       053D  _ParameterWebsite
       0541  _ParamWebsite
       0545  _ParameterName
       0549  _ParamName
       054D  _ParamManuName
       0551  _ParamSoftwareRev
       0555  _ParamBoardRev
       0559  _ParamProductName
       055D  _ParameterManu
       0561  _ParameterSoftware
       0565  _ParameterBoard
       0569  _ParameterProduct
       056D  _MenuName1
       0571  _MenuName0
       0575  _MenuName
       0579  _MenuSet1
       057D  _MenuSet
       0581  _Menu3OID
       0585  _Menu2OID
       0589  _Menu1OID
       058D  _Menu0OID
       0591  _ParamOIDS
       0595  _Parameter34
       0599  _Parameter33
       059D  _Parameter36
       05A1  _Parameter31
       05A5  _Parameter23
       05A9  _Parameter32
       05AD  _Parameter22
       05B1  _Parameter21
       05B5  _ptone_generation
       05B6  _Current_Message_Parameter
       05BA  _Current_Message
       06BE  _ad_result_lower_dashboard
       06BF  _ad_result_upper_dashboard
       06C0  _tone_generation
       06C1  __bss_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   004C =     76. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\iccv7avr\lib\crtatmega.o	[ crtatmega.s ]
v100w.o	[ v100w.c ]
AA6201A.o	[ AA6201A.c ]
ADC.o	[ ADC.c ]
eeprom.o	[ eeprom.c ]
CAN.o	[ CAN.c ]
common.o	[ common.c ]
Dashboard.o	[ Dashboard.c ]
<library>	[ strlen.s, asave.s, div32.s, emul16s.s, gpop5.s, gpush.s, gpushx.s, gpushz.s, gpusha.s, gpushb.s, lneg.s ]
[ struct.s, eepromrm169.s, eepromwm169.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

