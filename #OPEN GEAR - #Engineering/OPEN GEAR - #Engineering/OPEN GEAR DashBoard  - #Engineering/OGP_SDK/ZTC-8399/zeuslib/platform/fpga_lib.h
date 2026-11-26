// Filename: fpga_lib.h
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
//      This module provides the software interface to the platform card FPGA.

#ifndef __FPGALIB_H_
#define __FPGALIB_H_

/*** HEADER FILES TO INCLUDE  ***/
#include <macros.h>
#include "platform/audio.h"
#include "common/types.h"
#include "common/vidtypes.h"

/*** CONSTANT DEFINITIONS           ***/
// clock gen indices
#define CG_0       0
#define CG_1       1

// dram expansion of fpga possible for issue 5 or greater platform cards
#define DRAM_EXPANSION_BOARD_ISS       (0x05) 
  
// proc amp configuration
#define GAINREGMAX             0xfff    // maximum procamp gain

// audio configuration in samples
#define AUDIODELAYSAMPLES_MAX          (0x3fffff)  // maximum audio setting for delay register

// FPGA reset register (reg 0x02)
#define V0_DCM_RESET           BIT(0)   // set high to reset
#define C0_DCM_RESET           BIT(1)   // set high to reset
#define C1_DCM_RESET           BIT(2)   // set high to reset
#define DAUGHTER_RESET         BIT(3)   // set high to reset
#define OUTPATH_RESET          BIT(4)   // set high to reset
#define MONITOR_RESET          BIT(5)   // set high to reset
#define CG0_GENLOCK            BIT(6)   // set high to enable genlock
#define CG1_GENLOCK            BIT(7)   // set high to enable genlock

// FPGA status register (reg 0x03)
#define V0_DCM_LOCKED          BIT(0)   // high if locked
#define C0_DCM_LOCKED          BIT(1)   // high if locked
#define C1_DCM_LOCKED          BIT(2)   // high if locked
#define OUTPATH_FIFO_ERR       BIT(3)   // high if error exists

// FPGA clockgen status register (reg 0x1A)
#define REFSYNC_PRESENT        BIT(0)   // valid sync available from sync separator
#define C0_LOCK_LOST           BIT(1)   // high if CG0 is not locked
#define C0_REF_LOST            BIT(2)   // high if CG0 has no reference
// bit 3 unused
#define C1_LOCK_LOST           BIT(4)   // high if CG1 is not locked
#define C1_REF_LOST            BIT(5)   // high if CG1 has no reference
#define V0_INPUT_LOCKED        BIT(6)   // high if chan 0 desrializer is locked
#define V1_INPUT_LOCKED        BIT(7)   // high if chan 1 desrializer is locked

// fifo bypass for video out
#define VIDOUTSEL_NORMAL          (0)
#define VIDOUTSEL_BYPASS          (1)

#define VIDOUTSEL_SRC_SFS         (1)
#define VIDOUTSEL_SRC_UDC         (0)


// latched loss of reference (register FPGA_SYNCLOST_LATCH)
#define FPGA_SS_SYNCLOST       BIT(0)   // sync separator latch 
#define FPGA_CG_SYNCLOST       BIT(1)   // clockgen 0 latch
#define FPGA_SYNCLOST_BITS    (FPGA_SS_SYNCLOST | FPGA_CG_SYNCLOST) 

// Sync source selection for clock gens 
#define FPGA_SYNC_REF            0
#define FPGA_SYNC_VID            1
#define FPGA_SYNC_OUTPUT         2

// interrupt bit sources location
#define FPGAINTDAUGHTER         (0)             // daughter card
#define FPGAINTDESLOCK0         (1)             // deserializer gs1532 0 video locked indicator
#define FPGAINTDESLOCK1         (2)             // deserializer gs1532 1 video locked indicator
#define FPGAINTDESERRORS        (3)             // clock gen 0 field 0 interrupt bit location
#define FPGAINTCDEQUALIZE       (4)             // clock gen 0 field 1 interrupt bit location
#define FPGAINTCG1F0            (5)             // clock gen 1 field 0 interrupt bit location
#define FPGAINTCG1F1            (6)             // clock gen 1 field 1 interrupt bit location

