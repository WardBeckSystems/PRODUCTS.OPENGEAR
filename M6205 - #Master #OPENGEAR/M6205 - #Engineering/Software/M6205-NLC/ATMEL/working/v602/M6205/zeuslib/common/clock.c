// Filename: clock.c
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
// $Revision: 1.1 $ $Date: 2009/05/08 16:00:47 $                            
//                                                                          
// Description:
//      API for a simple system clock on the AVR.


#define USE_TIMER0

#include <ioCAN128v.h>
#include <macros.h>

#include "common/types.h"
#include "common/clock.h"

#pragma interrupt_handler timer_isr:iv_TIMER0_COMP

#define TICS_PER_SEC 1000   // one millisecond timer interval
#define TIMER_COUNT TCNT0   // for accurate system time
#define TIMER_TICK  8       // 8 microseconds per count

// stores the time in seconds
//Ali-Rem static unsigned long bootTime = 0;      // boot time in UT seconds
//Ali-Rem static unsigned long secSinceBoot = 0;  // time since boot in seconds
static unsigned int subsec = 0;         // millisecond counter
static unsigned int tickCount = 0;      // wrapping millisecond tick counter
static unsigned char sectick = 0;       // wrapping second tick counter
static ActionFunc tickFunc = NULL;      // function to call every clock tick

/**
 *  initialize the clock and set up the timer
 */
void clockInit(void)
{
   // configure the timer mode
   TCCR0A  = BIT(WGM01);

   // set the counter rate to CLK/64 = 125 kHz
   TCCR0A |= BIT(CS01) | BIT(CS00);

   // interrupt when count == 125 (every 1 millisecond)
   OCR0   = 124;

   // clear the counter
   TCNT0  = 0;

   // enable output compare match interrupt
   TIMSK0 = BIT(OCIE0A);
}

/**
 *  Basic Timer interrupt service routine.
 */
void timer_isr(void)
{
   tickCount++;
   subsec++;

//Ali-Add Start
   if (tickFunc != NULL)
      tickFunc();
//Ali-Add End 	  
}

/**
 *  get the subsec in millisecond
 */
static unsigned int getSubsec(void)
{
   unsigned int subSec_ui;
   char saveSREG = SREG;
   CLI();
   subSec_ui = subsec;
   SREG = saveSREG;
   return subSec_ui;
}

/**
 *  reset the subsec
 */
static void resetSubsec(void)
{
   char saveSREG = SREG;
   CLI();
   subsec = 0;
   SREG = saveSREG;
}

/**
 *  get the processor time in milliseconds
 */
unsigned int getTickCount(void)
{
   unsigned int count;
   char saveSREG = SREG;
   CLI();
   count = tickCount;
   SREG = saveSREG;
   return count;
}

/**
 *  Update the clock parameters.
 */
void updateClock(void)
{
   static uint16 prevTick = 0;
   uint16 ticks = getTickCount();
   uint16 subSec_ui = getSubsec();

   while (ticks != prevTick)
   {
      //prevTick++;
      prevTick = ticks;

      // every second, increment the main counter and wake up main
      if (subSec_ui >= TICS_PER_SEC)
      {
         //Ali-Rem secSinceBoot++;
         sectick++;
         resetSubsec();
      }

/*Ali-Rem Start       if (tickFunc != NULL)
         tickFunc(); //Ali-Rem End */
   }
}

/**
 * Install a function to be called every clock tick.
 */
void setTickHandler(ActionFunc handler)
{
   tickFunc = handler;
}

/**
 *  read the tick count in seconds.
 *  this wraps every 256 seconds but is useful for detecting timeouts.
 */
unsigned char getSecond(void)
{
   return sectick;
}

/**
 *  Set the clock to the nearest second.
 *  We just set the boot time, which is used as the offset in getClock().
 */
/* Ali-Rem Start void setClock(unsigned long time)
{
   bootTime = time - getUpTime();
} //Ali-Rem End */

/**
 *  read the clock time to the nearest second
 */
/*Ali-Rem Start unsigned long getClock(void)
{
   return bootTime + getUpTime();
} //Ali-Rem End */

/**
 *  read the time since bootup to the nearest second
 */
/*Ali-Rem Start unsigned long getUpTime(void)
{
   return secSinceBoot;
}//Ali-Rem End */

/**
 * retrieve the full clock reading into the structure provided
 */
/*Ali-Rem Start clock_t *getSystemTime(clock_t* info)
{
   unsigned long time; // seconds
   unsigned int  subs; // milliseconds
   unsigned int  frac; // timer counts

   // critical section to retrieve clock info
   if (info)
   {
      // critical section to retrieve clock info
      char saveSREG = SREG;
      updateClock();
      CLI();
      frac = TIMER_COUNT;
      time = secSinceBoot;
      subs = subsec;
      SREG = saveSREG;

      // save the info into the structure
      info->seconds = time + bootTime;
      info->micros  = subs * 1000L + frac * TIMER_TICK;
   }
   return info;
}//Ali-Rem End */

/**
 * find the time elapsed since start
 * start and timer may point to the same structure
 * returns pointer to timer
 */
/*Ali-Rem Start
clock_t *getElapsedTime(clock_t* timer, clock_t* start)
{
   clock_t now;

   if (timer != NULL && start != NULL)
   {
      getSystemTime(&now);
      timer->seconds = now.seconds - start->seconds;
      timer->micros  = now.micros  - start->micros;
      if (timer->micros < 0)
      {
         timer->micros += 1000000;
         timer->seconds--;
      }
   }
   else if (timer != NULL)
   {
      timer->seconds = 0;
      timer->micros  = 0;
   }

   return timer;
} //Ali-Rem End */

