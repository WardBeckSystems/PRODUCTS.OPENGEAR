// Filename: procamp.c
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
//      This file contains functions and parameter definitions to control 
//      the proc amp settings on the 8220 platform card (via the FPGA).


//#include <stdio.h>

#include "common/errlog.h"
#include "common/checkarg.h"

#include "params/intchoice.h"
#include "params/intparam.h"
#include "params/intrange.h"
#include "params/paramdef.h"
#include "framework/parman.h"
 
#include "platform/fpga_lib.h"
#include "platform/procamp.h"

// min, max and default gain levels
#define PA_MIN_GAIN       0
#define PA_MAX_GAIN       200
#define PA_UNITY_GAIN     100
#define PA_ROUND_GAIN      50    // for rounding

// min, max and default luma offset
#define PA_MIN_OFFSET     -60
#define PA_MAX_OFFSET     160
#define PA_ZERO_OFFSET      0

// scale factors from FPGA
#define PA_UNITY_SCALE    0x800  // unity gain in FPGA
#define PA_BLACK_ZERO     0x80   // zero black level
#define PA_BLACK_SCALE    2      // 60 user units = 120 counts

// EE tags for each object
#define TAG_VIDEO1_GAIN    OID_VIDEO1_GAIN
#define TAG_CHROMA1_GAIN   OID_CHROMA1_GAIN
#define TAG_CB1_GAIN       OID_CB1_GAIN
#define TAG_CR1_GAIN       OID_CR1_GAIN
#define TAG_BLACK1_OFFSET  OID_BLACK1_OFFSET

// structure to hold the current settings in RAM
typedef struct
{
   uint16  videoGain;      // video gain 0 to 200%
   uint16  chromaGain;     // combined chroma gain
   uint16  cbGain;         // CB gain (blue) 0 to 200%
   uint16  crGain;         // CR gain (red) 0 to 200%
   int16   blackOffset;    // black level offset (signed)
   boolean changed;        // has anything changed
} ProcAmpSettings;

// current proc amp settings - initialized to defaults
static ProcAmpSettings settings1 = 
{
   PA_UNITY_GAIN,
   PA_UNITY_GAIN,
   PA_UNITY_GAIN,
   PA_UNITY_GAIN,
   PA_ZERO_OFFSET,
   TRUE
};

/*****************************************************************************
 * NAME:  getProcAmp1VideoGain
 *
 * SYNOPSYS:
 *    int getProcAmp1VideoGain(void)
 *
 * DESCRIPTION:
 *    This function returns the current luma gain setting.
 *
 * PARAMETERS:  none 
 *
 * OUTPUTS: the gain setting (0 to 200)
 *
 * REVISION HISTORY:
 *    Glenn Greig (15 Feb 2006)
 *       Adapted from SFS code by Scot Browne.
 ****************************************************************************/ 
int getProcAmp1VideoGain(void)
{
   return settings1.videoGain;
}

/*****************************************************************************
 * NAME:  setProcAmp1VideoGain
 *
 * SYNOPSYS:
 *    void setProcAmp1VideoGain(int gain)
 *
 * DESCRIPTION:
 *    This function changes the luma gain setting.
 *
 * PARAMETERS:
 *    gain - the new gain setting
 *
 * OUTPUTS: none
 *
 * REVISION HISTORY:
 *    Glenn Greig (15 Feb 2006)
 *       Adapted from SFS code by Scot Browne.
 ****************************************************************************/ 
void setProcAmp1VideoGain(int gain)
{
   if (gain >= PA_MIN_GAIN && gain <= PA_MAX_GAIN && gain != settings1.videoGain)
   {
      errlog(LOG_INFO, "set proc amp video gain to %d\n", gain);
      settings1.videoGain = gain;
      settings1.changed = TRUE;
   } 
}

/*****************************************************************************
 * NAME:  getProcAmp1ChromaGain
 *
 * SYNOPSYS:
 *    int getProcAmp1ChromaGain(void)
 *
 * DESCRIPTION:
 *    This function returns the current chroma gain setting.
 *
 * PARAMETERS:  none 
 *
 * OUTPUTS: the gain setting (0 to 200)
 *
 * REVISION HISTORY:
 *    Glenn Greig (15 Feb 2006)
 *       Adapted from SFS code by Scot Browne.
 ****************************************************************************/ 
