NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                        func_lit   0094   01CC =    460. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0094  __func_lit_start
       0260  __func_lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             lit   0260   2AC7 =  10951. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0260  __lit_start
       026F  _menuItems
       04A4  _selector
       04A7  _maxDevice
       04A8  _productOids
       04B2  _statusOids
       04D2  _dtsInfoOids
       04DC  _statusMenu
       04F1  dbmenus.c:audioRoutingDeOids
       052B  dbmenus.c:audioRoutingDdOids
       0577  dbmenus.c:dtsMmSettingsDeOids
       05AB  dbmenus.c:dtsMmSettingsDdOids
       05F9  _configMenu
       0615  dbmenus.c:cardMenu
       0673  dbparams.c:fullNameStringParam
       067C  _productFullNameParam
       068A  dbparams.c:websiteStringParam
       0693  _supportWebsiteParam
       06A1  dbparams.c:formatStringParam
       06AA  _sdiFormatParam
       06B8  dbparams.c:eAudioStringParam
       06C1  _eAudioStatusParam
       06CF  dbparams.c:xAudioStringParam
       06D8  _xAudioStatusParam
       06E6  _stdAlarms
       06FA  dbparams.c:stdAlarmTable
       0700  _sdiStandardIntParam
       0708  _sdiStandardParam
       0716  dbparams.c:audioGroupValues
       0726  dbparams.c:audioGroupChoice
       072C  dbparams.c:audioGroupIntParam
       0734  _audioGroupParam
       0742  dbparams.c:saveValues
       074A  dbparams.c:saveChoice
       0750  dbparams.c:audioRoutSaveIntParam
       0758  _audioRoutSaveParam
       0766  dbparams.c:helpAudioGroupsStringParam
       076F  _helpAudioGroupsParam
       077D  dbparams.c:helpDashDisabledStringParam
       0786  _helpDashDisabledParam
       0794  dbparams.c:helpAudioSaveStringParam
       079D  _helpAudioSaveParam
       07AB  dbparams.c:muxAes1Values
       082B  dbparams.c:muxAes1Choice
       0831  dbparams.c:extMuxAes1Choice
       0837  _muxAes1ChoiceObj
       083F  dbparams.c:muxAes1IntParam
       084A  _muxAes1Param
       0858  _muxAes1AltParam
       0866  dbparams.c:muxAes2IntParam
       0871  _muxAes2Param
       087F  _muxAes2AltParam
       088D  dbparams.c:muxAes3IntParam
       0898  _muxAes3Param
       08A6  _muxAes3AltParam
       08B4  dbparams.c:muxAes4IntParam
       08BF  _muxAes4Param
       08CD  _muxAes4AltParam
       08DB  dbparams.c:muxAes5IntParam
       08E6  _muxAes5Param
       08F4  _muxAes5AltParam
       0902  dbparams.c:muxAes6IntParam
       090D  _muxAes6Param
       091B  _muxAes6AltParam
       0929  dbparams.c:muxAes7IntParam
       0934  _muxAes7Param
       0942  _muxAes7AltParam
       0950  dbparams.c:muxAes8IntParam
       095B  _muxAes8Param
       0969  _muxAes8AltParam
       0977  dbparams.c:defaultValues
       097F  dbparams.c:customValues
       0987  dbparams.c:defaultChoice
       098D  dbparams.c:customChoice
       0993  dbparams.c:defaultRoutingIntParam
       099B  dbparams.c:customRoutingIntParam
       09A3  _defaultRoutingParam
       09B1  _customRoutingParam
       09BF  dbparams.c:embChanLineStringParam
       09C8  dbparams.c:embChanLineAltStringParam
       09D1  _embChanLineParam
       09DF  _embChanLineAltParam
       09ED  dbparams.c:lrLabelStringParam
       09F8  _lrLabelParam
       0A06  dbparams.c:sep1StringParam
       0A0F  _separatorParam1
       0A1D  dbparams.c:hidStringParam
       0A26  _hiddenParam
       0A34  dbparams.c:inputHeaderStringParam
       0A3D  _inputHeaderParam
       0A4B  dbparams.c:outputHeaderStringParam
       0A54  _outputHeaderParam
       0A62  dbparams.c:wbsLogoStringParam
       0A6B  _wbsLogoParam
       0A79  dbparams.c:setPageStringParam
       0A82  _setPageParam
       0A90  _dtsAlarms
       0AA8  dbparams.c:dtsAlarmTable
       0AAE  _dtsStatusIntParam
       0AB6  _dtsStatusParam
       0AC4  dbparams.c:dtsModelNoStringParam
       0ACD  _dtsModelNoParam
       0ADB  dbparams.c:dtsSerialNoInt32Param
       0AE5  _dtsSerialNoParam
       0AF3  dbparams.c:dtsHardwareRevStringParam
       0AFC  _dtsHardwareRevParam
       0B0A  dbparams.c:dtsFirmwareRevStringParam
       0B13  _dtsFirmwareRevParam
       0B21  dbparams.c:dtsAlgorithmRevStringParam
       0B2A  _dtsAlgorithmRevParam
       0B38  dbparams.c:dtsMmOutModeValues
       0B40  dbparams.c:dtsMmOutModeChoice
       0B46  dbparams.c:dtsMmOutModeIntParam
       0B4E  _dtsMmOutModeParam
       0B5C  dbparams.c:dtsMmUmLfeCutValues
       0B74  dbparams.c:dtsMmUmLfeCutChoice
       0B7A  dbparams.c:dtsMmUmLfeCutIntParam
       0B82  _dtsMmUmLfeCutParam
       0B90  dbparams.c:dtsMmDmLfeCutValues
       0BA8  dbparams.c:dtsMmDmLfeCutChoice
       0BAE  dbparams.c:dtsMmDmLfeCutIntParam
       0BB6  _dtsMmDmLfeCutParam
       0BC4  dbparams.c:dtsMmSaveIntParam
       0BCC  _dtsMmSaveParam
       0BDA  dbparams.c:helpMmOutputModeStringParam
       0BE3  _helpMmOutputModeParam
       0BF1  dbparams.c:helpMmUmLfeCutStringParam
       0BFA  _helpMmUmLfeCutParam
       0C08  dbparams.c:helpMmDmLfeCutStringParam
       0C11  _helpMmDmLfeCutParam
       0C1F  dbparams.c:helpDtsMmSaveStringParam
       0C28  _helpDtsMmSaveParam
       0C36  dbparams.c:dtsMmInSourceValues
       0C3E  dbparams.c:dtsMmInSourceChoice
       0C44  dbparams.c:dtsMmInSourceIntParam
       0C4C  _dtsMmInSourceParam
       0C5A  dbparams.c:helpMmInSourceStringParam
       0C63  _helpMmInSourceParam
       0C71  dbparams.c:dboardIn1Values
       0CD1  dbparams.c:dboardIn1Choice
       0CD7  dbparams.c:extDboardIn1Choice
       0CDD  _dboardIn1ChoiceObj
       0CE5  dbparams.c:dboardIn1IntParam
       0CF0  _dboardIn1Param
       0CFE  _dboardIn1AltParam
       0D0C  dbparams.c:dboardIn2IntParam
       0D17  _dboardIn2Param
       0D25  _dboardIn2AltParam
       0D33  dbparams.c:dboardIn3IntParam
       0D3E  _dboardIn3Param
       0D4C  _dboardIn3AltParam
       0D5A  dbparams.c:dboardIn4IntParam
       0D65  _dboardIn4Param
       0D73  _dboardIn4AltParam
       0D81  dbparams.c:dboardDefaultInputIntParam
       0D89  dbparams.c:dboardCustomInputIntParam
       0D91  _dboardDefaultInputParam
       0D9F  _dboardCustomInputParam
       0DAD  dbparams.c:dtsInAudioStringParam
       0DB6  dbparams.c:dtsInAudioAltStringParam
       0DBF  _dtsInAudioParam
       0DCD  _dtsInAudioAltParam
       0DDB  dbparams.c:helpSdiAudioEmbedderStringParam
       0DE4  _helpSdiAudioEmbedderParam
       0DF2  dbparams.c:helpSetDefaultAudioStringParam
       0DFB  _helpSetDefaultAudioParam
       0E09  dbparams.c:helpDtsInputAudioStringParam
       0E12  _helpDtsInputAudioParam
       0E20  dbparams.c:helpDtsSetDefaultAudioStringParam
       0E29  _helpDtsSetDefaultAudioParam
       0E37  dbparams.c:helpExternalAudioStringParam
       0E40  _helpExternalAudioParam
       0E4E  dbparams.c:dtsMmOutLimiterValues
       0E56  dbparams.c:dtsMmOutLimiterChoice
       0E5C  dbparams.c:dtsMmOutLimiterIntParam
       0E64  _dtsMmOutLimiterParam
       0E72  _dbParams00
       0EE8  _dbParams01
       0F5E  _dbParams10
       0FD4  _dbParams11
       104A  _dbObjects
       2091  main.c:monParams
       2198  _formatTable
       21E3  _audioTable
       23B2  test.c:helpPageStringParam
       23BB  _helpPageParam
       23CF  _msgHandlers
       247D  _productStringParam
       2486  _productParam
       2494  _supplierStringParam
       249D  _supplierParam
       24AB  _sernumStringParam
       24B4  _sernumParam
       24C2  _boardStringParam
       24CB  _boardRevParam
       24D9  _optionCardIntParam
       24E1  _optionCardParam
       24EF  _rearModuleStringParam
       24F8  _rearModuleParam
       2506  _softwareStringParam
       250F  _softwareParam
       251D  _currentIntParam
       2525  _currentParam
       2533  _voltageIntParam
       253B  _voltageParam
       2549  _ramIntParam
       2551  _ramParam
       255F  _headroomIntParam
       2567  _headroomParam
       2575  _eebankIntParam
       257D  _eebankParam
       258B  _lockValues
       2593  _lockChoice
       2599  _lockIntParam
       25A1  _cardLockParam
       25AF  _verbValues
       25BF  _verbChoice
       25C5  _verbIntParam
       25CD  _verbosityParam
       26CD  _alarmTableType
       26DE  _extIntConstraintType
       26EC  _intArrayType
       2703  _intChoiceType
       2719  _intConstraintObjectType
       271D  _intParamType
       2734  _intRangeType
       2742  _stringParamType
       2756  _stringArrayType
       2770  _intRangeStepType
       277E  _int32RangeStepType
       278D  _int32ParamType
       27A6  _floatParamType
       284C  _crcTable
       2C0E  __ctype
       2D27  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   2D27   0249 =    585. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       2D27  __idata_start
       2F70  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   2F70   102B8 =  66232. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       17B8  __start
       17B8  __text_start
       17D8  _exit
       17D9  _initAppTask
       17E0  _signalAppTask
       17E5  _setRunControl
       17E8  _runAppTask
       17EF  apptask.c:appInit
       17F0  _configureAudioDemux
       1830  apptask.c:readExternalAudioStatus
       1832  apptask.c:hdAudioPairDetect
       1844  apptask.c:getEmbeddedAudioInfo
       1881  apptask.c:getExternalAudioInfo
       18B5  apptask.c:updateHardwareState
       18BF  apptask.c:updateStatusParams
       18C0  apptask.c:updateLeds
       192D  _getExtPairLock
       1944  _dboardIncompatible
       19BF  _appTask
       1BBF  altera.c:alteraRWRegByte
       1BD8  _alteraSwapSignalReg
       1C21  _alteraSwapFullReg
       1C74  _alteraInitRegIO
       1C7D  _isAlteraReady
       1C80  _enableAltera
       1C83  _disableAltera
       1C86  _resetAltera
       1C91  altspi.c:alteraRWByte
       1CAA  altspi.c:alteraReadWrite
       1CBA  _alteraRead
       1CC2  _alteraWrite
       1CCD  _alteraInitSpi
       1CD4  _getSupplyVoltage
       1CD7  _getCardCurrent
       1CDA  _getRearModuleId
       1CEA  _showVersion
       1D18  cli.c:adcToBin
       1D2A  cli.c:showAdc
       1D4A  cli.c:displayAltReg
       1D79  cli.c:cmdAltRead
       1DAC  cli.c:cmdAltWrite
       1E12  cli.c:cmdAltDump
       1E1F  cli.c:displayDesReg
       1E58  cli.c:cmdDesRead
       1E81  cli.c:cmdDesWrite
       1EEE  cli.c:cmdDesDump
       1F34  cli.c:cmdDesVid
       1F42  cli.c:displaySerReg
       1F7B  cli.c:cmdSerRead
       1FA4  cli.c:cmdSerWrite
       2011  cli.c:cmdSerDump
       2082  cli.c:cmdSerVid
       2090  cli.c:displayAesReg
       20C6  cli.c:cmdAesRead
       20F3  cli.c:cmdAesWrite
       215E  cli.c:cmdAesDump
       2170  cli.c:cmdAes1Read
       217D  cli.c:cmdAes1Write
       218A  cli.c:cmdAes1Dump
       2197  cli.c:cmdAes2Read
       21A4  cli.c:cmdAes2Write
       21B1  cli.c:cmdAes2Dump
       21BE  cli.c:appRun
       21CB  cli.c:appPause
       21D8  cli.c:appLoop
       21E5  _initCli
       21EB  cli.c:cmdRstSer
       21FB  cs8416.c:aesWriteByte
       220B  cs8416.c:aesReadByte
       2227  _cs8416Write
       2254  _cs8416Read
       2296  _cs8416Enable
       2298  _cs8416Disable
       229A  _cs8416Reset
       22B1  _cs8416Init
       22DA  _initMenus
       22E0  dbparams.c:getSdiStandardAlarm
       22E9  _getLrLabel
       2304  _initParams
       235F  _setDefaultRouting
       245B  _setDboardDefaultInput
       250F  _wait2
       2517  _initDtsSpi
       251B  _isDtsSpiReady
       2521  dtsserial.c:Bytes_to_Integer
       2580  dtsserial.c:Bytes_to_Float
       2594  _spi_selectChip
       267A  _spi_selectChip_fast
       2694  _spi_unselectChip
       26D3  _spi_unselectChip_fast
       26E2  _spi_write
       28B0  _spi_write_fast
       2957  _spi_read
       2AAD  _spi_read_fast
       2B2E  _spi_drv_writebytes
       2B4C  _spi_drv_readbytes
       2B6D  dtsserial.c:Master_Transfer
       2BAA  _CalcCheckSum
       2BF2  _Build_Master_write_message
       2C40  _Get_ModelNumber
       2C63  _Get_SerialNumber
       2C88  _Get_HardwareREV
       2CAB  _Get_FirmwareREV
       2CD0  _Get_DTSAlgorithmREV
       2CF5  _Set_OutputMode
       2D13  _Get_OutputMode
       2D39  _Set_LfeMode
       2D5F  _Get_LfeMode
       2D84  _Set_MMR_UM_OutputLFECutoff
       2DFC  _Set_MMR_DM_OutputLFECutoff
       2E74  _Set_InputSource
       2E9A  _Get_MMR_Mode
       2EC0  _Set_NLC_Preset
       2EE6  _Set_NLC_OutMode
       2F0C  _Get_NLC_TargetLevel
       2F4A  _Set_NLC_TargetLevel
       2FBD  _Get_NLC_Preset
       2FE0  _Get_NLC_OutMode
       3003  _Set_EnableFinalLimitter
       3019  _Get_NLC_InShortAvg
       303F  _Get_NLC_InTruePeak
       3065  _Get_NLC_OutShortAvg
       308B  _Get_NLC_OutTruePeak
       30B1  _Get_NLC_OutCorrection
       30D7  _Get_NLC_OutCompression
       30FD  _Set_OutputLimiter
       311F  _Set_MM_EnableMultiFinalLimiter
       3135  _NLC_GetUserPresetParams
       3225  gspi.c:gspiSelect
       322D  gspi.c:gspiWriteByte
       3246  gspi.c:gspiWriteWord
       3254  gspi.c:gspiReadByte
       3262  gspi.c:gspiReadWord
       3272  _gspiWrite
       3283  _gspiRead
       3296  _gs2962Write
       32A4  _gs2962Read
       32AE  _gs2962Init
       32B4  _gs2962Set3GLevel
       3329  _gs2970Write
       3337  _gs2970Read
       3341  _gs2970Init
       3347  gs2970.c:isSdiFormat
       3358  _gs2970ReadVidInfo
       3407  _gs2970SetPayloadID
       3442  _gs2970ReadHDAudioDetect
       344A  _gs2970ReadSDAudioDetect
       3458  _getHelpMmInSource
       3475  _getHelpMmOutputMode
       3492  _getHelpMmUmLfeCut
       34AF  _getHelpMmDmLfeCut
       34CC  _getHelpDtsMmSave
       34E9  _getHelpAudioGroups
       3506  _getHelpAudioSave
       3523  _getHelpDashDisabled
       3540  _getHelpSdiAudioEmbedder
       355D  _getHelpExternalAudio
       357A  _getHelpSetDefaultAudio
       3597  _getHelpDtsInputAudio
       35B4  _getHelpDtsSetDefaultAudio
       35D1  leds.c:setLedReg
       3605  _initLeds
       3608  _setAllLeds
       3617  _setSDLed
       361E  _setHDLed
       3625  _set3GLed
       362C  _setErrLed
       3633  _setVidLed
       3634  _setAudioLed
       3641  _setAesLed
       364E  _setMetaLed
       3655  _writeLedReg
       3660  _initPorts
       3679  _main
       372B  _rxParamReport
       374A  _rxOgpTime
       3771  portcli.c:binString
       37A4  _cliRWPort
       37FA  _cliAllPorts
       3848  _cliRWPin
       38CD  settings.c:readSW1
       38D0  settings.c:readSW2
       38D4  settings.c:readAudioGroups
       38E1  settings.c:readMmOutMode
       38EE  settings.c:readMmUmLfeCut
       3902  settings.c:readMmDmLfeCut
       3916  settings.c:readMmInSource
       3923  settings.c:loadUserSettingsFromEE
       3AAD  settings.c:loadSettingsFromEE
       3B2F  settings.c:saveRoutSettingsToEE
       3BA1  settings.c:saveDtsMmSettingsToEE
       3BFB  _initSettings
       3C9B  _updateSettings
       3D33  _saveAllSettings
       3D34  _isDashboardControlEnabled
       3D37  _getDipSwitch
       3D3A  _getAudioGroups
       3D3E  _setAudioGroups
       3D45  _setAudioRoutSave
       3D54  _getSW2
       3D56  _getAudioRoutingDeMenuState
       3D5E  _getAudioRoutingDdMenuState
       3D66  _initDtsBoard
       3DFE  _getDtsMmOutMode
       3E02  _setDtsMmOutMode
       3E20  _getDtsMmDeMenuState
       3E28  _getDtsMmUmLfeCut
       3E2C  _setDtsMmUmLfeCut
       3E4A  _getDtsMmDmLfeCut
       3E4E  _setDtsMmDmLfeCut
       3E6C  _setDtsMmSave
       3E7B  _getDtsMmMode
       3E7F  _getDtsMmLatency
       3E83  _getDtsMmDdMenuState
       3E8B  _getDtsMmInSource
       3E8F  _setDtsMmInSource
       3EAD  _getMuxAes1
       3EB5  _setMuxAes1
       3EC6  _getMuxAes2
       3ECE  _setMuxAes2
       3EDF  _getMuxAes3
       3EE7  _setMuxAes3
       3EF8  _getMuxAes4
       3F00  _setMuxAes4
       3F11  _getMuxAes5
       3F19  _setMuxAes5
       3F2A  _getMuxAes6
       3F32  _setMuxAes6
       3F43  _getMuxAes7
       3F4B  _setMuxAes7
       3F5C  _getMuxAes8
       3F64  _setMuxAes8
       3F75  _getDboardIn1
       3F7D  _setDboardIn1
       3F8E  _getDboardIn2
       3F96  _setDboardIn2
       3FA7  _getDboardIn3
       3FAF  _setDboardIn3
       3FC0  _getDboardIn4
       3FC8  _setDboardIn4
       3FD9  _updateMuxAudio
       402A  _updateDboardInputs
       4053  _getDefaultRouting
       4057  _setDefaultRoutingVal
       405A  _getMmDefaultInputs
       405E  _setMmDefaultInputs
       4061  _updateMuxAudioRouting
       40D8  _updateDboardAudio
       4116  _getDtsMmOutLimiter
       411A  _setDtsMmOutLimiter
       412B  _getSdiStandard
       4130  _setSdiStandard
       4145  _getSdiFormat
       414A  _parseSdiFormat
       4206  _setSdiFormat
       4222  _getSdiFormatName
       425A  _getAudioStatusString
       43C5  _getXAudioStatusString
       452A  _setEmbFormat
       4558  _setExtFormat
       456F  _getRunStatus
       4573  _getSdoFormat
       4578  _getDtsStatus
       457D  _getDtsModelNo
       45B3  _getDtsSerialNo
       45E6  _getDtsHardwareRevString
       4626  _getDtsFirmwareRevString
       4696  _getDtsAlgorithmRevString
       4706  _setDtsStatus
       4726  _initTaskList
       4735  _wait
       473D  _waitMillis
       474F  _INVERT_DATA
       4757  _INVERT_INT_DATA
       475C  _MIRROR
       476D  _displayByteReg
       47A5  _displayWordReg
       47DB  _getSoftwareRevString
       47F7  _copyVidInfo
       4807  _resetAndInit
       4853  _resetIfNewLock
       4878  _serDesReset
       4882  _set1001Flag
       4895  _set50Flag
       48BA  _aesGroupSelect
       48CB  _sdiFormatSelector
       4927  _sendUpmixIputMode
       4933  _resetSerDes
       494C  _serDesConflict
       499F  _getResetHappened
       49A2  _setResetHappened
       49A5  _resInitSer
       49B4  _setupCan
       49D4  _initExtObjTable
       49DD  extobjcomm.c:getObjectByOid
       4A0D  extobjcomm.c:sendExternalObj
       4A61  _rxGetExternalObj
       4AA8  _initMenuComm
       4AAF  _rxGetMenuSetName
       4B1C  _rxGetMenuCount
       4B66  _rxGetMenuName
       4BEE  _rxGetMenuOids
       4C97  _rxGetMenuState
       4D09  _sendMenuChangeTrap
       4D24  parcomm.c:sendParamValue
       4D57  parcomm.c:sendArrayElement
       4D9C  _rxGetNumParams
       4DC2  _rxGetParamOids
       4E5D  _rxGetDescriptor
       4EBB  _rxGetParamName
       4F26  _rxGetParam
       4F65  _rxSetParam
       4FAE  _rxSetRelative
       4FF9  _rxGetArrayElement
       5041  _rxSetArrayElement
       50A0  _reportToCan
       50AF  _reportToBroadcast
       50BE  _sendParamChangeTrap
       50DB  _initParamManager
       50ED  _swapParams
       50F6  _setEditPermission
       5101  _getEditPermission
       5105  parman.c:checkPermission
       5144  _setPermissionChecker
       5153  _isParamEditable
       5176  _isSavePending
       5184  _getEEbank
       5189  _defaultParams
       51A7  _defaultParamValue
       51B8  _getNumParams
       51BD  _getParams
       51C2  _getParamByIndex
       51D8  _getParamByOid
       5209  _getParamByTag
       523A  _addParamListener
       5252  _setParamBroadcastHandler
       5257  parman.c:notifyParamListeners
       5277  _reportParamValue
       5289  _reportParamChange
       529A  _reportParamValueToBroadcast
       52B2  _setParamValueAbs
       52EF  _setParamElement
       5330  _setParamValueRel
       5364  _setParamValueInt
       538B  _displayParam
       53B6  _displayParams
       53D3  parman.c:getBankAddress
       53E2  parman.c:getDataAddress
       53EA  parman.c:eeReadUint
       53FC  parman.c:readBankSequence
       5403  parman.c:readBankCrc
       540C  parman.c:readBankLength
       5415  parman.c:computeBankCrc
       544D  parman.c:verifyBank
       5466  parman.c:findLastValidBank
       5486  parman.c:recordTagChange
       5490  parman.c:createSaveRecord
       54B6  parman.c:computeDataCrc
       54F1  parman.c:hasDataChanged
       5534  parman.c:saveParam
       5584  parman.c:startSaving
       55AF  parman.c:finishSaving
       5602  parman.c:loadFromBank
       5668  parman.c:loadParams
       567D  _eeSaveTask
       56AF  _initSnmpMap
       56DB  snmpmap.c:useUnused
       56DC  _rxGetMibBaseOid
       5710  snmpmap.c:findNamedOid
       572D  snmpmap.c:rxGetSnmpOid
       57B1  _rxGetMibObject
       57D2  _rxGetTrapObject
       57F3  _initStatusMonitor
       5800  _initStatusBroadcast
       580D  _reportStatus
       584F  _reportStatusToBroadcast
       5891  _getBoardInfo
       58B4  alarmtable.c:isAlarmSettingValid
       58B7  alarmtable.c:adjustAlarmSetting
       58BF  alarmtable.c:writeAlarmsToString
       5923  alarmtable.c:encodeAlarmTable
       5990  alarmtable.c:encodeAlarmTablePart
       59AC  extintconst.c:isValueValid
       59CF  extintconst.c:adjustValue
       59FA  extintconst.c:writeValueToString
       5A2A  extintconst.c:encodeConstraint
       5A40  extintconst.c:encodePart
       5A5E  _writeExternalObj
       5A8E  intarray.c:getIntArrayIndex
       5AB3  intarray.c:getIntArrayElement
       5ACD  intarray.c:getIntArrayElementString
       5AFD  intarray.c:setIntArrayElement
       5B31  intarray.c:nudgeIntArrayElement
       5B70  intarray.c:defaultIntArray
       5B92  intarray.c:encodeIntArray
       5BB6  intarray.c:readIntArrayFromBuffer
       5BED  intarray.c:writeIntArrayToBuffer
       5C0E  intarray.c:readIntArrayElement
       5C2F  intarray.c:writeIntArrayElement
       5C4A  intarray.c:setIntArrayRelative
       5C5E  intarray.c:setIntArrayToDefault
       5C69  intarray.c:getIntArrayToString
       5C7D  intarray.c:getIntArraySize
       5C8A  intchoice.c:findIndexOf
       5CA9  intchoice.c:isValidForIntChoice
       5CC9  intchoice.c:adjustIntForChoice
       5D05  intchoice.c:writeChoiceToString
       5D3B  intchoice.c:encodeIntChoice
       5D9A  intchoice.c:encodeIntChoicePart
       5E2C  intconstobj.c:writeIntConstraintPart
       5E7C  intparam.c:getIntParamValue
       5E95  intparam.c:getIntParamValueString
       5EC2  intparam.c:setIntParam
       5ED8  intparam.c:setIntParamValue
       5EFA  intparam.c:nudgeIntParam
       5F35  intparam.c:defaultIntParam
       5F40  intparam.c:encodeIntParam
       5F64  intparam.c:readIntParamValue
       5F79  intparam.c:writeIntParamValue
       5F89  intparam.c:setIntParamRelative
       5F95  intparam.c:setIntParamToDefault
       5FA0  intparam.c:getIntParamToString
       5FAC  intparam.c:getIntParamSize
       5FAE  intrange.c:isValidForIntRange
       5FCA  intrange.c:adjustIntInRange
       6016  intrange.c:writeIntToString
       602A  intrange.c:encodeIntRange
       605C  intrange.c:encodeIntRangePart
       6081  stringparam.c:getStringParamValue
       60B3  stringparam.c:getStringParamValueString
       60BC  stringparam.c:setStringParam
       60D2  stringparam.c:setStringParamValue
       60F4  stringparam.c:defaultStringParam
       610F  stringparam.c:encodeStringParam
       6133  stringparam.c:readStringParamValue
       6141  stringparam.c:writeStringParamValue
       6152  stringparam.c:setStringParamRelative
       6153  stringparam.c:setStringParamToDefault
       615E  stringparam.c:getStringParamToString
       616A  stringparam.c:getStringParamSize
       6176  stringarray.c:getStringArrayNumElements
       6188  stringarray.c:getMaxElementSize
       618D  stringarray.c:getStringArrayDefaultElementValue
       61C4  stringarray.c:getStringArrayIndex
       61E8  stringarray.c:getStringArrayElement
       620E  stringarray.c:getStringArrayElementString
       6221  stringarray.c:setStringArrayElement
       6255  stringarray.c:defaultStringArray
       6285  stringarray.c:encodeStringArray
       62A9  stringarray.c:readStringArrayFromBuffer
       6315  stringarray.c:writeStringArrayToBuffer
       6352  stringarray.c:readStringArrayElement
       6386  stringarray.c:writeStringArrayElement
       63B3  stringarray.c:setStringArrayRelative
       63B4  stringarray.c:setStringArrayToDefault
       63CE  stringarray.c:getStringArrayToString
       63ED  stringarray.c:getStringArraySize
       63F9  intrangestep.c:getStepsOf
       640F  intrangestep.c:getValueOf
       6426  intrangestep.c:getMaxStepsOf
       643F  intrangestep.c:isValidForIntRange
       6468  intrangestep.c:adjustIntAsValid
       649C  intrangestep.c:writeIntToString
       64B0  intrangestep.c:encodeIntRange
       64E2  intrangestep.c:encodeIntRangePart
       6507  int32rangestep.c:getStepsOf
       652C  int32rangestep.c:getValueOf
       6551  int32rangestep.c:getMaxStepsOf
       6578  int32rangestep.c:isValidForIntRange
       65D1  int32rangestep.c:adjustIntAsValid
       6616  int32rangestep.c:writeIntToString
       6633  int32rangestep.c:encodeIntRange
       666C  int32rangestep.c:encodeIntRangePart
       6693  _getParamName
       66A0  _getParamString
       66B3  _readParamValue
       66CA  _writeParamValue
       66DD  _readParamElement
       6702  _writeParamElement
       6725  _setParamToDefault
       6736  _setParamRelative
       6749  _getParamSize
       675A  _getParamType
       6766  _parAccessReadWrite
       6768  _parAccessReadOnly
       676A  _writeParamDescriptor
       67DA  int32param.c:getInt32ParamValue
       67F3  int32param.c:getInt32ParamValueString
       682C  int32param.c:setInt32Param
       6848  int32param.c:setInt32ParamValue
       687B  int32param.c:nudgeInt32Param
       68D2  int32param.c:defaultInt32Param
       68E2  int32param.c:encodeInt32Param
       6906  int32param.c:readInt32ParamValue
       6926  int32param.c:writeInt32ParamValue
       6940  int32param.c:setInt32ParamRelative
       694C  int32param.c:setInt32ParamToDefault
       6957  int32param.c:getInt32ParamToString
       6963  int32param.c:getInt32ParamSize
       6965  floatparam.c:getFloatParamValue
       697E  floatparam.c:getFloatParamValueString
       69C2  floatparam.c:setFloatParam
       69DE  floatparam.c:setFloatParamValue
       6A11  floatparam.c:nudgeFloatParam
       6A6C  floatparam.c:defaultFloatParam
       6A7C  floatparam.c:encodeFloatParam
       6AA0  floatparam.c:readFloatParamValue
       6AC0  floatparam.c:writeFloatParamValue
       6ADA  floatparam.c:setFloatParamRelative
       6AEC  floatparam.c:setFloatParamToDefault
       6AF7  floatparam.c:getFloatParamToString
       6B09  floatparam.c:getFloatParamSize
       6B0B  _getAdcValue
       6B26  _getAdcBin
       6B37  _getAdcLetter
       6B48  _getSlotID
       6B4D  _getRearModuleType
       6B50  _getOptionCardType
       6B53  _getBoardType
       6B56  _getBoardIssue
       6B59  _getBoardRevision
       6B5C  _writeUint
       6B66  _readUint
       6B6E  _writeUlong
       6B85  _readUlong
       6BB0  _writeFloat
       6BBF  _readFloat
       6BD2  _initRearModule
       6BDB  _getRearModuleName
       6C4B  _rxAvail
       6C54  _canInit
       6CC0  _setCanTaskID
       6CC3  candrv.c:enableRxMob
       6CF1  candrv.c:disableRxMob
       6D04  _findRxAddress
       6D18  _canAddRxAddress
       6D41  _canRemoveRxAddress
       6D59  _canClearErrors
       6D80  _canErrorReport
       6DC3  _canClearBuffers
       6DD0  _canResetMob
       6DEB  _canISR
       6F25  _canTxSpace
       6F3D  _canSetRxHandler
       6F42  candrv.c:getRxHandler
       6F47  candrv.c:startTx
       6F97  _queueTx
       6FD7  _canSend
       7081  _clearRxMessage
       708A  _getEmptyRxMessage
       70A9  _getRxMessageOf
       70CE  _getRxMessageForAddr
       70EB  _clearOldRxMessages
       7109  _receiveFrame
       723A  _canReceive
       727C  _flagUnusedArguments
       727E  _flagUnusedArgument
       7281  _clockInit
       728E  _timer_isr
       72A9  clock.c:getSubsec
       72B1  clock.c:resetSubsec
       72BB  _updateClock
       72FC  _setClock
       7311  _getSecond
       7314  _getClock
       7324  _getUpTime
       7331  _getTickCount
       7339  _setTickHandler
       733E  _getSystemTime
       73A1  _getElapsedTime
       7423  _initCliMenu
       7431  _setUploadHandler
       7436  _showCliMenu
       746D  command.c:showError
       747C  _showPrompt
       7480  _processLine
       74EE  _getMessageCrc
       7517  _getByteCrc
       752E  _eeprom_isr
       757B  eeprom.c:_eepromLimit
       7590  _isEepromReady
       759E  _startEepromWrite
       75CE  _eepromReadByte
       75D5  __eepromWriteByte
       75DD  _eepromWriteByte
       75EB  _eepromRead
       7608  _eepromWrite
       7625  _eepromCompare
       764E  _setLogVerbosity
       765A  _getLogVerbosity
       765E  _errlog
       7692  gearos.c:osIdleTask
       769F  gearos.c:osGetTask
       76CB  _osInit
       76F1  _osSetIdleTask
       76F6  _osSignal
       770E  _osGetTaskID
       7731  _osRun
       773E  _headroomCounter
       776D  _getHeadroom
       7772  hexio.c:parseNibble
       7783  _parseByte
       779E  _parseHex
       77D8  _setOgpLocalAddr
       77DD  _getOgpLocalAddr
       77E0  _isOgpLocalAddr
       77EF  _setOgpSender
       77F4  _ogpInit
       77FE  _ogpSendMessage
       781E  _ogpSendReply
       7835  _ogpSendErrorMessage
       7849  _ogpSendTrap
       7858  _ogpSendRestartTrap
       7861  _reboot
       7877  _readFlashBytes
       789D  _readFlashString
       78D2  _copyConstString
       78F7  _readSupplierName
       791E  _getSupplierName
       7937  _readHardwareType
       794C  _getHardwareType
       795D  _readProductType
       7982  _getProductType
       799B  _readSerialNumber
       79B0  _getSerialNumber
       79C7  _readMibBaseOid
       79DC  _getMibBaseOid
       79FC  _readProductName
       7A18  _getProductName
       7A31  _getCardDescriptor
       7A41  _isSupportedUpgrade
       7A54  _setBaseProductInfo
       7A97  putchar.c:ogpPutc
       7ADA  _putchar$device_specific$
       7AE3  _debugMsgHandler
       7AE4  _cmdMsgHandler
       7AFD  _initRxMsgProc
       7B0B  _getRxMessageCount
       7B0E  _rxMsgProc
       7B5D  _initStackCheck
       7B74  _runStackCheck
       7B9D  _getStackMargin
       7BB2  _strtrim
       7BE6  _strparse
       7C5E  _strequal
       7C71  timers.c:updateTaskTimers
       7C9D  _resetTaskTimer
       7CBA  timers.c:updateOneShots
       7CED  _updateTimers
       7CF0  _initTaskTimers
       7D22  _startOneShot
       7D53  _spinDelay
       7D62  _hasAlteraProgStart
       7D65  _sendUpgradeWait
       7D81  upgrade.c:isCompatibleProduct
       7D99  _startUpgrade
       7E27  _upgradePage
       7E9D  _verifyUpgrade
       7EF0  _rebootApp
       7F12  _wdgDisable
       7F19  _wdgEnable
       7F21  _wdgPing
       7F23  _asMain
       7F26  _asInit
       7F9F  _asProgramStart
       7FC0  _asProgramDone
       8011  _asProg
       8160  _asIsEraseComplete
       8187  _asBulkErase
       81BE  _asVerify
       827B  _asProgramByteLsb
       82B1  _asProgramByteMsb
       82C9  _asReadByteLsb
       830C  _asReadByteMsb
       831E  _asLsbToMsb
       8347  _atmelReadPin
       838B  _atmelWrite
       83A9  _atmelIOPortInit
       8455  __cprint
       8959  _memcpy
       8967  _strcmp
       8974  _strlen
       8980  push_arg4
       8982  push_arg2
       8985  asr16
       898C  asr32
       8998  mod16s
       899C  div16s
       89B6  mod16u
       89B8  div16u
       89B9  xdiv16u
       89D2  div32u
       89D4  mod32u
       89D8  div32s
       89DA  mod32s
       8A06  long_div_prolog
       8A19  long_div_epilog
       8A29  tst_R16_R19
       8A2E  tst_R24_R27
       8A33  neg_R24_R27
       8A3C  mod8u
       8A3E  div8u
       8A3F  xdiv8u
       8A54  elpm32
       8A68  empy16s
       8A78  empy32u
       8A78  empy32s
       8AAC  pop_xgset003C
       8AB1  pop_xgset00FC
       8AB8  pop_xgset30FC
       8AC1  pop_xgsetF0FC
       8ACC  push_xgsetF0FC
       8ACE  push_xgset30FC
       8AD0  push_xgset00FC
       8AD2  push_xgset003C
       8AD7  push_xgset300C
       8ADC  pop_xgset300C
       8AE1  push_xgsetF000
       8AE6  pop_xgsetF000
       8AEB  push_xgsetF00C
       8AF2  pop_xgsetF00C
       8AF9  push_xgset303C
       8B00  pop_xgset303C
       8B07  push_xgsetF03C
       8B10  pop_xgsetF03C
       8B19  xicall
       8B22  xicallx
       8B2B  neg32
       8B34  long_prolog
       8B42  long_epilog
       8B4D  tstzero1
       8B53  tstzero2
       8B59  lpm32
       8B6D  lsl16
       8B74  lsl32
       8B80  lsl8
       8B86  lsr16
       8B8D  lsr32
       8B99  lsr8
       8B9F  mpy16s
       8BB3  asgncblk
       8BCC  fpsub
       8BCE  fpadd
       8BCF  fpadd_alt
       8C34  fpadd1
       8C3E  fpadd2
       8C49  fpsub1
       8C53  uint2fp
       8C55  int2fp
       8C5E  ulong2fp
       8C60  long2fp
       8C73  fpdiv1
       8C7C  fpdiv2
       8C86  fpdiv1x
       8C92  fpdiv2x
       8D23  fpmul
       8D6A  fpmul1
       8D74  unpacks
       8D7C  tstR16_R19
       8D84  unpacku
       8D99  normalize_and_pack
       8DC7  pack
       8DD1  fpneg
       8DD8  fpneg2
       8DDE  saveR8toR25
       8DED  restoreR8toR25
       8DFC  fpmule
       8E4C  fpmule1
       8E56  fpcmp
       8E63  fpcmp1
       8E6E  fpcmp2
       8E7A  _cmemcpyx
       8E86  _cstrcat
       8E94  _cstrcmp
       8EA3  _cstrcpy
       8EAD  _cstrlen
       8EBA  _cstrncpy
       8ECE  _cprintf
       8EED  __csdepi
       8EF7  _csprintf
       8F22  _atoi
       8F79  _ftoa
       913F  _itoa
       91C6  _ltoa
       929A  _ultoa
       931D  _utoa
       9376  _isdigit
       9384  _islower
       9392  _isprint
       93A0  _isspace
       93AE  _toupper
       93C5  __FormatFP_1
       9914  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0249 =    585. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  apptask.c:aud1
       0100  __data_start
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
       011F  _helpAudioGroups
       0123  _helpAudioSave
       012B  _helpSdiAudioEmbedder
       0135  _helpExternalAudio
       0137  _helpSetDefaultAudio
       013F  _helpDashDisabled
       0143  _helpMmInSource
       014B  _helpMmOutputMode
       0153  _helpMmUmLfeCut
       0157  _helpMmDmLfeCut
       015B  _helpDtsMmSave
       0169  _helpDtsInputAudio
       0171  _helpDtsSetDefaultAudio
       0179  leds.c:ledReg1
       017A  leds.c:ledReg2
       017B  _outport
       0189  _inport
       0197  _portdir
       01A5  settings.c:dashboardEnabled
       01A6  settings.c:dipsEnabled
       01A7  settings.c:settingsInit
       01A8  settings.c:dipSwitch
       01A9  settings.c:dipSwitch2
       01AA  settings.c:audioGroups
       01AB  settings.c:muxAes1
       01AD  settings.c:muxAes2
       01AF  settings.c:muxAes3
       01B1  settings.c:muxAes4
       01B3  settings.c:muxAes5
       01B5  settings.c:muxAes6
       01B7  settings.c:muxAes7
       01B9  settings.c:muxAes8
       01BB  settings.c:muxAes1User
       01BD  settings.c:muxAes2User
       01BF  settings.c:muxAes3User
       01C1  settings.c:muxAes4User
       01C3  settings.c:muxAes5User
       01C5  settings.c:muxAes6User
       01C7  settings.c:muxAes7User
       01C9  settings.c:muxAes8User
       01CB  settings.c:defaultRoutingButton
       01CC  settings.c:dboardDefaultInputs
       01CD  settings.c:dboardIn1
       01CF  settings.c:dboardIn2
       01D1  settings.c:dboardIn3
       01D3  settings.c:dboardIn4
       01D5  settings.c:dboardIn1User
       01D7  settings.c:dboardIn2User
       01D9  settings.c:dboardIn3User
       01DB  settings.c:dboardIn4User
       01DD  settings.c:audioRoutingMenuState
       01DE  settings.c:dtsMmOutMode
       01DF  settings.c:dtsMmUmLfeCut
       01E0  settings.c:dtsMmDmLfeCut
       01E1  settings.c:dtsMmMode
       01E2  settings.c:dtsMmLatency
       01E3  settings.c:dtsMmInSource
       01E4  settings.c:dtsMmOutLimiter
       01E5  settings.c:dtsMmMenuState
       01E6  sigstat.c:sdiFormat
       01E8  sigstat.c:sdiStandard
       01EA  sigstat.c:sdiStatus
       01EC  sigstat.c:embFormat
       01EE  sigstat.c:embAudioFormat
       01F2  sigstat.c:embAudioGroups
       01F3  sigstat.c:extAudioFormat
       01F4  sigstat.c:extAudioPairs
       01F5  sigstat.c:dtsStatus
       01F7  sigstat.c:dtsModelNo
       01F9  sigstat.c:dtsSerialNo
       01FD  sigstat.c:dtsHardRevMaj
       01FE  sigstat.c:dtsHardRevMin
       01FF  sigstat.c:dtsFirmRevMaj
       0200  sigstat.c:dtsFirmRevMin
       0201  sigstat.c:dtsFirmRevRel
       0202  sigstat.c:dtsAlgRevMaj
       0203  sigstat.c:dtsAlgRevMin
       0204  sigstat.c:dtsAlgRevRel
       0205  sigstat.c:runStatus
       0206  sigstat.c:sdoFormat
       0208  _osTaskList
       0217  _osTimers
       022C  wbsutils.c:goInReset
       022D  wbsutils.c:wentInReset
       022E  wbsutils.c:resetHappened
       022F  extobjcomm.c:objects
       0231  extobjcomm.c:numObjects
       0233  menucomm.c:menuGroups
       0235  menucomm.c:numGroups
       0236  parman.c:params
       0238  parman.c:numParams
       023A  parman.c:editPermission
       023B  parman.c:numListeners
       023C  parman.c:tagChanged
       023D  parman.c:ticksSinceChange
       023E  parman.c:savingNow
       023F  parman.c:currBank
       0240  parman.c:saveBank
       0241  parman.c:bankSeq
       0243  parman.c:saveIndex
       0245  parman.c:saveOffset
       0247  parman.c:saveCrc
       0249  parman.c:isEditPermitted
       024B  parman.c:tick
       024C  snmpmap.c:mibOids
       024E  snmpmap.c:mibCount
       0250  snmpmap.c:trapOids
       0252  snmpmap.c:trapCount
       0254  statmon.c:params
       0256  statmon.c:numPars
       0257  statmon.c:broadcastParams
       0259  statmon.c:numBroadcastPars
       025A  statmon.c:tick
       025C  statmon.c:broadcastTick
       025E  board.c:m_rearMoudleId
       0260  board.c:m_rmLength_i
       0262  candrv.c:rxrp
       0263  candrv.c:rxwp
       0264  candrv.c:txrp
       0265  candrv.c:txwp
       0266  candrv.c:rxAddr
       026A  candrv.c:txmob
       026B  candrv.c:txState
       026C  candrv.c:rxHandler
       026E  candrv.c:canTaskID
       026F  candrv.c:ackErrSinceTx
       0270  clock.c:bootTime
       0274  clock.c:secSinceBoot
       0278  clock.c:subsec
       027A  clock.c:tickCount
       027C  clock.c:sectick
       027D  clock.c:tickFunc
       027F  clock.c:prevTick
       0281  command.c:menu
       0283  command.c:menuSize
       0284  command.c:uploadHandler
       0286  eeprom.c:asyncSource
       0288  eeprom.c:asyncDest
       028A  eeprom.c:asyncCount
       028C  errlog.c:verbosity
       028D  errlog.c:vlabel
       0295  gearos.c:taskmax
       0296  gearos.c:tasks
       0298  gearos.c:idletask
       029A  headroom.c:headroom
       029C  headroom.c:count
       029E  headroom.c:prev
       029F  ogp.c:sender
       02A1  ogp.c:localAddr
       02A2  product.c:supplierName
       02A4  product.c:productType
       02A6  product.c:cardDescriptor
       02A8  product.c:mibBaseOid
       02AA  product.c:upgradesAllowed
       02AB  product.c:ptabOk
       02AC  putchar.c:count
       02AD  rxmsgproc.c:dispatchTable
       02AF  rxmsgproc.c:numHandlers
       02B0  rxmsgproc.c:msgCount
       02B1  timers.c:numTimers
       02B2  timers.c:taskTimers
       02B4  timers.c:oneShots
       02B6  upgrade.c:alteraProgStart
       02B7  upgrade.c:alteraProgComplete
       02B8  upgrade.c:alteraEraseStart
       02B9  upgrade.c:alteraEraseComplete
       02BA  upgrade.c:alteraProgReady
       02BB  upgrade.c:pageVerified
       02BC  upgrade.c:alteraProgVerified
       0349  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0349   0AEF =   2799. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0349  __bss_start
       0349  apptask.c:signalReg
       034A  apptask.c:desResetStatus
       034B  apptask.c:serResetStatus
       034C  dtsserial.c:spi_data
       044C  wbsutils.c:desLock
       044E  wbsutils.c:serLock
       0450  wbsutils.c:serReg
       0452  wbsutils.c:desReg
       0454  parman.c:saveBuffer
       0554  parman.c:broadcastHandler
       0556  parman.c:listeners
       055E  candrv.c:rxMessage
       0888  candrv.c:canErrors
       089A  candrv.c:txbuff
       0BDA  candrv.c:rxbuff
       0DAE  product.c:ptabHeader
       0DBE  putchar.c:msgbuf
       0E38  __bss_end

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

