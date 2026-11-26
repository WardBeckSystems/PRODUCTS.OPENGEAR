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
                             lit   00C6   079E =   1950. bytes (rel,con,rom)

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
       04B0  _Parameter22_Message
       04DE  _Parameter31_Message
       04FD  _Parameter32_Message
       052C  _Parameter34_Message
       057A  _Parameter35_Message
       05AE  _Parameter36_Message
       0763  __ctype
       0864  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   0864   013C =    316. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0864  __idata_start
       09A0  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   09A0   8D02 =  36098. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       04D0  __start
       04D0  __text_start
       04F2  _exit
       04F3  _wait
       04FB  _port_init
       0514  _watchdog_init
       0519  _initialization
       0532  _DATA_INITIALIZATION
       0538  _READ_DIP_SWITCHES
       053D  _REFRESH_LEDS
       0560  _INVERT_DATA
       056C  _MIRROR
       0598  _DEBOUNCE_fs
       05EE  _main
       089F  _adc_init
       08AA  _AD_CONVERTER_RESULT
       08DD  _AD_CONVERTER_SETUP
       090A  _ADDRESS_TABLE
       09EE  _ALTERA_RESET
       09F8  _write_data
       0A13  _write_data_read_firmware
       0A2E  _read_data
       0A3E  _read_data1
       0A4E  _read_data2
       0A5E  _ALTERA_read_write
       0A76  _ALTERA_read
       0A92  _ALTERA_read_write_data
       0AAE  _init_CS8416
       0AC5  _CS8416_write_ALL
       0AD4  _CS8416_write1
       0AE3  _CS8416_write_data
       0AF4  _CS8416_read1
       0B08  _CS8416_read_data
       0B18  _CS8416_READ_LOCK_ALL
       0B27  _CS8416_READ_SAMPLE_RATE
       0B36  _RESET_CS8416
       0B90  _PROCESS_MODES
       0BA2  _PROCESS_EQ_PUSHBUTTONS
       0BA9  _READ_SWITCHES
       0BB5  _TRANSLATE_SWITCHES
       0BCD  _DEBOUNCE_PUSHBUTTONS
       0BE1  _TRANSLATE_EQ_PUSHBUTTONS
       0BFD  _ALTERA_write
       0C83  _ALTERA_SORT
       0CBD  _AK4396_RESET
       0CCB  _AK4396_POWER_DOWN
       0CCD  _REFRESH_AK4396
       0CF7  _AK4396_write
       0D05  _AK4396_write_data
       0D16  _AK4396_attenuation_table
       0D49  _getCANFileUploadType
       0D4C  _getFileUploadBufferFileType
       0D4F  _getFileUploadBufferPageNumberMSB
       0D52  _getFileUploadBufferPageNumberLSB
       0D55  _getFileUploadBufferPageNumber
       0D5A  _getCANFileUploadCompatibility
       0D5D  _setFileUploadBufferPageNumber
       0D7C  _checkCANUploadFileCRCOK
       0D8B  _compareBuffers
       0DA5  _setFPGASoftwareRevision
       0DC0  _getFPGASoftwareRevisionMajor
       0DC5  _getFPGASoftwareRevisionMinor
       0DCA  _getFPGASoftwareRevisionLetter
       0DCF  _getFPGASoftwareRevisionBuild
       0DD4  _getCANUploadVerifyFailure
       0DD7  _getOSTick
       0DE0  _getProcessingTime
       0E30  _clearCANFileUploadHeader
       0E6B  _timer0_init
       0E79  _timer0_ovf_isr
       0EE9  _timer1_init
       0F0C  _timer1_ovf_isr
       1005  _can_rx_isr
       12F1  _CANRX
       17BF  _getMessageCrc
       17EC  _getMessageCrc1
       1819  _CANreset
       1ADB  _CANinit
       1AFD  _MultiFrameMessageTransmission
       1D4C  _MultiFrameMessageTransmission1
       1F37  _CANTX
       203D  _CANTX_BUFFER_CHECK
       2097  _MOB_ERROR_CHECKER
       20BE  _STANDBY_MODE
       20C4  _ENABLE_MODE
       20E3  _CAN_FUNCTIONS
       211C  _PARAMETER_UPDATE
       2192  _DATA_SETUP
       2430  _CAN_TX_TIMER
       2740  _DASHBOARD_RESPONSE_SETUP
       3C5D  _SAVE_INFORMATION_EEPROM
       3C79  _RESTORE_INFORMATION_EEPROM
       3D1F  _MESSAGE_CREATOR_PARAMETER_40
       3E6D  _MESSAGE_CREATOR_PARAMETER_7B
       3ED3  _MESSAGE_CREATOR_PARAMETER_7B_RESPONSE
       3F1A  _MESSAGE_CREATOR_PARAMETER_7C
       3F80  _MESSAGE_CREATOR_PARAMETER_7C_RESPONSE
       3FC7  _MESSAGE_CREATOR_FPGA_SOFTWARE_REVISION_RESPONSE
       412E  _MESSAGE_CREATOR_FPGA_SOFTWARE_REVISION
       4193  _MESSAGE_CREATOR_MAIN_SOFTWARE_REVISION
       41F8  _readFlashBytes
       421E  _readFlashString
       4253  _copyConstString
       4278  _readSupplierName
       429F  _getSupplierName
       42B8  _readHardwareType
       42CD  _getHardwareType
       42DE  _readProductType
       4303  _getProductType
       431C  _readSerialNumber
       4331  _getSerialNumber
       4348  _readMibBaseOid
       435D  _getMibBaseOid
       437D  _readProductName
       4399  _getProductName
       43B2  _getCardDescriptor
       43C2  _isSupportedUpgrade
       43D5  _setBaseProductInfo
       4418  _eepromReadByte
       441F  __eepromWriteByte
       4427  _eepromWriteByte
       4435  _asMain
       443A  _asPageProgramStart
       4454  _asInit
       44EF  _asProgramStart
       4510  _asProgramDone
       4561  _asProg
       46E1  _asBulkErase
       473F  _asVerify
       47FC  _asProgramByteLsb
       4832  _asProgramByteMsb
       484A  _asReadByteLsb
       488D  _asReadByteMsb
       489F  _asLsbToMsb
       48C8  _atmelReadPin
       490C  _atmelWrite
       492A  _atmelIOPortInit
       4973  push_arg4
       4975  push_arg2
       4978  asr16
       497F  asr32
       498B  div32u
       498D  mod32u
       4991  div32s
       4993  mod32s
       49BF  long_div_prolog
       49D2  long_div_epilog
       49E2  tst_R16_R19
       49E7  tst_R24_R27
       49EC  neg_R24_R27
       49F5  empy16s
       4A05  empy32u
       4A05  empy32s
       4A39  pop_xgset003C
       4A3E  pop_xgsetF0FC
       4A49  push_xgsetF0FC
       4A4B  push_xgset30FC
       4A4D  push_xgset00FC
       4A4F  push_xgset003C
       4A54  push_xgset300C
       4A59  pop_xgset300C
       4A5E  push_xgsetF000
       4A63  pop_xgsetF000
       4A68  push_xgsetF00C
       4A6F  pop_xgsetF00C
       4A76  push_xgset303C
       4A7D  pop_xgset303C
       4A84  push_xgsetF03C
       4A8D  pop_xgsetF03C
       4A96  neg32
       4A9F  long_prolog
       4AAD  long_epilog
       4AB8  tstzero1
       4ABE  tstzero2
       4AC4  lsl16
       4ACB  lsl32
       4AD7  lsl8
       4ADD  lsr32
       4AE9  asgncblkx
       4B02  asgnblk
       4B1A  _cmemcpyx
       4B26  _cstrlen
       4B33  _cstrncpy
       4B47  _isprint
       4B51  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   013C =    316. bytes (rel,con,ram)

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
       021B  _pfpga_firmware_check
       021C  _create_message
       021D  _ParamSoftwareRev_Message
       0226  _signal_status_change
       0227  _aes1_lock
       0228  _aes2_lock
       0229  _paes1_lock
       022A  _paes2_lock
       022B  _save_settings
       022C  _eq1_active
       022D  _eq2_active
       022E  _peq1_active
       022F  _peq2_active
       0230  _calibration
       0231  _pcalibration
       0232  product.c:supplierName
       0234  product.c:productType
       0236  product.c:cardDescriptor
       0238  product.c:mibBaseOid
       023A  product.c:upgradesAllowed
       023B  product.c:ptabOk
       023C  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   023C   050F =   1295. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       023C  _cal_switch3
       023C  __bss_start
       023D  _cal_switch2
       023E  _cal_switch1
       023F  _pfs_flag
       0240  _pushbuttons
       0241  _pb_counter
       0242  _pb_release
       0243  _dip_switches
       0244  _ad_result_lower
       0245  _ad_result_upper
       0246  _ALTERA18
       0247  _ALTERA17
       0248  _ALTERA16
       0249  _ALTERA15
       024A  _ALTERA14
       024B  _ALTERA13
       024C  _ALTERA12
       024D  _ALTERA11
       024E  _ALTERA10
       024F  _ALTERA9
       0250  _ALTERA8
       0251  _ALTERA7
       0252  _ALTERA6
       0253  _ALTERA5
       0254  _ALTERA4
       0255  _ALTERA3
       0256  _ALTERA2
       0257  _ALTERA1
       0258  _ALTERA_BUFFER_in
       025A  _ALTERA_BUFFER_out
       025C  _Adata
       025D  _Astatus
       025E  _Aformat
       025F  _CANPAGE_temp
       0260  _dashboard_counter_buffer
       0328  _canbus_status_buffer
       0337  _message_test_buffer
       039B  _CANFileUploadPage
       04C0  _MOb_buffer
       05A1  _ptone_generation
       05A2  _ParameterWebsite
       05A6  _ParamWebsite
       05AA  _ParameterName
       05AE  _ParamName
       05B2  _ParamManuName
       05B6  _ParamSoftwareRev
       05BA  _ParamBoardRev
       05BE  _ParamProductName
       05C2  _ParameterManu
       05C6  _ParameterSoftware
       05CA  _ParameterBoard
       05CE  _ParameterProduct
       05D2  _MenuName1
       05D6  _MenuName0
       05DA  _MenuName
       05DE  _MenuSet1
       05E2  _MenuSet
       05E6  _Menu3OID
       05EA  _Menu2OID
       05EE  _Menu1OID
       05F2  _Menu0OID
       05F6  _ParamOIDSNOFirmware
       05FA  _ParamOIDS
       05FE  _Parameter24
       0602  _Parameter36
       0606  _Parameter35
       060A  _Parameter34
       060E  _Parameter32
       0612  _Parameter31
       0616  _Parameter22
       061A  _Parameter21
       061E  _Current_Message_Parameter
       0622  _Current_Message
       0726  _FPGAMajor
       0727  _FPGAMinor
       0728  _FPGABuild
       0729  _FPGALetter
       072A  _productName
       073A  _tone_generation
       073B  product.c:ptabHeader
       074B  __bss_end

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
as.o	[ as.c ]
AT90CAN128Driver.o	[ AT90CAN128Driver.c ]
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