// interrupt source types
#define FPGAINTTYPE_LOW       (0)
#define FPGAINTTYPE_HIGH      (1)

#define FPGAINTTYPE_EDGE       (1)
#define FPGAINTTYPE_LEVEL      (0)

// Settings for the Q status.
#define AUDIO_Q_STAT_NOOP  (0)
#define AUDIO_Q_STAT_DUP   (1)
#define AUDIO_Q_STAT_DROP  (2)
#define AUDIO_Q_STAT_RESET (3)

// Settings for the Q status readback.
#define AUDIO_Q_STAT_RB_WAITING  (0)
#define AUDIO_Q_STAT_RB_QUEUED   (2)

// States for embedded channel status
#define AUDIO_EMB_CH_STATE_START (0)
#define AUDIO_EMB_CH_STATE_IDLE (0)
#define AUDIO_EMB_CH_STATE_IN_PROGRESS (1)
#define AUDIO_EMB_CH_STATE_DONE (3)

//#define FPGA_SFSINT             (0x01)        // option card interrupt 0
//#define CHANNEL0_LOCKED         (0x02)        // channel 0 locked timing detected by fpga

// TRS insertion registers
#define TRS_1     1
#define TRS_2     2
#define TRS_3     3
#define TRS_4     4
#define TRS_5     5
#define TRS_6     6
#define TRS_MIN   TRS_1
#define TRS_MAX   TRS_6


#define FLATCR_BLACK        (0x
/*** TYPES DEFINITIONS              ***/

// clockgen status register (0x1A)
typedef struct
{
   uint16  syncLock        : 1;      // valid sync at sync separator
   uint16  c0_lockLost     : 1;      // CG0 is not locked
   uint16  c0_refLost      : 1;      // CG0 does not have a valid reference
   uint16  reserved        : 1;      // reserved for future use
   uint16  c1_lockLost     : 1;      // CG1 is not locked
   uint16  c1_refLost      : 1;      // CG1 does not have a valid reference
   uint16  v0_locked       : 1;      // input channel 0 is valid
   uint16  v1_locked       : 1;      // input channel 1 is valid
} ClockgenStatus;

// clockgen status register (0x1A)
typedef struct
{
    uint16                  : 3;      // 
    uint16  prog            : 1;      // program pin to daughter fpga
    uint16                  : 1;      // 
    uint16  init            : 1;      // init pin to daughter fpga
    uint16  done            : 1;      // done pin to daughter fpga
    uint16                  : 1;      // 
} DaughterReg;

// interrupt enable, signal, flag registers
typedef union
{
   uint16 value;                      // full 16-bit value
   struct
   {
      uint16  int0         : 1;      // option card interrupt 0        b[0]
      uint16  int1         : 1;      // option card interrupt 1        b[1]
      uint16  int2         : 1;      // option card interrupt 2        b[2]
      uint16  int3         : 1;      // option card interrupt 3        b[3]
      uint16  int4         : 1;      // option card interrupt 4        b[4]
      uint16  int5         : 1;      // option card interrupt 5        b[5]
      uint16  int6         : 1;      // option card interrupt 6        b[6]
      uint16  int7         : 1;      // option card interrupt 7        b[7]
      uint16  int8         : 1;      // option card interrupt 8        b[8]
      uint16  int9         : 1;      // option card interrupt 9        b[9]
      uint16  int10        : 1;      // option card interrupt 10       b[10]
      uint16  int11        : 1;      // option card interrupt 11       b[11]
      uint16  int12        : 1;      // option card interrupt 12       b[12]
      uint16  int13        : 1;      // option card interrupt 13       b[13]
      uint16  int14        : 1;      // option card interrupt 14       b[14]
      uint16  int15        : 1;      // option card interrupt 15       b[15]
   } field; 
   struct
   {
      uint16  c0_dcmLocked       : 1;      // CG0 DCM lock
      uint16  c0_lockLost        : 1;      // CG0 is not locked
      uint16  c0_refLost         : 1;      // CG0 does not have a valid reference
      uint16  c1_dcmLocked       : 1;      // CG1 DCM lock
      uint16  c1_lockLost        : 1;      // CG1 is not locked
      uint16  c1_refLost         : 1;      // CG1 does not have a valid reference
      uint16  v0_carrierDetect   : 1;      // input channel 0 is valid
      uint16  v0_dcmLocked       : 1;      // input channel 0 is valid
      uint16  v0_dataError       : 1;      // input channel 0 is valid
      uint16  v0_locked          : 1;      // input channel 0 is valid
      uint16  v1_locked          : 1;      // input channel 1 is valid
      uint16  fifoError          : 1;      // 
      uint16  busy               : 1;      // 
      uint16  hostBusy           : 1;      // 
      uint16  syncLock           : 1;      // valid sync at sync separator
      uint16  daughter           : 1;      // daughter card                  b[0]
   } source;    
} s_interrupt;

