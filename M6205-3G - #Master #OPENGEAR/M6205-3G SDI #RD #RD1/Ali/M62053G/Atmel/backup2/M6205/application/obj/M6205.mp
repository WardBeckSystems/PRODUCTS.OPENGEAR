NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                        func_lit   0094   014C =    332. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0094  __func_lit_start
       01E0  __func_lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             lit   01E0   1885 =   6277. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       01E0  __lit_start
       01FC  _menuItems
       0881  _selector
       0884  _maxDevice
       0885  _productOids
       088F  _statusOids
       0899  _debugOids
       08A1  _statusMenu
       08B6  dbmenus.c:audioRoutingOids
       08B8  dbmenus.c:dolbySettingsOids
       08BC  _configMenu
       08CA  dbmenus.c:cardMenu
       091E  dbparams.c:enableValues
       0926  dbparams.c:enableChoice
       092C  dbparams.c:fullNameStringParam
       0935  _productFullNameParam
       0943  dbparams.c:websiteStringParam
       094C  _supportWebsiteParam
       095A  dbparams.c:formatStringParam
       0963  _sdiFormatParam
       0971  dbparams.c:eAudioStringParam
       097A  _eAudioStatusParam
       0988  dbparams.c:dspAudioStringParam
       0991  _dspAudioStatusParam
       099F  _stdAlarms
       09B3  dbparams.c:stdAlarmTable
       09B9  _sdiStandardIntParam
       09C1  _sdiStandardParam
       09CF  _dolbyAlarms
       09E7  dbparams.c:dolbyAlarmTable
       09ED  _dolbyStatusIntParam
       09F5  _dolbyStatusParam
       0A03  dbparams.c:sdoLevelValues
       0A0F  dbparams.c:sdoLevelChoice
       0A15  dbparams.c:sdoLevelIntParam
       0A1D  _sdoLevelParam
       0A2B  dbparams.c:audioGroupValues
       0A3B  dbparams.c:audioGroupChoice
       0A41  dbparams.c:audioGroupIntParam
       0A49  _audioGroupParam
       0A57  dbparams.c:dolbyValues
       0A67  dbparams.c:dolbyChoice
       0A6D  dbparams.c:dolbySelectIntParam
       0A75  _dolbySelectParam
       0A83  dbparams.c:dialnormIntParam
       0A8B  _dialnormParam
       0A99  dbparams.c:pcmDelayIntParam
       0AA1  _pcmDelayParam
       0AAF  dbparams.c:audioSourceValues
       0AB7  dbparams.c:audioSourceChoice
       0ABD  dbparams.c:groupValues
       0ACD  dbparams.c:groupChoice
       0AD3  _groupNameIntArray
       0ADE  _groupHeaderParam
       0AEC  _sdoAudioSourceIntArray
       0AF7  _sdoAudioSourceParam
       0B05  _aesNameIntArray
       0B10  _aesHeaderParam
       0B1E  _aesAudioSourceIntArray
       0B29  _aesAudioSourceParam
       0B37  dbparams.c:runValues
       0B3F  dbparams.c:runChoice
       0B45  dbparams.c:runStateIntParam
       0B4D  _runStateParam
       0B5B  dbparams.c:sdoValues
       0BB3  dbparams.c:sdoFormatStringParam
       0BBC  _sdoFormatParam
       0BCA  _dbParams
       0EE4  main.c:monParams
       1061  _formatTable
       10AC  _audioTable
       1221  _msgHandlers
       12CF  _productStringParam
       12D8  _productParam
       12E6  _supplierStringParam
       12EF  _supplierParam
       12FD  _sernumStringParam
       1306  _sernumParam
       1314  _boardStringParam
       131D  _boardRevParam
       132B  _optionCardIntParam
       1333  _optionCardParam
       1341  _rearModuleStringParam
       134A  _rearModuleParam
       1358  _softwareStringParam
       1361  _softwareParam
       136F  _currentIntParam
       1377  _currentParam
       1385  _voltageIntParam
       138D  _voltageParam
       139B  _ramIntParam
       13A3  _ramParam
       13B1  _headroomIntParam
       13B9  _headroomParam
       13C7  _eebankIntParam
       13CF  _eebankParam
       13DD  _lockValues
       13E5  _lockChoice
       13EB  _lockIntParam
       13F3  _cardLockParam
       1401  _verbValues
       1411  _verbChoice
       1417  _verbIntParam
       141F  _verbosityParam
       151F  _alarmTableType
       1530  _intArrayType
       1547  _intChoiceType
       155D  _intConstraintObjectType
       1561  _intParamType
       1578  _intRangeType
       1586  _stringParamType
       159A  _stringArrayType
       15B4  _intRangeStepType
       15C2  _int32RangeStepType
       165E  _crcTable
       194C  __ctype
       1A65  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   1A65   0193 =    403. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       1A65  __idata_start
       1BF8  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   1BF8   B48C =  46220. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0DFC  __text_start
       0DFC  __start
       0E1C  _exit
       0E1D  _initAppTask
       0E24  _signalAppTask
       0E29  _setRunControl
       0E2C  _runAppTask
       0E33  apptask.c:appInit
       0E34  _configureAudioDemux
       0E74  apptask.c:readExternalAudioStatus
       0E76  apptask.c:hdAudioPairDetect
       0E88  apptask.c:getEmbeddedAudioInfo
       0EC5  apptask.c:getExternalAudioInfo
       0EF9  apptask.c:updateHardwareState
       0F03  apptask.c:updateStatusParams
       0F04  apptask.c:updateLeds
       0F71  _updateDialnorm
       0F92  _appTask
       10AC  altera.c:alteraRWRegByte
       10C5  _alteraSwapSignalReg
       110E  _alteraSwapFullReg
       1161  _alteraInitRegIO
       116A  _isAlteraReady
       116D  _enableAltera
       1170  _disableAltera
       1173  _resetAltera
       117E  altspi.c:alteraRWByte
       1197  altspi.c:alteraReadWrite
       11A7  _alteraRead
       11AF  _alteraWrite
       11BA  _alteraInitSpi
       11C1  _getSupplyVoltage
       11C4  _getCardCurrent
       11C7  _getRearModuleId
       11D7  _showVersion
       1205  cli.c:adcToBin
       1217  cli.c:showAdc
       1237  cli.c:displayAltReg
       1266  cli.c:cmdAltRead
       1299  cli.c:cmdAltWrite
       12FF  cli.c:cmdAltDump
       130C  cli.c:displayDesReg
       1345  cli.c:cmdDesRead
       136E  cli.c:cmdDesWrite
       13DB  cli.c:cmdDesDump
       1421  cli.c:cmdDesVid
       142F  cli.c:displaySerReg
       1468  cli.c:cmdSerRead
       1491  cli.c:cmdSerWrite
       14FE  cli.c:cmdSerDump
       156F  cli.c:cmdSerVid
       157D  cli.c:displayAesReg
       15B3  cli.c:cmdAesRead
       15E0  cli.c:cmdAesWrite
       164B  cli.c:cmdAesDump
       165D  cli.c:cmdAes1Read
       166A  cli.c:cmdAes1Write
       1677  cli.c:cmdAes1Dump
       1684  cli.c:cmdAes2Read
       1691  cli.c:cmdAes2Write
       169E  cli.c:cmdAes2Dump
       16AB  cli.c:appRun
       16B8  cli.c:appPause
       16C5  cli.c:appLoop
       16D2  _initCli
       16D8  cs8416.c:aesWriteByte
       16E8  cs8416.c:aesReadByte
       16F6  _cs8416Write
       1723  _cs8416Read
       1764  _cs8416Enable
       1766  _cs8416Disable
       1768  _cs8416Reset
       176D  _cs8416Init
       1796  _initMenus
       179C  dbparams.c:getSdiStandardAlarm
       17A5  dbparams.c:getGroupName
       17AD  dbparams.c:getAesName
       17B5  dbparams.c:getSdoFormatName
       180B  _initParams
       1816  gspi.c:gspiSelect
       181E  gspi.c:gspiWriteByte
       1837  gspi.c:gspiWriteWord
       1845  gspi.c:gspiReadByte
       1853  gspi.c:gspiReadWord
       1863  _gspiWrite
       1874  _gspiRead
       1887  _gs2962Write
       1895  _gs2962Read
       189F  _gs2962Init
       18A0  _gs2962Set3GLevel
       1914  _gs2970Write
       1922  _gs2970Read
       192C  _gs2970Init
       1937  gs2970.c:isSdiFormat
       1948  _gs2970ReadVidInfo
       19F7  _gs2970SetPayloadID
       1A14  _gs2970ReadHDAudioDetect
       1A1C  _gs2970ReadSDAudioDetect
       1A2A  leds.c:setLedReg
       1A5E  _initLeds
       1A61  _setAllLeds
       1A70  _setSDLed
       1A77  _setHDLed
       1A7E  _set3GLed
       1A85  _setErrLed
       1A8C  _setVidLed
       1A8D  _setAudioLed
       1A9A  _setAesLed
       1AA7  _setMetaLed
       1AAE  _writeLedReg
       1AB9  _initPorts
       1AD2  _main
       1B60  _rxParamReport
       1B7F  _rxOgpTime
       1BA6  portcli.c:binString
       1BD9  _cliRWPort
       1C2F  _cliAllPorts
       1C7D  _cliRWPin
       1D02  settings.c:readSW1
       1D05  settings.c:readSW2
       1D09  settings.c:readAudioGroups
       1D16  settings.c:readDolbySelector
       1D23  settings.c:readDialnorm
       1D30  settings.c:readPcmDelay
       1D3D  settings.c:loadSettingsFromEE
       1D64  settings.c:settingsChanged
       1DAB  settings.c:saveSettingsToEE
       1DCA  _initSettings
       1E01  _updateSettings
       1E68  _saveAllSettings
       1E69  _isDashboardControlEnabled
       1E6C  _getDipSwitch
       1E6F  _getAudioGroups
       1E73  _setAudioGroups
       1E7A  _getDolbySelector
       1E7E  _setDolbySelector
       1E85  _getDialnormSetting
       1E89  _setDialnormSetting
       1E90  _getPcmDelaySetting
       1E94  _setPcmDelaySetting
       1E9B  _getSdoAudioSource
       1EA3  _setSdoAudioSource
       1EAE  _getAesAudioSource
       1EB6  _setAesAudioSource
       1EC1  _getSdoLevelSetting
       1EC5  _setSdoLevelSetting
       1ECC  _getAesAudioSourceBits
       1EE7  _getSdoAudioSourceBits
       1F02  _getSdiStandard
       1F07  _setSdiStandard
       1F1C  _getSdiFormat
       1F21  _parseSdiFormat
       1FDD  _setSdiFormat
       1FF9  _getSdiFormatName
       2024  _getDolbyStatus
       2029  _getAudioStatusString
       2084  _getDspAudioStatus
       20DF  _setDspAudioStatus
       2127  _setDolbyStatus
       2146  _setEmbFormat
       215B  _getRunStatus
       215F  _setRunStatus
       217A  _getSdoFormat
       217F  _setSdoFormat
       2194  _initTaskList
       21A3  _wait
       21AB  _waitMillis
       21BD  _INVERT_DATA
       21C5  _INVERT_INT_DATA
       21CA  _MIRROR
       21DB  _displayByteReg
       2213  _displayWordReg
       2249  _getSoftwareRevString
       2266  _copyVidInfo
       2276  _alteraStatusReset
       22D5  _setupCan
       22F5  _initExtObjTable
       22FE  extobjcomm.c:getObjectByOid
       232E  extobjcomm.c:sendExternalObj
       2382  _rxGetExternalObj
       23C9  _initMenuComm
       23D0  _rxGetMenuSetName
       243D  _rxGetMenuCount
       2487  _rxGetMenuName
       250F  _rxGetMenuOids
       25B8  _rxGetMenuState
       262A  _sendMenuChangeTrap
       2645  parcomm.c:sendParamValue
       2678  parcomm.c:sendArrayElement
       26BD  _rxGetNumParams
       26E3  _rxGetParamOids
       277E  _rxGetDescriptor
       27DC  _rxGetParamName
       2847  _rxGetParam
       2886  _rxSetParam
       28CF  _rxSetRelative
       291A  _rxGetArrayElement
       2962  _rxSetArrayElement
       29C1  _reportToCan
       29D0  _reportToBroadcast
       29DF  _sendParamChangeTrap
       29FC  _initParamManager
       2A0F  _swapParams
       2A18  _setEditPermission
       2A23  _getEditPermission
       2A27  parman.c:checkPermission
       2A66  _setPermissionChecker
       2A75  _isParamEditable
       2A98  _isSavePending
       2AA6  _getEEbank
       2AAB  _defaultParams
       2AC9  _defaultParamValue
       2ADA  _getNumParams
       2ADF  _getParams
       2AE4  _getParamByIndex
       2AFA  _getParamByOid
       2B2B  _getParamByTag
       2B5C  _addParamListener
       2B74  _setParamBroadcastHandler
       2B79  parman.c:notifyParamListeners
       2B99  _reportParamValue
       2BAB  _reportParamChange
       2BBC  _reportParamValueToBroadcast
       2BD4  _setParamValueAbs
       2C11  _setParamElement
       2C52  _setParamValueRel
       2C86  _setParamValueInt
       2CAD  _displayParam
       2CD8  _displayParams
       2CF5  parman.c:getBankAddress
       2D04  parman.c:getDataAddress
       2D0C  parman.c:eeReadUint
       2D1E  parman.c:readBankSequence
       2D25  parman.c:readBankCrc
       2D2E  parman.c:readBankLength
       2D37  parman.c:computeBankCrc
       2D6F  parman.c:verifyBank
       2D88  parman.c:findLastValidBank
       2DA8  parman.c:recordTagChange
       2DB2  parman.c:createSaveRecord
       2DD8  parman.c:computeDataCrc
       2E13  parman.c:hasDataChanged
       2E56  parman.c:saveParam
       2EA6  parman.c:startSaving
       2ED1  parman.c:finishSaving
       2F24  parman.c:loadFromBank
       2F8A  parman.c:loadParams
       2F9F  _eeSaveTask
       2FDF  _initSnmpMap
       300B  snmpmap.c:useUnused
       300C  _rxGetMibBaseOid
       3040  snmpmap.c:findNamedOid
       305D  snmpmap.c:rxGetSnmpOid
       30E1  _rxGetMibObject
       3102  _rxGetTrapObject
       3123  _initStatusMonitor
       3130  _initStatusBroadcast
       313D  _reportStatus
       317F  _reportStatusToBroadcast
       31C1  _getBoardInfo
       31E4  alarmtable.c:isAlarmSettingValid
       31E7  alarmtable.c:adjustAlarmSetting
       31EF  alarmtable.c:writeAlarmsToString
       3253  alarmtable.c:encodeAlarmTable
       32C0  alarmtable.c:encodeAlarmTablePart
       32DC  _writeExternalObj
       330C  intarray.c:getIntArrayIndex
       3331  intarray.c:getIntArrayElement
       334B  intarray.c:getIntArrayElementString
       337B  intarray.c:setIntArrayElement
       33AF  intarray.c:nudgeIntArrayElement
       33EE  intarray.c:defaultIntArray
       3410  intarray.c:encodeIntArray
       3434  intarray.c:readIntArrayFromBuffer
       346B  intarray.c:writeIntArrayToBuffer
       348C  intarray.c:readIntArrayElement
       34AD  intarray.c:writeIntArrayElement
       34C8  intarray.c:setIntArrayRelative
       34DC  intarray.c:setIntArrayToDefault
       34E7  intarray.c:getIntArrayToString
       34FB  intarray.c:getIntArraySize
       3508  intchoice.c:findIndexOf
       3527  intchoice.c:isValidForIntChoice
       3547  intchoice.c:adjustIntForChoice
       3583  intchoice.c:writeChoiceToString
       35B9  intchoice.c:encodeIntChoice
       3618  intchoice.c:encodeIntChoicePart
       36AA  intconstobj.c:writeIntConstraintPart
       36FA  intparam.c:getIntParamValue
       3713  intparam.c:getIntParamValueString
       3740  intparam.c:setIntParam
       3756  intparam.c:setIntParamValue
       3778  intparam.c:nudgeIntParam
       37B3  intparam.c:defaultIntParam
       37BE  intparam.c:encodeIntParam
       37E2  intparam.c:readIntParamValue
       37F7  intparam.c:writeIntParamValue
       3807  intparam.c:setIntParamRelative
       3813  intparam.c:setIntParamToDefault
       381E  intparam.c:getIntParamToString
       382A  intparam.c:getIntParamSize
       382C  intrange.c:isValidForIntRange
       3848  intrange.c:adjustIntInRange
       3894  intrange.c:writeIntToString
       38A8  intrange.c:encodeIntRange
       38DA  intrange.c:encodeIntRangePart
       38FF  stringparam.c:getStringParamValue
       3931  stringparam.c:getStringParamValueString
       393A  stringparam.c:setStringParam
       3950  stringparam.c:setStringParamValue
       3972  stringparam.c:defaultStringParam
       398D  stringparam.c:encodeStringParam
       39B1  stringparam.c:readStringParamValue
       39BF  stringparam.c:writeStringParamValue
       39D0  stringparam.c:setStringParamRelative
       39D1  stringparam.c:setStringParamToDefault
       39DC  stringparam.c:getStringParamToString
       39E8  stringparam.c:getStringParamSize
       39F4  stringarray.c:getStringArrayNumElements
       3A06  stringarray.c:getMaxElementSize
       3A0B  stringarray.c:getStringArrayDefaultElementValue
       3A42  stringarray.c:getStringArrayIndex
       3A66  stringarray.c:getStringArrayElement
       3A8C  stringarray.c:getStringArrayElementString
       3A9F  stringarray.c:setStringArrayElement
       3AD3  stringarray.c:defaultStringArray
       3B03  stringarray.c:encodeStringArray
       3B27  stringarray.c:readStringArrayFromBuffer
       3B93  stringarray.c:writeStringArrayToBuffer
       3BD0  stringarray.c:readStringArrayElement
       3C04  stringarray.c:writeStringArrayElement
       3C31  stringarray.c:setStringArrayRelative
       3C32  stringarray.c:setStringArrayToDefault
       3C4C  stringarray.c:getStringArrayToString
       3C6B  stringarray.c:getStringArraySize
       3C77  intrangestep.c:getStepsOf
       3C8D  intrangestep.c:getValueOf
       3CA4  intrangestep.c:getMaxStepsOf
       3CBD  intrangestep.c:isValidForIntRange
       3CE6  intrangestep.c:adjustIntAsValid
       3D1A  intrangestep.c:writeIntToString
       3D2E  intrangestep.c:encodeIntRange
       3D60  intrangestep.c:encodeIntRangePart
       3D85  int32rangestep.c:getStepsOf
       3DAA  int32rangestep.c:getValueOf
       3DCF  int32rangestep.c:getMaxStepsOf
       3DF6  int32rangestep.c:isValidForIntRange
       3E4F  int32rangestep.c:adjustIntAsValid
       3E94  int32rangestep.c:writeIntToString
       3EB1  int32rangestep.c:encodeIntRange
       3EEA  int32rangestep.c:encodeIntRangePart
       3F11  _getParamName
       3F1E  _getParamString
       3F31  _readParamValue
       3F48  _writeParamValue
       3F5B  _readParamElement
       3F80  _writeParamElement
       3FA3  _setParamToDefault
       3FB4  _setParamRelative
       3FC7  _getParamSize
       3FD8  _getParamType
       3FE4  _parAccessReadWrite
       3FE6  _parAccessReadOnly
       3FE8  _writeParamDescriptor
       4058  _getAdcValue
       4073  _getAdcBin
       4084  _getAdcLetter
       4095  _getSlotID
       409A  _getRearModuleType
       409D  _getOptionCardType
       40A0  _getBoardType
       40A3  _getBoardIssue
       40A6  _getBoardRevision
       40A9  _writeUint
       40B3  _readUint
       40BB  _writeUlong
       40D2  _readUlong
       40FD  _writeFloat
       410C  _readFloat
       411F  _initRearModule
       4128  _getRearModuleName
       4198  _rxAvail
       41A1  _canInit
       420D  _setCanTaskID
       4210  candrv.c:enableRxMob
       423E  candrv.c:disableRxMob
       4251  _findRxAddress
       4265  _canAddRxAddress
       428E  _canRemoveRxAddress
       42A6  _canClearErrors
       42CD  _canErrorReport
       4310  _canClearBuffers
       431D  _canResetMob
       4338  _canISR
       4472  _canTxSpace
       448A  _canSetRxHandler
       448F  candrv.c:getRxHandler
       4494  candrv.c:startTx
       44E4  _queueTx
       4524  _canSend
       45CE  _clearRxMessage
       45D7  _getEmptyRxMessage
       45F6  _getRxMessageOf
       461B  _getRxMessageForAddr
       4638  _clearOldRxMessages
       4656  _receiveFrame
       4787  _canReceive
       47C9  _flagUnusedArguments
       47CB  _flagUnusedArgument
       47CE  _clockInit
       47DB  _timer_isr
       47F6  clock.c:getSubsec
       47FE  clock.c:resetSubsec
       4808  _updateClock
       4849  _setClock
       485E  _getSecond
       4861  _getClock
       4871  _getUpTime
       487E  _getTickCount
       4886  _setTickHandler
       488B  _getSystemTime
       48EE  _getElapsedTime
       4970  _initCliMenu
       497E  _setUploadHandler
       4983  _showCliMenu
       49BA  command.c:showError
       49C9  _showPrompt
       49CD  _processLine
       4A3B  _getMessageCrc
       4A64  _getByteCrc
       4A7B  _eeprom_isr
       4AC8  eeprom.c:_eepromLimit
       4ADD  _isEepromReady
       4AEB  _startEepromWrite
       4B1B  _eepromReadByte
       4B22  __eepromWriteByte
       4B2A  _eepromWriteByte
       4B38  _eepromRead
       4B55  _eepromWrite
       4B72  _eepromCompare
       4B9B  _setLogVerbosity
       4BA7  _getLogVerbosity
       4BAB  _errlog
       4BDF  gearos.c:osIdleTask
       4BEC  gearos.c:osGetTask
       4C18  _osInit
       4C3E  _osSetIdleTask
       4C43  _osSignal
       4C5B  _osGetTaskID
       4C7E  _osRun
       4C8B  _headroomCounter
       4CBA  _getHeadroom
       4CBF  hexio.c:parseNibble
       4CD0  _parseByte
       4CEB  _parseHex
       4D25  _setOgpLocalAddr
       4D2A  _getOgpLocalAddr
       4D2D  _isOgpLocalAddr
       4D3C  _setOgpSender
       4D41  _ogpInit
       4D4B  _ogpSendMessage
       4D6B  _ogpSendReply
       4D82  _ogpSendErrorMessage
       4D96  _ogpSendTrap
       4DA5  _ogpSendRestartTrap
       4DAE  _reboot
       4DC4  _readFlashBytes
       4DEA  _readFlashString
       4E1F  _copyConstString
       4E44  _readSupplierName
       4E6B  _getSupplierName
       4E84  _readHardwareType
       4E99  _getHardwareType
       4EAA  _readProductType
       4ECF  _getProductType
       4EE8  _readSerialNumber
       4EFD  _getSerialNumber
       4F14  _readMibBaseOid
       4F29  _getMibBaseOid
       4F49  _readProductName
       4F65  _getProductName
       4F7E  _getCardDescriptor
       4F8E  _isSupportedUpgrade
       4FA1  _setBaseProductInfo
       4FE4  putchar.c:ogpPutc
       5027  _putchar$device_specific$
       5030  _debugMsgHandler
       5031  _cmdMsgHandler
       504C  _initRxMsgProc
       505A  _getRxMessageCount
       505D  _rxMsgProc
       50AC  _initStackCheck
       50C3  _runStackCheck
       50EC  _getStackMargin
       5101  _strtrim
       5135  _strparse
       51AD  _strequal
       51C0  timers.c:updateTaskTimers
       51EC  _resetTaskTimer
       5209  timers.c:updateOneShots
       523C  _updateTimers
       523F  _initTaskTimers
       5271  _startOneShot
       52A2  _spinDelay
       52B1  _sendUpgradeWait
       52CD  upgrade.c:isCompatibleProduct
       52E5  _startUpgrade
       5340  _upgradePage
       535C  _verifyUpgrade
       5378  _rebootApp
       539A  _wdgDisable
       53A1  _wdgEnable
       53A9  _wdgPing
       540E  __cprint
       5912  _memcpy
       5920  _strcat
       592D  _strcmp
       593A  _strlen
       5946  push_arg4
       5948  push_arg2
       594B  asr32
       5957  mod16s
       595B  div16s
       5975  mod16u
       5977  div16u
       5978  xdiv16u
       5991  div32u
       5993  mod32u
       5997  div32s
       5999  mod32s
       59C5  long_div_prolog
       59D8  long_div_epilog
       59E8  tst_R16_R19
       59ED  tst_R24_R27
       59F2  neg_R24_R27
       59FB  mod8u
       59FD  div8u
       59FE  xdiv8u
       5A13  elpm32
       5A27  empy16s
       5A37  empy32s
       5A37  empy32u
       5A6B  pop_xgset003C
       5A70  pop_xgset00FC
       5A77  pop_xgset30FC
       5A80  pop_xgsetF0FC
       5A8B  push_xgsetF0FC
       5A8D  push_xgset30FC
       5A8F  push_xgset00FC
       5A91  push_xgset003C
       5A96  push_xgset300C
       5A9B  pop_xgset300C
       5AA0  push_xgsetF000
       5AA5  pop_xgsetF000
       5AAA  push_xgsetF00C
       5AB1  pop_xgsetF00C
       5AB8  push_xgset303C
       5ABF  pop_xgset303C
       5AC6  push_xgsetF03C
       5ACF  pop_xgsetF03C
       5AD8  xicall
       5AE1  xicallx
       5AEA  neg32
       5AF3  long_prolog
       5B01  long_epilog
       5B0C  tstzero1
       5B12  tstzero2
       5B18  lpm32
       5B2C  lsl16
       5B33  lsl32
       5B3F  lsl8
       5B45  lsr16
       5B4C  lsr8
       5B52  mpy16s
       5B66  asgncblk
       5B7F  fpsub
       5B81  fpadd
       5B82  fpadd_alt
       5BE7  fpadd1
       5BF1  fpsub1
       5BFB  fpdiv1
       5C04  fpdiv2
       5C0E  fpdiv1x
       5C1A  fpdiv2x
       5CAB  fpmul
       5CF2  fpmul1
       5CFC  unpacks
       5D04  tstR16_R19
       5D0C  unpacku
       5D21  normalize_and_pack
       5D4F  pack
       5D59  fpneg
       5D60  fpneg2
       5D66  saveR8toR25
       5D75  restoreR8toR25
       5D84  fpcmp
       5D91  fpcmp1
       5D9C  fpcmp2
       5DA8  _cmemcpyx
       5DB4  _cstrcat
       5DC2  _cstrcmp
       5DD1  _cstrcpy
       5DDB  _cstrlen
       5DE8  _cstrncpy
       5DFC  _cprintf
       5E1B  __csdepi
       5E25  _csprintf
       5E50  _atoi
       5EA7  _ftoa
       606D  _itoa
       60F4  _ltoa
       61C8  _ultoa
       624B  _utoa
       62A4  _isdigit
       62B2  _islower
       62C0  _isprint
       62CE  _isspace
       62DC  _toupper
       62F3  __FormatFP_1
       6842  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0193 =    403. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  __data_start
       0100  apptask.c:appTaskID
       0101  apptask.c:runCtrl
       0102  apptask.c:pDialnorm
       0103  dbparams.c:groupName
       0107  dbparams.c:aesName
       010B  leds.c:ledReg1
       010C  leds.c:ledReg2
       010D  _outport
       011B  _inport
       0129  _portdir
       0137  settings.c:dashboardEnabled
       0138  settings.c:dipsEnabled
       0139  settings.c:settingsInit
       013A  settings.c:dipSwitch
       013B  settings.c:audioGroups
       013C  settings.c:dolbySelector
       013D  settings.c:dialnormSetting
       013E  settings.c:pcmDelaySetting
       013F  settings.c:sdoLevelSetting
       0140  sigstat.c:sdiFormat
       0142  sigstat.c:sdiStandard
       0144  sigstat.c:sdiStatus
       0146  sigstat.c:dolbyStatus
       0148  sigstat.c:embFormat
       014A  sigstat.c:dspAudio
       0152  sigstat.c:runStatus
       0153  sigstat.c:sdoFormat
       0155  _osTaskList
       0169  _osTimers
       017E  wbsutils.c:goInReset
       017F  wbsutils.c:wentInReset
       0180  extobjcomm.c:objects
       0182  extobjcomm.c:numObjects
       0184  menucomm.c:menuGroups
       0186  menucomm.c:numGroups
       0187  parman.c:params
       0189  parman.c:numParams
       018B  parman.c:editPermission
       018C  parman.c:numListeners
       018D  parman.c:tagChanged
       018E  parman.c:ticksSinceChange
       018F  parman.c:savingNow
       0190  parman.c:currBank
       0191  parman.c:saveBank
       0192  parman.c:bankSeq
       0194  parman.c:saveIndex
       0196  parman.c:saveOffset
       0198  parman.c:saveCrc
       019A  parman.c:isEditPermitted
       019C  parman.c:tick
       019D  snmpmap.c:mibOids
       019F  snmpmap.c:mibCount
       01A1  snmpmap.c:trapOids
       01A3  snmpmap.c:trapCount
       01A5  statmon.c:params
       01A7  statmon.c:numPars
       01A8  statmon.c:broadcastParams
       01AA  statmon.c:numBroadcastPars
       01AB  statmon.c:tick
       01AD  statmon.c:broadcastTick
       01AF  board.c:m_rearMoudleId
       01B1  board.c:m_rmLength_i
       01B3  candrv.c:rxrp
       01B4  candrv.c:rxwp
       01B5  candrv.c:txrp
       01B6  candrv.c:txwp
       01B7  candrv.c:rxAddr
       01BB  candrv.c:txmob
       01BC  candrv.c:txState
       01BD  candrv.c:rxHandler
       01BF  candrv.c:canTaskID
       01C0  candrv.c:ackErrSinceTx
       01C1  clock.c:bootTime
       01C5  clock.c:secSinceBoot
       01C9  clock.c:subsec
       01CB  clock.c:tickCount
       01CD  clock.c:sectick
       01CE  clock.c:tickFunc
       01D0  clock.c:prevTick
       01D2  command.c:menu
       01D4  command.c:menuSize
       01D5  command.c:uploadHandler
       01D7  eeprom.c:asyncSource
       01D9  eeprom.c:asyncDest
       01DB  eeprom.c:asyncCount
       01DD  errlog.c:verbosity
       01DE  errlog.c:vlabel
       01E6  gearos.c:taskmax
       01E7  gearos.c:tasks
       01E9  gearos.c:idletask
       01EB  headroom.c:headroom
       01ED  headroom.c:count
       01EF  headroom.c:prev
       01F0  ogp.c:sender
       01F2  ogp.c:localAddr
       01F3  product.c:supplierName
       01F5  product.c:productType
       01F7  product.c:cardDescriptor
       01F9  product.c:mibBaseOid
       01FB  product.c:upgradesAllowed
       01FC  product.c:ptabOk
       01FD  putchar.c:count
       01FE  rxmsgproc.c:dispatchTable
       0200  rxmsgproc.c:numHandlers
       0201  rxmsgproc.c:msgCount
       0202  timers.c:numTimers
       0203  timers.c:taskTimers
       0205  timers.c:oneShots
       0293  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0293   09ED =   2541. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0293  __bss_start
       0293  apptask.c:signalReg
       0294  apptask.c:desResetStatus
       0295  apptask.c:serResetStatus
       0296  settings.c:aesAudioSource
       0298  settings.c:sdoAudioSource
       029C  parman.c:saveBuffer
       039C  parman.c:broadcastHandler
       039E  parman.c:listeners
       03A6  candrv.c:rxMessage
       06D0  candrv.c:canErrors
       06E2  candrv.c:txbuff
       0A22  candrv.c:rxbuff
       0BF6  product.c:ptabHeader
       0C06  putchar.c:msgbuf
       0C80  __bss_end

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

