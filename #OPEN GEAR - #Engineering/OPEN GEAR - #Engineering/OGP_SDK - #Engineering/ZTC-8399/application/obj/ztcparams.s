	.module ztcparams.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztcparams.c
	.area lit(rom, con, rel)
_mfcParams::
	.word _productParam
	.word _supplierParam
	.word _boardRevParam
	.word _sernumParam
	.word _softwareParam
	.word _hwAlarmParam
	.word _sigAlarmParam
	.word _voltageParam
	.word _currentParam
	.word _rearModuleParam
	.word _fanDoorParam
	.word _headroomParam
	.word _ramParam
	.word _eebankParam
	.word _bootCountParam
	.word _powerWatts
	.word _loadCurrent
	.word _logicCurrent
	.word _tempSensor1
	.word _tempSensor2
	.word _tempSensor3
	.word _tempSensor4
	.word _refStatus1
	.word _refStatus2
	.word _psbTestParam
	.word _cardNameParam
	.word _cardLockParam
	.word _productViewParam
	.word _supplierViewParam
	.word _menuSelectParam
	.word _paramSelectParam
	.word _fracParam
	.word _resetFracParam
	.word _hws1Param
	.word _hwenParam
	.word _sig1Param
	.word _sigenParam
	.word _horzTabParam
	.word _vertTabParam
	.word _radioTabParam
	.word _separatorParam1
	.word _separatorParam2
	.word _separatorParam3
	.word _separatorParam4
	.word _separatorParam5
	.word _separatorParam6
	.word _outputChanParam
	.word _simpsonParam
	.word _vRadioParam
	.word _hRadioParam
	.word _checkBoxParam
	.word _toggleParam
	.word _checkViewParam
	.word _toggleViewParam
	.word _fileDownloadParam
	.word _horzHeaderParam
	.word _vertHeaderParam
	.word _sourceParam
	.word _delayParam
	.word _gainParam
	.word _invertParam
	.word _destParam
	.word _transSelectParam
	.word _transViewParam
	.word _radioHeaderParam
	.word _radioSrcParam
	.word _chanNameStrParam
	.word _chanNameStrVerParam
	.word _chanNameStrVerHiddenParam
	.word _vertHeaderUpdateParam
	.word _vertTabUpdateParam
	.word _dataSafeSetStartParam
	.word _floatHeaderParam
	.word _intHeaderParam
	.word _ipHeaderParam
	.word _floatTextParam
	.word _floatHorzParam
	.word _floatVertParam
	.word _floatSpinParam
	.word _intTextParam
	.word _intHorzParam
	.word _intVertParam
	.word _intSpinParam
	.word _ipAddressParam
	.word _ipAddressArrayParam
	.word _dataSafeSetStopParam
	.word _hlabHeaderParam
	.word _vlabHeaderParam
	.word _a1ArrayParam
	.word _a2ArrayParam
	.word _a3ArrayParam
	.word _tabhParam
	.word _tabvParam
	.word _intProgParam
	.word _floatProgParam
	.word _richSourceParam
	.word _iconSourceParam
	.word _richParam
	.word _iconParam
	.word _urlParam
	.word _textAreaSourceParam
	.word _hideParam
	.word _loginParam
	.word _featureParam
	.word _dataSafeSetDelayParam
	.word _dataSafeSwVerParam
	.dbstruct 0 20 sParamType
	.dbfield 0 writeDesc pfc
	.dbfield 2 readValue pfc
	.dbfield 4 writeValue pfc
	.dbfield 6 readElement pfc
	.dbfield 8 writeElement pfc
	.dbfield 10 adjustValue pfV
	.dbfield 12 setDefault pfV
	.dbfield 14 toString pfpc
	.dbfield 16 getSize pfc
	.dbfield 18 type I
	.dbend
	.dbstruct 0 14 sParam
	.dbfield 0 name pkc
	.dbfield 2 oid i
	.dbfield 4 tag i
	.dbfield 6 access pfc
	.dbfield 8 precision c
	.dbfield 9 widget c
	.dbfield 10 impl pkS[sParamType]
	.dbfield 12 data pkV
	.dbend
	.dbsym e mfcParams _mfcParams A[212:106]kpkS[sParam]
