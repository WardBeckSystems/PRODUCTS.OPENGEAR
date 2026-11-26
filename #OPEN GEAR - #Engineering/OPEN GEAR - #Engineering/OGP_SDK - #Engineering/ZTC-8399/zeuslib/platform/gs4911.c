// Filename: gs4911.c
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
//      the control of the gs4911 asic


#include <stdio.h>
#include <stdlib.h>
#include "common/hexio.h"
#include "common/vidtypes.h"
#include "platform/gs4911.h"
#include "platform/spi_lib.h"
#include "platform/s2p_lib.h"

/*** CONSTANT DEFINITIONS           ***/
#define GS4911TIMEOUT                       (200)         // times 8 microseconds to wait for spi write

const spi_list gs4911xlat[ vidchmax ] = 
{ spicg0, spicg1 };     // converts gs asic in spi device selection

/*** TYPES DEFINITIONS        ***/                      // write instruction set on comm with device
typedef union
{
    uint16     value;
    struct 
    {
        uint16              : 4;            // reserved         b[3:0]
        uint16 fsync        : 1;            // fsync inversion  b[4]
        uint16              :11;            // reserved         b[15:5]       
    } field;
} gs4911Polarity;

typedef union
{
    uint8   array[4];
    struct 
    {                                               // 
        uint8   regmsb;                     // 
        uint8   reglsb;                     // only fill into lower 6 bits
        uint8   datamsb;                    // most significant byte of data to write to register or where read is stored
        uint8   datalsb;                    // least significant byte
    } field;
} gs4911_load;

typedef const struct
{
   uint8 compatibleSD;
   const char* name;
} GS4911FormatInfo;
               
/*** VARIABLE DECLARATIONS    ***/

// this table provides the name and a compatible SD standard
// for each standard defined in GS4911 datasheet Table 1-2.
GS4911FormatInfo fmtInfo[] =
{
   { GS4911_NONE, "No signal"        },  // 0 - no reference
   { GS4911_NONE, "4fsc 525i"        },  // 1 - not supported
   { GS4911_NONE, "PAL 625/25i"      },  // 2 - not supported
   { GS4911_525,  "480i 59.94"       },  // 3
   { GS4911_625,  "576i 50"          },  // 4
   { GS4911_525,  "525/18MHz"        },  // 5
   { GS4911_625,  "625/18MHz"        },  // 6
   { GS4911_525,  "720x486/59.94i"   },  // 7
   { GS4911_625,  "720x576/50i"      },  // 8
   { GS4911_525,  "720x483/59.94p"   },  // 9
   { GS4911_625,  "720x576/50p"      },  // 10
   { GS4911_625,  "720p 60"          },  // 11
   { GS4911_525,  "720p 59.94"       },  // 12
   { GS4911_625,  "720p 50"          },  // 13
   { GS4911_625,  "720p 30"          },  // 14
   { GS4911_525,  "720p 29.97"       },  // 15
   { GS4911_625,  "720p 25"          },  // 16
   { GS4911_625,  "720p 24"          },  // 17
   { GS4911_525,  "720p 23.98"       },  // 18
   { GS4911_625,  "1035i 60"         },  // 19
   { GS4911_525,  "1035i 59.94"      },  // 20
   { GS4911_625,  "1080p 60"         },  // 21
   { GS4911_525,  "1080p 59.94"      },  // 22
   { GS4911_625,  "1080p 50"         },  // 23
   { GS4911_NONE, "Reserved"         },  // 24 - reserved
   { GS4911_625,  "1080i 60"         },  // 25
   { GS4911_525,  "1080i 59.94"      },  // 26
   { GS4911_625,  "1080i 50"         },  // 27
   { GS4911_NONE, "Reserved"         },  // 28 - reserved
   { GS4911_625,  "1080p 30"         },  // 29
   { GS4911_625,  "1080pSF 30"       },  // 30
   { GS4911_525,  "1080p 29.97"      },  // 31
   { GS4911_525,  "1080pSF 29.97"    },  // 32
   { GS4911_625,  "1080p 25"         },  // 33
   { GS4911_625,  "1080pSF 25"       },  // 34
   { GS4911_625,  "1080p 24"         },  // 35
   { GS4911_625,  "1080pSF 24"       },  // 36
   { GS4911_525,  "1080p 23.98"      },  // 37
   { GS4911_525,  "1080pSF 23.98"    },  // 38
};
#define GS4911_MAX  (sizeof(fmtInfo) / sizeof(GS4911FormatInfo))    
                                                
