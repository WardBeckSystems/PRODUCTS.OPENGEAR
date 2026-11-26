NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                        func_lit   0094   016C =    364. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0094  __func_lit_start
       0200  __func_lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             lit   0200   1B6E =   7022. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0200  __lit_start
       0214  _menuItems
       0433  _selector
       0436  _maxDevice
       0437  _productOids
       0441  _statusOids
       0461  _dtsInfoOids
       046B  _statusMenu
       0480  dbmenus.c:audioRoutingOids
       04D2  dbmenus.c:audioRouting2Oids
       0524  dbmenus.c:dtsMmSettingsOids
       055C  dbmenus.c:dtsMmSettings2Oids
       05AA  _configMenu
       05C6  dbmenus.c:cardMenu
       061B  dbparams.c:enableValues
       0623  dbparams.c:enableChoice
       0629  dbparams.c:fullNameStringParam
       0632  _productFullNameParam
       0640  dbparams.c:websiteStringParam
       0649  _supportWebsiteParam
       0657  dbparams.c:formatStringParam
       0660  _sdiFormatParam
       066E  dbparams.c:eAudioStringParam
       0677  _eAudioStatusParam
       0685  _stdAlarms
       0699  dbparams.c:stdAlarmTable
       069F  _sdiStandardIntParam
       06A7  _sdiStandardParam
       06B5  dbparams.c:audioGroupValues
       06C5  dbparams.c:audioGroupChoice
       06CB  dbparams.c:audioGroupIntParam
       06D3  _audioGroupParam
       06E1  dbparams.c:audioRoutSaveValues
       06E9  dbparams.c:audioRoutSaveChoice
       06EF  dbparams.c:audioRoutSaveIntParam
       06F7  _audioRoutSaveParam
       0705  dbparams.c:sep1StringParam
       070E  _separatorParam1
       071C  dbparams.c:hidStringParam
       0725  _hiddenParam
       0733  _dtsAlarms
       0747  dbparams.c:dtsAlarmTable
       074D  _dtsStatusIntParam
       0755  _dtsStatusParam
       0763  dbparams.c:inputHeaderStringParam
       076C  _inputHeaderParam
       077A  dbparams.c:outputHeaderStringParam
       0783  _outputHeaderParam
       0791  dbparams.c:dtsModelNoIntParam
       0799  _dtsModelNoParam
       07A7  dbparams.c:dtsSerialNoInt32Param
       07B1  _dtsSerialNoParam
       07BF  dbparams.c:dtsHardwareRevStringParam
       07C8  _dtsHardwareRevParam
       07D6  dbparams.c:dtsFirmwareRevStringParam
       07DF  _dtsFirmwareRevParam
       07ED  dbparams.c:dtsAlgorithmRevStringParam
       07F6  _dtsAlgorithmRevParam
       0804  dbparams.c:wbsLogoStringParam
       080D  _wbsLogoParam
       081B  dbparams.c:setPageStringParam
       0824  _setPageParam
       0832  dbparams.c:helpPageStringParam
       083B  _helpPageParam
       0849  dbparams.c:helpAudioGroupsStringParam
       0852  _helpAudioGroupsParam
       0860  dbparams.c:helpDashDisabledStringParam
       0869  _helpDashDisabledParam
       0877  dbparams.c:helpAudioSaveStringParam
       0880  _helpAudioSaveParam
       088E  dbparams.c:dtsMmOutModeValues
       0896  dbparams.c:dtsMmOutModeChoice
       089C  dbparams.c:dtsMmOutModeIntParam
       08A4  _dtsMmOutModeParam
       08B2  dbparams.c:dtsMmUmLfeCutValues
       08CA  dbparams.c:dtsMmUmLfeCutChoice
       08D0  dbparams.c:dtsMmUmLfeCutIntParam
       08D8  _dtsMmUmLfeCutParam
       08E6  dbparams.c:dtsMmDmLfeCutValues
       08FE  dbparams.c:dtsMmDmLfeCutChoice
       0904  dbparams.c:dtsMmDmLfeCutIntParam
       090C  _dtsMmDmLfeCutParam
       091A  dbparams.c:dtsMmSaveValues
       0922  dbparams.c:dtsMmSaveChoice
       0928  dbparams.c:dtsMmSaveIntParam
       0930  _dtsMmSaveParam
       093E  dbparams.c:helpMmOutputModeStringParam
       0947  _helpMmOutputModeParam
       0955  dbparams.c:helpMmUmLfeCutStringParam
       095E  _helpMmUmLfeCutParam
       096C  dbparams.c:helpMmDmLfeCutStringParam
       0975  _helpMmDmLfeCutParam
       0983  dbparams.c:helpDtsMmSaveStringParam
       098C  _helpDtsMmSaveParam
       099A  dbparams.c:dtsMmInSourceValues
       09A2  dbparams.c:dtsMmInSourceChoice
       09A8  dbparams.c:dtsMmInSourceIntParam
       09B0  _dtsMmInSourceParam
       09BE  dbparams.c:helpMmInSourceStringParam
       09C7  _helpMmInSourceParam
       09D5  _dbParams
       111E  main.c:monParams
       1225  _formatTable
       1270  _audioTable
       143D  _msgHandlers
       14EB  _productStringParam
       14F4  _productParam
       1502  _supplierStringParam
       150B  _supplierParam
       1519  _sernumStringParam
       1522  _sernumParam
       1530  _boardStringParam
       1539  _boardRevParam
       1547  _optionCardIntParam
       154F  _optionCardParam
       155D  _rearModuleStringParam
       1566  _rearModuleParam
       1574  _softwareStringParam
       157D  _softwareParam
       158B  _currentIntParam
       1593  _currentParam
       15A1  _voltageIntParam
       15A9  _voltageParam
       15B7  _ramIntParam
       15BF  _ramParam
       15CD  _headroomIntParam
       15D5  _headroomParam
       15E3  _eebankIntParam
       15EB  _eebankParam
       15F9  _lockValues
       1601  _lockChoice
       1607  _lockIntParam
       160F  _cardLockParam
       161D  _verbValues
       162D  _verbChoice
       1633  _verbIntParam
       163B  _verbosityParam
       173B  _alarmTableType
       174C  _intArrayType
       1763  _intChoiceType
       1779  _intConstraintObjectType
       177D  _intParamType
       1794  _intRangeType
       17A2  _stringParamType
       17B6  _stringArrayType
       17D0  _intRangeStepType
       17DE  _int32RangeStepType
       17ED  _int32ParamType
       1893  _crcTable
       1C55  __ctype
       1D6E  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   1D6E   01F2 =    498. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       1D6E  __idata_start
       1F60  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   1F60   E32A =  58154. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0FB0  __start
       0FB0  __text_start
       0FD0  _exit
       0FD1  _initAppTask
       0FD8  _signalAppTask
       0FDD  _setRunControl
       0FE0  _runAppTask
       0FE7  apptask.c:appInit
       0FE8  _configureAudioDemux
       1028  apptask.c:readExternalAudioStatus
       102A  apptask.c:hdAudioPairDetect
       103C  apptask.c:getEmbeddedAudioInfo
       1079  apptask.c:getExternalAudioInfo
       10AD  apptask.c:updateHardwareState
       10B7  apptask.c:updateStatusParams
       10B8  apptask.c:updateLeds
       112D  _updateDialnorm
       114E  _appTask
       1306  altera.c:alteraRWRegByte
       131F  _alteraSwapSignalReg
       1368  _alteraSwapFullReg
       13BB  _alteraInitRegIO
       13C4  _isAlteraReady
       13C7  _enableAltera
       13CA  _disableAltera
       13CD  _resetAltera
       13D8  altspi.c:alteraRWByte
       13F1  altspi.c:alteraReadWrite
       1401  _alteraRead
       1409  _alteraWrite
       1414  _alteraInitSpi
       141B  _getSupplyVoltage
       141E  _getCardCurrent
       1421  _getRearModuleId
       1431  _showVersion
       145F  cli.c:adcToBin
       1471  cli.c:showAdc
       1491  cli.c:displayAltReg
       14C0  cli.c:cmdAltRead
       14F3  cli.c:cmdAltWrite
       1559  cli.c:cmdAltDump
       1566  cli.c:displayDesReg
       159F  cli.c:cmdDesRead
       15C8  cli.c:cmdDesWrite
       1635  cli.c:cmdDesDump
       167B  cli.c:cmdDesVid
       1689  cli.c:displaySerReg
       16C2  cli.c:cmdSerRead
       16EB  cli.c:cmdSerWrite
       1758  cli.c:cmdSerDump
       17C9  cli.c:cmdSerVid
       17D7  cli.c:displayAesReg
       180D  cli.c:cmdAesRead
       183A  cli.c:cmdAesWrite
       18A5  cli.c:cmdAesDump
       18B7  cli.c:cmdAes1Read
       18C4  cli.c:cmdAes1Write
       18D1  cli.c:cmdAes1Dump
       18DE  cli.c:cmdAes2Read
       18EB  cli.c:cmdAes2Write
       18F8  cli.c:cmdAes2Dump
       1905  cli.c:appRun
       1912  cli.c:appPause
       191F  cli.c:appLoop
       192C  _initCli
       1932  cs8416.c:aesWriteByte
       1942  cs8416.c:aesReadByte
       1950  _cs8416Write
       197D  _cs8416Read
       19BE  _cs8416Enable
       19C0  _cs8416Disable
       19C2  _cs8416Reset
       19C7  _cs8416Init
       19F0  _initMenus
       19F6  dbparams.c:getSdiStandardAlarm
       19FF  _initParams
       1A0A  _wait2
       1A12  _initDtsSpi
       1A16  _isDtsSpiReady
       1A1C  dtsserial.c:Bytes_to_Integer
       1A7B  dtsserial.c:Bytes_to_Float
       1A8F  _spi_selectChip
       1B75  _spi_selectChip_fast
       1B8F  _spi_unselectChip
       1BCE  _spi_unselectChip_fast
       1BDD  _spi_write
       1DAB  _spi_write_fast
       1E52  _spi_read
       1FA8  _spi_read_fast
       2029  _spi_drv_writebytes
       2047  _spi_drv_readbytes
       2068  dtsserial.c:Master_Transfer
       20A5  _CalcCheckSum
       20ED  _Build_Master_write_message
       213B  _Get_ModelNumber
       215E  _Get_SerialNumber
       2183  _Get_HardwareREV
       21A6  _Get_FirmwareREV
       21CB  _Get_DTSAlgorithmREV
       21F0  _Set_OutputMode
       220E  _Get_OutputMode
       2234  _Set_LfeMode
       225A  _Get_LfeMode
       227F  _Set_MMR_UM_OutputLFECutoff
       22F7  _Set_MMR_DM_OutputLFECutoff
       236F  _Set_InputSource
       2395  _Get_MMR_Mode
       23BB  gspi.c:gspiSelect
       23C3  gspi.c:gspiWriteByte
       23DC  gspi.c:gspiWriteWord
       23EA  gspi.c:gspiReadByte
       23F8  gspi.c:gspiReadWord
       2408  _gspiWrite
       2419  _gspiRead
       242C  _gs2962Write
       243A  _gs2962Read
       2444  _gs2962Init
       244A  _gs2962Set3GLevel
       24BF  _gs2970Write
       24CD  _gs2970Read
       24D7  _gs2970Init
       24DD  gs2970.c:isSdiFormat
       24EE  _gs2970ReadVidInfo
       259D  _gs2970SetPayloadID
       25E9  _gs2970ReadHDAudioDetect
       25F1  _gs2970ReadSDAudioDetect
       25FF  _getHelpMmInSource
       261C  _getHelpMmOutputMode
       2639  _getHelpMmUmLfeCut
       2656  _getHelpMmDmLfeCut
       2673  _getHelpDtsMmSave
       2690  _getHelpAudioGroups
       26AD  _getHelpAudioSave
       26CA  _getHelpDashDisabled
       26E7  leds.c:setLedReg
       271B  _initLeds
       271E  _setAllLeds
       272D  _setSDLed
       2734  _setHDLed
       273B  _set3GLed
       2742  _setErrLed
       2749  _setVidLed
       274A  _setAudioLed
       2757  _setAesLed
       2764  _setMetaLed
       276B  _writeLedReg
       2776  _initPorts
       278F  _main
       2870  _rxParamReport
       288F  _rxOgpTime
       28B6  portcli.c:binString
       28E9  _cliRWPort
       293F  _cliAllPorts
       298D  _cliRWPin
       2A12  settings.c:readSW1
       2A15  settings.c:readSW2
       2A19  settings.c:readAudioGroups
       2A26  settings.c:readMmOutMode
       2A33  settings.c:readMmUmLfeCut
       2A47  settings.c:readMmDmLfeCut
       2A5B  settings.c:readMmInSource
       2A68  settings.c:loadSettingsFromEE
       2AAB  settings.c:saveRoutSettingsToEE
       2AB7  settings.c:saveDtsMmSettingsToEE
       2AD5  _initSettings
       2B2B  _updateSettings
       2BC3  _saveAllSettings
       2BC4  _isDashboardControlEnabled
       2BC7  _getDipSwitch
       2BCA  _getAudioGroups
       2BCE  _setAudioGroups
       2BD5  _getDolbySelector
       2BD9  _getDialnormSetting
       2BDD  _setAudioRoutSave
       2BEC  _getSW2
       2BEE  _getAudioRoutingMenuState
       2BF6  _getAudioRoutingMenu2State
       2BFE  _initDtsBoard
       2C9A  _getDtsMmOutMode
       2C9E  _setDtsMmOutMode
       2CBC  _getDtsMmMenuState
       2CC4  _getDtsMmUmLfeCut
       2CC8  _setDtsMmUmLfeCut
       2CE6  _getDtsMmDmLfeCut
       2CEA  _setDtsMmDmLfeCut
       2D08  _setDtsMmSave
       2D17  _getDtsMmMode
       2D1B  _getDtsMmLatency
       2D1F  _getDtsMmMenu2State
       2D27  _getDtsMmInSource
       2D2B  _setDtsMmInSource
       2D49  _getSdiStandard
       2D4E  _setSdiStandard
       2D63  _getSdiFormat
       2D68  _parseSdiFormat
       2E24  _setSdiFormat
       2E40  _getSdiFormatName
       2E78  _getDolbyStatus
       2E7D  _getAudioStatusString
       2FE8  _getDspAudioStatus
       3043  _setDolbyStatus
       3062  _setEmbFormat
       3090  _getRunStatus
       3094  _getSdoFormat
       3099  _getDtsStatus
       309E  _getDtsModelNo
       30BD  _getDtsSerialNo
       30F4  _getDtsHardwareRevString
       3134  _getDtsFirmwareRevString
       31A4  _getDtsAlgorithmRevString
       3214  _setDtsStatus
       3230  _initTaskList
       323F  _wait
       3247  _waitMillis
       3259  _INVERT_DATA
       3261  _INVERT_INT_DATA
       3266  _MIRROR
       3277  _displayByteReg
       32AF  _displayWordReg
       32E5  _getSoftwareRevString
       3303  _copyVidInfo
       3313  _resetAndInit
       3363  _resetIfNewLock
       3388  _serDesReset
       3392  _set1001Flag
       33A5  _set50Flag
       33CA  _aesGroupSelect
       33DB  _sdiFormatSelector
       3437  _sendUpmixIputMode
       3443  _resetSerDes
       345C  _serDesConflict
       34AF  _getResetHappened
       34B2  _setResetHappened
       34B5  _setupCan
       34D5  _initExtObjTable
       34DE  extobjcomm.c:getObjectByOid
       350E  extobjcomm.c:sendExternalObj
       3562  _rxGetExternalObj
       35A9  _initMenuComm
       35B0  _rxGetMenuSetName
       361D  _rxGetMenuCount
       3667  _rxGetMenuName
       36EF  _rxGetMenuOids
       3798  _rxGetMenuState
       380A  _sendMenuChangeTrap
       3825  parcomm.c:sendParamValue
       3858  parcomm.c:sendArrayElement
       389D  _rxGetNumParams
       38C3  _rxGetParamOids
       395E  _rxGetDescriptor
       39BC  _rxGetParamName
       3A27  _rxGetParam
       3A66  _rxSetParam
       3AAF  _rxSetRelative
       3AFA  _rxGetArrayElement
       3B42  _rxSetArrayElement
       3BA1  _reportToCan
       3BB0  _reportToBroadcast
       3BBF  _sendParamChangeTrap
       3BDC  _initParamManager
       3BEE  _swapParams
       3BF7  _setEditPermission
       3C02  _getEditPermission
       3C06  parman.c:checkPermission
       3C45  _setPermissionChecker
       3C54  _isParamEditable
       3C77  _isSavePending
       3C85  _getEEbank
       3C8A  _defaultParams
       3CA8  _defaultParamValue
       3CB9  _getNumParams
       3CBE  _getParams
       3CC3  _getParamByIndex
       3CD9  _getParamByOid
       3D0A  _getParamByTag
       3D3B  _addParamListener
       3D53  _setParamBroadcastHandler
       3D58  parman.c:notifyParamListeners
       3D78  _reportParamValue
       3D8A  _reportParamChange
       3D9B  _reportParamValueToBroadcast
       3DB3  _setParamValueAbs
       3DF0  _setParamElement
       3E31  _setParamValueRel
       3E65  _setParamValueInt
       3E8C  _displayParam
       3EB7  _displayParams
       3ED4  parman.c:getBankAddress
       3EE3  parman.c:getDataAddress
       3EEB  parman.c:eeReadUint
       3EFD  parman.c:readBankSequence
       3F04  parman.c:readBankCrc
       3F0D  parman.c:readBankLength
       3F16  parman.c:computeBankCrc
       3F4E  parman.c:verifyBank
       3F67  parman.c:findLastValidBank
       3F87  parman.c:recordTagChange
       3F91  parman.c:createSaveRecord
       3FB7  parman.c:computeDataCrc
       3FF2  parman.c:hasDataChanged
       4035  parman.c:saveParam
       4085  parman.c:startSaving
       40B0  parman.c:finishSaving
       4103  parman.c:loadFromBank
       4169  parman.c:loadParams
       417E  _eeSaveTask
       41B0  _initSnmpMap
       41DC  snmpmap.c:useUnused
       41DD  _rxGetMibBaseOid
       4211  snmpmap.c:findNamedOid
       422E  snmpmap.c:rxGetSnmpOid
       42B2  _rxGetMibObject
       42D3  _rxGetTrapObject
       42F4  _initStatusMonitor
       4301  _initStatusBroadcast
       430E  _reportStatus
       4350  _reportStatusToBroadcast
       4392  _getBoardInfo
       43B5  alarmtable.c:isAlarmSettingValid
       43B8  alarmtable.c:adjustAlarmSetting
       43C0  alarmtable.c:writeAlarmsToString
       4424  alarmtable.c:encodeAlarmTable
       4491  alarmtable.c:encodeAlarmTablePart
       44AD  _writeExternalObj
       44DD  intarray.c:getIntArrayIndex
       4502  intarray.c:getIntArrayElement
       451C  intarray.c:getIntArrayElementString
       454C  intarray.c:setIntArrayElement
       4580  intarray.c:nudgeIntArrayElement
       45BF  intarray.c:defaultIntArray
       45E1  intarray.c:encodeIntArray
       4605  intarray.c:readIntArrayFromBuffer
       463C  intarray.c:writeIntArrayToBuffer
       465D  intarray.c:readIntArrayElement
       467E  intarray.c:writeIntArrayElement
       4699  intarray.c:setIntArrayRelative
       46AD  intarray.c:setIntArrayToDefault
       46B8  intarray.c:getIntArrayToString
       46CC  intarray.c:getIntArraySize
       46D9  intchoice.c:findIndexOf
       46F8  intchoice.c:isValidForIntChoice
       4718  intchoice.c:adjustIntForChoice
       4754  intchoice.c:writeChoiceToString
       478A  intchoice.c:encodeIntChoice
       47E9  intchoice.c:encodeIntChoicePart
       487B  intconstobj.c:writeIntConstraintPart
       48CB  intparam.c:getIntParamValue
       48E4  intparam.c:getIntParamValueString
       4911  intparam.c:setIntParam
       4927  intparam.c:setIntParamValue
       4949  intparam.c:nudgeIntParam
       4984  intparam.c:defaultIntParam
       498F  intparam.c:encodeIntParam
       49B3  intparam.c:readIntParamValue
       49C8  intparam.c:writeIntParamValue
       49D8  intparam.c:setIntParamRelative
       49E4  intparam.c:setIntParamToDefault
       49EF  intparam.c:getIntParamToString
       49FB  intparam.c:getIntParamSize
       49FD  intrange.c:isValidForIntRange
       4A19  intrange.c:adjustIntInRange
       4A65  intrange.c:writeIntToString
       4A79  intrange.c:encodeIntRange
       4AAB  intrange.c:encodeIntRangePart
       4AD0  stringparam.c:getStringParamValue
       4B02  stringparam.c:getStringParamValueString
       4B0B  stringparam.c:setStringParam
       4B21  stringparam.c:setStringParamValue
       4B43  stringparam.c:defaultStringParam
       4B5E  stringparam.c:encodeStringParam
       4B82  stringparam.c:readStringParamValue
       4B90  stringparam.c:writeStringParamValue
       4BA1  stringparam.c:setStringParamRelative
       4BA2  stringparam.c:setStringParamToDefault
       4BAD  stringparam.c:getStringParamToString
       4BB9  stringparam.c:getStringParamSize
       4BC5  stringarray.c:getStringArrayNumElements
       4BD7  stringarray.c:getMaxElementSize
       4BDC  stringarray.c:getStringArrayDefaultElementValue
       4C13  stringarray.c:getStringArrayIndex
       4C37  stringarray.c:getStringArrayElement
       4C5D  stringarray.c:getStringArrayElementString
       4C70  stringarray.c:setStringArrayElement
       4CA4  stringarray.c:defaultStringArray
       4CD4  stringarray.c:encodeStringArray
       4CF8  stringarray.c:readStringArrayFromBuffer
       4D64  stringarray.c:writeStringArrayToBuffer
       4DA1  stringarray.c:readStringArrayElement
       4DD5  stringarray.c:writeStringArrayElement
       4E02  stringarray.c:setStringArrayRelative
       4E03  stringarray.c:setStringArrayToDefault
       4E1D  stringarray.c:getStringArrayToString
       4E3C  stringarray.c:getStringArraySize
       4E48  intrangestep.c:getStepsOf
       4E5E  intrangestep.c:getValueOf
       4E75  intrangestep.c:getMaxStepsOf
       4E8E  intrangestep.c:isValidForIntRange
       4EB7  intrangestep.c:adjustIntAsValid
       4EEB  intrangestep.c:writeIntToString
       4EFF  intrangestep.c:encodeIntRange
       4F31  intrangestep.c:encodeIntRangePart
       4F56  int32rangestep.c:getStepsOf
       4F7B  int32rangestep.c:getValueOf
       4FA0  int32rangestep.c:getMaxStepsOf
       4FC7  int32rangestep.c:isValidForIntRange
       5020  int32rangestep.c:adjustIntAsValid
       5065  int32rangestep.c:writeIntToString
       5082  int32rangestep.c:encodeIntRange
       50BB  int32rangestep.c:encodeIntRangePart
       50E2  _getParamName
       50EF  _getParamString
       5102  _readParamValue
       5119  _writeParamValue
       512C  _readParamElement
       5151  _writeParamElement
       5174  _setParamToDefault
       5185  _setParamRelative
       5198  _getParamSize
       51A9  _getParamType
       51B5  _parAccessReadWrite
       51B7  _parAccessReadOnly
       51B9  _writeParamDescriptor
       5229  int32param.c:getInt32ParamValue
       5242  int32param.c:getInt32ParamValueString
       527B  int32param.c:setInt32Param
       5297  int32param.c:setInt32ParamValue
       52CA  int32param.c:nudgeInt32Param
       5321  int32param.c:defaultInt32Param
       5331  int32param.c:encodeInt32Param
       5355  int32param.c:readInt32ParamValue
       5375  int32param.c:writeInt32ParamValue
       538F  int32param.c:setInt32ParamRelative
       539B  int32param.c:setInt32ParamToDefault
       53A6  int32param.c:getInt32ParamToString
       53B2  int32param.c:getInt32ParamSize
       53B4  _getAdcValue
       53CF  _getAdcBin
       53E0  _getAdcLetter
       53F1  _getSlotID
       53F6  _getRearModuleType
       53F9  _getOptionCardType
       53FC  _getBoardType
       53FF  _getBoardIssue
       5402  _getBoardRevision
       5405  _writeUint
       540F  _readUint
       5417  _writeUlong
       542E  _readUlong
       5459  _writeFloat
       5468  _readFloat
       547B  _initRearModule
       5484  _getRearModuleName
       54F4  _rxAvail
       54FD  _canInit
       5569  _setCanTaskID
       556C  candrv.c:enableRxMob
       559A  candrv.c:disableRxMob
       55AD  _findRxAddress
       55C1  _canAddRxAddress
       55EA  _canRemoveRxAddress
       5602  _canClearErrors
       5629  _canErrorReport
       566C  _canClearBuffers
       5679  _canResetMob
       5694  _canISR
       57CE  _canTxSpace
       57E6  _canSetRxHandler
       57EB  candrv.c:getRxHandler
       57F0  candrv.c:startTx
       5840  _queueTx
       5880  _canSend
       592A  _clearRxMessage
       5933  _getEmptyRxMessage
       5952  _getRxMessageOf
       5977  _getRxMessageForAddr
       5994  _clearOldRxMessages
       59B2  _receiveFrame
       5AE3  _canReceive
       5B25  _flagUnusedArguments
       5B27  _flagUnusedArgument
       5B2A  _clockInit
       5B37  _timer_isr
       5B52  clock.c:getSubsec
       5B5A  clock.c:resetSubsec
       5B64  _updateClock
       5BA5  _setClock
       5BBA  _getSecond
       5BBD  _getClock
       5BCD  _getUpTime
       5BDA  _getTickCount
       5BE2  _setTickHandler
       5BE7  _getSystemTime
       5C4A  _getElapsedTime
       5CCC  _initCliMenu
       5CDA  _setUploadHandler
       5CDF  _showCliMenu
       5D16  command.c:showError
       5D25  _showPrompt
       5D29  _processLine
       5D97  _getMessageCrc
       5DC0  _getByteCrc
       5DD7  _eeprom_isr
       5E24  eeprom.c:_eepromLimit
       5E39  _isEepromReady
       5E47  _startEepromWrite
       5E77  _eepromReadByte
       5E7E  __eepromWriteByte
       5E86  _eepromWriteByte
       5E94  _eepromRead
       5EB1  _eepromWrite
       5ECE  _eepromCompare
       5EF7  _setLogVerbosity
       5F03  _getLogVerbosity
       5F07  _errlog
       5F3B  gearos.c:osIdleTask
       5F48  gearos.c:osGetTask
       5F74  _osInit
       5F9A  _osSetIdleTask
       5F9F  _osSignal
       5FB7  _osGetTaskID
       5FDA  _osRun
       5FE7  _headroomCounter
       6016  _getHeadroom
       601B  hexio.c:parseNibble
       602C  _parseByte
       6047  _parseHex
       6081  _setOgpLocalAddr
       6086  _getOgpLocalAddr
       6089  _isOgpLocalAddr
       6098  _setOgpSender
       609D  _ogpInit
       60A7  _ogpSendMessage
       60C7  _ogpSendReply
       60DE  _ogpSendErrorMessage
       60F2  _ogpSendTrap
       6101  _ogpSendRestartTrap
       610A  _reboot
       6120  _readFlashBytes
       6146  _readFlashString
       617B  _copyConstString
       61A0  _readSupplierName
       61C7  _getSupplierName
       61E0  _readHardwareType
       61F5  _getHardwareType
       6206  _readProductType
       622B  _getProductType
       6244  _readSerialNumber
       6259  _getSerialNumber
       6270  _readMibBaseOid
       6285  _getMibBaseOid
       62A5  _readProductName
       62C1  _getProductName
       62DA  _getCardDescriptor
       62EA  _isSupportedUpgrade
       62FD  _setBaseProductInfo
       6340  putchar.c:ogpPutc
       6383  _putchar$device_specific$
       638C  _debugMsgHandler
       638D  _cmdMsgHandler
       63A6  _initRxMsgProc
       63B4  _getRxMessageCount
       63B7  _rxMsgProc
       6406  _initStackCheck
       641D  _runStackCheck
       6446  _getStackMargin
       645B  _strtrim
       648F  _strparse
       6507  _strequal
       651A  timers.c:updateTaskTimers
       6546  _resetTaskTimer
       6563  timers.c:updateOneShots
       6596  _updateTimers
       6599  _initTaskTimers
       65CB  _startOneShot
       65FC  _spinDelay
       660B  _hasAlteraProgStart
       660E  _sendUpgradeWait
       662A  upgrade.c:isCompatibleProduct
       6642  _startUpgrade
       66D0  _upgradePage
       6746  _verifyUpgrade
       6799  _rebootApp
       67BB  _wdgDisable
       67C2  _wdgEnable
       67CA  _wdgPing
       67CC  _asMain
       67CF  _asInit
       6848  _asProgramStart
       6869  _asProgramDone
       68BA  _asProg
       6A09  _asIsEraseComplete
       6A30  _asBulkErase
       6A67  _asVerify
       6B24  _asProgramByteLsb
       6B5A  _asProgramByteMsb
       6B72  _asReadByteLsb
       6BB5  _asReadByteMsb
       6BC7  _asLsbToMsb
       6BF0  _atmelReadPin
       6C34  _atmelWrite
       6C52  _atmelIOPortInit
       6CFE  __cprint
       7202  _memcpy
       7210  _strcat
       721D  _strcmp
       722A  _strlen
       7236  push_arg4
       7238  push_arg2
       723B  asr16
       7242  asr32
       724E  mod16s
       7252  div16s
       726C  mod16u
       726E  div16u
       726F  xdiv16u
       7288  div32u
       728A  mod32u
       728E  div32s
       7290  mod32s
       72BC  long_div_prolog
       72CF  long_div_epilog
       72DF  tst_R16_R19
       72E4  tst_R24_R27
       72E9  neg_R24_R27
       72F2  mod8u
       72F4  div8u
       72F5  xdiv8u
       730A  elpm32
       731E  empy16s
       732E  empy32u
       732E  empy32s
       7362  pop_xgset003C
       7367  pop_xgset00FC
       736E  pop_xgset30FC
       7377  pop_xgsetF0FC
       7382  push_xgsetF0FC
       7384  push_xgset30FC
       7386  push_xgset00FC
       7388  push_xgset003C
       738D  push_xgset300C
       7392  pop_xgset300C
       7397  push_xgsetF000
       739C  pop_xgsetF000
       73A1  push_xgsetF00C
       73A8  pop_xgsetF00C
       73AF  push_xgset303C
       73B6  pop_xgset303C
       73BD  push_xgsetF03C
       73C6  pop_xgsetF03C
       73CF  xicall
       73D8  xicallx
       73E1  neg32
       73EA  long_prolog
       73F8  long_epilog
       7403  tstzero1
       7409  tstzero2
       740F  lpm32
       7423  lsl16
       742A  lsl32
       7436  lsl8
       743C  lsr16
       7443  lsr32
       744F  lsr8
       7455  mpy16s
       7469  asgncblk
       7482  fpsub
       7484  fpadd
       7485  fpadd_alt
       74EA  fpadd1
       74F4  fpsub1
       74FE  fpdiv1
       7507  fpdiv2
       7511  fpdiv1x
       751D  fpdiv2x
       75AE  fpmul
       75F5  fpmul1
       75FF  unpacks
       7607  tstR16_R19
       760F  unpacku
       7624  normalize_and_pack
       7652  pack
       765C  fpneg
       7663  fpneg2
       7669  saveR8toR25
       7678  restoreR8toR25
       7687  fpcmp
       7694  fpcmp1
       769F  fpcmp2
       76AB  _cmemcpyx
       76B7  _cstrcat
       76C5  _cstrcmp
       76D4  _cstrcpy
       76DE  _cstrlen
       76EB  _cstrncpy
       76FF  _cprintf
       771E  __csdepi
       7728  _csprintf
       7753  _atoi
       77AA  _ftoa
       7970  _itoa
       79F7  _ltoa
       7ACB  _ultoa
       7B4E  _utoa
       7BA7  _isdigit
       7BB5  _islower
       7BC3  _isprint
       7BD1  _isspace
       7BDF  _toupper
       7BF6  __FormatFP_1
       8145  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   01F2 =    498. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  __data_start
       0100  apptask.c:aud1
       0104  apptask.c:aud2
       0108  apptask.c:aud3
       010C  apptask.c:aud4
       0110  apptask.c:embAudFmt
       0114  apptask.c:loopAfterReset
       0115  apptask.c:appTaskID
       0116  apptask.c:runCtrl
       0117  apptask.c:pDialnorm
       0118  dtsserial.c:spi_tx_len
       0119  _helpAudioGroups
       011D  _helpAudioSave
       0123  _helpDashDisabled
       0127  _helpMmInSource
       012F  _helpMmOutputMode
       0137  _helpMmUmLfeCut
       013B  _helpMmDmLfeCut
       013F  _helpDtsMmSave
       014B  leds.c:ledReg1
       014C  leds.c:ledReg2
       014D  _outport
       015B  _inport
       0169  _portdir
       0177  settings.c:dashboardEnabled
       0178  settings.c:dipsEnabled
       0179  settings.c:settingsInit
       017A  settings.c:dipSwitch
       017B  settings.c:dipSwitch2
       017C  settings.c:audioGroups
       017D  settings.c:dolbySelector
       017E  settings.c:dialnormSetting
       017F  settings.c:audioRoutingMenuState
       0180  settings.c:dtsMmOutMode
       0181  settings.c:dtsMmUmLfeCut
       0182  settings.c:dtsMmDmLfeCut
       0183  settings.c:dtsMmMode
       0184  settings.c:dtsMmLatency
       0185  settings.c:dtsMmInSource
       0186  settings.c:dtsMmMenuState
       0187  sigstat.c:sdiFormat
       0189  sigstat.c:sdiStandard
       018B  sigstat.c:sdiStatus
       018D  sigstat.c:dolbyStatus
       018F  sigstat.c:embFormat
       0191  sigstat.c:dspAudio
       0199  sigstat.c:dtsStatus
       019B  sigstat.c:dtsModelNo
       019D  sigstat.c:dtsSerialNo
       01A1  sigstat.c:dtsHardRevMaj
       01A2  sigstat.c:dtsHardRevMin
       01A3  sigstat.c:dtsFirmRevMaj
       01A4  sigstat.c:dtsFirmRevMin
       01A5  sigstat.c:dtsFirmRevRel
       01A6  sigstat.c:dtsAlgRevMaj
       01A7  sigstat.c:dtsAlgRevMin
       01A8  sigstat.c:dtsAlgRevRel
       01A9  sigstat.c:embAudioFormat
       01AD  sigstat.c:embAudioGroups
       01AE  sigstat.c:runStatus
       01AF  sigstat.c:sdoFormat
       01B1  _osTaskList
       01C0  _osTimers
       01D5  wbsutils.c:goInReset
       01D6  wbsutils.c:wentInReset
       01D7  wbsutils.c:resetHappened
       01D8  extobjcomm.c:objects
       01DA  extobjcomm.c:numObjects
       01DC  menucomm.c:menuGroups
       01DE  menucomm.c:numGroups
       01DF  parman.c:params
       01E1  parman.c:numParams
       01E3  parman.c:editPermission
       01E4  parman.c:numListeners
       01E5  parman.c:tagChanged
       01E6  parman.c:ticksSinceChange
       01E7  parman.c:savingNow
       01E8  parman.c:currBank
       01E9  parman.c:saveBank
       01EA  parman.c:bankSeq
       01EC  parman.c:saveIndex
       01EE  parman.c:saveOffset
       01F0  parman.c:saveCrc
       01F2  parman.c:isEditPermitted
       01F4  parman.c:tick
       01F5  snmpmap.c:mibOids
       01F7  snmpmap.c:mibCount
       01F9  snmpmap.c:trapOids
       01FB  snmpmap.c:trapCount
       01FD  statmon.c:params
       01FF  statmon.c:numPars
       0200  statmon.c:broadcastParams
       0202  statmon.c:numBroadcastPars
       0203  statmon.c:tick
       0205  statmon.c:broadcastTick
       0207  board.c:m_rearMoudleId
       0209  board.c:m_rmLength_i
       020B  candrv.c:rxrp
       020C  candrv.c:rxwp
       020D  candrv.c:txrp
       020E  candrv.c:txwp
       020F  candrv.c:rxAddr
       0213  candrv.c:txmob
       0214  candrv.c:txState
       0215  candrv.c:rxHandler
       0217  candrv.c:canTaskID
       0218  candrv.c:ackErrSinceTx
       0219  clock.c:bootTime
       021D  clock.c:secSinceBoot
       0221  clock.c:subsec
       0223  clock.c:tickCount
       0225  clock.c:sectick
       0226  clock.c:tickFunc
       0228  clock.c:prevTick
       022A  command.c:menu
       022C  command.c:menuSize
       022D  command.c:uploadHandler
       022F  eeprom.c:asyncSource
       0231  eeprom.c:asyncDest
       0233  eeprom.c:asyncCount
       0235  errlog.c:verbosity
       0236  errlog.c:vlabel
       023E  gearos.c:taskmax
       023F  gearos.c:tasks
       0241  gearos.c:idletask
       0243  headroom.c:headroom
       0245  headroom.c:count
       0247  headroom.c:prev
       0248  ogp.c:sender
       024A  ogp.c:localAddr
       024B  product.c:supplierName
       024D  product.c:productType
       024F  product.c:cardDescriptor
       0251  product.c:mibBaseOid
       0253  product.c:upgradesAllowed
       0254  product.c:ptabOk
       0255  putchar.c:count
       0256  rxmsgproc.c:dispatchTable
       0258  rxmsgproc.c:numHandlers
       0259  rxmsgproc.c:msgCount
       025A  timers.c:numTimers
       025B  timers.c:taskTimers
       025D  timers.c:oneShots
       025F  upgrade.c:alteraProgStart
       0260  upgrade.c:alteraProgComplete
       0261  upgrade.c:alteraEraseStart
       0262  upgrade.c:alteraEraseComplete
       0263  upgrade.c:alteraProgReady
       0264  upgrade.c:pageVerified
       0265  upgrade.c:alteraProgVerified
       02F2  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   02F2   0AEF =   2799. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       02F2  __bss_start
       02F2  apptask.c:signalReg
       02F3  apptask.c:desResetStatus
       02F4  apptask.c:serResetStatus
       02F5  dtsserial.c:spi_data
       03F5  wbsutils.c:desLock
       03F7  wbsutils.c:serLock
       03F9  wbsutils.c:serReg
       03FB  wbsutils.c:desReg
       03FD  parman.c:saveBuffer
       04FD  parman.c:broadcastHandler
       04FF  parman.c:listeners
       0507  candrv.c:rxMessage
       0831  candrv.c:canErrors
       0843  candrv.c:txbuff
       0B83  candrv.c:rxbuff
       0D57  product.c:ptabHeader
       0D67  putchar.c:msgbuf
       0DE1  __bss_end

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

