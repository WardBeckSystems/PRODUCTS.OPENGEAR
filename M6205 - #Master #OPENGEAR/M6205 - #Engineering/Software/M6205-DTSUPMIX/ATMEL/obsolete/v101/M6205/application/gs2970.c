/*******************************************************************************
 * FILENAME:
 *    gs2970.c
 *
 * PROJECT:
 *    M6205
 *
 * FILE DESCRIPTION:
 *    Gennum Serial Peripheral Interface to GS2970 Deserializer.
 *
 * REVISION HISTORY:
 *    Glenn Greig (19 August 2010)
 *       Created.
 ******************************************************************************/

#include "gs2970.h"
#include "gspi.h"
#include "bits.h"

// this is the device ID for gspi functions
#define GS2970_SELECT  0x01

// important GS2970 registers - GSR = GS receiver
#define GSR_IOPROC_1        0x00  // I/O processing control
#define GSR_IOPROC_2        0x01
#define GSR_DATA_FORMAT_DS1 0x06  // Video format for stream 1
#define GSR_DATA_FORMAT_DS2 0x07  // Video format for stream 2
#define GSR_IOCONFIG_1      0x08  // configures STAT[2:0]
#define GSR_IOCONFIG_2      0x09  // configures STAT[5:3]

//Ali-Add Start
#define GSR_ANC_CONTROL		0x0A
#define GSR_ANC_TYPE1_AP1	0x0F
#define GSR_ANC_TYPE1_AP2	0x14
//Ali-Add End

#define GSR_352M_DS1_21     0x19  // SMPTE 352M packet from stream 1
#define GSR_352M_DS1_43     0x1A
#define GSR_352M_DS2_21     0x1B  // SMPTE 352M packet from stream 2
#define GSR_352M_DS3_43     0x1C
#define GSR_352M_INS_21     0x1D  // SMPTE 352M packet to be inserted after B/A
#define GSR_352M_INS_43     0x1E

#define GSR_ACTIVE_WORDS    0x1F  // Active words per line
#define GSR_TOTAL_WORDS     0x20  // Total words per line
#define GSR_TOTAL_LINES     0x21  // Total lines per frame
#define GSR_RASTER_TIMING   0x22  // Timing plus active lines per field

// STAT configuration register and values
#define IO_CONFIG2   0x0009
#define RATE_DET_0   0x000B
#define RATE_DET_1   0x000C
#define PLL_LOCKED   0x0003

//Ali-Add Start
#define SMPTE352_50           0x0900
#define SMPTE352_60     	  0x0B00
#define SMPTE352_5994   	  0x0A00

#define SMPTE352_BYTE1_A   	  0x0089
#define SMPTE352_BYTE2_A   	  0xC000
#define SMPTE352_BYTE3_A   	  0x0000 
#define SMPTE352_BYTE4_A   	  0x0100
#define SMPTE352_BYTE1_B   	  0x008A
#define SMPTE352_BYTE2_B   	  0x4000 
#define SMPTE352_BYTE3_B   	  0x0000 
#define SMPTE352_BYTE4_B_1	  0x0100
#define SMPTE352_BYTE4_B_2    0x4100

#define SMPTE352_DID		  0x4100
#define SMPTE352_SDID		  0x0001
//ALi-Add End

/**
 *  write a 16-bit word to the gs2970.
 *
 *  Params:
 *     addr   - address on device
 *     data   - value to be written
 */
void gs2970Write(uint16 addr, uint16 data)
{
   gspiWrite(GS2970_SELECT, addr, data);
}

/**
 *  read a 16-bit word from the gs2970.
 *
 *  Params:
 *     addr   - address on device
 *
 *  Return:
 *     value read from the specified address
 */
uint16 gs2970Read(uint16 addr)
{
   return gspiRead(GS2970_SELECT, addr);
}

/**
 *  Initialize the GS2970 registers on startup
 */
void gs2970Init(void)
{
   // clear ioproc_2 bit 8 to enable conversion of level B to level A
   // set ioproc_2 bit 10 to inhibit insertion of SMPTE 352M packets
//   gs2970Write(GSR_IOPROC_2, 0x0400);
   // output RATE_DET[1:0] on STAT[5:4] and LOCKED on STAT[3] 
   gs2970Write(GSR_IOCONFIG_2, 
              (RATE_DET_1 << 10) | (RATE_DET_0 << 5) | PLL_LOCKED);
}

/**
 *  check video standard register to see if video is SDI
 */
static boolean isSdiFormat(uint16 regval)
{
   return (regval & 0xFF) == 0x66; 
}

/**
 *  read the video info into the structure provided.
 *
 *  Params:
 *     info  - structure to store the data
 */
