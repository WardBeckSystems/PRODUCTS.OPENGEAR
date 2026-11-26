NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                        func_lit   0094   01C8 =    456. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0094  __func_lit_start
       025C  __func_lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             lit   025C   29CF =  10703. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       025C  __lit_start
       026B  _menuItems
       04A0  _selector
       04A3  _maxDevice
       04A4  _productOids
       04AE  _statusOids
       04CE  _dtsInfoOids
       04D8  _statusMenu
       04ED  dbmenus.c:audioRoutingDeOids
       0527  dbmenus.c:audioRoutingDdOids
       0573  dbmenus.c:dtsUpmixSettingsOids
       05AD  dbmenus.c:dtsUpmixSettings2Oids
       05FF  _configMenu
       061B  dbmenus.c:cardMenu
       066B  dbparams.c:fullNameStringParam
       0674  _productFullNameParam
       0682  dbparams.c:websiteStringParam
       068B  _supportWebsiteParam
       0699  dbparams.c:formatStringParam
       06A2  _sdiFormatParam
       06B0  dbparams.c:eAudioStringParam
       06B9  _eAudioStatusParam
       06C7  dbparams.c:xAudioStringParam
       06D0  _xAudioStatusParam
       06DE  _stdAlarms
       06F2  dbparams.c:stdAlarmTable
       06F8  _sdiStandardIntParam
       0700  _sdiStandardParam
       070E  dbparams.c:audioGroupValues
       071E  dbparams.c:audioGroupChoice
       0724  dbparams.c:audioGroupIntParam
       072C  _audioGroupParam
       073A  dbparams.c:saveValues
       0742  dbparams.c:saveChoice
       0748  dbparams.c:audioRoutSaveIntParam
       0750  _audioRoutSaveParam
       075E  dbparams.c:helpAudioGroupsStringParam
       0767  _helpAudioGroupsParam
       0775  dbparams.c:helpDashDisabledStringParam
       077E  _helpDashDisabledParam
       078C  dbparams.c:helpAudioSaveStringParam
       0795  _helpAudioSaveParam
       07A3  dbparams.c:muxAes1Values
       0823  dbparams.c:muxAes1Choice
       0829  dbparams.c:extMuxAes1Choice
       082F  _muxAes1ChoiceObj
       0837  dbparams.c:muxAes1IntParam
       0842  _muxAes1Param
       0850  _muxAes1AltParam
       085E  dbparams.c:muxAes2IntParam
       0869  _muxAes2Param
       0877  _muxAes2AltParam
       0885  dbparams.c:muxAes3IntParam
       0890  _muxAes3Param
       089E  _muxAes3AltParam
       08AC  dbparams.c:muxAes4IntParam
       08B7  _muxAes4Param
       08C5  _muxAes4AltParam
       08D3  dbparams.c:muxAes5IntParam
       08DE  _muxAes5Param
       08EC  _muxAes5AltParam
       08FA  dbparams.c:muxAes6IntParam
       0905  _muxAes6Param
       0913  _muxAes6AltParam
       0921  dbparams.c:muxAes7IntParam
       092C  _muxAes7Param
       093A  _muxAes7AltParam
       0948  dbparams.c:muxAes8IntParam
       0953  _muxAes8Param
       0961  _muxAes8AltParam
       096F  dbparams.c:defaultValues
       0977  dbparams.c:customValues
       097F  dbparams.c:defaultChoice
       0985  dbparams.c:customChoice
       098B  dbparams.c:defaultRoutingIntParam
       0993  dbparams.c:customRoutingIntParam
       099B  _defaultRoutingParam
       09A9  _customRoutingParam
       09B7  dbparams.c:embChanLineStringParam
       09C0  dbparams.c:embChanLineAltStringParam
       09C9  _embChanLineParam
       09D7  _embChanLineAltParam
       09E5  dbparams.c:lrLabelStringParam
       09F0  _lrLabelParam
       09FE  dbparams.c:sep1StringParam
       0A07  _separatorParam1
       0A15  dbparams.c:hidStringParam
       0A1E  _hiddenParam
       0A2C  dbparams.c:inputHeaderStringParam
       0A35  _inputHeaderParam
       0A43  dbparams.c:outputHeaderStringParam
       0A4C  _outputHeaderParam
       0A5A  dbparams.c:wbsLogoStringParam
       0A63  _wbsLogoParam
       0A71  dbparams.c:setPageStringParam
       0A7A  _setPageParam
       0A88  _dtsAlarms
       0AA0  dbparams.c:dtsAlarmTable
       0AA6  _dtsStatusIntParam
       0AAE  _dtsStatusParam
       0ABC  dbparams.c:dtsModelNoStringParam
       0AC5  _dtsModelNoParam
       0AD3  dbparams.c:dtsSerialNoInt32Param
       0ADD  _dtsSerialNoParam
       0AEB  dbparams.c:dtsHardwareRevStringParam
       0AF4  _dtsHardwareRevParam
       0B02  dbparams.c:dtsFirmwareRevStringParam
       0B0B  _dtsFirmwareRevParam
       0B19  dbparams.c:dtsAlgorithmRevStringParam
       0B22  _dtsAlgorithmRevParam
       0B30  dbparams.c:dtsUmLfeFuncValues
       0B38  dbparams.c:dtsUmLfeFuncChoice
       0B3E  dbparams.c:dtsUmLfeFuncIntParam
       0B46  _dtsUmLfeFuncParam
       0B54  dbparams.c:dtsUmOutModeValues
       0B74  dbparams.c:dtsUmOutModeChoice
       0B7A  dbparams.c:dtsUmOutModeIntParam
       0B82  _dtsUmOutModeParam
       0B90  dbparams.c:dtsUpmixSaveIntParam
       0B98  _dtsUpmixSaveParam
       0BA6  dbparams.c:dtsValues
       0BB6  dbparams.c:dtsChoice
       0BBC  dbparams.c:dtsSelectIntParam
       0BC4  _dtsSelectParam
       0BD2  dbparams.c:helpDtsSelectorStringParam
       0BDB  _helpDtsSelectorParam
       0BE9  dbparams.c:helpOutputModeStringParam
       0BF2  _helpOutputModeParam
       0C00  dbparams.c:helpOutputMode2StringParam
       0C09  _helpOutputMode2Param
       0C17  dbparams.c:helpLfeModeStringParam
       0C20  _helpLfeModeParam
       0C2E  dbparams.c:helpDtsSaveStringParam
       0C37  _helpDtsSaveParam
       0C45  dbparams.c:dboardIn1Values
       0CA5  dbparams.c:dboardIn1Choice
       0CAB  dbparams.c:extDboardIn1Choice
       0CB1  _dboardIn1ChoiceObj
       0CB9  dbparams.c:dboardIn1IntParam
       0CC4  _dboardIn1Param
       0CD2  _dboardIn1AltParam
       0CE0  dbparams.c:dboardIn2IntParam
       0CEB  _dboardIn2Param
       0CF9  _dboardIn2AltParam
       0D07  dbparams.c:dboardIn3IntParam
       0D12  _dboardIn3Param
       0D20  _dboardIn3AltParam
       0D2E  dbparams.c:dboardIn4IntParam
       0D39  _dboardIn4Param
       0D47  _dboardIn4AltParam
       0D55  dbparams.c:dboardDefaultInputIntParam
       0D5D  dbparams.c:dboardCustomInputIntParam
       0D65  _dboardDefaultInputParam
       0D73  _dboardCustomInputParam
       0D81  dbparams.c:dtsInAudioStringParam
       0D8A  dbparams.c:dtsInAudioAltStringParam
       0D93  _dtsInAudioParam
       0DA1  _dtsInAudioAltParam
       0DAF  dbparams.c:helpSdiAudioEmbedderStringParam
       0DB8  _helpSdiAudioEmbedderParam
       0DC6  dbparams.c:helpSetDefaultAudioStringParam
       0DCF  _helpSetDefaultAudioParam
       0DDD  dbparams.c:helpDtsInputAudioStringParam
       0DE6  _helpDtsInputAudioParam
       0DF4  dbparams.c:helpDtsSetDefaultAudioStringParam
       0DFD  _helpDtsSetDefaultAudioParam
       0E0B  dbparams.c:helpExternalAudioStringParam
       0E14  _helpExternalAudioParam
       0E22  dbparams.c:dtsUmOutLimiterValues
       0E2A  dbparams.c:dtsUmOutLimiterChoice
       0E30  dbparams.c:dtsUmOutLimiterIntParam
       0E38  _dtsUmOutLimiterParam
       0E46  _dbParams00
       0EBA  _dbParams01
       0F2E  _dbParams10
       0FA2  _dbParams11
       1016  _dbObjects
       1F9A  main.c:monParams
       209C  _formatTable
       20E7  _audioTable
       22B6  test.c:helpPageStringParam
       22BF  _helpPageParam
       22D3  _msgHandlers
       2381  _productStringParam
       238A  _productParam
       2398  _supplierStringParam
       23A1  _supplierParam
       23AF  _sernumStringParam
       23B8  _sernumParam
       23C6  _boardStringParam
       23CF  _boardRevParam
       23DD  _optionCardIntParam
       23E5  _optionCardParam
       23F3  _rearModuleStringParam
       23FC  _rearModuleParam
       240A  _softwareStringParam
       2413  _softwareParam
       2421  _currentIntParam
       2429  _currentParam
       2437  _voltageIntParam
       243F  _voltageParam
       244D  _ramIntParam
       2455  _ramParam
       2463  _headroomIntParam
       246B  _headroomParam
       2479  _eebankIntParam
       2481  _eebankParam
       248F  _lockValues
       2497  _lockChoice
       249D  _lockIntParam
       24A5  _cardLockParam
       24B3  _verbValues
       24C3  _verbChoice
       24C9  _verbIntParam
       24D1  _verbosityParam
       25D1  _alarmTableType
       25E2  _extIntConstraintType
       25F0  _intArrayType
       2607  _intChoiceType
       261D  _intConstraintObjectType
       2621  _intParamType
       2638  _intRangeType
       2646  _stringParamType
       265A  _stringArrayType
       2674  _intRangeStepType
       2682  _int32RangeStepType
       2691  _int32ParamType
       26AA  _floatParamType
       2750  _crcTable
       2B12  __ctype
       2C2B  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   2C2B   024C =    588. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       2C2B  __idata_start
       2E77  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   2E78   101EA =  66026. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       173C  __text_start
       173C  __start
       175C  _exit
       175D  _initAppTask
       1764  _signalAppTask
       1769  _setRunControl
       176C  _runAppTask
       1773  apptask.c:appInit
       1774  _configureAudioDemux
       17B4  apptask.c:readExternalAudioStatus
       17B6  apptask.c:hdAudioPairDetect
       17C8  apptask.c:getEmbeddedAudioInfo
       1805  apptask.c:getExternalAudioInfo
       1839  apptask.c:updateHardwareState
       1843  apptask.c:updateStatusParams
       1844  apptask.c:updateLeds
       18B1  _getExtPairLock
       18C8  _dboardIncompatible
       1943  _appTask
       1B4C  altera.c:alteraRWRegByte
       1B65  _alteraSwapSignalReg
       1BAE  _alteraSwapFullReg
       1C01  _alteraInitRegIO
       1C0A  _isAlteraReady
       1C0D  _enableAltera
       1C10  _disableAltera
       1C13  _resetAltera
       1C1E  altspi.c:alteraRWByte
       1C37  altspi.c:alteraReadWrite
       1C47  _alteraRead
       1C4F  _alteraWrite
       1C5A  _alteraInitSpi
       1C61  _getSupplyVoltage
       1C64  _getCardCurrent
       1C67  _getRearModuleId
       1C77  _showVersion
       1CA5  cli.c:adcToBin
       1CB7  cli.c:showAdc
       1CD7  cli.c:displayAltReg
       1D06  cli.c:cmdAltRead
       1D39  cli.c:cmdAltWrite
       1D9F  cli.c:cmdAltDump
       1DAC  cli.c:displayDesReg
       1DE5  cli.c:cmdDesRead
       1E0E  cli.c:cmdDesWrite
       1E7B  cli.c:cmdDesDump
       1EC1  cli.c:cmdDesVid
       1ECF  cli.c:displaySerReg
       1F08  cli.c:cmdSerRead
       1F31  cli.c:cmdSerWrite
       1F9E  cli.c:cmdSerDump
       200F  cli.c:cmdSerVid
       201D  cli.c:displayAesReg
       2053  cli.c:cmdAesRead
       2080  cli.c:cmdAesWrite
       20EB  cli.c:cmdAesDump
       20FD  cli.c:cmdAes1Read
       210A  cli.c:cmdAes1Write
       2117  cli.c:cmdAes1Dump
       2124  cli.c:cmdAes2Read
       2131  cli.c:cmdAes2Write
       213E  cli.c:cmdAes2Dump
       214B  cli.c:appRun
       2158  cli.c:appPause
       2165  cli.c:appLoop
       2172  _initCli
       2178  cli.c:cmdRstSer
       2188  cs8416.c:aesWriteByte
       2198  cs8416.c:aesReadByte
       21B4  _cs8416Write
       21E1  _cs8416Read
       2223  _cs8416Enable
       2225  _cs8416Disable
       2227  _cs8416Reset
       223E  _cs8416Init
       2267  _initMenus
       226D  dbparams.c:getSdiStandardAlarm
       2276  _getLrLabel
       2291  _initParams
       22EC  _setDefaultRouting
       23E8  _setDboardDefaultInput
       249C  _wait2
       24A4  _initDtsSpi
       24A8  _isDtsSpiReady
       24AE  dtsserial.c:Bytes_to_Integer
       250D  dtsserial.c:Bytes_to_Float
       2521  _spi_selectChip
       2607  _spi_selectChip_fast
       2621  _spi_unselectChip
       2660  _spi_unselectChip_fast
       266F  _spi_write
       283D  _spi_write_fast
       28E4  _spi_read
       2A3A  _spi_read_fast
       2ABB  _spi_drv_writebytes
       2AD9  _spi_drv_readbytes
       2AFA  dtsserial.c:Master_Transfer
       2B37  _CalcCheckSum
       2B7F  _Build_Master_write_message
       2BCD  _Get_ModelNumber
       2BF0  _Get_SerialNumber
       2C15  _Get_HardwareREV
       2C38  _Get_FirmwareREV
       2C5D  _Get_DTSAlgorithmREV
       2C82  _Set_OutputMode
       2CA0  _Get_OutputMode
       2CC6  _Set_LfeMode
       2CEC  _Get_LfeMode
       2D11  _Set_MMR_UM_OutputLFECutoff
       2D89  _Set_MMR_DM_OutputLFECutoff
       2E01  _Set_InputSource
       2E27  _Get_MMR_Mode
       2E4D  _Set_NLC_Preset
       2E73  _Set_NLC_OutMode
       2E99  _Get_NLC_TargetLevel
       2ED7  _Set_NLC_TargetLevel
       2F4A  _Get_NLC_Preset
       2F6D  _Get_NLC_OutMode
       2F90  _Set_EnableFinalLimitter
       2FA6  _Get_NLC_InShortAvg
       2FCC  _Get_NLC_InTruePeak
       2FF2  _Get_NLC_OutShortAvg
       3018  _Get_NLC_OutTruePeak
       303E  _Get_NLC_OutCorrection
       3064  _Get_NLC_OutCompression
       308A  _Set_OutputLimiter
       30AC  _Set_MM_EnableMultiFinalLimiter
       30C2  _NLC_GetUserPresetParams
       31B2  _Get_NLC_AuxOutMode
       31D5  _Set_NLC_AuxOutMode
       31FB  gspi.c:gspiSelect
       3203  gspi.c:gspiWriteByte
       321C  gspi.c:gspiWriteWord
       322A  gspi.c:gspiReadByte
       3238  gspi.c:gspiReadWord
       3248  _gspiWrite
       3259  _gspiRead
       326C  _gs2962Write
       327A  _gs2962Read
       3284  _gs2962Init
       328A  _gs2962Set3GLevel
       32FF  _gs2970Write
       330D  _gs2970Read
       3317  _gs2970Init
       331D  gs2970.c:isSdiFormat
       332E  _gs2970ReadVidInfo
       33DD  _gs2970SetPayloadID
       3418  _gs2970ReadHDAudioDetect
       3420  _gs2970ReadSDAudioDetect
       342E  _getHelpDtsSelector
       344B  _getHelpOutputMode
       3468  _getHelpOutputMode2
       3485  _getHelpLfeMode
       34A2  _getHelpDtsSave
       34BF  _getHelpAudioGroups
       34DC  _getHelpAudioSave
       34F9  _getHelpDashDisabled
       3516  _getHelpSdiAudioEmbedder
       3533  _getHelpExternalAudio
       3550  _getHelpSetDefaultAudio
       356D  _getHelpDtsInputAudio
       358A  _getHelpDtsSetDefaultAudio
       35A7  leds.c:setLedReg
       35DB  _initLeds
       35DE  _setAllLeds
       35ED  _setSDLed
       35F4  _setHDLed
       35FB  _set3GLed
       3602  _setErrLed
       3609  _setVidLed
       360A  _setAudioLed
       3617  _setAesLed
       3624  _setMetaLed
       362B  _writeLedReg
       3636  _initPorts
       364F  _main
       3701  _rxParamReport
       3720  _rxOgpTime
       3747  portcli.c:binString
       377A  _cliRWPort
       37D0  _cliAllPorts
       381E  _cliRWPin
       38A3  settings.c:readSW1
       38A6  settings.c:readSW2
       38AA  settings.c:readAudioGroups
       38B7  settings.c:readUpmixOutMode
       38C7  settings.c:readUpmixLfe
       38D4  settings.c:readDtsSelector
       38E1  settings.c:loadUserSettingsFromEE
       3A7C  settings.c:loadSettingsFromEE
       3AE5  settings.c:saveRoutSettingsToEE
       3B57  settings.c:saveDtsUpmixSettingsToEE
       3B87  _initSettings
       3C21  _updateSettings
       3C8E  _saveAllSettings
       3C8F  _isDashboardControlEnabled
       3C92  _getDipSwitch
       3C95  _getAudioGroups
       3C99  _setAudioGroups
       3CA0  _setAudioRoutSave
       3CAF  _getDtsUmLfeFunc
       3CB3  _setDtsUmLfeFunc
       3CD1  _getDtsUmOutMode
       3CD5  _setDtsUmOutMode
       3CF3  _setDtsUpmixSave
       3D02  _getSW2
       3D04  _getDtsSelector
       3D08  _setDtsSelector
       3D0F  _getDtsUpmixMenuState
       3D1B  _getDtsUpmixMenu2State
       3D23  _getDtsUpmixMenu3State
       3D2F  _getAudioRoutingDeMenuState
       3D37  _getAudioRoutingDdMenuState
       3D3F  _initDtsBoard
       3DB5  _getMuxAes1
       3DBD  _setMuxAes1
       3DCE  _getMuxAes2
       3DD6  _setMuxAes2
       3DE7  _getMuxAes3
       3DEF  _setMuxAes3
       3E00  _getMuxAes4
       3E08  _setMuxAes4
       3E19  _getMuxAes5
       3E21  _setMuxAes5
       3E32  _getMuxAes6
       3E3A  _setMuxAes6
       3E4B  _getMuxAes7
       3E53  _setMuxAes7
       3E64  _getMuxAes8
       3E6C  _setMuxAes8
       3E7D  _getDboardIn1
       3E85  _setDboardIn1
       3E96  _getDboardIn2
       3E9E  _setDboardIn2
       3EAF  _getDboardIn3
       3EB7  _setDboardIn3
       3EC8  _getDboardIn4
       3ED0  _setDboardIn4
       3EE1  _updateMuxAudio
       3F32  _updateDboardInputs
       3F5B  _getDefaultRouting
       3F5F  _setDefaultRoutingVal
       3F62  _getMmDefaultInputs
       3F66  _setMmDefaultInputs
       3F69  _updateMuxAudioRouting
       3FE0  _updateDboardAudio
       401E  _getDtsUmOutLimiter
       4022  _setDtsUmOutLimiter
       4040  _getSdiStandard
       4045  _setSdiStandard
       405A  _getSdiFormat
       405F  _parseSdiFormat
       411B  _setSdiFormat
       4137  _getSdiFormatName
       416F  _getAudioStatusString
       42DA  _getXAudioStatusString
       443F  _setEmbFormat
       446D  _setExtFormat
       4484  _getRunStatus
       4488  _getSdoFormat
       448D  _getDtsStatus
       4492  _getDtsModelNo
       44C8  _getDtsSerialNo
       44FF  _getDtsHardwareRevString
       453F  _getDtsFirmwareRevString
       45AF  _getDtsAlgorithmRevString
       461F  _setDtsStatus
       463F  _initTaskList
       464E  _wait
       4656  _waitMillis
       4668  _INVERT_DATA
       4670  _INVERT_INT_DATA
       4675  _MIRROR
       4686  _displayByteReg
       46BE  _displayWordReg
       46F4  _getSoftwareRevString
       4711  _copyVidInfo
       4721  _resetAndInit
       476D  _resetIfNewLock
       4792  _serDesReset
       479C  _set1001Flag
       47AF  _set50Flag
       47D4  _aesGroupSelect
       47E5  _sdiFormatSelector
       4841  _sendUpmixIputMode
       4850  _resetSerDes
       4869  _serDesConflict
       48BC  _getResetHappened
       48BF  _setResetHappened
       48C2  _resInitSer
       48D1  _setupCan
       48F1  _initExtObjTable
       48FA  extobjcomm.c:getObjectByOid
       492A  extobjcomm.c:sendExternalObj
       497E  _rxGetExternalObj
       49C5  _initMenuComm
       49CC  _rxGetMenuSetName
       4A39  _rxGetMenuCount
       4A83  _rxGetMenuName
       4B0B  _rxGetMenuOids
       4BB4  _rxGetMenuState
       4C26  _sendMenuChangeTrap
       4C41  parcomm.c:sendParamValue
       4C74  parcomm.c:sendArrayElement
       4CB9  _rxGetNumParams
       4CDF  _rxGetParamOids
       4D7A  _rxGetDescriptor
       4DD8  _rxGetParamName
       4E43  _rxGetParam
       4E82  _rxSetParam
       4ECB  _rxSetRelative
       4F16  _rxGetArrayElement
       4F5E  _rxSetArrayElement
       4FBD  _reportToCan
       4FCC  _reportToBroadcast
       4FDB  _sendParamChangeTrap
       4FF8  _initParamManager
       500A  _swapParams
       5013  _setEditPermission
       501E  _getEditPermission
       5022  parman.c:checkPermission
       5061  _setPermissionChecker
       5070  _isParamEditable
       5093  _isSavePending
       50A1  _getEEbank
       50A6  _defaultParams
       50C4  _defaultParamValue
       50D5  _getNumParams
       50DA  _getParams
       50DF  _getParamByIndex
       50F5  _getParamByOid
       5126  _getParamByTag
       5157  _addParamListener
       516F  _setParamBroadcastHandler
       5174  parman.c:notifyParamListeners
       5194  _reportParamValue
       51A6  _reportParamChange
       51B7  _reportParamValueToBroadcast
       51CF  _setParamValueAbs
       520C  _setParamElement
       524D  _setParamValueRel
       5281  _setParamValueInt
       52A8  _displayParam
       52D3  _displayParams
       52F0  parman.c:getBankAddress
       52FF  parman.c:getDataAddress
       5307  parman.c:eeReadUint
       5319  parman.c:readBankSequence
       5320  parman.c:readBankCrc
       5329  parman.c:readBankLength
       5332  parman.c:computeBankCrc
       536A  parman.c:verifyBank
       5383  parman.c:findLastValidBank
       53A3  parman.c:recordTagChange
       53AD  parman.c:createSaveRecord
       53D3  parman.c:computeDataCrc
       540E  parman.c:hasDataChanged
       5451  parman.c:saveParam
       54A1  parman.c:startSaving
       54CC  parman.c:finishSaving
       551F  parman.c:loadFromBank
       5585  parman.c:loadParams
       559A  _eeSaveTask
       55CC  _initSnmpMap
       55F8  snmpmap.c:useUnused
       55F9  _rxGetMibBaseOid
       562D  snmpmap.c:findNamedOid
       564A  snmpmap.c:rxGetSnmpOid
       56CE  _rxGetMibObject
       56EF  _rxGetTrapObject
       5710  _initStatusMonitor
       571D  _initStatusBroadcast
       572A  _reportStatus
       576C  _reportStatusToBroadcast
       57AE  _getBoardInfo
       57D1  alarmtable.c:isAlarmSettingValid
       57D4  alarmtable.c:adjustAlarmSetting
       57DC  alarmtable.c:writeAlarmsToString
       5840  alarmtable.c:encodeAlarmTable
       58AD  alarmtable.c:encodeAlarmTablePart
       58C9  extintconst.c:isValueValid
       58EC  extintconst.c:adjustValue
       5917  extintconst.c:writeValueToString
       5947  extintconst.c:encodeConstraint
       595D  extintconst.c:encodePart
       597B  _writeExternalObj
       59AB  intarray.c:getIntArrayIndex
       59D0  intarray.c:getIntArrayElement
       59EA  intarray.c:getIntArrayElementString
       5A1A  intarray.c:setIntArrayElement
       5A4E  intarray.c:nudgeIntArrayElement
       5A8D  intarray.c:defaultIntArray
       5AAF  intarray.c:encodeIntArray
       5AD3  intarray.c:readIntArrayFromBuffer
       5B0A  intarray.c:writeIntArrayToBuffer
       5B2B  intarray.c:readIntArrayElement
       5B4C  intarray.c:writeIntArrayElement
       5B67  intarray.c:setIntArrayRelative
       5B7B  intarray.c:setIntArrayToDefault
       5B86  intarray.c:getIntArrayToString
       5B9A  intarray.c:getIntArraySize
       5BA7  intchoice.c:findIndexOf
       5BC6  intchoice.c:isValidForIntChoice
       5BE6  intchoice.c:adjustIntForChoice
       5C22  intchoice.c:writeChoiceToString
       5C58  intchoice.c:encodeIntChoice
       5CB7  intchoice.c:encodeIntChoicePart
       5D49  intconstobj.c:writeIntConstraintPart
       5D99  intparam.c:getIntParamValue
       5DB2  intparam.c:getIntParamValueString
       5DDF  intparam.c:setIntParam
       5DF5  intparam.c:setIntParamValue
       5E17  intparam.c:nudgeIntParam
       5E52  intparam.c:defaultIntParam
       5E5D  intparam.c:encodeIntParam
       5E81  intparam.c:readIntParamValue
       5E96  intparam.c:writeIntParamValue
       5EA6  intparam.c:setIntParamRelative
       5EB2  intparam.c:setIntParamToDefault
       5EBD  intparam.c:getIntParamToString
       5EC9  intparam.c:getIntParamSize
       5ECB  intrange.c:isValidForIntRange
       5EE7  intrange.c:adjustIntInRange
       5F33  intrange.c:writeIntToString
       5F47  intrange.c:encodeIntRange
       5F79  intrange.c:encodeIntRangePart
       5F9E  stringparam.c:getStringParamValue
       5FD0  stringparam.c:getStringParamValueString
       5FD9  stringparam.c:setStringParam
       5FEF  stringparam.c:setStringParamValue
       6011  stringparam.c:defaultStringParam
       602C  stringparam.c:encodeStringParam
       6050  stringparam.c:readStringParamValue
       605E  stringparam.c:writeStringParamValue
       606F  stringparam.c:setStringParamRelative
       6070  stringparam.c:setStringParamToDefault
       607B  stringparam.c:getStringParamToString
       6087  stringparam.c:getStringParamSize
       6093  stringarray.c:getStringArrayNumElements
       60A5  stringarray.c:getMaxElementSize
       60AA  stringarray.c:getStringArrayDefaultElementValue
       60E1  stringarray.c:getStringArrayIndex
       6105  stringarray.c:getStringArrayElement
       612B  stringarray.c:getStringArrayElementString
       613E  stringarray.c:setStringArrayElement
       6172  stringarray.c:defaultStringArray
       61A2  stringarray.c:encodeStringArray
       61C6  stringarray.c:readStringArrayFromBuffer
       6232  stringarray.c:writeStringArrayToBuffer
       626F  stringarray.c:readStringArrayElement
       62A3  stringarray.c:writeStringArrayElement
       62D0  stringarray.c:setStringArrayRelative
       62D1  stringarray.c:setStringArrayToDefault
       62EB  stringarray.c:getStringArrayToString
       630A  stringarray.c:getStringArraySize
       6316  intrangestep.c:getStepsOf
       632C  intrangestep.c:getValueOf
       6343  intrangestep.c:getMaxStepsOf
       635C  intrangestep.c:isValidForIntRange
       6385  intrangestep.c:adjustIntAsValid
       63B9  intrangestep.c:writeIntToString
       63CD  intrangestep.c:encodeIntRange
       63FF  intrangestep.c:encodeIntRangePart
       6424  int32rangestep.c:getStepsOf
       6449  int32rangestep.c:getValueOf
       646E  int32rangestep.c:getMaxStepsOf
       6495  int32rangestep.c:isValidForIntRange
       64EE  int32rangestep.c:adjustIntAsValid
       6533  int32rangestep.c:writeIntToString
       6550  int32rangestep.c:encodeIntRange
       6589  int32rangestep.c:encodeIntRangePart
       65B0  _getParamName
       65BD  _getParamString
       65D0  _readParamValue
       65E7  _writeParamValue
       65FA  _readParamElement
       661F  _writeParamElement
       6642  _setParamToDefault
       6653  _setParamRelative
       6666  _getParamSize
       6677  _getParamType
       6683  _parAccessReadWrite
       6685  _parAccessReadOnly
       6687  _writeParamDescriptor
       66F7  int32param.c:getInt32ParamValue
       6710  int32param.c:getInt32ParamValueString
       6749  int32param.c:setInt32Param
       6765  int32param.c:setInt32ParamValue
       6798  int32param.c:nudgeInt32Param
       67EF  int32param.c:defaultInt32Param
       67FF  int32param.c:encodeInt32Param
       6823  int32param.c:readInt32ParamValue
       6843  int32param.c:writeInt32ParamValue
       685D  int32param.c:setInt32ParamRelative
       6869  int32param.c:setInt32ParamToDefault
       6874  int32param.c:getInt32ParamToString
       6880  int32param.c:getInt32ParamSize
       6882  floatparam.c:getFloatParamValue
       689B  floatparam.c:getFloatParamValueString
       68DF  floatparam.c:setFloatParam
       68FB  floatparam.c:setFloatParamValue
       692E  floatparam.c:nudgeFloatParam
       6989  floatparam.c:defaultFloatParam
       6999  floatparam.c:encodeFloatParam
       69BD  floatparam.c:readFloatParamValue
       69DD  floatparam.c:writeFloatParamValue
       69F7  floatparam.c:setFloatParamRelative
       6A09  floatparam.c:setFloatParamToDefault
       6A14  floatparam.c:getFloatParamToString
       6A26  floatparam.c:getFloatParamSize
       6A28  _getAdcValue
       6A43  _getAdcBin
       6A54  _getAdcLetter
       6A65  _getSlotID
       6A6A  _getRearModuleType
       6A6D  _getOptionCardType
       6A70  _getBoardType
       6A73  _getBoardIssue
       6A76  _getBoardRevision
       6A79  _writeUint
       6A83  _readUint
       6A8B  _writeUlong
       6AA2  _readUlong
       6ACD  _writeFloat
       6ADC  _readFloat
       6AEF  _initRearModule
       6AF8  _getRearModuleName
       6B68  _rxAvail
       6B71  _canInit
       6BDD  _setCanTaskID
       6BE0  candrv.c:enableRxMob
       6C0E  candrv.c:disableRxMob
       6C21  _findRxAddress
       6C35  _canAddRxAddress
       6C5E  _canRemoveRxAddress
       6C76  _canClearErrors
       6C9D  _canErrorReport
       6CE0  _canClearBuffers
       6CED  _canResetMob
       6D08  _canISR
       6E42  _canTxSpace
       6E5A  _canSetRxHandler
       6E5F  candrv.c:getRxHandler
       6E64  candrv.c:startTx
       6EB4  _queueTx
       6EF4  _canSend
       6F9E  _clearRxMessage
       6FA7  _getEmptyRxMessage
       6FC6  _getRxMessageOf
       6FEB  _getRxMessageForAddr
       7008  _clearOldRxMessages
       7026  _receiveFrame
       7157  _canReceive
       7199  _flagUnusedArguments
       719B  _flagUnusedArgument
       719E  _clockInit
       71AB  _timer_isr
       71C6  clock.c:getSubsec
       71CE  clock.c:resetSubsec
       71D8  _updateClock
       7219  _setClock
       722E  _getSecond
       7231  _getClock
       7241  _getUpTime
       724E  _getTickCount
       7256  _setTickHandler
       725B  _getSystemTime
       72BE  _getElapsedTime
       7340  _initCliMenu
       734E  _setUploadHandler
       7353  _showCliMenu
       738A  command.c:showError
       7399  _showPrompt
       739D  _processLine
       740B  _getMessageCrc
       7434  _getByteCrc
       744B  _eeprom_isr
       7498  eeprom.c:_eepromLimit
       74AD  _isEepromReady
       74BB  _startEepromWrite
       74EB  _eepromReadByte
       74F2  __eepromWriteByte
       74FA  _eepromWriteByte
       7508  _eepromRead
       7525  _eepromWrite
       7542  _eepromCompare
       756B  _setLogVerbosity
       7577  _getLogVerbosity
       757B  _errlog
       75AF  gearos.c:osIdleTask
       75BC  gearos.c:osGetTask
       75E8  _osInit
       760E  _osSetIdleTask
       7613  _osSignal
       762B  _osGetTaskID
       764E  _osRun
       765B  _headroomCounter
       768A  _getHeadroom
       768F  hexio.c:parseNibble
       76A0  _parseByte
       76BB  _parseHex
       76F5  _setOgpLocalAddr
       76FA  _getOgpLocalAddr
       76FD  _isOgpLocalAddr
       770C  _setOgpSender
       7711  _ogpInit
       771B  _ogpSendMessage
       773B  _ogpSendReply
       7752  _ogpSendErrorMessage
       7766  _ogpSendTrap
       7775  _ogpSendRestartTrap
       777E  _reboot
       7794  _readFlashBytes
       77BA  _readFlashString
       77EF  _copyConstString
       7814  _readSupplierName
       783B  _getSupplierName
       7854  _readHardwareType
       7869  _getHardwareType
       787A  _readProductType
       789F  _getProductType
       78B8  _readSerialNumber
       78CD  _getSerialNumber
       78E4  _readMibBaseOid
       78F9  _getMibBaseOid
       7919  _readProductName
       7935  _getProductName
       794E  _getCardDescriptor
       795E  _isSupportedUpgrade
       7971  _setBaseProductInfo
       79B4  putchar.c:ogpPutc
       79F7  _putchar$device_specific$
       7A00  _debugMsgHandler
       7A01  _cmdMsgHandler
       7A1A  _initRxMsgProc
       7A28  _getRxMessageCount
       7A2B  _rxMsgProc
       7A7A  _initStackCheck
       7A91  _runStackCheck
       7ABA  _getStackMargin
       7ACF  _strtrim
       7B03  _strparse
       7B7B  _strequal
       7B8E  timers.c:updateTaskTimers
       7BBA  _resetTaskTimer
       7BD7  timers.c:updateOneShots
       7C0A  _updateTimers
       7C0D  _initTaskTimers
       7C3F  _startOneShot
       7C70  _spinDelay
       7C7F  _hasAlteraProgStart
       7C82  _sendUpgradeWait
       7C9E  upgrade.c:isCompatibleProduct
       7CB6  _startUpgrade
       7D44  _upgradePage
       7DBA  _verifyUpgrade
       7E0D  _rebootApp
       7E2F  _wdgDisable
       7E36  _wdgEnable
       7E3E  _wdgPing
       7E40  _asMain
       7E43  _asInit
       7EBC  _asProgramStart
       7EDD  _asProgramDone
       7F2E  _asProg
       807D  _asIsEraseComplete
       80A4  _asBulkErase
       80DB  _asVerify
       8198  _asProgramByteLsb
       81CE  _asProgramByteMsb
       81E6  _asReadByteLsb
       8229  _asReadByteMsb
       823B  _asLsbToMsb
       8264  _atmelReadPin
       82A8  _atmelWrite
       82C6  _atmelIOPortInit
       8372  __cprint
       8876  _memcpy
       8884  _strcmp
       8891  _strlen
       889D  push_arg4
       889F  push_arg2
       88A2  asr16
       88A9  asr32
       88B5  mod16s
       88B9  div16s
       88D3  mod16u
       88D5  div16u
       88D6  xdiv16u
       88EF  div32u
       88F1  mod32u
       88F5  div32s
       88F7  mod32s
       8923  long_div_prolog
       8936  long_div_epilog
       8946  tst_R16_R19
       894B  tst_R24_R27
       8950  neg_R24_R27
       8959  mod8u
       895B  div8u
       895C  xdiv8u
       8971  elpm32
       8985  empy16s
       8995  empy32s
       8995  empy32u
       89C9  pop_xgset003C
       89CE  pop_xgset00FC
       89D5  pop_xgset30FC
       89DE  pop_xgsetF0FC
       89E9  push_xgsetF0FC
       89EB  push_xgset30FC
       89ED  push_xgset00FC
       89EF  push_xgset003C
       89F4  push_xgset300C
       89F9  pop_xgset300C
       89FE  push_xgsetF000
       8A03  pop_xgsetF000
       8A08  push_xgsetF00C
       8A0F  pop_xgsetF00C
       8A16  push_xgset303C
       8A1D  pop_xgset303C
       8A24  push_xgsetF03C
       8A2D  pop_xgsetF03C
       8A36  xicall
       8A3F  xicallx
       8A48  neg32
       8A51  long_prolog
       8A5F  long_epilog
       8A6A  tstzero1
       8A70  tstzero2
       8A76  lpm32
       8A8A  lsl16
       8A91  lsl32
       8A9D  lsl8
       8AA3  lsr16
       8AAA  lsr32
       8AB6  lsr8
       8ABC  mpy16s
       8AD0  asgncblk
       8AE9  fpsub
       8AEB  fpadd
       8AEC  fpadd_alt
       8B51  fpadd1
       8B5B  fpadd2
       8B66  fpsub1
       8B70  uint2fp
       8B72  int2fp
       8B7B  ulong2fp
       8B7D  long2fp
       8B90  fpdiv1
       8B99  fpdiv2
       8BA3  fpdiv1x
       8BAF  fpdiv2x
       8C40  fpmul
       8C87  fpmul1
       8C91  unpacks
       8C99  tstR16_R19
       8CA1  unpacku
       8CB6  normalize_and_pack
       8CE4  pack
       8CEE  fpneg
       8CF5  fpneg2
       8CFB  saveR8toR25
       8D0A  restoreR8toR25
       8D19  fpmule
       8D69  fpmule1
       8D73  fpcmp
       8D80  fpcmp1
       8D8B  fpcmp2
       8D97  _cmemcpyx
       8DA3  _cstrcat
       8DB1  _cstrcmp
       8DC0  _cstrcpy
       8DCA  _cstrlen
       8DD7  _cstrncpy
       8DEB  _cprintf
       8E0A  __csdepi
       8E14  _csprintf
       8E3F  _atoi
       8E96  _ftoa
       905C  _itoa
       90E3  _ltoa
       91B7  _ultoa
       923A  _utoa
       9293  _isdigit
       92A1  _islower
       92AF  _isprint
       92BD  _isspace
       92CB  _toupper
       92E2  __FormatFP_1
       9831  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   024C =    588. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  __data_start
       0100  apptask.c:aud1
       0104  apptask.c:aud2
       0108  apptask.c:aud3
       010C  apptask.c:aud4
       0110  apptask.c:initDts
       0111  apptask.c:chkDboard
       0112  apptask.c:dboardOk
       0113  apptask.c:errLed
       0114  apptask.c:loopVar1
       0115  apptask.c:loopVar2
       0116  apptask.c:embAudFmt
       011A  apptask.c:extAudFmt
       011B  apptask.c:loopAfterReset
       011C  apptask.c:appTaskID
       011D  apptask.c:runCtrl
       011E  dtsserial.c:spi_tx_len
       011F  _helpDtsSetDefaultAudio
       0127  _helpDtsInputAudio
       012F  _helpDtsSelector
       0133  _helpOutputMode
       0137  _helpOutputMode2
       0147  _helpLfeMode
       014F  _helpDtsSave
       0159  _helpAudioGroups
       015D  _helpAudioSave
       0165  _helpSdiAudioEmbedder
       016F  _helpExternalAudio
       0171  _helpSetDefaultAudio
       0179  _helpDashDisabled
       017D  leds.c:ledReg1
       017E  leds.c:ledReg2
       017F  _outport
       018D  _inport
       019B  _portdir
       01A9  settings.c:dashboardEnabled
       01AA  settings.c:dipsEnabled
       01AB  settings.c:settingsInit
       01AC  settings.c:dipSwitch
       01AD  settings.c:dipSwitch2
       01AE  settings.c:audioGroups
       01AF  settings.c:muxAes1
       01B1  settings.c:muxAes2
       01B3  settings.c:muxAes3
       01B5  settings.c:muxAes4
       01B7  settings.c:muxAes5
       01B9  settings.c:muxAes6
       01BB  settings.c:muxAes7
       01BD  settings.c:muxAes8
       01BF  settings.c:muxAes1User
       01C1  settings.c:muxAes2User
       01C3  settings.c:muxAes3User
       01C5  settings.c:muxAes4User
       01C7  settings.c:muxAes5User
       01C9  settings.c:muxAes6User
       01CB  settings.c:muxAes7User
       01CD  settings.c:muxAes8User
       01CF  settings.c:defaultRoutingButton
       01D0  settings.c:dboardDefaultInputs
       01D1  settings.c:dboardIn1
       01D3  settings.c:dboardIn2
       01D5  settings.c:dboardIn3
       01D7  settings.c:dboardIn4
       01D9  settings.c:dboardIn1User
       01DB  settings.c:dboardIn2User
       01DD  settings.c:dboardIn3User
       01DF  settings.c:dboardIn4User
       01E1  settings.c:audioRoutingMenuState
       01E2  settings.c:dtsUmLfeFunc
       01E3  settings.c:dtsUmInMode
       01E4  settings.c:dtsUmOutMode
       01E5  settings.c:dtsSelector
       01E6  settings.c:dtsUmOutLimiter
       01E7  settings.c:dtsUpmixMenuState
       01E8  settings.c:dtsUpmixMenuState2
       01E9  sigstat.c:sdiFormat
       01EB  sigstat.c:sdiStandard
       01ED  sigstat.c:sdiStatus
       01EF  sigstat.c:embFormat
       01F1  sigstat.c:embAudioFormat
       01F5  sigstat.c:embAudioGroups
       01F6  sigstat.c:extAudioFormat
       01F7  sigstat.c:extAudioPairs
       01F8  sigstat.c:dtsStatus
       01FA  sigstat.c:dtsModelNo
       01FC  sigstat.c:dtsSerialNo
       0200  sigstat.c:dtsHardRevMaj
       0201  sigstat.c:dtsHardRevMin
       0202  sigstat.c:dtsFirmRevMaj
       0203  sigstat.c:dtsFirmRevMin
       0204  sigstat.c:dtsFirmRevRel
       0205  sigstat.c:dtsAlgRevMaj
       0206  sigstat.c:dtsAlgRevMin
       0207  sigstat.c:dtsAlgRevRel
       0208  sigstat.c:runStatus
       0209  sigstat.c:sdoFormat
       020B  _osTaskList
       021A  _osTimers
       022F  wbsutils.c:goInReset
       0230  wbsutils.c:wentInReset
       0231  wbsutils.c:resetHappened
       0232  extobjcomm.c:objects
       0234  extobjcomm.c:numObjects
       0236  menucomm.c:menuGroups
       0238  menucomm.c:numGroups
       0239  parman.c:params
       023B  parman.c:numParams
       023D  parman.c:editPermission
       023E  parman.c:numListeners
       023F  parman.c:tagChanged
       0240  parman.c:ticksSinceChange
       0241  parman.c:savingNow
       0242  parman.c:currBank
       0243  parman.c:saveBank
       0244  parman.c:bankSeq
       0246  parman.c:saveIndex
       0248  parman.c:saveOffset
       024A  parman.c:saveCrc
       024C  parman.c:isEditPermitted
       024E  parman.c:tick
       024F  snmpmap.c:mibOids
       0251  snmpmap.c:mibCount
       0253  snmpmap.c:trapOids
       0255  snmpmap.c:trapCount
       0257  statmon.c:params
       0259  statmon.c:numPars
       025A  statmon.c:broadcastParams
       025C  statmon.c:numBroadcastPars
       025D  statmon.c:tick
       025F  statmon.c:broadcastTick
       0261  board.c:m_rearMoudleId
       0263  board.c:m_rmLength_i
       0265  candrv.c:rxrp
       0266  candrv.c:rxwp
       0267  candrv.c:txrp
       0268  candrv.c:txwp
       0269  candrv.c:rxAddr
       026D  candrv.c:txmob
       026E  candrv.c:txState
       026F  candrv.c:rxHandler
       0271  candrv.c:canTaskID
       0272  candrv.c:ackErrSinceTx
       0273  clock.c:bootTime
       0277  clock.c:secSinceBoot
       027B  clock.c:subsec
       027D  clock.c:tickCount
       027F  clock.c:sectick
       0280  clock.c:tickFunc
       0282  clock.c:prevTick
       0284  command.c:menu
       0286  command.c:menuSize
       0287  command.c:uploadHandler
       0289  eeprom.c:asyncSource
       028B  eeprom.c:asyncDest
       028D  eeprom.c:asyncCount
       028F  errlog.c:verbosity
       0290  errlog.c:vlabel
       0298  gearos.c:taskmax
       0299  gearos.c:tasks
       029B  gearos.c:idletask
       029D  headroom.c:headroom
       029F  headroom.c:count
       02A1  headroom.c:prev
       02A2  ogp.c:sender
       02A4  ogp.c:localAddr
       02A5  product.c:supplierName
       02A7  product.c:productType
       02A9  product.c:cardDescriptor
       02AB  product.c:mibBaseOid
       02AD  product.c:upgradesAllowed
       02AE  product.c:ptabOk
       02AF  putchar.c:count
       02B0  rxmsgproc.c:dispatchTable
       02B2  rxmsgproc.c:numHandlers
       02B3  rxmsgproc.c:msgCount
       02B4  timers.c:numTimers
       02B5  timers.c:taskTimers
       02B7  timers.c:oneShots
       02B9  upgrade.c:alteraProgStart
       02BA  upgrade.c:alteraProgComplete
       02BB  upgrade.c:alteraEraseStart
       02BC  upgrade.c:alteraEraseComplete
       02BD  upgrade.c:alteraProgReady
       02BE  upgrade.c:pageVerified
       02BF  upgrade.c:alteraProgVerified
       034C  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   034C   0AEF =   2799. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       034C  __bss_start
       034C  apptask.c:signalReg
       034D  apptask.c:desResetStatus
       034E  apptask.c:serResetStatus
       034F  dtsserial.c:spi_data
       044F  wbsutils.c:desLock
       0451  wbsutils.c:serLock
       0453  wbsutils.c:serReg
       0455  wbsutils.c:desReg
       0457  parman.c:saveBuffer
       0557  parman.c:broadcastHandler
       0559  parman.c:listeners
       0561  candrv.c:rxMessage
       088B  candrv.c:canErrors
       089D  candrv.c:txbuff
       0BDD  candrv.c:rxbuff
       0DB1  product.c:ptabHeader
       0DC1  putchar.c:msgbuf
       0E3B  __bss_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   006C =    108. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\iccv7avr2\lib\crtatmega.o	[ crtatmega.s ]
