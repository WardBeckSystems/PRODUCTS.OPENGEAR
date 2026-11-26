NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                        func_lit   0094   01BE =    446. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0094  __func_lit_start
       0252  __func_lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             lit   0252   26BD =   9917. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0252  _menuItems
       0252  __lit_start
       0487  _selector
       048A  _maxDevice
       048B  _productOids
       0495  _statusOids
       04B5  _dtsInfoOids
       04BF  _statusMenu
       04DA  dbmenus.c:audioRoutingDeOids
       050E  dbmenus.c:audioRoutingDdOids
       055A  dbmenus.c:dtsUpmixSettingsDeOids
       0594  dbmenus.c:dtsUpmixSettingsDdOids
       05E6  _configMenu
       060A  dbmenus.c:cardMenu
       065A  dbparams.c:fullNameStringParam
       0663  _productFullNameParam
       0671  dbparams.c:websiteStringParam
       067A  _supportWebsiteParam
       0688  dbparams.c:formatStringParam
       0691  _sdiFormatParam
       069F  dbparams.c:eAudioStringParam
       06A8  _eAudioStatusParam
       06B6  dbparams.c:xAudioStringParam
       06BF  _xAudioStatusParam
       06CD  _stdAlarms
       06E1  dbparams.c:stdAlarmTable
       06E7  _sdiStandardIntParam
       06EF  _sdiStandardParam
       06FD  dbparams.c:helpDashDisabledStringParam
       0706  _helpDashDisabledParam
       0714  dbparams.c:audioGroupValues
       0724  dbparams.c:audioGroupChoice
       072A  dbparams.c:audioGroupIntParam
       0732  _audioGroupParam
       0740  dbparams.c:saveValues
       0748  dbparams.c:saveChoice
       074E  dbparams.c:audioRoutSaveIntParam
       0756  _audioRoutSaveParam
       0764  dbparams.c:muxAes1Values
       07DC  dbparams.c:muxAes1Choice
       07E2  dbparams.c:extMuxAes1Choice
       07E8  _muxAes1ChoiceObj
       07F0  dbparams.c:muxAes1IntParam
       07FB  _muxAes1Param
       0809  _muxAes1AltParam
       0817  dbparams.c:muxAes2IntParam
       0822  _muxAes2Param
       0830  _muxAes2AltParam
       083E  dbparams.c:muxAes3IntParam
       0849  _muxAes3Param
       0857  _muxAes3AltParam
       0865  dbparams.c:muxAes4IntParam
       0870  _muxAes4Param
       087E  _muxAes4AltParam
       088C  dbparams.c:muxAes5IntParam
       0897  _muxAes5Param
       08A5  _muxAes5AltParam
       08B3  dbparams.c:muxAes6IntParam
       08BE  _muxAes6Param
       08CC  _muxAes6AltParam
       08DA  dbparams.c:muxAes7IntParam
       08E5  _muxAes7Param
       08F3  _muxAes7AltParam
       0901  dbparams.c:muxAes8IntParam
       090C  _muxAes8Param
       091A  _muxAes8AltParam
       0928  dbparams.c:dboardIn1Values
       0988  dbparams.c:dboardIn1Choice
       098E  dbparams.c:extDboardIn1Choice
       0994  _dboardIn1ChoiceObj
       099C  dbparams.c:dboardIn1IntParam
       09A7  _dboardIn1Param
       09B5  _dboardIn1AltParam
       09C3  dbparams.c:dboardIn2IntParam
       09CE  _dboardIn2Param
       09DC  _dboardIn2AltParam
       09EA  dbparams.c:dboardIn3IntParam
       09F5  _dboardIn3Param
       0A03  _dboardIn3AltParam
       0A11  dbparams.c:dboardIn4IntParam
       0A1C  _dboardIn4Param
       0A2A  _dboardIn4AltParam
       0A38  dbparams.c:defaultValues
       0A40  dbparams.c:customValues
       0A48  dbparams.c:defaultChoice
       0A4E  dbparams.c:customChoice
       0A54  dbparams.c:defaultRoutingIntParam
       0A5C  dbparams.c:customRoutingIntParam
       0A64  _defaultRoutingParam
       0A72  _customRoutingParam
       0A80  dbparams.c:dboardDefaultInputIntParam
       0A88  dbparams.c:dboardCustomInputIntParam
       0A90  _dboardDefaultInputParam
       0A9E  _dboardCustomInputParam
       0AAC  dbparams.c:helpAudioGroupsStringParam
       0AB5  _helpAudioGroupsParam
       0AC3  dbparams.c:helpAudioSaveStringParam
       0ACC  _helpAudioSaveParam
       0ADA  dbparams.c:helpSdiAudioEmbedderStringParam
       0AE3  _helpSdiAudioEmbedderParam
       0AF1  dbparams.c:helpSetDefaultAudioStringParam
       0AFA  _helpSetDefaultAudioParam
       0B08  dbparams.c:helpDtsInputAudioStringParam
       0B11  _helpDtsInputAudioParam
       0B1F  dbparams.c:helpDtsSetDefaultAudioStringParam
       0B28  _helpDtsSetDefaultAudioParam
       0B36  dbparams.c:helpExternalAudioStringParam
       0B3F  _helpExternalAudioParam
       0B4D  dbparams.c:sep1StringParam
       0B56  _separatorParam1
       0B64  dbparams.c:hidStringParam
       0B6D  _hiddenParam
       0B7B  dbparams.c:inputHeaderStringParam
       0B84  _inputHeaderParam
       0B92  dbparams.c:outputHeaderStringParam
       0B9B  _outputHeaderParam
       0BA9  dbparams.c:wbsLogoStringParam
       0BB2  _wbsLogoParam
       0BC0  dbparams.c:setPageStringParam
       0BC9  _setPageParam
       0BD7  dbparams.c:helpPageStringParam
       0BE0  _helpPageParam
       0BEE  dbparams.c:embChanLineStringParam
       0BF7  dbparams.c:embChanLineAltStringParam
       0C00  _embChanLineParam
       0C0E  _embChanLineAltParam
       0C1C  dbparams.c:lrLabelStringParam
       0C27  _lrLabelParam
       0C35  dbparams.c:dboardInAudioStringParam
       0C3E  dbparams.c:dboardInAudioAltStringParam
       0C47  _dboardInAudioParam
       0C55  _dboardInAudioAltParam
       0C63  _dtsAlarms
       0C7B  dbparams.c:dtsAlarmTable
       0C81  _dtsStatusIntParam
       0C89  _dtsStatusParam
       0C97  dbparams.c:dtsModelNoStringParam
       0CA0  _dtsModelNoParam
       0CAE  dbparams.c:dtsSerialNoInt32Param
       0CB8  _dtsSerialNoParam
       0CC6  dbparams.c:dtsHardwareRevStringParam
       0CCF  _dtsHardwareRevParam
       0CDD  dbparams.c:dtsFirmwareRevStringParam
       0CE6  _dtsFirmwareRevParam
       0CF4  dbparams.c:dtsAlgorithmRevStringParam
       0CFD  _dtsAlgorithmRevParam
       0D0B  dbparams.c:dtsUmLfeFuncValues
       0D13  dbparams.c:dtsUmLfeFuncChoice
       0D19  dbparams.c:dtsUmLfeFuncIntParam
       0D21  _dtsUmLfeFuncParam
       0D2F  dbparams.c:dtsUmOutModeValues
       0D3B  dbparams.c:dtsUmOutModeChoice
       0D41  dbparams.c:dtsUmOutModeIntParam
       0D49  _dtsUmOutModeParam
       0D57  dbparams.c:dtsUpmixSaveIntParam
       0D5F  _dtsUpmixSaveParam
       0D6D  dbparams.c:helpDtsSelectorStringParam
       0D76  _helpDtsSelectorParam
       0D84  dbparams.c:helpOutputModeStringParam
       0D8D  _helpOutputModeParam
       0D9B  dbparams.c:helpOutputMode2StringParam
       0DA4  _helpOutputMode2Param
       0DB2  dbparams.c:helpLfeModeStringParam
       0DBB  _helpLfeModeParam
       0DC9  dbparams.c:helpDtsSaveStringParam
       0DD2  _helpDtsSaveParam
       0DE0  dbparams.c:cardAlarmIntParam
       0DE8  _cardAlarmParam
       0DF6  _dbParams00
       0E6A  _dbParams01
       0EDE  _dbParams10
       0F52  _dbParams11
       0FC6  _dbObjects
       1E61  main.c:monParams
       1F63  _formatTable
       1FAE  _audioTable
       2150  _snmpOids
       2154  _snmpTraps
       2164  _msgHandlers
       2266  _productStringParam
       226F  _productParam
       227D  _supplierStringParam
       2286  _supplierParam
       2294  _softwareStringParam
       229D  _softwareParam
       22D1  _alarmTableType
       22E2  _extIntConstraintType
       22F0  _floatLogValType
       22F6  _floatParamType
       230F  _int32LogValType
       2315  _int32ParamType
       232E  _int32RangeStepType
       233D  _intArrayType
       2354  _intChoiceType
       236A  _intConstraintObjectType
       236E  _intParamType
       2385  _intRangeType
       2393  _intRangeStepType
       23A1  _stringArrayType
       23BB  _stringLogValType
       23C1  _stringParamType
       23D5  _voidLogValType
       23DB  _int8LogValType
       245B  _crcTable
       27F6  __ctype
       290F  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   290F   020C =    524. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       290F  __idata_start
       2B1B  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   2B1C   FC4C =  64588. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       158E  __start
       158E  __text_start
       15AE  _exit
       15AF  _initAppTask
       15B6  _signalAppTask
       15BB  _setRunControl
       15BE  _runAppTask
       15C5  apptask.c:appInit
       15C6  apptask.c:updateLeds
       1633  apptask.c:getExtPairLock
       164A  apptask.c:dboardIncompatible
       16C5  apptask.c:readEmbAudFmt
       1741  apptask.c:countLoopsAfterReset
       1779  apptask.c:readEmbAudGrp
       1784  apptask.c:chkDboardCompatible
       17B1  apptask.c:resetAndInit
       1804  apptask.c:resetIfNewLock
       1825  apptask.c:sdiFormatSelector
       1881  apptask.c:set1001Flag
       1896  apptask.c:set3gFlag
       18A9  _isDtsInitialized
       18AC  _appTask
       192D  _isAlteraReady
       1930  _enableAltera
       1933  _disableAltera
       1936  altspi.c:alteraRWByte
       194F  altspi.c:alteraReadWrite
       195F  _alteraRead
       1967  _alteraWrite
       1972  _alteraInitSpi
       1979  _showVersion
       19A7  cli.c:adcToBin
       19B9  cli.c:showAdc
       19D9  cli.c:displayAltReg
       1A08  cli.c:cmdAltRead
       1A3B  cli.c:cmdAltWrite
       1AA1  cli.c:cmdAltDump
       1AAE  cli.c:displayDesReg
       1AE7  cli.c:cmdDesRead
       1B10  cli.c:cmdDesWrite
       1B7D  cli.c:cmdDesDump
       1BC3  cli.c:cmdDesVid
       1BD1  cli.c:displaySerReg
       1C0A  cli.c:cmdSerRead
       1C33  cli.c:cmdSerWrite
       1CA0  cli.c:cmdSerDump
       1D11  cli.c:cmdSerVid
       1D1F  cli.c:displayAesReg
       1D55  cli.c:cmdAesRead
       1D82  cli.c:cmdAesWrite
       1DED  cli.c:cmdAesDump
       1DFF  cli.c:cmdAes1Read
       1E0C  cli.c:cmdAes1Write
       1E19  cli.c:cmdAes1Dump
       1E26  cli.c:cmdAes2Read
       1E33  cli.c:cmdAes2Write
       1E40  cli.c:cmdAes2Dump
       1E4D  cli.c:appRun
       1E5A  cli.c:appPause
       1E67  cli.c:appLoop
       1E74  _initCli
       1E7A  _resInitSer
       1E89  cli.c:cmdRstSer
       1E98  cs8416.c:aesWriteByte
       1EA8  cs8416.c:aesReadByte
       1EC4  _cs8416Write
       1EF1  _cs8416Read
       1F33  _cs8416Enable
       1F35  _cs8416Disable
       1F37  _cs8416Reset
       1F4E  _cs8416Init
       1F77  _initMenus
       1F7D  dbparams.c:getSdiStandardAlarm
       1F86  _getLrLabel
       1FA1  _initParams
       1FFC  _setDefaultRouting
       20FA  _setDboardDefaultInput
       21B0  _wait2
       21B8  _initDtsSpi
       21BC  _isDtsSpiReady
       21BF  dtsserial.c:Bytes_to_Integer
       221E  dtsserial.c:Bytes_to_Float
       2232  _spi_selectChip
       2318  _spi_unselectChip
       2357  _spi_write
       2527  _spi_read
       267D  _spi_drv_writebytes
       269B  _spi_drv_readbytes
       26BC  dtsserial.c:Master_Transfer
       26F9  _CalcCheckSum
       2741  _Build_Master_write_message
       278F  _Get_ModelNumber
       27B2  _Get_SerialNumber
       27D7  _Get_HardwareREV
       27FA  _Get_FirmwareREV
       281F  _Get_DTSAlgorithmREV
       2844  _Set_OutputMode
       2862  _Get_OutputMode
       2887  _Set_LfeMode
       28AD  _Get_LfeMode
       28D2  _Set_MMR_UM_OutputLFECutoff
       294A  _Set_MMR_DM_OutputLFECutoff
       29C2  _Set_InputSource
       29E8  _Get_MMR_Mode
       2A0E  _Set_NLC_Preset
       2A34  _Set_NLC_OutMode
       2A5A  _Get_NLC_TargetLevel
       2A98  _Set_NLC_TargetLevel
       2B0B  _Get_NLC_Preset
       2B2E  _Get_NLC_OutMode
       2B51  _Set_EnableFinalLimitter
       2B67  _Get_NLC_InShortAvg
       2B8D  _Get_NLC_InTruePeak
       2BB3  _Get_NLC_OutShortAvg
       2BD9  _Get_NLC_OutTruePeak
       2BFF  _Get_NLC_OutCorrection
       2C25  _Get_NLC_OutCompression
       2C4B  _Set_OutputLimiter
       2C6D  _Set_MM_EnableMultiFinalLimiter
       2C83  _NLC_GetUserPresetParams
       2D53  _Get_NLC_AuxOutMode
       2D76  _Set_NLC_AuxOutMode
       2D9C  _Get_NLC_AuxInShortAvg
       2DC2  _Get_NLC_AuxInTruePeak
       2DE8  _Get_NLC_AuxOutShortAvg
       2E0E  _Get_NLC_AuxOutTruePeak
       2E34  _Get_NLC_AuxOutCorrection
       2E5A  _Get_NLC_AuxOutCompression
       2E80  gspi.c:gspiSelect
       2E88  gspi.c:gspiWriteByte
       2EA1  gspi.c:gspiWriteWord
       2EAF  gspi.c:gspiReadByte
       2EBD  gspi.c:gspiReadWord
       2ECD  _gspiWrite
       2EDE  _gspiRead
       2EF1  _gs2962Write
       2EFF  _gs2962Read
       2F09  _gs2962Init
       2F0F  _gs2962Set3GLevel
       2F84  _gs2970Write
       2F92  _gs2970Read
       2F9C  _gs2970Init
       2FA2  gs2970.c:isSdiFormat
       2FB3  _gs2970ReadVidInfo
       3062  _gs2970SetPayloadID
       309D  _gs2970ReadHDAudioDetect
       30A5  _gs2970ReadSDAudioDetect
       30B3  _getHelpDtsSelector
       30D0  _getHelpOutputMode
       30ED  _getHelpOutputMode2
       310A  _getHelpLfeMode
       3127  _getHelpDtsSave
       3144  _getHelpAudioGroups
       3161  _getHelpAudioSave
       317E  _getHelpDashDisabled
       319B  _getHelpSdiAudioEmbedder
       31B8  _getHelpExternalAudio
       31D5  _getHelpSetDefaultAudio
       31F2  _getHelpDtsInputAudio
       320F  _getHelpDtsSetDefaultAudio
       322C  leds.c:setLedReg
       3260  _initLeds
       3263  _setAllLeds
       3272  _setSDLed
       3279  _setHDLed
       3280  _set3GLed
       3287  _setErrLed
       328E  _setVidLed
       328F  _setAudioLed
       329C  _setAesLed
       32A9  _setMetaLed
       32B0  _writeLedReg
       32BB  _initPorts
       32D4  _main
       3364  _rxParamReport
       3383  _rxOgpTime
       33AA  portcli.c:binString
       33DD  _cliRWPort
       3433  _cliAllPorts
       3481  _cliRWPin
       3506  settings.c:readSW1
       3509  settings.c:readSW2
       350D  settings.c:readAudioGroups
       351A  settings.c:readUpmixOutMode
       352B  settings.c:readUpmixLfe
       3538  settings.c:readDtsSelector
       3545  settings.c:loadUserSettingsFromEE
       3714  settings.c:loadSettingsFromEE
       3785  settings.c:saveRoutSettingsToEE
       37F7  settings.c:saveDtsUpmixSettingsToEE
       3827  _initSettings
       38B3  _isDashboardControlEnabled
       38B6  _initRouting
       38EA  _saveAllSettings
       38EB  _initDtsBoard
       3976  _getAudioGroups
       397A  _setAudioGroups
       3981  _setAudioRoutSave
       3990  _getMuxAes1
       3998  _setMuxAes1
       39AF  _getMuxAes2
       39B7  _setMuxAes2
       39CE  _getMuxAes3
       39D6  _setMuxAes3
       39ED  _getMuxAes4
       39F5  _setMuxAes4
       3A0C  _getMuxAes5
       3A14  _setMuxAes5
       3A2B  _getMuxAes6
       3A33  _setMuxAes6
       3A4A  _getMuxAes7
       3A52  _setMuxAes7
       3A69  _getMuxAes8
       3A71  _setMuxAes8
       3A88  _getDboardIn1
       3A90  _setDboardIn1
       3AA7  _getDboardIn2
       3AAF  _setDboardIn2
       3AC6  _getDboardIn3
       3ACE  _setDboardIn3
       3AE5  _getDboardIn4
       3AED  _setDboardIn4
       3B04  _getOutputRoutingState
       3B08  _setOutputRoutingState
       3B0B  _getDboardRoutingState
       3B0F  _setDboardRoutingState
       3B12  _getDtsUmLfeFunc
       3B16  _setDtsUmLfeFunc
       3B34  _getDtsUmOutMode
       3B38  _setDtsUmOutMode
       3B56  _setDtsUpmixSave
       3B65  _getDtsSelector
       3B69  _setDtsSelector
       3B74  _getDtsUmOutLimiter
       3B78  _setDtsUmOutLimiter
       3B96  _getDtsUpmixDeMenuState
       3B9E  _getDtsUpmixDdMenuState
       3BA6  _getAudioRoutingDeMenuState
       3BAE  _getAudioRoutingDdMenuState
       3BB6  _writeMuxAudio2FPGA
       3C07  _writeDboardInputs2FPGA
       3C36  _updateMuxAudioRouting
       3CAD  _updateDboardAudio
       3CEB  _getCardAlarm
       3CF0  _getSdiStandard
       3CF5  _setSdiStandard
       3D0A  _getSdiFormat
       3D0F  _parseSdiFormat
       3DCB  _setSdiFormat
       3DE7  _getSdiFormatName
       3E1F  _getAudioStatusString
       3F8A  _getXAudioStatusString
       40EF  _setEmbFormat
       411D  _setExtFormat
       4134  _getDtsStatus
       4139  _getDtsModelNo
       4155  _readDtsModelNo
       4172  _getDtsSerialNo
       417F  _readDtsSerialNo
       41AC  _getDtsHardwareRevString
       41CC  _readDtsHardwareRev
       41EF  _getDtsFirmwareRevString
       4214  _readDtsFirmwareRev
       4262  _getDtsAlgorithmRevString
       4287  _readDtsAlgorithmRev
       42D5  _setDtsStatus
       42F5  _getNlcLogLive
       4310  _initTaskList
       431B  _wait
       4323  _waitMillis
       4335  _displayByteReg
       436D  _displayWordReg
       43A3  _getSoftwareRevString
       43C0  _initMib
       43D1  _setupCan
       43F1  _initExtObjTable
       43FA  extobjcomm.c:getObjectByOid
       442A  extobjcomm.c:sendExternalObj
       447E  _rxGetExternalObj
       44C5  _rxLoggingData
       454E  _txLoggingData
       457E  logman.c:clearReplyList
       4591  _addAddressToReplyList
       45C8  _initLogValManager
       45D1  _getLogValByAddress
       45FF  _setLogValValueAbs
       461B  _sendLoggingResponse
       4689  _initLogTask
       468C  _signalLogTask
       4691  _getCurrentAdd
       4694  _initMenuComm
       469B  _rxGetMenuSetName
       4708  _rxGetMenuCount
       4752  _rxGetMenuName
       47FE  _rxGetMenuOids
       48A7  _rxGetMenuState
       4919  _sendMenuChangeTrap
       4934  parcomm.c:sendParamValue
       4967  parcomm.c:sendArrayElement
       49AC  _rxGetNumParams
       49D2  _rxGetParamOids
       4A6D  _rxGetDescriptor
       4ACB  _rxGetParamName
       4B36  _rxGetParam
       4B80  _rxSetParam
       4BC9  _rxSetRelative
       4C14  _rxGetArrayElement
       4C5C  _rxSetArrayElement
       4CBB  _reportToCan
       4CCA  _reportToBroadcast
       4CD9  _sendParamChangeTrap
       4CF6  _initParamManager
       4D02  _swapParams
       4D0B  _setEditPermission
       4D16  _getEditPermission
       4D1A  parman.c:checkPermission
       4D59  _setPermissionChecker
       4D68  _isParamEditable
       4D8B  _isSavePending
       4D99  _getEEbank
       4D9E  _defaultParams
       4DBC  _defaultParamValue
       4DCD  _getNumParams
       4DD2  _getParams
       4DD7  _getParamByIndex
       4DED  _getParamByOid
       4E1E  _getParamByTag
       4E4F  _addParamListener
       4E67  _setParamBroadcastHandler
       4E6C  parman.c:notifyParamListeners
       4E8C  _reportParamValue
       4E9E  _reportParamChange
       4EAF  _reportParamValueToBroadcast
       4EC7  _setParamValueAbs
       4F04  _setParamElement
       4F45  _setParamValueRel
       4F79  _setParamValueInt
       4FA0  _displayParam
       4FCB  _displayParams
       4FE8  parman.c:getBankAddress
       4FF7  parman.c:getDataAddress
       4FFF  parman.c:eeReadUint
       5011  parman.c:readBankSequence
       5018  parman.c:readBankCrc
       5021  parman.c:readBankLength
       502A  parman.c:computeBankCrc
       5062  parman.c:verifyBank
       507B  parman.c:findLastValidBank
       509B  parman.c:recordTagChange
       50A5  parman.c:createSaveRecord
       50CB  parman.c:computeDataCrc
       5106  parman.c:hasDataChanged
       5149  parman.c:saveParam
       5199  parman.c:startSaving
       51C4  parman.c:finishSaving
       5217  parman.c:loadFromBank
       527D  parman.c:loadParams
       5292  _eeSaveTask
       52C4  _initSnmpMap
       52F0  snmpmap.c:useUnused
       52F1  _rxGetMibBaseOid2
       531E  _sendMibBaseOid
       533F  _rxGetMibBaseOid
       5373  snmpmap.c:findNamedOid
       5390  snmpmap.c:rxGetSnmpOid
       5414  _rxGetMibObject
       5435  _rxGetTrapObject
       5456  _initStatusMonitor
       5463  _initStatusBroadcast
       5470  _reportStatus
       54B2  _reportStatusToBroadcast
       54F4  alarmtable.c:isAlarmSettingValid
       54F7  alarmtable.c:adjustAlarmSetting
       54FF  alarmtable.c:writeAlarmsToString
       5563  alarmtable.c:encodeAlarmTable
       55D0  alarmtable.c:encodeAlarmTablePart
       55EC  extintconst.c:isValueValid
       560F  extintconst.c:adjustValue
       563A  extintconst.c:writeValueToString
       566A  extintconst.c:encodeConstraint
       5680  extintconst.c:encodePart
       569E  _writeExternalObj
       56CE  floatlogval.c:getFloatLogValValue
       56E7  floatlogval.c:setFloatLogValValue
       5704  floatlogval.c:readFloatLogValValue
       5724  floatlogval.c:writeFloatLogValValue
       573E  floatlogval.c:getFloatLogValSize
       5740  floatparam.c:getFloatParamValue
       5759  floatparam.c:getFloatParamValueString
       579D  floatparam.c:setFloatParam
       57B9  floatparam.c:setFloatParamValue
       57EC  floatparam.c:nudgeFloatParam
       5847  floatparam.c:defaultFloatParam
       5857  floatparam.c:encodeFloatParam
       587B  floatparam.c:readFloatParamValue
       589B  floatparam.c:writeFloatParamValue
       58B5  floatparam.c:setFloatParamRelative
       58C7  floatparam.c:setFloatParamToDefault
       58D2  floatparam.c:getFloatParamToString
       58E4  floatparam.c:getFloatParamSize
       58E6  int32logval.c:getInt32LogValValue
       58FF  int32logval.c:setInt32LogValValue
       591C  int32logval.c:readInt32LogValValue
       593C  int32logval.c:writeInt32LogValValue
       5956  int32logval.c:getInt32LogValSize
       5958  int32param.c:getInt32ParamValue
       5971  int32param.c:getInt32ParamValueString
       59AA  int32param.c:setInt32Param
       59C6  int32param.c:setInt32ParamValue
       59F9  int32param.c:nudgeInt32Param
       5A50  int32param.c:defaultInt32Param
       5A60  int32param.c:encodeInt32Param
       5A84  int32param.c:readInt32ParamValue
       5AA4  int32param.c:writeInt32ParamValue
       5ABE  int32param.c:setInt32ParamRelative
       5ACA  int32param.c:setInt32ParamToDefault
       5AD5  int32param.c:getInt32ParamToString
       5AE1  int32param.c:getInt32ParamSize
       5AE3  int32rangestep.c:getStepsOf
       5B08  int32rangestep.c:getValueOf
       5B2D  int32rangestep.c:getMaxStepsOf
       5B54  int32rangestep.c:isValidForIntRange
       5BAD  int32rangestep.c:adjustIntAsValid
       5BF2  int32rangestep.c:writeIntToString
       5C0F  int32rangestep.c:encodeIntRange
       5C48  int32rangestep.c:encodeIntRangePart
       5C6F  intarray.c:getIntArrayIndex
       5C94  intarray.c:getIntArrayElement
       5CAE  intarray.c:getIntArrayElementString
       5CDE  intarray.c:setIntArrayElement
       5D12  intarray.c:nudgeIntArrayElement
       5D51  intarray.c:defaultIntArray
       5D73  intarray.c:encodeIntArray
       5D97  intarray.c:readIntArrayFromBuffer
       5DCE  intarray.c:writeIntArrayToBuffer
       5DEF  intarray.c:readIntArrayElement
       5E10  intarray.c:writeIntArrayElement
       5E2B  intarray.c:setIntArrayRelative
       5E3F  intarray.c:setIntArrayToDefault
       5E4A  intarray.c:getIntArrayToString
       5E5E  intarray.c:getIntArraySize
       5E6B  intchoice.c:findIndexOf
       5E8A  intchoice.c:isValidForIntChoice
       5EAA  intchoice.c:adjustIntForChoice
       5EE6  intchoice.c:writeChoiceToString
       5F1C  intchoice.c:encodeIntChoice
       5F7B  intchoice.c:encodeIntChoicePart
       600D  intconstobj.c:writeIntConstraintPart
       605D  intparam.c:getIntParamValue
       6076  intparam.c:getIntParamValueString
       60A3  intparam.c:setIntParam
       60B9  intparam.c:setIntParamValue
       60DB  intparam.c:nudgeIntParam
       6116  intparam.c:defaultIntParam
       6121  intparam.c:encodeIntParam
       6145  intparam.c:readIntParamValue
       615A  intparam.c:writeIntParamValue
       616A  intparam.c:setIntParamRelative
       6176  intparam.c:setIntParamToDefault
       6181  intparam.c:getIntParamToString
       618D  intparam.c:getIntParamSize
       618F  intrange.c:isValidForIntRange
       61AB  intrange.c:adjustIntInRange
       61F7  intrange.c:writeIntToString
       620B  intrange.c:encodeIntRange
       623D  intrange.c:encodeIntRangePart
       6262  intrangestep.c:getStepsOf
       6278  intrangestep.c:getValueOf
       628F  intrangestep.c:getMaxStepsOf
       62A8  intrangestep.c:isValidForIntRange
       62D1  intrangestep.c:adjustIntAsValid
       6305  intrangestep.c:writeIntToString
       6319  intrangestep.c:encodeIntRange
       634B  intrangestep.c:encodeIntRangePart
       6370  _readLogValValue
       6386  _writeLogValValue
       6399  _getLogValSize
       63AA  _getParamName
       63B7  _getParamString
       63CA  _readParamValue
       63E1  _writeParamValue
       63F4  _readParamElement
       6419  _writeParamElement
       643C  _setParamToDefault
       644D  _setParamRelative
       6460  _getParamSize
       6471  _getParamType
       647D  _parAccessReadWrite
       647F  _parAccessReadOnly
       6481  _writeParamDescriptor
       64F1  stringarray.c:getStringArrayNumElements
       6503  stringarray.c:getMaxElementSize
       6508  stringarray.c:getStringArrayDefaultElementValue
       653F  stringarray.c:getStringArrayIndex
       6563  stringarray.c:getStringArrayElement
       6589  stringarray.c:getStringArrayElementString
       659C  stringarray.c:setStringArrayElement
       65D0  stringarray.c:defaultStringArray
       6600  stringarray.c:encodeStringArray
       6624  stringarray.c:readStringArrayFromBuffer
       6690  stringarray.c:writeStringArrayToBuffer
       66CD  stringarray.c:readStringArrayElement
       6701  stringarray.c:writeStringArrayElement
       672E  stringarray.c:setStringArrayRelative
       672F  stringarray.c:setStringArrayToDefault
       6749  stringarray.c:getStringArrayToString
       6768  stringarray.c:getStringArraySize
       6774  stringlogval.c:getStringLogValValue
       67A6  stringlogval.c:setStringLogValValue
       67BD  stringlogval.c:readStringLogValValue
       67CB  stringlogval.c:writeStringLogValValue
       67DC  stringlogval.c:getStringLogValSize
       67E8  stringparam.c:getStringParamValue
       681A  stringparam.c:getStringParamValueString
       6823  stringparam.c:setStringParam
       6839  stringparam.c:setStringParamValue
       685B  stringparam.c:defaultStringParam
       6876  stringparam.c:encodeStringParam
       689A  stringparam.c:readStringParamValue
       68A8  stringparam.c:writeStringParamValue
       68B9  stringparam.c:setStringParamRelative
       68BA  stringparam.c:setStringParamToDefault
       68C5  stringparam.c:getStringParamToString
       68D1  stringparam.c:getStringParamSize
       68DD  voidlogval.c:getVoidLogValValue
       68EF  voidlogval.c:setVoidLogValValue
       6907  voidlogval.c:readVoidLogValValue
       6917  voidlogval.c:writeVoidLogValValue
       692A  voidlogval.c:getVoidLogValSize
       6936  int8logval.c:getInt8LogValValue
       694E  int8logval.c:setInt8LogValValue
       6965  int8logval.c:readInt8LogValValue
       6978  int8logval.c:writeInt8LogValValue
       6987  int8logval.c:getInt8LogValSize
       6989  _getAdcValue
       69A4  _getAdcBin
       69B5  _getSlotID
       69BA  _writeUint
       69C4  _readUint
       69CC  _writeUlong
       69E3  _readUlong
       6A0E  _writeFloat
       6A1D  _readFloat
       6A30  _rxAvail
       6A39  _canInit
       6AA5  _setCanTaskID
       6AA8  candrv.c:enableRxMob
       6AD6  candrv.c:disableRxMob
       6AE9  _findRxAddress
       6AFD  _canAddRxAddress
       6B26  _canRemoveRxAddress
       6B3E  _canClearErrors
       6B65  _canErrorReport
       6BA8  _canClearBuffers
       6BB5  _canResetMob
       6BD0  _canISR
       6D0A  _canTxSpace
       6D22  _canSetRxHandler
       6D27  candrv.c:getRxHandler
       6D2C  candrv.c:startTx
       6D7C  _queueTx
       6DBC  _canSend
       6E66  _clearRxMessage
       6E6F  _getEmptyRxMessage
       6E8E  _getRxMessageOf
       6EB3  _getRxMessageForAddr
       6ED0  _clearOldRxMessages
       6EEE  _receiveFrame
       701F  _canReceive
       7061  _flagUnusedArguments
       7063  _flagUnusedArgument
       7066  _clockInit
       7073  _timer_isr
       70BD  clock.c:getSubsec
       70C5  clock.c:resetSubsec
       70CF  _getTickCount
       70D7  _updateClock
       70F5  _setTickHandler
       70FA  _getSecond
       70FD  _initCliMenu
       710B  _setUploadHandler
       7110  _showCliMenu
       7147  command.c:showError
       7156  _showPrompt
       715A  _processLine
       71C8  _getMessageCrc
       71F1  _getByteCrc
       7208  _eeprom_isr
       7255  eeprom.c:_eepromLimit
       726A  _isEepromReady
       7278  _startEepromWrite
       72A8  _eepromReadByte
       72AF  __eepromWriteByte
       72B7  _eepromWriteByte
       72C5  _eepromRead
       72E2  _eepromWrite
       72FF  _eepromCompare
       7328  _setLogVerbosity
       7334  _getLogVerbosity
       7338  _errlog
       736C  gearos.c:osIdleTask
       7379  gearos.c:osGetTask
       73A5  _osInit
       73CB  _osSetIdleTask
       73D0  _osSignal
       73E8  _osGetTaskID
       740B  _osRun
       7418  hexio.c:parseNibble
       7429  _parseByte
       7444  _parseHex
       747E  _setOgpLocalAddr
       7483  _getOgpLocalAddr
       7486  _isOgpLocalAddr
       7495  _setOgpSender
       749A  _ogpInit
       74A4  _ogpSendMessage
       74C4  _ogpSendReply
       74DB  _ogpSendErrorMessage
       74EF  _ogpSendTrap
       74FE  _ogpSendRestartTrap
       7507  _reboot
       751D  _readFlashBytes
       7543  _readFlashString
       7578  _copyConstString
       759D  _readSupplierName
       75C4  _getSupplierName
       75DD  _readProductType
       7602  _getProductType
       761B  _readMibBaseOid
       7630  _getMibBaseOid
       7650  _readProductName
       766C  _getProductName
       7685  _setBaseProductInfo
       76C8  putchar.c:ogpPutc
       770B  _putchar$device_specific$
       7714  _debugMsgHandler
       7715  _cmdMsgHandler
       772E  _initRxMsgProc
       773C  _getRxMessageCount
       773F  _rxMsgProc
       778E  _strparse
       7806  timers.c:updateTaskTimers
       7831  _updateTimers
       7833  _initTaskTimers
       7865  _hasAlteraProgStart
       7868  _sendUpgradeWait
       7884  upgrade.c:isCompatibleProduct
       789C  _startUpgrade
       792A  _upgradePage
       79A0  _verifyUpgrade
       79F3  _rebootApp
       7A15  _wdgEnable
       7A1D  _asMain
       7A20  _asInit
       7A99  _asProgramStart
       7ABA  _asProgramDone
       7B0B  _asProg
       7C5A  _asIsEraseComplete
       7C81  _asBulkErase
       7CB8  _asVerify
       7D75  _asProgramByteLsb
       7DAB  _asProgramByteMsb
       7DC3  _asReadByteLsb
       7E06  _asReadByteMsb
       7E18  _asLsbToMsb
       7E41  _atmelReadPin
       7E85  _atmelWrite
       7EA3  _atmelIOPortInit
       7F4F  __cprint
       8453  _memcpy
       8461  _strcmp
       846E  _strlen
       847A  push_arg4
       847C  push_arg2
       847F  asr16
       8486  asr32
       8492  mod16s
       8496  div16s
       84B0  mod16u
       84B2  div16u
       84B3  xdiv16u
       84CC  div32u
       84CE  mod32u
       84D2  div32s
       84D4  mod32s
       8500  long_div_prolog
       8513  long_div_epilog
       8523  tst_R16_R19
       8528  tst_R24_R27
       852D  neg_R24_R27
       8536  mod8u
       8538  div8u
       8539  xdiv8u
       854E  elpm32
       8562  empy16s
       8572  empy32u
       8572  empy32s
       85A6  pop_xgset003C
       85AB  pop_xgset00FC
       85B2  pop_xgset30FC
       85BB  pop_xgsetF0FC
       85C6  push_xgsetF0FC
       85C8  push_xgset30FC
       85CA  push_xgset00FC
       85CC  push_xgset003C
       85D1  push_xgset300C
       85D6  pop_xgset300C
       85DB  push_xgsetF000
       85E0  pop_xgsetF000
       85E5  push_xgsetF00C
       85EC  pop_xgsetF00C
       85F3  push_xgset303C
       85FA  pop_xgset303C
       8601  push_xgsetF03C
       860A  pop_xgsetF03C
       8613  xicall
       861C  xicallx
       8625  neg32
       862E  long_prolog
       863C  long_epilog
       8647  tstzero1
       864D  tstzero2
       8653  lpm32
       8667  lsl16
       866E  lsl32
       867A  lsl8
       8680  lsr16
       8687  lsr32
       8693  lsr8
       8699  mpy16s
       86AD  asgncblk
       86C6  fpsub
       86C8  fpadd
       86C9  fpadd_alt
       872E  fpadd1
       8738  fpadd2
       8743  fpsub1
       874D  uint2fp
       874F  int2fp
       8758  ulong2fp
       875A  long2fp
       876D  fpdiv1
       8776  fpdiv2
       8780  fpdiv1x
       878C  fpdiv2x
       881D  fpmul
       8864  fpmul1
       886E  unpacks
       8876  tstR16_R19
       887E  unpacku
       8893  normalize_and_pack
       88C1  pack
       88CB  fpneg
       88D2  fpneg2
       88D8  saveR8toR25
       88E7  restoreR8toR25
       88F6  fpcmp
       8903  fpcmp1
       890E  fpcmp2
       891A  _cmemcpyx
       8926  _cstrcat
       8934  _cstrcmp
       8943  _cstrcpy
       894D  _cstrlen
       895A  _cstrncpy
       896E  _cprintf
       898D  __csdepi
       8997  _csprintf
       89C2  _atoi
       8A19  _ftoa
       8BDF  _itoa
       8C66  _ltoa
       8D3A  _ultoa
       8DBD  _utoa
       8E16  _isdigit
       8E24  _islower
       8E32  _isprint
       8E40  _isspace
       8E4E  _toupper
       8E65  __FormatFP_1
       93B4  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   020C =    524. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  __data_start
       0100  apptask.c:initDts
       0101  apptask.c:chkDboard
       0102  apptask.c:dboardOk
       0103  apptask.c:dtsInitialized
       0104  apptask.c:loopAfterReset
       0105  apptask.c:errLed
       0106  apptask.c:loopVar1
       0107  apptask.c:loopVar2
       0108  apptask.c:resetHappened
       0109  apptask.c:goInReset
       010A  apptask.c:wentInReset
       010B  apptask.c:appTaskID
       010C  apptask.c:runCtrl
       010D  dtsserial.c:spi_tx_len
       010E  _helpDtsSetDefaultAudio
       0116  _helpDtsInputAudio
       011E  _helpDtsSelector
       0122  _helpOutputMode
       0126  _helpOutputMode2
       012C  _helpLfeMode
       0134  _helpDtsSave
       013E  _helpAudioGroups
       0142  _helpAudioSave
       014A  _helpSdiAudioEmbedder
       0156  _helpExternalAudio
       0158  _helpSetDefaultAudio
       0160  _helpDashDisabled
       0164  leds.c:ledReg1
       0165  leds.c:ledReg2
       0166  _outport
       0174  _inport
       0182  _portdir
       0190  settings.c:dashboardEnabled
       0191  settings.c:dipsEnabled
       0192  settings.c:dipSwitch
       0193  settings.c:dipSwitch2
       0194  settings.c:audioGroups
       0195  settings.c:muxAes1
       0197  settings.c:muxAes2
       0199  settings.c:muxAes3
       019B  settings.c:muxAes4
       019D  settings.c:muxAes5
       019F  settings.c:muxAes6
       01A1  settings.c:muxAes7
       01A3  settings.c:muxAes8
       01A5  settings.c:muxAes1User
       01A7  settings.c:muxAes2User
       01A9  settings.c:muxAes3User
       01AB  settings.c:muxAes4User
       01AD  settings.c:muxAes5User
       01AF  settings.c:muxAes6User
       01B1  settings.c:muxAes7User
       01B3  settings.c:muxAes8User
       01B5  settings.c:defaultRoutingButton
       01B6  settings.c:dboardDefaultInputs
       01B7  settings.c:dboardIn1
       01B9  settings.c:dboardIn2
       01BB  settings.c:dboardIn3
       01BD  settings.c:dboardIn4
       01BF  settings.c:dboardIn1User
       01C1  settings.c:dboardIn2User
       01C3  settings.c:dboardIn3User
       01C5  settings.c:dboardIn4User
       01C7  settings.c:dtsUmLfeFunc
       01C8  settings.c:dtsUmOutMode
       01C9  settings.c:dtsSelector
       01CA  settings.c:dtsUmOutLimiter
       01CB  _cardAlarm
       01CD  sigstat.c:sdiFormat
       01CF  sigstat.c:sdiStandard
       01D1  sigstat.c:embAudioFormat
       01D5  sigstat.c:embAudioGroups
       01D6  sigstat.c:extAudioFormat
       01D7  sigstat.c:extAudioPairs
       01D8  sigstat.c:dtsStatus
       01DA  _osTaskList
       01E9  _osTimers
       01F7  extobjcomm.c:objects
       01F9  extobjcomm.c:numObjects
       01FB  _txLogCount
       01FF  _rxLogCount
       0203  logman.c:logvals
       0205  logman.c:numLogVals
       0207  logman.c:currentAdd
       0208  logman.c:logTaskId
       0209  menucomm.c:menuGroups
       020B  menucomm.c:numGroups
       020C  parman.c:params
       020E  parman.c:numParams
       0210  parman.c:editPermission
       0211  parman.c:numListeners
       0212  parman.c:tagChanged
       0213  parman.c:ticksSinceChange
       0214  parman.c:savingNow
       0215  parman.c:currBank
       0216  parman.c:saveBank
       0217  parman.c:bankSeq
       0219  parman.c:saveIndex
       021B  parman.c:saveOffset
       021D  parman.c:saveCrc
       021F  parman.c:isEditPermitted
       0221  parman.c:tick
       0222  snmpmap.c:mibOids
       0224  snmpmap.c:mibCount
       0226  snmpmap.c:trapOids
       0228  snmpmap.c:trapCount
       022A  statmon.c:params
       022C  statmon.c:numPars
       022D  statmon.c:broadcastParams
       022F  statmon.c:numBroadcastPars
       0230  statmon.c:tick
       0232  statmon.c:broadcastTick
       0234  candrv.c:rxrp
       0235  candrv.c:rxwp
       0236  candrv.c:txrp
       0237  candrv.c:txwp
       0238  candrv.c:rxAddr
       023C  candrv.c:txmob
       023D  candrv.c:txState
       023E  candrv.c:rxHandler
       0240  candrv.c:canTaskID
       0241  candrv.c:ackErrSinceTx
       0242  clock.c:subsec
       0244  clock.c:tickCount
       0246  clock.c:sectick
       0247  clock.c:tickFunc
       0249  clock.c:prevTick
       024B  command.c:menu
       024D  command.c:menuSize
       024E  command.c:uploadHandler
       0250  eeprom.c:asyncSource
       0252  eeprom.c:asyncDest
       0254  eeprom.c:asyncCount
       0256  errlog.c:verbosity
       0257  errlog.c:vlabel
       025F  gearos.c:taskmax
       0260  gearos.c:tasks
       0262  gearos.c:idletask
       0264  ogp.c:sender
       0266  ogp.c:localAddr
       0267  product.c:supplierName
       0269  product.c:productType
       026B  product.c:cardDescriptor
       026D  product.c:mibBaseOid
       026F  product.c:upgradesAllowed
       0270  product.c:ptabOk
       0271  putchar.c:count
       0272  rxmsgproc.c:dispatchTable
       0274  rxmsgproc.c:numHandlers
       0275  rxmsgproc.c:msgCount
       0276  timers.c:numTimers
       0277  timers.c:taskTimers
       0279  upgrade.c:alteraProgStart
       027A  upgrade.c:alteraProgComplete
       027B  upgrade.c:alteraEraseStart
       027C  upgrade.c:alteraEraseComplete
       027D  upgrade.c:alteraProgReady
       027E  upgrade.c:pageVerified
       027F  upgrade.c:alteraProgVerified
       030C  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   030C   0B06 =   2822. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       030C  dtsserial.c:spi_data
       030C  __bss_start
       040C  sigstat.c:dtsAlgRevRel
       040D  sigstat.c:dtsAlgRevMin
       040E  sigstat.c:dtsAlgRevMaj
       040F  sigstat.c:dtsFirmRevRel
       0410  sigstat.c:dtsFirmRevMin
       0411  sigstat.c:dtsFirmRevMaj
       0412  sigstat.c:dtsHardRevMin
       0413  sigstat.c:dtsHardRevMaj
       0414  sigstat.c:dtsSerialNo
       0418  sigstat.c:dtsModelNo
       041A  logman.c:replyList
       042E  parman.c:saveBuffer
       052E  parman.c:broadcastHandler
       0530  parman.c:listeners
       0538  candrv.c:rxMessage
       0862  candrv.c:canErrors
       0874  candrv.c:txbuff
       0BB4  candrv.c:rxbuff
       0D88  product.c:ptabHeader
       0D98  putchar.c:msgbuf
       0E12  __bss_end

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
applogvals.o	[ applogvals.c ]
logtask.o	[ logtask.c ]
mib.o	[ mib.c ]
cansetup.o	[ cansetup.c ]
extobjcomm.o	[ extobjcomm.c ]
logcomm.o	[ logcomm.c ]
logman.o	[ logman.c ]
menucomm.o	[ menucomm.c ]
parcomm.o	[ parcomm.c ]
parman.o	[ parman.c ]
snmpmap.o	[ snmpmap.c ]
statmon.o	[ statmon.c ]
stdparam.o	[ stdparam.c ]
alarmtable.o	[ alarmtable.c ]
extintconst.o	[ extintconst.c ]
extobj.o	[ extobj.c ]
floatlogval.o	[ floatlogval.c ]
floatparam.o	[ floatparam.c ]
int32logval.o	[ int32logval.c ]
int32param.o	[ int32param.c ]
int32rangestep.o	[ int32rangestep.c ]
intarray.o	[ intarray.c ]
intchoice.o	[ intchoice.c ]
intconstobj.o	[ intconstobj.c ]
intparam.o	[ intparam.c ]
intrange.o	[ intrange.c ]
intrangestep.o	[ intrangestep.c ]
logval.o	[ logval.c ]
param.o	[ param.c ]
stringarray.o	[ stringarray.c ]
stringlogval.o	[ stringlogval.c ]
stringparam.o	[ stringparam.c ]
voidlogval.o	[ voidlogval.c ]
int8logval.o	[ int8logval.c ]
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
[ fpmulnew.s, fpmul1.s, fputil.s, fpcmp.s, fpcmp1.s, fpcmp2.s, cmemcpyx.s, cstrcat.s, cstrcmp.s, cstrcpy.s ]
[ cstrlen.s, cstrncpy.s, cprintf.s, csprintf.s, atoi.s, ftoa.s, itoa.s, ltoa.s, ultoa.s, utoa.s, isdigit.s ]
[ islower.s, isprint.s, isspace.s, ctype.s, toupper.s, formatfp1.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x30

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