int getProcAmp1ChromaGain(void)
{
   return settings1.chromaGain;
}

/*****************************************************************************
 * NAME:  setProcAmp1ChromaGain
 *
 * SYNOPSYS:
 *    void setProcAmp1ChromaGain(int gain)
 *
 * DESCRIPTION:
 *    This function changes the chroma gain setting.
 *
 * PARAMETERS:
 *    gain - the new gain setting
 *
 * OUTPUTS: none
 *
 * REVISION HISTORY:
 *    Glenn Greig (15 Feb 2006)
 *       Adapted from SFS code by Scot Browne.
 ****************************************************************************/ 
void setProcAmp1ChromaGain(int gain)
{
   if (gain >= PA_MIN_GAIN && gain <= PA_MAX_GAIN && gain != settings1.chromaGain)
   {
      errlog(LOG_INFO, "set proc amp chroma gain to %d\n", gain);
      settings1.chromaGain = gain;
      settings1.changed = TRUE;
   } 
}

/*****************************************************************************
 * NAME:  getProcAmp1CbGain
 *
 * SYNOPSYS:
 *    int getProcAmp1CbGain(void)
 *
 * DESCRIPTION:
 *    This function returns the current Cb (blue) gain setting.
 *
 * PARAMETERS:  none 
 *
 * OUTPUTS: the gain setting (0 to 200)
 *
 * REVISION HISTORY:
 *    Glenn Greig (15 Feb 2006)
 *       Adapted from SFS code by Scot Browne.
 ****************************************************************************/ 
int getProcAmp1CbGain(void)
{
   return settings1.cbGain;
}

/*****************************************************************************
 * NAME:  setProcAmp1CbGain
 *
 * SYNOPSYS:
 *    void setProcAmp1CbGain(int gain)
 *
 * DESCRIPTION:
 *    This function changes the Cb (blue) gain setting.
 *
 * PARAMETERS:
 *    gain - the new gain setting
 *
 * OUTPUTS: none
 *
 * REVISION HISTORY:
 *    Glenn Greig (15 Feb 2006)
 *       Adapted from SFS code by Scot Browne.
 ****************************************************************************/ 
void setProcAmp1CbGain(int gain)
{
   if (gain >= PA_MIN_GAIN && gain <= PA_MAX_GAIN && gain != settings1.cbGain)
   {
      errlog(LOG_INFO, "set proc amp Cb gain to %d\n", gain);
      settings1.cbGain = gain;
      settings1.changed = TRUE;
   } 
}

/*****************************************************************************
 * NAME:  getProcAmp1CrGain
 *
 * SYNOPSYS:
 *    int getProcAmp1CrGain(void)
 *
 * DESCRIPTION:
 *    This function returns the current Cr (red) gain setting.
 *
 * PARAMETERS:  none 
 *
 * OUTPUTS: the gain setting (0 to 200)
 *
 * REVISION HISTORY:
 *    Glenn Greig (15 Feb 2006)
 *       Adapted from SFS code by Scot Browne.
 ****************************************************************************/ 
int getProcAmp1CrGain(void)
{
   return settings1.crGain;
}

/*****************************************************************************
 * NAME:  setProcAmp1CrGain
 *
 * SYNOPSYS:
 *    void setProcAmp1CrGain(int gain)
 *
 * DESCRIPTION:
 *    This function changes the Cr (red) gain setting.
 *
 * PARAMETERS:
 *    gain - the new gain setting
 *
 * OUTPUTS: none
 *
 * REVISION HISTORY:
 *    Glenn Greig (15 Feb 2006)
 *       Adapted from SFS code by Scot Browne.
 ****************************************************************************/ 
void setProcAmp1CrGain(int gain)
{
   if (gain >= PA_MIN_GAIN && gain <= PA_MAX_GAIN && gain != settings1.crGain)
   {
      errlog(LOG_INFO, "set proc amp Cr gain to %d\n", gain);
      settings1.crGain = gain;
      settings1.changed = TRUE;
   } 
}

/*****************************************************************************
 * NAME:  getProcAmp1BlackOffset
 *
 * SYNOPSYS:
 *    int getProcAmp1BlackOffset(void)
 *
 * DESCRIPTION:
 *    This function returns the current luma offset setting.
 *
 * PARAMETERS:  none 
 *
 * OUTPUTS: the luma offset
 *
 * REVISION HISTORY:
 *    Glenn Greig (15 Feb 2006)
 *       Adapted from SFS code by Scot Browne.
 ****************************************************************************/ 
