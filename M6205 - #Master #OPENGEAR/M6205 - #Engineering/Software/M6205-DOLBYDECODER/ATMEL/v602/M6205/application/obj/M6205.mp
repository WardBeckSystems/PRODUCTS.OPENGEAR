NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                        func_lit   0094   01AA =    426. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0094  __func_lit_start
       023E  __func_lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             lit   023E   226C =   8812. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       023E  __lit_start
       023E  _menuItems
       0473  _selector
       0476  _maxDevice
       0477  _productOids
       0481  _statusOids
       04A1  _statusMenu
       04B3  dbmenus.c:audioRoutingDeOids
       04E7  dbmenus.c:audioRoutingDdOids
       0533  dbmenus.c:dolbySettingsDeOids
       057B  dbmenus.c:dolbySettingsDdOids
       05CF  _configMenu
       05F3  dbmenus.c:cardMenu
       063E  dbparams.c:fullNameStringParam
       0647  _productFullNameParam
       0655  dbparams.c:websiteStringParam
       065E  _supportWebsiteParam
       066C  dbparams.c:formatStringParam
       0675  _sdiFormatParam
       0683  dbparams.c:eAudioStringParam
       068C  _eAudioStatusParam
       069A  dbparams.c:xAudioStringParam
       06A3  _xAudioStatusParam
       06B1  _stdAlarms
       06C5  dbparams.c:stdAlarmTable
       06CB  _sdiStandardIntParam
       06D3  _sdiStandardParam
       06E1  dbparams.c:helpDashDisabledStringParam
       06EA  _helpDashDisabledParam
       06F8  dbparams.c:audioGroupValues
       0708  dbparams.c:audioGroupChoice
       070E  dbparams.c:audioGroupIntParam
       0716  _audioGroupParam
       0724  dbparams.c:saveValues
       072C  dbparams.c:saveChoice
       0732  dbparams.c:audioRoutSaveIntParam
       073A  _audioRoutSaveParam
       0748  dbparams.c:muxAes1Values
       07C8  dbparams.c:muxAes1Choice
       07CE  dbparams.c:extMuxAes1Choice
       07D4  _muxAes1ChoiceObj
       07DC  dbparams.c:muxAes1IntParam
       07E7  _muxAes1Param
       07F5  _muxAes1AltParam
       0803  dbparams.c:muxAes2IntParam
       080E  _muxAes2Param
       081C  _muxAes2AltParam
       082A  dbparams.c:muxAes3IntParam
       0835  _muxAes3Param
       0843  _muxAes3AltParam
       0851  dbparams.c:muxAes4IntParam
       085C  _muxAes4Param
       086A  _muxAes4AltParam
       0878  dbparams.c:muxAes5IntParam
       0883  _muxAes5Param
       0891  _muxAes5AltParam
       089F  dbparams.c:muxAes6IntParam
       08AA  _muxAes6Param
       08B8  _muxAes6AltParam
       08C6  dbparams.c:muxAes7IntParam
       08D1  _muxAes7Param
       08DF  _muxAes7AltParam
       08ED  dbparams.c:muxAes8IntParam
       08F8  _muxAes8Param
       0906  _muxAes8AltParam
       0914  dbparams.c:dboardIn1Values
       0974  dbparams.c:dboardIn1Choice
       097A  dbparams.c:extDboardIn1Choice
       0980  _dboardIn1ChoiceObj
       0988  dbparams.c:dboardIn1IntParam
       0993  _dboardIn1Param
       09A1  _dboardIn1AltParam
       09AF  dbparams.c:dboardIn2IntParam
       09BA  _dboardIn2Param
       09C8  _dboardIn2AltParam
       09D6  dbparams.c:dboardIn3IntParam
       09E1  _dboardIn3Param
       09EF  _dboardIn3AltParam
       09FD  dbparams.c:dboardIn4IntParam
       0A08  _dboardIn4Param
       0A16  _dboardIn4AltParam
       0A24  dbparams.c:defaultValues
       0A2C  dbparams.c:customValues
       0A34  dbparams.c:defaultChoice
       0A3A  dbparams.c:customChoice
       0A40  dbparams.c:defaultRoutingIntParam
       0A48  dbparams.c:customRoutingIntParam
       0A50  _defaultRoutingParam
       0A5E  _customRoutingParam
       0A6C  dbparams.c:dboardDefaultInputIntParam
       0A74  dbparams.c:dboardCustomInputIntParam
       0A7C  _dboardDefaultInputParam
       0A8A  _dboardCustomInputParam
       0A98  dbparams.c:helpAudioGroupsStringParam
       0AA1  _helpAudioGroupsParam
       0AAF  dbparams.c:helpAudioSaveStringParam
       0AB8  _helpAudioSaveParam
       0AC6  dbparams.c:helpSdiAudioEmbedderStringParam
       0ACF  _helpSdiAudioEmbedderParam
       0ADD  dbparams.c:helpSetDefaultAudioStringParam
       0AE6  _helpSetDefaultAudioParam
       0AF4  dbparams.c:helpDtsInputAudioStringParam
       0AFD  _helpDtsInputAudioParam
       0B0B  dbparams.c:helpDtsSetDefaultAudioStringParam
       0B14  _helpDtsSetDefaultAudioParam
       0B22  dbparams.c:helpExternalAudioStringParam
       0B2B  _helpExternalAudioParam
       0B39  _dolbyAlarms
       0B51  dbparams.c:dolbyAlarmTable
       0B57  _dolbyStatusIntParam
       0B5F  _dolbyStatusParam
       0B6D  dbparams.c:dolbyValues
       0B7D  dbparams.c:dolbyChoice
       0B83  dbparams.c:dolbySelectIntParam
       0B8B  _dolbySelectParam
       0B99  dbparams.c:enableValues
       0BA1  dbparams.c:enableChoice
       0BA7  dbparams.c:dialnormIntParam
       0BAF  _dialnormParam
       0BBD  dbparams.c:dolbySaveIntParam
       0BC5  _dolbySaveParam
       0BD3  dbparams.c:helpDolbyDialnormStringParam
       0BDC  _helpDolbyDialnormParam
       0BEA  dbparams.c:sep1StringParam
       0BF3  _separatorParam1
       0C01  dbparams.c:hidStringParam
       0C0A  _hiddenParam
       0C18  dbparams.c:inputHeaderStringParam
       0C21  _inputHeaderParam
       0C2F  dbparams.c:outputHeaderStringParam
       0C38  _outputHeaderParam
       0C46  dbparams.c:wbsLogoStringParam
       0C4F  _wbsLogoParam
       0C5D  dbparams.c:setPageStringParam
       0C66  _setPageParam
       0C74  dbparams.c:helpPageStringParam
       0C7D  _helpPageParam
       0C8B  dbparams.c:embChanLineStringParam
       0C94  dbparams.c:embChanLineAltStringParam
       0C9D  _embChanLineParam
       0CAB  _embChanLineAltParam
       0CB9  dbparams.c:lrLabelStringParam
       0CC4  _lrLabelParam
       0CD2  dbparams.c:dboardInAudioStringParam
       0CDB  dbparams.c:dboardInAudioAltStringParam
       0CE4  _dboardInAudioParam
       0CF2  _dboardInAudioAltParam
       0D00  _dbParams00
       0D60  _dbParams01
       0DC0  _dbParams10
       0E20  _dbParams11
       0E80  _dbObjects
       1A61  main.c:monParams
       1B67  _formatTable
       1BB2  _audioTable
       1D34  _msgHandlers
       1E01  _productStringParam
       1E0A  _productParam
       1E18  _supplierStringParam
       1E21  _supplierParam
       1E2F  _softwareStringParam
       1E38  _softwareParam
       1E6C  _alarmTableType
       1E7D  _extIntConstraintType
       1E8B  _floatLogValType
       1E91  _floatParamType
       1EAA  _int32LogValType
       1EB0  _int32ParamType
       1EC9  _int32RangeStepType
       1ED8  _intArrayType
       1EEF  _intChoiceType
       1F05  _intConstraintObjectType
       1F09  _intParamType
       1F20  _intRangeType
       1F2E  _intRangeStepType
       1F3C  _stringArrayType
       1F56  _stringLogValType
       1F5C  _stringParamType
       1F70  _voidLogValType
       1F76  _int8LogValType
       1FF6  _crcTable
       2391  __ctype
       24AA  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   24AA   01DD =    477. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       24AA  __idata_start
       2687  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   2688   D93E =  55614. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       1344  __text_start
       1344  __start
       1364  _exit
       1365  _initAppTask
       136C  _signalAppTask
       1371  _setRunControl
       1374  _runAppTask
       137B  apptask.c:appInit
       137C  apptask.c:updateLeds
       13E9  apptask.c:getExtPairLock
       1400  apptask.c:readEmbAudFmt
       147C  apptask.c:countLoopsAfterReset
       14B4  apptask.c:readEmbAudGrp
       14BF  apptask.c:resetDolbyCard
       14D4  _updateDialnorm
       14E6  apptask.c:resetAndInit
       1536  apptask.c:resetIfNewLock
       1557  apptask.c:sdiFormatSelector
       15B3  apptask.c:set1001Flag
       15C8  apptask.c:set3gFlag
       15DB  _appTask
       1642  _isAlteraReady
       1645  _enableAltera
       1648  _disableAltera
       164B  altspi.c:alteraRWByte
       1664  altspi.c:alteraReadWrite
       1674  _alteraRead
       167C  _alteraWrite
       1687  _alteraInitSpi
       168E  _showVersion
       16BC  cli.c:adcToBin
       16CE  cli.c:showAdc
       16EE  cli.c:displayAltReg
       171D  cli.c:cmdAltRead
       1750  cli.c:cmdAltWrite
       17B6  cli.c:cmdAltDump
       17C3  cli.c:displayDesReg
       17FC  cli.c:cmdDesRead
       1825  cli.c:cmdDesWrite
       1892  cli.c:cmdDesDump
       18D8  cli.c:cmdDesVid
       18E6  cli.c:displaySerReg
       191F  cli.c:cmdSerRead
       1948  cli.c:cmdSerWrite
       19B5  cli.c:cmdSerDump
       1A26  cli.c:cmdSerVid
       1A34  cli.c:displayAesReg
       1A6A  cli.c:cmdAesRead
       1A97  cli.c:cmdAesWrite
       1B02  cli.c:cmdAesDump
       1B14  cli.c:cmdAes1Read
       1B21  cli.c:cmdAes1Write
       1B2E  cli.c:cmdAes1Dump
       1B3B  cli.c:cmdAes2Read
       1B48  cli.c:cmdAes2Write
       1B55  cli.c:cmdAes2Dump
       1B62  cli.c:appRun
       1B6F  cli.c:appPause
       1B7C  cli.c:appLoop
       1B89  _initCli
       1B8F  _resInitSer
       1B9E  cli.c:cmdRstSer
       1BAD  cs8416.c:aesWriteByte
       1BBD  cs8416.c:aesReadByte
       1BD9  _cs8416Write
       1C06  _cs8416Read
       1C48  _cs8416Enable
       1C4A  _cs8416Disable
       1C4C  _cs8416Reset
       1C63  _cs8416Init
       1C8C  _initMenus
       1C92  dbparams.c:getSdiStandardAlarm
       1C9B  _getLrLabel
       1CB6  _initParams
       1D11  _setDefaultRouting
       1E0F  _setDboardDefaultInput
       1EC5  gspi.c:gspiSelect
       1ECD  gspi.c:gspiWriteByte
       1EE6  gspi.c:gspiWriteWord
       1EF4  gspi.c:gspiReadByte
       1F02  gspi.c:gspiReadWord
       1F12  _gspiWrite
       1F23  _gspiRead
       1F36  _gs2962Write
       1F44  _gs2962Read
       1F4E  _gs2962Init
       1F54  _gs2962Set3GLevel
       1FC9  _gs2970Write
       1FD7  _gs2970Read
       1FE1  _gs2970Init
       1FE7  gs2970.c:isSdiFormat
       1FF8  _gs2970ReadVidInfo
       20A7  _gs2970SetPayloadID
       20E2  _gs2970ReadHDAudioDetect
       20EA  _gs2970ReadSDAudioDetect
       20F8  _getHelpAudioGroups
       2115  _getHelpAudioSave
       2132  _getHelpDashDisabled
       214F  _getHelpSdiAudioEmbedder
       216C  _getHelpExternalAudio
       2189  _getHelpSetDefaultAudio
       21A6  _getHelpDtsInputAudio
       21C3  _getHelpDtsSetDefaultAudio
       21E0  _getHelpDolbyDialnorm
       21FD  leds.c:setLedReg
       2231  _initLeds
       2234  _setAllLeds
       2243  _setSDLed
       224A  _setHDLed
       2251  _set3GLed
       2258  _setErrLed
       225F  _setVidLed
       2260  _setAudioLed
       226D  _setAesLed
       227A  _setMetaLed
       2281  _writeLedReg
       228C  _initPorts
       22A5  _main
       2333  _rxParamReport
       2352  _rxOgpTime
       2379  portcli.c:binString
       23AC  _cliRWPort
       2402  _cliAllPorts
       2450  _cliRWPin
       24D5  settings.c:readSW1
       24D8  settings.c:readSW2
       24DC  settings.c:readAudioGroups
       24E9  settings.c:readDolbySelector
       24F6  settings.c:readDialnorm
       2503  settings.c:loadUserSettingsFromEE
       269E  settings.c:loadSettingsFromEE
       26EF  settings.c:saveRoutSettingsToEE
       2761  settings.c:saveDolbySettingsToEE
       2785  _initSettings
       2805  _isDashboardControlEnabled
       2808  _initRouting
       283C  _saveAllSettings
       283D  _getAudioGroups
       2841  _setAudioGroups
       2848  _setAudioRoutSave
       2857  _getMuxAes1
       285F  _setMuxAes1
       2876  _getMuxAes2
       287E  _setMuxAes2
       2895  _getMuxAes3
       289D  _setMuxAes3
       28B4  _getMuxAes4
       28BC  _setMuxAes4
       28D3  _getMuxAes5
       28DB  _setMuxAes5
       28F2  _getMuxAes6
       28FA  _setMuxAes6
       2911  _getMuxAes7
       2919  _setMuxAes7
       2930  _getMuxAes8
       2938  _setMuxAes8
       294F  _getDboardIn1
       2957  _setDboardIn1
       296E  _getDboardIn2
       2976  _setDboardIn2
       298D  _getDboardIn3
       2995  _setDboardIn3
       29AC  _getDboardIn4
       29B4  _setDboardIn4
       29CB  _getOutputRoutingState
       29CF  _setOutputRoutingState
       29D2  _getDboardRoutingState
       29D6  _setDboardRoutingState
       29D9  _getDolbySelector
       29DD  _setDolbySelector
       29E8  _getDialnormSetting
       29EC  _setDialnormSetting
       29F8  _setDolbySave
       2A03  _getAudioRoutingDeMenuState
       2A0B  _getAudioRoutingDdMenuState
       2A13  _getDolbyDeMenuState
       2A1B  _getDolbyDdMenuState
       2A23  _writeMuxAudio2FPGA
       2A74  _writeDboardInputs2FPGA
       2A9D  _updateMuxAudioRouting
       2B14  _updateDboardAudio
       2B52  _getSdiStandard
       2B57  _setSdiStandard
       2B6C  _getSdiFormat
       2B71  _parseSdiFormat
       2C2D  _setSdiFormat
       2C49  _getSdiFormatName
       2C81  _getDolbyStatus
       2C86  _getAudioStatusString
       2DF1  _getXAudioStatusString
       2F56  _setDolbyStatus
       2F75  _setEmbFormat
       2FA3  _setExtFormat
       2FBA  _getNlcLogLive
       2FD5  _initTaskList
       2FE0  _wait
       2FE8  _waitMillis
       2FFA  _displayByteReg
       3032  _displayWordReg
       3068  _getSoftwareRevString
       3085  _LogTask
       308C  _setupCan
       30AC  _initExtObjTable
       30B5  extobjcomm.c:getObjectByOid
       30E5  extobjcomm.c:sendExternalObj
       3139  _rxGetExternalObj
       3180  _rxLoggingData
       31F1  _txLoggingData
       3209  logman.c:clearReplyList
       321C  _addAddressToReplyList
       3253  _initLogValManager
       325C  _getLogValByAddress
       328A  _setLogValValueAbs
       32A6  _sendLoggingResponse
       3314  _initLogTask
       3317  _signalLogTask
       331C  _getCurrentAdd
       331F  _initMenuComm
       3326  _rxGetMenuSetName
       3393  _rxGetMenuCount
       33DD  _rxGetMenuName
       3489  _rxGetMenuOids
       3532  _rxGetMenuState
       35A4  _sendMenuChangeTrap
       35BF  parcomm.c:sendParamValue
       35F2  parcomm.c:sendArrayElement
       3637  _rxGetNumParams
       365D  _rxGetParamOids
       36F8  _rxGetDescriptor
       3756  _rxGetParamName
       37C1  _rxGetParam
       380B  _rxSetParam
       3854  _rxSetRelative
       389F  _rxGetArrayElement
       38E7  _rxSetArrayElement
       3946  _reportToCan
       3955  _reportToBroadcast
       3964  _sendParamChangeTrap
       3981  _initParamManager
       398D  _swapParams
       3996  _setEditPermission
       39A1  _getEditPermission
       39A5  parman.c:checkPermission
       39E4  _setPermissionChecker
       39F3  _isParamEditable
       3A16  _isSavePending
       3A24  _getEEbank
       3A29  _defaultParams
       3A47  _defaultParamValue
       3A58  _getNumParams
       3A5D  _getParams
       3A62  _getParamByIndex
       3A78  _getParamByOid
       3AA9  _getParamByTag
       3ADA  _addParamListener
       3AF2  _setParamBroadcastHandler
       3AF7  parman.c:notifyParamListeners
       3B17  _reportParamValue
       3B29  _reportParamChange
       3B3A  _reportParamValueToBroadcast
       3B52  _setParamValueAbs
       3B8F  _setParamElement
       3BD0  _setParamValueRel
       3C04  _setParamValueInt
       3C2B  _displayParam
       3C56  _displayParams
       3C73  parman.c:getBankAddress
       3C82  parman.c:getDataAddress
       3C8A  parman.c:eeReadUint
       3C9C  parman.c:readBankSequence
       3CA3  parman.c:readBankCrc
       3CAC  parman.c:readBankLength
       3CB5  parman.c:computeBankCrc
       3CED  parman.c:verifyBank
       3D06  parman.c:findLastValidBank
       3D26  parman.c:recordTagChange
       3D30  parman.c:createSaveRecord
       3D56  parman.c:computeDataCrc
       3D91  parman.c:hasDataChanged
       3DD4  parman.c:saveParam
       3E24  parman.c:startSaving
       3E4F  parman.c:finishSaving
       3EA2  parman.c:loadFromBank
       3F08  parman.c:loadParams
       3F1D  _eeSaveTask
       3F4F  _initSnmpMap
       3F7B  snmpmap.c:useUnused
       3F7C  _rxGetMibBaseOid
       3FB0  snmpmap.c:findNamedOid
       3FCD  snmpmap.c:rxGetSnmpOid
       4051  _rxGetMibObject
       4072  _rxGetTrapObject
       4093  _initStatusMonitor
       40A0  _initStatusBroadcast
       40AD  _reportStatus
       40EF  _reportStatusToBroadcast
       4131  alarmtable.c:isAlarmSettingValid
       4134  alarmtable.c:adjustAlarmSetting
       413C  alarmtable.c:writeAlarmsToString
       41A0  alarmtable.c:encodeAlarmTable
       420D  alarmtable.c:encodeAlarmTablePart
       4229  extintconst.c:isValueValid
       424C  extintconst.c:adjustValue
       4277  extintconst.c:writeValueToString
       42A7  extintconst.c:encodeConstraint
       42BD  extintconst.c:encodePart
       42DB  _writeExternalObj
       430B  floatlogval.c:getFloatLogValValue
       4324  floatlogval.c:setFloatLogValValue
       4341  floatlogval.c:readFloatLogValValue
       4361  floatlogval.c:writeFloatLogValValue
       437B  floatlogval.c:getFloatLogValSize
       437D  floatparam.c:getFloatParamValue
       4396  floatparam.c:getFloatParamValueString
       43DA  floatparam.c:setFloatParam
       43F6  floatparam.c:setFloatParamValue
       4429  floatparam.c:nudgeFloatParam
       4484  floatparam.c:defaultFloatParam
       4494  floatparam.c:encodeFloatParam
       44B8  floatparam.c:readFloatParamValue
       44D8  floatparam.c:writeFloatParamValue
       44F2  floatparam.c:setFloatParamRelative
       4504  floatparam.c:setFloatParamToDefault
       450F  floatparam.c:getFloatParamToString
       4521  floatparam.c:getFloatParamSize
       4523  int32logval.c:getInt32LogValValue
       453C  int32logval.c:setInt32LogValValue
       4559  int32logval.c:readInt32LogValValue
       4579  int32logval.c:writeInt32LogValValue
       4593  int32logval.c:getInt32LogValSize
       4595  int32param.c:getInt32ParamValue
       45AE  int32param.c:getInt32ParamValueString
       45E7  int32param.c:setInt32Param
       4603  int32param.c:setInt32ParamValue
       4636  int32param.c:nudgeInt32Param
       468D  int32param.c:defaultInt32Param
       469D  int32param.c:encodeInt32Param
       46C1  int32param.c:readInt32ParamValue
       46E1  int32param.c:writeInt32ParamValue
       46FB  int32param.c:setInt32ParamRelative
       4707  int32param.c:setInt32ParamToDefault
       4712  int32param.c:getInt32ParamToString
       471E  int32param.c:getInt32ParamSize
       4720  int32rangestep.c:getStepsOf
       4745  int32rangestep.c:getValueOf
       476A  int32rangestep.c:getMaxStepsOf
       4791  int32rangestep.c:isValidForIntRange
       47EA  int32rangestep.c:adjustIntAsValid
       482F  int32rangestep.c:writeIntToString
       484C  int32rangestep.c:encodeIntRange
       4885  int32rangestep.c:encodeIntRangePart
       48AC  intarray.c:getIntArrayIndex
       48D1  intarray.c:getIntArrayElement
       48EB  intarray.c:getIntArrayElementString
       491B  intarray.c:setIntArrayElement
       494F  intarray.c:nudgeIntArrayElement
       498E  intarray.c:defaultIntArray
       49B0  intarray.c:encodeIntArray
       49D4  intarray.c:readIntArrayFromBuffer
       4A0B  intarray.c:writeIntArrayToBuffer
       4A2C  intarray.c:readIntArrayElement
       4A4D  intarray.c:writeIntArrayElement
       4A68  intarray.c:setIntArrayRelative
       4A7C  intarray.c:setIntArrayToDefault
       4A87  intarray.c:getIntArrayToString
       4A9B  intarray.c:getIntArraySize
       4AA8  intchoice.c:findIndexOf
       4AC7  intchoice.c:isValidForIntChoice
       4AE7  intchoice.c:adjustIntForChoice
       4B23  intchoice.c:writeChoiceToString
       4B59  intchoice.c:encodeIntChoice
       4BB8  intchoice.c:encodeIntChoicePart
       4C4A  intconstobj.c:writeIntConstraintPart
       4C9A  intparam.c:getIntParamValue
       4CB3  intparam.c:getIntParamValueString
       4CE0  intparam.c:setIntParam
       4CF6  intparam.c:setIntParamValue
       4D18  intparam.c:nudgeIntParam
       4D53  intparam.c:defaultIntParam
       4D5E  intparam.c:encodeIntParam
       4D82  intparam.c:readIntParamValue
       4D97  intparam.c:writeIntParamValue
       4DA7  intparam.c:setIntParamRelative
       4DB3  intparam.c:setIntParamToDefault
       4DBE  intparam.c:getIntParamToString
       4DCA  intparam.c:getIntParamSize
       4DCC  intrange.c:isValidForIntRange
       4DE8  intrange.c:adjustIntInRange
       4E34  intrange.c:writeIntToString
       4E48  intrange.c:encodeIntRange
       4E7A  intrange.c:encodeIntRangePart
       4E9F  intrangestep.c:getStepsOf
       4EB5  intrangestep.c:getValueOf
       4ECC  intrangestep.c:getMaxStepsOf
       4EE5  intrangestep.c:isValidForIntRange
       4F0E  intrangestep.c:adjustIntAsValid
       4F42  intrangestep.c:writeIntToString
       4F56  intrangestep.c:encodeIntRange
       4F88  intrangestep.c:encodeIntRangePart
       4FAD  _readLogValValue
       4FC3  _writeLogValValue
       4FD6  _getLogValSize
       4FE7  _getParamName
       4FF4  _getParamString
       5007  _readParamValue
       501E  _writeParamValue
       5031  _readParamElement
       5056  _writeParamElement
       5079  _setParamToDefault
       508A  _setParamRelative
       509D  _getParamSize
       50AE  _getParamType
       50BA  _parAccessReadWrite
       50BC  _parAccessReadOnly
       50BE  _writeParamDescriptor
       512E  stringarray.c:getStringArrayNumElements
       5140  stringarray.c:getMaxElementSize
       5145  stringarray.c:getStringArrayDefaultElementValue
       517C  stringarray.c:getStringArrayIndex
       51A0  stringarray.c:getStringArrayElement
       51C6  stringarray.c:getStringArrayElementString
       51D9  stringarray.c:setStringArrayElement
       520D  stringarray.c:defaultStringArray
       523D  stringarray.c:encodeStringArray
       5261  stringarray.c:readStringArrayFromBuffer
       52CD  stringarray.c:writeStringArrayToBuffer
       530A  stringarray.c:readStringArrayElement
       533E  stringarray.c:writeStringArrayElement
       536B  stringarray.c:setStringArrayRelative
       536C  stringarray.c:setStringArrayToDefault
       5386  stringarray.c:getStringArrayToString
       53A5  stringarray.c:getStringArraySize
       53B1  stringlogval.c:getStringLogValValue
       53E3  stringlogval.c:setStringLogValValue
       53FA  stringlogval.c:readStringLogValValue
       5408  stringlogval.c:writeStringLogValValue
       5419  stringlogval.c:getStringLogValSize
       5425  stringparam.c:getStringParamValue
       5457  stringparam.c:getStringParamValueString
       5460  stringparam.c:setStringParam
       5476  stringparam.c:setStringParamValue
       5498  stringparam.c:defaultStringParam
       54B3  stringparam.c:encodeStringParam
       54D7  stringparam.c:readStringParamValue
       54E5  stringparam.c:writeStringParamValue
       54F6  stringparam.c:setStringParamRelative
       54F7  stringparam.c:setStringParamToDefault
       5502  stringparam.c:getStringParamToString
       550E  stringparam.c:getStringParamSize
       551A  voidlogval.c:getVoidLogValValue
       552C  voidlogval.c:setVoidLogValValue
       5544  voidlogval.c:readVoidLogValValue
       5554  voidlogval.c:writeVoidLogValValue
       5567  voidlogval.c:getVoidLogValSize
       5573  int8logval.c:getInt8LogValValue
       558B  int8logval.c:setInt8LogValValue
       55A2  int8logval.c:readInt8LogValValue
       55B5  int8logval.c:writeInt8LogValValue
       55C4  int8logval.c:getInt8LogValSize
       55C6  _getAdcValue
       55E1  _getAdcBin
       55F2  _getSlotID
       55F7  _writeUint
       5601  _readUint
       5609  _writeUlong
       5620  _readUlong
       564B  _writeFloat
       565A  _readFloat
       566D  _rxAvail
       5676  _canInit
       56E2  _setCanTaskID
       56E5  candrv.c:enableRxMob
       5713  candrv.c:disableRxMob
       5726  _findRxAddress
       573A  _canAddRxAddress
       5763  _canRemoveRxAddress
       577B  _canClearErrors
       57A2  _canErrorReport
       57E5  _canClearBuffers
       57F2  _canResetMob
       580D  _canISR
       5947  _canTxSpace
       595F  _canSetRxHandler
       5964  candrv.c:getRxHandler
       5969  candrv.c:startTx
       59B9  _queueTx
       59F9  _canSend
       5AA3  _clearRxMessage
       5AAC  _getEmptyRxMessage
       5ACB  _getRxMessageOf
       5AF0  _getRxMessageForAddr
       5B0D  _clearOldRxMessages
       5B2B  _receiveFrame
       5C5C  _canReceive
       5C9E  _flagUnusedArguments
       5CA0  _flagUnusedArgument
       5CA3  _clockInit
       5CB0  _timer_isr
       5CFA  clock.c:getSubsec
       5D02  clock.c:resetSubsec
       5D0C  _getTickCount
       5D14  _updateClock
       5D32  _setTickHandler
       5D37  _getSecond
       5D3A  _initCliMenu
       5D48  _setUploadHandler
       5D4D  _showCliMenu
       5D84  command.c:showError
       5D93  _showPrompt
       5D97  _processLine
       5E05  _getMessageCrc
       5E2E  _getByteCrc
       5E45  _eeprom_isr
       5E92  eeprom.c:_eepromLimit
       5EA7  _isEepromReady
       5EB5  _startEepromWrite
       5EE5  _eepromReadByte
       5EEC  __eepromWriteByte
       5EF4  _eepromWriteByte
       5F02  _eepromRead
       5F1F  _eepromWrite
       5F3C  _eepromCompare
       5F65  _setLogVerbosity
       5F71  _getLogVerbosity
       5F75  _errlog
       5FA9  gearos.c:osIdleTask
       5FB6  gearos.c:osGetTask
       5FE2  _osInit
       6008  _osSetIdleTask
       600D  _osSignal
       6025  _osGetTaskID
       6048  _osRun
       6055  hexio.c:parseNibble
       6066  _parseByte
       6081  _parseHex
       60BB  _setOgpLocalAddr
       60C0  _getOgpLocalAddr
       60C3  _isOgpLocalAddr
       60D2  _setOgpSender
       60D7  _ogpInit
       60E1  _ogpSendMessage
       6101  _ogpSendReply
       6118  _ogpSendErrorMessage
       612C  _ogpSendTrap
       613B  _ogpSendRestartTrap
       6144  _reboot
       615A  _readFlashBytes
       6180  _readFlashString
       61B5  _copyConstString
       61DA  _readSupplierName
       6201  _getSupplierName
       621A  _readProductType
       623F  _getProductType
       6258  _readMibBaseOid
       626D  _getMibBaseOid
       628D  _readProductName
       62A9  _getProductName
       62C2  _setBaseProductInfo
       6305  putchar.c:ogpPutc
       6348  _putchar$device_specific$
       6351  _debugMsgHandler
       6352  _cmdMsgHandler
       636B  _initRxMsgProc
       6379  _getRxMessageCount
       637C  _rxMsgProc
       63CB  _strparse
       6443  timers.c:updateTaskTimers
       646E  _updateTimers
       6470  _initTaskTimers
       64A2  _hasAlteraProgStart
       64A5  _sendUpgradeWait
       64C1  upgrade.c:isCompatibleProduct
       64D9  _startUpgrade
       6567  _upgradePage
       65DD  _verifyUpgrade
       6630  _rebootApp
       6652  _wdgEnable
       665A  _asMain
       665D  _asInit
       66D6  _asProgramStart
       66F7  _asProgramDone
       6748  _asProg
       6897  _asIsEraseComplete
       68BE  _asBulkErase
       68F5  _asVerify
       69B2  _asProgramByteLsb
       69E8  _asProgramByteMsb
       6A00  _asReadByteLsb
       6A43  _asReadByteMsb
       6A55  _asLsbToMsb
       6A7E  _atmelReadPin
       6AC2  _atmelWrite
       6AE0  _atmelIOPortInit
       6B8C  __cprint
       7090  _strcmp
       709D  _strlen
       70A9  push_arg4
       70AB  push_arg2
       70AE  asr16
       70B5  asr32
       70C1  mod16s
       70C5  div16s
       70DF  mod16u
       70E1  div16u
       70E2  xdiv16u
       70FB  div32u
       70FD  mod32u
       7101  div32s
       7103  mod32s
       712F  long_div_prolog
       7142  long_div_epilog
       7152  tst_R16_R19
       7157  tst_R24_R27
       715C  neg_R24_R27
       7165  mod8u
       7167  div8u
       7168  xdiv8u
       717D  elpm32
       7191  empy16s
       71A1  empy32s
       71A1  empy32u
       71D5  pop_xgset003C
       71DA  pop_xgset00FC
       71E1  pop_xgset30FC
       71EA  pop_xgsetF0FC
       71F5  push_xgsetF0FC
       71F7  push_xgset30FC
       71F9  push_xgset00FC
       71FB  push_xgset003C
       7200  push_xgset300C
       7205  pop_xgset300C
       720A  push_xgsetF000
       720F  pop_xgsetF000
       7214  push_xgsetF00C
       721B  pop_xgsetF00C
       7222  push_xgset303C
       7229  pop_xgset303C
       7230  push_xgsetF03C
       7239  pop_xgsetF03C
       7242  xicall
       724B  xicallx
       7254  neg32
       725D  long_prolog
       726B  long_epilog
       7276  tstzero1
       727C  tstzero2
       7282  lpm32
       7296  lsl16
       729D  lsl32
       72A9  lsl8
       72AF  lsr16
       72B6  lsr32
       72C2  lsr8
       72C8  mpy16s
       72DC  asgncblk
       72F5  fpsub
       72F7  fpadd
       72F8  fpadd_alt
       735D  fpadd1
       7367  fpadd2
       7372  fpsub1
       737C  uint2fp
       737E  int2fp
       7387  ulong2fp
       7389  long2fp
       739C  fpdiv1
       73A5  fpdiv2
       73AF  fpdiv1x
       73BB  fpdiv2x
       744C  fpmul
       7493  fpmul1
       749D  unpacks
       74A5  tstR16_R19
       74AD  unpacku
       74C2  normalize_and_pack
       74F0  pack
       74FA  fpneg
       7501  fpneg2
       7507  saveR8toR25
       7516  restoreR8toR25
       7525  fpcmp
       7532  fpcmp1
       753D  fpcmp2
       7549  _cmemcpyx
       7555  _cstrcat
       7563  _cstrcmp
       7572  _cstrcpy
       757C  _cstrlen
       7589  _cstrncpy
       759D  _cprintf
       75BC  __csdepi
       75C6  _csprintf
       75F1  _atoi
       7648  _ftoa
       780E  _itoa
       7895  _ltoa
       7969  _ultoa
       79EC  _utoa
       7A45  _isdigit
       7A53  _islower
       7A61  _isprint
       7A6F  _isspace
       7A7D  _toupper
       7A94  __FormatFP_1
       7FE3  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   01DD =    477. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  __data_start
       0100  apptask.c:loopAfterReset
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
       012D  _helpDtsInputAudio
       0135  _helpDtsSetDefaultAudio
       013D  _helpDolbyDialnorm
       0141  leds.c:ledReg1
       0142  leds.c:ledReg2
       0143  _outport
       0151  _inport
       015F  _portdir
       016D  settings.c:dashboardEnabled
       016E  settings.c:dipsEnabled
       016F  settings.c:dipSwitch
       0170  settings.c:dipSwitch2
       0171  settings.c:audioGroups
       0172  settings.c:muxAes1
       0174  settings.c:muxAes2
       0176  settings.c:muxAes3
       0178  settings.c:muxAes4
       017A  settings.c:muxAes5
       017C  settings.c:muxAes6
       017E  settings.c:muxAes7
       0180  settings.c:muxAes8
       0182  settings.c:muxAes1User
       0184  settings.c:muxAes2User
       0186  settings.c:muxAes3User
       0188  settings.c:muxAes4User
       018A  settings.c:muxAes5User
       018C  settings.c:muxAes6User
       018E  settings.c:muxAes7User
       0190  settings.c:muxAes8User
       0192  settings.c:defaultRoutingButton
       0193  settings.c:dboardDefaultInputs
       0194  settings.c:dboardIn1
       0196  settings.c:dboardIn2
       0198  settings.c:dboardIn3
       019A  settings.c:dboardIn4
       019C  settings.c:dboardIn1User
       019E  settings.c:dboardIn2User
       01A0  settings.c:dboardIn3User
       01A2  settings.c:dboardIn4User
       01A4  settings.c:dolbySelector
       01A5  settings.c:dialnormSetting
       01A6  sigstat.c:sdiFormat
       01A8  sigstat.c:sdiStandard
       01AA  sigstat.c:embAudioFormat
       01AE  sigstat.c:embAudioGroups
       01AF  sigstat.c:extAudioFormat
       01B0  sigstat.c:extAudioPairs
       01B1  sigstat.c:dolbyStatus
       01B3  _osTaskList
       01C2  _osTimers
       01D0  extobjcomm.c:objects
       01D2  extobjcomm.c:numObjects
       01D4  logman.c:logvals
       01D6  logman.c:numLogVals
       01D8  logman.c:currentAdd
       01D9  logman.c:logTaskId
       01DA  menucomm.c:menuGroups
       01DC  menucomm.c:numGroups
       01DD  parman.c:params
       01DF  parman.c:numParams
       01E1  parman.c:editPermission
       01E2  parman.c:numListeners
       01E3  parman.c:tagChanged
       01E4  parman.c:ticksSinceChange
       01E5  parman.c:savingNow
       01E6  parman.c:currBank
       01E7  parman.c:saveBank
       01E8  parman.c:bankSeq
       01EA  parman.c:saveIndex
       01EC  parman.c:saveOffset
       01EE  parman.c:saveCrc
       01F0  parman.c:isEditPermitted
       01F2  parman.c:tick
       01F3  snmpmap.c:mibOids
       01F5  snmpmap.c:mibCount
       01F7  snmpmap.c:trapOids
       01F9  snmpmap.c:trapCount
       01FB  statmon.c:params
       01FD  statmon.c:numPars
       01FE  statmon.c:broadcastParams
       0200  statmon.c:numBroadcastPars
       0201  statmon.c:tick
       0203  statmon.c:broadcastTick
       0205  candrv.c:rxrp
       0206  candrv.c:rxwp
       0207  candrv.c:txrp
       0208  candrv.c:txwp
       0209  candrv.c:rxAddr
       020D  candrv.c:txmob
       020E  candrv.c:txState
       020F  candrv.c:rxHandler
       0211  candrv.c:canTaskID
       0212  candrv.c:ackErrSinceTx
       0213  clock.c:subsec
       0215  clock.c:tickCount
       0217  clock.c:sectick
       0218  clock.c:tickFunc
       021A  clock.c:prevTick
       021C  command.c:menu
       021E  command.c:menuSize
       021F  command.c:uploadHandler
       0221  eeprom.c:asyncSource
       0223  eeprom.c:asyncDest
       0225  eeprom.c:asyncCount
       0227  errlog.c:verbosity
       0228  errlog.c:vlabel
       0230  gearos.c:taskmax
       0231  gearos.c:tasks
       0233  gearos.c:idletask
       0235  ogp.c:sender
       0237  ogp.c:localAddr
       0238  product.c:supplierName
       023A  product.c:productType
       023C  product.c:cardDescriptor
       023E  product.c:mibBaseOid
       0240  product.c:upgradesAllowed
       0241  product.c:ptabOk
       0242  putchar.c:count
       0243  rxmsgproc.c:dispatchTable
       0245  rxmsgproc.c:numHandlers
       0246  rxmsgproc.c:msgCount
       0247  timers.c:numTimers
       0248  timers.c:taskTimers
       024A  upgrade.c:alteraProgStart
       024B  upgrade.c:alteraProgComplete
       024C  upgrade.c:alteraEraseStart
       024D  upgrade.c:alteraEraseComplete
       024E  upgrade.c:alteraProgReady
       024F  upgrade.c:pageVerified
       0250  upgrade.c:alteraProgVerified
       02DD  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   02DD   09F8 =   2552. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       02DD  __bss_start
       02DD  logman.c:replyList
       02F1  parman.c:saveBuffer
       03F1  parman.c:broadcastHandler
       03F3  parman.c:listeners
       03FB  candrv.c:rxMessage
       0725  candrv.c:canErrors
       0737  candrv.c:txbuff
       0A77  candrv.c:rxbuff
       0C4B  product.c:ptabHeader
       0C5B  putchar.c:msgbuf
       0CD5  __bss_end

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

