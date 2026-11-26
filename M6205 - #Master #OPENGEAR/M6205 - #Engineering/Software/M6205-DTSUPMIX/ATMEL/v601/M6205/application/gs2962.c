/*******************************************************************************
 * FILENAME:
 *    gs2962.c
 *
 * PROJECT:
 *    M6205
 *
 * FILE DESCRIPTION:
 *    Gennum Serial Peripheral Interface to GS2962 Serializer.
 *
 * REVISION HISTORY:
 *    Glenn Greig (19 August 2010)
 *       Created.
 ******************************************************************************/

#include "gs2962.h"
#include "gspi.h"
#include "bits.h"

// this is the device ID for gspi functions
#define GS2962_SELECT  0x02    

// important GS2962 registers - GSS = GS serializer
#define GSS_IOPROC          0x00  // I/O processing control
#define GSS_DATA_FORMAT     0x04  // data format register

#define GSS_352M_OUT1_21    0x0A  // SMPTE 352M packet for stream 1 output
#define GSS_352M_OUT1_43    0x0B
#define GSS_352M_OUT2_21    0x0C  // SMPTE 352M packet for stream 2 output
#define GSS_352M_OUT2_43    0x0D

#define GSS_352M_IN1_21     0x0E  // SMPTE 352M packet from stream 1 input
#define GSS_352M_IN1_43     0x0F
#define GSS_352M_IN2_21     0x10  // SMPTE 352M packet from stream 2 input
#define GSS_352M_IN2_43     0x11

#define GSS_TOTAL_LINES     0x12  // Total lines per frame
#define GSS_TOTAL_WORDS     0x13  // Total words per line
#define GSS_ACTIVE_WORDS    0x14  // Active words per line
#define GSS_ACTIVE_LINES    0x15  // Active lines per frame

// SMPTE 352M frame rate
#define SMPTE352_50     0x0900
#define SMPTE352_60     0x0B00
#define SMPTE352_5994   0x0A00

//Ali-Add Start
#define SMPTE352_BYTE1_A   	  0x0089
#define SMPTE352_BYTE2_A   	  0xC000
#define SMPTE352_BYTE3_A   	  0x0000 
#define SMPTE352_BYTE4_A   	  0x0100
#define SMPTE352_BYTE1_B   	  0x008A
#define SMPTE352_BYTE2_B   	  0x4000 
#define SMPTE352_BYTE3_B   	  0x0000 
#define SMPTE352_BYTE4_B_1	  0x0100
#define SMPTE352_BYTE4_B_2    0x4100
//ALi-Add End

/**
 *  write a 16-bit word to the gs2962.
 *
 *  Params:
 *     addr   - address on device
 *     data   - value to be written
 */
void gs2962Write(uint16 addr, uint16 data)
{
   gspiWrite(GS2962_SELECT, addr, data);
}

/**
 *  read a 16-bit word from the gs2962.
 *
 *  Params:
 *     addr   - address on device
 *
 *  Return:
 *     value read from the specified address
 */
uint16 gs2962Read(uint16 addr)
{
   return gspiRead(GS2962_SELECT, addr);
}

/**
 *  Initialize the GS2962 registers on startup
 */
void gs2962Init(void)
{
   // add any necessary inits here
   gs2962Write(GSS_IOPROC, 0x0240);
}

/**
 * Set the 3G output level and export the correct SMPTE 352M packet
 */
void gs2962Set3GLevel(VidInfo *info, boolean outputB)
{
   uint16 regval = gs2962Read(GSS_IOPROC);
   
   if (info->standard == LOCK_3GA ||
       info->standard == LOCK_3GB)
   {
      uint16 frameRate = SMPTE352_50;
      if (info->format == GEN_1080P60) 
         frameRate = (info->mValue == M_1001 ? SMPTE352_5994 : SMPTE352_60);
         
      if (outputB)
      {
/* Ali-Rem Start         // enable conversion to level B
         gs2962Write(GSS_IOPROC, 0x0000);
         // output level B SMPTE 352M packet
         gs2962Write(GSS_352M_OUT1_21, 0xC08A | frameRate);
         gs2962Write(GSS_352M_OUT1_43, 0x0180);
         gs2962Write(GSS_352M_OUT2_21, 0xC08A | frameRate);
         gs2962Write(GSS_352M_OUT2_43, 0x4180); // Ali-Rem End */

//Ali-Add Start
         // enable conversion to level B
//         gs2962Write(GSS_IOPROC, 0x0000);
         gs2962Write(GSS_IOPROC, 0x0060); //Disable VPID
         // output level B SMPTE 352M packet
         gs2962Write(GSS_352M_OUT1_21, SMPTE352_BYTE2_B | SMPTE352_BYTE1_B | frameRate);
         gs2962Write(GSS_352M_OUT1_43, SMPTE352_BYTE4_B_1 | SMPTE352_BYTE3_B);
         gs2962Write(GSS_352M_OUT2_21, SMPTE352_BYTE2_B | SMPTE352_BYTE1_B | frameRate);
         gs2962Write(GSS_352M_OUT2_43, SMPTE352_BYTE4_B_2 | SMPTE352_BYTE3_B);
//Ali-Add End
      }
      else
      {
/*Ali-Rem Start         // output as level A (disable conversion to B)
         gs2962Write(GSS_IOPROC, 0x0200);
         // output level A SMPTE 352M packet
         gs2962Write(GSS_352M_OUT1_21, 0xC089 | frameRate);
         gs2962Write(GSS_352M_OUT1_43, 0x0180);
         gs2962Write(GSS_352M_OUT2_21, 0x0000);
         gs2962Write(GSS_352M_OUT2_43, 0x0000); //Ali-Rem End */

//Ali-Add Start
         // output level A SMPTE 352M packet
         gs2962Write(GSS_352M_OUT1_21, SMPTE352_BYTE2_A | SMPTE352_BYTE1_A | frameRate);
         gs2962Write(GSS_352M_OUT1_43, SMPTE352_BYTE4_A | SMPTE352_BYTE3_A);
         gs2962Write(GSS_352M_OUT2_21, SMPTE352_BYTE2_A | SMPTE352_BYTE1_A | frameRate);
         gs2962Write(GSS_352M_OUT2_43, SMPTE352_BYTE4_A | SMPTE352_BYTE3_A);
         // output as level A (disable conversion to B)
         gs2962Write(GSS_IOPROC, 0x0240);
//         gs2962Write(GSS_IOPROC, 0x0260); //Disable VPID
//Ali-Add End
      }
   }
   else
   {
      // SD/HD - output as is and do not add SMPTE 352M packet
      gs2962Write(GSS_IOPROC, 0x0240);
      gs2962Write(GSS_352M_OUT1_21, 0x0000);
      gs2962Write(GSS_352M_OUT1_43, 0x0000);
      gs2962Write(GSS_352M_OUT2_21, 0x0000);
      gs2962Write(GSS_352M_OUT2_43, 0x0000);
   }
}

