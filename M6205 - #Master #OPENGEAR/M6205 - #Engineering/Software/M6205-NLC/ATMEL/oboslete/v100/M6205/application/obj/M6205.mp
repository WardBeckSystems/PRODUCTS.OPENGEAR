NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                        func_lit   0094   019C =    412. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0094  __func_lit_start
       0230  __func_lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             lit   0230   1B92 =   7058. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0230  __lit_start
       0244  _menuItems
       0463  _selector
       0466  _maxDevice
       0467  _productOids
       0471  _statusOids
       0491  _dtsInfoOids
       049B  _statusMenu
       04B0  dbmenus.c:audioRoutingOids
       0502  dbmenus.c:audioRouting2Oids
       0554  dbmenus.c:dtsNlcSettingsOids
       0594  dbmenus.c:dtsNlcSettings2Oids
       05E4  dbmenus.c:dtsNlcInfoOids
       060A  _configMenu
       062D  dbmenus.c:cardMenu
       068E  dbparams.c:enableValues
       0696  dbparams.c:enableChoice
       069C  dbparams.c:fullNameStringParam
       06A5  _productFullNameParam
       06B3  dbparams.c:websiteStringParam
       06BC  _supportWebsiteParam
       06CA  dbparams.c:formatStringParam
       06D3  _sdiFormatParam
       06E1  dbparams.c:eAudioStringParam
       06EA  _eAudioStatusParam
       06F8  _stdAlarms
       070C  dbparams.c:stdAlarmTable
       0712  _sdiStandardIntParam
       071A  _sdiStandardParam
       0728  dbparams.c:audioGroupValues
       0738  dbparams.c:audioGroupChoice
       073E  dbparams.c:audioGroupIntParam
       0746  _audioGroupParam
       0754  dbparams.c:audioRoutSaveValues
       075C  dbparams.c:audioRoutSaveChoice
       0762  dbparams.c:audioRoutSaveIntParam
       076A  _audioRoutSaveParam
       0778  dbparams.c:sep1StringParam
       0781  _separatorParam1
       078F  dbparams.c:hidStringParam
       0798  _hiddenParam
       07A6  _dtsAlarms
       07BA  dbparams.c:dtsAlarmTable
       07C0  _dtsStatusIntParam
       07C8  _dtsStatusParam
       07D6  dbparams.c:inputHeaderStringParam
       07DF  _inputHeaderParam
       07ED  dbparams.c:outputHeaderStringParam
       07F6  _outputHeaderParam
       0804  dbparams.c:dtsModelNoIntParam
       080C  _dtsModelNoParam
       081A  dbparams.c:dtsSerialNoInt32Param
       0824  _dtsSerialNoParam
       0832  dbparams.c:dtsHardwareRevStringParam
       083B  _dtsHardwareRevParam
       0849  dbparams.c:dtsFirmwareRevStringParam
       0852  _dtsFirmwareRevParam
       0860  dbparams.c:dtsAlgorithmRevStringParam
       0869  _dtsAlgorithmRevParam
       0877  dbparams.c:wbsLogoStringParam
       0880  _wbsLogoParam
       088E  dbparams.c:setPageStringParam
       0897  _setPageParam
       08A5  dbparams.c:helpPageStringParam
       08AE  _helpPageParam
       08BC  dbparams.c:helpAudioGroupsStringParam
       08C5  _helpAudioGroupsParam
       08D3  dbparams.c:helpDashDisabledStringParam
       08DC  _helpDashDisabledParam
       08EA  dbparams.c:helpAudioSaveStringParam
       08F3  _helpAudioSaveParam
       0901  dbparams.c:dtsNlcSaveValues
       0909  dbparams.c:dtsNlcSaveChoice
       090F  dbparams.c:dtsNlcSaveIntParam
       0917  _dtsNlcSaveParam
       0925  dbparams.c:dtsNlcPresetValues
       0935  dbparams.c:dtsNlcPresetChoice
       093B  dbparams.c:dtsNlcPresetIntParam
       0943  _dtsNlcPresetParam
       0951  dbparams.c:nlcTargetLevelValues
       0959  dbparams.c:nlcTargetLevelRange
       095F  dbparams.c:nlcTargetLevelIntParam
       0967  _nlcTargetLevelParam
       0975  dbparams.c:nlcOutputModeValues
       097D  dbparams.c:nlcOutputModeChoice
       0983  dbparams.c:nlcOutputModeIntParam
       098B  _nlcOutputModeParam
       0999  dbparams.c:nlcAuxOutputModeValues
       09A1  dbparams.c:nlcAuxOutputModeChoice
       09A7  dbparams.c:nlcAuxOutputModeIntParam
       09AF  _nlcAuxOutputModeParam
       09BD  dbparams.c:nlcInShortAvgIntParam
       09C5  _nlcInShortAvgParam
       09D3  dbparams.c:nlcInTruePeakIntParam
       09DB  _nlcInTruePeakParam
       09E9  dbparams.c:nlcOutShortAvgIntArrayParam
       09F1  _nlcOutShortAvgParam
       09FF  dbparams.c:nlcOutTruePeakIntParam
       0A07  _nlcOutTruePeakParam
       0A15  dbparams.c:nlcOutCorrectionIntParam
       0A1D  _nlcOutCorrectionParam
       0A2B  dbparams.c:nlcOutCompressionIntParam
       0A33  _nlcOutCompressionParam
       0A41  dbparams.c:nlcOutHeaderValues
       0A49  dbparams.c:nlcOutHeaderChoice
       0A4F  dbparams.c:nlcOutHeaderIntArrayParam
       0A5A  _nlcOutHeaderParam
       0A68  dbparams.c:nlcInHeaderValues
       0A70  dbparams.c:nlcInHeaderChoice
       0A76  dbparams.c:nlcInHeaderIntArrayParam
       0A81  _nlcInHeaderParam
       0A8F  dbparams.c:nlcUserCorrectionRatioValues
       0A97  dbparams.c:nlcUserCorrectionRatioRange
       0A9D  dbparams.c:nlcUserCorrectionRatioIntParam
       0AA5  _nlcUserCorrectionRatioParam
       0AB3  dbparams.c:nlcUserUpperThresholdValues
       0ABB  dbparams.c:nlcUserUpperThresholdRange
       0AC1  dbparams.c:nlcUserUpperThresholdIntParam
       0AC9  _nlcUserUpperThresholdParam
       0AD7  dbparams.c:nlcUserLowerThresholdValues
       0ADF  dbparams.c:nlcUserLowerThresholdRange
       0AE5  dbparams.c:nlcUserLowerThresholdIntParam
       0AED  _nlcUserLowerThresholdParam
       0AFB  dbparams.c:nlcUserDeadBandValues
       0B03  dbparams.c:nlcUserDeadBandRange
       0B09  dbparams.c:nlcUserDeadBandIntParam
       0B11  _nlcUserDeadBandParam
       0B1F  dbparams.c:nlcUserNoiseFloorValues
       0B27  dbparams.c:nlcUserNoiseFloorRange
       0B2D  dbparams.c:nlcUserNoiseFloorIntParam
       0B35  _nlcUserNoiseFloorParam
       0B43  dbparams.c:nlcUserAttackRiseValues
       0B4B  dbparams.c:nlcUserAttackRiseRange
       0B51  dbparams.c:nlcUserAttackRiseIntParam
       0B59  _nlcUserAttackRiseParam
       0B67  dbparams.c:nlcUserReleaseFallValues
       0B6F  dbparams.c:nlcUserReleaseFallRange
       0B75  dbparams.c:nlcUserReleaseFallIntParam
       0B7D  _nlcUserReleaseFallParam
       0B8B  dbparams.c:nlcUserFrequencyShapingValues
       0B93  dbparams.c:nlcUserFrequencyShapingRange
       0B99  dbparams.c:nlcUserFrequencyShapingIntParam
       0BA1  _nlcUserFrequencyShapingParam
       0BAF  dbparams.c:nlcUserCompressorThresholdValues
       0BB7  dbparams.c:nlcUserCompressorThresholdRange
       0BBD  dbparams.c:nlcUserCompressorThresholdIntParam
       0BC5  _nlcUserCompressorThresholdParam
       0BD3  dbparams.c:nlcUserCompressorRatioValues
       0BDB  dbparams.c:nlcUserCompressorRatioRange
       0BE1  dbparams.c:nlcUserCompressorRatioIntParam
       0BE9  _nlcUserCompressorRatioParam
       0BF7  dbparams.c:nlcUserSaveValues
       0BFF  dbparams.c:nlcUserSaveChoice
       0C05  dbparams.c:nlcUserSaveIntParam
       0C0D  _nlcUserSaveParam
       0C1B  dbparams.c:nlcUserPageStringParam
       0C24  _nlcUserPageParam
       0C32  _dbParams
       1179  main.c:monParams
       1279  _formatTable
       12C4  _audioTable
       1491  _msgHandlers
       153F  _productStringParam
       1548  _productParam
       1556  _supplierStringParam
       155F  _supplierParam
       156D  _sernumStringParam
       1576  _sernumParam
       1584  _boardStringParam
       158D  _boardRevParam
       159B  _optionCardIntParam
       15A3  _optionCardParam
       15B1  _rearModuleStringParam
       15BA  _rearModuleParam
       15C8  _softwareStringParam
       15D1  _softwareParam
       15DF  _currentIntParam
       15E7  _currentParam
       15F5  _voltageIntParam
       15FD  _voltageParam
       160B  _ramIntParam
       1613  _ramParam
       1621  _headroomIntParam
       1629  _headroomParam
       1637  _eebankIntParam
       163F  _eebankParam
       164D  _lockValues
       1655  _lockChoice
       165B  _lockIntParam
       1663  _cardLockParam
       1671  _verbValues
       1681  _verbChoice
       1687  _verbIntParam
       168F  _verbosityParam
       178F  _alarmTableType
       17A0  _intArrayType
       17B7  _intChoiceType
       17CD  _intConstraintObjectType
       17D1  _intParamType
       17E8  _intRangeType
       17F6  _stringParamType
       180A  _stringArrayType
       1824  _intRangeStepType
       1832  _int32RangeStepType
       1841  _int32ParamType
       18E7  _crcTable
       1CA9  __ctype
       1DC2  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   1DC2   01D8 =    472. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       1DC2  __idata_start
       1F9A  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   1F9A   E126 =  57638. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0FCD  __start
       0FCD  __text_start
       0FED  _exit
       0FEE  _initAppTask
       0FF5  _signalAppTask
       0FFA  _setRunControl
       0FFD  _runAppTask
       1004  apptask.c:appInit
       1005  _configureAudioDemux
       1045  apptask.c:readExternalAudioStatus
       1047  apptask.c:hdAudioPairDetect
       1059  apptask.c:getEmbeddedAudioInfo
       1096  apptask.c:getExternalAudioInfo
       10CA  apptask.c:updateHardwareState
       10D4  apptask.c:updateStatusParams
       10D5  apptask.c:updateLeds
       114A  _appTask
       12F5  altera.c:alteraRWRegByte
       130E  _alteraSwapSignalReg
       1357  _alteraSwapFullReg
       13AA  _alteraInitRegIO
       13B3  _isAlteraReady
       13B6  _enableAltera
       13B9  _disableAltera
       13BC  _resetAltera
       13C7  altspi.c:alteraRWByte
       13E0  altspi.c:alteraReadWrite
       13F0  _alteraRead
       13F8  _alteraWrite
       1403  _alteraInitSpi
       140A  _getSupplyVoltage
       140D  _getCardCurrent
       1410  _getRearModuleId
       1420  _showVersion
       144E  cli.c:adcToBin
       1460  cli.c:showAdc
       1480  cli.c:displayAltReg
       14AF  cli.c:cmdAltRead
       14E2  cli.c:cmdAltWrite
       1548  cli.c:cmdAltDump
       1555  cli.c:displayDesReg
       158E  cli.c:cmdDesRead
       15B7  cli.c:cmdDesWrite
       1624  cli.c:cmdDesDump
       166A  cli.c:cmdDesVid
       1678  cli.c:displaySerReg
       16B1  cli.c:cmdSerRead
       16DA  cli.c:cmdSerWrite
       1747  cli.c:cmdSerDump
       17B8  cli.c:cmdSerVid
       17C6  cli.c:displayAesReg
       17FC  cli.c:cmdAesRead
       1829  cli.c:cmdAesWrite
       1894  cli.c:cmdAesDump
       18A6  cli.c:cmdAes1Read
       18B3  cli.c:cmdAes1Write
       18C0  cli.c:cmdAes1Dump
       18CD  cli.c:cmdAes2Read
       18DA  cli.c:cmdAes2Write
       18E7  cli.c:cmdAes2Dump
       18F4  cli.c:appRun
       1901  cli.c:appPause
       190E  cli.c:appLoop
       191B  _initCli
       1921  cs8416.c:aesWriteByte
       1931  cs8416.c:aesReadByte
       193F  _cs8416Write
       196C  _cs8416Read
       19AD  _cs8416Enable
       19AF  _cs8416Disable
       19B1  _cs8416Reset
       19B6  _cs8416Init
       19DF  _initMenus
       19E5  dbparams.c:getSdiStandardAlarm
       19EE  dbparams.c:getNlcOutHeader
       19EF  dbparams.c:getNlcInHeader
       19F0  _initParams
       19FB  _wait2
       1A03  _initDtsSpi
       1A07  _isDtsSpiReady
       1A0D  dtsserial.c:Bytes_to_Integer
       1A6C  dtsserial.c:Bytes_to_Float
       1A80  _spi_selectChip
       1B66  _spi_selectChip_fast
       1B80  _spi_unselectChip
       1BBF  _spi_unselectChip_fast
       1BCE  _spi_write
       1D9C  _spi_write_fast
       1E43  _spi_read
       1F99  _spi_read_fast
       201A  _spi_drv_writebytes
       2038  _spi_drv_readbytes
       2059  dtsserial.c:Master_Transfer
       2096  _CalcCheckSum
       20DE  _Build_Master_write_message
       212C  _Get_ModelNumber
       214F  _Get_SerialNumber
       2174  _Get_HardwareREV
       2197  _Get_FirmwareREV
       21BC  _Get_DTSAlgorithmREV
       21E1  _Set_OutputMode
       21FF  _Get_OutputMode
       2225  _Set_LfeMode
       224B  _Get_LfeMode
       2270  _Set_MMR_UM_OutputLFECutoff
       22E8  _Set_MMR_DM_OutputLFECutoff
       2360  _Set_InputSource
       2386  _Get_MMR_Mode
       23AC  gspi.c:gspiSelect
       23B4  gspi.c:gspiWriteByte
       23CD  gspi.c:gspiWriteWord
       23DB  gspi.c:gspiReadByte
       23E9  gspi.c:gspiReadWord
       23F9  _gspiWrite
       240A  _gspiRead
       241D  _gs2962Write
       242B  _gs2962Read
       2435  _gs2962Init
       243B  _gs2962Set3GLevel
       24B0  _gs2970Write
       24BE  _gs2970Read
       24C8  _gs2970Init
       24CE  gs2970.c:isSdiFormat
       24DF  _gs2970ReadVidInfo
       258E  _gs2970SetPayloadID
       25DA  _gs2970ReadHDAudioDetect
       25E2  _gs2970ReadSDAudioDetect
       25F0  _getHelpAudioGroups
       260D  _getHelpAudioSave
       262A  _getHelpDashDisabled
       2647  leds.c:setLedReg
       267B  _initLeds
       267E  _setAllLeds
       268D  _setSDLed
       2694  _setHDLed
       269B  _set3GLed
       26A2  _setErrLed
       26A9  _setVidLed
       26AA  _setAudioLed
       26B7  _setAesLed
       26C4  _setMetaLed
       26CB  _writeLedReg
       26D6  _initPorts
       26EF  _main
       27D0  _rxParamReport
       27EF  _rxOgpTime
       2816  portcli.c:binString
       2849  _cliRWPort
       289F  _cliAllPorts
       28ED  _cliRWPin
       2972  settings.c:readSW1
       2975  settings.c:readSW2
       2979  settings.c:readAudioGroups
       2986  settings.c:readDtsNlcPreset
       2993  settings.c:readNlcOutputMode
       29A0  settings.c:readNlcAuxOutputMode
       29AD  settings.c:loadSettingsFromEE
       2A37  settings.c:saveRoutSettingsToEE
       2A43  settings.c:saveDtsNlcSettingsToEE
       2A5B  settings.c:saveNlcUserParametersToEE
       2AB1  _initSettings
       2B01  _updateSettings
       2B51  _saveAllSettings
       2B52  _isDashboardControlEnabled
       2B55  _getDipSwitch
       2B58  _getAudioGroups
       2B5C  _setAudioGroups
       2B63  _setAudioRoutSave
       2B72  _getSW2
       2B74  _getAudioRoutingMenuState
       2B7C  _getAudioRoutingMenu2State
       2B84  _initDtsBoard
       2BB5  _setDtsNlcSave
       2BC4  _getDtsNlcMenuState
       2BCC  _getDtsNlcMenu2State
       2BD4  _getDtsNlcPreset
       2BD8  _setDtsNlcPreset
       2BDB  _getNlcTargetLevel
       2BDF  _setNlcTargetLevel
       2BE2  _getNlcOutputMode
       2BE6  _setNlcOutputMode
       2BE9  _getNlcAuxOutputMode
       2BED  _setNlcAuxOutputMode
       2BF0  _getNlcInShortAvg
       2BF4  _getNlcInTruePeak
       2BF8  _getNlcOutShortAvg
       2BFC  _getNlcOutTruePeak
       2C00  _getNlcOutCorrection
       2C04  _getNlcOutCompression
       2C08  _getNlcUserCorrectionRatio
       2C0C  _setNlcUserCorrectionRatio
       2C13  _getNlcUserUpperThreshold
       2C17  _setNlcUserUpperThreshold
       2C1E  _getNlcUserLowerThreshold
       2C22  _setNlcUserLowerThreshold
       2C29  _getNlcUserDeadBand
       2C2D  _setNlcUserDeadBand
       2C34  _getNlcUserNoiseFloor
       2C38  _setNlcUserNoiseFloor
       2C3F  _getNlcUserAttackRise
       2C43  _setNlcUserAttackRise
       2C4A  _getNlcUserReleaseFall
       2C4F  _setNlcUserReleaseFall
       2C58  _getNlcUserFrequencyShaping
       2C5C  _setNlcUserFrequencyShaping
       2C63  _getNlcUserCompressorThreshold
       2C67  _setNlcUserCompressorThreshold
       2C6E  _getNlcUserCompressorRatio
       2C72  _setNlcUserCompressorRatio
       2C79  _setNlcUserSave
       2C88  _getSdiStandard
       2C8D  _setSdiStandard
       2CA2  _getSdiFormat
       2CA7  _parseSdiFormat
       2D63  _setSdiFormat
       2D7F  _getSdiFormatName
       2DB7  _getAudioStatusString
       2F22  _getDspAudioStatus
       2F7D  _setEmbFormat
       2FAB  _getRunStatus
       2FAF  _getSdoFormat
       2FB4  _getDtsStatus
       2FB9  _getDtsModelNo
       2FD8  _getDtsSerialNo
       300F  _getDtsHardwareRevString
       304F  _getDtsFirmwareRevString
       30BF  _getDtsAlgorithmRevString
       312F  _setDtsStatus
       314B  _initTaskList
       315A  _wait
       3162  _waitMillis
       3174  _INVERT_DATA
       317C  _INVERT_INT_DATA
       3181  _MIRROR
       3192  _displayByteReg
       31CA  _displayWordReg
       3200  _getSoftwareRevString
       321E  _copyVidInfo
       322E  _resetAndInit
       327E  _resetIfNewLock
       32A3  _serDesReset
       32AD  _set1001Flag
       32C0  _set50Flag
       32E5  _aesGroupSelect
       32F6  _sdiFormatSelector
       3352  _sendUpmixIputMode
       335E  _resetSerDes
       3377  _serDesConflict
       33CA  _getResetHappened
       33CD  _setResetHappened
       33D0  _setupCan
       33F0  _initExtObjTable
       33F9  extobjcomm.c:getObjectByOid
       3429  extobjcomm.c:sendExternalObj
       347D  _rxGetExternalObj
       34C4  _initMenuComm
       34CB  _rxGetMenuSetName
       3538  _rxGetMenuCount
       3582  _rxGetMenuName
       360A  _rxGetMenuOids
       36B3  _rxGetMenuState
       3725  _sendMenuChangeTrap
       3740  parcomm.c:sendParamValue
       3773  parcomm.c:sendArrayElement
       37B8  _rxGetNumParams
       37DE  _rxGetParamOids
       3879  _rxGetDescriptor
       38D7  _rxGetParamName
       3942  _rxGetParam
       3981  _rxSetParam
       39CA  _rxSetRelative
       3A15  _rxGetArrayElement
       3A5D  _rxSetArrayElement
       3ABC  _reportToCan
       3ACB  _reportToBroadcast
       3ADA  _sendParamChangeTrap
       3AF7  _initParamManager
       3B09  _swapParams
       3B12  _setEditPermission
       3B1D  _getEditPermission
       3B21  parman.c:checkPermission
       3B60  _setPermissionChecker
       3B6F  _isParamEditable
       3B92  _isSavePending
       3BA0  _getEEbank
       3BA5  _defaultParams
       3BC3  _defaultParamValue
       3BD4  _getNumParams
       3BD9  _getParams
       3BDE  _getParamByIndex
       3BF4  _getParamByOid
       3C25  _getParamByTag
       3C56  _addParamListener
       3C6E  _setParamBroadcastHandler
       3C73  parman.c:notifyParamListeners
       3C93  _reportParamValue
       3CA5  _reportParamChange
       3CB6  _reportParamValueToBroadcast
       3CCE  _setParamValueAbs
       3D0B  _setParamElement
       3D4C  _setParamValueRel
       3D80  _setParamValueInt
       3DA7  _displayParam
       3DD2  _displayParams
       3DEF  parman.c:getBankAddress
       3DFE  parman.c:getDataAddress
       3E06  parman.c:eeReadUint
       3E18  parman.c:readBankSequence
       3E1F  parman.c:readBankCrc
       3E28  parman.c:readBankLength
       3E31  parman.c:computeBankCrc
       3E69  parman.c:verifyBank
       3E82  parman.c:findLastValidBank
       3EA2  parman.c:recordTagChange
       3EAC  parman.c:createSaveRecord
       3ED2  parman.c:computeDataCrc
       3F0D  parman.c:hasDataChanged
       3F50  parman.c:saveParam
       3FA0  parman.c:startSaving
       3FCB  parman.c:finishSaving
       401E  parman.c:loadFromBank
       4084  parman.c:loadParams
       4099  _eeSaveTask
       40CB  _initSnmpMap
       40F7  snmpmap.c:useUnused
       40F8  _rxGetMibBaseOid
       412C  snmpmap.c:findNamedOid
       4149  snmpmap.c:rxGetSnmpOid
       41CD  _rxGetMibObject
       41EE  _rxGetTrapObject
       420F  _initStatusMonitor
       421C  _initStatusBroadcast
       4229  _reportStatus
       426B  _reportStatusToBroadcast
       42AD  _getBoardInfo
       42D0  alarmtable.c:isAlarmSettingValid
       42D3  alarmtable.c:adjustAlarmSetting
       42DB  alarmtable.c:writeAlarmsToString
       433F  alarmtable.c:encodeAlarmTable
       43AC  alarmtable.c:encodeAlarmTablePart
       43C8  _writeExternalObj
       43F8  intarray.c:getIntArrayIndex
       441D  intarray.c:getIntArrayElement
       4437  intarray.c:getIntArrayElementString
       4467  intarray.c:setIntArrayElement
       449B  intarray.c:nudgeIntArrayElement
       44DA  intarray.c:defaultIntArray
       44FC  intarray.c:encodeIntArray
       4520  intarray.c:readIntArrayFromBuffer
       4557  intarray.c:writeIntArrayToBuffer
       4578  intarray.c:readIntArrayElement
       4599  intarray.c:writeIntArrayElement
       45B4  intarray.c:setIntArrayRelative
       45C8  intarray.c:setIntArrayToDefault
       45D3  intarray.c:getIntArrayToString
       45E7  intarray.c:getIntArraySize
       45F4  intchoice.c:findIndexOf
       4613  intchoice.c:isValidForIntChoice
       4633  intchoice.c:adjustIntForChoice
       466F  intchoice.c:writeChoiceToString
       46A5  intchoice.c:encodeIntChoice
       4704  intchoice.c:encodeIntChoicePart
       4796  intconstobj.c:writeIntConstraintPart
       47E6  intparam.c:getIntParamValue
       47FF  intparam.c:getIntParamValueString
       482C  intparam.c:setIntParam
       4842  intparam.c:setIntParamValue
       4864  intparam.c:nudgeIntParam
       489F  intparam.c:defaultIntParam
       48AA  intparam.c:encodeIntParam
       48CE  intparam.c:readIntParamValue
       48E3  intparam.c:writeIntParamValue
       48F3  intparam.c:setIntParamRelative
       48FF  intparam.c:setIntParamToDefault
       490A  intparam.c:getIntParamToString
       4916  intparam.c:getIntParamSize
       4918  intrange.c:isValidForIntRange
       4934  intrange.c:adjustIntInRange
       4980  intrange.c:writeIntToString
       4994  intrange.c:encodeIntRange
       49C6  intrange.c:encodeIntRangePart
       49EB  stringparam.c:getStringParamValue
       4A1D  stringparam.c:getStringParamValueString
       4A26  stringparam.c:setStringParam
       4A3C  stringparam.c:setStringParamValue
       4A5E  stringparam.c:defaultStringParam
       4A79  stringparam.c:encodeStringParam
       4A9D  stringparam.c:readStringParamValue
       4AAB  stringparam.c:writeStringParamValue
       4ABC  stringparam.c:setStringParamRelative
       4ABD  stringparam.c:setStringParamToDefault
       4AC8  stringparam.c:getStringParamToString
       4AD4  stringparam.c:getStringParamSize
       4AE0  stringarray.c:getStringArrayNumElements
       4AF2  stringarray.c:getMaxElementSize
       4AF7  stringarray.c:getStringArrayDefaultElementValue
       4B2E  stringarray.c:getStringArrayIndex
       4B52  stringarray.c:getStringArrayElement
       4B78  stringarray.c:getStringArrayElementString
       4B8B  stringarray.c:setStringArrayElement
       4BBF  stringarray.c:defaultStringArray
       4BEF  stringarray.c:encodeStringArray
       4C13  stringarray.c:readStringArrayFromBuffer
       4C7F  stringarray.c:writeStringArrayToBuffer
       4CBC  stringarray.c:readStringArrayElement
       4CF0  stringarray.c:writeStringArrayElement
       4D1D  stringarray.c:setStringArrayRelative
       4D1E  stringarray.c:setStringArrayToDefault
       4D38  stringarray.c:getStringArrayToString
       4D57  stringarray.c:getStringArraySize
       4D63  intrangestep.c:getStepsOf
       4D79  intrangestep.c:getValueOf
       4D90  intrangestep.c:getMaxStepsOf
       4DA9  intrangestep.c:isValidForIntRange
       4DD2  intrangestep.c:adjustIntAsValid
       4E06  intrangestep.c:writeIntToString
       4E1A  intrangestep.c:encodeIntRange
       4E4C  intrangestep.c:encodeIntRangePart
       4E71  int32rangestep.c:getStepsOf
       4E96  int32rangestep.c:getValueOf
       4EBB  int32rangestep.c:getMaxStepsOf
       4EE2  int32rangestep.c:isValidForIntRange
       4F3B  int32rangestep.c:adjustIntAsValid
       4F80  int32rangestep.c:writeIntToString
       4F9D  int32rangestep.c:encodeIntRange
       4FD6  int32rangestep.c:encodeIntRangePart
       4FFD  _getParamName
       500A  _getParamString
       501D  _readParamValue
       5034  _writeParamValue
       5047  _readParamElement
       506C  _writeParamElement
       508F  _setParamToDefault
       50A0  _setParamRelative
       50B3  _getParamSize
       50C4  _getParamType
       50D0  _parAccessReadWrite
       50D2  _parAccessReadOnly
       50D4  _writeParamDescriptor
       5144  int32param.c:getInt32ParamValue
       515D  int32param.c:getInt32ParamValueString
       5196  int32param.c:setInt32Param
       51B2  int32param.c:setInt32ParamValue
       51E5  int32param.c:nudgeInt32Param
       523C  int32param.c:defaultInt32Param
       524C  int32param.c:encodeInt32Param
       5270  int32param.c:readInt32ParamValue
       5290  int32param.c:writeInt32ParamValue
       52AA  int32param.c:setInt32ParamRelative
       52B6  int32param.c:setInt32ParamToDefault
       52C1  int32param.c:getInt32ParamToString
       52CD  int32param.c:getInt32ParamSize
       52CF  _getAdcValue
       52EA  _getAdcBin
       52FB  _getAdcLetter
       530C  _getSlotID
       5311  _getRearModuleType
       5314  _getOptionCardType
       5317  _getBoardType
       531A  _getBoardIssue
       531D  _getBoardRevision
       5320  _writeUint
       532A  _readUint
       5332  _writeUlong
       5349  _readUlong
       5374  _writeFloat
       5383  _readFloat
       5396  _initRearModule
       539F  _getRearModuleName
       540F  _rxAvail
       5418  _canInit
       5484  _setCanTaskID
       5487  candrv.c:enableRxMob
       54B5  candrv.c:disableRxMob
       54C8  _findRxAddress
       54DC  _canAddRxAddress
       5505  _canRemoveRxAddress
       551D  _canClearErrors
       5544  _canErrorReport
       5587  _canClearBuffers
       5594  _canResetMob
       55AF  _canISR
       56E9  _canTxSpace
       5701  _canSetRxHandler
       5706  candrv.c:getRxHandler
       570B  candrv.c:startTx
       575B  _queueTx
       579B  _canSend
       5845  _clearRxMessage
       584E  _getEmptyRxMessage
       586D  _getRxMessageOf
       5892  _getRxMessageForAddr
       58AF  _clearOldRxMessages
       58CD  _receiveFrame
       59FE  _canReceive
       5A40  _flagUnusedArguments
       5A42  _flagUnusedArgument
       5A45  _clockInit
       5A52  _timer_isr
       5A6D  clock.c:getSubsec
       5A75  clock.c:resetSubsec
       5A7F  _updateClock
       5AC0  _setClock
       5AD5  _getSecond
       5AD8  _getClock
       5AE8  _getUpTime
       5AF5  _getTickCount
       5AFD  _setTickHandler
       5B02  _getSystemTime
       5B65  _getElapsedTime
       5BE7  _initCliMenu
       5BF5  _setUploadHandler
       5BFA  _showCliMenu
       5C31  command.c:showError
       5C40  _showPrompt
       5C44  _processLine
       5CB2  _getMessageCrc
       5CDB  _getByteCrc
       5CF2  _eeprom_isr
       5D3F  eeprom.c:_eepromLimit
       5D54  _isEepromReady
       5D62  _startEepromWrite
       5D92  _eepromReadByte
       5D99  __eepromWriteByte
       5DA1  _eepromWriteByte
       5DAF  _eepromRead
       5DCC  _eepromWrite
       5DE9  _eepromCompare
       5E12  _setLogVerbosity
       5E1E  _getLogVerbosity
       5E22  _errlog
       5E56  gearos.c:osIdleTask
       5E63  gearos.c:osGetTask
       5E8F  _osInit
       5EB5  _osSetIdleTask
       5EBA  _osSignal
       5ED2  _osGetTaskID
       5EF5  _osRun
       5F02  _headroomCounter
       5F31  _getHeadroom
       5F36  hexio.c:parseNibble
       5F47  _parseByte
       5F62  _parseHex
       5F9C  _setOgpLocalAddr
       5FA1  _getOgpLocalAddr
       5FA4  _isOgpLocalAddr
       5FB3  _setOgpSender
       5FB8  _ogpInit
       5FC2  _ogpSendMessage
       5FE2  _ogpSendReply
       5FF9  _ogpSendErrorMessage
       600D  _ogpSendTrap
       601C  _ogpSendRestartTrap
       6025  _reboot
       603B  _readFlashBytes
       6061  _readFlashString
       6096  _copyConstString
       60BB  _readSupplierName
       60E2  _getSupplierName
       60FB  _readHardwareType
       6110  _getHardwareType
       6121  _readProductType
       6146  _getProductType
       615F  _readSerialNumber
       6174  _getSerialNumber
       618B  _readMibBaseOid
       61A0  _getMibBaseOid
       61C0  _readProductName
       61DC  _getProductName
       61F5  _getCardDescriptor
       6205  _isSupportedUpgrade
       6218  _setBaseProductInfo
       625B  putchar.c:ogpPutc
       629E  _putchar$device_specific$
       62A7  _debugMsgHandler
       62A8  _cmdMsgHandler
       62C1  _initRxMsgProc
       62CF  _getRxMessageCount
       62D2  _rxMsgProc
       6321  _initStackCheck
       6338  _runStackCheck
       6361  _getStackMargin
       6376  _strtrim
       63AA  _strparse
       6422  _strequal
       6435  timers.c:updateTaskTimers
       6461  _resetTaskTimer
       647E  timers.c:updateOneShots
       64B1  _updateTimers
       64B4  _initTaskTimers
       64E6  _startOneShot
       6517  _spinDelay
       6526  _hasAlteraProgStart
       6529  _sendUpgradeWait
       6545  upgrade.c:isCompatibleProduct
       655D  _startUpgrade
       65EB  _upgradePage
       6661  _verifyUpgrade
       66B4  _rebootApp
       66D6  _wdgDisable
       66DD  _wdgEnable
       66E5  _wdgPing
       66E7  _asMain
       66EA  _asInit
       6763  _asProgramStart
       6784  _asProgramDone
       67D5  _asProg
       6924  _asIsEraseComplete
       694B  _asBulkErase
       6982  _asVerify
       6A3F  _asProgramByteLsb
       6A75  _asProgramByteMsb
       6A8D  _asReadByteLsb
       6AD0  _asReadByteMsb
       6AE2  _asLsbToMsb
       6B0B  _atmelReadPin
       6B4F  _atmelWrite
       6B6D  _atmelIOPortInit
       6C19  __cprint
       711D  _memcpy
       712B  _strcat
       7138  _strcmp
       7145  _strlen
       7151  push_arg4
       7153  push_arg2
       7156  asr16
       715D  asr32
       7169  mod16s
       716D  div16s
       7187  mod16u
       7189  div16u
       718A  xdiv16u
       71A3  div32u
       71A5  mod32u
       71A9  div32s
       71AB  mod32s
       71D7  long_div_prolog
       71EA  long_div_epilog
       71FA  tst_R16_R19
       71FF  tst_R24_R27
       7204  neg_R24_R27
       720D  mod8u
       720F  div8u
       7210  xdiv8u
       7225  elpm32
       7239  empy16s
       7249  empy32s
       7249  empy32u
       727D  pop_xgset003C
       7282  pop_xgset00FC
       7289  pop_xgset30FC
       7292  pop_xgsetF0FC
       729D  push_xgsetF0FC
       729F  push_xgset30FC
       72A1  push_xgset00FC
       72A3  push_xgset003C
       72A8  push_xgset300C
       72AD  pop_xgset300C
       72B2  push_xgsetF000
       72B7  pop_xgsetF000
       72BC  push_xgsetF00C
       72C3  pop_xgsetF00C
       72CA  push_xgset303C
       72D1  pop_xgset303C
       72D8  push_xgsetF03C
       72E1  pop_xgsetF03C
       72EA  xicall
       72F3  xicallx
       72FC  neg32
       7305  long_prolog
       7313  long_epilog
       731E  tstzero1
       7324  tstzero2
       732A  lpm32
       733E  lsl16
       7345  lsl32
       7351  lsl8
       7357  lsr16
       735E  lsr32
       736A  lsr8
       7370  mpy16s
       7384  asgncblk
       739D  fpsub
       739F  fpadd
       73A0  fpadd_alt
       7405  fpadd1
       740F  fpsub1
       7419  fpdiv1
       7422  fpdiv2
       742C  fpdiv1x
       7438  fpdiv2x
       74C9  fpmul
       7510  fpmul1
       751A  unpacks
       7522  tstR16_R19
       752A  unpacku
       753F  normalize_and_pack
       756D  pack
       7577  fpneg
       757E  fpneg2
       7584  saveR8toR25
       7593  restoreR8toR25
       75A2  fpcmp
       75AF  fpcmp1
       75BA  fpcmp2
       75C6  _cmemcpyx
       75D2  _cstrcat
       75E0  _cstrcmp
       75EF  _cstrcpy
       75F9  _cstrlen
       7606  _cstrncpy
       761A  _cprintf
       7639  __csdepi
       7643  _csprintf
       766E  _atoi
       76C5  _ftoa
       788B  _itoa
       7912  _ltoa
       79E6  _ultoa
       7A69  _utoa
       7AC2  _isdigit
       7AD0  _islower
       7ADE  _isprint
       7AEC  _isspace
       7AFA  _toupper
       7B11  __FormatFP_1
       8060  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   01D8 =    472. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  apptask.c:aud1
       0100  __data_start
       0104  apptask.c:aud2
       0108  apptask.c:aud3
       010C  apptask.c:aud4
       0110  apptask.c:embAudFmt
       0114  apptask.c:loopAfterReset
       0115  apptask.c:appTaskID
       0116  apptask.c:runCtrl
       0117  dtsserial.c:spi_tx_len
       0118  _helpAudioGroups
       011C  _helpAudioSave
       0122  _helpDashDisabled
       0126  leds.c:ledReg1
       0127  leds.c:ledReg2
       0128  _outport
       0136  _inport
       0144  _portdir
       0152  settings.c:dashboardEnabled
       0153  settings.c:dipsEnabled
       0154  settings.c:settingsInit
       0155  settings.c:dipSwitch
       0156  settings.c:dipSwitch2
       0157  settings.c:audioGroups
       0158  settings.c:audioRoutingMenuState
       0159  settings.c:dtsNlcMenuState
       015A  settings.c:dtsNlcPreset
       015B  settings.c:nlcTargetLevel
       015C  settings.c:nlcOutputMode
       015D  settings.c:nlcAuxOutputMode
       015E  settings.c:nlcInShortAvg
       015F  settings.c:nlcInTruePeak
       0160  settings.c:nlcOutShortAvg
       0161  settings.c:nlcOutTruePeak
       0162  settings.c:nlcOutCorrection
       0163  settings.c:nlcOutCompression
       0164  settings.c:nlcUserCorrectionRatio
       0165  settings.c:nlcUserUpperThreshold
       0166  settings.c:nlcUserLowerThreshold
       0167  settings.c:nlcUserDeadBand
       0168  settings.c:nlcUserNoiseFloor
       0169  settings.c:nlcUserAttackRise
       016A  settings.c:nlcUserReleaseFall
       016C  settings.c:nlcUserFrequencyShaping
       016D  settings.c:nlcUserCompressorThreshold
       016E  settings.c:nlcUserCompressorRatio
       016F  sigstat.c:sdiFormat
       0171  sigstat.c:sdiStandard
       0173  sigstat.c:sdiStatus
       0175  sigstat.c:embFormat
       0177  sigstat.c:dspAudio
       017F  sigstat.c:dtsStatus
       0181  sigstat.c:dtsModelNo
       0183  sigstat.c:dtsSerialNo
       0187  sigstat.c:dtsHardRevMaj
       0188  sigstat.c:dtsHardRevMin
       0189  sigstat.c:dtsFirmRevMaj
       018A  sigstat.c:dtsFirmRevMin
       018B  sigstat.c:dtsFirmRevRel
       018C  sigstat.c:dtsAlgRevMaj
       018D  sigstat.c:dtsAlgRevMin
       018E  sigstat.c:dtsAlgRevRel
       018F  sigstat.c:embAudioFormat
       0193  sigstat.c:embAudioGroups
       0194  sigstat.c:runStatus
       0195  sigstat.c:sdoFormat
       0197  _osTaskList
       01A6  _osTimers
       01BB  wbsutils.c:goInReset
       01BC  wbsutils.c:wentInReset
       01BD  wbsutils.c:resetHappened
       01BE  extobjcomm.c:objects
       01C0  extobjcomm.c:numObjects
       01C2  menucomm.c:menuGroups
       01C4  menucomm.c:numGroups
       01C5  parman.c:params
       01C7  parman.c:numParams
       01C9  parman.c:editPermission
       01CA  parman.c:numListeners
       01CB  parman.c:tagChanged
       01CC  parman.c:ticksSinceChange
       01CD  parman.c:savingNow
       01CE  parman.c:currBank
       01CF  parman.c:saveBank
       01D0  parman.c:bankSeq
       01D2  parman.c:saveIndex
       01D4  parman.c:saveOffset
       01D6  parman.c:saveCrc
       01D8  parman.c:isEditPermitted
       01DA  parman.c:tick
       01DB  snmpmap.c:mibOids
       01DD  snmpmap.c:mibCount
       01DF  snmpmap.c:trapOids
       01E1  snmpmap.c:trapCount
       01E3  statmon.c:params
       01E5  statmon.c:numPars
       01E6  statmon.c:broadcastParams
       01E8  statmon.c:numBroadcastPars
       01E9  statmon.c:tick
       01EB  statmon.c:broadcastTick
       01ED  board.c:m_rearMoudleId
       01EF  board.c:m_rmLength_i
       01F1  candrv.c:rxrp
       01F2  candrv.c:rxwp
       01F3  candrv.c:txrp
       01F4  candrv.c:txwp
       01F5  candrv.c:rxAddr
       01F9  candrv.c:txmob
       01FA  candrv.c:txState
       01FB  candrv.c:rxHandler
       01FD  candrv.c:canTaskID
       01FE  candrv.c:ackErrSinceTx
       01FF  clock.c:bootTime
       0203  clock.c:secSinceBoot
       0207  clock.c:subsec
       0209  clock.c:tickCount
       020B  clock.c:sectick
       020C  clock.c:tickFunc
       020E  clock.c:prevTick
       0210  command.c:menu
       0212  command.c:menuSize
       0213  command.c:uploadHandler
       0215  eeprom.c:asyncSource
       0217  eeprom.c:asyncDest
       0219  eeprom.c:asyncCount
       021B  errlog.c:verbosity
       021C  errlog.c:vlabel
       0224  gearos.c:taskmax
       0225  gearos.c:tasks
       0227  gearos.c:idletask
       0229  headroom.c:headroom
       022B  headroom.c:count
       022D  headroom.c:prev
       022E  ogp.c:sender
       0230  ogp.c:localAddr
       0231  product.c:supplierName
       0233  product.c:productType
       0235  product.c:cardDescriptor
       0237  product.c:mibBaseOid
       0239  product.c:upgradesAllowed
       023A  product.c:ptabOk
       023B  putchar.c:count
       023C  rxmsgproc.c:dispatchTable
       023E  rxmsgproc.c:numHandlers
       023F  rxmsgproc.c:msgCount
       0240  timers.c:numTimers
       0241  timers.c:taskTimers
       0243  timers.c:oneShots
       0245  upgrade.c:alteraProgStart
       0246  upgrade.c:alteraProgComplete
       0247  upgrade.c:alteraEraseStart
       0248  upgrade.c:alteraEraseComplete
       0249  upgrade.c:alteraProgReady
       024A  upgrade.c:pageVerified
       024B  upgrade.c:alteraProgVerified
       02D8  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   02D8   0AEF =   2799. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       02D8  __bss_start
       02D8  apptask.c:signalReg
       02D9  apptask.c:desResetStatus
       02DA  apptask.c:serResetStatus
       02DB  dtsserial.c:spi_data
       03DB  wbsutils.c:desLock
       03DD  wbsutils.c:serLock
       03DF  wbsutils.c:serReg
       03E1  wbsutils.c:desReg
       03E3  parman.c:saveBuffer
       04E3  parman.c:broadcastHandler
       04E5  parman.c:listeners
       04ED  candrv.c:rxMessage
       0817  candrv.c:canErrors
       0829  candrv.c:txbuff
       0B69  candrv.c:rxbuff
       0D3D  product.c:ptabHeader
       0D4D  putchar.c:msgbuf
       0DC7  __bss_end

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
<library>	[ _cprintf.s, memcpy.s, strcat.s, strcmp.s, strlen.s, asave.s, asr16.s, asr32.s, div16s.s, div16u.s, div32.s ]
[ div8u.s, elpm32.s, emul16s.s, emul32.s, gpop2.s, gpop3.s, gpop4.s, gpop5.s, gpush.s, gpushx.s, gpushy.s ]
[ gpushz.s, gpusha.s, gpushb.s, icall.s, icallx.s, lneg.s, longutil.s, lpm32.s, lsl16.s, lsl32.s, lsl8.s ]
[ lsr16.s, lsr32.s, lsr8.s, mpy16s.s, pmstruct.s, fpadd.s, fpadd1.s, fpsub1.s, fpdiv_new.s, fpmulnew.s ]
[ fpmul1.s, fputil.s, fpcmp.s, fpcmp1.s, fpcmp2.s, cmemcpyx.s, cstrcat.s, cstrcmp.s, cstrcpy.s, cstrlen.s ]
[ cstrncpy.s, cprintf.s, csprintf.s, atoi.s, ftoa.s, itoa.s, ltoa.s, ultoa.s, utoa.s, isdigit.s, islower.s ]
[ isprint.s, isspace.s, ctype.s, toupper.s, formatfp1.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x30

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

