// Filename: pllcheck.c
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
// $Revision: 1.1 $ $Date: 2009/05/08 16:00:59 $                            
//                                                                          
// Description:
//      This adjusts the CG0 PLL slowly to meet jitter spec.


#include "common/types.h"
#include "common/errlog.h"
#include "common/timers.h"
#include "platform/gs4911.h"
#include "platform/pllcheck.h"

#include <stdio.h>
#include <stdlib.h>

// current trim setting (steps from default)
static OneShot  pllmsg;

// interval between trim adjustments, in seconds
static uint8 trimInterval = PLL_TRIM_INTERVAL;

// the reference trim warning timeout in seconds
static uint8 trimWarnTimeout = TRIM_WARN_TIMEOUT;

// the state of the oneshot timer
static uint8 trimTimer = TIMER_IDLE;

// current trim setting (steps from default)
static uint8 trimLevel = 0;

// maximum steps to trim
static uint8 trimMax = PLL_TRIM_SD;

// indicates if we were locked last time (direction of adjustment)
static boolean wasLocked = FALSE;

/**
 *  Sets the GS4911 to the specified trim level and logs it.
 */
static void setPllTrim(uint8 level)
{
   uint8 pllCap = GS4911_CAP_DEFAULT - level;
   uint8 pllRes = GS4911_RES_DEFAULT - level;
   gs4911_Write(0, GS4911_CAP_GENLOCK, pllCap);
   gs4911_Write(0, GS4911_RES_GENLOCK, pllRes);
   errlog(LOG_INFO, "pll trim level %d (cap %02d res %02d)\n",
                     level, pllCap, pllRes);
}

/**
 *  This function is called by the interrupt when the timer expires.
 *  Note this has no effect unless trimTimer == TIMER_RUNNING.
 */
static void trimTimerAction(void)
{
   if (trimTimer == TIMER_RUNNING)
      trimTimer = TIMER_EXPIRED;
}

/**
 *  This function starts the oneshot timer.
 */
static void startTrimTimer(void)
{
   startOneShot(&pllmsg, trimTimerAction, trimInterval * 1000);
   trimTimer = TIMER_RUNNING;
}

/*****************************************************************************
 * NAME:  initCG0Trim
 *
 * SYNOPSYS:
 *    void initCG0Trim(uint8 trimTo)
 *
 * DESCRIPTION:
 *    This function initializes the trim procedure for the CG0 PLL.
 *    We just initialize to idle at the fully untrimmed level.
 *
 * PARAMETERS:
 *    maxTrim - maximum level to trim to
 *
 * OUTPUTS: none
 *
 * REVISION HISTORY:
 *    Glenn Greig (02 April 2007)
 *        Created.
 ****************************************************************************/
void initCG0Trim(uint8 maxTrim)
{
   // make sure we don't exceed the permitted level
   if (maxTrim > PLL_TRIM_MAX)
      maxTrim = PLL_TRIM_MAX;

   trimLevel = 0;
   trimMax   = maxTrim;
   wasLocked = FALSE;       // so we do nothing until locked
   trimTimer = TIMER_IDLE;  // do we need to cancel first?
   setPllTrim(trimLevel);
}

/*****************************************************************************
 * NAME:  trimCG0Pll
 *
 * SYNOPSYS:
 *    void trimCG0Pll(boolean refLocked)
 *
 * DESCRIPTION:
 *    This function adjusts the PLL when it is time to do so.
 *    We will trim up (reduce loop bandwidth) or down depending
 *    on whether CG0 is locked.
 *
 * PARAMETERS:
 *    refLocked - indicates if CG0 is currently locked
 *
 * OUTPUTS: none
 *
 * REVISION HISTORY:
 *    Glenn Greig (02 April 2007)
 *        Created.
 ****************************************************************************/
