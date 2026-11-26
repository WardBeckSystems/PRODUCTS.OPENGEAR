// Filename: s2p_lib.c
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
//      the serial to parallel and parallel to serial shift-chain


#include <ioCAN128v.h>
#include <macros.h>
#include <stdio.h>
#include <stdlib.h>

#include "platform/s2p_lib.h"

/*** CONSTANT DEFINITIONS     ***/
#define ser_reg                 (BIT(PB4)) 
#define ser_dout                (BIT(PB5))
#define ser_clk                 (BIT(PB6))
#define ser_din                 (BIT(PB7))
#define ser_load                (BIT(PD4))

#ifdef PRE_ISS2
#define ser_rst                 (BIT(PE3))
#define ser_clr                 (BIT(PC4))
#else
#define ser_rst                 (BIT(PC4))
#endif

#define S2PREG_MAX              6
#define S2PREG_BITS             8

/*** TYPES DEFINITIONS        ***/
typedef struct  
{
    uint16 c0_asr : 3;        // cg0 (GS4911) audio sample rate
    uint16 c1_asr : 3;        // cg1 (GS4911) audio sample rate
    uint16 c0_reset : 1;      // cg0 (GS4911) reset
    uint16 c1_reset : 1;      // cg1 (GS4911) reset
            
    uint16 c0_vid_std : 6;    // cg0 (GS4911) video standard selection
    uint16 daug_spare : 1;    // daughter card (UDC E21)
    uint16 mem_we : 1;        // daughter card (GF9351 INPUT_LOCK1)
            
    uint16 c1_vid_std: 6;     // cg1 (GS4911) video standard selection
    uint16 hislink_en1_n : 1; // MC100EP57DT SEL1 (PSB output selection)
    uint16 hslink_sel : 1;    // channel 1 GS1560 IPSEL (PSB input selection)
                    
    uint16 vm_sel : 2;        // AD8184 video mux select
    uint16 hislink_en0_n: 1;  // MC100EP57DT SEL0 (PSB output selection)
    uint16 ve_reset_n : 1;    // ADV7194 (encoder) reset
    uint16 v0_reset : 1;      // channel 0 GS1560 reset
    uint16 v1_reset : 1;      // channel 1 GS1560 reset
    uint16 vid0_reset : 1;    // channel 0 GS1532 reset
    uint16 vid1_reset : 1;    // channel 1 GS1532 reset
                      
    uint16 rx0_rst : 1;       // reset CS8415 audio receiver channel 0
    uint16 rx1_rst : 1;       // channel 1
    uint16 rx2_rst : 1;       // channel 2
    uint16 rx3_rst : 1;       // channel 3
    uint16 tx0_rst : 1;       // reset DIT4096 audio transmitter channel 0
    uint16 tx1_rst : 1;       // channel 1
    uint16 tx2_rst : 1;       // channel 2
    uint16 tx3_rst : 1;       // channel 3
             
    uint16 src0_rst : 1;      // reset CS8421 sample rate converter channel 0
    uint16 src1_rst : 1;      // channel 1
    uint16 src2_rst : 1;      // channel 2
    uint16 src3_rst : 1;      // channel 3
    uint16 src4_rst : 1;      // channel 4
    uint16 src5_rst : 1;      // channel 5
    uint16 src6_rst : 1;      // channel 6
    uint16 src7_rst : 1;      // channel 7             
} s2p_reg;

/*** VARIABLE DECLARATIONS    ***/   

s2p_reg         s2pchain;                       // working copy of registers in s2p chain
const s2p_reg   s2pinit = 
{       
    3, 3, 1, 1,              // clock gens enabled, with ASR = 3  
    3, 1, 0,                 // 
    3, 1, 0,
    2, 1, 0, 1, 1, 1, 1,
    1, 1, 1, 1, 1, 1, 1, 1,  // audio rx and tx enabled
    1, 1, 1, 1, 1, 1, 1, 1   // audio sample rate converters enabled
};
                                
/*** FUNCTION PROTOTYPES      ***/
void    s2pWriteChain(void);

