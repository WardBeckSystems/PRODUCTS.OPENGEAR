// Filename: cs8415a.c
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
//      the cs8415a asic application


#include "platform/cs8415a.h"
#include "platform/spi_lib.h"

/*** CONSTANT DEFINITIONS     ***/
#define  CS8415ATIMEOUT             (200)       // times 8 microseconds to wait for completion

// register address for the CS8415a Receiver.
#define  rx_RSVD0                  (0x00)
#define  rx_Control1               (0x01)
#define  rx_Control2               (0x02)
#define  rx_RSVD1                  (0x03)
#define  rx_Clock_Source_Control   (0x04)
#define  rx_RSVD2                  (0x05)
#define  rx_Serial_Output_Format   (0x06)
#define  rx_Interrupt_1_Status     (0x07)
#define  rx_Interrupt_2_Status     (0x08)
#define  rx_Interrupt_1_Mask       (0x09)
#define  rx_Interrupt_1_Mode1      (0x0a)
#define  rx_Interrupt_1_Mode0      (0x0b)
#define  rx_Interrupt_2_Mask       (0x0c)
#define  rx_Interrupt_2_Mode1      (0x0d)
#define  rx_Interrupt_2_Mode0      (0x0e)
#define  rx_Receiver_CS_Data       (0x0f)
#define  rx_Receiver_Errors        (0x10)
#define  rx_Receiver_Error_Mask    (0x11)
#define  rx_CS_Data_Buffer_Control (0x12)
#define  rx_U_Data_Buffer_Control  (0x13)
#define  rx_Q_sub_code_Data        (0x14)

#define  rx_OMCK_RMCK_Ratio        (0x1e)
#define  rx_C_or_U_Data_Buffer     (0x20)
        
#define  rx_ID_and_Version         (0x7f)

const spi_list cs8415axlat[ cs8415amax ] = { spirx0, spirx1, spirx2, spirx3 };	// converts cs asic in spi device selection
const uint8 cs8415ainit[] = 
{
    //rx_RSVD0, /*(0x00)*/
    //0x00,
    rx_Control1, /*(0x01)*/
    0x00,
    rx_Control2, /*(0x02)*/
    0x00,
    //rx_RSVD1, /*(0x03)*/
    //0x00,
    rx_Clock_Source_Control, /*(0x04)*/
    0x40,
    rx_RSVD2, /*(0x05)*/
    0x00,
    //rx_Serial_Output_Format, /*(0x06)*/
    //0x80,
    rx_Serial_Output_Format, /*(0x06)*/
    0x84,  // master i2s mode  (with one clock delay).
    //rx_Interrupt_1_Status, /*(0x07)*/
    //0x00,
    //rx_Interrupt_2_Status, /*(0x08)*/
    //0x00,
    rx_Interrupt_1_Mask, /*(0x09)*/
    0x00,
    rx_Interrupt_1_Mode1, /*(0x0a)*/
    0x00,
    rx_Interrupt_1_Mode0, /*(0x0b)*/
    0x00,
    rx_Interrupt_2_Mask, /*(0x0c)*/
    0x00,
    rx_Interrupt_2_Mode1, /*(0x0d)*/
    0x00,
    rx_Interrupt_2_Mode0, /*(0x0e)*/
    0x00,
    //rx_Receiver_CS_Data, /*(0x0f)*/
    //0x00,
    //rx_Receiver_Errors, /*(0x10)*/
    //0x00,
    rx_Receiver_Error_Mask, /*(0x11)*/
    0x00,
    rx_CS_Data_Buffer_Control, /*(0x12)*/
    0x00,
    rx_U_Data_Buffer_Control,  /*(0x13)*/
    0x00,
    rx_Q_sub_code_Data, /*(0x14)*/
    0x00
    //rx_OMCK_RMCK_Ratio, /*(0x1e)*/
    //0x00,
    //rx_C_or_U_Data_Buffer, /*(0x20)*/
    //0x00,
    //rx_ID_and_Version, /*(0x7f)*/
    //0x00
};
	
/*** TYPES DEFINITIONS        ***/				// write instruction set on comm with device
typedef union
{
    uint8       array[3];
    struct 
    { 
        uint8   cmd;			// 
        uint8   reg;			// register address to is needed to be filled in
        uint8   data;			// data to write to register or where read is stored
    } field;
} cs8415a_load;	

/*** VARIABLE DECLARATIONS    ***/
						
/*****************************************************************************
 * NAME:       cs8415a_Init
 *
 * SYNOPSYS:
 *    void cs8415a_Init ( void )
 *
 * DESCRIPTION:
 *    This function will initialize registers in the cs8415a audio asics rx 
 *
 * PARAMETERS: 
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Feb 8, 2005, Scot Browne, function created from Kizito.
 *    (NOT INSPECTED)
 ****************************************************************************/
void cs8415a_Init ( void )
{
    unsigned int index;
    cs8415a_list cs8415a;
    
    for( cs8415a = cs8415astart; cs8415a <= cs8415astop; cs8415a++ )
    {
        for ( index = 0; index < sizeof( cs8415ainit )/2; index++ )
        {
            cs8415a_Write( cs8415a, cs8415ainit[index], cs8415ainit[index+1] );
        }
    }		
}

/*****************************************************************************
 * NAME:       cs8415a_Write
 *
 * SYNOPSYS:
 *    uint8 cs8415a_Write ( cs8415a_list device, cs8415a_load *load )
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
boolean cs8415a_Write ( cs8415a_list device, uint8 reg, uint8 data )
{
    cs8415a_load    cs8415aload;		// spi data and instructions 		 
    boolean         result;
    
    if ( device >= cs8415amax )			// correct device?
    	return( FALSE );

    cs8415aload.field.cmd   = 0x20;				// this is the write indication to asic
    cs8415aload.field.reg   = reg;
    cs8415aload.field.data  = data;
     
    spi_Select( cs8415axlat[ device ] );
    result = spi_Write( 3, cs8415aload.array, CS8415ATIMEOUT );
    spi_Deselect();
    return( result );
}

/*****************************************************************************
 * NAME:       cs8415a_Read
 *
 * SYNOPSYS:
 *    uint8 cs8415a_Read ( cs8415a_list device, cs8415a_load *load )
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
boolean cs8415a_Read ( cs8415a_list device, uint8 reg, uint8 *data )
{
    cs8415a_load    cs8415aload;		// spi data and instructions 		 
    boolean         result;

    if ( data == NULL )				// no instructions to write
    	return( FALSE );
    if ( device >= cs8415amax )			// correct device?
    	return( FALSE );
    

    cs8415aload.field.cmd  = 0x20;				// tells asic we are writing (a reg. address next)
    cs8415aload.field.reg  = reg;
    
    spi_Select( cs8415axlat[ device ] );
    result = spi_Write( 2, cs8415aload.array, CS8415ATIMEOUT );
    spi_Deselect();

    if (!result)
        return( FALSE );
            
    cs8415aload.field.cmd = 0x21;					// read indicator
    cs8415aload.field.reg = 0;
    
    spi_Select( cs8415axlat[ device ] );
    result = spi_Read( 2, cs8415aload.array, CS8415ATIMEOUT );
    spi_Deselect();

    if (result)
    	*data = cs8415aload.field.reg;			// data was read into this area

    return( result );
}