void trimCG0Pll(boolean refLocked)
{
   // do nothing if trim is disabled
   if (getPllTrimInterval() == 0)
      return;

   // if we are locked, we can increase trim
   if (refLocked)
   {
      // when we gain lock, just stay at the same level
      if (!wasLocked)
      {
         setPllTrim(trimLevel);
         startTrimTimer();
      }

      // when the timer has expired, go to the next level
      else if (trimTimer == TIMER_EXPIRED)
      {
         if (trimLevel < trimMax)
         {
            trimLevel++;
            setPllTrim(trimLevel);
            startTrimTimer();
         }
         else
         {
            trimTimer = TIMER_IDLE;
         }
      }
   }

   // if not locked, open up the bandwidth
   else
   {
      // adjust on loss of lock or when the timer has expired
      if (wasLocked || trimTimer == TIMER_EXPIRED)
      {
         if (trimLevel > 0)
         {
            trimLevel--;
            setPllTrim(trimLevel);
            startTrimTimer();
         }
         else
         {
            trimTimer = TIMER_IDLE;
         }
      }
   }

   wasLocked = refLocked;
}

/*****************************************************************************
 * NAME:  isCG0PllTrimmed
 *
 * SYNOPSYS:
 *    boolean isCG0PllTrimmed(void)
 *
 * DESCRIPTION:
 *    This function returns TRUE if pll is fully trimmed.
 *
 * PARAMETERS: none
 *
 * OUTPUTS: TRUE if trimmed
 *
 * REVISION HISTORY:
 *    Glenn Greig (03 April 2007)
 *       Created.
 ****************************************************************************/
boolean isCG0PllTrimmed(void)
{
   return (trimLevel == trimMax) && (trimTimer == TIMER_IDLE);
}

/*****************************************************************************
 * NAME:  setPllTrimInterval
 *
 * SYNOPSYS:
 *    void setPllTrimInterval(int interval)
 *
 * DESCRIPTION:
 *    This function sets the trim interval in seconds.
 *
 * PARAMETERS:
 *    interval - the new setting in seconds (0 to disable).
 *
 * OUTPUTS: none
 *
 * REVISION HISTORY:
 *    Glenn Greig (03 April 2007)
 *       Created.
 ****************************************************************************/
void setPllTrimInterval(int interval)
{
   if (interval > PLL_TRIM_INT_MAX)
      interval = PLL_TRIM_INT_MAX;
   trimInterval = interval;
}

/*****************************************************************************
 * NAME:  getPllTrimInterval
 *
 * SYNOPSYS:
 *    int getPllTrimInterval(void)
 *
 * DESCRIPTION:
 *    This function returns the trim interval in seconds.
 *
 * PARAMETERS: none
 *
 * OUTPUTS: the trim interval
 *
 * REVISION HISTORY:
 *    Glenn Greig (03 April 2007)
 *       Created.
 ****************************************************************************/
int getPllTrimInterval(void)
{
   return trimInterval;
}

/*****************************************************************************
 * NAME:  setTrimWarnTimeout
 *
 * SYNOPSYS:
 *    void setTrimWarnTimeout(int timeout)
 *
 * DESCRIPTION:
 *    This function sets the reference trim warning timeout in seconds.
 *    This parameter is used to control how long the reference is allowed
 *    to be untrimmed before flagging an error.
 *
 * PARAMETERS:
 *    timeout - the new timeout setting in seconds
 *
 * OUTPUTS: none
 *
 * REVISION HISTORY:
 *    Glenn Greig (03 April 2007)
 *       Created.
 ****************************************************************************/
void setTrimWarnTimeout(int timeout)
{
   if (timeout > TRIM_WARN_MAX)
      timeout = TRIM_WARN_MAX;
   trimWarnTimeout = timeout;
}

/*****************************************************************************
 * NAME:  getTrimWarnTimeout
 *
 * SYNOPSYS:
 *    int getTrimWarnTimeout(void)
 *
 * DESCRIPTION:
 *    This function returns the reference trim warning timeout in seconds.
 *
 * PARAMETERS:  none
 *
 * OUTPUTS: the timeout
 *
 * REVISION HISTORY:
 *    Glenn Greig (03 April 2007)
 *       Created.
 ****************************************************************************/
int  getTrimWarnTimeout(void)
{
   return trimWarnTimeout;
}

