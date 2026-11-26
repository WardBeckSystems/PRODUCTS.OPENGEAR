// Filename: fpga_lib.c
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


#include <ioCAN128v.h>
#include <macros.h>

#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include "common/timers.h"
#include "common/clock.h"
#include "common/wdgavr.h"
#include "common/errlog.h"
#include "platform/audio.h"
#include "platform/spi_lib.h"
#include "platform/serflash.h"
#include "platform/fpga_lib.h"
#include "platform/s2p_lib.h"
/*** TYPES DEFINITIONS        ***/

// This section defines bit assignments within specific FPGA registers

// reset register definition - all active high to reset
typedef union
{
   uint8 value;                      // the entire register value
   struct                            // bitfield definition
   {
      uint16  v0dcm        :  1;     // video 0 input dcm              b[0]
      uint16  cg0dcm       :  1;     // CG0 output dcm                 b[1]
      uint16  cg1dcm       :  1;     // CG1 output dcm                 b[2]
      uint16  optCard      :  1;     // daughter card reset            b[3]
      uint16  optOut       :  1;     // daughter card output reset     b[4]
      uint16  monitor      :  1;     // monitor path reset             b[5]
      uint16  cg0lock      :  1;     // CG0 genlock (high to lock)     b[6]
      uint16  cg1lock      :  1;     // CG1 genlock (high to lock)     b[7]
   } field;
} s_reset;

// interrupt type register (2-bit selection for each source)


// proc amp blanking register definition
typedef struct
{
   uint16  hblank          :  1;     // horizontal blank enable        b[0]
   uint16  vblank          :  1;     // vertical blank enable          b[1]
   uint16  reserved        :  6;     // reserved                       b[7:2]
} s_pablank;

// output standard register
typedef struct
{
   uint16  outputSD        :  1;     // output standard 0=HD, 1=SD     b[0]
   uint16  reserved        :  1;     // reserved                       b[1]
   uint16  encoderStd      :  1;     // encoder standard 0=NTSC, 1=PAL b[2]
   uint16  reserved5       :  5;     // reserved                       b[7:3]
} s_stdreg;

// composite monitor path mux register
typedef struct
{
   uint16  bypasstrs5      :  1;     // bypass if true [sfs only]      b[0]
   uint16  reserved        :  7;     // reserved                       b[7:1]
} s_monmux;

// trs sync register
typedef struct
{
   uint16  trsvalue        : 14;     // trs sync value                 b[13:0]
   uint16  voffset_enable  :  1;     // vertical offset enable         b[14]
   uint16  trssync_enable  :  1;     // trs sync enable                b[15]
} s_sync;

// test pattern generator control register
typedef union
{
   uint8 value;
   struct
   {
      uint16  statemachine    :  1;     // statemachine access            b[0]
      uint16  display         :  1;     // test gen display               b[1]
      uint16  take            :  1;     // take value rising edge         b[2]
      uint16  repeat          :  1;     // repeat frame pattern flag      b[3]
      uint16  address         :  4;     // address for start of pattern   b[7:4]
   } field;
} s_testpatctrl;

// clock mux register
typedef struct
{
   uint16  c0isHD          :  1;     // clock gen 0 select type        b[0]
   uint16  reserved        :  3;     // unused bits                    b[3:2]
   uint16  cg0src          :  2;     // CG0 sync source                b[5:4]
   uint16  cg1src          :  2;     // CG1 sync source                b[7:6]
} s_clockmux;

// video output fifo selection register definition
typedef union
{
   uint8 value;                      // the entire register value
   struct                            // bitfield definition
   {
      uint16  timingsource  :  1;     // trs vs. hvf                    b[1:0]
      uint16  bypass        :  1;     // bypass fifo                    b[3:2]
      uint16                :  6;     // reserved                       b[7:4]
   } field;
} s_vidoutsel;

// video output delay control
typedef union
{
   uint8 value;                      // the entire register value
   struct                            // bitfield definition
   {
      uint16  decrease      :  1;     // decrease delay by one pixel    b[0]
      uint16  increase      :  1;     // bypass fifo                    b[1]
      uint16                :  6;     // reserved                       b[7:2]
   } field;
}s_vidoutdelay;


// video display
typedef struct
{
   uint16  ch              :  8;     // character to display           b[7:0]
   uint16  attr            :  2;     // test gen display               b[9:8]
   uint16  reserved        :  6;     // reserved                       b[15:10]
} s_display;

typedef struct
{
   uint16  osdenable       :  1;     // enable osd                     b[0]
   uint16  dramsize        :  1;     // memory expansion true if issue 5 or greater   b[1]
   uint16  reserved        :  1;     // reserved                       b[2]
   uint16  reserved2       :  5;     // reserved                       b[7:3]
} s_osdreg;

typedef struct
{
   uint16  location        :  12;    // enable osd                     b[0-11]
   uint16  control         :  4;     // set to 2 for HD                b[12-15]
} s_trshorz;

typedef struct
{
   uint16  enable          :  1;     // enable auto on trs insertion change  b[0]
   uint16  output          :  1;     // output flat colour invoked           b[1]
   uint16  monitor         :  1;     // output flat colour on monitor path   b[2]
   uint16                  :  5;     // reserved                             b[7:3]
} s_flatctrl;

typedef struct
{
   uint16  enable          :  1;     // enable = true (disabled on loi ch2)  b[0]
   uint16  flat            :  1;     // flat = true (enabled on loi ch1)     b[1]
   uint16  invert          :  1;     // invert borders on true               b[2]
   uint16                  :  5;     // reserved                             b[7:3]
} s_keyctrl;

typedef struct
{
   uint16  linenum         : 11;     // linenumber to capture input          b[10:0]
   uint16                  :  4;     // reserved                             b[14:11]
   uint16  enable          :  1;     // enable                               b[15]
} s_capture;


// audio data enable data packet insertion
typedef union
{
   uint16 value;                      // the entire register value
   struct                            // bitfield definition
   {
      uint16  grp1          :  1;     // indendent per group enable 1   b[0]
      uint16  grp2          :  1;     // indendent per group enable 2   b[1]
      uint16  grp3          :  1;     // indendent per group enable 3   b[2]
      uint16  grp4          :  1;     // indendent per group enable 4   b[3]
      uint16                :  12;    // reserved                       b[15:4]
   } field;
} s_audiodataenable;

// audio control enable
typedef union
{
   uint16 value;                      // the entire register value
   struct                            // bitfield definition
   {
      uint16  grp1          :  1;     // indendent per group enable 1   b[0]
      uint16  grp2          :  1;     // indendent per group enable 2   b[1]
      uint16  grp3          :  1;     // indendent per group enable 3   b[2]
      uint16  grp4          :  1;     // indendent per group enable 4   b[3]
      uint16                :  12;    // reserved                       b[15:4]
   } field;
} s_audioctrlenable;

// audio control
typedef union
{
   uint16 value;                      // the entire register value
   struct                            // bitfield definition
   {
      uint16  pcktinsert    :  1;     // disable ctrl packet insertion  b[0]
      uint16  switchline    :  1;     // disable switchline skipping    b[1]
      uint16  reserved      :  2;     // Reserved                       b[2:3]
      uint16  aesflywheel   :  1;     // Enable flywheel on AES outputs b[4]
      uint16                :  11;    // reserved                       b[15:5]
   } field;
} s_audioctrl;

// audio black mute control
typedef union
{
   uint8 value;                      // the entire register value
   struct                            // bitfield definition
   {
      uint16  fontime    :  4;     // black mute on time in frames    b[3:0]
      uint16  fofftime   :  4;     // black mute off time in frames  b[7:4]
   } field;
} s_audioblackmutectrl;

// audio embed base
typedef union
{
   uint8 value;                      // the entire register value
   struct                            // bitfield definition
   {
      uint16  samples    :  4;     // embed samples per line          b[3:0]
      uint16             :  4;     // reserved                        b[7:4]
   } field;
} s_audioembedbase;

typedef enum 
{
   AUDIO_TONE_DISABLED = 0,
   AUDIO_TONE_500Hz = 1,
   AUDIO_TONE_1000Hz = 2,
   AUDIO_TONE_1500Hz = 3,
   AUDIO_TONE_2000Hz = 4,
   AUDIO_TONE_2500Hz = 5,
   AUDIO_TONE_3000Hz = 6,
   AUDIO_TONE_3500Hz = 7,
   AUDIO_TONE_4000Hz = 8,
   AUDIO_TONE_4500Hz = 9,
   AUDIO_TONE_5000Hz = 10,
   AUDIO_TONE_5500Hz = 11,
   AUDIO_TONE_6000Hz = 12,
   AUDIO_TONE_6500Hz = 13,
   AUDIO_TONE_7000Hz = 14,
   AUDIO_TONE_7500Hz = 15,
}e_audioTone;

// audio processing for groups (channels) 0-3
typedef union
{
   uint32 value;                      // the entire register value
   struct                            // bitfield definition
   {
      uint16  gain          :  6;     // audio gain                     b[5:0]
      uint16  invert        :  1;     // invert audio                   b[6]
      uint16  rampgain      :  1;     // mute audio                     b[7]
      uint16  dither        :  1;     // dither audio                   b[8]
      uint16  reserved      :  3;     // reserved                       b[9:11]
      uint16  tone          :  4;     // tone frequency kHz             b[15:12]
      uint16  chstatover    :  1;     // override c bit and z timing    b[16]
      uint16  ubitover      :  1;     // override u bit                 b[17]
      uint16  vbitover      :  1;     // override v bit                 b[18]
      uint16  audiovalid    :  1;     // audio valid bit. 0 is valid    b[19]
      uint16                :  12;    // reserved                       b[31:20]
   } field;
} s_audioprocctrl;

typedef enum 
{
   AUDIO_INPUTMAP_AES1A = 8,
   AUDIO_INPUTMAP_AESSTART = AUDIO_INPUTMAP_AES1A,
   AUDIO_INPUTMAP_AES1B,
   AUDIO_INPUTMAP_AES2A,
   AUDIO_INPUTMAP_AES2B,
   AUDIO_INPUTMAP_AES3A,
   AUDIO_INPUTMAP_AES3B,
   AUDIO_INPUTMAP_AES4A,
   AUDIO_INPUTMAP_AES4B,
   AUDIO_INPUTMAP_G1CH1 = 16,
   AUDIO_INPUTMAP_EMBEDDEDSTART = AUDIO_INPUTMAP_G1CH1,
   AUDIO_INPUTMAP_G1CH2,
   AUDIO_INPUTMAP_G1CH3,
   AUDIO_INPUTMAP_G1CH4,
   AUDIO_INPUTMAP_G2CH1,
   AUDIO_INPUTMAP_G2CH2,
   AUDIO_INPUTMAP_G2CH3,
   AUDIO_INPUTMAP_G2CH4,
   AUDIO_INPUTMAP_G3CH1,
   AUDIO_INPUTMAP_G3CH2,
   AUDIO_INPUTMAP_G3CH3,
   AUDIO_INPUTMAP_G3CH4,
   AUDIO_INPUTMAP_G4CH1,
   AUDIO_INPUTMAP_G4CH2,
   AUDIO_INPUTMAP_G4CH3,
   AUDIO_INPUTMAP_G4CH4,

}e_audioInputMap;


// audio map delay control for outputs (by channel) 0-3
typedef union
{
   uint32 value;                      // the entire register value
   struct                            // bitfield definition
   {
      uint16  delay_lsb       :  16;    // audio delay                    b[15:0]
      uint16  delay_msb       :  6;     // audio delay                    b[21:16]
      uint16  q_stat         :  2;     // dup/drop/reset                 b[23:22]
      uint16  input          :  8;     // input selection                b[31:24]
   } field;
} s_audiomapdelayctrl;

// audio map delay status for outputs (by channel) 0-3
typedef union
{
   uint32 value;                      // the entire register value
   struct                            // bitfield definition
   {
      uint16  delay_lsb       :  16;    // audio delay                    b[15:0]
      uint16  delay_msb       :  6;     // audio delay                    b[21:16]
      uint16  q_stat         :  2;     // waiting/synced                 b[23:22]
      uint16  input          :  8;     // input selection                b[31:24]
   } field;
} s_audiomapdelaystat;

// audio reg to set sum for aes inputs.
typedef union
{
   uint8 value;                      // the entire register value
   struct                            // bitfield definition
   {
      uint16  sum1           :  1;     // sum input 1                    b[0]
      uint16  sum2           :  1;     // sum input 2                    b[1]
      uint16  sum3           :  1;     // sum input 3                    b[2]
      uint16  sum4           :  1;     // sum input 4                    b[3]
      uint16                 :  4;
   } field;
} s_aesrxsum;

// audio reg to set sum for aes inputs.
typedef union
{
   uint8 value;                      // the entire register value
   struct                            // bitfield definition
   {
      uint16  mode1          :  1;     // input mode 1                    b[0]
      uint16  mode2          :  1;     // input mode 2                    b[1]
      uint16  mode3          :  1;     // input mode 3                    b[2]
      uint16  mode4          :  1;     // input mode 4                    b[3]
      uint16                 :  4;
   } field;
} s_aesrxmode;

typedef union
{
   uint8 value;
   struct
   {
      uint16 state            : 2;
      uint16                  : 6;
   } field;
} s_embchstatus;

// wings keying start horizontal location
typedef union
{
   uint16 value;                      // the entire register value
   struct                            // bitfield definition
   {
      uint16  point         :13;     // location of start or stop point b[12:0]
      uint16                : 3;     // reserved                        b[15:13]
   } field;
} s_keyoff_h;

// wings keying start vertical location
typedef union
{
   uint16 value;                      // the entire register value
   struct                            // bitfield definition
   {
      uint16  point         :11;     // location of start or stop point b[10:0]
      uint16                : 5;     // reserved                        b[15:11]
   } field;
} s_keyoff_v;

typedef union
{
   uint16 value;                      // the entire register value
   struct                            // bitfield definition
   {
      uint16  point         :13;     // size of region                  b[12:0]
      uint16                : 3;     // reserved                        b[15:13]
   } field;
} s_keysize_h;

typedef union
{
   uint16 value;                      // the entire register value
   struct                            // bitfield definition
   {
      uint16  point         :11;     // size of region                  b[10:0]
      uint16                : 5;     // reserved                        b[15:11]
   } field;
} s_keysize_v;

// drives pin outs from fpga
typedef union
{
   uint16 value;                      // the entire register value
   struct                            // bitfield definition
   {
      uint16  rearid        : 1;     // rear module id select           b[0]
      uint16                : 7;     // reserved                        b[7:1]
   } field;
} s_outpin;


/**/

/*** CONSTANT DEFINITIONS           ***/

// FPGA is mapped to external memory
// On the AT90CAN128 external memory starts at 0x1100
// everything should be defined relative to this base address
// first 128 bytes are directly addressable
// second 128 bytes are paged using the value written to FPGA_PAGE_REG
#define FPGA_BASE_ADDR              0x1100
#define FPGA_PAGE_BASE              (FPGA_BASE_ADDR + 0x80)
#define FPGA_PAGE_SIZE              128

// fpga base registers (directly addressable)
#define FPGA_PAGE_REG               (*(uint16*)       (FPGA_BASE_ADDR + 0x00))
#define FPGA_RESET_REG              (*(s_reset *)     (FPGA_BASE_ADDR + 0x02))
#define FPGA_STATUS_REG             (*(uint8  *)      (FPGA_BASE_ADDR + 0x03))
#define FPGA_VERSION_NUMBER         (*(uint8  *)      (FPGA_BASE_ADDR + 0x04))
#define FPGA_OSD_REG                (*(s_osdreg *)    (FPGA_BASE_ADDR + 0x05))
#define FPGA_LEDS_REG               (*(uint8  *)      (FPGA_BASE_ADDR + 0x06))
#define FPGA_STANDARD_REG           (*(s_stdreg *)    (FPGA_BASE_ADDR + 0x07))

#define FPGA_SYNC1_REG              ((uint16 *)       (FPGA_BASE_ADDR + 0x08))
#define FPGA_SYNC2_REG              ((uint16 *)       (0)) // no sync register
#define FPGA_SYNC3_REG              ((uint16 *)       (0)) // no sync register
#define FPGA_SYNC4_REG              ((uint16 *)       (0)) // no sync register
#define FPGA_SYNC5_REG              ((uint16 *)       (FPGA_BASE_ADDR + 0x0a))
#define FPGA_SYNC6_REG              ((uint16 *)       (FPGA_BASE_ADDR + 0x0c))

// Interrupts
#define FPGA_INT_SIGNAL             (*(s_interrupt *) (FPGA_BASE_ADDR + 0x10))
#define FPGA_INT_FLAGS              (*(s_interrupt *) (FPGA_BASE_ADDR + 0x12))
#define FPGA_INT_TYPE_LEVEL         (*(s_interrupt *) (FPGA_BASE_ADDR + 0x14))
#define FPGA_INT_TYPE_EDGE          (*(s_interrupt *) (FPGA_BASE_ADDR + 0x16))
#define FPGA_INT_ENABLE             (*(s_interrupt *) (FPGA_BASE_ADDR + 0x18))

#define FPGA_CLOCKGEN_STATUS     (*(ClockgenStatus*)  (FPGA_BASE_ADDR + 0x1a))
#define FPGA_SYNCLOST_RESET         (*(uint8  *)      (FPGA_BASE_ADDR + 0x1b))
#define FPGA_SYNCLOST_LATCH         (*(uint8  *)      (FPGA_BASE_ADDR + 0x1c))
#define FPGA_DAUGHTER_REG           (*(DaughterReg  *)(FPGA_BASE_ADDR + 0x1f))

#define FPGA_CAPTURELINE_REG        (*(s_capture *)   (FPGA_BASE_ADDR + 0x20))
#define FPGA_LINESYNC_REG           (*(s_linesync *)  (FPGA_BASE_ADDR + 0x22))
#define FPGA_MONITORMUX_REG         (*(s_monmux *)    (FPGA_BASE_ADDR + 0x23))
#define FPGA_OUTPIN_DRV_REG         (*(s_outpin *)    (FPGA_BASE_ADDR + 0x24))

#define FPGA_FLATCTRL_REG           (*(s_flatctrl  *) (FPGA_BASE_ADDR + 0x26))
#define FPGA_KEYCTRL_REG            (*(s_keyctrl  *)  (FPGA_BASE_ADDR + 0x27))
#define FPGA_FLATCB_REG             (*(uint16  *)     (FPGA_BASE_ADDR + 0x28))
#define FPGA_FLATY1_REG             (*(uint16  *)     (FPGA_BASE_ADDR + 0x2a))
#define FPGA_FLATCR_REG             (*(uint16  *)     (FPGA_BASE_ADDR + 0x2c))
#define FPGA_FLATY2_REG             (*(uint16  *)     (FPGA_BASE_ADDR + 0x2e))

#define FPGA_KEYOFFSET_H_REG        (*(s_keyoff_h *)  (FPGA_BASE_ADDR + 0x30))
#define FPGA_KEYOFFSET_V_REG        (*(s_keyoff_v *)  (FPGA_BASE_ADDR + 0x32))
#define FPGA_KEYSIZE_H_REG          (*(s_keysize_h *) (FPGA_BASE_ADDR + 0x34))
#define FPGA_KEYSIZE_V_REG          (*(s_keysize_v *) (FPGA_BASE_ADDR + 0x36))
#define FPGA_KEYFLAT_CB_REG         (*(uint16  *)     (FPGA_BASE_ADDR + 0x38))
#define FPGA_KEYFLAT_Y1_REG         (*(uint16  *)     (FPGA_BASE_ADDR + 0x3a))
#define FPGA_KEYFLAT_CR_REG         (*(uint16  *)     (FPGA_BASE_ADDR + 0x3c))
#define FPGA_KEYFLAT_Y2_REG         (*(uint16  *)     (FPGA_BASE_ADDR + 0x3e))

#define FPGA_CLOCKMUX_REG           (*(s_clockmux *)  (FPGA_BASE_ADDR + 0x40))
#define FPGA_VIDOUT_SEL_REG         (*(s_vidoutsel *) (FPGA_BASE_ADDR + 0x41))
#define FPGA_VIDOUTDELAY_REG    (*(s_vidoutdelay *)   (FPGA_BASE_ADDR + 0x42))
#define FPGA_VIDOUTMEASURE_REG      (*(uint16 *)      (FPGA_BASE_ADDR + 0x43))
#define FPGA_VIDDELAYAUDIO_REG      (*(uint16 *)      (FPGA_BASE_ADDR + 0x46))

#define FPGA_MON_FLATCB_REG         (*(uint16  *)     (FPGA_BASE_ADDR + 0x48))
#define FPGA_MON_FLATY1_REG         (*(uint16  *)     (FPGA_BASE_ADDR + 0x4a))
#define FPGA_MON_FLATCR_REG         (*(uint16  *)     (FPGA_BASE_ADDR + 0x4c))
#define FPGA_MON_FLATY2_REG         (*(uint16  *)     (FPGA_BASE_ADDR + 0x4e))

#define TESTPOINT0_ENABLE           ((s_testpoint *)  (FPGA_BASE_ADDR + 0x50))
#define TESTPOINT1_ENABLE           ((s_testpoint *)  (FPGA_BASE_ADDR + 0x54))
#define TESTPOINT2_ENABLE           ((s_testpoint *)  (FPGA_BASE_ADDR + 0x58))
#define TESTPOINT3_ENABLE           ((s_testpoint *)  (FPGA_BASE_ADDR + 0x5c))
#define TESTPOINT4_ENABLE           ((s_testpoint *)  (FPGA_BASE_ADDR + 0x60))
#define TESTPOINT5_ENABLE           ((s_testpoint *)  (FPGA_BASE_ADDR + 0x64))

#define TESTPOINT0_STATUS           ((s_testpoint *)  (FPGA_BASE_ADDR + 0x52))
#define TESTPOINT1_STATUS           ((s_testpoint *)  (FPGA_BASE_ADDR + 0x56))
#define TESTPOINT2_STATUS           ((s_testpoint *)  (FPGA_BASE_ADDR + 0x5a))
#define TESTPOINT3_STATUS           ((s_testpoint *)  (FPGA_BASE_ADDR + 0x5e))
#define TESTPOINT4_STATUS           ((s_testpoint *)  (FPGA_BASE_ADDR + 0x62))
#define TESTPOINT5_STATUS           ((s_testpoint *)  (FPGA_BASE_ADDR + 0x66))

#define FPGA_VERSION_NUMBER_LOW     (*(uint8  *)      (FPGA_BASE_ADDR + 0x74))


// page selection values
#define TEST_MEM                    0x00
#define TRS1_CTRL                   0x01
#define OSD_SM                      0x02
#define OSD_VIDEO_DATA              0x03
#define OSD_DISPLAY_RAM             0x04
#define OSD_CHAR_RAM                0x05
#define TRS2_CTRL                   0x06
#define TP1_CTRL                    0x07
#define TP1_TRANS                   0x08
#define TP1_VALUE                   0x09
#define CLOCK_CTRL                  0x0a
#define TRS3_CTRL                   0x0b
#define PROC_AMP1                   0x0c
#define SCALE_X                     0x0d
#define SCALE_Y                     0x0e
#define TRS4_CTRL                   0x0f
#define TRS5_CTRL                   0x10
#define TRS6_CTRL                   0x11

#define AUDIO_GENERAL_CTRL          0x40
#define AUDIO_AESOUT_CTRL           0x41
#define AUDIO_EMBED_1_8_CTRL        0x42
#define AUDIO_EMBED_9_16_CTRL       0x43

#define TP2_CTRL                    0x17
#define TP2_TRANS                   0x18
#define TP2_VALUE                   0x19
#define P_CAP_RAM                   0x20    // line capture buffer (use low pages)
#define TESTPOINT0_PAGE             0x30
#define TESTPOINT1_PAGE             0x31
#define TESTPOINT2_PAGE             0x32
#define TESTPOINT3_PAGE             0x33
#define TESTPOINT4_PAGE             0x34
#define TESTPOINT5_PAGE             0x35

