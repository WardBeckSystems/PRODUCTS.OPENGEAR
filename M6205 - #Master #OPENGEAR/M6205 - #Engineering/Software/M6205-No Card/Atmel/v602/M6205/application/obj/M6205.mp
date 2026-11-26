NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                        func_lit   0094   0184 =    388. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0094  __func_lit_start
       0218  __func_lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             lit   0218   1B1F =   6943. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0218  _menuItems
       0218  __lit_start
       044D  _selector
       0450  _maxDevice
       0451  _productOids
       045B  _statusOids
       0479  _statusMenu
       048B  dbmenus.c:audioRoutingDeOids
       04BF  dbmenus.c:audioRoutingDdOids
       050B  _configMenu
       051D  dbmenus.c:cardMenu
       055A  dbparams.c:fullNameStringParam
       0563  _productFullNameParam
       0571  dbparams.c:websiteStringParam
       057A  _supportWebsiteParam
       0588  dbparams.c:formatStringParam
       0591  _sdiFormatParam
       059F  dbparams.c:eAudioStringParam
       05A8  _eAudioStatusParam
       05B6  dbparams.c:xAudioStringParam
       05BF  _xAudioStatusParam
       05CD  _stdAlarms
       05E1  dbparams.c:stdAlarmTable
       05E7  _sdiStandardIntParam
       05EF  _sdiStandardParam
       05FD  dbparams.c:helpDashDisabledStringParam
       0606  _helpDashDisabledParam
       0614  dbparams.c:audioGroupValues
       0624  dbparams.c:audioGroupChoice
       062A  dbparams.c:audioGroupIntParam
       0632  _audioGroupParam
       0640  dbparams.c:saveValues
       0648  dbparams.c:saveChoice
       064E  dbparams.c:audioRoutSaveIntParam
       0656  _audioRoutSaveParam
       0664  dbparams.c:muxAes1Values
       06C4  dbparams.c:muxAes1Choice
       06CA  dbparams.c:extMuxAes1Choice
       06D0  _muxAes1ChoiceObj
       06D8  dbparams.c:muxAes1IntParam
       06E3  _muxAes1Param
       06F1  _muxAes1AltParam
       06FF  dbparams.c:muxAes2IntParam
       070A  _muxAes2Param
       0718  _muxAes2AltParam
       0726  dbparams.c:muxAes3IntParam
       0731  _muxAes3Param
       073F  _muxAes3AltParam
       074D  dbparams.c:muxAes4IntParam
       0758  _muxAes4Param
       0766  _muxAes4AltParam
       0774  dbparams.c:muxAes5IntParam
       077F  _muxAes5Param
       078D  _muxAes5AltParam
       079B  dbparams.c:muxAes6IntParam
       07A6  _muxAes6Param
       07B4  _muxAes6AltParam
       07C2  dbparams.c:muxAes7IntParam
       07CD  _muxAes7Param
       07DB  _muxAes7AltParam
       07E9  dbparams.c:muxAes8IntParam
       07F4  _muxAes8Param
       0802  _muxAes8AltParam
       0810  dbparams.c:defaultValues
       0818  dbparams.c:customValues
       0820  dbparams.c:defaultChoice
       0826  dbparams.c:customChoice
       082C  dbparams.c:defaultRoutingIntParam
       0834  dbparams.c:customRoutingIntParam
       083C  _defaultRoutingParam
       084A  _customRoutingParam
       0858  dbparams.c:helpAudioGroupsStringParam
       0861  _helpAudioGroupsParam
       086F  dbparams.c:helpAudioSaveStringParam
       0878  _helpAudioSaveParam
       0886  dbparams.c:helpSdiAudioEmbedderStringParam
       088F  _helpSdiAudioEmbedderParam
       089D  dbparams.c:helpSetDefaultAudioStringParam
       08A6  _helpSetDefaultAudioParam
       08B4  dbparams.c:helpExternalAudioStringParam
       08BD  _helpExternalAudioParam
       08CB  dbparams.c:sep1StringParam
       08D4  _separatorParam1
       08E2  dbparams.c:hidStringParam
       08EB  _hiddenParam
       08F9  dbparams.c:inputHeaderStringParam
       0902  _inputHeaderParam
       0910  dbparams.c:outputHeaderStringParam
       0919  _outputHeaderParam
       0927  dbparams.c:wbsLogoStringParam
       0930  _wbsLogoParam
       093E  dbparams.c:setPageStringParam
       0947  _setPageParam
       0955  dbparams.c:helpPageStringParam
       095E  _helpPageParam
       096C  dbparams.c:embChanLineStringParam
       0975  dbparams.c:embChanLineAltStringParam
       097E  _embChanLineParam
       098C  _embChanLineAltParam
       099A  dbparams.c:lrLabelStringParam
       09A5  _lrLabelParam
       09B3  dbparams.c:dboardInAudioStringParam
       09BC  dbparams.c:dboardInAudioAltStringParam
       09C5  _dboardInAudioParam
       09D3  _dboardInAudioAltParam
       09E1  dbparams.c:cardAlarmIntParam
       09E9  _cardAlarmParam
       09F7  _dbParams00
       0A41  _dbParams01
       0A8B  _dbParams10
       0AD5  _dbParams11
       0B1F  _dbObjects
       12BD  main.c:monParams
       13AB  _formatTable
       13F6  _audioTable
       1578  _snmpOids
       157C  _snmpTraps
       158C  _msgHandlers
       168E  _productStringParam
       1697  _productParam
       16A5  _supplierStringParam
       16AE  _supplierParam
       16BC  _softwareStringParam
       16C5  _softwareParam
       16F9  _alarmTableType
       170A  _extIntConstraintType
       1718  _floatLogValType
       171E  _floatParamType
       1737  _int32LogValType
       173D  _int32ParamType
       1756  _int32RangeStepType
       1765  _intArrayType
       177C  _intChoiceType
       1792  _intConstraintObjectType
       1796  _intParamType
       17AD  _intRangeType
       17BB  _intRangeStepType
       17C9  _stringArrayType
       17E3  _stringLogValType
       17E9  _stringParamType
       17FD  _voidLogValType
       1803  _int8LogValType
       1883  _crcTable
       1C1E  __ctype
       1D37  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   1D37   01CF =    463. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       1D37  __idata_start
       1F06  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   1F06   D558 =  54616. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0F83  __start
       0F83  __text_start
       0FA3  _exit
       0FA4  _initAppTask
       0FAB  _signalAppTask
       0FB0  _setRunControl
       0FB3  _runAppTask
       0FBA  apptask.c:appInit
       0FBB  apptask.c:updateLeds
       1028  apptask.c:getExtPairLock
       103F  apptask.c:readEmbAudFmt
       10BB  apptask.c:countLoopsAfterReset
       10F0  apptask.c:readEmbAudGrp
       10FB  apptask.c:resetAndInit
       114B  apptask.c:resetIfNewLock
       116C  apptask.c:sdiFormatSelector
       11C8  apptask.c:set1001Flag
       11DD  apptask.c:set3gFlag
       11F0  _appTask
       1250  _isAlteraReady
       1253  _enableAltera
       1256  _disableAltera
       1259  altspi.c:alteraRWByte
       1272  altspi.c:alteraReadWrite
       1282  _alteraRead
       128A  _alteraWrite
       1295  _alteraInitSpi
       129C  _showVersion
       12CA  cli.c:adcToBin
       12DC  cli.c:showAdc
       12FC  cli.c:displayAltReg
       132B  cli.c:cmdAltRead
       135E  cli.c:cmdAltWrite
       13C4  cli.c:cmdAltDump
       13D1  cli.c:displayDesReg
       140A  cli.c:cmdDesRead
       1433  cli.c:cmdDesWrite
       14A0  cli.c:cmdDesDump
       14E6  cli.c:cmdDesVid
       14F4  cli.c:displaySerReg
       152D  cli.c:cmdSerRead
       1556  cli.c:cmdSerWrite
       15C3  cli.c:cmdSerDump
       1634  cli.c:cmdSerVid
       1642  cli.c:displayAesReg
       1678  cli.c:cmdAesRead
       16A5  cli.c:cmdAesWrite
       1710  cli.c:cmdAesDump
       1722  cli.c:cmdAes1Read
       172F  cli.c:cmdAes1Write
       173C  cli.c:cmdAes1Dump
       1749  cli.c:cmdAes2Read
       1756  cli.c:cmdAes2Write
       1763  cli.c:cmdAes2Dump
       1770  cli.c:appRun
       177D  cli.c:appPause
       178A  cli.c:appLoop
       1797  _initCli
       179D  _resInitSer
       17AC  cli.c:cmdRstSer
       17BB  cs8416.c:aesWriteByte
       17CB  cs8416.c:aesReadByte
       17E7  _cs8416Write
       1814  _cs8416Read
       1856  _cs8416Enable
       1858  _cs8416Disable
       185A  _cs8416Reset
       1871  _cs8416Init
       189A  _initMenus
       18A0  dbparams.c:getSdiStandardAlarm
       18A9  _getLrLabel
       18C4  _initParams
       191F  _setDefaultRouting
       1A1D  gspi.c:gspiSelect
       1A25  gspi.c:gspiWriteByte
       1A3E  gspi.c:gspiWriteWord
       1A4C  gspi.c:gspiReadByte
       1A5A  gspi.c:gspiReadWord
       1A6A  _gspiWrite
       1A7B  _gspiRead
       1A8E  _gs2962Write
       1A9C  _gs2962Read
       1AA6  _gs2962Init
       1AAC  _gs2962Set3GLevel
       1B21  _gs2970Write
       1B2F  _gs2970Read
       1B39  _gs2970Init
       1B3F  gs2970.c:isSdiFormat
       1B50  _gs2970ReadVidInfo
       1BFF  _gs2970SetPayloadID
       1C3A  _gs2970ReadHDAudioDetect
       1C42  _gs2970ReadSDAudioDetect
       1C50  _getHelpAudioGroups
       1C6D  _getHelpAudioSave
       1C8A  _getHelpDashDisabled
       1CA7  _getHelpSdiAudioEmbedder
       1CC4  _getHelpExternalAudio
       1CE1  _getHelpSetDefaultAudio
       1CFE  leds.c:setLedReg
       1D32  _initLeds
       1D35  _setAllLeds
       1D44  _setSDLed
       1D4B  _setHDLed
       1D52  _set3GLed
       1D59  _setErrLed
       1D60  _setVidLed
       1D61  _setAudioLed
       1D6E  _setAesLed
       1D7B  _setMetaLed
       1D82  _writeLedReg
       1D8D  _initPorts
       1DA6  _main
       1E34  _rxParamReport
       1E53  _rxOgpTime
       1E7A  portcli.c:binString
       1EAD  _cliRWPort
       1F03  _cliAllPorts
       1F51  _cliRWPin
       1FD6  settings.c:readSW1
       1FD9  settings.c:readSW2
       1FDD  settings.c:readAudioGroups
       1FEA  settings.c:loadUserSettingsFromEE
       212C  settings.c:loadSettingsFromEE
       2165  settings.c:saveRoutSettingsToEE
       21D7  _initSettings
       224A  _isDashboardControlEnabled
       224D  _initRouting
       2281  _saveAllSettings
       2282  _getAudioGroups
       2286  _setAudioGroups
       228D  _setAudioRoutSave
       229C  _getMuxAes1
       22A4  _setMuxAes1
       22BB  _getMuxAes2
       22C3  _setMuxAes2
       22DA  _getMuxAes3
       22E2  _setMuxAes3
       22F9  _getMuxAes4
       2301  _setMuxAes4
       2318  _getMuxAes5
       2320  _setMuxAes5
       2337  _getMuxAes6
       233F  _setMuxAes6
       2356  _getMuxAes7
       235E  _setMuxAes7
       2375  _getMuxAes8
       237D  _setMuxAes8
       2394  _getDboardIn1
       239C  _setDboardIn1
       23B3  _getDboardIn2
       23BB  _setDboardIn2
       23D2  _getDboardIn3
       23DA  _setDboardIn3
       23F1  _getDboardIn4
       23F9  _setDboardIn4
       2410  _getOutputRoutingState
       2414  _setOutputRoutingState
       2417  _getDboardRoutingState
       241B  _setDboardRoutingState
       241E  _getAudioRoutingDeMenuState
       2426  _getAudioRoutingDdMenuState
       242E  _writeMuxAudio2FPGA
       247F  _writeDboardInputs2FPGA
       2480  _updateMuxAudioRouting
       24F7  _updateDboardAudio
       2535  _getCardAlarm
       253A  _getSdiStandard
       253F  _setSdiStandard
       2554  _getSdiFormat
       2559  _parseSdiFormat
       2615  _setSdiFormat
       2631  _getSdiFormatName
       2669  _getAudioStatusString
       27D4  _getXAudioStatusString
       2939  _setEmbFormat
       2967  _setExtFormat
       297E  _getNlcLogLive
       2999  _initTaskList
       29A4  _wait
       29AC  _waitMillis
       29BE  _displayByteReg
       29F6  _displayWordReg
       2A2C  _getSoftwareRevString
       2A49  _initMib
       2A5A  _setupCan
       2A7A  _initExtObjTable
       2A83  extobjcomm.c:getObjectByOid
       2AB3  extobjcomm.c:sendExternalObj
       2B07  _rxGetExternalObj
       2B4E  _rxLoggingData
       2BD7  _txLoggingData
       2C07  logman.c:clearReplyList
       2C1A  _addAddressToReplyList
       2C51  _initLogValManager
       2C5A  _getLogValByAddress
       2C88  _setLogValValueAbs
       2CA4  _sendLoggingResponse
       2D12  _initLogTask
       2D15  _signalLogTask
       2D1A  _getCurrentAdd
       2D1D  _initMenuComm
       2D24  _rxGetMenuSetName
       2D91  _rxGetMenuCount
       2DDB  _rxGetMenuName
       2E87  _rxGetMenuOids
       2F30  _rxGetMenuState
       2FA2  _sendMenuChangeTrap
       2FBD  parcomm.c:sendParamValue
       2FF0  parcomm.c:sendArrayElement
       3035  _rxGetNumParams
       305B  _rxGetParamOids
       30F6  _rxGetDescriptor
       3154  _rxGetParamName
       31BF  _rxGetParam
       3209  _rxSetParam
       3252  _rxSetRelative
       329D  _rxGetArrayElement
       32E5  _rxSetArrayElement
       3344  _reportToCan
       3353  _reportToBroadcast
       3362  _sendParamChangeTrap
       337F  _initParamManager
       338B  _swapParams
       3394  _setEditPermission
       339F  _getEditPermission
       33A3  parman.c:checkPermission
       33E2  _setPermissionChecker
       33F1  _isParamEditable
       3414  _isSavePending
       3422  _getEEbank
       3427  _defaultParams
       3445  _defaultParamValue
       3456  _getNumParams
       345B  _getParams
       3460  _getParamByIndex
       3476  _getParamByOid
       34A7  _getParamByTag
       34D8  _addParamListener
       34F0  _setParamBroadcastHandler
       34F5  parman.c:notifyParamListeners
       3515  _reportParamValue
       3527  _reportParamChange
       3538  _reportParamValueToBroadcast
       3550  _setParamValueAbs
       358D  _setParamElement
       35CE  _setParamValueRel
       3602  _setParamValueInt
       3629  _displayParam
       3654  _displayParams
       3671  parman.c:getBankAddress
       3680  parman.c:getDataAddress
       3688  parman.c:eeReadUint
       369A  parman.c:readBankSequence
       36A1  parman.c:readBankCrc
       36AA  parman.c:readBankLength
       36B3  parman.c:computeBankCrc
       36EB  parman.c:verifyBank
       3704  parman.c:findLastValidBank
       3724  parman.c:recordTagChange
       372E  parman.c:createSaveRecord
       3754  parman.c:computeDataCrc
       378F  parman.c:hasDataChanged
       37D2  parman.c:saveParam
       3822  parman.c:startSaving
       384D  parman.c:finishSaving
       38A0  parman.c:loadFromBank
       3906  parman.c:loadParams
       391B  _eeSaveTask
       394D  _initSnmpMap
       3979  snmpmap.c:useUnused
       397A  _rxGetMibBaseOid2
       39A7  _sendMibBaseOid
       39C8  _rxGetMibBaseOid
       39FC  snmpmap.c:findNamedOid
       3A19  snmpmap.c:rxGetSnmpOid
       3A9D  _rxGetMibObject
       3ABE  _rxGetTrapObject
       3ADF  _initStatusMonitor
       3AEC  _initStatusBroadcast
       3AF9  _reportStatus
       3B3B  _reportStatusToBroadcast
       3B7D  alarmtable.c:isAlarmSettingValid
       3B80  alarmtable.c:adjustAlarmSetting
       3B88  alarmtable.c:writeAlarmsToString
       3BEC  alarmtable.c:encodeAlarmTable
       3C59  alarmtable.c:encodeAlarmTablePart
       3C75  extintconst.c:isValueValid
       3C98  extintconst.c:adjustValue
       3CC3  extintconst.c:writeValueToString
       3CF3  extintconst.c:encodeConstraint
       3D09  extintconst.c:encodePart
       3D27  _writeExternalObj
       3D57  floatlogval.c:getFloatLogValValue
       3D70  floatlogval.c:setFloatLogValValue
       3D8D  floatlogval.c:readFloatLogValValue
       3DAD  floatlogval.c:writeFloatLogValValue
       3DC7  floatlogval.c:getFloatLogValSize
       3DC9  floatparam.c:getFloatParamValue
       3DE2  floatparam.c:getFloatParamValueString
       3E26  floatparam.c:setFloatParam
       3E42  floatparam.c:setFloatParamValue
       3E75  floatparam.c:nudgeFloatParam
       3ED0  floatparam.c:defaultFloatParam
       3EE0  floatparam.c:encodeFloatParam
       3F04  floatparam.c:readFloatParamValue
       3F24  floatparam.c:writeFloatParamValue
       3F3E  floatparam.c:setFloatParamRelative
       3F50  floatparam.c:setFloatParamToDefault
       3F5B  floatparam.c:getFloatParamToString
       3F6D  floatparam.c:getFloatParamSize
       3F6F  int32logval.c:getInt32LogValValue
       3F88  int32logval.c:setInt32LogValValue
       3FA5  int32logval.c:readInt32LogValValue
       3FC5  int32logval.c:writeInt32LogValValue
       3FDF  int32logval.c:getInt32LogValSize
       3FE1  int32param.c:getInt32ParamValue
       3FFA  int32param.c:getInt32ParamValueString
       4033  int32param.c:setInt32Param
       404F  int32param.c:setInt32ParamValue
       4082  int32param.c:nudgeInt32Param
       40D9  int32param.c:defaultInt32Param
       40E9  int32param.c:encodeInt32Param
       410D  int32param.c:readInt32ParamValue
       412D  int32param.c:writeInt32ParamValue
       4147  int32param.c:setInt32ParamRelative
       4153  int32param.c:setInt32ParamToDefault
       415E  int32param.c:getInt32ParamToString
       416A  int32param.c:getInt32ParamSize
       416C  int32rangestep.c:getStepsOf
       4191  int32rangestep.c:getValueOf
       41B6  int32rangestep.c:getMaxStepsOf
       41DD  int32rangestep.c:isValidForIntRange
       4236  int32rangestep.c:adjustIntAsValid
       427B  int32rangestep.c:writeIntToString
       4298  int32rangestep.c:encodeIntRange
       42D1  int32rangestep.c:encodeIntRangePart
       42F8  intarray.c:getIntArrayIndex
       431D  intarray.c:getIntArrayElement
       4337  intarray.c:getIntArrayElementString
       4367  intarray.c:setIntArrayElement
       439B  intarray.c:nudgeIntArrayElement
       43DA  intarray.c:defaultIntArray
       43FC  intarray.c:encodeIntArray
       4420  intarray.c:readIntArrayFromBuffer
       4457  intarray.c:writeIntArrayToBuffer
       4478  intarray.c:readIntArrayElement
       4499  intarray.c:writeIntArrayElement
       44B4  intarray.c:setIntArrayRelative
       44C8  intarray.c:setIntArrayToDefault
       44D3  intarray.c:getIntArrayToString
       44E7  intarray.c:getIntArraySize
       44F4  intchoice.c:findIndexOf
       4513  intchoice.c:isValidForIntChoice
       4533  intchoice.c:adjustIntForChoice
       456F  intchoice.c:writeChoiceToString
       45A5  intchoice.c:encodeIntChoice
       4604  intchoice.c:encodeIntChoicePart
       4696  intconstobj.c:writeIntConstraintPart
       46E6  intparam.c:getIntParamValue
       46FF  intparam.c:getIntParamValueString
       472C  intparam.c:setIntParam
       4742  intparam.c:setIntParamValue
       4764  intparam.c:nudgeIntParam
       479F  intparam.c:defaultIntParam
       47AA  intparam.c:encodeIntParam
       47CE  intparam.c:readIntParamValue
       47E3  intparam.c:writeIntParamValue
       47F3  intparam.c:setIntParamRelative
       47FF  intparam.c:setIntParamToDefault
       480A  intparam.c:getIntParamToString
       4816  intparam.c:getIntParamSize
       4818  intrange.c:isValidForIntRange
       4834  intrange.c:adjustIntInRange
       4880  intrange.c:writeIntToString
       4894  intrange.c:encodeIntRange
       48C6  intrange.c:encodeIntRangePart
       48EB  intrangestep.c:getStepsOf
       4901  intrangestep.c:getValueOf
       4918  intrangestep.c:getMaxStepsOf
       4931  intrangestep.c:isValidForIntRange
       495A  intrangestep.c:adjustIntAsValid
       498E  intrangestep.c:writeIntToString
       49A2  intrangestep.c:encodeIntRange
       49D4  intrangestep.c:encodeIntRangePart
       49F9  _readLogValValue
       4A0F  _writeLogValValue
       4A22  _getLogValSize
       4A33  _getParamName
       4A40  _getParamString
       4A53  _readParamValue
       4A6A  _writeParamValue
       4A7D  _readParamElement
       4AA2  _writeParamElement
       4AC5  _setParamToDefault
       4AD6  _setParamRelative
       4AE9  _getParamSize
       4AFA  _getParamType
       4B06  _parAccessReadWrite
       4B08  _parAccessReadOnly
       4B0A  _writeParamDescriptor
       4B7A  stringarray.c:getStringArrayNumElements
       4B8C  stringarray.c:getMaxElementSize
       4B91  stringarray.c:getStringArrayDefaultElementValue
       4BC8  stringarray.c:getStringArrayIndex
       4BEC  stringarray.c:getStringArrayElement
       4C12  stringarray.c:getStringArrayElementString
       4C25  stringarray.c:setStringArrayElement
       4C59  stringarray.c:defaultStringArray
       4C89  stringarray.c:encodeStringArray
       4CAD  stringarray.c:readStringArrayFromBuffer
       4D19  stringarray.c:writeStringArrayToBuffer
       4D56  stringarray.c:readStringArrayElement
       4D8A  stringarray.c:writeStringArrayElement
       4DB7  stringarray.c:setStringArrayRelative
       4DB8  stringarray.c:setStringArrayToDefault
       4DD2  stringarray.c:getStringArrayToString
       4DF1  stringarray.c:getStringArraySize
       4DFD  stringlogval.c:getStringLogValValue
       4E2F  stringlogval.c:setStringLogValValue
       4E46  stringlogval.c:readStringLogValValue
       4E54  stringlogval.c:writeStringLogValValue
       4E65  stringlogval.c:getStringLogValSize
       4E71  stringparam.c:getStringParamValue
       4EA3  stringparam.c:getStringParamValueString
       4EAC  stringparam.c:setStringParam
       4EC2  stringparam.c:setStringParamValue
       4EE4  stringparam.c:defaultStringParam
       4EFF  stringparam.c:encodeStringParam
       4F23  stringparam.c:readStringParamValue
       4F31  stringparam.c:writeStringParamValue
       4F42  stringparam.c:setStringParamRelative
       4F43  stringparam.c:setStringParamToDefault
       4F4E  stringparam.c:getStringParamToString
       4F5A  stringparam.c:getStringParamSize
       4F66  voidlogval.c:getVoidLogValValue
       4F78  voidlogval.c:setVoidLogValValue
       4F90  voidlogval.c:readVoidLogValValue
       4FA0  voidlogval.c:writeVoidLogValValue
       4FB3  voidlogval.c:getVoidLogValSize
       4FBF  int8logval.c:getInt8LogValValue
       4FD7  int8logval.c:setInt8LogValValue
       4FEE  int8logval.c:readInt8LogValValue
       5001  int8logval.c:writeInt8LogValValue
       5010  int8logval.c:getInt8LogValSize
       5012  _getAdcValue
       502D  _getAdcBin
       503E  _getSlotID
       5043  _writeUint
       504D  _readUint
       5055  _writeUlong
       506C  _readUlong
       5097  _writeFloat
       50A6  _readFloat
       50B9  _rxAvail
       50C2  _canInit
       512E  _setCanTaskID
       5131  candrv.c:enableRxMob
       515F  candrv.c:disableRxMob
       5172  _findRxAddress
       5186  _canAddRxAddress
       51AF  _canRemoveRxAddress
       51C7  _canClearErrors
       51EE  _canErrorReport
       5231  _canClearBuffers
       523E  _canResetMob
       5259  _canISR
       5393  _canTxSpace
       53AB  _canSetRxHandler
       53B0  candrv.c:getRxHandler
       53B5  candrv.c:startTx
       5405  _queueTx
       5445  _canSend
       54EF  _clearRxMessage
       54F8  _getEmptyRxMessage
       5517  _getRxMessageOf
       553C  _getRxMessageForAddr
       5559  _clearOldRxMessages
       5577  _receiveFrame
       56A8  _canReceive
       56EA  _flagUnusedArguments
       56EC  _flagUnusedArgument
       56EF  _clockInit
       56FC  _timer_isr
       5746  clock.c:getSubsec
       574E  clock.c:resetSubsec
       5758  _getTickCount
       5760  _updateClock
       577E  _setTickHandler
       5783  _getSecond
       5786  _initCliMenu
       5794  _setUploadHandler
       5799  _showCliMenu
       57D0  command.c:showError
       57DF  _showPrompt
       57E3  _processLine
       5851  _getMessageCrc
       587A  _getByteCrc
       5891  _eeprom_isr
       58DE  eeprom.c:_eepromLimit
       58F3  _isEepromReady
       5901  _startEepromWrite
       5931  _eepromReadByte
       5938  __eepromWriteByte
       5940  _eepromWriteByte
       594E  _eepromRead
       596B  _eepromWrite
       5988  _eepromCompare
       59B1  _setLogVerbosity
       59BD  _getLogVerbosity
       59C1  _errlog
       59F5  gearos.c:osIdleTask
       5A02  gearos.c:osGetTask
       5A2E  _osInit
       5A54  _osSetIdleTask
       5A59  _osSignal
       5A71  _osGetTaskID
       5A94  _osRun
       5AA1  hexio.c:parseNibble
       5AB2  _parseByte
       5ACD  _parseHex
       5B07  _setOgpLocalAddr
       5B0C  _getOgpLocalAddr
       5B0F  _isOgpLocalAddr
       5B1E  _setOgpSender
       5B23  _ogpInit
       5B2D  _ogpSendMessage
       5B4D  _ogpSendReply
       5B64  _ogpSendErrorMessage
       5B78  _ogpSendTrap
       5B87  _ogpSendRestartTrap
       5B90  _reboot
       5BA6  _readFlashBytes
       5BCC  _readFlashString
       5C01  _copyConstString
       5C26  _readSupplierName
       5C4D  _getSupplierName
       5C66  _readProductType
       5C8B  _getProductType
       5CA4  _readMibBaseOid
       5CB9  _getMibBaseOid
       5CD9  _readProductName
       5CF5  _getProductName
       5D0E  _setBaseProductInfo
       5D51  putchar.c:ogpPutc
       5D94  _putchar$device_specific$
       5D9D  _debugMsgHandler
       5D9E  _cmdMsgHandler
       5DB7  _initRxMsgProc
       5DC5  _getRxMessageCount
       5DC8  _rxMsgProc
       5E17  _strparse
       5E8F  timers.c:updateTaskTimers
       5EBA  _updateTimers
       5EBC  _initTaskTimers
       5EEE  _hasAlteraProgStart
       5EF1  _sendUpgradeWait
       5F0D  upgrade.c:isCompatibleProduct
       5F25  _startUpgrade
       5FB3  _upgradePage
       6029  _verifyUpgrade
       607C  _rebootApp
       609E  _wdgEnable
       60A6  _asMain
       60A9  _asInit
       6122  _asProgramStart
       6143  _asProgramDone
       6194  _asProg
       62E3  _asIsEraseComplete
       630A  _asBulkErase
       6341  _asVerify
       63FE  _asProgramByteLsb
       6434  _asProgramByteMsb
       644C  _asReadByteLsb
       648F  _asReadByteMsb
       64A1  _asLsbToMsb
       64CA  _atmelReadPin
       650E  _atmelWrite
       652C  _atmelIOPortInit
       65D8  __cprint
       6ADC  _strcmp
       6AE9  _strlen
       6AF5  push_arg4
       6AF7  push_arg2
       6AFA  asr16
       6B01  asr32
       6B0D  mod16s
       6B11  div16s
       6B2B  mod16u
       6B2D  div16u
       6B2E  xdiv16u
       6B47  div32u
       6B49  mod32u
       6B4D  div32s
       6B4F  mod32s
       6B7B  long_div_prolog
       6B8E  long_div_epilog
       6B9E  tst_R16_R19
       6BA3  tst_R24_R27
       6BA8  neg_R24_R27
       6BB1  mod8u
       6BB3  div8u
       6BB4  xdiv8u
       6BC9  elpm32
       6BDD  empy16s
       6BED  empy32s
       6BED  empy32u
       6C21  pop_xgset003C
       6C26  pop_xgset00FC
       6C2D  pop_xgset30FC
       6C36  pop_xgsetF0FC
       6C41  push_xgsetF0FC
       6C43  push_xgset30FC
       6C45  push_xgset00FC
       6C47  push_xgset003C
       6C4C  push_xgset300C
       6C51  pop_xgset300C
       6C56  push_xgsetF000
       6C5B  pop_xgsetF000
       6C60  push_xgsetF00C
       6C67  pop_xgsetF00C
       6C6E  push_xgset303C
       6C75  pop_xgset303C
       6C7C  push_xgsetF03C
       6C85  pop_xgsetF03C
       6C8E  xicall
       6C97  xicallx
       6CA0  neg32
       6CA9  long_prolog
       6CB7  long_epilog
       6CC2  tstzero1
       6CC8  tstzero2
       6CCE  lpm32
       6CE2  lsl16
       6CE9  lsl32
       6CF5  lsl8
       6CFB  lsr16
       6D02  lsr32
       6D0E  lsr8
       6D14  mpy16s
       6D28  asgncblk
       6D41  fpsub
       6D43  fpadd
       6D44  fpadd_alt
       6DA9  fpadd1
       6DB3  fpadd2
       6DBE  fpsub1
       6DC8  uint2fp
       6DCA  int2fp
       6DD3  ulong2fp
       6DD5  long2fp
       6DE8  fpdiv1
       6DF1  fpdiv2
       6DFB  fpdiv1x
       6E07  fpdiv2x
       6E98  fpmul
       6EDF  fpmul1
       6EE9  unpacks
       6EF1  tstR16_R19
       6EF9  unpacku
       6F0E  normalize_and_pack
       6F3C  pack
       6F46  fpneg
       6F4D  fpneg2
       6F53  saveR8toR25
       6F62  restoreR8toR25
       6F71  fpcmp
       6F7E  fpcmp1
       6F89  fpcmp2
       6F95  _cmemcpyx
       6FA1  _cstrcat
       6FAF  _cstrcmp
       6FBE  _cstrcpy
       6FC8  _cstrlen
       6FD5  _cstrncpy
       6FE9  _cprintf
       7008  __csdepi
       7012  _csprintf
       703D  _atoi
       7094  _ftoa
       725A  _itoa
       72E1  _ltoa
       73B5  _ultoa
       7438  _utoa
       7491  _isdigit
       749F  _islower
       74AD  _isprint
       74BB  _isspace
       74C9  _toupper
       74E0  __FormatFP_1
       7A2F  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   01CF =    463. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  apptask.c:loopAfterReset
       0100  __data_start
       0101  apptask.c:errLed
       0102  apptask.c:loopVar1
       0103  apptask.c:loopVar2
       0104  apptask.c:resetHappened
       0105  apptask.c:goInReset
       0106  apptask.c:wentInReset
       0107  apptask.c:appTaskID
       0108  apptask.c:runCtrl
       0109  _helpAudioGroups
       010D  _helpAudioSave
       0115  _helpSdiAudioEmbedder
       011F  _helpExternalAudio
       0121  _helpSetDefaultAudio
       0129  _helpDashDisabled
       012D  leds.c:ledReg1
       012E  leds.c:ledReg2
       012F  _outport
       013D  _inport
       014B  _portdir
       0159  settings.c:dashboardEnabled
       015A  settings.c:dipsEnabled
       015B  settings.c:dipSwitch
       015C  settings.c:dipSwitch2
       015D  settings.c:audioGroups
       015E  settings.c:muxAes1
       0160  settings.c:muxAes2
       0162  settings.c:muxAes3
       0164  settings.c:muxAes4
       0166  settings.c:muxAes5
       0168  settings.c:muxAes6
       016A  settings.c:muxAes7
       016C  settings.c:muxAes8
       016E  settings.c:muxAes1User
       0170  settings.c:muxAes2User
       0172  settings.c:muxAes3User
       0174  settings.c:muxAes4User
       0176  settings.c:muxAes5User
       0178  settings.c:muxAes6User
       017A  settings.c:muxAes7User
       017C  settings.c:muxAes8User
       017E  settings.c:defaultRoutingButton
       017F  settings.c:dboardDefaultInputs
       0180  settings.c:dboardIn1
       0182  settings.c:dboardIn2
       0184  settings.c:dboardIn3
       0186  settings.c:dboardIn4
       0188  settings.c:dboardIn1User
       018A  settings.c:dboardIn2User
       018C  settings.c:dboardIn3User
       018E  settings.c:dboardIn4User
       0190  _cardAlarm
       0192  sigstat.c:sdiFormat
       0194  sigstat.c:sdiStandard
       0196  sigstat.c:embAudioFormat
       019A  sigstat.c:embAudioGroups
       019B  sigstat.c:extAudioFormat
       019C  sigstat.c:extAudioPairs
       019D  _osTaskList
       01AC  _osTimers
       01BA  extobjcomm.c:objects
       01BC  extobjcomm.c:numObjects
       01BE  _txLogCount
       01C2  _rxLogCount
       01C6  logman.c:logvals
       01C8  logman.c:numLogVals
       01CA  logman.c:currentAdd
       01CB  logman.c:logTaskId
       01CC  menucomm.c:menuGroups
       01CE  menucomm.c:numGroups
       01CF  parman.c:params
       01D1  parman.c:numParams
       01D3  parman.c:editPermission
       01D4  parman.c:numListeners
       01D5  parman.c:tagChanged
       01D6  parman.c:ticksSinceChange
       01D7  parman.c:savingNow
       01D8  parman.c:currBank
       01D9  parman.c:saveBank
       01DA  parman.c:bankSeq
       01DC  parman.c:saveIndex
       01DE  parman.c:saveOffset
       01E0  parman.c:saveCrc
       01E2  parman.c:isEditPermitted
       01E4  parman.c:tick
       01E5  snmpmap.c:mibOids
       01E7  snmpmap.c:mibCount
       01E9  snmpmap.c:trapOids
       01EB  snmpmap.c:trapCount
       01ED  statmon.c:params
       01EF  statmon.c:numPars
       01F0  statmon.c:broadcastParams
       01F2  statmon.c:numBroadcastPars
       01F3  statmon.c:tick
       01F5  statmon.c:broadcastTick
       01F7  candrv.c:rxrp
       01F8  candrv.c:rxwp
       01F9  candrv.c:txrp
       01FA  candrv.c:txwp
       01FB  candrv.c:rxAddr
       01FF  candrv.c:txmob
       0200  candrv.c:txState
       0201  candrv.c:rxHandler
       0203  candrv.c:canTaskID
       0204  candrv.c:ackErrSinceTx
       0205  clock.c:subsec
       0207  clock.c:tickCount
       0209  clock.c:sectick
       020A  clock.c:tickFunc
       020C  clock.c:prevTick
       020E  command.c:menu
       0210  command.c:menuSize
       0211  command.c:uploadHandler
       0213  eeprom.c:asyncSource
       0215  eeprom.c:asyncDest
       0217  eeprom.c:asyncCount
       0219  errlog.c:verbosity
       021A  errlog.c:vlabel
       0222  gearos.c:taskmax
       0223  gearos.c:tasks
       0225  gearos.c:idletask
       0227  ogp.c:sender
       0229  ogp.c:localAddr
       022A  product.c:supplierName
       022C  product.c:productType
       022E  product.c:cardDescriptor
       0230  product.c:mibBaseOid
       0232  product.c:upgradesAllowed
       0233  product.c:ptabOk
       0234  putchar.c:count
       0235  rxmsgproc.c:dispatchTable
       0237  rxmsgproc.c:numHandlers
       0238  rxmsgproc.c:msgCount
       0239  timers.c:numTimers
       023A  timers.c:taskTimers
       023C  upgrade.c:alteraProgStart
       023D  upgrade.c:alteraProgComplete
       023E  upgrade.c:alteraEraseStart
       023F  upgrade.c:alteraEraseComplete
       0240  upgrade.c:alteraProgReady
       0241  upgrade.c:pageVerified
       0242  upgrade.c:alteraProgVerified
       02CF  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   02CF   09F8 =   2552. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       02CF  __bss_start
       02CF  logman.c:replyList
       02E3  parman.c:saveBuffer
       03E3  parman.c:broadcastHandler
       03E5  parman.c:listeners
       03ED  candrv.c:rxMessage
       0717  candrv.c:canErrors
       0729  candrv.c:txbuff
       0A69  candrv.c:rxbuff
       0C3D  product.c:ptabHeader
       0C4D  putchar.c:msgbuf
       0CC7  __bss_end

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
applogvals.o	[ applogvals.c ]
logtask.o	[ logtask.c ]
mib.o	[ mib.c ]
cansetup.o	[ cansetup.c ]
extobjcomm.o	[ extobjcomm.c ]
logcomm.o	[ logcomm.c ]
logman.o	[ logman.c ]
menucomm.o	[ menucomm.c ]
parcomm.o	[ parcomm.c ]
parman.o	[ parman.c ]
snmpmap.o	[ snmpmap.c ]
statmon.o	[ statmon.c ]
stdparam.o	[ stdparam.c ]
alarmtable.o	[ alarmtable.c ]
extintconst.o	[ extintconst.c ]
extobj.o	[ extobj.c ]
floatlogval.o	[ floatlogval.c ]
floatparam.o	[ floatparam.c ]
int32logval.o	[ int32logval.c ]
int32param.o	[ int32param.c ]
int32rangestep.o	[ int32rangestep.c ]
intarray.o	[ intarray.c ]
intchoice.o	[ intchoice.c ]
intconstobj.o	[ intconstobj.c ]
intparam.o	[ intparam.c ]
intrange.o	[ intrange.c ]
intrangestep.o	[ intrangestep.c ]
logval.o	[ logval.c ]
param.o	[ param.c ]
stringarray.o	[ stringarray.c ]
stringlogval.o	[ stringlogval.c ]
stringparam.o	[ stringparam.c ]
voidlogval.o	[ voidlogval.c ]
int8logval.o	[ int8logval.c ]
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
<library>	[ _cprintf.s, strcmp.s, strlen.s, asave.s, asr16.s, asr32.s, div16s.s, div16u.s, div32.s, div8u.s, elpm32.s ]
[ emul16s.s, emul32.s, gpop2.s, gpop3.s, gpop4.s, gpop5.s, gpush.s, gpushx.s, gpushy.s, gpushz.s, gpusha.s ]
[ gpushb.s, icall.s, icallx.s, lneg.s, longutil.s, lpm32.s, lsl16.s, lsl32.s, lsl8.s, lsr16.s, lsr32.s ]
[ lsr8.s, mpy16s.s, pmstruct.s, fpadd.s, fpadd1.s, fpadd2.s, fpsub1.s, int2fp.s, fpdiv_new.s, fpmulnew.s ]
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

