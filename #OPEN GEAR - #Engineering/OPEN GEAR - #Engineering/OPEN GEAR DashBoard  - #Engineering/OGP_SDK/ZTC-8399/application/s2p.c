// Filename: s2p.c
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
//      Interface to the SN74HC594 shift register.


/*** HEADER FILES TO INCLUDE  ***/
#include "iocan128v.h"
#include "macros.h"

#include "s2p.h"

/*** PORT DEFINITION          ***/
#define S2P_PORT     PORTA
#define S2P_DIR      DDRA
#define S2P_DATA     BIT(PA5)
#define S2P_LOAD     BIT(PA6)
#define S2P_CLK      BIT(PA7)

// the number of shift registers
#define S2P_BITS     32

// toggle the specified lines high or low
#define SET_LOW(port,data)  (port &= ~(data))
#define SET_HIGH(port,data) (port |=  (data))

#define setBit(data, val) (data[(val)>>3] |= BIT((val)&0x07))
#define clrBit(data, val) (data[(val)>>3] &= ~BIT((val)&0x07))
#define getBit(data, val) (data[(val)>>3] & BIT((val)&0x07))

/******************************************************************************
 * NAME:
 *    s2pInit
 *
 * SYNOPSIS:
 *    void s2pInit(void)
 *
 * PARAMETERS:
 *    none
 *
 * DESCRIPTION:
 *    This function initializes the interface to shift register.
 *
 * OUTPUTS:
 *    none
 *
 * REVISION HISTORY:
 *    Glenn Greig (16 June 2005)
 *       Created.
 *****************************************************************************/
void s2pInit(void) 
{
   // set the data, clock and load bits low
   SET_LOW(S2P_PORT, S2P_DATA);
   SET_LOW(S2P_PORT, S2P_LOAD);
   SET_LOW(S2P_PORT, S2P_CLK);

   // set the port direction
   S2P_DIR |= (S2P_DATA | S2P_LOAD | S2P_CLK);
}

/******************************************************************************
 * NAME:
 *    s2pWrite
 *
 * SYNOPSIS:
 *    void s2pWrite(unsigned char *data)
 *
 * PARAMETERS:
 *    data - pointer to a 4-byte bitmap
 *
 * DESCRIPTION:
 *    This function writes the specified data to the shift register,
 *    most-significant bit first.
 *
 * OUTPUTS:
 *    none
 *
 * REVISION HISTORY:
 *    Glenn Greig (16 June 2005)
 *       Created.
 *****************************************************************************/
void s2pWrite(unsigned char *data) 
{
    unsigned char index;

    // make sure we are initialized
    s2pInit();
    
    for (index = S2P_BITS; index > 0; index--)
    {
        if (getBit(data, index - 1))
           SET_HIGH(S2P_PORT, S2P_DATA);
        else
           SET_LOW(S2P_PORT, S2P_DATA);

        // toggle the clock high to shift in the value
        SET_HIGH(S2P_PORT, S2P_CLK);
        SET_LOW(S2P_PORT, S2P_CLK);
    }

    // toggle the load line high to store the values
    SET_HIGH(S2P_PORT, S2P_LOAD);
    SET_LOW(S2P_PORT, S2P_LOAD);
}

/******************************************************************************
 * NAME:
 *    s2pClear
 *
 * SYNOPSIS:
 *    void s2pClear(void)
 *
 * PARAMETERS:
 *    none
 *
 * DESCRIPTION:
 *    Clear the serial-to-parallel output by writing 0 to each register.
 *
 * OUTPUTS:
 *    none
 *
 * REVISION HISTORY:
 *    Glenn Greig (16 June 2005)
 *       Created.
 *****************************************************************************/
void s2pClear(void) 
{
   unsigned char data[] = { 0, 0, 0, 0 };
   s2pWrite(data);
}

/******************************************************************************
 * NAME:
 *    s2pWriteBit
 *
 * SYNOPSIS:
 *    void s2pWriteBit(unsigned char val)
 *
 * PARAMETERS:
 *    none
 *
 * DESCRIPTION:
 *    This writes a 1 to the specified serial-to-parallel register,
 *    and 0 to all others.
 *
 * OUTPUTS:
 *    none
 *
 * REVISION HISTORY:
 *    Glenn Greig (16 June 2005)
 *       Created.
 *****************************************************************************/
void s2pWriteBit(unsigned char val) 
{
   unsigned char data[] = {0, 0, 0, 0 };
   if (val < S2P_BITS)
      setBit(data, val);
   s2pWrite(data);
}   