// OSD display content
#define DISPLAY_RAM_BASE            ((uint16 *)(FPGA_PAGE_BASE))
#define CHA_RAM_BASE                ((uint16 *)(FPGA_PAGE_BASE))

// osd colour registers
#define OSD_FOREGROUND              ((uint16 *)(FPGA_PAGE_BASE) )
#define OSD_BACKGROUND              ((uint16 *)(FPGA_PAGE_BASE + 0x40))

#define OSD_MAX_COLOUR              4  // maximum number of colours available
#define OSD_COLOUR_SIZE             4  // number of fields in colour

// osd state machine
#define OSD_SM_BASE                 ( (uint16 *)(FPGA_PAGE_BASE))
#define OSD_VSTART0                 (*(uint16 *)(FPGA_PAGE_BASE + 0x00))
#define OSD_VSTOP0                  (*(uint16 *)(FPGA_PAGE_BASE + 0x02))
#define OSD_VSTART1                 (*(uint16 *)(FPGA_PAGE_BASE + 0x04))
#define OSD_VSTOP1                  (*(uint16 *)(FPGA_PAGE_BASE + 0x06))
#define OSD_VFRAC                   (*(uint16 *)(FPGA_PAGE_BASE + 0x08))
#define OSD_VSIZE                   (*(uint16 *)(FPGA_PAGE_BASE + 0x0A))
#define OSD_VSTORAGE                (*(uint16 *)(FPGA_PAGE_BASE + 0x0C))
#define OSD_CHAR_START              (*(uint16 *)(FPGA_PAGE_BASE + 0x0E))
#define OSD_CHAR_SIZE               (*(uint16 *)(FPGA_PAGE_BASE + 0x10))
#define OSD_CHAR_STORAGE            (*(uint16 *)(FPGA_PAGE_BASE + 0x12))
#define OSD_HFRAC                   (*(uint16 *)(FPGA_PAGE_BASE + 0x14))
#define OSD_HSIZE                   (*(uint16 *)(FPGA_PAGE_BASE + 0x16))
#define OSD_HSTART                  (*(uint16 *)(FPGA_PAGE_BASE + 0x18))
#define OSD_HSTOP                   (*(uint16 *)(FPGA_PAGE_BASE + 0x1A))

// TRS-specific registers and addresses
#define TRS_HEAV_REG                (*(s_trshorz *)(FPGA_PAGE_BASE + 0x00))
#define TRS_HSAV_REG                (*(s_trshorz *)(FPGA_PAGE_BASE + 0x02))
#define TRS_VTIMING                 ( (uint16 *)(FPGA_PAGE_BASE + 0x20))
#define TRS_VTIMING_BASE            (FPGA_PAGE_BASE + 0x20)

#define TRS_LINECOUNT               (*(uint16 *)(TRS_VTIMING_BASE + 0x00))
// field
#define TRS_SET_F1                  (*(uint16 *)(TRS_VTIMING_BASE + 0x02))
#define TRS_CLEAR_F1                (*(uint16 *)(TRS_VTIMING_BASE + 0x04))
#define TRS_SET_F2                  (*(uint16 *)(TRS_VTIMING_BASE + 0x06))
// vertical
#define TRS_SET_V1                  (*(uint16 *)(TRS_VTIMING_BASE + 0x08))
#define TRS_CLEAR_V1                (*(uint16 *)(TRS_VTIMING_BASE + 0x0a))
#define TRS_SET_V2                  (*(uint16 *)(TRS_VTIMING_BASE + 0x0c))
#define TRS_CLEAR_V2                (*(uint16 *)(TRS_VTIMING_BASE + 0x0e))
#define TRS_SET_V3                  (*(uint16 *)(TRS_VTIMING_BASE + 0x10))
// blank
#define TRS_SET_B1                  (*(uint16 *)(TRS_VTIMING_BASE + 0x12))
#define TRS_CLEAR_B1                (*(uint16 *)(TRS_VTIMING_BASE + 0x14))
#define TRS_SET_B2                  (*(uint16 *)(TRS_VTIMING_BASE + 0x16))
#define TRS_CLEAR_B2                (*(uint16 *)(TRS_VTIMING_BASE + 0x18))
#define TRS_SET_B3                  (*(uint16 *)(TRS_VTIMING_BASE + 0x1a))
// active lines
#define TRS_CLEAR_A1                (*(uint16 *)(TRS_VTIMING_BASE + 0x1c))
#define TRS_SET_A1                  (*(uint16 *)(TRS_VTIMING_BASE + 0x1e))
#define TRS_CLEAR_A2                (*(uint16 *)(TRS_VTIMING_BASE + 0x20))
#define TRS_SET_A2                  (*(uint16 *)(TRS_VTIMING_BASE + 0x22))
#define TRS_CLEAR_A3                (*(uint16 *)(TRS_VTIMING_BASE + 0x24))
// start
#define TRS_START_F1                (*(uint16 *)(TRS_VTIMING_BASE + 0x26))
#define TRS_START_F2                (*(uint16 *)(TRS_VTIMING_BASE + 0x28))
//switch
#define TRS_SWITCH_F1               (*(uint16 *)(TRS_VTIMING_BASE + 0x2a))
#define TRS_SWITCH_F2               (*(uint16 *)(TRS_VTIMING_BASE + 0x2c))

#define TRS_VTIMING_MAX             32

#define TRS_VSYNC                   0xC000  // turn on the TRS inserter
#define TRSV_FIELDMASK              0xF000  // identifies field type for v timing

// down-conversion filter coefficients
#define SCALE_COEFFS                ((uint16 *)(FPGA_PAGE_BASE))

// proc amp registers
#define PROCAMP_BLANKING            (*(s_pablank *) (FPGA_PAGE_BASE + 0x00))
#define PROCAMP_LUMAGAIN            (*(uint16 *)    (FPGA_PAGE_BASE + 0x02))
#define PROCAMP_CB_GAIN             (*(uint16 *)    (FPGA_PAGE_BASE + 0x04))
#define PROCAMP_CR_GAIN             (*(uint16 *)    (FPGA_PAGE_BASE + 0x06))
#define PROCAMP_LUMAOFFSET          (*(uint16 *)    (FPGA_PAGE_BASE + 0x08))

// test pattern registers
#define TPTRANS                     ( (uint16 *)       (FPGA_PAGE_BASE + 0x00))
#define TPVALUE                     ( (uint16 *)       (FPGA_PAGE_BASE + 0x00))
#define TPCTRL                      (*(s_testpatctrl *)(FPGA_PAGE_BASE + 0x00))
#define TPADDR                      ( (uint16 *)       (FPGA_PAGE_BASE + 0x20))
#define TPCAPRAM                    ( (uint16 *)       (FPGA_PAGE_BASE + 0x00))

// testpoints for incoming video checks
#define TESTFIELD_VTOTAL            ( (uint16 *)       (FPGA_PAGE_BASE + 0x00))
#define TESTFIELD_HTOTAL            ( (uint16 *)       (FPGA_PAGE_BASE + 0x02))
#define TESTFIELD_F1START           ( (uint16 *)       (FPGA_PAGE_BASE + 0x04))
#define TESTFIELD_F2START           ( (uint16 *)       (FPGA_PAGE_BASE + 0x06))
#define TESTFIELD_F1VSAV            ( (uint16 *)       (FPGA_PAGE_BASE + 0x08))
#define TESTFIELD_F1VEAV            ( (uint16 *)       (FPGA_PAGE_BASE + 0x0a))
#define TESTFIELD_F2VSAV            ( (uint16 *)       (FPGA_PAGE_BASE + 0x0c))
#define TESTFIELD_F2VEAV            ( (uint16 *)       (FPGA_PAGE_BASE + 0x0e))
#define TESTFIELD_HSAV              ( (uint16 *)       (FPGA_PAGE_BASE + 0x10))
#define TESTFIELD_HEAV              ( (uint16 *)       (FPGA_PAGE_BASE + 0x12))
#define TESTFIELD_CHECKSUM          ( (uint16 *)       (FPGA_PAGE_BASE + 0x14))

// clock monitoring registers
#define FPGA_CG0_TICK_REG            ( (uint8 *)       (FPGA_PAGE_BASE + 0x00))
#define FPGA_V0_TICK_REG             ( (uint8 *)       (FPGA_PAGE_BASE + 0x08))

// audio control registers
#define AUDIO_DATA_ENABLE           ( (s_audiodataenable *)     (FPGA_PAGE_BASE + 0x00))
#define AUDIO_CTRL_ENABLE           ( (s_audioctrlenable *)     (FPGA_PAGE_BASE + 0x02))
#define AUDIO_CTRL                  ( (s_audioctrl *)           (FPGA_PAGE_BASE + 0x04))
#define AUDIO_BLACK_MUTE_CTRL       ( (s_audioblackmutectrl *)  (FPGA_PAGE_BASE + 0x06))
#define AUDIO_EMBED_BASE            ( (s_audioembedbase *)      (FPGA_PAGE_BASE + 0x07))
#define AUDIO_EMBED_M               ( (UINT16 *)                (FPGA_PAGE_BASE + 0x08))
#define AUDIO_EMBED_N               ( (UINT16 *)                (FPGA_PAGE_BASE + 0x0a))
#define AUDIO_SEQUENCE              ( (UINT8 *)                 (FPGA_PAGE_BASE + 0x0c))
#define AUDIO_DELAY_AUDIO           ( (UINT16 *)                (FPGA_PAGE_BASE + 0x0e))
#define AUDIO_CLOCK_M               ( (UINT32 *)                (FPGA_PAGE_BASE + 0x10))
#define AUDIO_CLOCK_N               ( (UINT32 *)                (FPGA_PAGE_BASE + 0x14))
#define AUDIO_MAP_DELAY_UPDATE      ( (UINT8 *)                 (FPGA_PAGE_BASE + 0x20))
#define AUDIO_AES_RX_MODE           ( (s_aesrxmode *)           (FPGA_PAGE_BASE + 0x40))
#define AUDIO_AES_RX_SUM            ( (s_aesrxsum *)            (FPGA_PAGE_BASE + 0x41))
#define AUDIO_EMB_CH_STATUS_STATE   ( (s_embchstatus *)         (FPGA_PAGE_BASE + 0x50)) 
#define AUDIO_EMB_CH_STATUS_CHAN    ( (UINT8 *)                 (FPGA_PAGE_BASE + 0x51))

#define AUDIO_MAP_DELAY_CTRL1       ( (s_audiomapdelayctrl *)   (FPGA_PAGE_BASE + 0x00))
#define AUDIO_MAP_DELAY_CTRL2       ( (s_audiomapdelayctrl *)   (FPGA_PAGE_BASE + 0x10))
#define AUDIO_MAP_DELAY_CTRL3       ( (s_audiomapdelayctrl *)   (FPGA_PAGE_BASE + 0x20))
#define AUDIO_MAP_DELAY_CTRL4       ( (s_audiomapdelayctrl *)   (FPGA_PAGE_BASE + 0x30))
#define AUDIO_MAP_DELAY_CTRL5       ( (s_audiomapdelayctrl *)   (FPGA_PAGE_BASE + 0x40))
#define AUDIO_MAP_DELAY_CTRL6       ( (s_audiomapdelayctrl *)   (FPGA_PAGE_BASE + 0x50))
#define AUDIO_MAP_DELAY_CTRL7       ( (s_audiomapdelayctrl *)   (FPGA_PAGE_BASE + 0x60))
#define AUDIO_MAP_DELAY_CTRL8       ( (s_audiomapdelayctrl *)   (FPGA_PAGE_BASE + 0x70))

#define AUDIO_MAP_DELAY_STAT1       ( (s_audiomapdelaystat *)   (FPGA_PAGE_BASE + 0x04)) 
#define AUDIO_MAP_DELAY_STAT2       ( (s_audiomapdelaystat *)   (FPGA_PAGE_BASE + 0x14))
#define AUDIO_MAP_DELAY_STAT3       ( (s_audiomapdelaystat *)   (FPGA_PAGE_BASE + 0x24)) 
#define AUDIO_MAP_DELAY_STAT4       ( (s_audiomapdelaystat *)   (FPGA_PAGE_BASE + 0x34))
#define AUDIO_MAP_DELAY_STAT5       ( (s_audiomapdelaystat *)   (FPGA_PAGE_BASE + 0x44)) 
#define AUDIO_MAP_DELAY_STAT6       ( (s_audiomapdelaystat *)   (FPGA_PAGE_BASE + 0x54))
#define AUDIO_MAP_DELAY_STAT7       ( (s_audiomapdelaystat *)   (FPGA_PAGE_BASE + 0x64)) 
#define AUDIO_MAP_DELAY_STAT8       ( (s_audiomapdelaystat *)   (FPGA_PAGE_BASE + 0x74))

#define AUDIO_PROC_CTRL1            ( (s_audioprocctrl *)       (FPGA_PAGE_BASE + 0x08))
#define AUDIO_PROC_CTRL2            ( (s_audioprocctrl *)       (FPGA_PAGE_BASE + 0x18))
#define AUDIO_PROC_CTRL3            ( (s_audioprocctrl *)       (FPGA_PAGE_BASE + 0x28))
#define AUDIO_PROC_CTRL4            ( (s_audioprocctrl *)       (FPGA_PAGE_BASE + 0x38))
#define AUDIO_PROC_CTRL5            ( (s_audioprocctrl *)       (FPGA_PAGE_BASE + 0x48))
#define AUDIO_PROC_CTRL6            ( (s_audioprocctrl *)       (FPGA_PAGE_BASE + 0x58))
#define AUDIO_PROC_CTRL7            ( (s_audioprocctrl *)       (FPGA_PAGE_BASE + 0x68))
#define AUDIO_PROC_CTRL8            ( (s_audioprocctrl *)       (FPGA_PAGE_BASE + 0x78))

// register table for audo processing (index by channel in a group)
s_audioprocctrl * const audioproctable[] =
{
   AUDIO_PROC_CTRL1,
   AUDIO_PROC_CTRL2,
   AUDIO_PROC_CTRL3,
   AUDIO_PROC_CTRL4,
   AUDIO_PROC_CTRL5,
   AUDIO_PROC_CTRL6,
   AUDIO_PROC_CTRL7,
   AUDIO_PROC_CTRL8,
};

// register table for audo processing (index by channel in a group)
s_audiomapdelayctrl * const audiomapdelaytable[] =
{
   AUDIO_MAP_DELAY_CTRL1,
   AUDIO_MAP_DELAY_CTRL2,
   AUDIO_MAP_DELAY_CTRL3,
   AUDIO_MAP_DELAY_CTRL4,
   AUDIO_MAP_DELAY_CTRL5,
   AUDIO_MAP_DELAY_CTRL6,
   AUDIO_MAP_DELAY_CTRL7,
   AUDIO_MAP_DELAY_CTRL8,
};

// register table for audo processing (index by channel in a group)
s_audiomapdelaystat * const audiomapdelaystattable[] =
{
   AUDIO_MAP_DELAY_STAT1,
   AUDIO_MAP_DELAY_STAT2,
   AUDIO_MAP_DELAY_STAT3,
   AUDIO_MAP_DELAY_STAT4,
   AUDIO_MAP_DELAY_STAT5,
   AUDIO_MAP_DELAY_STAT6,
   AUDIO_MAP_DELAY_STAT7,
   AUDIO_MAP_DELAY_STAT8,
};


// general definitions
#define FPGAINIT_TIMEOUT            4000         // 4 second timeout on init
#define FPGAINT0TYPE                0x03         // int0...rising edge interrupt
#define FPGAINT0ENABLE              FPGA_SFSINT  // int0 enable assert

// clock mux selection options
#define CLKMUX_DIVBY2               0
#define CLKMUX_NODIVBY2             1
#define CLKMUX_C0                   0
#define CLKMUX_C1                   1
#define CLKMUX_DIVBY4               0
#define CLKMUX_DIVBY11              1
#define CLKMUX_SYNCSEPARATOR        0
#define CLKMUX_SDIVIDEO             1

// test pattern register relative location
#define FPGATPCTRL                  0
#define FPGATPADDR                  1
#define FPGATPVALUE                 2
#define FPGATPTRANS                 3
#define TPVALUERAM_SIZE             (16)       // 16 pixel pairs (of 4 values of 16 bit words)
#define TPTRANSRAM_SIZE             (64)       // 64 pixel pairs (of 1 transition of 16 bit words)
#define TPCAPRAM_SIZE               (16)       // 16 pixel pairs (of 4 values of 16 bit words)

#ifdef PRE_ISS2
#define sp_prog                     BIT(PG3)
#else
#define sp_prog                     BIT(PE3)
#endif
#define sp_init                     BIT(PE5)
#define sp_done                     BIT(PE6)

// register table for TRS inserters
typedef const struct sTrsRegister
{
   uint16          page;        // page for this TRS
   uint16          *syncReg;    // sync offset register for this TRS
   uint8           scale;       // to scale EAV & SAV:  20 bit = 1, 10 bit = 2
} TrsRegister;

// register table for TRS inserters
TrsRegister trsReg[] =
{
   { TRS1_CTRL, FPGA_SYNC1_REG, 1 },  // output path TRS
   { TRS2_CTRL, FPGA_SYNC2_REG, 1 },
   { TRS3_CTRL, FPGA_SYNC3_REG, 1 },
   { TRS4_CTRL, FPGA_SYNC4_REG, 2 },
   { TRS5_CTRL, FPGA_SYNC5_REG, 1 },  // input path TRS
   { TRS6_CTRL, FPGA_SYNC6_REG, 1 },  // reference path TRS
};
#define TRS_COUNT (sizeof(trsReg)/sizeof(TrsRegister))

typedef const struct sTestPointReg
{
   const char*     testName;    // format name
   s_testpoint     *status;             // status register location
   s_testpoint     *enable;             // interrupt enable register location
   uint8           page;                // page for test point registers
   uint16          *field[TESTFIELDMAX];// pointers to accessible fields for testpoint

} TestPointRegister;

// register table for TRS inserters
TestPointRegister testpointReg[] =
{
   { "Deserializer",
     TESTPOINT0_STATUS,
     TESTPOINT0_ENABLE,
     TESTPOINT0_PAGE,
     {  TESTFIELD_VTOTAL  ,      // deser gs1560a
        TESTFIELD_HTOTAL  ,
        TESTFIELD_F1START ,
        TESTFIELD_F2START ,
        TESTFIELD_F1VSAV  ,
        TESTFIELD_F1VEAV  ,
        TESTFIELD_F2VSAV  ,
        TESTFIELD_F2VEAV  ,
        TESTFIELD_HSAV    ,
        TESTFIELD_HEAV    ,
        TESTFIELD_CHECKSUM,
     }
   },
   { "Daughter Card",
     TESTPOINT1_STATUS,
     TESTPOINT1_ENABLE,
     TESTPOINT1_PAGE,
     {  TESTFIELD_VTOTAL  ,      // daughter card
        TESTFIELD_HTOTAL  ,
        TESTFIELD_F1START ,
        TESTFIELD_F2START ,
        TESTFIELD_F1VSAV  ,
        TESTFIELD_F1VEAV  ,
        TESTFIELD_F2VSAV  ,
        TESTFIELD_F2VEAV  ,
        TESTFIELD_HSAV    ,
        TESTFIELD_HEAV    ,
        TESTFIELD_CHECKSUM,
     }
   },
   { "Clock Gen 0 Ref",
     TESTPOINT2_STATUS,
     TESTPOINT2_ENABLE,
     TESTPOINT2_PAGE,
     {  TESTFIELD_VTOTAL  ,      // CG0 ref
        TESTFIELD_HTOTAL  ,
        TESTFIELD_F1START ,
        TESTFIELD_F2START ,
        TESTFIELD_F1VSAV  ,
        TESTFIELD_F1VEAV  ,
        TESTFIELD_F2VSAV  ,
        TESTFIELD_F2VEAV  ,
        TESTFIELD_HSAV    ,
        TESTFIELD_HEAV    ,
        NULL              ,
     }
   },
   { "Clock Gen 0",
     TESTPOINT3_STATUS,
     TESTPOINT3_ENABLE,
     TESTPOINT3_PAGE,
     {  TESTFIELD_VTOTAL  ,      // CG0
        TESTFIELD_HTOTAL  ,
        TESTFIELD_F1START ,
        TESTFIELD_F2START ,
        TESTFIELD_F1VSAV  ,
        TESTFIELD_F1VEAV  ,
        TESTFIELD_F2VSAV  ,
        TESTFIELD_F2VEAV  ,
        TESTFIELD_HSAV    ,
        TESTFIELD_HEAV    ,
        NULL              ,
     }
   },
   { "Clock Gen 1 Ref",
     TESTPOINT4_STATUS,
     TESTPOINT4_ENABLE,
     TESTPOINT4_PAGE,
     {  TESTFIELD_VTOTAL  ,      // CG1 ref
        TESTFIELD_HTOTAL  ,
        TESTFIELD_F1START ,
        TESTFIELD_F2START ,
        TESTFIELD_F1VSAV  ,
        TESTFIELD_F1VEAV  ,
        TESTFIELD_F2VSAV  ,
        TESTFIELD_F2VEAV  ,
        TESTFIELD_HSAV    ,
        TESTFIELD_HEAV    ,
        NULL              ,
     }
   },
   { "Clock Gen 1",
     TESTPOINT5_STATUS,
     TESTPOINT5_ENABLE,
     TESTPOINT5_PAGE,
     {  TESTFIELD_VTOTAL  ,      // CG1
        TESTFIELD_HTOTAL  ,
        TESTFIELD_F1START ,
        TESTFIELD_F2START ,
        TESTFIELD_F1VSAV  ,
        TESTFIELD_F1VEAV  ,
        TESTFIELD_F2VSAV  ,
        TESTFIELD_F2VEAV  ,
        TESTFIELD_HSAV    ,
        TESTFIELD_HEAV    ,
        NULL              ,
     }
   },

};

#define TESTPOINT_COUNT (sizeof(testpointReg)/sizeof(TestPointRegister))

// register table for test pattern generators
typedef const struct sTPRegister
{
   uint8           ctrlPage;        // page holding control registers
   uint8           transPage;       // page holding
   uint8           valuePage;       // page holding
} TPRegister;

// register table for test pattern generators
TPRegister tpReg[] =
{
   { TP1_CTRL, TP1_TRANS, TP1_VALUE },
   { TP2_CTRL, TP2_TRANS, TP2_VALUE },
};
#define TP_COUNT (sizeof(tpReg)/sizeof(TPRegister))

// MINIMUM_AUDIO_DELAY_SAMPLES
// this is the required delay for embedded audio to avoid underflow
// therefore it must be added to user-specified delay for AES
static uint8 mindelaysamples = 8;

// clock mux selector
const uint8 compselect[vidchmax] = { CLKMUX_C0, CLKMUX_C1 };

/*****************************************************************************
 * NAME:       fpga_Init
 *
 * SYNOPSYS:
 *    void fpga_Init(void)
 *
 * DESCRIPTION:
 *    Loads the FPGA from serial flash using SPI.
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Scot Brown (08 Mar 2005)
 *       Created.
 ****************************************************************************/