// struct to define OSD state machine settings
typedef const struct
{
   uint16 vstart0;       // top line (field 0)
   uint16 vstop0;        // bottom line (field 0)
   uint16 vstart1;       // top line (field 1)
   uint16 vstop1;        // bottom line (field 1)
   uint16 vfrac;         // vertical font size
   uint16 vsize;         // vertical font size
   uint16 vstorage;      // not sure
   uint16 cstart;        // not sure
   uint16 csize;         // not sure
   uint16 cstorage;      // not sure
   uint16 hfrac;         // horizontal font size
   uint16 hsize;         // horizontal font size
   uint16 hstart;        // left boundary (pixels)
   uint16 hstop;         // right boundary (pixels)
} OsdState;

// struct to define color info for OSD
typedef const struct
{
   uint16 chromaB;
   uint16 luma;
   uint16 chromaR;
   uint16 lumap;
} OsdColor;

// list of default trs values by location in trs fpga memory
/*** TYPES DEFINITIONS              ***/
typedef struct
{
    uint16  setF1;                      // set field 1 
    uint16  clearF1;                    // clear field 1 
    uint16  setF2;                      // set field 2 
} TrsFields;

typedef struct
{
    uint16  setV1;                      // set vertical 1 
    uint16  clearV1;                    // clear vertical 1 
    uint16  setV2;                      // set vertical 2 
    uint16  clearV2;                    // clear vertical 2 
    uint16  setV3;                      // set vertical 3 
} TrsVerticals;

typedef struct
{
    uint16  setB1;                      // set blank 1 
    uint16  clearB1;                    // clear blank 1 
    uint16  setB2;                      // set blank 2 
    uint16  clearB2;                    // clear blank 2 
    uint16  setB3;                      // set blank 3 
} TrsBlanks;

typedef struct
{
    uint16  clearA1;                    // clear active 1 
    uint16  setA1;                      // set active 1 
    uint16  clearA2;                    // clear active 2 
    uint16  setA2;                      // set active 2 
    uint16  clearA3;                    // clear active 3     
} TrsActives;

typedef struct
{
    uint16  startF1;                    // start field 1
    uint16  startF2;                    // start field 2
} TrsStarts;

typedef struct
{
    uint16  switch1;                    // switch line 1
    uint16  switch2;                    // switch line 2    
} TrsSwitches;

typedef struct
{
    uint16          lineCount;          // number of lines in total frame
    TrsFields       fields;             // trs fields
    TrsVerticals    verticals;          // trs verticals
    TrsBlanks       blanks;             // trs blank lines
    TrsActives      actives;            // trs active line fields
    TrsStarts       starts;             // trs start fields
    TrsSwitches     switches;           // trs switchlines
} TrsVert;

#define TRSVERT_SIZE                    sizeof(TrsVert)/sizeof(uint16)
typedef union
{
    uint16  array[TRSVERT_SIZE];
    TrsVert list;
} TrsList;

