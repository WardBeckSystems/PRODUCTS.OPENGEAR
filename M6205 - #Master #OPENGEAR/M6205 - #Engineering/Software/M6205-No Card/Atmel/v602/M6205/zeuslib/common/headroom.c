// Filename: headroom.c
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
//      Utility to keep track of how busy the CPU is.
//      Install headroomCounter() as the idle task in the OS.
//      getHeadroom() tells how much idle time there was in the last second.


#include "common/types.h"
#include "common/clock.h"
#include "common/headroom.h"

// how many free milliseconds in the last second
//Ali-Rem static int headroom = 0;
// headroom counter for the current second
//Ali-Rem static int count = 0;
// timestamp of the previous second
//Ali-Rem static uint8 prev = 0;

/**
 *  This idle function spins for 1/16 millisecond then increments the counter.
 *  At the end of the second, it saves count/16 to headroom.
 */
/*Ali-Rem Start void headroomCounter(void)
{
   uint8 sec = getSecond();
   uint8 loops = 125;  // this takes about 1/8 millisecond

   // new second... save and reset the count
   if (sec != prev)
   {
      prev = sec;
      headroom = count / 8;
      count = 0;
   }

   // spin for a millisecond
   while (loops--)
   {
   }

   count++;
} //Ali-Rem End */

/**
 *  This function returns the number of idle milliseconds in the last second.
 */
/*Ali-Rem Start int getHeadroom(void)
{
   return headroom;
} //Ali-Rem End */
