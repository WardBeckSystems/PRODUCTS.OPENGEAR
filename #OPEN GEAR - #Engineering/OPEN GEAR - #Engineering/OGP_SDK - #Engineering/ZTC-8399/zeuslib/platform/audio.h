// Filename: audio.h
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
//      This module provides the software interface to the audio tables and monitoring.

#ifndef __AUDIO_H_
#define __AUDIO_H_

/*** HEADER FILES TO INCLUDE  ***/
//#include "platform/fpga_lib.h"
#include <macros.h>
//#include "common/types.h"
#include "common/vidtypes.h"

/*** CONSTANT  DEFINITIONS              ***/
#define AUDIOSAMPLES_PER_MS 48
#define AUDIOGROUP_ENABLE_DEFAULT TRUE

typedef enum
{
    ANALOGINPUT_1,   ANALOGINPUT_START = ANALOGINPUT_1, ANALOGINPUT_DEFAULT = ANALOGINPUT_1,
    ANALOGINPUT_2,
    ANALOGINPUT_3,
    ANALOGINPUT_4,
    ANALOGINPUT_5,
    ANALOGINPUT_6,
    ANALOGINPUT_7,
    ANALOGINPUT_8,   ANALOGINPUT_STOP = ANALOGINPUT_8,
    ANALOGINPUT_MAX
}e_analogInput;

typedef enum
{
    AESINPUT_1,   AESINPUT_START = AESINPUT_1, AESINPUT_DEFAULT = AESINPUT_1,
    AESINPUT_2,
    AESINPUT_3,
    AESINPUT_4,
    AESINPUT_5,
    AESINPUT_6,
    AESINPUT_7,
    AESINPUT_8,   AESINPUT_STOP = AESINPUT_8,
    AESINPUT_MAX
}e_aesInput;

typedef enum
{
    AESOUTPUT_1,   AESOUTPUT_START = AESOUTPUT_1, AESOUTPUT_DEFAULT = AESOUTPUT_1,
    AESOUTPUT_2,
    AESOUTPUT_3,
    AESOUTPUT_4,   AESOUTPUT_STOP = AESOUTPUT_4,
    AESOUTPUT_MAX
}e_aesOutput;

typedef enum
{
    AESCHAN_1, AESCHAN_START = AESCHAN_1,
    AESCHAN_2, AESCHAN_STOP =  AESCHAN_2,
    AESCHAN_MAX,
} eAesChans;

typedef enum
{
    AUDIOCHAN_1, AUDIOCHAN_START = AUDIOCHAN_1,
    AUDIOCHAN_2,
    AUDIOCHAN_3,
    AUDIOCHAN_4, AUDIOCHAN_STOP = AUDIOCHAN_4,
    AUDIOCHAN_MAX,
} eAudioChans;

typedef enum
{
    AUDIOGROUP_1,      AUDIOGROUP_START = AUDIOGROUP_1, AUDIOGROUP_DEFAULT = AUDIOGROUP_1,
    AUDIOGROUP_2,
    AUDIOGROUP_3,
    AUDIOGROUP_4,      AUDIOGROUP_STOP = AUDIOGROUP_4,
    AUDIOGROUP_MAX
}e_audioGroup;

// Audio sources
typedef enum
{
   AUDIOSOURCE_MUTE = 0,
   AUDIOSOURCE_DEFAULT = AUDIOSOURCE_MUTE,
   AUDIOSOURCE_MIN = AUDIOSOURCE_MUTE,
   AUDIOSOURCE_GRP1CH1 = 1,
   AUDIOSOURCE_EMBEDDEDSTART = AUDIOSOURCE_GRP1CH1,
   AUDIOSOURCE_GRP1CH2 = 2,
   AUDIOSOURCE_GRP1CH3 = 3,
   AUDIOSOURCE_GRP1CH4 = 4,
   AUDIOSOURCE_GRP2CH1 = 5,
   AUDIOSOURCE_GRP2CH2 = 6,
   AUDIOSOURCE_GRP2CH3 = 7,
   AUDIOSOURCE_GRP2CH4 = 8,
   AUDIOSOURCE_GRP3CH1 = 9,
   AUDIOSOURCE_GRP3CH2 = 10,
   AUDIOSOURCE_GRP3CH3 = 11,
   AUDIOSOURCE_GRP3CH4 = 12,
   AUDIOSOURCE_GRP4CH1 = 13,
   AUDIOSOURCE_GRP4CH2 = 14,
   AUDIOSOURCE_GRP4CH3 = 15,
   AUDIOSOURCE_GRP4CH4 = 16,
   AUDIOSOURCE_AES1A = 17,
   AUDIOSOURCE_AESSTART = AUDIOSOURCE_AES1A,
   AUDIOSOURCE_AES1B = 18,
   AUDIOSOURCE_AES2A = 19,
   AUDIOSOURCE_AES2B = 20,
   AUDIOSOURCE_AES3A = 21,
   AUDIOSOURCE_AES3B = 22,
   AUDIOSOURCE_AES4A = 23,
   AUDIOSOURCE_AES4B = 24,
   AUDIOSOURCE_AES5A = 25,
   AUDIOSOURCE_AES5B = 26,
   AUDIOSOURCE_AES6A = 27,
   AUDIOSOURCE_AES6B = 28,
   AUDIOSOURCE_AES7A = 29,
   AUDIOSOURCE_AES7B = 30,
   AUDIOSOURCE_AES8A = 31,
   AUDIOSOURCE_AES8B = 32,
   AUDIOSOURCE_500HZTONE = 33,
   AUDIOSOURCE_TONESTART = AUDIOSOURCE_500HZTONE,
   AUDIOSOURCE_1KHZTONE = 34,
   AUDIOSOURCE_2KHZTONE = 35,
   AUDIOSOURCE_4KHZTONE = 36,
   AUDIOSOURCE_ANALOG1 = 37,
   AUDIOSOURCE_ANALOGSTART = AUDIOSOURCE_ANALOG1,
   AUDIOSOURCE_ANALOG2 = 38,
   AUDIOSOURCE_ANALOG3 = 39,
   AUDIOSOURCE_ANALOG4 = 40,
   AUDIOSOURCE_ANALOG5 = 41,
   AUDIOSOURCE_ANALOG6 = 42,
   AUDIOSOURCE_ANALOG7 = 43,
   AUDIOSOURCE_ANALOG8 = 44,
   AUDIOSOURCE_MAX = AUDIOSOURCE_ANALOG8,
}e_audioInputs;

#define AUDIOSOURCETYPE_MUTE        0
#define AUDIOSOURCETYPE_AES         1
#define AUDIOSOURCETYPE_EMBEDDED    2
#define AUDIOSOURCETYPE_TONE        3
#define AUDIOSOURCETYPE_ANALOG      4
#define AUDIOSOURCETYPE_UNKNOWN     5

/*** TYPES DEFINITIONS              ***/

/*** CONSTANT DEFINITIONS           ***/

/***  EXTERNAL FUNCTION PROTOTYPES     ***/

uint8 getSourceType (uint8 source);
boolean getPairChannelFromSource (uint8 source, uint8 *pair, uint8 *chan);
uint8 getAESSourceFromPairChannel (uint8 pair, uint8 channel);
uint8 getEmbeddedSourceFromGroupChannel (uint8 group, uint8 channel);
uint8 getAnalogSourceFromInput (uint8 input);

/*======================================================*/
/*  Functions related to general FPGA operation         */
/*======================================================*/

#endif