// struct to define TRS settings
typedef const struct 
{
   uint16          heav;     // horizontal EAV (pixels)
   uint16          hsav;     // horizontal SAV (pixels)
   uint16          vsync;    // vertical sync offset
   const TrsList*  trsvert;  // array of vertical timing instructions
   uint8           vcount;   // length of trsvert array
} TrsSettings;


typedef enum
{
    TESTGS1560A,    TESTPOINT0 = TESTGS1560A,
    TESTDAUGHTER,   TESTPOINT1 = TESTDAUGHTER,
    TESTCG0REF,     TESTPOINT2 = TESTCG0REF,
    TESTCG0,        TESTPOINT3 = TESTCG0,
    TESTCG1REF,     TESTPOINT4 = TESTCG1REF,
    TESTCG1,        TESTPOINT5 = TESTCG1,
    TESTNAMEMAX        
} testname;

typedef enum 
{
    TESTFIELD_VTOTAL,    
    TESTFIELD_HTOTAL,    
    TESTFIELD_F1START,    
    TESTFIELD_F2START,    
    TESTFIELD_F1VSAV,    
    TESTFIELD_F1VEAV,    
    TESTFIELD_F2VSAV,    
    TESTFIELD_F2VEAV,    
    TESTFIELD_HSAV,    
    TESTFIELD_HEAV,  
    TESTFIELD_CHECKSUM,  
    TESTFIELDMAX
}testfield;


typedef union
{
   uint16   value;
   struct
   {
      uint16  settings     :11;     // reserved    b[11:0]
      uint16  name         : 5;     // name of testpoint b[15:12]
   } type;
   struct
   {
      uint16  vertical     : 1;      // testfields b[0]
      uint16  horizontal   : 1;      // testfields b[1]
      uint16  f1start      : 1;      // testfields b[2]
      uint16  f2start      : 1;      // testfields b[3]
      uint16  f1vsav       : 1;      // testfields b[4]
      uint16  f1veav       : 1;      // testfields b[5]
      uint16  f2vsav       : 1;      // testfields b[6]
      uint16  f2veav       : 1;      // testfields b[7]
      uint16  hsav         : 1;      // testfields b[8]
      uint16  heav         : 1;      // testfields b[9]
      uint16  checksum     : 1;      // testfields b[10]   
      uint16               : 5;      // reserved (name)  b[11]
   } fpga; 
} s_testpoint;

// convenience macro to create TrsSettings structure
#define MAKE_TRS(heav, hsav, vsync, trsvert) \
   { (heav), (hsav), (vsync), (trsvert), TRSVERT_SIZE }
   
   
// test pattern generator transition register
typedef struct
{
   uint16  count           : 11;     // count value until transition   b[10:0]
   uint16  display         :  3;     // type of transition             b[13:11]
   uint16  reserved        :  2;     // reserved                       b[15:14]
} TestPatTransition;

// test pattern generator configuration (transitions and values)
typedef const struct
{
   const TestPatTransition *trans;    // array of transitions
   uint16                    tcount;   // length of trans array
   const uint16            *values;   // array of values
   uint16                    vcount;   // length of trans array
} TestPattern;

// convenience function to create a test pattern from transitions and values
#define MAKE_TESTPAT(trans,val)             \
{                                           \
   (trans),                                 \
   sizeof(trans)/sizeof(TestPatTransition), \
   (val),                                   \
   sizeof(val)/sizeof(uint16)               \
}

// struct to define scaling coefficients
typedef const struct
{
   const uint16 *data;     // array of coefficients
   uint8         length;   // number of coefficients
} ScaleCoeffs;

// struct to define scaling coefficients
typedef const struct
{
    const uint16 *y0list;          // ptr to array containing various x coefficients
    uint8        y0count;    
    const uint16 *y1list;          // ptr to array containing various x coefficients
    uint8        y1count;    
    const uint16 *y2list;          // ptr to array containing various x coefficients
    uint8        y2count;    
    const uint16 *y3list;          // ptr to array containing various x coefficients
    uint8        y3count;    
    const uint16 *y4list;          // ptr to array containing various x coefficients
    uint8        y4count;    
    const uint16 *y5list;          // ptr to array containing various x coefficients
    uint8        y5count;    
    const uint16 *y6list;          // ptr to array containing various x coefficients
    uint8        y6count;    
} ScaleCoeffsPages;

