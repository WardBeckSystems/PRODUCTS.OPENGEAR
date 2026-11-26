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


/*static uint16 desReg;
static uint16 serReg;
static uint16 serLock;
static uint16 desLock;*/





/**
 * Resetting and re-initializing Serializer and Deserializer 
 */
/*Ali-Rem Start void serDesReset(void)
{
   if (!resetHappened)
   {
//      cprintf("serDesReset\n");
      resetAndInit();
   }	  
} //Ali-Rem End */

/**
 * Sends a flag to fpga whenever the frequency 
 * is non-integer (divided by 1.001)
 */
/*Ali-Rem Start void set1001Flag(void)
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
   
} //Ali-Rem End */

/*Ali-Rem Start void set50Flag(VidInfo *info)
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
	  
} //Ali-Rem End */


/*Ali-Rem Start void sendUpmixIputMode(void)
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
} //Ali-Rem End */

/*Ali-Rem Start void resetSerDes(void)
{
   alteraWrite(0x16, 0x00);
   waitMillis(10);
   alteraWrite(0x16, 0x10);

   alteraWrite(0x14, 0x00);
   waitMillis(10);
   alteraWrite(0x14, 0x10);
} //Ali-Rem End */

/**
 * Checks to see if the serializer and the deserializer
 * are in the same state (locked/unlocked). if not, it 
 * resets the cores
 */
/*Ali-Rem Start void serDesConflict(void)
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
//         cprintf("serDesConflict\n");
         resetAndInit();
      }
   }
} //Ali-Rem End */

/*Ali-Rem Start uint8 getResetHappened(void)
{
   return resetHappened;
}

void setResetHappened(uint8 val)
{
   resetHappened = val;
} //Ali-Rem End */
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

