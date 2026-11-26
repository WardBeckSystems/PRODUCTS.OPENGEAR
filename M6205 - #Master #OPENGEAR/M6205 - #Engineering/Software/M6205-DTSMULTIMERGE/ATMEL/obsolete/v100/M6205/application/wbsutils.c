/*******************************************************************************
 * FILENAME:
 *    wbsutils.c
 *
 * PROJECT:
 *    M6205
 *
 * FILE DESCRIPTION:
 *    These are the functions added in WBS to the Project
 *
 * REVISION HISTORY:
 *    Ali Sharifan (22 December 2010)
 *       Created.
 ******************************************************************************/
#include <ioCAN128v.h>
#include <macros.h>
#include <stdio.h>
#include <string.h>

#include "wbsutils.h"
#include "apptask.h"
#include "altera.h"
#include "altspi.h"
#include "bits.h"
#include "cli.h"
#include "cs8416.h"
#include "dbmenus.h"
#include "dboids.h"
#include "dbparams.h"
#include "gspi.h"
#include "gs2962.h"
#include "gs2970.h"
#include "leds.h"
#include "portcli.h"
#include "settings.h"
#include "sigstat.h"
#include "tasklist.h"
#include "util.h"
#include "vidinfo.h"
#include "boardtype.h"

#include "common/types.h"
#include "common/upgrade.h"

#define ALTERA_RESET_CONSTANT       10
#define DIP_PORT_SW1  PINA

#define YES 1
#define NO  0

static uint8 goInReset = NO;
static uint8 wentInReset = NO;
static uint16 desReg;
static uint16 serReg;
static uint16 serLock;
static uint16 desLock;
static uint8 resetHappened = 0;


/**
 * This is the routine  for providing a reset signal
 * for 10ms long which resets the whole FPGA core and
 * daughter board(dolby or dts) and after that initializes
 * all the components
 */
void resetAndInit(void)
{
   enableAltera();  //Make sure it is not reset
   waitMillis(10);
   disableAltera(); //pull down reset
   waitMillis(10);
   enableAltera();  //take it out of reset
   waitMillis(10);
   alteraInitSpi();
   
   // bring the serdes hardware out of reset
   {
      // bring the GS2970 out of reset
      uint8 temp = alteraRead(0x16);
      temp |= 0x10;
      alteraWrite(0x16, temp);
      waitMillis(10);

      // bring the GS2962 out of reset
      temp = alteraRead(0x14);
      temp |= 0x10;
      alteraWrite(0x14, temp);
      waitMillis(10);

      // put the fpga in loopback mode to get clock to lock up
      alteraWrite(0x0d, 0x01);  // put in loopback mode
      alteraWrite(0x0d, 0x00);  // then back to normal mode
   }

   // init the LED registers
   initLeds();
   
   // enable and initialize the audio receivers
   cs8416Enable();
   cs8416Init(1);
   cs8416Init(2);

   // initialize the deserializer and serializer
   gs2970Init();
   gs2962Init();

   waitMillis(100);

   initDtsBoard();

   resetHappened = 1;
}


/**
 * Checks the lock status, when acquires LOCK after
 * a NO_LOCK situation, It resets the FPGA for 10mS
 * then initializes everything
 */
void resetIfNewLock(uint8 lockstatus)
{
   if (goInReset == YES)
   {
      if (!resetHappened)
	  {
	     cprintf("resetIfNewLock\n");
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
		     goInReset = 1;
	  }
   }
}    

/**
 * Resetting and re-initializing Serializer and Deserializer 
 */
void serDesReset(void)
{
   if (!resetHappened)
   {
      cprintf("serDesReset\n");
      resetAndInit();
   }	  
/*   enableAltera();
   waitMillis(10);
   // toggle it low to make sure it gets a negative edge
   disableAltera();
   waitMillis(10);
   enableAltera();
   waitMillis(10);
   alteraInitSpi();
   
   // bring the serdes hardware out of reset
   {
      // bring the GS2970 out of reset
      uint8 temp = alteraRead(0x16);
      temp |= 0x10;
      alteraWrite(0x16, temp);
      waitMillis(10);

      // bring the GS2962 out of reset
      temp = alteraRead(0x14);
      temp |= 0x10;
      alteraWrite(0x14, temp);
      waitMillis(10);

      // put the fpga in loopback mode to get clock to lock up
      alteraWrite(0x0d, 0x01);  // put in loopback mode
      alteraWrite(0x0d, 0x00);  // then back to normal mode
   }

   // init the LED registers
   initLeds();
   
   // enable and initialize the audio receivers
   cs8416Enable();
   cs8416Init(1);
   cs8416Init(2);

   // initialize the deserializer and serializer
   gs2970Init();
   gs2962Init();

   initDtsBoard(); //Ali-Add */
}