// convenience macro to create ScaleCoeffs structure from an array
#define MAKE_SCALE_COEFFS(array) { (array), sizeof(array)/sizeof(uint16) }


typedef const struct
{
    uint16  Cb;              // cb y1 cr y2 colour settings
    uint16  Y1;
    uint16  Cr;
    uint16  Y2;
} FlatPattern;

typedef struct
{
    uint16  hpos;              // offset from upper left to horizontal border
    uint16  vpos;              // offset from upper left to vertical border
    uint16  hsize;
    uint16  vsize;
} sKeyBoundary;

/***  EXTERNAL FUNCTION PROTOTYPES     ***/

/*======================================================*/
/*  Functions related to general FPGA operation         */
/*======================================================*/

/** init the FPGA by loading from serial flash */
boolean fpga_Init(void);

/** return the value of the FPGA revision register */
uint8 readFpgaRevision(void); 
uint8 readFpgaSubRevision(void);
char* getFirmwareRevString(char* buffer);

/** set the sync source for the clock generators  */
void setSyncSource(uint8 chan, uint8 source);

/** set the monitor mux to bypass trs5 insertor on input [for SFS only] */
void setBypassTrs5(void);
void clearBypassTrs5(void);

/** set the PAL_NTSC pin on the ADV7194 encoder */
void setEncoderStandard(uint8 selection);

/** sets the specified bits in the FPGA reset register */
void setFpgaResetPin(uint8 regbits);

/** clears the specified bits in the FPGA reset register */
void clearFpgaResetPin(uint8 regbits);

/** toggles high the specified bits in the FPGA reset register */
void toggleFpgaResetPin(uint8 regbits);

/** return TRUE if the FPGA is ready */
boolean isFpgaReady(void);

/** wait for the option card host to be ready */
boolean waitForHostReady(void);

/** read the fpga status register */
uint8 readFpgaStatusReg(void);

/** read the clockgen status register */
ClockgenStatus readFpgaClockgenStatus(void);

/** Determines if the specified clock generator has an input signal. */
boolean isClockgenRefPresent(uint8 chan);

/** Determines if the specified clock generator is locked. */
boolean isClockgenLocked(uint8 chan);

/** read the CG0 clock rate to determine if it is valid. */
uint16 getCG0TickCount(void);

/** read the V0 clock rate to determine if it is valid. */
uint16 getV0TickCount(void);

/** Determines if sync separator or clock gen 0 has reported loss of sync */
boolean isSyncLost(uint8 mask);

/** Resets the sync-lost latch register. */
void resetSyncLatch(uint8 mask);

/** set the fpga video out fifo bypass option **/
void setVidoutBypass(uint8 select);
/** set the fpga video out timing source selection between trs and vhf */
void setVidoutTimingSource(uint8 select);

/** set the FPGA leds to match the low 4 bits of argument */
void setFpgaLeds(uint8 leds);

/*======================================================*/
/*  Functions to read and write FPGA registers          */
/*======================================================*/

/** This function writes an array of uint8 to the FPGA. */
void writeFpgaReg8 (uint16 page, uint8 *dest, uint8* source, uint8 count);

/** This function writes an array of const uint8 to the FPGA. */
void cwriteFpgaReg8(uint16 page, uint8 *dest, const uint8* source, uint8 count);

/** This function writes an array of uint16 to the FPGA. */
void writeFpgaReg16(uint16 page, uint16 *dest, uint16* source, uint8 count);

/** This function writes an array of const uint16 to the FPGA. */
void cwriteFpgaReg16(uint16 page, uint16 *dest, const uint16* source, uint8 count);

/*======================================================*/
/*  Functions related to video throughput               */
/*======================================================*/

/** checks fpga for status of video channel */
boolean isVideoChannelLocked(videoChan chan);

/** set the video output standard to HD or SD */
void setVideoOutputStandard(boolean outputHD);
 
