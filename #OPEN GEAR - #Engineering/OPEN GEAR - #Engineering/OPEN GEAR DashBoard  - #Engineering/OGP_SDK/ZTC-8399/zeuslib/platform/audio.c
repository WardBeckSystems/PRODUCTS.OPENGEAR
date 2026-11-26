// Filename: audio.c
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
//      This module provides the software interface defining audio tables and monitoring


#include "platform/audio.h"

/*** TYPES DEFINITIONS        ***/


/*** CONSTANT DEFINITIONS           ***/

/*** VARIABLE DECLARATIONS    ***/

/*** FUNCTION PROTOTYPES      ***/


/*****************************************************************************
 * NAME:  getSourceType
 *
 * SYNOPSYS:
 *    int getSourceType( uint8 source )
 *
 * DESCRIPTION:
 *    This function will return the type of source that is passed in.
 *
 * PARAMETERS:
 *      source - the source to get type for.
 *
 * OUTPUTS: returns the type of Source.
 *      AUDIOSOURCETYPE_MUTE|AES|EMBEDDED|TONE|ANALOG
 *
 * REVISION HISTORY:
 *    Joel Duggan (06 Dec, 2007)
 *       Created.
 ****************************************************************************/
uint8 getSourceType (uint8 source)
{
   if (source == AUDIOSOURCE_MUTE)
      return (AUDIOSOURCETYPE_MUTE);
   else if (source >= AUDIOSOURCE_GRP1CH1 && source <= AUDIOSOURCE_GRP4CH4)
      return (AUDIOSOURCETYPE_EMBEDDED);
   else if (source >= AUDIOSOURCE_AES1A && source <= AUDIOSOURCE_AES8B)
      return (AUDIOSOURCETYPE_AES);
   else if (source >= AUDIOSOURCE_500HZTONE && source <= AUDIOSOURCE_4KHZTONE)
      return (AUDIOSOURCETYPE_TONE);
   else if (source >= AUDIOSOURCE_ANALOG1 && source <= AUDIOSOURCE_ANALOG8)
      return (AUDIOSOURCETYPE_ANALOG);
   else
      return (AUDIOSOURCETYPE_UNKNOWN);
}

/*****************************************************************************
 * NAME:  getPairChannelFromSource
 *
 * SYNOPSYS:
 *    boolean getPairChannelFromSource (uint8 source, uint8 *pair, uint8 *chan)
 *
 * DESCRIPTION:
 *    This function will fill in two passed paramters with the pair/group
 *    and channel of the incoming source.
 *
 * PARAMETERS:
 *    source - the source to get pair/group and channel for.
 *
 * OUTPUTS:
 *    TRUE - It could properly find the pair/group and channel for source.
 *    FALSE - It could not find the pair/group and channel for source.
 *       This will occur if a non-AES/Embedded is passed in.
 *
 * REVISION HISTORY:
 *    Joel Duggan (26 Feb, 2008)
 *       Created.
 ****************************************************************************/
boolean getPairChannelFromSource (uint8 source, uint8 *pair, uint8 *chan)
{
   uint8 srctype = getSourceType(source);
   boolean retval = FALSE;

   if (srctype == AUDIOSOURCETYPE_AES)
   {
      *pair = (source - AUDIOSOURCE_AESSTART) / AESCHAN_MAX;
      *chan = (source - AUDIOSOURCE_AESSTART) % AESCHAN_MAX;
      retval = TRUE;
   }
   else if (srctype == AUDIOSOURCETYPE_EMBEDDED)
   {
      *pair = (source - AUDIOSOURCE_EMBEDDEDSTART) / AUDIOCHAN_MAX;
      *chan = (source - AUDIOSOURCE_EMBEDDEDSTART) % AUDIOCHAN_MAX;
      retval = TRUE;
   }
   else if (srctype == AUDIOSOURCETYPE_ANALOG)
   {
      *pair = source - AUDIOSOURCE_ANALOGSTART;
      *chan = 0;
      retval = TRUE;
   }
   return (retval);
}

/*****************************************************************************
 * NAME:  getAESSourceFromPairChannel
 *
 * SYNOPSYS:
 *    uint8 getAESSourceFromPairChannel (uint8 pair, uint8 channel)
 *
 * DESCRIPTION:
 *    This function will return the source from a pair/channel passed in.
 *
 * PARAMETERS:
 *    pair - AES pair.  (NOT BOUNDS CHECKED, ASSUMED TO BE IN-RANGE)
 *    channel - The channel within the pair.  (NOT BOUNDS CHECKED, ASSUMED TO BE IN-RANGE)
 *
 * OUTPUTS:
 *      Returns the source.
 *
 * REVISION HISTORY:
 *    Joel Duggan (06 Dec, 2007)
 *       Created.
 ****************************************************************************/
uint8 getAESSourceFromPairChannel (uint8 pair, uint8 channel)
{
   uint8 source;

   source = AUDIOSOURCE_AESSTART + (pair*AESCHAN_MAX) + channel;

   return source;
}

/*****************************************************************************
 * NAME:  getEmbeddedSourceFromGroupChannel
 *
 * SYNOPSYS:
 *    uint8 getEmbeddedSourceFromGroupChannel (uint8 group, uint8 channel)
 *
 * DESCRIPTION:
 *    This function will return the source from a group/channel passed in.
 *
 * PARAMETERS:
 *    group - Embedded group.  (NOT BOUNDS CHECKED, ASSUMED TO BE IN-RANGE)
 *    channel - The channel within the group.  (NOT BOUNDS CHECKED, ASSUMED TO BE IN-RANGE)
 *
 * OUTPUTS:
 *      Returns the source.
 *
 * REVISION HISTORY:
 *    Joel Duggan (06 Dec, 2007)
 *       Created.
 ****************************************************************************/
uint8 getEmbeddedSourceFromGroupChannel (uint8 group, uint8 channel)
{
   uint8 source;

   source = AUDIOSOURCE_EMBEDDEDSTART + (group*AUDIOCHAN_MAX) + channel;

   return source;
}

/*****************************************************************************
 * NAME:  getAnalogSourceFromInput
 *
 * SYNOPSYS:
 *    uint8 getAnalogSourceFromInput (uint8 input)
 *
 * DESCRIPTION:
 *    This function will return the source from an input passed in.
 *
 * PARAMETERS:
 *    input - Analog.  (NOT BOUNDS CHECKED, ASSUMED TO BE IN-RANGE)
 *
 * OUTPUTS:
 *      Returns the source.
 *
 * REVISION HISTORY:
 *    Joel Duggan (08 Sept, 2008)
 *       Created.
 ****************************************************************************/
uint8 getAnalogSourceFromInput (uint8 input)
{
   uint8 source;

   source = AUDIOSOURCE_ANALOGSTART + input;

   return source;
}
