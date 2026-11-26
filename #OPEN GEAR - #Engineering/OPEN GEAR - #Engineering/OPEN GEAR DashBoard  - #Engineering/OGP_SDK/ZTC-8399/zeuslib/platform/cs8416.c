// Filename: cs8416.c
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
//      the cs8416 asic application


#include <stdio.h>
#include "platform/cs8416.h"
#include "platform/spi_lib.h"

/*** CONSTANT DEFINITIONS     ***/
#define  CS8416TIMEOUT             (200)       // times 8 microseconds to wait for completion

// register address for the CS8416 Receiver.
#define  rx_Control0                (0x00)
#define  rx_Control1                (0x01)
#define  rx_Control2                (0x02)
#define  rx_Control3                (0x03)
#define  rx_Control4                (0x04)
#define  rx_Serial_Audio_Data_Format   (0x05)
#define  rx_Receiver_Error_Mask     (0x06)
#define  rx_Interrupt_Mask          (0x07)
#define  rx_Interrupt_Mode_MSB      (0x08)
#define  rx_Interrupt_Mode_LSB      (0x09)
#define  rx_Receiver_Channel_Status (0x0a)
#define  rx_Audio_Format_Detect     (0x0b)
#define  rx_Receiver_Error          (0x0c)
#define  rx_Interrupt_Status        (0x0d)
#define  rx_QCh_Control_Address     (0x0e)
#define  rx_QCh_Track               (0x0f)
#define  rx_QCh_Index               (0x10)
#define  rx_QCh_Minute              (0x11)
#define  rx_QCh_Second              (0x12)
#define  rx_QCh_Frame               (0x13)
#define  rx_QCh_Zero                (0x14)
#define  rx_QCh_Abs_Minute          (0x15)
#define  rx_QCh_Abs_Second          (0x16)
#define  rx_QCh_Abs_Frame           (0x17)
#define  rx_OMCK_RMCK_Ratio         (0x18)
#define  rx_Ch_A_Status_0           (0x19)
#define  rx_Ch_A_Status_1           (0x1a)
#define  rx_Ch_A_Status_2           (0x1b)
#define  rx_Ch_A_Status_3           (0x1c)
#define  rx_Ch_A_Status_4           (0x1d)
#define  rx_Ch_B_Status_0           (0x1e)
#define  rx_Ch_B_Status_1           (0x1f)
#define  rx_Ch_B_Status_2           (0x20)
#define  rx_Ch_B_Status_3           (0x21)
#define  rx_Ch_B_Status_4           (0x22)
#define  rx_Burst_Preamble_PC_0     (0x23)
#define  rx_Burst_Preamble_PC_1     (0x24)
#define  rx_Burst_Preamble_PD_0     (0x25)
#define  rx_Burst_Preamble_PD_1     (0x26)

#define  rx_ID_and_Version         (0x7f)

// Control Port 1 Register
// Clock Switching on PLL unlock.
#define CTRL1_SWCLK_MASK            (0x80)
#define CTRL1_SWCLK_DISABLE         (0x00)
#define CTRL1_SWCLK_ENABLE          (BIT(7))
// Hold Sample behaviour
#define CTRL1_HOLD_MASK             (0x0C)
#define CTRL1_HOLD                  (0x00)
#define CTRL1_HOLD_ZERO             (BIT(2))
#define CTRL1_HOLD_KEEP             (BIT(7))

// Control Port 4 Register
// Run Control
#define CTRL4_RUN_MASK              (0x80)
#define CTRL4_RUN_STOP              (0x00)
#define CTRL4_RUN_NORMAL            (BIT(7))
// TX Source Select
#define CTRL4_TXSEL_MASK            (0x07)
#define CTRL4_TXSEL_RXP0            (0x00)
#define CTRL4_TXSEL_RXP1            (0x01)
#define CTRL4_TXSEL_RXP2            (0x02)
#define CTRL4_TXSEL_RXP3            (0x03)
#define CTRL4_TXSEL_RXP4            (0x04)
#define CTRL4_TXSEL_RXP5            (0x05)
#define CTRL4_TXSEL_RXP6            (0x06)
#define CTRL4_TXSEL_RXP7            (0x07)

