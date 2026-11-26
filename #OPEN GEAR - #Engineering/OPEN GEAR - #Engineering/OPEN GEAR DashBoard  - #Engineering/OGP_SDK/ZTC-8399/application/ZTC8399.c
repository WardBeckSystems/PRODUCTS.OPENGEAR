// Filename: ZTC8399.c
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
//      Main application for the Zeus Test Card.
//      Built with ImageCraft ICCAVR compiler v 7.00A


#include <ioCAN128v.h>
#include <macros.h>

// system includes
#include <stdlib.h>
#include <stdio.h>
#include <string.h>

// includes from ZeusAVR common
#include "common/adclib.h"
#include "common/checkarg.h"
#include "common/clock.h"
#include "common/command.h"
#include "common/gearos.h"
#include "common/leds.h"
#include "common/menufun.h"
#include "common/ogp.h"
#include "common/product.h"
#include "common/stackchk.h"
#include "common/timers.h"
#include "common/wdgavr.h"

#include "framework/cansetup.h"

// includes from this project
#include "adctest.h"
#include "cmdfuncs.h"
#include "stattest.h"
#include "testfunc.h"
#include "testparams.h"
#include "temptest.h"
#include "vsync.h"
#include "ztcmenus.h"
#include "ztcmib.h"
#include "ztcparams.h"
#include "ztcstatus.h"
#include "ztctasks.h"

// structure for holding menu info
const MenuItem menu[] =
{
   { &showVersion,  "ver",    "show the software version" },
   { showInfo,      "info",   "display product info" },
   { &showADC,      "adc",    "sample the ADC" },
   { &setTime,      "time",   "show the current time" },
   { &showTemp,     "temp",   "display temperature readings" },
   { &setLed,       "led",    "turn leds on or off" },
   { &setReport,    "report", "toggle status reporting on or off" },
   { &showText,     "text",   "display text on LED display" },
   { &doS2P,        "s2p",    "output a value on the shift register" },
   { &pokeMem,      "poke",   "set a value in memory" },
   { &displayMem,   "dump",   "display memory content" },
   { &showCanErr,   "canerr", "display CAN error count (0 to clear)" },
   { &setDelay,     "sdly",   "set the data safe set delay" },
   { &getSetDelay,  "gdly",   "get the data safe set delay" },
};
#define MENUSIZE (sizeof(menu)/sizeof(MenuItem))

/** initialize all ports to inputs */
void initPorts(void)
{
   DDRA = 0;
   DDRB = 0;
   DDRC = 0;
   DDRD = 0;
   DDRE = 0;
   DDRF = 0;
   DDRG = 0;
   LED_PORT = 0;
}

/** this is the main test loop */
void main(void)
{
   RAMPZ = 0;
   
   // Set the watchdog to 1 second
   wdgEnable(WDT_1000MS);

   // turn on the power LED
   initPorts();
   setPowerLed();

   // Initialize the system clock
   clockInit();

   // initialize the CAN bus
   setupCan();

   // Enable interrupts
   SEI();

   // set up the product info
   setBaseProductInfo("Ross Video Ltd.",
                      "ZTC-8399",
                      "Zeus Test Card",
                      "27399.1.1.15",
                      MAIN_SOFTWARE);

   // initialize all parameters to defaults
   initParams();
   incrementBootCount();

   // initialize remote and local menus
   initMenus();

   // initialize the SNMP tables
   initZtcMib();

   // initialize the status monitor
   initZtcMonitor();

   // initialize the command line menu
   initCliMenu(menu, MENUSIZE);
   initStackCheck();
   showVersion(0, NULL);

   // Initialize the OS
   initZtcTasks();

   // ready to go - turn off the alarm led
   clearAlarmLed();

   // notify the control system that we have restarted
   ogpSendRestartTrap();

   // now just run the OS
   osRun();
}