apptask.o	[ apptask.c ]
altera.o	[ altera.c ]
altspi.o	[ altspi.c ]
boardimp.o	[ boardimp.c ]
cli.o	[ cli.c ]
cs8416.o	[ cs8416.c ]
dbmenus.o	[ dbmenus.c ]
dbparams.o	[ dbparams.c ]
dtsserial.o	[ dtsserial.c ]
gspi.o	[ gspi.c ]
gs2962.o	[ gs2962.c ]
gs2970.o	[ gs2970.c ]
helptext.o	[ helptext.c ]
leds.o	[ leds.c ]
main.o	[ main.c ]
ogpmisc.o	[ ogpmisc.c ]
portcli.o	[ portcli.c ]
settings.o	[ settings.c ]
sigstat.o	[ sigstat.c ]
tasklist.o	[ tasklist.c ]
util.o	[ util.c ]
version.o	[ version.c ]
vidinfo.o	[ vidinfo.c ]
wbsutils.o	[ wbsutils.c ]
test.o	[ test.c ]
cansetup.o	[ cansetup.c ]
extobjcomm.o	[ extobjcomm.c ]
menucomm.o	[ menucomm.c ]
parcomm.o	[ parcomm.c ]
parman.o	[ parman.c ]
snmpmap.o	[ snmpmap.c ]
statmon.o	[ statmon.c ]
stdparam.o	[ stdparam.c ]
alarmtable.o	[ alarmtable.c ]
extintconst.o	[ extintconst.c ]
extobj.o	[ extobj.c ]
intarray.o	[ intarray.c ]
intchoice.o	[ intchoice.c ]
intconstobj.o	[ intconstobj.c ]
intparam.o	[ intparam.c ]
intrange.o	[ intrange.c ]
stringparam.o	[ stringparam.c ]
stringarray.o	[ stringarray.c ]
intrangestep.o	[ intrangestep.c ]
int32rangestep.o	[ int32rangestep.c ]
param.o	[ param.c ]
int32param.o	[ int32param.c ]
floatparam.o	[ floatparam.c ]
adclib.o	[ adclib.c ]
binio.o	[ binio.c ]
board.o	[ board.c ]
candrv.o	[ candrv.c ]
checkarg.o	[ checkarg.c ]
clock.o	[ clock.c ]
command.o	[ command.c ]
crc16.o	[ crc16.c ]
eeprom.o	[ eeprom.c ]
errlog.o	[ errlog.c ]
gearos.o	[ gearos.c ]
headroom.o	[ headroom.c ]
hexio.o	[ hexio.c ]
ogp.o	[ ogp.c ]
process.o	[ process.c ]
product.o	[ product.c ]
putchar.o	[ putchar.c ]
rxmsgproc.o	[ rxmsgproc.c ]
stackchk.o	[ stackchk.c ]
strutil.o	[ strutil.c ]
timers.o	[ timers.c ]
upgrade.o	[ upgrade.c ]
wdgavr.o	[ wdgavr.c ]
as.o	[ as.c ]
AT90CAN128Driver.o	[ AT90CAN128Driver.c ]
<library>	[ _cprintf.s, memcpy.s, strcmp.s, strlen.s, asave.s, asr16.s, asr32.s, div16s.s, div16u.s, div32.s, div8u.s ]
[ elpm32.s, emul16s.s, emul32.s, gpop2.s, gpop3.s, gpop4.s, gpop5.s, gpush.s, gpushx.s, gpushy.s, gpushz.s ]
[ gpusha.s, gpushb.s, icall.s, icallx.s, lneg.s, longutil.s, lpm32.s, lsl16.s, lsl32.s, lsl8.s, lsr16.s ]
[ lsr32.s, lsr8.s, mpy16s.s, pmstruct.s, fpadd.s, fpadd1.s, fpadd2.s, fpsub1.s, int2fp.s, fpdiv_new.s ]
[ fpmulnew.s, fpmul1.s, fputil.s, fpmule.s, fpmule1.s, fpcmp.s, fpcmp1.s, fpcmp2.s, cmemcpyx.s, cstrcat.s ]
[ cstrcmp.s, cstrcpy.s, cstrlen.s, cstrncpy.s, cprintf.s, csprintf.s, atoi.s, ftoa.s, itoa.s, ltoa.s ]
[ ultoa.s, utoa.s, isdigit.s, islower.s, isprint.s, isspace.s, ctype.s, toupper.s, formatfp1.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x30

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