/**
 * Sends a flag to fpga whenever the frequency 
 * is non-integer (divided by 1.001)
 */
void set1001Flag(void)
{
   uint16 timingReg;
   uint8 timReg = 0;
   uint8 dipS;
    
   timingReg = gs2970Read(0x22);
   if (timingReg & BIT13)
      timReg &= ~BIT4;
   else
      timReg |= BIT4;

   alteraWrite(0x0D, timReg);
   
}

void set50Flag(VidInfo *info)
{
   uint8 reg10;
   
   if ( (info->format == GEN_1080P50) || 
   	  	(info->format == GEN_1080I50X) || 
		(info->format == GEN_1080I50) || 
		(info->format == GEN_720P50) ||
       	(info->format == GEN_720P50EM)
	  )     
         {
		    reg10 = BIT3;
		 }   
   else
      reg10 = 0;

   if (
         (info->standard == LOCK_3GB) || 
		 (info->standard == LOCK_3GA) //||
//		 (info->format == GEN_1080P30) 
	  )
         reg10 |= BIT4;
   else 
      reg10 &= ~BIT4;
	  
   alteraWrite(0x10, reg10);
	  
}

void aesGroupSelect(void)
{
   uint8 dip2; 
   uint8 reg17;
   
   dip2 = getSW2();
   if (dip2 & BIT7)
      reg17 = BIT0;
   else 
      reg17 = 0;
   alteraWrite(0x17, reg17);	  
}

/**
 * sends SDI format to fpga to be used
 * in embedding core
 */
void sdiFormatSelector(VidInfo *info)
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

//   cprintf("Writing %X to Address 0x04\n", reg4);
   alteraWrite(0x04, reg4);
//   cprintf("Reading %X from Address 0x04\n", alteraRead(0x04)); 	  
   
}

void sendUpmixIputMode(void)
{
   unsigned char reg6 = 0;
   
#ifdef DTS_UPMIX
   reg6 = getDtsUmOutMode();
#endif

   if (reg6 == 0)
      reg6 = 1;
   else
      reg6 = 0;
	  
   alteraWrite(0x06, reg6);
}

void resetSerDes(void)
{
   alteraWrite(0x16, 0x00);
   waitMillis(10);
   alteraWrite(0x16, 0x10);

   alteraWrite(0x14, 0x00);
   waitMillis(10);
   alteraWrite(0x14, 0x10);
}

/**
 * Checks to see if the serializer and the deserializer
 * are in the same state (locked/unlocked). if not, it 
 * resets the cores
 */
void serDesConflict(void)
{
   uint16 reg4;
   uint16 reg22;
   
   if(!resetHappened)
   {
      serLock = NO;
      desLock = NO;
   
      reg4 = gs2962Read(0x04);

      if (reg4 & 0x04)
      {
	     serLock = YES;
      }	

      reg22 = gs2970Read(0x22);
      if (reg22 & 0x1000) 
      {
	     desLock = YES;
      }
				
      if ((!serLock && desLock) || (!desLock && serLock)) 
      {
         cprintf("serDesConflict\n");
         resetAndInit();
      }
   }
}
uint8 getResetHappened(void)
{
   return resetHappened;
}

void setResetHappened(uint8 val)
{
   resetHappened = val;
}
/**
 * Check if we are converting from B to A in Deserializer
 * and from A to B in Serializer 
 */
/*void checkConversionModes(void)
{
   desReg = gs2970Read(0x0001);
   desReg &= 0x0100;
   if (desReg)
   {
      PORTC |= BIT0;
   }
   else
   {
      PORTC &= ~BIT0;
   }
   	    
   serReg = gs2962Read(0x0000);
   serReg &= 0x0200;
   if (serReg)
   {
      PORTC |= BIT1;
   }
   else
   {
      PORTC &= ~BIT1;
   }
}*/
