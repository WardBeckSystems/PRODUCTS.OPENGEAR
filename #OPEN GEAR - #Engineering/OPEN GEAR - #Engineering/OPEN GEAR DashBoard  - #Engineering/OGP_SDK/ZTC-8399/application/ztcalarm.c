// Filename: ztcalarm.c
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
//      Test software to set alarms.

 
#include "ztcalarm.h"
#include "params/alarmtable.h"
#include "params/intchoice.h"
#include "params/intparam.h"
#include "params/paramdef.h"

// choice constraint for boolean
const NamedChoice alarmValues[] = 
{
   {  0, "Clear" },
   {  1, "Set" }
};

static IntConstraint alarmChoice = MAKE_INT_CHOICE(alarmValues);

// choice constraint for boolean
const NamedChoice hwAlarmValues[] = 
{
   {  0, "OK" },
   {  1, "Warning" },
   {  2, "Error 1" },
   {  3, "Error 2" },
   {  4, "All state" },
   {  5, "None" },
};

static IntConstraint hwAlarmChoice = MAKE_INT_CHOICE(hwAlarmValues);

//===========================================================================//
// HW_test_1
static uint8 hw1 = 0;
void setHW1(int val)
{
   hw1 = val;
}
int getHW1(void)
{
   return hw1;
}

IntParam hw1IntParam =
{
   0,                   // default value
   getHW1,              // get function
   setHW1,              // set function
   &hwAlarmChoice       // constraint
};

Param hws1Param = 
{
   "HW test 1",         // name
   OID_HWTEST1,         // oid
   EETAG_NONE,          // tag
   ACCESS_READWRITE,    // access
   PRECISION_NONE,      // precision
   WIDGET_NONE,         // widget
   &intParamType,       // type
   &hw1IntParam         // type-specific content
};

//===========================================================================//
// HW_alarm_enable
static uint8 hwen = 0;
void setHWen(int val)
{
   hwen = val;
}
int getHWen(void)
{
   return hwen;
}

IntParam hwenIntParam =
{
   0,                   // default value
   getHWen,             // get function
   setHWen,             // set function
   &alarmChoice         // constraint
};

Param hwenParam = 
{
   "HW enable",         // name
   OID_HWENABLE,        // oid
   EETAG_NONE,          // tag
   ACCESS_READWRITE,    // access
   PRECISION_NONE,      // precision
   WIDGET_NONE,         // widget
   &intParamType,       // type
   &hwenIntParam        // type-specific content
};

//===========================================================================//
// HW_alarm - reports status of the above 4 values
const NamedAlarm hwAlarms[] =
{
   { 0, ALARM_GREEN,  "HW A-OK" },
   { 1, ALARM_YELLOW, "HW warning" },
   { 2, ALARM_RED,    "HW error 1" },
   { 3, ALARM_RED,    "HW error 2" },
};

static IntConstraint hwAlarmTable = MAKE_ALARM_TABLE(hwAlarms);

int getHWAlarm(void)
{
   int err = getHW1();
   if (err == 5)
      return 0;
   else if (err == 4)
      return 0x0f;
   else
      return 1 << getHW1();
}

IntParam hwAlarmIntParam =
{
   0,                   // default value
   getHWAlarm,          // get function
   NULL,                // set function
   &hwAlarmTable         // constraint
};

Param hwAlarmParam = 
{
   "HW status",         // name
   OID_HWALARM,         // oid
   EETAG_NONE,          // tag
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_NONE,         // widget
   &intParamType,       // type
   &hwAlarmIntParam     // type-specific content
};

//===========================================================================//
// sig_test_1
static uint8 sig1 = 0;
void setSig1(int val)
{
   sig1 = val;
}
int getSig1(void)
{
   return sig1;
}

IntParam sig1IntParam =
{
   0,                   // default value
   getSig1,             // get function
   setSig1,             // set function
   &alarmChoice         // constraint
};

Param sig1Param = 
{
   "Signal test 1",     // name
   OID_SIGTEST1,        // oid
   EETAG_NONE,          // tag
   ACCESS_READWRITE,    // access
   PRECISION_NONE,      // precision
   WIDGET_NONE,         // widget
   &intParamType,       // type
   &sig1IntParam        // type-specific content
};

//===========================================================================//
// sig_alarm_enable
static uint8 sigen = 0;
void setSigen(int val)
{
   sigen = val;
}
int getSigen(void)
{
   return sigen;
}

IntParam sigenIntParam =
{
   0,                   // default value
   getSigen,             // get function
   setSigen,             // set function
   &alarmChoice         // constraint
};

Param sigenParam = 
{
   "SIG enable",        // name
   OID_SIGENABLE,       // oid
   EETAG_NONE,          // tag
   ACCESS_READWRITE,    // access
   PRECISION_NONE,      // precision
   WIDGET_NONE,         // widget
   &intParamType,       // type
   &sigenIntParam       // type-specific content
};

static const char sigAlarms_1 [] = {0xE4,0xB8,0x8D,0xE7,0x9B,0xB8,0xE5,0xAE,0xB9,
                                    0xE7,0x9A,0x84,0xE8,0xBE,0x93,0xE5,0x85,0xA5,
									0xE6,0xA0,0xBC,0xE5,0xBC,0x8F, 0};

//===========================================================================//
// sig_alarm - reports status of the above 4 values
const NamedAlarm sigAlarms[] =
{
//   { 1, ALARM_YELLOW, "Incompatible input format" },
   { 1, ALARM_YELLOW, sigAlarms_1    },
   { 2, ALARM_YELLOW, "No reference" },
   { 3, ALARM_RED,    "No input signal" },
};

static IntConstraint sigAlarmTable = MAKE_ALARM_TABLE(sigAlarms);

int getSigAlarm(void)
{
   uint16 alarm = getSig1() << 1;
   if (getSigen())
      alarm |= ALARM_ENABLED;
   return alarm;
}

IntParam sigAlarmIntParam =
{
   0,                   // default value
   getSigAlarm,          // get function
   NULL,                // set function
   &sigAlarmTable         // constraint
};

Param sigAlarmParam = 
{
   "Signal status",     // name
   OID_SIGALARM,        // oid
   EETAG_NONE,          // tag
   ACCESS_READONLY,     // access
   PRECISION_NONE,      // precision
   WIDGET_NONE,         // widget
   &intParamType,       // type
   &sigAlarmIntParam    // type-specific content
};


