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
                             lit   01FC   1A9D =   6813. bytes (rel,con,rom)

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
       1150  _formatTable
       119B  _audioTable
       1368  _msgHandlers
       1416  _productStringParam
       141F  _productParam
       142D  _supplierStringParam
       1436  _supplierParam
       1444  _sernumStringParam
       144D  _sernumParam
       145B  _boardStringParam
       1464  _boardRevParam
       1472  _optionCardIntParam
       147A  _optionCardParam
       1488  _rearModuleStringParam
       1491  _rearModuleParam
       149F  _softwareStringParam
       14A8  _softwareParam
       14B6  _currentIntParam
       14BE  _currentParam
       14CC  _voltageIntParam
       14D4  _voltageParam
       14E2  _ramIntParam
       14EA  _ramParam
       14F8  _headroomIntParam
       1500  _headroomParam
       150E  _eebankIntParam
       1516  _eebankParam
       1524  _lockValues
       152C  _lockChoice
       1532  _lockIntParam
       153A  _cardLockParam
       1548  _verbValues
       1558  _verbChoice
       155E  _verbIntParam
       1566  _verbosityParam
       1666  _alarmTableType
       1677  _intArrayType
       168E  _intChoiceType
       16A4  _intConstraintObjectType
       16A8  _intParamType
       16BF  _intRangeType
       16CD  _stringParamType
       16E1  _stringArrayType
       16FB  _intRangeStepType
       1709  _int32RangeStepType
       1718  _int32ParamType
       17BE  _crcTable
       1B80  __ctype
       1C99  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   1C99   01F7 =    503. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       1C99  __idata_start
       1E90  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   1E90   E178 =  57720. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0F48  __text_start
       0F48  __start
       0F68  _exit
       0F69  _initAppTask
       0F70  _signalAppTask
       0F75  _setRunControl
       0F78  _runAppTask
       0F7F  apptask.c:appInit
       0F80  _configureAudioDemux
       0FC0  apptask.c:readExternalAudioStatus
       0FC2  apptask.c:hdAudioPairDetect
       0FD4  apptask.c:getEmbeddedAudioInfo
       1011  apptask.c:getExternalAudioInfo
       1045  apptask.c:updateHardwareState
       104F  apptask.c:updateStatusParams
       1050  apptask.c:updateLeds
       10C5  _updateDialnorm
       10E6  _appTask
       12A8  altera.c:alteraRWRegByte
       12C1  _alteraSwapSignalReg
       130A  _alteraSwapFullReg
       135D  _alteraInitRegIO
       1366  _isAlteraReady
       1369  _enableAltera
       136C  _disableAltera
       136F  _resetAltera
       137A  altspi.c:alteraRWByte
       1393  altspi.c:alteraReadWrite
       13A3  _alteraRead
       13AB  _alteraWrite
       13B6  _alteraInitSpi
       13BD  _getSupplyVoltage
       13C0  _getCardCurrent
       13C3  _getRearModuleId
       13D3  _showVersion
       1401  cli.c:adcToBin
       1413  cli.c:showAdc
       1433  cli.c:displayAltReg
       1462  cli.c:cmdAltRead
       1495  cli.c:cmdAltWrite
       14FB  cli.c:cmdAltDump
       1508  cli.c:displayDesReg
       1541  cli.c:cmdDesRead
       156A  cli.c:cmdDesWrite
       15D7  cli.c:cmdDesDump
       161D  cli.c:cmdDesVid
       162B  cli.c:displaySerReg
       1664  cli.c:cmdSerRead
       168D  cli.c:cmdSerWrite
       16FA  cli.c:cmdSerDump
       176B  cli.c:cmdSerVid
       1779  cli.c:displayAesReg
       17AF  cli.c:cmdAesRead
       17DC  cli.c:cmdAesWrite
       1847  cli.c:cmdAesDump
       1859  cli.c:cmdAes1Read
       1866  cli.c:cmdAes1Write
       1873  cli.c:cmdAes1Dump
       1880  cli.c:cmdAes2Read
       188D  cli.c:cmdAes2Write
       189A  cli.c:cmdAes2Dump
       18A7  cli.c:appRun
       18B4  cli.c:appPause
       18C1  cli.c:appLoop
       18CE  _initCli
       18D4  cs8416.c:aesWriteByte
       18E4  cs8416.c:aesReadByte
       18F2  _cs8416Write
       191F  _cs8416Read
       1960  _cs8416Enable
       1962  _cs8416Disable
       1964  _cs8416Reset
       1969  _cs8416Init
       1992  _initMenus
       1998  dbparams.c:getSdiStandardAlarm
       19A1  _initParams
       19AC  _wait2
       19B4  _initDtsSpi
       19B8  _isDtsSpiReady
       19BE  dtsserial.c:Bytes_to_Integer
       1A1D  dtsserial.c:Bytes_to_Float
       1A31  _spi_selectChip
       1B17  _spi_selectChip_fast
       1B31  _spi_unselectChip
       1B70  _spi_unselectChip_fast
       1B7F  _spi_write
       1D4D  _spi_write_fast
       1DF4  _spi_read
       1F4A  _spi_read_fast
       1FCB  _spi_drv_writebytes
       1FE9  _spi_drv_readbytes
       200A  dtsserial.c:Master_Transfer
       2047  _CalcCheckSum
       208F  _Build_Master_write_message
       20DD  _Get_ModelNumber
       2100  _Get_SerialNumber
       2125  _Get_HardwareREV
       2148  _Get_FirmwareREV
       216D  _Get_DTSAlgorithmREV
       2192  _Set_OutputMode
       21B0  _Get_OutputMode
       21D6  _Set_LfeMode
       21FC  _Get_LfeMode
       2221  _Set_MMR_UM_OutputLFECutoff
       2299  _Set_MMR_DM_OutputLFECutoff
       2311  _Set_InputSource
       2337  _Get_MMR_Mode
       235D  gspi.c:gspiSelect
       2365  gspi.c:gspiWriteByte
       237E  gspi.c:gspiWriteWord
       238C  gspi.c:gspiReadByte
       239A  gspi.c:gspiReadWord
       23AA  _gspiWrite
       23BB  _gspiRead
       23CE  _gs2962Write
       23DC  _gs2962Read
       23E6  _gs2962Init
       23EC  _gs2962Set3GLevel
       2461  _gs2970Write
       246F  _gs2970Read
       2479  _gs2970Init
       247F  gs2970.c:isSdiFormat
       2490  _gs2970ReadVidInfo
       253F  _gs2970SetPayloadID
       258B  _gs2970ReadHDAudioDetect
       2593  _gs2970ReadSDAudioDetect
       25A1  _getHelpDtsSelector
       25BE  _getHelpOutputMode
       25DB  _getHelpOutputMode2
       25F8  _getHelpLfeMode
       2615  _getHelpDtsSave
       2632  _getHelpAudioGroups
       264F  _getHelpAudioSave
       266C  _getHelpDashDisabled
       2689  leds.c:setLedReg
       26BD  _initLeds
       26C0  _setAllLeds
       26CF  _setSDLed
       26D6  _setHDLed
       26DD  _set3GLed
       26E4  _setErrLed
       26EB  _setVidLed
       26EC  _setAudioLed
       26F9  _setAesLed
       2706  _setMetaLed
       270D  _writeLedReg
       2718  _initPorts
       2731  _main
       2812  _rxParamReport
       2831  _rxOgpTime
       2858  portcli.c:binString
       288B  _cliRWPort
       28E1  _cliAllPorts
       292F  _cliRWPin
       29B4  settings.c:readSW1
       29B7  settings.c:readSW2
       29BB  settings.c:readAudioGroups
       29C8  settings.c:readUpmixOutMode
       29D8  settings.c:readUpmixLfe
       29E5  settings.c:readDtsSelector
       29F2  settings.c:loadSettingsFromEE
       2A1E  settings.c:saveRoutSettingsToEE
       2A2A  settings.c:saveDtsUpmixSettingsToEE
       2A42  _initSettings
       2A92  _updateSettings
       2AFF  _saveAllSettings
       2B00  _isDashboardControlEnabled
       2B03  _getDipSwitch
       2B06  _getAudioGroups
       2B0A  _setAudioGroups
       2B11  _getDolbySelector
       2B15  _getDialnormSetting
       2B19  _setAudioRoutSave
       2B28  _getDtsUmLfeFunc
       2B2C  _setDtsUmLfeFunc
       2B4A  _getDtsUmOutMode
       2B4E  _setDtsUmOutMode
       2B6C  _setDtsUpmixSave
       2B7B  _getSW2
       2B7D  _getDtsSelector
       2B81  _setDtsSelector
       2B88  _getDtsUpmixMenuState
       2B94  _getDtsUpmixMenu2State
       2B9C  _getDtsUpmixMenu3State
       2BA8  _getAudioRoutingMenuState
       2BB0  _getAudioRoutingMenu2State
       2BB8  _initDtsBoard
       2C05  _getSdiStandard
       2C0A  _setSdiStandard
       2C1F  _getSdiFormat
       2C24  _parseSdiFormat
       2CE0  _setSdiFormat
       2CFC  _getSdiFormatName
       2D34  _getDolbyStatus
       2D39  _getAudioStatusString
       2EA4  _getDspAudioStatus
       2EFF  _setDolbyStatus
       2F1E  _setEmbFormat
       2F4C  _getRunStatus
       2F50  _getSdoFormat
       2F55  _getDtsStatus
       2F5A  _getDtsModelNo
       2F79  _getDtsSerialNo
       2FB0  _getDtsHardwareRevString
       2FF0  _getDtsFirmwareRevString
       3060  _getDtsAlgorithmRevString
       30D0  _setDtsStatus
       30EC  _initTaskList
       30FB  _wait
       3103  _waitMillis
       3115  _INVERT_DATA
       311D  _INVERT_INT_DATA
       3122  _MIRROR
       3133  _displayByteReg
       316B  _displayWordReg
       31A1  _getSoftwareRevString
       31BF  _copyVidInfo
       31CF  _resetAndInit
       321F  _resetIfNewLock
       3244  _serDesReset
       324E  _set1001Flag
       3261  _set50Flag
       3286  _aesGroupSelect
       3297  _sdiFormatSelector
       32F3  _sendUpmixIputMode
       3302  _resetSerDes
       331B  _serDesConflict
       336E  _getResetHappened
       3371  _setResetHappened
       3374  _setupCan
       3394  _initExtObjTable
       339D  extobjcomm.c:getObjectByOid
       33CD  extobjcomm.c:sendExternalObj
       3421  _rxGetExternalObj
       3468  _initMenuComm
       346F  _rxGetMenuSetName
       34DC  _rxGetMenuCount
       3526  _rxGetMenuName
       35AE  _rxGetMenuOids
       3657  _rxGetMenuState
       36C9  _sendMenuChangeTrap
       36E4  parcomm.c:sendParamValue
       3717  parcomm.c:sendArrayElement
       375C  _rxGetNumParams
       3782  _rxGetParamOids
       381D  _rxGetDescriptor
       387B  _rxGetParamName
       38E6  _rxGetParam
       3925  _rxSetParam
       396E  _rxSetRelative
       39B9  _rxGetArrayElement
       3A01  _rxSetArrayElement
       3A60  _reportToCan
       3A6F  _reportToBroadcast
       3A7E  _sendParamChangeTrap
       3A9B  _initParamManager
       3AAD  _swapParams
       3AB6  _setEditPermission
       3AC1  _getEditPermission
       3AC5  parman.c:checkPermission
       3B04  _setPermissionChecker
       3B13  _isParamEditable
       3B36  _isSavePending
       3B44  _getEEbank
       3B49  _defaultParams
       3B67  _defaultParamValue
       3B78  _getNumParams
       3B7D  _getParams
       3B82  _getParamByIndex
       3B98  _getParamByOid
       3BC9  _getParamByTag
       3BFA  _addParamListener
       3C12  _setParamBroadcastHandler
       3C17  parman.c:notifyParamListeners
       3C37  _reportParamValue
       3C49  _reportParamChange
       3C5A  _reportParamValueToBroadcast
       3C72  _setParamValueAbs
       3CAF  _setParamElement
       3CF0  _setParamValueRel
       3D24  _setParamValueInt
       3D4B  _displayParam
       3D76  _displayParams
       3D93  parman.c:getBankAddress
       3DA2  parman.c:getDataAddress
       3DAA  parman.c:eeReadUint
       3DBC  parman.c:readBankSequence
       3DC3  parman.c:readBankCrc
       3DCC  parman.c:readBankLength
       3DD5  parman.c:computeBankCrc
       3E0D  parman.c:verifyBank
       3E26  parman.c:findLastValidBank
       3E46  parman.c:recordTagChange
       3E50  parman.c:createSaveRecord
       3E76  parman.c:computeDataCrc
       3EB1  parman.c:hasDataChanged
       3EF4  parman.c:saveParam
       3F44  parman.c:startSaving
       3F6F  parman.c:finishSaving
       3FC2  parman.c:loadFromBank
       4028  parman.c:loadParams
       403D  _eeSaveTask
       406F  _initSnmpMap
       409B  snmpmap.c:useUnused
       409C  _rxGetMibBaseOid
       40D0  snmpmap.c:findNamedOid
       40ED  snmpmap.c:rxGetSnmpOid
       4171  _rxGetMibObject
       4192  _rxGetTrapObject
       41B3  _initStatusMonitor
       41C0  _initStatusBroadcast
       41CD  _reportStatus
       420F  _reportStatusToBroadcast
       4251  _getBoardInfo
       4274  alarmtable.c:isAlarmSettingValid
       4277  alarmtable.c:adjustAlarmSetting
       427F  alarmtable.c:writeAlarmsToString
       42E3  alarmtable.c:encodeAlarmTable
       4350  alarmtable.c:encodeAlarmTablePart
       436C  _writeExternalObj
       439C  intarray.c:getIntArrayIndex
       43C1  intarray.c:getIntArrayElement
       43DB  intarray.c:getIntArrayElementString
       440B  intarray.c:setIntArrayElement
       443F  intarray.c:nudgeIntArrayElement
       447E  intarray.c:defaultIntArray
       44A0  intarray.c:encodeIntArray
       44C4  intarray.c:readIntArrayFromBuffer
       44FB  intarray.c:writeIntArrayToBuffer
       451C  intarray.c:readIntArrayElement
       453D  intarray.c:writeIntArrayElement
       4558  intarray.c:setIntArrayRelative
       456C  intarray.c:setIntArrayToDefault
       4577  intarray.c:getIntArrayToString
       458B  intarray.c:getIntArraySize
       4598  intchoice.c:findIndexOf
       45B7  intchoice.c:isValidForIntChoice
       45D7  intchoice.c:adjustIntForChoice
       4613  intchoice.c:writeChoiceToString
       4649  intchoice.c:encodeIntChoice
       46A8  intchoice.c:encodeIntChoicePart
       473A  intconstobj.c:writeIntConstraintPart
       478A  intparam.c:getIntParamValue
       47A3  intparam.c:getIntParamValueString
       47D0  intparam.c:setIntParam
       47E6  intparam.c:setIntParamValue
       4808  intparam.c:nudgeIntParam
       4843  intparam.c:defaultIntParam
       484E  intparam.c:encodeIntParam
       4872  intparam.c:readIntParamValue
       4887  intparam.c:writeIntParamValue
       4897  intparam.c:setIntParamRelative
       48A3  intparam.c:setIntParamToDefault
       48AE  intparam.c:getIntParamToString
       48BA  intparam.c:getIntParamSize
       48BC  intrange.c:isValidForIntRange
       48D8  intrange.c:adjustIntInRange
       4924  intrange.c:writeIntToString
       4938  intrange.c:encodeIntRange
       496A  intrange.c:encodeIntRangePart
       498F  stringparam.c:getStringParamValue
       49C1  stringparam.c:getStringParamValueString
       49CA  stringparam.c:setStringParam
       49E0  stringparam.c:setStringParamValue
       4A02  stringparam.c:defaultStringParam
       4A1D  stringparam.c:encodeStringParam
       4A41  stringparam.c:readStringParamValue
       4A4F  stringparam.c:writeStringParamValue
       4A60  stringparam.c:setStringParamRelative
       4A61  stringparam.c:setStringParamToDefault
       4A6C  stringparam.c:getStringParamToString
       4A78  stringparam.c:getStringParamSize
       4A84  stringarray.c:getStringArrayNumElements
       4A96  stringarray.c:getMaxElementSize
       4A9B  stringarray.c:getStringArrayDefaultElementValue
       4AD2  stringarray.c:getStringArrayIndex
       4AF6  stringarray.c:getStringArrayElement
       4B1C  stringarray.c:getStringArrayElementString
       4B2F  stringarray.c:setStringArrayElement
       4B63  stringarray.c:defaultStringArray
       4B93  stringarray.c:encodeStringArray
       4BB7  stringarray.c:readStringArrayFromBuffer
       4C23  stringarray.c:writeStringArrayToBuffer
       4C60  stringarray.c:readStringArrayElement
       4C94  stringarray.c:writeStringArrayElement
       4CC1  stringarray.c:setStringArrayRelative
       4CC2  stringarray.c:setStringArrayToDefault
       4CDC  stringarray.c:getStringArrayToString
       4CFB  stringarray.c:getStringArraySize
       4D07  intrangestep.c:getStepsOf
       4D1D  intrangestep.c:getValueOf
       4D34  intrangestep.c:getMaxStepsOf
       4D4D  intrangestep.c:isValidForIntRange
       4D76  intrangestep.c:adjustIntAsValid
       4DAA  intrangestep.c:writeIntToString
       4DBE  intrangestep.c:encodeIntRange
       4DF0  intrangestep.c:encodeIntRangePart
       4E15  int32rangestep.c:getStepsOf
       4E3A  int32rangestep.c:getValueOf
       4E5F  int32rangestep.c:getMaxStepsOf
       4E86  int32rangestep.c:isValidForIntRange
       4EDF  int32rangestep.c:adjustIntAsValid
       4F24  int32rangestep.c:writeIntToString
       4F41  int32rangestep.c:encodeIntRange
       4F7A  int32rangestep.c:encodeIntRangePart
       4FA1  _getParamName
       4FAE  _getParamString
       4FC1  _readParamValue
       4FD8  _writeParamValue
       4FEB  _readParamElement
       5010  _writeParamElement
       5033  _setParamToDefault
       5044  _setParamRelative
       5057  _getParamSize
       5068  _getParamType
       5074  _parAccessReadWrite
       5076  _parAccessReadOnly
       5078  _writeParamDescriptor
       50E8  int32param.c:getInt32ParamValue
       5101  int32param.c:getInt32ParamValueString
       513A  int32param.c:setInt32Param
       5156  int32param.c:setInt32ParamValue
       5189  int32param.c:nudgeInt32Param
       51E0  int32param.c:defaultInt32Param
       51F0  int32param.c:encodeInt32Param
       5214  int32param.c:readInt32ParamValue
       5234  int32param.c:writeInt32ParamValue
       524E  int32param.c:setInt32ParamRelative
       525A  int32param.c:setInt32ParamToDefault
       5265  int32param.c:getInt32ParamToString
       5271  int32param.c:getInt32ParamSize
       5273  _getAdcValue
       528E  _getAdcBin
       529F  _getAdcLetter
       52B0  _getSlotID
       52B5  _getRearModuleType
       52B8  _getOptionCardType
       52BB  _getBoardType
       52BE  _getBoardIssue
       52C1  _getBoardRevision
       52C4  _writeUint
       52CE  _readUint
       52D6  _writeUlong
       52ED  _readUlong
       5318  _writeFloat
       5327  _readFloat
       533A  _initRearModule
       5343  _getRearModuleName
       53B3  _rxAvail
       53BC  _canInit
       5428  _setCanTaskID
       542B  candrv.c:enableRxMob
       5459  candrv.c:disableRxMob
       546C  _findRxAddress
       5480  _canAddRxAddress
       54A9  _canRemoveRxAddress
       54C1  _canClearErrors
       54E8  _canErrorReport
       552B  _canClearBuffers
       5538  _canResetMob
       5553  _canISR
       568D  _canTxSpace
       56A5  _canSetRxHandler
       56AA  candrv.c:getRxHandler
       56AF  candrv.c:startTx
       56FF  _queueTx
       573F  _canSend
       57E9  _clearRxMessage
       57F2  _getEmptyRxMessage
       5811  _getRxMessageOf
       5836  _getRxMessageForAddr
       5853  _clearOldRxMessages
       5871  _receiveFrame
       59A2  _canReceive
       59E4  _flagUnusedArguments
       59E6  _flagUnusedArgument
       59E9  _clockInit
       59F6  _timer_isr
       5A11  clock.c:getSubsec
       5A19  clock.c:resetSubsec
       5A23  _updateClock
       5A64  _setClock
       5A79  _getSecond
       5A7C  _getClock
       5A8C  _getUpTime
       5A99  _getTickCount
       5AA1  _setTickHandler
       5AA6  _getSystemTime
       5B09  _getElapsedTime
       5B8B  _initCliMenu
       5B99  _setUploadHandler
       5B9E  _showCliMenu
       5BD5  command.c:showError
       5BE4  _showPrompt
       5BE8  _processLine
       5C56  _getMessageCrc
       5C7F  _getByteCrc
       5C96  _eeprom_isr
       5CE3  eeprom.c:_eepromLimit
       5CF8  _isEepromReady
       5D06  _startEepromWrite
       5D36  _eepromReadByte
       5D3D  __eepromWriteByte
       5D45  _eepromWriteByte
       5D53  _eepromRead
       5D70  _eepromWrite
       5D8D  _eepromCompare
       5DB6  _setLogVerbosity
       5DC2  _getLogVerbosity
       5DC6  _errlog
       5DFA  gearos.c:osIdleTask
       5E07  gearos.c:osGetTask
       5E33  _osInit
       5E59  _osSetIdleTask
       5E5E  _osSignal
       5E76  _osGetTaskID
       5E99  _osRun
       5EA6  _headroomCounter
       5ED5  _getHeadroom
       5EDA  hexio.c:parseNibble
       5EEB  _parseByte
       5F06  _parseHex
       5F40  _setOgpLocalAddr
       5F45  _getOgpLocalAddr
       5F48  _isOgpLocalAddr
       5F57  _setOgpSender
       5F5C  _ogpInit
       5F66  _ogpSendMessage
       5F86  _ogpSendReply
       5F9D  _ogpSendErrorMessage
       5FB1  _ogpSendTrap
       5FC0  _ogpSendRestartTrap
       5FC9  _reboot
       5FDF  _readFlashBytes
       6005  _readFlashString
       603A  _copyConstString
       605F  _readSupplierName
       6086  _getSupplierName
       609F  _readHardwareType
       60B4  _getHardwareType
       60C5  _readProductType
       60EA  _getProductType
       6103  _readSerialNumber
       6118  _getSerialNumber
       612F  _readMibBaseOid
       6144  _getMibBaseOid
       6164  _readProductName
       6180  _getProductName
       6199  _getCardDescriptor
       61A9  _isSupportedUpgrade
       61BC  _setBaseProductInfo
       61FF  putchar.c:ogpPutc
       6242  _putchar$device_specific$
       624B  _debugMsgHandler
       624C  _cmdMsgHandler
       6265  _initRxMsgProc
       6273  _getRxMessageCount
       6276  _rxMsgProc
       62C5  _initStackCheck
       62DC  _runStackCheck
       6305  _getStackMargin
       631A  _strtrim
       634E  _strparse
       63C6  _strequal
       63D9  timers.c:updateTaskTimers
       6405  _resetTaskTimer
       6422  timers.c:updateOneShots
       6455  _updateTimers
       6458  _initTaskTimers
       648A  _startOneShot
       64BB  _spinDelay
       64CA  _hasAlteraProgStart
       64CD  _sendUpgradeWait
       64E9  upgrade.c:isCompatibleProduct
       6501  _startUpgrade
       658F  _upgradePage
       6605  _verifyUpgrade
       6658  _rebootApp
       667A  _wdgDisable
       6681  _wdgEnable
       6689  _wdgPing
       668B  _asMain
       668E  _asInit
       6707  _asProgramStart
       6728  _asProgramDone
       6779  _asProg
       68C8  _asIsEraseComplete
       68EF  _asBulkErase
       6926  _asVerify
       69E3  _asProgramByteLsb
       6A19  _asProgramByteMsb
       6A31  _asReadByteLsb
       6A74  _asReadByteMsb
       6A86  _asLsbToMsb
       6AAF  _atmelReadPin
       6AF3  _atmelWrite
       6B11  _atmelIOPortInit
       6BBD  __cprint
       70C1  _memcpy
       70CF  _strcat
       70DC  _strcmp
       70E9  _strlen
       70F5  push_arg4
       70F7  push_arg2
       70FA  asr16
       7101  asr32
       710D  mod16s
       7111  div16s
       712B  mod16u
       712D  div16u
       712E  xdiv16u
       7147  div32u
       7149  mod32u
       714D  div32s
       714F  mod32s
       717B  long_div_prolog
       718E  long_div_epilog
       719E  tst_R16_R19
       71A3  tst_R24_R27
       71A8  neg_R24_R27
       71B1  mod8u
       71B3  div8u
       71B4  xdiv8u
       71C9  elpm32
       71DD  empy16s
       71ED  empy32s
       71ED  empy32u
       7221  pop_xgset003C
       7226  pop_xgset00FC
       722D  pop_xgset30FC
       7236  pop_xgsetF0FC
       7241  push_xgsetF0FC
       7243  push_xgset30FC
       7245  push_xgset00FC
       7247  push_xgset003C
       724C  push_xgset300C
       7251  pop_xgset300C
       7256  push_xgsetF000
       725B  pop_xgsetF000
       7260  push_xgsetF00C
       7267  pop_xgsetF00C
       726E  push_xgset303C
       7275  pop_xgset303C
       727C  push_xgsetF03C
       7285  pop_xgsetF03C
       728E  xicall
       7297  xicallx
       72A0  neg32
       72A9  long_prolog
       72B7  long_epilog
       72C2  tstzero1
       72C8  tstzero2
       72CE  lpm32
       72E2  lsl16
       72E9  lsl32
       72F5  lsl8
       72FB  lsr16
       7302  lsr32
       730E  lsr8
       7314  mpy16s
       7328  asgncblk
       7341  fpsub
       7343  fpadd
       7344  fpadd_alt
       73A9  fpadd1
       73B3  fpsub1
       73BD  fpdiv1
       73C6  fpdiv2
       73D0  fpdiv1x
       73DC  fpdiv2x
       746D  fpmul
       74B4  fpmul1
       74BE  unpacks
       74C6  tstR16_R19
       74CE  unpacku
       74E3  normalize_and_pack
       7511  pack
       751B  fpneg
       7522  fpneg2
       7528  saveR8toR25
       7537  restoreR8toR25
       7546  fpcmp
       7553  fpcmp1
       755E  fpcmp2
       756A  _cmemcpyx
       7576  _cstrcat
       7584  _cstrcmp
       7593  _cstrcpy
       759D  _cstrlen
       75AA  _cstrncpy
       75BE  _cprintf
       75DD  __csdepi
       75E7  _csprintf
       7612  _atoi
       7669  _ftoa
       782F  _itoa
       78B6  _ltoa
       798A  _ultoa
       7A0D  _utoa
       7A66  _isdigit
       7A74  _islower
       7A82  _isprint
       7A90  _isspace
       7A9E  _toupper
       7AB5  __FormatFP_1
       8004  __text_end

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

