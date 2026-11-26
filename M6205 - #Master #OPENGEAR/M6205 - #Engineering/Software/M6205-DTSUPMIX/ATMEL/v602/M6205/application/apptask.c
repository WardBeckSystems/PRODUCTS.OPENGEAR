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
#include "framework/logman.h"

// loop control constants
#define PAUSE_TASK  0
#define RUN_QUIET   1
#define RUN_ONCE    1
#define RUN_TASK    2

#define MAX_GROUP   4
#define MAX_EXTAUD  2
#define LED_ON      1
#define LED_OFF     0

#define DIALNORM_ENABLE  0x00
#define DIALNORM_DISABLE 0x07

#define YES 1
#define NO  0

#ifndef M6205A
#ifndef DOLBY_DECODER
static uint8 initDts = NO;   //if 1 initialize the daughter board
static uint8 chkDboard = NO; //if 1 check to see if daughter board is compatible
static uint8 dboardOk = YES; //1 means daughter board is compatible 0 means it is not
static uint8 dtsInitialized = NO;
#endif
#endif
static uint8 loopAfterReset = 0; // number of main loops after a reset
static uint8 errLed = 1; //for blinking error LED when daughter board incompatible
static uint8 loopVar1 = 0;  //counter for blinking error LED
static uint8 loopVar2 = 220; //counter for disabling the menues when incompatible daughter board
static uint8 resetHappened = YES; //1 = reset had just happened
static uint8 goInReset = NO;
static uint8 wentInReset = NO;
 
// task id used to signal task in GearOS
static uint8 appTaskID = NO_TASKID;

// run control for debug - run, pause, or single loop
static uint8 runCtrl = RUN_TASK;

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

/*
 * read external audio input status from cs8416 ICs
 */
static uint8 getExtPairLock(void)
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

/*
 * when a non compatible daughter board is plugged in
 * this routine will disable the embedding core and all
 * the control menus on dashboard
 */
