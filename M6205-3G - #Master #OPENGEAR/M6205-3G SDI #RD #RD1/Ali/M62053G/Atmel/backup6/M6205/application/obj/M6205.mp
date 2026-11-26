NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                        func_lit   0094   0136 =    310. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0094  __func_lit_start
       01CA  __func_lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             lit   01CA   169B =   5787. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       01CA  __lit_start
       01CE  _menuItems
       0853  _selector
       0856  _maxDevice
       0857  _productOids
       0861  _statusOids
       0869  _statusMenu
       0877  dbmenus.c:audioRoutingOids
       088F  dbmenus.c:dolbySettingsOids
       08A7  _configMenu
       08B5  dbmenus.c:cardMenu
       0900  dbparams.c:enableValues
       0908  dbparams.c:enableChoice
       090E  dbparams.c:fullNameStringParam
       0917  _productFullNameParam
       0925  dbparams.c:websiteStringParam
       092E  _supportWebsiteParam
       093C  dbparams.c:formatStringParam
       0945  _sdiFormatParam
       0953  dbparams.c:eAudioStringParam
       095C  _eAudioStatusParam
       096A  _stdAlarms
       097E  dbparams.c:stdAlarmTable
       0984  _sdiStandardIntParam
       098C  _sdiStandardParam
       099A  _dolbyAlarms
       09B2  dbparams.c:dolbyAlarmTable
       09B8  _dolbyStatusIntParam
       09C0  _dolbyStatusParam
       09CE  dbparams.c:audioGroupValues
       09DE  dbparams.c:audioGroupChoice
       09E4  dbparams.c:audioGroupIntParam
       09EC  _audioGroupParam
       09FA  dbparams.c:dolbyValues
       0A0A  dbparams.c:dolbyChoice
       0A10  dbparams.c:dolbySelectIntParam
       0A18  _dolbySelectParam
       0A26  dbparams.c:dialnormIntParam
       0A2E  _dialnormParam
       0A3C  dbparams.c:audioSourceValues
       0A44  dbparams.c:audioSourceChoice
       0A4A  dbparams.c:groupValues
       0A5A  dbparams.c:groupChoice
       0A60  dbparams.c:audioRoutSaveValues
       0A68  dbparams.c:audioRoutSaveChoice
       0A6E  dbparams.c:audioRoutSaveIntParam
       0A76  _audioRoutSaveParam
       0A84  dbparams.c:dolbySaveValues
       0A8C  dbparams.c:dolbySaveChoice
       0A92  dbparams.c:dolbySaveIntParam
       0A9A  _dolbySaveParam
       0AA8  dbparams.c:sep1StringParam
       0AB1  _separatorParam1
       0ABF  dbparams.c:hidStringParam
       0AC8  _hiddenParam
       0AD6  _dbParams
       0CC9  main.c:monParams
       0E61  _formatTable
       0EAC  _audioTable
       1021  _msgHandlers
       10CF  _productStringParam
       10D8  _productParam
       10E6  _supplierStringParam
       10EF  _supplierParam
       10FD  _sernumStringParam
       1106  _sernumParam
       1114  _boardStringParam
       111D  _boardRevParam
       112B  _optionCardIntParam
       1133  _optionCardParam
       1141  _rearModuleStringParam
       114A  _rearModuleParam
       1158  _softwareStringParam
       1161  _softwareParam
       116F  _currentIntParam
       1177  _currentParam
       1185  _voltageIntParam
       118D  _voltageParam
       119B  _ramIntParam
       11A3  _ramParam
       11B1  _headroomIntParam
       11B9  _headroomParam
       11C7  _eebankIntParam
       11CF  _eebankParam
       11DD  _lockValues
       11E5  _lockChoice
       11EB  _lockIntParam
       11F3  _cardLockParam
       1201  _verbValues
       1211  _verbChoice
       1217  _verbIntParam
       121F  _verbosityParam
       131F  _alarmTableType
       1330  _intArrayType
       1347  _intChoiceType
       135D  _intConstraintObjectType
       1361  _intParamType
       1378  _intRangeType
       1386  _stringParamType
       139A  _stringArrayType
       13B4  _intRangeStepType
       13C2  _int32RangeStepType
       145E  _crcTable
       174C  __ctype
       1865  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   1865   0186 =    390. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       1865  __idata_start
       19EB  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   19EC   B384 =  45956. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0CF6  __text_start
       0CF6  __start
       0D16  _exit
       0D17  _initAppTask
       0D1E  _signalAppTask
       0D23  _setRunControl
       0D26  _runAppTask
       0D2D  apptask.c:appInit
       0D2E  _configureAudioDemux
       0D6E  apptask.c:readExternalAudioStatus
       0D70  apptask.c:hdAudioPairDetect
       0D82  apptask.c:getEmbeddedAudioInfo
       0DBF  apptask.c:getExternalAudioInfo
       0DF3  apptask.c:updateHardwareState
       0DFD  apptask.c:updateStatusParams
       0DFE  apptask.c:updateLeds
       0E6B  _updateDialnorm
       0E8C  _appTask
       0F2E  altera.c:alteraRWRegByte
       0F47  _alteraSwapSignalReg
       0F90  _alteraSwapFullReg
       0FE3  _alteraInitRegIO
       0FEC  _isAlteraReady
       0FEF  _enableAltera
       0FF2  _disableAltera
       0FF5  _resetAltera
       1000  altspi.c:alteraRWByte
       1019  altspi.c:alteraReadWrite
       1029  _alteraRead
       1031  _alteraWrite
       103C  _alteraInitSpi
       1043  _getSupplyVoltage
       1046  _getCardCurrent
       1049  _getRearModuleId
       1059  _showVersion
       1087  cli.c:adcToBin
       1099  cli.c:showAdc
       10B9  cli.c:displayAltReg
       10E8  cli.c:cmdAltRead
       111B  cli.c:cmdAltWrite
       1181  cli.c:cmdAltDump
       118E  cli.c:displayDesReg
       11C7  cli.c:cmdDesRead
       11F0  cli.c:cmdDesWrite
       125D  cli.c:cmdDesDump
       12A3  cli.c:cmdDesVid
       12B1  cli.c:displaySerReg
       12EA  cli.c:cmdSerRead
       1313  cli.c:cmdSerWrite
       1380  cli.c:cmdSerDump
       13F1  cli.c:cmdSerVid
       13FF  cli.c:displayAesReg
       1435  cli.c:cmdAesRead
       1462  cli.c:cmdAesWrite
       14CD  cli.c:cmdAesDump
       14DF  cli.c:cmdAes1Read
       14EC  cli.c:cmdAes1Write
       14F9  cli.c:cmdAes1Dump
       1506  cli.c:cmdAes2Read
       1513  cli.c:cmdAes2Write
       1520  cli.c:cmdAes2Dump
       152D  cli.c:appRun
       153A  cli.c:appPause
       1547  cli.c:appLoop
       1554  _initCli
       155A  cs8416.c:aesWriteByte
       156A  cs8416.c:aesReadByte
       1578  _cs8416Write
       15A5  _cs8416Read
       15E6  _cs8416Enable
       15E8  _cs8416Disable
       15EA  _cs8416Reset
       15EF  _cs8416Init
       1618  _initMenus
       161E  dbparams.c:getSdiStandardAlarm
       1627  _initParams
       1632  gspi.c:gspiSelect
       163A  gspi.c:gspiWriteByte
       1653  gspi.c:gspiWriteWord
       1661  gspi.c:gspiReadByte
       166F  gspi.c:gspiReadWord
       167F  _gspiWrite
       1690  _gspiRead
       16A3  _gs2962Write
       16B1  _gs2962Read
       16BB  _gs2962Init
       16C1  _gs2962Set3GLevel
       1736  _gs2970Write
       1744  _gs2970Read
       174E  _gs2970Init
       1759  gs2970.c:isSdiFormat
       176A  _gs2970ReadVidInfo
       1819  _gs2970SetPayloadID
       1850  _gs2970ReadHDAudioDetect
       1858  _gs2970ReadSDAudioDetect
       1866  leds.c:setLedReg
       189A  _initLeds
       189D  _setAllLeds
       18AC  _setSDLed
       18B3  _setHDLed
       18BA  _set3GLed
       18C1  _setErrLed
       18C8  _setVidLed
       18C9  _setAudioLed
       18D6  _setAesLed
       18E3  _setMetaLed
       18EA  _writeLedReg
       18F5  _initPorts
       190E  _main
       199C  _rxParamReport
       19BB  _rxOgpTime
       19E2  portcli.c:binString
       1A15  _cliRWPort
       1A6B  _cliAllPorts
       1AB9  _cliRWPin
       1B3E  settings.c:readSW1
       1B41  settings.c:readSW2
       1B45  settings.c:readAudioGroups
       1B52  settings.c:readDolbySelector
       1B5F  settings.c:readDialnorm
       1B6C  settings.c:readPcmDelay
       1B79  settings.c:loadSettingsFromEE
       1BA0  settings.c:settingsChanged
       1BE7  settings.c:saveSettingsToEE
       1C03  settings.c:saveRoutSettingsToEE
       1C13  settings.c:saveDolbySettingsToEE
       1C29  _initSettings
       1C69  _updateSettings
       1CC2  _saveAllSettings
       1CC3  _isDashboardControlEnabled
       1CC6  _getDipSwitch
       1CC9  _getAudioGroups
       1CCD  _setAudioGroups
       1CD4  _getDolbySelector
       1CD8  _setDolbySelector
       1CDF  _getDialnormSetting
       1CE3  _setDialnormSetting
       1CEA  _getPcmDelaySetting
       1CEE  _setPcmDelaySetting
       1CF5  _getSdoAudioSource
       1CFD  _setSdoAudioSource
       1D08  _getAesAudioSource
       1D10  _setAesAudioSource
       1D1B  _getSdoLevelSetting
       1D1F  _setSdoLevelSetting
       1D26  _getAesAudioSourceBits
       1D41  _getSdoAudioSourceBits
       1D5C  _setAudioRoutSave
       1D67  _setDolbySave
       1D72  _getSdiStandard
       1D77  _setSdiStandard
       1D8C  _getSdiFormat
       1D91  _parseSdiFormat
       1E4D  _setSdiFormat
       1E69  _getSdiFormatName
       1E94  _getDolbyStatus
       1E99  _getAudioStatusString
       1EF4  _getDspAudioStatus
       1F4F  _setDolbyStatus
       1F6E  _setEmbFormat
       1F83  _getRunStatus
       1F87  _getSdoFormat
       1F8C  _initTaskList
       1F9B  _wait
       1FA3  _waitMillis
       1FB5  _INVERT_DATA
       1FBD  _INVERT_INT_DATA
       1FC2  _MIRROR
       1FD3  _displayByteReg
       200B  _displayWordReg
       2041  _getSoftwareRevString
       205E  _copyVidInfo
       206E  _alteraStatusReset
       20CD  _serDesReset
       2116  _checkConversionModes
       2141  _set1001Flag
       215A  _setupCan
       217A  _initExtObjTable
       2183  extobjcomm.c:getObjectByOid
       21B3  extobjcomm.c:sendExternalObj
       2207  _rxGetExternalObj
       224E  _initMenuComm
       2255  _rxGetMenuSetName
       22C2  _rxGetMenuCount
       230C  _rxGetMenuName
       2394  _rxGetMenuOids
       243D  _rxGetMenuState
       24AF  _sendMenuChangeTrap
       24CA  parcomm.c:sendParamValue
       24FD  parcomm.c:sendArrayElement
       2542  _rxGetNumParams
       2568  _rxGetParamOids
       2603  _rxGetDescriptor
       2661  _rxGetParamName
       26CC  _rxGetParam
       270B  _rxSetParam
       2754  _rxSetRelative
       279F  _rxGetArrayElement
       27E7  _rxSetArrayElement
       2846  _reportToCan
       2855  _reportToBroadcast
       2864  _sendParamChangeTrap
       2881  _initParamManager
       2893  _swapParams
       289C  _setEditPermission
       28A7  _getEditPermission
       28AB  parman.c:checkPermission
       28EA  _setPermissionChecker
       28F9  _isParamEditable
       291C  _isSavePending
       292A  _getEEbank
       292F  _defaultParams
       294D  _defaultParamValue
       295E  _getNumParams
       2963  _getParams
       2968  _getParamByIndex
       297E  _getParamByOid
       29AF  _getParamByTag
       29E0  _addParamListener
       29F8  _setParamBroadcastHandler
       29FD  parman.c:notifyParamListeners
       2A1D  _reportParamValue
       2A2F  _reportParamChange
       2A40  _reportParamValueToBroadcast
       2A58  _setParamValueAbs
       2A95  _setParamElement
       2AD6  _setParamValueRel
       2B0A  _setParamValueInt
       2B31  _displayParam
       2B5C  _displayParams
       2B79  parman.c:getBankAddress
       2B88  parman.c:getDataAddress
       2B90  parman.c:eeReadUint
       2BA2  parman.c:readBankSequence
       2BA9  parman.c:readBankCrc
       2BB2  parman.c:readBankLength
       2BBB  parman.c:computeBankCrc
       2BF3  parman.c:verifyBank
       2C0C  parman.c:findLastValidBank
       2C2C  parman.c:recordTagChange
       2C36  parman.c:createSaveRecord
       2C5C  parman.c:computeDataCrc
       2C97  parman.c:hasDataChanged
       2CDA  parman.c:saveParam
       2D2A  parman.c:startSaving
       2D55  parman.c:finishSaving
       2DA8  parman.c:loadFromBank
       2E0E  parman.c:loadParams
       2E23  _eeSaveTask
       2E55  _initSnmpMap
       2E81  snmpmap.c:useUnused
       2E82  _rxGetMibBaseOid
       2EB6  snmpmap.c:findNamedOid
       2ED3  snmpmap.c:rxGetSnmpOid
       2F57  _rxGetMibObject
       2F78  _rxGetTrapObject
       2F99  _initStatusMonitor
       2FA6  _initStatusBroadcast
       2FB3  _reportStatus
       2FF5  _reportStatusToBroadcast
       3037  _getBoardInfo
       305A  alarmtable.c:isAlarmSettingValid
       305D  alarmtable.c:adjustAlarmSetting
       3065  alarmtable.c:writeAlarmsToString
       30C9  alarmtable.c:encodeAlarmTable
       3136  alarmtable.c:encodeAlarmTablePart
       3152  _writeExternalObj
       3182  intarray.c:getIntArrayIndex
       31A7  intarray.c:getIntArrayElement
       31C1  intarray.c:getIntArrayElementString
       31F1  intarray.c:setIntArrayElement
       3225  intarray.c:nudgeIntArrayElement
       3264  intarray.c:defaultIntArray
       3286  intarray.c:encodeIntArray
       32AA  intarray.c:readIntArrayFromBuffer
       32E1  intarray.c:writeIntArrayToBuffer
       3302  intarray.c:readIntArrayElement
       3323  intarray.c:writeIntArrayElement
       333E  intarray.c:setIntArrayRelative
       3352  intarray.c:setIntArrayToDefault
       335D  intarray.c:getIntArrayToString
       3371  intarray.c:getIntArraySize
       337E  intchoice.c:findIndexOf
       339D  intchoice.c:isValidForIntChoice
       33BD  intchoice.c:adjustIntForChoice
       33F9  intchoice.c:writeChoiceToString
       342F  intchoice.c:encodeIntChoice
       348E  intchoice.c:encodeIntChoicePart
       3520  intconstobj.c:writeIntConstraintPart
       3570  intparam.c:getIntParamValue
       3589  intparam.c:getIntParamValueString
       35B6  intparam.c:setIntParam
       35CC  intparam.c:setIntParamValue
       35EE  intparam.c:nudgeIntParam
       3629  intparam.c:defaultIntParam
       3634  intparam.c:encodeIntParam
       3658  intparam.c:readIntParamValue
       366D  intparam.c:writeIntParamValue
       367D  intparam.c:setIntParamRelative
       3689  intparam.c:setIntParamToDefault
       3694  intparam.c:getIntParamToString
       36A0  intparam.c:getIntParamSize
       36A2  intrange.c:isValidForIntRange
       36BE  intrange.c:adjustIntInRange
       370A  intrange.c:writeIntToString
       371E  intrange.c:encodeIntRange
       3750  intrange.c:encodeIntRangePart
       3775  stringparam.c:getStringParamValue
       37A7  stringparam.c:getStringParamValueString
       37B0  stringparam.c:setStringParam
       37C6  stringparam.c:setStringParamValue
       37E8  stringparam.c:defaultStringParam
       3803  stringparam.c:encodeStringParam
       3827  stringparam.c:readStringParamValue
       3835  stringparam.c:writeStringParamValue
       3846  stringparam.c:setStringParamRelative
       3847  stringparam.c:setStringParamToDefault
       3852  stringparam.c:getStringParamToString
       385E  stringparam.c:getStringParamSize
       386A  stringarray.c:getStringArrayNumElements
       387C  stringarray.c:getMaxElementSize
       3881  stringarray.c:getStringArrayDefaultElementValue
       38B8  stringarray.c:getStringArrayIndex
       38DC  stringarray.c:getStringArrayElement
       3902  stringarray.c:getStringArrayElementString
       3915  stringarray.c:setStringArrayElement
       3949  stringarray.c:defaultStringArray
       3979  stringarray.c:encodeStringArray
       399D  stringarray.c:readStringArrayFromBuffer
       3A09  stringarray.c:writeStringArrayToBuffer
       3A46  stringarray.c:readStringArrayElement
       3A7A  stringarray.c:writeStringArrayElement
       3AA7  stringarray.c:setStringArrayRelative
       3AA8  stringarray.c:setStringArrayToDefault
       3AC2  stringarray.c:getStringArrayToString
       3AE1  stringarray.c:getStringArraySize
       3AED  intrangestep.c:getStepsOf
       3B03  intrangestep.c:getValueOf
       3B1A  intrangestep.c:getMaxStepsOf
       3B33  intrangestep.c:isValidForIntRange
       3B5C  intrangestep.c:adjustIntAsValid
       3B90  intrangestep.c:writeIntToString
       3BA4  intrangestep.c:encodeIntRange
       3BD6  intrangestep.c:encodeIntRangePart
       3BFB  int32rangestep.c:getStepsOf
       3C20  int32rangestep.c:getValueOf
       3C45  int32rangestep.c:getMaxStepsOf
       3C6C  int32rangestep.c:isValidForIntRange
       3CC5  int32rangestep.c:adjustIntAsValid
       3D0A  int32rangestep.c:writeIntToString
       3D27  int32rangestep.c:encodeIntRange
       3D60  int32rangestep.c:encodeIntRangePart
       3D87  _getParamName
       3D94  _getParamString
       3DA7  _readParamValue
       3DBE  _writeParamValue
       3DD1  _readParamElement
       3DF6  _writeParamElement
       3E19  _setParamToDefault
       3E2A  _setParamRelative
       3E3D  _getParamSize
       3E4E  _getParamType
       3E5A  _parAccessReadWrite
       3E5C  _parAccessReadOnly
       3E5E  _writeParamDescriptor
       3ECE  _getAdcValue
       3EE9  _getAdcBin
       3EFA  _getAdcLetter
       3F0B  _getSlotID
       3F10  _getRearModuleType
       3F13  _getOptionCardType
       3F16  _getBoardType
       3F19  _getBoardIssue
       3F1C  _getBoardRevision
       3F1F  _writeUint
       3F29  _readUint
       3F31  _writeUlong
       3F48  _readUlong
       3F73  _writeFloat
       3F82  _readFloat
       3F95  _initRearModule
       3F9E  _getRearModuleName
       400E  _rxAvail
       4017  _canInit
       4083  _setCanTaskID
       4086  candrv.c:enableRxMob
       40B4  candrv.c:disableRxMob
       40C7  _findRxAddress
       40DB  _canAddRxAddress
       4104  _canRemoveRxAddress
       411C  _canClearErrors
       4143  _canErrorReport
       4186  _canClearBuffers
       4193  _canResetMob
       41AE  _canISR
       42E8  _canTxSpace
       4300  _canSetRxHandler
       4305  candrv.c:getRxHandler
       430A  candrv.c:startTx
       435A  _queueTx
       439A  _canSend
       4444  _clearRxMessage
       444D  _getEmptyRxMessage
       446C  _getRxMessageOf
       4491  _getRxMessageForAddr
       44AE  _clearOldRxMessages
       44CC  _receiveFrame
       45FD  _canReceive
       463F  _flagUnusedArguments
       4641  _flagUnusedArgument
       4644  _clockInit
       4651  _timer_isr
       466C  clock.c:getSubsec
       4674  clock.c:resetSubsec
       467E  _updateClock
       46BF  _setClock
       46D4  _getSecond
       46D7  _getClock
       46E7  _getUpTime
       46F4  _getTickCount
       46FC  _setTickHandler
       4701  _getSystemTime
       4764  _getElapsedTime
       47E6  _initCliMenu
       47F4  _setUploadHandler
       47F9  _showCliMenu
       4830  command.c:showError
       483F  _showPrompt
       4843  _processLine
       48B1  _getMessageCrc
       48DA  _getByteCrc
       48F1  _eeprom_isr
       493E  eeprom.c:_eepromLimit
       4953  _isEepromReady
       4961  _startEepromWrite
       4991  _eepromReadByte
       4998  __eepromWriteByte
       49A0  _eepromWriteByte
       49AE  _eepromRead
       49CB  _eepromWrite
       49E8  _eepromCompare
       4A11  _setLogVerbosity
       4A1D  _getLogVerbosity
       4A21  _errlog
       4A55  gearos.c:osIdleTask
       4A62  gearos.c:osGetTask
       4A8E  _osInit
       4AB4  _osSetIdleTask
       4AB9  _osSignal
       4AD1  _osGetTaskID
       4AF4  _osRun
       4B01  _headroomCounter
       4B30  _getHeadroom
       4B35  hexio.c:parseNibble
       4B46  _parseByte
       4B61  _parseHex
       4B9B  _setOgpLocalAddr
       4BA0  _getOgpLocalAddr
       4BA3  _isOgpLocalAddr
       4BB2  _setOgpSender
       4BB7  _ogpInit
       4BC1  _ogpSendMessage
       4BE1  _ogpSendReply
       4BF8  _ogpSendErrorMessage
       4C0C  _ogpSendTrap
       4C1B  _ogpSendRestartTrap
       4C24  _reboot
       4C3A  _readFlashBytes
       4C60  _readFlashString
       4C95  _copyConstString
       4CBA  _readSupplierName
       4CE1  _getSupplierName
       4CFA  _readHardwareType
       4D0F  _getHardwareType
       4D20  _readProductType
       4D45  _getProductType
       4D5E  _readSerialNumber
       4D73  _getSerialNumber
       4D8A  _readMibBaseOid
       4D9F  _getMibBaseOid
       4DBF  _readProductName
       4DDB  _getProductName
       4DF4  _getCardDescriptor
       4E04  _isSupportedUpgrade
       4E17  _setBaseProductInfo
       4E5A  putchar.c:ogpPutc
       4E9D  _putchar$device_specific$
       4EA6  _debugMsgHandler
       4EA7  _cmdMsgHandler
       4EC2  _initRxMsgProc
       4ED0  _getRxMessageCount
       4ED3  _rxMsgProc
       4F22  _initStackCheck
       4F39  _runStackCheck
       4F62  _getStackMargin
       4F77  _strtrim
       4FAB  _strparse
       5023  _strequal
       5036  timers.c:updateTaskTimers
       5062  _resetTaskTimer
       507F  timers.c:updateOneShots
       50B2  _updateTimers
       50B5  _initTaskTimers
       50E7  _startOneShot
       5118  _spinDelay
       5127  _sendUpgradeWait
       5143  upgrade.c:isCompatibleProduct
       515B  _startUpgrade
       51B6  _upgradePage
       51D2  _verifyUpgrade
       51EE  _rebootApp
       5210  _wdgDisable
       5217  _wdgEnable
       521F  _wdgPing
       5284  __cprint
       5788  _memcpy
       5796  _strcat
       57A3  _strcmp
       57B0  _strlen
       57BC  push_arg4
       57BE  push_arg2
       57C1  asr32
       57CD  mod16s
       57D1  div16s
       57EB  mod16u
       57ED  div16u
       57EE  xdiv16u
       5807  div32u
       5809  mod32u
       580D  div32s
       580F  mod32s
       583B  long_div_prolog
       584E  long_div_epilog
       585E  tst_R16_R19
       5863  tst_R24_R27
       5868  neg_R24_R27
       5871  mod8u
       5873  div8u
       5874  xdiv8u
       5889  elpm32
       589D  empy16s
       58AD  empy32s
       58AD  empy32u
       58E1  pop_xgset003C
       58E6  pop_xgset00FC
       58ED  pop_xgset30FC
       58F6  pop_xgsetF0FC
       5901  push_xgsetF0FC
       5903  push_xgset30FC
       5905  push_xgset00FC
       5907  push_xgset003C
       590C  push_xgset300C
       5911  pop_xgset300C
       5916  push_xgsetF000
       591B  pop_xgsetF000
       5920  push_xgsetF00C
       5927  pop_xgsetF00C
       592E  push_xgset303C
       5935  pop_xgset303C
       593C  push_xgsetF03C
       5945  pop_xgsetF03C
       594E  xicall
       5957  xicallx
       5960  neg32
       5969  long_prolog
       5977  long_epilog
       5982  tstzero1
       5988  tstzero2
       598E  lpm32
       59A2  lsl16
       59A9  lsl32
       59B5  lsl8
       59BB  lsr16
       59C2  lsr8
       59C8  mpy16s
       59DC  asgncblk
       59F5  fpsub
       59F7  fpadd
       59F8  fpadd_alt
       5A5D  fpadd1
       5A67  fpsub1
       5A71  fpdiv1
       5A7A  fpdiv2
       5A84  fpdiv1x
       5A90  fpdiv2x
       5B21  fpmul
       5B68  fpmul1
       5B72  unpacks
       5B7A  tstR16_R19
       5B82  unpacku
       5B97  normalize_and_pack
       5BC5  pack
       5BCF  fpneg
       5BD6  fpneg2
       5BDC  saveR8toR25
       5BEB  restoreR8toR25
       5BFA  fpcmp
       5C07  fpcmp1
       5C12  fpcmp2
       5C1E  _cmemcpyx
       5C2A  _cstrcat
       5C38  _cstrcmp
       5C47  _cstrcpy
       5C51  _cstrlen
       5C5E  _cstrncpy
       5C72  _cprintf
       5C91  __csdepi
       5C9B  _csprintf
       5CC6  _atoi
       5D1D  _ftoa
       5EE3  _itoa
       5F6A  _ltoa
       603E  _ultoa
       60C1  _utoa
       611A  _isdigit
       6128  _islower
       6136  _isprint
       6144  _isspace
       6152  _toupper
       6169  __FormatFP_1
       66B8  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0186 =    390. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  __data_start
       0100  apptask.c:appTaskID
       0101  apptask.c:runCtrl
       0102  apptask.c:pDialnorm
       0103  leds.c:ledReg1
       0104  leds.c:ledReg2
       0105  _outport
       0113  _inport
       0121  _portdir
       012F  settings.c:dashboardEnabled
       0130  settings.c:dipsEnabled
       0131  settings.c:settingsInit
       0132  settings.c:dipSwitch
       0133  settings.c:audioGroups
       0134  settings.c:dolbySelector
       0135  settings.c:dialnormSetting
       0136  settings.c:pcmDelaySetting
       0137  settings.c:sdoLevelSetting
       0138  sigstat.c:sdiFormat
       013A  sigstat.c:sdiStandard
       013C  sigstat.c:sdiStatus
       013E  sigstat.c:dolbyStatus
       0140  sigstat.c:embFormat
       0142  sigstat.c:dspAudio
       014A  sigstat.c:runStatus
       014B  sigstat.c:sdoFormat
       014D  _osTaskList
       015C  _osTimers
       0171  wbsutils.c:goInReset
       0172  wbsutils.c:wentInReset
       0173  extobjcomm.c:objects
       0175  extobjcomm.c:numObjects
       0177  menucomm.c:menuGroups
       0179  menucomm.c:numGroups
       017A  parman.c:params
       017C  parman.c:numParams
       017E  parman.c:editPermission
       017F  parman.c:numListeners
       0180  parman.c:tagChanged
       0181  parman.c:ticksSinceChange
       0182  parman.c:savingNow
       0183  parman.c:currBank
       0184  parman.c:saveBank
       0185  parman.c:bankSeq
       0187  parman.c:saveIndex
       0189  parman.c:saveOffset
       018B  parman.c:saveCrc
       018D  parman.c:isEditPermitted
       018F  parman.c:tick
       0190  snmpmap.c:mibOids
       0192  snmpmap.c:mibCount
       0194  snmpmap.c:trapOids
       0196  snmpmap.c:trapCount
       0198  statmon.c:params
       019A  statmon.c:numPars
       019B  statmon.c:broadcastParams
       019D  statmon.c:numBroadcastPars
       019E  statmon.c:tick
       01A0  statmon.c:broadcastTick
       01A2  board.c:m_rearMoudleId
       01A4  board.c:m_rmLength_i
       01A6  candrv.c:rxrp
       01A7  candrv.c:rxwp
       01A8  candrv.c:txrp
       01A9  candrv.c:txwp
       01AA  candrv.c:rxAddr
       01AE  candrv.c:txmob
       01AF  candrv.c:txState
       01B0  candrv.c:rxHandler
       01B2  candrv.c:canTaskID
       01B3  candrv.c:ackErrSinceTx
       01B4  clock.c:bootTime
       01B8  clock.c:secSinceBoot
       01BC  clock.c:subsec
       01BE  clock.c:tickCount
       01C0  clock.c:sectick
       01C1  clock.c:tickFunc
       01C3  clock.c:prevTick
       01C5  command.c:menu
       01C7  command.c:menuSize
       01C8  command.c:uploadHandler
       01CA  eeprom.c:asyncSource
       01CC  eeprom.c:asyncDest
       01CE  eeprom.c:asyncCount
       01D0  errlog.c:verbosity
       01D1  errlog.c:vlabel
       01D9  gearos.c:taskmax
       01DA  gearos.c:tasks
       01DC  gearos.c:idletask
       01DE  headroom.c:headroom
       01E0  headroom.c:count
       01E2  headroom.c:prev
       01E3  ogp.c:sender
       01E5  ogp.c:localAddr
       01E6  product.c:supplierName
       01E8  product.c:productType
       01EA  product.c:cardDescriptor
       01EC  product.c:mibBaseOid
       01EE  product.c:upgradesAllowed
       01EF  product.c:ptabOk
       01F0  putchar.c:count
       01F1  rxmsgproc.c:dispatchTable
       01F3  rxmsgproc.c:numHandlers
       01F4  rxmsgproc.c:msgCount
       01F5  timers.c:numTimers
       01F6  timers.c:taskTimers
       01F8  timers.c:oneShots
       0286  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0286   09F1 =   2545. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0286  apptask.c:signalReg
       0286  __bss_start
       0287  apptask.c:desResetStatus
       0288  apptask.c:serResetStatus
       0289  settings.c:aesAudioSource
       028B  settings.c:sdoAudioSource
       028F  wbsutils.c:serReg
       0291  wbsutils.c:desReg
       0293  parman.c:saveBuffer
       0393  parman.c:broadcastHandler
       0395  parman.c:listeners
       039D  candrv.c:rxMessage
       06C7  candrv.c:canErrors
       06D9  candrv.c:txbuff
       0A19  candrv.c:rxbuff
       0BED  product.c:ptabHeader
       0BFD  putchar.c:msgbuf
       0C77  __bss_end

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
gspi.o	[ gspi.c ]
gs2962.o	[ gs2962.c ]
gs2970.o	[ gs2970.c ]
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
<library>	[ _cprintf.s, memcpy.s, strcat.s, strcmp.s, strlen.s, asave.s, asr32.s, div16s.s, div16u.s, div32.s, div8u.s ]
[ elpm32.s, emul16s.s, emul32.s, gpop2.s, gpop3.s, gpop4.s, gpop5.s, gpush.s, gpushx.s, gpushy.s, gpushz.s ]
[ gpusha.s, gpushb.s, icall.s, icallx.s, lneg.s, longutil.s, lpm32.s, lsl16.s, lsl32.s, lsl8.s, lsr16.s ]
[ lsr8.s, mpy16s.s, pmstruct.s, fpadd.s, fpadd1.s, fpsub1.s, fpdiv_new.s, fpmulnew.s, fpmul1.s, fputil.s ]
[ fpcmp.s, fpcmp1.s, fpcmp2.s, cmemcpyx.s, cstrcat.s, cstrcmp.s, cstrcpy.s, cstrlen.s, cstrncpy.s, cprintf.s ]
[ csprintf.s, atoi.s, ftoa.s, itoa.s, ltoa.s, ultoa.s, utoa.s, isdigit.s, islower.s, isprint.s, isspace.s ]
[ ctype.s, toupper.s, formatfp1.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x30

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