/*****************************************************************************
 * NAME:       s2p_Init
 *
 * SYNOPSYS:
 *    void s2p_Init (void)
 *
 * DESCRIPTION:
 *    This function will initialize ports and controllers related to shift chain
 *
 * PARAMETERS: 
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Feb 8, 2005, Scot Browne, function created from Kizito.
 *    (NOT INSPECTED)
 ****************************************************************************/
void s2p_Init ( void)
{               
    DDRB  |=  ser_reg | ser_dout | ser_clk;  // outputs.
    DDRB  &=  ~(ser_din);                    // inputs.
    PORTB |= ser_din;         // pullup on din input.       
    PORTB &= ~(ser_reg | ser_dout | ser_clk); // clear the outputs.
    
#ifdef PRE_ISS2
    DDRC  |= ser_clr;
    PORTC &= ~ser_clr;   // clear serial chain by  set to zero.
    PORTC |=  ser_clr;   // set to high.
#else
    DDRC  |= ser_rst; // output.
    PORTC &= ~ser_rst;  // clear shift register.
    PORTC |=  ser_rst;  // remove shift register clear. 
#endif    

    DDRD  |=  ser_load;  //output.
    PORTD &= ~ser_load;
    
#ifdef PRE_ISS2
    DDRE  |= ser_rst; // output.
    PORTE &= ~ser_rst;  // clear shift register.
    PORTE |=  ser_rst;  // remove shift register clear. 
#endif    
            
    s2pchain = s2pinit; // make working copy from initial values
    s2pWriteChain();
}

/*****************************************************************************
 * NAME:       s2p_Write
 *
 * SYNOPSYS:
 *    void s2p_Write (void)
 *
 * DESCRIPTION:
 *    This function controls writes to shift-chain and latch parallel outputs
 *
 * PARAMETERS: 
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Feb 8, 2005, Scot Browne, function created from Kizito.
 *    (NOT INSPECTED)
 ****************************************************************************/
void s2p_Write ( uint8 *s2preg ) 
{
     uint8 i,j;
     
     if ( s2preg == NULL )                           // don't change registers
             return;
    
     PORTB &= ~ser_clk;                              // clear clock line to start. 
                                     
     for( j = S2PREG_MAX; j > 0; j-- )               // shift out all registers bit by bit (MSB) first
             for( i = S2PREG_BITS; i > 0; i-- ) 
             {
                     if ( s2preg[ j-1 ] & BIT(i-1) ) // decide 1 or 0 bit to xfer
                             PORTB |= ser_dout;
                     else  
                             PORTB &= ~ser_dout;
                     
                    PORTB |= ser_clk;        // clock the data out
                    PORTB &= ~ser_clk;
             } // inner for loop
             
    PORTB |= ser_reg;  // latch the data into the output registers.
    PORTB &= ~ser_reg; 
}

/*****************************************************************************
 * NAME:       s2pWriteChain
 *
 * SYNOPSYS:
 *    void s2pWriteChain(void)
 *
 * DESCRIPTION:
 *    This function just writes the current s2p settings to the hardware.
 *
 * PARAMETERS: 
 *    none
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Glenn Greig (2006 Jan 25)
 *       Created.
 ****************************************************************************/
void s2pWriteChain(void)
{
   s2p_Write((uint8 *)&s2pchain);      
}

/*****************************************************************************
 * NAME:       s2p_Read
 *
 * SYNOPSYS:
 *    uint16 s2p_Read (void)
 *
 * DESCRIPTION:
 *    This function controls reads from shift-chain from latched parallel inputs
 *
 * PARAMETERS: 
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Feb 8, 2005, Scot Browne, function created from Kizito.
 *    (NOT INSPECTED)
 ****************************************************************************/
uint16 s2p_Read ( void ) 
{
    uint16  temp;
    uint8 i;
            
    PORTD &= ~ser_load;             // clear data load line to start.       
    PORTB &= ~ser_clk;              // clear clock line to start.           
    PORTD |=  ser_load;             // clock data load line
            
    for( i = 0; i < 16; i++ )       // clock in parallel bits from shift chain. 1st(MSB) is ready now
    {    
            temp <<= 1;             // shift preceeding bits over to make room for new LSB
            
            if (PINB & ser_din)     // decide bit 1 or 0 and keep result
                    temp++;       
    
            PORTB |= ser_clk;       // clock in new bit
            PORTB &= ~ser_clk;
    } // for loop.           
    
    PORTD &= ~ser_load;     // bring the data load line low.  
    
    return( temp ); 
}

