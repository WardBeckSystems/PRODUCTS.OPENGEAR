// Filename: ztcparams.c
// Project: OGP-SDK-AVR openGear AVR Software Development Kit for the ZTC-8399
//                                                                          
// Copyright (c) 2009 Ross Video Limited. www.rossvideo.com                 
//                                                                          
// This file is distributed under the terms of the License Agreement made   
// between Ross Video Limited and you, as licensee, (the "License"). Use of 
// this file by you constitutes your agreement to be bound by the License.  
// If you do not intend to be bound by the License, then you must immediately
// cease to use this file and delete all copies of it from your system and/or
// equipment. In the event of any conflict or inconsistency between the      
// License and the statements made herein, the provisions of the License shall
// govern.                                                                  
//                                                                          
// This file is owned and controlled by and the property of Ross Video Ltd. 
// and may be reproduced by you solely for design, simulation, implementation
// and creation of design files limited to openGear devices or technologies. 
// Any unauthorized use, including use with non-openGear devices or          
// technologies is expressly prohibited and immediately terminates your     
// license. You are prohibited from reverse engineering this file and from  
// modifying it in any way without the express prior written consent of     
// Ross Video Ltd, which may be withheld for any reason. Any reproduction by
// you of this file must acknowledge in writing that it is the property of  
// Ross Video Ltd and used under license.                                   
//                                                                          
// This file is provided without any express or implied warranties, including,
// but not limited to, the implied warranties of merchantability and fitness
// for a particular purpose. It is not intended for use in life support     
// appliances, devices, or systems. Use in such applications is expressly   
// prohibited.                                                              
//                                                                          
// Ross Video Inc. makes no guarantee or representations regarding the use  
// of, or the results of the use of, the software and documentation in terms 
// of correctness, accuracy, reliability, currency, or otherwise; and you   
// rely on the software, documentation and results solely at your own risk. 
//                                                                          
// "openGear" is a trade-mark of Ross Video Limited.  All rights reserved. 
//                                                                          
// $Revision: 1.1 $ $Date: 2009/05/08 16:00:43 $                            
//                                                                          
// Description:
//      Defines the parameter set for the MFC-8310.


#include "ztcparams.h"
#include "ztcalarm.h"
#include "framework/parman.h"
#include "framework/parcomm.h"
#include "framework/osdmenu.h"
#include "framework/stdparam.h"
#include "framework/extobjcomm.h"
#include "testparams.h"

/**
 *  This is the list of parameters for this application
 */
Param * const mfcParams[] =
{
   // product menu
   &productParam,
   &supplierParam,
   &boardRevParam,
   &sernumParam,
   &softwareParam,

   // hardware menu
   &hwAlarmParam,
   &sigAlarmParam,
   &voltageParam,
   &currentParam,
   &rearModuleParam,
   &fanDoorParam,
   &headroomParam,
   &ramParam,
   &eebankParam,
   &bootCountParam,

   // test menu
   &powerWatts,
   &loadCurrent,
   &logicCurrent,
   &tempSensor1,
   &tempSensor2,
   &tempSensor3,
   &tempSensor4,
   &refStatus1,
   &refStatus2,
   &psbTestParam,

   // setup menu
   &cardNameParam,
   &cardLockParam,
   &productViewParam,
   &supplierViewParam,
   &menuSelectParam,
   &paramSelectParam,

   // alarm menu
   &fracParam,
   &resetFracParam,
   &hws1Param,
   &hwenParam,
   &sig1Param,
   &sigenParam,

   // separators
   &horzTabParam,
   &vertTabParam,
   &radioTabParam,
   &separatorParam1,
   &separatorParam2,
   &separatorParam3,
   &separatorParam4,
   &separatorParam5,
   &separatorParam6,

   // choice menu
   &outputChanParam,
   &simpsonParam,
   &vRadioParam,
   &hRadioParam,
   &checkBoxParam,
   &toggleParam,
   &checkViewParam,
   &toggleViewParam,
   &fileDownloadParam,

   // array menu
   &horzHeaderParam,
   &vertHeaderParam,
   &sourceParam,
   &delayParam,
   &gainParam,
   &invertParam,
   &destParam,
   &transSelectParam,
   &transViewParam,
   &radioHeaderParam,
   &radioSrcParam,
   &chanNameStrParam,
   &chanNameStrVerParam,
   &chanNameStrVerHiddenParam,
   &vertHeaderUpdateParam,
   &vertTabUpdateParam,   

   // numeric param menu page
   &dataSafeSetStartParam,
   &floatHeaderParam,
   &intHeaderParam,
   &ipHeaderParam,
   &floatTextParam,
   &floatHorzParam,
   &floatVertParam,
   &floatSpinParam,
   &intTextParam,
   &intHorzParam,
   &intVertParam,
   &intSpinParam,
   &ipAddressParam,
   &ipAddressArrayParam,
   &dataSafeSetStopParam,

   // extra array params
   &hlabHeaderParam,
   &vlabHeaderParam,
   &a1ArrayParam,
   &a2ArrayParam,
   &a3ArrayParam,
   &tabhParam,
   &tabvParam,

   // progress bar
   &intProgParam,
   &floatProgParam,
   
   // new string params
   &richSourceParam,
   &iconSourceParam,
   &richParam,
   &iconParam,
   &urlParam,
   &textAreaSourceParam,

   // params for debug enable/disable
   &hideParam,
   &loginParam,
   &featureParam,

   // params for Data Safe
   &dataSafeSetDelayParam,
   &dataSafeSwVerParam,
};

