NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             lit   0094   0F6D =   3949. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0094  _crcTable
       0094  __lit_start
       0294  _MenuName_Message
       02A2  _MenuName1_Message
       02B4  _MenuName0_Message
       02C4  _MenuName2_Message
       02D9  _MenuName3_Message
       02F0  _Menu0OID_Message
       0300  _Menu1OID_Message
       0318  _Menu2OID_Message
       032E  _Menu4OID_Message
       0338  _Menu3OID_Message
       0340  _MenuSet_Message
       034B  _MenuSet1_Message
       0357  _ParamOIDS_Message
       038D  _ParamProductName_Message
       0398  _ParamName_Message
       03BE  _ParamManuName_Message
       03D4  _ParamWebsite_Message
       03EA  _ParameterWebsite_Message
       03FF  _ParameterProduct_Message
       0414  _ParameterName_Message
       0426  _ParameterManu_Message
       0440  _ParameterBoard_Message
       0457  _ParameterSoftware_Message
       0471  _Parameter21_Message
       04A2  _Parameter24_Message
       04F6  _Parameter22_Message
       054F  _Parameter23_Message
       05A8  _Parameter25_Message
       0601  _Parameter26_Message
       065A  _Parameter27_Message
       06B3  _Parameter28_Message
       070C  _Parameter29_Message
       0765  _Parameter2A_Message
       07BE  _Parameter31_Message
       07F3  _Parameter32_Message
       0828  _Parameter33_Message
       0921  _Parameter34_Message
       0A18  _Parameter35_Message
       0B0F  _Parameter36_Message
       0C06  _Parameter37_Message
       0CFD  _Parameter38_Message
       0DF4  _Parameter39_Message
       0EEB  _Parameter3A_Message
       0FE2  _Parameter3C_Message
       1001  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   1001   0138 =    312. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       1001  __idata_start
       1139  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   113A   78DE =  30942. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       089D  __start
       089D  __text_start
       08BF  _exit
       08C0  _wait
       08C8  _port_init
       08E0  _watchdog_init
       08E5  _initialization
       08FE  _DATA_INITIALIZATION
       090C  _INVERT_DATA
       0918  _MIRROR
       0944  _REFRESH_LEDS
       097E  _PROCESS_AUDIO_INFORMATION
       09D7  _main
       0A3E  _timer0_init
       0A4C  _timer0_ovf_isr
       0AAA  _timer1_init
       0ACD  _timer1_ovf_isr
       0B7B  _can_rx_isr
       0DE4  _CANRX
       0EDC  _getMessageCrc
       0F09  _getMessageCrc1
       0F36  _CANreset
       117E  _CANinit
       119E  _MultiFrameMessageTransmission
       13ED  _MultiFrameMessageTransmission1
       15D8  _CANTX
       16D6  _CANTX_BUFFER_CHECK
       1729  _MOB_ERROR_CHECKER
       1750  _CAN_FUNCTIONS
       1766  _PARAMETER_UPDATE
       181E  _DATA_SETUP
       1C43  _CAN_TX_TIMER
       22FB  _DASHBOARD_RESPONSE_SETUP
       40AC  _adc_init
       40B7  _AD_CONVERTER_RESULT
       40E0  _AD_CONVERTER_SETUP
       4114  _ADDRESS_TABLE
       41F8  _EEPROM_initialization
       41FC  _SAVE_DATA
       420D  _READ_BOARD_ISSUE
       4220  _ALTERA_RESET
       422A  _write_data
       423B  _read_data
       424B  _read_data1
       425B  _read_data2
       426B  _ALTERA_read_write
       4283  _ALTERA_read_write_data
       429F  _init_CS8416
       42B6  _CS8416_write_ALL
       42D3  _CS8416_write1
       42E2  _CS8416_write2
       42F1  _CS8416_write3
       4300  _CS8416_write4
       430F  _CS8416_write5
       431E  _CS8416_write6
       432D  _CS8416_write7
       433C  _CS8416_write8
       434B  _CS8416_write_data
       435C  _CS8416_read1
       4370  _CS8416_read2
       4384  _CS8416_read3
       4398  _CS8416_read4
       43AC  _CS8416_read5
       43C0  _CS8416_read6
       43D4  _CS8416_read7
       43E8  _CS8416_read8
       43FC  _CS8416_read_data
       440C  _CS8416_READ_LOCK_ALL
       4458  _RESET_CS8416
       44B8  push_xgset300C
       44BD  pop_xgset300C
       44C2  push_xgsetF00C
       44C9  pop_xgsetF00C
       44D0  push_xgset303C
       44D7  pop_xgset303C
       44DE  asgnblk
       44F6  _EEPROMread_extIO
       44FD  _EEPROMwrite_extIO
       450C  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0138 =    312. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  __data_start
       0100  _no_lock_counter
       0102  _audio_leds_on
       0103  _metadata_counter
       0105  _format_alternate
       0106  _mod_address
       0107  _slot_address
       0108  _pslot_address
       0109  _Dolby_card_installed
       010A  _default_option
       010B  _destination_address
       010C  _message_type
       010D  _message_type_response
       010E  _length
       010F  _flags
       0110  _frame_count
       0111  _mob_temp
       0112  _allow_tx
       0113  _command_response
       0114  _initial_start
       0115  _time_elasped
       0119  _timer_constant
       011D  _message_index
       011E  _MOB_test_buffer
       0182  _MOB_test_index
       0183  _MOB_read_buffer
       01E7  _source_test_index
       01E8  _canbus_status
       01E9  _canbus_status_page_hold
       01EA  _reboot_device
       01EB  _pointer_index
       01EC  _interrupt_counter
       01EE  _dashboard_initializing
       01EF  _tx_interrupt_counter
       01F1  _can_data_rx
       01F3  _dashboard_index
       01F4  _MOB_error_counter
       01F6  _MOB_buffer_free
       01F7  _MOB_error
       01F8  _ParamBoardRev_Message
       0202  _ParamSoftwareRev_Message
       020B  _group_sel1
       020C  _group_sel2
       020D  _cascade
       020E  _aes1_output
       020F  _aes2_output
       0210  _aes3_output
       0211  _aes4_output
       0212  _aes5_output
       0213  _aes6_output
       0214  _aes7_output
       0215  _aes8_output
       0216  _parameter_change
       0217  _parameter_tx_complete
       0218  _parameter_refresh
       0219  _sdi_format
       021A  _aes1_lock
       021B  _aes2_lock
       021C  _aes3_lock
       021D  _aes4_lock
       021E  _aes5_lock
       021F  _aes6_lock
       0220  _aes7_lock
       0221  _aes8_lock
       0222  _paes1_lock
       0223  _paes2_lock
       0224  _paes3_lock
       0225  _paes4_lock
       0226  _paes5_lock
       0227  _paes6_lock
       0228  _paes7_lock
       0229  _paes8_lock
       022A  _psdi_format
       022B  _pgroup_sel1
       022C  _pgroup_sel2
       022D  _signal_status_change
       022E  _board_revision
       022F  _ad_result
       0231  _ad_flag
       0232  _ad_counter
       0234  _counter
       0235  _lock_status
       0236  _lock_counter
       0238  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0238   03DD =    989. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0238  _pgpi2_status
       0238  __bss_start
       0239  _gpi2_status
       023A  _pgpi1_status
       023B  _gpi1_status
       023C  _gpi2_counter
       023D  _gpi2_release
       023E  _gpi2_pressed
       023F  _error0
       0240  _gpi2_active
       0241  _gpi1_active
       0242  _MOb_buffer
       0323  _CANPAGE_temp
       0324  _dashboard_counter_buffer
       03EC  _canbus_status_buffer
       03FB  _message_test_buffer
       045F  _ParameterWebsite
       0463  _ParamWebsite
       0467  _ParameterName
       046B  _ParamName
       046F  _ParamManuName
       0473  _ParamSoftwareRev
       0477  _ParamBoardRev
       047B  _ParamProductName
       047F  _ParameterManu
       0483  _ParameterSoftware
       0487  _ParameterBoard
       048B  _ParameterProduct
       048F  _MenuName3
       0493  _MenuName2
       0497  _MenuName1
       049B  _MenuName0
       049F  _MenuName
       04A3  _MenuSet2
       04A7  _MenuSet1
       04AB  _MenuSet
       04AF  _Menu4OID
       04B3  _Menu3OID
       04B7  _Menu2OID
       04BB  _Menu1OID
       04BF  _Menu0OID
       04C3  _ParamOIDS
       04C7  _Parameter319
       04CB  _Parameter318
       04CF  _Parameter317
       04D3  _Parameter316
       04D7  _Parameter315
       04DB  _Parameter314
       04DF  _Parameter313
       04E3  _Parameter312
       04E7  _Parameter311
       04EB  _Parameter310
       04EF  _Parameter3C
       04F3  _Parameter3B
       04F7  _Parameter3A
       04FB  _Parameter38
       04FF  _Parameter39
       0503  _Parameter37
       0507  _Parameter36
       050B  _Parameter35
       050F  _Parameter34
       0513  _Parameter33
       0517  _Parameter32
       051B  _Parameter31
       051F  _Parameter214
       0523  _Parameter213
       0527  _Parameter212
       052B  _Parameter211
       052F  _Parameter210
       0533  _Parameter2F
       0537  _Parameter2E
       053B  _Parameter2D
       053F  _Parameter2C
       0543  _Parameter2B
       0547  _Parameter2A
       054B  _Parameter29
       054F  _Parameter28
       0553  _Parameter27
       0557  _Parameter26
       055B  _Parameter25
       055F  _Parameter24
       0563  _Parameter23
       0567  _Parameter22
       056B  _Parameter21
       056F  _save_settings
       0570  _audio2
       0571  _audio1
       0572  _ALTERA_BUFFER_in
       05C2  _ALTERA_BUFFER_out
       0612  _Adata
       0613  _Astatus
       0614  _Aformat
       0615  __bss_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   004C =     76. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\iccv7avr\lib\crtatmega.o	[ crtatmega.s ]
v100w.o	[ v100w.c ]
CAN_mod.o	[ CAN_mod.c ]
M6204A.o	[ M6204A.c ]
ADC.o	[ ADC.c ]
Dashboard.o	[ Dashboard.c ]
eeprom.o	[ eeprom.c ]
altera.o	[ altera.c ]
cs84xx.o	[ cs84xx.c ]
<library>	[ gpushx.s, gpushz.s, gpusha.s, struct.s, eepromrm169.s, eepromwm169.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