boolean fpga_Init(void)
{
   uint16 start;

   s2p_Set( s2pc0rst, 1 );                         // clock gens out of reset because fpga uses clock internally
   s2p_Set( s2pc1rst, 1 );
#ifdef PRE_ISS2
   DDRG  |=  sp_prog;                              // output
   PORTG |= sp_prog;                               // set high.
#else
   DDRE  |=  sp_prog;                              // output
   PORTE |= sp_prog;                               // set high.
#endif

   DDRE  &= ~(sp_init);                            // input, as fpga is open collector (micro can't drive high, use pullup).
   PORTE |= sp_init;                               // with pullup.

   DDRE &= ~(sp_done);                             // input.

   sfmOpenReadFast(SFM_MAIN, SFM_START);

#ifdef PRE_ISS2
   PORTG &= ~(sp_prog);                            // pulse low for about 200ns.
   NOP();
   PORTG |= sp_prog;                               // set high.
#else
   PORTE &= ~(sp_prog);                            // pulse low for about 200ns.
   NOP();
   PORTE |= sp_prog;                               // set high.
#endif

   start = getTickCount();

   while( (PINE & sp_init) == 0 )                  // wait until part is cleared i.e. init flag goes high.
      if ( getTickCount() - start > FPGAINIT_TIMEOUT )
         return FALSE;                             // took too long, fpga no ready

   SPDR = 0;
   while((PINE & sp_done) == 0)                    // looking for fpga done loading (negate on sp_done pin)
   {
      WDR();
      if (SPSR & (BIT(SPIF)))                   // dummy writes to xfer serial flash to fpga
         SPDR = 0;
      if ( getTickCount() - start > FPGAINIT_TIMEOUT )
         return FALSE;                          // took too long, fpga not loaded
   }

   SPDR = 0;                                   // force load into fpga with final clocking
                                                    // PORT A alternate pin used as address/data lines to fpga
   XMCRB = (1<<XMM2) | (1<<XMM1) | (1<<XMM0);      // release all of port C pins, no bus keeper.
   XMCRA = (1<<SRE) ;                              //external memory enabled.

   EICRB &= ~BIT(ISC40);          // low level signal generates int from external pin 4
   EICRB &= ~BIT(ISC41);           // low level signal generates int from external pin 4
   EIMSK |= BIT(INT4);            // enable external interrupt 4...to FPGA for Vertical interrupt signalling

   FPGA_PAGE_REG = TEST_MEM;
   return TRUE;
}

/*****************************************************************************
 * NAME:    readFpgaRevision
 *
 * SYNOPSYS:
 *    uint8 readFpgaRevision(void)
 *
 * DESCRIPTION:
 *    Reads the FPGA revision number from the appropriate register.
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Glenn Greig (22 Feb 2006)
 *       Created.
 ****************************************************************************/
uint8 readFpgaRevision(void)
{
   return FPGA_VERSION_NUMBER;
}

/*****************************************************************************
 * NAME:    readFpgaSubRevision
 *
 * SYNOPSYS:
 *    uint8 readFpgaSubRevision(void)
 *
 * DESCRIPTION:
 *    Reads the FPGA sub revision number from the appropriate register.
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Scot Browne (22 June 2007)
 *       Created.
 ****************************************************************************/
uint8 readFpgaSubRevision(void)
{
   return FPGA_VERSION_NUMBER_LOW;
}

/** return the software revision */
char* getFirmwareRevString(char* buffer)
{
   if (buffer != NULL)
      csprintf(buffer, "%d.%02d", FPGA_VERSION_NUMBER, FPGA_VERSION_NUMBER_LOW);
   return buffer;
}

/*****************************************************************************
 * NAME:   setSyncSource
 *
 * SYNOPSYS:
 *    void setSyncSource(uint8 chan, uint8 source)
 *
 * DESCRIPTION:
 *    sets the sync source for the clock generator
 *
 * PARAMETERS:
 *    chan - which clock gen?  0 or 1
 *    source - mux setting 0 = reference, 1 = input video, 2 = option card
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Glenn Greig (13 Feb 2006)
 *       Created.
 ****************************************************************************/
void setSyncSource(uint8 chan, uint8 source)
{
   if (chan == 0)
      FPGA_CLOCKMUX_REG.cg0src = source;
   else
      FPGA_CLOCKMUX_REG.cg1src = source;
}

/*****************************************************************************
 * NAME:   setBypassTrs5
 *
 * SYNOPSYS:
 *    void setBypassTrs5(void)
 *
 * DESCRIPTION:
 *    disallow TRS 5 to operate as the input trs inserter block in fpga
 *
 * PARAMETERS:
 *
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Scot Browne (31 May 2006)
 *       Created.
 ****************************************************************************/
void setBypassTrs5(void)
{
   FPGA_MONITORMUX_REG.bypasstrs5 = TRUE;
}

/*****************************************************************************
 * NAME:   clearBypassTrs5
 *
 * SYNOPSYS:
 *    void clearBypassTrs5(void)
 *
 * DESCRIPTION:
 *    allow TRS 5 to operate as the input trs inserter block in fpga
 *
 * PARAMETERS:
 *
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Scot Browne (31 May 2006)
 *       Created.
 ****************************************************************************/
void clearBypassTrs55(void)
{
   FPGA_MONITORMUX_REG.bypasstrs5 = FALSE;
}

/*****************************************************************************
 * NAME:   setEncoderStandard
 *
 * SYNOPSYS:
 *    void setEncoderStandard(uint8 selection)
 *
 * DESCRIPTION:
 *    set the PAL_NTSC pin on the ADV7194 encoder
 *
 * PARAMETERS:
 *    selection - 0 = NTSC, 1 = PAL
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Glenn Greig (01 Mar 2006)
 *       Created.
 ****************************************************************************/
void setEncoderStandard(uint8 selection)
{
   FPGA_STANDARD_REG.encoderStd = selection;
}

/*****************************************************************************
 * NAME:   setFpgaResetPin
 *
 * SYNOPSYS:
 *    void setFpgaResetPin(uint8 bits)
 *
 * DESCRIPTION:
 *    sets the specified bits in the FPGA reset register.
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Glenn Greig (01 Feb 2006)
 *       Created.
 ****************************************************************************/
void setFpgaResetPin(uint8 bits)
{
   FPGA_RESET_REG.value |= bits;
}

/*****************************************************************************
 * NAME:   clearFpgaResetPin
 *
 * SYNOPSYS:
 *    void clearFpgaResetPin(uint8 bits)
 *
 * DESCRIPTION:
 *    clears the specified bits in the reset register.
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Glenn Greig (01 Feb 2006)
 *       Created.
 ****************************************************************************/
void clearFpgaResetPin(uint8 bits)
{
   FPGA_RESET_REG.value &= ~bits;
}

/*****************************************************************************
 * NAME:   toggleFpgaResetPin
 *
 * SYNOPSYS:
 *    void toggleFpgaResetPin(uint8 bits)
 *
 * DESCRIPTION:
 *    toggles (high) the specified bits in the reset register, then
 *    restores the original value
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Glenn Greig (01 Feb 2006)
 *       Created.
 ****************************************************************************/
void toggleFpgaResetPin(uint8 bits)
{
   uint8 saved = FPGA_RESET_REG.value;
   FPGA_RESET_REG.value |= bits;
   _NOP();
   FPGA_RESET_REG.value = saved;
}

/*****************************************************************************
 * NAME:   isFpgaReady
 *
 * SYNOPSYS:
 *    boolean isFpgaReady(void)
 *
 * DESCRIPTION:
 *    return TRUE if the FPGA is ready for action (C1 DCM is locked)
 *
 * PARAMETERS:
 *    none
 *
 * OUTPUTS:
 *    Return TRUE if ready, FALSE if not
 *
 * REVISION HISTORY:
 *    Glenn Greig (31 Jan 2006)
 *       Created.
 ****************************************************************************/
boolean isFpgaReady(void)
{
   return (FPGA_STATUS_REG & C1_DCM_LOCKED) != 0;
}

/*****************************************************************************
 * NAME:   waitForHostReady
 *
 * SYNOPSYS:
 *    boolean waitForHostReady(void)
 *
 * DESCRIPTION:
 *    Wait until the BUSY and HOST_BUSY flags are both set, to indicate
 *    that the option card host (e.g. GF9351) is ready.
 *    If loop times out, it means either that the FPGA did not load,
 *    or that the option card host is inoperative.
 *
 * PARAMETERS:
 *    none
 *
 * OUTPUTS:
 *    Return TRUE (non-zero) on success, FALSE (0) if the operation timed out.
 *
 * REVISION HISTORY:
 *    Glenn Greig (31 Jan 2006)
 *       Created.
 ****************************************************************************/
boolean waitForHostReady(void)
{
   unsigned char ix = 0xff;
   while((FPGA_STATUS_REG & 0x30) != 0x30 && ix)
      ix--;
   return ix;
}

/*****************************************************************************
 * NAME:   readFpgaStatusReg
 *
 * SYNOPSYS:
 *    uint8 readFpgaStatusReg(void)
 *
 * DESCRIPTION:
 *    Reads the fpga status register.
 *
 * PARAMETERS:
 *    none
 *
 * OUTPUTS:
 *    Returns the value of the register.
 *
 * REVISION HISTORY:
 *    Glenn Greig (31 Jan 2006)
 *       Created.
 ****************************************************************************/
uint8 readFpgaStatusReg(void)
{
   return FPGA_STATUS_REG;
}

/*****************************************************************************
 * NAME:   readFpgaClockgenStatus
 *
 * SYNOPSYS:
 *    uint8 readFpgaClockgenStatus(void)
 *
 * DESCRIPTION:
 *    Reads the clockgen status register.
 *
 * PARAMETERS:
 *    none
 *
 * OUTPUTS:
 *    Returns the value of the register.
 *
 * REVISION HISTORY:
 *    Glenn Greig (31 Jan 2006)
 *       Created.
 ****************************************************************************/
ClockgenStatus readFpgaClockgenStatus(void)
{
   return FPGA_CLOCKGEN_STATUS;
}

/*****************************************************************************
 * NAME:   isClockgenRefPresent
 *
 * SYNOPSYS:
 *    boolean isClockgenRefPresent(uint8 chan)
 *
 * DESCRIPTION:
 *    Determines if the specified clock generator has an input signal.
 *
 * PARAMETERS:
 *    none
 *
 * OUTPUTS:
 *    Returns TRUE if reference is present, FALSE otherwise.
 *
 * REVISION HISTORY:
 *    Glenn Greig (31 Jan 2006)
 *       Created.
 ****************************************************************************/
boolean isClockgenRefPresent(uint8 chan)
{
   if (chan == 0)
      return !(FPGA_CLOCKGEN_STATUS.c0_refLost);
   else
      return !(FPGA_CLOCKGEN_STATUS.c1_refLost);
}

/*****************************************************************************
 * NAME:   isClockgenLocked
 *
 * SYNOPSYS:
 *    boolean isClockgenLocked(uint8 chan)
 *
 * DESCRIPTION:
 *    Determines if the specified clock generator is locked.
 *
 * PARAMETERS:
 *    none
 *
 * OUTPUTS:
 *    Returns TRUE if locked, FALSE otherwise.
 *
 * REVISION HISTORY:
 *    Glenn Greig (31 Jan 2006)
 *       Created.
 ****************************************************************************/
boolean isClockgenLocked(uint8 chan)
{
   if (chan == 0)
      return !(FPGA_CLOCKGEN_STATUS.c0_lockLost);
   else
      return !(FPGA_CLOCKGEN_STATUS.c1_lockLost);
}

/*****************************************************************************
 * NAME:   getLatchedTickCount
 *
 * SYNOPSYS:
 *    static uint16 getLatchedTickCount(void)
 *
 * DESCRIPTION:
 *    Reads a latch clock rate counter from FPGA.
 *    The FPGA provides a 24-bit register.
 *    This is the number of ticks in 512*1024 27MHz clocks.
 *    Correct values are:
 *       SD (27 MHz) - 0x080000
 *       HD (59.94)  - 0x2bf4bf
 *       HD (60 Hz)  - 0x2c0000
 *       HD (50 Hz)  - 0x2c0000
 *    This function reads only the high 16 bits.
 *
 * PARAMETERS:
 *    none
 *
 * OUTPUTS:
 *    Returns the high 16 bits of the latched count.
 *
 * REVISION HISTORY:
 *    Glenn Greig (02 May 2008)
 *       Created.
 ****************************************************************************/
static uint16 getLatchedTickCount(uint8 *tickReg)
{
   uint8 regBytes[3];
   uint16 tickCount;
   uint16 lastPage = FPGA_PAGE_REG;
   FPGA_PAGE_REG = CLOCK_CTRL;
   memcpy(regBytes, tickReg, 3);
   tickCount = (((uint16) regBytes[2]) << 8) + regBytes[1];
   FPGA_PAGE_REG = lastPage;
   return tickCount;
}

/*****************************************************************************
 * NAME:   getCG0TickCount
 *
 * SYNOPSYS:
 *    uint16 getCG0TickCount(void)
 *
 * DESCRIPTION:
 *    Reads the CG0 clock rate from FPGA.
 *    See getLatchedTickCount for details.
 *
 * PARAMETERS:
 *    none
 *
 * OUTPUTS:
 *    Returns the high 16 bits of the latched count.
 *
 * REVISION HISTORY:
 *    Glenn Greig (31 July 2007)
 *       Created.
 *    Glenn Greig (02 May 2008)
 *       Refactored to use helper function.
 ****************************************************************************/
uint16 getCG0TickCount(void)
{
   return getLatchedTickCount(FPGA_CG0_TICK_REG);
}

/*****************************************************************************
 * NAME:   getV0TickCount
 *
 * SYNOPSYS:
 *    uint16 getV0TickCount(void)
 *
 * DESCRIPTION:
 *    Reads the V0 clock rate from FPGA.
 *    See getLatchedTickCount for details.
 *
 * PARAMETERS:
 *    none
 *
 * OUTPUTS:
 *    Returns the high 16 bits of the latched count.
 *
 * REVISION HISTORY:
 *    Glenn Greig (02 May 2008)
 *       Created.
 ****************************************************************************/
uint16 getV0TickCount(void)
{
   return getLatchedTickCount(FPGA_V0_TICK_REG);
}

/*****************************************************************************
 * NAME:   isSyncLost
 *
 * SYNOPSYS:
 *    boolean isSyncLost(uint8 chan)
 *
 * DESCRIPTION:
 *    Determines if the sync separator or clock gen 0 has reported loss of sync
 *    since the last reset.
 *
 * PARAMETERS:
 *    mask - which bits to check (FPGA_SS_SYNCLOST or FPGA_CG_SYNCLOST)
 *
 * OUTPUTS:
 *    Returns TRUE if sync has been lost, FALSE otherwise.
 *
 * REVISION HISTORY:
 *    Glenn Greig (27 March 2006)
 *       Created.
 ****************************************************************************/
boolean isSyncLost(uint8 mask)
{
   return ((FPGA_SYNCLOST_LATCH & mask) != 0);
}

/*****************************************************************************
 * NAME:   resetSyncLatch
 *
 * SYNOPSYS:
 *    void resetSyncLatch(void)
 *
 * DESCRIPTION:
 *    Resets the sync-lost latch register.
 *
 * PARAMETERS:
 *    mask - which latches to reset (FPGA_SS_SYNCLOST or FPGA_CG_SYNCLOST)
 *
 * OUTPUTS:
 *    void
 *
 * REVISION HISTORY:
 *    Glenn Greig (27 March 2006)
 *       Created.
 ****************************************************************************/
void resetSyncLatch(uint8 mask)
{
   FPGA_SYNCLOST_RESET |=  mask;
   FPGA_SYNCLOST_RESET &= ~mask;
}

/*****************************************************************************
 * NAME:   setVidoutBypass
 *
 * SYNOPSYS:
 *    void setVidoutBypass(uint8 select)
 *
 * DESCRIPTION:
 *    select bypass fpga videout out fifo option
 *
 * PARAMETERS:
 *    select - 00 - normal
 *             10 - bypass fifo, uses one clock phase
 *             11 - bypass fifo, uses alternate clock phase
 *
 * OUTPUTS:
 *    void
 *
 * REVISION HISTORY:
 *    Glenn Greig (27 March 2006)
 *       Created.
 ****************************************************************************/
void setVidoutBypass(uint8 select)
{
   FPGA_VIDOUT_SEL_REG.field.bypass = select;
}

/*****************************************************************************
 * NAME:   setVidoutTimingSource
 *
 * SYNOPSYS:
 *    void setVidoutTimingSource(uint8 select)
 *
 * DESCRIPTION:
 *    select bypass fpga videout out fifo option
 *
 * PARAMETERS:
 *    select - 00 - normal
 *             10 - bypass fifo, uses one clock phase
 *             11 - bypass fifo, uses alternate clock phase
 *
 * OUTPUTS:
 *    void
 *
 * REVISION HISTORY:
 *    Glenn Greig (27 March 2006)
 *       Created.
 ****************************************************************************/
void setVidoutTimingSource(uint8 select)
{
   FPGA_VIDOUT_SEL_REG.field.timingsource = select;
}

/*****************************************************************************
 * NAME:   setFpgaLeds
 *
 * SYNOPSYS:
 *    void setFpgaLeds(uint8 leds)
 *
 * DESCRIPTION:
 *    Turns the FPGA-controlled LEDs on or off.
 *    There are 4 leds mapped to the low 4 bits of this register.
 *    Set the bit to turn on the LED.
 *
 * PARAMETERS:
 *    leds - bitfield to write to the register
 *
 * OUTPUTS:
 *    None.
 *
 * REVISION HISTORY:
 *    Glenn Greig (31 Jan 2006)
 *       Created.
 ****************************************************************************/
void setFpgaLeds(uint8 leds)
{
   FPGA_LEDS_REG = (FPGA_LEDS_REG & 0xf0 ) | (leds & 0x0f);
}

/*****************************************************************************
 * NAME:   setDaughter
 *
 * SYNOPSYS:
 *    void setDaughter(uint8 reg)
 *
 * DESCRIPTION:
 *    Write the register value into the fpga controlling the daughter card
 *
 * PARAMETERS:
 *    reg - bitfield to write to the register
 *
 * OUTPUTS:
 *    None.
 *
 * REVISION HISTORY:
 *    Scot Browne (21 Apr 2006)
 *       Created.
 ****************************************************************************/
void setDaughter(DaughterReg reg)
{
   FPGA_DAUGHTER_REG = reg;
}

/*****************************************************************************
 * NAME:   getDaughter
 *
 * SYNOPSYS:
 *    uint8 getDaughter(void)
 *
 * DESCRIPTION:
 *    reads the register value from the fpga controlling the daughter card
 *
 * PARAMETERS:
 *
 * OUTPUTS:
 *    None.
 *
 * REVISION HISTORY:
 *    Scot Browne (21 Apr 2006)
 *       Created.
 ****************************************************************************/
DaughterReg getDaughter(void)
{
   return( FPGA_DAUGHTER_REG );
}

/*****************************************************************************
 * NAME:    writeFpgaReg8
 *
 * SYNOPSYS:
 *    void writeFpgaReg8 (uint16 page, uint8 *dest, uint8* source, uint8 count)
 *
 * DESCRIPTION:
 *    This function writes an array of bytes to the FPGA.
 *
 * PARAMETERS:
 *    page - which page to select
 *    dest - destination address
 *    source - source address
 *    count - number of bytes to copy
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Scot Browne (08 Mar 2005)
 *       Created.
 ****************************************************************************/
void writeFpgaReg8 (uint16 page, uint8 *dest, uint8* source, uint8 count)
{
   uint16 lastPage = FPGA_PAGE_REG;
   uint8  ix;

   // select the page
   if (page != 0)
      FPGA_PAGE_REG = page;

   // copy the bytes
   for (ix = 0; ix < count; ix++)
      dest[ix] = source[ix];

   FPGA_PAGE_REG = lastPage;
}

/*****************************************************************************
 * NAME:    cwriteFpgaReg8
 *
 * SYNOPSYS:
 *    void cwriteFpgaReg8 (uint16 page, uint8 *dest, uint8* source, uint8 count)
 *
 * DESCRIPTION:
 *    This function writes an array of const bytes to the FPGA.
 *
 * PARAMETERS:
 *    page - which page to select
 *    dest - destination address
 *    source - source address
 *    count - number of bytes to copy
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Scot Browne (08 Mar 2005)
 *       Created.
 ****************************************************************************/
void cwriteFpgaReg8(uint16 page, uint8 *dest, const uint8* source, uint8 count)
{
   uint16 lastPage = FPGA_PAGE_REG;
   uint8  ix;

   // select the page
   if (page != 0)
      FPGA_PAGE_REG = page;

   // copy the bytes
   for (ix = 0; ix < count; ix++)
      dest[ix] = source[ix];

   FPGA_PAGE_REG = lastPage;
}

/*****************************************************************************
 * NAME:    writeFpgaReg16
 *
 * SYNOPSYS:
 *    void writeFpgaReg16(uint16 page, uint8 *dest, uint8* source, uint8 count)
 *
 * DESCRIPTION:
 *    This function writes an array of uint16 to the FPGA.
 *
 * PARAMETERS:
 *    page - which page to select
 *    dest - destination address
 *    source - source address
 *    count - number of bytes to copy
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Scot Browne (08 Mar 2005)
 *       Created.
 ****************************************************************************/
void writeFpgaReg16(uint16 page, uint16 *dest, uint16* source, uint8 count)
{
   uint16 lastPage = FPGA_PAGE_REG;
   uint8  ix;

   // select the page
   if (page != 0)
      FPGA_PAGE_REG = page;

   // copy the bytes
   for (ix = 0; ix < count; ix++)
      dest[ix] = source[ix];

   FPGA_PAGE_REG = lastPage;
}

/*****************************************************************************
 * NAME:    cwriteFpgaReg16
 *
 * SYNOPSYS:
 *    void cwriteFpgaReg16(uint16 page, uint8 *dest, uint8* source, uint8 count)
 *
 * DESCRIPTION:
 *    This function writes an array of const uint16 to the FPGA.
 *
 * PARAMETERS:
 *    page - which page to select
 *    dest - destination address
 *    source - source address
 *    count - number of bytes to copy
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Scot Browne (08 Mar 2005)
 *       Created.
 ****************************************************************************/
void cwriteFpgaReg16(uint16 page, uint16 *dest, const uint16* source, uint8 count)
{
   uint16 lastPage = FPGA_PAGE_REG;
   uint8  ix;

   // select the page
   if (page != 0)
      FPGA_PAGE_REG = page;

   // copy the bytes
   for (ix = 0; ix < count; ix++)
      dest[ix] = source[ix];

   FPGA_PAGE_REG = lastPage;
}

/*****************************************************************************
 * NAME:      isVideoChannelLocked
 *
 * SYNOPSYS:
 *    boolean isVideoChannelLocked(videoChan chan)
 *
 * DESCRIPTION:
 *    checks fpga for status of video channel
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Scot Browne (14 Oct 2005)
 *       Created.
 ****************************************************************************/
boolean isVideoChannelLocked(videoChan chan)
{
   if (chan == vidch0)
      return FPGA_INT_SIGNAL.source.v0_locked;

   else if (chan == vidch1)
      return FPGA_INT_SIGNAL.source.v1_locked;

   else
      return FALSE;
}

/*****************************************************************************
 * NAME:   setVideoOutputStandard
 *
 * SYNOPSYS:
 *    void setVideoOutputStandard(uint8 standard)
 *
 * DESCRIPTION:
 *    sets the output video standard pin to HD or SD
 *
 * PARAMETERS:
 *    outputHD - TRUE if output is HD, FALSE if SD
 *
 * OUTPUTS:
 *    none
 *
 * REVISION HISTORY:
 *    Glenn Greig (31 Jan 2006)
 *       Created.
 ****************************************************************************/
void setVideoOutputStandard(boolean outputHD)
{
   FPGA_CLOCKMUX_REG.c0isHD = outputHD;
   FPGA_STANDARD_REG.outputSD = !outputHD;
}


/*****************************************************************************
 * NAME:   readFpgaInterruptFlags
 *
 * SYNOPSYS:
 *    s_interrupt readFpgaInterruptFlags(void)
 *
 * DESCRIPTION:
 *    This function reads the interrupt flag reg to find the interrupt source.
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Glenn Greig (31 Jan 2006)
 *       Created.
 ****************************************************************************/
s_interrupt readFpgaInterruptFlags(void)
{
   return FPGA_INT_FLAGS;
}

/*****************************************************************************
 * NAME:   readFpgaEnableInterrupt
 *
 * SYNOPSYS:
 *    s_interrupt readFpgaEnableInterrupt(void)
 *
 * DESCRIPTION:
 *    This function enables the interrupt flag reg to find the interrupt source.
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Scot Browne (10 Jul 2006)
 *       Created.
 ****************************************************************************/
