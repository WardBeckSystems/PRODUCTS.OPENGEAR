// Filename: spi_lib.c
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
// $Revision: 1.1 $ $Date: 2009/05/08 16:01:00 $                            
//                                                                          
// Description:
//      This file contains the necessary functions to control all aspects of 
//      the spi interface


/*** HEADER FILES TO INCLUDE  ***/
#include <ioCAN128v.h>
#include <macros.h>
#include <stdio.h>

#include "common/types.h"
#include "common/spintmr.h"
#include "platform/spi_lib.h"

/*** CONSTANT DEFINITIONS     ***/
#define SPI_DONEFLAG        BIT(0)          // 
#define SPI_TIMEOUTFLAG     BIT(1)          // timeout event flag

// serial chip select lines.
#define avr_spi0        (BIT(PC0)) 
#define avr_spi1        (BIT(PC1))
#define avr_spi2        (BIT(PC2))
#define avr_spi3        (BIT(PC3))
 
 
#define avr_sclk        (BIT(PB1))
#define avr_mosi        (BIT(PB2))
#define avr_miso        (BIT(PB3))
                        
#define avr_sp          (BIT(PE7))

const uint8     spiPortC[ spimax ] = 
{               // b3=PC3,b2=PC2,b1=PC1,b0=PC0
    0x00,       //rx0   - 
    0x01,       //rx1
    0x02,       //rx2
    0x03,       //rx3
    0x04,       //tx0
    0x05,       //tx1
    0x06,       //tx2
    0x07,       //tx3
    0x08,       //cg0
    0x09,       //cg1
    0x0a,       //v0
    0x0b,       //v1
    0x0c,       //vid0
    0x0d,       //vid1
    0x0e,       //mem-serflash
    0x01,       //daughter  ( gennum gs9350 or xfpga )
    0x04,       // daughter sfs registers for sync channel 1
    0x05,       // daughter sfs registers for sync channel 0
    0x06,       // daughter sfs registers for global control
    0x07,        //daughter card serial flash memory on sfs
};      
const uint8     spiPortE[ spimax ] = 
{               // b7=PE7
    0x80,       //rx0   - 
    0x80,       //rx1
    0x80,       //rx2
    0x80,       //rx3
    0x80,       //tx0
    0x80,       //tx1
    0x80,       //tx2
    0x80,       //tx3
    0x80,       //cg0
    0x80,       //cg1
    0x80,       //v0
    0x80,       //v1
    0x80,       //vid0
    0x80,       //vid1
    0x80,       //mem-serflash
    0x00,       //daughter (gennum gf9350 in udc )
    0x00,       // daughter sfs registers for sync channel 1
    0x00,       // daughter sfs registers for sync channel 0
    0x00,       // daughter sfs registers for global control
    0x00,       //daughter card serial flash memory on sfs
}; 
     
/*** TYPES DEFINITIONS        ***/
             
/*** VARIABLE DECLARATIONS    ***/         
                                             
/*** FUNCTION PROTOTYPES      ***/

/*****************************************************************************
 * NAME:       spi_Init
 *
 * SYNOPSYS:
 *    void spi_Init (void)
 *
 * DESCRIPTION:
 *    This function will initialize ports and controllers related to spi
 *
 * PARAMETERS: 
 *
 * OUTPUTS: void
 *
 * EXTERNAL VARIABLES MODIFIED: 
 *
 * EXAMPLES:
 *
*
 * REVISION HISTORY:
 *    Feb 8, 2005, Scot Browne, function created from Kizito.
 *    (NOT INSPECTED)
 *
 ****************************************************************************/
void spi_Init ( void )
{
    // enable, msb first, master mode, idle low, rising edge in middle, clock rate /4.                             
    SPCR =  BIT(SPE) | BIT(MSTR);  
    SPSR =  BIT(SPI2X );                                        // x2 speed operation.    
    
    DDRB  &=  ~(avr_miso);                                      // configure as input.
    PORTB &= ~(avr_miso);                                       // remove pullup on pin.                           
    DDRB  |=  (avr_sclk | avr_mosi | avr_spi4);                 // configure as outputs.
    PORTB |= avr_spi4;                                  // drive high to disable spi selection.
    
    DDRC  |= (avr_spi3 | avr_spi2 | avr_spi1 | avr_spi0);
    PORTC &= ~(avr_spi3 | avr_spi2 | avr_spi1 | avr_spi0);
    
    DDRE  |= avr_sp;
    PORTE |= avr_sp;                                    // drive high.
} //spi_Init  




/*****************************************************************************
 * NAME:       spi_Read
 *
 * SYNOPSYS:
 *    boolean spi_Read ( uint8 size, uint8 *buf, uint8 spitimeout ) 
 *
 * DESCRIPTION:
 *    This function will read directly from spi 
 *
 * PARAMETERS: 
 *
 * OUTPUTS: void
 *
 * EXTERNAL VARIABLES MODIFIED: 
 *
 * EXAMPLES:
 *
*
 * REVISION HISTORY:
 *    Mar 8, 2005, Scot Browne, function created 
 *    (NOT INSPECTED)
 *
 ****************************************************************************/
