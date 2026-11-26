// Filename: testfunc.c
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
//      Functions to display info based on the selected position of the
//      rotary switch.


#include "common/types.h"
#include "common/clock.h"

#include "adctest.h"
#include "display.h"
#include "rotary.h"
#include "stattest.h"
#include "temptest.h"
#include "bmiotest.h"

// how often to run
#define TEST_INTERVAL 50

// this is a placeholder for undefined tests
void doNothing(void);

// all test function handlers must follow this prototype
typedef void (*TestFunction)(void);

typedef struct
{
   TestFunction run;   // function to run when selected
   TestFunction stop;  // function to run when deselected
} TestEntry;

// this is the array of test functions
const TestEntry testmenu[] =
{
   { showSlotID,               NULL },            // position 0
   { showAvgPower,             NULL },            // position 1
   { showSlotAndCurrent,       NULL },            // position 2
   { showRawAdc,               NULL },            // position 3
   { bmioTestAll,              bmioAllOff },      // position 4
   { bmioCycleBncs,            bmioAllOff },      // position 5
   { bmioCycleBncAndAudio,     bmioAllOff },      // position 6
   { runStatusTest,            stopStatusTest },  // position 7
   { runErrorTest,             stopErrorTest },   // position 8
   { doNothing,                NULL },            // position 9
   { cycleTemperature,         NULL },            // position A
   { showTemperature1,         NULL },            // position B
   { showTemperature2,         NULL },            // position C
   { showTemperature3,         NULL },            // position D
   { showTemperature4,         NULL },            // position E
   { showMaxTemperature,       NULL }             // position F
};

#define TESTCOUNT (sizeof(testmenu)/sizeof(TestEntry))

// keep track of what function was selected before
static unsigned char prevSelection = 0;

/** clears the display */
void doNothing(void)
{
   clearDisplay();
}

/**
 *  Run a test function and update the LED display
 */
void doTestFunction(void)
{
   unsigned char selected = readRotarySwitch();

   // if we changed selection, reset to stage 0
   if (selected != prevSelection && prevSelection < TESTCOUNT)
   {
      TestFunction func = testmenu[prevSelection].stop;
      if (func)
         func();
   }
   prevSelection = selected;
      
   // if it is a valid selection, run the test function
   if (selected < TESTCOUNT)
   {
      TestFunction func = testmenu[selected].run;
         
      if (func)
         func();
      else
         clearDisplay();
   }
} 