s_interrupt readFpgaEnableInterrupt(void)
{
   return FPGA_INT_ENABLE;
}

/*****************************************************************************
 * NAME:   enableFpgaInterrupt
 *
 * SYNOPSYS:
 *    void enableFpgaInterrupt(s_interrupt reg)
 *
 * DESCRIPTION:
 *    This function enables only the asserted reg flags for fpga interrupt
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Scot Browne (10 Jul 2006)
 *       Created.
 ****************************************************************************/
void enableFpgaInterrupt(s_interrupt reg)
{
    FPGA_INT_ENABLE.value  |= reg.value;
}

/*****************************************************************************
 * NAME:   enableFpgaInterrupt
 *
 * SYNOPSYS:
 *    void enableFpgaInterrupt(s_interrupt reg)
 *
 * DESCRIPTION:
 *    This function disables only the asserted reg flags for fpga interrupt.
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Scot Browne (10 Jul 2006)
 *       Created.
 ****************************************************************************/
void disableFpgaInterrupt(s_interrupt reg)
{
    FPGA_INT_ENABLE.value  &= ~reg.value;
}

/*****************************************************************************
 * NAME:   readFpgaInterrupttype
 *
 * SYNOPSYS:
 *    s_interrupt readFpgaInterruptType(void)
 *
 * DESCRIPTION:
 *    This function enables the interrupt flag reg to find the interrupt source.
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Scot Browne (10 Jul 2006)
 *       Created.
 ****************************************************************************/
s_interrupt readFpgaInterruptType(void)
{
   return FPGA_INT_TYPE_EDGE;
}

/*****************************************************************************
 * NAME:   readFpgaInterruptLevel
 *
 * SYNOPSYS:
 *    s_interrupt readFpgaInterruptLevel(void)
 *
 * DESCRIPTION:
 *    This function enables the interrupt flag reg to find the interrupt source.
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Scot Browne (10 Jul 2006)
 *       Created.
 ****************************************************************************/
s_interrupt readFpgaInterruptLevel(void)
{
   return FPGA_INT_TYPE_LEVEL;
}

/*****************************************************************************
 * NAME:   setFpgaInterruptType
 *
 * SYNOPSYS:
 *    void setFpgaInterruptType(s_interrupt reg)
 *
 * DESCRIPTION:
 *    This function enables the edge type of interrupt flag reg to find the interrupt source.
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Scot Browne (10 Jul 2006)
 *       Created.
 ****************************************************************************/
void setFpgaInterruptType(s_interrupt reg)
{
    FPGA_INT_TYPE_EDGE = reg;
}

/*****************************************************************************
 * NAME:   setFpgaInterruptLevel
 *
 * SYNOPSYS:
 *    void setFpgaInterruptLevel(s_interrupt reg)
 *
 * DESCRIPTION:
 *    This function enables the level of interrupt flag reg to find the interrupt source.
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Scot Browne (10 Jul 2006)
 *       Created.
 ****************************************************************************/
void setFpgaInterruptLevel(s_interrupt reg)
{
    FPGA_INT_TYPE_LEVEL = reg;
}
/*****************************************************************************
 * NAME:   readFpgaInterruptSignal
 *
 * SYNOPSYS:
 *    s_interrupt readFpgaInterruptSignal(void )
 *
 * DESCRIPTION:
 *    This function queries the interrupt (volatile) signal status of the interrupt source.
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Scot Browne (10 Jul 2006)
 *       Created.
 ****************************************************************************/
s_interrupt readFpgaInterruptSignal(void )
{
    return FPGA_INT_SIGNAL;
}

/*****************************************************************************
 * NAME:   ackFpgaInterrupt
 *
 * SYNOPSYS:
 *    void ackFpgaInterrupt(s_interrupt flags)
 *
 * DESCRIPTION:
 *    This function writes the interrupt flag reg.
 *    This acknowledges and cancels all interrupts for which the flag is set.
 *
 * PARAMETERS:
 *    flags - bitfield indicating which interrupts are to be acknowledged.
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Glenn Greig (31 Jan 2006)
 *       Created.
 ****************************************************************************/
void ackFpgaInterrupt(s_interrupt flags)
{
   FPGA_INT_FLAGS = flags;
}

/*****************************************************************************
 * NAME:   writeProcAmp1
 *
 * SYNOPSYS:
 *    void writeProcAmp1(uint16 lumaGain, uint16 cbGain,
 *                      uint16 crGain, uint16 lumaOff)
 *
 * DESCRIPTION:
 *    This function sets proc amp luma and chroma registers.
 *    Gain values range from 0 (zero gain) to 0xfff (200% gain).
 *
 * PARAMETERS:
 *    lumaGain - luma gain (0 to 0xfff)
 *    cbGain   - Cb (blue) gain (0 to 0xfff)
 *    crGain   - Cr (red) gain (0 to 0xfff)
 *    lumaOff  - offset added on after scaling (in half units)
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Glenn Greig (31 Jan 2006)
 *       Created.
 ****************************************************************************/
void writeProcAmp1(uint16 lumaGain, uint16 cbGain, uint16 crGain, uint16 lumaOff)
{
   uint16 lastPage = FPGA_PAGE_REG;

   if (lumaGain > GAINREGMAX)
      lumaGain = GAINREGMAX;
   if (cbGain > GAINREGMAX)
      cbGain = GAINREGMAX;
   if (crGain > GAINREGMAX)
      crGain = GAINREGMAX;
   if (lumaOff > GAINREGMAX)
      lumaOff = GAINREGMAX;

   FPGA_PAGE_REG      = PROC_AMP1;
   PROCAMP_LUMAGAIN   = lumaGain;
   PROCAMP_CB_GAIN    = cbGain;
   PROCAMP_CR_GAIN    = crGain;
   PROCAMP_LUMAOFFSET = lumaOff;

   FPGA_PAGE_REG = lastPage;
}

/*****************************************************************************
 * NAME:   initProcAmp1(void)
 *
 * SYNOPSYS:
 *    void initProcAmp1(void)
 *
 * DESCRIPTION:
 *    Initialize the proc amp to unity gain and offset.
 *
 * PARAMETERS:
 *    none
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Glenn Greig (31 Jan 2006)
 *       Created.
 ****************************************************************************/
void initProcAmp1(void)
{
   writeProcAmp1(0x800, 0x800, 0x800, 0x80);
}

/*****************************************************************************
 * NAME:   setFpgaHAncPass
 *
 * SYNOPSYS:
 *    void setFpgaHAncPass(boolean pass)
 *
 * DESCRIPTION:
 *    This function program the ancillary data blanking registers in the FPGA.
 *
 * PARAMETERS:
 *    pass - true enables passing of ancillary h data
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Scot Browne (04 Oct 2005)
 *       Created.
 ****************************************************************************/
void setFpgaHAncPass(boolean pass)
{
   uint16 lastPage = FPGA_PAGE_REG;
   FPGA_PAGE_REG = PROC_AMP1;
   PROCAMP_BLANKING.hblank = !pass;
   FPGA_PAGE_REG = lastPage;
}

/*****************************************************************************
 * NAME:   setFpgaVAncPass
 *
 * SYNOPSYS:
 *    void setFpgaVAncPass(boolean pass)
 *
 * DESCRIPTION:
 *    This function program the ancillary data blanking registers in the FPGA.
 *
 * PARAMETERS:
 *    pass - true enables passing of ancillary v data
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Scot Browne (04 Oct 2005)
 *       Created.
 ****************************************************************************/
void setFpgaVAncPass(boolean pass)
{
   uint16 lastPage = FPGA_PAGE_REG;
   FPGA_PAGE_REG = PROC_AMP1;
   PROCAMP_BLANKING.vblank = !pass;
   FPGA_PAGE_REG = lastPage;
}


/*****************************************************************************
 * NAME:   initOsdStateMachine(OsdState *state)
 *
 * SYNOPSYS:
 *    void initOsdStateMachine(OsdState *state)
 *
 * DESCRIPTION:
 *    This function initializes the OSD state machine.
 *
 * PARAMETERS:
 *    state - values to write to the OSD_SM page
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Glenn Greig (31 Jan 2006)
 *       Created.
 ****************************************************************************/
void initOsdStateMachine(OsdState *state)
{
   if (state != NULL)
   {
      cwriteFpgaReg16(OSD_SM, OSD_SM_BASE, (const uint16*)state,
                      sizeof(OsdState)/sizeof(uint16));
   }
}

/*****************************************************************************
 * NAME:   setOsdDisplayHeight
 *
 * SYNOPSYS:
 *    void setOsdDisplayHeight(uint16 vstart, uint16 vstop, uint16 voffset)
 *
 * DESCRIPTION:
 *    This function sets the horizontal OSD display location in pixels.
 *
 * PARAMETERS:
 *     vstart - first line of display
 *     vheight - height of display
 *     voffset - vertical offset from field 0 to field 1
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Glenn Greig (31 Jan 2006)
 *       Created.
 ****************************************************************************/
void setOsdDisplayHeight(uint16 vstart, uint16 vheight, uint16 voffset)
{
   uint16 lastPage = FPGA_PAGE_REG;
   FPGA_PAGE_REG = OSD_SM;
   OSD_VSTART0 = vstart;
   OSD_VSTOP0  = OSD_VSTART0 + vheight;
   OSD_VSTART1 = vstart + voffset;
   OSD_VSTOP1  = OSD_VSTART1 + vheight;
   FPGA_PAGE_REG = lastPage;
}

/*****************************************************************************
 * NAME:   setOsdDisplayWidth
 *
 * SYNOPSYS:
 *    void setOsdDisplayWidth(uint16 hstart, uint16 hstop)
 *
 * DESCRIPTION:
 *    This function sets the horizontal OSD display location in pixels.
 *
 * PARAMETERS:
 *    hstart - first pixel (left boundary)
 *    hstop  - last pixel (right boundary)
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Glenn Greig (31 Jan 2006)
 *       Created.
 ****************************************************************************/
void setOsdDisplayWidth(uint16 hstart, uint16 hstop)
{
   uint16 lastPage = FPGA_PAGE_REG;
   FPGA_PAGE_REG = OSD_SM;
   OSD_HSTART = hstart;
   OSD_HSTOP  = hstop;
   FPGA_PAGE_REG = lastPage;
}

/*****************************************************************************
 * NAME:   setOsdForegroundColor
 *
 * SYNOPSYS:
 *    void setOsdForegroundColor(uint8 attr, OsdColor *color)
 *
 * DESCRIPTION:
 *    This function sets the OSD foreground color
 *    associated with the specified attribute.
 *
 * PARAMETERS:
 *    attr - which color is being defined
 *    color - structure holding the luma & chroma values
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Glenn Greig (31 Jan 2006)
 *       Created.
 ****************************************************************************/
void setOsdForegroundColor(uint8 attr, OsdColor *color)
{
   if (attr < OSD_MAX_COLOUR && color != NULL)
   {
      cwriteFpgaReg16(OSD_VIDEO_DATA,
                      &OSD_FOREGROUND[attr * OSD_COLOUR_SIZE],
                      (const uint16*) color,
                      OSD_COLOUR_SIZE);
   }
}

/*****************************************************************************
 * NAME:   setOsdBackgroundColor
 *
 * SYNOPSYS:
 *    void setOsdBackgroundColor(uint8 attr, OsdColor *color)
 *
 * DESCRIPTION:
 *    This function sets the OSD background color
 *    associated with the specified attribute.
 *
 * PARAMETERS:
 *    attr - which color is being defined
 *    color - structure holding the luma & chroma values
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Glenn Greig (31 Jan 2006)
 *       Created.
 ****************************************************************************/
void setOsdBackgroundColor(uint8 attr, OsdColor *color)
{
   if (attr < OSD_MAX_COLOUR && color != NULL)
   {
      cwriteFpgaReg16(OSD_VIDEO_DATA,
                      &OSD_BACKGROUND[attr * OSD_COLOUR_SIZE],
                      (const uint16*) color,
                      OSD_COLOUR_SIZE);
   }
}

/*****************************************************************************
 * NAME:   setOsdFontHeight
 *
 * SYNOPSYS:
 *    void setOsdFontHeight(uint16 vsize, uint16 vfrac)
 *
 * DESCRIPTION:
 *    This function sets the OSD font height.
 *
 * PARAMETERS:
 *    vsize - vertical size
 *    vfrac - fractional size
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Glenn Greig (31 Jan 2006)
 *       Created.
 ****************************************************************************/
void setOsdFontHeight(uint16 vsize, uint16 vfrac)
{
   uint16 lastPage = FPGA_PAGE_REG;
   FPGA_PAGE_REG = OSD_SM;
   OSD_VSIZE = vsize;
   OSD_VFRAC = vfrac;
   FPGA_PAGE_REG = lastPage;
}

/*****************************************************************************
 * NAME:   setOsdFontWidth
 *
 * SYNOPSYS:
 *    void setOsdFontWidth(uint16 hsize, uint16 hfrac)
 *
 * DESCRIPTION:
 *    This function sets the OSD font width.
 *
 * PARAMETERS:
 *    hsize - horizontal size
 *    hfrac - fractional size
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Glenn Greig (31 Jan 2006)
 *       Created.
 ****************************************************************************/
void setOsdFontWidth(uint16 hsize, uint16 hfrac)
{
   uint16 lastPage = FPGA_PAGE_REG;
   FPGA_PAGE_REG = OSD_SM;
   OSD_HSIZE = hsize;
   OSD_HFRAC = hfrac;
   FPGA_PAGE_REG = lastPage;
}

/*****************************************************************************
 * NAME:       fillFpgaDisplay
 *
 * SYNOPSYS:
 *    void fillFpga (uint8 x, uint8 y, uint8 attr, uint8 len, uint8 value)
 *
 * DESCRIPTION:
 *    This function will fill fpga onscreen diplay character ram with a filler
 *    using proper attribute and for the len of characters
 *
 * PARAMETERS:
 *    x - which page to write
 *    y - offset from start of page
 *    attr - display attribute for each character
 *    len - number of characters to write
 *    value - fill value (typically 0x20 = ascii blank)
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Scot Browne (08 Mar 2005)
 *       Created.
 ****************************************************************************/
void fillFpgaDisplay(uint8 x, uint8 y, uint8 attr, uint8 len, uint8 value)
{
   uint8      ix;
   uint16     lastPage = FPGA_PAGE_REG;
   s_display  disp;
   s_display  *dest = (s_display *) DISPLAY_RAM_BASE + y;

   // each display char has an attribute and value
   disp.attr = attr;
   disp.ch   = value;

   // select the correct display page
   // is this correct? or should it be (x + 31) % 32 ???
   FPGA_PAGE_REG = OSD_DISPLAY_RAM + (((x + 1) % 32) << 8);

   // copy into the display ram
   for (ix = 0; ix < len; ix++)
   {
      dest[ix] = disp;
   }

   // restore the page register
   FPGA_PAGE_REG = lastPage;
}

/*****************************************************************************
 * NAME:   writeFpgaDisplay
 *
 * SYNOPSYS:
 *    void writeFpgaDisplay(uint8 x, uint8 y, uint8 attr, uint8 len, uint8 *string)
 *
 * DESCRIPTION:
 *    This function will write a string to the FPGA display RAM.
 *
 * PARAMETERS:
 *    x - which page to write
 *    y - offset from start of page
 *    attr - display attribute for each character
 *    len - number of characters to write
 *    string - character values to write
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Scot Browne (08 Mar 2005)
 *       Created.
 ****************************************************************************/
void writeFpgaDisplay(uint8 x, uint8 y, uint8 attr, uint8 len, uint8 *string)
{
   uint8      ix;
   uint16     lastPage = FPGA_PAGE_REG;
   s_display  disp;
   s_display  *dest = (s_display *) DISPLAY_RAM_BASE + y;

   // set up a temp variable holding the attribute
   disp.attr = attr;

   // select the correct display page
   // is this correct? or should it be (x + 31) % 32 ???
   FPGA_PAGE_REG = OSD_DISPLAY_RAM + (((x + 1) % 32) << 8);

   // copy each byte to disp (which has correct attribute), then to display ram
   for (ix = 0; ix < len; ix++)
   {
      disp.ch = string[ix];
      dest[ix] = disp;
   }

   // restore the page register
   FPGA_PAGE_REG = lastPage;
}

/*****************************************************************************
 * NAME:   cwriteFpgaDisplay
 *
 * SYNOPSYS:
 *    void cwriteFpgaDisplay(uint8 x, uint8 y, uint8 attr, uint8 len, const uint8 *string)
 *
 * DESCRIPTION:
 *    This function will write a const string to the FPGA display RAM.
 *
 * PARAMETERS:
 *    x - which page to write
 *    y - offset from start of page
 *    attr - display attribute for each character
 *    len - number of characters to write
 *    string - character values to write
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Scot Browne (08 Mar 2005)
 *       Created.
 ****************************************************************************/
void cwriteFpgaDisplay(uint8 x, uint8 y, uint8 attr, uint8 len, const uint8 *string)
{
   uint8      ix;
   uint16     lastPage = FPGA_PAGE_REG;
   s_display  disp;
   s_display  *dest = (s_display *) DISPLAY_RAM_BASE + y;

   // set up a temp variable holding the attribute
   disp.attr = attr;

   // select the correct display page
   FPGA_PAGE_REG = OSD_DISPLAY_RAM + (((x + 1) % 32) << 8);

   // copy each byte to disp (which has correct attribute), then to display ram
   for (ix = 0; ix < len; ix++)
   {
      disp.ch = string[ix];
      dest[ix] = disp;
   }

   // restore the page register
   FPGA_PAGE_REG = lastPage;
}

/*****************************************************************************
 * NAME:       setOSDVisible
 *
 * SYNOPSYS:
 *    void setOSDVisible ( uint8 visible )
 *
 * DESCRIPTION:
 *    This function turns on/off the OSD (visibility on the monitor)
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Scot Browne (15 Mar 2005)
 *       Created.
 ****************************************************************************/
void setOSDVisible (boolean visible)
{
   FPGA_OSD_REG.osdenable = visible;
}

/*****************************************************************************
 * NAME:       isOSDVisible
 *
 * SYNOPSYS:
 *    boolean isOSDVisible(void)
 *
 * DESCRIPTION:
 *    This function returns TRUE if the osd is enabled, false otherwise
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Scot Browne (03 Oct 2005)
 *       Created.
 ****************************************************************************/
boolean isOSDVisible(void)
{
   return FPGA_OSD_REG.osdenable;
}

/*****************************************************************************
 * NAME:       setDRAMSize
 *
 * SYNOPSYS:
 *    void setDRAMSize (void)
 *
 * DESCRIPTION:
 *    This function sets true to expanding fpga dram memory for issue 5 cards or greater
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Scot Browne (12 Mar 2007)
 *       Created.
 ****************************************************************************/
void setDRAMSize (void)
{
   FPGA_OSD_REG.dramsize = TRUE;
}


/*****************************************************************************
 * NAME:       readFlatOutputStatus
 *
 * SYNOPSYS:
 *    boolean readFlatOutputStatus ( void )
 *
 * DESCRIPTION:
 *    This function returns true if flat output has been invoked and is now active
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Scot Browne (4 Dec 2006)
 *       Created.
 ****************************************************************************/
boolean readFlatOutputStatus ( void )
{
   return FPGA_FLATCTRL_REG.output;
}

/*****************************************************************************
 * NAME:       setFlatOutputStatus
 *
 * SYNOPSYS:
 *    void setFlatOutputStatus(boolean isActive)
 *
 * DESCRIPTION:
 *    This function turns the FPGA flat output on or off
 *
 * PARAMETERS:
 *    isActive = TRUE to display the flat color, FALSE to disable
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Scot Browne (4 Dec 2006)
 *       Created.
 *    Glenn Greig (05 Oct 2007)
 *       Modified to allow you to turn on or off.
 ****************************************************************************/
void setFlatOutputStatus(boolean isActive)
{
   FPGA_FLATCTRL_REG.output = isActive;
}

/*****************************************************************************
 * NAME:       enableAutoFlat
 *
 * SYNOPSYS:
 *    void enableAutoFlat (boolean enabled)
 *
 * DESCRIPTION:
 *    This function turns automatic flat color insertion on or off
 *
 * PARAMETERS:
 *    boolean enable - TRUE to enable automatic flat insertion
 *                     FALSE to disable
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Scot Browne (4 Dec 2006)
 *       Created.
 ****************************************************************************/
void enableAutoFlat(boolean enable)
{
   FPGA_FLATCTRL_REG.enable = enable;
}

/*****************************************************************************
 * NAME:       setFlatOutputColour
 *
 * SYNOPSYS:
 *    void setFlatOutputColour ( FlatPattern *pattern )
 *
 * DESCRIPTION:
 *    This function outputs straight black when flat is enabled
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Scot Browne (4 Dec 2006)
 *       Created.
 ****************************************************************************/
void setFlatOutputColour ( FlatPattern *pattern )
{
   FPGA_FLATCB_REG = pattern->Cb;
   FPGA_FLATY1_REG = pattern->Y1;
   FPGA_FLATCR_REG = pattern->Cr;
   FPGA_FLATY2_REG = pattern->Y2;
}

/*****************************************************************************
 * NAME:       enableFlatOutputMonitor
 *
 * SYNOPSYS:
 *    void enableFlatOutputMonitor ( void )
 *
 * DESCRIPTION:
 *    This function enables the flat output on the monitor path
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Scot Browne (11 Jan 2007)
 *       Created.
 ****************************************************************************/
void enableFlatOutputMonitor ( void)
{
   FPGA_FLATCTRL_REG.monitor = TRUE;
}

/*****************************************************************************
 * NAME:       disableFlatOutputMonitor
 *
 * SYNOPSYS:
 *    void disableFlatOutputMonitor ( void )
 *
 * DESCRIPTION:
 *    This function disables the flat output on the monitor path
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Scot Browne (11 Jan 2007)
 *       Created.
 ****************************************************************************/
void disableFlatOutputMonitor ( void)
{
   FPGA_FLATCTRL_REG.monitor = FALSE;
}

/*****************************************************************************
 * NAME:       setFlatOutputColourMonitor
 *
 * SYNOPSYS:
 *    void setFlatOutputColourMonitor ( FlatPattern *pattern )
 *
 * DESCRIPTION:
 *    This function outputs straight black when flat is enabled
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Scot Browne (11 Jan 2007)
 *       Created.
 ****************************************************************************/
void setFlatOutputColourMonitor ( FlatPattern *pattern )
{
   FPGA_MON_FLATCB_REG = pattern->Cb;
   FPGA_MON_FLATY1_REG = pattern->Y1;
   FPGA_MON_FLATCR_REG = pattern->Cr;
   FPGA_MON_FLATY2_REG = pattern->Y2;
}

/*****************************************************************************
 * NAME:       resetOsd
 *
 * SYNOPSYS:
 *    void resetOsd (void)
 *
 * DESCRIPTION:
 *    resets state machine for onscreen display performed by FPGA
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Scot Browne (14 Oct 2005)
 *       Created.
 ****************************************************************************/
void resetOsd(void)
{
   FPGA_RESET_REG.field.monitor = TRUE;
   FPGA_RESET_REG.field.monitor = FALSE;
}

/*****************************************************************************
 * NAME:   configureTrs
 *
 * SYNOPSYS:
 *    void configureTrs(uint8 trsix, TrsSettings *settings)
 *
 * DESCRIPTION:
 *    This function will configure the specified TRS inserter using the
 *    values provided.
 *
 * PARAMETERS:
 *    trsix - index of the TRS to configure (< TRS_COUNT)
 *    settings - structure holding the TRS settings
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Glenn Greig (01 Dec 2005)
 *       Created.
 ****************************************************************************/
