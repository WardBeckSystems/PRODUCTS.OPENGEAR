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
                            text   2F70   102BA =  66234. bytes (rel,con,rom)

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
       47F8  _copyVidInfo
       4808  _resetAndInit
       4854  _resetIfNewLock
       4879  _serDesReset
       4883  _set1001Flag
       4896  _set50Flag
       48BB  _aesGroupSelect
       48CC  _sdiFormatSelector
       4928  _sendUpmixIputMode
       4934  _resetSerDes
       494D  _serDesConflict
       49A0  _getResetHappened
       49A3  _setResetHappened
       49A6  _resInitSer
       49B5  _setupCan
       49D5  _initExtObjTable
       49DE  extobjcomm.c:getObjectByOid
       4A0E  extobjcomm.c:sendExternalObj
       4A62  _rxGetExternalObj
       4AA9  _initMenuComm
       4AB0  _rxGetMenuSetName
       4B1D  _rxGetMenuCount
       4B67  _rxGetMenuName
       4BEF  _rxGetMenuOids
       4C98  _rxGetMenuState
       4D0A  _sendMenuChangeTrap
       4D25  parcomm.c:sendParamValue
       4D58  parcomm.c:sendArrayElement
       4D9D  _rxGetNumParams
       4DC3  _rxGetParamOids
       4E5E  _rxGetDescriptor
       4EBC  _rxGetParamName
       4F27  _rxGetParam
       4F66  _rxSetParam
       4FAF  _rxSetRelative
       4FFA  _rxGetArrayElement
       5042  _rxSetArrayElement
       50A1  _reportToCan
       50B0  _reportToBroadcast
       50BF  _sendParamChangeTrap
       50DC  _initParamManager
       50EE  _swapParams
       50F7  _setEditPermission
       5102  _getEditPermission
       5106  parman.c:checkPermission
       5145  _setPermissionChecker
       5154  _isParamEditable
       5177  _isSavePending
       5185  _getEEbank
       518A  _defaultParams
       51A8  _defaultParamValue
       51B9  _getNumParams
       51BE  _getParams
       51C3  _getParamByIndex
       51D9  _getParamByOid
       520A  _getParamByTag
       523B  _addParamListener
       5253  _setParamBroadcastHandler
       5258  parman.c:notifyParamListeners
       5278  _reportParamValue
       528A  _reportParamChange
       529B  _reportParamValueToBroadcast
       52B3  _setParamValueAbs
       52F0  _setParamElement
       5331  _setParamValueRel
       5365  _setParamValueInt
       538C  _displayParam
       53B7  _displayParams
       53D4  parman.c:getBankAddress
       53E3  parman.c:getDataAddress
       53EB  parman.c:eeReadUint
       53FD  parman.c:readBankSequence
       5404  parman.c:readBankCrc
       540D  parman.c:readBankLength
       5416  parman.c:computeBankCrc
       544E  parman.c:verifyBank
       5467  parman.c:findLastValidBank
       5487  parman.c:recordTagChange
       5491  parman.c:createSaveRecord
       54B7  parman.c:computeDataCrc
       54F2  parman.c:hasDataChanged
       5535  parman.c:saveParam
       5585  parman.c:startSaving
       55B0  parman.c:finishSaving
       5603  parman.c:loadFromBank
       5669  parman.c:loadParams
       567E  _eeSaveTask
       56B0  _initSnmpMap
       56DC  snmpmap.c:useUnused
       56DD  _rxGetMibBaseOid
       5711  snmpmap.c:findNamedOid
       572E  snmpmap.c:rxGetSnmpOid
       57B2  _rxGetMibObject
       57D3  _rxGetTrapObject
       57F4  _initStatusMonitor
       5801  _initStatusBroadcast
       580E  _reportStatus
       5850  _reportStatusToBroadcast
       5892  _getBoardInfo
       58B5  alarmtable.c:isAlarmSettingValid
       58B8  alarmtable.c:adjustAlarmSetting
       58C0  alarmtable.c:writeAlarmsToString
       5924  alarmtable.c:encodeAlarmTable
       5991  alarmtable.c:encodeAlarmTablePart
       59AD  extintconst.c:isValueValid
       59D0  extintconst.c:adjustValue
       59FB  extintconst.c:writeValueToString
       5A2B  extintconst.c:encodeConstraint
       5A41  extintconst.c:encodePart
       5A5F  _writeExternalObj
       5A8F  intarray.c:getIntArrayIndex
       5AB4  intarray.c:getIntArrayElement
       5ACE  intarray.c:getIntArrayElementString
       5AFE  intarray.c:setIntArrayElement
       5B32  intarray.c:nudgeIntArrayElement
       5B71  intarray.c:defaultIntArray
       5B93  intarray.c:encodeIntArray
       5BB7  intarray.c:readIntArrayFromBuffer
       5BEE  intarray.c:writeIntArrayToBuffer
       5C0F  intarray.c:readIntArrayElement
       5C30  intarray.c:writeIntArrayElement
       5C4B  intarray.c:setIntArrayRelative
       5C5F  intarray.c:setIntArrayToDefault
       5C6A  intarray.c:getIntArrayToString
       5C7E  intarray.c:getIntArraySize
       5C8B  intchoice.c:findIndexOf
       5CAA  intchoice.c:isValidForIntChoice
       5CCA  intchoice.c:adjustIntForChoice
       5D06  intchoice.c:writeChoiceToString
       5D3C  intchoice.c:encodeIntChoice
       5D9B  intchoice.c:encodeIntChoicePart
       5E2D  intconstobj.c:writeIntConstraintPart
       5E7D  intparam.c:getIntParamValue
       5E96  intparam.c:getIntParamValueString
       5EC3  intparam.c:setIntParam
       5ED9  intparam.c:setIntParamValue
       5EFB  intparam.c:nudgeIntParam
       5F36  intparam.c:defaultIntParam
       5F41  intparam.c:encodeIntParam
       5F65  intparam.c:readIntParamValue
       5F7A  intparam.c:writeIntParamValue
       5F8A  intparam.c:setIntParamRelative
       5F96  intparam.c:setIntParamToDefault
       5FA1  intparam.c:getIntParamToString
       5FAD  intparam.c:getIntParamSize
       5FAF  intrange.c:isValidForIntRange
       5FCB  intrange.c:adjustIntInRange
       6017  intrange.c:writeIntToString
       602B  intrange.c:encodeIntRange
       605D  intrange.c:encodeIntRangePart
       6082  stringparam.c:getStringParamValue
       60B4  stringparam.c:getStringParamValueString
       60BD  stringparam.c:setStringParam
       60D3  stringparam.c:setStringParamValue
       60F5  stringparam.c:defaultStringParam
       6110  stringparam.c:encodeStringParam
       6134  stringparam.c:readStringParamValue
       6142  stringparam.c:writeStringParamValue
       6153  stringparam.c:setStringParamRelative
       6154  stringparam.c:setStringParamToDefault
       615F  stringparam.c:getStringParamToString
       616B  stringparam.c:getStringParamSize
       6177  stringarray.c:getStringArrayNumElements
       6189  stringarray.c:getMaxElementSize
       618E  stringarray.c:getStringArrayDefaultElementValue
       61C5  stringarray.c:getStringArrayIndex
       61E9  stringarray.c:getStringArrayElement
       620F  stringarray.c:getStringArrayElementString
       6222  stringarray.c:setStringArrayElement
       6256  stringarray.c:defaultStringArray
       6286  stringarray.c:encodeStringArray
       62AA  stringarray.c:readStringArrayFromBuffer
       6316  stringarray.c:writeStringArrayToBuffer
       6353  stringarray.c:readStringArrayElement
       6387  stringarray.c:writeStringArrayElement
       63B4  stringarray.c:setStringArrayRelative
       63B5  stringarray.c:setStringArrayToDefault
       63CF  stringarray.c:getStringArrayToString
       63EE  stringarray.c:getStringArraySize
       63FA  intrangestep.c:getStepsOf
       6410  intrangestep.c:getValueOf
       6427  intrangestep.c:getMaxStepsOf
       6440  intrangestep.c:isValidForIntRange
       6469  intrangestep.c:adjustIntAsValid
       649D  intrangestep.c:writeIntToString
       64B1  intrangestep.c:encodeIntRange
       64E3  intrangestep.c:encodeIntRangePart
       6508  int32rangestep.c:getStepsOf
       652D  int32rangestep.c:getValueOf
       6552  int32rangestep.c:getMaxStepsOf
       6579  int32rangestep.c:isValidForIntRange
       65D2  int32rangestep.c:adjustIntAsValid
       6617  int32rangestep.c:writeIntToString
       6634  int32rangestep.c:encodeIntRange
       666D  int32rangestep.c:encodeIntRangePart
       6694  _getParamName
       66A1  _getParamString
       66B4  _readParamValue
       66CB  _writeParamValue
       66DE  _readParamElement
       6703  _writeParamElement
       6726  _setParamToDefault
       6737  _setParamRelative
       674A  _getParamSize
       675B  _getParamType
       6767  _parAccessReadWrite
       6769  _parAccessReadOnly
       676B  _writeParamDescriptor
       67DB  int32param.c:getInt32ParamValue
       67F4  int32param.c:getInt32ParamValueString
       682D  int32param.c:setInt32Param
       6849  int32param.c:setInt32ParamValue
       687C  int32param.c:nudgeInt32Param
       68D3  int32param.c:defaultInt32Param
       68E3  int32param.c:encodeInt32Param
       6907  int32param.c:readInt32ParamValue
       6927  int32param.c:writeInt32ParamValue
       6941  int32param.c:setInt32ParamRelative
       694D  int32param.c:setInt32ParamToDefault
       6958  int32param.c:getInt32ParamToString
       6964  int32param.c:getInt32ParamSize
       6966  floatparam.c:getFloatParamValue
       697F  floatparam.c:getFloatParamValueString
       69C3  floatparam.c:setFloatParam
       69DF  floatparam.c:setFloatParamValue
       6A12  floatparam.c:nudgeFloatParam
       6A6D  floatparam.c:defaultFloatParam
       6A7D  floatparam.c:encodeFloatParam
       6AA1  floatparam.c:readFloatParamValue
       6AC1  floatparam.c:writeFloatParamValue
       6ADB  floatparam.c:setFloatParamRelative
       6AED  floatparam.c:setFloatParamToDefault
       6AF8  floatparam.c:getFloatParamToString
       6B0A  floatparam.c:getFloatParamSize
       6B0C  _getAdcValue
       6B27  _getAdcBin
       6B38  _getAdcLetter
       6B49  _getSlotID
       6B4E  _getRearModuleType
       6B51  _getOptionCardType
       6B54  _getBoardType
       6B57  _getBoardIssue
       6B5A  _getBoardRevision
       6B5D  _writeUint
       6B67  _readUint
       6B6F  _writeUlong
       6B86  _readUlong
       6BB1  _writeFloat
       6BC0  _readFloat
       6BD3  _initRearModule
       6BDC  _getRearModuleName
       6C4C  _rxAvail
       6C55  _canInit
       6CC1  _setCanTaskID
       6CC4  candrv.c:enableRxMob
       6CF2  candrv.c:disableRxMob
       6D05  _findRxAddress
       6D19  _canAddRxAddress
       6D42  _canRemoveRxAddress
       6D5A  _canClearErrors
       6D81  _canErrorReport
       6DC4  _canClearBuffers
       6DD1  _canResetMob
       6DEC  _canISR
       6F26  _canTxSpace
       6F3E  _canSetRxHandler
       6F43  candrv.c:getRxHandler
       6F48  candrv.c:startTx
       6F98  _queueTx
       6FD8  _canSend
       7082  _clearRxMessage
       708B  _getEmptyRxMessage
       70AA  _getRxMessageOf
       70CF  _getRxMessageForAddr
       70EC  _clearOldRxMessages
       710A  _receiveFrame
       723B  _canReceive
       727D  _flagUnusedArguments
       727F  _flagUnusedArgument
       7282  _clockInit
       728F  _timer_isr
       72AA  clock.c:getSubsec
       72B2  clock.c:resetSubsec
       72BC  _updateClock
       72FD  _setClock
       7312  _getSecond
       7315  _getClock
       7325  _getUpTime
       7332  _getTickCount
       733A  _setTickHandler
       733F  _getSystemTime
       73A2  _getElapsedTime
       7424  _initCliMenu
       7432  _setUploadHandler
       7437  _showCliMenu
       746E  command.c:showError
       747D  _showPrompt
       7481  _processLine
       74EF  _getMessageCrc
       7518  _getByteCrc
       752F  _eeprom_isr
       757C  eeprom.c:_eepromLimit
       7591  _isEepromReady
       759F  _startEepromWrite
       75CF  _eepromReadByte
       75D6  __eepromWriteByte
       75DE  _eepromWriteByte
       75EC  _eepromRead
       7609  _eepromWrite
       7626  _eepromCompare
       764F  _setLogVerbosity
       765B  _getLogVerbosity
       765F  _errlog
       7693  gearos.c:osIdleTask
       76A0  gearos.c:osGetTask
       76CC  _osInit
       76F2  _osSetIdleTask
       76F7  _osSignal
       770F  _osGetTaskID
       7732  _osRun
       773F  _headroomCounter
       776E  _getHeadroom
       7773  hexio.c:parseNibble
       7784  _parseByte
       779F  _parseHex
       77D9  _setOgpLocalAddr
       77DE  _getOgpLocalAddr
       77E1  _isOgpLocalAddr
       77F0  _setOgpSender
       77F5  _ogpInit
       77FF  _ogpSendMessage
       781F  _ogpSendReply
       7836  _ogpSendErrorMessage
       784A  _ogpSendTrap
       7859  _ogpSendRestartTrap
       7862  _reboot
       7878  _readFlashBytes
       789E  _readFlashString
       78D3  _copyConstString
       78F8  _readSupplierName
       791F  _getSupplierName
       7938  _readHardwareType
       794D  _getHardwareType
       795E  _readProductType
       7983  _getProductType
       799C  _readSerialNumber
       79B1  _getSerialNumber
       79C8  _readMibBaseOid
       79DD  _getMibBaseOid
       79FD  _readProductName
       7A19  _getProductName
       7A32  _getCardDescriptor
       7A42  _isSupportedUpgrade
       7A55  _setBaseProductInfo
       7A98  putchar.c:ogpPutc
       7ADB  _putchar$device_specific$
       7AE4  _debugMsgHandler
       7AE5  _cmdMsgHandler
       7AFE  _initRxMsgProc
       7B0C  _getRxMessageCount
       7B0F  _rxMsgProc
       7B5E  _initStackCheck
       7B75  _runStackCheck
       7B9E  _getStackMargin
       7BB3  _strtrim
       7BE7  _strparse
       7C5F  _strequal
       7C72  timers.c:updateTaskTimers
       7C9E  _resetTaskTimer
       7CBB  timers.c:updateOneShots
       7CEE  _updateTimers
       7CF1  _initTaskTimers
       7D23  _startOneShot
       7D54  _spinDelay
       7D63  _hasAlteraProgStart
       7D66  _sendUpgradeWait
       7D82  upgrade.c:isCompatibleProduct
       7D9A  _startUpgrade
       7E28  _upgradePage
       7E9E  _verifyUpgrade
       7EF1  _rebootApp
       7F13  _wdgDisable
       7F1A  _wdgEnable
       7F22  _wdgPing
       7F24  _asMain
       7F27  _asInit
       7FA0  _asProgramStart
       7FC1  _asProgramDone
       8012  _asProg
       8161  _asIsEraseComplete
       8188  _asBulkErase
       81BF  _asVerify
       827C  _asProgramByteLsb
       82B2  _asProgramByteMsb
       82CA  _asReadByteLsb
       830D  _asReadByteMsb
       831F  _asLsbToMsb
       8348  _atmelReadPin
       838C  _atmelWrite
       83AA  _atmelIOPortInit
       8456  __cprint
       895A  _memcpy
       8968  _strcmp
       8975  _strlen
       8981  push_arg4
       8983  push_arg2
       8986  asr16
       898D  asr32
       8999  mod16s
       899D  div16s
       89B7  mod16u
       89B9  div16u
       89BA  xdiv16u
       89D3  div32u
       89D5  mod32u
       89D9  div32s
       89DB  mod32s
       8A07  long_div_prolog
       8A1A  long_div_epilog
       8A2A  tst_R16_R19
       8A2F  tst_R24_R27
       8A34  neg_R24_R27
       8A3D  mod8u
       8A3F  div8u
       8A40  xdiv8u
       8A55  elpm32
       8A69  empy16s
       8A79  empy32u
       8A79  empy32s
       8AAD  pop_xgset003C
       8AB2  pop_xgset00FC
       8AB9  pop_xgset30FC
       8AC2  pop_xgsetF0FC
       8ACD  push_xgsetF0FC
       8ACF  push_xgset30FC
       8AD1  push_xgset00FC
       8AD3  push_xgset003C
       8AD8  push_xgset300C
       8ADD  pop_xgset300C
       8AE2  push_xgsetF000
       8AE7  pop_xgsetF000
       8AEC  push_xgsetF00C
       8AF3  pop_xgsetF00C
       8AFA  push_xgset303C
       8B01  pop_xgset303C
       8B08  push_xgsetF03C
       8B11  pop_xgsetF03C
       8B1A  xicall
       8B23  xicallx
       8B2C  neg32
       8B35  long_prolog
       8B43  long_epilog
       8B4E  tstzero1
       8B54  tstzero2
       8B5A  lpm32
       8B6E  lsl16
       8B75  lsl32
       8B81  lsl8
       8B87  lsr16
       8B8E  lsr32
       8B9A  lsr8
       8BA0  mpy16s
       8BB4  asgncblk
       8BCD  fpsub
       8BCF  fpadd
       8BD0  fpadd_alt
       8C35  fpadd1
       8C3F  fpadd2
       8C4A  fpsub1
       8C54  uint2fp
       8C56  int2fp
       8C5F  ulong2fp
       8C61  long2fp
       8C74  fpdiv1
       8C7D  fpdiv2
       8C87  fpdiv1x
       8C93  fpdiv2x
       8D24  fpmul
       8D6B  fpmul1
       8D75  unpacks
       8D7D  tstR16_R19
       8D85  unpacku
       8D9A  normalize_and_pack
       8DC8  pack
       8DD2  fpneg
       8DD9  fpneg2
       8DDF  saveR8toR25
       8DEE  restoreR8toR25
       8DFD  fpmule
       8E4D  fpmule1
       8E57  fpcmp
       8E64  fpcmp1
       8E6F  fpcmp2
       8E7B  _cmemcpyx
       8E87  _cstrcat
       8E95  _cstrcmp
       8EA4  _cstrcpy
       8EAE  _cstrlen
       8EBB  _cstrncpy
       8ECF  _cprintf
       8EEE  __csdepi
       8EF8  _csprintf
       8F23  _atoi
       8F7A  _ftoa
       9140  _itoa
       91C7  _ltoa
       929B  _ultoa
       931E  _utoa
       9377  _isdigit
       9385  _islower
       9393  _isprint
       93A1  _isspace
       93AF  _toupper
       93C6  __FormatFP_1
       9915  __text_end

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

