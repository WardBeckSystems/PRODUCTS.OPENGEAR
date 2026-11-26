// Filename: lm86drv.c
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
//      Driver for communicating with the LM86 temperature sensor
//      from the Atmel AT90CAN128.


/*** HEADER FILES TO INCLUDE  ***/

#include <ioCAN128v.h>
#include <macros.h>

#include "lm86drv.h"

/*** CONSTANT DEFINITIONS     ***/
#define LM86_PORT       PORTA
#define LM86_PIN        PINA
#define LM86_CLOCK      PORTA
#define LM86_DIR        DDRA

#define LM86_ADDR       0x98   // bus address for the LM86
#define LM86_READ       0x01   // indicates we are reading
#define LM86_WRITE      0x00   // indicates we are writing

/*** VARIABLE DECLARATIONS    ***/

static unsigned char  lm86_clk;       // clock pin
static unsigned char  lm86_data;      // data pin

/** clock pin for each channel */
const char clockpins[4] =
{
   BIT(PA0),
   BIT(PA0),
   BIT(PA0),
   BIT(PA0)
};

/** data pin for each channel */
const char datapins[4] =
{
   BIT(PA1),
   BIT(PA2),
   BIT(PA3),
   BIT(PA4)
};

/**
 *  initialize communications with the selected channel
 */
void lm86Open(char channel)
{
   // first set the pins to be used
   lm86_data = datapins[channel & 0x03];
   lm86_clk  = clockpins[channel & 0x03];
   
   // set both clock and data high
   LM86_PORT |= lm86_data;
   LM86_PORT |= lm86_data;

   // configure clock and data as outputs
   LM86_DIR |= lm86_data;
   LM86_DIR |= lm86_clk;
   
   _NOP();

   // transition data line low to set the start condition
   LM86_PORT &= ~lm86_data;
   _NOP();

   // now transition clock low to be ready to send data
   LM86_PORT &= ~lm86_clk;
   _NOP();
}

/**
 *  terminate communications with the lm86
 */
void lm86Close()
{
   // set clock low
   LM86_PORT &= ~lm86_clk;
   _NOP();
   
   // output data low
   LM86_PORT &= ~lm86_data;
   LM86_DIR  |= lm86_data;
   _NOP();
   
   // set clock high
   LM86_PORT |= lm86_clk;
   _NOP();
   
   // transition the data high (stop condition)
   LM86_PORT |= lm86_data;
   _NOP();

   // release the control lines (configure to inputs)
   LM86_DIR &= ~lm86_data;
   LM86_DIR &= ~lm86_clk;
}

/**
 *  send one byte to the lm86
 *  comms must be started first with lm86Open() 
 */
void lm86SendByte(char data)
{
   // transfer 9 bits 
   char bitcount = 9;
   
   // make sure data line is configured for output
   LM86_DIR |= lm86_data;
   
   // send bits MSB first
   while (bitcount--)
   {
      // set the data line
      if (data & 0x80)
         LM86_PORT |= lm86_data;
      else
         LM86_PORT &= ~lm86_data;
         
      _NOP();
      
      // toggle the clock high, then low
      LM86_PORT |= lm86_clk;
      _NOP();
      
      LM86_PORT &= ~lm86_clk;
      _NOP();
      
      // shift the data left
      data <<= 1;
   }
}
   
/**
 *  read one byte from the lm86
 *  comms must be started first with lm86Open() 
 */
unsigned char lm86ReadByte(void)
{
   // transfer 8 bits 
   char bitcount = 8;

   // the input byte
   char data = 0;
   
   // make sure data line is configured for input
   LM86_DIR &= ~lm86_data;
   
   // read bits MSB first
   while (bitcount--)
   {
      // shift previous results left
      data <<= 1;

      // toggle the clock high
      LM86_PORT |= lm86_clk;
      _NOP();

      // sample the data line
      if (LM86_PIN & lm86_data)
         data |= 0x01;
      else
         data |= 0x00;

      // toggle the clock back low
      LM86_PORT &= ~lm86_clk;
      _NOP();
   }
   
   // toggle the clock high and low again for acknowledge
   LM86_PORT |= lm86_clk;
   _NOP();
   LM86_PORT &= ~lm86_clk;
   _NOP();

   return data;
}
   
/**
 *  send a command to the LM86
 */
void lm86SendCommand(char channel, char command)
{
   lm86Open(channel);
   lm86SendByte(LM86_ADDR | LM86_WRITE);
   lm86SendByte(command);
   lm86Close();
}

/**
 *  read the local temperature from the LM86
 */
char lm86ReadTemp(char channel)
{
   char temp;
   lm86SendCommand(channel, 0);
   lm86Open(channel);
   lm86SendByte(LM86_ADDR | LM86_READ);
   temp = lm86ReadByte();
   lm86Close();
   return temp;
}