#ifndef M6205A
#ifndef DOLBY_DECODER
static void dboardIncompatible(void)
{
   if (runCtrl == PAUSE_TASK)
      return;

   setDtsStatus(0x20); //set DTS status to Incompatible

   alteraWrite(ALTERA_REG_CONTROL_STATUS, 0x00); //disable FLAG so embedding core wont work
   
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
#endif
#endif
/*
 * read embedded audio formats from FPGA
 */
static uint32 readEmbAudFmt(void)
{
   unsigned char audioStat;
   unsigned long emb;
   
   audioStat = alteraRead(0x33);
   emb = audioStat; 
   emb <<= 8;
   audioStat = alteraRead(0x32);
   emb |= audioStat; 
   emb <<= 8;
   audioStat = alteraRead(0x31);
   emb |= audioStat; 
   emb <<= 8;
   audioStat = alteraRead(0x30);
   emb |= audioStat; 

   return emb;
}

/*
 * count the first 10 loops after each reset
 * set FLAG to enable audio embedder in second loop when everything else is set
 * after 10 loops set the flag for check the daughter board
 */
 
static void countLoopsAfterReset(VidInfo* vidInf)
{
   if (resetHappened)
   {
   	  if (loopAfterReset < 1)
	  {    
#ifdef DOLBY_DECODER
         updateDialnorm();
#endif		 
		 loopAfterReset++;
	  }	
	  else if(loopAfterReset < 2)
	  {		
	     gs2970SetPayloadID(vidInf, 1); //setup deseilizer according to SDI format
         gs2962Set3GLevel(vidInf, 0); //setup serializer according to SDI format
		 
		 alteraWrite(ALTERA_REG_CONTROL_STATUS, 0x01); //enable audio embedder

		 loopAfterReset++;
	  }
	  else if (loopAfterReset < 10)
	  {
		 loopAfterReset++;
      }
	  else
      {
		 resetHappened = NO;
#ifndef M6205A
#ifndef DOLBY_DECODER
		 chkDboard = YES; //set flag for checking daughter board
#endif
#endif
		 loopAfterReset = 0;
      }		 		 		 	
   } 
}

/*
 * read embedde audio groups status from FPGA
 */
static uint8 readEmbAudGrp(uint8 vidStandard)
{
   if (vidStandard == LOCK_NONE)
      return 0;
   else 
      return alteraRead(0x05);
}

/*
 * read the model number to see if that is the correct daughter board\
 */
#ifndef M6205A
#ifndef DOLBY_DECODER

#ifdef DTS_MULTIMERGE
#define MODEL_NUMBER 0x2604
#endif
#ifdef DTS_NLC
#define MODEL_NUMBER 0x2605
#endif
#ifdef DTS_UPMIX
#define MODEL_NUMBER 0x2601
#endif

static void chkDboardCompatible(void)
{
   uint8 dtsErrorPin = alteraRead(0x20) & BIT0;
   unsigned short modelnum = 0;
   
   if ((dtsErrorPin) && (isDtsSpiReady()))
   {	
      if (Get_ModelNumber (0x00, &modelnum))
	  {
	     //cprintf("modelnum = %X\n", modelnum);
	     if (modelnum != MODEL_NUMBER)
		    dboardOk = NO;
	     else 
	        initDts = YES;	 
         chkDboard = NO;
	  }	 
   }
}
#endif	 
#endif

/**
 * Reset Dolby Card for 2ms
 */
#ifdef DOLBY_DECODER
static void resetDolbyCard(void)
{
   alteraWrite(ALTERA_REG_DOLBY_RESET, 0x01); //make sure it is high
   waitMillis(2);
   alteraWrite(ALTERA_REG_DOLBY_RESET, 0x00);
   waitMillis(2);
   alteraWrite(ALTERA_REG_DOLBY_RESET, 0x01);
}
#endif
 
/**
 *  updates the dialnorm setting for FPGA
 */
#ifdef DOLBY_DECODER
void updateDialnorm(void)
{
   uint8 dialnorm = getDialnormSetting();
   uint8 reg21 = 0;
   
   if (dialnorm == 0)
      reg21 = DIALNORM_ENABLE;
   else
      reg21 = DIALNORM_DISABLE;
	       
   alteraWrite(ALTERA_REG_DIALNORM, reg21);

   //hold the Dolby card in reset for at least 150 us
   resetDolbyCard();
}
#endif

/**
 * This is the routine  for providing a reset signal
 * for 25ms long which resets the whole FPGA core and
 * daughter board(dolby or dts) and after that initializes
 * all the components
 */
static void resetAndInit(void)
{
   enableAltera();  //Make sure it is not reset
   waitMillis(25);
   disableAltera(); //pull down reset
   waitMillis(25);
   enableAltera();  //take it out of reset
   waitMillis(25);
   alteraInitSpi();
   
   // bring the serdes hardware out of reset
   {
      // bring the GS2970 out of reset
      uint8 temp = alteraRead(0x16);
      temp |= 0x10;
      alteraWrite(ALTERA_REG_DES_RESET, temp);
      waitMillis(10);

      // bring the GS2962 out of reset
      temp = alteraRead(0x14);
      temp |= 0x10;
      alteraWrite(ALTERA_REG_SER_RESET, temp);
      waitMillis(10);

      // put the fpga in loopback mode to get clock to lock up
      alteraWrite(ALTERA_REG_FPGA_MODE, 0x01);  // put in loopback mode
      alteraWrite(ALTERA_REG_FPGA_MODE, 0x00);  // then back to normal mode
   }

   // init the LED registers
   initLeds();
   
   // enable and initialize the audio receivers
   cs8416Reset();
   cs8416Enable();
   cs8416Init(1);
   cs8416Init(2);

   // initialize the deserializer and serializer
   gs2970Init();
   gs2962Init();

   writeMuxAudio2FPGA();
   writeDboardInputs2FPGA();

#ifndef M6205A
#ifndef DOLBY_DECODER
   dtsInitialized = NO;
#endif   
#endif
   resetHappened = YES;
}

/**
 * Checks the lock status, when acquires LOCK after
 * a NO_LOCK situation, It resets the FPGA for 10mS
 * then initializes everything
 */
static void resetIfNewLock(uint8 lockstatus)
{
   if (goInReset == YES)
   {
      if (!resetHappened)
	  {
         resetAndInit();
	  }	 
	  goInReset = NO;
	  wentInReset = YES;
   }
   else
   {
      if (lockstatus == LOCK_NONE)
      {
          wentInReset = NO;
	  }
      else if (wentInReset == NO)
	  {
		     goInReset = YES;
	  }
   }
}    

/**
 * sends SDI format to fpga to be used
 * in embedding core
 */
static void sdiFormatSelector(VidInfo *info)
{
   uint8 reg4 = 0;
   uint8 group;
   
   switch (info->format)
   {
      case GEN_720P24:
	     reg4 = 0x0C;
	  break;
	  
	  case GEN_720P25:
	     reg4 = 0x0B;
	  break;
	  
	  case GEN_720P30:
	     reg4 = 0x0A;
	  break;
	  
	  case GEN_720P50:
	     reg4 = 0x09;
	  break;
	  
	  case GEN_1080SF24:
	     reg4 = 0x08;
	  break;
	  
	  case GEN_720P60:
	     reg4 = 0x07;
	  break;
	  
	  case GEN_1080P24:
	     reg4 = 0x06;
	  break;
	  
	  case GEN_1080P25:
	     reg4 = 0x05;
	  break;
	  
	  case GEN_1080P50:
	     reg4 = 0x05;
	  break;
	  
	  case GEN_1080P30:
	     reg4 = 0x04;
	  break;
	  
	  case GEN_1080P60:
	     reg4 = 0x04;
	  break;
	  
	  case GEN_1080I50:
	     reg4 = 0x03;
	  break;
	  
	  case GEN_1080I60:
	     reg4 = 0x02;
	  break;
	  
	  case GEN_1080I50X:
	     reg4 = 0x01;
	  break;
	   
	  case GEN_1035I60:
	     reg4 = 0x00;
	  break;
   
      default:
	     reg4 = 0x04;
	  break;
   }
   
   group = getAudioGroups();
   if (group == 3)
      reg4 |= 0xF0;
   else if (group == 2)
      reg4 |= 0x70;
   else if (group == 1)
      reg4 |= 0x30;
   else if (group == 0)
      reg4 |= 0x10;

   //cprintf("Writing %X to Address 0x04\n", reg4);
   alteraWrite(ALTERA_REG_VIDEO_XLNX_HDEMBD, reg4);
//   cprintf("Reading %X from Address 0x04\n", alteraRead(0x04)); 	  
   
}

/**
 * Sends a flag to fpga whenever the frequency 
 * is non-integer (divided by 1.001)
 */
static void set1001Flag(void)
{
   uint16 timingReg;
    
   timingReg = gs2970Read(0x22);
   if (timingReg & BIT13)
	  alteraWrite(ALTERA_REG_FPGA_MODE, 0x00);
   else
      alteraWrite(ALTERA_REG_FPGA_MODE, 0x10);
}

/**
 * Sends a flag to fpga whenever the format
 * is 3G
 */
static void set3gFlag(VidInfo *info)
{
   uint8 reg10 = 0;
   
   if ((info->standard == LOCK_3GB) || (info->standard == LOCK_3GA))
      reg10 |= BIT4;
	  
   alteraWrite(ALTERA_REG_VIDEO_1, reg10);
}

#ifndef M6205A
#ifndef DOLBY_DECODER
uint8 isDtsInitialized(void)
{
   return dtsInitialized;
}
#endif
#endif

/**
 *  Single iteration of the main task loop (used for gearos).
 */
void appTask(void)
{
   VidInfo vidInfo;
   uint8  embAudGrp = 0;
   uint8  extAudPair = 0;
   long embAudFmt = 0;
   uint8 extAudFmt = 0;

   if (hasAlteraProgStart())
   {
      PORTE |= BIT0;
   }
#ifndef M6205A   
#ifndef DOLBY_DECODER
   else if (dboardOk == NO)
   {
      dboardIncompatible();
   }
#endif
#endif   
   else if (isAlteraReady())
   {
#ifdef CLI_AVAILABLE
      if (runCtrl == PAUSE_TASK)
         return;
#endif      
	  
	  // get the video input information - this includes the lock bit
      gs2970ReadVidInfo(&vidInfo);

      // if aquire a lock after no-lock reset the cores
	  resetIfNewLock(vidInfo.standard);
   
	  // configure the audio group count on the FPGA
	  alteraWrite(ALTERA_REG_AUDIO_GROUPS, getAudioGroups());

      // get the embedded audio information
      embAudGrp = readEmbAudGrp(vidInfo.standard);
	  embAudFmt = readEmbAudFmt();
	  
      // get the external audio information
	  extAudFmt = alteraRead(0x41);
	  extAudPair = getExtPairLock();
	  
      // update the status parameters for Dashboard
      setSdiStandard(vidInfo.standard);
      setSdiFormat(&vidInfo);
      setEmbFormat(embAudFmt, embAudGrp);
	  setExtFormat(extAudFmt, extAudPair);
#ifndef M6205A
#ifdef DOLBY_DECODER
      setDolbyStatus(alteraRead(0x20));
#else
      setDtsStatus(alteraRead(0x20));
#endif
#endif

      // update the LEDs
      updateLeds(vidInfo.standard, embAudGrp, extAudPair);
   
      //Send 1001 Flag to FPGA
	  set1001Flag();

	  //Send 3G Flag
	  set3gFlag(&vidInfo);

      // send SDI format information to FPGA
	  sdiFormatSelector(&vidInfo);
     
	  // count the number of itterations and setup audio embedder, 
	  // serializer, deserializer and daughter board according to that
	  countLoopsAfterReset(&vidInfo);
	  
#ifndef M6205A
#ifndef DOLBY_DECODER
      //read daughter board model nuimber and see if it is compatible
	  if (chkDboard)
	     chkDboardCompatible();
	  
	  //initialize daughter board
	  if (initDts)
         if (initDtsBoard())
		 {
            initDts = NO;
			dtsInitialized = YES;
	     }		
#endif
#endif
   } 
   // update loop control
#ifdef CLI_AVAILABLE
   if (runCtrl < RUN_TASK)
      runCtrl = PAUSE_TASK;
#endif
}
/******************************************************************************/
/******************************************************************************/
/******************************************************************************/

