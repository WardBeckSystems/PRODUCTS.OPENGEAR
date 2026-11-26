// Filename: alarmtable.c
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
// $Revision: 1.1 $ $Date: 2009/05/08 16:00:55 $                            
//                                                                          
// Description:
//      Alarm report look-up table.

 
#include <stdio.h>
#include <string.h>

#include "common/binio.h"
#include "params/alarmtable.h"
#include "params/paramdef.h"

// hack - do not encode more than 220 bytes when encoding with param 
#define MAX_ALARM_TABLE_BYTE_COUNT 220

/**
 *  alarms are read only, so validity check for set always returns FALSE
 */
static boolean isAlarmSettingValid(IntConstraint *this, int val)
{
   val = (int) this; // mask compiler warnings
   return 0;
}

/**
 *  alarms are read only, so increment does nothing
 */
static int adjustAlarmSetting(IntConstraint *this, int val, int delta)
{
   val = (int) this; // mask compiler warnings
   delta = 0;
   return 0;
}

/**
 *  writes the int to the buffer provided and returns the length
 */
static char* writeAlarmsToString(IntConstraint *this, int val, char* buff)
{
   const NamedAlarm *alarms = (const NamedAlarm*) this->cdata;
   uint16 alarmBits = val; 
   uint8  numAlarms = this->length;
   uint8  severity = ALARM_OK;
   uint8  worst = numAlarms;
   uint8 ix;  // loop counter

   char*  pbuf = buff;

   // make sure the string is empty
   pbuf[0] = 0;   
   
   // first find worst severity
   for (ix = 0; ix < numAlarms; ix++)
   {
      const NamedAlarm *alarm = &alarms[ix];
      if ((alarmBits >> alarm->shift) & 0x01)
      {
         if (alarm->severity > severity)
         {
            severity = alarm->severity;
            worst = ix;
         }
      }
   }
   
   // display the most severe error, or OK
   if (worst < numAlarms)
      csprintf(pbuf, "%S", alarms[worst].name);
   else
      csprintf(pbuf, "%S", "OK");
      
   return buff;
}

/**
 *  writes the table to the buffer provided and returns the length
 */
static uint8 encodeAlarmTable(IntConstraint *this, char* buff)
{
   const NamedAlarm *alarms = (const NamedAlarm*) this->cdata; 
   int numAlarms = this->length;
   int ix;
   int offset;
   
   buff[0] = ALARM_TABLE;
   buff[1] = 0;
   buff[2] = numAlarms;
   
   offset = 3;

   for (ix = 0; ix < numAlarms; ix++)
   {
      const NamedAlarm *alarm = &alarms[ix];
      int namelen = cstrlen(alarm->name) + 1;
      buff[offset] = alarm->shift;
      offset++;
      buff[offset] = alarm->severity;
      offset++;
      buff[offset] = namelen;
      offset++;
      cstrcpy(&buff[offset], alarm->name);
      offset += namelen;
   }
   
   // write in the total length excluding type and length
   buff[1] = offset - 2;
   
   // set frag to 0 to mark the end
   return offset;
}

/**
 *  writes part of the constraint to the buffer and returns the length
 *  /param this - constraint to be encoded
 *  /param frag - which fragment to write (modified on return)
 *  /param buff - place to encode the constraint
 *  /param maxlen - maximum number of bytes to write
 */
static uint8 encodeAlarmTablePart(IntConstraint *this, uint16 *frag,
                                  char* buff, uint16 maxlen)
{
   maxlen = 0;
   if (*frag == 0)
   {
      return encodeAlarmTable(this, buff);
   }
   else
   {
      *frag = 0;
      return 0;
   }
}

/**
 *  create an instance of this type for use by all instances of IntChoice.
 */
IntConstraintType alarmTableType =
{
   CHOICE_CONSTRAINT,      // what type of constraint is it
   isAlarmSettingValid,    // test if value is OK
   writeAlarmsToString,    // write formatted value as a string
   adjustAlarmSetting,     // adjust value up or down
   encodeAlarmTablePart,   // encode part of the constraint to a buffer
   encodeAlarmTable        // encode the constraint to a buffer
};