NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             lit   0094   0E80 =   3712. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0094  _crcTable
       0094  __lit_start
       0294  _MenuName_Message
       02A2  _MenuName0_Message
       02B2  _MenuName1_Message
       02C7  _MenuName2_Message
       02D6  _MenuName3_Message
       02E2  _Menu0OID_Message
       02F4  _Menu1OID_Message
       0300  _Menu2OID_Message
       031C  _Menu3OID_Message
       0336  _Menu4OID_Message
       0344  _MenuSet_Message
       034F  _MenuSet1_Message
       035B  _ParamOIDS_Message
       039B  _ParamProductName_Message
       03A6  _ParamName_Message
       03CA  _ParamManuName_Message
       03E0  _ParamWebsite_Message
       03F6  _ParameterWebsite_Message
       040B  _ParameterProduct_Message
       0420  _ParameterName_Message
       0432  _ParameterManu_Message
       044C  _ParameterBoard_Message
       0463  _ParameterSoftware_Message
       047D  _Parameter24_Message
       04AE  _Parameter21_Message
       0502  _Parameter22_Message
       0565  _Parameter23_Message
       05C8  _Parameter25_Message
       0627  _Parameter26_Message
       0686  _Parameter27_Message
       06E5  _Parameter28_Message
       0744  _Parameter29_Message
       07A3  _Parameter2A_Message
       0802  _Parameter2B_Message
       0861  _Parameter2C_Message
       08C0  _Parameter31_Message
       0946  _Response31_Message
       095A  _Parameter32_Message
       096D  _Response32_Message
       09AC  _Parameter33_Message
       0A9F  _Parameter34_Message
       0ABC  _Parameter35_Message
       0AE7  _Parameter3C_Message
       0AE8  _Parameter3D_Message
       0AE9  _Parameter3E_Message
       0AEA  _Parameter31A_Message
       0BDE  _Parameter41_Message
       0BF3  _Response41_Message
       0BF9  _Parameter31B_Message
       0C20  _Parameter31C_Message
       0C3F  _Parameter31D_Message
       0C5D  _Parameter31E_Message
       0CAD  _Parameter31F_Message
       0CCC  _Parameter323_Message
       0E13  __ctype
       0F14  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   0F14   01F0 =    496. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0F14  __idata_start
       1104  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   1104   9CC8 =  40136. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0882  __text_start
       0882  __start
       08A4  _exit
       08A5  _wait
       08AD  _port_init
       08C7  _watchdog_init
       08CC  _initialization
       08E3  _DATA_INITIALIZATION
       08EE  _INVERT_DATA
       08FA  _MIRROR
       0926  _REFRESH_LEDS
       093A  _main
       098B  _adc_init
       0996  _AD_CONVERTER_RESULT
       09BF  _AD_CONVERTER_SETUP
       09F3  _ADDRESS_TABLE
       0AD7  _ALTERA_RESET
       0AE1  _write_data
       0AF2  _read_data
       0B02  _read_data1
       0B12  _read_data2
       0B22  _ALTERA_read_write
       0B4F  _ALTERA_read
       0BA5  _ALTERA_read_write_data
       0BC0  _init_SHARC
       0BC2  _SHARC_RESET
       0BCD  _READ_GS1559_STATUS
       0BDE  _PROCESS_SDI_LOCK_STATUS
       0BF6  _PROCESS_HD_SD_CONTROL
       0BFE  _GS1559_WRITE
       0C1E  _GS1559_READ
       0C42  _GS1559_READ_REGISTER
       0C6E  _GS1559_WRITE_REGISTER
       0C76  _GS1531_WRITE
       0C96  _GS1531_READ
       0CBA  _GS1531_READ_REGISTER
       0CCB  _timer0_init
       0CD9  _timer0_ovf_isr
       0D45  _timer1_init
       0D68  _timer1_ovf_isr
       0E32  _can_rx_isr
       10D1  _CANRX
       11CA  _getMessageCrc
       11F7  _getMessageCrc1
       1224  _CANreset
       146C  _CANinit
       148C  _MultiFrameMessageTransmission
       16DB  _MultiFrameMessageTransmission1
       18C6  _MultiFrameMessageReception
       1AA1  _CANTX
       1BA7  _CANTX_BUFFER_CHECK
       1C01  _MOB_ERROR_CHECKER
       1C29  _STANDBY_MODE
       1C2F  _ENABLE_MODE
       1C4E  _CAN_FUNCTIONS
       1C69  _PARAMETER_UPDATE
       1C81  _DATA_SETUP
       219C  _CAN_TX_TIMER
       280C  _DASHBOARD_RESPONSE_SETUP
       4C72  _MESSAGE_CREATOR_PARAMETER_2F
       4CD7  _MESSAGE_CREATOR_PARAMETER_2F_RESPONSE
       4E3E  _readFlashBytes
       4E64  _readFlashString
       4E99  _copyConstString
       4EBE  _readSupplierName
       4EE5  _getSupplierName
       4EFE  _readHardwareType
       4F13  _getHardwareType
       4F24  _readProductType
       4F49  _getProductType
       4F62  _readSerialNumber
       4F77  _getSerialNumber
       4F8E  _readMibBaseOid
       4FA3  _getMibBaseOid
       4FC3  _readProductName
       4FDF  _getProductName
       4FF8  _getCardDescriptor
       5008  _isSupportedUpgrade
       501B  _setBaseProductInfo
       505E  _eepromReadByte
       5065  __eepromWriteByte
       506D  _eepromWriteByte
       507B  _asMain
       5080  _asPageProgramStart
       509A  _asInit
       5113  _asProgramStart
       5134  _asProgramDone
       517E  _asProg
       52FA  _asBulkErase
       5358  _asVerify
       5411  _asProgramByteLsb
       5447  _asProgramByteMsb
       545F  _asReadByteLsb
       54A2  _asReadByteMsb
       54B4  _asLsbToMsb
       54DD  _atmelReadPin
       5521  _atmelWrite
       553F  _atmelIOPortInit
       5588  asr16
       558F  asr32
       559B  empy16s
       55AB  empy32s
       55AB  empy32u
       55DF  pop_xgset003C
       55E4  pop_xgset30FC
       55ED  pop_xgsetF0FC
       55F8  push_xgsetF0FC
       55FA  push_xgset30FC
       55FC  push_xgset00FC
       55FE  push_xgset003C
       5603  push_xgset300C
       5608  pop_xgset300C
       560D  push_xgsetF000
       5612  pop_xgsetF000
       5617  push_xgsetF00C
       561E  pop_xgsetF00C
       5625  push_xgset303C
       562C  pop_xgset303C
       5633  push_xgsetF03C
       563C  pop_xgsetF03C
       5645  long_prolog
       5653  long_epilog
       565E  tstzero1
       5664  tstzero2
       566A  lsl16
       5671  lsl8
       5677  lsr16
       567E  asgncblkx
       5697  asgnblk
       56AF  _cmemcpyx
       56BB  _cstrlen
       56C8  _cstrncpy
       56DC  _isprint
       56E6  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   01F0 =    496. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  __data_start
       0100  _mod_address
       0101  _slot_address
       0102  _pslot_address
       0103  _Dolby_card_installed
       0104  _error0
       0105  _default_option
       0106  _board_revision
       0107  _ad_result
       0109  _ad_flag
       010A  _ad_counter
       010C  _counter
       010D  _pALTERA13
       010E  _CD
       010F  _destination_address
       0110  _message_type
       0111  _message_type_response
       0112  _length
       0113  _flags
       0114  _frame_count
       0115  _mob_temp
       0116  _allow_tx
       0117  _completed_CAN_tx
       0118  _command_response
       0119  _start_parameter_dump
       011A  _time_elasped
       011E  _timer_constant
       0122  _message_index
       0123  _MOB_test_buffer
       0187  _MOB_test_index
       0188  _MOB_read_buffer
       01EC  _source_test_index
       01ED  _canbus_status
       01EE  _canbus_status_page_hold
       01EF  _reboot_device
       01F0  _pointer_index
       01F1  _interrupt_counter
       01F3  _dashboard_initializing
       01F4  _tx_interrupt_counter
       01F6  _can_data_rx
       01F8  _dashboard_index
       01F9  _MOB_error_counter
       01FB  _dashboard_count
       01FC  _MOB_buffer_free
       01FD  _MOB_error
       01FE  _rx_pointer_index
       01FF  _x
       0200  _dashboard_enabled
       0201  _create_message
       0202  _no_more_programs
       0203  _datarate_count
       0204  _program_count
       0205  _sdi_change
       0206  _alteraProgReady
       0207  _alteraEraseComplete
       0208  _alteraProgStart
       0209  _fpga_firmware_check
       020A  _pfpga_firmware_check
       020B  _paes1_lock
       020C  _paes2_lock
       020D  _paes3_lock
       020E  _paes4_lock
       020F  _paes5_lock
       0210  _paes6_lock
       0211  _paes7_lock
       0212  _paes8_lock
       0213  _paes_lock1
       0214  _paes_lock2
       0215  _psdi_format
       0216  _pgroup_sel1
       0217  _pgroup_sel2
       0218  _audio1
       0219  _audio2
       021A  _save_settings_output
       021B  _save_settings_input
       021C  _save_settings_audio
       021D  _signal_status_change
       021E  _group_sel1
       021F  _group_sel2
       0220  _cascade
       0221  _aes1_output
       0222  _aes2_output
       0223  _aes3_output
       0224  _aes4_output
       0225  _aes5_output
       0226  _aes6_output
       0227  _aes7_output
       0228  _aes8_output
       0229  _parameter_change
       022A  _parameter_tx_complete
       022B  _parameter_refresh
       022C  _aes1_lock
       022D  _aes2_lock
       022E  _aes3_lock
       022F  _aes4_lock
       0230  _aes5_lock
       0231  _aes6_lock
       0232  _aes7_lock
       0233  _aes8_lock
       0234  _aes_lock1
       0235  _aes_lock2
       0236  _aes1_output_trimH
       0237  _aes2_output_trimH
       0238  _aes3_output_trimH
       0239  _aes4_output_trimH
       023A  _aes5_output_trimH
       023B  _aes6_output_trimH
       023C  _aes7_output_trimH
       023D  _aes8_output_trimH
       023E  _aes1_output_trimL
       023F  _aes2_output_trimL
       0240  _aes3_output_trimL
       0241  _aes4_output_trimL
       0242  _aes5_output_trimL
       0243  _aes6_output_trimL
       0244  _aes7_output_trimL
       0245  _aes8_output_trimL
       0246  _aes1_output_agc_enabled
       0247  _aes2_output_agc_enabled
       0248  _aes3_output_agc_enabled
       0249  _aes4_output_agc_enabled
       024A  _aes5_output_agc_enabled
       024B  _aes6_output_agc_enabled
       024C  _aes7_output_agc_enabled
       024D  _aes8_output_agc_enabled
       024E  _target1
       024F  _target2
       0250  _ratio1
       0251  _ratio2
       0252  _range1
       0253  _range2
       0254  _peak1
       0255  _peak2
       0256  _threshold
       0257  _OID_check1
       0258  _OID_check0
       0259  _frame_tx
       025A  _ParamBoardRev_Message
       0264  _ParamSoftwareRev_Message
       026D  _Response33_Message
       0281  _Receive33_Message
       0295  _Response34_Message
       02A9  _Receive34_Message
       02BD  _Response35_Message
       02D1  _Receive35_Message
       02E5  _agc_input_count
       02E6  product.c:supplierName
       02E8  product.c:productType
       02EA  product.c:cardDescriptor
       02EC  product.c:mibBaseOid
       02EE  product.c:upgradesAllowed
       02EF  product.c:ptabOk
       02F0  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   02F0   0504 =   1284. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       02F0  _ALTERA19
       02F0  __bss_start
       02F1  _ALTERA_BUFFER_in
       0341  _ALTERA_BUFFER_out
       0391  _ALTERA18
       0392  _ALTERA17
       0393  _ALTERA16
       0394  _ALTERA15
       0395  _ALTERA14
       0396  _ALTERA13
       0397  _ALTERA12
       0398  _ALTERA11
       0399  _ALTERA10
       039A  _ALTERA9
       039B  _ALTERA8
       039C  _ALTERA7
       039D  _ALTERA6
       039E  _ALTERA5
       039F  _ALTERA4
       03A0  _ALTERA3
       03A1  _ALTERA2
       03A2  _ALTERA1
       03A3  _dvb_asi
       03A4  _gs1559_locked
       03A5  _gs1559_interlace_progressive
       03A6  _gs1559_video_standard
       03A7  _gs1531_video_standard
       03A9  _lock59
       03AA  _sdi_format
       03AB  _sd_hd
       03AC  _smpte
       03AD  _rc_byp
       03AE  _CANPAGE_temp
       03AF  _dashboard_counter_buffer
       0477  _canbus_status_buffer
       0486  _message_test_buffer
       04EA  _MOb_buffer
       05CB  _Current_Message
       06CF  _Current_Message_Parameter
       06D3  _Receive35
       06D7  _Receive34
       06DB  _Receive33
       06DF  _Receive32
       06E3  _Receive31
       06E7  _Response35
       06EB  _Response34
       06EF  _Response33
       06F3  _Response32
       06F7  _Response31
       06FB  _ParameterWebsite
       06FF  _ParamWebsite
       0703  _ParameterName
       0707  _ParamName
       070B  _ParamManuName
       070F  _ParamSoftwareRev
       0713  _ParamProductName
       0717  _ParameterManu
       071B  _ParameterSoftware
       071F  _ParameterProduct
       0723  _MenuName3
       0727  _MenuName2
       072B  _MenuName1
       072F  _MenuName0
       0733  _MenuName
       0737  _MenuSet2
       073B  _MenuSet1
       073F  _MenuSet
       0743  _Menu4OID
       0747  _Menu3OID
       074B  _Menu2OID
       074F  _Menu1OID
       0753  _Menu0OID
       0757  _ParamOIDS
       075B  _Parameter323
       075F  _Parameter31F
       0763  _Parameter31E
       0767  _Parameter31D
       076B  _Parameter31C
       076F  _Parameter31B
       0773  _Parameter31A
       0777  _Parameter3E
       077B  _Parameter3D
       077F  _Parameter3C
       0783  _Parameter35
       0787  _Parameter34
       078B  _Parameter33
       078F  _Parameter32
       0793  _Parameter31
       0797  _Response41
       079B  _Parameter41
       079F  _Parameter2C
       07A3  _Parameter2B
       07A7  _Parameter2A
       07AB  _Parameter29
       07AF  _Parameter28
       07B3  _Parameter27
       07B7  _Parameter26
       07BB  _Parameter25
       07BF  _Parameter24
       07C3  _Parameter23
       07C7  _Parameter22
       07CB  _Parameter21
       07CF  _agc_or_leveler
       07D0  _productName
       07E0  _FPGAMajor
       07E1  _FPGAMinor
       07E2  _FPGABuild
       07E3  _FPGALetter
       07E4  product.c:ptabHeader
       07F4  __bss_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   004C =     76. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\iccv7avr\lib\crtatmega.o	[ crtatmega.s ]
v100w.o	[ v100w.c ]
M6205A.o	[ M6205A.c ]
ADC.o	[ ADC.c ]
altera.o	[ altera.c ]
sharc.o	[ sharc.c ]
gennum.o	[ gennum.c ]
CAN.o	[ CAN.c ]
Dashboard.o	[ Dashboard.c ]
product.o	[ product.c ]
eeprom.o	[ eeprom.c ]
as.o	[ as.c ]
AT90CAN128Driver.o	[ AT90CAN128Driver.c ]
<library>	[ asr16.s, asr32.s, emul16s.s, emul32.s, gpop2.s, gpop4.s, gpop5.s, gpush.s, gpushx.s, gpushy.s, gpushz.s ]
[ gpusha.s, gpushb.s, longutil.s, lsl16.s, lsl8.s, lsr16.s, pmstructx.s, struct.s, cmemcpyx.s, cstrlen.s ]
[ cstrncpy.s, isprint.s, ctype.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