_mfcParamsRO::
	.word _productParam
	.word _supplierParam
	.word _boardRevParam
	.word _sernumParam
	.word _softwareParam
	.word _hwAlarmParam
	.word _sigAlarmParam
	.word _voltageParam
	.word _currentParam
	.word _rearModuleParam
	.word _headroomParam
	.word _ramParam
	.word _eebankParam
	.word _bootCountParam
	.word _powerWatts
	.word _loadCurrent
	.word _logicCurrent
	.word _tempSensor1
	.word _tempSensor2
	.word _tempSensor3
	.word _tempSensor4
	.word _refStatus1
	.word _refStatus2
	.word _cardNameParam
	.word _cardLockParam
	.word _productViewParam
	.word _supplierViewParam
	.word _menuSelectParam
	.word _paramSelectParam
	.word _fracParam
	.word _resetFracParam
	.word _hws1Param
	.word _hwenParam
	.word _sig1Param
	.word _sigenParam
	.word _horzTabParam
	.word _vertTabParam
	.word _radioTabParam
	.word _separatorParam1
	.word _separatorParam2
	.word _separatorParam3
	.word _separatorParam4
	.word _separatorParam5
	.word _separatorParam6
	.word _outputChanParam
	.word _simpsonParamRO
	.word _vRadioParam
	.word _hRadioParam
	.word _checkBoxParam
	.word _toggleParam
	.word _checkViewParam
	.word _toggleViewParam
	.word _horzHeaderParam
	.word _vertHeaderParam
	.word _sourceParamRO
	.word _delayParamRO
	.word _gainParam
	.word _invertParamRO
	.word _destParam
	.word _transSelectParam
	.word _transViewParam
	.word _radioHeaderParam
	.word _radioSrcParam
	.word _dataSafeSetStartParam
	.word _floatHeaderParam
	.word _intHeaderParam
	.word _ipHeaderParam
	.word _floatTextParam
	.word _floatHorzParam
	.word _floatVertParam
	.word _floatSpinParam
	.word _intTextParam
	.word _intHorzParam
	.word _intVertParam
	.word _intSpinParam
	.word _ipAddressParam
	.word _dataSafeSetStopParam
	.word _hlabHeaderParam
	.word _vlabHeaderParam
	.word _a1ArrayParam
	.word _a2ArrayParam
	.word _a3ArrayParam
	.word _tabhParam
	.word _tabvParam
	.word _intProgParam
	.word _floatProgParam
	.word _richSourceParam
	.word _iconSourceParam
	.word _richParam
	.word _iconParam
	.word _urlParam
	.word _hideParam
	.word _loginParam
	.word _featureParam
	.word _dataSafeSetDelayParam
	.word _dataSafeSwVerParam
	.dbsym e mfcParamsRO _mfcParamsRO A[192:96]kpkS[sParam]
