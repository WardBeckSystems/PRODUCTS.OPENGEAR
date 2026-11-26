// Filename: twiDrv.c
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

/**
 * File:    twiDrv.c
 *    Two-wire serial interface driver. This drive does not use the ISR
 *    instead, it uses while loop to check TWINT bit in TWCR register.
 *    and it only handles Master Transmitter and Master Receiver modes.
 */

#include "twiDrv.h"

#include <iocan128v.h>
#include <macros.h>

/*******************************************************************
                    D E F I N E S
*******************************************************************/
#define START		   0x08
#define RESTART       0x10

/* Master Transmitter */
#define MT_SLA_ACK		0x18
#define MT_DATA_ACK	0x28

/* Master Receiver */
#define MR_SLA_ACK		0x40
#define MR_DATA_ACK	0x50
#define MR_DATA_NACK	0x58

#define TW_STATUS_MASK 0xF8

#define START_CMD   (BIT(TWINT) | BIT(TWEN) | BIT(TWSTA))
#define STOP_CMD    (BIT(TWINT) | BIT(TWEN) | BIT(TWSTO))
#define DATA_CMD    (BIT(TWINT) | BIT(TWEN))
#define MR_ACK_CMD  (BIT(TWINT) | BIT(TWEN) | BIT(TWEA))


/**
 *    initialize the AVR port for the TWI/I2C interface
 *       Set SCL frequency:
 *          with an 8.0 MHz crystal, the baud rate is
 *             8.0 MHz / (16 + 2 * twbr * 4^twps)
 *          twbr = 0x20(32) and twps = 0 (lsb two bits of the twsr)
 *          The baud rate is 100,000 bps                                 
 */
void twiInit(void)
{
   TWCR = 0X00; 		// disable twi
   TWBR = 0x20; 		// set bit rate
   TWSR = 0x00; 		// set prescale
   TWAR = 0x00; 		// set slave address
   TWCR = BIT(TWEN);	// enable two-wire interface
}

/**
 *    Set START condition on TWI/I2C interface
 */
boolean twiStart(uint8* errNum)
{
   TWCR = START_CMD;
   
   // wait till TWINT bit is set to indicate the command is sent out
   while (!(TWCR & BIT(TWINT)))
      ;
   *errNum = TWSR & TW_STATUS_MASK;
   if (START == *errNum)
      return TRUE;
   else
      return FALSE;
}

/**
 *    Set RESTART condition on TWI/I2C interface
 */
boolean twiReStart(uint8* errNum)
{
   TWCR = START_CMD;
   
   // wait till TWINT bit is set to indicate the command is sent out
   while (!(TWCR & BIT(TWINT)))
      ;
   *errNum = TWSR & TW_STATUS_MASK;
   if (RESTART == *errNum)
      return TRUE;
   else
      return FALSE;
}

/**
 *  Function:  twiStop
 *    Set STOP condition on TWI/I2C interface
 */
void twiStop(void)
{
   TWCR = STOP_CMD;
}

/**
 *  Function:  twiWriteSLAW
 *    Write SLA+W (slave write address) byte to enter into
 *    Master Transmitter Mode
 *
 *  Param:
 *    sla_W - a byte of slave write address
 *    errNum - The status code in TWSR with Prescaler Bits are 0
 *
 *  Return:
 *    The boolean to indicate success or fail
 */
boolean twiWriteSLAW(uint8 sla_W, uint8* errNum)
{
   TWDR = sla_W;
   TWCR = DATA_CMD;
   
   // wait till TWINT bit is set to indicate the command is sent out
   while (!(TWCR & BIT(TWINT)))
      ;
   *errNum = TWSR & TW_STATUS_MASK;
   if (MT_SLA_ACK == *errNum)
      return TRUE;
   else
      return FALSE;
}

/**
 *  Function:  twiWriteSLAR
 *    Write SLA+R (slave read address) byte to enter into
 *    Master Receiver Mode
 *
 *  Param:
 *    sla_R - a byte of slave write address
 *    errNum - The status code in TWSR with Prescaler Bits are 0
 *
 *  Return:
 *    The boolean to indicate success or fail
 */
boolean twiWriteSLAR(uint8 sla_R, uint8* errNum)
{
   TWDR = sla_R;
   TWCR = DATA_CMD;
   
   // wait till TWINT bit is set to indicate the command is sent out
   while (!(TWCR & BIT(TWINT)))
      ;
   *errNum = TWSR & TW_STATUS_MASK;
   if (MR_SLA_ACK == *errNum)
      return TRUE;
   else
      return FALSE;
}

/**
 *  Function:  twiWriteData
 *    Write data bytes to slave device
 *
 *  Param:
 *    byte_ui - a bytes array to write to the I2C device
 *    len_ui  - the length of the bytes array
 *    errNum - The status code in TWSR with Prescaler Bits are 0
 *
 *  Return:
 *    The boolean to indicate success or fail
 */
boolean twiWriteData(uint8* byte_ui, uint8 len_ui, uint8* errNum)
{
   uint8 i;
   for (i = 0; i < len_ui; i++)
   {
      TWDR = byte_ui[i];
      TWCR = DATA_CMD;
      
      // wait till TWINT bit is set to indicate the command is sent out
      while (!(TWCR & BIT(TWINT)))
         ;
      
      // Check status
      *errNum = TWSR & TW_STATUS_MASK;
      if (MT_DATA_ACK != *errNum)
         return FALSE;
   }
   
   return TRUE;
}

/**
 *  Function:  twiReadData
 *    Read data bytes from slave device
 *
 *  Param:
 *    byte_ui - a bytes array to store the data from the slave device
 *    len_ui  - the length of the bytes array
 *    errNum - The status code in TWSR with Prescaler Bits are 0
 *
 *  Return:
 *    The boolean to indicate success or fail
 */
boolean twiReadData(uint8* byte_ui, uint8 len_ui, uint8* errNum)
{
   uint8 i;
   for (i = 0; i < (len_ui - 1); i++)
   {
      // Send ACK to continue receiving
      TWCR = MR_ACK_CMD;
      // wait till TWINT bit is set to indicate the byte arrived
      while (!(TWCR & BIT(TWINT)))
         ;
      // Check status
      *errNum = TWSR & TW_STATUS_MASK;
      if (MR_DATA_ACK != *errNum)
      {
         return FALSE;
      }
      byte_ui[i] = TWDR;
   }
   
   // Last byte to receive, send NO_ACK to end
   TWCR = DATA_CMD;
   // wait till TWINT bit is set to indicate the command is sent out
   while (!(TWCR & BIT(TWINT)))
      ;
   // Check status
   *errNum = TWSR & TW_STATUS_MASK;
   if (MR_DATA_NACK != *errNum)
   {
      return FALSE;
   }
   byte_ui[len_ui - 1] = TWDR;
   
   return TRUE;
}

