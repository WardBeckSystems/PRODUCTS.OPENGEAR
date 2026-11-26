NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                        func_lit   0094   01F6 =    502. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0094  __func_lit_start
       028A  __func_lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             lit   028A   2E15 =  11797. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       028A  __lit_start
       028E  _menuItems
       094B  _selector
       094E  _maxDevice
       094F  _productOids
       0959  _statusOids
       0979  _dtsInfoOids
       0983  _statusMenu
       0998  dbmenus.c:audioRoutingDeOids
       09D2  dbmenus.c:audioRoutingDdOids
       0A1E  dbmenus.c:dtsMmSettingsDeOids
       0A52  dbmenus.c:dtsMmSettingsDdOids
       0AA0  _configMenu
       0ABC  dbmenus.c:cardMenu
       0B1A  dbparams.c:fullNameStringParam
       0B23  _productFullNameParam
       0B31  dbparams.c:websiteStringParam
       0B3A  _supportWebsiteParam
       0B48  dbparams.c:formatStringParam
       0B51  _sdiFormatParam
       0B5F  dbparams.c:eAudioStringParam
       0B68  _eAudioStatusParam
       0B76  dbparams.c:xAudioStringParam
       0B7F  _xAudioStatusParam
       0B8D  _stdAlarms
       0BA1  dbparams.c:stdAlarmTable
       0BA7  _sdiStandardIntParam
       0BAF  _sdiStandardParam
       0BBD  dbparams.c:audioGroupValues
       0BCD  dbparams.c:audioGroupChoice
       0BD3  dbparams.c:audioGroupIntParam
       0BDB  _audioGroupParam
       0BE9  dbparams.c:saveValues
       0BF1  dbparams.c:saveChoice
       0BF7  dbparams.c:audioRoutSaveIntParam
       0BFF  _audioRoutSaveParam
       0C0D  dbparams.c:helpAudioGroupsStringParam
       0C16  _helpAudioGroupsParam
       0C24  dbparams.c:helpDashDisabledStringParam
       0C2D  _helpDashDisabledParam
       0C3B  dbparams.c:helpAudioSaveStringParam
       0C44  _helpAudioSaveParam
       0C52  dbparams.c:muxAes1Values
       0CD2  dbparams.c:muxAes1Choice
       0CD8  dbparams.c:extMuxAes1Choice
       0CDE  _muxAes1ChoiceObj
       0CE6  dbparams.c:muxAes1IntParam
       0CF1  _muxAes1Param
       0CFF  _muxAes1AltParam
       0D0D  dbparams.c:muxAes2IntParam
       0D18  _muxAes2Param
       0D26  _muxAes2AltParam
       0D34  dbparams.c:muxAes3IntParam
       0D3F  _muxAes3Param
       0D4D  _muxAes3AltParam
       0D5B  dbparams.c:muxAes4IntParam
       0D66  _muxAes4Param
       0D74  _muxAes4AltParam
       0D82  dbparams.c:muxAes5IntParam
       0D8D  _muxAes5Param
       0D9B  _muxAes5AltParam
       0DA9  dbparams.c:muxAes6IntParam
       0DB4  _muxAes6Param
       0DC2  _muxAes6AltParam
       0DD0  dbparams.c:muxAes7IntParam
       0DDB  _muxAes7Param
       0DE9  _muxAes7AltParam
       0DF7  dbparams.c:muxAes8IntParam
       0E02  _muxAes8Param
       0E10  _muxAes8AltParam
       0E1E  dbparams.c:defaultValues
       0E26  dbparams.c:customValues
       0E2E  dbparams.c:defaultChoice
       0E34  dbparams.c:customChoice
       0E3A  dbparams.c:defaultRoutingIntParam
       0E42  dbparams.c:customRoutingIntParam
       0E4A  _defaultRoutingParam
       0E58  _customRoutingParam
       0E66  dbparams.c:embChanLineStringParam
       0E6F  dbparams.c:embChanLineAltStringParam
       0E78  _embChanLineParam
       0E86  _embChanLineAltParam
       0E94  dbparams.c:lrLabelStringParam
       0E9F  _lrLabelParam
       0EAD  dbparams.c:sep1StringParam
       0EB6  _separatorParam1
       0EC4  dbparams.c:hidStringParam
       0ECD  _hiddenParam
       0EDB  dbparams.c:inputHeaderStringParam
       0EE4  _inputHeaderParam
       0EF2  dbparams.c:outputHeaderStringParam
       0EFB  _outputHeaderParam
       0F09  dbparams.c:wbsLogoStringParam
       0F12  _wbsLogoParam
       0F20  dbparams.c:setPageStringParam
       0F29  _setPageParam
       0F37  dbparams.c:helpPageStringParam
       0F40  _helpPageParam
       0F4E  _dtsAlarms
       0F62  dbparams.c:dtsAlarmTable
       0F68  _dtsStatusIntParam
       0F70  _dtsStatusParam
       0F7E  dbparams.c:dtsModelNoIntParam
       0F86  _dtsModelNoParam
       0F94  dbparams.c:dtsSerialNoInt32Param
       0F9E  _dtsSerialNoParam
       0FAC  dbparams.c:dtsHardwareRevStringParam
       0FB5  _dtsHardwareRevParam
       0FC3  dbparams.c:dtsFirmwareRevStringParam
       0FCC  _dtsFirmwareRevParam
       0FDA  dbparams.c:dtsAlgorithmRevStringParam
       0FE3  _dtsAlgorithmRevParam
       0FF1  dbparams.c:dtsMmOutModeValues
       0FF9  dbparams.c:dtsMmOutModeChoice
       0FFF  dbparams.c:dtsMmOutModeIntParam
       1007  _dtsMmOutModeParam
       1015  dbparams.c:dtsMmUmLfeCutValues
       102D  dbparams.c:dtsMmUmLfeCutChoice
       1033  dbparams.c:dtsMmUmLfeCutIntParam
       103B  _dtsMmUmLfeCutParam
       1049  dbparams.c:dtsMmDmLfeCutValues
       1061  dbparams.c:dtsMmDmLfeCutChoice
       1067  dbparams.c:dtsMmDmLfeCutIntParam
       106F  _dtsMmDmLfeCutParam
       107D  dbparams.c:dtsMmSaveIntParam
       1085  _dtsMmSaveParam
       1093  dbparams.c:helpMmOutputModeStringParam
       109C  _helpMmOutputModeParam
       10AA  dbparams.c:helpMmUmLfeCutStringParam
       10B3  _helpMmUmLfeCutParam
       10C1  dbparams.c:helpMmDmLfeCutStringParam
       10CA  _helpMmDmLfeCutParam
       10D8  dbparams.c:helpDtsMmSaveStringParam
       10E1  _helpDtsMmSaveParam
       10EF  dbparams.c:dtsMmInSourceValues
       10F7  dbparams.c:dtsMmInSourceChoice
       10FD  dbparams.c:dtsMmInSourceIntParam
       1105  _dtsMmInSourceParam
       1113  dbparams.c:helpMmInSourceStringParam
       111C  _helpMmInSourceParam
       112A  dbparams.c:dboardIn1Values
       118A  dbparams.c:dboardIn1Choice
       1190  dbparams.c:extDboardIn1Choice
       1196  _dboardIn1ChoiceObj
       119E  dbparams.c:dboardIn1IntParam
       11A9  _dboardIn1Param
       11B7  _dboardIn1AltParam
       11C5  dbparams.c:dboardIn2IntParam
       11D0  _dboardIn2Param
       11DE  _dboardIn2AltParam
       11EC  dbparams.c:dboardIn3IntParam
       11F7  _dboardIn3Param
       1205  _dboardIn3AltParam
       1213  dbparams.c:dboardIn4IntParam
       121E  _dboardIn4Param
       122C  _dboardIn4AltParam
       123A  dbparams.c:dboardDefaultInputIntParam
       1242  dbparams.c:dboardCustomInputIntParam
       124A  _dboardDefaultInputParam
       1258  _dboardCustomInputParam
       1266  dbparams.c:dtsInAudioStringParam
       126F  dbparams.c:dtsInAudioAltStringParam
       1278  _dtsInAudioParam
       1286  _dtsInAudioAltParam
       1294  dbparams.c:helpSdiAudioEmbedderStringParam
       129D  _helpSdiAudioEmbedderParam
       12AB  dbparams.c:helpSetDefaultAudioStringParam
       12B4  _helpSetDefaultAudioParam
       12C2  dbparams.c:helpDtsInputAudioStringParam
       12CB  _helpDtsInputAudioParam
       12D9  dbparams.c:helpDtsSetDefaultAudioStringParam
       12E2  _helpDtsSetDefaultAudioParam
       12F0  dbparams.c:helpExternalAudioStringParam
       12F9  _helpExternalAudioParam
       1307  _dbParams00
       137D  _dbParams01
       13F3  _dbParams10
       1469  _dbParams11
       14DF  _dbObjects
       242B  main.c:monParams
       2534  _formatTable
       257F  _audioTable
       2747  _msgHandlers
       27F5  _productStringParam
       27FE  _productParam
       280C  _supplierStringParam
       2815  _supplierParam
       2823  _sernumStringParam
       282C  _sernumParam
       283A  _boardStringParam
       2843  _boardRevParam
       2851  _optionCardIntParam
       2859  _optionCardParam
       2867  _rearModuleStringParam
       2870  _rearModuleParam
       287E  _softwareStringParam
       2887  _softwareParam
       2895  _currentIntParam
       289D  _currentParam
       28AB  _voltageIntParam
       28B3  _voltageParam
       28C1  _ramIntParam
       28C9  _ramParam
       28D7  _headroomIntParam
       28DF  _headroomParam
       28ED  _eebankIntParam
       28F5  _eebankParam
       2903  _lockValues
       290B  _lockChoice
       2911  _lockIntParam
       2919  _cardLockParam
       2927  _verbValues
       2937  _verbChoice
       293D  _verbIntParam
       2945  _verbosityParam
       2A45  _alarmTableType
       2A56  _extIntConstraintType
       2A64  _intArrayType
       2A7B  _intChoiceType
       2A91  _intConstraintObjectType
       2A95  _intParamType
       2AAC  _intRangeType
       2ABA  _stringParamType
       2ACE  _stringArrayType
       2AE8  _intRangeStepType
       2AF6  _int32RangeStepType
       2B05  _int32ParamType
       2B1E  _floatParamType
       2BC4  _crcTable
       2F86  __ctype
       309F  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   309F   0242 =    578. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       309F  __idata_start
       32E1  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   32E2   FD32 =  64818. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       1971  __start
       1971  __text_start
       1991  _exit
       1992  _initAppTask
       1999  _signalAppTask
       199E  _setRunControl
       19A1  _runAppTask
       19A8  apptask.c:appInit
       19A9  _configureAudioDemux
       19E9  apptask.c:readExternalAudioStatus
       19EB  apptask.c:hdAudioPairDetect
       19FD  apptask.c:getEmbeddedAudioInfo
       1A3A  apptask.c:getExternalAudioInfo
       1A6E  apptask.c:updateHardwareState
       1A78  apptask.c:updateStatusParams
       1A79  apptask.c:updateLeds
       1AE6  _getExtPairLock
       1AFD  _appTask
       1CB9  altera.c:alteraRWRegByte
       1CD2  _alteraSwapSignalReg
       1D1B  _alteraSwapFullReg
       1D6E  _alteraInitRegIO
       1D77  _isAlteraReady
       1D7A  _enableAltera
       1D7D  _disableAltera
       1D80  _resetAltera
       1D8B  altspi.c:alteraRWByte
       1DA4  altspi.c:alteraReadWrite
       1DB4  _alteraRead
       1DBC  _alteraWrite
       1DC7  _alteraInitSpi
       1DCE  _getSupplyVoltage
       1DD1  _getCardCurrent
       1DD4  _getRearModuleId
       1DE4  _showVersion
       1E12  cli.c:adcToBin
       1E24  cli.c:showAdc
       1E44  cli.c:displayAltReg
       1E73  cli.c:cmdAltRead
       1EA6  cli.c:cmdAltWrite
       1F0C  cli.c:cmdAltDump
       1F19  cli.c:displayDesReg
       1F52  cli.c:cmdDesRead
       1F7B  cli.c:cmdDesWrite
       1FE8  cli.c:cmdDesDump
       202E  cli.c:cmdDesVid
       203C  cli.c:displaySerReg
       2075  cli.c:cmdSerRead
       209E  cli.c:cmdSerWrite
       210B  cli.c:cmdSerDump
       217C  cli.c:cmdSerVid
       218A  cli.c:displayAesReg
       21C0  cli.c:cmdAesRead
       21ED  cli.c:cmdAesWrite
       2258  cli.c:cmdAesDump
       226A  cli.c:cmdAes1Read
       2277  cli.c:cmdAes1Write
       2284  cli.c:cmdAes1Dump
       2291  cli.c:cmdAes2Read
       229E  cli.c:cmdAes2Write
       22AB  cli.c:cmdAes2Dump
       22B8  cli.c:appRun
       22C5  cli.c:appPause
       22D2  cli.c:appLoop
       22DF  _initCli
       22E5  cli.c:cmdRstSer
       22F5  cs8416.c:aesWriteByte
       2305  cs8416.c:aesReadByte
       2321  _cs8416Write
       234E  _cs8416Read
       2390  _cs8416Enable
       2392  _cs8416Disable
       2394  _cs8416Reset
       23AB  _cs8416Init
       23D4  _initMenus
       23DA  dbparams.c:getSdiStandardAlarm
       23E3  _getLrLabel
       23FE  _initParams
       2459  _setDefaultRouting
       2555  _setDboardDefaultInput
       2609  _wait2
       2611  _initDtsSpi
       2615  _isDtsSpiReady
       261B  dtsserial.c:Bytes_to_Integer
       267A  dtsserial.c:Bytes_to_Float
       268E  _spi_selectChip
       2774  _spi_selectChip_fast
       278E  _spi_unselectChip
       27CD  _spi_unselectChip_fast
       27DC  _spi_write
       29AA  _spi_write_fast
       2A51  _spi_read
       2BA7  _spi_read_fast
       2C28  _spi_drv_writebytes
       2C46  _spi_drv_readbytes
       2C67  dtsserial.c:Master_Transfer
       2CA4  _CalcCheckSum
       2CEC  _Build_Master_write_message
       2D3A  _Get_ModelNumber
       2D5D  _Get_SerialNumber
       2D82  _Get_HardwareREV
       2DA5  _Get_FirmwareREV
       2DCA  _Get_DTSAlgorithmREV
       2DEF  _Set_OutputMode
       2E0D  _Get_OutputMode
       2E33  _Set_LfeMode
       2E59  _Get_LfeMode
       2E7E  _Set_MMR_UM_OutputLFECutoff
       2EF6  _Set_MMR_DM_OutputLFECutoff
       2F6E  _Set_InputSource
       2F94  _Get_MMR_Mode
       2FBA  _Set_NLC_Preset
       2FE0  _Set_NLC_OutMode
       3006  _Get_NLC_TargetLevel
       3034  _Set_NLC_TargetLevel
       305D  _Get_NLC_Preset
       3080  _Get_NLC_OutMode
       30A3  _Set_EnableFinalLimitter
       30B9  _Get_NLC_InShortAvg
       30DF  _Get_NLC_InTruePeak
       3105  _Get_NLC_OutShortAvg
       312B  _Get_NLC_OutTruePeak
       3151  _Get_NLC_OutCorrection
       3177  _Get_NLC_OutCompression
       319D  gspi.c:gspiSelect
       31A5  gspi.c:gspiWriteByte
       31BE  gspi.c:gspiWriteWord
       31CC  gspi.c:gspiReadByte
       31DA  gspi.c:gspiReadWord
       31EA  _gspiWrite
       31FB  _gspiRead
       320E  _gs2962Write
       321C  _gs2962Read
       3226  _gs2962Init
       322C  _gs2962Set3GLevel
       32A1  _gs2970Write
       32AF  _gs2970Read
       32B9  _gs2970Init
       32BF  gs2970.c:isSdiFormat
       32D0  _gs2970ReadVidInfo
       337F  _gs2970SetPayloadID
       33BA  _gs2970ReadHDAudioDetect
       33C2  _gs2970ReadSDAudioDetect
       33D0  _getHelpMmInSource
       33ED  _getHelpMmOutputMode
       340A  _getHelpMmUmLfeCut
       3427  _getHelpMmDmLfeCut
       3444  _getHelpDtsMmSave
       3461  _getHelpAudioGroups
       347E  _getHelpAudioSave
       349B  _getHelpDashDisabled
       34B8  _getHelpSdiAudioEmbedder
       34D5  _getHelpExternalAudio
       34F2  _getHelpSetDefaultAudio
       350F  _getHelpDtsInputAudio
       352C  _getHelpDtsSetDefaultAudio
       3549  leds.c:setLedReg
       357D  _initLeds
       3580  _setAllLeds
       358F  _setSDLed
       3596  _setHDLed
       359D  _set3GLed
       35A4  _setErrLed
       35AB  _setVidLed
       35AC  _setAudioLed
       35B9  _setAesLed
       35C6  _setMetaLed
       35CD  _writeLedReg
       35D8  _initPorts
       35F1  _main
       36D8  _rxParamReport
       36F7  _rxOgpTime
       371E  portcli.c:binString
       3751  _cliRWPort
       37A7  _cliAllPorts
       37F5  _cliRWPin
       387A  settings.c:readSW1
       387D  settings.c:readSW2
       3881  settings.c:readAudioGroups
       388E  settings.c:readMmOutMode
       389B  settings.c:readMmUmLfeCut
       38AF  settings.c:readMmDmLfeCut
       38C3  settings.c:readMmInSource
       38D0  settings.c:loadSettingsFromEE
       3AA4  settings.c:saveRoutSettingsToEE
       3B16  settings.c:saveDtsMmSettingsToEE
       3B6A  _initSettings
       3C09  _updateSettings
       3CA1  _saveAllSettings
       3CA2  _isDashboardControlEnabled
       3CA5  _getDipSwitch
       3CA8  _getAudioGroups
       3CAC  _setAudioGroups
       3CB3  _setAudioRoutSave
       3CC2  _getSW2
       3CC4  _getAudioRoutingDeMenuState
       3CCC  _getAudioRoutingDdMenuState
       3CD4  _initDtsBoard
       3D70  _getDtsMmOutMode
       3D74  _setDtsMmOutMode
       3D92  _getDtsMmDeMenuState
       3D9A  _getDtsMmUmLfeCut
       3D9E  _setDtsMmUmLfeCut
       3DBC  _getDtsMmDmLfeCut
       3DC0  _setDtsMmDmLfeCut
       3DDE  _setDtsMmSave
       3DED  _getDtsMmMode
       3DF1  _getDtsMmLatency
       3DF5  _getDtsMmDdMenuState
       3DFD  _getDtsMmInSource
       3E01  _setDtsMmInSource
       3E1F  _getMuxAes1
       3E27  _setMuxAes1
       3E38  _getMuxAes2
       3E40  _setMuxAes2
       3E51  _getMuxAes3
       3E59  _setMuxAes3
       3E6A  _getMuxAes4
       3E72  _setMuxAes4
       3E83  _getMuxAes5
       3E8B  _setMuxAes5
       3E9C  _getMuxAes6
       3EA4  _setMuxAes6
       3EB5  _getMuxAes7
       3EBD  _setMuxAes7
       3ECE  _getMuxAes8
       3ED6  _setMuxAes8
       3EE7  _getDboardIn1
       3EEF  _setDboardIn1
       3F00  _getDboardIn2
       3F08  _setDboardIn2
       3F19  _getDboardIn3
       3F21  _setDboardIn3
       3F32  _getDboardIn4
       3F3A  _setDboardIn4
       3F4B  _updateMuxAudio
       3F9C  _updateDboardInputs
       3FC5  _getDefaultRouting
       3FC9  _setDefaultRoutingVal
       3FCC  _getMmDefaultInputs
       3FD0  _setMmDefaultInputs
       3FD3  _updateMuxAudioRouting
       404A  _updateDboardAudio
       4088  _getSdiStandard
       408D  _setSdiStandard
       40A2  _getSdiFormat
       40A7  _parseSdiFormat
       4163  _setSdiFormat
       417F  _getSdiFormatName
       41B7  _getAudioStatusString
       4322  _getXAudioStatusString
       4487  _setEmbFormat
       44B5  _setExtFormat
       44CC  _getRunStatus
       44D0  _getSdoFormat
       44D5  _getDtsStatus
       44DA  _getDtsModelNo
       44F9  _getDtsSerialNo
       4530  _getDtsHardwareRevString
       4570  _getDtsFirmwareRevString
       45E0  _getDtsAlgorithmRevString
       4650  _setDtsStatus
       466C  _initTaskList
       467B  _wait
       4683  _waitMillis
       4695  _INVERT_DATA
       469D  _INVERT_INT_DATA
       46A2  _MIRROR
       46B3  _displayByteReg
       46EB  _displayWordReg
       4721  _getSoftwareRevString
       473F  _copyVidInfo
       474F  _resetAndInit
       47A1  _resetIfNewLock
       47C6  _serDesReset
       47D0  _set1001Flag
       47E3  _set50Flag
       4808  _aesGroupSelect
       4819  _sdiFormatSelector
       4875  _sendUpmixIputMode
       4881  _resetSerDes
       489A  _serDesConflict
       48ED  _getResetHappened
       48F0  _setResetHappened
       48F3  _resInitSer
       4902  _setupCan
       4922  _initExtObjTable
       492B  extobjcomm.c:getObjectByOid
       495B  extobjcomm.c:sendExternalObj
       49AF  _rxGetExternalObj
       49F6  _initMenuComm
       49FD  _rxGetMenuSetName
       4A6A  _rxGetMenuCount
       4AB4  _rxGetMenuName
       4B3C  _rxGetMenuOids
       4BE5  _rxGetMenuState
       4C57  _sendMenuChangeTrap
       4C72  parcomm.c:sendParamValue
       4CA5  parcomm.c:sendArrayElement
       4CEA  _rxGetNumParams
       4D10  _rxGetParamOids
       4DAB  _rxGetDescriptor
       4E09  _rxGetParamName
       4E74  _rxGetParam
       4EB3  _rxSetParam
       4EFC  _rxSetRelative
       4F47  _rxGetArrayElement
       4F8F  _rxSetArrayElement
       4FEE  _reportToCan
       4FFD  _reportToBroadcast
       500C  _sendParamChangeTrap
       5029  _initParamManager
       503B  _swapParams
       5044  _setEditPermission
       504F  _getEditPermission
       5053  parman.c:checkPermission
       5092  _setPermissionChecker
       50A1  _isParamEditable
       50C4  _isSavePending
       50D2  _getEEbank
       50D7  _defaultParams
       50F5  _defaultParamValue
       5106  _getNumParams
       510B  _getParams
       5110  _getParamByIndex
       5126  _getParamByOid
       5157  _getParamByTag
       5188  _addParamListener
       51A0  _setParamBroadcastHandler
       51A5  parman.c:notifyParamListeners
       51C5  _reportParamValue
       51D7  _reportParamChange
       51E8  _reportParamValueToBroadcast
       5200  _setParamValueAbs
       523D  _setParamElement
       527E  _setParamValueRel
       52B2  _setParamValueInt
       52D9  _displayParam
       5304  _displayParams
       5321  parman.c:getBankAddress
       5330  parman.c:getDataAddress
       5338  parman.c:eeReadUint
       534A  parman.c:readBankSequence
       5351  parman.c:readBankCrc
       535A  parman.c:readBankLength
       5363  parman.c:computeBankCrc
       539B  parman.c:verifyBank
       53B4  parman.c:findLastValidBank
       53D4  parman.c:recordTagChange
       53DE  parman.c:createSaveRecord
       5404  parman.c:computeDataCrc
       543F  parman.c:hasDataChanged
       5482  parman.c:saveParam
       54D2  parman.c:startSaving
       54FD  parman.c:finishSaving
       5550  parman.c:loadFromBank
       55B6  parman.c:loadParams
       55CB  _eeSaveTask
       55FD  _initSnmpMap
       5629  snmpmap.c:useUnused
       562A  _rxGetMibBaseOid
       565E  snmpmap.c:findNamedOid
       567B  snmpmap.c:rxGetSnmpOid
       56FF  _rxGetMibObject
       5720  _rxGetTrapObject
       5741  _initStatusMonitor
       574E  _initStatusBroadcast
       575B  _reportStatus
       579D  _reportStatusToBroadcast
       57DF  _getBoardInfo
       5802  alarmtable.c:isAlarmSettingValid
       5805  alarmtable.c:adjustAlarmSetting
       580D  alarmtable.c:writeAlarmsToString
       5871  alarmtable.c:encodeAlarmTable
       58DE  alarmtable.c:encodeAlarmTablePart
       58FA  extintconst.c:isValueValid
       591D  extintconst.c:adjustValue
       5948  extintconst.c:writeValueToString
       5978  extintconst.c:encodeConstraint
       598E  extintconst.c:encodePart
       59AC  _writeExternalObj
       59DC  intarray.c:getIntArrayIndex
       5A01  intarray.c:getIntArrayElement
       5A1B  intarray.c:getIntArrayElementString
       5A4B  intarray.c:setIntArrayElement
       5A7F  intarray.c:nudgeIntArrayElement
       5ABE  intarray.c:defaultIntArray
       5AE0  intarray.c:encodeIntArray
       5B04  intarray.c:readIntArrayFromBuffer
       5B3B  intarray.c:writeIntArrayToBuffer
       5B5C  intarray.c:readIntArrayElement
       5B7D  intarray.c:writeIntArrayElement
       5B98  intarray.c:setIntArrayRelative
       5BAC  intarray.c:setIntArrayToDefault
       5BB7  intarray.c:getIntArrayToString
       5BCB  intarray.c:getIntArraySize
       5BD8  intchoice.c:findIndexOf
       5BF7  intchoice.c:isValidForIntChoice
       5C17  intchoice.c:adjustIntForChoice
       5C53  intchoice.c:writeChoiceToString
       5C89  intchoice.c:encodeIntChoice
       5CE8  intchoice.c:encodeIntChoicePart
       5D7A  intconstobj.c:writeIntConstraintPart
       5DCA  intparam.c:getIntParamValue
       5DE3  intparam.c:getIntParamValueString
       5E10  intparam.c:setIntParam
       5E26  intparam.c:setIntParamValue
       5E48  intparam.c:nudgeIntParam
       5E83  intparam.c:defaultIntParam
       5E8E  intparam.c:encodeIntParam
       5EB2  intparam.c:readIntParamValue
       5EC7  intparam.c:writeIntParamValue
       5ED7  intparam.c:setIntParamRelative
       5EE3  intparam.c:setIntParamToDefault
       5EEE  intparam.c:getIntParamToString
       5EFA  intparam.c:getIntParamSize
       5EFC  intrange.c:isValidForIntRange
       5F18  intrange.c:adjustIntInRange
       5F64  intrange.c:writeIntToString
       5F78  intrange.c:encodeIntRange
       5FAA  intrange.c:encodeIntRangePart
       5FCF  stringparam.c:getStringParamValue
       6001  stringparam.c:getStringParamValueString
       600A  stringparam.c:setStringParam
       6020  stringparam.c:setStringParamValue
       6042  stringparam.c:defaultStringParam
       605D  stringparam.c:encodeStringParam
       6081  stringparam.c:readStringParamValue
       608F  stringparam.c:writeStringParamValue
       60A0  stringparam.c:setStringParamRelative
       60A1  stringparam.c:setStringParamToDefault
       60AC  stringparam.c:getStringParamToString
       60B8  stringparam.c:getStringParamSize
       60C4  stringarray.c:getStringArrayNumElements
       60D6  stringarray.c:getMaxElementSize
       60DB  stringarray.c:getStringArrayDefaultElementValue
       6112  stringarray.c:getStringArrayIndex
       6136  stringarray.c:getStringArrayElement
       615C  stringarray.c:getStringArrayElementString
       616F  stringarray.c:setStringArrayElement
       61A3  stringarray.c:defaultStringArray
       61D3  stringarray.c:encodeStringArray
       61F7  stringarray.c:readStringArrayFromBuffer
       6263  stringarray.c:writeStringArrayToBuffer
       62A0  stringarray.c:readStringArrayElement
       62D4  stringarray.c:writeStringArrayElement
       6301  stringarray.c:setStringArrayRelative
       6302  stringarray.c:setStringArrayToDefault
       631C  stringarray.c:getStringArrayToString
       633B  stringarray.c:getStringArraySize
       6347  intrangestep.c:getStepsOf
       635D  intrangestep.c:getValueOf
       6374  intrangestep.c:getMaxStepsOf
       638D  intrangestep.c:isValidForIntRange
       63B6  intrangestep.c:adjustIntAsValid
       63EA  intrangestep.c:writeIntToString
       63FE  intrangestep.c:encodeIntRange
       6430  intrangestep.c:encodeIntRangePart
       6455  int32rangestep.c:getStepsOf
       647A  int32rangestep.c:getValueOf
       649F  int32rangestep.c:getMaxStepsOf
       64C6  int32rangestep.c:isValidForIntRange
       651F  int32rangestep.c:adjustIntAsValid
       6564  int32rangestep.c:writeIntToString
       6581  int32rangestep.c:encodeIntRange
       65BA  int32rangestep.c:encodeIntRangePart
       65E1  _getParamName
       65EE  _getParamString
       6601  _readParamValue
       6618  _writeParamValue
       662B  _readParamElement
       6650  _writeParamElement
       6673  _setParamToDefault
       6684  _setParamRelative
       6697  _getParamSize
       66A8  _getParamType
       66B4  _parAccessReadWrite
       66B6  _parAccessReadOnly
       66B8  _writeParamDescriptor
       6728  int32param.c:getInt32ParamValue
       6741  int32param.c:getInt32ParamValueString
       677A  int32param.c:setInt32Param
       6796  int32param.c:setInt32ParamValue
       67C9  int32param.c:nudgeInt32Param
       6820  int32param.c:defaultInt32Param
       6830  int32param.c:encodeInt32Param
       6854  int32param.c:readInt32ParamValue
       6874  int32param.c:writeInt32ParamValue
       688E  int32param.c:setInt32ParamRelative
       689A  int32param.c:setInt32ParamToDefault
       68A5  int32param.c:getInt32ParamToString
       68B1  int32param.c:getInt32ParamSize
       68B3  floatparam.c:getFloatParamValue
       68CC  floatparam.c:getFloatParamValueString
       6910  floatparam.c:setFloatParam
       692C  floatparam.c:setFloatParamValue
       695F  floatparam.c:nudgeFloatParam
       69BA  floatparam.c:defaultFloatParam
       69CA  floatparam.c:encodeFloatParam
       69EE  floatparam.c:readFloatParamValue
       6A0E  floatparam.c:writeFloatParamValue
       6A28  floatparam.c:setFloatParamRelative
       6A3A  floatparam.c:setFloatParamToDefault
       6A45  floatparam.c:getFloatParamToString
       6A57  floatparam.c:getFloatParamSize
       6A59  _getAdcValue
       6A74  _getAdcBin
       6A85  _getAdcLetter
       6A96  _getSlotID
       6A9B  _getRearModuleType
       6A9E  _getOptionCardType
       6AA1  _getBoardType
       6AA4  _getBoardIssue
       6AA7  _getBoardRevision
       6AAA  _writeUint
       6AB4  _readUint
       6ABC  _writeUlong
       6AD3  _readUlong
       6AFE  _writeFloat
       6B0D  _readFloat
       6B20  _initRearModule
       6B29  _getRearModuleName
       6B99  _rxAvail
       6BA2  _canInit
       6C0E  _setCanTaskID
       6C11  candrv.c:enableRxMob
       6C3F  candrv.c:disableRxMob
       6C52  _findRxAddress
       6C66  _canAddRxAddress
       6C8F  _canRemoveRxAddress
       6CA7  _canClearErrors
       6CCE  _canErrorReport
       6D11  _canClearBuffers
       6D1E  _canResetMob
       6D39  _canISR
       6E73  _canTxSpace
       6E8B  _canSetRxHandler
       6E90  candrv.c:getRxHandler
       6E95  candrv.c:startTx
       6EE5  _queueTx
       6F25  _canSend
       6FCF  _clearRxMessage
       6FD8  _getEmptyRxMessage
       6FF7  _getRxMessageOf
       701C  _getRxMessageForAddr
       7039  _clearOldRxMessages
       7057  _receiveFrame
       7188  _canReceive
       71CA  _flagUnusedArguments
       71CC  _flagUnusedArgument
       71CF  _clockInit
       71DC  _timer_isr
       71F7  clock.c:getSubsec
       71FF  clock.c:resetSubsec
       7209  _updateClock
       724A  _setClock
       725F  _getSecond
       7262  _getClock
       7272  _getUpTime
       727F  _getTickCount
       7287  _setTickHandler
       728C  _getSystemTime
       72EF  _getElapsedTime
       7371  _initCliMenu
       737F  _setUploadHandler
       7384  _showCliMenu
       73BB  command.c:showError
       73CA  _showPrompt
       73CE  _processLine
       743C  _getMessageCrc
       7465  _getByteCrc
       747C  _eeprom_isr
       74C9  eeprom.c:_eepromLimit
       74DE  _isEepromReady
       74EC  _startEepromWrite
       751C  _eepromReadByte
       7523  __eepromWriteByte
       752B  _eepromWriteByte
       7539  _eepromRead
       7556  _eepromWrite
       7573  _eepromCompare
       759C  _setLogVerbosity
       75A8  _getLogVerbosity
       75AC  _errlog
       75E0  gearos.c:osIdleTask
       75ED  gearos.c:osGetTask
       7619  _osInit
       763F  _osSetIdleTask
       7644  _osSignal
       765C  _osGetTaskID
       767F  _osRun
       768C  _headroomCounter
       76BB  _getHeadroom
       76C0  hexio.c:parseNibble
       76D1  _parseByte
       76EC  _parseHex
       7726  _setOgpLocalAddr
       772B  _getOgpLocalAddr
       772E  _isOgpLocalAddr
       773D  _setOgpSender
       7742  _ogpInit
       774C  _ogpSendMessage
       776C  _ogpSendReply
       7783  _ogpSendErrorMessage
       7797  _ogpSendTrap
       77A6  _ogpSendRestartTrap
       77AF  _reboot
       77C5  _readFlashBytes
       77EB  _readFlashString
       7820  _copyConstString
       7845  _readSupplierName
       786C  _getSupplierName
       7885  _readHardwareType
       789A  _getHardwareType
       78AB  _readProductType
       78D0  _getProductType
       78E9  _readSerialNumber
       78FE  _getSerialNumber
       7915  _readMibBaseOid
       792A  _getMibBaseOid
       794A  _readProductName
       7966  _getProductName
       797F  _getCardDescriptor
       798F  _isSupportedUpgrade
       79A2  _setBaseProductInfo
       79E5  putchar.c:ogpPutc
       7A28  _putchar$device_specific$
       7A31  _debugMsgHandler
       7A32  _cmdMsgHandler
       7A4D  _initRxMsgProc
       7A5B  _getRxMessageCount
       7A5E  _rxMsgProc
       7AAD  _initStackCheck
       7AC4  _runStackCheck
       7AED  _getStackMargin
       7B02  _strtrim
       7B36  _strparse
       7BAE  _strequal
       7BC1  timers.c:updateTaskTimers
       7BED  _resetTaskTimer
       7C0A  timers.c:updateOneShots
       7C3D  _updateTimers
       7C40  _initTaskTimers
       7C72  _startOneShot
       7CA3  _spinDelay
       7CB2  _hasAlteraProgStart
       7CB5  _sendUpgradeWait
       7CD1  upgrade.c:isCompatibleProduct
       7CE9  _startUpgrade
       7D77  _upgradePage
       7DED  _verifyUpgrade
       7E40  _rebootApp
       7E62  _wdgDisable
       7E69  _wdgEnable
       7E71  _wdgPing
       7E73  _asMain
       7E76  _asInit
       7EEF  _asProgramStart
       7F10  _asProgramDone
       7F61  _asProg
       80B0  _asIsEraseComplete
       80D7  _asBulkErase
       810E  _asVerify
       81CB  _asProgramByteLsb
       8201  _asProgramByteMsb
       8219  _asReadByteLsb
       825C  _asReadByteMsb
       826E  _asLsbToMsb
       8297  _atmelReadPin
       82DB  _atmelWrite
       82F9  _atmelIOPortInit
       83A5  __cprint
       88A9  _memcpy
       88B7  _strcmp
       88C4  _strlen
       88D0  push_arg4
       88D2  push_arg2
       88D5  asr16
       88DC  asr32
       88E8  mod16s
       88EC  div16s
       8906  mod16u
       8908  div16u
       8909  xdiv16u
       8922  div32u
       8924  mod32u
       8928  div32s
       892A  mod32s
       8956  long_div_prolog
       8969  long_div_epilog
       8979  tst_R16_R19
       897E  tst_R24_R27
       8983  neg_R24_R27
       898C  mod8u
       898E  div8u
       898F  xdiv8u
       89A4  elpm32
       89B8  empy16s
       89C8  empy32s
       89C8  empy32u
       89FC  pop_xgset003C
       8A01  pop_xgset00FC
       8A08  pop_xgset30FC
       8A11  pop_xgsetF0FC
       8A1C  push_xgsetF0FC
       8A1E  push_xgset30FC
       8A20  push_xgset00FC
       8A22  push_xgset003C
       8A27  push_xgset300C
       8A2C  pop_xgset300C
       8A31  push_xgsetF000
       8A36  pop_xgsetF000
       8A3B  push_xgsetF00C
       8A42  pop_xgsetF00C
       8A49  push_xgset303C
       8A50  pop_xgset303C
       8A57  push_xgsetF03C
       8A60  pop_xgsetF03C
       8A69  xicall
       8A72  xicallx
       8A7B  neg32
       8A84  long_prolog
       8A92  long_epilog
       8A9D  tstzero1
       8AA3  tstzero2
       8AA9  lpm32
       8ABD  lsl16
       8AC4  lsl32
       8AD0  lsl8
       8AD6  lsr16
       8ADD  lsr32
       8AE9  lsr8
       8AEF  mpy16s
       8B03  asgncblk
       8B1C  fpsub
       8B1E  fpadd
       8B1F  fpadd_alt
       8B84  fpadd1
       8B8E  fpadd2
       8B99  fpsub1
       8BA3  uint2fp
       8BA5  int2fp
       8BAE  ulong2fp
       8BB0  long2fp
       8BC3  fpdiv1
       8BCC  fpdiv2
       8BD6  fpdiv1x
       8BE2  fpdiv2x
       8C73  fpmul
       8CBA  fpmul1
       8CC4  unpacks
       8CCC  tstR16_R19
       8CD4  unpacku
       8CE9  normalize_and_pack
       8D17  pack
       8D21  fpneg
       8D28  fpneg2
       8D2E  saveR8toR25
       8D3D  restoreR8toR25
       8D4C  fpcmp
       8D59  fpcmp1
       8D64  fpcmp2
       8D70  _cmemcpyx
       8D7C  _cstrcat
       8D8A  _cstrcmp
       8D99  _cstrcpy
       8DA3  _cstrlen
       8DB0  _cstrncpy
       8DC4  _cprintf
       8DE3  __csdepi
       8DED  _csprintf
       8E18  _atoi
       8E6F  _ftoa
       9035  _itoa
       90BC  _ltoa
       9190  _ultoa
       9213  _utoa
       926C  _isdigit
       927A  _islower
       9288  _isprint
       9296  _isspace
       92A4  _toupper
       92BB  __FormatFP_1
       980A  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0242 =    578. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  __data_start
       0100  apptask.c:aud1
       0104  apptask.c:aud2
       0108  apptask.c:aud3
       010C  apptask.c:aud4
       0110  apptask.c:embAudFmt
       0114  apptask.c:extAudFmt
       0115  apptask.c:loopAfterReset
       0116  apptask.c:appTaskID
       0117  apptask.c:runCtrl
       0118  dtsserial.c:spi_tx_len
       0119  _helpAudioGroups
       011D  _helpAudioSave
       0125  _helpSdiAudioEmbedder
       012F  _helpExternalAudio
       0131  _helpSetDefaultAudio
       0139  _helpDashDisabled
       013D  _helpMmInSource
       0145  _helpMmOutputMode
       014D  _helpMmUmLfeCut
       0151  _helpMmDmLfeCut
       0155  _helpDtsMmSave
       0163  _helpDtsInputAudio
       016B  _helpDtsSetDefaultAudio
       0173  leds.c:ledReg1
       0174  leds.c:ledReg2
       0175  _outport
       0183  _inport
       0191  _portdir
       019F  settings.c:dashboardEnabled
       01A0  settings.c:dipsEnabled
       01A1  settings.c:settingsInit
       01A2  settings.c:dipSwitch
       01A3  settings.c:dipSwitch2
       01A4  settings.c:audioGroups
       01A5  settings.c:muxAes1
       01A7  settings.c:muxAes2
       01A9  settings.c:muxAes3
       01AB  settings.c:muxAes4
       01AD  settings.c:muxAes5
       01AF  settings.c:muxAes6
       01B1  settings.c:muxAes7
       01B3  settings.c:muxAes8
       01B5  settings.c:muxAes1User
       01B7  settings.c:muxAes2User
       01B9  settings.c:muxAes3User
       01BB  settings.c:muxAes4User
       01BD  settings.c:muxAes5User
       01BF  settings.c:muxAes6User
       01C1  settings.c:muxAes7User
       01C3  settings.c:muxAes8User
       01C5  settings.c:defaultRoutingButton
       01C6  settings.c:dboardDefaultInputs
       01C7  settings.c:dboardIn1
       01C9  settings.c:dboardIn2
       01CB  settings.c:dboardIn3
       01CD  settings.c:dboardIn4
       01CF  settings.c:dboardIn1User
       01D1  settings.c:dboardIn2User
       01D3  settings.c:dboardIn3User
       01D5  settings.c:dboardIn4User
       01D7  settings.c:audioRoutingMenuState
       01D8  settings.c:dtsMmOutMode
       01D9  settings.c:dtsMmUmLfeCut
       01DA  settings.c:dtsMmDmLfeCut
       01DB  settings.c:dtsMmMode
       01DC  settings.c:dtsMmLatency
       01DD  settings.c:dtsMmInSource
       01DE  settings.c:dtsMmMenuState
       01DF  sigstat.c:sdiFormat
       01E1  sigstat.c:sdiStandard
       01E3  sigstat.c:sdiStatus
       01E5  sigstat.c:embFormat
       01E7  sigstat.c:embAudioFormat
       01EB  sigstat.c:embAudioGroups
       01EC  sigstat.c:extAudioFormat
       01ED  sigstat.c:extAudioPairs
       01EE  sigstat.c:dtsStatus
       01F0  sigstat.c:dtsModelNo
       01F2  sigstat.c:dtsSerialNo
       01F6  sigstat.c:dtsHardRevMaj
       01F7  sigstat.c:dtsHardRevMin
       01F8  sigstat.c:dtsFirmRevMaj
       01F9  sigstat.c:dtsFirmRevMin
       01FA  sigstat.c:dtsFirmRevRel
       01FB  sigstat.c:dtsAlgRevMaj
       01FC  sigstat.c:dtsAlgRevMin
       01FD  sigstat.c:dtsAlgRevRel
       01FE  sigstat.c:runStatus
       01FF  sigstat.c:sdoFormat
       0201  _osTaskList
       0210  _osTimers
       0225  wbsutils.c:goInReset
       0226  wbsutils.c:wentInReset
       0227  wbsutils.c:resetHappened
       0228  extobjcomm.c:objects
       022A  extobjcomm.c:numObjects
       022C  menucomm.c:menuGroups
       022E  menucomm.c:numGroups
       022F  parman.c:params
       0231  parman.c:numParams
       0233  parman.c:editPermission
       0234  parman.c:numListeners
       0235  parman.c:tagChanged
       0236  parman.c:ticksSinceChange
       0237  parman.c:savingNow
       0238  parman.c:currBank
       0239  parman.c:saveBank
       023A  parman.c:bankSeq
       023C  parman.c:saveIndex
       023E  parman.c:saveOffset
       0240  parman.c:saveCrc
       0242  parman.c:isEditPermitted
       0244  parman.c:tick
       0245  snmpmap.c:mibOids
       0247  snmpmap.c:mibCount
       0249  snmpmap.c:trapOids
       024B  snmpmap.c:trapCount
       024D  statmon.c:params
       024F  statmon.c:numPars
       0250  statmon.c:broadcastParams
       0252  statmon.c:numBroadcastPars
       0253  statmon.c:tick
       0255  statmon.c:broadcastTick
       0257  board.c:m_rearMoudleId
       0259  board.c:m_rmLength_i
       025B  candrv.c:rxrp
       025C  candrv.c:rxwp
       025D  candrv.c:txrp
       025E  candrv.c:txwp
       025F  candrv.c:rxAddr
       0263  candrv.c:txmob
       0264  candrv.c:txState
       0265  candrv.c:rxHandler
       0267  candrv.c:canTaskID
       0268  candrv.c:ackErrSinceTx
       0269  clock.c:bootTime
       026D  clock.c:secSinceBoot
       0271  clock.c:subsec
       0273  clock.c:tickCount
       0275  clock.c:sectick
       0276  clock.c:tickFunc
       0278  clock.c:prevTick
       027A  command.c:menu
       027C  command.c:menuSize
       027D  command.c:uploadHandler
       027F  eeprom.c:asyncSource
       0281  eeprom.c:asyncDest
       0283  eeprom.c:asyncCount
       0285  errlog.c:verbosity
       0286  errlog.c:vlabel
       028E  gearos.c:taskmax
       028F  gearos.c:tasks
       0291  gearos.c:idletask
       0293  headroom.c:headroom
       0295  headroom.c:count
       0297  headroom.c:prev
       0298  ogp.c:sender
       029A  ogp.c:localAddr
       029B  product.c:supplierName
       029D  product.c:productType
       029F  product.c:cardDescriptor
       02A1  product.c:mibBaseOid
       02A3  product.c:upgradesAllowed
       02A4  product.c:ptabOk
       02A5  putchar.c:count
       02A6  rxmsgproc.c:dispatchTable
       02A8  rxmsgproc.c:numHandlers
       02A9  rxmsgproc.c:msgCount
       02AA  timers.c:numTimers
       02AB  timers.c:taskTimers
       02AD  timers.c:oneShots
       02AF  upgrade.c:alteraProgStart
       02B0  upgrade.c:alteraProgComplete
       02B1  upgrade.c:alteraEraseStart
       02B2  upgrade.c:alteraEraseComplete
       02B3  upgrade.c:alteraProgReady
       02B4  upgrade.c:pageVerified
       02B5  upgrade.c:alteraProgVerified
       0342  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0342   0AEF =   2799. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0342  __bss_start
       0342  apptask.c:signalReg
       0343  apptask.c:desResetStatus
       0344  apptask.c:serResetStatus
       0345  dtsserial.c:spi_data
       0445  wbsutils.c:desLock
       0447  wbsutils.c:serLock
       0449  wbsutils.c:serReg
       044B  wbsutils.c:desReg
       044D  parman.c:saveBuffer
       054D  parman.c:broadcastHandler
       054F  parman.c:listeners
       0557  candrv.c:rxMessage
       0881  candrv.c:canErrors
       0893  candrv.c:txbuff
       0BD3  candrv.c:rxbuff
       0DA7  product.c:ptabHeader
       0DB7  putchar.c:msgbuf
       0E31  __bss_end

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

