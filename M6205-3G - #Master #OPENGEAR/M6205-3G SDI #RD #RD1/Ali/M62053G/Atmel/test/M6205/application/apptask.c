/*******************************************************************************
 * FILENAME:
 *    apptask.c
 *
 * PROJECT:
 *    M6205
 *
 * FILE DESCRIPTION:
 *    This is the main application task for the M6205 card.
 *    It can be run either directly (as a single main loop)
 *    or as a task managed by the gearos.
 *
 *    To run it directly, just call runAppTask().
 *    To run it within the gearos, add:
 *       the task appTask() with initializer initAppTask(), and
 *       a) a timer to schedule the loop (20 ms timing interval), or
 *       b) an interrupt to schedule the loop (signal using signalAppTask())
 *
 * REVISION HISTORY:
 *    Glenn Greig (24 August 2010)
 *       Created.
 ******************************************************************************/

#include <ioCAN128v.h>
#include <macros.h>
#include <stdio.h>
#include <string.h>

#include "apptask.h"
#include "altera.h"
#include "altspi.h"
#include "gs2962.h"
#include "gs2970.h"
#include "leds.h"
#include "settings.h"
#include "sigstat.h"
#include "util.h"
#include "vidinfo.h"

#include "common/gearos.h"
#include "common/candrv.h"
#include "common/clock.h"

// loop control constants
#define PAUSE_TASK  0
#define RUN_QUIET   1
#define RUN_ONCE    1
#define RUN_TASK    2

#define MAX_GROUP   4
#define MAX_PAIR    8
#define MAX_EXTAUD  2
#define LED_ON      1
#define LED_OFF     0

// sync word for altera transfer - define elsewhere?
#define ALIGNED_DATA0  'S'
#define ALIGNED_DATA1  'Y'
#define ALIGNED_DATA2  'N'
#define ALIGNED_DATA3  'C'

#define DIALNORM_ENABLE  0x01
#define DIALNORM_DISABLE 0x07

// size of buffers transferred to/from FPGA
#define CONTROL_BUFF_SIZE  40   // TODO:  can this be smaller? 12? or 24?
#define SIGNAL_BUFF_SIZE   40   // use 304 if metadada is recovered
#define AUDIO_STAT_SIZE     4   // 4 byte buffer holding audio status

typedef struct _SignalReg
{
   uint8 nothing;
} SignalReg;

// task id used to signal task in GearOS
static uint8 appTaskID = NO_TASKID;

// run control for debug - run, pause, or single loop
static uint8 runCtrl = RUN_TASK;

// signal registry used to store signal status variable
static SignalReg signalReg;

// prototypes for local functions
static void appInit(void);

/**
 *  Initializes the task to run with gearos.
 *  This saves the taskid so the task can be signalled using signalApp(),
 *  then it calls appInit() to perform other initialization.
 */
void initAppTask(uint8 taskid)
{
   appTaskID = taskid;
   appInit();
}

/**
 *  Signals the task to execute one loop.
 *  This works only when the task is run via gearos.
 *  Use this if you want to shedule the task to run on an interrupt.
 */
void signalAppTask(void)
{
   osSignal(appTaskID);
}

/**
 *  Debug tool to pause the task or run a single loop.
 *  Set 0 to pause, 2 to run, 1 to execute a single loop.
 */
void setRunControl(uint8 value)
{
   runCtrl = value;
}

/**
 *  Runs the application without gearos. 
 *  This function never returns.
 */
void runAppTask(void)
{
   appInit();
   
   // run forever
   for (;;)
   {
      // service the application
      appTask();

      // see if any messages are waiting
      canReceive();
      
      // ping the watchdog
      WDR();
   }
}

/******************************************************************************
 *  Static helper functions for the application task
 ******************************************************************************/

/**
 *  Initializer to run before starting the main loop.
 *  Normally this should not be called directly.
 */
static void appInit(void)
{
   // nothing to do?
}
   
/**
 *  set the GS2970 to demux the correct audio channels
 */
void configureAudioDemux(uint8 sdiStandard, uint8 group)
{
   // primary/secondary = 1/2, 2/1, 3/1, 4/1
   const uint8 selector[] = { 4, 1, 2, 3 };
   if (sdiStandard == LOCK_SD)
   {
      uint16 audioReg = gs2970Read(0x400);
      gs2970Write(0x400, (audioReg & ~0x0F) + selector[group]);
   }
   else if (sdiStandard != LOCK_NONE)
   {
      uint16 audioReg = gs2970Read(0x200);
      gs2970Write(0x200, (audioReg & ~0x0F) + selector[group]);
   }
}

/**
 *  read external audio status
 */
static uint8 readExternalAudioStatus(void)
{
   // TODO: read the status bit from CS8416 parts
   return 0;
}

/**
 *  convert 4-bit group detect to 8-bit pair detect
 */