_mfcParamsAlt::
	.word _productParam
	.word _supplierParam
	.word _boardRevParam
	.word _sernumParam
	.word _softwareParam
	.word _hwAlarmParam
	.word _sigAlarmParam
	.word _voltageParam
	.word _currentParam
	.word _rearModuleParam
	.word _headroomParam
	.word _ramParam
	.word _eebankParam
	.word _bootCountParam
	.word _powerWatts
	.word _loadCurrent
	.word _logicCurrent
	.word _tempSensor1
	.word _tempSensor2
	.word _tempSensor3
	.word _tempSensor4
	.word _refStatus1
	.word _refStatus2
	.word _cardNameParam
	.word _cardLockParam
	.word _productViewParam
	.word _supplierViewParam
	.word _menuSelectParam
	.word _paramSelectParam
	.word _fracParam
	.word _resetFracParam
	.word _hws1Param
	.word _hwenParam
	.word _sig1Param
	.word _sigenParam
	.word _horzTabParam
	.word _vertTabParam
	.word _radioTabParam
	.word _separatorParam1
	.word _separatorParam2
	.word _separatorParam3
	.word _separatorParam4
	.word _separatorParam5
	.word _separatorParam6
	.word _outputChanParam
	.word _simpsonParam
	.word _vRadioParam
	.word _hRadioParam
	.word _checkBoxParam
	.word _toggleParam
	.word _checkViewParam
	.word _toggleViewParam
	.word _horzHeaderParam
	.word _vertHeaderParam
	.word _sourceParam
	.word _delayParam
	.word _gainParam
	.word _invertParam
	.word _destParam
	.word _transSelectParam
	.word _transViewParam
	.word _radioHeaderParamAlt
	.word _radioSrcParamAlt
	.word _dataSafeSetStartParam
	.word _floatHeaderParam
	.word _intHeaderParam
	.word _ipHeaderParam
	.word _floatTextParam
	.word _floatHorzParam
	.word _floatVertParamAlt
	.word _floatSpinParam
	.word _intTextParam
	.word _intHorzParam
	.word _intVertParamAlt
	.word _intSpinParam
	.word _ipAddressParam
	.word _dataSafeSetStopParam
	.word _hlabHeaderParam
	.word _vlabHeaderParam
	.word _a1ArrayParam
	.word _a2ArrayParam
	.word _a3ArrayParam
	.word _tabhParam
	.word _tabvParam
	.word _intProgParam
	.word _floatProgParam
	.word _richSourceParam
	.word _iconSourceParam
	.word _richParam
	.word _iconParam
	.word _urlParam
	.word _hideParam
	.word _loginParam
	.word _featureParam
	.word _dataSafeSetDelayParam
	.word _dataSafeSwVerParam
	.dbsym e mfcParamsAlt _mfcParamsAlt A[192:96]kpkS[sParam]
_mfcParamsExt::
	.word _productParam
	.word _supplierParam
	.word _boardRevParam
	.word _sernumParam
	.word _softwareParam
	.word _hwAlarmParam
	.word _sigAlarmParam
	.word _voltageParam
	.word _currentParam
	.word _rearModuleParam
	.word _headroomParam
	.word _ramParam
	.word _eebankParam
	.word _bootCountParam
	.word _powerWatts
	.word _loadCurrent
	.word _logicCurrent
	.word _tempSensor1
	.word _tempSensor2
	.word _tempSensor3
	.word _tempSensor4
	.word _refStatus1
	.word _refStatus2
	.word _cardNameParam
	.word _cardLockParam
	.word _productViewParam
	.word _supplierViewParam
	.word _menuSelectParam
	.word _paramSelectParam
	.word _fracParam
	.word _resetFracParam
	.word _hws1Param
	.word _hwenParam
	.word _sig1Param
	.word _sigenParam
	.word _horzTabParam
	.word _vertTabParam
	.word _radioTabParam
	.word _separatorParam1
	.word _separatorParam2
	.word _separatorParam3
	.word _separatorParam4
	.word _separatorParam5
	.word _separatorParam6
	.word _outputChanParamExt
	.word _simpsonParam
	.word _vRadioParamExt
	.word _hRadioParam
	.word _checkBoxParam
	.word _toggleParam
	.word _checkViewParam
	.word _toggleViewParam
	.word _horzHeaderParam
	.word _vertHeaderParam
	.word _sourceParam
	.word _delayParam
	.word _gainParam
	.word _invertParam
	.word _destParam
	.word _transSelectParam
	.word _transViewParam
	.word _radioHeaderParam
	.word _radioSrcParam
	.word _dataSafeSetStartParam
	.word _floatHeaderParam
	.word _intHeaderParam
	.word _ipHeaderParam
	.word _floatTextParam
	.word _floatHorzParamExt
	.word _floatVertParam
	.word _floatSpinParam
	.word _intTextParam
	.word _intHorzParam
	.word _intVertParam
	.word _intSpinParam
	.word _ipAddressParam
	.word _dataSafeSetStopParam
	.word _hlabHeaderParam
	.word _vlabHeaderParam
	.word _a1ArrayParam
	.word _a2ArrayParam
	.word _a3ArrayParam
	.word _tabhParam
	.word _tabvParam
	.word _intProgParam
	.word _floatProgParam
	.word _richSourceParam
	.word _iconSourceParam
	.word _richParam
	.word _iconParam
	.word _urlParam
	.word _hideParam
	.word _loginParam
	.word _featureParam
	.word _dataSafeSetDelayParam
	.word _dataSafeSwVerParam
	.dbsym e mfcParamsExt _mfcParamsExt A[192:96]kpkS[sParam]