int getProcAmp1BlackOffset(void)
{
   return settings1.blackOffset;
}

/*****************************************************************************
 * NAME:  setProcAmp1BlackOffset
 *
 * SYNOPSYS:
 *    void setProcAmp1BlackOffset(int gain)
 *
 * DESCRIPTION:
 *    This function changes the luma offset setting.
 *
 * PARAMETERS:
 *    offset - the new setting
 *
 * OUTPUTS: none
 *
 * REVISION HISTORY:
 *    Glenn Greig (15 Feb 2006)
 *       Adapted from SFS code by Scot Browne.
 ****************************************************************************/ 
void setProcAmp1BlackOffset(int offset)
{
   if (offset >= PA_MIN_OFFSET && 
       offset <= PA_MAX_OFFSET && 
       offset != settings1.blackOffset)
   {
      errlog(LOG_INFO, "set proc amp black offset to %d\n", offset);
      settings1.blackOffset = offset;
      settings1.changed = TRUE;
   } 
}

/*****************************************************************************
 * NAME:   resetProcAmp1
 *
 * SYNOPSYS:
 *    void resetProcAmp1(void)
 *
 * DESCRIPTION:
 *    This function resets all proc amp settings to factory defaults.
 *
 * PARAMETERS:
 *    setting - ignored
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Aug 18, 2005, Scot Browne, function created.
 *    (NOT INSPECTED)
 *
 ****************************************************************************/ 
void resetProcAmp1(int setting)
{
   flagUnusedArgument(setting);
   defaultParamValue(OID_VIDEO1_GAIN);
   defaultParamValue(OID_CB1_GAIN);
   defaultParamValue(OID_CR1_GAIN);
   defaultParamValue(OID_CHROMA1_GAIN);
   defaultParamValue(OID_BLACK1_OFFSET);
}


/*****************************************************************************
 * NAME:   scaleProcAmpGain
 *
 * SYNOPSYS:
 *    uint16 scaleProcAmpGain(uint16 unity, uint16 gain)
 *
 * DESCRIPTION:
 *    This function compiutes the scale value for a user gain setting.
 *
 * PARAMETERS:
 *    unity - this is the value that should be returned for unity gain
 *            (may include earlier adjustments)
 *    gain - the user gain setting 
 *
 * OUTPUTS:
 *    returns the scaled gain value
 *
 * REVISION HISTORY:
 *    Glenn Greig (15 Feb 2006)
 *       Created.
 ****************************************************************************/ 
uint16 scaleProcAmpGain(uint16 unity, uint16 gain)
{
   return (unity * (long) gain + PA_ROUND_GAIN) / PA_UNITY_GAIN;
}

/*****************************************************************************
 * NAME:   applyProcAmpSettings
 *
 * SYNOPSYS:
 *    void applyProcAmpSettings(void)
 *
 * DESCRIPTION:
 *    This function ensures that any changed settings are sent to hardware.
 *
 * PARAMETERS: 
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Glenn Greig (15 Feb 2006)
 *       Created.
 ****************************************************************************/ 
void applyProcAmpSettings(void)
{
   if (settings1.changed)
   {
      // luma is scaled by video gain only
      uint16 yScale = scaleProcAmpGain(PA_UNITY_SCALE, settings1.videoGain);
      // chroma is scaled by chroma, video and either cb or cr
      uint16 cScale = scaleProcAmpGain(yScale, settings1.chromaGain);
      uint16 bScale = scaleProcAmpGain(cScale, settings1.cbGain);
      uint16 rScale = scaleProcAmpGain(cScale, settings1.crGain);
      // black level is adjusted from the nominal zero point
      uint16 blackOffset = PA_BLACK_ZERO 
                         + settings1.blackOffset * PA_BLACK_SCALE;

      writeProcAmp1(yScale, bScale, rScale, blackOffset);
      settings1.changed = FALSE;
   }
}

/*======================================================*/
/*  Parameters to control the proc amp                  */
/*======================================================*/

// range constraint for proc amp gain parameters
const int paGainRangeVals[] = { PA_MIN_GAIN, PA_MAX_GAIN, 1 };
IntConstraint procAmpGainRange = MAKE_INT_RANGE(paGainRangeVals);

