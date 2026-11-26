// Filename: spintmr.c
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
// $Revision: 1.1 $ $Date: 2009/05/08 16:00:48 $                            
//                                                                          
// Description:
//      Short-duration timer used by services to time out of wait loops.
//      Implemented using AVR internal 8-bit TIMER2. 


/*** HEADER FILES TO INCLUDE  ***/

#include <ioCAN128v.h>
#include <macros.h>

#include "common/spintmr.h"

#pragma interrupt_handler timer2Isr:iv_TIMER2_COMP

/*** VARIABLE DECLARATIONS    ***/
static uint8 *tmr2flag;       // flag to be updated on timeout
static uint8 tmr2mask;        // what bits are to be written to flag on timeout

/*****************************************************************************
 * NAME:
 *    startSpinTimer
 *
 * SYNOPSYS:
 *    void startSpinTimer(uint8 *flag, uint8 mask, uint8 wait)
 *
 * DESCRIPTION:
 *    Starts a timer to be used by a service to timeout of wait loop.
 *
 * PARAMETERS:
 *    flag - variable to be modified when timer expires
 *    mask - bits to be set (in flag) when timer expires
 *    wait - number of ticks to wait (8 microsec per tick)
 *
 * OUTPUTS:
 *    none
 *
 * REVISION HISTORY:
 *    Scot Browne (31 Mar 2005)
 *        Created.
 ****************************************************************************/
void startSpinTimer(uint8 *flag, uint8 mask, uint8 wait)
{
   // save flag and mask to local variables
   tmr2flag = flag;
   tmr2mask = mask;
   
   // use timer in CTC mode with CLK/64 (8 microsec per count)
   TCCR2 = BIT(WGM21) | BIT(CS22);
   
   // set up the timer and start it
   TCNT2 = 0;                      // reset counter
   OCR2 = wait;                    // this is top of counter that causes isr
   TIFR2  |= BIT(OCF2A);           // clear interrupt flag
   TIMSK2 |= BIT(OCIE2A);          // start timer
}

/*****************************************************************************
 * NAME:
 *    stopSpinTimer
 *
 * SYNOPSYS:
 *    void stopSpinTimer(void)
 *
 * DESCRIPTION:
 *    Turns off timer from interrupt if not already cleared
 *
 * PARAMETERS:
 *    none
 *
 * REVISION HISTORY:
 *    Scot Browne (31 Mar 2005)
 *        Created.
 ****************************************************************************/
void stopSpinTimer(void)
{
   TIMSK2 &= ~BIT(OCIE2A);
}

/*****************************************************************************
 * NAME:
 *    timer2Isr
 *
 * SYNOPSYS:
 *    void timer2Isr(void)
 *
 * DESCRIPTION:
 *    Handles the timer2 interrupt, flagging timeouts requested by services.
 *
 * PARAMETERS:
 *    none
 *
 * REVISION HISTORY:
 *    Scot Browne (10 Jan 2005)
 *        Created.
 ****************************************************************************/
void timer2Isr(void)
{
   stopSpinTimer();
   // notify client that timeout occurred
   *tmr2flag |= tmr2mask;
}