/*****************************************************************************
 * NAME:       s2p_Set
 *
 * SYNOPSYS:
 *    void s2p_Set ( s2p_list device )
 *
 * DESCRIPTION:
 *    This function changes an output bit(s) in the s2p shift chain
 *
 * PARAMETERS: 
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Mar 21, 2005, Scot Browne, function created.
 *    (NOT INSPECTED)
 ****************************************************************************/
boolean s2p_Set ( s2p_list device, uint8 value ) 
{
    if ( device >= s2pmax )
        return( FALSE );
            
    switch( device )
    {
        case s2pc0rst:
            if ( value > 1 )
                return( FALSE );
                
            s2pchain.c0_reset = value;
            break;               
        case s2pc1rst:
            if ( value > 1 )
                return( FALSE );
                
            s2pchain.c1_reset = value;
            break;               
        case s2pc0vid:
            if ( value > 0x3f )
                return( FALSE );
                
            s2pchain.c0_vid_std = value;
            break;
        case s2pc1vid:
            if ( value > 0x3f )
                return( FALSE );
                
            s2pchain.c1_vid_std = value;
            break;
        case s2pdaug:
            if ( value > 1 )
                return( FALSE );
                
            s2pchain.daug_spare = value;
            break;
        case s2pve:
            if ( value > 1 )
                return( FALSE );
                        
            s2pchain.ve_reset_n = value;
            break;
        case s2pdes0:
            if ( value > 1 )
                return( FALSE );
                        
            s2pchain.v0_reset = value;
            break;
        case s2pdes1:
            if ( value > 1 )
                return( FALSE );
                        
            s2pchain.v1_reset = value;
            break;
        case s2pser0:
            if ( value > 1 )
                return( FALSE );
                        
            s2pchain.vid0_reset = value;
            break;
        case s2pser1:
            if ( value > 1 )
                return( FALSE );
                        
            s2pchain.vid1_reset = value;
            break;
    } // switch
    
    s2pWriteChain();       
    return( TRUE );
}

/*****************************************************************************
 * NAME:       selectReference
 *
 * SYNOPSYS:
 *    void selectReference(uint8 source)
 *
 * DESCRIPTION:
 *    This function selects an analog reference via the AD8184 video mux 
 *
 * PARAMETERS: 
 *    source - which source to choose
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Glenn Greig (2006 Jan 25)
 *       Created.
 ****************************************************************************/
void selectReference(uint8 source)
{
   s2pchain.vm_sel = source & 0x03;
   s2pWriteChain();      
}

/*****************************************************************************
 * NAME:       flipDeserializerReset
 *
 * SYNOPSYS:
 *    void flipDeserializerReset(uint8 device)
 *
 * DESCRIPTION:
 *    This function toggles reset line for selected deserializer device
 *
 * PARAMETERS: 
 *    device - des 0 or des 1
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Scot Browne (2006 Sept 21)
 *       Created.
 ****************************************************************************/
void flipDeserializerReset(uint8 device)
{
    switch ( device )
    {
        case 0:
            s2pchain.v0_reset ^= 1;       
            break;
           
        case 1:
            s2pchain.v1_reset ^= 1;       
            break;
    }
    s2pWriteChain();     
}

/*****************************************************************************
 * NAME:       flipSerializerReset
 *
 * SYNOPSYS:
 *    void flipSerializerReset(uint8 device)
 *
 * DESCRIPTION:
 *    This function toggles reset line for selected serializer device
 *
 * PARAMETERS: 
 *    device - ser 0 or ser 1
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Scot Browne (2006 Sept 21)
 *       Created.
 ****************************************************************************/
void flipSerializerReset(uint8 device)
{
    switch ( device )
    {
        case 0:
            s2pchain.vid0_reset ^= 1;     
            break;
           
        case 1:
            s2pchain.vid1_reset ^= 1;       
            break;
    }
    s2pWriteChain();     
}