boolean spi_Read ( uint8 size, uint8 *buf, uint8 timeout ) 
{    
    uint8 flag  = 0;                                // used to sense how read completed
    uint8 index = 0;                                // counts progress of read

    if ( buf == NULL )                              // is data buffer to store result
        return( FALSE );
    
    if ( size == 0 )
        return(TRUE);                               //nothing to send
        
    if ( timeout )
        startSpinTimer(&flag, SPI_TIMEOUTFLAG, timeout );// how long to wait in loop
    
    if ( SPDR );                                            // clearing any unread junk in register                               
    SPDR = buf[ index ];                                    // launch first byte
    
    while( !flag )                                          // spin waiting for timeout or complete
    {
        if (SPSR & (BIT(SPIF)))                             // write complete
        {
            buf[ index++ ] = SPDR;                          // store in provided data area
            if ( index >= size )
                flag = SPI_DONEFLAG;
            else
                SPDR = buf[ index ];                        // launch first byte
        }
    }
   
    stopSpinTimer();
    
    if ( flag & SPI_DONEFLAG )                              // wait finished due to conversion or timeout?
        return( TRUE );
    else
        return( FALSE );
} // spi_Read   

/*****************************************************************************
 * NAME:       spi_Write
 *
 * SYNOPSYS:
 *    boolean spi_Write ( uint8 size, uint8 *buf, uint8 spitimeout ) 
 *
 * DESCRIPTION:
 *    This function will write directly to spi 
 *
 * PARAMETERS: 
 *
 * OUTPUTS: void
 *
 * EXTERNAL VARIABLES MODIFIED: 
 *
 * EXAMPLES:
 *
*
 * REVISION HISTORY:
 *    Mar 8, 2005, Scot Browne, function created 
 *    (NOT INSPECTED)
 *
 ****************************************************************************/
boolean spi_Write ( uint8 size, uint8 *buf, uint8 timeout ) 
{
    uint8 flag  = 0;                                // used to sense how write completed
    uint8 index = 0;                                // counts progress of write

    if ( buf == NULL )                              // is data buffer to store result
        return( FALSE );
    
    if ( size == 0 )
        return(TRUE);                               //nothing to send
            
    if ( timeout )
        startSpinTimer(&flag, SPI_TIMEOUTFLAG, timeout);// how long to wait in loop
    
    if ( SPDR );                                        // clearing any unread junk in register                               
    SPDR = buf[ index++ ];                           // launch first byte

    while( !flag )                                  // spin waiting for conversion or timeout
    {
        if (SPSR & (BIT(SPIF)))                         // write complete
        {
            if ( index >= size )
                flag = SPI_DONEFLAG;  
            else         
                SPDR = buf[ index++ ];         // launch new byte
        }
    }
        
    stopSpinTimer();
    
    if ( flag & SPI_DONEFLAG )                          // wait finished due to conversion or timeout?
        return( TRUE );
    else
        return( FALSE );
} // spi_Write  


/*****************************************************************************
 * NAME:       spi_Select
 *
 * SYNOPSYS:
 *    uint8 spi_Select ( spi_list device )
 *
 * DESCRIPTION:
 *    This function manipulates chip selects to spi can communicate with device
 *
 * PARAMETERS: 
 *
 * OUTPUTS: 
 *
 * EXTERNAL VARIABLES MODIFIED: 
 *
 * EXAMPLES:
 *
*
 * REVISION HISTORY:
 *    mar 8, 2005, Scot Browne, function created 
 *    (NOT INSPECTED)
 *
 ****************************************************************************/
void spi_Select( spi_list device )
{
    if ( device < spimax )
    {
        PORTB |= (avr_spi4);                                        // slave select high so noone is ready to interface
        
        PORTC &= ~(avr_spi3 | avr_spi2 | avr_spi1 | avr_spi0);      // deselect all 
        PORTC |=  spiPortC[ device ];                               // select proper pins for spi chip select
        
        PORTE &= ~( avr_sp );                                       // deselect fpga
        PORTE |= spiPortE[ device ];                                // select proper pin for spi chip select
    }
    
    PORTB &= ~(avr_spi4);                                       // slave select low so device is now ready
}

/*****************************************************************************
 * NAME:       spi_Select
 *
 * SYNOPSYS:
 *    uint8 spi_Select ( spi_list device )
 *
 * DESCRIPTION:
 *    This function manipulates turns off spi chip select to all devices
 *
 * PARAMETERS: 
 *
 * OUTPUTS: 
 *
 * EXTERNAL VARIABLES MODIFIED: 
 *
 * EXAMPLES:
 *
*
 * REVISION HISTORY:
 *    Jun 22 2005, Scot Browne, function created 
 *    (NOT INSPECTED)
 *
 ****************************************************************************/
void spi_Deselect( void )
{
//    PORTE |= ( avr_sp );                                       // deselect fpga
    PORTB |= (avr_spi4);                                        // slave select high so noone is ready to interface                               // slave select low so device is now ready
//    PORTC &= ~(avr_spi3 | avr_spi2 | avr_spi1 | avr_spi0);      // deselect all 
}
