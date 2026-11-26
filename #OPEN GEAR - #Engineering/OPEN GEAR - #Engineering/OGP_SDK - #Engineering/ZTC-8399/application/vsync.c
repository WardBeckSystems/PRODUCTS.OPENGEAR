// Filename: vsync.c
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
//      Functions to track vertical interrupt on INT0 and INT1.


#include <ioCAN128v.h>
#include <macros.h>
#include <stdio.h>

#include "common/types.h"
#include "common/checkarg.h"
#include "common/clock.h"
#include "vsync.h"

#pragma interrupt_handler vsync1_isr:iv_INT0
#pragma interrupt_handler vsync2_isr:iv_INT1

#define NTSC_MIN     15
#define NTSC_MAX     18

#define PAL_MIN      19
#define PAL_MAX      21

#define SYNC_TIMEOUT 30

#define MIN_COUNT     5
#define MAX_COUNT   255

#define REF_PORT    PORTC
#define REF_DIR     DDRC

// assert LOW to turn on
#define LED_ON(val)  (REF_PORT &= ~(val))
#define LED_OFF(val) (REF_PORT |=  (val))

// green LEDs on PC0 and PC2
const unsigned char greenLed[] =
{
   BIT(PC0),
   BIT(PC2)
};

// red LEDs on PC1 and PC2
const unsigned char redLed[] =
{
   BIT(PC1),
   BIT(PC3)
};

const char* refName[] =
{
   "none",
   "NTSC",
   "PAL"
};

// this keeps track of sync info for one channel
typedef struct
{
   unsigned char time;   // time of last vertical sync
   unsigned char type;   // reference type (NTSC/PAL)
   unsigned char count;  // number of intervals
} TickInfo;

// this keeps track of sync info for both channel
static TickInfo vtick[2] =
{
   { 0, 0, 0 },
   { 0, 0, 0 }
};

static unsigned int scount1 = 0, scount2 = 0;

/**
 *  Update the vertical sync info for the cpecific index.
 *  This just looks at the elapsed time since the last sync.
 *  If it agrees with the delta for the current signal type,
 *  it increments the sync counter.  Otherwise, it clears
 *  the signal type.
 */
static void updateVtick(unsigned char now, unsigned char index)
{
   // pointer to the sync info
   TickInfo *tick = &vtick[index];
   
   // milliseconds sinc last sync
   unsigned char delta = now - tick->time;
   
   // save the current time for next pass
   tick->time = now;
   
   // check for NTSC
   if (delta <= NTSC_MAX && delta >= NTSC_MIN)
   {
      if (tick->type != REF_TYPE_NTSC)
      {
         tick->count = 0;
      }
      tick->type = REF_TYPE_NTSC;
      if (tick->count < MAX_COUNT)
         tick->count++;
   }

   // check for PAL
   else if (delta <= PAL_MAX && delta >= PAL_MIN)
   {
      if (tick->type != REF_TYPE_PAL)
      {
         tick->count = 0;
      }
      tick->type = REF_TYPE_PAL;
      if (tick->count < MAX_COUNT)
         tick->count++;
   }
   
   // otherwise we have no sync
   else
   {
      tick->type = 0;
   }
}

/**
 *  Vsync 1 interrupt service routine.
 */
void vsync1_isr(void)
{
   // get the time from the clock
   unsigned char now = getTickCount();
   scount1++;
   updateVtick(now, 0);
}

/**
 *  Vsync 2 interrupt service routine.
 */
void vsync2_isr(void)
{
   // get the time from the clock
   unsigned char now = getTickCount();
   scount2++;
   updateVtick(now, 1);
}

/**
 *  initialize the sync detector (ignore id)
 */
void syncInit(uint8 id)
{
   flagUnusedArgument(id);
   
   // turn off all external interrupts
   EIMSK = 0;
   EICRA = 0;
   
   // set up INT0 to interrupt on the rising edge
   EICRA |= BIT(ISC01) | BIT(ISC00);
   
   // set up INT1 to interrupt on the rising edge
   EICRA |= BIT(ISC11) | BIT(ISC10);
   
   // enable the interrupts
   EIMSK |= BIT(INT0) | BIT(INT1);
   
   // output high on port D to turn off
   LED_OFF(greenLed[0] | redLed[0]);
   LED_OFF(greenLed[1] | redLed[1]);
   REF_DIR  |= greenLed[0] | redLed[0];
   REF_DIR  |= greenLed[1] | redLed[1];
}

/**
 *  check the sync for the specified channel
 */
static void syncTestChannel(unsigned char index)
{
   // pointer to the sync info
   TickInfo *tick = &vtick[index];
   
   // get the current time
   unsigned char now = getTickCount();
   
   // milliseconds sinc last sync
   unsigned char delta = now - tick->time;
   
   // temporary variable for tick type
   unsigned char tickType = tick->type;

   // time out if it is too long since last sync
   if (delta > SYNC_TIMEOUT)
   {
      tick->type = 0;
      tickType = 0;
   }
      
   // do not consider locked until we reach minimum count
   if (tick->count < MIN_COUNT)
      tickType = REF_TYPE_NONE;
      
   // use GREEN for NTSC
   if (tickType == REF_TYPE_NTSC)
   {
      LED_ON(greenLed[index]);
      LED_OFF(redLed[index]);
   }
   
   // use YELLOW for PAL
   else if (tickType == REF_TYPE_PAL)
   {
      LED_ON(greenLed[index]);
      LED_ON(redLed[index]);
   }
   
   // use OFF for no reference
   else
   {
      LED_OFF(greenLed[index]);
      LED_OFF(redLed[index]);
   }
} 

/**
 *  check the sync for both references
 */
void syncTest(void)
{
   syncTestChannel(0);
   syncTestChannel(1);
}

/**
 *  Print the sync status to the debug console.
 */
static const char* getRefName(unsigned char index)
{
   unsigned char refType = vtick[index].type;
   if (refType > REF_TYPE_PAL)
      refType = REF_TYPE_NONE;
   return refName[refType];
}

/**
 * return the reference type for reference 1.
 */
int getRef1Type(void)
{
   return vtick[0].type;
}

/** return the reference type for reference 2. */
int getRef2Type(void)
{
   return vtick[1].type;
}

/**
 *  Print the sync status to the debug console.
 */
void printSyncReport(void)
{
   cprintf("Ref1: %S  Ref2: %S\n", getRefName(0), getRefName(1));
}