/** read the interrupt flag reg to find the interrupt source */
s_interrupt readFpgaInterruptFlags(void);

/** acknowledge the FPGA interrupts for the specified flags */
void ackFpgaInterrupt(s_interrupt flags);

/** set or reads the settings to the interrupt flags enable register **/
s_interrupt readFpgaEnableInterrupt(void);
void enableFpgaInterrupt(s_interrupt reg);
void disableFpgaInterrupt(s_interrupt reg);

/** set or reads the settings to the interrupt flags enable register **/
s_interrupt readFpgaInterruptType(void);
s_interrupt readFpgaInterruptLevel(void);
void setFpgaInterruptType(s_interrupt reg );
void setFpgaInterruptLevel(s_interrupt reg );

/** reads interrupt signal current status (volatile mate of the interrupt flag) **/
s_interrupt readFpgaInterruptSignal(void );

/*======================================================*/
/*  Functions related to the Proc Amp                   */
/*======================================================*/

/** write some values to the proc amp1 (output) and 5 (input) registers */
void writeProcAmp1(uint16 lumaGain, uint16 cbGain, uint16 crGain, uint16 lumaOff);

/** initialize the proc amp to unity gain and offset */
void initProcAmp1(void);

/** This function program the ancillary data blanking registers in the FPGA. */
void setFpgaHAncPass(boolean pass);
void setFpgaVAncPass(boolean pass);

/*======================================================*/
/*  Functions related to OnScreen Display               */
/*======================================================*/

/** This function initializes the OSD state machine */
void initOsdStateMachine(OsdState *state);

/** This function sets up the OSD display height */
void setOsdDisplayHeight(uint16 vstart, uint16 vheight, uint16 voffset);

/** This function sets up the OSD display width */
void setOsdDisplayWidth(uint16 hstart, uint16 hstop);

/** This function sets the OSD foreground color for the specified attribute */
void setOsdForegroundColor(uint8 attr, OsdColor *color);

/** This function sets the OSD background color for the specified attribute */
void setOsdBackgroundColor(uint8 attr, OsdColor *color);

/** This function sets the OSD font height */
void setOsdFontHeight(uint16 vsize, uint16 vfrac);

/** This function sets the OSD font width */
void setOsdFontWidth(uint16 hsize, uint16 hfrac);

/** This function fills the onscreen display with a filler character. */
void fillFpgaDisplay(uint8 row, uint8 col, uint8 attr, uint8 len, uint8 value);

/** This function will write a string to the FPGA display RAM. */
void writeFpgaDisplay(uint8 row, uint8 col, uint8 attr, uint8 len, uint8 *string);

/** This function will write a const string to the FPGA display RAM. */
void cwriteFpgaDisplay(uint8 row, uint8 col, uint8 attr, uint8 len, const uint8 *string);

/** This function turns on/off the OSD (visibility on the monitor) */
void setOSDVisible (boolean visible);

/** This function returns TRUE if the osd is enabled, false otherwise */
boolean isOSDVisible(void);

/** resets the onscreen display state machine */
void resetOsd(void);

/** used to expand dram memory in fpga only if card is version 5 or greater **/
void setDRAMSize (void);

/*** enable/disable automatic flat color insertion */
void enableAutoFlat(boolean enable);
boolean readFlatOutputStatus ( void );
void setFlatOutputStatus(boolean isActive);
void setFlatOutputColour ( FlatPattern *pattern );

void disableFlatOutputMonitor ( void );
void enableFlatOutputMonitor ( void );
void setFlatOutputColourMonitor ( FlatPattern *pattern );

/** writes into fpga register that controls daughter card */
void setDaughter(DaughterReg reg );

/** retrieves fpga register controlling daughter card */
DaughterReg getDaughter( void );

/*======================================================*/
/*  Functions related to TRS insertion blocks           */
/*======================================================*/

/** This function configures the specified TRS inserter. */
void configureTrs(uint8 trsix, TrsSettings *settings);

