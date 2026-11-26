// Filename: dit4096.c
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
//      the aes transmitter asic interface


#include "platform/dit4096.h"
#include "platform/spi_lib.h"

/*** CONSTANT DEFINITIONS     ***/
#define DIT4096TIMEOUT      (200)       // times 8 microseconds to wait for completion

const spi_list dit4096xlat[ dit4096max ] = { spitx0, spitx1, spitx2, spitx3 };	// converts cs asic in spi device selection
const uint8 dit4096init[] =
{
	tx_RSVD0,
	0x00,
	tx_Control,
	0x00,
	tx_Power_Down_and_Clock,
	0x02,
	tx_Audio_Serial_Port_Control,
	0x00,
	tx_Audio_Serial_Port_Control,
	0x00,
	tx_Interrupt_Status, 
	0x00,
	tx_Interrupt_Mask, 
	0x00,
	tx_Interrupt_Mode,
	0x00,
	tx_Channel_Status_Buffer_Control,
	0x00,
	tx_Channel_Buffer, 
	0x00,   	
};

/*** TYPES DEFINITIONS        ***/			// write instruction set on comm with device
typedef union
{
    uint8   array[3]; 
    struct
    {						// 
        uint8   reg;			// only fill into lower 6 bits
        uint8   reserved;		// do not use...dummy write to asic
        uint8   data;			// data to write to register or where read is stored
    } field;
} dit4096_load;

/*** VARIABLE DECLARATIONS    ***/
						
/*****************************************************************************
 * NAME:       dit4096_Init
 *
 * SYNOPSYS:
 *    void dit4096_Init ( void )
 *
 * DESCRIPTION:
 *    This function will initialize registers in the dit4096 audio asics  tx
 *
 * PARAMETERS: 
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Feb 8, 2005, Scot Browne, function created from Kizito.
 *    (NOT INSPECTED)
 ****************************************************************************/
void dit4096_Init ( void )
{
    unsigned int index;
    dit4096_list dit4096;
    
    for ( dit4096 = dit4096start; dit4096 <= dit4096stop; dit4096++ )
       for( index = 0; index < sizeof( dit4096init )/2; index+=2 )
            dit4096_Write( dit4096, dit4096init[ (index*2) ], dit4096init[ (index*2)+1 ] );
}

/*****************************************************************************
 * NAME:       dit4096_Write
 *
 * SYNOPSYS:
 *    uint8 dit4096_Write ( dit4096_list device, uint8 reg, uint8 data )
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
boolean dit4096_Write ( dit4096_list device, uint8 reg, uint8 data )
{
    dit4096_load    dit4096load;		// write instructions on spi bus to asic
    boolean         result;

    if ( device >= dit4096max )		// correct device?
        return( FALSE );
    
    dit4096load.field.reg  = reg & 0x3f;			// write indicator to register (no stepping )
    dit4096load.field.data = data;

    spi_Select( dit4096xlat[ device ] );
    result = spi_Write( 3, dit4096load.array, DIT4096TIMEOUT );
    spi_Deselect();
    return( result );
}

/*****************************************************************************
 * NAME:       dit4096_Read
 *
 * SYNOPSYS:
 *    uint8 dit4096_Read ( dit4096_list device, dit4096_load *load )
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
boolean dit4096_Read ( dit4096_list device, uint8 reg, uint8 *data )
{
    dit4096_load    dit4096load;		// write instructions on spi bus to asic
    boolean         result;

    if ( data == NULL )				// no place to put read value
    	return( FALSE );
    if ( device >= dit4096max )			// correct device?
    	return( FALSE );
    
    dit4096load.field.reg  = reg & 0x3f;		
    dit4096load.field.reg |= 0x80;				// read indicator		
    
    spi_Select( dit4096xlat[ device ] );
    result = spi_Read( 3, dit4096load.array, DIT4096TIMEOUT );
    spi_Deselect();
    
    if (result)
        *data = dit4096load.field.data;
        
    return( result );
}
