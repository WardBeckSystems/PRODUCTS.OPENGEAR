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
                             lit   00C6   086D =   2157. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       00C6  _crcTable
       00C6  __lit_start
       02C6  _MenuName_Message
       02D4  _MenuName1_Message
       02E6  _MenuName0_Message
       02F6  _Menu1OID_Message
       0302  _Menu3OID_Message
       030E  _Menu2OID_Message
       0316  _MenuSet_Message
       0321  _MenuSet1_Message
       032D  _ParamOIDS_Message
       034F  _ParamManuName_Message
       0365  _Menu0OID_Message
       0375  _ParamProductName_Message
       0380  _ParamWebsite_Message
       0396  _ParameterWebsite_Message
       03AB  _ParameterProduct_Message
       03C0  _ParameterName_Message
       03D2  _ParameterManu_Message
       03E8  _ParameterSoftware_Message
       0402  _ParamName_Message
       0430  _Parameter21_Message
       04A7  _Parameter24_Message
       0520  _Parameter22_Message
       0574  _Parameter31_Message
       0593  _Parameter40_Message
       05BD  _Parameter32_Message
       05EC  _Parameter35_Message
       0620  _Parameter36_Message
       0832  __ctype
       0933  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   0933   0138 =    312. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0933  __idata_start
       0A6B  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0A6C   88B4 =  34996. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0536  __start
       0536  __text_start
       0558  _exit
       0559  _port_init
       0572  _watchdog_init
       0577  _initialization
       0590  _DATA_INITIALIZATION
       059B  _READ_DIP_SWITCHES
       05A1  _REFRESH_LEDS
       05C0  _main
       0749  _adc_init
       0754  _AD_CONVERTER_RESULT
       0787  _AD_CONVERTER_SETUP
       07B4  _ADDRESS_TABLE
       0898  _ALTERA_RESET
       08A2  _write_data
       08BC  _read_data
       08CC  _read_data1
       08DC  _read_data2
       08EC  _ALTERA_read_write
       0904  _ALTERA_read
       0956  _ALTERA_read_write_data
       0972  _getCANFileUploadType
       0975  _getFileUploadBufferFileType
       0978  _getFileUploadBufferPageNumberMSB
       097B  _getFileUploadBufferPageNumberLSB
       097E  _getFileUploadBufferPageNumber
       0983  _getCANFileUploadCompatibility
       0986  _setFileUploadBufferPageNumber
       09A5  _checkCANUploadFileCRCOK
       09B4  _compareBuffers
       09CE  _setFPGASoftwareRevision
       09E9  _getFPGASoftwareRevisionMajor
       09EE  _getFPGASoftwareRevisionMinor
       09F3  _getFPGASoftwareRevisionLetter
       09F8  _getFPGASoftwareRevisionBuild
       09FD  _getCANUploadVerifyFailure
       0A00  _getOSTick
       0A0D  _getProcessingTime
       0A5D  _clearCANFileUploadHeader
       0A98  _timer0_init
       0AA6  _timer0_ovf_isr
       0B12  _timer1_init
       0B35  _timer1_ovf_isr
       0C2E  _can_rx_isr
       0F1A  _CANRX
       13F3  _getMessageCrc
       1420  _getMessageCrc1
       144D  _CANreset
       17D0  _CANinit
       17F2  _MultiFrameMessageTransmission
       1A41  _MultiFrameMessageTransmission1
       1C2C  _CANTX
       1D32  _CANTX_BUFFER_CHECK
       1D8C  _MOB_ERROR_CHECKER
       1DB3  _STANDBY_MODE
       1DB9  _ENABLE_MODE
       1DD8  _CAN_FUNCTIONS
       1E11  _init_CS8416
       1E3D  _CS8416_write_ALL
       1E4C  _CS8416_write1
       1E5B  _CS8416_write_data
       1E6C  _CS8416_read1
       1E80  _CS8416_read_data
       1E90  _CS8416_READ_LOCK_ALL
       1E9F  _wait
       1EA7  _INVERT_DATA
       1EB3  _MIRROR
       1EDF  _DATA_SETUP
       217D  _PARAMETER_UPDATE
       21D7  _CAN_TX_TIMER
       249E  _DASHBOARD_RESPONSE_SETUP
       381E  _SAVE_INFORMATION_EEPROM
       382C  _RESTORE_INFORMATION_EEPROM
       38B8  _MESSAGE_CREATOR_PARAMETER_22
       3A18  _MESSAGE_CREATOR_PARAMETER_22_RESPONSE
       3A69  _MESSAGE_CREATOR_PARAMETER_21
       3BB6  _MESSAGE_CREATOR_PARAMETER_40
       3D04  _MESSAGE_CREATOR_FPGA_SOFTWARE_REVISION_RESPONSE
       3E46  _MESSAGE_CREATOR_FPGA_SOFTWARE_REVISION
       3EAB  _MESSAGE_CREATOR_MAIN_SOFTWARE_REVISION
       3F10  _MESSAGE_CREATOR_PARAMETER_1F
       3F75  _MESSAGE_CREATOR_PARAMETER_1F_RESPONSE
       3FBC  _PROCESS_MODES
       3FD1  _PROCESS_EQ_PUSHBUTTONS
       3FD8  _READ_SWITCHES
       3FE4  _TRANSLATE_SWITCHES
       3FFD  _DEBOUNCE_PUSHBUTTONS
       4011  _TRANSLATE_EQ_PUSHBUTTONS
       4023  _ALTERA_write
       4048  _atmelReadPin
       408C  _atmelWrite
       40AA  _atmelIOPortInit
       40F3  _asMain
       40F8  _asPageProgramStart
       4112  _asInit
       419C  _asProgramStart
       41BD  _asProgramDone
       420E  _asProg
       438E  _asBulkErase
       43EC  _asVerify
       44A9  _asProgramByteLsb
       44DF  _asProgramByteMsb
       44F7  _asReadByteLsb
       453A  _asReadByteMsb
       454C  _asLsbToMsb
       4575  _readFlashBytes
       459B  _readFlashString
       45D0  _copyConstString
       45F5  _readSupplierName
       461C  _getSupplierName
       4635  _readHardwareType
       464A  _getHardwareType
       465B  _readProductType
       4680  _getProductType
       4699  _readSerialNumber
       46AE  _getSerialNumber
       46C5  _readMibBaseOid
       46DA  _getMibBaseOid
       46FA  _readProductName
       4716  _getProductName
       472F  _getCardDescriptor
       473F  _isSupportedUpgrade
       4752  _setBaseProductInfo
       4795  _eepromReadByte
       479C  __eepromWriteByte
       47A4  _eepromWriteByte
       47B2  push_arg4
       47B4  push_arg2
       47B7  asr16
       47BE  asr32
       47CA  div32u
       47CC  mod32u
       47D0  div32s
       47D2  mod32s
       47FE  long_div_prolog
       4811  long_div_epilog
       4821  tst_R16_R19
       4826  tst_R24_R27
       482B  neg_R24_R27
       4834  empy16s
       4844  empy32s
       4844  empy32u
       4878  pop_xgset003C
       487D  pop_xgsetF0FC
       4888  push_xgsetF0FC
       488A  push_xgset30FC
       488C  push_xgset00FC
       488E  push_xgset003C
       4893  push_xgset300C
       4898  pop_xgset300C
       489D  push_xgsetF000
       48A2  pop_xgsetF000
       48A7  push_xgsetF00C
       48AE  pop_xgsetF00C
       48B5  push_xgset303C
       48BC  pop_xgset303C
       48C3  push_xgsetF03C
       48CC  pop_xgsetF03C
       48D5  neg32
       48DE  long_prolog
       48EC  long_epilog
       48F7  tstzero1
       48FD  tstzero2
       4903  lsl16
       490A  lsl32
       4916  lsl8
       491C  lsr32
       4928  asgncblkx
       4941  asgnblk
       4959  _cmemcpyx
       4965  _cstrlen
       4972  _cstrncpy
       4986  _isprint
       4990  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0138 =    312. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  _eq_pushbuttons
       0100  __data_start
       0101  _pb
       0102  _eq_refresh
       0103  _select1
       0104  _select2
       0105  _pselect1
       0106  _pselect2
       0107  _output_switch1
       0108  _output_switch2
       0109  _slot_address
       010A  _pslot_address
       010B  _mod_address
       010C  _ad_result
       010E  _ad_flag
       010F  _ad_counter
       0111  _counter
       0112  _pALTERA13
       0113  _destination_address
       0114  _message_type
       0115  _message_type_response
       0116  _length
       0117  _flags
       0118  _frame_count
       0119  _mob_temp
       011A  _allow_tx
       011B  _completed_CAN_tx
       011C  _command_response
       011D  _start_parameter_dump
       011E  _time_elasped
       0122  _timer_constant
       0126  _message_index
       0127  _MOB_test_buffer
       018B  _MOB_test_index
       018C  _MOB_read_buffer
       01F0  _source_test_index
       01F1  _canbus_status
       01F2  _canbus_status_page_hold
       01F3  _reboot_device
       01F4  _upgrade_device
       01F5  _pointer_index
       01F6  _interrupt_counter
       01F8  _dashboard_initializing
       01F9  _tx_interrupt_counter
       01FB  _can_data_rx
       01FD  _dashboard_index
       01FE  _MOB_error_counter
       0200  _dashboard_count
       0201  _MOB_buffer_free
       0202  _MOB_error
       0203  _OSTick
       0207  _prevOSTick
       020B  _lock_status
       020C  _lock_counter
       020E  _dashboard_enabled
       020F  _create_message
       0210  _restore_start
       0211  _restart_sent
       0212  _alteraProgReady
       0213  _alteraEraseComplete
       0214  _alteraProgStart
       0215  _ParamSoftwareRev_Message
       021E  _signal_status_change
       021F  _aes1_lock
       0220  _paes1_lock
       0221  _save_settings
       0222  _smpte_alarm_enabled
       0223  _eq1_active
       0224  _peq1_active
       0225  _board_revision
       0226  _input1
       0227  _input2
       0228  _dip_switch_enabled
       0229  _parameter_change
       022A  _parameter_refresh
       022B  _parameter_tx_complete
       022C  _src_reset
       022D  _src_reset_count
       022E  product.c:supplierName
       0230  product.c:productType
       0232  product.c:cardDescriptor
       0234  product.c:mibBaseOid
       0236  product.c:upgradesAllowed
       0237  product.c:ptabOk
       0238  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0238   053B =   1339. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0238  __bss_start
       0238  _pushbuttons
       0239  _pb_counter
       023A  _pb_release
       023B  _dip_switches
       023C  _ad_result_lower
       023D  _ad_result_upper
       023E  _ALTERA18
       023F  _ALTERA17
       0240  _ALTERA16
       0241  _ALTERA15
       0242  _ALTERA14
       0243  _ALTERA13
       0244  _ALTERA12
       0245  _ALTERA11
       0246  _ALTERA10
       0247  _ALTERA9
       0248  _ALTERA8
       0249  _ALTERA7
       024A  _ALTERA6
       024B  _ALTERA5
       024C  _ALTERA4
       024D  _ALTERA3
       024E  _ALTERA2
       024F  _ALTERA1
       0250  _ALTERA_BUFFER_in
       0268  _ALTERA_BUFFER_out
       0280  _CANPAGE_temp
       0281  _dashboard_counter_buffer
       0349  _canbus_status_buffer
       0358  _message_test_buffer
       03BC  _CANFileUploadPage
       04E1  _MOb_buffer
       05C2  _Adata
       05C3  _Astatus
       05C4  _Aformat
       05C5  _ParameterWebsite
       05C9  _ParamWebsite
       05CD  _ParameterName
       05D1  _ParamName
       05D5  _ParamManuName
       05D9  _ParamSoftwareRev
       05DD  _ParamBoardRev
       05E1  _ParamProductName
       05E5  _ParameterManu
       05E9  _ParameterSoftware
       05ED  _ParameterBoard
       05F1  _ParameterProduct
       05F5  _MenuName1
       05F9  _MenuName0
       05FD  _MenuName
       0601  _MenuSet1
       0605  _MenuSet
       0609  _Menu3OID
       060D  _Menu2OID
       0611  _Menu1OID
       0615  _Menu0OID
       0619  _Parameter40
       061D  _ParamOIDS
       0621  _Parameter36
       0625  _Parameter31
       0629  _Parameter35
       062D  _Parameter33
       0631  _Parameter32
       0635  _Parameter24
       0639  _Parameter23
       063D  _Parameter22
       0641  _Parameter21
       0645  _ptone_generation
       0646  _Current_Message_Parameter
       064A  _Current_Message
       074E  _FPGAMajor
       074F  _FPGAMinor
       0750  _FPGABuild
       0751  _FPGALetter
       0752  _productName
       0762  _tone_generation
       0763  product.c:ptabHeader
       0773  __bss_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   004C =     76. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\iccv7avr\lib\crtatmega.o	[ crtatmega.s ]
v100w.o	[ v100w.c ]
ADC.o	[ ADC.c ]
altera.o	[ altera.c ]
CAN.o	[ CAN.c ]
cs84xx.o	[ cs84xx.c ]
common.o	[ common.c ]
Dashboard.o	[ Dashboard.c ]
D6202B.o	[ D6202B.c ]
AT90CAN128Driver.o	[ AT90CAN128Driver.c ]
as.o	[ as.c ]
product.o	[ product.c ]
eeprom.o	[ eeprom.c ]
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