void configureTrs(uint8 trsix, TrsSettings *settings)
{
   if (settings != NULL && trsix < TRS_COUNT)
   {
      uint16 lastPage = FPGA_PAGE_REG;
      TrsRegister *trs = &trsReg[trsix];
      const TrsList* trsv = settings->trsvert;
      uint16* vptr = TRS_VTIMING;
      uint8 vcount = settings->vcount;
      uint8 ix;

      // select the page
      FPGA_PAGE_REG = trs->page;

      // set the vertical sync offset
      if (trs->syncReg != 0)
         *(trs->syncReg) = settings->vsync | TRS_VSYNC;

      // write the horizontal TRS info
      // scale properly for 10 and 20 bit inserters
      TRS_HEAV_REG.location = settings->heav * trs->scale;
      TRS_HEAV_REG.control  = settings->heav >> 12;
      TRS_HSAV_REG.location = settings->hsav * trs->scale;
      TRS_HSAV_REG.control  = settings->hsav >> 12;

      // copy the parameters from the table
      if (vcount > TRS_VTIMING_MAX)
         vcount = TRS_VTIMING_MAX;

      for (ix = 0; ix < vcount; ix++)
         vptr[ix] = trsv->array[ix];

      // zero any unused parameters
      for (; ix < TRS_VTIMING_MAX; ix++)
         vptr[ix] = 0;

      FPGA_PAGE_REG = lastPage;
   }
}


/*****************************************************************************
 * NAME:   getTrsBlanks
 *
 * SYNOPSYS:
 *    void getTrsBlanks(uint8 trsix, TrsVerticals *blanks)
 *
 * DESCRIPTION:
 *    This function will retrieve  the specified TRS blanks line parameters for
 *    the designated trs block   values provided but only programing those where the field has been requested
 *
 * PARAMETERS:
 *    trsix - index of the TRS to configure (< TRS_COUNT)
 *    actove - structure to hold the retrieved TRS settings
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Scot Browne (06 Nov 2006)
 *       Created.
 ****************************************************************************/
void getTrsBlanks(uint8 trsix, TrsBlanks *blanks)
{
   if (blanks != NULL && trsix < TRS_COUNT )
   {
        uint16 lastPage = FPGA_PAGE_REG;
        TrsRegister *trs = &trsReg[trsix];

        // select the page
        FPGA_PAGE_REG = trs->page;

        blanks->setB1 = TRS_SET_B1;
        blanks->clearB1 = TRS_CLEAR_B1;
        blanks->setB2 = TRS_SET_B2;
        blanks->clearB2 = TRS_CLEAR_B2;
        blanks->setB3 = TRS_SET_B3;

        FPGA_PAGE_REG = lastPage;
   }
}

/*****************************************************************************
 * NAME:   configureTrsBlanks
 *
 * SYNOPSYS:
 *    void configureTrsBlanks(uint8 trsix, TrsBlanks *blanks)
 *
 * DESCRIPTION:
 *    This function will configure the specified TRS blank line parameters for
 *    the designated trs block   values provided but only programing those where the field has been requested
 *
 * PARAMETERS:
 *    trsix - index of the TRS to configure (< TRS_COUNT)
 *    actove - structure holding the TRS settings
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Scot Browne (06 Nov 2006)
 *       Created.
 ****************************************************************************/
void configureTrsBlanks(uint8 trsix, TrsBlanks *blanks)
{
   if (blanks != NULL && trsix < TRS_COUNT )
   {
        uint16 lastPage = FPGA_PAGE_REG;
        TrsRegister *trs = &trsReg[trsix];

        // select the page
        FPGA_PAGE_REG = trs->page;

        TRS_SET_B1 = blanks->setB1;
        TRS_CLEAR_B1 = blanks->clearB1;
        TRS_SET_B2 = blanks->setB2;
        TRS_CLEAR_B2 = blanks->clearB2;
        TRS_SET_B3 = blanks->setB3;

        FPGA_PAGE_REG = lastPage;
   }
}

/*****************************************************************************
 * NAME:   getTrsActives
 *
 * SYNOPSYS:
 *    void getTrsActives(uint8 trsix, TrsActives *actives)
 *
 * DESCRIPTION:
 *    This function will retrieve  the specified TRS actives line parameters for
 *    the designated trs block   values provided but only programing those where the field has been requested
 *
 * PARAMETERS:
 *    trsix - index of the TRS to configure (< TRS_COUNT)
 *    actove - structure to hold the retrieved TRS settings
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Scot Browne (06 Nov 2006)
 *       Created.
 ****************************************************************************/
void getTrsActives(uint8 trsix, TrsActives*actives)
{
   if (actives != NULL && trsix < TRS_COUNT )
   {
        uint16 lastPage = FPGA_PAGE_REG;
        TrsRegister *trs = &trsReg[trsix];

        // select the page
        FPGA_PAGE_REG = trs->page;

        actives->clearA1 = TRS_CLEAR_A1;
        actives->setA1 = TRS_SET_A1;
        actives->clearA2 = TRS_CLEAR_A2;
        actives->setA2 = TRS_SET_A2;
        actives->clearA3 = TRS_CLEAR_A3;

        FPGA_PAGE_REG = lastPage;
   }
}

/*****************************************************************************
 * NAME:   configureTrsActives
 *
 * SYNOPSYS:
 *    void configureTrsActives(uint8 trsix, TrsActives *actives)
 *
 * DESCRIPTION:
 *    This function will configure the specified TRS blank line parameters for
 *    the designated trs block   values provided but only programing those where the field has been requested
 *
 * PARAMETERS:
 *    trsix - index of the TRS to configure (< TRS_COUNT)
 *    actove - structure holding the TRS settings
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Scot Browne (06 Nov 2006)
 *       Created.
 ****************************************************************************/
void configureTrsActives(uint8 trsix, TrsActives *actives)
{
   if (actives != NULL && trsix < TRS_COUNT )
   {
        uint16 lastPage = FPGA_PAGE_REG;
        TrsRegister *trs = &trsReg[trsix];

        // select the page
        FPGA_PAGE_REG = trs->page;

        TRS_CLEAR_A1 = actives->clearA1;
        TRS_SET_A1 = actives->setA1;
        TRS_CLEAR_A2 = actives->clearA2;
        TRS_SET_A2 = actives->setA2;
        TRS_CLEAR_A3 = actives->clearA3;

        FPGA_PAGE_REG = lastPage;
   }
}

/*****************************************************************************
 * NAME:   configureTrsVerticals
 *
 * SYNOPSYS:
 *    void configureTrsVerticals(uint8 trsix, TrsVerticals *verticals)
 *
 * DESCRIPTION:
 *    This function will configure the specified TRS verticals line parameters for
 *    the designated trs block   values provided but only programing those where the field has been requested
 *
 * PARAMETERS:
 *    trsix - index of the TRS to configure (< TRS_COUNT)
 *    actove - structure holding the TRS settings
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Scot Browne (06 Nov 2006)
 *       Created.
 ****************************************************************************/
void configureTrsVerticals(uint8 trsix, TrsVerticals *verticals)
{
   if (verticals != NULL && trsix < TRS_COUNT )
   {
        uint16 lastPage = FPGA_PAGE_REG;
        TrsRegister *trs = &trsReg[trsix];

        // select the page
        FPGA_PAGE_REG = trs->page;

        TRS_SET_V1 = verticals->setV1;
        TRS_CLEAR_V1 = verticals->clearV1;
        TRS_SET_V2 = verticals->setV2;
        TRS_CLEAR_V2 = verticals->clearV2;
        TRS_SET_V3 = verticals->setV3;

        FPGA_PAGE_REG = lastPage;
   }
}

/*****************************************************************************
 * NAME:   getTrsVerticals
 *
 * SYNOPSYS:
 *    void getTrsVerticals(uint8 trsix, TrsVerticals *verticals)
 *
 * DESCRIPTION:
 *    This function will retrieve  the specified TRS verticals line parameters for
 *    the designated trs block   values provided but only programing those where the field has been requested
 *
 * PARAMETERS:
 *    trsix - index of the TRS to configure (< TRS_COUNT)
 *    actove - structure to hold the retrieved TRS settings
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Scot Browne (06 Nov 2006)
 *       Created.
 ****************************************************************************/
void getTrsVerticals(uint8 trsix, TrsVerticals *verticals)
{
   if (verticals != NULL && trsix < TRS_COUNT )
   {
        uint16 lastPage = FPGA_PAGE_REG;
        TrsRegister *trs = &trsReg[trsix];

        // select the page
        FPGA_PAGE_REG = trs->page;

        verticals->setV1 = TRS_SET_V1;
        verticals->clearV1 = TRS_CLEAR_V1;
        verticals->setV2 = TRS_SET_V2;
        verticals->clearV2 = TRS_CLEAR_V2;
        verticals->setV3 = TRS_SET_V3;

        FPGA_PAGE_REG = lastPage;
   }
}

/*****************************************************************************
 * NAME:   enableCaptureLine
 *
 * SYNOPSYS:
 *    void enableCaptureLine(uint16 linenum )
 *
 * DESCRIPTION:
 *    start the capture of an input line into the capture buffer (used in test pattern generation)
 *
 * PARAMETERS:
 *
 * OUTPUTS:
 *
 * REVISION HISTORY:
 *    Scot Browne (12 Dec 2006)
 *       Created.
 ****************************************************************************/
void enableCaptureLine(uint16 linenum )
{
    FPGA_CAPTURELINE_REG.linenum = linenum;
    FPGA_CAPTURELINE_REG.enable  = TRUE;
}

/*****************************************************************************
 * NAME:   disableCaptureLine
 *
 * SYNOPSYS:
 *    void disableCaptureLine(void )
 *
 * DESCRIPTION:
 *    stop the capture of an input line into the capture buffer (used in test pattern generation)
 *
 * PARAMETERS:
 *
 * OUTPUTS:
 *
 * REVISION HISTORY:
 *    Scot Browne (12 Dec 2006)
 *       Created.
 ****************************************************************************/
void disableCaptureLine(void )
{
    FPGA_CAPTURELINE_REG.enable = FALSE;
}

/*****************************************************************************
 * NAME:   enableTestPattern
 *
 * SYNOPSYS:
 *    void enableTestPattern(uint8 tpindex )
 *
 * DESCRIPTION:
 *    start the output of a test pattern
 *
 * PARAMETERS:
 *
 * OUTPUTS:
 *
 * REVISION HISTORY:
 *    Scot Browne (12 Dec 2006)
 *       Created.
 ****************************************************************************/
void enableTestPattern(uint8 tpindex )
{
    uint16 lastPage = FPGA_PAGE_REG;
    TPRegister *reg = &tpReg[tpindex];

    FPGA_PAGE_REG = reg->ctrlPage;
    TPCTRL.value = 0;
    TPCTRL.field.statemachine = TRUE;  // enable test pat gen state machine
    TPCTRL.field.display      = TRUE;  // enable test pat gen display
    TPCTRL.field.repeat       = TRUE;  // repeat pattern each frame

    FPGA_PAGE_REG = lastPage;
}

/*****************************************************************************
 * NAME:   enableTestPattern
 *
 * SYNOPSYS:
 *    void disableTestPattern(uint8 tpindex )
 *
 * DESCRIPTION:
 *    start the output of a test pattern
 *
 * PARAMETERS:
 *
 * OUTPUTS:
 *
 * REVISION HISTORY:
 *    Scot Browne (12 Dec 2006)
 *       Created.
 ****************************************************************************/
void disableTestPattern(uint8 tpindex )
{
    uint16 lastPage = FPGA_PAGE_REG;
    TPRegister *reg = &tpReg[tpindex];

    FPGA_PAGE_REG = reg->ctrlPage;
    TPCTRL.value = 0;
    TPCTRL.field.statemachine = FALSE;  // enable test pat gen state machine
    TPCTRL.field.display      = FALSE;  // enable test pat gen display
    TPCTRL.field.repeat       = FALSE;  // repeat pattern each frame

    FPGA_PAGE_REG = lastPage;
}

/*****************************************************************************
 * NAME:   grabPixelPair
 *
 * SYNOPSYS:
 *    void grabPixelPair( uint16 index, uint16 *values )

 *
 * DESCRIPTION:
 *
 * PARAMETERS:
 *
 * OUTPUTS:
 *
 * REVISION HISTORY:
 *    Scot Browne (12 Dec 2006)
 *       Created.
 ****************************************************************************/
void grabPixelPair( uint16 index, uint16 *values )
{
    uint16 lastPage = FPGA_PAGE_REG;
    uint8   subpage = (index) / TPCAPRAM_SIZE;
    uint16  *subindex = TPCAPRAM + ((index % TPCAPRAM_SIZE) * 4 );
    FPGA_PAGE_REG = (P_CAP_RAM) +  (subpage<<8);

    values[0] = *subindex++;
    values[1] = *subindex++;
    values[2] = *subindex++;
    values[3] = *subindex++;
    FPGA_PAGE_REG = lastPage;
}

/*****************************************************************************
 * NAME:   generateTestPattern
 *
 * SYNOPSYS:
 *    void generateTestPattern(uint8 tpindex, uint16 index, uint16 *values, uint16 *transition )
 *
 * DESCRIPTION:
 *    dynamically creates a test pattern generator using the data provided ones instruction at a time
 *    typically used in capture routine
 *
 * PARAMETERS:
 *    tpindex - which test pattern generator to configure (0/1)
 *    index - where to put in test pattern buffer
 *    cb,y1,cr,y2 - colour values to be written in buffer as it
 *    transition - instruction for colour values
 *
 * OUTPUTS:
 *
 * REVISION HISTORY:
 *    Scot Browne (12 Dec 2006)
 *       Created.
 ****************************************************************************/
void generateTestPattern(uint8 tpindex, uint16 index, uint16 *values, uint16 *transition )
{
    uint16 lastPage = FPGA_PAGE_REG;
    TPRegister *reg = &tpReg[tpindex];
    uint8   tpage = (index) / TPTRANSRAM_SIZE;
    uint16  tindex = ((index % TPTRANSRAM_SIZE) );
    uint8   vpage = (index) / TPVALUERAM_SIZE;
    uint16  vindex = ((index % TPVALUERAM_SIZE) );

    writeFpgaReg16(reg->transPage+(tpage<<8), TPTRANS+tindex, transition, 1);
    writeFpgaReg16(reg->valuePage+(vpage<<8), TPVALUE+(4*vindex), values, 4);

    FPGA_PAGE_REG = lastPage;

}

/*****************************************************************************
 * NAME:   configureTestPattern
 *
 * SYNOPSYS:
 *    void configureTestPattern(uint8 tpindex, TestPattern *tp)
 *
 * DESCRIPTION:
 *    Configures the test pattern generator using the data provided.
 *
 * PARAMETERS:
 *    tpindex - which test pattern generator to configure (0/1)
 *    tp - pointer to structure containing the test pattern info
 *         Note the TP generator is turned off if tp is NULL.
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Scot Browne (14 Oct 2005)
 *       Created.
 ****************************************************************************/
void configureTestPattern(uint8 tpindex, TestPattern *tp)
{
   if (tpindex < TP_COUNT)
   {
      uint8   ix;
      uint8  count;
      uint8  size;
      uint16 lastPage = FPGA_PAGE_REG;
      TPRegister *reg = &tpReg[tpindex];

      // first turn off the test pattern generator
      FPGA_PAGE_REG = reg->ctrlPage;
      TPCTRL.value = 0;

      // if we have a valid pattern, load it and turn the generator on
      if (tp != NULL)
      {
         // write through several pages at a time to test pattern transitions memory
         count = tp->tcount;
         for ( ix = 0; ix <= ((tp->tcount -1 )/ TPTRANSRAM_SIZE); ix++ )
         {
             if ( count >= TPTRANSRAM_SIZE )
                size = TPTRANSRAM_SIZE;
             else size = count % TPTRANSRAM_SIZE;
             count -= TPTRANSRAM_SIZE;
             cwriteFpgaReg16(reg->transPage+(ix<<8), TPTRANS, (const uint16 *)(tp->trans + (TPTRANSRAM_SIZE* ix)), size);
         }

         count = tp->vcount / 4;
         for ( ix = 0; ix <= ((tp->vcount -1 )/ TPVALUERAM_SIZE); ix++ )
         {
             if ( count >= TPVALUERAM_SIZE )
                size = TPVALUERAM_SIZE;
             else size = count % TPVALUERAM_SIZE;
             count -= TPVALUERAM_SIZE;
            cwriteFpgaReg16(reg->valuePage+(ix<<8), TPVALUE, (const uint16 *)(tp->values + (TPVALUERAM_SIZE * 4 *ix)), size * 4);
         }

         FPGA_PAGE_REG = reg->ctrlPage;
         TPCTRL.field.statemachine = TRUE;  // enable test pat gen state machine
         TPCTRL.field.display      = TRUE;  // enable test pat gen display
         TPCTRL.field.repeat       = TRUE;  // repeat pattern each frame
      }
      else
      {
        // disable testpattern
         FPGA_PAGE_REG = reg->ctrlPage;
         TPCTRL.field.statemachine = FALSE;  // enable test pat gen state machine
         TPCTRL.field.display      = FALSE;  // enable test pat gen display
         TPCTRL.field.repeat       = FALSE;  // repeat pattern each frame
      }

      FPGA_PAGE_REG = lastPage;
   }
}

/*****************************************************************************
 * NAME:   configureDownConverter
 *
 * SYNOPSYS:
 *    void configureDownConverter(IntArray *hscale, IntArray *vscale)
 *
 * DESCRIPTION:
 *    Configures the monitoring downconverter in the FPGA.
 *
 * PARAMETERS:
 *    hscale - horizontal scaling coefficients
 *    vscale - vertical scaling coefficients
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Scot Browne (14 Oct 2005)
 *       Created.
 ****************************************************************************/
void configureDownConverter(ScaleCoeffs *hscale, ScaleCoeffsPages *vscale)
{
   cwriteFpgaReg16(SCALE_X, SCALE_COEFFS, hscale->data, hscale->length);
   cwriteFpgaReg16(SCALE_Y + (0 << 8), SCALE_COEFFS, vscale->y0list, vscale->y0count);
   cwriteFpgaReg16(SCALE_Y + (1 << 8), SCALE_COEFFS, vscale->y1list, vscale->y1count);
   cwriteFpgaReg16(SCALE_Y + (2 << 8), SCALE_COEFFS, vscale->y2list, vscale->y2count);
   cwriteFpgaReg16(SCALE_Y + (3 << 8), SCALE_COEFFS, vscale->y3list, vscale->y3count);
   cwriteFpgaReg16(SCALE_Y + (4 << 8), SCALE_COEFFS, vscale->y4list, vscale->y4count);
   cwriteFpgaReg16(SCALE_Y + (5 << 8), SCALE_COEFFS, vscale->y5list, vscale->y5count);
   cwriteFpgaReg16(SCALE_Y + (6 << 8), SCALE_COEFFS, vscale->y6list, vscale->y6count);
}

/*****************************************************************************
 * NAME:   getTestPointInterruptStatus
 *
 * SYNOPSYS:
 *    s_testpoint getTestPointInterruptStatus(uint8 name)
 *
 * DESCRIPTION:
 *    returns latched status register for test points indicating changes in video
 *
 * PARAMETERS:
 * name - test point location to be retrieved
 *
 * OUTPUTS: s_interrupt
 *
 * REVISION HISTORY:
 *    Scot Browne (26 Jul 2006)
 *       Created.
 ****************************************************************************/
s_testpoint getTestPointInterruptStatus(testname name)
{
    if ( name <= TESTPOINT_COUNT )
        return( *(testpointReg[name].status) );
    else
    {
        s_testpoint temp;

        temp.type.settings = 0;
        return( temp );
    }
}

/*****************************************************************************
 * NAME:   enableTestPointInterrupt
 *
 * SYNOPSYS:
 *    void enableTestPointInterrupt(testname name, s_testpoint reg)
 *
 * DESCRIPTION:
 *    enables only the list of fields to interrupt for given test point
 *
 * PARAMETERS:
 * name - test point location to be retrieved
 *
 * OUTPUTS: s_interrupt
 *
 * REVISION HISTORY:
 *    Scot Browne (26 Jul 2006)
 *       Created.
 ****************************************************************************/
void enableTestPointInterrupt(testname name, s_testpoint reg)
{
    if ( name <= TESTPOINT_COUNT )
        (*(testpointReg[name].enable)).type.settings |= reg.type.settings;
}

/*****************************************************************************
 * NAME:   disableTestPointInterrupt
 *
 * SYNOPSYS:
 *    void disableTestPointInterrupt(testname name, s_testpoint reg)
 *
 * DESCRIPTION:
 *    disables only the list of fields to interrupt for given test point
 *
 * PARAMETERS:
 * name - test point location to be retrieved
 *
 * OUTPUTS: s_interrupt
 *
 * REVISION HISTORY:
 *    Scot Browne (26 Jul 2006)
 *       Created.
 ****************************************************************************/
void disableTestPointInterrupt(testname name, s_testpoint reg)
{
    if ( name <= TESTPOINT_COUNT )
        (*(testpointReg[name].enable)).type.settings &= ~reg.type.settings;
}


/*****************************************************************************
 * NAME:   getEnabledTestPointInterrupt
 *
 * SYNOPSYS:
 *    s_testpoint getEnabledTestPointInterrupt(testname name )
 *
 * DESCRIPTION:
 *    returns list of interrupt enabled fields for given test point
 *
 * PARAMETERS:
 * name - test point location to be retrieved
 *
 * OUTPUTS: s_interrupt
 *
 * REVISION HISTORY:
 *    Scot Browne (26 Jul 2006)
 *       Created.
 ****************************************************************************/
s_testpoint getEnabledTestPointInterrupt(testname name )
{
    if ( name <= TESTPOINT_COUNT )
        return( *(testpointReg[name].enable));
    else
    {
        s_testpoint temp;

        temp.type.settings = 0;
        return( temp );
    }
}

/*****************************************************************************
 * NAME:   clearTestPointInterruptStatus
 *
 * SYNOPSYS:
 *    void clearTestPointInterruptStatus(testname name, s_testpoint reg)
 *
 * DESCRIPTION:
 *    clears latched status register for test points indicating changes in video
 *
 * PARAMETERS:
 * name - test point location to be retrieved
 * reg - data written to clear flags
 *
 * OUTPUTS: s_interrupt
 *
 * REVISION HISTORY:
 *    Scot Browne (26 Jul 2006)
 *       Created.
 ****************************************************************************/
void clearTestPointInterruptStatus(testname name, s_testpoint reg)
{
    if ( name <= TESTPOINT_COUNT )
       *(testpointReg[name].status) = reg;

}

/*****************************************************************************
 * NAME:   getTestPointValue
 *
 * SYNOPSYS:
 *    uint16 getTestPointValue(uint8 name, testfield field)
 *
 * DESCRIPTION:
 *    returns value held in testpoint registers for requested field
 *
 * PARAMETERS:
 * name - test point location to be retrieved
 *
 * OUTPUTS: s_interrupt
 *
 * REVISION HISTORY:
 *    Scot Browne (26 Jul 2006)
 *       Created.
 ****************************************************************************/
uint16 getTestPointValue(testname name, testfield reg)
{
   uint16 lastPage = FPGA_PAGE_REG;
   
    if ( name > TESTPOINT_COUNT )
        return 0;

    if ( reg >= TESTFIELDMAX )
        return 0;

    FPGA_PAGE_REG = testpointReg[name].page;

    if ( testpointReg[name].field[reg] == NULL )
    {
       FPGA_PAGE_REG = lastPage;
        return 0;
    }
    FPGA_PAGE_REG = lastPage;
    return( *(testpointReg[name].field[reg]) );
}

/*****************************************************************************
 * NAME:   getTestPointName(testname name)
 *
 * SYNOPSYS:
 *    const char *getTestPointName(testname name)
 *
 * DESCRIPTION:
 *    returns string of the named test point
 *
 * PARAMETERS:
 * name - test point location to be retrieved
 *
 * OUTPUTS: s_interrupt
 *
 * REVISION HISTORY:
 *    Scot Browne (26 Jul 2006)
 *       Created.
 ****************************************************************************/
