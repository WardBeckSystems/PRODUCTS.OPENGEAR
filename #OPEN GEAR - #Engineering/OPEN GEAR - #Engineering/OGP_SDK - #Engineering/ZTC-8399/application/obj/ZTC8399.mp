NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                        func_lit   0094   0260 =    608. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0094  __func_lit_start
       02F4  __func_lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             lit   02F4   30B4 =  12468. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       02F4  __lit_start
       02F4  _menu
       0594  _bnc10
       059E  _bncAud
       06A8  _ASCII_NUM
       06EE  _ASCII_CAP1
       075E  _ASCII_CAP2
       07D4  _clockpins
       07D8  _datapins
       08AB  _padNumber
       08E3  _testmenu
       0923  testparams.c:productStringParam
       092C  _productViewParam
       093A  testparams.c:supplierStringParam
       0943  _supplierViewParam
       0951  _fracVals
       095D  _fracRange
       0963  _extVals
       0973  _extRange
       0979  _fracFloatParam
       0983  _fracParam
       0991  testparams.c:resetValues
       0995  testparams.c:resetChoice
       099B  testparams.c:resetFracIntParam
       09A3  _resetFracParam
       09B1  testparams.c:cardNames
       09B9  testparams.c:cardChoice
       09BF  _cardNameStringParam
       09C8  _cardNameParam
       09D6  _powerStringParam
       09DF  _powerWatts
       09ED  _loadCurrentIntParam
       09F5  _loadCurrent
       0A03  _logicCurrentIntParam
       0A0B  _logicCurrent
       0A19  _tempSensor1IntParam
       0A21  _tempSensor1
       0A2F  _tempSensor2IntParam
       0A37  _tempSensor2
       0A45  _tempSensor3IntParam
       0A4D  _tempSensor3
       0A5B  _tempSensor4IntParam
       0A63  _tempSensor4
       0A71  _refValues
       0A7D  _refChoice
       0A83  _refStatus1IntParam
       0A8B  _refStatus1
       0A99  _refStatus2IntParam
       0AA1  _refStatus2
       0AAF  _bootCountIntParam
       0AB7  _bootCountParam
       0AC5  testparams.c:outputValues
       0B65  testparams.c:outputChoice
       0B6B  testparams.c:extOutputChoice
       0B71  _outputChoiceObj
       0B79  testparams.c:contentValues
       0C19  testparams.c:contentChoice
       0C1F  testparams.c:extContentChoice
       0C25  _contentChoiceObj
       0C2D  testparams.c:outputChanIntParam
       0C35  _outputChanParam
       0C43  testparams.c:outputChanIntParamExt
       0C4B  _outputChanParamExt
       0C59  testparams.c:horzTabStringParam
       0C62  _horzTabParam
       0C70  testparams.c:vertTabStringParam
       0C79  _vertTabParam
       0C87  _vertTabUpdateParam
       0C95  testparams.c:radioTabStringParam
       0C9E  _radioTabParam
       0CAC  testparams.c:sep1StringParam
       0CB5  _separatorParam1
       0CC3  testparams.c:sep2StringParam
       0CCC  _separatorParam2
       0CDA  testparams.c:sep3StringParam
       0CE3  _separatorParam3
       0CF1  testparams.c:sep4StringParam
       0CFA  _separatorParam4
       0D08  testparams.c:sep5StringParam
       0D11  _separatorParam5
       0D1F  testparams.c:sep6StringParam
       0D28  _separatorParam6
       0D36  testparams.c:simpsonValues
       0D46  testparams.c:simpsonChoice
       0D4C  testparams.c:simpsonValuesExt
       0D58  testparams.c:simpsonChoiceExt
       0D5E  testparams.c:simpsonIntParam
       0D66  _simpsonParam
       0D74  _simpsonParamRO
       0D82  testparams.c:hRadioIntParam
       0D8A  _hRadioParam
       0D98  testparams.c:vRadioIntParam
       0DA0  _vRadioParam
       0DAE  testparams.c:vRadioIntParamExt
       0DB6  _vRadioParamExt
       0DC4  testparams.c:yesNoValues
       0DCC  testparams.c:yesNoChoice
       0DD2  testparams.c:onOffValues
       0DDA  testparams.c:onOffChoice
       0DE0  testparams.c:toggleIntParam
       0DE8  _toggleParam
       0DF6  testparams.c:toggleViewIntParam
       0DFE  _toggleViewParam
       0E0C  testparams.c:checkBoxIntParam
       0E14  _checkBoxParam
       0E22  testparams.c:checkViewIntParam
       0E2A  _checkViewParam
       0E38  testparams.c:channelValues
       0E48  testparams.c:channelChoice
       0E4E  _chanNameIntArray
       0E59  testparams.c:horzHeaderParamName
       0E60  _horzHeaderParam
       0E6E  _vertHeaderParam
       0E7C  _vertHeaderUpdateParam
       0E8A  _radioHeaderParam
       0E98  _radioHeaderParamAlt
       0EA6  testparams.c:sourceValue_0
       0EB2  testparams.c:sourceValue_2
       0EBE  testparams.c:sourceValue_4
       0ECA  testparams.c:sourceValue_6
       0ED6  _sourceValues
       0EF6  _sourceChoice
       0EFC  _sourceIntArray
       0F07  _sourceParam
       0F15  _sourceParamRO
       0F23  _chanNameStrArray
       0F2E  _chanNameStrParam
       0F3C  testparams.c:chanVerNames
       0F44  testparams.c:chanVerChoices
       0F4A  _chanNameVerStrArray
       0F55  _chanNameStrVerParam
       0F63  _chanNameStrVerHiddenParam
       0F71  testparams.c:invertIntArray
       0F7C  _invertParam
       0F8A  _invertParamRO
       0F98  _delayVals
       0F9E  _delayRange
       0FA4  testparams.c:delayIntArray
       0FAF  _delayParam
       0FBD  _delayParamRO
       0FCB  _gainVals
       0FD3  _gainRange
       0FD9  _gainRangeExt
       0FDF  _gainRangeObj
       0FE7  testparams.c:gainIntArray
       0FF2  _gainParam
       1000  _destValues
       1008  _destChoice
       100E  testparams.c:destIntArray
       1019  _destParam
       1027  _srcValues
       1047  _srcChoice
       104D  _radioSrcIntArray
       1058  _radioSrcParam
       1066  _radioSrcParamAlt
       1074  testparams.c:hideValues
       1078  testparams.c:hideChoice
       107E  testparams.c:hideIntParam
       1086  _hideParam
       1094  _loginStringParam
       109D  _loginParam
       10AB  _featureStringParam
       10B4  _featureParam
       10C2  testparams.c:floatHeaderStringParam
       10CB  _floatHeaderParam
       10D9  testparams.c:intHeaderStringParam
       10E2  _intHeaderParam
       10F0  testparams.c:ipHeaderStringParam
       10F9  _ipHeaderParam
       1107  _floatHorzFloatParam
       1111  _floatHorzParam
       111F  _floatHorzFloatParamExt
       1129  _floatHorzParamExt
       1137  _floatVertFloatParam
       1141  _floatVertParam
       114F  _floatVertParamAlt
       115D  _floatSpinFloatParam
       1167  _floatSpinParam
       1175  _floatTextFloatParam
       117F  _floatTextParam
       118D  _intHorzIntParam
       1195  _intHorzParam
       11A3  _intVertIntParam
       11AB  _intVertParam
       11B9  _intVertParamAlt
       11C7  _intSpinIntParam
       11CF  _intSpinParam
       11DD  _intTextIntParam
       11E5  _intTextParam
       11F3  _ipAddressIntParam
       11FD  _ipAddressParam
       120B  _ipAddressRanges
       1217  _ipAddressRangeConst
       121D  _ipAddressIntArray
       122A  _ipAddressArrayParam
       1238  _transValues
       1240  _transChoice
       1246  _transSelectIntArray
       1251  _transSelectParam
       125F  testparams.c:transViewStringParam
       1268  _transViewParam
       1276  testparams.c:menuValues
       1286  testparams.c:menuChoice
       128C  testparams.c:menuSelectIntParam
       1294  _menuSelectParam
       12A2  _paramValues
       12B2  _paramChoice
       12B8  _paramSelectIntParam
       12C0  _paramSelectParam
       12CE  _labValues
       12DE  _labChoice
       12E4  _a1Values
       12F4  _a1Choice
       12FA  _a2Values
       130A  _a2Choice
       1310  _a3Values
       1320  _a3Choice
       1326  _labIntArray
       1331  _hlabHeaderParam
       133F  _vlabHeaderParam
       134D  _a1IntArray
       1358  _a1ArrayParam
       1366  _a2IntArray
       1371  _a2ArrayParam
       137F  _a3IntArray
       138A  _a3ArrayParam
       1398  testparams.c:tabhStringParam
       13A1  _tabhParam
       13AF  testparams.c:tabvStringParam
       13B8  _tabvParam
       13C6  _floatProgFloatParam
       13D0  _floatProgParam
       13DE  _intProgIntParam
       13E6  _intProgParam
       13F4  testparams.c:iconSourceStringParam
       13FD  _iconSourceParam
       140B  testparams.c:iconStringParam
       1414  _iconParam
       1422  testparams.c:richSourceStringParam
       142B  _richSourceParam
       1439  testparams.c:textAreaSourceStringParam
       1442  _textAreaSourceParam
       1450  testparams.c:richStringParam
       1459  _richParam
       1467  testparams.c:urlStringParam
       1470  _urlParam
       147E  _doorValues
       1486  testparams.c:doorTable
       148C  _fanDoorIntParam
       1494  _fanDoorParam
       14A2  _mainSWDownloadObj
       14AA  _oidFileValues
       14AE  testparams.c:oidFileTable
       14B4  _fileDownloadIntParam
       14BC  _fileDownloadParam
       14CA  _setDelayVals
       14D0  _setDelayRange
       14D6  _dataSafeSetDelayIntParam
       14DE  _dataSafeSetDelayParam
       14EC  _dataSafeSetStartIntParam
       14F4  _dataSafeSetStartParam
       1502  _dataSafeSetStopIntParam
       150A  _dataSafeSetStopParam
       1518  testparams.c:dataSafeSwVerStringParam
       1521  _dataSafeSwVerParam
       152F  _psbTestIntParam
       1537  _psbTestParam
       1F52  _greenLed
       1F54  _redLed
       1F78  _alarmValues
       1F80  ztcalarm.c:alarmChoice
       1F86  _hwAlarmValues
       1F9E  ztcalarm.c:hwAlarmChoice
       1FA4  _hw1IntParam
       1FAC  _hws1Param
       1FBA  _hwenIntParam
       1FC2  _hwenParam
       1FD0  _hwAlarms
       1FE0  ztcalarm.c:hwAlarmTable
       1FE6  _hwAlarmIntParam
       1FEE  _hwAlarmParam
       1FFC  _sig1IntParam
       2004  _sig1Param
       2012  _sigenIntParam
       201A  _sigenParam
       2028  ztcalarm.c:sigAlarms_1
       2041  _sigAlarms
       204D  ztcalarm.c:sigAlarmTable
       2053  _sigAlarmIntParam
       205B  _sigAlarmParam
       2128  _productOids
       2136  _hardwareOids
       214C  _testOids
       2160  _statusMenu
       2175  ztcmenus.c:setupOids
       2189  ztcmenus.c:setupAdvOids
       21A7  ztcmenus.c:alarmOids
       21B7  ztcmenus.c:stringOids
       21DD  ztcmenus.c:choiceOids
       21F3  ztcmenus.c:numericOids
       2213  ztcmenus.c:arrayOids
       225B  ztcmenus.c:progressOids
       2263  ztcmenus.c:richTextOids
       2267  _configMenu
       229F  _configMenuAdv
       22D7  ztcmenus.c:basicMenu
       22E1  ztcmenus.c:advancedMenu
       23EB  _snmpOids
       241B  _snmpTraps
       248D  _mfcParams
       2561  _mfcParamsRO
       2621  _mfcParamsAlt
       26E1  _mfcParamsExt
       27A1  _ztcObjects
       27B4  ztcstatus.c:ztcmon
       27F0  ztcOgpMsgHandler.c:mon_lengths
       2808  ztcOgpMsgHandler.c:year_lengths
       2866  _msgHandlers
       2958  _productStringParam
       2961  _productParam
       296F  _supplierStringParam
       2978  _supplierParam
       2986  _sernumStringParam
       298F  _sernumParam
       299D  _boardStringParam
       29A6  _boardRevParam
       29B4  _optionCardIntParam
       29BC  _optionCardParam
       29CA  _rearModuleStringParam
       29D3  _rearModuleParam
       29E1  _softwareStringParam
       29EA  _softwareParam
       29F8  _currentIntParam
       2A00  _currentParam
       2A0E  _voltageIntParam
       2A16  _voltageParam
       2A24  _ramIntParam
       2A2C  _ramParam
       2A3A  _headroomIntParam
       2A42  _headroomParam
       2A50  _eebankIntParam
       2A58  _eebankParam
       2A66  _lockValues
       2A6E  _lockChoice
       2A74  _lockIntParam
       2A7C  _cardLockParam
       2A8A  _verbValues
       2A9A  _verbChoice
       2AA0  _verbIntParam
       2AA8  _verbosityParam
       2BA8  _alarmTableType
       2BB9  _extIntConstraintType
       2BC7  _floatParamType
       2BE0  _floatRangeType
       2BFA  _intArrayType
       2C11  _intChoiceType
       2C27  _intConstraintObjectType
       2C2B  _intParamType
       2C42  _intRangeType
       2C50  _int32ArrayType
       2C67  _int32ParamType
       2C80  _stringChoiceType
       2C85  _stringParamType
       2C99  _stringArrayType
       2CB3  _intRangeStepType
       2CC1  _int32RangeStepType
       2CD0  _floatRangeStepType
       2CE1  _partitions
       2D01  _fileDownloadObjectType
       2D92  _crcTable
       31FF  __ctype
       33A8  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   33A8   0208 =    520. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       33A8  __idata_start
       35B0  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   35B0   EC3A =  60474. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       1AD8  __start
       1AD8  __text_start
       1AF8  _exit
       1AF9  _initPorts
       1B03  _main
       1B40  _showSlotAndCurrent
       1BD5  _showRawAdc
       1C02  _showAvgPower
       1C73  _showSlotID
       1C88  _printAdcReport
       1CC5  _bmioTestAll
       1CEE  bmiotest.c:cycleLeds
       1D1F  _bmioCycleBncs
       1D29  _bmioCycleBncAndAudio
       1D33  _bmioAllOff
       1D36  _doS2P
       1D53  _showText
       1D6E  _showTemp
       1D7A  _setLed
       1DEC  _getSetDelay
       1DFD  _setDelay
       1E2D  _InitDisplay
       1E3A  _SendDisplayByte
       1E60  _WriteCharacter
       1EE3  _WaitFor
       1EF6  _UpdateDisplay
       1F08  _clearDisplay
       1F19  _writeDisplay
       1F38  _cwriteDisplay
       1F57  _ScrollString
       1FB4  _WriteDisplayNumber
       1FC5  _getFrac
       1FCE  _setFrac
       1FDE  _getCardName
       1FEA  _setCardName
       1FF5  _lm86Open
       202B  _lm86Close
       2055  _lm86SendByte
       207F  _lm86ReadByte
       20AE  _lm86SendCommand
       20BC  _lm86ReadTemp
       20CB  paramtest.c:parseOid
       20E9  _showParam
       211C  _incParam
       214E  _getParam
       21B0  _setParam
       2232  _showOsdMenu
       2248  _readRotarySwitch
       2252  _s2pInit
       2259  _s2pWrite
       2288  _s2pClear
       2298  _s2pWriteBit
       22C2  _setReport
       22EC  _runStatusTest
       22F4  _stopStatusTest
       22F8  _reportCurrentConsumption
       2326  _sendStatusReport
       2336  _sendErrorReport
       2356  _runErrorTest
       236A  _stopErrorTest
       2370  temptest.c:displayTemperature
       2392  temptest.c:showTemperature
       23A3  _cycleTemperature
       23B8  temptest.c:findMaxTemperature
       23D4  _showMaxTemperature
       23FD  _showTemperature1
       2400  _showTemperature2
       2403  _showTemperature3
       2406  _showTemperature4
       2409  _printTemperatureReport
       2433  _doNothing
       2436  _doTestFunction
       2471  _setFracVal
       2483  _setElevation
       2495  _resetFrac
       24A3  _getPowerWatts
       24CB  _getTemperature1
       24D0  _getTemperature2
       24D5  _getTemperature3
       24DA  _getTemperature4
       24DF  testparams.c:getBootCount
       24E4  testparams.c:setBootCount
       24E9  _incrementBootCount
       24F7  testparams.c:getOutputChan
       24FC  testparams.c:setOutputChan
       2501  testparams.c:getVertTabName
       2517  testparams.c:setVertTabName
       252C  testparams.c:getSimpson
       2531  testparams.c:setSimpson
       2536  testparams.c:getHRadio
       253B  testparams.c:setHRadio
       2540  testparams.c:getVRadio
       2545  testparams.c:setVRadio
       254A  _trimRadio
       2558  testparams.c:getToggler
       255D  testparams.c:setToggler
       256F  testparams.c:getChecker
       2574  testparams.c:setChecker
       2586  testparams.c:getChannelName
       258E  testparams.c:setChannelName
       25A6  testparams.c:getSourceVal
       25B0  testparams.c:setSourceVal
       25BA  testparams.c:getChanNameStr
       25CF  testparams.c:setChanNameStr
       25E9  testparams.c:getInverted
       25F3  testparams.c:setInverted
       25FD  testparams.c:getDelayMillis
       2607  testparams.c:setDelayMillis
       2611  testparams.c:getGainDB
       261B  testparams.c:setGainDB
       2625  testparams.c:getDestination
       262F  testparams.c:setDestination
       2639  testparams.c:getSrcVal
       2643  testparams.c:setSrcVal
       264D  testparams.c:setExtraHidden
       265A  _checkExtraPassword
       2677  _getFeatureName
       268D  testparams.c:xgetCardName
       2699  testparams.c:xsetCardName
       26A4  testparams.c:getAzimuth
       26AD  testparams.c:setAzimuth
       26BD  _trimAzimuth
       26CD  testparams.c:getDensity
       26DA  testparams.c:setDensity
       26EA  testparams.c:getMass
       26F3  testparams.c:setMass
       2703  testparams.c:getVgain
       2708  testparams.c:setVgain
       270D  testparams.c:getChGain
       2712  testparams.c:setChGain
       2720  testparams.c:getCbGain
       2725  testparams.c:setCbGain
       272A  testparams.c:getOffset
       272F  testparams.c:setOffset
       2734  testparams.c:getIpAddress
       273D  testparams.c:setIpAddress
       274D  testparams.c:getOneIpAddress
       275B  testparams.c:setOneIpAddress
       2774  testparams.c:setTransSelect
       2782  testparams.c:getTransVal
       2785  testparams.c:setTransVal
       2791  testparams.c:getTransView
       27AD  testparams.c:getParamSelect
       27B1  testparams.c:setParamSelect
       2856  testparams.c:setIconText
       286E  testparams.c:getIconText
       287A  testparams.c:setRichText
       2892  testparams.c:getRichText
       289E  testparams.c:setTextArea
       28B6  testparams.c:getTextArea
       28C2  _getUploadUrl
       28DE  testparams.c:getFanDoorState
       28E3  _setFanDoorState
       28F8  testparams.c:getFileDownloadOid
       28FD  _setFileDownloadOid
       2909  _getDataSafeSetDelay
       290E  _setDataSafeSetDelay
       2913  _dataSafeSetStart
       2923  _dataSafeSetStop
       2933  testparams.c:getDataSafeSwVer
       293F  testparams.c:setDataSafeSwVer
       2953  vsync.c:updateVtick
       2996  _vsync1_isr
       29D5  _vsync2_isr
       2A14  _syncInit
       2A55  vsync.c:syncTestChannel
       2AB8  _syncTest
       2ABD  vsync.c:getRefName
       2AD6  _getRef1Type
       2ADA  _getRef2Type
       2ADE  _printSyncReport
       2AF1  _setHW1
       2AF4  _getHW1
       2AF8  _setHWen
       2AFB  _getHWen
       2AFF  _getHWAlarm
       2B1B  _setSig1
       2B1E  _getSig1
       2B22  _setSigen
       2B25  _getSigen
       2B29  _getSigAlarm
       2B38  _getLoadCurrent
       2B4C  _getLogicCurrent
       2B60  _getPowerConsumption
       2B6D  _getSupplyVoltage
       2B70  _getCardCurrent
       2B7B  _getRearModuleId
       2B96  _getMenuSelect
       2B9A  ztcmenus.c:getExtraState
       2B9D  ztcmenus.c:getChoiceState
       2BA0  ztcmenus.c:getArrayState
       2BA3  _isExtraEnabled
       2BAD  _setExtraEnabled
       2BCF  _setMenuSelect
       2C7A  _initMenus
       2C80  _initZtcMib
       2C91  _selectParamTable
       2CBE  _initParams
       2CD3  _getSoftwareRevString
       2CEF  _initZtcMonitor
       2CF5  _initZtcTasks
       2D04  _rxParamReport
       2D4E  ztcOgpMsgHandler.c:printLongSecs
       2E71  _rxOgpTime
       2E9F  _InitPsbTest
       2EA3  _readPsbStatus
       2EA8  _setupCan
       2EC8  _initExtObjTable
       2ED1  extobjcomm.c:getObjectByOid
       2F01  extobjcomm.c:sendExternalObj
       2F55  _rxGetExternalObj
       2F9C  _initMenuComm
       2FA3  _rxGetMenuSetName
       3010  _rxGetMenuCount
       305A  _rxGetMenuName
       30E2  _rxGetMenuOids
       318B  _rxGetMenuState
       31FD  _sendMenuChangeTrap
       3218  _initOsdMenu
       321F  _reportToOsd
       3220  _displayOsdMenu
       3274  _displayOsdMenus
       3280  parcomm.c:sendParamValue
       32B3  parcomm.c:sendArrayElement
       32F8  _rxGetNumParams
       331E  _rxGetParamOids
       33B9  _rxGetDescriptor
       3417  _rxGetParamName
       3482  _rxGetParam
       34C1  _rxSetParam
       350A  _rxSetRelative
       3555  _rxGetArrayElement
       359D  _rxSetArrayElement
       35FC  _reportToCan
       360B  _reportToBroadcast
       361A  _sendParamChangeTrap
       3637  _initParamManager
       364A  _swapParams
       3653  _setEditPermission
       365E  _getEditPermission
       3662  parman.c:checkPermission
       36A1  _setPermissionChecker
       36B0  _isParamEditable
       36D3  _isSavePending
       36E1  _getEEbank
       36E6  _defaultParams
       3704  _defaultParamValue
       3715  _getNumParams
       371A  _getParams
       371F  _getParamByIndex
       3735  _getParamByOid
       3766  _getParamByTag
       3797  _addParamListener
       37AF  _setParamBroadcastHandler
       37B4  parman.c:notifyParamListeners
       37D4  _reportParamValue
       37E6  _reportParamChange
       37F7  _reportParamValueToBroadcast
       380F  _setParamValueAbs
       384C  _setParamElement
       388D  _setParamValueRel
       38C1  _setParamValueInt
       38E8  _displayParam
       3913  _displayParams
       3930  parman.c:getBankAddress
       393F  parman.c:getDataAddress
       3947  parman.c:eeReadUint
       3959  parman.c:readBankSequence
       3960  parman.c:readBankCrc
       3969  parman.c:readBankLength
       3972  parman.c:computeBankCrc
       39AA  parman.c:verifyBank
       39C3  parman.c:findLastValidBank
       39E3  parman.c:recordTagChange
       39ED  parman.c:createSaveRecord
       3A13  parman.c:computeDataCrc
       3A4E  parman.c:hasDataChanged
       3A91  parman.c:saveParam
       3AE1  parman.c:startSaving
       3B0C  parman.c:finishSaving
       3B5F  parman.c:loadFromBank
       3BC5  parman.c:loadParams
       3BDA  _eeSaveTask
       3C1A  _initSnmpMap
       3C46  snmpmap.c:useUnused
       3C47  _rxGetMibBaseOid
       3C7B  snmpmap.c:findNamedOid
       3C98  snmpmap.c:rxGetSnmpOid
       3D1C  _rxGetMibObject
       3D3D  _rxGetTrapObject
       3D5E  _initStatusMonitor
       3D6B  _initStatusBroadcast
       3D78  _reportStatus
       3DBA  _reportStatusToBroadcast
       3DFC  _getBoardInfo
       3E1F  alarmtable.c:isAlarmSettingValid
       3E22  alarmtable.c:adjustAlarmSetting
       3E2A  alarmtable.c:writeAlarmsToString
       3E8E  alarmtable.c:encodeAlarmTable
       3EFB  alarmtable.c:encodeAlarmTablePart
       3F17  extintconst.c:isValueValid
       3F3A  extintconst.c:adjustValue
       3F65  extintconst.c:writeValueToString
       3F95  extintconst.c:encodeConstraint
       3FAB  extintconst.c:encodePart
       3FC9  _writeExternalObj
       3FF9  floatparam.c:getFloatParamValue
       4012  floatparam.c:getFloatParamValueString
       4056  floatparam.c:setFloatParam
       4072  floatparam.c:setFloatParamValue
       40A5  floatparam.c:nudgeFloatParam
       4100  floatparam.c:defaultFloatParam
       4110  floatparam.c:encodeFloatParam
       4134  floatparam.c:readFloatParamValue
       4154  floatparam.c:writeFloatParamValue
       416E  floatparam.c:setFloatParamRelative
       4180  floatparam.c:setFloatParamToDefault
       418B  floatparam.c:getFloatParamToString
       419D  floatparam.c:getFloatParamSize
       419F  floatrange.c:isValidForFloatRange
       41CE  floatrange.c:adjustFloatInRange
       4227  floatrange.c:writeFloatToString
       4310  floatrange.c:encodeFloatRange
       4349  intarray.c:getIntArrayIndex
       436E  intarray.c:getIntArrayElement
       4388  intarray.c:getIntArrayElementString
       43B8  intarray.c:setIntArrayElement
       43EC  intarray.c:nudgeIntArrayElement
       442B  intarray.c:defaultIntArray
       444D  intarray.c:encodeIntArray
       4471  intarray.c:readIntArrayFromBuffer
       44A8  intarray.c:writeIntArrayToBuffer
       44C9  intarray.c:readIntArrayElement
       44EA  intarray.c:writeIntArrayElement
       4505  intarray.c:setIntArrayRelative
       4519  intarray.c:setIntArrayToDefault
       4524  intarray.c:getIntArrayToString
       4538  intarray.c:getIntArraySize
       4545  intchoice.c:findIndexOf
       4564  intchoice.c:isValidForIntChoice
       4584  intchoice.c:adjustIntForChoice
       45C0  intchoice.c:writeChoiceToString
       45F6  intchoice.c:encodeIntChoice
       4655  intchoice.c:encodeIntChoicePart
       46E7  intconstobj.c:writeIntConstraintPart
       4737  intparam.c:getIntParamValue
       4750  intparam.c:getIntParamValueString
       477D  intparam.c:setIntParam
       4793  intparam.c:setIntParamValue
       47B5  intparam.c:nudgeIntParam
       47F0  intparam.c:defaultIntParam
       47FB  intparam.c:encodeIntParam
       481F  intparam.c:readIntParamValue
       4834  intparam.c:writeIntParamValue
       4844  intparam.c:setIntParamRelative
       4850  intparam.c:setIntParamToDefault
       485B  intparam.c:getIntParamToString
       4867  intparam.c:getIntParamSize
       4869  intrange.c:isValidForIntRange
       4885  intrange.c:adjustIntInRange
       48D1  intrange.c:writeIntToString
       48E5  intrange.c:encodeIntRange
       4917  intrange.c:encodeIntRangePart
       493C  int32array.c:getInt32ArrayIndex
       4961  int32array.c:getInt32ArrayElement
       497B  int32array.c:getInt32ArrayElementString
       49BA  int32array.c:setInt32ArrayElement
       49FA  int32array.c:nudgeInt32ArrayElement
       4A59  int32array.c:defaultInt32Array
       4A87  int32array.c:encodeInt32Array
       4AAB  int32array.c:readInt32ArrayFromBuffer
       4AF0  int32array.c:writeInt32ArrayToBuffer
       4B1F  int32array.c:readInt32ArrayElement
       4B49  int32array.c:writeInt32ArrayElement
       4B6F  int32array.c:setInt32ArrayRelative
       4B8C  int32array.c:setInt32ArrayToDefault
       4B97  int32array.c:getInt32ArrayToString
       4BAB  int32array.c:getInt32ArraySize
       4BB9  int32param.c:getInt32ParamValue
       4BD2  int32param.c:getInt32ParamValueString
       4C0B  int32param.c:setInt32Param
       4C27  int32param.c:setInt32ParamValue
       4C5A  int32param.c:nudgeInt32Param
       4CB1  int32param.c:defaultInt32Param
       4CC1  int32param.c:encodeInt32Param
       4CE5  int32param.c:readInt32ParamValue
       4D05  int32param.c:writeInt32ParamValue
       4D1F  int32param.c:setInt32ParamRelative
       4D2B  int32param.c:setInt32ParamToDefault
       4D36  int32param.c:getInt32ParamToString
       4D42  int32param.c:getInt32ParamSize
       4D44  _getParamName
       4D51  _getParamString
       4D64  _readParamValue
       4D7B  _writeParamValue
       4D8E  _readParamElement
       4DB3  _writeParamElement
       4DD6  _setParamToDefault
       4DE7  _setParamRelative
       4DFA  _getParamSize
       4E0B  _getParamType
       4E17  _parAccessReadWrite
       4E19  _parAccessReadOnly
       4E1B  _writeParamDescriptor
       4E8B  stringchoice.c:isValidString
       4E9C  stringchoice.c:encodeStringChoice
       4EED  stringparam.c:getStringParamValue
       4F1F  stringparam.c:getStringParamValueString
       4F28  stringparam.c:setStringParam
       4F3E  stringparam.c:setStringParamValue
       4F60  stringparam.c:defaultStringParam
       4F7B  stringparam.c:encodeStringParam
       4F9F  stringparam.c:readStringParamValue
       4FAD  stringparam.c:writeStringParamValue
       4FBE  stringparam.c:setStringParamRelative
       4FBF  stringparam.c:setStringParamToDefault
       4FCA  stringparam.c:getStringParamToString
       4FD6  stringparam.c:getStringParamSize
       4FE2  stringarray.c:getStringArrayNumElements
       4FF4  stringarray.c:getMaxElementSize
       4FF9  stringarray.c:getStringArrayDefaultElementValue
       5030  stringarray.c:getStringArrayIndex
       5054  stringarray.c:getStringArrayElement
       507A  stringarray.c:getStringArrayElementString
       508D  stringarray.c:setStringArrayElement
       50C1  stringarray.c:defaultStringArray
       50F1  stringarray.c:encodeStringArray
       5115  stringarray.c:readStringArrayFromBuffer
       5181  stringarray.c:writeStringArrayToBuffer
       51BE  stringarray.c:readStringArrayElement
       51F2  stringarray.c:writeStringArrayElement
       521F  stringarray.c:setStringArrayRelative
       5220  stringarray.c:setStringArrayToDefault
       523A  stringarray.c:getStringArrayToString
       5259  stringarray.c:getStringArraySize
       5265  intrangestep.c:getStepsOf
       527B  intrangestep.c:getValueOf
       5292  intrangestep.c:getMaxStepsOf
       52AB  intrangestep.c:isValidForIntRange
       52D4  intrangestep.c:adjustIntAsValid
       5308  intrangestep.c:writeIntToString
       531C  intrangestep.c:encodeIntRange
       534E  intrangestep.c:encodeIntRangePart
       5373  int32rangestep.c:getStepsOf
       5398  int32rangestep.c:getValueOf
       53BD  int32rangestep.c:getMaxStepsOf
       53E4  int32rangestep.c:isValidForIntRange
       543D  int32rangestep.c:adjustIntAsValid
       5482  int32rangestep.c:writeIntToString
       549F  int32rangestep.c:encodeIntRange
       54D8  int32rangestep.c:encodeIntRangePart
       54FF  floatrangestep.c:getStepsOf
       552C  floatrangestep.c:getValueOf
       5551  floatrangestep.c:getMaxStepsOf
       557E  floatrangestep.c:isValidForFloatRange
       5604  floatrangestep.c:adjustFloatAsValid
       564B  floatrangestep.c:writeFloatToString
       5676  floatrangestep.c:encodeFloatRange
       56AF  filedownloadobj.c:getStartPageOf
       56E2  filedownloadobj.c:writeFileDownloadPart
       5896  _getAdcValue
       58B1  _getAdcBin
       58C2  _getAdcLetter
       58D3  _getSlotID
       58D8  _getRearModuleType
       58DB  _getOptionCardType
       58DE  _getBoardType
       58E1  _getBoardIssue
       58E4  _getBoardRevision
       58E7  _writeUint
       58F1  _readUint
       58F9  _writeUlong
       5910  _readUlong
       593B  _writeFloat
       594A  _readFloat
       595D  _initRearModule
       5966  _getRearModuleName
       59D6  _rxAvail
       59DF  _canInit
       5A4B  _setCanTaskID
       5A4E  candrv.c:enableRxMob
       5A7C  candrv.c:disableRxMob
       5A8F  _findRxAddress
       5AA3  _canAddRxAddress
       5ACC  _canRemoveRxAddress
       5AE4  _canClearErrors
       5B0B  _canErrorReport
       5B4E  _canClearBuffers
       5B5B  _canResetMob
       5B76  _canISR
       5CB0  _canTxSpace
       5CC8  _canSetRxHandler
       5CCD  candrv.c:getRxHandler
       5CD2  candrv.c:startTx
       5D22  _queueTx
       5D62  _canSend
       5E0C  _clearRxMessage
       5E15  _getEmptyRxMessage
       5E34  _getRxMessageOf
       5E59  _getRxMessageForAddr
       5E76  _clearOldRxMessages
       5E94  _receiveFrame
       5FC5  _canReceive
       6007  _flagUnusedArguments
       6009  _flagUnusedArgument
       600C  _clockInit
       6019  _timer_isr
       6034  clock.c:getSubsec
       603C  clock.c:resetSubsec
       6046  _updateClock
       6087  _setClock
       609C  _getSecond
       609F  _getClock
       60AF  _getUpTime
       60BC  _getTickCount
       60C4  _setTickHandler
       60C9  _getSystemTime
       612C  _getElapsedTime
       61AE  _initCliMenu
       61BC  _setUploadHandler
       61C1  _showCliMenu
       61F8  command.c:showError
       6207  _showPrompt
       620B  _processLine
       6279  _getMessageCrc
       62A2  _getByteCrc
       62B9  _eeprom_isr
       6306  eeprom.c:_eepromLimit
       631B  _isEepromReady
       6329  _startEepromWrite
       6359  _eepromReadByte
       6360  __eepromWriteByte
       6368  _eepromWriteByte
       6376  _eepromRead
       6393  _eepromWrite
       63B0  _eepromCompare
       63D9  _setLogVerbosity
       63E5  _getLogVerbosity
       63E9  _errlog
       641D  gearos.c:osIdleTask
       642A  gearos.c:osGetTask
       6456  _osInit
       647C  _osSetIdleTask
       6481  _osSignal
       6499  _osGetTaskID
       64BC  _osRun
       64C9  _headroomCounter
       64F8  _getHeadroom
       64FD  hexio.c:parseNibble
       650E  _parseByte
       6529  _parseHex
       6563  _showTime
       65B9  _setTime
       6667  _setVerbosity
       6684  _showADC
       66A6  _showInfo
       66EF  _showVersion
       671D  _displayMem
       676F  _pokeMem
       67AA  _showCanErr
       67C9  _setOgpLocalAddr
       67CE  _getOgpLocalAddr
       67D1  _isOgpLocalAddr
       67E0  _setOgpSender
       67E5  _ogpInit
       67EF  _ogpSendMessage
       680F  _ogpSendReply
       6826  _ogpSendErrorMessage
       683A  _ogpSendTrap
       6849  _ogpSendRestartTrap
       6852  _reboot
       6868  _readFlashBytes
       688E  _readFlashString
       68C3  _copyConstString
       68E8  _readSupplierName
       690F  _getSupplierName
       6928  _readHardwareType
       693D  _getHardwareType
       694E  _readProductType
       6973  _getProductType
       698C  _readSerialNumber
       69A1  _getSerialNumber
       69B8  _readMibBaseOid
       69CD  _getMibBaseOid
       69ED  _readProductName
       6A09  _getProductName
       6A22  _getCardDescriptor
       6A32  _isSupportedUpgrade
       6A45  _setBaseProductInfo
       6A88  putchar.c:ogpPutc
       6ACB  _putchar$device_specific$
       6AD4  _debugMsgHandler
       6AD5  _cmdMsgHandler
       6AF0  _initRxMsgProc
       6AFE  _getRxMessageCount
       6B01  _rxMsgProc
       6B50  _initStackCheck
       6B67  _runStackCheck
       6B90  _getStackMargin
       6BA5  _strtrim
       6BD9  _strparse
       6C51  _strequal
       6C64  timers.c:updateTaskTimers
       6C90  _resetTaskTimer
       6CAD  timers.c:updateOneShots
       6CE0  _updateTimers
       6CE3  _initTaskTimers
       6D15  _startOneShot
       6D46  _spinDelay
       6D55  _sendUpgradeWait
       6D71  upgrade.c:isCompatibleProduct
       6D89  _startUpgrade
       6DE4  _upgradePage
       6E00  _verifyUpgrade
       6E1C  _rebootApp
       6E3E  _wdgDisable
       6E45  _wdgEnable
       6E4D  _wdgPing
       6E4F  __print
       737F  __cprint
       7883  _memcpy
       7891  _memset
       789C  _strchr
       78AC  _strcmp
       78B9  _strcpy
       78C2  _strlen
       78CE  _strncpy
       78E1  push_arg4
       78E3  push_arg2
       78E6  asr32
       78F2  mod16s
       78F6  div16s
       7910  mod16u
       7912  div16u
       7913  xdiv16u
       792C  div32u
       792E  mod32u
       7932  div32s
       7934  mod32s
       7960  long_div_prolog
       7973  long_div_epilog
       7983  tst_R16_R19
       7988  tst_R24_R27
       798D  neg_R24_R27
       7996  mod8u
       7998  div8u
       7999  xdiv8u
       79AE  elpm32
       79C2  empy16s
       79D2  empy32u
       79D2  empy32s
       7A06  pop_xgset003C
       7A0B  pop_xgset00FC
       7A12  pop_xgset30FC
       7A1B  pop_xgsetF0FC
       7A26  push_xgsetF0FC
       7A28  push_xgset30FC
       7A2A  push_xgset00FC
       7A2C  push_xgset003C
       7A31  push_xgset300C
       7A36  pop_xgset300C
       7A3B  push_xgsetF000
       7A40  pop_xgsetF000
       7A45  push_xgsetF00C
       7A4C  pop_xgsetF00C
       7A53  push_xgset303C
       7A5A  pop_xgset303C
       7A61  push_xgsetF03C
       7A6A  pop_xgsetF03C
       7A73  xicall
       7A7C  xicallx
       7A85  neg32
       7A8E  long_prolog
       7A9C  long_epilog
       7AA7  tstzero1
       7AAD  tstzero2
       7AB3  lpm32
       7AC7  lsl16
       7ACE  lsl32
       7ADA  lsl8
       7AE0  lsr16
       7AE7  mpy16s
       7AFB  mpy32u
       7AFB  mpy32s
       7B1D  asgncblk
       7B36  fpsub
       7B38  fpadd
       7B39  fpadd_alt
       7B9E  fpadd1
       7BA8  fpadd1x
       7BB5  fpadd2
       7BC0  fpadd2x
       7BCE  fpsub1
       7BD8  fpsub2
       7BE3  fpsub1x
       7BF0  fpsub2x
       7BFE  fpint
       7C2A  uint2fp
       7C2C  int2fp
       7C35  ulong2fp
       7C37  long2fp
       7C4A  fpdiv1
       7C53  fpdiv2
       7C5D  fpdiv1x
       7C69  fpdiv2x
       7CFA  fpmul
       7D41  fpmul1
       7D4B  fpmul2
       7D56  fpmul1x
       7D63  fpmul2x
       7D71  unpacks
       7D79  tstR16_R19
       7D81  unpacku
       7D96  normalize_and_pack
       7DC4  pack
       7DCE  fpneg
       7DD5  fpneg2
       7DDB  saveR8toR25
       7DEA  restoreR8toR25
       7DF9  fpmule
       7E49  fpmule2
       7E54  fpmule2x
       7E62  fpcmp
       7E6F  fpcmp1
       7E7A  fpcmp2
       7E86  _cmemcpyx
       7E92  _cstrcmp
       7EA1  _cstrcpy
       7EAB  _cstrlen
       7EB8  _cstrncpy
       7ECC  _cprintf
       7EEB  __csdepi
       7EF5  _csprintf
       7F20  _atof
       8073  _powi
       80A7  _atoi
       80FE  _ftoa
       82C4  _itoa
       834B  _ltoa
       841F  _strtoul
       8565  _ultoa
       85E8  _utoa
       8641  _isdigit
       864F  _islower
       865D  _isprint
       866B  _isspace
       8679  _isupper
       8687  _toupper
       869E  _tolower
       86B5  _ceilf
       8718  _exp10f
       8728  _expf
       883A  _fabsf
       8869  _floorf
       88CC  _frexpf
       893E  _ldexpf
       89B3  _log10f
       89E1  _logf
       8AD7  _froundf
       8B6B  __FormatFP_1
       90BA  __sdepi
       90C4  _sprintf
       90F5  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0208 =    520. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  __data_start
       0100  adctest.c:lastUpdate
       0101  adctest.c:stage
       0102  adctest.c:channel
       0103  adctest.c:count
       0104  adctest.c:total
       0108  bmiotest.c:lastUpdate
       0109  bmiotest.c:lastTick
       010A  bmiotest.c:pattern
       010B  bmiotest.c:selected
       010C  hwif.c:frac
       0110  stattest.c:reporting
       0111  stattest.c:monitoring
       0112  stattest.c:ticksToSend
       0113  temptest.c:lastUpdate
       0114  temptest.c:sensor
       0115  testfunc.c:prevSelection
       0116  testparams.c:bootCount
       0118  testparams.c:outputChan
       011A  testparams.c:simpson
       011C  testparams.c:hRadio
       011E  testparams.c:vRadio
       0120  testparams.c:toggler
       0122  testparams.c:checker
       0124  testparams.c:azimuth
       0128  testparams.c:density
       012C  testparams.c:mass
       0130  testparams.c:vgain
       0132  testparams.c:chGain
       0134  testparams.c:cbGain
       0136  testparams.c:offset
       0138  testparams.c:ipaddress
       013C  testparams.c:transSelect
       013D  testparams.c:paramSelect
       013E  testparams.c:fanDoorState
       0140  _refName
       0146  vsync.c:vtick
       014C  vsync.c:scount1
       014E  vsync.c:scount2
       0150  ztcalarm.c:hw1
       0151  ztcalarm.c:hwen
       0152  ztcalarm.c:sig1
       0153  ztcalarm.c:sigen
       0154  ztcmenus.c:menuSelect
       0155  ztcmenus.c:extraState
       0156  ztcmenus.c:choiceState
       0157  ztcmenus.c:arrayState
       0158  _osTaskList
       0176  _osTimers
       0199  extobjcomm.c:objects
       019B  extobjcomm.c:numObjects
       019D  menucomm.c:menuGroups
       019F  menucomm.c:numGroups
       01A0  osdmenu.c:osdMenus
       01A2  osdmenu.c:numMenus
       01A3  parman.c:params
       01A5  parman.c:numParams
       01A7  parman.c:editPermission
       01A8  parman.c:numListeners
       01A9  parman.c:tagChanged
       01AA  parman.c:ticksSinceChange
       01AB  parman.c:savingNow
       01AC  parman.c:currBank
       01AD  parman.c:saveBank
       01AE  parman.c:bankSeq
       01B0  parman.c:saveIndex
       01B2  parman.c:saveOffset
       01B4  parman.c:saveCrc
       01B6  parman.c:isEditPermitted
       01B8  parman.c:tick
       01B9  snmpmap.c:mibOids
       01BB  snmpmap.c:mibCount
       01BD  snmpmap.c:trapOids
       01BF  snmpmap.c:trapCount
       01C1  statmon.c:params
       01C3  statmon.c:numPars
       01C4  statmon.c:broadcastParams
       01C6  statmon.c:numBroadcastPars
       01C7  statmon.c:tick
       01C9  statmon.c:broadcastTick
       01CB  board.c:m_rearMoudleId
       01CD  board.c:m_rmLength_i
       01CF  candrv.c:rxrp
       01D0  candrv.c:rxwp
       01D1  candrv.c:txrp
       01D2  candrv.c:txwp
       01D3  candrv.c:rxAddr
       01D7  candrv.c:txmob
       01D8  candrv.c:txState
       01D9  candrv.c:rxHandler
       01DB  candrv.c:canTaskID
       01DC  candrv.c:ackErrSinceTx
       01DD  clock.c:bootTime
       01E1  clock.c:secSinceBoot
       01E5  clock.c:subsec
       01E7  clock.c:tickCount
       01E9  clock.c:sectick
       01EA  clock.c:tickFunc
       01EC  clock.c:prevTick
       01EE  command.c:menu
       01F0  command.c:menuSize
       01F1  command.c:uploadHandler
       01F3  eeprom.c:asyncSource
       01F5  eeprom.c:asyncDest
       01F7  eeprom.c:asyncCount
       01F9  errlog.c:verbosity
       01FA  errlog.c:vlabel
       0202  gearos.c:taskmax
       0203  gearos.c:tasks
       0205  gearos.c:idletask
       0207  headroom.c:headroom
       0209  headroom.c:count
       020B  headroom.c:prev
       020C  ogp.c:sender
       020E  ogp.c:localAddr
       020F  product.c:supplierName
       0211  product.c:productType
       0213  product.c:cardDescriptor
       0215  product.c:mibBaseOid
       0217  product.c:upgradesAllowed
       0218  product.c:ptabOk
       0219  putchar.c:count
       021A  rxmsgproc.c:dispatchTable
       021C  rxmsgproc.c:numHandlers
       021D  rxmsgproc.c:msgCount
       021E  timers.c:numTimers
       021F  timers.c:taskTimers
       0221  timers.c:oneShots
       0308  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0308   0B59 =   2905. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0308  display.c:display
       0308  __bss_start
       0310  hwif.c:cardName
       0324  lm86drv.c:lm86_data
       0325  lm86drv.c:lm86_clk
       0326  testparams.c:dataSafeSwVer_str
       033A  testparams.c:dataSafeSetDelay_i
       033C  testparams.c:fileDownloadOid
       033E  testparams.c:textArea
       035F  testparams.c:richText
       0392  testparams.c:iconText
       03B3  testparams.c:ipaddresses
       03C3  testparams.c:cardName
       03D7  testparams.c:srcVals
       03DF  testparams.c:destination
       03E7  testparams.c:gainDB
       03EF  testparams.c:delayMillis
       03F7  testparams.c:inverted
       03FF  testparams.c:chanNameStr
       041F  testparams.c:sourceVals
       0427  testparams.c:channelNameIdx
       042B  testparams.c:vertTabName
       0438  parman.c:saveBuffer
       0538  parman.c:broadcastHandler
       053A  parman.c:listeners
       0542  filedownloadobj.c:uploaderHeader
       056A  candrv.c:rxMessage
       0894  candrv.c:canErrors
       08A6  candrv.c:txbuff
       0BE6  candrv.c:rxbuff
       0DBA  product.c:ptabHeader
       0DCA  putchar.c:msgbuf
       0E5F  _errno
       0E61  __bss_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   006C =    108. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\iccv7avrv712\lib\crtatmega.o	[ crtatmega.s ]
