// Filename: gs1560a.c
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
//      This file contains the necessary functions to control the gs1560a asic
//      application


#include "common/types.h"
#include "platform/spi_lib.h"
#include "platform/gs1560a.h"

/*** CONSTANT DEFINITIONS     ***/
#define     GS1560ATIMEOUT      (200)       // times 8 microseconds to wait for completion

const spi_list gs1560axlat[gs1560amax] =
{ spiv0, spiv1 }; // converts gs asic in spi device selection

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
} gs1560a_load;

/*** VARIABLE DECLARATIONS    ***/

// structure to hold info about each standard
// add fields as required
typedef const struct
{
   const char* name;
} GS1560FormatInfo;

// info for each GS1560 input standard
GS1560FormatInfo gs1560Info[] =
{
/* 00 */   "720p 60",
/* 01 */   "720p 60EM",
/* 02 */   "720p 30",
/* 03 */   "720p 30EM",
/* 04 */   "720p 50",
/* 05 */   "720p 50EM",
/* 06 */   "720p 25",
/* 07 */   "720p 25EM",
/* 08 */   "720p 24",
/* 09 */   "720p 24EM",
/* 0A */   "1080i 60",
/* 0B */   "1080p 30",
/* 0C */   "1080i 50",
/* 0D */   "1080p 25",
/* 0E */   "1080p 25EM",
/* 0F */   "1080pSF 25EM",
/* 10 */   "1080p 24",
/* 11 */   "1080pSF 24",
/* 12 */   "1080p 24EM",
/* 13 */   "1080pSF 24EM",
/* 14 */   "1080i 50_295",
/* 15 */   "1035i 60",
/* 16 */   "480i 60",
/* 17 */   "Standard 525/507",
/* 18 */   "576i 50",
/* 19 */   "Generic 525/487",
/* 1A */   "Generic 625 (EM)",
/* 1B */   "Generic 525/507",
/* 1C */   "Reserved",
/* 1D */   "Unknown HD",
/* 1E */   "Unknown SD",
/* 1F */   "Reserved"
};
#define GS1560_MAX (sizeof(gs1560Info)/sizeof(GS1560FormatInfo))

/*** FUNCTION PROTOTYPES      ***/

/*****************************************************************************
 * NAME:       gs1560a_Init
 *
 * SYNOPSYS:
 *    void gs1560a_Init ( void )
 *
 * DESCRIPTION:
 *    This function will initialize registers in the gs1560a
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Feb 8, 2005, Scot Browne, function created from Kizito.
 *    (NOT INSPECTED)
 ****************************************************************************/
void gs1560a_Init ( void )
{
}

/*****************************************************************************
 * NAME:       gs1560a_Write
 *
 * SYNOPSYS:
 *    uint8 gs1560a_Write ( gs1560a_list device, uint16 reg, uint16 data )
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
boolean gs1560a_Write (gs1560a_list chan, uint16 reg, uint16 data)
{
    gs1560a_load    gs1560aload;    // write and data instructions for spi bus to asic
    boolean         result;

    if (chan >= gs1560amax)         // correct device?
        return FALSE;

    gs1560aload.field.reserved = 0x00;    // this is the write indication to asic
    gs1560aload.field.reg = (uint8) reg & 0x3f; // clear 2 upper bits (reserved by asic)
    gs1560aload.field.datamsb = ((uint8)( data >> 8 ));  // endian issue and clear reserved bits
    gs1560aload.field.datalsb = (uint8) data;

    spi_Select( gs1560axlat[ chan ] );
    result =  spi_Write( 4, gs1560aload.array, GS1560ATIMEOUT );
    spi_Deselect();
    return( result );
}

/*****************************************************************************
 * NAME:       gs1560a_Read
 *
 * SYNOPSYS:
 *    uint8 gs1560a_Read ( gs1560a_list device, uint16 reg, uint16 *data )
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
boolean gs1560a_Read (gs1560a_list chan, uint16 reg, uint16 *data)
{
    gs1560a_load    gs1560aload;    // write and data instructions for spi bus to asic
    boolean         result;

    if (data == NULL)          // no place for read value
        return FALSE ;
    if (chan >= gs1560amax)         // correct device?
        return FALSE ;

    gs1560aload.field.reserved = 0x80;       // read indicator
    gs1560aload.field.reg = (uint8) reg & 0x3f; // clear 2 upper bits (reserved by asic)

    spi_Select( gs1560axlat[ chan ] );
    result = spi_Read( 4, gs1560aload.array, GS1560ATIMEOUT );
    spi_Deselect();

    if (result)
        *data = (gs1560aload.field.datamsb << 8) | gs1560aload.field.datalsb;

    return result;
}

/*****************************************************************************
 * NAME:    gs1560a_ReadVideoStandard
 *
 * SYNOPSYS:
 *    uint8 gs1560a_Read(gs1560a_list device, boolean relaxed)
 *
 * DESCRIPTION:
 *    This function reads the video standard register from the deserializer.
 *
 * PARAMETERS:
 *    device - which device to read
 *    relaxed - if TRUE, make best effort to determine the standard when
 *              GS1560 calls it UNKNOWN_SD
 *
 * OUTPUTS: the video standard, see GS1560 data sheet Table 12
 *
 * REVISION HISTORY:
 *    Glenn Greig  (19 Feb 2006)
 *       Created.
 *    Glenn Greig  (31 Mar 2006)
 *       Modified to do best effort for UNKNOWN_SD.
 *    Glenn Greig  (23 Apr 2006)
 *       Do very best effort for UNKNOWN_SD (to fix problems at NAB).
 ****************************************************************************/
//#include <stdio.h>
uint8 gs1560a_ReadVideoStandard(gs1560a_list device, boolean relaxed)
{
   uint16 vstdreg;
   uint8  vstd;
   gs1560a_Read(device, DES_VIDEO_STANDARD, &vstdreg);
   vstd = (vstdreg >> 10) & 0x1f;

   // accept nonstandard video if
   if (vstd == GS1560_UNKNOWN_SD && relaxed)
   {
      uint16 linesPerFrame = 0;
      uint16 clocksPerLine = 0;
      gs1560a_Read(device, DES_LINES_PER_FRAME, &linesPerFrame);
      gs1560a_Read(device, DES_CLOCKS_PER_LINE, &clocksPerLine);
      if (linesPerFrame == 525 && clocksPerLine == 1716)
         vstd = GS1560_525;
      else if (linesPerFrame == 524 && clocksPerLine == 1716)
         vstd = GS1560_525;
      else if (linesPerFrame == 625 && clocksPerLine == 1728)
         vstd = GS1560_625;
//      else
//         cprintf("fmt %02x L %d p %d\n", vstd, linesPerFrame, clocksPerLine);
   }
   else if (vstd == GS1560_525_507 && relaxed)
   {
      vstd = GS1560_525;
   }

   return vstd;
}

/*****************************************************************************
 * NAME:    getGS1560FormatName
 *
 * SYNOPSYS:
 *    const char* getGS1560FormatName(uint8 standard)
 *
 * DESCRIPTION:
 *    This function returns the name of the specified input standard.
 *
 * PARAMETERS:
 *    standard - input standard from GS1560 datasheet table 3-9
 *
 * OUTPUTS: returns the associated name
 *
 * REVISION HISTORY:
 *    Glenn Greig (22 Feb 2006)
 *       Created.
 ****************************************************************************/
const char* getGS1560FormatName(uint8 standard)
{
   if (standard < GS1560_MAX)
      return gs1560Info[standard].name;
   else
      return "Unknown";
}
