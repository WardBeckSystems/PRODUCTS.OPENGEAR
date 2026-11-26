#include <stdlib.h>
#include <stdio.h>
#include <string.h>

#include "common/binio.h"
#include "common/ogp.h"
#include "common/gearos.h"
#include "common/types.h"
#include "common/clock.h"
#include "common/candrv.h"

#include "params/oids.h"
#include "params/paramdef.h"

#include "framework/logman.h"
#include "framework/logcomm.h"

static char sendVal = 0; //temporary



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
static void sendLoggingResponse(void)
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

//temporary start
void waitMillisAli(unsigned int delay)
{
   uint16 start = getTickCount();
   while (getTickCount() - start < delay)
      WDR();
}

void sendLogRequest1 (unsigned int time1, unsigned int time2)
{
   unsigned char data[27];
   //unsigned char data[31];
   unsigned char src = getOgpLocalAddr();
   unsigned int len;
   unsigned int delta = time1 - time2;
     
   data[ 0] = 0x00; // return code
   data[ 1] = 0x0F; // oid[1]
   data[ 2] = 0x61; // oid[0]
        
   data[ 3] = 0x15; // dlen
//   data[ 3] = 0x1B; // dlen
        
   data[ 4] = 0xFE; // Log protocol SYNC
   data[ 5] = 0xB5;
   data[ 6] = 0xCA;
   data[ 7] = 0xB4; // End of SYNC
        
   data[ 8] = 0x02; // Address Request length
//   data[ 8] = 0x05; // Address Request length
        
   data[ 9] = 0x01; //first address 01
   data[10] = 0x08;
   data[11] = time1 >> 8;
   data[12] = time1;
   data[13] = delta >> 8;
   data[14] = delta;
   data[15] = 0;
   data[16] = 0;
   data[17] = 0;
   data[18] = 0;
        
   data[19] = 0x06; // third address 06
   data[20] = 0x00;

/*   data[23] = 0x07; // forth address 07
   data[24] = 0x00; 

   data[25] = 0x08; // fifth address 08
   data[26] = 0x00;

   data[27] = 0xFE;
   data[28] = 0xB5;
   data[29] = 0xCA;
   data[30] = 0xB4; */

   data[21] = 0xFE;
   data[22] = 0xB5;
   data[23] = 0xCA;
   data[24] = 0xB4;

   len = data[3] + 4;

   canSend(
             src,       // source address
           	 0x1A,      // destination address
           	 0x49,      // message type
           	 len,       // message length
           	 data 		// message body
		  );   
}

void sendLogRequest2 (unsigned int time1, unsigned int time2)
{
   unsigned char data[27];
   unsigned char src = getOgpLocalAddr();
   unsigned int len;
   unsigned int delta = time1 - time2;
     
   data[ 0] = 0x00; // return code
   data[ 1] = 0x0F; // oid[1]
   data[ 2] = 0x61; // oid[0]
        
   data[ 3] = 0x17; // dlen
        
   data[ 4] = 0xFE; // Log protocol SYNC
   data[ 5] = 0xB5;
   data[ 6] = 0xCA;
   data[ 7] = 0xB4; // End of SYNC
        
   data[ 8] = 0x03; // Address Request length
        
   data[ 9] = 0x01; //first address 01
   data[10] = 0x08;
   data[11] = time1 >> 8;
   data[12] = time1;
   data[13] = delta >> 8;
   data[14] = delta;
   data[15] = 0;
   data[16] = 0;
   data[17] = 0;
   data[18] = 0;
        
   data[19] = 0x07; // second address 07
   data[20] = 0x00; 

   data[21] = 0x08; // third address 08
   data[22] = 0x00;

   data[23] = 0xFE;
   data[24] = 0xB5;
   data[25] = 0xCA;
   data[26] = 0xB4;

   len = data[3] + 4;

   canSend(
             src,       // source address
           	 0x1A,      // destination address
           	 0x49,      // message type
           	 len,       // message length
           	 data 		// message body
		  );   
}

void sendLogRequest3 (unsigned int time1, unsigned int time2)
{
   unsigned char data[25];
   unsigned char src = getOgpLocalAddr();
   unsigned int len;
   unsigned int delta = time1 - time2;
     
   data[ 0] = 0x00; // return code
   data[ 1] = 0x0F; // oid[1]
   data[ 2] = 0x61; // oid[0]
        
   data[ 3] = 0x15; // dlen
        
   data[ 4] = 0xFE; // Log protocol SYNC
   data[ 5] = 0xB5;
   data[ 6] = 0xCA;
   data[ 7] = 0xB4; // End of SYNC
        
   data[ 8] = 0x02; // Address Request length
        
   data[ 9] = 0x01; //first address 01
   data[10] = 0x08;
   data[11] = time1 >> 8;
   data[12] = time1;
   data[13] = delta >> 8;
   data[14] = delta;
   data[15] = 0;
   data[16] = 0;
   data[17] = 0;
   data[18] = 0;
        
   data[19] = 0x02; // second address 02
   data[20] = 0x00; 

   data[21] = 0xFE;
   data[22] = 0xB5;
   data[23] = 0xCA;
   data[24] = 0xB4;

   len = data[3] + 4;

   canSend(
             src,       // source address
           	 0x1A,      // destination address
           	 0x49,      // message type
           	 len,       // message length
           	 data 		// message body
		  );   
}

void setSendVal (char val)
{
   sendVal = val;
}
//temporary end

/**
 * main logging task
 */
void LogTask(void)
{
   if (sendVal == 1)
   {
      unsigned int t = getTickCount();
      static unsigned int t1p = 0;
	  static unsigned int t2p = 0;
      static unsigned int t3p = 0;
	        
	  sendLogRequest1(t, t1p);
   
      t1p = t;
	  
	  //waitMillisAli(50);
   
      //t = getTickCount();

      //sendLogRequest2(t, t2p);
	  
	  //t2p = t;

	  //waitMillisAli(150);
   
      //t = getTickCount();

      //sendLogRequest3(t, t3p);
	  
	  //t3p = t;
   }	  
   //cprintf("LogTask Int , %.5u\n", t);
   //if (currentAdd)
   //   sendLoggingResponse();
   //waitMillisAli(100);
   
   //t = getTickCount();
   //cprintf("LogTask Out , %.5u\n", t);	  
}