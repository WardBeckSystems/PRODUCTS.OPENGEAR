NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                        func_lit   0094   0032 =     50. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0094  __func_lit_start
       00C6  __func_lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             lit   00C6   079B =   1947. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       00C6  __lit_start
       00C6  _crcTable
       02C6  _MenuName_Message
       02D4  _MenuName1_Message
       02E6  _MenuName0_Message
       02F6  _Menu1OID_Message
       02FE  _Menu2OID_Message
       030C  _Menu3OID_Message
       0318  _MenuSet_Message
       0323  _MenuSet1_Message
       032F  _ParamOIDS_Message
       0353  _ParamOIDSNOFirmware_Message
       0375  _ParamName_Message
       039B  _ParamManuName_Message
       03B1  _Menu0OID_Message
       03C1  _ParamProductName_Message
       03CC  _ParamWebsite_Message
       03E2  _ParameterWebsite_Message
       03F7  _ParameterProduct_Message
       040C  _ParameterName_Message
       041E  _ParameterManu_Message
       0434  _ParameterSoftware_Message
       044E  _Parameter21_Message
       04B3  _Parameter22_Message
       04E1  _Parameter31_Message
       0500  _Parameter32_Message
       052F  _Parameter34_Message
       057D  _Parameter35_Message
       05B1  _Parameter36_Message
       0760  __ctype
       0861  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   0861   013B =    315. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0861  __idata_start
       099C  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   099C   8CAE =  36014. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       04CE  __start
       04CE  __text_start
       04F0  _exit
       04F1  _wait
       04F9  _port_init
       0512  _watchdog_init
       0517  _initialization
       0530  _DATA_INITIALIZATION
       0536  _READ_DIP_SWITCHES
       053B  _REFRESH_LEDS
       055E  _INVERT_DATA
       056A  _MIRROR
       0596  _DEBOUNCE_fs
       05EC  _main
       0896  _adc_init
       08A1  _AD_CONVERTER_RESULT
       08D4  _AD_CONVERTER_SETUP
       0901  _ADDRESS_TABLE
       09E5  _ALTERA_RESET
       09EF  _write_data
       0A0A  _write_data_read_firmware
       0A25  _read_data
       0A35  _read_data1
       0A45  _read_data2
       0A55  _ALTERA_read_write
       0A6D  _ALTERA_read
       0A89  _ALTERA_read_write_data
       0AA5  _init_CS8416
       0ABC  _CS8416_write_ALL
       0ACB  _CS8416_write1
       0ADA  _CS8416_write_data
       0AEB  _CS8416_read1
       0AFF  _CS8416_read_data
       0B0F  _CS8416_READ_LOCK_ALL
       0B1E  _CS8416_READ_SAMPLE_RATE
       0B2D  _RESET_CS8416
       0B87  _PROCESS_MODES
       0B99  _PROCESS_EQ_PUSHBUTTONS
       0BA0  _READ_SWITCHES
       0BAC  _TRANSLATE_SWITCHES
       0BC4  _DEBOUNCE_PUSHBUTTONS
       0BD8  _TRANSLATE_EQ_PUSHBUTTONS
       0BF4  _ALTERA_write
       0C7A  _ALTERA_SORT
       0CB4  _AK4396_RESET
       0CC2  _AK4396_POWER_DOWN
       0CC4  _REFRESH_AK4396
       0CEE  _AK4396_write
       0CFC  _AK4396_write_data
       0D0D  _AK4396_attenuation_table
       0D40  _getCANFileUploadType
       0D43  _getFileUploadBufferFileType
       0D46  _getFileUploadBufferPageNumberMSB
       0D49  _getFileUploadBufferPageNumberLSB
       0D4C  _getFileUploadBufferPageNumber
       0D51  _getCANFileUploadCompatibility
       0D54  _setFileUploadBufferPageNumber
       0D73  _checkCANUploadFileCRCOK
       0D82  _compareBuffers
       0D9C  _setFPGASoftwareRevision
       0DB7  _getFPGASoftwareRevisionMajor
       0DBC  _getFPGASoftwareRevisionMinor
       0DC1  _getFPGASoftwareRevisionLetter
       0DC6  _getFPGASoftwareRevisionBuild
       0DCB  _getCANUploadVerifyFailure
       0DCE  _getOSTick
       0DDB  _getProcessingTime
       0E2B  _clearCANFileUploadHeader
       0E66  _timer0_init
       0E74  _timer0_ovf_isr
       0EE4  _timer1_init
       0F07  _timer1_ovf_isr
       1000  _can_rx_isr
       12EC  _CANRX
       17C5  _getMessageCrc
       17F2  _getMessageCrc1
       181F  _CANreset
       1AE1  _CANinit
       1B03  _MultiFrameMessageTransmission
       1D52  _MultiFrameMessageTransmission1
       1F3D  _CANTX
       2043  _CANTX_BUFFER_CHECK
       209D  _MOB_ERROR_CHECKER
       20C4  _STANDBY_MODE
       20CA  _ENABLE_MODE
       20E9  _CAN_FUNCTIONS
       2122  _PARAMETER_UPDATE
       218B  _DATA_SETUP
       2429  _CAN_TX_TIMER
       271A  _DASHBOARD_RESPONSE_SETUP
       3C4E  _SAVE_INFORMATION_EEPROM
       3C6A  _RESTORE_INFORMATION_EEPROM
       3D10  _MESSAGE_CREATOR_PARAMETER_40
       3E5E  _MESSAGE_CREATOR_PARAMETER_7B
       3EC4  _MESSAGE_CREATOR_PARAMETER_7B_RESPONSE
       3F0B  _MESSAGE_CREATOR_PARAMETER_7C
       3F71  _MESSAGE_CREATOR_PARAMETER_7C_RESPONSE
       3FB8  _MESSAGE_CREATOR_FPGA_SOFTWARE_REVISION_RESPONSE
       40FA  _MESSAGE_CREATOR_FPGA_SOFTWARE_REVISION
       415F  _MESSAGE_CREATOR_MAIN_SOFTWARE_REVISION
       41CC  _readFlashBytes
       41F2  _readFlashString
       4227  _copyConstString
       424C  _readSupplierName
       4273  _getSupplierName
       428C  _readHardwareType
       42A1  _getHardwareType
       42B2  _readProductType
       42D7  _getProductType
       42F0  _readSerialNumber
       4305  _getSerialNumber
       431C  _readMibBaseOid
       4331  _getMibBaseOid
       4351  _readProductName
       436D  _getProductName
       4386  _getCardDescriptor
       4396  _isSupportedUpgrade
       43A9  _setBaseProductInfo
       43EC  _eepromReadByte
       43F3  __eepromWriteByte
       43FB  _eepromWriteByte
       4409  _atmelReadPin
       444D  _atmelWrite
       446B  _atmelIOPortInit
       44B4  _asMain
       44B9  _asPageProgramStart
       44D3  _asInit
       456E  _asProgramStart
       458F  _asProgramDone
       45E0  _asProg
       4760  _asBulkErase
       47BE  _asVerify
       487B  _asProgramByteLsb
       48B1  _asProgramByteMsb
       48C9  _asReadByteLsb
       490C  _asReadByteMsb
       491E  _asLsbToMsb
       4947  push_arg4
       4949  push_arg2
       494C  asr16
       4953  asr32
       495F  div32u
       4961  mod32u
       4965  div32s
       4967  mod32s
       4993  long_div_prolog
       49A6  long_div_epilog
       49B6  tst_R16_R19
       49BB  tst_R24_R27
       49C0  neg_R24_R27
       49C9  empy16s
       49D9  empy32u
       49D9  empy32s
       4A0D  pop_xgset003C
       4A12  pop_xgsetF0FC
       4A1D  push_xgsetF0FC
       4A1F  push_xgset30FC
       4A21  push_xgset00FC
       4A23  push_xgset003C
       4A28  push_xgset300C
       4A2D  pop_xgset300C
       4A32  push_xgsetF000
       4A37  pop_xgsetF000
       4A3C  push_xgsetF00C
       4A43  pop_xgsetF00C
       4A4A  push_xgset303C
       4A51  pop_xgset303C
       4A58  push_xgsetF03C
       4A61  pop_xgsetF03C
       4A6A  neg32
       4A73  long_prolog
       4A81  long_epilog
       4A8C  tstzero1
       4A92  tstzero2
       4A98  lsl16
       4A9F  lsl32
       4AAB  lsl8
       4AB1  lsr32
       4ABD  asgncblkx
       4AD6  asgnblk
       4AEE  _cmemcpyx
       4AFA  _cstrlen
       4B07  _cstrncpy
       4B1B  _isprint
       4B25  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   013B =    315. bytes (rel,con,ram)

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
       01FC  _upgrade_device
       01FD  _pointer_index
       01FE  _interrupt_counter
       0200  _dashboard_initializing
       0201  _tx_interrupt_counter
       0203  _can_data_rx
       0205  _dashboard_index
       0206  _MOB_error_counter
       0208  _dashboard_count
       0209  _MOB_buffer_free
       020A  _MOB_error
       020B  _OSTick
       020F  _prevOSTick
       0213  _dashboard_enabled
       0214  _smpte_alarm_enabled
       0215  _restore_start
       0216  _restart_sent
       0217  _alteraProgReady
       0218  _alteraEraseComplete
       0219  _alteraProgStart
       021A  _fpga_firmware_check
       021B  _create_message
       021C  _ParamSoftwareRev_Message
       0225  _signal_status_change
       0226  _aes1_lock
       0227  _aes2_lock
       0228  _paes1_lock
       0229  _paes2_lock
       022A  _save_settings
       022B  _eq1_active
       022C  _eq2_active
       022D  _peq1_active
       022E  _peq2_active
       022F  _calibration
       0230  _pcalibration
       0231  product.c:supplierName
       0233  product.c:productType
       0235  product.c:cardDescriptor
       0237  product.c:mibBaseOid
       0239  product.c:upgradesAllowed
       023A  product.c:ptabOk
       023B  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   023B   050F =   1295. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       023B  _cal_switch3
       023B  __bss_start
       023C  _cal_switch2
       023D  _cal_switch1
       023E  _pfs_flag
       023F  _pushbuttons
       0240  _pb_counter
       0241  _pb_release
       0242  _dip_switches
       0243  _ad_result_lower
       0244  _ad_result_upper
       0245  _ALTERA18
       0246  _ALTERA17
       0247  _ALTERA16
       0248  _ALTERA15
       0249  _ALTERA14
       024A  _ALTERA13
       024B  _ALTERA12
       024C  _ALTERA11
       024D  _ALTERA10
       024E  _ALTERA9
       024F  _ALTERA8
       0250  _ALTERA7
       0251  _ALTERA6
       0252  _ALTERA5
       0253  _ALTERA4
       0254  _ALTERA3
       0255  _ALTERA2
       0256  _ALTERA1
       0257  _ALTERA_BUFFER_in
       0259  _ALTERA_BUFFER_out
       025B  _Adata
       025C  _Astatus
       025D  _Aformat
       025E  _CANPAGE_temp
       025F  _dashboard_counter_buffer
       0327  _canbus_status_buffer
       0336  _message_test_buffer
       039A  _CANFileUploadPage
       04BF  _MOb_buffer
       05A0  _ptone_generation
       05A1  _ParameterWebsite
       05A5  _ParamWebsite
       05A9  _ParameterName
       05AD  _ParamName
       05B1  _ParamManuName
       05B5  _ParamSoftwareRev
       05B9  _ParamBoardRev
       05BD  _ParamProductName
       05C1  _ParameterManu
       05C5  _ParameterSoftware
       05C9  _ParameterBoard
       05CD  _ParameterProduct
       05D1  _MenuName1
       05D5  _MenuName0
       05D9  _MenuName
       05DD  _MenuSet1
       05E1  _MenuSet
       05E5  _Menu3OID
       05E9  _Menu2OID
       05ED  _Menu1OID
       05F1  _Menu0OID
       05F5  _ParamOIDSNOFirmware
       05F9  _ParamOIDS
       05FD  _Parameter24
       0601  _Parameter36
       0605  _Parameter35
       0609  _Parameter34
       060D  _Parameter32
       0611  _Parameter31
       0615  _Parameter22
       0619  _Parameter21
       061D  _Current_Message_Parameter
       0621  _Current_Message
       0725  _FPGAMajor
       0726  _FPGAMinor
       0727  _FPGABuild
       0728  _FPGALetter
       0729  _productName
       0739  _tone_generation
       073A  product.c:ptabHeader
       074A  __bss_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   004C =     76. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\iccv7avr\lib\crtatmega.o	[ crtatmega.s ]
v100w.o	[ v100w.c ]
ADC.o	[ ADC.c ]
altera.o	[ altera.c ]
cs84xx.o	[ cs84xx.c ]
D6204A.o	[ D6204A.c ]
AK4396.o	[ AK4396.c ]
CAN.o	[ CAN.c ]
Dashboard.o	[ Dashboard.c ]
product.o	[ product.c ]
eeprom.o	[ eeprom.c ]
AT90CAN128Driver.o	[ AT90CAN128Driver.c ]
as.o	[ as.c ]
<library>	[ asave.s, asr16.s, asr32.s, div32.s, emul16s.s, emul32.s, gpop2.s, gpop5.s, gpush.s, gpushx.s, gpushy.s ]
[ gpushz.s, gpusha.s, gpushb.s, lneg.s, longutil.s, lsl16.s, lsl32.s, lsl8.s, lsr32.s, pmstructx.s, struct.s ]
[ cmemcpyx.s, cstrlen.s, cstrncpy.s, isprint.s, ctype.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x30

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

