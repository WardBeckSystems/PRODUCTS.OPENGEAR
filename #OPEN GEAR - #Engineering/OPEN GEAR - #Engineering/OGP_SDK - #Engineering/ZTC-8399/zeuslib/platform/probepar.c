// Filename: probepar.c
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
// $Revision: 1.1 $ $Date: 2009/05/08 16:00:59 $                            
//                                                                          
// Description:
//      This includes some standard parameters.


#include "params/intparam.h"
#include "params/paramdef.h"
#include "params/oids.h"

#include "platform/probe.h"
#include "platform/calibrate.h"
#include "platform/pllcheck.h"
#include "platform/probepar.h"

// EE tags associated with each persistent param
#define TAG_CALIBRATE       OID_CALIBRATE
#define TAG_TRIM_INTERVAL   OID_TRIM_INTERVAL
#define TAG_TRIMWARN_TIME   OID_TRIMWARN_TIME
#define TAG_FPGAPROBE0      OID_FPGAPROBE0
#define TAG_FPGAPROBE1      OID_FPGAPROBE1
#define TAG_FPGAPROBE2      OID_FPGAPROBE2
#define TAG_FPGAPROBE3      OID_FPGAPROBE3
#define TAG_FPGAPROBE4      OID_FPGAPROBE4
#define TAG_FPGAPROBE5      OID_FPGAPROBE5
#define TAG_GS1560APROBE0   OID_GS1560APROBE0
#define TAG_GS1532PROBE0    OID_GS1532PROBE0

//===========================================================================//
// test probes settings for debug purposes
#ifdef  __PROBE_INCLUDE_

IntParam fpgaProbe0IntParam =
{
   0,                   // default value
   getFpgaProbe0,       // get function
   setFpgaProbe0,       // set function
   NULL                 // constraint
};

Param fpgaProbe0Param =
{
   "FPGA Probe0",       // name
   OID_FPGAPROBE0,      // oid
   TAG_FPGAPROBE0,      // tag
   ACCESS_READWRITE,    // access
   PRECISION_NONE,      // precision
   WIDGET_NONE,         // widget
   &intParamType,       // type
   &fpgaProbe0IntParam  // type-specific content
};

IntParam fpgaProbe1IntParam =
{
   0,                   // default value
   getFpgaProbe1,       // get function
   setFpgaProbe1,       // set function
   NULL                 // constraint
};

Param fpgaProbe1Param =
{
   "FPGA Probe1",       // name
   OID_FPGAPROBE1,      // oid
   TAG_FPGAPROBE1,      // tag
   ACCESS_READWRITE,    // access
   PRECISION_NONE,      // precision
   WIDGET_NONE,         // widget
   &intParamType,       // type
   &fpgaProbe1IntParam  // type-specific content
};

IntParam fpgaProbe2IntParam =
{
   0,                   // default value
   getFpgaProbe2,       // get function
   setFpgaProbe2,       // set function
   NULL                 // constraint
};

Param fpgaProbe2Param =
{
   "FPGA Probe2",       // name
   OID_FPGAPROBE2,      // oid
   TAG_FPGAPROBE2,      // tag
   ACCESS_READWRITE,    // access
   PRECISION_NONE,      // precision
   WIDGET_NONE,         // widget
   &intParamType,       // type
   &fpgaProbe2IntParam  // type-specific content
};

IntParam fpgaProbe3IntParam =
{
   0,                   // default value
   getFpgaProbe3,       // get function
   setFpgaProbe3,       // set function
   NULL                 // constraint
};

Param fpgaProbe3Param =
{
   "FPGA Probe3",       // name
   OID_FPGAPROBE3,      // oid
   TAG_FPGAPROBE3,      // tag
   ACCESS_READWRITE,    // access
   PRECISION_NONE,      // precision
   WIDGET_NONE,         // widget
   &intParamType,       // type
   &fpgaProbe3IntParam  // type-specific content
};

IntParam fpgaProbe4IntParam =
{
   0,                   // default value
   getFpgaProbe4,       // get function
   setFpgaProbe4,       // set function
   NULL                 // constraint
};

Param fpgaProbe4Param =
{
   "FPGA Probe4",       // name
   OID_FPGAPROBE4,      // oid
   TAG_FPGAPROBE4,      // tag
   ACCESS_READWRITE,    // access
   PRECISION_NONE,      // precision
   WIDGET_NONE,         // widget
   &intParamType,       // type
   &fpgaProbe4IntParam  // type-specific content
};

