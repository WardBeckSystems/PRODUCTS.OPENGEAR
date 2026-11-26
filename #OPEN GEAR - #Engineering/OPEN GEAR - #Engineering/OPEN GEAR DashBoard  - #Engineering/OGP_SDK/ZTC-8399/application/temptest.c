// Filename: temptest.c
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
//      Functions to display temperature values on the front LED display.


#include <stdio.h>

#include "common/clock.h"

#include "display.h"
#include "lm86drv.h"
#include "temptest.h"

// this is the last time we printed something
static unsigned char lastUpdate = 0;

#define MAX_SENSOR 4

// the pad number for each measurement
const unsigned char padNumber[MAX_SENSOR] = { 10, 11, 3, 20 };

/**
 *  display the temperature for the specified sensor
 */
static void displayTemperature(unsigned char sensor)
{
   char display[12];   // where to format display output

   sensor %= MAX_SENSOR;
   csprintf(display, "Temp%d%3d", sensor + 1, lm86ReadTemp(sensor));
   writeDisplay(display);
}
   
/**
 *  show the temperature from the specified sensor.
 */
static void showTemperature(unsigned char sensor)
{
   unsigned char now = getSecond();  // current time in seconds
   
   if (now != lastUpdate)
   {
      displayTemperature(sensor);
      lastUpdate = now;
   }
}

/**
 *  cycle through the temperature sensors.
 */
void cycleTemperature(void)
{
   static unsigned char sensor = 0;  // which sensor to display
   unsigned char now = getSecond();  // current time in seconds
   
   if (now != lastUpdate)
   {
      sensor = (sensor + 1) % MAX_SENSOR;
      displayTemperature(sensor);
      lastUpdate = now;
   }
}

/**
 *  show the maximum temperature at any time.
 */
static unsigned char findMaxTemperature(void)
{
   unsigned char sensor  = 0;       // loop variable 
   unsigned char maxchan = 0;       // hottest channel found
   char maxtemp = lm86ReadTemp(0);  // max temperature
   
   // find the maximum temperature
   for (sensor = 1; sensor < MAX_SENSOR; sensor++)
   {
      char temp = lm86ReadTemp(sensor);
      if (temp > maxtemp)
      {
         maxchan = sensor;
         maxtemp = temp;
      }
   }
   return maxchan;
}

/**
 *  show the maximum temperature at any time.
 */
void showMaxTemperature(void)
{
   unsigned char now = getSecond();  // current time in seconds
   char display[12];                 // where to format display output
   
   if (now != lastUpdate)
   {
      unsigned char sensor = findMaxTemperature();
      csprintf(display, "TMAX%d%3d", sensor + 1, lm86ReadTemp(sensor));
      writeDisplay(display);
      lastUpdate = now;
   }
}

/**
 *  show the temperature at sensor 1.
 */
void showTemperature1(void)
{
   showTemperature(0);
}

/**
 *  show the temperature at sensor 2.
 */
void showTemperature2(void)
{
   showTemperature(1);
}

/**
 *  show the temperature at sensor 3.
 */
void showTemperature3(void)
{
   showTemperature(2);
}

/**
 *  show the temperature at sensor 4.
 */
void showTemperature4(void)
{
   showTemperature(3);
}

/**
 *  Print the temperatures to the debug console.
 */
void printTemperatureReport(void)
{
   cprintf("T1:%3d  T2:%3d  T3:%3d  T4:%3d\n",
           lm86ReadTemp(0),
           lm86ReadTemp(1),
           lm86ReadTemp(2),
           lm86ReadTemp(3));
}

