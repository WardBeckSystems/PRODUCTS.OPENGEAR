// Filename: adclib.c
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
// $Revision: 1.1 $ $Date: 2009/05/08 16:00:47 $                            
//                                                                          
// Description:
//      Driver for the AVR internal 10-bit ADC.


#include <ioCAN128v.h>
#include <macros.h>

#include "common/adclib.h"

#define ADC_BIN      32  // bin size in counts
#define MAX_BIN      32  // number of bins in 10-bit register
#define ADC_ROUND    16  // half-bin used for rounding

/*****************************************************************************
 * NAME:
 *    getAdcValue
 *
 * SYNOPSYS:
 *    unsigned int getAdcValue(unsigned char channel)
 *
 * DESCRIPTION:
 *    Reads the specified ADC channel
 *
 * PARAMETERS:
 *    channel - which channel to read (0-7)
 *
 * RETURNS:
 *    Returns the 10-bit value as an unsigned int
 *
 * REVISION HISTORY:
 *    Glenn Greig (15 Feb 2005)
 *        Created.
 ****************************************************************************/
unsigned int getAdcValue(unsigned char channel)
{
   if (channel < ADC_CHANNELS)
   {
      // select the channel and external Vcc reference
      ADMUX  = BIT(REFS0) | (channel & 0x07);
      // turn on the ADC and set the clock divisor
      ADCSRA = BIT(ADEN) | BIT(ADPS2) | BIT(ADPS1) | BIT(ADPS0);
      // start the conversion
      ADCSRA |= BIT(ADSC);
      
      // spin until it is done
      while (ADCSRA & BIT(ADSC))
         ;
      return ADC;
   }
   
   return 0;
}

/*****************************************************************************
 * NAME:
 *    getAdcBin
 *
 * SYNOPSYS:
 *    unsigned int getAdcBin(unsigned char channel)
 *
 * DESCRIPTION:
 *    Reads the specified ADC channel and converts it to a bin using
 *    the Zeus standard resistor values.
 *
 * PARAMETERS:
 *    channel - which channel to read (0-7)
 *
 * RETURNS:
 *    Returns the scaled value (0 to 31)
 *
 * REVISION HISTORY:
 *    Glenn Greig (15 Feb 2005)
 *        Created.
 ****************************************************************************/
unsigned int getAdcBin(unsigned char channel)
{
   return MAX_BIN - (getAdcValue(channel) + ADC_ROUND) / ADC_BIN;
}

/*****************************************************************************
 * NAME:
 *    getAdcBin
 *
 * SYNOPSYS:
 *    unsigned int getAdcBin(unsigned char channel)
 *
 * DESCRIPTION:
 *    Reads the specified ADC channel and converts it to a letter using
 *    the Zeus standard resistor values.  Used for board type and rev.
 *
 * PARAMETERS:
 *    channel - which channel to read (0-7)
 *
 * RETURNS:
 *    Returns the scaled value (@, A, B, etc.)
 *
 * REVISION HISTORY:
 *    Glenn Greig (15 Feb 2005)
 *        Created.
 ****************************************************************************/
/*Ali-Rem Start unsigned char getAdcLetter(unsigned char channel)
{
   unsigned int   adc = getAdcBin(channel);
   
   if ( adc )
        return '@' + getAdcBin(channel);
   else
        return ' ';
} //Ali-Rem End */

/*****************************************************************************
 * NAME:
 *    getSlotID
 *
 * SYNOPSYS:
 *    unsigned char getSlotID(void)
 *
 * DESCRIPTION:
 *    Reads the slot ID from ADC channel 0.
 *
 * PARAMETERS:
 *    none
 *
 * RETURNS:
 *    Returns the slot ID (1 to 32) - or 0 for the FINC
 *
 * REVISION HISTORY:
 *    Glenn Greig (15 Feb 2005)
 *        Created.
 ****************************************************************************/
unsigned char getSlotID(void)
{
#ifndef FINC_AVR
   return 1 + getAdcBin(ADC_SLOTID);
#else
   return 0;
#endif
}

/*****************************************************************************
 * NAME:
 *    getRearModuleType
 *
 * SYNOPSYS:
 *    int getRearModuleType(void)
 *
 * DESCRIPTION:
 *    Reads the rear module type from ADC channel 1.
 *
 * PARAMETERS:
 *    none
 *
 * RETURNS:
 *    Returns the rear module type (0 to 31); 0 = none.
 *
 * REVISION HISTORY:
 *    Glenn Greig (16 Apr 2006)
 *        Created.
 ****************************************************************************/
/*Ali-Rem Start int getRearModuleType(void)
{
   return getAdcBin(ADC_BMTYPE);
} //Ali-Rem End */

/*****************************************************************************
 * NAME:
 *    getOptionCardType
 *
 * SYNOPSYS:
 *    int getOptionCardType(void)
 *
 * DESCRIPTION:
 *    Reads the option card type from ADC channel 4.
 *
 * PARAMETERS:
 *    none
 *
 * RETURNS:
 *    Returns the option card type (0 to 31); 0 = none.
 *
 * REVISION HISTORY:
 *    Glenn Greig (16 Apr 2006)
 *        Created.
 ****************************************************************************/
/*Ali-Rem Start int getOptionCardType(void)
{
   return getAdcBin(ADC_DAUGHTER);
} //Ali-Rem End */

/**
 * Read the board type from ADC channel 5.
 */
/*Ali-Rem Start int getBoardType(void)
{
   return getAdcBin(ADC_BOARDTYPE);
}//Ali-Rem End */

/*****************************************************************************
 * NAME:
 *    getBoardIssue
 *
 * SYNOPSYS:
 *    int getBoardIssue(void)
 *
 * DESCRIPTION:
 *    Reads the board issue from ADC.
 *
 * PARAMETERS:
 *    none
 *
 * RETURNS:
 *    Returns the board issue.
 *
 * REVISION HISTORY:
 *    Joel Duggan (25 Feb 2008)
 *        Created.
 ****************************************************************************/
/* Ali-Rem Start int getBoardIssue(void)
{
   return getAdcBin(ADC_BOARDISSUE);
} //Ali-Rem End */

/*****************************************************************************
 * NAME:
 *    getBoardRevision
 *
 * SYNOPSYS:
 *    int getBoardRevision(void)
 *
 * DESCRIPTION:
 *    Reads the board revision from ADC.
 *
 * PARAMETERS:
 *    none
 *
 * RETURNS:
 *    Returns the board revision.
 *
 * REVISION HISTORY:
 *    Joel Duggan (25 Feb 2008)
 *        Created.
 ****************************************************************************/
/* Ali-Rem Start int getBoardRevision(void)
{
   return getAdcBin(ADC_BOARDREV);
} //Ali-Rem End */
