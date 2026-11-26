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
                             lit   025C   29D0 =  10704. bytes (rel,con,rom)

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
       209D  _formatTable
       20E8  _audioTable
       22B7  test.c:helpPageStringParam
       22C0  _helpPageParam
       22D4  _msgHandlers
       2382  _productStringParam
       238B  _productParam
       2399  _supplierStringParam
       23A2  _supplierParam
       23B0  _sernumStringParam
       23B9  _sernumParam
       23C7  _boardStringParam
       23D0  _boardRevParam
       23DE  _optionCardIntParam
       23E6  _optionCardParam
       23F4  _rearModuleStringParam
       23FD  _rearModuleParam
       240B  _softwareStringParam
       2414  _softwareParam
       2422  _currentIntParam
       242A  _currentParam
       2438  _voltageIntParam
       2440  _voltageParam
       244E  _ramIntParam
       2456  _ramParam
       2464  _headroomIntParam
       246C  _headroomParam
       247A  _eebankIntParam
       2482  _eebankParam
       2490  _lockValues
       2498  _lockChoice
       249E  _lockIntParam
       24A6  _cardLockParam
       24B4  _verbValues
       24C4  _verbChoice
       24CA  _verbIntParam
       24D2  _verbosityParam
       25D2  _alarmTableType
       25E3  _extIntConstraintType
       25F1  _intArrayType
       2608  _intChoiceType
       261E  _intConstraintObjectType
       2622  _intParamType
       2639  _intRangeType
       2647  _stringParamType
       265B  _stringArrayType
       2675  _intRangeStepType
       2683  _int32RangeStepType
       2692  _int32ParamType
       26AB  _floatParamType
       2751  _crcTable
       2B13  __ctype
       2C2C  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   2C2C   024C =    588. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       2C2C  __idata_start
       2E78  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   2E78   101F0 =  66032. bytes (rel,con,rom)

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
       36F4  _rxParamReport
       3713  _rxOgpTime
       373A  portcli.c:binString
       376D  _cliRWPort
       37C3  _cliAllPorts
       3811  _cliRWPin
       3896  settings.c:readSW1
       3899  settings.c:readSW2
       389D  settings.c:readAudioGroups
       38AA  settings.c:readUpmixOutMode
       38BA  settings.c:readUpmixLfe
       38C7  settings.c:readDtsSelector
       38D4  settings.c:loadUserSettingsFromEE
       3A6F  settings.c:loadSettingsFromEE
       3AD8  settings.c:saveRoutSettingsToEE
       3B4A  settings.c:saveDtsUpmixSettingsToEE
       3B7A  _initSettings
       3C14  _updateSettings
       3C81  _saveAllSettings
       3C82  _isDashboardControlEnabled
       3C85  _getDipSwitch
       3C88  _getAudioGroups
       3C8C  _setAudioGroups
       3C93  _setAudioRoutSave
       3CA2  _getDtsUmLfeFunc
       3CA6  _setDtsUmLfeFunc
       3CC4  _getDtsUmOutMode
       3CC8  _setDtsUmOutMode
       3CE6  _setDtsUpmixSave
       3CF5  _getSW2
       3CF7  _getDtsSelector
       3CFB  _setDtsSelector
       3D02  _getDtsUpmixMenuState
       3D0E  _getDtsUpmixMenu2State
       3D16  _getDtsUpmixMenu3State
       3D22  _getAudioRoutingDeMenuState
       3D2A  _getAudioRoutingDdMenuState
       3D32  _initDtsBoard
       3DA8  _getMuxAes1
       3DB0  _setMuxAes1
       3DC1  _getMuxAes2
       3DC9  _setMuxAes2
       3DDA  _getMuxAes3
       3DE2  _setMuxAes3
       3DF3  _getMuxAes4
       3DFB  _setMuxAes4
       3E0C  _getMuxAes5
       3E14  _setMuxAes5
       3E25  _getMuxAes6
       3E2D  _setMuxAes6
       3E3E  _getMuxAes7
       3E46  _setMuxAes7
       3E57  _getMuxAes8
       3E5F  _setMuxAes8
       3E70  _getDboardIn1
       3E78  _setDboardIn1
       3E89  _getDboardIn2
       3E91  _setDboardIn2
       3EA2  _getDboardIn3
       3EAA  _setDboardIn3
       3EBB  _getDboardIn4
       3EC3  _setDboardIn4
       3ED4  _updateMuxAudio
       3F25  _updateDboardInputs
       3F4E  _getDefaultRouting
       3F52  _setDefaultRoutingVal
       3F55  _getMmDefaultInputs
       3F59  _setMmDefaultInputs
       3F5C  _updateMuxAudioRouting
       3FD3  _updateDboardAudio
       4011  _getDtsUmOutLimiter
       4015  _setDtsUmOutLimiter
       4033  _getSdiStandard
       4038  _setSdiStandard
       404D  _getSdiFormat
       4052  _parseSdiFormat
       410E  _setSdiFormat
       412A  _getSdiFormatName
       4162  _getAudioStatusString
       42CD  _getXAudioStatusString
       4432  _setEmbFormat
       4460  _setExtFormat
       4477  _getRunStatus
       447B  _getSdoFormat
       4480  _getDtsStatus
       4485  _getDtsModelNo
       44BB  _getDtsSerialNo
       44EE  _getDtsHardwareRevString
       452E  _getDtsFirmwareRevString
       459E  _getDtsAlgorithmRevString
       460E  _setDtsStatus
       462E  _initTaskList
       463D  _wait
       4645  _waitMillis
       4657  _INVERT_DATA
       465F  _INVERT_INT_DATA
       4664  _MIRROR
       4675  _displayByteReg
       46AD  _displayWordReg
       46E3  _getSoftwareRevString
       46FF  _copyVidInfo
       470F  _resetAndInit
       475B  _resetIfNewLock
       4780  _serDesReset
       478A  _set1001Flag
       479D  _set50Flag
       47C2  _aesGroupSelect
       47D3  _sdiFormatSelector
       482F  _sendUpmixIputMode
       483E  _resetSerDes
       4857  _serDesConflict
       48AA  _getResetHappened
       48AD  _setResetHappened
       48B0  _resInitSer
       48BF  _setupCan
       48DF  _initExtObjTable
       48E8  extobjcomm.c:getObjectByOid
       4918  extobjcomm.c:sendExternalObj
       496C  _rxGetExternalObj
       49B3  _initMenuComm
       49BA  _rxGetMenuSetName
       4A27  _rxGetMenuCount
       4A71  _rxGetMenuName
       4AF9  _rxGetMenuOids
       4BA2  _rxGetMenuState
       4C14  _sendMenuChangeTrap
       4C2F  parcomm.c:sendParamValue
       4C62  parcomm.c:sendArrayElement
       4CA7  _rxGetNumParams
       4CCD  _rxGetParamOids
       4D68  _rxGetDescriptor
       4DC6  _rxGetParamName
       4E31  _rxGetParam
       4E85  _rxSetParam
       4ECE  _rxSetRelative
       4F19  _rxGetArrayElement
       4F61  _rxSetArrayElement
       4FC0  _reportToCan
       4FCF  _reportToBroadcast
       4FDE  _sendParamChangeTrap
       4FFB  _initParamManager
       500D  _swapParams
       5016  _setEditPermission
       5021  _getEditPermission
       5025  parman.c:checkPermission
       5064  _setPermissionChecker
       5073  _isParamEditable
       5096  _isSavePending
       50A4  _getEEbank
       50A9  _defaultParams
       50C7  _defaultParamValue
       50D8  _getNumParams
       50DD  _getParams
       50E2  _getParamByIndex
       50F8  _getParamByOid
       5129  _getParamByTag
       515A  _addParamListener
       5172  _setParamBroadcastHandler
       5177  parman.c:notifyParamListeners
       5197  _reportParamValue
       51A9  _reportParamChange
       51BA  _reportParamValueToBroadcast
       51D2  _setParamValueAbs
       520F  _setParamElement
       5250  _setParamValueRel
       5284  _setParamValueInt
       52AB  _displayParam
       52D6  _displayParams
       52F3  parman.c:getBankAddress
       5302  parman.c:getDataAddress
       530A  parman.c:eeReadUint
       531C  parman.c:readBankSequence
       5323  parman.c:readBankCrc
       532C  parman.c:readBankLength
       5335  parman.c:computeBankCrc
       536D  parman.c:verifyBank
       5386  parman.c:findLastValidBank
       53A6  parman.c:recordTagChange
       53B0  parman.c:createSaveRecord
       53D6  parman.c:computeDataCrc
       5411  parman.c:hasDataChanged
       5454  parman.c:saveParam
       54A4  parman.c:startSaving
       54CF  parman.c:finishSaving
       5522  parman.c:loadFromBank
       5588  parman.c:loadParams
       559D  _eeSaveTask
       55CF  _initSnmpMap
       55FB  snmpmap.c:useUnused
       55FC  _rxGetMibBaseOid
       5630  snmpmap.c:findNamedOid
       564D  snmpmap.c:rxGetSnmpOid
       56D1  _rxGetMibObject
       56F2  _rxGetTrapObject
       5713  _initStatusMonitor
       5720  _initStatusBroadcast
       572D  _reportStatus
       576F  _reportStatusToBroadcast
       57B1  _getBoardInfo
       57D4  alarmtable.c:isAlarmSettingValid
       57D7  alarmtable.c:adjustAlarmSetting
       57DF  alarmtable.c:writeAlarmsToString
       5843  alarmtable.c:encodeAlarmTable
       58B0  alarmtable.c:encodeAlarmTablePart
       58CC  extintconst.c:isValueValid
       58EF  extintconst.c:adjustValue
       591A  extintconst.c:writeValueToString
       594A  extintconst.c:encodeConstraint
       5960  extintconst.c:encodePart
       597E  _writeExternalObj
       59AE  intarray.c:getIntArrayIndex
       59D3  intarray.c:getIntArrayElement
       59ED  intarray.c:getIntArrayElementString
       5A1D  intarray.c:setIntArrayElement
       5A51  intarray.c:nudgeIntArrayElement
       5A90  intarray.c:defaultIntArray
       5AB2  intarray.c:encodeIntArray
       5AD6  intarray.c:readIntArrayFromBuffer
       5B0D  intarray.c:writeIntArrayToBuffer
       5B2E  intarray.c:readIntArrayElement
       5B4F  intarray.c:writeIntArrayElement
       5B6A  intarray.c:setIntArrayRelative
       5B7E  intarray.c:setIntArrayToDefault
       5B89  intarray.c:getIntArrayToString
       5B9D  intarray.c:getIntArraySize
       5BAA  intchoice.c:findIndexOf
       5BC9  intchoice.c:isValidForIntChoice
       5BE9  intchoice.c:adjustIntForChoice
       5C25  intchoice.c:writeChoiceToString
       5C5B  intchoice.c:encodeIntChoice
       5CBA  intchoice.c:encodeIntChoicePart
       5D4C  intconstobj.c:writeIntConstraintPart
       5D9C  intparam.c:getIntParamValue
       5DB5  intparam.c:getIntParamValueString
       5DE2  intparam.c:setIntParam
       5DF8  intparam.c:setIntParamValue
       5E1A  intparam.c:nudgeIntParam
       5E55  intparam.c:defaultIntParam
       5E60  intparam.c:encodeIntParam
       5E84  intparam.c:readIntParamValue
       5E99  intparam.c:writeIntParamValue
       5EA9  intparam.c:setIntParamRelative
       5EB5  intparam.c:setIntParamToDefault
       5EC0  intparam.c:getIntParamToString
       5ECC  intparam.c:getIntParamSize
       5ECE  intrange.c:isValidForIntRange
       5EEA  intrange.c:adjustIntInRange
       5F36  intrange.c:writeIntToString
       5F4A  intrange.c:encodeIntRange
       5F7C  intrange.c:encodeIntRangePart
       5FA1  stringparam.c:getStringParamValue
       5FD3  stringparam.c:getStringParamValueString
       5FDC  stringparam.c:setStringParam
       5FF2  stringparam.c:setStringParamValue
       6014  stringparam.c:defaultStringParam
       602F  stringparam.c:encodeStringParam
       6053  stringparam.c:readStringParamValue
       6061  stringparam.c:writeStringParamValue
       6072  stringparam.c:setStringParamRelative
       6073  stringparam.c:setStringParamToDefault
       607E  stringparam.c:getStringParamToString
       608A  stringparam.c:getStringParamSize
       6096  stringarray.c:getStringArrayNumElements
       60A8  stringarray.c:getMaxElementSize
       60AD  stringarray.c:getStringArrayDefaultElementValue
       60E4  stringarray.c:getStringArrayIndex
       6108  stringarray.c:getStringArrayElement
       612E  stringarray.c:getStringArrayElementString
       6141  stringarray.c:setStringArrayElement
       6175  stringarray.c:defaultStringArray
       61A5  stringarray.c:encodeStringArray
       61C9  stringarray.c:readStringArrayFromBuffer
       6235  stringarray.c:writeStringArrayToBuffer
       6272  stringarray.c:readStringArrayElement
       62A6  stringarray.c:writeStringArrayElement
       62D3  stringarray.c:setStringArrayRelative
       62D4  stringarray.c:setStringArrayToDefault
       62EE  stringarray.c:getStringArrayToString
       630D  stringarray.c:getStringArraySize
       6319  intrangestep.c:getStepsOf
       632F  intrangestep.c:getValueOf
       6346  intrangestep.c:getMaxStepsOf
       635F  intrangestep.c:isValidForIntRange
       6388  intrangestep.c:adjustIntAsValid
       63BC  intrangestep.c:writeIntToString
       63D0  intrangestep.c:encodeIntRange
       6402  intrangestep.c:encodeIntRangePart
       6427  int32rangestep.c:getStepsOf
       644C  int32rangestep.c:getValueOf
       6471  int32rangestep.c:getMaxStepsOf
       6498  int32rangestep.c:isValidForIntRange
       64F1  int32rangestep.c:adjustIntAsValid
       6536  int32rangestep.c:writeIntToString
       6553  int32rangestep.c:encodeIntRange
       658C  int32rangestep.c:encodeIntRangePart
       65B3  _getParamName
       65C0  _getParamString
       65D3  _readParamValue
       65EA  _writeParamValue
       65FD  _readParamElement
       6622  _writeParamElement
       6645  _setParamToDefault
       6656  _setParamRelative
       6669  _getParamSize
       667A  _getParamType
       6686  _parAccessReadWrite
       6688  _parAccessReadOnly
       668A  _writeParamDescriptor
       66FA  int32param.c:getInt32ParamValue
       6713  int32param.c:getInt32ParamValueString
       674C  int32param.c:setInt32Param
       6768  int32param.c:setInt32ParamValue
       679B  int32param.c:nudgeInt32Param
       67F2  int32param.c:defaultInt32Param
       6802  int32param.c:encodeInt32Param
       6826  int32param.c:readInt32ParamValue
       6846  int32param.c:writeInt32ParamValue
       6860  int32param.c:setInt32ParamRelative
       686C  int32param.c:setInt32ParamToDefault
       6877  int32param.c:getInt32ParamToString
       6883  int32param.c:getInt32ParamSize
       6885  floatparam.c:getFloatParamValue
       689E  floatparam.c:getFloatParamValueString
       68E2  floatparam.c:setFloatParam
       68FE  floatparam.c:setFloatParamValue
       6931  floatparam.c:nudgeFloatParam
       698C  floatparam.c:defaultFloatParam
       699C  floatparam.c:encodeFloatParam
       69C0  floatparam.c:readFloatParamValue
       69E0  floatparam.c:writeFloatParamValue
       69FA  floatparam.c:setFloatParamRelative
       6A0C  floatparam.c:setFloatParamToDefault
       6A17  floatparam.c:getFloatParamToString
       6A29  floatparam.c:getFloatParamSize
       6A2B  _getAdcValue
       6A46  _getAdcBin
       6A57  _getAdcLetter
       6A68  _getSlotID
       6A6D  _getRearModuleType
       6A70  _getOptionCardType
       6A73  _getBoardType
       6A76  _getBoardIssue
       6A79  _getBoardRevision
       6A7C  _writeUint
       6A86  _readUint
       6A8E  _writeUlong
       6AA5  _readUlong
       6AD0  _writeFloat
       6ADF  _readFloat
       6AF2  _initRearModule
       6AFB  _getRearModuleName
       6B6B  _rxAvail
       6B74  _canInit
       6BE0  _setCanTaskID
       6BE3  candrv.c:enableRxMob
       6C11  candrv.c:disableRxMob
       6C24  _findRxAddress
       6C38  _canAddRxAddress
       6C61  _canRemoveRxAddress
       6C79  _canClearErrors
       6CA0  _canErrorReport
       6CE3  _canClearBuffers
       6CF0  _canResetMob
       6D0B  _canISR
       6E45  _canTxSpace
       6E5D  _canSetRxHandler
       6E62  candrv.c:getRxHandler
       6E67  candrv.c:startTx
       6EB7  _queueTx
       6EF7  _canSend
       6FA1  _clearRxMessage
       6FAA  _getEmptyRxMessage
       6FC9  _getRxMessageOf
       6FEE  _getRxMessageForAddr
       700B  _clearOldRxMessages
       7029  _receiveFrame
       715A  _canReceive
       719C  _flagUnusedArguments
       719E  _flagUnusedArgument
       71A1  _clockInit
       71AE  _timer_isr
       71C9  clock.c:getSubsec
       71D1  clock.c:resetSubsec
       71DB  _updateClock
       721C  _setClock
       7231  _getSecond
       7234  _getClock
       7244  _getUpTime
       7251  _getTickCount
       7259  _setTickHandler
       725E  _getSystemTime
       72C1  _getElapsedTime
       7343  _initCliMenu
       7351  _setUploadHandler
       7356  _showCliMenu
       738D  command.c:showError
       739C  _showPrompt
       73A0  _processLine
       740E  _getMessageCrc
       7437  _getByteCrc
       744E  _eeprom_isr
       749B  eeprom.c:_eepromLimit
       74B0  _isEepromReady
       74BE  _startEepromWrite
       74EE  _eepromReadByte
       74F5  __eepromWriteByte
       74FD  _eepromWriteByte
       750B  _eepromRead
       7528  _eepromWrite
       7545  _eepromCompare
       756E  _setLogVerbosity
       757A  _getLogVerbosity
       757E  _errlog
       75B2  gearos.c:osIdleTask
       75BF  gearos.c:osGetTask
       75EB  _osInit
       7611  _osSetIdleTask
       7616  _osSignal
       762E  _osGetTaskID
       7651  _osRun
       765E  _headroomCounter
       768D  _getHeadroom
       7692  hexio.c:parseNibble
       76A3  _parseByte
       76BE  _parseHex
       76F8  _setOgpLocalAddr
       76FD  _getOgpLocalAddr
       7700  _isOgpLocalAddr
       770F  _setOgpSender
       7714  _ogpInit
       771E  _ogpSendMessage
       773E  _ogpSendReply
       7755  _ogpSendErrorMessage
       7769  _ogpSendTrap
       7778  _ogpSendRestartTrap
       7781  _reboot
       7797  _readFlashBytes
       77BD  _readFlashString
       77F2  _copyConstString
       7817  _readSupplierName
       783E  _getSupplierName
       7857  _readHardwareType
       786C  _getHardwareType
       787D  _readProductType
       78A2  _getProductType
       78BB  _readSerialNumber
       78D0  _getSerialNumber
       78E7  _readMibBaseOid
       78FC  _getMibBaseOid
       791C  _readProductName
       7938  _getProductName
       7951  _getCardDescriptor
       7961  _isSupportedUpgrade
       7974  _setBaseProductInfo
       79B7  putchar.c:ogpPutc
       79FA  _putchar$device_specific$
       7A03  _debugMsgHandler
       7A04  _cmdMsgHandler
       7A1D  _initRxMsgProc
       7A2B  _getRxMessageCount
       7A2E  _rxMsgProc
       7A7D  _initStackCheck
       7A94  _runStackCheck
       7ABD  _getStackMargin
       7AD2  _strtrim
       7B06  _strparse
       7B7E  _strequal
       7B91  timers.c:updateTaskTimers
       7BBD  _resetTaskTimer
       7BDA  timers.c:updateOneShots
       7C0D  _updateTimers
       7C10  _initTaskTimers
       7C42  _startOneShot
       7C73  _spinDelay
       7C82  _hasAlteraProgStart
       7C85  _sendUpgradeWait
       7CA1  upgrade.c:isCompatibleProduct
       7CB9  _startUpgrade
       7D47  _upgradePage
       7DBD  _verifyUpgrade
       7E10  _rebootApp
       7E32  _wdgDisable
       7E39  _wdgEnable
       7E41  _wdgPing
       7E43  _asMain
       7E46  _asInit
       7EBF  _asProgramStart
       7EE0  _asProgramDone
       7F31  _asProg
       8080  _asIsEraseComplete
       80A7  _asBulkErase
       80DE  _asVerify
       819B  _asProgramByteLsb
       81D1  _asProgramByteMsb
       81E9  _asReadByteLsb
       822C  _asReadByteMsb
       823E  _asLsbToMsb
       8267  _atmelReadPin
       82AB  _atmelWrite
       82C9  _atmelIOPortInit
       8375  __cprint
       8879  _memcpy
       8887  _strcmp
       8894  _strlen
       88A0  push_arg4
       88A2  push_arg2
       88A5  asr16
       88AC  asr32
       88B8  mod16s
       88BC  div16s
       88D6  mod16u
       88D8  div16u
       88D9  xdiv16u
       88F2  div32u
       88F4  mod32u
       88F8  div32s
       88FA  mod32s
       8926  long_div_prolog
       8939  long_div_epilog
       8949  tst_R16_R19
       894E  tst_R24_R27
       8953  neg_R24_R27
       895C  mod8u
       895E  div8u
       895F  xdiv8u
       8974  elpm32
       8988  empy16s
       8998  empy32s
       8998  empy32u
       89CC  pop_xgset003C
       89D1  pop_xgset00FC
       89D8  pop_xgset30FC
       89E1  pop_xgsetF0FC
       89EC  push_xgsetF0FC
       89EE  push_xgset30FC
       89F0  push_xgset00FC
       89F2  push_xgset003C
       89F7  push_xgset300C
       89FC  pop_xgset300C
       8A01  push_xgsetF000
       8A06  pop_xgsetF000
       8A0B  push_xgsetF00C
       8A12  pop_xgsetF00C
       8A19  push_xgset303C
       8A20  pop_xgset303C
       8A27  push_xgsetF03C
       8A30  pop_xgsetF03C
       8A39  xicall
       8A42  xicallx
       8A4B  neg32
       8A54  long_prolog
       8A62  long_epilog
       8A6D  tstzero1
       8A73  tstzero2
       8A79  lpm32
       8A8D  lsl16
       8A94  lsl32
       8AA0  lsl8
       8AA6  lsr16
       8AAD  lsr32
       8AB9  lsr8
       8ABF  mpy16s
       8AD3  asgncblk
       8AEC  fpsub
       8AEE  fpadd
       8AEF  fpadd_alt
       8B54  fpadd1
       8B5E  fpadd2
       8B69  fpsub1
       8B73  uint2fp
       8B75  int2fp
       8B7E  ulong2fp
       8B80  long2fp
       8B93  fpdiv1
       8B9C  fpdiv2
       8BA6  fpdiv1x
       8BB2  fpdiv2x
       8C43  fpmul
       8C8A  fpmul1
       8C94  unpacks
       8C9C  tstR16_R19
       8CA4  unpacku
       8CB9  normalize_and_pack
       8CE7  pack
       8CF1  fpneg
       8CF8  fpneg2
       8CFE  saveR8toR25
       8D0D  restoreR8toR25
       8D1C  fpmule
       8D6C  fpmule1
       8D76  fpcmp
       8D83  fpcmp1
       8D8E  fpcmp2
       8D9A  _cmemcpyx
       8DA6  _cstrcat
       8DB4  _cstrcmp
       8DC3  _cstrcpy
       8DCD  _cstrlen
       8DDA  _cstrncpy
       8DEE  _cprintf
       8E0D  __csdepi
       8E17  _csprintf
       8E42  _atoi
       8E99  _ftoa
       905F  _itoa
       90E6  _ltoa
       91BA  _ultoa
       923D  _utoa
       9296  _isdigit
       92A4  _islower
       92B2  _isprint
       92C0  _isspace
       92CE  _toupper
       92E5  __FormatFP_1
       9834  __text_end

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