/** This function configures the specified TRS inserter but only by those requested fields */
void configureTrsBlanks(uint8 trsix, TrsBlanks *blanks);
void getTrsBlanks(uint8 trsix, TrsBlanks *blanks);   

/** This function configures the specified TRS inserter but only by those requested fields */
void configureTrsActives(uint8 trsix, TrsActives *actives);
void getTrsActives(uint8 trsix, TrsActives *actives);   

/** This function configures the specified TRS inserter but only by those requested fields */
void configureTrsVerticals(uint8 trsix, TrsVerticals *verticals);
void getTrsVerticals(uint8 trsix, TrsVerticals *verticals);   


/*======================================================*/
/*  Functions related to Test Pattern Generators        */
/*======================================================*/

/** This function configures the specified test pattern generator. */
void configureTestPattern(uint8 tpindex, TestPattern *tp);
void generateTestPattern(uint8 tpindex, uint16 index, uint16 *values, uint16 *transition );
void grabPixelPair( uint16 index, uint16 *values );
void enableCaptureLine(uint16 linenum );
void disableCaptureLine(void );
void enableTestPattern(uint8 tpindex );
void disableTestPattern(uint8 tpindex );

/*======================================================*/
/*  Functions related to the down-conversion scaler     */
/*======================================================*/

/** This function configures the down-conversion scale coefficients. */
void configureDownConverter(ScaleCoeffs *hscale, ScaleCoeffsPages *vscale);

/*======================================================*/
/*  Functions related to the testpoints checking on video integrity    */
/*======================================================*/

/** clears video change flag **/
void clearTestPointInterruptStatus(testname name, s_testpoint reg);
/** retrives latched status register indicating changing video parameter */
s_testpoint getTestPointInterruptStatus(testname name);
/** enable/disable interrupt  by field for each test point name **/
void enableTestPointInterrupt(testname name, s_testpoint reg);
void disableTestPointInterrupt(testname name, s_testpoint reg);
/** returns list of enabled fields that can interrupt for given test point **/
s_testpoint getEnabledTestPointInterrupt(testname name );
/** retrives actual value for the video register */
uint16 getTestPointValue(testname name, testfield reg); 
/** returns ptr to string contain name of test point selected **/
const char *getTestPointName(testname name);

/** increase/decrease video out delay through fpga by one pixel **/
void decreaseFpgaVidoutDelay(void);
void increaseFpgaVidoutDelay(void);

/** get the measured delay value through the fpga from the cg0 sync **/
uint16 getFpgaVidoutDelayMeasure(void);

/** DEBUG ONLY - get/increase/decrease video out fpga pixel delay measure **/
void fpgadelaymeasure(int argc, char* argv[]);


/** get/set fpga register paging register used during ISR accesses to fpga to avoid collision **/
uint16 getFpgaPageReg(void);
void   setFpgaPageReg(uint16 page);

/**  return delay between input video stream and output video stream in samples **/
uint16 getAudioVidDelay(void);

/** allows audio hanc generation and insertion **/
void disableAudioPacketInsert( void );
void enableAudioPacketInsert( void );

/** set number of samples per embedded line exluding line after switchline **/
void setAudioEmbedBase( uint8 value );
/** set embed rates**/
void setAudioEmbedM( uint16 value );
void setAudioEmbedN( uint16 value );
/** set audio sequence length **/
void setAudioSequence( uint8 value );
/** set audio output clock rate M and N parameters **/
void setAudioClockM( uint32 value );
void setAudioClockN( uint32 value );

void startEmbeddedChannelCapture(void);
uint8 getEmbeddedChannelCaptureStatus(void);
uint8 getEmbeddedChannelCaptureChannel(void);
void setEmbeddedChannelCaptureChannel(uint8 channel);


/** sets audio gain and tone selection **/
void setAudioToneValue(e_audioGroup group, uint8 pair, uint8 tone);
/** disable/enable vbit on first or 2nd channel in pair **/

void setmindelay(int argc, char* argv[]);

uint8 convertMenuSourceToFPGASource (uint8 source);
uint8 convertFPGASourceToMenuSource (uint8 fpgasource);