const char *getTestPointName(testname name)
{
    if ( name > TESTPOINT_COUNT )
        return "invalid test point";

    return( testpointReg[name].testName );
}

/*****************************************************************************
 * NAME:   decreaseFpgaVidoutDelay
 *
 * SYNOPSYS:
 *    void decreaseFpgaVidoutDelay(void)
 *
 * DESCRIPTION:
 *    decrease delay control by one pixel
 *
 * PARAMETERS:
 *
 * OUTPUTS:
 *
 * REVISION HISTORY:
 *    Scot Browne (08 Aug 2006)
 *       Created.
 ****************************************************************************/
void decreaseFpgaVidoutDelay(void)
{
    s_vidoutdelay delay;

    delay.field.increase = FALSE;
    delay.field.decrease = TRUE;

    FPGA_VIDOUTDELAY_REG = delay;
}

/*****************************************************************************
 * NAME:   increaseFpgaVidoutDelay
 *
 * SYNOPSYS:
 *    void increaseFpgaVidoutDelay(void)
 *
 * DESCRIPTION:
 *    increase delay control by one pixel
 *
 * PARAMETERS:
 *
 * OUTPUTS:
 *
 * REVISION HISTORY:
 *    Scot Browne (08 Aug 2006)
 *       Created.
 ****************************************************************************/
void increaseFpgaVidoutDelay(void)
{
    s_vidoutdelay delay;

    delay.field.decrease = FALSE;
    delay.field.increase = TRUE;

    FPGA_VIDOUTDELAY_REG = delay;
}

/*****************************************************************************
 * NAME:   getFpgaVidoutDelayMeasure
 *
 * SYNOPSYS:
 *    uint16 getFpgaVidoutDelayMeasure(void)
 *
 * DESCRIPTION:
 *    retrieve the measure delay in pixels from cg0 sync thru fpga
 *
 * PARAMETERS:
 *
 * OUTPUTS:
 *
 * REVISION HISTORY:
 *    Scot Browne (08 Aug 2006)
 *       Created.
 ****************************************************************************/
uint16 getFpgaVidoutDelayMeasure(void)
{
    return FPGA_VIDOUTMEASURE_REG;
}

void fpgadelaymeasure(int argc, char* argv[])
{
   if (argc < 2)
   {
        cprintf("\n\rusage:  del decr/incr(0|1) \n");
   }
   else if ( atoi(argv[1]) == 1 )
   {
        increaseFpgaVidoutDelay();
   }
   else if ( atoi(argv[1]) == 0 )
   {
        decreaseFpgaVidoutDelay();
   }

   cprintf("Video out delay measure is %d \n",getFpgaVidoutDelayMeasure() );

}

/*****************************************************************************
 * NAME:   getFpgaPageReg
 *
 * SYNOPSYS:
 *    uint16 getFpgaPageReg(void)
 *
 * DESCRIPTION:
 *    retrieve the higher and lower page register (to prevent isr problems accessing fpga)
 *
 * PARAMETERS:
 *
 * OUTPUTS:
 *
 * REVISION HISTORY:
 *    Scot Browne (08 Aug 2006)
 *       Created.
 ****************************************************************************/
uint16 getFpgaPageReg(void)
{
    return FPGA_PAGE_REG;
}

/*****************************************************************************
 * NAME:   setFpgaPageReg
 *
 * SYNOPSYS:
 *    void setFpgaPageReg(uint16 page)
 *
 * DESCRIPTION:
 *    sets the higher and lower page register (to prevent isr problems accessing fpga)
 *
 * PARAMETERS:
 *
 * OUTPUTS:
 *
 * REVISION HISTORY:
 *    Scot Browne (08 Aug 2006)
 *       Created.
 ****************************************************************************/
void setFpgaPageReg(uint16 page)
{
    FPGA_PAGE_REG = page;
}

/*****************************************************************************
 * NAME:   getAudioVidDelay
 *
 * SYNOPSYS:
 *    uint16 getAudioVidDelay(void)
 *
 * DESCRIPTION:
 *    returns the delay measured in audio samples
 *    (internal fpga representation is 1/8 audio samples converted here before returning )
 *
 * PARAMETERS:
 *
 * OUTPUTS:
 *
 * REVISION HISTORY:
 *    Scot Browne (23 May 2007)
 *       Created.
 ****************************************************************************/
uint16 getAudioVidDelay(void)
{
    return (FPGA_VIDDELAYAUDIO_REG >> 3 );
}

/*****************************************************************************
 * NAME:   setAudioDataInsert
 *
 * SYNOPSYS:
 *    void setAudioDataInsert(e_audioGroup group)
 *
 * DESCRIPTION:
 *    turns on data packet insertion for requested group
 *
 * PARAMETERS:
 *
 * OUTPUTS:
 *
 * REVISION HISTORY:
 *    Joel Duggan (02 April 2008)
 *       Created.
 ****************************************************************************/
void setAudioDataInsert(e_audioGroup group, boolean enable)
{
    uint16 lastPage = FPGA_PAGE_REG;

    if ( group >= AUDIOGROUP_MAX )      // invalid
        return;

    FPGA_PAGE_REG = AUDIO_GENERAL_CTRL;

    switch ( group )
    {
        case AUDIOGROUP_1:
            AUDIO_DATA_ENABLE->field.grp1 = enable;
            break;
        case AUDIOGROUP_2:
            AUDIO_DATA_ENABLE->field.grp2 = enable;
            break;
        case AUDIOGROUP_3:
            AUDIO_DATA_ENABLE->field.grp3 = enable;
            break;
        case AUDIOGROUP_4:
            AUDIO_DATA_ENABLE->field.grp4 = enable;
            break;
    }
    FPGA_PAGE_REG = lastPage;
}

/*****************************************************************************
 * NAME:   setAudioCtrlInsert
 *
 * SYNOPSYS:
 *    void setAudioCtrlInsert(e_audioGroup group)
 *
 * DESCRIPTION:
 *    turns on ctrl operations for requested group
 *
 * PARAMETERS:
 *
 * OUTPUTS:
 *
 * REVISION HISTORY:
 *    Joel Duggan (02 April 2008)

 *       Created.
 ****************************************************************************/
void setAudioCtrlInsert(e_audioGroup group, boolean enable)
{
    uint16 lastPage = FPGA_PAGE_REG;

    if ( group >= AUDIOGROUP_MAX )      // invalid
        return;

    FPGA_PAGE_REG = AUDIO_GENERAL_CTRL;

    if (FPGA_STANDARD_REG.outputSD)
       enable = FALSE;
    
    switch ( group )
    {
        case AUDIOGROUP_1:
            AUDIO_CTRL_ENABLE->field.grp1 = enable;
            break;
        case AUDIOGROUP_2:
            AUDIO_CTRL_ENABLE->field.grp2 = enable;
            break;
        case AUDIOGROUP_3:
            AUDIO_CTRL_ENABLE->field.grp3 = enable;
            break;
        case AUDIOGROUP_4:
            AUDIO_CTRL_ENABLE->field.grp4 = enable;
            break;
    }
    FPGA_PAGE_REG = lastPage;
}

/*****************************************************************************
 * NAME:   disableAudioPacketInsert
 *
 * SYNOPSYS:
 *    void disableAudioPacketInsert( void )
 *
 * DESCRIPTION:
 *    disallows audio hanc generation and insertion
 *
 * PARAMETERS:
 *
 * OUTPUTS:
 *
 * REVISION HISTORY:
 *    Scot Browne (23 Aug 2007)
 *       Created.
 ****************************************************************************/
void disableAudioPacketInsert( void )
{
    uint16 lastPage = FPGA_PAGE_REG;

    FPGA_PAGE_REG = AUDIO_GENERAL_CTRL;

    AUDIO_CTRL->field.pcktinsert = TRUE;

    FPGA_PAGE_REG = lastPage;
}
/*****************************************************************************
 * NAME:   enableAudioPacketInsert
 *
 * SYNOPSYS:
 *    void enableAudioPacketInsert( void )
 *
 * DESCRIPTION:
 *    allows audio hanc generation and insertion
 *
 * PARAMETERS:
 *
 * OUTPUTS:
 *
 * REVISION HISTORY:
 *    Scot Browne (23 Aug 2007)
 *       Created.
 ****************************************************************************/
void enableAudioPacketInsert( void )
{
    uint16 lastPage = FPGA_PAGE_REG;

    FPGA_PAGE_REG = AUDIO_GENERAL_CTRL;

    AUDIO_CTRL->field.pcktinsert = FALSE;

    FPGA_PAGE_REG = lastPage;
}


/*****************************************************************************
 * NAME:   setAudioEmbedBase
 *
 * SYNOPSYS:
 *    void setAudioEmbedBase( uint8 value )
 *
 * DESCRIPTION:
 *    sets number of samples embedded per line excluding the line after switchline
 *
 * PARAMETERS:
 *
 * OUTPUTS:
 *
 * REVISION HISTORY:
 *    Scot Browne (20 Aug 2007)
 *       Created.
 ****************************************************************************/
void setAudioEmbedBase( uint8 value )
{
    uint16 lastPage = FPGA_PAGE_REG;

    FPGA_PAGE_REG = AUDIO_GENERAL_CTRL;

    AUDIO_EMBED_BASE->field.samples = value;

    FPGA_PAGE_REG = lastPage;
}

/*****************************************************************************
 * NAME:   setAudioEmbedM
 *
 * SYNOPSYS:
 *    void setAudioEmbedM( uint16 value )
 *
 * DESCRIPTION:
 *    sets embed rate
 *
 * PARAMETERS:
 *
 * OUTPUTS:
 *
 * REVISION HISTORY:
 *    Scot Browne (20 Aug 2007)
 *       Created.
 ****************************************************************************/
void setAudioEmbedM( uint16 value )
{
    uint16 lastPage = FPGA_PAGE_REG;

    FPGA_PAGE_REG = AUDIO_GENERAL_CTRL;

    *AUDIO_EMBED_M = value;

    FPGA_PAGE_REG = lastPage;
}

/*****************************************************************************
 * NAME:   setAudioEmbedN
 *
 * SYNOPSYS:
 *    void setAudioEmbedN( uint16 value )
 *
 * DESCRIPTION:
 *    sets embed rate
 *
 * PARAMETERS:
 *
 * OUTPUTS:
 *
 * REVISION HISTORY:
 *    Scot Browne (20 Aug 2007)
 *       Created.
 ****************************************************************************/
void setAudioEmbedN( uint16 value )
{
    uint16 lastPage = FPGA_PAGE_REG;

    FPGA_PAGE_REG = AUDIO_GENERAL_CTRL;

    *AUDIO_EMBED_N = value;

    FPGA_PAGE_REG = lastPage;
}

/*****************************************************************************
 * NAME:   setAudioSequence
 * SYNOPSYS:
 *    void setAudioSequence( uint8 value )
 *
 * DESCRIPTION:
 *    sets audio sequence length
 *
 * PARAMETERS:
 *      5 : 59.94
 *      1:  50/60
 *
 * OUTPUTS:
 *
 * REVISION HISTORY:
 *    Scot Browne (20 Aug 2007)
 *       Created.
 ****************************************************************************/
void setAudioSequence( uint8 value )
{
    uint16 lastPage = FPGA_PAGE_REG;

    FPGA_PAGE_REG = AUDIO_GENERAL_CTRL;

    *AUDIO_SEQUENCE = value;

    FPGA_PAGE_REG = lastPage;
}

/*****************************************************************************
 * NAME:   setAudioClockM
 * SYNOPSYS:
 *    void setAudioClockM( uint32 value )
 *
 * DESCRIPTION:
 *    sets audio sequence length
 *
 * PARAMETERS:
 *
 * OUTPUTS:
 *
 * REVISION HISTORY:
 *    Scot Browne (20 Aug 2007)
 *       Created.
 ****************************************************************************/
void setAudioClockM( uint32 value )
{
    uint16 lastPage = FPGA_PAGE_REG;

    FPGA_PAGE_REG = AUDIO_GENERAL_CTRL;

    *AUDIO_CLOCK_M = value;

    FPGA_PAGE_REG = lastPage;
}

/*****************************************************************************
 * NAME:   setAudioClockN
 * SYNOPSYS:
 *    void setAudioClockN( uint32 value )
 *
 * DESCRIPTION:
 *    sets audio sequence length
 *
 * PARAMETERS:
 *
 * OUTPUTS:
 *
 * REVISION HISTORY:
 *    Scot Browne (20 Aug 2007)
 *       Created.
 ****************************************************************************/
void setAudioClockN( uint32 value )
{
    uint16 lastPage = FPGA_PAGE_REG;

    FPGA_PAGE_REG = AUDIO_GENERAL_CTRL;

    *AUDIO_CLOCK_N = value;

    FPGA_PAGE_REG = lastPage;
}

/*****************************************************************************
 * NAME:   getEmbeddedChannelCaptureStatus
 *
 * SYNOPSYS:
 *    uint8 getEmbeddedChannelCaptureStatus(void)
 *
 * DESCRIPTION:
 *    Gets the status of the embedded channel capture.
 *
 * PARAMETERS:
 *
 * OUTPUTS:
 *
 * REVISION HISTORY:
 *    Joel Duggan (02 April 2008)
 *       Created.
 ****************************************************************************/
uint8 getEmbeddedChannelCaptureStatus(void)
{
    uint16 lastPage = FPGA_PAGE_REG;
    uint8 cap_stat;

    FPGA_PAGE_REG = AUDIO_GENERAL_CTRL;

    cap_stat = AUDIO_EMB_CH_STATUS_STATE->field.state;

    FPGA_PAGE_REG = lastPage;
    
    return (cap_stat);
}

/*****************************************************************************
 * NAME:   startEmbeddedChannelCapture
 *
 * SYNOPSYS:
 *    void startEmbeddedChannelCapture(void)
 *
 * DESCRIPTION:
 *    Gets the status of the embedded channel capture.
 *
 * PARAMETERS:
 *
 * OUTPUTS:
 *
 * REVISION HISTORY:
 *    Joel Duggan (02 April 2008)
 *       Created.
 ****************************************************************************/
void startEmbeddedChannelCapture(void)
{
    uint16 lastPage = FPGA_PAGE_REG;

    FPGA_PAGE_REG = AUDIO_GENERAL_CTRL;

    AUDIO_EMB_CH_STATUS_STATE->field.state = AUDIO_EMB_CH_STATE_START;

    FPGA_PAGE_REG = lastPage;
}

/*****************************************************************************
 * NAME:   getEmbeddedChannelCaptureChannel
 *
 * SYNOPSYS:
 *    uint8 getEmbeddedChannelCaptureChannel(void)
 *
 * DESCRIPTION:
 *    Gets the current channel of the embedded channel capture.
 *
 * PARAMETERS:
 *
 * OUTPUTS:
 *
 * REVISION HISTORY:
 *    Joel Duggan (02 April 2008)
 *       Created.
 ****************************************************************************/
uint8 getEmbeddedChannelCaptureChannel(void)
{
    uint16 lastPage = FPGA_PAGE_REG;
    uint8 chan;

    FPGA_PAGE_REG = AUDIO_GENERAL_CTRL;

    chan = *AUDIO_EMB_CH_STATUS_CHAN;

    FPGA_PAGE_REG = lastPage;
    
    return (chan);
}

/*****************************************************************************
 * NAME:   setEmbeddedChannelCaptureChannel
 *
 * SYNOPSYS:
 *    uint8 setEmbeddedChannelCaptureChannel(void)
 *
 * DESCRIPTION:
 *    Gets the current channel of the embedded channel capture.
 *
 * PARAMETERS:
 *
 * OUTPUTS:
 *
 * REVISION HISTORY:
 *    Joel Duggan (02 April 2008)
 *       Created.
 ****************************************************************************/
void setEmbeddedChannelCaptureChannel(uint8 channel)
{
    uint16 lastPage = FPGA_PAGE_REG;

    FPGA_PAGE_REG = AUDIO_GENERAL_CTRL;

    *AUDIO_EMB_CH_STATUS_CHAN = channel;

    FPGA_PAGE_REG = lastPage;
}


/*****************************************************************************
 * NAME:   setAudioGain
 *
 * SYNOPSYS:
 *    void setAudioGain(e_audioGroup group, uint8 chan, int8 gain)
 *
 * DESCRIPTION:
 *    sets gain for channel in audio for given group
 *
 * PARAMETERS:
 *
 * OUTPUTS:
 *
 * REVISION HISTORY:
 *    Scot Browne (02 April 2007)
 *       Created.
 ****************************************************************************/
void setAudioGain(e_audioGroup group, uint8 chan, int8 gain)
{
    uint16 lastPage = FPGA_PAGE_REG;

    if ( group >= AUDIOGROUP_MAX )      // invalid
        return;

    if ( chan >= AUDIOCHAN_MAX )
        return;

    if (group == AUDIOGROUP_1 || group == AUDIOGROUP_2)
       FPGA_PAGE_REG = AUDIO_EMBED_1_8_CTRL;
    else if (group == AUDIOGROUP_3 || group == AUDIOGROUP_4)
       FPGA_PAGE_REG = AUDIO_EMBED_9_16_CTRL;
    else
       return;

    if (group == AUDIOGROUP_2 || group == AUDIOGROUP_4)
       chan += AUDIOCHAN_MAX; // Since ch1-4 in grp 2 and 4 are ch 4-8 in fpga.
    
    audioproctable[chan]->field.gain = gain;

    FPGA_PAGE_REG = lastPage;
}

/*****************************************************************************
 * NAME:   setAudioCBit
 *
 * SYNOPSYS:
 *    void setAudioCBit(e_audioGroup group, uint8 chan, boolean cbit)
 *
 * DESCRIPTION:
 *    sets the c bit for channel in audio for given group
 *
 * PARAMETERS:
 *
 * OUTPUTS:
 *
 * REVISION HISTORY:
 *    Joel Duggan (02 April 2008)
 *       Created.
 ****************************************************************************/
void setAudioCBit(e_audioGroup group, uint8 chan, boolean cbit)
{
    uint16 lastPage = FPGA_PAGE_REG;

    if ( group >= AUDIOGROUP_MAX )      // invalid
        return;

    if ( chan >= AUDIOCHAN_MAX )
        return;

    if (group == AUDIOGROUP_1 || group == AUDIOGROUP_2)
       FPGA_PAGE_REG = AUDIO_EMBED_1_8_CTRL;
    else if (group == AUDIOGROUP_3 || group == AUDIOGROUP_4)
       FPGA_PAGE_REG = AUDIO_EMBED_9_16_CTRL;
    else
       return;

    if (group == AUDIOGROUP_2 || group == AUDIOGROUP_4)
       chan += AUDIOCHAN_MAX; // Since ch1-4 in grp 2 and 4 are ch 4-8 in fpga.
    
    audioproctable[chan]->field.chstatover = cbit;

    FPGA_PAGE_REG = lastPage;
}

/*****************************************************************************
 * NAME:   setAudioUBit
 *
 * SYNOPSYS:
 *    void setAudioUBit(e_audioGroup group, uint8 chan, boolean ubit)
 *
 * DESCRIPTION:
 *    sets the u bit for channel in audio for given group
 *
 * PARAMETERS:
 *
 * OUTPUTS:
 *
 * REVISION HISTORY:
 *    Joel Duggan (02 April 2008)
 *       Created.
 ****************************************************************************/
void setAudioUBit(e_audioGroup group, uint8 chan, boolean ubit)
{
    uint16 lastPage = FPGA_PAGE_REG;

    if ( group >= AUDIOGROUP_MAX )      // invalid
        return;

    if ( chan >= AUDIOCHAN_MAX )
        return;

    if (group == AUDIOGROUP_1 || group == AUDIOGROUP_2)
       FPGA_PAGE_REG = AUDIO_EMBED_1_8_CTRL;
    else if (group == AUDIOGROUP_3 || group == AUDIOGROUP_4)
       FPGA_PAGE_REG = AUDIO_EMBED_9_16_CTRL;
    else
       return;

    if (group == AUDIOGROUP_2 || group == AUDIOGROUP_4)
       chan += AUDIOCHAN_MAX; // Since ch1-4 in grp 2 and 4 are ch 4-8 in fpga.
    
    audioproctable[chan]->field.ubitover = ubit;

    FPGA_PAGE_REG = lastPage;
}

/*****************************************************************************
 * NAME:   setAudioVBit
 *
 * SYNOPSYS:
 *    void setAudioVBit(e_audioGroup group, uint8 chan, boolean vbit)
 *
 * DESCRIPTION:
 *    sets the v bit for channel in audio for given group
 *
 * PARAMETERS:
 *
 * OUTPUTS:
 *
 * REVISION HISTORY:
 *    Joel Duggan (02 April 2008)

 *       Created.
 ****************************************************************************/
void setAudioVBit(e_audioGroup group, uint8 chan, boolean vbit)
{
    uint16 lastPage = FPGA_PAGE_REG;

    if ( group >= AUDIOGROUP_MAX )      // invalid
        return;

    if ( chan >= AUDIOCHAN_MAX )
        return;

    if (group == AUDIOGROUP_1 || group == AUDIOGROUP_2)
       FPGA_PAGE_REG = AUDIO_EMBED_1_8_CTRL;
    else if (group == AUDIOGROUP_3 || group == AUDIOGROUP_4)
       FPGA_PAGE_REG = AUDIO_EMBED_9_16_CTRL;
    else
       return;

    if (group == AUDIOGROUP_2 || group == AUDIOGROUP_4)
       chan += AUDIOCHAN_MAX; // Since ch1-4 in grp 2 and 4 are ch 4-8 in fpga.
    
    audioproctable[chan]->field.vbitover = vbit;

    FPGA_PAGE_REG = lastPage;
}

/*****************************************************************************
 * NAME:   setAudioInvert
 *
 * SYNOPSYS:
 *    void setAudioInvert(e_audioGroup group, uint8 chan, int8 invert)
 *
 * DESCRIPTION:
 *    sets Invert for channel in audio for given group
 *
 * PARAMETERS:
 *
 * OUTPUTS:
 *
 * REVISION HISTORY:
 *    Joel Duggan (02 April 2008)
 *       Created.
 ****************************************************************************/
void setAudioInvert(e_audioGroup group, uint8 chan, int8 invert)
{
    uint16 lastPage = FPGA_PAGE_REG;

    if ( group >= AUDIOGROUP_MAX )      // invalid
        return;

    if ( chan >= AUDIOCHAN_MAX )
        return;

    if (group == AUDIOGROUP_1 || group == AUDIOGROUP_2)
       FPGA_PAGE_REG = AUDIO_EMBED_1_8_CTRL;
    else if (group == AUDIOGROUP_3 || group == AUDIOGROUP_4)
       FPGA_PAGE_REG = AUDIO_EMBED_9_16_CTRL;
    else
       return;

    if (group == AUDIOGROUP_2 || group == AUDIOGROUP_4)
       chan += AUDIOCHAN_MAX; // Since ch1-4 in grp 2 and 4 are ch 4-8 in fpga.
    
    audioproctable[chan]->field.invert = invert;

    FPGA_PAGE_REG = lastPage;
}

/*****************************************************************************
 * NAME:   setAudioInputSum
 *
 * SYNOPSYS:
 *    void setAudioInputSum(e_aesInput aes, int8 invert)
 *
 * DESCRIPTION:
 *    sets sum for given input
 *
 * PARAMETERS:
 *
 * OUTPUTS:
 *
 * REVISION HISTORY:
 *    Joel Duggan (02 April 2008)
 *       Created.
 ****************************************************************************/
