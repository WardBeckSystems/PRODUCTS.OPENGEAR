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
#include "wbsutils.h"
#include "bits.h"
#include "cs8416.h"
#include "boardtype.h"
#include "dtsserial.h"

#include "common/gearos.h"
#include "common/candrv.h"
#include "common/clock.h"
#include "common/upgrade.h" 
#include "common/as.h" 
#include "framework/menucomm.h"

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

static unsigned long aud1 = 0xFF;
static unsigned long aud2 = 0xFF;
static unsigned long aud3 = 0xFF;
static unsigned long aud4 = 0xFF;
static uint8 initDts = 1;
static uint8 chkDboard = 0;
static uint8 dboardOk = 1;
static uint8 errLed = 1;
static uint8 loopVar1 = 0;
static uint8 loopVar2 = 220;
 
typedef struct _SignalReg
{
   uint8 nothing;
} SignalReg;

static uint8 serResetStatus;
static uint8 desResetStatus;
static long embAudFmt = 0;
static uint8 extAudFmt = 0;
static uint8 loopAfterReset = 0;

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
#ifdef DOLBY_DECODER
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
#endif

uint8 getExtPairLock(void)
{
   uint8 temp;
   uint8 pairs = 0;
   
   temp = cs8416Read(1, 0x0C);

   if ((temp & BIT4) == 0)
      pairs |= BIT0;
	  
   temp = cs8416Read(2, 0x0C);
   if ((temp & BIT4) == 0)
      pairs |= BIT1;

   return pairs;	  
}

void dboardIncompatible(void)
{
   if (runCtrl == PAUSE_TASK)
      return;

   setDtsStatus(0x20); //set DTS status to Incompatible

   alteraWrite(0x09, 0x00); //disable FLAG so embedding core wont work
   
   setSDLed(LED_OFF);      //Set all LEDs OFF
   setHDLed(LED_OFF);
   set3GLed(LED_OFF);
   setAudioLed(0, LED_OFF);
   setAudioLed(1, LED_OFF);
   setAudioLed(2, LED_OFF);
   setAudioLed(3, LED_OFF);
   setAesLed(0, LED_OFF);
   setAesLed(2, LED_OFF);

   if (errLed == 1)        //Flash Error LED
      setErrLed(LED_OFF);
   else
	  setErrLed(LED_ON);

   writeLedReg(); ///send LED data to FPGA
	  
   if (loopVar1++ == 20) //Timer for Error LED Flashing
   {
      loopVar1 = 0;
	  errLed ^= 1;
   }	    

   if (loopVar2++ == 250)  //Disable All the Menues but only once
   {
      loopVar2 = 0;
	  sendMenuChangeTrap(1, 0, 0);    
      sendMenuChangeTrap(1, 1, 0);
      sendMenuChangeTrap(1, 2, 0);
      sendMenuChangeTrap(1, 3, 0);
#ifdef DTS_NLC
      sendMenuChangeTrap(1, 4, 0);
      sendMenuChangeTrap(1, 5, 0);
      sendMenuChangeTrap(1, 6, 0);
#endif
      sendMenuChangeTrap(0, 2, 0);
   }	  
}
/**
 *  Single iteration of the main task loop (used for gearos).
 */
