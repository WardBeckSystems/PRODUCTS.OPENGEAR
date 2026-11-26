// Filename: ztcOgpMsgHandler.c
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
//      Handles OGP__PARAM_REPORT


#include <stdio.h>
#include <string.h>

#include "common/binio.h"
#include "common/checkarg.h"
#include "common/ogpdef.h"
#include "params/oids.h"
#include "framework/cansetup.h"
#include "testparams.h"


/**
 *  handle the OGP_REPORT_PARAM message
 */
void rxParamReport(uint8 source, uint8 dest, uint8 msg,
                   unsigned int len, unsigned char *data)
{
   flagUnusedArgument(source);
   flagUnusedArgument(msg);
   
   if (dest == OGP_ADDR_BCAST && len >= 5)
   {
      uint16 oid = readUint(&data[1]);
      uint8 size = data[3];
	  uint16 doorState = 0;  
      
      if (oid == OID_FAN_DOOR_STATE)
      {	     
	     if (size == sizeof(uint8))
		 {
		    doorState = data[4];
		 }
		 else if (size == sizeof(uint16))
		 {
		    doorState = readUint(&data[4]);		 
		 }
		 if (doorState != 0)
		 {
   			setFanDoorState (doorState);
			if (doorState == 2)
			{
		       cprintf ("Rx Door state: Open\n");
			}
			else
			{ 
		       cprintf ("Rx Door state: Closed\n");
			}
		 }
      }
   }  
}

#define SECSPERMIN	60L
#define MINSPERHOUR	60L
#define HOURSPERDAY	24L
#define SECSPERHOUR	(SECSPERMIN * MINSPERHOUR)
#define SECSPERDAY	(SECSPERHOUR * HOURSPERDAY)
#define DAYSPERWEEK	7
#define MONSPERYEAR	12

#define YEAR_BASE	1900
#define EPOCH_YEAR      1970
#define EPOCH_WDAY      4
#define EPOCH_YEARS_SINCE_LEAP 2
#define EPOCH_YEARS_SINCE_CENTURY 70
#define EPOCH_YEARS_SINCE_LEAP_CENTURY 370

#define isleap(y) ((((y) % 4) == 0 && ((y) % 100) != 0) || ((y) % 400) == 0)

static const uint8 mon_lengths[2][MONSPERYEAR] = {
  {31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31},
  {31, 29, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31}
} ;

static const uint16 year_lengths[2] = {
  365,
  366
};

static void printLongSecs (uint32 longsecs, uint16 millisecs)
{
   uint32 days, rem;
   uint16 y, yleap;
   uint8 mon, day, hour, min, sec;
   
   days = longsecs / SECSPERDAY;
   rem  = longsecs % SECSPERDAY;
   
   hour = (uint8)(rem / SECSPERHOUR);
   rem  %= SECSPERHOUR;
   min = (uint8)(rem / SECSPERMIN);
   sec = (uint8)(rem % SECSPERMIN);
   
   y = EPOCH_YEAR;
   {
      for (;;)
	  {
	     yleap = isleap(y);
	     if (days < year_lengths[yleap])
	       break;
	     y++;
	     days -= year_lengths[yleap];
	  }
   }
   
   for (mon = 0; days >= mon_lengths[yleap][mon]; ++mon)
     days -= mon_lengths[yleap][mon];
   mon ++;	 	 
   day = days + 1;
   cprintf ("OGP Time: %04u-%02u-%02u %02u:%02u:%02u.%03u\n", 
            y, mon, day, hour, min, sec, millisecs);   
}

void rxOgpTime (uint8 source, uint8 dest, uint8 msg, uint16 len,
                unsigned char *data)
{
   flagUnusedArgument(source);
   flagUnusedArgument(msg);
   
   if (dest == OGP_ADDR_BCAST && len == 8)
   {
      uint32 longsecs;
	  uint16 millisecs;
	  longsecs = readUlong(&data[0]);
	  millisecs = readUint (&data[4]);
	  printLongSecs(longsecs, millisecs); 
   }
}

