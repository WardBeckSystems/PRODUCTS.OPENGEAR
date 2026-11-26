#include <stdio.h>
#include <string.h>

#include "common/binio.h"
#include "common/ogp.h"
#include "common/candrv.h"
#include "common/clock.h"

#include "framework/logcomm.h"
#include "framework/logman.h"
unsigned long txLogCount = 0;
unsigned long rxLogCount = 0;

void rxLoggingData(unsigned char *data)
{
   uint8 len = data[LEN_ADDRESS];
   uint32 sync1 = readUlong(&data[SYNC_ADDRESS]);
   uint32 sync2 = readUlong(&data[len]); //LEN_ADDRESS + len - 3
   
//   uint16 temp1 = sync1 >> 16;
//   uint16 temp2 = sync1;
   
//   cprintf("enter function\n");
//   cprintf("sync1 = %X%X\n",temp1, temp2);
//   temp1 = sync2 >> 16;
//   temp2 = sync2;
//   cprintf("sync2 = %X%X\n",temp1, temp2);
   rxLogCount++;   

   if ((sync1 == SYNC_VAL) && (sync2 == SYNC_VAL))
   {
      uint8 count = data[COUNT_ADDRESS];
	  uint8 i;
	  uint8 indexAdd = COUNT_ADDRESS + 1;
	  
//      cprintf("sync correct\n");
//	  cprintf("number of addresses = %d\n",count);
	  
	  for (i = 0; i < count; i++)
	  {
	     uint8 addr = data[indexAdd];
		 LogVal *logval = getLogValByAddress(addr);
	     uint8 len = data[indexAdd + 1];
	 
//		 cprintf("address %d = %X\n", i, addr);
//		 cprintf("len %d = %d\n", i, len);
		 
		 if (logval != NULL)
		 {
		    addAddressToReplyList(addr);
			
			if (len != 0)
			{
			   setLogValValueAbs(addr, &data[indexAdd + 2], len);
			}
		 }		 
		 
		 indexAdd = indexAdd + len + 2;
	  }
   }   
}		

void txLoggingData(unsigned char* data)
{
   unsigned char src = getOgpLocalAddr();
   unsigned int len = data[3] + 4;
   /*unsigned int t = getTickCount();
   static unsigned int tp = 0;
   unsigned int delta = t - tp;
   
   data[15] = t >> 8;
   data[16] = t;
   data[17] = delta >> 8;
   data[18] = delta;
   tp = t;*/
   
   txLogCount++;
 
   canSend(
             src,       // source address
           	 0x00,      // destination address
           	 0xC9,      // message type
           	 len,       // message length
           	 data 		// message body
		  );   
}