void appTask(void)
{
   unsigned char audioStat[AUDIO_STAT_SIZE];
   VidInfo vidInfo;
   VidInfo pVidInfo;
   AudInfo embAudio;
   AudInfo extAudio;
   uint16 loopStart = getTickCount();
   uint8 sdoLevel, pSdoLevel = -1;
   uint8  embAudGrp = 0;
   uint8  extAudPair = 0;

   if (hasAlteraProgStart())
      PORTE |= BIT0;
#ifndef DOLBY_DECODER
   else if (dboardOk == 0)
   {
      dboardIncompatible();
   }
#endif   
   else if (isAlteraReady())
   {
      if (runCtrl == PAUSE_TASK)
         return;
      
      updateSettings();

      // get the video input information - this includes the lock bit
      gs2970ReadVidInfo(&vidInfo);

      resetIfNewLock(vidInfo.standard);
   
      // configure the serializer to provide the correct 3G output level
      sdoLevel = (vidInfo.standard == LOCK_3GB ? SDO_3G_B : SDO_3G_A);
         
      // update the smpte 352M payload info if converting from B to A
      if (sdoLevel != pSdoLevel ||
          vidInfo.standard != pVidInfo.standard ||
          vidInfo.format   != pVidInfo.format)
      { 
         boolean outputB = (sdoLevel == SDO_3G_B);
	     gs2970SetPayloadID(&vidInfo, 1); //Ali-Add
         gs2962Set3GLevel(&vidInfo, 0);
      }

      // configure the audio group count on the FPGA
#ifdef DOLBY_DECODER
	  alteraWrite(0x22, (getDolbySelector() << 2) | getAudioGroups());
#endif      
#ifdef DTS_UPMIX      
	  alteraWrite(0x22, (getDtsSelector() << 2) | getAudioGroups());
#endif
#ifdef DTS_MULTIMERGE      
	  alteraWrite(0x22, getAudioGroups());
#endif
#ifdef DTS_NLC
	  alteraWrite(0x22, getAudioGroups());
#endif
      desResetStatus = alteraRead(0x16);
      if (desResetStatus != BIT4) 
      {
         serDesReset();
      }
   
      // set the GS2970 to demux the correct audio channels
//      configureAudioDemux(vidInfo.standard, getDolbySelector());

      // get the embedded audio information
      getEmbeddedAudioInfo(vidInfo.standard, &embAudio);

      // DEBUG: send the audio info to the param
      audioStat[0] = alteraRead(0x30);
      audioStat[1] = alteraRead(0x31);
      audioStat[2] = alteraRead(0x32);
      audioStat[3] = alteraRead(0x33);

      if (
	        (aud1 != audioStat[0]) ||
			(aud2 != audioStat[1]) ||
			(aud3 != audioStat[2]) ||
			(aud4 != audioStat[3])
		 )
      {
         aud1 = audioStat[0];
         aud2 = audioStat[1];
         aud3 = audioStat[2];
         aud4 = audioStat[3];
	  
         embAudFmt = 0;
         embAudFmt = (aud4 << 24)|(aud3 << 16)|(aud2 << 8)|(aud1);
      }
      embAudGrp = alteraRead(0x05);
      
	  extAudFmt = alteraRead(0x41);
	  extAudPair = getExtPairLock();
	  
      // update the status parameters for Dashboard
      setSdiStandard(vidInfo.standard);
      setSdiFormat(&vidInfo);
      setEmbFormat(embAudFmt, embAudGrp);
	  setExtFormat(extAudFmt, extAudPair);
#ifdef DOLBY_DECODER
      setDolbyStatus(alteraRead(0x20));
#endif
#ifndef DOLBY_DECODER	  
      setDtsStatus(alteraRead(0x20));
#endif
      // update the LEDs
      updateLeds(vidInfo.standard, embAudio.groupDetect, extAudPair);
   
      // save vidInfo for next loop
      copyVidInfo(&pVidInfo, &vidInfo);
      pSdoLevel = sdoLevel;

//Ali-Rem      checkConversionModes();
      set1001Flag();
      set50Flag(&vidInfo);
      sdiFormatSelector(&vidInfo);
      sendUpmixIputMode();
     
	  //serDesConflict();
	  
	  if (getResetHappened())
	  {
		 if (loopAfterReset < 1)
		 {    
			loopAfterReset++;
			alteraWrite(0x09, 0x00);
		 }	
	     else if(loopAfterReset < 2)
		 {		
			alteraWrite(0x09, 0x01);
			loopAfterReset++;
		 }
		 else if (loopAfterReset < 10)
		 {
			loopAfterReset++;
         }
		 else
         {
			setResetHappened(0);
			initDts = 1;
			loopAfterReset = 0;
         }		 		 		 	
	  } 
	  
	  updateMuxAudio();
	  updateDboardInputs();

      if (initDts == 1)
	  {
	     uint8 stat = alteraRead(0x20);
		 
		 if (stat & BIT0)
		 {
		    if (isDtsSpiReady())
		    {
		       if (initDtsBoard())
			      initDts = 0;
			}
		 }
	  }
	  
#ifndef DOLBY_DECODER
	  if (chkDboard == 0)
	  {
	     if (initDts == 0)
		 {
		    unsigned short temp = 0;
			
			chkDboard = 1;
			Get_ModelNumber (0x00, &temp);
 			cprintf("temp = %d\n",temp);
#ifdef DTS_MULTIMERGE
	   	    if (temp != 0x2604)
			   dboardOk = 0;
#endif            
#ifdef DTS_NLC
	   	    if (temp != 0x2605)
			   dboardOk = 0;
#endif            
#ifdef DTS_UPMIX
	   	    if (temp != 0x2606)
			   dboardOk = 0;
#endif            
		 }
	  }
#endif	  
   } 
   // update loop control
   if (runCtrl < RUN_TASK)
      runCtrl = PAUSE_TASK;
}