void gs2970ReadVidInfo(VidInfo *info)
{
   uint16 reg06;  // register 06h: DATA_FORMAT_DS1 - format for stream 1
   uint16 reg07;  // register 07h: DATA_FORMAT_DS2 - format for stream 2
   uint16 reg22;  // register 22h: RASTER_STRUC_4 - data rate, etc.
   uint8  standard;
   uint8  rateSel;
   uint8  locked;

   if (info == NULL)
      return;
   
   reg22  =  gs2970Read(0x22);
   locked = (reg22 & BIT12 ? 1 : 0);

   if (locked)
   {
      reg06 = gs2970Read(GSR_DATA_FORMAT_DS1);
      reg07 = gs2970Read(GSR_DATA_FORMAT_DS2);
      
      rateSel = (reg22 >> 14) & 0x03;
      
      if (rateSel == 0)
         info->standard = LOCK_HD;  
      else if (rateSel == 2)
         info->standard = LOCK_3GA;  
      else 
         info->standard = LOCK_SD;  

      info->mValue     = (reg22 & BIT13 ? M_1001 : M_1000);
      info->interlaced = (reg22 & BIT11 ? INTERLACED : PROGRESSIVE);

      info->format = (reg06 >> 8) & 0x3F;
      info->activeWords = gs2970Read(GSR_ACTIVE_WORDS) & 0x3FFF;
      info->totalWords  = gs2970Read(GSR_TOTAL_WORDS) & 0x3FFF;
      info->activeLines = reg22 & 0x07FF;
      info->totalLines  = gs2970Read(GSR_TOTAL_LINES) & 0x07FF;
      
      // check for 3G level B
      if ((info->standard == LOCK_3GA) && (reg06 == reg07) &&
           isSdiFormat(reg06))
      {
         info->standard = LOCK_3GB;
         // if it is reported as interlaced, mark as progressive
         if (info->interlaced == INTERLACED)
         {
            info->interlaced = PROGRESSIVE;
            info->activeLines *= 2;
         }
         if (info->format == GEN_1080I60)
            info->format = GEN_1080P60;
         else if (info->format == GEN_1080I50)
            info->format = GEN_1080P50;
      }
   }
   else
   {
      info->standard = LOCK_NONE; 
      info->format = 0;
      info->mValue = 0;
      info->interlaced = 0;    
      info->activeWords = 0;
      info->totalWords = 0;
      info->activeLines = 0;
      info->totalLines = 0;
   }
}

/**
 * Set the 352m payload identifier to be written on conversion from B to A
 *
 * Parameters:  outputA - if true, always convert B to A
 *
 * TODO:  this function is now poorly named
 * TODO:  if we always want level A, can we just config the register to 0x0400 on boot?
 * TODO:  deprecated... remove
 */
void gs2970SetPayloadID(VidInfo *info, boolean outputA)
{
   uint16 frameRate = SMPTE352_50;

   if ((info->standard == LOCK_3GB) || (info->standard == LOCK_3GA))
   {
      if (outputA)
      {
         // convert to level A, but inhibit 352 insert
//Ali-Rem         gs2970Write(GSR_IOPROC_2, 0x0400);
//Ali-Add Start
         if (info->format == GEN_1080P60) 
            frameRate = (info->mValue == M_1001 ? SMPTE352_5994 : SMPTE352_60);
		 gs2970Write(GSR_352M_INS_21, SMPTE352_BYTE2_A | SMPTE352_BYTE1_A | frameRate);
		 gs2970Write(GSR_352M_INS_43, SMPTE352_BYTE4_A | SMPTE352_BYTE3_A);
         gs2970Write(GSR_IOPROC_2, 0x0080);
		 //gs2970Write(GSR_ANC_TYPE1_AP1, SMPTE352_DID | SMPTE352_SDID);
		 //gs2970Write(GSR_ANC_TYPE1_AP2, SMPTE352_DID | SMPTE352_SDID);
		 //gs2970Write(GSR_ANC_CONTROL, 0x0006);
		 		   
//Ali-Add End
      }
      else
      {
         // leave as level B
         gs2970Write(GSR_IOPROC_2, 0x0100);
      }
   }
   else
   {
      // Gennum default value for this register
      gs2970Write(GSR_IOPROC_2, 0x0100);
   }
}

/**
 * read the HD audio detect register 
 */
uint8 gs2970ReadHDAudioDetect(void)
{
   return ((gs2970Read(0x202) >> 1) & 0x0F);
}

/**
 * read the SD audio detect register 
 */
uint8 gs2970ReadSDAudioDetect(void)
{
   return ((gs2970Read(0x403) >> 4) & 0x0F);
}