/**
 *  Alternate list of params where some are read only (RO)
 */
Param * const mfcParamsRO[] =
{
   // product menu
   &productParam,
   &supplierParam,
   &boardRevParam,
   &sernumParam,
   &softwareParam,

   // hardware menu
   &hwAlarmParam,
   &sigAlarmParam,
   &voltageParam,
   &currentParam,
   &rearModuleParam,
   &headroomParam,
   &ramParam,
   &eebankParam,
   &bootCountParam,

   // test menu
   &powerWatts,
   &loadCurrent,
   &logicCurrent,
   &tempSensor1,
   &tempSensor2,
   &tempSensor3,
   &tempSensor4,
   &refStatus1,
   &refStatus2,

   // setup menu
   &cardNameParam,
   &cardLockParam,
   &productViewParam,
   &supplierViewParam,
   &menuSelectParam,
   &paramSelectParam,

   // alarm menu
   &fracParam,
   &resetFracParam,
   &hws1Param,
   &hwenParam,
   &sig1Param,
   &sigenParam,

   // separators
   &horzTabParam,
   &vertTabParam,
   &radioTabParam,
   &separatorParam1,
   &separatorParam2,
   &separatorParam3,
   &separatorParam4,
   &separatorParam5,
   &separatorParam6,

   // choice menu
   &outputChanParam,
   &simpsonParamRO,
   &vRadioParam,
   &hRadioParam,
   &checkBoxParam,
   &toggleParam,
   &checkViewParam,
   &toggleViewParam,

   // array menu
   &horzHeaderParam,
   &vertHeaderParam,
   &sourceParamRO,
   &delayParamRO,
   &gainParam,
   &invertParamRO,
   &destParam,
   &transSelectParam,
   &transViewParam,
   &radioHeaderParam,
   &radioSrcParam,

   // numeric param menu page
   &dataSafeSetStartParam,
   &floatHeaderParam,
   &intHeaderParam,
   &ipHeaderParam,
   &floatTextParam,
   &floatHorzParam,
   &floatVertParam,
   &floatSpinParam,
   &intTextParam,
   &intHorzParam,
   &intVertParam,
   &intSpinParam,
   &ipAddressParam,
   &dataSafeSetStopParam,

   // extra array params
   &hlabHeaderParam,
   &vlabHeaderParam,
   &a1ArrayParam,
   &a2ArrayParam,
   &a3ArrayParam,
   &tabhParam,
   &tabvParam,

   // progress bar
   &intProgParam,
   &floatProgParam,

   // new string params
   &richSourceParam,
   &iconSourceParam,
   &richParam,
   &iconParam,
   &urlParam,

   // params for debug enable/disable
   &hideParam,
   &loginParam,
   &featureParam,

   // params for Data Safe
   &dataSafeSetDelayParam,
   &dataSafeSwVerParam,
};

/**
 *  Alternate list of params where some widgets are changed (Alt)
 */
Param * const mfcParamsAlt[] =
{
   // product menu
   &productParam,
   &supplierParam,
   &boardRevParam,
   &sernumParam,
   &softwareParam,

   // hardware menu
   &hwAlarmParam,
   &sigAlarmParam,
   &voltageParam,
   &currentParam,
   &rearModuleParam,
   &headroomParam,
   &ramParam,
   &eebankParam,
   &bootCountParam,

   // test menu
   &powerWatts,
   &loadCurrent,
   &logicCurrent,
   &tempSensor1,
   &tempSensor2,
   &tempSensor3,
   &tempSensor4,
   &refStatus1,
   &refStatus2,

   // setup menu
   &cardNameParam,
   &cardLockParam,
   &productViewParam,
   &supplierViewParam,
   &menuSelectParam,
   &paramSelectParam,

   // alarm menu
   &fracParam,
   &resetFracParam,
   &hws1Param,
   &hwenParam,
   &sig1Param,
   &sigenParam,

   // separators
   &horzTabParam,
   &vertTabParam,
   &radioTabParam,
   &separatorParam1,
   &separatorParam2,
   &separatorParam3,
   &separatorParam4,
   &separatorParam5,
   &separatorParam6,

   // choice menu
   &outputChanParam,
   &simpsonParam,
   &vRadioParam,
   &hRadioParam,
   &checkBoxParam,
   &toggleParam,
   &checkViewParam,
   &toggleViewParam,

   // array menu
   &horzHeaderParam,
   &vertHeaderParam,
   &sourceParam,
   &delayParam,
   &gainParam,
   &invertParam,
   &destParam,
   &transSelectParam,
   &transViewParam,
   &radioHeaderParamAlt,
   &radioSrcParamAlt,

   // numeric param menu page
   &dataSafeSetStartParam,
   &floatHeaderParam,
   &intHeaderParam,
   &ipHeaderParam,
   &floatTextParam,
   &floatHorzParam,
   &floatVertParamAlt,
   &floatSpinParam,
   &intTextParam,
   &intHorzParam,
   &intVertParamAlt,
   &intSpinParam,
   &ipAddressParam,
   &dataSafeSetStopParam,

   // extra array params
   &hlabHeaderParam,
   &vlabHeaderParam,
   &a1ArrayParam,
   &a2ArrayParam,
   &a3ArrayParam,
   &tabhParam,
   &tabvParam,

   // progress bar
   &intProgParam,
   &floatProgParam,

   // new string params
   &richSourceParam,
   &iconSourceParam,
   &richParam,
   &iconParam,
   &urlParam,

   // params for debug enable/disable
   &hideParam,
   &loginParam,
   &featureParam,

   // params for Data Safe
   &dataSafeSetDelayParam,
   &dataSafeSwVerParam,
};

