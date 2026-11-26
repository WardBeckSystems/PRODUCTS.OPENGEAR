#include <stdio.h>

#include "logtask.h"
#include "settings.h"
#include "apptask.h"
#include "boardtype.h"

#include "framework/logman.h"

/**
 * main logging task
 */
#ifdef NLC_LOG
void LogTask(void)
{
   //unsigned int t = getTickCount();
//   float tempfloat = 0;
   
/*   if (isDtsInitialized())
   {   
      //readNlcLoggingValues();
	  //tempfloat = getNlcAuxOutTruePeak();
      //cprintf("aux out true peak = %f\n", tempfloat);
   }*/	  
   //cprintf("LogTask Int , %.5u\n", t);
   if (getCurrentAdd())
   {  
	  //readNlcLoggingValues();
      sendLoggingResponse();
   }
   //waitMillisAli(100);
   
   //t = getTickCount();
   //cprintf("LogTask Out , %.5u\n", t);	  
}
#endif
