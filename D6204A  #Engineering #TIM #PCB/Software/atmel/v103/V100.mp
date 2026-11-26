NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                        func_lit   0094   0036 =     54. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0094  __func_lit_start
       00CA  __func_lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             lit   00CA   05D6 =   1494. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       00CA  _crcTable
       00CA  __lit_start
       02CA  _MenuName_Message
       02D8  _MenuName1_Message
       02EA  _MenuName0_Message
       02FA  _Menu1OID_Message
       0302  _Menu2OID_Message
       030E  _Menu3OID_Message
       0318  _MenuSet_Message
       0323  _MenuSet1_Message
       032F  _ParamOIDS_Message
       0349  _ParamName_Message
       036F  _ParamManuName_Message
       0385  _Menu0OID_Message
       0393  _ParamProductName_Message
       039E  _ParamWebsite_Message
       03B4  _ParameterWebsite_Message
       03C9  _ParameterProduct_Message
       03DE  _ParameterName_Message
       03F0  _ParameterManu_Message
       0406  _ParameterSoftware_Message
       0420  _Parameter21_Message
       0485  _Parameter22_Message
       04B3  _Parameter31_Message
       04D2  _Parameter32_Message
       04FA  _Parameter34_Message
       0548  _Parameter35_Message
       059F  __ctype
       06A0  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   06A0   006D =    109. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       06A0  __idata_start
       070D  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   070E   7686 =  30342. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0387  __start
       0387  __text_start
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
       0585  _adc_init
       0590  _AD_CONVERTER_RESULT
       05B9  _AD_CONVERTER_SETUP
       05ED  _ADDRESS_TABLE
       06D1  _ALTERA_RESET
       06DB  _write_data
       06F6  _read_data
       0706  _read_data1
       0716  _read_data2
       0726  _ALTERA_read_write
       073E  _ALTERA_read
       075A  _ALTERA_read_write_data
       0776  _EEPROM_initialization
       077A  _SAVE_DATA
       078B  _READ_BOARD_ISSUE
       079E  _init_CS8416
       07B5  _CS8416_write_ALL
       07C4  _CS8416_write1
       07D3  _CS8416_write_data
       07E4  _CS8416_read1
       07F8  _CS8416_read_data
       0808  _CS8416_READ_LOCK_ALL
       0817  _CS8416_READ_SAMPLE_RATE
       0826  _RESET_CS8416
       0880  _PROCESS_MODES
       0892  _PROCESS_EQ_PUSHBUTTONS
       0899  _READ_SWITCHES
       08A5  _TRANSLATE_SWITCHES
       08BD  _DEBOUNCE_PUSHBUTTONS
       08D1  _TRANSLATE_EQ_PUSHBUTTONS
       08ED  _ALTERA_write
       0964  _ALTERA_SORT
       099E  _AK4396_RESET
       09AC  _AK4396_POWER_DOWN
       09AE  _REFRESH_AK4396
       09D8  _AK4396_write
       09E6  _AK4396_write_data
       09F7  _AK4396_attenuation_table
       0A2A  _timer0_init
       0A38  _timer0_ovf_isr
       0AA8  _timer1_init
       0ACB  _timer1_ovf_isr
       0B95  _can_rx_isr
       0E2F  _CANRX
       0F2F  _CANRX_buffer
       1049  _getMessageCrc
       1076  _getMessageCrc1
       10A3  _CANreset
       1575  _Upgrade_CANreset
       1A51  _CANinit
       1A74  _MultiFrameMessageTransmission
       1CC3  _MultiFrameMessageTransmission1
       1EAE  _MultiFrameMessageReception
       20E5  _CANTX
       21D8  _CANTX_BUFFER_CHECK
       2232  _MOB_ERROR_CHECKER
       2259  _STANDBY_MODE
       225F  _ENABLE_MODE
       227E  _CAN_FUNCTIONS
       229A  _PARAMETER_UPDATE
       2303  _DATA_SETUP
       255F  _CAN_TX_TIMER
       2841  _DASHBOARD_RESPONSE_SETUP
       3BA9  _SAVE_INFORMATION_EEPROM
       3BBB  _RESTORE_INFORMATION_EEPROM
       3BD3  _readFlashBytes
       3BF9  _readFlashString
       3C2E  _copyConstString
       3C53  _readSupplierName
       3C7A  _getSupplierName
       3C93  _readHardwareType
       3CA8  _getHardwareType
       3CB9  _readProductType
       3CDE  _getProductType
       3CF7  _readSerialNumber
       3D0C  _getSerialNumber
       3D23  _readMibBaseOid
       3D38  _getMibBaseOid
       3D58  _readProductName
       3D74  _getProductName
       3D8D  _getCardDescriptor
       3D9D  _isSupportedUpgrade
       3DB0  _setBaseProductInfo
       3DF3  push_arg4
       3DF5  push_arg2
       3DF8  empy16s
       3E08  pop_xgsetF0FC
       3E13  push_xgsetF0FC
       3E15  push_xgset30FC
       3E17  push_xgset00FC
       3E19  push_xgset003C
       3E1E  push_xgset300C
       3E23  pop_xgset300C
       3E28  push_xgsetF000
       3E2D  pop_xgsetF000
       3E32  push_xgsetF00C
       3E39  pop_xgsetF00C
       3E40  push_xgset303C
       3E47  pop_xgset303C
       3E4E  push_xgsetF03C
       3E57  pop_xgsetF03C
       3E60  lsl32
       3E6C  lsl8
       3E72  asgnblk
       3E8A  _EEPROMread_extIO
       3E91  _EEPROMwrite_extIO
       3EA0  _cmemcpyx
       3EAC  _cstrncpy
       3EC0  _isprint
       3ECA  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   006D =    109. bytes (rel,con,ram)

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
       012F  _flag_index
       0130  _canbus_status
       0131  _canbus_status_page_hold
       0132  _reboot_device
       0133  _pointer_index
       0134  _interrupt_counter
       0136  _dashboard_initializing
       0137  _tx_interrupt_counter
       0139  _can_data_rx
       013B  _dashboard_index
       013C  _MOB_error_counter
       013E  _dashboard_count
       013F  _index_mob
       0140  _mob_counter
       0141  _MOB_buffer_free
       0142  _MOB_error
       0143  _Last_Fragmented_Frame_MOB_Number
       0144  _rx_pointer_index
       0146  _permit_last_frame
       0147  _dashboard_enabled
       0148  _ParamSoftwareRev_Message
       0151  _signal_status_change
       0152  _aes1_lock
       0153  _aes2_lock
       0154  _paes1_lock
       0155  _paes2_lock
       0156  _save_settings
       0157  _eq1_active
       0158  _eq2_active
       0159  _peq1_active
       015A  _peq2_active
       015B  _calibration
       015C  _pcalibration
       015D  _OID_check1
       015E  _OID_check0
       015F  _frame_tx
       0160  _length_index
       0162  _upgrade_state
       0163  product.c:cardDescriptor
       0165  product.c:mibBaseOid
       0167  product.c:supplierName
       0169  product.c:productType
       016B  product.c:upgradesAllowed
       016C  product.c:ptabOk
       016D  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   016D   0D12 =   3346. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       016D  _cal_switch3
       016D  __bss_start
       016E  _cal_switch2
       016F  _cal_switch1
       0170  _pfs_flag
       0171  _pushbuttons
       0172  _pb_counter
       0173  _pb_release
       0174  _dip_switches
       0175  _ALTERA18
       0176  _ALTERA17
       0177  _ALTERA16
       0178  _ALTERA15
       0179  _ALTERA14
       017A  _ALTERA13
       017B  _ALTERA12
       017C  _ALTERA11
       017D  _ALTERA10
       017E  _ALTERA9
       017F  _ALTERA8
       0180  _ALTERA7
       0181  _ALTERA6
       0182  _ALTERA5
       0183  _ALTERA4
       0184  _ALTERA3
       0185  _ALTERA2
       0186  _ALTERA1
       0187  _ALTERA_BUFFER_in
       0189  _ALTERA_BUFFER_out
       018B  _Adata
       018C  _Astatus
       018D  _Aformat
       018E  _Data
       0195  _MOb_buffer
       0276  _CANPAGE_temp
       0277  _dashboard_counter_buffer
       033F  _canbus_status_buffer
       034E  _buffer_MOb
       092A  _message_test_buffer
       0ABA  _Receive_Upgrade_Data
       0AC1  _Response_Upgrade_Data
       0AC8  _Upgrade
       0AF1  _Receive_Upgrade
       0AF8  _Response_Upgrade
       0AFF  _page_buffer
       0B18  _length_test_buffer
       0B4A  _ptone_generation
       0B4B  _ParameterWebsite
       0B52  _ParamWebsite
       0B59  _ParameterName
       0B60  _ParamName
       0B67  _ParamManuName
       0B6E  _ParamSoftwareRev
       0B75  _ParamBoardRev
       0B7C  _ParamProductName
       0B83  _ParameterManu
       0B8A  _ParameterSoftware
       0B91  _ParameterBoard
       0B98  _ParameterProduct
       0B9F  _MenuName1
       0BA6  _MenuName0
       0BAD  _MenuName
       0BB4  _MenuSet1
       0BBB  _MenuSet
       0BC2  _Menu3OID
       0BC9  _Menu2OID
       0BD0  _Menu1OID
       0BD7  _Menu0OID
       0BDE  _ParamOIDS
       0BE5  _Parameter24
       0BEC  _Parameter35
       0BF3  _Parameter34
       0BFA  _Parameter32
       0C01  _Parameter31
       0C08  _Parameter22
       0C0F  _Parameter21
       0C16  _Response_Upgrade_Data_Message
       0D1A  _Receive_Upgrade_Data_Message
       0E1E  _Response_Upgrade_Message
       0E46  _Receive_Upgrade_Message
       0E6E  _tone_generation
       0E6F  product.c:ptabHeader
       0E7F  __bss_end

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
product.o	[ product.c ]
<library>	[ asave.s, emul16s.s, gpop5.s, gpush.s, gpushx.s, gpushy.s, gpushz.s, gpusha.s, gpushb.s, lsl32.s, lsl8.s ]
[ struct.s, eepromrm169.s, eepromwm169.s, cmemcpyx.s, cstrncpy.s, isprint.s, ctype.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

