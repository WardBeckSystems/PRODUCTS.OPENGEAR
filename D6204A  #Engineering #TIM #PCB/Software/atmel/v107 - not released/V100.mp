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
                             lit   00C6   0792 =   1938. bytes (rel,con,rom)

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
       03AE  _Menu0OID_Message
       03BC  _ParamProductName_Message
       03C5  _ParamWebsite_Message
       03DB  _ParameterWebsite_Message
       03F0  _ParameterProduct_Message
       0405  _ParameterName_Message
       0417  _ParameterManu_Message
       042D  _ParameterSoftware_Message
       0447  _Parameter21_Message
       04AC  _Parameter22_Message
       04DA  _Parameter31_Message
       04F9  _Parameter32_Message
       0528  _Parameter34_Message
       0576  _Parameter35_Message
       05AA  _Parameter36_Message
       0757  __ctype
       0858  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   0858   013B =    315. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0858  __idata_start
       0993  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0994   8C9E =  35998. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       04CA  __start
       04CA  __text_start
       04EC  _exit
       04ED  _wait
       04F5  _port_init
       050E  _watchdog_init
       0513  _initialization
       052C  _DATA_INITIALIZATION
       0532  _READ_DIP_SWITCHES
       0537  _REFRESH_LEDS
       055A  _INVERT_DATA
       0566  _MIRROR
       0592  _DEBOUNCE_fs
       05E8  _main
       0892  _adc_init
       089D  _AD_CONVERTER_RESULT
       08D0  _AD_CONVERTER_SETUP
       08FD  _ADDRESS_TABLE
       09E1  _ALTERA_RESET
       09EB  _write_data
       0A06  _write_data_read_firmware
       0A21  _read_data
       0A31  _read_data1
       0A41  _read_data2
       0A51  _ALTERA_read_write
       0A69  _ALTERA_read
       0A85  _ALTERA_read_write_data
       0AA1  _init_CS8416
       0AB8  _CS8416_write_ALL
       0AC7  _CS8416_write1
       0AD6  _CS8416_write_data
       0AE7  _CS8416_read1
       0AFB  _CS8416_read_data
       0B0B  _CS8416_READ_LOCK_ALL
       0B1A  _CS8416_READ_SAMPLE_RATE
       0B29  _RESET_CS8416
       0B83  _PROCESS_MODES
       0B95  _PROCESS_EQ_PUSHBUTTONS
       0B9C  _READ_SWITCHES
       0BA8  _TRANSLATE_SWITCHES
       0BC0  _DEBOUNCE_PUSHBUTTONS
       0BD4  _TRANSLATE_EQ_PUSHBUTTONS
       0BF0  _ALTERA_write
       0C76  _ALTERA_SORT
       0CB0  _AK4396_RESET
       0CBE  _AK4396_POWER_DOWN
       0CC0  _REFRESH_AK4396
       0CEA  _AK4396_write
       0CF8  _AK4396_write_data
       0D09  _AK4396_attenuation_table
       0D3C  _getCANFileUploadType
       0D3F  _getFileUploadBufferFileType
       0D42  _getFileUploadBufferPageNumberMSB
       0D45  _getFileUploadBufferPageNumberLSB
       0D48  _getFileUploadBufferPageNumber
       0D4D  _getCANFileUploadCompatibility
       0D50  _setFileUploadBufferPageNumber
       0D6F  _checkCANUploadFileCRCOK
       0D7E  _compareBuffers
       0D98  _setFPGASoftwareRevision
       0DB3  _getFPGASoftwareRevisionMajor
       0DB8  _getFPGASoftwareRevisionMinor
       0DBD  _getFPGASoftwareRevisionLetter
       0DC2  _getFPGASoftwareRevisionBuild
       0DC7  _getCANUploadVerifyFailure
       0DCA  _getOSTick
       0DD3  _getProcessingTime
       0E23  _clearCANFileUploadHeader
       0E5E  _timer0_init
       0E6C  _timer0_ovf_isr
       0ED8  _timer1_init
       0EFB  _timer1_ovf_isr
       0FF4  _can_rx_isr
       12E0  _CANRX
       17B9  _getMessageCrc
       17E6  _getMessageCrc1
       1813  _CANreset
       1AD5  _CANinit
       1AF7  _MultiFrameMessageTransmission
       1D46  _MultiFrameMessageTransmission1
       1F31  _CANTX
       2037  _CANTX_BUFFER_CHECK
       2091  _MOB_ERROR_CHECKER
       20B8  _STANDBY_MODE
       20BE  _ENABLE_MODE
       20DD  _CAN_FUNCTIONS
       2116  _PARAMETER_UPDATE
       217F  _DATA_SETUP
       241D  _CAN_TX_TIMER
       270E  _DASHBOARD_RESPONSE_SETUP
       3C42  _SAVE_INFORMATION_EEPROM
       3C5E  _RESTORE_INFORMATION_EEPROM
       3D04  _MESSAGE_CREATOR_PARAMETER_40
       3E52  _MESSAGE_CREATOR_PARAMETER_7B
       3EB8  _MESSAGE_CREATOR_PARAMETER_7B_RESPONSE
       3EFF  _MESSAGE_CREATOR_PARAMETER_7C
       3F65  _MESSAGE_CREATOR_PARAMETER_7C_RESPONSE
       3FAC  _MESSAGE_CREATOR_FPGA_SOFTWARE_REVISION_RESPONSE
       40EE  _MESSAGE_CREATOR_FPGA_SOFTWARE_REVISION
       4153  _MESSAGE_CREATOR_MAIN_SOFTWARE_REVISION
       41C0  _readFlashBytes
       41E6  _readFlashString
       421B  _copyConstString
       4240  _readSupplierName
       4267  _getSupplierName
       4280  _readHardwareType
       4295  _getHardwareType
       42A6  _readProductType
       42CB  _getProductType
       42E4  _readSerialNumber
       42F9  _getSerialNumber
       4310  _readMibBaseOid
       4325  _getMibBaseOid
       4345  _readProductName
       4361  _getProductName
       437A  _getCardDescriptor
       438A  _isSupportedUpgrade
       439D  _setBaseProductInfo
       43E0  _eepromReadByte
       43E7  __eepromWriteByte
       43EF  _eepromWriteByte
       43FD  _atmelReadPin
       4441  _atmelWrite
       445F  _atmelIOPortInit
       44A8  _asMain
       44AD  _asPageProgramStart
       44C7  _asInit
       4562  _asProgramStart
       4583  _asProgramDone
       45D4  _asProg
       4754  _asBulkErase
       47B2  _asVerify
       486F  _asProgramByteLsb
       48A5  _asProgramByteMsb
       48BD  _asReadByteLsb
       4900  _asReadByteMsb
       4912  _asLsbToMsb
       493B  push_arg4
       493D  push_arg2
       4940  asr16
       4947  asr32
       4953  div32u
       4955  mod32u
       4959  div32s
       495B  mod32s
       4987  long_div_prolog
       499A  long_div_epilog
       49AA  tst_R16_R19
       49AF  tst_R24_R27
       49B4  neg_R24_R27
       49BD  empy16s
       49CD  empy32u
       49CD  empy32s
       4A01  pop_xgset003C
       4A06  pop_xgsetF0FC
       4A11  push_xgsetF0FC
       4A13  push_xgset30FC
       4A15  push_xgset00FC
       4A17  push_xgset003C
       4A1C  push_xgset300C
       4A21  pop_xgset300C
       4A26  push_xgsetF000
       4A2B  pop_xgsetF000
       4A30  push_xgsetF00C
       4A37  pop_xgsetF00C
       4A3E  push_xgset303C
       4A45  pop_xgset303C
       4A4C  push_xgsetF03C
       4A55  pop_xgsetF03C
       4A5E  neg32
       4A67  long_prolog
       4A75  long_epilog
       4A80  tstzero1
       4A86  tstzero2
       4A8C  lsl16
       4A93  lsl32
       4A9F  lsl8
       4AA5  lsr32
       4AB1  asgncblkx
       4ACA  asgnblk
       4AE2  _cmemcpyx
       4AEE  _cstrlen
       4AFB  _cstrncpy
       4B0F  _isprint
       4B19  __text_end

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

