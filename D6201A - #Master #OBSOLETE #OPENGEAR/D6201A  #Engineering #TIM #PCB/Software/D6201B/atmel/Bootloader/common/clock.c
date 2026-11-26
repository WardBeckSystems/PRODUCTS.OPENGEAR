// Filename: clock.c
// Project: OGP-SDK-AVR openGear AVR Software Development Kit for the Bootloader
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
// $Revision: 1.1 $ $Date: 2009/05/08 16:00:41 $                            
//                                                                          
// Description:
//      Simple system clock, using basic timer 0.


#include <ioCAN128v.h>
#include <macros.h>

#include "common/types.h"
#include "common/clock.h"

#pragma interrupt_handler timer_isr:iv_TIMER0_COMP

#define TICS_PER_SEC 1000

// stores the time in seconds
static unsigned int subsec = 0;
static unsigned int tickCount = 0;
static unsigned char sectick = 0;

#define TIMER_COUNT TCNT0
#define TIMER_TICK  8  // 8 microseconds per count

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
   // enable the overflow interrupt
   TIMSK0 = BIT(OCIE0A);
}

/**
 *  Basic Timer interrupt service routine.
 *  This modifies the SR for main to exit LPM3 mode.
 */
void timer_isr(void)
{
   tickCount++;
   subsec++;
  
   // every second, increment the main counter and wake up main
   if (subsec >= TICS_PER_SEC)
   {
      sectick++;
      subsec = 0;
   }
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
 *  get the processor time in milliseconds
 *  This wraps every 1000 milliseconds,
 *  but it is useful for detecting short timeouts.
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