// range constraint for proc amp luma offset
const int paOffsetRangeVals[] = { PA_MIN_OFFSET, PA_MAX_OFFSET, 1 };
IntConstraint procAmpOffsetRange = MAKE_INT_RANGE(paOffsetRangeVals);

// choice constraint for reset
const NamedChoice paResetValues[] =
{
   {  0, "Reset" }
};
IntConstraint paResetChoice = MAKE_INT_CHOICE(paResetValues);

// proc amp 1 (output path)
// overall video gain - scales both luma and chroma
IntParam pa1VideoGain =
{
   PA_UNITY_GAIN,         // default value
   getProcAmp1VideoGain,   // get function
   setProcAmp1VideoGain,   // set function
   &procAmpGainRange      // constraint
};

Param procAmp1VideoGain =
{
   "Video Gain",          // name
   OID_VIDEO1_GAIN,        // oid
   TAG_VIDEO1_GAIN,        // tag
   ACCESS_READWRITE,      // access
   PRECISION_NONE,        // precision
   WIDGET_NONE,           // widget
   &intParamType,         // type
   &pa1VideoGain           // type-specific content
};

// Chroma gain - scales both Cb and Cr
IntParam pa1ChromaGain =
{
   PA_UNITY_GAIN,         // default value
   getProcAmp1ChromaGain,  // get function
   setProcAmp1ChromaGain,  // set function
   &procAmpGainRange      // constraint
};

Param procAmp1ChromaGain =
{
   "Chroma Gain",         // name
   OID_CHROMA1_GAIN,       // oid
   TAG_CHROMA1_GAIN,       // tag
   ACCESS_READWRITE,      // access
   PRECISION_NONE,        // precision
   WIDGET_NONE,           // widget
   &intParamType,         // type
   &pa1ChromaGain          // type-specific content
};

// Cb gain
IntParam pa1CbGain =
{
   PA_UNITY_GAIN,         // default value
   getProcAmp1CbGain,      // get function
   setProcAmp1CbGain,      // set function
   &procAmpGainRange      // constraint
};

Param procAmp1CbGain =
{
   "CB Gain",             // name
   OID_CB1_GAIN,           // oid
   TAG_CB1_GAIN,           // tag
   ACCESS_READWRITE,      // access
   PRECISION_NONE,        // precision
   WIDGET_NONE,           // widget
   &intParamType,         // type
   &pa1CbGain              // type-specific content
};

// Cr gain
IntParam pa1CrGain =
{
   PA_UNITY_GAIN,         // default value
   getProcAmp1CrGain,      // get function
   setProcAmp1CrGain,      // set function
   &procAmpGainRange      // constraint
};

Param procAmp1CrGain =
{
   "CR Gain",             // name
   OID_CR1_GAIN,           // oid
   TAG_CR1_GAIN,           // tag
   ACCESS_READWRITE,      // access
   PRECISION_NONE,        // precision
   WIDGET_NONE,           // widget
   &intParamType,         // type
   &pa1CrGain              // type-specific content
};

// Black level offset - applies to luma only
IntParam pa1LumaOffset =
{
   PA_ZERO_OFFSET,         // default value
   getProcAmp1BlackOffset, // get function
   setProcAmp1BlackOffset, // set function
   &procAmpOffsetRange     // constraint
};

Param procAmp1BlackOffset =
{
   "Black Offset",        // name
   OID_BLACK1_OFFSET,     // oid
   TAG_BLACK1_OFFSET,     // tag
   ACCESS_READWRITE,      // access
   PRECISION_NONE,        // precision
   WIDGET_NONE,           // widget
   &intParamType,         // type
   &pa1LumaOffset         // type-specific content
};

// Reset to factory defaults
IntParam pa1Reset =
{
   0,                     // default value
   NULL,                  // get function
   resetProcAmp1,         // set function
   &paResetChoice         // constraint
};

Param procAmp1Reset =
{
   "Proc Amp",    // name
   OID_PROCAMP1_RESET,    // oid
   EETAG_NONE,            // tag - not storable
   ACCESS_READWRITE,      // access
   PRECISION_NONE,        // precision
   WIDGET_NONE,           // widget
   &intParamType,         // type
   &pa1Reset               // type-specific content
};