void setAudioInputSum(e_aesInput aes, int8 sum)
{
    uint16 lastPage = FPGA_PAGE_REG;

    if ( aes >= AESINPUT_MAX )      // invalid
        return;

    FPGA_PAGE_REG = AUDIO_GENERAL_CTRL;

    switch (aes)
    {
       case AESINPUT_1:
          AUDIO_AES_RX_SUM->field.sum1 = sum;
          break;
       case AESINPUT_2:
          AUDIO_AES_RX_SUM->field.sum2 = sum;
          break;
       case AESINPUT_3:
          AUDIO_AES_RX_SUM->field.sum3 = sum;
          break;
       case AESINPUT_4:
          AUDIO_AES_RX_SUM->field.sum4 = sum;
          break;
    }

    FPGA_PAGE_REG = lastPage;
}

/*****************************************************************************
 * NAME:   setAudioInputSRC
 *
 * SYNOPSYS:
 *    void setAudioInputSRC(e_aesInput aes, int8 conv)
 *
 * DESCRIPTION:
 *    sets src for given input
 *
 * PARAMETERS:
 *
 * OUTPUTS:
 *
 * REVISION HISTORY:
 *    Joel Duggan (02 April 2008)
 *       Created.
 ****************************************************************************/
void setAudioInputSRC(e_aesInput aes, int8 conv)
{
    uint16 lastPage = FPGA_PAGE_REG;

    if ( aes >= AESINPUT_MAX )      // invalid
        return;

    FPGA_PAGE_REG = AUDIO_GENERAL_CTRL;

    switch (aes)
    {
       case AESINPUT_1:
          AUDIO_AES_RX_MODE->field.mode1 = conv;
          break;
       case AESINPUT_2:
          AUDIO_AES_RX_MODE->field.mode2 = conv;
          break;
       case AESINPUT_3:
          AUDIO_AES_RX_MODE->field.mode3 = conv;
          break;
       case AESINPUT_4:
          AUDIO_AES_RX_MODE->field.mode4 = conv;
          break;
    }

    FPGA_PAGE_REG = lastPage;
}

/*****************************************************************************
 * NAME:   convertMenuToneToFPGATone
 *
 * SYNOPSYS:
 *    uint8 convertMenuToneToFPGATone (uint8 tone)
 *
 * DESCRIPTION:
 *    converts a tone value from the menu to a value for the fpga.
 *
 * PARAMETERS:
 *    tone - This is a tone input value from the menu.  It is converted
 *       to a value for the FPGA.
 * 
 * OUTPUTS:
 *    A valid FPGA value for the register.
 * 
 * REVISION HISTORY:
 *    Joel Duggan (02 April 2008)
 *       Created.
 ****************************************************************************/
uint8 convertMenuToneToFPGATone (uint8 tone)
{
   int srctype = getSourceType(tone);
   int fpgavalue = AUDIO_TONE_DISABLED;
   
   switch (srctype)
   {
      case AUDIOSOURCETYPE_TONE:
         if (tone == AUDIOSOURCE_500HZTONE)
            fpgavalue = AUDIO_TONE_500Hz;
         else if (tone == AUDIOSOURCE_1KHZTONE)
            fpgavalue = AUDIO_TONE_1000Hz;
         else if (tone == AUDIOSOURCE_2KHZTONE)
            fpgavalue = AUDIO_TONE_2000Hz;
         else if (tone == AUDIOSOURCE_4KHZTONE)
            fpgavalue = AUDIO_TONE_4000Hz;
         break;
      default:
         fpgavalue = AUDIO_TONE_DISABLED;
   }
   return fpgavalue;
}

/*****************************************************************************
 * NAME:   setAudioToneValue
 *
 * SYNOPSYS:
 *    void setAudioToneValue(e_audioGroup group, uint8 chan, uint8 tone)
 *
 * DESCRIPTION:
 *    sets gain for channel in audio for given group
 *
 * PARAMETERS:
 *
 * OUTPUTS:
 *
 * REVISION HISTORY:
 *    Scot Browne (02 April 2007)
 *       Created.
 ****************************************************************************/
void setAudioToneValue(e_audioGroup group, uint8 chan, uint8 tone)
{
    uint16 lastPage = FPGA_PAGE_REG;
    uint8 fpgatone;

    if ( group >= AUDIOGROUP_MAX )      // invalid
        return;

    if ( chan >= AUDIOCHAN_MAX )
        return;

    if (group == AUDIOGROUP_1 || group == AUDIOGROUP_2)
       FPGA_PAGE_REG = AUDIO_EMBED_1_8_CTRL;
    else if (group == AUDIOGROUP_3 || group == AUDIOGROUP_4)
       FPGA_PAGE_REG = AUDIO_EMBED_9_16_CTRL;
    else
       return;

    if (group == AUDIOGROUP_2 || group == AUDIOGROUP_4)
       chan += AUDIOCHAN_MAX; // Since ch1-4 in grp 2 and 4 are ch 4-8 in fpga.
    
    fpgatone = convertMenuToneToFPGATone(tone);
    audioproctable[chan]->field.tone = fpgatone;
    FPGA_PAGE_REG = lastPage;
}

/*****************************************************************************
 * NAME:   convertMenuSourceToFPGASource
 *
 * SYNOPSYS:
 *    uint8 convertMenuSourceToFPGASource (uint8 source)
 *
 * DESCRIPTION:
 *    converts a source value from the menu to a value for the fpga.
 *
 * PARAMETERS:
 *    source - This is a source input value from the menu.  It is converted
 *       to a value for the FPGA.
 * 
 * OUTPUTS:
 *    A valid FPGA value for the register.
 * 
 * REVISION HISTORY:
 *    Joel Duggan (22 Feb 2008)
 *       Created.
 ****************************************************************************/
uint8 convertMenuSourceToFPGASource (uint8 source)
{
   int srctype = getSourceType(source);
   int fpgavalue = AUDIO_INPUTMAP_AESSTART;
   
   switch (srctype)
   {
      case AUDIOSOURCETYPE_AES:
         fpgavalue = (source - AUDIOSOURCE_AESSTART) + AUDIO_INPUTMAP_AESSTART;
         break;
      case AUDIOSOURCETYPE_EMBEDDED:
         fpgavalue = (source - AUDIOSOURCE_EMBEDDEDSTART) + AUDIO_INPUTMAP_EMBEDDEDSTART;
         break;
   }
   return fpgavalue;
}

/*****************************************************************************
 * NAME:   convertFPGASourceToMenuSource
 *
 * SYNOPSYS:
 *    uint8 convertFPGASourceToMenuSource (uint8 fpgasource)
 *
 * DESCRIPTION:
 *    converts a source value from the menu to a value for the fpga.
 *
 * PARAMETERS:
 *    fpgasource - This is a source input value from the menu.  It is converted
 *       to a value for the FPGA.
 * 
 * OUTPUTS:
 *    A valid FPGA value for the register.
 * 
 * REVISION HISTORY:
 *    Joel Duggan (22 Feb 2008)
 *       Created.
 ****************************************************************************/
uint8 convertFPGASourceToMenuSource (uint8 fpgasource)
{
   int source = AUDIOSOURCE_MUTE;
   
   if (fpgasource >= AUDIO_INPUTMAP_AESSTART && fpgasource < AUDIO_INPUTMAP_EMBEDDEDSTART)
   {
      source = (fpgasource - AUDIO_INPUTMAP_AESSTART) + AUDIOSOURCE_AESSTART;
   }
   else if (fpgasource >= AUDIO_INPUTMAP_EMBEDDEDSTART)
   {
      source = (fpgasource - AUDIO_INPUTMAP_EMBEDDEDSTART) + AUDIOSOURCE_EMBEDDEDSTART;
   }

   return source;
}

/*****************************************************************************
 * NAME:   setAudioInput
 *
 * SYNOPSYS:
 *    void setAudioInput(e_audioGroup group, uint8 chan, uint8 source)
 *
 * DESCRIPTION:
 *    sets source for channel in audio for given group
 *
 * PARAMETERS:
 *    source - This is a source input value from the menu.  It must be converted
 *       to a value for the FPGA.
 * OUTPUTS:
 *
 * REVISION HISTORY:
 *    Joel Duggan (22 Feb 2008)
 *       Created.
 ****************************************************************************/
void setAudioInput(e_audioGroup group, uint8 chan, uint8 source)
{
    uint16 lastPage = FPGA_PAGE_REG;
    uint8 fpgasource = 0;

    if ( group >= AUDIOGROUP_MAX )      // invalid
        return;

    if ( chan >= AUDIOCHAN_MAX )
        return;

    if (group == AUDIOGROUP_1 || group == AUDIOGROUP_2)
       FPGA_PAGE_REG = AUDIO_EMBED_1_8_CTRL;
    else if (group == AUDIOGROUP_3 || group == AUDIOGROUP_4)
       FPGA_PAGE_REG = AUDIO_EMBED_9_16_CTRL;
    else
       return;

    if (group == AUDIOGROUP_2 || group == AUDIOGROUP_4)
       chan += AUDIOCHAN_MAX; // Since ch1-4 in grp 2 and 4 are ch 4-8 in fpga.
    
    fpgasource = convertMenuSourceToFPGASource (source);
    audiomapdelaytable[chan]->field.input = fpgasource;
    
    FPGA_PAGE_REG = lastPage;
}

/*****************************************************************************
 * NAME:   getAudioInput
 *
 * SYNOPSYS:
 *    uint8 getAudioInput(e_audioGroup group, uint8 chan)
 *
 * DESCRIPTION:
 *    gets source for channel in audio for given group
 *
 * PARAMETERS:
 *    
 * OUTPUTS:
 *    This is a source input value from the menu.  It is converted
 *       from a value for the FPGA.
 * REVISION HISTORY:
 *    Joel Duggan (22 Feb 2008)
 *       Created.
 ****************************************************************************/
uint8 getAudioInput(e_audioGroup group, uint8 chan)
{
    uint16 lastPage = FPGA_PAGE_REG;
    uint8 fpgasource = 0;
    uint8 source = AUDIOSOURCE_AES1A;

    if ( group >= AUDIOGROUP_MAX )      // invalid
        return (source);

    if ( chan >= AUDIOCHAN_MAX )
        return (source);

    if (group == AUDIOGROUP_1 || group == AUDIOGROUP_2)
       FPGA_PAGE_REG = AUDIO_EMBED_1_8_CTRL;
    else if (group == AUDIOGROUP_3 || group == AUDIOGROUP_4)
       FPGA_PAGE_REG = AUDIO_EMBED_9_16_CTRL;
    else
       return (source);

    if (group == AUDIOGROUP_2 || group == AUDIOGROUP_4)
       chan += AUDIOCHAN_MAX; // Since ch1-4 in grp 2 and 4 are ch 4-8 in fpga.

    fpgasource = audiomapdelaytable[chan]->field.input;
    source = convertFPGASourceToMenuSource (fpgasource);

    FPGA_PAGE_REG = lastPage;

    return (source);
}

/*****************************************************************************
 * NAME:   getStatusAudioInput
 *
 * SYNOPSYS:
 *    uint8 getStatusAudioInput(e_audioGroup group, uint8 chan)
 *
 * DESCRIPTION:
 *    Gets source for channel in audio for given group as returned by the
 *    status register.
 *
 * PARAMETERS:
 *    
 * OUTPUTS:
 *    This is a source input value from the menu.  It is converted
 *       from a value for the FPGA.
 * REVISION HISTORY:
 *    Joel Duggan (22 Feb 2008)
 *       Created.
 ****************************************************************************/
uint8 getStatusAudioInput(e_audioGroup group, uint8 chan)
{
    uint16 lastPage = FPGA_PAGE_REG;
    uint8 fpgasource = 0;
    uint8 source = AUDIOSOURCE_MUTE;

    if ( group >= AUDIOGROUP_MAX )      // invalid
        return (source);

    if ( chan >= AUDIOCHAN_MAX )
        return (source);

    if (group == AUDIOGROUP_1 || group == AUDIOGROUP_2)
       FPGA_PAGE_REG = AUDIO_EMBED_1_8_CTRL;
    else if (group == AUDIOGROUP_3 || group == AUDIOGROUP_4)
       FPGA_PAGE_REG = AUDIO_EMBED_9_16_CTRL;
    else
       return (source);

    if (group == AUDIOGROUP_2 || group == AUDIOGROUP_4)
       chan += AUDIOCHAN_MAX; // Since ch1-4 in grp 2 and 4 are ch 4-8 in fpga.

    fpgasource = audiomapdelaystattable[chan]->field.input;
    source = convertFPGASourceToMenuSource (fpgasource);

    FPGA_PAGE_REG = lastPage;

    return (source);
}

/*****************************************************************************
 * NAME:   setAudioOutputQueue
 *
 * SYNOPSYS:
 *    void setAudioOutputQueue(e_audioGroup group, uint8 chan, uint8 source)
 *
 * DESCRIPTION:
 *    sets queue state for channel in audio for given group
 *
 * PARAMETERS:
 *    state - The desired state.  
 *       AUDIO_Q_STAT_NOOP|AUDIO_Q_STAT_DUP|AUDIO_Q_STAT_DROP|AUDIO_Q_STAT_RESET
 * OUTPUTS:
 *
 * REVISION HISTORY:
 *    Joel Duggan (22 Feb 2008)
 *       Created.
 ****************************************************************************/
void setAudioOutputQueue(e_audioGroup group, uint8 chan, uint8 state)
{
    uint16 lastPage = FPGA_PAGE_REG;

    if ( group >= AUDIOGROUP_MAX )      // invalid
        return;

    if ( chan >= AUDIOCHAN_MAX )
        return;

    if (group == AUDIOGROUP_1 || group == AUDIOGROUP_2)
       FPGA_PAGE_REG = AUDIO_EMBED_1_8_CTRL;
    else if (group == AUDIOGROUP_3 || group == AUDIOGROUP_4)
       FPGA_PAGE_REG = AUDIO_EMBED_9_16_CTRL;
    else
       return;

    if (group == AUDIOGROUP_2 || group == AUDIOGROUP_4)
       chan += AUDIOCHAN_MAX; // Since ch1-4 in grp 2 and 4 are ch 4-8 in fpga.
    
    audiomapdelaytable[chan]->field.q_stat = state;
    
    FPGA_PAGE_REG = lastPage;
}

/*****************************************************************************
 * NAME:   getAudioOutputQueue
 *
 * SYNOPSYS:
 *    uint8 getAudioOutputQueue(e_audioGroup group, uint8 chan)
 *
 * DESCRIPTION:
 *    gets queue state for channel in audio for given group
 *
 * PARAMETERS:
 * 
 * OUTPUTS:
 *    The requested state.  
 *       AUDIO_Q_STAT_NOOP|AUDIO_Q_STAT_DUP|AUDIO_Q_STAT_DROP|AUDIO_Q_STAT_RESET
 *
 * REVISION HISTORY:
 *    Joel Duggan (22 Feb 2008)
 *       Created.
 ****************************************************************************/
uint8 getAudioOutputQueue(e_audioGroup group, uint8 chan)
{
    uint16 lastPage = FPGA_PAGE_REG;
    uint8 state = AUDIO_Q_STAT_NOOP;

    if ( group >= AUDIOGROUP_MAX )      // invalid
        return (state);

    if ( chan >= AUDIOCHAN_MAX )
       return (state);

    if (group == AUDIOGROUP_1 || group == AUDIOGROUP_2)
       FPGA_PAGE_REG = AUDIO_EMBED_1_8_CTRL;
    else if (group == AUDIOGROUP_3 || group == AUDIOGROUP_4)
       FPGA_PAGE_REG = AUDIO_EMBED_9_16_CTRL;
    else
       return (state);

    if (group == AUDIOGROUP_2 || group == AUDIOGROUP_4)
       chan += AUDIOCHAN_MAX; // Since ch1-4 in grp 2 and 4 are ch 4-8 in fpga.
    
    state = audiomapdelaytable[chan]->field.q_stat;
    
    FPGA_PAGE_REG = lastPage;
    return (state);
}

/*****************************************************************************
 * NAME:   getStatusAudioOutputQueue
 *
 * SYNOPSYS:
 *    uint8 getStatusAudioOutputQueue(e_audioGroup group, uint8 chan)
 *
 * DESCRIPTION:
 *    gets queue state for channel in audio for given group
 *
 * PARAMETERS:
 * 
 * OUTPUTS:
 *    The requested state.  
 *       AUDIO_Q_STAT_RB_WAITING|AUDIO_Q_STAT_RB_QUEUED
 *
 * REVISION HISTORY:
 *    Joel Duggan (22 Feb 2008)
 *       Created.
 ****************************************************************************/
uint8 getStatusAudioOutputQueue(e_audioGroup group, uint8 chan)
{
    uint16 lastPage = FPGA_PAGE_REG;
    uint8 state = AUDIO_Q_STAT_NOOP;

    if ( group >= AUDIOGROUP_MAX )      // invalid
        return (state);

    if ( chan >= AUDIOCHAN_MAX )
       return (state);

    if (group == AUDIOGROUP_1 || group == AUDIOGROUP_2)
       FPGA_PAGE_REG = AUDIO_EMBED_1_8_CTRL;
    else if (group == AUDIOGROUP_3 || group == AUDIOGROUP_4)
       FPGA_PAGE_REG = AUDIO_EMBED_9_16_CTRL;
    else
       return (state);

    if (group == AUDIOGROUP_2 || group == AUDIOGROUP_4)
       chan += AUDIOCHAN_MAX; // Since ch1-4 in grp 2 and 4 are ch 4-8 in fpga.
    
    state = audiomapdelaystattable[chan]->field.q_stat;
    
    FPGA_PAGE_REG = lastPage;
    return (state);
}

/*****************************************************************************
 * NAME:   setAESOutputQueue
 *
 * SYNOPSYS:
 *    void setAESOutputQueue(e_aesOutput aes, uint8 chan, uint8 state)
 *
 * DESCRIPTION:
 *    sets queue state for channel in aes output
 *
 * PARAMETERS:
 *    state - The desired state.  
 *       AUDIO_Q_STAT_NOOP|AUDIO_Q_STAT_DUP|AUDIO_Q_STAT_DROP|AUDIO_Q_STAT_RESET
 * OUTPUTS:
 *
 * REVISION HISTORY:
 *    Joel Duggan (22 Feb 2008)
 *       Created.
 ****************************************************************************/
void setAESOutputQueue(e_aesOutput aes, uint8 chan, uint8 state)
{
    uint16 lastPage = FPGA_PAGE_REG;

    if ( aes >= AESOUTPUT_MAX )      // invalid
        return;

    if ( chan >= AESCHAN_MAX )
        return;

    FPGA_PAGE_REG = AUDIO_AESOUT_CTRL;

    chan += aes * AESCHAN_MAX;
    
    audiomapdelaytable[chan]->field.q_stat = state;
    
    FPGA_PAGE_REG = lastPage;
}

/*****************************************************************************
 * NAME:   getAESOutputQueue
 *
 * SYNOPSYS:
 *    uint8 getAESOutputQueue(e_aesOutput aes, uint8 chan)
 *
 * DESCRIPTION:
 *    gets queue state for channel in audio for given group
 *
 * PARAMETERS:
 * 
 * OUTPUTS:
 *    The requested state.  
 *       AUDIO_Q_STAT_NOOP|AUDIO_Q_STAT_DUP|AUDIO_Q_STAT_DROP|AUDIO_Q_STAT_RESET
 *
 * REVISION HISTORY:
 *    Joel Duggan (22 Feb 2008)
 *       Created.
 ****************************************************************************/
uint8 getAESOutputQueue(e_aesOutput aes, uint8 chan)
{
    uint16 lastPage = FPGA_PAGE_REG;
    uint8 state = AUDIO_Q_STAT_NOOP;

    if ( aes >= AESOUTPUT_MAX )      // invalid
        return (state);

    if ( chan >= AESCHAN_MAX )
        return (state);

    FPGA_PAGE_REG = AUDIO_AESOUT_CTRL;

    chan += aes * AESCHAN_MAX;
    
    state = audiomapdelaytable[chan]->field.q_stat;
    
    FPGA_PAGE_REG = lastPage;
    return (state);
}

/*****************************************************************************
 * NAME:   getStatusAESOutputQueue
 *
 * SYNOPSYS:
 *    uint8 getStatusAESOutputQueue(e_aesOutput aes, uint8 chan)
 *
 * DESCRIPTION:
 *    gets queue state for channel in audio for given group
 *
 * PARAMETERS:
 * 
 * OUTPUTS:
 *    The requested state.  
 *       AUDIO_Q_STAT_RB_WAITING|AUDIO_Q_STAT_RB_QUEUED
 *
 * REVISION HISTORY:
 *    Joel Duggan (22 Feb 2008)
 *       Created.
 ****************************************************************************/
uint8 getStatusAESOutputQueue(e_aesOutput aes, uint8 chan)
{
    uint16 lastPage = FPGA_PAGE_REG;
    uint8 state = AUDIO_Q_STAT_NOOP;

    if ( aes >= AESOUTPUT_MAX )      // invalid
        return (state);

    if ( chan >= AESCHAN_MAX )
        return (state);

    FPGA_PAGE_REG = AUDIO_AESOUT_CTRL;

    chan += aes * AESCHAN_MAX;
    
    state = audiomapdelaystattable[chan]->field.q_stat;
    
    FPGA_PAGE_REG = lastPage;
    return (state);
}

/*****************************************************************************
 * NAME:   getStatusAESInput
 *
 * SYNOPSYS:
 *    uint8 getStatusAESInput(e_aesOutput aes, uint8 chan)
 *
 * DESCRIPTION:
 *    Gets source for channel in aes for given pair as returned by the
 *    status register.
 *
 * PARAMETERS:
 *    
 * OUTPUTS:
 *    This is a source input value from the menu.  It is converted
 *       from a value for the FPGA.
 * REVISION HISTORY:
 *    Joel Duggan (22 Feb 2008)
 *       Created.
 ****************************************************************************/
uint8 getStatusAESInput(e_aesOutput aes, uint8 chan)
{
    uint16 lastPage = FPGA_PAGE_REG;
    uint8 fpgasource = 0;
    uint8 source = AUDIOSOURCE_MUTE;

    if ( aes >= AESOUTPUT_MAX )      // invalid
        return (source);

    if ( chan >= AESCHAN_MAX )
        return (source);

    FPGA_PAGE_REG = AUDIO_AESOUT_CTRL;

    chan += aes * AESCHAN_MAX;

    fpgasource = audiomapdelaystattable[chan]->field.input;
    source = convertFPGASourceToMenuSource (fpgasource);

    FPGA_PAGE_REG = lastPage;

    return (source);
}

/*****************************************************************************
 * NAME:   getAESOutputDelaySamples
 *
 * SYNOPSYS:
 *    uint32 getAESOutputDelaySamples(e_aesOutput aes, uint8 chan)
 *
 * DESCRIPTION:
 *    gets delay for channel of given group.
 *
 * PARAMETERS:
 *   
 * OUTPUTS:
 *    The delay in samples.
 *
 * REVISION HISTORY:
 *    Joel Duggan (22 Feb 2008)
 *       Created.
 ****************************************************************************/
uint32 getAESOutputDelaySamples(e_aesOutput aes, uint8 chan)
{
    uint16 lastPage = FPGA_PAGE_REG;
    uint32 samples = 0;

    if ( aes >= AESOUTPUT_MAX )      // invalid
        return (samples);

    if ( chan >= AESCHAN_MAX )
        return (samples);

    FPGA_PAGE_REG = AUDIO_AESOUT_CTRL;

    chan += aes * AESCHAN_MAX;
    
    samples = audiomapdelaytable[chan]->field.delay_lsb;
    samples |= ((uint32)audiomapdelaytable[chan]->field.delay_msb)<<16;
    
    FPGA_PAGE_REG = lastPage;
    
    return (samples);
}

/*****************************************************************************
 * NAME:   getStatusAESOutputDelaySamples
 *
 * SYNOPSYS:
 *    uint32 getStatusAESOutputDelaySamples(e_aesOutput aes, uint8 chan)
 *
 * DESCRIPTION:
 *    gets delay for channel of given group from the status register.
 *
 * PARAMETERS:
 *   
 * OUTPUTS:
 *    The delay in samples.
 *
 * REVISION HISTORY:
 *    Joel Duggan (22 Feb 2008)
 *       Created.
 ****************************************************************************/