_ztcObjects::
	.word _outputChoiceObj
	.word _gainRangeObj
	.word _contentChoiceObj
	.word _mainSWDownloadObj
	.dbstruct 0 4 sExternalObjType
	.dbfield 0 type i
	.dbfield 2 writePart pfi
	.dbend
	.dbstruct 0 8 sExternalObj
	.dbfield 0 oid i
	.dbfield 2 impl pkS[sExternalObjType]
	.dbfield 4 len i
	.dbfield 6 data pkV
	.dbend
	.dbsym e ztcObjects _ztcObjects A[8:4]kpkS[sExternalObj]
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\OGP_SDK\ZTC-8399\application\ztcparams.c
	.dbfunc e selectParamTable _selectParamTable fV
;         select -> R20,R21
	.even
_selectParamTable::
	st -y,R20
	st -y,R21
	movw R20,R16
	.dbline -1
	.dbline 604
; // Filename: ztcparams.c
; // Project: OGP-SDK-AVR openGear AVR Software Development Kit for the ZTC-8399
; //                                                                          
; // Copyright (c) 2009 Ross Video Limited. www.rossvideo.com                 
; //                                                                          
; // This file is distributed under the terms of the License Agreement made   
; // between Ross Video Limited and you, as licensee, (the "License"). Use of 
; // this file by you constitutes your agreement to be bound by the License.  
; // If you do not intend to be bound by the License, then you must immediately
; // cease to use this file and delete all copies of it from your system and/or
; // equipment. In the event of any conflict or inconsistency between the      
; // License and the statements made herein, the provisions of the License shall
; // govern.                                                                  
; //                                                                          
; // This file is owned and controlled by and the property of Ross Video Ltd. 
; // and may be reproduced by you solely for design, simulation, implementation
; // and creation of design files limited to openGear devices or technologies. 
; // Any unauthorized use, including use with non-openGear devices or          
; // technologies is expressly prohibited and immediately terminates your     
; // license. You are prohibited from reverse engineering this file and from  
; // modifying it in any way without the express prior written consent of     
; // Ross Video Ltd, which may be withheld for any reason. Any reproduction by
; // you of this file must acknowledge in writing that it is the property of  
; // Ross Video Ltd and used under license.                                   
; //                                                                          
; // This file is provided without any express or implied warranties, including,
; // but not limited to, the implied warranties of merchantability and fitness
; // for a particular purpose. It is not intended for use in life support     
; // appliances, devices, or systems. Use in such applications is expressly   
; // prohibited.                                                              
; //                                                                          
; // Ross Video Inc. makes no guarantee or representations regarding the use  
; // of, or the results of the use of, the software and documentation in terms 
; // of correctness, accuracy, reliability, currency, or otherwise; and you   
; // rely on the software, documentation and results solely at your own risk. 
; //                                                                          
; // "openGear" is a trade-mark of Ross Video Limited.  All rights reserved. 
; //                                                                          
; // $Revision: 1.1 $ $Date: 2009/05/08 16:00:43 $                            
; //                                                                          
; // Description:
; //      Defines the parameter set for the MFC-8310.
; 
; 
; #include "ztcparams.h"
; #include "ztcalarm.h"
; #include "framework/parman.h"
; #include "framework/parcomm.h"
; #include "framework/osdmenu.h"
; #include "framework/stdparam.h"
; #include "framework/extobjcomm.h"
; #include "testparams.h"
; 
; /**
;  *  This is the list of parameters for this application
;  */
; Param * const mfcParams[] =
; {
;    // product menu
;    &productParam,
;    &supplierParam,
;    &boardRevParam,
;    &sernumParam,
;    &softwareParam,
; 
;    // hardware menu
;    &hwAlarmParam,
;    &sigAlarmParam,
;    &voltageParam,
;    &currentParam,
;    &rearModuleParam,
;    &fanDoorParam,
;    &headroomParam,
;    &ramParam,
;    &eebankParam,
;    &bootCountParam,
; 
;    // test menu
;    &powerWatts,
;    &loadCurrent,
;    &logicCurrent,
;    &tempSensor1,
;    &tempSensor2,
;    &tempSensor3,
;    &tempSensor4,
;    &refStatus1,
;    &refStatus2,
;    &psbTestParam,
; 
;    // setup menu
;    &cardNameParam,
;    &cardLockParam,
;    &productViewParam,
;    &supplierViewParam,
;    &menuSelectParam,
;    &paramSelectParam,
; 
;    // alarm menu
;    &fracParam,
;    &resetFracParam,
;    &hws1Param,
;    &hwenParam,
;    &sig1Param,
;    &sigenParam,
; 
;    // separators
;    &horzTabParam,
;    &vertTabParam,
;    &radioTabParam,
;    &separatorParam1,
;    &separatorParam2,
;    &separatorParam3,
;    &separatorParam4,
;    &separatorParam5,
;    &separatorParam6,
; 
;    // choice menu
;    &outputChanParam,
;    &simpsonParam,
;    &vRadioParam,
;    &hRadioParam,
;    &checkBoxParam,
;    &toggleParam,
;    &checkViewParam,
;    &toggleViewParam,
;    &fileDownloadParam,
; 
;    // array menu
;    &horzHeaderParam,
;    &vertHeaderParam,
;    &sourceParam,
;    &delayParam,
;    &gainParam,
;    &invertParam,
;    &destParam,
;    &transSelectParam,
;    &transViewParam,
;    &radioHeaderParam,
;    &radioSrcParam,
;    &chanNameStrParam,
;    &chanNameStrVerParam,
;    &chanNameStrVerHiddenParam,
;    &vertHeaderUpdateParam,
;    &vertTabUpdateParam,   
; 
;    // numeric param menu page
;    &dataSafeSetStartParam,
;    &floatHeaderParam,
;    &intHeaderParam,
;    &ipHeaderParam,
;    &floatTextParam,
;    &floatHorzParam,
;    &floatVertParam,
;    &floatSpinParam,
;    &intTextParam,
;    &intHorzParam,
;    &intVertParam,
;    &intSpinParam,
;    &ipAddressParam,
;    &ipAddressArrayParam,
;    &dataSafeSetStopParam,
; 
;    // extra array params
;    &hlabHeaderParam,
;    &vlabHeaderParam,
;    &a1ArrayParam,
;    &a2ArrayParam,
;    &a3ArrayParam,
;    &tabhParam,
;    &tabvParam,
; 
;    // progress bar
;    &intProgParam,
;    &floatProgParam,
;    
;    // new string params
;    &richSourceParam,
;    &iconSourceParam,
;    &richParam,
;    &iconParam,
;    &urlParam,
;    &textAreaSourceParam,
; 
;    // params for debug enable/disable
;    &hideParam,
;    &loginParam,
;    &featureParam,
; 
;    // params for Data Safe
;    &dataSafeSetDelayParam,
;    &dataSafeSwVerParam,
; };
; 
; /**
;  *  Alternate list of params where some are read only (RO)
;  */
; Param * const mfcParamsRO[] =
; {
;    // product menu
;    &productParam,
;    &supplierParam,
;    &boardRevParam,
;    &sernumParam,
;    &softwareParam,
; 
;    // hardware menu
;    &hwAlarmParam,
;    &sigAlarmParam,
;    &voltageParam,
;    &currentParam,
;    &rearModuleParam,
;    &headroomParam,
;    &ramParam,
;    &eebankParam,
;    &bootCountParam,
; 
;    // test menu
;    &powerWatts,
;    &loadCurrent,
;    &logicCurrent,
;    &tempSensor1,
;    &tempSensor2,
;    &tempSensor3,
;    &tempSensor4,
;    &refStatus1,
;    &refStatus2,
; 
;    // setup menu
;    &cardNameParam,
;    &cardLockParam,
;    &productViewParam,
;    &supplierViewParam,
;    &menuSelectParam,
;    &paramSelectParam,
; 
;    // alarm menu
;    &fracParam,
;    &resetFracParam,
;    &hws1Param,
;    &hwenParam,
;    &sig1Param,
;    &sigenParam,
; 
;    // separators
;    &horzTabParam,
;    &vertTabParam,
;    &radioTabParam,
;    &separatorParam1,
;    &separatorParam2,
;    &separatorParam3,
;    &separatorParam4,
;    &separatorParam5,
;    &separatorParam6,
; 
;    // choice menu
;    &outputChanParam,
;    &simpsonParamRO,
;    &vRadioParam,
;    &hRadioParam,
;    &checkBoxParam,
;    &toggleParam,
;    &checkViewParam,
;    &toggleViewParam,
; 
;    // array menu
;    &horzHeaderParam,
;    &vertHeaderParam,
;    &sourceParamRO,
;    &delayParamRO,
;    &gainParam,
;    &invertParamRO,
;    &destParam,
;    &transSelectParam,
;    &transViewParam,
;    &radioHeaderParam,
;    &radioSrcParam,
; 
;    // numeric param menu page
;    &dataSafeSetStartParam,
;    &floatHeaderParam,
;    &intHeaderParam,
;    &ipHeaderParam,
;    &floatTextParam,
;    &floatHorzParam,
;    &floatVertParam,
;    &floatSpinParam,
;    &intTextParam,
;    &intHorzParam,
;    &intVertParam,
;    &intSpinParam,
;    &ipAddressParam,
;    &dataSafeSetStopParam,
; 
;    // extra array params
;    &hlabHeaderParam,
;    &vlabHeaderParam,
;    &a1ArrayParam,
;    &a2ArrayParam,
;    &a3ArrayParam,
;    &tabhParam,
;    &tabvParam,
; 
;    // progress bar
;    &intProgParam,
;    &floatProgParam,
; 
;    // new string params
;    &richSourceParam,
;    &iconSourceParam,
;    &richParam,
;    &iconParam,
;    &urlParam,
; 
;    // params for debug enable/disable
;    &hideParam,
;    &loginParam,
;    &featureParam,
; 
;    // params for Data Safe
;    &dataSafeSetDelayParam,
;    &dataSafeSwVerParam,
; };
; 
; /**
;  *  Alternate list of params where some widgets are changed (Alt)
;  */
; Param * const mfcParamsAlt[] =
; {
;    // product menu
;    &productParam,
;    &supplierParam,
;    &boardRevParam,
;    &sernumParam,
;    &softwareParam,
; 
;    // hardware menu
;    &hwAlarmParam,
;    &sigAlarmParam,
;    &voltageParam,
;    &currentParam,
;    &rearModuleParam,
;    &headroomParam,
;    &ramParam,
;    &eebankParam,
;    &bootCountParam,
; 
;    // test menu
;    &powerWatts,
;    &loadCurrent,
;    &logicCurrent,
;    &tempSensor1,
;    &tempSensor2,
;    &tempSensor3,
;    &tempSensor4,
;    &refStatus1,
;    &refStatus2,
; 
;    // setup menu
;    &cardNameParam,
;    &cardLockParam,
;    &productViewParam,
;    &supplierViewParam,
;    &menuSelectParam,
;    &paramSelectParam,
; 
;    // alarm menu
;    &fracParam,
;    &resetFracParam,
;    &hws1Param,
;    &hwenParam,
;    &sig1Param,
;    &sigenParam,
; 
;    // separators
;    &horzTabParam,
;    &vertTabParam,
;    &radioTabParam,
;    &separatorParam1,
;    &separatorParam2,
;    &separatorParam3,
;    &separatorParam4,
;    &separatorParam5,
;    &separatorParam6,
; 
;    // choice menu
;    &outputChanParam,
;    &simpsonParam,
;    &vRadioParam,
;    &hRadioParam,
;    &checkBoxParam,
;    &toggleParam,
;    &checkViewParam,
;    &toggleViewParam,
; 
;    // array menu
;    &horzHeaderParam,
;    &vertHeaderParam,
;    &sourceParam,
;    &delayParam,
;    &gainParam,
;    &invertParam,
;    &destParam,
;    &transSelectParam,
;    &transViewParam,
;    &radioHeaderParamAlt,
;    &radioSrcParamAlt,
; 
;    // numeric param menu page
;    &dataSafeSetStartParam,
;    &floatHeaderParam,
;    &intHeaderParam,
;    &ipHeaderParam,
;    &floatTextParam,
;    &floatHorzParam,
;    &floatVertParamAlt,
;    &floatSpinParam,
;    &intTextParam,
;    &intHorzParam,
;    &intVertParamAlt,
;    &intSpinParam,
;    &ipAddressParam,
;    &dataSafeSetStopParam,
; 
;    // extra array params
;    &hlabHeaderParam,
;    &vlabHeaderParam,
;    &a1ArrayParam,
;    &a2ArrayParam,
;    &a3ArrayParam,
;    &tabhParam,
;    &tabvParam,
; 
;    // progress bar
;    &intProgParam,
;    &floatProgParam,
; 
;    // new string params
;    &richSourceParam,
;    &iconSourceParam,
;    &richParam,
;    &iconParam,
;    &urlParam,
; 
;    // params for debug enable/disable
;    &hideParam,
;    &loginParam,
;    &featureParam,
; 
;    // params for Data Safe
;    &dataSafeSetDelayParam,
;    &dataSafeSwVerParam,
; };
; 
; /**
;  *  Alternate list of params where some have different constraints (Ext)
;  */
; Param * const mfcParamsExt[] =
; {
;    // product menu
;    &productParam,
;    &supplierParam,
;    &boardRevParam,
;    &sernumParam,
;    &softwareParam,
; 
;    // hardware menu
;    &hwAlarmParam,
;    &sigAlarmParam,
;    &voltageParam,
;    &currentParam,
;    &rearModuleParam,
;    &headroomParam,
;    &ramParam,
;    &eebankParam,
;    &bootCountParam,
; 
;    // test menu
;    &powerWatts,
;    &loadCurrent,
;    &logicCurrent,
;    &tempSensor1,
;    &tempSensor2,
;    &tempSensor3,
;    &tempSensor4,
;    &refStatus1,
;    &refStatus2,
; 
;    // setup menu
;    &cardNameParam,
;    &cardLockParam,
;    &productViewParam,
;    &supplierViewParam,
;    &menuSelectParam,
;    &paramSelectParam,
; 
;    // alarm menu
;    &fracParam,
;    &resetFracParam,
;    &hws1Param,
;    &hwenParam,
;    &sig1Param,
;    &sigenParam,
; 
;    // separators
;    &horzTabParam,
;    &vertTabParam,
;    &radioTabParam,
;    &separatorParam1,
;    &separatorParam2,
;    &separatorParam3,
;    &separatorParam4,
;    &separatorParam5,
;    &separatorParam6,
; 
;    // choice menu
;    &outputChanParamExt,
;    &simpsonParam,
;    &vRadioParamExt,
;    &hRadioParam,
;    &checkBoxParam,
;    &toggleParam,
;    &checkViewParam,
;    &toggleViewParam,
; 
;    // array menu
;    &horzHeaderParam,
;    &vertHeaderParam,
;    &sourceParam,
;    &delayParam,
;    &gainParam,
;    &invertParam,
;    &destParam,
;    &transSelectParam,
;    &transViewParam,
;    &radioHeaderParam,
;    &radioSrcParam,
; 
;    // numeric param menu page
;    &dataSafeSetStartParam,
;    &floatHeaderParam,
;    &intHeaderParam,
;    &ipHeaderParam,
;    &floatTextParam,
;    &floatHorzParamExt,
;    &floatVertParam,
;    &floatSpinParam,
;    &intTextParam,
;    &intHorzParam,
;    &intVertParam,
;    &intSpinParam,
;    &ipAddressParam,
;    &dataSafeSetStopParam,
; 
;    // extra array params
;    &hlabHeaderParam,
;    &vlabHeaderParam,
;    &a1ArrayParam,
;    &a2ArrayParam,
;    &a3ArrayParam,
;    &tabhParam,
;    &tabvParam,
; 
;    // progress bar
;    &intProgParam,
;    &floatProgParam,
; 
;    // new string params
;    &richSourceParam,
;    &iconSourceParam,
;    &richParam,
;    &iconParam,
;    &urlParam,
; 
;    // params for debug enable/disable
;    &hideParam,
;    &loginParam,
;    &featureParam,
; 
;    // params for Data Safe
;    &dataSafeSetDelayParam,
;    &dataSafeSwVerParam,
; };
; 
; #define numParams (sizeof(mfcParams) / sizeof(Param*))
; 
; /**
;  *  External objects encoding long choice constraints
;  */
; ExternalObj * const ztcObjects[] =
; {
;    &outputChoiceObj,
;    &gainRangeObj,
;    &contentChoiceObj,
;    &mainSWDownloadObj,
; };
; 
; #define numObjects (sizeof(ztcObjects) / sizeof(ExternalObj*))
; 
; /**
;  *  debug function to swap the param table on selection
;  *  the purpose of this is to test the OGP_PARAM_CHANGED trap
;  */
; void selectParamTable(int select)
; {
	.dbline 605
;    if (select == PARAM_SELECT_READONLY)
	cpi R20,3
	ldi R30,0
	cpc R21,R30
	brne L2
X0:
	.dbline 606
;       swapParams(mfcParamsRO, numParams);
	ldi R18,106
	ldi R19,0
	ldi R16,<_mfcParamsRO
	ldi R17,>_mfcParamsRO
	xcall _swapParams
	xjmp L3
L2:
	.dbline 607
;    else if (select == PARAM_SELECT_ALTVIEW)
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	brne L4
X1:
	.dbline 608
;       swapParams(mfcParamsAlt, numParams);
	ldi R18,106
	ldi R19,0
	ldi R16,<_mfcParamsAlt
	ldi R17,>_mfcParamsAlt
	xcall _swapParams
	xjmp L5
L4:
	.dbline 609
;    else if (select == PARAM_SELECT_EXTENDED)
	cpi R20,2
	ldi R30,0
	cpc R21,R30
	brne L6
X2:
	.dbline 610
;       swapParams(mfcParamsExt, numParams);
	ldi R18,106
	ldi R19,0
	ldi R16,<_mfcParamsExt
	ldi R17,>_mfcParamsExt
	xcall _swapParams
	xjmp L7
L6:
	.dbline 612
;    else
;       swapParams(mfcParams, numParams);
	ldi R18,106
	ldi R19,0
	ldi R16,<_mfcParams
	ldi R17,>_mfcParams
	xcall _swapParams
L7:
L5:
L3:
	.dbline -2
L1:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r select 20 I
	.dbend
	.dbfunc e initParams _initParams fV
	.even
_initParams::
	.dbline -1
	.dbline 619
; }
; 
; /**
;  *  initialize all the params on boot
;  */
; void initParams(void)
; {
	.dbline 620
;    initExtObjTable(ztcObjects, numObjects);
	ldi R18,4
	ldi R19,0
	ldi R16,<_ztcObjects
	ldi R17,>_ztcObjects
	xcall _initExtObjTable
	.dbline 621
;    initParamManager(mfcParams, numParams);
	ldi R18,106
	ldi R19,0
	ldi R16,<_mfcParams
	ldi R17,>_mfcParams
	xcall _initParamManager
	.dbline 622
;    addParamListener(reportToCan);
	ldi R16,<PL_reportToCan
	ldi R17,>PL_reportToCan
	xcall _addParamListener
	.dbline 623
;    addParamListener(reportToOsd);
	ldi R16,<PL_reportToOsd
	ldi R17,>PL_reportToOsd
	xcall _addParamListener
	.dbline -2
L8:
	.dbline 0 ; func end
	ret
	.dbend
; }
; 
	.area  func_lit
PL_reportToOsd:	.word `_reportToOsd
PL_reportToCan:	.word `_reportToCan
