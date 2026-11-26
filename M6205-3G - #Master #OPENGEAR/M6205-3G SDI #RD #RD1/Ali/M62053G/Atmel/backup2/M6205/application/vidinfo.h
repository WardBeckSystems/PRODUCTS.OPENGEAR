/*******************************************************************************
 * FILENAME:
 *    vidinfo.h
 *
 * PROJECT:
 *    M6205
 *
 * FILE DESCRIPTION:
 *    Defines some useful structures for passing around info.
 *
 * REVISION HISTORY:
 *    Glenn Greig (30 August 2010)
 *       Created.
 ******************************************************************************/

#ifndef __VIDINFO_H
#define __VIDINFO_H

#include "common/types.h"

// video standard
#define LOCK_NONE      0
#define LOCK_SD        1 
#define LOCK_HD        2
#define LOCK_3GA       3
#define LOCK_3GB       4

// rate divisor
#define M_1001         1
#define M_1000         0

// fields per frame
#define INTERLACED     1
#define PROGRESSIVE    0

// audio format
#define AUDIO_NONE     0
#define AUDIO_PCM      1

// video standards from GS2970 datasheet Table 4.11
#define GEN_720P60      0x00
#define GEN_720P60EM    0x01
#define GEN_720P30      0x02
#define GEN_720P30EM    0x03
#define GEN_720P50      0x04
#define GEN_720P50EM    0x05
#define GEN_720P25      0x06
#define GEN_720P25EM    0x07
#define GEN_720P24      0x08
#define GEN_720P24EM    0x09
#define GEN_1080I60     0x0A
#define GEN_1080P30     0x0B
#define GEN_1080I50     0x0C
#define GEN_1080P25     0x0D
#define GEN_1080P25EM   0x0E
#define GEN_1080SF25EM  0x0F

#define GEN_1080P24     0x10
#define GEN_1080SF24    0x11
#define GEN_1080P24EM   0x12
#define GEN_1080SF24EM  0x13
#define GEN_1035I60     0x14
#define GEN_1080I50X    0x15
#define GEN_487I60      0x16
#define GEN_507I60      0x17
#define GEN_576I50      0x18
#define GEN_487I60GEN   0x19
#define GEN_625I50GEN   0x1A
#define GEN_UNKNOWN_HD  0x1D
#define GEN_UNKNOWN_SD  0x1E
#define GEN_RESERVED    0x1F

#define GEN_1080P60     0x2B
#define GEN_1080P50     0x2D
#define GEN_UNKNOWN_3G  0x3C

// structure holding the video information
typedef struct _VidInfo
{
   uint8    standard;        // no_lock, sd, hd, 3G 
   uint8    format;          // gennum-specific format identifier
   uint8    mValue;          // rate divisor
   uint8    interlaced;      // interlaced or progressive    
   uint16   activeWords;     // active words per line
   uint16   totalWords;      // total words per line
   uint16   activeLines;     // active lines per field
   uint16   totalLines;      // total lines per frame
} VidInfo;

// structure holding the audio information
typedef struct _AudInfo
{
   uint8    groupDetect;     // 4 groups shown in low 4 bits 
   uint8    pairDetect;      // 8 pairs shown in 8 bits
   uint8    audioFlags;      // error flags 
   uint8    aesFormat[8];    // format for each embedded pair
} AudInfo;

/** display the content of the structure */
void displayVidInfo(VidInfo *info);

/** copy vidinfo from source to dest */
void copyVidInfo(VidInfo *dest, VidInfo *source);

#endif