static uint8 hdAudioPairDetect(uint8 groups)
{
   uint8 ix;
   uint8 pairs = 0;
   
   for (ix = 0; ix < MAX_GROUP; ix++)
   {
      pairs >>= 2;
      // consider both pairs to be present if the group is present
      if ((groups & 0x01) != 0)
         pairs |= 0xC0;
      groups >>= 1;
   }
   return pairs;
}

/**
 *  read the embedded audio status
 */
static void getEmbeddedAudioInfo(uint8 vidStandard, AudInfo *info)
{
   uint8 ix;
   
   // read the group detect based on standard
   if (vidStandard == LOCK_NONE)
      info->groupDetect = 0;
   else if (vidStandard == LOCK_SD)
      info->groupDetect = gs2970ReadSDAudioDetect();
   else
      info->groupDetect = gs2970ReadHDAudioDetect();
   
   // get the pair detect from the group or channel info, based on standard.
   info->pairDetect = hdAudioPairDetect(info->groupDetect);
   
   // TODO:  convert SD from the channel register
   
   // read the format from the appropriate register
   // TODO:  fix this
   for (ix = 0; ix < MAX_PAIR; ix++)
   {
      uint8 detect = (info->pairDetect >> ix) & 0x01;
      if (detect)
      {
         info->aesFormat[ix] = AUDIO_PCM;
         // TODO: handle the compressed and Dolby cases
      }
      else
         info->aesFormat[ix] = AUDIO_NONE;
   }
}

/**
 *  read the external audio status
 */
static void getExternalAudioInfo(uint8 vidStandard, AudInfo *info)
{
   uint8 ix;
   
   // read the group detect based on standard
   if (vidStandard == LOCK_NONE)
      info->groupDetect = 0;
   else
      info->groupDetect = 0;// TODO: read from Astatus

   // get the pair detect from the group or channel info, based on standard.
   info->pairDetect = hdAudioPairDetect(info->groupDetect);
   
   // read the format from the appropriate register
   // TODO:  fix this
   for (ix = 0; ix < MAX_PAIR; ix++)
   {
      uint8 detect = (info->pairDetect >> ix) & 0x01;
      if (detect)
      {
         info->aesFormat[ix] = AUDIO_PCM;
         // TODO: handle the compressed and Dolby cases
      }
      else
         info->aesFormat[ix] = AUDIO_NONE;
   }
}
   
/**
 *  check to see if any hardware needs to be reset or enabled
 */
static void updateHardwareState(uint8 sdiStandard)
{
   // TODO:  CAT552 (dolby) needs to be reset
   // 1. when we lose and reacquire SDI
   // 2. when the dialnorm setting changes
   // 3. if the error flag is asserted for too long

   // TODO:  SHARC DSP needs to be reset
   // 1. on any sdi input change
   // 2. whenever dolby is reset
   // 3. on various audio errors:
   //    a) audio sync check 
   //    b) error flag from fpga
   //    c) fifo full 
   //    d) group mux detect = 0
   if (sdiStandard == LOCK_NONE)
   {
      PORTB &= ~BIT3;   // DSP reset
      PORTC &= ~BIT3;   // SD_RESET on AT90_FPGA3
      PORTC &= ~BIT1;   // CAT552 reset on AT90_FPGA1
   }
   else
   {
      PORTB |= BIT3;   // DSP reset
      PORTC |= BIT3;   // SD_RESET on AT90_FPGA3
      PORTC |= BIT1;   // CAT552 reset on AT90_FPGA1
   }
}

/**
 *  update the status parameters for Dashboard
 */
static void updateStatusParams(void)
{
   // TODO: we need to compute:
   // 1. sdiFormat to be displayed
   // 2. embedded audio status
   // 3. dolbyStatus for selected channel
   // after setting, call reportParamValue if changed
}
   
/**
 *  update the front panel Leds
 */
static void updateLeds(uint8 vidStandard, uint8 audioDetect, uint8 extAudDetect)
{
   uint8 ix;
   
   // set the video standard LEDs
   if (vidStandard == LOCK_SD)
   {
      setSDLed(LED_ON);
      setHDLed(LED_OFF);
      set3GLed(LED_OFF);
      setErrLed(LED_OFF);
   }
   else if (vidStandard == LOCK_HD)
   {
      setSDLed(LED_OFF);
      setHDLed(LED_ON);
      set3GLed(LED_OFF);
      setErrLed(LED_OFF);
   }
   else if (vidStandard == LOCK_3GA ||
            vidStandard == LOCK_3GB)
   {
      setSDLed(LED_OFF);
      setHDLed(LED_OFF);
      set3GLed(LED_ON);
      setErrLed(LED_OFF);
   }
   else
   {
      setSDLed(LED_OFF);
      setHDLed(LED_OFF);
      set3GLed(LED_OFF);
      setErrLed(LED_ON);
   }
   
   // set the Audio LEDs to reflect the groups detected on SDI input
   for (ix = 0; ix < MAX_GROUP; ix++)
   {
      setAudioLed(ix, ((audioDetect >> ix) & 0x01) != 0);
   }
   
   // set the Audio LEDs to reflect the groups detected on SDI input
   for (ix = 0; ix < MAX_EXTAUD; ix++)
   {
      setAesLed(ix, ((extAudDetect >> ix) & 0x01) != 0);
   }

   // send the values out to the LEDs
   writeLedReg();
}

