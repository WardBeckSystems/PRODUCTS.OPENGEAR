NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             lit   0094   1732 =   5938. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0094  _MenuName_Message
       0094  __lit_start
       00A2  _MenuName0_Message
       00B2  _MenuName1_Message
       00C5  _MenuName2_Message
       00D4  _MenuName3_Message
       00E9  _Menu0OID_Message
       00F9  _Menu1OID_Message
       0115  _Menu2OID_Message
       012B  _Menu3OID_Message
       0145  _Menu4OID_Message
       015F  _MenuSet_Message
       016A  _MenuSet1_Message
       0176  _ParamOIDS_Message
       01DC  _ParamProductName_Message
       01E7  _ParamName_Message
       020B  _ParamManuName_Message
       0221  _ParamWebsite_Message
       0237  _ParameterWebsite_Message
       024C  _ParameterProduct_Message
       0261  _ParameterName_Message
       0273  _ParameterManu_Message
       028D  _ParameterBoard_Message
       02A4  _ParameterSoftware_Message
       02BE  _Parameter21_Message
       02EF  _Parameter24_Message
       0343  _Parameter22_Message
       03A6  _Parameter23_Message
       0409  _Parameter25_Message
       0468  _Parameter26_Message
       04C7  _Parameter27_Message
       0526  _Parameter28_Message
       0585  _Parameter29_Message
       05E4  _Parameter2A_Message
       0643  _Parameter2B_Message
       06A2  _Parameter2C_Message
       0701  _Parameter33_Message
       07FF  _Parameter34_Message
       08FD  _Parameter35_Message
       09FB  _Parameter36_Message
       0AF9  _Parameter37_Message
       0BF7  _Parameter38_Message
       0CF5  _Parameter39_Message
       0DF3  _Parameter3A_Message
       0EF1  _Parameter3C_Message
       0F10  _Parameter3D_Message
       0F2F  _Parameter3E_Message
       0F4E  _Parameter310_Message
       0F7B  _Parameter311_Message
       0FA8  _Parameter312_Message
       0FD1  _Parameter313_Message
       0FFA  _Parameter314_Message
       1023  _Parameter315_Message
       104C  _Parameter316_Message
       1075  _Parameter317_Message
       109E  _Parameter318_Message
       10C7  _Parameter319_Message
       10F0  _Parameter31A_Message
       11E4  _Parameter31B_Message
       120B  _Parameter31C_Message
       122A  _Parameter31D_Message
       1248  _Parameter31E_Message
       1298  _Parameter31F_Message
       12B7  _Parameter320_Message
       13AB  _Parameter321_Message
       149F  _Parameter322_Message
       1593  _Parameter323_Message
       15C6  _crcTable
       17C6  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   17C6   0153 =    339. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       17C6  __idata_start
       1919  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   191A   ABC4 =  43972. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0C8D  __text_start
       0C8D  __start
       0CAD  _exit
       0CAE  _wait
       0CB6  _port_init
       0CD0  _watchdog_init
       0CD5  _initialization
       0CEC  _DATA_INITIALIZATION
       0CF7  _INVERT_DATA
       0D03  _MIRROR
       0D39  _REFRESH_LEDS
       0D4D  _main
       0DB8  _PARAMETER_UPDATE
       0E90  _DATA_SETUP
       145C  _CAN_TX_TIMER
       1B15  _DASHBOARD_RESPONSE_SETUP
       50D7  _adc_init
       50E2  _AD_CONVERTER_RESULT
       510B  _AD_CONVERTER_SETUP
       513F  _ADDRESS_TABLE
       5225  _ALTERA_RESET
       522F  _write_data
       5243  _read_data
       5254  _read_data1
       5265  _read_data2
       5276  _ALTERA_read_write
       52A5  _ALTERA_read
       52E8  _ALTERA_read_write_data
       5305  _EEPROM_initialization
       5309  _SAVE_DATA
       531A  _READ_BOARD_ISSUE
       532D  _init_SHARC
       532F  _SHARC_RESET
       533A  _READ_GS1559_STATUS
       534B  _PROCESS_SDI_LOCK_STATUS
       5363  _PROCESS_HD_SD_CONTROL
       536B  _GS1559_WRITE
       5395  _GS1559_READ
       53BE  _GS1559_READ_REGISTER
       53EA  _GS1559_WRITE_REGISTER
       53F2  _GS1531_WRITE
       541C  _GS1531_READ
       5445  _GS1531_READ_REGISTER
       5456  _timer0_init
       5464  _timer0_ovf_isr
       54D0  _timer1_init
       54F3  _timer1_ovf_isr
       5595  _can_rx_isr
       57FC  _CANRX
       58F5  _getMessageCrc
       5927  _getMessageCrc1
       5959  _CANreset
       5BA0  _CANinit
       5BC0  _MultiFrameMessageTransmission
       5E0A  _MultiFrameMessageTransmission1
       5FF0  _CANTX
       60F5  _CANTX_BUFFER_CHECK
       6151  _MOB_ERROR_CHECKER
       6179  _STANDBY_MODE
       617F  _ENABLE_MODE
       619E  _CAN_FUNCTIONS
       61B9  asr16
       61C0  empy16s
       61D0  push_xgset5
       61D2  push_xgset4
       61D4  push_xgset3
       61D6  push_xgset2
       61D8  push_xgset1
       61DB  pop_xgset5
       61DD  pop_xgset4
       61DF  pop_xgset3
       61E1  pop_xgset2
       61E3  pop_xgset1
       61E4  xpop
       61F7  push_xgsetx
       61FC  pop_xgsetx
       6201  push_xgsety
       6206  pop_xgsety
       620B  push_lset
       6222  pop_lset
       6239  lsr16
       6240  asgnblk
       6258  _EEPROMread_extIO
       625D  _EEPROMwrite_extIO
       626F  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0153 =    339. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  __data_start
       0100  _mod_address
       0101  _slot_address
       0102  _pslot_address
       0103  _Dolby_card_installed
       0104  _error0
       0105  _default_option
       0106  _ParamBoardRev_Message
       0110  _ParamSoftwareRev_Message
       0119  _group_sel1
       011A  _group_sel2
       011B  _cascade
       011C  _aes1_output
       011D  _aes2_output
       011E  _aes3_output
       011F  _aes4_output
       0120  _aes5_output
       0121  _aes6_output
       0122  _aes7_output
       0123  _aes8_output
       0124  _parameter_change
       0125  _parameter_tx_complete
       0126  _parameter_refresh
       0127  _aes1_lock
       0128  _aes2_lock
       0129  _aes3_lock
       012A  _aes4_lock
       012B  _aes5_lock
       012C  _aes6_lock
       012D  _aes7_lock
       012E  _aes8_lock
       012F  _aes_lock1
       0130  _aes_lock2
       0131  _aes1_input_trim
       0132  _aes2_input_trim
       0133  _embedded_aes1_input_trim
       0134  _embedded_aes2_input_trim
       0135  _embedded_aes3_input_trim
       0136  _embedded_aes4_input_trim
       0137  _embedded_aes5_input_trim
       0138  _embedded_aes6_input_trim
       0139  _embedded_aes7_input_trim
       013A  _embedded_aes8_input_trim
       013B  _paes1_lock
       013C  _paes2_lock
       013D  _paes3_lock
       013E  _paes4_lock
       013F  _paes5_lock
       0140  _paes6_lock
       0141  _paes7_lock
       0142  _paes8_lock
       0143  _paes_lock1
       0144  _paes_lock2
       0145  _psdi_format
       0146  _pgroup_sel1
       0147  _pgroup_sel2
       0148  _audio1
       0149  _audio2
       014A  _save_settings_output
       014B  _save_settings_input
       014C  _save_settings_audio
       014D  _signal_status_change
       014E  _agc_input
       014F  _agc_input2
       0150  _agc_input3
       0151  _agc_input4
       0152  _target1
       0153  _target2
       0154  _ratio1
       0155  _ratio2
       0156  _range1
       0157  _range2
       0158  _peak1
       0159  _peak2
       015A  _threshold
       015B  _board_revision
       015C  _ad_result
       015E  _ad_flag
       015F  _ad_counter
       0161  _counter
       0162  _pALTERA13
       0163  _CD
       0164  _destination_address
       0165  _message_type
       0166  _message_type_response
       0167  _length
       0168  _flags
       0169  _frame_count
       016A  _mob_temp
       016B  _allow_tx
       016C  _completed_CAN_tx
       016D  _command_response
       016E  _start_parameter_dump
       016F  _time_elasped
       0173  _timer_constant
       0177  _message_index
       0178  _MOB_test_buffer
       01DC  _MOB_test_index
       01DD  _MOB_read_buffer
       0241  _source_test_index
       0242  _canbus_status
       0243  _canbus_status_page_hold
       0244  _reboot_device
       0245  _pointer_index
       0246  _interrupt_counter
       0248  _dashboard_initializing
       0249  _tx_interrupt_counter
       024B  _can_data_rx
       024D  _dashboard_index
       024E  _MOB_error_counter
       0250  _dashboard_count
       0251  _MOB_buffer_free
       0252  _MOB_error
       0253  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0253   03F8 =   1016. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0253  _agc_or_leveler
       0253  __bss_start
       0254  _ParameterWebsite
       0258  _ParamWebsite
       025C  _ParameterName
       0260  _ParamName
       0264  _ParamManuName
       0268  _ParamSoftwareRev
       026C  _ParamBoardRev
       0270  _ParamProductName
       0274  _ParameterManu
       0278  _ParameterSoftware
       027C  _ParameterBoard
       0280  _ParameterProduct
       0284  _MenuName3
       0288  _MenuName2
       028C  _MenuName1
       0290  _MenuName0
       0294  _MenuName
       0298  _MenuSet2
       029C  _MenuSet1
       02A0  _MenuSet
       02A4  _Menu4OID
       02A8  _Menu3OID
       02AC  _Menu2OID
       02B0  _Menu1OID
       02B4  _Menu0OID
       02B8  _ParamOIDS
       02BC  _Parameter323
       02C0  _Parameter322
       02C4  _Parameter321
       02C8  _Parameter320
       02CC  _Parameter31F
       02D0  _Parameter31E
       02D4  _Parameter31D
       02D8  _Parameter31C
       02DC  _Parameter31B
       02E0  _Parameter31A
       02E4  _Parameter319
       02E8  _Parameter318
       02EC  _Parameter317
       02F0  _Parameter316
       02F4  _Parameter315
       02F8  _Parameter314
       02FC  _Parameter313
       0300  _Parameter312
       0304  _Parameter311
       0308  _Parameter310
       030C  _Parameter3E
       0310  _Parameter3D
       0314  _Parameter3C
       0318  _Parameter3A
       031C  _Parameter38
       0320  _Parameter39
       0324  _Parameter37
       0328  _Parameter36
       032C  _Parameter35
       0330  _Parameter34
       0334  _Parameter33
       0338  _Parameter32
       033C  _Parameter31
       0340  _Parameter2C
       0344  _Parameter2B
       0348  _Parameter2A
       034C  _Parameter29
       0350  _Parameter28
       0354  _Parameter27
       0358  _Parameter26
       035C  _Parameter25
       0360  _Parameter24
       0364  _Parameter23
       0368  _Parameter22
       036C  _Parameter21
       0370  _ALTERA19
       0371  _ALTERA_BUFFER_in
       03C1  _ALTERA_BUFFER_out
       0411  _ALTERA18
       0412  _ALTERA17
       0413  _ALTERA16
       0414  _ALTERA15
       0415  _ALTERA14
       0416  _ALTERA13
       0417  _ALTERA12
       0418  _ALTERA11
       0419  _ALTERA10
       041A  _ALTERA9
       041B  _ALTERA8
       041C  _ALTERA7
       041D  _ALTERA6
       041E  _ALTERA5
       041F  _ALTERA4
       0420  _ALTERA3
       0421  _ALTERA2
       0422  _ALTERA1
       0423  _dvb_asi
       0424  _gs1559_locked
       0425  _gs1559_interlace_progressive
       0426  _gs1559_video_standard
       0427  _gs1531_video_standard
       0429  _lock59
       042A  _sdi_format
       042B  _sd_hd
       042C  _smpte
       042D  _rc_byp
       042E  _MOb_buffer
       050F  _CANPAGE_temp
       0510  _dashboard_counter_buffer
       05D8  _canbus_status_buffer
       05E7  _message_test_buffer
       064B  __bss_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   004C =     76. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\iccv7avr\lib\crtatmega.o	[ crtatmega.s ]
v100w.o	[ v100w.c ]
M6205A.o	[ M6205A.c ]
ADC.o	[ ADC.c ]
altera.o	[ altera.c ]
eeprom.o	[ eeprom.c ]
sharc.o	[ sharc.c ]
gennum.o	[ gennum.c ]
CAN.o	[ CAN.c ]
<library>	[ asr16.s, emul16s.s, gpush_new.s, gpush_newx.s, gpush_newy.s, lpush.s, lsr16.s, struct.s, eepromrm169.s ]
[ eepromwm169.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

