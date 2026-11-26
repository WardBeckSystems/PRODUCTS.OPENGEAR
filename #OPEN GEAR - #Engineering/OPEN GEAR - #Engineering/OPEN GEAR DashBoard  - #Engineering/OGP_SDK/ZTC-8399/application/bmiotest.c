// Filename: bmiotest.c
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
//      Functions to test rear module IO on demand from the function menu.


#include <stdio.h>

#include "common/types.h"
#include "common/clock.h"

#include "bmiotest.h"
#include "display.h"
#include "s2p.h"

// interval for cycling through LEDs
#define CYCLE_INTERVAL 200

// this is the last time we printed something
static uint8 lastUpdate = 0;

// this is the last time we changed channels
static uint8 lastTick = 0;

// this is the sequence for 10-BNC test
// these are counting order - subtract 1 for I/O pin
const uint8 bnc10[] =
{
   1, 2, 3, 4, 5, 6, 7, 8, 9, 10
};

// this is the sequence for 6-BNC plus 4*2 audio test
// these are counting order - subtract 1 for I/O pin
const uint8 bncAud[] =
{
   2, 4, 6, 8, 10, 9, 11, 12, 13, 14, 15, 16, 17, 18
};

/**
 *  turn on all I/O LEDs.
 */
void bmioTestAll(void)
{
   static uint8 pattern = 0x55;  // pattern of leds to activate
   uint8 leds[4];                // a buffer to store the pattern
   uint8 ix;                     // loop variable
   uint8 now = getSecond();      // current time in seconds
   
   pattern = ~pattern;
   for (ix = 0; ix < 4; ix++)
      leds[ix] = pattern;
   s2pWrite(leds);
   
   if (now != lastUpdate)
   {
      cwriteDisplay("I/O ALL ");
      lastUpdate = now;
   }
}

/**
 *  Cycle through a sequence of LEDs.
 */
static void cycleLeds(const char* display,
                      const uint8 *bncs,
                      uint8 maxBnc)
{
   static uint8 selected = 0;    // which led to activate

   uint8 tick = getTickCount();  // time in milliseconds
   uint8 now = getSecond();      // current time in seconds
   
   if (now != lastUpdate)
   {
      cwriteDisplay(display);
      lastUpdate = now;
   }
   
   if (tick - lastTick >= CYCLE_INTERVAL)
   {
      selected %= maxBnc;
      s2pWriteBit(bncs[selected] - 1);

      lastTick = tick;
      selected++;
   }
}

/**
 *  Cycle through the 10-BNC LED outputs.
 */
void bmioCycleBncs(void)
{
   cycleLeds("I/O 10-B", bnc10, sizeof(bnc10)/sizeof(uint8));
}

/**
 *  Cycle through the 6-BNC + 4-Audio LED outputs.
 */
void bmioCycleBncAndAudio(void)
{
   cycleLeds("I/O 6+4 ", bncAud, sizeof(bncAud)/sizeof(uint8));
}

/**
 *  Turn all of the BMIO LEDs off.
 */
void bmioAllOff(void)
{
   s2pClear();
}