ZTC8399.o	[ ZTC8399.c ]
adctest.o	[ adctest.c ]
bmiotest.o	[ bmiotest.c ]
cmdfuncs.o	[ cmdfuncs.c ]
display.o	[ display.c ]
hwif.o	[ hwif.c ]
lm86drv.o	[ lm86drv.c ]
paramtest.o	[ paramtest.c ]
rotary.o	[ rotary.c ]
s2p.o	[ s2p.c ]
stattest.o	[ stattest.c ]
temptest.o	[ temptest.c ]
testfunc.o	[ testfunc.c ]
testparams.o	[ testparams.c ]
vsync.o	[ vsync.c ]
ztcalarm.o	[ ztcalarm.c ]
ztcboard.o	[ ztcboard.c ]
ztcmenus.o	[ ztcmenus.c ]
ztcmib.o	[ ztcmib.c ]
ztcparams.o	[ ztcparams.c ]
ztcprod.o	[ ztcprod.c ]
ztcstatus.o	[ ztcstatus.c ]
ztctasks.o	[ ztctasks.c ]
ztcOgpMsgHandler.o	[ ztcOgpMsgHandler.c ]
psb_test.o	[ psb_test.c ]
cansetup.o	[ cansetup.c ]
extobjcomm.o	[ extobjcomm.c ]
menucomm.o	[ menucomm.c ]
osdmenu.o	[ osdmenu.c ]
parcomm.o	[ parcomm.c ]
parman.o	[ parman.c ]
snmpmap.o	[ snmpmap.c ]
statmon.o	[ statmon.c ]
stdparam.o	[ stdparam.c ]
alarmtable.o	[ alarmtable.c ]
extintconst.o	[ extintconst.c ]
extobj.o	[ extobj.c ]
floatparam.o	[ floatparam.c ]
floatrange.o	[ floatrange.c ]
intarray.o	[ intarray.c ]
intchoice.o	[ intchoice.c ]
intconstobj.o	[ intconstobj.c ]
intparam.o	[ intparam.c ]
intrange.o	[ intrange.c ]
int32array.o	[ int32array.c ]
int32param.o	[ int32param.c ]
param.o	[ param.c ]
stringchoice.o	[ stringchoice.c ]
stringparam.o	[ stringparam.c ]
stringarray.o	[ stringarray.c ]
intrangestep.o	[ intrangestep.c ]
int32rangestep.o	[ int32rangestep.c ]
floatrangestep.o	[ floatrangestep.c ]
filedownloadobj.o	[ filedownloadobj.c ]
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
menufun.o	[ menufun.c ]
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
<library>	[ _printf.s, _cprintf.s, memcpy.s, memset.s, strchr.s, strcmp.s, strcpy.s, strlen.s, strncpy.s, asave.s ]
[ asr32.s, div16s.s, div16u.s, div32.s, div8u.s, elpm32.s, emul16s.s, emul32.s, gpop2.s, gpop3.s, gpop4.s ]
[ gpop5.s, gpush.s, gpushx.s, gpushy.s, gpushz.s, gpusha.s, gpushb.s, icall.s, icallx.s, lneg.s, longutil.s ]
[ lpm32.s, lsl16.s, lsl32.s, lsl8.s, lsr16.s, mpy16s.s, mul32.s, pmstruct.s, fpadd.s, fpadd1.s, fpadd1x.s ]
[ fpadd2.s, fpadd2x.s, fpsub1.s, fpsub2.s, fpsub1x.s, fpsub2x.s, fpint.s, int2fp.s, fpdiv_new.s, fpmulnew.s ]
[ fpmul1.s, fpmul2.s, fpmul1x.s, fpmul2x.s, fputil.s, fpmule.s, fpmule2.s, fpmule2x.s, fpcmp.s, fpcmp1.s ]
[ fpcmp2.s, cmemcpyx.s, cstrcmp.s, cstrcpy.s, cstrlen.s, cstrncpy.s, cprintf.s, csprintf.s, atof.s ]
[ atoi.s, ftoa.s, itoa.s, ltoa.s, strtoul.s, ultoa.s, utoa.s, isdigit.s, islower.s, isprint.s, isspace.s ]
[ isupper.s, ctype.s, toupper.s, tolower.s, ceilf.s, exp10f.s, expf.s, fabsf.s, floorf.s, frexpf.s, ldexpf.s ]
[ log10f.s, logf.s, froundf.s, formatfp1.s, sprintf.s, errno.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x30

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