/*****************************************************************************
 * NAME:       gs4911_Write
 *
 * SYNOPSYS:
 *    uint8 gs4911_Write ( gs4911_list device, uint16 reg, uint16 data)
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
boolean gs4911_Write ( videoChan chan, uint16 reg, uint16 data )
{       
    gs4911_load     gs4911load;               // write instructions on spi bus to asic
    boolean         result;
    
    if ( chan >= vidchmax )                         // proper channel selected?
        return( FALSE );
    
    gs4911load.field.regmsb = ((uint8)( reg >> 8 )) & 0x0f;     // endian issue and clear reserved bits
    gs4911load.field.reglsb = (uint8) reg;
    gs4911load.field.datamsb = ((uint8)( data >> 8 ));    // endian issue and clear reserved bits
    gs4911load.field.datalsb = (uint8) data;

    spi_Select(  gs4911xlat[ chan ] );                  // mux to clock gen chip
    result = spi_Write( 4, gs4911load.array, GS4911TIMEOUT );
    spi_Deselect();
    return( result );
}

/*****************************************************************************
 * NAME:       gs4911_Read
 *
 * SYNOPSYS:
 *    uint8 gs4911_Read ( gs4911_list device, uint16 reg, uint16 *data )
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
boolean gs4911_Read ( videoChan chan, uint16 reg, uint16 *data )
{
    gs4911_load     gs4911load;               // write instructions on spi bus to asic
    boolean         result;

    if ( data == NULL )                         // no place to put read value
        return( FALSE );
    if ( chan >= vidchmax )                  // correct device?
        return( FALSE );
    
    gs4911load.field.regmsb = ((uint8)( reg >> 8 )) & 0x0f;     // endian issue and clear reserved bits
    gs4911load.field.regmsb |= 0x80;                                    // read indicator set
    gs4911load.field.reglsb = (uint8) reg;
    
    spi_Select(  gs4911xlat[ chan ] );                  // mux to clock gen chip
    result = spi_Read( 4, gs4911load.array, GS4911TIMEOUT );
    spi_Deselect();

    if (result)
        *data = (gs4911load.field.datamsb << 8) | gs4911load.field.datalsb;

    return( result );
}

/*****************************************************************************
 * NAME:    gs4911_ReadInputStandard
 *
 * SYNOPSYS:
 *    uint8 gs4911_ReadInputStandard(videoChan chan)
 *
 * DESCRIPTION:
 *    This function returns the input standard from the GS4911.
 *
 * PARAMETERS: 
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Feb 8, 2005, Scot Browne, function created.
 *    (NOT INSPECTED)
 ****************************************************************************/
uint8 gs4911_ReadInputStandard(videoChan chan)
{
   uint16 vstdreg;
   gs4911_Read(chan, GS4911_INPUT_STD, &vstdreg);
   return (vstdreg & 0x3f);
}

/*****************************************************************************
 * NAME:    gs4911_ResetVsync
 *
 * SYNOPSYS:
 *    uint8 gs4911_ResetVsync(videoChan chan)
 *
 * DESCRIPTION:
 *    This function resets the line-based counters on the GS4911B.
 *    This is sometimes required when genlocking 59.94 Hz HD to SD
 *    or vice versa, to ensure the absolute timing between input and output
 *    is deterministic.  See GS4911B data sheet for this register.
 *
 * PARAMETERS:
 *    chan - which clock gen to reset
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Glenn Greig (28 Mar 2006)
 *       Created.
 ****************************************************************************/
void gs4911_ResetVsync(videoChan chan)
{
   // just toggle bit 15 - all other bits zero
   gs4911_Write(chan, GS4911_VSYNC_RESET, 0x8000);
   gs4911_Write(chan, GS4911_VSYNC_RESET, 0x0000);
}

/*****************************************************************************
 * NAME:    getGS4911FormatName
 *
 * SYNOPSYS:
 *    const char* getGS4911FormatName(uint8 standard)
 *
 * DESCRIPTION:
 *    This function returns the name of the specified input standard.
 *
 * PARAMETERS:
 *    standard - input standard from GS4911 datasheet table 1-2 
 *
 * OUTPUTS: returns the associated name
 *
 * REVISION HISTORY:
 *    Glenn Greig (22 Feb 2006)
 *       Created.
 ****************************************************************************/
const char* getGS4911FormatName(uint8 standard)
{
   if (standard < GS4911_MAX)
      return fmtInfo[standard].name;
   else
      return "Unknown";
}

