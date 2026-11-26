NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                        func_lit   0094   0168 =    360. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0094  __func_lit_start
       01FC  __func_lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             lit   01FC   1A9F =   6815. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       01FC  __lit_start
       0210  _menuItems
       042F  _selector
       0432  _maxDevice
       0433  _productOids
       043D  _statusOids
       045D  _dtsInfoOids
       0467  _statusMenu
       047C  dbmenus.c:audioRoutingOids
       04CE  dbmenus.c:audioRouting2Oids
       0520  dbmenus.c:dtsUpmixSettingsOids
       0558  dbmenus.c:dtsUpmixSettings2Oids
       05A6  _configMenu
       05C2  dbmenus.c:cardMenu
       0611  dbparams.c:enableValues
       0619  dbparams.c:enableChoice
       061F  dbparams.c:fullNameStringParam
       0628  _productFullNameParam
       0636  dbparams.c:websiteStringParam
       063F  _supportWebsiteParam
       064D  dbparams.c:formatStringParam
       0656  _sdiFormatParam
       0664  dbparams.c:eAudioStringParam
       066D  _eAudioStatusParam
       067B  _stdAlarms
       068F  dbparams.c:stdAlarmTable
       0695  _sdiStandardIntParam
       069D  _sdiStandardParam
       06AB  dbparams.c:audioGroupValues
       06BB  dbparams.c:audioGroupChoice
       06C1  dbparams.c:audioGroupIntParam
       06C9  _audioGroupParam
       06D7  dbparams.c:audioRoutSaveValues
       06DF  dbparams.c:audioRoutSaveChoice
       06E5  dbparams.c:audioRoutSaveIntParam
       06ED  _audioRoutSaveParam
       06FB  dbparams.c:sep1StringParam
       0704  _separatorParam1
       0712  dbparams.c:hidStringParam
       071B  _hiddenParam
       0729  _dtsAlarms
       073D  dbparams.c:dtsAlarmTable
       0743  _dtsStatusIntParam
       074B  _dtsStatusParam
       0759  dbparams.c:dtsUmLfeFuncValues
       0761  dbparams.c:dtsUmLfeFuncChoice
       0767  dbparams.c:dtsUmLfeFuncIntParam
       076F  _dtsUmLfeFuncParam
       077D  dbparams.c:dtsUmOutModeValues
       079D  dbparams.c:dtsUmOutModeChoice
       07A3  dbparams.c:dtsUmOutModeIntParam
       07AB  _dtsUmOutModeParam
       07B9  dbparams.c:dtsUpmixSaveValues
       07C1  dbparams.c:dtsUpmixSaveChoice
       07C7  dbparams.c:dtsUpmixSaveIntParam
       07CF  _dtsUpmixSaveParam
       07DD  dbparams.c:inputHeaderStringParam
       07E6  _inputHeaderParam
       07F4  dbparams.c:outputHeaderStringParam
       07FD  _outputHeaderParam
       080B  dbparams.c:dtsModelNoIntParam
       0813  _dtsModelNoParam
       0821  dbparams.c:dtsSerialNoInt32Param
       082B  _dtsSerialNoParam
       0839  dbparams.c:dtsHardwareRevStringParam
       0842  _dtsHardwareRevParam
       0850  dbparams.c:dtsFirmwareRevStringParam
       0859  _dtsFirmwareRevParam
       0867  dbparams.c:dtsAlgorithmRevStringParam
       0870  _dtsAlgorithmRevParam
       087E  dbparams.c:wbsLogoStringParam
       0887  _wbsLogoParam
       0895  dbparams.c:setPageStringParam
       089E  _setPageParam
       08AC  dbparams.c:helpPageStringParam
       08B5  _helpPageParam
       08C3  dbparams.c:dtsValues
       08D3  dbparams.c:dtsChoice
       08D9  dbparams.c:dtsSelectIntParam
       08E1  _dtsSelectParam
       08EF  dbparams.c:helpDtsSelectorStringParam
       08F8  _helpDtsSelectorParam
       0906  dbparams.c:helpOutputModeStringParam
       090F  _helpOutputModeParam
       091D  dbparams.c:helpOutputMode2StringParam
       0926  _helpOutputMode2Param
       0934  dbparams.c:helpLfeModeStringParam
       093D  _helpLfeModeParam
       094B  dbparams.c:helpDtsSaveStringParam
       0954  _helpDtsSaveParam
       0962  dbparams.c:helpAudioGroupsStringParam
       096B  _helpAudioGroupsParam
       0979  dbparams.c:helpDashDisabledStringParam
       0982  _helpDashDisabledParam
       0990  dbparams.c:helpAudioSaveStringParam
       0999  _helpAudioSaveParam
       09A7  _dbParams
       104F  main.c:monParams
       1152  _formatTable
       119D  _audioTable
       136A  _msgHandlers
       1418  _productStringParam
       1421  _productParam
       142F  _supplierStringParam
       1438  _supplierParam
       1446  _sernumStringParam
       144F  _sernumParam
       145D  _boardStringParam
       1466  _boardRevParam
       1474  _optionCardIntParam
       147C  _optionCardParam
       148A  _rearModuleStringParam
       1493  _rearModuleParam
       14A1  _softwareStringParam
       14AA  _softwareParam
       14B8  _currentIntParam
       14C0  _currentParam
       14CE  _voltageIntParam
       14D6  _voltageParam
       14E4  _ramIntParam
       14EC  _ramParam
       14FA  _headroomIntParam
       1502  _headroomParam
       1510  _eebankIntParam
       1518  _eebankParam
       1526  _lockValues
       152E  _lockChoice
       1534  _lockIntParam
       153C  _cardLockParam
       154A  _verbValues
       155A  _verbChoice
       1560  _verbIntParam
       1568  _verbosityParam
       1668  _alarmTableType
       1679  _intArrayType
       1690  _intChoiceType
       16A6  _intConstraintObjectType
       16AA  _intParamType
       16C1  _intRangeType
       16CF  _stringParamType
       16E3  _stringArrayType
       16FD  _intRangeStepType
       170B  _int32RangeStepType
       171A  _int32ParamType
       17C0  _crcTable
       1B82  __ctype
       1C9B  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   1C9B   01F7 =    503. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       1C9B  __idata_start
       1E92  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   1E92   E178 =  57720. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0F49  __text_start
       0F49  __start
       0F69  _exit
       0F6A  _initAppTask
       0F71  _signalAppTask
       0F76  _setRunControl
       0F79  _runAppTask
       0F80  apptask.c:appInit
       0F81  _configureAudioDemux
       0FC1  apptask.c:readExternalAudioStatus
       0FC3  apptask.c:hdAudioPairDetect
       0FD5  apptask.c:getEmbeddedAudioInfo
       1012  apptask.c:getExternalAudioInfo
       1046  apptask.c:updateHardwareState
       1050  apptask.c:updateStatusParams
       1051  apptask.c:updateLeds
       10C6  _updateDialnorm
       10E7  _appTask
       12A9  altera.c:alteraRWRegByte
       12C2  _alteraSwapSignalReg
       130B  _alteraSwapFullReg
       135E  _alteraInitRegIO
       1367  _isAlteraReady
       136A  _enableAltera
       136D  _disableAltera
       1370  _resetAltera
       137B  altspi.c:alteraRWByte
       1394  altspi.c:alteraReadWrite
       13A4  _alteraRead
       13AC  _alteraWrite
       13B7  _alteraInitSpi
       13BE  _getSupplyVoltage
       13C1  _getCardCurrent
       13C4  _getRearModuleId
       13D4  _showVersion
       1402  cli.c:adcToBin
       1414  cli.c:showAdc
       1434  cli.c:displayAltReg
       1463  cli.c:cmdAltRead
       1496  cli.c:cmdAltWrite
       14FC  cli.c:cmdAltDump
       1509  cli.c:displayDesReg
       1542  cli.c:cmdDesRead
       156B  cli.c:cmdDesWrite
       15D8  cli.c:cmdDesDump
       161E  cli.c:cmdDesVid
       162C  cli.c:displaySerReg
       1665  cli.c:cmdSerRead
       168E  cli.c:cmdSerWrite
       16FB  cli.c:cmdSerDump
       176C  cli.c:cmdSerVid
       177A  cli.c:displayAesReg
       17B0  cli.c:cmdAesRead
       17DD  cli.c:cmdAesWrite
       1848  cli.c:cmdAesDump
       185A  cli.c:cmdAes1Read
       1867  cli.c:cmdAes1Write
       1874  cli.c:cmdAes1Dump
       1881  cli.c:cmdAes2Read
       188E  cli.c:cmdAes2Write
       189B  cli.c:cmdAes2Dump
       18A8  cli.c:appRun
       18B5  cli.c:appPause
       18C2  cli.c:appLoop
       18CF  _initCli
       18D5  cs8416.c:aesWriteByte
       18E5  cs8416.c:aesReadByte
       18F3  _cs8416Write
       1920  _cs8416Read
       1961  _cs8416Enable
       1963  _cs8416Disable
       1965  _cs8416Reset
       196A  _cs8416Init
       1993  _initMenus
       1999  dbparams.c:getSdiStandardAlarm
       19A2  _initParams
       19AD  _wait2
       19B5  _initDtsSpi
       19B9  _isDtsSpiReady
       19BF  dtsserial.c:Bytes_to_Integer
       1A1E  dtsserial.c:Bytes_to_Float
       1A32  _spi_selectChip
       1B18  _spi_selectChip_fast
       1B32  _spi_unselectChip
       1B71  _spi_unselectChip_fast
       1B80  _spi_write
       1D4E  _spi_write_fast
       1DF5  _spi_read
       1F4B  _spi_read_fast
       1FCC  _spi_drv_writebytes
       1FEA  _spi_drv_readbytes
       200B  dtsserial.c:Master_Transfer
       2048  _CalcCheckSum
       2090  _Build_Master_write_message
       20DE  _Get_ModelNumber
       2101  _Get_SerialNumber
       2126  _Get_HardwareREV
       2149  _Get_FirmwareREV
       216E  _Get_DTSAlgorithmREV
       2193  _Set_OutputMode
       21B1  _Get_OutputMode
       21D7  _Set_LfeMode
       21FD  _Get_LfeMode
       2222  _Set_MMR_UM_OutputLFECutoff
       229A  _Set_MMR_DM_OutputLFECutoff
       2312  _Set_InputSource
       2338  _Get_MMR_Mode
       235E  gspi.c:gspiSelect
       2366  gspi.c:gspiWriteByte
       237F  gspi.c:gspiWriteWord
       238D  gspi.c:gspiReadByte
       239B  gspi.c:gspiReadWord
       23AB  _gspiWrite
       23BC  _gspiRead
       23CF  _gs2962Write
       23DD  _gs2962Read
       23E7  _gs2962Init
       23ED  _gs2962Set3GLevel
       2462  _gs2970Write
       2470  _gs2970Read
       247A  _gs2970Init
       2480  gs2970.c:isSdiFormat
       2491  _gs2970ReadVidInfo
       2540  _gs2970SetPayloadID
       258C  _gs2970ReadHDAudioDetect
       2594  _gs2970ReadSDAudioDetect
       25A2  _getHelpDtsSelector
       25BF  _getHelpOutputMode
       25DC  _getHelpOutputMode2
       25F9  _getHelpLfeMode
       2616  _getHelpDtsSave
       2633  _getHelpAudioGroups
       2650  _getHelpAudioSave
       266D  _getHelpDashDisabled
       268A  leds.c:setLedReg
       26BE  _initLeds
       26C1  _setAllLeds
       26D0  _setSDLed
       26D7  _setHDLed
       26DE  _set3GLed
       26E5  _setErrLed
       26EC  _setVidLed
       26ED  _setAudioLed
       26FA  _setAesLed
       2707  _setMetaLed
       270E  _writeLedReg
       2719  _initPorts
       2732  _main
       2813  _rxParamReport
       2832  _rxOgpTime
       2859  portcli.c:binString
       288C  _cliRWPort
       28E2  _cliAllPorts
       2930  _cliRWPin
       29B5  settings.c:readSW1
       29B8  settings.c:readSW2
       29BC  settings.c:readAudioGroups
       29C9  settings.c:readUpmixOutMode
       29D9  settings.c:readUpmixLfe
       29E6  settings.c:readDtsSelector
       29F3  settings.c:loadSettingsFromEE
       2A1F  settings.c:saveRoutSettingsToEE
       2A2B  settings.c:saveDtsUpmixSettingsToEE
       2A43  _initSettings
       2A93  _updateSettings
       2B00  _saveAllSettings
       2B01  _isDashboardControlEnabled
       2B04  _getDipSwitch
       2B07  _getAudioGroups
       2B0B  _setAudioGroups
       2B12  _getDolbySelector
       2B16  _getDialnormSetting
       2B1A  _setAudioRoutSave
       2B29  _getDtsUmLfeFunc
       2B2D  _setDtsUmLfeFunc
       2B4B  _getDtsUmOutMode
       2B4F  _setDtsUmOutMode
       2B6D  _setDtsUpmixSave
       2B7C  _getSW2
       2B7E  _getDtsSelector
       2B82  _setDtsSelector
       2B89  _getDtsUpmixMenuState
       2B95  _getDtsUpmixMenu2State
       2B9D  _getDtsUpmixMenu3State
       2BA9  _getAudioRoutingMenuState
       2BB1  _getAudioRoutingMenu2State
       2BB9  _initDtsBoard
       2C06  _getSdiStandard
       2C0B  _setSdiStandard
       2C20  _getSdiFormat
       2C25  _parseSdiFormat
       2CE1  _setSdiFormat
       2CFD  _getSdiFormatName
       2D35  _getDolbyStatus
       2D3A  _getAudioStatusString
       2EA5  _getDspAudioStatus
       2F00  _setDolbyStatus
       2F1F  _setEmbFormat
       2F4D  _getRunStatus
       2F51  _getSdoFormat
       2F56  _getDtsStatus
       2F5B  _getDtsModelNo
       2F7A  _getDtsSerialNo
       2FB1  _getDtsHardwareRevString
       2FF1  _getDtsFirmwareRevString
       3061  _getDtsAlgorithmRevString
       30D1  _setDtsStatus
       30ED  _initTaskList
       30FC  _wait
       3104  _waitMillis
       3116  _INVERT_DATA
       311E  _INVERT_INT_DATA
       3123  _MIRROR
       3134  _displayByteReg
       316C  _displayWordReg
       31A2  _getSoftwareRevString
       31C0  _copyVidInfo
       31D0  _resetAndInit
       3220  _resetIfNewLock
       3245  _serDesReset
       324F  _set1001Flag
       3262  _set50Flag
       3287  _aesGroupSelect
       3298  _sdiFormatSelector
       32F4  _sendUpmixIputMode
       3303  _resetSerDes
       331C  _serDesConflict
       336F  _getResetHappened
       3372  _setResetHappened
       3375  _setupCan
       3395  _initExtObjTable
       339E  extobjcomm.c:getObjectByOid
       33CE  extobjcomm.c:sendExternalObj
       3422  _rxGetExternalObj
       3469  _initMenuComm
       3470  _rxGetMenuSetName
       34DD  _rxGetMenuCount
       3527  _rxGetMenuName
       35AF  _rxGetMenuOids
       3658  _rxGetMenuState
       36CA  _sendMenuChangeTrap
       36E5  parcomm.c:sendParamValue
       3718  parcomm.c:sendArrayElement
       375D  _rxGetNumParams
       3783  _rxGetParamOids
       381E  _rxGetDescriptor
       387C  _rxGetParamName
       38E7  _rxGetParam
       3926  _rxSetParam
       396F  _rxSetRelative
       39BA  _rxGetArrayElement
       3A02  _rxSetArrayElement
       3A61  _reportToCan
       3A70  _reportToBroadcast
       3A7F  _sendParamChangeTrap
       3A9C  _initParamManager
       3AAE  _swapParams
       3AB7  _setEditPermission
       3AC2  _getEditPermission
       3AC6  parman.c:checkPermission
       3B05  _setPermissionChecker
       3B14  _isParamEditable
       3B37  _isSavePending
       3B45  _getEEbank
       3B4A  _defaultParams
       3B68  _defaultParamValue
       3B79  _getNumParams
       3B7E  _getParams
       3B83  _getParamByIndex
       3B99  _getParamByOid
       3BCA  _getParamByTag
       3BFB  _addParamListener
       3C13  _setParamBroadcastHandler
       3C18  parman.c:notifyParamListeners
       3C38  _reportParamValue
       3C4A  _reportParamChange
       3C5B  _reportParamValueToBroadcast
       3C73  _setParamValueAbs
       3CB0  _setParamElement
       3CF1  _setParamValueRel
       3D25  _setParamValueInt
       3D4C  _displayParam
       3D77  _displayParams
       3D94  parman.c:getBankAddress
       3DA3  parman.c:getDataAddress
       3DAB  parman.c:eeReadUint
       3DBD  parman.c:readBankSequence
       3DC4  parman.c:readBankCrc
       3DCD  parman.c:readBankLength
       3DD6  parman.c:computeBankCrc
       3E0E  parman.c:verifyBank
       3E27  parman.c:findLastValidBank
       3E47  parman.c:recordTagChange
       3E51  parman.c:createSaveRecord
       3E77  parman.c:computeDataCrc
       3EB2  parman.c:hasDataChanged
       3EF5  parman.c:saveParam
       3F45  parman.c:startSaving
       3F70  parman.c:finishSaving
       3FC3  parman.c:loadFromBank
       4029  parman.c:loadParams
       403E  _eeSaveTask
       4070  _initSnmpMap
       409C  snmpmap.c:useUnused
       409D  _rxGetMibBaseOid
       40D1  snmpmap.c:findNamedOid
       40EE  snmpmap.c:rxGetSnmpOid
       4172  _rxGetMibObject
       4193  _rxGetTrapObject
       41B4  _initStatusMonitor
       41C1  _initStatusBroadcast
       41CE  _reportStatus
       4210  _reportStatusToBroadcast
       4252  _getBoardInfo
       4275  alarmtable.c:isAlarmSettingValid
       4278  alarmtable.c:adjustAlarmSetting
       4280  alarmtable.c:writeAlarmsToString
       42E4  alarmtable.c:encodeAlarmTable
       4351  alarmtable.c:encodeAlarmTablePart
       436D  _writeExternalObj
       439D  intarray.c:getIntArrayIndex
       43C2  intarray.c:getIntArrayElement
       43DC  intarray.c:getIntArrayElementString
       440C  intarray.c:setIntArrayElement
       4440  intarray.c:nudgeIntArrayElement
       447F  intarray.c:defaultIntArray
       44A1  intarray.c:encodeIntArray
       44C5  intarray.c:readIntArrayFromBuffer
       44FC  intarray.c:writeIntArrayToBuffer
       451D  intarray.c:readIntArrayElement
       453E  intarray.c:writeIntArrayElement
       4559  intarray.c:setIntArrayRelative
       456D  intarray.c:setIntArrayToDefault
       4578  intarray.c:getIntArrayToString
       458C  intarray.c:getIntArraySize
       4599  intchoice.c:findIndexOf
       45B8  intchoice.c:isValidForIntChoice
       45D8  intchoice.c:adjustIntForChoice
       4614  intchoice.c:writeChoiceToString
       464A  intchoice.c:encodeIntChoice
       46A9  intchoice.c:encodeIntChoicePart
       473B  intconstobj.c:writeIntConstraintPart
       478B  intparam.c:getIntParamValue
       47A4  intparam.c:getIntParamValueString
       47D1  intparam.c:setIntParam
       47E7  intparam.c:setIntParamValue
       4809  intparam.c:nudgeIntParam
       4844  intparam.c:defaultIntParam
       484F  intparam.c:encodeIntParam
       4873  intparam.c:readIntParamValue
       4888  intparam.c:writeIntParamValue
       4898  intparam.c:setIntParamRelative
       48A4  intparam.c:setIntParamToDefault
       48AF  intparam.c:getIntParamToString
       48BB  intparam.c:getIntParamSize
       48BD  intrange.c:isValidForIntRange
       48D9  intrange.c:adjustIntInRange
       4925  intrange.c:writeIntToString
       4939  intrange.c:encodeIntRange
       496B  intrange.c:encodeIntRangePart
       4990  stringparam.c:getStringParamValue
       49C2  stringparam.c:getStringParamValueString
       49CB  stringparam.c:setStringParam
       49E1  stringparam.c:setStringParamValue
       4A03  stringparam.c:defaultStringParam
       4A1E  stringparam.c:encodeStringParam
       4A42  stringparam.c:readStringParamValue
       4A50  stringparam.c:writeStringParamValue
       4A61  stringparam.c:setStringParamRelative
       4A62  stringparam.c:setStringParamToDefault
       4A6D  stringparam.c:getStringParamToString
       4A79  stringparam.c:getStringParamSize
       4A85  stringarray.c:getStringArrayNumElements
       4A97  stringarray.c:getMaxElementSize
       4A9C  stringarray.c:getStringArrayDefaultElementValue
       4AD3  stringarray.c:getStringArrayIndex
       4AF7  stringarray.c:getStringArrayElement
       4B1D  stringarray.c:getStringArrayElementString
       4B30  stringarray.c:setStringArrayElement
       4B64  stringarray.c:defaultStringArray
       4B94  stringarray.c:encodeStringArray
       4BB8  stringarray.c:readStringArrayFromBuffer
       4C24  stringarray.c:writeStringArrayToBuffer
       4C61  stringarray.c:readStringArrayElement
       4C95  stringarray.c:writeStringArrayElement
       4CC2  stringarray.c:setStringArrayRelative
       4CC3  stringarray.c:setStringArrayToDefault
       4CDD  stringarray.c:getStringArrayToString
       4CFC  stringarray.c:getStringArraySize
       4D08  intrangestep.c:getStepsOf
       4D1E  intrangestep.c:getValueOf
       4D35  intrangestep.c:getMaxStepsOf
       4D4E  intrangestep.c:isValidForIntRange
       4D77  intrangestep.c:adjustIntAsValid
       4DAB  intrangestep.c:writeIntToString
       4DBF  intrangestep.c:encodeIntRange
       4DF1  intrangestep.c:encodeIntRangePart
       4E16  int32rangestep.c:getStepsOf
       4E3B  int32rangestep.c:getValueOf
       4E60  int32rangestep.c:getMaxStepsOf
       4E87  int32rangestep.c:isValidForIntRange
       4EE0  int32rangestep.c:adjustIntAsValid
       4F25  int32rangestep.c:writeIntToString
       4F42  int32rangestep.c:encodeIntRange
       4F7B  int32rangestep.c:encodeIntRangePart
       4FA2  _getParamName
       4FAF  _getParamString
       4FC2  _readParamValue
       4FD9  _writeParamValue
       4FEC  _readParamElement
       5011  _writeParamElement
       5034  _setParamToDefault
       5045  _setParamRelative
       5058  _getParamSize
       5069  _getParamType
       5075  _parAccessReadWrite
       5077  _parAccessReadOnly
       5079  _writeParamDescriptor
       50E9  int32param.c:getInt32ParamValue
       5102  int32param.c:getInt32ParamValueString
       513B  int32param.c:setInt32Param
       5157  int32param.c:setInt32ParamValue
       518A  int32param.c:nudgeInt32Param
       51E1  int32param.c:defaultInt32Param
       51F1  int32param.c:encodeInt32Param
       5215  int32param.c:readInt32ParamValue
       5235  int32param.c:writeInt32ParamValue
       524F  int32param.c:setInt32ParamRelative
       525B  int32param.c:setInt32ParamToDefault
       5266  int32param.c:getInt32ParamToString
       5272  int32param.c:getInt32ParamSize
       5274  _getAdcValue
       528F  _getAdcBin
       52A0  _getAdcLetter
       52B1  _getSlotID
       52B6  _getRearModuleType
       52B9  _getOptionCardType
       52BC  _getBoardType
       52BF  _getBoardIssue
       52C2  _getBoardRevision
       52C5  _writeUint
       52CF  _readUint
       52D7  _writeUlong
       52EE  _readUlong
       5319  _writeFloat
       5328  _readFloat
       533B  _initRearModule
       5344  _getRearModuleName
       53B4  _rxAvail
       53BD  _canInit
       5429  _setCanTaskID
       542C  candrv.c:enableRxMob
       545A  candrv.c:disableRxMob
       546D  _findRxAddress
       5481  _canAddRxAddress
       54AA  _canRemoveRxAddress
       54C2  _canClearErrors
       54E9  _canErrorReport
       552C  _canClearBuffers
       5539  _canResetMob
       5554  _canISR
       568E  _canTxSpace
       56A6  _canSetRxHandler
       56AB  candrv.c:getRxHandler
       56B0  candrv.c:startTx
       5700  _queueTx
       5740  _canSend
       57EA  _clearRxMessage
       57F3  _getEmptyRxMessage
       5812  _getRxMessageOf
       5837  _getRxMessageForAddr
       5854  _clearOldRxMessages
       5872  _receiveFrame
       59A3  _canReceive
       59E5  _flagUnusedArguments
       59E7  _flagUnusedArgument
       59EA  _clockInit
       59F7  _timer_isr
       5A12  clock.c:getSubsec
       5A1A  clock.c:resetSubsec
       5A24  _updateClock
       5A65  _setClock
       5A7A  _getSecond
       5A7D  _getClock
       5A8D  _getUpTime
       5A9A  _getTickCount
       5AA2  _setTickHandler
       5AA7  _getSystemTime
       5B0A  _getElapsedTime
       5B8C  _initCliMenu
       5B9A  _setUploadHandler
       5B9F  _showCliMenu
       5BD6  command.c:showError
       5BE5  _showPrompt
       5BE9  _processLine
       5C57  _getMessageCrc
       5C80  _getByteCrc
       5C97  _eeprom_isr
       5CE4  eeprom.c:_eepromLimit
       5CF9  _isEepromReady
       5D07  _startEepromWrite
       5D37  _eepromReadByte
       5D3E  __eepromWriteByte
       5D46  _eepromWriteByte
       5D54  _eepromRead
       5D71  _eepromWrite
       5D8E  _eepromCompare
       5DB7  _setLogVerbosity
       5DC3  _getLogVerbosity
       5DC7  _errlog
       5DFB  gearos.c:osIdleTask
       5E08  gearos.c:osGetTask
       5E34  _osInit
       5E5A  _osSetIdleTask
       5E5F  _osSignal
       5E77  _osGetTaskID
       5E9A  _osRun
       5EA7  _headroomCounter
       5ED6  _getHeadroom
       5EDB  hexio.c:parseNibble
       5EEC  _parseByte
       5F07  _parseHex
       5F41  _setOgpLocalAddr
       5F46  _getOgpLocalAddr
       5F49  _isOgpLocalAddr
       5F58  _setOgpSender
       5F5D  _ogpInit
       5F67  _ogpSendMessage
       5F87  _ogpSendReply
       5F9E  _ogpSendErrorMessage
       5FB2  _ogpSendTrap
       5FC1  _ogpSendRestartTrap
       5FCA  _reboot
       5FE0  _readFlashBytes
       6006  _readFlashString
       603B  _copyConstString
       6060  _readSupplierName
       6087  _getSupplierName
       60A0  _readHardwareType
       60B5  _getHardwareType
       60C6  _readProductType
       60EB  _getProductType
       6104  _readSerialNumber
       6119  _getSerialNumber
       6130  _readMibBaseOid
       6145  _getMibBaseOid
       6165  _readProductName
       6181  _getProductName
       619A  _getCardDescriptor
       61AA  _isSupportedUpgrade
       61BD  _setBaseProductInfo
       6200  putchar.c:ogpPutc
       6243  _putchar$device_specific$
       624C  _debugMsgHandler
       624D  _cmdMsgHandler
       6266  _initRxMsgProc
       6274  _getRxMessageCount
       6277  _rxMsgProc
       62C6  _initStackCheck
       62DD  _runStackCheck
       6306  _getStackMargin
       631B  _strtrim
       634F  _strparse
       63C7  _strequal
       63DA  timers.c:updateTaskTimers
       6406  _resetTaskTimer
       6423  timers.c:updateOneShots
       6456  _updateTimers
       6459  _initTaskTimers
       648B  _startOneShot
       64BC  _spinDelay
       64CB  _hasAlteraProgStart
       64CE  _sendUpgradeWait
       64EA  upgrade.c:isCompatibleProduct
       6502  _startUpgrade
       6590  _upgradePage
       6606  _verifyUpgrade
       6659  _rebootApp
       667B  _wdgDisable
       6682  _wdgEnable
       668A  _wdgPing
       668C  _asMain
       668F  _asInit
       6708  _asProgramStart
       6729  _asProgramDone
       677A  _asProg
       68C9  _asIsEraseComplete
       68F0  _asBulkErase
       6927  _asVerify
       69E4  _asProgramByteLsb
       6A1A  _asProgramByteMsb
       6A32  _asReadByteLsb
       6A75  _asReadByteMsb
       6A87  _asLsbToMsb
       6AB0  _atmelReadPin
       6AF4  _atmelWrite
       6B12  _atmelIOPortInit
       6BBE  __cprint
       70C2  _memcpy
       70D0  _strcat
       70DD  _strcmp
       70EA  _strlen
       70F6  push_arg4
       70F8  push_arg2
       70FB  asr16
       7102  asr32
       710E  mod16s
       7112  div16s
       712C  mod16u
       712E  div16u
       712F  xdiv16u
       7148  div32u
       714A  mod32u
       714E  div32s
       7150  mod32s
       717C  long_div_prolog
       718F  long_div_epilog
       719F  tst_R16_R19
       71A4  tst_R24_R27
       71A9  neg_R24_R27
       71B2  mod8u
       71B4  div8u
       71B5  xdiv8u
       71CA  elpm32
       71DE  empy16s
       71EE  empy32s
       71EE  empy32u
       7222  pop_xgset003C
       7227  pop_xgset00FC
       722E  pop_xgset30FC
       7237  pop_xgsetF0FC
       7242  push_xgsetF0FC
       7244  push_xgset30FC
       7246  push_xgset00FC
       7248  push_xgset003C
       724D  push_xgset300C
       7252  pop_xgset300C
       7257  push_xgsetF000
       725C  pop_xgsetF000
       7261  push_xgsetF00C
       7268  pop_xgsetF00C
       726F  push_xgset303C
       7276  pop_xgset303C
       727D  push_xgsetF03C
       7286  pop_xgsetF03C
       728F  xicall
       7298  xicallx
       72A1  neg32
       72AA  long_prolog
       72B8  long_epilog
       72C3  tstzero1
       72C9  tstzero2
       72CF  lpm32
       72E3  lsl16
       72EA  lsl32
       72F6  lsl8
       72FC  lsr16
       7303  lsr32
       730F  lsr8
       7315  mpy16s
       7329  asgncblk
       7342  fpsub
       7344  fpadd
       7345  fpadd_alt
       73AA  fpadd1
       73B4  fpsub1
       73BE  fpdiv1
       73C7  fpdiv2
       73D1  fpdiv1x
       73DD  fpdiv2x
       746E  fpmul
       74B5  fpmul1
       74BF  unpacks
       74C7  tstR16_R19
       74CF  unpacku
       74E4  normalize_and_pack
       7512  pack
       751C  fpneg
       7523  fpneg2
       7529  saveR8toR25
       7538  restoreR8toR25
       7547  fpcmp
       7554  fpcmp1
       755F  fpcmp2
       756B  _cmemcpyx
       7577  _cstrcat
       7585  _cstrcmp
       7594  _cstrcpy
       759E  _cstrlen
       75AB  _cstrncpy
       75BF  _cprintf
       75DE  __csdepi
       75E8  _csprintf
       7613  _atoi
       766A  _ftoa
       7830  _itoa
       78B7  _ltoa
       798B  _ultoa
       7A0E  _utoa
       7A67  _isdigit
       7A75  _islower
       7A83  _isprint
       7A91  _isspace
       7A9F  _toupper
       7AB6  __FormatFP_1
       8005  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   01F7 =    503. bytes (rel,con,ram)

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
       0119  _helpDtsSelector
       011D  _helpOutputMode
       0121  _helpOutputMode2
       0131  _helpLfeMode
       0139  _helpDtsSave
       0143  _helpAudioGroups
       0147  _helpAudioSave
       014D  _helpDashDisabled
       0151  leds.c:ledReg1
       0152  leds.c:ledReg2
       0153  _outport
       0161  _inport
       016F  _portdir
       017D  settings.c:dashboardEnabled
       017E  settings.c:dipsEnabled
       017F  settings.c:settingsInit
       0180  settings.c:dipSwitch
       0181  settings.c:dipSwitch2
       0182  settings.c:audioGroups
       0183  settings.c:dolbySelector
       0184  settings.c:dialnormSetting
       0185  settings.c:dtsUmLfeFunc
       0186  settings.c:dtsUmInMode
       0187  settings.c:dtsUmOutMode
       0188  settings.c:dtsSelector
       0189  settings.c:dtsUpmixMenuState
       018A  settings.c:dtsUpmixMenuState2
       018B  settings.c:audioRoutingMenuState
       018C  sigstat.c:sdiFormat
       018E  sigstat.c:sdiStandard
       0190  sigstat.c:sdiStatus
       0192  sigstat.c:dolbyStatus
       0194  sigstat.c:embFormat
       0196  sigstat.c:dspAudio
       019E  sigstat.c:dtsStatus
       01A0  sigstat.c:dtsModelNo
       01A2  sigstat.c:dtsSerialNo
       01A6  sigstat.c:dtsHardRevMaj
       01A7  sigstat.c:dtsHardRevMin
       01A8  sigstat.c:dtsFirmRevMaj
       01A9  sigstat.c:dtsFirmRevMin
       01AA  sigstat.c:dtsFirmRevRel
       01AB  sigstat.c:dtsAlgRevMaj
       01AC  sigstat.c:dtsAlgRevMin
       01AD  sigstat.c:dtsAlgRevRel
       01AE  sigstat.c:embAudioFormat
       01B2  sigstat.c:embAudioGroups
       01B3  sigstat.c:runStatus
       01B4  sigstat.c:sdoFormat
       01B6  _osTaskList
       01C5  _osTimers
       01DA  wbsutils.c:goInReset
       01DB  wbsutils.c:wentInReset
       01DC  wbsutils.c:resetHappened
       01DD  extobjcomm.c:objects
       01DF  extobjcomm.c:numObjects
       01E1  menucomm.c:menuGroups
       01E3  menucomm.c:numGroups
       01E4  parman.c:params
       01E6  parman.c:numParams
       01E8  parman.c:editPermission
       01E9  parman.c:numListeners
       01EA  parman.c:tagChanged
       01EB  parman.c:ticksSinceChange
       01EC  parman.c:savingNow
       01ED  parman.c:currBank
       01EE  parman.c:saveBank
       01EF  parman.c:bankSeq
       01F1  parman.c:saveIndex
       01F3  parman.c:saveOffset
       01F5  parman.c:saveCrc
       01F7  parman.c:isEditPermitted
       01F9  parman.c:tick
       01FA  snmpmap.c:mibOids
       01FC  snmpmap.c:mibCount
       01FE  snmpmap.c:trapOids
       0200  snmpmap.c:trapCount
       0202  statmon.c:params
       0204  statmon.c:numPars
       0205  statmon.c:broadcastParams
       0207  statmon.c:numBroadcastPars
       0208  statmon.c:tick
       020A  statmon.c:broadcastTick
       020C  board.c:m_rearMoudleId
       020E  board.c:m_rmLength_i
       0210  candrv.c:rxrp
       0211  candrv.c:rxwp
       0212  candrv.c:txrp
       0213  candrv.c:txwp
       0214  candrv.c:rxAddr
       0218  candrv.c:txmob
       0219  candrv.c:txState
       021A  candrv.c:rxHandler
       021C  candrv.c:canTaskID
       021D  candrv.c:ackErrSinceTx
       021E  clock.c:bootTime
       0222  clock.c:secSinceBoot
       0226  clock.c:subsec
       0228  clock.c:tickCount
       022A  clock.c:sectick
       022B  clock.c:tickFunc
       022D  clock.c:prevTick
       022F  command.c:menu
       0231  command.c:menuSize
       0232  command.c:uploadHandler
       0234  eeprom.c:asyncSource
       0236  eeprom.c:asyncDest
       0238  eeprom.c:asyncCount
       023A  errlog.c:verbosity
       023B  errlog.c:vlabel
       0243  gearos.c:taskmax
       0244  gearos.c:tasks
       0246  gearos.c:idletask
       0248  headroom.c:headroom
       024A  headroom.c:count
       024C  headroom.c:prev
       024D  ogp.c:sender
       024F  ogp.c:localAddr
       0250  product.c:supplierName
       0252  product.c:productType
       0254  product.c:cardDescriptor
       0256  product.c:mibBaseOid
       0258  product.c:upgradesAllowed
       0259  product.c:ptabOk
       025A  putchar.c:count
       025B  rxmsgproc.c:dispatchTable
       025D  rxmsgproc.c:numHandlers
       025E  rxmsgproc.c:msgCount
       025F  timers.c:numTimers
       0260  timers.c:taskTimers
       0262  timers.c:oneShots
       0264  upgrade.c:alteraProgStart
       0265  upgrade.c:alteraProgComplete
       0266  upgrade.c:alteraEraseStart
       0267  upgrade.c:alteraEraseComplete
       0268  upgrade.c:alteraProgReady
       0269  upgrade.c:pageVerified
       026A  upgrade.c:alteraProgVerified
       02F7  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   02F7   0AEF =   2799. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       02F7  __bss_start
       02F7  apptask.c:signalReg
       02F8  apptask.c:desResetStatus
       02F9  apptask.c:serResetStatus
       02FA  dtsserial.c:spi_data
       03FA  wbsutils.c:desLock
       03FC  wbsutils.c:serLock
       03FE  wbsutils.c:serReg
       0400  wbsutils.c:desReg
       0402  parman.c:saveBuffer
       0502  parman.c:broadcastHandler
       0504  parman.c:listeners
       050C  candrv.c:rxMessage
       0836  candrv.c:canErrors
       0848  candrv.c:txbuff
       0B88  candrv.c:rxbuff
       0D5C  product.c:ptabHeader
       0D6C  putchar.c:msgbuf
       0DE6  __bss_end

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