/**
 *  updates the dialnorm setting if it has changed
 */
void updateDialnorm(uint8 standard)
{
   static uint8 pDialnorm = -1;
   uint8 dialnorm = getDialnormSetting();
   
   // update the dolby card if the setting has changed
   if (dialnorm != pDialnorm)
   {
      if (standard != LOCK_NONE)
      {
         alteraWrite(0x21, dialnorm ? DIALNORM_ENABLE : DIALNORM_DISABLE);
         //hold the Dolby card in reset for at least 150 us
         PORTC &= ~BIT1;   // CAT552 reset on AT90_FPGA1
         waitMillis(2);
         PORTC |= BIT1;   // CAT552 reset on AT90_FPGA1
      }
      pDialnorm = dialnorm;
   }
}

/**
 *  Single iteration of the main task loop (used for gearos).
 */
void appTask(void)
{
   char audioStat[AUDIO_STAT_SIZE];
   VidInfo vidInfo;
   VidInfo pVidInfo;
   AudInfo embAudio;
   AudInfo extAudio;
   uint16 loopStart = getTickCount();
   uint8 pcFirst = PINC & BIT0;
   uint8 pcLast;
   uint8 sdoLevel, pSdoLevel = -1;
   
   setRunStatus(runCtrl);

   if (runCtrl == PAUSE_TASK)
      return;
      
   // check for any changes to dip settings
   updateSettings();

   // get the video input information - this includes the lock bit
   gs2970ReadVidInfo(&vidInfo);
   
   // configure the serializer to provide the correct 3G output level
   sdoLevel = getSdoLevelSetting();
   if (sdoLevel == SDO_3G_IN)
      sdoLevel = (vidInfo.standard == LOCK_3GB ? SDO_3G_B : SDO_3G_A);
      
   // update the smpte 352M payload info if converting from B to A
   if (sdoLevel != pSdoLevel ||
       vidInfo.standard != pVidInfo.standard ||
       vidInfo.format   != pVidInfo.format)
   {
      boolean outputB = (sdoLevel == SDO_3G_B);
      gs2962Set3GLevel(&vidInfo, outputB);
   }

   // configure the AES output channels on the FPGA
   alteraWrite(0x17, getAesAudioSourceBits());
      
   // configure the SDO output channels on the FPGA
   alteraWrite(0x18, getSdoAudioSourceBits());
      
   // configure the dolby input channel on the FPGA
   alteraWrite(0x19, getDolbySelector());
      
   // configure the audio group count on the FPGA
   alteraWrite(0x22, getAudioGroups());
      
   // set the GS2970 to demux the correct audio channels
   configureAudioDemux(vidInfo.standard, getDolbySelector());

   // get the embedded audio information
   getEmbeddedAudioInfo(vidInfo.standard, &embAudio);

   // get the external audio information
   getExternalAudioInfo(vidInfo.standard, &extAudio);

   // read external audio status
   readExternalAudioStatus();
   
   // DEBUG: send the audio info to the param
   audioStat[0] = alteraRead(0x30);
   audioStat[1] = alteraRead(0x31);
   audioStat[2] = alteraRead(0x32);
   audioStat[3] = alteraRead(0x33);
   
   setDspAudioStatus(embAudio.pairDetect, audioStat);
   
   // check to see if any hardware needs to be reset or enabled
   updateHardwareState(vidInfo.standard);
   updateDialnorm(vidInfo.standard);

   // update the status parameters for Dashboard
   setSdiStandard(vidInfo.standard);
   setSdiFormat(&vidInfo);
   setSdoFormat(gs2962Read(0x04));
   setEmbFormat(embAudio.pairDetect);
   updateStatusParams();
   setDolbyStatus(alteraRead(0x20));

   // update the LEDs
   updateLeds(vidInfo.standard, embAudio.groupDetect, extAudio.groupDetect);
   
   // save vidInfo for next loop
   copyVidInfo(&pVidInfo, &vidInfo);
   pSdoLevel = sdoLevel;

   pcLast = PINC & BIT0;
   if (pcFirst != pcLast)
      cprintf("PC0: first %d, last %d\n", pcFirst, pcLast);

   // update loop control
   if (runCtrl < RUN_TASK)
      runCtrl = PAUSE_TASK;
}