/*****************************************************************************
 * NAME:    isGS4911FormatCompatible
 *
 * SYNOPSYS:
 *    boolean isGS4911FormatCompatible(uint8 input, uint8 output)
 *
 * DESCRIPTION:
 *    This function determines if the GS4911 can genlock the specified
 *    output format to the given input reference.
 *    This basically encodes the genlock compatibility matrix given in 
 *    GS4911 datasheet table 3-4. 
 *
 * PARAMETERS:
 *    input  - input standard from GS4911 datasheet table 1-2 
 *    output - output standard from GS4911 datasheet table 1-2 
 *
 * OUTPUTS: returns the associated name
 *
 * REVISION HISTORY:
 *    Glenn Greig (22 Feb 2006)
 *       Created.
 ****************************************************************************/
boolean isGS4911FormatCompatible(uint8 input, uint8 output)
{
   if (input < GS4911_MAX && output < GS4911_MAX)
   {
      uint8 inSD  = fmtInfo[input].compatibleSD;
      uint8 outSD = fmtInfo[output].compatibleSD;
      return (inSD == outSD) && (inSD != GS4911_NONE);
   }
   else
      return FALSE;
}

/*****************************************************************************
 * NAME:   setGS4911Format
 *
 * SYNOPSYS:
 *    void setGS4911Format ( videoChan chan, uint8 regval )
 *
 * DESCRIPTION:
 *    This function will program the clock gen chips with the given format 
 *
 * PARAMETERS:
 *    regval - the video standard from the GS4911 data sheet 
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Aug 30, 2005, Scot Browne, function created.
 *    (NOT INSPECTED)
 ****************************************************************************/
void setGS4911Format ( videoChan chan, uint8 regval )
{
    switch( chan )
    {
        case vidch0:
            s2p_Set( s2pc0rst, 0 );
            s2p_Set( s2pc0vid, regval );
            s2p_Set( s2pc0rst, 1 );
            break;
        case vidch1:
            s2p_Set( s2pc1rst, 0 );
            s2p_Set( s2pc1vid, regval );
            s2p_Set( s2pc1rst, 1 );
            break;
    }

//    gs4911_Write( chan, 0x16, 0x02 );  // drift lock instead of crash lock on new reference
    gs4911_Write( chan, 0x16, 0x00 );  // actually we want to crash lock

#ifdef NONA_CG
    gs4911_Write( chan, 0x2c, 0x0001 );
    gs4911_Write( chan, 0x2d, 0x0001 );
    gs4911_Write( chan, 0x2e, 0x0001 );
#endif
}

/*****************************************************************************
 * NAME:   getGS4911HSyncToEavClocks
 *
 * SYNOPSYS:
 *    void clearGS4911RunWindow(videoChan chan)
 *
 * DESCRIPTION:
 *    This configures the CG to relock after a single missed H pulse
 *
 * PARAMETERS:
 *    vidoeChan - selects gs 0 or gs 1 
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Glenn Greig (25 April 2008)
 *      Created.
 ****************************************************************************/
void clearGS4911RunWindow(videoChan chan)
{
   uint16  data;
    
   gs4911_Read(chan, GS4911_LOCK_CONFIG, &data);
   data &= 0xfff8;
   gs4911_Write(chan, GS4911_LOCK_CONFIG, data);
}

/*****************************************************************************
 * NAME:   getGS4911HSyncToEavClocks
 *
 * SYNOPSYS:
 *    uint16   getGS4911HSyncToEavClocks( videoChan chan )
 *
 * DESCRIPTION:
 *    This function will returns the number of clocks for HSync to end of active video
 *
 * PARAMETERS:
 *    vidoeChan - selects gs 0 or gs 1 
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Scot Browne (June 2, 2006) function created.
 *    (NOT INSPECTED)
 ****************************************************************************/
uint16   getGS4911HSyncToEavClocks( videoChan chan )
{
    uint16  data;
    
    if ( gs4911_Read( chan, cg_Hsync_To_EAV, &data ) )
        return( data );
    else
        return( 0 );    
}

/*****************************************************************************
 * NAME:   setGS4911InvertFsyncPolarity
 *
 * SYNOPSYS:
 *    void setGS4911InvertFsyncPolarity( boolean polarity)
 *
 * DESCRIPTION:
 *    This function will control the polarity bit of the polarity register
 *     temporary for use in 720p applications until fpga fix is made
 * PARAMETERS:
 *    true - polarity inversion on 
 *    false - polarity off
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Scot Browne (June 2, 2006) function created.
 *    (NOT INSPECTED)
 ****************************************************************************/
void setGS4911InvertFsyncPolarity( videoChan chan, boolean polarity)
{
    gs4911Polarity  data;
    
    if ( gs4911_Read( chan, cg_Polarity, &data.value ) )
    {
        data.field.fsync = polarity;
        gs4911_Write( chan, cg_Polarity, data.value );
    }
    
}
