// Filename: bootavr.c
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
// $Revision: 1.1 $ $Date: 2009/05/08 16:00:40 $                            
//                                                                          
// Description:
//    Boot loader for the Atmel AVR family.
//    Built with ImageCraft ICCAVR compiler v 7.00A


#include <ioCAN128v.h>
#include <macros.h>

#include <string.h>

#include "common/adclib.h"
#include "common/avrflash.h"
#include "common/candrv.h"
#include "common/canmsg.h"
#include "common/clock.h"
#include "common/crc16.h"
#include "common/eeprom.h"
#include "common/leds.h"
#include "common/process.h"
#include "common/product.h"
#include "common/pstring.h"
#include "common/smallio.h"
#include "common/upgrade.h"
#include "common/wdgavr.h"

#define MSG_INTERVAL 10   // send a message this often
#define BOOT_TIMEOUT 60   // boot up if nothing received after this long

//const char AVRBootloader[] = "AVR Boot loader v2.01\n";

// set this flag once the upgrade starts
static boolean upgradeStarted = FALSE;

/** set the base product info - what is reported by the above functions */
void setBaseProductInfo(const char* supplier,
                        const char* product,
                        const char* descriptor,
                        const char* mibOid,
                        uint8 upgradeTypes);

/** boot the application */
//static void bootApp(void)
void bootApp(void)
{
   CLI();
   MCUCR = (1<<IVCE);
   MCUCR = 0;
   asm("jmp 0x00000");
}

/** deal with CAN messages */
void rxHandler(unsigned char source, unsigned char dest, unsigned char msg,
               unsigned int len, unsigned char *data)
{
   // start a software upgrade
   if (msg == CANMSG_START_UPGRADE)
   {
      startUpgrade(source, dest, msg, len, data);
      upgradeStarted = TRUE;
   }

   // upgrade one page
   else if (msg == CANMSG_UPGRADE_PAGE)
   {
      upgradePage(source, dest, msg, len, data);
      togglePowerLed();
   }

   // verify a software upgrade
   else if (msg == CANMSG_VERIFY_UPGRADE)
   {
      verifyUpgrade(source, dest, msg, len, data);
   }

   // reboot the application
   else if (msg == CANMSG_REBOOT)
   {
      rebootApp(source, dest, msg, len, data);
   }

   // reboot the application
   else if (msg == CANMSG_GET_PRODUCT_INFO)
   {
      reportProductInfo(source, dest, msg, len, data);
   }

   // just acknowledge the message but do not ack responses
   else if (dest != CANBCAST && (msg & CANMSG_RESPONSE) == 0)
   {
      sendCanErrorMessage(source, msg | CANMSG_RESPONSE, CANRESP_UNSUPPORTED);
   }
}

/** this is the bootloader mainline code */
void main(void)
{
   char bootMsg[80];
   char msgLen = 0;
   boolean bootapp;
   boolean buttonPressed;
   unsigned char second = 0;
   unsigned char msgSent = 2;

#ifdef FINC_AVR
   // add internal pullups on PC5 (mute/bootloader) and PC7 (fault input)
   PORTC |= BIT(PC5) | BIT(PC7);
#endif

   // set the watchdog for 1 second
   wdgEnable(WDT_1000MS);

   // this is probably not necessary
   CLI();

   // read SW0 to see what to do
   buttonPressed = bootLoadPressed();

   // read control byte from eeprom (then clear it)
   bootapp = (BOOTC_RUNAPP == eepromReadByte(BOOT_CONTROL));
   if (!bootapp)
      eepromWriteByte(BOOT_CONTROL, BOOTC_RUNAPP);

   // Enable interrupts
   SEI();

   // boot the application unless there is a reason not to
   if (!buttonPressed && bootapp && isCurrentLoadValid())
   {
      bootApp();
   }

   // disable interrupts during initialization
   CLI();

   // Turn the power led ON and the alarm led OFF
   clearAlarmLed();
   togglePowerLed();

   // Initialize the system clock
   clockInit();

   // initialize the CAN bus
   getAdcValue(0);
   canInit(16 + getSlotID());
   canSetRxHandler(rxHandler);

   //baseProductInfo.productCode = WBS_PRODUCT_NAME;
   
    // create a broadcast message
   copyField(bootMsg, getProductName());
   msgLen = strlen(bootMsg);
      
   // enable interrupts (for CAN and clock)
   SEI();

   // Display a startup string
   cputs("AVR Boot loader v2.01a\n");
   //cputs(AVRBootloader);
   
   // loop forever, handling handle input from CAN bus
   for (;;)
   {
      unsigned char now = getSecond();
      if (now != second)
      {
         togglePowerLed();
         second = now;

         if (now > BOOT_TIMEOUT && !upgradeStarted)
            reboot(FALSE);
      }

      if (now - msgSent >= MSG_INTERVAL)
      {
         canSend(CANADDR_TRAP, CANMSG_BOOTING, msgLen, bootMsg);
         msgSent = now;
      }

      canReceive();
      WDR();
   }
}
