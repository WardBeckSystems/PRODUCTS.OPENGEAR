// Filename: testparams.h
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
// $Revision: 1.1 $ $Date: 2009/05/08 16:00:42 $                            
//                                                                          
// Description:
//      Some parameters to test the database.


#ifndef __TESTDPARAMS_H
#define __TESTDPARAMS_H

#include "params/param.h"
#include "params/extobj.h"

// param selection
#define PARAM_SELECT_NORMAL    0
#define PARAM_SELECT_ALTVIEW   1
#define PARAM_SELECT_EXTENDED  2
#define PARAM_SELECT_READONLY  3
#define PARAM_SELECT_COUNT     4

/**
 *  This module just provides access to parameters defined in testparams.c.
 */
extern Param productViewParam;
extern Param supplierViewParam;

extern Param fracParam;
extern Param resetFracParam;
extern Param cardNameParam;

extern Param powerWatts;
extern Param loadCurrent;
extern Param logicCurrent;
extern Param tempSensor1;
extern Param tempSensor2;
extern Param tempSensor3;
extern Param tempSensor4;

extern Param refStatus1;
extern Param refStatus2;
extern Param bootCountParam;
extern Param outputChanParam;

extern Param horzTabParam;
extern Param vertTabParam;
extern Param radioTabParam;
extern Param separatorParam1;
extern Param separatorParam2;
extern Param separatorParam3;
extern Param separatorParam4;
extern Param separatorParam5;
extern Param separatorParam6;

// params for choice page
extern Param simpsonParam;
extern Param vRadioParam;
extern Param hRadioParam;
extern Param checkBoxParam;
extern Param toggleParam;
extern Param checkViewParam;
extern Param toggleViewParam;

// params for array page
extern Param horzHeaderParam;
extern Param vertHeaderParam;
extern Param radioHeaderParam;
extern Param sourceParam;
extern Param delayParam;
extern Param gainParam;
extern Param invertParam;
extern Param destParam;
extern Param radioSrcParam;
extern Param transSelectParam;
extern Param transViewParam;

// params for debug enable/disable
extern Param hideParam;
extern Param loginParam;
extern Param featureParam;

// params for the numeric page
extern Param floatHeaderParam;
extern Param intHeaderParam;
extern Param ipHeaderParam;
extern Param floatTextParam;
extern Param floatHorzParam;
extern Param floatVertParam;
extern Param floatSpinParam;
extern Param intTextParam;
extern Param intHorzParam;
extern Param intVertParam;
extern Param intSpinParam;
extern Param ipAddressParam;
extern Param ipAddressArrayParam;

// alternate params that are read only
extern Param simpsonParamRO;
extern Param sourceParamRO;
extern Param invertParamRO;
extern Param delayParamRO;

// alternate params with modified widget
extern Param floatVertParamAlt;
extern Param intVertParamAlt;
extern Param radioHeaderParamAlt;
extern Param radioSrcParamAlt;

// alternate params with modified constraint
extern Param floatHorzParamExt;
extern Param vRadioParamExt;
extern Param outputChanParamExt;

// menu and parameter selection
extern Param menuSelectParam;
extern Param paramSelectParam;

// external objects
extern ExternalObj outputChoiceObj;
extern ExternalObj gainRangeObj;
extern ExternalObj contentChoiceObj;
extern ExternalObj mainSWDownloadObj;

// array examples
extern Param hlabHeaderParam;
extern Param vlabHeaderParam;
extern Param a1ArrayParam;
extern Param a2ArrayParam;
extern Param a3ArrayParam;
extern Param tabhParam;
extern Param tabvParam;
extern Param chanNameStrParam;
extern Param chanNameStrVerParam;
extern Param chanNameStrVerHiddenParam;
extern Param vertHeaderUpdateParam;
extern Param vertTabUpdateParam;
extern Param textAreaSourceParam;

// progress bar
extern Param intProgParam;
extern Param floatProgParam;

// new string params
extern Param richSourceParam;
extern Param iconSourceParam;
extern Param richParam;
extern Param iconParam;
extern Param urlParam;

extern Param fanDoorParam;

// Data Safe parameter test
extern Param fileDownloadParam;

// Test Data Safe reserved OIDs
extern Param dataSafeSetDelayParam;
extern Param dataSafeSetStartParam;
extern Param dataSafeSetStopParam;
extern Param dataSafeSwVerParam;

extern Param psbTestParam;

void incrementBootCount(void);
void trimRadio(void);
void trimAzimuth(void);
void setFanDoorState (int state);

void setDataSafeSetDelay(int val_i);
int  getDataSafeSetDelay(void);

#endif