uint32 getStatusAESOutputDelaySamples(e_aesOutput aes, uint8 chan)
{
    uint16 lastPage = FPGA_PAGE_REG;
    uint32 samples = 0;

    if ( aes >= AESOUTPUT_MAX )      // invalid
        return (samples);

    if ( chan >= AESCHAN_MAX )
        return (samples);

    FPGA_PAGE_REG = AUDIO_AESOUT_CTRL;

    chan += aes * AESCHAN_MAX;
    
    samples = audiomapdelaystattable[chan]->field.delay_lsb;
    samples |= ((uint32)audiomapdelaystattable[chan]->field.delay_msb)<<16;
    
    FPGA_PAGE_REG = lastPage;
    
    return (samples);
}

/*****************************************************************************
 * NAME:   setAESInput
 *
 * SYNOPSYS:
 *    void setAESInput(e_audioGroup group, uint8 chan, uint8 source)
 *
 * DESCRIPTION:
 *    sets source for channel in aes pair
 *
 * PARAMETERS:
 *    source - This is a source input value from the menu.  It must be converted
 *       to a value for the FPGA.
 * OUTPUTS:
 *
 * REVISION HISTORY:
 *    Joel Duggan (22 Feb 2008)
 *       Created.
 ****************************************************************************/
void setAESInput(e_aesOutput aes, uint8 chan, uint8 source)
{
    uint16 lastPage = FPGA_PAGE_REG;
    uint8 fpgasource = 0;

    if ( aes >= AESOUTPUT_MAX )      // invalid
        return;

    if ( chan >= AESCHAN_MAX )
        return;

    FPGA_PAGE_REG = AUDIO_AESOUT_CTRL;

    chan += aes * AESCHAN_MAX;
    
    fpgasource = convertMenuSourceToFPGASource (source);
    audiomapdelaytable[chan]->field.input = fpgasource;
    
    FPGA_PAGE_REG = lastPage;
}

/*****************************************************************************
 * NAME:   getAESInput
 *
 * SYNOPSYS:
 *    uint8 getAESInput(e_audioGroup group, uint8 chan)
 *
 * DESCRIPTION:
 *    gets source for channel in aes pair
 *
 * PARAMETERS:
 *    
 * OUTPUTS:
 *    This is a source input value from the menu.  It is converted
 *       from a value for the FPGA.
 * REVISION HISTORY:
 *    Joel Duggan (22 Feb 2008)
 *       Created.
 ****************************************************************************/
uint8 getAESInput(e_aesOutput aes, uint8 chan)
{
   uint16 lastPage = FPGA_PAGE_REG;
   uint8 fpgasource = 0;
   uint8 source = AUDIOSOURCE_MUTE;

   if ( aes >= AESOUTPUT_MAX )      // invalid
       return (source);

   if ( chan >= AESCHAN_MAX )
       return (source);

   FPGA_PAGE_REG = AUDIO_AESOUT_CTRL;

   chan += aes * AESCHAN_MAX;
   
   fpgasource = audiomapdelaytable[chan]->field.input;
   source = convertFPGASourceToMenuSource (fpgasource);

   FPGA_PAGE_REG = lastPage;

   return (source);
}

/*****************************************************************************
 * NAME:   setAESOutputFlywheel
 *
 * SYNOPSYS:
 *    void setAESOutputFlywheel(boolean enabled)
 *
 * DESCRIPTION:
 *    sets source for channel in aes pair
 *
 * PARAMETERS:
 *    enabled - Determines whether the flywheel is enabled or not.
 * OUTPUTS:
 *
 * REVISION HISTORY:
 *    Joel Duggan (22 Feb 2008)
 *       Created.
 ****************************************************************************/
void setAESOutputFlywheel(boolean enabled)
{
    uint16 lastPage = FPGA_PAGE_REG;
    uint8 fpgasource = 0;

    FPGA_PAGE_REG = AUDIO_GENERAL_CTRL;

    AUDIO_CTRL->field.aesflywheel = enabled;
    
    FPGA_PAGE_REG = lastPage;
}

/*****************************************************************************
 * NAME:   setAESOutputToneValue
 *
 * SYNOPSYS:
 *    void setAESOutputToneValue(e_aesOutput aes, uint8 chan, uint8 tone)
 *
 * DESCRIPTION:
 *    sets gain for channel in aes pair
 *
 * PARAMETERS:
 *
 * OUTPUTS:
 *
 * REVISION HISTORY:
 *    Scot Browne (02 April 2007)
 *       Created.
 ****************************************************************************/
void setAESOutputToneValue(e_aesOutput aes, uint8 chan, uint8 tone)
{
    uint16 lastPage = FPGA_PAGE_REG;
    uint8 fpgatone;

    if ( aes >= AESOUTPUT_MAX )      // invalid
        return;

    if ( chan >= AESCHAN_MAX )
        return;

    FPGA_PAGE_REG = AUDIO_AESOUT_CTRL;

    chan += aes * AESCHAN_MAX;
    
    fpgatone = convertMenuToneToFPGATone(tone);
    audioproctable[chan]->field.tone = fpgatone;
    FPGA_PAGE_REG = lastPage;
}

/*****************************************************************************
 * NAME:   setAESOutputInvert
 *
 * SYNOPSYS:
 *    void setAESOutputInvert(e_aesOutput aes, uint8 chan, int8 invert)
 *
 * DESCRIPTION:
 *    sets Invert for channel in aes pair
 *
 * PARAMETERS:
 *
 * OUTPUTS:
 *
 * REVISION HISTORY:
 *    Joel Duggan (02 April 2008)
 *       Created.
 ****************************************************************************/
void setAESOutputInvert(e_aesOutput aes, uint8 chan, int8 invert)
{
    uint16 lastPage = FPGA_PAGE_REG;

    if ( aes >= AESOUTPUT_MAX )      // invalid
        return;

    if ( chan >= AESCHAN_MAX )
        return;

    FPGA_PAGE_REG = AUDIO_AESOUT_CTRL;

    chan += aes * AESCHAN_MAX;
    
    audioproctable[chan]->field.invert = invert;

    FPGA_PAGE_REG = lastPage;
}

/*****************************************************************************
 * NAME:   setmindelay
 *
 * SYNOPSYS:
 *    void setmindelay(int argc, char* argv[])
 *
 * DESCRIPTION:
 *    Sets the minimum/base delay (in samples) used for the delay queues.
 *
 * PARAMETERS:
 * 
 * OUTPUTS:
 *
 * REVISION HISTORY:
 *    Joel Duggan (22 Feb 2008)
 *       Created.
 ****************************************************************************/
void setmindelay(int argc, char* argv[])
{
   if (argc < 2)
   {
      cprintf("\n\rusage:  %s min_delay\n", argv[0]);
   }
   else
   {
      mindelaysamples = atoi(argv[1]);
   }

   cprintf("Minimum delay samples is %d \n", mindelaysamples );
}

/*****************************************************************************
 * NAME:   setAESOutputDelay
 *
 * SYNOPSYS:
 *    void setAESOutputDelay(e_aesOutput aes, uint8 chan, uint16 delay)
 *
 * DESCRIPTION:
 *    sets delay for channel of given pair.
 *
 * PARAMETERS:
 *    delay - The desired delay in ms.
 *   
 * OUTPUTS:
 *
 * REVISION HISTORY:
 *    Joel Duggan (22 Feb 2008)
 *       Created.
 ****************************************************************************/
void setAESOutputDelay(e_aesOutput aes, uint8 chan, uint16 delay)
{
    uint16 lastPage = FPGA_PAGE_REG;
    uint32 samples = delay;
    uint32 rb;

    if ( aes >=  AESOUTPUT_MAX)      // invalid
        return;

    if ( chan >= AESCHAN_MAX )
        return;

    FPGA_PAGE_REG = AUDIO_AESOUT_CTRL;

    chan += aes * AESCHAN_MAX;

    samples *= AUDIOSAMPLES_PER_MS;
    samples += mindelaysamples;

    audiomapdelaytable[chan]->field.delay_lsb = (uint16)( samples        & 0xffff);
    audiomapdelaytable[chan]->field.delay_msb = (uint16)((samples >> 16) & 0x003f);
    
    rb = audiomapdelaytable[chan]->field.delay_lsb;
    rb |= ((uint32)audiomapdelaytable[chan]->field.delay_msb)<<16;
    
    errlog (LOG_INFO, "Wrote AES %d:%d delay(%d) to %lx samples.  RB: %lx\n",
            aes, chan%AESCHAN_MAX, delay, samples, rb);
    
    FPGA_PAGE_REG = lastPage;
}

/*****************************************************************************
 * NAME:   setAESOutputGain
 *
 * SYNOPSYS:
 *    void setAESOutputGain(e_aesOutput aes, uint8 chan, int8 gain)
 *
 * DESCRIPTION:
 *    sets gain for channel of given pair.
 *
 * PARAMETERS:
 *    gain - The desired gain.
 *   
 * OUTPUTS:
 *
 * REVISION HISTORY:
 *    Joel Duggan (22 Feb 2008)
 *       Created.
 ****************************************************************************/
void setAESOutputGain(e_aesOutput aes, uint8 chan, int8 gain)
{
    uint16 lastPage = FPGA_PAGE_REG;

    if ( aes >=  AESOUTPUT_MAX)      // invalid
        return;

    if ( chan >= AESCHAN_MAX )
        return;

    FPGA_PAGE_REG = AUDIO_AESOUT_CTRL;

    chan += aes * AESCHAN_MAX;
    
    audioproctable[chan]->field.gain = gain;

    FPGA_PAGE_REG = lastPage;
}

/*****************************************************************************
 * NAME:   setAESOutputCBit
 *
 * SYNOPSYS:
 *    void setAESOutputCbit(e_aesOutput aes, uint8 chan, boolean cbit)
 *
 * DESCRIPTION:
 *    sets c bit for channel of given pair.
 *
 * PARAMETERS:
 *    cbit - The c bit.
 ****************************************************************************/
void setAESOutputCBit(e_aesOutput aes, uint8 chan, boolean cbit)
{
    uint16 lastPage = FPGA_PAGE_REG;

    if ( aes >=  AESOUTPUT_MAX)      // invalid
        return;

    if ( chan >= AESCHAN_MAX )
        return;

    FPGA_PAGE_REG = AUDIO_AESOUT_CTRL;

    chan += aes * AESCHAN_MAX;
    
    audioproctable[chan]->field.chstatover = cbit;

    FPGA_PAGE_REG = lastPage;
}

/*****************************************************************************
 * NAME:   setAESOutputUBit
 *
 * SYNOPSYS:
 *    void setAESOutputUBit(e_aesOutput aes, uint8 chan, boolean ubit)
 *
 * DESCRIPTION:
 *    sets u bit for channel of given pair.
 *
 * PARAMETERS:
 *    ubit - The u bit.
 ****************************************************************************/
void setAESOutputUBit(e_aesOutput aes, uint8 chan, boolean ubit)
{
    uint16 lastPage = FPGA_PAGE_REG;

    if ( aes >=  AESOUTPUT_MAX)      // invalid
        return;

    if ( chan >= AESCHAN_MAX )
        return;

    FPGA_PAGE_REG = AUDIO_AESOUT_CTRL;

    chan += aes * AESCHAN_MAX;
    
    audioproctable[chan]->field.ubitover = ubit;

    FPGA_PAGE_REG = lastPage;
}

/*****************************************************************************
 * NAME:   setAESOutputVBit
 *
 * SYNOPSYS:
 *    void setAESOutputVBit(e_aesOutput aes, uint8 chan, boolean vbit)
 *
 * DESCRIPTION:
 *    sets v bit for channel of given pair.
 *
 * PARAMETERS:
 *    vbit - The v bit.
 ****************************************************************************/
void setAESOutputVBit(e_aesOutput aes, uint8 chan, boolean vbit)
{
    uint16 lastPage = FPGA_PAGE_REG;

    if ( aes >=  AESOUTPUT_MAX)      // invalid
        return;

    if ( chan >= AESCHAN_MAX )
        return;

    FPGA_PAGE_REG = AUDIO_AESOUT_CTRL;

    chan += aes * AESCHAN_MAX;
    
    audioproctable[chan]->field.vbitover = vbit;

    FPGA_PAGE_REG = lastPage;
}

/*****************************************************************************
 * NAME:   setAudioDelay
 *
 * SYNOPSYS:
 *    void setAudioDelay(e_audioGroup group, uint8 chan, uint16 delay)
 *
 * DESCRIPTION:
 *    sets delay for channel of given group.
 *
 * PARAMETERS:
 *    delay - The desired delay in ms.
 *   
 * OUTPUTS:
 *
 * REVISION HISTORY:
 *    Joel Duggan (22 Feb 2008)
 *       Created.
 ****************************************************************************/
void setAudioDelay(e_audioGroup group, uint8 chan, uint16 delay)
{
    uint16 lastPage = FPGA_PAGE_REG;
    uint32 samples = delay;
    uint32 rb;

    if ( group >= AUDIOGROUP_MAX )      // invalid
        return;

    if ( chan >= AUDIOCHAN_MAX )
        return;

    if (group == AUDIOGROUP_1 || group == AUDIOGROUP_2)
       FPGA_PAGE_REG = AUDIO_EMBED_1_8_CTRL;
    else if (group == AUDIOGROUP_3 || group == AUDIOGROUP_4)
       FPGA_PAGE_REG = AUDIO_EMBED_9_16_CTRL;
    else
       return;

    if (group == AUDIOGROUP_2 || group == AUDIOGROUP_4)
       chan += AUDIOCHAN_MAX; // Since ch1-4 in grp 2 and 4 are ch 4-8 in fpga.
    
    samples *= AUDIOSAMPLES_PER_MS;
    samples += mindelaysamples;

    audiomapdelaytable[chan]->field.delay_lsb = (uint16)( samples        & 0xffff);
    audiomapdelaytable[chan]->field.delay_msb = (uint16)((samples >> 16) & 0x003f);
    
    rb = audiomapdelaytable[chan]->field.delay_lsb;
    rb |= ((uint32)audiomapdelaytable[chan]->field.delay_msb)<<16;
    
    errlog (LOG_INFO, "Wrote audio %d:%d delay(%d) to %ld samples.  RB: %ld\n",
            group, chan%AUDIOCHAN_MAX, delay, samples, rb);

    FPGA_PAGE_REG = lastPage;
}

/*****************************************************************************
 * NAME:   getAudioDelaySamples
 *
 * SYNOPSYS:
 *    uint32 getAudioDelaySamples(e_audioGroup group, uint8 chan)
 *
 * DESCRIPTION:
 *    gets delay for channel of given group.
 *
 * PARAMETERS:
 *   
 * OUTPUTS:
 *    The delay in samples.
 *
 * REVISION HISTORY:
 *    Joel Duggan (22 Feb 2008)
 *       Created.
 ****************************************************************************/
uint32 getAudioDelaySamples(e_audioGroup group, uint8 chan)
{
    uint16 lastPage = FPGA_PAGE_REG;
    uint32 samples = 0;

    if ( group >= AUDIOGROUP_MAX )      // invalid
       return (samples);

    if ( chan >= AUDIOCHAN_MAX )
       return (samples);

    if (group == AUDIOGROUP_1 || group == AUDIOGROUP_2)
       FPGA_PAGE_REG = AUDIO_EMBED_1_8_CTRL;
    else if (group == AUDIOGROUP_3 || group == AUDIOGROUP_4)
       FPGA_PAGE_REG = AUDIO_EMBED_9_16_CTRL;
    else
       return (samples);

    if (group == AUDIOGROUP_2 || group == AUDIOGROUP_4)
       chan += AUDIOCHAN_MAX; // Since ch1-4 in grp 2 and 4 are ch 4-8 in fpga.
    
    samples = audiomapdelaytable[chan]->field.delay_lsb;
    samples |= ((uint32)audiomapdelaytable[chan]->field.delay_msb)<<16;
    
    FPGA_PAGE_REG = lastPage;
    
    return (samples);
}

/*****************************************************************************
 * NAME:   getStatusAudioDelaySamples
 *
 * SYNOPSYS:
 *    uint32 getStatusAudioDelaySamples(e_audioGroup group, uint8 chan)
 *
 * DESCRIPTION:
 *    gets delay for channel of given group from the status register.
 *
 * PARAMETERS:
 *   
 * OUTPUTS:
 *    The delay in samples.
 *
 * REVISION HISTORY:
 *    Joel Duggan (22 Feb 2008)
 *       Created.
 ****************************************************************************/
uint32 getStatusAudioDelaySamples(e_audioGroup group, uint8 chan)
{
    uint16 lastPage = FPGA_PAGE_REG;
    uint32 samples = 0;

    if ( group >= AUDIOGROUP_MAX )      // invalid
       return (samples);

    if ( chan >= AUDIOCHAN_MAX )
       return (samples);

    if (group == AUDIOGROUP_1 || group == AUDIOGROUP_2)
       FPGA_PAGE_REG = AUDIO_EMBED_1_8_CTRL;
    else if (group == AUDIOGROUP_3 || group == AUDIOGROUP_4)
       FPGA_PAGE_REG = AUDIO_EMBED_9_16_CTRL;
    else
       return (samples);

    if (group == AUDIOGROUP_2 || group == AUDIOGROUP_4)
       chan += AUDIOCHAN_MAX; // Since ch1-4 in grp 2 and 4 are ch 4-8 in fpga.
    
    samples = audiomapdelaystattable[chan]->field.delay_lsb;
    samples |= ((uint32)audiomapdelaystattable[chan]->field.delay_msb)<<16;
    
    FPGA_PAGE_REG = lastPage;
    
    return (samples);
}

/*****************************************************************************
 * NAME:   updateAudioMapDelay
 *
 * SYNOPSYS:
 *    void updateAudioMapDelay(void)
 *
 * DESCRIPTION:
 *    Sets the register in the FPGA to update the channel map/delay values.
 *
 * PARAMETERS:
 * 
 * OUTPUTS:
 *
 * REVISION HISTORY:
 *    Joel Duggan (25 Feb 2008)
 *       Created.
 ****************************************************************************/
void updateAudioMapDelay (void)
{
   uint16 lastPage = FPGA_PAGE_REG;

   FPGA_PAGE_REG = AUDIO_GENERAL_CTRL;

   *AUDIO_MAP_DELAY_UPDATE = (uint8)0x01;

   FPGA_PAGE_REG = lastPage;
}

/*****************************************************************************
 * NAME:   isAudioMapDelayUpdating
 *
 * SYNOPSYS:
 *    boolean isAudioMapDelayUpdating(void)
 *
 * DESCRIPTION:
 *    Checks the register in the FPGA to update the channel map/delay values.
 *
 * PARAMETERS:
 * 
 * OUTPUTS:
 *
 * REVISION HISTORY:
 *    Joel Duggan (25 Feb 2008)
 *       Created.
 ****************************************************************************/
boolean isAudioMapDelayUpdating (void)
{
   uint16 lastPage = FPGA_PAGE_REG;
   boolean updating;

   FPGA_PAGE_REG = AUDIO_GENERAL_CTRL;
   updating = (*AUDIO_MAP_DELAY_UPDATE)?TRUE:FALSE;
   
   FPGA_PAGE_REG = lastPage;
   
   return (updating);
}

/*****************************************************************************
 * NAME:       setKeyFlatColour
 *
 * SYNOPSYS:
 *    void setKeyFlatColour ( FlatPattern *pattern )
 *
 * DESCRIPTION:
 *    This function outputs a chosen colour to the wings borders
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Scot Browne (20 June 2007)
 *       Created.
 ****************************************************************************/
void setKeyFlatColour ( FlatPattern *pattern )
{
   FPGA_KEYFLAT_CB_REG = pattern->Cb;
   FPGA_KEYFLAT_Y1_REG = pattern->Y1;
   FPGA_KEYFLAT_CR_REG = pattern->Cr;
   FPGA_KEYFLAT_Y2_REG = pattern->Y2;
}

/*****************************************************************************
 * NAME:       setKeyBorder
 *
 * SYNOPSYS:
 *    void setKeyBorder ( FlatPattern *pattern )
 *
 * DESCRIPTION:
 *    This function outputs a chosen colour to the wings borders/position
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Scot Browne (20 June 2007)
 *       Created.
 ****************************************************************************/
void setKeyBoundary ( sKeyBoundary *boundary )
{
   FPGA_KEYOFFSET_H_REG.field.point = boundary->hpos;
   FPGA_KEYOFFSET_V_REG.field.point = boundary->vpos;
   FPGA_KEYSIZE_H_REG.field.point =   boundary->hsize;
   FPGA_KEYSIZE_V_REG.field.point =   boundary->vsize;
}

/*****************************************************************************
 * NAME:   setKeyOutputEnabled
 *
 * SYNOPSYS:
 *    void setKeyOutputEnabled(boolean enabled)
 *
 * DESCRIPTION:
 *    Enables or disables output of second input in keying region
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Scot Browne (20 June 2007)
 *       Created.
 ****************************************************************************/
void setKeyOutputEnabled(boolean enabled)
{
   FPGA_KEYCTRL_REG.enable = enabled;
}

/*****************************************************************************
 * NAME:      isKeyOutputEnabled
 *
 * SYNOPSYS:
 *    boolean isKeyOutputEnabled(void)
 *
 * DESCRIPTION:
 *    This function returns true if key output is enabled in the FPGA
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Scot Browne (22 Aug 2007)
 *       Created.
 ****************************************************************************/
boolean isKeyOutputEnabled(void)
{
   return FPGA_KEYCTRL_REG.enable;
}

/*****************************************************************************
 * NAME:   setKeyFlatEnabled
 *
 * SYNOPSYS:
 *    void setKeyFlatEnabled(boolean enabled)
 *
 * DESCRIPTION:
 *    Enables or disables flat fill in the key region
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Scot Browne (20 June 2007)
 *       Created.
 ****************************************************************************/
void setKeyFlatEnabled(boolean enabled)
{
   FPGA_KEYCTRL_REG.flat = enabled;
}

/*****************************************************************************
 * NAME:      isKeyFlatEnabled
 *
 * SYNOPSYS:
 *    boolean isKeyFlatEnabled(void)
 *
 * DESCRIPTION:
 *    This function returns true if flat fill is enabled in the key region
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Scot Browne (22 Aug 2007)
 *       Created.
 ****************************************************************************/
boolean isKeyFlatEnabled(void)
{
   return FPGA_KEYCTRL_REG.flat;
}

/*****************************************************************************
 * NAME:       setKeyCenter
 *
 * SYNOPSYS:
 *    void setKeyCenter (void )
 *
 * DESCRIPTION:
 *   This function places wings in centre of output video
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Scot Browne (20 June 2007)
 *       Created.
 ****************************************************************************/
void setKeyCenter( void )
{
   FPGA_KEYCTRL_REG.invert = FALSE;
}

/*****************************************************************************
 * NAME:       setKeyBorder
 *
 * SYNOPSYS:
 *    void setKeyBorder( void )
 *
 * DESCRIPTION:
 *   This function places wings in edge of outgoing video (inverted from centre placement)
 *
 * PARAMETERS:
 *
 * OUTPUTS: void
 *
 * REVISION HISTORY:
 *    Scot Browne (20 June 2007)
 *       Created.
 ****************************************************************************/
void setKeyBorder( void )
{
   FPGA_KEYCTRL_REG.invert = TRUE;
}

/*****************************************************************************
 * NAME:   selectRearModuleId
 *
 * SYNOPSYS:
 *    void selectRearModuleId( uint8 select )
 *
 * DESCRIPTION:
 *    sets the rear module id select pin used in reading resistor values to id the module
 *
 * PARAMETERS:
 *
 * OUTPUTS:
 *
 * REVISION HISTORY:
 *    Scot Browne (16 Aug 2007)
 *       Created.
 ****************************************************************************/
void selectRearModuleId( uint8 select )
{
    FPGA_OUTPIN_DRV_REG.field.rearid = select & 0x01;
}