IntParam fpgaProbe5IntParam =
{
   0,                   // default value
   getFpgaProbe5,       // get function
   setFpgaProbe5,       // set function
   NULL                 // constraint
};

Param fpgaProbe5Param =
{
   "FPGA Probe5",       // name
   OID_FPGAPROBE5,      // oid
   TAG_FPGAPROBE5,      // tag
   ACCESS_READWRITE,    // access
   PRECISION_NONE,      // precision
   WIDGET_NONE,         // widget
   &intParamType,       // type
   &fpgaProbe5IntParam  // type-specific content
};   

IntParam DeserialProbe0IntParam =                           
{                                                       
   0,                   // default value                
   getGS1560aProbe0,     // get function                 
   setGS1560aProbe0,     // set function                 
   NULL                 // constraint                   
};                                                      
                                                        
Param DeserialProbe0Param =                                
{                                                       
   "Deserializer Probe 0",  // name                         
   OID_GS1560APROBE0,       // oid                         
   TAG_GS1560APROBE0,       // tag                         
   ACCESS_READWRITE,        // access                       
   PRECISION_NONE,          // precision                    
   WIDGET_NONE,             // widget                       
   &intParamType,           // type                         
   &DeserialProbe0IntParam  // type-specific content        
};                                                      

IntParam SerialProbe0IntParam =                           
{                                                       
   0,                     // default value                
   getGS1532Probe0,       // get function                 
   setGS1532Probe0,       // set function                 
   NULL                   // constraint                   
};                                                      
                                                        
Param SerialProbe0Param =                                
{                                                       
   "Serializer Probe 0",  // name                         
   OID_GS1532PROBE0,      // oid                         
   TAG_GS1532PROBE0,      // tag                         
   ACCESS_READWRITE,      // access                       
   PRECISION_NONE,        // precision                    
   WIDGET_NONE,           // widget                       
   &intParamType,         // type                         
   &SerialProbe0IntParam  // type-specific content        
};   
#endif   // #ifdef  __PROBE_INCLUDE_

// calibration parameter
IntParam CalibrateIntParam =                           
{                                                       
   0,                   // default value                
   getCalibrate,        // get function                 
   setCalibrate,        // set function                 
   NULL                 // constraint                   
};                                                      
                                                        
Param CalibrateParam =                                
{                                                       
   "Calibrate",         // name                         
   OID_CALIBRATE,       // oid                         
   TAG_CALIBRATE,       // tag                         
   ACCESS_READWRITE,    // access                       
   PRECISION_NONE,      // precision                    
   WIDGET_NONE,         // widget                       
   &intParamType,       // type                         
   &CalibrateIntParam   // type-specific content        
};   

// pll trim interval
IntParam trimIntervalIntParam =                           
{                                                       
   PLL_TRIM_INTERVAL,   // default value                
   getPllTrimInterval,  // get function                 
   setPllTrimInterval,  // set function                 
   NULL                 // constraint                   
};                                                      
                                                        
Param trimIntervalParam =                                
{                                                       
   "Pll Trim",          // name                         
   OID_TRIM_INTERVAL,   // oid                         
   TAG_TRIM_INTERVAL,   // tag                         
   ACCESS_READWRITE,    // access                       
   PRECISION_NONE,      // precision                    
   WIDGET_NONE,         // widget                       
   &intParamType,       // type                         
   &trimIntervalIntParam     // type-specific content        
};   

//===========================================================================//
// reference trim warning timeout
IntParam trimWarnIntParam =                           
{                                                       
   TRIM_WARN_TIMEOUT,   // default value                
   getTrimWarnTimeout,  // get function                 
   setTrimWarnTimeout,  // set function                 
   NULL                 // constraint                   
};                                                      
                                                        
Param trimWarnParam =                                
{                                                       
   "Trim warn timeout", // name                         
   OID_TRIMWARN_TIME,   // oid                         
   TAG_TRIMWARN_TIME,   // tag                         
   ACCESS_READWRITE,    // access                       
   PRECISION_NONE,      // precision                    
   WIDGET_NONE,         // widget                       
   &intParamType,       // type                         
   &trimWarnIntParam    // type-specific content        
};   