/**
 *  Alternate list of params where some have different constraints (Ext)
 */
Param * const mfcParamsExt[] =
{
   // product menu
   &productParam,
   &supplierParam,
   &boardRevParam,
   &sernumParam,
   &softwareParam,

   // hardware menu
   &hwAlarmParam,
   &sigAlarmParam,
   &voltageParam,
   &currentParam,
   &rearModuleParam,
   &headroomParam,
   &ramParam,
   &eebankParam,
   &bootCountParam,

   // test menu
   &powerWatts,
   &loadCurrent,
   &logicCurrent,
   &tempSensor1,
   &tempSensor2,
   &tempSensor3,
   &tempSensor4,
   &refStatus1,
   &refStatus2,

   // setup menu
   &cardNameParam,
   &cardLockParam,
   &productViewParam,
   &supplierViewParam,
   &menuSelectParam,
   &paramSelectParam,

   // alarm menu
   &fracParam,
   &resetFracParam,
   &hws1Param,
   &hwenParam,
   &sig1Param,
   &sigenParam,

   // separators
   &horzTabParam,
   &vertTabParam,
   &radioTabParam,
   &separatorParam1,
   &separatorParam2,
   &separatorParam3,
   &separatorParam4,
   &separatorParam5,
   &separatorParam6,

   // choice menu
   &outputChanParamExt,
   &simpsonParam,
   &vRadioParamExt,
   &hRadioParam,
   &checkBoxParam,
   &toggleParam,
   &checkViewParam,
   &toggleViewParam,

   // array menu
   &horzHeaderParam,
   &vertHeaderParam,
   &sourceParam,
   &delayParam,
   &gainParam,
   &invertParam,
   &destParam,
   &transSelectParam,
   &transViewParam,
   &radioHeaderParam,
   &radioSrcParam,

   // numeric param menu page
   &dataSafeSetStartParam,
   &floatHeaderParam,
   &intHeaderParam,
   &ipHeaderParam,
   &floatTextParam,
   &floatHorzParamExt,
   &floatVertParam,
   &floatSpinParam,
   &intTextParam,
   &intHorzParam,
   &intVertParam,
   &intSpinParam,
   &ipAddressParam,
   &dataSafeSetStopParam,

   // extra array params
   &hlabHeaderParam,
   &vlabHeaderParam,
   &a1ArrayParam,
   &a2ArrayParam,
   &a3ArrayParam,
   &tabhParam,
   &tabvParam,

   // progress bar
   &intProgParam,
   &floatProgParam,

   // new string params
   &richSourceParam,
   &iconSourceParam,
   &richParam,
   &iconParam,
   &urlParam,

   // params for debug enable/disable
   &hideParam,
   &loginParam,
   &featureParam,

   // params for Data Safe
   &dataSafeSetDelayParam,
   &dataSafeSwVerParam,
};

#define numParams (sizeof(mfcParams) / sizeof(Param*))

/**
 *  External objects encoding long choice constraints
 */
ExternalObj * const ztcObjects[] =
{
   &outputChoiceObj,
   &gainRangeObj,
   &contentChoiceObj,
   &mainSWDownloadObj,
};

#define numObjects (sizeof(ztcObjects) / sizeof(ExternalObj*))

/**
 *  debug function to swap the param table on selection
 *  the purpose of this is to test the OGP_PARAM_CHANGED trap
 */
void selectParamTable(int select)
{
   if (select == PARAM_SELECT_READONLY)
      swapParams(mfcParamsRO, numParams);
   else if (select == PARAM_SELECT_ALTVIEW)
      swapParams(mfcParamsAlt, numParams);
   else if (select == PARAM_SELECT_EXTENDED)
      swapParams(mfcParamsExt, numParams);
   else
      swapParams(mfcParams, numParams);
}

/**
 *  initialize all the params on boot
 */
void initParams(void)
{
   initExtObjTable(ztcObjects, numObjects);
   initParamManager(mfcParams, numParams);
   addParamListener(reportToCan);
   addParamListener(reportToOsd);
}