// Serial Audio Data Format Register
// Master/Slave Mode Selection
#define SADF_MS_MASK                (0x80)
#define SADF_MS_SLAVE               (0x00)
#define SADF_MS_MASTER              (BIT(7))
// Resolution of the output data on SDOUT
#define SADF_RES_MASK               (0x30)
#define SADF_RES_24BIT              (0x00)
#define SADF_RES_20BIT              (BIT(4))
#define SADF_RES_16BIT              (BIT(5))
#define SADF_RES_DIRECT             (BIT(4)|BIT(5))

// Receiver Error Mask and Value
#define RERR_QCRC          (BIT(6))
#define RERR_CCRC          (BIT(5))
#define RERR_UNLOCK        (BIT(4))
#define RERR_VALID         (BIT(3))
#define RERR_CONF          (BIT(2))
#define RERR_BIPHASE       (BIT(1))
#define RERR_PARITY        (BIT(0))

const spi_list cs8416xlat[ cs8416max ] = { spirx0, spirx1, spirx2, spirx3 };	// converts cs asic in spi device selection
const uint8 cs8416init[] = 
{
    rx_Control1, /*(0x01)*/
    CTRL1_SWCLK_ENABLE|CTRL1_HOLD_KEEP,
    rx_Control4, /*(0x04)*/
    CTRL4_RUN_NORMAL|CTRL4_TXSEL_RXP1,
    rx_Serial_Audio_Data_Format, /*(0x05)*/
    SADF_MS_MASTER|SADF_RES_DIRECT,
    rx_Receiver_Error_Mask,
    RERR_QCRC|RERR_CCRC|RERR_UNLOCK|RERR_VALID|RERR_CONF|RERR_BIPHASE|RERR_PARITY,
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
} cs8416_load;	

/*** VARIABLE DECLARATIONS    ***/


/*****************************************************************************
 * NAME:       cs8416_SetDirectCopy
 *
 * SYNOPSYS:
 *    void cs8416_SetDirectCopy ( cs8416_list device, boolean direct )
 *
 * DESCRIPTION:
 *    This function will set the receiver for direct mode as requested. 
 *
 * PARAMETERS: 
 *    direct - The requested state of direct mode.
 * 
 * OUTPUTS:
 *
 * REVISION HISTORY:
 *    Joel Duggan
 *       (4 April 2008)
 ****************************************************************************/
void cs8416_SetDirectCopy (cs8416_list device, boolean direct)
{
   uint8 reg_val;
   
   cs8416_Read (device, rx_Serial_Audio_Data_Format, &reg_val);
   
   reg_val &= ~SADF_RES_MASK;

   if (direct)
      reg_val |= SADF_RES_DIRECT;
   
   cs8416_Write (device, rx_Serial_Audio_Data_Format, reg_val);
}

/*****************************************************************************
 * NAME:       cs8416_GetAudioFormat
 *
 * SYNOPSYS:
 *    uint8 cs8416_GetAudioFormat ( cs8416_list device )
 *
 * DESCRIPTION:
 *    This function will return the type of audio the receiver detects as present. 
 *
 * PARAMETERS: 
 *
 * OUTPUTS:
 *    Bit pack of AFD_PCM, AFD_IEC61937, AFD_DTS_LD, AFD_DTS_CD, AFD_DGTL_SIL,
 *       and AFD_96KHZ
 *
 * REVISION HISTORY:
 *    Joel Duggan
 *       (4 April 2008)
 ****************************************************************************/
uint8 cs8416_GetAudioFormat (cs8416_list device)
{
   uint8 reg_val;
   
   cs8416_Read (device, rx_Audio_Format_Detect, &reg_val);
   
   return (reg_val);
}