void setAESOutputQueue(e_aesOutput aes, uint8 chan, uint8 state);
uint8 getAESOutputQueue(e_aesOutput aes, uint8 chan);
uint8 getStatusAESOutputQueue(e_aesOutput aes, uint8 chan);

void setAESOutputDelay(e_aesOutput aes, uint8 chan, uint16 delay);
uint32 getAESOutputDelaySamples(e_aesOutput aes, uint8 chan);
uint32 getStatusAESOutputDelaySamples(e_aesOutput aes, uint8 chan);

void setAESInput(e_aesOutput aes, uint8 chan, uint8 source);
uint8 getAESInput(e_aesOutput aes, uint8 chan);
uint8 getStatusAESInput(e_aesOutput aes, uint8 chan);

void setAESOutputGain(e_aesOutput aes, uint8 chan, int8 gain);
int8 getAESOutputGain(e_aesOutput aes, uint8 chan);

void setAESOutputToneValue(e_aesOutput aes, uint8 chan, uint8 tone);
int8 getAESOutputToneValue(e_aesOutput aes, uint8 chan);

void setAESOutputInvert(e_aesOutput aes, uint8 chan, int8 invert);
int8 getAESOutputInvert(e_aesOutput aes, uint8 chan);

void setAESOutputFlywheel (boolean enabled);

void setAESOutputCBit(e_aesOutput aes, uint8 chan, boolean vbit);
void setAESOutputUBit(e_aesOutput aes, uint8 chan, boolean vbit);
void setAESOutputVBit(e_aesOutput aes, uint8 chan, boolean vbit);

void setAudioInput(e_audioGroup group, uint8 chan, uint8 source);
uint8 getAudioInput(e_audioGroup group, uint8 chan);
uint8 getStatusAudioInput(e_audioGroup group, uint8 chan);

void setAudioOutputQueue(e_audioGroup group, uint8 chan, uint8 state);
uint8 getAudioOutputQueue(e_audioGroup group, uint8 chan);
uint8 getStatusAudioOutputQueue(e_audioGroup group, uint8 chan);

void setAudioDelay(e_audioGroup group, uint8 chan, uint16 delay);
uint32 getAudioDelaySamples(e_audioGroup group, uint8 chan);
uint32 getStatusAudioDelaySamples(e_audioGroup group, uint8 chan);

void setAudioGain(e_audioGroup group, uint8 chan, int8 gain);
void setAudioDataInsert(e_audioGroup group, boolean enable);
void setAudioCtrlInsert(e_audioGroup group, boolean enable);
void setAudioInvert(e_audioGroup group, uint8 chan, int8 invert);
void setAudioInputSum(e_aesInput aes, int8 sum);
void setAudioInputSRC(e_aesInput aes, int8 conv);

void setAudioCBit(e_audioGroup group, uint8 chan, boolean vbit);
void setAudioUBit(e_audioGroup group, uint8 chan, boolean vbit);
void setAudioVBit(e_audioGroup group, uint8 chan, boolean vbit);

void updateAudioMapDelay (void);
boolean isAudioMapDelayUpdating (void);

/*======================================================*/
/*  Functions related to the key/wings operation   */
/*======================================================*/
/** wings show this colour when video not passing **/
void setKeyFlatColour ( FlatPattern *pattern );
/** location of wings inner borders  in h/v start/stop **/
void setKeyBoundary ( sKeyBoundary *boundary );
/** enable or disable output of second input in keying region */
void setKeyOutputEnabled(boolean enabled);
/** returns true if key output is enabled in the FPGA */
boolean isKeyOutputEnabled(void);
/** enable or disable flat fill in the key region */
void setKeyFlatEnabled(boolean enabled);
/** returns true if flat fill is enabled in the key region */
boolean isKeyFlatEnabled(void);
/** source wings feature into centre of outgoing video **/
void setKeyCenter( void );
/** source wings in edge of outgoing video (inverted from centre placement) **/
void setKeyBorder( void );

/** select rear module resistor id to read **/
void selectRearModuleId( uint8 select );

#endif
