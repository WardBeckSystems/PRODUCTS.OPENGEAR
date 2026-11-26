NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             lit   0094   04C7 =   1223. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0094  _MenuName_Message
       0094  __lit_start
       00A2  _MenuName1_Message
       00B4  _MenuName0_Message
       00C4  _Menu1OID_Message
       00CC  _Menu2OID_Message
       00D2  _Menu0OID_Message
       00E2  _MenuSet_Message
       00ED  _MenuSet1_Message
       00F9  _ParamOIDS_Message
       0115  _ParamProductName_Message
       0120  _ParamName_Message
       0140  _ParamManuName_Message
       0156  _ParamWebsite_Message
       016C  _ParameterWebsite_Message
       0181  _ParameterProduct_Message
       0196  _ParameterName_Message
       01A8  _ParameterManu_Message
       01C2  _ParameterBoard_Message
       01D9  _ParameterSoftware_Message
       01F3  _Parameter1_Message
       021B  _Parameter2_Message
       0244  _Parameter24_Message
       0297  _Parameter3_Message
       02D0  _Parameter4_Message
       030A  _Parameter5_Message
       0332  _Parameter6_Message
       035B  _crcTable
       055B  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   055B   0125 =    293. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       055B  __idata_start
       0680  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0680   4966 =  18790. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0340  __text_start
       0340  __start
       0360  _exit
       0361  _wait
       0369  _port_init
       0380  _watchdog_init
       0385  _initialization
       03A0  _DATA_INITIALIZATION
       03A6  _MODE_SELECTOR
       03BC  _REFRESH_LEDS
       03D3  _INVERT_DATA
       03DF  _main
       044E  _adc_init
       0459  _AD_CONVERTER_RESULT
       0482  _AD_CONVERTER_SETUP
       04B6  _ADDRESS_TABLE
       059C  _ALTERA_RESET
       05A6  _write_data
       05B9  _read_data
       05C9  _read_data1
       05D9  _read_data2
       05E9  _ALTERA_read_write
       0603  _ALTERA_read
       0621  _ALTERA_read_write_data
       063C  _EEPROM_initialization
       0640  _SAVE_DATA
       0650  _READ_BOARD_ISSUE
       0662  _init_CS8416
       0679  _CS8416_write_ALL
       0688  _CS8416_write1
       0697  _CS8416_write_data
       06AA  _CS8416_read1
       06BD  _CS8416_read_data
       06CD  _CS8416_READ_LOCK_ALL
       06DB  _RESET_CS8416
       0735  _PROCESS_MODES
       074B  _PROCESS_EQ_PUSHBUTTONS
       0752  _READ_SWITCHES
       075E  _TRANSLATE_SWITCHES
       0776  _DEBOUNCE_PUSHBUTTONS
       078A  _TRANSLATE_EQ_PUSHBUTTONS
       07A6  _ALTERA_write
       07BA  _PARAMETER_UPDATE
       0813  _DATA_SETUP
       0AA0  _CAN_TX_TIMER
       0C7D  _DASHBOARD_RESPONSE_SETUP
       1AA8  _timer0_init
       1AB6  _timer0_ovf_isr
       1B14  _timer1_init
       1B37  _timer1_ovf_isr
       1BBD  _can_rx_isr
       1DFD  _CANRX
       1EF5  _getMessageCrc
       1F27  _getMessageCrc1
       1F59  _CANreset
       20E0  _CANinit
       2100  _MultiFrameMessageTransmission
       234A  _MultiFrameMessageTransmission1
       2530  _CANTX
       262E  _CANTX_BUFFER_CHECK
       2683  _MOB_ERROR_CHECKER
       26AA  _CAN_FUNCTIONS
       26C0  _AK4396_RESET
       26CE  _REFRESH_AK4396
       26E8  _AK4396_write
       26F6  _AK4396_write_data
       2709  _AK4396_attenuation_table
       273C  empy16s
       274C  pop_xgset003C
       2751  pop_xgsetF0FC
       275C  push_xgsetF0FC
       275E  push_xgset30FC
       2760  push_xgset00FC
       2762  push_xgset003C
       2767  push_xgset300C
       276C  pop_xgset300C
       2771  push_xgsetF000
       2776  pop_xgsetF000
       277B  push_xgsetF00C
       2782  pop_xgsetF00C
       2789  push_xgset303C
       2790  pop_xgset303C
       2797  push_lset
       27AE  pop_lset
       27C5  asgnblk
       27DD  _EEPROMread_extIO
       27E2  _EEPROMwrite_extIO
       27F3  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0125 =    293. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  __data_start
       0100  _eq1_active
       0101  _eq2_active
       0102  _eq_pushbuttons
       0103  _aes1_lock
       0104  _aes2_lock
       0105  _pb
       0106  _eq_refresh
       0107  _select1
       0108  _select2
       0109  _pselect1
       010A  _pselect2
       010B  _output_switch1
       010C  _output_switch2
       010D  _slot_address
       010E  _pslot_address
       010F  _mod_address
       0110  _ad_result
       0112  _ad_flag
       0113  _ad_counter
       0115  _counter
       0116  _pALTERA13
       0117  _lock_status
       0118  _lock_counter
       011A  _board_revision
       011B  _paes1_lock
       011C  _paes2_lock
       011D  _peq1_active
       011E  _peq2_active
       011F  _signal_status_change
       0120  _ParamBoardRev_Message
       012A  _ParamSoftwareRev_Message
       0133  _parameter_change
       0134  _parameter_refresh
       0135  _parameter_tx_complete
       0136  _destination_address
       0137  _message_type
       0138  _message_type_response
       0139  _length
       013A  _flags
       013B  _frame_count
       013C  _mob_temp
       013D  _allow_tx
       013E  _command_response
       013F  _initial_start
       0140  _time_elasped
       0144  _timer_constant
       0148  _message_index
       0149  _MOB_test_buffer
       01AD  _MOB_test_index
       01AE  _MOB_read_buffer
       0212  _source_test_index
       0213  _canbus_status
       0214  _canbus_status_page_hold
       0215  _reboot_device
       0216  _pointer_index
       0217  _interrupt_counter
       0219  _dashboard_initializing
       021A  _tx_interrupt_counter
       021C  _can_data_rx
       021E  _dashboard_index
       021F  _MOB_error_counter
       0221  _MOB_buffer_free
       0222  _MOB_error
       0223  _AK4396_left_ch_attenuation
       0224  _AK4396_right_ch_attenuation
       0225  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0225   0345 =    837. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0225  __bss_start
       0225  _pushbuttons
       0226  _pb_counter
       0227  _pb_release
       0228  _ALTERA18
       0229  _ALTERA17
       022A  _ALTERA16
       022B  _ALTERA15
       022C  _ALTERA14
       022D  _ALTERA13
       022E  _ALTERA12
       022F  _ALTERA11
       0230  _ALTERA10
       0231  _ALTERA9
       0232  _ALTERA8
       0233  _ALTERA7
       0234  _ALTERA6
       0235  _ALTERA5
       0236  _ALTERA4
       0237  _ALTERA3
       0238  _ALTERA2
       0239  _ALTERA1
       023A  _ALTERA_BUFFER_in
       028A  _ALTERA_BUFFER_out
       02DA  _Adata
       02DB  _Astatus
       02DC  _Aformat
       02DD  _ParameterWebsite
       02E1  _ParamWebsite
       02E5  _ParameterName
       02E9  _ParamName
       02ED  _ParamManuName
       02F1  _ParamSoftwareRev
       02F5  _ParamBoardRev
       02F9  _ParamProductName
       02FD  _ParameterManu
       0301  _ParameterSoftware
       0305  _ParameterBoard
       0309  _ParameterProduct
       030D  _MenuName1
       0311  _MenuName0
       0315  _MenuName
       0319  _MenuSet1
       031D  _MenuSet
       0321  _Menu2OID
       0325  _Menu1OID
       0329  _Menu0OID
       032D  _ParamOIDS
       0331  _Parameter24
       0335  _Parameter6
       0339  _Parameter5
       033D  _Parameter4
       0341  _Parameter3
       0345  _Parameter2
       0349  _Parameter1
       034D  _MOb_buffer
       042E  _CANPAGE_temp
       042F  _dashboard_counter_buffer
       04F7  _canbus_status_buffer
       0506  _message_test_buffer
       056A  __bss_end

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
CAN_mod.o	[ CAN_mod.c ]
AK4396.o	[ AK4396.c ]
<library>	[ emul16s.s, gpop2.s, gpop5.s, gpush.s, gpushx.s, gpushy.s, gpushz.s, gpusha.s, lpush.s, struct.s, eepromrm169.s ]
[ eepromwm169.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

