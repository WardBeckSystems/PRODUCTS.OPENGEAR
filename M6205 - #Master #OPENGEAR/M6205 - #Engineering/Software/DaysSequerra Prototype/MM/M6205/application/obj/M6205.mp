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
                             lit   0200   1B70 =   7024. bytes (rel,con,rom)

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
       1227  _formatTable
       1272  _audioTable
       143F  _msgHandlers
       14ED  _productStringParam
       14F6  _productParam
       1504  _supplierStringParam
       150D  _supplierParam
       151B  _sernumStringParam
       1524  _sernumParam
       1532  _boardStringParam
       153B  _boardRevParam
       1549  _optionCardIntParam
       1551  _optionCardParam
       155F  _rearModuleStringParam
       1568  _rearModuleParam
       1576  _softwareStringParam
       157F  _softwareParam
       158D  _currentIntParam
       1595  _currentParam
       15A3  _voltageIntParam
       15AB  _voltageParam
       15B9  _ramIntParam
       15C1  _ramParam
       15CF  _headroomIntParam
       15D7  _headroomParam
       15E5  _eebankIntParam
       15ED  _eebankParam
       15FB  _lockValues
       1603  _lockChoice
       1609  _lockIntParam
       1611  _cardLockParam
       161F  _verbValues
       162F  _verbChoice
       1635  _verbIntParam
       163D  _verbosityParam
       173D  _alarmTableType
       174E  _intArrayType
       1765  _intChoiceType
       177B  _intConstraintObjectType
       177F  _intParamType
       1796  _intRangeType
       17A4  _stringParamType
       17B8  _stringArrayType
       17D2  _intRangeStepType
       17E0  _int32RangeStepType
       17EF  _int32ParamType
       1895  _crcTable
       1C57  __ctype
       1D70  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   1D70   01F2 =    498. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       1D70  __idata_start
       1F62  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   1F62   E32A =  58154. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0FB1  __start
       0FB1  __text_start
       0FD1  _exit
       0FD2  _initAppTask
       0FD9  _signalAppTask
       0FDE  _setRunControl
       0FE1  _runAppTask
       0FE8  apptask.c:appInit
       0FE9  _configureAudioDemux
       1029  apptask.c:readExternalAudioStatus
       102B  apptask.c:hdAudioPairDetect
       103D  apptask.c:getEmbeddedAudioInfo
       107A  apptask.c:getExternalAudioInfo
       10AE  apptask.c:updateHardwareState
       10B8  apptask.c:updateStatusParams
       10B9  apptask.c:updateLeds
       112E  _updateDialnorm
       114F  _appTask
       1307  altera.c:alteraRWRegByte
       1320  _alteraSwapSignalReg
       1369  _alteraSwapFullReg
       13BC  _alteraInitRegIO
       13C5  _isAlteraReady
       13C8  _enableAltera
       13CB  _disableAltera
       13CE  _resetAltera
       13D9  altspi.c:alteraRWByte
       13F2  altspi.c:alteraReadWrite
       1402  _alteraRead
       140A  _alteraWrite
       1415  _alteraInitSpi
       141C  _getSupplyVoltage
       141F  _getCardCurrent
       1422  _getRearModuleId
       1432  _showVersion
       1460  cli.c:adcToBin
       1472  cli.c:showAdc
       1492  cli.c:displayAltReg
       14C1  cli.c:cmdAltRead
       14F4  cli.c:cmdAltWrite
       155A  cli.c:cmdAltDump
       1567  cli.c:displayDesReg
       15A0  cli.c:cmdDesRead
       15C9  cli.c:cmdDesWrite
       1636  cli.c:cmdDesDump
       167C  cli.c:cmdDesVid
       168A  cli.c:displaySerReg
       16C3  cli.c:cmdSerRead
       16EC  cli.c:cmdSerWrite
       1759  cli.c:cmdSerDump
       17CA  cli.c:cmdSerVid
       17D8  cli.c:displayAesReg
       180E  cli.c:cmdAesRead
       183B  cli.c:cmdAesWrite
       18A6  cli.c:cmdAesDump
       18B8  cli.c:cmdAes1Read
       18C5  cli.c:cmdAes1Write
       18D2  cli.c:cmdAes1Dump
       18DF  cli.c:cmdAes2Read
       18EC  cli.c:cmdAes2Write
       18F9  cli.c:cmdAes2Dump
       1906  cli.c:appRun
       1913  cli.c:appPause
       1920  cli.c:appLoop
       192D  _initCli
       1933  cs8416.c:aesWriteByte
       1943  cs8416.c:aesReadByte
       1951  _cs8416Write
       197E  _cs8416Read
       19BF  _cs8416Enable
       19C1  _cs8416Disable
       19C3  _cs8416Reset
       19C8  _cs8416Init
       19F1  _initMenus
       19F7  dbparams.c:getSdiStandardAlarm
       1A00  _initParams
       1A0B  _wait2
       1A13  _initDtsSpi
       1A17  _isDtsSpiReady
       1A1D  dtsserial.c:Bytes_to_Integer
       1A7C  dtsserial.c:Bytes_to_Float
       1A90  _spi_selectChip
       1B76  _spi_selectChip_fast
       1B90  _spi_unselectChip
       1BCF  _spi_unselectChip_fast
       1BDE  _spi_write
       1DAC  _spi_write_fast
       1E53  _spi_read
       1FA9  _spi_read_fast
       202A  _spi_drv_writebytes
       2048  _spi_drv_readbytes
       2069  dtsserial.c:Master_Transfer
       20A6  _CalcCheckSum
       20EE  _Build_Master_write_message
       213C  _Get_ModelNumber
       215F  _Get_SerialNumber
       2184  _Get_HardwareREV
       21A7  _Get_FirmwareREV
       21CC  _Get_DTSAlgorithmREV
       21F1  _Set_OutputMode
       220F  _Get_OutputMode
       2235  _Set_LfeMode
       225B  _Get_LfeMode
       2280  _Set_MMR_UM_OutputLFECutoff
       22F8  _Set_MMR_DM_OutputLFECutoff
       2370  _Set_InputSource
       2396  _Get_MMR_Mode
       23BC  gspi.c:gspiSelect
       23C4  gspi.c:gspiWriteByte
       23DD  gspi.c:gspiWriteWord
       23EB  gspi.c:gspiReadByte
       23F9  gspi.c:gspiReadWord
       2409  _gspiWrite
       241A  _gspiRead
       242D  _gs2962Write
       243B  _gs2962Read
       2445  _gs2962Init
       244B  _gs2962Set3GLevel
       24C0  _gs2970Write
       24CE  _gs2970Read
       24D8  _gs2970Init
       24DE  gs2970.c:isSdiFormat
       24EF  _gs2970ReadVidInfo
       259E  _gs2970SetPayloadID
       25EA  _gs2970ReadHDAudioDetect
       25F2  _gs2970ReadSDAudioDetect
       2600  _getHelpMmInSource
       261D  _getHelpMmOutputMode
       263A  _getHelpMmUmLfeCut
       2657  _getHelpMmDmLfeCut
       2674  _getHelpDtsMmSave
       2691  _getHelpAudioGroups
       26AE  _getHelpAudioSave
       26CB  _getHelpDashDisabled
       26E8  leds.c:setLedReg
       271C  _initLeds
       271F  _setAllLeds
       272E  _setSDLed
       2735  _setHDLed
       273C  _set3GLed
       2743  _setErrLed
       274A  _setVidLed
       274B  _setAudioLed
       2758  _setAesLed
       2765  _setMetaLed
       276C  _writeLedReg
       2777  _initPorts
       2790  _main
       2871  _rxParamReport
       2890  _rxOgpTime
       28B7  portcli.c:binString
       28EA  _cliRWPort
       2940  _cliAllPorts
       298E  _cliRWPin
       2A13  settings.c:readSW1
       2A16  settings.c:readSW2
       2A1A  settings.c:readAudioGroups
       2A27  settings.c:readMmOutMode
       2A34  settings.c:readMmUmLfeCut
       2A48  settings.c:readMmDmLfeCut
       2A5C  settings.c:readMmInSource
       2A69  settings.c:loadSettingsFromEE
       2AAC  settings.c:saveRoutSettingsToEE
       2AB8  settings.c:saveDtsMmSettingsToEE
       2AD6  _initSettings
       2B2C  _updateSettings
       2BC4  _saveAllSettings
       2BC5  _isDashboardControlEnabled
       2BC8  _getDipSwitch
       2BCB  _getAudioGroups
       2BCF  _setAudioGroups
       2BD6  _getDolbySelector
       2BDA  _getDialnormSetting
       2BDE  _setAudioRoutSave
       2BED  _getSW2
       2BEF  _getAudioRoutingMenuState
       2BF7  _getAudioRoutingMenu2State
       2BFF  _initDtsBoard
       2C9B  _getDtsMmOutMode
       2C9F  _setDtsMmOutMode
       2CBD  _getDtsMmMenuState
       2CC5  _getDtsMmUmLfeCut
       2CC9  _setDtsMmUmLfeCut
       2CE7  _getDtsMmDmLfeCut
       2CEB  _setDtsMmDmLfeCut
       2D09  _setDtsMmSave
       2D18  _getDtsMmMode
       2D1C  _getDtsMmLatency
       2D20  _getDtsMmMenu2State
       2D28  _getDtsMmInSource
       2D2C  _setDtsMmInSource
       2D4A  _getSdiStandard
       2D4F  _setSdiStandard
       2D64  _getSdiFormat
       2D69  _parseSdiFormat
       2E25  _setSdiFormat
       2E41  _getSdiFormatName
       2E79  _getDolbyStatus
       2E7E  _getAudioStatusString
       2FE9  _getDspAudioStatus
       3044  _setDolbyStatus
       3063  _setEmbFormat
       3091  _getRunStatus
       3095  _getSdoFormat
       309A  _getDtsStatus
       309F  _getDtsModelNo
       30BE  _getDtsSerialNo
       30F5  _getDtsHardwareRevString
       3135  _getDtsFirmwareRevString
       31A5  _getDtsAlgorithmRevString
       3215  _setDtsStatus
       3231  _initTaskList
       3240  _wait
       3248  _waitMillis
       325A  _INVERT_DATA
       3262  _INVERT_INT_DATA
       3267  _MIRROR
       3278  _displayByteReg
       32B0  _displayWordReg
       32E6  _getSoftwareRevString
       3304  _copyVidInfo
       3314  _resetAndInit
       3364  _resetIfNewLock
       3389  _serDesReset
       3393  _set1001Flag
       33A6  _set50Flag
       33CB  _aesGroupSelect
       33DC  _sdiFormatSelector
       3438  _sendUpmixIputMode
       3444  _resetSerDes
       345D  _serDesConflict
       34B0  _getResetHappened
       34B3  _setResetHappened
       34B6  _setupCan
       34D6  _initExtObjTable
       34DF  extobjcomm.c:getObjectByOid
       350F  extobjcomm.c:sendExternalObj
       3563  _rxGetExternalObj
       35AA  _initMenuComm
       35B1  _rxGetMenuSetName
       361E  _rxGetMenuCount
       3668  _rxGetMenuName
       36F0  _rxGetMenuOids
       3799  _rxGetMenuState
       380B  _sendMenuChangeTrap
       3826  parcomm.c:sendParamValue
       3859  parcomm.c:sendArrayElement
       389E  _rxGetNumParams
       38C4  _rxGetParamOids
       395F  _rxGetDescriptor
       39BD  _rxGetParamName
       3A28  _rxGetParam
       3A67  _rxSetParam
       3AB0  _rxSetRelative
       3AFB  _rxGetArrayElement
       3B43  _rxSetArrayElement
       3BA2  _reportToCan
       3BB1  _reportToBroadcast
       3BC0  _sendParamChangeTrap
       3BDD  _initParamManager
       3BEF  _swapParams
       3BF8  _setEditPermission
       3C03  _getEditPermission
       3C07  parman.c:checkPermission
       3C46  _setPermissionChecker
       3C55  _isParamEditable
       3C78  _isSavePending
       3C86  _getEEbank
       3C8B  _defaultParams
       3CA9  _defaultParamValue
       3CBA  _getNumParams
       3CBF  _getParams
       3CC4  _getParamByIndex
       3CDA  _getParamByOid
       3D0B  _getParamByTag
       3D3C  _addParamListener
       3D54  _setParamBroadcastHandler
       3D59  parman.c:notifyParamListeners
       3D79  _reportParamValue
       3D8B  _reportParamChange
       3D9C  _reportParamValueToBroadcast
       3DB4  _setParamValueAbs
       3DF1  _setParamElement
       3E32  _setParamValueRel
       3E66  _setParamValueInt
       3E8D  _displayParam
       3EB8  _displayParams
       3ED5  parman.c:getBankAddress
       3EE4  parman.c:getDataAddress
       3EEC  parman.c:eeReadUint
       3EFE  parman.c:readBankSequence
       3F05  parman.c:readBankCrc
       3F0E  parman.c:readBankLength
       3F17  parman.c:computeBankCrc
       3F4F  parman.c:verifyBank
       3F68  parman.c:findLastValidBank
       3F88  parman.c:recordTagChange
       3F92  parman.c:createSaveRecord
       3FB8  parman.c:computeDataCrc
       3FF3  parman.c:hasDataChanged
       4036  parman.c:saveParam
       4086  parman.c:startSaving
       40B1  parman.c:finishSaving
       4104  parman.c:loadFromBank
       416A  parman.c:loadParams
       417F  _eeSaveTask
       41B1  _initSnmpMap
       41DD  snmpmap.c:useUnused
       41DE  _rxGetMibBaseOid
       4212  snmpmap.c:findNamedOid
       422F  snmpmap.c:rxGetSnmpOid
       42B3  _rxGetMibObject
       42D4  _rxGetTrapObject
       42F5  _initStatusMonitor
       4302  _initStatusBroadcast
       430F  _reportStatus
       4351  _reportStatusToBroadcast
       4393  _getBoardInfo
       43B6  alarmtable.c:isAlarmSettingValid
       43B9  alarmtable.c:adjustAlarmSetting
       43C1  alarmtable.c:writeAlarmsToString
       4425  alarmtable.c:encodeAlarmTable
       4492  alarmtable.c:encodeAlarmTablePart
       44AE  _writeExternalObj
       44DE  intarray.c:getIntArrayIndex
       4503  intarray.c:getIntArrayElement
       451D  intarray.c:getIntArrayElementString
       454D  intarray.c:setIntArrayElement
       4581  intarray.c:nudgeIntArrayElement
       45C0  intarray.c:defaultIntArray
       45E2  intarray.c:encodeIntArray
       4606  intarray.c:readIntArrayFromBuffer
       463D  intarray.c:writeIntArrayToBuffer
       465E  intarray.c:readIntArrayElement
       467F  intarray.c:writeIntArrayElement
       469A  intarray.c:setIntArrayRelative
       46AE  intarray.c:setIntArrayToDefault
       46B9  intarray.c:getIntArrayToString
       46CD  intarray.c:getIntArraySize
       46DA  intchoice.c:findIndexOf
       46F9  intchoice.c:isValidForIntChoice
       4719  intchoice.c:adjustIntForChoice
       4755  intchoice.c:writeChoiceToString
       478B  intchoice.c:encodeIntChoice
       47EA  intchoice.c:encodeIntChoicePart
       487C  intconstobj.c:writeIntConstraintPart
       48CC  intparam.c:getIntParamValue
       48E5  intparam.c:getIntParamValueString
       4912  intparam.c:setIntParam
       4928  intparam.c:setIntParamValue
       494A  intparam.c:nudgeIntParam
       4985  intparam.c:defaultIntParam
       4990  intparam.c:encodeIntParam
       49B4  intparam.c:readIntParamValue
       49C9  intparam.c:writeIntParamValue
       49D9  intparam.c:setIntParamRelative
       49E5  intparam.c:setIntParamToDefault
       49F0  intparam.c:getIntParamToString
       49FC  intparam.c:getIntParamSize
       49FE  intrange.c:isValidForIntRange
       4A1A  intrange.c:adjustIntInRange
       4A66  intrange.c:writeIntToString
       4A7A  intrange.c:encodeIntRange
       4AAC  intrange.c:encodeIntRangePart
       4AD1  stringparam.c:getStringParamValue
       4B03  stringparam.c:getStringParamValueString
       4B0C  stringparam.c:setStringParam
       4B22  stringparam.c:setStringParamValue
       4B44  stringparam.c:defaultStringParam
       4B5F  stringparam.c:encodeStringParam
       4B83  stringparam.c:readStringParamValue
       4B91  stringparam.c:writeStringParamValue
       4BA2  stringparam.c:setStringParamRelative
       4BA3  stringparam.c:setStringParamToDefault
       4BAE  stringparam.c:getStringParamToString
       4BBA  stringparam.c:getStringParamSize
       4BC6  stringarray.c:getStringArrayNumElements
       4BD8  stringarray.c:getMaxElementSize
       4BDD  stringarray.c:getStringArrayDefaultElementValue
       4C14  stringarray.c:getStringArrayIndex
       4C38  stringarray.c:getStringArrayElement
       4C5E  stringarray.c:getStringArrayElementString
       4C71  stringarray.c:setStringArrayElement
       4CA5  stringarray.c:defaultStringArray
       4CD5  stringarray.c:encodeStringArray
       4CF9  stringarray.c:readStringArrayFromBuffer
       4D65  stringarray.c:writeStringArrayToBuffer
       4DA2  stringarray.c:readStringArrayElement
       4DD6  stringarray.c:writeStringArrayElement
       4E03  stringarray.c:setStringArrayRelative
       4E04  stringarray.c:setStringArrayToDefault
       4E1E  stringarray.c:getStringArrayToString
       4E3D  stringarray.c:getStringArraySize
       4E49  intrangestep.c:getStepsOf
       4E5F  intrangestep.c:getValueOf
       4E76  intrangestep.c:getMaxStepsOf
       4E8F  intrangestep.c:isValidForIntRange
       4EB8  intrangestep.c:adjustIntAsValid
       4EEC  intrangestep.c:writeIntToString
       4F00  intrangestep.c:encodeIntRange
       4F32  intrangestep.c:encodeIntRangePart
       4F57  int32rangestep.c:getStepsOf
       4F7C  int32rangestep.c:getValueOf
       4FA1  int32rangestep.c:getMaxStepsOf
       4FC8  int32rangestep.c:isValidForIntRange
       5021  int32rangestep.c:adjustIntAsValid
       5066  int32rangestep.c:writeIntToString
       5083  int32rangestep.c:encodeIntRange
       50BC  int32rangestep.c:encodeIntRangePart
       50E3  _getParamName
       50F0  _getParamString
       5103  _readParamValue
       511A  _writeParamValue
       512D  _readParamElement
       5152  _writeParamElement
       5175  _setParamToDefault
       5186  _setParamRelative
       5199  _getParamSize
       51AA  _getParamType
       51B6  _parAccessReadWrite
       51B8  _parAccessReadOnly
       51BA  _writeParamDescriptor
       522A  int32param.c:getInt32ParamValue
       5243  int32param.c:getInt32ParamValueString
       527C  int32param.c:setInt32Param
       5298  int32param.c:setInt32ParamValue
       52CB  int32param.c:nudgeInt32Param
       5322  int32param.c:defaultInt32Param
       5332  int32param.c:encodeInt32Param
       5356  int32param.c:readInt32ParamValue
       5376  int32param.c:writeInt32ParamValue
       5390  int32param.c:setInt32ParamRelative
       539C  int32param.c:setInt32ParamToDefault
       53A7  int32param.c:getInt32ParamToString
       53B3  int32param.c:getInt32ParamSize
       53B5  _getAdcValue
       53D0  _getAdcBin
       53E1  _getAdcLetter
       53F2  _getSlotID
       53F7  _getRearModuleType
       53FA  _getOptionCardType
       53FD  _getBoardType
       5400  _getBoardIssue
       5403  _getBoardRevision
       5406  _writeUint
       5410  _readUint
       5418  _writeUlong
       542F  _readUlong
       545A  _writeFloat
       5469  _readFloat
       547C  _initRearModule
       5485  _getRearModuleName
       54F5  _rxAvail
       54FE  _canInit
       556A  _setCanTaskID
       556D  candrv.c:enableRxMob
       559B  candrv.c:disableRxMob
       55AE  _findRxAddress
       55C2  _canAddRxAddress
       55EB  _canRemoveRxAddress
       5603  _canClearErrors
       562A  _canErrorReport
       566D  _canClearBuffers
       567A  _canResetMob
       5695  _canISR
       57CF  _canTxSpace
       57E7  _canSetRxHandler
       57EC  candrv.c:getRxHandler
       57F1  candrv.c:startTx
       5841  _queueTx
       5881  _canSend
       592B  _clearRxMessage
       5934  _getEmptyRxMessage
       5953  _getRxMessageOf
       5978  _getRxMessageForAddr
       5995  _clearOldRxMessages
       59B3  _receiveFrame
       5AE4  _canReceive
       5B26  _flagUnusedArguments
       5B28  _flagUnusedArgument
       5B2B  _clockInit
       5B38  _timer_isr
       5B53  clock.c:getSubsec
       5B5B  clock.c:resetSubsec
       5B65  _updateClock
       5BA6  _setClock
       5BBB  _getSecond
       5BBE  _getClock
       5BCE  _getUpTime
       5BDB  _getTickCount
       5BE3  _setTickHandler
       5BE8  _getSystemTime
       5C4B  _getElapsedTime
       5CCD  _initCliMenu
       5CDB  _setUploadHandler
       5CE0  _showCliMenu
       5D17  command.c:showError
       5D26  _showPrompt
       5D2A  _processLine
       5D98  _getMessageCrc
       5DC1  _getByteCrc
       5DD8  _eeprom_isr
       5E25  eeprom.c:_eepromLimit
       5E3A  _isEepromReady
       5E48  _startEepromWrite
       5E78  _eepromReadByte
       5E7F  __eepromWriteByte
       5E87  _eepromWriteByte
       5E95  _eepromRead
       5EB2  _eepromWrite
       5ECF  _eepromCompare
       5EF8  _setLogVerbosity
       5F04  _getLogVerbosity
       5F08  _errlog
       5F3C  gearos.c:osIdleTask
       5F49  gearos.c:osGetTask
       5F75  _osInit
       5F9B  _osSetIdleTask
       5FA0  _osSignal
       5FB8  _osGetTaskID
       5FDB  _osRun
       5FE8  _headroomCounter
       6017  _getHeadroom
       601C  hexio.c:parseNibble
       602D  _parseByte
       6048  _parseHex
       6082  _setOgpLocalAddr
       6087  _getOgpLocalAddr
       608A  _isOgpLocalAddr
       6099  _setOgpSender
       609E  _ogpInit
       60A8  _ogpSendMessage
       60C8  _ogpSendReply
       60DF  _ogpSendErrorMessage
       60F3  _ogpSendTrap
       6102  _ogpSendRestartTrap
       610B  _reboot
       6121  _readFlashBytes
       6147  _readFlashString
       617C  _copyConstString
       61A1  _readSupplierName
       61C8  _getSupplierName
       61E1  _readHardwareType
       61F6  _getHardwareType
       6207  _readProductType
       622C  _getProductType
       6245  _readSerialNumber
       625A  _getSerialNumber
       6271  _readMibBaseOid
       6286  _getMibBaseOid
       62A6  _readProductName
       62C2  _getProductName
       62DB  _getCardDescriptor
       62EB  _isSupportedUpgrade
       62FE  _setBaseProductInfo
       6341  putchar.c:ogpPutc
       6384  _putchar$device_specific$
       638D  _debugMsgHandler
       638E  _cmdMsgHandler
       63A7  _initRxMsgProc
       63B5  _getRxMessageCount
       63B8  _rxMsgProc
       6407  _initStackCheck
       641E  _runStackCheck
       6447  _getStackMargin
       645C  _strtrim
       6490  _strparse
       6508  _strequal
       651B  timers.c:updateTaskTimers
       6547  _resetTaskTimer
       6564  timers.c:updateOneShots
       6597  _updateTimers
       659A  _initTaskTimers
       65CC  _startOneShot
       65FD  _spinDelay
       660C  _hasAlteraProgStart
       660F  _sendUpgradeWait
       662B  upgrade.c:isCompatibleProduct
       6643  _startUpgrade
       66D1  _upgradePage
       6747  _verifyUpgrade
       679A  _rebootApp
       67BC  _wdgDisable
       67C3  _wdgEnable
       67CB  _wdgPing
       67CD  _asMain
       67D0  _asInit
       6849  _asProgramStart
       686A  _asProgramDone
       68BB  _asProg
       6A0A  _asIsEraseComplete
       6A31  _asBulkErase
       6A68  _asVerify
       6B25  _asProgramByteLsb
       6B5B  _asProgramByteMsb
       6B73  _asReadByteLsb
       6BB6  _asReadByteMsb
       6BC8  _asLsbToMsb
       6BF1  _atmelReadPin
       6C35  _atmelWrite
       6C53  _atmelIOPortInit
       6CFF  __cprint
       7203  _memcpy
       7211  _strcat
       721E  _strcmp
       722B  _strlen
       7237  push_arg4
       7239  push_arg2
       723C  asr16
       7243  asr32
       724F  mod16s
       7253  div16s
       726D  mod16u
       726F  div16u
       7270  xdiv16u
       7289  div32u
       728B  mod32u
       728F  div32s
       7291  mod32s
       72BD  long_div_prolog
       72D0  long_div_epilog
       72E0  tst_R16_R19
       72E5  tst_R24_R27
       72EA  neg_R24_R27
       72F3  mod8u
       72F5  div8u
       72F6  xdiv8u
       730B  elpm32
       731F  empy16s
       732F  empy32u
       732F  empy32s
       7363  pop_xgset003C
       7368  pop_xgset00FC
       736F  pop_xgset30FC
       7378  pop_xgsetF0FC
       7383  push_xgsetF0FC
       7385  push_xgset30FC
       7387  push_xgset00FC
       7389  push_xgset003C
       738E  push_xgset300C
       7393  pop_xgset300C
       7398  push_xgsetF000
       739D  pop_xgsetF000
       73A2  push_xgsetF00C
       73A9  pop_xgsetF00C
       73B0  push_xgset303C
       73B7  pop_xgset303C
       73BE  push_xgsetF03C
       73C7  pop_xgsetF03C
       73D0  xicall
       73D9  xicallx
       73E2  neg32
       73EB  long_prolog
       73F9  long_epilog
       7404  tstzero1
       740A  tstzero2
       7410  lpm32
       7424  lsl16
       742B  lsl32
       7437  lsl8
       743D  lsr16
       7444  lsr32
       7450  lsr8
       7456  mpy16s
       746A  asgncblk
       7483  fpsub
       7485  fpadd
       7486  fpadd_alt
       74EB  fpadd1
       74F5  fpsub1
       74FF  fpdiv1
       7508  fpdiv2
       7512  fpdiv1x
       751E  fpdiv2x
       75AF  fpmul
       75F6  fpmul1
       7600  unpacks
       7608  tstR16_R19
       7610  unpacku
       7625  normalize_and_pack
       7653  pack
       765D  fpneg
       7664  fpneg2
       766A  saveR8toR25
       7679  restoreR8toR25
       7688  fpcmp
       7695  fpcmp1
       76A0  fpcmp2
       76AC  _cmemcpyx
       76B8  _cstrcat
       76C6  _cstrcmp
       76D5  _cstrcpy
       76DF  _cstrlen
       76EC  _cstrncpy
       7700  _cprintf
       771F  __csdepi
       7729  _csprintf
       7754  _atoi
       77AB  _ftoa
       7971  _itoa
       79F8  _ltoa
       7ACC  _ultoa
       7B4F  _utoa
       7BA8  _isdigit
       7BB6  _islower
       7BC4  _isprint
       7BD2  _isspace
       7BE0  _toupper
       7BF7  __FormatFP_1
       8146  __text_end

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