/*****************************************************************************
 * NAME:       cs8416_IsAudioPresent
 *
 * SYNOPSYS:
 *    boolean cs8416_IsAudioPresent ( cs8416_list device )
 *
 * DESCRIPTION:
 *    This function will check the receivers for valid audio present. 
 *
 * PARAMETERS: 
 *
 * OUTPUTS: TRUE/FALSE - Is there a valid audio signal?
 *
 * REVISION HISTORY:
 *    Joel Duggan
 *       (4 April 2008)
 ****************************************************************************/
boolean cs8416_IsAudioPresent (cs8416_list device)
{
   uint8 reg_val;
   
   cs8416_Read (device, rx_Receiver_Error, &reg_val);
   
   return (((reg_val&RERR_CONF)?FALSE:TRUE));
}

/*****************************************************************************
 * NAME:       cs8416_Init
 *
 * SYNOPSYS:
 *    void cs8416_Init ( void )
 *
 * DESCRIPTION:
 *    This function will initialize registers in the cs8416 audio asics rx 
 *
 * PARAMETERS: 
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Feb 8, 2005, Scot Browne, function created from Kizito.
 *    (NOT INSPECTED)
 ****************************************************************************/
void cs8416_Init ( void )
{
    unsigned int index;
    cs8416_list cs8416;
    uint8 data;
    
    for( cs8416 = cs8416start; cs8416 <= cs8416stop; cs8416++ )
    {
        for ( index = 0; index < sizeof( cs8416init )/2; index++ )
        {
            cs8416_Write( cs8416, cs8416init[index*2], cs8416init[(index*2)+1] );
        }
    }		
}

/*****************************************************************************
 * NAME:       cs8416_Write
 *
 * SYNOPSYS:
 *    uint8 cs8416_Write ( cs8416_list device, cs8416_load *load )
 *
 * DESCRIPTION:
 *    This function will cause a write to be initiated using requested registers and data
 *
 * PARAMETERS: 
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    April 10 , 2007, Scot Browne, function create.
 *    (NOT INSPECTED)
 ****************************************************************************/  
boolean cs8416_Write ( cs8416_list device, uint8 reg, uint8 data )
{
    cs8416_load    cs8416load;		// spi data and instructions 		 
    boolean         result;
    
    if ( device >= cs8416max )			// correct device?
    	return( FALSE );

    cs8416load.field.cmd   = 0x20;				// this is the write indication to asic
    cs8416load.field.reg   = reg;
    cs8416load.field.data  = data;
     
    spi_Select( cs8416xlat[ device ] );
    result = spi_Write( 3, cs8416load.array, CS8416TIMEOUT );
    spi_Deselect();
    return( result );
}

/*****************************************************************************
 * NAME:       cs8416_Read
 *
 * SYNOPSYS:
 *    uint8 cs8416_Read ( cs8416_list device, uint8 reg, uint8 *data  )
 *
 * DESCRIPTION:
 *    This function will cause a read to be initiated of requested registers
 *
 * PARAMETERS: 
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    April 10 , 2007, Scot Browne, function created.
 *    (NOT INSPECTED)
 ****************************************************************************/
boolean cs8416_Read ( cs8416_list device, uint8 reg, uint8 *data )
{
    cs8416_load    cs8416load;		// spi data and instructions 		 
    boolean         result;

    if ( data == NULL )				// no instructions to write
    	return( FALSE );
    if ( device >= cs8416max )			// correct device?
    	return( FALSE );
    

    cs8416load.field.cmd  = 0x20;				// tells asic we are writing (a reg. address next)
    cs8416load.field.reg  = reg;
    
    spi_Select( cs8416xlat[ device ] );
    result = spi_Write( 2, cs8416load.array, CS8416TIMEOUT );
    spi_Deselect();

    if (!result)
        return( FALSE );
            
    cs8416load.field.cmd = 0x21;					// read indicator
    cs8416load.field.reg =    0;					// 
    
    spi_Select( cs8416xlat[ device ] );
    result = spi_Read( 2, cs8416load.array, CS8416TIMEOUT );
    spi_Deselect();

    if (result)
    	*data = cs8416load.field.reg;			// data was read into this area

    return( result );
}

