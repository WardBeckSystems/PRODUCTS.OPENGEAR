#include <stdlib.h>
#include <stdio.h>
#include <string.h>

#include "common/binio.h"
#include "common/ogp.h"
#include "common/gearos.h"
#include "common/types.h"
#include "common/clock.h"

#include "params/oids.h"
#include "params/paramdef.h"

#include "framework/logman.h"
#include "framework/logcomm.h"

// the array of logvals to be managed
static LogVal * const *logvals = NULL;
// the number of logvals to be managed
static int numLogVals  = 0;

#define MAX_LOG_ADDRESS    20
// this is the list of addresses that should be sent out.
// every time a request comes to the card, it adds the addresses
// to this list(without redundancy). The list will be cleared
// after sending the response
static unsigned char replyList[MAX_LOG_ADDRESS];

// this is the index on the reply list which is empty 
// it also is the number of addresses added to the reply list
static uint8 currentAdd = 0;

// task id used to signal task in GearOS
static uint8 logTaskId = NO_TASKID;

/** 
 * sets all the values in reply list to 0 and resets the currentAdd 
 */ 
static void clearReplyList(void)
{
   uint8 i;
   
   for (i = 0; i < currentAdd; i++)
      replyList[i] = 0;
   currentAdd = 0;
}

/** 
 * adds an address to the array that holds all 
 * the addresses that need to be replied 
 */
void addAddressToReplyList(uint8 addr)
{
   uint8 i;
   uint8 addrFound = 0;
   
   for (i = 0; i < currentAdd; i++)
   {
      if (replyList[i] == addr)
	  {
		 addrFound = 1;
		 //cprintf("address %X was already index %d\n", addr, i);
		 break;
	  }
   }
   
   if (currentAdd < MAX_LOG_ADDRESS)
   {
      if  (!addrFound)
	  {
	     replyList[currentAdd++] = addr;
         //cprintf("address %X was added to index %d\n", addr, currentAdd - 1);
	  }	 
   }	  
   else
   {
      cprintf("no room for adding address %X\n",addr,i);
   }   
}
   
/**
 *  initialize the logval manager by providing an array of LogVals
 */
void initLogValManager(LogVal * const *larray, int count)
{
   logvals = larray;
   numLogVals = count;
}

/**
 *  return a pointer to the logval with the specified addr
 */
LogVal* getLogValByAddress(uint8 addr)
{
   int ix;
   for (ix = 0; ix < numLogVals; ix++)
   {
      if (logvals[ix]->addr == addr)
         return logvals[ix];
   }
   return NULL;
}

/**
 *  @brief set the value of the specified logval
 *  @logval addr - address for the logval to change
 *  @logval data - byte array containing the binary encoded logval value
 *  @logval dlen - length of the data array
 *  @param source - who is changing the logval
 *  @return - returns OGP_OK on success, or an error code
 */
uint8 setLogValValueAbs(uint8 addr, char* data, uint8 dlen)
{
   LogVal *logval = getLogValByAddress(addr);

   // return error if not found
   if (logval == NULL)
   {
      return OGP_PARAM_NOTFOUND;
   }

   // otherwise fill in the struct and return OK
   else
   {
      boolean accepted = readLogValValue(logval, data, dlen);
      if (accepted)
      {
         return OGP_OK;
      }
      else
      {
         return OGP_PARAM_BADVAL;
      }
   }
}

/** 
 * this function looks at the reply list and sends out the information
 * for all the addresses which are in the reply list
 * in the end it clears the reply list for next round 
 */
void sendLoggingResponse(void)
{
   unsigned char data[260];
   unsigned char i;
   unsigned char indexAdd;
   
   data[0] = 0x00;   	   	  		 	   				 //rc
   writeUint(DATA_LOGGING_OID, &data[1]);				 //oid
   writeUlong(SYNC_VAL, &data[SYNC_ADDRESS]);			 //sync1
   data[COUNT_ADDRESS] =  currentAdd;					 //number of adds
   indexAdd = COUNT_ADDRESS + 1;
   
   for (i = 0; i < currentAdd; i++)
   {
      uint8 addr = replyList[i];
	  LogVal *logval = getLogValByAddress(addr);
	  
	  if (logval != NULL)
	  {
	     data[indexAdd] = addr;							     //addr i
//		 data[indexAdd + 1] = getLogValSize(logval);		 //len  i
//       writeLogValValue(logval, &data[indexAdd + 2]);      //data i
		 data[indexAdd + 1] = writeLogValValue(logval, &data[indexAdd + 2]);
		 indexAdd = indexAdd + data[indexAdd + 1] + 2;
	  }
   }
   
   writeUlong(SYNC_VAL, &data[indexAdd]);			   	  //sync2
   data[LEN_ADDRESS] = indexAdd;						  //len		   

   clearReplyList();
   txLoggingData(data);
   //cprintf("response sent\n");
}

/**
 *  Initializes the task to run with gearos.
 *  This saves the taskid so the task can be signalled. 
 */
void initLogTask(uint8 taskid)
{
   logTaskId = taskid;
}

/**
 *  Signals the task to execute.
 */
void signalLogTask(void)
{
   osSignal(logTaskId);
}

/**
 * return the current index on the array of addresses
 */
uint8 getCurrentAdd(void)
{
   return currentAdd;
}

//temporary
/*void waitMillisAli(unsigned int delay)
{
   uint16 start = getTickCount();
   while (getTickCount() - start < delay)
      WDR();
}*/

