// Filename: gs1532.c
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
//      This file contains the necessary functions to control all aspects of
//      the gs1532 asic application


#include "common/types.h"
#include "platform/spi_lib.h"
#include "platform/gs1532.h"

/*** CONSTANT DEFINITIONS     ***/
#define     GS1532TIMEOUT       (200)           // times 8 microseconds to wait for completion

// converts gs asic to spi device selection
const spi_list gs1532xlat[GS1532_COUNT] = { spivid0, spivid1 };

/*** TYPES DEFINITIONS        ***/        // write instruction set on comm with device
typedef union
{
    uint8   array[4];
    struct
    {                //
        uint8   reserved;     // do not use...dummy write to asic
        uint8   reg;       // only fill into lower 6 bits
        uint8   datamsb;      // most significant byte of data to write to register or where read is stored
        uint8   datalsb;      // least significant byte
    } field;
} gs1532_load;

/*** VARIABLE DECLARATIONS    ***/

/*** FUNCTION PROTOTYPES      ***/

/*****************************************************************************
 * NAME:       gs1532_Init
 *
 * SYNOPSYS:
 *    void gs1532_Init ( void )
 *
 * DESCRIPTION:
 *    This function will initialize registers in the gs1532
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Feb 8, 2005, Scot Browne, function created from Kizito.
 *    (NOT INSPECTED)
 ****************************************************************************/
void gs1532_Init ( void )
{
}

/*****************************************************************************
 * NAME:       gs1532_Write
 *
 * SYNOPSYS:
 *    uint8 gs1532_Write ( gs1532_list device, uint8 reg, uint8 data )
 *
 * DESCRIPTION:
 *    This function will cause a write to be initiated using requested registers and data
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Feb 8, 2005, Scot Browne, function create.
 *    (NOT INSPECTED)
 ****************************************************************************/
boolean gs1532_Write (uint8 chan, uint16 reg, uint16 data)
{
    gs1532_load gs1532load;            // instructions and data for spi bus to asic
    boolean     result;

    if (chan >= GS1532_COUNT)          // correct device?
        return FALSE;

    gs1532load.field.reserved = 0;     // this is the write indication to asic
    gs1532load.field.reg = (uint8) reg & 0x3f;  // clear 2 upper bits (reserved by asic)
    gs1532load.field.datamsb = ((uint8)( data >> 8 ));   // endian issue and clear reserved bits
    gs1532load.field.datalsb = (uint8) data;

    spi_Select( gs1532xlat[ chan ] );
    result =  spi_Write( 4, gs1532load.array, GS1532TIMEOUT );
    spi_Deselect();
    return( result );
}

/*****************************************************************************
 * NAME:       gs1532_Read
 *
 * SYNOPSYS:
 *    uint8 gs1532_Read ( gs1532_list device, uint16 reg, uint16 *data )
 *
 * DESCRIPTION:
 *    This function will cause a read to be initiated of requested registers
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Feb 8, 2005, Scot Browne, function created.
 *    (NOT INSPECTED)
 ****************************************************************************/
boolean gs1532_Read (uint8 chan, uint16 reg, uint16 *data)
{
    gs1532_load  gs1532load;             // instructions and data for spi bus to asic
    boolean      result;

    if (data == NULL)                    // no instructions to write
        return FALSE;
    if (chan >= GS1532_COUNT)            // correct device?
        return FALSE;

    gs1532load.field.reserved = 0x80;    // read indicator
    gs1532load.field.reg = (uint8) reg & 0x3f;   // clear 2 upper bits (reserved by asic)

    spi_Select( gs1532xlat[ chan ] );
    result = spi_Read( 4, gs1532load.array, GS1532TIMEOUT );
    spi_Deselect();

    if (result)
        *data = (gs1532load.field.datamsb << 8) | gs1532load.field.datalsb;

    return( result );
}
